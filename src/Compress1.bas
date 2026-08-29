   10 REM>Compress1
   20 REM FNcompress :
   30 REM Enter:0=Start,1=Uncompressed Length,2=Compressed Storage Address,3=Top of Library Space (Any Blank Space),4=No. of Library Entries Already There (0)
   40 REM Exit:Register 0=Compressed Length, Word 0=Uncompressed Length, Word 1=Xtra Library Entries
   50 REM FNexpand :
   60 REM Entry:0=Destination,2=Source,3=Top of Library Space (Any blank space),4=No. of Library Entries already present (0)
   70 DEFFNcompress
   80 [OPTpass
   90 STMFD13!,{0,2,4}:ADD2,2,#8:MOV12,#1<<31:MOV9,#1
  100 .compr0:LDMIA0!,{5}:MOV6,3:ADD7,4,#1:B compr2
  110 .compr1:LDMDB6!,{8}:CMP5,8:BEQ compr3
  120 .compr2:SUBS7,7,#1:BGT compr1
  130 STMDB6,{5}:MOV7,9:FNstorenbitno(2,12,7,4,8):ADD4,4,#1:CMP4,9,LSL#1:ADDEQ9,9,9:MOV7,#1<<31:FNstorenbitno(2,12,7,5,8):B compr4
  140 .compr3:MOV5,9:SUB7,4,7:FNstorenbitno(2,12,5,7,8)
  150 .compr4:SUBS1,1,#4:BGT compr0
  160 LDMFD13!,{9,10,11}:SUB9,0,9:SUB11,4,11:STMIA10,{9,11}:SUB0,2,10:ADD0,0,#4:MOVS15,14
  170 ]=0
  180 DEFFNstorenbitno(A,B,C,D,E):LOCALloon:[OPTpass:LDMIA A,{E}:.loon:TST D,C:BIC E,E,B:ORRNE E,E,B:MOVS B,B,ROR#1:STMCSIA A !,{E}:MOVS C,C,ROR#1:BCC loon:STMIA A,{E}:]=0
  190 DEFFNexpand
  200 [OPTpass
  210 :LDR1,[2],#8:MOV12,#1<<31:MOV9,#1
  220 .expnd0:MOV7,9:FNgetnbitno(2,12,7,5,6):CMP5,4:BGE expnd1:SUB7,3,5,LSL#2:LDMDB7,{5}:STMIA0!,{5}:SUBS1,1,#4:BGT expnd0:MOVS15,14
  230 .expnd1:MOV7,#1<<31:FNgetnbitno(2,12,7,5,6):SUB6,3,4,LSL#2:STMDB6,{5}:STMIA0!,{5}:ADD4,4,#1:CMP4,9,LSL#1:ADDEQ9,9,9:SUBS1,1,#4:BGT expnd0:MOVS15,14
  240 ]
  250 =0
  260 ENDPROC
  270 DEFFNgetnbitno(A,B,C,D,E):LOCALloon:[OPTpass:LDMIA A,{E}:MOV D,#0:.loon:TST E,B:ADDNE D,D,C:MOVS B,B,ROR#1:LDMCSIB A !,{E}:MOVS C,C,ROR#1:BCC loon:]=0
