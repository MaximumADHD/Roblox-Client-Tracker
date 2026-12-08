PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["Parent"]
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["focus"]
        6 SETTABLEKS                       R1 R0 K2 ["Parent"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 NAMECALL                         R0 R0 K1 ["Destroy"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R2 R1 K1 ["current"]
        7 JUMPIFNOTEQKNIL                  R2 ; [+20]
        9 GETIMPORT                        R2 K4 [Instance.new]
       11 LOADK                            R3 K5 ["Frame"]
       12 CALL                             R2 1 1
       13 LOADK                            R3 K6 ["SduiStoryOverlay"]
       14 SETTABLEKS                       R3 R2 K7 ["Name"]
       16 GETIMPORT                        R3 K10 [UDim2.fromScale]
       18 LOADN                            R4 1
       19 LOADN                            R5 1
       20 CALL                             R3 2 1
       21 SETTABLEKS                       R3 R2 K11 ["Size"]
       23 LOADN                            R3 1
       24 SETTABLEKS                       R3 R2 K12 ["BackgroundTransparency"]
       26 SETTABLEKS                       R2 R1 K1 ["current"]
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K13 ["useEffect"]
       31 NEWCLOSURE                       R3 P0
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R0
       34 NEWTABLE                         R4 0 1
       36 GETTABLEKS                       R6 R0 K15 ["focus"]
       38 ORK                              R5 R6 K14 [False]
       39 SETLIST                          R4 R5 1 [1]
       41 CALL                             R2 2 0
       42 GETUPVAL                         R2 0
       43 GETTABLEKS                       R2 R2 K13 ["useEffect"]
       45 NEWCLOSURE                       R3 P1
       46 CAPTURE                          VAL R1
       47 NEWTABLE                         R4 0 0
       49 CALL                             R2 2 0
       50 GETUPVAL                         R2 0
       51 GETTABLEKS                       R2 R2 K16 ["createElement"]
       53 GETUPVAL                         R3 1
       54 GETTABLEKS                       R3 R3 K17 ["FoundationProvider"]
       56 DUPTABLE                         R4 K21 [{"theme", "device", "overlayGui"}]
       57 GETUPVAL                         R6 1
       58 GETTABLEKS                       R6 R6 K22 ["Enums"]
       60 GETTABLEKS                       R6 R6 K23 ["Theme"]
       62 GETTABLEKS                       R7 R0 K18 ["theme"]
       64 GETTABLE                         R5 R6 R7
       65 SETTABLEKS                       R5 R4 K18 ["theme"]
       67 GETUPVAL                         R6 1
       68 GETTABLEKS                       R6 R6 K22 ["Enums"]
       70 GETTABLEKS                       R6 R6 K24 ["Device"]
       72 GETTABLEKS                       R7 R0 K25 ["platform"]
       74 GETTABLE                         R5 R6 R7
       75 SETTABLEKS                       R5 R4 K19 ["device"]
       77 GETTABLEKS                       R5 R1 K1 ["current"]
       79 SETTABLEKS                       R5 R4 K20 ["overlayGui"]
       81 DUPTABLE                         R5 K27 [{"Story"}]
       82 GETUPVAL                         R6 0
       83 GETTABLEKS                       R6 R6 K16 ["createElement"]
       85 GETUPVAL                         R7 2
       86 MOVE                             R8 R0
       87 CALL                             R6 2 1
       88 SETTABLEKS                       R6 R5 K26 ["Story"]
       90 CALL                             R2 3 -1
       91 RETURN                           R2 -1

PROTO_5:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["ReactRoblox"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Foundation"]
       23 CALL                             R4 1 1
       24 DUPCLOSURE                       R5 K10 [PROTO_5]
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R4
       27 DUPTABLE                         R6 K17 [{["name"] = "SDUI Forms", ["roact"], ["reactRoblox"], ["storyRoots"], ["mapStory"]}]
       28 SETTABLEKS                       R2 R6 K13 ["roact"]
       30 SETTABLEKS                       R3 R6 K14 ["reactRoblox"]
       32 NEWTABLE                         R7 0 1
       34 GETTABLEKS                       R8 R0 K18 ["Stories"]
       36 SETLIST                          R7 R8 1 [1]
       38 SETTABLEKS                       R7 R6 K15 ["storyRoots"]
       40 SETTABLEKS                       R5 R6 K16 ["mapStory"]
       42 RETURN                           R6 1
