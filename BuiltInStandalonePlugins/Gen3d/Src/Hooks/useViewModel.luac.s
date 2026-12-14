PROTO_0:
        0 DUPTABLE                         R0 K13 [{[1] = "Idle", ["requestId"] = "", ["prompt"] = "", ["model"], ["autoSelectView"] = True, ["slots"], ["pickedSlotIndex"] = , ["errorMessage"] = , ["failureReason"] = }]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K14 ["Constants"]
        4 GETTABLEKS                       R1 R1 K15 ["DEFAULT_TEXTURE_GEN_MODEL"]
        6 SETTABLEKS                       R1 R0 K5 ["model"]
        8 NEWTABLE                         R1 0 0
       10 SETTABLEKS                       R1 R0 K8 ["slots"]
       12 RETURN                           R0 1

PROTO_1:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["editSessionId"]
        3 GETUPVAL                         R3 0
        4 JUMPIFNOTEQ                      R2 R3 ; [+7]
        6 GETTABLEKS                       R2 R0 K1 ["visible"]
        8 JUMPIFEQKB                       R2 TRUE ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["sendIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Hide"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["subscribe"]
        5 GETUPVAL                         R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R0 2 1
        9 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["View"]
        3 GETTABLEKS                       R4 R4 K1 ["sendIntent"]
        5 GETUPVAL                         R5 1
        6 GETUPVAL                         R6 2
        7 GETTABLEKS                       R6 R6 K2 ["StartGeneration"]
        9 MOVE                             R7 R0
       10 MOVE                             R8 R1
       11 MOVE                             R9 R2
       12 MOVE                             R10 R3
       13 CALL                             R4 6 0
       14 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["View"]
        3 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["PickSlot"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["sendIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Cancel"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["View"]
        3 GETTABLEKS                       R2 R2 K1 ["sendIntent"]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K2 ["StartBatch"]
        9 MOVE                             R5 R0
       10 MOVE                             R6 R1
       11 CALL                             R2 4 0
       12 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["View"]
        3 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["SetPrompt"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["View"]
        3 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["SetModel"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["View"]
        3 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["SetAutoSelectView"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["View"]
        3 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["SetKeepExistingUv"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["sendIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["PickReferenceImage"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["sendIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["ClearReferenceImage"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R0 K10 [{"startGeneration", "pickSlot", "cancel", "startBatch", "setPrompt", "setModel", "setAutoSelectView", "setKeepExistingUv", "pickReferenceImage", "clearReferenceImage"}]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 SETTABLEKS                       R1 R0 K0 ["startGeneration"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 SETTABLEKS                       R1 R0 K1 ["pickSlot"]
       13 NEWCLOSURE                       R1 P2
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U2
       17 SETTABLEKS                       R1 R0 K2 ["cancel"]
       19 NEWCLOSURE                       R1 P3
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 SETTABLEKS                       R1 R0 K3 ["startBatch"]
       25 NEWCLOSURE                       R1 P4
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          UPVAL U2
       29 SETTABLEKS                       R1 R0 K4 ["setPrompt"]
       31 NEWCLOSURE                       R1 P5
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U2
       35 SETTABLEKS                       R1 R0 K5 ["setModel"]
       37 NEWCLOSURE                       R1 P6
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          UPVAL U2
       41 SETTABLEKS                       R1 R0 K6 ["setAutoSelectView"]
       43 NEWCLOSURE                       R1 P7
       44 CAPTURE                          UPVAL U0
       45 CAPTURE                          UPVAL U1
       46 CAPTURE                          UPVAL U2
       47 SETTABLEKS                       R1 R0 K7 ["setKeepExistingUv"]
       49 NEWCLOSURE                       R1 P8
       50 CAPTURE                          UPVAL U0
       51 CAPTURE                          UPVAL U1
       52 CAPTURE                          UPVAL U2
       53 SETTABLEKS                       R1 R0 K8 ["pickReferenceImage"]
       55 NEWCLOSURE                       R1 P9
       56 CAPTURE                          UPVAL U0
       57 CAPTURE                          UPVAL U1
       58 CAPTURE                          UPVAL U2
       59 SETTABLEKS                       R1 R0 K9 ["clearReferenceImage"]
       61 RETURN                           R0 1

PROTO_16:
        0 DUPTABLE                         R0 K9 [{[1], ["generation"], ["batch"], ["activeGenerationUniqueIds"], ["referenceImage"], ["pickReferenceImage"], ["clearReferenceImage"], ["endSession"] = }]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["selection"]
        4 DUPTABLE                         R1 K18 [{"state", "startGeneration", "setPrompt", "setModel", "setAutoSelectView", "setKeepExistingUv", "pickSlot", "cancel"}]
        5 GETUPVAL                         R2 1
        6 SETTABLEKS                       R2 R1 K10 ["state"]
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K11 ["startGeneration"]
       11 SETTABLEKS                       R2 R1 K11 ["startGeneration"]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K12 ["setPrompt"]
       16 SETTABLEKS                       R2 R1 K12 ["setPrompt"]
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K13 ["setModel"]
       21 SETTABLEKS                       R2 R1 K13 ["setModel"]
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K14 ["setAutoSelectView"]
       26 SETTABLEKS                       R2 R1 K14 ["setAutoSelectView"]
       28 GETUPVAL                         R2 2
       29 GETTABLEKS                       R2 R2 K15 ["setKeepExistingUv"]
       31 SETTABLEKS                       R2 R1 K15 ["setKeepExistingUv"]
       33 GETUPVAL                         R2 2
       34 GETTABLEKS                       R2 R2 K16 ["pickSlot"]
       36 SETTABLEKS                       R2 R1 K16 ["pickSlot"]
       38 GETUPVAL                         R2 2
       39 GETTABLEKS                       R2 R2 K17 ["cancel"]
       41 SETTABLEKS                       R2 R1 K17 ["cancel"]
       43 SETTABLEKS                       R1 R0 K1 ["generation"]
       45 DUPTABLE                         R1 K20 [{"startBatch"}]
       46 GETUPVAL                         R2 2
       47 GETTABLEKS                       R2 R2 K19 ["startBatch"]
       49 SETTABLEKS                       R2 R1 K19 ["startBatch"]
       51 SETTABLEKS                       R1 R0 K2 ["batch"]
       53 GETUPVAL                         R1 3
       54 SETTABLEKS                       R1 R0 K3 ["activeGenerationUniqueIds"]
       56 GETUPVAL                         R1 4
       57 SETTABLEKS                       R1 R0 K4 ["referenceImage"]
       59 GETUPVAL                         R1 2
       60 GETTABLEKS                       R1 R1 K5 ["pickReferenceImage"]
       62 SETTABLEKS                       R1 R0 K5 ["pickReferenceImage"]
       64 GETUPVAL                         R1 2
       65 GETTABLEKS                       R1 R1 K6 ["clearReferenceImage"]
       67 SETTABLEKS                       R1 R0 K6 ["clearReferenceImage"]
       69 RETURN                           R0 1

PROTO_17:
        0 LOADNIL                          R4
        1 LOADB                            R5 0
        2 GETUPVAL                         R6 0
        3 JUMPIFNOT                        R6 ; [+19]
        4 GETUPVAL                         R6 1
        5 MOVE                             R7 R0
        6 GETUPVAL                         R8 2
        7 GETTABLEKS                       R8 R8 K0 ["View"]
        9 GETTABLEKS                       R8 R8 K1 ["subscribe"]
       11 MOVE                             R9 R2
       12 NEWCLOSURE                       R10 P0
       13 CAPTURE                          VAL R1
       14 NEWCLOSURE                       R11 P1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U3
       18 MOVE                             R12 R3
       19 CALL                             R6 6 2
       20 MOVE                             R4 R6
       21 MOVE                             R5 R7
       22 JUMP                             ; [+19]
       23 GETUPVAL                         R6 4
       24 GETTABLEKS                       R6 R6 K2 ["useState"]
       26 LOADNIL                          R7
       27 CALL                             R6 1 2
       28 GETUPVAL                         R8 4
       29 GETTABLEKS                       R8 R8 K3 ["useEffect"]
       31 NEWCLOSURE                       R9 P2
       32 CAPTURE                          UPVAL U2
       33 CAPTURE                          VAL R0
       34 CAPTURE                          VAL R7
       35 NEWTABLE                         R10 0 1
       37 MOVE                             R11 R0
       38 SETLIST                          R10 R11 1 [1]
       40 CALL                             R8 2 0
       41 MOVE                             R4 R6
       42 GETUPVAL                         R6 4
       43 GETTABLEKS                       R6 R6 K4 ["useMemo"]
       45 NEWCLOSURE                       R7 P3
       46 CAPTURE                          UPVAL U2
       47 CAPTURE                          VAL R0
       48 CAPTURE                          UPVAL U3
       49 NEWTABLE                         R8 0 1
       51 MOVE                             R9 R0
       52 SETLIST                          R8 R9 1 [1]
       54 CALL                             R6 2 1
       55 JUMPIFNOT                        R4 ; [+3]
       56 GETTABLEKS                       R7 R4 K5 ["selection"]
       58 JUMP                             ; [+1]
       59 GETUPVAL                         R7 5
       60 JUMPIFNOT                        R4 ; [+3]
       61 GETTABLEKS                       R8 R4 K6 ["generation"]
       63 JUMP                             ; [+2]
       64 GETUPVAL                         R8 6
       65 CALL                             R8 0 1
       66 JUMPIFNOT                        R4 ; [+6]
       67 GETTABLEKS                       R10 R4 K7 ["activeGenerationUniqueIds"]
       69 JUMPIFNOT                        R10 ; [+3]
       70 GETTABLEKS                       R9 R4 K7 ["activeGenerationUniqueIds"]
       72 JUMP                             ; [+2]
       73 NEWTABLE                         R9 0 0
       75 GETUPVAL                         R11 0
       76 JUMPIFNOT                        R11 ; [+2]
       77 MOVE                             R10 R5
       78 JUMP                             ; [+14]
       79 LOADB                            R10 0
       80 JUMPIFEQKNIL                     R4 ; [+12]
       82 LOADB                            R10 0
       83 GETTABLEKS                       R11 R4 K8 ["editSessionId"]
       85 JUMPIFNOTEQ                      R11 R1 ; [+7]
       87 GETTABLEKS                       R11 R4 K9 ["visible"]
       89 JUMPIFEQKB                       R11 TRUE ; [+2]
       91 LOADB                            R10 0 +1
       92 LOADB                            R10 1
       93 JUMPIFNOT                        R4 ; [+6]
       94 GETTABLEKS                       R12 R4 K10 ["referenceImage"]
       96 JUMPIFNOT                        R12 ; [+3]
       97 GETTABLEKS                       R11 R4 K10 ["referenceImage"]
       99 JUMP                             ; [+1]
      100 GETUPVAL                         R11 7
      101 GETUPVAL                         R12 4
      102 GETTABLEKS                       R12 R12 K4 ["useMemo"]
      104 NEWCLOSURE                       R13 P4
      105 CAPTURE                          VAL R7
      106 CAPTURE                          VAL R8
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R9
      109 CAPTURE                          VAL R11
      110 NEWTABLE                         R14 0 5
      112 MOVE                             R15 R7
      113 MOVE                             R16 R8
      114 MOVE                             R17 R9
      115 MOVE                             R18 R11
      116 MOVE                             R19 R6
      117 SETLIST                          R14 R15 5 [1]
      119 CALL                             R12 2 1
      120 DUPTABLE                         R13 K12 [{"visible", "value"}]
      121 SETTABLEKS                       R10 R13 K9 ["visible"]
      123 SETTABLEKS                       R12 R13 K11 ["value"]
      125 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["CrossDMViewModel"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Contexts"]
       36 GETTABLEKS                       R5 R5 K13 ["GenViewModelContext"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Packages"]
       43 GETTABLEKS                       R6 R6 K14 ["Gen3dCore"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K8 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Hooks"]
       52 GETTABLEKS                       R7 R7 K16 ["usePublishedViewModel"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K17 ["Bin"]
       59 GETTABLEKS                       R8 R8 K18 ["Common"]
       61 GETTABLEKS                       R8 R8 K19 ["defineLuaFlags"]
       63 CALL                             R7 1 1
       64 GETTABLEKS                       R8 R7 K20 ["getFFlagGen3dExclusivePopups"]
       66 CALL                             R8 0 1
       67 GETTABLEKS                       R9 R3 K21 ["Intents"]
       69 DUPTABLE                         R10 K26 [{["kind"] = "none", ["count"] = 0}]
       70 DUPTABLE                         R11 K29 [{["status"] = "None"}]
       71 DUPCLOSURE                       R12 K30 [PROTO_0]
       72 CAPTURE                          VAL R5
       73 DUPCLOSURE                       R13 K31 [PROTO_17]
       74 CAPTURE                          VAL R8
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R9
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R10
       80 CAPTURE                          VAL R12
       81 CAPTURE                          VAL R11
       82 RETURN                           R13 1
