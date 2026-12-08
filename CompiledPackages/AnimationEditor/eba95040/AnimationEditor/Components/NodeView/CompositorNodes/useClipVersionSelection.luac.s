PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeNodePropsById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GraphPayload"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["AnimationId"]
        3 FASTCALL1                        TYPEOF R2 ; [+2]
        4 GETIMPORT                        R1 K2 [typeof]
        6 CALL                             R1 1 1
        7 JUMPIFNOTEQKS                    R1 K3 ["string"] ; [+9]
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K4 ["getAnimationClipAsync"]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K0 ["AnimationId"]
       15 CALL                             R0 1 1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R0
       18 JUMPIFNOT                        R0 ; [+3]
       19 GETTABLEKS                       R1 R0 K5 ["Length"]
       21 JUMP                             ; [+1]
       22 LOADNIL                          R1
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K4 ["getAnimationClipAsync"]
       26 GETUPVAL                         R3 2
       27 CALL                             R2 1 1
       28 GETUPVAL                         R3 3
       29 LOADB                            R4 0
       30 CALL                             R3 1 1
       31 GETUPVAL                         R4 4
       32 GETUPVAL                         R5 5
       33 GETTABLEKS                       R5 R5 K6 ["current"]
       35 JUMPIFNOTEQ                      R4 R5 ; [+10]
       37 JUMPIFEQKNIL                     R3 ; [+8]
       39 GETTABLEKS                       R4 R3 K0 ["AnimationId"]
       41 GETUPVAL                         R5 0
       42 GETTABLEKS                       R5 R5 K0 ["AnimationId"]
       44 JUMPIFEQ                         R4 R5 ; [+2]
       46 RETURN                           R0 0
       47 NEWTABLE                         R4 2 0
       49 GETUPVAL                         R5 6
       50 GETTABLEKS                       R5 R5 K7 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       52 GETUPVAL                         R6 7
       53 GETTABLEKS                       R6 R6 K8 ["isLatest"]
       55 SETTABLE                         R6 R4 R5
       56 GETUPVAL                         R5 2
       57 SETTABLEKS                       R5 R4 K0 ["AnimationId"]
       59 JUMPIFNOT                        R2 ; [+10]
       60 GETUPVAL                         R5 8
       61 MOVE                             R6 R3
       62 MOVE                             R7 R1
       63 GETTABLEKS                       R8 R2 K5 ["Length"]
       65 CALL                             R5 3 3
       66 FORGPREP                         R5
       67 SETTABLE                         R9 R4 R8
       68 FORGLOOP                         R5 2 ; [-2]
       70 GETUPVAL                         R5 9
       71 GETTABLEKS                       R5 R5 K9 ["setNodePropertiesAsync"]
       73 GETUPVAL                         R6 10
       74 GETTABLEKS                       R6 R6 K10 ["GraphPayload"]
       76 GETTABLEKS                       R6 R6 K11 ["id"]
       78 MOVE                             R7 R4
       79 LOADK                            R8 K12 ["Change clip version"]
       80 CALL                             R5 3 0
       81 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R1 K0 ["contentId"]
        2 GETTABLEKS                       R3 R1 K1 ["isLatest"]
        4 JUMPIFNOT                        R3 ; [+29]
        5 GETUPVAL                         R4 0
        6 JUMPIFNOT                        R4 ; [+19]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K2 ["status"]
       10 JUMPIFNOTEQKS                    R4 K3 ["ok"] ; [+15]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K4 ["versions"]
       15 LENGTH                           R4 R5
       16 LOADN                            R5 0
       17 JUMPIFNOTLT                      R5 R4 ; [+8]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K4 ["versions"]
       22 GETTABLEN                        R3 R4 1
       23 GETTABLEKS                       R3 R3 K5 ["number"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R3
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K6 ["withVersion"]
       30 MOVE                             R5 R2
       31 MOVE                             R6 R3
       32 CALL                             R4 2 1
       33 OR                               R2 R4 R2
       34 GETUPVAL                         R3 2
       35 LOADB                            R4 0
       36 CALL                             R3 1 1
       37 JUMPIFNOTEQKNIL                  R3 ; [+3]
       39 CLOSEUPVALS                      R2
       40 RETURN                           R0 0
       41 GETUPVAL                         R4 3
       42 GETTABLEKS                       R5 R4 K7 ["current"]
       44 ADDK                             R5 R5 K8 [1]
       45 SETTABLEKS                       R5 R4 K7 ["current"]
       47 GETUPVAL                         R4 3
       48 GETTABLEKS                       R4 R4 K7 ["current"]
       50 GETIMPORT                        R5 K11 [task.spawn]
       52 NEWCLOSURE                       R6 P0
       53 CAPTURE                          VAL R3
       54 CAPTURE                          UPVAL U4
       55 CAPTURE                          REF R2
       56 CAPTURE                          UPVAL U2
       57 CAPTURE                          VAL R4
       58 CAPTURE                          UPVAL U3
       59 CAPTURE                          UPVAL U5
       60 CAPTURE                          VAL R1
       61 CAPTURE                          UPVAL U6
       62 CAPTURE                          UPVAL U7
       63 CAPTURE                          UPVAL U8
       64 CALL                             R5 1 0
       65 CLOSEUPVALS                      R2
       66 RETURN                           R0 0

PROTO_3:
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
       27 FASTCALL1                        TYPEOF R4 ; [+3]
       28 MOVE                             R7 R4
       29 GETIMPORT                        R6 K6 [typeof]
       31 CALL                             R6 1 1
       32 JUMPIFNOTEQKS                    R6 K7 ["string"] ; [+7]
       34 GETUPVAL                         R5 4
       35 GETTABLEKS                       R5 R5 K8 ["getAssetIdAndVersion"]
       37 MOVE                             R6 R4
       38 CALL                             R5 1 1
       39 JUMP                             ; [+1]
       40 LOADNIL                          R5
       41 GETUPVAL                         R6 5
       42 GETTABLEKS                       R6 R6 K9 ["AssetVersionsContext"]
       44 GETTABLEKS                       R6 R6 K10 ["useAssetVersions"]
       46 JUMPIFNOT                        R5 ; [+3]
       47 GETTABLEKS                       R7 R5 K11 ["assetId"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R7
       51 CALL                             R6 1 1
       52 GETUPVAL                         R7 0
       53 GETTABLEKS                       R7 R7 K12 ["useMemo"]
       55 NEWCLOSURE                       R8 P0
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R0
       58 NEWTABLE                         R9 0 2
       60 GETTABLEKS                       R10 R2 K13 ["observeNodePropsById"]
       62 GETTABLEKS                       R11 R0 K14 ["GraphPayload"]
       64 GETTABLEKS                       R11 R11 K15 ["id"]
       66 SETLIST                          R9 R10 2 [1]
       68 CALL                             R7 2 1
       69 GETUPVAL                         R8 6
       70 GETTABLEKS                       R8 R8 K16 ["useSignalState"]
       72 MOVE                             R9 R7
       73 CALL                             R8 1 1
       74 GETUPVAL                         R9 0
       75 GETTABLEKS                       R9 R9 K17 ["useRef"]
       77 LOADN                            R10 0
       78 CALL                             R9 1 1
       79 GETUPVAL                         R10 0
       80 GETTABLEKS                       R10 R10 K18 ["useCallback"]
       82 NEWCLOSURE                       R11 P1
       83 CAPTURE                          VAL R6
       84 CAPTURE                          UPVAL U4
       85 CAPTURE                          VAL R7
       86 CAPTURE                          VAL R9
       87 CAPTURE                          VAL R1
       88 CAPTURE                          UPVAL U7
       89 CAPTURE                          UPVAL U8
       90 CAPTURE                          VAL R3
       91 CAPTURE                          VAL R0
       92 NEWTABLE                         R12 0 5
       94 GETTABLEKS                       R13 R0 K14 ["GraphPayload"]
       96 GETTABLEKS                       R13 R13 K15 ["id"]
       98 MOVE                             R14 R7
       99 MOVE                             R15 R6
      100 GETTABLEKS                       R16 R1 K19 ["getAnimationClipAsync"]
      102 GETTABLEKS                       R17 R3 K20 ["setNodePropertiesAsync"]
      104 SETLIST                          R12 R13 5 [1]
      106 CALL                             R10 2 1
      107 GETTABLEKS                       R11 R0 K14 ["GraphPayload"]
      109 GETTABLEKS                       R11 R11 K21 ["inputPinToConnectionMap"]
      111 JUMPIFNOT                        R11 ; [+3]
      112 GETTABLEKS                       R12 R11 K3 ["AnimationId"]
      114 JUMP                             ; [+1]
      115 LOADNIL                          R12
      116 DUPTABLE                         R13 K25 [{"isLatest", "isAnimationIdBound", "onVersionChanged"}]
      117 LOADB                            R14 1
      118 GETTABLEKS                       R16 R0 K4 ["PropertyLookup"]
      120 GETUPVAL                         R17 7
      121 GETTABLEKS                       R17 R17 K26 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
      123 GETTABLE                         R15 R16 R17
      124 JUMPIFEQKB                       R15 TRUE ; [+10]
      126 LOADB                            R14 0
      127 JUMPIFEQKNIL                     R5 ; [+7]
      129 GETTABLEKS                       R15 R5 K27 ["version"]
      131 JUMPIFEQKNIL                     R15 ; [+2]
      133 LOADB                            R14 0 +1
      134 LOADB                            R14 1
      135 SETTABLEKS                       R14 R13 K22 ["isLatest"]
      137 GETUPVAL                         R14 2
      138 GETTABLEKS                       R14 R14 K28 ["isPropertyParameterized"]
      140 MOVE                             R15 R8
      141 LOADK                            R16 K3 ["AnimationId"]
      142 CALL                             R14 2 1
      143 JUMPIF                           R14 ; [+9]
      144 LOADB                            R14 0
      145 JUMPIFEQKNIL                     R12 ; [+7]
      147 GETTABLEKS                       R15 R12 K29 ["isValueNodeConnection"]
      149 JUMPIFEQKB                       R15 TRUE ; [+2]
      151 LOADB                            R14 0 +1
      152 LOADB                            R14 1
      153 SETTABLEKS                       R14 R13 K23 ["isAnimationIdBound"]
      155 SETTABLEKS                       R10 R13 K24 ["onVersionChanged"]
      157 RETURN                           R13 1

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
       36 GETTABLEKS                       R5 R5 K15 ["Constants"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Contexts"]
       43 GETTABLEKS                       R6 R6 K16 ["NativeGraphContext"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K12 ["Parent"]
       50 GETTABLEKS                       R7 R7 K17 ["NodeGraphing"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K12 ["Parent"]
       57 GETTABLEKS                       R8 R8 K18 ["React"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K12 ["Parent"]
       64 GETTABLEKS                       R9 R9 K19 ["SignalsReact"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K14 ["Util"]
       71 GETTABLEKS                       R10 R10 K20 ["Nodes"]
       73 GETTABLEKS                       R10 R10 K21 ["getTrimChangesForClip"]
       75 CALL                             R9 1 1
       76 GETTABLEKS                       R10 R3 K22 ["AssetIdUtils"]
       78 DUPCLOSURE                       R11 K23 [PROTO_3]
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R1
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R10
       84 CAPTURE                          VAL R3
       85 CAPTURE                          VAL R8
       86 CAPTURE                          VAL R4
       87 CAPTURE                          VAL R9
       88 RETURN                           R11 1
