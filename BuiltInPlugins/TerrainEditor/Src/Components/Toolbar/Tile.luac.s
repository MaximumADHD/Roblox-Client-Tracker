PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["Icon"]
        2 GETTABLEKS                       R2 R0 K1 ["Key"]
        4 GETTABLEKS                       R3 R0 K2 ["Name"]
        6 GETTABLEKS                       R4 R0 K3 ["OnClick"]
        8 GETUPVAL                         R5 0
        9 CALL                             R5 0 1
       10 JUMPIFNOT                        R5 ; [+101]
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K4 ["createElement"]
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K5 ["View"]
       17 DUPTABLE                         R7 K9 [{["Position"], ["tag"] = "col align-x-center align-y-center gap-small size-2100-1500 radius-small"}]
       18 GETTABLEKS                       R8 R0 K6 ["Position"]
       20 SETTABLEKS                       R8 R7 K6 ["Position"]
       22 DUPTABLE                         R8 K12 [{"ButtonContainer", "Text"}]
       23 GETUPVAL                         R9 1
       24 GETTABLEKS                       R9 R9 K4 ["createElement"]
       26 GETUPVAL                         R10 2
       27 GETTABLEKS                       R10 R10 K5 ["View"]
       29 DUPTABLE                         R11 K15 [{["tag"], ["LayoutOrder"] = 1}]
       30 NEWTABLE                         R12 2 0
       32 LOADB                            R13 1
       33 SETTABLEKS                       R13 R12 K16 ["row align-x-center align-y-center auto-xy radius-small"]
       35 GETTABLEKS                       R14 R0 K17 ["Selected"]
       37 JUMPIFEQ                         R2 R14 ; [+2]
       39 LOADB                            R13 0 +1
       40 LOADB                            R13 1
       41 SETTABLEKS                       R13 R12 K18 ["bg-action-standard"]
       43 SETTABLEKS                       R12 R11 K7 ["tag"]
       45 DUPTABLE                         R12 K20 [{"Button"}]
       46 GETUPVAL                         R13 1
       47 GETTABLEKS                       R13 R13 K4 ["createElement"]
       49 GETUPVAL                         R14 2
       50 GETTABLEKS                       R14 R14 K5 ["View"]
       52 DUPTABLE                         R15 K23 [{["tag"], ["testId"], ["onActivated"], ["LayoutOrder"] = 1}]
       53 NEWTABLE                         R16 2 0
       55 LOADB                            R17 1
       56 SETTABLEKS                       R17 R16 K24 ["row align-x-center align-y-center auto-xy padding-xsmall radius-small"]
       58 GETTABLEKS                       R18 R0 K17 ["Selected"]
       60 JUMPIFEQ                         R2 R18 ; [+2]
       62 LOADB                            R17 0 +1
       63 LOADB                            R17 1
       64 SETTABLEKS                       R17 R16 K18 ["bg-action-standard"]
       66 SETTABLEKS                       R16 R15 K7 ["tag"]
       68 LOADK                            R16 K25 ["terrain-tool-%*"]
       69 GETTABLEKS                       R18 R0 K26 ["Id"]
       71 NAMECALL                         R16 R16 K27 ["format"]
       73 CALL                             R16 2 1
       74 SETTABLEKS                       R16 R15 K21 ["testId"]
       76 NEWCLOSURE                       R16 P0
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R2
       79 SETTABLEKS                       R16 R15 K22 ["onActivated"]
       81 DUPTABLE                         R16 K29 [{"ButtonIcon"}]
       82 GETUPVAL                         R17 1
       83 GETTABLEKS                       R17 R17 K4 ["createElement"]
       85 GETUPVAL                         R18 2
       86 GETTABLEKS                       R18 R18 K30 ["Image"]
       88 MOVE                             R19 R1
       89 CALL                             R17 2 1
       90 SETTABLEKS                       R17 R16 K28 ["ButtonIcon"]
       92 CALL                             R13 3 1
       93 SETTABLEKS                       R13 R12 K19 ["Button"]
       95 CALL                             R9 3 1
       96 SETTABLEKS                       R9 R8 K10 ["ButtonContainer"]
       98 GETUPVAL                         R9 1
       99 GETTABLEKS                       R9 R9 K4 ["createElement"]
      101 GETUPVAL                         R10 2
      102 GETTABLEKS                       R10 R10 K11 ["Text"]
      104 DUPTABLE                         R11 K33 [{["LayoutOrder"] = 2, ["tag"] = "text-caption-small", ["Text"]}]
      105 SETTABLEKS                       R3 R11 K11 ["Text"]
      107 CALL                             R9 2 1
      108 SETTABLEKS                       R9 R8 K11 ["Text"]
      110 CALL                             R5 3 -1
      111 RETURN                           R5 -1
      112 GETUPVAL                         R5 1
      113 GETTABLEKS                       R5 R5 K4 ["createElement"]
      115 GETUPVAL                         R6 3
      116 DUPTABLE                         R7 K38 [{["OnClick"], ["Position"], ["Size"], ["Style"] = "RoundSubtle", ["StyleModifier"]}]
      117 NEWCLOSURE                       R8 P1
      118 CAPTURE                          VAL R4
      119 CAPTURE                          VAL R2
      120 SETTABLEKS                       R8 R7 K3 ["OnClick"]
      122 GETTABLEKS                       R8 R0 K6 ["Position"]
      124 SETTABLEKS                       R8 R7 K6 ["Position"]
      126 GETTABLEKS                       R8 R0 K34 ["Size"]
      128 SETTABLEKS                       R8 R7 K34 ["Size"]
      130 GETTABLEKS                       R9 R0 K17 ["Selected"]
      132 JUMPIFNOTEQ                      R2 R9 ; [+5]
      134 GETUPVAL                         R8 4
      135 GETTABLEKS                       R8 R8 K17 ["Selected"]
      137 JUMP                             ; [+1]
      138 LOADNIL                          R8
      139 SETTABLEKS                       R8 R7 K37 ["StyleModifier"]
      141 DUPTABLE                         R8 K40 [{"Pane"}]
      142 GETUPVAL                         R9 1
      143 GETTABLEKS                       R9 R9 K4 ["createElement"]
      145 GETUPVAL                         R10 5
      146 NEWTABLE                         R11 8 0
      148 GETUPVAL                         R12 1
      149 GETTABLEKS                       R12 R12 K41 ["Tag"]
      151 LOADK                            R13 K42 ["data-testid=terrain-tool-%*"]
      152 GETTABLEKS                       R15 R0 K26 ["Id"]
      154 NAMECALL                         R13 R13 K27 ["format"]
      156 CALL                             R13 2 1
      157 SETTABLE                         R13 R11 R12
      158 GETIMPORT                        R12 K46 [Enum.HorizontalAlignment.Center]
      160 SETTABLEKS                       R12 R11 K44 ["HorizontalAlignment"]
      162 GETIMPORT                        R12 K49 [Enum.FillDirection.Vertical]
      164 SETTABLEKS                       R12 R11 K50 ["Layout"]
      166 LOADN                            R12 2
      167 SETTABLEKS                       R12 R11 K51 ["Padding"]
      169 LOADN                            R12 2
      170 SETTABLEKS                       R12 R11 K52 ["Spacing"]
      172 DUPTABLE                         R12 K53 [{"Icon", "Text"}]
      173 GETUPVAL                         R13 1
      174 GETTABLEKS                       R13 R13 K4 ["createElement"]
      176 GETUPVAL                         R14 6
      177 MOVE                             R15 R1
      178 CALL                             R13 2 1
      179 SETTABLEKS                       R13 R12 K0 ["Icon"]
      181 GETUPVAL                         R13 1
      182 GETTABLEKS                       R13 R13 K4 ["createElement"]
      184 GETUPVAL                         R14 7
      185 DUPTABLE                         R15 K56 [{["AutomaticSize"], ["LayoutOrder"] = 2, ["Text"], ["TextSize"]}]
      186 GETIMPORT                        R16 K58 [Enum.AutomaticSize.XY]
      188 SETTABLEKS                       R16 R15 K54 ["AutomaticSize"]
      190 SETTABLEKS                       R3 R15 K11 ["Text"]
      192 GETTABLEKS                       R16 R0 K55 ["TextSize"]
      194 SETTABLEKS                       R16 R15 K55 ["TextSize"]
      196 CALL                             R13 2 1
      197 SETTABLEKS                       R13 R12 K11 ["Text"]
      199 CALL                             R9 3 1
      200 SETTABLEKS                       R9 R8 K39 ["Pane"]
      202 CALL                             R5 3 -1
      203 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Flags"]
       34 GETTABLEKS                       R5 R5 K12 ["getFFlagTerrainEditorMigrateFoundationFonts"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R2 K13 ["Util"]
       39 GETTABLEKS                       R5 R5 K14 ["StyleModifier"]
       41 GETTABLEKS                       R6 R2 K15 ["UI"]
       43 GETTABLEKS                       R7 R6 K16 ["Button"]
       45 GETTABLEKS                       R8 R6 K17 ["Pane"]
       47 GETTABLEKS                       R9 R6 K18 ["Image"]
       49 GETTABLEKS                       R10 R6 K19 ["TextLabel"]
       51 DUPCLOSURE                       R11 K20 [PROTO_2]
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R7
       56 CAPTURE                          VAL R5
       57 CAPTURE                          VAL R8
       58 CAPTURE                          VAL R9
       59 CAPTURE                          VAL R10
       60 RETURN                           R11 1
