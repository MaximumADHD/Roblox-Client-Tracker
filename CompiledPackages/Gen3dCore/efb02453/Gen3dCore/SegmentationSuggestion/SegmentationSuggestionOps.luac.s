PROTO_0:
        0 JUMPIFNOTEQKS                    R1 K0 ["none"] ; [+3]
        2 LOADK                            R2 K0 ["none"]
        3 RETURN                           R2 1
        4 JUMPIFNOTEQKS                    R1 K1 ["user"] ; [+3]
        6 LOADK                            R2 K1 ["user"]
        7 RETURN                           R2 1
        8 JUMPIFNOTEQKS                    R1 K2 ["schema"] ; [+3]
       10 LOADK                            R2 K2 ["schema"]
       11 RETURN                           R2 1
       12 JUMPIFNOTEQKS                    R1 K3 ["freeform"] ; [+3]
       14 LOADK                            R2 K3 ["freeform"]
       15 RETURN                           R2 1
       16 GETIMPORT                        R2 K5 [error]
       18 LOADK                            R3 K6 ["Segmentation suggestion %* returned unknown segmentation %*"]
       19 MOVE                             R5 R0
       20 FASTCALL1                        TOSTRING R1 ; [+3]
       21 MOVE                             R7 R1
       22 GETIMPORT                        R6 K8 [tostring]
       24 CALL                             R6 1 1
       25 NAMECALL                         R3 R3 K9 ["format"]
       27 CALL                             R3 3 1
       28 LOADN                            R4 0
       29 CALL                             R2 2 0
       30 RETURN                           R0 0

PROTO_1:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 2 2
        6 JUMPIFNOT                        R2 ; [+1]
        7 RETURN                           R3 1
        8 DUPTABLE                         R4 K5 [{["success"] = False, ["errorDetails"]}]
        9 DUPTABLE                         R5 K9 [{["kind"] = "Network", ["networkError"]}]
       10 FASTCALL1                        TOSTRING R3 ; [+3]
       11 MOVE                             R7 R3
       12 GETIMPORT                        R6 K11 [tostring]
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K8 ["networkError"]
       17 SETTABLEKS                       R5 R4 K4 ["errorDetails"]
       19 RETURN                           R4 1

PROTO_2:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+10]
        7 GETIMPORT                        R2 K4 [error]
        9 LOADK                            R3 K5 ["Segmentation suggestion %* completed without a result"]
       10 MOVE                             R5 R0
       11 NAMECALL                         R3 R3 K6 ["format"]
       13 CALL                             R3 2 1
       14 LOADN                            R4 0
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R3 R1 K7 ["segmentation"]
       18 JUMPIFNOTEQKS                    R3 K8 ["none"] ; [+3]
       20 LOADK                            R2 K8 ["none"]
       21 JUMP                             ; [+27]
       22 JUMPIFNOTEQKS                    R3 K9 ["user"] ; [+3]
       24 LOADK                            R2 K9 ["user"]
       25 JUMP                             ; [+23]
       26 JUMPIFNOTEQKS                    R3 K10 ["schema"] ; [+3]
       28 LOADK                            R2 K10 ["schema"]
       29 JUMP                             ; [+19]
       30 JUMPIFNOTEQKS                    R3 K11 ["freeform"] ; [+3]
       32 LOADK                            R2 K11 ["freeform"]
       33 JUMP                             ; [+15]
       34 GETIMPORT                        R4 K4 [error]
       36 LOADK                            R5 K12 ["Segmentation suggestion %* returned unknown segmentation %*"]
       37 MOVE                             R7 R0
       38 FASTCALL1                        TOSTRING R3 ; [+3]
       39 MOVE                             R9 R3
       40 GETIMPORT                        R8 K14 [tostring]
       42 CALL                             R8 1 1
       43 NAMECALL                         R5 R5 K6 ["format"]
       45 CALL                             R5 3 1
       46 LOADN                            R6 0
       47 CALL                             R4 2 0
       48 LOADNIL                          R2
       49 NEWTABLE                         R3 0 0
       51 NEWTABLE                         R4 0 0
       53 GETTABLEKS                       R6 R1 K15 ["parts"]
       55 FASTCALL1                        TYPEOF R6 ; [+2]
       56 GETIMPORT                        R5 K1 [typeof]
       58 CALL                             R5 1 1
       59 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+43]
       61 GETTABLEKS                       R5 R1 K15 ["parts"]
       63 LOADNIL                          R6
       64 LOADNIL                          R7
       65 FORGPREP                         R5
       66 FASTCALL1                        TYPEOF R9 ; [+3]
       67 MOVE                             R12 R9
       68 GETIMPORT                        R11 K1 [typeof]
       70 CALL                             R11 1 1
       71 JUMPIFNOTEQKS                    R11 K16 ["string"] ; [+6]
       73 LOADK                            R12 K17 ["^%s*(.-)%s*$"]
       74 NAMECALL                         R10 R9 K18 ["match"]
       76 CALL                             R10 2 1
       77 JUMP                             ; [+1]
       78 LOADNIL                          R10
       79 JUMPIFNOT                        R10 ; [+21]
       80 JUMPIFEQKS                       R10 K19 [""] ; [+20]
       82 GETIMPORT                        R12 K21 [string.lower]
       84 MOVE                             R13 R10
       85 CALL                             R12 1 1
       86 GETTABLE                         R11 R4 R12
       87 JUMPIF                           R11 ; [+13]
       88 GETIMPORT                        R11 K21 [string.lower]
       90 MOVE                             R12 R10
       91 CALL                             R11 1 1
       92 LOADB                            R12 1
       93 SETTABLE                         R12 R4 R11
       94 FASTCALL2                        TABLE_INSERT R3 R10 ; [+5]
       96 MOVE                             R12 R3
       97 MOVE                             R13 R10
       98 GETIMPORT                        R11 K23 [table.insert]
      100 CALL                             R11 2 0
      101 FORGLOOP                         R5 2 ; [-36]
      103 GETUPVAL                         R6 0
      104 GETTABLEKS                       R6 R6 K24 ["None"]
      106 JUMPIFEQ                         R2 R6 ; [+2]
      108 LOADB                            R5 0 +1
      109 LOADB                            R5 1
      110 JUMPIF                           R5 ; [+13]
      111 LENGTH                           R6 R3
      112 JUMPIFNOTEQKN                    R6 K25 [0] ; [+11]
      114 GETIMPORT                        R6 K4 [error]
      116 LOADK                            R7 K26 ["Segmentation suggestion %* returned %* without parts"]
      117 MOVE                             R9 R0
      118 MOVE                             R10 R2
      119 NAMECALL                         R7 R7 K6 ["format"]
      121 CALL                             R7 3 1
      122 LOADN                            R8 0
      123 CALL                             R6 2 0
      124 DUPTABLE                         R6 K29 [{"segmentation", "parts", "schemaId", "schemaName"}]
      125 SETTABLEKS                       R2 R6 K7 ["segmentation"]
      127 JUMPIFNOT                        R5 ; [+3]
      128 NEWTABLE                         R7 0 0
      130 JUMP                             ; [+1]
      131 MOVE                             R7 R3
      132 SETTABLEKS                       R7 R6 K15 ["parts"]
      134 GETTABLEKS                       R9 R1 K27 ["schemaId"]
      136 FASTCALL1                        TYPEOF R9 ; [+2]
      137 GETIMPORT                        R8 K1 [typeof]
      139 CALL                             R8 1 1
      140 JUMPIFNOTEQKS                    R8 K16 ["string"] ; [+4]
      142 GETTABLEKS                       R7 R1 K27 ["schemaId"]
      144 JUMP                             ; [+1]
      145 LOADNIL                          R7
      146 SETTABLEKS                       R7 R6 K27 ["schemaId"]
      148 GETTABLEKS                       R9 R1 K28 ["schemaName"]
      150 FASTCALL1                        TYPEOF R9 ; [+2]
      151 GETIMPORT                        R8 K1 [typeof]
      153 CALL                             R8 1 1
      154 JUMPIFNOTEQKS                    R8 K16 ["string"] ; [+4]
      156 GETTABLEKS                       R7 R1 K28 ["schemaName"]
      158 JUMP                             ; [+1]
      159 LOADNIL                          R7
      160 SETTABLEKS                       R7 R6 K28 ["schemaName"]
      162 RETURN                           R6 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["postWorkflowEndpointGenerateSegmentationSuggestion"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 NAMECALL                         R1 R1 K1 ["sendAsync"]
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getWorkflowEndpointGetSegmentationSuggestionStatus"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 NAMECALL                         R1 R1 K1 ["sendAsync"]
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_5:
        0 DUPTABLE                         R1 K2 [{"postGenerateSegmentationSuggestionAsync", "getSegmentationSuggestionStatusAsync"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 SETTABLEKS                       R2 R1 K0 ["postGenerateSegmentationSuggestionAsync"]
        5 NEWCLOSURE                       R2 P1
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R2 R1 K1 ["getSegmentationSuggestionStatusAsync"]
        9 RETURN                           R1 1

PROTO_6:
        0 GETTABLEKS                       R4 R2 K1 ["pollIntervalSec"]
        2 ORK                              R3 R4 K0 [1]
        3 GETTABLEKS                       R5 R2 K3 ["maxPollAttempts"]
        5 ORK                              R4 R5 K2 [60]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R6 R0 K4 ["postGenerateSegmentationSuggestionAsync"]
        9 DUPTABLE                         R7 K6 [{"body"}]
       10 DUPTABLE                         R8 K9 [{"textPrompt", "mode"}]
       11 GETTABLEKS                       R9 R1 K7 ["textPrompt"]
       13 SETTABLEKS                       R9 R8 K7 ["textPrompt"]
       15 GETTABLEKS                       R9 R1 K10 ["segmentationMode"]
       17 SETTABLEKS                       R9 R8 K8 ["mode"]
       19 SETTABLEKS                       R8 R7 K5 ["body"]
       21 CALL                             R5 2 1
       22 GETTABLEKS                       R6 R5 K11 ["success"]
       24 JUMPIF                           R6 ; [+10]
       25 GETTABLEKS                       R6 R2 K12 ["throwError"]
       27 MOVE                             R7 R5
       28 LOADK                            R8 K13 ["SegmentationSuggestion.postGenerateSegmentationSuggestionAsync"]
       29 CALL                             R6 2 0
       30 GETIMPORT                        R6 K15 [error]
       32 LOADK                            R7 K16 ["SegmentationSuggestion.postGenerateSegmentationSuggestionAsync failed"]
       33 LOADN                            R8 0
       34 CALL                             R6 2 0
       35 GETTABLEKS                       R6 R5 K17 ["data"]
       37 GETTABLEKS                       R6 R6 K18 ["jobId"]
       39 LOADB                            R8 0
       40 FASTCALL1                        TYPEOF R6 ; [+3]
       41 MOVE                             R10 R6
       42 GETIMPORT                        R9 K20 [typeof]
       44 CALL                             R9 1 1
       45 JUMPIFNOTEQKS                    R9 K21 ["string"] ; [+5]
       47 JUMPIFNOTEQKS                    R6 K22 [""] ; [+2]
       49 LOADB                            R8 0 +1
       50 LOADB                            R8 1
       51 FASTCALL2K                       ASSERT R8 K23 ; [+4]
       53 LOADK                            R9 K23 ["Expected jobId in response from SegmentationSuggestion.postGenerateSegmentationSuggestionAsync"]
       54 GETIMPORT                        R7 K25 [assert]
       56 CALL                             R7 2 0
       57 GETTABLEKS                       R7 R2 K26 ["debugLog"]
       59 JUMPIFNOT                        R7 ; [+10]
       60 GETIMPORT                        R7 K28 [print]
       62 LOADK                            R8 K29 ["[SegmentationSuggestionOps] started: jobId=%* prompt=\"%*\""]
       63 MOVE                             R10 R6
       64 GETTABLEKS                       R11 R1 K7 ["textPrompt"]
       66 NAMECALL                         R8 R8 K30 ["format"]
       68 CALL                             R8 3 1
       69 CALL                             R7 1 0
       70 LOADN                            R9 1
       71 MOVE                             R7 R4
       72 LOADN                            R8 1
       73 FORNPREP                         R7
       74 GETTABLEKS                       R10 R2 K31 ["isCanceled"]
       76 JUMPIFNOT                        R10 ; [+11]
       77 GETTABLEKS                       R10 R2 K31 ["isCanceled"]
       79 CALL                             R10 0 1
       80 JUMPIFNOT                        R10 ; [+7]
       81 GETIMPORT                        R10 K15 [error]
       83 GETUPVAL                         R11 1
       84 GETTABLEKS                       R11 R11 K32 ["CANCELED_ERROR"]
       86 LOADN                            R12 0
       87 CALL                             R10 2 0
       88 GETUPVAL                         R10 0
       89 GETTABLEKS                       R11 R0 K33 ["getSegmentationSuggestionStatusAsync"]
       91 DUPTABLE                         R12 K35 [{"id"}]
       92 SETTABLEKS                       R6 R12 K34 ["id"]
       94 CALL                             R10 2 1
       95 GETTABLEKS                       R11 R10 K11 ["success"]
       97 JUMPIFNOT                        R11 ; [+70]
       98 GETTABLEKS                       R11 R10 K17 ["data"]
      100 GETTABLEKS                       R11 R11 K36 ["status"]
      102 GETUPVAL                         R12 2
      103 GETTABLEKS                       R12 R12 K37 ["STATUS_COMPLETED"]
      105 JUMPIFNOTEQ                      R11 R12 ; [+34]
      107 GETUPVAL                         R12 3
      108 MOVE                             R13 R6
      109 GETTABLEKS                       R14 R10 K17 ["data"]
      111 GETTABLEKS                       R14 R14 K38 ["result"]
      113 CALL                             R12 2 1
      114 GETTABLEKS                       R13 R2 K26 ["debugLog"]
      116 JUMPIFNOT                        R13 ; [+22]
      117 GETIMPORT                        R13 K28 [print]
      119 LOADK                            R14 K39 ["[SegmentationSuggestionOps] %* completed: %* %* [%*]"]
      120 MOVE                             R16 R6
      121 GETTABLEKS                       R17 R12 K40 ["segmentation"]
      123 GETTABLEKS                       R19 R12 K41 ["schemaId"]
      125 FASTCALL1                        TOSTRING R19 ; [+2]
      126 GETIMPORT                        R18 K43 [tostring]
      128 CALL                             R18 1 1
      129 GETIMPORT                        R19 K46 [table.concat]
      131 GETTABLEKS                       R20 R12 K47 ["parts"]
      133 LOADK                            R21 K48 [", "]
      134 CALL                             R19 2 1
      135 NAMECALL                         R14 R14 K30 ["format"]
      137 CALL                             R14 5 1
      138 CALL                             R13 1 0
      139 RETURN                           R12 1
      140 GETUPVAL                         R12 2
      141 GETTABLEKS                       R12 R12 K49 ["STATUS_CANCELED"]
      143 JUMPIFNOTEQ                      R11 R12 ; [+9]
      145 GETIMPORT                        R12 K15 [error]
      147 GETUPVAL                         R13 1
      148 GETTABLEKS                       R13 R13 K32 ["CANCELED_ERROR"]
      150 LOADN                            R14 0
      151 CALL                             R12 2 0
      152 JUMP                             ; [+50]
      153 GETUPVAL                         R12 2
      154 GETTABLEKS                       R12 R12 K50 ["STATUS_FAILED"]
      156 JUMPIFNOTEQ                      R11 R12 ; [+46]
      158 GETIMPORT                        R12 K15 [error]
      160 LOADK                            R13 K51 ["Segmentation suggestion %* failed"]
      161 MOVE                             R15 R6
      162 NAMECALL                         R13 R13 K30 ["format"]
      164 CALL                             R13 2 1
      165 LOADN                            R14 0
      166 CALL                             R12 2 0
      167 JUMP                             ; [+35]
      168 GETTABLEKS                       R11 R10 K52 ["httpDetails"]
      170 JUMPIFEQKNIL                     R11 ; [+12]
      172 GETTABLEKS                       R11 R2 K12 ["throwError"]
      174 MOVE                             R12 R10
      175 LOADK                            R13 K53 ["SegmentationSuggestion.getSegmentationSuggestionStatusAsync"]
      176 CALL                             R11 2 0
      177 GETIMPORT                        R11 K15 [error]
      179 LOADK                            R12 K54 ["SegmentationSuggestion.getSegmentationSuggestionStatusAsync failed"]
      180 LOADN                            R13 0
      181 CALL                             R11 2 0
      182 JUMP                             ; [+20]
      183 GETTABLEKS                       R11 R10 K55 ["errorDetails"]
      185 JUMPIFNOT                        R11 ; [+4]
      186 GETTABLEKS                       R11 R10 K55 ["errorDetails"]
      188 GETTABLEKS                       R11 R11 K56 ["networkError"]
      190 GETIMPORT                        R12 K58 [warn]
      192 LOADK                            R13 K59 ["[SegmentationSuggestionOps] %* transient poll failure: %*"]
      193 MOVE                             R15 R6
      194 FASTCALL1                        TOSTRING R11 ; [+3]
      195 MOVE                             R17 R11
      196 GETIMPORT                        R16 K43 [tostring]
      198 CALL                             R16 1 1
      199 NAMECALL                         R13 R13 K30 ["format"]
      201 CALL                             R13 3 1
      202 CALL                             R12 1 0
      203 GETIMPORT                        R11 K62 [task.wait]
      205 MOVE                             R12 R3
      206 CALL                             R11 1 0
      207 FORNLOOP                         R7
      208 GETIMPORT                        R7 K15 [error]
      210 LOADK                            R8 K63 ["Segmentation suggestion %* timed out after %* attempts"]
      211 MOVE                             R10 R6
      212 MOVE                             R11 R4
      213 NAMECALL                         R8 R8 K30 ["format"]
      215 CALL                             R8 3 1
      216 LOADN                            R9 0
      217 CALL                             R7 2 0
      218 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Constants"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["SegmentMesh"]
       16 GETTABLEKS                       R3 R3 K8 ["SegmentationEnums"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R3 R2 K9 ["SuggestedSegmentation"]
       21 DUPCLOSURE                       R4 K10 [PROTO_0]
       22 DUPCLOSURE                       R5 K11 [PROTO_1]
       23 DUPCLOSURE                       R6 K12 [PROTO_2]
       24 CAPTURE                          VAL R3
       25 NEWTABLE                         R7 4 0
       27 LOADK                            R8 K13 ["Segmentation suggestion was canceled"]
       28 SETTABLEKS                       R8 R7 K14 ["CANCELED_ERROR"]
       30 DUPCLOSURE                       R8 K15 [PROTO_5]
       31 SETTABLEKS                       R8 R7 K16 ["apiFromClient"]
       33 DUPCLOSURE                       R8 K17 [PROTO_6]
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R7
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R6
       38 SETTABLEKS                       R8 R7 K18 ["suggestAsync"]
       40 RETURN                           R7 1
