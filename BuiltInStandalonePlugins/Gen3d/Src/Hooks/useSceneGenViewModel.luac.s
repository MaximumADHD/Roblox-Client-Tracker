PROTO_0:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["editSessionId"]
        3 GETUPVAL                         R3 0
        4 JUMPIFNOTEQ                      R2 R3 ; [+7]
        6 GETTABLEKS                       R2 R0 K1 ["visible"]
        8 JUMPIFEQKB                       R2 TRUE ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["sendIntent"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Hide"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["View"]
        3 GETTABLEKS                       R0 R0 K1 ["subscribe"]
        5 GETUPVAL                         R1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_4:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["View"]
        4 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETVARARGS                       R4 -1
        9 CALL                             R1 -1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Next"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Back"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 JUMPIFEQKNIL                     R2 ; [+12]
        2 JUMPIFNOTEQ                      R2 R2 ; [+10]
        4 FASTCALL1                        MATH_ABS R2 ; [+3]
        5 MOVE                             R5 R2
        6 GETIMPORT                        R4 K2 [math.abs]
        8 CALL                             R4 1 1
        9 JUMPIFEQKN                       R4 K3 [Infinity] ; [+3]
       11 MOVE                             R3 R2
       12 JUMP                             ; [+1]
       13 LOADNIL                          R3
       14 GETUPVAL                         R4 0
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K4 ["SetBoundsAxis"]
       18 MOVE                             R6 R0
       19 MOVE                             R7 R1
       20 MOVE                             R8 R3
       21 CALL                             R4 4 0
       22 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetPrompt"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetUseMeshGen"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["SetQuality"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["PickImage"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["RemoveImage"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Generate"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Close"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_15:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 DUPTABLE                         R1 K10 [{"next", "back", "setBoundsAxis", "setPrompt", "setUseMeshGen", "setQuality", "pickImage", "removeImage", "generate", "close"}]
        4 NEWCLOSURE                       R2 P1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 SETTABLEKS                       R2 R1 K0 ["next"]
        9 NEWCLOSURE                       R2 P2
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U2
       12 SETTABLEKS                       R2 R1 K1 ["back"]
       14 NEWCLOSURE                       R2 P3
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U2
       17 SETTABLEKS                       R2 R1 K2 ["setBoundsAxis"]
       19 NEWCLOSURE                       R2 P4
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U2
       22 SETTABLEKS                       R2 R1 K3 ["setPrompt"]
       24 NEWCLOSURE                       R2 P5
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U2
       27 SETTABLEKS                       R2 R1 K4 ["setUseMeshGen"]
       29 NEWCLOSURE                       R2 P6
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U2
       32 SETTABLEKS                       R2 R1 K5 ["setQuality"]
       34 NEWCLOSURE                       R2 P7
       35 CAPTURE                          VAL R0
       36 CAPTURE                          UPVAL U2
       37 SETTABLEKS                       R2 R1 K6 ["pickImage"]
       39 NEWCLOSURE                       R2 P8
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U2
       42 SETTABLEKS                       R2 R1 K7 ["removeImage"]
       44 NEWCLOSURE                       R2 P9
       45 CAPTURE                          VAL R0
       46 CAPTURE                          UPVAL U2
       47 SETTABLEKS                       R2 R1 K8 ["generate"]
       49 NEWCLOSURE                       R2 P10
       50 CAPTURE                          VAL R0
       51 CAPTURE                          UPVAL U2
       52 SETTABLEKS                       R2 R1 K9 ["close"]
       54 RETURN                           R1 1

PROTO_16:
        0 DUPTABLE                         R0 K21 [{"activeRunCount", "maxRuns", "prompt", "useMeshGen", "quality", "imageIds", "imageLoading", "imageError", "step", "bounds", "boundsError", "next", "back", "setBoundsAxis", "setPrompt", "setUseMeshGen", "setQuality", "pickImage", "removeImage", "generate", "close"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["activeRunCount"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["maxRuns"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["prompt"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["useMeshGen"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["quality"]
       16 GETUPVAL                         R1 5
       17 SETTABLEKS                       R1 R0 K5 ["imageIds"]
       19 GETUPVAL                         R1 6
       20 SETTABLEKS                       R1 R0 K6 ["imageLoading"]
       22 GETUPVAL                         R1 7
       23 SETTABLEKS                       R1 R0 K7 ["imageError"]
       25 GETUPVAL                         R1 8
       26 SETTABLEKS                       R1 R0 K8 ["step"]
       28 GETUPVAL                         R1 9
       29 SETTABLEKS                       R1 R0 K9 ["bounds"]
       31 GETUPVAL                         R1 10
       32 SETTABLEKS                       R1 R0 K10 ["boundsError"]
       34 GETUPVAL                         R1 11
       35 GETTABLEKS                       R1 R1 K11 ["next"]
       37 SETTABLEKS                       R1 R0 K11 ["next"]
       39 GETUPVAL                         R1 11
       40 GETTABLEKS                       R1 R1 K12 ["back"]
       42 SETTABLEKS                       R1 R0 K12 ["back"]
       44 GETUPVAL                         R1 11
       45 GETTABLEKS                       R1 R1 K13 ["setBoundsAxis"]
       47 SETTABLEKS                       R1 R0 K13 ["setBoundsAxis"]
       49 GETUPVAL                         R1 11
       50 GETTABLEKS                       R1 R1 K14 ["setPrompt"]
       52 SETTABLEKS                       R1 R0 K14 ["setPrompt"]
       54 GETUPVAL                         R1 11
       55 GETTABLEKS                       R1 R1 K15 ["setUseMeshGen"]
       57 SETTABLEKS                       R1 R0 K15 ["setUseMeshGen"]
       59 GETUPVAL                         R1 11
       60 GETTABLEKS                       R1 R1 K16 ["setQuality"]
       62 SETTABLEKS                       R1 R0 K16 ["setQuality"]
       64 GETUPVAL                         R1 11
       65 GETTABLEKS                       R1 R1 K17 ["pickImage"]
       67 SETTABLEKS                       R1 R0 K17 ["pickImage"]
       69 GETUPVAL                         R1 11
       70 GETTABLEKS                       R1 R1 K18 ["removeImage"]
       72 SETTABLEKS                       R1 R0 K18 ["removeImage"]
       74 GETUPVAL                         R1 11
       75 GETTABLEKS                       R1 R1 K19 ["generate"]
       77 SETTABLEKS                       R1 R0 K19 ["generate"]
       79 GETUPVAL                         R1 11
       80 GETTABLEKS                       R1 R1 K20 ["close"]
       82 SETTABLEKS                       R1 R0 K20 ["close"]
       84 RETURN                           R0 1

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
       55 GETUPVAL                         R8 0
       56 JUMPIFNOT                        R8 ; [+2]
       57 MOVE                             R7 R5
       58 JUMP                             ; [+14]
       59 LOADB                            R7 0
       60 JUMPIFEQKNIL                     R4 ; [+12]
       62 LOADB                            R7 0
       63 GETTABLEKS                       R8 R4 K5 ["editSessionId"]
       65 JUMPIFNOTEQ                      R8 R1 ; [+7]
       67 GETTABLEKS                       R8 R4 K6 ["visible"]
       69 JUMPIFEQKB                       R8 TRUE ; [+2]
       71 LOADB                            R7 0 +1
       72 LOADB                            R7 1
       73 JUMPIFNOT                        R4 ; [+3]
       74 GETTABLEKS                       R8 R4 K7 ["activeRunCount"]
       76 JUMP                             ; [+1]
       77 LOADN                            R8 0
       78 JUMPIFNOT                        R4 ; [+3]
       79 GETTABLEKS                       R9 R4 K8 ["maxRuns"]
       81 JUMP                             ; [+3]
       82 GETUPVAL                         R9 2
       83 GETTABLEKS                       R9 R9 K9 ["MAX_RUNS"]
       85 JUMPIFNOT                        R4 ; [+3]
       86 GETTABLEKS                       R10 R4 K10 ["prompt"]
       88 JUMP                             ; [+1]
       89 LOADK                            R10 K11 [""]
       90 JUMPIFNOT                        R4 ; [+3]
       91 GETTABLEKS                       R11 R4 K12 ["useMeshGen"]
       93 JUMP                             ; [+1]
       94 LOADB                            R11 0
       95 JUMPIFNOT                        R4 ; [+3]
       96 GETTABLEKS                       R12 R4 K13 ["quality"]
       98 JUMP                             ; [+5]
       99 GETUPVAL                         R12 5
      100 GETTABLEKS                       R12 R12 K14 ["Constants"]
      102 GETTABLEKS                       R12 R12 K15 ["DEFAULT_SCENE_QUALITY"]
      104 JUMPIFNOT                        R4 ; [+3]
      105 GETTABLEKS                       R13 R4 K16 ["imageIds"]
      107 JUMP                             ; [+1]
      108 GETUPVAL                         R13 6
      109 JUMPIFNOT                        R4 ; [+3]
      110 GETTABLEKS                       R14 R4 K17 ["imageLoading"]
      112 JUMP                             ; [+1]
      113 LOADB                            R14 0
      114 JUMPIFNOT                        R4 ; [+3]
      115 GETTABLEKS                       R15 R4 K18 ["imageError"]
      117 JUMP                             ; [+1]
      118 LOADNIL                          R15
      119 JUMPIFNOT                        R4 ; [+3]
      120 GETTABLEKS                       R16 R4 K19 ["step"]
      122 JUMP                             ; [+1]
      123 LOADNIL                          R16
      124 JUMPIFNOT                        R4 ; [+3]
      125 GETTABLEKS                       R17 R4 K20 ["bounds"]
      127 JUMP                             ; [+1]
      128 LOADNIL                          R17
      129 JUMPIFNOT                        R4 ; [+3]
      130 GETTABLEKS                       R18 R4 K21 ["boundsError"]
      132 JUMP                             ; [+1]
      133 LOADNIL                          R18
      134 GETUPVAL                         R19 4
      135 GETTABLEKS                       R19 R19 K4 ["useMemo"]
      137 NEWCLOSURE                       R20 P4
      138 CAPTURE                          VAL R8
      139 CAPTURE                          VAL R9
      140 CAPTURE                          VAL R10
      141 CAPTURE                          VAL R11
      142 CAPTURE                          VAL R12
      143 CAPTURE                          VAL R13
      144 CAPTURE                          VAL R14
      145 CAPTURE                          VAL R15
      146 CAPTURE                          VAL R16
      147 CAPTURE                          VAL R17
      148 CAPTURE                          VAL R18
      149 CAPTURE                          VAL R6
      150 NEWTABLE                         R21 0 12
      152 MOVE                             R22 R8
      153 MOVE                             R23 R9
      154 MOVE                             R24 R10
      155 MOVE                             R25 R11
      156 MOVE                             R26 R12
      157 MOVE                             R27 R13
      158 MOVE                             R28 R14
      159 MOVE                             R29 R15
      160 MOVE                             R30 R16
      161 MOVE                             R31 R17
      162 MOVE                             R32 R18
      163 MOVE                             R33 R6
      164 SETLIST                          R21 R22 12 [1]
      166 CALL                             R19 2 1
      167 DUPTABLE                         R20 K23 [{"visible", "value"}]
      168 SETTABLEKS                       R7 R20 K6 ["visible"]
      170 SETTABLEKS                       R19 R20 K22 ["value"]
      172 RETURN                           R20 1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Gen3dCore"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["SceneGenViewModel"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Hooks"]
       36 GETTABLEKS                       R5 R5 K13 ["usePublishedViewModel"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K14 ["Bin"]
       43 GETTABLEKS                       R6 R6 K15 ["Common"]
       45 GETTABLEKS                       R6 R6 K16 ["defineLuaFlags"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R6 R5 K17 ["getFFlagGen3dExclusivePopups"]
       50 CALL                             R6 0 1
       51 GETTABLEKS                       R7 R3 K18 ["Intents"]
       53 GETIMPORT                        R8 K21 [table.freeze]
       55 NEWTABLE                         R9 0 0
       57 CALL                             R8 1 1
       58 DUPCLOSURE                       R9 K22 [PROTO_17]
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R3
       62 CAPTURE                          VAL R7
       63 CAPTURE                          VAL R1
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R8
       66 RETURN                           R9 1
