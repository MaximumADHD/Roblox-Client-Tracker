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

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["hasRelativeSegment"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+2]
        6 LOADB                            R2 0
        7 RETURN                           R2 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["normalize"]
       11 MOVE                             R3 R0
       12 CALL                             R2 1 1
       13 MOVE                             R3 R1
       14 LOADNIL                          R4
       15 LOADNIL                          R5
       16 FORGPREP                         R3
       17 GETUPVAL                         R8 0
       18 GETTABLEKS                       R8 R8 K1 ["normalize"]
       20 GETTABLEKS                       R9 R7 K2 ["RealPath"]
       22 CALL                             R8 1 1
       23 GETTABLEKS                       R9 R7 K3 ["IsDirectory"]
       25 JUMPIFNOT                        R9 ; [+20]
       26 MOVE                             R10 R8
       27 LOADK                            R11 K4 ["/"]
       28 CONCAT                           R9 R10 R11
       29 LENGTH                           R10 R2
       30 LENGTH                           R11 R9
       31 JUMPIFNOTLT                      R11 R10 ; [+18]
       33 LOADN                            R12 1
       34 LENGTH                           R13 R9
       35 FASTCALL3                        STRING_SUB R2 R12 R13
       37 MOVE                             R11 R2
       38 GETIMPORT                        R10 K7 [string.sub]
       40 CALL                             R10 3 1
       41 JUMPIFNOTEQ                      R10 R9 ; [+8]
       43 LOADB                            R10 1
       44 RETURN                           R10 1
       45 JUMP                             ; [+4]
       46 JUMPIFNOTEQ                      R2 R8 ; [+3]
       48 LOADB                            R9 1
       49 RETURN                           R9 1
       50 FORGLOOP                         R3 2 ; [-34]
       52 LOADB                            R3 0
       53 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AssistantUI"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Guest"]
       17 GETTABLEKS                       R3 R3 K11 ["Environment"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Util"]
       24 GETTABLEKS                       R4 R4 K13 ["LocalFilePath"]
       26 CALL                             R3 1 1
       27 NEWTABLE                         R4 0 5
       29 LOADK                            R5 K14 ["RATE_LIMITED"]
       30 LOADK                            R6 K15 ["ACCESS_DENIED"]
       31 LOADK                            R7 K16 ["INVALID_PATH"]
       32 LOADK                            R8 K17 ["INVALID_OPTION"]
       33 LOADK                            R9 K18 ["IO_ERROR"]
       34 SETLIST                          R4 R5 5 [1]
       36 DUPTABLE                         R5 K23 [{["directory"] = "Directories", ["files"] = "Files"}]
       37 NEWTABLE                         R6 8 0
       39 LOADN                            R7 256
       40 SETTABLEKS                       R7 R6 K24 ["MAX_REASON_BYTES"]
       42 DUPCLOSURE                       R7 K25 [PROTO_0]
       43 CAPTURE                          VAL R4
       44 SETTABLEKS                       R7 R6 K26 ["getErrorCode"]
       46 DUPCLOSURE                       R7 K27 [PROTO_1]
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R0
       49 SETTABLEKS                       R7 R6 K28 ["createMountDir"]
       51 DUPCLOSURE                       R7 K29 [PROTO_2]
       52 SETTABLEKS                       R7 R6 K30 ["clampReason"]
       54 DUPCLOSURE                       R7 K31 [PROTO_4]
       55 SETTABLEKS                       R7 R6 K32 ["sortGrants"]
       57 DUPCLOSURE                       R7 K33 [PROTO_5]
       58 CAPTURE                          VAL R3
       59 SETTABLEKS                       R7 R6 K34 ["isPathGranted"]
       61 RETURN                           R6 1
