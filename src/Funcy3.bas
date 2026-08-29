   10 REM>Funcy3
   20 DEFFNwarble2:[OPTpass
   30 .eventmode9
   40 CMP0,#4:MOVNES15,14
   50 STMFD13!,{0-12,14}
   60 MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}
   70 BL scrswmode9
   80 BL soundrep
   90 BL clsmode9:BL star
  100 LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0
  110 LDMFD13!,{0-12,14}
  120 MOVS15,14
  130 .eventmode13:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:BL scrswmode13:BL clsmode13:BL star13:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
  140 .eventmuser:CMP0,#4:MOVNES15,14:STMFD13!,{0-12,14}:MOV9,15:ORR10,9,#3:TEQP10,#0:MOVNV0,0:STMFD13!,{9,14}:BL soundrep:LDMFD13!,{9,14}:TEQP9,#0:MOVNV0,0:LDMFD13!,{0-12,14}:MOVS15,14
  150 MOVS15,14
  160 .tampel:BL calls1:BL calls2
  170 .scrno:DCD0:.scrllmofflp:STMFD13!,{14}:MOV0,#208:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
  180 .scrllmofflploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno
  190 BPL scrllmofflploop
  200 LDMFD13!,{15}^
  210 .fadeout9:STMFD13!,{14}:MOV0,#208:STR0,scrno:.fadeoutlp9:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL soundrep:LDR0,scrno:SUBS0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
  220 BPL fadeoutlp9:MOV1,#0:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
  230 .fadein:STMFD13!,{14}:MOV0,#0:STR0,scrno:.fadeinlp:MOV0,#19:SWI "OS_Byte":BL scrswmode13:BL clsmode13:BL star13:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno:ADD1,0,0,LSL#1:FNadr(2,"voler",1):STR1,[2]
  240 CMP 0,#208:BNE fadeinlp:MOV1,#255:FNadr(2,"voler",1):STR1,[2]:LDMFD13!,{15}^
  250 .scrllmonlp:STMFD13!,{14}:MOV0,#0:STR0,scrno:MOV0,#0:FNadr(1,"f1",1):STR0,[1]:FNadr(1,"f2",1):STR0,[1]:FNadr(1,"d2",1):STR0,[1]:FNadr(1,"d1",1):STR0,[1]:ADR0,blacnk2:FNadr(1,"s2",1):STR0,[1]:FNadr(1,"s1",1):STR0,[1]
  260 .scrllmonlploop:MOV0,#19:SWI "OS_Byte":BL scrswmode9:BL clsmode9:BL star:BL calls1:BL calls2:BL soundrep:LDR0,scrno:ADD0,0,#1:STR0,scrno
  270 CMP 0,#208:BNE scrllmonlploop
  280 LDMFD13!,{15}^
  290 .blacnk:DCD&71717172:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171:DCD&71717171
  300 DCB&71
  310 DCB255:ALIGN
  320 .blacnk2:DCD&6F6F6F70:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCD&6F6F6F6F:DCB&6F:DCB255:ALIGN
  330 .initializemode13:STMFD13!,{14}:MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
  340 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47+16<<14:MOV1,#47+176<<14:MOV2,#36<<14:MOV3,#36+256<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
  350 MOV0,#40+16<<14:MOV1,#60+176<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
  360 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#320*280*2/4:.loopcls13:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls13
  370 MOV0,#reload:FNadr(1,"scrswmode13",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode13",0):STMDB0!,{1}:FNadr(1,"star13",1):STMDB0!,{1}
  380 LDMFD13!,{15}^
  390 .initialize
  400 STMFD13!,{14}
  410 MOV0,#200:MOV1,#3:SWI "OS_Byte"
  420 MOV0,#229
  430 MOV1,#255
  440 MOV2,#0
  450 SWI "OS_Byte"
  460 ADR0,sysvarnam:ADR1,sysvarbuf:MOV2,#4:MOV3,#0:MOV4,#0:SWI "XOS_ReadVarVal"
  470 LDRB0,[1,#1]:CMP0,#ASC"F":MOVEQ0,#1:MOVNE0,#2
  480 SWI "XSound_Enable":MOV0,#0:FNadr(1,"mymusicctr",2):STR0,[1]:BL soundinit
  490 LDMFD13!,{15}^
  500 .sysvarnam:EQUS"Music":DCB10:ALIGN
  510 .sysvarbuf:DCD0:DCD0
  520 .initializemode9
  530 STMFD13!,{14}
  540 MOV0,#19:SWI "OS_Byte"
  550 SWI 256+22
  560 SWI 256+9
  570 SWI "OS_RemoveCursors"
  580 ADR10,recols:MOV11,#endrecols-recols:.looprecol:LDRB0,[10],#1:SWI "OS_WriteC":SUBS11,11,#1:BNE looprecol
  590 SWI 22:MOVNV0,0:MOV7,#&03400000:MOV0,#47<<14:MOV1,#47+192<<14:MOV2,#24<<14:MOV3,#24+280<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}
  600 MOV0,#40<<14:MOV1,#47+192+14<<14:MOV2,#16<<14:MOV3,#20+288+8<<14:ADD0,0,#&88<<24:ADD1,1,#&94<<24:ADD2,2,#&A8<<24:ADD3,3,#&B4<<24:STMIA7,{0-3}:TEQP15,#0:MOVNV0,0
  610 MOV0,#&10C0:LDMIA0,{0}:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,#0:MOV5,#192*280*2/4*2:.loopcls:STMIA0!,{1-4}:SUBS5,5,#4:BNE loopcls
  620 BL inits1
  630 BL inits2
  640 MOV0,#reload:FNadr(1,"scrswmode9",0):STMDB0!,{1}:FNadr(1,"soundrep",1):STMDB0!,{1}:FNadr(1,"clsmode9",0):STMDB0!,{1}:FNadr(1,"star",2):STMDB0!,{1}:FNadr(1,"calls1",1):STMDB0!,{1}:FNadr(1,"calls2",1):STMDB0!,{1}:FNadr(1,"starneb",1)
  650 STMDB0!,{1}:FNadr(1,"starnebfo",1):STMDB0!,{1}
  660 LDMFD13!,{15}^
  670 .recols:FNcolit(0,0,0,0):FNcolit(7,120,120,120):FNcolit(11,189,189,189):FNcolit(15,255,225,0):FNcolit(12,0,96,96):FNcolit(13,0,160,160):FNcolit(14,0,240,240)
  680 ]FORA%=7TO15:[OPTpass:FNcolit(FNchang(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  690 ALIGN
  700 .endrecols
  710 ]=0
