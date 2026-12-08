PROTO_0:
        0 GETIMPORT                        R0 K1 [plugin]
        2 LOADK                            R1 K2 ["DeveloperInspector"]
        3 SETTABLEKS                       R1 R0 K3 ["Name"]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["createElement"]
        8 GETUPVAL                         R1 1
        9 DUPTABLE                         R2 K6 [{"Plugin"}]
       10 GETIMPORT                        R3 K1 [plugin]
       12 SETTABLEKS                       R3 R2 K5 ["Plugin"]
       14 CALL                             R0 2 1
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K7 ["mount"]
       18 MOVE                             R2 R0
       19 CALL                             R1 1 1
       20 SETUPVAL                         R1 2
       21 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["unmount"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 LOADNIL                          R0
        8 SETUPVAL                         R0 0
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["defineLuaFlags"]
        9 CALL                             R0 1 0
       10 GETIMPORT                        R0 K3 [script]
       12 GETTABLEKS                       R0 R0 K4 ["Parent"]
       14 GETTABLEKS                       R0 R0 K4 ["Parent"]
       16 GETIMPORT                        R1 K1 [require]
       18 GETTABLEKS                       R2 R0 K6 ["Packages"]
       20 GETTABLEKS                       R2 R2 K7 ["TestLoader"]
       22 CALL                             R1 1 1
       23 GETTABLEKS                       R2 R1 K8 ["launch"]
       25 LOADK                            R3 K9 ["DeveloperInspector"]
       26 GETTABLEKS                       R4 R0 K10 ["Src"]
       28 CALL                             R2 2 0
       29 GETTABLEKS                       R2 R1 K11 ["isCli"]
       31 CALL                             R2 0 1
       32 JUMPIFNOT                        R2 ; [+1]
       33 RETURN                           R0 0
       34 GETIMPORT                        R2 K13 [plugin]
       36 JUMPIF                           R2 ; [+1]
       37 RETURN                           R0 0
       38 GETIMPORT                        R2 K15 [game]
       40 LOADK                            R4 K16 ["StudioService"]
       41 NAMECALL                         R2 R2 K17 ["GetService"]
       43 CALL                             R2 2 1
       44 NAMECALL                         R2 R2 K18 ["HasInternalPermission"]
       46 CALL                             R2 1 1
       47 JUMPIF                           R2 ; [+1]
       48 RETURN                           R0 0
       49 GETIMPORT                        R2 K1 [require]
       51 GETTABLEKS                       R3 R0 K10 ["Src"]
       53 GETTABLEKS                       R3 R3 K19 ["Util"]
       55 GETTABLEKS                       R3 R3 K20 ["DebugFlags"]
       57 CALL                             R2 1 1
       58 GETTABLEKS                       R3 R2 K21 ["RunningUnderCLI"]
       60 CALL                             R3 0 1
       61 JUMPIFNOT                        R3 ; [+1]
       62 RETURN                           R0 0
       63 GETIMPORT                        R3 K1 [require]
       65 GETTABLEKS                       R4 R0 K10 ["Src"]
       67 GETTABLEKS                       R4 R4 K19 ["Util"]
       69 GETTABLEKS                       R4 R4 K22 ["commonInit"]
       71 CALL                             R3 1 1
       72 MOVE                             R4 R3
       73 CALL                             R4 0 0
       74 GETIMPORT                        R4 K1 [require]
       76 GETTABLEKS                       R5 R0 K10 ["Src"]
       78 GETTABLEKS                       R5 R5 K23 ["MainPlugin"]
       80 CALL                             R4 1 1
       81 LOADNIL                          R5
       82 GETIMPORT                        R6 K1 [require]
       84 GETTABLEKS                       R7 R0 K6 ["Packages"]
       86 GETTABLEKS                       R7 R7 K24 ["Roact"]
       88 CALL                             R6 1 1
       89 NEWCLOSURE                       R7 P0
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R4
       92 CAPTURE                          REF R5
       93 GETIMPORT                        R8 K13 [plugin]
       95 GETTABLEKS                       R8 R8 K25 ["Unloading"]
       97 NEWCLOSURE                       R10 P1
       98 CAPTURE                          REF R5
       99 CAPTURE                          VAL R6
      100 NAMECALL                         R8 R8 K26 ["Connect"]
      102 CALL                             R8 2 0
      103 GETIMPORT                        R8 K13 [plugin]
      105 LOADK                            R9 K9 ["DeveloperInspector"]
      106 SETTABLEKS                       R9 R8 K27 ["Name"]
      108 GETTABLEKS                       R8 R6 K28 ["createElement"]
      110 MOVE                             R9 R4
      111 DUPTABLE                         R10 K30 [{"Plugin"}]
      112 GETIMPORT                        R11 K13 [plugin]
      114 SETTABLEKS                       R11 R10 K29 ["Plugin"]
      116 CALL                             R8 2 1
      117 GETTABLEKS                       R9 R6 K31 ["mount"]
      119 MOVE                             R10 R8
      120 CALL                             R9 1 1
      121 MOVE                             R5 R9
      122 CLOSEUPVALS                      R5
      123 RETURN                           R0 0
