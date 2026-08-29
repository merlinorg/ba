 2220 DEFFNcolit(C,R,G,B):?P%=19:P%?1=C:P%?2=16:P%?3=R:P%?4=G:P%?5=B:P%+=6:=0
 2230 DEFFNevonmode9:[OPTpass:BL scrswmode9:STR13,tamp:MOV0,#&10C0:LDMIA0,{0}:FNldr(13,"ols",1):BL winny:MOV0,#&10C0:LDMIA0,{0}:ADD0,0,#192*248:FNldr(13,"ols",1):ADD13,13,#192*248:BL winny:LDR13,tamp
 2240 MOV0,#&10:FNadr(1,"eventmode9",1):MOV2,#0:SWI "OS_Claim":MOV0,#14:MOV1,#4:SWI "OS_Byte":]=0
 2250 DEFFNevoffmode9:[OPTpass:MOV0,#13:MOV1,#4:\SWI "OS_Byte":MOV0,#&10:FNadr(1,"eventmode9",1):MOV2,#0:SWI "OS_Release":]=0
 2260 DEFFNchang(N):CASE N OF
 2270 WHEN 7:=4
 2280 WHEN 8:=5
 2290 WHEN 9:=1
 2300 WHEN 10:=6
 2310 WHEN 11:=8
 2320 WHEN 12:=2
 2330 WHEN 13:=9
 2340 WHEN 14:=10
 2350 WHEN 15:=3
 2360 ENDCASE
 2370 DEFFNevonmode13:[OPTpass:BL scrswmode13:MOV0,#&10:FNadr(1,"eventmode13",1):MOV2,#0:SWI "OS_Claim":MOV0,#14:MOV1,#4:SWI "OS_Byte":]=0
 2380 DEFFNevoffmode13:[OPTpass:MOV0,#13:MOV1,#4:SWI "OS_Byte":MOV0,#&10:FNadr(1,"eventmode13",1):MOV2,#0:SWI "OS_Release":]=0
