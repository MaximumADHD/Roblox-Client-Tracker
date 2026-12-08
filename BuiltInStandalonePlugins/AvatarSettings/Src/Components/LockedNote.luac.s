PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["TextLabel"]
        2 NEWTABLE                         R3 4 0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["Tag"]
        7 LOADK                            R5 K2 ["Component-TextLabel GenericModeSelector-Subtext"]
        8 SETTABLE                         R5 R3 R4
        9 GETIMPORT                        R4 K5 [UDim2.new]
       11 LOADN                            R5 1
       12 GETUPVAL                         R7 2
       13 GETTABLEKS                       R7 R7 K6 ["MODESELECTOR_SIDE_MARGIN"]
       15 MINUS                            R6 R7
       16 LOADN                            R7 0
       17 LOADN                            R8 0
       18 CALL                             R4 4 1
       19 SETTABLEKS                       R4 R3 K7 ["Size"]
       21 GETTABLEKS                       R4 R0 K8 ["reason"]
       23 SETTABLEKS                       R4 R3 K9 ["Text"]
       25 GETTABLEKS                       R4 R0 K10 ["layoutOrder"]
       27 SETTABLEKS                       R4 R3 K11 ["LayoutOrder"]
       29 CALL                             R1 2 -1
       30 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["React"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K11 ["createElement"]
       25 DUPCLOSURE                       R4 K12 [PROTO_0]
       26 CAPTURE                          VAL R3
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R1
       29 RETURN                           R4 1
