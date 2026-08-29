   10 REM>TrackerFN3
   20 REM CALL soundinit THEN soundrep
   30 :
   40 DEFFNsoundtrack(File$)
   50 Sample_Rate=34
   60 Sound_Buffer=210
   70 Pass%=pass
   80 [OPTPass%
   90 .musichere:FNalfi(File$)
  100 .soundstop:STMFD R13!,{R0-R12,R14}:LDR0,playing:CMP0,#0:LDMEQFD R13!,{R0-R12,PC}
  110 MOV0,#0:STR0,playing:BL Trk_End:LDMFD R13!,{R0-R12,PC}
  120 .wopsa:DCD0
  130 .voler:DCD&FF:\***********
  140 .soundinit
  150 STMFD R13!,{R0-R12,R14}
  160 ;BL    ClearIt
  170 ADR12,wopsa
  180 FNadr(2,"musichere",1)
  190 STR   R2,[R12]
  200 STR   R2,Trk_Base
  210 BL    Trk_Init          ; Install sound
  220 MOV   R0,#1
  230 STR   R0,playing
  240 LDMFD R13!,{R0-R12,PC}
  250 
  260 .playing
  270 EQUD  0                 ; <>0 if tune in progress
  280 
  290 ;------------------------------------------------------------------------
  300 
  310 .Trk_Out
  320 BL    Trk_End
  330 LDMFD R13!,{R0-R12,PC}
  340 
  350 
  360 .Trk_Out
  370 BL    Trk_End
  380 LDMFD R13!,{R0-R12,PC}
  390 
  400 ; *--------------------------------------------*
  410 ; *    Init Tracker-Pointers & Sound-System    *
  420 ; *--------------------------------------------*
  430 
  440 .Trk_Init
  450 STMFD R13!,{R14}
  460 ADR   R12,Trk_Infos       ; R12 => Tracker Pointers & Counters
  470 MOV   R1,#0
  480 STR   R1,[R12],#4         ; Set position in Sequence to zero
  490 
  500 LDR   R0,Trk_Base         ; R0 => Music Base Address
  510 LDR   R9,[R0,#4]          ; R9 = File Length (-8)
  520 ADD   R0,R0,#8            ; R0 => First Chunk Address
  530 ADD   R9,R0,R9            ; R9 => End of file
  540 MOV   R10,R0
  550 
  560 LDR   R4,MLEN_Chunk
  570 BL    Search_TFF
  580 LDR   R1,[R0]             ; R1 = Music Length (=Sequence length)
  590 STR   R1,[R12],#4
  600 MOV   R1,#0
  610 STR   R1,[R12],#4         ; Pattern line counter to zero
  620 
  630 MOV   R0,R10
  640 LDR   R4,PLEN_Chunk
  650 BL    Search_TFF
  660 STR   R0,[R12],#4         ; Save Pattern Table Base Address
  670 
  680 MOV   R0,R10
  690 LDR   R4,SEQU_Chunk
  700 BL    Search_TFF
  710 STR   R0,[R12],#4         ; Save Sequence Base Address
  720 
  730 MOV   R0,R10
  740 LDR   R4,PNUM_Chunk
  750 BL    Search_TFF
  760 LDR   R6,[R0]             ; R6 = Patterns number in music
  770 
  780 BL    Get_Patterns_Table  ; R11 => on Patterns Table
  790 STR   R11,[R12],#4
  800 LDR   R4,PATT_Chunk
  810 MOV   R0,R10
  820 .Search_Patterns
  830 BL    Search_TFF
  840 STR   R0,[R11],#4         ; Save Pattern Address in Patterns Table
  850 ADD   R0,R0,R3            ; Add pattern length to chunk (=next pattern)
  860 SUBS  R6,R6,#1
  870 BGT   Search_Patterns
  880 
  890 ADR   R1,Trk_Samples
  900 LDR   R4,SAMP_Chunk
  910 MOV   R7,#36              ; 36 Samples Chunk in one music piece
  920 .Init_Trk_Samples
  930 BL    Search_TFF
  940 SUB   R5,R0,#8
  950 STR   R5,[R1],#4
  960 ADD   R0,R0,R3
  970 SUBS  R7,R7,#1
  980 BGT   Init_Trk_Samples
  990 
 1000 MOV   R0,R10
 1010 LDR   R4,MVOX_Chunk
 1020 BL    Search_TFF
 1030 LDR   R12,[R0]            ; R12 = Voices Number
 1040 STR   R12,Trk_Voices
 1050 
 1060 MOV   R0,R10
 1070 LDR   R4,STER_Chunk
 1080 BL    Search_TFF
 1090 MOV   R11,R0              ; R11 ===> Stereo Positions List
 1100 BL    Init_Sound_System   ; Jump To Sound System Initialisation
 1110 LDMFD R13!,{PC}
 1120 
 1130 .TINF_Chunk:EQUS "TINF"
 1140 .MVOX_Chunk:EQUS "MVOX"
 1150 .STER_Chunk:EQUS "STER"
 1160 .MLEN_Chunk:EQUS "MLEN"
 1170 .PLEN_Chunk:EQUS "PLEN"
 1180 .SEQU_Chunk:EQUS "SEQU"
 1190 .PNUM_Chunk:EQUS "PNUM"
 1200 .PATT_Chunk:EQUS "PATT"
 1210 .SAMP_Chunk:EQUS "SAMP"
 1220 
 1230 ; *-----------------------------------------------------*
 1240 ; *             SOUND BUFFER FILL ROUTINES              *
 1250 ; *-----------------------------------------------------*
 1260 ; *  R9 ===> Tracker Infos Block (32 Byte per channel)  *
 1270 ; *     [00-03] ( R0 ) Phase Accumulator                *
 1280 ; *     [04-07] ( R1 ) Phase Increment (Cf. Frequency)  *
 1290 ; *     [08-11] ( R2 ) Repeat Offset                    *
 1300 ; *     [12-15] ( R3 ) Sample Length (or Repeat Length) *
 1310 ; *     [16-19] ( R4 ) Sample Address                   *
 1320 ; *     [20-23] ( R5 ) Sample Volume (255-Volume)       *
 1330 ; *     [24-27] ( R6 ) Fill Status (0=Zeros 1=Samples)  *
 1340 ; *     [.....] (....) Others infos for effects         *
 1350 ; *-----------------------------------------------------*
 1360 ; *  R10 = DMA Buffer limits (+1)                       *
 1370 ; *  R11 = DMA Buffer Interleave Increment (1-8)        *
 1380 ; *  R12 = DMA Buffer base pointer (+R11)               *
 1390 ; *-----------------------------------------------------*
 1400 
 1410 .Fill_Sound_Buffer
 1420 ADR   R9,Voices_Infos_Block
 1430 ADD   R9,R9,R7,LSL#5
 1440 LDMIA R9,{R0-R6}
 1450 
 1460 CMP   R6,#0
 1470 BEQ   Clear_Fill
 1480 .Fill_Loop
 1490 ]
 1500 FOR Plop%=1 TO 8
 1510 [OPT Pass%
 1520 LDRB  R8,[R4,R0,LSR#16]
 1530 SUBS  R8,R8,R5
 1540 MOVMI R8,#0
 1550 STRB  R8,[R12],R11
 1560 ADD   R0,R0,R1
 1570 ]
 1580 NEXT
 1590 [OPT Pass%
 1600 CMP   R3,R0,LSR#16          ; End of sample ?
 1610 BGE   Check_Buffer_End
 1620 MOVS  R0,R2,LSL#16          ; Yes => R0=Repeat Offset
 1630 BEQ   Clear_Fill            ; If no repeat then fill buffer with zeros
 1640 .Check_Buffer_End
 1650 CMP   R12,R10
 1660 BLT   Fill_Loop
 1670 STMIA R9,{R0-R1}
 1680 MOV   R0,#%00001000
 1690 LDMFD R13!,{PC}
 1700 
 1710 .Clear_Fill
 1720 MOV   R5,#0
 1730 STR   R5,[R9,#24]
 1740 .Clear_Fill_Loop
 1750 STRB  R5,[R12],R11
 1760 CMP   R12,R10
 1770 BLT   Clear_Fill_Loop
 1780 MOV   R0,#%00001000
 1790 LDMFD R13!,{PC}
 1800 
 1810 .Voices_Infos_Block
 1820 ]
 1830 FOR BufBlk%=1 TO 64
 1840 [OPT Pass%
 1850 EQUD 0
 1860 ]
 1870 NEXT
 1880 [OPT Pass%
 1890 
 1900 .Trk_Base
 1910 EQUD  0                  ; Music Base Address
 1920 .Trk_Infos
 1930 EQUD  0                  ; Position Counter (In Sequence)
 1940 EQUD  0                  ; Music Length
 1950 EQUD  0                  ; Position Counter (In Pattern)
 1960 EQUD  0                  ; => on Patterns Length Table
 1970 EQUD  0                  ; => on Sequence Base Address
 1980 EQUD  0                  ; => on Patterns Table (up to 64 patterns)
 1990 .Trk_Voices
 2000 EQUD  0                  ; Voices Number
 2010 .Trk_Counter
 2020 EQUD 5
 2030 .Trk_Speed
 2040 EQUD 6
 2050 .Trk_Samples
 2060 ]
 2070 P%+=36*4
 2080 [OPT Pass%
 2090 .Trk_Periods
 2100 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2110 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2120 .Trk_Pattern_Line
 2130 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2140 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 2150 
 2160 .Get_Infos_Block
 2170 ADR  R7,Voices_Infos_Block
 2180 MOV  PC,R14
 2190 
 2200 ; *-----------------------------------------*
 2210 ; *                                         *
 2220 ; *  Sous-Programme a appeler a chaque VBL  *
 2230 ; *                                         *
 2240 ; *-----------------------------------------*
 2250 .wo:DCD0
 2260 
 2270 .soundrep
 2280 STMFD R13!,{R0-R12,R14}
 2290 ADR12,wo
 2300 LDR   R0,Trk_Counter
 2310 LDR   R1,Trk_Speed
 2320 ADD   R0,R0,#1
 2330 CMP   R0,R1
 2340 MOVGE R0,#0
 2350 STR   R0,Trk_Counter
 2360 BEQ   Trk_Player
 2370 BNE   Trk_Effects
 2380 
 2390 ; *--------------------------------------------*
 2400 ; *  Routine principale de lecture partition   *
 2410 ; *--------------------------------------------*
 2420 
 2430 .Trk_Player
 2440 ADR   R0,Trk_Infos
 2450 LDMIA R0,{R1-R6,R11}
 2460 LDRB  R7,[R5,R1]             ; R7 = Pattern number
 2470 LDR   R12,[R6,R7,LSL#2]      ; R12 => Current pattern
 2480 MOV   R10,R11,LSL#2          ; R10=R11*4 = Pattern Line Length
 2490 MLA   R12,R3,R10,R12         ; R12 => Current pattern line
 2500 LDRB  R7,[R4,R7]             ; R7 = Pattern Length (01-64)
 2510 ADD   R3,R3,#1
 2520 CMP   R3,R7                  ; End of Pattern ?
 2530 BLT   Write_Position
 2540 MOV   R3,#0
 2550 ADD   R1,R1,#1               ; Next position in Sequence Table
 2560 CMP   R1,R2                  ; Last Position in Sequence Table ?
 2570 MOVGE R1,#0                  ; If Yes, Clear Counter.
 2580 .Write_Position
 2590 STMIA R0,{R1-R3}             ; Save new position
 2600 
 2610 ADR   R2,Trk_Pattern_Line
 2620 LDMIA R12,{R7-R10}
 2630 STMIA R2,{R7-R10}
 2640 ADR   R7,Voices_Infos_Block
 2650 LDR   R11,Trk_Voices
 2660 BL    Get_Frequence_Table   ; Return R8 => 'Frequence' Table
 2670 MOV   R9,#0
 2680 .Trk_VoiceLoop
 2690 LDR   R5,[R12],#4           ; R5=Note+Instrument
 2700 AND   R2,R5,#&FF0000
 2710 MOV   R2,R2,LSR#16          ; R2=Sample number (01-36)=(0-Z)
 2720 SUBS  R2,R2,#1
 2730 BLT   NextOne
 2740 BL    Get_New_Sample        ; Normal case = N-O S000...
 2750 MOVS  R4,R5,LSR#24          ; R4=Note number  (01-36)
 2760 BLGT  Get_New_Note          ; ... Get Sample & Note
 2770 .NextOne
 2780 BL    Trk_Effects2
 2790 ADD   R7,R7,#32
 2800 ADD   R9,R9,#1
 2810 CMP   R9,R11
 2820 BLT   Trk_VoiceLoop
 2830 
 2840 .EndOfPlay
 2850 LDMFD R13!,{R0-R12,PC}
 2860 
 2870 .Get_New_Note
 2880 STMFD R13!,{R12,R14}
 2890 BL    Get_Periods_Adr
 2900 SUB   R3,R4,#1
 2910 LDR   R3,[R12,R3,LSL#2]
 2920 STR   R3,[R7,#28]            ; Save period for portamento...
 2930 ADR   R1,Trk_Periods
 2940 STR   R3,[R1,R9,LSL#2]       ; ...and for arpeggio
 2950 LDR   R3,[R8,R3,LSL#2]       ; Get phase increment
 2960 STR   R3,[R7,#4]             ; & Save it in voices infos block
 2970 MOV   R1,#0
 2980 STR   R1,[R7,#0]             ; Clear phase accumulator
 2990 LDMFD R13!,{R12,PC}^
 3000 
 3010 .Get_New_Sample
 3020 STMFD R13!,{R4,R12,R14}
 3030 ADR   R3,Trk_Samples
 3040 LDR   R3,[R3,R2,LSL#2]       ; R3 ===> Sample actuel
 3050 ADD   R4,R3,#60              ; R4 ===> Debut echantillons
 3060 STR   R4,[R7,#16]
 3070 MOV   R1,#1
 3080 STR   R1,[R7,#24]            ; R2 = Flag Sample On
 3090 
 3100 ; Set Volume
 3110 
 3120 LDR   R1,[R3,#16+28]         ; R1 = Volume instrument
 3130 SUBS  R4,R1,#68
 3140 MOVLT R4,#0
 3150 MOV   R4,R4,LSR#2
 3160 LDR4,voler:CMP1,4:MOVPL1,4:\************
 3170 RSB   R1,R1,#255
 3180 STR   R1,[R7,#20]
 3190 
 3200 ; Set Volume Command
 3210 
 3220 AND   R4,R5,#&FF00
 3230 CMP   R4,#&1F00
 3240 ANDEQ R1,R5,#&FF
 3250 RSBEQ R1,R1,#&FF
 3260 STREQ R1,[R7,#20]
 3270 
 3280 ; Get & Save samples infos
 3290 
 3300 LDR   R1,[R3,#40+28]            ; R1 = Repeat Offset
 3310 LDR   R4,[R3,#52+28]            ; R4 = Repeat Length
 3320 CMP   R4,#2
 3330 ADDNE R4,R4,R1
 3340 LDREQ R4,[R3,#28+28]            ; R4 = Sample Length
 3350 STR   R4,[R7,#12]
 3360 ADDNE R1,R1,#1
 3370 STR   R1,[R7,#8]                ; Sauve Repeat Offset
 3380 LDMFD R13!,{R4,R12,PC}^
 3390 
 3400 ; *----------------------------*
 3410 ; *      Effects Checking #1   *
 3420 ; *----------------------------*
 3430 ; *  'E'  = Set Stereo         *
 3440 ; *  'J'  = Position Jump      *
 3450 ; *  'V'  = Set Volume         *
 3460 ; *  'B'  = Pattern Break      *
 3470 ; *  'S'  = Set Speed          *
 3480 ; *----------------------------*
 3490 
 3500 .Trk_Effects2
 3510 AND   R4,R5,#&FF00
 3520 
 3530 ; Set Volume ('V')
 3540 
 3550 CMP   R4,#&1F00
 3560 BNE   No_Set_Volume
 3570 AND   R1,R5,#&FF
 3580 RSB   R1,R1,#&FF
 3590 STR   R1,[R7,#20]
 3600 MOV   PC,R14
 3610 .No_Set_Volume
 3620 
 3630 ; Set Speed  ('S')
 3640 
 3650 CMP   R4,#&1C00
 3660 BNE   No_Set_Speed
 3670 ANDS  R1,R5,#&0F
 3680 STRNE R1,Trk_Speed
 3690 MOV   PC,R14
 3700 .No_Set_Speed
 3710 
 3720 ; Pattern Break  ('B')
 3730 
 3740 CMP   R4,#&D00
 3750 BNE   No_Pattern_Break
 3760 ADR   R0,Trk_Infos
 3770 LDMIA R0,{R1-R3}
 3780 ADD   R1,R1,#1                      ; Position = Position + 1
 3790 CMP   R1,R2
 3800 MOVEQ R1,#0
 3810 MOV   R3,#0                         ; Au debut de la prochaine pattern
 3820 STMIA R0,{R1-R3}
 3830 MOV   PC,R14
 3840 .No_Pattern_Break
 3850 
 3860 ; Position Jump ('J')
 3870 
 3880 CMP   R4,#&1300
 3890 BNE   No_Position_Jump
 3900 AND   R1,R5,#&FF
 3910 SUBS  R1,R1,#1
 3920 MOVLT R1,#0
 3930 STR   R1,Trk_Infos
 3940 MOV   PC,R14
 3950 .No_Position_Jump
 3960 
 3970 CMP   R4,#&1300
 3980 BNE   No_Position_Jump
 3990 ADR   R0,Trk_Infos
 4000 AND   R1,R5,#&7F
 4010 STR   R1,[R0]
 4020 MOV   R1,#0
 4030 STR   R1,[R0,#8]
 4040 MOV   PC,R14
 4050 .No_Position_Jump
 4060 
 4070 CMP   R4,#&1500
 4080 BNE   No_Line_Jump
 4090 AND   R1,R5,#&F
 4100 MOV   R2,R5,LSR#4
 4110 ANDS  R2,R2,#&F
 4120 MOVGT R3,#10
 4130 MLAGT R1,R2,R3,R1
 4140 CMP   R1,#63
 4150 ADRLE R0,Trk_Infos
 4160 STRLE R1,[R0,#8]
 4170 MOV   PC,R14
 4180 .No_Line_Jump
 4190 
 4200 CMP   R4,#&E00
 4210 BNE   No_Set_Stereo
 4220 ADR   R10,Stereo_Table
 4230 ANDS  R2,R5,#&0F          ; R2 = Stereo position (1-7)
 4240 MOVEQ PC,R14
 4250 CMP   R2,#7
 4260 MOVGT PC,R14
 4270 SUB   R2,R2,#1
 4280 LDR   R1,[R10,R2,LSL#2]
 4290 ADD   R0,R9,#1            ; R0 = Voice Number
 4300 SWI   "Sound_Stereo"
 4310 .No_Set_Stereo
 4320 MOV   PC,R14
 4330 
 4340 ; *---------------------------*
 4350 ; *    Effects Checking #2    *
 4360 ; *---------------------------*
 4370 ; * '0'  = Arpeggio           *
 4380 ; * '1'  = Portamento Up      *
 4390 ; * '2'  = Portamento Down    *
 4400 ; * 'G'  = Slide Volume Up    *
 4410 ; * 'H'  = Slide Volume Down  *
 4420 ; *---------------------------*
 4430 
 4440 .Trk_Effects
 4450 ADR   R9,Trk_Pattern_Line
 4460 ADR   R10,Trk_Periods
 4470 LDR   R11,Trk_Voices       ; R11 = Voices Number
 4480 BL    Get_Frequence_Table  ; R8 => Frequence Table
 4490 BL    Get_Infos_Block      ; R7 => Infos Block (32 Byte / Channel)
 4500 MOV   R2,#0
 4510 .CheckEffectsLoop
 4520 LDR   R1,[R9,R2,LSL#2]
 4530 AND   R3,R1,#&00FF         ; R3 = Effect Data
 4540 MOV   R1,R1,LSR#8
 4550 AND   R1,R1,#&FF           ; R1 = Effect Type
 4560 
 4570 CMP   R1,#&10
 4580 BNE   No_Slide_Vol_Up
 4590 AND   R3,R3,#&FF
 4600 ADD   R4,R7,R2,LSL#5
 4610 LDR   R5,[R4,#20]           ; R5=255-Volume
 4620 RSB   R5,R5,#255
 4630 ADD   R5,R5,R3
 4640 CMP   R5,#&FF
 4650 MOVGT R5,#&FF
 4660 RSB   R5,R5,#255
 4670 STR   R5,[R4,#20]
 4680 B     CheckNextVox
 4690 .No_Slide_Vol_Up
 4700 
 4710 CMP   R1,#&11
 4720 BNE   No_Slide_Vol_Down
 4730 AND   R3,R3,#&FF
 4740 ADD   R4,R7,R2,LSL#5
 4750 LDR   R5,[R4,#20]         ; R5=255-Volume
 4760 RSB   R5,R5,#255
 4770 SUBS  R5,R5,R3
 4780 MOVLT R5,#0
 4790 RSB   R5,R5,#255
 4800 STR   R5,[R4,#20]
 4810 B     CheckNextVox
 4820 .No_Slide_Vol_Down
 4830 
 4840 CMP   R1,#1
 4850 BNE   NoPortUp
 4860 ADD   R4,R7,R2,LSL#5
 4870 LDR   R5,[R4,#28]         ; R5=Actual Period
 4880 SUB   R5,R5,R3
 4890 CMP   R5,#&50
 4900 MOVLT R5,#&50
 4910 STR   R5,[R4,#28]
 4920 LDR   R5,[R8,R5,LSL#2]
 4930 STR   R5,[R4,#4]
 4940 B     CheckNextVox
 4950 .NoPortUp
 4960 
 4970 CMP   R1,#2
 4980 BNE   NoPortDown
 4990 ADD   R4,R7,R2,LSL#5
 5000 LDR   R5,[R4,#28]         ; Hauteur Note Actuelle
 5010 ADD   R5,R5,R3
 5020 CMP   R5,#&3F0
 5030 MOVGT R5,#&3F0
 5040 STR   R5,[R4,#28]
 5050 LDR   R5,[R8,R5,LSL#2]    ; Get phase increment...
 5060 STR   R5,[R4,#4]          ; ...Save it
 5070 B     CheckNextVox
 5080 .NoPortDown
 5090 
 5100 CMP   R1,#0
 5110 BLEQ  Trk_Arpeggio
 5120 
 5130 .CheckNextVox
 5140 ADD   R2,R2,#1            ; Next Voice
 5150 CMP   R2,R11              ; Last Voice ?
 5160 BNE   CheckEffectsLoop
 5170 LDMFD R13!,{R0-R12,PC}
 5180 
 5190 .Trk_Arpeggio
 5200 STMFD R13!,{R14}
 5210 CMP   R3,#0
 5220 LDMEQFD R13!,{PC}
 5230 LDR   R0,Trk_Counter
 5240 CMP   R0,#1
 5250 BEQ   Arp_Loop2
 5260 CMP   R0,#2
 5270 BEQ   Arp_Loop3
 5280 CMP   R0,#3
 5290 BEQ   Arp_Loop4
 5300 CMP   R0,#4
 5310 BEQ   Arp_Loop2
 5320 CMP   R0,#5
 5330 BEQ   Arp_Loop3
 5340 LDMFD R13!,{PC}
 5350 
 5360 .Arp_Loop2
 5370 MOV   R0,R3,LSR#4        ; R0=First nibble, then add it to current tone
 5380 B     Arp_Cont
 5390 .Arp_Loop3
 5400 AND   R0,R3,#&0F         ; R0=Second nibble, then add it to current tone
 5410 B     Arp_Cont
 5420 .Arp_Loop4
 5430 LDR   R3,[R10,R2,LSL#2]  ; Play current tone
 5440 B     Arp_EndPart
 5450 .Arp_Cont
 5460 BL    Get_Periods_Adr
 5470 LDR   R1,[R10,R2,LSL#2]
 5480 ADD   R4,R12,#36*4
 5490 .Arp_Loop5
 5500 LDR   R3,[R12,R0,LSL#2]
 5510 LDR   R6,[R12],#4
 5520 CMP   R6,R1
 5530 BEQ   Arp_EndPart
 5540 B     Arp_Loop5
 5550 
 5560 .Arp_EndPart
 5570 ADD   R12,R12,R0,LSL#2
 5580 CMP   R12,R4
 5590 LDMGTFD R13!,{PC}
 5600 ADD   R4,R7,R2,LSL#5
 5610 CMP   R3,#0
 5620 LDMEQFD R13!,{PC}
 5630 LDR   R5,[R8,R3,LSL#2]         ; Get phase increment...
 5640 STR   R5,[R4,#4]               ; ...Save it in Voices Infos_Block
 5650 .End_Effect
 5660 LDMFD R13!,{PC}
 5670 
 5680 .Stereo_Table
 5690 EQUD -127:EQUD -70:EQUD -40:EQUD -16
 5700 EQUD   40:EQUD  70:EQUD 127
 5710 
 5720 .Voice_Control_Block
 5730 B Fill_Sound_Buffer
 5740 B Fill_Sound_Buffer
 5750 B Fill_Sound_Buffer
 5760 LDMFD R13!,{PC}
 5770 LDMFD R13!,{PC}
 5780 LDMFD R13!,{PC}
 5790 LDMFD R13!,{PC}
 5800 EQUD Voice_Name-Voice_Control_Block
 5810  
 5820 .Voice_Name
 5830 EQUS "Tracker":EQUB 0:ALIGN
 5840 
 5850 ; *--------------------------------*
 5860 ; * Initialisation du Sound System *
 5870 ; *--------------------------------*
 5880 
 5890 .Init_Sound_System
 5900 STMFD R13!,{R0-R12,R14}
 5910 LDR   R12,Trk_Voices
 5920 
 5930 ADR   R0,Voice_Control_Block
 5940 MOV   R1,#0
 5950 SWI   "Sound_InstallVoice"
 5960 STR   R1,Old_Voice_Slot
 5970 
 5980 MOV   R10,#1
 5990 ADR   R9,OldVoices
 6000 SUB   R9,R9,#4
 6010 .Voices_Exterminator
 6020 MOV   R0,R10
 6030 MOV   R1,#0
 6040 SWI   "Sound_AttachVoice"
 6050 STR   R1,[R9,R10,LSL#2]
 6060 ADD   R10,R10,#1
 6070 CMP   R10,#8
 6080 BLE   Voices_Exterminator
 6090 
 6100 MOV   R10,#1
 6110 .InitAllVoices
 6120 MOV   R0,R10
 6130 ADR   R1,Voice_Name
 6140 SWI   "Sound_AttachNamedVoice"
 6150 ADD   R10,R10,#1
 6160 CMP   R10,R12
 6170 BLE   InitAllVoices
 6180 
 6190 ; *-------------------------*
 6200 ; *  Init stereo positions  *
 6210 ; *-------------------------*
 6220 
 6230 ADR   R10,Stereo_Table
 6240 MOV   R9,#1
 6250 .Set_Stereo_Loop
 6260 MOV   R0,R9
 6270 LDRB  R5,[R11],#1
 6280 SUBS  R5,R5,#1
 6290 MOVLT R5,#0
 6300 LDR   R1,[R10,R5,LSL#2]
 6310 SWI   "Sound_Stereo"
 6320 ADD   R9,R9,#1
 6330 CMP   R9,R12
 6340 BLE   Set_Stereo_Loop
 6350 
 6360 MOV   R0,R12                 ; Voices number
 6370 MOV   R1,#Sound_Buffer       ; Buffer length in byte per channel
 6380 MOV   R2,#Sample_Rate        ; Sample Rate (34us = 29.411 Khz)
 6390 MOV   R3,#0
 6400 MOV   R4,#0
 6410 SWI   "Sound_Configure"
 6420 ADR   R9,OldConfigure
 6430 STMIA R9,{R0-R4}
 6440 
 6450 MOV   R8,R12
 6460 .SoundAllVoices
 6470 MOV   R0,R8
 6480 MVN   R1,#20
 6490 MOV   R2,#&F0
 6500 MOV   R3,#&FF
 6510 SWI   "Sound_Control"
 6520 SUBS  R8,R8,#1
 6530 BGT   SoundAllVoices
 6540 LDMFD R13!,{R0-R12,PC}^
 6550 
 6560 .OldVoices
 6570 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6580 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6590 .OldConfigure
 6600 EQUD 0:EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6610 
 6620 ; *--------------------------*
 6630 ; *  Sortie du Sound System  *
 6640 ; *--------------------------*
 6650 
 6660 .Trk_End
 6670 STMFD R13!,{R0-R12,R14}
 6680 MOV   R0,#0
 6690 LDR   R1,Old_Voice_Slot
 6700 SWI   "Sound_RemoveVoice"
 6710 
 6720 LDR   R12,Trk_Voices
 6730 MOV   R10,#1
 6740 ADR   R9,OldVoices
 6750 SUB   R9,R9,#4
 6760 .Detach_Trk_Voices
 6770 MOV   R0,R10
 6780 LDR   R1,[R9,R10,LSL#2]
 6790 SWI   "Sound_AttachVoice"
 6800 ADD   R10,R10,#1
 6810 CMP   R10,R12
 6820 BLE   Detach_Trk_Voices
 6830 
 6840 ADR   R9,OldConfigure
 6850 LDMIA R9,{R0-R4}
 6860 SWI   "Sound_Configure"
 6870 
 6880 LDMFD R13!,{R0-R12,PC}^
 6890 
 6900 .Old_Voice_Slot
 6910 EQUD 0
 6920 .Get_Periods_Adr
 6930 ADR   R12,Trk_Periods_List
 6940 MOV   PC,R14
 6950 .Trk_Periods_List
 6960 EQUD &0358:EQUD &0328:EQUD &02FA:EQUD &02D0
 6970 EQUD &02A6:EQUD &0280:EQUD &025C:EQUD &023A
 6980 EQUD &021A:EQUD &01FC:EQUD &01E0:EQUD &01C5
 6990 EQUD &01AC:EQUD &0194:EQUD &017D:EQUD &0168
 7000 EQUD &0153:EQUD &0140:EQUD &012E:EQUD &011D
 7010 EQUD &010D:EQUD &00FE:EQUD &00F0:EQUD &00E2
 7020 EQUD &00D6:EQUD &00CA:EQUD &00BE:EQUD &00B4
 7030 EQUD &00AA:EQUD &00A0:EQUD &0097:EQUD &008F
 7040 EQUD &0087:EQUD &007F:EQUD &0078:EQUD &0071
 7050 
 7060 ; *--------------------------------------------------*
 7070 ; *    Locate a TFF (Tracker File Format !) Chunk    *
 7080 ; *--------------------------------------------------*
 7090 ; *  Entry parameters =                              *
 7100 ; *  R0 => Previous Chunk or Base Address            *
 7110 ; *  R4 =  Chunck name                               *
 7120 ; *  R9 => Enf of File Address                       *
 7130 ; *--------------------------------------------------*
 7140 
 7150 .Search_TFF
 7160 LDMIA R0!,{R2-R3}
 7170 CMP   R2,R4
 7180 ADDNE R0,R0,R3
 7190 MOVEQ PC,R14
 7200 CMP   R0,R9             ; End Of File ?
 7210 MOVGE PC,R14            ; Should display an error here (!)
 7220 B     Search_TFF
 7230 .Get_Patterns_Table
 7240 ADR   R11,Patterns_Table
 7250 MOV   PC,R14
 7260 
 7270 .Patterns_Table
 7280 ]:P%+=256:[OPT Pass%
 7290 
 7300 .Get_Frequence_Table
 7310 ADR   R8,Frequence_Table1    ; R12 => Voice Table For 1 & 2 Channels
 7320 CMP   R11,#3
 7330 ADDGE R8,R8,#4096            ; R12 => Voice Table For 3 & 4 Channels
 7340 CMP   R11,#5
 7350 ADDGE R8,R8,#4096            ; R12 => Voice Table For 5 - 8 Channels
 7360 MOV   PC,R14
 7370 
 7380 .Frequence_Table1
 7390 ]:P%+=4096:[OPT Pass%
 7400 .Frequence_Table2
 7410 ]:P%+=4096:[OPT Pass%
 7420 .Frequence_Table3
 7430 ]:P%+=4096:[OPT Pass%
 7440 ]
 7450 
 7460 REM 3513207
 7470 FOR Periods%=1 TO 1016
 7480 Frequence_Table1!(Periods%*4)=((3575872/Periods%)/(1000000/37))*60000
 7490 NEXT
 7500 
 7510 REM 3461542
 7520 FOR Periods%=1 TO 1016
 7530 Frequence_Table2!(Periods%*4)=((3575872/Periods%)/(1000000/34))*60000
 7540 NEXT
 7550 
 7560 REM 2996559
 7570 FOR Periods%=1 TO 1016
 7580 Frequence_Table3!(Periods%*4)=((3575872/Periods%)/(1000000/26))*60000
 7590 
 7600 =0
