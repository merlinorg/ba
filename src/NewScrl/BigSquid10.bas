   10 REM>BigSquid10
   20 *SLOAD !!
   30 *SCHOOSE !!
   40 MODE1
   50 VDU19,1,16,64,64,64
   60 VDU19,2,16,128,128,128
   70 VDU19,3,16,255,255,255
   80 OFF
   90 LIBRARY"$.Library.LongUtils"
  100 DIMprint(39),back(39),char(39),lp(39)
  110 DIM code 131072
  120 FOR pass=0TO2STEP2
  130 P%=code
  140 [OPTpass
  150 STMFD13!,{14}
  160 .core:LDR5,booferpt:ADR6,eboofer:LDR10,sonewoovpt:FNadr(11,"esonewoov",1):.olp
  170 MOV4,#24:.xlp
  180 MOV0,#19:SWI "OS_Byte"
  190 MOV0,#22:FNadr(1,"osw",1):SWI "OS_Word":LDR1,scr:EOR1,1,#96*288:STR1,scr
  200 MOV12,10
  210 MOV7,5:MOV8,#15:LDR9,scradd:LDR0,scr:ADD9,9,0:BL cls:.ilp
  220 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  230 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  240 :AND3,9,#3:ADD3,4,3,LSL#2
  250 MOV0,3,LSR#4:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  260 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  270 STMFD13!,{4-12}:BL prcol:LDMFD13!,{4-12}
  280 ADD9,9,#6
  290 SUBS8,8,#1:BNE ilp
  300 TEQ4,#24:BEQ flipperwod
  310 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  320 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  330 :AND3,9,#3:ADD3,4,3,LSL#2
  340 MOVS0,3,LSR#4:BNE zarniwoo:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  350 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  360 STMFD13!,{4-12}:BL prcolr:LDMFD13!,{4-12}
  370 B flipperwod
  380 .zarniwoo
  390 ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  400 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  410 STMFD13!,{4-12}:BL prcolrr:LDMFD13!,{4-12}
  420 .flipperwod
  430 FNadr(11,"sonewoov",1):SUB10,10,#4:CMP10,11:ADDMI10,10,#esonewoov-sonewoov
  440 FNadr(11,"esonewoov",1)
  450 SUBS4,4,#3:BNE xlp
  460 ADD5,5,#4:CMP5,6:SUBPL5,5,#eboofer-boofer
  470 SWI "OS_ReadEscapeState"
  480 BCC olp
  490 LDMFD13!,{15}^
  500 .scradd:DCD !356
  510 DCB0:DCB0:DCB0:.osw:DCB2
  520 .scr:DCD0
  530 .booferpt:DCD boofer
  540 .sonewoovpt:DCD sonewoov
  550 .boofer
  560 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  570 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  580 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  590 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  600 .eboofer
  610 .sonewoov
  620 ]FORN%=1TO1024:!P%=((12<<8)*SIN(PI*N%*8/1024)<<16)+96*INT(268*(.5-.5*(SIN(PI*N%*8/1024)))):P%+=4:NEXT:[OPTpass
  630 .esonewoov
  640 .cls:STMFD13!,{0-9}:MOV0,#0:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#0:MOV6,#0:MOV7,#0:MOV8,#96*288/8/4/8:.clp
  650 STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}
  660 SUBS8,8,#1:BNE clp:LDMFD13!,{0-9}:MOVS15,14
  670 .p0:FNprint0
  680 .pr10:FNprrint0
  690 .p1:FNprint18
  700 .pr1:FNprrint18
  710 .p2:FNprint915
  720 .pr2:FNprrint915
  730 .prr2:FNprrrint915
  740 \0 -> ScreenAddress,   1 === Mask for this column
  750 \2 === y inc <<8,      3 === pixel position (0-15)
  760 .prcol:ADR4,bludge:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
  770 MOVNV0,0
  780 DCD r0:DCD r1:DCD r2:DCD r3:DCD r4:DCD r5:DCD r6:DCD r7:DCD r8:DCD r9:DCD r10:DCD r11:DCD r12:DCD r13:DCD r14:DCD r15
  790 .r0:FNh18(0)
  800 .r1:FNh18(1)
  810 .r2:FNh18(2)
  820 .r3:FNh18(3)
  830 .r4:FNh18(4)
  840 .r5:FNh18(5)
  850 .r6:FNh18(6)
  860 .r7:FNh18(7)
  870 .bludge:DCD0:DCD0
  880 .r8:FNh18(8)
  890 .r9:FNh915(9)
  900 .r10:FNh915(10)
  910 .r11:FNh915(11)
  920 .yincy:DCD0
  930 .scrposy:DCD0
  940 .billy:DCD0
  950 .r12:FNh915(12)
  960 .r13:FNh915(13)
  970 .r14:FNh915(14)
  980 .r15:FNh915(15)
  990 .prcolr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1000 MOVNV0,0
 1010 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rr9:DCD rr10:DCD rr11:DCD rr12:DCD rr13:DCD rr14:DCD rr15
 1020 .prcolrr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1030 MOVNV0,0
 1040 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rrr9:DCD rrr10:DCD rrr11:DCD rrr12:DCD rrr13:DCD rrr14:DCD rrr15
 1050 .rr0:FNrr18(0)
 1060 .rr1:FNrr18(1)
 1070 .rr2:FNrr18(2)
 1080 .rr3:FNrr18(3)
 1090 .rr4:FNrr18(4)
 1100 .rr5:FNrr18(5)
 1110 .rr6:FNrr18(6)
 1120 .rr7:FNrr18(7)
 1130 .rr8:FNrr18(8)
 1140 .bludger:DCD0:DCD0
 1150 .rr9:FNrr915(9)
 1160 .rr10:FNrr915(10)
 1170 .rr11:FNrr915(11)
 1180 .rr12:FNrr915(12)
 1190 .rr13:FNrr915(13)
 1200 .rr14:FNrr915(14)
 1210 .rr15:FNrr915(15)
 1220 .rrr9:FNrrr915(9)
 1230 .rrr10:FNrrr915(10)
 1240 .rrr11:FNrrr915(11)
 1250 .rrr12:FNrrr915(12)
 1260 .rrr13:FNrrr915(13)
 1270 .rrr14:FNrrr915(14)
 1280 .rrr15:FNrrr915(15)
 1290 .zam:SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1300 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0:MOVS15,14
 1310 FNcolswish
 1320 ]NEXT
 1330 G=GET
 1340 CALL zam
 1350 CALL code
 1360 END
 1370  
 1380 DEFFNh18(N%):IFpass=0char(N%)=P%
 1390 [OPTpass
 1400 MOV6,0:MOV5,#0:ADR3,char(N%):LDMIA3,{7-14}
 1410 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
 1420 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%)
 1430 ADR4,bludge:LDMIA4,{13,15}^
 1440 ]char(N%)=FNget(N%):=0
 1450  
 1460 DEFFNrr18(N%):IFpass=0char(N%+16)=P%
 1470 [OPTpass
 1480 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{11-14}
 1490 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 1500 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 1510 ADR4,bludger:LDMIA4,{13,15}^
 1520 ]char(N%+16)=FNget3(N%):=0
 1530  
 1540 DEFFNh915(N%):IFpass=0char(N%)=P%
 1550 [OPTpass
 1560 STR0,scrposy:STR2,yincy:MOV2,#0:ADR3,char(N%):LDMIA3,{3-14}
 1570 .lp(N%):MOVS1,1,ASR#1:STRCS2,billy:BCS print(N%):.back(N%):LDRCS2,billy
 1580 LDRNE3,yincy:ADDNE2,3,2:MOVNE3,2,ASR#8:ADDNE3,3,3,LSL#1:LDRNE0,scrposy:ADDNE0,0,3,LSL#5:LDRNE3,char(N%):BNE lp(N%)
 1590 ADR4,bludge:LDMIA4,{13,15}^
 1600 ]char(N%)=FNget2(N%):=0
 1610  
 1620 DEFFNrr915(N%):IFpass=0char(N%+16)=P%
 1630 [OPTpass
 1640 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{7-14}
 1650 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 1660 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 1670 ADR4,bludger:LDMIA4,{13,15}^
 1680 ]char(N%+16)=FNget(N%):=0
 1690  
 1700 DEFFNrrr915(N%):IFpass=0char(N%+24)=P%
 1710 [OPTpass
 1720 MOV6,0:MOV5,#0:ADR3,char(N%+24):LDMIA3,{11-14}
 1730 .lp(N%+24):MOVS1,1,ASR#1:BCS print(N%+24):.back(N%+24)
 1740 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+24)
 1750 ADR4,bludger:LDMIA4,{13,15}^
 1760 ]char(N%+24)=FNget3(N%):=0
 1770  
 1780 DEFFNprrint0:print(16)=P%:[OPTpass
 1790 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 1800 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(16)
 1810 ]=0
 1820 DEFFNprint0:print(0)=P%:[OPTpass
 1830 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 1840 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(0)
 1850 ]=0
 1860  
 1870 DEFFNprrint18:FORX%=1TO8:print(X%+16)=P%:[OPTpass
 1880 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 1890 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+16)
 1900 ]NEXT:=0
 1910  
 1920 DEFFNprrrint915:FORX%=9TO15:print(X%+24)=P%:[OPTpass
 1930 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 1940 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+24)
 1950 ]NEXT:=0
 1960  
 1970 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
 1980 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 1990 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%)
 2000 ]NEXT:=0
 2010  
 2020 DEFFNprrint915:FORX%=9TO15:print(X%+16)=P%:[OPTpass
 2030 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2040 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%+16)
 2050 ]NEXT:=0
 2060  
 2070 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
 2080 FNt2(X%*2,3,7,11):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96
 2090 FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,3,7,11):B back(X%)
 2100 ]NEXT:=0
 2110  
 2120  
 2130 DEFFNt0(N%,B%):N%=32-N%:[OPTpass
 2140 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3}
 2150 ]=0
 2160  
 2170 DEFFNt(N%,B%)LOCALA%,C%:N%=32-N%:C%=B%+1:[OPTpass
 2180 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3,C%}
 2190 ]=0
 2200  
 2210 DEFFNt2(N%,A%,B%,C%):N%=32-N%:[OPTpass
 2220 LDMIA0,{2}:MOV2,2,LSL#N%:ORR2,A%,2,LSR#N%:STMIA0,{2,B%,C%}
 2230 ]=0
 2240  
 2250 DEFFNget(A%)LOCALH%,Q%:H%=P%
 2260 CLS:PLOT237,A%<<2,0
 2270 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%!4=(!(4+80*Q%+!&10C0)):P%+=8:NEXT
 2280 =H%
 2290  
 2300 DEFFNget3(A%)LOCALH%,Q%:H%=P%
 2310 CLS:PLOT237,A%<<2,0
 2320 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%+=4:NEXT
 2330 =H%
 2340  
 2350 DEFFNget2(A%)LOCALH%,Q%:H%=P%
 2360 CLS:PLOT237,A%<<2,0
 2370 Q%=(256-12)*80+!&10C0
 2380 !P%=!Q%:P%!4=Q%!80:P%!8=Q%!160:P%!12=Q%!240:P%+=16
 2390 !P%=Q%!4:P%!4=Q%!84:P%!8=Q%!164:P%!12=Q%!244:P%+=16
 2400 !P%=Q%!8:P%!4=Q%!88:P%!8=Q%!168:P%!12=Q%!248:P%+=16
 2410 =H%
 2420 DEFFNcolswish
 2430 [OPTpass
 2440 .old_handle         ; Branch to old handler
 2450 B &038006B8
 2460 .handler            ; The new interupt handler.
 2470 STMFD 13!,{0-4}
 2480 MOV 0,#&3200000     ; IOC address
 2490 LDRB 1,[0,#&14]     ; Check who has interupted the big guy!
 2500 TST 1,#1<<3         ; Is it vsync?
 2510 BNE vsync           ; Yes? branch to vsync code then.
 2520 TST 1,#1<<6         ; Is it timer1?
 2530 BNE timer1          ; If so branch to timer1 code.
 2540 LDMFD 13!,{0-2}     ; It's none of them? - Piss off then!
 2550 B old_handle
 2560 .TST EQUD 0
 2570 .vsync              ; Code executed on vsync
 2580 LDR 1,first         ; Set timer1 to first setting...
 2590 STRB 1,[0,#&50]     ; (Lo byte)
 2600 MOV 1,1,LSR#8
 2610 STRB 1,[0,#&54]     ; (Hi byte)
 2620 STRB 1,[0,#&58]     ; ...and let it ripp!
 2630 MOV 1,#1<<6         ; Clear timer1 interupt
 2640 STRB 1,[0,#&14]
 2650 MOV0,#0:STR 0,shift
 2660 MOV0,#1:STR0,ship
 2670 LDR0,colew:SUBS0,0,#1:ADDMI0,0,#96:STR0,colour:STR0,colew
 2680 LDMFD 13!,{0-2}     ; I've had enough of this, lets leave.
 2690 B old_handle
 2700 .first EQUD 1365
 2710 .diam EQUD 400
 2720 .addsub EQUD 0
 2730 .timer1             ; Timer1 interupt code.
 2740 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
 2750 STRB 1,[0,#&14]
 2760 LDR 1,diam          ; Set timer going again
 2770 STRB 1,[0,#&50]
 2780 MOV 1,1,LSR#8
 2790 STRB 1,[0,#&54]
 2800 LDR 1,colour        ; Lets display another colour this time.
 2810 ADD 1,1,#1          ; Already in VIDC palette form
 2820 CMP1,#96:SUBPL1,1,#96       ; (&00F full red to &000 black)
 2830 STR 1,colour        ; Changing palette entry 0 so value not ORRed
 2840 :AND2,1,#96:AND1,1,#31:MOV2,2,LSR#3:STR2,shift
 2850 CMP 1,#15
 2860 RSBGT 1,1,#31
 2870 LDR2,ship:MOVS2,2:MOVNE1,#0:STRNE1,ship
 2880 LDR 2,colour        ; Shift faded colour to R,G, or B
 2890 CMP 2,#0
 2900 BNE palette
 2910 LDR 2,shift
 2920 ADD 2,2,#4
 2930 CMP 2,#8
 2940 MOVGT 2,#0
 2950 .palette            ; Update palette
 2960 LDR 2,shift         ; Change to R,G or B
 2970 CMP 2,#8:MOVGT 2,#0
 2980 MOV 1,1,LSL2
 2990 MOV 0,#&3400000     ; VIDC address
 3000 ORR 2,1,#14<<26
 3010 ORR 3,2,#14<<26
 3020 ORR 4,2,#14<<26
 3030 STMIA0,{1-4}
 3040 BIC1,1,#255<<26:ORR 1,1,#20<<26     ; Also set palette entry 16
 3050 ORR 1,1,#16<<26     ; Also set palette entry 16
 3060 STR 1,[0,#4]
 3070 LDMFD 13!,{0-2}     ; OK, that's all for now...
 3080 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
 3090 .colour EQUD 0
 3100 .colew:DCD0
 3110 .shift  EQUD 0
 3120 .ship:DCD0
 3130 .init               ; Set up new handler etc
 3140 SWI "OS_IntOff"
 3150 SWI "OS_EnterOS"    ; SVC mode please.
 3160 MOV 2,15            ; Remember PSR for returning
 3170 MOV 0,#&3200000     ; IOC address
 3180 MOV 1,#255          ; Ensure vsync interupt's first.
 3190 STRB 1,[0,#&50]
 3200 STRB 1,[0,#&54]
 3210 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
 3220 STRB 1,IRQA
 3230 LDRB 1,[0,#&28]
 3240 STRB 1,IRQB
 3250 LDRB 1,[0,#&38]
 3260 STRB 1,FIQ
 3270 ORR 1,2,#12<<24     ; Turn off all interupts
 3280 TEQP 1,#0
 3290 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 3300 STRB 1,[0,#&18]
 3310 MOV 1,#2+128+4 ; 4 seems to be Serial...
 3320 STRB 1,[0,#&28]
 3330 MOV 1,#0            ; All fast interupts off
 3340 STRB 1,[0,#&38]
 3350 TEQP 2,#3           ; Everything's set so lets go...
 3360 MOVNV 0,0
 3370 MOV 15,14
 3380 .IRQA EQUD 0
 3390 .IRQB EQUD 0
 3400 .FIQ  EQUD 0
 3410 .off                ; I'm sick of this, turn it off!
 3420 SWI "OS_EnterOS"    ; SVC mode of course
 3430 MOV 2,15
 3440 MOV 0,#&3200000
 3450 ORR 1,2,#12<<24     ; Turn off all interupts
 3460 TEQP 1,#0
 3470 LDR 1,IRQA          ; Reset interupt masks
 3480 STRB 1,[0,#&18]
 3490 LDR 1,IRQB
 3500 STRB 1,[0,#&28]
 3510 LDR 1,FIQ
 3520 STRB 1,[0,#&38]
 3530 TEQP 2,#3           ; Reset entry state
 3540 MOVNV 0,0
 3550 MOV 0,#20:SWI 0     ; Reset colours
 3560 MOV 15,14
 3570 ]
 3580 =0
 3590 DEFPROCon
 3600 P%=&18:[OPT2:B handler:]
 3610 CALL init
 3620 ENDPROC
 3630 DEFPROCoff
 3640 P%=&18:[OPT2:B &38006B8:]
 3650 CALL off
 3660 ENDPROC
