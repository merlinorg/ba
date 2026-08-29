   10 REM>BigSquid13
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
  180 LDR0,[5,#10*4]:TEQ0,#0:STRNE0,fadestar
  190 MOV0,#19:SWI "OS_Byte"
  200 TEQ4,#23:BNE ogle
  210 LDR0,fadestar:TEQ0,#0:BEQ ogle
  220 FNadr(0,"fadein",1):LDR1,[0]:LDR2,fadir:ADDS1,1,2:RSBMI2,2,#0:MOVMI1,#0:CMP1,#16:RSBPL2,2,#0:MOVPL2,#0:MOVPL1,#15:STR2,fadir:STR1,[0]
  230 .ogle
  240 MOV0,#22:FNadr(1,"osw",1):SWI "OS_Word":LDR1,scr:EOR1,1,#96*288:STR1,scr
  250 MOV12,10
  260 MOV7,5:MOV8,#15:LDR9,scradd:LDR0,scr:ADD9,9,0:BL cls
  270 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov:MOV2,1,ASR#16:BIC1,1,2,LSL#16
  280 MOVS0,4,LSR#4:BEQ lleft
  290 :SUB3,4,#8:ADD0,9,1:AND3,3,#15
  300 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer:STMFD13!,{4-12}:BL prcoll:LDMFD13!,{4-12}
  310 B ilp
  320 .lleft
  330 SUB3,4,#8:ADD0,9,1:AND3,3,#15
  340 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer:STMFD13!,{4-12}:TEQ4,#0:BLNE prcolll:LDMFD13!,{4-12}
  350 .ilp
  360 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  370 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  380 :AND3,9,#3:ADD3,4,3,LSL#2
  390 MOV0,3,LSR#4:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  400 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  410 STMFD13!,{4-12}:BL prcol:LDMFD13!,{4-12}
  420 ADD9,9,#6
  430 SUBS8,8,#1:BNE ilp
  440 TEQ4,#24:BEQ flipperwod
  450 LDMIA12!,{1}:CMP12,11:SUBPL12,12,#esonewoov-sonewoov
  460 MOV2,1,ASR#16:BIC1,1,2,LSL#16
  470 :AND3,9,#3:ADD3,4,3,LSL#2
  480 MOVS0,3,LSR#4:BNE zarniwoo:ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  490 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  500 STMFD13!,{4-12}:TEQ4,#0:BLNE prcolr:BLEQ prcol:LDMFD13!,{4-12}
  510 B flipperwod
  520 .fadir:DCD1
  530 .zarniwoo
  540 ADD0,9,0,LSL#2:ADD0,0,1:AND3,3,#15
  550 LDMIA7!,{1}:CMP7,6:SUBPL7,7,#eboofer-boofer
  560 STMFD13!,{4-12}:BL prcolrr:LDMFD13!,{4-12}
  570 .flipperwod
  580 FNadr(11,"sonewoov",1):SUB10,10,#4:CMP10,11:ADDMI10,10,#esonewoov-sonewoov
  590 FNadr(11,"esonewoov",1)
  600 SUBS4,4,#3:BPL xlp
  610 ADD5,5,#4:CMP5,6:SUBPL5,5,#eboofer-boofer
  620 SWI "OS_ReadEscapeState"
  630 BCC olp
  640 LDMFD13!,{15}^
  650 .fadestar:DCD0
  660 .scradd:DCD !356
  670 DCB0:DCB0:DCB0:.osw:DCB2
  680 .scr:DCD0
  690 .booferpt:DCD boofer
  700 .sonewoovpt:DCD sonewoov
  710 .boofer
  720 FNalfi("blahdat")
  730 .eboofer
  740 .sonewoov
  750 FNalfi("WaveTable")
  760 .esonewoov
  770 .cls:STMFD13!,{0-9}:MOV0,#0:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#0:MOV6,#0:MOV7,#0:MOV8,#96*288/8/4/8:.clp
  780 STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}:STMIA9!,{0-7}
  790 SUBS8,8,#1:BNE clp:LDMFD13!,{0-9}:MOVS15,14
  800 .p0:FNprint0
  810 .pl0:FNplint48
  820 .pr10:FNprrint0
  830 .p1:FNprint18
  840 .pr1:FNprrint18
  850 .pl1:FNplint18
  860 .pll1:FNpllint56
  870 .p2:FNprint915
  880 .pr2:FNprrint915
  890 .prr2:FNprrrint915
  900 \0 -> ScreenAddress,   1 === Mask for this column
  910 \2 === y inc <<8,      3 === pixel position (0-15)
  920 .prcol:ADR4,bludge:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
  930 MOVNV0,0
  940 DCD r0:DCD r1:DCD r2:DCD r3:DCD r4:DCD r5:DCD r6:DCD r7:DCD r8:DCD r9:DCD r10:DCD r11:DCD r12:DCD r13:DCD r14:DCD r15
  950 .r0:FNh18(0)
  960 .r1:FNh18(1)
  970 .r2:FNh18(2)
  980 .r3:FNh18(3)
  990 .r4:FNh18(4)
 1000 .r5:FNh18(5)
 1010 .r6:FNh18(6)
 1020 .r7:FNh18(7)
 1030 .bludge:DCD0:DCD0
 1040 .r8:FNh18(8)
 1050 .r9:FNh915(9)
 1060 .r10:FNh915(10)
 1070 .r11:FNh915(11)
 1080 .yincy:DCD0
 1090 .scrposy:DCD0
 1100 .billy:DCD0
 1110 .r12:FNh915(12)
 1120 .r13:FNh915(13)
 1130 .r14:FNh915(14)
 1140 .r15:FNh915(15)
 1150 .prcolr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1160 MOVNV0,0
 1170 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rr9:DCD rr10:DCD rr11:DCD rr12:DCD rr13:DCD rr14:DCD rr15
 1180 .prcolrr:ADR4,bludger:STMIA4,{13,14}:LDR15,[15,3,LSL#2]
 1190 MOVNV0,0
 1200 DCD rr0:DCD rr1:DCD rr2:DCD rr3:DCD rr4:DCD rr5:DCD rr6:DCD rr7:DCD rr8:DCD rrr9:DCD rrr10:DCD rrr11:DCD rrr12:DCD rrr13:DCD rrr14:DCD rrr15
 1210 .rr0:FNrr18(0)
 1220 .rr1:FNrr18(1)
 1230 .rr2:FNrr18(2)
 1240 .rr3:FNrr18(3)
 1250 .rr4:FNrr18(4)
 1260 .rr5:FNrr18(5)
 1270 .rr6:FNrr18(6)
 1280 .rr7:FNrr18(7)
 1290 .rr8:FNrr18(8)
 1300 .bludger:DCD0:DCD0
 1310 .rr9:FNrr915(9)
 1320 .rr10:FNrr915(10)
 1330 .rr11:FNrr915(11)
 1340 .rr12:FNrr915(12)
 1350 .rr13:FNrr915(13)
 1360 .rr14:FNrr915(14)
 1370 .rr15:FNrr915(15)
 1380 .rrr9:FNrrr915(9)
 1390 .rrr10:FNrrr915(10)
 1400 .rrr11:FNrrr915(11)
 1410 .rrr12:FNrrr915(12)
 1420 .rrr13:FNrrr915(13)
 1430 .rrr14:FNrrr915(14)
 1440 .rrr15:FNrrr915(15)
 1450 .prcoll:ADR4,bludgel:STMIA4,{13,14}:LDR15,[15,3,LSL#2]:MOVNV0,0
 1460 DCD l0:DCD l1:DCD l2:DCD l3:DCD l4:DCD l5:DCD l6:DCD l7:DCD l8:DCD l9:DCD l10:DCD l11:DCD l12:DCD l13:DCD l14:DCD l15
 1470 .l0:FNl18(0)
 1480 .l1:FNl18(1)
 1490 .l2:FNl18(2)
 1500 .l3:FNl18(3)
 1510 .l4:FNl18(4)
 1520 .l5:FNl18(5)
 1530 .l6:FNl18(6)
 1540 .l7:FNl18(7)
 1550 .l8:FNl18(8)
 1560 .bludgel:DCD0:DCD0
 1570 .l9:FNl915(9)
 1580 .l10:FNl915(10)
 1590 .l11:FNl915(11)
 1600 .l12:FNl915(12)
 1610 .l13:FNl915(13)
 1620 .l14:FNl915(14)
 1630 .l15:FNl915(15)
 1640 .prcolll:ADR4,bludgell:STMIA4,{13,14}:LDR15,[15,3,LSL#2]:MOVNV0,0
 1650 DCD l0:DCD l1:DCD l2:DCD l3:DCD l4:DCD l5:DCD l6:DCD l7:DCD l8:DCD ll9:DCD ll10:DCD ll11:DCD ll12:DCD ll13:DCD ll14:DCD ll15
 1660 .bludgell:DCD0:DCD0
 1670 .ll9:FNll915(9)
 1680 .ll10:FNll915(10)
 1690 .ll11:FNll915(11)
 1700 .ll12:FNll915(12)
 1710 .ll13:FNll915(13)
 1720 .ll14:FNll915(14)
 1730 .ll15:FNll915(15)
 1740 .zam:SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1750 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0:MOVS15,14
 1760 FNcolswish
 1770 ]NEXT
 1780 PROCon
 1790 CALL zam
 1800 CALL code
 1810 END
 1820  
 1830 DEFFNh18(N%):IFpass=0char(N%)=P%
 1840 [OPTpass
 1850 MOV6,0:MOV5,#0:ADR3,char(N%):LDMIA3,{7-14}
 1860 .lp(N%):MOVS1,1,ASR#1:BCS print(N%):.back(N%)
 1870 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%)
 1880 ADR4,bludge:LDMIA4,{13,15}^
 1890 ]char(N%)=FNget(N%):=0
 1900  
 1910 DEFFNrr18(N%):IFpass=0char(N%+16)=P%
 1920 [OPTpass
 1930 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{11-14}
 1940 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 1950 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 1960 ADR4,bludger:LDMIA4,{13,15}^
 1970 ]char(N%+16)=FNget3(N%):=0
 1980  
 1990 DEFFNl18(N%):IFpass=0char(N%+40)=P%
 2000 [OPTpass
 2010 MOV6,0:MOV5,#0:ADR3,char(N%+40):LDMIA3,{11-14}
 2020 .lp(N%+40):MOVS1,1,ASR#1:BCS print(40):.back(40)
 2030 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+40)
 2040 ADR4,bludgel:LDMIA4,{13,15}^
 2050 ]char(N%+40)=FNgetl(N%):=0
 2060  
 2070 DEFFNll915(N%):IFpass=0char(N%+56)=P%
 2080 [OPTpass
 2090 MOV6,0:MOV5,#0:ADR3,char(N%+56):LDMIA3,{11-14}
 2100 .lp(N%+56):MOVS1,1,ASR#1:BCS print(56):.back(56)
 2110 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+56)
 2120 ADR4,bludgell:LDMIA4,{13,15}^
 2130 ]char(N%+56)=FNgetlbb(N%):=0
 2140  
 2150 DEFFNh915(N%):IFpass=0char(N%)=P%
 2160 [OPTpass
 2170 STR0,scrposy:STR2,yincy:MOV2,#0:ADR3,char(N%):LDMIA3,{3-14}
 2180 .lp(N%):MOVS1,1,ASR#1:STRCS2,billy:BCS print(N%):.back(N%):LDRCS2,billy
 2190 LDRNE3,yincy:ADDNE2,3,2:MOVNE3,2,ASR#8:ADDNE3,3,3,LSL#1:LDRNE0,scrposy:ADDNE0,0,3,LSL#5:LDRNE3,char(N%):BNE lp(N%)
 2200 ADR4,bludge:LDMIA4,{13,15}^
 2210 ]char(N%)=FNget2(N%):=0
 2220  
 2230 DEFFNrr915(N%):IFpass=0char(N%+16)=P%
 2240 [OPTpass
 2250 MOV6,0:MOV5,#0:ADR3,char(N%+16):LDMIA3,{7-14}
 2260 .lp(N%+16):MOVS1,1,ASR#1:BCS print(N%+16):.back(N%+16)
 2270 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+16)
 2280 ADR4,bludger:LDMIA4,{13,15}^
 2290 ]char(N%+16)=FNget(N%):=0
 2300  
 2310 DEFFNl915(N%):IFpass=0char(N%+40)=P%
 2320 [OPTpass
 2330 MOV6,0:MOV5,#0:ADR3,char(N%+40):LDMIA3,{7-14}
 2340 .lp(N%+40):MOVS1,1,ASR#1:BCS print(48):.back(48)
 2350 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+40)
 2360 ADR4,bludgel:LDMIA4,{13,15}^
 2370 ]char(N%+40)=FNgetlb(N%):=0
 2380  
 2390 DEFFNrrr915(N%):IFpass=0char(N%+24)=P%
 2400 [OPTpass
 2410 MOV6,0:MOV5,#0:ADR3,char(N%+24):LDMIA3,{11-14}
 2420 .lp(N%+24):MOVS1,1,ASR#1:BCS print(N%+24):.back(N%+24)
 2430 ADDNE5,5,2:MOVNE3,5,ASR#8:ADDNE3,3,3,LSL#1:ADDNE0,6,3,LSL#5:BNE lp(N%+24)
 2440 ADR4,bludger:LDMIA4,{13,15}^
 2450 ]char(N%+24)=FNget3(N%):=0
 2460  
 2470 DEFFNprrint0:print(16)=P%:[OPTpass
 2480 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2490 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(16)
 2500 ]=0
 2510  
 2520 DEFFNpllint56:print(56)=P%:[OPTpass
 2530 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2540 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(56)
 2550 ]=0
 2560  
 2570 DEFFNprint0:print(0)=P%:[OPTpass
 2580 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 2590 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(0)
 2600 ]=0
 2610  
 2620 DEFFNplint48:print(48)=P%:[OPTpass
 2630 STMIA0,{7-8}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96
 2640 STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{13-14}:ADD0,0,#96:STMIA0,{11-12}:ADD0,0,#96:STMIA0,{9-10}:ADD0,0,#96:STMIA0,{7-8}:B back(48)
 2650 ]=0
 2660  
 2670 DEFFNprrint18:FORX%=1TO8:print(X%+16)=P%:[OPTpass
 2680 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 2690 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+16)
 2700 ]NEXT:=0
 2710  
 2720 DEFFNplint18:print(40)=P%:[OPTpass
 2730 STMIA0,{11}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96
 2740 STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{14}:ADD0,0,#96:STMIA0,{13}:ADD0,0,#96:STMIA0,{12}:ADD0,0,#96:STMIA0,{11}:B back(40)
 2750 ]=0
 2760  
 2770 DEFFNprrrint915:FORX%=9TO15:print(X%+24)=P%:[OPTpass
 2780 FNt0(X%*2,11):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96
 2790 FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,14):ADD0,0,#96:FNt0(X%*2,13):ADD0,0,#96:FNt0(X%*2,12):ADD0,0,#96:FNt0(X%*2,11):B back(X%+24)
 2800 ]NEXT:=0
 2810  
 2820 DEFFNprint18:FORX%=1TO8:print(X%)=P%:[OPTpass
 2830 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2840 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%)
 2850 ]NEXT:=0
 2860  
 2870 DEFFNprrint915:FORX%=9TO15:print(X%+16)=P%:[OPTpass
 2880 FNt(X%*2,7):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96
 2890 FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,13):ADD0,0,#96:FNt(X%*2,11):ADD0,0,#96:FNt(X%*2,9):ADD0,0,#96:FNt(X%*2,7):B back(X%+16)
 2900 ]NEXT:=0
 2910  
 2920 DEFFNprint915:FORX%=9TO15:print(X%)=P%:[OPTpass
 2930 FNt2(X%*2,3,7,11):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96
 2940 FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,6,10,14):ADD0,0,#96:FNt2(X%*2,5,9,13):ADD0,0,#96:FNt2(X%*2,4,8,12):ADD0,0,#96:FNt2(X%*2,3,7,11):B back(X%)
 2950 ]NEXT:=0
 2960  
 2970  
 2980 DEFFNt0(N%,B%):N%=32-N%:[OPTpass
 2990 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3}
 3000 ]=0
 3010  
 3020 DEFFNt(N%,B%)LOCALA%,C%:N%=32-N%:C%=B%+1:[OPTpass
 3030 LDMIA0,{3}:MOV3,3,LSL#N%:ORR3,B%,3,LSR#N%:STMIA0,{3,C%}
 3040 ]=0
 3050  
 3060 DEFFNt2(N%,A%,B%,C%):N%=32-N%:[OPTpass
 3070 LDMIA0,{2}:MOV2,2,LSL#N%:ORR2,A%,2,LSR#N%:STMIA0,{2,B%,C%}
 3080 ]=0
 3090  
 3100 DEFFNget(A%)LOCALH%,Q%:H%=P%
 3110 CLS:PLOT237,A%<<2,0
 3120 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%!4=(!(4+80*Q%+!&10C0)):P%+=8:NEXT
 3130 =H%
 3140  
 3150 DEFFNgetlb(A%)LOCALH%,Q%:H%=P%
 3160 CLS:PLOT237,A%<<2,0
 3170 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+4+!&10C0)):P%!4=(!(8+80*Q%+!&10C0)):P%+=8:NEXT
 3180 =H%
 3190  
 3200 DEFFNget3(A%)LOCALH%,Q%:H%=P%
 3210 CLS:PLOT237,A%<<2,0
 3220 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+!&10C0)):P%+=4:NEXT
 3230 =H%
 3240  
 3250 DEFFNgetl(A%)LOCALH%,Q%:H%=P%
 3260 CLS:PLOT237,A%<<2,0
 3270 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+4+!&10C0)):P%+=4:NEXT
 3280 =H%
 3290  
 3300 DEFFNgetlbb(A%)LOCALH%,Q%:H%=P%
 3310 CLS:PLOT237,A%<<2,0
 3320 FORQ%=(256-12)TO(255-12+4):!P%=(!(80*Q%+8+!&10C0)):P%+=4:NEXT
 3330 =H%
 3340  
 3350 DEFFNget2(A%)LOCALH%,Q%:H%=P%
 3360 CLS:PLOT237,A%<<2,0
 3370 Q%=(256-12)*80+!&10C0
 3380 !P%=!Q%:P%!4=Q%!80:P%!8=Q%!160:P%!12=Q%!240:P%+=16
 3390 !P%=Q%!4:P%!4=Q%!84:P%!8=Q%!164:P%!12=Q%!244:P%+=16
 3400 !P%=Q%!8:P%!4=Q%!88:P%!8=Q%!168:P%!12=Q%!248:P%+=16
 3410 =H%
 3420 DEFFNcolswish
 3430 old_handle=&038006B8
 3440 [OPTpass
 3450 .handler            ; The new interupt handler.
 3460 STMFD 13!,{0-5}
 3470 MOV 0,#&3200000     ; IOC address
 3480 LDRB 1,[0,#&14]     ; Check who has interupted the big guy!
 3490 TST 1,#1<<3         ; Is it vsync?
 3500 BNE vsync           ; Yes? branch to vsync code then.
 3510 TST 1,#1<<6         ; Is it timer1?
 3520 BNE timer1          ; If so branch to timer1 code.
 3530 LDMFD 13!,{0-5}     ; It's none of them? - Piss off then!
 3540 B old_handle
 3550 .TST EQUD 0
 3560 .vsync              ; Code executed on vsync
 3570 LDR 1,first         ; Set timer1 to first setting...
 3580 STRB 1,[0,#&50]     ; (Lo byte)
 3590 MOV 1,1,LSR#8
 3600 STRB 1,[0,#&54]     ; (Hi byte)
 3610 STRB 1,[0,#&58]     ; ...and let it ripp!
 3620 MOV 1,#1<<6         ; Clear timer1 interupt
 3630 STRB 1,[0,#&14]
 3640 MOV0,#0:STR 0,shift
 3650 LDR0,colew:SUBS0,0,#1:ADDMI0,0,#96:STR0,colour:STR0,colew
 3660 LDMFD 13!,{0-5}     ; I've had enough of this, lets leave.
 3670 B old_handle
 3680 .first EQUD 128*11-20
 3690 .diam EQUD 128*3-1
 3700 .addsub EQUD 0
 3710 .timer1             ; Timer1 interupt code.
 3720 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
 3730 STRB 1,[0,#&14]
 3740 LDR 1,diam          ; Set timer going again
 3750 STRB 1,[0,#&50]
 3760 MOV 1,1,LSR#8
 3770 STRB 1,[0,#&54]
 3780 LDR 1,colour        ; Lets display another colour this time.
 3790 ADD 1,1,#1          ; Already in VIDC palette form
 3800 CMP1,#96:SUBPL1,1,#96       ; (&00F full red to &000 black)
 3810 STR 1,colour        ; Changing palette entry 0 so value not ORRed
 3820 :AND2,1,#96:AND1,1,#31:MOV2,2,LSR#3:STR2,shift
 3830 CMP 1,#15
 3840 RSBGT 1,1,#31
 3850 LDR 2,colour        ; Shift faded colour to R,G, or B
 3860 CMP 2,#0
 3870 .palette            ; Update palette
 3880 LDR5,fadein
 3890 LDR 0,shift         ; Change to R,G or B
 3900 CMP 0,#8:MOVGT 0,#0
 3910 SUBS2,1,5:MOVMI2,#0
 3920 SUBS3,1,5:MOVMI3,#0
 3930 SUBS4,1,5:MOVMI4,#0
 3940 MOV 1,1,LSL0
 3950 ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD4,5,4,LSL0
 3960 MOV5,5,LSR#9:ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD3,5,3,LSL0
 3970 MOV5,5,LSR#9:ORR5,5,5,LSL#4:ORR5,5,5,LSL#4:ADD2,5,2,LSL0
 3980 MOV 0,#&3400000     ; VIDC address
 3990 ORR 2,2,#1<<26
 4000 ORR 3,3,#2<<26
 4010 ORR 4,4,#3<<26
 4020 STMIA0,{1-4}
 4030 BIC1,1,#255<<26:ORR 1,1,#20<<26     ; Also set palette entry 16
 4040 ORR 1,1,#16<<26     ; Also set palette entry 16
 4050 STR 1,[0,#4]
 4060 LDMFD 13!,{0-5}     ; OK, that's all for now...
 4070 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
 4080 .fadein:DCD0
 4090 .colour EQUD 0
 4100 .colew:DCD0
 4110 .shift  EQUD 0
 4120 .init               ; Set up new handler etc
 4130 SWI "OS_IntOff"
 4140 SWI "OS_EnterOS"    ; SVC mode please.
 4150 MOV 2,15            ; Remember PSR for returning
 4160 MOV 0,#&3200000     ; IOC address
 4170 MOV 1,#255          ; Ensure vsync interupt's first.
 4180 STRB 1,[0,#&50]
 4190 STRB 1,[0,#&54]
 4200 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
 4210 STRB 1,IRQA
 4220 LDRB 1,[0,#&28]
 4230 STRB 1,IRQB
 4240 LDRB 1,[0,#&38]
 4250 STRB 1,FIQ
 4260 ORR 1,2,#12<<24     ; Turn off all interupts
 4270 TEQP 1,#0
 4280 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 4290 STRB 1,[0,#&18]
 4300 MOV 1,#2+128+4 ; 4 seems to be Serial...
 4310 STRB 1,[0,#&28]
 4320 MOV 1,#0            ; All fast interupts off
 4330 STRB 1,[0,#&38]
 4340 TEQP 2,#3           ; Everything's set so lets go...
 4350 MOVNV 0,0
 4360 MOV 15,14
 4370 .IRQA EQUD 0
 4380 .IRQB EQUD 0
 4390 .FIQ  EQUD 0
 4400 .off                ; I'm sick of this, turn it off!
 4410 SWI "OS_EnterOS"    ; SVC mode of course
 4420 MOV 2,15
 4430 MOV 0,#&3200000
 4440 ORR 1,2,#12<<24     ; Turn off all interupts
 4450 TEQP 1,#0
 4460 LDR 1,IRQA          ; Reset interupt masks
 4470 STRB 1,[0,#&18]
 4480 LDR 1,IRQB
 4490 STRB 1,[0,#&28]
 4500 LDR 1,FIQ
 4510 STRB 1,[0,#&38]
 4520 TEQP 2,#3           ; Reset entry state
 4530 MOVNV 0,0
 4540 MOV 0,#20:SWI 0     ; Reset colours
 4550 MOV 15,14
 4560 ]
 4570 =0
 4580 DEFPROCon
 4590 P%=&18:[OPT2:B handler:]
 4600 CALL init
 4610 ENDPROC
 4620 DEFPROCoff
 4630 P%=&18:[OPT2:B &38006B8:]
 4640 CALL off
 4650 ENDPROC
