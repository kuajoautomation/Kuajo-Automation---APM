MODULE Kuajo_P2
  !***********************************************************************
  ! Kuajo Automation - Linea 1 - Celda ABB U-242 (encajonado)
  ! Segun Guia de implementacion V3 y Contrato de senales v1.0
  !
  ! Intercambio por nivel con el PLC (via Node-RED P2):
  !   P1 sube di_SolPick -> el robot toma 1 envase y lo deja en la caja
  !   -> sube do_PickOk (y do_CajaLlena en la ultima posicion)
  !   -> sostiene ambas hasta que di_SolPick baja -> las baja.
  !   Un pedido sostenido o repetido NO genera un segundo pick.
  !
  ! Receta (dos bits, 00 sin receta, 01 Y1, 10 Y2, 11 Y3):
  !   Y1 fresa  : vaso 150 g, caja 2 x 3 = 6
  !   Y2 griego : vaso 500 g, caja 2 x 2 = 4
  !   Y3 kefir  : botella 1 L, caja 2 x 3 = 6
  !
  ! Seguridad: di_PuertaCerrada y di_CortinaOK. Si cualquiera cae,
  !   el robot se congela (StopMove), activa do_Falla y solo continua
  !   cuando ambas vuelven a 1 y el operador rearma di_Marcha (0 -> 1).
  !   Continua el mismo movimiento: no repite el pick.
  !
  ! ANTES DE APLICAR: crear y sincronizar estos puntos (orientacion con la
  ! herramienta hacia abajo) y herramientas:
  !   pPickY1, pPickY2, pPickY3  -> envase en la zona de pick (TCP en su tapa)
  !   pCajaY1, pCajaY2, pCajaY3  -> primera posicion dentro de la caja
  !   tVaso, tBotella            -> herramientas (pueden ser la misma)
  !***********************************************************************

  ! ---------- Que delta es este controlador ----------
  ! 1 = delta de vasos (atiende Y1 y Y2) · 2 = delta de botellas (atiende Y3)
  ! Cargar el mismo modulo en los dos controladores y cambiar solo este valor.
  CONST num nDelta := 2;

  ! ---------- Velocidades y home ----------
  CONST jointtarget jHome := [[0,0,0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
  CONST speeddata vViaje := [2000, 500, 5000, 1000];
  CONST speeddata vAprox := [2000, 500, 5000, 1000];
  CONST speeddata vToque := [2000, 500, 5000, 1000];
  CONST num tCajaEntra := 2;     ! s que tarda la caja vacia en llegar (= Duration del LinearMover2)

  ! ---------- Estado visible por el gateway (PERS) ----------
  PERS num nPicks := 24;          ! picks totales realizados

  ! ---------- Espejo para Node-RED (ruta RAPID del IoT Gateway) ----------
  ! Node-RED escribe estas tres; el robot las combina con las senales di_
  ! (asi tambien funciona la prueba con el Simulador de E/S).
  PERS bool bNR_Marcha := FALSE;
  PERS bool bNR_SolPick := FALSE;
  PERS num nNR_Receta := 1;
  ! El robot escribe estas; Node-RED las lee.
  PERS bool bNR_PickOk := FALSE;
  PERS bool bNR_CajaLlena := FALSE;
  PERS bool bNR_EnCiclo := FALSE;
  PERS bool bNR_Falla := FALSE;
  PERS num nPos := 0;            ! posicion actual dentro de la caja
  PERS num nRecetaAct := 3;      ! receta aplicada (0 = sin receta)

  ! ---------- Perfil activo ----------
  VAR num nFil := 2;
  VAR num nCol := 3;
  VAR num dx := 80;              ! paso entre envases en X (mm)
  VAR num dy := 80;              ! paso entre envases en Y (mm)
  VAR num zAprox := 150;         ! altura de aproximacion (mm)
  VAR robtarget pPick;
  VAR robtarget pCaja;
  PERS tooldata tAct := [TRUE,[[0,0,0],[0.707107,0,0,0.707107]],[0.26,[0,0,28],[1,0,0,0],0,0,0]];

  ! ---------- Interrupciones de seguridad ----------
  VAR intnum iPuerta;
  VAR intnum iCortina;
  VAR bool bFalla := FALSE;
  VAR bool bHayCaja := FALSE;      ! hay una caja vacia o a medio llenar bajo este delta

  !=======================================================================
  PROC main()
    Inicializar;
    WHILE TRUE DO
      ! Espera un pedido valido con la celda segura
      WaitUntil Marcha() AND SolPick()
                AND di_PuertaCerrada = 1 AND di_CortinaOK = 1;
      IF CargarPerfil() THEN
        Ciclo;
      ELSE
        ! Pedido sin receta valida: no se hace pick, se espera que baje
        WaitUntil NOT SolPick();
      ENDIF
    ENDWHILE
  ENDPROC

  !=======================================================================
  PROC Inicializar()
          ! Los PERS conservan su valor entre simulaciones: se ponen en cero al arrancar
    nPicks := 0;
    nPos := 0;
    nRecetaAct := 0;
    bNR_SolPick := FALSE;            ! evita un pick fantasma con un pedido viejo
    ConfJ \Off;
    ConfL \Off;
    tAct := tVaso;
    SetDO do_PickOk, 0;
    SetDO do_CajaLlena, 0;
    SetDO do_EnCiclo, 0;
    SetDO do_Falla, 0;
    SetDO do_Vacio, 0;
    bNR_PickOk := FALSE;
    bNR_CajaLlena := FALSE;
    bNR_EnCiclo := FALSE;
    bNR_Falla := FALSE;
    bFalla := FALSE;
    ! Interrupciones: puerta abierta o cortina interrumpida
    IDelete iPuerta;
    CONNECT iPuerta WITH tSeguridad;
    ISignalDI di_PuertaCerrada, 0, iPuerta;
    IDelete iCortina;
    CONNECT iCortina WITH tSeguridad;
    ISignalDI di_CortinaOK, 0, iCortina;
    MoveAbsJ jHome\NoEOffs, vViaje, fine, tAct;
    bHayCaja := FALSE;               ! la caja vacia se pide con el primer pick
  ENDPROC

  !=======================================================================
  ! Lee los dos bits y fija plantilla, herramienta, puntos, paso y patron.
  ! Si cambia la receta con una caja a medias, la caja se reinicia (nPos=0)
  ! y debe reconciliarse el conteo con P1 antes de seguir.
  FUNC bool CargarPerfil()
    VAR num nRec;
    nRec := RecetaAct();
    IF nRec < 1 OR nRec > 3 RETURN FALSE;
    ! Cada delta atiende solo sus recetas; el otro ignora el pedido
    IF nDelta = 1 AND nRec = 3 RETURN FALSE;
    IF nDelta = 2 AND nRec <> 3 RETURN FALSE;
    IF nRec <> nRecetaAct THEN
      nPos := 0;
    ENDIF
    nRecetaAct := nRec;
    TEST nRec
    
    CASE 1:
      nFil := 2;  nCol := 3;  dx := 120;  dy := 130;  zAprox := 120;
      pPick := pPickY_1;  pCaja := pCajaY_1;  tAct := tVaso;
    CASE 2:
      nFil := 2;  nCol := 2;  dx := 180;  dy := 140;  zAprox := 150;
      pPick := pPickY_2;  pCaja := pCajaY_2;  tAct := tVaso;
    CASE 3:
      nFil := 2;  nCol := 3;  dx := 125;  dy := 140;  zAprox := 280;
      pPick := pPickY_3;  pCaja := pCajaY_3;  tAct := tBotella;
    ENDTEST
    RETURN TRUE;
  ENDFUNC

  !=======================================================================
  PROC Ciclo()
    VAR num fila;
    VAR num col;
    VAR robtarget pDejar;
    VAR bool bUltima;

    SetDO do_EnCiclo, 1;
    bNR_EnCiclo := TRUE;

    ! 0. Si este delta no tiene caja en posicion, pide una vacia por su banda frontal.
    !    Solo pasa cuando el pedido es de SU receta, asi la otra linea no recibe caja.
    IF NOT bHayCaja THEN
      PulseDO do_NuevaCajaVacia;
      WaitTime tCajaEntra;
      bHayCaja := TRUE;
    ENDIF

    ! 1. Crear un solo envase de la plantilla de la receta (Station Logic)
    TEST nRecetaAct
    CASE 1:
      PulseDO do_CrearVaso;
    CASE 2:
      PulseDO do_CrearVaso2;
    CASE 3:
      PulseDO do_CrearBotella;
    ENDTEST
    WaitTime 0.2;

    ! 2. Tomar el envase
    MoveJ Offs(pPick,0,0,zAprox), vViaje, z50, tAct;
    MoveL pPick, vToque, fine, tAct;
    SetDO do_Vacio, 1;
    WaitTime 0.1;
    MoveL Offs(pPick,0,0,zAprox), vAprox, z20, tAct;

    ! 3. Dejarlo en la posicion nPos de la caja
    fila := nPos DIV nCol;
    col := nPos MOD nCol;
    pDejar := Offs(pCaja, col*dx, fila*dy, 0);
    MoveJ Offs(pDejar,0,0,zAprox), vViaje, z50, tAct;
    MoveL pDejar, vToque, fine, tAct;
    SetDO do_Vacio, 0;
    WaitTime 0.1;                      ! verificar liberacion
    MoveL Offs(pDejar,0,0,zAprox), vAprox, z20, tAct;

    ! 4. Conteo y confirmacion
    nPicks := nPicks + 1;
    nPos := nPos + 1;
    bUltima := (nPos >= nFil * nCol);
    IF bUltima THEN
      ! Caja completa: el robot sube a home antes de cerrar la caja,
      ! asi la caja cerrada aparece y sale sin chocar con la ventosa
      MoveAbsJ jHome\NoEOffs, vViaje, fine, tAct;
      SetDO do_CajaLlena, 1;           ! primero CajaLlena...
      bNR_CajaLlena := TRUE;
      nPos := 0;
    ENDIF
    SetDO do_PickOk, 1;                ! ...y luego PickOk
    bNR_PickOk := TRUE;

    ! 5. Sostener hasta que P1 baje el pedido (un solo pick por pedido)
    WaitUntil NOT SolPick();
    SetDO do_PickOk, 0;
    bNR_PickOk := FALSE;
    SetDO do_CajaLlena, 0;
    bNR_CajaLlena := FALSE;
    IF bUltima THEN
      bHayCaja := FALSE;               ! la caja llena salio; la siguiente se pide con el proximo pick
    ENDIF
    SetDO do_EnCiclo, 0;
    bNR_EnCiclo := FALSE;
  ENDPROC

  !=======================================================================
  ! Entradas efectivas: senal di_ (Simulador de E/S o gateway) O variable de Node-RED
  FUNC bool Marcha()
    RETURN di_Marcha = 1 OR bNR_Marcha;
  ENDFUNC

  FUNC bool SolPick()
    RETURN di_SolPick = 1 OR bNR_SolPick;
  ENDFUNC

  FUNC num RecetaAct()
    IF nNR_Receta >= 1 AND nNR_Receta <= 3 RETURN nNR_Receta;
    RETURN di_RecetaBit0 + 2 * di_RecetaBit1;
  ENDFUNC

  !=======================================================================
  ! Enclavamiento: puerta abierta o cortina interrumpida
  TRAP tSeguridad
    IF bFalla RETURN;
    bFalla := TRUE;
    StopMove;
    SetDO do_Falla, 1;
    bNR_Falla := TRUE;
    ! Esperar condiciones seguras
    WaitUntil di_PuertaCerrada = 1 AND di_CortinaOK = 1;
    ! Rearme del operador: marcha debe bajar y volver a subir
    WaitUntil NOT Marcha();
    WaitUntil Marcha();
    SetDO do_Falla, 0;
    bNR_Falla := FALSE;
    bFalla := FALSE;
    StartMove;                         ! continua el mismo movimiento
  ENDTRAP

ENDMODULE
