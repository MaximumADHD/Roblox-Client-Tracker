PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["ColumnIndex"]
        2 LOADN                            R2 1
        3 JUMPIFNOTLT                      R2 R1 ; [+20]
        5 GETTABLEKS                       R1 R0 K1 ["Row"]
        7 GETTABLEKS                       R1 R1 K2 ["depth"]
        9 LOADN                            R2 0
       10 JUMPIFNOTLT                      R2 R1 ; [+13]
       12 GETUPVAL                         R1 0
       13 MOVE                             R2 R0
       14 DUPTABLE                         R3 K3 [{"Row"}]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R5 R0 K1 ["Row"]
       18 DUPTABLE                         R6 K5 [{["depth"] = 0}]
       19 CALL                             R4 2 1
       20 SETTABLEKS                       R4 R3 K1 ["Row"]
       22 CALL                             R1 2 1
       23 MOVE                             R0 R1
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K6 ["createElement"]
       27 GETUPVAL                         R2 2
       28 MOVE                             R3 R0
       29 CALL                             R1 2 -1
       30 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["ReachStatus"]
        3 CALL                             R2 1 1
        4 JUMPIFNOT                        R2 ; [+3]
        5 GETTABLEKS                       R3 R2 K1 ["label"]
        7 RETURN                           R3 1
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 GETTABLEKS                       R5 R0 K2 ["Audiences"]
       12 JUMPIFEQKNIL                     R5 ; [+18]
       14 GETTABLEKS                       R5 R0 K2 ["Audiences"]
       16 GETUPVAL                         R6 1
       17 MOVE                             R7 R5
       18 CALL                             R6 1 1
       19 NOT                              R3 R6
       20 MOVE                             R6 R3
       21 JUMPIFNOT                        R6 ; [+7]
       22 GETUPVAL                         R7 2
       23 MOVE                             R8 R5
       24 GETUPVAL                         R9 3
       25 GETTABLEKS                       R9 R9 K3 ["Public"]
       27 CALL                             R7 2 1
       28 NOT                              R6 R7
       29 MOVE                             R4 R6
       30 JUMP                             ; [+8]
       31 GETTABLEKS                       R5 R0 K4 ["PrivacyType"]
       33 JUMPIFEQKS                       R5 K3 ["Public"] ; [+2]
       35 LOADB                            R3 0 +1
       36 LOADB                            R3 1
       37 GETTABLEKS                       R4 R0 K5 ["IsFriendsOnly"]
       39 JUMPIF                           R3 ; [+6]
       40 LOADK                            R7 K6 ["Plugin"]
       41 LOADK                            R8 K7 ["PrivacyType.Private"]
       42 NAMECALL                         R5 R1 K8 ["getText"]
       44 CALL                             R5 3 -1
       45 RETURN                           R5 -1
       46 GETTABLEKS                       R6 R0 K9 ["ContentMaturity"]
       48 JUMPIFEQKS                       R6 K10 ["unrated"] ; [+2]
       50 LOADB                            R5 0 +1
       51 LOADB                            R5 1
       52 GETTABLEKS                       R6 R0 K11 ["IsSequestered"]
       54 JUMPIFNOT                        R3 ; [+8]
       55 JUMPIF                           R5 ; [+1]
       56 JUMPIFNOT                        R6 ; [+6]
       57 LOADK                            R9 K6 ["Plugin"]
       58 LOADK                            R10 K12 ["PrivacyType.Unplayable"]
       59 NAMECALL                         R7 R1 K8 ["getText"]
       61 CALL                             R7 3 -1
       62 RETURN                           R7 -1
       63 JUMPIFNOT                        R3 ; [+9]
       64 GETTABLEKS                       R7 R0 K13 ["IsDiscoveryBlocked"]
       66 JUMPIFNOT                        R7 ; [+6]
       67 LOADK                            R9 K6 ["Plugin"]
       68 LOADK                            R10 K14 ["PrivacyType.NeedsAttention"]
       69 NAMECALL                         R7 R1 K8 ["getText"]
       71 CALL                             R7 3 -1
       72 RETURN                           R7 -1
       73 GETTABLEKS                       R7 R0 K15 ["AgeRecommendation"]
       75 MOVE                             R8 R3
       76 JUMPIFNOT                        R8 ; [+8]
       77 NOT                              R8 R5
       78 JUMPIFNOT                        R8 ; [+6]
       79 GETTABLEKS                       R9 R0 K16 ["CoreContentSelectStatus"]
       81 JUMPIFEQKS                       R9 K17 ["Eligible"] ; [+2]
       83 LOADB                            R8 0 +1
       84 LOADB                            R8 1
       85 MOVE                             R9 R8
       86 JUMPIFNOT                        R9 ; [+13]
       87 LOADB                            R9 0
       88 GETTABLEKS                       R10 R0 K18 ["CoreContentReasons"]
       90 JUMPIFEQKNIL                     R10 ; [+9]
       92 GETTABLEKS                       R11 R0 K18 ["CoreContentReasons"]
       94 LENGTH                           R10 R11
       95 LOADN                            R11 0
       96 JUMPIFLT                         R11 R10 ; [+2]
       98 LOADB                            R9 0 +1
       99 LOADB                            R9 1
      100 JUMPIFNOT                        R3 ; [+13]
      101 JUMPIFEQKNIL                     R7 ; [+4]
      103 GETUPVAL                         R10 4
      104 JUMPIFNOTLT                      R7 R10 ; [+9]
      106 JUMPIFNOT                        R8 ; [+7]
      107 JUMPIFNOT                        R9 ; [+6]
      108 LOADK                            R12 K6 ["Plugin"]
      109 LOADK                            R13 K14 ["PrivacyType.NeedsAttention"]
      110 NAMECALL                         R10 R1 K8 ["getText"]
      112 CALL                             R10 3 -1
      113 RETURN                           R10 -1
      114 JUMPIFNOT                        R3 ; [+7]
      115 JUMPIFNOT                        R4 ; [+6]
      116 LOADK                            R12 K6 ["Plugin"]
      117 LOADK                            R13 K19 ["PrivacyType.Limited"]
      118 NAMECALL                         R10 R1 K8 ["getText"]
      120 CALL                             R10 3 -1
      121 RETURN                           R10 -1
      122 LOADNIL                          R10
      123 JUMPIFNOT                        R8 ; [+6]
      124 JUMPIFEQKNIL                     R7 ; [+3]
      126 MOVE                             R10 R7
      127 JUMP                             ; [+14]
      128 LOADN                            R10 0
      129 JUMP                             ; [+12]
      130 GETUPVAL                         R12 4
      131 JUMPIFEQKNIL                     R7 ; [+3]
      133 MOVE                             R13 R7
      134 JUMP                             ; [+1]
      135 LOADN                            R13 0
      136 FASTCALL2                        MATH_MAX R12 R13 ; [+3]
      138 GETIMPORT                        R11 K22 [math.max]
      140 CALL                             R11 2 1
      141 MOVE                             R10 R11
      142 LOADNIL                          R11
      143 GETUPVAL                         R12 4
      144 JUMPIFNOTLE                      R12 R10 ; [+8]
      146 GETUPVAL                         R13 4
      147 FASTCALL1                        TOSTRING R13 ; [+2]
      148 GETIMPORT                        R12 K24 [tostring]
      150 CALL                             R12 1 1
      151 MOVE                             R11 R12
      152 JUMP                             ; [+9]
      153 GETUPVAL                         R12 5
      154 JUMPIFNOTLE                      R12 R10 ; [+7]
      156 GETUPVAL                         R13 5
      157 FASTCALL1                        TOSTRING R13 ; [+2]
      158 GETIMPORT                        R12 K24 [tostring]
      160 CALL                             R12 1 1
      161 MOVE                             R11 R12
      162 JUMPIFEQKNIL                     R11 ; [+10]
      164 LOADK                            R14 K6 ["Plugin"]
      165 LOADK                            R15 K25 ["PrivacyType.PublicAgeGated"]
      166 DUPTABLE                         R16 K27 [{"minAge"}]
      167 SETTABLEKS                       R11 R16 K26 ["minAge"]
      169 NAMECALL                         R12 R1 K8 ["getText"]
      171 CALL                             R12 4 -1
      172 RETURN                           R12 -1
      173 LOADK                            R14 K6 ["Plugin"]
      174 LOADK                            R15 K28 ["PrivacyType.PublicAllAges"]
      175 NAMECALL                         R12 R1 K8 ["getText"]
      177 CALL                             R12 3 -1
      178 RETURN                           R12 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Component"]
        6 DUPTABLE                         R2 K7 [{["CornerRadius"] = 8, ["Size"], ["Position"], ["AnchorPoint"]}]
        7 GETIMPORT                        R3 K10 [UDim2.new]
        9 LOADK                            R4 K11 [0.9]
       10 LOADN                            R5 0
       11 LOADN                            R6 0
       12 LOADN                            R7 24
       13 CALL                             R3 4 1
       14 SETTABLEKS                       R3 R2 K4 ["Size"]
       16 GETIMPORT                        R3 K13 [UDim2.fromScale]
       18 LOADN                            R4 0
       19 LOADK                            R5 K14 [0.5]
       20 CALL                             R3 2 1
       21 SETTABLEKS                       R3 R2 K5 ["Position"]
       23 GETIMPORT                        R3 K16 [Vector2.new]
       25 LOADN                            R4 0
       26 LOADK                            R5 K14 [0.5]
       27 CALL                             R3 2 1
       28 SETTABLEKS                       R3 R2 K6 ["AnchorPoint"]
       30 CALL                             R0 2 -1
       31 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Component"]
        6 DUPTABLE                         R2 K7 [{["CornerRadius"] = 8, ["Size"], ["Position"], ["AnchorPoint"]}]
        7 GETIMPORT                        R3 K10 [UDim2.fromOffset]
        9 LOADN                            R4 32
       10 LOADN                            R5 32
       11 CALL                             R3 2 1
       12 SETTABLEKS                       R3 R2 K4 ["Size"]
       14 GETIMPORT                        R3 K12 [UDim2.fromScale]
       16 LOADN                            R4 0
       17 LOADK                            R5 K13 [0.5]
       18 CALL                             R3 2 1
       19 SETTABLEKS                       R3 R2 K5 ["Position"]
       21 GETIMPORT                        R3 K16 [Vector2.new]
       23 LOADN                            R4 0
       24 LOADK                            R5 K13 [0.5]
       25 CALL                             R3 2 1
       26 SETTABLEKS                       R3 R2 K6 ["AnchorPoint"]
       28 CALL                             R0 2 -1
       29 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["View"]
        6 DUPTABLE                         R3 K4 [{["tag"] = "size-full row align-y-center"}]
        7 DUPTABLE                         R4 K6 [{"Name"}]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K0 ["createElement"]
       11 GETUPVAL                         R6 2
       12 DUPTABLE                         R7 K9 [{"name", "isSource"}]
       13 GETTABLEKS                       R8 R0 K10 ["Value"]
       15 SETTABLEKS                       R8 R7 K7 ["name"]
       17 GETTABLEKS                       R8 R0 K11 ["Schema"]
       19 GETTABLEKS                       R8 R8 K12 ["IsSource"]
       21 SETTABLEKS                       R8 R7 K8 ["isSource"]
       23 CALL                             R5 2 1
       24 SETTABLEKS                       R5 R4 K5 ["Name"]
       26 CALL                             R1 3 -1
       27 RETURN                           R1 -1

PROTO_5:
        0 DUPTABLE                         R2 K3 [{"Value", "Schema", "Renderers"}]
        1 SETTABLEKS                       R0 R2 K0 ["Value"]
        3 DUPTABLE                         R3 K7 [{["Type"] = "BranchPlaceName", ["IsSource"]}]
        4 SETTABLEKS                       R1 R3 K6 ["IsSource"]
        6 SETTABLEKS                       R3 R2 K1 ["Schema"]
        8 GETUPVAL                         R3 0
        9 SETTABLEKS                       R3 R2 K2 ["Renderers"]
       11 RETURN                           R2 1

PROTO_6:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R1
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLEKS                       R10 R8 K0 ["Id"]
       10 FASTCALL2K                       ASSERT R10 K1 ; [+4]
       12 LOADK                            R11 K1 ["Child place must have a place ID"]
       13 GETIMPORT                        R9 K3 [assert]
       15 CALL                             R9 2 0
       16 GETTABLEKS                       R9 R8 K0 ["Id"]
       18 SETTABLE                         R8 R2 R9
       19 GETTABLEKS                       R11 R8 K0 ["Id"]
       21 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       23 MOVE                             R10 R3
       24 GETIMPORT                        R9 K6 [table.insert]
       26 CALL                             R9 2 0
       27 FORGLOOP                         R4 2 ; [-20]
       29 GETTABLEKS                       R4 R0 K7 ["PlaceBranches"]
       31 GETUPVAL                         R5 0
       32 CALL                             R5 0 1
       33 JUMPIFNOT                        R5 ; [+5]
       34 JUMPIFNOTEQKNIL                  R4 ; [+24]
       36 GETTABLEKS                       R5 R0 K8 ["BranchInfoUnavailable"]
       38 JUMPIFNOT                        R5 ; [+20]
       39 NEWTABLE                         R5 0 0
       41 MOVE                             R6 R3
       42 LOADNIL                          R7
       43 LOADNIL                          R8
       44 FORGPREP                         R6
       45 DUPTABLE                         R13 K12 [{["id"], ["kind"] = "Plain"}]
       46 SETTABLEKS                       R10 R13 K9 ["id"]
       48 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       50 MOVE                             R12 R5
       51 GETIMPORT                        R11 K6 [table.insert]
       53 CALL                             R11 2 0
       54 FORGLOOP                         R6 2 ; [-10]
       56 MOVE                             R6 R5
       57 MOVE                             R7 R2
       58 RETURN                           R6 2
       59 JUMPIFNOTEQKNIL                  R4 ; [+4]
       61 LOADNIL                          R5
       62 MOVE                             R6 R2
       63 RETURN                           R5 2
       64 GETUPVAL                         R5 1
       65 GETTABLEKS                       R5 R5 K13 ["buildPlaceTree"]
       67 MOVE                             R6 R3
       68 MOVE                             R7 R4
       69 CALL                             R5 2 1
       70 MOVE                             R6 R2
       71 RETURN                           R5 2

PROTO_7:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R2
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETTABLEKS                       R9 R8 K0 ["Id"]
        8 JUMPIFNOT                        R9 ; [+8]
        9 GETTABLEKS                       R11 R8 K0 ["Id"]
       11 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       13 MOVE                             R10 R3
       14 GETIMPORT                        R9 K3 [table.insert]
       16 CALL                             R9 2 0
       17 FORGLOOP                         R4 2 ; [-12]
       19 GETUPVAL                         R4 0
       20 MOVE                             R5 R0
       21 MOVE                             R6 R1
       22 MOVE                             R7 R3
       23 CALL                             R4 3 0
       24 GETUPVAL                         R4 1
       25 MOVE                             R5 R3
       26 LOADK                            R6 K4 ["PlaceIcons_%*"]
       27 MOVE                             R8 R0
       28 NAMECALL                         R6 R6 K5 ["format"]
       30 CALL                             R6 2 1
       31 CALL                             R4 2 0
       32 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R1 K2 [table.create]
        2 LENGTH                           R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R7 0
        9 MOVE                             R9 R6
       10 NAMECALL                         R7 R7 K3 ["getItem"]
       12 CALL                             R7 2 1
       13 JUMPIFNOT                        R7 ; [+8]
       14 GETTABLEKS                       R8 R7 K4 ["ImageUrl"]
       16 JUMPIF                           R8 ; [+6]
       17 GETTABLEKS                       R9 R7 K5 ["NoLoadableImage"]
       19 JUMPIFNOT                        R9 ; [+2]
       20 LOADK                            R8 K6 ["none"]
       21 JUMP                             ; [+1]
       22 LOADK                            R8 K7 [""]
       23 SETTABLE                         R8 R1 R5
       24 FORGLOOP                         R2 2 ; [-17]
       26 GETIMPORT                        R2 K9 [table.concat]
       28 MOVE                             R3 R1
       29 LOADK                            R4 K10 ["|"]
       30 CALL                             R2 2 -1
       31 RETURN                           R2 -1

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["PlaceBranches"]
        2 JUMPIFNOT                        R2 ; [+8]
        3 GETTABLEKS                       R2 R1 K1 ["Id"]
        5 JUMPIFNOT                        R2 ; [+5]
        6 GETTABLEKS                       R3 R0 K0 ["PlaceBranches"]
        8 GETTABLEKS                       R4 R1 K1 ["Id"]
       10 GETTABLE                         R2 R3 R4
       11 JUMPIFNOT                        R2 ; [+10]
       12 GETTABLEKS                       R3 R2 K2 ["name"]
       14 JUMPIFNOT                        R3 ; [+7]
       15 GETTABLEKS                       R3 R2 K2 ["name"]
       17 JUMPIFEQKS                       R3 K3 [""] ; [+4]
       19 GETTABLEKS                       R3 R2 K2 ["name"]
       21 RETURN                           R3 1
       22 GETTABLEKS                       R4 R1 K4 ["Name"]
       24 ORK                              R3 R4 K3 [""]
       25 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["getItem"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+19]
        6 GETTABLEKS                       R2 R1 K1 ["ImageUrl"]
        8 JUMPIFNOT                        R2 ; [+16]
        9 DUPTABLE                         R2 K5 [{["Value"] = "", ["LeftIcon"]}]
       10 DUPTABLE                         R3 K8 [{"Image", "Size"}]
       11 GETTABLEKS                       R4 R1 K1 ["ImageUrl"]
       13 SETTABLEKS                       R4 R3 K6 ["Image"]
       15 GETIMPORT                        R4 K11 [UDim2.fromOffset]
       17 LOADN                            R5 32
       18 LOADN                            R6 32
       19 CALL                             R4 2 1
       20 SETTABLEKS                       R4 R3 K7 ["Size"]
       22 SETTABLEKS                       R3 R2 K4 ["LeftIcon"]
       24 RETURN                           R2 1
       25 JUMPIFNOT                        R1 ; [+15]
       26 GETTABLEKS                       R2 R1 K12 ["NoLoadableImage"]
       28 JUMPIFNOT                        R2 ; [+12]
       29 DUPTABLE                         R2 K5 [{["Value"] = "", ["LeftIcon"]}]
       30 DUPTABLE                         R3 K14 [{["Image"] = "rbxasset://studio_svg_textures/Lua/StartPage/Light/SI-Standard/Placeholder.png", ["Size"]}]
       31 GETIMPORT                        R4 K11 [UDim2.fromOffset]
       33 LOADN                            R5 32
       34 LOADN                            R6 32
       35 CALL                             R4 2 1
       36 SETTABLEKS                       R4 R3 K7 ["Size"]
       38 SETTABLEKS                       R3 R2 K4 ["LeftIcon"]
       40 RETURN                           R2 1
       41 DUPTABLE                         R2 K17 [{["Value"] = "", ["Schema"], ["Renderers"]}]
       42 DUPTABLE                         R3 K20 [{["Type"] = "Placeholder"}]
       43 SETTABLEKS                       R3 R2 K15 ["Schema"]
       45 DUPTABLE                         R3 K21 [{"Placeholder"}]
       46 GETUPVAL                         R4 1
       47 SETTABLEKS                       R4 R3 K19 ["Placeholder"]
       49 SETTABLEKS                       R3 R2 K16 ["Renderers"]
       51 RETURN                           R2 1

PROTO_11:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["IsPlaceholder"]
        6 JUMPIF                           R7 ; [+56]
        7 GETTABLEKS                       R7 R6 K1 ["RootPlaceId"]
        9 GETTABLEKS                       R8 R6 K2 ["Id"]
       11 JUMPIFNOT                        R7 ; [+17]
       12 JUMPIFNOT                        R8 ; [+16]
       13 JUMPIFNOTEQ                      R7 R1 ; [+15]
       15 DUPTABLE                         R9 K6 [{"universeId", "isTeamCreateEnabled", "rootPlaceId"}]
       16 SETTABLEKS                       R8 R9 K3 ["universeId"]
       18 GETTABLEKS                       R11 R6 K7 ["IsTeamCreateEnabled"]
       20 JUMPIFEQKB                       R11 TRUE ; [+2]
       22 LOADB                            R10 0 +1
       23 LOADB                            R10 1
       24 SETTABLEKS                       R10 R9 K4 ["isTeamCreateEnabled"]
       26 SETTABLEKS                       R7 R9 K5 ["rootPlaceId"]
       28 RETURN                           R9 1
       29 GETTABLEKS                       R9 R6 K8 ["Children"]
       31 JUMPIFNOT                        R9 ; [+31]
       32 JUMPIFNOT                        R7 ; [+30]
       33 GETTABLEKS                       R9 R6 K8 ["Children"]
       35 LOADNIL                          R10
       36 LOADNIL                          R11
       37 FORGPREP                         R9
       38 GETTABLEKS                       R14 R13 K2 ["Id"]
       40 JUMPIFNOTEQ                      R14 R1 ; [+20]
       42 GETTABLEKS                       R14 R13 K9 ["UniverseId"]
       44 JUMPIFNOT                        R14 ; [+16]
       45 GETTABLEKS                       R15 R6 K7 ["IsTeamCreateEnabled"]
       47 JUMPIFEQKB                       R15 TRUE ; [+2]
       49 LOADB                            R14 0 +1
       50 LOADB                            R14 1
       51 DUPTABLE                         R15 K6 [{"universeId", "isTeamCreateEnabled", "rootPlaceId"}]
       52 GETTABLEKS                       R16 R13 K9 ["UniverseId"]
       54 SETTABLEKS                       R16 R15 K3 ["universeId"]
       56 SETTABLEKS                       R14 R15 K4 ["isTeamCreateEnabled"]
       58 SETTABLEKS                       R7 R15 K5 ["rootPlaceId"]
       60 RETURN                           R15 1
       61 FORGLOOP                         R9 2 ; [-24]
       63 FORGLOOP                         R2 2 ; [-60]
       65 LOADB                            R3 0
       66 LOADK                            R5 K10 ["PlaceInfo not found for place ID "]
       67 MOVE                             R6 R1
       68 CONCAT                           R4 R5 R6
       69 FASTCALL2                        ASSERT R3 R4 ; [+3]
       71 GETIMPORT                        R2 K12 [assert]
       73 CALL                             R2 2 0
       74 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["onClose"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContextMenuActions"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R3 1
        5 JUMPIFNOT                        R3 ; [+10]
        6 GETTABLEKS                       R3 R0 K1 ["cell"]
        8 GETTABLEKS                       R3 R3 K2 ["_allowedActions"]
       10 JUMPIFNOT                        R3 ; [+5]
       11 GETTABLEKS                       R2 R0 K1 ["cell"]
       13 GETTABLEKS                       R2 R2 K2 ["_allowedActions"]
       15 JUMP                             ; [+1]
       16 MOVE                             R2 R1
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R4 R0 K1 ["cell"]
       20 MOVE                             R5 R2
       21 JUMPIF                           R5 ; [+2]
       22 NEWTABLE                         R5 0 0
       24 CALL                             R3 2 1
       25 LENGTH                           R5 R3
       26 LOADN                            R6 0
       27 JUMPIFLT                         R6 R5 ; [+2]
       29 LOADB                            R4 0 +1
       30 LOADB                            R4 1
       31 GETUPVAL                         R5 3
       32 NEWCLOSURE                       R6 P0
       33 CAPTURE                          VAL R4
       34 CAPTURE                          VAL R0
       35 NEWTABLE                         R7 0 2
       37 MOVE                             R8 R4
       38 GETTABLEKS                       R9 R0 K3 ["onClose"]
       40 SETLIST                          R7 R8 2 [1]
       42 CALL                             R5 2 0
       43 JUMPIF                           R4 ; [+2]
       44 LOADNIL                          R5
       45 RETURN                           R5 1
       46 GETUPVAL                         R5 4
       47 GETTABLEKS                       R5 R5 K4 ["createElement"]
       49 GETUPVAL                         R6 5
       50 DUPTABLE                         R7 K9 [{"anchorRef", "isOpen", "actions", "onItemActivated", "onClose"}]
       51 GETTABLEKS                       R8 R0 K5 ["anchorRef"]
       53 SETTABLEKS                       R8 R7 K5 ["anchorRef"]
       55 GETTABLEKS                       R8 R0 K6 ["isOpen"]
       57 SETTABLEKS                       R8 R7 K6 ["isOpen"]
       59 SETTABLEKS                       R3 R7 K7 ["actions"]
       61 GETTABLEKS                       R8 R0 K8 ["onItemActivated"]
       63 SETTABLEKS                       R8 R7 K8 ["onItemActivated"]
       65 GETTABLEKS                       R8 R0 K3 ["onClose"]
       67 SETTABLEKS                       R8 R7 K3 ["onClose"]
       69 CALL                             R5 2 -1
       70 RETURN                           R5 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_15:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["current"]
        8 JUMPIFEQ                         R0 R1 ; [+7]
       10 GETUPVAL                         R1 2
       11 SETTABLEKS                       R0 R1 K0 ["current"]
       13 GETUPVAL                         R1 3
       14 DUPCLOSURE                       R2 K1 [PROTO_15]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["signal"]
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 NAMECALL                         R0 R0 K1 ["Connect"]
       15 CALL                             R0 2 1
       16 NEWCLOSURE                       R1 P1
       17 CAPTURE                          VAL R0
       18 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["Cells"]
        8 LOADNIL                          R1
        9 LOADNIL                          R2
       10 FORGPREP                         R0
       11 GETTABLEKS                       R5 R4 K1 ["IsPlaceholder"]
       13 JUMPIF                           R5 ; [+36]
       14 GETTABLEKS                       R5 R4 K2 ["Id"]
       16 JUMPIFNOT                        R5 ; [+33]
       17 GETTABLEKS                       R5 R4 K3 ["RootPlaceId"]
       19 JUMPIFNOT                        R5 ; [+30]
       20 GETTABLEKS                       R5 R4 K4 ["Children"]
       22 JUMPIFNOT                        R5 ; [+27]
       23 GETUPVAL                         R6 2
       24 GETTABLEKS                       R7 R4 K3 ["RootPlaceId"]
       26 GETTABLE                         R5 R6 R7
       27 JUMPIFNOT                        R5 ; [+22]
       28 GETUPVAL                         R6 3
       29 GETTABLEKS                       R6 R6 K5 ["current"]
       31 GETTABLEKS                       R7 R4 K2 ["Id"]
       33 GETTABLE                         R5 R6 R7
       34 JUMPIF                           R5 ; [+15]
       35 GETUPVAL                         R5 3
       36 GETTABLEKS                       R5 R5 K5 ["current"]
       38 GETTABLEKS                       R6 R4 K2 ["Id"]
       40 LOADB                            R7 1
       41 SETTABLE                         R7 R5 R6
       42 GETUPVAL                         R5 4
       43 GETTABLEKS                       R6 R4 K2 ["Id"]
       45 GETTABLEKS                       R7 R4 K3 ["RootPlaceId"]
       47 GETTABLEKS                       R8 R4 K4 ["Children"]
       49 CALL                             R5 3 0
       50 FORGLOOP                         R0 2 ; [-40]
       52 LOADNIL                          R0
       53 RETURN                           R0 1

PROTO_20:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETIMPORT                        R3 K3 [Vector2.new]
        4 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
        6 GETTABLEKS                       R5 R5 K6 ["X"]
        8 DIVK                             R4 R5 K4 [2]
        9 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       11 GETTABLEKS                       R5 R5 K7 ["Y"]
       13 CALL                             R3 2 1
       14 ADD                              R1 R2 R3
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K8 ["current"]
       18 MOVE                             R4 R1
       19 NAMECALL                         R2 R2 K9 ["SetPosition"]
       21 CALL                             R2 2 0
       22 GETUPVAL                         R2 1
       23 GETUPVAL                         R3 2
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_21:
        0 DUPTABLE                         R0 K4 [{"Id", "RootPlaceId", "IsTeamCreateEnabled", "_allowedActions"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K5 ["UniverseId"]
        4 SETTABLEKS                       R1 R0 K0 ["Id"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["Id"]
        9 SETTABLEKS                       R1 R0 K1 ["RootPlaceId"]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K2 ["IsTeamCreateEnabled"]
       14 SETTABLEKS                       R1 R0 K2 ["IsTeamCreateEnabled"]
       16 NEWTABLE                         R1 0 4
       18 LOADK                            R2 K6 ["ConfigurePlace"]
       19 GETUPVAL                         R4 2
       20 JUMPIFNOT                        R4 ; [+2]
       21 LOADK                            R3 K7 ["OpenACopy"]
       22 JUMP                             ; [+1]
       23 LOADK                            R3 K8 [""]
       24 GETUPVAL                         R5 3
       25 JUMPIFNOT                        R5 ; [+2]
       26 LOADK                            R4 K9 ["DisableTeamCreate"]
       27 JUMP                             ; [+1]
       28 LOADK                            R4 K8 [""]
       29 LOADK                            R5 K10 ["SaveAs"]
       30 SETLIST                          R1 R2 4 [1]
       32 SETTABLEKS                       R1 R0 K3 ["_allowedActions"]
       34 GETUPVAL                         R1 4
       35 GETTABLEKS                       R1 R1 K11 ["createElement"]
       37 LOADK                            R2 K12 ["Frame"]
       38 DUPTABLE                         R3 K16 [{["Size"], ["BackgroundTransparency"] = 1}]
       39 GETIMPORT                        R4 K19 [UDim2.fromScale]
       41 LOADN                            R5 1
       42 LOADN                            R6 1
       43 CALL                             R4 2 1
       44 SETTABLEKS                       R4 R3 K13 ["Size"]
       46 DUPTABLE                         R4 K21 [{"Button"}]
       47 GETUPVAL                         R5 4
       48 GETTABLEKS                       R5 R5 K11 ["createElement"]
       50 LOADK                            R6 K22 ["ImageButton"]
       51 NEWTABLE                         R7 8 0
       53 GETIMPORT                        R8 K24 [UDim2.fromOffset]
       55 LOADN                            R9 28
       56 LOADN                            R10 28
       57 CALL                             R8 2 1
       58 SETTABLEKS                       R8 R7 K13 ["Size"]
       60 GETIMPORT                        R8 K27 [Vector2.new]
       62 LOADK                            R9 K28 [0.5]
       63 LOADK                            R10 K28 [0.5]
       64 CALL                             R8 2 1
       65 SETTABLEKS                       R8 R7 K29 ["AnchorPoint"]
       67 GETIMPORT                        R8 K19 [UDim2.fromScale]
       69 LOADK                            R9 K28 [0.5]
       70 LOADK                            R10 K28 [0.5]
       71 CALL                             R8 2 1
       72 SETTABLEKS                       R8 R7 K30 ["Position"]
       74 GETUPVAL                         R8 4
       75 GETTABLEKS                       R8 R8 K31 ["Tag"]
       77 LOADK                            R9 K32 ["X-Corner StartPage-TileBackground StartPage-NoBorder StartPage-KebabIcon"]
       78 SETTABLE                         R9 R7 R8
       79 GETUPVAL                         R8 4
       80 GETTABLEKS                       R8 R8 K33 ["Event"]
       82 GETTABLEKS                       R8 R8 K34 ["Activated"]
       84 NEWCLOSURE                       R9 P0
       85 CAPTURE                          UPVAL U5
       86 CAPTURE                          UPVAL U6
       87 CAPTURE                          VAL R0
       88 SETTABLE                         R9 R7 R8
       89 CALL                             R5 2 1
       90 SETTABLEKS                       R5 R4 K20 ["Button"]
       92 CALL                             R1 3 -1
       93 RETURN                           R1 -1

PROTO_22:
        0 GETTABLEKS                       R5 R0 K0 ["Id"]
        2 FASTCALL2K                       ASSERT R5 K1 ; [+4]
        4 LOADK                            R6 K1 ["Child place must have a place ID"]
        5 GETIMPORT                        R4 K3 [assert]
        7 CALL                             R4 2 0
        8 GETUPVAL                         R5 0
        9 JUMPIFNOT                        R5 ; [+7]
       10 LOADK                            R4 K4 ["Place_%*"]
       11 GETTABLEKS                       R6 R0 K0 ["Id"]
       13 NAMECALL                         R4 R4 K5 ["format"]
       15 CALL                             R4 2 1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 JUMPIFNOT                        R4 ; [+4]
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R6 R0 K0 ["Id"]
       22 SETTABLE                         R6 R5 R4
       23 JUMPIFNOT                        R3 ; [+8]
       24 GETUPVAL                         R6 2
       25 GETTABLEKS                       R7 R0 K0 ["Id"]
       27 FASTCALL2                        TABLE_INSERT R6 R7 ; [+3]
       29 GETIMPORT                        R5 K8 [table.insert]
       31 CALL                             R5 2 0
       32 DUPTABLE                         R5 K21 [{"RowKey", "Icon", "Id", "Name", "Description", "Edited", "Created", "Playability", "Type", "UniverseId", "TeamCreate", "KebabMenu", "children"}]
       33 SETTABLEKS                       R4 R5 K9 ["RowKey"]
       35 JUMPIFNOT                        R3 ; [+5]
       36 GETUPVAL                         R6 3
       37 GETTABLEKS                       R7 R0 K0 ["Id"]
       39 CALL                             R6 1 1
       40 JUMP                             ; [+1]
       41 DUPTABLE                         R6 K24 [{["Value"] = ""}]
       42 SETTABLEKS                       R6 R5 K10 ["Icon"]
       44 DUPTABLE                         R6 K26 [{["Type"] = "PlaceId", ["PlaceId"]}]
       45 GETTABLEKS                       R7 R0 K0 ["Id"]
       47 SETTABLEKS                       R7 R6 K25 ["PlaceId"]
       49 SETTABLEKS                       R6 R5 K0 ["Id"]
       51 SETTABLEKS                       R1 R5 K11 ["Name"]
       53 DUPTABLE                         R6 K27 [{"Value"}]
       54 GETTABLEKS                       R7 R0 K12 ["Description"]
       56 SETTABLEKS                       R7 R6 K22 ["Value"]
       58 SETTABLEKS                       R6 R5 K12 ["Description"]
       60 DUPTABLE                         R6 K27 [{"Value"}]
       61 GETUPVAL                         R8 4
       62 JUMPIFNOT                        R8 ; [+9]
       63 GETTABLEKS                       R8 R0 K28 ["LastViewed"]
       65 JUMPIFNOT                        R8 ; [+6]
       66 GETUPVAL                         R7 5
       67 GETTABLEKS                       R8 R0 K28 ["LastViewed"]
       69 GETUPVAL                         R9 6
       70 CALL                             R7 2 1
       71 JUMP                             ; [+1]
       72 LOADK                            R7 K23 [""]
       73 SETTABLEKS                       R7 R6 K22 ["Value"]
       75 SETTABLEKS                       R6 R5 K13 ["Edited"]
       77 DUPTABLE                         R6 K27 [{"Value"}]
       78 GETUPVAL                         R8 4
       79 JUMPIFNOT                        R8 ; [+6]
       80 GETUPVAL                         R7 5
       81 GETTABLEKS                       R8 R0 K14 ["Created"]
       83 GETUPVAL                         R9 6
       84 CALL                             R7 2 1
       85 JUMP                             ; [+1]
       86 LOADK                            R7 K23 [""]
       87 SETTABLEKS                       R7 R6 K22 ["Value"]
       89 SETTABLEKS                       R6 R5 K14 ["Created"]
       91 DUPTABLE                         R6 K27 [{"Value"}]
       92 GETUPVAL                         R8 4
       93 JUMPIFNOT                        R8 ; [+5]
       94 GETUPVAL                         R7 7
       95 MOVE                             R8 R0
       96 GETUPVAL                         R9 6
       97 CALL                             R7 2 1
       98 JUMP                             ; [+1]
       99 LOADK                            R7 K23 [""]
      100 SETTABLEKS                       R7 R6 K22 ["Value"]
      102 SETTABLEKS                       R6 R5 K15 ["Playability"]
      104 DUPTABLE                         R6 K24 [{["Value"] = ""}]
      105 SETTABLEKS                       R6 R5 K16 ["Type"]
      107 DUPTABLE                         R6 K27 [{"Value"}]
      108 GETTABLEKS                       R7 R0 K17 ["UniverseId"]
      110 SETTABLEKS                       R7 R6 K22 ["Value"]
      112 SETTABLEKS                       R6 R5 K17 ["UniverseId"]
      114 GETUPVAL                         R7 4
      115 JUMPIFNOT                        R7 ; [+16]
      116 DUPTABLE                         R6 K27 [{"Value"}]
      117 GETUPVAL                         R7 6
      118 LOADK                            R9 K29 ["Plugin"]
      119 GETUPVAL                         R11 8
      120 GETTABLEKS                       R11 R11 K30 ["IsTeamCreateEnabled"]
      122 JUMPIFNOT                        R11 ; [+2]
      123 LOADK                            R10 K31 ["Yes"]
      124 JUMP                             ; [+1]
      125 LOADK                            R10 K32 ["No"]
      126 NAMECALL                         R7 R7 K33 ["getText"]
      128 CALL                             R7 3 1
      129 SETTABLEKS                       R7 R6 K22 ["Value"]
      131 JUMP                             ; [+1]
      132 LOADNIL                          R6
      133 SETTABLEKS                       R6 R5 K18 ["TeamCreate"]
      135 GETUPVAL                         R7 4
      136 JUMPIFNOT                        R7 ; [+18]
      137 DUPTABLE                         R6 K36 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      138 DUPTABLE                         R7 K37 [{["Type"] = "KebabMenu"}]
      139 SETTABLEKS                       R7 R6 K34 ["Schema"]
      141 DUPTABLE                         R7 K38 [{"KebabMenu"}]
      142 NEWCLOSURE                       R8 P0
      143 CAPTURE                          VAL R0
      144 CAPTURE                          UPVAL U8
      145 CAPTURE                          UPVAL U9
      146 CAPTURE                          UPVAL U10
      147 CAPTURE                          UPVAL U11
      148 CAPTURE                          UPVAL U12
      149 CAPTURE                          UPVAL U13
      150 SETTABLEKS                       R8 R7 K19 ["KebabMenu"]
      152 SETTABLEKS                       R7 R6 K35 ["Renderers"]
      154 JUMP                             ; [+1]
      155 LOADNIL                          R6
      156 SETTABLEKS                       R6 R5 K19 ["KebabMenu"]
      158 SETTABLEKS                       R2 R5 K20 ["children"]
      160 RETURN                           R5 1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 LOADK                            R1 K1 ["Frame"]
        4 NEWTABLE                         R2 2 0
        6 GETIMPORT                        R3 K4 [UDim2.fromScale]
        8 LOADN                            R4 1
        9 LOADN                            R5 1
       10 CALL                             R3 2 1
       11 SETTABLEKS                       R3 R2 K5 ["Size"]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K6 ["Tag"]
       16 LOADK                            R4 K7 ["X-Transparent X-Middle"]
       17 SETTABLE                         R4 R2 R3
       18 DUPTABLE                         R3 K9 [{"Badge"}]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K0 ["createElement"]
       22 GETUPVAL                         R5 1
       23 DUPTABLE                         R6 K14 [{["label"], ["rightAlignIcon"] = True, ["UniverseId"]}]
       24 GETUPVAL                         R7 2
       25 LOADK                            R9 K15 ["Plugin"]
       26 LOADK                            R10 K16 ["Yes"]
       27 NAMECALL                         R7 R7 K17 ["getText"]
       29 CALL                             R7 3 1
       30 SETTABLEKS                       R7 R6 K10 ["label"]
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K18 ["Id"]
       35 SETTABLEKS                       R7 R6 K13 ["UniverseId"]
       37 CALL                             R4 2 1
       38 SETTABLEKS                       R4 R3 K8 ["Badge"]
       40 CALL                             R0 3 -1
       41 RETURN                           R0 -1

PROTO_24:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETIMPORT                        R3 K3 [Vector2.new]
        4 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
        6 GETTABLEKS                       R5 R5 K6 ["X"]
        8 DIVK                             R4 R5 K4 [2]
        9 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       11 GETTABLEKS                       R5 R5 K7 ["Y"]
       13 CALL                             R3 2 1
       14 ADD                              R1 R2 R3
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K8 ["current"]
       18 MOVE                             R4 R1
       19 NAMECALL                         R2 R2 K9 ["SetPosition"]
       21 CALL                             R2 2 0
       22 GETUPVAL                         R2 1
       23 GETUPVAL                         R3 2
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 LOADK                            R1 K1 ["Frame"]
        4 DUPTABLE                         R2 K5 [{["Size"], ["BackgroundTransparency"] = 1}]
        5 GETIMPORT                        R3 K8 [UDim2.fromScale]
        7 LOADN                            R4 1
        8 LOADN                            R5 1
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K2 ["Size"]
       12 DUPTABLE                         R3 K10 [{"Button"}]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K0 ["createElement"]
       16 LOADK                            R5 K11 ["ImageButton"]
       17 NEWTABLE                         R6 8 0
       19 GETIMPORT                        R7 K13 [UDim2.fromOffset]
       21 LOADN                            R8 28
       22 LOADN                            R9 28
       23 CALL                             R7 2 1
       24 SETTABLEKS                       R7 R6 K2 ["Size"]
       26 GETIMPORT                        R7 K16 [Vector2.new]
       28 LOADK                            R8 K17 [0.5]
       29 LOADK                            R9 K17 [0.5]
       30 CALL                             R7 2 1
       31 SETTABLEKS                       R7 R6 K18 ["AnchorPoint"]
       33 GETIMPORT                        R7 K8 [UDim2.fromScale]
       35 LOADK                            R8 K17 [0.5]
       36 LOADK                            R9 K17 [0.5]
       37 CALL                             R7 2 1
       38 SETTABLEKS                       R7 R6 K19 ["Position"]
       40 GETUPVAL                         R7 0
       41 GETTABLEKS                       R7 R7 K20 ["Tag"]
       43 LOADK                            R8 K21 ["X-Corner StartPage-TileBackground StartPage-NoBorder StartPage-KebabIcon"]
       44 SETTABLE                         R8 R6 R7
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K22 ["Event"]
       48 GETTABLEKS                       R7 R7 K23 ["Activated"]
       50 NEWCLOSURE                       R8 P0
       51 CAPTURE                          UPVAL U1
       52 CAPTURE                          UPVAL U2
       53 CAPTURE                          UPVAL U3
       54 SETTABLE                         R8 R6 R7
       55 CALL                             R4 2 1
       56 SETTABLEKS                       R4 R3 K9 ["Button"]
       58 CALL                             R0 3 -1
       59 RETURN                           R0 -1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 NEWTABLE                         R1 0 0
        4 NEWTABLE                         R2 0 0
        6 NEWTABLE                         R3 0 0
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K0 ["Cells"]
       11 LOADNIL                          R5
       12 LOADNIL                          R6
       13 FORGPREP                         R4
       14 NEWTABLE                         R9 0 0
       16 GETTABLEKS                       R10 R8 K1 ["IsPlaceholder"]
       18 JUMPIF                           R10 ; [+210]
       19 GETTABLEKS                       R10 R8 K2 ["Children"]
       21 JUMPIFNOT                        R10 ; [+207]
       22 NEWCLOSURE                       R10 P0
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R3
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          VAL R8
       32 CAPTURE                          UPVAL U7
       33 CAPTURE                          UPVAL U8
       34 CAPTURE                          UPVAL U9
       35 CAPTURE                          UPVAL U10
       36 CAPTURE                          UPVAL U11
       37 GETUPVAL                         R11 12
       38 MOVE                             R12 R8
       39 GETTABLEKS                       R13 R8 K2 ["Children"]
       41 CALL                             R11 2 2
       42 MOVE                             R13 R0
       43 JUMPIFNOT                        R13 ; [+6]
       44 GETTABLEKS                       R14 R8 K3 ["PlaceBranches"]
       46 JUMPIFNOTEQKNIL                  R14 ; [+2]
       48 LOADB                            R13 0 +1
       49 LOADB                            R13 1
       50 JUMPIFNOTEQKNIL                  R11 ; [+22]
       52 MOVE                             R15 R9
       53 GETUPVAL                         R16 13
       54 GETUPVAL                         R17 14
       55 DUPTABLE                         R18 K5 [{"RowKey"}]
       56 LOADK                            R19 K6 ["Loading_%*"]
       57 GETTABLEKS                       R21 R8 K7 ["RootPlaceId"]
       59 JUMPIF                           R21 ; [+2]
       60 GETTABLEKS                       R21 R8 K8 ["Id"]
       62 NAMECALL                         R19 R19 K9 ["format"]
       64 CALL                             R19 2 1
       65 SETTABLEKS                       R19 R18 K4 ["RowKey"]
       67 CALL                             R16 2 -1
       68 FASTCALL                         TABLE_INSERT ; [+2]
       69 GETIMPORT                        R14 K12 [table.insert]
       71 CALL                             R14 -1 0
       72 JUMP                             ; [+156]
       73 MOVE                             R14 R11
       74 LOADNIL                          R15
       75 LOADNIL                          R16
       76 FORGPREP                         R14
       77 GETTABLEKS                       R20 R18 K13 ["id"]
       79 GETTABLE                         R19 R12 R20
       80 GETTABLEKS                       R21 R19 K15 ["Name"]
       82 ORK                              R20 R21 K14 [""]
       83 GETTABLEKS                       R21 R18 K16 ["kind"]
       85 JUMPIFNOTEQKS                    R21 K17 ["Source"] ; [+77]
       87 NEWTABLE                         R21 0 0
       89 GETTABLEKS                       R22 R18 K18 ["branches"]
       91 LOADNIL                          R23
       92 LOADNIL                          R24
       93 FORGPREP                         R22
       94 GETTABLEKS                       R28 R26 K13 ["id"]
       96 GETTABLE                         R27 R12 R28
       97 MOVE                             R30 R10
       98 MOVE                             R31 R27
       99 GETTABLEKS                       R34 R8 K3 ["PlaceBranches"]
      101 JUMPIFNOT                        R34 ; [+8]
      102 GETTABLEKS                       R34 R27 K8 ["Id"]
      104 JUMPIFNOT                        R34 ; [+5]
      105 GETTABLEKS                       R35 R8 K3 ["PlaceBranches"]
      107 GETTABLEKS                       R36 R27 K8 ["Id"]
      109 GETTABLE                         R34 R35 R36
      110 JUMPIFNOT                        R34 ; [+10]
      111 GETTABLEKS                       R35 R34 K19 ["name"]
      113 JUMPIFNOT                        R35 ; [+7]
      114 GETTABLEKS                       R35 R34 K19 ["name"]
      116 JUMPIFEQKS                       R35 K14 [""] ; [+4]
      118 GETTABLEKS                       R33 R34 K19 ["name"]
      120 JUMP                             ; [+3]
      121 GETTABLEKS                       R35 R27 K15 ["Name"]
      123 ORK                              R33 R35 K14 [""]
      124 DUPTABLE                         R32 K23 [{"Value", "Schema", "Renderers"}]
      125 SETTABLEKS                       R33 R32 K20 ["Value"]
      127 DUPTABLE                         R34 K28 [{["Type"] = "BranchPlaceName", ["IsSource"] = False}]
      128 SETTABLEKS                       R34 R32 K21 ["Schema"]
      130 GETUPVAL                         R34 15
      131 SETTABLEKS                       R34 R32 K22 ["Renderers"]
      133 CALL                             R30 2 1
      134 FASTCALL2                        TABLE_INSERT R21 R30 ; [+4]
      136 MOVE                             R29 R21
      137 GETIMPORT                        R28 K12 [table.insert]
      139 CALL                             R28 2 0
      140 FORGLOOP                         R22 2 ; [-47]
      142 MOVE                             R24 R10
      143 MOVE                             R25 R19
      144 DUPTABLE                         R26 K23 [{"Value", "Schema", "Renderers"}]
      145 SETTABLEKS                       R20 R26 K20 ["Value"]
      147 DUPTABLE                         R27 K30 [{["Type"] = "BranchPlaceName", ["IsSource"] = True}]
      148 SETTABLEKS                       R27 R26 K21 ["Schema"]
      150 GETUPVAL                         R27 15
      151 SETTABLEKS                       R27 R26 K22 ["Renderers"]
      153 MOVE                             R27 R21
      154 MOVE                             R28 R13
      155 CALL                             R24 4 1
      156 FASTCALL2                        TABLE_INSERT R9 R24 ; [+4]
      158 MOVE                             R23 R9
      159 GETIMPORT                        R22 K12 [table.insert]
      161 CALL                             R22 2 0
      162 JUMP                             ; [+64]
      163 GETTABLEKS                       R21 R18 K16 ["kind"]
      165 JUMPIFNOTEQKS                    R21 K31 ["Branch"] ; [+45]
      167 MOVE                             R23 R10
      168 MOVE                             R24 R19
      169 GETTABLEKS                       R27 R8 K3 ["PlaceBranches"]
      171 JUMPIFNOT                        R27 ; [+8]
      172 GETTABLEKS                       R27 R19 K8 ["Id"]
      174 JUMPIFNOT                        R27 ; [+5]
      175 GETTABLEKS                       R28 R8 K3 ["PlaceBranches"]
      177 GETTABLEKS                       R29 R19 K8 ["Id"]
      179 GETTABLE                         R27 R28 R29
      180 JUMPIFNOT                        R27 ; [+10]
      181 GETTABLEKS                       R28 R27 K19 ["name"]
      183 JUMPIFNOT                        R28 ; [+7]
      184 GETTABLEKS                       R28 R27 K19 ["name"]
      186 JUMPIFEQKS                       R28 K14 [""] ; [+4]
      188 GETTABLEKS                       R26 R27 K19 ["name"]
      190 JUMP                             ; [+3]
      191 GETTABLEKS                       R28 R19 K15 ["Name"]
      193 ORK                              R26 R28 K14 [""]
      194 DUPTABLE                         R25 K23 [{"Value", "Schema", "Renderers"}]
      195 SETTABLEKS                       R26 R25 K20 ["Value"]
      197 DUPTABLE                         R27 K28 [{["Type"] = "BranchPlaceName", ["IsSource"] = False}]
      198 SETTABLEKS                       R27 R25 K21 ["Schema"]
      200 GETUPVAL                         R27 15
      201 SETTABLEKS                       R27 R25 K22 ["Renderers"]
      203 CALL                             R23 2 1
      204 FASTCALL2                        TABLE_INSERT R9 R23 ; [+4]
      206 MOVE                             R22 R9
      207 GETIMPORT                        R21 K12 [table.insert]
      209 CALL                             R21 2 0
      210 JUMP                             ; [+16]
      211 MOVE                             R23 R10
      212 MOVE                             R24 R19
      213 DUPTABLE                         R25 K32 [{"Value"}]
      214 GETTABLEKS                       R26 R19 K15 ["Name"]
      216 SETTABLEKS                       R26 R25 K20 ["Value"]
      218 LOADNIL                          R26
      219 MOVE                             R27 R13
      220 CALL                             R23 4 1
      221 FASTCALL2                        TABLE_INSERT R9 R23 ; [+4]
      223 MOVE                             R22 R9
      224 GETIMPORT                        R21 K12 [table.insert]
      226 CALL                             R21 2 0
      227 FORGLOOP                         R14 2 ; [-151]
      229 GETTABLEKS                       R10 R8 K1 ["IsPlaceholder"]
      231 JUMPIFNOT                        R10 ; [+12]
      232 MOVE                             R11 R1
      233 GETUPVAL                         R12 13
      234 GETUPVAL                         R13 14
      235 DUPTABLE                         R14 K34 [{"children"}]
      236 SETTABLEKS                       R9 R14 K33 ["children"]
      238 CALL                             R12 2 -1
      239 FASTCALL                         TABLE_INSERT ; [+2]
      240 GETIMPORT                        R10 K12 [table.insert]
      242 CALL                             R10 -1 0
      243 JUMP                             ; [+206]
      244 DUPTABLE                         R12 K44 [{"Cell", "Icon", "Id", "Name", "Description", "Edited", "Created", "Playability", "Type", "UniverseId", "TeamCreate", "KebabMenu", "children"}]
      245 GETUPVAL                         R14 16
      246 JUMPIF                           R14 ; [+2]
      247 GETUPVAL                         R14 3
      248 JUMPIFNOT                        R14 ; [+2]
      249 MOVE                             R13 R8
      250 JUMP                             ; [+1]
      251 LOADNIL                          R13
      252 SETTABLEKS                       R13 R12 K35 ["Cell"]
      254 GETTABLEKS                       R14 R8 K45 ["ImageUrl"]
      256 JUMPIFNOT                        R14 ; [+16]
      257 DUPTABLE                         R13 K47 [{["Value"] = "", ["LeftIcon"]}]
      258 DUPTABLE                         R14 K50 [{"Image", "Size"}]
      259 GETTABLEKS                       R15 R8 K45 ["ImageUrl"]
      261 SETTABLEKS                       R15 R14 K48 ["Image"]
      263 GETIMPORT                        R15 K53 [UDim2.fromOffset]
      265 LOADN                            R16 32
      266 LOADN                            R17 32
      267 CALL                             R15 2 1
      268 SETTABLEKS                       R15 R14 K49 ["Size"]
      270 SETTABLEKS                       R14 R13 K46 ["LeftIcon"]
      272 JUMP                             ; [+25]
      273 GETTABLEKS                       R14 R8 K54 ["NoLoadableImage"]
      275 JUMPIFNOT                        R14 ; [+12]
      276 DUPTABLE                         R13 K47 [{["Value"] = "", ["LeftIcon"]}]
      277 DUPTABLE                         R14 K56 [{["Image"] = "rbxasset://studio_svg_textures/Lua/StartPage/Light/SI-Standard/Placeholder.png", ["Size"]}]
      278 GETIMPORT                        R15 K53 [UDim2.fromOffset]
      280 LOADN                            R16 32
      281 LOADN                            R17 32
      282 CALL                             R15 2 1
      283 SETTABLEKS                       R15 R14 K49 ["Size"]
      285 SETTABLEKS                       R14 R13 K46 ["LeftIcon"]
      287 JUMP                             ; [+10]
      288 DUPTABLE                         R13 K57 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      289 DUPTABLE                         R14 K59 [{["Type"] = "Placeholder"}]
      290 SETTABLEKS                       R14 R13 K21 ["Schema"]
      292 DUPTABLE                         R14 K60 [{"Placeholder"}]
      293 GETUPVAL                         R15 17
      294 SETTABLEKS                       R15 R14 K58 ["Placeholder"]
      296 SETTABLEKS                       R14 R13 K22 ["Renderers"]
      298 SETTABLEKS                       R13 R12 K36 ["Icon"]
      300 GETTABLEKS                       R14 R8 K7 ["RootPlaceId"]
      302 JUMPIFNOT                        R14 ; [+6]
      303 DUPTABLE                         R13 K62 [{["Type"] = "PlaceId", ["PlaceId"]}]
      304 GETTABLEKS                       R14 R8 K7 ["RootPlaceId"]
      306 SETTABLEKS                       R14 R13 K61 ["PlaceId"]
      308 JUMP                             ; [+10]
      309 GETTABLEKS                       R14 R8 K63 ["FilePath"]
      311 JUMPIFNOT                        R14 ; [+6]
      312 DUPTABLE                         R13 K64 [{["Type"] = "FilePath", ["FilePath"]}]
      313 GETTABLEKS                       R14 R8 K63 ["FilePath"]
      315 SETTABLEKS                       R14 R13 K63 ["FilePath"]
      317 JUMP                             ; [+1]
      318 LOADNIL                          R13
      319 SETTABLEKS                       R13 R12 K8 ["Id"]
      321 DUPTABLE                         R13 K32 [{"Value"}]
      322 GETTABLEKS                       R15 R8 K15 ["Name"]
      324 ORK                              R14 R15 K14 [""]
      325 SETTABLEKS                       R14 R13 K20 ["Value"]
      327 SETTABLEKS                       R13 R12 K15 ["Name"]
      329 DUPTABLE                         R13 K32 [{"Value"}]
      330 GETTABLEKS                       R15 R8 K37 ["Description"]
      332 JUMPIF                           R15 ; [+2]
      333 LOADK                            R14 K14 [""]
      334 JUMP                             ; [+2]
      335 GETTABLEKS                       R14 R8 K37 ["Description"]
      337 SETTABLEKS                       R14 R13 K20 ["Value"]
      339 SETTABLEKS                       R13 R12 K37 ["Description"]
      341 DUPTABLE                         R13 K32 [{"Value"}]
      342 GETTABLEKS                       R15 R8 K65 ["LastViewed"]
      344 JUMPIFNOT                        R15 ; [+6]
      345 GETUPVAL                         R14 4
      346 GETTABLEKS                       R15 R8 K65 ["LastViewed"]
      348 GETUPVAL                         R16 5
      349 CALL                             R14 2 1
      350 JUMP                             ; [+1]
      351 LOADK                            R14 K14 [""]
      352 SETTABLEKS                       R14 R13 K20 ["Value"]
      354 SETTABLEKS                       R13 R12 K38 ["Edited"]
      356 DUPTABLE                         R13 K32 [{"Value"}]
      357 GETUPVAL                         R14 4
      358 GETTABLEKS                       R15 R8 K39 ["Created"]
      360 GETUPVAL                         R16 5
      361 CALL                             R14 2 1
      362 SETTABLEKS                       R14 R13 K20 ["Value"]
      364 SETTABLEKS                       R13 R12 K39 ["Created"]
      366 DUPTABLE                         R13 K32 [{"Value"}]
      367 GETUPVAL                         R14 6
      368 MOVE                             R15 R8
      369 GETUPVAL                         R16 5
      370 CALL                             R14 2 1
      371 SETTABLEKS                       R14 R13 K20 ["Value"]
      373 SETTABLEKS                       R13 R12 K40 ["Playability"]
      375 DUPTABLE                         R13 K32 [{"Value"}]
      376 GETTABLEKS                       R15 R8 K66 ["IsGame"]
      378 JUMPIFNOT                        R15 ; [+2]
      379 LOADK                            R14 K67 ["Experience"]
      380 JUMP                             ; [+1]
      381 LOADK                            R14 K68 ["Place"]
      382 SETTABLEKS                       R14 R13 K20 ["Value"]
      384 SETTABLEKS                       R13 R12 K24 ["Type"]
      386 DUPTABLE                         R13 K32 [{"Value"}]
      387 GETTABLEKS                       R14 R8 K8 ["Id"]
      389 SETTABLEKS                       R14 R13 K20 ["Value"]
      391 SETTABLEKS                       R13 R12 K41 ["UniverseId"]
      393 GETTABLEKS                       R14 R8 K69 ["IsAgeRestrictedCollaboration"]
      395 JUMPIFNOT                        R14 ; [+15]
      396 DUPTABLE                         R13 K57 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      397 DUPTABLE                         R14 K71 [{["Type"] = "CollaborationRestriction"}]
      398 SETTABLEKS                       R14 R13 K21 ["Schema"]
      400 DUPTABLE                         R14 K72 [{"CollaborationRestriction"}]
      401 NEWCLOSURE                       R15 P1
      402 CAPTURE                          UPVAL U9
      403 CAPTURE                          UPVAL U18
      404 CAPTURE                          UPVAL U5
      405 CAPTURE                          VAL R8
      406 SETTABLEKS                       R15 R14 K70 ["CollaborationRestriction"]
      408 SETTABLEKS                       R14 R13 K22 ["Renderers"]
      410 JUMP                             ; [+9]
      411 DUPTABLE                         R13 K32 [{"Value"}]
      412 GETTABLEKS                       R15 R8 K73 ["IsTeamCreateEnabled"]
      414 JUMPIFNOT                        R15 ; [+2]
      415 LOADK                            R14 K74 ["Yes"]
      416 JUMP                             ; [+1]
      417 LOADK                            R14 K75 ["No"]
      418 SETTABLEKS                       R14 R13 K20 ["Value"]
      420 SETTABLEKS                       R13 R12 K42 ["TeamCreate"]
      422 GETUPVAL                         R14 3
      423 JUMPIFNOT                        R14 ; [+15]
      424 DUPTABLE                         R13 K57 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      425 DUPTABLE                         R14 K76 [{["Type"] = "KebabMenu"}]
      426 SETTABLEKS                       R14 R13 K21 ["Schema"]
      428 DUPTABLE                         R14 K77 [{"KebabMenu"}]
      429 NEWCLOSURE                       R15 P2
      430 CAPTURE                          UPVAL U9
      431 CAPTURE                          UPVAL U10
      432 CAPTURE                          UPVAL U11
      433 CAPTURE                          VAL R8
      434 SETTABLEKS                       R15 R14 K43 ["KebabMenu"]
      436 SETTABLEKS                       R14 R13 K22 ["Renderers"]
      438 JUMP                             ; [+1]
      439 LOADNIL                          R13
      440 SETTABLEKS                       R13 R12 K43 ["KebabMenu"]
      442 SETTABLEKS                       R9 R12 K33 ["children"]
      444 FASTCALL2                        TABLE_INSERT R1 R12 ; [+4]
      446 MOVE                             R11 R1
      447 GETIMPORT                        R10 K12 [table.insert]
      449 CALL                             R10 2 0
      450 FORGLOOP                         R4 2 ; [-437]
      452 DUPTABLE                         R4 K81 [{"entries", "placeIdByRowKey", "thumbnailPlaceIds"}]
      453 SETTABLEKS                       R1 R4 K78 ["entries"]
      455 SETTABLEKS                       R2 R4 K79 ["placeIdByRowKey"]
      457 SETTABLEKS                       R3 R4 K80 ["thumbnailPlaceIds"]
      459 RETURN                           R4 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 MOVE                             R4 R0
        4 CALL                             R2 2 -1
        5 CALL                             R1 -1 0
        6 GETUPVAL                         R1 3
        7 CALL                             R1 0 1
        8 JUMPIFNOT                        R1 ; [+50]
        9 MOVE                             R1 R0
       10 LOADNIL                          R2
       11 LOADNIL                          R3
       12 FORGPREP                         R1
       13 JUMPIFNOT                        R5 ; [+43]
       14 FASTCALL1                        TYPE R4 ; [+3]
       15 MOVE                             R7 R4
       16 GETIMPORT                        R6 K1 [type]
       18 CALL                             R6 1 1
       19 JUMPIFNOTEQKS                    R6 K2 ["number"] ; [+37]
       21 GETUPVAL                         R6 4
       22 GETTABLEKS                       R6 R6 K3 ["Cells"]
       24 LOADNIL                          R7
       25 LOADNIL                          R8
       26 FORGPREP                         R6
       27 GETTABLEKS                       R11 R10 K4 ["IsPlaceholder"]
       29 JUMPIF                           R11 ; [+25]
       30 GETTABLEKS                       R11 R10 K5 ["RootPlaceId"]
       32 JUMPIFNOTEQ                      R11 R4 ; [+22]
       34 GETTABLEKS                       R11 R10 K6 ["Id"]
       36 JUMPIFNOT                        R11 ; [+18]
       37 GETTABLEKS                       R11 R10 K7 ["Children"]
       39 JUMPIFNOT                        R11 ; [+15]
       40 GETUPVAL                         R11 5
       41 GETTABLEKS                       R11 R11 K8 ["current"]
       43 GETTABLEKS                       R12 R10 K6 ["Id"]
       45 LOADB                            R13 1
       46 SETTABLE                         R13 R11 R12
       47 GETUPVAL                         R11 6
       48 GETTABLEKS                       R12 R10 K6 ["Id"]
       50 MOVE                             R13 R4
       51 GETTABLEKS                       R14 R10 K7 ["Children"]
       53 CALL                             R11 3 0
       54 JUMP                             ; [+2]
       55 FORGLOOP                         R6 2 ; [-29]
       57 FORGLOOP                         R1 2 ; [-45]
       59 RETURN                           R0 0

PROTO_28:
        0 GETIMPORT                        R1 K1 [next]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 FASTCALL1                        TYPE R1 ; [+3]
        5 MOVE                             R3 R1
        6 GETIMPORT                        R2 K3 [type]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+15]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K5 ["placeIdByRowKey"]
       14 GETTABLE                         R2 R3 R1
       15 JUMPIFNOT                        R2 ; [+2]
       16 MOVE                             R1 R2
       17 JUMP                             ; [+7]
       18 GETIMPORT                        R3 K7 [string.find]
       20 MOVE                             R4 R1
       21 LOADK                            R5 K8 ["^Loading_"]
       22 CALL                             R3 2 1
       23 JUMPIFNOT                        R3 ; [+1]
       24 RETURN                           R0 0
       25 FASTCALL1                        TYPE R1 ; [+3]
       26 MOVE                             R3 R1
       27 GETIMPORT                        R2 K3 [type]
       29 CALL                             R2 1 1
       30 JUMPIFNOTEQKS                    R2 K9 ["number"] ; [+31]
       32 GETUPVAL                         R2 1
       33 GETUPVAL                         R3 2
       34 GETTABLEKS                       R3 R3 K10 ["Cells"]
       36 MOVE                             R4 R1
       37 CALL                             R2 2 1
       38 GETUPVAL                         R3 3
       39 GETUPVAL                         R4 4
       40 NAMECALL                         R4 R4 K11 ["GetUserId"]
       42 CALL                             R4 1 1
       43 GETTABLEKS                       R5 R2 K12 ["universeId"]
       45 MOVE                             R6 R1
       46 GETTABLEKS                       R7 R2 K13 ["rootPlaceId"]
       48 GETUPVAL                         R8 5
       49 GETTABLEKS                       R8 R8 K14 ["showVerifyAge"]
       51 GETUPVAL                         R9 5
       52 GETTABLEKS                       R9 R9 K15 ["showAgeRestricted"]
       54 GETTABLEKS                       R10 R2 K16 ["isTeamCreateEnabled"]
       56 GETUPVAL                         R11 6
       57 GETUPVAL                         R12 7
       58 GETUPVAL                         R13 8
       59 LOADB                            R14 0
       60 CALL                             R3 11 0
       61 RETURN                           R0 0
       62 FASTCALL1                        TYPE R1 ; [+3]
       63 MOVE                             R3 R1
       64 GETIMPORT                        R2 K3 [type]
       66 CALL                             R2 1 1
       67 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+4]
       69 GETUPVAL                         R2 9
       70 MOVE                             R3 R1
       71 CALL                             R2 1 0
       72 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 FASTCALL2K                       ASSERT R2 K0 ; [+5]
        4 MOVE                             R4 R2
        5 LOADK                            R5 K0 ["There must be a column at the index when you are attempting to sort"]
        6 GETIMPORT                        R3 K2 [assert]
        8 CALL                             R3 2 0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["CanDisplayComponentAdjustQuery"]
       12 JUMPIF                           R3 ; [+1]
       13 RETURN                           R0 0
       14 GETTABLEKS                       R3 R2 K4 ["ShouldSort"]
       16 JUMPIF                           R3 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K5 ["DisplayComponentHasAdjustedQuery"]
       21 DUPTABLE                         R4 K8 [{"sortParam", "sortOrder"}]
       22 GETTABLEKS                       R5 R2 K9 ["SortParam"]
       24 SETTABLEKS                       R5 R4 K6 ["sortParam"]
       26 GETIMPORT                        R6 K13 [Enum.SortDirection.Ascending]
       28 JUMPIFNOTEQ                      R1 R6 ; [+3]
       30 LOADK                            R5 K14 ["Desc"]
       31 JUMP                             ; [+1]
       32 LOADK                            R5 K15 ["Asc"]
       33 SETTABLEKS                       R5 R4 K7 ["sortOrder"]
       35 CALL                             R3 1 0
       36 RETURN                           R0 0

PROTO_30:
        0 GETTABLEKS                       R1 R0 K0 ["children"]
        2 JUMPIF                           R1 ; [+2]
        3 NEWTABLE                         R1 0 0
        5 RETURN                           R1 1

PROTO_31:
        0 GETTABLEKS                       R1 R0 K0 ["RowKey"]
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K0 ["RowKey"]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K1 ["Id"]
        8 JUMPIF                           R1 ; [+2]
        9 LOADN                            R1 1
       10 RETURN                           R1 1
       11 GETTABLEKS                       R1 R0 K1 ["Id"]
       13 GETTABLEKS                       R1 R1 K2 ["Type"]
       15 JUMPIFNOTEQKS                    R1 K3 ["PlaceId"] ; [+6]
       17 GETTABLEKS                       R1 R0 K1 ["Id"]
       19 GETTABLEKS                       R1 R1 K3 ["PlaceId"]
       21 RETURN                           R1 1
       22 GETTABLEKS                       R1 R0 K1 ["Id"]
       24 GETTABLEKS                       R1 R1 K4 ["FilePath"]
       26 RETURN                           R1 1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 MOVE                             R4 R1
        4 NAMECALL                         R2 R2 K1 ["SetPosition"]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R3 R0 K2 ["item"]
       10 GETTABLEKS                       R3 R3 K3 ["Cell"]
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 NOT                              R2 R3
        3 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        5 LOADK                            R3 K0 ["ExperiencesTable is deprecated by the new list view"]
        6 GETIMPORT                        R1 K2 [assert]
        8 CALL                             R1 2 0
        9 GETUPVAL                         R1 1
       10 NEWTABLE                         R2 0 0
       12 CALL                             R1 1 2
       13 GETUPVAL                         R3 2
       14 NAMECALL                         R3 R3 K3 ["use"]
       16 CALL                             R3 1 1
       17 GETUPVAL                         R4 1
       18 LOADNIL                          R5
       19 CALL                             R4 1 2
       20 JUMPIFNOTEQKNIL                  R4 ; [+2]
       22 LOADB                            R6 0 +1
       23 LOADB                            R6 1
       24 GETUPVAL                         R7 3
       25 GETTABLEKS                       R7 R7 K4 ["useRef"]
       27 LOADNIL                          R8
       28 CALL                             R7 1 1
       29 LOADNIL                          R8
       30 LOADNIL                          R9
       31 GETUPVAL                         R10 4
       32 JUMPIF                           R10 ; [+2]
       33 GETUPVAL                         R10 5
       34 JUMPIFNOT                        R10 ; [+17]
       35 GETUPVAL                         R10 6
       36 GETIMPORT                        R11 K7 [Vector2.zero]
       38 CALL                             R10 1 1
       39 MOVE                             R8 R10
       40 GETUPVAL                         R10 3
       41 GETTABLEKS                       R10 R10 K8 ["useCallback"]
       43 NEWCLOSURE                       R11 P0
       44 CAPTURE                          VAL R5
       45 NEWTABLE                         R12 0 1
       47 MOVE                             R13 R5
       48 SETLIST                          R12 R13 1 [1]
       50 CALL                             R10 2 1
       51 MOVE                             R9 R10
       52 GETUPVAL                         R10 1
       53 LOADN                            R11 0
       54 CALL                             R10 1 2
       55 GETUPVAL                         R12 3
       56 GETTABLEKS                       R12 R12 K4 ["useRef"]
       58 NEWTABLE                         R13 0 0
       60 CALL                             R12 1 1
       61 GETUPVAL                         R13 3
       62 GETTABLEKS                       R13 R13 K4 ["useRef"]
       64 LOADK                            R14 K9 [""]
       65 CALL                             R13 1 1
       66 GETUPVAL                         R14 7
       67 NEWCLOSURE                       R15 P1
       68 CAPTURE                          UPVAL U8
       69 CAPTURE                          UPVAL U9
       70 CAPTURE                          UPVAL U10
       71 CAPTURE                          VAL R12
       72 CAPTURE                          VAL R13
       73 CAPTURE                          VAL R11
       74 NEWTABLE                         R16 0 0
       76 CALL                             R14 2 0
       77 GETUPVAL                         R14 3
       78 GETTABLEKS                       R14 R14 K4 ["useRef"]
       80 NEWTABLE                         R15 0 0
       82 CALL                             R14 1 1
       83 GETUPVAL                         R15 7
       84 NEWCLOSURE                       R16 P2
       85 CAPTURE                          UPVAL U8
       86 CAPTURE                          VAL R0
       87 CAPTURE                          VAL R1
       88 CAPTURE                          VAL R14
       89 CAPTURE                          UPVAL U11
       90 NEWTABLE                         R17 0 2
       92 GETTABLEKS                       R18 R0 K10 ["Cells"]
       94 MOVE                             R19 R1
       95 SETLIST                          R17 R18 2 [1]
       97 CALL                             R15 2 0
       98 GETUPVAL                         R15 12
       99 NEWCLOSURE                       R16 P3
      100 CAPTURE                          UPVAL U8
      101 CAPTURE                          VAL R0
      102 CAPTURE                          UPVAL U13
      103 CAPTURE                          UPVAL U5
      104 CAPTURE                          UPVAL U14
      105 CAPTURE                          VAL R3
      106 CAPTURE                          UPVAL U15
      107 CAPTURE                          UPVAL U16
      108 CAPTURE                          UPVAL U17
      109 CAPTURE                          UPVAL U3
      110 CAPTURE                          REF R8
      111 CAPTURE                          VAL R5
      112 CAPTURE                          UPVAL U18
      113 CAPTURE                          UPVAL U19
      114 CAPTURE                          UPVAL U20
      115 CAPTURE                          UPVAL U21
      116 CAPTURE                          UPVAL U4
      117 CAPTURE                          UPVAL U22
      118 CAPTURE                          UPVAL U23
      119 NEWTABLE                         R17 0 2
      121 GETTABLEKS                       R18 R0 K10 ["Cells"]
      123 MOVE                             R19 R10
      124 SETLIST                          R17 R18 2 [1]
      126 CALL                             R15 2 1
      127 GETTABLEKS                       R16 R15 K11 ["entries"]
      129 GETTABLEKS                       R17 R15 K12 ["thumbnailPlaceIds"]
      131 SETTABLEKS                       R17 R12 K13 ["current"]
      133 GETUPVAL                         R17 10
      134 GETTABLEKS                       R18 R15 K12 ["thumbnailPlaceIds"]
      136 CALL                             R17 1 1
      137 SETTABLEKS                       R17 R13 K13 ["current"]
      139 LOADNIL                          R17
      140 GETTABLEKS                       R18 R0 K14 ["CanDisplayComponentAdjustQuery"]
      142 JUMPIFNOT                        R18 ; [+11]
      143 GETTABLEKS                       R18 R0 K15 ["Query"]
      145 GETTABLEKS                       R18 R18 K16 ["sortOrder"]
      147 JUMPIFNOTEQKS                    R18 K17 ["Asc"] ; [+4]
      149 GETIMPORT                        R17 K21 [Enum.SortDirection.Descending]
      151 JUMP                             ; [+2]
      152 GETIMPORT                        R17 K23 [Enum.SortDirection.Ascending]
      154 GETUPVAL                         R18 24
      155 GETUPVAL                         R19 25
      156 CALL                             R18 1 1
      157 GETUPVAL                         R19 26
      158 GETTABLEKS                       R19 R19 K24 ["getDialogManager"]
      160 CALL                             R19 0 1
      161 GETUPVAL                         R20 26
      162 GETTABLEKS                       R20 R20 K25 ["getActionsBridge"]
      164 CALL                             R20 0 1
      165 GETUPVAL                         R21 3
      166 GETTABLEKS                       R21 R21 K26 ["createElement"]
      168 LOADK                            R22 K27 ["Frame"]
      169 NEWTABLE                         R23 1 0
      171 GETUPVAL                         R24 3
      172 GETTABLEKS                       R24 R24 K28 ["Tag"]
      174 LOADK                            R25 K29 ["X-Transparent StartPage-TablePadding X-Fill data-testid=--start-page-ExperiencesTable"]
      175 SETTABLE                         R25 R23 R24
      176 DUPTABLE                         R24 K32 [{"Table", "Menu"}]
      177 GETUPVAL                         R25 3
      178 GETTABLEKS                       R25 R25 K26 ["createElement"]
      180 GETUPVAL                         R26 27
      181 NEWTABLE                         R27 32 0
      183 GETUPVAL                         R28 28
      184 SETTABLEKS                       R28 R27 K33 ["Columns"]
      186 GETUPVAL                         R29 8
      187 CALL                             R29 0 1
      188 JUMPIFNOT                        R29 ; [+2]
      189 GETUPVAL                         R28 29
      190 JUMP                             ; [+1]
      191 LOADNIL                          R28
      192 SETTABLEKS                       R28 R27 K34 ["CellComponent"]
      194 NEWCLOSURE                       R28 P4
      195 CAPTURE                          VAL R2
      196 CAPTURE                          UPVAL U19
      197 CAPTURE                          VAL R1
      198 CAPTURE                          UPVAL U8
      199 CAPTURE                          VAL R0
      200 CAPTURE                          VAL R14
      201 CAPTURE                          UPVAL U11
      202 SETTABLEKS                       R28 R27 K35 ["OnExpansionChange"]
      204 NEWTABLE                         R28 0 0
      206 SETTABLEKS                       R28 R27 K36 ["Selection"]
      208 NEWCLOSURE                       R28 P5
      209 CAPTURE                          VAL R15
      210 CAPTURE                          UPVAL U30
      211 CAPTURE                          VAL R0
      212 CAPTURE                          UPVAL U31
      213 CAPTURE                          UPVAL U32
      214 CAPTURE                          VAL R18
      215 CAPTURE                          VAL R20
      216 CAPTURE                          VAL R19
      217 CAPTURE                          VAL R3
      218 CAPTURE                          UPVAL U33
      219 SETTABLEKS                       R28 R27 K37 ["OnSelectionChange"]
      221 SETTABLEKS                       R1 R27 K38 ["Expansion"]
      223 SETTABLEKS                       R16 R27 K39 ["RootItems"]
      225 SETTABLEKS                       R17 R27 K40 ["SortOrder"]
      227 GETTABLEKS                       R29 R0 K14 ["CanDisplayComponentAdjustQuery"]
      229 JUMPIFNOT                        R29 ; [+7]
      230 GETUPVAL                         R29 34
      231 GETTABLEKS                       R30 R0 K15 ["Query"]
      233 GETTABLEKS                       R30 R30 K41 ["sortParam"]
      235 GETTABLE                         R28 R29 R30
      236 JUMP                             ; [+1]
      237 LOADNIL                          R28
      238 SETTABLEKS                       R28 R27 K42 ["SortIndex"]
      240 NEWCLOSURE                       R28 P6
      241 CAPTURE                          UPVAL U28
      242 CAPTURE                          VAL R0
      243 SETTABLEKS                       R28 R27 K43 ["OnSortChange"]
      245 LOADN                            R28 53
      246 SETTABLEKS                       R28 R27 K44 ["RowHeight"]
      248 LOADB                            R28 1
      249 SETTABLEKS                       R28 R27 K45 ["UseDeficit"]
      251 DUPCLOSURE                       R28 K46 [PROTO_30]
      252 SETTABLEKS                       R28 R27 K47 ["GetChildren"]
      254 DUPCLOSURE                       R28 K48 [PROTO_31]
      255 SETTABLEKS                       R28 R27 K49 ["GetItemId"]
      257 GETTABLEKS                       R28 R0 K50 ["OnLoadRange"]
      259 SETTABLEKS                       R28 R27 K50 ["OnLoadRange"]
      261 LOADB                            R28 1
      262 SETTABLEKS                       R28 R27 K51 ["Scroll"]
      264 DUPTABLE                         R28 K53 [{"CanvasSize"}]
      265 GETTABLEKS                       R29 R0 K52 ["CanvasSize"]
      267 SETTABLEKS                       R29 R28 K52 ["CanvasSize"]
      269 SETTABLEKS                       R28 R27 K54 ["ScrollProps"]
      271 GETUPVAL                         R29 4
      272 JUMPIFNOT                        R29 ; [+4]
      273 NEWCLOSURE                       R28 P9
      274 CAPTURE                          REF R8
      275 CAPTURE                          VAL R5
      276 JUMP                             ; [+1]
      277 LOADNIL                          R28
      278 SETTABLEKS                       R28 R27 K55 ["RightClick"]
      280 LOADK                            R28 K56 ["modern"]
      281 SETTABLEKS                       R28 R27 K57 ["Variant"]
      283 GETUPVAL                         R28 3
      284 GETTABLEKS                       R28 R28 K28 ["Tag"]
      286 LOADK                            R29 K58 ["X-Fill"]
      287 SETTABLE                         R29 R27 R28
      288 GETUPVAL                         R29 4
      289 JUMPIF                           R29 ; [+2]
      290 GETUPVAL                         R29 5
      291 JUMPIFNOT                        R29 ; [+2]
      292 MOVE                             R28 R7
      293 JUMP                             ; [+1]
      294 LOADNIL                          R28
      295 SETTABLEKS                       R28 R27 K59 ["ref"]
      297 GETUPVAL                         R29 4
      298 JUMPIF                           R29 ; [+2]
      299 GETUPVAL                         R29 5
      300 JUMPIFNOT                        R29 ; [+2]
      301 MOVE                             R28 R6
      302 JUMP                             ; [+1]
      303 LOADNIL                          R28
      304 SETTABLEKS                       R28 R27 K60 ["DisableHover"]
      306 CALL                             R25 2 1
      307 SETTABLEKS                       R25 R24 K30 ["Table"]
      309 JUMPIFNOT                        R6 ; [+20]
      310 GETUPVAL                         R26 35
      311 JUMPIFEQKNIL                     R26 ; [+18]
      313 GETUPVAL                         R25 3
      314 GETTABLEKS                       R25 R25 K26 ["createElement"]
      316 GETUPVAL                         R26 36
      317 DUPTABLE                         R27 K66 [{"anchorRef", "isOpen", "cell", "onItemActivated", "onClose"}]
      318 SETTABLEKS                       R8 R27 K61 ["anchorRef"]
      320 SETTABLEKS                       R6 R27 K62 ["isOpen"]
      322 SETTABLEKS                       R4 R27 K63 ["cell"]
      324 SETTABLEKS                       R9 R27 K64 ["onItemActivated"]
      326 SETTABLEKS                       R9 R27 K65 ["onClose"]
      328 CALL                             R25 2 1
      329 JUMP                             ; [+1]
      330 LOADNIL                          R25
      331 SETTABLEKS                       R25 R24 K31 ["Menu"]
      333 CALL                             R21 3 -1
      334 CLOSEUPVALS                      R8
      335 RETURN                           R21 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["useState"]
       16 GETTABLEKS                       R3 R1 K9 ["useMemo"]
       18 GETTABLEKS                       R4 R1 K10 ["useEffect"]
       20 GETIMPORT                        R5 K5 [require]
       22 GETTABLEKS                       R6 R0 K6 ["Packages"]
       24 GETTABLEKS                       R6 R6 K11 ["Framework"]
       26 CALL                             R5 1 1
       27 GETTABLEKS                       R6 R5 K12 ["ContextServices"]
       29 GETTABLEKS                       R6 R6 K13 ["Localization"]
       31 GETIMPORT                        R7 K5 [require]
       33 GETTABLEKS                       R8 R0 K6 ["Packages"]
       35 GETTABLEKS                       R8 R8 K14 ["Dash"]
       37 CALL                             R7 1 1
       38 GETTABLEKS                       R8 R7 K15 ["join"]
       40 GETIMPORT                        R9 K5 [require]
       42 GETTABLEKS                       R10 R0 K16 ["Src"]
       44 GETTABLEKS                       R10 R10 K17 ["Util"]
       46 GETTABLEKS                       R10 R10 K18 ["Services"]
       48 CALL                             R9 1 1
       49 GETIMPORT                        R10 K5 [require]
       51 GETTABLEKS                       R11 R0 K16 ["Src"]
       53 GETTABLEKS                       R11 R11 K17 ["Util"]
       55 GETTABLEKS                       R11 R11 K19 ["openLocalFile"]
       57 CALL                             R10 1 1
       58 GETIMPORT                        R11 K5 [require]
       60 GETTABLEKS                       R12 R0 K16 ["Src"]
       62 GETTABLEKS                       R12 R12 K17 ["Util"]
       64 GETTABLEKS                       R12 R12 K20 ["Foundation"]
       66 CALL                             R11 1 1
       67 GETIMPORT                        R12 K5 [require]
       69 GETTABLEKS                       R13 R0 K16 ["Src"]
       71 GETTABLEKS                       R13 R13 K21 ["SharedFlags"]
       73 GETTABLEKS                       R13 R13 K22 ["getFFlagLuaStartPageTableContextMenu"]
       75 CALL                             R12 1 1
       76 CALL                             R12 0 1
       77 GETIMPORT                        R13 K5 [require]
       79 GETTABLEKS                       R14 R0 K16 ["Src"]
       81 GETTABLEKS                       R14 R14 K21 ["SharedFlags"]
       83 GETTABLEKS                       R14 R14 K23 ["getFFlagLuaStartPageAddKebabMenuToListView"]
       85 CALL                             R13 1 1
       86 CALL                             R13 0 1
       87 GETIMPORT                        R14 K5 [require]
       89 GETTABLEKS                       R15 R0 K16 ["Src"]
       91 GETTABLEKS                       R15 R15 K21 ["SharedFlags"]
       93 GETTABLEKS                       R15 R15 K24 ["getFFlagLuaStartPageOpenACopy"]
       95 CALL                             R14 1 1
       96 CALL                             R14 0 1
       97 GETIMPORT                        R15 K5 [require]
       99 GETTABLEKS                       R16 R0 K16 ["Src"]
      101 GETTABLEKS                       R16 R16 K21 ["SharedFlags"]
      103 GETTABLEKS                       R16 R16 K25 ["getFFlagLuaStartPageNewListView"]
      105 CALL                             R15 1 1
      106 GETIMPORT                        R16 K5 [require]
      108 GETTABLEKS                       R17 R0 K16 ["Src"]
      110 GETTABLEKS                       R17 R17 K21 ["SharedFlags"]
      112 GETTABLEKS                       R17 R17 K26 ["getFFlagStartPageAllowDisableTeamCreate"]
      114 CALL                             R16 1 1
      115 CALL                             R16 0 1
      116 GETIMPORT                        R17 K5 [require]
      118 GETTABLEKS                       R18 R0 K16 ["Src"]
      120 GETTABLEKS                       R18 R18 K27 ["Constants"]
      122 GETTABLEKS                       R18 R18 K28 ["Audience"]
      124 CALL                             R17 1 1
      125 GETIMPORT                        R18 K5 [require]
      127 GETTABLEKS                       R19 R0 K16 ["Src"]
      129 GETTABLEKS                       R19 R19 K17 ["Util"]
      131 GETTABLEKS                       R19 R19 K29 ["AudienceUtils"]
      133 CALL                             R18 1 1
      134 GETTABLEKS                       R19 R18 K30 ["audienceIsPrivate"]
      136 GETTABLEKS                       R20 R18 K31 ["audienceIncludes"]
      138 GETIMPORT                        R21 K5 [require]
      140 GETTABLEKS                       R22 R0 K16 ["Src"]
      142 GETTABLEKS                       R22 R22 K32 ["Contexts"]
      144 GETTABLEKS                       R22 R22 K33 ["ContextMenuActions"]
      146 CALL                             R21 1 1
      147 GETIMPORT                        R22 K5 [require]
      149 GETTABLEKS                       R23 R0 K16 ["Src"]
      151 GETTABLEKS                       R23 R23 K34 ["Hooks"]
      153 GETTABLEKS                       R23 R23 K35 ["useCellContextActions"]
      155 CALL                             R22 1 1
      156 GETTABLEKS                       R23 R9 K36 ["StudioService"]
      158 GETIMPORT                        R24 K5 [require]
      160 GETTABLEKS                       R25 R0 K16 ["Src"]
      162 GETTABLEKS                       R25 R25 K37 ["Network"]
      164 GETTABLEKS                       R25 R25 K38 ["DiscoverCreatorEligibilityAndCheckTCAndOpenPlace"]
      166 CALL                             R24 1 1
      167 GETTABLEKS                       R25 R1 K39 ["useContext"]
      169 GETIMPORT                        R26 K5 [require]
      171 GETTABLEKS                       R27 R0 K16 ["Src"]
      173 GETTABLEKS                       R27 R27 K17 ["Util"]
      175 GETTABLEKS                       R27 R27 K40 ["Dialogs"]
      177 CALL                             R26 1 1
      178 GETIMPORT                        R27 K5 [require]
      180 GETTABLEKS                       R28 R0 K16 ["Src"]
      182 GETTABLEKS                       R28 R28 K41 ["Types"]
      184 CALL                             R27 1 1
      185 GETTABLEKS                       R28 R5 K42 ["UI"]
      187 GETTABLEKS                       R29 R28 K43 ["TreeTable"]
      189 GETTABLEKS                       R30 R28 K44 ["TreeTableCell"]
      191 DUPCLOSURE                       R31 K45 [PROTO_0]
      192 CAPTURE                          VAL R8
      193 CAPTURE                          VAL R1
      194 CAPTURE                          VAL R30
      195 GETIMPORT                        R32 K5 [require]
      197 GETTABLEKS                       R33 R0 K16 ["Src"]
      199 GETTABLEKS                       R33 R33 K46 ["Components"]
      201 GETTABLEKS                       R33 R33 K47 ["Shimmer"]
      203 CALL                             R32 1 1
      204 GETIMPORT                        R33 K5 [require]
      206 GETTABLEKS                       R34 R0 K16 ["Src"]
      208 GETTABLEKS                       R34 R34 K46 ["Components"]
      210 GETTABLEKS                       R34 R34 K48 ["BranchPlaceName"]
      212 CALL                             R33 1 1
      213 GETIMPORT                        R34 K5 [require]
      215 GETTABLEKS                       R35 R0 K16 ["Src"]
      217 GETTABLEKS                       R35 R35 K37 ["Network"]
      219 GETTABLEKS                       R35 R35 K49 ["DiscoverPlaceBranches"]
      221 CALL                             R34 1 1
      222 GETIMPORT                        R35 K5 [require]
      224 GETTABLEKS                       R36 R0 K16 ["Src"]
      226 GETTABLEKS                       R36 R36 K37 ["Network"]
      228 GETTABLEKS                       R36 R36 K50 ["DiscoverPlaceIcons"]
      230 CALL                             R35 1 1
      231 GETIMPORT                        R36 K5 [require]
      233 GETTABLEKS                       R37 R0 K16 ["Src"]
      235 GETTABLEKS                       R37 R37 K37 ["Network"]
      237 GETTABLEKS                       R37 R37 K51 ["GameCache"]
      239 CALL                             R36 1 1
      240 GETIMPORT                        R37 K5 [require]
      242 GETTABLEKS                       R38 R0 K6 ["Packages"]
      244 GETTABLEKS                       R38 R38 K52 ["PlaceBranches"]
      246 CALL                             R37 1 1
      247 GETIMPORT                        R38 K5 [require]
      249 GETTABLEKS                       R39 R0 K16 ["Src"]
      251 GETTABLEKS                       R39 R39 K21 ["SharedFlags"]
      253 GETTABLEKS                       R39 R39 K53 ["isPlaceBranchUIEnabled"]
      255 CALL                             R38 1 1
      256 JUMPIF                           R12 ; [+1]
      257 JUMPIFNOT                        R13 ; [+12]
      258 GETIMPORT                        R39 K5 [require]
      260 GETTABLEKS                       R40 R0 K16 ["Src"]
      262 GETTABLEKS                       R40 R40 K20 ["Foundation"]
      264 GETTABLEKS                       R40 R40 K46 ["Components"]
      266 GETTABLEKS                       R40 R40 K54 ["ContextMenu"]
      268 CALL                             R39 1 1
      269 JUMP                             ; [+1]
      270 LOADNIL                          R39
      271 GETIMPORT                        R40 K5 [require]
      273 GETTABLEKS                       R41 R0 K16 ["Src"]
      275 GETTABLEKS                       R41 R41 K46 ["Components"]
      277 GETTABLEKS                       R41 R41 K55 ["AgeRestrictedCollaborationBadge"]
      279 CALL                             R40 1 1
      280 GETTABLEKS                       R41 R11 K34 ["Hooks"]
      282 GETTABLEKS                       R41 R41 K56 ["useMeasurableRef"]
      284 GETIMPORT                        R42 K5 [require]
      286 GETTABLEKS                       R43 R0 K16 ["Src"]
      288 GETTABLEKS                       R43 R43 K17 ["Util"]
      290 GETTABLEKS                       R43 R43 K57 ["formatISOTimestamp"]
      292 CALL                             R42 1 1
      293 GETIMPORT                        R43 K5 [require]
      295 GETTABLEKS                       R44 R0 K16 ["Src"]
      297 GETTABLEKS                       R44 R44 K17 ["Util"]
      299 GETTABLEKS                       R44 R44 K58 ["getReachStatusBadgePresentation"]
      301 CALL                             R43 1 1
      302 GETIMPORT                        R44 K5 [require]
      304 GETTABLEKS                       R45 R0 K16 ["Src"]
      306 GETTABLEKS                       R45 R45 K17 ["Util"]
      308 GETTABLEKS                       R45 R45 K59 ["CoreContentStatusConstants"]
      310 CALL                             R44 1 1
      311 GETTABLEKS                       R45 R44 K60 ["NEEDS_ATTENTION_AGE_THRESHOLD"]
      313 GETTABLEKS                       R46 R44 K61 ["AGE_BRACKET_9"]
      315 DUPCLOSURE                       R47 K62 [PROTO_1]
      316 CAPTURE                          VAL R43
      317 CAPTURE                          VAL R19
      318 CAPTURE                          VAL R20
      319 CAPTURE                          VAL R17
      320 CAPTURE                          VAL R45
      321 CAPTURE                          VAL R46
      322 MOVE                             R49 R38
      323 CALL                             R49 0 1
      324 JUMPIFNOT                        R49 ; [+2]
      325 LOADN                            R48 84
      326 JUMP                             ; [+1]
      327 LOADN                            R48 64
      328 NEWTABLE                         R49 0 7
      330 DUPTABLE                         R50 K70 [{["Name"] = "", ["Key"] = "Icon", ["Width"], ["ShouldSort"] = False}]
      331 GETIMPORT                        R51 K73 [UDim.new]
      333 LOADN                            R52 0
      334 MOVE                             R53 R48
      335 CALL                             R51 2 1
      336 SETTABLEKS                       R51 R50 K67 ["Width"]
      338 DUPTABLE                         R51 K77 [{["Name"] = "Name", ["Key"] = "Name", ["Width"], ["ShouldSort"] = True, ["SortParam"] = "GameName"}]
      339 JUMPIFNOT                        R13 ; [+6]
      340 GETIMPORT                        R52 K73 [UDim.new]
      342 LOADK                            R53 K78 [0.25]
      343 SUBRK                            R54 K79 [-72] R48
      344 CALL                             R52 2 1
      345 JUMP                             ; [+5]
      346 GETIMPORT                        R52 K73 [UDim.new]
      348 LOADK                            R53 K78 [0.25]
      349 MINUS                            R54 R48
      350 CALL                             R52 2 1
      351 SETTABLEKS                       R52 R51 K67 ["Width"]
      353 DUPTABLE                         R52 K81 [{["Name"] = "Description", ["Key"] = "Description", ["Width"], ["ShouldSort"] = False}]
      354 GETIMPORT                        R53 K73 [UDim.new]
      356 LOADK                            R54 K78 [0.25]
      357 LOADN                            R55 0
      358 CALL                             R53 2 1
      359 SETTABLEKS                       R53 R52 K67 ["Width"]
      361 DUPTABLE                         R53 K85 [{["Name"] = "Last Edited", ["Key"] = "Edited", ["Width"], ["ShouldSort"] = True, ["SortParam"] = "LastUpdated"}]
      362 GETIMPORT                        R54 K73 [UDim.new]
      364 LOADK                            R55 K86 [0.15]
      365 LOADN                            R56 0
      366 CALL                             R54 2 1
      367 SETTABLEKS                       R54 R53 K67 ["Width"]
      369 DUPTABLE                         R54 K90 [{["Name"] = "Date Created", ["Key"] = "Created", ["Width"], ["ShouldSort"] = True, ["SortParam"] = "GameCreated"}]
      370 GETIMPORT                        R55 K73 [UDim.new]
      372 LOADK                            R56 K86 [0.15]
      373 LOADN                            R57 0
      374 CALL                             R55 2 1
      375 SETTABLEKS                       R55 R54 K67 ["Width"]
      377 DUPTABLE                         R55 K92 [{["Name"] = "Playability", ["Key"] = "Playability", ["Width"], ["ShouldSort"] = False}]
      378 GETIMPORT                        R56 K73 [UDim.new]
      380 LOADK                            R57 K93 [0.1]
      381 LOADN                            R58 0
      382 CALL                             R56 2 1
      383 SETTABLEKS                       R56 R55 K67 ["Width"]
      385 DUPTABLE                         R56 K96 [{["Name"] = "Team Create", ["Key"] = "TeamCreate", ["Width"], ["ShouldSort"] = False}]
      386 GETIMPORT                        R57 K73 [UDim.new]
      388 LOADK                            R58 K93 [0.1]
      389 LOADN                            R59 0
      390 CALL                             R57 2 1
      391 SETTABLEKS                       R57 R56 K67 ["Width"]
      393 SETLIST                          R49 R50 7 [1]
      395 JUMPIFNOT                        R13 ; [+14]
      396 DUPTABLE                         R52 K98 [{["Name"] = "", ["Key"] = "KebabMenu", ["Width"], ["ShouldSort"] = False}]
      397 GETIMPORT                        R53 K73 [UDim.new]
      399 LOADN                            R54 0
      400 LOADN                            R55 72
      401 CALL                             R53 2 1
      402 SETTABLEKS                       R53 R52 K67 ["Width"]
      404 FASTCALL2                        TABLE_INSERT R49 R52 ; [+4]
      406 MOVE                             R51 R49
      407 GETIMPORT                        R50 K101 [table.insert]
      409 CALL                             R50 2 0
      410 NEWTABLE                         R50 4 0
      412 LOADN                            R51 2
      413 SETTABLEKS                       R51 R50 K76 ["GameName"]
      415 LOADN                            R51 4
      416 SETTABLEKS                       R51 R50 K84 ["LastUpdated"]
      418 LOADN                            R51 5
      419 SETTABLEKS                       R51 R50 K89 ["GameCreated"]
      421 DUPCLOSURE                       R51 K102 [PROTO_2]
      422 CAPTURE                          VAL R1
      423 CAPTURE                          VAL R32
      424 DUPCLOSURE                       R52 K103 [PROTO_3]
      425 CAPTURE                          VAL R1
      426 CAPTURE                          VAL R32
      427 DUPTABLE                         R53 K105 [{"Icon", "Name", "Description", "Edited", "Created", "Playability", "Type", "TeamCreate", "KebabMenu"}]
      428 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      429 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      430 SETTABLEKS                       R55 R54 K107 ["Schema"]
      432 DUPTABLE                         R55 K112 [{"Placeholder"}]
      433 SETTABLEKS                       R52 R55 K110 ["Placeholder"]
      435 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      437 SETTABLEKS                       R54 R53 K66 ["Icon"]
      439 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      440 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      441 SETTABLEKS                       R55 R54 K107 ["Schema"]
      443 DUPTABLE                         R55 K112 [{"Placeholder"}]
      444 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      446 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      448 SETTABLEKS                       R54 R53 K63 ["Name"]
      450 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      451 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      452 SETTABLEKS                       R55 R54 K107 ["Schema"]
      454 DUPTABLE                         R55 K112 [{"Placeholder"}]
      455 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      457 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      459 SETTABLEKS                       R54 R53 K80 ["Description"]
      461 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      462 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      463 SETTABLEKS                       R55 R54 K107 ["Schema"]
      465 DUPTABLE                         R55 K112 [{"Placeholder"}]
      466 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      468 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      470 SETTABLEKS                       R54 R53 K83 ["Edited"]
      472 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      473 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      474 SETTABLEKS                       R55 R54 K107 ["Schema"]
      476 DUPTABLE                         R55 K112 [{"Placeholder"}]
      477 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      479 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      481 SETTABLEKS                       R54 R53 K88 ["Created"]
      483 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      484 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      485 SETTABLEKS                       R55 R54 K107 ["Schema"]
      487 DUPTABLE                         R55 K112 [{"Placeholder"}]
      488 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      490 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      492 SETTABLEKS                       R54 R53 K91 ["Playability"]
      494 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      495 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      496 SETTABLEKS                       R55 R54 K107 ["Schema"]
      498 DUPTABLE                         R55 K112 [{"Placeholder"}]
      499 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      501 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      503 SETTABLEKS                       R54 R53 K104 ["Type"]
      505 DUPTABLE                         R54 K109 [{["Value"] = "", ["Schema"], ["Renderers"]}]
      506 DUPTABLE                         R55 K111 [{["Type"] = "Placeholder"}]
      507 SETTABLEKS                       R55 R54 K107 ["Schema"]
      509 DUPTABLE                         R55 K112 [{"Placeholder"}]
      510 SETTABLEKS                       R51 R55 K110 ["Placeholder"]
      512 SETTABLEKS                       R55 R54 K108 ["Renderers"]
      514 SETTABLEKS                       R54 R53 K95 ["TeamCreate"]
      516 JUMPIFNOT                        R13 ; [+2]
      517 DUPTABLE                         R54 K113 [{["Value"] = ""}]
      518 JUMP                             ; [+1]
      519 LOADNIL                          R54
      520 SETTABLEKS                       R54 R53 K97 ["KebabMenu"]
      522 DUPCLOSURE                       R54 K114 [PROTO_4]
      523 CAPTURE                          VAL R1
      524 CAPTURE                          VAL R11
      525 CAPTURE                          VAL R33
      526 DUPTABLE                         R55 K115 [{"BranchPlaceName"}]
      527 SETTABLEKS                       R54 R55 K48 ["BranchPlaceName"]
      529 DUPCLOSURE                       R56 K116 [PROTO_5]
      530 CAPTURE                          VAL R55
      531 DUPCLOSURE                       R57 K117 [PROTO_6]
      532 CAPTURE                          VAL R38
      533 CAPTURE                          VAL R37
      534 DUPCLOSURE                       R58 K118 [PROTO_7]
      535 CAPTURE                          VAL R34
      536 CAPTURE                          VAL R35
      537 DUPCLOSURE                       R59 K119 [PROTO_8]
      538 CAPTURE                          VAL R36
      539 DUPCLOSURE                       R60 K120 [PROTO_9]
      540 DUPCLOSURE                       R61 K121 [PROTO_10]
      541 CAPTURE                          VAL R36
      542 CAPTURE                          VAL R52
      543 DUPCLOSURE                       R62 K122 [PROTO_11]
      544 DUPCLOSURE                       R63 K123 [PROTO_13]
      545 CAPTURE                          VAL R21
      546 CAPTURE                          VAL R13
      547 CAPTURE                          VAL R22
      548 CAPTURE                          VAL R4
      549 CAPTURE                          VAL R1
      550 CAPTURE                          VAL R39
      551 DUPCLOSURE                       R64 K124 [PROTO_33]
      552 CAPTURE                          VAL R15
      553 CAPTURE                          VAL R2
      554 CAPTURE                          VAL R6
      555 CAPTURE                          VAL R1
      556 CAPTURE                          VAL R12
      557 CAPTURE                          VAL R13
      558 CAPTURE                          VAL R41
      559 CAPTURE                          VAL R4
      560 CAPTURE                          VAL R38
      561 CAPTURE                          VAL R36
      562 CAPTURE                          VAL R59
      563 CAPTURE                          VAL R58
      564 CAPTURE                          VAL R3
      565 CAPTURE                          VAL R61
      566 CAPTURE                          VAL R42
      567 CAPTURE                          VAL R47
      568 CAPTURE                          VAL R14
      569 CAPTURE                          VAL R16
      570 CAPTURE                          VAL R57
      571 CAPTURE                          VAL R8
      572 CAPTURE                          VAL R53
      573 CAPTURE                          VAL R55
      574 CAPTURE                          VAL R52
      575 CAPTURE                          VAL R40
      576 CAPTURE                          VAL R25
      577 CAPTURE                          VAL R26
      578 CAPTURE                          VAL R9
      579 CAPTURE                          VAL R29
      580 CAPTURE                          VAL R49
      581 CAPTURE                          VAL R31
      582 CAPTURE                          VAL R62
      583 CAPTURE                          VAL R24
      584 CAPTURE                          VAL R23
      585 CAPTURE                          VAL R10
      586 CAPTURE                          VAL R50
      587 CAPTURE                          VAL R39
      588 CAPTURE                          VAL R63
      589 SETGLOBAL                        R64 K125 ["DEPRECATED_ExperiencesTable"]
      591 GETGLOBAL                        R64 K125 ["DEPRECATED_ExperiencesTable"]
      593 RETURN                           R64 1
