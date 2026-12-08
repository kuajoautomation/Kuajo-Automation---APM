MODULE Module1
    PERS tooldata tGripper:=[TRUE,[[0,0,225],[1,0,0,0]],[12.6,[3.4,0,122.2],[1,0,0,0],0,0,0]];
    CONST robtarget pRecoger_10:=[[1550,0,900],[0,1,0,0],[0,0,2,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    PERS bool bMarcha := TRUE;     ! TRUE = trabajar, FALSE = parar (viene por MQTT)

    CONST jointtarget jHome := [[0,0,0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST speeddata vViaje := [3000, 1000, 5000, 1000];   ! traslados
    CONST speeddata vAprox := [1500, 700, 5000, 1000];    ! aproximación
    CONST speeddata vToque := [400, 500, 5000, 1000];     ! contacto
    VAR robtarget pDejar;
    CONST num dx := 400;
    CONST num dy := 300;
    CONST num dz := 200;
    CONST num zSeg := 1150;

    ! Patrón del pallet: 2 x 2 x 1 = 4 cajas (CajasPorPallet = 4 en el contrato)
    CONST num nFil := 2;
    CONST num nCol := 2;
    CONST num nCap := 1;

    !*********************
    ! IRB 460 · Paletizado U-241
    ! Toma las cajas cerradas que llenan los deltas (las crea SC_Alimentador)
    !*********************
    PROC main()
      SetDO doVacio, 0;
      MoveAbsJ jHome\NoEOffs, vViaje, fine, tGripper;
      WHILE TRUE DO
        Paletizar;
        MoveAbsJ jHome\NoEOffs, vViaje, fine, tGripper;
        SetDO doPalletLleno, 1;      ! el pallet sale
        WaitTime 4;
        SetDO doPalletLleno, 0;      ! se detiene
        PulseDO doReponerPallet;     ! se borran las cajas y vuelve el pallet vacío
        WaitTime 0.5;
      ENDWHILE
    ENDPROC

    PROC Paletizar()
      ConfJ \Off;  ConfL \Off;
      FOR capa FROM 0 TO nCap-1 DO
        FOR fila FROM 0 TO nFil-1 DO
          FOR col FROM 0 TO nCol-1 DO
            Recoger;
            pDejar := pRecoger_10;
            pDejar.trans := [dx/2 + col*dx, dy/2 + fila*dy, dz*(capa+1)];
            Dejar;
          ENDFOR
        ENDFOR
      ENDFOR
    ENDPROC

    PROC Recoger()
      IF bMarcha = FALSE THEN
        MoveAbsJ jHome\NoEOffs, vViaje, fine, tGripper;
        WaitUntil bMarcha = TRUE;
      ENDIF
      WaitDI diCajaLista, 1;             ! un delta terminó una caja y apareció en la mesa
      MoveJ Offs(pRecoger_10,0,0,400), vViaje, z100, tGripper;
      MoveL pRecoger_10, vToque, fine, tGripper;
      SetDO doVacio, 1;  WaitTime 0.1;
      MoveL Offs(pRecoger_10,0,0,400), vViaje, z100, tGripper;
      PulseDO doCajaTomada;              ! libera la mesa (resetea el latch del alimentador)
    ENDPROC

    PROC Dejar()
      VAR robtarget pArriba;
      pArriba := pDejar;
      pArriba.trans.z := zSeg;
      MoveJ pArriba, vViaje, z100, tGripper\WObj:=wobjPallet;
      MoveL Offs(pDejar,0,0,100), vAprox, z20, tGripper\WObj:=wobjPallet;
      MoveL pDejar, vToque, fine, tGripper\WObj:=wobjPallet;
      SetDO doVacio, 0;  WaitTime 0.1;
      MoveL pArriba, vViaje, z100, tGripper\WObj:=wobjPallet;
    ENDPROC
ENDMODULE