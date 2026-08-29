   10 REM>TrackerFN4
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
 2290 LDR0,mymusicctr:MOVS0,0:BEQ mymusicnom
 2300 .mymusicrlp
 2310 ADR12,wo
 2320 LDR   R0,Trk_Counter
 2330 LDR   R1,Trk_Speed
 2340 ADD   R0,R0,#1
 2350 CMP   R0,R1
 2360 MOVGE R0,#0
 2370 STR   R0,Trk_Counter
 2380 BEQ   Trk_Player
 2390 BNE   Trk_Effects
 2400 
 2410 ; *--------------------------------------------*
 2420 ; *  Routine principale de lecture partition   *
 2430 ; *--------------------------------------------*
 2440 
 2450 .Trk_Player
 2460 ADR   R0,Trk_Infos
 2470 LDMIA R0,{R1-R6,R11}
 2480 LDRB  R7,[R5,R1]             ; R7 = Pattern number
 2490 LDR   R12,[R6,R7,LSL#2]      ; R12 => Current pattern
 2500 MOV   R10,R11,LSL#2          ; R10=R11*4 = Pattern Line Length
 2510 MLA   R12,R3,R10,R12         ; R12 => Current pattern line
 2520 LDRB  R7,[R4,R7]             ; R7 = Pattern Length (01-64)
 2530 ADD   R3,R3,#1
 2540 CMP   R3,R7                  ; End of Pattern ?
 2550 BLT   Write_Position
 2560 MOV   R3,#0
 2570 ADD   R1,R1,#1               ; Next position in Sequence Table
 2580 CMP   R1,R2                  ; Last Position in Sequence Table ?
 2590 MOVGE R1,#0                  ; If Yes, Clear Counter.
 2600 .Write_Position
 2610 STMIA R0,{R1-R3}             ; Save new position
 2620 
 2630 ADR   R2,Trk_Pattern_Line
 2640 LDMIA R12,{R7-R10}
 2650 STMIA R2,{R7-R10}
 2660 ADR   R7,Voices_Infos_Block
 2670 LDR   R11,Trk_Voices
 2680 BL    Get_Frequence_Table   ; Return R8 => 'Frequence' Table
 2690 MOV   R9,#0
 2700 .Trk_VoiceLoop
 2710 LDR   R5,[R12],#4           ; R5=Note+Instrument
 2720 AND   R2,R5,#&FF0000
 2730 MOV   R2,R2,LSR#16          ; R2=Sample number (01-36)=(0-Z)
 2740 SUBS  R2,R2,#1
 2750 BLT   NextOne
 2760 BL    Get_New_Sample        ; Normal case = N-O S000...
 2770 MOVS  R4,R5,LSR#24          ; R4=Note number  (01-36)
 2780 BLGT  Get_New_Note          ; ... Get Sample & Note
 2790 .NextOne
 2800 BL    Trk_Effects2
 2810 ADD   R7,R7,#32
 2820 ADD   R9,R9,#1
 2830 CMP   R9,R11
 2840 BLT   Trk_VoiceLoop
 2850 
 2860 .EndOfPlay
 2870 LDR0,mymusicctr:SUBS0,0,#1:STR0,mymusicctr:BNE mymusicrlp
 2880 .mymusicnom
 2890 LDMFD R13!,{R0-R12,PC}
 2900 .mymusicctr:DCD0
 2910 
 2920 .Get_New_Note
 2930 STMFD R13!,{R12,R14}
 2940 BL    Get_Periods_Adr
 2950 SUB   R3,R4,#1
 2960 LDR   R3,[R12,R3,LSL#2]
 2970 STR   R3,[R7,#28]            ; Save period for portamento...
 2980 ADR   R1,Trk_Periods
 2990 STR   R3,[R1,R9,LSL#2]       ; ...and for arpeggio
 3000 LDR   R3,[R8,R3,LSL#2]       ; Get phase increment
 3010 STR   R3,[R7,#4]             ; & Save it in voices infos block
 3020 MOV   R1,#0
 3030 STR   R1,[R7,#0]             ; Clear phase accumulator
 3040 LDMFD R13!,{R12,PC}^
 3050 
 3060 .Get_New_Sample
 3070 STMFD R13!,{R4,R12,R14}
 3080 ADR   R3,Trk_Samples
 3090 LDR   R3,[R3,R2,LSL#2]       ; R3 ===> Sample actuel
 3100 ADD   R4,R3,#60              ; R4 ===> Debut echantillons
 3110 STR   R4,[R7,#16]
 3120 MOV   R1,#1
 3130 STR   R1,[R7,#24]            ; R2 = Flag Sample On
 3140 
 3150 ; Set Volume
 3160 
 3170 LDR   R1,[R3,#16+28]         ; R1 = Volume instrument
 3180 SUBS  R4,R1,#68
 3190 MOVLT R4,#0
 3200 MOV   R4,R4,LSR#2
 3210 LDR4,voler:CMP1,4:MOVPL1,4:\************
 3220 RSB   R1,R1,#255
 3230 STR   R1,[R7,#20]
 3240 
 3250 ; Set Volume Command
 3260 
 3270 AND   R4,R5,#&FF00
 3280 CMP   R4,#&1F00
 3290 ANDEQ R1,R5,#&FF
 3300 RSBEQ R1,R1,#&FF
 3310 STREQ R1,[R7,#20]
 3320 
 3330 ; Get & Save samples infos
 3340 
 3350 LDR   R1,[R3,#40+28]            ; R1 = Repeat Offset
 3360 LDR   R4,[R3,#52+28]            ; R4 = Repeat Length
 3370 CMP   R4,#2
 3380 ADDNE R4,R4,R1
 3390 LDREQ R4,[R3,#28+28]            ; R4 = Sample Length
 3400 STR   R4,[R7,#12]
 3410 ADDNE R1,R1,#1
 3420 STR   R1,[R7,#8]                ; Sauve Repeat Offset
 3430 LDMFD R13!,{R4,R12,PC}^
 3440 
 3450 ; *----------------------------*
 3460 ; *      Effects Checking #1   *
 3470 ; *----------------------------*
 3480 ; *  'E'  = Set Stereo         *
 3490 ; *  'J'  = Position Jump      *
 3500 ; *  'V'  = Set Volume         *
 3510 ; *  'B'  = Pattern Break      *
 3520 ; *  'S'  = Set Speed          *
 3530 ; *----------------------------*
 3540 
 3550 .Trk_Effects2
 3560 AND   R4,R5,#&FF00
 3570 
 3580 ; Set Volume ('V')
 3590 
 3600 CMP   R4,#&1F00
 3610 BNE   No_Set_Volume
 3620 AND   R1,R5,#&FF
 3630 RSB   R1,R1,#&FF
 3640 STR   R1,[R7,#20]
 3650 MOV   PC,R14
 3660 .No_Set_Volume
 3670 
 3680 ; Set Speed  ('S')
 3690 
 3700 CMP   R4,#&1C00
 3710 BNE   No_Set_Speed
 3720 ANDS  R1,R5,#&0F
 3730 STRNE R1,Trk_Speed
 3740 MOV   PC,R14
 3750 .No_Set_Speed
 3760 
 3770 ; Pattern Break  ('B')
 3780 
 3790 CMP   R4,#&D00
 3800 BNE   No_Pattern_Break
 3810 ADR   R0,Trk_Infos
 3820 LDMIA R0,{R1-R3}
 3830 ADD   R1,R1,#1                      ; Position = Position + 1
 3840 CMP   R1,R2
 3850 MOVEQ R1,#0
 3860 MOV   R3,#0                         ; Au debut de la prochaine pattern
 3870 STMIA R0,{R1-R3}
 3880 MOV   PC,R14
 3890 .No_Pattern_Break
 3900 
 3910 ; Position Jump ('J')
 3920 
 3930 CMP   R4,#&1300
 3940 BNE   No_Position_Jump
 3950 AND   R1,R5,#&FF
 3960 SUBS  R1,R1,#1
 3970 MOVLT R1,#0
 3980 STR   R1,Trk_Infos
 3990 MOV   PC,R14
 4000 .No_Position_Jump
 4010 
 4020 CMP   R4,#&1300
 4030 BNE   No_Position_Jump
 4040 ADR   R0,Trk_Infos
 4050 AND   R1,R5,#&7F
 4060 STR   R1,[R0]
 4070 MOV   R1,#0
 4080 STR   R1,[R0,#8]
 4090 MOV   PC,R14
 4100 .No_Position_Jump
 4110 
 4120 CMP   R4,#&1500
 4130 BNE   No_Line_Jump
 4140 AND   R1,R5,#&F
 4150 MOV   R2,R5,LSR#4
 4160 ANDS  R2,R2,#&F
 4170 MOVGT R3,#10
 4180 MLAGT R1,R2,R3,R1
 4190 CMP   R1,#63
 4200 ADRLE R0,Trk_Infos
 4210 STRLE R1,[R0,#8]
 4220 MOV   PC,R14
 4230 .No_Line_Jump
 4240 
 4250 CMP   R4,#&E00
 4260 BNE   No_Set_Stereo
 4270 ADR   R10,Stereo_Table
 4280 ANDS  R2,R5,#&0F          ; R2 = Stereo position (1-7)
 4290 MOVEQ PC,R14
 4300 CMP   R2,#7
 4310 MOVGT PC,R14
 4320 SUB   R2,R2,#1
 4330 LDR   R1,[R10,R2,LSL#2]
 4340 ADD   R0,R9,#1            ; R0 = Voice Number
 4350 SWI   "Sound_Stereo"
 4360 .No_Set_Stereo
 4370 MOV   PC,R14
 4380 
 4390 ; *---------------------------*
 4400 ; *    Effects Checking #2    *
 4410 ; *---------------------------*
 4420 ; * '0'  = Arpeggio           *
 4430 ; * '1'  = Portamento Up      *
 4440 ; * '2'  = Portamento Down    *
 4450 ; * 'G'  = Slide Volume Up    *
 4460 ; * 'H'  = Slide Volume Down  *
 4470 ; *---------------------------*
 4480 
 4490 .Trk_Effects
 4500 ADR   R9,Trk_Pattern_Line
 4510 ADR   R10,Trk_Periods
 4520 LDR   R11,Trk_Voices       ; R11 = Voices Number
 4530 BL    Get_Frequence_Table  ; R8 => Frequence Table
 4540 BL    Get_Infos_Block      ; R7 => Infos Block (32 Byte / Channel)
 4550 MOV   R2,#0
 4560 .CheckEffectsLoop
 4570 LDR   R1,[R9,R2,LSL#2]
 4580 AND   R3,R1,#&00FF         ; R3 = Effect Data
 4590 MOV   R1,R1,LSR#8
 4600 AND   R1,R1,#&FF           ; R1 = Effect Type
 4610 
 4620 CMP   R1,#&10
 4630 BNE   No_Slide_Vol_Up
 4640 AND   R3,R3,#&FF
 4650 ADD   R4,R7,R2,LSL#5
 4660 LDR   R5,[R4,#20]           ; R5=255-Volume
 4670 RSB   R5,R5,#255
 4680 ADD   R5,R5,R3
 4690 CMP   R5,#&FF
 4700 MOVGT R5,#&FF
 4710 RSB   R5,R5,#255
 4720 STR   R5,[R4,#20]
 4730 B     CheckNextVox
 4740 .No_Slide_Vol_Up
 4750 
 4760 CMP   R1,#&11
 4770 BNE   No_Slide_Vol_Down
 4780 AND   R3,R3,#&FF
 4790 ADD   R4,R7,R2,LSL#5
 4800 LDR   R5,[R4,#20]         ; R5=255-Volume
 4810 RSB   R5,R5,#255
 4820 SUBS  R5,R5,R3
 4830 MOVLT R5,#0
 4840 RSB   R5,R5,#255
 4850 STR   R5,[R4,#20]
 4860 B     CheckNextVox
 4870 .No_Slide_Vol_Down
 4880 
 4890 CMP   R1,#1
 4900 BNE   NoPortUp
 4910 ADD   R4,R7,R2,LSL#5
 4920 LDR   R5,[R4,#28]         ; R5=Actual Period
 4930 SUB   R5,R5,R3
 4940 CMP   R5,#&50
 4950 MOVLT R5,#&50
 4960 STR   R5,[R4,#28]
 4970 LDR   R5,[R8,R5,LSL#2]
 4980 STR   R5,[R4,#4]
 4990 B     CheckNextVox
 5000 .NoPortUp
 5010 
 5020 CMP   R1,#2
 5030 BNE   NoPortDown
 5040 ADD   R4,R7,R2,LSL#5
 5050 LDR   R5,[R4,#28]         ; Hauteur Note Actuelle
 5060 ADD   R5,R5,R3
 5070 CMP   R5,#&3F0
 5080 MOVGT R5,#&3F0
 5090 STR   R5,[R4,#28]
 5100 LDR   R5,[R8,R5,LSL#2]    ; Get phase increment...
 5110 STR   R5,[R4,#4]          ; ...Save it
 5120 B     CheckNextVox
 5130 .NoPortDown
 5140 
 5150 CMP   R1,#0
 5160 BLEQ  Trk_Arpeggio
 5170 
 5180 .CheckNextVox
 5190 ADD   R2,R2,#1            ; Next Voice
 5200 CMP   R2,R11              ; Last Voice ?
 5210 BNE   CheckEffectsLoop
 5220 LDR0,mymusicctr:SUBS0,0,#1:STR0,mymusicctr:BNE mymusicrlp
 5230 LDMFD R13!,{R0-R12,PC}
 5240 
 5250 .Trk_Arpeggio
 5260 STMFD R13!,{R14}
 5270 CMP   R3,#0
 5280 LDMEQFD R13!,{PC}
 5290 LDR   R0,Trk_Counter
 5300 CMP   R0,#1
 5310 BEQ   Arp_Loop2
 5320 CMP   R0,#2
 5330 BEQ   Arp_Loop3
 5340 CMP   R0,#3
 5350 BEQ   Arp_Loop4
 5360 CMP   R0,#4
 5370 BEQ   Arp_Loop2
 5380 CMP   R0,#5
 5390 BEQ   Arp_Loop3
 5400 LDMFD R13!,{PC}
 5410 
 5420 .Arp_Loop2
 5430 MOV   R0,R3,LSR#4        ; R0=First nibble, then add it to current tone
 5440 B     Arp_Cont
 5450 .Arp_Loop3
 5460 AND   R0,R3,#&0F         ; R0=Second nibble, then add it to current tone
 5470 B     Arp_Cont
 5480 .Arp_Loop4
 5490 LDR   R3,[R10,R2,LSL#2]  ; Play current tone
 5500 B     Arp_EndPart
 5510 .Arp_Cont
 5520 BL    Get_Periods_Adr
 5530 LDR   R1,[R10,R2,LSL#2]
 5540 ADD   R4,R12,#36*4
 5550 .Arp_Loop5
 5560 LDR   R3,[R12,R0,LSL#2]
 5570 LDR   R6,[R12],#4
 5580 CMP   R6,R1
 5590 BEQ   Arp_EndPart
 5600 B     Arp_Loop5
 5610 
 5620 .Arp_EndPart
 5630 ADD   R12,R12,R0,LSL#2
 5640 CMP   R12,R4
 5650 LDMGTFD R13!,{PC}
 5660 ADD   R4,R7,R2,LSL#5
 5670 CMP   R3,#0
 5680 LDMEQFD R13!,{PC}
 5690 LDR   R5,[R8,R3,LSL#2]         ; Get phase increment...
 5700 STR   R5,[R4,#4]               ; ...Save it in Voices Infos_Block
 5710 .End_Effect
 5720 LDMFD R13!,{PC}
 5730 
 5740 .Stereo_Table
 5750 EQUD -127:EQUD -70:EQUD -40:EQUD -16
 5760 EQUD   40:EQUD  70:EQUD 127
 5770 
 5780 .Voice_Control_Block
 5790 B Fill_Sound_Buffer
 5800 B Fill_Sound_Buffer
 5810 B Fill_Sound_Buffer
 5820 LDMFD R13!,{PC}
 5830 LDMFD R13!,{PC}
 5840 LDMFD R13!,{PC}
 5850 LDMFD R13!,{PC}
 5860 EQUD Voice_Name-Voice_Control_Block
 5870  
 5880 .Voice_Name
 5890 EQUS "Tracker":EQUB 0:ALIGN
 5900 
 5910 ; *--------------------------------*
 5920 ; * Initialisation du Sound System *
 5930 ; *--------------------------------*
 5940 
 5950 .Init_Sound_System
 5960 STMFD R13!,{R0-R12,R14}
 5970 LDR   R12,Trk_Voices
 5980 
 5990 ADR   R0,Voice_Control_Block
 6000 MOV   R1,#0
 6010 SWI   "Sound_InstallVoice"
 6020 STR   R1,Old_Voice_Slot
 6030 
 6040 MOV   R10,#1
 6050 ADR   R9,OldVoices
 6060 SUB   R9,R9,#4
 6070 .Voices_Exterminator
 6080 MOV   R0,R10
 6090 MOV   R1,#0
 6100 SWI   "Sound_AttachVoice"
 6110 STR   R1,[R9,R10,LSL#2]
 6120 ADD   R10,R10,#1
 6130 CMP   R10,#8
 6140 BLE   Voices_Exterminator
 6150 
 6160 MOV   R10,#1
 6170 .InitAllVoices
 6180 MOV   R0,R10
 6190 ADR   R1,Voice_Name
 6200 SWI   "Sound_AttachNamedVoice"
 6210 ADD   R10,R10,#1
 6220 CMP   R10,R12
 6230 BLE   InitAllVoices
 6240 
 6250 ; *-------------------------*
 6260 ; *  Init stereo positions  *
 6270 ; *-------------------------*
 6280 
 6290 ADR   R10,Stereo_Table
 6300 MOV   R9,#1
 6310 .Set_Stereo_Loop
 6320 MOV   R0,R9
 6330 LDRB  R5,[R11],#1
 6340 SUBS  R5,R5,#1
 6350 MOVLT R5,#0
 6360 LDR   R1,[R10,R5,LSL#2]
 6370 SWI   "Sound_Stereo"
 6380 ADD   R9,R9,#1
 6390 CMP   R9,R12
 6400 BLE   Set_Stereo_Loop
 6410 
 6420 MOV   R0,R12                 ; Voices number
 6430 MOV   R1,#Sound_Buffer       ; Buffer length in byte per channel
 6440 MOV   R2,#Sample_Rate        ; Sample Rate (34us = 29.411 Khz)
 6450 MOV   R3,#0
 6460 MOV   R4,#0
 6470 SWI   "Sound_Configure"
 6480 ADR   R9,OldConfigure
 6490 STMIA R9,{R0-R4}
 6500 
 6510 MOV   R8,R12
 6520 .SoundAllVoices
 6530 MOV   R0,R8
 6540 MVN   R1,#20
 6550 MOV   R2,#&F0
 6560 MOV   R3,#&FF
 6570 SWI   "Sound_Control"
 6580 SUBS  R8,R8,#1
 6590 BGT   SoundAllVoices
 6600 LDMFD R13!,{R0-R12,PC}^
 6610 
 6620 .OldVoices
 6630 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6640 EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6650 .OldConfigure
 6660 EQUD 0:EQUD 0:EQUD 0:EQUD 0:EQUD 0
 6670 
 6680 ; *--------------------------*
 6690 ; *  Sortie du Sound System  *
 6700 ; *--------------------------*
 6710 
 6720 .Trk_End
 6730 STMFD R13!,{R0-R12,R14}
 6740 MOV   R0,#0
 6750 LDR   R1,Old_Voice_Slot
 6760 SWI   "Sound_RemoveVoice"
 6770 
 6780 LDR   R12,Trk_Voices
 6790 MOV   R10,#1
 6800 ADR   R9,OldVoices
 6810 SUB   R9,R9,#4
 6820 .Detach_Trk_Voices
 6830 MOV   R0,R10
 6840 LDR   R1,[R9,R10,LSL#2]
 6850 SWI   "Sound_AttachVoice"
 6860 ADD   R10,R10,#1
 6870 CMP   R10,R12
 6880 BLE   Detach_Trk_Voices
 6890 
 6900 ADR   R9,OldConfigure
 6910 LDMIA R9,{R0-R4}
 6920 SWI   "Sound_Configure"
 6930 
 6940 LDMFD R13!,{R0-R12,PC}^
 6950 
 6960 .Old_Voice_Slot
 6970 EQUD 0
 6980 .Get_Periods_Adr
 6990 ADR   R12,Trk_Periods_List
 7000 MOV   PC,R14
 7010 .Trk_Periods_List
 7020 EQUD &0358:EQUD &0328:EQUD &02FA:EQUD &02D0
 7030 EQUD &02A6:EQUD &0280:EQUD &025C:EQUD &023A
 7040 EQUD &021A:EQUD &01FC:EQUD &01E0:EQUD &01C5
 7050 EQUD &01AC:EQUD &0194:EQUD &017D:EQUD &0168
 7060 EQUD &0153:EQUD &0140:EQUD &012E:EQUD &011D
 7070 EQUD &010D:EQUD &00FE:EQUD &00F0:EQUD &00E2
 7080 EQUD &00D6:EQUD &00CA:EQUD &00BE:EQUD &00B4
 7090 EQUD &00AA:EQUD &00A0:EQUD &0097:EQUD &008F
 7100 EQUD &0087:EQUD &007F:EQUD &0078:EQUD &0071
 7110 
 7120 ; *--------------------------------------------------*
 7130 ; *    Locate a TFF (Tracker File Format !) Chunk    *
 7140 ; *--------------------------------------------------*
 7150 ; *  Entry parameters =                              *
 7160 ; *  R0 => Previous Chunk or Base Address            *
 7170 ; *  R4 =  Chunck name                               *
 7180 ; *  R9 => Enf of File Address                       *
 7190 ; *--------------------------------------------------*
 7200 
 7210 .Search_TFF
 7220 LDMIA R0!,{R2-R3}
 7230 CMP   R2,R4
 7240 ADDNE R0,R0,R3
 7250 MOVEQ PC,R14
 7260 CMP   R0,R9             ; End Of File ?
 7270 MOVGE PC,R14            ; Should display an error here (!)
 7280 B     Search_TFF
 7290 .Get_Patterns_Table
 7300 ADR   R11,Patterns_Table
 7310 MOV   PC,R14
 7320 
 7330 .Patterns_Table
 7340 ]:P%+=256:[OPT Pass%
 7350 
 7360 .Get_Frequence_Table
 7370 ADR   R8,Frequence_Table1    ; R12 => Voice Table For 1 & 2 Channels
 7380 CMP   R11,#3
 7390 ADDGE R8,R8,#4096            ; R12 => Voice Table For 3 & 4 Channels
 7400 CMP   R11,#5
 7410 ADDGE R8,R8,#4096            ; R12 => Voice Table For 5 - 8 Channels
 7420 MOV   PC,R14
 7430 
 7440 .Frequence_Table1
 7450 ]:P%+=4096:[OPT Pass%
 7460 .Frequence_Table2
 7470 ]:P%+=4096:[OPT Pass%
 7480 .Frequence_Table3
 7490 ]:P%+=4096:[OPT Pass%
 7500 ]
 7510 
 7520 REM 3513207
 7530 FOR Periods%=1 TO 1016
 7540 Frequence_Table1!(Periods%*4)=((3575872/Periods%)/(1000000/37))*60000
 7550 NEXT
 7560 
 7570 REM 3461542
 7580 FOR Periods%=1 TO 1016
 7590 Frequence_Table2!(Periods%*4)=((3575872/Periods%)/(1000000/34))*60000
 7600 NEXT
 7610 
 7620 REM 2996559
 7630 FOR Periods%=1 TO 1016
 7640 Frequence_Table3!(Periods%*4)=((3575872/Periods%)/(1000000/26))*60000
 7650 
 7660 =0
