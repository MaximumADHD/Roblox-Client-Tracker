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
       28 GETUPVAL                         R1 0
       29 SETTABLEKS                       R1 R0 K11 ["Parent"]
       31 GETUPVAL                         R0 5
       32 GETUPVAL                         R2 6
       33 GETIMPORT                        R3 K15 [Enum.FinishRecordingOperation.Commit]
       35 NAMECALL                         R0 R0 K16 ["FinishRecording"]
       37 CALL                             R0 3 0
       38 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R7 K0 ["ServerStorage"]
        1 NAMECALL                         R5 R3 K1 ["GetService"]
        3 CALL                             R5 2 1
        4 GETUPVAL                         R6 0
        5 MOVE                             R7 R5
        6 CALL                             R6 1 2
        7 JUMPIFNOT                        R7 ; [+2]
        8 CLOSEUPVALS                      R6
        9 RETURN                           R7 1
       10 LOADK                            R10 K2 ["Workspace"]
       11 NAMECALL                         R8 R3 K1 ["GetService"]
       13 CALL                             R8 2 1
       14 GETTABLEKS                       R8 R8 K3 ["CurrentCamera"]
       16 GETTABLEKS                       R9 R0 K4 ["view"]
       18 JUMPIF                           R9 ; [+4]
       19 GETUPVAL                         R9 1
       20 MOVE                             R10 R8
       21 MOVE                             R11 R4
       22 CALL                             R9 2 1
       23 GETTABLEKS                       R10 R9 K5 ["viewportSize"]
       25 GETTABLEKS                       R10 R10 K6 ["X"]
       27 LOADN                            R11 0
       28 JUMPIFLE                         R10 R11 ; [+8]
       30 GETTABLEKS                       R10 R9 K5 ["viewportSize"]
       32 GETTABLEKS                       R10 R10 K7 ["Y"]
       34 LOADN                            R11 0
       35 JUMPIFNOTLE                      R10 R11 ; [+4]
       37 LOADK                            R10 K8 ["The scene viewport is unavailable. Try saving again shortly."]
       38 CLOSEUPVALS                      R6
       39 RETURN                           R10 1
       40 GETUPVAL                         R10 2
       41 GETTABLEKS                       R10 R10 K9 ["capture"]
       43 MOVE                             R11 R0
       44 MOVE                             R12 R1
       45 MOVE                             R13 R2
       46 MOVE                             R14 R3
       47 MOVE                             R15 R9
       48 CALL                             R10 5 1
       49 GETIMPORT                        R11 K12 [Instance.new]
       51 LOADK                            R12 K13 ["Configuration"]
       52 CALL                             R11 1 1
       53 GETUPVAL                         R12 2
       54 GETTABLEKS                       R12 R12 K14 ["write"]
       56 MOVE                             R13 R10
       57 MOVE                             R14 R11
       58 CALL                             R12 2 0
       59 LOADK                            R14 K15 ["kind"]
       60 GETTABLEKS                       R15 R0 K16 ["context"]
       62 GETTABLEKS                       R15 R15 K15 ["kind"]
       64 NAMECALL                         R12 R11 K17 ["SetAttribute"]
       66 CALL                             R12 3 0
       67 LOADNIL                          R12
       68 GETTABLEKS                       R13 R0 K16 ["context"]
       70 GETTABLEKS                       R13 R13 K15 ["kind"]
       72 JUMPIFNOTEQKS                    R13 K18 ["comment"] ; [+14]
       74 GETUPVAL                         R13 3
       75 GETTABLEKS                       R13 R13 K14 ["write"]
       77 GETUPVAL                         R14 3
       78 GETTABLEKS                       R14 R14 K9 ["capture"]
       80 GETTABLEKS                       R15 R0 K16 ["context"]
       82 CALL                             R14 1 1
       83 MOVE                             R15 R11
       84 CALL                             R13 2 0
       85 LOADK                            R12 K19 ["Comment"]
       86 JUMP                             ; [+26]
       87 GETTABLEKS                       R13 R0 K16 ["context"]
       89 GETTABLEKS                       R13 R13 K15 ["kind"]
       91 JUMPIFNOTEQKS                    R13 K20 ["selection"] ; [+14]
       93 GETUPVAL                         R13 4
       94 GETTABLEKS                       R13 R13 K14 ["write"]
       96 GETUPVAL                         R14 4
       97 GETTABLEKS                       R14 R14 K9 ["capture"]
       99 GETTABLEKS                       R15 R0 K16 ["context"]
      101 CALL                             R14 1 1
      102 MOVE                             R15 R11
      103 CALL                             R13 2 0
      104 LOADK                            R12 K21 ["Selection"]
      105 JUMP                             ; [+7]
      106 NAMECALL                         R13 R11 K22 ["Destroy"]
      108 CALL                             R13 1 0
      109 GETIMPORT                        R13 K24 [error]
      111 LOADK                            R14 K25 ["Unsupported annotation kind"]
      112 CALL                             R13 1 0
      113 LOADK                            R13 K26 ["%* - %* - %*"]
      114 MOVE                             R15 R12
      115 GETTABLEKS                       R16 R10 K27 ["userId"]
      117 LOADN                            R19 1
      118 LOADN                            R20 8
      119 FASTCALL3                        STRING_SUB R1 R19 R20
      121 MOVE                             R18 R1
      122 GETIMPORT                        R17 K30 [string.sub]
      124 CALL                             R17 3 1
      125 NAMECALL                         R13 R13 K31 ["format"]
      127 CALL                             R13 4 1
      128 SETTABLEKS                       R13 R11 K32 ["Name"]
      130 LOADK                            R15 K33 ["ChangeHistoryService"]
      131 NAMECALL                         R13 R3 K1 ["GetService"]
      133 CALL                             R13 2 1
      134 LOADK                            R16 K34 ["SaveAnnotation"]
      135 LOADK                            R17 K35 ["Save Annotation"]
      136 NAMECALL                         R14 R13 K36 ["TryBeginRecording"]
      138 CALL                             R14 3 1
      139 JUMPIF                           R14 ; [+6]
      140 NAMECALL                         R15 R11 K22 ["Destroy"]
      142 CALL                             R15 1 0
      143 LOADK                            R15 K37 ["Another Studio operation is in progress. Try saving again."]
      144 CLOSEUPVALS                      R6
      145 RETURN                           R15 1
      146 LOADNIL                          R15
      147 NEWCLOSURE                       R17 P0
      148 CAPTURE                          REF R6
      149 CAPTURE                          REF R15
      150 CAPTURE                          UPVAL U5
      151 CAPTURE                          VAL R5
      152 CAPTURE                          VAL R11
      153 CAPTURE                          VAL R13
      154 CAPTURE                          VAL R14
      155 FASTPCALL                        pcall 1 ; [+2]
      156 GETIMPORT                        R16 K39 [pcall]
      158 CALL                             R16 1 2
      159 JUMPIF                           R16 ; [+28]
      160 NAMECALL                         R18 R11 K22 ["Destroy"]
      162 CALL                             R18 1 0
      163 JUMPIFNOT                        R15 ; [+3]
      164 NAMECALL                         R18 R15 K22 ["Destroy"]
      166 CALL                             R18 1 0
      167 MOVE                             R20 R14
      168 GETIMPORT                        R21 K43 [Enum.FinishRecordingOperation.Cancel]
      170 NAMECALL                         R18 R13 K44 ["FinishRecording"]
      172 CALL                             R18 3 0
      173 GETIMPORT                        R18 K46 [warn]
      175 LOADK                            R19 K47 ["Could not save the annotation: %*"]
      176 FASTCALL1                        TOSTRING R17 ; [+3]
      177 MOVE                             R22 R17
      178 GETIMPORT                        R21 K49 [tostring]
      180 CALL                             R21 1 1
      181 NAMECALL                         R19 R19 K31 ["format"]
      183 CALL                             R19 2 1
      184 CALL                             R18 1 0
      185 LOADK                            R18 K50 ["Could not save the annotation. Try again."]
      186 CLOSEUPVALS                      R6
      187 RETURN                           R18 1
      188 LOADNIL                          R18
      189 CLOSEUPVALS                      R6
      190 RETURN                           R18 1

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
       27 GETTABLEKS                       R4 R0 K10 ["Tools"]
       29 GETTABLEKS                       R4 R4 K11 ["Comment"]
       31 GETTABLEKS                       R4 R4 K7 ["Persistence"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K10 ["Tools"]
       38 GETTABLEKS                       R5 R5 K12 ["Selection"]
       40 GETTABLEKS                       R5 R5 K7 ["Persistence"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K13 ["Notes"]
       47 GETTABLEKS                       R6 R6 K14 ["Types"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K15 ["Viewport"]
       54 GETTABLEKS                       R7 R7 K16 ["captureView"]
       56 CALL                             R6 1 1
       57 DUPCLOSURE                       R7 K17 [PROTO_0]
       58 CAPTURE                          VAL R1
       59 DUPCLOSURE                       R8 K18 [PROTO_2]
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R6
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R1
       66 DUPTABLE                         R9 K20 [{"save"}]
       67 SETTABLEKS                       R8 R9 K19 ["save"]
       69 RETURN                           R9 1
