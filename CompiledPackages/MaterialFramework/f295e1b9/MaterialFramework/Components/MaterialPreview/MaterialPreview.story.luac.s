PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["createElement"]
        9 GETUPVAL                         R3 2
       10 DUPTABLE                         R4 K6 [{["tag"] = "col auto-xy gap-xsmall align-x-center", ["LayoutOrder"]}]
       11 GETTABLEKS                       R5 R0 K5 ["LayoutOrder"]
       13 SETTABLEKS                       R5 R4 K5 ["LayoutOrder"]
       15 DUPTABLE                         R5 K9 [{"Preview", "Label"}]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K2 ["createElement"]
       19 GETUPVAL                         R7 3
       20 DUPTABLE                         R8 K16 [{["material"], ["color"], ["geometryType"], ["Size"], ["cornerRadius"], ["LayoutOrder"] = 1}]
       21 GETTABLEKS                       R9 R0 K10 ["material"]
       23 SETTABLEKS                       R9 R8 K10 ["material"]
       25 GETTABLEKS                       R9 R0 K11 ["color"]
       27 SETTABLEKS                       R9 R8 K11 ["color"]
       29 GETTABLEKS                       R9 R0 K12 ["geometryType"]
       31 SETTABLEKS                       R9 R8 K12 ["geometryType"]
       33 GETIMPORT                        R9 K19 [UDim2.fromOffset]
       35 GETTABLEKS                       R10 R1 K13 ["Size"]
       37 GETTABLEKS                       R10 R10 K20 ["Size_1800"]
       39 GETTABLEKS                       R11 R1 K13 ["Size"]
       41 GETTABLEKS                       R11 R11 K20 ["Size_1800"]
       43 CALL                             R9 2 1
       44 SETTABLEKS                       R9 R8 K13 ["Size"]
       46 GETIMPORT                        R9 K23 [UDim.new]
       48 LOADN                            R10 0
       49 GETTABLEKS                       R11 R1 K24 ["Radius"]
       51 GETTABLEKS                       R11 R11 K25 ["Medium"]
       53 CALL                             R9 2 1
       54 SETTABLEKS                       R9 R8 K14 ["cornerRadius"]
       56 CALL                             R6 2 1
       57 SETTABLEKS                       R6 R5 K7 ["Preview"]
       59 GETUPVAL                         R6 1
       60 GETTABLEKS                       R6 R6 K2 ["createElement"]
       62 GETUPVAL                         R7 4
       63 DUPTABLE                         R8 K29 [{["tag"] = "auto-xy text-caption-small content-default", ["Text"], ["LayoutOrder"] = 2}]
       64 GETTABLEKS                       R9 R0 K30 ["label"]
       66 SETTABLEKS                       R9 R8 K27 ["Text"]
       68 CALL                             R6 2 1
       69 SETTABLEKS                       R6 R5 K8 ["Label"]
       71 CALL                             R2 3 -1
       72 RETURN                           R2 -1

PROTO_1:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K0 ["Name"]
        8 GETUPVAL                         R7 1
        9 GETTABLEKS                       R7 R7 K1 ["createElement"]
       11 GETUPVAL                         R8 2
       12 DUPTABLE                         R9 K7 [{"material", "color", "label", "geometryType", "LayoutOrder"}]
       13 SETTABLEKS                       R5 R9 K2 ["material"]
       15 GETUPVAL                         R10 3
       16 MOVE                             R11 R5
       17 CALL                             R10 1 1
       18 SETTABLEKS                       R10 R9 K3 ["color"]
       20 GETTABLEKS                       R10 R5 K0 ["Name"]
       22 SETTABLEKS                       R10 R9 K4 ["label"]
       24 GETUPVAL                         R10 4
       25 GETTABLEKS                       R10 R10 K8 ["CubeCornerOn"]
       27 SETTABLEKS                       R10 R9 K5 ["geometryType"]
       29 SETTABLEKS                       R4 R9 K6 ["LayoutOrder"]
       31 CALL                             R7 2 1
       32 SETTABLE                         R7 R0 R6
       33 FORGLOOP                         R1 2 ; [-28]
       35 GETUPVAL                         R1 1
       36 GETTABLEKS                       R1 R1 K1 ["createElement"]
       38 GETUPVAL                         R2 5
       39 DUPTABLE                         R3 K11 [{["tag"] = "row wrap auto-y size-full-0 gap-medium padding-medium"}]
       40 MOVE                             R4 R0
       41 CALL                             R1 3 -1
       42 RETURN                           R1 -1

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 FASTCALL1                        TOSTRING R5 ; [+3]
        7 MOVE                             R7 R5
        8 GETIMPORT                        R6 K1 [tostring]
       10 CALL                             R6 1 1
       11 GETUPVAL                         R7 1
       12 GETTABLEKS                       R7 R7 K2 ["createElement"]
       14 GETUPVAL                         R8 2
       15 DUPTABLE                         R9 K8 [{"material", "color", "label", "geometryType", "LayoutOrder"}]
       16 GETIMPORT                        R10 K12 [Enum.Material.Rock]
       18 SETTABLEKS                       R10 R9 K3 ["material"]
       20 GETUPVAL                         R10 3
       21 GETIMPORT                        R11 K12 [Enum.Material.Rock]
       23 CALL                             R10 1 1
       24 SETTABLEKS                       R10 R9 K4 ["color"]
       26 FASTCALL1                        TOSTRING R5 ; [+3]
       27 MOVE                             R11 R5
       28 GETIMPORT                        R10 K1 [tostring]
       30 CALL                             R10 1 1
       31 SETTABLEKS                       R10 R9 K5 ["label"]
       33 SETTABLEKS                       R5 R9 K6 ["geometryType"]
       35 SETTABLEKS                       R4 R9 K7 ["LayoutOrder"]
       37 CALL                             R7 2 1
       38 SETTABLE                         R7 R0 R6
       39 FORGLOOP                         R1 2 ; [-34]
       41 GETUPVAL                         R1 1
       42 GETTABLEKS                       R1 R1 K2 ["createElement"]
       44 GETUPVAL                         R2 4
       45 DUPTABLE                         R3 K15 [{["tag"] = "row wrap auto-y size-full-0 gap-medium padding-medium"}]
       46 MOVE                             R4 R0
       47 CALL                             R1 3 -1
       48 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["MaterialFramework"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R3 K9 ["View"]
       21 GETTABLEKS                       R5 R3 K10 ["Text"]
       23 GETIMPORT                        R6 K6 [require]
       25 GETTABLEKS                       R7 R0 K11 ["Enums"]
       27 CALL                             R6 1 1
       28 GETIMPORT                        R7 K6 [require]
       30 GETTABLEKS                       R8 R0 K12 ["Components"]
       32 GETTABLEKS                       R8 R8 K13 ["MaterialPreview"]
       34 CALL                             R7 1 1
       35 GETIMPORT                        R8 K6 [require]
       37 GETTABLEKS                       R9 R0 K14 ["Util"]
       39 GETTABLEKS                       R9 R9 K15 ["getMaterialColor"]
       41 CALL                             R8 1 1
       42 GETTABLEKS                       R9 R6 K16 ["MaterialPreviewGeometryType"]
       44 NEWTABLE                         R10 0 16
       46 GETIMPORT                        R11 K20 [Enum.Material.Grass]
       48 GETIMPORT                        R12 K22 [Enum.Material.LeafyGrass]
       50 GETIMPORT                        R13 K24 [Enum.Material.Ground]
       52 GETIMPORT                        R14 K26 [Enum.Material.Mud]
       54 GETIMPORT                        R15 K28 [Enum.Material.Rock]
       56 GETIMPORT                        R16 K30 [Enum.Material.Slate]
       58 GETIMPORT                        R17 K32 [Enum.Material.Basalt]
       60 GETIMPORT                        R18 K34 [Enum.Material.Sand]
       62 GETIMPORT                        R19 K36 [Enum.Material.Sandstone]
       64 GETIMPORT                        R20 K38 [Enum.Material.Limestone]
       66 GETIMPORT                        R21 K40 [Enum.Material.Snow]
       68 GETIMPORT                        R22 K42 [Enum.Material.Glacier]
       70 GETIMPORT                        R23 K44 [Enum.Material.Ice]
       72 GETIMPORT                        R24 K46 [Enum.Material.WoodPlanks]
       74 GETIMPORT                        R25 K48 [Enum.Material.Brick]
       76 GETIMPORT                        R26 K50 [Enum.Material.Metal]
       78 SETLIST                          R10 R11 16 [1]
       80 DUPCLOSURE                       R11 K51 [PROTO_0]
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R5
       86 DUPCLOSURE                       R12 K52 [PROTO_1]
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R11
       90 CAPTURE                          VAL R8
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R4
       93 NEWTABLE                         R13 0 4
       95 GETTABLEKS                       R14 R9 K53 ["Cube"]
       97 GETTABLEKS                       R15 R9 K54 ["CubeCornerOn"]
       99 GETTABLEKS                       R16 R9 K55 ["Sphere"]
      101 GETTABLEKS                       R17 R9 K56 ["Plane"]
      103 SETLIST                          R13 R14 4 [1]
      105 DUPCLOSURE                       R14 K57 [PROTO_2]
      106 CAPTURE                          VAL R13
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R8
      110 CAPTURE                          VAL R4
      111 DUPTABLE                         R15 K61 [{["summary"] = "MaterialPreview - a DevFramework-free ViewportFrame material preview.", ["stories"]}]
      112 DUPTABLE                         R16 K64 [{"Gallery", "Geometries"}]
      113 DUPTABLE                         R17 K67 [{["name"] = "Gallery", ["story"]}]
      114 DUPCLOSURE                       R18 K68 [PROTO_3]
      115 CAPTURE                          VAL R2
      116 CAPTURE                          VAL R12
      117 SETTABLEKS                       R18 R17 K66 ["story"]
      119 SETTABLEKS                       R17 R16 K62 ["Gallery"]
      121 DUPTABLE                         R17 K69 [{["name"] = "Geometries", ["story"]}]
      122 DUPCLOSURE                       R18 K70 [PROTO_4]
      123 CAPTURE                          VAL R2
      124 CAPTURE                          VAL R14
      125 SETTABLEKS                       R18 R17 K66 ["story"]
      127 SETTABLEKS                       R17 R16 K63 ["Geometries"]
      129 SETTABLEKS                       R16 R15 K60 ["stories"]
      131 RETURN                           R15 1
