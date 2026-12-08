PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["subscribePopup"]
        5 GETUPVAL                         R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_2:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 JUMPIFNOT                        R1 ; [+10]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["View"]
        6 GETTABLEKS                       R1 R1 K1 ["sendSessionIntent"]
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R3 0
       10 MOVE                             R4 R0
       11 GETVARARGS                       R5 -1
       12 CALL                             R1 -1 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+16]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["BoxSessions"]
        5 GETTABLEKS                       R1 R1 K1 ["Edit"]
        7 GETTABLEKS                       R1 R1 K2 ["sendIntent"]
        9 GETUPVAL                         R2 2
       10 GETUPVAL                         R3 3
       11 GETTABLEKS                       R3 R3 K3 ["Intents"]
       13 GETTABLEKS                       R3 R3 K4 ["Action"]
       15 GETUPVAL                         R4 0
       16 MOVE                             R5 R0
       17 CALL                             R1 4 0
       18 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetPrompt"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["AddPromptImage"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["RemovePromptImage"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetOptions"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["GenerateReferences"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SelectReference"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Generate"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Revert"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+16]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["BoxSessions"]
        8 GETTABLEKS                       R1 R1 K2 ["Edit"]
       10 GETTABLEKS                       R1 R1 K3 ["sendIntent"]
       12 GETUPVAL                         R2 3
       13 GETUPVAL                         R3 4
       14 GETTABLEKS                       R3 R3 K4 ["Intents"]
       16 GETTABLEKS                       R3 R3 K5 ["Action"]
       18 GETUPVAL                         R4 1
       19 MOVE                             R5 R0
       20 CALL                             R1 4 0
       21 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Accept"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+16]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["BoxSessions"]
        8 GETTABLEKS                       R1 R1 K2 ["Edit"]
       10 GETTABLEKS                       R1 R1 K3 ["sendIntent"]
       12 GETUPVAL                         R2 3
       13 GETUPVAL                         R3 4
       14 GETTABLEKS                       R3 R3 K4 ["Intents"]
       16 GETTABLEKS                       R3 R3 K5 ["Action"]
       18 GETUPVAL                         R4 1
       19 MOVE                             R5 R0
       20 CALL                             R1 4 0
       21 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Discard"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Close"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_16:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 NEWCLOSURE                       R1 P1
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 DUPTABLE                         R2 K12 [{"setPrompt", "addPromptImage", "removePromptImage", "setOptions", "generateReferences", "selectReference", "generate", "cancel", "revert", "accept", "discard", "close"}]
       10 NEWCLOSURE                       R3 P2
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U4
       13 SETTABLEKS                       R3 R2 K0 ["setPrompt"]
       15 NEWCLOSURE                       R3 P3
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U4
       18 SETTABLEKS                       R3 R2 K1 ["addPromptImage"]
       20 NEWCLOSURE                       R3 P4
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R3 R2 K2 ["removePromptImage"]
       25 NEWCLOSURE                       R3 P5
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U4
       28 SETTABLEKS                       R3 R2 K3 ["setOptions"]
       30 NEWCLOSURE                       R3 P6
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U4
       33 SETTABLEKS                       R3 R2 K4 ["generateReferences"]
       35 NEWCLOSURE                       R3 P7
       36 CAPTURE                          VAL R0
       37 CAPTURE                          UPVAL U4
       38 SETTABLEKS                       R3 R2 K5 ["selectReference"]
       40 NEWCLOSURE                       R3 P8
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U4
       43 SETTABLEKS                       R3 R2 K6 ["generate"]
       45 NEWCLOSURE                       R3 P9
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U4
       48 SETTABLEKS                       R3 R2 K7 ["cancel"]
       50 NEWCLOSURE                       R3 P10
       51 CAPTURE                          UPVAL U5
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          UPVAL U1
       54 CAPTURE                          UPVAL U2
       55 CAPTURE                          UPVAL U3
       56 SETTABLEKS                       R3 R2 K8 ["revert"]
       58 NEWCLOSURE                       R3 P11
       59 CAPTURE                          UPVAL U5
       60 CAPTURE                          UPVAL U0
       61 CAPTURE                          UPVAL U1
       62 CAPTURE                          UPVAL U2
       63 CAPTURE                          UPVAL U3
       64 SETTABLEKS                       R3 R2 K9 ["accept"]
       66 NEWCLOSURE                       R3 P12
       67 CAPTURE                          VAL R0
       68 CAPTURE                          UPVAL U4
       69 SETTABLEKS                       R3 R2 K10 ["discard"]
       71 NEWCLOSURE                       R3 P13
       72 CAPTURE                          VAL R0
       73 CAPTURE                          UPVAL U4
       74 SETTABLEKS                       R3 R2 K11 ["close"]
       76 RETURN                           R2 1

PROTO_17:
        0 DUPTABLE                         R0 K18 [{"prompt", "promptImages", "options", "referenceSlots", "selectedReferenceIndex", "generation", "setPrompt", "addPromptImage", "removePromptImage", "setOptions", "generateReferences", "selectReference", "generate", "cancel", "revert", "accept", "discard", "close"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["prompt"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["promptImages"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["options"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["referenceSlots"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["selectedReferenceIndex"]
       16 GETUPVAL                         R1 5
       17 SETTABLEKS                       R1 R0 K5 ["generation"]
       19 GETUPVAL                         R1 6
       20 GETTABLEKS                       R1 R1 K6 ["setPrompt"]
       22 SETTABLEKS                       R1 R0 K6 ["setPrompt"]
       24 GETUPVAL                         R1 6
       25 GETTABLEKS                       R1 R1 K7 ["addPromptImage"]
       27 SETTABLEKS                       R1 R0 K7 ["addPromptImage"]
       29 GETUPVAL                         R1 6
       30 GETTABLEKS                       R1 R1 K8 ["removePromptImage"]
       32 SETTABLEKS                       R1 R0 K8 ["removePromptImage"]
       34 GETUPVAL                         R1 6
       35 GETTABLEKS                       R1 R1 K9 ["setOptions"]
       37 SETTABLEKS                       R1 R0 K9 ["setOptions"]
       39 GETUPVAL                         R1 6
       40 GETTABLEKS                       R1 R1 K10 ["generateReferences"]
       42 SETTABLEKS                       R1 R0 K10 ["generateReferences"]
       44 GETUPVAL                         R1 6
       45 GETTABLEKS                       R1 R1 K11 ["selectReference"]
       47 SETTABLEKS                       R1 R0 K11 ["selectReference"]
       49 GETUPVAL                         R1 6
       50 GETTABLEKS                       R1 R1 K12 ["generate"]
       52 SETTABLEKS                       R1 R0 K12 ["generate"]
       54 GETUPVAL                         R1 6
       55 GETTABLEKS                       R1 R1 K13 ["cancel"]
       57 SETTABLEKS                       R1 R0 K13 ["cancel"]
       59 GETUPVAL                         R1 6
       60 GETTABLEKS                       R1 R1 K14 ["revert"]
       62 SETTABLEKS                       R1 R0 K14 ["revert"]
       64 GETUPVAL                         R1 6
       65 GETTABLEKS                       R1 R1 K15 ["accept"]
       67 SETTABLEKS                       R1 R0 K15 ["accept"]
       69 GETUPVAL                         R1 6
       70 GETTABLEKS                       R1 R1 K16 ["discard"]
       72 SETTABLEKS                       R1 R0 K16 ["discard"]
       74 GETUPVAL                         R1 6
       75 GETTABLEKS                       R1 R1 K17 ["close"]
       77 SETTABLEKS                       R1 R0 K17 ["close"]
       79 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADNIL                          R3
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["useEffect"]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R3
       12 NEWTABLE                         R6 0 1
       14 MOVE                             R7 R0
       15 SETLIST                          R6 R7 1 [1]
       17 CALL                             R4 2 0
       18 JUMPIFNOT                        R2 ; [+6]
       19 GETTABLEKS                       R5 R2 K2 ["editSessionId"]
       21 JUMPIFNOTEQ                      R5 R1 ; [+3]
       23 MOVE                             R4 R2
       24 JUMP                             ; [+1]
       25 LOADNIL                          R4
       26 JUMPIFNOT                        R4 ; [+3]
       27 GETTABLEKS                       R5 R4 K3 ["sessionId"]
       29 JUMP                             ; [+1]
       30 LOADNIL                          R5
       31 JUMPIFNOT                        R4 ; [+3]
       32 GETTABLEKS                       R6 R4 K4 ["panel"]
       34 JUMP                             ; [+1]
       35 LOADNIL                          R6
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K5 ["useMemo"]
       39 NEWCLOSURE                       R8 P1
       40 CAPTURE                          VAL R5
       41 CAPTURE                          UPVAL U1
       42 CAPTURE                          VAL R0
       43 CAPTURE                          UPVAL U2
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U4
       46 NEWTABLE                         R9 0 2
       48 MOVE                             R10 R0
       49 MOVE                             R11 R5
       50 SETLIST                          R9 R10 2 [1]
       52 CALL                             R7 2 1
       53 LOADB                            R8 0
       54 JUMPIFEQKNIL                     R5 ; [+5]
       56 JUMPIFNOTEQKNIL                  R6 ; [+2]
       58 LOADB                            R8 0 +1
       59 LOADB                            R8 1
       60 JUMPIFNOT                        R6 ; [+3]
       61 GETTABLEKS                       R9 R6 K6 ["prompt"]
       63 JUMP                             ; [+1]
       64 LOADK                            R9 K7 [""]
       65 JUMPIFNOT                        R6 ; [+3]
       66 GETTABLEKS                       R10 R6 K8 ["promptImages"]
       68 JUMP                             ; [+3]
       69 GETUPVAL                         R10 1
       70 GETTABLEKS                       R10 R10 K9 ["NO_PROMPT_IMAGES"]
       72 JUMPIFNOT                        R6 ; [+3]
       73 GETTABLEKS                       R11 R6 K10 ["options"]
       75 JUMP                             ; [+3]
       76 GETUPVAL                         R11 1
       77 GETTABLEKS                       R11 R11 K11 ["DEFAULT_OPTIONS"]
       79 JUMPIFNOT                        R6 ; [+3]
       80 GETTABLEKS                       R12 R6 K12 ["referenceSlots"]
       82 JUMP                             ; [+1]
       83 GETUPVAL                         R12 5
       84 JUMPIFNOT                        R6 ; [+3]
       85 GETTABLEKS                       R13 R6 K13 ["selectedReferenceIndex"]
       87 JUMP                             ; [+1]
       88 LOADNIL                          R13
       89 JUMPIFNOT                        R6 ; [+3]
       90 GETTABLEKS                       R14 R6 K14 ["generation"]
       92 JUMP                             ; [+1]
       93 LOADNIL                          R14
       94 GETUPVAL                         R15 0
       95 GETTABLEKS                       R15 R15 K5 ["useMemo"]
       97 NEWCLOSURE                       R16 P2
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R10
      100 CAPTURE                          VAL R11
      101 CAPTURE                          VAL R12
      102 CAPTURE                          VAL R13
      103 CAPTURE                          VAL R14
      104 CAPTURE                          VAL R7
      105 NEWTABLE                         R17 0 7
      107 MOVE                             R18 R9
      108 MOVE                             R19 R10
      109 MOVE                             R20 R11
      110 MOVE                             R21 R12
      111 MOVE                             R22 R13
      112 MOVE                             R23 R14
      113 MOVE                             R24 R7
      114 SETLIST                          R17 R18 7 [1]
      116 CALL                             R15 2 1
      117 DUPTABLE                         R16 K17 [{"visible", "sessionId", "value"}]
      118 SETTABLEKS                       R8 R16 K15 ["visible"]
      120 SETTABLEKS                       R5 R16 K3 ["sessionId"]
      122 SETTABLEKS                       R15 R16 K16 ["value"]
      124 RETURN                           R16 1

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
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["BoxSessionsViewModel"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Util"]
       29 GETTABLEKS                       R4 R4 K11 ["MeshGenViewModel"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R3 K12 ["Intents"]
       34 GETTABLEKS                       R5 R2 K13 ["ResultActions"]
       36 GETIMPORT                        R6 K16 [table.freeze]
       38 NEWTABLE                         R7 0 0
       40 CALL                             R6 1 1
       41 DUPCLOSURE                       R7 K17 [PROTO_18]
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R2
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R6
       48 RETURN                           R7 1
