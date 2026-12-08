PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["subscribe"]
        5 GETUPVAL                         R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_2:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["View"]
        4 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETVARARGS                       R4 -1
        9 CALL                             R1 -1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetPrompt"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["AddPromptImage"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["RemovePromptImage"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetOptions"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["GenerateReferences"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SelectReference"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Generate"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Close"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_12:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 DUPTABLE                         R1 K9 [{"setPrompt", "addPromptImage", "removePromptImage", "setOptions", "generateReferences", "selectReference", "generate", "cancel", "close"}]
        4 NEWCLOSURE                       R2 P1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 SETTABLEKS                       R2 R1 K0 ["setPrompt"]
        9 NEWCLOSURE                       R2 P2
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U2
       12 SETTABLEKS                       R2 R1 K1 ["addPromptImage"]
       14 NEWCLOSURE                       R2 P3
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U2
       17 SETTABLEKS                       R2 R1 K2 ["removePromptImage"]
       19 NEWCLOSURE                       R2 P4
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U2
       22 SETTABLEKS                       R2 R1 K3 ["setOptions"]
       24 NEWCLOSURE                       R2 P5
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U2
       27 SETTABLEKS                       R2 R1 K4 ["generateReferences"]
       29 NEWCLOSURE                       R2 P6
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U2
       32 SETTABLEKS                       R2 R1 K5 ["selectReference"]
       34 NEWCLOSURE                       R2 P7
       35 CAPTURE                          VAL R0
       36 CAPTURE                          UPVAL U2
       37 SETTABLEKS                       R2 R1 K6 ["generate"]
       39 NEWCLOSURE                       R2 P8
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U2
       42 SETTABLEKS                       R2 R1 K7 ["cancel"]
       44 NEWCLOSURE                       R2 P9
       45 CAPTURE                          VAL R0
       46 CAPTURE                          UPVAL U2
       47 SETTABLEKS                       R2 R1 K8 ["close"]
       49 RETURN                           R1 1

PROTO_13:
        0 DUPTABLE                         R0 K15 [{"prompt", "promptImages", "options", "referenceSlots", "selectedReferenceIndex", "generation", "setPrompt", "addPromptImage", "removePromptImage", "setOptions", "generateReferences", "selectReference", "generate", "cancel", "close"}]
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
       60 GETTABLEKS                       R1 R1 K14 ["close"]
       62 SETTABLEKS                       R1 R0 K14 ["close"]
       64 RETURN                           R0 1

PROTO_14:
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
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K2 ["useMemo"]
       21 NEWCLOSURE                       R5 P1
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U2
       25 NEWTABLE                         R6 0 1
       27 MOVE                             R7 R0
       28 SETLIST                          R6 R7 1 [1]
       30 CALL                             R4 2 1
       31 LOADB                            R5 0
       32 JUMPIFEQKNIL                     R2 ; [+12]
       34 LOADB                            R5 0
       35 GETTABLEKS                       R6 R2 K3 ["editSessionId"]
       37 JUMPIFNOTEQ                      R6 R1 ; [+7]
       39 GETTABLEKS                       R6 R2 K4 ["visible"]
       41 JUMPIFEQKB                       R6 TRUE ; [+2]
       43 LOADB                            R5 0 +1
       44 LOADB                            R5 1
       45 JUMPIFNOT                        R2 ; [+3]
       46 GETTABLEKS                       R6 R2 K5 ["prompt"]
       48 JUMP                             ; [+1]
       49 LOADK                            R6 K6 [""]
       50 JUMPIFNOT                        R2 ; [+3]
       51 GETTABLEKS                       R7 R2 K7 ["promptImages"]
       53 JUMP                             ; [+3]
       54 GETUPVAL                         R7 1
       55 GETTABLEKS                       R7 R7 K8 ["NO_PROMPT_IMAGES"]
       57 JUMPIFNOT                        R2 ; [+3]
       58 GETTABLEKS                       R8 R2 K9 ["options"]
       60 JUMP                             ; [+3]
       61 GETUPVAL                         R8 1
       62 GETTABLEKS                       R8 R8 K10 ["DEFAULT_OPTIONS"]
       64 JUMPIFNOT                        R2 ; [+3]
       65 GETTABLEKS                       R9 R2 K11 ["referenceSlots"]
       67 JUMP                             ; [+1]
       68 GETUPVAL                         R9 3
       69 JUMPIFNOT                        R2 ; [+3]
       70 GETTABLEKS                       R10 R2 K12 ["selectedReferenceIndex"]
       72 JUMP                             ; [+1]
       73 LOADNIL                          R10
       74 JUMPIFNOT                        R2 ; [+3]
       75 GETTABLEKS                       R11 R2 K13 ["generation"]
       77 JUMP                             ; [+1]
       78 LOADNIL                          R11
       79 GETUPVAL                         R12 0
       80 GETTABLEKS                       R12 R12 K2 ["useMemo"]
       82 NEWCLOSURE                       R13 P2
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R8
       86 CAPTURE                          VAL R9
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R11
       89 CAPTURE                          VAL R4
       90 NEWTABLE                         R14 0 7
       92 MOVE                             R15 R6
       93 MOVE                             R16 R7
       94 MOVE                             R17 R8
       95 MOVE                             R18 R9
       96 MOVE                             R19 R10
       97 MOVE                             R20 R11
       98 MOVE                             R21 R4
       99 SETLIST                          R14 R15 7 [1]
      101 CALL                             R12 2 1
      102 DUPTABLE                         R13 K15 [{"visible", "value"}]
      103 SETTABLEKS                       R5 R13 K4 ["visible"]
      105 SETTABLEKS                       R12 R13 K14 ["value"]
      107 RETURN                           R13 1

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
       20 GETTABLEKS                       R3 R3 K10 ["MeshGenViewModel"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K11 ["Intents"]
       25 GETIMPORT                        R4 K14 [table.freeze]
       27 NEWTABLE                         R5 0 0
       29 CALL                             R4 1 1
       30 DUPCLOSURE                       R5 K15 [PROTO_14]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R4
       35 RETURN                           R5 1
