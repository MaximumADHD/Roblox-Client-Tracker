PROTO_0:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Name"]
        5 SETTABLEKS                       R1 R0 K2 ["Name"]
        7 GETUPVAL                         R0 1
        8 NAMECALL                         R0 R0 K3 ["IsRunning"]
       10 CALL                             R0 1 1
       11 JUMPIFNOT                        R0 ; [+11]
       12 GETIMPORT                        R0 K1 [plugin]
       14 GETTABLEKS                       R0 R0 K4 ["HostDataModelTypeIsCurrent"]
       16 JUMPIFNOT                        R0 ; [+6]
       17 GETUPVAL                         R0 3
       18 GETIMPORT                        R1 K1 [plugin]
       20 CALL                             R0 1 1
       21 SETUPVAL                         R0 2
       22 RETURN                           R0 0
       23 GETUPVAL                         R0 1
       24 NAMECALL                         R0 R0 K5 ["IsEdit"]
       26 CALL                             R0 1 1
       27 JUMPIFNOT                        R0 ; [+24]
       28 GETUPVAL                         R0 4
       29 GETTABLEKS                       R0 R0 K6 ["createElement"]
       31 GETUPVAL                         R1 5
       32 DUPTABLE                         R2 K8 [{"Plugin"}]
       33 GETIMPORT                        R3 K1 [plugin]
       35 SETTABLEKS                       R3 R2 K7 ["Plugin"]
       37 CALL                             R0 2 1
       38 GETUPVAL                         R1 6
       39 GETTABLEKS                       R1 R1 K9 ["createRoot"]
       41 GETIMPORT                        R2 K12 [Instance.new]
       43 LOADK                            R3 K13 ["Frame"]
       44 CALL                             R2 1 -1
       45 CALL                             R1 -1 1
       46 SETUPVAL                         R1 2
       47 GETUPVAL                         R1 2
       48 MOVE                             R3 R0
       49 NAMECALL                         R1 R1 K14 ["render"]
       51 CALL                             R1 2 0
       52 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 0
        3 LOADNIL                          R2
        4 NAMECALL                         R0 R0 K0 ["render"]
        6 CALL                             R0 2 0
        7 LOADNIL                          R0
        8 SETUPVAL                         R0 0
        9 GETIMPORT                        R0 K2 [game]
       11 LOADK                            R2 K3 ["StudioWidgetsService"]
       12 NAMECALL                         R0 R0 K4 ["GetService"]
       14 CALL                             R0 2 1
       15 NAMECALL                         R1 R0 K5 ["HideSpotlight"]
       17 CALL                             R1 1 0
       18 GETIMPORT                        R1 K7 [plugin]
       20 LOADK                            R3 K8 ["Spotlight"]
       21 NAMECALL                         R1 R1 K9 ["GetPluginComponent"]
       23 CALL                             R1 2 1
       24 NAMECALL                         R2 R1 K10 ["HideSpotlightAsync"]
       26 CALL                             R2 1 0
       27 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETTABLEKS                       R0 R0 K4 ["Parent"]
       11 GETTABLEKS                       R0 R0 K4 ["Parent"]
       13 GETIMPORT                        R1 K3 [script]
       15 GETTABLEKS                       R1 R1 K4 ["Parent"]
       17 GETTABLEKS                       R1 R1 K4 ["Parent"]
       19 GETTABLEKS                       R1 R1 K5 ["Common"]
       21 GETIMPORT                        R2 K7 [require]
       23 GETTABLEKS                       R3 R1 K8 ["defineLuaFlags"]
       25 CALL                             R2 1 0
       26 GETIMPORT                        R2 K7 [require]
       28 GETTABLEKS                       R3 R0 K9 ["Packages"]
       30 GETTABLEKS                       R3 R3 K10 ["TestLoader"]
       32 CALL                             R2 1 1
       33 GETTABLEKS                       R3 R2 K11 ["launch"]
       35 LOADK                            R4 K12 ["Tutorials"]
       36 GETTABLEKS                       R5 R0 K13 ["Src"]
       38 CALL                             R3 2 0
       39 GETTABLEKS                       R3 R2 K14 ["isCli"]
       41 CALL                             R3 0 1
       42 JUMPIFNOT                        R3 ; [+1]
       43 RETURN                           R0 0
       44 GETIMPORT                        R3 K16 [game]
       46 LOADK                            R5 K17 ["TutorialService"]
       47 NAMECALL                         R3 R3 K18 ["GetService"]
       49 CALL                             R3 2 1
       50 NAMECALL                         R4 R3 K19 ["ShouldLaunchTutorial"]
       52 CALL                             R4 1 1
       53 JUMPIF                           R4 ; [+1]
       54 RETURN                           R0 0
       55 GETIMPORT                        R5 K16 [game]
       57 LOADK                            R7 K20 ["RunService"]
       58 NAMECALL                         R5 R5 K18 ["GetService"]
       60 CALL                             R5 2 1
       61 LOADNIL                          R6
       62 GETIMPORT                        R7 K7 [require]
       64 GETTABLEKS                       R8 R0 K9 ["Packages"]
       66 GETTABLEKS                       R8 R8 K21 ["React"]
       68 CALL                             R7 1 1
       69 GETIMPORT                        R8 K7 [require]
       71 GETTABLEKS                       R9 R0 K9 ["Packages"]
       73 GETTABLEKS                       R9 R9 K22 ["ReactRoblox"]
       75 CALL                             R8 1 1
       76 GETIMPORT                        R9 K7 [require]
       78 GETTABLEKS                       R10 R0 K13 ["Src"]
       80 GETTABLEKS                       R10 R10 K23 ["Util"]
       82 GETTABLEKS                       R10 R10 K24 ["setupPlay"]
       84 CALL                             R9 1 1
       85 GETIMPORT                        R10 K7 [require]
       87 GETTABLEKS                       R11 R0 K13 ["Src"]
       89 GETTABLEKS                       R11 R11 K25 ["Components"]
       91 GETTABLEKS                       R11 R11 K26 ["AssetRoot"]
       93 CALL                             R10 1 1
       94 NEWCLOSURE                       R11 P0
       95 CAPTURE                          VAL R0
       96 CAPTURE                          VAL R5
       97 CAPTURE                          REF R6
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R8
      102 MOVE                             R12 R11
      103 CALL                             R12 0 0
      104 GETIMPORT                        R12 K1 [plugin]
      106 GETTABLEKS                       R12 R12 K27 ["Unloading"]
      108 NEWCLOSURE                       R14 P1
      109 CAPTURE                          REF R6
      110 NAMECALL                         R12 R12 K28 ["Connect"]
      112 CALL                             R12 2 0
      113 CLOSEUPVALS                      R6
      114 RETURN                           R0 0
