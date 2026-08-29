   10 REM>Compresso1
   20 INPUT "Source:"file$
   30 INPUT "Dest:"dest$
   40 X%=OPENIN(file$):lenth=EXT#X%:CLOSE#0
   50 DIM code 131072
   60 LIBRARY("Compress1")
   70 DIM source 362144
   80 DIM dest 662144
   90 midest=dest+331072
  100 FOR pass=0 TO 2 STEP2
  110 P%=code
  120 [OPT pass
  130 .sourcead:DCD source
  140 .sourcelen:DCD lenth
  150 .midestad:DCD midest
  160 .call
  170 STMFD13!,{14}^
  180 LDR0,sourcead
  190 LDR1,sourcelen
  200 LDR2,midestad
  210 MOV3,2
  220 MOV4,#0
  230 BL compress
  231 LDR0,sourcead:LDR2,midestad:LDR3,sourcelen
  240 LDMFD13!,{15}^
  250 .compress
  260 FNcompress
  265 .expand:FNexpand
  270 ]NEXT
  280 OSCLI("LOAD "+file$+" "+STR$~source)
  290 res=USR call
  300 PRINT(midest!4)*4
  310 PRINT"Len ";res;" Pre ";lenth;" Per ";res/lenth*100
  320 OSCLI("SAVE "+dest$+" "+STR$~midest+"+"+STR$~res)
