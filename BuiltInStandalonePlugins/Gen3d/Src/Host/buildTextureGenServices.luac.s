PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 2
        2 GETUPVAL                         R3 1
        3 GETUPVAL                         R4 2
        4 CALL                             R4 0 1
        5 CALL                             R3 1 1
        6 DUPTABLE                         R4 K1 [{"debugLog"}]
        7 GETUPVAL                         R5 3
        8 GETTABLEKS                       R5 R5 K2 ["getFFlagTextureGenDebugLog"]
       10 CALL                             R5 0 1
       11 SETTABLEKS                       R5 R4 K0 ["debugLog"]
       13 SETTABLEKS                       R4 R3 K3 ["capabilities"]
       15 DUPTABLE                         R4 K11 [{"selection", "instances", "textureGeneration", "meshGen", "preview", "recording", "eventLogger"}]
       16 GETUPVAL                         R5 4
       17 CALL                             R5 0 1
       18 SETTABLEKS                       R5 R4 K4 ["selection"]
       20 SETTABLEKS                       R1 R4 K5 ["instances"]
       22 SETTABLEKS                       R3 R4 K6 ["textureGeneration"]
       24 GETUPVAL                         R5 5
       25 CALL                             R5 0 1
       26 SETTABLEKS                       R5 R4 K7 ["meshGen"]
       28 GETUPVAL                         R5 6
       29 MOVE                             R6 R0
       30 CALL                             R5 1 1
       31 SETTABLEKS                       R5 R4 K8 ["preview"]
       33 GETUPVAL                         R5 7
       34 CALL                             R5 0 1
       35 SETTABLEKS                       R5 R4 K9 ["recording"]
       37 GETUPVAL                         R5 8
       38 CALL                             R5 0 1
       39 SETTABLEKS                       R5 R4 K10 ["eventLogger"]
       41 DUPTABLE                         R5 K14 [{"registerInstance", "destroy"}]
       42 GETTABLEKS                       R6 R2 K15 ["register"]
       44 SETTABLEKS                       R6 R5 K12 ["registerInstance"]
       46 GETTABLEKS                       R6 R2 K13 ["destroy"]
       48 SETTABLEKS                       R6 R5 K13 ["destroy"]
       50 RETURN                           R4 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Bin"]
       18 GETTABLEKS                       R3 R3 K9 ["Common"]
       20 GETTABLEKS                       R3 R3 K10 ["defineLuaFlags"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Src"]
       27 GETTABLEKS                       R4 R4 K12 ["Host"]
       29 GETTABLEKS                       R4 R4 K13 ["Services"]
       31 GETTABLEKS                       R4 R4 K14 ["createSelectionService"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Src"]
       38 GETTABLEKS                       R5 R5 K12 ["Host"]
       40 GETTABLEKS                       R5 R5 K13 ["Services"]
       42 GETTABLEKS                       R5 R5 K15 ["createEventLogger"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K11 ["Src"]
       49 GETTABLEKS                       R6 R6 K12 ["Host"]
       51 GETTABLEKS                       R6 R6 K13 ["Services"]
       53 GETTABLEKS                       R6 R6 K16 ["createInstancesService"]
       55 CALL                             R5 1 1
       56 GETIMPORT                        R6 K5 [require]
       58 GETTABLEKS                       R7 R0 K11 ["Src"]
       60 GETTABLEKS                       R7 R7 K12 ["Host"]
       62 GETTABLEKS                       R7 R7 K13 ["Services"]
       64 GETTABLEKS                       R7 R7 K17 ["createMeshGenService"]
       66 CALL                             R6 1 1
       67 GETIMPORT                        R7 K5 [require]
       69 GETTABLEKS                       R8 R0 K11 ["Src"]
       71 GETTABLEKS                       R8 R8 K12 ["Host"]
       73 GETTABLEKS                       R8 R8 K13 ["Services"]
       75 GETTABLEKS                       R8 R8 K18 ["createRecordingService"]
       77 CALL                             R7 1 1
       78 GETIMPORT                        R8 K5 [require]
       80 GETTABLEKS                       R9 R0 K11 ["Src"]
       82 GETTABLEKS                       R9 R9 K12 ["Host"]
       84 GETTABLEKS                       R9 R9 K13 ["Services"]
       86 GETTABLEKS                       R9 R9 K19 ["createPreviewService"]
       88 CALL                             R8 1 1
       89 GETIMPORT                        R9 K5 [require]
       91 GETTABLEKS                       R10 R0 K11 ["Src"]
       93 GETTABLEKS                       R10 R10 K12 ["Host"]
       95 GETTABLEKS                       R10 R10 K13 ["Services"]
       97 GETTABLEKS                       R10 R10 K20 ["createTextureGenerationService"]
       99 CALL                             R9 1 1
      100 GETIMPORT                        R10 K5 [require]
      102 GETTABLEKS                       R11 R0 K11 ["Src"]
      104 GETTABLEKS                       R11 R11 K12 ["Host"]
      106 GETTABLEKS                       R11 R11 K13 ["Services"]
      108 GETTABLEKS                       R11 R11 K21 ["withHintImageAssetUpload"]
      110 CALL                             R10 1 1
      111 DUPCLOSURE                       R11 K22 [PROTO_0]
      112 CAPTURE                          VAL R5
      113 CAPTURE                          VAL R10
      114 CAPTURE                          VAL R9
      115 CAPTURE                          VAL R2
      116 CAPTURE                          VAL R3
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R8
      119 CAPTURE                          VAL R7
      120 CAPTURE                          VAL R4
      121 RETURN                           R11 1
