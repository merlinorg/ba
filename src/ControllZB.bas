   10 REM>ControllZB
   20 DIM code 231072
   30 reload=&28000
   40 X=OPENIN("Load1C"):len1comp=EXT#X:CLOSE#0:X=OPENIN("Load1"):len1decomp=EXT#X:CLOSE#0
   50 X=OPENIN("Load2C"):len2comp=EXT#X:CLOSE#0:X=OPENIN("Load2"):len2decomp=EXT#X:CLOSE#0
   60 X=OPENIN("Load3C"):len3comp=EXT#X:CLOSE#0:X=OPENIN("Load3"):len3decomp=EXT#X:CLOSE#0
   70 X=OPENIN("Load4C"):len4comp=EXT#X:CLOSE#0:X=OPENIN("Load4"):len4decomp=EXT#X:CLOSE#0
   80 LIBRARY("$.Library.LongUtils")
   90 LIBRARY("TrackerFN2")
  100 LIBRARY("StarFN8")
  110 LIBRARY("M9ScrollFN")
  120 LIBRARY("STrollScFN")
  130 LIBRARY("5Compress")
  140 LIBRARY("Timerslo3")
  150 LIBRARY"ColorThin9"
  160 LIBRARY"FUNCY1"
  170 L%=reload+131072
  180 FOR pass=8 TO 10 STEP2
  190 P%=code
  200 [OPT pass
  210 B control
  220 .stackall
  230 EQUS "MARY"
  240 .wipe
  250 .ribble:B handler-&18+ribble
  260 FNsoundtrack("Piano")
  270 FNmode9scrol
  280 FNtimerslo
  290 FNstarem
  300 FNcolorfang
  310 .expand:FNexpand
  320 .tamp:DCD0
  330 .repater:DCD0
  340 .control
  350 FNadr(13,"stackall",1)
  360 STMDB 13!,{0-12,14}
  370 FNldr(0,"ribble",1):MOV1,#&18:STR0,[1]
  380 BL initcolfang
  390 .smartgunloop
  400 MOV0,#0:STR0,widgeter
  410 MOV1,#255:FNadr(2,"voler",1):STR1,[2]
  420 MOV0,#0:FNadr(1,"ending",2):STR0,[1]
  430 BL initialize
  440 MOV0,#1:STR0,repater
  450 BL initializemode9
  460  
  470 \ code inhere mode9
  480  
  490 FNevonmode9
  500 FNadr(0,"load1",1):SWI "XOS_CLI":BCS finalizefmode9
  510 MOV0,#reload:BL expand
  520 FNevoffmode9
  530 MOV0,#1:STR0,widgeter
  540 BL scrllmonlp
  550 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload1p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload1p2",1):FNadr(1,"s2",1):STR0,[1]
  560 MOV 14,15:MOV15,#reload
  570 BL scrllmofflp
  580 MOV0,#0:STR0,widgeter
  590  
  600 .bamon
  610 FNevonmode9
  620 FNadr(0,"load2",0):SWI "XOS_CLI":BCS finalizefmode9
  630 MOV0,#reload:BL expand
  640 FNevoffmode9
  650 MOV0,#1:STR0,widgeter
  660 BL scrllmonlp
  670 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload2p1",0):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload2p2",1):FNadr(1,"s2",1):STR0,[1]
  680 MOV 14,15:MOV15,#reload
  690 BL scrllmofflp
  700 MOV0,#0:STR0,widgeter
  710 .banon
  720  
  730 .evern
  740 \ code endhere mode9
  750  
  760 FNevonmode9
  770  
  780 \ code inhere mode13
  790  
  800 ADR0,load3:SWI "XOS_CLI":BCS finalizefmode13
  810 MOV0,#reload:BL expand
  820 FNevoffmode9
  830 BL initializemode13
  840 MOV 14,15:MOV15,#reload
  850  
  860 \ code endhere mode13
  870  
  880 .balon
  890 BL initializemode9
  900 FNevonmode9
  910  
  920 \ code inhere mode9
  930  
  940 .balon
  950 ADR0,load4:SWI "XOS_CLI":BCS finalizefmode9
  960 MOV0,#reload:BL expand
  970 FNevoffmode9
  980 MOV0,#1:STR0,widgeter
  990 BL scrllmonlp
 1000 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload4p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload4p2",1):FNadr(1,"s2",1):STR0,[1]
 1010 MOV 14,15:MOV15,#reload
 1020 .adbalon
 1030 MOV0,#1:FNadr(1,"ending",2):STR0,[1]
 1040 BL scrllmofflp
 1050 MOV0,#0:STR0,widgeter
 1060 MOV0,#100:STR0,cinter
 1070 .enderlp:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL soundrep:BL clsmode9:BL star:LDR0,cinter:SUBS0,0,#1:STR0,cinter:BNE enderlp
 1080 FNevonmode9:ADR0,load5:SWI "XOS_CLI":BCS finalizefmode9:FNevoffmode9
 1090 BL fadeout9
 1100 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256:SWI "OS_RemoveCursors":SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#102<<14:LDR1,worlf:MOV2,#20<<14:MOV3,#20+288<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24
 1110 ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:MOV0,#100<<14:LDR1,worlf:ADD1,1,#2<<14:MOV2,#18<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1120 BL soundstop:MOV0,#1:SWI "Sound_Enable"
 1130 MOV0,#reload:MOV1,#256:.looperla:LDMIA0,{3}:MVN3,3:STMIA0!,{3}:SUBS1,1,#1:BNE looperla
 1140 MOV14,15:MOV15,#reload
 1150  
 1160 B smartgunloop
 1170 \B finalize
 1180 .worlf:DCD 102+368<<14
 1190 .cinter:DCD0
 1200 .load1:EQUS "LOAD Melanie "+STR$~(reload):DCB13:ALIGN
 1210 .load2:EQUS "LOAD Tracy "+STR$~(reload):DCB13:ALIGN
 1220 .load3:EQUS "LOAD Sonia "+STR$~(reload):DCB13:ALIGN
 1230 .load4:EQUS "LOAD Arabella "+STR$~(reload):DCB13:ALIGN
 1240 .load5:EQUS "LOAD Vegetable "+STR$~reload:DCB13:ALIGN
 1250 .textload2p1:FNstrang("\xB3THIS PART OF BANANALAND WAS CONVERTED FROM A SIMILAR GREAT DEMO ON THE AMIGA; 'NEUTRON DANCER'. NATURALLY HOWEVER, THE ARC VERSION IS VASTLY SUPERIOR; IT WAS WROT BY SICK. ")
 1260 FNstrang("\xB2WELCOME TO THE WORLD OF SPUON DANCER. dFD"):DCB255:ALIGN
 1270 .textload2p2:FNstrang("\xB9ENOUGH OF THAT. \xB2NOW FOR ANOTHER BIT OF BANANALAND. \xB3YOU ARE PRESENTLY WATCHING THE INCREDIBLE SPUON DANCER; PRETTY GOOD, SEEING AS THIS WHOLE DEMO WAS WROT ONLY IN 5 DAYS. WELL ANYWAY, I'LL LEAVE YOU NOW ")
 1280 FNstrang("WITH SPUON DANCER )C(1948 SICK. dFD "):DCB255:ALIGN
 1290 .textload4p1:FNstrang("\xB9 "):DCB255:ALIGN
 1300 .textload4p2:FNstrang("\xB9 "):DCB255:ALIGN
 1310 .eventmode9
 1320 CMP0,#4:MOVNES15,14
 1330 STMFD13!,{0-12,14}
 1340 MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}
 1350 BL scrswmode9
 1360 BL soundrep
 1370 BL clsmode9:BL star
 1380 LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0
 1390 LDMFD13!,{0-12,14}
 1400 MOVS15,14
 1410 .eventmode13:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:BL scrswmode13:BL clsmode13:BL star13:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
 1420 .eventmuser:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
 1430 MOVS15,14
 1440 .tampel:BL calls1:BL calls2
 1450 .scrno:DCD0:.scrllmofflp:STMFD13!,{14}:MOV0,#208:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
 1460 .scrllmofflploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno
 1470 BPL scrllmofflploop
 1480 LDMFD13!,{15}^
 1490 .fadeout9:STMFD13!,{14}:MOV0,#208:STR0,scrno:.fadeoutlp9:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
 1500 BPL fadeoutlp9:MOV1,#0:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
 1510 .fadein:STMFD13!,{14}:MOV0,#0:STR0,scrno:.fadeinlp:MOV0,#19:SWI "OS_Byte":BL scrswmode13:BL clsmode13:BL star13:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
 1520 CMP 0,#208:BNE fadeinlp:MOV1,#255:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
 1530 .scrllmonlp:STMFD13!,{14}:MOV0,#0:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk2:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
 1540 .scrllmonlploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno
 1550 CMP 0,#208:BNE scrllmonlploop
 1560 LDMFD13!,{15}^
 1570 .blacnk:DCD&71717172:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171
 1580 DCB&71
 1590 DCB255:ALIGN
 1600 .blacnk2:DCD&6F6F6F70:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCB&6F:DCB255:ALIGN
 1610 .initializemode13:STMFD13!,{14}:MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
 1620 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47+16<<14:MOV1,#47+176<<14:MOV2,#36<<14:MOV3,#36+256<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1630 MOV0,#40+16<<14:MOV1,#60+176<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1640 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#320*280*2/4:.loopcls13:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls13
 1650 MOV0,#reload:FNadr(1,"scrswmode13",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode13",0):STMDB0!,{1}:FNadr(1,"star13",1):STMDB0!,{1}
 1660 LDMFD13!,{15}^
 1670 .initialize
 1680 STMFD13!,{14}
 1690 MOV0,#200:MOV1,#3:SWI "OS_Byte"
 1700 MOV0,#229
 1710 MOV1,#255
 1720 MOV2,#0
 1730 SWI "OS_Byte"
 1740 LDR0,repater:MOVS0,0:BLEQ speedlooperXXXX
 1750 MOV0,#2:SWI "Sound_Enable":BL soundinit
 1760 LDMFD13!,{15}^
 1770 .initializemode9
 1780 STMFD13!,{14}
 1790 MOV0,#19:SWI "OS_Byte"
 1800 SWI 256+22
 1810 SWI 256+9
 1820 SWI "OS_RemoveCursors"
 1830 ADR10,recols:MOV11,#endrecols-recols:.looprecol:LDRB0,[10],#1:SWI "OS_WriteC":SUBS11,11,#1:BNE looprecol
 1840 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1850 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1860 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#192*280*2/4*2:.loopcls:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls
 1870 BL inits1
 1880 BL inits2
 1890 MOV0,#reload:FNadr(1,"scrswmode9",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode9",0):STMDB0!,{1}:FNadr(1,"star",2):STMDB0!,{1}:FNadr(1,"calls1",1):STMDB0!,{1}:FNadr(1,"calls2",1):STMDB0!,{1}:FNadr(1,"starneb",1)
 1900 STMDB0!,{1}:FNadr(1,"starnebfo",1):STMDB0!,{1}
 1910 LDMFD13!,{15}^
 1920 .recols:FNcolit(0,0,0,0):FNcolit(7,120,120,120):FNcolit(11,189,189,189):FNcolit(15,255,225,0):FNcolit(12,0,96,96):FNcolit(13,0,160,160):FNcolit(14,0,240,240)
 1930 ]FORA%=7TO15:[OPTpass:FNcolit(FNchang(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
 1940 ALIGN
 1950 .endrecols
 1960 .scrswmode9:STMFD13!,{0-12,14}:LDR0,m9ofs+1:MOV1,#356:LDMIA1,{1}:ADD0,0,1:MOV1,#&10C0:STMIA1,{0}:LDR0,m9ofs+1:EOR0,0,#280*192:STR0,m9ofs+1:MOV0,#22:ADR1,m9ofs:SWI "OS_Word":LDMFD13!,{0-12,15}^
 1970 DCW0:DCB0:.m9ofs:DCB2:DCD0:ALIGN
 1980 .scrswmode13:STMFD13!,{0-12,14}:LDR0,m13ofs+1:MOV1,#356:LDMIA1,{1}:ADD0,0,1:MOV1,#&10C0:STMIA1,{0}:LDR0,m13ofs+1:MOV1,#256*320:EOR0,0,1:STR0,m13ofs+1:MOV0,#22:ADR1,m13ofs:SWI "OS_Word":LDMFD13!,{0-12,15}^
 1990 DCW0:DCB0:.m13ofs:DCB2:DCD0:ALIGN
 2000 .clsmode9:MOV0,#&10C0:LDMIA0,{0}:ADD0,0,#32*192:MOV1,#216/4:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:MOV9,2:.loopcls:]FORA%=1TO192/8/4*4:[OPTpass:STMIA0!,{2-9}:]NEXT:[OPTpass:SUBS1,1,#1:BNE loopcls:MOVS 15,14
 2010 .clsmode13:MOV0,#&10C0:LDMIA0,{0}:MOV1,#256/4:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:MOV9,2:.loopcls:]FORA%=1TO320/8/4*4:[OPTpass:STMIA0!,{2-9}:]NEXT:[OPTpass:SUBS1,1,#1:BNE loopcls:MOVS 15,14
 2020 .wordpling:EQUS "SICK"
 2030 .finalizefmode9:FNevoffmode9:B finalize
 2040 .finalizefmode13:FNevoffmode13:B finalize
 2050 .finalize
 2060 MOV0,#229:MOV1,#0:MOV2,#0:SWI "OS_Byte"
 2070 SWI "OS_RestoreCursors"
 2080 SWI 256+22:SWI 256+15
 2090 MOV0,#2:SWI "Sound_Enable"
 2100 LDR2,wordpling:MOV0,#&28000:MOV1,#&7C000:.fa3:STMIA0!,{2}:CMP1,0:BNE fa3
 2110 FNadr(0,"wipe",1)
 2120 ADR1,fandle
 2130 .pres:LDR2,wordpling
 2140 .fandle:STMIA0!,{2}:CMP1,0:BNE fandle
 2150 MOV0,#200:MOV1,#0:SWI "OS_Byte"
 2160 FNadr(13,"stackall",1)
 2170 LDMDB 13!,{0-12,15}^
 2180 .enditall
 2190 ]NEXT
 2200 OSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 2210 END
