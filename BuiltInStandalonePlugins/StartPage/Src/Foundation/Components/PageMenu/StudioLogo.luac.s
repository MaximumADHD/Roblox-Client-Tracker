PROTO_0:
        0 DUPTABLE                         R1 K1 [{"Transparency"}]
        1 SETTABLEKS                       R0 R1 K0 ["Transparency"]
        3 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 0
        6 DUPCLOSURE                       R2 K0 [PROTO_0]
        7 NAMECALL                         R0 R0 K1 ["map"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["labelTransparency"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 NEWTABLE                         R4 0 1
        9 MOVE                             R5 R1
       10 SETLIST                          R4 R5 1 [1]
       12 CALL                             R2 2 1
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K2 ["createElement"]
       16 GETUPVAL                         R4 1
       17 DUPTABLE                         R5 K6 [{["LayoutOrder"], ["tag"] = "row align-x-left align-y-center gap-large auto-xy padding-medium radius-medium"}]
       18 GETTABLEKS                       R6 R0 K3 ["LayoutOrder"]
       20 SETTABLEKS                       R6 R5 K3 ["LayoutOrder"]
       22 DUPTABLE                         R6 K9 [{"Image", "Text"}]
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K2 ["createElement"]
       26 GETUPVAL                         R8 1
       27 DUPTABLE                         R9 K12 [{["LayoutOrder"] = 1, ["tag"] = "row align-x-center align-y-center size-600"}]
       28 DUPTABLE                         R10 K14 [{"Logo"}]
       29 GETUPVAL                         R11 0
       30 GETTABLEKS                       R11 R11 K2 ["createElement"]
       32 GETUPVAL                         R12 2
       33 DUPTABLE                         R13 K17 [{["Image"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Medium/StudioLogo.png", ["tag"] = "size-full content-default"}]
       34 CALL                             R11 2 1
       35 SETTABLEKS                       R11 R10 K13 ["Logo"]
       37 CALL                             R7 3 1
       38 SETTABLEKS                       R7 R6 K7 ["Image"]
       40 GETTABLEKS                       R8 R0 K18 ["isCollapsed"]
       42 JUMPIFNOT                        R8 ; [+2]
       43 LOADNIL                          R7
       44 JUMP                             ; [+11]
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K2 ["createElement"]
       48 GETUPVAL                         R8 2
       49 DUPTABLE                         R9 K26 [{["Size"], ["LayoutOrder"] = 2, ["Image"] = "rbxasset://textures/StartPage/RobloxStudioLockup.png", ["imageStyle"], ["testId"] = "--start-page-StudioLogo-lockup", ["tag"] = "content-default"}]
       50 GETUPVAL                         R10 3
       51 SETTABLEKS                       R10 R9 K19 ["Size"]
       53 SETTABLEKS                       R2 R9 K22 ["imageStyle"]
       55 CALL                             R7 2 1
       56 SETTABLEKS                       R7 R6 K8 ["Text"]
       58 CALL                             R3 3 -1
       59 RETURN                           R3 -1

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
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K11 ["View"]
       25 GETTABLEKS                       R4 R2 K12 ["Image"]
       27 GETIMPORT                        R5 K15 [UDim2.fromOffset]
       29 LOADN                            R6 96
       30 LOADN                            R7 24
       31 CALL                             R5 2 1
       32 DUPCLOSURE                       R6 K16 [PROTO_2]
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R5
       37 RETURN                           R6 1
