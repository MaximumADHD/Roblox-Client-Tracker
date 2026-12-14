PROTO_0:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R2
        3 RETURN                           R2 1
        4 GETTABLEKS                       R2 R0 K0 ["captures"]
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETTABLEKS                       R7 R6 K1 ["context"]
       11 GETTABLEKS                       R7 R7 K2 ["kind"]
       13 JUMPIFNOTEQ                      R7 R1 ; [+2]
       15 RETURN                           R6 1
       16 FORGLOOP                         R2 2 ; [-8]
       18 LOADNIL                          R2
       19 RETURN                           R2 1

PROTO_1:
        0 LENGTH                           R4 R1
        1 LOADN                            R5 0
        2 JUMPIFLT                         R5 R4 ; [+2]
        4 LOADB                            R3 0 +1
        5 LOADB                            R3 1
        6 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        8 LOADK                            R4 K0 ["A note draft needs at least one capture"]
        9 GETIMPORT                        R2 K2 [assert]
       11 CALL                             R2 2 0
       12 GETTABLEN                        R2 R1 1
       13 LOADNIL                          R3
       14 LOADB                            R4 0
       15 MOVE                             R5 R1
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 GETTABLEKS                       R10 R9 K3 ["anchorsNote"]
       21 JUMPIFNOT                        R10 ; [+1]
       22 MOVE                             R2 R9
       23 MOVE                             R10 R3
       24 JUMPIF                           R10 ; [+2]
       25 GETTABLEKS                       R10 R9 K4 ["view"]
       27 MOVE                             R3 R10
       28 MOVE                             R10 R4
       29 JUMPIF                           R10 ; [+2]
       30 GETTABLEKS                       R10 R9 K5 ["requiresScreenshot"]
       32 MOVE                             R4 R10
       33 FORGLOOP                         R5 2 ; [-15]
       35 DUPTABLE                         R5 K9 [{"text", "captures", "anchor", "view", "requiresScreenshot"}]
       36 SETTABLEKS                       R0 R5 K6 ["text"]
       38 SETTABLEKS                       R1 R5 K7 ["captures"]
       40 GETTABLEKS                       R6 R2 K8 ["anchor"]
       42 SETTABLEKS                       R6 R5 K8 ["anchor"]
       44 SETTABLEKS                       R3 R5 K4 ["view"]
       46 SETTABLEKS                       R4 R5 K5 ["requiresScreenshot"]
       48 RETURN                           R5 1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 LOADB                            R3 0
        3 JUMPIFNOT                        R0 ; [+33]
        4 GETTABLEKS                       R4 R0 K0 ["captures"]
        6 LOADNIL                          R5
        7 LOADNIL                          R6
        8 FORGPREP                         R4
        9 GETTABLEKS                       R9 R8 K1 ["context"]
       11 GETTABLEKS                       R9 R9 K2 ["kind"]
       13 GETTABLEKS                       R10 R1 K1 ["context"]
       15 GETTABLEKS                       R10 R10 K2 ["kind"]
       17 JUMPIFNOTEQ                      R9 R10 ; [+10]
       19 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
       21 MOVE                             R10 R2
       22 MOVE                             R11 R1
       23 GETIMPORT                        R9 K5 [table.insert]
       25 CALL                             R9 2 0
       26 LOADB                            R3 1
       27 JUMP                             ; [+7]
       28 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       30 MOVE                             R10 R2
       31 MOVE                             R11 R8
       32 GETIMPORT                        R9 K5 [table.insert]
       34 CALL                             R9 2 0
       35 FORGLOOP                         R4 2 ; [-27]
       37 JUMPIF                           R3 ; [+7]
       38 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
       40 MOVE                             R5 R2
       41 MOVE                             R6 R1
       42 GETIMPORT                        R4 K5 [table.insert]
       44 CALL                             R4 2 0
       45 GETUPVAL                         R4 0
       46 JUMPIFNOT                        R0 ; [+3]
       47 GETTABLEKS                       R5 R0 K6 ["text"]
       49 JUMP                             ; [+1]
       50 LOADK                            R5 K7 [""]
       51 MOVE                             R6 R2
       52 CALL                             R4 2 1
       53 RETURN                           R4 1

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R0 K0 ["captures"]
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 GETTABLEKS                       R8 R7 K1 ["context"]
        9 GETTABLEKS                       R8 R8 K2 ["kind"]
       11 JUMPIFEQ                         R8 R1 ; [+8]
       13 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       15 MOVE                             R9 R2
       16 MOVE                             R10 R7
       17 GETIMPORT                        R8 K5 [table.insert]
       19 CALL                             R8 2 0
       20 FORGLOOP                         R3 2 ; [-14]
       22 LENGTH                           R4 R2
       23 LOADN                            R5 0
       24 JUMPIFNOTLT                      R5 R4 ; [+7]
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R4 R0 K6 ["text"]
       29 MOVE                             R5 R2
       30 CALL                             R3 2 1
       31 RETURN                           R3 1
       32 LOADNIL                          R3
       33 RETURN                           R3 1

PROTO_4:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R1 R2 K3 ["text"]
        6 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Notes"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K7 ["Types"]
       20 CALL                             R2 1 1
       21 DUPCLOSURE                       R3 K9 [PROTO_0]
       22 DUPCLOSURE                       R4 K10 [PROTO_1]
       23 DUPCLOSURE                       R5 K11 [PROTO_2]
       24 CAPTURE                          VAL R4
       25 DUPCLOSURE                       R6 K12 [PROTO_3]
       26 CAPTURE                          VAL R4
       27 DUPCLOSURE                       R7 K13 [PROTO_4]
       28 DUPTABLE                         R8 K18 [{"findCapture", "withCapture", "withoutCapture", "withText"}]
       29 SETTABLEKS                       R3 R8 K14 ["findCapture"]
       31 SETTABLEKS                       R5 R8 K15 ["withCapture"]
       33 SETTABLEKS                       R6 R8 K16 ["withoutCapture"]
       35 SETTABLEKS                       R7 R8 K17 ["withText"]
       37 RETURN                           R8 1
