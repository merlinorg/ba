   10 REM>ColorThinG
   20 REM
   30 REM                    Split palette by Ara Nad
   40 REM                           02/08/89
   50 REM
   60 REM                (And very good it is too...
   70 REM     Now modified by Edouard Poor - Edouard@NacJack.gen.nz
   80 REM            to work harmoniously on the Desktop
   90 REM          just dont RMClear/Tidy after its going
  100 REM     And no, you cant turn it off (Why would you want to?))
  110 REM                           13/11/90
  120 REM
  130 C% = FNClaim(512)
  140 FOR pass=0 TO 2 STEP 2
  150 P%=C%
  160 DEFFNcolorfang
  170 [OPT pass
  180 .bla:DCD4:.bla2:DCD0
  190 .widgeter:DCD0
  200 .tempsotro:DCD0
  210 .alba:DCD0
  220 .arr:DCD30:.gee:DCD0:.bee:DCD0:.exx:DCD0
  230 .old_handle         ; Branch to old handler
  240 B &038006B8
  250 .handler            ; The new interupt handler.
  260 STMFD 13!,{0-12}
  270 MOV 0,#&3200000     ; IOC address
  280 LDRB 1,[0,#&14]     ; Check who has interupted the big guy!
  290 TST 1,#1<<3         ; Is it vsync?
  300 BNE vsync           ; Yes? branch to vsync code then.
  310 TST 1,#1<<6         ; Is it timer1?
  320 BNE timer1          ; If so branch to timer1 code.
  330 .outofhand
  340 LDMFD 13!,{0-12}     ; It's none of them? - Piss off then!
  350 B old_handle
  360 .TST EQUD 0
  370 .vsync              ; Code executed on vsync
  380 ADR1,diam:STR1,diADR
  390 ADR1,palete:STR1,palADR:ADD2,1,#44+48
  400 LDR3,alba:SUBS3,3,#1:STRPL3,alba:BPL hoobar:LDR1,tempsotro:ADD1,1,#1:ANDS1,1,#31:MOV3,#0:MOVEQ3,#64:STR1,tempsotro
  410 CMP1,#16:RSBPL1,1,#31:MOVEQ3,#64:LDR4,bla:ORR1,1,1,LSL4:LDR4,bla2:MOV1,1,LSL4:ORR1,1,#15<<26:STR1,[2]:STR3,alba:.hoobar
  420 LDR1,exx:ADR3,arr:SUBS4,1,#1:ADDMI4,4,#3:LDR5,[3,1,LSL#2]:LDR6,[3,4,LSL#2]:SUBS5,5,#1:ADD6,6,#1:STRPL5,[3,1,LSL#2]:STRPL6,[3,4,LSL#2]:ADDMI1,1,#1:CMP1,#3:MOVPL1,#0:STR1,exx
  430 LDR5,arr:LDR4,gee:MOV5,5,LSR#1:MOV4,4,LSR#1:ORR5,5,4,LSL#4:LDR4,bee:MOV4,4,LSR#1:ORR5,5,4,LSL#8:ORR5,5,#15<<26:STR5,[2,#48*3]
  440 LDR 1,first         ; Set timer1 to first setting...
  450 STRB 1,[0,#&50]     ; (Lo byte)
  460 MOV 1,1,LSR#8
  470 STRB 1,[0,#&54]     ; (Hi byte)
  480 STRB 1,[0,#&58]     ; ...and let it ripp!
  490 MOV 1,#1<<6         ; Clear timer1 interupt
  500 STRB 1,[0,#&14]
  510 LDMFD 13!,{0-12}     ; I've had enough of this, lets leave.
  520 B old_handle
  530 .first EQUD 1365
  540 .diADR:DCD diam
  550 .diam:DCD 5416:DCD 27584
  560 DCD140
  570 DCD 32000
  580 .timer1             ; Timer1 interupt code.
  590 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
  600 STRB 1,[0,#&14]
  610 LDR4,diADR:LDMIA4!,{1}:STR4,diADR
  620 STRB 1,[0,#&50]
  630 MOV 1,1,LSR#8
  640 STRB 1,[0,#&54]
  650 LDR 1,widgeter:MOVS 1,1:BEQ brutepl
  660 LDR0,palADR:LDMIA0!,{1-4}
  670 MOV 5,#&3400000     ; VIDC address
  680 STMIA5,{1-4}        ; Store palette data in VIDC
  690 LDMIA0!,{1-4}
  700 STMIA5,{1-4}
  710 LDMIA0!,{1-4}:STMIA5,{1-4}
  720 STR0,palADR
  730 .brutepl:LDMFD 13!,{0-12}     ; OK, that's all for now...
  740 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
  750 .palADR:DCD palete
  760 .palete:]FORA%=4TO15:[OPTpass:DCD0:]NEXT:[OPTpass
  770 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+24*(A%-7)):]NEXT:[OPTpass
  780 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,0,0,0)
  790 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  800 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,255,255,0)
  810 ]FORA%=7TO10:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+16*(A%-7)):]NEXT:FORA%=11TO15:[OPTpass:FNcolit12(FNchang12(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  820 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,255,255,0)
  830 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+16*(A%-7)):]NEXT:[OPTpass
  840 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,0,0,0)
  850 ]FORA%=4TO15:[OPTpass:DCD0:]NEXT:[OPTpass
  860 .initcolfang               ; Set up new handler etc
  870 SWI "OS_IntOff"
  880 SWI "OS_EnterOS"    ; SVC mode please.
  890 MOV 2,15            ; Remember PSR for returning
  900 MOV 0,#&3200000     ; IOC address
  910 MOV 1,#255          ; Ensure vsync interupt's first.
  920 STRB 1,[0,#&50]
  930 STRB 1,[0,#&54]
  940 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
  950 STRB 1,IRQA
  960 ]FORA%=4TO15:[OPTpass:DCD0:]NEXT:[OPTpass
  970 LDRB 1,[0,#&28]
  980 STRB 1,IRQB
  990 LDRB 1,[0,#&38]
 1000 STRB 1,FIQ
 1010 ORR 1,2,#12<<24     ; Turn off all interupts
 1020 TEQP 1,#0
 1030 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 1040 STRB 1,[0,#&18]
 1050 MOV 1,#2+128+4 ; 4 seems to be Serial...
 1060                              ; ... All off except Sound,Kbrd/mouse
 1070 STRB 1,[0,#&28]
 1080 MOV 1,#0            ; All fast interupts off
 1090 STRB 1,[0,#&38]
 1100 TEQP 2,#3           ; Everything's set so lets go...
 1110 MOVNV 0,0
 1120 MOV 15,14
 1130 .IRQA EQUD 0
 1140 .IRQB EQUD 0
 1150 .FIQ  EQUD 0
 1160 .offcolfang                ; I'm sick of this, turn it off!
 1170 SWI "OS_EnterOS"    ; SVC mode of course
 1180 MOV 2,15
 1190 MOV 0,#&3200000
 1200 ORR 1,2,#12<<24     ; Turn off all interupts
 1210 TEQP 1,#0
 1220 LDR 1,IRQA          ; Reset interupt masks
 1230 STRB 1,[0,#&18]
 1240 LDR 1,IRQB
 1250 STRB 1,[0,#&28]
 1260 LDR 1,FIQ
 1270 STRB 1,[0,#&38]
 1280 TEQP 2,#3           ; Reset entry state
 1290 MOVNV 0,0
 1300 MOV 15,14
 1310 ]=0
 1320 NEXT
 1330 P%=&18:[OPT2:B handler:]
 1340 CALL initcolfang
 1350 END
 1360 DEF FNClaim(size%)
 1370 LOCAL ERROR
 1380 ON ERROR LOCAL PROCerrorend(REPORT$)
 1390 REM Do OS_Module call to find biggest block - If too small, complain
 1400 REM - This may bugger up auto-allocation to RMA
 1410 REM - This may be a good thing: the user must explicitly give us the mem.
 1420 SYS "OS_Module",6,,,size% TO ,,ptr%
 1430 IF ptr%<1 THEN PROCerror("Not enough room in RMA"):=0
 1440 =ptr%
 1450 DEFFNchang12(chang)
 1460 CASE chang OF
 1470 WHEN 7:=4
 1480 WHEN 8:=5
 1490 WHEN 9:=1
 1500 WHEN 10:=6
 1510 WHEN 11:=8
 1520 WHEN 12:=2
 1530 WHEN 13:=9
 1540 WHEN 14:=10
 1550 WHEN 15:=3
 1560 ENDCASE
 1570 =0
 1580 DEFFNcolit12(C,A,B,D):!P%=(C<<26)+((A>>4))+((B>>4)<<4)+((D>>4)<<8):P%+=4:=0
