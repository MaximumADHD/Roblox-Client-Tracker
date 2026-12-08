PROTO_0:
        0 LOADK                            R0 K0 ["Dialog_%*"]
        1 GETUPVAL                         R2 0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K1 ["uri"]
        5 CALL                             R2 1 1
        6 NAMECALL                         R0 R0 K2 ["format"]
        8 CALL                             R0 2 1
        9 GETUPVAL                         R2 2
       10 JUMPIFEQKNIL                     R2 ; [+8]
       12 LOADK                            R1 K3 ["%*_%*"]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 2
       15 NAMECALL                         R1 R1 K2 ["format"]
       17 CALL                             R1 3 1
       18 RETURN                           R1 1
       19 MOVE                             R1 R0
       20 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Panels"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["join"]
        3 GETUPVAL                         R1 1
        4 NAMECALL                         R1 R1 K1 ["GetUri"]
        6 CALL                             R1 1 1
        7 DUPTABLE                         R2 K5 [{["Category"] = "Panels", ["ItemId"]}]
        8 GETUPVAL                         R3 2
        9 SETTABLEKS                       R3 R2 K4 ["ItemId"]
       11 CALL                             R0 2 -1
       12 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R2 2
        2 DUPTABLE                         R3 K11 [{[1], ["InitialEnabled"] = True, ["ToolDialog"], ["Modal"], ["Size"], ["DisableTitleBar"], ["Title"], ["TitleBarColor"], ["Resizable"], ["MinSize"]}]
        3 GETUPVAL                         R4 2
        4 SETTABLEKS                       R4 R3 K0 ["Id"]
        6 GETUPVAL                         R4 3
        7 GETTABLEKS                       R4 R4 K12 ["toolDialog"]
        9 SETTABLEKS                       R4 R3 K3 ["ToolDialog"]
       11 GETUPVAL                         R5 3
       12 GETTABLEKS                       R5 R5 K13 ["modal"]
       14 JUMPIFNOTEQKB                    R5 FALSE ; [+2]
       16 LOADB                            R4 0 +1
       17 LOADB                            R4 1
       18 SETTABLEKS                       R4 R3 K4 ["Modal"]
       20 GETIMPORT                        R4 K16 [Vector2.max]
       22 GETUPVAL                         R5 3
       23 GETTABLEKS                       R5 R5 K17 ["getSize"]
       25 LOADB                            R6 0
       26 CALL                             R5 1 1
       27 GETIMPORT                        R6 K19 [Vector2.new]
       29 LOADN                            R7 1
       30 LOADN                            R8 1
       31 CALL                             R6 2 -1
       32 CALL                             R4 -1 1
       33 SETTABLEKS                       R4 R3 K5 ["Size"]
       35 GETUPVAL                         R5 3
       36 GETTABLEKS                       R5 R5 K20 ["onClose"]
       38 JUMPIFEQKNIL                     R5 ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 SETTABLEKS                       R4 R3 K6 ["DisableTitleBar"]
       44 GETUPVAL                         R4 3
       45 GETTABLEKS                       R4 R4 K21 ["windowTitle"]
       47 SETTABLEKS                       R4 R3 K7 ["Title"]
       49 GETUPVAL                         R4 4
       50 SETTABLEKS                       R4 R3 K8 ["TitleBarColor"]
       52 GETUPVAL                         R4 3
       53 GETTABLEKS                       R4 R4 K22 ["resizable"]
       55 SETTABLEKS                       R4 R3 K9 ["Resizable"]
       57 GETUPVAL                         R4 3
       58 GETTABLEKS                       R4 R4 K23 ["minSize"]
       60 SETTABLEKS                       R4 R3 K10 ["MinSize"]
       62 NAMECALL                         R0 R0 K24 ["CreateQWidgetPluginGui"]
       64 CALL                             R0 3 1
       65 SETUPVAL                         R0 0
       66 GETUPVAL                         R0 0
       67 LOADK                            R2 K25 ["PluginGui"]
       68 NAMECALL                         R0 R0 K26 ["IsA"]
       70 CALL                             R0 2 1
       71 JUMPIFNOT                        R0 ; [+22]
       72 GETUPVAL                         R0 3
       73 GETTABLEKS                       R0 R0 K21 ["windowTitle"]
       75 JUMPIFEQKNIL                     R0 ; [+7]
       77 GETUPVAL                         R0 0
       78 GETUPVAL                         R1 3
       79 GETTABLEKS                       R1 R1 K21 ["windowTitle"]
       81 SETTABLEKS                       R1 R0 K7 ["Title"]
       83 GETUPVAL                         R0 3
       84 GETTABLEKS                       R0 R0 K20 ["onClose"]
       86 JUMPIFNOT                        R0 ; [+7]
       87 GETUPVAL                         R0 0
       88 GETUPVAL                         R2 3
       89 GETTABLEKS                       R2 R2 K20 ["onClose"]
       91 NAMECALL                         R0 R0 K27 ["BindToClose"]
       93 CALL                             R0 2 0
       94 GETUPVAL                         R0 0
       95 GETIMPORT                        R1 K31 [Enum.ZIndexBehavior.Sibling]
       97 SETTABLEKS                       R1 R0 K29 ["ZIndexBehavior"]
       99 GETUPVAL                         R0 5
      100 GETUPVAL                         R1 0
      101 CALL                             R0 1 0
      102 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K2 [task.cancel]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K3 ["Destroy"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 2
       11 LOADNIL                          R1
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 LOADNIL                          R0
        1 GETIMPORT                        R1 K2 [task.spawn]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          REF R0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CALL                             R1 1 1
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          VAL R1
       13 CAPTURE                          REF R0
       14 CAPTURE                          UPVAL U4
       15 CLOSEUPVALS                      R0
       16 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SetSizeAsync"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R1 K2 [Vector2.max]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["getSize"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 GETIMPORT                        R3 K5 [Vector2.new]
        9 LOADN                            R4 1
       10 LOADN                            R5 1
       11 CALL                             R3 2 -1
       12 CALL                             R1 -1 1
       13 GETIMPORT                        R2 K8 [task.spawn]
       15 NEWCLOSURE                       R3 P0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["resizable"]
        5 JUMPIFNOT                        R0 ; [+2]
        6 LOADNIL                          R0
        7 RETURN                           R0 1
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["createEffect"]
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CALL                             R0 1 -1
       16 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 DUPTABLE                         R0 K2 [{"id", "pluginGui"}]
        5 GETUPVAL                         R1 1
        6 SETTABLEKS                       R1 R0 K0 ["id"]
        8 GETUPVAL                         R1 0
        9 SETTABLEKS                       R1 R0 K1 ["pluginGui"]
       11 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 NAMECALL                         R1 R1 K1 ["get"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 CALL                             R2 0 1
        9 GETTABLEKS                       R3 R2 K2 ["Color"]
       11 GETTABLEKS                       R3 R3 K3 ["Surface"]
       13 GETTABLEKS                       R3 R3 K4 ["Surface_200"]
       15 GETTABLEKS                       R3 R3 K5 ["Color3"]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K6 ["useContext"]
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R5 R5 K7 ["Context"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R6 R0 K8 ["dmId"]
       26 OR                               R5 R6 R4
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K9 ["useMemo"]
       30 NEWCLOSURE                       R7 P0
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R5
       34 NEWTABLE                         R8 0 2
       36 GETTABLEKS                       R9 R0 K10 ["uri"]
       38 MOVE                             R10 R5
       39 SETLIST                          R8 R9 2 [1]
       41 CALL                             R6 2 1
       42 GETUPVAL                         R7 2
       43 GETTABLEKS                       R7 R7 K9 ["useMemo"]
       45 NEWCLOSURE                       R8 P1
       46 CAPTURE                          VAL R1
       47 NEWTABLE                         R9 0 1
       49 MOVE                             R10 R1
       50 SETLIST                          R9 R10 1 [1]
       52 CALL                             R7 2 1
       53 GETUPVAL                         R8 2
       54 GETTABLEKS                       R8 R8 K9 ["useMemo"]
       56 NEWCLOSURE                       R9 P2
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R6
       60 NEWTABLE                         R10 0 2
       62 MOVE                             R11 R1
       63 MOVE                             R12 R6
       64 SETLIST                          R10 R11 2 [1]
       66 CALL                             R8 2 1
       67 GETUPVAL                         R9 2
       68 GETTABLEKS                       R9 R9 K11 ["useState"]
       70 LOADNIL                          R10
       71 CALL                             R9 1 2
       72 GETUPVAL                         R11 2
       73 GETTABLEKS                       R11 R11 K12 ["useEffect"]
       75 NEWCLOSURE                       R12 P3
       76 CAPTURE                          VAL R1
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R0
       79 CAPTURE                          VAL R3
       80 CAPTURE                          VAL R10
       81 NEWTABLE                         R13 0 8
       83 MOVE                             R14 R1
       84 MOVE                             R15 R6
       85 GETTABLEKS                       R16 R0 K13 ["getSize"]
       87 GETTABLEKS                       R17 R0 K14 ["minSize"]
       89 GETTABLEKS                       R18 R0 K15 ["resizable"]
       91 GETTABLEKS                       R19 R0 K16 ["windowTitle"]
       93 MOVE                             R20 R10
       94 MOVE                             R21 R3
       95 SETLIST                          R13 R14 8 [1]
       97 CALL                             R11 2 0
       98 GETUPVAL                         R11 2
       99 GETTABLEKS                       R11 R11 K12 ["useEffect"]
      101 NEWCLOSURE                       R12 P4
      102 CAPTURE                          VAL R9
      103 CAPTURE                          VAL R0
      104 CAPTURE                          UPVAL U6
      105 CAPTURE                          VAL R7
      106 CAPTURE                          VAL R8
      107 NEWTABLE                         R13 0 5
      109 MOVE                             R14 R9
      110 GETTABLEKS                       R15 R0 K13 ["getSize"]
      112 GETTABLEKS                       R16 R0 K15 ["resizable"]
      114 MOVE                             R17 R7
      115 MOVE                             R18 R8
      116 SETLIST                          R13 R14 5 [1]
      118 CALL                             R11 2 0
      119 GETUPVAL                         R12 7
      120 JUMPIFNOT                        R12 ; [+14]
      121 GETUPVAL                         R11 2
      122 GETTABLEKS                       R11 R11 K9 ["useMemo"]
      124 NEWCLOSURE                       R12 P5
      125 CAPTURE                          VAL R9
      126 CAPTURE                          VAL R6
      127 NEWTABLE                         R13 0 2
      129 MOVE                             R14 R6
      130 MOVE                             R15 R9
      131 SETLIST                          R13 R14 2 [1]
      133 CALL                             R11 2 1
      134 JUMP                             ; [+1]
      135 LOADNIL                          R11
      136 JUMPIF                           R9 ; [+2]
      137 LOADNIL                          R12
      138 RETURN                           R12 1
      139 GETUPVAL                         R12 7
      140 JUMPIFNOT                        R12 ; [+22]
      141 GETUPVAL                         R12 8
      142 GETTABLEKS                       R12 R12 K17 ["createPortal"]
      144 GETUPVAL                         R13 9
      145 GETUPVAL                         R14 10
      146 GETTABLEKS                       R14 R14 K18 ["Provider"]
      148 DUPTABLE                         R15 K20 [{"value"}]
      149 SETTABLEKS                       R11 R15 K19 ["value"]
      151 GETUPVAL                         R16 9
      152 GETUPVAL                         R17 11
      153 DUPTABLE                         R18 K22 [{"overlayGui"}]
      154 SETTABLEKS                       R9 R18 K21 ["overlayGui"]
      156 GETTABLEKS                       R19 R0 K23 ["children"]
      158 CALL                             R16 3 -1
      159 CALL                             R13 -1 1
      160 MOVE                             R14 R9
      161 CALL                             R12 2 -1
      162 RETURN                           R12 -1
      163 GETUPVAL                         R12 8
      164 GETTABLEKS                       R12 R12 K17 ["createPortal"]
      166 GETUPVAL                         R13 9
      167 GETUPVAL                         R14 11
      168 DUPTABLE                         R15 K22 [{"overlayGui"}]
      169 SETTABLEKS                       R9 R15 K21 ["overlayGui"]
      171 GETTABLEKS                       R16 R0 K23 ["children"]
      173 CALL                             R13 3 1
      174 MOVE                             R14 R9
      175 CALL                             R12 2 -1
      176 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StudioFoundation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["React"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["ReactRoblox"]
       28 CALL                             R5 1 1
       29 GETIMPORT                        R6 K6 [require]
       31 GETTABLEKS                       R7 R1 K11 ["Signals"]
       33 CALL                             R6 1 1
       34 GETIMPORT                        R7 K6 [require]
       36 GETTABLEKS                       R8 R0 K12 ["Contexts"]
       38 GETTABLEKS                       R8 R8 K13 ["DialogContext"]
       40 CALL                             R7 1 1
       41 GETIMPORT                        R8 K6 [require]
       43 GETTABLEKS                       R9 R0 K12 ["Contexts"]
       45 GETTABLEKS                       R9 R9 K14 ["DialogDmIdContext"]
       47 CALL                             R8 1 1
       48 GETIMPORT                        R9 K6 [require]
       50 GETTABLEKS                       R10 R0 K15 ["Components"]
       52 GETTABLEKS                       R10 R10 K16 ["FoundationProviderAdapter"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K6 [require]
       57 GETTABLEKS                       R11 R0 K17 ["Util"]
       59 GETTABLEKS                       R11 R11 K18 ["StudioUri"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K6 [require]
       64 GETTABLEKS                       R12 R0 K17 ["Util"]
       66 GETTABLEKS                       R12 R12 K19 ["uriToTestId"]
       68 CALL                             R11 1 1
       69 GETIMPORT                        R12 K6 [require]
       71 GETTABLEKS                       R13 R0 K20 ["SharedFlags"]
       73 GETTABLEKS                       R13 R13 K21 ["getFFlagStudioFoundationDialogContext"]
       75 CALL                             R12 1 1
       76 CALL                             R12 0 1
       77 GETTABLEKS                       R13 R3 K22 ["ContextServices"]
       79 GETTABLEKS                       R13 R13 K23 ["Plugin"]
       81 GETTABLEKS                       R14 R4 K24 ["createElement"]
       83 GETTABLEKS                       R15 R2 K25 ["Hooks"]
       85 GETTABLEKS                       R15 R15 K26 ["useTokens"]
       87 DUPCLOSURE                       R16 K27 [PROTO_10]
       88 CAPTURE                          VAL R13
       89 CAPTURE                          VAL R15
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R8
       92 CAPTURE                          VAL R11
       93 CAPTURE                          VAL R10
       94 CAPTURE                          VAL R6
       95 CAPTURE                          VAL R12
       96 CAPTURE                          VAL R5
       97 CAPTURE                          VAL R14
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R9
      100 GETTABLEKS                       R17 R4 K28 ["memo"]
      102 MOVE                             R18 R16
      103 CALL                             R17 1 -1
      104 RETURN                           R17 -1
