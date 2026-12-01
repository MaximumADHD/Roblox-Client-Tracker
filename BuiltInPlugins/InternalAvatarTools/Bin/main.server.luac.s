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
       24 JUMPIFNOT                        R1 ; [+6]
       25 GETUPVAL                         R1 4
       26 LOADK                            R3 K7 ["Roact tree"]
       27 GETUPVAL                         R4 3
       28 NAMECALL                         R1 R1 K8 ["addRoactTree"]
       30 CALL                             R1 3 0
       31 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["destroy"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+7]
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["unmount"]
       11 GETUPVAL                         R1 1
       12 CALL                             R0 1 0
       13 LOADNIL                          R0
       14 SETUPVAL                         R0 1
       15 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["defineLuaFlags"]
        9 CALL                             R0 1 0
       10 GETIMPORT                        R0 K1 [require]
       12 GETIMPORT                        R1 K3 [script]
       14 GETTABLEKS                       R1 R1 K4 ["Parent"]
       16 GETTABLEKS                       R1 R1 K4 ["Parent"]
       18 GETTABLEKS                       R1 R1 K6 ["Packages"]
       20 GETTABLEKS                       R1 R1 K7 ["TestLoader"]
       22 CALL                             R0 1 1
       23 GETTABLEKS                       R1 R0 K8 ["launch"]
       25 LOADK                            R2 K9 ["InternalAvatarTools"]
       26 GETIMPORT                        R3 K3 [script]
       28 GETTABLEKS                       R3 R3 K4 ["Parent"]
       30 GETTABLEKS                       R3 R3 K4 ["Parent"]
       32 GETTABLEKS                       R3 R3 K10 ["Src"]
       34 CALL                             R1 2 0
       35 GETTABLEKS                       R1 R0 K11 ["isCli"]
       37 CALL                             R1 0 1
       38 JUMPIFNOT                        R1 ; [+1]
       39 RETURN                           R0 0
       40 GETIMPORT                        R1 K13 [plugin]
       42 JUMPIF                           R1 ; [+1]
       43 RETURN                           R0 0
       44 GETIMPORT                        R1 K15 [game]
       46 LOADK                            R3 K16 ["DebugAvatarInternalToolsPlugin"]
       47 NAMECALL                         R1 R1 K17 ["GetFastFlag"]
       49 CALL                             R1 2 1
       50 JUMPIF                           R1 ; [+1]
       51 RETURN                           R0 0
       52 DUPCLOSURE                       R2 K18 [PROTO_0]
       53 FASTPCALL                        pcall 1 ; [+2]
       54 GETIMPORT                        R1 K20 [pcall]
       56 CALL                             R1 1 2
       57 JUMPIFNOT                        R1 ; [+1]
       58 JUMPIF                           R2 ; [+1]
       59 RETURN                           R0 0
       60 GETIMPORT                        R3 K3 [script]
       62 GETTABLEKS                       R3 R3 K4 ["Parent"]
       64 GETTABLEKS                       R3 R3 K4 ["Parent"]
       66 GETIMPORT                        R4 K1 [require]
       68 GETTABLEKS                       R5 R3 K10 ["Src"]
       70 GETTABLEKS                       R5 R5 K21 ["Util"]
       72 GETTABLEKS                       R5 R5 K22 ["DebugFlags"]
       74 CALL                             R4 1 1
       75 GETTABLEKS                       R5 R4 K23 ["RunTests"]
       77 CALL                             R5 0 1
       78 JUMPIFNOT                        R5 ; [+1]
       79 RETURN                           R0 0
       80 GETIMPORT                        R6 K1 [require]
       82 GETIMPORT                        R7 K3 [script]
       84 GETTABLEKS                       R7 R7 K4 ["Parent"]
       86 GETTABLEKS                       R7 R7 K24 ["commonInit"]
       88 CALL                             R6 1 1
       89 MOVE                             R7 R6
       90 CALL                             R7 0 0
       91 GETIMPORT                        R7 K1 [require]
       93 GETTABLEKS                       R8 R3 K6 ["Packages"]
       95 GETTABLEKS                       R8 R8 K25 ["Roact"]
       97 CALL                             R7 1 1
       98 GETIMPORT                        R8 K1 [require]
      100 GETTABLEKS                       R9 R3 K10 ["Src"]
      102 GETTABLEKS                       R9 R9 K26 ["MainPlugin"]
      104 CALL                             R8 1 1
      105 LOADNIL                          R9
      106 LOADNIL                          R10
      107 JUMPIFNOT                        R2 ; [+15]
      108 GETIMPORT                        R11 K1 [require]
      110 GETTABLEKS                       R12 R3 K6 ["Packages"]
      112 GETTABLEKS                       R12 R12 K27 ["DeveloperTools"]
      114 CALL                             R11 1 1
      115 GETTABLEKS                       R11 R11 K28 ["forPlugin"]
      117 GETTABLEKS                       R12 R3 K29 ["Name"]
      119 GETIMPORT                        R13 K13 [plugin]
      121 CALL                             R11 2 1
      122 MOVE                             R10 R11
      123 NEWCLOSURE                       R11 P1
      124 CAPTURE                          VAL R3
      125 CAPTURE                          VAL R7
      126 CAPTURE                          VAL R8
      127 CAPTURE                          REF R9
      128 CAPTURE                          REF R10
      129 GETIMPORT                        R12 K13 [plugin]
      131 GETTABLEKS                       R12 R12 K30 ["Unloading"]
      133 NEWCLOSURE                       R14 P2
      134 CAPTURE                          REF R10
      135 CAPTURE                          REF R9
      136 CAPTURE                          VAL R7
      137 NAMECALL                         R12 R12 K31 ["Connect"]
      139 CALL                             R12 2 0
      140 MOVE                             R12 R11
      141 CALL                             R12 0 0
      142 CLOSEUPVALS                      R9
      143 RETURN                           R0 0
