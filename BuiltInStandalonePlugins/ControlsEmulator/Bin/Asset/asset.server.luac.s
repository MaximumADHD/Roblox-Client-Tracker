PROTO_0:
        0 GETIMPORT                        R1 K1 [plugin]
        2 LOADK                            R3 K2 ["DmAboutToChange"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R1 R1 K3 ["Invoke"]
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R0 K1 [plugin]
        2 LOADK                            R2 K2 ["DmChanged"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K3 ["CurrentDataModelType"]
        6 NAMECALL                         R0 R0 K4 ["Invoke"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["ControlsEmulator"]
        8 NAMECALL                         R0 R0 K5 ["FindFirstAncestor"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K7 [require]
       13 GETTABLEKS                       R2 R0 K8 ["Bin"]
       15 GETTABLEKS                       R2 R2 K9 ["Common"]
       17 GETTABLEKS                       R2 R2 K10 ["defineLuaFlags"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K7 [require]
       22 GETTABLEKS                       R3 R0 K11 ["Packages"]
       24 GETTABLEKS                       R3 R3 K12 ["TestLoader"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R3 R2 K13 ["launch"]
       29 LOADK                            R4 K4 ["ControlsEmulator"]
       30 GETTABLEKS                       R5 R0 K14 ["Src"]
       32 CALL                             R3 2 0
       33 GETTABLEKS                       R3 R2 K15 ["isCli"]
       35 CALL                             R3 0 1
       36 JUMPIFNOT                        R3 ; [+1]
       37 RETURN                           R0 0
       38 GETIMPORT                        R3 K1 [plugin]
       40 GETTABLEKS                       R3 R3 K16 ["MultipleDocumentInterfaceInstance"]
       42 GETTABLEKS                       R4 R3 K17 ["FocusedDataModelSession"]
       44 GETTABLEKS                       R5 R4 K18 ["CurrentDataModelTypeAboutToChange"]
       46 DUPCLOSURE                       R7 K19 [PROTO_0]
       47 NAMECALL                         R5 R5 K20 ["Connect"]
       49 CALL                             R5 2 0
       50 GETTABLEKS                       R5 R4 K21 ["CurrentDataModelTypeChanged"]
       52 DUPCLOSURE                       R7 K22 [PROTO_1]
       53 CAPTURE                          VAL R4
       54 NAMECALL                         R5 R5 K20 ["Connect"]
       56 CALL                             R5 2 0
       57 GETTABLEKS                       R5 R1 K23 ["getFFlagStandaloneLazyLoad"]
       59 CALL                             R5 0 1
       60 JUMPIFNOT                        R5 ; [+8]
       61 GETIMPORT                        R5 K1 [plugin]
       63 LOADK                            R7 K24 ["DmReplayed"]
       64 GETTABLEKS                       R8 R4 K25 ["CurrentDataModelType"]
       66 NAMECALL                         R5 R5 K26 ["Invoke"]
       68 CALL                             R5 3 0
       69 RETURN                           R0 0
