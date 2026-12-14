MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateTexturePreviewRequestModel"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 DUPTABLE                         R4 K20 [{"assetId", "adminOptions", "textPrompt", "model", "n", "seed", "temperature", "controlStrength", "resolution", "cameraExtrinsic", "cameraIntrinsic", "partialResults", "previewResolution", "imageAssetId"}]
       14 GETTABLEKS                       R5 R1 K21 ["constrain"]
       16 GETTABLEKS                       R6 R1 K22 ["Integer"]
       18 DUPTABLE                         R7 K25 [{["minimum"] = 1}]
       19 CALL                             R5 2 1
       20 SETTABLEKS                       R5 R4 K6 ["assetId"]
       22 GETTABLEKS                       R5 R1 K26 ["dictOf"]
       24 GETTABLEKS                       R6 R1 K27 ["String"]
       26 CALL                             R5 1 1
       27 SETTABLEKS                       R5 R4 K7 ["adminOptions"]
       29 GETTABLEKS                       R5 R1 K27 ["String"]
       31 SETTABLEKS                       R5 R4 K8 ["textPrompt"]
       33 SETTABLEKS                       R2 R4 K9 ["model"]
       35 GETTABLEKS                       R5 R1 K21 ["constrain"]
       37 GETTABLEKS                       R6 R1 K22 ["Integer"]
       39 DUPTABLE                         R7 K30 [{["maximum"] = 8, ["minimum"] = 1}]
       40 CALL                             R5 2 1
       41 SETTABLEKS                       R5 R4 K10 ["n"]
       43 GETTABLEKS                       R5 R1 K21 ["constrain"]
       45 GETTABLEKS                       R6 R1 K22 ["Integer"]
       47 DUPTABLE                         R7 K33 [{["maximum"] = 2147483640, ["minimum"] = 0}]
       48 CALL                             R5 2 1
       49 SETTABLEKS                       R5 R4 K11 ["seed"]
       51 GETTABLEKS                       R5 R1 K21 ["constrain"]
       53 GETTABLEKS                       R6 R1 K34 ["Number"]
       55 DUPTABLE                         R7 K36 [{["maximum"] = 2, ["minimum"] = 0}]
       56 CALL                             R5 2 1
       57 SETTABLEKS                       R5 R4 K12 ["temperature"]
       59 GETTABLEKS                       R5 R1 K21 ["constrain"]
       61 GETTABLEKS                       R6 R1 K34 ["Number"]
       63 DUPTABLE                         R7 K38 [{["maximum"] = 20}]
       64 CALL                             R5 2 1
       65 SETTABLEKS                       R5 R4 K13 ["controlStrength"]
       67 GETTABLEKS                       R5 R1 K21 ["constrain"]
       69 GETTABLEKS                       R6 R1 K22 ["Integer"]
       71 DUPTABLE                         R7 K41 [{["maximum"] = 1024, ["minimum"] = 256}]
       72 CALL                             R5 2 1
       73 SETTABLEKS                       R5 R4 K14 ["resolution"]
       75 GETTABLEKS                       R5 R1 K21 ["constrain"]
       77 GETTABLEKS                       R6 R1 K42 ["arrayOf"]
       79 GETTABLEKS                       R7 R1 K34 ["Number"]
       81 CALL                             R6 1 1
       82 DUPTABLE                         R7 K46 [{["maxItems"] = 16, ["minItems"] = 16}]
       83 CALL                             R5 2 1
       84 SETTABLEKS                       R5 R4 K15 ["cameraExtrinsic"]
       86 GETTABLEKS                       R5 R1 K21 ["constrain"]
       88 GETTABLEKS                       R6 R1 K42 ["arrayOf"]
       90 GETTABLEKS                       R7 R1 K34 ["Number"]
       92 CALL                             R6 1 1
       93 DUPTABLE                         R7 K48 [{["maxItems"] = 9, ["minItems"] = 9}]
       94 CALL                             R5 2 1
       95 SETTABLEKS                       R5 R4 K16 ["cameraIntrinsic"]
       97 GETTABLEKS                       R5 R1 K49 ["Boolean"]
       99 SETTABLEKS                       R5 R4 K17 ["partialResults"]
      101 GETTABLEKS                       R5 R1 K21 ["constrain"]
      103 GETTABLEKS                       R6 R1 K22 ["Integer"]
      105 DUPTABLE                         R7 K50 [{["maximum"] = 1024, ["minimum"] = 16}]
      106 CALL                             R5 2 1
      107 SETTABLEKS                       R5 R4 K18 ["previewResolution"]
      109 GETTABLEKS                       R5 R1 K21 ["constrain"]
      111 GETTABLEKS                       R6 R1 K22 ["Integer"]
      113 DUPTABLE                         R7 K25 [{["minimum"] = 1}]
      114 CALL                             R5 2 1
      115 SETTABLEKS                       R5 R4 K19 ["imageAssetId"]
      117 CALL                             R3 1 -1
      118 RETURN                           R3 -1
