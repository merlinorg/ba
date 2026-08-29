   10 REM>PresentCon
   20 hite=29
   30 *SLOAD Presents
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
  160 FORX%=X1%TOX2%STEP4:PROCp(S%!X%):S%!X%=-1:NEXT
  170 NEXT
  180 OSCLI("SAVE PresentDat "+STR$~A%+" "+STR$~E%)
  190 END
  200 DEFPROCp(fred):!E%=fred:E%+=4:ENDPROC
