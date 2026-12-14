PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Select"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Setting"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["SettingValue"]
        9 MOVE                             R4 R0
       10 CALL                             R1 3 0
       11 GETUPVAL                         R1 2
       12 CALL                             R1 0 1
       13 JUMPIFNOT                        R1 ; [+8]
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K3 ["OnSelect"]
       17 JUMPIFNOT                        R1 ; [+4]
       18 GETUPVAL                         R1 1
       19 GETTABLEKS                       R1 R1 K3 ["OnSelect"]
       21 CALL                             R1 0 0
       22 GETUPVAL                         R1 0
       23 GETTABLEKS                       R1 R1 K4 ["CloseMenus"]
       25 CALL                             R1 0 0
       26 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["Item"]
        6 LOADNIL                          R3
        7 GETTABLEKS                       R5 R2 K2 ["Setting"]
        9 JUMPIFNOT                        R5 ; [+12]
       10 GETTABLEKS                       R5 R0 K3 ["Items"]
       12 GETTABLEKS                       R5 R5 K4 ["Settings"]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K5 ["toString"]
       17 GETTABLEKS                       R7 R2 K2 ["Setting"]
       19 CALL                             R6 1 1
       20 GETTABLE                         R4 R5 R6
       21 JUMP                             ; [+1]
       22 LOADNIL                          R4
       23 JUMPIFNOT                        R4 ; [+8]
       24 GETTABLEKS                       R5 R4 K6 ["Visible"]
       26 JUMPIFEQKNIL                     R5 ; [+4]
       28 GETTABLEKS                       R3 R4 K6 ["Visible"]
       30 JUMP                             ; [+1]
       31 LOADB                            R3 1
       32 GETUPVAL                         R5 2
       33 GETUPVAL                         R6 3
       34 DUPTABLE                         R7 K20 [{"OnSelect", "Disabled", "Selected", "Checkable", "Checked", "ReserveCheckmarkSpace", "Visible", "Id", "Icon", "LayoutOrder", "MenuView", "Size", "Text", "WidgetUri"}]
       35 NEWCLOSURE                       R8 P0
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R2
       38 CAPTURE                          UPVAL U4
       39 SETTABLEKS                       R8 R7 K7 ["OnSelect"]
       41 GETTABLEKS                       R8 R2 K8 ["Disabled"]
       43 SETTABLEKS                       R8 R7 K8 ["Disabled"]
       45 GETTABLEKS                       R8 R2 K9 ["Selected"]
       47 SETTABLEKS                       R8 R7 K9 ["Selected"]
       49 GETUPVAL                         R9 4
       50 CALL                             R9 0 1
       51 JUMPIFNOT                        R9 ; [+3]
       52 GETTABLEKS                       R8 R2 K10 ["Checkable"]
       54 JUMP                             ; [+1]
       55 LOADNIL                          R8
       56 SETTABLEKS                       R8 R7 K10 ["Checkable"]
       58 GETUPVAL                         R9 4
       59 CALL                             R9 0 1
       60 JUMPIFNOT                        R9 ; [+3]
       61 GETTABLEKS                       R8 R2 K11 ["Checked"]
       63 JUMP                             ; [+1]
       64 LOADNIL                          R8
       65 SETTABLEKS                       R8 R7 K11 ["Checked"]
       67 GETUPVAL                         R9 4
       68 CALL                             R9 0 1
       69 JUMPIFNOT                        R9 ; [+3]
       70 GETTABLEKS                       R8 R2 K12 ["ReserveCheckmarkSpace"]
       72 JUMP                             ; [+1]
       73 LOADNIL                          R8
       74 SETTABLEKS                       R8 R7 K12 ["ReserveCheckmarkSpace"]
       76 SETTABLEKS                       R3 R7 K6 ["Visible"]
       78 GETTABLEKS                       R8 R2 K13 ["Id"]
       80 SETTABLEKS                       R8 R7 K13 ["Id"]
       82 GETTABLEKS                       R8 R2 K14 ["Icon"]
       84 SETTABLEKS                       R8 R7 K14 ["Icon"]
       86 GETTABLEKS                       R8 R0 K15 ["LayoutOrder"]
       88 SETTABLEKS                       R8 R7 K15 ["LayoutOrder"]
       90 GETTABLEKS                       R8 R0 K16 ["MenuView"]
       92 SETTABLEKS                       R8 R7 K16 ["MenuView"]
       94 GETTABLEKS                       R8 R2 K17 ["Size"]
       96 SETTABLEKS                       R8 R7 K17 ["Size"]
       98 GETUPVAL                         R8 5
       99 MOVE                             R9 R1
      100 LOADK                            R10 K18 ["Text"]
      101 MOVE                             R11 R2
      102 CALL                             R8 3 1
      103 SETTABLEKS                       R8 R7 K18 ["Text"]
      105 GETTABLEKS                       R8 R0 K19 ["WidgetUri"]
      107 SETTABLEKS                       R8 R7 K19 ["WidgetUri"]
      109 CALL                             R5 2 -1
      110 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["createElement"]
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R0 K9 ["Src"]
       20 GETTABLEKS                       R4 R4 K10 ["Components"]
       22 GETTABLEKS                       R4 R4 K11 ["MenuItem"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K9 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["SharedFlags"]
       31 GETTABLEKS                       R5 R5 K13 ["getFFlagRibbonMenuInMenuTooltips"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K9 ["Src"]
       38 GETTABLEKS                       R6 R6 K10 ["Components"]
       40 GETTABLEKS                       R6 R6 K14 ["ControlsView"]
       42 GETTABLEKS                       R6 R6 K15 ["getLocalizedField"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K5 [require]
       47 GETTABLEKS                       R7 R0 K6 ["Packages"]
       49 GETTABLEKS                       R7 R7 K16 ["Framework"]
       51 CALL                             R6 1 1
       52 GETTABLEKS                       R7 R6 K17 ["ContextServices"]
       54 GETTABLEKS                       R8 R7 K18 ["Localization"]
       56 GETIMPORT                        R9 K5 [require]
       58 GETTABLEKS                       R10 R0 K6 ["Packages"]
       60 GETTABLEKS                       R10 R10 K19 ["StudioFoundation"]
       62 CALL                             R9 1 1
       63 GETTABLEKS                       R10 R9 K20 ["Util"]
       65 GETTABLEKS                       R10 R10 K21 ["StudioUri"]
       67 GETIMPORT                        R11 K5 [require]
       69 GETTABLEKS                       R12 R0 K9 ["Src"]
       71 GETTABLEKS                       R12 R12 K10 ["Components"]
       73 GETTABLEKS                       R12 R12 K14 ["ControlsView"]
       75 GETTABLEKS                       R12 R12 K22 ["ControlProps"]
       77 CALL                             R11 1 1
       78 GETIMPORT                        R12 K5 [require]
       80 GETTABLEKS                       R13 R0 K9 ["Src"]
       82 GETTABLEKS                       R13 R13 K23 ["Types"]
       84 CALL                             R12 1 1
       85 DUPCLOSURE                       R13 K24 [PROTO_1]
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R3
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R5
       92 RETURN                           R13 1
