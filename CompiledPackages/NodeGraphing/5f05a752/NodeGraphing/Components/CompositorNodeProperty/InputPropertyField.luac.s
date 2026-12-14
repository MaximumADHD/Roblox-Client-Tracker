PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["createElement"]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K1 ["View"]
        8 DUPTABLE                         R4 K7 [{["tag"], ["Size"], ["LayoutOrder"] = 2, ["testId"]}]
        9 NEWTABLE                         R5 2 0
       11 LOADB                            R6 1
       12 SETTABLEKS                       R6 R5 K8 ["row flex-between align-y-center items-stretch gap-xsmall auto-y"]
       14 SETTABLEKS                       R1 R5 K9 ["fill"]
       16 SETTABLEKS                       R5 R4 K2 ["tag"]
       18 JUMPIFNOT                        R1 ; [+2]
       19 LOADNIL                          R5
       20 JUMP                             ; [+7]
       21 GETIMPORT                        R5 K12 [UDim2.fromOffset]
       23 GETUPVAL                         R6 3
       24 GETTABLEKS                       R6 R6 K13 ["PROPERTY_WIDTH"]
       26 LOADN                            R7 0
       27 CALL                             R5 2 1
       28 SETTABLEKS                       R5 R4 K3 ["Size"]
       30 JUMPIFNOT                        R1 ; [+2]
       31 LOADK                            R5 K14 ["property-field-cell"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R5
       34 SETTABLEKS                       R5 R4 K6 ["testId"]
       36 DUPTABLE                         R5 K17 [{"Input", "RevertOverrideButton"}]
       37 GETTABLEKS                       R6 R0 K18 ["children"]
       39 SETTABLEKS                       R6 R5 K15 ["Input"]
       41 GETTABLEKS                       R7 R0 K19 ["IsParameterOverridden"]
       43 JUMPIFNOT                        R7 ; [+22]
       44 GETUPVAL                         R6 1
       45 GETTABLEKS                       R6 R6 K0 ["createElement"]
       47 GETUPVAL                         R7 2
       48 GETTABLEKS                       R7 R7 K20 ["IconButton"]
       50 DUPTABLE                         R8 K27 [{["LayoutOrder"] = 3, ["size"], ["icon"] = "icons/actions/edit/undo", ["onActivated"], ["testId"] = "PropertyOverrideRevertButton"}]
       51 GETUPVAL                         R9 2
       52 GETTABLEKS                       R9 R9 K28 ["Enums"]
       54 GETTABLEKS                       R9 R9 K29 ["InputSize"]
       56 GETTABLEKS                       R9 R9 K30 ["XSmall"]
       58 SETTABLEKS                       R9 R8 K22 ["size"]
       60 GETTABLEKS                       R9 R0 K31 ["OnParameterOverrideRevert"]
       62 SETTABLEKS                       R9 R8 K25 ["onActivated"]
       64 CALL                             R6 2 1
       65 JUMP                             ; [+1]
       66 LOADNIL                          R6
       67 SETTABLEKS                       R6 R5 K16 ["RevertOverrideButton"]
       69 CALL                             R2 3 -1
       70 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useProvided"]
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["createElement"]
        9 GETUPVAL                         R4 3
       10 GETTABLEKS                       R4 R4 K2 ["View"]
       12 DUPTABLE                         R5 K8 [{["tag"], ["Size"], ["LayoutOrder"] = 2, ["testId"]}]
       13 NEWTABLE                         R6 4 0
       15 NOT                              R7 R2
       16 SETTABLEKS                       R7 R6 K9 ["row flex-between align-y-center items-stretch gap-xsmall auto-y"]
       18 SETTABLEKS                       R2 R6 K10 ["row flex-between align-y-center items-stretch gap-small auto-y"]
       20 SETTABLEKS                       R1 R6 K11 ["fill"]
       22 SETTABLEKS                       R6 R5 K3 ["tag"]
       24 JUMPIFNOT                        R1 ; [+2]
       25 LOADNIL                          R6
       26 JUMP                             ; [+7]
       27 GETIMPORT                        R6 K14 [UDim2.fromOffset]
       29 GETUPVAL                         R7 4
       30 GETTABLEKS                       R7 R7 K15 ["PROPERTY_WIDTH"]
       32 LOADN                            R8 0
       33 CALL                             R6 2 1
       34 SETTABLEKS                       R6 R5 K4 ["Size"]
       36 JUMPIFNOT                        R1 ; [+2]
       37 LOADK                            R6 K16 ["property-field-cell"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R6
       40 SETTABLEKS                       R6 R5 K7 ["testId"]
       42 DUPTABLE                         R6 K19 [{"Input", "RevertOverrideButton"}]
       43 GETTABLEKS                       R7 R0 K20 ["children"]
       45 SETTABLEKS                       R7 R6 K17 ["Input"]
       47 JUMPIFNOT                        R2 ; [+47]
       48 GETUPVAL                         R7 2
       49 GETTABLEKS                       R7 R7 K1 ["createElement"]
       51 GETUPVAL                         R8 3
       52 GETTABLEKS                       R8 R8 K2 ["View"]
       54 DUPTABLE                         R9 K23 [{["tag"] = "size-400-600", ["LayoutOrder"] = 3}]
       55 DUPTABLE                         R10 K25 [{"Button"}]
       56 GETTABLEKS                       R12 R0 K26 ["IsParameterOverridden"]
       58 JUMPIFNOT                        R12 ; [+31]
       59 GETUPVAL                         R11 2
       60 GETTABLEKS                       R11 R11 K1 ["createElement"]
       62 GETUPVAL                         R12 3
       63 GETTABLEKS                       R12 R12 K27 ["IconButton"]
       65 DUPTABLE                         R13 K34 [{["size"], ["fillBehavior"], ["icon"] = "icons/actions/edit/undo", ["onActivated"], ["testId"] = "PropertyOverrideRevertButton"}]
       66 GETUPVAL                         R14 3
       67 GETTABLEKS                       R14 R14 K35 ["Enums"]
       69 GETTABLEKS                       R14 R14 K36 ["InputSize"]
       71 GETTABLEKS                       R14 R14 K37 ["XSmall"]
       73 SETTABLEKS                       R14 R13 K28 ["size"]
       75 GETUPVAL                         R14 3
       76 GETTABLEKS                       R14 R14 K35 ["Enums"]
       78 GETTABLEKS                       R14 R14 K38 ["FillBehavior"]
       80 GETTABLEKS                       R14 R14 K39 ["Fill"]
       82 SETTABLEKS                       R14 R13 K29 ["fillBehavior"]
       84 GETTABLEKS                       R14 R0 K40 ["OnParameterOverrideRevert"]
       86 SETTABLEKS                       R14 R13 K32 ["onActivated"]
       88 CALL                             R11 2 1
       89 JUMP                             ; [+1]
       90 LOADNIL                          R11
       91 SETTABLEKS                       R11 R10 K24 ["Button"]
       93 CALL                             R7 3 1
       94 JUMP                             ; [+26]
       95 GETTABLEKS                       R8 R0 K26 ["IsParameterOverridden"]
       97 JUMPIFNOT                        R8 ; [+22]
       98 GETUPVAL                         R7 2
       99 GETTABLEKS                       R7 R7 K1 ["createElement"]
      101 GETUPVAL                         R8 3
      102 GETTABLEKS                       R8 R8 K27 ["IconButton"]
      104 DUPTABLE                         R9 K41 [{["LayoutOrder"] = 3, ["size"], ["icon"] = "icons/actions/edit/undo", ["onActivated"], ["testId"] = "PropertyOverrideRevertButton"}]
      105 GETUPVAL                         R10 3
      106 GETTABLEKS                       R10 R10 K35 ["Enums"]
      108 GETTABLEKS                       R10 R10 K36 ["InputSize"]
      110 GETTABLEKS                       R10 R10 K37 ["XSmall"]
      112 SETTABLEKS                       R10 R9 K28 ["size"]
      114 GETTABLEKS                       R10 R0 K40 ["OnParameterOverrideRevert"]
      116 SETTABLEKS                       R10 R9 K32 ["onActivated"]
      118 CALL                             R7 2 1
      119 JUMP                             ; [+1]
      120 LOADNIL                          R7
      121 SETTABLEKS                       R7 R6 K18 ["RevertOverrideButton"]
      123 CALL                             R3 3 -1
      124 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["CompositorNodeProperty"]
       20 GETTABLEKS                       R3 R3 K10 ["PropertyConstants"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Components"]
       27 GETTABLEKS                       R4 R4 K9 ["CompositorNodeProperty"]
       29 GETTABLEKS                       R4 R4 K11 ["PropertyRowContext"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Parent"]
       36 GETTABLEKS                       R5 R5 K12 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K13 ["Flags"]
       43 GETTABLEKS                       R6 R6 K14 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K13 ["Flags"]
       50 GETTABLEKS                       R7 R7 K15 ["getFFlagAnimGraphUINodeFieldLayout"]
       52 CALL                             R6 1 1
       53 DUPCLOSURE                       R7 K16 [PROTO_0]
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R1
       57 CAPTURE                          VAL R2
       58 DUPCLOSURE                       R8 K17 [PROTO_1]
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R3
       61 CAPTURE                          VAL R4
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R2
       64 MOVE                             R10 R5
       65 CALL                             R10 0 1
       66 JUMPIFNOT                        R10 ; [+2]
       67 MOVE                             R9 R8
       68 RETURN                           R9 1
       69 MOVE                             R9 R7
       70 RETURN                           R9 1
