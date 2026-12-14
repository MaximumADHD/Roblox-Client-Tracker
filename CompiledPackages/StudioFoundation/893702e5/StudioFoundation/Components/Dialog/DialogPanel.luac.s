PROTO_0:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+17]
        8 LOADB                            R1 1
        9 GETTABLEKS                       R2 R0 K3 ["props"]
       11 JUMPIFNOTEQKNIL                  R2 ; [+12]
       13 LOADB                            R1 1
       14 GETTABLEKS                       R2 R0 K4 ["component"]
       16 JUMPIFNOTEQKNIL                  R2 ; [+7]
       18 GETTABLEKS                       R2 R0 K5 ["$$typeof"]
       20 JUMPIFNOTEQKNIL                  R2 ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 RETURN                           R1 1

PROTO_1:
        0 JUMPIFEQKNIL                     R1 ; [+6]
        2 LOADK                            R4 K0 ["LayerCollector"]
        3 NAMECALL                         R2 R0 K1 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIF                           R2 ; [+1]
        7 RETURN                           R1 1
        8 LOADB                            R3 0
        9 FASTCALL1                        TYPEOF R1 ; [+3]
       10 MOVE                             R5 R1
       11 GETIMPORT                        R4 K3 [typeof]
       13 CALL                             R4 1 1
       14 JUMPIFNOTEQKS                    R4 K4 ["table"] ; [+17]
       16 LOADB                            R3 1
       17 GETTABLEKS                       R4 R1 K5 ["props"]
       19 JUMPIFNOTEQKNIL                  R4 ; [+12]
       21 LOADB                            R3 1
       22 GETTABLEKS                       R4 R1 K6 ["component"]
       24 JUMPIFNOTEQKNIL                  R4 ; [+7]
       26 GETTABLEKS                       R4 R1 K7 ["$$typeof"]
       28 JUMPIFNOTEQKNIL                  R4 ; [+2]
       30 LOADB                            R3 0 +1
       31 LOADB                            R3 1
       32 JUMPIFNOT                        R3 ; [+4]
       33 DUPTABLE                         R2 K9 [{"Child"}]
       34 SETTABLEKS                       R1 R2 K8 ["Child"]
       36 JUMP                             ; [+1]
       37 MOVE                             R2 R1
       38 FASTCALL1                        TYPEOF R2 ; [+3]
       39 MOVE                             R4 R2
       40 GETIMPORT                        R3 K3 [typeof]
       42 CALL                             R3 1 1
       43 JUMPIFEQKS                       R3 K4 ["table"] ; [+5]
       45 DUPTABLE                         R3 K9 [{"Child"}]
       46 SETTABLEKS                       R1 R3 K8 ["Child"]
       48 MOVE                             R2 R3
       49 GETUPVAL                         R3 0
       50 GETTABLEKS                       R3 R3 K10 ["provide"]
       52 NEWTABLE                         R4 0 1
       54 GETUPVAL                         R5 1
       55 GETTABLEKS                       R5 R5 K11 ["new"]
       57 MOVE                             R6 R0
       58 CALL                             R5 1 -1
       59 SETLIST                          R4 R5 -1 [1]
       61 MOVE                             R5 R2
       62 CALL                             R3 2 -1
       63 RETURN                           R3 -1

PROTO_2:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 GETTABLEKS                       R0 R0 K3 ["Theme"]
        7 GETTABLEKS                       R0 R0 K4 ["Name"]
        9 RETURN                           R0 1

PROTO_3:
        0 DUPCLOSURE                       R1 K0 [PROTO_2]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+4]
        6 JUMPIFNOTEQKS                    R1 K3 ["Light"] ; [+3]
        8 LOADK                            R2 K3 ["Light"]
        9 RETURN                           R2 1
       10 LOADK                            R2 K4 ["Dark"]
       11 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Color"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+15]
        5 GETUPVAL                         R0 1
        6 DUPCLOSURE                       R3 K1 [PROTO_2]
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R2 K3 [pcall]
       10 CALL                             R2 1 2
       11 JUMPIFNOT                        R2 ; [+4]
       12 JUMPIFNOTEQKS                    R3 K4 ["Light"] ; [+3]
       14 LOADK                            R1 K4 ["Light"]
       15 JUMP                             ; [+1]
       16 LOADK                            R1 K5 ["Dark"]
       17 CALL                             R0 1 1
       18 RETURN                           R0 1
       19 LOADNIL                          R0
       20 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U2
        8 NEWTABLE                         R3 0 1
       10 MOVE                             R4 R0
       11 SETLIST                          R3 R4 1 [1]
       13 CALL                             R1 2 1
       14 OR                               R2 R1 R0
       15 GETTABLEKS                       R2 R2 K1 ["Color"]
       17 GETTABLEKS                       R2 R2 K2 ["Surface"]
       19 GETTABLEKS                       R2 R2 K3 ["Surface_200"]
       21 GETTABLEKS                       R2 R2 K4 ["Color3"]
       23 RETURN                           R2 1

PROTO_6:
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

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Panels"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 RETURN                           R0 1

PROTO_8:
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

PROTO_9:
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

PROTO_10:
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

PROTO_11:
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

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SetSizeAsync"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_13:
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

PROTO_14:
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

PROTO_15:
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

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 NAMECALL                         R1 R1 K1 ["get"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 CALL                             R2 0 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["useContext"]
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K3 ["Context"]
       15 CALL                             R3 1 1
       16 GETTABLEKS                       R5 R0 K4 ["dmId"]
       18 OR                               R4 R5 R3
       19 GETUPVAL                         R5 2
       20 GETTABLEKS                       R5 R5 K5 ["useMemo"]
       22 NEWCLOSURE                       R6 P0
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          VAL R0
       25 CAPTURE                          VAL R4
       26 NEWTABLE                         R7 0 2
       28 GETTABLEKS                       R8 R0 K6 ["uri"]
       30 MOVE                             R9 R4
       31 SETLIST                          R7 R8 2 [1]
       33 CALL                             R5 2 1
       34 GETUPVAL                         R6 2
       35 GETTABLEKS                       R6 R6 K5 ["useMemo"]
       37 NEWCLOSURE                       R7 P1
       38 CAPTURE                          VAL R1
       39 NEWTABLE                         R8 0 1
       41 MOVE                             R9 R1
       42 SETLIST                          R8 R9 1 [1]
       44 CALL                             R6 2 1
       45 GETUPVAL                         R7 2
       46 GETTABLEKS                       R7 R7 K5 ["useMemo"]
       48 NEWCLOSURE                       R8 P2
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R5
       52 NEWTABLE                         R9 0 2
       54 MOVE                             R10 R1
       55 MOVE                             R11 R5
       56 SETLIST                          R9 R10 2 [1]
       58 CALL                             R7 2 1
       59 GETUPVAL                         R8 2
       60 GETTABLEKS                       R8 R8 K7 ["useState"]
       62 LOADNIL                          R9
       63 CALL                             R8 1 2
       64 GETUPVAL                         R10 2
       65 GETTABLEKS                       R10 R10 K8 ["useEffect"]
       67 NEWCLOSURE                       R11 P3
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R0
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R9
       73 NEWTABLE                         R12 0 8
       75 MOVE                             R13 R1
       76 MOVE                             R14 R5
       77 GETTABLEKS                       R15 R0 K9 ["getSize"]
       79 GETTABLEKS                       R16 R0 K10 ["minSize"]
       81 GETTABLEKS                       R17 R0 K11 ["resizable"]
       83 GETTABLEKS                       R18 R0 K12 ["windowTitle"]
       85 MOVE                             R19 R9
       86 MOVE                             R20 R2
       87 SETLIST                          R12 R13 8 [1]
       89 CALL                             R10 2 0
       90 GETUPVAL                         R10 2
       91 GETTABLEKS                       R10 R10 K8 ["useEffect"]
       93 NEWCLOSURE                       R11 P4
       94 CAPTURE                          VAL R8
       95 CAPTURE                          VAL R0
       96 CAPTURE                          UPVAL U6
       97 CAPTURE                          VAL R6
       98 CAPTURE                          VAL R7
       99 NEWTABLE                         R12 0 5
      101 MOVE                             R13 R8
      102 GETTABLEKS                       R14 R0 K9 ["getSize"]
      104 GETTABLEKS                       R15 R0 K11 ["resizable"]
      106 MOVE                             R16 R6
      107 MOVE                             R17 R7
      108 SETLIST                          R12 R13 5 [1]
      110 CALL                             R10 2 0
      111 GETUPVAL                         R11 7
      112 JUMPIFNOT                        R11 ; [+14]
      113 GETUPVAL                         R10 2
      114 GETTABLEKS                       R10 R10 K5 ["useMemo"]
      116 NEWCLOSURE                       R11 P5
      117 CAPTURE                          VAL R8
      118 CAPTURE                          VAL R5
      119 NEWTABLE                         R12 0 2
      121 MOVE                             R13 R5
      122 MOVE                             R14 R8
      123 SETLIST                          R12 R13 2 [1]
      125 CALL                             R10 2 1
      126 JUMP                             ; [+1]
      127 LOADNIL                          R10
      128 JUMPIF                           R8 ; [+2]
      129 LOADNIL                          R11
      130 RETURN                           R11 1
      131 GETUPVAL                         R11 7
      132 JUMPIFNOT                        R11 ; [+25]
      133 GETUPVAL                         R11 8
      134 GETTABLEKS                       R11 R11 K13 ["createPortal"]
      136 GETUPVAL                         R12 9
      137 GETUPVAL                         R13 10
      138 GETTABLEKS                       R13 R13 K14 ["Provider"]
      140 DUPTABLE                         R14 K16 [{"value"}]
      141 SETTABLEKS                       R10 R14 K15 ["value"]
      143 GETUPVAL                         R15 9
      144 GETUPVAL                         R16 11
      145 DUPTABLE                         R17 K18 [{"overlayGui"}]
      146 SETTABLEKS                       R8 R17 K17 ["overlayGui"]
      148 GETUPVAL                         R18 12
      149 MOVE                             R19 R8
      150 GETTABLEKS                       R20 R0 K19 ["children"]
      152 CALL                             R18 2 -1
      153 CALL                             R15 -1 -1
      154 CALL                             R12 -1 1
      155 MOVE                             R13 R8
      156 CALL                             R11 2 -1
      157 RETURN                           R11 -1
      158 GETUPVAL                         R11 8
      159 GETTABLEKS                       R11 R11 K13 ["createPortal"]
      161 GETUPVAL                         R12 9
      162 GETUPVAL                         R13 11
      163 DUPTABLE                         R14 K18 [{"overlayGui"}]
      164 SETTABLEKS                       R8 R14 K17 ["overlayGui"]
      166 GETUPVAL                         R15 12
      167 MOVE                             R16 R8
      168 GETTABLEKS                       R17 R0 K19 ["children"]
      170 CALL                             R15 2 -1
      171 CALL                             R12 -1 1
      172 MOVE                             R13 R8
      173 CALL                             R11 2 -1
      174 RETURN                           R11 -1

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
       79 GETTABLEKS                       R14 R13 K23 ["Plugin"]
       81 GETTABLEKS                       R15 R13 K24 ["Focus"]
       83 GETTABLEKS                       R16 R4 K25 ["createElement"]
       85 DUPCLOSURE                       R17 K26 [PROTO_0]
       86 DUPCLOSURE                       R18 K27 [PROTO_1]
       87 CAPTURE                          VAL R13
       88 CAPTURE                          VAL R15
       89 GETTABLEKS                       R19 R2 K28 ["Hooks"]
       91 GETTABLEKS                       R19 R19 K29 ["useTokens"]
       93 GETTABLEKS                       R20 R2 K30 ["Utility"]
       95 GETTABLEKS                       R20 R20 K31 ["getTokens"]
       97 DUPCLOSURE                       R21 K32 [PROTO_3]
       98 DUPCLOSURE                       R22 K33 [PROTO_5]
       99 CAPTURE                          VAL R19
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R20
      102 DUPCLOSURE                       R23 K34 [PROTO_16]
      103 CAPTURE                          VAL R14
      104 CAPTURE                          VAL R22
      105 CAPTURE                          VAL R4
      106 CAPTURE                          VAL R8
      107 CAPTURE                          VAL R11
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R12
      111 CAPTURE                          VAL R5
      112 CAPTURE                          VAL R16
      113 CAPTURE                          VAL R7
      114 CAPTURE                          VAL R9
      115 CAPTURE                          VAL R18
      116 GETTABLEKS                       R24 R4 K35 ["memo"]
      118 MOVE                             R25 R23
      119 CALL                             R24 1 -1
      120 RETURN                           R24 -1
