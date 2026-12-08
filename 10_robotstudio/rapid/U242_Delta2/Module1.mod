MODULE Module1
    CONST robtarget pCajaY_1:=[[-70,1235,-1260],[1,0,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    PERS tooldata tBotella:=[TRUE,[[0,0,0],[0.707107,0,0,0.707107]],[0.26,[0,0,28],[1,0,0,0],0,0,0]];
    PERS tooldata tVaso:=[TRUE,[[0,0,0],[0.707107,0,0,0.707107]],[0.26,[0,0,28],[1,0,0,0],0,0,0]];
    CONST robtarget pCajaY_2:=[[-225,80,-1150],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pCajaY_3:=[[-70,-80,-1150],[0,1,0,0],[0,-1,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPickY_1:=[[-225,80,-1150],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPickY_2:=[[-225,80,-1150],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPickY_3:=[[-300,0,-1160],[0,1,0,0],[0,-1,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    PROC Path_10()
        MoveL pCajaY_1,v1000,z100,tBotella\WObj:=wobj0;
        MoveL pCajaY_2,v1000,z100,tBotella\WObj:=wobj0;
        MoveL pCajaY_3,v1000,z100,tBotella\WObj:=wobj0;
        MoveL pPickY_1,v1000,z100,tBotella\WObj:=wobj0;
        MoveL pPickY_2,v1000,z100,tBotella\WObj:=wobj0;
        MoveL pPickY_3,v1000,z100,tBotella\WObj:=wobj0;
    ENDPROC
ENDMODULE