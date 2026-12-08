MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ModerationDialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleRule"]
       18 MOVE                             R3 R2
       19 LOADK                            R4 K10 [".Component-Checkbox"]
       20 NEWTABLE                         R5 0 0
       22 NEWTABLE                         R6 0 5
       24 MOVE                             R7 R2
       25 LOADK                            R8 K11 ["::UIListLayout"]
       26 DUPTABLE                         R9 K15 [{"FillDirection", "Padding", "SortOrder"}]
       27 GETIMPORT                        R10 K18 [Enum.FillDirection.Horizontal]
       29 SETTABLEKS                       R10 R9 K12 ["FillDirection"]
       31 GETIMPORT                        R10 K21 [UDim.new]
       33 LOADN                            R11 0
       34 LOADN                            R12 12
       35 CALL                             R10 2 1
       36 SETTABLEKS                       R10 R9 K13 ["Padding"]
       38 GETIMPORT                        R10 K23 [Enum.SortOrder.LayoutOrder]
       40 SETTABLEKS                       R10 R9 K14 ["SortOrder"]
       42 CALL                             R7 2 1
       43 MOVE                             R8 R2
       44 LOADK                            R9 K24 [">> ImageButton"]
       45 DUPTABLE                         R10 K28 [{["Size"], ["BackgroundTransparency"] = 1}]
       46 GETIMPORT                        R11 K31 [UDim2.fromOffset]
       48 LOADN                            R12 18
       49 LOADN                            R13 18
       50 CALL                             R11 2 1
       51 SETTABLEKS                       R11 R10 K25 ["Size"]
       53 CALL                             R8 2 1
       54 MOVE                             R9 R2
       55 LOADK                            R10 K32 [">> .Unchecked"]
       56 DUPTABLE                         R11 K37 [{["Image"] = "$CheckboxUncheckedImage", ["HoverImage"] = "$CheckboxHoveredImage"}]
       57 CALL                             R9 2 1
       58 MOVE                             R10 R2
       59 LOADK                            R11 K38 [">> .Checked"]
       60 DUPTABLE                         R12 K40 [{["Image"] = "$CheckboxCheckedImage"}]
       61 CALL                             R10 2 1
       62 MOVE                             R11 R2
       63 LOADK                            R12 K41 [">> TextButton"]
       64 DUPTABLE                         R13 K51 [{["Font"], ["TextColor3"] = "$TextPrimary", ["TextSize"] = 16, ["TextWrapped"] = True, ["RichText"] = True, ["TextXAlignment"], ["BackgroundTransparency"] = 1}]
       65 GETIMPORT                        R14 K53 [Enum.Font.SourceSans]
       67 SETTABLEKS                       R14 R13 K42 ["Font"]
       69 GETIMPORT                        R14 K55 [Enum.TextXAlignment.Left]
       71 SETTABLEKS                       R14 R13 K50 ["TextXAlignment"]
       73 CALL                             R11 2 -1
       74 SETLIST                          R6 R7 -1 [1]
       76 CALL                             R3 3 -1
       77 RETURN                           R3 -1
