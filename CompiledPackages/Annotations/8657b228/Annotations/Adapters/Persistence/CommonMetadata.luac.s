PROTO_0:
        0 GETTABLEKS                       R5 R4 K0 ["viewportSize"]
        2 GETTABLEKS                       R6 R4 K1 ["camera"]
        4 DUPTABLE                         R7 K3 [{"viewport", "camera"}]
        5 DUPTABLE                         R8 K6 [{"x", "y"}]
        6 GETTABLEKS                       R9 R5 K7 ["X"]
        8 SETTABLEKS                       R9 R8 K4 ["x"]
       10 GETTABLEKS                       R9 R5 K8 ["Y"]
       12 SETTABLEKS                       R9 R8 K5 ["y"]
       14 SETTABLEKS                       R8 R7 K2 ["viewport"]
       16 JUMPIFNOT                        R6 ; [+23]
       17 DUPTABLE                         R8 K12 [{"transform", "fieldOfView", "fieldOfViewMode"}]
       18 NEWTABLE                         R9 0 1
       20 GETTABLEKS                       R10 R6 K9 ["transform"]
       22 NAMECALL                         R10 R10 K13 ["GetComponents"]
       24 CALL                             R10 1 -1
       25 SETLIST                          R9 R10 -1 [1]
       27 SETTABLEKS                       R9 R8 K9 ["transform"]
       29 GETTABLEKS                       R9 R6 K10 ["fieldOfView"]
       31 SETTABLEKS                       R9 R8 K10 ["fieldOfView"]
       33 GETTABLEKS                       R9 R6 K11 ["fieldOfViewMode"]
       35 GETTABLEKS                       R9 R9 K14 ["Name"]
       37 SETTABLEKS                       R9 R8 K11 ["fieldOfViewMode"]
       39 JUMP                             ; [+1]
       40 LOADNIL                          R8
       41 SETTABLEKS                       R8 R7 K1 ["camera"]
       43 LOADNIL                          R8
       44 GETTABLEKS                       R9 R0 K15 ["anchor"]
       46 GETTABLEKS                       R9 R9 K16 ["kind"]
       48 JUMPIFNOTEQKS                    R9 K17 ["world"] ; [+37]
       50 DUPTABLE                         R9 K21 [{["kind"] = "world", ["position"], ["target"], ["localPosition"]}]
       51 GETUPVAL                         R10 0
       52 GETTABLEKS                       R10 R10 K22 ["point3"]
       54 GETUPVAL                         R11 1
       55 GETTABLEKS                       R12 R0 K15 ["anchor"]
       57 CALL                             R11 1 -1
       58 CALL                             R10 -1 1
       59 SETTABLEKS                       R10 R9 K18 ["position"]
       61 GETTABLEKS                       R10 R0 K15 ["anchor"]
       63 GETTABLEKS                       R10 R10 K23 ["part"]
       65 SETTABLEKS                       R10 R9 K19 ["target"]
       67 GETTABLEKS                       R11 R0 K15 ["anchor"]
       69 GETTABLEKS                       R11 R11 K20 ["localPosition"]
       71 JUMPIFNOT                        R11 ; [+9]
       72 GETUPVAL                         R10 0
       73 GETTABLEKS                       R10 R10 K22 ["point3"]
       75 GETTABLEKS                       R11 R0 K15 ["anchor"]
       77 GETTABLEKS                       R11 R11 K20 ["localPosition"]
       79 CALL                             R10 1 1
       80 JUMP                             ; [+1]
       81 LOADNIL                          R10
       82 SETTABLEKS                       R10 R9 K20 ["localPosition"]
       84 MOVE                             R8 R9
       85 JUMP                             ; [+32]
       86 GETTABLEKS                       R10 R0 K15 ["anchor"]
       88 GETTABLEKS                       R10 R10 K0 ["viewportSize"]
       90 OR                               R9 R10 R5
       91 DUPTABLE                         R10 K25 [{["kind"] = "screen", ["position"]}]
       92 DUPTABLE                         R11 K6 [{"x", "y"}]
       93 GETTABLEKS                       R13 R0 K15 ["anchor"]
       95 GETTABLEKS                       R13 R13 K18 ["position"]
       97 GETTABLEKS                       R13 R13 K7 ["X"]
       99 GETTABLEKS                       R14 R9 K7 ["X"]
      101 DIV                              R12 R13 R14
      102 SETTABLEKS                       R12 R11 K4 ["x"]
      104 GETTABLEKS                       R13 R0 K15 ["anchor"]
      106 GETTABLEKS                       R13 R13 K18 ["position"]
      108 GETTABLEKS                       R13 R13 K8 ["Y"]
      110 GETTABLEKS                       R14 R9 K8 ["Y"]
      112 DIV                              R12 R13 R14
      113 SETTABLEKS                       R12 R11 K5 ["y"]
      115 SETTABLEKS                       R11 R10 K18 ["position"]
      117 MOVE                             R8 R10
      118 DUPTABLE                         R9 K37 [{["schemaVersion"], ["id"], ["prompt"], ["status"] = "pending", ["timestamp"], ["userId"], ["placeId"], ["captureMode"] = "edit", ["view"], ["anchor"]}]
      119 GETUPVAL                         R10 2
      120 GETTABLEKS                       R10 R10 K38 ["SCHEMA_VERSION"]
      122 SETTABLEKS                       R10 R9 K26 ["schemaVersion"]
      124 SETTABLEKS                       R1 R9 K27 ["id"]
      126 GETTABLEKS                       R10 R0 K39 ["text"]
      128 SETTABLEKS                       R10 R9 K28 ["prompt"]
      130 GETIMPORT                        R10 K42 [DateTime.now]
      132 CALL                             R10 0 1
      133 GETTABLEKS                       R10 R10 K43 ["UnixTimestampMillis"]
      135 SETTABLEKS                       R10 R9 K31 ["timestamp"]
      137 SETTABLEKS                       R2 R9 K32 ["userId"]
      139 GETTABLEKS                       R10 R3 K44 ["PlaceId"]
      141 SETTABLEKS                       R10 R9 K33 ["placeId"]
      143 SETTABLEKS                       R7 R9 K36 ["view"]
      145 SETTABLEKS                       R8 R9 K15 ["anchor"]
      147 RETURN                           R9 1

PROTO_1:
        0 GETTABLEKS                       R4 R0 K0 ["schemaVersion"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["SCHEMA_VERSION"]
        5 JUMPIFEQ                         R4 R5 ; [+2]
        7 LOADB                            R3 0 +1
        8 LOADB                            R3 1
        9 FASTCALL2K                       ASSERT R3 K2 ; [+4]
       11 LOADK                            R4 K2 ["Unsupported annotation schema"]
       12 GETIMPORT                        R2 K4 [assert]
       14 CALL                             R2 2 0
       15 LOADB                            R3 1
       16 GETTABLEKS                       R4 R0 K5 ["status"]
       18 JUMPIFNOTEQKS                    R4 K6 ["needs_refinement"] ; [+7]
       20 GETTABLEKS                       R4 R0 K7 ["refinementReason"]
       22 JUMPIFNOTEQKNIL                  R4 ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 FASTCALL2K                       ASSERT R3 K8 ; [+4]
       28 LOADK                            R4 K8 ["Refinement requires a reason"]
       29 GETIMPORT                        R2 K4 [assert]
       31 CALL                             R2 2 0
       32 LOADK                            R4 K0 ["schemaVersion"]
       33 GETTABLEKS                       R5 R0 K0 ["schemaVersion"]
       35 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       37 CALL                             R2 3 0
       38 LOADK                            R4 K10 ["id"]
       39 GETTABLEKS                       R5 R0 K10 ["id"]
       41 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       43 CALL                             R2 3 0
       44 LOADK                            R4 K11 ["prompt"]
       45 GETTABLEKS                       R5 R0 K11 ["prompt"]
       47 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       49 CALL                             R2 3 0
       50 LOADK                            R4 K5 ["status"]
       51 GETTABLEKS                       R5 R0 K5 ["status"]
       53 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       55 CALL                             R2 3 0
       56 LOADK                            R4 K12 ["timestamp"]
       57 GETTABLEKS                       R5 R0 K12 ["timestamp"]
       59 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       61 CALL                             R2 3 0
       62 LOADK                            R4 K13 ["userId"]
       63 GETTABLEKS                       R5 R0 K13 ["userId"]
       65 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       67 CALL                             R2 3 0
       68 LOADK                            R4 K14 ["placeId"]
       69 GETTABLEKS                       R5 R0 K14 ["placeId"]
       71 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       73 CALL                             R2 3 0
       74 LOADK                            R4 K15 ["captureMode"]
       75 GETTABLEKS                       R5 R0 K15 ["captureMode"]
       77 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       79 CALL                             R2 3 0
       80 LOADK                            R4 K7 ["refinementReason"]
       81 GETTABLEKS                       R5 R0 K7 ["refinementReason"]
       83 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       85 CALL                             R2 3 0
       86 GETTABLEKS                       R2 R0 K16 ["view"]
       88 GETTABLEKS                       R2 R2 K17 ["camera"]
       90 LOADK                            R5 K16 ["view"]
       91 JUMPIFNOT                        R2 ; [+7]
       92 GETUPVAL                         R6 1
       93 GETTABLEKS                       R8 R0 K16 ["view"]
       95 NAMECALL                         R6 R6 K18 ["JSONEncode"]
       97 CALL                             R6 2 1
       98 JUMP                             ; [+11]
       99 LOADK                            R7 K19 ["{\"viewport\":"]
      100 GETUPVAL                         R8 1
      101 GETTABLEKS                       R10 R0 K16 ["view"]
      103 GETTABLEKS                       R10 R10 K20 ["viewport"]
      105 NAMECALL                         R8 R8 K18 ["JSONEncode"]
      107 CALL                             R8 2 1
      108 LOADK                            R9 K21 [",\"camera\":null}"]
      109 CONCAT                           R6 R7 R9
      110 NAMECALL                         R3 R1 K9 ["SetAttribute"]
      112 CALL                             R3 3 0
      113 GETTABLEKS                       R3 R0 K22 ["anchor"]
      115 GETTABLEKS                       R4 R3 K23 ["kind"]
      117 JUMPIFNOTEQKS                    R4 K24 ["world"] ; [+36]
      119 LOADK                            R6 K22 ["anchor"]
      120 GETUPVAL                         R7 1
      121 DUPTABLE                         R9 K27 [{"kind", "position", "localPosition"}]
      122 GETTABLEKS                       R10 R3 K23 ["kind"]
      124 SETTABLEKS                       R10 R9 K23 ["kind"]
      126 GETTABLEKS                       R10 R3 K25 ["position"]
      128 SETTABLEKS                       R10 R9 K25 ["position"]
      130 GETTABLEKS                       R10 R3 K26 ["localPosition"]
      132 SETTABLEKS                       R10 R9 K26 ["localPosition"]
      134 NAMECALL                         R7 R7 K18 ["JSONEncode"]
      136 CALL                             R7 2 -1
      137 NAMECALL                         R4 R1 K9 ["SetAttribute"]
      139 CALL                             R4 -1 0
      140 GETIMPORT                        R4 K30 [Instance.new]
      142 LOADK                            R5 K31 ["ObjectValue"]
      143 CALL                             R4 1 1
      144 LOADK                            R5 K32 ["AnchorTarget"]
      145 SETTABLEKS                       R5 R4 K33 ["Name"]
      147 GETTABLEKS                       R5 R3 K34 ["target"]
      149 SETTABLEKS                       R5 R4 K35 ["Value"]
      151 SETTABLEKS                       R1 R4 K36 ["Parent"]
      153 JUMP                             ; [+9]
      154 LOADK                            R6 K22 ["anchor"]
      155 GETUPVAL                         R7 1
      156 MOVE                             R9 R3
      157 NAMECALL                         R7 R7 K18 ["JSONEncode"]
      159 CALL                             R7 2 -1
      160 NAMECALL                         R4 R1 K9 ["SetAttribute"]
      162 CALL                             R4 -1 0
      163 GETTABLEKS                       R4 R0 K37 ["screenshot"]
      165 JUMPIFNOT                        R4 ; [+10]
      166 LOADK                            R6 K37 ["screenshot"]
      167 GETUPVAL                         R7 1
      168 GETTABLEKS                       R9 R0 K37 ["screenshot"]
      170 NAMECALL                         R7 R7 K18 ["JSONEncode"]
      172 CALL                             R7 2 -1
      173 NAMECALL                         R4 R1 K9 ["SetAttribute"]
      175 CALL                             R4 -1 0
      176 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Adapters"]
       17 GETTABLEKS                       R3 R3 K11 ["Persistence"]
       19 GETTABLEKS                       R3 R3 K12 ["Constants"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Adapters"]
       26 GETTABLEKS                       R4 R4 K11 ["Persistence"]
       28 GETTABLEKS                       R4 R4 K13 ["CommonTypes"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K9 [require]
       33 GETTABLEKS                       R5 R1 K14 ["Viewport"]
       35 GETTABLEKS                       R5 R5 K15 ["resolveWorldPosition"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K16 ["Notes"]
       42 GETTABLEKS                       R6 R6 K17 ["Types"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K9 [require]
       47 GETTABLEKS                       R7 R1 K14 ["Viewport"]
       49 GETTABLEKS                       R7 R7 K17 ["Types"]
       51 CALL                             R6 1 1
       52 GETIMPORT                        R7 K9 [require]
       54 GETTABLEKS                       R8 R1 K10 ["Adapters"]
       56 GETTABLEKS                       R8 R8 K11 ["Persistence"]
       58 GETTABLEKS                       R8 R8 K18 ["Serialization"]
       60 CALL                             R7 1 1
       61 DUPCLOSURE                       R8 K19 [PROTO_0]
       62 CAPTURE                          VAL R7
       63 CAPTURE                          VAL R4
       64 CAPTURE                          VAL R2
       65 DUPCLOSURE                       R9 K20 [PROTO_1]
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R0
       68 DUPTABLE                         R10 K23 [{"capture", "write"}]
       69 SETTABLEKS                       R8 R10 K21 ["capture"]
       71 SETTABLEKS                       R9 R10 K22 ["write"]
       73 RETURN                           R10 1
