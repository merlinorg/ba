   10 REM>BigSpr3FN
   20 DEFFNsisprfn
   30 [OPTpass
   40 .sprdat:FNalfi("SickSprDat")
   50 .sprdat2:FNalfi("PresentDat")
   60 .sprdel:FNalfi("SickSprGat")
   70 .sprdel2:FNalfi("PresentGat")
   80 .codedata:FNalfi("BigCode")
   90 .store:DCD0:DCD0
  100 .nustore:DCD0:DCD0
  110 .spriter:\0=sprdata,1=x,2=y
  120 ADR12,store
  130 STMIA12,{13,14}
  140 FNadr(13,"codedata",1)
  150 MOV3,#&10C0:LDMIA3,{3}:ADD1,3,1:ADD2,2,2,LSL#1:ADD1,1,2,LSL#7
  160 LDMIA0!,{2}
  170 .loop
  180 ADR3,nustore:STMIA3,{1,2}
  190 LDMIA0!,{3-4}:ADD1,1,4:LDR5,[13,3,LSL#2]:MOV14,15:ADD15,13,5
  200 ADR3,nustore:LDMIA3,{1,2}:ADD1,1,#384:SUBS2,2,#1:BNE loop
  210 ADR12,store:LDMIA12,{13,15}^
  220 .spriteG
  230 MOV3,#&10C0:LDMIA3,{3}:ADD1,3,1:ADD2,2,2,LSL#1:ADD1,1,2,LSL#7
  240 LDMIA0!,{2}
  250 .looG
  260 LDMIA0!,{3-4}:ADD8,1,4:MOV4,#0:MOV5,4:MOV6,4:MOV7,4:.log:STMIA8!,{4-7}:SUBS3,3,#4:BGT log
  270 ADD1,1,#384:SUBS2,2,#1:BNE looG:MOVS15,14
  280 ]=0
  290 A%=sprdat:REPEATMOUSE X,Y,Z:B%=X>>2:C%=1023-Y>>2:WAIT:CALL spriter:UNTIL0
