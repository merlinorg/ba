   10 REM>Compressr2
   11 *KEY1Load2|M$.DEMOS.!BA.TRACY|M*Q|M
   20 INPUT "Source:"file$
   30 INPUT "Dest:"dest$
   40 X%=OPENIN(file$):lenth=EXT#X%:CLOSE#0
   50 DIM code 131072
   60 LIBRARY("5Compress")
   70 DIM source 662144
   80 FOR pass=0 TO 2 STEP2
   90 P%=code
  100 [OPT pass
  110 .sourcead:DCD source
  120 .sourcelen:DCD lenth
  130 .call
  140 STMFD13!,{14}^
  150 LDR0,sourcead
  160 LDR1,sourcelen
  170 BL compress
  180 LDMFD13!,{15}^
  190 .compress
  200 FNcompress
  210 ]NEXT
  220 OSCLI("LOAD "+file$+" "+STR$~source)
  230 res=USR call
  240 PRINT"Len ";res;" Pre ";lenth;" Per ";res/lenth*100
  250 OSCLI("SAVE "+dest$+" "+STR$~source+"+"+STR$~res)
