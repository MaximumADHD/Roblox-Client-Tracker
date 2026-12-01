PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R1 1
        1 RETURN                           R1 1

PROTO_4:
        0 JUMPIFNOTEQKS                    R1 K0 ["ToolboxManager"] ; [+3]
        2 GETUPVAL                         R2 0
        3 RETURN                           R2 1
        4 JUMPIFNOTEQKS                    R1 K1 ["WebBrowserManager"] ; [+7]
        6 NEWTABLE                         R2 1 0
        8 DUPCLOSURE                       R3 K2 [PROTO_3]
        9 SETTABLEKS                       R3 R2 K3 ["IsAvailableAsync"]
       11 RETURN                           R2 1
       12 LOADNIL                          R2
       13 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 CALL                             R0 0 1
        4 DUPTABLE                         R1 K4 [{"ReloadWebBrowserWidgetAsync", "ShowWebBrowserWidgetAsync", "HideWebBrowserWidgetAsync"}]
        5 DUPCLOSURE                       R2 K5 [PROTO_0]
        6 SETTABLEKS                       R2 R1 K1 ["ReloadWebBrowserWidgetAsync"]
        8 DUPCLOSURE                       R2 K6 [PROTO_1]
        9 SETTABLEKS                       R2 R1 K2 ["ShowWebBrowserWidgetAsync"]
       11 DUPCLOSURE                       R2 K7 [PROTO_2]
       12 SETTABLEKS                       R2 R1 K3 ["HideWebBrowserWidgetAsync"]
       14 NEWCLOSURE                       R2 P3
       15 CAPTURE                          VAL R1
       16 SETTABLEKS                       R2 R0 K8 ["GetPluginComponent"]
       18 RETURN                           R0 1

PROTO_6:
        0 PREPVARARGS                      2
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R4 R1 K0 ["categoryName"]
        4 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
        6 GETIMPORT                        R2 K3 [table.insert]
        8 CALL                             R2 2 0
        9 GETUPVAL                         R2 1
       10 MOVE                             R3 R0
       11 MOVE                             R4 R1
       12 GETVARARGS                       R5 -1
       13 CALL                             R2 -1 -1
       14 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 0
        2 LENGTH                           R2 R3
        3 GETTABLE                         R0 R1 R2
        4 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETIMPORT                        R1 K2 [Instance.new]
        4 LOADK                            R2 K3 ["ScreenGui"]
        5 CALL                             R1 1 1
        6 LOADK                            R2 K4 ["ToolboxTestContainer"]
        7 SETTABLEKS                       R2 R1 K5 ["Name"]
        9 GETIMPORT                        R2 K9 [Enum.ZIndexBehavior.Sibling]
       11 SETTABLEKS                       R2 R1 K7 ["ZIndexBehavior"]
       13 GETUPVAL                         R2 1
       14 SETTABLEKS                       R2 R1 K10 ["Parent"]
       16 GETUPVAL                         R3 2
       17 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       19 MOVE                             R4 R1
       20 GETIMPORT                        R2 K13 [table.insert]
       22 CALL                             R2 2 0
       23 GETUPVAL                         R2 3
       24 GETTABLEKS                       R2 R2 K1 ["new"]
       26 CALL                             R2 0 1
       27 NEWTABLE                         R3 0 0
       29 GETTABLEKS                       R4 R2 K14 ["getToolboxItems"]
       31 NEWCLOSURE                       R5 P0
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R4
       34 SETTABLEKS                       R5 R2 K14 ["getToolboxItems"]
       36 GETUPVAL                         R5 4
       37 GETUPVAL                         R6 5
       38 GETTABLEKS                       R6 R6 K15 ["createElement"]
       40 LOADK                            R7 K16 ["Frame"]
       41 DUPTABLE                         R8 K19 [{"Size", "Position"}]
       42 GETIMPORT                        R9 K21 [UDim2.new]
       44 LOADK                            R10 K22 [0.8]
       45 LOADN                            R11 0
       46 LOADK                            R12 K22 [0.8]
       47 LOADN                            R13 0
       48 CALL                             R9 4 1
       49 SETTABLEKS                       R9 R8 K17 ["Size"]
       51 GETIMPORT                        R9 K21 [UDim2.new]
       53 LOADN                            R10 0
       54 LOADN                            R11 0
       55 LOADN                            R12 0
       56 LOADN                            R13 0
       57 CALL                             R9 4 1
       58 SETTABLEKS                       R9 R8 K18 ["Position"]
       60 DUPTABLE                         R9 K24 [{"Components"}]
       61 GETUPVAL                         R10 5
       62 GETTABLEKS                       R10 R10 K15 ["createElement"]
       64 GETUPVAL                         R11 6
       65 DUPTABLE                         R12 K28 [{"networkInterface", "plugin", "pluginGui"}]
       66 SETTABLEKS                       R2 R12 K25 ["networkInterface"]
       68 SETTABLEKS                       R0 R12 K26 ["plugin"]
       70 SETTABLEKS                       R1 R12 K27 ["pluginGui"]
       72 DUPTABLE                         R13 K30 [{"Toolbox"}]
       73 GETUPVAL                         R14 5
       74 GETTABLEKS                       R14 R14 K15 ["createElement"]
       76 GETUPVAL                         R15 7
       77 DUPTABLE                         R16 K31 [{"plugin"}]
       78 SETTABLEKS                       R0 R16 K26 ["plugin"]
       80 CALL                             R14 2 1
       81 SETTABLEKS                       R14 R13 K29 ["Toolbox"]
       83 CALL                             R10 3 1
       84 SETTABLEKS                       R10 R9 K23 ["Components"]
       86 CALL                             R6 3 1
       87 DUPTABLE                         R7 K33 [{"container"}]
       88 SETTABLEKS                       R1 R7 K32 ["container"]
       90 CALL                             R5 2 1
       91 NEWCLOSURE                       R6 P1
       92 CAPTURE                          VAL R3
       93 SETTABLEKS                       R6 R5 K34 ["getRequestedCategory"]
       95 RETURN                           R5 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 NAMECALL                         R5 R4 K0 ["Destroy"]
        8 CALL                             R5 1 0
        9 FORGLOOP                         R0 2 ; [-4]
       11 GETIMPORT                        R0 K3 [table.clear]
       13 GETUPVAL                         R1 1
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CoreGui"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Toolbox"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R2 R1 K8 ["Packages"]
       15 GETIMPORT                        R3 K10 [require]
       17 GETTABLEKS                       R4 R2 K11 ["Framework"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K10 [require]
       22 GETTABLEKS                       R5 R2 K12 ["Roact"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K10 [require]
       27 GETTABLEKS                       R6 R1 K8 ["Packages"]
       29 GETTABLEKS                       R6 R6 K13 ["Dev"]
       31 GETTABLEKS                       R6 R6 K14 ["ReactTestingLibrary"]
       33 CALL                             R5 1 1
       34 GETTABLEKS                       R6 R5 K15 ["render"]
       36 GETTABLEKS                       R7 R5 K16 ["cleanup"]
       38 GETIMPORT                        R8 K10 [require]
       40 GETTABLEKS                       R9 R1 K17 ["Src"]
       42 GETTABLEKS                       R9 R9 K18 ["Util"]
       44 GETTABLEKS                       R9 R9 K19 ["MockWrapper"]
       46 CALL                             R8 1 1
       47 GETIMPORT                        R9 K10 [require]
       49 GETTABLEKS                       R10 R1 K17 ["Src"]
       51 GETTABLEKS                       R10 R10 K20 ["Networking"]
       53 GETTABLEKS                       R10 R10 K21 ["NetworkInterfaceMock"]
       55 CALL                             R9 1 1
       56 GETIMPORT                        R10 K10 [require]
       58 GETTABLEKS                       R11 R1 K22 ["TestUtils"]
       60 GETTABLEKS                       R11 R11 K23 ["ToolboxTestWrapper"]
       62 CALL                             R10 1 1
       63 GETTABLEKS                       R11 R3 K24 ["TestHelpers"]
       65 GETTABLEKS                       R11 R11 K25 ["Instances"]
       67 GETTABLEKS                       R11 R11 K26 ["MockPlugin"]
       69 NEWTABLE                         R12 2 0
       71 NEWTABLE                         R13 0 0
       73 DUPCLOSURE                       R14 K27 [PROTO_5]
       74 CAPTURE                          VAL R11
       75 DUPCLOSURE                       R15 K28 [PROTO_8]
       76 CAPTURE                          VAL R14
       77 CAPTURE                          VAL R0
       78 CAPTURE                          VAL R13
       79 CAPTURE                          VAL R9
       80 CAPTURE                          VAL R6
       81 CAPTURE                          VAL R4
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R10
       84 SETTABLEKS                       R15 R12 K15 ["render"]
       86 DUPCLOSURE                       R15 K29 [PROTO_9]
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R13
       89 SETTABLEKS                       R15 R12 K16 ["cleanup"]
       91 RETURN                           R12 1
