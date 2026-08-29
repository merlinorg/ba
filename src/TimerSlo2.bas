   10 REM>TimerSlo2
   20 DEFFNtimerslo
   30 [OPT pass
   40 .speedlooperXXXX
   50 SWI "OS_ReadMonotonicTime"
   60 MOV12,0
   70 MOV11,#0
   80 MOV0,#&10C0:LDMIA0,{0}
   90 MOV1,#57344/4:.falopian
  100 STMIA0!,{11}
  110 SUBS1,1,#1:BNE falopian
  120 MOV4,#8:.maskinot
  130 MOV0,#&10C0:LDMIA0,{0}
  140 ADD1,4,4,LSL#2:MOV1,1,LSL#11:.tuber
  150 LDRB8,[0]:STRB8,[0],#1
  160 SUBS1,1,#1:BNE tuber
  170 SUBS4,4,#1:BNE maskinot
  180 SWI "OS_ReadMonotonicTime"
  190 SUB0,0,12
  200 CMP0,#&50:MOVMI0,#0:MOVPL0,#1
  210 STR0,tooslo
  220 MOVMIS15,14
  230 SWI "OS_WriteS"
  240 EQUS "Please insert chip 'MEMC1A'":DCB13:DCB10:EQUS "Press SPACE or click mouse to continue":DCB13:DCB10:DCB0:ALIGN
  250 .waitXXXX
  260 MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ fnaXXXX
  270 MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BNE waitXXXX
  280 .fnaXXXX
  290 .waitXXXX3:MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ waitXXXX3
  300 MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ waitXXXX3
  310 SWI "OS_WriteS"
  320 DCW3338:DCB7
  330 EQUS "Unfortunately, your computer does not":DCW3338:EQUS"run at sufficient speed for this demo":DCW3338:EQUS"probably as a result of the old MEMC":DCW3338:EQUS"chip.":DCW3338
  340 EQUS"To allow for timing, I must remove some":DCW3338:EQUS "stars.":DCW3338
  350 EQUS "Press SPACE or click mouse to continue":DCW3338:DCB0:ALIGN
  360 .waitXXXX2:MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ fnaXXXX2:MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BNE waitXXXX2:.fnaXXXX2
  370 MOVS 15,14
  380 .tooslo:DCD0
  390 ]=0
