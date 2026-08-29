   10 REM>BigSpr2FN
   20 DEFFNsisprfn
   30 [OPTpass
   40 .sprdat:FNalfi("SickSprDat")
   41 .sprdat2:FNalfi("PresentDat")
   50 .codedata:FNalfi("BigCode")
   60 .store:DCD0:DCD0
   70 .nustore:DCD0:DCD0
   80 .spriter:\0=sprdata,1=x,2=y
   90 ADR12,store
  100 STMIA12,{13,14}
  110 FNadr(13,"codedata",1)
  120 MOV3,#&10C0:LDMIA3,{3}:ADD1,3,1:ADD2,2,2,LSL#1:ADD1,1,2,LSL#7
  130 LDMIA0!,{2}
  140 .loop
  150 ADR3,nustore:STMIA3,{1,2}
  160 LDMIA0!,{3-4}:ADD1,1,4:LDR5,[13,3,LSL#2]:MOV14,15:ADD15,13,5
  170 ADR3,nustore:LDMIA3,{1,2}:ADD1,1,#384:SUBS2,2,#1:BNE loop
  180 ADR12,store:LDMIA12,{13,15}^
  190 ]=0
  200 A%=sprdat:REPEATMOUSE X,Y,Z:B%=X>>2:C%=1023-Y>>2:WAIT:CALL spriter:UNTIL0
