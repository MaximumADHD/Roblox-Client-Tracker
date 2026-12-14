PROTO_0:
        0 GETTABLEKS                       R6 R5 K0 ["viewportSize"]
        2 GETTABLEKS                       R7 R5 K1 ["camera"]
        4 DUPTABLE                         R8 K3 [{"viewport", "camera"}]
        5 DUPTABLE                         R9 K6 [{"x", "y"}]
        6 GETTABLEKS                       R10 R6 K7 ["X"]
        8 SETTABLEKS                       R10 R9 K4 ["x"]
       10 GETTABLEKS                       R10 R6 K8 ["Y"]
       12 SETTABLEKS                       R10 R9 K5 ["y"]
       14 SETTABLEKS                       R9 R8 K2 ["viewport"]
       16 JUMPIFNOT                        R7 ; [+23]
       17 DUPTABLE                         R9 K12 [{"transform", "fieldOfView", "fieldOfViewMode"}]
       18 NEWTABLE                         R10 0 1
       20 GETTABLEKS                       R11 R7 K9 ["transform"]
       22 NAMECALL                         R11 R11 K13 ["GetComponents"]
       24 CALL                             R11 1 -1
       25 SETLIST                          R10 R11 -1 [1]
       27 SETTABLEKS                       R10 R9 K9 ["transform"]
       29 GETTABLEKS                       R10 R7 K10 ["fieldOfView"]
       31 SETTABLEKS                       R10 R9 K10 ["fieldOfView"]
       33 GETTABLEKS                       R10 R7 K11 ["fieldOfViewMode"]
       35 GETTABLEKS                       R10 R10 K14 ["Name"]
       37 SETTABLEKS                       R10 R9 K11 ["fieldOfViewMode"]
       39 JUMP                             ; [+1]
       40 LOADNIL                          R9
       41 SETTABLEKS                       R9 R8 K1 ["camera"]
       43 LOADNIL                          R9
       44 GETTABLEKS                       R10 R0 K15 ["anchor"]
       46 GETTABLEKS                       R10 R10 K16 ["kind"]
       48 JUMPIFNOTEQKS                    R10 K17 ["world"] ; [+37]
       50 DUPTABLE                         R10 K21 [{["kind"] = "world", ["position"], ["target"], ["localPosition"]}]
       51 GETUPVAL                         R11 0
       52 GETTABLEKS                       R11 R11 K22 ["point3"]
       54 GETUPVAL                         R12 1
       55 GETTABLEKS                       R13 R0 K15 ["anchor"]
       57 CALL                             R12 1 -1
       58 CALL                             R11 -1 1
       59 SETTABLEKS                       R11 R10 K18 ["position"]
       61 GETTABLEKS                       R11 R0 K15 ["anchor"]
       63 GETTABLEKS                       R11 R11 K23 ["part"]
       65 SETTABLEKS                       R11 R10 K19 ["target"]
       67 GETTABLEKS                       R12 R0 K15 ["anchor"]
       69 GETTABLEKS                       R12 R12 K20 ["localPosition"]
       71 JUMPIFNOT                        R12 ; [+9]
       72 GETUPVAL                         R11 0
       73 GETTABLEKS                       R11 R11 K22 ["point3"]
       75 GETTABLEKS                       R12 R0 K15 ["anchor"]
       77 GETTABLEKS                       R12 R12 K20 ["localPosition"]
       79 CALL                             R11 1 1
       80 JUMP                             ; [+1]
       81 LOADNIL                          R11
       82 SETTABLEKS                       R11 R10 K20 ["localPosition"]
       84 MOVE                             R9 R10
       85 JUMP                             ; [+32]
       86 GETTABLEKS                       R11 R0 K15 ["anchor"]
       88 GETTABLEKS                       R11 R11 K0 ["viewportSize"]
       90 OR                               R10 R11 R6
       91 DUPTABLE                         R11 K25 [{["kind"] = "screen", ["position"]}]
       92 DUPTABLE                         R12 K6 [{"x", "y"}]
       93 GETTABLEKS                       R14 R0 K15 ["anchor"]
       95 GETTABLEKS                       R14 R14 K18 ["position"]
       97 GETTABLEKS                       R14 R14 K7 ["X"]
       99 GETTABLEKS                       R15 R10 K7 ["X"]
      101 DIV                              R13 R14 R15
      102 SETTABLEKS                       R13 R12 K4 ["x"]
      104 GETTABLEKS                       R14 R0 K15 ["anchor"]
      106 GETTABLEKS                       R14 R14 K18 ["position"]
      108 GETTABLEKS                       R14 R14 K8 ["Y"]
      110 GETTABLEKS                       R15 R10 K8 ["Y"]
      112 DIV                              R13 R14 R15
      113 SETTABLEKS                       R13 R12 K5 ["y"]
      115 SETTABLEKS                       R12 R11 K18 ["position"]
      117 MOVE                             R9 R11
      118 GETIMPORT                        R10 K28 [DateTime.now]
      120 CALL                             R10 0 1
      121 GETTABLEKS                       R10 R10 K29 ["UnixTimestampMillis"]
      123 DUPTABLE                         R11 K42 [{["schemaVersion"], ["id"], ["prompt"], ["status"] = "pending", ["timestamp"], ["modifiedTimestamp"], ["userId"], ["placeId"], ["captureMode"], ["view"], ["anchor"], ["screenshot"]}]
      124 GETUPVAL                         R12 2
      125 GETTABLEKS                       R12 R12 K43 ["SCHEMA_VERSION"]
      127 SETTABLEKS                       R12 R11 K30 ["schemaVersion"]
      129 SETTABLEKS                       R1 R11 K31 ["id"]
      131 GETTABLEKS                       R12 R0 K44 ["text"]
      133 SETTABLEKS                       R12 R11 K32 ["prompt"]
      135 SETTABLEKS                       R10 R11 K35 ["timestamp"]
      137 SETTABLEKS                       R10 R11 K36 ["modifiedTimestamp"]
      139 SETTABLEKS                       R2 R11 K37 ["userId"]
      141 GETTABLEKS                       R12 R3 K45 ["PlaceId"]
      143 SETTABLEKS                       R12 R11 K38 ["placeId"]
      145 SETTABLEKS                       R4 R11 K39 ["captureMode"]
      147 SETTABLEKS                       R8 R11 K40 ["view"]
      149 SETTABLEKS                       R9 R11 K15 ["anchor"]
      151 GETTABLEKS                       R12 R0 K41 ["screenshot"]
      153 SETTABLEKS                       R12 R11 K41 ["screenshot"]
      155 RETURN                           R11 1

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
       62 LOADK                            R4 K13 ["modifiedTimestamp"]
       63 GETTABLEKS                       R5 R0 K13 ["modifiedTimestamp"]
       65 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       67 CALL                             R2 3 0
       68 LOADK                            R4 K14 ["userId"]
       69 GETTABLEKS                       R5 R0 K14 ["userId"]
       71 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       73 CALL                             R2 3 0
       74 LOADK                            R4 K15 ["placeId"]
       75 GETTABLEKS                       R5 R0 K15 ["placeId"]
       77 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       79 CALL                             R2 3 0
       80 LOADK                            R4 K16 ["captureMode"]
       81 GETTABLEKS                       R5 R0 K16 ["captureMode"]
       83 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       85 CALL                             R2 3 0
       86 LOADK                            R4 K7 ["refinementReason"]
       87 GETTABLEKS                       R5 R0 K7 ["refinementReason"]
       89 NAMECALL                         R2 R1 K9 ["SetAttribute"]
       91 CALL                             R2 3 0
       92 GETTABLEKS                       R2 R0 K17 ["view"]
       94 GETTABLEKS                       R2 R2 K18 ["camera"]
       96 LOADK                            R5 K17 ["view"]
       97 JUMPIFNOT                        R2 ; [+7]
       98 GETUPVAL                         R6 1
       99 GETTABLEKS                       R8 R0 K17 ["view"]
      101 NAMECALL                         R6 R6 K19 ["JSONEncode"]
      103 CALL                             R6 2 1
      104 JUMP                             ; [+11]
      105 LOADK                            R7 K20 ["{\"viewport\":"]
      106 GETUPVAL                         R8 1
      107 GETTABLEKS                       R10 R0 K17 ["view"]
      109 GETTABLEKS                       R10 R10 K21 ["viewport"]
      111 NAMECALL                         R8 R8 K19 ["JSONEncode"]
      113 CALL                             R8 2 1
      114 LOADK                            R9 K22 [",\"camera\":null}"]
      115 CONCAT                           R6 R7 R9
      116 NAMECALL                         R3 R1 K9 ["SetAttribute"]
      118 CALL                             R3 3 0
      119 GETTABLEKS                       R3 R0 K23 ["anchor"]
      121 GETTABLEKS                       R4 R3 K24 ["kind"]
      123 JUMPIFNOTEQKS                    R4 K25 ["world"] ; [+43]
      125 LOADK                            R6 K23 ["anchor"]
      126 GETUPVAL                         R7 1
      127 DUPTABLE                         R9 K28 [{"kind", "position", "localPosition"}]
      128 GETTABLEKS                       R10 R3 K24 ["kind"]
      130 SETTABLEKS                       R10 R9 K24 ["kind"]
      132 GETTABLEKS                       R10 R3 K26 ["position"]
      134 SETTABLEKS                       R10 R9 K26 ["position"]
      136 GETTABLEKS                       R10 R3 K27 ["localPosition"]
      138 SETTABLEKS                       R10 R9 K27 ["localPosition"]
      140 NAMECALL                         R7 R7 K19 ["JSONEncode"]
      142 CALL                             R7 2 -1
      143 NAMECALL                         R4 R1 K9 ["SetAttribute"]
      145 CALL                             R4 -1 0
      146 GETIMPORT                        R4 K31 [Instance.new]
      148 LOADK                            R5 K32 ["ObjectValue"]
      149 CALL                             R4 1 1
      150 LOADK                            R5 K33 ["AnchorTarget"]
      151 SETTABLEKS                       R5 R4 K34 ["Name"]
      153 GETTABLEKS                       R5 R3 K35 ["target"]
      155 SETTABLEKS                       R5 R4 K36 ["Value"]
      157 GETUPVAL                         R5 2
      158 GETTABLEKS                       R5 R5 K37 ["writePlaytestMatch"]
      160 GETTABLEKS                       R6 R3 K38 ["targetPlaytestMatch"]
      162 MOVE                             R7 R4
      163 CALL                             R5 2 0
      164 SETTABLEKS                       R1 R4 K39 ["Parent"]
      166 JUMP                             ; [+9]
      167 LOADK                            R6 K23 ["anchor"]
      168 GETUPVAL                         R7 1
      169 MOVE                             R9 R3
      170 NAMECALL                         R7 R7 K19 ["JSONEncode"]
      172 CALL                             R7 2 -1
      173 NAMECALL                         R4 R1 K9 ["SetAttribute"]
      175 CALL                             R4 -1 0
      176 LOADK                            R6 K40 ["screenshot"]
      177 GETTABLEKS                       R7 R0 K40 ["screenshot"]
      179 NAMECALL                         R4 R1 K9 ["SetAttribute"]
      181 CALL                             R4 3 0
      182 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["readJsonAttribute"]
        3 MOVE                             R2 R0
        4 LOADK                            R3 K1 ["anchor"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R2 R1 K2 ["kind"]
        8 JUMPIFNOTEQKS                    R2 K3 ["world"] ; [+18]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K4 ["findReference"]
       13 MOVE                             R3 R0
       14 LOADK                            R4 K5 ["AnchorTarget"]
       15 CALL                             R2 2 1
       16 GETTABLEKS                       R3 R2 K6 ["Value"]
       18 SETTABLEKS                       R3 R1 K7 ["target"]
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K8 ["readPlaytestMatch"]
       23 MOVE                             R4 R2
       24 CALL                             R3 1 1
       25 SETTABLEKS                       R3 R1 K9 ["targetPlaytestMatch"]
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K10 ["readAttribute"]
       30 MOVE                             R3 R0
       31 LOADK                            R4 K11 ["timestamp"]
       32 LOADK                            R5 K12 ["number"]
       33 CALL                             R2 3 1
       34 LOADK                            R5 K13 ["modifiedTimestamp"]
       35 NAMECALL                         R3 R0 K14 ["GetAttribute"]
       37 CALL                             R3 2 1
       38 DUPTABLE                         R4 K25 [{"schemaVersion", "id", "prompt", "status", "timestamp", "modifiedTimestamp", "userId", "placeId", "captureMode", "view", "anchor", "screenshot", "refinementReason"}]
       39 GETUPVAL                         R5 0
       40 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
       42 MOVE                             R6 R0
       43 LOADK                            R7 K15 ["schemaVersion"]
       44 LOADK                            R8 K12 ["number"]
       45 CALL                             R5 3 1
       46 SETTABLEKS                       R5 R4 K15 ["schemaVersion"]
       48 GETUPVAL                         R5 0
       49 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
       51 MOVE                             R6 R0
       52 LOADK                            R7 K16 ["id"]
       53 LOADK                            R8 K26 ["string"]
       54 CALL                             R5 3 1
       55 SETTABLEKS                       R5 R4 K16 ["id"]
       57 GETUPVAL                         R5 0
       58 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
       60 MOVE                             R6 R0
       61 LOADK                            R7 K17 ["prompt"]
       62 LOADK                            R8 K26 ["string"]
       63 CALL                             R5 3 1
       64 SETTABLEKS                       R5 R4 K17 ["prompt"]
       66 GETUPVAL                         R5 0
       67 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
       69 MOVE                             R6 R0
       70 LOADK                            R7 K18 ["status"]
       71 LOADK                            R8 K26 ["string"]
       72 CALL                             R5 3 1
       73 SETTABLEKS                       R5 R4 K18 ["status"]
       75 SETTABLEKS                       R2 R4 K11 ["timestamp"]
       77 FASTCALL1                        TYPE R3 ; [+3]
       78 MOVE                             R7 R3
       79 GETIMPORT                        R6 K28 [type]
       81 CALL                             R6 1 1
       82 JUMPIFNOTEQKS                    R6 K12 ["number"] ; [+3]
       84 MOVE                             R5 R3
       85 JUMP                             ; [+1]
       86 MOVE                             R5 R2
       87 SETTABLEKS                       R5 R4 K13 ["modifiedTimestamp"]
       89 GETUPVAL                         R5 0
       90 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
       92 MOVE                             R6 R0
       93 LOADK                            R7 K19 ["userId"]
       94 LOADK                            R8 K12 ["number"]
       95 CALL                             R5 3 1
       96 SETTABLEKS                       R5 R4 K19 ["userId"]
       98 GETUPVAL                         R5 0
       99 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
      101 MOVE                             R6 R0
      102 LOADK                            R7 K20 ["placeId"]
      103 LOADK                            R8 K12 ["number"]
      104 CALL                             R5 3 1
      105 SETTABLEKS                       R5 R4 K20 ["placeId"]
      107 GETUPVAL                         R5 0
      108 GETTABLEKS                       R5 R5 K10 ["readAttribute"]
      110 MOVE                             R6 R0
      111 LOADK                            R7 K21 ["captureMode"]
      112 LOADK                            R8 K26 ["string"]
      113 CALL                             R5 3 1
      114 SETTABLEKS                       R5 R4 K21 ["captureMode"]
      116 GETUPVAL                         R5 0
      117 GETTABLEKS                       R5 R5 K0 ["readJsonAttribute"]
      119 MOVE                             R6 R0
      120 LOADK                            R7 K22 ["view"]
      121 CALL                             R5 2 1
      122 SETTABLEKS                       R5 R4 K22 ["view"]
      124 SETTABLEKS                       R1 R4 K1 ["anchor"]
      126 LOADK                            R7 K23 ["screenshot"]
      127 NAMECALL                         R5 R0 K14 ["GetAttribute"]
      129 CALL                             R5 2 1
      130 SETTABLEKS                       R5 R4 K23 ["screenshot"]
      132 LOADK                            R7 K24 ["refinementReason"]
      133 NAMECALL                         R5 R0 K14 ["GetAttribute"]
      135 CALL                             R5 2 1
      136 SETTABLEKS                       R5 R4 K24 ["refinementReason"]
      138 RETURN                           R4 1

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
       68 CAPTURE                          VAL R7
       69 DUPCLOSURE                       R10 K21 [PROTO_2]
       70 CAPTURE                          VAL R7
       71 DUPTABLE                         R11 K25 [{"capture", "write", "read"}]
       72 SETTABLEKS                       R8 R11 K22 ["capture"]
       74 SETTABLEKS                       R9 R11 K23 ["write"]
       76 SETTABLEKS                       R10 R11 K24 ["read"]
       78 RETURN                           R11 1
