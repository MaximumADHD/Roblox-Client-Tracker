PROTO_0:
        0 GETTABLE                         R2 R0 R1
        1 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R2 0 1
        2 GETTABLEKS                       R3 R0 K0 ["ClassName"]
        4 SETLIST                          R2 R3 1 [1]
        6 MOVE                             R3 R1
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETUPVAL                         R9 0
       11 MOVE                             R10 R0
       12 MOVE                             R11 R7
       13 FASTPCALL                        pcall 3 ; [+2]
       14 GETIMPORT                        R8 K2 [pcall]
       16 CALL                             R8 3 2
       17 JUMPIFNOT                        R8 ; [+18]
       18 JUMPIFEQKNIL                     R9 ; [+17]
       20 LOADK                            R12 K3 ["%*=%*"]
       21 MOVE                             R14 R7
       22 FASTCALL1                        TOSTRING R9 ; [+3]
       23 MOVE                             R16 R9
       24 GETIMPORT                        R15 K5 [tostring]
       26 CALL                             R15 1 1
       27 NAMECALL                         R12 R12 K6 ["format"]
       29 CALL                             R12 3 1
       30 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       32 MOVE                             R11 R2
       33 GETIMPORT                        R10 K9 [table.insert]
       35 CALL                             R10 2 0
       36 FORGLOOP                         R3 2 ; [-27]
       38 GETIMPORT                        R3 K11 [table.concat]
       40 MOVE                             R4 R2
       41 LOADK                            R5 K12 [" "]
       42 CALL                             R3 2 -1
       43 RETURN                           R3 -1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["Name"]
        2 GETTABLEKS                       R4 R1 K0 ["Name"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_3:
        0 NAMECALL                         R1 R0 K0 ["GetChildren"]
        2 CALL                             R1 1 1
        3 GETIMPORT                        R2 K3 [table.sort]
        5 MOVE                             R3 R1
        6 DUPCLOSURE                       R4 K4 [PROTO_2]
        7 CALL                             R2 2 0
        8 RETURN                           R1 1

PROTO_4:
        0 MOVE                             R2 R1
        1 LOADN                            R3 2
        2 GETUPVAL                         R5 0
        3 GETTABLE                         R4 R5 R2
        4 JUMPIFEQKNIL                     R4 ; [+10]
        6 LOADK                            R4 K0 ["%*#%*"]
        7 MOVE                             R6 R1
        8 MOVE                             R7 R3
        9 NAMECALL                         R4 R4 K1 ["format"]
       11 CALL                             R4 3 1
       12 MOVE                             R2 R4
       13 ADDK                             R3 R3 K2 [1]
       14 JUMPBACK                         ; [-13]
       15 GETUPVAL                         R4 0
       16 GETUPVAL                         R5 1
       17 MOVE                             R6 R0
       18 GETUPVAL                         R7 2
       19 CALL                             R5 2 1
       20 SETTABLE                         R5 R4 R2
       21 NAMECALL                         R7 R0 K3 ["GetChildren"]
       23 CALL                             R7 1 1
       24 MOVE                             R4 R7
       25 GETIMPORT                        R7 K6 [table.sort]
       27 MOVE                             R8 R4
       28 DUPCLOSURE                       R9 K7 [PROTO_2]
       29 CALL                             R7 2 0
       30 LOADNIL                          R5
       31 LOADNIL                          R6
       32 FORGPREP                         R4
       33 GETUPVAL                         R9 3
       34 MOVE                             R10 R8
       35 LOADK                            R11 K8 ["%*/%*"]
       36 MOVE                             R13 R2
       37 GETTABLEKS                       R14 R8 K9 ["Name"]
       39 NAMECALL                         R11 R11 K1 ["format"]
       41 CALL                             R11 3 1
       42 CALL                             R9 2 0
       43 FORGLOOP                         R4 2 ; [-11]
       45 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R2 0 0
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R2
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R3
        7 MOVE                             R4 R3
        8 MOVE                             R5 R0
        9 GETTABLEKS                       R6 R0 K0 ["Name"]
       11 CALL                             R4 2 0
       12 RETURN                           R2 1

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["order"]
        2 GETTABLEKS                       R3 R1 K0 ["order"]
        4 JUMPIFEQ                         R2 R3 ; [+10]
        6 GETTABLEKS                       R3 R0 K0 ["order"]
        8 GETTABLEKS                       R4 R1 K0 ["order"]
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1
       15 GETTABLEKS                       R3 R0 K1 ["index"]
       17 GETTABLEKS                       R4 R1 K1 ["index"]
       19 JUMPIFLT                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 NAMECALL                         R3 R0 K0 ["GetChildren"]
        4 CALL                             R3 1 3
        5 FORGPREP                         R3
        6 LOADK                            R10 K1 ["GuiObject"]
        7 NAMECALL                         R8 R7 K2 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+17]
       11 DUPTABLE                         R10 K6 [{"name", "order", "index"}]
       12 GETTABLEKS                       R11 R7 K7 ["Name"]
       14 SETTABLEKS                       R11 R10 K3 ["name"]
       16 GETTABLEKS                       R11 R7 K8 ["LayoutOrder"]
       18 SETTABLEKS                       R11 R10 K4 ["order"]
       20 SETTABLEKS                       R6 R10 K5 ["index"]
       22 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       24 MOVE                             R9 R2
       25 GETIMPORT                        R8 K11 [table.insert]
       27 CALL                             R8 2 0
       28 FORGLOOP                         R3 2 ; [-23]
       30 LENGTH                           R3 R2
       31 LOADN                            R4 1
       32 JUMPIFNOTLT                      R4 R3 ; [+29]
       34 GETIMPORT                        R3 K13 [table.sort]
       36 MOVE                             R4 R2
       37 DUPCLOSURE                       R5 K14 [PROTO_6]
       38 CALL                             R3 2 0
       39 NEWTABLE                         R3 0 0
       41 MOVE                             R4 R2
       42 LOADNIL                          R5
       43 LOADNIL                          R6
       44 FORGPREP                         R4
       45 GETTABLEKS                       R11 R8 K3 ["name"]
       47 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       49 MOVE                             R10 R3
       50 GETIMPORT                        R9 K11 [table.insert]
       52 CALL                             R9 2 0
       53 FORGLOOP                         R4 2 ; [-9]
       55 GETUPVAL                         R4 0
       56 GETIMPORT                        R5 K16 [table.concat]
       58 MOVE                             R6 R3
       59 LOADK                            R7 K17 [", "]
       60 CALL                             R5 2 1
       61 SETTABLE                         R5 R4 R1
       62 NAMECALL                         R6 R0 K0 ["GetChildren"]
       64 CALL                             R6 1 1
       65 MOVE                             R3 R6
       66 GETIMPORT                        R6 K13 [table.sort]
       68 MOVE                             R7 R3
       69 DUPCLOSURE                       R8 K18 [PROTO_2]
       70 CALL                             R6 2 0
       71 LOADNIL                          R4
       72 LOADNIL                          R5
       73 FORGPREP                         R3
       74 GETUPVAL                         R8 1
       75 MOVE                             R9 R7
       76 LOADK                            R10 K19 ["%*/%*"]
       77 MOVE                             R12 R1
       78 GETTABLEKS                       R13 R7 K7 ["Name"]
       80 NAMECALL                         R10 R10 K20 ["format"]
       82 CALL                             R10 3 1
       83 CALL                             R8 2 0
       84 FORGLOOP                         R3 2 ; [-11]
       86 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 MOVE                             R3 R2
        6 MOVE                             R4 R0
        7 GETTABLEKS                       R5 R0 K0 ["Name"]
        9 CALL                             R3 2 0
       10 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 CAPTURE                          VAL R1
        6 DUPCLOSURE                       R3 K2 [PROTO_3]
        7 DUPCLOSURE                       R4 K3 [PROTO_5]
        8 CAPTURE                          VAL R2
        9 SETTABLEKS                       R4 R0 K4 ["structure"]
       11 DUPCLOSURE                       R4 K5 [PROTO_8]
       12 SETTABLEKS                       R4 R0 K6 ["layout"]
       14 RETURN                           R0 1
