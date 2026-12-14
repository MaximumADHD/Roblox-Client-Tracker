MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K7 ["Style"]
       13 GETTABLEKS                       R2 R2 K8 ["StyleKey"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["StyleModifier"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K6 [require]
       25 GETTABLEKS                       R4 R0 K2 ["UI"]
       27 GETTABLEKS                       R4 R4 K11 ["Components"]
       29 GETTABLEKS                       R4 R4 K12 ["Image"]
       31 CALL                             R3 1 1
       32 DUPTABLE                         R4 K17 [{["Padding"] = 6, ["ImageSize"], ["BackgroundStyle"]}]
       33 GETIMPORT                        R5 K20 [UDim2.fromOffset]
       35 LOADN                            R6 20
       36 LOADN                            R7 20
       37 CALL                             R5 2 1
       38 SETTABLEKS                       R5 R4 K15 ["ImageSize"]
       40 NEWTABLE                         R5 8 0
       42 SETTABLEKS                       R3 R5 K21 ["Background"]
       44 DUPTABLE                         R6 K22 [{"Image"}]
       45 GETTABLEKS                       R7 R1 K23 ["RadioOffImage"]
       47 SETTABLEKS                       R7 R6 K12 ["Image"]
       49 SETTABLEKS                       R6 R5 K16 ["BackgroundStyle"]
       51 GETTABLEKS                       R6 R2 K24 ["Selected"]
       53 DUPTABLE                         R7 K25 [{"BackgroundStyle"}]
       54 DUPTABLE                         R8 K22 [{"Image"}]
       55 GETTABLEKS                       R9 R1 K26 ["RadioOnImage"]
       57 SETTABLEKS                       R9 R8 K12 ["Image"]
       59 SETTABLEKS                       R8 R7 K16 ["BackgroundStyle"]
       61 SETTABLE                         R7 R5 R6
       62 GETTABLEKS                       R6 R2 K27 ["Disabled"]
       64 DUPTABLE                         R7 K25 [{"BackgroundStyle"}]
       65 DUPTABLE                         R8 K22 [{"Image"}]
       66 GETTABLEKS                       R9 R1 K23 ["RadioOffImage"]
       68 SETTABLEKS                       R9 R8 K12 ["Image"]
       70 SETTABLEKS                       R8 R7 K16 ["BackgroundStyle"]
       72 SETTABLE                         R7 R5 R6
       73 GETTABLEKS                       R6 R2 K28 ["Indeterminate"]
       75 DUPTABLE                         R7 K25 [{"BackgroundStyle"}]
       76 DUPTABLE                         R8 K22 [{"Image"}]
       77 GETTABLEKS                       R9 R1 K23 ["RadioOffImage"]
       79 SETTABLEKS                       R9 R8 K12 ["Image"]
       81 SETTABLEKS                       R8 R7 K16 ["BackgroundStyle"]
       83 SETTABLE                         R7 R5 R6
       84 SETTABLEKS                       R5 R4 K16 ["BackgroundStyle"]
       86 RETURN                           R4 1
