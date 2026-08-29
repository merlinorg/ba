   10 REM>ControllZH
   20 DIM code 231072
   30 reload=&28000
   40 X=OPENIN("Load1C"):len1comp=EXT#X:CLOSE#0:X=OPENIN("Load1"):len1decomp=EXT#X:CLOSE#0
   50 X=OPENIN("Load2C"):len2comp=EXT#X:CLOSE#0:X=OPENIN("Load2"):len2decomp=EXT#X:CLOSE#0
   60 X=OPENIN("Load3C"):len3comp=EXT#X:CLOSE#0:X=OPENIN("Load3"):len3decomp=EXT#X:CLOSE#0
   70 X=OPENIN("Load4C"):len4comp=EXT#X:CLOSE#0:X=OPENIN("Load4"):len4decomp=EXT#X:CLOSE#0
   80 LIBRARY("$.Library.LongUtils")
   90 LIBRARY("TrackerFN3")
  100 LIBRARY("StarFN9")
  110 LIBRARY("M9ScrollFN")
  120 LIBRARY("STrollScFN")
  130 LIBRARY("5Compress")
  140 LIBRARY("Timerslo3")
  150 LIBRARY"ColorThinG"
  160 LIBRARY"FUNCY1"
  170 LIBRARY"FUNCY2"
  180 LIBRARY"FUNCY3"
  190 L%=reload+131072
  200 FOR pass=8 TO 10 STEP2
  210 P%=code
  220 [OPT pass
  230 B control
  240 .stackall
  250 EQUS "MARY"
  260 .wipe
  270 .ribble:B handler-&18+ribble
  280 FNcolorfang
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
 1360 FNwarble2
 1370 FNwarble
 1380 FNsoundtrack("Piano")
 1390 .enditall
 1400 ]NEXT
 1410 OSCLI("SAVE :0.*.Sheepoid "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 1411 REMOSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 1420 END
