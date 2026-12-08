MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K7 ["Styling"]
       20 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       22 MOVE                             R3 R2
       23 LOADK                            R4 K9 [".Component-MappingsListRow"]
       24 DUPTABLE                         R5 K12 [{"Size", "Position"}]
       25 GETIMPORT                        R6 K15 [UDim2.new]
       27 LOADN                            R7 1
       28 LOADN                            R8 0
       29 LOADN                            R9 0
       30 LOADN                            R10 20
       31 CALL                             R6 4 1
       32 SETTABLEKS                       R6 R5 K10 ["Size"]
       34 GETIMPORT                        R6 K17 [UDim2.fromScale]
       36 LOADK                            R7 K18 [0.5]
       37 LOADN                            R8 0
       38 CALL                             R6 2 1
       39 SETTABLEKS                       R6 R5 K11 ["Position"]
       41 NEWTABLE                         R6 0 3
       43 MOVE                             R7 R2
       44 LOADK                            R8 K19 ["> TextButton"]
       45 DUPTABLE                         R9 K22 [{["BorderSizePixel"] = 0}]
       46 CALL                             R7 2 1
       47 MOVE                             R8 R2
       48 LOADK                            R9 K23 [">> .DestKey"]
       49 DUPTABLE                         R10 K27 [{["TextColor3"] = "$TextSecondary", ["TextXAlignment"], ["Size"]}]
       50 GETIMPORT                        R11 K30 [Enum.TextXAlignment.Right]
       52 SETTABLEKS                       R11 R10 K26 ["TextXAlignment"]
       54 GETIMPORT                        R11 K17 [UDim2.fromScale]
       56 LOADK                            R12 K31 [0.6]
       57 LOADN                            R13 1
       58 CALL                             R11 2 1
       59 SETTABLEKS                       R11 R10 K10 ["Size"]
       61 NEWTABLE                         R11 0 1
       63 MOVE                             R12 R2
       64 LOADK                            R13 K32 ["::UIPadding"]
       65 DUPTABLE                         R14 K34 [{"PaddingRight"}]
       66 GETIMPORT                        R15 K36 [UDim.new]
       68 LOADN                            R16 0
       69 LOADN                            R17 8
       70 CALL                             R15 2 1
       71 SETTABLEKS                       R15 R14 K33 ["PaddingRight"]
       73 CALL                             R12 2 -1
       74 SETLIST                          R11 R12 -1 [1]
       76 CALL                             R8 3 1
       77 MOVE                             R9 R2
       78 LOADK                            R10 K37 [">> .SrcKey"]
       79 DUPTABLE                         R11 K41 [{["TextColor3"] = "$TextPrimary", ["TextXAlignment"], ["BackgroundColor3"] = "$MappingLabel", ["Size"]}]
       80 GETIMPORT                        R12 K43 [Enum.TextXAlignment.Center]
       82 SETTABLEKS                       R12 R11 K26 ["TextXAlignment"]
       84 GETIMPORT                        R12 K17 [UDim2.fromScale]
       86 LOADK                            R13 K44 [0.4]
       87 LOADN                            R14 1
       88 CALL                             R12 2 1
       89 SETTABLEKS                       R12 R11 K10 ["Size"]
       91 NEWTABLE                         R12 0 1
       93 MOVE                             R13 R2
       94 LOADK                            R14 K45 [":hover"]
       95 DUPTABLE                         R15 K47 [{["BackgroundColor3"] = "$MappingLabelHover"}]
       96 CALL                             R13 2 -1
       97 SETLIST                          R12 R13 -1 [1]
       99 CALL                             R9 3 -1
      100 SETLIST                          R6 R7 -1 [1]
      102 CALL                             R3 3 -1
      103 RETURN                           R3 -1
