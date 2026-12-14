PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R1 K2 ["Typography"]
        8 GETTABLEKS                       R2 R2 K3 ["BodySmall"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["useContext"]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K5 ["PropertyRowContext"]
       16 GETTABLEKS                       R4 R4 K6 ["Indent"]
       18 CALL                             R3 1 1
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K7 ["createElement"]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K8 ["View"]
       25 DUPTABLE                         R6 K12 [{["tag"] = "row size-full-600 align-y-center gap-small padding-x-small", ["LayoutOrder"]}]
       26 LOADN                            R8 0
       27 JUMPIFNOTLT                      R8 R3 ; [+3]
       29 LOADNIL                          R7
       30 JUMP                             ; [+2]
       31 GETTABLEKS                       R7 R0 K11 ["LayoutOrder"]
       33 SETTABLEKS                       R7 R6 K11 ["LayoutOrder"]
       35 DUPTABLE                         R7 K15 [{"Toggle", "Label"}]
       36 GETTABLEKS                       R9 R0 K16 ["Foldable"]
       38 JUMPIFNOT                        R9 ; [+70]
       39 GETUPVAL                         R8 1
       40 GETTABLEKS                       R8 R8 K7 ["createElement"]
       42 GETUPVAL                         R9 0
       43 GETTABLEKS                       R9 R9 K8 ["View"]
       45 DUPTABLE                         R10 K21 [{["tag"] = "auto-xy", ["onActivated"], ["LayoutOrder"] = 2, ["testId"]}]
       46 GETTABLEKS                       R12 R0 K22 ["Locked"]
       48 JUMPIFNOT                        R12 ; [+2]
       49 LOADNIL                          R11
       50 JUMP                             ; [+2]
       51 GETTABLEKS                       R11 R0 K23 ["OnToggled"]
       53 SETTABLEKS                       R11 R10 K18 ["onActivated"]
       55 LOADK                            R11 K24 ["CompositorNodeSection-%*"]
       56 GETTABLEKS                       R13 R0 K25 ["Id"]
       58 NAMECALL                         R11 R11 K26 ["format"]
       60 CALL                             R11 2 1
       61 SETTABLEKS                       R11 R10 K20 ["testId"]
       63 DUPTABLE                         R11 K28 [{"Icon"}]
       64 GETUPVAL                         R12 1
       65 GETTABLEKS                       R12 R12 K7 ["createElement"]
       67 GETUPVAL                         R13 0
       68 GETTABLEKS                       R13 R13 K27 ["Icon"]
       70 DUPTABLE                         R14 K32 [{"name", "size", "style"}]
       71 GETTABLEKS                       R16 R0 K33 ["Expanded"]
       73 JUMPIF                           R16 ; [+3]
       74 GETTABLEKS                       R16 R0 K22 ["Locked"]
       76 JUMPIFNOT                        R16 ; [+2]
       77 LOADK                            R15 K34 ["chevron-large-down"]
       78 JUMP                             ; [+1]
       79 LOADK                            R15 K35 ["chevron-large-right"]
       80 SETTABLEKS                       R15 R14 K29 ["name"]
       82 GETUPVAL                         R15 0
       83 GETTABLEKS                       R15 R15 K36 ["Enums"]
       85 GETTABLEKS                       R15 R15 K37 ["IconSize"]
       87 GETTABLEKS                       R15 R15 K38 ["XSmall"]
       89 SETTABLEKS                       R15 R14 K30 ["size"]
       91 GETTABLEKS                       R16 R0 K22 ["Locked"]
       93 JUMPIFNOT                        R16 ; [+7]
       94 GETTABLEKS                       R15 R1 K39 ["Color"]
       96 GETTABLEKS                       R15 R15 K40 ["Content"]
       98 GETTABLEKS                       R15 R15 K41 ["Muted"]
      100 JUMP                             ; [+1]
      101 LOADNIL                          R15
      102 SETTABLEKS                       R15 R14 K31 ["style"]
      104 CALL                             R12 2 1
      105 SETTABLEKS                       R12 R11 K27 ["Icon"]
      107 CALL                             R8 3 1
      108 JUMP                             ; [+1]
      109 LOADNIL                          R8
      110 SETTABLEKS                       R8 R7 K13 ["Toggle"]
      112 GETUPVAL                         R8 1
      113 GETTABLEKS                       R8 R8 K7 ["createElement"]
      115 GETUPVAL                         R9 0
      116 GETTABLEKS                       R9 R9 K42 ["Text"]
      118 DUPTABLE                         R10 K45 [{["tag"], ["fontStyle"], ["Text"], ["LayoutOrder"] = 3}]
      119 GETTABLEKS                       R12 R0 K46 ["Italic"]
      121 JUMPIFNOT                        R12 ; [+2]
      122 LOADK                            R11 K47 ["auto-xy content-muted"]
      123 JUMP                             ; [+1]
      124 LOADK                            R11 K48 ["auto-xy text-body-small content-muted"]
      125 SETTABLEKS                       R11 R10 K9 ["tag"]
      127 GETTABLEKS                       R12 R0 K46 ["Italic"]
      129 JUMPIFNOT                        R12 ; [+25]
      130 DUPTABLE                         R11 K52 [{"Font", "FontSize", "LineHeight"}]
      131 GETIMPORT                        R12 K54 [Font.new]
      133 GETTABLEKS                       R13 R2 K49 ["Font"]
      135 GETTABLEKS                       R13 R13 K55 ["Family"]
      137 GETTABLEKS                       R14 R2 K49 ["Font"]
      139 GETTABLEKS                       R14 R14 K56 ["Weight"]
      141 GETIMPORT                        R15 K59 [Enum.FontStyle.Italic]
      143 CALL                             R12 3 1
      144 SETTABLEKS                       R12 R11 K49 ["Font"]
      146 GETTABLEKS                       R12 R2 K50 ["FontSize"]
      148 SETTABLEKS                       R12 R11 K50 ["FontSize"]
      150 GETTABLEKS                       R12 R2 K51 ["LineHeight"]
      152 SETTABLEKS                       R12 R11 K51 ["LineHeight"]
      154 JUMP                             ; [+1]
      155 LOADNIL                          R11
      156 SETTABLEKS                       R11 R10 K43 ["fontStyle"]
      158 GETTABLEKS                       R12 R0 K16 ["Foldable"]
      160 JUMPIFNOT                        R12 ; [+9]
      161 LOADK                            R11 K60 ["%* (%*)"]
      162 GETTABLEKS                       R13 R0 K14 ["Label"]
      164 GETTABLEKS                       R14 R0 K61 ["Count"]
      166 NAMECALL                         R11 R11 K26 ["format"]
      168 CALL                             R11 3 1
      169 JUMP                             ; [+2]
      170 GETTABLEKS                       R11 R0 K14 ["Label"]
      172 SETTABLEKS                       R11 R10 K42 ["Text"]
      174 CALL                             R8 2 1
      175 SETTABLEKS                       R8 R7 K14 ["Label"]
      177 CALL                             R4 3 1
      178 JUMPIFNOTEQKN                    R3 K62 [0] ; [+2]
      180 RETURN                           R4 1
      181 GETUPVAL                         R5 1
      182 GETTABLEKS                       R5 R5 K7 ["createElement"]
      184 GETUPVAL                         R6 0
      185 GETTABLEKS                       R6 R6 K8 ["View"]
      187 DUPTABLE                         R7 K64 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"]}]
      188 GETTABLEKS                       R8 R0 K11 ["LayoutOrder"]
      190 SETTABLEKS                       R8 R7 K11 ["LayoutOrder"]
      192 DUPTABLE                         R8 K66 [{"Header", "Indent"}]
      193 SETTABLEKS                       R4 R8 K65 ["Header"]
      195 GETUPVAL                         R9 1
      196 GETTABLEKS                       R9 R9 K7 ["createElement"]
      198 LOADK                            R10 K67 ["UIPadding"]
      199 DUPTABLE                         R11 K69 [{"PaddingLeft"}]
      200 GETIMPORT                        R12 K71 [UDim.new]
      202 LOADN                            R13 0
      203 MOVE                             R14 R3
      204 CALL                             R12 2 1
      205 SETTABLEKS                       R12 R11 K68 ["PaddingLeft"]
      207 CALL                             R9 2 1
      208 SETTABLEKS                       R9 R8 K6 ["Indent"]
      210 CALL                             R5 3 -1
      211 RETURN                           R5 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Hooks"]
        3 GETTABLEKS                       R0 R0 K1 ["useTokens"]
        5 CALL                             R0 0 1
        6 GETTABLEKS                       R2 R0 K2 ["Size"]
        8 GETTABLEKS                       R2 R2 K3 ["Size_300"]
       10 GETTABLEKS                       R3 R0 K4 ["Gap"]
       12 GETTABLEKS                       R3 R3 K5 ["Small"]
       14 ADD                              R1 R2 R3
       15 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["NodeGraphing"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 DUPCLOSURE                       R4 K10 [PROTO_0]
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R2
       32 DUPCLOSURE                       R5 K11 [PROTO_1]
       33 CAPTURE                          VAL R1
       34 DUPTABLE                         R6 K14 [{"Component", "useLabelInset"}]
       35 SETTABLEKS                       R4 R6 K12 ["Component"]
       37 SETTABLEKS                       R5 R6 K13 ["useLabelInset"]
       39 RETURN                           R6 1
