   10 REM>FunTime3
   20 X=OPENIN("FinalC"):len1comp=EXT#X:CLOSE#0:X=OPENIN("FinalCode"):len1decomp=EXT#X:CLOSE#0
   30 DIM code 131072
   40 LIBRARY("5Compress")
   50 LIBRARY("$.Library.LongUtils")
   60 FOR pass=0TO2STEP2
   70 P%=&A384-192-4-60
   80 [OPTpass
   90 .load1:EQUS "LOAD Harold "+STR$~(reload):DCB13:ALIGN
  100 .coder
  110 ADR13,load1
  120 FNadr(0,"load1",1):SWI "OS_CLI"
  130 FNadr(0,"reload",1):B expand
  140 .expand:FNexpand
  150 .relic
  160 ]reload=relic-4:NEXT
  170 OSCLI("SAVE FunTimeCde "+STR$~load1+" "+STR$~relic+" "+STR$~coder)
