   10 REM>BigSquid11
   20 *SLOAD !!
   30 *SCHOOSE !!
   40 MODE1
   50 VDU19,1,16,64,64,64
   60 VDU19,2,16,128,128,128
   70 VDU19,3,16,255,255,255
   80 OFF
   90 LIBRARY"$.Library.LongUtils"
  100 DIMprint(55),back(55),char(55),lp(55)
  110 DIM code 131072
  120 FOR pass=0TO2STEP2
  130 P%=code
  140 [OPTpass
  150 STMFD13!,{14}
  160 .core:LDR5,booferpt:ADR6,eboofer:LDR10,sonewoovpt:FNadr(11,"esonewoov",1):.olp
  170 MOV4,#23:.xlp
  180 MOV0,#19:SWI "OS_Byte"
  190 TEQ4,#24:BNE ogle
  200 FNadr(0,"fadein",1):LDR1,[0]:LDR2,fadir:ADDS1,1,2:RSBMI2,2,#0:MOVMI1,#0:CMP1,#16:RSBPL2,2,#0:MOVPL1,#15:STR2,fadir:STR1,[0]
  210 .ogle
  220 MOV0,#22:FNadr(1,"osw",1):SWI "OS_Word":LDR1,scr:EOR1,1,#96*288:STR1,scr
  230 MOV12,10
  240 SWI "OS_ReadC"
  250 MOV7,5:MOV8,#15:LDR9,scradd:LDR0,scr:ADD9,9,0:BL cls
  260 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov:MOV2,1,ASR#16:BIC1,1,2,LSL#16
  270 :SUB3,4,#8:ADD0,9,1:AND3,3,#15
  280 \AND3,9,#3:\ADD3,4,3,LSL#2
  290 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer:STMFD13!,{4-12}:BL prcoll:LDMFD13!,{4-12}
  300 .ilp
  310 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  320 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  330 :AND3,9,#3:ADD3,4,3,LSL#2
  340 MOV0,3,LSR#4:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  350 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  360 STMFD13!,{4-12}:BL prcol:LDMFD13!,{4-12}
  370 ADD9,9,#6
  380 SUBS8,8,#1:BNE ilp
  390 TEQ4,#24:BEQ flipperwod
  400 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  410 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  420 :AND3,9,#3:ADD3,4,3,LSL#2
  430 MOVS0,3,LSR#4:BNE zarniwoo:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  440 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  450 STMFD13!,{4-12}:TEQ4,#0:BLNE prcolr:BLEQ prcol:LDMFD13!,{4-12}
  460 B flipperwod
  470 .fadir:DCD1
  480 .zarniwoo
  490 ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  500 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  510 STMFD13!,{4-12}:BL prcolrr:LDMFD13!,{4-12}
  520 .flipperwod
  530 FNadr(11,"sonewoov",1):SUB10,10,#4:CMP10,11:ADDMI10,10,#esonewoov-sonewoov
  540 FNadr(11,"esonewoov",1)
  550 SUBS4,4,#1:BPL xlp
  560 ADD5,5,#4:CMP5,6:SUBPL5,5,#eboofer-boofer
  570 SWI "OS_ReadEscapeState"
  580 BCC olp
  590 LDMFD13!,{15}^
  600 .scradd:DCD !356
  610 DCB0:DCB0:DCB0:.osw:DCB2
  620 .scr:DCD0
  630 .booferpt:DCD boofer
  640 .sonewoovpt:DCD sonewoov
  650 .boofer
  660 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  670 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  680 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  690 DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF:DCD &7FFFFF
  700 .eboofer
  710 .sonewoov
  720 ]FORN%=1TO1024:!P%=((12<<8)*SIN(PI*N%*8/1024)<<16)+96*INT(268*(.5-.5*(SIN(PI*N%*8/1024)))):P%+=4:NEXT:[OPTpass
  730 .esonewoov
  740 .cls:STMFD13!,{0-9}:MOV0,#0:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#0:MOV6,#0:MOV7,#0:MOV8,#96*288/8/4/8:.clp
  750 STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}
  760 SUBS8,8,#1:BNE clp:LDMFD13!,{0-9}:MOVS15,14
  770 .p0:FNprint0
  780 .pl0:FNplint48
  790 .pr10:FNprrint0
  800 .p1:FNprint18
  810 .pr1:FNprrint18
  820 .pl1:FNplint18
  830 .p2:FNprint915
  840 .pr2:FNprrint915
  850 .prr2:FNprrrint915
  860 \0 -> ScreenAddress,   1 === Mask for this column
  870 \2 === y inc <<8,      3 === pixel position (0-15)
  880 .prcol:ADR4,bludge:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
  890 MOVNV0,0
  900 DCD r0:DCD r1:DCD r2:DCD r3:DCD r4:DCD r5:DCD r6:DCD r7:DCD r8:DCD r9:DCD r10:DCD r11:DCD r12:DCD r13:DCD r14:DCD r15
  910 .r0:FNh18(0)
  920 .r1:FNh18(1)
  930 .r2:FNh18(2)
  940 .r3:FNh18(3)
  950 .r4:FNh18(4)
  960 .r5:FNh18(5)
  970 .r6:FNh18(6)
  980 .r7:FNh18(7)
  990 .bludge:DCD0:DCD0
 1000 .r8:FNh18(8)
 1010 .r9:FNh915(9)
 1020 .r10:FNh915(10)
 1030 .r11:FNh915(11)
 1040 .yincy:DCD0
 1050 .scrposy:DCD0
 1060 .billy:DCD0
 1070 .r12:FNh915(12)
 1080 .r13:FNh915(13)
 1090 .r14:FNh915(14)
 1100 .r15:FNh915(15)
 1110 .prcolr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1120 MOVNV0,0
 1130 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rr9:DCD rr10:DCD rr11:DCD rr12:DCD rr13:DCD rr14:DCD rr15
 1140 .prcolrr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1150 MOVNV0,0
 1160 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rrr9:DCD rrr10:DCD rrr11:DCD rrr12:DCD rrr13:DCD rrr14:DCD rrr15
 1170 .rr0:FNrr18(0)
 1180 .rr1:FNrr18(1)
 1190 .rr2:FNrr18(2)
 1200 .rr3:FNrr18(3)
 1210 .rr4:FNrr18(4)
 1220 .rr5:FNrr18(5)
 1230 .rr6:FNrr18(6)
 1240 .rr7:FNrr18(7)
 1250 .rr8:FNrr18(8)
 1260 .bludger:DCD0:DCD0
 1270 .rr9:FNrr915(9)
 1280 .rr10:FNrr915(10)
 1290 .rr11:FNrr915(11)
 1300 .rr12:FNrr915(12)
 1310 .rr13:FNrr915(13)
 1320 .rr14:FNrr915(14)
 1330 .rr15:FNrr915(15)
 1340 .rrr9:FNrrr915(9)
 1350 .rrr10:FNrrr915(10)
 1360 .rrr11:FNrrr915(11)
 1370 .rrr12:FNrrr915(12)
 1380 .rrr13:FNrrr915(13)
 1390 .rrr14:FNrrr915(14)
 1400 .rrr15:FNrrr915(15)
 1410 .prcoll:ADR4,bludgel:STMIA4,{13,14}:LDR15,[15,3,LSL#2]:MOVNV0,0
 1420 DCD l0:DCD l1:DCD l2:DCD l3:DCD l4:DCD l5:DCD l6:DCD l7:DCD l8:DCD l9:DCD l10:DCD l11:DCD l12:DCD l13:DCD l14:DCD l15
 1430 .l0:FNl18(0)
 1440 .l1:FNl18(1)
 1450 .l2:FNl18(2)
 1460 .l3:FNl18(3)
 1470 .l4:FNl18(4)
 1480 .l5:FNl18(5)
 1490 .l6:FNl18(6)
 1500 .l7:FNl18(7)
 1510 .l8:FNl18(8)
 1520 .bludgel:DCD0:DCD0
 1530 .l9:FNl915(9)
 1540 .l10:FNl915(10)
 1550 .l11:FNl915(11)
 1560 .l12:FNl915(12)
 1570 .l13:FNl915(13)
 1580 .l14:FNl915(14)
 1590 .l15:FNl915(15)
 1600 .zam:SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1610 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0:MOVS15,14
 1620 FNcolswish
 1630 ]NEXT
 1640 REMPROCon
 1650 G=GET
 1660 CALL zam
 1670 CALL code
 1680 END
 1690  
 1700 DEFFNh18(N%):IFpass=0char(N%)=P%
 1710 [OPTpass
 1720 MOV6,0:MOV5,#0:ADR3,char(N%):LDMIA3,{7-14}
 1730 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
 1740 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%)
 1750 ADR4,bludge:LDMIA4,{13,15}^
 1760 ]char(N%)=FNget(N%):=0
 1770  
 1780 DEFFNrr18(N%):IFpass=0char(N%+16)=P%
 1790 [OPTpass
 1800 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{11-14}
 1810 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 1820 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 1830 ADR4,bludger:LDMIA4,{13,15}^
 1840 ]char(N%+16)=FNget3(N%):=0
 1850  
 1860 DEFFNl18(N%):IFpass=0char(N%+40)=P%
 1870 [OPTpass
 1880 MOV6,0:MOV5,#0:ADR3,char(N%+40):LDMIA3,{11-14}
 1890 .lp(N%+40):MOVS1,1,ASR#1:BCS print(40):.back(40)
 1900 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+40)
 1910 ADR4,bludgel:LDMIA4,{13,15}^
 1920 ]char(N%+40)=FNgetl(N%):=0
 1930  
 1940 DEFFNh915(N%):IFpass=0char(N%)=P%
 1950 [OPTpass
 1960 STR0,scrposy:STR2,yincy:MOV2,#0:ADR3,char(N%):LDMIA3,{3-14}
 1970 .lp(N%):MOVS1,1,ASR#1:STRCS2,billy:BCS print(N%):.back(N%):LDRCS2,billy
 1980 LDRNE3,yincy:ADDNE2,3,2:MOVNE3,2,ASR#8:ADDNE3,3,3,LSL#1:LDRNE0,scrposy:ADDNE0,0,3,LSL#5:LDRNE3,char(N%):BNE lp(N%)
 1990 ADR4,bludge:LDMIA4,{13,15}^
 2000 ]char(N%)=FNget2(N%):=0
 2010  
 2020 DEFFNrr915(N%):IFpass=0char(N%+16)=P%
 2030 [OPTpass
 2040 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{7-14}
 2050 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 2060 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 2070 ADR4,bludger:LDMIA4,{13,15}^
 2080 ]char(N%+16)=FNget(N%):=0
 2090  
 2100 DEFFNl915(N%):IFpass=0char(N%+40)=P%
 2110 [OPTpass
 2120 MOV6,0:MOV5,#0:ADR3,char(N%+40):LDMIA3,{7-14}
 2130 .lp(N%+40):MOVS1,1,ASR#1:BCS print(48):.back(48)
 2140 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+40)
 2150 ADR4,bludgel:LDMIA4,{13,15}^
 2160 ]char(N%+40)=FNgetlb(N%):=0
 2170  
 2180 DEFFNrrr915(N%):IFpass=0char(N%+24)=P%
 2190 [OPTpass
 2200 MOV6,0:MOV5,#0:ADR3,char(N%+24):LDMIA3,{11-14}
 2210 .lp(N%+24):MOVS1,1,ASR#1:BCS print(N%+24):.back(N%+24)
 2220 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+24)
 2230 ADR4,bludger:LDMIA4,{13,15}^
 2240 ]char(N%+24)=FNget3(N%):=0
 2250  
 2260 DEFFNprrint0:print(16)=P%:[OPTpass
 2270 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2280 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(16)
 2290 ]=0
 2300  
 2310 DEFFNprint0:print(0)=P%:[OPTpass
 2320 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 2330 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(0)
 2340 ]=0
 2350  
 2360 DEFFNplint48:print(48)=P%:[OPTpass
 2370 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 2380 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(48)
 2390 ]=0
 2400  
 2410 DEFFNprrint18:FORX%=1TO8:print(X%+16)=P%:[OPTpass
 2420 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 2430 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+16)
 2440 ]NEXT:=0
 2450  
 2460 DEFFNplint18:print(40)=P%:[OPTpass
 2470 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2480 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(40)
 2490 ]=0
 2500  
 2510 DEFFNprrrint915:FORX%=9TO15:print(X%+24)=P%:[OPTpass
 2520 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 2530 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+24)
 2540 ]NEXT:=0
 2550  
 2560 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
 2570 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2580 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%)
 2590 ]NEXT:=0
 2600  
 2610 DEFFNprrint915:FORX%=9TO15:print(X%+16)=P%:[OPTpass
 2620 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2630 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%+16)
 2640 ]NEXT:=0
 2650  
 2660 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
 2670 FNt2(X%*2,3,7,11):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96
 2680 FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,3,7,11):B back(X%)
 2690 ]NEXT:=0
 2700  
 2710  
 2720 DEFFNt0(N%,B%):N%=32-N%:[OPTpass
 2730 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3}
 2740 ]=0
 2750  
 2760 DEFFNt(N%,B%)LOCALA%,C%:N%=32-N%:C%=B%+1:[OPTpass
 2770 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3,C%}
 2780 ]=0
 2790  
 2800 DEFFNt2(N%,A%,B%,C%):N%=32-N%:[OPTpass
 2810 LDMIA0,{2}:MOV2,2,LSL#N%:ORR2,A%,2,LSR#N%:STMIA0,{2,B%,C%}
 2820 ]=0
 2830  
 2840 DEFFNget(A%)LOCALH%,Q%:H%=P%
 2850 CLS:PLOT237,A%<<2,0
 2860 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%!4=(!(4+80*Q%+!&10C0)):P%+=8:NEXT
 2870 =H%
 2880  
 2890 DEFFNgetlb(A%)LOCALH%,Q%:H%=P%
 2900 CLS:PLOT237,A%<<2,0
 2910 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+4+!&10C0)):P%!4=(!(8+80*Q%+!&10C0)):P%+=8:NEXT
 2920 =H%
 2930  
 2940 DEFFNget3(A%)LOCALH%,Q%:H%=P%
 2950 CLS:PLOT237,A%<<2,0
 2960 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%+=4:NEXT
 2970 =H%
 2980  
 2990 DEFFNgetl(A%)LOCALH%,Q%:H%=P%
 3000 CLS:PLOT237,A%<<2,0
 3010 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+4+!&10C0)):P%+=4:NEXT
 3020 =H%
 3030  
 3040 DEFFNget2(A%)LOCALH%,Q%:H%=P%
 3050 CLS:PLOT237,A%<<2,0
 3060 Q%=(256-12)*80+!&10C0
 3070 !P%=!Q%:P%!4=Q%!80:P%!8=Q%!160:P%!12=Q%!240:P%+=16
 3080 !P%=Q%!4:P%!4=Q%!84:P%!8=Q%!164:P%!12=Q%!244:P%+=16
 3090 !P%=Q%!8:P%!4=Q%!88:P%!8=Q%!168:P%!12=Q%!248:P%+=16
 3100 =H%
 3110 DEFFNcolswish
 3120 [OPTpass
 3130 .old_handle         ; Branch to old handler
 3140 B &038006B8
 3150 .handler            ; The new interupt handler.
 3160 STMFD 13!,{0-5}
 3170 MOV 0,#&3200000     ; IOC address
 3180 LDRB 1,[0,#&14]     ; Check who has interupted the big guy!
 3190 TST 1,#1<<3         ; Is it vsync?
 3200 BNE vsync           ; Yes? branch to vsync code then.
 3210 TST 1,#1<<6         ; Is it timer1?
 3220 BNE timer1          ; If so branch to timer1 code.
 3230 LDMFD 13!,{0-5}     ; It's none of them? - Piss off then!
 3240 B old_handle
 3250 .TST EQUD 0
 3260 .vsync              ; Code executed on vsync
 3270 LDR 1,first         ; Set timer1 to first setting...
 3280 STRB 1,[0,#&50]     ; (Lo byte)
 3290 MOV 1,1,LSR#8
 3300 STRB 1,[0,#&54]     ; (Hi byte)
 3310 STRB 1,[0,#&58]     ; ...and let it ripp!
 3320 MOV 1,#1<<6         ; Clear timer1 interupt
 3330 STRB 1,[0,#&14]
 3340 MOV0,#0:STR 0,shift
 3350 MOV0,#1:STR0,ship
 3360 LDR0,colew:SUBS0,0,#1:ADDMI0,0,#96:STR0,colour:STR0,colew
 3370 LDMFD 13!,{0-5}     ; I've had enough of this, lets leave.
 3380 B old_handle
 3390 .first EQUD 1365
 3400 .diam EQUD 400
 3410 .addsub EQUD 0
 3420 .timer1             ; Timer1 interupt code.
 3430 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
 3440 STRB 1,[0,#&14]
 3450 LDR 1,diam          ; Set timer going again
 3460 STRB 1,[0,#&50]
 3470 MOV 1,1,LSR#8
 3480 STRB 1,[0,#&54]
 3490 LDR 1,colour        ; Lets display another colour this time.
 3500 ADD 1,1,#1          ; Already in VIDC palette form
 3510 CMP1,#96:SUBPL1,1,#96       ; (&00F full red to &000 black)
 3520 STR 1,colour        ; Changing palette entry 0 so value not ORRed
 3530 :AND2,1,#96:AND1,1,#31:MOV2,2,LSR#3:STR2,shift
 3540 CMP 1,#15
 3550 RSBGT 1,1,#31
 3560 LDR2,ship:MOVS2,2:MOVNE1,#0:STRNE1,ship
 3570 LDR 2,colour        ; Shift faded colour to R,G, or B
 3580 CMP 2,#0
 3590 BNE palette
 3600 LDR 2,shift
 3610 ADD 2,2,#4
 3620 CMP 2,#8
 3630 MOVGT 2,#0
 3640 .palette            ; Update palette
 3650 LDR5,fadein
 3660 LDR 0,shift         ; Change to R,G or B
 3670 CMP 0,#8:MOVGT 0,#0
 3680 SUBS2,1,5:MOVMI2,#0
 3690 SUBS3,1,5:MOVMI3,#0
 3700 SUBS4,1,5:MOVMI4,#0
 3710 MOV 1,1,LSL0
 3720 ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD4,5,4,LSL0
 3730 MOV5,5,LSR#9:ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD3,5,3,LSL0
 3740 MOV5,5,LSR#9:ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD2,5,2,LSL0
 3750 MOV 0,#&3400000     ; VIDC address
 3760 ORR 2,2,#1<<26
 3770 ORR 3,3,#2<<26
 3780 ORR 4,4,#3<<26
 3790 STMIA0,{1-4}
 3800 BIC1,1,#255<<26:ORR 1,1,#20<<26     ; Also set palette entry 16
 3810 ORR 1,1,#16<<26     ; Also set palette entry 16
 3820 STR 1,[0,#4]
 3830 LDMFD 13!,{0-5}     ; OK, that's all for now...
 3840 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
 3850 .fadein:DCD0
 3860 .colour EQUD 0
 3870 .colew:DCD0
 3880 .shift  EQUD 0
 3890 .ship:DCD0
 3900 .init               ; Set up new handler etc
 3910 SWI "OS_IntOff"
 3920 SWI "OS_EnterOS"    ; SVC mode please.
 3930 MOV 2,15            ; Remember PSR for returning
 3940 MOV 0,#&3200000     ; IOC address
 3950 MOV 1,#255          ; Ensure vsync interupt's first.
 3960 STRB 1,[0,#&50]
 3970 STRB 1,[0,#&54]
 3980 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
 3990 STRB 1,IRQA
 4000 LDRB 1,[0,#&28]
 4010 STRB 1,IRQB
 4020 LDRB 1,[0,#&38]
 4030 STRB 1,FIQ
 4040 ORR 1,2,#12<<24     ; Turn off all interupts
 4050 TEQP 1,#0
 4060 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 4070 STRB 1,[0,#&18]
 4080 MOV 1,#2+128+4 ; 4 seems to be Serial...
 4090 STRB 1,[0,#&28]
 4100 MOV 1,#0            ; All fast interupts off
 4110 STRB 1,[0,#&38]
 4120 TEQP 2,#3           ; Everything's set so lets go...
 4130 MOVNV 0,0
 4140 MOV 15,14
 4150 .IRQA EQUD 0
 4160 .IRQB EQUD 0
 4170 .FIQ  EQUD 0
 4180 .off                ; I'm sick of this, turn it off!
 4190 SWI "OS_EnterOS"    ; SVC mode of course
 4200 MOV 2,15
 4210 MOV 0,#&3200000
 4220 ORR 1,2,#12<<24     ; Turn off all interupts
 4230 TEQP 1,#0
 4240 LDR 1,IRQA          ; Reset interupt masks
 4250 STRB 1,[0,#&18]
 4260 LDR 1,IRQB
 4270 STRB 1,[0,#&28]
 4280 LDR 1,FIQ
 4290 STRB 1,[0,#&38]
 4300 TEQP 2,#3           ; Reset entry state
 4310 MOVNV 0,0
 4320 MOV 0,#20:SWI 0     ; Reset colours
 4330 MOV 15,14
 4340 ]
 4350 =0
 4360 DEFPROCon
 4370 P%=&18:[OPT2:B handler:]
 4380 CALL init
 4390 ENDPROC
 4400 DEFPROCoff
 4410 P%=&18:[OPT2:B &38006B8:]
 4420 CALL off
 4430 ENDPROC
