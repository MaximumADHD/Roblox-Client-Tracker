PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+8]
        3 GETUPVAL                         R0 0
        4 LOADNIL                          R2
        5 NAMECALL                         R0 R0 K0 ["render"]
        7 CALL                             R0 2 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R2 K1 [require]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K2 ["Src"]
        5 GETTABLEKS                       R3 R3 K3 ["MainPlugin"]
        7 CALL                             R2 1 1
        8 GETIMPORT                        R3 K1 [require]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K4 ["Packages"]
       13 GETTABLEKS                       R4 R4 K5 ["React"]
       15 CALL                             R3 1 1
       16 GETIMPORT                        R4 K1 [require]
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K4 ["Packages"]
       21 GETTABLEKS                       R5 R5 K6 ["ReactRoblox"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R3 K7 ["createElement"]
       26 MOVE                             R6 R2
       27 DUPTABLE                         R7 K10 [{"Plugin", "PluginLoaderContext"}]
       28 SETTABLEKS                       R0 R7 K8 ["Plugin"]
       30 SETTABLEKS                       R1 R7 K9 ["PluginLoaderContext"]
       32 CALL                             R5 2 1
       33 GETIMPORT                        R6 K13 [Instance.new]
       35 LOADK                            R7 K14 ["Frame"]
       36 CALL                             R6 1 1
       37 GETTABLEKS                       R7 R4 K15 ["createRoot"]
       39 MOVE                             R8 R6
       40 CALL                             R7 1 1
       41 JUMPIFNOTEQKNIL                  R7 ; [+2]
       43 LOADB                            R9 0 +1
       44 LOADB                            R9 1
       45 FASTCALL2K                       ASSERT R9 K16 ; [+4]
       47 LOADK                            R10 K16 ["React root is not initialized"]
       48 GETIMPORT                        R8 K18 [assert]
       50 CALL                             R8 2 0
       51 MOVE                             R10 R5
       52 NAMECALL                         R8 R7 K19 ["render"]
       54 CALL                             R8 2 0
       55 GETTABLEKS                       R8 R0 K20 ["Unloading"]
       57 NEWCLOSURE                       R10 P0
       58 CAPTURE                          REF R7
       59 NAMECALL                         R8 R8 K21 ["Connect"]
       61 CALL                             R8 2 0
       62 CLOSEUPVALS                      R7
       63 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_1]
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1
