   10 REM>ControllZL
   20 DIM code 231072
   30 reload=&28000
   40 X=OPENIN("Load1C"):len1comp=EXT#X:CLOSE#0:X=OPENIN("Load1"):len1decomp=EXT#X:CLOSE#0
   50 X=OPENIN("Load2C"):len2comp=EXT#X:CLOSE#0:X=OPENIN("Load2"):len2decomp=EXT#X:CLOSE#0
   60 X=OPENIN("Load3C"):len3comp=EXT#X:CLOSE#0:X=OPENIN("Load3"):len3decomp=EXT#X:CLOSE#0
   70 X=OPENIN("Load4C"):len4comp=EXT#X:CLOSE#0:X=OPENIN("Load4"):len4decomp=EXT#X:CLOSE#0
   80 LIBRARY("$.Library.LongUtils")
   90 LIBRARY("TrackerFN4")
  100 LIBRARY("StarFNA")
  110 LIBRARY("M9ScrollFN")
  120 LIBRARY("STrollScFN")
  130 LIBRARY("5Compress")
  140 LIBRARY"ColorThinG"
  150 LIBRARY"FUNCY12"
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
  380 MOV0,#&10:FNadr(1,"musicevent",1):MOV2,#0:SWI "OS_Claim":MOV0,#14:MOV1,#4:SWI "OS_Byte"
  390 .smartgunloop
  400 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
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
  530 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
  540 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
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
  670 MOV0,#8:FNadr(1,"bla",1):STR0,[1]:MOV0,#0:STR0,[1,#4]
  680 BL scrllmonlp
  690 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload2p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload2p2",1):FNadr(1,"s2",1):STR0,[1]
  700 MOV 14,15:MOV15,#reload
  710 BL scrllmofflp
  720 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
  730 .banon
  740  
  750 .evern
  760 \ code endhere mode9
  770  
  780 FNevonmode9
  790  
  800 \ code inhere mode13
  810  
  820 ADR0,load3:SWI "XOS_CLI":BCS finalizefmode9:\ used to be 13. no longer.
  830 MOV0,#reload:BL expand
  840 FNevoffmode9
  850 BL initializemode13
  860 MOV 14,15:MOV15,#reload
  870  
  880 \ code endhere mode13
  890  
  900 .balon
  910 BL initializemode9
  920 FNevonmode9
  930  
  940 \ code inhere mode9
  950  
  960 .balon
  970 ADR0,load4:SWI "XOS_CLI":BCS finalizefmode9
  980 MOV0,#reload:BL expand
  990 FNevoffmode9
 1000 MOV0,#1:FNadr(1,"widgeter",1):STR0,[1]
 1010 MOV0,#4:FNadr(1,"bla",1):STR0,[1]:STR0,[1,#4]
 1020 BL scrllmonlp
 1030 MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:FNadr(0,"textload4p1",1):FNadr(1,"s1",1):STR0,[1]:FNadr(0,"textload4p2",1):FNadr(1,"s2",1):STR0,[1]
 1040 MOV 14,15:MOV15,#reload
 1050 .adbalon
 1060 MOV0,#1:FNadr(1,"ending",2):STR0,[1]
 1070 BL scrllmofflp
 1080 MOV0,#0:FNadr(1,"widgeter",1):STR0,[1]
 1090 MOV0,#100:STR0,cinter
 1100 .enderlp:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL soundrep:BL clsmode9:BL star:LDR0,cinter:SUBS0,0,#1:STR0,cinter:BNE enderlp
 1110 FNevonmode9:ADR0,load5:SWI "XOS_CLI":BCS finalizefmode9:FNevoffmode9
 1120 BL fadeout9
 1130 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256:SWI "OS_RemoveCursors":SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#102-8<<14:LDR1,worlf:MOV2,#20<<14:MOV3,#20+288<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24
 1140 ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:MOV0,#100<<14:LDR1,worlf:ADD1,1,#2<<14:MOV2,#18<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
 1150 BL soundstop:MOV0,#1:SWI "Sound_Enable"
 1160 MOV0,#reload:MOV1,#256:.looperla:LDMIA0,{3}:MVN3,3:STMIA0!,{3}:SUBS1,1,#1:BNE looperla
 1170 MOV14,15:MOV15,#reload
 1180  
 1190 B smartgunloop
 1200 \B finalize
 1210 .musicevent:CMP0,#4:MOVNES15,14:STMFD13!,{0-1,14}:FNadr(0,"mymusicctr",1):LDMIA0,{1}:ADD1,1,#1:STMIA0,{1}:LDMFD13!,{0-1,15}^
 1220 .worlf:DCD 102+384-8<<14
 1230 .cinter:DCD0
 1240 .load1:EQUS "LOAD Melanie "+STR$~(reload):DCB13:ALIGN
 1250 .load2:EQUS "LOAD Tracy "+STR$~(reload):DCB13:ALIGN
 1260 .load3:EQUS "LOAD Sonia "+STR$~(reload):DCB13:ALIGN
 1270 .load4:EQUS "LOAD Arabella "+STR$~(reload):DCB13:ALIGN
 1280 .load5:EQUS "LOAD Vegetable "+STR$~reload:DCB13:ALIGN
 1290 .textload2p1:FNstrang("\xB3THIS PART OF BANANALAND WAS CONVERTED FROM A SIMILAR GREAT DEMO ON THE AMIGA; 'NEUTRON DANCER'. NATURALLY HOWEVER, THE ARC VERSION IS VASTLY SUPERIOR; IT WAS WROT BY SICK. ")
 1300 FNstrang("\xB2WELCOME TO THE WORLD OF SPUON DANCER. dFD"):DCB255:ALIGN
 1310 .textload2p2:FNstrang("\xB9ENOUGH OF THAT. \xB2NOW FOR ANOTHER BIT OF BANANALAND. \xB3YOU ARE PRESENTLY WATCHING THE INCREDIBLE SPUON DANCER; PRETTY GOOD, SEEING AS THIS WHOLE DEMO WAS WROT ONLY IN 5 DAYS. WELL ANYWAY, I'LL LEAVE YOU NOW ")
 1320 FNstrang("WITH SPUON DANCER )C(1948 SICK. dFD "):DCB255:ALIGN
 1330 .textload4p1:FNstrang("\xB9 "):DCB255:ALIGN
 1340 .textload4p2:FNstrang("\xB9 "):DCB255:ALIGN
 1350 FNwarble2
 1360 FNwarble
 1370 FNsoundtrack("Piano")
 1380 .enditall
 1390 ]NEXT
 1400 OSCLI("SAVE FinalCode "+STR$~code+" "+STR$~enditall+" "+STR$~code)
 1410 END
