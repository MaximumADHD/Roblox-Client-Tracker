PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Items"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["child"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["WidgetUri"]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["Id"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_3:
        0 GETIMPORT                        R2 K1 [game]
        2 LOADK                            R4 K2 ["RibbonSystemMenuInteractionTelemetry"]
        3 NAMECALL                         R2 R2 K3 ["GetFastFlag"]
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+9]
        7 GETUPVAL                         R2 0
        8 MOVE                             R4 R0
        9 MOVE                             R5 R1
       10 JUMPIF                           R5 ; [+1]
       11 GETUPVAL                         R5 1
       12 NAMECALL                         R2 R2 K4 ["ActivateAsync"]
       14 CALL                             R2 3 0
       15 JUMP                             ; [+6]
       16 GETUPVAL                         R2 0
       17 MOVE                             R4 R0
       18 GETUPVAL                         R5 1
       19 NAMECALL                         R2 R2 K4 ["ActivateAsync"]
       21 CALL                             R2 3 0
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K5 ["OnClose"]
       25 CALL                             R2 0 0
       26 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["RibbonSystemMenuInteractionTelemetry"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+12]
        7 GETUPVAL                         R0 0
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K4 ["Items"]
       11 GETUPVAL                         R2 2
       12 GETUPVAL                         R3 3
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K5 ["Id"]
       16 GETUPVAL                         R5 4
       17 CALL                             R0 5 -1
       18 RETURN                           R0 -1
       19 GETUPVAL                         R0 0
       20 GETUPVAL                         R1 1
       21 GETTABLEKS                       R1 R1 K4 ["Items"]
       23 GETUPVAL                         R2 2
       24 GETUPVAL                         R3 3
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K5 ["Id"]
       28 CALL                             R0 4 -1
       29 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnToggle"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Id"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hover"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+8]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["OnHover"]
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K2 ["Id"]
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+13]
        4 GETTABLEKS                       R1 R0 K1 ["GuiState"]
        6 GETIMPORT                        R2 K4 [Enum.GuiState.Hover]
        8 JUMPIFEQ                         R1 R2 ; [+7]
       10 GETTABLEKS                       R1 R0 K1 ["GuiState"]
       12 GETIMPORT                        R2 K6 [Enum.GuiState.Press]
       14 JUMPIFNOTEQ                      R1 R2 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K7 ["OnClose"]
       20 CALL                             R1 0 0
       21 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["Definition"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useRef"]
        5 LOADNIL                          R3
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["useMemo"]
       10 NEWCLOSURE                       R4 P0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R1
       13 NEWTABLE                         R5 0 1
       15 GETTABLEKS                       R6 R1 K3 ["Items"]
       17 SETLIST                          R5 R6 1 [1]
       19 CALL                             R3 2 1
       20 GETUPVAL                         R4 2
       21 MOVE                             R5 R3
       22 CALL                             R4 1 1
       23 GETUPVAL                         R5 3
       24 GETTABLEKS                       R5 R5 K4 ["use"]
       26 CALL                             R5 0 1
       27 NAMECALL                         R5 R5 K5 ["get"]
       29 CALL                             R5 1 1
       30 GETUPVAL                         R7 4
       31 CALL                             R7 0 1
       32 JUMPIFNOT                        R7 ; [+12]
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K2 ["useMemo"]
       36 NEWCLOSURE                       R7 P1
       37 CAPTURE                          VAL R5
       38 NEWTABLE                         R8 0 1
       40 MOVE                             R9 R5
       41 SETLIST                          R8 R9 1 [1]
       43 CALL                             R6 2 1
       44 JUMP                             ; [+4]
       45 LOADK                            R8 K6 ["Actions"]
       46 NAMECALL                         R6 R5 K7 ["GetPluginComponent"]
       48 CALL                             R6 2 1
       49 GETUPVAL                         R7 0
       50 GETTABLEKS                       R7 R7 K2 ["useMemo"]
       52 NEWCLOSURE                       R8 P2
       53 CAPTURE                          UPVAL U5
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R1
       56 NEWTABLE                         R9 0 2
       58 GETTABLEKS                       R10 R0 K8 ["WidgetUri"]
       60 GETTABLEKS                       R11 R1 K9 ["Id"]
       62 SETLIST                          R9 R10 2 [1]
       64 CALL                             R7 2 1
       65 GETUPVAL                         R8 0
       66 GETTABLEKS                       R8 R8 K10 ["useCallback"]
       68 NEWCLOSURE                       R9 P3
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R7
       71 CAPTURE                          VAL R0
       72 NEWTABLE                         R10 0 3
       74 MOVE                             R11 R6
       75 MOVE                             R12 R7
       76 GETTABLEKS                       R13 R0 K11 ["OnClose"]
       78 SETLIST                          R10 R11 3 [1]
       80 CALL                             R8 2 1
       81 GETUPVAL                         R9 0
       82 GETTABLEKS                       R9 R9 K2 ["useMemo"]
       84 NEWCLOSURE                       R10 P4
       85 CAPTURE                          UPVAL U6
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R8
       89 CAPTURE                          VAL R7
       90 NEWTABLE                         R11 0 5
       92 GETTABLEKS                       R12 R1 K3 ["Items"]
       94 MOVE                             R13 R4
       95 MOVE                             R14 R8
       96 GETTABLEKS                       R15 R1 K9 ["Id"]
       98 MOVE                             R16 R7
       99 SETLIST                          R11 R12 5 [1]
      101 CALL                             R9 2 1
      102 GETUPVAL                         R10 0
      103 GETTABLEKS                       R10 R10 K10 ["useCallback"]
      105 NEWCLOSURE                       R11 P5
      106 CAPTURE                          VAL R0
      107 CAPTURE                          VAL R1
      108 NEWTABLE                         R12 0 2
      110 GETTABLEKS                       R13 R0 K12 ["OnToggle"]
      112 GETTABLEKS                       R14 R1 K9 ["Id"]
      114 SETLIST                          R12 R13 2 [1]
      116 CALL                             R10 2 1
      117 GETUPVAL                         R11 0
      118 GETTABLEKS                       R11 R11 K10 ["useCallback"]
      120 NEWCLOSURE                       R12 P6
      121 CAPTURE                          UPVAL U7
      122 CAPTURE                          VAL R0
      123 CAPTURE                          VAL R1
      124 NEWTABLE                         R13 0 2
      126 GETTABLEKS                       R14 R0 K13 ["OnHover"]
      128 GETTABLEKS                       R15 R1 K9 ["Id"]
      130 SETLIST                          R13 R14 2 [1]
      132 CALL                             R11 2 1
      133 GETUPVAL                         R12 0
      134 GETTABLEKS                       R12 R12 K10 ["useCallback"]
      136 NEWCLOSURE                       R13 P7
      137 CAPTURE                          VAL R2
      138 CAPTURE                          VAL R0
      139 NEWTABLE                         R14 0 1
      141 GETTABLEKS                       R15 R0 K11 ["OnClose"]
      143 SETLIST                          R14 R15 1 [1]
      145 CALL                             R12 2 1
      146 LENGTH                           R13 R9
      147 JUMPIFNOTEQKN                    R13 K14 [0] ; [+3]
      149 LOADNIL                          R13
      150 RETURN                           R13 1
      151 GETTABLEKS                       R14 R1 K9 ["Id"]
      153 JUMPIFNOTEQKS                    R14 K15 ["AppMenu"] ; [+33]
      155 GETUPVAL                         R13 0
      156 GETTABLEKS                       R13 R13 K16 ["createElement"]
      158 GETUPVAL                         R14 8
      159 DUPTABLE                         R15 K22 [{"ref", "icon", "size", "variant", "onActivated"}]
      160 GETUPVAL                         R17 9
      161 CALL                             R17 0 1
      162 JUMPIFNOT                        R17 ; [+2]
      163 MOVE                             R16 R2
      164 JUMP                             ; [+1]
      165 LOADNIL                          R16
      166 SETTABLEKS                       R16 R15 K17 ["ref"]
      168 GETUPVAL                         R16 10
      169 GETTABLEKS                       R16 R16 K23 ["Studio"]
      171 SETTABLEKS                       R16 R15 K18 ["icon"]
      173 GETUPVAL                         R16 11
      174 GETTABLEKS                       R16 R16 K24 ["XSmall"]
      176 SETTABLEKS                       R16 R15 K19 ["size"]
      178 GETUPVAL                         R16 12
      179 GETTABLEKS                       R16 R16 K25 ["Utility"]
      181 SETTABLEKS                       R16 R15 K20 ["variant"]
      183 SETTABLEKS                       R10 R15 K21 ["onActivated"]
      185 CALL                             R13 2 1
      186 JUMP                             ; [+30]
      187 GETUPVAL                         R13 0
      188 GETTABLEKS                       R13 R13 K16 ["createElement"]
      190 GETUPVAL                         R14 13
      191 DUPTABLE                         R15 K27 [{"ref", "text", "size", "variant", "onActivated"}]
      192 GETUPVAL                         R17 9
      193 CALL                             R17 0 1
      194 JUMPIFNOT                        R17 ; [+2]
      195 MOVE                             R16 R2
      196 JUMP                             ; [+1]
      197 LOADNIL                          R16
      198 SETTABLEKS                       R16 R15 K17 ["ref"]
      200 GETTABLEKS                       R16 R1 K28 ["Title"]
      202 SETTABLEKS                       R16 R15 K26 ["text"]
      204 GETUPVAL                         R16 11
      205 GETTABLEKS                       R16 R16 K24 ["XSmall"]
      207 SETTABLEKS                       R16 R15 K19 ["size"]
      209 GETUPVAL                         R16 12
      210 GETTABLEKS                       R16 R16 K25 ["Utility"]
      212 SETTABLEKS                       R16 R15 K20 ["variant"]
      214 SETTABLEKS                       R10 R15 K21 ["onActivated"]
      216 CALL                             R13 2 1
      217 GETUPVAL                         R14 0
      218 GETTABLEKS                       R14 R14 K16 ["createElement"]
      220 GETUPVAL                         R15 14
      221 DUPTABLE                         R16 K37 [{"isOpen", "keepMounted", "items", "size", "maxHeight", "side", "align", "LayoutOrder", "onPressedOutside", "onActivated"}]
      222 GETTABLEKS                       R17 R0 K38 ["IsOpen"]
      224 SETTABLEKS                       R17 R16 K29 ["isOpen"]
      226 GETUPVAL                         R18 4
      227 CALL                             R18 0 1
      228 JUMPIFNOT                        R18 ; [+2]
      229 LOADB                            R17 1
      230 JUMP                             ; [+1]
      231 LOADNIL                          R17
      232 SETTABLEKS                       R17 R16 K30 ["keepMounted"]
      234 SETTABLEKS                       R9 R16 K31 ["items"]
      236 GETUPVAL                         R17 11
      237 GETTABLEKS                       R17 R17 K24 ["XSmall"]
      239 SETTABLEKS                       R17 R16 K19 ["size"]
      241 GETIMPORT                        R18 K40 [game]
      243 LOADK                            R20 K41 ["RibbonSystemMenuMaxHeight"]
      244 NAMECALL                         R18 R18 K42 ["GetFastFlag"]
      246 CALL                             R18 2 1
      247 JUMPIFNOT                        R18 ; [+2]
      248 LOADN                            R17 600
      249 JUMP                             ; [+1]
      250 LOADNIL                          R17
      251 SETTABLEKS                       R17 R16 K32 ["maxHeight"]
      253 GETUPVAL                         R17 15
      254 GETTABLEKS                       R17 R17 K43 ["Bottom"]
      256 SETTABLEKS                       R17 R16 K33 ["side"]
      258 GETUPVAL                         R17 16
      259 GETTABLEKS                       R17 R17 K44 ["Start"]
      261 SETTABLEKS                       R17 R16 K34 ["align"]
      263 GETTABLEKS                       R17 R0 K35 ["LayoutOrder"]
      265 SETTABLEKS                       R17 R16 K35 ["LayoutOrder"]
      267 GETUPVAL                         R18 9
      268 CALL                             R18 0 1
      269 JUMPIFNOT                        R18 ; [+2]
      270 MOVE                             R17 R12
      271 JUMP                             ; [+2]
      272 GETTABLEKS                       R17 R0 K11 ["OnClose"]
      274 SETTABLEKS                       R17 R16 K36 ["onPressedOutside"]
      276 GETTABLEKS                       R17 R0 K11 ["OnClose"]
      278 SETTABLEKS                       R17 R16 K21 ["onActivated"]
      280 DUPTABLE                         R17 K46 [{"Trigger"}]
      281 GETUPVAL                         R18 0
      282 GETTABLEKS                       R18 R18 K16 ["createElement"]
      284 GETUPVAL                         R19 17
      285 DUPTABLE                         R20 K50 [{["tag"] = "auto-xy", ["onStateChanged"]}]
      286 SETTABLEKS                       R11 R20 K49 ["onStateChanged"]
      288 DUPTABLE                         R21 K52 [{"Button"}]
      289 SETTABLEKS                       R13 R21 K51 ["Button"]
      291 CALL                             R18 3 1
      292 SETTABLEKS                       R18 R17 K45 ["Trigger"]
      294 CALL                             R14 3 -1
      295 RETURN                           R14 -1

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
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Button"]
       23 GETTABLEKS                       R4 R2 K10 ["IconButton"]
       25 GETTABLEKS                       R5 R2 K11 ["Menu"]
       27 GETTABLEKS                       R6 R2 K12 ["View"]
       29 GETTABLEKS                       R7 R2 K13 ["Enums"]
       31 GETTABLEKS                       R7 R7 K14 ["ButtonVariant"]
       33 GETTABLEKS                       R8 R2 K13 ["Enums"]
       35 GETTABLEKS                       R8 R8 K15 ["ControlState"]
       37 GETTABLEKS                       R9 R2 K13 ["Enums"]
       39 GETTABLEKS                       R9 R9 K16 ["IconName"]
       41 GETTABLEKS                       R10 R2 K13 ["Enums"]
       43 GETTABLEKS                       R10 R10 K17 ["InputSize"]
       45 GETTABLEKS                       R11 R2 K13 ["Enums"]
       47 GETTABLEKS                       R11 R11 K18 ["PopoverAlign"]
       49 GETTABLEKS                       R12 R2 K13 ["Enums"]
       51 GETTABLEKS                       R12 R12 K19 ["PopoverSide"]
       53 GETIMPORT                        R13 K5 [require]
       55 GETTABLEKS                       R14 R0 K6 ["Packages"]
       57 GETTABLEKS                       R14 R14 K20 ["Framework"]
       59 CALL                             R13 1 1
       60 GETTABLEKS                       R14 R13 K21 ["ContextServices"]
       62 GETTABLEKS                       R14 R14 K22 ["Plugin"]
       64 GETIMPORT                        R15 K5 [require]
       66 GETTABLEKS                       R16 R0 K6 ["Packages"]
       68 GETTABLEKS                       R16 R16 K23 ["StudioFoundation"]
       70 CALL                             R15 1 1
       71 GETTABLEKS                       R16 R15 K24 ["Util"]
       73 GETTABLEKS                       R16 R16 K25 ["StudioUri"]
       75 GETIMPORT                        R17 K5 [require]
       77 GETTABLEKS                       R18 R0 K26 ["Src"]
       79 GETTABLEKS                       R18 R18 K27 ["Hooks"]
       81 GETTABLEKS                       R18 R18 K28 ["useControls"]
       83 CALL                             R17 1 1
       84 GETIMPORT                        R18 K5 [require]
       86 GETTABLEKS                       R19 R0 K26 ["Src"]
       88 GETTABLEKS                       R19 R19 K29 ["SharedFlags"]
       90 GETTABLEKS                       R19 R19 K30 ["getFFlagRibbonSystemMenuFixes"]
       92 CALL                             R18 1 1
       93 GETIMPORT                        R19 K5 [require]
       95 GETTABLEKS                       R20 R0 K26 ["Src"]
       97 GETTABLEKS                       R20 R20 K29 ["SharedFlags"]
       99 GETTABLEKS                       R20 R20 K31 ["getFFlagRibbonSystemMenuStableCallbacks"]
      101 CALL                             R19 1 1
      102 GETIMPORT                        R20 K5 [require]
      104 GETTABLEKS                       R21 R0 K26 ["Src"]
      106 GETTABLEKS                       R21 R21 K24 ["Util"]
      108 GETTABLEKS                       R21 R21 K32 ["systemMenuEntriesToControls"]
      110 CALL                             R20 1 1
      111 GETIMPORT                        R21 K5 [require]
      113 GETTABLEKS                       R22 R0 K26 ["Src"]
      115 GETTABLEKS                       R22 R22 K24 ["Util"]
      117 GETTABLEKS                       R22 R22 K33 ["systemMenuEntriesToMenuItems"]
      119 CALL                             R21 1 1
      120 GETIMPORT                        R22 K35 [game]
      122 LOADK                            R24 K36 ["RibbonSystemMenuMaxHeight"]
      123 LOADB                            R25 0
      124 NAMECALL                         R22 R22 K37 ["DefineFastFlag"]
      126 CALL                             R22 3 0
      127 DUPCLOSURE                       R22 K38 [PROTO_8]
      128 CAPTURE                          VAL R1
      129 CAPTURE                          VAL R20
      130 CAPTURE                          VAL R17
      131 CAPTURE                          VAL R14
      132 CAPTURE                          VAL R19
      133 CAPTURE                          VAL R16
      134 CAPTURE                          VAL R21
      135 CAPTURE                          VAL R8
      136 CAPTURE                          VAL R4
      137 CAPTURE                          VAL R18
      138 CAPTURE                          VAL R9
      139 CAPTURE                          VAL R10
      140 CAPTURE                          VAL R7
      141 CAPTURE                          VAL R3
      142 CAPTURE                          VAL R5
      143 CAPTURE                          VAL R12
      144 CAPTURE                          VAL R11
      145 CAPTURE                          VAL R6
      146 RETURN                           R22 1
