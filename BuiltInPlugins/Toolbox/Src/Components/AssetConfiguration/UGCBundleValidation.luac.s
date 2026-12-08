PROTO_0:
        0 NAMECALL                         R4 R0 K0 ["GetChildren"]
        2 CALL                             R4 1 1
        3 LENGTH                           R3 R4
        4 LOADN                            R4 0
        5 JUMPIFLT                         R4 R3 ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 FASTCALL2K                       ASSERT R2 K1 ; [+4]
       11 LOADK                            R3 K1 ["Folder from limb validation did not have any instances"]
       12 GETIMPORT                        R1 K3 [assert]
       14 CALL                             R1 2 0
       15 GETIMPORT                        R1 K6 [Instance.new]
       17 LOADK                            R2 K7 ["Model"]
       18 CALL                             R1 1 1
       19 NAMECALL                         R2 R0 K0 ["GetChildren"]
       21 CALL                             R2 1 3
       22 FORGPREP                         R2
       23 NAMECALL                         R7 R6 K8 ["Clone"]
       25 CALL                             R7 1 1
       26 JUMPIFNOTEQKN                    R5 K9 [1] ; [+14]
       28 MOVE                             R8 R7
       29 LOADK                            R11 K10 ["BasePart"]
       30 NAMECALL                         R9 R8 K11 ["IsA"]
       32 CALL                             R9 2 1
       33 JUMPIF                           R9 ; [+5]
       34 LOADK                            R11 K10 ["BasePart"]
       35 NAMECALL                         R9 R7 K12 ["FindFirstChildWhichIsA"]
       37 CALL                             R9 2 1
       38 MOVE                             R8 R9
       39 SETTABLEKS                       R8 R1 K13 ["PrimaryPart"]
       41 SETTABLEKS                       R1 R7 K14 ["Parent"]
       43 FORGLOOP                         R2 2 ; [-21]
       45 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 NAMECALL                         R2 R0 K4 ["Clone"]
        6 CALL                             R2 1 1
        7 MOVE                             R3 R2
        8 LOADK                            R6 K5 ["BasePart"]
        9 NAMECALL                         R4 R3 K6 ["IsA"]
       11 CALL                             R4 2 1
       12 JUMPIF                           R4 ; [+5]
       13 LOADK                            R6 K5 ["BasePart"]
       14 NAMECALL                         R4 R2 K7 ["FindFirstChildWhichIsA"]
       16 CALL                             R4 2 1
       17 MOVE                             R3 R4
       18 SETTABLEKS                       R3 R1 K8 ["PrimaryPart"]
       20 SETTABLEKS                       R1 R2 K9 ["Parent"]
       22 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 1
        7 JUMPIFEQKNIL                     R1 ; [+9]
        9 JUMPIFEQKS                       R1 K0 [""] ; [+7]
       11 JUMPIFEQKNIL                     R0 ; [+5]
       13 GETTABLEKS                       R2 R0 K1 ["Name"]
       15 JUMPIFNOTEQKNIL                  R2 ; [+3]
       17 LOADB                            R2 0
       18 RETURN                           R2 1
       19 GETTABLEKS                       R2 R0 K1 ["Name"]
       21 GETIMPORT                        R3 K4 [string.gmatch]
       23 MOVE                             R4 R1
       24 LOADK                            R5 K5 ["([^,]+)"]
       25 CALL                             R3 2 3
       26 FORGPREP                         R3
       27 GETIMPORT                        R8 K7 [string.gsub]
       29 MOVE                             R9 R6
       30 LOADK                            R10 K8 ["^%s*(.-)%s*$"]
       31 LOADK                            R11 K9 ["%1"]
       32 CALL                             R8 3 1
       33 JUMPIFNOTEQ                      R8 R2 ; [+3]
       35 LOADB                            R8 1
       36 RETURN                           R8 1
       37 FORGLOOP                         R3 1 ; [-11]
       39 LOADB                            R3 0
       40 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["state"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["props"]
        6 LOADNIL                          R4
        7 GETUPVAL                         R5 1
        8 CALL                             R5 0 1
        9 JUMPIFNOT                        R5 ; [+7]
       10 GETUPVAL                         R5 2
       11 GETTABLEKS                       R5 R5 K2 ["getAvatarAssetTypeAsString"]
       13 GETTABLEKS                       R6 R2 K3 ["currentAssetType"]
       15 CALL                             R5 1 1
       16 MOVE                             R4 R5
       17 GETUPVAL                         R5 3
       18 GETTABLEKS                       R5 R5 K4 ["shouldDebugWarnings"]
       20 CALL                             R5 0 1
       21 JUMPIFNOT                        R5 ; [+17]
       22 GETTABLEKS                       R7 R3 K5 ["validationState"]
       24 GETUPVAL                         R8 4
       25 GETTABLEKS                       R8 R8 K6 ["VALIDATION_STATE"]
       27 GETTABLEKS                       R8 R8 K7 ["VALIDATING"]
       29 JUMPIFEQ                         R7 R8 ; [+2]
       31 LOADB                            R6 0 +1
       32 LOADB                            R6 1
       33 FASTCALL2K                       ASSERT R6 K8 ; [+4]
       35 LOADK                            R7 K8 ["Validation state is expected to be `Validating`."]
       36 GETIMPORT                        R5 K10 [assert]
       38 CALL                             R5 2 0
       39 JUMPIFNOT                        R0 ; [+33]
       40 GETTABLEKS                       R5 R3 K11 ["setValidationState"]
       42 JUMPIFNOT                        R5 ; [+8]
       43 GETTABLEKS                       R5 R3 K11 ["setValidationState"]
       45 GETUPVAL                         R6 4
       46 GETTABLEKS                       R6 R6 K6 ["VALIDATION_STATE"]
       48 GETTABLEKS                       R6 R6 K12 ["SUCCESS"]
       50 CALL                             R5 1 0
       51 GETTABLEKS                       R5 R3 K13 ["setValidationFailureReasons"]
       53 JUMPIFNOT                        R5 ; [+5]
       54 GETTABLEKS                       R5 R3 K13 ["setValidationFailureReasons"]
       56 NEWTABLE                         R6 0 0
       58 CALL                             R5 1 0
       59 GETUPVAL                         R5 1
       60 CALL                             R5 0 1
       61 JUMPIFNOT                        R5 ; [+84]
       62 GETUPVAL                         R5 5
       63 GETTABLEKS                       R5 R5 K14 ["UGCBundleValidationEvent"]
       65 GETUPVAL                         R6 5
       66 GETTABLEKS                       R6 R6 K15 ["Status"]
       68 GETTABLEKS                       R6 R6 K16 ["Success"]
       70 MOVE                             R7 R4
       71 CALL                             R5 2 0
       72 JUMP                             ; [+73]
       73 LENGTH                           R5 R1
       74 LOADN                            R6 0
       75 JUMPIFNOTLT                      R6 R5 ; [+17]
       77 GETTABLEKS                       R5 R3 K17 ["Localization"]
       79 LOADK                            R7 K18 ["AssetConfig"]
       80 LOADK                            R8 K19 ["AssetConfigOutputErrorHeading"]
       81 DUPTABLE                         R9 K21 [{"errorCount"}]
       82 LENGTH                           R10 R1
       83 SETTABLEKS                       R10 R9 K20 ["errorCount"]
       85 NAMECALL                         R5 R5 K22 ["getText"]
       87 CALL                             R5 4 1
       88 GETIMPORT                        R6 K24 [warn]
       90 MOVE                             R7 R5
       91 MOVE                             R8 R1
       92 CALL                             R6 2 0
       93 LENGTH                           R6 R1
       94 LOADN                            R7 0
       95 JUMPIFNOTLT                      R7 R6 ; [+3]
       97 MOVE                             R5 R1
       98 JUMP                             ; [+11]
       99 NEWTABLE                         R5 0 1
      101 GETTABLEKS                       R6 R3 K17 ["Localization"]
      103 LOADK                            R8 K18 ["AssetConfig"]
      104 LOADK                            R9 K25 ["ValidationErrorUnknown"]
      105 NAMECALL                         R6 R6 K22 ["getText"]
      107 CALL                             R6 3 -1
      108 SETLIST                          R5 R6 -1 [1]
      110 GETTABLEKS                       R6 R3 K11 ["setValidationState"]
      112 JUMPIFNOT                        R6 ; [+8]
      113 GETTABLEKS                       R6 R3 K11 ["setValidationState"]
      115 GETUPVAL                         R7 4
      116 GETTABLEKS                       R7 R7 K6 ["VALIDATION_STATE"]
      118 GETTABLEKS                       R7 R7 K26 ["FAILURE"]
      120 CALL                             R6 1 0
      121 GETTABLEKS                       R6 R3 K13 ["setValidationFailureReasons"]
      123 JUMPIFNOT                        R6 ; [+4]
      124 GETTABLEKS                       R6 R3 K13 ["setValidationFailureReasons"]
      126 MOVE                             R7 R5
      127 CALL                             R6 1 0
      128 GETUPVAL                         R6 1
      129 CALL                             R6 0 1
      130 JUMPIFNOT                        R6 ; [+15]
      131 GETUPVAL                         R6 5
      132 GETTABLEKS                       R6 R6 K14 ["UGCBundleValidationEvent"]
      134 GETUPVAL                         R7 5
      135 GETTABLEKS                       R7 R7 K15 ["Status"]
      137 GETTABLEKS                       R7 R7 K27 ["Failure"]
      139 MOVE                             R8 R4
      140 GETUPVAL                         R9 2
      141 GETTABLEKS                       R9 R9 K28 ["getValidationFailuresAsString"]
      143 MOVE                             R10 R5
      144 CALL                             R9 1 -1
      145 CALL                             R6 -1 0
      146 GETTABLEKS                       R5 R3 K29 ["onAssetValidationResultChanged"]
      148 JUMPIFNOT                        R5 ; [+4]
      149 GETTABLEKS                       R5 R3 K29 ["onAssetValidationResultChanged"]
      151 MOVE                             R6 R0
      152 CALL                             R5 1 0
      153 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setValidationState"]
        3 JUMPIFNOT                        R0 ; [+9]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["setValidationState"]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["VALIDATION_STATE"]
       10 GETTABLEKS                       R1 R1 K2 ["BEGIN"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 SETTABLEKS                       R1 R0 K0 ["props"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 SETTABLEKS                       R2 R0 K1 ["validationCallback"]
       11 GETTABLEKS                       R2 R1 K2 ["assetTypeEnum"]
       13 JUMPIFEQKNIL                     R2 ; [+23]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K3 ["shouldValidateAssetType"]
       18 GETTABLEKS                       R3 R1 K2 ["assetTypeEnum"]
       20 CALL                             R2 1 1
       21 JUMPIFNOT                        R2 ; [+15]
       22 GETUPVAL                         R2 5
       23 JUMPIFNOT                        R2 ; [+7]
       24 GETTABLEKS                       R2 R1 K4 ["onAssetValidationResultChanged"]
       26 JUMPIFNOT                        R2 ; [+4]
       27 GETTABLEKS                       R2 R1 K4 ["onAssetValidationResultChanged"]
       29 LOADB                            R3 0
       30 CALL                             R2 1 0
       31 GETIMPORT                        R2 K7 [task.defer]
       33 NEWCLOSURE                       R3 P1
       34 CAPTURE                          VAL R1
       35 CAPTURE                          UPVAL U3
       36 CALL                             R2 1 0
       37 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["validationTask"]
        2 JUMPIFEQKNIL                     R1 ; [+9]
        4 GETIMPORT                        R1 K3 [task.cancel]
        6 GETTABLEKS                       R2 R0 K0 ["validationTask"]
        8 CALL                             R1 1 0
        9 LOADNIL                          R1
       10 SETTABLEKS                       R1 R0 K0 ["validationTask"]
       12 GETUPVAL                         R1 0
       13 CALL                             R1 0 1
       14 JUMPIFNOT                        R1 ; [+10]
       15 GETTABLEKS                       R1 R0 K4 ["cancelServiceValidation"]
       17 JUMPIFEQKNIL                     R1 ; [+7]
       19 GETTABLEKS                       R1 R0 K4 ["cancelServiceValidation"]
       21 CALL                             R1 0 0
       22 LOADNIL                          R1
       23 SETTABLEKS                       R1 R0 K4 ["cancelServiceValidation"]
       25 GETTABLEKS                       R1 R0 K5 ["validationPromise"]
       27 JUMPIFEQKNIL                     R1 ; [+12]
       29 GETUPVAL                         R1 0
       30 CALL                             R1 0 1
       31 JUMPIF                           R1 ; [+5]
       32 GETTABLEKS                       R1 R0 K5 ["validationPromise"]
       34 NAMECALL                         R1 R1 K2 ["cancel"]
       36 CALL                             R1 1 0
       37 LOADNIL                          R1
       38 SETTABLEKS                       R1 R0 K5 ["validationPromise"]
       40 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["error"]
        2 GETTABLEKS                       R2 R2 K1 ["type"]
        4 JUMPIFNOTEQKS                    R2 K2 ["message"] ; [+6]
        6 GETTABLEKS                       R1 R0 K0 ["error"]
        8 GETTABLEKS                       R1 R1 K2 ["message"]
       10 RETURN                           R1 1
       11 GETTABLEKS                       R2 R0 K0 ["error"]
       13 GETTABLEKS                       R2 R2 K1 ["type"]
       15 JUMPIFNOTEQKS                    R2 K3 ["notFound"] ; [+21]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K4 ["Localization"]
       20 LOADK                            R3 K5 ["AssetConfig"]
       21 LOADK                            R4 K6 ["ValidationErrorItemNotDetected"]
       22 DUPTABLE                         R5 K8 [{"itemName"}]
       23 GETUPVAL                         R7 1
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K4 ["Localization"]
       27 CALL                             R7 1 1
       28 GETTABLEKS                       R8 R0 K9 ["assetType"]
       30 GETTABLE                         R6 R7 R8
       31 SETTABLEKS                       R6 R5 K7 ["itemName"]
       33 NAMECALL                         R1 R1 K10 ["getText"]
       35 CALL                             R1 4 1
       36 RETURN                           R1 1
       37 GETIMPORT                        R1 K11 [error]
       39 LOADK                            R2 K12 ["Unknown error type: %*"]
       40 GETTABLEKS                       R4 R0 K0 ["error"]
       42 GETTABLEKS                       R4 R4 K1 ["type"]
       44 NAMECALL                         R2 R2 K13 ["format"]
       46 CALL                             R2 2 1
       47 CALL                             R1 1 1
       48 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["validationCallback"]
        3 LOADB                            R1 1
        4 NEWTABLE                         R2 0 0
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWTABLE                         R3 0 0
        6 GETUPVAL                         R4 0
        7 CALL                             R4 0 1
        8 JUMPIFNOT                        R4 ; [+2]
        9 GETUPVAL                         R4 1
       10 JUMPIF                           R4 ; [+41]
       11 GETTABLEKS                       R4 R0 K0 ["errors"]
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 GETUPVAL                         R9 2
       17 MOVE                             R10 R8
       18 CALL                             R9 1 1
       19 GETTABLEKS                       R10 R8 K1 ["assetType"]
       21 JUMPIFNOTEQKNIL                  R10 ; [+9]
       23 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       25 MOVE                             R11 R3
       26 MOVE                             R12 R9
       27 GETIMPORT                        R10 K4 [table.insert]
       29 CALL                             R10 2 0
       30 JUMP                             ; [+19]
       31 GETTABLEKS                       R11 R8 K1 ["assetType"]
       33 GETTABLE                         R10 R2 R11
       34 JUMPIFNOTEQKNIL                  R10 ; [+6]
       36 GETTABLEKS                       R10 R8 K1 ["assetType"]
       38 NEWTABLE                         R11 0 0
       40 SETTABLE                         R11 R2 R10
       41 GETTABLEKS                       R12 R8 K1 ["assetType"]
       43 GETTABLE                         R11 R2 R12
       44 FASTCALL2                        TABLE_INSERT R11 R9 ; [+4]
       46 MOVE                             R12 R9
       47 GETIMPORT                        R10 K4 [table.insert]
       49 CALL                             R10 2 0
       50 FORGLOOP                         R4 2 ; [-35]
       52 GETTABLEKS                       R4 R0 K5 ["pieces"]
       54 LOADNIL                          R5
       55 LOADNIL                          R6
       56 FORGPREP                         R4
       57 GETUPVAL                         R10 0
       58 CALL                             R10 0 1
       59 JUMPIFNOT                        R10 ; [+5]
       60 GETUPVAL                         R10 1
       61 JUMPIFNOT                        R10 ; [+3]
       62 NEWTABLE                         R9 0 0
       64 JUMP                             ; [+6]
       65 GETTABLEKS                       R10 R8 K1 ["assetType"]
       67 GETTABLE                         R9 R2 R10
       68 JUMPIF                           R9 ; [+2]
       69 NEWTABLE                         R9 0 0
       71 DUPTABLE                         R12 K9 [{"assetType", "instance", "required", "errors", "type"}]
       72 GETTABLEKS                       R13 R8 K1 ["assetType"]
       74 SETTABLEKS                       R13 R12 K1 ["assetType"]
       76 GETTABLEKS                       R13 R8 K6 ["instance"]
       78 SETTABLEKS                       R13 R12 K6 ["instance"]
       80 GETTABLEKS                       R14 R8 K10 ["settings"]
       82 GETTABLEKS                       R14 R14 K11 ["minimumQuantity"]
       84 LOADN                            R15 0
       85 JUMPIFLT                         R15 R14 ; [+2]
       87 LOADB                            R13 0 +1
       88 LOADB                            R13 1
       89 SETTABLEKS                       R13 R12 K7 ["required"]
       91 SETTABLEKS                       R9 R12 K0 ["errors"]
       93 GETUPVAL                         R14 0
       94 CALL                             R14 0 1
       95 JUMPIFNOT                        R14 ; [+6]
       96 GETUPVAL                         R14 1
       97 JUMPIFNOT                        R14 ; [+4]
       98 GETUPVAL                         R13 3
       99 GETTABLEKS                       R13 R13 K12 ["success"]
      101 JUMP                             ; [+19]
      102 LENGTH                           R14 R9
      103 LOADN                            R15 0
      104 JUMPIFNOTLT                      R15 R14 ; [+5]
      106 GETUPVAL                         R13 3
      107 GETTABLEKS                       R13 R13 K13 ["error"]
      109 JUMP                             ; [+11]
      110 GETTABLEKS                       R14 R8 K14 ["status"]
      112 JUMPIFNOTEQKS                    R14 K15 ["finished"] ; [+5]
      114 GETUPVAL                         R13 3
      115 GETTABLEKS                       R13 R13 K12 ["success"]
      117 JUMP                             ; [+3]
      118 GETUPVAL                         R13 3
      119 GETTABLEKS                       R13 R13 K16 ["pending"]
      121 SETTABLEKS                       R13 R12 K8 ["type"]
      123 FASTCALL2                        TABLE_INSERT R1 R12 ; [+4]
      125 MOVE                             R11 R1
      126 GETIMPORT                        R10 K4 [table.insert]
      128 CALL                             R10 2 0
      129 FORGLOOP                         R4 2 ; [-73]
      131 DUPTABLE                         R6 K19 [{["assetType"] = , ["instance"], ["required"] = True, [4], ["type"]}]
      132 GETUPVAL                         R7 4
      133 SETTABLEKS                       R7 R6 K6 ["instance"]
      135 GETUPVAL                         R8 0
      136 CALL                             R8 0 1
      137 JUMPIFNOT                        R8 ; [+5]
      138 GETUPVAL                         R8 1
      139 JUMPIFNOT                        R8 ; [+3]
      140 NEWTABLE                         R7 0 0
      142 JUMP                             ; [+1]
      143 MOVE                             R7 R3
      144 SETTABLEKS                       R7 R6 K0 ["errors"]
      146 GETUPVAL                         R8 0
      147 CALL                             R8 0 1
      148 JUMPIFNOT                        R8 ; [+6]
      149 GETUPVAL                         R8 1
      150 JUMPIFNOT                        R8 ; [+4]
      151 GETUPVAL                         R7 3
      152 GETTABLEKS                       R7 R7 K12 ["success"]
      154 JUMP                             ; [+11]
      155 LENGTH                           R8 R3
      156 LOADN                            R9 0
      157 JUMPIFNOTLT                      R9 R8 ; [+5]
      159 GETUPVAL                         R7 3
      160 GETTABLEKS                       R7 R7 K13 ["error"]
      162 JUMP                             ; [+3]
      163 GETUPVAL                         R7 3
      164 GETTABLEKS                       R7 R7 K16 ["pending"]
      166 SETTABLEKS                       R7 R6 K8 ["type"]
      168 FASTCALL2                        TABLE_INSERT R1 R6 ; [+4]
      170 MOVE                             R5 R1
      171 GETIMPORT                        R4 K4 [table.insert]
      173 CALL                             R4 2 0
      174 GETUPVAL                         R4 5
      175 GETTABLEKS                       R4 R4 K20 ["setUGCBundleValidationResults"]
      177 JUMPIFNOT                        R4 ; [+5]
      178 GETUPVAL                         R4 5
      179 GETTABLEKS                       R4 R4 K20 ["setUGCBundleValidationResults"]
      181 MOVE                             R5 R1
      182 CALL                             R4 1 0
      183 GETUPVAL                         R4 0
      184 CALL                             R4 0 1
      185 JUMPIFNOT                        R4 ; [+11]
      186 GETUPVAL                         R4 1
      187 JUMPIFNOT                        R4 ; [+9]
      188 GETUPVAL                         R4 6
      189 JUMPIF                           R4 ; [+7]
      190 LOADB                            R4 1
      191 SETUPVAL                         R4 6
      192 GETIMPORT                        R4 K23 [task.defer]
      194 NEWCLOSURE                       R5 P0
      195 CAPTURE                          UPVAL U7
      196 CALL                             R4 1 0
      197 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getValidationErrorText"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Localization"]
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getValidationErrorText"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Localization"]
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 1

PROTO_13:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R3 K2 ["[Toolbox] UGC validation service error: "]
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R5 R0
        5 GETIMPORT                        R4 K4 [tostring]
        7 CALL                             R4 1 1
        8 CONCAT                           R2 R3 R4
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["validationCallback"]
       13 LOADB                            R2 0
       14 NEWTABLE                         R3 0 1
       16 GETUPVAL                         R5 1
       17 CALL                             R5 0 1
       18 JUMPIFNOT                        R5 ; [+6]
       19 FASTCALL1                        TOSTRING R0 ; [+3]
       20 MOVE                             R5 R0
       21 GETIMPORT                        R4 K4 [tostring]
       23 CALL                             R4 1 1
       24 JUMP                             ; [+8]
       25 GETUPVAL                         R4 2
       26 GETTABLEKS                       R4 R4 K6 ["Localization"]
       28 LOADK                            R6 K7 ["AssetConfig"]
       29 LOADK                            R7 K8 ["ValidationErrorUnknown"]
       30 NAMECALL                         R4 R4 K9 ["getText"]
       32 CALL                             R4 3 1
       33 SETLIST                          R3 R4 1 [1]
       35 CALL                             R1 2 0
       36 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R2 R1 K0 ["validationResults"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["None"]
        5 JUMPIFEQ                         R2 R3 ; [+19]
        7 GETTABLEKS                       R2 R1 K0 ["validationResults"]
        9 JUMPIFEQKNIL                     R2 ; [+15]
       11 GETTABLEKS                       R3 R1 K0 ["validationResults"]
       13 LENGTH                           R2 R3
       14 JUMPIFEQKN                       R2 K2 [0] ; [+10]
       16 GETUPVAL                         R2 1
       17 JUMPIFNOT                        R2 ; [+10]
       18 GETTABLEKS                       R2 R1 K0 ["validationResults"]
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K1 ["None"]
       23 JUMPIFNOTEQ                      R2 R3 ; [+4]
       25 NEWTABLE                         R2 0 0
       27 RETURN                           R2 1
       28 GETIMPORT                        R2 K5 [table.clone]
       30 GETTABLEKS                       R3 R1 K0 ["validationResults"]
       32 CALL                             R2 1 1
       33 GETIMPORT                        R3 K5 [table.clone]
       35 LENGTH                           R5 R2
       36 GETTABLE                         R4 R2 R5
       37 CALL                             R3 1 1
       38 GETTABLEKS                       R6 R3 K6 ["assetType"]
       40 JUMPIFEQKNIL                     R6 ; [+2]
       42 LOADB                            R5 0 +1
       43 LOADB                            R5 1
       44 FASTCALL2K                       ASSERT R5 K7 ; [+4]
       46 LOADK                            R6 K7 ["Expected last validation result to not have an asset type (full body)"]
       47 GETIMPORT                        R4 K9 [assert]
       49 CALL                             R4 2 0
       50 GETTABLEKS                       R5 R3 K10 ["errors"]
       52 LENGTH                           R4 R5
       53 JUMPIFNOTEQKN                    R4 K2 [0] ; [+6]
       55 GETUPVAL                         R4 2
       56 GETTABLEKS                       R4 R4 K11 ["success"]
       58 SETTABLEKS                       R4 R3 K12 ["type"]
       60 LENGTH                           R4 R2
       61 SETTABLE                         R3 R2 R4
       62 GETUPVAL                         R4 3
       63 GETTABLEKS                       R4 R4 K13 ["setUGCBundleValidationResults"]
       65 JUMPIFNOT                        R4 ; [+5]
       66 GETUPVAL                         R4 3
       67 GETTABLEKS                       R4 R4 K13 ["setUGCBundleValidationResults"]
       69 MOVE                             R5 R2
       70 CALL                             R4 1 0
       71 DUPTABLE                         R4 K15 [{"ugcBundleValidationResults"}]
       72 SETTABLEKS                       R2 R4 K14 ["ugcBundleValidationResults"]
       74 RETURN                           R4 1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+14]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+12]
        5 GETUPVAL                         R1 2
        6 JUMPIF                           R1 ; [+9]
        7 LOADB                            R1 1
        8 SETUPVAL                         R1 2
        9 GETUPVAL                         R1 3
       10 GETTABLEKS                       R1 R1 K0 ["validationCallback"]
       12 LOADB                            R2 1
       13 NEWTABLE                         R3 0 0
       15 CALL                             R1 2 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 3
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U6
       22 CAPTURE                          UPVAL U7
       23 NAMECALL                         R1 R1 K1 ["setState"]
       25 CALL                             R1 2 0
       26 NEWTABLE                         R1 0 0
       28 GETTABLEKS                       R2 R0 K2 ["errors"]
       30 LOADNIL                          R3
       31 LOADNIL                          R4
       32 FORGPREP                         R2
       33 GETUPVAL                         R9 8
       34 MOVE                             R10 R6
       35 CALL                             R9 1 1
       36 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       38 MOVE                             R8 R1
       39 GETIMPORT                        R7 K5 [table.insert]
       41 CALL                             R7 2 0
       42 FORGLOOP                         R2 2 ; [-10]
       44 GETUPVAL                         R2 7
       45 GETTABLEKS                       R2 R2 K6 ["assetTypeEnum"]
       47 GETUPVAL                         R3 9
       48 GETTABLEKS                       R3 R3 K7 ["UGCBundleTypes"]
       50 GETTABLEKS                       R3 R3 K8 ["Body"]
       52 JUMPIFNOTEQ                      R2 R3 ; [+35]
       54 GETUPVAL                         R3 7
       55 GETTABLEKS                       R3 R3 K9 ["instances"]
       57 GETTABLEN                        R2 R3 1
       58 GETUPVAL                         R3 10
       59 CALL                             R3 0 1
       60 JUMPIFNOT                        R3 ; [+6]
       61 GETUPVAL                         R3 11
       62 GETTABLEKS                       R3 R3 K10 ["withDefaultBodyColors"]
       64 MOVE                             R4 R2
       65 CALL                             R3 1 1
       66 MOVE                             R2 R3
       67 GETUPVAL                         R3 12
       68 GETTABLEKS                       R3 R3 K11 ["ValidateBody"]
       70 MOVE                             R4 R2
       71 GETUPVAL                         R5 7
       72 GETTABLEKS                       R5 R5 K12 ["Localization"]
       74 CALL                             R3 2 1
       75 MOVE                             R4 R3
       76 LOADNIL                          R5
       77 LOADNIL                          R6
       78 FORGPREP                         R4
       79 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
       81 MOVE                             R10 R1
       82 MOVE                             R11 R8
       83 GETIMPORT                        R9 K5 [table.insert]
       85 CALL                             R9 2 0
       86 FORGLOOP                         R4 2 ; [-8]
       88 GETUPVAL                         R2 3
       89 GETTABLEKS                       R2 R2 K0 ["validationCallback"]
       91 LENGTH                           R4 R1
       92 JUMPIFEQKN                       R4 K13 [0] ; [+2]
       94 LOADB                            R3 0 +1
       95 LOADB                            R3 1
       96 MOVE                             R4 R1
       97 CALL                             R2 2 0
       98 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 LOADNIL                          R2
        3 GETUPVAL                         R3 0
        4 CALL                             R3 0 1
        5 JUMPIFNOT                        R3 ; [+17]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["getAvatarAssetTypeAsString"]
        9 GETTABLEKS                       R4 R1 K2 ["assetTypeEnum"]
       11 CALL                             R3 1 1
       12 MOVE                             R2 R3
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K3 ["UGCBundleValidationEvent"]
       16 GETUPVAL                         R4 2
       17 GETTABLEKS                       R4 R4 K4 ["Status"]
       19 GETTABLEKS                       R4 R4 K5 ["Start"]
       21 MOVE                             R5 R2
       22 CALL                             R3 2 0
       23 GETTABLEKS                       R3 R1 K6 ["instances"]
       25 JUMPIFEQKNIL                     R3 ; [+6]
       27 GETTABLEKS                       R4 R1 K6 ["instances"]
       29 LENGTH                           R3 R4
       30 JUMPIFEQKN                       R3 K7 [1] ; [+44]
       32 GETTABLEKS                       R3 R1 K8 ["setValidationState"]
       34 JUMPIFNOT                        R3 ; [+8]
       35 GETTABLEKS                       R3 R1 K8 ["setValidationState"]
       37 GETUPVAL                         R4 3
       38 GETTABLEKS                       R4 R4 K9 ["VALIDATION_STATE"]
       40 GETTABLEKS                       R4 R4 K10 ["FAILURE"]
       42 CALL                             R3 1 0
       43 GETTABLEKS                       R3 R1 K11 ["setValidationFailureReasons"]
       45 JUMPIFNOT                        R3 ; [+14]
       46 GETTABLEKS                       R3 R1 K11 ["setValidationFailureReasons"]
       48 NEWTABLE                         R4 0 1
       50 GETTABLEKS                       R5 R1 K12 ["Localization"]
       52 LOADK                            R7 K13 ["AssetConfig"]
       53 LOADK                            R8 K14 ["ValidationErrorBadSelectionCount"]
       54 NAMECALL                         R5 R5 K15 ["getText"]
       56 CALL                             R5 3 -1
       57 SETLIST                          R4 R5 -1 [1]
       59 CALL                             R3 1 0
       60 GETUPVAL                         R3 0
       61 CALL                             R3 0 1
       62 JUMPIFNOT                        R3 ; [+11]
       63 GETUPVAL                         R3 2
       64 GETTABLEKS                       R3 R3 K3 ["UGCBundleValidationEvent"]
       66 GETUPVAL                         R4 2
       67 GETTABLEKS                       R4 R4 K4 ["Status"]
       69 GETTABLEKS                       R4 R4 K16 ["Failure"]
       71 MOVE                             R5 R2
       72 LOADK                            R6 K17 ["Bad Selection Count"]
       73 CALL                             R3 3 0
       74 RETURN                           R0 0
       75 GETUPVAL                         R4 4
       76 CALL                             R4 0 1
       77 JUMPIFNOT                        R4 ; [+5]
       78 GETUPVAL                         R3 5
       79 GETTABLEKS                       R4 R1 K2 ["assetTypeEnum"]
       81 CALL                             R3 1 1
       82 JUMP                             ; [+1]
       83 LOADB                            R3 0
       84 LOADB                            R4 0
       85 GETUPVAL                         R5 6
       86 CALL                             R5 0 1
       87 JUMPIFNOT                        R5 ; [+17]
       88 JUMPIFNOT                        R3 ; [+16]
       89 GETTABLEKS                       R5 R1 K18 ["setUGCBundleValidationResults"]
       91 JUMPIFNOT                        R5 ; [+5]
       92 GETTABLEKS                       R5 R1 K18 ["setUGCBundleValidationResults"]
       94 NEWTABLE                         R6 0 0
       96 CALL                             R5 1 0
       97 GETTABLEKS                       R5 R0 K19 ["validationCallback"]
       99 LOADB                            R6 1
      100 NEWTABLE                         R7 0 0
      102 CALL                             R5 2 0
      103 CLOSEUPVALS                      R4
      104 RETURN                           R0 0
      105 LOADNIL                          R5
      106 GETUPVAL                         R6 7
      107 CALL                             R6 0 1
      108 JUMPIFNOT                        R6 ; [+11]
      109 GETUPVAL                         R6 8
      110 GETTABLEKS                       R9 R0 K0 ["props"]
      112 GETTABLEKS                       R9 R9 K6 ["instances"]
      114 GETTABLEN                        R8 R9 1
      115 NAMECALL                         R6 R6 K20 ["CloneAndFixUpForUpload"]
      117 CALL                             R6 2 1
      118 MOVE                             R5 R6
      119 JUMP                             ; [+14]
      120 GETTABLEKS                       R7 R0 K0 ["props"]
      122 GETTABLEKS                       R7 R7 K6 ["instances"]
      124 GETTABLEN                        R6 R7 1
      125 NAMECALL                         R6 R6 K21 ["Clone"]
      127 CALL                             R6 1 1
      128 MOVE                             R5 R6
      129 GETUPVAL                         R6 1
      130 GETTABLEKS                       R6 R6 K22 ["sanitizeForValidation"]
      132 MOVE                             R7 R5
      133 CALL                             R6 1 0
      134 NEWCLOSURE                       R6 P0
      135 CAPTURE                          VAL R1
      136 CAPTURE                          UPVAL U9
      137 NEWCLOSURE                       R7 P1
      138 CAPTURE                          UPVAL U4
      139 CAPTURE                          VAL R3
      140 CAPTURE                          VAL R6
      141 CAPTURE                          UPVAL U10
      142 CAPTURE                          REF R5
      143 CAPTURE                          VAL R1
      144 CAPTURE                          REF R4
      145 CAPTURE                          VAL R0
      146 LOADNIL                          R8
      147 GETTABLEKS                       R9 R1 K2 ["assetTypeEnum"]
      149 GETUPVAL                         R10 3
      150 GETTABLEKS                       R10 R10 K23 ["UGCBundleTypes"]
      152 GETTABLEKS                       R10 R10 K24 ["Shoes"]
      154 JUMPIFNOTEQ                      R9 R10 ; [+5]
      156 GETUPVAL                         R9 11
      157 GETTABLEKS                       R8 R9 K25 ["validateShoesBundleReadyForUpload"]
      159 JUMP                             ; [+16]
      160 GETTABLEKS                       R9 R1 K2 ["assetTypeEnum"]
      162 GETUPVAL                         R10 3
      163 GETTABLEKS                       R10 R10 K23 ["UGCBundleTypes"]
      165 GETTABLEKS                       R10 R10 K26 ["AvatarAnimations"]
      167 JUMPIFNOTEQ                      R9 R10 ; [+5]
      169 GETUPVAL                         R9 11
      170 GETTABLEKS                       R8 R9 K27 ["validateAnimationBundleReadyForUpload"]
      172 JUMP                             ; [+3]
      173 GETUPVAL                         R9 11
      174 GETTABLEKS                       R8 R9 K28 ["validateBundleReadyForUpload"]
      176 GETTABLEKS                       R9 R1 K2 ["assetTypeEnum"]
      178 GETTABLEKS                       R10 R1 K6 ["instances"]
      180 JUMPIFEQKNIL                     R10 ; [+133]
      182 DUPTABLE                         R10 K32 [{["studioPluginName"] = "Toolbox", ["localizationCallback"]}]
      183 NEWCLOSURE                       R11 P2
      184 CAPTURE                          UPVAL U1
      185 CAPTURE                          VAL R1
      186 SETTABLEKS                       R11 R10 K31 ["localizationCallback"]
      188 GETTABLEKS                       R12 R1 K6 ["instances"]
      190 GETTABLEN                        R11 R12 1
      191 GETTABLEKS                       R12 R1 K2 ["assetTypeEnum"]
      193 GETUPVAL                         R13 3
      194 GETTABLEKS                       R13 R13 K23 ["UGCBundleTypes"]
      196 GETTABLEKS                       R13 R13 K26 ["AvatarAnimations"]
      198 JUMPIFNOTEQ                      R12 R13 ; [+7]
      200 GETUPVAL                         R12 12
      201 GETTABLEKS                       R12 R12 K33 ["transformBundleForUpload"]
      203 MOVE                             R13 R11
      204 CALL                             R12 1 1
      205 MOVE                             R11 R12
      206 LOADNIL                          R12
      207 GETUPVAL                         R13 13
      208 CALL                             R13 0 1
      209 JUMPIFNOT                        R13 ; [+60]
      210 GETUPVAL                         R14 1
      211 GETTABLEKS                       R14 R14 K34 ["isUGCBundleType"]
      213 MOVE                             R15 R9
      214 CALL                             R14 1 1
      215 FASTCALL2K                       ASSERT R14 K35 ; [+4]
      217 LOADK                            R15 K35 ["Expected UGC bundle asset type"]
      218 GETIMPORT                        R13 K37 [assert]
      220 CALL                             R13 2 0
      221 GETTABLEKS                       R13 R9 K38 ["rawValue"]
      223 CALL                             R13 0 1
      224 NEWCLOSURE                       R14 P3
      225 CAPTURE                          UPVAL U1
      226 CAPTURE                          VAL R1
      227 LOADNIL                          R15
      228 GETTABLEKS                       R16 R1 K2 ["assetTypeEnum"]
      230 GETUPVAL                         R17 3
      231 GETTABLEKS                       R17 R17 K23 ["UGCBundleTypes"]
      233 GETTABLEKS                       R17 R17 K26 ["AvatarAnimations"]
      235 JUMPIFNOTEQ                      R16 R17 ; [+13]
      237 GETUPVAL                         R16 14
      238 GETTABLEKS                       R16 R16 K39 ["validateAnimationBundle"]
      240 GETTABLEKS                       R18 R1 K6 ["instances"]
      242 GETTABLEN                        R17 R18 1
      243 GETTABLEKS                       R18 R1 K40 ["allowedBundleTypeSettings"]
      245 MOVE                             R19 R14
      246 CALL                             R16 3 1
      247 MOVE                             R15 R16
      248 JUMP                             ; [+10]
      249 GETUPVAL                         R16 14
      250 GETTABLEKS                       R16 R16 K41 ["validateBundle"]
      252 MOVE                             R17 R11
      253 GETTABLEKS                       R18 R1 K40 ["allowedBundleTypeSettings"]
      255 MOVE                             R19 R13
      256 MOVE                             R20 R14
      257 CALL                             R16 4 1
      258 MOVE                             R15 R16
      259 GETTABLEKS                       R16 R15 K42 ["cancel"]
      261 SETTABLEKS                       R16 R0 K43 ["cancelServiceValidation"]
      263 NEWCLOSURE                       R18 P4
      264 CAPTURE                          VAL R7
      265 NAMECALL                         R16 R15 K44 ["andThen"]
      267 CALL                             R16 2 1
      268 MOVE                             R12 R16
      269 JUMP                             ; [+15]
      270 LOADNIL                          R13
      271 SETTABLEKS                       R13 R0 K43 ["cancelServiceValidation"]
      273 MOVE                             R13 R8
      274 MOVE                             R14 R11
      275 GETTABLEKS                       R15 R1 K40 ["allowedBundleTypeSettings"]
      277 GETTABLEKS                       R16 R9 K38 ["rawValue"]
      279 CALL                             R16 0 1
      280 MOVE                             R17 R7
      281 LOADNIL                          R18
      282 MOVE                             R19 R10
      283 CALL                             R13 6 1
      284 MOVE                             R12 R13
      285 GETUPVAL                         R14 13
      286 CALL                             R14 0 1
      287 JUMPIFNOT                        R14 ; [+5]
      288 NEWCLOSURE                       R13 P5
      289 CAPTURE                          VAL R0
      290 CAPTURE                          UPVAL U15
      291 CAPTURE                          VAL R1
      292 JUMP                             ; [+1]
      293 LOADNIL                          R13
      294 NEWCLOSURE                       R16 P6
      295 CAPTURE                          UPVAL U4
      296 CAPTURE                          VAL R3
      297 CAPTURE                          REF R4
      298 CAPTURE                          VAL R0
      299 CAPTURE                          UPVAL U16
      300 CAPTURE                          UPVAL U17
      301 CAPTURE                          UPVAL U10
      302 CAPTURE                          VAL R1
      303 CAPTURE                          VAL R6
      304 CAPTURE                          UPVAL U3
      305 CAPTURE                          UPVAL U18
      306 CAPTURE                          UPVAL U19
      307 CAPTURE                          UPVAL U1
      308 MOVE                             R17 R13
      309 NAMECALL                         R14 R12 K44 ["andThen"]
      311 CALL                             R14 3 1
      312 SETTABLEKS                       R14 R0 K45 ["validationPromise"]
      314 CLOSEUPVALS                      R4
      315 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R3 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R1 K1 ["assetTypeEnum"]
        4 GETTABLEKS                       R5 R3 K1 ["assetTypeEnum"]
        6 JUMPIFNOTEQ                      R4 R5 ; [+8]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["isUGCBundleType"]
       11 GETTABLEKS                       R5 R3 K1 ["assetTypeEnum"]
       13 CALL                             R4 1 1
       14 JUMPIF                           R4 ; [+4]
       15 NAMECALL                         R4 R0 K3 ["cancelValidationTasks"]
       17 CALL                             R4 1 0
       18 RETURN                           R0 0
       19 GETTABLEKS                       R4 R3 K4 ["validationState"]
       21 GETTABLEKS                       R5 R1 K4 ["validationState"]
       23 JUMPIFEQ                         R4 R5 ; [+31]
       25 GETTABLEKS                       R4 R3 K4 ["validationState"]
       27 GETUPVAL                         R5 1
       28 GETTABLEKS                       R5 R5 K5 ["VALIDATION_STATE"]
       30 GETTABLEKS                       R5 R5 K6 ["BEGIN"]
       32 JUMPIFNOTEQ                      R4 R5 ; [+10]
       34 GETTABLEKS                       R4 R3 K7 ["setValidationState"]
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K5 ["VALIDATION_STATE"]
       39 GETTABLEKS                       R5 R5 K8 ["VALIDATING"]
       41 CALL                             R4 1 0
       42 RETURN                           R0 0
       43 GETTABLEKS                       R4 R3 K4 ["validationState"]
       45 GETUPVAL                         R5 1
       46 GETTABLEKS                       R5 R5 K5 ["VALIDATION_STATE"]
       48 GETTABLEKS                       R5 R5 K8 ["VALIDATING"]
       50 JUMPIFNOTEQ                      R4 R5 ; [+4]
       52 NAMECALL                         R4 R0 K9 ["startUGCBundleValidation"]
       54 CALL                             R4 1 0
       55 RETURN                           R0 0

PROTO_18:
        0 NAMECALL                         R1 R0 K0 ["cancelValidationTasks"]
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_19:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R3 R3 K3 ["ugcBundleValidation"]
        8 GETTABLEKS                       R5 R1 K4 ["validationResults"]
       10 JUMPIFEQKNIL                     R5 ; [+8]
       12 GETTABLEKS                       R5 R1 K4 ["validationResults"]
       14 GETUPVAL                         R6 0
       15 GETTABLEKS                       R6 R6 K5 ["None"]
       17 JUMPIFNOTEQ                      R5 R6 ; [+4]
       19 NEWTABLE                         R4 0 0
       21 JUMP                             ; [+2]
       22 GETTABLEKS                       R4 R1 K4 ["validationResults"]
       24 GETTABLEKS                       R5 R1 K1 ["Localization"]
       26 LOADK                            R7 K6 ["AssetConfig"]
       27 LOADK                            R8 K7 ["UGCPublishWarning"]
       28 NAMECALL                         R5 R5 K8 ["getText"]
       30 CALL                             R5 3 1
       31 NEWTABLE                         R6 0 0
       33 GETTABLEKS                       R7 R1 K9 ["isUGCBodyBundleType"]
       35 JUMPIFNOT                        R7 ; [+48]
       36 MOVE                             R8 R6
       37 GETUPVAL                         R9 1
       38 GETTABLEKS                       R9 R9 K10 ["createElement"]
       40 GETUPVAL                         R10 2
       41 GETTABLEKS                       R10 R10 K11 ["View"]
       43 DUPTABLE                         R11 K16 [{["tag"] = "row align-x-left align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"] = -1}]
       44 DUPTABLE                         R12 K19 [{"Icon", "UGCWarningText"}]
       45 GETUPVAL                         R13 1
       46 GETTABLEKS                       R13 R13 K10 ["createElement"]
       48 GETUPVAL                         R14 2
       49 GETTABLEKS                       R14 R14 K20 ["Image"]
       51 DUPTABLE                         R15 K24 [{["tag"] = "content-system-warning", ["Image"], ["LayoutOrder"] = 1, ["Size"]}]
       52 GETUPVAL                         R16 3
       53 GETTABLEKS                       R16 R16 K25 ["WARNING_ICON"]
       55 SETTABLEKS                       R16 R15 K20 ["Image"]
       57 GETIMPORT                        R16 K28 [UDim2.fromOffset]
       59 LOADN                            R17 22
       60 LOADN                            R18 22
       61 CALL                             R16 2 1
       62 SETTABLEKS                       R16 R15 K23 ["Size"]
       64 CALL                             R13 2 1
       65 SETTABLEKS                       R13 R12 K17 ["Icon"]
       67 GETUPVAL                         R13 1
       68 GETTABLEKS                       R13 R13 K10 ["createElement"]
       70 GETUPVAL                         R14 2
       71 GETTABLEKS                       R14 R14 K29 ["Text"]
       73 DUPTABLE                         R15 K32 [{["tag"] = "size-full-0 auto-y text-body-small text-align-x-left content-system-warning", ["LayoutOrder"] = 2, ["Text"]}]
       74 SETTABLEKS                       R5 R15 K29 ["Text"]
       76 CALL                             R13 2 1
       77 SETTABLEKS                       R13 R12 K18 ["UGCWarningText"]
       79 CALL                             R9 3 -1
       80 FASTCALL                         TABLE_INSERT ; [+2]
       81 GETIMPORT                        R7 K35 [table.insert]
       83 CALL                             R7 -1 0
       84 MOVE                             R7 R4
       85 LOADNIL                          R8
       86 LOADNIL                          R9
       87 FORGPREP                         R7
       88 GETTABLEKS                       R14 R3 K36 ["validationStyles"]
       90 GETTABLEKS                       R15 R11 K37 ["type"]
       92 GETTABLE                         R13 R14 R15
       93 FASTCALL2K                       ASSERT R13 K38 ; [+4]
       95 LOADK                            R14 K38 ["No validation style for validation result type"]
       96 GETIMPORT                        R12 K40 [assert]
       98 CALL                             R12 2 1
       99 LOADNIL                          R13
      100 GETTABLEKS                       R14 R1 K41 ["isAnimationBundleType"]
      102 JUMPIFNOT                        R14 ; [+2]
      103 LOADNIL                          R13
      104 JUMP                             ; [+45]
      105 GETUPVAL                         R14 4
      106 GETTABLEKS                       R14 R14 K42 ["AssetTypeRequiresFolderForUpload"]
      108 GETTABLEKS                       R15 R11 K43 ["assetType"]
      110 CALL                             R14 1 1
      111 JUMPIFNOT                        R14 ; [+9]
      112 GETTABLEKS                       R14 R11 K44 ["instance"]
      114 JUMPIFNOT                        R14 ; [+4]
      115 GETUPVAL                         R14 5
      116 GETTABLEKS                       R15 R11 K44 ["instance"]
      118 CALL                             R14 1 1
      119 MOVE                             R13 R14
      120 JUMP                             ; [+29]
      121 GETTABLEKS                       R14 R11 K44 ["instance"]
      123 JUMPIFNOT                        R14 ; [+25]
      124 GETTABLEKS                       R15 R11 K44 ["instance"]
      126 GETIMPORT                        R16 K47 [Instance.new]
      128 LOADK                            R17 K48 ["Model"]
      129 CALL                             R16 1 1
      130 MOVE                             R14 R16
      131 NAMECALL                         R16 R15 K49 ["Clone"]
      133 CALL                             R16 1 1
      134 MOVE                             R17 R16
      135 LOADK                            R20 K50 ["BasePart"]
      136 NAMECALL                         R18 R17 K51 ["IsA"]
      138 CALL                             R18 2 1
      139 JUMPIF                           R18 ; [+5]
      140 LOADK                            R20 K50 ["BasePart"]
      141 NAMECALL                         R18 R16 K52 ["FindFirstChildWhichIsA"]
      143 CALL                             R18 2 1
      144 MOVE                             R17 R18
      145 SETTABLEKS                       R17 R14 K53 ["PrimaryPart"]
      147 SETTABLEKS                       R14 R16 K54 ["Parent"]
      149 MOVE                             R13 R14
      150 GETTABLEKS                       R15 R11 K43 ["assetType"]
      152 JUMPIFNOTEQKNIL                  R15 ; [+25]
      154 GETTABLEKS                       R15 R1 K9 ["isUGCBodyBundleType"]
      156 JUMPIFNOT                        R15 ; [+6]
      157 LOADK                            R16 K6 ["AssetConfig"]
      158 LOADK                            R17 K55 ["ValidationFullBody"]
      159 NAMECALL                         R14 R2 K8 ["getText"]
      161 CALL                             R14 3 1
      162 JUMP                             ; [+28]
      163 GETTABLEKS                       R15 R1 K41 ["isAnimationBundleType"]
      165 JUMPIFNOT                        R15 ; [+6]
      166 LOADK                            R16 K6 ["AssetConfig"]
      167 LOADK                            R17 K56 ["UGCAvatarAnimationsBundleName"]
      168 NAMECALL                         R14 R2 K8 ["getText"]
      170 CALL                             R14 3 1
      171 JUMP                             ; [+19]
      172 LOADK                            R16 K6 ["AssetConfig"]
      173 LOADK                            R17 K57 ["ValidationShoePair"]
      174 NAMECALL                         R14 R2 K8 ["getText"]
      176 CALL                             R14 3 1
      177 JUMP                             ; [+13]
      178 GETUPVAL                         R16 6
      179 GETTABLEKS                       R17 R1 K1 ["Localization"]
      181 CALL                             R16 1 1
      182 GETTABLEKS                       R17 R11 K43 ["assetType"]
      184 GETTABLE                         R15 R16 R17
      185 FASTCALL2K                       ASSERT R15 K58 ; [+4]
      187 LOADK                            R16 K58 ["Couldn't find localized text for asset type"]
      188 GETIMPORT                        R14 K40 [assert]
      190 CALL                             R14 2 1
      191 GETTABLEKS                       R16 R11 K37 ["type"]
      193 GETUPVAL                         R17 7
      194 GETTABLEKS                       R17 R17 K59 ["success"]
      196 JUMPIFNOTEQ                      R16 R17 ; [+7]
      198 LOADK                            R17 K6 ["AssetConfig"]
      199 LOADK                            R18 K60 ["ValidationSuccess"]
      200 NAMECALL                         R15 R2 K8 ["getText"]
      202 CALL                             R15 3 1
      203 JUMP                             ; [+48]
      204 GETTABLEKS                       R16 R11 K37 ["type"]
      206 GETUPVAL                         R17 7
      207 GETTABLEKS                       R17 R17 K61 ["pending"]
      209 JUMPIFNOTEQ                      R16 R17 ; [+7]
      211 LOADK                            R17 K6 ["AssetConfig"]
      212 LOADK                            R18 K62 ["ValidatingInProgress"]
      213 NAMECALL                         R15 R2 K8 ["getText"]
      215 CALL                             R15 3 1
      216 JUMP                             ; [+35]
      217 GETTABLEKS                       R16 R11 K37 ["type"]
      219 GETUPVAL                         R17 7
      220 GETTABLEKS                       R17 R17 K63 ["error"]
      222 JUMPIFNOTEQ                      R16 R17 ; [+20]
      224 LOADK                            R17 K6 ["AssetConfig"]
      225 GETTABLEKS                       R20 R11 K64 ["errors"]
      227 LENGTH                           R19 R20
      228 JUMPIFNOTEQKN                    R19 K22 [1] ; [+3]
      230 LOADK                            R18 K65 ["ValidationErrorSingular"]
      231 JUMP                             ; [+1]
      232 LOADK                            R18 K66 ["ValidationErrorPlural"]
      233 DUPTABLE                         R19 K68 [{"errorCount"}]
      234 GETTABLEKS                       R21 R11 K64 ["errors"]
      236 LENGTH                           R20 R21
      237 SETTABLEKS                       R20 R19 K67 ["errorCount"]
      239 NAMECALL                         R15 R2 K8 ["getText"]
      241 CALL                             R15 4 1
      242 JUMP                             ; [+9]
      243 GETIMPORT                        R15 K69 [error]
      245 LOADK                            R16 K70 ["Unknown validation result type \"%*\""]
      246 GETTABLEKS                       R18 R11 K37 ["type"]
      248 NAMECALL                         R16 R16 K71 ["format"]
      250 CALL                             R16 2 1
      251 CALL                             R15 1 1
      252 LOADNIL                          R16
      253 GETTABLEKS                       R17 R1 K41 ["isAnimationBundleType"]
      255 JUMPIFNOT                        R17 ; [+17]
      256 GETTABLEKS                       R17 R11 K43 ["assetType"]
      258 JUMPIFEQKNIL                     R17 ; [+9]
      260 GETUPVAL                         R18 8
      261 GETTABLEKS                       R18 R18 K72 ["getAvatarAnimationPartThumbnailUri"]
      263 GETTABLEKS                       R19 R17 K73 ["Name"]
      265 CALL                             R18 1 1
      266 MOVE                             R16 R18
      267 JUMP                             ; [+5]
      268 GETUPVAL                         R18 8
      269 GETTABLEKS                       R18 R18 K74 ["getAvatarAnimationsBundleThumbnailUri"]
      271 CALL                             R18 0 1
      272 MOVE                             R16 R18
      273 LOADB                            R17 0
      274 GETTABLEKS                       R18 R11 K44 ["instance"]
      276 JUMPIFEQKNIL                     R18 ; [+10]
      278 LOADB                            R17 0
      279 JUMPIFEQKNIL                     R13 ; [+7]
      281 GETTABLEKS                       R18 R13 K53 ["PrimaryPart"]
      283 JUMPIFNOTEQKNIL                  R18 ; [+2]
      285 LOADB                            R17 0 +1
      286 LOADB                            R17 1
      287 MOVE                             R19 R6
      288 GETUPVAL                         R20 1
      289 GETTABLEKS                       R20 R20 K10 ["createElement"]
      291 GETUPVAL                         R21 9
      292 DUPTABLE                         R22 K91 [{"LayoutOrder", "previewBackgroundColor", "previewSize", "placeholderIconColor", "nameMinWidth", "validationIconSize", "assetDisplayName", "validationStatusImage", "iconColor", "textColor", "validationMessage", "isValidationError", "onClickError", "model", "hasRenderablePreview", "focusDirection", "previewImage"}]
      293 SETTABLEKS                       R10 R22 K14 ["LayoutOrder"]
      295 GETTABLEKS                       R23 R3 K75 ["previewBackgroundColor"]
      297 SETTABLEKS                       R23 R22 K75 ["previewBackgroundColor"]
      299 GETTABLEKS                       R23 R3 K76 ["previewSize"]
      301 SETTABLEKS                       R23 R22 K76 ["previewSize"]
      303 GETTABLEKS                       R23 R3 K77 ["placeholderIconColor"]
      305 SETTABLEKS                       R23 R22 K77 ["placeholderIconColor"]
      307 GETTABLEKS                       R23 R3 K78 ["nameMinWidth"]
      309 SETTABLEKS                       R23 R22 K78 ["nameMinWidth"]
      311 GETTABLEKS                       R23 R3 K79 ["validationIconSize"]
      313 SETTABLEKS                       R23 R22 K79 ["validationIconSize"]
      315 GETTABLEKS                       R24 R11 K92 ["required"]
      317 JUMPIFNOT                        R24 ; [+4]
      318 MOVE                             R24 R14
      319 LOADK                            R25 K93 ["*"]
      320 CONCAT                           R23 R24 R25
      321 JUMP                             ; [+1]
      322 MOVE                             R23 R14
      323 SETTABLEKS                       R23 R22 K80 ["assetDisplayName"]
      325 GETUPVAL                         R25 3
      326 GETTABLEKS                       R25 R25 K94 ["UGCValidationStatus"]
      328 GETTABLEKS                       R26 R11 K37 ["type"]
      330 GETTABLE                         R24 R25 R26
      331 FASTCALL2K                       ASSERT R24 K95 ; [+4]
      333 LOADK                            R25 K95 ["No icon for validation result type"]
      334 GETIMPORT                        R23 K40 [assert]
      336 CALL                             R23 2 1
      337 SETTABLEKS                       R23 R22 K81 ["validationStatusImage"]
      339 GETTABLEKS                       R23 R12 K82 ["iconColor"]
      341 SETTABLEKS                       R23 R22 K82 ["iconColor"]
      343 GETTABLEKS                       R23 R12 K83 ["textColor"]
      345 SETTABLEKS                       R23 R22 K83 ["textColor"]
      347 SETTABLEKS                       R15 R22 K84 ["validationMessage"]
      349 GETTABLEKS                       R24 R11 K37 ["type"]
      351 GETUPVAL                         R25 7
      352 GETTABLEKS                       R25 R25 K63 ["error"]
      354 JUMPIFEQ                         R24 R25 ; [+2]
      356 LOADB                            R23 0 +1
      357 LOADB                            R23 1
      358 SETTABLEKS                       R23 R22 K85 ["isValidationError"]
      360 GETTABLEKS                       R23 R1 K86 ["onClickError"]
      362 SETTABLEKS                       R23 R22 K86 ["onClickError"]
      364 SETTABLEKS                       R13 R22 K87 ["model"]
      366 SETTABLEKS                       R17 R22 K88 ["hasRenderablePreview"]
      368 JUMPIFNOT                        R17 ; [+8]
      369 JUMPIFNOT                        R13 ; [+7]
      370 GETTABLEKS                       R23 R13 K53 ["PrimaryPart"]
      372 GETTABLEKS                       R23 R23 K96 ["CFrame"]
      374 GETTABLEKS                       R23 R23 K97 ["LookVector"]
      376 JUMP                             ; [+1]
      377 LOADNIL                          R23
      378 SETTABLEKS                       R23 R22 K89 ["focusDirection"]
      380 SETTABLEKS                       R16 R22 K90 ["previewImage"]
      382 CALL                             R20 2 -1
      383 FASTCALL                         TABLE_INSERT ; [+2]
      384 GETIMPORT                        R18 K35 [table.insert]
      386 CALL                             R18 -1 0
      387 FORGLOOP                         R7 2 ; [-300]
      389 GETUPVAL                         R7 1
      390 GETTABLEKS                       R7 R7 K10 ["createElement"]
      392 GETUPVAL                         R8 2
      393 GETTABLEKS                       R8 R8 K11 ["View"]
      395 DUPTABLE                         R9 K99 [{["tag"] = "col align-x-left align-y-top gap-xlarge size-full-0 auto-y", ["LayoutOrder"]}]
      396 GETTABLEKS                       R10 R1 K14 ["LayoutOrder"]
      398 SETTABLEKS                       R10 R9 K14 ["LayoutOrder"]
      400 MOVE                             R10 R6
      401 CALL                             R7 3 -1
      402 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Roact"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Localization"]
       34 GETTABLEKS                       R5 R5 K12 ["getLocalizedAssetTextMap"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R0 K10 ["Src"]
       39 GETTABLEKS                       R5 R5 K13 ["Util"]
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R5 K14 ["Images"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K5 [require]
       48 GETTABLEKS                       R8 R5 K15 ["AssetConfigUtil"]
       50 CALL                             R7 1 1
       51 GETIMPORT                        R8 K5 [require]
       53 GETTABLEKS                       R9 R5 K16 ["Analytics"]
       55 GETTABLEKS                       R9 R9 K16 ["Analytics"]
       57 CALL                             R8 1 1
       58 GETIMPORT                        R9 K5 [require]
       60 GETTABLEKS                       R10 R5 K17 ["AssetConfigConstants"]
       62 CALL                             R9 1 1
       63 GETIMPORT                        R10 K5 [require]
       65 GETTABLEKS                       R11 R5 K18 ["fixUpPreValidation"]
       67 CALL                             R10 1 1
       68 GETIMPORT                        R11 K5 [require]
       70 GETTABLEKS                       R12 R5 K19 ["ThumbnailSkinColor"]
       72 CALL                             R11 1 1
       73 GETIMPORT                        R12 K5 [require]
       75 GETTABLEKS                       R13 R5 K20 ["DebugFlags"]
       77 CALL                             R12 1 1
       78 GETTABLEKS                       R13 R0 K6 ["Packages"]
       80 GETIMPORT                        R14 K5 [require]
       82 GETTABLEKS                       R15 R13 K21 ["Cryo"]
       84 CALL                             R14 1 1
       85 GETIMPORT                        R15 K5 [require]
       87 GETTABLEKS                       R16 R13 K22 ["Foundation"]
       89 CALL                             R15 1 1
       90 GETIMPORT                        R16 K5 [require]
       92 GETTABLEKS                       R17 R13 K23 ["UGCValidation"]
       94 CALL                             R16 1 1
       95 GETIMPORT                        R17 K25 [game]
       97 LOADK                            R19 K26 ["ToolboxFixUGCBundleValidationCryoThingy1"]
       98 LOADB                            R20 0
       99 NAMECALL                         R17 R17 K27 ["DefineFastFlag"]
      101 CALL                             R17 3 1
      102 GETIMPORT                        R18 K25 [game]
      104 LOADK                            R20 K28 ["DisableSubmitButtonForValidationInInit"]
      105 LOADB                            R21 0
      106 NAMECALL                         R18 R18 K27 ["DefineFastFlag"]
      108 CALL                             R18 3 1
      109 GETIMPORT                        R19 K5 [require]
      111 GETTABLEKS                       R20 R5 K29 ["SharedFlags"]
      113 GETTABLEKS                       R20 R20 K30 ["getFFlagEnableUGCBundleUploadBodyScale"]
      115 CALL                             R19 1 1
      116 GETIMPORT                        R20 K5 [require]
      118 GETTABLEKS                       R21 R5 K31 ["AvatarAnimationStudioToolboxTextures"]
      120 CALL                             R20 1 1
      121 GETIMPORT                        R21 K5 [require]
      123 GETTABLEKS                       R22 R0 K10 ["Src"]
      125 GETTABLEKS                       R22 R22 K32 ["Flags"]
      127 GETTABLEKS                       R22 R22 K33 ["getFFlagBundleBypassValidation"]
      129 CALL                             R21 1 1
      130 GETIMPORT                        R22 K5 [require]
      132 GETTABLEKS                       R23 R0 K10 ["Src"]
      134 GETTABLEKS                       R23 R23 K32 ["Flags"]
      136 GETTABLEKS                       R23 R23 K34 ["getFFlagAQMBypassBundleValidation"]
      138 CALL                             R22 1 1
      139 GETIMPORT                        R23 K5 [require]
      141 GETTABLEKS                       R24 R0 K10 ["Src"]
      143 GETTABLEKS                       R24 R24 K32 ["Flags"]
      145 GETTABLEKS                       R24 R24 K35 ["getFStringBundlesToBypassValidation"]
      147 CALL                             R23 1 1
      148 GETIMPORT                        R24 K5 [require]
      150 GETTABLEKS                       R25 R0 K10 ["Src"]
      152 GETTABLEKS                       R25 R25 K32 ["Flags"]
      154 GETTABLEKS                       R25 R25 K36 ["getToolboxUGCValidationViaAQSEnabled"]
      156 CALL                             R24 1 1
      157 GETIMPORT                        R25 K5 [require]
      159 GETTABLEKS                       R26 R0 K10 ["Src"]
      161 GETTABLEKS                       R26 R26 K32 ["Flags"]
      163 GETTABLEKS                       R26 R26 K37 ["getFFlagToolboxThumbnailSkinColor"]
      165 CALL                             R25 1 1
      166 GETIMPORT                        R26 K5 [require]
      168 GETTABLEKS                       R27 R0 K10 ["Src"]
      170 GETTABLEKS                       R27 R27 K32 ["Flags"]
      172 GETTABLEKS                       R27 R27 K38 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      174 CALL                             R26 1 1
      175 GETIMPORT                        R27 K5 [require]
      177 GETTABLEKS                       R28 R0 K10 ["Src"]
      179 GETTABLEKS                       R28 R28 K32 ["Flags"]
      181 GETTABLEKS                       R28 R28 K39 ["getFFlagToolboxShowUGCValidationServiceError"]
      183 CALL                             R27 1 1
      184 GETIMPORT                        R28 K5 [require]
      186 GETTABLEKS                       R29 R5 K40 ["Services"]
      188 CALL                             R28 1 1
      189 GETTABLEKS                       R28 R28 K41 ["GetService"]
      191 LOADK                            R29 K42 ["AssetQualityService"]
      192 CALL                             R28 1 1
      193 GETIMPORT                        R29 K5 [require]
      195 GETTABLEKS                       R30 R5 K43 ["fetchUGCValidationFromService"]
      197 CALL                             R29 1 1
      198 GETIMPORT                        R30 K5 [require]
      200 GETTABLEKS                       R31 R5 K44 ["AvatarAnimationBundleUtil"]
      202 CALL                             R30 1 1
      203 GETTABLEKS                       R31 R1 K45 ["ContextServices"]
      205 GETTABLEKS                       R32 R31 K46 ["withContext"]
      207 GETTABLEKS                       R33 R0 K10 ["Src"]
      209 GETTABLEKS                       R33 R33 K47 ["Components"]
      211 GETTABLEKS                       R33 R33 K48 ["AssetConfiguration"]
      213 GETIMPORT                        R34 K5 [require]
      215 GETTABLEKS                       R35 R33 K49 ["BundleValidationRow"]
      217 CALL                             R34 1 1
      218 GETIMPORT                        R35 K5 [require]
      220 GETTABLEKS                       R36 R33 K50 ["ValidationStatus"]
      222 CALL                             R35 1 1
      223 GETIMPORT                        R36 K5 [require]
      225 GETTABLEKS                       R37 R5 K29 ["SharedFlags"]
      227 GETTABLEKS                       R37 R37 K51 ["getFFlagEnableUGCUploadFlowAnalytics"]
      229 CALL                             R36 1 1
      230 DUPCLOSURE                       R37 K52 [PROTO_0]
      231 DUPCLOSURE                       R38 K53 [PROTO_1]
      232 GETTABLEKS                       R39 R2 K54 ["PureComponent"]
      234 LOADK                            R41 K55 ["UGCBundleValidation"]
      235 NAMECALL                         R39 R39 K56 ["extend"]
      237 CALL                             R39 2 1
      238 DUPCLOSURE                       R40 K57 [PROTO_2]
      239 CAPTURE                          VAL R21
      240 CAPTURE                          VAL R23
      241 DUPCLOSURE                       R41 K58 [PROTO_5]
      242 CAPTURE                          VAL R36
      243 CAPTURE                          VAL R7
      244 CAPTURE                          VAL R12
      245 CAPTURE                          VAL R9
      246 CAPTURE                          VAL R8
      247 CAPTURE                          VAL R18
      248 SETTABLEKS                       R41 R39 K59 ["init"]
      250 DUPCLOSURE                       R41 K60 [PROTO_6]
      251 CAPTURE                          VAL R24
      252 SETTABLEKS                       R41 R39 K61 ["cancelValidationTasks"]
      254 DUPCLOSURE                       R41 K62 [PROTO_16]
      255 CAPTURE                          VAL R36
      256 CAPTURE                          VAL R7
      257 CAPTURE                          VAL R8
      258 CAPTURE                          VAL R9
      259 CAPTURE                          VAL R21
      260 CAPTURE                          VAL R40
      261 CAPTURE                          VAL R22
      262 CAPTURE                          VAL R26
      263 CAPTURE                          VAL R28
      264 CAPTURE                          VAL R4
      265 CAPTURE                          VAL R35
      266 CAPTURE                          VAL R16
      267 CAPTURE                          VAL R30
      268 CAPTURE                          VAL R24
      269 CAPTURE                          VAL R29
      270 CAPTURE                          VAL R27
      271 CAPTURE                          VAL R14
      272 CAPTURE                          VAL R17
      273 CAPTURE                          VAL R25
      274 CAPTURE                          VAL R11
      275 SETTABLEKS                       R41 R39 K63 ["startUGCBundleValidation"]
      277 DUPCLOSURE                       R41 K64 [PROTO_17]
      278 CAPTURE                          VAL R7
      279 CAPTURE                          VAL R9
      280 SETTABLEKS                       R41 R39 K65 ["didUpdate"]
      282 DUPCLOSURE                       R41 K66 [PROTO_18]
      283 SETTABLEKS                       R41 R39 K67 ["willUnmount"]
      285 DUPCLOSURE                       R41 K68 [PROTO_19]
      286 CAPTURE                          VAL R14
      287 CAPTURE                          VAL R3
      288 CAPTURE                          VAL R15
      289 CAPTURE                          VAL R6
      290 CAPTURE                          VAL R7
      291 CAPTURE                          VAL R37
      292 CAPTURE                          VAL R4
      293 CAPTURE                          VAL R35
      294 CAPTURE                          VAL R20
      295 CAPTURE                          VAL R34
      296 SETTABLEKS                       R41 R39 K69 ["render"]
      298 MOVE                             R41 R32
      299 DUPTABLE                         R42 K71 [{"Localization", "Stylizer"}]
      300 GETTABLEKS                       R43 R31 K11 ["Localization"]
      302 SETTABLEKS                       R43 R42 K11 ["Localization"]
      304 GETTABLEKS                       R43 R31 K70 ["Stylizer"]
      306 SETTABLEKS                       R43 R42 K70 ["Stylizer"]
      308 CALL                             R41 1 1
      309 MOVE                             R42 R39
      310 CALL                             R41 1 1
      311 MOVE                             R39 R41
      312 RETURN                           R39 1
