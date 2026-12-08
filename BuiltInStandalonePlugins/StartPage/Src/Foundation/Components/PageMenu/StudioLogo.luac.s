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
       17 DUPTABLE                         R5 K6 [{["LayoutOrder"], ["tag"] = "row align-x-left align-y-center gap-medium auto-xy padding-medium radius-medium"}]
       18 GETTABLEKS                       R6 R0 K3 ["LayoutOrder"]
       20 SETTABLEKS                       R6 R5 K3 ["LayoutOrder"]
       22 DUPTABLE                         R6 K9 [{"Image", "Text"}]
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K2 ["createElement"]
       26 GETUPVAL                         R8 2
       27 DUPTABLE                         R9 K13 [{["LayoutOrder"] = 1, ["Image"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Medium/StudioLogo.png", ["tag"] = "size-600 content-default"}]
       28 CALL                             R7 2 1
       29 SETTABLEKS                       R7 R6 K7 ["Image"]
       31 GETTABLEKS                       R8 R0 K14 ["isCollapsed"]
       33 JUMPIFNOT                        R8 ; [+2]
       34 LOADNIL                          R7
       35 JUMP                             ; [+11]
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K2 ["createElement"]
       39 GETUPVAL                         R8 2
       40 DUPTABLE                         R9 K22 [{["Size"], ["LayoutOrder"] = 2, ["Image"] = "rbxasset://textures/StartPage/RobloxStudioLockup.png", ["imageStyle"], ["testId"] = "--start-page-StudioLogo-lockup", ["tag"] = "content-default"}]
       41 GETUPVAL                         R10 3
       42 SETTABLEKS                       R10 R9 K15 ["Size"]
       44 SETTABLEKS                       R2 R9 K18 ["imageStyle"]
       46 CALL                             R7 2 1
       47 SETTABLEKS                       R7 R6 K8 ["Text"]
       49 CALL                             R3 3 -1
       50 RETURN                           R3 -1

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
