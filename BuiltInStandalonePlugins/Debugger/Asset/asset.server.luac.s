PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 NAMECALL                         R0 R0 K4 ["HasInternalPermission"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETTABLEKS                       R0 R0 K2 ["HostDataModelTypeIsCurrent"]
        4 JUMPIF                           R0 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 0
        7 JUMPIFNOT                        R0 ; [+23]
        8 GETIMPORT                        R0 K4 [require]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K5 ["Packages"]
       13 GETTABLEKS                       R1 R1 K6 ["DeveloperTools"]
       15 CALL                             R0 1 1
       16 GETTABLEKS                       R0 R0 K7 ["forPlugin"]
       18 GETUPVAL                         R1 2
       19 GETTABLEKS                       R1 R1 K8 ["Name"]
       21 GETIMPORT                        R2 K1 [plugin]
       23 CALL                             R0 2 1
       24 SETUPVAL                         R0 1
       25 GETUPVAL                         R0 1
       26 GETIMPORT                        R2 K1 [plugin]
       28 NAMECALL                         R0 R0 K9 ["addPluginRouter"]
       30 CALL                             R0 2 0
       31 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["destroy"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETTABLEKS                       R0 R0 K2 ["HostDataModelTypeIsCurrent"]
        4 JUMPIF                           R0 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 0
        7 JUMPIFNOT                        R0 ; [+23]
        8 GETIMPORT                        R0 K4 [require]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K5 ["Packages"]
       13 GETTABLEKS                       R1 R1 K6 ["DeveloperTools"]
       15 CALL                             R0 1 1
       16 GETTABLEKS                       R0 R0 K7 ["forPlugin"]
       18 GETUPVAL                         R1 2
       19 GETTABLEKS                       R1 R1 K8 ["Name"]
       21 GETIMPORT                        R2 K1 [plugin]
       23 CALL                             R0 2 1
       24 SETUPVAL                         R0 1
       25 GETUPVAL                         R0 1
       26 GETIMPORT                        R2 K1 [plugin]
       28 NAMECALL                         R0 R0 K9 ["addPluginRouter"]
       30 CALL                             R0 2 0
       31 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["FocusedDataModelSession"]
        5 GETTABLEKS                       R1 R0 K1 ["CurrentDataModelTypeAboutToChange"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 NAMECALL                         R1 R1 K2 ["Connect"]
       11 CALL                             R1 2 0
       12 GETTABLEKS                       R1 R0 K3 ["CurrentDataModelTypeChanged"]
       14 NEWCLOSURE                       R3 P1
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U4
       18 NAMECALL                         R1 R1 K2 ["Connect"]
       20 CALL                             R1 2 0
       21 GETIMPORT                        R1 K5 [plugin]
       23 GETTABLEKS                       R1 R1 K6 ["HostDataModelTypeIsCurrent"]
       25 JUMPIF                           R1 ; [+1]
       26 RETURN                           R0 0
       27 GETUPVAL                         R1 3
       28 JUMPIFNOT                        R1 ; [+23]
       29 GETIMPORT                        R1 K8 [require]
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R2 R2 K9 ["Packages"]
       34 GETTABLEKS                       R2 R2 K10 ["DeveloperTools"]
       36 CALL                             R1 1 1
       37 GETTABLEKS                       R1 R1 K11 ["forPlugin"]
       39 GETUPVAL                         R2 4
       40 GETTABLEKS                       R2 R2 K12 ["Name"]
       42 GETIMPORT                        R3 K5 [plugin]
       44 CALL                             R1 2 1
       45 SETUPVAL                         R1 2
       46 GETUPVAL                         R1 2
       47 GETIMPORT                        R3 K5 [plugin]
       49 NAMECALL                         R1 R1 K13 ["addPluginRouter"]
       51 CALL                             R1 2 0
       52 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Common"]
       11 GETTABLEKS                       R2 R2 K6 ["defineLuaFlags"]
       13 CALL                             R1 1 0
       14 GETIMPORT                        R1 K4 [require]
       16 GETTABLEKS                       R2 R0 K7 ["Packages"]
       18 GETTABLEKS                       R2 R2 K8 ["TestLoader"]
       20 CALL                             R1 1 1
       21 GETTABLEKS                       R2 R1 K9 ["getDebugFlags"]
       23 LOADK                            R3 K10 ["Debugger"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K11 ["RunTests"]
       27 JUMPIF                           R3 ; [+6]
       28 GETTABLEKS                       R3 R2 K12 ["RunRhodiumTests"]
       30 JUMPIF                           R3 ; [+3]
       31 GETTABLEKS                       R3 R2 K13 ["RunUnitTests"]
       33 JUMPIFNOT                        R3 ; [+5]
       34 GETIMPORT                        R3 K15 [_G]
       36 LOADB                            R4 1
       37 SETTABLEKS                       R4 R3 K16 ["__ROACT_17_COMPAT_LEGACY_ROOT__"]
       39 GETTABLEKS                       R3 R1 K17 ["launch"]
       41 LOADK                            R4 K10 ["Debugger"]
       42 GETTABLEKS                       R5 R0 K18 ["Src"]
       44 CALL                             R3 2 0
       45 GETTABLEKS                       R3 R1 K19 ["isCli"]
       47 CALL                             R3 0 1
       48 JUMPIFNOT                        R3 ; [+1]
       49 RETURN                           R0 0
       50 GETIMPORT                        R3 K21 [plugin]
       52 GETTABLEKS                       R3 R3 K22 ["MultipleDocumentInterfaceInstance"]
       54 GETIMPORT                        R4 K1 [script]
       56 GETTABLEKS                       R4 R4 K2 ["Parent"]
       58 GETTABLEKS                       R4 R4 K2 ["Parent"]
       60 GETTABLEKS                       R4 R4 K5 ["Common"]
       62 GETIMPORT                        R5 K4 [require]
       64 GETTABLEKS                       R6 R4 K23 ["commonInit"]
       66 CALL                             R5 1 1
       67 DUPCLOSURE                       R7 K24 [PROTO_0]
       68 FASTPCALL                        pcall 1 ; [+2]
       69 GETIMPORT                        R6 K26 [pcall]
       71 CALL                             R6 1 2
       72 JUMPIF                           R6 ; [+1]
       73 LOADB                            R7 0
       74 LOADNIL                          R8
       75 NEWCLOSURE                       R9 P1
       76 CAPTURE                          REF R7
       77 CAPTURE                          REF R8
       78 CAPTURE                          VAL R0
       79 NEWCLOSURE                       R10 P2
       80 CAPTURE                          VAL R5
       81 CAPTURE                          VAL R3
       82 CAPTURE                          REF R8
       83 CAPTURE                          REF R7
       84 CAPTURE                          VAL R0
       85 MOVE                             R11 R10
       86 CALL                             R11 0 0
       87 CLOSEUPVALS                      R7
       88 RETURN                           R0 0
