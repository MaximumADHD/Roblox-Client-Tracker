PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 JUMPIF                           R0 ; [+3]
        6 GETUPVAL                         R0 2
        7 JUMPIFNOTEQKNIL                  R0 ; [+54]
        9 GETUPVAL                         R0 3
       10 CALL                             R0 0 1
       11 JUMPIFNOT                        R0 ; [+2]
       12 GETUPVAL                         R0 4
       13 JUMPIF                           R0 ; [+2]
       14 LOADNIL                          R0
       15 RETURN                           R0 1
       16 GETUPVAL                         R0 5
       17 NAMECALL                         R0 R0 K0 ["getMouse"]
       19 CALL                             R0 1 1
       20 GETUPVAL                         R1 6
       21 GETTABLEKS                       R1 R1 K1 ["new"]
       23 LOADNIL                          R2
       24 CALL                             R1 1 1
       25 GETUPVAL                         R2 7
       26 GETTABLEKS                       R2 R2 K1 ["new"]
       28 GETUPVAL                         R3 5
       29 GETIMPORT                        R4 K3 [game]
       31 GETIMPORT                        R5 K5 [settings]
       33 CALL                             R5 0 1
       34 MOVE                             R6 R1
       35 CALL                             R2 4 1
       36 GETUPVAL                         R3 5
       37 SETTABLEKS                       R3 R2 K6 ["_plugin"]
       39 GETUPVAL                         R3 8
       40 SETTABLEKS                       R3 R2 K7 ["rigModel"]
       42 NEWCLOSURE                       R3 P0
       43 CAPTURE                          UPVAL U9
       44 SETTABLEKS                       R3 R2 K8 ["onClickAway"]
       46 DUPTABLE                         R3 K13 [{"Mouse", "DraggerContext", "DraggerSchema", "DraggerSettings"}]
       47 SETTABLEKS                       R0 R3 K9 ["Mouse"]
       49 SETTABLEKS                       R2 R3 K10 ["DraggerContext"]
       51 GETUPVAL                         R4 10
       52 SETTABLEKS                       R4 R3 K11 ["DraggerSchema"]
       54 DUPTABLE                         R4 K22 [{["AnalyticsName"] = "HRDDragger", ["AllowDragSelect"] = False, ["AllowFreeformDrag"] = False, ["ShowLocalSpaceIndicator"] = False, ["ShowPivotIndicator"] = False, ["HandlesList"]}]
       55 NEWTABLE                         R5 0 0
       57 SETTABLEKS                       R5 R4 K21 ["HandlesList"]
       59 SETTABLEKS                       R4 R3 K12 ["DraggerSettings"]
       61 RETURN                           R3 1
       62 GETUPVAL                         R0 5
       63 NAMECALL                         R0 R0 K0 ["getMouse"]
       65 CALL                             R0 1 1
       66 LOADNIL                          R1
       67 LOADNIL                          R2
       68 GETUPVAL                         R3 6
       69 GETTABLEKS                       R3 R3 K1 ["new"]
       71 GETUPVAL                         R4 2
       72 CALL                             R3 1 1
       73 GETUPVAL                         R4 7
       74 GETTABLEKS                       R4 R4 K1 ["new"]
       76 GETUPVAL                         R5 5
       77 GETIMPORT                        R6 K3 [game]
       79 GETIMPORT                        R7 K5 [settings]
       81 CALL                             R7 0 1
       82 MOVE                             R8 R3
       83 CALL                             R4 4 1
       84 MOVE                             R1 R4
       85 MOVE                             R4 R1
       86 NEWCLOSURE                       R5 P1
       87 CAPTURE                          UPVAL U11
       88 SETTABLEKS                       R5 R4 K23 ["updateTransform"]
       90 GETUPVAL                         R5 5
       91 SETTABLEKS                       R5 R4 K6 ["_plugin"]
       93 GETUPVAL                         R5 8
       94 SETTABLEKS                       R5 R4 K7 ["rigModel"]
       96 NEWCLOSURE                       R5 P2
       97 CAPTURE                          UPVAL U9
       98 SETTABLEKS                       R5 R4 K8 ["onClickAway"]
      100 GETUPVAL                         R5 12
      101 JUMPIFNOT                        R5 ; [+40]
      102 DUPCLOSURE                       R5 K24 [PROTO_3]
      103 SETTABLEKS                       R5 R4 K25 ["shouldGridSnap"]
      105 DUPCLOSURE                       R5 K26 [PROTO_4]
      106 SETTABLEKS                       R5 R4 K27 ["snapToGridSize"]
      108 GETUPVAL                         R5 10
      109 GETTABLEKS                       R5 R5 K28 ["JointSizeHandlesImplementation"]
      111 GETTABLEKS                       R5 R5 K1 ["new"]
      113 MOVE                             R6 R1
      114 GETUPVAL                         R7 0
      115 GETUPVAL                         R8 13
      116 CALL                             R5 3 1
      117 DUPTABLE                         R6 K13 [{"Mouse", "DraggerContext", "DraggerSchema", "DraggerSettings"}]
      118 SETTABLEKS                       R0 R6 K9 ["Mouse"]
      120 SETTABLEKS                       R1 R6 K10 ["DraggerContext"]
      122 GETUPVAL                         R7 10
      123 SETTABLEKS                       R7 R6 K11 ["DraggerSchema"]
      125 DUPTABLE                         R7 K22 [{["AnalyticsName"] = "HRDDragger", ["AllowDragSelect"] = False, ["AllowFreeformDrag"] = False, ["ShowLocalSpaceIndicator"] = False, ["ShowPivotIndicator"] = False, ["HandlesList"]}]
      126 NEWTABLE                         R8 0 1
      128 GETUPVAL                         R9 14
      129 GETTABLEKS                       R9 R9 K1 ["new"]
      131 MOVE                             R10 R1
      132 DUPTABLE                         R11 K30 [{["Summonable"] = False}]
      133 MOVE                             R12 R5
      134 CALL                             R9 3 1
      135 SETLIST                          R8 R9 1 [1]
      137 SETTABLEKS                       R8 R7 K21 ["HandlesList"]
      139 SETTABLEKS                       R7 R6 K12 ["DraggerSettings"]
      141 RETURN                           R6 1
      142 GETUPVAL                         R5 10
      143 GETTABLEKS                       R5 R5 K31 ["JointTranslateHandlesImplementation"]
      145 GETTABLEKS                       R5 R5 K1 ["new"]
      147 MOVE                             R6 R1
      148 GETUPVAL                         R7 15
      149 GETUPVAL                         R8 0
      150 GETUPVAL                         R9 13
      151 CALL                             R5 4 1
      152 GETUPVAL                         R6 10
      153 GETTABLEKS                       R6 R6 K32 ["JointRotateHandlesImplementation"]
      155 GETTABLEKS                       R6 R6 K1 ["new"]
      157 MOVE                             R7 R1
      158 GETUPVAL                         R8 15
      159 GETUPVAL                         R9 0
      160 GETUPVAL                         R10 13
      161 CALL                             R6 4 1
      162 NEWTABLE                         R7 0 2
      164 GETUPVAL                         R8 16
      165 GETTABLEKS                       R8 R8 K1 ["new"]
      167 MOVE                             R9 R1
      168 DUPTABLE                         R10 K34 [{["Summonable"] = True}]
      169 MOVE                             R11 R5
      170 CALL                             R8 3 1
      171 GETUPVAL                         R9 17
      172 GETTABLEKS                       R9 R9 K1 ["new"]
      174 MOVE                             R10 R1
      175 DUPTABLE                         R11 K34 [{["Summonable"] = True}]
      176 MOVE                             R12 R6
      177 CALL                             R9 3 1
      178 SETLIST                          R7 R8 2 [1]
      180 MOVE                             R2 R7
      181 DUPTABLE                         R7 K13 [{"Mouse", "DraggerContext", "DraggerSchema", "DraggerSettings"}]
      182 SETTABLEKS                       R0 R7 K9 ["Mouse"]
      184 SETTABLEKS                       R1 R7 K10 ["DraggerContext"]
      186 GETUPVAL                         R8 10
      187 SETTABLEKS                       R8 R7 K11 ["DraggerSchema"]
      189 DUPTABLE                         R8 K35 [{["AnalyticsName"] = "HRDDragger", ["AllowDragSelect"] = False, ["AllowFreeformDrag"] = False, ["ShowLocalSpaceIndicator"] = True, ["ShowPivotIndicator"] = True, ["HandlesList"]}]
      190 SETTABLEKS                       R2 R8 K21 ["HandlesList"]
      192 SETTABLEKS                       R8 R7 K12 ["DraggerSettings"]
      194 RETURN                           R7 1

PROTO_6:
        0 GETUPVAL                         R8 0
        1 NAMECALL                         R8 R8 K0 ["use"]
        3 CALL                             R8 1 1
        4 NAMECALL                         R8 R8 K1 ["get"]
        6 CALL                             R8 1 1
        7 GETUPVAL                         R9 1
        8 GETTABLEKS                       R9 R9 K2 ["useRef"]
       10 LOADNIL                          R10
       11 CALL                             R9 1 1
       12 GETUPVAL                         R10 1
       13 GETTABLEKS                       R10 R10 K2 ["useRef"]
       15 MOVE                             R11 R4
       16 CALL                             R10 1 1
       17 SETTABLEKS                       R4 R10 K3 ["current"]
       19 JUMPIFNOTEQKNIL                  R4 ; [+2]
       21 LOADB                            R11 0 +1
       22 LOADB                            R11 1
       23 GETUPVAL                         R12 1
       24 GETTABLEKS                       R12 R12 K4 ["useMemo"]
       26 NEWCLOSURE                       R13 P0
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R6
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          VAL R11
       32 CAPTURE                          VAL R8
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          UPVAL U4
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R10
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          VAL R9
       39 CAPTURE                          VAL R7
       40 CAPTURE                          VAL R2
       41 CAPTURE                          UPVAL U6
       42 CAPTURE                          VAL R3
       43 CAPTURE                          UPVAL U7
       44 CAPTURE                          UPVAL U8
       45 NEWTABLE                         R14 0 9
       47 MOVE                             R15 R8
       48 MOVE                             R16 R0
       49 MOVE                             R17 R1
       50 MOVE                             R18 R2
       51 MOVE                             R19 R3
       52 MOVE                             R20 R5
       53 MOVE                             R21 R6
       54 MOVE                             R22 R7
       55 MOVE                             R23 R11
       56 SETLIST                          R14 R15 9 [1]
       58 CALL                             R12 2 -1
       59 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Flags"]
       20 GETTABLEKS                       R3 R3 K10 ["getFFlagAdaptiveAnimationHandRigQoL"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["DraggerFramework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["Implementation"]
       32 GETTABLEKS                       R4 R4 K13 ["DraggerContext_PluginImpl"]
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K8 ["Src"]
       38 GETTABLEKS                       R6 R6 K14 ["Schemas"]
       40 GETTABLEKS                       R6 R6 K15 ["ToolSchema"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K5 [require]
       45 GETTABLEKS                       R7 R0 K8 ["Src"]
       47 GETTABLEKS                       R7 R7 K14 ["Schemas"]
       49 GETTABLEKS                       R7 R7 K15 ["ToolSchema"]
       51 GETTABLEKS                       R7 R7 K16 ["Selection"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K5 [require]
       56 GETTABLEKS                       R8 R0 K6 ["Packages"]
       58 GETTABLEKS                       R8 R8 K17 ["Framework"]
       60 CALL                             R7 1 1
       61 GETTABLEKS                       R7 R7 K18 ["ContextServices"]
       63 GETTABLEKS                       R8 R7 K19 ["Plugin"]
       65 GETTABLEKS                       R9 R3 K20 ["Handles"]
       67 GETTABLEKS                       R9 R9 K21 ["MoveHandles"]
       69 GETTABLEKS                       R10 R3 K20 ["Handles"]
       71 GETTABLEKS                       R10 R10 K22 ["RotateHandles"]
       73 GETTABLEKS                       R11 R3 K20 ["Handles"]
       75 GETTABLEKS                       R11 R11 K23 ["ExtrudeHandles"]
       77 GETIMPORT                        R12 K5 [require]
       79 GETTABLEKS                       R13 R0 K8 ["Src"]
       81 GETTABLEKS                       R13 R13 K24 ["Types"]
       83 CALL                             R12 1 1
       84 DUPCLOSURE                       R13 K25 [PROTO_6]
       85 CAPTURE                          VAL R8
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R2
       88 CAPTURE                          VAL R6
       89 CAPTURE                          VAL R4
       90 CAPTURE                          VAL R5
       91 CAPTURE                          VAL R11
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R10
       94 RETURN                           R13 1
