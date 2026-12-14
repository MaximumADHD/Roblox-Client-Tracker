PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 RETURN                           R0 0

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 RETURN                           R0 0

PROTO_6:
        0 RETURN                           R0 0

PROTO_7:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 MOVE                             R2 R0
        3 RETURN                           R2 1
        4 MOVE                             R2 R1
        5 RETURN                           R2 1

PROTO_8:
        0 DUPTABLE                         R1 K4 [{"EnableCaging", "EnableR15Split", "EnableFACSShim", "EnableImproveFacialCaging"}]
        1 GETIMPORT                        R3 K7 [table.find]
        3 MOVE                             R4 R0
        4 LOADK                            R5 K8 ["Caging"]
        5 CALL                             R3 2 1
        6 JUMPIFNOTEQKNIL                  R3 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 SETTABLEKS                       R2 R1 K0 ["EnableCaging"]
       12 GETIMPORT                        R3 K7 [table.find]
       14 MOVE                             R4 R0
       15 LOADK                            R5 K9 ["R15Split"]
       16 CALL                             R3 2 1
       17 JUMPIFNOTEQKNIL                  R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 SETTABLEKS                       R2 R1 K1 ["EnableR15Split"]
       23 GETIMPORT                        R3 K7 [table.find]
       25 MOVE                             R4 R0
       26 LOADK                            R5 K10 ["FACSShim"]
       27 CALL                             R3 2 1
       28 JUMPIFNOTEQKNIL                  R3 ; [+2]
       30 LOADB                            R2 0 +1
       31 LOADB                            R2 1
       32 SETTABLEKS                       R2 R1 K2 ["EnableFACSShim"]
       34 GETIMPORT                        R3 K7 [table.find]
       36 MOVE                             R4 R0
       37 LOADK                            R5 K11 ["ImproveFacialCaging"]
       38 CALL                             R3 2 1
       39 JUMPIFNOTEQKNIL                  R3 ; [+2]
       41 LOADB                            R2 0 +1
       42 LOADB                            R2 1
       43 SETTABLEKS                       R2 R1 K3 ["EnableImproveFacialCaging"]
       45 RETURN                           R1 1

PROTO_9:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADB                            R1 0
        3 RETURN                           R1 1
        4 GETTABLEKS                       R3 R0 K0 ["Layered"]
        6 GETTABLEKS                       R4 R0 K1 ["EyeLayered"]
        8 ADD                              R2 R3 R4
        9 GETTABLEKS                       R3 R0 K2 ["Rigid"]
       11 ADD                              R1 R2 R3
       12 LOADB                            R2 0
       13 GETTABLEKS                       R3 R0 K3 ["Body"]
       15 JUMPIFNOTEQKN                    R3 K4 [0] ; [+6]
       17 LOADN                            R3 0
       18 JUMPIFLT                         R3 R1 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 RETURN                           R2 1

PROTO_10:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+1]
        2 GETUPVAL                         R2 0
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K0 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
        6 JUMPIFNOT                        R4 ; [+11]
        7 GETTABLEKS                       R4 R2 K1 ["nonHumanoidRigging"]
        9 GETUPVAL                         R5 2
       10 GETTABLEKS                       R5 R5 K1 ["nonHumanoidRigging"]
       12 JUMPIFEQKNIL                     R4 ; [+3]
       14 MOVE                             R3 R4
       15 JUMP                             ; [+3]
       16 MOVE                             R3 R5
       17 JUMP                             ; [+1]
       18 LOADNIL                          R3
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K2 ["FFlagAssistantAvatarAutoSetupModular"]
       22 JUMPIFNOT                        R4 ; [+69]
       23 GETTABLEKS                       R5 R2 K3 ["r15Plus"]
       25 GETUPVAL                         R6 2
       26 GETTABLEKS                       R6 R6 K3 ["r15Plus"]
       28 JUMPIFEQKNIL                     R5 ; [+3]
       30 MOVE                             R4 R5
       31 JUMP                             ; [+1]
       32 MOVE                             R4 R6
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K4 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       36 JUMPIFNOT                        R5 ; [+23]
       37 JUMPIFNOTEQKNIL                  R1 ; [+3]
       39 LOADB                            R6 0
       40 JUMP                             ; [+18]
       41 GETTABLEKS                       R9 R1 K5 ["Layered"]
       43 GETTABLEKS                       R10 R1 K6 ["EyeLayered"]
       45 ADD                              R8 R9 R10
       46 GETTABLEKS                       R9 R1 K7 ["Rigid"]
       48 ADD                              R7 R8 R9
       49 LOADB                            R6 0
       50 GETTABLEKS                       R8 R1 K8 ["Body"]
       52 JUMPIFNOTEQKN                    R8 K9 [0] ; [+6]
       54 LOADN                            R8 0
       55 JUMPIFLT                         R8 R7 ; [+2]
       57 LOADB                            R6 0 +1
       58 LOADB                            R6 1
       59 NOT                              R5 R6
       60 JUMPIFNOT                        R5 ; [+3]
       61 GETTABLEKS                       R6 R2 K10 ["stages"]
       63 JUMP                             ; [+1]
       64 LOADNIL                          R6
       65 JUMPIFEQKNIL                     R6 ; [+5]
       67 GETUPVAL                         R7 3
       68 MOVE                             R8 R6
       69 CALL                             R7 1 1
       70 JUMP                             ; [+1]
       71 LOADNIL                          R7
       72 GETTABLEKS                       R8 R2 K11 ["setupType"]
       74 JUMPIFNOTEQKS                    R8 K12 ["Development"] ; [+9]
       76 DUPTABLE                         R8 K17 [{["SetupType"] = "Development", ["R15Plus"], ["NonHumanoidRigging"], ["PipelineStageSelect"]}]
       77 SETTABLEKS                       R4 R8 K14 ["R15Plus"]
       79 SETTABLEKS                       R3 R8 K15 ["NonHumanoidRigging"]
       81 SETTABLEKS                       R7 R8 K16 ["PipelineStageSelect"]
       83 RETURN                           R8 1
       84 DUPTABLE                         R8 K19 [{["SetupType"] = "Platform", ["R15Plus"], ["NonHumanoidRigging"], ["PipelineStageSelect"]}]
       85 SETTABLEKS                       R4 R8 K14 ["R15Plus"]
       87 SETTABLEKS                       R3 R8 K15 ["NonHumanoidRigging"]
       89 SETTABLEKS                       R7 R8 K16 ["PipelineStageSelect"]
       91 RETURN                           R8 1
       92 GETTABLEKS                       R5 R2 K20 ["alignFrontAngle"]
       94 GETUPVAL                         R6 2
       95 GETTABLEKS                       R6 R6 K20 ["alignFrontAngle"]
       97 JUMPIFEQKNIL                     R5 ; [+3]
       99 MOVE                             R4 R5
      100 JUMP                             ; [+1]
      101 MOVE                             R4 R6
      102 GETTABLEKS                       R6 R2 K3 ["r15Plus"]
      104 GETUPVAL                         R7 2
      105 GETTABLEKS                       R7 R7 K3 ["r15Plus"]
      107 JUMPIFEQKNIL                     R6 ; [+3]
      109 MOVE                             R5 R6
      110 JUMP                             ; [+1]
      111 MOVE                             R5 R7
      112 GETTABLEKS                       R7 R2 K21 ["decalToDynamicHead"]
      114 GETUPVAL                         R8 2
      115 GETTABLEKS                       R8 R8 K21 ["decalToDynamicHead"]
      117 JUMPIFEQKNIL                     R7 ; [+3]
      119 MOVE                             R6 R7
      120 JUMP                             ; [+1]
      121 MOVE                             R6 R8
      122 GETTABLEKS                       R8 R2 K22 ["enableAdditionalHeadProcessing"]
      124 GETUPVAL                         R9 2
      125 GETTABLEKS                       R9 R9 K22 ["enableAdditionalHeadProcessing"]
      127 JUMPIFEQKNIL                     R8 ; [+3]
      129 MOVE                             R7 R8
      130 JUMP                             ; [+1]
      131 MOVE                             R7 R9
      132 GETTABLEKS                       R8 R2 K11 ["setupType"]
      134 JUMPIFNOTEQKS                    R8 K12 ["Development"] ; [+29]
      136 DUPTABLE                         R8 K29 [{["SetupType"] = "Development", ["AlignFrontAngle"], ["R15Plus"], ["ClothingOnly"] = False, ["EnableAdditionalHeadProcessing"], ["DecalToDynamicHead"], ["NonHumanoidRigging"], ["DecimationOptions"]}]
      137 SETTABLEKS                       R4 R8 K23 ["AlignFrontAngle"]
      139 SETTABLEKS                       R5 R8 K14 ["R15Plus"]
      141 SETTABLEKS                       R7 R8 K26 ["EnableAdditionalHeadProcessing"]
      143 SETTABLEKS                       R6 R8 K27 ["DecalToDynamicHead"]
      145 SETTABLEKS                       R3 R8 K15 ["NonHumanoidRigging"]
      147 GETTABLEKS                       R11 R2 K30 ["reduceTriangles"]
      149 GETUPVAL                         R12 2
      150 GETTABLEKS                       R12 R12 K30 ["reduceTriangles"]
      152 JUMPIFEQKNIL                     R11 ; [+3]
      154 MOVE                             R10 R11
      155 JUMP                             ; [+1]
      156 MOVE                             R10 R12
      157 JUMPIFNOT                        R10 ; [+2]
      158 LOADK                            R9 K31 ["EverythingEnabled"]
      159 JUMP                             ; [+1]
      160 LOADK                            R9 K32 ["Unspecified"]
      161 SETTABLEKS                       R9 R8 K28 ["DecimationOptions"]
      163 RETURN                           R8 1
      164 DUPTABLE                         R8 K34 [{["SetupType"] = "Platform", ["AlignFrontAngle"], ["R15Plus"], ["ClothingOnly"] = False, ["EnableAdditionalHeadProcessing"], ["DecalToDynamicHead"], ["NonHumanoidRigging"], ["shouldCreateTemplateBody"] = False}]
      165 SETTABLEKS                       R4 R8 K23 ["AlignFrontAngle"]
      167 SETTABLEKS                       R5 R8 K14 ["R15Plus"]
      169 SETTABLEKS                       R7 R8 K26 ["EnableAdditionalHeadProcessing"]
      171 SETTABLEKS                       R6 R8 K27 ["DecalToDynamicHead"]
      173 SETTABLEKS                       R3 R8 K15 ["NonHumanoidRigging"]
      175 RETURN                           R8 1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["jobId"]
        2 JUMPIFEQKNIL                     R1 ; [+17]
        4 GETTABLEKS                       R1 R0 K0 ["jobId"]
        6 JUMPIFEQKS                       R1 K1 [""] ; [+13]
        8 GETUPVAL                         R1 0
        9 JUMPIFNOTEQKS                    R1 K1 [""] ; [+10]
       11 GETTABLEKS                       R1 R0 K0 ["jobId"]
       13 SETUPVAL                         R1 0
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K2 ["onJobInitialized"]
       17 GETUPVAL                         R2 2
       18 GETUPVAL                         R3 0
       19 CALL                             R1 2 0
       20 GETUPVAL                         R1 3
       21 MOVE                             R2 R0
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 LOADNIL                          R1
        5 SETUPVAL                         R1 0
        6 GETIMPORT                        R1 K2 [task.spawn]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 JUMPIFEQKNIL                     R1 ; [+23]
        3 GETTABLEKS                       R1 R0 K0 ["jobStatus"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["jobStatus"]
        8 JUMPIFNOTEQ                      R1 R2 ; [+16]
       10 GETTABLEKS                       R1 R0 K1 ["progressName"]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["progressName"]
       15 JUMPIFNOTEQ                      R1 R2 ; [+9]
       17 GETTABLEKS                       R1 R0 K2 ["progressPercentage"]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K2 ["progressPercentage"]
       22 JUMPIFNOTEQ                      R1 R2 ; [+2]
       24 RETURN                           R0 0
       25 SETUPVAL                         R0 0
       26 GETIMPORT                        R1 K5 [os.clock]
       28 CALL                             R1 0 1
       29 SETUPVAL                         R1 1
       30 GETTABLEKS                       R1 R0 K0 ["jobStatus"]
       32 JUMPIFEQKS                       R1 K6 ["Failed"] ; [+5]
       34 GETTABLEKS                       R1 R0 K0 ["jobStatus"]
       36 JUMPIFNOTEQKS                    R1 K7 ["Canceled"] ; [+4]
       38 GETTABLEKS                       R1 R0 K0 ["jobStatus"]
       40 SETUPVAL                         R1 2
       41 GETUPVAL                         R1 3
       42 MOVE                             R2 R0
       43 CALL                             R1 1 0
       44 GETUPVAL                         R1 2
       45 JUMPIFEQKNIL                     R1 ; [+11]
       47 GETUPVAL                         R1 4
       48 JUMPIFNOTEQKNIL                  R1 ; [+2]
       50 RETURN                           R0 0
       51 LOADNIL                          R2
       52 SETUPVAL                         R2 4
       53 GETIMPORT                        R2 K10 [task.spawn]
       55 MOVE                             R3 R1
       56 CALL                             R2 1 0
       57 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["startSerializedAutoSetupAsync"]
        5 GETUPVAL                         R1 2
        6 LOADK                            R2 K1 [""]
        7 GETUPVAL                         R3 3
        8 GETUPVAL                         R4 4
        9 GETUPVAL                         R5 5
       10 CALL                             R0 5 -1
       11 RETURN                           R0 -1
       12 GETUPVAL                         R0 1
       13 GETTABLEKS                       R0 R0 K2 ["startAutoSetupAsync"]
       15 GETUPVAL                         R1 6
       16 GETUPVAL                         R2 3
       17 GETUPVAL                         R3 4
       18 GETUPVAL                         R4 5
       19 CALL                             R0 4 -1
       20 RETURN                           R0 -1

PROTO_15:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R0 K1 [pcall]
       11 CALL                             R0 1 2
       12 JUMPIFNOT                        R0 ; [+4]
       13 DUPTABLE                         R2 K5 [{["status"] = "Succeeded", ["model"]}]
       14 SETTABLEKS                       R1 R2 K4 ["model"]
       16 JUMP                             ; [+8]
       17 DUPTABLE                         R2 K8 [{["status"] = "Failed", ["error"]}]
       18 FASTCALL1                        TOSTRING R1 ; [+3]
       19 MOVE                             R4 R1
       20 GETIMPORT                        R3 K10 [tostring]
       22 CALL                             R3 1 1
       23 SETTABLEKS                       R3 R2 K7 ["error"]
       25 SETUPVAL                         R2 7
       26 GETUPVAL                         R2 8
       27 JUMPIFNOTEQKNIL                  R2 ; [+2]
       29 RETURN                           R0 0
       30 LOADNIL                          R3
       31 SETUPVAL                         R3 8
       32 GETIMPORT                        R3 K13 [task.spawn]
       34 MOVE                             R4 R2
       35 CALL                             R3 1 0
       36 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["model"]
        2 GETTABLEKS                       R2 R0 K1 ["analytics"]
        4 JUMPIF                           R2 ; [+1]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R3 R0 K2 ["onProgress"]
        8 JUMPIF                           R3 ; [+1]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R4 R0 K3 ["onNotification"]
       12 JUMPIF                           R4 ; [+1]
       13 GETUPVAL                         R4 2
       14 MOVE                             R5 R1
       15 LOADNIL                          R6
       16 GETTABLEKS                       R7 R0 K4 ["classifications"]
       18 JUMPIFEQKNIL                     R7 ; [+15]
       20 GETUPVAL                         R7 3
       21 GETTABLEKS                       R7 R7 K5 ["prepareModel"]
       23 MOVE                             R8 R1
       24 GETTABLEKS                       R9 R0 K4 ["classifications"]
       26 CALL                             R7 2 1
       27 MOVE                             R5 R7
       28 GETUPVAL                         R7 3
       29 GETTABLEKS                       R7 R7 K6 ["countClassifications"]
       31 MOVE                             R8 R5
       32 CALL                             R7 1 1
       33 MOVE                             R6 R7
       34 GETUPVAL                         R7 4
       35 GETTABLEKS                       R8 R0 K7 ["options"]
       37 MOVE                             R9 R6
       38 CALL                             R7 2 1
       39 LOADK                            R9 K8 ["AutoSetupClientJob_"]
       40 GETUPVAL                         R10 5
       41 NAMECALL                         R10 R10 K9 ["GenerateGUID"]
       43 CALL                             R10 1 1
       44 CONCAT                           R8 R9 R10
       45 GETIMPORT                        R9 K12 [os.clock]
       47 CALL                             R9 0 1
       48 GETTABLEKS                       R10 R2 K13 ["onRequested"]
       50 MOVE                             R11 R8
       51 LOADK                            R12 K14 [""]
       52 MOVE                             R13 R6
       53 CALL                             R10 3 0
       54 GETTABLEKS                       R10 R2 K15 ["onOptions"]
       56 MOVE                             R11 R7
       57 MOVE                             R12 R8
       58 CALL                             R10 2 0
       59 GETUPVAL                         R11 6
       60 GETTABLEKS                       R11 R11 K16 ["serializeModel"]
       62 MOVE                             R12 R5
       63 FASTPCALL                        pcall 2 ; [+2]
       64 GETIMPORT                        R10 K18 [pcall]
       66 CALL                             R10 2 2
       67 JUMPIFEQ                         R5 R1 ; [+4]
       69 NAMECALL                         R12 R5 K19 ["Destroy"]
       71 CALL                             R12 1 0
       72 JUMPIF                           R10 ; [+18]
       73 GETTABLEKS                       R12 R2 K20 ["onFailure"]
       75 GETIMPORT                        R14 K12 [os.clock]
       77 CALL                             R14 0 1
       78 SUB                              R13 R14 R9
       79 LOADK                            R14 K21 ["no model uploaded"]
       80 LOADK                            R15 K14 [""]
       81 CALL                             R12 3 0
       82 GETIMPORT                        R12 K23 [error]
       84 LOADK                            R13 K24 ["AvatarAutoSetup: failed to serialize model: %*"]
       85 MOVE                             R15 R11
       86 NAMECALL                         R13 R13 K25 ["format"]
       88 CALL                             R13 2 1
       89 LOADN                            R14 0
       90 CALL                             R12 2 0
       91 GETUPVAL                         R12 6
       92 GETTABLEKS                       R12 R12 K26 ["canUseSerializedInstance"]
       94 MOVE                             R13 R11
       95 CALL                             R12 1 1
       96 LOADK                            R13 K21 ["no model uploaded"]
       97 JUMPIF                           R12 ; [+28]
       98 GETUPVAL                         R15 6
       99 GETTABLEKS                       R15 R15 K27 ["uploadModelAsync"]
      101 MOVE                             R16 R11
      102 FASTPCALL                        pcall 2 ; [+2]
      103 GETIMPORT                        R14 K18 [pcall]
      105 CALL                             R14 2 2
      106 JUMPIF                           R14 ; [+18]
      107 GETTABLEKS                       R16 R2 K20 ["onFailure"]
      109 GETIMPORT                        R18 K12 [os.clock]
      111 CALL                             R18 0 1
      112 SUB                              R17 R18 R9
      113 LOADK                            R18 K21 ["no model uploaded"]
      114 LOADK                            R19 K14 [""]
      115 CALL                             R16 3 0
      116 GETIMPORT                        R16 K23 [error]
      118 LOADK                            R17 K28 ["AvatarAutoSetup: failed to upload model: %*"]
      119 MOVE                             R19 R15
      120 NAMECALL                         R17 R17 K25 ["format"]
      122 CALL                             R17 2 1
      123 LOADN                            R18 0
      124 CALL                             R16 2 0
      125 MOVE                             R13 R15
      126 LOADK                            R14 K14 [""]
      127 NEWCLOSURE                       R15 P0
      128 CAPTURE                          REF R14
      129 CAPTURE                          VAL R2
      130 CAPTURE                          VAL R8
      131 CAPTURE                          VAL R4
      132 GETUPVAL                         R17 7
      133 GETTABLEKS                       R17 R17 K30 ["FIntAssistantAvatarAutoSetupIdleTimeoutMs"]
      135 DIVK                             R16 R17 K29 [1000]
      136 GETIMPORT                        R17 K12 [os.clock]
      138 CALL                             R17 0 1
      139 LOADNIL                          R18
      140 LOADNIL                          R19
      141 LOADNIL                          R20
      142 NEWCLOSURE                       R21 P1
      143 CAPTURE                          REF R20
      144 NEWCLOSURE                       R22 P2
      145 CAPTURE                          REF R18
      146 CAPTURE                          REF R17
      147 CAPTURE                          REF R19
      148 CAPTURE                          VAL R3
      149 CAPTURE                          REF R20
      150 DUPTABLE                         R23 K33 [{["status"] = "Running"}]
      151 GETIMPORT                        R24 K36 [task.spawn]
      153 NEWCLOSURE                       R25 P3
      154 CAPTURE                          VAL R12
      155 CAPTURE                          UPVAL U6
      156 CAPTURE                          VAL R11
      157 CAPTURE                          VAL R22
      158 CAPTURE                          VAL R15
      159 CAPTURE                          VAL R7
      160 CAPTURE                          REF R13
      161 CAPTURE                          REF R23
      162 CAPTURE                          REF R20
      163 CALL                             R24 1 0
      164 GETTABLEKS                       R24 R23 K31 ["status"]
      166 JUMPIFNOTEQKS                    R24 K32 ["Running"] ; [+24]
      168 JUMPIFNOTEQKNIL                  R19 ; [+22]
      170 GETIMPORT                        R26 K12 [os.clock]
      172 CALL                             R26 0 1
      173 SUB                              R25 R26 R17
      174 SUB                              R24 R16 R25
      175 LOADN                            R25 0
      176 JUMPIFLE                         R24 R25 ; [+14]
      178 GETIMPORT                        R25 K39 [coroutine.running]
      180 CALL                             R25 0 1
      181 MOVE                             R20 R25
      182 GETIMPORT                        R25 K41 [task.delay]
      184 MOVE                             R26 R24
      185 MOVE                             R27 R21
      186 CALL                             R25 2 0
      187 GETIMPORT                        R25 K43 [coroutine.yield]
      189 CALL                             R25 0 0
      190 JUMPBACK                         ; [-27]
      191 JUMPIFNOTEQKNIL                  R19 ; [+5]
      193 GETTABLEKS                       R24 R23 K31 ["status"]
      195 JUMPIFNOTEQKS                    R24 K32 ["Running"] ; [+41]
      197 GETUPVAL                         R24 6
      198 GETTABLEKS                       R24 R24 K44 ["cancelAutoSetup"]
      200 MOVE                             R25 R14
      201 CALL                             R24 1 0
      202 GETTABLEKS                       R24 R2 K20 ["onFailure"]
      204 GETIMPORT                        R26 K12 [os.clock]
      206 CALL                             R26 0 1
      207 SUB                              R25 R26 R9
      208 MOVE                             R26 R13
      209 LOADK                            R27 K14 [""]
      210 CALL                             R24 3 0
      211 JUMPIFEQKNIL                     R19 ; [+10]
      213 GETIMPORT                        R24 K23 [error]
      215 LOADK                            R25 K45 ["AvatarAutoSetup: engine reported %*"]
      216 MOVE                             R27 R19
      217 NAMECALL                         R25 R25 K25 ["format"]
      219 CALL                             R25 2 1
      220 LOADN                            R26 0
      221 CALL                             R24 2 0
      222 DIVK                             R26 R16 K47 [60]
      223 ADDK                             R25 R26 K46 [0.5]
      224 FASTCALL1                        MATH_FLOOR R25 ; [+2]
      225 GETIMPORT                        R24 K50 [math.floor]
      227 CALL                             R24 1 1
      228 GETIMPORT                        R25 K23 [error]
      230 LOADK                            R26 K51 ["AvatarAutoSetup: auto-setup timed out (no progress for %* min)"]
      231 MOVE                             R28 R24
      232 NAMECALL                         R26 R26 K25 ["format"]
      234 CALL                             R26 2 1
      235 LOADN                            R27 0
      236 CALL                             R25 2 0
      237 GETTABLEKS                       R24 R23 K31 ["status"]
      239 JUMPIFNOTEQKS                    R24 K52 ["Failed"] ; [+20]
      241 GETTABLEKS                       R24 R2 K20 ["onFailure"]
      243 GETIMPORT                        R26 K12 [os.clock]
      245 CALL                             R26 0 1
      246 SUB                              R25 R26 R9
      247 MOVE                             R26 R13
      248 LOADK                            R27 K14 [""]
      249 CALL                             R24 3 0
      250 GETIMPORT                        R24 K23 [error]
      252 LOADK                            R25 K53 ["AvatarAutoSetup: engine call failed: %*"]
      253 GETTABLEKS                       R27 R23 K22 ["error"]
      255 NAMECALL                         R25 R25 K25 ["format"]
      257 CALL                             R25 2 1
      258 LOADN                            R26 0
      259 CALL                             R24 2 0
      260 GETTABLEKS                       R24 R23 K0 ["model"]
      262 GETUPVAL                         R26 7
      263 GETTABLEKS                       R26 R26 K54 ["FFlagAssistantAvatarAutoSetupModular"]
      265 NOT                              R25 R26
      266 JUMPIF                           R25 ; [+6]
      267 GETTABLEKS                       R26 R24 K55 ["PrimaryPart"]
      269 JUMPIFNOTEQKNIL                  R26 ; [+2]
      271 LOADB                            R25 0 +1
      272 LOADB                            R25 1
      273 GETUPVAL                         R26 8
      274 GETTABLEKS                       R26 R26 K56 ["removeClassificationPrefixes"]
      276 MOVE                             R27 R24
      277 CALL                             R26 1 0
      278 JUMPIFNOT                        R25 ; [+6]
      279 GETUPVAL                         R26 8
      280 GETTABLEKS                       R26 R26 K57 ["addAnimateScript"]
      282 MOVE                             R27 R24
      283 CALL                             R26 1 0
      284 JUMP                             ; [+5]
      285 GETUPVAL                         R26 8
      286 GETTABLEKS                       R26 R26 K58 ["cleanStageSelectionResult"]
      288 MOVE                             R27 R24
      289 CALL                             R26 1 0
      290 GETUPVAL                         R26 9
      291 LOADK                            R28 K59 ["AvatarAutoSetup"]
      292 LOADK                            R29 K60 ["Avatar Auto Setup"]
      293 NAMECALL                         R26 R26 K61 ["TryBeginRecording"]
      295 CALL                             R26 3 1
      296 LOADK                            R27 K62 ["%*_autosetup"]
      297 GETTABLEKS                       R29 R1 K63 ["Name"]
      299 NAMECALL                         R27 R27 K25 ["format"]
      301 CALL                             R27 2 1
      302 SETTABLEKS                       R27 R24 K63 ["Name"]
      304 GETTABLEKS                       R27 R24 K64 ["Parent"]
      306 JUMPIFNOTEQKNIL                  R27 ; [+4]
      308 GETUPVAL                         R27 10
      309 SETTABLEKS                       R27 R24 K64 ["Parent"]
      311 GETUPVAL                         R27 8
      312 GETTABLEKS                       R27 R27 K65 ["setPivotOffset"]
      314 MOVE                             R28 R24
      315 CALL                             R27 1 0
      316 GETUPVAL                         R27 8
      317 GETTABLEKS                       R27 R27 K66 ["positionInWorkspace"]
      319 MOVE                             R28 R24
      320 MOVE                             R29 R1
      321 CALL                             R27 2 0
      322 JUMPIFEQKNIL                     R26 ; [+8]
      324 GETUPVAL                         R27 9
      325 MOVE                             R29 R26
      326 GETIMPORT                        R30 K70 [Enum.FinishRecordingOperation.Commit]
      328 NAMECALL                         R27 R27 K71 ["FinishRecording"]
      330 CALL                             R27 3 0
      331 GETTABLEKS                       R27 R2 K72 ["onFinish"]
      333 GETIMPORT                        R29 K12 [os.clock]
      335 CALL                             R29 0 1
      336 SUB                              R28 R29 R9
      337 MOVE                             R29 R13
      338 LOADK                            R30 K14 [""]
      339 CALL                             R27 3 0
      340 CLOSEUPVALS                      R13
      341 RETURN                           R24 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["cancelAutoSetup"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["ChangeHistoryService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["HttpService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["Workspace"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R0 K12 ["Src"]
       29 GETTABLEKS                       R5 R5 K13 ["Util"]
       31 GETTABLEKS                       R5 R5 K14 ["AvatarAutoSetup"]
       33 GETTABLEKS                       R5 R5 K15 ["ClassificationTargetUtils"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K11 [require]
       38 GETTABLEKS                       R6 R0 K12 ["Src"]
       40 GETTABLEKS                       R6 R6 K13 ["Util"]
       42 GETTABLEKS                       R6 R6 K14 ["AvatarAutoSetup"]
       44 GETTABLEKS                       R6 R6 K16 ["Engine"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K11 [require]
       49 GETTABLEKS                       R7 R0 K12 ["Src"]
       51 GETTABLEKS                       R7 R7 K17 ["Flags"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K11 [require]
       56 GETTABLEKS                       R8 R0 K12 ["Src"]
       58 GETTABLEKS                       R8 R8 K13 ["Util"]
       60 GETTABLEKS                       R8 R8 K14 ["AvatarAutoSetup"]
       62 GETTABLEKS                       R8 R8 K18 ["PostProcess"]
       64 CALL                             R7 1 1
       65 GETIMPORT                        R8 K11 [require]
       67 GETTABLEKS                       R9 R0 K12 ["Src"]
       69 GETTABLEKS                       R9 R9 K13 ["Util"]
       71 GETTABLEKS                       R9 R9 K14 ["AvatarAutoSetup"]
       73 GETTABLEKS                       R9 R9 K19 ["Types"]
       75 CALL                             R8 1 1
       76 DUPCLOSURE                       R9 K20 [PROTO_0]
       77 DUPCLOSURE                       R10 K21 [PROTO_1]
       78 GETIMPORT                        R11 K24 [table.freeze]
       80 DUPTABLE                         R12 K30 [{"onRequested", "onOptions", "onJobInitialized", "onFinish", "onFailure"}]
       81 DUPCLOSURE                       R13 K31 [PROTO_2]
       82 SETTABLEKS                       R13 R12 K25 ["onRequested"]
       84 DUPCLOSURE                       R13 K32 [PROTO_3]
       85 SETTABLEKS                       R13 R12 K26 ["onOptions"]
       87 DUPCLOSURE                       R13 K33 [PROTO_4]
       88 SETTABLEKS                       R13 R12 K27 ["onJobInitialized"]
       90 DUPCLOSURE                       R13 K34 [PROTO_5]
       91 SETTABLEKS                       R13 R12 K28 ["onFinish"]
       93 DUPCLOSURE                       R13 K35 [PROTO_6]
       94 SETTABLEKS                       R13 R12 K29 ["onFailure"]
       96 CALL                             R11 1 1
       97 NEWTABLE                         R12 2 0
       99 GETIMPORT                        R13 K24 [table.freeze]
      101 DUPTABLE                         R14 K44 [{["alignFrontAngle"] = False, ["r15Plus"] = False, ["enableAdditionalHeadProcessing"] = True, ["decalToDynamicHead"] = False, ["nonHumanoidRigging"] = False, ["reduceTriangles"] = False}]
      102 CALL                             R13 1 1
      103 DUPCLOSURE                       R14 K45 [PROTO_7]
      104 NEWTABLE                         R15 0 0
      106 DUPCLOSURE                       R16 K46 [PROTO_8]
      107 DUPCLOSURE                       R17 K47 [PROTO_9]
      108 DUPCLOSURE                       R18 K48 [PROTO_10]
      109 CAPTURE                          VAL R15
      110 CAPTURE                          VAL R6
      111 CAPTURE                          VAL R13
      112 CAPTURE                          VAL R16
      113 DUPCLOSURE                       R19 K49 [PROTO_16]
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R9
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R4
      118 CAPTURE                          VAL R18
      119 CAPTURE                          VAL R2
      120 CAPTURE                          VAL R5
      121 CAPTURE                          VAL R6
      122 CAPTURE                          VAL R7
      123 CAPTURE                          VAL R1
      124 CAPTURE                          VAL R3
      125 SETTABLEKS                       R19 R12 K50 ["autoSetupAsync"]
      127 DUPCLOSURE                       R19 K51 [PROTO_17]
      128 CAPTURE                          VAL R5
      129 SETTABLEKS                       R19 R12 K52 ["cancelAutoSetup"]
      131 RETURN                           R12 1
