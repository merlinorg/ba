   10 REM>ColorThinE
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
  220 .arr:DCD11:.gee:DCD11:.bee:DCD11:.exx:DCD0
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
  400 LDR3,alba:SUBS3,3,#1:STRPL3,alba:BPL hoobar:LDR1,tempsotro:ADD1,1,#1:ANDS1,1,#31:MOV3,#0:MOVEQ3,#64:STR1,tempsotro:CMP1,#16:RSBPL1,1,#31:MOVEQ3,#64:LDR4,bla:ORR1,1,1,LSL4:LDR4,bla2:MOV1,1,LSL4:ORR1,1,#15<<26:STR1,[2]:STR3,alba:.hoobar
  410 LDR1,exx:ADR3,arr:MOV4,1,LSR#1:ANDS1,1,#1:BEQ incer:.decer:SUBS4,4,#1:ADDMI4,4,#3:ADD3,3,4,LSL#2:LDR4,[3]:SUBS4,4,#1:STRPL4,[3]:BPL funkybarf:LDR1,exx:ADD1,1,#1:CMP1,#6:MOVPL1,#0:STR1,exx:B funkybarf:.incer
  420 ADD3,3,4,LSL#2:LDR4,[3]:ADD4,4,#1:CMP4,#12:STRMI4,[3]:BMI funkybarf:LDR1,exx:ADD1,1,#1:STR1,exx:.funkybarf:LDR5,arr:LDR4,gee:ORR5,5,4,LSL#4:LDR4,bee:ORR5,5,4,LSL#8:ORR5,5,#15<<26:STR5,[2,#48*3]
  430 LDR 1,first         ; Set timer1 to first setting...
  440 STRB 1,[0,#&50]     ; (Lo byte)
  450 MOV 1,1,LSR#8
  460 STRB 1,[0,#&54]     ; (Hi byte)
  470 STRB 1,[0,#&58]     ; ...and let it ripp!
  480 MOV 1,#1<<6         ; Clear timer1 interupt
  490 STRB 1,[0,#&14]
  500 LDMFD 13!,{0-12}     ; I've had enough of this, lets leave.
  510 B old_handle
  520 .first EQUD 1365
  530 .diADR:DCD diam
  540 .diam:DCD 5416:DCD 27584
  550 DCD140
  560 DCD 32000
  570 .timer1             ; Timer1 interupt code.
  580 MOV 1,#1<<6         ; Alright mate!, the it's being handled!
  590 STRB 1,[0,#&14]
  600 LDR4,diADR:LDMIA4!,{1}:STR4,diADR
  610 STRB 1,[0,#&50]
  620 MOV 1,1,LSR#8
  630 STRB 1,[0,#&54]
  640 LDR 1,widgeter:MOVS 1,1:BEQ brutepl
  650 LDR0,palADR:LDMIA0!,{1-4}
  660 MOV 5,#&3400000     ; VIDC address
  670 STMIA5,{1-4}        ; Store palette data in VIDC
  680 LDMIA0!,{1-4}
  690 STMIA5,{1-4}
  700 LDMIA0!,{1-4}:STMIA5,{1-4}
  710 STR0,palADR
  720 .brutepl:LDMFD 13!,{0-12}     ; OK, that's all for now...
  730 SUBS 15,14,#4       ; Musn't go to old_handle or timer1 disabled.
  740 .palADR:DCD palete
  750 .palete:]FORA%=4TO15:[OPTpass:DCD0:]NEXT:[OPTpass
  760 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+24*(A%-7)):]NEXT:[OPTpass
  770 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,0,0,0)
  780 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  790 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,255,255,0)
  800 ]FORA%=7TO10:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+16*(A%-7)):]NEXT:FORA%=11TO15:[OPTpass:FNcolit12(FNchang12(A%),48+24*(A%-7),0,0):]NEXT:[OPTpass
  810 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,255,255,0)
  820 ]FORA%=7TO15:[OPTpass:FNcolit12(FNchang12(A%),0,0,48+16*(A%-7)):]NEXT:[OPTpass
  830 FNcolit12(7,120,120,120):FNcolit12(11,189,189,189):FNcolit12(15,0,0,0)
  840 .initcolfang               ; Set up new handler etc
  850 SWI "OS_IntOff"
  860 SWI "OS_EnterOS"    ; SVC mode please.
  870 MOV 2,15            ; Remember PSR for returning
  880 MOV 0,#&3200000     ; IOC address
  890 MOV 1,#255          ; Ensure vsync interupt's first.
  900 STRB 1,[0,#&50]
  910 STRB 1,[0,#&54]
  920 LDRB 1,[0,#&18]     ; Remember original IRQ,FIQ masks
  930 STRB 1,IRQA
  940 LDRB 1,[0,#&28]
  950 STRB 1,IRQB
  960 LDRB 1,[0,#&38]
  970 STRB 1,FIQ
  980 ORR 1,2,#12<<24     ; Turn off all interupts
  990 TEQP 1,#0
 1000 MOV 1,#8+32+64      ; All off except T0,T1,vsync
 1010 STRB 1,[0,#&18]
 1020 MOV 1,#2+128+4 ; 4 seems to be Serial...
 1030                              ; ... All off except Sound,Kbrd/mouse
 1040 STRB 1,[0,#&28]
 1050 MOV 1,#0            ; All fast interupts off
 1060 STRB 1,[0,#&38]
 1070 TEQP 2,#3           ; Everything's set so lets go...
 1080 MOVNV 0,0
 1090 MOV 15,14
 1100 .IRQA EQUD 0
 1110 .IRQB EQUD 0
 1120 .FIQ  EQUD 0
 1130 .offcolfang                ; I'm sick of this, turn it off!
 1140 SWI "OS_EnterOS"    ; SVC mode of course
 1150 MOV 2,15
 1160 MOV 0,#&3200000
 1170 ORR 1,2,#12<<24     ; Turn off all interupts
 1180 TEQP 1,#0
 1190 LDR 1,IRQA          ; Reset interupt masks
 1200 STRB 1,[0,#&18]
 1210 LDR 1,IRQB
 1220 STRB 1,[0,#&28]
 1230 LDR 1,FIQ
 1240 STRB 1,[0,#&38]
 1250 TEQP 2,#3           ; Reset entry state
 1260 MOVNV 0,0
 1270 MOV 15,14
 1280 ]=0
 1290 NEXT
 1300 P%=&18:[OPT2:B handler:]
 1310 CALL initcolfang
 1320 END
 1330 DEF FNClaim(size%)
 1340 LOCAL ERROR
 1350 ON ERROR LOCAL PROCerrorend(REPORT$)
 1360 REM Do OS_Module call to find biggest block - If too small, complain
 1370 REM - This may bugger up auto-allocation to RMA
 1380 REM - This may be a good thing: the user must explicitly give us the mem.
 1390 SYS "OS_Module",6,,,size% TO ,,ptr%
 1400 IF ptr%<1 THEN PROCerror("Not enough room in RMA"):=0
 1410 =ptr%
 1420 DEFFNchang12(chang)
 1430 CASE chang OF
 1440 WHEN 7:=4
 1450 WHEN 8:=5
 1460 WHEN 9:=1
 1470 WHEN 10:=6
 1480 WHEN 11:=8
 1490 WHEN 12:=2
 1500 WHEN 13:=9
 1510 WHEN 14:=10
 1520 WHEN 15:=3
 1530 ENDCASE
 1540 =0
 1550 DEFFNcolit12(C,A,B,D):!P%=(C<<26)+((A>>4))+((B>>4)<<4)+((D>>4)<<8):P%+=4:=0
