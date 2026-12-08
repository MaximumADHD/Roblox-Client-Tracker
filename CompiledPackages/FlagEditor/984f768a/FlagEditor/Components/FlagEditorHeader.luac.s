PROTO_0:
        0 NEWTABLE                         R0 0 1
        2 DUPTABLE                         R1 K6 [{[1] = "copy", ["leading"] = "two-stacked-squares", ["text"], ["isDisabled"]}]
        3 GETUPVAL                         R2 0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K7 ["MenuCopyAll"]
        7 NAMECALL                         R2 R2 K8 ["FormatByKey"]
        9 CALL                             R2 2 1
       10 SETTABLEKS                       R2 R1 K4 ["text"]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K9 ["hasOverrides"]
       15 NOT                              R2 R3
       16 SETTABLEKS                       R2 R1 K5 ["isDisabled"]
       18 SETLIST                          R0 R1 1 [1]
       20 GETUPVAL                         R1 2
       21 GETTABLEKS                       R1 R1 K10 ["canOpenFile"]
       23 JUMPIFNOT                        R1 ; [+17]
       24 LOADN                            R3 1
       25 DUPTABLE                         R4 K13 [{[1] = "open-file", ["leading"] = "folder", ["text"]}]
       26 GETUPVAL                         R5 0
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R7 R7 K14 ["MenuOpenFile"]
       30 NAMECALL                         R5 R5 K8 ["FormatByKey"]
       32 CALL                             R5 2 1
       33 SETTABLEKS                       R5 R4 K4 ["text"]
       35 FASTCALL3                        TABLE_INSERT R0 R3 R4
       37 MOVE                             R2 R0
       38 GETIMPORT                        R1 K17 [table.insert]
       40 CALL                             R1 3 0
       41 NEWTABLE                         R1 0 2
       43 DUPTABLE                         R2 K19 [{"items"}]
       44 SETTABLEKS                       R0 R2 K18 ["items"]
       46 DUPTABLE                         R3 K19 [{"items"}]
       47 NEWTABLE                         R4 0 1
       49 DUPTABLE                         R5 K22 [{[1] = "clear", ["leading"] = "trash-can", ["text"], ["isDisabled"]}]
       50 GETUPVAL                         R6 0
       51 GETUPVAL                         R8 1
       52 GETTABLEKS                       R8 R8 K23 ["MenuClearAll"]
       54 NAMECALL                         R6 R6 K8 ["FormatByKey"]
       56 CALL                             R6 2 1
       57 SETTABLEKS                       R6 R5 K4 ["text"]
       59 GETUPVAL                         R7 2
       60 GETTABLEKS                       R7 R7 K9 ["hasOverrides"]
       62 NOT                              R6 R7
       63 SETTABLEKS                       R6 R5 K5 ["isDisabled"]
       65 SETLIST                          R4 R5 1 [1]
       67 SETTABLEKS                       R4 R3 K18 ["items"]
       69 SETLIST                          R1 R2 2 [1]
       71 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 CALL                             R1 1 0
        3 JUMPIFNOTEQKS                    R0 K0 ["open-file"] ; [+6]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["onOpenFile"]
        8 CALL                             R1 0 0
        9 RETURN                           R0 0
       10 JUMPIFNOTEQKS                    R0 K2 ["copy"] ; [+6]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K3 ["onCopyOverrides"]
       15 CALL                             R1 0 0
       16 RETURN                           R0 0
       17 JUMPIFNOTEQKS                    R0 K4 ["clear"] ; [+5]
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K5 ["onClearOverrides"]
       22 CALL                             R1 0 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["columnSort"]
        3 GETTABLEKS                       R1 R1 K1 ["column"]
        5 JUMPIFNOTEQ                      R1 R0 ; [+17]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["columnSort"]
       10 GETTABLEKS                       R1 R1 K2 ["direction"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K3 ["Neutral"]
       15 JUMPIFEQ                         R1 R2 ; [+7]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K0 ["columnSort"]
       20 GETTABLEKS                       R1 R1 K2 ["direction"]
       22 RETURN                           R1 1
       23 LOADNIL                          R1
       24 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSort"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Type"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSort"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Name"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSort"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Value"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSort"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Override"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["useMemo"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 NEWTABLE                         R5 0 2
       14 GETTABLEKS                       R6 R0 K2 ["hasOverrides"]
       16 GETTABLEKS                       R7 R0 K3 ["canOpenFile"]
       18 SETLIST                          R5 R6 2 [1]
       20 CALL                             R3 2 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K4 ["useCallback"]
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R6 0 3
       29 GETTABLEKS                       R7 R0 K5 ["onOpenFile"]
       31 GETTABLEKS                       R8 R0 K6 ["onCopyOverrides"]
       33 GETTABLEKS                       R9 R0 K7 ["onClearOverrides"]
       35 SETLIST                          R6 R7 3 [1]
       37 CALL                             R4 2 1
       38 NEWCLOSURE                       R5 P2
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U3
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R6 R6 K8 ["createElement"]
       44 GETUPVAL                         R7 4
       45 DUPTABLE                         R8 K20 [{["valueType"] = "", ["type"], ["name"], ["value"], ["override"], ["actions"], ["isHeader"] = True, ["LayoutOrder"] = 1}]
       46 DUPTABLE                         R9 K26 [{["label"], ["onActivated"], ["sortDirection"], ["testId"] = "flag-editor-header-type"}]
       47 GETUPVAL                         R10 1
       48 GETUPVAL                         R12 2
       49 GETTABLEKS                       R12 R12 K27 ["ColumnType"]
       51 NAMECALL                         R10 R10 K28 ["FormatByKey"]
       53 CALL                             R10 2 1
       54 SETTABLEKS                       R10 R9 K21 ["label"]
       56 NEWCLOSURE                       R10 P3
       57 CAPTURE                          VAL R0
       58 CAPTURE                          UPVAL U5
       59 SETTABLEKS                       R10 R9 K22 ["onActivated"]
       61 GETUPVAL                         R11 5
       62 GETTABLEKS                       R11 R11 K29 ["Type"]
       64 GETTABLEKS                       R12 R0 K30 ["columnSort"]
       66 GETTABLEKS                       R12 R12 K31 ["column"]
       68 JUMPIFNOTEQ                      R12 R11 ; [+15]
       70 GETTABLEKS                       R12 R0 K30 ["columnSort"]
       72 GETTABLEKS                       R12 R12 K32 ["direction"]
       74 GETUPVAL                         R13 3
       75 GETTABLEKS                       R13 R13 K33 ["Neutral"]
       77 JUMPIFEQ                         R12 R13 ; [+6]
       79 GETTABLEKS                       R10 R0 K30 ["columnSort"]
       81 GETTABLEKS                       R10 R10 K32 ["direction"]
       83 JUMP                             ; [+1]
       84 LOADNIL                          R10
       85 SETTABLEKS                       R10 R9 K23 ["sortDirection"]
       87 SETTABLEKS                       R9 R8 K11 ["type"]
       89 DUPTABLE                         R9 K36 [{["label"], ["onActivated"], ["sortDirection"], ["testId"] = "flag-editor-header-name", ["input"]}]
       90 GETUPVAL                         R10 1
       91 GETUPVAL                         R12 2
       92 GETTABLEKS                       R12 R12 K37 ["ColumnName"]
       94 NAMECALL                         R10 R10 K28 ["FormatByKey"]
       96 CALL                             R10 2 1
       97 SETTABLEKS                       R10 R9 K21 ["label"]
       99 NEWCLOSURE                       R10 P4
      100 CAPTURE                          VAL R0
      101 CAPTURE                          UPVAL U5
      102 SETTABLEKS                       R10 R9 K22 ["onActivated"]
      104 GETUPVAL                         R11 5
      105 GETTABLEKS                       R11 R11 K38 ["Name"]
      107 GETTABLEKS                       R12 R0 K30 ["columnSort"]
      109 GETTABLEKS                       R12 R12 K31 ["column"]
      111 JUMPIFNOTEQ                      R12 R11 ; [+15]
      113 GETTABLEKS                       R12 R0 K30 ["columnSort"]
      115 GETTABLEKS                       R12 R12 K32 ["direction"]
      117 GETUPVAL                         R13 3
      118 GETTABLEKS                       R13 R13 K33 ["Neutral"]
      120 JUMPIFEQ                         R12 R13 ; [+6]
      122 GETTABLEKS                       R10 R0 K30 ["columnSort"]
      124 GETTABLEKS                       R10 R10 K32 ["direction"]
      126 JUMP                             ; [+1]
      127 LOADNIL                          R10
      128 SETTABLEKS                       R10 R9 K23 ["sortDirection"]
      130 GETUPVAL                         R10 0
      131 GETTABLEKS                       R10 R10 K8 ["createElement"]
      133 GETUPVAL                         R11 6
      134 DUPTABLE                         R12 K42 [{["onChanged"], ["onFocusLost"], ["LayoutOrder"] = 1, ["testId"] = "flag-editor-header-search"}]
      135 GETTABLEKS                       R13 R0 K43 ["onSearchChanged"]
      137 SETTABLEKS                       R13 R12 K39 ["onChanged"]
      139 GETTABLEKS                       R13 R0 K44 ["onSearchFocusLost"]
      141 SETTABLEKS                       R13 R12 K40 ["onFocusLost"]
      143 CALL                             R10 2 1
      144 SETTABLEKS                       R10 R9 K35 ["input"]
      146 SETTABLEKS                       R9 R8 K12 ["name"]
      148 DUPTABLE                         R9 K46 [{["label"], ["onActivated"], ["sortDirection"], ["testId"] = "flag-editor-header-value"}]
      149 GETUPVAL                         R10 1
      150 GETUPVAL                         R12 2
      151 GETTABLEKS                       R12 R12 K47 ["ColumnValue"]
      153 NAMECALL                         R10 R10 K28 ["FormatByKey"]
      155 CALL                             R10 2 1
      156 SETTABLEKS                       R10 R9 K21 ["label"]
      158 NEWCLOSURE                       R10 P5
      159 CAPTURE                          VAL R0
      160 CAPTURE                          UPVAL U5
      161 SETTABLEKS                       R10 R9 K22 ["onActivated"]
      163 GETUPVAL                         R11 5
      164 GETTABLEKS                       R11 R11 K48 ["Value"]
      166 GETTABLEKS                       R12 R0 K30 ["columnSort"]
      168 GETTABLEKS                       R12 R12 K31 ["column"]
      170 JUMPIFNOTEQ                      R12 R11 ; [+15]
      172 GETTABLEKS                       R12 R0 K30 ["columnSort"]
      174 GETTABLEKS                       R12 R12 K32 ["direction"]
      176 GETUPVAL                         R13 3
      177 GETTABLEKS                       R13 R13 K33 ["Neutral"]
      179 JUMPIFEQ                         R12 R13 ; [+6]
      181 GETTABLEKS                       R10 R0 K30 ["columnSort"]
      183 GETTABLEKS                       R10 R10 K32 ["direction"]
      185 JUMP                             ; [+1]
      186 LOADNIL                          R10
      187 SETTABLEKS                       R10 R9 K23 ["sortDirection"]
      189 SETTABLEKS                       R9 R8 K13 ["value"]
      191 DUPTABLE                         R9 K51 [{["label"], ["onActivated"], ["onSecondaryActivated"], ["sortDirection"], ["testId"] = "flag-editor-header-override", ["input"]}]
      192 GETUPVAL                         R10 1
      193 GETUPVAL                         R12 2
      194 GETTABLEKS                       R12 R12 K52 ["ColumnOverride"]
      196 NAMECALL                         R10 R10 K28 ["FormatByKey"]
      198 CALL                             R10 2 1
      199 SETTABLEKS                       R10 R9 K21 ["label"]
      201 NEWCLOSURE                       R10 P6
      202 CAPTURE                          VAL R0
      203 CAPTURE                          UPVAL U5
      204 SETTABLEKS                       R10 R9 K22 ["onActivated"]
      206 GETTABLEKS                       R10 R0 K6 ["onCopyOverrides"]
      208 SETTABLEKS                       R10 R9 K49 ["onSecondaryActivated"]
      210 GETUPVAL                         R11 5
      211 GETTABLEKS                       R11 R11 K53 ["Override"]
      213 GETTABLEKS                       R12 R0 K30 ["columnSort"]
      215 GETTABLEKS                       R12 R12 K31 ["column"]
      217 JUMPIFNOTEQ                      R12 R11 ; [+15]
      219 GETTABLEKS                       R12 R0 K30 ["columnSort"]
      221 GETTABLEKS                       R12 R12 K32 ["direction"]
      223 GETUPVAL                         R13 3
      224 GETTABLEKS                       R13 R13 K33 ["Neutral"]
      226 JUMPIFEQ                         R12 R13 ; [+6]
      228 GETTABLEKS                       R10 R0 K30 ["columnSort"]
      230 GETTABLEKS                       R10 R10 K32 ["direction"]
      232 JUMP                             ; [+1]
      233 LOADNIL                          R10
      234 SETTABLEKS                       R10 R9 K23 ["sortDirection"]
      236 GETUPVAL                         R10 0
      237 GETTABLEKS                       R10 R10 K8 ["createElement"]
      239 GETUPVAL                         R11 7
      240 DUPTABLE                         R12 K57 [{["size"], ["isChecked"], ["onActivated"], ["LayoutOrder"] = 1, ["testId"] = "flag-editor-header-show-overridden"}]
      241 GETUPVAL                         R13 8
      242 GETTABLEKS                       R13 R13 K58 ["XSmall"]
      244 SETTABLEKS                       R13 R12 K54 ["size"]
      246 GETTABLEKS                       R13 R0 K59 ["filterOverrides"]
      248 SETTABLEKS                       R13 R12 K55 ["isChecked"]
      250 GETTABLEKS                       R13 R0 K60 ["onFilterOverrides"]
      252 SETTABLEKS                       R13 R12 K22 ["onActivated"]
      254 CALL                             R10 2 1
      255 SETTABLEKS                       R10 R9 K35 ["input"]
      257 SETTABLEKS                       R9 R8 K14 ["override"]
      259 DUPTABLE                         R9 K62 [{"More"}]
      260 GETUPVAL                         R10 0
      261 GETTABLEKS                       R10 R10 K8 ["createElement"]
      263 GETUPVAL                         R11 9
      264 DUPTABLE                         R12 K69 [{["isOpen"], ["items"], ["size"], ["side"], ["align"], ["onActivated"], ["onPressedOutside"], ["LayoutOrder"] = 1, ["testId"] = "flag-editor-header-menu"}]
      265 SETTABLEKS                       R1 R12 K63 ["isOpen"]
      267 SETTABLEKS                       R3 R12 K64 ["items"]
      269 GETUPVAL                         R13 8
      270 GETTABLEKS                       R13 R13 K58 ["XSmall"]
      272 SETTABLEKS                       R13 R12 K54 ["size"]
      274 GETUPVAL                         R13 10
      275 GETTABLEKS                       R13 R13 K70 ["Left"]
      277 SETTABLEKS                       R13 R12 K65 ["side"]
      279 GETUPVAL                         R13 11
      280 GETTABLEKS                       R13 R13 K71 ["Start"]
      282 SETTABLEKS                       R13 R12 K66 ["align"]
      284 SETTABLEKS                       R4 R12 K22 ["onActivated"]
      286 NEWCLOSURE                       R13 P7
      287 CAPTURE                          VAL R2
      288 SETTABLEKS                       R13 R12 K67 ["onPressedOutside"]
      290 DUPTABLE                         R13 K73 [{"Button"}]
      291 GETUPVAL                         R14 0
      292 GETTABLEKS                       R14 R14 K8 ["createElement"]
      294 GETUPVAL                         R15 12
      295 DUPTABLE                         R16 K77 [{["icon"] = "three-dots-horizontal", ["size"], ["onActivated"], ["testId"] = "flag-editor-header-more"}]
      296 GETUPVAL                         R17 8
      297 GETTABLEKS                       R17 R17 K58 ["XSmall"]
      299 SETTABLEKS                       R17 R16 K54 ["size"]
      301 NEWCLOSURE                       R17 P8
      302 CAPTURE                          VAL R2
      303 CAPTURE                          VAL R1
      304 SETTABLEKS                       R17 R16 K22 ["onActivated"]
      306 CALL                             R14 2 1
      307 SETTABLEKS                       R14 R13 K72 ["Button"]
      309 CALL                             R10 3 1
      310 SETTABLEKS                       R10 R9 K61 ["More"]
      312 SETTABLEKS                       R9 R8 K15 ["actions"]
      314 CALL                             R6 2 -1
      315 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R3 K9 ["IconButton"]
       21 GETTABLEKS                       R5 R3 K10 ["Menu"]
       23 GETTABLEKS                       R6 R3 K11 ["Toggle"]
       25 GETTABLEKS                       R7 R3 K12 ["Enums"]
       27 GETTABLEKS                       R7 R7 K13 ["InputSize"]
       29 GETTABLEKS                       R8 R3 K12 ["Enums"]
       31 GETTABLEKS                       R8 R8 K14 ["PopoverAlign"]
       33 GETTABLEKS                       R9 R3 K12 ["Enums"]
       35 GETTABLEKS                       R9 R9 K15 ["PopoverSide"]
       37 GETIMPORT                        R10 K6 [require]
       39 GETIMPORT                        R11 K1 [script]
       41 GETTABLEKS                       R11 R11 K4 ["Parent"]
       43 GETTABLEKS                       R11 R11 K16 ["FlagRow"]
       45 CALL                             R10 1 1
       46 GETIMPORT                        R11 K6 [require]
       48 GETIMPORT                        R12 K1 [script]
       50 GETTABLEKS                       R12 R12 K4 ["Parent"]
       52 GETTABLEKS                       R12 R12 K17 ["FlagSearch"]
       54 CALL                             R11 1 1
       55 GETIMPORT                        R12 K6 [require]
       57 GETTABLEKS                       R13 R0 K18 ["Util"]
       59 GETTABLEKS                       R13 R13 K19 ["Localization"]
       61 GETTABLEKS                       R13 R13 K20 ["Translator"]
       63 CALL                             R12 1 1
       64 GETIMPORT                        R13 K6 [require]
       66 GETTABLEKS                       R14 R0 K18 ["Util"]
       68 GETTABLEKS                       R14 R14 K19 ["Localization"]
       70 GETTABLEKS                       R14 R14 K21 ["Constants"]
       72 CALL                             R13 1 1
       73 GETIMPORT                        R14 K6 [require]
       75 GETTABLEKS                       R15 R0 K12 ["Enums"]
       77 GETTABLEKS                       R15 R15 K22 ["SortColumn"]
       79 CALL                             R14 1 1
       80 GETIMPORT                        R15 K6 [require]
       82 GETTABLEKS                       R16 R0 K12 ["Enums"]
       84 GETTABLEKS                       R16 R16 K23 ["SortDirection"]
       86 CALL                             R15 1 1
       87 DUPCLOSURE                       R16 K24 [PROTO_9]
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R12
       90 CAPTURE                          VAL R13
       91 CAPTURE                          VAL R15
       92 CAPTURE                          VAL R10
       93 CAPTURE                          VAL R14
       94 CAPTURE                          VAL R11
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R4
      101 GETTABLEKS                       R17 R2 K25 ["memo"]
      103 MOVE                             R18 R16
      104 CALL                             R17 1 -1
      105 RETURN                           R17 -1
