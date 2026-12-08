PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 GETTABLEKS                       R2 R0 K1 ["Theme"]
        4 GETTABLEKS                       R3 R2 K2 ["ThumbnailHoverBar"]
        6 GETTABLEKS                       R4 R3 K3 ["Padding"]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K4 ["createElement"]
       11 LOADK                            R6 K5 ["Frame"]
       12 DUPTABLE                         R7 K15 [{["Visible"], ["BackgroundTransparency"] = 0.3, ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["Size"], ["Position"], ["AnchorPoint"]}]
       13 SETTABLEKS                       R1 R7 K6 ["Visible"]
       15 GETTABLEKS                       R8 R2 K16 ["Colors"]
       17 GETTABLEKS                       R8 R8 K17 ["Black"]
       19 SETTABLEKS                       R8 R7 K11 ["BackgroundColor3"]
       21 GETIMPORT                        R8 K20 [UDim2.new]
       23 LOADN                            R9 1
       24 LOADN                            R10 0
       25 LOADN                            R11 0
       26 LOADN                            R12 40
       27 CALL                             R8 4 1
       28 SETTABLEKS                       R8 R7 K12 ["Size"]
       30 GETIMPORT                        R8 K22 [UDim2.fromScale]
       32 LOADN                            R9 0
       33 LOADN                            R10 1
       34 CALL                             R8 2 1
       35 SETTABLEKS                       R8 R7 K13 ["Position"]
       37 GETIMPORT                        R8 K24 [Vector2.new]
       39 LOADN                            R9 0
       40 LOADN                            R10 1
       41 CALL                             R8 2 1
       42 SETTABLEKS                       R8 R7 K14 ["AnchorPoint"]
       44 DUPTABLE                         R8 K27 [{"Padding", "Zoom", "Delete"}]
       45 GETUPVAL                         R9 0
       46 GETTABLEKS                       R9 R9 K4 ["createElement"]
       48 LOADK                            R10 K28 ["UIPadding"]
       49 DUPTABLE                         R11 K33 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       50 SETTABLEKS                       R4 R11 K29 ["PaddingTop"]
       52 SETTABLEKS                       R4 R11 K30 ["PaddingBottom"]
       54 SETTABLEKS                       R4 R11 K31 ["PaddingLeft"]
       56 SETTABLEKS                       R4 R11 K32 ["PaddingRight"]
       58 CALL                             R9 2 1
       59 SETTABLEKS                       R9 R8 K3 ["Padding"]
       61 GETUPVAL                         R9 0
       62 GETTABLEKS                       R9 R9 K4 ["createElement"]
       64 GETUPVAL                         R10 1
       65 DUPTABLE                         R11 K36 [{"Position", "AnchorPoint", "Image", "ButtonPressed", "Theme"}]
       66 GETIMPORT                        R12 K22 [UDim2.fromScale]
       68 LOADN                            R13 0
       69 LOADK                            R14 K37 [0.5]
       70 CALL                             R12 2 1
       71 SETTABLEKS                       R12 R11 K13 ["Position"]
       73 GETIMPORT                        R12 K24 [Vector2.new]
       75 LOADN                            R13 0
       76 LOADK                            R14 K37 [0.5]
       77 CALL                             R12 2 1
       78 SETTABLEKS                       R12 R11 K14 ["AnchorPoint"]
       80 GETTABLEKS                       R12 R3 K38 ["ZoomImage"]
       82 SETTABLEKS                       R12 R11 K34 ["Image"]
       84 GETTABLEKS                       R12 R0 K39 ["PromptPreviewThumbnail"]
       86 SETTABLEKS                       R12 R11 K35 ["ButtonPressed"]
       88 SETTABLEKS                       R2 R11 K1 ["Theme"]
       90 CALL                             R9 2 1
       91 SETTABLEKS                       R9 R8 K25 ["Zoom"]
       93 GETUPVAL                         R9 0
       94 GETTABLEKS                       R9 R9 K4 ["createElement"]
       96 GETUPVAL                         R10 1
       97 DUPTABLE                         R11 K36 [{"Position", "AnchorPoint", "Image", "ButtonPressed", "Theme"}]
       98 GETIMPORT                        R12 K22 [UDim2.fromScale]
      100 LOADN                            R13 1
      101 LOADK                            R14 K37 [0.5]
      102 CALL                             R12 2 1
      103 SETTABLEKS                       R12 R11 K13 ["Position"]
      105 GETIMPORT                        R12 K24 [Vector2.new]
      107 LOADN                            R13 1
      108 LOADK                            R14 K37 [0.5]
      109 CALL                             R12 2 1
      110 SETTABLEKS                       R12 R11 K14 ["AnchorPoint"]
      112 GETTABLEKS                       R12 R3 K40 ["DeleteImage"]
      114 SETTABLEKS                       R12 R11 K34 ["Image"]
      116 GETTABLEKS                       R12 R0 K41 ["PromptDeleteThumbnail"]
      118 SETTABLEKS                       R12 R11 K35 ["ButtonPressed"]
      120 SETTABLEKS                       R2 R11 K1 ["Theme"]
      122 CALL                             R9 2 1
      123 SETTABLEKS                       R9 R8 K26 ["Delete"]
      125 CALL                             R5 3 -1
      126 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETIMPORT                        R3 K1 [script]
       20 GETTABLEKS                       R3 R3 K4 ["Parent"]
       22 GETTABLEKS                       R3 R3 K8 ["HoverBarButton"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K6 [require]
       27 GETIMPORT                        R4 K1 [script]
       29 GETTABLEKS                       R4 R4 K4 ["Parent"]
       31 GETTABLEKS                       R4 R4 K9 ["types"]
       33 CALL                             R3 1 1
       34 DUPCLOSURE                       R4 K10 [PROTO_0]
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R2
       37 RETURN                           R4 1
