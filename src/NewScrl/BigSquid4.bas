   10 REM>BigSquid4
   20 LIBRARY"$.Library.LongUtils"
   30 DIMprint(15),back(15),char(15),lp(15)
   40 DIM code 131072
   50 FOR pass=0TO2STEP2
   60 P%=code
   70 [OPTpass
   80 .p0:FNprint0
   90 .p1:FNprint18
  100 .p2:FNprint915
  110 \0 -> ScreenAddress,   1 === Mask for this column
  120 \2 === y inc <<8,      3 === pixel position (0-15)
  130 .prcol:ADR4,bludge:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
  140 MOVNV0,0
  150 DCD r0:DCD r1:DCD r2:DCD r3:DCD r4:DCD r5:DCD r6:DCD r7:DCD r8:DCD r9:DCD r10:DCD r11:DCD r12:DCD r13:DCD r14:DCD r15
  160 .bludge:DCD0:DCD0
  170 .yincy:DCD0
  180 .scrposy:DCD0
  190 .r0:FNh18(0)
  200 .r1:FNh18(1)
  210 .r2:FNh18(2)
  220 .r3:FNh18(3)
  230 .r4:FNh18(4)
  240 .r5:FNh18(5)
  250 .r6:FNh18(6)
  260 .r7:FNh18(7)
  270 .r8:FNh18(8)
  280 .r9:FNh915(9)
  290 .r10:FNh915(10)
  300 .r11:FNh915(11)
  310 .r12:FNh915(12)
  320 .r13:FNh915(13)
  330 .r14:FNh915(14)
  340 .r15:FNh915(15)
  350 ]NEXT
  360 MODE1
  370 END
  380  
  390 DEFFNh18(N%):char(N%)=P%:[OPTpass
  400 MOV6,0:MOV5,#0:ADR3,char(N%):LDMIA3,{7-14}
  410 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
  420 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#2:ADDNE0,6,3,LSL#4:BNE lp(N%)
  430 ADR4,bludge:LDMIA4,{13,15}^
  440 ]=0
  450  
  460 DEFFNh915(N%):char(N%)=P%:[OPTpass
  470 STR0,scrposy:STR2,yincy:MOV2,#0:ADR3,char(N%):LDMIA3,{4-14}
  480 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
  490 LDRNE3,yincy:ADDNE2,3,2:MOVNE3,2,ASR#8:ADDNE3,3,3,LSL#2:LDRNE0,scrposy:ADDNE0,0,3,LSL#4:BNE lp(N%)
  500 ADR4,bludge:LDMIA4,{13,15}^
  510 ]=0
  520  
  530 DEFFNprint0:print(0)=P%:[OPTpass
  540 STMIA0,{4-5}:ADD0,0,#80:STMIA0,{7-8}:ADD0,0,#80:STMIA0,{10-11}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80
  550 STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{10-11}:ADD0,0,#80:STMIA0,{7-8}:ADD0,0,#80:STMIA0,{4-5}:B back(0)
  560 ]=0
  570  
  580 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
  590 FNt(X%*2,7):ADD0,0,#80:FNt(X%*2,9):ADD0,0,#80:FNt(X%*2,11):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80
  600 FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,11):ADD0,0,#80:FNt(X%*2,9):ADD0,0,#80:FNt(X%*2,7):B back(X%)
  610 ]NEXT:=0
  620  
  630 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
  640 FNt2(X%*2,4,8,11):ADD0,0,#80:FNt2(X%*2,5,9,12):ADD0,0,#80:FNt2(X%*2,6,10,13):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80
  650 FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,6,10,13):ADD0,0,#80:FNt2(X%*2,5,9,12):ADD0,0,#80:FNt2(X%*2,4,8,11):B back(X%)
  660 ]NEXT:=0
  670  
  680 DEFFNt(N%,B%)LOCALA%,C%:C%=B%+1:[OPTpass
  690 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3,C%}
  700 ]=0
  710  
  720 DEFFNt2(N%,A%,B%,C%):[OPTpass
  730 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,A%,3,LSR#N%:STMIA0,{3,B%,C%}
  740 ]=0
