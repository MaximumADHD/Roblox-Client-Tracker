PROTO_0:
        0 GETIMPORT                        R1 K1 [pairs]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 3
        4 FORGPREP_NEXT                    R1
        5 JUMPIF                           R5 ; [+2]
        6 LOADB                            R6 0
        7 RETURN                           R6 1
        8 FORGLOOP                         R1 2 ; [-4]
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R1 K1 [pairs]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 3
        4 FORGPREP_NEXT                    R1
        5 JUMPIFNOT                        R5 ; [+2]
        6 LOADB                            R6 1
        7 RETURN                           R6 1
        8 FORGLOOP                         R1 2 ; [-4]
       10 LOADB                            R1 0
       11 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R2 K1 [pairs]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 3
        4 FORGPREP_NEXT                    R2
        5 JUMPIF                           R6 ; [+2]
        6 LOADB                            R1 0
        7 JUMP                             ; [+3]
        8 FORGLOOP                         R2 2 ; [-4]
       10 LOADB                            R1 1
       11 JUMPIFNOT                        R1 ; [+2]
       12 LOADB                            R1 1
       13 RETURN                           R1 1
       14 GETIMPORT                        R2 K1 [pairs]
       16 MOVE                             R3 R0
       17 CALL                             R2 1 3
       18 FORGPREP_NEXT                    R2
       19 JUMPIFNOT                        R6 ; [+2]
       20 LOADB                            R1 1
       21 JUMP                             ; [+3]
       22 FORGLOOP                         R2 2 ; [-4]
       24 LOADB                            R1 0
       25 JUMPIFNOT                        R1 ; [+4]
       26 GETUPVAL                         R1 0
       27 GETTABLEKS                       R1 R1 K2 ["Indeterminate"]
       29 RETURN                           R1 1
       30 LOADB                            R1 0
       31 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 NEWTABLE                         R2 0 0
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["Dictionary"]
        8 GETTABLEKS                       R3 R3 K2 ["join"]
       10 GETTABLEKS                       R4 R1 K3 ["KeyStates"]
       12 NEWTABLE                         R5 1 0
       14 GETTABLEKS                       R8 R1 K3 ["KeyStates"]
       16 GETTABLE                         R7 R8 R0
       17 NOT                              R6 R7
       18 SETTABLE                         R6 R5 R0
       19 CALL                             R3 2 1
       20 GETIMPORT                        R4 K5 [ipairs]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K0 ["props"]
       25 GETTABLEKS                       R5 R5 K6 ["KeyTexts"]
       27 CALL                             R4 1 3
       28 FORGPREP_INEXT                   R4
       29 JUMPIFEQKN                       R7 K7 [1] ; [+10]
       31 GETTABLE                         R9 R3 R7
       32 JUMPIFNOT                        R9 ; [+7]
       33 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       35 MOVE                             R10 R2
       36 MOVE                             R11 R8
       37 GETIMPORT                        R9 K10 [table.insert]
       39 CALL                             R9 2 0
       40 FORGLOOP                         R4 2 [inext] ; [-12]
       42 GETTABLEKS                       R4 R1 K11 ["ClickCallback"]
       44 MOVE                             R5 R2
       45 CALL                             R4 1 0
       46 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R4 R1 K1 ["KeyStates"]
        5 GETIMPORT                        R5 K3 [pairs]
        7 MOVE                             R6 R4
        8 CALL                             R5 1 3
        9 FORGPREP_NEXT                    R5
       10 JUMPIF                           R9 ; [+2]
       11 LOADB                            R3 0
       12 JUMP                             ; [+3]
       13 FORGLOOP                         R5 2 ; [-4]
       15 LOADB                            R3 1
       16 NOT                              R2 R3
       17 NEWTABLE                         R3 0 0
       19 JUMPIFNOT                        R2 ; [+20]
       20 GETIMPORT                        R4 K5 [ipairs]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K0 ["props"]
       25 GETTABLEKS                       R5 R5 K6 ["KeyTexts"]
       27 CALL                             R4 1 3
       28 FORGPREP_INEXT                   R4
       29 JUMPIFEQKN                       R7 K7 [1] ; [+8]
       31 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       33 MOVE                             R10 R3
       34 MOVE                             R11 R8
       35 GETIMPORT                        R9 K10 [table.insert]
       37 CALL                             R9 2 0
       38 FORGLOOP                         R4 2 [inext] ; [-10]
       40 GETTABLEKS                       R4 R1 K11 ["ClickCallback"]
       42 MOVE                             R5 R3
       43 CALL                             R4 1 0
       44 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R4 R3 K1 ["Localization"]
        5 GETTABLEKS                       R5 R3 K2 ["Style"]
        7 GETUPVAL                         R6 1
        8 GETTABLEKS                       R6 R6 K3 ["createElement"]
       10 GETUPVAL                         R7 2
       11 DUPTABLE                         R8 K9 [{"AutomaticSize", "LayoutOrder", "Stylizer", "BackgroundColor", "BorderColor"}]
       12 GETIMPORT                        R9 K12 [Enum.AutomaticSize.Y]
       14 SETTABLEKS                       R9 R8 K4 ["AutomaticSize"]
       16 SETTABLEKS                       R1 R8 K5 ["LayoutOrder"]
       18 SETTABLEKS                       R5 R8 K6 ["Stylizer"]
       20 GETTABLEKS                       R9 R5 K13 ["MainBackground"]
       22 SETTABLEKS                       R9 R8 K7 ["BackgroundColor"]
       24 GETTABLEKS                       R9 R5 K8 ["BorderColor"]
       26 SETTABLEKS                       R9 R8 K8 ["BorderColor"]
       28 DUPTABLE                         R9 K17 [{"CheckboxView", "SeparatorView", "Tooltip"}]
       29 GETUPVAL                         R10 1
       30 GETTABLEKS                       R10 R10 K3 ["createElement"]
       32 GETUPVAL                         R11 3
       33 DUPTABLE                         R12 K23 [{["LayoutOrder"] = 1, ["Key"], ["Checked"], ["OnClick"], ["Text"], ["Stylizer"]}]
       34 SETTABLEKS                       R1 R12 K19 ["Key"]
       36 JUMPIFNOTEQKN                    R1 K18 [1] ; [+35]
       38 GETTABLEKS                       R14 R3 K24 ["KeyStates"]
       40 GETIMPORT                        R16 K26 [pairs]
       42 MOVE                             R17 R14
       43 CALL                             R16 1 3
       44 FORGPREP_NEXT                    R16
       45 JUMPIF                           R20 ; [+2]
       46 LOADB                            R15 0
       47 JUMP                             ; [+3]
       48 FORGLOOP                         R16 2 ; [-4]
       50 LOADB                            R15 1
       51 JUMPIFNOT                        R15 ; [+2]
       52 LOADB                            R13 1
       53 JUMP                             ; [+17]
       54 GETIMPORT                        R16 K26 [pairs]
       56 MOVE                             R17 R14
       57 CALL                             R16 1 3
       58 FORGPREP_NEXT                    R16
       59 JUMPIFNOT                        R20 ; [+2]
       60 LOADB                            R15 1
       61 JUMP                             ; [+3]
       62 FORGLOOP                         R16 2 ; [-4]
       64 LOADB                            R15 0
       65 JUMPIFNOT                        R15 ; [+4]
       66 GETUPVAL                         R13 3
       67 GETTABLEKS                       R13 R13 K27 ["Indeterminate"]
       69 JUMP                             ; [+1]
       70 LOADB                            R13 0
       71 JUMPIF                           R13 ; [+3]
       72 GETTABLEKS                       R14 R3 K24 ["KeyStates"]
       74 GETTABLE                         R13 R14 R1
       75 SETTABLEKS                       R13 R12 K20 ["Checked"]
       77 JUMPIFNOTEQKN                    R1 K18 [1] ; [+5]
       79 GETUPVAL                         R13 0
       80 GETTABLEKS                       R13 R13 K28 ["onAllDropdownClick"]
       82 JUMPIF                           R13 ; [+3]
       83 GETUPVAL                         R13 0
       84 GETTABLEKS                       R13 R13 K29 ["onDropdownClick"]
       86 SETTABLEKS                       R13 R12 K21 ["OnClick"]
       88 GETTABLEKS                       R15 R3 K30 ["Widget"]
       90 GETUPVAL                         R17 0
       91 GETTABLEKS                       R17 R17 K0 ["props"]
       93 GETTABLEKS                       R17 R17 K31 ["KeyTexts"]
       95 GETTABLE                         R16 R17 R1
       96 NAMECALL                         R13 R4 K32 ["getText"]
       98 CALL                             R13 3 1
       99 SETTABLEKS                       R13 R12 K22 ["Text"]
      101 SETTABLEKS                       R5 R12 K6 ["Stylizer"]
      103 CALL                             R10 2 1
      104 SETTABLEKS                       R10 R9 K14 ["CheckboxView"]
      106 LOADB                            R10 0
      107 JUMPIFNOTEQKN                    R1 K18 [1] ; [+24]
      109 GETUPVAL                         R10 1
      110 GETTABLEKS                       R10 R10 K3 ["createElement"]
      112 GETUPVAL                         R11 4
      113 DUPTABLE                         R12 K36 [{["LayoutOrder"] = 2, ["Position"], ["DominantAxis"], ["Style"], ["Stylizer"]}]
      114 GETIMPORT                        R13 K39 [UDim2.fromScale]
      116 LOADK                            R14 K40 [0.5]
      117 LOADN                            R15 1
      118 CALL                             R13 2 1
      119 SETTABLEKS                       R13 R12 K34 ["Position"]
      121 GETIMPORT                        R13 K42 [Enum.DominantAxis.Width]
      123 SETTABLEKS                       R13 R12 K35 ["DominantAxis"]
      125 GETTABLEKS                       R13 R5 K43 ["Separator"]
      127 SETTABLEKS                       R13 R12 K2 ["Style"]
      129 SETTABLEKS                       R5 R12 K6 ["Stylizer"]
      131 CALL                             R10 2 1
      132 SETTABLEKS                       R10 R9 K15 ["SeparatorView"]
      134 GETUPVAL                         R10 0
      135 GETTABLEKS                       R10 R10 K0 ["props"]
      137 GETTABLEKS                       R10 R10 K44 ["Tooltips"]
      139 JUMPIFNOT                        R10 ; [+21]
      140 GETUPVAL                         R11 0
      141 GETTABLEKS                       R11 R11 K0 ["props"]
      143 GETTABLEKS                       R11 R11 K44 ["Tooltips"]
      145 GETTABLE                         R10 R11 R1
      146 JUMPIFNOT                        R10 ; [+14]
      147 GETUPVAL                         R10 1
      148 GETTABLEKS                       R10 R10 K3 ["createElement"]
      150 GETUPVAL                         R11 5
      151 DUPTABLE                         R12 K45 [{"Text"}]
      152 GETUPVAL                         R14 0
      153 GETTABLEKS                       R14 R14 K0 ["props"]
      155 GETTABLEKS                       R14 R14 K44 ["Tooltips"]
      157 GETTABLE                         R13 R14 R1
      158 SETTABLEKS                       R13 R12 K22 ["Text"]
      160 CALL                             R10 2 1
      161 SETTABLEKS                       R10 R9 K16 ["Tooltip"]
      163 CALL                             R6 3 -1
      164 RETURN                           R6 -1

PROTO_6:
        0 DUPTABLE                         R1 K2 [{[1] = True}]
        1 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_6]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_8:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_8]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_10:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U0
        6 SETTABLEKS                       R1 R0 K4 ["onDropdownClick"]
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R1 R0 K5 ["onAllDropdownClick"]
       12 NEWCLOSURE                       R1 P2
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 SETTABLEKS                       R1 R0 K6 ["onRenderItem"]
       21 NEWCLOSURE                       R1 P3
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R1 R0 K7 ["openMenu"]
       25 NEWCLOSURE                       R1 P4
       26 CAPTURE                          VAL R0
       27 SETTABLEKS                       R1 R0 K8 ["closeMenu"]
       29 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Style"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R5 R1 K3 ["ShouldShowDropdownIcon"]
        8 NOT                              R4 R5
        9 JUMPIFNOT                        R4 ; [+3]
       10 GETTABLEKS                       R5 R1 K4 ["HamburgerMenu"]
       12 NOT                              R4 R5
       13 LOADK                            R5 K5 [""]
       14 JUMPIFNOT                        R4 ; [+66]
       15 GETTABLEKS                       R6 R1 K6 ["NumDisplay"]
       17 JUMPIFNOTEQKN                    R6 K7 [0] ; [+8]
       19 LOADK                            R8 K8 ["Common"]
       20 LOADK                            R9 K9 ["None"]
       21 NAMECALL                         R6 R3 K10 ["getText"]
       23 CALL                             R6 3 1
       24 MOVE                             R5 R6
       25 JUMP                             ; [+55]
       26 GETTABLEKS                       R6 R1 K6 ["NumDisplay"]
       28 JUMPIFNOTEQKN                    R6 K11 [1] ; [+22]
       30 GETIMPORT                        R6 K13 [pairs]
       32 GETTABLEKS                       R7 R1 K14 ["KeyStates"]
       34 CALL                             R6 1 3
       35 FORGPREP_NEXT                    R6
       36 JUMPIFNOT                        R10 ; [+11]
       37 GETTABLEKS                       R13 R1 K15 ["Widget"]
       39 GETTABLEKS                       R15 R0 K0 ["props"]
       41 GETTABLEKS                       R15 R15 K16 ["KeyTexts"]
       43 GETTABLE                         R14 R15 R9
       44 NAMECALL                         R11 R3 K10 ["getText"]
       46 CALL                             R11 3 1
       47 MOVE                             R5 R11
       48 FORGLOOP                         R6 2 ; [-13]
       50 JUMP                             ; [+30]
       51 GETTABLEKS                       R6 R1 K6 ["NumDisplay"]
       53 GETTABLEKS                       R7 R1 K17 ["MaxDisplay"]
       55 JUMPIFNOTEQ                      R6 R7 ; [+13]
       57 GETTABLEKS                       R8 R1 K15 ["Widget"]
       59 GETTABLEKS                       R10 R0 K0 ["props"]
       61 GETTABLEKS                       R10 R10 K16 ["KeyTexts"]
       63 GETTABLEN                        R9 R10 1
       64 NAMECALL                         R6 R3 K10 ["getText"]
       66 CALL                             R6 3 1
       67 MOVE                             R5 R6
       68 JUMP                             ; [+12]
       69 GETTABLEKS                       R8 R1 K15 ["Widget"]
       71 LOADK                            R9 K18 ["DropdownFieldText"]
       72 DUPTABLE                         R10 K20 [{"NumFields"}]
       73 GETTABLEKS                       R11 R1 K6 ["NumDisplay"]
       75 SETTABLEKS                       R11 R10 K19 ["NumFields"]
       77 NAMECALL                         R6 R3 K10 ["getText"]
       79 CALL                             R6 4 1
       80 MOVE                             R5 R6
       81 JUMPIFNOT                        R4 ; [+3]
       82 GETTABLEKS                       R6 R1 K21 ["DropdownWidth"]
       84 JUMP                             ; [+3]
       85 GETUPVAL                         R6 0
       86 GETTABLEKS                       R6 R6 K22 ["BUTTON_SIZE"]
       88 NEWTABLE                         R7 0 0
       90 GETIMPORT                        R8 K24 [ipairs]
       92 GETTABLEKS                       R9 R1 K16 ["KeyTexts"]
       94 CALL                             R8 1 3
       95 FORGPREP_INEXT                   R8
       96 JUMPIFNOTEQKN                    R11 K11 [1] ; [+49]
       98 GETTABLEKS                       R17 R1 K16 ["KeyTexts"]
      100 GETTABLE                         R16 R17 R11
      101 GETTABLEKS                       R19 R1 K14 ["KeyStates"]
      103 GETIMPORT                        R21 K13 [pairs]
      105 MOVE                             R22 R19
      106 CALL                             R21 1 3
      107 FORGPREP_NEXT                    R21
      108 JUMPIF                           R25 ; [+2]
      109 LOADB                            R20 0
      110 JUMP                             ; [+3]
      111 FORGLOOP                         R21 2 ; [-4]
      113 LOADB                            R20 1
      114 JUMPIFNOT                        R20 ; [+2]
      115 LOADB                            R18 1
      116 JUMP                             ; [+17]
      117 GETIMPORT                        R21 K13 [pairs]
      119 MOVE                             R22 R19
      120 CALL                             R21 1 3
      121 FORGPREP_NEXT                    R21
      122 JUMPIFNOT                        R25 ; [+2]
      123 LOADB                            R20 1
      124 JUMP                             ; [+3]
      125 FORGLOOP                         R21 2 ; [-4]
      127 LOADB                            R20 0
      128 JUMPIFNOT                        R20 ; [+4]
      129 GETUPVAL                         R18 1
      130 GETTABLEKS                       R18 R18 K25 ["Indeterminate"]
      132 JUMP                             ; [+1]
      133 LOADB                            R18 0
      134 FASTCALL1                        TOSTRING R18 ; [+2]
      135 GETIMPORT                        R17 K27 [tostring]
      137 CALL                             R17 1 1
      138 CONCAT                           R15 R16 R17
      139 FASTCALL2                        TABLE_INSERT R7 R15 ; [+4]
      141 MOVE                             R14 R7
      142 GETIMPORT                        R13 K30 [table.insert]
      144 CALL                             R13 2 0
      145 JUMP                             ; [+17]
      146 GETTABLEKS                       R17 R1 K16 ["KeyTexts"]
      148 GETTABLE                         R16 R17 R11
      149 GETTABLEKS                       R19 R1 K14 ["KeyStates"]
      151 GETTABLE                         R18 R19 R11
      152 FASTCALL1                        TOSTRING R18 ; [+2]
      153 GETIMPORT                        R17 K27 [tostring]
      155 CALL                             R17 1 1
      156 CONCAT                           R15 R16 R17
      157 FASTCALL2                        TABLE_INSERT R7 R15 ; [+4]
      159 MOVE                             R14 R7
      160 GETIMPORT                        R13 K30 [table.insert]
      162 CALL                             R13 2 0
      163 FORGLOOP                         R8 2 [inext] ; [-68]
      165 GETUPVAL                         R8 2
      166 GETTABLEKS                       R8 R8 K31 ["createElement"]
      168 GETUPVAL                         R9 3
      169 DUPTABLE                         R10 K34 [{"Size", "LayoutOrder"}]
      170 GETIMPORT                        R11 K37 [UDim2.new]
      172 LOADN                            R12 0
      173 MOVE                             R13 R6
      174 LOADN                            R14 1
      175 LOADN                            R15 0
      176 CALL                             R11 4 1
      177 SETTABLEKS                       R11 R10 K32 ["Size"]
      179 GETTABLEKS                       R11 R1 K33 ["LayoutOrder"]
      181 SETTABLEKS                       R11 R10 K33 ["LayoutOrder"]
      183 DUPTABLE                         R11 K42 [{"IconView", "HamburgerIconView", "ButtonView", "DropdownView"}]
      184 GETTABLEKS                       R12 R1 K3 ["ShouldShowDropdownIcon"]
      186 JUMPIFNOT                        R12 ; [+25]
      187 GETUPVAL                         R12 2
      188 GETTABLEKS                       R12 R12 K31 ["createElement"]
      190 GETUPVAL                         R13 4
      191 DUPTABLE                         R14 K47 [{["Size"], ["LeftIcon"] = "rbxasset://textures/Debugger/Breakpoints/filter.png", ["TooltipText"], ["OnClick"]}]
      192 GETIMPORT                        R15 K49 [UDim2.fromOffset]
      194 GETUPVAL                         R16 0
      195 GETTABLEKS                       R16 R16 K22 ["BUTTON_SIZE"]
      197 GETUPVAL                         R17 0
      198 GETTABLEKS                       R17 R17 K22 ["BUTTON_SIZE"]
      200 CALL                             R15 2 1
      201 SETTABLEKS                       R15 R14 K32 ["Size"]
      203 GETTABLEKS                       R15 R1 K50 ["Tooltip"]
      205 SETTABLEKS                       R15 R14 K45 ["TooltipText"]
      207 GETTABLEKS                       R15 R0 K51 ["openMenu"]
      209 SETTABLEKS                       R15 R14 K46 ["OnClick"]
      211 CALL                             R12 2 1
      212 SETTABLEKS                       R12 R11 K38 ["IconView"]
      214 GETTABLEKS                       R12 R1 K4 ["HamburgerMenu"]
      216 JUMPIFNOT                        R12 ; [+21]
      217 GETUPVAL                         R12 2
      218 GETTABLEKS                       R12 R12 K31 ["createElement"]
      220 GETUPVAL                         R13 4
      221 DUPTABLE                         R14 K55 [{["Size"], ["LeftIcon"] = "rbxasset://textures/Debugger/Breakpoints/MoreButton.png", ["OnClick"], ["BackgroundStyle"] = "Box"}]
      222 GETIMPORT                        R15 K49 [UDim2.fromOffset]
      224 GETUPVAL                         R16 0
      225 GETTABLEKS                       R16 R16 K22 ["BUTTON_SIZE"]
      227 GETUPVAL                         R17 0
      228 GETTABLEKS                       R17 R17 K22 ["BUTTON_SIZE"]
      230 CALL                             R15 2 1
      231 SETTABLEKS                       R15 R14 K32 ["Size"]
      233 GETTABLEKS                       R15 R0 K51 ["openMenu"]
      235 SETTABLEKS                       R15 R14 K46 ["OnClick"]
      237 CALL                             R12 2 1
      238 SETTABLEKS                       R12 R11 K39 ["HamburgerIconView"]
      240 MOVE                             R12 R4
      241 JUMPIFNOT                        R12 ; [+33]
      242 GETUPVAL                         R12 2
      243 GETTABLEKS                       R12 R12 K31 ["createElement"]
      245 GETUPVAL                         R13 5
      246 DUPTABLE                         R14 K61 [{["Text"], ["TextSize"], ["Font"], ["Size"], ["Stylizer"], ["BorderSizePixel"] = 0, ["OnClick"], ["Tooltip"]}]
      247 SETTABLEKS                       R5 R14 K56 ["Text"]
      249 GETTABLEKS                       R15 R2 K57 ["TextSize"]
      251 SETTABLEKS                       R15 R14 K57 ["TextSize"]
      253 GETTABLEKS                       R15 R2 K58 ["Font"]
      255 SETTABLEKS                       R15 R14 K58 ["Font"]
      257 GETIMPORT                        R15 K63 [UDim2.fromScale]
      259 LOADN                            R16 1
      260 LOADN                            R17 1
      261 CALL                             R15 2 1
      262 SETTABLEKS                       R15 R14 K32 ["Size"]
      264 SETTABLEKS                       R2 R14 K59 ["Stylizer"]
      266 GETTABLEKS                       R15 R0 K51 ["openMenu"]
      268 SETTABLEKS                       R15 R14 K46 ["OnClick"]
      270 GETTABLEKS                       R15 R1 K50 ["Tooltip"]
      272 SETTABLEKS                       R15 R14 K50 ["Tooltip"]
      274 CALL                             R12 2 1
      275 SETTABLEKS                       R12 R11 K40 ["ButtonView"]
      277 GETUPVAL                         R12 2
      278 GETTABLEKS                       R12 R12 K31 ["createElement"]
      280 GETUPVAL                         R13 6
      281 DUPTABLE                         R14 K69 [{"Width", "Hide", "Items", "OnFocusLost", "OnRenderItem", "Stylizer"}]
      282 GETTABLEKS                       R15 R1 K21 ["DropdownWidth"]
      284 SETTABLEKS                       R15 R14 K64 ["Width"]
      286 GETTABLEKS                       R16 R0 K70 ["state"]
      288 GETTABLEKS                       R16 R16 K71 ["isOpen"]
      290 NOT                              R15 R16
      291 SETTABLEKS                       R15 R14 K65 ["Hide"]
      293 SETTABLEKS                       R7 R14 K66 ["Items"]
      295 GETTABLEKS                       R15 R0 K72 ["closeMenu"]
      297 SETTABLEKS                       R15 R14 K67 ["OnFocusLost"]
      299 GETTABLEKS                       R15 R0 K73 ["onRenderItem"]
      301 SETTABLEKS                       R15 R14 K68 ["OnRenderItem"]
      303 SETTABLEKS                       R2 R14 K59 ["Stylizer"]
      305 CALL                             R12 2 1
      306 SETTABLEKS                       R12 R11 K41 ["DropdownView"]
      308 CALL                             R8 3 -1
      309 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Framework"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["Cryo"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Src"]
       36 GETTABLEKS                       R5 R5 K10 ["Util"]
       38 GETTABLEKS                       R5 R5 K11 ["Constants"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R5 R2 K12 ["UI"]
       43 GETTABLEKS                       R6 R5 K13 ["Pane"]
       45 GETTABLEKS                       R7 R5 K14 ["DropdownMenu"]
       47 GETTABLEKS                       R8 R5 K15 ["Checkbox"]
       49 GETTABLEKS                       R9 R5 K16 ["Separator"]
       51 GETTABLEKS                       R10 R5 K17 ["Button"]
       53 GETTABLEKS                       R11 R5 K18 ["IconButton"]
       55 GETTABLEKS                       R12 R5 K19 ["Tooltip"]
       57 GETTABLEKS                       R13 R1 K20 ["PureComponent"]
       59 LOADK                            R15 K21 ["DropdownField"]
       60 NAMECALL                         R13 R13 K22 ["extend"]
       62 CALL                             R13 2 1
       63 DUPCLOSURE                       R14 K23 [PROTO_0]
       64 DUPCLOSURE                       R15 K24 [PROTO_1]
       65 DUPCLOSURE                       R16 K25 [PROTO_2]
       66 CAPTURE                          VAL R8
       67 DUPCLOSURE                       R17 K26 [PROTO_10]
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R9
       73 CAPTURE                          VAL R12
       74 SETTABLEKS                       R17 R13 K27 ["init"]
       76 DUPCLOSURE                       R17 K28 [PROTO_11]
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R8
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R6
       81 CAPTURE                          VAL R11
       82 CAPTURE                          VAL R10
       83 CAPTURE                          VAL R7
       84 SETTABLEKS                       R17 R13 K29 ["render"]
       86 RETURN                           R13 1
