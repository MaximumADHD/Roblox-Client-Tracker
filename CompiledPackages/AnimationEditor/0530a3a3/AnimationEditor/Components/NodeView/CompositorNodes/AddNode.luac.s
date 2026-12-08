MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorNodes"]
       15 GETTABLEKS                       R2 R2 K9 ["WeightedBlendNode"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K10 ["create"]
       20 DUPTABLE                         R3 K17 [{["BaseInput"] = "Base", ["WeightedInput"] = "Additive", ["LegacyInputWeights"] = True}]
       21 CALL                             R2 1 -1
       22 RETURN                           R2 -1
