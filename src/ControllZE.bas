   10 REM>ControllZE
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
  150 LIBRARY"ColorThinE"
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
  380 BL speedlooperXXXX
  390 FNldr(0,"ribble",1):MOV1,#&18:STR0,[1]
  400 BL initcolfang
  410 .smartgunloop
  420 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  430 MOV1,#255:FNadr(2,"voler",1):STR1,[2]
  440 MOV0,#0:FNadr(1,"ending",2):STR0,[1]
  450 BL initialize
  460 MOV0,#1:STR0,repater
  470 BL initializemode9
  480  
  490 \ code inhere mode9
  500  
  510 FNevonmode9
  520 FNadr(0,"load1",1):SWI "XOS_CLI":BCS finalizefmode9
  530 MOV0,#reload:BL expand
  540 FNevoffmode9
  550 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  560 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
  570 BL scrllmonlp
  580 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload1p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload1p2",1):FNadr(1,"s2",1):STR0,[1]
  590 MOV 14,15:MOV15,#reload
  600 BL scrllmofflp
  610 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  620  
  630 .bamon
  640 FNevonmode9
  650 FNadr(0,"load2",1):SWI "XOS_CLI":BCS finalizefmode9
  660 MOV0,#reload:BL expand
  670 FNevoffmode9
  680 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  690 MOV0,#8:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
  700 BL scrllmonlp
  710 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload2p1",0):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload2p2",1):FNadr(1,"s2",1):STR0,[1]
  720 MOV 14,15:MOV15,#reload
  730 BL scrllmofflp
  740 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  750 .banon
  760  
  770 .evern
  780 \ code endhere mode9
  790  
  800 FNevonmode9
  810  
  820 \ code inhere mode13
  830  
  840 ADR0,load3:SWI "XOS_CLI":BCS finalizefmode9:\ used to be 13. no longer.
  850 MOV0,#reload:BL expand
  860 FNevoffmode9
  870 BL initializemode13
  880 MOV 14,15:MOV15,#reload
  890  
  900 \ code endhere mode13
  910  
  920 .balon
  930 BL initializemode9
  940 FNevonmode9
  950  
  960 \ code inhere mode9
  970  
  980 .balon
  990 ADR0,load4:SWI "XOS_CLI":BCS finalizefmode9
 1000 MOV0,#reload:BL expand
 1010 FNevoffmode9
 1020 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
 1030 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:STR0,[1,#4]
 1040 BL scrllmonlp
 1050 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload4p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload4p2",1):FNadr(1,"s2",1):STR0,[1]
 1060 MOV 14,15:MOV15,#reload
 1070 .adbalon
 1080 MOV0,#1:FNadr(1,"ending",2):STR0,[1]
 1090 BL scrllmofflp
 1100 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
 1110 MOV0,#100:STR0,cinter
 1120 .enderlp:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL soundrep:BL clsmode9:BL star:LDR0,cinter:SUBS0,0,#1:STR0,cinter:BNE enderlp
 1130 FNevonmode9:ADR0,load5:SWI "XOS_CLI":BCS finalizefmode9:FNevoffmode9
 1140 BL fadeout9
 1150 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256:SWI "OS_RemoveCursors":SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#102<<14:LDR1,worlf:MOV2,#20<<14:MOV3,#20+288<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24
 1160 ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:MOV0,#100<<14:LDR1,worlf:ADD1,1,#2<<14:MOV2,#18<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1170 BL soundstop:MOV0,#1:SWI "Sound_Enable"
 1180 MOV0,#reload:MOV1,#256:.looperla:LDMIA0,{3}:MVN3,3:STMIA0!,{3}:SUBS1,1,#1:BNE looperla
 1190 MOV14,15:MOV15,#reload
 1200  
 1210 B smartgunloop
 1220 \B finalize
 1230 .worlf:DCD 102+368<<14
 1240 .cinter:DCD0
 1250 .load1:EQUS "LOAD Melanie "+STR$~(reload):DCB13:ALIGN
 1260 .load2:EQUS "LOAD Tracy "+STR$~(reload):DCB13:ALIGN
 1270 .load3:EQUS "LOAD Sonia "+STR$~(reload):DCB13:ALIGN
 1280 .load4:EQUS "LOAD Arabella "+STR$~(reload):DCB13:ALIGN
 1290 .load5:EQUS "LOAD Vegetable "+STR$~reload:DCB13:ALIGN
 1300 .textload2p1:FNstrang("\xB3THIS PART OF BANANALAND WAS CONVERTED FROM A SIMILAR GREAT DEMO ON THE AMIGA; 'NEUTRON DANCER'. NATURALLY HOWEVER, THE ARC VERSION IS VASTLY SUPERIOR; IT WAS WROT BY SICK. ")
 1310 FNstrang("\xB2WELCOME TO THE WORLD OF SPUON DANCER. dFD"):DCB255:ALIGN
 1320 .textload2p2:FNstrang("\xB9ENOUGH OF THAT. \xB2NOW FOR ANOTHER BIT OF BANANALAND. \xB3YOU ARE PRESENTLY WATCHING THE INCREDIBLE SPUON DANCER; PRETTY GOOD, SEEING AS THIS WHOLE DEMO WAS WROT ONLY IN 5 DAYS. WELL ANYWAY, I'LL LEAVE YOU NOW ")
 1330 FNstrang("WITH SPUON DANCER )C(1948 SICK. dFD "):DCB255:ALIGN
 1340 .textload4p1:FNstrang("\xB9 "):DCB255:ALIGN
 1350 .textload4p2:FNstrang("\xB9 "):DCB255:ALIGN
 1360 .eventmode9
 1370 CMP0,#4:MOVNES15,14
 1380 STMFD13!,{0-12,14}
 1390 MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}
 1400 BL scrswmode9
 1410 BL soundrep
 1420 BL clsmode9:BL star
 1430 LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0
 1440 LDMFD13!,{0-12,14}
 1450 MOVS15,14
 1460 .eventmode13:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:BL scrswmode13:BL clsmode13:BL star13:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
 1470 .eventmuser:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
 1480 MOVS15,14
 1490 .tampel:BL calls1:BL calls2
 1500 .scrno:DCD0:.scrllmofflp:STMFD13!,{14}:MOV0,#208:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
 1510 .scrllmofflploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno
 1520 BPL scrllmofflploop
 1530 LDMFD13!,{15}^
 1540 .fadeout9:STMFD13!,{14}:MOV0,#208:STR0,scrno:.fadeoutlp9:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
 1550 BPL fadeoutlp9:MOV1,#0:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
 1560 .fadein:STMFD13!,{14}:MOV0,#0:STR0,scrno:.fadeinlp:MOV0,#19:SWI "OS_Byte":BL scrswmode13:BL clsmode13:BL star13:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
 1570 CMP 0,#208:BNE fadeinlp:MOV1,#255:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
 1580 .scrllmonlp:STMFD13!,{14}:MOV0,#0:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk2:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
 1590 .scrllmonlploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno
 1600 CMP 0,#208:BNE scrllmonlploop
 1610 LDMFD13!,{15}^
 1620 .blacnk:DCD&71717172:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171
 1630 DCB&71
 1640 DCB255:ALIGN
 1650 .blacnk2:DCD&6F6F6F70:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCB&6F:DCB255:ALIGN
 1660 .initializemode13:STMFD13!,{14}:MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
 1670 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47+16<<14:MOV1,#47+176<<14:MOV2,#36<<14:MOV3,#36+256<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1680 MOV0,#40+16<<14:MOV1,#60+176<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1690 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#320*280*2/4:.loopcls13:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls13
 1700 MOV0,#reload:FNadr(1,"scrswmode13",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode13",0):STMDB0!,{1}:FNadr(1,"star13",1):STMDB0!,{1}
 1710 LDMFD13!,{15}^
 1720 .initialize
 1730 STMFD13!,{14}
 1740 MOV0,#200:MOV1,#3:SWI "OS_Byte"
 1750 MOV0,#229
 1760 MOV1,#255
 1770 MOV2,#0
 1780 SWI "OS_Byte"
 1790 \LDR0,repater:\MOVS0,0:\BLEQ speedlooperXXXX
 1800 MOV0,#2:SWI "Sound_Enable":BL soundinit
 1810 LDMFD13!,{15}^
 1820 .initializemode9
 1830 STMFD13!,{14}
 1840 MOV0,#19:SWI "OS_Byte"
 1850 SWI 256+22
 1860 SWI 256+9
 1870 SWI "OS_RemoveCursors"
 1880 ADR10,recols:MOV11,#endrecols-recols:.looprecol:LDRB0,[10],#1:SWI "OS_WriteC":SUBS11,11,#1:BNE looprecol
 1890 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
 1900 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1910 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#192*280*2/4*2:.loopcls:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls
 1920 BL inits1
 1930 BL inits2
 1940 MOV0,#reload:FNadr(1,"scrswmode9",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode9",0):STMDB0!,{1}:FNadr(1,"star",2):STMDB0!,{1}:FNadr(1,"calls1",1):STMDB0!,{1}:FNadr(1,"calls2",1):STMDB0!,{1}:FNadr(1,"starneb",1)
 1950 STMDB0!,{1}:FNadr(1,"starnebfo",1):STMDB0!,{1}
 1960 LDMFD13!,{15}^
 1970 .recols:FNcolit(0,0,0,0):FNcolit(7,120,120,120):FNcolit(11,189,189,189):FNcolit(15,255,225,0):FNcolit(12,0,96,96):FNcolit(13,0,160,160):FNcolit(14,0,240,240)
 1980 ]FORA%=7TO15:[OPTpass:FNcolit(FNchang(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
 1990 ALIGN
 2000 .endrecols
 2010 FNwarble
 2020 ]NEXT
 2030 OSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 2040 END
