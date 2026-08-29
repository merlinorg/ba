   10 REM>PresentGon
   20 hite=33
   30 *SLOAD PRES15
   40 *SCHOOse screendump
   50 MODE13:OFF
   60 PLOT237,0,0
   70 DIM A% 131072
   80 E%=A%
   90 PROCp(hite)
  100 FORY%=0TOhite-1
  110 S%=(!&10C0)+(256-hite+Y%)*320
  120 X1%=0:WHILES%!X1%=0X1%+=4:ENDWHILE
  130 X2%=316:WHILES%!X2%=0X2%-=4:ENDWHILE
  140 PROCp(X2%-X1%+4>>2)
  150 PROCp(X1%)
  160 NEXT
  170 OSCLI("SAVE PresentGat "+STR$~A%+" "+STR$~E%)
  180 END
  190 DEFPROCp(fred):!E%=fred:E%+=4:ENDPROC
