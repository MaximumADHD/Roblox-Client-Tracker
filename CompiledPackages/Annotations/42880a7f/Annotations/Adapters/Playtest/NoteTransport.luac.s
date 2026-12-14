PROTO_0:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["all"]
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLEKS                       R9 R7 K1 ["kind"]
       10 GETTABLE                         R8 R0 R9
       11 JUMPIFEQKNIL                     R8 ; [+9]
       13 GETTABLEKS                       R9 R7 K1 ["kind"]
       15 GETTABLEKS                       R10 R7 K2 ["toPlaytestWire"]
       17 MOVE                             R11 R8
       18 MOVE                             R12 R1
       19 CALL                             R10 2 1
       20 SETTABLE                         R10 R2 R9
       21 FORGLOOP                         R3 2 ; [-14]
       23 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["all"]
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLEKS                       R9 R7 K1 ["kind"]
       10 GETTABLE                         R8 R0 R9
       11 JUMPIFEQKNIL                     R8 ; [+9]
       13 GETTABLEKS                       R9 R7 K1 ["kind"]
       15 GETTABLEKS                       R10 R7 K2 ["fromPlaytestWire"]
       17 MOVE                             R11 R8
       18 MOVE                             R12 R1
       19 CALL                             R10 2 1
       20 SETTABLE                         R10 R2 R9
       21 FORGLOOP                         R3 2 ; [-14]
       23 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["metadata"]
        2 GETTABLEKS                       R1 R1 K1 ["captureMode"]
        4 GETIMPORT                        R2 K4 [table.clone]
        6 GETTABLEKS                       R3 R0 K0 ["metadata"]
        8 CALL                             R2 1 1
        9 LOADNIL                          R3
       10 GETTABLEKS                       R4 R2 K5 ["anchor"]
       12 GETTABLEKS                       R4 R4 K6 ["kind"]
       14 JUMPIFNOTEQKS                    R4 K7 ["world"] ; [+25]
       16 GETIMPORT                        R4 K4 [table.clone]
       18 GETTABLEKS                       R5 R2 K5 ["anchor"]
       20 CALL                             R4 1 1
       21 GETTABLEKS                       R5 R4 K8 ["target"]
       23 JUMPIFEQKNIL                     R5 ; [+11]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K9 ["fromInstance"]
       28 GETTABLEKS                       R6 R4 K8 ["target"]
       30 MOVE                             R7 R1
       31 GETTABLEKS                       R8 R4 K10 ["position"]
       33 CALL                             R5 3 1
       34 MOVE                             R3 R5
       35 LOADNIL                          R5
       36 SETTABLEKS                       R5 R4 K8 ["target"]
       38 SETTABLEKS                       R4 R2 K5 ["anchor"]
       40 DUPTABLE                         R4 K12 [{"metadata", "anchor", "toolContexts"}]
       41 SETTABLEKS                       R2 R4 K0 ["metadata"]
       43 SETTABLEKS                       R3 R4 K5 ["anchor"]
       45 GETUPVAL                         R5 1
       46 GETTABLEKS                       R6 R0 K13 ["contexts"]
       48 MOVE                             R7 R1
       49 CALL                             R5 2 1
       50 SETTABLEKS                       R5 R4 K11 ["toolContexts"]
       52 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R4 2
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_4:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R2
        4 GETIMPORT                        R4 K2 [table.clone]
        6 GETTABLEKS                       R5 R0 K3 ["metadata"]
        8 CALL                             R4 1 1
        9 GETTABLEKS                       R5 R4 K4 ["anchor"]
       11 GETTABLEKS                       R5 R5 K5 ["kind"]
       13 JUMPIFNOTEQKS                    R5 K6 ["world"] ; [+27]
       15 GETTABLEKS                       R5 R0 K4 ["anchor"]
       17 JUMPIFEQKNIL                     R5 ; [+23]
       19 GETIMPORT                        R5 K2 [table.clone]
       21 GETTABLEKS                       R6 R4 K4 ["anchor"]
       23 CALL                             R5 1 1
       24 GETTABLEKS                       R8 R0 K4 ["anchor"]
       26 GETUPVAL                         R9 0
       27 GETTABLEKS                       R9 R9 K7 ["resolve"]
       29 MOVE                             R10 R8
       30 MOVE                             R11 R1
       31 MOVE                             R12 R2
       32 CALL                             R9 3 2
       33 MOVE                             R6 R9
       34 MOVE                             R7 R10
       35 SETTABLEKS                       R6 R5 K8 ["target"]
       37 SETTABLEKS                       R7 R5 K9 ["targetPlaytestMatch"]
       39 SETTABLEKS                       R5 R4 K4 ["anchor"]
       41 GETUPVAL                         R5 1
       42 GETTABLEKS                       R6 R0 K10 ["toolContexts"]
       44 MOVE                             R7 R3
       45 CALL                             R5 2 1
       46 GETIMPORT                        R6 K12 [next]
       48 MOVE                             R7 R5
       49 CALL                             R6 1 1
       50 JUMPIFNOTEQKNIL                  R6 ; [+4]
       52 LOADNIL                          R6
       53 LOADK                            R7 K13 ["The note has no annotation the editor supports."]
       54 RETURN                           R6 2
       55 DUPTABLE                         R6 K15 [{"metadata", "contexts"}]
       56 SETTABLEKS                       R4 R6 K3 ["metadata"]
       58 SETTABLEKS                       R5 R6 K14 ["contexts"]
       60 LOADNIL                          R7
       61 RETURN                           R6 2

PROTO_5:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+5]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["lookUpUniqueId"]
        5 MOVE                             R4 R1
        6 CALL                             R3 1 1
        7 GETUPVAL                         R5 1
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 MOVE                             R8 R3
       11 FASTPCALL                        pcall 4 ; [+2]
       12 GETIMPORT                        R4 K2 [pcall]
       14 CALL                             R4 4 3
       15 JUMPIF                           R4 ; [+15]
       16 GETIMPORT                        R7 K4 [warn]
       18 LOADK                            R8 K5 ["Could not read a playtest annotation note: %*"]
       19 FASTCALL1                        TOSTRING R5 ; [+3]
       20 MOVE                             R11 R5
       21 GETIMPORT                        R10 K7 [tostring]
       23 CALL                             R10 1 1
       24 NAMECALL                         R8 R8 K8 ["format"]
       26 CALL                             R8 2 1
       27 CALL                             R7 1 0
       28 LOADNIL                          R7
       29 LOADK                            R8 K9 ["The note couldn't be read."]
       30 RETURN                           R7 2
       31 RETURN                           R5 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Adapters"]
       11 GETTABLEKS                       R2 R2 K7 ["Persistence"]
       13 GETTABLEKS                       R2 R2 K8 ["CommonTypes"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Adapters"]
       20 GETTABLEKS                       R3 R3 K9 ["Playtest"]
       22 GETTABLEKS                       R3 R3 K10 ["InstanceReference"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Adapters"]
       29 GETTABLEKS                       R4 R4 K7 ["Persistence"]
       31 GETTABLEKS                       R4 R4 K11 ["Types"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K12 ["Tools"]
       38 GETTABLEKS                       R5 R5 K13 ["ToolPersistence"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K12 ["Tools"]
       45 GETTABLEKS                       R6 R6 K11 ["Types"]
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K14 [PROTO_0]
       49 CAPTURE                          VAL R4
       50 DUPCLOSURE                       R7 K15 [PROTO_1]
       51 CAPTURE                          VAL R4
       52 DUPCLOSURE                       R8 K16 [PROTO_2]
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R6
       55 DUPCLOSURE                       R9 K17 [PROTO_4]
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R7
       58 DUPCLOSURE                       R10 K18 [PROTO_5]
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R9
       61 DUPTABLE                         R11 K21 [{"toWire", "fromWire"}]
       62 SETTABLEKS                       R8 R11 K19 ["toWire"]
       64 SETTABLEKS                       R10 R11 K20 ["fromWire"]
       66 RETURN                           R11 1
