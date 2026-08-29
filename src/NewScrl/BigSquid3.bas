   10 REM>BigSquid3
   20 LIBRARY"$.Library.LongUtils"
   30 DIMprint(15)
   40 DIM code 131072
   50 FOR pass=0TO2STEP2
   60 P%=code
   70 [OPTpass
   80 .chars:FNalfi("CharDat")
   90 .p0:FNprint0
  100 .p1:FNprint18
  110 .p2:FNprint915
  111 \0 -> ScreenAddress<<4, 1 === Mask for this column, 2 === pixel position (0-15), 3 === y inc <<4
  120 .prchr
  130 STMFD13!,{14}
  150 ]NEXT
  160 MODE1
  170 G=GET
  180 A%=0:CALL prchr
  190  
  200 DEFFNprint0:print(0)=P%:[OPTpass
  210 STMIA0,{4-5}:ADD0,0,#80:STMIA0,{7-8}:ADD0,0,#80:STMIA0,{10-11}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80
  220 STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{10-11}:ADD0,0,#80:STMIA0,{7-8}:ADD0,0,#80:STMIA0,{4-5}:B back(0)
  230 ]=0
  240  
  250 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
  260 FNt(X%*2,4):ADD0,0,#80:FNt(X%*2,7):ADD0,0,#80:FNt(X%*2,10):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80
  270 FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,10):ADD0,0,#80:FNt(X%*2,7):ADD0,0,#80:FNt(X%*2,4):B back(X%)
  280 ]NEXT:=0
  290  
  300 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
  310 FNt2(X%*2,4,8,11):ADD0,0,#80:FNt2(X%*2,5,9,12):ADD0,0,#80:FNt2(X%*2,6,10,13):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80
  320 FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,6,10,13):ADD0,0,#80:FNt2(X%*2,5,9,12):ADD0,0,#80:FNt2(X%*2,4,8,11):B back(X%)
  330 ]NEXT:=0
  340  
  350 DEFFNt(N%,B%)LOCALA%,C%:A%=B%-1:C%=B%+1:[OPTpass
  360 LDMIA0,{A%}:MOVA%,A%,LSL#N%:ORRA%,B%,A%,LSR#N%:STMIA0,{A%,C%}
  370 ]=0
  380  
  390 DEFFNt2(N%,A%,B%,C%):[OPTpass
  400 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,A%,3,LSR#N%:STMIA0,{3,B%,C%}
  410 ]=0
