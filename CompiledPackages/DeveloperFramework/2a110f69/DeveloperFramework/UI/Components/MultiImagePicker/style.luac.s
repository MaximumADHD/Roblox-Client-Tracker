MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K7 ["Style"]
       13 GETTABLEKS                       R2 R2 K8 ["Colors"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Style"]
       20 GETTABLEKS                       R3 R3 K9 ["StyleKey"]
       22 CALL                             R2 1 1
       23 DUPTABLE                         R3 K26 [{["Colors"], ["DottedBorder"], ["FontStyle"], ["Hyperlink"], ["Thumbnail"], ["ModeratedImage"] = "rbxasset://textures/GameSettings/ModeratedAsset.jpg", ["VideoPlaceholder"] = "rbxasset://textures/GameSettings/placeholder.png", ["DeleteThumbnailDialog"], ["DragDestination"], ["HoverBarButton"], ["NewThumbnail"], ["PreviewThumbnailDialog"], ["RoundArrowButton"], ["ThumbnailHoverBar"], ["ThumbnailSet"]}]
       24 DUPTABLE                         R4 K31 [{"Black", "Blue", "Error", "White"}]
       25 GETTABLEKS                       R5 R1 K27 ["Black"]
       27 SETTABLEKS                       R5 R4 K27 ["Black"]
       29 GETTABLEKS                       R5 R1 K28 ["Blue"]
       31 SETTABLEKS                       R5 R4 K28 ["Blue"]
       33 GETIMPORT                        R5 K34 [Color3.new]
       35 LOADN                            R6 1
       36 LOADK                            R7 K35 [0.266]
       37 LOADK                            R8 K35 [0.266]
       38 CALL                             R5 3 1
       39 SETTABLEKS                       R5 R4 K29 ["Error"]
       41 GETTABLEKS                       R5 R1 K30 ["White"]
       43 SETTABLEKS                       R5 R4 K30 ["White"]
       45 SETTABLEKS                       R4 R3 K8 ["Colors"]
       47 DUPTABLE                         R4 K39 [{["Image"] = "rbxasset://textures/GameSettings/DottedBorder.png", ["SliceCenter"]}]
       48 GETIMPORT                        R5 K41 [Rect.new]
       50 LOADN                            R6 2
       51 LOADN                            R7 2
       52 LOADN                            R8 265
       53 LOADN                            R9 148
       54 CALL                             R5 4 1
       55 SETTABLEKS                       R5 R4 K38 ["SliceCenter"]
       57 SETTABLEKS                       R4 R3 K10 ["DottedBorder"]
       59 DUPTABLE                         R4 K44 [{"Normal", "Smaller"}]
       60 DUPTABLE                         R5 K49 [{["Font"], ["TextSize"] = 22, ["TextColor3"]}]
       61 GETIMPORT                        R6 K52 [Enum.Font.SourceSans]
       63 SETTABLEKS                       R6 R5 K45 ["Font"]
       65 GETTABLEKS                       R6 R2 K53 ["MainText"]
       67 SETTABLEKS                       R6 R5 K48 ["TextColor3"]
       69 SETTABLEKS                       R5 R4 K42 ["Normal"]
       71 DUPTABLE                         R5 K55 [{["Font"], ["TextSize"] = 20, ["TextColor3"]}]
       72 GETIMPORT                        R6 K52 [Enum.Font.SourceSans]
       74 SETTABLEKS                       R6 R5 K45 ["Font"]
       76 GETTABLEKS                       R6 R2 K53 ["MainText"]
       78 SETTABLEKS                       R6 R5 K48 ["TextColor3"]
       80 SETTABLEKS                       R5 R4 K43 ["Smaller"]
       82 SETTABLEKS                       R4 R3 K11 ["FontStyle"]
       84 GETTABLEKS                       R4 R2 K56 ["LinkText"]
       86 SETTABLEKS                       R4 R3 K12 ["Hyperlink"]
       88 DUPTABLE                         R4 K62 [{["Background"], ["Count"], ["DefaultMaxCount"] = 10, ["DefaultSize"]}]
       89 GETTABLEKS                       R5 R2 K63 ["SubBackground2"]
       91 SETTABLEKS                       R5 R4 K57 ["Background"]
       93 GETTABLEKS                       R5 R2 K64 ["DimmedText"]
       95 SETTABLEKS                       R5 R4 K58 ["Count"]
       97 GETIMPORT                        R5 K67 [UDim2.fromOffset]
       99 LOADN                            R6 267
      100 LOADN                            R7 150
      101 CALL                             R5 2 1
      102 SETTABLEKS                       R5 R4 K61 ["DefaultSize"]
      104 SETTABLEKS                       R4 R3 K13 ["Thumbnail"]
      106 DUPTABLE                         R4 K72 [{["MinContentHeight"] = 1000, ["MinContentWidth"] = 300}]
      107 SETTABLEKS                       R4 R3 K18 ["DeleteThumbnailDialog"]
      109 DUPTABLE                         R4 K74 [{"Background", "Border"}]
      110 GETTABLEKS                       R5 R2 K75 ["SubBackground"]
      112 SETTABLEKS                       R5 R4 K57 ["Background"]
      114 GETTABLEKS                       R5 R2 K76 ["CurrentMarkerSelected"]
      116 SETTABLEKS                       R5 R4 K73 ["Border"]
      118 SETTABLEKS                       R4 R3 K19 ["DragDestination"]
      120 DUPTABLE                         R4 K80 [{["RoundedBackgroundImage"] = "rbxasset://textures/StudioToolbox/RoundedBackground.png", ["RoundedFrameSlice"]}]
      121 GETIMPORT                        R5 K41 [Rect.new]
      123 LOADN                            R6 3
      124 LOADN                            R7 3
      125 LOADN                            R8 13
      126 LOADN                            R9 13
      127 CALL                             R5 4 1
      128 SETTABLEKS                       R5 R4 K79 ["RoundedFrameSlice"]
      130 SETTABLEKS                       R4 R3 K20 ["HoverBarButton"]
      132 DUPTABLE                         R4 K83 [{"Background", "Border", "PlusColor", "Plus"}]
      133 GETTABLEKS                       R5 R2 K75 ["SubBackground"]
      135 SETTABLEKS                       R5 R4 K57 ["Background"]
      137 GETTABLEKS                       R5 R2 K63 ["SubBackground2"]
      139 SETTABLEKS                       R5 R4 K73 ["Border"]
      141 GETTABLEKS                       R5 R2 K53 ["MainText"]
      143 SETTABLEKS                       R5 R4 K81 ["PlusColor"]
      145 DUPTABLE                         R5 K87 [{["Image"] = "rbxasset://textures/GameSettings/CenterPlus.png", ["RectOffset"], ["RectSize"]}]
      146 GETIMPORT                        R6 K89 [Vector2.new]
      148 LOADN                            R7 121
      149 LOADN                            R8 63
      150 CALL                             R6 2 1
      151 SETTABLEKS                       R6 R5 K85 ["RectOffset"]
      153 GETIMPORT                        R6 K89 [Vector2.new]
      155 LOADN                            R7 24
      156 LOADN                            R8 24
      157 CALL                             R6 2 1
      158 SETTABLEKS                       R6 R5 K86 ["RectSize"]
      160 SETTABLEKS                       R5 R4 K82 ["Plus"]
      162 SETTABLEKS                       R4 R3 K21 ["NewThumbnail"]
      164 DUPTABLE                         R4 K99 [{["AltTextInputHeight"] = 50, ["ButtonPadding"], ["Height"] = 380, ["ImagePadding"] = 10, ["MaxAltTextLength"] = 1000, ["Size"], ["TooltipIcon"]}]
      165 GETIMPORT                        R5 K101 [UDim.new]
      167 LOADN                            R6 0
      168 LOADN                            R7 20
      169 CALL                             R5 2 1
      170 SETTABLEKS                       R5 R4 K92 ["ButtonPadding"]
      172 GETIMPORT                        R5 K67 [UDim2.fromOffset]
      174 LOADN                            R6 534
      175 LOADN                            R7 300
      176 CALL                             R5 2 1
      177 SETTABLEKS                       R5 R4 K97 ["Size"]
      179 DUPTABLE                         R5 K108 [{["PaddingX"] = 5, ["Size"] = 14, ["Image"] = "rbxasset://textures/GameSettings/MoreDetails.png", ["Color"], ["HoverColor"]}]
      180 GETTABLEKS                       R6 R2 K109 ["SubText"]
      182 SETTABLEKS                       R6 R5 K106 ["Color"]
      184 GETTABLEKS                       R6 R2 K110 ["MainTextHover"]
      186 SETTABLEKS                       R6 R5 K107 ["HoverColor"]
      188 SETTABLEKS                       R5 R4 K98 ["TooltipIcon"]
      190 SETTABLEKS                       R4 R3 K22 ["PreviewThumbnailDialog"]
      192 DUPTABLE                         R4 K114 [{["ButtonImage"] = "rbxasset://textures/GameSettings/RoundArrowButton.png", ["ButtonSize"]}]
      193 GETIMPORT                        R5 K67 [UDim2.fromOffset]
      195 LOADN                            R6 48
      196 LOADN                            R7 48
      197 CALL                             R5 2 1
      198 SETTABLEKS                       R5 R4 K113 ["ButtonSize"]
      200 SETTABLEKS                       R4 R3 K23 ["RoundArrowButton"]
      202 DUPTABLE                         R4 K120 [{["Padding"], ["ZoomImage"] = "rbxasset://textures/GameSettings/zoom.png", ["DeleteImage"] = "rbxasset://textures/GameSettings/delete.png"}]
      203 GETIMPORT                        R5 K101 [UDim.new]
      205 LOADN                            R6 0
      206 LOADN                            R7 6
      207 CALL                             R5 2 1
      208 SETTABLEKS                       R5 R4 K115 ["Padding"]
      210 SETTABLEKS                       R4 R3 K24 ["ThumbnailHoverBar"]
      212 DUPTABLE                         R4 K121 [{"Padding"}]
      213 GETIMPORT                        R5 K67 [UDim2.fromOffset]
      215 LOADN                            R6 30
      216 LOADN                            R7 30
      217 CALL                             R5 2 1
      218 SETTABLEKS                       R5 R4 K115 ["Padding"]
      220 SETTABLEKS                       R4 R3 K25 ["ThumbnailSet"]
      222 RETURN                           R3 1
