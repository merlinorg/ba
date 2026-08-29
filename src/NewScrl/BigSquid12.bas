   10 REM>BigSquid12
   20 *SLOAD !!
   30 *SCHOOSE !!
   40 MODE1
   50 VDU19,1,16,64,64,64
   60 VDU19,2,16,128,128,128
   70 VDU19,3,16,255,255,255
   80 OFF
   90 LIBRARY"$.Library.LongUtils"
  100 DIMprint(71),back(71),char(71),lp(71)
  110 DIM code 131072
  120 FOR pass=0TO2STEP2
  130 P%=code
  140 [OPTpass
  150 STMFD13!,{14}
  160 .core:LDR5,booferpt:FNadr(6,"eboofer",1):LDR10,sonewoovpt:FNadr(11,"esonewoov",1):.olp
  170 MOV4,#23:.xlp
  180 MOV0,#19:SWI "OS_Byte"
  190 TEQ4,#23:BNE ogle
  200 FNadr(0,"fadein",1):LDR1,[0]:LDR2,fadir:ADDS1,1,2:RSBMI2,2,#0:MOVMI1,#0:CMP1,#16:RSBPL2,2,#0:MOVPL1,#15:STR2,fadir:STR1,[0]
  210 .ogle
  220 MOV0,#22:FNadr(1,"osw",1):SWI "OS_Word":LDR1,scr:EOR1,1,#96*288:STR1,scr
  230 MOV12,10
  240 MOV7,5:MOV8,#15:LDR9,scradd:LDR0,scr:ADD9,9,0:BL cls
  250 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov:MOV2,1,ASR#16:BIC1,1,2,LSL#16
  260 MOVS0,4,LSR#4:BEQ lleft
  270 :SUB3,4,#8:ADD0,9,1:AND3,3,#15
  280 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer:STMFD13!,{4-12}:BL prcoll:LDMFD13!,{4-12}
  290 B ilp
  300 .lleft
  310 SUB3,4,#8:ADD0,9,1:AND3,3,#15
  320 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer:STMFD13!,{4-12}:TEQ4,#0:BLNE prcolll:LDMFD13!,{4-12}
  330 .ilp
  340 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  350 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  360 :AND3,9,#3:ADD3,4,3,LSL#2
  370 MOV0,3,LSR#4:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  380 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  390 STMFD13!,{4-12}:BL prcol:LDMFD13!,{4-12}
  400 ADD9,9,#6
  410 SUBS8,8,#1:BNE ilp
  420 TEQ4,#24:BEQ flipperwod
  430 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  440 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  450 :AND3,9,#3:ADD3,4,3,LSL#2
  460 MOVS0,3,LSR#4:BNE zarniwoo:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  470 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  480 STMFD13!,{4-12}:TEQ4,#0:BLNE prcolr:BLEQ prcol:LDMFD13!,{4-12}
  490 B flipperwod
  500 .fadir:DCD1
  510 .zarniwoo
  520 ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  530 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  540 STMFD13!,{4-12}:BL prcolrr:LDMFD13!,{4-12}
  550 .flipperwod
  560 FNadr(11,"sonewoov",1):SUB10,10,#4:CMP10,11:ADDMI10,10,#esonewoov-sonewoov
  570 FNadr(11,"esonewoov",1)
  580 SUBS4,4,#3:BPL xlp
  590 ADD5,5,#4:CMP5,6:SUBPL5,5,#eboofer-boofer
  600 SWI "OS_ReadEscapeState"
  610 BCC olp
  620 LDMFD13!,{15}^
  630 .scradd:DCD !356
  640 DCB0:DCB0:DCB0:.osw:DCB2
  650 .scr:DCD0
  660 .booferpt:DCD boofer
  670 .sonewoovpt:DCD sonewoov
  680 .boofer
  690 FNalfi("blahdat")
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
  830 .pll1:FNpllint56
  840 .p2:FNprint915
  850 .pr2:FNprrint915
  860 .prr2:FNprrrint915
  870 \0 -> ScreenAddress,   1 === Mask for this column
  880 \2 === y inc <<8,      3 === pixel position (0-15)
  890 .prcol:ADR4,bludge:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
  900 MOVNV0,0
  910 DCD r0:DCD r1:DCD r2:DCD r3:DCD r4:DCD r5:DCD r6:DCD r7:DCD r8:DCD r9:DCD r10:DCD r11:DCD r12:DCD r13:DCD r14:DCD r15
  920 .r0:FNh18(0)
  930 .r1:FNh18(1)
  940 .r2:FNh18(2)
  950 .r3:FNh18(3)
  960 .r4:FNh18(4)
  970 .r5:FNh18(5)
  980 .r6:FNh18(6)
  990 .r7:FNh18(7)
 1000 .bludge:DCD0:DCD0
 1010 .r8:FNh18(8)
 1020 .r9:FNh915(9)
 1030 .r10:FNh915(10)
 1040 .r11:FNh915(11)
 1050 .yincy:DCD0
 1060 .scrposy:DCD0
 1070 .billy:DCD0
 1080 .r12:FNh915(12)
 1090 .r13:FNh915(13)
 1100 .r14:FNh915(14)
 1110 .r15:FNh915(15)
 1120 .prcolr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1130 MOVNV0,0
 1140 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rr9:DCD rr10:DCD rr11:DCD rr12:DCD rr13:DCD rr14:DCD rr15
 1150 .prcolrr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1160 MOVNV0,0
 1170 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rrr9:DCD rrr10:DCD rrr11:DCD rrr12:DCD rrr13:DCD rrr14:DCD rrr15
 1180 .rr0:FNrr18(0)
 1190 .rr1:FNrr18(1)
 1200 .rr2:FNrr18(2)
 1210 .rr3:FNrr18(3)
 1220 .rr4:FNrr18(4)
 1230 .rr5:FNrr18(5)
 1240 .rr6:FNrr18(6)
 1250 .rr7:FNrr18(7)
 1260 .rr8:FNrr18(8)
 1270 .bludger:DCD0:DCD0
 1280 .rr9:FNrr915(9)
 1290 .rr10:FNrr915(10)
 1300 .rr11:FNrr915(11)
 1310 .rr12:FNrr915(12)
 1320 .rr13:FNrr915(13)
 1330 .rr14:FNrr915(14)
 1340 .rr15:FNrr915(15)
 1350 .rrr9:FNrrr915(9)
 1360 .rrr10:FNrrr915(10)
 1370 .rrr11:FNrrr915(11)
 1380 .rrr12:FNrrr915(12)
 1390 .rrr13:FNrrr915(13)
 1400 .rrr14:FNrrr915(14)
 1410 .rrr15:FNrrr915(15)
 1420 .prcoll:ADR4,bludgel:STMIA4,{13,14}:LDR15,[15,3,LSL#2]:MOVNV0,0
 1430 DCD l0:DCD l1:DCD l2:DCD l3:DCD l4:DCD l5:DCD l6:DCD l7:DCD l8:DCD l9:DCD l10:DCD l11:DCD l12:DCD l13:DCD l14:DCD l15
 1440 .l0:FNl18(0)
 1450 .l1:FNl18(1)
 1460 .l2:FNl18(2)
 1470 .l3:FNl18(3)
 1480 .l4:FNl18(4)
 1490 .l5:FNl18(5)
 1500 .l6:FNl18(6)
 1510 .l7:FNl18(7)
 1520 .l8:FNl18(8)
 1530 .bludgel:DCD0:DCD0
 1540 .l9:FNl915(9)
 1550 .l10:FNl915(10)
 1560 .l11:FNl915(11)
 1570 .l12:FNl915(12)
 1580 .l13:FNl915(13)
 1590 .l14:FNl915(14)
 1600 .l15:FNl915(15)
 1610 .prcolll:ADR4,bludgell:STMIA4,{13,14}:LDR15,[15,3,LSL#2]:MOVNV0,0
 1620 DCD l0:DCD l1:DCD l2:DCD l3:DCD l4:DCD l5:DCD l6:DCD l7:DCD l8:DCD ll9:DCD ll10:DCD ll11:DCD ll12:DCD ll13:DCD ll14:DCD ll15
 1630 .bludgell:DCD0:DCD0
 1640 .ll9:FNll915(9)
 1650 .ll10:FNll915(10)
 1660 .ll11:FNll915(11)
 1670 .ll12:FNll915(12)
 1680 .ll13:FNll915(13)
 1690 .ll14:FNll915(14)
 1700 .ll15:FNll915(15)
 1710 .zam:SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1720 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0:MOVS15,14
 1730 FNcolswish
 1740 ]NEXT
 1750 PROCon
 1760 CALL zam
 1770 CALL code
 1780 END
 1790  
 1800 DEFFNh18(N%):IFpass=0char(N%)=P%
 1810 [OPTpass
 1820 MOV6,0:MOV5,#0:ADR3,char(N%):LDMIA3,{7-14}
 1830 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
 1840 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%)
 1850 ADR4,bludge:LDMIA4,{13,15}^
 1860 ]char(N%)=FNget(N%):=0
 1870  
 1880 DEFFNrr18(N%):IFpass=0char(N%+16)=P%
 1890 [OPTpass
 1900 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{11-14}
 1910 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 1920 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 1930 ADR4,bludger:LDMIA4,{13,15}^
 1940 ]char(N%+16)=FNget3(N%):=0
 1950  
 1960 DEFFNl18(N%):IFpass=0char(N%+40)=P%
 1970 [OPTpass
 1980 MOV6,0:MOV5,#0:ADR3,char(N%+40):LDMIA3,{11-14}
 1990 .lp(N%+40):MOVS1,1,ASR#1:BCS print(40):.back(40)
 2000 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+40)
 2010 ADR4,bludgel:LDMIA4,{13,15}^
 2020 ]char(N%+40)=FNgetl(N%):=0
 2030  
 2040 DEFFNll915(N%):IFpass=0char(N%+56)=P%
 2050 [OPTpass
 2060 MOV6,0:MOV5,#0:ADR3,char(N%+56):LDMIA3,{11-14}
 2070 .lp(N%+56):MOVS1,1,ASR#1:BCS print(56):.back(56)
 2080 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+56)
 2090 ADR4,bludgell:LDMIA4,{13,15}^
 2100 ]char(N%+56)=FNgetlbb(N%):=0
 2110  
 2120 DEFFNh915(N%):IFpass=0char(N%)=P%
 2130 [OPTpass
 2140 STR0,scrposy:STR2,yincy:MOV2,#0:ADR3,char(N%):LDMIA3,{3-14}
 2150 .lp(N%):MOVS1,1,ASR#1:STRCS2,billy:BCS print(N%):.back(N%):LDRCS2,billy
 2160 LDRNE3,yincy:ADDNE2,3,2:MOVNE3,2,ASR#8:ADDNE3,3,3,LSL#1:LDRNE0,scrposy:ADDNE0,0,3,LSL#5:LDRNE3,char(N%):BNE lp(N%)
 2170 ADR4,bludge:LDMIA4,{13,15}^
 2180 ]char(N%)=FNget2(N%):=0
 2190  
 2200 DEFFNrr915(N%):IFpass=0char(N%+16)=P%
 2210 [OPTpass
 2220 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{7-14}
 2230 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 2240 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 2250 ADR4,bludger:LDMIA4,{13,15}^
 2260 ]char(N%+16)=FNget(N%):=0
 2270  
 2280 DEFFNl915(N%):IFpass=0char(N%+40)=P%
 2290 [OPTpass
 2300 MOV6,0:MOV5,#0:ADR3,char(N%+40):LDMIA3,{7-14}
 2310 .lp(N%+40):MOVS1,1,ASR#1:BCS print(48):.back(48)
 2320 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+40)
 2330 ADR4,bludgel:LDMIA4,{13,15}^
 2340 ]char(N%+40)=FNgetlb(N%):=0
 2350  
 2360 DEFFNrrr915(N%):IFpass=0char(N%+24)=P%
 2370 [OPTpass
 2380 MOV6,0:MOV5,#0:ADR3,char(N%+24):LDMIA3,{11-14}
 2390 .lp(N%+24):MOVS1,1,ASR#1:BCS print(N%+24):.back(N%+24)
 2400 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+24)
 2410 ADR4,bludger:LDMIA4,{13,15}^
 2420 ]char(N%+24)=FNget3(N%):=0
 2430  
 2440 DEFFNprrint0:print(16)=P%:[OPTpass
 2450 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2460 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(16)
 2470 ]=0
 2480  
 2490 DEFFNpllint56:print(56)=P%:[OPTpass
 2500 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2510 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(56)
 2520 ]=0
 2530  
 2540 DEFFNprint0:print(0)=P%:[OPTpass
 2550 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 2560 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(0)
 2570 ]=0
 2580  
 2590 DEFFNplint48:print(48)=P%:[OPTpass
 2600 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 2610 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(48)
 2620 ]=0
 2630  
 2640 DEFFNprrint18:FORX%=1TO8:print(X%+16)=P%:[OPTpass
 2650 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 2660 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+16)
 2670 ]NEXT:=0
 2680  
 2690 DEFFNplint18:print(40)=P%:[OPTpass
 2700 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2710 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(40)
 2720 ]=0
 2730  
 2740 DEFFNprrrint915:FORX%=9TO15:print(X%+24)=P%:[OPTpass
 2750 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 2760 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+24)
 2770 ]NEXT:=0
 2780  
 2790 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
 2800 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2810 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%)
 2820 ]NEXT:=0
 2830  
 2840 DEFFNprrint915:FORX%=9TO15:print(X%+16)=P%:[OPTpass
 2850 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2860 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%+16)
 2870 ]NEXT:=0
 2880  
 2890 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
 2900 FNt2(X%*2,3,7,11):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96
 2910 FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,3,7,11):B back(X%)
 2920 ]NEXT:=0
 2930  
 2940  
 2950 DEFFNt0(N%,B%):N%=32-N%:[OPTpass
 2960 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3}
 2970 ]=0
 2980  
 2990 DEFFNt(N%,B%)LOCALA%,C%:N%=32-N%:C%=B%+1:[OPTpass
 3000 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3,C%}
 3010 ]=0
 3020  
 3030 DEFFNt2(N%,A%,B%,C%):N%=32-N%:[OPTpass
 3040 LDMIA0,{2}:MOV2,2,LSL#N%:ORR2,A%,2,LSR#N%:STMIA0,{2,B%,C%}
 3050 ]=0
 3060  
 3070 DEFFNget(A%)LOCALH%,Q%:H%=P%
 3080 CLS:PLOT237,A%<<2,0
 3090 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%!4=(!(4+80*Q%+!&10C0)):P%+=8:NEXT
 3100 =H%
 3110  
 3120 DEFFNgetlb(A%)LOCALH%,Q%:H%=P%
 3130 CLS:PLOT237,A%<<2,0
 3140 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+4+!&10C0)):P%!4=(!(8+80*Q%+!&10C0)):P%+=8:NEXT
 3150 =H%
 3160  
 3170 DEFFNget3(A%)LOCALH%,Q%:H%=P%
 3180 CLS:PLOT237,A%<<2,0
 3190 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%+=4:NEXT
 3200 =H%
 3210  
 3220 DEFFNgetl(A%)LOCALH%,Q%:H%=P%
 3230 CLS:PLOT237,A%<<2,0
 3240 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+4+!&10C0)):P%+=4:NEXT
 3250 =H%
 3260  
 3270 DEFFNgetlbb(A%)LOCALH%,Q%:H%=P%
 3280 CLS:PLOT237,A%<<2,0
 3290 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+8+!&10C0)):P%+=4:NEXT
 3300 =H%
 3310  
 3320 DEFFNget2(A%)LOCALH%,Q%:H%=P%
 3330 CLS:PLOT237,A%<<2,0
 3340 Q%=(256-12)*80+!&10C0
 3350 !P%=!Q%:P%!4=Q%!80:P%!8=Q%!160:P%!12=Q%!240:P%+=16
 3360 !P%=Q%!4:P%!4=Q%!84:P%!8=Q%!164:P%!12=Q%!244:P%+=16
 3370 !P%=Q%!8:P%!4=Q%!88:P%!8=Q%!168:P%!12=Q%!248:P%+=16
 3380 =H%
 3390 DEFFNcolswish
 3400 [OPTpass
 3410 .old_handle         ; Branch to old handler
 3420 B &038006B8
 3430 .handler            ; The new interupt handler.
 3440 STMFD 13!,{0-5}
 3450 MOV 0,#&3200000     ; IOC address
 3460 LDRB 1,[0,#&14]     ; Check who has interupted the big guy!
 3470 TST 1,#1<<3         ; Is it vsync?
 3480 BNE vsync           ; Yes? branch to vsync code then.
 3490 TST 1,#1<<6         ; Is it timer1?
 3500 BNE timer1          ; If so branch to timer1 code.
 3510 LDMFD 13!,{0-5}     ; It's none of them? - Piss off then!
 3520 B old_handle
 3530 .TST EQUD 0
 3540 .vsync              ; Code executed on vsync
 3550 LDR 1,first         ; Set timer1 to first setting...
 3560 STRB 1,[0,#&50]     ; (Lo byte)
 3570 MOV 1,1,LSR#8
 3580 STRB 1,[0,#&54]     ; (Hi byte)
 3590 STRB 1,[0,#&58]     ; ...and let it ripp!
 3600 MOV 1,#1<<6         ; Clear timer1 interupt
 3610 STRB 1,[0,#&14]
 3620 MOV0,#0:STR 0,shift
 3630 MOV0,#1:STR0,ship
 3640 LDR0,colew:SUBS0,0,#1:ADDMI0,0,#96:STR0,colour:STR0,colew
 3650 LDMFD 13!,{0-5}     ; I've had enough of this, lets leave.
 3660 B old_handle
 3670 .first EQUD 1365
 3680 .diam EQUD 400
 3690 .addsub EQUD 0
 3700 .timer1             ; Timer1 interupt code.
 3710 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
 3720 STRB 1,[0,#&14]
 3730 LDR 1,diam          ; Set timer going again
 3740 STRB 1,[0,#&50]
 3750 MOV 1,1,LSR#8
 3760 STRB 1,[0,#&54]
 3770 LDR 1,colour        ; Lets display another colour this time.
 3780 ADD 1,1,#1          ; Already in VIDC palette form
 3790 CMP1,#96:SUBPL1,1,#96       ; (&00F full red to &000 black)
 3800 STR 1,colour        ; Changing palette entry 0 so value not ORRed
 3810 :AND2,1,#96:AND1,1,#31:MOV2,2,LSR#3:STR2,shift
 3820 CMP 1,#15
 3830 RSBGT 1,1,#31
 3840 LDR2,ship:MOVS2,2:MOVNE1,#0:STRNE1,ship
 3850 LDR 2,colour        ; Shift faded colour to R,G, or B
 3860 CMP 2,#0
 3870 BNE palette
 3880 LDR 2,shift
 3890 ADD 2,2,#4
 3900 CMP 2,#8
 3910 MOVGT 2,#0
 3920 .palette            ; Update palette
 3930 LDR5,fadein
 3940 LDR 0,shift         ; Change to R,G or B
 3950 CMP 0,#8:MOVGT 0,#0
 3960 SUBS2,1,5:MOVMI2,#0
 3970 SUBS3,1,5:MOVMI3,#0
 3980 SUBS4,1,5:MOVMI4,#0
 3990 MOV 1,1,LSL0
 4000 ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD4,5,4,LSL0
 4010 MOV5,5,LSR#9:ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD3,5,3,LSL0
 4020 MOV5,5,LSR#9:ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD2,5,2,LSL0
 4030 MOV 0,#&3400000     ; VIDC address
 4040 ORR 2,2,#1<<26
 4050 ORR 3,3,#2<<26
 4060 ORR 4,4,#3<<26
 4070 STMIA0,{1-4}
 4080 BIC1,1,#255<<26:ORR 1,1,#20<<26     ; Also set palette entry 16
 4090 ORR 1,1,#16<<26     ; Also set palette entry 16
 4100 STR 1,[0,#4]
 4110 LDMFD 13!,{0-5}     ; OK, that's all for now...
 4120 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
 4130 .fadein:DCD0
 4140 .colour EQUD 0
 4150 .colew:DCD0
 4160 .shift  EQUD 0
 4170 .ship:DCD0
 4180 .init               ; Set up new handler etc
 4190 SWI "OS_IntOff"
 4200 SWI "OS_EnterOS"    ; SVC mode please.
 4210 MOV 2,15            ; Remember PSR for returning
 4220 MOV 0,#&3200000     ; IOC address
 4230 MOV 1,#255          ; Ensure vsync interupt's first.
 4240 STRB 1,[0,#&50]
 4250 STRB 1,[0,#&54]
 4260 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
 4270 STRB 1,IRQA
 4280 LDRB 1,[0,#&28]
 4290 STRB 1,IRQB
 4300 LDRB 1,[0,#&38]
 4310 STRB 1,FIQ
 4320 ORR 1,2,#12<<24     ; Turn off all interupts
 4330 TEQP 1,#0
 4340 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 4350 STRB 1,[0,#&18]
 4360 MOV 1,#2+128+4 ; 4 seems to be Serial...
 4370 STRB 1,[0,#&28]
 4380 MOV 1,#0            ; All fast interupts off
 4390 STRB 1,[0,#&38]
 4400 TEQP 2,#3           ; Everything's set so lets go...
 4410 MOVNV 0,0
 4420 MOV 15,14
 4430 .IRQA EQUD 0
 4440 .IRQB EQUD 0
 4450 .FIQ  EQUD 0
 4460 .off                ; I'm sick of this, turn it off!
 4470 SWI "OS_EnterOS"    ; SVC mode of course
 4480 MOV 2,15
 4490 MOV 0,#&3200000
 4500 ORR 1,2,#12<<24     ; Turn off all interupts
 4510 TEQP 1,#0
 4520 LDR 1,IRQA          ; Reset interupt masks
 4530 STRB 1,[0,#&18]
 4540 LDR 1,IRQB
 4550 STRB 1,[0,#&28]
 4560 LDR 1,FIQ
 4570 STRB 1,[0,#&38]
 4580 TEQP 2,#3           ; Reset entry state
 4590 MOVNV 0,0
 4600 MOV 0,#20:SWI 0     ; Reset colours
 4610 MOV 15,14
 4620 ]
 4630 =0
 4640 DEFPROCon
 4650 P%=&18:[OPT2:B handler:]
 4660 CALL init
 4670 ENDPROC
 4680 DEFPROCoff
 4690 P%=&18:[OPT2:B &38006B8:]
 4700 CALL off
 4710 ENDPROC
