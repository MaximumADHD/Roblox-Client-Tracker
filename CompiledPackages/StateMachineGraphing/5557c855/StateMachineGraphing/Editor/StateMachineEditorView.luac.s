PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ViewportRectContext"]
        6 GETTABLEKS                       R2 R2 K2 ["Context"]
        8 CALL                             R1 1 1
        9 GETTABLEKS                       R2 R0 K3 ["getterRef"]
       11 GETTABLEKS                       R3 R1 K4 ["observeViewportRect"]
       13 SETTABLEKS                       R3 R2 K5 ["current"]
       15 LOADNIL                          R2
       16 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["AbsoluteSize"]
        4 GETTABLEKS                       R1 R1 K1 ["X"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U0
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["AbsoluteSize"]
       11 GETTABLEKS                       R2 R2 K1 ["X"]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 0
       15 LOADK                            R3 K0 ["AbsoluteSize"]
       16 NAMECALL                         R1 R1 K2 ["GetPropertyChangedSignal"]
       18 CALL                             R1 2 1
       19 MOVE                             R3 R0
       20 NAMECALL                         R1 R1 K3 ["Connect"]
       22 CALL                             R1 2 1
       23 NEWCLOSURE                       R2 P1
       24 CAPTURE                          VAL R1
       25 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 LOADN                            R1 0
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useState"]
        8 LOADNIL                          R3
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K1 ["useEffect"]
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R2
       15 CAPTURE                          VAL R1
       16 NEWTABLE                         R6 0 1
       18 MOVE                             R7 R2
       19 SETLIST                          R6 R7 1 [1]
       21 CALL                             R4 2 0
       22 MOVE                             R4 R0
       23 MOVE                             R5 R3
       24 RETURN                           R4 2

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ParameterPaneBoundsContext"]
        6 GETTABLEKS                       R2 R2 K2 ["Context"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K3 ["useSignalState"]
       12 GETTABLEKS                       R3 R1 K4 ["observeRightEdge"]
       14 CALL                             R2 1 1
       15 ADDK                             R3 R2 K5 [12]
       16 GETUPVAL                         R4 3
       17 CALL                             R4 0 2
       18 GETUPVAL                         R6 3
       19 CALL                             R6 0 2
       20 SUB                              R9 R4 R6
       21 DIVK                             R8 R9 K6 [2]
       22 LOADB                            R9 0
       23 LOADN                            R10 0
       24 JUMPIFNOTLT                      R10 R4 ; [+5]
       26 JUMPIFLT                         R8 R3 ; [+2]
       28 LOADB                            R9 0 +1
       29 LOADB                            R9 1
       30 JUMPIFNOT                        R9 ; [+3]
       31 GETIMPORT                        R10 K9 [Vector2.zero]
       33 JUMP                             ; [+5]
       34 GETIMPORT                        R10 K11 [Vector2.new]
       36 LOADK                            R11 K12 [0.5]
       37 LOADN                            R12 0
       38 CALL                             R10 2 1
       39 GETUPVAL                         R11 0
       40 GETTABLEKS                       R11 R11 K13 ["createElement"]
       42 GETUPVAL                         R12 0
       43 GETTABLEKS                       R12 R12 K14 ["Fragment"]
       45 LOADNIL                          R13
       46 DUPTABLE                         R14 K17 [{"Measure", "Host"}]
       47 GETUPVAL                         R15 0
       48 GETTABLEKS                       R15 R15 K13 ["createElement"]
       50 LOADK                            R16 K18 ["Frame"]
       51 DUPTABLE                         R17 K23 [{["Size"], ["BackgroundTransparency"] = 1, ["ref"]}]
       52 GETIMPORT                        R18 K26 [UDim2.fromScale]
       54 LOADN                            R19 1
       55 LOADN                            R20 0
       56 CALL                             R18 2 1
       57 SETTABLEKS                       R18 R17 K19 ["Size"]
       59 SETTABLEKS                       R5 R17 K22 ["ref"]
       61 CALL                             R15 2 1
       62 SETTABLEKS                       R15 R14 K15 ["Measure"]
       64 GETUPVAL                         R15 0
       65 GETTABLEKS                       R15 R15 K13 ["createElement"]
       67 LOADK                            R16 K18 ["Frame"]
       68 DUPTABLE                         R17 K32 [{["AnchorPoint"], ["Position"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["ZIndex"] = 10}]
       69 SETTABLEKS                       R10 R17 K27 ["AnchorPoint"]
       71 JUMPIFNOT                        R9 ; [+6]
       72 GETIMPORT                        R18 K34 [UDim2.fromOffset]
       74 MOVE                             R19 R3
       75 LOADN                            R20 12
       76 CALL                             R18 2 1
       77 JUMP                             ; [+7]
       78 GETIMPORT                        R18 K35 [UDim2.new]
       80 LOADK                            R19 K12 [0.5]
       81 LOADN                            R20 0
       82 LOADN                            R21 0
       83 LOADN                            R22 12
       84 CALL                             R18 4 1
       85 SETTABLEKS                       R18 R17 K28 ["Position"]
       87 GETIMPORT                        R18 K34 [UDim2.fromOffset]
       89 LOADN                            R19 2048
       90 LOADN                            R20 0
       91 CALL                             R18 2 1
       92 SETTABLEKS                       R18 R17 K19 ["Size"]
       94 GETIMPORT                        R18 K38 [Enum.AutomaticSize.Y]
       96 SETTABLEKS                       R18 R17 K29 ["AutomaticSize"]
       98 DUPTABLE                         R18 K40 [{"Content"}]
       99 GETUPVAL                         R19 0
      100 GETTABLEKS                       R19 R19 K13 ["createElement"]
      102 LOADK                            R20 K18 ["Frame"]
      103 DUPTABLE                         R21 K41 [{["AnchorPoint"], ["Position"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["ref"]}]
      104 SETTABLEKS                       R10 R21 K27 ["AnchorPoint"]
      106 JUMPIFNOT                        R9 ; [+6]
      107 GETIMPORT                        R22 K26 [UDim2.fromScale]
      109 LOADN                            R23 0
      110 LOADN                            R24 0
      111 CALL                             R22 2 1
      112 JUMP                             ; [+5]
      113 GETIMPORT                        R22 K26 [UDim2.fromScale]
      115 LOADK                            R23 K12 [0.5]
      116 LOADN                            R24 0
      117 CALL                             R22 2 1
      118 SETTABLEKS                       R22 R21 K28 ["Position"]
      120 GETIMPORT                        R22 K34 [UDim2.fromOffset]
      122 LOADN                            R23 0
      123 LOADN                            R24 0
      124 CALL                             R22 2 1
      125 SETTABLEKS                       R22 R21 K19 ["Size"]
      127 GETIMPORT                        R22 K43 [Enum.AutomaticSize.XY]
      129 SETTABLEKS                       R22 R21 K29 ["AutomaticSize"]
      131 SETTABLEKS                       R7 R21 K22 ["ref"]
      133 GETTABLEKS                       R22 R0 K44 ["children"]
      135 CALL                             R19 3 1
      136 SETTABLEKS                       R19 R18 K39 ["Content"]
      138 CALL                             R15 3 1
      139 SETTABLEKS                       R15 R14 K16 ["Host"]
      141 CALL                             R11 3 -1
      142 RETURN                           R11 -1

PROTO_6:
        0 DUPTABLE                         R0 K2 [{"nodeLibrary", "renderProperty"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K3 ["NODE_LIBRARY"]
        4 GETTABLEKS                       R1 R1 K0 ["nodeLibrary"]
        6 SETTABLEKS                       R1 R0 K0 ["nodeLibrary"]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["renderProperty"]
       11 SETTABLEKS                       R1 R0 K1 ["renderProperty"]
       13 RETURN                           R0 1

PROTO_7:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIFEQKNIL                     R1 ; [+17]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["getState"]
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R3 0
       10 CALL                             R1 2 1
       11 JUMPIFNOT                        R1 ; [+9]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K1 ["isSynthetic"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 1
       17 JUMPIF                           R2 ; [+3]
       18 GETUPVAL                         R2 0
       19 LOADB                            R3 1
       20 SETTABLE                         R3 R0 R2
       21 RETURN                           R0 1

PROTO_8:
        0 DUPTABLE                         R0 K7 [{[1], ["selectionStyle"] = "emphasis", ["activeStyle"] = "shift400", ["switchToState"], ["isSwitchToStateDisabled"]}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["activeStateIds"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K8 ["onSwitchToState"]
        7 SETTABLEKS                       R1 R0 K5 ["switchToState"]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K6 ["isSwitchToStateDisabled"]
       12 SETTABLEKS                       R1 R0 K6 ["isSwitchToStateDisabled"]
       14 RETURN                           R0 1

PROTO_9:
        0 LOADNIL                          R1
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["Vector2"] ; [+12]
        8 DUPTABLE                         R2 K5 [{"x", "y"}]
        9 GETTABLEKS                       R3 R0 K6 ["X"]
       11 SETTABLEKS                       R3 R2 K3 ["x"]
       13 GETTABLEKS                       R3 R0 K7 ["Y"]
       15 SETTABLEKS                       R3 R2 K4 ["y"]
       17 MOVE                             R1 R2
       18 JUMP                             ; [+14]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K8 ["current"]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K9 ["newStatePosition"]
       25 JUMPIFNOT                        R2 ; [+4]
       26 MOVE                             R4 R2
       27 LOADB                            R5 0
       28 CALL                             R4 1 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R4
       31 CALL                             R3 1 1
       32 MOVE                             R1 R3
       33 GETUPVAL                         R2 2
       34 GETTABLEKS                       R2 R2 K10 ["findFreePosition"]
       36 GETUPVAL                         R3 3
       37 MOVE                             R4 R1
       38 CALL                             R2 2 1
       39 MOVE                             R1 R2
       40 GETUPVAL                         R2 4
       41 GETTABLEKS                       R2 R2 K11 ["createState"]
       43 GETUPVAL                         R3 1
       44 GETTABLEKS                       R3 R3 K12 ["nextStateName"]
       46 GETUPVAL                         R4 3
       47 CALL                             R3 1 1
       48 MOVE                             R4 R1
       49 CALL                             R2 2 0
       50 RETURN                           R0 0

PROTO_10:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETUPVAL                         R7 0
        7 GETTABLEKS                       R7 R7 K0 ["getState"]
        9 GETUPVAL                         R8 1
       10 MOVE                             R9 R6
       11 CALL                             R7 2 1
       12 JUMPIFNOT                        R7 ; [+13]
       13 GETUPVAL                         R8 0
       14 GETTABLEKS                       R8 R8 K1 ["isSynthetic"]
       16 MOVE                             R9 R7
       17 CALL                             R8 1 1
       18 JUMPIF                           R8 ; [+7]
       19 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       21 MOVE                             R9 R1
       22 MOVE                             R10 R6
       23 GETIMPORT                        R8 K4 [table.insert]
       25 CALL                             R8 2 0
       26 FORGLOOP                         R2 2 ; [-21]
       28 LENGTH                           R2 R1
       29 LOADN                            R3 0
       30 JUMPIFNOTLT                      R3 R2 ; [+6]
       32 GETUPVAL                         R2 2
       33 GETTABLEKS                       R2 R2 K5 ["deleteStates"]
       35 MOVE                             R3 R1
       36 CALL                             R2 1 0
       37 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createTransition"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createStateAndTransition"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["nextStateName"]
        7 GETUPVAL                         R5 2
        8 CALL                             R4 1 1
        9 DUPTABLE                         R5 K4 [{"x", "y"}]
       10 GETTABLEKS                       R6 R1 K5 ["X"]
       12 SETTABLEKS                       R6 R5 K2 ["x"]
       14 GETTABLEKS                       R6 R1 K6 ["Y"]
       16 SETTABLEKS                       R6 R5 K3 ["y"]
       18 CALL                             R2 3 0
       19 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getState"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 JUMPIFEQKNIL                     R2 ; [+7]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K1 ["isSynthetic"]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 1
       13 JUMPIFNOT                        R3 ; [+2]
       14 LOADB                            R3 0
       15 RETURN                           R3 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K0 ["getState"]
       19 GETUPVAL                         R4 1
       20 MOVE                             R5 R0
       21 CALL                             R3 2 1
       22 JUMPIFNOT                        R3 ; [+12]
       23 GETTABLEKS                       R4 R3 K2 ["isStart"]
       25 JUMPIFNOT                        R4 ; [+9]
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K3 ["hasOutgoingTransition"]
       29 GETUPVAL                         R5 1
       30 MOVE                             R6 R0
       31 CALL                             R4 2 1
       32 JUMPIFNOT                        R4 ; [+2]
       33 LOADB                            R4 0
       34 RETURN                           R4 1
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K4 ["hasTransition"]
       38 GETUPVAL                         R6 1
       39 MOVE                             R7 R0
       40 MOVE                             R8 R1
       41 CALL                             R5 3 1
       42 NOT                              R4 R5
       43 RETURN                           R4 1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["hasTransition"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R1
        5 MOVE                             R5 R0
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Localization"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["useContext"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K4 ["Context"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K3 ["useContext"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K4 ["Context"]
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 1
       23 GETTABLEKS                       R4 R4 K3 ["useContext"]
       25 GETUPVAL                         R5 4
       26 GETTABLEKS                       R5 R5 K5 ["NodeLibraryContext"]
       28 GETTABLEKS                       R5 R5 K4 ["Context"]
       30 CALL                             R4 1 1
       31 GETUPVAL                         R5 1
       32 GETTABLEKS                       R5 R5 K6 ["useMemo"]
       34 NEWCLOSURE                       R6 P0
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          VAL R4
       37 NEWTABLE                         R7 0 1
       39 GETTABLEKS                       R8 R4 K7 ["renderProperty"]
       41 SETLIST                          R7 R8 1 [1]
       43 CALL                             R5 2 1
       44 GETUPVAL                         R6 6
       45 GETTABLEKS                       R6 R6 K8 ["useSignalState"]
       47 GETTABLEKS                       R7 R3 K9 ["observeData"]
       49 CALL                             R6 1 1
       50 GETTABLEKS                       R7 R0 K10 ["debugData"]
       52 JUMPIFNOT                        R7 ; [+3]
       53 GETTABLEKS                       R8 R7 K11 ["activeStateId"]
       55 JUMP                             ; [+1]
       56 LOADNIL                          R8
       57 GETUPVAL                         R9 1
       58 GETTABLEKS                       R9 R9 K6 ["useMemo"]
       60 NEWCLOSURE                       R10 P1
       61 CAPTURE                          VAL R8
       62 CAPTURE                          UPVAL U7
       63 CAPTURE                          VAL R6
       64 NEWTABLE                         R11 0 2
       66 MOVE                             R12 R8
       67 MOVE                             R13 R6
       68 SETLIST                          R11 R12 2 [1]
       70 CALL                             R9 2 1
       71 GETUPVAL                         R10 1
       72 GETTABLEKS                       R10 R10 K6 ["useMemo"]
       74 NEWCLOSURE                       R11 P2
       75 CAPTURE                          VAL R9
       76 CAPTURE                          VAL R0
       77 NEWTABLE                         R12 0 5
       79 MOVE                             R13 R9
       80 LOADK                            R14 K12 ["emphasis"]
       81 LOADK                            R15 K13 ["shift400"]
       82 GETTABLEKS                       R16 R0 K14 ["onSwitchToState"]
       84 GETTABLEKS                       R17 R0 K15 ["isSwitchToStateDisabled"]
       86 SETLIST                          R12 R13 5 [1]
       88 CALL                             R10 2 1
       89 GETUPVAL                         R11 1
       90 GETTABLEKS                       R11 R11 K16 ["useRef"]
       92 LOADNIL                          R12
       93 CALL                             R11 1 1
       94 GETUPVAL                         R12 8
       95 GETTABLEKS                       R12 R12 K17 ["useEventCallback"]
       97 NEWCLOSURE                       R13 P3
       98 CAPTURE                          VAL R11
       99 CAPTURE                          UPVAL U9
      100 CAPTURE                          UPVAL U7
      101 CAPTURE                          VAL R6
      102 CAPTURE                          VAL R3
      103 CALL                             R12 1 1
      104 GETUPVAL                         R13 8
      105 GETTABLEKS                       R13 R13 K17 ["useEventCallback"]
      107 NEWCLOSURE                       R14 P4
      108 CAPTURE                          UPVAL U7
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R3
      111 CALL                             R13 1 1
      112 GETUPVAL                         R14 8
      113 GETTABLEKS                       R14 R14 K17 ["useEventCallback"]
      115 NEWCLOSURE                       R15 P5
      116 CAPTURE                          VAL R3
      117 CALL                             R14 1 1
      118 GETUPVAL                         R15 8
      119 GETTABLEKS                       R15 R15 K17 ["useEventCallback"]
      121 NEWCLOSURE                       R16 P6
      122 CAPTURE                          VAL R3
      123 CAPTURE                          UPVAL U9
      124 CAPTURE                          VAL R6
      125 CALL                             R15 1 1
      126 GETUPVAL                         R16 8
      127 GETTABLEKS                       R16 R16 K17 ["useEventCallback"]
      129 NEWCLOSURE                       R17 P7
      130 CAPTURE                          UPVAL U7
      131 CAPTURE                          VAL R6
      132 CALL                             R16 1 1
      133 GETUPVAL                         R17 8
      134 GETTABLEKS                       R17 R17 K17 ["useEventCallback"]
      136 NEWCLOSURE                       R18 P8
      137 CAPTURE                          UPVAL U7
      138 CAPTURE                          VAL R6
      139 CALL                             R17 1 1
      140 DUPTABLE                         R18 K19 [{"Buttons"}]
      141 GETUPVAL                         R19 1
      142 GETTABLEKS                       R19 R19 K20 ["createElement"]
      144 GETUPVAL                         R20 10
      145 GETTABLEKS                       R20 R20 K21 ["View"]
      147 DUPTABLE                         R21 K24 [{["tag"] = "row auto-xy gap-small padding-small radius-small bg-surface-200 stroke-muted"}]
      148 DUPTABLE                         R22 K27 [{"BackButton", "CreateState"}]
      149 GETUPVAL                         R23 1
      150 GETTABLEKS                       R23 R23 K20 ["createElement"]
      152 GETUPVAL                         R24 10
      153 GETTABLEKS                       R24 R24 K28 ["Button"]
      155 DUPTABLE                         R25 K38 [{["tag"] = "auto-xy", ["text"], ["icon"] = "arrow-large-left", ["size"], ["variant"], ["onActivated"], ["LayoutOrder"] = 1}]
      156 GETUPVAL                         R27 11
      157 CALL                             R27 0 1
      158 JUMPIFNOT                        R27 ; [+21]
      159 LOADK                            R28 K39 ["Common"]
      160 LOADK                            R29 K40 ["StateMachineGraphing"]
      161 LOADK                            R30 K41 ["Toolbar"]
      162 LOADK                            R31 K42 ["BackTo"]
      163 DUPTABLE                         R32 K44 [{"graphName"}]
      164 GETTABLEKS                       R33 R0 K45 ["backLabel"]
      166 JUMPIF                           R33 ; [+7]
      167 LOADK                            R35 K39 ["Common"]
      168 LOADK                            R36 K40 ["StateMachineGraphing"]
      169 LOADK                            R37 K41 ["Toolbar"]
      170 LOADK                            R38 K46 ["DefaultGraphName"]
      171 NAMECALL                         R33 R1 K47 ["getExternalText"]
      173 CALL                             R33 5 1
      174 SETTABLEKS                       R33 R32 K43 ["graphName"]
      176 NAMECALL                         R26 R1 K47 ["getExternalText"]
      178 CALL                             R26 6 1
      179 JUMP                             ; [+7]
      180 LOADK                            R26 K48 ["Back to %*"]
      181 GETTABLEKS                       R29 R0 K45 ["backLabel"]
      183 ORK                              R28 R29 K49 ["Graph"]
      184 NAMECALL                         R26 R26 K50 ["format"]
      186 CALL                             R26 2 1
      187 SETTABLEKS                       R26 R25 K30 ["text"]
      189 GETUPVAL                         R26 10
      190 GETTABLEKS                       R26 R26 K51 ["Enums"]
      192 GETTABLEKS                       R26 R26 K52 ["InputSize"]
      194 GETTABLEKS                       R26 R26 K53 ["Small"]
      196 SETTABLEKS                       R26 R25 K33 ["size"]
      198 GETUPVAL                         R26 10
      199 GETTABLEKS                       R26 R26 K51 ["Enums"]
      201 GETTABLEKS                       R26 R26 K54 ["ButtonVariant"]
      203 GETTABLEKS                       R26 R26 K55 ["Standard"]
      205 SETTABLEKS                       R26 R25 K34 ["variant"]
      207 GETTABLEKS                       R26 R2 K56 ["close"]
      209 SETTABLEKS                       R26 R25 K35 ["onActivated"]
      211 CALL                             R23 2 1
      212 SETTABLEKS                       R23 R22 K25 ["BackButton"]
      214 GETUPVAL                         R23 1
      215 GETTABLEKS                       R23 R23 K20 ["createElement"]
      217 GETUPVAL                         R24 10
      218 GETTABLEKS                       R24 R24 K28 ["Button"]
      220 DUPTABLE                         R25 K59 [{["tag"] = "auto-xy", ["text"], ["icon"] = "plus-large", ["size"], ["variant"], ["onActivated"], ["LayoutOrder"] = 2}]
      221 GETUPVAL                         R27 11
      222 CALL                             R27 0 1
      223 JUMPIFNOT                        R27 ; [+8]
      224 LOADK                            R28 K39 ["Common"]
      225 LOADK                            R29 K40 ["StateMachineGraphing"]
      226 LOADK                            R30 K41 ["Toolbar"]
      227 LOADK                            R31 K26 ["CreateState"]
      228 NAMECALL                         R26 R1 K47 ["getExternalText"]
      230 CALL                             R26 5 1
      231 JUMP                             ; [+1]
      232 LOADK                            R26 K60 ["Create State"]
      233 SETTABLEKS                       R26 R25 K30 ["text"]
      235 GETUPVAL                         R26 10
      236 GETTABLEKS                       R26 R26 K51 ["Enums"]
      238 GETTABLEKS                       R26 R26 K52 ["InputSize"]
      240 GETTABLEKS                       R26 R26 K53 ["Small"]
      242 SETTABLEKS                       R26 R25 K33 ["size"]
      244 GETUPVAL                         R26 10
      245 GETTABLEKS                       R26 R26 K51 ["Enums"]
      247 GETTABLEKS                       R26 R26 K54 ["ButtonVariant"]
      249 GETTABLEKS                       R26 R26 K55 ["Standard"]
      251 SETTABLEKS                       R26 R25 K34 ["variant"]
      253 SETTABLEKS                       R12 R25 K35 ["onActivated"]
      255 CALL                             R23 2 1
      256 SETTABLEKS                       R23 R22 K26 ["CreateState"]
      258 CALL                             R19 3 1
      259 SETTABLEKS                       R19 R18 K18 ["Buttons"]
      261 GETUPVAL                         R20 12
      262 CALL                             R20 0 1
      263 JUMPIFNOT                        R20 ; [+8]
      264 GETUPVAL                         R19 1
      265 GETTABLEKS                       R19 R19 K20 ["createElement"]
      267 GETUPVAL                         R20 13
      268 LOADNIL                          R21
      269 MOVE                             R22 R18
      270 CALL                             R19 3 1
      271 JUMP                             ; [+34]
      272 GETUPVAL                         R19 1
      273 GETTABLEKS                       R19 R19 K20 ["createElement"]
      275 LOADK                            R20 K61 ["Frame"]
      276 DUPTABLE                         R21 K69 [{["AnchorPoint"], ["Position"], ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["ZIndex"] = 10}]
      277 GETIMPORT                        R22 K72 [Vector2.new]
      279 LOADK                            R23 K73 [0.5]
      280 LOADN                            R24 0
      281 CALL                             R22 2 1
      282 SETTABLEKS                       R22 R21 K62 ["AnchorPoint"]
      284 GETIMPORT                        R22 K75 [UDim2.new]
      286 LOADK                            R23 K73 [0.5]
      287 LOADN                            R24 0
      288 LOADN                            R25 0
      289 LOADN                            R26 12
      290 CALL                             R22 4 1
      291 SETTABLEKS                       R22 R21 K63 ["Position"]
      293 GETIMPORT                        R22 K77 [UDim2.fromOffset]
      295 LOADN                            R23 0
      296 LOADN                            R24 0
      297 CALL                             R22 2 1
      298 SETTABLEKS                       R22 R21 K64 ["Size"]
      300 GETIMPORT                        R22 K80 [Enum.AutomaticSize.XY]
      302 SETTABLEKS                       R22 R21 K65 ["AutomaticSize"]
      304 MOVE                             R22 R18
      305 CALL                             R19 3 1
      306 GETUPVAL                         R20 1
      307 GETTABLEKS                       R20 R20 K20 ["createElement"]
      309 GETUPVAL                         R21 10
      310 GETTABLEKS                       R21 R21 K21 ["View"]
      312 DUPTABLE                         R22 K82 [{["tag"] = "size-full-full"}]
      313 DUPTABLE                         R23 K84 [{"Contexts"}]
      314 GETUPVAL                         R24 1
      315 GETTABLEKS                       R24 R24 K20 ["createElement"]
      317 GETUPVAL                         R25 14
      318 GETTABLEKS                       R25 R25 K85 ["Provider"]
      320 DUPTABLE                         R26 K87 [{"children"}]
      321 GETUPVAL                         R27 1
      322 GETTABLEKS                       R27 R27 K20 ["createElement"]
      324 GETUPVAL                         R28 15
      325 GETTABLEKS                       R28 R28 K85 ["Provider"]
      327 DUPTABLE                         R29 K92 [{"onCreateTransition", "onCreateStateAndTransition", "isValidTarget", "hasReverseTransition", "children"}]
      328 SETTABLEKS                       R14 R29 K88 ["onCreateTransition"]
      330 SETTABLEKS                       R15 R29 K89 ["onCreateStateAndTransition"]
      332 SETTABLEKS                       R16 R29 K90 ["isValidTarget"]
      334 SETTABLEKS                       R17 R29 K91 ["hasReverseTransition"]
      336 GETUPVAL                         R30 1
      337 GETTABLEKS                       R30 R30 K20 ["createElement"]
      339 GETUPVAL                         R31 8
      340 GETTABLEKS                       R31 R31 K93 ["ContextStack"]
      342 DUPTABLE                         R32 K95 [{"providers"}]
      343 NEWTABLE                         R33 0 5
      345 GETUPVAL                         R34 1
      346 GETTABLEKS                       R34 R34 K20 ["createElement"]
      348 GETUPVAL                         R35 4
      349 GETTABLEKS                       R35 R35 K5 ["NodeLibraryContext"]
      351 GETTABLEKS                       R35 R35 K85 ["Provider"]
      353 DUPTABLE                         R36 K97 [{"value"}]
      354 SETTABLEKS                       R5 R36 K96 ["value"]
      356 CALL                             R34 2 1
      357 GETUPVAL                         R35 1
      358 GETTABLEKS                       R35 R35 K20 ["createElement"]
      360 GETUPVAL                         R36 4
      361 GETTABLEKS                       R36 R36 K98 ["ContextMenuOverrideContext"]
      363 GETTABLEKS                       R36 R36 K4 ["Context"]
      365 GETTABLEKS                       R36 R36 K85 ["Provider"]
      367 DUPTABLE                         R37 K97 [{"value"}]
      368 GETUPVAL                         R38 16
      369 SETTABLEKS                       R38 R37 K96 ["value"]
      371 CALL                             R35 2 1
      372 GETUPVAL                         R36 1
      373 GETTABLEKS                       R36 R36 K20 ["createElement"]
      375 GETUPVAL                         R37 17
      376 GETTABLEKS                       R37 R37 K4 ["Context"]
      378 GETTABLEKS                       R37 R37 K85 ["Provider"]
      380 DUPTABLE                         R38 K97 [{"value"}]
      381 SETTABLEKS                       R10 R38 K96 ["value"]
      383 CALL                             R36 2 1
      384 GETUPVAL                         R37 1
      385 GETTABLEKS                       R37 R37 K20 ["createElement"]
      387 GETUPVAL                         R38 18
      388 DUPTABLE                         R39 K103 [{"onCreateState", "onDeleteStates", "parameters", "parameterGraphContext"}]
      389 SETTABLEKS                       R12 R39 K99 ["onCreateState"]
      391 SETTABLEKS                       R13 R39 K100 ["onDeleteStates"]
      393 GETTABLEKS                       R40 R0 K101 ["parameters"]
      395 SETTABLEKS                       R40 R39 K101 ["parameters"]
      397 GETTABLEKS                       R40 R0 K102 ["parameterGraphContext"]
      399 SETTABLEKS                       R40 R39 K102 ["parameterGraphContext"]
      401 CALL                             R37 2 1
      402 GETUPVAL                         R38 1
      403 GETTABLEKS                       R38 R38 K20 ["createElement"]
      405 GETUPVAL                         R39 19
      406 GETTABLEKS                       R39 R39 K85 ["Provider"]
      408 NEWTABLE                         R40 0 0
      410 CALL                             R38 2 -1
      411 SETLIST                          R33 R34 -1 [1]
      413 SETTABLEKS                       R33 R32 K94 ["providers"]
      415 DUPTABLE                         R33 K104 [{"Graph"}]
      416 GETUPVAL                         R34 1
      417 GETTABLEKS                       R34 R34 K20 ["createElement"]
      419 GETUPVAL                         R35 4
      420 GETTABLEKS                       R35 R35 K105 ["GraphingCanvas"]
      422 DUPTABLE                         R36 K108 [{"initialGraphRect", "childrenBehindNodes"}]
      423 GETUPVAL                         R37 20
      424 SETTABLEKS                       R37 R36 K106 ["initialGraphRect"]
      426 GETUPVAL                         R37 1
      427 GETTABLEKS                       R37 R37 K20 ["createElement"]
      429 GETUPVAL                         R38 21
      430 DUPTABLE                         R39 K111 [{"fillTransitionId", "fillFraction"}]
      431 JUMPIFNOT                        R7 ; [+3]
      432 GETTABLEKS                       R40 R7 K112 ["activeTransitionId"]
      434 JUMP                             ; [+1]
      435 LOADNIL                          R40
      436 SETTABLEKS                       R40 R39 K109 ["fillTransitionId"]
      438 JUMPIFNOT                        R7 ; [+4]
      439 GETTABLEKS                       R41 R7 K114 ["transitionProgress"]
      441 ORK                              R40 R41 K113 [0]
      442 JUMP                             ; [+1]
      443 LOADN                            R40 0
      444 SETTABLEKS                       R40 R39 K110 ["fillFraction"]
      446 CALL                             R37 2 1
      447 SETTABLEKS                       R37 R36 K107 ["childrenBehindNodes"]
      449 GETUPVAL                         R37 1
      450 GETTABLEKS                       R37 R37 K20 ["createElement"]
      452 GETUPVAL                         R38 1
      453 GETTABLEKS                       R38 R38 K115 ["Fragment"]
      455 LOADNIL                          R39
      456 GETTABLEKS                       R40 R0 K86 ["children"]
      458 CALL                             R37 3 1
      459 GETUPVAL                         R38 1
      460 GETTABLEKS                       R38 R38 K20 ["createElement"]
      462 GETUPVAL                         R39 22
      463 DUPTABLE                         R40 K117 [{"getterRef"}]
      464 SETTABLEKS                       R11 R40 K116 ["getterRef"]
      466 CALL                             R38 2 1
      467 MOVE                             R39 R19
      468 CALL                             R34 5 1
      469 SETTABLEKS                       R34 R33 K49 ["Graph"]
      471 CALL                             R30 3 1
      472 SETTABLEKS                       R30 R29 K86 ["children"]
      474 CALL                             R27 2 1
      475 SETTABLEKS                       R27 R26 K86 ["children"]
      477 CALL                             R24 2 1
      478 SETTABLEKS                       R24 R23 K83 ["Contexts"]
      480 CALL                             R20 3 -1
      481 RETURN                           R20 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StateMachineGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["NodeGraphing"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Parent"]
       39 GETTABLEKS                       R6 R6 K11 ["ReactUtils"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K6 ["Parent"]
       46 GETTABLEKS                       R7 R7 K12 ["Signals"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K6 ["Parent"]
       53 GETTABLEKS                       R8 R8 K13 ["SignalsReact"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K14 ["Contexts"]
       60 GETTABLEKS                       R9 R9 K15 ["StateMachineConnectContext"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K16 ["Components"]
       67 GETTABLEKS                       R10 R10 K17 ["StateMachineContextMenu"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K18 ["Data"]
       74 GETTABLEKS                       R11 R11 K19 ["StateMachineData"]
       76 CALL                             R10 1 1
       77 GETIMPORT                        R11 K5 [require]
       79 GETTABLEKS                       R12 R0 K14 ["Contexts"]
       81 GETTABLEKS                       R12 R12 K20 ["StateMachineDataContext"]
       83 CALL                             R11 1 1
       84 GETIMPORT                        R12 K5 [require]
       86 GETTABLEKS                       R13 R0 K16 ["Components"]
       88 GETTABLEKS                       R13 R13 K21 ["StateMachineEdges"]
       90 CALL                             R12 1 1
       91 GETIMPORT                        R13 K5 [require]
       93 GETTABLEKS                       R14 R0 K14 ["Contexts"]
       95 GETTABLEKS                       R14 R14 K22 ["StateMachineGeometryContext"]
       97 CALL                             R13 1 1
       98 GETIMPORT                        R14 K5 [require]
      100 GETTABLEKS                       R15 R0 K14 ["Contexts"]
      102 GETTABLEKS                       R15 R15 K23 ["StateMachineGraphContext"]
      104 CALL                             R14 1 1
      105 GETIMPORT                        R15 K5 [require]
      107 GETTABLEKS                       R16 R0 K14 ["Contexts"]
      109 GETTABLEKS                       R16 R16 K24 ["StateMachineNavContext"]
      111 CALL                             R15 1 1
      112 GETIMPORT                        R16 K5 [require]
      114 GETTABLEKS                       R17 R0 K14 ["Contexts"]
      116 GETTABLEKS                       R17 R17 K25 ["StateMachineNodeLibrary"]
      118 CALL                             R16 1 1
      119 GETIMPORT                        R17 K5 [require]
      121 GETTABLEKS                       R18 R0 K14 ["Contexts"]
      123 GETTABLEKS                       R18 R18 K26 ["StateMachinePreviewContext"]
      125 CALL                             R17 1 1
      126 GETIMPORT                        R18 K5 [require]
      128 GETTABLEKS                       R19 R0 K14 ["Contexts"]
      130 GETTABLEKS                       R19 R19 K27 ["StateMachineSelectionContext"]
      132 CALL                             R18 1 1
      133 GETIMPORT                        R19 K5 [require]
      135 GETTABLEKS                       R20 R0 K18 ["Data"]
      137 GETTABLEKS                       R20 R20 K28 ["StateMachineTypes"]
      139 CALL                             R19 1 1
      140 GETIMPORT                        R20 K5 [require]
      142 GETTABLEKS                       R21 R0 K29 ["Util"]
      144 GETTABLEKS                       R21 R21 K30 ["StateMachineUtils"]
      146 CALL                             R20 1 1
      147 GETIMPORT                        R21 K5 [require]
      149 GETTABLEKS                       R22 R0 K31 ["Flags"]
      151 GETTABLEKS                       R22 R22 K32 ["getFFlagAnimGraphUI_Localization2"]
      153 CALL                             R21 1 1
      154 GETIMPORT                        R22 K5 [require]
      156 GETTABLEKS                       R23 R0 K31 ["Flags"]
      158 GETTABLEKS                       R23 R23 K33 ["getFFlagAnimGraphUI_ToolbarAvoidParameterPane"]
      160 CALL                             R22 1 1
      161 DUPTABLE                         R23 K35 [{"contextMenuComponent"}]
      162 SETTABLEKS                       R9 R23 K34 ["contextMenuComponent"]
      164 GETIMPORT                        R24 K38 [Rect.new]
      166 LOADN                            R25 0
      167 LOADN                            R26 -60
      168 LOADN                            R27 0
      169 LOADN                            R28 -60
      170 CALL                             R24 4 1
      171 DUPCLOSURE                       R25 K39 [PROTO_0]
      172 CAPTURE                          VAL R4
      173 CAPTURE                          VAL R3
      174 DUPCLOSURE                       R26 K40 [PROTO_4]
      175 CAPTURE                          VAL R4
      176 DUPCLOSURE                       R27 K41 [PROTO_5]
      177 CAPTURE                          VAL R4
      178 CAPTURE                          VAL R3
      179 CAPTURE                          VAL R7
      180 CAPTURE                          VAL R26
      181 DUPCLOSURE                       R28 K42 [PROTO_15]
      182 CAPTURE                          VAL R2
      183 CAPTURE                          VAL R4
      184 CAPTURE                          VAL R15
      185 CAPTURE                          VAL R11
      186 CAPTURE                          VAL R3
      187 CAPTURE                          VAL R16
      188 CAPTURE                          VAL R7
      189 CAPTURE                          VAL R10
      190 CAPTURE                          VAL R5
      191 CAPTURE                          VAL R20
      192 CAPTURE                          VAL R1
      193 CAPTURE                          VAL R21
      194 CAPTURE                          VAL R22
      195 CAPTURE                          VAL R27
      196 CAPTURE                          VAL R13
      197 CAPTURE                          VAL R8
      198 CAPTURE                          VAL R23
      199 CAPTURE                          VAL R17
      200 CAPTURE                          VAL R14
      201 CAPTURE                          VAL R18
      202 CAPTURE                          VAL R24
      203 CAPTURE                          VAL R12
      204 CAPTURE                          VAL R25
      205 RETURN                           R28 1
