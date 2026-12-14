PROTO_0:
        0 MOVE                             R3 R0
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 JUMPIFEQKNIL                     R1 ; [+3]
        6 JUMPIFLE                         R6 R1 ; [+98]
        8 LOADB                            R8 1
        9 GETTABLEKS                       R9 R7 K0 ["openInProgressUri"]
       11 JUMPIFEQKNIL                     R9 ; [+15]
       13 LOADB                            R8 0
       14 GETTABLEKS                       R9 R7 K1 ["baseUri"]
       16 JUMPIFEQKNIL                     R9 ; [+10]
       18 GETUPVAL                         R9 0
       19 GETTABLEKS                       R9 R9 K2 ["equals"]
       21 GETTABLEKS                       R10 R7 K1 ["baseUri"]
       23 GETTABLEKS                       R11 R7 K0 ["openInProgressUri"]
       25 CALL                             R9 2 1
       26 NOT                              R8 R9
       27 GETUPVAL                         R9 1
       28 CALL                             R9 0 1
       29 JUMPIFNOT                        R9 ; [+1]
       30 JUMPIF                           R2 ; [+13]
       31 JUMPIFNOT                        R8 ; [+12]
       32 GETTABLEKS                       R9 R7 K3 ["lastOpenTime"]
       34 JUMPIFNOT                        R9 ; [+9]
       35 GETIMPORT                        R10 K6 [os.clock]
       37 CALL                             R10 0 1
       38 GETTABLEKS                       R11 R7 K3 ["lastOpenTime"]
       40 SUB                              R9 R10 R11
       41 GETUPVAL                         R10 2
       42 JUMPIFLT                         R9 R10 ; [+62]
       44 GETTABLEKS                       R9 R7 K7 ["open"]
       46 JUMPIFNOT                        R9 ; [+5]
       47 GETIMPORT                        R9 K6 [os.clock]
       49 CALL                             R9 0 1
       50 SETTABLEKS                       R9 R7 K8 ["closeTime"]
       52 LOADB                            R9 0
       53 SETTABLEKS                       R9 R7 K7 ["open"]
       55 GETTABLEKS                       R9 R7 K9 ["panel"]
       57 LOADB                            R10 0
       58 SETTABLEKS                       R10 R9 K10 ["Enabled"]
       60 GETTABLEKS                       R9 R7 K11 ["attachment"]
       62 JUMPIFNOT                        R9 ; [+8]
       63 GETIMPORT                        R9 K6 [os.clock]
       65 CALL                             R9 0 1
       66 SETTABLEKS                       R9 R7 K12 ["lastCloseTime"]
       68 LOADNIL                          R9
       69 SETTABLEKS                       R9 R7 K11 ["attachment"]
       71 GETUPVAL                         R9 1
       72 CALL                             R9 0 1
       73 JUMPIFNOT                        R9 ; [+4]
       74 JUMPIFNOT                        R2 ; [+3]
       75 LOADNIL                          R9
       76 SETTABLEKS                       R9 R7 K13 ["prevAttachment"]
       78 LOADNIL                          R9
       79 SETTABLEKS                       R9 R7 K14 ["controls"]
       81 GETUPVAL                         R9 1
       82 CALL                             R9 0 1
       83 JUMPIFNOT                        R9 ; [+3]
       84 LOADNIL                          R9
       85 SETTABLEKS                       R9 R7 K15 ["renderControls"]
       87 GETTABLEKS                       R9 R7 K0 ["openInProgressUri"]
       89 JUMPIFNOT                        R9 ; [+3]
       90 LOADNIL                          R9
       91 SETTABLEKS                       R9 R7 K0 ["openInProgressUri"]
       93 GETTABLEKS                       R9 R7 K16 ["onClose"]
       95 JUMPIFNOT                        R9 ; [+3]
       96 GETTABLEKS                       R9 R7 K16 ["onClose"]
       98 CALL                             R9 0 0
       99 GETTABLEKS                       R9 R7 K17 ["root"]
      101 LOADNIL                          R11
      102 NAMECALL                         R9 R9 K18 ["render"]
      104 CALL                             R9 2 0
      105 FORGLOOP                         R3 2 ; [-102]
      107 RETURN                           R0 0

PROTO_1:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["open"]
        6 JUMPIFNOT                        R6 ; [+2]
        7 LOADB                            R6 1
        8 RETURN                           R6 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADB                            R1 0
       12 RETURN                           R1 1

PROTO_2:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["open"]
        6 JUMPIF                           R6 ; [+4]
        7 GETTABLEKS                       R6 R5 K1 ["openInProgressUri"]
        9 JUMPIFEQKNIL                     R6 ; [+3]
       11 LOADB                            R6 1
       12 RETURN                           R6 1
       13 FORGLOOP                         R1 2 ; [-10]
       15 LOADB                            R1 0
       16 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+20]
        3 JUMPIFNOTEQKNIL                  R0 ; [+19]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R2
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R8 R7 K0 ["open"]
       12 JUMPIFNOT                        R8 ; [+2]
       13 LOADB                            R1 1
       14 JUMP                             ; [+3]
       15 FORGLOOP                         R3 2 ; [-6]
       17 LOADB                            R1 0
       18 JUMPIFNOT                        R1 ; [+4]
       19 GETUPVAL                         R1 2
       20 GETTABLEKS                       R1 R1 K1 ["closeTooltips"]
       22 CALL                             R1 0 0
       23 GETUPVAL                         R1 3
       24 GETUPVAL                         R2 4
       25 MOVE                             R3 R0
       26 CALL                             R1 2 0
       27 GETUPVAL                         R1 0
       28 CALL                             R1 0 1
       29 JUMPIFNOT                        R1 ; [+4]
       30 GETUPVAL                         R1 3
       31 GETUPVAL                         R2 1
       32 MOVE                             R3 R0
       33 CALL                             R1 2 0
       34 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R0
        1 GETUPVAL                         R4 0
        2 LENGTH                           R3 R4
        3 LOADN                            R1 1
        4 LOADN                            R2 -1
        5 FORNPREP                         R1
        6 GETUPVAL                         R5 0
        7 GETTABLE                         R4 R5 R3
        8 GETTABLEKS                       R4 R4 K0 ["open"]
       10 JUMPIFNOT                        R4 ; [+3]
       11 GETUPVAL                         R4 0
       12 GETTABLE                         R0 R4 R3
       13 JUMP                             ; [+1]
       14 FORNLOOP                         R1
       15 GETUPVAL                         R1 1
       16 JUMPIFNOTEQ                      R1 R0 ; [+3]
       18 GETUPVAL                         R1 2
       19 CALL                             R1 0 0
       20 RETURN                           R0 0

PROTO_5:
        0 JUMPIFNOT                        R3 ; [+2]
        1 GETUPVAL                         R4 0
        2 JUMP                             ; [+1]
        3 GETUPVAL                         R4 1
        4 GETTABLE                         R5 R4 R1
        5 JUMPIFNOT                        R5 ; [+20]
        6 GETTABLE                         R5 R4 R1
        7 GETUPVAL                         R6 2
        8 CALL                             R6 0 1
        9 JUMPIFNOT                        R6 ; [+13]
       10 GETTABLEKS                       R6 R5 K0 ["open"]
       12 JUMPIFNOT                        R6 ; [+10]
       13 GETTABLEKS                       R6 R5 K1 ["onClose"]
       15 JUMPIFNOT                        R6 ; [+7]
       16 GETTABLEKS                       R6 R5 K1 ["onClose"]
       18 JUMPIFEQ                         R6 R2 ; [+4]
       20 GETTABLEKS                       R6 R5 K1 ["onClose"]
       22 CALL                             R6 0 0
       23 SETTABLEKS                       R2 R5 K1 ["onClose"]
       25 RETURN                           R5 1
       26 JUMPIFNOT                        R3 ; [+6]
       27 LOADK                            R5 K2 ["TooltipMenus/%*"]
       28 MOVE                             R7 R1
       29 NAMECALL                         R5 R5 K3 ["format"]
       31 CALL                             R5 2 1
       32 JUMP                             ; [+5]
       33 LOADK                            R5 K4 ["Menus/%*"]
       34 MOVE                             R7 R1
       35 NAMECALL                         R5 R5 K3 ["format"]
       37 CALL                             R5 2 1
       38 MOVE                             R8 R5
       39 DUPTABLE                         R9 K18 [{["Id"], ["InitialEnabled"] = False, ["MinSize"], ["Modal"] = False, ["Popup"], ["Tooltip"], ["Focusable"], ["Resizable"] = True, ["Size"], ["Title"], ["ZIndex"]}]
       40 SETTABLEKS                       R5 R9 K5 ["Id"]
       42 GETIMPORT                        R10 K21 [Vector2.new]
       44 LOADN                            R11 100
       45 LOADN                            R12 100
       46 CALL                             R10 2 1
       47 SETTABLEKS                       R10 R9 K8 ["MinSize"]
       49 JUMPIFNOT                        R3 ; [+2]
       50 LOADNIL                          R10
       51 JUMP                             ; [+1]
       52 DUPTABLE                         R10 K23 [{["PassesThroughMouseEvents"] = True}]
       53 SETTABLEKS                       R10 R9 K10 ["Popup"]
       55 JUMPIFNOT                        R3 ; [+2]
       56 LOADB                            R10 1
       57 JUMP                             ; [+1]
       58 LOADNIL                          R10
       59 SETTABLEKS                       R10 R9 K11 ["Tooltip"]
       61 JUMPIFNOT                        R3 ; [+2]
       62 LOADB                            R10 1
       63 JUMP                             ; [+1]
       64 LOADNIL                          R10
       65 SETTABLEKS                       R10 R9 K12 ["Focusable"]
       67 GETIMPORT                        R10 K21 [Vector2.new]
       69 LOADN                            R11 100
       70 LOADN                            R12 100
       71 CALL                             R10 2 1
       72 SETTABLEKS                       R10 R9 K15 ["Size"]
       74 SETTABLEKS                       R5 R9 K16 ["Title"]
       76 JUMPIFNOT                        R3 ; [+2]
       77 ADDK                             R10 R1 K24 [200]
       78 JUMP                             ; [+1]
       79 LOADN                            R10 200
       80 SETTABLEKS                       R10 R9 K17 ["ZIndex"]
       82 NAMECALL                         R6 R0 K25 ["CreateQWidgetPluginGui"]
       84 CALL                             R6 3 1
       85 GETIMPORT                        R7 K29 [Enum.ZIndexBehavior.Sibling]
       87 SETTABLEKS                       R7 R6 K27 ["ZIndexBehavior"]
       89 GETUPVAL                         R7 3
       90 GETTABLEKS                       R7 R7 K30 ["createRoot"]
       92 MOVE                             R8 R6
       93 CALL                             R7 1 1
       94 DUPTABLE                         R8 K37 [{["depth"], ["uri"], ["ref"], ["panel"], ["root"], [6] = False, ["onClose"], ["Panels"]}]
       95 LENGTH                           R10 R4
       96 ADDK                             R9 R10 K38 [1]
       97 SETTABLEKS                       R9 R8 K31 ["depth"]
       99 GETUPVAL                         R9 4
      100 GETTABLEKS                       R9 R9 K39 ["join"]
      102 NAMECALL                         R10 R0 K40 ["GetUri"]
      104 CALL                             R10 1 1
      105 DUPTABLE                         R11 K43 [{["Category"] = "Panels", ["ItemId"]}]
      106 SETTABLEKS                       R5 R11 K42 ["ItemId"]
      108 CALL                             R9 2 1
      109 SETTABLEKS                       R9 R8 K32 ["uri"]
      111 GETUPVAL                         R9 5
      112 GETTABLEKS                       R9 R9 K44 ["createRef"]
      114 CALL                             R9 0 1
      115 SETTABLEKS                       R9 R8 K33 ["ref"]
      117 SETTABLEKS                       R6 R8 K34 ["panel"]
      119 SETTABLEKS                       R7 R8 K35 ["root"]
      121 SETTABLEKS                       R2 R8 K1 ["onClose"]
      123 LOADK                            R11 K36 ["Panels"]
      124 NAMECALL                         R9 R0 K45 ["GetPluginComponent"]
      126 CALL                             R9 2 1
      127 SETTABLEKS                       R9 R8 K36 ["Panels"]
      129 SETTABLE                         R8 R4 R1
      130 LOADK                            R11 K46 ["PluginGui"]
      131 NAMECALL                         R9 R6 K47 ["IsA"]
      133 CALL                             R9 2 1
      134 JUMPIFNOT                        R9 ; [+7]
      135 NEWCLOSURE                       R11 P0
      136 CAPTURE                          VAL R4
      137 CAPTURE                          VAL R8
      138 CAPTURE                          UPVAL U6
      139 NAMECALL                         R9 R6 K48 ["BindToClose"]
      141 CALL                             R9 2 0
      142 RETURN                           R8 1

PROTO_6:
        0 LOADN                            R3 3000
        1 GETTABLEKS                       R4 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R4 R4 K1 ["X"]
        5 FASTCALL2                        MATH_MIN R3 R4 ; [+3]
        7 GETIMPORT                        R2 K4 [math.min]
        9 CALL                             R2 2 1
       10 FASTCALL1                        MATH_CEIL R2 ; [+2]
       11 GETIMPORT                        R1 K6 [math.ceil]
       13 CALL                             R1 1 1
       14 LOADN                            R4 3000
       15 GETTABLEKS                       R5 R0 K0 ["AbsoluteSize"]
       17 GETTABLEKS                       R5 R5 K7 ["Y"]
       19 FASTCALL2                        MATH_MIN R4 R5 ; [+3]
       21 GETIMPORT                        R3 K4 [math.min]
       23 CALL                             R3 2 1
       24 FASTCALL1                        MATH_CEIL R3 ; [+2]
       25 GETIMPORT                        R2 K6 [math.ceil]
       27 CALL                             R2 1 1
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R3 R3 K8 ["Panels"]
       31 GETUPVAL                         R5 0
       32 GETTABLEKS                       R5 R5 K9 ["panelUri"]
       34 GETIMPORT                        R6 K12 [Vector2.new]
       36 MOVE                             R7 R1
       37 MOVE                             R8 R2
       38 CALL                             R6 2 -1
       39 NAMECALL                         R3 R3 K13 ["SetSizeAsync"]
       41 CALL                             R3 -1 0
       42 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["Type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["Column"] ; [+6]
        4 GETUPVAL                         R1 0
        5 MOVE                             R2 R0
        6 DUPTABLE                         R3 K4 [{["Tags"] = "X-FitY"}]
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1
        9 RETURN                           R0 1

PROTO_8:
        0 DUPTABLE                         R1 K1 [{"Main"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["createElement"]
        4 LOADK                            R3 K3 ["Frame"]
        5 NEWTABLE                         R4 8 0
        7 GETTABLEKS                       R5 R0 K4 ["menu"]
        9 GETTABLEKS                       R5 R5 K5 ["ref"]
       11 SETTABLEKS                       R5 R4 K5 ["ref"]
       13 GETTABLEKS                       R6 R0 K6 ["hasMinWidth"]
       15 JUMPIFNOT                        R6 ; [+3]
       16 GETIMPORT                        R5 K10 [Enum.AutomaticSize.Y]
       18 JUMP                             ; [+1]
       19 LOADNIL                          R5
       20 SETTABLEKS                       R5 R4 K8 ["AutomaticSize"]
       22 GETTABLEKS                       R6 R0 K6 ["hasMinWidth"]
       24 JUMPIFNOT                        R6 ; [+7]
       25 GETIMPORT                        R5 K13 [UDim2.fromOffset]
       27 GETTABLEKS                       R6 R0 K14 ["minWidth"]
       29 LOADN                            R7 0
       30 CALL                             R5 2 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R5
       33 SETTABLEKS                       R5 R4 K15 ["Size"]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K16 ["Change"]
       38 GETTABLEKS                       R5 R5 K17 ["AbsoluteSize"]
       40 NEWCLOSURE                       R6 P0
       41 CAPTURE                          VAL R0
       42 SETTABLE                         R6 R4 R5
       43 GETUPVAL                         R5 0
       44 GETTABLEKS                       R5 R5 K18 ["Tag"]
       46 GETUPVAL                         R6 1
       47 LOADK                            R7 K19 ["Role-Menu"]
       48 GETTABLEKS                       R9 R0 K6 ["hasMinWidth"]
       50 JUMPIF                           R9 ; [+2]
       51 LOADK                            R8 K20 ["X-Fit"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R8
       54 CALL                             R6 2 1
       55 SETTABLE                         R6 R4 R5
       56 DUPTABLE                         R5 K23 [{"Menu", "StyleLink"}]
       57 GETUPVAL                         R6 0
       58 GETTABLEKS                       R6 R6 K2 ["createElement"]
       60 GETTABLEKS                       R7 R0 K24 ["view"]
       62 NEWTABLE                         R8 4 0
       64 GETTABLEKS                       R9 R0 K25 ["widgetUri"]
       66 SETTABLEKS                       R9 R8 K26 ["WidgetUri"]
       68 GETTABLEKS                       R9 R0 K27 ["plugin"]
       70 SETTABLEKS                       R9 R8 K28 ["Plugin"]
       72 GETTABLEKS                       R10 R0 K6 ["hasMinWidth"]
       74 JUMPIFNOT                        R10 ; [+7]
       75 GETUPVAL                         R9 2
       76 GETTABLEKS                       R10 R0 K29 ["menuControls"]
       78 DUPCLOSURE                       R11 K30 [PROTO_7]
       79 CAPTURE                          UPVAL U3
       80 CALL                             R9 2 1
       81 JUMP                             ; [+2]
       82 GETTABLEKS                       R9 R0 K29 ["menuControls"]
       84 SETTABLEKS                       R9 R8 K31 ["Controls"]
       86 GETUPVAL                         R9 0
       87 GETTABLEKS                       R9 R9 K18 ["Tag"]
       89 GETUPVAL                         R10 1
       90 LOADK                            R11 K32 ["X-Top"]
       91 GETTABLEKS                       R13 R0 K6 ["hasMinWidth"]
       93 JUMPIFNOT                        R13 ; [+2]
       94 LOADK                            R12 K33 ["X-FitY"]
       95 JUMP                             ; [+1]
       96 LOADK                            R12 K20 ["X-Fit"]
       97 LOADK                            R13 K34 ["data-testid=%*"]
       98 GETUPVAL                         R15 4
       99 GETTABLEKS                       R16 R0 K25 ["widgetUri"]
      101 CALL                             R15 1 1
      102 NAMECALL                         R13 R13 K35 ["format"]
      104 CALL                             R13 2 1
      105 CALL                             R10 3 1
      106 SETTABLE                         R10 R8 R9
      107 CALL                             R6 2 1
      108 SETTABLEKS                       R6 R5 K21 ["Menu"]
      110 GETUPVAL                         R6 0
      111 GETTABLEKS                       R6 R6 K2 ["createElement"]
      113 LOADK                            R7 K22 ["StyleLink"]
      114 DUPTABLE                         R8 K37 [{"StyleSheet"}]
      115 GETTABLEKS                       R9 R0 K38 ["designContext"]
      117 NAMECALL                         R9 R9 K39 ["get"]
      119 CALL                             R9 1 1
      120 SETTABLEKS                       R9 R8 K36 ["StyleSheet"]
      122 CALL                             R6 2 1
      123 SETTABLEKS                       R6 R5 K22 ["StyleLink"]
      125 CALL                             R2 3 1
      126 SETTABLEKS                       R2 R1 K0 ["Main"]
      128 DUPTABLE                         R2 K41 [{"ContextStack"}]
      129 GETUPVAL                         R3 0
      130 GETTABLEKS                       R3 R3 K2 ["createElement"]
      132 GETUPVAL                         R4 5
      133 DUPTABLE                         R5 K43 [{"providers"}]
      134 NEWTABLE                         R6 0 2
      136 GETUPVAL                         R7 0
      137 GETTABLEKS                       R7 R7 K2 ["createElement"]
      139 GETUPVAL                         R8 6
      140 DUPTABLE                         R9 K45 [{"onStyleSheetChange"}]
      141 GETTABLEKS                       R10 R0 K46 ["onFoundationStyleSheetChange"]
      143 SETTABLEKS                       R10 R9 K44 ["onStyleSheetChange"]
      145 CALL                             R7 2 1
      146 GETUPVAL                         R8 0
      147 GETTABLEKS                       R8 R8 K2 ["createElement"]
      149 GETUPVAL                         R9 7
      150 GETTABLEKS                       R9 R9 K47 ["Provider"]
      152 DUPTABLE                         R10 K49 [{"value"}]
      153 GETTABLEKS                       R11 R0 K50 ["controlSignalStore"]
      155 SETTABLEKS                       R11 R10 K48 ["value"]
      157 CALL                             R8 2 -1
      158 SETLIST                          R6 R7 -1 [1]
      160 SETTABLEKS                       R6 R5 K42 ["providers"]
      162 MOVE                             R6 R1
      163 CALL                             R3 3 1
      164 SETTABLEKS                       R3 R2 K40 ["ContextStack"]
      166 GETTABLEKS                       R3 R0 K4 ["menu"]
      168 GETTABLEKS                       R3 R3 K51 ["root"]
      170 GETUPVAL                         R5 8
      171 GETTABLEKS                       R5 R5 K52 ["provide"]
      173 NEWTABLE                         R6 0 5
      175 GETTABLEKS                       R7 R0 K38 ["designContext"]
      177 GETTABLEKS                       R8 R0 K53 ["localizationContext"]
      179 GETTABLEKS                       R9 R0 K54 ["pluginContext"]
      181 GETTABLEKS                       R10 R0 K55 ["focusContext"]
      183 GETUPVAL                         R11 9
      184 GETTABLEKS                       R11 R11 K56 ["new"]
      186 GETTABLEKS                       R12 R0 K57 ["menuContextData"]
      188 CALL                             R11 1 -1
      189 SETLIST                          R6 R7 -1 [1]
      191 MOVE                             R7 R2
      192 CALL                             R5 2 -1
      193 NAMECALL                         R3 R3 K58 ["render"]
      195 CALL                             R3 -1 0
      196 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K2 [{[1] = False}]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K16 [{"menu", "menuControls", "view", "widgetUri", "plugin", "Panels", "panelUri", "hasMinWidth", "minWidth", "designContext", "localizationContext", "pluginContext", "focusContext", "controlSignalStore", "onFoundationStyleSheetChange", "menuContextData"}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["menu"]
        5 SETTABLEKS                       R0 R2 K1 ["menuControls"]
        7 GETUPVAL                         R3 2
        8 SETTABLEKS                       R3 R2 K2 ["view"]
       10 GETUPVAL                         R3 3
       11 SETTABLEKS                       R3 R2 K3 ["widgetUri"]
       13 GETUPVAL                         R3 4
       14 SETTABLEKS                       R3 R2 K4 ["plugin"]
       16 GETUPVAL                         R3 5
       17 SETTABLEKS                       R3 R2 K5 ["Panels"]
       19 GETUPVAL                         R3 6
       20 SETTABLEKS                       R3 R2 K6 ["panelUri"]
       22 GETUPVAL                         R3 7
       23 SETTABLEKS                       R3 R2 K7 ["hasMinWidth"]
       25 GETUPVAL                         R3 8
       26 SETTABLEKS                       R3 R2 K8 ["minWidth"]
       28 GETUPVAL                         R3 9
       29 SETTABLEKS                       R3 R2 K9 ["designContext"]
       31 GETUPVAL                         R3 10
       32 SETTABLEKS                       R3 R2 K10 ["localizationContext"]
       34 GETUPVAL                         R3 11
       35 SETTABLEKS                       R3 R2 K11 ["pluginContext"]
       37 GETUPVAL                         R3 12
       38 SETTABLEKS                       R3 R2 K12 ["focusContext"]
       40 GETUPVAL                         R3 13
       41 SETTABLEKS                       R3 R2 K13 ["controlSignalStore"]
       43 GETUPVAL                         R3 14
       44 SETTABLEKS                       R3 R2 K14 ["onFoundationStyleSheetChange"]
       46 DUPTABLE                         R3 K20 [{"depth", "menuOnLeft", "allowInMenuTooltips"}]
       47 GETUPVAL                         R4 15
       48 SETTABLEKS                       R4 R3 K17 ["depth"]
       50 GETUPVAL                         R4 16
       51 JUMPIF                           R4 ; [+3]
       52 GETUPVAL                         R4 17
       53 GETTABLEKS                       R4 R4 K18 ["menuOnLeft"]
       55 SETTABLEKS                       R4 R3 K18 ["menuOnLeft"]
       57 GETUPVAL                         R5 18
       58 CALL                             R5 0 1
       59 JUMPIFNOT                        R5 ; [+2]
       60 GETUPVAL                         R4 19
       61 JUMP                             ; [+1]
       62 LOADNIL                          R4
       63 SETTABLEKS                       R4 R3 K19 ["allowInMenuTooltips"]
       65 SETTABLEKS                       R3 R2 K15 ["menuContextData"]
       67 CALL                             R1 1 0
       68 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["InteractionTelemetry"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 DUPTABLE                         R3 K7 [{["functionType"] = "Navigation", ["sourceType"] = "Widget", ["sourceData"]}]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K8 ["toString"]
        9 GETUPVAL                         R5 2
       10 CALL                             R4 1 1
       11 SETTABLEKS                       R4 R3 K6 ["sourceData"]
       13 NAMECALL                         R1 R0 K9 ["ReportInteractionAsync"]
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_13:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R6 0
        1 ADDK                             R6 R6 K0 [1]
        2 SETUPVAL                         R6 0
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K1 ["depth"]
        6 ADDK                             R6 R7 K0 [1]
        7 GETUPVAL                         R7 2
        8 NAMECALL                         R7 R7 K2 ["get"]
       10 CALL                             R7 1 1
       11 GETUPVAL                         R8 3
       12 GETTABLEKS                       R8 R8 K3 ["wrap"]
       14 NAMECALL                         R9 R7 K4 ["GetUri"]
       16 CALL                             R9 1 -1
       17 CALL                             R8 -1 1
       18 GETUPVAL                         R9 4
       19 CALL                             R9 0 1
       20 JUMPIFNOT                        R9 ; [+11]
       21 JUMPIFEQKNIL                     R5 ; [+3]
       23 MOVE                             R9 R5
       24 JUMP                             ; [+7]
       25 GETUPVAL                         R10 1
       26 GETTABLEKS                       R10 R10 K5 ["allowInMenuTooltips"]
       28 JUMPIFEQKB                       R10 TRUE ; [+2]
       30 LOADB                            R9 0 +1
       31 LOADB                            R9 1
       32 JUMPIFNOT                        R9 ; [+2]
       33 GETUPVAL                         R10 5
       34 JUMP                             ; [+1]
       35 GETUPVAL                         R10 6
       36 GETUPVAL                         R11 4
       37 CALL                             R11 0 1
       38 JUMPIFNOT                        R11 ; [+74]
       39 GETTABLE                         R11 R10 R6
       40 JUMPIFNOT                        R11 ; [+37]
       41 GETTABLEKS                       R12 R11 K6 ["prevAttachment"]
       43 JUMPIFNOT                        R12 ; [+34]
       44 GETUPVAL                         R12 3
       45 GETTABLEKS                       R12 R12 K7 ["equals"]
       47 GETTABLEKS                       R13 R11 K6 ["prevAttachment"]
       49 GETTABLEKS                       R13 R13 K8 ["TargetWidgetUri"]
       51 MOVE                             R14 R1
       52 CALL                             R12 2 1
       53 JUMPIFNOT                        R12 ; [+24]
       54 GETTABLEKS                       R14 R11 K10 ["lastOpenTime"]
       56 ORK                              R13 R14 K9 [0]
       57 GETTABLEKS                       R15 R11 K11 ["lastCloseTime"]
       59 ORK                              R14 R15 K9 [0]
       60 FASTCALL2                        MATH_MAX R13 R14 ; [+3]
       62 GETIMPORT                        R12 K14 [math.max]
       64 CALL                             R12 2 1
       65 MOVE                             R13 R12
       66 JUMPIFNOT                        R13 ; [+9]
       67 GETIMPORT                        R14 K17 [os.clock]
       69 CALL                             R14 0 1
       70 GETUPVAL                         R16 7
       71 ADD                              R15 R12 R16
       72 JUMPIFLT                         R14 R15 ; [+2]
       74 LOADB                            R13 0 +1
       75 LOADB                            R13 1
       76 JUMPIFNOT                        R13 ; [+1]
       77 RETURN                           R11 1
       78 JUMPIFNOTEQKN                    R6 K0 [1] ; [+34]
       80 JUMPIFNOT                        R9 ; [+2]
       81 GETUPVAL                         R12 6
       82 JUMP                             ; [+1]
       83 GETUPVAL                         R12 5
       84 MOVE                             R14 R12
       85 LOADNIL                          R15
       86 LOADNIL                          R16
       87 FORGPREP                         R14
       88 GETTABLEKS                       R19 R18 K18 ["open"]
       90 JUMPIF                           R19 ; [+4]
       91 GETTABLEKS                       R19 R18 K19 ["openInProgressUri"]
       93 JUMPIFEQKNIL                     R19 ; [+3]
       95 LOADB                            R13 1
       96 JUMP                             ; [+3]
       97 FORGLOOP                         R14 2 ; [-10]
       99 LOADB                            R13 0
      100 JUMPIFNOT                        R13 ; [+12]
      101 GETUPVAL                         R13 5
      102 JUMPIFNOTEQ                      R12 R13 ; [+5]
      104 GETUPVAL                         R13 8
      105 GETTABLEKS                       R13 R13 K20 ["closeTooltips"]
      107 CALL                             R13 0 0
      108 GETUPVAL                         R13 9
      109 MOVE                             R14 R12
      110 LOADNIL                          R15
      111 LOADB                            R16 1
      112 CALL                             R13 3 0
      113 JUMPIFNOT                        R9 ; [+6]
      114 LOADK                            R11 K21 ["TooltipMenus/%*"]
      115 MOVE                             R13 R6
      116 NAMECALL                         R11 R11 K22 ["format"]
      118 CALL                             R11 2 1
      119 JUMP                             ; [+5]
      120 LOADK                            R11 K23 ["Menus/%*"]
      121 MOVE                             R13 R6
      122 NAMECALL                         R11 R11 K22 ["format"]
      124 CALL                             R11 2 1
      125 GETUPVAL                         R12 3
      126 GETTABLEKS                       R12 R12 K24 ["join"]
      128 MOVE                             R13 R8
      129 DUPTABLE                         R14 K28 [{["Category"] = "Panels", ["ItemId"]}]
      130 SETTABLEKS                       R11 R14 K27 ["ItemId"]
      132 CALL                             R12 2 1
      133 GETUPVAL                         R13 10
      134 MOVE                             R14 R7
      135 MOVE                             R15 R6
      136 GETUPVAL                         R16 11
      137 MOVE                             R17 R9
      138 CALL                             R13 4 1
      139 SETTABLEKS                       R1 R13 K19 ["openInProgressUri"]
      141 LOADK                            R16 K26 ["Panels"]
      142 NAMECALL                         R14 R7 K29 ["GetPluginComponent"]
      144 CALL                             R14 2 1
      145 GETUPVAL                         R15 4
      146 CALL                             R15 0 1
      147 JUMPIF                           R15 ; [+37]
      148 GETTABLEKS                       R15 R13 K6 ["prevAttachment"]
      150 JUMPIFNOT                        R15 ; [+34]
      151 GETUPVAL                         R15 3
      152 GETTABLEKS                       R15 R15 K7 ["equals"]
      154 GETTABLEKS                       R16 R13 K6 ["prevAttachment"]
      156 GETTABLEKS                       R16 R16 K8 ["TargetWidgetUri"]
      158 MOVE                             R17 R1
      159 CALL                             R15 2 1
      160 JUMPIFNOT                        R15 ; [+24]
      161 GETTABLEKS                       R17 R13 K10 ["lastOpenTime"]
      163 ORK                              R16 R17 K9 [0]
      164 GETTABLEKS                       R18 R13 K11 ["lastCloseTime"]
      166 ORK                              R17 R18 K9 [0]
      167 FASTCALL2                        MATH_MAX R16 R17 ; [+3]
      169 GETIMPORT                        R15 K14 [math.max]
      171 CALL                             R15 2 1
      172 MOVE                             R16 R15
      173 JUMPIFNOT                        R16 ; [+9]
      174 GETIMPORT                        R17 K17 [os.clock]
      176 CALL                             R17 0 1
      177 GETUPVAL                         R19 7
      178 ADD                              R18 R15 R19
      179 JUMPIFLT                         R17 R18 ; [+2]
      181 LOADB                            R16 0 +1
      182 LOADB                            R16 1
      183 JUMPIFNOT                        R16 ; [+1]
      184 RETURN                           R13 1
      185 MOVE                             R17 R12
      186 GETIMPORT                        R18 K32 [Vector2.new]
      188 LOADN                            R19 0
      189 LOADN                            R20 0
      190 CALL                             R18 2 -1
      191 NAMECALL                         R15 R14 K33 ["SetSizeAsync"]
      193 CALL                             R15 -1 0
      194 GETTABLEKS                       R15 R13 K19 ["openInProgressUri"]
      196 JUMPIF                           R15 ; [+2]
      197 LOADNIL                          R15
      198 RETURN                           R15 1
      199 GETUPVAL                         R15 8
      200 GETTABLEKS                       R15 R15 K20 ["closeTooltips"]
      202 CALL                             R15 0 0
      203 GETUPVAL                         R15 8
      204 GETTABLEKS                       R15 R15 K34 ["cancelShowTooltip"]
      206 CALL                             R15 0 0
      207 GETUPVAL                         R16 12
      208 CALL                             R16 0 1
      209 JUMPIFNOT                        R16 ; [+5]
      210 JUMPIFNOTEQKNIL                  R4 ; [+2]
      212 LOADB                            R15 0 +1
      213 LOADB                            R15 1
      214 JUMP                             ; [+1]
      215 LOADB                            R15 0
      216 NEWCLOSURE                       R16 P0
      217 CAPTURE                          UPVAL U13
      218 CAPTURE                          VAL R13
      219 CAPTURE                          UPVAL U14
      220 CAPTURE                          VAL R1
      221 CAPTURE                          VAL R7
      222 CAPTURE                          VAL R14
      223 CAPTURE                          VAL R12
      224 CAPTURE                          VAL R15
      225 CAPTURE                          VAL R4
      226 CAPTURE                          UPVAL U15
      227 CAPTURE                          UPVAL U16
      228 CAPTURE                          UPVAL U2
      229 CAPTURE                          UPVAL U17
      230 CAPTURE                          UPVAL U18
      231 CAPTURE                          UPVAL U19
      232 CAPTURE                          VAL R6
      233 CAPTURE                          VAL R3
      234 CAPTURE                          UPVAL U1
      235 CAPTURE                          UPVAL U4
      236 CAPTURE                          VAL R9
      237 MOVE                             R17 R16
      238 MOVE                             R18 R0
      239 CALL                             R17 1 0
      240 GETUPVAL                         R17 20
      241 DUPTABLE                         R18 K38 [{"TargetWidgetUri", "TargetAnchorPoint", "SubjectAnchorPoint", "Offset"}]
      242 SETTABLEKS                       R1 R18 K8 ["TargetWidgetUri"]
      244 GETIMPORT                        R19 K32 [Vector2.new]
      246 LOADN                            R20 0
      247 LOADN                            R21 1
      248 CALL                             R19 2 1
      249 SETTABLEKS                       R19 R18 K35 ["TargetAnchorPoint"]
      251 GETIMPORT                        R19 K32 [Vector2.new]
      253 LOADN                            R20 0
      254 LOADN                            R21 0
      255 CALL                             R19 2 1
      256 SETTABLEKS                       R19 R18 K36 ["SubjectAnchorPoint"]
      258 GETIMPORT                        R19 K32 [Vector2.new]
      260 LOADN                            R20 0
      261 LOADN                            R21 0
      262 CALL                             R19 2 1
      263 SETTABLEKS                       R19 R18 K37 ["Offset"]
      265 MOVE                             R19 R2
      266 CALL                             R17 2 1
      267 MOVE                             R20 R12
      268 MOVE                             R21 R17
      269 NAMECALL                         R18 R14 K39 ["SetAttachmentAsync"]
      271 CALL                             R18 3 0
      272 GETTABLEKS                       R18 R13 K19 ["openInProgressUri"]
      274 JUMPIF                           R18 ; [+2]
      275 LOADNIL                          R18
      276 RETURN                           R18 1
      277 MOVE                             R20 R12
      278 NAMECALL                         R18 R14 K40 ["ShowIfAttachedAsync"]
      280 CALL                             R18 2 0
      281 GETTABLEKS                       R18 R13 K19 ["openInProgressUri"]
      283 JUMPIF                           R18 ; [+2]
      284 LOADNIL                          R18
      285 RETURN                           R18 1
      286 GETTABLEKS                       R18 R13 K41 ["panel"]
      288 LOADB                            R19 1
      289 SETTABLEKS                       R19 R18 K42 ["Enabled"]
      291 LOADB                            R18 1
      292 SETTABLEKS                       R18 R13 K18 ["open"]
      294 SETTABLEKS                       R17 R13 K6 ["prevAttachment"]
      296 SETTABLEKS                       R17 R13 K43 ["attachment"]
      298 SETTABLEKS                       R0 R13 K44 ["controls"]
      300 GETUPVAL                         R18 4
      301 CALL                             R18 0 1
      302 JUMPIFNOT                        R18 ; [+2]
      303 SETTABLEKS                       R16 R13 K45 ["renderControls"]
      305 GETIMPORT                        R18 K17 [os.clock]
      307 CALL                             R18 0 1
      308 SETTABLEKS                       R18 R13 K10 ["lastOpenTime"]
      310 LOADNIL                          R18
      311 SETTABLEKS                       R18 R13 K19 ["openInProgressUri"]
      313 SETTABLEKS                       R1 R13 K46 ["baseUri"]
      315 GETUPVAL                         R18 21
      316 DUPTABLE                         R19 K50 [{["isOpen"] = True, ["widgetUriString"]}]
      317 GETUPVAL                         R20 3
      318 GETTABLEKS                       R20 R20 K51 ["toString"]
      320 MOVE                             R21 R1
      321 CALL                             R20 1 1
      322 SETTABLEKS                       R20 R19 K49 ["widgetUriString"]
      324 CALL                             R18 1 0
      325 GETIMPORT                        R18 K54 [task.defer]
      327 NEWCLOSURE                       R19 P1
      328 CAPTURE                          VAL R7
      329 CAPTURE                          UPVAL U3
      330 CAPTURE                          VAL R1
      331 CALL                             R18 1 0
      332 RETURN                           R13 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+41]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["depth"]
        6 ADDK                             R0 R1 K0 [1]
        7 GETUPVAL                         R2 2
        8 GETTABLE                         R1 R2 R0
        9 GETUPVAL                         R3 3
       10 GETTABLE                         R2 R3 R0
       11 JUMPIFNOT                        R1 ; [+8]
       12 GETTABLEKS                       R3 R1 K2 ["open"]
       14 JUMPIFNOT                        R3 ; [+5]
       15 GETTABLEKS                       R3 R1 K3 ["onClose"]
       17 GETUPVAL                         R4 4
       18 JUMPIFEQ                         R3 R4 ; [+11]
       20 JUMPIFNOT                        R2 ; [+8]
       21 GETTABLEKS                       R3 R2 K2 ["open"]
       23 JUMPIFNOT                        R3 ; [+5]
       24 GETTABLEKS                       R3 R2 K3 ["onClose"]
       26 GETUPVAL                         R4 4
       27 JUMPIFEQ                         R3 R4 ; [+2]
       29 RETURN                           R0 0
       30 GETUPVAL                         R3 5
       31 GETUPVAL                         R5 1
       32 GETTABLEKS                       R5 R5 K1 ["depth"]
       34 LOADN                            R6 0
       35 JUMPIFNOTLT                      R6 R5 ; [+5]
       37 GETUPVAL                         R4 1
       38 GETTABLEKS                       R4 R4 K1 ["depth"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R4
       42 CALL                             R3 1 0
       43 RETURN                           R0 0
       44 GETUPVAL                         R0 5
       45 CALL                             R0 0 0
       46 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isOpen"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 RETURN                           R0 1
       12 LOADNIL                          R0
       13 RETURN                           R0 1

PROTO_17:
        0 JUMPIFNOT                        R0 ; [+9]
        1 GETTABLEKS                       R1 R0 K0 ["open"]
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETTABLEKS                       R1 R0 K1 ["renderControls"]
        6 JUMPIFNOT                        R1 ; [+3]
        7 GETTABLEKS                       R1 R0 K2 ["baseUri"]
        9 JUMPIF                           R1 ; [+2]
       10 LOADB                            R1 0
       11 RETURN                           R1 1
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K3 ["equals"]
       15 GETTABLEKS                       R2 R0 K2 ["baseUri"]
       17 GETUPVAL                         R3 1
       18 CALL                             R1 2 1
       19 JUMPIFNOT                        R1 ; [+9]
       20 GETUPVAL                         R1 2
       21 SETTABLEKS                       R1 R0 K4 ["controls"]
       23 GETTABLEKS                       R1 R0 K1 ["renderControls"]
       25 GETUPVAL                         R2 2
       26 CALL                             R1 1 0
       27 LOADB                            R1 1
       28 RETURN                           R1 1
       29 LOADB                            R1 0
       30 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["depth"]
        7 ADDK                             R2 R3 K0 [1]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R1
       11 CAPTURE                          VAL R0
       12 GETUPVAL                         R6 3
       13 GETTABLE                         R5 R6 R2
       14 JUMPIFNOT                        R5 ; [+9]
       15 GETTABLEKS                       R6 R5 K2 ["open"]
       17 JUMPIFNOT                        R6 ; [+6]
       18 GETTABLEKS                       R6 R5 K3 ["renderControls"]
       20 JUMPIFNOT                        R6 ; [+3]
       21 GETTABLEKS                       R6 R5 K4 ["baseUri"]
       23 JUMPIF                           R6 ; [+2]
       24 LOADB                            R4 0
       25 JUMP                             ; [+17]
       26 GETUPVAL                         R6 2
       27 GETTABLEKS                       R6 R6 K5 ["equals"]
       29 GETTABLEKS                       R7 R5 K4 ["baseUri"]
       31 MOVE                             R8 R1
       32 CALL                             R6 2 1
       33 JUMPIFNOT                        R6 ; [+8]
       34 SETTABLEKS                       R0 R5 K6 ["controls"]
       36 GETTABLEKS                       R6 R5 K3 ["renderControls"]
       38 MOVE                             R7 R0
       39 CALL                             R6 1 0
       40 LOADB                            R4 1
       41 JUMP                             ; [+1]
       42 LOADB                            R4 0
       43 JUMPIF                           R4 ; [+31]
       44 GETUPVAL                         R4 0
       45 CALL                             R4 0 1
       46 JUMPIFNOT                        R4 ; [+28]
       47 GETUPVAL                         R5 4
       48 GETTABLE                         R4 R5 R2
       49 JUMPIFNOT                        R4 ; [+25]
       50 GETTABLEKS                       R5 R4 K2 ["open"]
       52 JUMPIFNOT                        R5 ; [+22]
       53 GETTABLEKS                       R5 R4 K3 ["renderControls"]
       55 JUMPIFNOT                        R5 ; [+19]
       56 GETTABLEKS                       R5 R4 K4 ["baseUri"]
       58 JUMPIF                           R5 ; [+1]
       59 RETURN                           R0 0
       60 GETUPVAL                         R5 2
       61 GETTABLEKS                       R5 R5 K5 ["equals"]
       63 GETTABLEKS                       R6 R4 K4 ["baseUri"]
       65 MOVE                             R7 R1
       66 CALL                             R5 2 1
       67 JUMPIFNOT                        R5 ; [+7]
       68 SETTABLEKS                       R0 R4 K6 ["controls"]
       70 GETTABLEKS                       R5 R4 K3 ["renderControls"]
       72 MOVE                             R6 R0
       73 CALL                             R5 1 0
       74 RETURN                           R0 0
       75 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["use"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K0 ["use"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K0 ["use"]
       19 CALL                             R5 0 1
       20 GETUPVAL                         R6 5
       21 GETUPVAL                         R7 6
       22 CALL                             R6 1 1
       23 GETTABLEKS                       R8 R3 K1 ["get"]
       25 JUMPIFNOT                        R8 ; [+4]
       26 NAMECALL                         R7 R3 K1 ["get"]
       28 CALL                             R7 1 1
       29 JUMP                             ; [+1]
       30 DUPTABLE                         R7 K6 [{["depth"] = 0, ["menuOnLeft"] = False}]
       31 GETUPVAL                         R8 7
       32 GETTABLEKS                       R8 R8 K7 ["Util"]
       34 GETTABLEKS                       R8 R8 K8 ["createFoundationDesignBinding"]
       36 CALL                             R8 0 2
       37 GETUPVAL                         R10 8
       38 GETTABLEKS                       R10 R10 K9 ["useState"]
       40 DUPTABLE                         R11 K11 [{["isOpen"] = False}]
       41 CALL                             R10 1 2
       42 GETUPVAL                         R12 8
       43 GETTABLEKS                       R12 R12 K12 ["useCallback"]
       45 NEWCLOSURE                       R13 P0
       46 CAPTURE                          VAL R11
       47 NEWTABLE                         R14 0 0
       49 CALL                             R12 2 1
       50 GETUPVAL                         R13 9
       51 NEWCLOSURE                       R14 P1
       52 CAPTURE                          UPVAL U10
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R10
       55 NEWTABLE                         R15 0 2
       57 MOVE                             R16 R7
       58 MOVE                             R17 R10
       59 SETLIST                          R15 R16 2 [1]
       61 CALL                             R13 2 1
       62 NEWCLOSURE                       R14 P2
       63 CAPTURE                          UPVAL U11
       64 CAPTURE                          VAL R13
       65 CAPTURE                          VAL R1
       66 CAPTURE                          UPVAL U12
       67 CAPTURE                          UPVAL U13
       68 CAPTURE                          UPVAL U14
       69 CAPTURE                          UPVAL U15
       70 CAPTURE                          UPVAL U16
       71 CAPTURE                          UPVAL U17
       72 CAPTURE                          UPVAL U18
       73 CAPTURE                          UPVAL U19
       74 CAPTURE                          VAL R12
       75 CAPTURE                          UPVAL U20
       76 CAPTURE                          UPVAL U21
       77 CAPTURE                          VAL R0
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R9
       83 CAPTURE                          UPVAL U10
       84 CAPTURE                          VAL R11
       85 GETUPVAL                         R15 22
       86 NEWCLOSURE                       R16 P3
       87 CAPTURE                          VAL R10
       88 CAPTURE                          UPVAL U13
       89 CAPTURE                          VAL R13
       90 CAPTURE                          UPVAL U15
       91 CAPTURE                          UPVAL U14
       92 CAPTURE                          VAL R12
       93 CAPTURE                          UPVAL U23
       94 NEWTABLE                         R17 0 2
       96 MOVE                             R18 R10
       97 GETTABLEKS                       R19 R13 K2 ["depth"]
       99 SETLIST                          R17 R18 2 [1]
      101 CALL                             R15 2 0
      102 GETUPVAL                         R15 24
      103 MOVE                             R16 R14
      104 NEWTABLE                         R17 0 2
      106 MOVE                             R18 R13
      107 MOVE                             R19 R0
      108 SETLIST                          R17 R18 2 [1]
      110 CALL                             R15 2 1
      111 GETUPVAL                         R16 24
      112 NEWCLOSURE                       R17 P4
      113 CAPTURE                          UPVAL U13
      114 CAPTURE                          VAL R13
      115 CAPTURE                          UPVAL U12
      116 CAPTURE                          UPVAL U15
      117 CAPTURE                          UPVAL U14
      118 NEWTABLE                         R18 0 1
      120 MOVE                             R19 R13
      121 SETLIST                          R18 R19 1 [1]
      123 CALL                             R16 2 1
      124 MOVE                             R17 R15
      125 GETUPVAL                         R18 23
      126 MOVE                             R19 R13
      127 MOVE                             R20 R16
      128 RETURN                           R17 4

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
       18 GETTABLEKS                       R3 R3 K8 ["ReactRoblox"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K11 [game]
       30 LOADK                            R6 K12 ["StudioCloseMenuDelayAfterOpenMillis"]
       31 LOADN                            R7 200
       32 NAMECALL                         R4 R4 K13 ["DefineFastInt"]
       34 CALL                             R4 3 1
       35 GETIMPORT                        R5 K11 [game]
       37 LOADK                            R7 K14 ["StudioMenuOpenCooldownMillis"]
       38 LOADN                            R8 750
       39 NAMECALL                         R5 R5 K13 ["DefineFastInt"]
       41 CALL                             R5 3 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K15 ["Src"]
       46 GETTABLEKS                       R7 R7 K16 ["SharedFlags"]
       48 GETTABLEKS                       R7 R7 K17 ["getFFlagRibbonDropdownMinWidth"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K15 ["Src"]
       55 GETTABLEKS                       R8 R8 K16 ["SharedFlags"]
       57 GETTABLEKS                       R8 R8 K18 ["getFFlagRibbonMenuInMenuTooltips"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R1 K19 ["useCallback"]
       62 GETTABLEKS                       R9 R1 K20 ["useContext"]
       64 GETTABLEKS                       R10 R1 K21 ["useEffect"]
       66 GETTABLEKS                       R11 R1 K22 ["useMemo"]
       68 GETIMPORT                        R12 K5 [require]
       70 GETTABLEKS                       R13 R0 K6 ["Packages"]
       72 GETTABLEKS                       R13 R13 K23 ["ReactUtils"]
       74 CALL                             R12 1 1
       75 GETTABLEKS                       R13 R12 K24 ["ContextStack"]
       77 GETIMPORT                        R14 K5 [require]
       79 GETTABLEKS                       R15 R0 K15 ["Src"]
       81 GETTABLEKS                       R15 R15 K25 ["Contexts"]
       83 GETTABLEKS                       R15 R15 K26 ["ControlSignalStoreContext"]
       85 CALL                             R14 1 1
       86 GETIMPORT                        R15 K5 [require]
       88 GETTABLEKS                       R16 R0 K6 ["Packages"]
       90 GETTABLEKS                       R16 R16 K27 ["Framework"]
       92 CALL                             R15 1 1
       93 GETIMPORT                        R16 K5 [require]
       95 GETTABLEKS                       R17 R0 K15 ["Src"]
       97 GETTABLEKS                       R17 R17 K28 ["Types"]
       99 CALL                             R16 1 1
      100 GETTABLEKS                       R17 R3 K29 ["Util"]
      102 GETTABLEKS                       R17 R17 K30 ["StudioUri"]
      104 GETTABLEKS                       R18 R3 K31 ["Components"]
      106 GETTABLEKS                       R18 R18 K32 ["FoundationProviderAdapter"]
      108 GETIMPORT                        R19 K5 [require]
      110 GETTABLEKS                       R20 R0 K15 ["Src"]
      112 GETTABLEKS                       R20 R20 K29 ["Util"]
      114 GETTABLEKS                       R20 R20 K33 ["uriToTestId"]
      116 CALL                             R19 1 1
      117 GETIMPORT                        R20 K5 [require]
      119 GETTABLEKS                       R21 R0 K6 ["Packages"]
      121 GETTABLEKS                       R21 R21 K34 ["Dash"]
      123 CALL                             R20 1 1
      124 GETTABLEKS                       R21 R20 K35 ["join"]
      126 GETTABLEKS                       R22 R20 K36 ["map"]
      128 GETTABLEKS                       R23 R15 K37 ["Styling"]
      130 GETTABLEKS                       R24 R23 K38 ["joinTags"]
      132 GETTABLEKS                       R25 R15 K39 ["ContextServices"]
      134 GETTABLEKS                       R26 R25 K40 ["Localization"]
      136 GETTABLEKS                       R27 R25 K41 ["Plugin"]
      138 GETTABLEKS                       R28 R25 K42 ["Design"]
      140 GETTABLEKS                       R29 R25 K43 ["Focus"]
      142 GETIMPORT                        R30 K5 [require]
      144 GETTABLEKS                       R31 R0 K15 ["Src"]
      146 GETTABLEKS                       R31 R31 K44 ["Hooks"]
      148 GETTABLEKS                       R31 R31 K45 ["MenuSettings"]
      150 CALL                             R30 1 1
      151 GETIMPORT                        R31 K5 [require]
      153 GETTABLEKS                       R32 R0 K15 ["Src"]
      155 GETTABLEKS                       R32 R32 K44 ["Hooks"]
      157 GETTABLEKS                       R32 R32 K46 ["TooltipSettings"]
      159 CALL                             R31 1 1
      160 GETTABLEKS                       R32 R30 K47 ["menus"]
      162 GETTABLEKS                       R33 R30 K48 ["tooltipMenus"]
      164 GETTABLEKS                       R34 R30 K49 ["MenuContext"]
      166 DIVK                             R35 R4 K50 [1000]
      167 DIVK                             R36 R5 K50 [1000]
      168 LOADN                            R37 0
      169 DUPCLOSURE                       R38 K51 [PROTO_0]
      170 CAPTURE                          VAL R17
      171 CAPTURE                          VAL R7
      172 CAPTURE                          VAL R35
      173 DUPCLOSURE                       R39 K52 [PROTO_1]
      174 DUPCLOSURE                       R40 K53 [PROTO_2]
      175 DUPCLOSURE                       R41 K54 [PROTO_3]
      176 CAPTURE                          VAL R7
      177 CAPTURE                          VAL R33
      178 CAPTURE                          VAL R31
      179 CAPTURE                          VAL R38
      180 CAPTURE                          VAL R32
      181 DUPCLOSURE                       R42 K55 [PROTO_5]
      182 CAPTURE                          VAL R33
      183 CAPTURE                          VAL R32
      184 CAPTURE                          VAL R7
      185 CAPTURE                          VAL R2
      186 CAPTURE                          VAL R17
      187 CAPTURE                          VAL R1
      188 CAPTURE                          VAL R41
      189 DUPCLOSURE                       R43 K56 [PROTO_8]
      190 CAPTURE                          VAL R1
      191 CAPTURE                          VAL R24
      192 CAPTURE                          VAL R22
      193 CAPTURE                          VAL R21
      194 CAPTURE                          VAL R19
      195 CAPTURE                          VAL R13
      196 CAPTURE                          VAL R18
      197 CAPTURE                          VAL R14
      198 CAPTURE                          VAL R25
      199 CAPTURE                          VAL R34
      200 NEWCLOSURE                       R44 P6
      201 CAPTURE                          VAL R27
      202 CAPTURE                          VAL R28
      203 CAPTURE                          VAL R34
      204 CAPTURE                          VAL R29
      205 CAPTURE                          VAL R26
      206 CAPTURE                          VAL R9
      207 CAPTURE                          VAL R14
      208 CAPTURE                          VAL R3
      209 CAPTURE                          VAL R1
      210 CAPTURE                          VAL R11
      211 CAPTURE                          VAL R21
      212 CAPTURE                          REF R37
      213 CAPTURE                          VAL R17
      214 CAPTURE                          VAL R7
      215 CAPTURE                          VAL R33
      216 CAPTURE                          VAL R32
      217 CAPTURE                          VAL R36
      218 CAPTURE                          VAL R31
      219 CAPTURE                          VAL R38
      220 CAPTURE                          VAL R42
      221 CAPTURE                          VAL R6
      222 CAPTURE                          VAL R43
      223 CAPTURE                          VAL R10
      224 CAPTURE                          VAL R41
      225 CAPTURE                          VAL R8
      226 CLOSEUPVALS                      R37
      227 RETURN                           R44 1
