PROTO_0:
        0 JUMPIFNOT                        R2 ; [+3]
        1 GETTABLEKS                       R3 R2 K0 ["anchor"]
        3 JUMPIF                           R3 ; [+1]
        4 LOADNIL                          R3
        5 GETTABLEKS                       R4 R0 K1 ["Parent"]
        7 LOADNIL                          R5
        8 SETTABLEKS                       R5 R1 K1 ["Parent"]
       10 NAMECALL                         R7 R0 K2 ["GetScale"]
       12 CALL                             R7 1 -1
       13 NAMECALL                         R5 R1 K3 ["ScaleTo"]
       15 CALL                             R5 -1 0
       16 JUMPIFEQKNIL                     R3 ; [+63]
       18 LOADK                            R7 K4 ["MeshPart"]
       19 NAMECALL                         R5 R3 K5 ["IsA"]
       21 CALL                             R5 2 1
       22 JUMPIF                           R5 ; [+8]
       23 LOADNIL                          R5
       24 LOADK                            R6 K6 ["Relative target instance must be a MeshPart, got %*"]
       25 GETTABLEKS                       R8 R3 K7 ["ClassName"]
       27 NAMECALL                         R6 R6 K8 ["format"]
       29 CALL                             R6 2 1
       30 RETURN                           R5 2
       31 GETUPVAL                         R5 0
       32 GETTABLEKS                       R5 R5 K9 ["findMatching"]
       34 MOVE                             R6 R0
       35 MOVE                             R7 R3
       36 MOVE                             R8 R1
       37 CALL                             R5 3 1
       38 JUMPIFNOTEQKNIL                  R5 ; [+9]
       40 LOADNIL                          R6
       41 LOADK                            R7 K10 ["No match for relative target instance %* found in incoming tree"]
       42 GETTABLEKS                       R9 R3 K11 ["Name"]
       44 NAMECALL                         R7 R7 K8 ["format"]
       46 CALL                             R7 2 1
       47 RETURN                           R6 2
       48 LOADK                            R8 K4 ["MeshPart"]
       49 NAMECALL                         R6 R5 K5 ["IsA"]
       51 CALL                             R6 2 1
       52 JUMPIF                           R6 ; [+8]
       53 LOADNIL                          R6
       54 LOADK                            R7 K12 ["relative Target instance must be a MeshPart, matching instance in incoming tree has class: %*"]
       55 GETTABLEKS                       R9 R5 K7 ["ClassName"]
       57 NAMECALL                         R7 R7 K8 ["format"]
       59 CALL                             R7 2 1
       60 RETURN                           R6 2
       61 NAMECALL                         R7 R3 K13 ["GetPivot"]
       63 CALL                             R7 1 1
       64 NAMECALL                         R8 R5 K13 ["GetPivot"]
       66 CALL                             R8 1 1
       67 NAMECALL                         R8 R8 K14 ["Inverse"]
       69 CALL                             R8 1 1
       70 MUL                              R6 R7 R8
       71 NAMECALL                         R8 R1 K13 ["GetPivot"]
       73 CALL                             R8 1 1
       74 MUL                              R7 R8 R6
       75 MOVE                             R10 R7
       76 NAMECALL                         R8 R1 K15 ["PivotTo"]
       78 CALL                             R8 2 0
       79 JUMP                             ; [+6]
       80 NAMECALL                         R7 R0 K13 ["GetPivot"]
       82 CALL                             R7 1 -1
       83 NAMECALL                         R5 R1 K15 ["PivotTo"]
       85 CALL                             R5 -1 0
       86 GETUPVAL                         R5 0
       87 GETTABLEKS                       R5 R5 K16 ["applyTree"]
       89 MOVE                             R6 R0
       90 MOVE                             R7 R1
       91 CALL                             R5 2 2
       92 JUMPIFEQKNIL                     R6 ; [+4]
       94 LOADNIL                          R7
       95 MOVE                             R8 R6
       96 RETURN                           R7 2
       97 FASTCALL1                        ASSERT R5 ; [+3]
       98 MOVE                             R8 R5
       99 GETIMPORT                        R7 K18 [assert]
      101 CALL                             R7 1 0
      102 GETTABLEKS                       R7 R1 K19 ["WorldPivot"]
      104 SETTABLEKS                       R7 R5 K19 ["WorldPivot"]
      106 LOADNIL                          R7
      107 SETTABLEKS                       R7 R1 K1 ["Parent"]
      109 SETTABLEKS                       R4 R5 K1 ["Parent"]
      111 MOVE                             R7 R5
      112 LOADNIL                          R8
      113 RETURN                           R7 2

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MULK                             R2 R3 K0 [0.6]
        3 ADD                              R0 R1 R2
        4 GETUPVAL                         R1 2
        5 GETTABLEKS                       R1 R1 K1 ["progress"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 0
        3 MULK                             R3 R4 K0 [0.6]
        4 ADD                              R1 R2 R3
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K1 ["progress"]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["success"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_4:
        0 LOADN                            R1 1
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R4 0
        4 MULK                             R3 R4 K0 [0.6]
        5 ADD                              R1 R2 R3
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["progress"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 GETTABLEKS                       R1 R0 K2 ["Succeeded"]
       13 JUMPIF                           R1 ; [+26]
       14 NEWTABLE                         R1 0 0
       16 GETTABLEKS                       R2 R0 K3 ["ErrorMessages"]
       18 LOADNIL                          R3
       19 LOADNIL                          R4
       20 FORGPREP                         R2
       21 DUPTABLE                         R9 K6 [{"label", "mesage"}]
       22 SETTABLEKS                       R5 R9 K4 ["label"]
       24 SETTABLEKS                       R6 R9 K5 ["mesage"]
       26 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       28 MOVE                             R8 R1
       29 GETIMPORT                        R7 K9 [table.insert]
       31 CALL                             R7 2 0
       32 FORGLOOP                         R2 2 ; [-12]
       34 GETUPVAL                         R2 2
       35 GETTABLEKS                       R2 R2 K10 ["error"]
       37 MOVE                             R3 R1
       38 CALL                             R2 1 0
       39 RETURN                           R0 0
       40 GETTABLEKS                       R1 R0 K11 ["Instance"]
       42 JUMPIF                           R1 ; [+6]
       43 GETUPVAL                         R2 2
       44 GETTABLEKS                       R2 R2 K10 ["error"]
       46 LOADK                            R3 K12 ["No instance returned from upload"]
       47 CALL                             R2 1 0
       48 RETURN                           R0 0
       49 GETUPVAL                         R2 3
       50 CALL                             R2 0 1
       51 JUMPIFNOT                        R2 ; [+21]
       52 GETIMPORT                        R2 K14 [script]
       54 LOADK                            R4 K15 ["Plugin"]
       55 NAMECALL                         R2 R2 K16 ["FindFirstAncestorWhichIsA"]
       57 CALL                             R2 2 1
       58 GETUPVAL                         R3 4
       59 GETTABLEKS                       R3 R3 K17 ["Utils"]
       61 GETTABLEKS                       R3 R3 K18 ["publishUploadResultsForInsert"]
       63 MOVE                             R4 R2
       64 MOVE                             R5 R0
       65 CALL                             R3 2 1
       66 JUMPIF                           R3 ; [+6]
       67 GETUPVAL                         R4 2
       68 GETTABLEKS                       R4 R4 K10 ["error"]
       70 LOADK                            R5 K19 ["Some assets could not be published or shared with the experience"]
       71 CALL                             R4 1 0
       72 RETURN                           R0 0
       73 GETUPVAL                         R2 5
       74 LOADK                            R4 K20 ["Reimport apply instance"]
       75 NAMECALL                         R2 R2 K21 ["TryBeginRecording"]
       77 CALL                             R2 2 1
       78 DUPTABLE                         R3 K23 [{"anchor"}]
       79 GETUPVAL                         R4 6
       80 GETTABLEKS                       R4 R4 K22 ["anchor"]
       82 SETTABLEKS                       R4 R3 K22 ["anchor"]
       84 GETUPVAL                         R4 7
       85 GETTABLEKS                       R4 R4 K24 ["doReimportApply"]
       87 GETUPVAL                         R5 8
       88 MOVE                             R6 R1
       89 MOVE                             R7 R3
       90 CALL                             R4 3 2
       91 JUMPIFNOT                        R5 ; [+6]
       92 GETUPVAL                         R6 2
       93 GETTABLEKS                       R6 R6 K10 ["error"]
       95 MOVE                             R7 R5
       96 CALL                             R6 1 0
       97 RETURN                           R0 0
       98 FASTCALL1                        ASSERT R4 ; [+3]
       99 MOVE                             R7 R4
      100 GETIMPORT                        R6 K26 [assert]
      102 CALL                             R6 1 0
      103 GETUPVAL                         R6 1
      104 ADDK                             R6 R6 K27 [0.2]
      105 SETUPVAL                         R6 1
      106 GETUPVAL                         R7 1
      107 GETUPVAL                         R9 0
      108 MULK                             R8 R9 K0 [0.6]
      109 ADD                              R6 R7 R8
      110 GETUPVAL                         R7 2
      111 GETTABLEKS                       R7 R7 K1 ["progress"]
      113 MOVE                             R8 R6
      114 CALL                             R7 1 0
      115 GETUPVAL                         R6 9
      116 JUMPIFNOTEQKNIL                  R6 ; [+7]
      118 GETUPVAL                         R6 10
      119 GETTABLEKS                       R6 R6 K28 ["newConfig"]
      121 GETUPVAL                         R7 11
      122 CALL                             R6 1 1
      123 SETUPVAL                         R6 9
      124 GETUPVAL                         R8 10
      125 GETTABLEKS                       R8 R8 K29 ["ATTRIBUTE_KEY"]
      127 GETUPVAL                         R9 9
      128 NAMECALL                         R6 R4 K30 ["SetAttribute"]
      130 CALL                             R6 3 0
      131 JUMPIFNOT                        R2 ; [+7]
      132 GETUPVAL                         R6 5
      133 MOVE                             R8 R2
      134 GETIMPORT                        R9 K34 [Enum.FinishRecordingOperation.Commit]
      136 NAMECALL                         R6 R6 K35 ["FinishRecording"]
      138 CALL                             R6 3 0
      139 GETIMPORT                        R6 K38 [task.delay]
      141 LOADK                            R7 K39 [0.3]
      142 NEWCLOSURE                       R8 P0
      143 CAPTURE                          UPVAL U2
      144 CALL                             R6 2 0
      145 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+6]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+4]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["release"]
        8 CALL                             R1 0 0
        9 GETUPVAL                         R1 2
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOT                        R2 ; [+2]
        1 MOVE                             R3 R2
        2 JUMP                             ; [+2]
        3 NEWTABLE                         R3 0 0
        5 LOADN                            R4 0
        6 LOADN                            R5 0
        7 NEWCLOSURE                       R6 P0
        8 CAPTURE                          REF R4
        9 CAPTURE                          REF R5
       10 CAPTURE                          VAL R1
       11 LOADK                            R9 K0 ["Model"]
       12 NAMECALL                         R7 R0 K1 ["IsA"]
       14 CALL                             R7 2 1
       15 JUMPIF                           R7 ; [+6]
       16 GETTABLEKS                       R7 R1 K2 ["error"]
       18 LOADK                            R8 K3 ["ReimportModel can only be called on Models"]
       19 CALL                             R7 1 0
       20 CLOSEUPVALS                      R4
       21 RETURN                           R0 0
       22 LOADNIL                          R7
       23 LOADNIL                          R8
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K4 ["getConfigFromInstance"]
       27 MOVE                             R10 R0
       28 CALL                             R9 1 2
       29 MOVE                             R7 R9
       30 MOVE                             R8 R10
       31 JUMPIFNOT                        R8 ; [+8]
       32 GETTABLEKS                       R9 R8 K5 ["filepath"]
       34 JUMPIFEQKNIL                     R9 ; [+5]
       36 GETTABLEKS                       R9 R8 K5 ["filepath"]
       38 JUMPIFNOTEQKS                    R9 K6 [""] ; [+7]
       40 GETTABLEKS                       R9 R1 K2 ["error"]
       42 LOADK                            R10 K7 ["No reimport config found for selection"]
       43 CALL                             R9 1 0
       44 CLOSEUPVALS                      R4
       45 RETURN                           R0 0
       46 MULK                             R10 R5 K8 [0.6]
       47 ADD                              R9 R4 R10
       48 GETTABLEKS                       R10 R1 K9 ["progress"]
       50 MOVE                             R11 R9
       51 CALL                             R10 1 0
       52 GETUPVAL                         R9 1
       53 GETTABLEKS                       R11 R8 K5 ["filepath"]
       55 NAMECALL                         R9 R9 K10 ["StartSessionWithPathAsync"]
       57 CALL                             R9 2 1
       58 JUMPIF                           R9 ; [+6]
       59 GETTABLEKS                       R10 R1 K2 ["error"]
       61 LOADK                            R11 K11 ["Failed to start import session"]
       62 CALL                             R10 1 0
       63 CLOSEUPVALS                      R4
       64 RETURN                           R0 0
       65 LOADK                            R10 K12 ["Reimport"]
       66 SETTABLEKS                       R10 R9 K13 ["UploadSource"]
       68 NAMECALL                         R10 R9 K14 ["GetImportTree"]
       70 CALL                             R10 1 1
       71 JUMPIFNOTEQKNIL                  R10 ; [+7]
       73 GETTABLEKS                       R10 R1 K2 ["error"]
       75 LOADK                            R11 K15 ["Import tree is nil"]
       76 CALL                             R10 1 0
       77 CLOSEUPVALS                      R4
       78 RETURN                           R0 0
       79 ADDK                             R4 R4 K16 [0.1]
       80 MULK                             R11 R5 K8 [0.6]
       81 ADD                              R10 R4 R11
       82 GETTABLEKS                       R11 R1 K9 ["progress"]
       84 MOVE                             R12 R10
       85 CALL                             R11 1 0
       86 GETTABLEKS                       R10 R9 K17 ["UploadProgress"]
       88 NEWCLOSURE                       R12 P1
       89 CAPTURE                          REF R5
       90 CAPTURE                          REF R4
       91 CAPTURE                          VAL R1
       92 NAMECALL                         R10 R10 K18 ["Connect"]
       94 CALL                             R10 2 0
       95 NEWCLOSURE                       R10 P2
       96 CAPTURE                          REF R5
       97 CAPTURE                          REF R4
       98 CAPTURE                          VAL R1
       99 CAPTURE                          UPVAL U2
      100 CAPTURE                          UPVAL U3
      101 CAPTURE                          UPVAL U4
      102 CAPTURE                          VAL R3
      103 CAPTURE                          UPVAL U5
      104 CAPTURE                          VAL R0
      105 CAPTURE                          REF R7
      106 CAPTURE                          UPVAL U0
      107 CAPTURE                          REF R8
      108 LOADNIL                          R11
      109 GETTABLEKS                       R12 R9 K19 ["UploadComplete"]
      111 NEWCLOSURE                       R14 P3
      112 CAPTURE                          UPVAL U6
      113 CAPTURE                          REF R11
      114 CAPTURE                          VAL R10
      115 NAMECALL                         R12 R12 K18 ["Connect"]
      117 CALL                             R12 2 0
      118 NAMECALL                         R12 R9 K14 ["GetImportTree"]
      120 CALL                             R12 1 1
      121 LOADB                            R13 0
      122 SETTABLEKS                       R13 R12 K20 ["AddModelToInventory"]
      124 GETTABLEKS                       R13 R8 K21 ["creatorId"]
      126 JUMPIFEQKNIL                     R13 ; [+5]
      128 GETTABLEKS                       R13 R8 K21 ["creatorId"]
      130 SETTABLEKS                       R13 R12 K22 ["PreferredUploadId"]
      132 GETTABLEKS                       R13 R8 K23 ["preset"]
      134 JUMPIFEQKNIL                     R13 ; [+11]
      136 GETUPVAL                         R13 1
      137 GETTABLEKS                       R15 R8 K23 ["preset"]
      139 NAMECALL                         R13 R13 K24 ["GetPreset"]
      141 CALL                             R13 2 1
      142 MOVE                             R16 R13
      143 NAMECALL                         R14 R9 K25 ["ApplyPreset"]
      145 CALL                             R14 2 0
      146 GETTABLEKS                       R13 R12 K26 ["MergeMeshes"]
      148 JUMPIFNOT                        R13 ; [+6]
      149 GETTABLEKS                       R13 R1 K2 ["error"]
      151 LOADK                            R14 K27 ["Reimport does not support merged meshes. Please select a different import preset."]
      152 CALL                             R13 1 0
      153 CLOSEUPVALS                      R4
      154 RETURN                           R0 0
      155 GETUPVAL                         R13 7
      156 CALL                             R13 0 1
      157 JUMPIFNOT                        R13 ; [+13]
      158 GETUPVAL                         R13 8
      159 MOVE                             R14 R9
      160 MOVE                             R15 R0
      161 GETTABLEKS                       R16 R8 K21 ["creatorId"]
      163 CALL                             R13 3 2
      164 JUMPIF                           R13 ; [+6]
      165 GETTABLEKS                       R15 R1 K2 ["error"]
      167 MOVE                             R16 R14
      168 CALL                             R15 1 0
      169 CLOSEUPVALS                      R4
      170 RETURN                           R0 0
      171 GETUPVAL                         R13 6
      172 CALL                             R13 0 1
      173 JUMPIFNOT                        R13 ; [+9]
      174 GETUPVAL                         R13 9
      175 GETTABLEKS                       R13 R13 K28 ["acquireLock"]
      177 GETTABLEKS                       R14 R8 K5 ["filepath"]
      179 GETTABLEKS                       R15 R8 K21 ["creatorId"]
      181 CALL                             R13 2 1
      182 MOVE                             R11 R13
      183 NAMECALL                         R13 R9 K29 ["Upload"]
      185 CALL                             R13 1 0
      186 ADDK                             R4 R4 K16 [0.1]
      187 MULK                             R14 R5 K8 [0.6]
      188 ADD                              R13 R4 R14
      189 GETTABLEKS                       R14 R1 K9 ["progress"]
      191 MOVE                             R15 R13
      192 CALL                             R14 1 0
      193 CLOSEUPVALS                      R4
      194 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ReimportPlugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Lib"]
       11 GETTABLEKS                       R2 R2 K7 ["External"]
       13 GETTABLEKS                       R2 R2 K8 ["AssetImportService"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Lib"]
       20 GETTABLEKS                       R3 R3 K7 ["External"]
       22 GETTABLEKS                       R3 R3 K9 ["ChangeHistoryService"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Lib"]
       29 GETTABLEKS                       R4 R4 K10 ["Reimport"]
       31 GETTABLEKS                       R4 R4 K11 ["InjectVersionedAssetIds"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K12 ["Packages"]
       38 GETTABLEKS                       R5 R5 K13 ["AssetInsertFramework"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Lib"]
       45 GETTABLEKS                       R6 R6 K10 ["Reimport"]
       47 GETTABLEKS                       R6 R6 K14 ["ReimportConfigs"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Lib"]
       54 GETTABLEKS                       R7 R7 K10 ["Reimport"]
       56 GETTABLEKS                       R7 R7 K15 ["TreeMerge"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Lib"]
       63 GETTABLEKS                       R8 R8 K10 ["Reimport"]
       65 GETTABLEKS                       R8 R8 K16 ["UploadUtils"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K17 ["Flags"]
       72 GETTABLEKS                       R9 R9 K18 ["GetFFlagReimportVersionedModels"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K17 ["Flags"]
       79 GETTABLEKS                       R10 R10 K19 ["GetFFlagReimportPublishDraftAssets"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K17 ["Flags"]
       86 GETTABLEKS                       R11 R11 K20 ["GetFFlagReimportFileWatcher"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETIMPORT                        R12 K1 [script]
       93 GETTABLEKS                       R12 R12 K21 ["Parent"]
       95 GETTABLEKS                       R12 R12 K22 ["Types"]
       97 CALL                             R11 1 1
       98 NEWTABLE                         R12 2 0
      100 DUPCLOSURE                       R13 K23 [PROTO_0]
      101 CAPTURE                          VAL R6
      102 SETTABLEKS                       R13 R12 K24 ["doReimportApply"]
      104 DUPCLOSURE                       R13 K25 [PROTO_6]
      105 CAPTURE                          VAL R5
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R9
      108 CAPTURE                          VAL R4
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R12
      111 CAPTURE                          VAL R10
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R3
      114 CAPTURE                          VAL R7
      115 SETTABLEKS                       R13 R12 K26 ["reimport"]
      117 RETURN                           R12 1
