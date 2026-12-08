PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 NAMECALL                         R1 R1 K3 ["get"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K4 ["useContext"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K5 ["Contexts"]
       17 GETTABLEKS                       R3 R3 K6 ["Localization"]
       19 GETTABLEKS                       R3 R3 K7 ["Context"]
       21 CALL                             R2 1 1
       22 LOADNIL                          R3
       23 LOADNIL                          R4
       24 GETTABLEKS                       R5 R0 K8 ["problem"]
       26 GETTABLEKS                       R5 R5 K9 ["type"]
       28 JUMPIFNOTEQKS                    R5 K10 ["openFailed"] ; [+14]
       30 LOADK                            R7 K11 ["Problem"]
       31 LOADK                            R8 K12 ["OpenFailedTitle"]
       32 NAMECALL                         R5 R2 K13 ["getText"]
       34 CALL                             R5 3 1
       35 MOVE                             R3 R5
       36 LOADK                            R7 K11 ["Problem"]
       37 LOADK                            R8 K14 ["OpenFailedDescription"]
       38 NAMECALL                         R5 R2 K13 ["getText"]
       40 CALL                             R5 3 1
       41 MOVE                             R4 R5
       42 JUMP                             ; [+84]
       43 GETTABLEKS                       R5 R0 K8 ["problem"]
       45 GETTABLEKS                       R5 R5 K9 ["type"]
       47 JUMPIFNOTEQKS                    R5 K15 ["noImages"] ; [+14]
       49 LOADK                            R7 K11 ["Problem"]
       50 LOADK                            R8 K16 ["NoImagesTitle"]
       51 NAMECALL                         R5 R2 K13 ["getText"]
       53 CALL                             R5 3 1
       54 MOVE                             R3 R5
       55 LOADK                            R7 K11 ["Problem"]
       56 LOADK                            R8 K17 ["NoImagesDescription"]
       57 NAMECALL                         R5 R2 K13 ["getText"]
       59 CALL                             R5 3 1
       60 MOVE                             R4 R5
       61 JUMP                             ; [+65]
       62 GETTABLEKS                       R5 R0 K8 ["problem"]
       64 GETTABLEKS                       R5 R5 K9 ["type"]
       66 JUMPIFNOTEQKS                    R5 K18 ["sliceFailed"] ; [+14]
       68 LOADK                            R7 K11 ["Problem"]
       69 LOADK                            R8 K19 ["SliceFailedTitle"]
       70 NAMECALL                         R5 R2 K13 ["getText"]
       72 CALL                             R5 3 1
       73 MOVE                             R3 R5
       74 LOADK                            R7 K11 ["Problem"]
       75 LOADK                            R8 K20 ["SliceFailedDescription"]
       76 NAMECALL                         R5 R2 K13 ["getText"]
       78 CALL                             R5 3 1
       79 MOVE                             R4 R5
       80 JUMP                             ; [+46]
       81 GETTABLEKS                       R5 R0 K8 ["problem"]
       83 GETTABLEKS                       R5 R5 K9 ["type"]
       85 JUMPIFNOTEQKS                    R5 K21 ["uploadFailed"] ; [+34]
       87 LOADK                            R7 K11 ["Problem"]
       88 LOADK                            R8 K22 ["UploadFailedTitle"]
       89 NAMECALL                         R5 R2 K13 ["getText"]
       91 CALL                             R5 3 1
       92 MOVE                             R3 R5
       93 GETTABLEKS                       R5 R0 K8 ["problem"]
       95 GETTABLEKS                       R5 R5 K8 ["problem"]
       97 JUMPIFEQKNIL                     R5 ; [+15]
       99 LOADK                            R7 K11 ["Problem"]
      100 LOADK                            R8 K23 ["UploadFailedDescriptionWithProblem"]
      101 DUPTABLE                         R9 K24 [{"problem"}]
      102 GETTABLEKS                       R10 R0 K8 ["problem"]
      104 GETTABLEKS                       R10 R10 K8 ["problem"]
      106 SETTABLEKS                       R10 R9 K8 ["problem"]
      108 NAMECALL                         R5 R2 K13 ["getText"]
      110 CALL                             R5 4 1
      111 MOVE                             R4 R5
      112 JUMP                             ; [+14]
      113 LOADK                            R7 K11 ["Problem"]
      114 LOADK                            R8 K25 ["UploadFailedDescription"]
      115 NAMECALL                         R5 R2 K13 ["getText"]
      117 CALL                             R5 3 1
      118 MOVE                             R4 R5
      119 JUMP                             ; [+7]
      120 GETUPVAL                         R5 3
      121 GETTABLEKS                       R6 R0 K8 ["problem"]
      123 GETTABLEKS                       R6 R6 K9 ["type"]
      125 CALL                             R5 1 -1
      126 RETURN                           R5 -1
      127 GETUPVAL                         R5 4
      128 GETTABLEKS                       R5 R5 K26 ["child"]
      130 NAMECALL                         R6 R1 K27 ["GetUri"]
      132 CALL                             R6 1 1
      133 LOADK                            R7 K11 ["Problem"]
      134 CALL                             R5 2 1
      135 GETUPVAL                         R6 1
      136 GETTABLEKS                       R6 R6 K28 ["createElement"]
      138 GETUPVAL                         R7 2
      139 GETTABLEKS                       R7 R7 K29 ["Components"]
      141 GETTABLEKS                       R7 R7 K30 ["Dialog"]
      143 DUPTABLE                         R8 K37 [{["uri"], ["type"] = "Critical", ["title"], ["description"], ["primaryAction"], ["escapeAction"]}]
      144 SETTABLEKS                       R5 R8 K31 ["uri"]
      146 SETTABLEKS                       R3 R8 K33 ["title"]
      148 SETTABLEKS                       R4 R8 K34 ["description"]
      150 DUPTABLE                         R9 K40 [{"uri", "text", "onActivated"}]
      151 GETUPVAL                         R10 4
      152 GETTABLEKS                       R10 R10 K26 ["child"]
      154 MOVE                             R11 R5
      155 LOADK                            R12 K41 ["Ok"]
      156 CALL                             R10 2 1
      157 SETTABLEKS                       R10 R9 K31 ["uri"]
      159 LOADK                            R12 K42 ["Common"]
      160 LOADK                            R13 K41 ["Ok"]
      161 NAMECALL                         R10 R2 K13 ["getText"]
      163 CALL                             R10 3 1
      164 SETTABLEKS                       R10 R9 K38 ["text"]
      166 GETTABLEKS                       R10 R0 K43 ["onClose"]
      168 SETTABLEKS                       R10 R9 K39 ["onActivated"]
      170 SETTABLEKS                       R9 R8 K35 ["primaryAction"]
      172 DUPTABLE                         R9 K44 [{"uri", "onClose"}]
      173 SETTABLEKS                       R5 R9 K31 ["uri"]
      175 GETTABLEKS                       R10 R0 K43 ["onClose"]
      177 SETTABLEKS                       R10 R9 K43 ["onClose"]
      179 SETTABLEKS                       R9 R8 K36 ["escapeAction"]
      181 CALL                             R6 2 -1
      182 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Types"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K10 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Libraries"]
       41 GETTABLEKS                       R6 R6 K13 ["exhaustiveMatch"]
       43 CALL                             R5 1 1
       44 GETTABLEKS                       R6 R3 K14 ["Util"]
       46 GETTABLEKS                       R6 R6 K15 ["StudioUri"]
       48 DUPCLOSURE                       R7 K16 [PROTO_0]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R6
       54 RETURN                           R7 1
