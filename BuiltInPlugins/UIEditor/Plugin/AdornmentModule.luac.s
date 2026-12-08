PROTO_0:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["ImageLabel"]
        3 CALL                             R0 1 1
        4 LOADN                            R1 0
        5 SETTABLEKS                       R1 R0 K4 ["BorderSizePixel"]
        7 LOADN                            R1 1
        8 SETTABLEKS                       R1 R0 K5 ["BackgroundTransparency"]
       10 LOADK                            R1 K6 ["rbxasset://textures/blockUpperLeft.png"]
       11 SETTABLEKS                       R1 R0 K7 ["Image"]
       13 GETIMPORT                        R1 K11 [Enum.ScaleType.Tile]
       15 SETTABLEKS                       R1 R0 K9 ["ScaleType"]
       17 GETIMPORT                        R1 K14 [UDim2.fromOffset]
       19 LOADN                            R2 16
       20 LOADN                            R3 16
       21 CALL                             R1 2 1
       22 SETTABLEKS                       R1 R0 K15 ["TileSize"]
       24 GETIMPORT                        R1 K17 [Vector2.new]
       26 LOADK                            R2 K18 [0.5]
       27 LOADK                            R3 K18 [0.5]
       28 CALL                             R1 2 1
       29 SETTABLEKS                       R1 R0 K19 ["AnchorPoint"]
       31 GETIMPORT                        R1 K21 [Color3.new]
       33 LOADK                            R2 K22 [0.8]
       34 LOADK                            R3 K22 [0.8]
       35 LOADK                            R4 K22 [0.8]
       36 CALL                             R1 3 1
       37 SETTABLEKS                       R1 R0 K23 ["ImageColor3"]
       39 GETUPVAL                         R1 0
       40 LOADK                            R3 K24 ["Adornments"]
       41 NAMECALL                         R1 R1 K25 ["findOrCreateScreenGui"]
       43 CALL                             R1 2 1
       44 SETTABLEKS                       R1 R0 K26 ["Parent"]
       46 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Frame"]
        3 CALL                             R0 1 1
        4 LOADN                            R1 0
        5 SETTABLEKS                       R1 R0 K4 ["BorderSizePixel"]
        7 GETIMPORT                        R1 K6 [Color3.new]
        9 LOADN                            R2 0
       10 LOADN                            R3 0
       11 LOADN                            R4 0
       12 CALL                             R1 3 1
       13 SETTABLEKS                       R1 R0 K7 ["BackgroundColor3"]
       15 GETIMPORT                        R1 K9 [Vector2.new]
       17 LOADK                            R2 K10 [0.5]
       18 LOADK                            R3 K10 [0.5]
       19 CALL                             R1 2 1
       20 SETTABLEKS                       R1 R0 K11 ["AnchorPoint"]
       22 GETUPVAL                         R1 0
       23 LOADK                            R3 K12 ["Adornments"]
       24 NAMECALL                         R1 R1 K13 ["findOrCreateScreenGui"]
       26 CALL                             R1 2 1
       27 SETTABLEKS                       R1 R0 K14 ["Parent"]
       29 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 LENGTH                           R1 R2
        2 LOADN                            R2 0
        3 JUMPIFLT                         R2 R1 ; [+2]
        5 LOADB                            R0 0 +1
        6 LOADB                            R0 1
        7 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Frame"]
        3 CALL                             R1 1 1
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R1 0
        6 SETTABLEKS                       R0 R1 K4 ["Name"]
        8 GETUPVAL                         R1 0
        9 GETIMPORT                        R2 K6 [Vector2.new]
       11 LOADN                            R3 0
       12 LOADN                            R4 0
       13 CALL                             R2 2 1
       14 SETTABLEKS                       R2 R1 K7 ["AnchorPoint"]
       16 GETUPVAL                         R1 0
       17 LOADN                            R2 1
       18 SETTABLEKS                       R2 R1 K8 ["BackgroundTransparency"]
       20 GETUPVAL                         R1 0
       21 GETIMPORT                        R2 K11 [Color3.fromRGB]
       23 LOADN                            R3 0
       24 LOADN                            R4 0
       25 LOADN                            R5 255
       26 CALL                             R2 3 1
       27 SETTABLEKS                       R2 R1 K12 ["BackgroundColor3"]
       29 GETUPVAL                         R1 0
       30 LOADN                            R2 0
       31 SETTABLEKS                       R2 R1 K13 ["BorderSizePixel"]
       33 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["FIRST"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["LAST"]
        6 LOADN                            R2 1
        7 FORNPREP                         R1
        8 GETIMPORT                        R4 K4 [Instance.new]
       10 LOADK                            R5 K5 ["Frame"]
       11 CALL                             R4 1 1
       12 MOVE                             R6 R0
       13 LOADK                            R7 K6 ["Handle_"]
       14 GETUPVAL                         R8 0
       15 MOVE                             R10 R3
       16 NAMECALL                         R8 R8 K7 ["toShortName"]
       18 CALL                             R8 2 1
       19 CONCAT                           R5 R6 R8
       20 SETTABLEKS                       R5 R4 K8 ["Name"]
       22 GETUPVAL                         R6 1
       23 GETTABLE                         R5 R6 R3
       24 SETTABLEKS                       R5 R4 K9 ["AnchorPoint"]
       26 GETIMPORT                        R5 K12 [UDim2.fromOffset]
       28 LOADN                            R6 8
       29 LOADN                            R7 8
       30 CALL                             R5 2 1
       31 SETTABLEKS                       R5 R4 K13 ["Size"]
       33 GETUPVAL                         R6 2
       34 GETTABLE                         R5 R6 R3
       35 SETTABLEKS                       R5 R4 K14 ["Position"]
       37 GETUPVAL                         R5 3
       38 SETTABLEKS                       R5 R4 K15 ["BackgroundColor3"]
       40 GETUPVAL                         R5 4
       41 SETTABLEKS                       R5 R4 K16 ["BorderColor3"]
       43 LOADN                            R5 3
       44 SETTABLEKS                       R5 R4 K17 ["ZIndex"]
       46 GETIMPORT                        R5 K4 [Instance.new]
       48 LOADK                            R6 K18 ["ImageLabel"]
       49 CALL                             R5 1 1
       50 LOADK                            R6 K19 ["rbxasset://textures/StudioUIEditor/resizeHandleDropShadow.png"]
       51 SETTABLEKS                       R6 R5 K20 ["Image"]
       53 LOADK                            R7 K21 ["ResizeHandleDropShadow_"]
       54 GETUPVAL                         R8 0
       55 MOVE                             R10 R3
       56 NAMECALL                         R8 R8 K7 ["toShortName"]
       58 CALL                             R8 2 1
       59 CONCAT                           R6 R7 R8
       60 SETTABLEKS                       R6 R5 K8 ["Name"]
       62 GETIMPORT                        R6 K12 [UDim2.fromOffset]
       64 LOADN                            R7 16
       65 LOADN                            R8 16
       66 CALL                             R6 2 1
       67 SETTABLEKS                       R6 R5 K13 ["Size"]
       69 GETIMPORT                        R6 K12 [UDim2.fromOffset]
       71 LOADN                            R7 -4
       72 LOADN                            R8 -3
       73 CALL                             R6 2 1
       74 SETTABLEKS                       R6 R5 K14 ["Position"]
       76 LOADN                            R6 1
       77 SETTABLEKS                       R6 R5 K22 ["BackgroundTransparency"]
       79 LOADN                            R6 0
       80 SETTABLEKS                       R6 R5 K23 ["BorderSizePixel"]
       82 GETIMPORT                        R6 K26 [Color3.fromRGB]
       84 LOADN                            R7 0
       85 LOADN                            R8 0
       86 LOADN                            R9 0
       87 CALL                             R6 3 1
       88 SETTABLEKS                       R6 R5 K27 ["ImageColor3"]
       90 LOADK                            R6 K28 [0.6]
       91 SETTABLEKS                       R6 R5 K29 ["ImageTransparency"]
       93 GETIMPORT                        R6 K33 [Enum.ScaleType.Slice]
       95 SETTABLEKS                       R6 R5 K31 ["ScaleType"]
       97 GETIMPORT                        R6 K35 [Rect.new]
       99 LOADN                            R7 4
      100 LOADN                            R8 4
      101 LOADN                            R9 12
      102 LOADN                            R10 12
      103 CALL                             R6 4 1
      104 SETTABLEKS                       R6 R5 K36 ["SliceCenter"]
      106 LOADN                            R6 2
      107 SETTABLEKS                       R6 R5 K17 ["ZIndex"]
      109 SETTABLEKS                       R4 R5 K37 ["Parent"]
      111 GETUPVAL                         R6 5
      112 SETTABLEKS                       R6 R4 K37 ["Parent"]
      114 GETUPVAL                         R6 6
      115 SETTABLE                         R4 R6 R3
      116 FORNLOOP                         R1
      117 RETURN                           R0 0

PROTO_5:
        0 LOADN                            R2 1
        1 LOADN                            R0 4
        2 LOADN                            R1 1
        3 FORNPREP                         R0
        4 GETIMPORT                        R3 K2 [Instance.new]
        6 LOADK                            R4 K3 ["Frame"]
        7 CALL                             R3 1 1
        8 GETUPVAL                         R5 0
        9 GETTABLE                         R4 R5 R2
       10 SETTABLEKS                       R4 R3 K4 ["AnchorPoint"]
       12 GETUPVAL                         R4 1
       13 SETTABLEKS                       R4 R3 K5 ["BackgroundColor3"]
       15 LOADN                            R4 0
       16 SETTABLEKS                       R4 R3 K6 ["BorderSizePixel"]
       18 GETUPVAL                         R5 2
       19 GETTABLE                         R4 R5 R2
       20 SETTABLEKS                       R4 R3 K7 ["Position"]
       22 GETUPVAL                         R5 3
       23 GETTABLE                         R4 R5 R2
       24 SETTABLEKS                       R4 R3 K8 ["Size"]
       26 GETUPVAL                         R4 4
       27 SETTABLE                         R3 R4 R2
       28 GETUPVAL                         R5 4
       29 GETTABLE                         R4 R5 R2
       30 GETUPVAL                         R5 5
       31 SETTABLEKS                       R5 R4 K9 ["Parent"]
       33 FORNLOOP                         R0
       34 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 GETIMPORT                        R3 K2 [Vector2.new]
        4 LOADN                            R4 0
        5 LOADN                            R5 0
        6 CALL                             R3 2 1
        7 SETTABLEKS                       R3 R2 K3 ["AnchorPoint"]
        9 GETIMPORT                        R3 K6 [UDim2.fromOffset]
       11 GETTABLEN                        R4 R1 1
       12 GETTABLEKS                       R4 R4 K7 ["X"]
       14 GETTABLEN                        R5 R1 1
       15 GETTABLEKS                       R5 R5 K8 ["Y"]
       17 CALL                             R3 2 1
       18 SETTABLEKS                       R3 R2 K9 ["Position"]
       20 GETIMPORT                        R3 K6 [UDim2.fromOffset]
       22 LOADN                            R5 1
       23 GETUPVAL                         R6 1
       24 GETTABLEN                        R8 R1 1
       25 GETTABLEKS                       R8 R8 K7 ["X"]
       27 GETTABLEN                        R9 R1 2
       28 GETTABLEKS                       R9 R9 K7 ["X"]
       30 NAMECALL                         R6 R6 K10 ["distance"]
       32 CALL                             R6 3 -1
       33 FASTCALL                         MATH_MAX ; [+2]
       34 GETIMPORT                        R4 K13 [math.max]
       36 CALL                             R4 -1 1
       37 LOADN                            R6 1
       38 GETUPVAL                         R7 1
       39 GETTABLEN                        R9 R1 1
       40 GETTABLEKS                       R9 R9 K8 ["Y"]
       42 GETTABLEN                        R10 R1 2
       43 GETTABLEKS                       R10 R10 K8 ["Y"]
       45 NAMECALL                         R7 R7 K10 ["distance"]
       47 CALL                             R7 3 -1
       48 FASTCALL                         MATH_MAX ; [+2]
       49 GETIMPORT                        R5 K13 [math.max]
       51 CALL                             R5 -1 1
       52 CALL                             R3 2 1
       53 SETTABLEKS                       R3 R2 K14 ["Size"]
       55 GETTABLEN                        R3 R1 3
       56 SETTABLEKS                       R3 R2 K15 ["ImageColor3"]
       58 GETUPVAL                         R4 2
       59 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       61 MOVE                             R5 R2
       62 GETIMPORT                        R3 K18 [table.insert]
       64 CALL                             R3 2 0
       65 RETURN                           R0 0

PROTO_7:
        0 LOADN                            R3 1
        1 GETUPVAL                         R4 0
        2 LENGTH                           R1 R4
        3 LOADN                            R2 1
        4 FORNPREP                         R1
        5 GETUPVAL                         R5 0
        6 GETTABLE                         R4 R5 R3
        7 NAMECALL                         R4 R4 K0 ["Destroy"]
        9 CALL                             R4 1 0
       10 FORNLOOP                         R1
       11 NEWTABLE                         R1 0 0
       13 SETUPVAL                         R1 0
       14 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 JUMPIF                           R3 ; [+3]
        2 GETUPVAL                         R3 1
        3 CALL                             R3 0 1
        4 SETUPVAL                         R3 0
        5 GETUPVAL                         R3 0
        6 LOADB                            R4 1
        7 SETTABLEKS                       R4 R3 K0 ["Visible"]
        9 GETUPVAL                         R3 0
       10 GETIMPORT                        R4 K3 [UDim2.fromOffset]
       12 LOADN                            R5 1
       13 MOVE                             R6 R2
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K4 ["Size"]
       17 GETUPVAL                         R3 0
       18 GETIMPORT                        R4 K3 [UDim2.fromOffset]
       20 GETTABLEKS                       R5 R1 K5 ["X"]
       22 GETTABLEKS                       R6 R1 K6 ["Y"]
       24 CALL                             R4 2 1
       25 SETTABLEKS                       R4 R3 K7 ["Position"]
       27 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R3 0
        1 JUMPIF                           R3 ; [+3]
        2 GETUPVAL                         R3 1
        3 CALL                             R3 0 1
        4 SETUPVAL                         R3 0
        5 GETUPVAL                         R3 0
        6 LOADB                            R4 1
        7 SETTABLEKS                       R4 R3 K0 ["Visible"]
        9 GETUPVAL                         R3 0
       10 GETIMPORT                        R4 K3 [UDim2.fromOffset]
       12 MOVE                             R5 R2
       13 LOADN                            R6 1
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K4 ["Size"]
       17 GETUPVAL                         R3 0
       18 GETIMPORT                        R4 K3 [UDim2.fromOffset]
       20 GETTABLEKS                       R5 R1 K5 ["X"]
       22 GETTABLEKS                       R6 R1 K6 ["Y"]
       24 CALL                             R4 2 1
       25 SETTABLEKS                       R4 R3 K7 ["Position"]
       27 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R1 K0 ["Visible"]
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R1 K0 ["Visible"]
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 JUMPIF                           R3 ; [+44]
        2 NAMECALL                         R3 R1 K0 ["Clone"]
        4 CALL                             R3 1 1
        5 SETUPVAL                         R3 0
        6 GETUPVAL                         R3 0
        7 GETIMPORT                        R4 K3 [Vector2.new]
        9 LOADN                            R5 0
       10 LOADN                            R6 0
       11 CALL                             R4 2 1
       12 SETTABLEKS                       R4 R3 K4 ["AnchorPoint"]
       14 GETUPVAL                         R3 0
       15 LOADN                            R4 3
       16 SETTABLEKS                       R4 R3 K5 ["ZIndex"]
       18 GETUPVAL                         R3 2
       19 CALL                             R3 0 1
       20 SETUPVAL                         R3 1
       21 GETUPVAL                         R3 1
       22 GETIMPORT                        R4 K7 [Color3.new]
       24 LOADN                            R5 0
       25 LOADN                            R6 0
       26 LOADN                            R7 0
       27 CALL                             R4 3 1
       28 SETTABLEKS                       R4 R3 K8 ["BackgroundColor3"]
       30 GETUPVAL                         R3 1
       31 LOADK                            R4 K9 [0.8]
       32 SETTABLEKS                       R4 R3 K10 ["BackgroundTransparency"]
       34 GETUPVAL                         R3 1
       35 GETIMPORT                        R4 K3 [Vector2.new]
       37 LOADN                            R5 0
       38 LOADN                            R6 0
       39 CALL                             R4 2 1
       40 SETTABLEKS                       R4 R3 K4 ["AnchorPoint"]
       42 GETUPVAL                         R3 1
       43 LOADN                            R4 2
       44 SETTABLEKS                       R4 R3 K5 ["ZIndex"]
       46 GETUPVAL                         R3 0
       47 GETUPVAL                         R4 3
       48 LOADK                            R6 K11 ["Adornments"]
       49 NAMECALL                         R4 R4 K12 ["findOrCreateScreenGui"]
       51 CALL                             R4 2 1
       52 SETTABLEKS                       R4 R3 K13 ["Parent"]
       54 GETUPVAL                         R3 0
       55 GETIMPORT                        R4 K16 [UDim2.fromOffset]
       57 GETTABLEKS                       R5 R1 K17 ["AbsolutePosition"]
       59 GETTABLEKS                       R5 R5 K18 ["X"]
       61 GETTABLEKS                       R6 R1 K17 ["AbsolutePosition"]
       63 GETTABLEKS                       R6 R6 K19 ["Y"]
       65 CALL                             R4 2 1
       66 SETTABLEKS                       R4 R3 K20 ["Position"]
       68 GETUPVAL                         R3 0
       69 GETIMPORT                        R4 K16 [UDim2.fromOffset]
       71 GETTABLEKS                       R5 R1 K21 ["AbsoluteSize"]
       73 GETTABLEKS                       R5 R5 K18 ["X"]
       75 GETTABLEKS                       R6 R1 K21 ["AbsoluteSize"]
       77 GETTABLEKS                       R6 R6 K19 ["Y"]
       79 CALL                             R4 2 1
       80 SETTABLEKS                       R4 R3 K22 ["Size"]
       82 GETUPVAL                         R3 1
       83 GETIMPORT                        R4 K16 [UDim2.fromOffset]
       85 GETTABLEKS                       R5 R2 K17 ["AbsolutePosition"]
       87 GETTABLEKS                       R5 R5 K18 ["X"]
       89 GETTABLEKS                       R6 R2 K17 ["AbsolutePosition"]
       91 GETTABLEKS                       R6 R6 K19 ["Y"]
       93 CALL                             R4 2 1
       94 SETTABLEKS                       R4 R3 K20 ["Position"]
       96 GETUPVAL                         R3 1
       97 GETIMPORT                        R4 K16 [UDim2.fromOffset]
       99 GETTABLEKS                       R5 R2 K21 ["AbsoluteSize"]
      101 GETTABLEKS                       R5 R5 K18 ["X"]
      103 GETTABLEKS                       R6 R2 K21 ["AbsoluteSize"]
      105 GETTABLEKS                       R6 R6 K19 ["Y"]
      107 CALL                             R4 2 1
      108 SETTABLEKS                       R4 R3 K22 ["Size"]
      110 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+12]
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R1 R1 K0 ["Destroy"]
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 NAMECALL                         R1 R1 K0 ["Destroy"]
        9 CALL                             R1 1 0
       10 LOADNIL                          R1
       11 SETUPVAL                         R1 0
       12 LOADNIL                          R1
       13 SETUPVAL                         R1 1
       14 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+13]
        2 GETUPVAL                         R1 1
        3 NAMECALL                         R1 R1 K0 ["hasFilteredSelection"]
        5 CALL                             R1 1 1
        6 JUMPIFNOT                        R1 ; [+8]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["Enabled"]
       10 JUMPIF                           R1 ; [+4]
       11 GETUPVAL                         R1 0
       12 LOADB                            R2 1
       13 SETTABLEKS                       R2 R1 K1 ["Enabled"]
       15 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["Enabled"]
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R1 0
        7 LOADB                            R2 0
        8 SETTABLEKS                       R2 R1 K0 ["Enabled"]
       10 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["getFilteredSelection"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 JUMPIFEQKNIL                     R2 ; [+4]
        7 LENGTH                           R2 R1
        8 JUMPIFNOTEQKN                    R2 K1 [0] ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 2
       12 GETUPVAL                         R4 3
       13 MOVE                             R6 R1
       14 NAMECALL                         R4 R4 K2 ["getExtentsFromGuis"]
       16 CALL                             R4 2 -1
       17 NAMECALL                         R2 R2 K3 ["updateSelectionAdorns"]
       19 CALL                             R2 -1 0
       20 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R3 0
        1 LENGTH                           R2 R3
        2 LOADN                            R3 0
        3 JUMPIFLT                         R3 R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 JUMPIFNOT                        R1 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 1
       10 LOADK                            R3 K0 ["m_handles"]
       11 NAMECALL                         R1 R1 K1 ["findOrCreateFolder"]
       13 CALL                             R1 2 1
       14 GETUPVAL                         R2 2
       15 JUMPIF                           R2 ; [+19]
       16 GETIMPORT                        R2 K4 [Instance.new]
       18 LOADK                            R3 K5 ["ScreenGui"]
       19 MOVE                             R4 R1
       20 CALL                             R2 2 1
       21 SETUPVAL                         R2 2
       22 GETUPVAL                         R2 2
       23 LOADB                            R3 0
       24 SETTABLEKS                       R3 R2 K6 ["Enabled"]
       26 GETUPVAL                         R2 2
       27 LOADB                            R3 0
       28 SETTABLEKS                       R3 R2 K7 ["ClipToDeviceSafeArea"]
       30 GETUPVAL                         R2 2
       31 GETIMPORT                        R3 K11 [Enum.SafeAreaCompatibility.None]
       33 SETTABLEKS                       R3 R2 K9 ["SafeAreaCompatibility"]
       35 GETIMPORT                        R2 K4 [Instance.new]
       37 LOADK                            R3 K12 ["Frame"]
       38 CALL                             R2 1 1
       39 SETUPVAL                         R2 3
       40 GETUPVAL                         R2 3
       41 LOADK                            R3 K13 ["UIEditorSelectionHandleParent"]
       42 SETTABLEKS                       R3 R2 K14 ["Name"]
       44 GETUPVAL                         R2 3
       45 GETIMPORT                        R3 K16 [Vector2.new]
       47 LOADN                            R4 0
       48 LOADN                            R5 0
       49 CALL                             R3 2 1
       50 SETTABLEKS                       R3 R2 K17 ["AnchorPoint"]
       52 GETUPVAL                         R2 3
       53 LOADN                            R3 1
       54 SETTABLEKS                       R3 R2 K18 ["BackgroundTransparency"]
       56 GETUPVAL                         R2 3
       57 GETIMPORT                        R3 K21 [Color3.fromRGB]
       59 LOADN                            R4 0
       60 LOADN                            R5 0
       61 LOADN                            R6 255
       62 CALL                             R3 3 1
       63 SETTABLEKS                       R3 R2 K22 ["BackgroundColor3"]
       65 GETUPVAL                         R2 3
       66 LOADN                            R3 0
       67 SETTABLEKS                       R3 R2 K23 ["BorderSizePixel"]
       69 GETUPVAL                         R2 3
       70 GETUPVAL                         R3 2
       71 SETTABLEKS                       R3 R2 K24 ["Parent"]
       73 GETUPVAL                         R2 4
       74 LOADK                            R3 K25 ["Selection"]
       75 CALL                             R2 1 0
       76 GETUPVAL                         R2 5
       77 CALL                             R2 0 0
       78 GETUPVAL                         R2 6
       79 GETUPVAL                         R4 7
       80 GETUPVAL                         R6 8
       81 NAMECALL                         R6 R6 K26 ["getFilteredSelection"]
       83 CALL                             R6 1 -1
       84 NAMECALL                         R4 R4 K27 ["getExtentsFromGuis"]
       86 CALL                             R4 -1 -1
       87 NAMECALL                         R2 R2 K28 ["updateSelectionAdorns"]
       89 CALL                             R2 -1 0
       90 GETUPVAL                         R2 2
       91 LOADB                            R3 1
       92 SETTABLEKS                       R3 R2 K6 ["Enabled"]
       94 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R2 R1 K0 ["Size"]
        2 GETTABLEKS                       R3 R1 K1 ["TopLeft"]
        4 GETUPVAL                         R4 0
        5 GETIMPORT                        R5 K4 [UDim2.fromOffset]
        7 GETTABLEKS                       R6 R3 K5 ["X"]
        9 GETTABLEKS                       R7 R3 K6 ["Y"]
       11 CALL                             R5 2 1
       12 SETTABLEKS                       R5 R4 K7 ["Position"]
       14 GETUPVAL                         R4 0
       15 GETIMPORT                        R5 K4 [UDim2.fromOffset]
       17 GETTABLEKS                       R6 R2 K5 ["X"]
       19 GETTABLEKS                       R7 R2 K6 ["Y"]
       21 CALL                             R5 2 1
       22 SETTABLEKS                       R5 R4 K0 ["Size"]
       24 GETUPVAL                         R4 1
       25 NAMECALL                         R4 R4 K8 ["getFilteredSelection"]
       27 CALL                             R4 1 1
       28 LENGTH                           R5 R4
       29 JUMPIFNOTEQKN                    R5 K9 [1] ; [+8]
       31 GETUPVAL                         R5 0
       32 GETTABLEN                        R6 R4 1
       33 GETTABLEKS                       R6 R6 K10 ["AbsoluteRotation"]
       35 SETTABLEKS                       R6 R5 K11 ["Rotation"]
       37 RETURN                           R0 0
       38 GETUPVAL                         R5 0
       39 LOADN                            R6 0
       40 SETTABLEKS                       R6 R5 K11 ["Rotation"]
       42 RETURN                           R0 0

PROTO_19:
        0 LOADN                            R3 1
        1 GETUPVAL                         R4 0
        2 LENGTH                           R1 R4
        3 LOADN                            R2 1
        4 FORNPREP                         R1
        5 GETUPVAL                         R5 0
        6 GETTABLE                         R4 R5 R3
        7 NAMECALL                         R4 R4 K0 ["Destroy"]
        9 CALL                             R4 1 0
       10 FORNLOOP                         R1
       11 LOADN                            R3 1
       12 GETUPVAL                         R4 1
       13 LENGTH                           R1 R4
       14 LOADN                            R2 1
       15 FORNPREP                         R1
       16 GETUPVAL                         R5 1
       17 GETTABLE                         R4 R5 R3
       18 NAMECALL                         R4 R4 K0 ["Destroy"]
       20 CALL                             R4 1 0
       21 FORNLOOP                         R1
       22 NEWTABLE                         R1 0 0
       24 SETUPVAL                         R1 0
       25 NEWTABLE                         R1 0 0
       27 SETUPVAL                         R1 1
       28 GETUPVAL                         R1 2
       29 JUMPIFNOT                        R1 ; [+6]
       30 GETUPVAL                         R1 2
       31 NAMECALL                         R1 R1 K0 ["Destroy"]
       33 CALL                             R1 1 0
       34 LOADNIL                          R1
       35 SETUPVAL                         R1 2
       36 GETUPVAL                         R1 3
       37 JUMPIFNOT                        R1 ; [+6]
       38 GETUPVAL                         R1 3
       39 NAMECALL                         R1 R1 K0 ["Destroy"]
       41 CALL                             R1 1 0
       42 LOADNIL                          R1
       43 SETUPVAL                         R1 3
       44 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["CoreGuiManager"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K6 ["Enum"]
       18 GETTABLEKS                       R2 R2 K7 ["Direction"]
       20 CALL                             R1 1 1
       21 GETIMPORT                        R2 K1 [require]
       23 GETIMPORT                        R3 K3 [script]
       25 GETTABLEKS                       R3 R3 K4 ["Parent"]
       27 GETTABLEKS                       R3 R3 K8 ["Extents2D"]
       29 CALL                             R2 1 1
       30 GETIMPORT                        R3 K1 [require]
       32 GETIMPORT                        R4 K3 [script]
       34 GETTABLEKS                       R4 R4 K4 ["Parent"]
       36 GETTABLEKS                       R4 R4 K9 ["FFlag"]
       38 CALL                             R3 1 1
       39 GETIMPORT                        R4 K1 [require]
       41 GETIMPORT                        R5 K3 [script]
       43 GETTABLEKS                       R5 R5 K4 ["Parent"]
       45 GETTABLEKS                       R5 R5 K10 ["SelectionManager"]
       47 CALL                             R4 1 1
       48 GETIMPORT                        R5 K1 [require]
       50 GETIMPORT                        R6 K3 [script]
       52 GETTABLEKS                       R6 R6 K4 ["Parent"]
       54 GETTABLEKS                       R6 R6 K11 ["Utility"]
       56 CALL                             R5 1 1
       57 LOADNIL                          R6
       58 LOADNIL                          R7
       59 LOADNIL                          R8
       60 LOADNIL                          R9
       61 LOADNIL                          R10
       62 LOADNIL                          R11
       63 NEWTABLE                         R12 0 0
       65 NEWTABLE                         R13 0 4
       67 GETIMPORT                        R14 K14 [Color3.fromRGB]
       69 LOADN                            R15 255
       70 LOADN                            R16 255
       71 LOADN                            R17 255
       72 CALL                             R14 3 1
       73 GETIMPORT                        R15 K14 [Color3.fromRGB]
       75 LOADN                            R16 136
       76 LOADN                            R17 136
       77 LOADN                            R18 136
       78 CALL                             R15 3 1
       79 GETIMPORT                        R16 K14 [Color3.fromRGB]
       81 LOADN                            R17 222
       82 LOADN                            R18 222
       83 LOADN                            R19 222
       84 CALL                             R16 3 1
       85 NEWTABLE                         R17 8 0
       87 GETTABLEKS                       R18 R1 K15 ["E"]
       89 GETIMPORT                        R19 K18 [Vector2.new]
       91 LOADN                            R20 0
       92 LOADK                            R21 K19 [0.5]
       93 CALL                             R19 2 1
       94 SETTABLE                         R19 R17 R18
       95 GETTABLEKS                       R18 R1 K20 ["SE"]
       97 GETIMPORT                        R19 K18 [Vector2.new]
       99 LOADN                            R20 0
      100 LOADN                            R21 0
      101 CALL                             R19 2 1
      102 SETTABLE                         R19 R17 R18
      103 GETTABLEKS                       R18 R1 K21 ["S"]
      105 GETIMPORT                        R19 K18 [Vector2.new]
      107 LOADK                            R20 K19 [0.5]
      108 LOADN                            R21 0
      109 CALL                             R19 2 1
      110 SETTABLE                         R19 R17 R18
      111 GETTABLEKS                       R18 R1 K22 ["SW"]
      113 GETIMPORT                        R19 K18 [Vector2.new]
      115 LOADN                            R20 1
      116 LOADN                            R21 0
      117 CALL                             R19 2 1
      118 SETTABLE                         R19 R17 R18
      119 GETTABLEKS                       R18 R1 K23 ["W"]
      121 GETIMPORT                        R19 K18 [Vector2.new]
      123 LOADN                            R20 1
      124 LOADK                            R21 K19 [0.5]
      125 CALL                             R19 2 1
      126 SETTABLE                         R19 R17 R18
      127 GETTABLEKS                       R18 R1 K24 ["NW"]
      129 GETIMPORT                        R19 K18 [Vector2.new]
      131 LOADN                            R20 1
      132 LOADN                            R21 1
      133 CALL                             R19 2 1
      134 SETTABLE                         R19 R17 R18
      135 GETTABLEKS                       R18 R1 K25 ["N"]
      137 GETIMPORT                        R19 K18 [Vector2.new]
      139 LOADK                            R20 K19 [0.5]
      140 LOADN                            R21 1
      141 CALL                             R19 2 1
      142 SETTABLE                         R19 R17 R18
      143 GETTABLEKS                       R18 R1 K26 ["NE"]
      145 GETIMPORT                        R19 K18 [Vector2.new]
      147 LOADN                            R20 0
      148 LOADN                            R21 1
      149 CALL                             R19 2 1
      150 SETTABLE                         R19 R17 R18
      151 NEWTABLE                         R18 8 0
      153 GETTABLEKS                       R19 R1 K15 ["E"]
      155 GETIMPORT                        R20 K28 [UDim2.new]
      157 LOADN                            R21 1
      158 LOADN                            R22 -2
      159 LOADK                            R23 K19 [0.5]
      160 LOADN                            R24 0
      161 CALL                             R20 4 1
      162 SETTABLE                         R20 R18 R19
      163 GETTABLEKS                       R19 R1 K20 ["SE"]
      165 GETIMPORT                        R20 K28 [UDim2.new]
      167 LOADN                            R21 1
      168 LOADN                            R22 -2
      169 LOADN                            R23 1
      170 LOADN                            R24 -2
      171 CALL                             R20 4 1
      172 SETTABLE                         R20 R18 R19
      173 GETTABLEKS                       R19 R1 K21 ["S"]
      175 GETIMPORT                        R20 K28 [UDim2.new]
      177 LOADK                            R21 K19 [0.5]
      178 LOADN                            R22 0
      179 LOADN                            R23 1
      180 LOADN                            R24 -2
      181 CALL                             R20 4 1
      182 SETTABLE                         R20 R18 R19
      183 GETTABLEKS                       R19 R1 K22 ["SW"]
      185 GETIMPORT                        R20 K28 [UDim2.new]
      187 LOADN                            R21 0
      188 LOADN                            R22 2
      189 LOADN                            R23 1
      190 LOADN                            R24 -2
      191 CALL                             R20 4 1
      192 SETTABLE                         R20 R18 R19
      193 GETTABLEKS                       R19 R1 K23 ["W"]
      195 GETIMPORT                        R20 K28 [UDim2.new]
      197 LOADN                            R21 0
      198 LOADN                            R22 2
      199 LOADK                            R23 K19 [0.5]
      200 LOADN                            R24 0
      201 CALL                             R20 4 1
      202 SETTABLE                         R20 R18 R19
      203 GETTABLEKS                       R19 R1 K24 ["NW"]
      205 GETIMPORT                        R20 K30 [UDim2.fromOffset]
      207 LOADN                            R21 2
      208 LOADN                            R22 2
      209 CALL                             R20 2 1
      210 SETTABLE                         R20 R18 R19
      211 GETTABLEKS                       R19 R1 K25 ["N"]
      213 GETIMPORT                        R20 K28 [UDim2.new]
      215 LOADK                            R21 K19 [0.5]
      216 LOADN                            R22 0
      217 LOADN                            R23 0
      218 LOADN                            R24 2
      219 CALL                             R20 4 1
      220 SETTABLE                         R20 R18 R19
      221 GETTABLEKS                       R19 R1 K26 ["NE"]
      223 GETIMPORT                        R20 K28 [UDim2.new]
      225 LOADN                            R21 1
      226 LOADN                            R22 -2
      227 LOADN                            R23 0
      228 LOADN                            R24 2
      229 CALL                             R20 4 1
      230 SETTABLE                         R20 R18 R19
      231 NEWTABLE                         R19 0 4
      233 GETIMPORT                        R20 K18 [Vector2.new]
      235 LOADN                            R21 0
      236 LOADK                            R22 K19 [0.5]
      237 CALL                             R20 2 1
      238 GETIMPORT                        R21 K18 [Vector2.new]
      240 LOADK                            R22 K19 [0.5]
      241 LOADN                            R23 0
      242 CALL                             R21 2 1
      243 GETIMPORT                        R22 K18 [Vector2.new]
      245 LOADN                            R23 1
      246 LOADK                            R24 K19 [0.5]
      247 CALL                             R22 2 1
      248 GETIMPORT                        R23 K18 [Vector2.new]
      250 LOADK                            R24 K19 [0.5]
      251 LOADN                            R25 1
      252 CALL                             R23 2 -1
      253 SETLIST                          R19 R20 -1 [1]
      255 NEWTABLE                         R20 0 4
      257 GETIMPORT                        R21 K32 [UDim2.fromScale]
      259 LOADN                            R22 1
      260 LOADK                            R23 K19 [0.5]
      261 CALL                             R21 2 1
      262 GETIMPORT                        R22 K32 [UDim2.fromScale]
      264 LOADK                            R23 K19 [0.5]
      265 LOADN                            R24 1
      266 CALL                             R22 2 1
      267 GETIMPORT                        R23 K32 [UDim2.fromScale]
      269 LOADN                            R24 0
      270 LOADK                            R25 K19 [0.5]
      271 CALL                             R23 2 1
      272 GETIMPORT                        R24 K32 [UDim2.fromScale]
      274 LOADK                            R25 K19 [0.5]
      275 LOADN                            R26 0
      276 CALL                             R24 2 -1
      277 SETLIST                          R20 R21 -1 [1]
      279 NEWTABLE                         R21 0 4
      281 GETIMPORT                        R22 K28 [UDim2.new]
      283 LOADN                            R23 0
      284 LOADN                            R24 1
      285 LOADN                            R25 1
      286 LOADN                            R26 2
      287 CALL                             R22 4 1
      288 GETIMPORT                        R23 K28 [UDim2.new]
      290 LOADN                            R24 1
      291 LOADN                            R25 2
      292 LOADN                            R26 0
      293 LOADN                            R27 1
      294 CALL                             R23 4 1
      295 GETIMPORT                        R24 K28 [UDim2.new]
      297 LOADN                            R25 0
      298 LOADN                            R26 1
      299 LOADN                            R27 1
      300 LOADN                            R28 2
      301 CALL                             R24 4 1
      302 GETIMPORT                        R25 K28 [UDim2.new]
      304 LOADN                            R26 1
      305 LOADN                            R27 2
      306 LOADN                            R28 0
      307 LOADN                            R29 1
      308 CALL                             R25 4 -1
      309 SETLIST                          R21 R22 -1 [1]
      311 DUPCLOSURE                       R22 K33 [PROTO_0]
      312 CAPTURE                          VAL R0
      313 DUPCLOSURE                       R23 K34 [PROTO_1]
      314 CAPTURE                          VAL R0
      315 NEWCLOSURE                       R24 P2
      316 CAPTURE                          REF R12
      317 NEWCLOSURE                       R25 P3
      318 CAPTURE                          REF R11
      319 NEWCLOSURE                       R26 P4
      320 CAPTURE                          VAL R1
      321 CAPTURE                          VAL R17
      322 CAPTURE                          VAL R18
      323 CAPTURE                          VAL R14
      324 CAPTURE                          VAL R15
      325 CAPTURE                          REF R11
      326 CAPTURE                          REF R12
      327 NEWCLOSURE                       R27 P5
      328 CAPTURE                          VAL R19
      329 CAPTURE                          VAL R16
      330 CAPTURE                          VAL R20
      331 CAPTURE                          VAL R21
      332 CAPTURE                          REF R13
      333 CAPTURE                          REF R11
      334 NEWTABLE                         R28 16 0
      336 NEWTABLE                         R29 0 0
      338 NEWCLOSURE                       R30 P6
      339 CAPTURE                          VAL R22
      340 CAPTURE                          VAL R5
      341 CAPTURE                          REF R29
      342 SETTABLEKS                       R30 R28 K35 ["showSnappingLine"]
      344 NEWCLOSURE                       R30 P7
      345 CAPTURE                          REF R29
      346 SETTABLEKS                       R30 R28 K36 ["hideSnappingLines"]
      348 NEWCLOSURE                       R30 P8
      349 CAPTURE                          REF R8
      350 CAPTURE                          VAL R23
      351 SETTABLEKS                       R30 R28 K37 ["showXSnappingLine"]
      353 NEWCLOSURE                       R30 P9
      354 CAPTURE                          REF R9
      355 CAPTURE                          VAL R23
      356 SETTABLEKS                       R30 R28 K38 ["showYSnappingLine"]
      358 NEWCLOSURE                       R30 P10
      359 CAPTURE                          REF R8
      360 SETTABLEKS                       R30 R28 K39 ["hideXSnappingLine"]
      362 NEWCLOSURE                       R30 P11
      363 CAPTURE                          REF R9
      364 SETTABLEKS                       R30 R28 K40 ["hideYSnappingLine"]
      366 NEWCLOSURE                       R30 P12
      367 CAPTURE                          REF R6
      368 CAPTURE                          REF R7
      369 CAPTURE                          VAL R23
      370 CAPTURE                          VAL R0
      371 SETTABLEKS                       R30 R28 K41 ["showOfferReparentAdornments"]
      373 NEWCLOSURE                       R30 P13
      374 CAPTURE                          REF R6
      375 CAPTURE                          REF R7
      376 SETTABLEKS                       R30 R28 K42 ["hideOfferReparent"]
      378 NEWCLOSURE                       R30 P14
      379 CAPTURE                          REF R10
      380 CAPTURE                          VAL R4
      381 SETTABLEKS                       R30 R28 K43 ["showSelection"]
      383 NEWCLOSURE                       R30 P15
      384 CAPTURE                          REF R10
      385 SETTABLEKS                       R30 R28 K44 ["hideSelection"]
      387 NEWCLOSURE                       R30 P16
      388 CAPTURE                          VAL R4
      389 CAPTURE                          REF R10
      390 CAPTURE                          VAL R28
      391 CAPTURE                          VAL R2
      392 SETTABLEKS                       R30 R28 K45 ["updateSelectionPosition"]
      394 NEWCLOSURE                       R30 P17
      395 CAPTURE                          REF R12
      396 CAPTURE                          VAL R0
      397 CAPTURE                          REF R10
      398 CAPTURE                          REF R11
      399 CAPTURE                          VAL R26
      400 CAPTURE                          VAL R27
      401 CAPTURE                          VAL R28
      402 CAPTURE                          VAL R2
      403 CAPTURE                          VAL R4
      404 SETTABLEKS                       R30 R28 K46 ["createSelectionAdorns"]
      406 NEWCLOSURE                       R30 P18
      407 CAPTURE                          REF R11
      408 CAPTURE                          VAL R4
      409 SETTABLEKS                       R30 R28 K47 ["updateSelectionAdorns"]
      411 NEWCLOSURE                       R30 P19
      412 CAPTURE                          REF R12
      413 CAPTURE                          REF R13
      414 CAPTURE                          REF R11
      415 CAPTURE                          REF R10
      416 SETTABLEKS                       R30 R28 K48 ["deleteSelectionAdorns"]
      418 CLOSEUPVALS                      R6
      419 RETURN                           R28 1
