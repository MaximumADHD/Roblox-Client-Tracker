PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openLink"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["href"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["invoke"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["dismissAction"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K6 [{"severity", "variant", "text", "link", "onClose", "closeLabel"}]
        3 GETTABLEKS                       R5 R1 K0 ["severity"]
        5 SETTABLEKS                       R5 R4 K0 ["severity"]
        7 GETTABLEKS                       R5 R1 K1 ["variant"]
        9 SETTABLEKS                       R5 R4 K1 ["variant"]
       11 GETTABLEKS                       R6 R1 K2 ["text"]
       13 JUMPIFEQKNIL                     R6 ; [+9]
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K7 ["resolve"]
       18 GETUPVAL                         R6 3
       19 GETTABLEKS                       R7 R1 K2 ["text"]
       21 CALL                             R5 2 1
       22 JUMP                             ; [+9]
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R5 R5 K7 ["resolve"]
       26 GETUPVAL                         R6 3
       27 GETUPVAL                         R8 4
       28 GETTABLEKS                       R9 R1 K8 ["messageKey"]
       30 GETTABLE                         R7 R8 R9
       31 CALL                             R5 2 1
       32 SETTABLEKS                       R5 R4 K2 ["text"]
       34 GETTABLEKS                       R6 R1 K9 ["href"]
       36 JUMPIFEQKNIL                     R6 ; [+16]
       38 GETTABLEKS                       R6 R1 K10 ["linkText"]
       40 JUMPIFEQKNIL                     R6 ; [+12]
       42 DUPTABLE                         R5 K12 [{"text", "onActivated"}]
       43 GETTABLEKS                       R6 R1 K10 ["linkText"]
       45 SETTABLEKS                       R6 R5 K2 ["text"]
       47 NEWCLOSURE                       R6 P0
       48 CAPTURE                          UPVAL U5
       49 CAPTURE                          VAL R1
       50 SETTABLEKS                       R6 R5 K11 ["onActivated"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R5
       54 SETTABLEKS                       R5 R4 K3 ["link"]
       56 GETTABLEKS                       R6 R1 K13 ["dismissAction"]
       58 JUMPIFEQKNIL                     R6 ; [+5]
       60 NEWCLOSURE                       R5 P1
       61 CAPTURE                          UPVAL U5
       62 CAPTURE                          VAL R1
       63 JUMP                             ; [+1]
       64 LOADNIL                          R5
       65 SETTABLEKS                       R5 R4 K4 ["onClose"]
       67 GETUPVAL                         R5 2
       68 GETTABLEKS                       R5 R5 K7 ["resolve"]
       70 GETUPVAL                         R6 3
       71 GETTABLEKS                       R7 R1 K5 ["closeLabel"]
       73 JUMPIF                           R7 ; [+3]
       74 GETUPVAL                         R7 4
       75 GETTABLEKS                       R7 R7 K14 ["Close"]
       77 CALL                             R5 2 1
       78 SETTABLEKS                       R5 R4 K5 ["closeLabel"]
       80 CALL                             R3 1 -1
       81 CALL                             R2 -1 -1
       82 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 CALL                             R1 0 1
        8 GETTABLEKS                       R1 R1 K2 ["translate"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K0 ["provide"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K1 ["Context"]
       16 CALL                             R2 1 1
       17 CALL                             R2 0 1
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R4 R0 K3 ["messages"]
       21 JUMPIF                           R4 ; [+2]
       22 NEWTABLE                         R4 0 0
       24 CALL                             R3 1 1
       25 GETUPVAL                         R4 3
       26 GETUPVAL                         R5 4
       27 NEWTABLE                         R6 4 1
       29 LOADK                            R8 K4 ["Alerts"]
       30 SETTABLEKS                       R8 R6 K5 ["Name"]
       32 LOADN                            R8 -1
       33 SETTABLEKS                       R8 R6 K6 ["LayoutOrder"]
       35 LOADK                            R8 K7 ["col gap-small size-full-0 auto-y"]
       36 SETTABLEKS                       R8 R6 K8 ["tag"]
       38 GETUPVAL                         R7 3
       39 GETTABLEKS                       R7 R7 K9 ["For"]
       41 DUPTABLE                         R8 K14 [{["items"], ["keyBy"] = "id", ["Each"]}]
       42 GETTABLEKS                       R9 R0 K10 ["items"]
       44 SETTABLEKS                       R9 R8 K10 ["items"]
       46 NEWCLOSURE                       R9 P0
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          UPVAL U5
       49 CAPTURE                          UPVAL U1
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R2
       53 SETTABLEKS                       R9 R8 K13 ["Each"]
       55 CALL                             R7 1 -1
       56 SETLIST                          R6 R7 -1 [1]
       58 CALL                             R5 1 -1
       59 CALL                             R4 -1 -1
       60 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETIMPORT                        R3 K5 [require]
       16 GETIMPORT                        R4 K1 [script]
       18 GETTABLEKS                       R4 R4 K8 ["Parent"]
       20 GETTABLEKS                       R4 R4 K9 ["Registry"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K10 ["Alert"]
       25 GETTABLEKS                       R5 R3 K11 ["View"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETTABLEKS                       R7 R0 K12 ["form"]
       31 GETTABLEKS                       R7 R7 K13 ["FormLocalization"]
       33 CALL                             R6 1 1
       34 GETIMPORT                        R7 K5 [require]
       36 GETIMPORT                        R8 K1 [script]
       38 GETTABLEKS                       R8 R8 K8 ["Parent"]
       40 GETTABLEKS                       R8 R8 K14 ["FormContext"]
       42 CALL                             R7 1 1
       43 DUPCLOSURE                       R8 K15 [PROTO_3]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R6
       46 CAPTURE                          VAL R7
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R4
       50 RETURN                           R8 1
