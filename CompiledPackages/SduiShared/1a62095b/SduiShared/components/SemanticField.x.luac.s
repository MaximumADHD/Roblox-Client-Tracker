PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 JUMPIF                           R2 ; [+2]
        4 NEWTABLE                         R2 0 0
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETTABLEKS                       R7 R6 K0 ["id"]
       11 JUMPIF                           R7 ; [+2]
       12 GETTABLEKS                       R7 R6 K1 ["value"]
       14 JUMPIFEQKNIL                     R7 ; [+17]
       16 DUPTABLE                         R10 K3 [{"id", "text"}]
       17 SETTABLEKS                       R7 R10 K0 ["id"]
       19 GETTABLEKS                       R11 R6 K2 ["text"]
       21 JUMPIF                           R11 ; [+2]
       22 GETTABLEKS                       R11 R6 K4 ["label"]
       24 SETTABLEKS                       R11 R10 K2 ["text"]
       26 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       28 MOVE                             R9 R1
       29 GETIMPORT                        R8 K7 [table.insert]
       31 CALL                             R8 2 0
       32 FORGLOOP                         R2 2 ; [-24]
       34 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["id"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["provider"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R4 R0 K2 ["id"]
       10 GETTABLEKS                       R5 R0 K3 ["value"]
       12 JUMPIFEQ                         R4 R5 ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 CALL                             R2 1 1
       17 GETUPVAL                         R3 3
       18 GETUPVAL                         R4 4
       19 GETTABLEKS                       R4 R4 K4 ["Default"]
       21 CALL                             R3 1 2
       22 GETUPVAL                         R5 2
       23 GETUPVAL                         R7 4
       24 GETTABLEKS                       R7 R7 K5 ["Hover"]
       26 JUMPIFEQ                         R3 R7 ; [+2]
       28 LOADB                            R6 0 +1
       29 LOADB                            R6 1
       30 CALL                             R5 1 1
       31 GETUPVAL                         R6 2
       32 LOADB                            R7 1
       33 GETUPVAL                         R8 4
       34 GETTABLEKS                       R8 R8 K6 ["Pressed"]
       36 JUMPIFEQ                         R3 R8 ; [+8]
       38 GETUPVAL                         R8 4
       39 GETTABLEKS                       R8 R8 K7 ["SelectedPressed"]
       41 JUMPIFEQ                         R3 R8 ; [+2]
       43 LOADB                            R7 0 +1
       44 LOADB                            R7 1
       45 CALL                             R6 1 1
       46 GETUPVAL                         R7 2
       47 JUMPIFNOT                        R2 ; [+29]
       48 JUMPIFNOT                        R6 ; [+9]
       49 MOVE                             R8 R1
       50 CALL                             R8 0 1
       51 GETTABLEKS                       R8 R8 K8 ["Color"]
       53 GETTABLEKS                       R8 R8 K9 ["Shift"]
       55 GETTABLEKS                       R8 R8 K10 ["Shift_400"]
       57 JUMP                             ; [+40]
       58 JUMPIFNOT                        R5 ; [+9]
       59 MOVE                             R8 R1
       60 CALL                             R8 0 1
       61 GETTABLEKS                       R8 R8 K8 ["Color"]
       63 GETTABLEKS                       R8 R8 K9 ["Shift"]
       65 GETTABLEKS                       R8 R8 K10 ["Shift_400"]
       67 JUMP                             ; [+30]
       68 MOVE                             R8 R1
       69 CALL                             R8 0 1
       70 GETTABLEKS                       R8 R8 K8 ["Color"]
       72 GETTABLEKS                       R8 R8 K9 ["Shift"]
       74 GETTABLEKS                       R8 R8 K11 ["Shift_300"]
       76 JUMP                             ; [+21]
       77 JUMPIFNOT                        R6 ; [+9]
       78 MOVE                             R8 R1
       79 CALL                             R8 0 1
       80 GETTABLEKS                       R8 R8 K8 ["Color"]
       82 GETTABLEKS                       R8 R8 K9 ["Shift"]
       84 GETTABLEKS                       R8 R8 K10 ["Shift_400"]
       86 JUMP                             ; [+11]
       87 JUMPIFNOT                        R5 ; [+9]
       88 MOVE                             R8 R1
       89 CALL                             R8 0 1
       90 GETTABLEKS                       R8 R8 K8 ["Color"]
       92 GETTABLEKS                       R8 R8 K9 ["Shift"]
       94 GETTABLEKS                       R8 R8 K11 ["Shift_300"]
       96 JUMP                             ; [+1]
       97 DUPTABLE                         R8 K14 [{["Transparency"] = 1}]
       98 CALL                             R7 1 1
       99 GETUPVAL                         R8 2
      100 GETUPVAL                         R9 5
      101 NEWTABLE                         R10 8 1
      103 GETTABLEKS                       R13 R0 K2 ["id"]
      105 FASTCALL1                        TOSTRING R13 ; [+2]
      106 GETIMPORT                        R12 K16 [tostring]
      108 CALL                             R12 1 1
      109 SETTABLEKS                       R12 R10 K17 ["Name"]
      111 GETTABLEKS                       R12 R0 K18 ["layoutOrder"]
      113 SETTABLEKS                       R12 R10 K19 ["LayoutOrder"]
      115 LOADK                            R12 K20 ["row align-x-center align-y-center size-0-full auto-x padding-x-medium radius-small"]
      116 SETTABLEKS                       R12 R10 K21 ["tag"]
      118 SETTABLEKS                       R7 R10 K22 ["backgroundStyle"]
      120 DUPTABLE                         R12 K24 [{"affordance"}]
      121 GETUPVAL                         R13 6
      122 GETTABLEKS                       R13 R13 K25 ["None"]
      124 SETTABLEKS                       R13 R12 K23 ["affordance"]
      126 SETTABLEKS                       R12 R10 K26 ["stateLayer"]
      128 GETTABLEKS                       R12 R0 K27 ["isDisabled"]
      130 SETTABLEKS                       R12 R10 K27 ["isDisabled"]
      132 SETTABLEKS                       R4 R10 K28 ["onStateChanged"]
      134 NEWCLOSURE                       R12 P0
      135 CAPTURE                          VAL R0
      136 CAPTURE                          UPVAL U7
      137 SETTABLEKS                       R12 R10 K29 ["onActivated"]
      139 GETUPVAL                         R11 8
      140 DUPTABLE                         R12 K32 [{["Text"], ["tag"] = "auto-x text-label-medium content-emphasis"}]
      141 GETTABLEKS                       R13 R0 K33 ["text"]
      143 SETTABLEKS                       R13 R12 K30 ["Text"]
      145 CALL                             R11 1 -1
      146 SETLIST                          R10 R11 -1 [1]
      148 CALL                             R9 1 -1
      149 CALL                             R8 -1 -1
      150 RETURN                           R8 -1

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+6]
        1 LOADK                            R3 K0 ["TextBox"]
        2 LOADB                            R4 1
        3 NAMECALL                         R1 R0 K1 ["FindFirstChildWhichIsA"]
        5 CALL                             R1 3 1
        6 JUMP                             ; [+1]
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["maximum"]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+5]
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K1 ["max"]
       10 CALL                             R1 1 1
       11 FASTCALL1                        TYPE R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K3 [type]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K4 ["number"] ; [+30]
       18 LOADN                            R2 0
       19 JUMPIFNOTLE                      R2 R1 ; [+27]
       21 GETIMPORT                        R2 K7 [utf8.offset]
       23 MOVE                             R3 R0
       24 ADDK                             R4 R1 K8 [1]
       25 CALL                             R2 2 1
       26 JUMPIFEQKNIL                     R2 ; [+20]
       28 LOADN                            R5 1
       29 SUBK                             R6 R2 K8 [1]
       30 FASTCALL3                        STRING_SUB R0 R5 R6
       32 MOVE                             R4 R0
       33 GETIMPORT                        R3 K11 [string.sub]
       35 CALL                             R3 3 1
       36 MOVE                             R0 R3
       37 GETUPVAL                         R3 2
       38 JUMPIFNOT                        R3 ; [+8]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K12 ["Text"]
       42 JUMPIFEQ                         R3 R0 ; [+4]
       44 GETUPVAL                         R3 2
       45 SETTABLEKS                       R0 R3 K12 ["Text"]
       47 GETUPVAL                         R2 1
       48 GETTABLEKS                       R2 R2 K13 ["onValueChanged"]
       50 JUMPIFEQKNIL                     R2 ; [+6]
       52 GETUPVAL                         R2 1
       53 GETTABLEKS                       R2 R2 K13 ["onValueChanged"]
       55 MOVE                             R3 R0
       56 CALL                             R2 1 0
       57 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["isDisabled"]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+10]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["onValueChanged"]
        9 JUMPIFEQKNIL                     R1 ; [+6]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K1 ["onValueChanged"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K9 [{[1], ["label"], ["isChecked"], ["isDisabled"], ["placement"] = "Start", ["size"] = "Small", ["onActivated"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K10 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["label"]
       11 ORK                              R3 R4 K11 [""]
       12 SETTABLEKS                       R3 R2 K1 ["label"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K12 ["value"]
       17 JUMPIFEQKB                       R4 TRUE ; [+2]
       19 LOADB                            R3 0 +1
       20 LOADB                            R3 1
       21 SETTABLEKS                       R3 R2 K2 ["isChecked"]
       23 GETUPVAL                         R3 2
       24 GETTABLEKS                       R3 R3 K3 ["isDisabled"]
       26 SETTABLEKS                       R3 R2 K3 ["isDisabled"]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K13 ["onValueChanged"]
       31 SETTABLEKS                       R3 R2 K8 ["onActivated"]
       33 CALL                             R1 1 -1
       34 CALL                             R0 -1 -1
       35 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K6 [{"id", "text", "value", "layoutOrder", "isDisabled", "onActivated"}]
        2 GETTABLEKS                       R4 R1 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R1 K1 ["text"]
        8 SETTABLEKS                       R4 R3 K1 ["text"]
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K2 ["value"]
       13 SETTABLEKS                       R4 R3 K2 ["value"]
       15 SETTABLEKS                       R0 R3 K3 ["layoutOrder"]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K4 ["isDisabled"]
       20 SETTABLEKS                       R4 R3 K4 ["isDisabled"]
       22 GETUPVAL                         R4 2
       23 SETTABLEKS                       R4 R3 K5 ["onActivated"]
       25 CALL                             R2 1 -1
       26 RETURN                           R2 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 1
        4 GETUPVAL                         R4 2
        5 GETTABLEKS                       R4 R4 K0 ["id"]
        7 SETTABLEKS                       R4 R2 K1 ["Name"]
        9 LOADK                            R4 K2 ["row align-y-center gap-xxsmall auto-x size-0-1000 padding-xsmall bg-surface-300 radius-medium"]
       10 SETTABLEKS                       R4 R2 K3 ["tag"]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K4 ["For"]
       15 DUPTABLE                         R4 K8 [{["items"], ["keyBy"] = "id", ["Each"]}]
       16 GETUPVAL                         R5 3
       17 SETTABLEKS                       R5 R4 K5 ["items"]
       19 NEWCLOSURE                       R5 P0
       20 CAPTURE                          UPVAL U4
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          UPVAL U5
       23 SETTABLEKS                       R5 R4 K7 ["Each"]
       25 CALL                             R3 1 -1
       26 SETLIST                          R2 R3 -1 [1]
       28 CALL                             R1 1 -1
       29 CALL                             R0 -1 -1
       30 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K16 [{[1], ["kind"], ["id"], ["name"], ["size"], ["label"], ["nameTag"], ["avatarSize"], ["actionWidth"], ["actionAutoWidth"] = True, ["subtitle"], ["actionText"], ["actionDisabled"], ["actionDisabledReason"], ["onAction"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K2 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["kind"]
       11 SETTABLEKS                       R3 R2 K1 ["kind"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K17 ["entityId"]
       16 SETTABLEKS                       R3 R2 K2 ["id"]
       18 GETUPVAL                         R3 2
       19 GETTABLEKS                       R3 R3 K3 ["name"]
       21 SETTABLEKS                       R3 R2 K3 ["name"]
       23 GETUPVAL                         R3 2
       24 GETTABLEKS                       R3 R3 K4 ["size"]
       26 SETTABLEKS                       R3 R2 K4 ["size"]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K5 ["label"]
       31 SETTABLEKS                       R3 R2 K5 ["label"]
       33 GETUPVAL                         R3 2
       34 GETTABLEKS                       R3 R3 K6 ["nameTag"]
       36 SETTABLEKS                       R3 R2 K6 ["nameTag"]
       38 GETUPVAL                         R3 2
       39 GETTABLEKS                       R3 R3 K7 ["avatarSize"]
       41 SETTABLEKS                       R3 R2 K7 ["avatarSize"]
       43 GETUPVAL                         R3 2
       44 GETTABLEKS                       R3 R3 K8 ["actionWidth"]
       46 SETTABLEKS                       R3 R2 K8 ["actionWidth"]
       48 GETUPVAL                         R3 2
       49 GETTABLEKS                       R3 R3 K11 ["subtitle"]
       51 SETTABLEKS                       R3 R2 K11 ["subtitle"]
       53 GETUPVAL                         R3 2
       54 GETTABLEKS                       R3 R3 K12 ["actionText"]
       56 SETTABLEKS                       R3 R2 K12 ["actionText"]
       58 GETUPVAL                         R3 2
       59 GETTABLEKS                       R3 R3 K13 ["actionDisabled"]
       61 SETTABLEKS                       R3 R2 K13 ["actionDisabled"]
       63 GETUPVAL                         R3 2
       64 GETTABLEKS                       R3 R3 K14 ["actionDisabledReason"]
       66 SETTABLEKS                       R3 R2 K14 ["actionDisabledReason"]
       68 GETUPVAL                         R3 2
       69 GETTABLEKS                       R3 R3 K15 ["onAction"]
       71 SETTABLEKS                       R3 R2 K15 ["onAction"]
       73 CALL                             R1 1 -1
       74 CALL                             R0 -1 -1
       75 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 3
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["id"]
        7 SETTABLEKS                       R6 R2 K1 ["Name"]
        9 GETUPVAL                         R6 3
       10 SETTABLEKS                       R6 R2 K2 ["Size"]
       12 LOADK                            R6 K3 ["col align-x-center align-y-center gap-xsmall padding-xsmall radius-large bg-surface-200 stroke-standard stroke-default"]
       13 SETTABLEKS                       R6 R2 K4 ["tag"]
       15 GETUPVAL                         R3 4
       16 DUPTABLE                         R4 K7 [{["Text"], ["tag"] = "auto-y size-full-0 text-label-medium text-align-x-center content-emphasis"}]
       17 GETUPVAL                         R6 2
       18 GETTABLEKS                       R6 R6 K9 ["emptyTitle"]
       20 ORK                              R5 R6 K8 ["Gameplay video"]
       21 SETTABLEKS                       R5 R4 K5 ["Text"]
       23 CALL                             R3 1 1
       24 GETUPVAL                         R4 4
       25 DUPTABLE                         R5 K11 [{["Text"], ["tag"] = "auto-y size-full-0 text-body-small text-wrap text-align-x-center content-default"}]
       26 GETUPVAL                         R7 2
       27 GETTABLEKS                       R7 R7 K13 ["emptyDescription"]
       29 ORK                              R6 R7 K12 ["Manage the video for your start place."]
       30 SETTABLEKS                       R6 R5 K5 ["Text"]
       32 CALL                             R4 1 1
       33 GETUPVAL                         R5 5
       34 DUPTABLE                         R6 K19 [{["text"], ["size"] = "XSmall", ["isDisabled"], ["onActivated"]}]
       35 GETUPVAL                         R8 2
       36 GETTABLEKS                       R8 R8 K21 ["actionText"]
       38 ORK                              R7 R8 K20 ["Continue"]
       39 SETTABLEKS                       R7 R6 K14 ["text"]
       41 GETUPVAL                         R7 2
       42 GETTABLEKS                       R7 R7 K17 ["isDisabled"]
       44 SETTABLEKS                       R7 R6 K17 ["isDisabled"]
       46 GETUPVAL                         R7 2
       47 GETTABLEKS                       R7 R7 K18 ["onActivated"]
       49 SETTABLEKS                       R7 R6 K18 ["onActivated"]
       51 CALL                             R5 1 -1
       52 SETLIST                          R2 R3 -1 [1]
       54 CALL                             R1 1 -1
       55 CALL                             R0 -1 -1
       56 RETURN                           R0 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{"Text", "tag"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K3 ["label"]
        6 SETTABLEKS                       R3 R2 K0 ["Text"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K5 ["labelTag"]
       11 ORK                              R3 R4 K4 ["auto-xy text-body-medium content-emphasis"]
       12 SETTABLEKS                       R3 R2 K1 ["tag"]
       14 CALL                             R1 1 -1
       15 CALL                             R0 -1 -1
       16 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K3 [{"Image", "Size", "tag"}]
        3 GETUPVAL                         R4 2
        4 ORK                              R3 R4 K4 [""]
        5 SETTABLEKS                       R3 R2 K0 ["Image"]
        7 GETUPVAL                         R3 3
        8 SETTABLEKS                       R3 R2 K1 ["Size"]
       10 GETUPVAL                         R4 4
       11 GETTABLEKS                       R4 R4 K5 ["variant"]
       13 JUMPIFNOTEQKS                    R4 K6 ["illustration"] ; [+3]
       15 LOADK                            R3 K4 [""]
       16 JUMP                             ; [+1]
       17 LOADK                            R3 K7 ["radius-medium"]
       18 SETTABLEKS                       R3 R2 K2 ["tag"]
       20 CALL                             R1 1 -1
       21 CALL                             R0 -1 -1
       22 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 2
        4 LOADK                            R5 K0 ["EmptyContent"]
        5 SETTABLEKS                       R5 R2 K1 ["Name"]
        7 GETUPVAL                         R5 2
        8 SETTABLEKS                       R5 R2 K2 ["Size"]
       10 LOADK                            R5 K3 ["col align-x-center align-y-center gap-xsmall"]
       11 SETTABLEKS                       R5 R2 K4 ["tag"]
       13 GETUPVAL                         R3 3
       14 DUPTABLE                         R4 K9 [{["name"] = "Image", ["size"] = 24}]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 4
       17 DUPTABLE                         R5 K13 [{["Text"] = "Add media", ["tag"] = "auto-xy text-body-medium content-default"}]
       18 CALL                             R4 1 -1
       19 SETLIST                          R2 R3 -1 [1]
       21 CALL                             R1 1 -1
       22 CALL                             R0 -1 -1
       23 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K4 [{[1], ["Size"], ["tag"] = "radius-medium"}]
        3 GETUPVAL                         R4 2
        4 JUMPIFNOTEQKS                    R4 K5 ["moderated"] ; [+3]
        6 LOADK                            R3 K6 ["rbxasset://textures/GameSettings/ModeratedAsset.jpg"]
        7 JUMP                             ; [+2]
        8 GETUPVAL                         R4 3
        9 ORK                              R3 R4 K7 [""]
       10 SETTABLEKS                       R3 R2 K0 ["Image"]
       12 GETUPVAL                         R3 4
       13 SETTABLEKS                       R3 R2 K1 ["Size"]
       15 CALL                             R1 1 -1
       16 CALL                             R0 -1 -1
       17 RETURN                           R0 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["If"]
        3 DUPTABLE                         R1 K4 [{"when", "Then", "Else"}]
        4 GETUPVAL                         R3 1
        5 JUMPIFEQKS                       R3 K5 ["empty"] ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 SETTABLEKS                       R2 R1 K1 ["when"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 SETTABLEKS                       R2 R1 K2 ["Then"]
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          UPVAL U6
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U7
       24 CAPTURE                          UPVAL U3
       25 SETTABLEKS                       R2 R1 K3 ["Else"]
       27 CALL                             R0 1 -1
       28 RETURN                           R0 -1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 8 1
        4 LOADK                            R4 K0 ["Edit"]
        5 SETTABLEKS                       R4 R2 K1 ["Name"]
        7 GETIMPORT                        R4 K4 [UDim2.fromOffset]
        9 LOADN                            R5 32
       10 LOADN                            R6 32
       11 CALL                             R4 2 1
       12 SETTABLEKS                       R4 R2 K5 ["Size"]
       14 LOADK                            R4 K6 ["row align-x-center align-y-center radius-circle bg-surface-100 shadow-raised-100"]
       15 SETTABLEKS                       R4 R2 K7 ["tag"]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K8 ["isDisabled"]
       20 SETTABLEKS                       R4 R2 K8 ["isDisabled"]
       22 GETUPVAL                         R4 2
       23 GETTABLEKS                       R4 R4 K9 ["onActivated"]
       25 SETTABLEKS                       R4 R2 K9 ["onActivated"]
       27 GETIMPORT                        R4 K11 [UDim2.new]
       29 LOADN                            R5 1
       30 LOADN                            R6 -8
       31 LOADN                            R7 0
       32 LOADN                            R8 8
       33 CALL                             R4 4 1
       34 SETTABLEKS                       R4 R2 K12 ["Position"]
       36 GETIMPORT                        R4 K14 [Vector2.new]
       38 LOADN                            R5 1
       39 LOADN                            R6 0
       40 CALL                             R4 2 1
       41 SETTABLEKS                       R4 R2 K15 ["AnchorPoint"]
       43 LOADN                            R4 5
       44 SETTABLEKS                       R4 R2 K16 ["ZIndex"]
       46 GETUPVAL                         R3 3
       47 DUPTABLE                         R4 K21 [{["name"] = "pencil", ["size"] = 16}]
       48 CALL                             R3 1 -1
       49 SETLIST                          R2 R3 -1 [1]
       51 CALL                             R1 1 -1
       52 CALL                             R0 -1 -1
       53 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{"Text", "tag"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K3 ["label"]
        6 SETTABLEKS                       R3 R2 K0 ["Text"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K5 ["labelTag"]
       11 ORK                              R3 R4 K4 ["auto-xy text-body-medium content-emphasis"]
       12 SETTABLEKS                       R3 R2 K1 ["tag"]
       14 CALL                             R1 1 -1
       15 CALL                             R0 -1 -1
       16 RETURN                           R0 -1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 3
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["id"]
        7 SETTABLEKS                       R6 R2 K1 ["Name"]
        9 LOADK                            R6 K2 ["col gap-small auto-xy"]
       10 SETTABLEKS                       R6 R2 K3 ["tag"]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K4 ["If"]
       15 DUPTABLE                         R4 K7 [{"when", "Then"}]
       16 LOADB                            R5 0
       17 GETUPVAL                         R6 2
       18 GETTABLEKS                       R6 R6 K8 ["label"]
       20 JUMPIFEQKNIL                     R6 ; [+14]
       22 LOADB                            R5 0
       23 GETUPVAL                         R6 2
       24 GETTABLEKS                       R6 R6 K9 ["displayOnly"]
       26 JUMPIFEQKB                       R6 TRUE ; [+8]
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R6 R6 K10 ["labelPosition"]
       31 JUMPIFEQKS                       R6 K11 ["top"] ; [+2]
       33 LOADB                            R5 0 +1
       34 LOADB                            R5 1
       35 SETTABLEKS                       R5 R4 K5 ["when"]
       37 NEWCLOSURE                       R5 P0
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          UPVAL U3
       40 CAPTURE                          UPVAL U2
       41 SETTABLEKS                       R5 R4 K6 ["Then"]
       43 CALL                             R3 1 1
       44 GETUPVAL                         R4 1
       45 NEWTABLE                         R5 8 2
       47 LOADK                            R8 K12 ["Tile"]
       48 SETTABLEKS                       R8 R5 K1 ["Name"]
       50 GETUPVAL                         R8 4
       51 SETTABLEKS                       R8 R5 K13 ["Size"]
       53 LOADB                            R8 1
       54 SETTABLEKS                       R8 R5 K14 ["ClipsDescendants"]
       56 LOADK                            R8 K15 ["bg-shift-200 radius-medium"]
       57 SETTABLEKS                       R8 R5 K3 ["tag"]
       59 GETUPVAL                         R8 0
       60 GETUPVAL                         R9 2
       61 GETTABLEKS                       R9 R9 K16 ["isDisabled"]
       63 JUMPIF                           R9 ; [+3]
       64 GETUPVAL                         R9 2
       65 GETTABLEKS                       R9 R9 K9 ["displayOnly"]
       67 CALL                             R8 1 1
       68 SETTABLEKS                       R8 R5 K16 ["isDisabled"]
       70 GETUPVAL                         R8 2
       71 GETTABLEKS                       R8 R8 K17 ["onActivated"]
       73 SETTABLEKS                       R8 R5 K17 ["onActivated"]
       75 GETUPVAL                         R6 0
       76 GETTABLEKS                       R6 R6 K4 ["If"]
       78 DUPTABLE                         R7 K19 [{"when", "Then", "Else"}]
       79 GETUPVAL                         R9 2
       80 GETTABLEKS                       R9 R9 K9 ["displayOnly"]
       82 JUMPIFEQKB                       R9 TRUE ; [+2]
       84 LOADB                            R8 0 +1
       85 LOADB                            R8 1
       86 SETTABLEKS                       R8 R7 K5 ["when"]
       88 NEWCLOSURE                       R8 P1
       89 CAPTURE                          UPVAL U0
       90 CAPTURE                          UPVAL U5
       91 CAPTURE                          UPVAL U6
       92 CAPTURE                          UPVAL U4
       93 CAPTURE                          UPVAL U2
       94 SETTABLEKS                       R8 R7 K6 ["Then"]
       96 NEWCLOSURE                       R8 P2
       97 CAPTURE                          UPVAL U0
       98 CAPTURE                          UPVAL U7
       99 CAPTURE                          UPVAL U1
      100 CAPTURE                          UPVAL U4
      101 CAPTURE                          UPVAL U8
      102 CAPTURE                          UPVAL U3
      103 CAPTURE                          UPVAL U5
      104 CAPTURE                          UPVAL U6
      105 SETTABLEKS                       R8 R7 K18 ["Else"]
      107 CALL                             R6 1 1
      108 GETUPVAL                         R7 0
      109 GETTABLEKS                       R7 R7 K4 ["If"]
      111 DUPTABLE                         R8 K7 [{"when", "Then"}]
      112 GETUPVAL                         R10 2
      113 GETTABLEKS                       R10 R10 K9 ["displayOnly"]
      115 JUMPIFNOTEQKB                    R10 TRUE ; [+2]
      117 LOADB                            R9 0 +1
      118 LOADB                            R9 1
      119 SETTABLEKS                       R9 R8 K5 ["when"]
      121 NEWCLOSURE                       R9 P3
      122 CAPTURE                          UPVAL U0
      123 CAPTURE                          UPVAL U1
      124 CAPTURE                          UPVAL U2
      125 CAPTURE                          UPVAL U8
      126 SETTABLEKS                       R9 R8 K6 ["Then"]
      128 CALL                             R7 1 -1
      129 SETLIST                          R5 R6 -1 [1]
      131 CALL                             R4 1 1
      132 GETUPVAL                         R5 0
      133 GETTABLEKS                       R5 R5 K4 ["If"]
      135 DUPTABLE                         R6 K7 [{"when", "Then"}]
      136 LOADB                            R7 0
      137 GETUPVAL                         R8 2
      138 GETTABLEKS                       R8 R8 K8 ["label"]
      140 JUMPIFEQKNIL                     R8 ; [+14]
      142 LOADB                            R7 0
      143 GETUPVAL                         R8 2
      144 GETTABLEKS                       R8 R8 K9 ["displayOnly"]
      146 JUMPIFEQKB                       R8 TRUE ; [+8]
      148 GETUPVAL                         R8 2
      149 GETTABLEKS                       R8 R8 K10 ["labelPosition"]
      151 JUMPIFNOTEQKS                    R8 K11 ["top"] ; [+2]
      153 LOADB                            R7 0 +1
      154 LOADB                            R7 1
      155 SETTABLEKS                       R7 R6 K5 ["when"]
      157 NEWCLOSURE                       R7 P4
      158 CAPTURE                          UPVAL U0
      159 CAPTURE                          UPVAL U3
      160 CAPTURE                          UPVAL U2
      161 SETTABLEKS                       R7 R6 K6 ["Then"]
      163 CALL                             R5 1 -1
      164 SETLIST                          R2 R3 -1 [1]
      166 CALL                             R1 1 -1
      167 CALL                             R0 -1 -1
      168 RETURN                           R0 -1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K13 [{"Name", "text", "label", "hint", "hasError", "isDisabled", "isRequired", "numLines", "size", "variant", "width", "inputRef", "onChanged"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K14 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K16 ["value"]
       11 ORK                              R3 R4 K15 [""]
       12 SETTABLEKS                       R3 R2 K1 ["text"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K2 ["label"]
       17 ORK                              R3 R4 K15 [""]
       18 SETTABLEKS                       R3 R2 K2 ["label"]
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K3 ["hint"]
       23 JUMPIF                           R3 ; [+3]
       24 GETUPVAL                         R3 2
       25 GETTABLEKS                       R3 R3 K17 ["description"]
       27 SETTABLEKS                       R3 R2 K3 ["hint"]
       29 GETUPVAL                         R3 2
       30 GETTABLEKS                       R3 R3 K4 ["hasError"]
       32 SETTABLEKS                       R3 R2 K4 ["hasError"]
       34 GETUPVAL                         R3 2
       35 GETTABLEKS                       R3 R3 K5 ["isDisabled"]
       37 SETTABLEKS                       R3 R2 K5 ["isDisabled"]
       39 GETUPVAL                         R4 2
       40 GETTABLEKS                       R4 R4 K18 ["labelTag"]
       42 JUMPIFEQKNIL                     R4 ; [+3]
       44 LOADNIL                          R3
       45 JUMP                             ; [+7]
       46 GETUPVAL                         R4 2
       47 GETTABLEKS                       R4 R4 K19 ["required"]
       49 JUMPIFEQKB                       R4 TRUE ; [+2]
       51 LOADB                            R3 0 +1
       52 LOADB                            R3 1
       53 SETTABLEKS                       R3 R2 K6 ["isRequired"]
       55 GETUPVAL                         R4 2
       56 GETTABLEKS                       R4 R4 K7 ["numLines"]
       58 ORK                              R3 R4 K20 [3]
       59 SETTABLEKS                       R3 R2 K7 ["numLines"]
       61 GETUPVAL                         R3 2
       62 GETTABLEKS                       R3 R3 K8 ["size"]
       64 SETTABLEKS                       R3 R2 K8 ["size"]
       66 GETUPVAL                         R3 2
       67 GETTABLEKS                       R3 R3 K21 ["inputVariant"]
       69 SETTABLEKS                       R3 R2 K9 ["variant"]
       71 GETIMPORT                        R3 K24 [UDim.new]
       73 LOADN                            R4 1
       74 LOADN                            R5 0
       75 CALL                             R3 2 1
       76 SETTABLEKS                       R3 R2 K10 ["width"]
       78 GETUPVAL                         R3 3
       79 SETTABLEKS                       R3 R2 K11 ["inputRef"]
       81 GETUPVAL                         R3 4
       82 SETTABLEKS                       R3 R2 K12 ["onChanged"]
       84 CALL                             R1 1 -1
       85 CALL                             R0 -1 -1
       86 RETURN                           R0 -1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K17 [{[1], ["value"], ["label"], ["hint"], ["hasError"], ["hasControls"] = False, ["leadingIcon"], ["minimum"], ["maximum"], ["precision"] = 0, ["isDisabled"], ["size"], ["width"], ["onChanged"], ["onTextChanged"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K18 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["value"]
       11 SETTABLEKS                       R3 R2 K1 ["value"]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K2 ["label"]
       16 ORK                              R3 R4 K19 [""]
       17 SETTABLEKS                       R3 R2 K2 ["label"]
       19 GETUPVAL                         R3 2
       20 GETTABLEKS                       R3 R3 K3 ["hint"]
       22 JUMPIF                           R3 ; [+3]
       23 GETUPVAL                         R3 2
       24 GETTABLEKS                       R3 R3 K20 ["description"]
       26 SETTABLEKS                       R3 R2 K3 ["hint"]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K4 ["hasError"]
       31 SETTABLEKS                       R3 R2 K4 ["hasError"]
       33 GETUPVAL                         R4 3
       34 JUMPIFNOTEQKS                    R4 K21 ["robux"] ; [+3]
       36 LOADK                            R3 K21 ["robux"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R3
       39 SETTABLEKS                       R3 R2 K7 ["leadingIcon"]
       41 GETUPVAL                         R3 2
       42 GETTABLEKS                       R3 R3 K8 ["minimum"]
       44 JUMPIF                           R3 ; [+3]
       45 GETUPVAL                         R3 2
       46 GETTABLEKS                       R3 R3 K22 ["min"]
       48 SETTABLEKS                       R3 R2 K8 ["minimum"]
       50 GETUPVAL                         R3 2
       51 GETTABLEKS                       R3 R3 K9 ["maximum"]
       53 JUMPIF                           R3 ; [+3]
       54 GETUPVAL                         R3 2
       55 GETTABLEKS                       R3 R3 K23 ["max"]
       57 SETTABLEKS                       R3 R2 K9 ["maximum"]
       59 GETUPVAL                         R3 2
       60 GETTABLEKS                       R3 R3 K12 ["isDisabled"]
       62 SETTABLEKS                       R3 R2 K12 ["isDisabled"]
       64 GETUPVAL                         R3 2
       65 GETTABLEKS                       R3 R3 K13 ["size"]
       67 SETTABLEKS                       R3 R2 K13 ["size"]
       69 GETIMPORT                        R3 K26 [UDim.new]
       71 LOADN                            R4 1
       72 LOADN                            R5 0
       73 CALL                             R3 2 1
       74 SETTABLEKS                       R3 R2 K14 ["width"]
       76 GETUPVAL                         R3 2
       77 GETTABLEKS                       R3 R3 K27 ["onValueChanged"]
       79 SETTABLEKS                       R3 R2 K15 ["onChanged"]
       81 GETUPVAL                         R3 2
       82 GETTABLEKS                       R3 R3 K16 ["onTextChanged"]
       84 SETTABLEKS                       R3 R2 K16 ["onTextChanged"]
       86 CALL                             R1 1 -1
       87 CALL                             R0 -1 -1
       88 RETURN                           R0 -1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K12 [{"Name", "text", "label", "hint", "hasError", "isRequired", "isDisabled", "size", "variant", "width", "inputRef", "onChanged"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K13 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K15 ["value"]
       11 ORK                              R3 R4 K14 [""]
       12 SETTABLEKS                       R3 R2 K1 ["text"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K2 ["label"]
       17 ORK                              R3 R4 K14 [""]
       18 SETTABLEKS                       R3 R2 K2 ["label"]
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K3 ["hint"]
       23 JUMPIF                           R3 ; [+3]
       24 GETUPVAL                         R3 2
       25 GETTABLEKS                       R3 R3 K16 ["description"]
       27 SETTABLEKS                       R3 R2 K3 ["hint"]
       29 GETUPVAL                         R3 2
       30 GETTABLEKS                       R3 R3 K4 ["hasError"]
       32 SETTABLEKS                       R3 R2 K4 ["hasError"]
       34 GETUPVAL                         R4 2
       35 GETTABLEKS                       R4 R4 K17 ["labelTag"]
       37 JUMPIFEQKNIL                     R4 ; [+3]
       39 LOADNIL                          R3
       40 JUMP                             ; [+7]
       41 GETUPVAL                         R4 2
       42 GETTABLEKS                       R4 R4 K18 ["required"]
       44 JUMPIFEQKB                       R4 TRUE ; [+2]
       46 LOADB                            R3 0 +1
       47 LOADB                            R3 1
       48 SETTABLEKS                       R3 R2 K5 ["isRequired"]
       50 GETUPVAL                         R3 2
       51 GETTABLEKS                       R3 R3 K6 ["isDisabled"]
       53 SETTABLEKS                       R3 R2 K6 ["isDisabled"]
       55 GETUPVAL                         R3 2
       56 GETTABLEKS                       R3 R3 K7 ["size"]
       58 SETTABLEKS                       R3 R2 K7 ["size"]
       60 GETUPVAL                         R3 2
       61 GETTABLEKS                       R3 R3 K19 ["inputVariant"]
       63 SETTABLEKS                       R3 R2 K8 ["variant"]
       65 GETIMPORT                        R3 K22 [UDim.new]
       67 LOADN                            R4 1
       68 LOADN                            R5 0
       69 CALL                             R3 2 1
       70 SETTABLEKS                       R3 R2 K9 ["width"]
       72 GETUPVAL                         R3 3
       73 SETTABLEKS                       R3 R2 K10 ["inputRef"]
       75 GETUPVAL                         R3 4
       76 SETTABLEKS                       R3 R2 K11 ["onChanged"]
       78 CALL                             R1 1 -1
       79 CALL                             R0 -1 -1
       80 RETURN                           R0 -1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_23:
        0 LOADNIL                          R1
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R1
        3 NEWCLOSURE                       R3 P1
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          REF R1
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R6 R0 K1 ["type"]
       10 ORK                              R5 R6 K0 ["text"]
       11 CALL                             R4 1 1
       12 GETUPVAL                         R5 1
       13 JUMPIFEQKS                       R4 K2 ["segmented"] ; [+2]
       15 LOADB                            R6 0 +1
       16 LOADB                            R6 1
       17 CALL                             R5 1 1
       18 GETUPVAL                         R6 1
       19 LOADB                            R7 0
       20 JUMPIFNOTEQKS                    R4 K3 ["switch"] ; [+7]
       22 GETTABLEKS                       R8 R0 K4 ["variant"]
       24 JUMPIFEQKS                       R8 K5 ["checkbox"] ; [+2]
       26 LOADB                            R7 0 +1
       27 LOADB                            R7 1
       28 CALL                             R6 1 1
       29 GETUPVAL                         R7 1
       30 JUMPIFEQKS                       R4 K6 ["entity"] ; [+2]
       32 LOADB                            R8 0 +1
       33 LOADB                            R8 1
       34 CALL                             R7 1 1
       35 GETUPVAL                         R8 1
       36 JUMPIFEQKS                       R4 K7 ["media"] ; [+2]
       38 LOADB                            R9 0 +1
       39 LOADB                            R9 1
       40 CALL                             R8 1 1
       41 GETUPVAL                         R9 1
       42 MOVE                             R10 R8
       43 JUMPIFNOT                        R10 ; [+6]
       44 GETTABLEKS                       R11 R0 K4 ["variant"]
       46 JUMPIFEQKS                       R11 K8 ["video"] ; [+2]
       48 LOADB                            R10 0 +1
       49 LOADB                            R10 1
       50 CALL                             R9 1 1
       51 GETUPVAL                         R10 1
       52 JUMPIFEQKS                       R4 K9 ["textarea"] ; [+2]
       54 LOADB                            R11 0 +1
       55 LOADB                            R11 1
       56 CALL                             R10 1 1
       57 GETUPVAL                         R11 1
       58 LOADB                            R12 1
       59 JUMPIFEQKS                       R4 K10 ["robux"] ; [+5]
       61 JUMPIFEQKS                       R4 K11 ["number"] ; [+2]
       63 LOADB                            R12 0 +1
       64 LOADB                            R12 1
       65 CALL                             R11 1 1
       66 GETUPVAL                         R12 1
       67 JUMPIFEQKS                       R4 K12 ["textbox"] ; [+2]
       69 LOADB                            R13 0 +1
       70 LOADB                            R13 1
       71 CALL                             R12 1 1
       72 GETUPVAL                         R13 1
       73 GETUPVAL                         R14 2
       74 GETTABLEKS                       R15 R0 K13 ["options"]
       76 CALL                             R14 1 1
       77 CALL                             R13 1 1
       78 GETUPVAL                         R14 1
       79 GETTABLEKS                       R16 R0 K14 ["thumbnailType"]
       81 JUMPIFNOTEQKS                    R16 K15 ["GameIcon"] ; [+21]
       83 GETTABLEKS                       R17 R0 K16 ["thumbnailId"]
       85 FASTCALL1                        TYPE R17 ; [+2]
       86 GETIMPORT                        R16 K17 [type]
       88 CALL                             R16 1 1
       89 JUMPIFNOTEQKS                    R16 K11 ["number"] ; [+13]
       91 GETTABLEKS                       R16 R0 K16 ["thumbnailId"]
       93 LOADN                            R17 0
       94 JUMPIFNOTLT                      R17 R16 ; [+8]
       96 LOADK                            R15 K18 ["rbxthumb://type=GameIcon&id=%*&w=150&h=150"]
       97 GETTABLEKS                       R17 R0 K16 ["thumbnailId"]
       99 NAMECALL                         R15 R15 K19 ["format"]
      101 CALL                             R15 2 1
      102 JUMP                             ; [+2]
      103 GETTABLEKS                       R15 R0 K20 ["image"]
      105 CALL                             R14 1 1
      106 GETUPVAL                         R15 1
      107 GETTABLEKS                       R16 R0 K21 ["status"]
      109 JUMPIF                           R16 ; [+7]
      110 JUMPIFEQKNIL                     R14 ; [+3]
      112 JUMPIFNOTEQKS                    R14 K22 [""] ; [+3]
      114 LOADK                            R16 K23 ["empty"]
      115 JUMP                             ; [+1]
      116 LOADK                            R16 K24 ["ready"]
      117 CALL                             R15 1 1
      118 GETUPVAL                         R16 1
      119 GETTABLEKS                       R19 R0 K25 ["tileWidth"]
      121 FASTCALL1                        TYPE R19 ; [+2]
      122 GETIMPORT                        R18 K17 [type]
      124 CALL                             R18 1 1
      125 JUMPIFNOTEQKS                    R18 K11 ["number"] ; [+17]
      127 GETTABLEKS                       R19 R0 K26 ["tileHeight"]
      129 FASTCALL1                        TYPE R19 ; [+2]
      130 GETIMPORT                        R18 K17 [type]
      132 CALL                             R18 1 1
      133 JUMPIFNOTEQKS                    R18 K11 ["number"] ; [+9]
      135 GETIMPORT                        R17 K29 [UDim2.fromOffset]
      137 GETTABLEKS                       R18 R0 K25 ["tileWidth"]
      139 GETTABLEKS                       R19 R0 K26 ["tileHeight"]
      141 CALL                             R17 2 1
      142 JUMP                             ; [+35]
      143 GETTABLEKS                       R18 R0 K4 ["variant"]
      145 JUMPIFNOTEQKS                    R18 K30 ["illustration"] ; [+7]
      147 GETIMPORT                        R17 K29 [UDim2.fromOffset]
      149 LOADN                            R18 280
      150 LOADN                            R19 158
      151 CALL                             R17 2 1
      152 JUMP                             ; [+25]
      153 GETTABLEKS                       R18 R0 K31 ["size"]
      155 JUMPIFNOTEQKS                    R18 K32 ["Small"] ; [+7]
      157 GETIMPORT                        R17 K29 [UDim2.fromOffset]
      159 LOADN                            R18 80
      160 LOADN                            R19 80
      161 CALL                             R17 2 1
      162 JUMP                             ; [+15]
      163 GETTABLEKS                       R18 R0 K33 ["shape"]
      165 JUMPIFNOTEQKS                    R18 K34 ["Landscape"] ; [+7]
      167 GETIMPORT                        R17 K29 [UDim2.fromOffset]
      169 LOADN                            R18 220
      170 LOADN                            R19 124
      171 CALL                             R17 2 1
      172 JUMP                             ; [+5]
      173 GETIMPORT                        R17 K29 [UDim2.fromOffset]
      175 LOADN                            R18 110
      176 LOADN                            R19 110
      177 CALL                             R17 2 1
      178 CALL                             R16 1 1
      179 NEWCLOSURE                       R17 P2
      180 CAPTURE                          UPVAL U0
      181 CAPTURE                          VAL R0
      182 GETUPVAL                         R18 1
      183 GETTABLEKS                       R18 R18 K35 ["If"]
      185 DUPTABLE                         R19 K38 [{"when", "Then"}]
      186 SETTABLEKS                       R6 R19 K36 ["when"]
      188 NEWCLOSURE                       R20 P3
      189 CAPTURE                          UPVAL U1
      190 CAPTURE                          UPVAL U3
      191 CAPTURE                          VAL R0
      192 SETTABLEKS                       R20 R19 K37 ["Then"]
      194 DUPTABLE                         R20 K38 [{"when", "Then"}]
      195 SETTABLEKS                       R5 R20 K36 ["when"]
      197 NEWCLOSURE                       R21 P4
      198 CAPTURE                          UPVAL U1
      199 CAPTURE                          UPVAL U4
      200 CAPTURE                          VAL R0
      201 CAPTURE                          VAL R13
      202 CAPTURE                          UPVAL U5
      203 CAPTURE                          VAL R17
      204 SETTABLEKS                       R21 R20 K37 ["Then"]
      206 DUPTABLE                         R21 K38 [{"when", "Then"}]
      207 SETTABLEKS                       R7 R21 K36 ["when"]
      209 NEWCLOSURE                       R22 P5
      210 CAPTURE                          UPVAL U1
      211 CAPTURE                          UPVAL U6
      212 CAPTURE                          VAL R0
      213 SETTABLEKS                       R22 R21 K37 ["Then"]
      215 DUPTABLE                         R22 K38 [{"when", "Then"}]
      216 SETTABLEKS                       R9 R22 K36 ["when"]
      218 NEWCLOSURE                       R23 P6
      219 CAPTURE                          UPVAL U1
      220 CAPTURE                          UPVAL U4
      221 CAPTURE                          VAL R0
      222 CAPTURE                          VAL R16
      223 CAPTURE                          UPVAL U7
      224 CAPTURE                          UPVAL U8
      225 SETTABLEKS                       R23 R22 K37 ["Then"]
      227 DUPTABLE                         R23 K38 [{"when", "Then"}]
      228 SETTABLEKS                       R8 R23 K36 ["when"]
      230 NEWCLOSURE                       R24 P7
      231 CAPTURE                          UPVAL U1
      232 CAPTURE                          UPVAL U4
      233 CAPTURE                          VAL R0
      234 CAPTURE                          UPVAL U7
      235 CAPTURE                          VAL R16
      236 CAPTURE                          UPVAL U9
      237 CAPTURE                          VAL R14
      238 CAPTURE                          VAL R15
      239 CAPTURE                          UPVAL U10
      240 SETTABLEKS                       R24 R23 K37 ["Then"]
      242 DUPTABLE                         R24 K38 [{"when", "Then"}]
      243 SETTABLEKS                       R10 R24 K36 ["when"]
      245 NEWCLOSURE                       R25 P8
      246 CAPTURE                          UPVAL U1
      247 CAPTURE                          UPVAL U11
      248 CAPTURE                          VAL R0
      249 CAPTURE                          VAL R2
      250 CAPTURE                          VAL R3
      251 SETTABLEKS                       R25 R24 K37 ["Then"]
      253 DUPTABLE                         R25 K38 [{"when", "Then"}]
      254 SETTABLEKS                       R11 R25 K36 ["when"]
      256 NEWCLOSURE                       R26 P9
      257 CAPTURE                          UPVAL U1
      258 CAPTURE                          UPVAL U12
      259 CAPTURE                          VAL R0
      260 CAPTURE                          VAL R4
      261 SETTABLEKS                       R26 R25 K37 ["Then"]
      263 DUPTABLE                         R26 K40 [{"when", "Then", "Else"}]
      264 SETTABLEKS                       R12 R26 K36 ["when"]
      266 NEWCLOSURE                       R27 P10
      267 CAPTURE                          UPVAL U1
      268 CAPTURE                          UPVAL U13
      269 CAPTURE                          VAL R0
      270 CAPTURE                          VAL R2
      271 CAPTURE                          VAL R3
      272 SETTABLEKS                       R27 R26 K37 ["Then"]
      274 NEWCLOSURE                       R27 P11
      275 CAPTURE                          UPVAL U1
      276 CAPTURE                          UPVAL U14
      277 CAPTURE                          VAL R0
      278 SETTABLEKS                       R27 R26 K39 ["Else"]
      280 CALL                             R18 8 -1
      281 CLOSEUPVALS                      R1
      282 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETTABLEKS                       R3 R1 K8 ["peek"]
       16 GETTABLEKS                       R4 R1 K9 ["source"]
       18 GETIMPORT                        R5 K5 [require]
       20 GETTABLEKS                       R6 R0 K10 ["Parent"]
       22 GETTABLEKS                       R6 R6 K11 ["Foundation"]
       24 CALL                             R5 1 1
       25 GETTABLEKS                       R6 R5 K12 ["BloxComponents"]
       27 GETTABLEKS                       R7 R5 K13 ["Enums"]
       29 GETTABLEKS                       R7 R7 K14 ["ControlState"]
       31 GETTABLEKS                       R8 R5 K13 ["Enums"]
       33 GETTABLEKS                       R8 R8 K15 ["StateLayerAffordance"]
       35 GETTABLEKS                       R9 R6 K16 ["BloxTokens"]
       37 GETTABLEKS                       R10 R6 K17 ["EntityRow"]
       39 GETTABLEKS                       R11 R6 K18 ["Field"]
       41 GETTABLEKS                       R12 R6 K19 ["NumberInput"]
       43 GETTABLEKS                       R13 R6 K20 ["TextInput"]
       45 GETTABLEKS                       R14 R6 K21 ["Button"]
       47 GETTABLEKS                       R15 R6 K22 ["Checkbox"]
       49 GETTABLEKS                       R16 R6 K23 ["Image"]
       51 GETTABLEKS                       R17 R6 K24 ["Icon"]
       53 GETTABLEKS                       R18 R6 K25 ["Text"]
       55 GETTABLEKS                       R19 R6 K26 ["TextArea"]
       57 GETTABLEKS                       R20 R6 K27 ["View"]
       59 DUPCLOSURE                       R21 K28 [PROTO_0]
       60 DUPCLOSURE                       R22 K29 [PROTO_2]
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R9
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R20
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R18
       70 DUPCLOSURE                       R23 K30 [PROTO_23]
       71 CAPTURE                          VAL R3
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R21
       74 CAPTURE                          VAL R15
       75 CAPTURE                          VAL R20
       76 CAPTURE                          VAL R22
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R18
       79 CAPTURE                          VAL R14
       80 CAPTURE                          VAL R16
       81 CAPTURE                          VAL R17
       82 CAPTURE                          VAL R19
       83 CAPTURE                          VAL R12
       84 CAPTURE                          VAL R13
       85 CAPTURE                          VAL R11
       86 RETURN                           R23 1
