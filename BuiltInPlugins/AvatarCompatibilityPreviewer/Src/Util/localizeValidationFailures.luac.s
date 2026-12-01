PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQKNIL                     R2 ; [+8]
        4 GETUPVAL                         R3 0
        5 GETTABLE                         R2 R3 R0
        6 FASTCALL1                        TOSTRING R2 ; [+2]
        7 GETIMPORT                        R1 K1 [tostring]
        9 CALL                             R1 1 1
       10 RETURN                           R1 1
       11 LOADK                            R1 K2 [""]
       12 RETURN                           R1 1

PROTO_1:
        0 JUMPIFNOTEQKS                    R0 K0 ["LegacyValidator"] ; [+5]
        2 GETTABLEKS                       R5 R1 K2 ["Message"]
        4 ORK                              R4 R5 K1 [""]
        5 RETURN                           R4 1
        6 MOVE                             R5 R3
        7 DUPTABLE                         R6 K5 [{"key", "params"}]
        8 SETTABLEKS                       R0 R6 K3 ["key"]
       10 SETTABLEKS                       R1 R6 K4 ["params"]
       12 FASTPCALL                        pcall 2 ; [+2]
       13 GETIMPORT                        R4 K7 [pcall]
       15 CALL                             R4 2 2
       16 JUMPIFNOT                        R4 ; [+3]
       17 JUMPIFEQ                         R5 R0 ; [+2]
       19 RETURN                           R5 1
       20 GETIMPORT                        R6 K10 [string.gsub]
       22 GETTABLE                         R8 R2 R0
       23 OR                               R7 R8 R0
       24 LOADK                            R8 K11 ["{([^}]+)}"]
       25 NEWCLOSURE                       R9 P0
       26 CAPTURE                          VAL R1
       27 CALL                             R6 3 1
       28 RETURN                           R6 1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["relevantSourceStrings"]
        2 JUMPIF                           R2 ; [+2]
        3 NEWTABLE                         R2 0 0
        5 NEWTABLE                         R3 0 0
        7 GETTABLEKS                       R4 R0 K1 ["failureMap"]
        9 JUMPIF                           R4 ; [+2]
       10 NEWTABLE                         R4 0 0
       12 LOADNIL                          R5
       13 LOADNIL                          R6
       14 FORGPREP                         R4
       15 MOVE                             R9 R8
       16 LOADNIL                          R10
       17 LOADNIL                          R11
       18 FORGPREP                         R9
       19 GETTABLEKS                       R14 R13 K2 ["failureStringParams"]
       21 JUMPIF                           R14 ; [+2]
       22 NEWTABLE                         R14 0 0
       24 GETUPVAL                         R17 0
       25 GETTABLEKS                       R18 R13 K3 ["failureStringKey"]
       27 MOVE                             R19 R14
       28 MOVE                             R20 R2
       29 MOVE                             R21 R1
       30 CALL                             R17 4 1
       31 FASTCALL2                        TABLE_INSERT R3 R17 ; [+4]
       33 MOVE                             R16 R3
       34 GETIMPORT                        R15 K6 [table.insert]
       36 CALL                             R15 2 0
       37 FORGLOOP                         R9 2 ; [-19]
       39 FORGLOOP                         R4 2 ; [-25]
       41 GETTABLEKS                       R4 R0 K7 ["pass"]
       43 JUMPIF                           R4 ; [+20]
       44 LENGTH                           R4 R3
       45 JUMPIFNOTEQKN                    R4 K8 [0] ; [+18]
       47 DUPTABLE                         R4 K10 [{"ValidationJobId"}]
       48 GETTABLEKS                       R5 R0 K11 ["validationJobId"]
       50 SETTABLEKS                       R5 R4 K9 ["ValidationJobId"]
       52 GETUPVAL                         R7 0
       53 LOADK                            R8 K12 ["Common.UGCValidation.ErrorLabel.InternalError"]
       54 MOVE                             R9 R4
       55 MOVE                             R10 R2
       56 MOVE                             R11 R1
       57 CALL                             R7 4 1
       58 FASTCALL2                        TABLE_INSERT R3 R7 ; [+4]
       60 MOVE                             R6 R3
       61 GETIMPORT                        R5 K6 [table.insert]
       63 CALL                             R5 2 0
       64 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_1]
        2 DUPCLOSURE                       R1 K1 [PROTO_2]
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 1
