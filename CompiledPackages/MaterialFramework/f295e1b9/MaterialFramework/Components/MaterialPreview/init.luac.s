PROTO_0:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Part"]
        3 CALL                             R1 1 1
        4 LOADB                            R2 1
        5 SETTABLEKS                       R2 R1 K4 ["Anchored"]
        7 LOADB                            R2 0
        8 SETTABLEKS                       R2 R1 K5 ["CanCollide"]
       10 LOADB                            R2 0
       11 SETTABLEKS                       R2 R1 K6 ["CanQuery"]
       13 LOADB                            R2 0
       14 SETTABLEKS                       R2 R1 K7 ["CanTouch"]
       16 GETIMPORT                        R2 K11 [Enum.SurfaceType.Smooth]
       18 SETTABLEKS                       R2 R1 K12 ["TopSurface"]
       20 GETIMPORT                        R2 K11 [Enum.SurfaceType.Smooth]
       22 SETTABLEKS                       R2 R1 K13 ["BottomSurface"]
       24 GETUPVAL                         R2 0
       25 GETTABLEKS                       R2 R2 K14 ["Sphere"]
       27 JUMPIFNOTEQ                      R0 R2 ; [+9]
       29 GETIMPORT                        R2 K17 [Enum.PartType.Ball]
       31 SETTABLEKS                       R2 R1 K18 ["Shape"]
       33 LOADK                            R2 K19 [{3.535534, 3.535534, 3.535534}]
       34 SETTABLEKS                       R2 R1 K20 ["Size"]
       36 JUMP                             ; [+12]
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R2 R2 K21 ["Plane"]
       40 JUMPIFNOTEQ                      R0 R2 ; [+5]
       42 LOADK                            R2 K22 [{3.535534, 3.535534, 0.1}]
       43 SETTABLEKS                       R2 R1 K20 ["Size"]
       45 JUMP                             ; [+3]
       46 LOADK                            R2 K19 [{3.535534, 3.535534, 3.535534}]
       47 SETTABLEKS                       R2 R1 K20 ["Size"]
       49 GETUPVAL                         R2 0
       50 GETTABLEKS                       R2 R2 K23 ["CubeCornerOn"]
       52 JUMPIFNOTEQ                      R0 R2 ; [+5]
       54 GETUPVAL                         R2 1
       55 SETTABLEKS                       R2 R1 K24 ["CFrame"]
       57 RETURN                           R1 1
       58 GETIMPORT                        R2 K26 [CFrame.identity]
       60 SETTABLEKS                       R2 R1 K24 ["CFrame"]
       62 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Destroy"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETUPVAL                         R0 2
       11 NAMECALL                         R0 R0 K0 ["Destroy"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 GETTABLEKS                       R0 R0 K1 ["CurrentCamera"]
       17 GETUPVAL                         R1 1
       18 JUMPIFNOTEQ                      R0 R1 ; [+5]
       20 GETUPVAL                         R0 3
       21 LOADNIL                          R1
       22 SETTABLEKS                       R1 R0 K1 ["CurrentCamera"]
       24 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 2
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 3
       10 SETTABLEKS                       R2 R1 K1 ["Material"]
       12 GETUPVAL                         R3 4
       13 ORK                              R2 R3 K2 [""]
       14 SETTABLEKS                       R2 R1 K3 ["MaterialVariant"]
       16 GETUPVAL                         R2 5
       17 JUMPIF                           R2 ; [+3]
       18 GETUPVAL                         R2 6
       19 GETTABLEKS                       R2 R2 K4 ["DEFAULT_COLOR"]
       21 SETTABLEKS                       R2 R1 K5 ["Color"]
       23 GETUPVAL                         R2 7
       24 SETTABLEKS                       R2 R1 K6 ["Transparency"]
       26 GETUPVAL                         R2 8
       27 GETTABLEKS                       R2 R2 K7 ["frameCamera"]
       29 GETTABLEKS                       R3 R1 K8 ["Size"]
       31 GETUPVAL                         R4 2
       32 GETUPVAL                         R5 9
       33 CALL                             R2 3 1
       34 GETIMPORT                        R3 K11 [Instance.new]
       36 LOADK                            R4 K12 ["Camera"]
       37 CALL                             R3 1 1
       38 GETTABLEKS                       R4 R2 K13 ["fieldOfView"]
       40 SETTABLEKS                       R4 R3 K14 ["FieldOfView"]
       42 GETTABLEKS                       R4 R2 K15 ["cframe"]
       44 SETTABLEKS                       R4 R3 K16 ["CFrame"]
       46 SETTABLEKS                       R3 R0 K17 ["CurrentCamera"]
       48 SETTABLEKS                       R0 R1 K18 ["Parent"]
       50 LOADNIL                          R4
       51 GETUPVAL                         R6 6
       52 GETTABLEKS                       R6 R6 K19 ["BASE_MATERIALS_WITH_METALNESS"]
       54 GETUPVAL                         R7 3
       55 GETTABLE                         R5 R6 R7
       56 JUMPIFNOT                        R5 ; [+31]
       57 GETUPVAL                         R5 4
       58 JUMPIFEQKNIL                     R5 ; [+4]
       60 GETUPVAL                         R5 4
       61 JUMPIFNOTEQKS                    R5 K2 [""] ; [+26]
       63 GETIMPORT                        R5 K11 [Instance.new]
       65 LOADK                            R6 K20 ["Sky"]
       66 CALL                             R5 1 1
       67 LOADK                            R6 K21 ["rbxassetid://16358461871"]
       68 SETTABLEKS                       R6 R5 K22 ["SkyboxBk"]
       70 LOADK                            R6 K23 ["rbxassetid://16358249286"]
       71 SETTABLEKS                       R6 R5 K24 ["SkyboxDn"]
       73 LOADK                            R6 K25 ["rbxassetid://16358251874"]
       74 SETTABLEKS                       R6 R5 K26 ["SkyboxFt"]
       76 LOADK                            R6 K21 ["rbxassetid://16358461871"]
       77 SETTABLEKS                       R6 R5 K27 ["SkyboxLf"]
       79 LOADK                            R6 K28 ["rbxassetid://16358369477"]
       80 SETTABLEKS                       R6 R5 K29 ["SkyboxRt"]
       82 LOADK                            R6 K30 ["rbxassetid://16358379810"]
       83 SETTABLEKS                       R6 R5 K31 ["SkyboxUp"]
       85 SETTABLEKS                       R0 R5 K18 ["Parent"]
       87 MOVE                             R4 R5
       88 NEWCLOSURE                       R5 P0
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R3
       91 CAPTURE                          REF R4
       92 CAPTURE                          VAL R0
       93 CLOSEUPVALS                      R4
       94 RETURN                           R5 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["material"]
        2 GETTABLEKS                       R2 R0 K1 ["variant"]
        4 GETTABLEKS                       R3 R0 K2 ["color"]
        6 GETTABLEKS                       R5 R0 K4 ["transparency"]
        8 ORK                              R4 R5 K3 [0]
        9 GETTABLEKS                       R5 R0 K5 ["geometryType"]
       11 GETTABLEKS                       R6 R0 K6 ["initialDistance"]
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K7 ["useRef"]
       16 LOADNIL                          R8
       17 CALL                             R7 1 1
       18 GETUPVAL                         R8 1
       19 GETTABLEKS                       R8 R8 K8 ["Hooks"]
       21 GETTABLEKS                       R8 R8 K9 ["useTokens"]
       23 CALL                             R8 0 1
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K10 ["useEffect"]
       27 NEWCLOSURE                       R10 P0
       28 CAPTURE                          VAL R7
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          VAL R5
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R3
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          VAL R4
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          VAL R6
       38 NEWTABLE                         R11 0 6
       40 MOVE                             R12 R1
       41 ORK                              R13 R2 K11 [""]
       42 MOVE                             R14 R3
       43 JUMPIF                           R14 ; [+3]
       44 GETUPVAL                         R14 3
       45 GETTABLEKS                       R14 R14 K12 ["DEFAULT_COLOR"]
       47 MOVE                             R15 R4
       48 MOVE                             R16 R5
       49 JUMPIF                           R16 ; [+3]
       50 GETUPVAL                         R16 5
       51 GETTABLEKS                       R16 R16 K13 ["Cube"]
       53 ORK                              R17 R6 K3 [0]
       54 SETLIST                          R11 R12 6 [1]
       56 CALL                             R9 2 0
       57 GETUPVAL                         R9 0
       58 GETTABLEKS                       R9 R9 K14 ["createElement"]
       60 GETUPVAL                         R10 6
       61 DUPTABLE                         R11 K22 [{["Size"], ["Position"], ["AnchorPoint"], ["LayoutOrder"], ["tag"] = "clip", ["testId"]}]
       62 GETTABLEKS                       R12 R0 K15 ["Size"]
       64 JUMPIF                           R12 ; [+11]
       65 GETIMPORT                        R12 K25 [UDim2.fromOffset]
       67 GETTABLEKS                       R13 R8 K15 ["Size"]
       69 GETTABLEKS                       R13 R13 K26 ["Size_600"]
       71 GETTABLEKS                       R14 R8 K15 ["Size"]
       73 GETTABLEKS                       R14 R14 K26 ["Size_600"]
       75 CALL                             R12 2 1
       76 SETTABLEKS                       R12 R11 K15 ["Size"]
       78 GETTABLEKS                       R12 R0 K16 ["Position"]
       80 SETTABLEKS                       R12 R11 K16 ["Position"]
       82 GETTABLEKS                       R12 R0 K17 ["AnchorPoint"]
       84 SETTABLEKS                       R12 R11 K17 ["AnchorPoint"]
       86 GETTABLEKS                       R12 R0 K18 ["LayoutOrder"]
       88 SETTABLEKS                       R12 R11 K18 ["LayoutOrder"]
       90 GETTABLEKS                       R12 R0 K21 ["testId"]
       92 SETTABLEKS                       R12 R11 K21 ["testId"]
       94 DUPTABLE                         R12 K28 [{"Viewport"}]
       95 GETUPVAL                         R13 0
       96 GETTABLEKS                       R13 R13 K14 ["createElement"]
       98 LOADK                            R14 K29 ["ViewportFrame"]
       99 NEWTABLE                         R15 16 0
      101 SETTABLEKS                       R7 R15 K30 ["ref"]
      103 GETUPVAL                         R16 0
      104 GETTABLEKS                       R16 R16 K31 ["Tag"]
      106 LOADK                            R17 K32 ["data-testid=MaterialPreviewViewport"]
      107 SETTABLE                         R17 R15 R16
      108 GETIMPORT                        R16 K34 [UDim2.fromScale]
      110 LOADN                            R17 1
      111 LOADN                            R18 1
      112 CALL                             R16 2 1
      113 SETTABLEKS                       R16 R15 K15 ["Size"]
      115 GETTABLEKS                       R16 R0 K35 ["backgroundColor"]
      117 JUMPIF                           R16 ; [+8]
      118 GETTABLEKS                       R16 R8 K36 ["Color"]
      120 GETTABLEKS                       R16 R16 K37 ["Surface"]
      122 GETTABLEKS                       R16 R16 K38 ["Surface_300"]
      124 GETTABLEKS                       R16 R16 K39 ["Color3"]
      126 SETTABLEKS                       R16 R15 K40 ["BackgroundColor3"]
      128 GETTABLEKS                       R17 R0 K41 ["backgroundTransparency"]
      130 ORK                              R16 R17 K3 [0]
      131 SETTABLEKS                       R16 R15 K42 ["BackgroundTransparency"]
      133 LOADN                            R16 0
      134 SETTABLEKS                       R16 R15 K43 ["BorderSizePixel"]
      136 GETTABLEKS                       R16 R0 K44 ["ambientColor"]
      138 JUMPIF                           R16 ; [+1]
      139 GETUPVAL                         R16 7
      140 SETTABLEKS                       R16 R15 K45 ["Ambient"]
      142 GETTABLEKS                       R16 R0 K46 ["lightColor"]
      144 JUMPIF                           R16 ; [+1]
      145 GETUPVAL                         R16 8
      146 SETTABLEKS                       R16 R15 K47 ["LightColor"]
      148 GETTABLEKS                       R17 R0 K49 ["lightDirection"]
      150 ORK                              R16 R17 K48 [{-1, -1, 0.6}]
      151 SETTABLEKS                       R16 R15 K50 ["LightDirection"]
      153 DUPTABLE                         R16 K52 [{"UICorner"}]
      154 GETTABLEKS                       R18 R0 K53 ["cornerRadius"]
      156 JUMPIFNOT                        R18 ; [+11]
      157 GETUPVAL                         R17 0
      158 GETTABLEKS                       R17 R17 K14 ["createElement"]
      160 LOADK                            R18 K51 ["UICorner"]
      161 DUPTABLE                         R19 K55 [{"CornerRadius"}]
      162 GETTABLEKS                       R20 R0 K53 ["cornerRadius"]
      164 SETTABLEKS                       R20 R19 K54 ["CornerRadius"]
      166 CALL                             R17 2 1
      167 JUMP                             ; [+1]
      168 LOADNIL                          R17
      169 SETTABLEKS                       R17 R16 K51 ["UICorner"]
      171 CALL                             R13 3 1
      172 SETTABLEKS                       R13 R12 K27 ["Viewport"]
      174 CALL                             R9 3 -1
      175 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["MaterialFramework"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Constants"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K10 ["Enums"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K11 ["Types"]
       35 CALL                             R5 1 1
       36 GETIMPORT                        R6 K5 [require]
       38 GETTABLEKS                       R7 R0 K12 ["Util"]
       40 GETTABLEKS                       R7 R7 K13 ["viewportCamera"]
       42 CALL                             R6 1 1
       43 GETTABLEKS                       R7 R1 K14 ["View"]
       45 GETTABLEKS                       R8 R4 K15 ["MaterialPreviewGeometryType"]
       47 GETIMPORT                        R9 K18 [CFrame.Angles]
       49 LOADK                            R10 K19 [-0.6154797086703873]
       50 LOADK                            R11 K20 [0.7853981633974483]
       51 LOADN                            R12 0
       52 CALL                             R9 3 1
       53 GETIMPORT                        R10 K23 [Color3.fromRGB]
       55 LOADN                            R11 190
       56 LOADN                            R12 190
       57 LOADN                            R13 190
       58 CALL                             R10 3 1
       59 GETIMPORT                        R11 K23 [Color3.fromRGB]
       61 LOADN                            R12 255
       62 LOADN                            R13 255
       63 LOADN                            R14 255
       64 CALL                             R11 3 1
       65 DUPTABLE                         R12 K35 [{["Bk"] = "rbxassetid://16358461871", ["Dn"] = "rbxassetid://16358249286", ["Ft"] = "rbxassetid://16358251874", ["Lf"] = "rbxassetid://16358461871", ["Rt"] = "rbxassetid://16358369477", ["Up"] = "rbxassetid://16358379810"}]
       66 DUPCLOSURE                       R13 K36 [PROTO_0]
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R9
       69 DUPCLOSURE                       R14 K37 [PROTO_3]
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R1
       72 CAPTURE                          VAL R13
       73 CAPTURE                          VAL R3
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R11
       79 RETURN                           R14 1
