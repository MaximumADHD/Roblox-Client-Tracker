PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPCLOSURE                       R3 K0 [PROTO_0]
        2 NAMECALL                         R1 R1 K1 ["setState"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["scrollingFrameRef"]
        6 GETTABLEKS                       R1 R1 K2 ["current"]
        8 JUMPIFNOT                        R1 ; [+13]
        9 GETTABLEKS                       R2 R0 K3 ["Loading"]
       11 JUMPIF                           R2 ; [+10]
       12 GETTABLEKS                       R2 R0 K4 ["Total"]
       14 JUMPIFNOT                        R2 ; [+8]
       15 GETTABLEKS                       R2 R0 K4 ["Total"]
       17 GETTABLEKS                       R4 R0 K5 ["Items"]
       19 LENGTH                           R3 R4
       20 JUMPIFNOTEQ                      R2 R3 ; [+2]
       22 RETURN                           R0 0
       23 GETTABLEKS                       R2 R1 K6 ["CanvasPosition"]
       25 GETTABLEKS                       R2 R2 K7 ["Y"]
       27 GETTABLEKS                       R3 R1 K8 ["AbsoluteWindowSize"]
       29 GETTABLEKS                       R3 R3 K7 ["Y"]
       31 GETTABLEKS                       R4 R1 K9 ["CanvasSize"]
       33 GETTABLEKS                       R4 R4 K7 ["Y"]
       35 GETTABLEKS                       R4 R4 K10 ["Offset"]
       37 ADD                              R5 R2 R3
       38 SUB                              R6 R4 R5
       39 GETUPVAL                         R7 1
       40 GETTABLEKS                       R7 R7 K11 ["DIST_FROM_BOTTOM_BEFORE_NEXT_PAGE"]
       42 JUMPIFNOTLT                      R6 R7 ; [+9]
       44 GETTABLEKS                       R7 R0 K12 ["FetchNextPage"]
       46 JUMPIFNOT                        R7 ; [+5]
       47 GETTABLEKS                       R7 R0 K12 ["FetchNextPage"]
       49 GETTABLEKS                       R8 R0 K13 ["PageSize"]
       51 CALL                             R7 1 0
       52 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R2 K1 [{"initialLoading"}]
        1 GETTABLEKS                       R3 R1 K2 ["Loading"]
        3 SETTABLEKS                       R3 R2 K0 ["initialLoading"]
        5 SETTABLEKS                       R2 R0 K3 ["state"]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K4 ["createRef"]
       10 CALL                             R2 0 1
       11 SETTABLEKS                       R2 R0 K5 ["scrollingFrameRef"]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R0 K6 ["calculateRenderBounds"]
       17 NEWCLOSURE                       R2 P1
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U1
       20 SETTABLEKS                       R2 R0 K7 ["checkForNextPage"]
       22 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["checkForNextPage"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R0 K1 ["checkForNextPage"]
        4 CALL                             R3 0 0
        5 GETTABLEKS                       R3 R2 K2 ["Loading"]
        7 JUMPIF                           R3 ; [+7]
        8 GETTABLEKS                       R3 R1 K2 ["Loading"]
       10 JUMPIFNOT                        R3 ; [+4]
       11 DUPTABLE                         R5 K5 [{["initialLoading"] = False}]
       12 NAMECALL                         R3 R0 K6 ["setState"]
       14 CALL                             R3 2 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R2 K2 ["initialLoading"]
        6 GETTABLEKS                       R4 R1 K3 ["Items"]
        8 GETTABLEKS                       R5 R1 K4 ["CalculateCanvasHeight"]
       10 GETTABLEKS                       R6 R1 K5 ["Loading"]
       12 GETTABLEKS                       R7 R1 K6 ["LayoutOrder"]
       14 GETTABLEKS                       R8 R1 K7 ["Position"]
       16 GETTABLEKS                       R9 R1 K8 ["RenderTopContent"]
       18 GETTABLEKS                       R10 R1 K9 ["RenderContent"]
       20 GETTABLEKS                       R11 R1 K10 ["Size"]
       22 GETTABLEKS                       R12 R1 K11 ["Stylizer"]
       24 GETTABLEKS                       R13 R1 K12 ["Navigation"]
       26 MOVE                             R14 R5
       27 CALL                             R14 0 1
       28 JUMPIFNOT                        R3 ; [+41]
       29 GETUPVAL                         R15 0
       30 GETTABLEKS                       R15 R15 K13 ["createElement"]
       32 LOADK                            R16 K14 ["Frame"]
       33 DUPTABLE                         R17 K18 [{["BackgroundColor3"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["Size"]}]
       34 GETTABLEKS                       R18 R12 K19 ["backgroundColor"]
       36 SETTABLEKS                       R18 R17 K15 ["BackgroundColor3"]
       38 GETIMPORT                        R18 K22 [UDim2.fromScale]
       40 LOADN                            R19 1
       41 LOADN                            R20 1
       42 CALL                             R18 2 1
       43 SETTABLEKS                       R18 R17 K10 ["Size"]
       45 DUPTABLE                         R18 K24 [{"LoadingIndicator"}]
       46 GETUPVAL                         R19 0
       47 GETTABLEKS                       R19 R19 K13 ["createElement"]
       49 GETUPVAL                         R20 1
       50 DUPTABLE                         R21 K26 [{"AnchorPoint", "Position"}]
       51 GETIMPORT                        R22 K29 [Vector2.new]
       53 LOADK                            R23 K30 [0.5]
       54 LOADK                            R24 K30 [0.5]
       55 CALL                             R22 2 1
       56 SETTABLEKS                       R22 R21 K25 ["AnchorPoint"]
       58 GETIMPORT                        R22 K22 [UDim2.fromScale]
       60 LOADK                            R23 K30 [0.5]
       61 LOADK                            R24 K30 [0.5]
       62 CALL                             R22 2 1
       63 SETTABLEKS                       R22 R21 K7 ["Position"]
       65 CALL                             R19 2 1
       66 SETTABLEKS                       R19 R18 K23 ["LoadingIndicator"]
       68 CALL                             R15 3 -1
       69 RETURN                           R15 -1
       70 LOADNIL                          R15
       71 JUMPIFNOT                        R9 ; [+3]
       72 MOVE                             R16 R9
       73 CALL                             R16 0 1
       74 MOVE                             R15 R16
       75 LOADNIL                          R16
       76 NAMECALL                         R17 R13 K31 ["getCurrentPath"]
       78 CALL                             R17 1 1
       79 GETUPVAL                         R18 2
       80 GETTABLEKS                       R18 R18 K32 ["CONTEXTUAL_RECOMMENDATIONS_HOME_CONFIG_SECTION_NAME"]
       82 JUMPIFNOTEQ                      R17 R18 ; [+17]
       84 GETTABLEKS                       R17 R1 K5 ["Loading"]
       86 JUMPIF                           R17 ; [+13]
       87 GETTABLEKS                       R18 R1 K3 ["Items"]
       89 LENGTH                           R17 R18
       90 JUMPIFNOTEQKN                    R17 K33 [0] ; [+9]
       92 GETUPVAL                         R17 0
       93 GETTABLEKS                       R17 R17 K13 ["createElement"]
       95 GETUPVAL                         R18 3
       96 DUPTABLE                         R19 K35 [{["LayoutOrder"] = 2}]
       97 CALL                             R17 2 1
       98 MOVE                             R16 R17
       99 JUMP                             ; [+4]
      100 MOVE                             R17 R10
      101 MOVE                             R18 R4
      102 CALL                             R17 1 1
      103 MOVE                             R16 R17
      104 GETUPVAL                         R17 0
      105 GETTABLEKS                       R17 R17 K13 ["createElement"]
      107 LOADK                            R18 K14 ["Frame"]
      108 NEWTABLE                         R19 8 0
      110 LOADN                            R20 1
      111 SETTABLEKS                       R20 R19 K16 ["BackgroundTransparency"]
      113 SETTABLEKS                       R11 R19 K10 ["Size"]
      115 SETTABLEKS                       R7 R19 K6 ["LayoutOrder"]
      117 SETTABLEKS                       R8 R19 K7 ["Position"]
      119 GETUPVAL                         R20 0
      120 GETTABLEKS                       R20 R20 K36 ["Change"]
      122 GETTABLEKS                       R20 R20 K37 ["AbsoluteSize"]
      124 GETTABLEKS                       R21 R0 K38 ["checkForNextPage"]
      126 SETTABLE                         R21 R19 R20
      127 DUPTABLE                         R20 K40 [{"StyledScrollingFrame"}]
      128 GETUPVAL                         R21 0
      129 GETTABLEKS                       R21 R21 K13 ["createElement"]
      131 GETUPVAL                         R22 4
      132 NEWTABLE                         R23 8 0
      134 GETIMPORT                        R24 K41 [UDim2.new]
      136 LOADN                            R25 1
      137 LOADN                            R26 0
      138 LOADN                            R27 0
      139 MOVE                             R28 R14
      140 CALL                             R24 4 1
      141 SETTABLEKS                       R24 R23 K42 ["CanvasSize"]
      143 GETIMPORT                        R24 K22 [UDim2.fromScale]
      145 LOADN                            R25 1
      146 LOADN                            R26 1
      147 CALL                             R24 2 1
      148 SETTABLEKS                       R24 R23 K10 ["Size"]
      150 GETTABLEKS                       R24 R0 K38 ["checkForNextPage"]
      152 SETTABLEKS                       R24 R23 K43 ["onScroll"]
      154 GETUPVAL                         R24 0
      155 GETTABLEKS                       R24 R24 K44 ["Ref"]
      157 GETTABLEKS                       R25 R0 K45 ["scrollingFrameRef"]
      159 SETTABLE                         R25 R23 R24
      160 GETUPVAL                         R24 0
      161 GETTABLEKS                       R24 R24 K36 ["Change"]
      163 GETTABLEKS                       R24 R24 K37 ["AbsoluteSize"]
      165 GETTABLEKS                       R25 R0 K38 ["checkForNextPage"]
      167 SETTABLE                         R25 R23 R24
      168 DUPTABLE                         R24 K50 [{"UIPadding", "Layout", "TopContent", "Content", "LoadingIndicator"}]
      169 GETUPVAL                         R25 0
      170 GETTABLEKS                       R25 R25 K13 ["createElement"]
      172 LOADK                            R26 K46 ["UIPadding"]
      173 DUPTABLE                         R27 K55 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      174 GETIMPORT                        R28 K57 [UDim.new]
      176 LOADN                            R29 0
      177 GETUPVAL                         R30 2
      178 GETTABLEKS                       R30 R30 K58 ["LOAD_SCROLL_PADDING"]
      180 CALL                             R28 2 1
      181 SETTABLEKS                       R28 R27 K51 ["PaddingLeft"]
      183 GETIMPORT                        R28 K57 [UDim.new]
      185 LOADN                            R29 0
      186 GETUPVAL                         R31 2
      187 GETTABLEKS                       R31 R31 K58 ["LOAD_SCROLL_PADDING"]
      189 GETUPVAL                         R32 2
      190 GETTABLEKS                       R32 R32 K59 ["SCROLLBAR_BACKGROUND_THICKNESS"]
      192 ADD                              R30 R31 R32
      193 CALL                             R28 2 1
      194 SETTABLEKS                       R28 R27 K52 ["PaddingRight"]
      196 GETIMPORT                        R28 K57 [UDim.new]
      198 LOADN                            R29 0
      199 GETUPVAL                         R30 2
      200 GETTABLEKS                       R30 R30 K58 ["LOAD_SCROLL_PADDING"]
      202 CALL                             R28 2 1
      203 SETTABLEKS                       R28 R27 K53 ["PaddingTop"]
      205 GETIMPORT                        R28 K57 [UDim.new]
      207 LOADN                            R29 0
      208 GETUPVAL                         R30 2
      209 GETTABLEKS                       R30 R30 K58 ["LOAD_SCROLL_PADDING"]
      211 CALL                             R28 2 1
      212 SETTABLEKS                       R28 R27 K54 ["PaddingBottom"]
      214 CALL                             R25 2 1
      215 SETTABLEKS                       R25 R24 K46 ["UIPadding"]
      217 GETUPVAL                         R25 0
      218 GETTABLEKS                       R25 R25 K13 ["createElement"]
      220 LOADK                            R26 K60 ["UIListLayout"]
      221 DUPTABLE                         R27 K63 [{"FillDirection", "SortOrder"}]
      222 GETIMPORT                        R28 K66 [Enum.FillDirection.Vertical]
      224 SETTABLEKS                       R28 R27 K61 ["FillDirection"]
      226 GETIMPORT                        R28 K67 [Enum.SortOrder.LayoutOrder]
      228 SETTABLEKS                       R28 R27 K62 ["SortOrder"]
      230 CALL                             R25 2 1
      231 SETTABLEKS                       R25 R24 K47 ["Layout"]
      233 SETTABLEKS                       R15 R24 K48 ["TopContent"]
      235 SETTABLEKS                       R16 R24 K49 ["Content"]
      237 MOVE                             R25 R6
      238 JUMPIFNOT                        R25 ; [+47]
      239 GETUPVAL                         R25 0
      240 GETTABLEKS                       R25 R25 K13 ["createElement"]
      242 GETUPVAL                         R26 5
      243 DUPTABLE                         R27 K70 [{["LayoutOrder"] = 3, ["Size"], ["Layout"], ["HorizontalAlignment"]}]
      244 GETIMPORT                        R28 K22 [UDim2.fromScale]
      246 LOADN                            R29 1
      247 LOADN                            R30 1
      248 CALL                             R28 2 1
      249 SETTABLEKS                       R28 R27 K10 ["Size"]
      251 GETIMPORT                        R28 K66 [Enum.FillDirection.Vertical]
      253 SETTABLEKS                       R28 R27 K47 ["Layout"]
      255 GETIMPORT                        R28 K72 [Enum.HorizontalAlignment.Center]
      257 SETTABLEKS                       R28 R27 K69 ["HorizontalAlignment"]
      259 DUPTABLE                         R28 K74 [{"Wrapper"}]
      260 GETUPVAL                         R29 0
      261 GETTABLEKS                       R29 R29 K13 ["createElement"]
      263 LOADK                            R30 K14 ["Frame"]
      264 DUPTABLE                         R31 K75 [{["Size"], ["BackgroundTransparency"] = 1}]
      265 GETIMPORT                        R32 K41 [UDim2.new]
      267 LOADN                            R33 0
      268 LOADN                            R34 60
      269 LOADN                            R35 1
      270 LOADN                            R36 0
      271 CALL                             R32 4 1
      272 SETTABLEKS                       R32 R31 K10 ["Size"]
      274 DUPTABLE                         R32 K24 [{"LoadingIndicator"}]
      275 GETUPVAL                         R33 0
      276 GETTABLEKS                       R33 R33 K13 ["createElement"]
      278 GETUPVAL                         R34 1
      279 CALL                             R33 1 1
      280 SETTABLEKS                       R33 R32 K23 ["LoadingIndicator"]
      282 CALL                             R29 3 1
      283 SETTABLEKS                       R29 R28 K73 ["Wrapper"]
      285 CALL                             R25 3 1
      286 SETTABLEKS                       R25 R24 K23 ["LoadingIndicator"]
      288 CALL                             R21 3 1
      289 SETTABLEKS                       R21 R20 K39 ["StyledScrollingFrame"]
      291 CALL                             R17 3 -1
      292 RETURN                           R17 -1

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
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R0 K9 ["Src"]
       21 GETTABLEKS                       R4 R4 K10 ["Util"]
       23 GETIMPORT                        R5 K6 [require]
       25 GETTABLEKS                       R6 R4 K11 ["Constants"]
       27 CALL                             R5 1 1
       28 GETIMPORT                        R6 K6 [require]
       30 GETTABLEKS                       R7 R0 K9 ["Src"]
       32 GETTABLEKS                       R7 R7 K12 ["ContextServices"]
       34 GETTABLEKS                       R7 R7 K13 ["NavigationContext"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K6 [require]
       39 GETTABLEKS                       R8 R0 K9 ["Src"]
       41 GETTABLEKS                       R8 R8 K14 ["Components"]
       43 GETTABLEKS                       R8 R8 K15 ["StyledScrollingFrame"]
       45 CALL                             R7 1 1
       46 GETIMPORT                        R8 K6 [require]
       48 GETTABLEKS                       R9 R0 K9 ["Src"]
       50 GETTABLEKS                       R9 R9 K14 ["Components"]
       52 GETTABLEKS                       R9 R9 K16 ["NoSceneSuggestions"]
       54 CALL                             R8 1 1
       55 GETTABLEKS                       R9 R3 K12 ["ContextServices"]
       57 GETTABLEKS                       R10 R9 K17 ["withContext"]
       59 GETTABLEKS                       R11 R3 K18 ["UI"]
       61 GETTABLEKS                       R11 R11 K19 ["LoadingIndicator"]
       63 GETTABLEKS                       R12 R3 K18 ["UI"]
       65 GETTABLEKS                       R12 R12 K20 ["Pane"]
       67 GETTABLEKS                       R13 R2 K21 ["PureComponent"]
       69 LOADK                            R15 K22 ["LoadScroller"]
       70 NAMECALL                         R13 R13 K23 ["extend"]
       72 CALL                             R13 2 1
       73 DUPTABLE                         R14 K25 [{"Size"}]
       74 GETIMPORT                        R15 K28 [UDim2.fromScale]
       76 LOADN                            R16 1
       77 LOADN                            R17 1
       78 CALL                             R15 2 1
       79 SETTABLEKS                       R15 R14 K24 ["Size"]
       81 SETTABLEKS                       R14 R13 K29 ["defaultProps"]
       83 DUPCLOSURE                       R14 K30 [PROTO_3]
       84 CAPTURE                          VAL R2
       85 CAPTURE                          VAL R5
       86 SETTABLEKS                       R14 R13 K31 ["init"]
       88 DUPCLOSURE                       R14 K32 [PROTO_4]
       89 SETTABLEKS                       R14 R13 K33 ["didMount"]
       91 DUPCLOSURE                       R14 K34 [PROTO_5]
       92 SETTABLEKS                       R14 R13 K35 ["didUpdate"]
       94 DUPCLOSURE                       R14 K36 [PROTO_6]
       95 CAPTURE                          VAL R2
       96 CAPTURE                          VAL R11
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R8
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R12
      101 SETTABLEKS                       R14 R13 K37 ["render"]
      103 MOVE                             R14 R10
      104 DUPTABLE                         R15 K40 [{"Stylizer", "Navigation"}]
      105 GETTABLEKS                       R16 R9 K38 ["Stylizer"]
      107 SETTABLEKS                       R16 R15 K38 ["Stylizer"]
      109 SETTABLEKS                       R6 R15 K39 ["Navigation"]
      111 CALL                             R14 1 1
      112 MOVE                             R15 R13
      113 CALL                             R14 1 1
      114 MOVE                             R13 R14
      115 RETURN                           R13 1
