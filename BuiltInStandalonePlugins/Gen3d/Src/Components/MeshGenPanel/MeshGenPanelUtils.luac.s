PROTO_0:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+30]
        3 LOADB                            R1 1
        4 GETTABLEKS                       R2 R0 K0 ["status"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["Gen3dTypes"]
        9 GETTABLEKS                       R3 R3 K2 ["Enums"]
       11 GETTABLEKS                       R3 R3 K3 ["PreviewState"]
       13 GETTABLEKS                       R3 R3 K4 ["GenerationFailed"]
       15 JUMPIFEQ                         R2 R3 ; [+16]
       17 GETTABLEKS                       R2 R0 K0 ["status"]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K1 ["Gen3dTypes"]
       22 GETTABLEKS                       R3 R3 K2 ["Enums"]
       24 GETTABLEKS                       R3 R3 K3 ["PreviewState"]
       26 GETTABLEKS                       R3 R3 K5 ["MaterializeFailed"]
       28 JUMPIFEQ                         R2 R3 ; [+2]
       30 LOADB                            R1 0 +1
       31 LOADB                            R1 1
       32 RETURN                           R1 1

PROTO_1:
        0 LOADN                            R1 0
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K0 ["status"]
        7 JUMPIFEQKS                       R7 K1 ["Pending"] ; [+5]
        9 GETTABLEKS                       R7 R6 K0 ["status"]
       11 JUMPIFNOTEQKS                    R7 K2 ["Generating"] ; [+3]
       13 LOADNIL                          R7
       14 RETURN                           R7 1
       15 GETTABLEKS                       R7 R6 K0 ["status"]
       17 JUMPIFNOTEQKS                    R7 K3 ["Failed"] ; [+2]
       19 ADDK                             R1 R1 K4 [1]
       20 FORGLOOP                         R2 2 ; [-16]
       22 JUMPIFNOTEQKN                    R1 K5 [0] ; [+3]
       24 LOADNIL                          R2
       25 RETURN                           R2 1
       26 LENGTH                           R3 R0
       27 JUMPIFNOTEQ                      R1 R3 ; [+3]
       29 LOADK                            R2 K6 ["PreviewsFailed"]
       30 RETURN                           R2 1
       31 LOADK                            R2 K7 ["PreviewsPartiallyFailed"]
       32 RETURN                           R2 1

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R3 R0 K0 ["status"]
        4 GETTABLE                         R1 R2 R3
        5 RETURN                           R1 1
        6 LOADNIL                          R1
        7 RETURN                           R1 1

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+10]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R3 R0 K0 ["status"]
        4 GETTABLE                         R1 R2 R3
        5 JUMPIF                           R1 ; [+6]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R3 R0 K0 ["status"]
        9 GETTABLE                         R1 R2 R3
       10 RETURN                           R1 1
       11 LOADNIL                          R1
       12 RETURN                           R1 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["MeshGenViewModel"]
       22 CALL                             R2 1 1
       23 NEWTABLE                         R3 4 0
       25 NEWTABLE                         R4 8 0
       27 GETTABLEKS                       R5 R1 K11 ["Gen3dTypes"]
       29 GETTABLEKS                       R5 R5 K12 ["Enums"]
       31 GETTABLEKS                       R5 R5 K13 ["PreviewState"]
       33 GETTABLEKS                       R5 R5 K14 ["Generating"]
       35 LOADK                            R6 K15 ["StatusGenerating"]
       36 SETTABLE                         R6 R4 R5
       37 GETTABLEKS                       R5 R1 K11 ["Gen3dTypes"]
       39 GETTABLEKS                       R5 R5 K12 ["Enums"]
       41 GETTABLEKS                       R5 R5 K13 ["PreviewState"]
       43 GETTABLEKS                       R5 R5 K16 ["GenerationFailed"]
       45 LOADK                            R6 K17 ["StatusGenerationFailed"]
       46 SETTABLE                         R6 R4 R5
       47 GETTABLEKS                       R5 R1 K11 ["Gen3dTypes"]
       49 GETTABLEKS                       R5 R5 K12 ["Enums"]
       51 GETTABLEKS                       R5 R5 K13 ["PreviewState"]
       53 GETTABLEKS                       R5 R5 K18 ["Materializing"]
       55 LOADK                            R6 K19 ["StatusPlacing"]
       56 SETTABLE                         R6 R4 R5
       57 GETTABLEKS                       R5 R1 K11 ["Gen3dTypes"]
       59 GETTABLEKS                       R5 R5 K12 ["Enums"]
       61 GETTABLEKS                       R5 R5 K13 ["PreviewState"]
       63 GETTABLEKS                       R5 R5 K20 ["Materialized"]
       65 LOADK                            R6 K21 ["StatusReady"]
       66 SETTABLE                         R6 R4 R5
       67 GETTABLEKS                       R5 R1 K11 ["Gen3dTypes"]
       69 GETTABLEKS                       R5 R5 K12 ["Enums"]
       71 GETTABLEKS                       R5 R5 K13 ["PreviewState"]
       73 GETTABLEKS                       R5 R5 K22 ["MaterializeFailed"]
       75 LOADK                            R6 K23 ["StatusPlacingFailed"]
       76 SETTABLE                         R6 R4 R5
       77 GETTABLEKS                       R5 R2 K24 ["PublishState"]
       79 GETTABLEKS                       R5 R5 K25 ["Publishing"]
       81 LOADK                            R6 K26 ["StatusPublishing"]
       82 SETTABLE                         R6 R4 R5
       83 GETTABLEKS                       R5 R2 K24 ["PublishState"]
       85 GETTABLEKS                       R5 R5 K27 ["PublishFailed"]
       87 LOADK                            R6 K28 ["StatusPublishFailed"]
       88 SETTABLE                         R6 R4 R5
       89 GETTABLEKS                       R5 R2 K24 ["PublishState"]
       91 GETTABLEKS                       R5 R5 K29 ["Published"]
       93 LOADK                            R6 K30 ["StatusPublished"]
       94 SETTABLE                         R6 R4 R5
       95 NEWTABLE                         R5 4 0
       97 GETTABLEKS                       R6 R1 K11 ["Gen3dTypes"]
       99 GETTABLEKS                       R6 R6 K12 ["Enums"]
      101 GETTABLEKS                       R6 R6 K13 ["PreviewState"]
      103 GETTABLEKS                       R6 R6 K14 ["Generating"]
      105 LOADK                            R7 K31 ["PreviewGenerating"]
      106 SETTABLE                         R7 R5 R6
      107 GETTABLEKS                       R6 R1 K11 ["Gen3dTypes"]
      109 GETTABLEKS                       R6 R6 K12 ["Enums"]
      111 GETTABLEKS                       R6 R6 K13 ["PreviewState"]
      113 GETTABLEKS                       R6 R6 K18 ["Materializing"]
      115 LOADK                            R7 K32 ["PreviewPlacing"]
      116 SETTABLE                         R7 R5 R6
      117 GETTABLEKS                       R6 R1 K11 ["Gen3dTypes"]
      119 GETTABLEKS                       R6 R6 K12 ["Enums"]
      121 GETTABLEKS                       R6 R6 K13 ["PreviewState"]
      123 GETTABLEKS                       R6 R6 K20 ["Materialized"]
      125 LOADK                            R7 K33 ["PreviewPlaced"]
      126 SETTABLE                         R7 R5 R6
      127 GETTABLEKS                       R6 R2 K24 ["PublishState"]
      129 GETTABLEKS                       R6 R6 K25 ["Publishing"]
      131 LOADK                            R7 K34 ["PreviewPublishing"]
      132 SETTABLE                         R7 R5 R6
      133 DUPCLOSURE                       R6 K35 [PROTO_0]
      134 CAPTURE                          VAL R1
      135 SETTABLEKS                       R6 R3 K36 ["hasGenerationFailed"]
      137 DUPCLOSURE                       R6 K37 [PROTO_1]
      138 SETTABLEKS                       R6 R3 K38 ["getReferenceFailureKey"]
      140 DUPCLOSURE                       R6 K39 [PROTO_2]
      141 CAPTURE                          VAL R4
      142 SETTABLEKS                       R6 R3 K40 ["getOutputStatusKey"]
      144 DUPCLOSURE                       R6 K41 [PROTO_3]
      145 CAPTURE                          VAL R5
      146 CAPTURE                          VAL R4
      147 SETTABLEKS                       R6 R3 K42 ["getOutputPreviewKey"]
      149 RETURN                           R3 1
