PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETIMPORT                        R2 K2 [string.gmatch]
        4 MOVE                             R3 R0
        5 LOADK                            R4 K3 ["[^%.]+"]
        6 CALL                             R2 2 3
        7 FORGPREP                         R2
        8 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
       10 MOVE                             R8 R1
       11 MOVE                             R9 R5
       12 GETIMPORT                        R7 K6 [table.insert]
       14 CALL                             R7 2 0
       15 FORGLOOP                         R2 1 ; [-8]
       17 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["Instance"] ; [+15]
        7 DUPTABLE                         R2 K5 [{"root", "segments"}]
        8 SETTABLEKS                       R0 R2 K3 ["root"]
       10 NEWTABLE                         R3 0 0
       12 SETTABLEKS                       R3 R2 K4 ["segments"]
       14 GETUPVAL                         R3 0
       15 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
       17 GETIMPORT                        R1 K7 [setmetatable]
       19 CALL                             R1 2 1
       20 RETURN                           R1 1
       21 NEWTABLE                         R1 0 0
       23 GETIMPORT                        R2 K10 [string.gmatch]
       25 MOVE                             R3 R0
       26 LOADK                            R4 K11 ["[^%.]+"]
       27 CALL                             R2 2 3
       28 FORGPREP                         R2
       29 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
       31 MOVE                             R8 R1
       32 MOVE                             R9 R5
       33 GETIMPORT                        R7 K14 [table.insert]
       35 CALL                             R7 2 0
       36 FORGLOOP                         R2 1 ; [-8]
       38 GETTABLEN                        R2 R1 1
       39 JUMPIFNOTEQKS                    R2 K15 ["game"] ; [+20]
       41 GETIMPORT                        R2 K17 [table.remove]
       43 MOVE                             R3 R1
       44 LOADN                            R4 1
       45 CALL                             R2 2 0
       46 DUPTABLE                         R3 K5 [{"root", "segments"}]
       47 GETIMPORT                        R4 K18 [game]
       49 SETTABLEKS                       R4 R3 K3 ["root"]
       51 SETTABLEKS                       R1 R3 K4 ["segments"]
       53 GETUPVAL                         R4 0
       54 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
       56 GETIMPORT                        R2 K7 [setmetatable]
       58 CALL                             R2 2 1
       59 RETURN                           R2 1
       60 DUPTABLE                         R3 K20 [{["root"] = , ["segments"]}]
       61 SETTABLEKS                       R1 R3 K4 ["segments"]
       63 GETUPVAL                         R4 0
       64 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
       66 GETIMPORT                        R2 K7 [setmetatable]
       68 CALL                             R2 2 1
       69 RETURN                           R2 1

PROTO_2:
        0 DUPTABLE                         R2 K3 [{[1] = , ["segments"]}]
        1 NEWTABLE                         R3 0 1
        3 MOVE                             R4 R0
        4 SETLIST                          R3 R4 1 [1]
        6 SETTABLEKS                       R3 R2 K2 ["segments"]
        8 GETUPVAL                         R3 0
        9 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
       11 GETIMPORT                        R1 K5 [setmetatable]
       13 CALL                             R1 2 1
       14 RETURN                           R1 1

PROTO_3:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETTABLEKS                       R3 R0 K3 ["segments"]
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R3 R1 K3 ["segments"]
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 GETIMPORT                        R8 K5 [table.insert]
       16 CALL                             R8 2 0
       17 FORGLOOP                         R3 2 ; [-8]
       19 DUPTABLE                         R4 K7 [{"root", "segments"}]
       20 GETTABLEKS                       R5 R0 K6 ["root"]
       22 JUMPIF                           R5 ; [+2]
       23 GETTABLEKS                       R5 R1 K6 ["root"]
       25 SETTABLEKS                       R5 R4 K6 ["root"]
       27 SETTABLEKS                       R2 R4 K3 ["segments"]
       29 GETUPVAL                         R5 0
       30 FASTCALL2                        SETMETATABLE R4 R5 ; [+3]
       32 GETIMPORT                        R3 K9 [setmetatable]
       34 CALL                             R3 2 1
       35 RETURN                           R3 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["root"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADNIL                          R2
        5 RETURN                           R2 1
        6 GETTABLEKS                       R2 R0 K1 ["segments"]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 FORGPREP                         R2
       11 MOVE                             R9 R6
       12 NAMECALL                         R7 R1 K2 ["FindFirstChild"]
       14 CALL                             R7 2 1
       15 JUMPIFNOTEQKNIL                  R7 ; [+3]
       17 LOADNIL                          R8
       18 RETURN                           R8 1
       19 MOVE                             R1 R7
       20 FORGLOOP                         R2 2 ; [-10]
       22 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["root"]
        2 GETIMPORT                        R3 K2 [game]
        4 JUMPIFNOTEQ                      R2 R3 ; [+3]
        6 LOADK                            R1 K1 ["game"]
        7 JUMP                             ; [+10]
        8 GETTABLEKS                       R2 R0 K0 ["root"]
       10 JUMPIFNOT                        R2 ; [+6]
       11 GETTABLEKS                       R1 R0 K0 ["root"]
       13 NAMECALL                         R1 R1 K3 ["GetFullName"]
       15 CALL                             R1 1 1
       16 JUMP                             ; [+1]
       17 LOADK                            R1 K4 ["<relative>"]
       18 GETTABLEKS                       R3 R0 K5 ["segments"]
       20 LENGTH                           R2 R3
       21 JUMPIFNOTEQKN                    R2 K6 [0] ; [+2]
       23 RETURN                           R1 1
       24 MOVE                             R3 R1
       25 LOADK                            R4 K7 ["."]
       26 GETIMPORT                        R5 K10 [table.concat]
       28 GETTABLEKS                       R6 R0 K5 ["segments"]
       30 LOADK                            R7 K7 ["."]
       31 CALL                             R5 2 1
       32 CONCAT                           R2 R3 R5
       33 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 8 0
        3 SETTABLEKS                       R0 R0 K0 ["__index"]
        5 DUPCLOSURE                       R1 K1 [PROTO_0]
        6 DUPCLOSURE                       R2 K2 [PROTO_1]
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R2 R0 K3 ["new"]
       10 DUPCLOSURE                       R2 K4 [PROTO_2]
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R2 R0 K5 ["fromChildName"]
       14 DUPCLOSURE                       R2 K6 [PROTO_3]
       15 CAPTURE                          VAL R0
       16 SETTABLEKS                       R2 R0 K7 ["cat"]
       18 DUPCLOSURE                       R2 K8 [PROTO_4]
       19 SETTABLEKS                       R2 R0 K9 ["getFirstInstance"]
       21 DUPCLOSURE                       R2 K10 [PROTO_5]
       22 SETTABLEKS                       R2 R0 K11 ["toString"]
       24 RETURN                           R0 1
