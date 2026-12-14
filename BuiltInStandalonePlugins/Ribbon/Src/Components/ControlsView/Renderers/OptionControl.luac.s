PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Setting"]
        3 JUMPIFNOT                        R1 ; [+15]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["SettingValue"]
        7 JUMPIFNOT                        R1 ; [+11]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["Select"]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K0 ["Setting"]
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K1 ["SettingValue"]
       17 MOVE                             R4 R0
       18 CALL                             R1 3 0
       19 GETUPVAL                         R1 0
       20 GETTABLEKS                       R1 R1 K3 ["OnSelect"]
       22 JUMPIFNOT                        R1 ; [+5]
       23 GETUPVAL                         R1 0
       24 GETTABLEKS                       R1 R1 K3 ["OnSelect"]
       26 GETUPVAL                         R2 0
       27 CALL                             R1 1 0
       28 GETUPVAL                         R1 2
       29 JUMPIFNOT                        R1 ; [+9]
       30 GETUPVAL                         R1 1
       31 GETTABLEKS                       R1 R1 K4 ["Activate"]
       33 GETUPVAL                         R2 2
       34 GETTABLEKS                       R2 R2 K5 ["Uri"]
       36 MOVE                             R3 R0
       37 CALL                             R1 2 0
       38 JUMP                             ; [+10]
       39 GETUPVAL                         R1 3
       40 JUMPIFNOT                        R1 ; [+8]
       41 GETUPVAL                         R1 1
       42 GETTABLEKS                       R1 R1 K4 ["Activate"]
       44 GETUPVAL                         R2 3
       45 GETTABLEKS                       R2 R2 K5 ["Uri"]
       47 MOVE                             R3 R0
       48 CALL                             R1 2 0
       49 GETUPVAL                         R1 1
       50 GETTABLEKS                       R1 R1 K6 ["CloseMenus"]
       52 CALL                             R1 0 0
       53 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["Item"]
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 GETTABLEKS                       R5 R2 K2 ["Action"]
       10 JUMPIFNOT                        R5 ; [+25]
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K3 ["toString"]
       14 GETTABLEKS                       R6 R2 K2 ["Action"]
       16 CALL                             R5 1 1
       17 GETTABLEKS                       R6 R0 K4 ["Items"]
       19 GETTABLEKS                       R6 R6 K5 ["Actions"]
       21 GETTABLE                         R3 R6 R5
       22 JUMPIF                           R3 ; [+13]
       23 GETTABLEKS                       R6 R0 K6 ["Warn"]
       25 LOADK                            R7 K7 ["Missing Action %* for Option with id %*"]
       26 MOVE                             R9 R5
       27 GETTABLEKS                       R10 R2 K8 ["Id"]
       29 NAMECALL                         R7 R7 K9 ["format"]
       31 CALL                             R7 3 1
       32 CALL                             R6 1 0
       33 LOADNIL                          R6
       34 CLOSEUPVALS                      R3
       35 RETURN                           R6 1
       36 GETTABLEKS                       R5 R2 K10 ["Setting"]
       38 JUMPIFNOT                        R5 ; [+25]
       39 GETUPVAL                         R5 1
       40 GETTABLEKS                       R5 R5 K3 ["toString"]
       42 GETTABLEKS                       R6 R2 K10 ["Setting"]
       44 CALL                             R5 1 1
       45 GETTABLEKS                       R6 R0 K4 ["Items"]
       47 GETTABLEKS                       R6 R6 K11 ["Settings"]
       49 GETTABLE                         R4 R6 R5
       50 JUMPIF                           R4 ; [+13]
       51 GETTABLEKS                       R6 R0 K6 ["Warn"]
       53 LOADK                            R7 K12 ["Missing Setting %* for Option with id %*"]
       54 MOVE                             R9 R5
       55 GETTABLEKS                       R10 R2 K8 ["Id"]
       57 NAMECALL                         R7 R7 K9 ["format"]
       59 CALL                             R7 3 1
       60 CALL                             R6 1 0
       61 LOADNIL                          R6
       62 CLOSEUPVALS                      R3
       63 RETURN                           R6 1
       64 MOVE                             R5 R3
       65 JUMPIF                           R5 ; [+3]
       66 MOVE                             R5 R4
       67 JUMPIF                           R5 ; [+1]
       68 GETUPVAL                         R5 2
       69 GETTABLEKS                       R6 R2 K13 ["SettingValue"]
       71 JUMPIF                           R6 ; [+13]
       72 JUMPIFNOT                        R4 ; [+11]
       73 GETTABLEKS                       R8 R4 K14 ["Value"]
       75 FASTCALL1                        TYPEOF R8 ; [+2]
       76 GETIMPORT                        R7 K16 [typeof]
       78 CALL                             R7 1 1
       79 JUMPIFNOTEQKS                    R7 K17 ["number"] ; [+4]
       81 GETTABLEKS                       R6 R4 K14 ["Value"]
       83 JUMP                             ; [+1]
       84 LOADN                            R6 0
       85 JUMPIFNOT                        R4 ; [+8]
       86 GETTABLEKS                       R8 R4 K18 ["Values"]
       88 JUMPIFNOT                        R8 ; [+5]
       89 GETTABLEKS                       R8 R4 K18 ["Values"]
       91 ADDK                             R9 R6 K19 [1]
       92 GETTABLE                         R7 R8 R9
       93 JUMP                             ; [+1]
       94 LOADNIL                          R7
       95 JUMPIFNOT                        R4 ; [+9]
       96 GETTABLEKS                       R9 R2 K20 ["ShowSettingOptions"]
       98 JUMPIFNOT                        R9 ; [+6]
       99 GETUPVAL                         R8 3
      100 MOVE                             R9 R4
      101 GETTABLEKS                       R10 R2 K21 ["Rows"]
      103 CALL                             R8 2 1
      104 JUMP                             ; [+1]
      105 LOADNIL                          R8
      106 GETTABLEKS                       R10 R2 K22 ["Children"]
      108 OR                               R9 R10 R8
      109 JUMPIFNOT                        R7 ; [+3]
      110 GETTABLEKS                       R10 R7 K23 ["Icon"]
      112 JUMP                             ; [+1]
      113 LOADNIL                          R10
      114 JUMPIFNOT                        R7 ; [+15]
      115 GETTABLEKS                       R12 R7 K2 ["Action"]
      117 JUMPIFNOT                        R12 ; [+12]
      118 GETTABLEKS                       R12 R0 K4 ["Items"]
      120 GETTABLEKS                       R12 R12 K5 ["Actions"]
      122 GETUPVAL                         R13 1
      123 GETTABLEKS                       R13 R13 K3 ["toString"]
      125 GETTABLEKS                       R14 R7 K2 ["Action"]
      127 CALL                             R13 1 1
      128 GETTABLE                         R11 R12 R13
      129 JUMP                             ; [+1]
      130 LOADNIL                          R11
      131 JUMPIFNOT                        R11 ; [+3]
      132 GETTABLEKS                       R12 R11 K23 ["Icon"]
      134 JUMP                             ; [+1]
      135 LOADNIL                          R12
      136 GETTABLEKS                       R14 R2 K24 ["TextOnly"]
      138 JUMPIFNOT                        R14 ; [+2]
      139 LOADNIL                          R13
      140 JUMP                             ; [+9]
      141 MOVE                             R13 R10
      142 JUMPIF                           R13 ; [+7]
      143 MOVE                             R13 R12
      144 JUMPIF                           R13 ; [+5]
      145 GETTABLEKS                       R13 R2 K23 ["Icon"]
      147 JUMPIF                           R13 ; [+2]
      148 GETTABLEKS                       R13 R5 K23 ["Icon"]
      150 GETTABLEKS                       R14 R5 K25 ["Enabled"]
      152 JUMPIF                           R14 ; [+4]
      153 MOVE                             R14 R11
      154 JUMPIFNOT                        R14 ; [+2]
      155 GETTABLEKS                       R14 R11 K25 ["Enabled"]
      157 GETUPVAL                         R15 4
      158 CALL                             R15 0 1
      159 JUMPIFNOT                        R15 ; [+5]
      160 GETTABLEKS                       R15 R2 K25 ["Enabled"]
      162 JUMPIFNOTEQKB                    R15 FALSE ; [+2]
      164 LOADB                            R14 0
      165 LOADNIL                          R15
      166 JUMPIFNOT                        R4 ; [+11]
      167 GETTABLEKS                       R17 R4 K14 ["Value"]
      169 FASTCALL1                        TYPEOF R17 ; [+2]
      170 GETIMPORT                        R16 K16 [typeof]
      172 CALL                             R16 1 1
      173 JUMPIFNOTEQKS                    R16 K26 ["boolean"] ; [+4]
      175 GETTABLEKS                       R15 R4 K14 ["Value"]
      177 JUMP                             ; [+20]
      178 JUMPIFNOT                        R4 ; [+12]
      179 GETTABLEKS                       R16 R2 K13 ["SettingValue"]
      181 JUMPIFNOT                        R16 ; [+9]
      182 GETTABLEKS                       R16 R4 K14 ["Value"]
      184 GETTABLEKS                       R17 R2 K13 ["SettingValue"]
      186 JUMPIFEQ                         R16 R17 ; [+2]
      188 LOADB                            R15 0 +1
      189 LOADB                            R15 1
      190 JUMP                             ; [+7]
      191 GETTABLEKS                       R16 R2 K27 ["Selected"]
      193 JUMPIFNOT                        R16 ; [+3]
      194 GETTABLEKS                       R15 R2 K27 ["Selected"]
      196 JUMP                             ; [+1]
      197 LOADB                            R15 0
      198 LOADNIL                          R16
      199 JUMPIFNOT                        R3 ; [+3]
      200 GETTABLEKS                       R16 R3 K28 ["Checked"]
      202 JUMP                             ; [+15]
      203 JUMPIFNOT                        R11 ; [+3]
      204 GETTABLEKS                       R16 R11 K28 ["Checked"]
      206 JUMP                             ; [+11]
      207 GETUPVAL                         R17 4
      208 CALL                             R17 0 1
      209 JUMPIFNOT                        R17 ; [+7]
      210 GETTABLEKS                       R17 R2 K28 ["Checked"]
      212 JUMPIFEQKB                       R17 TRUE ; [+2]
      214 LOADB                            R16 0 +1
      215 LOADB                            R16 1
      216 JUMP                             ; [+1]
      217 LOADB                            R16 0
      218 LOADNIL                          R17
      219 JUMPIFNOT                        R11 ; [+9]
      220 GETTABLEKS                       R18 R11 K29 ["Visible"]
      222 JUMPIFEQKNIL                     R18 ; [+4]
      224 GETTABLEKS                       R17 R11 K29 ["Visible"]
      226 JUMP                             ; [+11]
      227 LOADB                            R17 1
      228 JUMP                             ; [+9]
      229 JUMPIFNOT                        R5 ; [+8]
      230 GETTABLEKS                       R18 R5 K29 ["Visible"]
      232 JUMPIFEQKNIL                     R18 ; [+4]
      234 GETTABLEKS                       R17 R5 K29 ["Visible"]
      236 JUMP                             ; [+1]
      237 LOADB                            R17 1
      238 JUMPIFNOT                        R3 ; [+3]
      239 GETTABLEKS                       R18 R3 K30 ["Checkable"]
      241 JUMP                             ; [+11]
      242 JUMPIFNOT                        R11 ; [+3]
      243 GETTABLEKS                       R18 R11 K30 ["Checkable"]
      245 JUMP                             ; [+7]
      246 GETUPVAL                         R19 4
      247 CALL                             R19 0 1
      248 JUMPIFNOT                        R19 ; [+3]
      249 GETTABLEKS                       R18 R2 K30 ["Checkable"]
      251 JUMP                             ; [+1]
      252 LOADNIL                          R18
      253 GETUPVAL                         R19 5
      254 GETUPVAL                         R20 6
      255 DUPTABLE                         R21 K43 [{"OnSelect", "Children", "Disabled", "Selected", "Visible", "Checkable", "Checked", "Id", "Icon", "LayoutOrder", "MenuView", "Size", "Text", "SecondaryText", "IsHeaderItem", "Tooltip", "TooltipTitle", "WidgetUri", "ReserveCheckmarkSpace"}]
      256 NEWCLOSURE                       R22 P0
      257 CAPTURE                          VAL R2
      258 CAPTURE                          VAL R0
      259 CAPTURE                          REF R3
      260 CAPTURE                          VAL R11
      261 SETTABLEKS                       R22 R21 K31 ["OnSelect"]
      263 SETTABLEKS                       R9 R21 K22 ["Children"]
      265 NOT                              R22 R14
      266 SETTABLEKS                       R22 R21 K32 ["Disabled"]
      268 SETTABLEKS                       R15 R21 K27 ["Selected"]
      270 SETTABLEKS                       R17 R21 K29 ["Visible"]
      272 SETTABLEKS                       R18 R21 K30 ["Checkable"]
      274 SETTABLEKS                       R16 R21 K28 ["Checked"]
      276 GETTABLEKS                       R22 R2 K8 ["Id"]
      278 SETTABLEKS                       R22 R21 K8 ["Id"]
      280 SETTABLEKS                       R13 R21 K23 ["Icon"]
      282 GETTABLEKS                       R22 R0 K33 ["LayoutOrder"]
      284 SETTABLEKS                       R22 R21 K33 ["LayoutOrder"]
      286 GETTABLEKS                       R22 R0 K34 ["MenuView"]
      288 SETTABLEKS                       R22 R21 K34 ["MenuView"]
      290 GETTABLEKS                       R22 R2 K35 ["Size"]
      292 SETTABLEKS                       R22 R21 K35 ["Size"]
      294 GETUPVAL                         R22 7
      295 MOVE                             R23 R1
      296 LOADK                            R24 K36 ["Text"]
      297 MOVE                             R25 R7
      298 MOVE                             R26 R2
      299 MOVE                             R27 R5
      300 CALL                             R22 5 1
      301 SETTABLEKS                       R22 R21 K36 ["Text"]
      303 GETUPVAL                         R23 4
      304 CALL                             R23 0 1
      305 JUMPIFNOT                        R23 ; [+3]
      306 GETTABLEKS                       R22 R2 K37 ["SecondaryText"]
      308 JUMP                             ; [+1]
      309 LOADNIL                          R22
      310 SETTABLEKS                       R22 R21 K37 ["SecondaryText"]
      312 GETUPVAL                         R23 4
      313 CALL                             R23 0 1
      314 JUMPIFNOT                        R23 ; [+3]
      315 GETTABLEKS                       R22 R2 K38 ["IsHeaderItem"]
      317 JUMP                             ; [+1]
      318 LOADNIL                          R22
      319 SETTABLEKS                       R22 R21 K38 ["IsHeaderItem"]
      321 GETUPVAL                         R22 7
      322 MOVE                             R23 R1
      323 LOADK                            R24 K39 ["Tooltip"]
      324 MOVE                             R25 R7
      325 MOVE                             R26 R2
      326 MOVE                             R27 R5
      327 CALL                             R22 5 1
      328 SETTABLEKS                       R22 R21 K39 ["Tooltip"]
      330 GETUPVAL                         R23 4
      331 CALL                             R23 0 1
      332 JUMPIFNOT                        R23 ; [+3]
      333 GETTABLEKS                       R22 R2 K40 ["TooltipTitle"]
      335 JUMP                             ; [+1]
      336 LOADNIL                          R22
      337 SETTABLEKS                       R22 R21 K40 ["TooltipTitle"]
      339 GETTABLEKS                       R22 R0 K41 ["WidgetUri"]
      341 SETTABLEKS                       R22 R21 K41 ["WidgetUri"]
      343 GETTABLEKS                       R22 R2 K42 ["ReserveCheckmarkSpace"]
      345 SETTABLEKS                       R22 R21 K42 ["ReserveCheckmarkSpace"]
      347 CALL                             R19 2 -1
      348 CLOSEUPVALS                      R3
      349 RETURN                           R19 -1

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
       18 GETTABLEKS                       R4 R0 K6 ["Packages"]
       20 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K10 ["Util"]
       25 GETTABLEKS                       R4 R4 K11 ["StudioUri"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R0 K12 ["Src"]
       31 GETTABLEKS                       R6 R6 K13 ["Components"]
       33 GETTABLEKS                       R6 R6 K14 ["MenuItem"]
       35 CALL                             R5 1 1
       36 GETIMPORT                        R6 K5 [require]
       38 GETTABLEKS                       R7 R0 K12 ["Src"]
       40 GETTABLEKS                       R7 R7 K15 ["SharedFlags"]
       42 GETTABLEKS                       R7 R7 K16 ["getFFlagRibbonMenuInMenuTooltips"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K12 ["Src"]
       49 GETTABLEKS                       R8 R8 K13 ["Components"]
       51 GETTABLEKS                       R8 R8 K17 ["ControlsView"]
       53 GETTABLEKS                       R8 R8 K18 ["getLocalizedField"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K12 ["Src"]
       60 GETTABLEKS                       R9 R9 K13 ["Components"]
       62 GETTABLEKS                       R9 R9 K17 ["ControlsView"]
       64 GETTABLEKS                       R9 R9 K19 ["getSettingEnumOptions"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K6 ["Packages"]
       71 GETTABLEKS                       R10 R10 K20 ["Framework"]
       73 CALL                             R9 1 1
       74 GETTABLEKS                       R10 R9 K21 ["ContextServices"]
       76 GETTABLEKS                       R11 R10 K22 ["Localization"]
       78 GETIMPORT                        R12 K5 [require]
       80 GETTABLEKS                       R13 R0 K12 ["Src"]
       82 GETTABLEKS                       R13 R13 K13 ["Components"]
       84 GETTABLEKS                       R13 R13 K17 ["ControlsView"]
       86 GETTABLEKS                       R13 R13 K23 ["ControlProps"]
       88 CALL                             R12 1 1
       89 GETIMPORT                        R13 K5 [require]
       91 GETTABLEKS                       R14 R0 K12 ["Src"]
       93 GETTABLEKS                       R14 R14 K24 ["Types"]
       95 CALL                             R13 1 1
       96 DUPTABLE                         R14 K30 [{["Enabled"] = True, ["Icon"] = , ["Visible"] = True}]
       97 DUPCLOSURE                       R15 K31 [PROTO_1]
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R4
      100 CAPTURE                          VAL R14
      101 CAPTURE                          VAL R8
      102 CAPTURE                          VAL R6
      103 CAPTURE                          VAL R2
      104 CAPTURE                          VAL R5
      105 CAPTURE                          VAL R7
      106 RETURN                           R15 1
