PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 NEWTABLE                         R3 0 0
        6 DUPTABLE                         R4 K3 [{"Button", "Dialog"}]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K0 ["createElement"]
       10 GETUPVAL                         R6 2
       11 DUPTABLE                         R7 K8 [{["AutomaticSize"], ["Text"] = "Open RejectedThumbnailDialog", ["OnClick"]}]
       12 GETIMPORT                        R8 K11 [Enum.AutomaticSize.X]
       14 SETTABLEKS                       R8 R7 K4 ["AutomaticSize"]
       16 NEWCLOSURE                       R8 P0
       17 CAPTURE                          VAL R0
       18 SETTABLEKS                       R8 R7 K7 ["OnClick"]
       20 CALL                             R5 2 1
       21 SETTABLEKS                       R5 R4 K1 ["Button"]
       23 GETTABLEKS                       R5 R0 K12 ["state"]
       25 GETTABLEKS                       R5 R5 K13 ["dialogOpen"]
       27 JUMPIFNOT                        R5 ; [+21]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K0 ["createElement"]
       31 GETUPVAL                         R6 3
       32 DUPTABLE                         R7 K19 [{["Enabled"] = True, ["Theme"], ["OnClose"], ["Files"]}]
       33 GETUPVAL                         R8 4
       34 SETTABLEKS                       R8 R7 K16 ["Theme"]
       36 NEWCLOSURE                       R8 P1
       37 CAPTURE                          VAL R0
       38 SETTABLEKS                       R8 R7 K17 ["OnClose"]
       40 NEWTABLE                         R8 0 2
       42 LOADK                            R9 K20 ["doge.png"]
       43 LOADK                            R10 K21 ["cat.gif"]
       44 SETLIST                          R8 R9 2 [1]
       46 SETTABLEKS                       R8 R7 K18 ["Files"]
       48 CALL                             R5 2 1
       49 SETTABLEKS                       R5 R4 K2 ["Dialog"]
       51 CALL                             R1 3 -1
       52 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["UI"]
       21 GETTABLEKS                       R4 R4 K10 ["IconButton"]
       23 GETIMPORT                        R5 K6 [require]
       25 GETTABLEKS                       R6 R0 K11 ["Stories"]
       27 GETTABLEKS                       R6 R6 K12 ["ToolboxStoryWrapper"]
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K6 [require]
       32 GETIMPORT                        R7 K1 [script]
       34 GETTABLEKS                       R7 R7 K13 ["Parent"]
       36 GETTABLEKS                       R7 R7 K14 ["RejectedThumbnailDialog"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K6 [require]
       41 GETIMPORT                        R8 K1 [script]
       43 GETTABLEKS                       R8 R8 K13 ["Parent"]
       45 GETTABLEKS                       R8 R8 K15 ["style"]
       47 CALL                             R7 1 1
       48 GETTABLEKS                       R8 R3 K16 ["Component"]
       50 LOADK                            R10 K17 ["RejectedThumbnailDialogStory"]
       51 NAMECALL                         R8 R8 K18 ["extend"]
       53 CALL                             R8 2 1
       54 DUPCLOSURE                       R9 K19 [PROTO_2]
       55 CAPTURE                          VAL R3
       56 CAPTURE                          VAL R5
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R7
       60 SETTABLEKS                       R9 R8 K20 ["render"]
       62 RETURN                           R8 1
