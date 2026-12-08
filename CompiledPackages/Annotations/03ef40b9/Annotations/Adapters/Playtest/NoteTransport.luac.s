PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["comment"] ; [+12]
        4 DUPTABLE                         R2 K3 [{[1] = "comment", ["context"]}]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K4 ["toPlaytestWire"]
        8 GETTABLEKS                       R4 R0 K2 ["context"]
       10 MOVE                             R5 R1
       11 CALL                             R3 2 1
       12 SETTABLEKS                       R3 R2 K2 ["context"]
       14 RETURN                           R2 1
       15 GETTABLEKS                       R2 R0 K0 ["kind"]
       17 JUMPIFNOTEQKS                    R2 K5 ["selection"] ; [+12]
       19 DUPTABLE                         R2 K6 [{[1] = "selection", ["context"]}]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K4 ["toPlaytestWire"]
       23 GETTABLEKS                       R4 R0 K2 ["context"]
       25 MOVE                             R5 R1
       26 CALL                             R3 2 1
       27 SETTABLEKS                       R3 R2 K2 ["context"]
       29 RETURN                           R2 1
       30 GETTABLEKS                       R2 R0 K0 ["kind"]
       32 JUMPIFNOTEQKS                    R2 K7 ["pen"] ; [+11]
       34 DUPTABLE                         R2 K8 [{[1] = "pen", ["context"]}]
       35 GETUPVAL                         R3 2
       36 GETTABLEKS                       R3 R3 K4 ["toPlaytestWire"]
       38 GETTABLEKS                       R4 R0 K2 ["context"]
       40 CALL                             R3 1 1
       41 SETTABLEKS                       R3 R2 K2 ["context"]
       43 RETURN                           R2 1
       44 GETIMPORT                        R2 K10 [error]
       46 LOADK                            R3 K11 ["Unsupported annotation kind"]
       47 CALL                             R2 1 0
       48 RETURN                           R0 0

PROTO_1:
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
       40 DUPTABLE                         R4 K12 [{"metadata", "anchor", "toolContext"}]
       41 SETTABLEKS                       R2 R4 K0 ["metadata"]
       43 SETTABLEKS                       R3 R4 K5 ["anchor"]
       45 GETUPVAL                         R5 1
       46 MOVE                             R6 R0
       47 MOVE                             R7 R1
       48 CALL                             R5 2 1
       49 SETTABLEKS                       R5 R4 K11 ["toolContext"]
       51 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R4 2
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_3:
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
       41 GETTABLEKS                       R5 R0 K10 ["toolContext"]
       43 GETTABLEKS                       R6 R5 K5 ["kind"]
       45 JUMPIFNOTEQKS                    R6 K11 ["comment"] ; [+15]
       47 DUPTABLE                         R6 K13 [{["kind"] = "comment", ["metadata"], ["context"]}]
       48 SETTABLEKS                       R4 R6 K3 ["metadata"]
       50 GETUPVAL                         R7 1
       51 GETTABLEKS                       R7 R7 K14 ["fromPlaytestWire"]
       53 GETTABLEKS                       R8 R5 K12 ["context"]
       55 MOVE                             R9 R3
       56 CALL                             R7 2 1
       57 SETTABLEKS                       R7 R6 K12 ["context"]
       59 LOADNIL                          R7
       60 RETURN                           R6 2
       61 GETTABLEKS                       R6 R5 K5 ["kind"]
       63 JUMPIFNOTEQKS                    R6 K15 ["selection"] ; [+15]
       65 DUPTABLE                         R6 K16 [{["kind"] = "selection", ["metadata"], ["context"]}]
       66 SETTABLEKS                       R4 R6 K3 ["metadata"]
       68 GETUPVAL                         R7 2
       69 GETTABLEKS                       R7 R7 K14 ["fromPlaytestWire"]
       71 GETTABLEKS                       R8 R5 K12 ["context"]
       73 MOVE                             R9 R3
       74 CALL                             R7 2 1
       75 SETTABLEKS                       R7 R6 K12 ["context"]
       77 LOADNIL                          R7
       78 RETURN                           R6 2
       79 GETTABLEKS                       R6 R5 K5 ["kind"]
       81 JUMPIFNOTEQKS                    R6 K17 ["pen"] ; [+14]
       83 DUPTABLE                         R6 K18 [{["kind"] = "pen", ["metadata"], ["context"]}]
       84 SETTABLEKS                       R4 R6 K3 ["metadata"]
       86 GETUPVAL                         R7 3
       87 GETTABLEKS                       R7 R7 K14 ["fromPlaytestWire"]
       89 GETTABLEKS                       R8 R5 K12 ["context"]
       91 CALL                             R7 1 1
       92 SETTABLEKS                       R7 R6 K12 ["context"]
       94 LOADNIL                          R7
       95 RETURN                           R6 2
       96 LOADNIL                          R6
       97 LOADK                            R7 K19 ["The note has an unsupported kind."]
       98 RETURN                           R6 2

PROTO_4:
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
       38 GETTABLEKS                       R5 R5 K13 ["Comment"]
       40 GETTABLEKS                       R5 R5 K7 ["Persistence"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K12 ["Tools"]
       47 GETTABLEKS                       R6 R6 K13 ["Comment"]
       49 GETTABLEKS                       R6 R6 K11 ["Types"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K12 ["Tools"]
       56 GETTABLEKS                       R7 R7 K14 ["Selection"]
       58 GETTABLEKS                       R7 R7 K7 ["Persistence"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K12 ["Tools"]
       65 GETTABLEKS                       R8 R8 K14 ["Selection"]
       67 GETTABLEKS                       R8 R8 K11 ["Types"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K12 ["Tools"]
       74 GETTABLEKS                       R9 R9 K15 ["Draw"]
       76 GETTABLEKS                       R9 R9 K7 ["Persistence"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K12 ["Tools"]
       83 GETTABLEKS                       R10 R10 K15 ["Draw"]
       85 GETTABLEKS                       R10 R10 K11 ["Types"]
       87 CALL                             R9 1 1
       88 DUPCLOSURE                       R10 K16 [PROTO_0]
       89 CAPTURE                          VAL R4
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R8
       92 DUPCLOSURE                       R11 K17 [PROTO_1]
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R10
       95 DUPCLOSURE                       R12 K18 [PROTO_3]
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R6
       99 CAPTURE                          VAL R8
      100 DUPCLOSURE                       R13 K19 [PROTO_4]
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R12
      103 DUPTABLE                         R14 K22 [{"toWire", "fromWire"}]
      104 SETTABLEKS                       R11 R14 K20 ["toWire"]
      106 SETTABLEKS                       R13 R14 K21 ["fromWire"]
      108 RETURN                           R14 1
