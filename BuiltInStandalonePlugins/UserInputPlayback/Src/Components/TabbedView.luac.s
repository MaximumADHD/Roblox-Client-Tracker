PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"selectedTab"}]
        2 SETTABLEKS                       R0 R3 K0 ["selectedTab"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R1 K1 ["Tabs"]
        4 FASTCALL1                        ASSERT R3 ; [+2]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 1 0
        8 GETTABLEKS                       R5 R1 K1 ["Tabs"]
       10 LENGTH                           R4 R5
       11 LOADN                            R5 1
       12 JUMPIFLE                         R5 R4 ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 FASTCALL1                        ASSERT R3 ; [+2]
       17 GETIMPORT                        R2 K3 [assert]
       19 CALL                             R2 1 0
       20 DUPTABLE                         R2 K5 [{"selectedTab"}]
       21 GETTABLEKS                       R3 R1 K6 ["InitialTab"]
       23 JUMPIF                           R3 ; [+3]
       24 GETTABLEKS                       R4 R1 K1 ["Tabs"]
       26 GETTABLEN                        R3 R4 1
       27 SETTABLEKS                       R3 R2 K4 ["selectedTab"]
       29 SETTABLEKS                       R2 R0 K7 ["state"]
       31 NEWCLOSURE                       R2 P0
       32 CAPTURE                          VAL R0
       33 SETTABLEKS                       R2 R0 K8 ["onTabSelected"]
       35 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["createElement"]
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K4 ["Pane"]
       12 DUPTABLE                         R6 K9 [{"Size", "Layout", "HorizontalAlignment", "VerticalAlignment"}]
       13 GETIMPORT                        R7 K12 [UDim2.fromScale]
       15 LOADN                            R8 1
       16 LOADN                            R9 1
       17 CALL                             R7 2 1
       18 SETTABLEKS                       R7 R6 K5 ["Size"]
       20 GETIMPORT                        R7 K16 [Enum.FillDirection.Vertical]
       22 SETTABLEKS                       R7 R6 K6 ["Layout"]
       24 GETIMPORT                        R7 K18 [Enum.HorizontalAlignment.Left]
       26 SETTABLEKS                       R7 R6 K7 ["HorizontalAlignment"]
       28 GETIMPORT                        R7 K20 [Enum.VerticalAlignment.Top]
       30 SETTABLEKS                       R7 R6 K8 ["VerticalAlignment"]
       32 DUPTABLE                         R7 K23 [{"TabBar", "TabContent"}]
       33 GETUPVAL                         R8 0
       34 GETTABLEKS                       R8 R8 K3 ["createElement"]
       36 GETUPVAL                         R9 1
       37 GETTABLEKS                       R9 R9 K4 ["Pane"]
       39 DUPTABLE                         R10 K28 [{["Style"] = "Box", ["BackgroundColor"], ["Size"], ["AutomaticSize"]}]
       40 GETTABLEKS                       R11 R3 K29 ["TabBarBackgroundColor"]
       42 SETTABLEKS                       R11 R10 K26 ["BackgroundColor"]
       44 GETIMPORT                        R11 K12 [UDim2.fromScale]
       46 LOADN                            R12 1
       47 LOADN                            R13 0
       48 CALL                             R11 2 1
       49 SETTABLEKS                       R11 R10 K5 ["Size"]
       51 GETIMPORT                        R11 K31 [Enum.AutomaticSize.Y]
       53 SETTABLEKS                       R11 R10 K27 ["AutomaticSize"]
       55 DUPTABLE                         R11 K33 [{"Tabs"}]
       56 GETUPVAL                         R12 0
       57 GETTABLEKS                       R12 R12 K3 ["createElement"]
       59 GETUPVAL                         R13 2
       60 DUPTABLE                         R14 K36 [{"Tabs", "SelectedTab", "OnTabSelected"}]
       61 GETTABLEKS                       R15 R1 K32 ["Tabs"]
       63 SETTABLEKS                       R15 R14 K32 ["Tabs"]
       65 GETTABLEKS                       R15 R2 K37 ["selectedTab"]
       67 GETTABLEKS                       R15 R15 K38 ["Key"]
       69 SETTABLEKS                       R15 R14 K34 ["SelectedTab"]
       71 GETTABLEKS                       R15 R0 K39 ["onTabSelected"]
       73 SETTABLEKS                       R15 R14 K35 ["OnTabSelected"]
       75 CALL                             R12 2 1
       76 SETTABLEKS                       R12 R11 K32 ["Tabs"]
       78 CALL                             R8 3 1
       79 SETTABLEKS                       R8 R7 K21 ["TabBar"]
       81 GETUPVAL                         R8 0
       82 GETTABLEKS                       R8 R8 K3 ["createElement"]
       84 GETUPVAL                         R9 1
       85 GETTABLEKS                       R9 R9 K4 ["Pane"]
       87 DUPTABLE                         R10 K41 [{"Size", "BackgroundColor3"}]
       88 GETIMPORT                        R11 K12 [UDim2.fromScale]
       90 LOADN                            R12 1
       91 LOADN                            R13 1
       92 CALL                             R11 2 1
       93 SETTABLEKS                       R11 R10 K5 ["Size"]
       95 GETTABLEKS                       R11 R3 K42 ["ForegroundTabColor"]
       97 SETTABLEKS                       R11 R10 K40 ["BackgroundColor3"]
       99 DUPTABLE                         R11 K44 [{"TabView"}]
      100 GETUPVAL                         R12 0
      101 GETTABLEKS                       R12 R12 K3 ["createElement"]
      103 GETTABLEKS                       R13 R2 K37 ["selectedTab"]
      105 GETTABLEKS                       R13 R13 K45 ["ContentComponent"]
      107 CALL                             R12 1 1
      108 SETTABLEKS                       R12 R11 K43 ["TabView"]
      110 CALL                             R8 3 1
      111 SETTABLEKS                       R8 R7 K22 ["TabContent"]
      113 CALL                             R4 3 -1
      114 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R4 R2 K9 ["UI"]
       27 GETTABLEKS                       R5 R4 K10 ["Tabs"]
       29 GETTABLEKS                       R6 R1 K11 ["PureComponent"]
       31 LOADK                            R8 K12 ["TabbedView"]
       32 NAMECALL                         R6 R6 K13 ["extend"]
       34 CALL                             R6 2 1
       35 DUPCLOSURE                       R7 K14 [PROTO_1]
       36 SETTABLEKS                       R7 R6 K15 ["init"]
       38 DUPCLOSURE                       R7 K16 [PROTO_2]
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R4
       41 CAPTURE                          VAL R5
       42 SETTABLEKS                       R7 R6 K17 ["render"]
       44 GETTABLEKS                       R7 R3 K18 ["withContext"]
       46 DUPTABLE                         R8 K20 [{"Stylizer"}]
       47 GETTABLEKS                       R9 R3 K19 ["Stylizer"]
       49 SETTABLEKS                       R9 R8 K19 ["Stylizer"]
       51 CALL                             R7 1 1
       52 MOVE                             R8 R6
       53 CALL                             R7 1 1
       54 MOVE                             R6 R7
       55 RETURN                           R6 1
