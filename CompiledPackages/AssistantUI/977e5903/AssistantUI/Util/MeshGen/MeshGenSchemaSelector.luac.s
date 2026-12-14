PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R10 R6 K0 ["id"]
        8 LOADK                            R11 K1 ["|"]
        9 GETTABLEKS                       R12 R6 K2 ["name"]
       11 CONCAT                           R9 R10 R12
       12 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       14 MOVE                             R8 R1
       15 GETIMPORT                        R7 K5 [table.insert]
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-13]
       20 GETIMPORT                        R2 K7 [table.concat]
       22 MOVE                             R3 R1
       23 LOADK                            R4 K8 ["\n"]
       24 CALL                             R2 2 -1
       25 RETURN                           R2 -1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["id"]
        8 LOADB                            R8 1
        9 SETTABLE                         R8 R1 R7
       10 FORGLOOP                         R2 2 ; [-5]
       12 RETURN                           R1 1

PROTO_2:
        0 LENGTH                           R1 R0
        1 LOADN                            R2 8
        2 JUMPIFNOTLE                      R1 R2 ; [+2]
        4 RETURN                           R0 1
        5 NEWTABLE                         R1 0 0
        7 GETTABLEN                        R2 R0 1
        8 SETTABLEN                        R2 R1 1
        9 GETTABLEN                        R2 R0 2
       10 SETTABLEN                        R2 R1 2
       11 GETTABLEN                        R2 R0 3
       12 SETTABLEN                        R2 R1 3
       13 GETTABLEN                        R2 R0 4
       14 SETTABLEN                        R2 R1 4
       15 GETTABLEN                        R2 R0 5
       16 SETTABLEN                        R2 R1 5
       17 GETTABLEN                        R2 R0 6
       18 SETTABLEN                        R2 R1 6
       19 GETTABLEN                        R2 R0 7
       20 SETTABLEN                        R2 R1 7
       21 GETTABLEN                        R2 R0 8
       22 SETTABLEN                        R2 R1 8
       23 RETURN                           R1 1

PROTO_3:
        0 LOADK                            R5 K0 ["%S"]
        1 NAMECALL                         R3 R0 K1 ["match"]
        3 CALL                             R3 2 1
        4 JUMPIFNOTEQKNIL                  R3 ; [+5]
        6 LOADNIL                          R3
        7 LOADB                            R4 0
        8 LOADB                            R5 1
        9 RETURN                           R3 3
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K2 ["get"]
       13 CALL                             R4 0 1
       14 GETTABLEKS                       R4 R4 K3 ["segmentationSuggestion"]
       16 GETTABLEKS                       R4 R4 K4 ["suggestAsync"]
       18 DUPTABLE                         R5 K8 [{"textPrompt", "segmentationMode", "isCanceled"}]
       19 SETTABLEKS                       R0 R5 K5 ["textPrompt"]
       21 SETTABLEKS                       R1 R5 K6 ["segmentationMode"]
       23 SETTABLEKS                       R2 R5 K7 ["isCanceled"]
       25 FASTPCALL                        pcall 2 ; [+2]
       26 GETIMPORT                        R3 K10 [pcall]
       28 CALL                             R3 2 2
       29 JUMPIF                           R3 ; [+40]
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K11 ["SegmentationSuggestionOps"]
       33 GETTABLEKS                       R5 R5 K12 ["CANCELED_ERROR"]
       35 FASTCALL1                        TYPEOF R4 ; [+3]
       36 MOVE                             R7 R4
       37 GETIMPORT                        R6 K14 [typeof]
       39 CALL                             R6 1 1
       40 JUMPIFNOTEQKS                    R6 K15 ["string"] ; [+8]
       42 JUMPIFNOTEQ                      R4 R5 ; [+6]
       44 LOADNIL                          R6
       45 LOADB                            R7 0
       46 LOADB                            R8 0
       47 MOVE                             R9 R5
       48 RETURN                           R6 4
       49 GETIMPORT                        R6 K17 [warn]
       51 LOADK                            R7 K18 ["[MeshGenSchemaSelector] segmentation suggestion failed: %*"]
       52 FASTCALL1                        TOSTRING R4 ; [+3]
       53 MOVE                             R10 R4
       54 GETIMPORT                        R9 K20 [tostring]
       56 CALL                             R9 1 1
       57 NAMECALL                         R7 R7 K21 ["format"]
       59 CALL                             R7 2 1
       60 CALL                             R6 1 0
       61 LOADNIL                          R6
       62 LOADB                            R7 0
       63 LOADB                            R8 0
       64 FASTCALL1                        TOSTRING R4 ; [+3]
       65 MOVE                             R10 R4
       66 GETIMPORT                        R9 K20 [tostring]
       68 CALL                             R9 1 1
       69 RETURN                           R6 4
       70 GETUPVAL                         R5 2
       71 GETTABLEKS                       R5 R5 K22 ["FFlagDebugLogAssistantUI"]
       73 JUMPIFNOT                        R5 ; [+22]
       74 GETIMPORT                        R5 K24 [print]
       76 LOADK                            R6 K25 ["[MeshGenSchemaSelector] backend suggested %* %* for \"%*\": %*"]
       77 GETTABLEKS                       R8 R4 K26 ["segmentation"]
       79 GETTABLEKS                       R10 R4 K27 ["schemaId"]
       81 FASTCALL1                        TOSTRING R10 ; [+2]
       82 GETIMPORT                        R9 K20 [tostring]
       84 CALL                             R9 1 1
       85 MOVE                             R10 R0
       86 GETIMPORT                        R11 K30 [table.concat]
       88 GETTABLEKS                       R12 R4 K31 ["parts"]
       90 LOADK                            R13 K32 [", "]
       91 CALL                             R11 2 1
       92 NAMECALL                         R6 R6 K21 ["format"]
       94 CALL                             R6 5 1
       95 CALL                             R5 1 0
       96 GETTABLEKS                       R5 R4 K26 ["segmentation"]
       98 JUMPIFNOTEQKS                    R5 K33 ["none"] ; [+5]
      100 LOADNIL                          R6
      101 LOADB                            R7 0
      102 LOADB                            R8 1
      103 RETURN                           R6 3
      104 JUMPIFNOTEQKS                    R5 K34 ["schema"] ; [+8]
      106 GETUPVAL                         R6 3
      107 GETTABLEKS                       R7 R4 K31 ["parts"]
      109 CALL                             R6 1 1
      110 LOADB                            R7 1
      111 LOADB                            R8 0
      112 RETURN                           R6 3
      113 JUMPIFEQKS                       R5 K35 ["user"] ; [+3]
      115 JUMPIFNOTEQKS                    R5 K36 ["freeform"] ; [+8]
      117 GETUPVAL                         R6 3
      118 GETTABLEKS                       R7 R4 K31 ["parts"]
      120 CALL                             R6 1 1
      121 LOADB                            R7 0
      122 LOADB                            R8 0
      123 RETURN                           R6 3
      124 LOADNIL                          R6
      125 LOADB                            R7 0
      126 LOADB                            R8 0
      127 RETURN                           R6 3

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantGen3dBackendSegmentationSuggestion"]
        3 JUMPIFNOT                        R3 ; [+6]
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 MOVE                             R6 R2
        8 CALL                             R3 3 -1
        9 RETURN                           R3 -1
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["suggestSchemaOrPartsAsync"]
       13 MOVE                             R4 R0
       14 MOVE                             R5 R1
       15 GETUPVAL                         R6 3
       16 GETUPVAL                         R7 4
       17 CALL                             R3 4 3
       18 JUMPIFNOT                        R5 ; [+16]
       19 GETUPVAL                         R6 0
       20 GETTABLEKS                       R6 R6 K2 ["FFlagDebugLogAssistantUI"]
       22 JUMPIFNOT                        R6 ; [+8]
       23 GETIMPORT                        R6 K4 [print]
       25 LOADK                            R7 K5 ["[MeshGenSchemaSelector] LLM detected explicit no-segmentation intent for \"%*\""]
       26 MOVE                             R9 R0
       27 NAMECALL                         R7 R7 K6 ["format"]
       29 CALL                             R7 2 1
       30 CALL                             R6 1 0
       31 LOADNIL                          R6
       32 LOADB                            R7 0
       33 LOADB                            R8 1
       34 RETURN                           R6 3
       35 JUMPIFNOT                        R3 ; [+48]
       36 GETUPVAL                         R6 5
       37 LOADNIL                          R7
       38 LOADNIL                          R8
       39 FORGPREP                         R6
       40 GETTABLEKS                       R11 R10 K7 ["id"]
       42 JUMPIFNOTEQ                      R11 R3 ; [+27]
       44 GETUPVAL                         R11 0
       45 GETTABLEKS                       R11 R11 K2 ["FFlagDebugLogAssistantUI"]
       47 JUMPIFNOT                        R11 ; [+17]
       48 GETIMPORT                        R11 K4 [print]
       50 LOADK                            R12 K8 ["[MeshGenSchemaSelector] matched schema \"%*\" (%*): %*"]
       51 GETTABLEKS                       R14 R10 K7 ["id"]
       53 GETTABLEKS                       R15 R10 K9 ["name"]
       55 GETIMPORT                        R16 K12 [table.concat]
       57 GETTABLEKS                       R17 R10 K13 ["parts"]
       59 LOADK                            R18 K14 [", "]
       60 CALL                             R16 2 1
       61 NAMECALL                         R12 R12 K6 ["format"]
       63 CALL                             R12 4 1
       64 CALL                             R11 1 0
       65 GETTABLEKS                       R11 R10 K13 ["parts"]
       67 LOADB                            R12 1
       68 LOADB                            R13 0
       69 RETURN                           R11 3
       70 FORGLOOP                         R6 2 ; [-31]
       72 GETUPVAL                         R6 0
       73 GETTABLEKS                       R6 R6 K2 ["FFlagDebugLogAssistantUI"]
       75 JUMPIFNOT                        R6 ; [+8]
       76 GETIMPORT                        R6 K4 [print]
       78 LOADK                            R7 K15 ["[MeshGenSchemaSelector] schema ID \"%*\" not found in table, treating as no match"]
       79 MOVE                             R9 R3
       80 NAMECALL                         R7 R7 K6 ["format"]
       82 CALL                             R7 2 1
       83 CALL                             R6 1 0
       84 GETUPVAL                         R6 0
       85 GETTABLEKS                       R6 R6 K2 ["FFlagDebugLogAssistantUI"]
       87 JUMPIFNOT                        R6 ; [+15]
       88 GETIMPORT                        R6 K4 [print]
       90 LOADK                            R7 K16 ["[MeshGenSchemaSelector] free-form parts: %*"]
       91 JUMPIFNOT                        R4 ; [+6]
       92 GETIMPORT                        R9 K12 [table.concat]
       94 MOVE                             R10 R4
       95 LOADK                            R11 K14 [", "]
       96 CALL                             R9 2 1
       97 JUMP                             ; [+1]
       98 LOADK                            R9 K17 ["(nil)"]
       99 NAMECALL                         R7 R7 K6 ["format"]
      101 CALL                             R7 2 1
      102 CALL                             R6 1 0
      103 MOVE                             R6 R4
      104 LOADB                            R7 0
      105 LOADB                            R8 0
      106 RETURN                           R6 3

PROTO_5:
        0 LOADK                            R3 K0 ["^%s*(.-)%s*$"]
        1 NAMECALL                         R1 R0 K1 ["match"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+11]
        5 LENGTH                           R2 R1
        6 LOADN                            R3 0
        7 JUMPIFNOTLT                      R3 R2 ; [+8]
        9 GETUPVAL                         R3 0
       10 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       12 MOVE                             R4 R1
       13 GETIMPORT                        R2 K4 [table.insert]
       15 CALL                             R2 2 0
       16 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 NEWTABLE                         R1 0 0
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          VAL R1
        8 FASTCALL1                        TYPEOF R0 ; [+3]
        9 MOVE                             R4 R0
       10 GETIMPORT                        R3 K1 [typeof]
       12 CALL                             R3 1 1
       13 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+35]
       15 MOVE                             R3 R0
       16 LOADNIL                          R4
       17 LOADNIL                          R5
       18 FORGPREP                         R3
       19 FASTCALL1                        TYPEOF R7 ; [+3]
       20 MOVE                             R9 R7
       21 GETIMPORT                        R8 K1 [typeof]
       23 CALL                             R8 1 1
       24 JUMPIFNOTEQKS                    R8 K3 ["string"] ; [+17]
       26 LOADK                            R10 K4 ["^%s*(.-)%s*$"]
       27 NAMECALL                         R8 R7 K5 ["match"]
       29 CALL                             R8 2 1
       30 JUMPIFNOT                        R8 ; [+11]
       31 LENGTH                           R9 R8
       32 LOADN                            R10 0
       33 JUMPIFNOTLT                      R10 R9 ; [+8]
       35 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
       37 MOVE                             R10 R1
       38 MOVE                             R11 R8
       39 GETIMPORT                        R9 K7 [table.insert]
       41 CALL                             R9 2 0
       42 LENGTH                           R8 R1
       43 LOADN                            R9 16
       44 JUMPIFLE                         R9 R8 ; [+46]
       46 FORGLOOP                         R3 2 ; [-28]
       48 JUMP                             ; [+42]
       49 FASTCALL1                        TYPEOF R0 ; [+3]
       50 MOVE                             R4 R0
       51 GETIMPORT                        R3 K1 [typeof]
       53 CALL                             R3 1 1
       54 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+34]
       56 LENGTH                           R3 R0
       57 JUMPIFNOTEQKN                    R3 K8 [0] ; [+3]
       59 LOADNIL                          R3
       60 RETURN                           R3 1
       61 LOADK                            R5 K9 ["[^,]+"]
       62 NAMECALL                         R3 R0 K10 ["gmatch"]
       64 CALL                             R3 2 3
       65 FORGPREP                         R3
       66 LOADK                            R10 K4 ["^%s*(.-)%s*$"]
       67 NAMECALL                         R8 R6 K5 ["match"]
       69 CALL                             R8 2 1
       70 JUMPIFNOT                        R8 ; [+11]
       71 LENGTH                           R9 R8
       72 LOADN                            R10 0
       73 JUMPIFNOTLT                      R10 R9 ; [+8]
       75 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
       77 MOVE                             R10 R1
       78 MOVE                             R11 R8
       79 GETIMPORT                        R9 K7 [table.insert]
       81 CALL                             R9 2 0
       82 LENGTH                           R8 R1
       83 LOADN                            R9 16
       84 JUMPIFLE                         R9 R8 ; [+6]
       86 FORGLOOP                         R3 1 ; [-21]
       88 JUMP                             ; [+2]
       89 LOADNIL                          R3
       90 RETURN                           R3 1
       91 LENGTH                           R4 R1
       92 JUMPIFNOTEQKN                    R4 K8 [0] ; [+3]
       94 LOADNIL                          R3
       95 RETURN                           R3 1
       96 MOVE                             R3 R1
       97 RETURN                           R3 1

PROTO_7:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADB                            R1 0
        3 RETURN                           R1 1
        4 FASTCALL1                        TYPEOF R0 ; [+3]
        5 MOVE                             R2 R0
        6 GETIMPORT                        R1 K1 [typeof]
        8 CALL                             R1 1 1
        9 JUMPIFNOTEQKS                    R1 K2 ["string"] ; [+8]
       11 LENGTH                           R2 R0
       12 LOADN                            R3 0
       13 JUMPIFLT                         R3 R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1
       18 FASTCALL1                        TYPEOF R0 ; [+3]
       19 MOVE                             R2 R0
       20 GETIMPORT                        R1 K1 [typeof]
       22 CALL                             R1 1 1
       23 JUMPIFNOTEQKS                    R1 K3 ["table"] ; [+22]
       25 MOVE                             R1 R0
       26 LOADNIL                          R2
       27 LOADNIL                          R3
       28 FORGPREP                         R1
       29 FASTCALL1                        TYPEOF R5 ; [+3]
       30 MOVE                             R7 R5
       31 GETIMPORT                        R6 K1 [typeof]
       33 CALL                             R6 1 1
       34 JUMPIFNOTEQKS                    R6 K2 ["string"] ; [+7]
       36 LENGTH                           R6 R5
       37 LOADN                            R7 0
       38 JUMPIFNOTLT                      R7 R6 ; [+3]
       40 LOADB                            R6 1
       41 RETURN                           R6 1
       42 FORGLOOP                         R1 2 ; [-14]
       44 LOADB                            R1 0
       45 RETURN                           R1 1
       46 LOADB                            R1 0
       47 RETURN                           R1 1

PROTO_8:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R2
        3 RETURN                           R2 1
        4 GETUPVAL                         R2 0
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 JUMPIFNOT                        R2 ; [+6]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K0 ["SegmentationArg"]
       11 GETTABLEKS                       R2 R2 K1 ["Explicit"]
       13 RETURN                           R2 1
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K0 ["SegmentationArg"]
       17 GETTABLEKS                       R2 R2 K2 ["None"]
       19 RETURN                           R2 1

PROTO_9:
        0 LOADNIL                          R4
        1 GETUPVAL                         R5 0
        2 MOVE                             R6 R1
        3 CALL                             R5 1 1
        4 JUMPIFEQKNIL                     R0 ; [+34]
        6 LOADB                            R7 1
        7 GETUPVAL                         R8 1
        8 GETTABLEKS                       R8 R8 K0 ["SegmentationArg"]
       10 GETTABLEKS                       R8 R8 K1 ["Auto"]
       12 JUMPIFEQ                         R0 R8 ; [+18]
       14 LOADB                            R7 1
       15 GETUPVAL                         R8 1
       16 GETTABLEKS                       R8 R8 K0 ["SegmentationArg"]
       18 GETTABLEKS                       R8 R8 K2 ["None"]
       20 JUMPIFEQ                         R0 R8 ; [+10]
       22 GETUPVAL                         R8 1
       23 GETTABLEKS                       R8 R8 K0 ["SegmentationArg"]
       25 GETTABLEKS                       R8 R8 K3 ["Explicit"]
       27 JUMPIFEQ                         R0 R8 ; [+2]
       29 LOADB                            R7 0 +1
       30 LOADB                            R7 1
       31 FASTCALL2K                       ASSERT R7 K4 ; [+4]
       33 LOADK                            R8 K4 ["segmentation must be \"auto\", \"none\", or \"explicit\""]
       34 GETIMPORT                        R6 K6 [assert]
       36 CALL                             R6 2 0
       37 MOVE                             R4 R0
       38 JUMP                             ; [+12]
       39 JUMPIFNOT                        R5 ; [+6]
       40 GETUPVAL                         R6 1
       41 GETTABLEKS                       R6 R6 K0 ["SegmentationArg"]
       43 GETTABLEKS                       R4 R6 K3 ["Explicit"]
       45 JUMP                             ; [+5]
       46 GETUPVAL                         R6 1
       47 GETTABLEKS                       R6 R6 K0 ["SegmentationArg"]
       49 GETTABLEKS                       R4 R6 K1 ["Auto"]
       51 GETUPVAL                         R6 1
       52 GETTABLEKS                       R6 R6 K0 ["SegmentationArg"]
       54 GETTABLEKS                       R6 R6 K2 ["None"]
       56 JUMPIFNOTEQ                      R4 R6 ; [+3]
       58 LOADNIL                          R6
       59 RETURN                           R6 1
       60 GETUPVAL                         R6 1
       61 GETTABLEKS                       R6 R6 K0 ["SegmentationArg"]
       63 GETTABLEKS                       R6 R6 K3 ["Explicit"]
       65 JUMPIFNOTEQ                      R4 R6 ; [+23]
       67 GETUPVAL                         R6 2
       68 MOVE                             R7 R1
       69 CALL                             R6 1 1
       70 JUMPIFNOTEQKNIL                  R6 ; [+14]
       72 GETIMPORT                        R7 K8 [error]
       74 LOADK                            R8 K9 ["segmentation=\"explicit\" requires a non-empty partNames argument (got: %*)"]
       75 FASTCALL1                        TOSTRING R1 ; [+3]
       76 MOVE                             R11 R1
       77 GETIMPORT                        R10 K11 [tostring]
       79 CALL                             R10 1 1
       80 NAMECALL                         R8 R8 K12 ["format"]
       82 CALL                             R8 2 1
       83 LOADN                            R9 0
       84 CALL                             R7 2 0
       85 GETUPVAL                         R7 3
       86 MOVE                             R8 R6
       87 CALL                             R7 1 1
       88 RETURN                           R7 1
       89 GETUPVAL                         R6 4
       90 MOVE                             R7 R2
       91 MOVE                             R8 R3
       92 CALL                             R6 2 4
       93 GETUPVAL                         R10 5
       94 GETTABLEKS                       R10 R10 K13 ["FFlagAssistantGen3dAutoSegmentation"]
       96 JUMPIF                           R10 ; [+4]
       97 GETUPVAL                         R10 5
       98 GETTABLEKS                       R10 R10 K14 ["FFlagAssistantGen3dBackendSegmentationSuggestion"]
      100 JUMPIFNOT                        R10 ; [+3]
      101 JUMPIFNOT                        R8 ; [+2]
      102 LOADNIL                          R10
      103 RETURN                           R10 1
      104 JUMPIFEQKNIL                     R6 ; [+4]
      106 LENGTH                           R10 R6
      107 JUMPIFNOTEQKN                    R10 K15 [0] ; [+21]
      109 JUMPIFNOT                        R9 ; [+10]
      110 GETIMPORT                        R10 K8 [error]
      112 LOADK                            R11 K16 ["Auto-segmentation failed for prompt \"%*\": %*. Pass segmentation=\"none\", or pass segmentation=\"explicit\" with partNames."]
      113 MOVE                             R13 R2
      114 MOVE                             R14 R9
      115 NAMECALL                         R11 R11 K12 ["format"]
      117 CALL                             R11 3 1
      118 LOADN                            R12 0
      119 CALL                             R10 2 0
      120 GETIMPORT                        R10 K8 [error]
      122 LOADK                            R11 K17 ["Auto-segmentation failed: could not derive part names for prompt \"%*\". Retry, or pass segmentation=\"none\", or pass segmentation=\"explicit\" with partNames."]
      123 MOVE                             R13 R2
      124 NAMECALL                         R11 R11 K12 ["format"]
      126 CALL                             R11 2 1
      127 LOADN                            R12 0
      128 CALL                             R10 2 0
      129 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Parent"]
       23 GETTABLEKS                       R4 R4 K10 ["Gen3dCore"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETIMPORT                        R5 K1 [script]
       30 GETTABLEKS                       R5 R5 K9 ["Parent"]
       32 GETTABLEKS                       R5 R5 K11 ["MeshGenSchemas"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K12 ["Util"]
       39 GETTABLEKS                       R6 R6 K13 ["Gen3dUtils"]
       41 GETTABLEKS                       R6 R6 K14 ["SchemaSelector"]
       43 CALL                             R5 1 1
       44 GETTABLEKS                       R6 R3 K15 ["SegmentationEnums"]
       46 GETTABLEKS                       R7 R4 K16 ["SCHEMAS"]
       48 DUPCLOSURE                       R8 K17 [PROTO_0]
       49 DUPCLOSURE                       R9 K18 [PROTO_1]
       50 MOVE                             R10 R8
       51 MOVE                             R11 R7
       52 CALL                             R10 1 1
       53 NEWTABLE                         R11 0 0
       55 MOVE                             R12 R7
       56 LOADNIL                          R13
       57 LOADNIL                          R14
       58 FORGPREP                         R12
       59 GETTABLEKS                       R17 R16 K19 ["id"]
       61 LOADB                            R18 1
       62 SETTABLE                         R18 R11 R17
       63 FORGLOOP                         R12 2 ; [-5]
       65 DUPCLOSURE                       R12 K20 [PROTO_2]
       66 DUPCLOSURE                       R13 K21 [PROTO_3]
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R12
       71 DUPCLOSURE                       R14 K22 [PROTO_4]
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R13
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R10
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R7
       78 DUPCLOSURE                       R15 K23 [PROTO_6]
       79 DUPCLOSURE                       R16 K24 [PROTO_7]
       80 DUPCLOSURE                       R17 K25 [PROTO_8]
       81 CAPTURE                          VAL R16
       82 CAPTURE                          VAL R6
       83 DUPCLOSURE                       R18 K26 [PROTO_9]
       84 CAPTURE                          VAL R16
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R15
       87 CAPTURE                          VAL R12
       88 CAPTURE                          VAL R14
       89 CAPTURE                          VAL R2
       90 DUPTABLE                         R19 K33 [{["suggestPartsAsync"], ["parsePartNames"], ["resolveSegmentationAsync"], ["inferUISegmentation"], ["MAX_HANDLER_PARTS"] = 8}]
       91 SETTABLEKS                       R14 R19 K27 ["suggestPartsAsync"]
       93 SETTABLEKS                       R15 R19 K28 ["parsePartNames"]
       95 SETTABLEKS                       R18 R19 K29 ["resolveSegmentationAsync"]
       97 SETTABLEKS                       R17 R19 K30 ["inferUISegmentation"]
       99 RETURN                           R19 1
