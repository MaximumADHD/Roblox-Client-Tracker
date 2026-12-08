PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["use"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["variant"]
        7 CALL                             R2 2 1
        8 JUMPIFNOTEQKS                    R2 K2 ["Filled"] ; [+9]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K3 ["Enums"]
       13 GETTABLEKS                       R1 R1 K4 ["IconVariant"]
       15 GETTABLEKS                       R1 R1 K2 ["Filled"]
       17 RETURN                           R1 1
       18 LOADNIL                          R1
       19 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["use"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["color"]
        7 CALL                             R2 2 1
        8 JUMPIFNOTEQKS                    R2 K2 ["SystemEmphasis"] ; [+11]
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 1
       13 GETTABLEKS                       R1 R1 K3 ["Color"]
       15 GETTABLEKS                       R1 R1 K4 ["System"]
       17 GETTABLEKS                       R1 R1 K5 ["Emphasis"]
       19 RETURN                           R1 1
       20 LOADNIL                          R1
       21 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["provide"]
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K1 ["provider"]
        6 CALL                             R6 1 1
        7 DUPTABLE                         R7 K7 [{"name", "size", "variant", "style", "LayoutOrder"}]
        8 GETTABLEKS                       R8 R0 K2 ["name"]
       10 SETTABLEKS                       R8 R7 K2 ["name"]
       12 GETTABLEKS                       R8 R0 K3 ["size"]
       14 SETTABLEKS                       R8 R7 K3 ["size"]
       16 GETUPVAL                         R8 0
       17 GETTABLEKS                       R8 R8 K8 ["memo"]
       19 NEWCLOSURE                       R9 P0
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U2
       23 CALL                             R8 1 1
       24 SETTABLEKS                       R8 R7 K4 ["variant"]
       26 GETUPVAL                         R8 0
       27 GETTABLEKS                       R8 R8 K8 ["memo"]
       29 NEWCLOSURE                       R9 P1
       30 CAPTURE                          UPVAL U0
       31 CAPTURE                          VAL R0
       32 CAPTURE                          VAL R6
       33 CALL                             R8 1 1
       34 SETTABLEKS                       R8 R7 K5 ["style"]
       36 GETTABLEKS                       R8 R0 K6 ["LayoutOrder"]
       38 SETTABLEKS                       R8 R7 K6 ["LayoutOrder"]
       40 GETUPVAL                         R8 3
       41 MOVE                             R9 R7
       42 MOVE                             R10 R1
       43 MOVE                             R11 R2
       44 MOVE                             R12 R3
       45 MOVE                             R13 R4
       46 MOVE                             R14 R5
       47 CALL                             R8 6 -1
       48 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Blox"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["BloxComponents"]
       21 GETTABLEKS                       R4 R4 K10 ["BloxTokens"]
       23 GETTABLEKS                       R5 R2 K9 ["BloxComponents"]
       25 GETTABLEKS                       R5 R5 K11 ["Icon"]
       27 DUPCLOSURE                       R6 K12 [PROTO_2]
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R5
       32 RETURN                           R6 1
