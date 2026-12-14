PROTO_0:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETTABLEKS                       R3 R1 K0 ["baseUrl"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETTABLEKS                       R2 R1 K0 ["baseUrl"]
        6 JUMP                             ; [+3]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["baseUrl"]
       10 JUMPIFNOT                        R1 ; [+6]
       11 GETTABLEKS                       R4 R1 K1 ["pathPrefix"]
       13 JUMPIFNOT                        R4 ; [+3]
       14 GETTABLEKS                       R3 R1 K1 ["pathPrefix"]
       16 JUMP                             ; [+3]
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K1 ["pathPrefix"]
       20 FASTCALL2K                       ASSERT R2 K2 ; [+5]
       22 MOVE                             R5 R2
       23 LOADK                            R6 K2 ["baseUrl is required: pass { baseUrl = ... } to new"]
       24 GETIMPORT                        R4 K4 [assert]
       26 CALL                             R4 2 0
       27 GETIMPORT                        R4 K7 [string.gsub]
       29 MOVE                             R5 R2
       30 LOADK                            R6 K8 ["/+$"]
       31 LOADK                            R7 K9 [""]
       32 CALL                             R4 3 1
       33 JUMPIFNOT                        R3 ; [+7]
       34 GETIMPORT                        R6 K11 [string.match]
       36 MOVE                             R7 R3
       37 LOADK                            R8 K12 ["^/*(.-)/*$"]
       38 CALL                             R6 2 1
       39 ORK                              R5 R6 K9 [""]
       40 JUMP                             ; [+1]
       41 LOADK                            R5 K9 [""]
       42 DUPTABLE                         R6 K14 [{"runtime", "baseUrl"}]
       43 SETTABLEKS                       R0 R6 K13 ["runtime"]
       45 JUMPIFEQKS                       R5 K9 [""] ; [+8]
       47 LOADK                            R7 K15 ["%*/%*"]
       48 MOVE                             R9 R4
       49 MOVE                             R10 R5
       50 NAMECALL                         R7 R7 K16 ["format"]
       52 CALL                             R7 3 1
       53 JUMP                             ; [+1]
       54 MOVE                             R7 R4
       55 SETTABLEKS                       R7 R6 K0 ["baseUrl"]
       57 GETIMPORT                        R7 K19 [table.freeze]
       59 DUPTABLE                         R8 K39 [{"Responses", "WorkflowBundleRun", "Upload", "Hunyuan3DV3ImageTo3D", "Hunyuan3DV3TextTo3D", "ImageGeneration", "SegmentMesh", "Meshy71ImageTo3D", "Meshy71MultiImageTo3D", "Meshy71TextTo3D", "ModelGeneration", "PrimitiveGeneration", "SceneGeneration", "SegmentationSuggestion", "TextureGeneration", "TexturePreview", "TripoH31ImageTo3D", "TripoH31MultiviewTo3D", "TripoH31TextTo3D"}]
       60 GETUPVAL                         R9 1
       61 GETTABLEKS                       R9 R9 K40 ["new"]
       63 MOVE                             R10 R6
       64 CALL                             R9 1 1
       65 SETTABLEKS                       R9 R8 K20 ["Responses"]
       67 GETUPVAL                         R9 2
       68 GETTABLEKS                       R9 R9 K40 ["new"]
       70 MOVE                             R10 R6
       71 CALL                             R9 1 1
       72 SETTABLEKS                       R9 R8 K21 ["WorkflowBundleRun"]
       74 GETUPVAL                         R9 3
       75 GETTABLEKS                       R9 R9 K40 ["new"]
       77 MOVE                             R10 R6
       78 CALL                             R9 1 1
       79 SETTABLEKS                       R9 R8 K22 ["Upload"]
       81 GETUPVAL                         R9 4
       82 GETTABLEKS                       R9 R9 K40 ["new"]
       84 MOVE                             R10 R6
       85 CALL                             R9 1 1
       86 SETTABLEKS                       R9 R8 K23 ["Hunyuan3DV3ImageTo3D"]
       88 GETUPVAL                         R9 5
       89 GETTABLEKS                       R9 R9 K40 ["new"]
       91 MOVE                             R10 R6
       92 CALL                             R9 1 1
       93 SETTABLEKS                       R9 R8 K24 ["Hunyuan3DV3TextTo3D"]
       95 GETUPVAL                         R9 6
       96 GETTABLEKS                       R9 R9 K40 ["new"]
       98 MOVE                             R10 R6
       99 CALL                             R9 1 1
      100 SETTABLEKS                       R9 R8 K25 ["ImageGeneration"]
      102 GETUPVAL                         R9 7
      103 GETTABLEKS                       R9 R9 K40 ["new"]
      105 MOVE                             R10 R6
      106 CALL                             R9 1 1
      107 SETTABLEKS                       R9 R8 K26 ["SegmentMesh"]
      109 GETUPVAL                         R9 8
      110 GETTABLEKS                       R9 R9 K40 ["new"]
      112 MOVE                             R10 R6
      113 CALL                             R9 1 1
      114 SETTABLEKS                       R9 R8 K27 ["Meshy71ImageTo3D"]
      116 GETUPVAL                         R9 9
      117 GETTABLEKS                       R9 R9 K40 ["new"]
      119 MOVE                             R10 R6
      120 CALL                             R9 1 1
      121 SETTABLEKS                       R9 R8 K28 ["Meshy71MultiImageTo3D"]
      123 GETUPVAL                         R9 10
      124 GETTABLEKS                       R9 R9 K40 ["new"]
      126 MOVE                             R10 R6
      127 CALL                             R9 1 1
      128 SETTABLEKS                       R9 R8 K29 ["Meshy71TextTo3D"]
      130 GETUPVAL                         R9 11
      131 GETTABLEKS                       R9 R9 K40 ["new"]
      133 MOVE                             R10 R6
      134 CALL                             R9 1 1
      135 SETTABLEKS                       R9 R8 K30 ["ModelGeneration"]
      137 GETUPVAL                         R9 12
      138 GETTABLEKS                       R9 R9 K40 ["new"]
      140 MOVE                             R10 R6
      141 CALL                             R9 1 1
      142 SETTABLEKS                       R9 R8 K31 ["PrimitiveGeneration"]
      144 GETUPVAL                         R9 13
      145 GETTABLEKS                       R9 R9 K40 ["new"]
      147 MOVE                             R10 R6
      148 CALL                             R9 1 1
      149 SETTABLEKS                       R9 R8 K32 ["SceneGeneration"]
      151 GETUPVAL                         R9 14
      152 GETTABLEKS                       R9 R9 K40 ["new"]
      154 MOVE                             R10 R6
      155 CALL                             R9 1 1
      156 SETTABLEKS                       R9 R8 K33 ["SegmentationSuggestion"]
      158 GETUPVAL                         R9 15
      159 GETTABLEKS                       R9 R9 K40 ["new"]
      161 MOVE                             R10 R6
      162 CALL                             R9 1 1
      163 SETTABLEKS                       R9 R8 K34 ["TextureGeneration"]
      165 GETUPVAL                         R9 16
      166 GETTABLEKS                       R9 R9 K40 ["new"]
      168 MOVE                             R10 R6
      169 CALL                             R9 1 1
      170 SETTABLEKS                       R9 R8 K35 ["TexturePreview"]
      172 GETUPVAL                         R9 17
      173 GETTABLEKS                       R9 R9 K40 ["new"]
      175 MOVE                             R10 R6
      176 CALL                             R9 1 1
      177 SETTABLEKS                       R9 R8 K36 ["TripoH31ImageTo3D"]
      179 GETUPVAL                         R9 18
      180 GETTABLEKS                       R9 R9 K40 ["new"]
      182 MOVE                             R10 R6
      183 CALL                             R9 1 1
      184 SETTABLEKS                       R9 R8 K37 ["TripoH31MultiviewTo3D"]
      186 GETUPVAL                         R9 19
      187 GETTABLEKS                       R9 R9 K40 ["new"]
      189 MOVE                             R10 R6
      190 CALL                             R9 1 1
      191 SETTABLEKS                       R9 R8 K38 ["TripoH31TextTo3D"]
      193 CALL                             R7 1 -1
      194 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["@self/Api/Hunyuan3DV3ImageTo3D"]
        4 CALL                             R0 1 1
        5 GETIMPORT                        R1 K1 [require]
        7 LOADK                            R2 K3 ["@self/Api/Hunyuan3DV3TextTo3D"]
        8 CALL                             R1 1 1
        9 GETIMPORT                        R2 K1 [require]
       11 LOADK                            R3 K4 ["@self/Api/ImageGeneration"]
       12 CALL                             R2 1 1
       13 GETIMPORT                        R3 K1 [require]
       15 LOADK                            R4 K5 ["@self/Api/Meshy71ImageTo3D"]
       16 CALL                             R3 1 1
       17 GETIMPORT                        R4 K1 [require]
       19 LOADK                            R5 K6 ["@self/Api/Meshy71MultiImageTo3D"]
       20 CALL                             R4 1 1
       21 GETIMPORT                        R5 K1 [require]
       23 LOADK                            R6 K7 ["@self/Api/Meshy71TextTo3D"]
       24 CALL                             R5 1 1
       25 GETIMPORT                        R6 K1 [require]
       27 LOADK                            R7 K8 ["@self/Api/ModelGeneration"]
       28 CALL                             R6 1 1
       29 GETIMPORT                        R7 K1 [require]
       31 LOADK                            R8 K9 ["./OpenApi"]
       32 CALL                             R7 1 1
       33 GETIMPORT                        R8 K1 [require]
       35 LOADK                            R9 K10 ["@self/PathMetadata"]
       36 CALL                             R8 1 1
       37 GETIMPORT                        R9 K1 [require]
       39 LOADK                            R10 K11 ["@self/Api/PrimitiveGeneration"]
       40 CALL                             R9 1 1
       41 GETIMPORT                        R10 K1 [require]
       43 LOADK                            R11 K12 ["@self/Api/Responses"]
       44 CALL                             R10 1 1
       45 GETIMPORT                        R11 K1 [require]
       47 LOADK                            R12 K13 ["@self/Api/SceneGeneration"]
       48 CALL                             R11 1 1
       49 GETIMPORT                        R12 K1 [require]
       51 LOADK                            R13 K14 ["@self/Api/SegmentMesh"]
       52 CALL                             R12 1 1
       53 GETIMPORT                        R13 K1 [require]
       55 LOADK                            R14 K15 ["@self/Api/SegmentationSuggestion"]
       56 CALL                             R13 1 1
       57 GETIMPORT                        R14 K1 [require]
       59 LOADK                            R15 K16 ["@self/Api/TextureGeneration"]
       60 CALL                             R14 1 1
       61 GETIMPORT                        R15 K1 [require]
       63 LOADK                            R16 K17 ["@self/Api/TexturePreview"]
       64 CALL                             R15 1 1
       65 GETIMPORT                        R16 K1 [require]
       67 LOADK                            R17 K18 ["@self/Api/TripoH31ImageTo3D"]
       68 CALL                             R16 1 1
       69 GETIMPORT                        R17 K1 [require]
       71 LOADK                            R18 K19 ["@self/Api/TripoH31MultiviewTo3D"]
       72 CALL                             R17 1 1
       73 GETIMPORT                        R18 K1 [require]
       75 LOADK                            R19 K20 ["@self/Api/TripoH31TextTo3D"]
       76 CALL                             R18 1 1
       77 GETIMPORT                        R19 K1 [require]
       79 LOADK                            R20 K21 ["@self/Api/Upload"]
       80 CALL                             R19 1 1
       81 GETIMPORT                        R20 K1 [require]
       83 LOADK                            R21 K22 ["@self/Api/WorkflowBundleRun"]
       84 CALL                             R20 1 1
       85 DUPCLOSURE                       R21 K23 [PROTO_0]
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R20
       89 CAPTURE                          VAL R19
       90 CAPTURE                          VAL R0
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R2
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R4
       96 CAPTURE                          VAL R5
       97 CAPTURE                          VAL R6
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R11
      100 CAPTURE                          VAL R13
      101 CAPTURE                          VAL R14
      102 CAPTURE                          VAL R15
      103 CAPTURE                          VAL R16
      104 CAPTURE                          VAL R17
      105 CAPTURE                          VAL R18
      106 GETIMPORT                        R22 K26 [table.freeze]
      108 DUPTABLE                         R23 K28 [{"new"}]
      109 SETTABLEKS                       R21 R23 K27 ["new"]
      111 CALL                             R22 1 -1
      112 RETURN                           R22 -1
