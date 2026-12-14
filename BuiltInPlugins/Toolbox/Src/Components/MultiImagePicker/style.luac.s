MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Style"]
       16 GETTABLEKS                       R2 R2 K9 ["Colors"]
       18 GETTABLEKS                       R3 R1 K8 ["Style"]
       20 GETTABLEKS                       R3 R3 K10 ["StyleKey"]
       22 DUPTABLE                         R4 K27 [{["Colors"], ["DottedBorder"], ["FontStyle"], ["Hyperlink"], ["Thumbnail"], ["ModeratedImage"] = "rbxasset://textures/GameSettings/ModeratedAsset.jpg", ["VideoPlaceholder"] = "rbxasset://textures/GameSettings/placeholder.png", ["DeleteThumbnailDialog"], ["DragDestination"], ["HoverBarButton"], ["NewThumbnail"], ["PreviewThumbnailDialog"], ["RoundArrowButton"], ["ThumbnailHoverBar"], ["ThumbnailSet"]}]
       23 DUPTABLE                         R5 K32 [{"Black", "Blue", "Error", "White"}]
       24 GETTABLEKS                       R6 R2 K28 ["Black"]
       26 SETTABLEKS                       R6 R5 K28 ["Black"]
       28 GETTABLEKS                       R6 R2 K29 ["Blue"]
       30 SETTABLEKS                       R6 R5 K29 ["Blue"]
       32 GETIMPORT                        R6 K35 [Color3.new]
       34 LOADN                            R7 1
       35 LOADK                            R8 K36 [0.266]
       36 LOADK                            R9 K36 [0.266]
       37 CALL                             R6 3 1
       38 SETTABLEKS                       R6 R5 K30 ["Error"]
       40 GETTABLEKS                       R6 R2 K31 ["White"]
       42 SETTABLEKS                       R6 R5 K31 ["White"]
       44 SETTABLEKS                       R5 R4 K9 ["Colors"]
       46 DUPTABLE                         R5 K40 [{["Image"] = "rbxasset://textures/GameSettings/DottedBorder.png", ["SliceCenter"]}]
       47 GETIMPORT                        R6 K42 [Rect.new]
       49 LOADN                            R7 2
       50 LOADN                            R8 2
       51 LOADN                            R9 265
       52 LOADN                            R10 148
       53 CALL                             R6 4 1
       54 SETTABLEKS                       R6 R5 K39 ["SliceCenter"]
       56 SETTABLEKS                       R5 R4 K11 ["DottedBorder"]
       58 DUPTABLE                         R5 K45 [{"Normal", "Smaller"}]
       59 DUPTABLE                         R6 K50 [{["Font"], ["TextSize"] = 22, ["TextColor3"]}]
       60 GETIMPORT                        R7 K53 [Enum.Font.SourceSans]
       62 SETTABLEKS                       R7 R6 K46 ["Font"]
       64 GETTABLEKS                       R7 R3 K54 ["MainText"]
       66 SETTABLEKS                       R7 R6 K49 ["TextColor3"]
       68 SETTABLEKS                       R6 R5 K43 ["Normal"]
       70 DUPTABLE                         R6 K56 [{["Font"], ["TextSize"] = 20, ["TextColor3"]}]
       71 GETIMPORT                        R7 K53 [Enum.Font.SourceSans]
       73 SETTABLEKS                       R7 R6 K46 ["Font"]
       75 GETTABLEKS                       R7 R3 K54 ["MainText"]
       77 SETTABLEKS                       R7 R6 K49 ["TextColor3"]
       79 SETTABLEKS                       R6 R5 K44 ["Smaller"]
       81 SETTABLEKS                       R5 R4 K12 ["FontStyle"]
       83 GETTABLEKS                       R5 R3 K57 ["LinkText"]
       85 SETTABLEKS                       R5 R4 K13 ["Hyperlink"]
       87 DUPTABLE                         R5 K63 [{["Background"], ["Count"], ["DefaultMaxCount"] = 10, ["DefaultSize"]}]
       88 GETTABLEKS                       R6 R3 K64 ["SubBackground2"]
       90 SETTABLEKS                       R6 R5 K58 ["Background"]
       92 GETTABLEKS                       R6 R3 K65 ["DimmedText"]
       94 SETTABLEKS                       R6 R5 K59 ["Count"]
       96 GETIMPORT                        R6 K68 [UDim2.fromOffset]
       98 LOADN                            R7 267
       99 LOADN                            R8 150
      100 CALL                             R6 2 1
      101 SETTABLEKS                       R6 R5 K62 ["DefaultSize"]
      103 SETTABLEKS                       R5 R4 K14 ["Thumbnail"]
      105 DUPTABLE                         R5 K73 [{["MinContentHeight"] = 1000, ["MinContentWidth"] = 300}]
      106 SETTABLEKS                       R5 R4 K19 ["DeleteThumbnailDialog"]
      108 DUPTABLE                         R5 K75 [{"Background", "Border"}]
      109 GETTABLEKS                       R6 R3 K76 ["SubBackground"]
      111 SETTABLEKS                       R6 R5 K58 ["Background"]
      113 GETTABLEKS                       R6 R3 K77 ["CurrentMarkerSelected"]
      115 SETTABLEKS                       R6 R5 K74 ["Border"]
      117 SETTABLEKS                       R5 R4 K20 ["DragDestination"]
      119 DUPTABLE                         R5 K81 [{["RoundedBackgroundImage"] = "rbxasset://textures/StudioToolbox/RoundedBackground.png", ["RoundedFrameSlice"]}]
      120 GETIMPORT                        R6 K42 [Rect.new]
      122 LOADN                            R7 3
      123 LOADN                            R8 3
      124 LOADN                            R9 13
      125 LOADN                            R10 13
      126 CALL                             R6 4 1
      127 SETTABLEKS                       R6 R5 K80 ["RoundedFrameSlice"]
      129 SETTABLEKS                       R5 R4 K21 ["HoverBarButton"]
      131 DUPTABLE                         R5 K84 [{"Background", "Border", "PlusColor", "Plus"}]
      132 GETTABLEKS                       R6 R3 K76 ["SubBackground"]
      134 SETTABLEKS                       R6 R5 K58 ["Background"]
      136 GETTABLEKS                       R6 R3 K64 ["SubBackground2"]
      138 SETTABLEKS                       R6 R5 K74 ["Border"]
      140 GETTABLEKS                       R6 R3 K54 ["MainText"]
      142 SETTABLEKS                       R6 R5 K82 ["PlusColor"]
      144 DUPTABLE                         R6 K88 [{["Image"] = "rbxasset://textures/GameSettings/CenterPlus.png", ["RectOffset"], ["RectSize"]}]
      145 GETIMPORT                        R7 K90 [Vector2.new]
      147 LOADN                            R8 121
      148 LOADN                            R9 63
      149 CALL                             R7 2 1
      150 SETTABLEKS                       R7 R6 K86 ["RectOffset"]
      152 GETIMPORT                        R7 K90 [Vector2.new]
      154 LOADN                            R8 24
      155 LOADN                            R9 24
      156 CALL                             R7 2 1
      157 SETTABLEKS                       R7 R6 K87 ["RectSize"]
      159 SETTABLEKS                       R6 R5 K83 ["Plus"]
      161 SETTABLEKS                       R5 R4 K22 ["NewThumbnail"]
      163 DUPTABLE                         R5 K100 [{["AltTextInputHeight"] = 50, ["ButtonPadding"], ["Height"] = 380, ["ImagePadding"] = 10, ["MaxAltTextLength"] = 1000, ["Size"], ["TooltipIcon"]}]
      164 GETIMPORT                        R6 K102 [UDim.new]
      166 LOADN                            R7 0
      167 LOADN                            R8 20
      168 CALL                             R6 2 1
      169 SETTABLEKS                       R6 R5 K93 ["ButtonPadding"]
      171 GETIMPORT                        R6 K68 [UDim2.fromOffset]
      173 LOADN                            R7 534
      174 LOADN                            R8 300
      175 CALL                             R6 2 1
      176 SETTABLEKS                       R6 R5 K98 ["Size"]
      178 DUPTABLE                         R6 K109 [{["PaddingX"] = 5, ["Size"] = 14, ["Image"] = "rbxasset://textures/GameSettings/MoreDetails.png", ["Color"], ["HoverColor"]}]
      179 GETTABLEKS                       R7 R3 K110 ["SubText"]
      181 SETTABLEKS                       R7 R6 K107 ["Color"]
      183 GETTABLEKS                       R7 R3 K111 ["MainTextHover"]
      185 SETTABLEKS                       R7 R6 K108 ["HoverColor"]
      187 SETTABLEKS                       R6 R5 K99 ["TooltipIcon"]
      189 SETTABLEKS                       R5 R4 K23 ["PreviewThumbnailDialog"]
      191 DUPTABLE                         R5 K115 [{["ButtonImage"] = "rbxasset://textures/GameSettings/RoundArrowButton.png", ["ButtonSize"]}]
      192 GETIMPORT                        R6 K68 [UDim2.fromOffset]
      194 LOADN                            R7 48
      195 LOADN                            R8 48
      196 CALL                             R6 2 1
      197 SETTABLEKS                       R6 R5 K114 ["ButtonSize"]
      199 SETTABLEKS                       R5 R4 K24 ["RoundArrowButton"]
      201 DUPTABLE                         R5 K121 [{["Padding"], ["ZoomImage"] = "rbxasset://textures/GameSettings/zoom.png", ["DeleteImage"] = "rbxasset://textures/GameSettings/delete.png"}]
      202 GETIMPORT                        R6 K102 [UDim.new]
      204 LOADN                            R7 0
      205 LOADN                            R8 6
      206 CALL                             R6 2 1
      207 SETTABLEKS                       R6 R5 K116 ["Padding"]
      209 SETTABLEKS                       R5 R4 K25 ["ThumbnailHoverBar"]
      211 DUPTABLE                         R5 K122 [{"Padding"}]
      212 GETIMPORT                        R6 K68 [UDim2.fromOffset]
      214 LOADN                            R7 30
      215 LOADN                            R8 30
      216 CALL                             R6 2 1
      217 SETTABLEKS                       R6 R5 K116 ["Padding"]
      219 SETTABLEKS                       R5 R4 K26 ["ThumbnailSet"]
      221 RETURN                           R4 1
