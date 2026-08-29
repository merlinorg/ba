   10 REM>ControllZF
   20 DIM code 231072
   30 reload=&28000
   40 X=OPENIN("Load1C"):len1comp=EXT#X:CLOSE#0:X=OPENIN("Load1"):len1decomp=EXT#X:CLOSE#0
   50 X=OPENIN("Load2C"):len2comp=EXT#X:CLOSE#0:X=OPENIN("Load2"):len2decomp=EXT#X:CLOSE#0
   60 X=OPENIN("Load3C"):len3comp=EXT#X:CLOSE#0:X=OPENIN("Load3"):len3decomp=EXT#X:CLOSE#0
   70 X=OPENIN("Load4C"):len4comp=EXT#X:CLOSE#0:X=OPENIN("Load4"):len4decomp=EXT#X:CLOSE#0
   80 LIBRARY("$.Library.LongUtils")
   90 LIBRARY("TrackerFN3")
  100 LIBRARY("StarFN8")
  110 LIBRARY("M9ScrollFN")
  120 LIBRARY("STrollScFN")
  130 LIBRARY("5Compress")
  140 LIBRARY("Timerslo3")
  150 LIBRARY"ColorThinE"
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
  290 FNsoundtrack("Piano")
  300 FNmode9scrol
  310 FNtimerslo
  320 FNstarem
  330 .expand:FNexpand
  340 .tamp:DCD0
  350 .repater:DCD0
  360 .control
  370 FNadr(13,"stackall",1)
  380 STMDB 13!,{0-12,14}
  390 BL speedlooperXXXX
  400 FNldr(0,"ribble",1):MOV1,#&18:STR0,[1]
  410 BL initcolfang
  420 .smartgunloop
  430 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  440 MOV1,#255:FNadr(2,"voler",1):STR1,[2]
  450 MOV0,#0:FNadr(1,"ending",2):STR0,[1]
  460 BL initialize
  470 MOV0,#1:STR0,repater
  480 BL initializemode9
  490  
  500 \ code inhere mode9
  510  
  520 FNevonmode9
  530 FNadr(0,"load1",1):SWI "XOS_CLI":BCS finalizefmode9
  540 MOV0,#reload:BL expand
  550 FNevoffmode9
  560 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  570 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
  580 BL scrllmonlp
  590 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload1p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload1p2",1):FNadr(1,"s2",1):STR0,[1]
  600 MOV 14,15:MOV15,#reload
  610 BL scrllmofflp
  620 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  630  
  640 .bamon
  650 FNevonmode9
  660 FNadr(0,"load2",1):SWI "XOS_CLI":BCS finalizefmode9
  670 MOV0,#reload:BL expand
  680 FNevoffmode9
  690 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  700 MOV0,#8:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
  710 BL scrllmonlp
  720 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload2p1",0):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload2p2",1):FNadr(1,"s2",1):STR0,[1]
  730 MOV 14,15:MOV15,#reload
  740 BL scrllmofflp
  750 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  760 .banon
  770  
  780 .evern
  790 \ code endhere mode9
  800  
  810 FNevonmode9
  820  
  830 \ code inhere mode13
  840  
  850 ADR0,load3:SWI "XOS_CLI":BCS finalizefmode9:\ used to be 13. no longer.
  860 MOV0,#reload:BL expand
  870 FNevoffmode9
  880 BL initializemode13
  890 MOV 14,15:MOV15,#reload
  900  
  910 \ code endhere mode13
  920  
  930 .balon
  940 BL initializemode9
  950 FNevonmode9
  960  
  970 \ code inhere mode9
  980  
  990 .balon
 1000 ADR0,load4:SWI "XOS_CLI":BCS finalizefmode9
 1010 MOV0,#reload:BL expand
 1020 FNevoffmode9
 1030 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
 1040 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:STR0,[1,#4]
 1050 BL scrllmonlp
 1060 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload4p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload4p2",1):FNadr(1,"s2",1):STR0,[1]
 1070 MOV 14,15:MOV15,#reload
 1080 .adbalon
 1090 MOV0,#1:FNadr(1,"ending",2):STR0,[1]
 1100 BL scrllmofflp
 1110 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
 1120 MOV0,#100:STR0,cinter
 1130 .enderlp:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL soundrep:BL clsmode9:BL star:LDR0,cinter:SUBS0,0,#1:STR0,cinter:BNE enderlp
 1140 FNevonmode9:ADR0,load5:SWI "XOS_CLI":BCS finalizefmode9:FNevoffmode9
 1150 BL fadeout9
 1160 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256:SWI "OS_RemoveCursors":SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#102<<14:LDR1,worlf:MOV2,#20<<14:MOV3,#20+288<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24
 1170 ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:MOV0,#100<<14:LDR1,worlf:ADD1,1,#2<<14:MOV2,#18<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1180 BL soundstop:MOV0,#1:SWI "Sound_Enable"
 1190 MOV0,#reload:MOV1,#256:.looperla:LDMIA0,{3}:MVN3,3:STMIA0!,{3}:SUBS1,1,#1:BNE looperla
 1200 MOV14,15:MOV15,#reload
 1210  
 1220 B smartgunloop
 1230 \B finalize
 1240 .worlf:DCD 102+368<<14
 1250 .cinter:DCD0
 1260 .load1:EQUS "LOAD Melanie "+STR$~(reload):DCB13:ALIGN
 1270 .load2:EQUS "LOAD Tracy "+STR$~(reload):DCB13:ALIGN
 1280 .load3:EQUS "LOAD Sonia "+STR$~(reload):DCB13:ALIGN
 1290 .load4:EQUS "LOAD Arabella "+STR$~(reload):DCB13:ALIGN
 1300 .load5:EQUS "LOAD Vegetable "+STR$~reload:DCB13:ALIGN
 1310 .textload2p1:FNstrang("\xB3THIS PART OF BANANALAND WAS CONVERTED FROM A SIMILAR GREAT DEMO ON THE AMIGA; 'NEUTRON DANCER'. NATURALLY HOWEVER, THE ARC VERSION IS VASTLY SUPERIOR; IT WAS WROT BY SICK. ")
 1320 FNstrang("\xB2WELCOME TO THE WORLD OF SPUON DANCER. dFD"):DCB255:ALIGN
 1330 .textload2p2:FNstrang("\xB9ENOUGH OF THAT. \xB2NOW FOR ANOTHER BIT OF BANANALAND. \xB3YOU ARE PRESENTLY WATCHING THE INCREDIBLE SPUON DANCER; PRETTY GOOD, SEEING AS THIS WHOLE DEMO WAS WROT ONLY IN 5 DAYS. WELL ANYWAY, I'LL LEAVE YOU NOW ")
 1340 FNstrang("WITH SPUON DANCER )C(1948 SICK. dFD "):DCB255:ALIGN
 1350 .textload4p1:FNstrang("\xB9 "):DCB255:ALIGN
 1360 .textload4p2:FNstrang("\xB9 "):DCB255:ALIGN
 1370 FNwarble2
 1380 FNwarble
 1390 ]NEXT
 1400 OSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 1410 END
