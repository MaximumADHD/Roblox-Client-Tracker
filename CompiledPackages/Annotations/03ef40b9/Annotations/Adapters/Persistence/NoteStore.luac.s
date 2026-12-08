PROTO_0:
        0 LOADNIL                          R1
        1 NAMECALL                         R2 R0 K0 ["GetChildren"]
        3 CALL                             R2 1 3
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K1 ["Name"]
        7 JUMPIFNOTEQKS                    R7 K2 ["RBX_ANNOTATIONS"] ; [+29]
        9 LOADK                            R9 K3 ["Folder"]
       10 NAMECALL                         R7 R6 K4 ["IsA"]
       12 CALL                             R7 2 1
       13 JUMPIFNOT                        R7 ; [+15]
       14 LOADK                            R9 K5 ["owner"]
       15 NAMECALL                         R7 R6 K6 ["GetAttribute"]
       17 CALL                             R7 2 1
       18 JUMPIFNOTEQKS                    R7 K7 ["AnnotationsEditor"] ; [+10]
       20 LOADK                            R9 K8 ["schemaVersion"]
       21 NAMECALL                         R7 R6 K6 ["GetAttribute"]
       23 CALL                             R7 2 1
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K9 ["SCHEMA_VERSION"]
       27 JUMPIFEQ                         R7 R8 ; [+4]
       29 LOADNIL                          R7
       30 LOADK                            R8 K10 ["RBX_ANNOTATIONS is already used by another system. Rename it and try again."]
       31 RETURN                           R7 2
       32 JUMPIFNOT                        R1 ; [+3]
       33 LOADNIL                          R7
       34 LOADK                            R8 K11 ["Multiple annotation folders exist. Keep one RBX_ANNOTATIONS folder and try again."]
       35 RETURN                           R7 2
       36 MOVE                             R1 R6
       37 FORGLOOP                         R2 2 ; [-33]
       39 MOVE                             R2 R1
       40 LOADNIL                          R3
       41 RETURN                           R2 2

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R2
        3 RETURN                           R2 1
        4 NAMECALL                         R2 R0 K0 ["GetChildren"]
        6 CALL                             R2 1 3
        7 FORGPREP                         R2
        8 LOADK                            R9 K1 ["id"]
        9 NAMECALL                         R7 R6 K2 ["GetAttribute"]
       11 CALL                             R7 2 1
       12 JUMPIFNOTEQ                      R7 R1 ; [+2]
       14 RETURN                           R6 1
       15 FORGLOOP                         R2 2 ; [-8]
       17 LOADNIL                          R2
       18 RETURN                           R2 1

PROTO_2:
        0 LOADK                            R8 K0 ["Workspace"]
        1 NAMECALL                         R6 R3 K1 ["GetService"]
        3 CALL                             R6 2 1
        4 GETTABLEKS                       R6 R6 K2 ["CurrentCamera"]
        6 GETTABLEKS                       R7 R0 K3 ["view"]
        8 JUMPIF                           R7 ; [+4]
        9 GETUPVAL                         R7 0
       10 MOVE                             R8 R6
       11 MOVE                             R9 R5
       12 CALL                             R7 2 1
       13 GETTABLEKS                       R8 R7 K4 ["viewportSize"]
       15 GETTABLEKS                       R8 R8 K5 ["X"]
       17 LOADN                            R9 0
       18 JUMPIFLE                         R8 R9 ; [+8]
       20 GETTABLEKS                       R8 R7 K4 ["viewportSize"]
       22 GETTABLEKS                       R8 R8 K6 ["Y"]
       24 LOADN                            R9 0
       25 JUMPIFNOTLE                      R8 R9 ; [+4]
       27 LOADNIL                          R8
       28 LOADK                            R9 K7 ["The scene viewport is unavailable. Try saving again shortly."]
       29 RETURN                           R8 2
       30 GETUPVAL                         R8 1
       31 GETTABLEKS                       R8 R8 K8 ["capture"]
       33 MOVE                             R9 R0
       34 MOVE                             R10 R1
       35 MOVE                             R11 R2
       36 MOVE                             R12 R3
       37 MOVE                             R13 R4
       38 MOVE                             R14 R7
       39 CALL                             R8 6 1
       40 GETTABLEKS                       R9 R0 K9 ["context"]
       42 GETTABLEKS                       R10 R9 K10 ["kind"]
       44 JUMPIFNOTEQKS                    R10 K11 ["comment"] ; [+13]
       46 DUPTABLE                         R10 K13 [{["kind"] = "comment", ["metadata"], ["context"]}]
       47 SETTABLEKS                       R8 R10 K12 ["metadata"]
       49 GETUPVAL                         R11 2
       50 GETTABLEKS                       R11 R11 K8 ["capture"]
       52 MOVE                             R12 R9
       53 CALL                             R11 1 1
       54 SETTABLEKS                       R11 R10 K9 ["context"]
       56 LOADNIL                          R11
       57 RETURN                           R10 2
       58 GETTABLEKS                       R10 R9 K10 ["kind"]
       60 JUMPIFNOTEQKS                    R10 K14 ["selection"] ; [+13]
       62 DUPTABLE                         R10 K15 [{["kind"] = "selection", ["metadata"], ["context"]}]
       63 SETTABLEKS                       R8 R10 K12 ["metadata"]
       65 GETUPVAL                         R11 3
       66 GETTABLEKS                       R11 R11 K8 ["capture"]
       68 MOVE                             R12 R9
       69 CALL                             R11 1 1
       70 SETTABLEKS                       R11 R10 K9 ["context"]
       72 LOADNIL                          R11
       73 RETURN                           R10 2
       74 GETTABLEKS                       R10 R9 K10 ["kind"]
       76 JUMPIFNOTEQKS                    R10 K16 ["pen"] ; [+13]
       78 DUPTABLE                         R10 K17 [{["kind"] = "pen", ["metadata"], ["context"]}]
       79 SETTABLEKS                       R8 R10 K12 ["metadata"]
       81 GETUPVAL                         R11 4
       82 GETTABLEKS                       R11 R11 K8 ["capture"]
       84 MOVE                             R12 R9
       85 CALL                             R11 1 1
       86 SETTABLEKS                       R11 R10 K9 ["context"]
       88 LOADNIL                          R11
       89 RETURN                           R10 2
       90 GETIMPORT                        R10 K19 [error]
       92 LOADK                            R11 K20 ["Unsupported annotation kind"]
       93 CALL                             R10 1 0
       94 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+25]
        2 GETIMPORT                        R0 K2 [Instance.new]
        4 LOADK                            R1 K3 ["Folder"]
        5 CALL                             R0 1 1
        6 SETUPVAL                         R0 1
        7 GETUPVAL                         R0 1
        8 LOADK                            R1 K4 ["RBX_ANNOTATIONS"]
        9 SETTABLEKS                       R1 R0 K5 ["Name"]
       11 LOADK                            R3 K6 ["owner"]
       12 LOADK                            R4 K7 ["AnnotationsEditor"]
       13 NAMECALL                         R1 R0 K8 ["SetAttribute"]
       15 CALL                             R1 3 0
       16 LOADK                            R3 K9 ["schemaVersion"]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K10 ["SCHEMA_VERSION"]
       20 NAMECALL                         R1 R0 K8 ["SetAttribute"]
       22 CALL                             R1 3 0
       23 GETUPVAL                         R1 3
       24 SETTABLEKS                       R1 R0 K11 ["Parent"]
       26 SETUPVAL                         R0 0
       27 GETUPVAL                         R0 4
       28 JUMPIFNOT                        R0 ; [+4]
       29 GETUPVAL                         R0 4
       30 LOADNIL                          R1
       31 SETTABLEKS                       R1 R0 K11 ["Parent"]
       33 GETUPVAL                         R0 5
       34 GETUPVAL                         R1 0
       35 SETTABLEKS                       R1 R0 K11 ["Parent"]
       37 GETUPVAL                         R0 6
       38 GETUPVAL                         R2 7
       39 GETIMPORT                        R3 K15 [Enum.FinishRecordingOperation.Commit]
       41 NAMECALL                         R0 R0 K16 ["FinishRecording"]
       43 CALL                             R0 3 0
       44 RETURN                           R0 0

PROTO_4:
        0 LOADK                            R4 K0 ["ServerStorage"]
        1 NAMECALL                         R2 R1 K1 ["GetService"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 MOVE                             R4 R2
        6 CALL                             R3 1 2
        7 JUMPIFNOT                        R4 ; [+2]
        8 CLOSEUPVALS                      R3
        9 RETURN                           R4 1
       10 GETTABLEKS                       R5 R0 K2 ["metadata"]
       12 GETUPVAL                         R6 1
       13 MOVE                             R7 R3
       14 GETTABLEKS                       R8 R5 K3 ["id"]
       16 CALL                             R6 2 1
       17 GETIMPORT                        R7 K6 [Instance.new]
       19 LOADK                            R8 K7 ["Configuration"]
       20 CALL                             R7 1 1
       21 GETUPVAL                         R8 2
       22 GETTABLEKS                       R8 R8 K8 ["write"]
       24 MOVE                             R9 R5
       25 MOVE                             R10 R7
       26 CALL                             R8 2 0
       27 LOADK                            R10 K9 ["kind"]
       28 GETTABLEKS                       R11 R0 K9 ["kind"]
       30 NAMECALL                         R8 R7 K10 ["SetAttribute"]
       32 CALL                             R8 3 0
       33 LOADNIL                          R8
       34 GETTABLEKS                       R9 R0 K9 ["kind"]
       36 JUMPIFNOTEQKS                    R9 K11 ["comment"] ; [+10]
       38 GETUPVAL                         R9 3
       39 GETTABLEKS                       R9 R9 K8 ["write"]
       41 GETTABLEKS                       R10 R0 K12 ["context"]
       43 MOVE                             R11 R7
       44 CALL                             R9 2 0
       45 LOADK                            R8 K13 ["Comment"]
       46 JUMP                             ; [+33]
       47 GETTABLEKS                       R9 R0 K9 ["kind"]
       49 JUMPIFNOTEQKS                    R9 K14 ["selection"] ; [+10]
       51 GETUPVAL                         R9 4
       52 GETTABLEKS                       R9 R9 K8 ["write"]
       54 GETTABLEKS                       R10 R0 K12 ["context"]
       56 MOVE                             R11 R7
       57 CALL                             R9 2 0
       58 LOADK                            R8 K15 ["Selection"]
       59 JUMP                             ; [+20]
       60 GETTABLEKS                       R9 R0 K9 ["kind"]
       62 JUMPIFNOTEQKS                    R9 K16 ["pen"] ; [+10]
       64 GETUPVAL                         R9 5
       65 GETTABLEKS                       R9 R9 K8 ["write"]
       67 GETTABLEKS                       R10 R0 K12 ["context"]
       69 MOVE                             R11 R7
       70 CALL                             R9 2 0
       71 LOADK                            R8 K17 ["Drawing"]
       72 JUMP                             ; [+7]
       73 NAMECALL                         R9 R7 K18 ["Destroy"]
       75 CALL                             R9 1 0
       76 GETIMPORT                        R9 K20 [error]
       78 LOADK                            R10 K21 ["Unsupported annotation kind"]
       79 CALL                             R9 1 0
       80 LOADK                            R9 K22 ["%* - %* - %*"]
       81 MOVE                             R11 R8
       82 GETTABLEKS                       R12 R5 K23 ["userId"]
       84 GETTABLEKS                       R14 R5 K3 ["id"]
       86 LOADN                            R15 1
       87 LOADN                            R16 8
       88 FASTCALL                         STRING_SUB ; [+2]
       89 GETIMPORT                        R13 K26 [string.sub]
       91 CALL                             R13 3 1
       92 NAMECALL                         R9 R9 K27 ["format"]
       94 CALL                             R9 4 1
       95 SETTABLEKS                       R9 R7 K28 ["Name"]
       97 LOADK                            R11 K29 ["ChangeHistoryService"]
       98 NAMECALL                         R9 R1 K1 ["GetService"]
      100 CALL                             R9 2 1
      101 LOADK                            R12 K30 ["SaveAnnotation"]
      102 LOADK                            R13 K31 ["Save Annotation"]
      103 NAMECALL                         R10 R9 K32 ["TryBeginRecording"]
      105 CALL                             R10 3 1
      106 JUMPIF                           R10 ; [+6]
      107 NAMECALL                         R11 R7 K18 ["Destroy"]
      109 CALL                             R11 1 0
      110 LOADK                            R11 K33 ["Another Studio operation is in progress. Try saving again."]
      111 CLOSEUPVALS                      R3
      112 RETURN                           R11 1
      113 LOADNIL                          R11
      114 NEWCLOSURE                       R13 P0
      115 CAPTURE                          REF R3
      116 CAPTURE                          REF R11
      117 CAPTURE                          UPVAL U6
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R6
      120 CAPTURE                          VAL R7
      121 CAPTURE                          VAL R9
      122 CAPTURE                          VAL R10
      123 FASTPCALL                        pcall 1 ; [+2]
      124 GETIMPORT                        R12 K35 [pcall]
      126 CALL                             R12 1 2
      127 JUMPIF                           R12 ; [+31]
      128 JUMPIFNOT                        R6 ; [+2]
      129 SETTABLEKS                       R3 R6 K36 ["Parent"]
      131 NAMECALL                         R14 R7 K18 ["Destroy"]
      133 CALL                             R14 1 0
      134 JUMPIFNOT                        R11 ; [+3]
      135 NAMECALL                         R14 R11 K18 ["Destroy"]
      137 CALL                             R14 1 0
      138 MOVE                             R16 R10
      139 GETIMPORT                        R17 K40 [Enum.FinishRecordingOperation.Cancel]
      141 NAMECALL                         R14 R9 K41 ["FinishRecording"]
      143 CALL                             R14 3 0
      144 GETIMPORT                        R14 K43 [warn]
      146 LOADK                            R15 K44 ["Could not save the annotation: %*"]
      147 FASTCALL1                        TOSTRING R13 ; [+3]
      148 MOVE                             R18 R13
      149 GETIMPORT                        R17 K46 [tostring]
      151 CALL                             R17 1 1
      152 NAMECALL                         R15 R15 K27 ["format"]
      154 CALL                             R15 2 1
      155 CALL                             R14 1 0
      156 LOADK                            R14 K47 ["Could not save the annotation. Try again."]
      157 CLOSEUPVALS                      R3
      158 RETURN                           R14 1
      159 LOADNIL                          R14
      160 CLOSEUPVALS                      R3
      161 RETURN                           R14 1

PROTO_5:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 MOVE                             R7 R1
        3 MOVE                             R8 R2
        4 MOVE                             R9 R3
        5 LOADK                            R10 K0 ["edit"]
        6 MOVE                             R11 R4
        7 CALL                             R5 6 2
        8 JUMPIFNOTEQKNIL                  R5 ; [+2]
       10 RETURN                           R6 1
       11 GETUPVAL                         R7 1
       12 MOVE                             R8 R5
       13 MOVE                             R9 R3
       14 CALL                             R7 2 1
       15 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Adapters"]
       11 GETTABLEKS                       R2 R2 K7 ["Persistence"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Adapters"]
       20 GETTABLEKS                       R3 R3 K7 ["Persistence"]
       22 GETTABLEKS                       R3 R3 K9 ["CommonMetadata"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Adapters"]
       29 GETTABLEKS                       R4 R4 K7 ["Persistence"]
       31 GETTABLEKS                       R4 R4 K10 ["CommonTypes"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Tools"]
       38 GETTABLEKS                       R5 R5 K12 ["Comment"]
       40 GETTABLEKS                       R5 R5 K7 ["Persistence"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K11 ["Tools"]
       47 GETTABLEKS                       R6 R6 K13 ["Selection"]
       49 GETTABLEKS                       R6 R6 K7 ["Persistence"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K11 ["Tools"]
       56 GETTABLEKS                       R7 R7 K14 ["Draw"]
       58 GETTABLEKS                       R7 R7 K7 ["Persistence"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K15 ["Notes"]
       65 GETTABLEKS                       R8 R8 K16 ["Types"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K6 ["Adapters"]
       72 GETTABLEKS                       R9 R9 K7 ["Persistence"]
       74 GETTABLEKS                       R9 R9 K16 ["Types"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K17 ["Viewport"]
       81 GETTABLEKS                       R10 R10 K18 ["captureView"]
       83 CALL                             R9 1 1
       84 DUPCLOSURE                       R10 K19 [PROTO_0]
       85 CAPTURE                          VAL R1
       86 DUPCLOSURE                       R11 K20 [PROTO_1]
       87 DUPCLOSURE                       R12 K21 [PROTO_2]
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R2
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R6
       93 DUPCLOSURE                       R13 K22 [PROTO_4]
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R1
      101 DUPCLOSURE                       R14 K23 [PROTO_5]
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R13
      104 DUPTABLE                         R15 K27 [{"capture", "write", "save"}]
      105 SETTABLEKS                       R12 R15 K24 ["capture"]
      107 SETTABLEKS                       R13 R15 K25 ["write"]
      109 SETTABLEKS                       R14 R15 K26 ["save"]
      111 RETURN                           R15 1
