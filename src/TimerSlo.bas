   10 REM>TimerSlo
   20 DEFFNtimerslo
   30 [OPT pass
   40 .speedlooperXXXX
   41 MOV12,#256
   42 .looperslomer:MOV0,#19:SWI "OS_Byte":SUBS12,12,#1:BNE looperslomer
   50 SWI "OS_ReadMonotonicTime"
   60 MOV12,0
   70 MOV0,#&10C0:LDMIA0,{0}
   80 MOV1,#&100000
   90 .looperXXXX
  100 ADD2,1,1,ASL#13
  110 SUB3,2,2,ASR#11
  120 SUB4,3,2,ASR#12
  130 SUB5,3,2,ASL#11
  140 SUB6,5,4,ASR#3
  150 SUB7,5,2,ASR#17
  160 SUB8,6,4,ASR#15
  170 STMIA0,{0-14}
  180 SUBS1,1,#1
  190 BNE looperXXXX
  200 MOV1,#0:MOV2,1:MOV3,1:STMIA0!,{1-3}:STMIA0!,{1-3}:STMIA0!,{1-3}:STMIA0!,{1-3}:STMIA0!,{1-3}
  210 SWI "OS_ReadMonotonicTime"
  220 SUB0,0,12
  230 CMP0,#544:MOVMI0,#0:MOVPL0,#1:\536
  240 STR0,tooslo
  250 MOVMIS15,14
  260 SWI "OS_WriteS"
  270 EQUS "Please insert chip 'MEMC1A'":DCB13:DCB10:EQUS "Press SPACE or click mouse to continue":DCB13:DCB10:DCB0:ALIGN
  280 .waitXXXX
  290 MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ fnaXXXX
  300 MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BNE waitXXXX
  310 .fnaXXXX
  320 .waitXXXX3:MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ waitXXXX3
  330 MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ waitXXXX3
  340 SWI "OS_WriteS"
  350 DCW3338:DCB7
  360 EQUS "Unfortunately, your computer does not":DCW3338:EQUS"run at sufficient speed for this demo":DCW3338:EQUS"probably as a result of the old MEMC":DCW3338:EQUS"chip.":DCW3338
  370 EQUS"To allow for timing, I must remove some":DCW3338:EQUS "stars.":DCW3338
  380 EQUS "Press SPACE or click mouse to continue":DCW3338:DCB0:ALIGN
  390 .waitXXXX2:MOV0,#129:MOV2,#255:MVN1,#98:SWI "OS_Byte":AND3,1,2:CMP3,#255:BEQ fnaXXXX2:MOV0,#129:MOV2,#255:MVN1,#9:SWI "OS_Byte":AND3,1,2:CMP3,#255:BNE waitXXXX2:.fnaXXXX2
  400 MOVS 15,14
  410 .tooslo:DCD0
  420 ]=0
