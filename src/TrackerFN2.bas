   10 REM>TrackerFN2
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
  120 .voler:DCD&FF:\***********
  130 .soundinit
  140 STMFD R13!,{R0-R12,R14}
  150 ;BL    ClearIt
  160 ADR12,wopsa
  170 FNadr(2,"musichere",1)
  180 STR   R2,[R12]
  190 STR   R2,Trk_Base
  200 BL    Trk_Init          ; Install sound
  210 MOV   R0,#1
  220 STR   R0,playing
  230 LDMFD R13!,{R0-R12,PC}
  240 
  250 .playing
  260 EQUD  0                 ; <>0 if tune in progress
  270 
  280 ;------------------------------------------------------------------------
  290 
  300 .Trk_Out
  310 BL    Trk_End
  320 LDMFD R13!,{R0-R12,PC}
  330 
  340 
  350 .Trk_Out
  360 BL    Trk_End
  370 LDMFD R13!,{R0-R12,PC}
  380 
  390 ; *--------------------------------------------*
  400 ; *    Init Tracker-Pointers & Sound-System    *
  410 ; *--------------------------------------------*
  420 
  430 .Trk_Init
  440 STMFD R13!,{R14}
  450 ADR   R12,Trk_Infos       ; R12 => Tracker Pointers & Counters
  460 MOV   R1,#0
  470 STR   R1,[R12],#4         ; Set position in Sequence to zero
  480 
  490 LDR   R0,Trk_Base         ; R0 => Music Base Address
  500 LDR   R9,[R0,#4]          ; R9 = File Length (-8)
  510 ADD   R0,R0,#8            ; R0 => First Chunk Address
  520 ADD   R9,R0,R9            ; R9 => End of file
  530 MOV   R10,R0
  540 
  550 LDR   R4,MLEN_Chunk
  560 BL    Search_TFF
  570 LDR   R1,[R0]             ; R1 = Music Length (=Sequence length)
  580 STR   R1,[R12],#4
  590 MOV   R1,#0
  600 STR   R1,[R12],#4         ; Pattern line counter to zero
  610 
  620 MOV   R0,R10
  630 LDR   R4,PLEN_Chunk
  640 BL    Search_TFF
  650 STR   R0,[R12],#4         ; Save Pattern Table Base Address
  660 
  670 MOV   R0,R10
  680 LDR   R4,SEQU_Chunk
  690 BL    Search_TFF
  700 STR   R0,[R12],#4         ; Save Sequence Base Address
  710 
  720 MOV   R0,R10
  730 LDR   R4,PNUM_Chunk
  740 BL    Search_TFF
  750 LDR   R6,[R0]             ; R6 = Patterns number in music
  760 
  770 BL    Get_Patterns_Table  ; R11 => on Patterns Table
  780 STR   R11,[R12],#4
  790 LDR   R4,PATT_Chunk
  800 MOV   R0,R10
  810 .Search_Patterns
  820 BL    Search_TFF
  830 STR   R0,[R11],#4         ; Save Pattern Address in Patterns Table
  840 ADD   R0,R0,R3            ; Add pattern length to chunk (=next pattern)
  850 SUBS  R6,R6,#1
  860 BGT   Search_Patterns
  870 
  880 ADR   R1,Trk_Samples
  890 LDR   R4,SAMP_Chunk
  900 MOV   R7,#36              ; 36 Samples Chunk in one music piece
  910 .Init_Trk_Samples
  920 BL    Search_TFF
  930 SUB   R5,R0,#8
  940 STR   R5,[R1],#4
  950 ADD   R0,R0,R3
  960 SUBS  R7,R7,#1
  970 BGT   Init_Trk_Samples
  980 
  990 MOV   R0,R10
 1000 LDR   R4,MVOX_Chunk
 1010 BL    Search_TFF
 1020 LDR   R12,[R0]            ; R12 = Voices Number
 1030 STR   R12,Trk_Voices
 1040 
 1050 MOV   R0,R10
 1060 LDR   R4,STER_Chunk
 1070 BL    Search_TFF
 1080 MOV   R11,R0              ; R11 ===> Stereo Positions List
 1090 BL    Init_Sound_System   ; Jump To Sound System Initialisation
 1100 LDMFD R13!,{PC}
 1110 
 1120 .TINF_Chunk:EQUS "TINF"
 1130 .MVOX_Chunk:EQUS "MVOX"
 1140 .STER_Chunk:EQUS "STER"
 1150 .MLEN_Chunk:EQUS "MLEN"
 1160 .PLEN_Chunk:EQUS "PLEN"
 1170 .SEQU_Chunk:EQUS "SEQU"
 1180 .PNUM_Chunk:EQUS "PNUM"
 1190 .PATT_Chunk:EQUS "PATT"
 1200 .SAMP_Chunk:EQUS "SAMP"
 1210 
 1220 ; *-----------------------------------------------------*
 1230 ; *             SOUND BUFFER FILL ROUTINES              *
 1240 ; *-----------------------------------------------------*
 1250 ; *  R9 ===> Tracker Infos Block (32 Byte per channel)  *
 1260 ; *     [00-03] ( R0 ) Phase Accumulator                *
 1270 ; *     [04-07] ( R1 ) Phase Increment (Cf. Frequency)  *
 1280 ; *     [08-11] ( R2 ) Repeat Offset                    *
 1290 ; *     [12-15] ( R3 ) Sample Length (or Repeat Length) *
 1300 ; *     [16-19] ( R4 ) Sample Address                   *
 1310 ; *     [20-23] ( R5 ) Sample Volume (255-Volume)       *
 1320 ; *     [24-27] ( R6 ) Fill Status (0=Zeros 1=Samples)  *
 1330 ; *     [.....] (....) Others infos for effects         *
 1340 ; *-----------------------------------------------------*
 1350 ; *  R10 = DMA Buffer limits (+1)                       *
 1360 ; *  R11 = DMA Buffer Interleave Increment (1-8)        *
 1370 ; *  R12 = DMA Buffer base pointer (+R11)               *
 1380 ; *-----------------------------------------------------*
 1390 
 1400 .Fill_Sound_Buffer
 1410 ADR   R9,Voices_Infos_Block
 1420 ADD   R9,R9,R7,LSL#5
 1430 LDMIA R9,{R0-R6}
 1440 
 1450 CMP   R6,#0
 1460 BEQ   Clear_Fill
 1470 .Fill_Loop
 1480 ]
 1490 FOR Plop%=1 TO 8
 1500 [OPT Pass%
 1510 LDRB  R8,[R4,R0,LSR#16]
 1520 SUBS  R8,R8,R5
 1530 MOVMI R8,#0
 1540 STRB  R8,[R12],R11
 1550 ADD   R0,R0,R1
 1560 ]
 1570 NEXT
 1580 [OPT Pass%
 1590 CMP   R3,R0,LSR#16          ; End of sample ?
 1600 BGE   Check_Buffer_End
 1610 MOVS  R0,R2,LSL#16          ; Yes => R0=Repeat Offset
 1620 BEQ   Clear_Fill            ; If no repeat then fill buffer with zeros
 1630 .Check_Buffer_End
 1640 CMP   R12,R10
 1650 BLT   Fill_Loop
 1660 STMIA R9,{R0-R1}
 1670 MOV   R0,#%00001000
 1680 LDMFD R13!,{PC}
 1690 
 1700 .Clear_Fill
 1710 MOV   R5,#0
 1720 STR   R5,[R9,#24]
 1730 .Clear_Fill_Loop
 1740 STRB  R5,[R12],R11
 1750 CMP   R12,R10
 1760 BLT   Clear_Fill_Loop
 1770 MOV   R0,#%00001000
 1780 LDMFD R13!,{PC}
 1790 
 1800 .Voices_Infos_Block
 1810 ]
 1820 FOR BufBlk%=1 TO 64
 1830 [OPT Pass%
 1840 EQUD 0
 1850 ]
 1860 NEXT
 1870 [OPT Pass%
 1880 
 1890 .Trk_Base
 1900 EQUD  0                  ; Music Base Address
 1910 .Trk_Infos
 1920 EQUD  0                  ; Position Counter (In Sequence)
 1930 EQUD  0                  ; Music Length
 1940 EQUD  0                  ; Position Counter (In Pattern)
 1950 EQUD  0                  ; => on Patterns Length Table
 1960 EQUD  0                  ; => on Sequence Base Address
 1970 EQUD  0                  ; => on Patterns Table (up to 64 patterns)
 1980 .Trk_Voices
 1990 EQUD  0                  ; Voices Number
 2000 .Trk_Counter
 2010 EQUD 5
 2020 .Trk_Speed
 2030 EQUD 6
 2040 .Trk_Samples
 2050 ]
 2060 P%+=36*4
 2070 [OPT Pass%
 2080 .Trk_Periods
 2090 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2100 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2110 .Trk_Pattern_Line
 2120 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2130 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2140 
 2150 .Get_Infos_Block
 2160 ADR  R7,Voices_Infos_Block
 2170 MOV  PC,R14
 2180 
 2190 ; *-----------------------------------------*
 2200 ; *                                         *
 2210 ; *  Sous-Programme a appeler a chaque VBL  *
 2220 ; *                                         *
 2230 ; *-----------------------------------------*
 2240 .wo:DCD0
 2250 
 2260 .soundrep
 2270 STMFD R13!,{R0-R12,R14}
 2280 ADR12,wo
 2290 LDR   R0,Trk_Counter
 2300 LDR   R1,Trk_Speed
 2310 ADD   R0,R0,#1
 2320 CMP   R0,R1
 2330 MOVGE R0,#0
 2340 STR   R0,Trk_Counter
 2350 BEQ   Trk_Player
 2360 BNE   Trk_Effects
 2370 
 2380 ; *--------------------------------------------*
 2390 ; *  Routine principale de lecture partition   *
 2400 ; *--------------------------------------------*
 2410 
 2420 .Trk_Player
 2430 ADR   R0,Trk_Infos
 2440 LDMIA R0,{R1-R6,R11}
 2450 LDRB  R7,[R5,R1]             ; R7 = Pattern number
 2460 LDR   R12,[R6,R7,LSL#2]      ; R12 => Current pattern
 2470 MOV   R10,R11,LSL#2          ; R10=R11*4 = Pattern Line Length
 2480 MLA   R12,R3,R10,R12         ; R12 => Current pattern line
 2490 LDRB  R7,[R4,R7]             ; R7 = Pattern Length (01-64)
 2500 ADD   R3,R3,#1
 2510 CMP   R3,R7                  ; End of Pattern ?
 2520 BLT   Write_Position
 2530 MOV   R3,#0
 2540 ADD   R1,R1,#1               ; Next position in Sequence Table
 2550 CMP   R1,R2                  ; Last Position in Sequence Table ?
 2560 MOVGE R1,#0                  ; If Yes, Clear Counter.
 2570 .Write_Position
 2580 STMIA R0,{R1-R3}             ; Save new position
 2590 
 2600 ADR   R2,Trk_Pattern_Line
 2610 LDMIA R12,{R7-R10}
 2620 STMIA R2,{R7-R10}
 2630 ADR   R7,Voices_Infos_Block
 2640 LDR   R11,Trk_Voices
 2650 BL    Get_Frequence_Table   ; Return R8 => 'Frequence' Table
 2660 MOV   R9,#0
 2670 .Trk_VoiceLoop
 2680 LDR   R5,[R12],#4           ; R5=Note+Instrument
 2690 AND   R2,R5,#&FF0000
 2700 MOV   R2,R2,LSR#16          ; R2=Sample number (01-36)=(0-Z)
 2710 SUBS  R2,R2,#1
 2720 BLT   NextOne
 2730 BL    Get_New_Sample        ; Normal case = N-O S000...
 2740 MOVS  R4,R5,LSR#24          ; R4=Note number  (01-36)
 2750 BLGT  Get_New_Note          ; ... Get Sample & Note
 2760 .NextOne
 2770 BL    Trk_Effects2
 2780 ADD   R7,R7,#32
 2790 ADD   R9,R9,#1
 2800 CMP   R9,R11
 2810 BLT   Trk_VoiceLoop
 2820 
 2830 .EndOfPlay
 2840 LDMFD R13!,{R0-R12,PC}
 2850 
 2860 .Get_New_Note
 2870 STMFD R13!,{R12,R14}
 2880 BL    Get_Periods_Adr
 2890 SUB   R3,R4,#1
 2900 LDR   R3,[R12,R3,LSL#2]
 2910 STR   R3,[R7,#28]            ; Save period for portamento...
 2920 ADR   R1,Trk_Periods
 2930 STR   R3,[R1,R9,LSL#2]       ; ...and for arpeggio
 2940 LDR   R3,[R8,R3,LSL#2]       ; Get phase increment
 2950 STR   R3,[R7,#4]             ; & Save it in voices infos block
 2960 MOV   R1,#0
 2970 STR   R1,[R7,#0]             ; Clear phase accumulator
 2980 LDMFD R13!,{R12,PC}^
 2990 
 3000 .Get_New_Sample
 3010 STMFD R13!,{R4,R12,R14}
 3020 ADR   R3,Trk_Samples
 3030 LDR   R3,[R3,R2,LSL#2]       ; R3 ===> Sample actuel
 3040 ADD   R4,R3,#60              ; R4 ===> Debut echantillons
 3050 STR   R4,[R7,#16]
 3060 MOV   R1,#1
 3070 STR   R1,[R7,#24]            ; R2 = Flag Sample On
 3080 
 3090 ; Set Volume
 3100 
 3110 LDR   R1,[R3,#16+28]         ; R1 = Volume instrument
 3120 SUBS  R4,R1,#68
 3130 MOVLT R4,#0
 3140 MOV   R4,R4,LSR#2
 3150 LDR4,voler:CMP1,4:MOVPL1,4:\************
 3160 RSB   R1,R1,#255
 3170 STR   R1,[R7,#20]
 3180 
 3190 ; Set Volume Command
 3200 
 3210 AND   R4,R5,#&FF00
 3220 CMP   R4,#&1F00
 3230 ANDEQ R1,R5,#&FF
 3240 RSBEQ R1,R1,#&FF
 3250 STREQ R1,[R7,#20]
 3260 
 3270 ; Get & Save samples infos
 3280 
 3290 LDR   R1,[R3,#40+28]            ; R1 = Repeat Offset
 3300 LDR   R4,[R3,#52+28]            ; R4 = Repeat Length
 3310 CMP   R4,#2
 3320 ADDNE R4,R4,R1
 3330 LDREQ R4,[R3,#28+28]            ; R4 = Sample Length
 3340 STR   R4,[R7,#12]
 3350 ADDNE R1,R1,#1
 3360 STR   R1,[R7,#8]                ; Sauve Repeat Offset
 3370 LDMFD R13!,{R4,R12,PC}^
 3380 
 3390 ; *----------------------------*
 3400 ; *      Effects Checking #1   *
 3410 ; *----------------------------*
 3420 ; *  'E'  = Set Stereo         *
 3430 ; *  'J'  = Position Jump      *
 3440 ; *  'V'  = Set Volume         *
 3450 ; *  'B'  = Pattern Break      *
 3460 ; *  'S'  = Set Speed          *
 3470 ; *----------------------------*
 3480 
 3490 .Trk_Effects2
 3500 AND   R4,R5,#&FF00
 3510 
 3520 ; Set Volume ('V')
 3530 
 3540 CMP   R4,#&1F00
 3550 BNE   No_Set_Volume
 3560 AND   R1,R5,#&FF
 3570 RSB   R1,R1,#&FF
 3580 STR   R1,[R7,#20]
 3590 MOV   PC,R14
 3600 .No_Set_Volume
 3610 
 3620 ; Set Speed  ('S')
 3630 
 3640 CMP   R4,#&1C00
 3650 BNE   No_Set_Speed
 3660 ANDS  R1,R5,#&0F
 3670 STRNE R1,Trk_Speed
 3680 MOV   PC,R14
 3690 .No_Set_Speed
 3700 
 3710 ; Pattern Break  ('B')
 3720 
 3730 CMP   R4,#&D00
 3740 BNE   No_Pattern_Break
 3750 ADR   R0,Trk_Infos
 3760 LDMIA R0,{R1-R3}
 3770 ADD   R1,R1,#1                      ; Position = Position + 1
 3780 CMP   R1,R2
 3790 MOVEQ R1,#0
 3800 MOV   R3,#0                         ; Au debut de la prochaine pattern
 3810 STMIA R0,{R1-R3}
 3820 MOV   PC,R14
 3830 .No_Pattern_Break
 3840 
 3850 ; Position Jump ('J')
 3860 
 3870 CMP   R4,#&1300
 3880 BNE   No_Position_Jump
 3890 AND   R1,R5,#&FF
 3900 SUBS  R1,R1,#1
 3910 MOVLT R1,#0
 3920 STR   R1,Trk_Infos
 3930 MOV   PC,R14
 3940 .No_Position_Jump
 3950 
 3960 CMP   R4,#&1300
 3970 BNE   No_Position_Jump
 3980 ADR   R0,Trk_Infos
 3990 AND   R1,R5,#&7F
 4000 STR   R1,[R0]
 4010 MOV   R1,#0
 4020 STR   R1,[R0,#8]
 4030 MOV   PC,R14
 4040 .No_Position_Jump
 4050 
 4060 CMP   R4,#&1500
 4070 BNE   No_Line_Jump
 4080 AND   R1,R5,#&F
 4090 MOV   R2,R5,LSR#4
 4100 ANDS  R2,R2,#&F
 4110 MOVGT R3,#10
 4120 MLAGT R1,R2,R3,R1
 4130 CMP   R1,#63
 4140 ADRLE R0,Trk_Infos
 4150 STRLE R1,[R0,#8]
 4160 MOV   PC,R14
 4170 .No_Line_Jump
 4180 
 4190 CMP   R4,#&E00
 4200 BNE   No_Set_Stereo
 4210 ADR   R10,Stereo_Table
 4220 ANDS  R2,R5,#&0F          ; R2 = Stereo position (1-7)
 4230 MOVEQ PC,R14
 4240 CMP   R2,#7
 4250 MOVGT PC,R14
 4260 SUB   R2,R2,#1
 4270 LDR   R1,[R10,R2,LSL#2]
 4280 ADD   R0,R9,#1            ; R0 = Voice Number
 4290 SWI   "Sound_Stereo"
 4300 .No_Set_Stereo
 4310 MOV   PC,R14
 4320 
 4330 ; *---------------------------*
 4340 ; *    Effects Checking #2    *
 4350 ; *---------------------------*
 4360 ; * '0'  = Arpeggio           *
 4370 ; * '1'  = Portamento Up      *
 4380 ; * '2'  = Portamento Down    *
 4390 ; * 'G'  = Slide Volume Up    *
 4400 ; * 'H'  = Slide Volume Down  *
 4410 ; *---------------------------*
 4420 
 4430 .Trk_Effects
 4440 ADR   R9,Trk_Pattern_Line
 4450 ADR   R10,Trk_Periods
 4460 LDR   R11,Trk_Voices       ; R11 = Voices Number
 4470 BL    Get_Frequence_Table  ; R8 => Frequence Table
 4480 BL    Get_Infos_Block      ; R7 => Infos Block (32 Byte / Channel)
 4490 MOV   R2,#0
 4500 .CheckEffectsLoop
 4510 LDR   R1,[R9,R2,LSL#2]
 4520 AND   R3,R1,#&00FF         ; R3 = Effect Data
 4530 MOV   R1,R1,LSR#8
 4540 AND   R1,R1,#&FF           ; R1 = Effect Type
 4550 
 4560 CMP   R1,#&10
 4570 BNE   No_Slide_Vol_Up
 4580 AND   R3,R3,#&FF
 4590 ADD   R4,R7,R2,LSL#5
 4600 LDR   R5,[R4,#20]           ; R5=255-Volume
 4610 RSB   R5,R5,#255
 4620 ADD   R5,R5,R3
 4630 CMP   R5,#&FF
 4640 MOVGT R5,#&FF
 4650 RSB   R5,R5,#255
 4660 STR   R5,[R4,#20]
 4670 B     CheckNextVox
 4680 .No_Slide_Vol_Up
 4690 
 4700 CMP   R1,#&11
 4710 BNE   No_Slide_Vol_Down
 4720 AND   R3,R3,#&FF
 4730 ADD   R4,R7,R2,LSL#5
 4740 LDR   R5,[R4,#20]         ; R5=255-Volume
 4750 RSB   R5,R5,#255
 4760 SUBS  R5,R5,R3
 4770 MOVLT R5,#0
 4780 RSB   R5,R5,#255
 4790 STR   R5,[R4,#20]
 4800 B     CheckNextVox
 4810 .No_Slide_Vol_Down
 4820 
 4830 CMP   R1,#1
 4840 BNE   NoPortUp
 4850 ADD   R4,R7,R2,LSL#5
 4860 LDR   R5,[R4,#28]         ; R5=Actual Period
 4870 SUB   R5,R5,R3
 4880 CMP   R5,#&50
 4890 MOVLT R5,#&50
 4900 STR   R5,[R4,#28]
 4910 LDR   R5,[R8,R5,LSL#2]
 4920 STR   R5,[R4,#4]
 4930 B     CheckNextVox
 4940 .NoPortUp
 4950 
 4960 CMP   R1,#2
 4970 BNE   NoPortDown
 4980 ADD   R4,R7,R2,LSL#5
 4990 LDR   R5,[R4,#28]         ; Hauteur Note Actuelle
 5000 ADD   R5,R5,R3
 5010 CMP   R5,#&3F0
 5020 MOVGT R5,#&3F0
 5030 STR   R5,[R4,#28]
 5040 LDR   R5,[R8,R5,LSL#2]    ; Get phase increment...
 5050 STR   R5,[R4,#4]          ; ...Save it
 5060 B     CheckNextVox
 5070 .NoPortDown
 5080 
 5090 CMP   R1,#0
 5100 BLEQ  Trk_Arpeggio
 5110 
 5120 .CheckNextVox
 5130 ADD   R2,R2,#1            ; Next Voice
 5140 CMP   R2,R11              ; Last Voice ?
 5150 BNE   CheckEffectsLoop
 5160 LDMFD R13!,{R0-R12,PC}
 5170 
 5180 .Trk_Arpeggio
 5190 STMFD R13!,{R14}
 5200 CMP   R3,#0
 5210 LDMEQFD R13!,{PC}
 5220 LDR   R0,Trk_Counter
 5230 CMP   R0,#1
 5240 BEQ   Arp_Loop2
 5250 CMP   R0,#2
 5260 BEQ   Arp_Loop3
 5270 CMP   R0,#3
 5280 BEQ   Arp_Loop4
 5290 CMP   R0,#4
 5300 BEQ   Arp_Loop2
 5310 CMP   R0,#5
 5320 BEQ   Arp_Loop3
 5330 LDMFD R13!,{PC}
 5340 
 5350 .Arp_Loop2
 5360 MOV   R0,R3,LSR#4        ; R0=First nibble, then add it to current tone
 5370 B     Arp_Cont
 5380 .Arp_Loop3
 5390 AND   R0,R3,#&0F         ; R0=Second nibble, then add it to current tone
 5400 B     Arp_Cont
 5410 .Arp_Loop4
 5420 LDR   R3,[R10,R2,LSL#2]  ; Play current tone
 5430 B     Arp_EndPart
 5440 .Arp_Cont
 5450 BL    Get_Periods_Adr
 5460 LDR   R1,[R10,R2,LSL#2]
 5470 ADD   R4,R12,#36*4
 5480 .Arp_Loop5
 5490 LDR   R3,[R12,R0,LSL#2]
 5500 LDR   R6,[R12],#4
 5510 CMP   R6,R1
 5520 BEQ   Arp_EndPart
 5530 B     Arp_Loop5
 5540 
 5550 .Arp_EndPart
 5560 ADD   R12,R12,R0,LSL#2
 5570 CMP   R12,R4
 5580 LDMGTFD R13!,{PC}
 5590 ADD   R4,R7,R2,LSL#5
 5600 CMP   R3,#0
 5610 LDMEQFD R13!,{PC}
 5620 LDR   R5,[R8,R3,LSL#2]         ; Get phase increment...
 5630 STR   R5,[R4,#4]               ; ...Save it in Voices Infos_Block
 5640 .End_Effect
 5650 LDMFD R13!,{PC}
 5660 
 5670 .Stereo_Table
 5680 EQUD -127:EQUD -70:EQUD -40:EQUD -16
 5690 EQUD   40:EQUD  70:EQUD 127
 5700 
 5710 .Voice_Control_Block
 5720 B Fill_Sound_Buffer
 5730 B Fill_Sound_Buffer
 5740 B Fill_Sound_Buffer
 5750 LDMFD R13!,{PC}
 5760 LDMFD R13!,{PC}
 5770 LDMFD R13!,{PC}
 5780 LDMFD R13!,{PC}
 5790 EQUD Voice_Name-Voice_Control_Block
 5800  
 5810 .Voice_Name
 5820 EQUS "Tracker":EQUB 0:ALIGN
 5830 
 5840 ; *--------------------------------*
 5850 ; * Initialisation du Sound System *
 5860 ; *--------------------------------*
 5870 
 5880 .Init_Sound_System
 5890 STMFD R13!,{R0-R12,R14}
 5900 LDR   R12,Trk_Voices
 5910 
 5920 ADR   R0,Voice_Control_Block
 5930 MOV   R1,#0
 5940 SWI   "Sound_InstallVoice"
 5950 STR   R1,Old_Voice_Slot
 5960 
 5970 MOV   R10,#1
 5980 ADR   R9,OldVoices
 5990 SUB   R9,R9,#4
 6000 .Voices_Exterminator
 6010 MOV   R0,R10
 6020 MOV   R1,#0
 6030 SWI   "Sound_AttachVoice"
 6040 STR   R1,[R9,R10,LSL#2]
 6050 ADD   R10,R10,#1
 6060 CMP   R10,#8
 6070 BLE   Voices_Exterminator
 6080 
 6090 MOV   R10,#1
 6100 .InitAllVoices
 6110 MOV   R0,R10
 6120 ADR   R1,Voice_Name
 6130 SWI   "Sound_AttachNamedVoice"
 6140 ADD   R10,R10,#1
 6150 CMP   R10,R12
 6160 BLE   InitAllVoices
 6170 
 6180 ; *-------------------------*
 6190 ; *  Init stereo positions  *
 6200 ; *-------------------------*
 6210 
 6220 ADR   R10,Stereo_Table
 6230 MOV   R9,#1
 6240 .Set_Stereo_Loop
 6250 MOV   R0,R9
 6260 LDRB  R5,[R11],#1
 6270 SUBS  R5,R5,#1
 6280 MOVLT R5,#0
 6290 LDR   R1,[R10,R5,LSL#2]
 6300 SWI   "Sound_Stereo"
 6310 ADD   R9,R9,#1
 6320 CMP   R9,R12
 6330 BLE   Set_Stereo_Loop
 6340 
 6350 MOV   R0,R12                 ; Voices number
 6360 MOV   R1,#Sound_Buffer       ; Buffer length in byte per channel
 6370 MOV   R2,#Sample_Rate        ; Sample Rate (34us = 29.411 Khz)
 6380 MOV   R3,#0
 6390 MOV   R4,#0
 6400 SWI   "Sound_Configure"
 6410 ADR   R9,OldConfigure
 6420 STMIA R9,{R0-R4}
 6430 
 6440 MOV   R8,R12
 6450 .SoundAllVoices
 6460 MOV   R0,R8
 6470 MVN   R1,#20
 6480 MOV   R2,#&F0
 6490 MOV   R3,#&FF
 6500 SWI   "Sound_Control"
 6510 SUBS  R8,R8,#1
 6520 BGT   SoundAllVoices
 6530 LDMFD R13!,{R0-R12,PC}^
 6540 
 6550 .OldVoices
 6560 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6570 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6580 .OldConfigure
 6590 EQUD 0:EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6600 
 6610 ; *--------------------------*
 6620 ; *  Sortie du Sound System  *
 6630 ; *--------------------------*
 6640 
 6650 .Trk_End
 6660 STMFD R13!,{R0-R12,R14}
 6670 MOV   R0,#0
 6680 LDR   R1,Old_Voice_Slot
 6690 SWI   "Sound_RemoveVoice"
 6700 
 6710 LDR   R12,Trk_Voices
 6720 MOV   R10,#1
 6730 ADR   R9,OldVoices
 6740 SUB   R9,R9,#4
 6750 .Detach_Trk_Voices
 6760 MOV   R0,R10
 6770 LDR   R1,[R9,R10,LSL#2]
 6780 SWI   "Sound_AttachVoice"
 6790 ADD   R10,R10,#1
 6800 CMP   R10,R12
 6810 BLE   Detach_Trk_Voices
 6820 
 6830 ADR   R9,OldConfigure
 6840 LDMIA R9,{R0-R4}
 6850 SWI   "Sound_Configure"
 6860 
 6870 LDMFD R13!,{R0-R12,PC}^
 6880 
 6890 .Old_Voice_Slot
 6900 EQUD 0
 6910 .Get_Periods_Adr
 6920 ADR   R12,Trk_Periods_List
 6930 MOV   PC,R14
 6940 .Trk_Periods_List
 6950 EQUD &0358:EQUD &0328:EQUD &02FA:EQUD &02D0
 6960 EQUD &02A6:EQUD &0280:EQUD &025C:EQUD &023A
 6970 EQUD &021A:EQUD &01FC:EQUD &01E0:EQUD &01C5
 6980 EQUD &01AC:EQUD &0194:EQUD &017D:EQUD &0168
 6990 EQUD &0153:EQUD &0140:EQUD &012E:EQUD &011D
 7000 EQUD &010D:EQUD &00FE:EQUD &00F0:EQUD &00E2
 7010 EQUD &00D6:EQUD &00CA:EQUD &00BE:EQUD &00B4
 7020 EQUD &00AA:EQUD &00A0:EQUD &0097:EQUD &008F
 7030 EQUD &0087:EQUD &007F:EQUD &0078:EQUD &0071
 7040 
 7050 ; *--------------------------------------------------*
 7060 ; *    Locate a TFF (Tracker File Format !) Chunk    *
 7070 ; *--------------------------------------------------*
 7080 ; *  Entry parameters =                              *
 7090 ; *  R0 => Previous Chunk or Base Address            *
 7100 ; *  R4 =  Chunck name                               *
 7110 ; *  R9 => Enf of File Address                       *
 7120 ; *--------------------------------------------------*
 7130 
 7140 .Search_TFF
 7150 LDMIA R0!,{R2-R3}
 7160 CMP   R2,R4
 7170 ADDNE R0,R0,R3
 7180 MOVEQ PC,R14
 7190 CMP   R0,R9             ; End Of File ?
 7200 MOVGE PC,R14            ; Should display an error here (!)
 7210 B     Search_TFF
 7220 .Get_Patterns_Table
 7230 ADR   R11,Patterns_Table
 7240 MOV   PC,R14
 7250 
 7260 .Patterns_Table
 7270 ]:P%+=256:[OPT Pass%
 7280 
 7290 .Get_Frequence_Table
 7300 ADR   R8,Frequence_Table1    ; R12 => Voice Table For 1 & 2 Channels
 7310 CMP   R11,#3
 7320 ADDGE R8,R8,#4096            ; R12 => Voice Table For 3 & 4 Channels
 7330 CMP   R11,#5
 7340 ADDGE R8,R8,#4096            ; R12 => Voice Table For 5 - 8 Channels
 7350 MOV   PC,R14
 7360 
 7370 .Frequence_Table1
 7380 ]:P%+=4096:[OPT Pass%
 7390 .Frequence_Table2
 7400 ]:P%+=4096:[OPT Pass%
 7410 .Frequence_Table3
 7420 ]:P%+=4096:[OPT Pass%
 7430 .musichere
 7440 FNalfi(File$)
 7450 ]
 7460 
 7470 REM 3513207
 7480 FOR Periods%=1 TO 1016
 7490 Frequence_Table1!(Periods%*4)=((3575872/Periods%)/(1000000/37))*60000
 7500 NEXT
 7510 
 7520 REM 3461542
 7530 FOR Periods%=1 TO 1016
 7540 Frequence_Table2!(Periods%*4)=((3575872/Periods%)/(1000000/34))*60000
 7550 NEXT
 7560 
 7570 REM 2996559
 7580 FOR Periods%=1 TO 1016
 7590 Frequence_Table3!(Periods%*4)=((3575872/Periods%)/(1000000/26))*60000
 7600 
 7610 =0
