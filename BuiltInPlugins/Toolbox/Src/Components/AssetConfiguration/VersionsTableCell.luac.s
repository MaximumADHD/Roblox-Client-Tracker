PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R4 R3 K1 ["CellProps"]
        5 GETTABLEKS                       R4 R4 K2 ["OnClickItem"]
        7 JUMPIFNOT                        R1 ; [+1]
        8 RETURN                           R0 0
        9 JUMPIFNOT                        R2 ; [+5]
       10 JUMPIFNOT                        R4 ; [+4]
       11 MOVE                             R5 R4
       12 LOADNIL                          R6
       13 CALL                             R5 1 0
       14 RETURN                           R0 0
       15 GETTABLEKS                       R5 R3 K1 ["CellProps"]
       17 GETTABLEKS                       R5 R5 K3 ["SelectVersion"]
       19 JUMPIFEQ                         R5 R0 ; [+5]
       21 JUMPIFNOT                        R4 ; [+3]
       22 MOVE                             R5 R4
       23 MOVE                             R6 R0
       24 CALL                             R5 1 0
       25 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["props"]
        6 GETTABLEKS                       R1 R1 K1 ["CellProps"]
        8 GETTABLEKS                       R1 R1 K2 ["SupportsVersionNotes"]
       10 JUMPIF                           R1 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K0 ["props"]
       15 GETTABLEKS                       R2 R1 K1 ["CellProps"]
       17 GETTABLEKS                       R2 R2 K3 ["OnClickDesc"]
       19 GETUPVAL                         R3 1
       20 DUPTABLE                         R5 K5 [{"inputText"}]
       21 GETUPVAL                         R7 1
       22 GETTABLEKS                       R7 R7 K0 ["props"]
       24 GETTABLEKS                       R7 R7 K6 ["ColumnIndex"]
       26 JUMPIFNOTEQKN                    R7 K7 [2] ; [+9]
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K0 ["props"]
       31 GETTABLEKS                       R6 R6 K8 ["Value"]
       33 GETTABLEKS                       R6 R6 K9 ["versionDescription"]
       35 JUMP                             ; [+1]
       36 LOADK                            R6 K10 [""]
       37 SETTABLEKS                       R6 R5 K4 ["inputText"]
       39 NAMECALL                         R3 R3 K11 ["setState"]
       41 CALL                             R3 2 0
       42 GETTABLEKS                       R3 R1 K1 ["CellProps"]
       44 GETTABLEKS                       R3 R3 K12 ["OpenInputKey"]
       46 JUMPIFEQ                         R3 R0 ; [+9]
       48 JUMPIFNOT                        R2 ; [+7]
       49 MOVE                             R3 R2
       50 MOVE                             R4 R0
       51 GETTABLEKS                       R5 R1 K1 ["CellProps"]
       53 GETTABLEKS                       R5 R5 K13 ["PreviousInput"]
       55 CALL                             R3 2 0
       56 GETTABLEKS                       R3 R1 K1 ["CellProps"]
       58 GETTABLEKS                       R3 R3 K14 ["SetPreviousInput"]
       60 GETUPVAL                         R4 1
       61 GETTABLEKS                       R4 R4 K15 ["state"]
       63 GETTABLEKS                       R4 R4 K4 ["inputText"]
       65 CALL                             R3 1 0
       66 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["CellProps"]
        5 GETTABLEKS                       R0 R0 K2 ["OnClickDesc"]
        7 JUMPIFNOT                        R0 ; [+10]
        8 MOVE                             R1 R0
        9 LOADN                            R2 -1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["props"]
       13 GETTABLEKS                       R3 R3 K1 ["CellProps"]
       15 GETTABLEKS                       R3 R3 K3 ["PreviousInput"]
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"inputText"}]
        2 SETTABLEKS                       R0 R3 K0 ["inputText"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["props"]
       10 GETTABLEKS                       R1 R1 K4 ["CellProps"]
       12 GETTABLEKS                       R1 R1 K5 ["SetPreviousInput"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K1 [{"inputText"}]
        1 GETTABLEKS                       R3 R0 K2 ["props"]
        3 GETTABLEKS                       R3 R3 K3 ["ColumnIndex"]
        5 JUMPIFNOTEQKN                    R3 K4 [2] ; [+15]
        7 GETTABLEKS                       R3 R0 K2 ["props"]
        9 GETTABLEKS                       R3 R3 K5 ["Value"]
       11 GETTABLEKS                       R3 R3 K6 ["versionDescription"]
       13 JUMPIFNOT                        R3 ; [+7]
       14 GETTABLEKS                       R2 R0 K2 ["props"]
       16 GETTABLEKS                       R2 R2 K5 ["Value"]
       18 GETTABLEKS                       R2 R2 K6 ["versionDescription"]
       20 JUMP                             ; [+1]
       21 LOADK                            R2 K7 [""]
       22 SETTABLEKS                       R2 R1 K0 ["inputText"]
       24 SETTABLEKS                       R1 R0 K8 ["state"]
       26 LOADB                            R1 0
       27 SETTABLEKS                       R1 R0 K9 ["hasError"]
       29 NEWCLOSURE                       R1 P0
       30 CAPTURE                          VAL R0
       31 SETTABLEKS                       R1 R0 K10 ["onCheck"]
       33 NEWCLOSURE                       R1 P1
       34 CAPTURE                          UPVAL U0
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R1 R0 K11 ["onClickDesc"]
       38 NEWCLOSURE                       R1 P2
       39 CAPTURE                          VAL R0
       40 SETTABLEKS                       R1 R0 K12 ["onClickOut"]
       42 NEWCLOSURE                       R1 P3
       43 CAPTURE                          VAL R0
       44 SETTABLEKS                       R1 R0 K13 ["onTextChanged"]
       46 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["Localization"]
        9 NAMECALL                         R2 R2 K3 ["use"]
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K4 ["createElement"]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K5 ["View"]
       18 DUPTABLE                         R5 K9 [{["tag"] = "row align-y-center gap-small padding-top-small padding-bottom-xsmall auto-xy", ["LayoutOrder"]}]
       19 GETTABLEKS                       R6 R0 K8 ["LayoutOrder"]
       21 SETTABLEKS                       R6 R5 K8 ["LayoutOrder"]
       23 DUPTABLE                         R6 K12 [{"Icon", "Text"}]
       24 GETUPVAL                         R7 2
       25 GETTABLEKS                       R7 R7 K4 ["createElement"]
       27 GETUPVAL                         R8 0
       28 GETTABLEKS                       R8 R8 K10 ["Icon"]
       30 DUPTABLE                         R9 K17 [{"name", "size", "variant", "style"}]
       31 GETUPVAL                         R10 0
       32 GETTABLEKS                       R10 R10 K18 ["Enums"]
       34 GETTABLEKS                       R10 R10 K19 ["IconName"]
       36 GETTABLEKS                       R10 R10 K20 ["TriangleExclamation"]
       38 SETTABLEKS                       R10 R9 K13 ["name"]
       40 GETUPVAL                         R10 0
       41 GETTABLEKS                       R10 R10 K18 ["Enums"]
       43 GETTABLEKS                       R10 R10 K21 ["IconSize"]
       45 GETTABLEKS                       R10 R10 K22 ["Small"]
       47 SETTABLEKS                       R10 R9 K14 ["size"]
       49 GETUPVAL                         R10 0
       50 GETTABLEKS                       R10 R10 K18 ["Enums"]
       52 GETTABLEKS                       R10 R10 K23 ["IconVariant"]
       54 GETTABLEKS                       R10 R10 K24 ["Filled"]
       56 SETTABLEKS                       R10 R9 K15 ["variant"]
       58 GETTABLEKS                       R10 R1 K25 ["Color"]
       60 GETTABLEKS                       R10 R10 K26 ["System"]
       62 GETTABLEKS                       R10 R10 K27 ["Warning"]
       64 SETTABLEKS                       R10 R9 K16 ["style"]
       66 CALL                             R7 2 1
       67 SETTABLEKS                       R7 R6 K10 ["Icon"]
       69 GETUPVAL                         R7 2
       70 GETTABLEKS                       R7 R7 K4 ["createElement"]
       72 GETUPVAL                         R8 0
       73 GETTABLEKS                       R8 R8 K11 ["Text"]
       75 DUPTABLE                         R9 K29 [{["tag"] = "auto-xy text-body-medium content-system-warning", ["Text"]}]
       76 LOADK                            R12 K30 ["AssetConfigVersions"]
       77 LOADK                            R13 K31 ["VersionRestricted"]
       78 NAMECALL                         R10 R2 K32 ["getText"]
       80 CALL                             R10 3 1
       81 SETTABLEKS                       R10 R9 K11 ["Text"]
       83 CALL                             R7 2 1
       84 SETTABLEKS                       R7 R6 K11 ["Text"]
       86 CALL                             R3 3 -1
       87 RETURN                           R3 -1

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R2 K1 ["Value"]
        4 GETTABLEKS                       R2 R2 K2 ["moderationState"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K3 ["MODERATION_STATE_REJECTED"]
        9 JUMPIFEQ                         R2 R3 ; [+3]
       11 LOADNIL                          R2
       12 RETURN                           R2 1
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K4 ["createElement"]
       16 GETUPVAL                         R3 2
       17 DUPTABLE                         R4 K6 [{"LayoutOrder"}]
       18 SETTABLEKS                       R1 R4 K5 ["LayoutOrder"]
       20 CALL                             R2 2 -1
       21 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CellProps"]
        3 GETTABLEKS                       R0 R0 K1 ["ErrorCallback"]
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K0 ["CellProps"]
       10 GETTABLEKS                       R0 R0 K2 ["CloseInput"]
       12 LOADB                            R1 1
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CellProps"]
        3 GETTABLEKS                       R0 R0 K1 ["CloseInput"]
        5 LOADB                            R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CellProps"]
        3 GETTABLEKS                       R0 R0 K1 ["CloseInput"]
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CellProps"]
        3 GETTABLEKS                       R0 R0 K1 ["CloseInput"]
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClickDesc"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Value"]
        6 GETTABLEKS                       R1 R1 K2 ["assetVersionNumber"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClickDesc"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Value"]
        6 GETTABLEKS                       R1 R1 K2 ["assetVersionNumber"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Value"]
        6 GETTABLEKS                       R3 R3 K3 ["versionDescription"]
        8 JUMPIFNOT                        R3 ; [+8]
        9 GETIMPORT                        R3 K6 [string.find]
       11 GETTABLEKS                       R4 R1 K2 ["Value"]
       13 GETTABLEKS                       R4 R4 K3 ["versionDescription"]
       15 LOADK                            R5 K7 ["\n"]
       16 CALL                             R3 2 1
       17 LOADNIL                          R4
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K8 ["new"]
       21 CALL                             R5 0 1
       22 GETTABLEKS                       R7 R2 K10 ["inputText"]
       24 ORK                              R6 R7 K9 [""]
       25 GETTABLEKS                       R7 R1 K11 ["CellProps"]
       27 GETTABLEKS                       R7 R7 K12 ["ErrorCallback"]
       29 JUMPIFNOT                        R7 ; [+55]
       30 LENGTH                           R7 R6
       31 GETUPVAL                         R8 1
       32 GETTABLEKS                       R8 R8 K13 ["PACKAGE_NOTE_CHARACTER_LIMIT"]
       34 JUMPIFNOTLT                      R8 R7 ; [+26]
       36 GETTABLEKS                       R7 R0 K14 ["hasError"]
       38 JUMPIF                           R7 ; [+46]
       39 LOADB                            R7 1
       40 SETTABLEKS                       R7 R0 K14 ["hasError"]
       42 GETTABLEKS                       R7 R1 K11 ["CellProps"]
       44 GETTABLEKS                       R7 R7 K12 ["ErrorCallback"]
       46 GETTABLEKS                       R8 R0 K14 ["hasError"]
       48 CALL                             R7 1 0
       49 GETTABLEKS                       R7 R1 K11 ["CellProps"]
       51 GETTABLEKS                       R7 R7 K15 ["SetVersionError"]
       53 GETTABLEKS                       R8 R1 K2 ["Value"]
       55 GETTABLEKS                       R8 R8 K16 ["assetVersionNumber"]
       57 GETTABLEKS                       R9 R0 K14 ["hasError"]
       59 CALL                             R7 2 0
       60 JUMP                             ; [+24]
       61 GETTABLEKS                       R7 R0 K14 ["hasError"]
       63 JUMPIFNOT                        R7 ; [+21]
       64 LOADB                            R7 0
       65 SETTABLEKS                       R7 R0 K14 ["hasError"]
       67 GETTABLEKS                       R7 R1 K11 ["CellProps"]
       69 GETTABLEKS                       R7 R7 K12 ["ErrorCallback"]
       71 GETTABLEKS                       R8 R0 K14 ["hasError"]
       73 CALL                             R7 1 0
       74 GETTABLEKS                       R7 R1 K11 ["CellProps"]
       76 GETTABLEKS                       R7 R7 K15 ["SetVersionError"]
       78 GETTABLEKS                       R8 R1 K2 ["Value"]
       80 GETTABLEKS                       R8 R8 K16 ["assetVersionNumber"]
       82 GETTABLEKS                       R9 R0 K14 ["hasError"]
       84 CALL                             R7 2 0
       85 LENGTH                           R8 R6
       86 GETUPVAL                         R9 1
       87 GETTABLEKS                       R9 R9 K13 ["PACKAGE_NOTE_CHARACTER_LIMIT"]
       89 JUMPIFLT                         R9 R8 ; [+2]
       91 LOADB                            R7 0 +1
       92 LOADB                            R7 1
       93 JUMPIFNOT                        R3 ; [+15]
       94 GETIMPORT                        R8 K18 [string.format]
       96 LOADK                            R9 K19 ["%s..."]
       97 GETTABLEKS                       R11 R1 K2 ["Value"]
       99 GETTABLEKS                       R11 R11 K3 ["versionDescription"]
      101 LOADN                            R12 0
      102 SUBK                             R13 R3 K20 [1]
      103 FASTCALL                         STRING_SUB ; [+2]
      104 GETIMPORT                        R10 K22 [string.sub]
      106 CALL                             R10 3 1
      107 CALL                             R8 2 1
      108 MOVE                             R4 R8
      109 GETTABLEKS                       R9 R1 K11 ["CellProps"]
      111 GETTABLEKS                       R9 R9 K23 ["OpenInputKey"]
      113 GETTABLEKS                       R10 R1 K2 ["Value"]
      115 GETTABLEKS                       R10 R10 K16 ["assetVersionNumber"]
      117 JUMPIFNOTEQ                      R9 R10 ; [+247]
      119 GETUPVAL                         R8 2
      120 GETTABLEKS                       R8 R8 K24 ["createElement"]
      122 LOADK                            R9 K25 ["Frame"]
      123 DUPTABLE                         R10 K31 [{["AutomaticSize"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      124 GETIMPORT                        R11 K34 [Enum.AutomaticSize.XY]
      126 SETTABLEKS                       R11 R10 K26 ["AutomaticSize"]
      128 GETIMPORT                        R11 K37 [UDim2.fromScale]
      130 LOADN                            R12 1
      131 LOADK                            R13 K38 [0.9]
      132 CALL                             R11 2 1
      133 SETTABLEKS                       R11 R10 K27 ["Size"]
      135 DUPTABLE                         R11 K41 [{"InputBox", "CounterText"}]
      136 GETUPVAL                         R12 2
      137 GETTABLEKS                       R12 R12 K24 ["createElement"]
      139 GETUPVAL                         R13 3
      140 DUPTABLE                         R14 K51 [{["Text"], ["OnTextChanged"], ["PlaceholderText"], ["MultiLine"] = True, ["Size"], ["Style"] = "BorderBox", ["StyleModifier"], ["MaxLength"]}]
      141 GETTABLEKS                       R16 R2 K10 ["inputText"]
      143 ORK                              R15 R16 K9 [""]
      144 SETTABLEKS                       R15 R14 K42 ["Text"]
      146 GETTABLEKS                       R15 R0 K52 ["onTextChanged"]
      148 SETTABLEKS                       R15 R14 K43 ["OnTextChanged"]
      150 GETTABLEKS                       R15 R1 K53 ["Localization"]
      152 LOADK                            R17 K54 ["AssetConfigVersions"]
      153 LOADK                            R18 K55 ["DescribeChanges"]
      154 NAMECALL                         R15 R15 K56 ["getText"]
      156 CALL                             R15 3 1
      157 SETTABLEKS                       R15 R14 K44 ["PlaceholderText"]
      159 GETIMPORT                        R15 K37 [UDim2.fromScale]
      161 LOADK                            R16 K57 [0.995]
      162 LOADK                            R17 K58 [0.85]
      163 CALL                             R15 2 1
      164 SETTABLEKS                       R15 R14 K27 ["Size"]
      166 JUMPIFNOT                        R7 ; [+4]
      167 GETUPVAL                         R15 4
      168 GETTABLEKS                       R15 R15 K59 ["Error"]
      170 JUMP                             ; [+1]
      171 LOADNIL                          R15
      172 SETTABLEKS                       R15 R14 K49 ["StyleModifier"]
      174 GETUPVAL                         R15 1
      175 GETTABLEKS                       R15 R15 K13 ["PACKAGE_NOTE_CHARACTER_LIMIT"]
      177 SETTABLEKS                       R15 R14 K50 ["MaxLength"]
      179 CALL                             R12 2 1
      180 SETTABLEKS                       R12 R11 K39 ["InputBox"]
      182 GETUPVAL                         R12 2
      183 GETTABLEKS                       R12 R12 K24 ["createElement"]
      185 LOADK                            R13 K25 ["Frame"]
      186 DUPTABLE                         R14 K60 [{["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["Size"]}]
      187 GETIMPORT                        R15 K37 [UDim2.fromScale]
      189 LOADK                            R16 K57 [0.995]
      190 LOADN                            R17 1
      191 CALL                             R15 2 1
      192 SETTABLEKS                       R15 R14 K27 ["Size"]
      194 DUPTABLE                         R15 K64 [{"UIListLayout", "DiscardButton", "SubmitButton"}]
      195 GETUPVAL                         R16 2
      196 GETTABLEKS                       R16 R16 K24 ["createElement"]
      198 LOADK                            R17 K61 ["UIListLayout"]
      199 DUPTABLE                         R18 K70 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
      200 GETIMPORT                        R19 K72 [Enum.FillDirection.Horizontal]
      202 SETTABLEKS                       R19 R18 K65 ["FillDirection"]
      204 GETIMPORT                        R19 K74 [Enum.HorizontalAlignment.Right]
      206 SETTABLEKS                       R19 R18 K66 ["HorizontalAlignment"]
      208 GETIMPORT                        R19 K76 [Enum.VerticalAlignment.Bottom]
      210 SETTABLEKS                       R19 R18 K67 ["VerticalAlignment"]
      212 GETIMPORT                        R19 K78 [Enum.SortOrder.LayoutOrder]
      214 SETTABLEKS                       R19 R18 K68 ["SortOrder"]
      216 GETIMPORT                        R19 K80 [UDim.new]
      218 LOADN                            R20 0
      219 LOADN                            R21 5
      220 CALL                             R19 2 1
      221 SETTABLEKS                       R19 R18 K69 ["Padding"]
      223 CALL                             R16 2 1
      224 SETTABLEKS                       R16 R15 K61 ["UIListLayout"]
      226 GETUPVAL                         R16 2
      227 GETTABLEKS                       R16 R16 K24 ["createElement"]
      229 GETUPVAL                         R17 5
      230 GETUPVAL                         R19 6
      231 CALL                             R19 0 1
      232 JUMPIFNOT                        R19 ; [+22]
      233 DUPTABLE                         R18 K83 [{["Text"], ["Size"], ["Style"] = "Round", ["OnClick"]}]
      234 GETTABLEKS                       R19 R1 K53 ["Localization"]
      236 LOADK                            R21 K84 ["General"]
      237 LOADK                            R22 K85 ["Discard"]
      238 NAMECALL                         R19 R19 K56 ["getText"]
      240 CALL                             R19 3 1
      241 SETTABLEKS                       R19 R18 K42 ["Text"]
      243 GETIMPORT                        R19 K37 [UDim2.fromScale]
      245 LOADK                            R20 K86 [0.125]
      246 LOADK                            R21 K86 [0.125]
      247 CALL                             R19 2 1
      248 SETTABLEKS                       R19 R18 K27 ["Size"]
      250 NEWCLOSURE                       R19 P0
      251 CAPTURE                          VAL R1
      252 SETTABLEKS                       R19 R18 K82 ["OnClick"]
      254 JUMP                             ; [+31]
      255 DUPTABLE                         R18 K89 [{["BorderSizePixel"] = 0, ["Text"], ["Size"], ["TextSize"], ["BackgroundTransparency"] = 1, ["Font"], ["Style"] = "Round", ["OnClick"]}]
      256 GETTABLEKS                       R19 R1 K53 ["Localization"]
      258 LOADK                            R21 K84 ["General"]
      259 LOADK                            R22 K85 ["Discard"]
      260 NAMECALL                         R19 R19 K56 ["getText"]
      262 CALL                             R19 3 1
      263 SETTABLEKS                       R19 R18 K42 ["Text"]
      265 GETIMPORT                        R19 K37 [UDim2.fromScale]
      267 LOADK                            R20 K86 [0.125]
      268 LOADK                            R21 K86 [0.125]
      269 CALL                             R19 2 1
      270 SETTABLEKS                       R19 R18 K27 ["Size"]
      272 GETUPVAL                         R19 7
      273 GETTABLEKS                       R19 R19 K90 ["FONT_SIZE_LARGE"]
      275 SETTABLEKS                       R19 R18 K87 ["TextSize"]
      277 GETUPVAL                         R19 7
      278 GETTABLEKS                       R19 R19 K91 ["FONT"]
      280 SETTABLEKS                       R19 R18 K88 ["Font"]
      282 NEWCLOSURE                       R19 P1
      283 CAPTURE                          VAL R1
      284 SETTABLEKS                       R19 R18 K82 ["OnClick"]
      286 CALL                             R16 2 1
      287 SETTABLEKS                       R16 R15 K62 ["DiscardButton"]
      289 GETUPVAL                         R16 2
      290 GETTABLEKS                       R16 R16 K24 ["createElement"]
      292 GETUPVAL                         R17 5
      293 GETUPVAL                         R19 6
      294 CALL                             R19 0 1
      295 JUMPIFNOT                        R19 ; [+22]
      296 DUPTABLE                         R18 K93 [{["Text"], ["Size"], ["Style"] = "RoundPrimary", ["OnClick"]}]
      297 GETTABLEKS                       R19 R1 K53 ["Localization"]
      299 LOADK                            R21 K94 ["Common"]
      300 LOADK                            R22 K95 ["Submit"]
      301 NAMECALL                         R19 R19 K56 ["getText"]
      303 CALL                             R19 3 1
      304 SETTABLEKS                       R19 R18 K42 ["Text"]
      306 GETIMPORT                        R19 K37 [UDim2.fromScale]
      308 LOADK                            R20 K86 [0.125]
      309 LOADK                            R21 K86 [0.125]
      310 CALL                             R19 2 1
      311 SETTABLEKS                       R19 R18 K27 ["Size"]
      313 NEWCLOSURE                       R19 P2
      314 CAPTURE                          VAL R1
      315 SETTABLEKS                       R19 R18 K82 ["OnClick"]
      317 JUMP                             ; [+39]
      318 DUPTABLE                         R18 K96 [{["BorderSizePixel"] = 0, ["Text"], ["Size"], ["TextSize"], ["BackgroundTransparency"] = 1, ["Font"], ["Style"] = "RoundPrimary", ["StyleModifier"], ["OnClick"]}]
      319 GETTABLEKS                       R19 R1 K53 ["Localization"]
      321 LOADK                            R21 K94 ["Common"]
      322 LOADK                            R22 K95 ["Submit"]
      323 NAMECALL                         R19 R19 K56 ["getText"]
      325 CALL                             R19 3 1
      326 SETTABLEKS                       R19 R18 K42 ["Text"]
      328 GETIMPORT                        R19 K37 [UDim2.fromScale]
      330 LOADK                            R20 K86 [0.125]
      331 LOADK                            R21 K86 [0.125]
      332 CALL                             R19 2 1
      333 SETTABLEKS                       R19 R18 K27 ["Size"]
      335 GETUPVAL                         R19 7
      336 GETTABLEKS                       R19 R19 K90 ["FONT_SIZE_LARGE"]
      338 SETTABLEKS                       R19 R18 K87 ["TextSize"]
      340 GETUPVAL                         R19 7
      341 GETTABLEKS                       R19 R19 K91 ["FONT"]
      343 SETTABLEKS                       R19 R18 K88 ["Font"]
      345 JUMPIFNOT                        R7 ; [+4]
      346 GETUPVAL                         R19 4
      347 GETTABLEKS                       R19 R19 K97 ["Disabled"]
      349 JUMPIF                           R19 ; [+1]
      350 LOADNIL                          R19
      351 SETTABLEKS                       R19 R18 K49 ["StyleModifier"]
      353 NEWCLOSURE                       R19 P3
      354 CAPTURE                          VAL R1
      355 SETTABLEKS                       R19 R18 K82 ["OnClick"]
      357 CALL                             R16 2 1
      358 SETTABLEKS                       R16 R15 K63 ["SubmitButton"]
      360 CALL                             R12 3 1
      361 SETTABLEKS                       R12 R11 K40 ["CounterText"]
      363 CALL                             R8 3 1
      364 RETURN                           R8 1
      365 GETUPVAL                         R9 8
      366 CALL                             R9 0 1
      367 JUMPIFNOT                        R9 ; [+18]
      368 GETTABLEKS                       R9 R1 K11 ["CellProps"]
      370 GETTABLEKS                       R9 R9 K98 ["SupportsVersionNotes"]
      372 JUMPIF                           R9 ; [+13]
      373 GETTABLEKS                       R9 R1 K2 ["Value"]
      375 GETTABLEKS                       R9 R9 K3 ["versionDescription"]
      377 JUMPIFEQKS                       R9 K9 [""] ; [+6]
      379 GETTABLEKS                       R9 R1 K2 ["Value"]
      381 GETTABLEKS                       R9 R9 K3 ["versionDescription"]
      383 JUMPIF                           R9 ; [+2]
      384 LOADNIL                          R8
      385 RETURN                           R8 1
      386 GETTABLEKS                       R9 R1 K2 ["Value"]
      388 GETTABLEKS                       R9 R9 K3 ["versionDescription"]
      390 JUMPIFEQKS                       R9 K9 [""] ; [+6]
      392 GETTABLEKS                       R9 R1 K2 ["Value"]
      394 GETTABLEKS                       R9 R9 K3 ["versionDescription"]
      396 JUMPIF                           R9 ; [+49]
      397 GETUPVAL                         R8 2
      398 GETTABLEKS                       R8 R8 K24 ["createElement"]
      400 GETUPVAL                         R9 9
      401 DUPTABLE                         R10 K100 [{"Style", "Text", "Position", "OnClick"}]
      402 DUPTABLE                         R11 K104 [{["Font"], ["TextSize"], ["ForceUnderline"] = True, ["ShowUnderline"] = True, ["TextColor"]}]
      403 GETUPVAL                         R12 7
      404 GETTABLEKS                       R12 R12 K91 ["FONT"]
      406 SETTABLEKS                       R12 R11 K88 ["Font"]
      408 GETUPVAL                         R12 7
      409 GETTABLEKS                       R12 R12 K90 ["FONT_SIZE_LARGE"]
      411 SETTABLEKS                       R12 R11 K87 ["TextSize"]
      413 GETTABLEKS                       R12 R1 K11 ["CellProps"]
      415 GETTABLEKS                       R12 R12 K105 ["Theme"]
      417 GETTABLEKS                       R12 R12 K106 ["textColor"]
      419 SETTABLEKS                       R12 R11 K103 ["TextColor"]
      421 SETTABLEKS                       R11 R10 K47 ["Style"]
      423 GETTABLEKS                       R11 R1 K53 ["Localization"]
      425 LOADK                            R13 K54 ["AssetConfigVersions"]
      426 LOADK                            R14 K107 ["AddNote"]
      427 NAMECALL                         R11 R11 K56 ["getText"]
      429 CALL                             R11 3 1
      430 SETTABLEKS                       R11 R10 K42 ["Text"]
      432 GETIMPORT                        R11 K109 [UDim2.fromOffset]
      434 LOADN                            R12 2
      435 LOADN                            R13 5
      436 CALL                             R11 2 1
      437 SETTABLEKS                       R11 R10 K99 ["Position"]
      439 NEWCLOSURE                       R11 P4
      440 CAPTURE                          VAL R0
      441 CAPTURE                          VAL R1
      442 SETTABLEKS                       R11 R10 K82 ["OnClick"]
      444 CALL                             R8 2 1
      445 RETURN                           R8 1
      446 GETUPVAL                         R8 2
      447 GETTABLEKS                       R8 R8 K24 ["createElement"]
      449 GETUPVAL                         R9 9
      450 DUPTABLE                         R10 K113 [{"Style", "Text", "TextWrapped", "Position", "TextXAlignment", "TextYAlignment", "OnClick"}]
      451 DUPTABLE                         R11 K114 [{"Font", "TextSize", "TextColor"}]
      452 GETUPVAL                         R12 7
      453 GETTABLEKS                       R12 R12 K91 ["FONT"]
      455 SETTABLEKS                       R12 R11 K88 ["Font"]
      457 GETUPVAL                         R12 7
      458 GETTABLEKS                       R12 R12 K90 ["FONT_SIZE_LARGE"]
      460 SETTABLEKS                       R12 R11 K87 ["TextSize"]
      462 JUMPIFNOT                        R7 ; [+7]
      463 GETTABLEKS                       R12 R1 K11 ["CellProps"]
      465 GETTABLEKS                       R12 R12 K105 ["Theme"]
      467 GETTABLEKS                       R12 R12 K115 ["errorColor"]
      469 JUMP                             ; [+6]
      470 GETTABLEKS                       R12 R1 K11 ["CellProps"]
      472 GETTABLEKS                       R12 R12 K105 ["Theme"]
      474 GETTABLEKS                       R12 R12 K106 ["textColor"]
      476 SETTABLEKS                       R12 R11 K103 ["TextColor"]
      478 SETTABLEKS                       R11 R10 K47 ["Style"]
      480 JUMPIFNOT                        R3 ; [+2]
      481 MOVE                             R11 R4
      482 JUMP                             ; [+4]
      483 GETTABLEKS                       R11 R1 K2 ["Value"]
      485 GETTABLEKS                       R11 R11 K3 ["versionDescription"]
      487 SETTABLEKS                       R11 R10 K42 ["Text"]
      489 JUMPIFNOT                        R3 ; [+2]
      490 LOADNIL                          R11
      491 JUMP                             ; [+1]
      492 LOADB                            R11 1
      493 SETTABLEKS                       R11 R10 K110 ["TextWrapped"]
      495 GETIMPORT                        R11 K109 [UDim2.fromOffset]
      497 LOADN                            R12 2
      498 LOADN                            R13 1
      499 CALL                             R11 2 1
      500 SETTABLEKS                       R11 R10 K99 ["Position"]
      502 GETIMPORT                        R11 K117 [Enum.TextXAlignment.Left]
      504 SETTABLEKS                       R11 R10 K111 ["TextXAlignment"]
      506 GETIMPORT                        R11 K119 [Enum.TextYAlignment.Top]
      508 SETTABLEKS                       R11 R10 K112 ["TextYAlignment"]
      510 NEWCLOSURE                       R11 P5
      511 CAPTURE                          VAL R0
      512 CAPTURE                          VAL R1
      513 SETTABLEKS                       R11 R10 K82 ["OnClick"]
      515 CALL                             R8 2 1
      516 RETURN                           R8 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onClickDesc"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["assetVersionNumber"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onCheck"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R0 3 0
        7 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onCheck"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R0 3 0
        7 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Value"]
        4 GETTABLEKS                       R3 R1 K2 ["Style"]
        6 GETTABLEKS                       R4 R1 K3 ["Width"]
        8 JUMPIF                           R4 ; [+8]
        9 GETIMPORT                        R4 K6 [UDim.new]
       11 GETTABLEKS                       R7 R1 K8 ["Columns"]
       13 LENGTH                           R6 R7
       14 DIVRK                            R5 K7 [1] R6
       15 LOADN                            R6 0
       16 CALL                             R4 2 1
       17 GETTABLEKS                       R5 R1 K9 ["CellProps"]
       19 GETTABLEKS                       R5 R5 K10 ["Theme"]
       21 GETTABLEKS                       R6 R1 K9 ["CellProps"]
       23 GETTABLEKS                       R6 R6 K11 ["CurrentVersion"]
       25 GETTABLEKS                       R7 R1 K9 ["CellProps"]
       27 GETTABLEKS                       R7 R7 K12 ["SelectVersion"]
       29 GETTABLEKS                       R8 R1 K9 ["CellProps"]
       31 GETTABLEKS                       R8 R8 K13 ["OpenInputKey"]
       33 GETTABLEKS                       R9 R3 K14 ["BackgroundOdd"]
       35 GETTABLEKS                       R10 R1 K9 ["CellProps"]
       37 GETTABLEKS                       R10 R10 K15 ["IdsToUsernames"]
       39 GETUPVAL                         R11 0
       40 GETTABLEKS                       R11 R11 K5 ["new"]
       42 CALL                             R11 0 1
       43 LOADNIL                          R12
       44 FASTCALL1                        TYPEOF R2 ; [+3]
       45 MOVE                             R14 R2
       46 GETIMPORT                        R13 K17 [typeof]
       48 CALL                             R13 1 1
       49 JUMPIFNOTEQKS                    R13 K18 ["number"] ; [+15]
       51 FASTCALL1                        MATH_FLOOR R2 ; [+3]
       52 MOVE                             R14 R2
       53 GETIMPORT                        R13 K21 [math.floor]
       55 CALL                             R13 1 1
       56 JUMPIFEQ                         R13 R2 ; [+8]
       58 LOADK                            R13 K22 ["%.3f"]
       59 MOVE                             R15 R2
       60 NAMECALL                         R13 R13 K23 ["format"]
       62 CALL                             R13 2 1
       63 MOVE                             R12 R13
       64 JUMP                             ; [+6]
       65 FASTCALL1                        TOSTRING R2 ; [+3]
       66 MOVE                             R14 R2
       67 GETIMPORT                        R13 K25 [tostring]
       69 CALL                             R13 1 1
       70 MOVE                             R12 R13
       71 GETTABLEKS                       R13 R1 K26 ["ColumnIndex"]
       73 GETUPVAL                         R14 1
       74 GETTABLEKS                       R14 R14 K27 ["Version"]
       76 JUMPIFNOTEQ                      R13 R14 ; [+229]
       78 JUMPIFEQ                         R2 R6 ; [+2]
       80 LOADB                            R13 0 +1
       81 LOADB                            R13 1
       82 JUMPIFEQKN                       R8 K28 [-1] ; [+126]
       84 GETUPVAL                         R14 2
       85 GETTABLEKS                       R14 R14 K29 ["createElement"]
       87 GETUPVAL                         R15 3
       88 DUPTABLE                         R16 K40 [{["LayoutOrder"], ["Padding"] = 5, ["Style"] = "Box", ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["Size"], ["ClipsDescendants"] = True}]
       89 GETTABLEKS                       R17 R1 K26 ["ColumnIndex"]
       91 SETTABLEKS                       R17 R16 K30 ["LayoutOrder"]
       93 SETTABLEKS                       R9 R16 K34 ["BackgroundColor3"]
       95 GETTABLEKS                       R17 R3 K41 ["Border"]
       97 SETTABLEKS                       R17 R16 K36 ["BorderColor3"]
       99 GETIMPORT                        R17 K43 [UDim2.new]
      101 GETTABLEKS                       R18 R4 K44 ["Scale"]
      103 GETTABLEKS                       R19 R4 K45 ["Offset"]
      105 LOADN                            R20 1
      106 LOADN                            R21 0
      107 CALL                             R17 4 1
      108 SETTABLEKS                       R17 R16 K37 ["Size"]
      110 DUPTABLE                         R17 K47 [{"Container"}]
      111 GETUPVAL                         R18 2
      112 GETTABLEKS                       R18 R18 K29 ["createElement"]
      114 LOADK                            R19 K48 ["ImageButton"]
      115 NEWTABLE                         R20 4 0
      117 GETIMPORT                        R21 K50 [UDim2.fromScale]
      119 LOADN                            R22 1
      120 LOADN                            R23 1
      121 CALL                             R21 2 1
      122 SETTABLEKS                       R21 R20 K37 ["Size"]
      124 LOADN                            R21 1
      125 SETTABLEKS                       R21 R20 K51 ["BackgroundTransparency"]
      127 GETUPVAL                         R21 2
      128 GETTABLEKS                       R21 R21 K52 ["Event"]
      130 GETTABLEKS                       R21 R21 K53 ["Activated"]
      132 GETTABLEKS                       R22 R0 K54 ["onClickOut"]
      134 SETTABLE                         R22 R20 R21
      135 DUPTABLE                         R21 K56 [{"TextFrame"}]
      136 GETUPVAL                         R22 2
      137 GETTABLEKS                       R22 R22 K29 ["createElement"]
      139 LOADK                            R23 K57 ["Frame"]
      140 DUPTABLE                         R24 K59 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
      141 NAMECALL                         R25 R11 K60 ["getNextOrder"]
      143 CALL                             R25 1 1
      144 SETTABLEKS                       R25 R24 K30 ["LayoutOrder"]
      146 DUPTABLE                         R25 K62 [{"Text"}]
      147 GETUPVAL                         R26 2
      148 GETTABLEKS                       R26 R26 K29 ["createElement"]
      150 LOADK                            R27 K63 ["TextLabel"]
      151 DUPTABLE                         R28 K70 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["Position"], ["TextXAlignment"], ["TextYAlignment"]}]
      152 JUMPIFNOT                        R13 ; [+13]
      153 GETIMPORT                        R29 K72 [string.format]
      155 LOADK                            R30 K73 ["%s (%s)"]
      156 MOVE                             R31 R12
      157 GETTABLEKS                       R32 R1 K74 ["Localization"]
      159 LOADK                            R34 K75 ["AssetConfigVersions"]
      160 LOADK                            R35 K76 ["CurrentLabel"]
      161 NAMECALL                         R32 R32 K77 ["getText"]
      163 CALL                             R32 3 -1
      164 CALL                             R29 -1 1
      165 JUMP                             ; [+1]
      166 MOVE                             R29 R12
      167 SETTABLEKS                       R29 R28 K61 ["Text"]
      169 GETTABLEKS                       R29 R5 K78 ["textColor"]
      171 SETTABLEKS                       R29 R28 K64 ["TextColor3"]
      173 GETUPVAL                         R29 4
      174 GETTABLEKS                       R29 R29 K79 ["FONT"]
      176 SETTABLEKS                       R29 R28 K65 ["Font"]
      178 GETUPVAL                         R29 4
      179 GETTABLEKS                       R29 R29 K80 ["FONT_SIZE_LARGE"]
      181 SETTABLEKS                       R29 R28 K66 ["TextSize"]
      183 GETIMPORT                        R29 K82 [UDim2.fromOffset]
      185 LOADN                            R30 2
      186 LOADN                            R31 2
      187 CALL                             R29 2 1
      188 SETTABLEKS                       R29 R28 K67 ["Position"]
      190 GETIMPORT                        R29 K85 [Enum.TextXAlignment.Left]
      192 SETTABLEKS                       R29 R28 K68 ["TextXAlignment"]
      194 GETIMPORT                        R29 K87 [Enum.TextYAlignment.Top]
      196 SETTABLEKS                       R29 R28 K69 ["TextYAlignment"]
      198 CALL                             R26 2 1
      199 SETTABLEKS                       R26 R25 K61 ["Text"]
      201 CALL                             R22 3 1
      202 SETTABLEKS                       R22 R21 K55 ["TextFrame"]
      204 CALL                             R18 3 1
      205 SETTABLEKS                       R18 R17 K46 ["Container"]
      207 CALL                             R14 3 -1
      208 RETURN                           R14 -1
      209 GETUPVAL                         R14 2
      210 GETTABLEKS                       R14 R14 K29 ["createElement"]
      212 GETUPVAL                         R15 3
      213 DUPTABLE                         R16 K40 [{["LayoutOrder"], ["Padding"] = 5, ["Style"] = "Box", ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["Size"], ["ClipsDescendants"] = True}]
      214 GETTABLEKS                       R17 R1 K26 ["ColumnIndex"]
      216 SETTABLEKS                       R17 R16 K30 ["LayoutOrder"]
      218 SETTABLEKS                       R9 R16 K34 ["BackgroundColor3"]
      220 GETTABLEKS                       R17 R3 K41 ["Border"]
      222 SETTABLEKS                       R17 R16 K36 ["BorderColor3"]
      224 GETIMPORT                        R17 K43 [UDim2.new]
      226 GETTABLEKS                       R18 R4 K44 ["Scale"]
      228 GETTABLEKS                       R19 R4 K45 ["Offset"]
      230 LOADN                            R20 1
      231 LOADN                            R21 0
      232 CALL                             R17 4 1
      233 SETTABLEKS                       R17 R16 K37 ["Size"]
      235 DUPTABLE                         R17 K56 [{"TextFrame"}]
      236 GETUPVAL                         R18 2
      237 GETTABLEKS                       R18 R18 K29 ["createElement"]
      239 LOADK                            R19 K57 ["Frame"]
      240 DUPTABLE                         R20 K59 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
      241 NAMECALL                         R21 R11 K60 ["getNextOrder"]
      243 CALL                             R21 1 1
      244 SETTABLEKS                       R21 R20 K30 ["LayoutOrder"]
      246 DUPTABLE                         R21 K62 [{"Text"}]
      247 GETUPVAL                         R22 2
      248 GETTABLEKS                       R22 R22 K29 ["createElement"]
      250 LOADK                            R23 K63 ["TextLabel"]
      251 DUPTABLE                         R24 K70 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["Position"], ["TextXAlignment"], ["TextYAlignment"]}]
      252 JUMPIFNOT                        R13 ; [+13]
      253 GETIMPORT                        R25 K72 [string.format]
      255 LOADK                            R26 K73 ["%s (%s)"]
      256 MOVE                             R27 R12
      257 GETTABLEKS                       R28 R1 K74 ["Localization"]
      259 LOADK                            R30 K75 ["AssetConfigVersions"]
      260 LOADK                            R31 K76 ["CurrentLabel"]
      261 NAMECALL                         R28 R28 K77 ["getText"]
      263 CALL                             R28 3 -1
      264 CALL                             R25 -1 1
      265 JUMP                             ; [+1]
      266 MOVE                             R25 R12
      267 SETTABLEKS                       R25 R24 K61 ["Text"]
      269 GETTABLEKS                       R25 R5 K78 ["textColor"]
      271 SETTABLEKS                       R25 R24 K64 ["TextColor3"]
      273 GETUPVAL                         R25 4
      274 GETTABLEKS                       R25 R25 K79 ["FONT"]
      276 SETTABLEKS                       R25 R24 K65 ["Font"]
      278 GETUPVAL                         R25 4
      279 GETTABLEKS                       R25 R25 K80 ["FONT_SIZE_LARGE"]
      281 SETTABLEKS                       R25 R24 K66 ["TextSize"]
      283 GETIMPORT                        R25 K82 [UDim2.fromOffset]
      285 LOADN                            R26 2
      286 LOADN                            R27 2
      287 CALL                             R25 2 1
      288 SETTABLEKS                       R25 R24 K67 ["Position"]
      290 GETIMPORT                        R25 K85 [Enum.TextXAlignment.Left]
      292 SETTABLEKS                       R25 R24 K68 ["TextXAlignment"]
      294 GETIMPORT                        R25 K87 [Enum.TextYAlignment.Top]
      296 SETTABLEKS                       R25 R24 K69 ["TextYAlignment"]
      298 CALL                             R22 2 1
      299 SETTABLEKS                       R22 R21 K61 ["Text"]
      301 CALL                             R18 3 1
      302 SETTABLEKS                       R18 R17 K55 ["TextFrame"]
      304 CALL                             R14 3 -1
      305 RETURN                           R14 -1
      306 GETTABLEKS                       R13 R1 K26 ["ColumnIndex"]
      308 GETUPVAL                         R14 1
      309 GETTABLEKS                       R14 R14 K88 ["Description"]
      311 JUMPIFNOTEQ                      R13 R14 ; [+482]
      313 GETUPVAL                         R13 5
      314 GETTABLEKS                       R14 R2 K89 ["created"]
      316 LOADK                            R15 K90 ["L LTS"]
      317 GETTABLEKS                       R16 R1 K74 ["Localization"]
      319 NAMECALL                         R16 R16 K91 ["getLocale"]
      321 CALL                             R16 1 -1
      322 CALL                             R13 -1 1
      323 GETTABLEKS                       R15 R2 K92 ["creatorId"]
      325 GETTABLE                         R14 R10 R15
      326 LOADNIL                          R15
      327 JUMPIFNOT                        R14 ; [+8]
      328 GETIMPORT                        R16 K72 [string.format]
      330 LOADK                            R17 K93 ["%s   •   %s"]
      331 MOVE                             R18 R13
      332 MOVE                             R19 R14
      333 CALL                             R16 3 1
      334 MOVE                             R15 R16
      335 JUMP                             ; [+27]
      336 GETTABLEKS                       R16 R2 K94 ["creatorType"]
      338 JUMPIFNOT                        R16 ; [+23]
      339 GETIMPORT                        R17 K96 [Enum.CreatorType]
      341 GETTABLEKS                       R18 R2 K94 ["creatorType"]
      343 GETTABLE                         R16 R17 R18
      344 GETIMPORT                        R17 K98 [Enum.CreatorType.User]
      346 JUMPIFNOTEQ                      R16 R17 ; [+15]
      348 GETIMPORT                        R16 K72 [string.format]
      350 LOADK                            R17 K99 ["%s   •   <i>%s</i>"]
      351 MOVE                             R18 R13
      352 GETTABLEKS                       R19 R1 K74 ["Localization"]
      354 LOADK                            R21 K75 ["AssetConfigVersions"]
      355 LOADK                            R22 K100 ["RevokedUser"]
      356 NAMECALL                         R19 R19 K77 ["getText"]
      358 CALL                             R19 3 -1
      359 CALL                             R16 -1 1
      360 MOVE                             R15 R16
      361 JUMP                             ; [+1]
      362 MOVE                             R15 R13
      363 GETUPVAL                         R16 6
      364 CALL                             R16 0 1
      365 JUMPIFNOT                        R16 ; [+233]
      366 GETUPVAL                         R16 2
      367 GETTABLEKS                       R16 R16 K29 ["createElement"]
      369 LOADK                            R17 K48 ["ImageButton"]
      370 NEWTABLE                         R18 8 0
      372 GETIMPORT                        R19 K43 [UDim2.new]
      374 GETTABLEKS                       R20 R4 K44 ["Scale"]
      376 GETTABLEKS                       R21 R4 K45 ["Offset"]
      378 LOADN                            R22 1
      379 LOADN                            R23 0
      380 CALL                             R19 4 1
      381 SETTABLEKS                       R19 R18 K37 ["Size"]
      383 LOADN                            R19 1
      384 SETTABLEKS                       R19 R18 K51 ["BackgroundTransparency"]
      386 LOADN                            R19 0
      387 SETTABLEKS                       R19 R18 K35 ["BorderSizePixel"]
      389 GETUPVAL                         R19 2
      390 GETTABLEKS                       R19 R19 K52 ["Event"]
      392 GETTABLEKS                       R19 R19 K53 ["Activated"]
      394 NEWCLOSURE                       R20 P0
      395 CAPTURE                          VAL R0
      396 CAPTURE                          VAL R2
      397 SETTABLE                         R20 R18 R19
      398 GETTABLEKS                       R19 R1 K26 ["ColumnIndex"]
      400 SETTABLEKS                       R19 R18 K30 ["LayoutOrder"]
      402 DUPTABLE                         R19 K103 [{"HoverArea", "Pane"}]
      403 GETUPVAL                         R21 7
      404 CALL                             R21 0 1
      405 JUMPIFNOT                        R21 ; [+2]
      406 LOADNIL                          R20
      407 JUMP                             ; [+6]
      408 GETUPVAL                         R20 2
      409 GETTABLEKS                       R20 R20 K29 ["createElement"]
      411 GETUPVAL                         R21 8
      412 DUPTABLE                         R22 K106 [{["Cursor"] = "PointingHand"}]
      413 CALL                             R20 2 1
      414 SETTABLEKS                       R20 R19 K101 ["HoverArea"]
      416 GETUPVAL                         R20 2
      417 GETTABLEKS                       R20 R20 K29 ["createElement"]
      419 GETUPVAL                         R21 3
      420 DUPTABLE                         R22 K107 [{["Padding"] = 5, ["Style"] = "Box", ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"]}]
      421 SETTABLEKS                       R9 R22 K34 ["BackgroundColor3"]
      423 GETTABLEKS                       R23 R3 K41 ["Border"]
      425 SETTABLEKS                       R23 R22 K36 ["BorderColor3"]
      427 DUPTABLE                         R23 K112 [{"UIListLayout", "CreatedFrame", "ModerationWarning", "DescriptionFrame"}]
      428 GETUPVAL                         R24 2
      429 GETTABLEKS                       R24 R24 K29 ["createElement"]
      431 LOADK                            R25 K108 ["UIListLayout"]
      432 DUPTABLE                         R26 K117 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      433 GETIMPORT                        R27 K119 [Enum.FillDirection.Vertical]
      435 SETTABLEKS                       R27 R26 K113 ["FillDirection"]
      437 GETIMPORT                        R27 K120 [Enum.HorizontalAlignment.Left]
      439 SETTABLEKS                       R27 R26 K114 ["HorizontalAlignment"]
      441 GETIMPORT                        R27 K121 [Enum.VerticalAlignment.Top]
      443 SETTABLEKS                       R27 R26 K115 ["VerticalAlignment"]
      445 GETIMPORT                        R27 K122 [Enum.SortOrder.LayoutOrder]
      447 SETTABLEKS                       R27 R26 K116 ["SortOrder"]
      449 CALL                             R24 2 1
      450 SETTABLEKS                       R24 R23 K108 ["UIListLayout"]
      452 GETUPVAL                         R24 2
      453 GETTABLEKS                       R24 R24 K29 ["createElement"]
      455 LOADK                            R25 K57 ["Frame"]
      456 DUPTABLE                         R26 K124 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"], ["AutomaticSize"]}]
      457 NAMECALL                         R27 R11 K60 ["getNextOrder"]
      459 CALL                             R27 1 1
      460 SETTABLEKS                       R27 R26 K30 ["LayoutOrder"]
      462 GETIMPORT                        R27 K126 [Enum.AutomaticSize.XY]
      464 SETTABLEKS                       R27 R26 K123 ["AutomaticSize"]
      466 DUPTABLE                         R27 K128 [{"Created"}]
      467 GETUPVAL                         R28 2
      468 GETTABLEKS                       R28 R28 K29 ["createElement"]
      470 LOADK                            R29 K63 ["TextLabel"]
      471 DUPTABLE                         R30 K131 [{["BorderSizePixel"] = 0, ["RichText"] = True, ["Text"], ["BackgroundTransparency"] = 1, ["AutomaticSize"], ["TextTruncate"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["Position"]}]
      472 SETTABLEKS                       R15 R30 K61 ["Text"]
      474 GETIMPORT                        R31 K126 [Enum.AutomaticSize.XY]
      476 SETTABLEKS                       R31 R30 K123 ["AutomaticSize"]
      478 GETIMPORT                        R31 K133 [Enum.TextTruncate.AtEnd]
      480 SETTABLEKS                       R31 R30 K130 ["TextTruncate"]
      482 GETTABLEKS                       R31 R5 K134 ["dimmedTextColor"]
      484 SETTABLEKS                       R31 R30 K64 ["TextColor3"]
      486 GETUPVAL                         R31 4
      487 GETTABLEKS                       R31 R31 K79 ["FONT"]
      489 SETTABLEKS                       R31 R30 K65 ["Font"]
      491 GETUPVAL                         R31 4
      492 GETTABLEKS                       R31 R31 K80 ["FONT_SIZE_LARGE"]
      494 SETTABLEKS                       R31 R30 K66 ["TextSize"]
      496 GETIMPORT                        R31 K85 [Enum.TextXAlignment.Left]
      498 SETTABLEKS                       R31 R30 K68 ["TextXAlignment"]
      500 GETIMPORT                        R31 K87 [Enum.TextYAlignment.Top]
      502 SETTABLEKS                       R31 R30 K69 ["TextYAlignment"]
      504 GETIMPORT                        R31 K82 [UDim2.fromOffset]
      506 LOADN                            R32 2
      507 LOADN                            R33 2
      508 CALL                             R31 2 1
      509 SETTABLEKS                       R31 R30 K67 ["Position"]
      511 CALL                             R28 2 1
      512 SETTABLEKS                       R28 R27 K127 ["Created"]
      514 CALL                             R24 3 1
      515 SETTABLEKS                       R24 R23 K109 ["CreatedFrame"]
      517 GETUPVAL                         R25 7
      518 CALL                             R25 0 1
      519 JUMPIFNOT                        R25 ; [+7]
      520 NAMECALL                         R26 R11 K60 ["getNextOrder"]
      522 CALL                             R26 1 -1
      523 NAMECALL                         R24 R0 K135 ["createModerationWarning"]
      525 CALL                             R24 -1 1
      526 JUMP                             ; [+1]
      527 LOADNIL                          R24
      528 SETTABLEKS                       R24 R23 K110 ["ModerationWarning"]
      530 GETUPVAL                         R24 2
      531 GETTABLEKS                       R24 R24 K29 ["createElement"]
      533 LOADK                            R25 K57 ["Frame"]
      534 DUPTABLE                         R26 K136 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"], ["Size"]}]
      535 NAMECALL                         R27 R11 K60 ["getNextOrder"]
      537 CALL                             R27 1 1
      538 SETTABLEKS                       R27 R26 K30 ["LayoutOrder"]
      540 GETIMPORT                        R27 K50 [UDim2.fromScale]
      542 LOADN                            R28 1
      543 LOADK                            R29 K137 [0.9]
      544 CALL                             R27 2 1
      545 SETTABLEKS                       R27 R26 K37 ["Size"]
      547 DUPTABLE                         R27 K47 [{"Container"}]
      548 JUMPIFEQKN                       R8 K28 [-1] ; [+37]
      550 GETUPVAL                         R28 2
      551 GETTABLEKS                       R28 R28 K29 ["createElement"]
      553 LOADK                            R29 K48 ["ImageButton"]
      554 NEWTABLE                         R30 4 0
      556 GETIMPORT                        R31 K50 [UDim2.fromScale]
      558 LOADN                            R32 1
      559 LOADN                            R33 1
      560 CALL                             R31 2 1
      561 SETTABLEKS                       R31 R30 K37 ["Size"]
      563 GETIMPORT                        R31 K126 [Enum.AutomaticSize.XY]
      565 SETTABLEKS                       R31 R30 K123 ["AutomaticSize"]
      567 LOADN                            R31 1
      568 SETTABLEKS                       R31 R30 K51 ["BackgroundTransparency"]
      570 GETUPVAL                         R31 2
      571 GETTABLEKS                       R31 R31 K52 ["Event"]
      573 GETTABLEKS                       R31 R31 K53 ["Activated"]
      575 GETTABLEKS                       R32 R0 K54 ["onClickOut"]
      577 SETTABLE                         R32 R30 R31
      578 DUPTABLE                         R31 K139 [{"DescriptionComponent"}]
      579 NAMECALL                         R32 R0 K140 ["createDescriptionComponent"]
      581 CALL                             R32 1 1
      582 SETTABLEKS                       R32 R31 K138 ["DescriptionComponent"]
      584 CALL                             R28 3 1
      585 JUMP                             ; [+3]
      586 NAMECALL                         R28 R0 K140 ["createDescriptionComponent"]
      588 CALL                             R28 1 1
      589 SETTABLEKS                       R28 R27 K46 ["Container"]
      591 CALL                             R24 3 1
      592 SETTABLEKS                       R24 R23 K111 ["DescriptionFrame"]
      594 CALL                             R20 3 1
      595 SETTABLEKS                       R20 R19 K102 ["Pane"]
      597 CALL                             R16 3 -1
      598 RETURN                           R16 -1
      599 GETUPVAL                         R16 2
      600 GETTABLEKS                       R16 R16 K29 ["createElement"]
      602 GETUPVAL                         R17 3
      603 DUPTABLE                         R18 K40 [{["LayoutOrder"], ["Padding"] = 5, ["Style"] = "Box", ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["Size"], ["ClipsDescendants"] = True}]
      604 GETTABLEKS                       R19 R1 K26 ["ColumnIndex"]
      606 SETTABLEKS                       R19 R18 K30 ["LayoutOrder"]
      608 SETTABLEKS                       R9 R18 K34 ["BackgroundColor3"]
      610 GETTABLEKS                       R19 R3 K41 ["Border"]
      612 SETTABLEKS                       R19 R18 K36 ["BorderColor3"]
      614 GETIMPORT                        R19 K43 [UDim2.new]
      616 GETTABLEKS                       R20 R4 K44 ["Scale"]
      618 GETTABLEKS                       R21 R4 K45 ["Offset"]
      620 LOADN                            R22 1
      621 LOADN                            R23 0
      622 CALL                             R19 4 1
      623 SETTABLEKS                       R19 R18 K37 ["Size"]
      625 DUPTABLE                         R19 K112 [{"UIListLayout", "CreatedFrame", "ModerationWarning", "DescriptionFrame"}]
      626 GETUPVAL                         R20 2
      627 GETTABLEKS                       R20 R20 K29 ["createElement"]
      629 LOADK                            R21 K108 ["UIListLayout"]
      630 DUPTABLE                         R22 K117 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      631 GETIMPORT                        R23 K119 [Enum.FillDirection.Vertical]
      633 SETTABLEKS                       R23 R22 K113 ["FillDirection"]
      635 GETIMPORT                        R23 K120 [Enum.HorizontalAlignment.Left]
      637 SETTABLEKS                       R23 R22 K114 ["HorizontalAlignment"]
      639 GETIMPORT                        R23 K121 [Enum.VerticalAlignment.Top]
      641 SETTABLEKS                       R23 R22 K115 ["VerticalAlignment"]
      643 GETIMPORT                        R23 K122 [Enum.SortOrder.LayoutOrder]
      645 SETTABLEKS                       R23 R22 K116 ["SortOrder"]
      647 CALL                             R20 2 1
      648 SETTABLEKS                       R20 R19 K108 ["UIListLayout"]
      650 GETUPVAL                         R20 2
      651 GETTABLEKS                       R20 R20 K29 ["createElement"]
      653 LOADK                            R21 K57 ["Frame"]
      654 DUPTABLE                         R22 K124 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"], ["AutomaticSize"]}]
      655 NAMECALL                         R23 R11 K60 ["getNextOrder"]
      657 CALL                             R23 1 1
      658 SETTABLEKS                       R23 R22 K30 ["LayoutOrder"]
      660 GETIMPORT                        R23 K126 [Enum.AutomaticSize.XY]
      662 SETTABLEKS                       R23 R22 K123 ["AutomaticSize"]
      664 DUPTABLE                         R23 K128 [{"Created"}]
      665 GETUPVAL                         R24 2
      666 GETTABLEKS                       R24 R24 K29 ["createElement"]
      668 LOADK                            R25 K63 ["TextLabel"]
      669 DUPTABLE                         R26 K131 [{["BorderSizePixel"] = 0, ["RichText"] = True, ["Text"], ["BackgroundTransparency"] = 1, ["AutomaticSize"], ["TextTruncate"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["Position"]}]
      670 SETTABLEKS                       R15 R26 K61 ["Text"]
      672 GETIMPORT                        R27 K126 [Enum.AutomaticSize.XY]
      674 SETTABLEKS                       R27 R26 K123 ["AutomaticSize"]
      676 GETIMPORT                        R27 K133 [Enum.TextTruncate.AtEnd]
      678 SETTABLEKS                       R27 R26 K130 ["TextTruncate"]
      680 GETTABLEKS                       R27 R5 K134 ["dimmedTextColor"]
      682 SETTABLEKS                       R27 R26 K64 ["TextColor3"]
      684 GETUPVAL                         R27 4
      685 GETTABLEKS                       R27 R27 K79 ["FONT"]
      687 SETTABLEKS                       R27 R26 K65 ["Font"]
      689 GETUPVAL                         R27 4
      690 GETTABLEKS                       R27 R27 K80 ["FONT_SIZE_LARGE"]
      692 SETTABLEKS                       R27 R26 K66 ["TextSize"]
      694 GETIMPORT                        R27 K85 [Enum.TextXAlignment.Left]
      696 SETTABLEKS                       R27 R26 K68 ["TextXAlignment"]
      698 GETIMPORT                        R27 K87 [Enum.TextYAlignment.Top]
      700 SETTABLEKS                       R27 R26 K69 ["TextYAlignment"]
      702 GETIMPORT                        R27 K82 [UDim2.fromOffset]
      704 LOADN                            R28 2
      705 LOADN                            R29 2
      706 CALL                             R27 2 1
      707 SETTABLEKS                       R27 R26 K67 ["Position"]
      709 CALL                             R24 2 1
      710 SETTABLEKS                       R24 R23 K127 ["Created"]
      712 CALL                             R20 3 1
      713 SETTABLEKS                       R20 R19 K109 ["CreatedFrame"]
      715 GETUPVAL                         R21 7
      716 CALL                             R21 0 1
      717 JUMPIFNOT                        R21 ; [+7]
      718 NAMECALL                         R22 R11 K60 ["getNextOrder"]
      720 CALL                             R22 1 -1
      721 NAMECALL                         R20 R0 K135 ["createModerationWarning"]
      723 CALL                             R20 -1 1
      724 JUMP                             ; [+1]
      725 LOADNIL                          R20
      726 SETTABLEKS                       R20 R19 K110 ["ModerationWarning"]
      728 GETUPVAL                         R20 2
      729 GETTABLEKS                       R20 R20 K29 ["createElement"]
      731 LOADK                            R21 K57 ["Frame"]
      732 DUPTABLE                         R22 K136 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"], ["Size"]}]
      733 NAMECALL                         R23 R11 K60 ["getNextOrder"]
      735 CALL                             R23 1 1
      736 SETTABLEKS                       R23 R22 K30 ["LayoutOrder"]
      738 GETIMPORT                        R23 K50 [UDim2.fromScale]
      740 LOADN                            R24 1
      741 LOADK                            R25 K137 [0.9]
      742 CALL                             R23 2 1
      743 SETTABLEKS                       R23 R22 K37 ["Size"]
      745 DUPTABLE                         R23 K47 [{"Container"}]
      746 JUMPIFEQKN                       R8 K28 [-1] ; [+37]
      748 GETUPVAL                         R24 2
      749 GETTABLEKS                       R24 R24 K29 ["createElement"]
      751 LOADK                            R25 K48 ["ImageButton"]
      752 NEWTABLE                         R26 4 0
      754 GETIMPORT                        R27 K50 [UDim2.fromScale]
      756 LOADN                            R28 1
      757 LOADN                            R29 1
      758 CALL                             R27 2 1
      759 SETTABLEKS                       R27 R26 K37 ["Size"]
      761 GETIMPORT                        R27 K126 [Enum.AutomaticSize.XY]
      763 SETTABLEKS                       R27 R26 K123 ["AutomaticSize"]
      765 LOADN                            R27 1
      766 SETTABLEKS                       R27 R26 K51 ["BackgroundTransparency"]
      768 GETUPVAL                         R27 2
      769 GETTABLEKS                       R27 R27 K52 ["Event"]
      771 GETTABLEKS                       R27 R27 K53 ["Activated"]
      773 GETTABLEKS                       R28 R0 K54 ["onClickOut"]
      775 SETTABLE                         R28 R26 R27
      776 DUPTABLE                         R27 K139 [{"DescriptionComponent"}]
      777 NAMECALL                         R28 R0 K140 ["createDescriptionComponent"]
      779 CALL                             R28 1 1
      780 SETTABLEKS                       R28 R27 K138 ["DescriptionComponent"]
      782 CALL                             R24 3 1
      783 JUMP                             ; [+3]
      784 NAMECALL                         R24 R0 K140 ["createDescriptionComponent"]
      786 CALL                             R24 1 1
      787 SETTABLEKS                       R24 R23 K46 ["Container"]
      789 CALL                             R20 3 1
      790 SETTABLEKS                       R20 R19 K111 ["DescriptionFrame"]
      792 CALL                             R16 3 -1
      793 RETURN                           R16 -1
      794 GETTABLEKS                       R13 R1 K26 ["ColumnIndex"]
      796 GETUPVAL                         R14 1
      797 GETTABLEKS                       R14 R14 K141 ["Restore"]
      799 JUMPIFNOTEQ                      R13 R14 ; [+137]
      801 JUMPIFEQ                         R7 R2 ; [+2]
      803 LOADB                            R13 0 +1
      804 LOADB                            R13 1
      805 JUMPIFEQ                         R2 R6 ; [+2]
      807 LOADB                            R14 0 +1
      808 LOADB                            R14 1
      809 GETUPVAL                         R15 2
      810 GETTABLEKS                       R15 R15 K29 ["createElement"]
      812 GETUPVAL                         R16 3
      813 DUPTABLE                         R17 K143 [{["LayoutOrder"], ["Padding"] = 5, ["Style"] = "Box", ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["Size"], ["ClipsDescendants"] = True, ["Layout"]}]
      814 GETTABLEKS                       R18 R1 K26 ["ColumnIndex"]
      816 SETTABLEKS                       R18 R17 K30 ["LayoutOrder"]
      818 SETTABLEKS                       R9 R17 K34 ["BackgroundColor3"]
      820 GETTABLEKS                       R18 R3 K41 ["Border"]
      822 SETTABLEKS                       R18 R17 K36 ["BorderColor3"]
      824 GETIMPORT                        R18 K43 [UDim2.new]
      826 GETTABLEKS                       R19 R4 K44 ["Scale"]
      828 GETTABLEKS                       R20 R4 K45 ["Offset"]
      830 LOADN                            R21 1
      831 LOADN                            R22 0
      832 CALL                             R18 4 1
      833 SETTABLEKS                       R18 R17 K37 ["Size"]
      835 GETIMPORT                        R18 K119 [Enum.FillDirection.Vertical]
      837 SETTABLEKS                       R18 R17 K142 ["Layout"]
      839 DUPTABLE                         R18 K145 [{"CheckboxContainer"}]
      840 JUMPIFEQKN                       R8 K28 [-1] ; [+73]
      842 GETUPVAL                         R19 2
      843 GETTABLEKS                       R19 R19 K29 ["createElement"]
      845 LOADK                            R20 K48 ["ImageButton"]
      846 NEWTABLE                         R21 4 0
      848 GETIMPORT                        R22 K50 [UDim2.fromScale]
      850 LOADN                            R23 1
      851 LOADN                            R24 1
      852 CALL                             R22 2 1
      853 SETTABLEKS                       R22 R21 K37 ["Size"]
      855 LOADN                            R22 1
      856 SETTABLEKS                       R22 R21 K51 ["BackgroundTransparency"]
      858 GETUPVAL                         R22 2
      859 GETTABLEKS                       R22 R22 K52 ["Event"]
      861 GETTABLEKS                       R22 R22 K53 ["Activated"]
      863 GETTABLEKS                       R23 R0 K54 ["onClickOut"]
      865 SETTABLE                         R23 R21 R22
      866 DUPTABLE                         R22 K146 [{"Pane"}]
      867 GETUPVAL                         R23 2
      868 GETTABLEKS                       R23 R23 K29 ["createElement"]
      870 GETUPVAL                         R24 3
      871 DUPTABLE                         R25 K147 [{["LayoutOrder"], ["Size"], ["ClipsDescendants"] = True, ["Layout"]}]
      872 GETTABLEKS                       R26 R1 K26 ["ColumnIndex"]
      874 SETTABLEKS                       R26 R25 K30 ["LayoutOrder"]
      876 GETIMPORT                        R26 K50 [UDim2.fromScale]
      878 LOADN                            R27 1
      879 LOADN                            R28 1
      880 CALL                             R26 2 1
      881 SETTABLEKS                       R26 R25 K37 ["Size"]
      883 GETIMPORT                        R26 K119 [Enum.FillDirection.Vertical]
      885 SETTABLEKS                       R26 R25 K142 ["Layout"]
      887 DUPTABLE                         R26 K149 [{"Checkbox"}]
      888 GETUPVAL                         R27 2
      889 GETTABLEKS                       R27 R27 K29 ["createElement"]
      891 GETUPVAL                         R28 9
      892 DUPTABLE                         R29 K154 [{"Key", "Disabled", "OnClick", "Checked"}]
      893 SETTABLEKS                       R12 R29 K150 ["Key"]
      895 SETTABLEKS                       R14 R29 K151 ["Disabled"]
      897 NEWCLOSURE                       R30 P1
      898 CAPTURE                          VAL R0
      899 CAPTURE                          VAL R2
      900 CAPTURE                          VAL R14
      901 CAPTURE                          VAL R13
      902 SETTABLEKS                       R30 R29 K152 ["OnClick"]
      904 SETTABLEKS                       R13 R29 K153 ["Checked"]
      906 CALL                             R27 2 1
      907 SETTABLEKS                       R27 R26 K148 ["Checkbox"]
      909 CALL                             R23 3 1
      910 SETTABLEKS                       R23 R22 K102 ["Pane"]
      912 CALL                             R19 3 1
      913 JUMP                             ; [+19]
      914 GETUPVAL                         R19 2
      915 GETTABLEKS                       R19 R19 K29 ["createElement"]
      917 GETUPVAL                         R20 9
      918 DUPTABLE                         R21 K154 [{"Key", "Disabled", "OnClick", "Checked"}]
      919 SETTABLEKS                       R12 R21 K150 ["Key"]
      921 SETTABLEKS                       R14 R21 K151 ["Disabled"]
      923 NEWCLOSURE                       R22 P2
      924 CAPTURE                          VAL R0
      925 CAPTURE                          VAL R2
      926 CAPTURE                          VAL R14
      927 CAPTURE                          VAL R13
      928 SETTABLEKS                       R22 R21 K152 ["OnClick"]
      930 SETTABLEKS                       R13 R21 K153 ["Checked"]
      932 CALL                             R19 2 1
      933 SETTABLEKS                       R19 R18 K144 ["CheckboxContainer"]
      935 CALL                             R15 3 -1
      936 RETURN                           R15 -1
      937 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Roact"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Foundation"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["Framework"]
       28 CALL                             R5 1 1
       29 GETTABLEKS                       R6 R5 K11 ["ContextServices"]
       31 GETTABLEKS                       R7 R6 K12 ["withContext"]
       33 GETTABLEKS                       R8 R5 K13 ["Util"]
       35 GETTABLEKS                       R8 R8 K14 ["formatLocalDateTime"]
       37 GETIMPORT                        R9 K6 [require]
       39 GETTABLEKS                       R10 R0 K15 ["Src"]
       41 GETTABLEKS                       R10 R10 K13 ["Util"]
       43 GETTABLEKS                       R10 R10 K16 ["LayoutOrderIterator"]
       45 CALL                             R9 1 1
       46 GETTABLEKS                       R10 R0 K15 ["Src"]
       48 GETTABLEKS                       R10 R10 K13 ["Util"]
       50 GETTABLEKS                       R11 R5 K13 ["Util"]
       52 GETTABLEKS                       R11 R11 K17 ["StyleModifier"]
       54 GETIMPORT                        R12 K6 [require]
       56 GETTABLEKS                       R13 R10 K18 ["Constants"]
       58 CALL                             R12 1 1
       59 GETIMPORT                        R13 K6 [require]
       61 GETTABLEKS                       R14 R10 K19 ["AssetConfigConstants"]
       63 CALL                             R13 1 1
       64 GETTABLEKS                       R14 R5 K20 ["UI"]
       66 GETTABLEKS                       R15 R14 K21 ["HoverArea"]
       68 GETTABLEKS                       R16 R14 K22 ["Pane"]
       70 GETTABLEKS                       R17 R14 K23 ["LinkText"]
       72 GETTABLEKS                       R18 R14 K24 ["Checkbox"]
       74 GETTABLEKS                       R19 R14 K25 ["TextInput"]
       76 GETTABLEKS                       R20 R14 K26 ["Button"]
       78 GETIMPORT                        R21 K6 [require]
       80 GETTABLEKS                       R22 R0 K15 ["Src"]
       82 GETTABLEKS                       R22 R22 K13 ["Util"]
       84 GETTABLEKS                       R22 R22 K27 ["SharedFlags"]
       86 GETTABLEKS                       R22 R22 K28 ["getFFlagToolboxVersionControlNoteWarning"]
       88 CALL                             R21 1 1
       89 GETIMPORT                        R22 K6 [require]
       91 GETTABLEKS                       R23 R0 K15 ["Src"]
       93 GETTABLEKS                       R23 R23 K13 ["Util"]
       95 GETTABLEKS                       R23 R23 K27 ["SharedFlags"]
       97 GETTABLEKS                       R23 R23 K29 ["getFFlagToolboxDescriptionColumnClickable"]
       99 CALL                             R22 1 1
      100 GETIMPORT                        R23 K6 [require]
      102 GETTABLEKS                       R24 R0 K15 ["Src"]
      104 GETTABLEKS                       R24 R24 K30 ["Flags"]
      106 GETTABLEKS                       R24 R24 K31 ["getFFlagToolboxEnableExtendedVersioning"]
      108 CALL                             R23 1 1
      109 GETTABLEKS                       R24 R2 K32 ["PureComponent"]
      111 LOADK                            R26 K33 ["VersionsTableCell"]
      112 NAMECALL                         R24 R24 K34 ["extend"]
      114 CALL                             R24 2 1
      115 DUPTABLE                         R25 K41 [{["Version"] = 1, ["Description"] = 2, ["Restore"] = 3}]
      116 DUPCLOSURE                       R26 K42 [PROTO_4]
      117 CAPTURE                          VAL R23
      118 SETTABLEKS                       R26 R24 K43 ["init"]
      120 DUPCLOSURE                       R26 K44 [PROTO_5]
      121 CAPTURE                          VAL R4
      122 CAPTURE                          VAL R6
      123 CAPTURE                          VAL R3
      124 DUPCLOSURE                       R27 K45 [PROTO_6]
      125 CAPTURE                          VAL R13
      126 CAPTURE                          VAL R3
      127 CAPTURE                          VAL R26
      128 SETTABLEKS                       R27 R24 K46 ["createModerationWarning"]
      130 DUPCLOSURE                       R27 K47 [PROTO_13]
      131 CAPTURE                          VAL R9
      132 CAPTURE                          VAL R13
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R19
      135 CAPTURE                          VAL R11
      136 CAPTURE                          VAL R20
      137 CAPTURE                          VAL R21
      138 CAPTURE                          VAL R12
      139 CAPTURE                          VAL R23
      140 CAPTURE                          VAL R17
      141 SETTABLEKS                       R27 R24 K48 ["createDescriptionComponent"]
      143 DUPCLOSURE                       R27 K49 [PROTO_17]
      144 CAPTURE                          VAL R9
      145 CAPTURE                          VAL R25
      146 CAPTURE                          VAL R2
      147 CAPTURE                          VAL R16
      148 CAPTURE                          VAL R12
      149 CAPTURE                          VAL R8
      150 CAPTURE                          VAL R22
      151 CAPTURE                          VAL R23
      152 CAPTURE                          VAL R15
      153 CAPTURE                          VAL R18
      154 SETTABLEKS                       R27 R24 K50 ["render"]
      156 MOVE                             R27 R7
      157 DUPTABLE                         R28 K52 [{"Localization"}]
      158 GETTABLEKS                       R29 R6 K51 ["Localization"]
      160 SETTABLEKS                       R29 R28 K51 ["Localization"]
      162 CALL                             R27 1 1
      163 MOVE                             R28 R24
      164 CALL                             R27 1 1
      165 MOVE                             R24 R27
      166 DUPTABLE                         R27 K55 [{"Enum", "Component"}]
      167 SETTABLEKS                       R25 R27 K53 ["Enum"]
      169 SETTABLEKS                       R24 R27 K54 ["Component"]
      171 RETURN                           R27 1
