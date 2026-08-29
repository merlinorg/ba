   10 REM>TimerSlo3
   20 DEFFNtimerslo
   30 [OPT pass
   40 .speedlooperXXXX
   50 MOV0,#&110:ADD0,0,#2:LDRB0,[0]:ANDS0,0,#1:MOVNE0,#0:MOVEQ0,#1
   60 STR0,tooslo
   70 MOVNES15,14
   80 SWI "OS_WriteS"
   90 EQUS "Please insert chip 'MEMC1A'":DCB13:DCB10:EQUS "Press SPACE or click mouse to continue":DCB13:DCB10:DCB0:ALIGN
  100 .waitXXXX
  110 MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ fnaXXXX
  120 MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BNE waitXXXX
  130 .fnaXXXX
  140 .waitXXXX3:MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ waitXXXX3
  150 MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ waitXXXX3
  160 SWI "OS_WriteS"
  170 DCW3338:DCB7
  180 EQUS "Unfortunately, your computer does not":DCW3338:EQUS"run at sufficient speed for this demo":DCW3338:EQUS"probably as a result of the old MEMC":DCW3338:EQUS"chip.":DCW3338
  190 EQUS"To allow for timing, I must remove some":DCW3338:EQUS "stars.":DCW3338
  200 EQUS "Press SPACE or click mouse to continue":DCW3338:DCB0:ALIGN
  210 .waitXXXX2:MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ fnaXXXX2:MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BNE waitXXXX2:.fnaXXXX2
  220 MOVS 15,14
  230 .tooslo:DCD0
  240 ]=0
