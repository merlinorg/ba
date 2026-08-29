   10 REM>FunTime
   20 X=OPENIN("FinalC"):len1comp=EXT#X:CLOSE#0:X=OPENIN("FinalCode"):len1decomp=EXT#X:CLOSE#0:libspac1=43668
   30 DIM code 131072
   40 LIBRARY("Compress1")
   50 LIBRARY("$.Library.LongUtils")
   60 FOR pass=0TO2STEP2
   70 P%=&BC34-192-24
   80 [OPTpass
   90 .load1:EQUS "LOAD Harold "+STR$~(reload+len1decomp):DCB13:ALIGN
  100 .sor1wd:DCD reload+len1decomp:.bln1wd:DCD reload+len1decomp+len1comp+libspac1
  110 .coder
  120 ADR13,load1
  130 FNadr(0,"load1",1):SWI "OS_CLI"
  140 FNadr(0,"reload",1):LDR2,sor1wd:LDR3,bln1wd:MOV4,#0:B expand
  150 .expand:FNexpand
  160 .relic
  170 ]reload=relic-4:NEXT
  180 OSCLI("SAVE FunTimeCde "+STR$~load1+" "+STR$~relic+" "+STR$~coder)
