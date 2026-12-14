PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["model"]
        3 JUMPIFNOT                        R1 ; [+14]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["createElement"]
        8 GETUPVAL                         R2 3
        9 DUPTABLE                         R3 K2 [{"model"}]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K0 ["model"]
       13 SETTABLEKS                       R4 R3 K0 ["model"]
       15 CALL                             R1 2 -1
       16 CALL                             R0 -1 1
       17 RETURN                           R0 1
       18 LOADNIL                          R0
       19 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K2 ["generation"]
        9 GETUPVAL                         R3 2
       10 JUMPIFNOT                        R2 ; [+3]
       11 GETTABLEKS                       R4 R2 K3 ["modelRbxmUrl"]
       13 JUMP                             ; [+1]
       14 LOADNIL                          R4
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K4 ["getOutputStatusKey"]
       19 MOVE                             R5 R2
       20 CALL                             R4 1 1
       21 GETUPVAL                         R5 3
       22 GETTABLEKS                       R5 R5 K5 ["getOutputPreviewKey"]
       24 MOVE                             R6 R2
       25 CALL                             R5 1 1
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K6 ["useMemo"]
       29 NEWCLOSURE                       R7 P0
       30 CAPTURE                          VAL R3
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          UPVAL U5
       34 NEWTABLE                         R8 0 1
       36 GETTABLEKS                       R9 R3 K7 ["model"]
       38 SETLIST                          R8 R9 1 [1]
       40 CALL                             R6 2 1
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K8 ["createElement"]
       44 GETUPVAL                         R8 6
       45 DUPTABLE                         R9 K19 [{"prompt", "detailsText", "inputsTitle", "inputImage", "outputTitle", "outputStatusText", "outputText", "isOutputInProgress", "completedContent", "LayoutOrder"}]
       46 GETTABLEKS                       R10 R0 K9 ["prompt"]
       48 SETTABLEKS                       R10 R9 K9 ["prompt"]
       50 JUMPIFNOT                        R2 ; [+17]
       51 LOADK                            R12 K20 ["MeshGenPanel"]
       52 LOADK                            R13 K21 ["Details"]
       53 DUPTABLE                         R14 K24 [{"modelName", "count"}]
       54 GETTABLEKS                       R15 R0 K22 ["modelName"]
       56 SETTABLEKS                       R15 R14 K22 ["modelName"]
       58 GETUPVAL                         R15 7
       59 GETTABLEKS                       R16 R2 K25 ["maxTriangles"]
       61 CALL                             R15 1 1
       62 SETTABLEKS                       R15 R14 K23 ["count"]
       64 NAMECALL                         R10 R1 K26 ["getText"]
       66 CALL                             R10 4 1
       67 JUMP                             ; [+2]
       68 GETTABLEKS                       R10 R0 K22 ["modelName"]
       70 SETTABLEKS                       R10 R9 K10 ["detailsText"]
       72 LOADK                            R12 K20 ["MeshGenPanel"]
       73 LOADK                            R13 K27 ["Inputs"]
       74 NAMECALL                         R10 R1 K26 ["getText"]
       76 CALL                             R10 3 1
       77 SETTABLEKS                       R10 R9 K11 ["inputsTitle"]
       79 JUMPIFNOT                        R2 ; [+3]
       80 GETTABLEKS                       R10 R2 K28 ["referenceImage"]
       82 JUMP                             ; [+1]
       83 LOADNIL                          R10
       84 SETTABLEKS                       R10 R9 K12 ["inputImage"]
       86 LOADK                            R12 K20 ["MeshGenPanel"]
       87 LOADK                            R13 K29 ["Output"]
       88 NAMECALL                         R10 R1 K26 ["getText"]
       90 CALL                             R10 3 1
       91 SETTABLEKS                       R10 R9 K13 ["outputTitle"]
       93 JUMPIFNOT                        R4 ; [+6]
       94 LOADK                            R12 K20 ["MeshGenPanel"]
       95 MOVE                             R13 R4
       96 NAMECALL                         R10 R1 K26 ["getText"]
       98 CALL                             R10 3 1
       99 JUMP                             ; [+1]
      100 LOADK                            R10 K30 [""]
      101 SETTABLEKS                       R10 R9 K14 ["outputStatusText"]
      103 JUMPIFNOT                        R2 ; [+6]
      104 GETTABLEKS                       R11 R2 K31 ["errorMessage"]
      106 JUMPIFNOT                        R11 ; [+3]
      107 GETTABLEKS                       R10 R2 K31 ["errorMessage"]
      109 JUMP                             ; [+13]
      110 GETTABLEKS                       R11 R3 K7 ["model"]
      112 JUMPIFNOT                        R11 ; [+2]
      113 LOADNIL                          R10
      114 JUMP                             ; [+8]
      115 JUMPIFNOT                        R5 ; [+6]
      116 LOADK                            R12 K20 ["MeshGenPanel"]
      117 MOVE                             R13 R5
      118 NAMECALL                         R10 R1 K26 ["getText"]
      120 CALL                             R10 3 1
      121 JUMP                             ; [+1]
      122 LOADK                            R10 K30 [""]
      123 SETTABLEKS                       R10 R9 K15 ["outputText"]
      125 GETUPVAL                         R10 8
      126 GETTABLEKS                       R10 R10 K32 ["isInProgress"]
      128 MOVE                             R11 R2
      129 CALL                             R10 1 1
      130 SETTABLEKS                       R10 R9 K16 ["isOutputInProgress"]
      132 SETTABLEKS                       R6 R9 K17 ["completedContent"]
      134 GETTABLEKS                       R10 R0 K18 ["LayoutOrder"]
      136 SETTABLEKS                       R10 R9 K18 ["LayoutOrder"]
      138 CALL                             R7 2 -1
      139 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["CompletionContent"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["StudioFoundation"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R2 R2 K11 ["Contexts"]
       25 GETTABLEKS                       R2 R2 K12 ["Localization"]
       27 GETIMPORT                        R3 K5 [require]
       29 GETIMPORT                        R4 K1 [script]
       31 GETTABLEKS                       R4 R4 K13 ["Parent"]
       33 GETTABLEKS                       R4 R4 K14 ["MeshGenPanelUtils"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K15 ["Util"]
       42 GETTABLEKS                       R5 R5 K16 ["MeshGenViewModel"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETIMPORT                        R6 K1 [script]
       49 GETTABLEKS                       R6 R6 K13 ["Parent"]
       51 GETTABLEKS                       R6 R6 K17 ["ModelPreview"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K9 ["Packages"]
       58 GETTABLEKS                       R7 R7 K18 ["React"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Src"]
       65 GETTABLEKS                       R8 R8 K15 ["Util"]
       67 GETTABLEKS                       R8 R8 K19 ["as"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K6 ["Src"]
       74 GETTABLEKS                       R9 R9 K15 ["Util"]
       76 GETTABLEKS                       R9 R9 K20 ["formatCount"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K6 ["Src"]
       83 GETTABLEKS                       R10 R10 K21 ["Hooks"]
       85 GETTABLEKS                       R10 R10 K22 ["useGeneratedModel"]
       87 CALL                             R9 1 1
       88 DUPCLOSURE                       R10 K23 [PROTO_1]
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R7
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R1
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R4
       98 GETTABLEKS                       R11 R6 K24 ["memo"]
      100 MOVE                             R12 R10
      101 CALL                             R11 1 -1
      102 RETURN                           R11 -1
