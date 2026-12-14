PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETIMPORT                        R0 K3 [task.cancel]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 JUMPIFNOT                        R0 ; [+2]
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETIMPORT                        R1 K3 [task.cancel]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["current"]
        9 CALL                             R1 1 0
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K0 ["current"]
       13 JUMPIFNOT                        R2 ; [+29]
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K4 ["Enums"]
       17 GETTABLEKS                       R2 R2 K5 ["ControlState"]
       19 GETTABLEKS                       R2 R2 K6 ["Hover"]
       21 JUMPIFNOTEQ                      R0 R2 ; [+21]
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K0 ["current"]
       26 LOADK                            R4 K7 ["TextLabel"]
       27 NAMECALL                         R2 R2 K8 ["IsA"]
       29 CALL                             R2 2 1
       30 JUMPIFNOT                        R2 ; [+4]
       31 GETUPVAL                         R1 1
       32 GETTABLEKS                       R1 R1 K0 ["current"]
       34 JUMP                             ; [+9]
       35 GETUPVAL                         R1 1
       36 GETTABLEKS                       R1 R1 K0 ["current"]
       38 LOADK                            R3 K7 ["TextLabel"]
       39 NAMECALL                         R1 R1 K9 ["FindFirstChildWhichIsA"]
       41 CALL                             R1 2 1
       42 JUMP                             ; [+1]
       43 LOADNIL                          R1
       44 JUMPIFNOT                        R1 ; [+11]
       45 GETUPVAL                         R2 0
       46 GETIMPORT                        R3 K11 [task.spawn]
       48 NEWCLOSURE                       R4 P0
       49 CAPTURE                          UPVAL U3
       50 CAPTURE                          VAL R1
       51 CAPTURE                          UPVAL U4
       52 CALL                             R3 1 1
       53 SETTABLEKS                       R3 R2 K0 ["current"]
       55 RETURN                           R0 0
       56 GETUPVAL                         R2 5
       57 CALL                             R2 0 0
       58 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["action"]
        3 GETTABLEKS                       R0 R0 K1 ["onActivated"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["action"]
        8 GETTABLEKS                       R1 R1 K2 ["uri"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["action"]
        3 GETTABLEKS                       R2 R2 K1 ["uri"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 DUPTABLE                         R3 K6 [{["Uri"], ["Text"], ["Location"] = "Below"}]
        8 GETTABLEKS                       R4 R0 K0 ["action"]
       10 GETTABLEKS                       R4 R4 K1 ["uri"]
       12 SETTABLEKS                       R4 R3 K2 ["Uri"]
       14 GETTABLEKS                       R4 R0 K0 ["action"]
       16 GETTABLEKS                       R4 R4 K7 ["text"]
       18 SETTABLEKS                       R4 R3 K3 ["Text"]
       20 CALL                             R2 1 2
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K8 ["useRef"]
       24 LOADNIL                          R5
       25 CALL                             R4 1 1
       26 GETUPVAL                         R5 2
       27 GETTABLEKS                       R5 R5 K9 ["useEffect"]
       29 NEWCLOSURE                       R6 P0
       30 CAPTURE                          VAL R4
       31 NEWTABLE                         R7 0 1
       33 MOVE                             R8 R4
       34 SETLIST                          R7 R8 1 [1]
       36 CALL                             R5 2 0
       37 GETUPVAL                         R5 2
       38 GETTABLEKS                       R5 R5 K10 ["useCallback"]
       40 NEWCLOSURE                       R6 P1
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R1
       43 CAPTURE                          UPVAL U3
       44 CAPTURE                          UPVAL U4
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R3
       47 NEWTABLE                         R7 0 4
       49 MOVE                             R8 R4
       50 MOVE                             R9 R1
       51 MOVE                             R10 R2
       52 MOVE                             R11 R3
       53 SETLIST                          R7 R8 4 [1]
       55 CALL                             R5 2 1
       56 GETUPVAL                         R6 2
       57 GETTABLEKS                       R6 R6 K10 ["useCallback"]
       59 NEWCLOSURE                       R7 P2
       60 CAPTURE                          VAL R0
       61 NEWTABLE                         R8 0 2
       63 GETTABLEKS                       R9 R0 K0 ["action"]
       65 GETTABLEKS                       R9 R9 K11 ["onActivated"]
       67 GETTABLEKS                       R10 R0 K0 ["action"]
       69 GETTABLEKS                       R10 R10 K1 ["uri"]
       71 SETLIST                          R8 R9 2 [1]
       73 CALL                             R6 2 1
       74 GETUPVAL                         R7 2
       75 GETTABLEKS                       R7 R7 K9 ["useEffect"]
       77 NEWCLOSURE                       R8 P3
       78 CAPTURE                          VAL R3
       79 NEWTABLE                         R9 0 1
       81 MOVE                             R10 R3
       82 SETLIST                          R9 R10 1 [1]
       84 CALL                             R7 2 0
       85 GETTABLEKS                       R8 R0 K12 ["widthOverride"]
       87 JUMPIFNOTEQKNIL                  R8 ; [+2]
       89 LOADB                            R7 0 +1
       90 LOADB                            R7 1
       91 GETUPVAL                         R8 5
       92 GETUPVAL                         R9 3
       93 GETTABLEKS                       R9 R9 K13 ["View"]
       95 DUPTABLE                         R10 K20 [{["ref"], ["tag"] = "auto-xy", ["onStateChanged"], ["LayoutOrder"], ["testId"]}]
       96 GETTABLEKS                       R11 R0 K21 ["measureRef"]
       98 SETTABLEKS                       R11 R10 K14 ["ref"]
      100 SETTABLEKS                       R5 R10 K17 ["onStateChanged"]
      102 GETTABLEKS                       R11 R0 K18 ["LayoutOrder"]
      104 SETTABLEKS                       R11 R10 K18 ["LayoutOrder"]
      106 LOADK                            R11 K22 ["%*-wrapper"]
      107 GETTABLEKS                       R13 R0 K19 ["testId"]
      109 NAMECALL                         R11 R11 K23 ["format"]
      111 CALL                             R11 2 1
      112 SETTABLEKS                       R11 R10 K19 ["testId"]
      114 DUPTABLE                         R11 K26 [{"Button", "UISizeConstraint"}]
      115 GETUPVAL                         R12 5
      116 GETUPVAL                         R13 3
      117 GETTABLEKS                       R13 R13 K24 ["Button"]
      119 DUPTABLE                         R14 K30 [{"ref", "text", "variant", "size", "onActivated", "isDisabled", "testId"}]
      120 SETTABLEKS                       R1 R14 K14 ["ref"]
      122 GETTABLEKS                       R15 R0 K0 ["action"]
      124 GETTABLEKS                       R15 R15 K7 ["text"]
      126 SETTABLEKS                       R15 R14 K7 ["text"]
      128 GETTABLEKS                       R15 R0 K27 ["variant"]
      130 SETTABLEKS                       R15 R14 K27 ["variant"]
      132 GETUPVAL                         R15 3
      133 GETTABLEKS                       R15 R15 K31 ["Enums"]
      135 GETTABLEKS                       R15 R15 K32 ["InputSize"]
      137 GETTABLEKS                       R15 R15 K33 ["XSmall"]
      139 SETTABLEKS                       R15 R14 K28 ["size"]
      141 SETTABLEKS                       R6 R14 K11 ["onActivated"]
      143 GETTABLEKS                       R15 R0 K0 ["action"]
      145 GETTABLEKS                       R15 R15 K34 ["disabled"]
      147 SETTABLEKS                       R15 R14 K29 ["isDisabled"]
      149 GETTABLEKS                       R15 R0 K19 ["testId"]
      151 SETTABLEKS                       R15 R14 K19 ["testId"]
      153 CALL                             R12 2 1
      154 SETTABLEKS                       R12 R11 K24 ["Button"]
      156 GETUPVAL                         R12 5
      157 LOADK                            R13 K25 ["UISizeConstraint"]
      158 DUPTABLE                         R14 K36 [{"MaxSize"}]
      159 GETIMPORT                        R15 K39 [Vector2.new]
      161 JUMPIFNOT                        R7 ; [+3]
      162 GETTABLEKS                       R16 R0 K12 ["widthOverride"]
      164 JUMP                             ; [+1]
      165 LOADN                            R16 120
      166 LOADK                            R17 K40 [Infinity]
      167 CALL                             R15 2 1
      168 SETTABLEKS                       R15 R14 K35 ["MaxSize"]
      170 CALL                             R12 2 1
      171 SETTABLEKS                       R12 R11 K25 ["UISizeConstraint"]
      173 CALL                             R8 3 -1
      174 RETURN                           R8 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["primary"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["secondary"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["tertiary"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["LayoutOrder"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["Hooks"]
        9 GETTABLEKS                       R3 R3 K2 ["useTokens"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R5 R3 K3 ["Gap"]
       15 GETTABLEKS                       R5 R5 K4 ["Small"]
       17 LOADN                            R6 120
       18 CALL                             R4 2 3
       19 GETUPVAL                         R7 4
       20 GETTABLEKS                       R7 R7 K5 ["useCallback"]
       22 NEWCLOSURE                       R8 P0
       23 CAPTURE                          VAL R5
       24 NEWTABLE                         R9 0 1
       26 MOVE                             R10 R5
       27 SETLIST                          R9 R10 1 [1]
       29 CALL                             R7 2 1
       30 GETUPVAL                         R8 4
       31 GETTABLEKS                       R8 R8 K5 ["useCallback"]
       33 NEWCLOSURE                       R9 P1
       34 CAPTURE                          VAL R5
       35 NEWTABLE                         R10 0 1
       37 MOVE                             R11 R5
       38 SETLIST                          R10 R11 1 [1]
       40 CALL                             R8 2 1
       41 GETUPVAL                         R9 4
       42 GETTABLEKS                       R9 R9 K5 ["useCallback"]
       44 NEWCLOSURE                       R10 P2
       45 CAPTURE                          VAL R5
       46 NEWTABLE                         R11 0 1
       48 MOVE                             R12 R5
       49 SETLIST                          R11 R12 1 [1]
       51 CALL                             R9 2 1
       52 GETUPVAL                         R10 5
       53 GETTABLEKS                       R11 R0 K6 ["tertiaryAction"]
       55 GETTABLEKS                       R12 R0 K7 ["tertiaryActionVariant"]
       57 CALL                             R10 2 1
       58 LOADNIL                          R11
       59 LOADNIL                          R12
       60 LOADNIL                          R13
       61 GETTABLEKS                       R14 R10 K8 ["isIsolated"]
       63 JUMPIFNOT                        R14 ; [+10]
       64 MOVE                             R14 R2
       65 CALL                             R14 0 1
       66 MOVE                             R13 R14
       67 MOVE                             R14 R2
       68 CALL                             R14 0 1
       69 MOVE                             R12 R14
       70 MOVE                             R14 R2
       71 CALL                             R14 0 1
       72 MOVE                             R11 R14
       73 JUMP                             ; [+9]
       74 MOVE                             R14 R2
       75 CALL                             R14 0 1
       76 MOVE                             R12 R14
       77 MOVE                             R14 R2
       78 CALL                             R14 0 1
       79 MOVE                             R11 R14
       80 MOVE                             R14 R2
       81 CALL                             R14 0 1
       82 MOVE                             R13 R14
       83 GETUPVAL                         R14 6
       84 GETUPVAL                         R15 2
       85 GETTABLEKS                       R15 R15 K9 ["View"]
       87 DUPTABLE                         R16 K14 [{["tag"], ["onAbsoluteSizeChanged"], [3], ["testId"] = "--dialog-button-group"}]
       88 NEWTABLE                         R17 4 0
       90 LOADB                            R18 1
       91 SETTABLEKS                       R18 R17 K15 ["row items-stretch gap-small size-full-0 auto-y"]
       93 GETTABLEKS                       R18 R10 K8 ["isIsolated"]
       95 SETTABLEKS                       R18 R17 K16 ["flex-x-between"]
       97 GETTABLEKS                       R19 R10 K8 ["isIsolated"]
       99 NOT                              R18 R19
      100 SETTABLEKS                       R18 R17 K17 ["align-x-right"]
      102 SETTABLEKS                       R17 R16 K10 ["tag"]
      104 SETTABLEKS                       R6 R16 K11 ["onAbsoluteSizeChanged"]
      106 SETTABLEKS                       R1 R16 K0 ["LayoutOrder"]
      108 DUPTABLE                         R17 K21 [{"FooterContent", "Tertiary", "PrimaryAndSecondary"}]
      109 GETUPVAL                         R18 7
      110 JUMPIFNOT                        R18 ; [+13]
      111 GETTABLEKS                       R18 R0 K22 ["footerContent"]
      113 JUMPIFNOT                        R18 ; [+10]
      114 GETUPVAL                         R18 6
      115 GETUPVAL                         R19 2
      116 GETTABLEKS                       R19 R19 K9 ["View"]
      118 DUPTABLE                         R20 K24 [{[1], ["tag"] = "fill size-0-600"}]
      119 SETTABLEKS                       R12 R20 K0 ["LayoutOrder"]
      121 GETTABLEKS                       R21 R0 K22 ["footerContent"]
      123 CALL                             R18 3 1
      124 SETTABLEKS                       R18 R17 K18 ["FooterContent"]
      126 GETTABLEKS                       R19 R0 K6 ["tertiaryAction"]
      128 JUMPIFNOT                        R19 ; [+24]
      129 GETUPVAL                         R18 6
      130 GETUPVAL                         R19 8
      131 DUPTABLE                         R20 K30 [{["action"], ["variant"], ["measureRef"], ["widthOverride"], [5], ["testId"] = "--dialog-button-tertiary"}]
      132 GETTABLEKS                       R21 R0 K6 ["tertiaryAction"]
      134 SETTABLEKS                       R21 R20 K25 ["action"]
      136 GETTABLEKS                       R21 R10 K26 ["variant"]
      138 SETTABLEKS                       R21 R20 K26 ["variant"]
      140 SETTABLEKS                       R9 R20 K27 ["measureRef"]
      142 JUMPIFNOT                        R4 ; [+3]
      143 GETTABLEKS                       R21 R4 K31 ["tertiary"]
      145 JUMP                             ; [+1]
      146 LOADNIL                          R21
      147 SETTABLEKS                       R21 R20 K28 ["widthOverride"]
      149 SETTABLEKS                       R13 R20 K0 ["LayoutOrder"]
      151 CALL                             R18 2 1
      152 JUMP                             ; [+1]
      153 LOADNIL                          R18
      154 SETTABLEKS                       R18 R17 K19 ["Tertiary"]
      156 GETUPVAL                         R18 6
      157 GETUPVAL                         R19 2
      158 GETTABLEKS                       R19 R19 K9 ["View"]
      160 DUPTABLE                         R20 K34 [{["tag"] = "row items-stretch gap-small auto-xy", [2], ["testId"] = "--dialog-button-primary-secondary-group"}]
      161 SETTABLEKS                       R11 R20 K0 ["LayoutOrder"]
      163 DUPTABLE                         R21 K37 [{"Primary", "Secondary"}]
      164 GETTABLEKS                       R23 R0 K38 ["primaryAction"]
      166 JUMPIFNOT                        R23 ; [+31]
      167 GETUPVAL                         R22 6
      168 GETUPVAL                         R23 8
      169 DUPTABLE                         R24 K40 [{["action"], ["variant"], ["measureRef"], ["widthOverride"], [5], ["testId"] = "--dialog-button-primary"}]
      170 GETTABLEKS                       R25 R0 K38 ["primaryAction"]
      172 SETTABLEKS                       R25 R24 K25 ["action"]
      174 GETUPVAL                         R25 2
      175 GETTABLEKS                       R25 R25 K41 ["Enums"]
      177 GETTABLEKS                       R25 R25 K42 ["ButtonVariant"]
      179 GETTABLEKS                       R25 R25 K43 ["Emphasis"]
      181 SETTABLEKS                       R25 R24 K26 ["variant"]
      183 SETTABLEKS                       R7 R24 K27 ["measureRef"]
      185 JUMPIFNOT                        R4 ; [+3]
      186 GETTABLEKS                       R25 R4 K44 ["primary"]
      188 JUMP                             ; [+1]
      189 LOADNIL                          R25
      190 SETTABLEKS                       R25 R24 K28 ["widthOverride"]
      192 MOVE                             R25 R2
      193 CALL                             R25 0 1
      194 SETTABLEKS                       R25 R24 K0 ["LayoutOrder"]
      196 CALL                             R22 2 1
      197 JUMP                             ; [+1]
      198 LOADNIL                          R22
      199 SETTABLEKS                       R22 R21 K35 ["Primary"]
      201 GETTABLEKS                       R23 R0 K45 ["secondaryAction"]
      203 JUMPIFNOT                        R23 ; [+31]
      204 GETUPVAL                         R22 6
      205 GETUPVAL                         R23 8
      206 DUPTABLE                         R24 K47 [{["action"], ["variant"], ["measureRef"], ["widthOverride"], [5], ["testId"] = "--dialog-button-secondary"}]
      207 GETTABLEKS                       R25 R0 K45 ["secondaryAction"]
      209 SETTABLEKS                       R25 R24 K25 ["action"]
      211 GETUPVAL                         R25 2
      212 GETTABLEKS                       R25 R25 K41 ["Enums"]
      214 GETTABLEKS                       R25 R25 K42 ["ButtonVariant"]
      216 GETTABLEKS                       R25 R25 K48 ["Standard"]
      218 SETTABLEKS                       R25 R24 K26 ["variant"]
      220 SETTABLEKS                       R8 R24 K27 ["measureRef"]
      222 JUMPIFNOT                        R4 ; [+3]
      223 GETTABLEKS                       R25 R4 K49 ["secondary"]
      225 JUMP                             ; [+1]
      226 LOADNIL                          R25
      227 SETTABLEKS                       R25 R24 K28 ["widthOverride"]
      229 MOVE                             R25 R2
      230 CALL                             R25 0 1
      231 SETTABLEKS                       R25 R24 K0 ["LayoutOrder"]
      233 CALL                             R22 2 1
      234 JUMP                             ; [+1]
      235 LOADNIL                          R22
      236 SETTABLEKS                       R22 R21 K36 ["Secondary"]
      238 CALL                             R18 3 1
      239 SETTABLEKS                       R18 R17 K20 ["PrimaryAndSecondary"]
      241 CALL                             R14 3 -1
      242 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StudioFoundation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["React"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Hooks"]
       28 GETTABLEKS                       R6 R6 K11 ["useWidgetRef"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Types"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K6 [require]
       38 GETTABLEKS                       R8 R0 K13 ["Components"]
       40 GETTABLEKS                       R8 R8 K14 ["Dialog"]
       42 GETTABLEKS                       R8 R8 K15 ["getTertiaryActionTreatment"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K6 [require]
       47 GETTABLEKS                       R9 R0 K13 ["Components"]
       49 GETTABLEKS                       R9 R9 K14 ["Dialog"]
       51 GETTABLEKS                       R9 R9 K16 ["isTextLabelTruncatedAsync"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K6 [require]
       56 GETTABLEKS                       R10 R0 K10 ["Hooks"]
       58 GETTABLEKS                       R10 R10 K17 ["useBindable"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K6 [require]
       63 GETTABLEKS                       R11 R0 K13 ["Components"]
       65 GETTABLEKS                       R11 R11 K14 ["Dialog"]
       67 GETTABLEKS                       R11 R11 K18 ["useButtonGroupFairWidth"]
       69 CALL                             R10 1 1
       70 GETIMPORT                        R11 K6 [require]
       72 GETTABLEKS                       R12 R0 K19 ["SharedFlags"]
       74 GETTABLEKS                       R12 R12 K20 ["getFFlagStudioFoundationDialogFooterContent"]
       76 CALL                             R11 1 1
       77 CALL                             R11 0 1
       78 GETTABLEKS                       R12 R3 K21 ["Util"]
       80 GETTABLEKS                       R12 R12 K22 ["counter"]
       82 GETTABLEKS                       R13 R4 K23 ["createElement"]
       84 GETTABLEKS                       R14 R3 K24 ["UI"]
       86 GETTABLEKS                       R14 R14 K10 ["Hooks"]
       88 GETTABLEKS                       R14 R14 K25 ["useTooltip"]
       90 GETTABLEKS                       R15 R4 K26 ["memo"]
       92 DUPCLOSURE                       R16 K27 [PROTO_6]
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R14
       95 CAPTURE                          VAL R4
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R13
       99 CALL                             R15 1 1
      100 DUPCLOSURE                       R16 K28 [PROTO_10]
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R2
      104 CAPTURE                          VAL R10
      105 CAPTURE                          VAL R4
      106 CAPTURE                          VAL R7
      107 CAPTURE                          VAL R13
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R15
      110 GETTABLEKS                       R17 R4 K26 ["memo"]
      112 MOVE                             R18 R16
      113 CALL                             R17 1 -1
      114 RETURN                           R17 -1
