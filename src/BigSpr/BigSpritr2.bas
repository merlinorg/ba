   10 REM>BigSpriter2
   20 REMwordalined,nomask
   30 *MODE121
   40 MODE121
   50 LIBRARY"$.Library.LongUtils"
   60 DIMcode 131072
   70 FORpass=0TO2STEP2
   80 P%=code
   90 [OPTpass
  100 .sprdat:FNalfi("SickSprDat")
  110 .codedata:FNalfi("BigCode")
  120 .store:DCD0:DCD0
  130 .nustore:DCD0:DCD0
  140 .spriter:\0=sprdata,1=x,2=y
  150 ADR12,store
  160 STMIA12,{13,14}
  170 FNadr(13,"codedata",1)
  180 MOV3,#&10C0:LDMIA3,{3}:ADD1,3,1:ADD2,2,2,LSL#1:ADD1,1,2,LSL#7
  190 LDMIA0!,{2}
  200 .loop
  210 ADR3,nustore:STMIA3,{1,2}
  220 LDMIA0!,{3-4}:ADD1,1,4:LDR5,[13,3,LSL#2]:MOV14,15:ADD15,13,5
  230 ADR3,nustore:LDMIA3,{1,2}:ADD1,1,#384:SUBS2,2,#1:BNE loop
  240 ADR12,store:LDMIA12,{13,15}^
  250 ]NEXT
  260 A%=sprdat:REPEATMOUSE X,Y,Z:B%=X>>2:C%=1023-Y>>2:WAIT:CALL spriter:UNTIL0
