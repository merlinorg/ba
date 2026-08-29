   10 REM>ControllZJ
   20 DIM code 231072
   30 reload=&28000
   40 X=OPENIN("Load1C"):len1comp=EXT#X:CLOSE#0:X=OPENIN("Load1"):len1decomp=EXT#X:CLOSE#0
   50 X=OPENIN("Load2C"):len2comp=EXT#X:CLOSE#0:X=OPENIN("Load2"):len2decomp=EXT#X:CLOSE#0
   60 X=OPENIN("Load3C"):len3comp=EXT#X:CLOSE#0:X=OPENIN("Load3"):len3decomp=EXT#X:CLOSE#0
   70 X=OPENIN("Load4C"):len4comp=EXT#X:CLOSE#0:X=OPENIN("Load4"):len4decomp=EXT#X:CLOSE#0
   80 LIBRARY("$.Library.LongUtils")
   90 LIBRARY("TrackerFN3")
  100 LIBRARY("StarFNA")
  110 LIBRARY("M9ScrollFN")
  120 LIBRARY("STrollScFN")
  130 LIBRARY("5Compress")
  140 LIBRARY"ColorThinG"
  150 LIBRARY"FUNCY1"
  160 LIBRARY"FUNCY2"
  170 LIBRARY"FUNCY3"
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
  280 FNmode9scrol
  290 FNstarem
  300 .expand:FNexpand
  310 .tamp:DCD0
  320 .repater:DCD0
  330 .control
  340 FNadr(13,"stackall",1)
  350 STMDB 13!,{0-12,14}
  360 FNldr(0,"ribble",1):MOV1,#&18:STR0,[1]
  370 BL initcolfang
  380 .smartgunloop
  390 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  400 MOV1,#255:FNadr(2,"voler",1):STR1,[2]
  410 MOV0,#0:FNadr(1,"ending",2):STR0,[1]
  420 BL initialize
  430 MOV0,#1:STR0,repater
  440 BL initializemode9
  450  
  460 \ code inhere mode9
  470  
  480 FNevonmode9
  490 FNadr(0,"load1",1):SWI "XOS_CLI":BCS finalizefmode9
  500 MOV0,#reload:BL expand
  510 FNevoffmode9
  520 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  530 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
  540 BL scrllmonlp
  550 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload1p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload1p2",1):FNadr(1,"s2",1):STR0,[1]
  560 MOV 14,15:MOV15,#reload
  570 BL scrllmofflp
  580 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  590  
  600 .bamon
  610 FNevonmode9
  620 FNadr(0,"load2",1):SWI "XOS_CLI":BCS finalizefmode9
  630 MOV0,#reload:BL expand
  640 FNevoffmode9
  650 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  660 MOV0,#8:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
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
  810 ADR0,load3:SWI "XOS_CLI":BCS finalizefmode9:\ used to be 13. no longer.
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
 1000 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:STR0,[1,#4]
 1010 BL scrllmonlp
 1020 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload4p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload4p2",1):FNadr(1,"s2",1):STR0,[1]
 1030 MOV 14,15:MOV15,#reload
 1040 .adbalon
 1050 MOV0,#1:FNadr(1,"ending",2):STR0,[1]
 1060 BL scrllmofflp
 1070 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
 1080 MOV0,#100:STR0,cinter
 1090 .enderlp:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL soundrep:BL clsmode9:BL star:LDR0,cinter:SUBS0,0,#1:STR0,cinter:BNE enderlp
 1100 FNevonmode9:ADR0,load5:SWI "XOS_CLI":BCS finalizefmode9:FNevoffmode9
 1110 BL fadeout9
 1120 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256:SWI "OS_RemoveCursors":SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#102<<14:LDR1,worlf:MOV2,#20<<14:MOV3,#20+288<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24
 1130 ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:MOV0,#100<<14:LDR1,worlf:ADD1,1,#2<<14:MOV2,#18<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1140 BL soundstop:MOV0,#1:SWI "Sound_Enable"
 1150 MOV0,#reload:MOV1,#256:.looperla:LDMIA0,{3}:MVN3,3:STMIA0!,{3}:SUBS1,1,#1:BNE looperla
 1160 MOV14,15:MOV15,#reload
 1170  
 1180 B smartgunloop
 1190 \B finalize
 1200 .worlf:DCD 102+368<<14
 1210 .cinter:DCD0
 1220 .load1:EQUS "LOAD Melanie "+STR$~(reload):DCB13:ALIGN
 1230 .load2:EQUS "LOAD Tracy "+STR$~(reload):DCB13:ALIGN
 1240 .load3:EQUS "LOAD Sonia "+STR$~(reload):DCB13:ALIGN
 1250 .load4:EQUS "LOAD Arabella "+STR$~(reload):DCB13:ALIGN
 1260 .load5:EQUS "LOAD Vegetable "+STR$~reload:DCB13:ALIGN
 1270 .textload2p1:FNstrang("\xB3THIS PART OF BANANALAND WAS CONVERTED FROM A SIMILAR GREAT DEMO ON THE AMIGA; 'NEUTRON DANCER'. NATURALLY HOWEVER, THE ARC VERSION IS VASTLY SUPERIOR; IT WAS WROT BY SICK. ")
 1280 FNstrang("\xB2WELCOME TO THE WORLD OF SPUON DANCER. dFD"):DCB255:ALIGN
 1290 .textload2p2:FNstrang("\xB9ENOUGH OF THAT. \xB2NOW FOR ANOTHER BIT OF BANANALAND. \xB3YOU ARE PRESENTLY WATCHING THE INCREDIBLE SPUON DANCER; PRETTY GOOD, SEEING AS THIS WHOLE DEMO WAS WROT ONLY IN 5 DAYS. WELL ANYWAY, I'LL LEAVE YOU NOW ")
 1300 FNstrang("WITH SPUON DANCER )C(1948 SICK. dFD "):DCB255:ALIGN
 1310 .textload4p1:FNstrang("\xB9 "):DCB255:ALIGN
 1320 .textload4p2:FNstrang("\xB9 "):DCB255:ALIGN
 1330 FNwarble2
 1340 FNwarble
 1350 FNsoundtrack("Piano")
 1360 .enditall
 1370 ]NEXT
 1380 OSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 1390 END
