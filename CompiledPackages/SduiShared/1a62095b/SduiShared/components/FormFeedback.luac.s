PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["messages"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+2]
        7 NEWTABLE                         R1 0 0
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["text"]
        4 CALL                             R1 3 1
        5 JUMPIFEQKNIL                     R1 ; [+8]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K1 ["resolve"]
       10 GETUPVAL                         R3 3
       11 MOVE                             R4 R1
       12 CALL                             R2 2 1
       13 RETURN                           R2 1
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K1 ["resolve"]
       17 GETUPVAL                         R3 3
       18 GETUPVAL                         R5 4
       19 MOVE                             R6 R0
       20 CALL                             R5 1 1
       21 GETUPVAL                         R6 0
       22 MOVE                             R7 R0
       23 GETUPVAL                         R8 1
       24 LOADK                            R9 K2 ["messageKey"]
       25 CALL                             R6 3 1
       26 GETTABLE                         R4 R5 R6
       27 CALL                             R2 2 1
       28 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openLink"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["href"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 1
        4 GETTABLEKS                       R0 R0 K0 ["invoke"]
        6 GETUPVAL                         R1 3
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["dismissAction"]
        4 CALL                             R1 3 1
        5 JUMPIFEQKNIL                     R1 ; [+7]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R1
       12 RETURN                           R2 1
       13 LOADNIL                          R2
       14 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["closeLabel"]
        8 CALL                             R3 3 1
        9 JUMPIF                           R3 ; [+5]
       10 GETUPVAL                         R3 2
       11 MOVE                             R4 R0
       12 GETUPVAL                         R5 4
       13 LOADK                            R6 K2 ["Close"]
       14 CALL                             R3 3 1
       15 CALL                             R1 2 -1
       16 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K6 [{"severity", "variant", "text", "link", "onClose", "closeLabel"}]
        3 GETTABLEKS                       R8 R1 K0 ["severity"]
        5 SETTABLEKS                       R8 R7 K0 ["severity"]
        7 GETTABLEKS                       R8 R1 K1 ["variant"]
        9 SETTABLEKS                       R8 R7 K1 ["variant"]
       11 GETUPVAL                         R8 2
       12 NEWCLOSURE                       R9 P0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          VAL R1
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U6
       18 CALL                             R8 1 1
       19 SETTABLEKS                       R8 R7 K2 ["text"]
       21 GETTABLEKS                       R9 R1 K7 ["href"]
       23 JUMPIFEQKNIL                     R9 ; [+16]
       25 GETTABLEKS                       R9 R1 K8 ["linkText"]
       27 JUMPIFEQKNIL                     R9 ; [+12]
       29 DUPTABLE                         R8 K10 [{"text", "onActivated"}]
       30 GETTABLEKS                       R9 R1 K8 ["linkText"]
       32 SETTABLEKS                       R9 R8 K2 ["text"]
       34 NEWCLOSURE                       R9 P1
       35 CAPTURE                          UPVAL U7
       36 CAPTURE                          VAL R1
       37 SETTABLEKS                       R9 R8 K9 ["onActivated"]
       39 JUMP                             ; [+1]
       40 LOADNIL                          R8
       41 SETTABLEKS                       R8 R7 K3 ["link"]
       43 GETUPVAL                         R8 2
       44 NEWCLOSURE                       R9 P2
       45 CAPTURE                          UPVAL U3
       46 CAPTURE                          VAL R1
       47 CAPTURE                          UPVAL U7
       48 CALL                             R8 1 1
       49 SETTABLEKS                       R8 R7 K4 ["onClose"]
       51 GETUPVAL                         R8 2
       52 NEWCLOSURE                       R9 P3
       53 CAPTURE                          UPVAL U4
       54 CAPTURE                          UPVAL U5
       55 CAPTURE                          UPVAL U3
       56 CAPTURE                          VAL R1
       57 CAPTURE                          UPVAL U6
       58 CALL                             R8 1 1
       59 SETTABLEKS                       R8 R7 K5 ["closeLabel"]
       61 MOVE                             R8 R2
       62 MOVE                             R9 R3
       63 GETUPVAL                         R10 8
       64 MOVE                             R11 R4
       65 GETUPVAL                         R12 9
       66 LOADB                            R13 0
       67 CALL                             R5 8 0
       68 NEWCLOSURE                       R5 P4
       69 CAPTURE                          VAL R4
       70 LOADNIL                          R6
       71 LOADNIL                          R7
       72 RETURN                           R5 3

PROTO_8:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K6 [{[1], ["keyBy"] = "id", ["each"], ["parent"], ["childOrder"]}]
        2 GETUPVAL                         R7 1
        3 GETTABLEKS                       R7 R7 K0 ["items"]
        5 SETTABLEKS                       R7 R6 K0 ["items"]
        7 NEWCLOSURE                       R7 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R4
       18 SETTABLEKS                       R7 R6 K3 ["each"]
       20 SETTABLEKS                       R0 R6 K4 ["parent"]
       22 SETTABLEKS                       R1 R6 K5 ["childOrder"]
       24 MOVE                             R7 R2
       25 MOVE                             R8 R3
       26 MOVE                             R9 R4
       27 CALL                             R5 4 0
       28 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["provide"]
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K1 ["Context"]
        6 CALL                             R6 1 1
        7 CALL                             R6 0 1
        8 GETTABLEKS                       R6 R6 K2 ["translate"]
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K0 ["provide"]
       13 GETUPVAL                         R8 2
       14 GETTABLEKS                       R8 R8 K1 ["Context"]
       16 CALL                             R7 1 1
       17 CALL                             R7 0 1
       18 GETUPVAL                         R8 3
       19 NEWCLOSURE                       R9 P0
       20 CAPTURE                          UPVAL U4
       21 CAPTURE                          VAL R0
       22 CALL                             R8 1 1
       23 GETUPVAL                         R9 5
       24 GETUPVAL                         R10 6
       25 DUPTABLE                         R11 K10 [{["Name"] = "Alerts", ["LayoutOrder"] = -1, ["tag"] = "col gap-small size-full-0 auto-y", ["children"]}]
       26 NEWCLOSURE                       R12 P1
       27 CAPTURE                          UPVAL U7
       28 CAPTURE                          VAL R0
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          UPVAL U8
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          VAL R6
       35 CAPTURE                          VAL R8
       36 CAPTURE                          VAL R7
       37 SETTABLEKS                       R12 R11 K9 ["children"]
       39 MOVE                             R12 R1
       40 MOVE                             R13 R2
       41 MOVE                             R14 R3
       42 MOVE                             R15 R4
       43 MOVE                             R16 R5
       44 LOADB                            R17 0
       45 CALL                             R9 8 0
       46 RETURN                           R0 0

PROTO_10:
        0 DUPCLOSURE                       R0 K0 [PROTO_9]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 GETUPVAL                         R1 9
       11 MOVE                             R2 R0
       12 DUPTABLE                         R3 K3 [{["tier"] = 2}]
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["BloxAdapter"]
        9 GETIMPORT                        R2 K6 [require]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R3 R2 K7 ["runtime"]
       15 GETTABLEKS                       R4 R3 K8 ["component"]
       17 GETTABLEKS                       R5 R3 K9 ["mountComponent"]
       19 GETTABLEKS                       R6 R3 K10 ["runFor"]
       21 GETTABLEKS                       R7 R2 K11 ["use"]
       23 GETTABLEKS                       R8 R2 K12 ["memo"]
       25 GETIMPORT                        R9 K6 [require]
       27 GETIMPORT                        R10 K1 [script]
       29 GETTABLEKS                       R10 R10 K13 ["Parent"]
       31 GETTABLEKS                       R10 R10 K14 ["Registry"]
       33 CALL                             R9 1 1
       34 GETTABLEKS                       R10 R9 K15 ["Alert"]
       36 GETTABLEKS                       R11 R9 K16 ["View"]
       38 GETIMPORT                        R12 K6 [require]
       40 GETTABLEKS                       R13 R0 K17 ["form"]
       42 GETTABLEKS                       R13 R13 K18 ["FormLocalization"]
       44 CALL                             R12 1 1
       45 GETIMPORT                        R13 K6 [require]
       47 GETIMPORT                        R14 K1 [script]
       49 GETTABLEKS                       R14 R14 K13 ["Parent"]
       51 GETTABLEKS                       R14 R14 K19 ["FormContext"]
       53 CALL                             R13 1 1
       54 DUPCLOSURE                       R15 K20 [PROTO_9]
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R12
       57 CAPTURE                          VAL R13
       58 CAPTURE                          VAL R8
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R11
       62 CAPTURE                          VAL R6
       63 CAPTURE                          VAL R10
       64 MOVE                             R16 R4
       65 MOVE                             R17 R15
       66 DUPTABLE                         R18 K23 [{["tier"] = 2}]
       67 CALL                             R16 2 1
       68 MOVE                             R14 R16
       69 RETURN                           R14 1
