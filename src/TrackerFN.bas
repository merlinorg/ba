   10 REM>TrackerFN
   20 REM CALL soundinit THEN soundrep
   30 :
   40 DEFFNsoundtrack(File$)
   50 Sample_Rate=34
   60 Sound_Buffer=210
   70 Pass%=pass
   80 [OPTPass%
   90 .soundstop:STMFD R13!,{R0-R12,R14}:LDR0,playing:CMP0,#0:LDMEQFD R13!,{R0-R12,PC}
  100 MOV0,#0:STR0,playing:BL Trk_End:LDMFD R13!,{R0-R12,PC}
  110 .wopsa:DCD0
  111 .voler:DCD&FF:\***********
  120 .soundinit
  130 STMFD R13!,{R0-R12,R14}
  140 ;BL    ClearIt
  150 ADR12,wopsa
  160 FNadr(2,"musichere",1)
  170 STR   R2,[R12]
  180 STR   R2,Trk_Base
  190 BL    Trk_Init          ; Install sound
  200 MOV   R0,#1
  210 STR   R0,playing
  220 LDMFD R13!,{R0-R12,PC}
  230 
  240 .playing
  250 EQUD  0                 ; <>0 if tune in progress
  260 
  270 ;------------------------------------------------------------------------
  280 
  290 .Trk_Out
  300 BL    Trk_End
  310 LDMFD R13!,{R0-R12,PC}
  320 
  330 
  340 .Trk_Out
  350 BL    Trk_End
  360 LDMFD R13!,{R0-R12,PC}
  370 
  380 ; *--------------------------------------------*
  390 ; *    Init Tracker-Pointers & Sound-System    *
  400 ; *--------------------------------------------*
  410 
  420 .Trk_Init
  430 STMFD R13!,{R14}
  440 ADR   R12,Trk_Infos       ; R12 => Tracker Pointers & Counters
  450 MOV   R1,#0
  460 STR   R1,[R12],#4         ; Set position in Sequence to zero
  470 
  480 LDR   R0,Trk_Base         ; R0 => Music Base Address
  490 LDR   R9,[R0,#4]          ; R9 = File Length (-8)
  500 ADD   R0,R0,#8            ; R0 => First Chunk Address
  510 ADD   R9,R0,R9            ; R9 => End of file
  520 MOV   R10,R0
  530 
  540 LDR   R4,MLEN_Chunk
  550 BL    Search_TFF
  560 LDR   R1,[R0]             ; R1 = Music Length (=Sequence length)
  570 STR   R1,[R12],#4
  580 MOV   R1,#0
  590 STR   R1,[R12],#4         ; Pattern line counter to zero
  600 
  610 MOV   R0,R10
  620 LDR   R4,PLEN_Chunk
  630 BL    Search_TFF
  640 STR   R0,[R12],#4         ; Save Pattern Table Base Address
  650 
  660 MOV   R0,R10
  670 LDR   R4,SEQU_Chunk
  680 BL    Search_TFF
  690 STR   R0,[R12],#4         ; Save Sequence Base Address
  700 
  710 MOV   R0,R10
  720 LDR   R4,PNUM_Chunk
  730 BL    Search_TFF
  740 LDR   R6,[R0]             ; R6 = Patterns number in music
  750 
  760 BL    Get_Patterns_Table  ; R11 => on Patterns Table
  770 STR   R11,[R12],#4
  780 LDR   R4,PATT_Chunk
  790 MOV   R0,R10
  800 .Search_Patterns
  810 BL    Search_TFF
  820 STR   R0,[R11],#4         ; Save Pattern Address in Patterns Table
  830 ADD   R0,R0,R3            ; Add pattern length to chunk (=next pattern)
  840 SUBS  R6,R6,#1
  850 BGT   Search_Patterns
  860 
  870 ADR   R1,Trk_Samples
  880 LDR   R4,SAMP_Chunk
  890 MOV   R7,#36              ; 36 Samples Chunk in one music piece
  900 .Init_Trk_Samples
  910 BL    Search_TFF
  920 SUB   R5,R0,#8
  930 STR   R5,[R1],#4
  940 ADD   R0,R0,R3
  950 SUBS  R7,R7,#1
  960 BGT   Init_Trk_Samples
  970 
  980 MOV   R0,R10
  990 LDR   R4,MVOX_Chunk
 1000 BL    Search_TFF
 1010 LDR   R12,[R0]            ; R12 = Voices Number
 1020 STR   R12,Trk_Voices
 1030 
 1040 MOV   R0,R10
 1050 LDR   R4,STER_Chunk
 1060 BL    Search_TFF
 1070 MOV   R11,R0              ; R11 ===> Stereo Positions List
 1080 BL    Init_Sound_System   ; Jump To Sound System Initialisation
 1090 LDMFD R13!,{PC}
 1100 
 1110 .TINF_Chunk:EQUS "TINF"
 1120 .MVOX_Chunk:EQUS "MVOX"
 1130 .STER_Chunk:EQUS "STER"
 1140 .MLEN_Chunk:EQUS "MLEN"
 1150 .PLEN_Chunk:EQUS "PLEN"
 1160 .SEQU_Chunk:EQUS "SEQU"
 1170 .PNUM_Chunk:EQUS "PNUM"
 1180 .PATT_Chunk:EQUS "PATT"
 1190 .SAMP_Chunk:EQUS "SAMP"
 1200 
 1210 ; *-----------------------------------------------------*
 1220 ; *             SOUND BUFFER FILL ROUTINES              *
 1230 ; *-----------------------------------------------------*
 1240 ; *  R9 ===> Tracker Infos Block (32 Byte per channel)  *
 1250 ; *     [00-03] ( R0 ) Phase Accumulator                *
 1260 ; *     [04-07] ( R1 ) Phase Increment (Cf. Frequency)  *
 1270 ; *     [08-11] ( R2 ) Repeat Offset                    *
 1280 ; *     [12-15] ( R3 ) Sample Length (or Repeat Length) *
 1290 ; *     [16-19] ( R4 ) Sample Address                   *
 1300 ; *     [20-23] ( R5 ) Sample Volume (255-Volume)       *
 1310 ; *     [24-27] ( R6 ) Fill Status (0=Zeros 1=Samples)  *
 1320 ; *     [.....] (....) Others infos for effects         *
 1330 ; *-----------------------------------------------------*
 1340 ; *  R10 = DMA Buffer limits (+1)                       *
 1350 ; *  R11 = DMA Buffer Interleave Increment (1-8)        *
 1360 ; *  R12 = DMA Buffer base pointer (+R11)               *
 1370 ; *-----------------------------------------------------*
 1380 
 1390 .Fill_Sound_Buffer
 1400 ADR   R9,Voices_Infos_Block
 1410 ADD   R9,R9,R7,LSL#5
 1420 LDMIA R9,{R0-R6}
 1430 
 1440 CMP   R6,#0
 1450 BEQ   Clear_Fill
 1460 .Fill_Loop
 1470 ]
 1480 FOR Plop%=1 TO 8
 1490 [OPT Pass%
 1500 LDRB  R8,[R4,R0,LSR#16]
 1510 SUBS  R8,R8,R5
 1520 MOVMI R8,#0
 1530 STRB  R8,[R12],R11
 1540 ADD   R0,R0,R1
 1550 ]
 1560 NEXT
 1570 [OPT Pass%
 1580 CMP   R3,R0,LSR#16          ; End of sample ?
 1590 BGE   Check_Buffer_End
 1600 MOVS  R0,R2,LSL#16          ; Yes => R0=Repeat Offset
 1610 BEQ   Clear_Fill            ; If no repeat then fill buffer with zeros
 1620 .Check_Buffer_End
 1630 CMP   R12,R10
 1640 BLT   Fill_Loop
 1650 STMIA R9,{R0-R1}
 1660 MOV   R0,#%00001000
 1670 LDMFD R13!,{PC}
 1680 
 1690 .Clear_Fill
 1700 MOV   R5,#0
 1710 STR   R5,[R9,#24]
 1720 .Clear_Fill_Loop
 1730 STRB  R5,[R12],R11
 1740 CMP   R12,R10
 1750 BLT   Clear_Fill_Loop
 1760 MOV   R0,#%00001000
 1770 LDMFD R13!,{PC}
 1780 
 1790 .Voices_Infos_Block
 1800 ]
 1810 FOR BufBlk%=1 TO 64
 1820 [OPT Pass%
 1830 EQUD 0
 1840 ]
 1850 NEXT
 1860 [OPT Pass%
 1870 
 1880 .Trk_Base
 1890 EQUD  0                  ; Music Base Address
 1900 .Trk_Infos
 1910 EQUD  0                  ; Position Counter (In Sequence)
 1920 EQUD  0                  ; Music Length
 1930 EQUD  0                  ; Position Counter (In Pattern)
 1940 EQUD  0                  ; => on Patterns Length Table
 1950 EQUD  0                  ; => on Sequence Base Address
 1960 EQUD  0                  ; => on Patterns Table (up to 64 patterns)
 1970 .Trk_Voices
 1980 EQUD  0                  ; Voices Number
 1990 .Trk_Counter
 2000 EQUD 5
 2010 .Trk_Speed
 2020 EQUD 6
 2030 .Trk_Samples
 2040 ]
 2050 P%+=36*4
 2060 [OPT Pass%
 2070 .Trk_Periods
 2080 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2090 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2100 .Trk_Pattern_Line
 2110 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2120 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2130 
 2140 .Get_Infos_Block
 2150 ADR  R7,Voices_Infos_Block
 2160 MOV  PC,R14
 2170 
 2180 ; *-----------------------------------------*
 2190 ; *                                         *
 2200 ; *  Sous-Programme a appeler a chaque VBL  *
 2210 ; *                                         *
 2220 ; *-----------------------------------------*
 2230 .wo:DCD0
 2240 
 2250 .soundrep
 2260 STMFD R13!,{R0-R12,R14}
 2270 ADR12,wo
 2280 LDR   R0,Trk_Counter
 2290 LDR   R1,Trk_Speed
 2300 ADD   R0,R0,#1
 2310 CMP   R0,R1
 2320 MOVGE R0,#0
 2330 STR   R0,Trk_Counter
 2340 BEQ   Trk_Player
 2350 BNE   Trk_Effects
 2360 
 2370 ; *--------------------------------------------*
 2380 ; *  Routine principale de lecture partition   *
 2390 ; *--------------------------------------------*
 2400 
 2410 .Trk_Player
 2420 ADR   R0,Trk_Infos
 2430 LDMIA R0,{R1-R6,R11}
 2440 LDRB  R7,[R5,R1]             ; R7 = Pattern number
 2450 LDR   R12,[R6,R7,LSL#2]      ; R12 => Current pattern
 2460 MOV   R10,R11,LSL#2          ; R10=R11*4 = Pattern Line Length
 2470 MLA   R12,R3,R10,R12         ; R12 => Current pattern line
 2480 LDRB  R7,[R4,R7]             ; R7 = Pattern Length (01-64)
 2490 ADD   R3,R3,#1
 2500 CMP   R3,R7                  ; End of Pattern ?
 2510 BLT   Write_Position
 2520 MOV   R3,#0
 2530 ADD   R1,R1,#1               ; Next position in Sequence Table
 2540 CMP   R1,R2                  ; Last Position in Sequence Table ?
 2550 MOVGE R1,#0                  ; If Yes, Clear Counter.
 2560 .Write_Position
 2570 STMIA R0,{R1-R3}             ; Save new position
 2580 
 2590 ADR   R2,Trk_Pattern_Line
 2600 LDMIA R12,{R7-R10}
 2610 STMIA R2,{R7-R10}
 2620 ADR   R7,Voices_Infos_Block
 2630 LDR   R11,Trk_Voices
 2640 BL    Get_Frequence_Table   ; Return R8 => 'Frequence' Table
 2650 MOV   R9,#0
 2660 .Trk_VoiceLoop
 2670 LDR   R5,[R12],#4           ; R5=Note+Instrument
 2680 AND   R2,R5,#&FF0000
 2690 MOV   R2,R2,LSR#16          ; R2=Sample number (01-36)=(0-Z)
 2700 SUBS  R2,R2,#1
 2710 BLT   NextOne
 2720 BL    Get_New_Sample        ; Normal case = N-O S000...
 2730 MOVS  R4,R5,LSR#24          ; R4=Note number  (01-36)
 2740 BLGT  Get_New_Note          ; ... Get Sample & Note
 2750 .NextOne
 2760 BL    Trk_Effects2
 2770 ADD   R7,R7,#32
 2780 ADD   R9,R9,#1
 2790 CMP   R9,R11
 2800 BLT   Trk_VoiceLoop
 2810 
 2820 .EndOfPlay
 2830 LDMFD R13!,{R0-R12,PC}
 2840 
 2850 .Get_New_Note
 2860 STMFD R13!,{R12,R14}
 2870 BL    Get_Periods_Adr
 2880 SUB   R3,R4,#1
 2890 LDR   R3,[R12,R3,LSL#2]
 2900 STR   R3,[R7,#28]            ; Save period for portamento...
 2910 ADR   R1,Trk_Periods
 2920 STR   R3,[R1,R9,LSL#2]       ; ...and for arpeggio
 2930 LDR   R3,[R8,R3,LSL#2]       ; Get phase increment
 2940 STR   R3,[R7,#4]             ; & Save it in voices infos block
 2950 MOV   R1,#0
 2960 STR   R1,[R7,#0]             ; Clear phase accumulator
 2970 LDMFD R13!,{R12,PC}^
 2980 
 2990 .Get_New_Sample
 3000 STMFD R13!,{R4,R12,R14}
 3010 ADR   R3,Trk_Samples
 3020 LDR   R3,[R3,R2,LSL#2]       ; R3 ===> Sample actuel
 3030 ADD   R4,R3,#60              ; R4 ===> Debut echantillons
 3040 STR   R4,[R7,#16]
 3050 MOV   R1,#1
 3060 STR   R1,[R7,#24]            ; R2 = Flag Sample On
 3070 
 3080 ; Set Volume
 3090 
 3100 LDR   R1,[R3,#16+28]         ; R1 = Volume instrument
 3110 SUBS  R4,R1,#68
 3120 MOVLT R4,#0
 3130 MOV   R4,R4,LSR#2
 3131 STR1,voler:\LDR4,voler:\AND1,1,4:\************
 3140 RSB   R1,R1,#255
 3150 STR   R1,[R7,#20]
 3160 
 3170 ; Set Volume Command
 3180 
 3190 AND   R4,R5,#&FF00
 3200 CMP   R4,#&1F00
 3210 ANDEQ R1,R5,#&FF
 3220 RSBEQ R1,R1,#&FF
 3230 STREQ R1,[R7,#20]
 3240 
 3250 ; Get & Save samples infos
 3260 
 3270 LDR   R1,[R3,#40+28]            ; R1 = Repeat Offset
 3280 LDR   R4,[R3,#52+28]            ; R4 = Repeat Length
 3290 CMP   R4,#2
 3300 ADDNE R4,R4,R1
 3310 LDREQ R4,[R3,#28+28]            ; R4 = Sample Length
 3320 STR   R4,[R7,#12]
 3330 ADDNE R1,R1,#1
 3340 STR   R1,[R7,#8]                ; Sauve Repeat Offset
 3350 LDMFD R13!,{R4,R12,PC}^
 3360 
 3370 ; *----------------------------*
 3380 ; *      Effects Checking #1   *
 3390 ; *----------------------------*
 3400 ; *  'E'  = Set Stereo         *
 3410 ; *  'J'  = Position Jump      *
 3420 ; *  'V'  = Set Volume         *
 3430 ; *  'B'  = Pattern Break      *
 3440 ; *  'S'  = Set Speed          *
 3450 ; *----------------------------*
 3460 
 3470 .Trk_Effects2
 3480 AND   R4,R5,#&FF00
 3490 
 3500 ; Set Volume ('V')
 3510 
 3520 CMP   R4,#&1F00
 3530 BNE   No_Set_Volume
 3540 AND   R1,R5,#&FF
 3550 RSB   R1,R1,#&FF
 3560 STR   R1,[R7,#20]
 3570 MOV   PC,R14
 3580 .No_Set_Volume
 3590 
 3600 ; Set Speed  ('S')
 3610 
 3620 CMP   R4,#&1C00
 3630 BNE   No_Set_Speed
 3640 ANDS  R1,R5,#&0F
 3650 STRNE R1,Trk_Speed
 3660 MOV   PC,R14
 3670 .No_Set_Speed
 3680 
 3690 ; Pattern Break  ('B')
 3700 
 3710 CMP   R4,#&D00
 3720 BNE   No_Pattern_Break
 3730 ADR   R0,Trk_Infos
 3740 LDMIA R0,{R1-R3}
 3750 ADD   R1,R1,#1                      ; Position = Position + 1
 3760 CMP   R1,R2
 3770 MOVEQ R1,#0
 3780 MOV   R3,#0                         ; Au debut de la prochaine pattern
 3790 STMIA R0,{R1-R3}
 3800 MOV   PC,R14
 3810 .No_Pattern_Break
 3820 
 3830 ; Position Jump ('J')
 3840 
 3850 CMP   R4,#&1300
 3860 BNE   No_Position_Jump
 3870 AND   R1,R5,#&FF
 3880 SUBS  R1,R1,#1
 3890 MOVLT R1,#0
 3900 STR   R1,Trk_Infos
 3910 MOV   PC,R14
 3920 .No_Position_Jump
 3930 
 3940 CMP   R4,#&1300
 3950 BNE   No_Position_Jump
 3960 ADR   R0,Trk_Infos
 3970 AND   R1,R5,#&7F
 3980 STR   R1,[R0]
 3990 MOV   R1,#0
 4000 STR   R1,[R0,#8]
 4010 MOV   PC,R14
 4020 .No_Position_Jump
 4030 
 4040 CMP   R4,#&1500
 4050 BNE   No_Line_Jump
 4060 AND   R1,R5,#&F
 4070 MOV   R2,R5,LSR#4
 4080 ANDS  R2,R2,#&F
 4090 MOVGT R3,#10
 4100 MLAGT R1,R2,R3,R1
 4110 CMP   R1,#63
 4120 ADRLE R0,Trk_Infos
 4130 STRLE R1,[R0,#8]
 4140 MOV   PC,R14
 4150 .No_Line_Jump
 4160 
 4170 CMP   R4,#&E00
 4180 BNE   No_Set_Stereo
 4190 ADR   R10,Stereo_Table
 4200 ANDS  R2,R5,#&0F          ; R2 = Stereo position (1-7)
 4210 MOVEQ PC,R14
 4220 CMP   R2,#7
 4230 MOVGT PC,R14
 4240 SUB   R2,R2,#1
 4250 LDR   R1,[R10,R2,LSL#2]
 4260 ADD   R0,R9,#1            ; R0 = Voice Number
 4270 SWI   "Sound_Stereo"
 4280 .No_Set_Stereo
 4290 MOV   PC,R14
 4300 
 4310 ; *---------------------------*
 4320 ; *    Effects Checking #2    *
 4330 ; *---------------------------*
 4340 ; * '0'  = Arpeggio           *
 4350 ; * '1'  = Portamento Up      *
 4360 ; * '2'  = Portamento Down    *
 4370 ; * 'G'  = Slide Volume Up    *
 4380 ; * 'H'  = Slide Volume Down  *
 4390 ; *---------------------------*
 4400 
 4410 .Trk_Effects
 4420 ADR   R9,Trk_Pattern_Line
 4430 ADR   R10,Trk_Periods
 4440 LDR   R11,Trk_Voices       ; R11 = Voices Number
 4450 BL    Get_Frequence_Table  ; R8 => Frequence Table
 4460 BL    Get_Infos_Block      ; R7 => Infos Block (32 Byte / Channel)
 4470 MOV   R2,#0
 4480 .CheckEffectsLoop
 4490 LDR   R1,[R9,R2,LSL#2]
 4500 AND   R3,R1,#&00FF         ; R3 = Effect Data
 4510 MOV   R1,R1,LSR#8
 4520 AND   R1,R1,#&FF           ; R1 = Effect Type
 4530 
 4540 CMP   R1,#&10
 4550 BNE   No_Slide_Vol_Up
 4560 AND   R3,R3,#&FF
 4570 ADD   R4,R7,R2,LSL#5
 4580 LDR   R5,[R4,#20]           ; R5=255-Volume
 4590 RSB   R5,R5,#255
 4600 ADD   R5,R5,R3
 4610 CMP   R5,#&FF
 4620 MOVGT R5,#&FF
 4630 RSB   R5,R5,#255
 4640 STR   R5,[R4,#20]
 4650 B     CheckNextVox
 4660 .No_Slide_Vol_Up
 4670 
 4680 CMP   R1,#&11
 4690 BNE   No_Slide_Vol_Down
 4700 AND   R3,R3,#&FF
 4710 ADD   R4,R7,R2,LSL#5
 4720 LDR   R5,[R4,#20]         ; R5=255-Volume
 4730 RSB   R5,R5,#255
 4740 SUBS  R5,R5,R3
 4750 MOVLT R5,#0
 4760 RSB   R5,R5,#255
 4770 STR   R5,[R4,#20]
 4780 B     CheckNextVox
 4790 .No_Slide_Vol_Down
 4800 
 4810 CMP   R1,#1
 4820 BNE   NoPortUp
 4830 ADD   R4,R7,R2,LSL#5
 4840 LDR   R5,[R4,#28]         ; R5=Actual Period
 4850 SUB   R5,R5,R3
 4860 CMP   R5,#&50
 4870 MOVLT R5,#&50
 4880 STR   R5,[R4,#28]
 4890 LDR   R5,[R8,R5,LSL#2]
 4900 STR   R5,[R4,#4]
 4910 B     CheckNextVox
 4920 .NoPortUp
 4930 
 4940 CMP   R1,#2
 4950 BNE   NoPortDown
 4960 ADD   R4,R7,R2,LSL#5
 4970 LDR   R5,[R4,#28]         ; Hauteur Note Actuelle
 4980 ADD   R5,R5,R3
 4990 CMP   R5,#&3F0
 5000 MOVGT R5,#&3F0
 5010 STR   R5,[R4,#28]
 5020 LDR   R5,[R8,R5,LSL#2]    ; Get phase increment...
 5030 STR   R5,[R4,#4]          ; ...Save it
 5040 B     CheckNextVox
 5050 .NoPortDown
 5060 
 5070 CMP   R1,#0
 5080 BLEQ  Trk_Arpeggio
 5090 
 5100 .CheckNextVox
 5110 ADD   R2,R2,#1            ; Next Voice
 5120 CMP   R2,R11              ; Last Voice ?
 5130 BNE   CheckEffectsLoop
 5140 LDMFD R13!,{R0-R12,PC}
 5150 
 5160 .Trk_Arpeggio
 5170 STMFD R13!,{R14}
 5180 CMP   R3,#0
 5190 LDMEQFD R13!,{PC}
 5200 LDR   R0,Trk_Counter
 5210 CMP   R0,#1
 5220 BEQ   Arp_Loop2
 5230 CMP   R0,#2
 5240 BEQ   Arp_Loop3
 5250 CMP   R0,#3
 5260 BEQ   Arp_Loop4
 5270 CMP   R0,#4
 5280 BEQ   Arp_Loop2
 5290 CMP   R0,#5
 5300 BEQ   Arp_Loop3
 5310 LDMFD R13!,{PC}
 5320 
 5330 .Arp_Loop2
 5340 MOV   R0,R3,LSR#4        ; R0=First nibble, then add it to current tone
 5350 B     Arp_Cont
 5360 .Arp_Loop3
 5370 AND   R0,R3,#&0F         ; R0=Second nibble, then add it to current tone
 5380 B     Arp_Cont
 5390 .Arp_Loop4
 5400 LDR   R3,[R10,R2,LSL#2]  ; Play current tone
 5410 B     Arp_EndPart
 5420 .Arp_Cont
 5430 BL    Get_Periods_Adr
 5440 LDR   R1,[R10,R2,LSL#2]
 5450 ADD   R4,R12,#36*4
 5460 .Arp_Loop5
 5470 LDR   R3,[R12,R0,LSL#2]
 5480 LDR   R6,[R12],#4
 5490 CMP   R6,R1
 5500 BEQ   Arp_EndPart
 5510 B     Arp_Loop5
 5520 
 5530 .Arp_EndPart
 5540 ADD   R12,R12,R0,LSL#2
 5550 CMP   R12,R4
 5560 LDMGTFD R13!,{PC}
 5570 ADD   R4,R7,R2,LSL#5
 5580 CMP   R3,#0
 5590 LDMEQFD R13!,{PC}
 5600 LDR   R5,[R8,R3,LSL#2]         ; Get phase increment...
 5610 STR   R5,[R4,#4]               ; ...Save it in Voices Infos_Block
 5620 .End_Effect
 5630 LDMFD R13!,{PC}
 5640 
 5650 .Stereo_Table
 5660 EQUD -127:EQUD -70:EQUD -40:EQUD -16
 5670 EQUD   40:EQUD  70:EQUD 127
 5680 
 5690 .Voice_Control_Block
 5700 B Fill_Sound_Buffer
 5710 B Fill_Sound_Buffer
 5720 B Fill_Sound_Buffer
 5730 LDMFD R13!,{PC}
 5740 LDMFD R13!,{PC}
 5750 LDMFD R13!,{PC}
 5760 LDMFD R13!,{PC}
 5770 EQUD Voice_Name-Voice_Control_Block
 5780  
 5790 .Voice_Name
 5800 EQUS "Tracker":EQUB 0:ALIGN
 5810 
 5820 ; *--------------------------------*
 5830 ; * Initialisation du Sound System *
 5840 ; *--------------------------------*
 5850 
 5860 .Init_Sound_System
 5870 STMFD R13!,{R0-R12,R14}
 5880 LDR   R12,Trk_Voices
 5890 
 5900 ADR   R0,Voice_Control_Block
 5910 MOV   R1,#0
 5920 SWI   "Sound_InstallVoice"
 5930 STR   R1,Old_Voice_Slot
 5940 
 5950 MOV   R10,#1
 5960 ADR   R9,OldVoices
 5970 SUB   R9,R9,#4
 5980 .Voices_Exterminator
 5990 MOV   R0,R10
 6000 MOV   R1,#0
 6010 SWI   "Sound_AttachVoice"
 6020 STR   R1,[R9,R10,LSL#2]
 6030 ADD   R10,R10,#1
 6040 CMP   R10,#8
 6050 BLE   Voices_Exterminator
 6060 
 6070 MOV   R10,#1
 6080 .InitAllVoices
 6090 MOV   R0,R10
 6100 ADR   R1,Voice_Name
 6110 SWI   "Sound_AttachNamedVoice"
 6120 ADD   R10,R10,#1
 6130 CMP   R10,R12
 6140 BLE   InitAllVoices
 6150 
 6160 ; *-------------------------*
 6170 ; *  Init stereo positions  *
 6180 ; *-------------------------*
 6190 
 6200 ADR   R10,Stereo_Table
 6210 MOV   R9,#1
 6220 .Set_Stereo_Loop
 6230 MOV   R0,R9
 6240 LDRB  R5,[R11],#1
 6250 SUBS  R5,R5,#1
 6260 MOVLT R5,#0
 6270 LDR   R1,[R10,R5,LSL#2]
 6280 SWI   "Sound_Stereo"
 6290 ADD   R9,R9,#1
 6300 CMP   R9,R12
 6310 BLE   Set_Stereo_Loop
 6320 
 6330 MOV   R0,R12                 ; Voices number
 6340 MOV   R1,#Sound_Buffer       ; Buffer length in byte per channel
 6350 MOV   R2,#Sample_Rate        ; Sample Rate (34us = 29.411 Khz)
 6360 MOV   R3,#0
 6370 MOV   R4,#0
 6380 SWI   "Sound_Configure"
 6390 ADR   R9,OldConfigure
 6400 STMIA R9,{R0-R4}
 6410 
 6420 MOV   R8,R12
 6430 .SoundAllVoices
 6440 MOV   R0,R8
 6450 MVN   R1,#20
 6460 MOV   R2,#&F0
 6470 MOV   R3,#&FF
 6480 SWI   "Sound_Control"
 6490 SUBS  R8,R8,#1
 6500 BGT   SoundAllVoices
 6510 LDMFD R13!,{R0-R12,PC}^
 6520 
 6530 .OldVoices
 6540 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6550 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6560 .OldConfigure
 6570 EQUD 0:EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6580 
 6590 ; *--------------------------*
 6600 ; *  Sortie du Sound System  *
 6610 ; *--------------------------*
 6620 
 6630 .Trk_End
 6640 STMFD R13!,{R0-R12,R14}
 6650 MOV   R0,#0
 6660 LDR   R1,Old_Voice_Slot
 6670 SWI   "Sound_RemoveVoice"
 6680 
 6690 LDR   R12,Trk_Voices
 6700 MOV   R10,#1
 6710 ADR   R9,OldVoices
 6720 SUB   R9,R9,#4
 6730 .Detach_Trk_Voices
 6740 MOV   R0,R10
 6750 LDR   R1,[R9,R10,LSL#2]
 6760 SWI   "Sound_AttachVoice"
 6770 ADD   R10,R10,#1
 6780 CMP   R10,R12
 6790 BLE   Detach_Trk_Voices
 6800 
 6810 ADR   R9,OldConfigure
 6820 LDMIA R9,{R0-R4}
 6830 SWI   "Sound_Configure"
 6840 
 6850 LDMFD R13!,{R0-R12,PC}^
 6860 
 6870 .Old_Voice_Slot
 6880 EQUD 0
 6890 .Get_Periods_Adr
 6900 ADR   R12,Trk_Periods_List
 6910 MOV   PC,R14
 6920 .Trk_Periods_List
 6930 EQUD &0358:EQUD &0328:EQUD &02FA:EQUD &02D0
 6940 EQUD &02A6:EQUD &0280:EQUD &025C:EQUD &023A
 6950 EQUD &021A:EQUD &01FC:EQUD &01E0:EQUD &01C5
 6960 EQUD &01AC:EQUD &0194:EQUD &017D:EQUD &0168
 6970 EQUD &0153:EQUD &0140:EQUD &012E:EQUD &011D
 6980 EQUD &010D:EQUD &00FE:EQUD &00F0:EQUD &00E2
 6990 EQUD &00D6:EQUD &00CA:EQUD &00BE:EQUD &00B4
 7000 EQUD &00AA:EQUD &00A0:EQUD &0097:EQUD &008F
 7010 EQUD &0087:EQUD &007F:EQUD &0078:EQUD &0071
 7020 
 7030 ; *--------------------------------------------------*
 7040 ; *    Locate a TFF (Tracker File Format !) Chunk    *
 7050 ; *--------------------------------------------------*
 7060 ; *  Entry parameters =                              *
 7070 ; *  R0 => Previous Chunk or Base Address            *
 7080 ; *  R4 =  Chunck name                               *
 7090 ; *  R9 => Enf of File Address                       *
 7100 ; *--------------------------------------------------*
 7110 
 7120 .Search_TFF
 7130 LDMIA R0!,{R2-R3}
 7140 CMP   R2,R4
 7150 ADDNE R0,R0,R3
 7160 MOVEQ PC,R14
 7170 CMP   R0,R9             ; End Of File ?
 7180 MOVGE PC,R14            ; Should display an error here (!)
 7190 B     Search_TFF
 7200 .Get_Patterns_Table
 7210 ADR   R11,Patterns_Table
 7220 MOV   PC,R14
 7230 
 7240 .Patterns_Table
 7250 ]:P%+=256:[OPT Pass%
 7260 
 7270 .Get_Frequence_Table
 7280 ADR   R8,Frequence_Table1    ; R12 => Voice Table For 1 & 2 Channels
 7290 CMP   R11,#3
 7300 ADDGE R8,R8,#4096            ; R12 => Voice Table For 3 & 4 Channels
 7310 CMP   R11,#5
 7320 ADDGE R8,R8,#4096            ; R12 => Voice Table For 5 - 8 Channels
 7330 MOV   PC,R14
 7340 
 7350 .Frequence_Table1
 7360 ]:P%+=4096:[OPT Pass%
 7370 .Frequence_Table2
 7380 ]:P%+=4096:[OPT Pass%
 7390 .Frequence_Table3
 7400 ]:P%+=4096:[OPT Pass%
 7410 .musichere
 7420 FNalfi(File$)
 7430 ]
 7440 
 7450 REM 3513207
 7460 FOR Periods%=1 TO 1016
 7470 Frequence_Table1!(Periods%*4)=((3575872/Periods%)/(1000000/37))*60000
 7480 NEXT
 7490 
 7500 REM 3461542
 7510 FOR Periods%=1 TO 1016
 7520 Frequence_Table2!(Periods%*4)=((3575872/Periods%)/(1000000/34))*60000
 7530 NEXT
 7540 
 7550 REM 2996559
 7560 FOR Periods%=1 TO 1016
 7570 Frequence_Table3!(Periods%*4)=((3575872/Periods%)/(1000000/26))*60000
 7580 
 7590 =0
