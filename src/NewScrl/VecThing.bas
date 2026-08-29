   10 DIMcode 16384:FORpass=0TO2STEP2:P%=code:[OPTpass
   20 STMFD13!,{14}:MOV0,#2:ADR1,mary:MOV2,#123:SWI "OS_Claim":LDMFD13!,{15}^
   30 .mary:STR14,albert:MOVS15,14:.albert:DCD0
   40 ]NEXT
