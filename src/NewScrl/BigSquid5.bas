   10 REM>BigSquid5
   20 *SLOAD !!
   30 *SCHOOSE !!
   40 MODE1
   50 OFF
   60 LIBRARY"$.Library.LongUtils"
   70 DIMprint(15),back(15),char(15),lp(15)
   80 DIM code 131072
   90 FOR pass=0TO2STEP2
  100 P%=code
  110 [OPTpass
  120 .p0:FNprint0
  130 .p1:FNprint18
  140 .p2:FNprint915
  150 \0 -> ScreenAddress,   1 === Mask for this column
  160 \2 === y inc <<8,      3 === pixel position (0-15)
  170 .prcol:ADR4,bludge:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
  180 MOVNV0,0
  190 DCD r0:DCD r1:DCD r2:DCD r3:DCD r4:DCD r5:DCD r6:DCD r7:DCD r8:DCD r9:DCD r10:DCD r11:DCD r12:DCD r13:DCD r14:DCD r15
  200 .r0:FNh18(0)
  210 .r1:FNh18(1)
  220 .r2:FNh18(2)
  230 .r3:FNh18(3)
  240 .r4:FNh18(4)
  250 .r5:FNh18(5)
  260 .r6:FNh18(6)
  270 .r7:FNh18(7)
  280 .bludge:DCD0:DCD0
  290 .r8:FNh18(8)
  300 .r9:FNh915(9)
  310 .r10:FNh915(10)
  320 .r11:FNh915(11)
  330 .yincy:DCD0
  340 .scrposy:DCD0
  350 .r12:FNh915(12)
  360 .r13:FNh915(13)
  370 .r14:FNh915(14)
  380 .r15:FNh915(15)
  390 ]NEXT
  400 FORN%=0TO296
  410 A%=(N%>>2)+80*120+!&10C0
  420 B%=%110110101
  430 C%=(12<<8)*SIN(N%*PI/200)
  440 D%=N%AND15
  450 CALL prcol
  460 G=GET:NEXT
  470 END
  480  
  490 DEFFNh18(N%):IFpass=0char(N%)=P%
  500 [OPTpass
  510 MOV6,0:MOV5,#0:ADR3,char(N%):LDMIA3,{7-14}
  520 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
  530 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#2:ADDNE0,6,3,LSL#4:BNE lp(N%)
  540 ADR4,bludge:LDMIA4,{13,15}^
  550 ]char(N%)=FNget(N%):=0
  560  
  570 DEFFNh915(N%):IFpass=0char(N%)=P%
  580 [OPTpass
  590 STR0,scrposy:STR2,yincy:MOV2,#0:ADR3,char(N%):LDMIA3,{4-14}
  600 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
  610 LDRNE3,yincy:ADDNE2,3,2:MOVNE3,2,ASR#8:ADDNE3,3,3,LSL#2:LDRNE0,scrposy:ADDNE0,0,3,LSL#4:BNE lp(N%)
  620 ADR4,bludge:LDMIA4,{13,15}^
  630 ]char(N%)=FNget2(N%):=0
  640  
  650 DEFFNprint0:print(0)=P%:[OPTpass
  660 STMIA0,{7-8}:ADD0,0,#80:STMIA0,{9-10}:ADD0,0,#80:STMIA0,{11-12}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80
  670 STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{13-14}:ADD0,0,#80:STMIA0,{11-12}:ADD0,0,#80:STMIA0,{9-10}:ADD0,0,#80:STMIA0,{7-8}:B back(0)
  680 ]=0
  690  
  700 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
  710 FNt(X%*2,7):ADD0,0,#80:FNt(X%*2,9):ADD0,0,#80:FNt(X%*2,11):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80
  720 FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,13):ADD0,0,#80:FNt(X%*2,11):ADD0,0,#80:FNt(X%*2,9):ADD0,0,#80:FNt(X%*2,7):B back(X%)
  730 ]NEXT:=0
  740  
  750 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
  760 FNt2(X%*2,4,8,11):ADD0,0,#80:FNt2(X%*2,5,9,12):ADD0,0,#80:FNt2(X%*2,6,10,13):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80
  770 FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,7,10,14):ADD0,0,#80:FNt2(X%*2,6,10,13):ADD0,0,#80:FNt2(X%*2,5,9,12):ADD0,0,#80:FNt2(X%*2,4,8,11):B back(X%)
  780 ]NEXT:=0
  790  
  800 DEFFNt(N%,B%)LOCALA%,C%:N%=32-N%:C%=B%+1:[OPTpass
  810 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3,C%}
  820 ]=0
  830  
  840 DEFFNt2(N%,A%,B%,C%):N%=32-N%:[OPTpass
  850 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,A%,3,LSR#N%:STMIA0,{3,B%,C%}
  860 ]=0
  870  
  880 DEFFNget(A%)LOCALH%,Q%:H%=P%
  890 CLS:PLOT237,A%<<2,0
  900 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%!4=(!(4+80*Q%+!&10C0)):P%+=8:NEXT
  910 =H%
  920  
  930 DEFFNget2(A%)LOCALH%,Q%:H%=P%
  940 CLS:PLOT237,A%<<2,0
  950 Q%=(256-12)*80+!&10C0
  960 !P%=!Q%:P%!4=Q%!80:P%!8=Q%!160:P%!12=Q%!240:P%+=16
  970 !P%=Q%!4:P%!4=Q%!84:P%!8=Q%!164:P%+=12
  980 !P%=Q%!8:P%!4=Q%!88:P%!8=Q%!168:P%!12=Q%!248:P%+=16
  990 =H%
