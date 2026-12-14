PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+8]
        3 GETUPVAL                         R0 0
        4 LOADNIL                          R2
        5 NAMECALL                         R0 R0 K0 ["render"]
        7 CALL                             R0 2 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 0
       10 GETUPVAL                         R0 1
       11 LOADNIL                          R1
       12 LOADNIL                          R2
       13 FORGPREP                         R0
       14 NAMECALL                         R5 R4 K1 ["Disconnect"]
       16 CALL                             R5 1 0
       17 FORGLOOP                         R0 2 ; [-4]
       19 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETTABLEKS                       R0 R0 K2 ["HostDataModelTypeIsCurrent"]
        4 JUMPIF                           R0 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K3 ["MountAssetReactTree"]
        9 JUMPIFNOT                        R0 ; [+77]
       10 GETIMPORT                        R0 K5 [require]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K6 ["Src"]
       15 GETTABLEKS                       R1 R1 K7 ["MainPlugin"]
       17 CALL                             R0 1 1
       18 GETIMPORT                        R1 K5 [require]
       20 GETUPVAL                         R2 1
       21 GETTABLEKS                       R2 R2 K8 ["Packages"]
       23 GETTABLEKS                       R2 R2 K9 ["React"]
       25 CALL                             R1 1 1
       26 GETIMPORT                        R2 K5 [require]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K8 ["Packages"]
       31 GETTABLEKS                       R3 R3 K10 ["ReactRoblox"]
       33 CALL                             R2 1 1
       34 GETTABLEKS                       R3 R1 K11 ["createElement"]
       36 MOVE                             R4 R0
       37 DUPTABLE                         R5 K13 [{"Plugin"}]
       38 GETIMPORT                        R6 K1 [plugin]
       40 SETTABLEKS                       R6 R5 K12 ["Plugin"]
       42 CALL                             R3 2 1
       43 GETIMPORT                        R4 K16 [Instance.new]
       45 LOADK                            R5 K17 ["ScreenGui"]
       46 CALL                             R4 1 1
       47 GETTABLEKS                       R5 R2 K18 ["createRoot"]
       49 MOVE                             R6 R4
       50 CALL                             R5 1 1
       51 JUMPIFNOTEQKNIL                  R5 ; [+2]
       53 LOADB                            R7 0 +1
       54 LOADB                            R7 1
       55 FASTCALL2K                       ASSERT R7 K19 ; [+4]
       57 LOADK                            R8 K19 ["React root is not initialized"]
       58 GETIMPORT                        R6 K21 [assert]
       60 CALL                             R6 2 0
       61 MOVE                             R8 R3
       62 NAMECALL                         R6 R5 K22 ["render"]
       64 CALL                             R6 2 0
       65 GETUPVAL                         R6 2
       66 SETTABLEKS                       R6 R4 K23 ["Parent"]
       68 NEWCLOSURE                       R6 P0
       69 CAPTURE                          REF R5
       70 CAPTURE                          UPVAL U3
       71 GETIMPORT                        R7 K1 [plugin]
       73 GETTABLEKS                       R7 R7 K24 ["Unloading"]
       75 MOVE                             R9 R6
       76 NAMECALL                         R7 R7 K25 ["Connect"]
       78 CALL                             R7 2 0
       79 GETUPVAL                         R7 4
       80 GETTABLEKS                       R7 R7 K26 ["CurrentDataModelTypeAboutToChange"]
       82 MOVE                             R9 R6
       83 NAMECALL                         R7 R7 K25 ["Connect"]
       85 CALL                             R7 2 0
       86 CLOSEUPVALS                      R5
       87 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StarterGui"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [plugin]
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 0
       11 GETIMPORT                        R1 K7 [script]
       13 LOADK                            R3 K8 ["AssetManager"]
       14 NAMECALL                         R1 R1 K9 ["FindFirstAncestor"]
       16 CALL                             R1 2 1
       17 GETTABLEKS                       R2 R1 K10 ["Bin"]
       19 GETTABLEKS                       R2 R2 K11 ["Common"]
       21 GETIMPORT                        R3 K13 [require]
       23 GETTABLEKS                       R4 R2 K14 ["defineLuaFlags"]
       25 CALL                             R3 1 0
       26 GETIMPORT                        R3 K1 [game]
       28 LOADK                            R5 K15 ["DebugAssetMgInAssetDm"]
       29 NAMECALL                         R3 R3 K16 ["GetFastFlag"]
       31 CALL                             R3 2 1
       32 JUMPIFNOT                        R3 ; [+1]
       33 RETURN                           R0 0
       34 GETIMPORT                        R3 K13 [require]
       36 GETTABLEKS                       R4 R1 K17 ["Packages"]
       38 GETTABLEKS                       R4 R4 K18 ["TestLoader"]
       40 CALL                             R3 1 1
       41 GETTABLEKS                       R4 R3 K19 ["launch"]
       43 LOADK                            R5 K8 ["AssetManager"]
       44 GETTABLEKS                       R6 R1 K20 ["Src"]
       46 CALL                             R4 2 0
       47 GETTABLEKS                       R4 R3 K21 ["isCli"]
       49 CALL                             R4 0 1
       50 JUMPIFNOT                        R4 ; [+1]
       51 RETURN                           R0 0
       52 GETTABLEKS                       R4 R3 K22 ["getDebugFlags"]
       54 LOADK                            R5 K8 ["AssetManager"]
       55 CALL                             R4 1 1
       56 GETIMPORT                        R5 K5 [plugin]
       58 GETTABLEKS                       R5 R5 K23 ["MultipleDocumentInterfaceInstance"]
       60 GETTABLEKS                       R6 R5 K24 ["FocusedDataModelSession"]
       62 GETIMPORT                        R7 K13 [require]
       64 GETTABLEKS                       R8 R1 K20 ["Src"]
       66 GETTABLEKS                       R8 R8 K25 ["Asset"]
       68 GETTABLEKS                       R8 R8 K26 ["setupAssetsDm"]
       70 CALL                             R7 1 1
       71 MOVE                             R8 R7
       72 GETIMPORT                        R9 K5 [plugin]
       74 CALL                             R8 1 1
       75 DUPCLOSURE                       R9 K27 [PROTO_1]
       76 CAPTURE                          VAL R4
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R0
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R6
       81 GETTABLEKS                       R10 R6 K28 ["CurrentDataModelTypeChanged"]
       83 MOVE                             R12 R9
       84 NAMECALL                         R10 R10 K29 ["Connect"]
       86 CALL                             R10 2 0
       87 MOVE                             R10 R9
       88 CALL                             R10 0 0
       89 RETURN                           R0 0
