PROTO_0:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["Name"]
        5 SETTABLEKS                       R1 R0 K2 ["Name"]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K3 ["createElement"]
       10 GETUPVAL                         R1 2
       11 DUPTABLE                         R2 K5 [{"Plugin"}]
       12 GETIMPORT                        R3 K1 [plugin]
       14 SETTABLEKS                       R3 R2 K4 ["Plugin"]
       16 CALL                             R0 2 1
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K6 ["mount"]
       20 MOVE                             R2 R0
       21 CALL                             R1 1 1
       22 SETUPVAL                         R1 3
       23 GETUPVAL                         R1 4
       24 JUMPIFNOT                        R1 ; [+27]
       25 GETUPVAL                         R1 5
       26 JUMPIFNOT                        R1 ; [+6]
       27 GETUPVAL                         R1 5
       28 NAMECALL                         R1 R1 K7 ["destroy"]
       30 CALL                             R1 1 0
       31 LOADNIL                          R1
       32 SETUPVAL                         R1 5
       33 GETIMPORT                        R1 K9 [require]
       35 GETUPVAL                         R2 0
       36 GETTABLEKS                       R2 R2 K10 ["Packages"]
       38 GETTABLEKS                       R2 R2 K11 ["DeveloperTools"]
       40 CALL                             R1 1 1
       41 GETTABLEKS                       R1 R1 K12 ["forStandalonePlugin"]
       43 GETUPVAL                         R2 0
       44 GETTABLEKS                       R2 R2 K2 ["Name"]
       46 GETIMPORT                        R3 K1 [plugin]
       48 NEWTABLE                         R4 0 0
       50 CALL                             R1 3 1
       51 SETUPVAL                         R1 5
       52 GETUPVAL                         R1 5
       53 JUMPIFNOT                        R1 ; [+6]
       54 GETUPVAL                         R1 5
       55 LOADK                            R3 K13 ["Roact tree"]
       56 GETUPVAL                         R4 3
       57 NAMECALL                         R1 R1 K14 ["addRoactTree"]
       59 CALL                             R1 3 0
       60 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["destroy"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 JUMPIFNOT                        R0 ; [+7]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K1 ["unmount"]
       13 GETUPVAL                         R1 1
       14 CALL                             R0 1 0
       15 LOADNIL                          R0
       16 SETUPVAL                         R0 1
       17 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETTABLEKS                       R0 R0 K4 ["Parent"]
       11 GETIMPORT                        R1 K3 [script]
       13 GETTABLEKS                       R1 R1 K4 ["Parent"]
       15 GETTABLEKS                       R1 R1 K4 ["Parent"]
       17 GETTABLEKS                       R1 R1 K5 ["Common"]
       19 GETIMPORT                        R2 K7 [require]
       21 GETTABLEKS                       R3 R1 K8 ["defineLuaFlags"]
       23 CALL                             R2 1 0
       24 GETIMPORT                        R2 K7 [require]
       26 GETTABLEKS                       R3 R0 K9 ["Packages"]
       28 GETTABLEKS                       R3 R3 K10 ["TestLoader"]
       30 CALL                             R2 1 1
       31 GETTABLEKS                       R3 R2 K11 ["getDebugFlags"]
       33 LOADK                            R4 K12 ["Debugger"]
       34 CALL                             R3 1 1
       35 GETTABLEKS                       R4 R3 K13 ["RunTests"]
       37 JUMPIF                           R4 ; [+6]
       38 GETTABLEKS                       R4 R3 K14 ["RunRhodiumTests"]
       40 JUMPIF                           R4 ; [+3]
       41 GETTABLEKS                       R4 R3 K15 ["RunUnitTests"]
       43 JUMPIFNOT                        R4 ; [+5]
       44 GETIMPORT                        R4 K17 [_G]
       46 LOADB                            R5 1
       47 SETTABLEKS                       R5 R4 K18 ["__ROACT_17_COMPAT_LEGACY_ROOT__"]
       49 GETTABLEKS                       R4 R2 K19 ["launch"]
       51 LOADK                            R5 K12 ["Debugger"]
       52 GETTABLEKS                       R6 R0 K20 ["Src"]
       54 CALL                             R4 2 0
       55 GETTABLEKS                       R4 R2 K21 ["isCli"]
       57 CALL                             R4 0 1
       58 JUMPIFNOT                        R4 ; [+1]
       59 RETURN                           R0 0
       60 GETIMPORT                        R4 K23 [game]
       62 LOADK                            R6 K24 ["DebuggerUIService"]
       63 NAMECALL                         R4 R4 K25 ["FindService"]
       65 CALL                             R4 2 1
       66 JUMPIF                           R4 ; [+1]
       67 RETURN                           R0 0
       68 GETIMPORT                        R4 K7 [require]
       70 GETTABLEKS                       R5 R1 K26 ["commonInit"]
       72 CALL                             R4 1 1
       73 MOVE                             R5 R4
       74 CALL                             R5 0 0
       75 GETIMPORT                        R5 K23 [game]
       77 LOADK                            R7 K27 ["StudioService"]
       78 NAMECALL                         R5 R5 K28 ["GetService"]
       80 CALL                             R5 2 1
       81 NAMECALL                         R5 R5 K29 ["HasInternalPermission"]
       83 CALL                             R5 1 1
       84 GETIMPORT                        R6 K7 [require]
       86 GETTABLEKS                       R7 R0 K9 ["Packages"]
       88 GETTABLEKS                       R7 R7 K30 ["Roact"]
       90 CALL                             R6 1 1
       91 GETIMPORT                        R7 K7 [require]
       93 GETTABLEKS                       R8 R0 K20 ["Src"]
       95 GETTABLEKS                       R8 R8 K31 ["MainPlugin"]
       97 CALL                             R7 1 1
       98 LOADNIL                          R8
       99 LOADNIL                          R9
      100 NEWCLOSURE                       R10 P0
      101 CAPTURE                          VAL R0
      102 CAPTURE                          VAL R6
      103 CAPTURE                          VAL R7
      104 CAPTURE                          REF R8
      105 CAPTURE                          VAL R5
      106 CAPTURE                          REF R9
      107 NEWCLOSURE                       R11 P1
      108 CAPTURE                          REF R9
      109 CAPTURE                          REF R8
      110 CAPTURE                          VAL R6
      111 GETIMPORT                        R12 K1 [plugin]
      113 GETTABLEKS                       R12 R12 K32 ["Unloading"]
      115 MOVE                             R14 R11
      116 NAMECALL                         R12 R12 K33 ["Connect"]
      118 CALL                             R12 2 0
      119 MOVE                             R12 R10
      120 CALL                             R12 0 0
      121 CLOSEUPVALS                      R8
      122 RETURN                           R0 0
