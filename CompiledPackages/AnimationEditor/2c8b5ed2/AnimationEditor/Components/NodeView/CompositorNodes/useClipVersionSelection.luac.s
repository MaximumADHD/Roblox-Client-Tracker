PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeNodePropsById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GraphPayload"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createClipLengthLoader"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getAnimationClipAsync"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["AnimationId"]
       10 FASTCALL1                        TYPEOF R2 ; [+2]
       11 GETIMPORT                        R1 K4 [typeof]
       13 CALL                             R1 1 1
       14 JUMPIFNOTEQKS                    R1 K5 ["string"] ; [+6]
       16 MOVE                             R1 R0
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K2 ["AnimationId"]
       20 CALL                             R1 1 0
       21 MOVE                             R1 R0
       22 GETUPVAL                         R2 3
       23 CALL                             R1 1 0
       24 GETUPVAL                         R1 4
       25 LOADB                            R2 0
       26 CALL                             R1 1 1
       27 GETUPVAL                         R2 5
       28 GETUPVAL                         R3 6
       29 GETTABLEKS                       R3 R3 K6 ["current"]
       31 JUMPIFNOTEQ                      R2 R3 ; [+10]
       33 JUMPIFEQKNIL                     R1 ; [+8]
       35 GETTABLEKS                       R2 R1 K2 ["AnimationId"]
       37 GETUPVAL                         R3 2
       38 GETTABLEKS                       R3 R3 K2 ["AnimationId"]
       40 JUMPIFEQ                         R2 R3 ; [+2]
       42 RETURN                           R0 0
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K7 ["getVersionChangePropertiesAsync"]
       46 MOVE                             R3 R0
       47 MOVE                             R4 R1
       48 GETUPVAL                         R5 3
       49 GETUPVAL                         R6 7
       50 GETTABLEKS                       R6 R6 K8 ["isLatest"]
       52 CALL                             R2 4 1
       53 JUMPIFNOT                        R2 ; [+11]
       54 GETUPVAL                         R3 8
       55 GETTABLEKS                       R3 R3 K9 ["setNodePropertiesAsync"]
       57 GETUPVAL                         R4 9
       58 GETTABLEKS                       R4 R4 K10 ["GraphPayload"]
       60 GETTABLEKS                       R4 R4 K11 ["id"]
       62 MOVE                             R5 R2
       63 LOADK                            R6 K12 ["Change clip version"]
       64 CALL                             R3 3 0
       65 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R1 K0 ["contentId"]
        2 GETTABLEKS                       R3 R1 K1 ["isLatest"]
        4 JUMPIFNOT                        R3 ; [+19]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["getNewestVersion"]
        8 GETUPVAL                         R4 1
        9 CALL                             R3 1 1
       10 GETUPVAL                         R4 2
       11 CALL                             R4 0 1
       12 JUMPIFNOT                        R4 ; [+4]
       13 JUMPIFNOTEQKNIL                  R3 ; [+3]
       15 CLOSEUPVALS                      R2
       16 RETURN                           R0 0
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K3 ["withVersion"]
       20 MOVE                             R5 R2
       21 MOVE                             R6 R3
       22 CALL                             R4 2 1
       23 OR                               R2 R4 R2
       24 GETUPVAL                         R3 3
       25 LOADB                            R4 0
       26 CALL                             R3 1 1
       27 JUMPIFNOTEQKNIL                  R3 ; [+3]
       29 CLOSEUPVALS                      R2
       30 RETURN                           R0 0
       31 GETUPVAL                         R4 4
       32 GETTABLEKS                       R5 R4 K4 ["current"]
       34 ADDK                             R5 R5 K5 [1]
       35 SETTABLEKS                       R5 R4 K4 ["current"]
       37 GETUPVAL                         R4 4
       38 GETTABLEKS                       R4 R4 K4 ["current"]
       40 GETIMPORT                        R5 K8 [task.spawn]
       42 NEWCLOSURE                       R6 P0
       43 CAPTURE                          UPVAL U5
       44 CAPTURE                          UPVAL U6
       45 CAPTURE                          VAL R3
       46 CAPTURE                          REF R2
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          VAL R4
       49 CAPTURE                          UPVAL U4
       50 CAPTURE                          VAL R1
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          UPVAL U8
       53 CALL                             R5 1 0
       54 CLOSEUPVALS                      R2
       55 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getAssetId"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 JUMPIFNOT                        R0 ; [+9]
        6 NEWTABLE                         R1 1 0
        8 LOADB                            R2 1
        9 SETTABLE                         R2 R1 R0
       10 GETIMPORT                        R2 K3 [task.spawn]
       12 GETUPVAL                         R3 2
       13 MOVE                             R4 R1
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOTEQ                      R0 R1 ; [+9]
        6 GETUPVAL                         R0 2
        7 JUMPIFEQKNIL                     R0 ; [+6]
        9 GETUPVAL                         R0 2
       10 GETTABLEKS                       R0 R0 K1 ["status"]
       12 JUMPIFNOTEQKS                    R0 K2 ["loading"] ; [+2]
       14 RETURN                           R0 0
       15 GETUPVAL                         R0 0
       16 LOADNIL                          R1
       17 SETTABLEKS                       R1 R0 K0 ["current"]
       19 GETUPVAL                         R0 2
       20 GETTABLEKS                       R0 R0 K1 ["status"]
       22 JUMPIFNOTEQKS                    R0 K3 ["ok"] ; [+15]
       24 GETUPVAL                         R1 1
       25 FASTCALL1                        TYPEOF R1 ; [+2]
       26 GETIMPORT                        R0 K5 [typeof]
       28 CALL                             R0 1 1
       29 JUMPIFNOTEQKS                    R0 K6 ["string"] ; [+8]
       31 GETUPVAL                         R0 3
       32 LOADK                            R1 K7 ["AnimationVersion"]
       33 DUPTABLE                         R2 K11 [{["isLatest"] = True, ["contentId"]}]
       34 GETUPVAL                         R3 1
       35 SETTABLEKS                       R3 R2 K10 ["contentId"]
       37 CALL                             R0 2 0
       38 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAssetIdAndVersion"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 1
        6 JUMPIFNOT                        R1 ; [+6]
        7 GETTABLEKS                       R4 R1 K1 ["version"]
        9 JUMPIFNOTEQKNIL                  R4 ; [+3]
       11 MOVE                             R3 R0
       12 JUMP                             ; [+1]
       13 LOADNIL                          R3
       14 SETTABLEKS                       R3 R2 K2 ["current"]
       16 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["GraphContext"]
       13 GETTABLEKS                       R3 R3 K1 ["Context"]
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K0 ["useContext"]
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K1 ["Context"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R5 R0 K4 ["PropertyLookup"]
       25 GETTABLEKS                       R4 R5 K3 ["AnimationId"]
       27 GETUPVAL                         R5 4
       28 GETTABLEKS                       R5 R5 K5 ["AssetVersionsContext"]
       30 GETTABLEKS                       R5 R5 K6 ["useAssetVersions"]
       32 GETUPVAL                         R6 5
       33 GETTABLEKS                       R6 R6 K7 ["getAssetId"]
       35 MOVE                             R7 R4
       36 CALL                             R6 1 -1
       37 CALL                             R5 -1 1
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K8 ["useMemo"]
       41 NEWCLOSURE                       R7 P0
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R0
       44 NEWTABLE                         R8 0 2
       46 GETTABLEKS                       R9 R2 K9 ["observeNodePropsById"]
       48 GETTABLEKS                       R10 R0 K10 ["GraphPayload"]
       50 GETTABLEKS                       R10 R10 K11 ["id"]
       52 SETLIST                          R8 R9 2 [1]
       54 CALL                             R6 2 1
       55 GETUPVAL                         R7 6
       56 GETTABLEKS                       R7 R7 K12 ["useSignalState"]
       58 MOVE                             R8 R6
       59 CALL                             R7 1 1
       60 GETUPVAL                         R8 0
       61 GETTABLEKS                       R8 R8 K13 ["useRef"]
       63 LOADN                            R9 0
       64 CALL                             R8 1 1
       65 GETUPVAL                         R9 0
       66 GETTABLEKS                       R9 R9 K14 ["useCallback"]
       68 NEWCLOSURE                       R10 P1
       69 CAPTURE                          UPVAL U7
       70 CAPTURE                          VAL R5
       71 CAPTURE                          UPVAL U8
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R8
       74 CAPTURE                          UPVAL U5
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R0
       78 NEWTABLE                         R11 0 5
       80 GETTABLEKS                       R12 R0 K10 ["GraphPayload"]
       82 GETTABLEKS                       R12 R12 K11 ["id"]
       84 MOVE                             R13 R6
       85 MOVE                             R14 R5
       86 GETTABLEKS                       R15 R1 K15 ["getAnimationClipAsync"]
       88 GETTABLEKS                       R16 R3 K16 ["setNodePropertiesAsync"]
       90 SETLIST                          R11 R12 5 [1]
       92 CALL                             R9 2 1
       93 GETUPVAL                         R10 9
       94 CALL                             R10 0 1
       95 GETUPVAL                         R11 0
       96 GETTABLEKS                       R11 R11 K14 ["useCallback"]
       98 NEWCLOSURE                       R12 P2
       99 CAPTURE                          UPVAL U5
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R10
      102 NEWTABLE                         R13 0 2
      104 MOVE                             R14 R4
      105 MOVE                             R15 R10
      106 SETLIST                          R13 R14 2 [1]
      108 CALL                             R11 2 1
      109 GETUPVAL                         R12 0
      110 GETTABLEKS                       R12 R12 K13 ["useRef"]
      112 LOADNIL                          R13
      113 CALL                             R12 1 1
      114 GETUPVAL                         R13 0
      115 GETTABLEKS                       R13 R13 K17 ["useEffect"]
      117 NEWCLOSURE                       R14 P3
      118 CAPTURE                          VAL R12
      119 CAPTURE                          VAL R4
      120 CAPTURE                          VAL R5
      121 CAPTURE                          VAL R9
      122 NEWTABLE                         R15 0 3
      124 MOVE                             R16 R4
      125 MOVE                             R17 R5
      126 MOVE                             R18 R9
      127 SETLIST                          R15 R16 3 [1]
      129 CALL                             R13 2 0
      130 GETUPVAL                         R13 0
      131 GETTABLEKS                       R13 R13 K14 ["useCallback"]
      133 NEWCLOSURE                       R14 P4
      134 CAPTURE                          UPVAL U7
      135 CAPTURE                          VAL R12
      136 NEWTABLE                         R15 0 0
      138 CALL                             R13 2 1
      139 GETTABLEKS                       R14 R0 K10 ["GraphPayload"]
      141 GETTABLEKS                       R14 R14 K18 ["inputPinToConnectionMap"]
      143 JUMPIFNOT                        R14 ; [+3]
      144 GETTABLEKS                       R15 R14 K3 ["AnimationId"]
      146 JUMP                             ; [+1]
      147 LOADNIL                          R15
      148 DUPTABLE                         R16 K24 [{"isLatest", "isAnimationIdBound", "onVersionChanged", "onVersionsReloaded", "pinToLatestOnLoad"}]
      149 GETUPVAL                         R17 5
      150 GETTABLEKS                       R17 R17 K25 ["followsLatest"]
      152 GETTABLEKS                       R18 R0 K4 ["PropertyLookup"]
      154 CALL                             R17 1 1
      155 SETTABLEKS                       R17 R16 K19 ["isLatest"]
      157 GETUPVAL                         R17 2
      158 GETTABLEKS                       R17 R17 K26 ["isPropertyParameterized"]
      160 MOVE                             R18 R7
      161 LOADK                            R19 K3 ["AnimationId"]
      162 CALL                             R17 2 1
      163 JUMPIF                           R17 ; [+9]
      164 LOADB                            R17 0
      165 JUMPIFEQKNIL                     R15 ; [+7]
      167 GETTABLEKS                       R18 R15 K27 ["isValueNodeConnection"]
      169 JUMPIFEQKB                       R18 TRUE ; [+2]
      171 LOADB                            R17 0 +1
      172 LOADB                            R17 1
      173 SETTABLEKS                       R17 R16 K20 ["isAnimationIdBound"]
      175 SETTABLEKS                       R9 R16 K21 ["onVersionChanged"]
      177 SETTABLEKS                       R11 R16 K22 ["onVersionsReloaded"]
      179 SETTABLEKS                       R13 R16 K23 ["pinToLatestOnLoad"]
      181 RETURN                           R16 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["AnimationClipProviderContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["NodeView"]
       20 GETTABLEKS                       R3 R3 K10 ["CompositorNodeProperty"]
       22 GETTABLEKS                       R3 R3 K11 ["AnimationVersionProperty"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K12 ["Parent"]
       29 GETTABLEKS                       R4 R4 K13 ["AssetVersions"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K14 ["Util"]
       36 GETTABLEKS                       R5 R5 K15 ["Nodes"]
       38 GETTABLEKS                       R5 R5 K16 ["ClipVersionUtils"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Contexts"]
       45 GETTABLEKS                       R6 R6 K17 ["NativeGraphContext"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K12 ["Parent"]
       52 GETTABLEKS                       R7 R7 K18 ["NodeGraphing"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K12 ["Parent"]
       59 GETTABLEKS                       R8 R8 K19 ["React"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K12 ["Parent"]
       66 GETTABLEKS                       R9 R9 K20 ["SignalsReact"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K21 ["Flags"]
       73 GETTABLEKS                       R10 R10 K22 ["getFFlagAnimGraphUI_ClipVersionSelection"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K8 ["Components"]
       80 GETTABLEKS                       R11 R11 K9 ["NodeView"]
       82 GETTABLEKS                       R11 R11 K23 ["useUpdateClipsToLatest"]
       84 CALL                             R10 1 1
       85 GETTABLEKS                       R11 R3 K24 ["AssetIdUtils"]
       87 DUPCLOSURE                       R12 K25 [PROTO_6]
       88 CAPTURE                          VAL R7
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R8
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R9
       97 CAPTURE                          VAL R10
       98 RETURN                           R12 1
