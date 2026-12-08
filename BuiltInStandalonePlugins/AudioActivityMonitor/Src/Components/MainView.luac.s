PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFEQKNIL                     R0 ; [+4]
        5 LOADB                            R1 1
        6 SETTABLEKS                       R1 R0 K1 ["ClipsDescendants"]
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setScrollY"]
        3 GETTABLEKS                       R2 R0 K1 ["CanvasPosition"]
        5 GETTABLEKS                       R2 R2 K2 ["Y"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K3 ["setHeaderOffset"]
       11 GETIMPORT                        R2 K6 [UDim2.fromOffset]
       13 GETTABLEKS                       R4 R0 K1 ["CanvasPosition"]
       15 GETTABLEKS                       R4 R4 K7 ["X"]
       17 MINUS                            R3 R4
       18 LOADN                            R4 0
       19 CALL                             R2 2 -1
       20 CALL                             R1 -1 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setViewportHeight"]
        3 GETTABLEKS                       R2 R0 K1 ["AbsoluteSize"]
        5 GETTABLEKS                       R2 R2 K2 ["Y"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Widget"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R3 R1 K1 ["columnDefinitions"]
        7 GETTABLEKS                       R4 R0 K0 ["Widget"]
        9 CALL                             R2 2 1
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["useRef"]
       13 LOADNIL                          R4
       14 CALL                             R3 1 1
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K3 ["useLayoutEffect"]
       18 NEWCLOSURE                       R5 P0
       19 CAPTURE                          VAL R3
       20 NEWTABLE                         R6 0 0
       22 CALL                             R4 2 0
       23 NEWTABLE                         R4 0 0
       25 GETTABLEKS                       R5 R2 K4 ["getVisibleRowRange"]
       27 GETTABLEKS                       R7 R1 K5 ["rows"]
       29 LENGTH                           R6 R7
       30 CALL                             R5 1 1
       31 GETTABLEKS                       R8 R5 K6 ["Min"]
       33 GETTABLEKS                       R6 R5 K7 ["Max"]
       35 LOADN                            R7 1
       36 FORNPREP                         R6
       37 GETTABLEKS                       R10 R1 K5 ["rows"]
       39 GETTABLE                         R9 R10 R8
       40 JUMPIFEQKNIL                     R9 ; [+21]
       42 FASTCALL1                        TOSTRING R8 ; [+3]
       43 MOVE                             R11 R8
       44 GETIMPORT                        R10 K9 [tostring]
       46 CALL                             R10 1 1
       47 GETUPVAL                         R11 2
       48 GETTABLEKS                       R11 R11 K10 ["createElement"]
       50 GETUPVAL                         R12 3
       51 DUPTABLE                         R13 K15 [{"Row", "Index", "RowData", "TableState"}]
       52 SETTABLEKS                       R9 R13 K11 ["Row"]
       54 SETTABLEKS                       R8 R13 K12 ["Index"]
       56 SETTABLEKS                       R1 R13 K13 ["RowData"]
       58 SETTABLEKS                       R2 R13 K14 ["TableState"]
       60 CALL                             R11 2 1
       61 SETTABLE                         R11 R4 R10
       62 FORNLOOP                         R6
       63 NEWTABLE                         R6 0 0
       65 GETTABLEKS                       R7 R2 K16 ["getColumnDividers"]
       67 CALL                             R7 0 3
       68 FORGPREP                         R7
       69 GETTABLEKS                       R12 R11 K17 ["name"]
       71 GETUPVAL                         R13 2
       72 GETTABLEKS                       R13 R13 K10 ["createElement"]
       74 GETUPVAL                         R14 4
       75 DUPTABLE                         R15 K22 [{"DividerX", "ColumnIndex", "ResizeColumnTo", "OnResizeFinished"}]
       76 GETTABLEKS                       R16 R11 K23 ["x"]
       78 SETTABLEKS                       R16 R15 K18 ["DividerX"]
       80 GETTABLEKS                       R16 R11 K24 ["columnIndex"]
       82 SETTABLEKS                       R16 R15 K19 ["ColumnIndex"]
       84 GETTABLEKS                       R16 R2 K25 ["resizeColumnTo"]
       86 SETTABLEKS                       R16 R15 K20 ["ResizeColumnTo"]
       88 GETTABLEKS                       R16 R2 K26 ["onColumnResizeFinished"]
       90 SETTABLEKS                       R16 R15 K21 ["OnResizeFinished"]
       92 CALL                             R13 2 1
       93 SETTABLE                         R13 R6 R12
       94 FORGLOOP                         R7 2 ; [-26]
       96 GETUPVAL                         R7 2
       97 GETTABLEKS                       R7 R7 K10 ["createElement"]
       99 GETUPVAL                         R8 5
      100 DUPTABLE                         R9 K29 [{["tag"] = "size-full-full"}]
      101 DUPTABLE                         R10 K32 [{"Content", "MenuAnchor"}]
      102 GETUPVAL                         R11 2
      103 GETTABLEKS                       R11 R11 K10 ["createElement"]
      105 GETUPVAL                         R12 5
      106 DUPTABLE                         R13 K34 [{["tag"] = "col size-full-full flex-y-fill"}]
      107 DUPTABLE                         R14 K37 [{"Head", "Table"}]
      108 GETUPVAL                         R15 2
      109 GETTABLEKS                       R15 R15 K10 ["createElement"]
      111 GETUPVAL                         R16 6
      112 DUPTABLE                         R17 K40 [{["LayoutOrder"] = 1, ["RowData"]}]
      113 SETTABLEKS                       R1 R17 K13 ["RowData"]
      115 CALL                             R15 2 1
      116 SETTABLEKS                       R15 R14 K35 ["Head"]
      118 GETUPVAL                         R15 2
      119 GETTABLEKS                       R15 R15 K10 ["createElement"]
      121 GETUPVAL                         R16 5
      122 DUPTABLE                         R17 K43 [{["tag"] = "col size-full-full bg-surface-0", ["LayoutOrder"] = 2}]
      123 DUPTABLE                         R18 K45 [{"Header", "Content"}]
      124 GETUPVAL                         R19 2
      125 GETTABLEKS                       R19 R19 K10 ["createElement"]
      127 GETUPVAL                         R20 7
      128 DUPTABLE                         R21 K46 [{"RowData", "TableState"}]
      129 SETTABLEKS                       R1 R21 K13 ["RowData"]
      131 SETTABLEKS                       R2 R21 K14 ["TableState"]
      133 CALL                             R19 2 1
      134 SETTABLEKS                       R19 R18 K44 ["Header"]
      136 GETUPVAL                         R19 2
      137 GETTABLEKS                       R19 R19 K10 ["createElement"]
      139 GETUPVAL                         R20 8
      140 DUPTABLE                         R21 K56 [{["tag"] = "size-full-0 grow", ["LayoutOrder"] = 1, ["scrollingFrameRef"], ["onCanvasPositionChanged"], ["onAbsoluteWindowSizeChanged"], ["scroll"], ["scrollBarVisibility"] = "Always", ["onActivated"], ["stateLayer"]}]
      141 SETTABLEKS                       R3 R21 K48 ["scrollingFrameRef"]
      143 NEWCLOSURE                       R22 P1
      144 CAPTURE                          VAL R2
      145 SETTABLEKS                       R22 R21 K49 ["onCanvasPositionChanged"]
      147 NEWCLOSURE                       R22 P2
      148 CAPTURE                          VAL R2
      149 SETTABLEKS                       R22 R21 K50 ["onAbsoluteWindowSizeChanged"]
      151 DUPTABLE                         R22 K59 [{"CanvasSize", "AutomaticCanvasSize"}]
      152 GETIMPORT                        R23 K62 [UDim2.fromOffset]
      154 GETTABLEKS                       R24 R2 K63 ["totalColumnWidth"]
      156 GETTABLEKS                       R27 R1 K5 ["rows"]
      158 LENGTH                           R26 R27
      159 GETTABLEKS                       R27 R2 K64 ["rowHeight"]
      161 MUL                              R25 R26 R27
      162 CALL                             R23 2 1
      163 SETTABLEKS                       R23 R22 K57 ["CanvasSize"]
      165 GETIMPORT                        R23 K68 [Enum.AutomaticSize.None]
      167 SETTABLEKS                       R23 R22 K58 ["AutomaticCanvasSize"]
      169 SETTABLEKS                       R22 R21 K51 ["scroll"]
      171 GETTABLEKS                       R22 R1 K69 ["clearSelection"]
      173 SETTABLEKS                       R22 R21 K54 ["onActivated"]
      175 DUPTABLE                         R22 K71 [{"affordance"}]
      176 GETUPVAL                         R23 9
      177 GETTABLEKS                       R23 R23 K72 ["Enums"]
      179 GETTABLEKS                       R23 R23 K73 ["StateLayerAffordance"]
      181 GETTABLEKS                       R23 R23 K67 ["None"]
      183 SETTABLEKS                       R23 R22 K70 ["affordance"]
      185 SETTABLEKS                       R22 R21 K55 ["stateLayer"]
      187 DUPTABLE                         R22 K76 [{"Rows", "Dividers"}]
      188 GETUPVAL                         R23 2
      189 GETTABLEKS                       R23 R23 K10 ["createElement"]
      191 GETUPVAL                         R24 2
      192 GETTABLEKS                       R24 R24 K77 ["Fragment"]
      194 NEWTABLE                         R25 0 0
      196 MOVE                             R26 R4
      197 CALL                             R23 3 1
      198 SETTABLEKS                       R23 R22 K74 ["Rows"]
      200 GETUPVAL                         R23 2
      201 GETTABLEKS                       R23 R23 K10 ["createElement"]
      203 GETUPVAL                         R24 2
      204 GETTABLEKS                       R24 R24 K77 ["Fragment"]
      206 NEWTABLE                         R25 0 0
      208 MOVE                             R26 R6
      209 CALL                             R23 3 1
      210 SETTABLEKS                       R23 R22 K75 ["Dividers"]
      212 CALL                             R19 3 1
      213 SETTABLEKS                       R19 R18 K30 ["Content"]
      215 CALL                             R15 3 1
      216 SETTABLEKS                       R15 R14 K36 ["Table"]
      218 CALL                             R11 3 1
      219 SETTABLEKS                       R11 R10 K30 ["Content"]
      221 GETUPVAL                         R11 2
      222 GETTABLEKS                       R11 R11 K10 ["createElement"]
      224 GETUPVAL                         R12 10
      225 DUPTABLE                         R13 K79 [{"ViewportWidth", "RowData", "TableState"}]
      226 GETTABLEKS                       R15 R0 K0 ["Widget"]
      228 JUMPIFNOT                        R15 ; [+7]
      229 GETTABLEKS                       R14 R0 K0 ["Widget"]
      231 GETTABLEKS                       R14 R14 K80 ["AbsoluteSize"]
      233 GETTABLEKS                       R14 R14 K81 ["X"]
      235 JUMP                             ; [+1]
      236 LOADK                            R14 K82 [Infinity]
      237 SETTABLEKS                       R14 R13 K78 ["ViewportWidth"]
      239 SETTABLEKS                       R1 R13 K13 ["RowData"]
      241 SETTABLEKS                       R2 R13 K14 ["TableState"]
      243 CALL                             R11 2 1
      244 SETTABLEKS                       R11 R10 K31 ["MenuAnchor"]
      246 CALL                             R7 3 -1
      247 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioActivityMonitor"]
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
       21 GETTABLEKS                       R3 R2 K9 ["ScrollView"]
       23 GETTABLEKS                       R4 R2 K10 ["View"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Util"]
       31 GETTABLEKS                       R6 R6 K13 ["useRowData"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K11 ["Src"]
       38 GETTABLEKS                       R7 R7 K12 ["Util"]
       40 GETTABLEKS                       R7 R7 K14 ["useTableState"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K11 ["Src"]
       47 GETTABLEKS                       R8 R8 K15 ["Components"]
       49 GETTABLEKS                       R8 R8 K16 ["HeaderContextMenu"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K5 [require]
       54 GETTABLEKS                       R9 R0 K11 ["Src"]
       56 GETTABLEKS                       R9 R9 K15 ["Components"]
       58 GETTABLEKS                       R9 R9 K17 ["TableHeader"]
       60 CALL                             R8 1 1
       61 GETIMPORT                        R9 K5 [require]
       63 GETTABLEKS                       R10 R0 K11 ["Src"]
       65 GETTABLEKS                       R10 R10 K15 ["Components"]
       67 GETTABLEKS                       R10 R10 K18 ["TableRow"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K11 ["Src"]
       74 GETTABLEKS                       R11 R11 K15 ["Components"]
       76 GETTABLEKS                       R11 R11 K19 ["TopBar"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K5 [require]
       81 GETTABLEKS                       R12 R0 K11 ["Src"]
       83 GETTABLEKS                       R12 R12 K15 ["Components"]
       85 GETTABLEKS                       R12 R12 K20 ["VerticalDivider"]
       87 CALL                             R11 1 1
       88 DUPCLOSURE                       R12 K21 [PROTO_3]
       89 CAPTURE                          VAL R5
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R11
       94 CAPTURE                          VAL R4
       95 CAPTURE                          VAL R10
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R3
       98 CAPTURE                          VAL R2
       99 CAPTURE                          VAL R7
      100 RETURN                           R12 1
