PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetStyled"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 JUMPIFNOT                        R2 ; [+2]
        8 MOVE                             R4 R3
        9 RETURN                           R4 1
       10 GETTABLE                         R4 R0 R1
       11 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["Destroy"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["ScreenGui"]
        3 CALL                             R2 1 1
        4 LOADK                            R3 K4 ["SduiFormTestScreen"]
        5 SETTABLEKS                       R3 R2 K5 ["Name"]
        7 GETIMPORT                        R3 K9 [Enum.ZIndexBehavior.Sibling]
        9 SETTABLEKS                       R3 R2 K7 ["ZIndexBehavior"]
       11 GETIMPORT                        R3 K11 [game]
       13 LOADK                            R5 K12 ["CoreGui"]
       14 NAMECALL                         R3 R3 K13 ["GetService"]
       16 CALL                             R3 2 1
       17 SETTABLEKS                       R3 R2 K14 ["Parent"]
       19 GETIMPORT                        R3 K2 [Instance.new]
       21 LOADK                            R4 K15 ["Frame"]
       22 CALL                             R3 1 1
       23 LOADK                            R4 K16 ["Content"]
       24 SETTABLEKS                       R4 R3 K5 ["Name"]
       26 GETIMPORT                        R4 K19 [UDim2.fromScale]
       28 LOADN                            R5 1
       29 LOADN                            R6 1
       30 CALL                             R4 2 1
       31 SETTABLEKS                       R4 R3 K20 ["Size"]
       33 LOADN                            R4 0
       34 SETTABLEKS                       R4 R3 K21 ["BackgroundTransparency"]
       36 LOADK                            R6 K22 ["gui-object-defaults"]
       37 NAMECALL                         R4 R3 K23 ["AddTag"]
       39 CALL                             R4 2 0
       40 SETTABLEKS                       R2 R3 K14 ["Parent"]
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K24 ["mountImperative"]
       45 GETUPVAL                         R5 1
       46 DUPTABLE                         R6 K26 [{"children"}]
       47 GETUPVAL                         R7 0
       48 GETTABLEKS                       R7 R7 K27 ["createImperativeChild"]
       50 MOVE                             R8 R0
       51 MOVE                             R9 R1
       52 CALL                             R7 2 1
       53 SETTABLEKS                       R7 R6 K25 ["children"]
       55 MOVE                             R7 R3
       56 CALL                             R4 3 2
       57 NAMECALL                         R6 R5 K28 ["flushNow"]
       59 CALL                             R6 1 0
       60 LOADK                            R8 K29 ["StyleLink"]
       61 NAMECALL                         R6 R3 K30 ["FindFirstChildWhichIsA"]
       63 CALL                             R6 2 1
       64 JUMPIFNOT                        R6 ; [+2]
       65 SETTABLEKS                       R2 R6 K14 ["Parent"]
       67 DUPTABLE                         R7 K34 [{"host", "queue", "cleanup"}]
       68 SETTABLEKS                       R3 R7 K31 ["host"]
       70 SETTABLEKS                       R5 R7 K32 ["queue"]
       72 NEWCLOSURE                       R8 P0
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R2
       75 SETTABLEKS                       R8 R7 K33 ["cleanup"]
       77 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Blox"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R3 K9 ["BloxComponents"]
       21 GETTABLEKS                       R4 R4 K10 ["FoundationStyles"]
       23 NEWTABLE                         R5 2 0
       25 DUPCLOSURE                       R6 K11 [PROTO_1]
       26 SETTABLEKS                       R6 R5 K12 ["getStyledValue"]
       28 DUPCLOSURE                       R6 K13 [PROTO_3]
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R4
       31 SETTABLEKS                       R6 R5 K14 ["mountBlox"]
       33 RETURN                           R5 1
