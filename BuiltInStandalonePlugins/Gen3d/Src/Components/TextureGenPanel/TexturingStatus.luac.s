PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETTABLEKS                       R3 R0 K3 ["displayName"]
       13 LOADNIL                          R4
       14 LOADNIL                          R5
       15 LOADNIL                          R6
       16 GETTABLEKS                       R7 R0 K4 ["stage"]
       18 JUMPIFNOTEQKS                    R7 K5 ["GeneratingTexture"] ; [+39]
       20 LOADK                            R9 K6 ["TextureGen"]
       21 LOADK                            R10 K7 ["HeaderGenerating"]
       22 DUPTABLE                         R11 K8 [{"displayName"}]
       23 SETTABLEKS                       R3 R11 K3 ["displayName"]
       25 NAMECALL                         R7 R1 K9 ["getText"]
       27 CALL                             R7 4 1
       28 MOVE                             R4 R7
       29 LOADK                            R9 K6 ["TextureGen"]
       30 LOADK                            R10 K10 ["Preparing"]
       31 NAMECALL                         R7 R1 K9 ["getText"]
       33 CALL                             R7 3 1
       34 MOVE                             R5 R7
       35 DUPTABLE                         R7 K14 [{"text", "variant", "onActivated"}]
       36 LOADK                            R10 K15 ["Common"]
       37 LOADK                            R11 K16 ["Cancel"]
       38 NAMECALL                         R8 R1 K9 ["getText"]
       40 CALL                             R8 3 1
       41 SETTABLEKS                       R8 R7 K11 ["text"]
       43 GETUPVAL                         R8 3
       44 GETTABLEKS                       R8 R8 K17 ["Enums"]
       46 GETTABLEKS                       R8 R8 K18 ["ButtonVariant"]
       48 GETTABLEKS                       R8 R8 K19 ["Standard"]
       50 SETTABLEKS                       R8 R7 K12 ["variant"]
       52 GETTABLEKS                       R8 R0 K20 ["onCancel"]
       54 SETTABLEKS                       R8 R7 K13 ["onActivated"]
       56 MOVE                             R6 R7
       57 JUMP                             ; [+73]
       58 GETTABLEKS                       R7 R0 K4 ["stage"]
       60 JUMPIFNOTEQKS                    R7 K21 ["Inserting"] ; [+13]
       62 LOADK                            R9 K6 ["TextureGen"]
       63 LOADK                            R10 K22 ["HeaderInserting"]
       64 DUPTABLE                         R11 K8 [{"displayName"}]
       65 SETTABLEKS                       R3 R11 K3 ["displayName"]
       67 NAMECALL                         R7 R1 K9 ["getText"]
       69 CALL                             R7 4 1
       70 MOVE                             R4 R7
       71 LOADNIL                          R5
       72 LOADNIL                          R6
       73 JUMP                             ; [+57]
       74 LOADK                            R9 K6 ["TextureGen"]
       75 LOADK                            R10 K23 ["HeaderFailed"]
       76 NAMECALL                         R7 R1 K9 ["getText"]
       78 CALL                             R7 3 1
       79 MOVE                             R4 R7
       80 GETTABLEKS                       R7 R0 K24 ["failureReason"]
       82 GETUPVAL                         R8 4
       83 GETTABLEKS                       R8 R8 K25 ["Gen3dTypes"]
       85 GETTABLEKS                       R8 R8 K17 ["Enums"]
       87 GETTABLEKS                       R8 R8 K26 ["FailureReason"]
       89 GETTABLEKS                       R8 R8 K27 ["GenerationModerated"]
       91 JUMPIFNOTEQ                      R7 R8 ; [+8]
       93 LOADK                            R9 K15 ["Common"]
       94 LOADK                            R10 K27 ["GenerationModerated"]
       95 NAMECALL                         R7 R1 K9 ["getText"]
       97 CALL                             R7 3 1
       98 MOVE                             R5 R7
       99 JUMP                             ; [+9]
      100 GETTABLEKS                       R7 R0 K28 ["errorMessage"]
      102 JUMPIF                           R7 ; [+5]
      103 LOADK                            R9 K15 ["Common"]
      104 LOADK                            R10 K29 ["UnknownError"]
      105 NAMECALL                         R7 R1 K9 ["getText"]
      107 CALL                             R7 3 1
      108 MOVE                             R5 R7
      109 DUPTABLE                         R7 K14 [{"text", "variant", "onActivated"}]
      110 LOADK                            R10 K15 ["Common"]
      111 LOADK                            R11 K30 ["TryAgain"]
      112 NAMECALL                         R8 R1 K9 ["getText"]
      114 CALL                             R8 3 1
      115 SETTABLEKS                       R8 R7 K11 ["text"]
      117 GETUPVAL                         R8 3
      118 GETTABLEKS                       R8 R8 K17 ["Enums"]
      120 GETTABLEKS                       R8 R8 K18 ["ButtonVariant"]
      122 GETTABLEKS                       R8 R8 K19 ["Standard"]
      124 SETTABLEKS                       R8 R7 K12 ["variant"]
      126 GETTABLEKS                       R8 R0 K31 ["onReset"]
      128 SETTABLEKS                       R8 R7 K13 ["onActivated"]
      130 MOVE                             R6 R7
      131 GETUPVAL                         R7 0
      132 GETTABLEKS                       R7 R7 K32 ["createElement"]
      134 GETUPVAL                         R8 3
      135 GETTABLEKS                       R8 R8 K33 ["View"]
      137 DUPTABLE                         R9 K38 [{["testId"] = "TextureGenTexturingStatus", ["tag"] = "col size-full-0 auto-y gap-small"}]
      138 DUPTABLE                         R10 K42 [{"Headline", "Body", "Primary"}]
      139 GETUPVAL                         R11 0
      140 GETTABLEKS                       R11 R11 K32 ["createElement"]
      142 GETUPVAL                         R12 3
      143 GETTABLEKS                       R12 R12 K43 ["Text"]
      145 DUPTABLE                         R13 K49 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-emphasis-primary", ["TextXAlignment"], ["TextWrapped"] = True}]
      146 MOVE                             R14 R2
      147 CALL                             R14 0 1
      148 SETTABLEKS                       R14 R13 K44 ["LayoutOrder"]
      150 SETTABLEKS                       R4 R13 K43 ["Text"]
      152 GETIMPORT                        R14 K52 [Enum.TextXAlignment.Left]
      154 SETTABLEKS                       R14 R13 K46 ["TextXAlignment"]
      156 CALL                             R11 2 1
      157 SETTABLEKS                       R11 R10 K39 ["Headline"]
      159 JUMPIFNOT                        R5 ; [+19]
      160 GETUPVAL                         R11 0
      161 GETTABLEKS                       R11 R11 K32 ["createElement"]
      163 GETUPVAL                         R12 3
      164 GETTABLEKS                       R12 R12 K43 ["Text"]
      166 DUPTABLE                         R13 K54 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-emphasis-muted", ["TextXAlignment"], ["TextWrapped"] = True}]
      167 MOVE                             R14 R2
      168 CALL                             R14 0 1
      169 SETTABLEKS                       R14 R13 K44 ["LayoutOrder"]
      171 SETTABLEKS                       R5 R13 K43 ["Text"]
      173 GETIMPORT                        R14 K52 [Enum.TextXAlignment.Left]
      175 SETTABLEKS                       R14 R13 K46 ["TextXAlignment"]
      177 CALL                             R11 2 1
      178 JUMP                             ; [+1]
      179 LOADNIL                          R11
      180 SETTABLEKS                       R11 R10 K40 ["Body"]
      182 JUMPIFNOT                        R6 ; [+41]
      183 GETUPVAL                         R11 0
      184 GETTABLEKS                       R11 R11 K32 ["createElement"]
      186 GETUPVAL                         R12 3
      187 GETTABLEKS                       R12 R12 K55 ["Button"]
      189 DUPTABLE                         R13 K58 [{"LayoutOrder", "text", "onActivated", "variant", "size", "width"}]
      190 MOVE                             R14 R2
      191 CALL                             R14 0 1
      192 SETTABLEKS                       R14 R13 K44 ["LayoutOrder"]
      194 GETTABLEKS                       R14 R6 K11 ["text"]
      196 SETTABLEKS                       R14 R13 K11 ["text"]
      198 GETTABLEKS                       R14 R6 K13 ["onActivated"]
      200 SETTABLEKS                       R14 R13 K13 ["onActivated"]
      202 GETTABLEKS                       R14 R6 K12 ["variant"]
      204 SETTABLEKS                       R14 R13 K12 ["variant"]
      206 GETUPVAL                         R14 3
      207 GETTABLEKS                       R14 R14 K17 ["Enums"]
      209 GETTABLEKS                       R14 R14 K59 ["InputSize"]
      211 GETTABLEKS                       R14 R14 K60 ["Medium"]
      213 SETTABLEKS                       R14 R13 K56 ["size"]
      215 GETIMPORT                        R14 K63 [UDim.new]
      217 LOADN                            R15 1
      218 LOADN                            R16 0
      219 CALL                             R14 2 1
      220 SETTABLEKS                       R14 R13 K57 ["width"]
      222 CALL                             R11 2 1
      223 JUMP                             ; [+1]
      224 LOADNIL                          R11
      225 SETTABLEKS                       R11 R10 K41 ["Primary"]
      227 CALL                             R7 3 -1
      228 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["Localization"]
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Packages"]
       43 GETTABLEKS                       R6 R6 K13 ["Gen3dCore"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K14 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Types"]
       52 CALL                             R6 1 1
       53 DUPCLOSURE                       R7 K16 [PROTO_0]
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R5
       59 RETURN                           R7 1
