   10 REM >ColorThinD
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
  210 .tempsotro2:DCD0
  220 .yar:DCD0
  230 .alba:DCD0
  240 .alba2:DCD0
  250 .old_handle         ; Branch to old handler
  260 B &038006B8
  270 .handler            ; The new interupt handler.
  280 STMFD 13!,{0-5}
  290 MOV 0,#&3200000     ; IOC address
  300 LDRB 1,[0,#&14]     ; Check who has interupted the big guy!
  310 TST 1,#1<<3         ; Is it vsync?
  320 BNE vsync           ; Yes? branch to vsync code then.
  330 TST 1,#1<<6         ; Is it timer1?
  340 BNE timer1          ; If so branch to timer1 code.
  350 .outofhand
  360 LDMFD 13!,{0-5}     ; It's none of them? - Piss off then!
  370 B old_handle
  380 .TST EQUD 0
  390 .vsync              ; Code executed on vsync
  400 ADR1,diam:STR1,diADR
  410 ADR1,palete:STR1,palADR:ADD2,1,#44+48
  420 LDR3,alba:SUBS3,3,#1:STRPL3,alba:BPL hoobar:LDR1,tempsotro:ADD1,1,#1:ANDS1,1,#31:MOV3,#0:MOVEQ3,#64:STR1,tempsotro:CMP1,#16:RSBPL1,1,#31:MOVEQ3,#64:LDR4,bla:ORR1,1,1,LSL4:LDR4,bla2:MOV1,1,LSL4:ORR1,1,#15<<26:STR1,[2]:STR3,alba:.hoobar
  430 LDR4,yar
  440 LDR3,alba2:SUBS3,3,#1:STRPL3,alba2:BPL hoobar2:LDR1,tempsotro2:ADD1,1,#1:ANDS1,1,#31:MOV3,#0:MOVEQ3,#72:ADDEQ4,4,#4:CMP4,#12:MOVPL4,#0:STR1,tempsotro2:CMP1,#16:RSBPL1,1,#31:MOVEQ3,#72:MOV1,1,LSL4:ORR1,1,#15<<26:STR1,[2,#48*3]
  450 STR3,alba2:.hoobar2
  460 STR4,yar
  470 LDR 1,first         ; Set timer1 to first setting...
  480 STRB 1,[0,#&50]     ; (Lo byte)
  490 MOV 1,1,LSR#8
  500 STRB 1,[0,#&54]     ; (Hi byte)
  510 STRB 1,[0,#&58]     ; ...and let it ripp!
  520 MOV 1,#1<<6         ; Clear timer1 interupt
  530 STRB 1,[0,#&14]
  540 LDMFD 13!,{0-5}     ; I've had enough of this, lets leave.
  550 B old_handle
  560 .first EQUD 1365
  570 .diADR:DCD diam
  580 .diam:DCD 5416:DCD 27584
  590 DCD200
  600 DCD 32000
  610 .timer1             ; Timer1 interupt code.
  620 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
  630 STRB 1,[0,#&14]
  640 LDR4,diADR:LDMIA4!,{1}:STR4,diADR
  650 STRB 1,[0,#&50]
  660 MOV 1,1,LSR#8
  670 STRB 1,[0,#&54]
  680 LDR 1,widgeter:MOVS 1,1:BEQ brutepl
  690 LDR0,palADR:LDMIA0!,{1-4}
  700 MOV 5,#&3400000     ; VIDC address
  710 STMIA5,{1-4}        ; Store palette data in VIDC
  720 LDMIA0!,{1-4}
  730 STMIA5,{1-4}
  740 LDMIA0!,{1-4}:STMIA5,{1-4}
  750 STR0,palADR
  760 .brutepl:LDMFD 13!,{0-5}     ; OK, that's all for now...
  770 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
  780 .palADR:DCD palete
  790 .palete:]FORA%=4TO15:[OPTpass:DCD0:]NEXT:[OPTpass
  800 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+24*(A%-7)):]NEXT:[OPTpass
  810 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,0,0,0)
  820 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  830 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,255,255,0)
  840 ]FORA%=7TO10:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+16*(A%-7)):]NEXT:FORA%=11TO15:[OPTpass:FNcolit12(FNchang12(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  850 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,255,255,0)
  860 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+16*(A%-7)):]NEXT:[OPTpass
  870 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,0,0,0)
  880 .initcolfang               ; Set up new handler etc
  890 SWI "OS_IntOff"
  900 SWI "OS_EnterOS"    ; SVC mode please.
  910 MOV 2,15            ; Remember PSR for returning
  920 MOV 0,#&3200000     ; IOC address
  930 MOV 1,#255          ; Ensure vsync interupt's first.
  940 STRB 1,[0,#&50]
  950 STRB 1,[0,#&54]
  960 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
  970 STRB 1,IRQA
  980 LDRB 1,[0,#&28]
  990 STRB 1,IRQB
 1000 LDRB 1,[0,#&38]
 1010 STRB 1,FIQ
 1020 ORR 1,2,#12<<24     ; Turn off all interupts
 1030 TEQP 1,#0
 1040 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 1050 STRB 1,[0,#&18]
 1060 MOV 1,#2+128+4 ; 4 seems to be Serial...
 1070                              ; ... All off except Sound,Kbrd/mouse
 1080 STRB 1,[0,#&28]
 1090 MOV 1,#0            ; All fast interupts off
 1100 STRB 1,[0,#&38]
 1110 TEQP 2,#3           ; Everything's set so lets go...
 1120 MOVNV 0,0
 1130 MOV 15,14
 1140 .IRQA EQUD 0
 1150 .IRQB EQUD 0
 1160 .FIQ  EQUD 0
 1170 .offcolfang                ; I'm sick of this, turn it off!
 1180 SWI "OS_EnterOS"    ; SVC mode of course
 1190 MOV 2,15
 1200 MOV 0,#&3200000
 1210 ORR 1,2,#12<<24     ; Turn off all interupts
 1220 TEQP 1,#0
 1230 LDR 1,IRQA          ; Reset interupt masks
 1240 STRB 1,[0,#&18]
 1250 LDR 1,IRQB
 1260 STRB 1,[0,#&28]
 1270 LDR 1,FIQ
 1280 STRB 1,[0,#&38]
 1290 TEQP 2,#3           ; Reset entry state
 1300 MOVNV 0,0
 1310 MOV 15,14
 1320 ]=0
 1330 NEXT
 1340 P%=&18:[OPT2:B handler:]
 1350 CALL initcolfang
 1360 END
 1370 DEF FNClaim(size%)
 1380 LOCAL ERROR
 1390 ON ERROR LOCAL PROCerrorend(REPORT$)
 1400 REM Do OS_Module call to find biggest block - If too small, complain
 1410 REM - This may bugger up auto-allocation to RMA
 1420 REM - This may be a good thing: the user must explicitly give us the mem.
 1430 SYS "OS_Module",6,,,size% TO ,,ptr%
 1440 IF ptr%<1 THEN PROCerror("Not enough room in RMA"):=0
 1450 =ptr%
 1460 DEFFNchang12(chang)
 1470 CASE chang OF
 1480 WHEN 7:=4
 1490 WHEN 8:=5
 1500 WHEN 9:=1
 1510 WHEN 10:=6
 1520 WHEN 11:=8
 1530 WHEN 12:=2
 1540 WHEN 13:=9
 1550 WHEN 14:=10
 1560 WHEN 15:=3
 1570 ENDCASE
 1580 =0
 1590 DEFFNcolit12(C,A,B,D):!P%=(C<<26)+((A>>4))+((B>>4)<<4)+((D>>4)<<8):P%+=4:=0
