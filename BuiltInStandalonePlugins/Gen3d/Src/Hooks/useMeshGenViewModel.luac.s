PROTO_0:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["editSessionId"]
        3 GETUPVAL                         R3 0
        4 JUMPIFNOTEQ                      R2 R3 ; [+12]
        6 LOADB                            R1 0
        7 GETTABLEKS                       R2 R0 K1 ["sessionId"]
        9 JUMPIFEQKNIL                     R2 ; [+7]
       11 GETTABLEKS                       R2 R0 K2 ["panel"]
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETIMPORT                        R1 K3 [task.spawn]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K4 ["Collapsed"]
       11 CALL                             R1 3 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["subscribePopup"]
        5 GETUPVAL                         R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_4:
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

PROTO_5:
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

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetPrompt"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["AddPromptImage"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["RemovePromptImage"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetOptions"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["GenerateReferences"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SelectReference"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["SuggestParts"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["SuggestPartsAgain"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetSuggestsParts"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetPartNames"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Generate"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_18:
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

PROTO_19:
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

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Discard"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_21:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 NEWCLOSURE                       R1 P1
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 DUPTABLE                         R2 K15 [{"setPrompt", "addPromptImage", "removePromptImage", "setOptions", "generateReferences", "selectReference", "suggestParts", "suggestPartsAgain", "setSuggestsParts", "setPartNames", "generate", "cancel", "revert", "accept", "discard"}]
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
       43 SETTABLEKS                       R3 R2 K6 ["suggestParts"]
       45 NEWCLOSURE                       R3 P9
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U4
       48 SETTABLEKS                       R3 R2 K7 ["suggestPartsAgain"]
       50 NEWCLOSURE                       R3 P10
       51 CAPTURE                          VAL R0
       52 CAPTURE                          UPVAL U4
       53 SETTABLEKS                       R3 R2 K8 ["setSuggestsParts"]
       55 NEWCLOSURE                       R3 P11
       56 CAPTURE                          VAL R0
       57 CAPTURE                          UPVAL U4
       58 SETTABLEKS                       R3 R2 K9 ["setPartNames"]
       60 NEWCLOSURE                       R3 P12
       61 CAPTURE                          VAL R0
       62 CAPTURE                          UPVAL U4
       63 SETTABLEKS                       R3 R2 K10 ["generate"]
       65 NEWCLOSURE                       R3 P13
       66 CAPTURE                          VAL R0
       67 CAPTURE                          UPVAL U4
       68 SETTABLEKS                       R3 R2 K11 ["cancel"]
       70 NEWCLOSURE                       R3 P14
       71 CAPTURE                          UPVAL U5
       72 CAPTURE                          UPVAL U0
       73 CAPTURE                          UPVAL U1
       74 CAPTURE                          UPVAL U2
       75 CAPTURE                          UPVAL U3
       76 SETTABLEKS                       R3 R2 K12 ["revert"]
       78 NEWCLOSURE                       R3 P15
       79 CAPTURE                          UPVAL U5
       80 CAPTURE                          UPVAL U0
       81 CAPTURE                          UPVAL U1
       82 CAPTURE                          UPVAL U2
       83 CAPTURE                          UPVAL U3
       84 SETTABLEKS                       R3 R2 K13 ["accept"]
       86 NEWCLOSURE                       R3 P16
       87 CAPTURE                          VAL R0
       88 CAPTURE                          UPVAL U4
       89 SETTABLEKS                       R3 R2 K14 ["discard"]
       91 RETURN                           R2 1

PROTO_22:
        0 DUPTABLE                         R0 K24 [{"prompt", "promptImages", "options", "referenceSlots", "selectedReferenceIndex", "generation", "isNamingParts", "suggestsParts", "partSuggestion", "setPrompt", "addPromptImage", "removePromptImage", "setOptions", "generateReferences", "selectReference", "suggestParts", "suggestPartsAgain", "setSuggestsParts", "setPartNames", "generate", "cancel", "revert", "accept", "discard"}]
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
       20 SETTABLEKS                       R1 R0 K6 ["isNamingParts"]
       22 GETUPVAL                         R1 7
       23 SETTABLEKS                       R1 R0 K7 ["suggestsParts"]
       25 GETUPVAL                         R1 8
       26 SETTABLEKS                       R1 R0 K8 ["partSuggestion"]
       28 GETUPVAL                         R1 9
       29 GETTABLEKS                       R1 R1 K9 ["setPrompt"]
       31 SETTABLEKS                       R1 R0 K9 ["setPrompt"]
       33 GETUPVAL                         R1 9
       34 GETTABLEKS                       R1 R1 K10 ["addPromptImage"]
       36 SETTABLEKS                       R1 R0 K10 ["addPromptImage"]
       38 GETUPVAL                         R1 9
       39 GETTABLEKS                       R1 R1 K11 ["removePromptImage"]
       41 SETTABLEKS                       R1 R0 K11 ["removePromptImage"]
       43 GETUPVAL                         R1 9
       44 GETTABLEKS                       R1 R1 K12 ["setOptions"]
       46 SETTABLEKS                       R1 R0 K12 ["setOptions"]
       48 GETUPVAL                         R1 9
       49 GETTABLEKS                       R1 R1 K13 ["generateReferences"]
       51 SETTABLEKS                       R1 R0 K13 ["generateReferences"]
       53 GETUPVAL                         R1 9
       54 GETTABLEKS                       R1 R1 K14 ["selectReference"]
       56 SETTABLEKS                       R1 R0 K14 ["selectReference"]
       58 GETUPVAL                         R1 9
       59 GETTABLEKS                       R1 R1 K15 ["suggestParts"]
       61 SETTABLEKS                       R1 R0 K15 ["suggestParts"]
       63 GETUPVAL                         R1 9
       64 GETTABLEKS                       R1 R1 K16 ["suggestPartsAgain"]
       66 SETTABLEKS                       R1 R0 K16 ["suggestPartsAgain"]
       68 GETUPVAL                         R1 9
       69 GETTABLEKS                       R1 R1 K17 ["setSuggestsParts"]
       71 SETTABLEKS                       R1 R0 K17 ["setSuggestsParts"]
       73 GETUPVAL                         R1 9
       74 GETTABLEKS                       R1 R1 K18 ["setPartNames"]
       76 SETTABLEKS                       R1 R0 K18 ["setPartNames"]
       78 GETUPVAL                         R1 9
       79 GETTABLEKS                       R1 R1 K19 ["generate"]
       81 SETTABLEKS                       R1 R0 K19 ["generate"]
       83 GETUPVAL                         R1 9
       84 GETTABLEKS                       R1 R1 K20 ["cancel"]
       86 SETTABLEKS                       R1 R0 K20 ["cancel"]
       88 GETUPVAL                         R1 9
       89 GETTABLEKS                       R1 R1 K21 ["revert"]
       91 SETTABLEKS                       R1 R0 K21 ["revert"]
       93 GETUPVAL                         R1 9
       94 GETTABLEKS                       R1 R1 K22 ["accept"]
       96 SETTABLEKS                       R1 R0 K22 ["accept"]
       98 GETUPVAL                         R1 9
       99 GETTABLEKS                       R1 R1 K23 ["discard"]
      101 SETTABLEKS                       R1 R0 K23 ["discard"]
      103 RETURN                           R0 1

PROTO_23:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["useContext"]
        3 GETUPVAL                         R5 1
        4 GETTABLEKS                       R5 R5 K1 ["Context"]
        6 CALL                             R4 1 1
        7 GETTABLEKS                       R5 R4 K2 ["setBoxPanelStateAsync"]
        9 GETUPVAL                         R6 2
       10 GETTABLEKS                       R6 R6 K3 ["useRefToState"]
       12 GETTABLEKS                       R7 R4 K4 ["expandedSessionId"]
       14 CALL                             R6 1 1
       15 LOADNIL                          R7
       16 LOADB                            R8 0
       17 GETUPVAL                         R9 3
       18 JUMPIFNOT                        R9 ; [+19]
       19 GETUPVAL                         R9 4
       20 MOVE                             R10 R0
       21 GETUPVAL                         R11 5
       22 GETTABLEKS                       R11 R11 K5 ["View"]
       24 GETTABLEKS                       R11 R11 K6 ["subscribePopup"]
       26 MOVE                             R12 R2
       27 NEWCLOSURE                       R13 P0
       28 CAPTURE                          VAL R1
       29 NEWCLOSURE                       R14 P1
       30 CAPTURE                          VAL R6
       31 CAPTURE                          VAL R5
       32 CAPTURE                          UPVAL U6
       33 MOVE                             R15 R3
       34 CALL                             R9 6 2
       35 MOVE                             R7 R9
       36 MOVE                             R8 R10
       37 JUMP                             ; [+19]
       38 GETUPVAL                         R9 0
       39 GETTABLEKS                       R9 R9 K7 ["useState"]
       41 LOADNIL                          R10
       42 CALL                             R9 1 2
       43 GETUPVAL                         R11 0
       44 GETTABLEKS                       R11 R11 K8 ["useEffect"]
       46 NEWCLOSURE                       R12 P2
       47 CAPTURE                          UPVAL U5
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R10
       50 NEWTABLE                         R13 0 1
       52 MOVE                             R14 R0
       53 SETLIST                          R13 R14 1 [1]
       55 CALL                             R11 2 0
       56 MOVE                             R7 R9
       57 JUMPIFNOT                        R7 ; [+6]
       58 GETTABLEKS                       R10 R7 K9 ["editSessionId"]
       60 JUMPIFNOTEQ                      R10 R1 ; [+3]
       62 MOVE                             R9 R7
       63 JUMP                             ; [+1]
       64 LOADNIL                          R9
       65 JUMPIFNOT                        R9 ; [+3]
       66 GETTABLEKS                       R10 R9 K10 ["sessionId"]
       68 JUMP                             ; [+1]
       69 LOADNIL                          R10
       70 JUMPIFNOT                        R9 ; [+3]
       71 GETTABLEKS                       R11 R9 K11 ["panel"]
       73 JUMP                             ; [+1]
       74 LOADNIL                          R11
       75 GETUPVAL                         R12 0
       76 GETTABLEKS                       R12 R12 K12 ["useMemo"]
       78 NEWCLOSURE                       R13 P3
       79 CAPTURE                          VAL R10
       80 CAPTURE                          UPVAL U5
       81 CAPTURE                          VAL R0
       82 CAPTURE                          UPVAL U7
       83 CAPTURE                          UPVAL U8
       84 CAPTURE                          UPVAL U9
       85 NEWTABLE                         R14 0 2
       87 MOVE                             R15 R0
       88 MOVE                             R16 R10
       89 SETLIST                          R14 R15 2 [1]
       91 CALL                             R12 2 1
       92 GETUPVAL                         R14 3
       93 JUMPIFNOT                        R14 ; [+2]
       94 MOVE                             R13 R8
       95 JUMP                             ; [+7]
       96 LOADB                            R13 0
       97 JUMPIFEQKNIL                     R10 ; [+5]
       99 JUMPIFNOTEQKNIL                  R11 ; [+2]
      101 LOADB                            R13 0 +1
      102 LOADB                            R13 1
      103 JUMPIFNOT                        R11 ; [+3]
      104 GETTABLEKS                       R14 R11 K13 ["prompt"]
      106 JUMP                             ; [+1]
      107 LOADK                            R14 K14 [""]
      108 JUMPIFNOT                        R11 ; [+3]
      109 GETTABLEKS                       R15 R11 K15 ["promptImages"]
      111 JUMP                             ; [+3]
      112 GETUPVAL                         R15 5
      113 GETTABLEKS                       R15 R15 K16 ["NO_PROMPT_IMAGES"]
      115 JUMPIFNOT                        R11 ; [+3]
      116 GETTABLEKS                       R16 R11 K17 ["options"]
      118 JUMP                             ; [+3]
      119 GETUPVAL                         R16 5
      120 GETTABLEKS                       R16 R16 K18 ["DEFAULT_OPTIONS"]
      122 JUMPIFNOT                        R11 ; [+3]
      123 GETTABLEKS                       R17 R11 K19 ["referenceSlots"]
      125 JUMP                             ; [+1]
      126 GETUPVAL                         R17 10
      127 JUMPIFNOT                        R11 ; [+3]
      128 GETTABLEKS                       R18 R11 K20 ["selectedReferenceIndex"]
      130 JUMP                             ; [+1]
      131 LOADNIL                          R18
      132 JUMPIFNOT                        R11 ; [+3]
      133 GETTABLEKS                       R19 R11 K21 ["generation"]
      135 JUMP                             ; [+1]
      136 LOADNIL                          R19
      137 JUMPIFNOT                        R11 ; [+3]
      138 GETTABLEKS                       R20 R11 K22 ["isNamingParts"]
      140 JUMP                             ; [+1]
      141 LOADB                            R20 0
      142 JUMPIFNOT                        R11 ; [+3]
      143 GETTABLEKS                       R21 R11 K23 ["suggestsParts"]
      145 JUMP                             ; [+1]
      146 LOADB                            R21 1
      147 JUMPIFNOT                        R11 ; [+3]
      148 GETTABLEKS                       R22 R11 K24 ["partSuggestion"]
      150 JUMP                             ; [+1]
      151 LOADNIL                          R22
      152 GETUPVAL                         R23 0
      153 GETTABLEKS                       R23 R23 K12 ["useMemo"]
      155 NEWCLOSURE                       R24 P4
      156 CAPTURE                          VAL R14
      157 CAPTURE                          VAL R15
      158 CAPTURE                          VAL R16
      159 CAPTURE                          VAL R17
      160 CAPTURE                          VAL R18
      161 CAPTURE                          VAL R19
      162 CAPTURE                          VAL R20
      163 CAPTURE                          VAL R21
      164 CAPTURE                          VAL R22
      165 CAPTURE                          VAL R12
      166 NEWTABLE                         R25 0 10
      168 MOVE                             R26 R14
      169 MOVE                             R27 R15
      170 MOVE                             R28 R16
      171 MOVE                             R29 R17
      172 MOVE                             R30 R18
      173 MOVE                             R31 R19
      174 MOVE                             R32 R20
      175 MOVE                             R33 R21
      176 MOVE                             R34 R22
      177 MOVE                             R35 R12
      178 SETLIST                          R25 R26 10 [1]
      180 CALL                             R23 2 1
      181 DUPTABLE                         R24 K27 [{"visible", "sessionId", "value"}]
      182 SETTABLEKS                       R13 R24 K25 ["visible"]
      184 SETTABLEKS                       R10 R24 K10 ["sessionId"]
      186 SETTABLEKS                       R23 R24 K26 ["value"]
      188 RETURN                           R24 1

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
       18 GETTABLEKS                       R3 R3 K9 ["Contexts"]
       20 GETTABLEKS                       R3 R3 K10 ["BoxPanelContext"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Contexts"]
       29 GETTABLEKS                       R4 R4 K10 ["BoxPanelContext"]
       31 GETTABLEKS                       R4 R4 K11 ["Enums"]
       33 GETTABLEKS                       R4 R4 K12 ["BoxPanelState"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K8 ["Src"]
       40 GETTABLEKS                       R5 R5 K13 ["Util"]
       42 GETTABLEKS                       R5 R5 K14 ["BoxSessionsViewModel"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K6 ["Packages"]
       49 GETTABLEKS                       R6 R6 K15 ["ReactUtils"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K8 ["Src"]
       56 GETTABLEKS                       R7 R7 K13 ["Util"]
       58 GETTABLEKS                       R7 R7 K16 ["MeshGenViewModel"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K8 ["Src"]
       65 GETTABLEKS                       R8 R8 K17 ["Hooks"]
       67 GETTABLEKS                       R8 R8 K18 ["usePublishedViewModel"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K19 ["Bin"]
       74 GETTABLEKS                       R9 R9 K20 ["Common"]
       76 GETTABLEKS                       R9 R9 K21 ["defineLuaFlags"]
       78 CALL                             R8 1 1
       79 GETTABLEKS                       R9 R8 K22 ["getFFlagGen3dExclusivePopups"]
       81 CALL                             R9 0 1
       82 GETTABLEKS                       R10 R6 K23 ["Intents"]
       84 GETTABLEKS                       R11 R4 K24 ["ResultActions"]
       86 GETIMPORT                        R12 K27 [table.freeze]
       88 NEWTABLE                         R13 0 0
       90 CALL                             R12 1 1
       91 DUPCLOSURE                       R13 K28 [PROTO_23]
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R6
       98 CAPTURE                          VAL R3
       99 CAPTURE                          VAL R4
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R12
      103 RETURN                           R13 1
