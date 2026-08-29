   10 REM>Ghost
   20 LIBRARY("$.Library.LongUtils")
   30 X%=OPENIN("PICTODAT"):lenf=EXT#X%:CLOSE#0
   40 factor=32
   50 DIM code 600000
   60 FOR pass=0 TO 2 STEP 2
   70 P%=&28000
   80 [OPT pass
   90 B gost
  100 .scrswmode0:STMFD13!,{0-12,14}:LDR0,m0ofs+1:MOV1,#356:LDMIA1,{1}:ADD0,0,1:MOV1,#&10C0:STMIA1,{0}:LDR0,m0ofs+1:MOV1,#92*256:ADD1,1,#32*92:EOR0,0,1:STR0,m0ofs+1:MOV0,#22:ADR1,m0ofs:SWI "OS_Word":LDMFD13!,{0-12,15}^
  110 DCB0:DCB0:DCB0:.m0ofs:DCB2:DCD0:ALIGN
  120 .randsed:DCD RND+&107438
  130 .strgo:DCD0
  140 .gost
  150 STMFD13!,{14}
  160 STR13,strgo
  170 \MOV13,#1024:\******
  180 MOV14,#1
  190 LDR11,randsed
  200 .gostr
  210 MOV0,#19:SWI "OS_Byte"
  220 BL scrswmode0
  230 MOV0,#&10C0:LDMIA0!,{0}
  240 MOV9,#(92*288/4)AND&FF00:ORR9,9,#(92*288/4)AND&FF
  250 .golp
  260 ]FORA%=1TOfactor/8:[OPTpass
  270 ]FORdnuor=1TO8:[OPTpass
  280 :EOR10,11,11,LSL#3:EOR11,10,10,ROR#17:MOV dnuor,11
  290 ]NEXT:[OPTpass
  300 STMIA0!,{1-8}
  310 ]NEXT:[OPTpass
  320 SUBS9,9,#factor:BNE golp
  330 LDR0,lengp:LDR1,datADR:MOV2,#256:MOV3,#&10C0:LDMIA3,{3}:LDR4,nombols:MOV5,#0:LDR9,primno:ADD9,9,#1:AND9,9,#3:STR9,primno:ADR8,prim:LDR9,[8,9,LSL#2]:.sloop
  340 ADD6,1,5:ADD5,5,9:CMP5,0:SUBPL5,5,0:LDMIA6,{6}:LDRB8,[3,6,LSR#8]:BIC8,8,6:STRB8,[3,6,LSR#8]
  350 SUBS4,4,#1:BNE sloop
  360 LDR0,nombols:LDR1,dirn:ADDS0,0,1:BLE fanished:CMP0,#3840:RSBPL1,1,#0:STR0,nombols:STR1,dirn
  370 SWI "OS_ReadEscapeState":BCC gostr
  380 LDR0,nombols:MOVS0,0:BPL gostr
  390 .fanished
  400 LDR13,strgo
  410 LDMIA13!,{15}
  420 .nombols:DCD1
  430 .dirn:DCD4
  440 .lengp:DCD lenf
  450 .primno:DCD0
  460 .prim:DCD 2543:DCD2571:DCD2903:DCD3773
  470 .datADR:DCD datago
  480 .datago
  490 FNalfi("PictoDat")
  500 .end
  510 ]NEXT
  520 FORA%=&28000 TO (&28000+1023)STEP 4:!A%=NOT !A%:NEXT
  530 OSCLI("SAVE Vegetable 28000 "+STR$~end)
