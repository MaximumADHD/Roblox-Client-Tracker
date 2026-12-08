MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 GETTABLEKS                       R3 R3 K9 ["getFFlagExplorerFixBlurryTextHopefully"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Flags"]
       25 GETTABLEKS                       R4 R4 K10 ["getFFlagExplorerUseBuilderSans"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K11 ["Styling"]
       30 GETTABLEKS                       R4 R4 K12 ["createStyleRule"]
       32 MOVE                             R5 R4
       33 LOADK                            R6 K13 [".Explorer-RenameBox"]
       34 NEWTABLE                         R7 0 0
       36 NEWTABLE                         R8 0 3
       38 MOVE                             R9 R4
       39 LOADK                            R10 K14 [">> .Explorer-RenameBox-Background"]
       40 DUPTABLE                         R11 K17 [{"Position", "Size"}]
       41 GETIMPORT                        R12 K20 [UDim2.fromOffset]
       43 LOADN                            R13 -4
       44 LOADN                            R14 0
       45 CALL                             R12 2 1
       46 SETTABLEKS                       R12 R11 K15 ["Position"]
       48 GETIMPORT                        R12 K22 [UDim2.new]
       50 LOADN                            R13 1
       51 LOADN                            R14 4
       52 LOADN                            R15 1
       53 LOADN                            R16 0
       54 CALL                             R12 4 1
       55 SETTABLEKS                       R12 R11 K16 ["Size"]
       57 CALL                             R9 2 1
       58 MOVE                             R10 R4
       59 LOADK                            R11 K23 [">> .Explorer-RenameBox-BackgroundInner"]
       60 DUPTABLE                         R12 K25 [{"AnchorPoint", "Position", "Size"}]
       61 GETIMPORT                        R13 K27 [Vector2.new]
       63 LOADK                            R14 K28 [0.5]
       64 LOADK                            R15 K28 [0.5]
       65 CALL                             R13 2 1
       66 SETTABLEKS                       R13 R12 K24 ["AnchorPoint"]
       68 GETIMPORT                        R13 K30 [UDim2.fromScale]
       70 LOADK                            R14 K28 [0.5]
       71 LOADK                            R15 K28 [0.5]
       72 CALL                             R13 2 1
       73 SETTABLEKS                       R13 R12 K15 ["Position"]
       75 GETIMPORT                        R13 K22 [UDim2.new]
       77 LOADN                            R14 1
       78 LOADN                            R15 -2
       79 LOADN                            R16 1
       80 LOADN                            R17 -2
       81 CALL                             R13 4 1
       82 SETTABLEKS                       R13 R12 K16 ["Size"]
       84 NEWTABLE                         R13 0 2
       86 MOVE                             R14 R4
       87 LOADK                            R15 K31 ["::UICorner"]
       88 DUPTABLE                         R16 K33 [{"CornerRadius"}]
       89 GETIMPORT                        R17 K35 [UDim.new]
       91 LOADN                            R18 0
       92 LOADN                            R19 4
       93 CALL                             R17 2 1
       94 SETTABLEKS                       R17 R16 K32 ["CornerRadius"]
       96 CALL                             R14 2 1
       97 MOVE                             R15 R4
       98 LOADK                            R16 K36 ["::UIStroke"]
       99 DUPTABLE                         R17 K41 [{["Color"] = "$RDLSemanticColorActionPrimaryBrandFill", ["Thickness"] = 2}]
      100 CALL                             R15 2 -1
      101 SETLIST                          R13 R14 -1 [1]
      103 CALL                             R10 3 1
      104 MOVE                             R11 R4
      105 LOADK                            R12 K42 [">> TextBox"]
      106 DUPTABLE                         R13 K53 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClipsDescendants"] = True, ["Font"], ["Size"], ["TextColor3"], ["TextSize"], ["TextXAlignment"]}]
      107 MOVE                             R15 R3
      108 CALL                             R15 0 1
      109 JUMPIFNOT                        R15 ; [+2]
      110 LOADNIL                          R14
      111 JUMP                             ; [+2]
      112 GETIMPORT                        R14 K56 [Enum.Font.SourceSans]
      114 SETTABLEKS                       R14 R13 K49 ["Font"]
      116 GETIMPORT                        R14 K30 [UDim2.fromScale]
      118 LOADN                            R15 1
      119 LOADN                            R16 1
      120 CALL                             R14 2 1
      121 SETTABLEKS                       R14 R13 K16 ["Size"]
      123 MOVE                             R15 R2
      124 CALL                             R15 0 1
      125 JUMPIFNOT                        R15 ; [+2]
      126 LOADNIL                          R14
      127 JUMP                             ; [+1]
      128 LOADK                            R14 K57 ["$RDLSemanticColorContentMuted"]
      129 SETTABLEKS                       R14 R13 K50 ["TextColor3"]
      131 MOVE                             R15 R2
      132 CALL                             R15 0 1
      133 JUMPIFNOT                        R15 ; [+2]
      134 LOADNIL                          R14
      135 JUMP                             ; [+1]
      136 LOADK                            R14 K58 [17.598]
      137 SETTABLEKS                       R14 R13 K51 ["TextSize"]
      139 GETIMPORT                        R14 K60 [Enum.TextXAlignment.Left]
      141 SETTABLEKS                       R14 R13 K52 ["TextXAlignment"]
      143 CALL                             R11 2 -1
      144 SETLIST                          R8 R9 -1 [1]
      146 CALL                             R5 3 -1
      147 RETURN                           R5 -1
