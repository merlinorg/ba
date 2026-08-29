   10 REM>ControllZD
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
  150 LIBRARY"ColorThinB"
  160 LIBRARY"FUNCY1"
  170 LIBRARY"FUNCY2"
  180 L%=reload+131072
  190 FOR pass=8 TO 10 STEP2
  200 P%=code
  210 [OPT pass
  220 B control
  230 .stackall
  240 EQUS "MARY"
  250 .wipe
  260 .ribble:B handler-&18+ribble
  270 FNcolorfang
  280 FNsoundtrack("Piano")
  290 FNmode9scrol
  300 FNtimerslo
  310 FNstarem
  320 .expand:FNexpand
  330 .tamp:DCD0
  340 .repater:DCD0
  350 .control
  360 FNadr(13,"stackall",1)
  370 STMDB 13!,{0-12,14}
  380 FNldr(0,"ribble",1):MOV1,#&18:STR0,[1]
  390 BL initcolfang
  400 .smartgunloop
  410 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  420 MOV1,#255:FNadr(2,"voler",1):STR1,[2]
  430 MOV0,#0:FNadr(1,"ending",2):STR0,[1]
  440 BL initialize
  450 MOV0,#1:STR0,repater
  460 BL initializemode9
  470  
  480 \ code inhere mode9
  490  
  500 FNevonmode9
  510 FNadr(0,"load1",1):SWI "XOS_CLI":BCS finalizefmode9
  520 MOV0,#reload:BL expand
  530 FNevoffmode9
  540 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  550 BL scrllmonlp
  560 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload1p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload1p2",1):FNadr(1,"s2",1):STR0,[1]
  570 MOV 14,15:MOV15,#reload
  580 BL scrllmofflp
  590 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  600  
  610 .bamon
  620 FNevonmode9
  630 FNadr(0,"load2",1):SWI "XOS_CLI":BCS finalizefmode9
  640 MOV0,#reload:BL expand
  650 FNevoffmode9
  660 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  670 BL scrllmonlp
  680 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload2p1",0):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload2p2",1):FNadr(1,"s2",1):STR0,[1]
  690 MOV 14,15:MOV15,#reload
  700 BL scrllmofflp
  710 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  720 .banon
  730  
  740 .evern
  750 \ code endhere mode9
  760  
  770 FNevonmode9
  780  
  790 \ code inhere mode13
  800  
  810 ADR0,load3:SWI "XOS_CLI":BCS finalizefmode13
  820 MOV0,#reload:BL expand
  830 FNevoffmode9
  840 BL initializemode13
  850 MOV 14,15:MOV15,#reload
  860  
  870 \ code endhere mode13
  880  
  890 .balon
  900 BL initializemode9
  910 FNevonmode9
  920  
  930 \ code inhere mode9
  940  
  950 .balon
  960 ADR0,load4:SWI "XOS_CLI":BCS finalizefmode9
  970 MOV0,#reload:BL expand
  980 FNevoffmode9
  990 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
 1000 BL scrllmonlp
 1010 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload4p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload4p2",1):FNadr(1,"s2",1):STR0,[1]
 1020 MOV 14,15:MOV15,#reload
 1030 .adbalon
 1040 MOV0,#1:FNadr(1,"ending",2):STR0,[1]
 1050 BL scrllmofflp
 1060 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
 1070 MOV0,#100:STR0,cinter
 1080 .enderlp:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL soundrep:BL clsmode9:BL star:LDR0,cinter:SUBS0,0,#1:STR0,cinter:BNE enderlp
 1090 FNevonmode9:ADR0,load5:SWI "XOS_CLI":BCS finalizefmode9:FNevoffmode9
 1100 BL fadeout9
 1110 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256:SWI "OS_RemoveCursors":SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#102<<14:LDR1,worlf:MOV2,#20<<14:MOV3,#20+288<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24
 1120 ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:MOV0,#100<<14:LDR1,worlf:ADD1,1,#2<<14:MOV2,#18<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1130 BL soundstop:MOV0,#1:SWI "Sound_Enable"
 1140 MOV0,#reload:MOV1,#256:.looperla:LDMIA0,{3}:MVN3,3:STMIA0!,{3}:SUBS1,1,#1:BNE looperla
 1150 MOV14,15:MOV15,#reload
 1160  
 1170 B smartgunloop
 1180 \B finalize
 1190 .worlf:DCD 102+368<<14
 1200 .cinter:DCD0
 1210 .load1:EQUS "LOAD Melanie "+STR$~(reload):DCB13:ALIGN
 1220 .load2:EQUS "LOAD Tracy "+STR$~(reload):DCB13:ALIGN
 1230 .load3:EQUS "LOAD Sonia "+STR$~(reload):DCB13:ALIGN
 1240 .load4:EQUS "LOAD Arabella "+STR$~(reload):DCB13:ALIGN
 1250 .load5:EQUS "LOAD Vegetable "+STR$~reload:DCB13:ALIGN
 1260 .textload2p1:FNstrang("\xB3THIS PART OF BANANALAND WAS CONVERTED FROM A SIMILAR GREAT DEMO ON THE AMIGA; 'NEUTRON DANCER'. NATURALLY HOWEVER, THE ARC VERSION IS VASTLY SUPERIOR; IT WAS WROT BY SICK. ")
 1270 FNstrang("\xB2WELCOME TO THE WORLD OF SPUON DANCER. dFD"):DCB255:ALIGN
 1280 .textload2p2:FNstrang("\xB9ENOUGH OF THAT. \xB2NOW FOR ANOTHER BIT OF BANANALAND. \xB3YOU ARE PRESENTLY WATCHING THE INCREDIBLE SPUON DANCER; PRETTY GOOD, SEEING AS THIS WHOLE DEMO WAS WROT ONLY IN 5 DAYS. WELL ANYWAY, I'LL LEAVE YOU NOW ")
 1290 FNstrang("WITH SPUON DANCER )C(1948 SICK. dFD "):DCB255:ALIGN
 1300 .textload4p1:FNstrang("\xB9 "):DCB255:ALIGN
 1310 .textload4p2:FNstrang("\xB9 "):DCB255:ALIGN
 1320 .eventmode9
 1330 CMP0,#4:MOVNES15,14
 1340 STMFD13!,{0-12,14}
 1350 MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}
 1360 BL scrswmode9
 1370 BL soundrep
 1380 BL clsmode9:BL star
 1390 LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0
 1400 LDMFD13!,{0-12,14}
 1410 MOVS15,14
 1420 .eventmode13:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:BL scrswmode13:BL clsmode13:BL star13:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
 1430 .eventmuser:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
 1440 MOVS15,14
 1450 .tampel:BL calls1:BL calls2
 1460 .scrno:DCD0:.scrllmofflp:STMFD13!,{14}:MOV0,#208:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
 1470 .scrllmofflploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno
 1480 BPL scrllmofflploop
 1490 LDMFD13!,{15}^
 1500 .fadeout9:STMFD13!,{14}:MOV0,#208:STR0,scrno:.fadeoutlp9:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
 1510 BPL fadeoutlp9:MOV1,#0:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
 1520 .fadein:STMFD13!,{14}:MOV0,#0:STR0,scrno:.fadeinlp:MOV0,#19:SWI "OS_Byte":BL scrswmode13:BL clsmode13:BL star13:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
 1530 CMP 0,#208:BNE fadeinlp:MOV1,#255:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
 1540 .scrllmonlp:STMFD13!,{14}:MOV0,#0:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk2:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
 1550 .scrllmonlploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno
 1560 CMP 0,#208:BNE scrllmonlploop
 1570 LDMFD13!,{15}^
 1580 .blacnk:DCD&71717172:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171
 1590 DCB&71
 1600 DCB255:ALIGN
 1610 .blacnk2:DCD&6F6F6F70:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCB&6F:DCB255:ALIGN
 1620 .initializemode13:STMFD13!,{14}:MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
 1630 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47+16<<14:MOV1,#47+176<<14:MOV2,#36<<14:MOV3,#36+256<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1640 MOV0,#40+16<<14:MOV1,#60+176<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1650 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#320*280*2/4:.loopcls13:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls13
 1660 MOV0,#reload:FNadr(1,"scrswmode13",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode13",0):STMDB0!,{1}:FNadr(1,"star13",1):STMDB0!,{1}
 1670 LDMFD13!,{15}^
 1680 .initialize
 1690 STMFD13!,{14}
 1700 MOV0,#200:MOV1,#3:SWI "OS_Byte"
 1710 MOV0,#229
 1720 MOV1,#255
 1730 MOV2,#0
 1740 SWI "OS_Byte"
 1750 LDR0,repater:MOVS0,0:BLEQ speedlooperXXXX
 1760 MOV0,#2:SWI "Sound_Enable":BL soundinit
 1770 LDMFD13!,{15}^
 1780 .initializemode9
 1790 STMFD13!,{14}
 1800 MOV0,#19:SWI "OS_Byte"
 1810 SWI 256+22
 1820 SWI 256+9
 1830 SWI "OS_RemoveCursors"
 1840 ADR10,recols:MOV11,#endrecols-recols:.looprecol:LDRB0,[10],#1:SWI "OS_WriteC":SUBS11,11,#1:BNE looprecol
 1850 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1860 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1870 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#192*280*2/4*2:.loopcls:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls
 1880 BL inits1
 1890 BL inits2
 1900 MOV0,#reload:FNadr(1,"scrswmode9",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode9",0):STMDB0!,{1}:FNadr(1,"star",2):STMDB0!,{1}:FNadr(1,"calls1",1):STMDB0!,{1}:FNadr(1,"calls2",1):STMDB0!,{1}:FNadr(1,"starneb",1)
 1910 STMDB0!,{1}:FNadr(1,"starnebfo",1):STMDB0!,{1}
 1920 LDMFD13!,{15}^
 1930 .recols:FNcolit(0,0,0,0):FNcolit(7,120,120,120):FNcolit(11,189,189,189):FNcolit(15,255,225,0):FNcolit(12,0,96,96):FNcolit(13,0,160,160):FNcolit(14,0,240,240)
 1940 ]FORA%=7TO15:[OPTpass:FNcolit(FNchang(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
 1950 ALIGN
 1960 .endrecols
 1970 FNwarble
 1980 ]NEXT
 1990 OSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 2000 END
