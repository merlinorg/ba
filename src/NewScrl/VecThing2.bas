   10 DIMcode 16384:FORpass=0TO2STEP2:P%=code:[OPTpass
   20 STMFD13!,{14}:MOV0,#&14:ADR1,mary:MOV2,#123:SWI "OS_Claim":LDMFD13!,{15}^
   30 .mary:STR14,albert:MOVS15,14:.albert:DCD0
   40 \returns to ...
   50 .blah:MOV14,15:LDMIA10,{10,12,15}:TEQ10,#0:BNE blah:LDMFD13!,{15}
   60 ]NEXT
