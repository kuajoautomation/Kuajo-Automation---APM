MODULE Module1
    PERS tooldata tVaso:=[TRUE,[[0,0,0],[0.707107,0,0,0.707107]],[0.26,[0,0,28],[1,0,0,0],0,0,0]];
    PERS tooldata tBotella:=[TRUE,[[0,0,0],[0.707107,0,0,0.707107]],[0.26,[0,0,28],[1,0,0,0],0,0,0]];
    CONST robtarget pCajaY_1:=[[-70,-65,-1120],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pCajaY_2:=[[-40,-70,-1110],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pCajaY_3:=[[-70,-65,-1220],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPickY_1:=[[-300,0,-1140],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPickY_2:=[[-300,0,-1110],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    CONST robtarget pPickY_3:=[[-300,0,-1230],[0,1,0,0],[0,0,0,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
    PROC Path_10()
        MoveL pCajaY_1,v1000,z100,tVaso\WObj:=wobj0;
        MoveL pCajaY_2,v1000,z100,tVaso\WObj:=wobj0;
        MoveL pCajaY_3,v1000,z100,tVaso\WObj:=wobj0;
        MoveL pPickY_1,v1000,z100,tVaso\WObj:=wobj0;
        MoveL pPickY_2,v1000,z100,tVaso\WObj:=wobj0;
        MoveL pPickY_3,v1000,z100,tVaso\WObj:=wobj0;
    ENDPROC
ENDMODULE