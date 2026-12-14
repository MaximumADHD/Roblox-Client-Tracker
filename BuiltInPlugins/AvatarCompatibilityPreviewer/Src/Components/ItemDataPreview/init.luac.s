PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["ItemData"]
        2 GETTABLEKS                       R1 R1 K1 ["item"]
        4 GETTABLEKS                       R1 R1 K2 ["source"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K3 ["SOURCE_BUILTIN"]
        9 JUMPIFNOTEQ                      R1 R2 ; [+29]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K4 ["createElement"]
       14 GETTABLEKS                       R2 R0 K0 ["ItemData"]
       16 GETTABLEKS                       R2 R2 K5 ["palette"]
       18 GETTABLEKS                       R2 R2 K6 ["PreviewComponent"]
       20 DUPTABLE                         R3 K10 [{"Item", "Selected", "Transparency"}]
       21 GETTABLEKS                       R4 R0 K0 ["ItemData"]
       23 GETTABLEKS                       R4 R4 K1 ["item"]
       25 GETTABLEKS                       R4 R4 K11 ["builtinItem"]
       27 SETTABLEKS                       R4 R3 K7 ["Item"]
       29 GETTABLEKS                       R4 R0 K8 ["Selected"]
       31 SETTABLEKS                       R4 R3 K8 ["Selected"]
       33 GETTABLEKS                       R4 R0 K9 ["Transparency"]
       35 SETTABLEKS                       R4 R3 K9 ["Transparency"]
       37 CALL                             R1 2 -1
       38 RETURN                           R1 -1
       39 GETTABLEKS                       R1 R0 K0 ["ItemData"]
       41 GETTABLEKS                       R1 R1 K1 ["item"]
       43 GETTABLEKS                       R1 R1 K2 ["source"]
       45 GETUPVAL                         R2 0
       46 GETTABLEKS                       R2 R2 K12 ["SOURCE_MARKETPLACE"]
       48 JUMPIFNOTEQ                      R1 R2 ; [+29]
       50 GETUPVAL                         R1 1
       51 GETTABLEKS                       R1 R1 K4 ["createElement"]
       53 GETTABLEKS                       R2 R0 K0 ["ItemData"]
       55 GETTABLEKS                       R2 R2 K5 ["palette"]
       57 GETTABLEKS                       R2 R2 K6 ["PreviewComponent"]
       59 DUPTABLE                         R3 K10 [{"Item", "Selected", "Transparency"}]
       60 GETTABLEKS                       R4 R0 K0 ["ItemData"]
       62 GETTABLEKS                       R4 R4 K1 ["item"]
       64 GETTABLEKS                       R4 R4 K13 ["marketplaceItem"]
       66 SETTABLEKS                       R4 R3 K7 ["Item"]
       68 GETTABLEKS                       R4 R0 K8 ["Selected"]
       70 SETTABLEKS                       R4 R3 K8 ["Selected"]
       72 GETTABLEKS                       R4 R0 K9 ["Transparency"]
       74 SETTABLEKS                       R4 R3 K9 ["Transparency"]
       76 CALL                             R1 2 -1
       77 RETURN                           R1 -1
       78 GETTABLEKS                       R1 R0 K0 ["ItemData"]
       80 GETTABLEKS                       R1 R1 K1 ["item"]
       82 GETTABLEKS                       R1 R1 K2 ["source"]
       84 GETUPVAL                         R2 0
       85 GETTABLEKS                       R2 R2 K14 ["SOURCE_INSTANCE"]
       87 JUMPIFNOTEQ                      R1 R2 ; [+20]
       89 GETUPVAL                         R1 1
       90 GETTABLEKS                       R1 R1 K4 ["createElement"]
       92 GETUPVAL                         R2 2
       93 DUPTABLE                         R3 K16 [{"Instance", "Transparency"}]
       94 GETTABLEKS                       R4 R0 K0 ["ItemData"]
       96 GETTABLEKS                       R4 R4 K1 ["item"]
       98 GETTABLEKS                       R4 R4 K17 ["instance"]
      100 SETTABLEKS                       R4 R3 K15 ["Instance"]
      102 GETTABLEKS                       R4 R0 K9 ["Transparency"]
      104 SETTABLEKS                       R4 R3 K9 ["Transparency"]
      106 CALL                             R1 2 -1
      107 RETURN                           R1 -1
      108 GETIMPORT                        R1 K19 [error]
      110 LOADK                            R2 K20 ["Unknown item source: %*"]
      111 GETTABLEKS                       R4 R0 K0 ["ItemData"]
      113 GETTABLEKS                       R4 R4 K1 ["item"]
      115 GETTABLEKS                       R4 R4 K2 ["source"]
      117 NAMECALL                         R2 R2 K21 ["format"]
      119 CALL                             R2 2 1
      120 CALL                             R1 1 0
      121 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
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
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K11 ["ItemDataPreviewModel"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Types"]
       36 CALL                             R4 1 1
       37 DUPCLOSURE                       R5 K13 [PROTO_0]
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R3
       41 RETURN                           R5 1
