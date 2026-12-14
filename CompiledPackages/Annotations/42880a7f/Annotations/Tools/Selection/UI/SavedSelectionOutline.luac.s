PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 NEWTABLE                         R2 0 0
        8 GETTABLEKS                       R3 R0 K2 ["selection"]
       10 GETTABLEKS                       R3 R3 K3 ["targets"]
       12 LOADNIL                          R4
       13 LOADNIL                          R5
       14 FORGPREP                         R3
       15 GETTABLEKS                       R8 R7 K4 ["target"]
       17 JUMPIFNOT                        R8 ; [+36]
       18 LOADK                            R11 K5 ["BasePart"]
       19 NAMECALL                         R9 R8 K6 ["IsA"]
       21 CALL                             R9 2 1
       22 JUMPIF                           R9 ; [+5]
       23 LOADK                            R11 K7 ["Model"]
       24 NAMECALL                         R9 R8 K6 ["IsA"]
       26 CALL                             R9 2 1
       27 JUMPIFNOT                        R9 ; [+26]
       28 FASTCALL1                        TOSTRING R6 ; [+3]
       29 MOVE                             R10 R6
       30 GETIMPORT                        R9 K9 [tostring]
       32 CALL                             R9 1 1
       33 GETUPVAL                         R10 1
       34 LOADK                            R11 K10 ["Highlight"]
       35 DUPTABLE                         R12 K16 [{["Adornee"], ["FillTransparency"] = 1, ["OutlineColor"], ["DepthMode"]}]
       36 SETTABLEKS                       R8 R12 K11 ["Adornee"]
       38 GETTABLEKS                       R13 R1 K17 ["Color"]
       40 GETTABLEKS                       R13 R13 K18 ["Content"]
       42 GETTABLEKS                       R13 R13 K19 ["Emphasis"]
       44 GETTABLEKS                       R13 R13 K20 ["Color3"]
       46 SETTABLEKS                       R13 R12 K14 ["OutlineColor"]
       48 GETIMPORT                        R13 K24 [Enum.HighlightDepthMode.AlwaysOnTop]
       50 SETTABLEKS                       R13 R12 K15 ["DepthMode"]
       52 CALL                             R10 2 1
       53 SETTABLE                         R10 R2 R9
       54 FORGLOOP                         R3 2 ; [-40]
       56 GETUPVAL                         R3 1
       57 GETUPVAL                         R4 2
       58 GETTABLEKS                       R4 R4 K25 ["Fragment"]
       60 LOADNIL                          R5
       61 MOVE                             R6 R2
       62 CALL                             R3 3 -1
       63 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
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
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["Selection"]
       27 GETTABLEKS                       R4 R4 K11 ["Types"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K12 ["createElement"]
       32 DUPCLOSURE                       R5 K13 [PROTO_0]
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R2
       36 RETURN                           R5 1
