PROTO_0:
        0 MOVE                             R3 R2
        1 LOADK                            R4 K0 ["hovered"]
        2 JUMPIF                           R0 ; [+3]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADK                            R5 K1 ["Hover"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R5
        7 CALL                             R3 2 0
        8 RETURN                           R0 0

PROTO_1:
        0 MOVE                             R3 R2
        1 LOADK                            R4 K0 ["hovered"]
        2 JUMPIF                           R0 ; [+3]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADK                            R5 K1 ["Hover"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R5
        7 CALL                             R3 2 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selection"]
        3 GETTABLEKS                       R0 R0 K1 ["get"]
        5 CALL                             R0 0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["numAllResults"]
        9 GETTABLEKS                       R1 R1 K1 ["get"]
       11 CALL                             R1 0 1
       12 LOADB                            R2 1
       13 JUMPIFEQKNIL                     R0 ; [+5]
       15 JUMPIFEQKN                       R1 K3 [1] ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K4 ["enabled"]
       22 GETUPVAL                         R4 2
       23 MOVE                             R5 R4
       24 LOADK                            R6 K5 ["hovered"]
       25 JUMPIF                           R2 ; [+3]
       26 JUMPIFNOT                        R3 ; [+2]
       27 LOADK                            R7 K6 ["Hover"]
       28 JUMP                             ; [+1]
       29 LOADNIL                          R7
       30 CALL                             R5 2 0
       31 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selection"]
        3 GETTABLEKS                       R0 R0 K1 ["get"]
        5 CALL                             R0 0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["numAllResults"]
        9 GETTABLEKS                       R1 R1 K1 ["get"]
       11 CALL                             R1 0 1
       12 LOADB                            R2 1
       13 JUMPIFEQKNIL                     R0 ; [+5]
       15 JUMPIFEQKN                       R1 K3 [1] ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K4 ["enabled"]
       22 GETUPVAL                         R4 2
       23 MOVE                             R5 R4
       24 LOADK                            R6 K5 ["hovered"]
       25 JUMPIF                           R2 ; [+3]
       26 JUMPIFNOT                        R3 ; [+2]
       27 LOADK                            R7 K6 ["Hover"]
       28 JUMP                             ; [+1]
       29 LOADNIL                          R7
       30 CALL                             R5 2 0
       31 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["WidgetBody"]
        2 LOADK                            R5 K1 ["ResultsLabel"]
        3 DUPTABLE                         R6 K6 [{"numResults", "resultString", "numResultFiles", "fileString"}]
        4 LOADK                            R7 K7 ["%*"]
        5 MOVE                             R9 R0
        6 NAMECALL                         R7 R7 K8 ["format"]
        8 CALL                             R7 2 1
        9 SETTABLEKS                       R7 R6 K2 ["numResults"]
       11 JUMPIFNOTEQKN                    R0 K9 [1] ; [+8]
       13 GETUPVAL                         R7 0
       14 LOADK                            R9 K1 ["ResultsLabel"]
       15 LOADK                            R10 K10 ["ResultString"]
       16 NAMECALL                         R7 R7 K11 ["getText"]
       18 CALL                             R7 3 1
       19 JUMP                             ; [+6]
       20 GETUPVAL                         R7 0
       21 LOADK                            R9 K1 ["ResultsLabel"]
       22 LOADK                            R10 K12 ["ResultStringPlural"]
       23 NAMECALL                         R7 R7 K11 ["getText"]
       25 CALL                             R7 3 1
       26 SETTABLEKS                       R7 R6 K3 ["resultString"]
       28 LOADK                            R7 K7 ["%*"]
       29 MOVE                             R9 R1
       30 NAMECALL                         R7 R7 K8 ["format"]
       32 CALL                             R7 2 1
       33 SETTABLEKS                       R7 R6 K4 ["numResultFiles"]
       35 JUMPIFNOTEQKN                    R1 K9 [1] ; [+8]
       37 GETUPVAL                         R7 0
       38 LOADK                            R9 K1 ["ResultsLabel"]
       39 LOADK                            R10 K13 ["FileString"]
       40 NAMECALL                         R7 R7 K11 ["getText"]
       42 CALL                             R7 3 1
       43 JUMP                             ; [+6]
       44 GETUPVAL                         R7 0
       45 LOADK                            R9 K1 ["ResultsLabel"]
       46 LOADK                            R10 K14 ["FileStringPlural"]
       47 NAMECALL                         R7 R7 K11 ["getText"]
       49 CALL                             R7 3 1
       50 SETTABLEKS                       R7 R6 K5 ["fileString"]
       52 NAMECALL                         R2 R2 K11 ["getText"]
       54 CALL                             R2 4 -1
       55 RETURN                           R2 -1

PROTO_5:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKN                    R1 K0 [1] ; [+5]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["disabledTransparency"]
        7 JUMPIF                           R2 ; [+1]
        8 LOADNIL                          R2
        9 RETURN                           R2 1

PROTO_6:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKN                    R1 K0 [1] ; [+5]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["disabledTransparency"]
        7 JUMPIF                           R2 ; [+1]
        8 LOADNIL                          R2
        9 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["useRef"]
        9 LOADNIL                          R4
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K1 ["useRef"]
       14 LOADNIL                          R5
       15 CALL                             R4 1 1
       16 GETUPVAL                         R5 3
       17 MOVE                             R6 R3
       18 CALL                             R5 1 1
       19 GETUPVAL                         R6 3
       20 MOVE                             R7 R4
       21 CALL                             R6 1 1
       22 GETUPVAL                         R7 4
       23 GETTABLEKS                       R7 R7 K2 ["useToggleState"]
       25 LOADB                            R8 0
       26 CALL                             R7 1 1
       27 GETUPVAL                         R8 4
       28 GETTABLEKS                       R8 R8 K2 ["useToggleState"]
       30 LOADB                            R9 0
       31 CALL                             R8 1 1
       32 GETUPVAL                         R9 2
       33 GETTABLEKS                       R9 R9 K3 ["useCallback"]
       35 NEWCLOSURE                       R10 P0
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R7
       38 CAPTURE                          VAL R5
       39 NEWTABLE                         R11 0 4
       41 GETTABLEKS                       R12 R0 K4 ["selection"]
       43 GETTABLEKS                       R13 R0 K5 ["numAllResults"]
       45 MOVE                             R14 R7
       46 MOVE                             R15 R5
       47 SETLIST                          R11 R12 4 [1]
       49 CALL                             R9 2 1
       50 GETUPVAL                         R10 2
       51 GETTABLEKS                       R10 R10 K3 ["useCallback"]
       53 NEWCLOSURE                       R11 P1
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R8
       56 CAPTURE                          VAL R6
       57 NEWTABLE                         R12 0 4
       59 GETTABLEKS                       R13 R0 K4 ["selection"]
       61 GETTABLEKS                       R14 R0 K5 ["numAllResults"]
       63 MOVE                             R15 R8
       64 MOVE                             R16 R6
       65 SETLIST                          R12 R13 4 [1]
       67 CALL                             R10 2 1
       68 GETUPVAL                         R11 5
       69 GETTABLEKS                       R11 R11 K6 ["useEffect"]
       71 GETTABLEKS                       R12 R0 K4 ["selection"]
       73 MOVE                             R13 R9
       74 NEWTABLE                         R14 0 1
       76 MOVE                             R15 R9
       77 SETLIST                          R14 R15 1 [1]
       79 CALL                             R11 3 0
       80 GETUPVAL                         R11 5
       81 GETTABLEKS                       R11 R11 K6 ["useEffect"]
       83 GETTABLEKS                       R12 R0 K4 ["selection"]
       85 MOVE                             R13 R10
       86 NEWTABLE                         R14 0 1
       88 MOVE                             R15 R10
       89 SETLIST                          R14 R15 1 [1]
       91 CALL                             R11 3 0
       92 GETUPVAL                         R11 6
       93 LOADK                            R12 K7 ["Frame"]
       94 NEWTABLE                         R13 8 0
       96 GETTABLEKS                       R14 R0 K8 ["ZIndex"]
       98 SETTABLEKS                       R14 R13 K8 ["ZIndex"]
      100 GETIMPORT                        R14 K11 [UDim2.fromOffset]
      102 LOADN                            R15 0
      103 GETUPVAL                         R16 7
      104 GETTABLEKS                       R16 R16 K12 ["searchBarHeight"]
      106 CALL                             R14 2 1
      107 SETTABLEKS                       R14 R13 K13 ["Size"]
      109 GETTABLEKS                       R14 R0 K14 ["Visible"]
      111 SETTABLEKS                       R14 R13 K14 ["Visible"]
      113 GETUPVAL                         R14 2
      114 GETTABLEKS                       R14 R14 K15 ["Change"]
      116 GETTABLEKS                       R14 R14 K16 ["AbsoluteSize"]
      118 GETTABLEKS                       R15 R0 K17 ["onSizeChanged"]
      120 SETTABLE                         R15 R13 R14
      121 GETUPVAL                         R14 2
      122 GETTABLEKS                       R14 R14 K18 ["Tag"]
      124 LOADK                            R15 K19 ["X-FitX X-Row X-Middle X-Left FindReplaceAll-NavigationControls data-testid=NavigationControlsFrame"]
      125 SETTABLE                         R15 R13 R14
      126 DUPTABLE                         R14 K23 [{"ResultsLabel", "FindPreviousButton", "FindNextButton"}]
      127 GETUPVAL                         R15 6
      128 LOADK                            R16 K24 ["TextLabel"]
      129 NEWTABLE                         R17 4 0
      131 MOVE                             R18 R2
      132 CALL                             R18 0 1
      133 SETTABLEKS                       R18 R17 K25 ["LayoutOrder"]
      135 GETUPVAL                         R18 8
      136 NEWCLOSURE                       R19 P2
      137 CAPTURE                          VAL R1
      138 GETTABLEKS                       R20 R0 K5 ["numAllResults"]
      140 GETTABLEKS                       R20 R20 K26 ["getBinding"]
      142 CALL                             R20 0 1
      143 GETTABLEKS                       R21 R0 K27 ["numAllScripts"]
      145 GETTABLEKS                       R21 R21 K26 ["getBinding"]
      147 CALL                             R21 0 -1
      148 CALL                             R18 -1 1
      149 SETTABLEKS                       R18 R17 K28 ["Text"]
      151 GETUPVAL                         R18 2
      152 GETTABLEKS                       R18 R18 K18 ["Tag"]
      154 LOADK                            R19 K29 ["X-FitX"]
      155 SETTABLE                         R19 R17 R18
      156 CALL                             R15 2 1
      157 SETTABLEKS                       R15 R14 K20 ["ResultsLabel"]
      159 GETUPVAL                         R15 6
      160 LOADK                            R16 K30 ["ImageButton"]
      161 NEWTABLE                         R17 8 0
      163 MOVE                             R18 R2
      164 CALL                             R18 0 1
      165 SETTABLEKS                       R18 R17 K25 ["LayoutOrder"]
      167 GETUPVAL                         R18 2
      168 GETTABLEKS                       R18 R18 K31 ["Event"]
      170 GETTABLEKS                       R18 R18 K32 ["MouseEnter"]
      172 GETTABLEKS                       R19 R8 K33 ["enable"]
      174 SETTABLE                         R19 R17 R18
      175 GETUPVAL                         R18 2
      176 GETTABLEKS                       R18 R18 K31 ["Event"]
      178 GETTABLEKS                       R18 R18 K34 ["MouseLeave"]
      180 GETTABLEKS                       R19 R8 K35 ["disable"]
      182 SETTABLE                         R19 R17 R18
      183 GETUPVAL                         R18 2
      184 GETTABLEKS                       R18 R18 K31 ["Event"]
      186 GETTABLEKS                       R18 R18 K36 ["MouseButton1Click"]
      188 GETTABLEKS                       R19 R0 K37 ["onFindPreviousClicked"]
      190 SETTABLE                         R19 R17 R18
      191 GETUPVAL                         R18 2
      192 GETTABLEKS                       R18 R18 K18 ["Tag"]
      194 LOADK                            R19 K38 ["data-testid=FindPreviousButton"]
      195 SETTABLE                         R19 R17 R18
      196 SETTABLEKS                       R4 R17 K39 ["ref"]
      198 DUPTABLE                         R18 K41 [{"Icon"}]
      199 GETUPVAL                         R19 6
      200 LOADK                            R20 K42 ["ImageLabel"]
      201 NEWTABLE                         R21 2 0
      203 GETUPVAL                         R22 8
      204 DUPCLOSURE                       R23 K43 [PROTO_5]
      205 CAPTURE                          UPVAL U7
      206 GETTABLEKS                       R24 R0 K4 ["selection"]
      208 GETTABLEKS                       R24 R24 K26 ["getBinding"]
      210 CALL                             R24 0 1
      211 GETTABLEKS                       R25 R0 K5 ["numAllResults"]
      213 GETTABLEKS                       R25 R25 K26 ["getBinding"]
      215 CALL                             R25 0 -1
      216 CALL                             R22 -1 1
      217 SETTABLEKS                       R22 R21 K44 ["ImageTransparency"]
      219 GETUPVAL                         R22 2
      220 GETTABLEKS                       R22 R22 K18 ["Tag"]
      222 LOADK                            R23 K45 ["X-AnchorCenter FindReplaceAll-Icon FindReplaceAll-Content-Standard FindReplaceAll-BG-Input FindPreviousIcon"]
      223 SETTABLE                         R23 R21 R22
      224 CALL                             R19 2 1
      225 SETTABLEKS                       R19 R18 K40 ["Icon"]
      227 CALL                             R15 3 1
      228 SETTABLEKS                       R15 R14 K21 ["FindPreviousButton"]
      230 GETUPVAL                         R15 6
      231 LOADK                            R16 K30 ["ImageButton"]
      232 NEWTABLE                         R17 8 0
      234 MOVE                             R18 R2
      235 CALL                             R18 0 1
      236 SETTABLEKS                       R18 R17 K25 ["LayoutOrder"]
      238 GETUPVAL                         R18 2
      239 GETTABLEKS                       R18 R18 K31 ["Event"]
      241 GETTABLEKS                       R18 R18 K32 ["MouseEnter"]
      243 GETTABLEKS                       R19 R7 K33 ["enable"]
      245 SETTABLE                         R19 R17 R18
      246 GETUPVAL                         R18 2
      247 GETTABLEKS                       R18 R18 K31 ["Event"]
      249 GETTABLEKS                       R18 R18 K34 ["MouseLeave"]
      251 GETTABLEKS                       R19 R7 K35 ["disable"]
      253 SETTABLE                         R19 R17 R18
      254 GETUPVAL                         R18 2
      255 GETTABLEKS                       R18 R18 K31 ["Event"]
      257 GETTABLEKS                       R18 R18 K36 ["MouseButton1Click"]
      259 GETTABLEKS                       R19 R0 K46 ["onFindNextClicked"]
      261 SETTABLE                         R19 R17 R18
      262 GETUPVAL                         R18 2
      263 GETTABLEKS                       R18 R18 K18 ["Tag"]
      265 LOADK                            R19 K47 ["data-testid=FindNextButton"]
      266 SETTABLE                         R19 R17 R18
      267 SETTABLEKS                       R3 R17 K39 ["ref"]
      269 DUPTABLE                         R18 K41 [{"Icon"}]
      270 GETUPVAL                         R19 6
      271 LOADK                            R20 K42 ["ImageLabel"]
      272 NEWTABLE                         R21 2 0
      274 GETUPVAL                         R22 8
      275 DUPCLOSURE                       R23 K48 [PROTO_6]
      276 CAPTURE                          UPVAL U7
      277 GETTABLEKS                       R24 R0 K4 ["selection"]
      279 GETTABLEKS                       R24 R24 K26 ["getBinding"]
      281 CALL                             R24 0 1
      282 GETTABLEKS                       R25 R0 K5 ["numAllResults"]
      284 GETTABLEKS                       R25 R25 K26 ["getBinding"]
      286 CALL                             R25 0 -1
      287 CALL                             R22 -1 1
      288 SETTABLEKS                       R22 R21 K44 ["ImageTransparency"]
      290 GETUPVAL                         R22 2
      291 GETTABLEKS                       R22 R22 K18 ["Tag"]
      293 LOADK                            R23 K49 ["X-AnchorCenter FindReplaceAll-Icon FindReplaceAll-Content-Standard FindReplaceAll-BG-Input FindNextIcon"]
      294 SETTABLE                         R23 R21 R22
      295 CALL                             R19 2 1
      296 SETTABLEKS                       R19 R18 K40 ["Icon"]
      298 CALL                             R15 3 1
      299 SETTABLEKS                       R15 R14 K22 ["FindNextButton"]
      301 CALL                             R11 3 -1
      302 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FindReplaceAll"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["Observable"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["Framework"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R4 K13 ["ContextServices"]
       39 GETTABLEKS                       R6 R5 K14 ["Localization"]
       41 GETIMPORT                        R7 K5 [require]
       43 GETTABLEKS                       R8 R0 K9 ["Src"]
       45 GETTABLEKS                       R8 R8 K15 ["Resources"]
       47 GETTABLEKS                       R8 R8 K16 ["StyleConstants"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K5 [require]
       52 GETTABLEKS                       R9 R0 K9 ["Src"]
       54 GETTABLEKS                       R9 R9 K17 ["Hooks"]
       56 GETTABLEKS                       R9 R9 K18 ["useImperativeTagger"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K5 [require]
       61 GETTABLEKS                       R10 R0 K9 ["Src"]
       63 GETTABLEKS                       R10 R10 K10 ["Util"]
       65 GETTABLEKS                       R10 R10 K19 ["joinAndMapBindings"]
       67 CALL                             R9 1 1
       68 GETIMPORT                        R10 K5 [require]
       70 GETTABLEKS                       R11 R0 K6 ["Packages"]
       72 GETTABLEKS                       R11 R11 K8 ["ReactUtils"]
       74 CALL                             R10 1 1
       75 GETTABLEKS                       R10 R10 K20 ["createNextOrder"]
       77 GETTABLEKS                       R11 R1 K21 ["createElement"]
       79 GETIMPORT                        R12 K5 [require]
       81 GETTABLEKS                       R13 R0 K9 ["Src"]
       83 GETTABLEKS                       R13 R13 K22 ["Types"]
       85 CALL                             R12 1 1
       86 DUPCLOSURE                       R13 K23 [PROTO_0]
       87 DUPCLOSURE                       R14 K24 [PROTO_1]
       88 DUPCLOSURE                       R15 K25 [PROTO_7]
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R10
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R8
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R9
       98 RETURN                           R15 1
