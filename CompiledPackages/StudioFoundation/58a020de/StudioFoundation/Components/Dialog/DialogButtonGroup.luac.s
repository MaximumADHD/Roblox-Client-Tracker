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
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+35]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["Enums"]
        7 GETTABLEKS                       R1 R1 K2 ["ControlState"]
        9 GETTABLEKS                       R1 R1 K3 ["Hover"]
       11 JUMPIFNOTEQ                      R0 R1 ; [+27]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K0 ["current"]
       16 LOADK                            R4 K4 ["TextLabel"]
       17 NAMECALL                         R2 R2 K5 ["IsA"]
       19 CALL                             R2 2 1
       20 JUMPIFNOT                        R2 ; [+4]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K0 ["current"]
       24 JUMP                             ; [+7]
       25 GETUPVAL                         R1 0
       26 GETTABLEKS                       R1 R1 K0 ["current"]
       28 LOADK                            R3 K4 ["TextLabel"]
       29 NAMECALL                         R1 R1 K6 ["FindFirstChildWhichIsA"]
       31 CALL                             R1 2 1
       32 JUMPIFNOT                        R1 ; [+6]
       33 GETTABLEKS                       R2 R1 K7 ["TextFits"]
       35 JUMPIF                           R2 ; [+3]
       36 GETUPVAL                         R2 2
       37 CALL                             R2 0 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R1 3
       40 CALL                             R1 0 0
       41 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["action"]
        3 GETTABLEKS                       R0 R0 K1 ["onActivated"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["action"]
        8 GETTABLEKS                       R1 R1 K2 ["uri"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_7:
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
       21 LOADNIL                          R4
       22 GETUPVAL                         R5 2
       23 JUMPIFNOT                        R5 ; [+17]
       24 GETUPVAL                         R5 3
       25 GETTABLEKS                       R5 R5 K8 ["useRef"]
       27 LOADNIL                          R6
       28 CALL                             R5 1 1
       29 MOVE                             R4 R5
       30 GETUPVAL                         R5 3
       31 GETTABLEKS                       R5 R5 K9 ["useEffect"]
       33 NEWCLOSURE                       R6 P0
       34 CAPTURE                          REF R4
       35 NEWTABLE                         R7 0 1
       37 MOVE                             R8 R4
       38 SETLIST                          R7 R8 1 [1]
       40 CALL                             R5 2 0
       41 LOADNIL                          R5
       42 GETUPVAL                         R6 2
       43 JUMPIFNOT                        R6 ; [+21]
       44 GETUPVAL                         R6 3
       45 GETTABLEKS                       R6 R6 K10 ["useCallback"]
       47 NEWCLOSURE                       R7 P1
       48 CAPTURE                          REF R4
       49 CAPTURE                          VAL R1
       50 CAPTURE                          UPVAL U4
       51 CAPTURE                          UPVAL U5
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R3
       54 NEWTABLE                         R8 0 4
       56 MOVE                             R9 R4
       57 MOVE                             R10 R1
       58 MOVE                             R11 R2
       59 MOVE                             R12 R3
       60 SETLIST                          R8 R9 4 [1]
       62 CALL                             R6 2 1
       63 MOVE                             R5 R6
       64 JUMP                             ; [+17]
       65 GETUPVAL                         R6 3
       66 GETTABLEKS                       R6 R6 K10 ["useCallback"]
       68 NEWCLOSURE                       R7 P2
       69 CAPTURE                          VAL R1
       70 CAPTURE                          UPVAL U4
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R3
       73 NEWTABLE                         R8 0 3
       75 MOVE                             R9 R1
       76 MOVE                             R10 R2
       77 MOVE                             R11 R3
       78 SETLIST                          R8 R9 3 [1]
       80 CALL                             R6 2 1
       81 MOVE                             R5 R6
       82 GETUPVAL                         R6 3
       83 GETTABLEKS                       R6 R6 K10 ["useCallback"]
       85 NEWCLOSURE                       R7 P3
       86 CAPTURE                          VAL R0
       87 NEWTABLE                         R8 0 2
       89 GETTABLEKS                       R9 R0 K0 ["action"]
       91 GETTABLEKS                       R9 R9 K11 ["onActivated"]
       93 GETTABLEKS                       R10 R0 K0 ["action"]
       95 GETTABLEKS                       R10 R10 K1 ["uri"]
       97 SETLIST                          R8 R9 2 [1]
       99 CALL                             R6 2 1
      100 GETUPVAL                         R7 3
      101 GETTABLEKS                       R7 R7 K9 ["useEffect"]
      103 NEWCLOSURE                       R8 P4
      104 CAPTURE                          VAL R3
      105 NEWTABLE                         R9 0 1
      107 MOVE                             R10 R3
      108 SETLIST                          R9 R10 1 [1]
      110 CALL                             R7 2 0
      111 GETTABLEKS                       R8 R0 K12 ["widthOverride"]
      113 JUMPIFNOTEQKNIL                  R8 ; [+2]
      115 LOADB                            R7 0 +1
      116 LOADB                            R7 1
      117 GETUPVAL                         R8 6
      118 GETUPVAL                         R9 4
      119 GETTABLEKS                       R9 R9 K13 ["View"]
      121 DUPTABLE                         R10 K20 [{["ref"], ["tag"] = "auto-xy", ["onStateChanged"], ["LayoutOrder"], ["testId"]}]
      122 GETTABLEKS                       R11 R0 K21 ["measureRef"]
      124 SETTABLEKS                       R11 R10 K14 ["ref"]
      126 SETTABLEKS                       R5 R10 K17 ["onStateChanged"]
      128 GETTABLEKS                       R11 R0 K18 ["LayoutOrder"]
      130 SETTABLEKS                       R11 R10 K18 ["LayoutOrder"]
      132 GETUPVAL                         R12 2
      133 JUMPIF                           R12 ; [+2]
      134 GETUPVAL                         R12 7
      135 JUMPIFNOT                        R12 ; [+7]
      136 LOADK                            R11 K22 ["%*-wrapper"]
      137 GETTABLEKS                       R13 R0 K19 ["testId"]
      139 NAMECALL                         R11 R11 K23 ["format"]
      141 CALL                             R11 2 1
      142 JUMP                             ; [+1]
      143 LOADNIL                          R11
      144 SETTABLEKS                       R11 R10 K19 ["testId"]
      146 DUPTABLE                         R11 K26 [{"Button", "UISizeConstraint"}]
      147 GETUPVAL                         R12 6
      148 GETUPVAL                         R13 4
      149 GETTABLEKS                       R13 R13 K24 ["Button"]
      151 DUPTABLE                         R14 K30 [{"ref", "text", "variant", "size", "onActivated", "isDisabled", "testId"}]
      152 SETTABLEKS                       R1 R14 K14 ["ref"]
      154 GETTABLEKS                       R15 R0 K0 ["action"]
      156 GETTABLEKS                       R15 R15 K7 ["text"]
      158 SETTABLEKS                       R15 R14 K7 ["text"]
      160 GETTABLEKS                       R15 R0 K27 ["variant"]
      162 SETTABLEKS                       R15 R14 K27 ["variant"]
      164 GETUPVAL                         R15 4
      165 GETTABLEKS                       R15 R15 K31 ["Enums"]
      167 GETTABLEKS                       R15 R15 K32 ["InputSize"]
      169 GETTABLEKS                       R15 R15 K33 ["XSmall"]
      171 SETTABLEKS                       R15 R14 K28 ["size"]
      173 SETTABLEKS                       R6 R14 K11 ["onActivated"]
      175 GETTABLEKS                       R15 R0 K0 ["action"]
      177 GETTABLEKS                       R15 R15 K34 ["disabled"]
      179 SETTABLEKS                       R15 R14 K29 ["isDisabled"]
      181 GETTABLEKS                       R15 R0 K19 ["testId"]
      183 SETTABLEKS                       R15 R14 K19 ["testId"]
      185 CALL                             R12 2 1
      186 SETTABLEKS                       R12 R11 K24 ["Button"]
      188 GETUPVAL                         R12 6
      189 LOADK                            R13 K25 ["UISizeConstraint"]
      190 DUPTABLE                         R14 K36 [{"MaxSize"}]
      191 GETIMPORT                        R15 K39 [Vector2.new]
      193 JUMPIFNOT                        R7 ; [+3]
      194 GETTABLEKS                       R16 R0 K12 ["widthOverride"]
      196 JUMP                             ; [+1]
      197 LOADN                            R16 120
      198 LOADK                            R17 K40 [Infinity]
      199 CALL                             R15 2 1
      200 SETTABLEKS                       R15 R14 K35 ["MaxSize"]
      202 CALL                             R12 2 1
      203 SETTABLEKS                       R12 R11 K25 ["UISizeConstraint"]
      205 CALL                             R8 3 -1
      206 CLOSEUPVALS                      R4
      207 RETURN                           R8 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["primary"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["secondary"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["tertiary"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_11:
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
       52 LOADNIL                          R10
       53 LOADNIL                          R11
       54 LOADNIL                          R12
       55 LOADNIL                          R13
       56 GETUPVAL                         R14 5
       57 JUMPIFNOT                        R14 ; [+30]
       58 GETUPVAL                         R14 6
       59 GETTABLEKS                       R15 R0 K6 ["tertiaryAction"]
       61 GETTABLEKS                       R16 R0 K7 ["tertiaryActionVariant"]
       63 CALL                             R14 2 1
       64 MOVE                             R10 R14
       65 GETTABLEKS                       R14 R10 K8 ["isIsolated"]
       67 JUMPIFNOT                        R14 ; [+10]
       68 MOVE                             R14 R2
       69 CALL                             R14 0 1
       70 MOVE                             R13 R14
       71 MOVE                             R14 R2
       72 CALL                             R14 0 1
       73 MOVE                             R12 R14
       74 MOVE                             R14 R2
       75 CALL                             R14 0 1
       76 MOVE                             R11 R14
       77 JUMP                             ; [+19]
       78 MOVE                             R14 R2
       79 CALL                             R14 0 1
       80 MOVE                             R12 R14
       81 MOVE                             R14 R2
       82 CALL                             R14 0 1
       83 MOVE                             R11 R14
       84 MOVE                             R14 R2
       85 CALL                             R14 0 1
       86 MOVE                             R13 R14
       87 JUMP                             ; [+9]
       88 MOVE                             R14 R2
       89 CALL                             R14 0 1
       90 MOVE                             R12 R14
       91 MOVE                             R14 R2
       92 CALL                             R14 0 1
       93 MOVE                             R11 R14
       94 MOVE                             R14 R2
       95 CALL                             R14 0 1
       96 MOVE                             R13 R14
       97 GETUPVAL                         R14 7
       98 GETUPVAL                         R15 2
       99 GETTABLEKS                       R15 R15 K9 ["View"]
      101 DUPTABLE                         R16 K14 [{["tag"], ["onAbsoluteSizeChanged"], [3], ["testId"] = "--dialog-button-group"}]
      102 GETUPVAL                         R18 5
      103 JUMPIFNOT                        R18 ; [+15]
      104 NEWTABLE                         R17 4 0
      106 LOADB                            R18 1
      107 SETTABLEKS                       R18 R17 K15 ["row items-stretch gap-small size-full-0 auto-y"]
      109 GETTABLEKS                       R18 R10 K8 ["isIsolated"]
      111 SETTABLEKS                       R18 R17 K16 ["flex-x-between"]
      113 GETTABLEKS                       R19 R10 K8 ["isIsolated"]
      115 NOT                              R18 R19
      116 SETTABLEKS                       R18 R17 K17 ["align-x-right"]
      118 JUMP                             ; [+1]
      119 LOADK                            R17 K18 ["row align-x-right items-stretch gap-small size-full-0 auto-y"]
      120 SETTABLEKS                       R17 R16 K10 ["tag"]
      122 SETTABLEKS                       R6 R16 K11 ["onAbsoluteSizeChanged"]
      124 SETTABLEKS                       R1 R16 K0 ["LayoutOrder"]
      126 DUPTABLE                         R17 K22 [{"FooterContent", "Tertiary", "PrimaryAndSecondary"}]
      127 GETUPVAL                         R18 8
      128 JUMPIFNOT                        R18 ; [+13]
      129 GETTABLEKS                       R18 R0 K23 ["footerContent"]
      131 JUMPIFNOT                        R18 ; [+10]
      132 GETUPVAL                         R18 7
      133 GETUPVAL                         R19 2
      134 GETTABLEKS                       R19 R19 K9 ["View"]
      136 DUPTABLE                         R20 K25 [{[1], ["tag"] = "fill size-0-600"}]
      137 SETTABLEKS                       R12 R20 K0 ["LayoutOrder"]
      139 GETTABLEKS                       R21 R0 K23 ["footerContent"]
      141 CALL                             R18 3 1
      142 SETTABLEKS                       R18 R17 K19 ["FooterContent"]
      144 GETTABLEKS                       R19 R0 K6 ["tertiaryAction"]
      146 JUMPIFNOT                        R19 ; [+39]
      147 GETUPVAL                         R18 7
      148 GETUPVAL                         R19 9
      149 DUPTABLE                         R20 K31 [{["action"], ["variant"], ["measureRef"], ["widthOverride"], [5], ["testId"] = "--dialog-button-tertiary"}]
      150 GETTABLEKS                       R21 R0 K6 ["tertiaryAction"]
      152 SETTABLEKS                       R21 R20 K26 ["action"]
      154 GETUPVAL                         R22 5
      155 JUMPIFNOT                        R22 ; [+3]
      156 GETTABLEKS                       R21 R10 K27 ["variant"]
      158 JUMP                             ; [+12]
      159 GETUPVAL                         R22 10
      160 JUMPIFNOT                        R22 ; [+3]
      161 GETTABLEKS                       R21 R0 K7 ["tertiaryActionVariant"]
      163 JUMPIF                           R21 ; [+7]
      164 GETUPVAL                         R21 2
      165 GETTABLEKS                       R21 R21 K32 ["Enums"]
      167 GETTABLEKS                       R21 R21 K33 ["ButtonVariant"]
      169 GETTABLEKS                       R21 R21 K34 ["Standard"]
      171 SETTABLEKS                       R21 R20 K27 ["variant"]
      173 SETTABLEKS                       R9 R20 K28 ["measureRef"]
      175 JUMPIFNOT                        R4 ; [+3]
      176 GETTABLEKS                       R21 R4 K35 ["tertiary"]
      178 JUMP                             ; [+1]
      179 LOADNIL                          R21
      180 SETTABLEKS                       R21 R20 K29 ["widthOverride"]
      182 SETTABLEKS                       R13 R20 K0 ["LayoutOrder"]
      184 CALL                             R18 2 1
      185 JUMP                             ; [+1]
      186 LOADNIL                          R18
      187 SETTABLEKS                       R18 R17 K20 ["Tertiary"]
      189 GETUPVAL                         R18 7
      190 GETUPVAL                         R19 2
      191 GETTABLEKS                       R19 R19 K9 ["View"]
      193 DUPTABLE                         R20 K37 [{["tag"] = "row items-stretch gap-small auto-xy", [2], ["testId"]}]
      194 SETTABLEKS                       R11 R20 K0 ["LayoutOrder"]
      196 GETUPVAL                         R22 5
      197 JUMPIF                           R22 ; [+2]
      198 GETUPVAL                         R22 10
      199 JUMPIFNOT                        R22 ; [+2]
      200 LOADK                            R21 K38 ["--dialog-button-primary-secondary-group"]
      201 JUMP                             ; [+1]
      202 LOADNIL                          R21
      203 SETTABLEKS                       R21 R20 K12 ["testId"]
      205 DUPTABLE                         R21 K41 [{"Primary", "Secondary"}]
      206 GETTABLEKS                       R23 R0 K42 ["primaryAction"]
      208 JUMPIFNOT                        R23 ; [+31]
      209 GETUPVAL                         R22 7
      210 GETUPVAL                         R23 9
      211 DUPTABLE                         R24 K44 [{["action"], ["variant"], ["measureRef"], ["widthOverride"], [5], ["testId"] = "--dialog-button-primary"}]
      212 GETTABLEKS                       R25 R0 K42 ["primaryAction"]
      214 SETTABLEKS                       R25 R24 K26 ["action"]
      216 GETUPVAL                         R25 2
      217 GETTABLEKS                       R25 R25 K32 ["Enums"]
      219 GETTABLEKS                       R25 R25 K33 ["ButtonVariant"]
      221 GETTABLEKS                       R25 R25 K45 ["Emphasis"]
      223 SETTABLEKS                       R25 R24 K27 ["variant"]
      225 SETTABLEKS                       R7 R24 K28 ["measureRef"]
      227 JUMPIFNOT                        R4 ; [+3]
      228 GETTABLEKS                       R25 R4 K46 ["primary"]
      230 JUMP                             ; [+1]
      231 LOADNIL                          R25
      232 SETTABLEKS                       R25 R24 K29 ["widthOverride"]
      234 MOVE                             R25 R2
      235 CALL                             R25 0 1
      236 SETTABLEKS                       R25 R24 K0 ["LayoutOrder"]
      238 CALL                             R22 2 1
      239 JUMP                             ; [+1]
      240 LOADNIL                          R22
      241 SETTABLEKS                       R22 R21 K39 ["Primary"]
      243 GETTABLEKS                       R23 R0 K47 ["secondaryAction"]
      245 JUMPIFNOT                        R23 ; [+31]
      246 GETUPVAL                         R22 7
      247 GETUPVAL                         R23 9
      248 DUPTABLE                         R24 K49 [{["action"], ["variant"], ["measureRef"], ["widthOverride"], [5], ["testId"] = "--dialog-button-secondary"}]
      249 GETTABLEKS                       R25 R0 K47 ["secondaryAction"]
      251 SETTABLEKS                       R25 R24 K26 ["action"]
      253 GETUPVAL                         R25 2
      254 GETTABLEKS                       R25 R25 K32 ["Enums"]
      256 GETTABLEKS                       R25 R25 K33 ["ButtonVariant"]
      258 GETTABLEKS                       R25 R25 K34 ["Standard"]
      260 SETTABLEKS                       R25 R24 K27 ["variant"]
      262 SETTABLEKS                       R8 R24 K28 ["measureRef"]
      264 JUMPIFNOT                        R4 ; [+3]
      265 GETTABLEKS                       R25 R4 K50 ["secondary"]
      267 JUMP                             ; [+1]
      268 LOADNIL                          R25
      269 SETTABLEKS                       R25 R24 K29 ["widthOverride"]
      271 MOVE                             R25 R2
      272 CALL                             R25 0 1
      273 SETTABLEKS                       R25 R24 K0 ["LayoutOrder"]
      275 CALL                             R22 2 1
      276 JUMP                             ; [+1]
      277 LOADNIL                          R22
      278 SETTABLEKS                       R22 R21 K40 ["Secondary"]
      280 CALL                             R18 3 1
      281 SETTABLEKS                       R18 R17 K21 ["PrimaryAndSecondary"]
      283 CALL                             R14 3 -1
      284 RETURN                           R14 -1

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
       74 GETTABLEKS                       R12 R12 K20 ["getFFlagStudioFoundationDialogDeviceSimFixes"]
       76 CALL                             R11 1 1
       77 CALL                             R11 0 1
       78 GETIMPORT                        R12 K6 [require]
       80 GETTABLEKS                       R13 R0 K19 ["SharedFlags"]
       82 GETTABLEKS                       R13 R13 K21 ["getFFlagStudioFoundationDialogFooterContent"]
       84 CALL                             R12 1 1
       85 CALL                             R12 0 1
       86 GETIMPORT                        R13 K6 [require]
       88 GETTABLEKS                       R14 R0 K19 ["SharedFlags"]
       90 GETTABLEKS                       R14 R14 K22 ["getFFlagStudioDialogManagerTertiaryButtonVariant"]
       92 CALL                             R13 1 1
       93 CALL                             R13 0 1
       94 GETTABLEKS                       R14 R3 K23 ["Util"]
       96 GETTABLEKS                       R14 R14 K24 ["counter"]
       98 GETTABLEKS                       R15 R4 K25 ["createElement"]
      100 GETTABLEKS                       R16 R3 K26 ["UI"]
      102 GETTABLEKS                       R16 R16 K10 ["Hooks"]
      104 GETTABLEKS                       R16 R16 K27 ["useTooltip"]
      106 GETTABLEKS                       R17 R4 K28 ["memo"]
      108 DUPCLOSURE                       R18 K29 [PROTO_7]
      109 CAPTURE                          VAL R5
      110 CAPTURE                          VAL R16
      111 CAPTURE                          VAL R13
      112 CAPTURE                          VAL R4
      113 CAPTURE                          VAL R2
      114 CAPTURE                          VAL R8
      115 CAPTURE                          VAL R15
      116 CAPTURE                          VAL R11
      117 CALL                             R17 1 1
      118 DUPCLOSURE                       R18 K30 [PROTO_11]
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R14
      121 CAPTURE                          VAL R2
      122 CAPTURE                          VAL R10
      123 CAPTURE                          VAL R4
      124 CAPTURE                          VAL R13
      125 CAPTURE                          VAL R7
      126 CAPTURE                          VAL R15
      127 CAPTURE                          VAL R12
      128 CAPTURE                          VAL R17
      129 CAPTURE                          VAL R11
      130 GETTABLEKS                       R19 R4 K28 ["memo"]
      132 MOVE                             R20 R18
      133 CALL                             R19 1 -1
      134 RETURN                           R19 -1
