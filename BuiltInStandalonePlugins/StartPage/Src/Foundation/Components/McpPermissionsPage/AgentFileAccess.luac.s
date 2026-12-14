PROTO_0:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETIMPORT                        R7 K4 [string.find]
       11 MOVE                             R8 R1
       12 LOADK                            R9 K5 ["%*:"]
       13 MOVE                             R11 R6
       14 NAMECALL                         R9 R9 K6 ["format"]
       16 CALL                             R9 2 1
       17 LOADN                            R10 1
       18 LOADB                            R11 1
       19 CALL                             R7 4 1
       20 JUMPIFNOT                        R7 ; [+1]
       21 RETURN                           R6 1
       22 FORGLOOP                         R2 2 ; [-14]
       24 LOADNIL                          R2
       25 RETURN                           R2 1

PROTO_1:
        0 LOADK                            R1 K0 ["%*/%*"]
        1 GETUPVAL                         R4 0
        2 GETTABLE                         R3 R4 R0
        3 GETUPVAL                         R4 1
        4 LOADB                            R6 0
        5 NAMECALL                         R4 R4 K1 ["GenerateGUID"]
        7 CALL                             R4 2 1
        8 NAMECALL                         R1 R1 K2 ["format"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1

PROTO_2:
        0 LENGTH                           R1 R0
        1 LOADN                            R2 256
        2 JUMPIFNOTLE                      R1 R2 ; [+2]
        4 RETURN                           R0 1
        5 LOADN                            R1 0
        6 GETIMPORT                        R2 K2 [utf8.codes]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 3
       10 FORGPREP                         R2
       11 SUBK                             R7 R5 K3 [1]
       12 LOADN                            R8 256
       13 JUMPIFLT                         R8 R7 ; [+4]
       15 SUBK                             R1 R5 K3 [1]
       16 FORGLOOP                         R2 1 ; [-6]
       18 LOADN                            R4 1
       19 FASTCALL3                        STRING_SUB R0 R4 R1
       21 MOVE                             R3 R0
       22 MOVE                             R5 R1
       23 GETIMPORT                        R2 K6 [string.sub]
       25 CALL                             R2 3 1
       26 RETURN                           R2 1

PROTO_3:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETTABLEKS                       R4 R0 K3 ["RealPath"]
        4 CALL                             R3 1 1
        5 GETIMPORT                        R4 K2 [string.lower]
        7 GETTABLEKS                       R5 R1 K3 ["RealPath"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_4:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K4 [table.sort]
        6 MOVE                             R3 R1
        7 DUPCLOSURE                       R4 K5 [PROTO_3]
        8 CALL                             R2 2 0
        9 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["StartPage"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Util"]
       19 GETTABLEKS                       R3 R3 K12 ["Services"]
       21 CALL                             R2 1 1
       22 NEWTABLE                         R3 0 5
       24 LOADK                            R4 K13 ["RATE_LIMITED"]
       25 LOADK                            R5 K14 ["ACCESS_DENIED"]
       26 LOADK                            R6 K15 ["INVALID_PATH"]
       27 LOADK                            R7 K16 ["INVALID_OPTION"]
       28 LOADK                            R8 K17 ["IO_ERROR"]
       29 SETLIST                          R3 R4 5 [1]
       31 DUPTABLE                         R4 K22 [{["directory"] = "Directories", ["files"] = "Files"}]
       32 NEWTABLE                         R5 8 0
       34 LOADN                            R6 256
       35 SETTABLEKS                       R6 R5 K23 ["MAX_REASON_BYTES"]
       37 DUPCLOSURE                       R6 K24 [PROTO_0]
       38 CAPTURE                          VAL R3
       39 SETTABLEKS                       R6 R5 K25 ["getErrorCode"]
       41 DUPCLOSURE                       R6 K26 [PROTO_1]
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R0
       44 SETTABLEKS                       R6 R5 K27 ["createMountDir"]
       46 DUPCLOSURE                       R6 K28 [PROTO_2]
       47 SETTABLEKS                       R6 R5 K29 ["clampReason"]
       49 DUPCLOSURE                       R6 K30 [PROTO_4]
       50 SETTABLEKS                       R6 R5 K31 ["sortGrants"]
       52 RETURN                           R5 1
