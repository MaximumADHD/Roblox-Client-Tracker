PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Tokens"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["Typography"]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 DUPTABLE                         R3 K25 [{"Assets", "Color", "Config", "DarkMode", "Ease", "FontSize", "FontWeight", "Gap", "Gutter", "IconSize", "InputSize", "Inverse", "LetterSpacing", "LightMode", "LineHeight", "Margin", "Padding", "Platform", "Radius", "Size", "Stroke", "Time", "ToggleSize", "Typography"}]
       11 DUPTABLE                         R4 K29 [{"App", "TopBar", "Wordmark"}]
       12 DUPTABLE                         R5 K32 [{["BackgroundImage"] = "themes/halloween2026_app_background"}]
       13 SETTABLEKS                       R5 R4 K26 ["App"]
       15 DUPTABLE                         R5 K35 [{["CenterImage"] = }]
       16 SETTABLEKS                       R5 R4 K27 ["TopBar"]
       18 DUPTABLE                         R5 K41 [{["Height"], ["Image"] = "themes/default_top_bar_wordmark", ["Tinted"] = True}]
       19 LOADN                            R7 20
       20 MUL                              R6 R7 R0
       21 SETTABLEKS                       R6 R5 K36 ["Height"]
       23 SETTABLEKS                       R5 R4 K28 ["Wordmark"]
       25 SETTABLEKS                       R4 R3 K2 ["Assets"]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K42 ["withExtended"]
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K43 ["Dark"]
       33 CALL                             R5 0 -1
       34 CALL                             R4 -1 1
       35 SETTABLEKS                       R4 R3 K3 ["Color"]
       37 DUPTABLE                         R4 K48 [{"ColorMode", "Text", "Theme", "UI"}]
       38 DUPTABLE                         R5 K54 [{["Name"] = "Dark", ["IsDark"] = "true", ["IsLight"] = "false"}]
       39 SETTABLEKS                       R5 R4 K44 ["ColorMode"]
       41 DUPTABLE                         R5 K63 [{["Font"] = "rbxasset://fonts/families/BuilderSans.json", ["Interval"], ["InverseScale"] = 0.7936507936507936, ["NominalScale"] = 1.26, ["Scale"]}]
       42 LOADK                            R7 K64 [5.04]
       43 MUL                              R6 R7 R0
       44 SETTABLEKS                       R6 R5 K57 ["Interval"]
       46 SETTABLEKS                       R0 R5 K62 ["Scale"]
       48 SETTABLEKS                       R5 R4 K45 ["Text"]
       50 DUPTABLE                         R5 K71 [{["Name"] = "Halloween2026", ["Text"], ["IsClassic"] = "false", ["IsDefault"] = "false", ["IsFoundation"] = "false", ["IsKids"] = "false", ["IsUIBlox"] = "false"}]
       51 DUPTABLE                         R6 K72 [{["Font"] = "rbxasset://fonts/families/BuilderSans.json", ["FontWeight"], ["NominalScale"] = 1.26}]
       52 DUPTABLE                         R7 K85 [{["FontWeight_300"] = "Light", ["FontWeight_400"] = "Regular", ["FontWeight_500"] = "Medium", ["FontWeight_600"] = "SemiBold", ["FontWeight_700"] = "Bold", ["FontWeight_800"] = "ExtraBold"}]
       53 SETTABLEKS                       R7 R6 K8 ["FontWeight"]
       55 SETTABLEKS                       R6 R5 K45 ["Text"]
       57 SETTABLEKS                       R5 R4 K46 ["Theme"]
       59 DUPTABLE                         R5 K89 [{["Interval"] = 4, ["Scale"], ["StrokeBase"] = 1}]
       60 SETTABLEKS                       R0 R5 K62 ["Scale"]
       62 SETTABLEKS                       R5 R4 K47 ["UI"]
       64 SETTABLEKS                       R4 R3 K4 ["Config"]
       66 GETUPVAL                         R4 1
       67 GETTABLEKS                       R4 R4 K43 ["Dark"]
       69 CALL                             R4 0 1
       70 SETTABLEKS                       R4 R3 K5 ["DarkMode"]
       72 GETTABLEKS                       R4 R1 K6 ["Ease"]
       74 SETTABLEKS                       R4 R3 K6 ["Ease"]
       76 GETTABLEKS                       R4 R2 K7 ["FontSize"]
       78 SETTABLEKS                       R4 R3 K7 ["FontSize"]
       80 GETTABLEKS                       R4 R2 K8 ["FontWeight"]
       82 SETTABLEKS                       R4 R3 K8 ["FontWeight"]
       84 GETTABLEKS                       R4 R1 K9 ["Gap"]
       86 SETTABLEKS                       R4 R3 K9 ["Gap"]
       88 GETTABLEKS                       R4 R1 K10 ["Gutter"]
       90 SETTABLEKS                       R4 R3 K10 ["Gutter"]
       92 GETTABLEKS                       R4 R1 K11 ["IconSize"]
       94 SETTABLEKS                       R4 R3 K11 ["IconSize"]
       96 GETTABLEKS                       R4 R1 K12 ["InputSize"]
       98 SETTABLEKS                       R4 R3 K12 ["InputSize"]
      100 GETUPVAL                         R4 1
      101 GETTABLEKS                       R4 R4 K74 ["Light"]
      103 CALL                             R4 0 1
      104 SETTABLEKS                       R4 R3 K13 ["Inverse"]
      106 GETTABLEKS                       R4 R1 K14 ["LetterSpacing"]
      108 SETTABLEKS                       R4 R3 K14 ["LetterSpacing"]
      110 GETUPVAL                         R4 1
      111 GETTABLEKS                       R4 R4 K74 ["Light"]
      113 CALL                             R4 0 1
      114 SETTABLEKS                       R4 R3 K15 ["LightMode"]
      116 GETTABLEKS                       R4 R2 K16 ["LineHeight"]
      118 SETTABLEKS                       R4 R3 K16 ["LineHeight"]
      120 GETTABLEKS                       R4 R1 K17 ["Margin"]
      122 SETTABLEKS                       R4 R3 K17 ["Margin"]
      124 GETTABLEKS                       R4 R1 K18 ["Padding"]
      126 SETTABLEKS                       R4 R3 K18 ["Padding"]
      128 GETTABLEKS                       R4 R1 K19 ["Platform"]
      130 SETTABLEKS                       R4 R3 K19 ["Platform"]
      132 GETTABLEKS                       R4 R1 K20 ["Radius"]
      134 SETTABLEKS                       R4 R3 K20 ["Radius"]
      136 GETTABLEKS                       R4 R1 K21 ["Size"]
      138 SETTABLEKS                       R4 R3 K21 ["Size"]
      140 GETTABLEKS                       R4 R1 K22 ["Stroke"]
      142 SETTABLEKS                       R4 R3 K22 ["Stroke"]
      144 GETTABLEKS                       R4 R1 K23 ["Time"]
      146 SETTABLEKS                       R4 R3 K23 ["Time"]
      148 GETTABLEKS                       R4 R1 K24 ["ToggleSize"]
      150 SETTABLEKS                       R4 R3 K24 ["ToggleSize"]
      152 GETTABLEKS                       R4 R2 K1 ["Typography"]
      154 SETTABLEKS                       R4 R3 K1 ["Typography"]
      156 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K4 ["Parent"]
        9 GETTABLEKS                       R1 R1 K5 ["Shared"]
       11 CALL                             R0 1 1
       12 GETIMPORT                        R1 K1 [require]
       14 GETIMPORT                        R2 K3 [script]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K6 ["Colors"]
       20 CALL                             R1 1 1
       21 DUPCLOSURE                       R2 K7 [PROTO_0]
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 RETURN                           R2 1
