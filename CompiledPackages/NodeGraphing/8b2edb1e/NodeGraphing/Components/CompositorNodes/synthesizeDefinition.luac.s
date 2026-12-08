PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["Inputs"]
        2 JUMPIF                           R2 ; [+3]
        3 NEWTABLE                         R2 0 0
        5 RETURN                           R2 1
        6 NEWTABLE                         R2 0 0
        8 LOADN                            R3 0
        9 GETTABLEKS                       R4 R0 K0 ["Inputs"]
       11 LOADNIL                          R5
       12 LOADNIL                          R6
       13 FORGPREP                         R4
       14 GETTABLEKS                       R9 R8 K1 ["InputFlags"]
       16 JUMPIFEQKN                       R9 K2 [1] ; [+10]
       18 ADDK                             R3 R3 K2 [1]
       19 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       21 MOVE                             R10 R2
       22 MOVE                             R11 R8
       23 GETIMPORT                        R9 K5 [table.insert]
       25 CALL                             R9 2 0
       26 JUMP                             ; [+55]
       27 LOADB                            R9 1
       28 GETTABLEKS                       R10 R1 K6 ["inputPinIds"]
       30 LOADNIL                          R11
       31 LOADNIL                          R12
       32 FORGPREP                         R10
       33 ADDK                             R3 R3 K2 [1]
       34 GETIMPORT                        R15 K8 [table.clone]
       36 MOVE                             R16 R8
       37 CALL                             R15 1 1
       38 SETTABLEKS                       R14 R15 K9 ["InputName"]
       40 SETTABLEKS                       R3 R15 K10 ["InputIndex"]
       42 SETTABLEKS                       R13 R15 K11 ["DynamicPinIndex"]
       44 FASTCALL2                        TABLE_INSERT R2 R15 ; [+5]
       46 MOVE                             R17 R2
       47 MOVE                             R18 R15
       48 GETIMPORT                        R16 K5 [table.insert]
       50 CALL                             R16 2 0
       51 GETTABLEKS                       R17 R1 K12 ["inputPinToConnectionMap"]
       53 GETTABLE                         R16 R17 R14
       54 JUMPIF                           R16 ; [+1]
       55 LOADB                            R9 0
       56 FORGLOOP                         R10 2 ; [-24]
       58 JUMPIFNOT                        R9 ; [+23]
       59 ADDK                             R3 R3 K2 [1]
       60 DUPTABLE                         R12 K13 [{"InputIndex", "InputName", "InputFlags"}]
       61 GETTABLEKS                       R13 R8 K10 ["InputIndex"]
       63 SETTABLEKS                       R13 R12 K10 ["InputIndex"]
       65 LOADK                            R13 K14 ["Input%*"]
       66 MOVE                             R15 R3
       67 NAMECALL                         R13 R13 K15 ["format"]
       69 CALL                             R13 2 1
       70 SETTABLEKS                       R13 R12 K9 ["InputName"]
       72 GETTABLEKS                       R13 R8 K1 ["InputFlags"]
       74 SETTABLEKS                       R13 R12 K1 ["InputFlags"]
       76 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       78 MOVE                             R11 R2
       79 GETIMPORT                        R10 K5 [table.insert]
       81 CALL                             R10 2 0
       82 FORGLOOP                         R4 2 ; [-69]
       84 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R1 K0 ["valueInputPins"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+4]
        4 GETTABLEKS                       R3 R0 K1 ["Properties"]
        6 RETURN                           R3 1
        7 GETIMPORT                        R3 K4 [table.clone]
        9 GETTABLEKS                       R4 R0 K1 ["Properties"]
       11 JUMPIF                           R4 ; [+2]
       12 NEWTABLE                         R4 0 0
       14 CALL                             R3 1 1
       15 NEWTABLE                         R4 0 0
       17 MOVE                             R5 R3
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETTABLEKS                       R10 R9 K5 ["Name"]
       23 LOADB                            R11 1
       24 SETTABLE                         R11 R4 R10
       25 FORGLOOP                         R5 2 ; [-5]
       27 MOVE                             R5 R2
       28 LOADNIL                          R6
       29 LOADNIL                          R7
       30 FORGPREP                         R5
       31 GETTABLEKS                       R11 R9 K5 ["Name"]
       33 GETTABLE                         R10 R4 R11
       34 JUMPIF                           R10 ; [+15]
       35 DUPTABLE                         R12 K7 [{"Name", "Type"}]
       36 GETTABLEKS                       R13 R9 K5 ["Name"]
       38 SETTABLEKS                       R13 R12 K5 ["Name"]
       40 GETTABLEKS                       R13 R9 K6 ["Type"]
       42 SETTABLEKS                       R13 R12 K6 ["Type"]
       44 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       46 MOVE                             R11 R3
       47 GETIMPORT                        R10 K9 [table.insert]
       49 CALL                             R10 2 0
       50 FORGLOOP                         R5 2 ; [-20]
       52 RETURN                           R3 1

PROTO_2:
        0 DUPTABLE                         R3 K2 [{"Inputs", "Properties"}]
        1 GETUPVAL                         R4 0
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 CALL                             R4 2 1
        5 SETTABLEKS                       R4 R3 K0 ["Inputs"]
        7 GETUPVAL                         R5 1
        8 CALL                             R5 0 1
        9 JUMPIFNOT                        R5 ; [+5]
       10 GETUPVAL                         R4 2
       11 MOVE                             R5 R0
       12 MOVE                             R6 R1
       13 CALL                             R4 2 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R4
       16 SETTABLEKS                       R4 R3 K1 ["Properties"]
       18 DUPTABLE                         R4 K4 [{"__index"}]
       19 SETTABLEKS                       R0 R4 K3 ["__index"]
       21 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
       23 GETIMPORT                        R2 K6 [setmetatable]
       25 CALL                             R2 2 1
       26 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeLibraryContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["NodeViewTypes"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Flags"]
       23 GETTABLEKS                       R4 R4 K10 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       25 CALL                             R3 1 1
       26 DUPCLOSURE                       R4 K11 [PROTO_0]
       27 DUPCLOSURE                       R5 K12 [PROTO_1]
       28 DUPCLOSURE                       R6 K13 [PROTO_2]
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R5
       32 RETURN                           R6 1
