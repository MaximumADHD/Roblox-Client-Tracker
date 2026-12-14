PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Value"]
        3 JUMPIF                           R0 ; [+2]
        4 LOADK                            R0 K1 [""]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["Value"]
        9 FASTCALL1                        TOSTRING R1 ; [+2]
       10 GETIMPORT                        R0 K3 [tostring]
       12 CALL                             R0 1 1
       13 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnChanged"]
        3 GETUPVAL                         R1 1
        4 NAMECALL                         R1 R1 K1 ["getValue"]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["Value"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["useBinding"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 2
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K3 ["useCallback"]
       20 NEWCLOSURE                       R5 P1
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R2
       23 NEWTABLE                         R6 0 2
       25 GETTABLEKS                       R7 R0 K4 ["OnChanged"]
       27 MOVE                             R8 R2
       28 SETLIST                          R6 R7 2 [1]
       30 CALL                             R4 2 1
       31 GETUPVAL                         R5 0
       32 GETTABLEKS                       R5 R5 K5 ["createElement"]
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K6 ["View"]
       37 DUPTABLE                         R7 K10 [{"tag", "LayoutOrder", "testId"}]
       38 GETUPVAL                         R8 1
       39 GETTABLEKS                       R8 R8 K11 ["Hooks"]
       41 GETTABLEKS                       R8 R8 K12 ["useDefaultTags"]
       43 GETTABLEKS                       R9 R0 K13 ["tags"]
       45 GETUPVAL                         R11 2
       46 CALL                             R11 0 1
       47 JUMPIFNOT                        R11 ; [+2]
       48 LOADK                            R10 K14 ["row auto-y gap-small size-full-700 align-y-center"]
       49 JUMP                             ; [+1]
       50 LOADK                            R10 K15 ["row auto-y gap-small size-full-700 align-y-center flex-x-between"]
       51 CALL                             R8 2 1
       52 SETTABLEKS                       R8 R7 K7 ["tag"]
       54 GETTABLEKS                       R8 R0 K8 ["LayoutOrder"]
       56 SETTABLEKS                       R8 R7 K8 ["LayoutOrder"]
       58 GETTABLEKS                       R8 R0 K9 ["testId"]
       60 SETTABLEKS                       R8 R7 K9 ["testId"]
       62 DUPTABLE                         R8 K19 [{"CompositorNodeInputLabel", "Input", "PinChildren"}]
       63 GETTABLEKS                       R9 R0 K20 ["Label"]
       65 JUMPIFNOT                        R9 ; [+36]
       66 LOADB                            R9 0
       67 GETTABLEKS                       R10 R0 K20 ["Label"]
       69 JUMPIFEQKS                       R10 K21 [""] ; [+32]
       71 GETUPVAL                         R9 0
       72 GETTABLEKS                       R9 R9 K5 ["createElement"]
       74 GETUPVAL                         R10 3
       75 DUPTABLE                         R11 K25 [{["tag"], ["Text"], ["LayoutOrder"] = 1, ["isDisabled"]}]
       76 NEWTABLE                         R12 4 0
       78 LOADB                            R13 1
       79 SETTABLEKS                       R13 R12 K26 ["fill text-body-small text-align-x-left text-truncate-split"]
       81 GETUPVAL                         R13 2
       82 CALL                             R13 0 1
       83 SETTABLEKS                       R13 R12 K27 ["auto-y"]
       85 GETUPVAL                         R14 2
       86 CALL                             R14 0 1
       87 NOT                              R13 R14
       88 SETTABLEKS                       R13 R12 K28 ["auto-xy"]
       90 SETTABLEKS                       R12 R11 K7 ["tag"]
       92 GETTABLEKS                       R12 R0 K20 ["Label"]
       94 SETTABLEKS                       R12 R11 K22 ["Text"]
       96 GETTABLEKS                       R13 R0 K30 ["IsDisabled"]
       98 ORK                              R12 R13 K29 [False]
       99 SETTABLEKS                       R12 R11 K24 ["isDisabled"]
      101 CALL                             R9 2 1
      102 SETTABLEKS                       R9 R8 K16 ["CompositorNodeInputLabel"]
      104 GETUPVAL                         R10 2
      105 CALL                             R10 0 1
      106 JUMPIFNOT                        R10 ; [+71]
      107 GETUPVAL                         R9 0
      108 GETTABLEKS                       R9 R9 K5 ["createElement"]
      110 GETUPVAL                         R10 1
      111 GETTABLEKS                       R10 R10 K6 ["View"]
      113 DUPTABLE                         R11 K34 [{["tag"] = "fill row items-stretch align-y-center auto-y", ["testId"] = "property-field-cell", ["LayoutOrder"] = 2}]
      114 DUPTABLE                         R12 K36 [{"Control"}]
      115 GETUPVAL                         R13 0
      116 GETTABLEKS                       R13 R13 K5 ["createElement"]
      118 GETUPVAL                         R14 1
      119 GETTABLEKS                       R14 R14 K37 ["TextInput"]
      121 DUPTABLE                         R15 K45 [{["size"], ["variant"], ["width"], ["label"] = "", ["text"], ["isDisabled"], ["onChanged"], ["onFocusLost"]}]
      122 GETUPVAL                         R16 1
      123 GETTABLEKS                       R16 R16 K46 ["Enums"]
      125 GETTABLEKS                       R16 R16 K47 ["InputSize"]
      127 GETTABLEKS                       R16 R16 K48 ["XSmall"]
      129 SETTABLEKS                       R16 R15 K38 ["size"]
      131 GETUPVAL                         R17 4
      132 JUMPIFNOT                        R17 ; [+8]
      133 GETUPVAL                         R16 1
      134 GETTABLEKS                       R16 R16 K46 ["Enums"]
      136 GETTABLEKS                       R16 R16 K49 ["InputVariant"]
      138 GETTABLEKS                       R16 R16 K50 ["Contrast"]
      140 JUMP                             ; [+1]
      141 LOADNIL                          R16
      142 SETTABLEKS                       R16 R15 K39 ["variant"]
      144 GETIMPORT                        R16 K53 [UDim.new]
      146 LOADN                            R17 1
      147 LOADN                            R18 0
      148 CALL                             R16 2 1
      149 SETTABLEKS                       R16 R15 K40 ["width"]
      151 GETTABLEKS                       R17 R0 K30 ["IsDisabled"]
      153 JUMPIFNOT                        R17 ; [+3]
      154 GETTABLEKS                       R16 R0 K1 ["Value"]
      156 JUMP                             ; [+3]
      157 NAMECALL                         R16 R2 K54 ["getValue"]
      159 CALL                             R16 1 1
      160 SETTABLEKS                       R16 R15 K42 ["text"]
      162 GETTABLEKS                       R16 R0 K55 ["IsParameterized"]
      164 JUMPIF                           R16 ; [+2]
      165 GETTABLEKS                       R16 R0 K30 ["IsDisabled"]
      167 SETTABLEKS                       R16 R15 K24 ["isDisabled"]
      169 SETTABLEKS                       R3 R15 K43 ["onChanged"]
      171 SETTABLEKS                       R4 R15 K44 ["onFocusLost"]
      173 CALL                             R13 2 1
      174 SETTABLEKS                       R13 R12 K35 ["Control"]
      176 CALL                             R9 3 1
      177 JUMP                             ; [+59]
      178 GETUPVAL                         R9 0
      179 GETTABLEKS                       R9 R9 K5 ["createElement"]
      181 GETUPVAL                         R10 1
      182 GETTABLEKS                       R10 R10 K37 ["TextInput"]
      184 DUPTABLE                         R11 K57 [{["tag"] = "shrink", ["size"], ["variant"], ["width"], ["label"] = "", ["text"], ["isDisabled"], ["LayoutOrder"] = 2, ["onChanged"], ["onFocusLost"]}]
      185 GETUPVAL                         R12 1
      186 GETTABLEKS                       R12 R12 K46 ["Enums"]
      188 GETTABLEKS                       R12 R12 K47 ["InputSize"]
      190 GETTABLEKS                       R12 R12 K48 ["XSmall"]
      192 SETTABLEKS                       R12 R11 K38 ["size"]
      194 GETUPVAL                         R13 4
      195 JUMPIFNOT                        R13 ; [+8]
      196 GETUPVAL                         R12 1
      197 GETTABLEKS                       R12 R12 K46 ["Enums"]
      199 GETTABLEKS                       R12 R12 K49 ["InputVariant"]
      201 GETTABLEKS                       R12 R12 K50 ["Contrast"]
      203 JUMP                             ; [+1]
      204 LOADNIL                          R12
      205 SETTABLEKS                       R12 R11 K39 ["variant"]
      207 GETIMPORT                        R12 K53 [UDim.new]
      209 LOADN                            R13 0
      210 LOADN                            R14 90
      211 CALL                             R12 2 1
      212 SETTABLEKS                       R12 R11 K40 ["width"]
      214 GETTABLEKS                       R13 R0 K30 ["IsDisabled"]
      216 JUMPIFNOT                        R13 ; [+3]
      217 GETTABLEKS                       R12 R0 K1 ["Value"]
      219 JUMP                             ; [+3]
      220 NAMECALL                         R12 R2 K54 ["getValue"]
      222 CALL                             R12 1 1
      223 SETTABLEKS                       R12 R11 K42 ["text"]
      225 GETTABLEKS                       R12 R0 K55 ["IsParameterized"]
      227 JUMPIF                           R12 ; [+2]
      228 GETTABLEKS                       R12 R0 K30 ["IsDisabled"]
      230 SETTABLEKS                       R12 R11 K24 ["isDisabled"]
      232 SETTABLEKS                       R3 R11 K43 ["onChanged"]
      234 SETTABLEKS                       R4 R11 K44 ["onFocusLost"]
      236 CALL                             R9 2 1
      237 SETTABLEKS                       R9 R8 K17 ["Input"]
      239 GETUPVAL                         R9 0
      240 GETTABLEKS                       R9 R9 K5 ["createElement"]
      242 LOADK                            R10 K58 ["Folder"]
      243 NEWTABLE                         R11 0 0
      245 GETTABLEKS                       R12 R0 K59 ["children"]
      247 CALL                             R9 3 1
      248 SETTABLEKS                       R9 R8 K18 ["PinChildren"]
      250 CALL                             R5 3 -1
      251 RETURN                           R5 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Value"]
        3 JUMPIF                           R0 ; [+2]
        4 LOADK                            R0 K1 [""]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["Value"]
        9 FASTCALL1                        TOSTRING R1 ; [+2]
       10 GETIMPORT                        R0 K3 [tostring]
       12 CALL                             R0 1 1
       13 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["getValue"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 JUMPIFNOTEQ                      R0 R1 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["OnChanged"]
       11 GETUPVAL                         R1 0
       12 NAMECALL                         R1 R1 K0 ["getValue"]
       14 CALL                             R1 1 -1
       15 CALL                             R0 -1 0
       16 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["Value"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["useBinding"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 2
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K3 ["useEffect"]
       20 NEWCLOSURE                       R5 P1
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R1
       23 NEWTABLE                         R6 0 1
       25 MOVE                             R7 R1
       26 SETLIST                          R6 R7 1 [1]
       28 CALL                             R4 2 0
       29 GETUPVAL                         R4 0
       30 GETTABLEKS                       R4 R4 K4 ["useCallback"]
       32 NEWCLOSURE                       R5 P2
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R0
       36 NEWTABLE                         R6 0 3
       38 GETTABLEKS                       R7 R0 K5 ["OnChanged"]
       40 MOVE                             R8 R2
       41 MOVE                             R9 R1
       42 SETLIST                          R6 R7 3 [1]
       44 CALL                             R4 2 1
       45 GETUPVAL                         R6 1
       46 CALL                             R6 0 1
       47 JUMPIFNOT                        R6 ; [+69]
       48 GETUPVAL                         R5 0
       49 GETTABLEKS                       R5 R5 K6 ["createElement"]
       51 GETUPVAL                         R6 2
       52 GETTABLEKS                       R6 R6 K7 ["View"]
       54 DUPTABLE                         R7 K12 [{["tag"] = "fill row items-stretch align-y-center auto-y", ["LayoutOrder"] = 2}]
       55 DUPTABLE                         R8 K14 [{"Control"}]
       56 GETUPVAL                         R9 0
       57 GETTABLEKS                       R9 R9 K6 ["createElement"]
       59 GETUPVAL                         R10 2
       60 GETTABLEKS                       R10 R10 K15 ["TextInput"]
       62 DUPTABLE                         R11 K25 [{["size"], ["variant"], ["width"], ["label"] = "", ["text"], ["isDisabled"], ["onChanged"], ["onFocusLost"]}]
       63 GETUPVAL                         R12 2
       64 GETTABLEKS                       R12 R12 K26 ["Enums"]
       66 GETTABLEKS                       R12 R12 K27 ["InputSize"]
       68 GETTABLEKS                       R12 R12 K28 ["XSmall"]
       70 SETTABLEKS                       R12 R11 K16 ["size"]
       72 GETUPVAL                         R13 3
       73 JUMPIFNOT                        R13 ; [+8]
       74 GETUPVAL                         R12 2
       75 GETTABLEKS                       R12 R12 K26 ["Enums"]
       77 GETTABLEKS                       R12 R12 K29 ["InputVariant"]
       79 GETTABLEKS                       R12 R12 K30 ["Contrast"]
       81 JUMP                             ; [+1]
       82 LOADNIL                          R12
       83 SETTABLEKS                       R12 R11 K17 ["variant"]
       85 GETIMPORT                        R12 K33 [UDim.new]
       87 LOADN                            R13 1
       88 LOADN                            R14 0
       89 CALL                             R12 2 1
       90 SETTABLEKS                       R12 R11 K18 ["width"]
       92 GETTABLEKS                       R13 R0 K34 ["IsDisabled"]
       94 JUMPIFNOT                        R13 ; [+3]
       95 GETTABLEKS                       R12 R0 K1 ["Value"]
       97 JUMP                             ; [+1]
       98 MOVE                             R12 R2
       99 SETTABLEKS                       R12 R11 K21 ["text"]
      101 GETTABLEKS                       R12 R0 K35 ["IsParameterized"]
      103 JUMPIF                           R12 ; [+2]
      104 GETTABLEKS                       R12 R0 K34 ["IsDisabled"]
      106 SETTABLEKS                       R12 R11 K22 ["isDisabled"]
      108 SETTABLEKS                       R3 R11 K23 ["onChanged"]
      110 SETTABLEKS                       R4 R11 K24 ["onFocusLost"]
      112 CALL                             R9 2 1
      113 SETTABLEKS                       R9 R8 K13 ["Control"]
      115 CALL                             R5 3 1
      116 JUMP                             ; [+57]
      117 GETUPVAL                         R5 0
      118 GETTABLEKS                       R5 R5 K6 ["createElement"]
      120 GETUPVAL                         R6 2
      121 GETTABLEKS                       R6 R6 K15 ["TextInput"]
      123 DUPTABLE                         R7 K37 [{["tag"] = "shrink", ["size"], ["variant"], ["width"], ["label"] = "", ["text"], ["isDisabled"], ["LayoutOrder"] = 2, ["onChanged"], ["onFocusLost"]}]
      124 GETUPVAL                         R8 2
      125 GETTABLEKS                       R8 R8 K26 ["Enums"]
      127 GETTABLEKS                       R8 R8 K27 ["InputSize"]
      129 GETTABLEKS                       R8 R8 K28 ["XSmall"]
      131 SETTABLEKS                       R8 R7 K16 ["size"]
      133 GETUPVAL                         R9 3
      134 JUMPIFNOT                        R9 ; [+8]
      135 GETUPVAL                         R8 2
      136 GETTABLEKS                       R8 R8 K26 ["Enums"]
      138 GETTABLEKS                       R8 R8 K29 ["InputVariant"]
      140 GETTABLEKS                       R8 R8 K30 ["Contrast"]
      142 JUMP                             ; [+1]
      143 LOADNIL                          R8
      144 SETTABLEKS                       R8 R7 K17 ["variant"]
      146 GETIMPORT                        R8 K33 [UDim.new]
      148 LOADN                            R9 0
      149 LOADN                            R10 90
      150 CALL                             R8 2 1
      151 SETTABLEKS                       R8 R7 K18 ["width"]
      153 GETTABLEKS                       R9 R0 K34 ["IsDisabled"]
      155 JUMPIFNOT                        R9 ; [+3]
      156 GETTABLEKS                       R8 R0 K1 ["Value"]
      158 JUMP                             ; [+1]
      159 MOVE                             R8 R2
      160 SETTABLEKS                       R8 R7 K21 ["text"]
      162 GETTABLEKS                       R8 R0 K35 ["IsParameterized"]
      164 JUMPIF                           R8 ; [+2]
      165 GETTABLEKS                       R8 R0 K34 ["IsDisabled"]
      167 SETTABLEKS                       R8 R7 K22 ["isDisabled"]
      169 SETTABLEKS                       R3 R7 K23 ["onChanged"]
      171 SETTABLEKS                       R4 R7 K24 ["onFocusLost"]
      173 CALL                             R5 2 1
      174 GETUPVAL                         R6 0
      175 GETTABLEKS                       R6 R6 K6 ["createElement"]
      177 GETUPVAL                         R7 4
      178 DUPTABLE                         R8 K40 [{"IsParameterOverridden", "OnParameterOverrideRevert"}]
      179 GETTABLEKS                       R9 R0 K38 ["IsParameterOverridden"]
      181 SETTABLEKS                       R9 R8 K38 ["IsParameterOverridden"]
      183 GETTABLEKS                       R9 R0 K39 ["OnParameterOverrideRevert"]
      185 SETTABLEKS                       R9 R8 K39 ["OnParameterOverrideRevert"]
      187 MOVE                             R9 R5
      188 CALL                             R6 3 1
      189 MOVE                             R5 R6
      190 GETUPVAL                         R6 0
      191 GETTABLEKS                       R6 R6 K6 ["createElement"]
      193 GETUPVAL                         R7 2
      194 GETTABLEKS                       R7 R7 K7 ["View"]
      196 DUPTABLE                         R8 K42 [{"tag", "LayoutOrder", "testId"}]
      197 GETUPVAL                         R9 2
      198 GETTABLEKS                       R9 R9 K43 ["Hooks"]
      200 GETTABLEKS                       R9 R9 K44 ["useDefaultTags"]
      202 GETTABLEKS                       R10 R0 K45 ["tags"]
      204 GETUPVAL                         R12 1
      205 CALL                             R12 0 1
      206 JUMPIFNOT                        R12 ; [+2]
      207 LOADK                            R11 K46 ["row auto-y gap-small size-full-700 align-y-center"]
      208 JUMP                             ; [+1]
      209 LOADK                            R11 K47 ["row auto-y gap-small size-full-700 align-y-center flex-x-between"]
      210 CALL                             R9 2 1
      211 SETTABLEKS                       R9 R8 K8 ["tag"]
      213 GETTABLEKS                       R9 R0 K10 ["LayoutOrder"]
      215 SETTABLEKS                       R9 R8 K10 ["LayoutOrder"]
      217 GETTABLEKS                       R9 R0 K41 ["testId"]
      219 SETTABLEKS                       R9 R8 K41 ["testId"]
      221 DUPTABLE                         R9 K51 [{"CompositorNodeInputLabel", "Input", "PinChildren"}]
      222 GETTABLEKS                       R10 R0 K52 ["Label"]
      224 JUMPIFNOT                        R10 ; [+36]
      225 LOADB                            R10 0
      226 GETTABLEKS                       R11 R0 K52 ["Label"]
      228 JUMPIFEQKS                       R11 K20 [""] ; [+32]
      230 GETUPVAL                         R10 0
      231 GETTABLEKS                       R10 R10 K6 ["createElement"]
      233 GETUPVAL                         R11 5
      234 DUPTABLE                         R12 K55 [{["tag"], ["Text"], ["LayoutOrder"] = 1, ["isDisabled"]}]
      235 NEWTABLE                         R13 4 0
      237 LOADB                            R14 1
      238 SETTABLEKS                       R14 R13 K56 ["fill text-body-small text-align-x-left text-truncate-split"]
      240 GETUPVAL                         R14 1
      241 CALL                             R14 0 1
      242 SETTABLEKS                       R14 R13 K57 ["auto-y"]
      244 GETUPVAL                         R15 1
      245 CALL                             R15 0 1
      246 NOT                              R14 R15
      247 SETTABLEKS                       R14 R13 K58 ["auto-xy"]
      249 SETTABLEKS                       R13 R12 K8 ["tag"]
      251 GETTABLEKS                       R13 R0 K52 ["Label"]
      253 SETTABLEKS                       R13 R12 K53 ["Text"]
      255 GETTABLEKS                       R14 R0 K34 ["IsDisabled"]
      257 ORK                              R13 R14 K59 [False]
      258 SETTABLEKS                       R13 R12 K22 ["isDisabled"]
      260 CALL                             R10 2 1
      261 SETTABLEKS                       R10 R9 K48 ["CompositorNodeInputLabel"]
      263 SETTABLEKS                       R5 R9 K49 ["Input"]
      265 GETUPVAL                         R10 0
      266 GETTABLEKS                       R10 R10 K6 ["createElement"]
      268 LOADK                            R11 K60 ["Folder"]
      269 NEWTABLE                         R12 0 0
      271 GETTABLEKS                       R13 R0 K61 ["children"]
      273 CALL                             R10 3 1
      274 SETTABLEKS                       R10 R9 K50 ["PinChildren"]
      276 CALL                             R6 3 -1
      277 RETURN                           R6 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["useProvided"]
        6 CALL                             R3 0 1
        7 JUMPIFNOT                        R3 ; [+2]
        8 GETUPVAL                         R2 2
        9 JUMP                             ; [+1]
       10 GETUPVAL                         R2 3
       11 MOVE                             R3 R0
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 GETTABLEKS                       R2 R2 K7 ["FFlagAnimGraphUI_StyleTouches"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Components"]
       25 GETTABLEKS                       R4 R4 K11 ["CompositorNodeProperty"]
       27 GETTABLEKS                       R4 R4 K12 ["InputPropertyField"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K10 ["Components"]
       34 GETTABLEKS                       R5 R5 K11 ["CompositorNodeProperty"]
       36 GETTABLEKS                       R5 R5 K13 ["PropertyLabel"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K10 ["Components"]
       43 GETTABLEKS                       R6 R6 K11 ["CompositorNodeProperty"]
       45 GETTABLEKS                       R6 R6 K14 ["PropertyRowContext"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Parent"]
       52 GETTABLEKS                       R7 R7 K15 ["React"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K6 ["Flags"]
       59 GETTABLEKS                       R8 R8 K16 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K6 ["Flags"]
       66 GETTABLEKS                       R9 R9 K17 ["getFFlagAnimGraphUINodeFieldLayout"]
       68 CALL                             R8 1 1
       69 DUPCLOSURE                       R9 K18 [PROTO_2]
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R1
       75 DUPCLOSURE                       R10 K19 [PROTO_6]
       76 CAPTURE                          VAL R6
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R3
       81 CAPTURE                          VAL R4
       82 DUPCLOSURE                       R11 K20 [PROTO_7]
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R10
       86 CAPTURE                          VAL R9
       87 MOVE                             R13 R7
       88 CALL                             R13 0 1
       89 JUMPIFNOT                        R13 ; [+2]
       90 MOVE                             R12 R11
       91 RETURN                           R12 1
       92 MOVE                             R12 R9
       93 RETURN                           R12 1
