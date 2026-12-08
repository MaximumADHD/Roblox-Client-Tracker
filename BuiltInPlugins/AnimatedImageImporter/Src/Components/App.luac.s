PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K2 [{[1] = "none"}]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 GETTABLEKS                       R2 R0 K1 ["initialScreen"]
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["useState"]
        9 GETTABLEKS                       R4 R0 K2 ["initialProblem"]
       11 CALL                             R3 1 2
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K3 ["useEventCallback"]
       15 NEWCLOSURE                       R6 P0
       16 CAPTURE                          VAL R2
       17 CALL                             R5 1 1
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K3 ["useEventCallback"]
       21 NEWCLOSURE                       R7 P1
       22 CAPTURE                          VAL R4
       23 CALL                             R6 1 1
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K4 ["createElement"]
       27 GETUPVAL                         R8 1
       28 GETTABLEKS                       R8 R8 K5 ["ContextStack"]
       30 DUPTABLE                         R9 K7 [{"providers"}]
       31 NEWTABLE                         R10 0 0
       33 SETTABLEKS                       R10 R9 K6 ["providers"]
       35 DUPTABLE                         R10 K10 [{"Screen", "ProblemDialog"}]
       36 GETTABLEKS                       R12 R1 K11 ["type"]
       38 JUMPIFNOTEQKS                    R12 K12 ["importer"] ; [+24]
       40 GETUPVAL                         R11 0
       41 GETTABLEKS                       R11 R11 K4 ["createElement"]
       43 GETUPVAL                         R12 2
       44 DUPTABLE                         R13 K18 [{"sources", "title", "fps", "close", "showProblem"}]
       45 GETTABLEKS                       R14 R1 K13 ["sources"]
       47 SETTABLEKS                       R14 R13 K13 ["sources"]
       49 GETTABLEKS                       R14 R1 K14 ["title"]
       51 SETTABLEKS                       R14 R13 K14 ["title"]
       53 GETTABLEKS                       R14 R1 K15 ["fps"]
       55 SETTABLEKS                       R14 R13 K15 ["fps"]
       57 SETTABLEKS                       R5 R13 K16 ["close"]
       59 SETTABLEKS                       R4 R13 K17 ["showProblem"]
       61 CALL                             R11 2 1
       62 JUMP                             ; [+48]
       63 GETTABLEKS                       R12 R1 K11 ["type"]
       65 JUMPIFNOTEQKS                    R12 K19 ["slicer"] ; [+18]
       67 GETUPVAL                         R11 0
       68 GETTABLEKS                       R11 R11 K4 ["createElement"]
       70 GETUPVAL                         R12 3
       71 DUPTABLE                         R13 K22 [{"source", "setScreen", "close", "showProblem"}]
       72 GETTABLEKS                       R14 R1 K20 ["source"]
       74 SETTABLEKS                       R14 R13 K20 ["source"]
       76 SETTABLEKS                       R2 R13 K21 ["setScreen"]
       78 SETTABLEKS                       R5 R13 K16 ["close"]
       80 SETTABLEKS                       R4 R13 K17 ["showProblem"]
       82 CALL                             R11 2 1
       83 JUMP                             ; [+27]
       84 GETTABLEKS                       R12 R1 K11 ["type"]
       86 JUMPIFNOTEQKS                    R12 K23 ["fileDialog"] ; [+14]
       88 GETUPVAL                         R11 0
       89 GETTABLEKS                       R11 R11 K4 ["createElement"]
       91 GETUPVAL                         R12 4
       92 DUPTABLE                         R13 K25 [{"setScreen", "onClose", "showProblem"}]
       93 SETTABLEKS                       R2 R13 K21 ["setScreen"]
       95 SETTABLEKS                       R5 R13 K24 ["onClose"]
       97 SETTABLEKS                       R4 R13 K17 ["showProblem"]
       99 CALL                             R11 2 1
      100 JUMP                             ; [+10]
      101 GETTABLEKS                       R12 R1 K11 ["type"]
      103 JUMPIFNOTEQKS                    R12 K26 ["none"] ; [+3]
      105 LOADNIL                          R11
      106 JUMP                             ; [+4]
      107 GETUPVAL                         R11 5
      108 GETTABLEKS                       R12 R1 K11 ["type"]
      110 CALL                             R11 1 1
      111 SETTABLEKS                       R11 R10 K8 ["Screen"]
      113 MOVE                             R11 R3
      114 JUMPIFNOT                        R11 ; [+10]
      115 GETUPVAL                         R11 0
      116 GETTABLEKS                       R11 R11 K4 ["createElement"]
      118 GETUPVAL                         R12 6
      119 DUPTABLE                         R13 K28 [{"problem", "onClose"}]
      120 SETTABLEKS                       R3 R13 K27 ["problem"]
      122 SETTABLEKS                       R6 R13 K24 ["onClose"]
      124 CALL                             R11 2 1
      125 SETTABLEKS                       R11 R10 K9 ["ProblemDialog"]
      127 CALL                             R7 3 -1
      128 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["FileDialog"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Components"]
       22 GETTABLEKS                       R3 R3 K9 ["Importer"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K7 ["Components"]
       31 GETTABLEKS                       R4 R4 K10 ["ProblemDialog"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Packages"]
       38 GETTABLEKS                       R5 R5 K12 ["React"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K11 ["Packages"]
       45 GETTABLEKS                       R6 R6 K13 ["ReactUtils"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K6 ["Src"]
       52 GETTABLEKS                       R7 R7 K7 ["Components"]
       54 GETTABLEKS                       R7 R7 K14 ["Slicer"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K6 ["Src"]
       61 GETTABLEKS                       R8 R8 K15 ["Types"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K6 ["Src"]
       68 GETTABLEKS                       R9 R9 K16 ["Libraries"]
       70 GETTABLEKS                       R9 R9 K17 ["exhaustiveMatch"]
       72 CALL                             R8 1 1
       73 DUPCLOSURE                       R9 K18 [PROTO_2]
       74 CAPTURE                          VAL R4
       75 CAPTURE                          VAL R5
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R6
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R3
       81 RETURN                           R9 1
