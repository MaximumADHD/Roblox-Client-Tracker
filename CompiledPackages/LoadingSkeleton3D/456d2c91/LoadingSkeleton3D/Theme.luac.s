PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Color"]
        3 GETTABLEKS                       R0 R0 K1 ["Common"]
        5 GETTABLEKS                       R0 R0 K2 ["Shimmer"]
        7 GETTABLEKS                       R0 R0 K3 ["Color3"]
        9 MOVE                             R1 R0
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K0 ["Color"]
       13 GETTABLEKS                       R4 R4 K4 ["Extended"]
       15 GETTABLEKS                       R4 R4 K5 ["White"]
       17 GETTABLEKS                       R4 R4 K6 ["White_100"]
       19 GETTABLEKS                       R4 R4 K3 ["Color3"]
       21 LOADK                            R5 K7 [0.2]
       22 NAMECALL                         R2 R0 K8 ["Lerp"]
       24 CALL                             R2 3 -1
       25 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoadingSkeleton3D"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Types"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R3 R1 K9 ["Utility"]
       21 GETTABLEKS                       R3 R3 K10 ["getTokens"]
       23 GETTABLEKS                       R4 R1 K11 ["Enums"]
       25 GETTABLEKS                       R4 R4 K12 ["ColorMode"]
       27 GETTABLEKS                       R4 R4 K13 ["Dark"]
       29 GETTABLEKS                       R5 R1 K11 ["Enums"]
       31 GETTABLEKS                       R5 R5 K14 ["Device"]
       33 GETTABLEKS                       R5 R5 K15 ["Desktop"]
       35 CALL                             R3 2 1
       36 DUPTABLE                         R4 K20 [{"pending", "running", "succeeded", "failed"}]
       37 GETTABLEKS                       R5 R3 K21 ["Color"]
       39 GETTABLEKS                       R5 R5 K22 ["System"]
       41 GETTABLEKS                       R5 R5 K23 ["Neutral"]
       43 GETTABLEKS                       R5 R5 K24 ["Color3"]
       45 SETTABLEKS                       R5 R4 K16 ["pending"]
       47 GETTABLEKS                       R5 R3 K21 ["Color"]
       49 GETTABLEKS                       R5 R5 K22 ["System"]
       51 GETTABLEKS                       R5 R5 K25 ["Emphasis"]
       53 GETTABLEKS                       R5 R5 K24 ["Color3"]
       55 SETTABLEKS                       R5 R4 K17 ["running"]
       57 GETTABLEKS                       R5 R3 K21 ["Color"]
       59 GETTABLEKS                       R5 R5 K22 ["System"]
       61 GETTABLEKS                       R5 R5 K26 ["Success"]
       63 GETTABLEKS                       R5 R5 K24 ["Color3"]
       65 SETTABLEKS                       R5 R4 K18 ["succeeded"]
       67 GETTABLEKS                       R5 R3 K21 ["Color"]
       69 GETTABLEKS                       R5 R5 K22 ["System"]
       71 GETTABLEKS                       R5 R5 K27 ["Alert"]
       73 GETTABLEKS                       R5 R5 K24 ["Color3"]
       75 SETTABLEKS                       R5 R4 K19 ["failed"]
       77 DUPTABLE                         R5 K20 [{"pending", "running", "succeeded", "failed"}]
       78 GETTABLEKS                       R6 R3 K21 ["Color"]
       80 GETTABLEKS                       R6 R6 K28 ["Content"]
       82 GETTABLEKS                       R6 R6 K25 ["Emphasis"]
       84 GETTABLEKS                       R6 R6 K24 ["Color3"]
       86 SETTABLEKS                       R6 R5 K16 ["pending"]
       88 GETTABLEKS                       R6 R3 K21 ["Color"]
       90 GETTABLEKS                       R6 R6 K28 ["Content"]
       92 GETTABLEKS                       R6 R6 K25 ["Emphasis"]
       94 GETTABLEKS                       R6 R6 K24 ["Color3"]
       96 SETTABLEKS                       R6 R5 K17 ["running"]
       98 GETTABLEKS                       R6 R3 K21 ["Color"]
      100 GETTABLEKS                       R6 R6 K22 ["System"]
      102 GETTABLEKS                       R6 R6 K26 ["Success"]
      104 GETTABLEKS                       R6 R6 K24 ["Color3"]
      106 SETTABLEKS                       R6 R5 K18 ["succeeded"]
      108 GETTABLEKS                       R6 R3 K21 ["Color"]
      110 GETTABLEKS                       R6 R6 K22 ["System"]
      112 GETTABLEKS                       R6 R6 K27 ["Alert"]
      114 GETTABLEKS                       R6 R6 K24 ["Color3"]
      116 SETTABLEKS                       R6 R5 K19 ["failed"]
      118 DUPTABLE                         R6 K33 [{["pending"] = 0.85, ["running"] = 0.7, ["succeeded"] = 0.75, ["failed"] = 0.6}]
      119 DUPCLOSURE                       R7 K34 [PROTO_0]
      120 CAPTURE                          VAL R4
      121 DUPCLOSURE                       R8 K35 [PROTO_1]
      122 CAPTURE                          VAL R5
      123 DUPCLOSURE                       R9 K36 [PROTO_2]
      124 CAPTURE                          VAL R6
      125 DUPCLOSURE                       R10 K37 [PROTO_3]
      126 CAPTURE                          VAL R3
      127 DUPTABLE                         R11 K42 [{"colorForStatus", "calloutOutlineColorForStatus", "fillTransparencyForStatus", "pulseColors"}]
      128 SETTABLEKS                       R7 R11 K38 ["colorForStatus"]
      130 SETTABLEKS                       R8 R11 K39 ["calloutOutlineColorForStatus"]
      132 SETTABLEKS                       R9 R11 K40 ["fillTransparencyForStatus"]
      134 SETTABLEKS                       R10 R11 K41 ["pulseColors"]
      136 RETURN                           R11 1
