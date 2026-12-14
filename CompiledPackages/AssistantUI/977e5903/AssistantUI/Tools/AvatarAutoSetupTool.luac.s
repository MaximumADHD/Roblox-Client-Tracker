PROTO_0:
        0 GETTABLEKS                       R2 R1 K0 ["selectedModelRef"]
        2 JUMPIFEQKNIL                     R2 ; [+26]
        4 GETTABLEKS                       R3 R0 K1 ["instances"]
        6 GETTABLEKS                       R3 R3 K2 ["getInstanceFromUniqueId"]
        8 GETTABLEKS                       R4 R2 K3 ["uniqueId"]
       10 CALL                             R3 1 1
       11 JUMPIFEQKNIL                     R3 ; [+6]
       13 LOADK                            R6 K4 ["Model"]
       14 NAMECALL                         R4 R3 K5 ["IsA"]
       16 CALL                             R4 2 1
       17 JUMPIF                           R4 ; [+10]
       18 GETIMPORT                        R4 K7 [error]
       20 LOADK                            R5 K8 ["could not resolve the picked Model \"%*\"; it may have been deleted."]
       21 GETTABLEKS                       R7 R2 K9 ["name"]
       23 NAMECALL                         R5 R5 K10 ["format"]
       25 CALL                             R5 2 1
       26 LOADN                            R6 0
       27 CALL                             R4 2 0
       28 RETURN                           R3 1
       29 GETTABLEKS                       R3 R1 K11 ["instance_path"]
       31 JUMPIFEQKNIL                     R3 ; [+38]
       33 JUMPIFEQKS                       R3 K12 [""] ; [+36]
       35 GETUPVAL                         R4 0
       36 GETTABLEKS                       R4 R4 K13 ["findInstanceByPath"]
       38 MOVE                             R5 R3
       39 CALL                             R4 1 1
       40 JUMPIFNOTEQKNIL                  R4 ; [+10]
       42 GETIMPORT                        R5 K7 [error]
       44 LOADK                            R6 K14 ["could not resolve instance_path \"%*\"; the Model must be under Workspace, e.g. \"Workspace.Goblin\"."]
       45 MOVE                             R8 R3
       46 NAMECALL                         R6 R6 K10 ["format"]
       48 CALL                             R6 2 1
       49 LOADN                            R7 0
       50 CALL                             R5 2 0
       51 LOADK                            R7 K4 ["Model"]
       52 NAMECALL                         R5 R4 K5 ["IsA"]
       54 CALL                             R5 2 1
       55 JUMPIF                           R5 ; [+13]
       56 GETIMPORT                        R5 K7 [error]
       58 LOADK                            R6 K15 ["requires a Model; instance_path \"%*\" resolved to a %* (\"%*\")."]
       59 MOVE                             R8 R3
       60 GETTABLEKS                       R9 R4 K16 ["ClassName"]
       62 GETTABLEKS                       R10 R4 K17 ["Name"]
       64 NAMECALL                         R6 R6 K10 ["format"]
       66 CALL                             R6 4 1
       67 LOADN                            R7 0
       68 CALL                             R5 2 0
       69 RETURN                           R4 1
       70 GETTABLEKS                       R4 R0 K18 ["selection"]
       72 GETTABLEKS                       R4 R4 K19 ["get"]
       74 CALL                             R4 0 1
       75 LENGTH                           R5 R4
       76 JUMPIFEQKN                       R5 K20 [1] ; [+10]
       78 GETIMPORT                        R5 K7 [error]
       80 LOADK                            R6 K21 ["needs either an instance_path argument or exactly one selected Model; got %* selected."]
       81 LENGTH                           R8 R4
       82 NAMECALL                         R6 R6 K10 ["format"]
       84 CALL                             R6 2 1
       85 LOADN                            R7 0
       86 CALL                             R5 2 0
       87 GETTABLEN                        R5 R4 1
       88 LOADK                            R8 K4 ["Model"]
       89 NAMECALL                         R6 R5 K5 ["IsA"]
       91 CALL                             R6 2 1
       92 JUMPIF                           R6 ; [+12]
       93 GETIMPORT                        R6 K7 [error]
       95 LOADK                            R7 K22 ["requires a Model; selected instance \"%*\" is a %*."]
       96 GETTABLEKS                       R9 R5 K17 ["Name"]
       98 GETTABLEKS                       R10 R5 K16 ["ClassName"]
      100 NAMECALL                         R7 R7 K10 ["format"]
      102 CALL                             R7 3 1
      103 LOADN                            R8 0
      104 CALL                             R6 2 0
      105 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["AvatarAutoSetupOptions"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["getText"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETTABLEKS                       R2 R0 K1 ["rig_type"]
        6 JUMPIFEQKS                       R2 K2 ["non_humanoid"] ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantAvatarAutoSetupModular"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
        7 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantAvatarAutoSetupModular"]
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
        7 JUMPIF                           R1 ; [+2]
        8 LOADNIL                          R1
        9 RETURN                           R1 1
       10 GETTABLEKS                       R1 R0 K2 ["stages"]
       12 JUMPIFEQKNIL                     R1 ; [+15]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K3 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       17 JUMPIFNOT                        R1 ; [+6]
       18 GETTABLEKS                       R2 R0 K4 ["rig_type"]
       20 JUMPIFEQKS                       R2 K5 ["non_humanoid"] ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 JUMPIFNOT                        R1 ; [+3]
       25 NEWTABLE                         R1 0 0
       27 RETURN                           R1 1
       28 GETTABLEKS                       R1 R0 K2 ["stages"]
       30 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["stage"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+3]
        8 LOADB                            R6 1
        9 RETURN                           R6 1
       10 FORGLOOP                         R1 2 ; [-7]
       12 LOADB                            R1 0
       13 RETURN                           R1 1

PROTO_6:
        0 JUMPIFNOTEQKNIL                  R0 ; [+18]
        2 LOADK                            R1 K0 ["%*: %*"]
        3 GETUPVAL                         R3 0
        4 LOADK                            R5 K1 ["AvatarAutoSetupOptions"]
        5 LOADK                            R6 K2 ["Pipeline"]
        6 NAMECALL                         R3 R3 K3 ["getText"]
        8 CALL                             R3 3 1
        9 GETUPVAL                         R4 0
       10 LOADK                            R6 K1 ["AvatarAutoSetupOptions"]
       11 LOADK                            R7 K4 ["FullSetup"]
       12 NAMECALL                         R4 R4 K3 ["getText"]
       14 CALL                             R4 3 1
       15 NAMECALL                         R1 R1 K5 ["format"]
       17 CALL                             R1 3 1
       18 RETURN                           R1 1
       19 NEWTABLE                         R1 0 0
       21 GETUPVAL                         R2 1
       22 LOADNIL                          R3
       23 LOADNIL                          R4
       24 FORGPREP                         R2
       25 GETIMPORT                        R7 K8 [table.find]
       27 MOVE                             R8 R0
       28 GETTABLEKS                       R9 R6 K9 ["stage"]
       30 CALL                             R7 2 1
       31 JUMPIFEQKNIL                     R7 ; [+10]
       33 MOVE                             R8 R1
       34 GETUPVAL                         R9 2
       35 GETTABLEKS                       R10 R6 K10 ["labelKey"]
       37 CALL                             R9 1 -1
       38 FASTCALL                         TABLE_INSERT ; [+2]
       39 GETIMPORT                        R7 K12 [table.insert]
       41 CALL                             R7 -1 0
       42 FORGLOOP                         R2 2 ; [-18]
       44 LENGTH                           R3 R1
       45 LOADN                            R4 0
       46 JUMPIFNOTLT                      R4 R3 ; [+7]
       48 GETIMPORT                        R2 K14 [table.concat]
       50 MOVE                             R3 R1
       51 LOADK                            R4 K15 [", "]
       52 CALL                             R2 2 1
       53 JUMP                             ; [+1]
       54 LOADK                            R2 K16 ["none"]
       55 LOADK                            R3 K17 ["%*: %* (%*)"]
       56 GETUPVAL                         R5 0
       57 LOADK                            R7 K1 ["AvatarAutoSetupOptions"]
       58 LOADK                            R8 K2 ["Pipeline"]
       59 NAMECALL                         R5 R5 K3 ["getText"]
       61 CALL                             R5 3 1
       62 GETUPVAL                         R6 0
       63 LOADK                            R8 K1 ["AvatarAutoSetupOptions"]
       64 LOADK                            R9 K18 ["ChooseStages"]
       65 NAMECALL                         R6 R6 K3 ["getText"]
       67 CALL                             R6 3 1
       68 MOVE                             R7 R2
       69 NAMECALL                         R3 R3 K5 ["format"]
       71 CALL                             R3 4 1
       72 RETURN                           R3 1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["setup_type"]
        2 JUMPIFEQKS                       R2 K1 ["Development"] ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 JUMPIFNOT                        R1 ; [+2]
        7 LOADK                            R2 K2 ["DevelopmentAvatar"]
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K3 ["PlatformAvatar"]
       10 NEWTABLE                         R3 0 1
       12 LOADK                            R4 K4 ["%*: %*"]
       13 GETUPVAL                         R6 0
       14 LOADK                            R8 K5 ["AvatarAutoSetupOptions"]
       15 LOADK                            R9 K6 ["SetupType"]
       16 NAMECALL                         R6 R6 K7 ["getText"]
       18 CALL                             R6 3 1
       19 GETUPVAL                         R7 0
       20 LOADK                            R9 K5 ["AvatarAutoSetupOptions"]
       21 MOVE                             R10 R2
       22 NAMECALL                         R7 R7 K7 ["getText"]
       24 CALL                             R7 3 1
       25 NAMECALL                         R4 R4 K8 ["format"]
       27 CALL                             R4 3 1
       28 SETLIST                          R3 R4 1 [1]
       30 GETUPVAL                         R4 1
       31 GETTABLEKS                       R4 R4 K9 ["FFlagAssistantAvatarAutoSetupModular"]
       33 JUMPIFNOT                        R4 ; [+86]
       34 GETUPVAL                         R4 1
       35 GETTABLEKS                       R4 R4 K10 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       37 JUMPIFNOT                        R4 ; [+6]
       38 GETTABLEKS                       R5 R0 K11 ["rig_type"]
       40 JUMPIFEQKS                       R5 K12 ["non_humanoid"] ; [+2]
       42 LOADB                            R4 0 +1
       43 LOADB                            R4 1
       44 JUMPIFNOT                        R4 ; [+9]
       45 MOVE                             R5 R3
       46 GETUPVAL                         R6 2
       47 LOADK                            R7 K13 ["Custom"]
       48 CALL                             R6 1 -1
       49 FASTCALL                         TABLE_INSERT ; [+2]
       50 GETIMPORT                        R4 K16 [table.insert]
       52 CALL                             R4 -1 0
       53 JUMP                             ; [+12]
       54 GETTABLEKS                       R4 R0 K11 ["rig_type"]
       56 JUMPIFNOTEQKS                    R4 K17 ["r15_plus"] ; [+9]
       58 MOVE                             R5 R3
       59 GETUPVAL                         R6 2
       60 LOADK                            R7 K18 ["R15Plus"]
       61 CALL                             R6 1 -1
       62 FASTCALL                         TABLE_INSERT ; [+2]
       63 GETIMPORT                        R4 K16 [table.insert]
       65 CALL                             R4 -1 0
       66 GETUPVAL                         R4 1
       67 GETTABLEKS                       R4 R4 K9 ["FFlagAssistantAvatarAutoSetupModular"]
       69 JUMPIFNOT                        R4 ; [+3]
       70 GETUPVAL                         R4 1
       71 GETTABLEKS                       R4 R4 K19 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       73 JUMPIFNOT                        R4 ; [+38]
       74 GETUPVAL                         R6 3
       75 GETUPVAL                         R8 1
       76 GETTABLEKS                       R8 R8 K9 ["FFlagAssistantAvatarAutoSetupModular"]
       78 JUMPIFNOT                        R8 ; [+3]
       79 GETUPVAL                         R8 1
       80 GETTABLEKS                       R8 R8 K19 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       82 JUMPIF                           R8 ; [+2]
       83 LOADNIL                          R7
       84 JUMP                             ; [+20]
       85 GETTABLEKS                       R8 R0 K20 ["stages"]
       87 JUMPIFEQKNIL                     R8 ; [+15]
       89 GETUPVAL                         R8 1
       90 GETTABLEKS                       R8 R8 K10 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       92 JUMPIFNOT                        R8 ; [+6]
       93 GETTABLEKS                       R9 R0 K11 ["rig_type"]
       95 JUMPIFEQKS                       R9 K12 ["non_humanoid"] ; [+2]
       97 LOADB                            R8 0 +1
       98 LOADB                            R8 1
       99 JUMPIFNOT                        R8 ; [+3]
      100 NEWTABLE                         R7 0 0
      102 JUMP                             ; [+2]
      103 GETTABLEKS                       R7 R0 K20 ["stages"]
      105 CALL                             R6 1 1
      106 FASTCALL2                        TABLE_INSERT R3 R6 ; [+4]
      108 MOVE                             R5 R3
      109 GETIMPORT                        R4 K16 [table.insert]
      111 CALL                             R4 2 0
      112 GETIMPORT                        R5 K22 [table.concat]
      114 MOVE                             R6 R3
      115 LOADK                            R7 K23 [". "]
      116 CALL                             R5 2 1
      117 LOADK                            R6 K24 ["."]
      118 CONCAT                           R4 R5 R6
      119 RETURN                           R4 1
      120 GETTABLEKS                       R4 R0 K17 ["r15_plus"]
      122 JUMPIFNOTEQKB                    R4 TRUE ; [+17]
      124 GETUPVAL                         R4 1
      125 GETTABLEKS                       R4 R4 K10 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      127 JUMPIFNOT                        R4 ; [+4]
      128 GETTABLEKS                       R4 R0 K25 ["non_humanoid_rigging"]
      130 JUMPIFEQKB                       R4 TRUE ; [+9]
      132 MOVE                             R5 R3
      133 GETUPVAL                         R6 2
      134 LOADK                            R7 K18 ["R15Plus"]
      135 CALL                             R6 1 -1
      136 FASTCALL                         TABLE_INSERT ; [+2]
      137 GETIMPORT                        R4 K16 [table.insert]
      139 CALL                             R4 -1 0
      140 GETTABLEKS                       R4 R0 K26 ["align_front_angle"]
      142 JUMPIFNOTEQKB                    R4 TRUE ; [+9]
      144 MOVE                             R5 R3
      145 GETUPVAL                         R6 2
      146 LOADK                            R7 K27 ["AlignFront"]
      147 CALL                             R6 1 -1
      148 FASTCALL                         TABLE_INSERT ; [+2]
      149 GETIMPORT                        R4 K16 [table.insert]
      151 CALL                             R4 -1 0
      152 GETTABLEKS                       R4 R0 K28 ["decal_to_dynamic_head"]
      154 JUMPIFNOTEQKB                    R4 TRUE ; [+9]
      156 MOVE                             R5 R3
      157 GETUPVAL                         R6 2
      158 LOADK                            R7 K29 ["DecalToDynamicHead"]
      159 CALL                             R6 1 -1
      160 FASTCALL                         TABLE_INSERT ; [+2]
      161 GETIMPORT                        R4 K16 [table.insert]
      163 CALL                             R4 -1 0
      164 GETTABLEKS                       R4 R0 K30 ["enable_additional_head_processing"]
      166 JUMPIFNOTEQKB                    R4 FALSE ; [+17]
      168 LOADK                            R6 K31 ["%*: off"]
      169 GETUPVAL                         R8 0
      170 LOADK                            R10 K5 ["AvatarAutoSetupOptions"]
      171 LOADK                            R11 K32 ["FacialCaging"]
      172 NAMECALL                         R8 R8 K7 ["getText"]
      174 CALL                             R8 3 1
      175 NAMECALL                         R6 R6 K8 ["format"]
      177 CALL                             R6 2 1
      178 FASTCALL2                        TABLE_INSERT R3 R6 ; [+4]
      180 MOVE                             R5 R3
      181 GETIMPORT                        R4 K16 [table.insert]
      183 CALL                             R4 2 0
      184 GETUPVAL                         R4 1
      185 GETTABLEKS                       R4 R4 K10 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      187 JUMPIFNOT                        R4 ; [+12]
      188 GETTABLEKS                       R4 R0 K25 ["non_humanoid_rigging"]
      190 JUMPIFNOTEQKB                    R4 TRUE ; [+9]
      192 MOVE                             R5 R3
      193 GETUPVAL                         R6 2
      194 LOADK                            R7 K13 ["Custom"]
      195 CALL                             R6 1 -1
      196 FASTCALL                         TABLE_INSERT ; [+2]
      197 GETIMPORT                        R4 K16 [table.insert]
      199 CALL                             R4 -1 0
      200 JUMPIFNOT                        R1 ; [+12]
      201 GETTABLEKS                       R4 R0 K33 ["reduce_triangles"]
      203 JUMPIFNOTEQKB                    R4 TRUE ; [+9]
      205 MOVE                             R5 R3
      206 GETUPVAL                         R6 2
      207 LOADK                            R7 K34 ["ReduceTriangles"]
      208 CALL                             R6 1 -1
      209 FASTCALL                         TABLE_INSERT ; [+2]
      210 GETIMPORT                        R4 K16 [table.insert]
      212 CALL                             R4 -1 0
      213 GETIMPORT                        R5 K22 [table.concat]
      215 MOVE                             R6 R3
      216 LOADK                            R7 K23 [". "]
      217 CALL                             R5 2 1
      218 LOADK                            R6 K24 ["."]
      219 CONCAT                           R4 R5 R6
      220 RETURN                           R4 1

PROTO_8:
        0 JUMPIFNOTEQKS                    R0 K0 ["caller"] ; [+3]
        2 LOADK                            R1 K1 ["as specified"]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K2 ["avatar"] ; [+3]
        6 LOADK                            R1 K3 ["already rigged"]
        7 RETURN                           R1 1
        8 LOADK                            R1 K4 ["left as body"]
        9 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKNIL                  R1 ; [+7]
        5 LOADK                            R3 K0 ["%* Classification is left to the engine. Cancel to change this in chat."]
        6 MOVE                             R5 R2
        7 NAMECALL                         R3 R3 K1 ["format"]
        9 CALL                             R3 2 1
       10 RETURN                           R3 1
       11 NEWTABLE                         R3 0 1
       13 MOVE                             R4 R2
       14 SETLIST                          R3 R4 1 [1]
       16 MOVE                             R4 R1
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 LOADK                            R11 K2 ["%*: %* (%*)"]
       21 GETTABLEKS                       R13 R8 K3 ["path"]
       23 GETTABLEKS                       R14 R8 K4 ["classification"]
       25 GETTABLEKS                       R16 R8 K5 ["source"]
       27 JUMPIFNOTEQKS                    R16 K6 ["caller"] ; [+3]
       29 LOADK                            R15 K7 ["as specified"]
       30 JUMP                             ; [+5]
       31 JUMPIFNOTEQKS                    R16 K8 ["avatar"] ; [+3]
       33 LOADK                            R15 K9 ["already rigged"]
       34 JUMP                             ; [+1]
       35 LOADK                            R15 K10 ["left as body"]
       36 NAMECALL                         R11 R11 K1 ["format"]
       38 CALL                             R11 4 1
       39 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       41 MOVE                             R10 R3
       42 GETIMPORT                        R9 K13 [table.insert]
       44 CALL                             R9 2 0
       45 FORGLOOP                         R4 2 ; [-26]
       47 FASTCALL2K                       TABLE_INSERT R3 K14 ; [+5]
       49 MOVE                             R5 R3
       50 LOADK                            R6 K14 ["Cancel to change this in chat."]
       51 GETIMPORT                        R4 K13 [table.insert]
       53 CALL                             R4 2 0
       54 GETIMPORT                        R4 K16 [table.concat]
       56 MOVE                             R5 R3
       57 LOADK                            R6 K17 ["\n"]
       58 CALL                             R4 2 -1
       59 RETURN                           R4 -1

PROTO_10:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETUPVAL                         R10 0
        7 GETTABLE                         R9 R10 R6
        8 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       10 MOVE                             R8 R1
       11 GETIMPORT                        R7 K2 [table.insert]
       13 CALL                             R7 2 0
       14 FORGLOOP                         R2 2 ; [-9]
       16 GETIMPORT                        R2 K4 [table.concat]
       18 MOVE                             R3 R1
       19 LOADK                            R4 K5 [", "]
       20 CALL                             R2 2 -1
       21 RETURN                           R2 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
        3 JUMPIF                           R1 ; [+10]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["R15Plus"]
        7 GETTABLE                         R2 R0 R3
        8 JUMPIFNOTEQKB                    R2 TRUE ; [+3]
       10 LOADK                            R1 K2 ["r15_plus"]
       11 RETURN                           R1 1
       12 LOADK                            R1 K3 ["r15"]
       13 RETURN                           R1 1
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K4 ["RigType"]
       17 GETTABLE                         R1 R0 R2
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K5 ["NonHumanoid"]
       21 JUMPIFNOTEQ                      R1 R2 ; [+3]
       23 LOADK                            R1 K6 ["non_humanoid"]
       24 RETURN                           R1 1
       25 GETUPVAL                         R2 1
       26 GETTABLEKS                       R2 R2 K4 ["RigType"]
       28 GETTABLE                         R1 R0 R2
       29 GETUPVAL                         R2 2
       30 GETTABLEKS                       R2 R2 K7 ["AdditionalJoints"]
       32 JUMPIFNOTEQ                      R1 R2 ; [+3]
       34 LOADK                            R1 K2 ["r15_plus"]
       35 RETURN                           R1 1
       36 LOADK                            R1 K3 ["r15"]
       37 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Pipeline"]
        3 GETTABLE                         R1 R0 R2
        4 JUMPIFEQKS                       R1 K1 ["ChooseStages"] ; [+3]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 NEWTABLE                         R1 0 0
       10 GETUPVAL                         R2 1
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R8 R6 K2 ["row"]
       16 GETTABLE                         R7 R0 R8
       17 JUMPIFNOTEQKB                    R7 TRUE ; [+9]
       19 GETTABLEKS                       R9 R6 K3 ["stage"]
       21 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       23 MOVE                             R8 R1
       24 GETIMPORT                        R7 K6 [table.insert]
       26 CALL                             R7 2 0
       27 FORGLOOP                         R2 2 ; [-14]
       29 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantAvatarAutoSetupModular"]
        3 JUMPIFNOT                        R1 ; [+64]
        4 DUPTABLE                         R1 K5 [{"setupType", "r15Plus", "nonHumanoidRigging", "stages"}]
        5 GETTABLEKS                       R2 R0 K6 ["setup_type"]
        7 SETTABLEKS                       R2 R1 K1 ["setupType"]
        9 GETTABLEKS                       R3 R0 K7 ["rig_type"]
       11 JUMPIFEQKS                       R3 K8 ["r15_plus"] ; [+2]
       13 LOADB                            R2 0 +1
       14 LOADB                            R2 1
       15 SETTABLEKS                       R2 R1 K2 ["r15Plus"]
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K9 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       20 JUMPIFNOT                        R3 ; [+11]
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K9 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       24 JUMPIFNOT                        R2 ; [+8]
       25 GETTABLEKS                       R3 R0 K7 ["rig_type"]
       27 JUMPIFEQKS                       R3 K10 ["non_humanoid"] ; [+2]
       29 LOADB                            R2 0 +1
       30 LOADB                            R2 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R2
       33 SETTABLEKS                       R2 R1 K3 ["nonHumanoidRigging"]
       35 GETUPVAL                         R3 0
       36 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantAvatarAutoSetupModular"]
       38 JUMPIFNOT                        R3 ; [+3]
       39 GETUPVAL                         R3 0
       40 GETTABLEKS                       R3 R3 K11 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       42 JUMPIF                           R3 ; [+2]
       43 LOADNIL                          R2
       44 JUMP                             ; [+20]
       45 GETTABLEKS                       R3 R0 K4 ["stages"]
       47 JUMPIFEQKNIL                     R3 ; [+15]
       49 GETUPVAL                         R3 0
       50 GETTABLEKS                       R3 R3 K9 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       52 JUMPIFNOT                        R3 ; [+6]
       53 GETTABLEKS                       R4 R0 K7 ["rig_type"]
       55 JUMPIFEQKS                       R4 K10 ["non_humanoid"] ; [+2]
       57 LOADB                            R3 0 +1
       58 LOADB                            R3 1
       59 JUMPIFNOT                        R3 ; [+3]
       60 NEWTABLE                         R2 0 0
       62 JUMP                             ; [+2]
       63 GETTABLEKS                       R2 R0 K4 ["stages"]
       65 SETTABLEKS                       R2 R1 K4 ["stages"]
       67 RETURN                           R1 1
       68 DUPTABLE                         R1 K16 [{"setupType", "r15Plus", "alignFrontAngle", "decalToDynamicHead", "nonHumanoidRigging", "enableAdditionalHeadProcessing", "reduceTriangles"}]
       69 GETTABLEKS                       R2 R0 K6 ["setup_type"]
       71 SETTABLEKS                       R2 R1 K1 ["setupType"]
       73 GETUPVAL                         R3 0
       74 GETTABLEKS                       R3 R3 K9 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       76 JUMPIFNOT                        R3 ; [+6]
       77 GETTABLEKS                       R3 R0 K17 ["non_humanoid_rigging"]
       79 JUMPIFNOTEQKB                    R3 TRUE ; [+3]
       81 LOADB                            R2 0
       82 JUMP                             ; [+2]
       83 GETTABLEKS                       R2 R0 K8 ["r15_plus"]
       85 SETTABLEKS                       R2 R1 K2 ["r15Plus"]
       87 GETTABLEKS                       R2 R0 K18 ["align_front_angle"]
       89 SETTABLEKS                       R2 R1 K12 ["alignFrontAngle"]
       91 GETTABLEKS                       R2 R0 K19 ["decal_to_dynamic_head"]
       93 SETTABLEKS                       R2 R1 K13 ["decalToDynamicHead"]
       95 GETUPVAL                         R3 0
       96 GETTABLEKS                       R3 R3 K9 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       98 JUMPIFNOT                        R3 ; [+3]
       99 GETTABLEKS                       R2 R0 K17 ["non_humanoid_rigging"]
      101 JUMP                             ; [+1]
      102 LOADNIL                          R2
      103 SETTABLEKS                       R2 R1 K3 ["nonHumanoidRigging"]
      105 GETTABLEKS                       R2 R0 K20 ["enable_additional_head_processing"]
      107 SETTABLEKS                       R2 R1 K14 ["enableAdditionalHeadProcessing"]
      109 GETTABLEKS                       R3 R0 K6 ["setup_type"]
      111 JUMPIFNOTEQKS                    R3 K21 ["Development"] ; [+4]
      113 GETTABLEKS                       R2 R0 K22 ["reduce_triangles"]
      115 JUMP                             ; [+1]
      116 LOADNIL                          R2
      117 SETTABLEKS                       R2 R1 K15 ["reduceTriangles"]
      119 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["tools"]
        7 GETTABLEKS                       R2 R2 K1 ["avatarAutoSetup"]
        9 GETTABLEKS                       R2 R2 K2 ["getClassificationPlan"]
       11 MOVE                             R3 R1
       12 GETTABLEKS                       R4 R0 K3 ["classifications"]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantAvatarAutoSetupModular"]
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
        7 JUMPIF                           R3 ; [+2]
        8 LOADNIL                          R2
        9 JUMP                             ; [+20]
       10 GETTABLEKS                       R3 R1 K2 ["stages"]
       12 JUMPIFEQKNIL                     R3 ; [+15]
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K3 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       17 JUMPIFNOT                        R3 ; [+6]
       18 GETTABLEKS                       R4 R1 K4 ["rig_type"]
       20 JUMPIFEQKS                       R4 K5 ["non_humanoid"] ; [+2]
       22 LOADB                            R3 0 +1
       23 LOADB                            R3 1
       24 JUMPIFNOT                        R3 ; [+3]
       25 NEWTABLE                         R2 0 0
       27 JUMP                             ; [+2]
       28 GETTABLEKS                       R2 R1 K2 ["stages"]
       30 JUMPIFNOTEQKNIL                  R2 ; [+4]
       32 NEWTABLE                         R3 0 0
       34 RETURN                           R3 1
       35 MOVE                             R3 R2
       36 LOADNIL                          R4
       37 LOADNIL                          R5
       38 FORGPREP                         R3
       39 GETUPVAL                         R9 1
       40 LOADNIL                          R10
       41 LOADNIL                          R11
       42 FORGPREP                         R9
       43 GETTABLEKS                       R14 R13 K6 ["stage"]
       45 JUMPIFNOTEQ                      R14 R7 ; [+3]
       47 LOADB                            R8 1
       48 JUMP                             ; [+3]
       49 FORGLOOP                         R9 2 ; [-7]
       51 LOADB                            R8 0
       52 JUMPIF                           R8 ; [+9]
       53 GETIMPORT                        R8 K8 [error]
       55 LOADK                            R9 K9 ["unknown stage \"%*\"; expected Caging, R15Split, FACSShim or ImproveFacialCaging."]
       56 MOVE                             R11 R7
       57 NAMECALL                         R9 R9 K10 ["format"]
       59 CALL                             R9 2 1
       60 LOADN                            R10 0
       61 CALL                             R8 2 0
       62 FORGLOOP                         R3 2 ; [-24]
       64 GETUPVAL                         R3 2
       65 GETTABLEKS                       R3 R3 K11 ["tools"]
       67 GETTABLEKS                       R3 R3 K12 ["avatarAutoSetup"]
       69 GETTABLEKS                       R3 R3 K13 ["getMissingStageRequirements"]
       71 MOVE                             R4 R0
       72 MOVE                             R5 R2
       73 CALL                             R3 2 -1
       74 RETURN                           R3 -1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 MOVE                             R4 R0
        4 CALL                             R2 2 1
        5 MOVE                             R3 R0
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["Field"]
        4 GETTABLEKS                       R3 R3 K1 ["Stage"]
        6 GETTABLEKS                       R4 R0 K2 ["progressName"]
        8 NAMECALL                         R1 R1 K3 ["Set"]
       10 CALL                             R1 3 0
       11 GETTABLEKS                       R2 R0 K4 ["completionEnd"]
       13 GETTABLEKS                       R3 R0 K5 ["completionStart"]
       15 SUB                              R1 R2 R3
       16 GETTABLEKS                       R3 R0 K5 ["completionStart"]
       18 GETTABLEKS                       R5 R0 K6 ["progressPercentage"]
       20 MUL                              R4 R5 R1
       21 ADD                              R2 R3 R4
       22 GETUPVAL                         R4 2
       23 LOADN                            R8 0
       24 LOADN                            R9 1
       25 FASTCALL3                        MATH_CLAMP R2 R8 R9
       27 MOVE                             R7 R2
       28 GETIMPORT                        R6 K10 [math.clamp]
       30 CALL                             R6 3 1
       31 MULK                             R5 R6 K7 [100]
       32 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
       34 GETIMPORT                        R3 K12 [math.max]
       36 CALL                             R3 2 1
       37 SETUPVAL                         R3 2
       38 GETUPVAL                         R3 0
       39 GETUPVAL                         R5 1
       40 GETTABLEKS                       R5 R5 K0 ["Field"]
       42 GETTABLEKS                       R5 R5 K13 ["Percentage"]
       44 GETUPVAL                         R6 2
       45 NAMECALL                         R3 R3 K3 ["Set"]
       47 CALL                             R3 3 0
       48 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["jobId"]
        2 JUMPIFEQKNIL                     R1 ; [+8]
        4 JUMPIFEQKS                       R1 K1 [""] ; [+6]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["engineJobId"]
        9 JUMPIFEQKNIL                     R2 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R2 0
       13 SETTABLEKS                       R1 R2 K2 ["engineJobId"]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K3 ["cancelRequested"]
       18 JUMPIFNOT                        R2 ; [+9]
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K4 ["tools"]
       22 GETTABLEKS                       R2 R2 K5 ["avatarAutoSetup"]
       24 GETTABLEKS                       R2 R2 K6 ["cancelAutoSetup"]
       26 MOVE                             R3 R1
       27 CALL                             R2 1 0
       28 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 1
        4 GETUPVAL                         R1 3
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K0 ["tools"]
       11 GETTABLEKS                       R2 R2 K1 ["avatarAutoSetup"]
       13 GETTABLEKS                       R2 R2 K2 ["autoSetupAsync"]
       15 DUPTABLE                         R3 K8 [{"model", "classifications", "options", "onProgress", "onNotification"}]
       16 SETTABLEKS                       R0 R3 K3 ["model"]
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K4 ["classifications"]
       21 SETTABLEKS                       R4 R3 K4 ["classifications"]
       23 GETUPVAL                         R4 4
       24 GETUPVAL                         R5 2
       25 CALL                             R4 1 1
       26 SETTABLEKS                       R4 R3 K5 ["options"]
       28 NEWCLOSURE                       R4 P0
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          UPVAL U7
       32 SETTABLEKS                       R4 R3 K6 ["onProgress"]
       34 NEWCLOSURE                       R4 P1
       35 CAPTURE                          UPVAL U8
       36 CAPTURE                          UPVAL U1
       37 SETTABLEKS                       R4 R3 K7 ["onNotification"]
       39 CALL                             R2 1 1
       40 DUPTABLE                         R3 K12 [{"inputModel", "outputModel", "missingRequirements"}]
       41 SETTABLEKS                       R0 R3 K9 ["inputModel"]
       43 SETTABLEKS                       R2 R3 K10 ["outputModel"]
       45 SETTABLEKS                       R1 R3 K11 ["missingRequirements"]
       47 RETURN                           R3 1

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["toolUseId"]
        2 DUPTABLE                         R2 K5 [{["engineJobId"] = , ["cancelRequested"] = False}]
        3 GETUPVAL                         R3 0
        4 SETTABLE                         R2 R3 R1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K6 ["getOrCreate"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K7 ["Scope"]
       11 MOVE                             R5 R1
       12 CALL                             R3 2 1
       13 LOADN                            R4 0
       14 NEWCLOSURE                       R6 P0
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U6
       20 CAPTURE                          VAL R3
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          REF R4
       23 CAPTURE                          VAL R2
       24 FASTPCALL                        pcall 1 ; [+2]
       25 GETIMPORT                        R5 K9 [pcall]
       27 CALL                             R5 1 2
       28 GETUPVAL                         R7 0
       29 LOADNIL                          R8
       30 SETTABLE                         R8 R7 R1
       31 NAMECALL                         R7 R3 K10 ["Destroy"]
       33 CALL                             R7 1 0
       34 JUMPIF                           R5 ; [+5]
       35 GETIMPORT                        R7 K12 [error]
       37 MOVE                             R8 R6
       38 LOADN                            R9 0
       39 CALL                             R7 2 0
       40 GETUPVAL                         R7 4
       41 GETTABLEKS                       R7 R7 K13 ["selection"]
       43 GETTABLEKS                       R7 R7 K14 ["set"]
       45 NEWTABLE                         R8 0 1
       47 GETTABLEKS                       R9 R6 K15 ["outputModel"]
       49 SETLIST                          R8 R9 1 [1]
       51 CALL                             R7 1 0
       52 DUPTABLE                         R7 K19 [{"inputModelName", "outputModelName", "missingRequirements"}]
       53 GETTABLEKS                       R8 R6 K20 ["inputModel"]
       55 GETTABLEKS                       R8 R8 K21 ["Name"]
       57 SETTABLEKS                       R8 R7 K16 ["inputModelName"]
       59 GETTABLEKS                       R8 R6 K15 ["outputModel"]
       61 GETTABLEKS                       R8 R8 K21 ["Name"]
       63 SETTABLEKS                       R8 R7 K17 ["outputModelName"]
       65 GETTABLEKS                       R8 R6 K18 ["missingRequirements"]
       67 SETTABLEKS                       R8 R7 K18 ["missingRequirements"]
       69 CLOSEUPVALS                      R4
       70 RETURN                           R7 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["toolUseId"]
        3 GETTABLE                         R1 R2 R3
        4 JUMPIFNOTEQKNIL                  R1 ; [+3]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 LOADB                            R2 1
        9 SETTABLEKS                       R2 R1 K1 ["cancelRequested"]
       11 GETTABLEKS                       R2 R1 K2 ["engineJobId"]
       13 JUMPIFEQKNIL                     R2 ; [+11]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K3 ["tools"]
       18 GETTABLEKS                       R2 R2 K4 ["avatarAutoSetup"]
       20 GETTABLEKS                       R2 R2 K5 ["cancelAutoSetup"]
       22 GETTABLEKS                       R3 R1 K2 ["engineJobId"]
       24 CALL                             R2 1 0
       25 LOADNIL                          R2
       26 RETURN                           R2 1

PROTO_22:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 RETURN                           R2 1

PROTO_23:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R5 R1 K0 ["toolUseId"]
        3 GETTABLE                         R3 R4 R5
        4 JUMPIFNOTEQKNIL                  R3 ; [+3]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 LOADB                            R4 1
        9 SETTABLEKS                       R4 R3 K1 ["cancelRequested"]
       11 GETTABLEKS                       R4 R3 K2 ["engineJobId"]
       13 JUMPIFEQKNIL                     R4 ; [+11]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K3 ["tools"]
       18 GETTABLEKS                       R4 R4 K4 ["avatarAutoSetup"]
       20 GETTABLEKS                       R4 R4 K5 ["cancelAutoSetup"]
       22 GETTABLEKS                       R5 R3 K2 ["engineJobId"]
       24 CALL                             R4 1 0
       25 LOADNIL                          R2
       26 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 -1
        3 RETURN                           R2 -1

PROTO_25:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 -1
        3 RETURN                           R2 -1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K1 [{"toolUseId"}]
        3 GETUPVAL                         R4 2
        4 SETTABLEKS                       R4 R3 K0 ["toolUseId"]
        6 NAMECALL                         R0 R0 K2 ["InvokeAsync"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_28:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R0 K1 [pcall]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K0 ["InvokeAsync"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["runWithProgressLoop"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["sendProgress"]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 GETUPVAL                         R3 4
       10 CALL                             R0 3 -1
       11 RETURN                           R0 -1

PROTO_31:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R3 R1 K0 ["toolId"]
        3 JUMP                             ; [+1]
        4 LOADNIL                          R3
        5 LOADB                            R5 0
        6 FASTCALL1                        TYPEOF R3 ; [+3]
        7 MOVE                             R7 R3
        8 GETIMPORT                        R6 K2 [typeof]
       10 CALL                             R6 1 1
       11 JUMPIFNOTEQKS                    R6 K3 ["string"] ; [+5]
       13 JUMPIFNOTEQKS                    R3 K4 [""] ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 FASTCALL2K                       ASSERT R5 K5 ; [+4]
       19 LOADK                            R6 K5 ["AvatarAutoSetupTool requires meta.toolId"]
       20 GETIMPORT                        R4 K7 [assert]
       22 CALL                             R4 2 0
       23 DUPTABLE                         R4 K21 [{"toolUseId", "instance_path", "selectedModelRef", "setup_type", "rig_type", "stages", "r15_plus", "align_front_angle", "decal_to_dynamic_head", "non_humanoid_rigging", "enable_additional_head_processing", "reduce_triangles", "classifications"}]
       24 SETTABLEKS                       R3 R4 K8 ["toolUseId"]
       26 GETTABLEKS                       R5 R0 K9 ["instance_path"]
       28 SETTABLEKS                       R5 R4 K9 ["instance_path"]
       30 GETTABLEKS                       R5 R0 K10 ["selectedModelRef"]
       32 SETTABLEKS                       R5 R4 K10 ["selectedModelRef"]
       34 GETTABLEKS                       R5 R0 K11 ["setup_type"]
       36 SETTABLEKS                       R5 R4 K11 ["setup_type"]
       38 GETTABLEKS                       R5 R0 K12 ["rig_type"]
       40 SETTABLEKS                       R5 R4 K12 ["rig_type"]
       42 GETTABLEKS                       R5 R0 K13 ["stages"]
       44 SETTABLEKS                       R5 R4 K13 ["stages"]
       46 GETTABLEKS                       R5 R0 K14 ["r15_plus"]
       48 SETTABLEKS                       R5 R4 K14 ["r15_plus"]
       50 GETTABLEKS                       R5 R0 K15 ["align_front_angle"]
       52 SETTABLEKS                       R5 R4 K15 ["align_front_angle"]
       54 GETTABLEKS                       R5 R0 K16 ["decal_to_dynamic_head"]
       56 SETTABLEKS                       R5 R4 K16 ["decal_to_dynamic_head"]
       58 GETUPVAL                         R6 0
       59 GETTABLEKS                       R6 R6 K22 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       61 JUMPIFNOT                        R6 ; [+3]
       62 GETTABLEKS                       R5 R0 K17 ["non_humanoid_rigging"]
       64 JUMP                             ; [+1]
       65 LOADNIL                          R5
       66 SETTABLEKS                       R5 R4 K17 ["non_humanoid_rigging"]
       68 GETTABLEKS                       R5 R0 K18 ["enable_additional_head_processing"]
       70 SETTABLEKS                       R5 R4 K18 ["enable_additional_head_processing"]
       72 GETTABLEKS                       R5 R0 K19 ["reduce_triangles"]
       74 SETTABLEKS                       R5 R4 K19 ["reduce_triangles"]
       76 GETTABLEKS                       R5 R0 K20 ["classifications"]
       78 SETTABLEKS                       R5 R4 K20 ["classifications"]
       80 GETUPVAL                         R5 1
       81 GETTABLEKS                       R5 R5 K23 ["resolveTargetAsync"]
       83 GETUPVAL                         R6 2
       84 CALL                             R5 1 1
       85 LOADB                            R6 0
       86 JUMPIFNOT                        R2 ; [+20]
       87 GETTABLEKS                       R7 R2 K24 ["signal"]
       89 JUMPIFNOT                        R7 ; [+17]
       90 GETTABLEKS                       R7 R2 K24 ["signal"]
       92 GETTABLEKS                       R7 R7 K25 ["abortSignal"]
       94 JUMPIFNOT                        R7 ; [+12]
       95 GETTABLEKS                       R7 R2 K24 ["signal"]
       97 GETTABLEKS                       R7 R7 K25 ["abortSignal"]
       99 NEWCLOSURE                       R9 P0
      100 CAPTURE                          REF R6
      101 CAPTURE                          UPVAL U3
      102 CAPTURE                          VAL R5
      103 CAPTURE                          VAL R3
      104 NAMECALL                         R7 R7 K26 ["Once"]
      106 CALL                             R7 2 0
      107 NEWCLOSURE                       R8 P1
      108 CAPTURE                          UPVAL U4
      109 CAPTURE                          VAL R2
      110 CAPTURE                          UPVAL U5
      111 CAPTURE                          VAL R5
      112 CAPTURE                          VAL R4
      113 FASTPCALL                        pcall 1 ; [+2]
      114 GETIMPORT                        R7 K28 [pcall]
      116 CALL                             R7 1 2
      117 JUMPIF                           R7 ; [+25]
      118 JUMPIF                           R6 ; [+5]
      119 GETIMPORT                        R9 K30 [error]
      121 MOVE                             R10 R8
      122 LOADN                            R11 0
      123 CALL                             R9 2 0
      124 GETUPVAL                         R9 6
      125 CALL                             R9 0 1
      126 LOADK                            R11 K31 ["Auto-setup canceled before it finished."]
      127 NAMECALL                         R9 R9 K32 ["addText"]
      129 CALL                             R9 2 1
      130 DUPTABLE                         R11 K35 [{["canceled"] = True}]
      131 NAMECALL                         R9 R9 K36 ["setStructuredContent"]
      133 CALL                             R9 2 1
      134 LOADB                            R11 1
      135 NAMECALL                         R9 R9 K37 ["setError"]
      137 CALL                             R9 2 1
      138 NAMECALL                         R9 R9 K38 ["build"]
      140 CALL                             R9 1 -1
      141 CLOSEUPVALS                      R6
      142 RETURN                           R9 -1
      143 GETUPVAL                         R9 6
      144 CALL                             R9 0 1
      145 LOADK                            R11 K39 ["Auto-setup complete: input \"%*\" -> output \"%*\"."]
      146 GETTABLEKS                       R13 R8 K40 ["inputModelName"]
      148 GETTABLEKS                       R14 R8 K41 ["outputModelName"]
      150 NAMECALL                         R11 R11 K42 ["format"]
      152 CALL                             R11 3 1
      153 NAMECALL                         R9 R9 K32 ["addText"]
      155 CALL                             R9 2 1
      156 GETTABLEKS                       R11 R8 K43 ["missingRequirements"]
      158 LENGTH                           R10 R11
      159 LOADN                            R11 0
      160 JUMPIFNOTLT                      R11 R10 ; [+12]
      162 LOADK                            R12 K44 ["The selected stages needed %*, which the model did not have, so the result may be incomplete."]
      163 GETUPVAL                         R14 7
      164 GETTABLEKS                       R15 R8 K43 ["missingRequirements"]
      166 CALL                             R14 1 1
      167 NAMECALL                         R12 R12 K42 ["format"]
      169 CALL                             R12 2 1
      170 NAMECALL                         R10 R9 K32 ["addText"]
      172 CALL                             R10 2 0
      173 NAMECALL                         R10 R9 K38 ["build"]
      175 CALL                             R10 1 -1
      176 CLOSEUPVALS                      R6
      177 RETURN                           R10 -1

PROTO_32:
        0 NEWTABLE                         R1 0 3
        2 DUPTABLE                         R2 K6 [{[1], ["inputType"], ["initialValue"] = , ["required"] = True}]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K7 ["SelectedModelRef"]
        6 SETTABLEKS                       R3 R2 K0 ["name"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K8 ["Instance"]
       11 SETTABLEKS                       R3 R2 K1 ["inputType"]
       13 DUPTABLE                         R3 K11 [{[1], ["inputType"], ["options"], ["initialValue"] = "Platform"}]
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K12 ["SetupType"]
       17 SETTABLEKS                       R4 R3 K0 ["name"]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K13 ["Option"]
       22 SETTABLEKS                       R4 R3 K1 ["inputType"]
       24 NEWTABLE                         R4 0 2
       26 LOADK                            R5 K10 ["Platform"]
       27 LOADK                            R6 K14 ["Development"]
       28 SETLIST                          R4 R5 2 [1]
       30 SETTABLEKS                       R4 R3 K9 ["options"]
       32 GETUPVAL                         R5 2
       33 GETTABLEKS                       R5 R5 K15 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       35 JUMPIFNOT                        R5 ; [+32]
       36 DUPTABLE                         R4 K16 [{"name", "inputType", "options", "initialValue"}]
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K17 ["RigType"]
       40 SETTABLEKS                       R5 R4 K0 ["name"]
       42 GETUPVAL                         R5 1
       43 GETTABLEKS                       R5 R5 K13 ["Option"]
       45 SETTABLEKS                       R5 R4 K1 ["inputType"]
       47 NEWTABLE                         R5 0 3
       49 GETUPVAL                         R6 3
       50 GETTABLEKS                       R6 R6 K18 ["Standard"]
       52 GETUPVAL                         R7 3
       53 GETTABLEKS                       R7 R7 K19 ["AdditionalJoints"]
       55 GETUPVAL                         R8 3
       56 GETTABLEKS                       R8 R8 K20 ["NonHumanoid"]
       58 SETLIST                          R5 R6 3 [1]
       60 SETTABLEKS                       R5 R4 K9 ["options"]
       62 GETUPVAL                         R5 3
       63 GETTABLEKS                       R5 R5 K18 ["Standard"]
       65 SETTABLEKS                       R5 R4 K2 ["initialValue"]
       67 JUMP                             ; [+11]
       68 DUPTABLE                         R4 K22 [{[1], ["inputType"], ["initialValue"] = False}]
       69 GETUPVAL                         R5 0
       70 GETTABLEKS                       R5 R5 K23 ["R15Plus"]
       72 SETTABLEKS                       R5 R4 K0 ["name"]
       74 GETUPVAL                         R5 1
       75 GETTABLEKS                       R5 R5 K24 ["Boolean"]
       77 SETTABLEKS                       R5 R4 K1 ["inputType"]
       79 SETLIST                          R1 R2 3 [1]
       81 GETUPVAL                         R2 2
       82 GETTABLEKS                       R2 R2 K25 ["FFlagAssistantAvatarAutoSetupModular"]
       84 JUMPIFNOT                        R2 ; [+3]
       85 GETUPVAL                         R2 2
       86 GETTABLEKS                       R2 R2 K26 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       88 JUMPIFNOT                        R2 ; [+48]
       89 DUPTABLE                         R4 K28 [{[1], ["inputType"], ["options"], ["initialValue"] = "FullSetup"}]
       90 GETUPVAL                         R5 0
       91 GETTABLEKS                       R5 R5 K29 ["Pipeline"]
       93 SETTABLEKS                       R5 R4 K0 ["name"]
       95 GETUPVAL                         R5 1
       96 GETTABLEKS                       R5 R5 K13 ["Option"]
       98 SETTABLEKS                       R5 R4 K1 ["inputType"]
      100 NEWTABLE                         R5 0 2
      102 LOADK                            R6 K27 ["FullSetup"]
      103 LOADK                            R7 K30 ["ChooseStages"]
      104 SETLIST                          R5 R6 2 [1]
      106 SETTABLEKS                       R5 R4 K9 ["options"]
      108 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
      110 MOVE                             R3 R1
      111 GETIMPORT                        R2 K33 [table.insert]
      113 CALL                             R2 2 0
      114 GETUPVAL                         R2 4
      115 LOADNIL                          R3
      116 LOADNIL                          R4
      117 FORGPREP                         R2
      118 DUPTABLE                         R9 K34 [{[1], ["inputType"], ["initialValue"] = True}]
      119 GETTABLEKS                       R10 R6 K35 ["row"]
      121 SETTABLEKS                       R10 R9 K0 ["name"]
      123 GETUPVAL                         R10 1
      124 GETTABLEKS                       R10 R10 K24 ["Boolean"]
      126 SETTABLEKS                       R10 R9 K1 ["inputType"]
      128 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
      130 MOVE                             R8 R1
      131 GETIMPORT                        R7 K33 [table.insert]
      133 CALL                             R7 2 0
      134 FORGLOOP                         R2 2 ; [-17]
      136 JUMP                             ; [+72]
      137 GETUPVAL                         R2 2
      138 GETTABLEKS                       R2 R2 K25 ["FFlagAssistantAvatarAutoSetupModular"]
      140 JUMPIF                           R2 ; [+68]
      141 DUPTABLE                         R4 K22 [{[1], ["inputType"], ["initialValue"] = False}]
      142 GETUPVAL                         R5 0
      143 GETTABLEKS                       R5 R5 K36 ["AlignFrontAngle"]
      145 SETTABLEKS                       R5 R4 K0 ["name"]
      147 GETUPVAL                         R5 1
      148 GETTABLEKS                       R5 R5 K24 ["Boolean"]
      150 SETTABLEKS                       R5 R4 K1 ["inputType"]
      152 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
      154 MOVE                             R3 R1
      155 GETIMPORT                        R2 K33 [table.insert]
      157 CALL                             R2 2 0
      158 DUPTABLE                         R4 K22 [{[1], ["inputType"], ["initialValue"] = False}]
      159 GETUPVAL                         R5 0
      160 GETTABLEKS                       R5 R5 K37 ["DecalToDynamicHead"]
      162 SETTABLEKS                       R5 R4 K0 ["name"]
      164 GETUPVAL                         R5 1
      165 GETTABLEKS                       R5 R5 K24 ["Boolean"]
      167 SETTABLEKS                       R5 R4 K1 ["inputType"]
      169 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
      171 MOVE                             R3 R1
      172 GETIMPORT                        R2 K33 [table.insert]
      174 CALL                             R2 2 0
      175 DUPTABLE                         R4 K34 [{[1], ["inputType"], ["initialValue"] = True}]
      176 GETUPVAL                         R5 0
      177 GETTABLEKS                       R5 R5 K38 ["EnableAdditionalHeadProcessing"]
      179 SETTABLEKS                       R5 R4 K0 ["name"]
      181 GETUPVAL                         R5 1
      182 GETTABLEKS                       R5 R5 K24 ["Boolean"]
      184 SETTABLEKS                       R5 R4 K1 ["inputType"]
      186 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
      188 MOVE                             R3 R1
      189 GETIMPORT                        R2 K33 [table.insert]
      191 CALL                             R2 2 0
      192 DUPTABLE                         R4 K22 [{[1], ["inputType"], ["initialValue"] = False}]
      193 GETUPVAL                         R5 0
      194 GETTABLEKS                       R5 R5 K39 ["ReduceTriangles"]
      196 SETTABLEKS                       R5 R4 K0 ["name"]
      198 GETUPVAL                         R5 1
      199 GETTABLEKS                       R5 R5 K24 ["Boolean"]
      201 SETTABLEKS                       R5 R4 K1 ["inputType"]
      203 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
      205 MOVE                             R3 R1
      206 GETIMPORT                        R2 K33 [table.insert]
      208 CALL                             R2 2 0
      209 DUPTABLE                         R2 K42 [{"formId", "fields"}]
      210 GETUPVAL                         R3 5
      211 GETTABLEKS                       R3 R3 K40 ["formId"]
      213 SETTABLEKS                       R3 R2 K40 ["formId"]
      215 SETTABLEKS                       R1 R2 K41 ["fields"]
      217 DUPTABLE                         R3 K44 [{"name", "arguments"}]
      218 GETUPVAL                         R4 6
      219 GETTABLEKS                       R4 R4 K45 ["AskInput"]
      221 SETTABLEKS                       R4 R3 K0 ["name"]
      223 SETTABLEKS                       R2 R3 K43 ["arguments"]
      225 RETURN                           R3 1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["readAskInputValues"]
        3 LENGTH                           R3 R0
        4 GETTABLE                         R2 R0 R3
        5 CALL                             R1 1 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["FFlagAssistantAvatarAutoSetupModular"]
        9 JUMPIFNOT                        R3 ; [+58]
       10 DUPTABLE                         R2 K8 [{["instance_path"] = , ["selectedModelRef"], ["setup_type"], ["rig_type"], ["stages"]}]
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K9 ["SelectedModelRef"]
       14 GETTABLE                         R3 R1 R4
       15 SETTABLEKS                       R3 R2 K4 ["selectedModelRef"]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K10 ["SetupType"]
       20 GETTABLE                         R3 R1 R4
       21 SETTABLEKS                       R3 R2 K5 ["setup_type"]
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K11 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       26 JUMPIF                           R4 ; [+10]
       27 GETUPVAL                         R5 2
       28 GETTABLEKS                       R5 R5 K12 ["R15Plus"]
       30 GETTABLE                         R4 R1 R5
       31 JUMPIFNOTEQKB                    R4 TRUE ; [+3]
       33 LOADK                            R3 K13 ["r15_plus"]
       34 JUMP                             ; [+25]
       35 LOADK                            R3 K14 ["r15"]
       36 JUMP                             ; [+23]
       37 GETUPVAL                         R5 2
       38 GETTABLEKS                       R5 R5 K15 ["RigType"]
       40 GETTABLE                         R4 R1 R5
       41 GETUPVAL                         R5 3
       42 GETTABLEKS                       R5 R5 K16 ["NonHumanoid"]
       44 JUMPIFNOTEQ                      R4 R5 ; [+3]
       46 LOADK                            R3 K17 ["non_humanoid"]
       47 JUMP                             ; [+12]
       48 GETUPVAL                         R5 2
       49 GETTABLEKS                       R5 R5 K15 ["RigType"]
       51 GETTABLE                         R4 R1 R5
       52 GETUPVAL                         R5 3
       53 GETTABLEKS                       R5 R5 K18 ["AdditionalJoints"]
       55 JUMPIFNOTEQ                      R4 R5 ; [+3]
       57 LOADK                            R3 K13 ["r15_plus"]
       58 JUMP                             ; [+1]
       59 LOADK                            R3 K14 ["r15"]
       60 SETTABLEKS                       R3 R2 K6 ["rig_type"]
       62 GETUPVAL                         R3 4
       63 MOVE                             R4 R1
       64 CALL                             R3 1 1
       65 SETTABLEKS                       R3 R2 K7 ["stages"]
       67 JUMP                             ; [+78]
       68 DUPTABLE                         R2 K24 [{["instance_path"] = , ["selectedModelRef"], ["setup_type"], ["r15_plus"], ["align_front_angle"], ["decal_to_dynamic_head"], ["non_humanoid_rigging"], ["enable_additional_head_processing"], ["reduce_triangles"]}]
       69 GETUPVAL                         R4 2
       70 GETTABLEKS                       R4 R4 K9 ["SelectedModelRef"]
       72 GETTABLE                         R3 R1 R4
       73 SETTABLEKS                       R3 R2 K4 ["selectedModelRef"]
       75 GETUPVAL                         R4 2
       76 GETTABLEKS                       R4 R4 K10 ["SetupType"]
       78 GETTABLE                         R3 R1 R4
       79 SETTABLEKS                       R3 R2 K5 ["setup_type"]
       81 GETUPVAL                         R4 1
       82 GETTABLEKS                       R4 R4 K11 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       84 JUMPIFNOT                        R4 ; [+12]
       85 GETUPVAL                         R5 2
       86 GETTABLEKS                       R5 R5 K15 ["RigType"]
       88 GETTABLE                         R4 R1 R5
       89 GETUPVAL                         R5 3
       90 GETTABLEKS                       R5 R5 K18 ["AdditionalJoints"]
       92 JUMPIFEQ                         R4 R5 ; [+2]
       94 LOADB                            R3 0 +1
       95 LOADB                            R3 1
       96 JUMP                             ; [+4]
       97 GETUPVAL                         R4 2
       98 GETTABLEKS                       R4 R4 K12 ["R15Plus"]
      100 GETTABLE                         R3 R1 R4
      101 SETTABLEKS                       R3 R2 K13 ["r15_plus"]
      103 GETUPVAL                         R4 2
      104 GETTABLEKS                       R4 R4 K25 ["AlignFrontAngle"]
      106 GETTABLE                         R3 R1 R4
      107 SETTABLEKS                       R3 R2 K19 ["align_front_angle"]
      109 GETUPVAL                         R4 2
      110 GETTABLEKS                       R4 R4 K26 ["DecalToDynamicHead"]
      112 GETTABLE                         R3 R1 R4
      113 SETTABLEKS                       R3 R2 K20 ["decal_to_dynamic_head"]
      115 GETUPVAL                         R4 1
      116 GETTABLEKS                       R4 R4 K11 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      118 JUMPIFNOT                        R4 ; [+12]
      119 GETUPVAL                         R5 2
      120 GETTABLEKS                       R5 R5 K15 ["RigType"]
      122 GETTABLE                         R4 R1 R5
      123 GETUPVAL                         R5 3
      124 GETTABLEKS                       R5 R5 K16 ["NonHumanoid"]
      126 JUMPIFEQ                         R4 R5 ; [+2]
      128 LOADB                            R3 0 +1
      129 LOADB                            R3 1
      130 JUMP                             ; [+1]
      131 LOADNIL                          R3
      132 SETTABLEKS                       R3 R2 K21 ["non_humanoid_rigging"]
      134 GETUPVAL                         R4 2
      135 GETTABLEKS                       R4 R4 K27 ["EnableAdditionalHeadProcessing"]
      137 GETTABLE                         R3 R1 R4
      138 SETTABLEKS                       R3 R2 K22 ["enable_additional_head_processing"]
      140 GETUPVAL                         R4 2
      141 GETTABLEKS                       R4 R4 K28 ["ReduceTriangles"]
      143 GETTABLE                         R3 R1 R4
      144 SETTABLEKS                       R3 R2 K23 ["reduce_triangles"]
      146 DUPTABLE                         R3 K31 [{"name", "arguments"}]
      147 GETUPVAL                         R4 5
      148 GETTABLEKS                       R4 R4 K32 ["AvatarAutoSetup"]
      150 SETTABLEKS                       R4 R3 K29 ["name"]
      152 SETTABLEKS                       R2 R3 K30 ["arguments"]
      154 RETURN                           R3 1

PROTO_34:
        0 DUPCLOSURE                       R1 K0 [PROTO_32]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 DUPCLOSURE                       R2 K1 [PROTO_33]
        9 CAPTURE                          UPVAL U7
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U8
       14 CAPTURE                          UPVAL U6
       15 NEWTABLE                         R3 0 2
       17 MOVE                             R4 R1
       18 MOVE                             R5 R2
       19 SETLIST                          R3 R4 2 [1]
       21 RETURN                           R3 1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["SlashCommandDescriptions"]
        2 LOADK                            R3 K1 ["AvatarAutoSetup"]
        3 NAMECALL                         R0 R0 K2 ["getText"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_36:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["resolveTargetAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 MOVE                             R3 R0
        7 GETUPVAL                         R4 3
        8 NAMECALL                         R1 R1 K1 ["InvokeAsync"]
       10 CALL                             R1 3 -1
       11 RETURN                           R1 -1

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["resolveTargetAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 MOVE                             R3 R0
        7 GETUPVAL                         R4 3
        8 NAMECALL                         R1 R1 K1 ["InvokeAsync"]
       10 CALL                             R1 3 -1
       11 RETURN                           R1 -1

PROTO_38:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 LOADNIL                          R3
        5 GETTABLEKS                       R4 R2 K0 ["classifications"]
        7 JUMPIFEQKNIL                     R4 ; [+15]
        9 NEWCLOSURE                       R5 P0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R2
       14 FASTPCALL                        pcall 1 ; [+2]
       15 GETIMPORT                        R4 K2 [pcall]
       17 CALL                             R4 1 2
       18 JUMPIFNOT                        R4 ; [+2]
       19 MOVE                             R3 R5
       20 JUMP                             ; [+2]
       21 NEWTABLE                         R3 0 0
       23 GETUPVAL                         R4 3
       24 MOVE                             R5 R2
       25 MOVE                             R6 R3
       26 CALL                             R4 2 1
       27 GETUPVAL                         R6 4
       28 GETTABLEKS                       R6 R6 K3 ["FFlagAssistantAvatarAutoSetupModular"]
       30 JUMPIFNOT                        R6 ; [+3]
       31 GETUPVAL                         R6 4
       32 GETTABLEKS                       R6 R6 K4 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
       34 JUMPIF                           R6 ; [+2]
       35 LOADNIL                          R5
       36 JUMP                             ; [+20]
       37 GETTABLEKS                       R6 R2 K5 ["stages"]
       39 JUMPIFEQKNIL                     R6 ; [+15]
       41 GETUPVAL                         R6 4
       42 GETTABLEKS                       R6 R6 K6 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       44 JUMPIFNOT                        R6 ; [+6]
       45 GETTABLEKS                       R7 R2 K7 ["rig_type"]
       47 JUMPIFEQKS                       R7 K8 ["non_humanoid"] ; [+2]
       49 LOADB                            R6 0 +1
       50 LOADB                            R6 1
       51 JUMPIFNOT                        R6 ; [+3]
       52 NEWTABLE                         R5 0 0
       54 JUMP                             ; [+2]
       55 GETTABLEKS                       R5 R2 K5 ["stages"]
       57 JUMPIFEQKNIL                     R5 ; [+24]
       59 NEWCLOSURE                       R6 P1
       60 CAPTURE                          UPVAL U0
       61 CAPTURE                          UPVAL U1
       62 CAPTURE                          UPVAL U5
       63 CAPTURE                          VAL R2
       64 FASTPCALL                        pcall 1 ; [+2]
       65 GETIMPORT                        R5 K2 [pcall]
       67 CALL                             R5 1 2
       68 JUMPIFNOT                        R5 ; [+13]
       69 LENGTH                           R7 R6
       70 LOADN                            R8 0
       71 JUMPIFNOTLT                      R8 R7 ; [+10]
       73 LOADK                            R7 K9 ["Warning: the selected stages need %*, which the model does not have. Auto-setup may fail or give an incomplete result.\n%*"]
       74 GETUPVAL                         R9 6
       75 MOVE                             R10 R6
       76 CALL                             R9 1 1
       77 MOVE                             R10 R4
       78 NAMECALL                         R7 R7 K10 ["format"]
       80 CALL                             R7 3 1
       81 MOVE                             R4 R7
       82 DUPTABLE                         R5 K14 [{["shouldConfirm"] = True, ["warningMessage"]}]
       83 SETTABLEKS                       R4 R5 K13 ["warningMessage"]
       85 RETURN                           R5 1

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETTABLEKS                       R2 R0 K1 ["net"]
        4 GETTABLEKS                       R3 R0 K2 ["destroying"]
        6 NEWTABLE                         R4 0 0
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          VAL R1
       11 NEWCLOSURE                       R6 P1
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R1
       15 NEWCLOSURE                       R7 P2
       16 CAPTURE                          VAL R6
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          VAL R1
       19 NEWCLOSURE                       R8 P3
       20 CAPTURE                          VAL R4
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R6
       26 CAPTURE                          UPVAL U5
       27 NEWCLOSURE                       R9 P4
       28 CAPTURE                          VAL R4
       29 CAPTURE                          VAL R1
       30 GETUPVAL                         R10 6
       31 GETTABLEKS                       R10 R10 K3 ["invoke"]
       33 MOVE                             R11 R2
       34 LOADK                            R12 K4 ["AvatarAutoSetupTool.runAutoSetup"]
       35 CALL                             R10 2 1
       36 GETUPVAL                         R11 6
       37 GETTABLEKS                       R11 R11 K3 ["invoke"]
       39 MOVE                             R12 R2
       40 LOADK                            R13 K5 ["AvatarAutoSetupTool.cancelAutoSetup"]
       41 CALL                             R11 2 1
       42 GETUPVAL                         R12 6
       43 GETTABLEKS                       R12 R12 K3 ["invoke"]
       45 MOVE                             R13 R2
       46 LOADK                            R14 K6 ["AvatarAutoSetupTool.getClassificationPlan"]
       47 CALL                             R12 2 1
       48 GETUPVAL                         R13 6
       49 GETTABLEKS                       R13 R13 K3 ["invoke"]
       51 MOVE                             R14 R2
       52 LOADK                            R15 K7 ["AvatarAutoSetupTool.getMissingRequirements"]
       53 CALL                             R13 2 1
       54 GETUPVAL                         R14 7
       55 GETTABLEKS                       R14 R14 K8 ["new"]
       57 CALL                             R14 0 1
       58 NAMECALL                         R15 R2 K9 ["GetIdentity"]
       60 CALL                             R15 1 1
       61 GETUPVAL                         R16 8
       62 GETTABLEKS                       R16 R16 K10 ["Identity"]
       64 GETTABLEKS                       R16 R16 K11 ["Standalone"]
       66 JUMPIFEQ                         R15 R16 ; [+34]
       68 NEWCLOSURE                       R19 P5
       69 CAPTURE                          VAL R8
       70 NAMECALL                         R17 R10 K12 ["Connect"]
       72 CALL                             R17 2 -1
       73 NAMECALL                         R15 R14 K13 ["Add"]
       75 CALL                             R15 -1 0
       76 NEWCLOSURE                       R19 P6
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R1
       79 NAMECALL                         R17 R11 K12 ["Connect"]
       81 CALL                             R17 2 -1
       82 NAMECALL                         R15 R14 K13 ["Add"]
       84 CALL                             R15 -1 0
       85 NEWCLOSURE                       R19 P7
       86 CAPTURE                          VAL R5
       87 NAMECALL                         R17 R12 K12 ["Connect"]
       89 CALL                             R17 2 -1
       90 NAMECALL                         R15 R14 K13 ["Add"]
       92 CALL                             R15 -1 0
       93 NEWCLOSURE                       R19 P8
       94 CAPTURE                          VAL R7
       95 NAMECALL                         R17 R13 K12 ["Connect"]
       97 CALL                             R17 2 -1
       98 NAMECALL                         R15 R14 K13 ["Add"]
      100 CALL                             R15 -1 0
      101 NEWCLOSURE                       R17 P9
      102 CAPTURE                          VAL R14
      103 NAMECALL                         R15 R3 K14 ["Once"]
      105 CALL                             R15 2 0
      106 NEWCLOSURE                       R15 P10
      107 CAPTURE                          UPVAL U1
      108 CAPTURE                          UPVAL U9
      109 CAPTURE                          VAL R2
      110 CAPTURE                          VAL R11
      111 CAPTURE                          UPVAL U10
      112 CAPTURE                          VAL R10
      113 CAPTURE                          UPVAL U11
      114 CAPTURE                          UPVAL U12
      115 GETUPVAL                         R16 13
      116 GETTABLEKS                       R16 R16 K15 ["define"]
      118 CALL                             R16 0 1
      119 GETUPVAL                         R18 14
      120 GETTABLEKS                       R18 R18 K16 ["AvatarAutoSetup"]
      122 NAMECALL                         R16 R16 K17 ["setName"]
      124 CALL                             R16 2 1
      125 LOADK                            R18 K18 ["Rig a static Workspace Model as an R15 avatar and place the result beside it.\nPass `instance_path` whenever the Model is known; omit it only to use the\nuser's single selected Model. Do not set Selection with execute_luau.\nUsually takes 3-5 minutes."]
      126 NAMECALL                         R16 R16 K19 ["setDescription"]
      128 CALL                             R16 2 1
      129 LOADK                            R18 K20 ["instance_path"]
      130 DUPTABLE                         R19 K25 [{["type"] = "string", ["description"] = "Workspace path to the input Model, preferably from inspect_instance. Pass it whenever known; omit only for the user's single selected Model."}]
      131 NAMECALL                         R16 R16 K26 ["addOptionalArgument"]
      133 CALL                             R16 3 1
      134 LOADK                            R18 K27 ["setup_type"]
      135 DUPTABLE                         R19 K30 [{["type"] = "string", ["enum"], ["description"] = "\"Platform\" (default) creates marketplace-compatible avatars. \"Development\" creates experience-only characters such as NPCs."}]
      136 NEWTABLE                         R20 0 2
      138 LOADK                            R21 K31 ["Platform"]
      139 LOADK                            R22 K32 ["Development"]
      140 SETLIST                          R20 R21 2 [1]
      142 SETTABLEKS                       R20 R19 K28 ["enum"]
      144 NAMECALL                         R16 R16 K26 ["addOptionalArgument"]
      146 CALL                             R16 3 1
      147 LOADK                            R18 K33 ["classifications"]
      148 DUPTABLE                         R19 K37 [{["type"] = "array", ["description"] = "Labels for Models and BaseParts under the input. A Model covers every BasePart inside it. Omit to let the engine decide. Unlisted parts become Body; an R15 body with a Humanoid is skipped.", ["items"]}]
      149 DUPTABLE                         R20 K43 [{["type"] = "object", ["additionalProperties"] = False, ["properties"], ["required"]}]
      150 DUPTABLE                         R21 K47 [{"path", "uniqueId", "classification"}]
      151 DUPTABLE                         R22 K49 [{["type"] = "string", ["description"] = "Path under the input Model, such as \"Acc.Staff_Rigid\", or the full path from inspect_instance. A Model covers every BasePart inside it."}]
      152 SETTABLEKS                       R22 R21 K44 ["path"]
      154 DUPTABLE                         R22 K51 [{["type"] = "string", ["description"] = "uniqueId from inspect_instance. Required only when path matches more than one instance."}]
      155 SETTABLEKS                       R22 R21 K45 ["uniqueId"]
      157 DUPTABLE                         R22 K53 [{["type"] = "string", ["enum"], ["description"] = "Body is the avatar itself. Layered is layered clothing, including shoes. EyeLayered is eyelashes or eyebrows. Rigid is a fixed accessory like a hat."}]
      158 NEWTABLE                         R23 0 4
      160 LOADK                            R24 K54 ["Body"]
      161 LOADK                            R25 K55 ["Layered"]
      162 LOADK                            R26 K56 ["EyeLayered"]
      163 LOADK                            R27 K57 ["Rigid"]
      164 SETLIST                          R23 R24 4 [1]
      166 SETTABLEKS                       R23 R22 K28 ["enum"]
      168 SETTABLEKS                       R22 R21 K46 ["classification"]
      170 SETTABLEKS                       R21 R20 K41 ["properties"]
      172 NEWTABLE                         R21 0 2
      174 LOADK                            R22 K44 ["path"]
      175 LOADK                            R23 K46 ["classification"]
      176 SETLIST                          R21 R22 2 [1]
      178 SETTABLEKS                       R21 R20 K42 ["required"]
      180 SETTABLEKS                       R20 R19 K36 ["items"]
      182 NAMECALL                         R16 R16 K26 ["addOptionalArgument"]
      184 CALL                             R16 3 1
      185 GETUPVAL                         R17 1
      186 GETTABLEKS                       R17 R17 K58 ["FFlagAssistantAvatarAutoSetupModular"]
      188 JUMPIFNOT                        R17 ; [+25]
      189 LOADK                            R19 K59 ["rig_type"]
      190 DUPTABLE                         R20 K61 [{["type"] = "string", ["enum"], ["description"] = "\"r15\" (default) is a standard R15 rig. \"r15_plus\" adds optional upper-torso, neck, hand, and foot joints for more articulation. \"non_humanoid\" rigs models that aren't humanoid-shaped; none of the stages run with it."}]
      191 GETUPVAL                         R22 1
      192 GETTABLEKS                       R22 R22 K62 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      194 JUMPIFNOT                        R22 ; [+8]
      195 NEWTABLE                         R21 0 3
      197 LOADK                            R22 K63 ["r15"]
      198 LOADK                            R23 K64 ["r15_plus"]
      199 LOADK                            R24 K65 ["non_humanoid"]
      200 SETLIST                          R21 R22 3 [1]
      202 JUMP                             ; [+6]
      203 NEWTABLE                         R21 0 2
      205 LOADK                            R22 K63 ["r15"]
      206 LOADK                            R23 K64 ["r15_plus"]
      207 SETLIST                          R21 R22 2 [1]
      209 SETTABLEKS                       R21 R20 K28 ["enum"]
      211 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      213 CALL                             R17 3 0
      214 GETUPVAL                         R17 1
      215 GETTABLEKS                       R17 R17 K58 ["FFlagAssistantAvatarAutoSetupModular"]
      217 JUMPIFNOT                        R17 ; [+3]
      218 GETUPVAL                         R17 1
      219 GETTABLEKS                       R17 R17 K66 ["EngineFeatureAvatarAutosetupPipelineStageSelectOption"]
      221 JUMPIFNOT                        R17 ; [+18]
      222 LOADK                            R19 K67 ["stages"]
      223 DUPTABLE                         R20 K69 [{["type"] = "array", ["description"] = "Run only these stages instead of the full setup. Omit for the full setup; an empty list runs none of them. Caging creates cages, R15Split splits the body into R15 parts, FACSShim rigs the face for animation, and ImproveFacialCaging aligns the head cage to facial features. A stage can need the output of an earlier one, or the model must already have it; the user is warned when something is missing. When classifications mark only clothing or accessories and no Body, the model gets the full setup.", ["items"]}]
      224 DUPTABLE                         R21 K70 [{["type"] = "string", ["enum"]}]
      225 NEWTABLE                         R22 0 4
      227 LOADK                            R23 K71 ["Caging"]
      228 LOADK                            R24 K72 ["R15Split"]
      229 LOADK                            R25 K73 ["FACSShim"]
      230 LOADK                            R26 K74 ["ImproveFacialCaging"]
      231 SETLIST                          R22 R23 4 [1]
      233 SETTABLEKS                       R22 R21 K28 ["enum"]
      235 SETTABLEKS                       R21 R20 K36 ["items"]
      237 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      239 CALL                             R17 3 0
      240 GETUPVAL                         R17 1
      241 GETTABLEKS                       R17 R17 K58 ["FFlagAssistantAvatarAutoSetupModular"]
      243 JUMPIF                           R17 ; [+34]
      244 LOADK                            R19 K64 ["r15_plus"]
      245 DUPTABLE                         R20 K77 [{["type"] = "boolean", ["description"] = "Add optional upper-torso, neck, hand, and foot joints for more articulation. Defaults to false."}]
      246 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      248 CALL                             R17 3 0
      249 LOADK                            R19 K78 ["align_front_angle"]
      250 DUPTABLE                         R20 K80 [{["type"] = "boolean", ["description"] = "Fix the front to negative Z. Defaults to false, which lets the engine infer it. Use true for ambiguous models that already face negative Z."}]
      251 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      253 CALL                             R17 3 0
      254 LOADK                            R19 K81 ["decal_to_dynamic_head"]
      255 DUPTABLE                         R20 K83 [{["type"] = "boolean", ["description"] = "Create a dynamic head from a 2D face Decal or texture. Defaults to false."}]
      256 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      258 CALL                             R17 3 0
      259 LOADK                            R19 K84 ["enable_additional_head_processing"]
      260 DUPTABLE                         R20 K86 [{["type"] = "boolean", ["description"] = "Align the head cage to facial features for a better makeup fit. Defaults to true."}]
      261 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      263 CALL                             R17 3 0
      264 LOADK                            R19 K87 ["reduce_triangles"]
      265 DUPTABLE                         R20 K89 [{["type"] = "boolean", ["description"] = "Development only: reduce triangles for validation. Defaults to false. Omit for Platform, which always reduces them."}]
      266 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      268 CALL                             R17 3 0
      269 GETUPVAL                         R17 1
      270 GETTABLEKS                       R17 R17 K62 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      272 JUMPIFNOT                        R17 ; [+5]
      273 LOADK                            R19 K90 ["non_humanoid_rigging"]
      274 DUPTABLE                         R20 K92 [{["type"] = "boolean", ["description"] = "Rig the model with a non-humanoid rig instead of R15, for models that aren't humanoid-shaped. Takes priority over r15_plus if both are true. Defaults to false."}]
      275 NAMECALL                         R17 R16 K26 ["addOptionalArgument"]
      277 CALL                             R17 3 0
      278 MOVE                             R19 R15
      279 NAMECALL                         R17 R16 K93 ["setHandler"]
      281 CALL                             R17 2 1
      282 LOADK                            R19 K94 ["Auto Setup Avatar"]
      283 NAMECALL                         R17 R17 K95 ["setTitle"]
      285 CALL                             R17 2 1
      286 DUPTABLE                         R19 K101 [{["title"] = "Auto Setup Avatar", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = False}]
      287 NAMECALL                         R17 R17 K102 ["setAnnotations"]
      289 CALL                             R17 2 1
      290 NAMECALL                         R17 R17 K103 ["build"]
      292 CALL                             R17 1 1
      293 DUPCLOSURE                       R18 K104 [PROTO_34]
      294 CAPTURE                          UPVAL U15
      295 CAPTURE                          UPVAL U16
      296 CAPTURE                          UPVAL U1
      297 CAPTURE                          UPVAL U17
      298 CAPTURE                          UPVAL U2
      299 CAPTURE                          UPVAL U18
      300 CAPTURE                          UPVAL U14
      301 CAPTURE                          UPVAL U19
      302 CAPTURE                          UPVAL U20
      303 DUPTABLE                         R19 K108 [{"command", "getDescription", "runToolChain"}]
      304 GETUPVAL                         R20 14
      305 GETTABLEKS                       R20 R20 K16 ["AvatarAutoSetup"]
      307 SETTABLEKS                       R20 R19 K105 ["command"]
      309 DUPCLOSURE                       R20 K109 [PROTO_35]
      310 CAPTURE                          UPVAL U21
      311 SETTABLEKS                       R20 R19 K106 ["getDescription"]
      313 SETTABLEKS                       R18 R19 K107 ["runToolChain"]
      315 DUPTABLE                         R20 K114 [{"toolCallOptions", "definition", "slashCommands", "getPreExecuteWarning"}]
      316 DUPTABLE                         R21 K117 [{["resetTimeoutOnProgress"] = True}]
      317 SETTABLEKS                       R21 R20 K110 ["toolCallOptions"]
      319 SETTABLEKS                       R17 R20 K111 ["definition"]
      321 NEWTABLE                         R21 0 1
      323 MOVE                             R22 R19
      324 SETLIST                          R21 R22 1 [1]
      326 SETTABLEKS                       R21 R20 K112 ["slashCommands"]
      328 NEWCLOSURE                       R21 P13
      329 CAPTURE                          UPVAL U9
      330 CAPTURE                          VAL R2
      331 CAPTURE                          VAL R12
      332 CAPTURE                          UPVAL U22
      333 CAPTURE                          UPVAL U1
      334 CAPTURE                          VAL R13
      335 CAPTURE                          UPVAL U12
      336 SETTABLEKS                       R21 R20 K113 ["getPreExecuteWarning"]
      338 RETURN                           R20 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Bin"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["DMNetworking"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ModelContextProtocol"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Util"]
       28 GETTABLEKS                       R6 R6 K11 ["AskInput"]
       30 GETTABLEKS                       R6 R6 K12 ["AskInputTypes"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K6 [require]
       35 GETTABLEKS                       R7 R0 K10 ["Util"]
       37 GETTABLEKS                       R7 R7 K13 ["AvatarAutoSetup"]
       39 GETTABLEKS                       R7 R7 K14 ["AvatarAutoSetupChannel"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R0 K15 ["Guest"]
       46 GETTABLEKS                       R8 R8 K16 ["Environment"]
       48 CALL                             R7 1 1
       49 GETIMPORT                        R8 K6 [require]
       51 GETTABLEKS                       R9 R0 K17 ["Flags"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K6 [require]
       56 GETTABLEKS                       R10 R0 K10 ["Util"]
       58 GETTABLEKS                       R10 R10 K18 ["InstanceChannel"]
       60 GETTABLEKS                       R10 R10 K18 ["InstanceChannel"]
       62 CALL                             R9 1 1
       63 GETIMPORT                        R10 K6 [require]
       65 GETTABLEKS                       R11 R0 K10 ["Util"]
       67 GETTABLEKS                       R11 R11 K19 ["NetworkingIdentity"]
       69 CALL                             R10 1 1
       70 GETIMPORT                        R11 K6 [require]
       72 GETTABLEKS                       R12 R0 K10 ["Util"]
       74 GETTABLEKS                       R12 R12 K20 ["SlashCommandConfiguration"]
       76 CALL                             R11 1 1
       77 GETIMPORT                        R12 K6 [require]
       79 GETTABLEKS                       R13 R0 K10 ["Util"]
       81 GETTABLEKS                       R13 R13 K21 ["TestAutomationUtils"]
       83 CALL                             R12 1 1
       84 GETIMPORT                        R13 K6 [require]
       86 GETTABLEKS                       R14 R0 K22 ["Tools"]
       88 GETTABLEKS                       R14 R14 K23 ["ToolTypes"]
       90 CALL                             R13 1 1
       91 GETIMPORT                        R14 K6 [require]
       93 GETTABLEKS                       R15 R0 K10 ["Util"]
       95 GETTABLEKS                       R15 R15 K24 ["ToolUtils"]
       97 CALL                             R14 1 1
       98 GETIMPORT                        R15 K6 [require]
      100 GETTABLEKS                       R16 R0 K25 ["Resources"]
      102 GETTABLEKS                       R16 R16 K26 ["Localization"]
      104 GETTABLEKS                       R16 R16 K27 ["Translator"]
      106 CALL                             R15 1 1
      107 GETIMPORT                        R16 K6 [require]
      109 GETTABLEKS                       R17 R0 K28 ["Types"]
      111 CALL                             R16 1 1
      112 GETTABLEKS                       R17 R3 K29 ["Remote"]
      114 GETTABLEKS                       R18 R4 K10 ["Util"]
      116 GETTABLEKS                       R18 R18 K30 ["ToolBuilder"]
      118 GETTABLEKS                       R19 R4 K10 ["Util"]
      120 GETTABLEKS                       R19 R19 K31 ["ToolResult"]
      122 GETTABLEKS                       R20 R13 K32 ["ToolNames"]
      124 GETTABLEKS                       R21 R5 K33 ["INPUT_TYPE"]
      126 GETTABLEKS                       R22 R11 K34 ["Configs"]
      128 GETTABLEKS                       R22 R22 K13 ["AvatarAutoSetup"]
      130 GETTABLEKS                       R23 R22 K35 ["row"]
      132 GETTABLEKS                       R24 R11 K36 ["AvatarAutoSetupRigType"]
      134 NEWTABLE                         R25 0 4
      136 DUPTABLE                         R26 K41 [{["stage"] = "Caging", ["row"], ["labelKey"] = "StageCaging"}]
      137 GETTABLEKS                       R27 R23 K40 ["StageCaging"]
      139 SETTABLEKS                       R27 R26 K35 ["row"]
      141 DUPTABLE                         R27 K44 [{["stage"] = "R15Split", ["row"], ["labelKey"] = "StageR15Split"}]
      142 GETTABLEKS                       R28 R23 K43 ["StageR15Split"]
      144 SETTABLEKS                       R28 R27 K35 ["row"]
      146 DUPTABLE                         R28 K47 [{["stage"] = "FACSShim", ["row"], ["labelKey"] = "StageFACSShim"}]
      147 GETTABLEKS                       R29 R23 K46 ["StageFACSShim"]
      149 SETTABLEKS                       R29 R28 K35 ["row"]
      151 DUPTABLE                         R29 K50 [{["stage"] = "ImproveFacialCaging", ["row"], ["labelKey"] = "FacialCaging"}]
      152 GETTABLEKS                       R30 R23 K51 ["StageImproveFacialCaging"]
      154 SETTABLEKS                       R30 R29 K35 ["row"]
      156 SETLIST                          R25 R26 4 [1]
      158 DUPTABLE                         R26 K61 [{["Cage"] = "a cage (or the Caging stage)", ["R15Split"] = "a body split into R15 parts (or the R15Split stage)", ["DynamicHead"] = "a DynamicHead bone under the root part", ["HeadMesh"] = "a Head_Geo mesh (or the R15Split stage)", ["HeadTexture"] = "a head texture"}]
      159 DUPCLOSURE                       R27 K62 [PROTO_0]
      160 CAPTURE                          VAL R12
      161 DUPCLOSURE                       R28 K63 [PROTO_1]
      162 CAPTURE                          VAL R15
      163 DUPCLOSURE                       R29 K64 [PROTO_2]
      164 CAPTURE                          VAL R8
      165 DUPCLOSURE                       R30 K65 [PROTO_3]
      166 CAPTURE                          VAL R8
      167 DUPCLOSURE                       R31 K66 [PROTO_4]
      168 CAPTURE                          VAL R8
      169 DUPCLOSURE                       R32 K67 [PROTO_5]
      170 CAPTURE                          VAL R25
      171 DUPCLOSURE                       R33 K68 [PROTO_6]
      172 CAPTURE                          VAL R15
      173 CAPTURE                          VAL R25
      174 CAPTURE                          VAL R28
      175 DUPCLOSURE                       R34 K69 [PROTO_7]
      176 CAPTURE                          VAL R15
      177 CAPTURE                          VAL R8
      178 CAPTURE                          VAL R28
      179 CAPTURE                          VAL R33
      180 DUPCLOSURE                       R35 K70 [PROTO_8]
      181 DUPCLOSURE                       R36 K71 [PROTO_9]
      182 CAPTURE                          VAL R34
      183 DUPCLOSURE                       R37 K72 [PROTO_10]
      184 CAPTURE                          VAL R26
      185 DUPCLOSURE                       R38 K73 [PROTO_11]
      186 CAPTURE                          VAL R8
      187 CAPTURE                          VAL R23
      188 CAPTURE                          VAL R24
      189 DUPCLOSURE                       R39 K74 [PROTO_12]
      190 CAPTURE                          VAL R23
      191 CAPTURE                          VAL R25
      192 DUPCLOSURE                       R40 K75 [PROTO_13]
      193 CAPTURE                          VAL R8
      194 DUPCLOSURE                       R41 K76 [PROTO_39]
      195 CAPTURE                          VAL R27
      196 CAPTURE                          VAL R8
      197 CAPTURE                          VAL R25
      198 CAPTURE                          VAL R9
      199 CAPTURE                          VAL R6
      200 CAPTURE                          VAL R40
      201 CAPTURE                          VAL R17
      202 CAPTURE                          VAL R2
      203 CAPTURE                          VAL R3
      204 CAPTURE                          VAL R10
      205 CAPTURE                          VAL R14
      206 CAPTURE                          VAL R19
      207 CAPTURE                          VAL R37
      208 CAPTURE                          VAL R18
      209 CAPTURE                          VAL R20
      210 CAPTURE                          VAL R23
      211 CAPTURE                          VAL R21
      212 CAPTURE                          VAL R24
      213 CAPTURE                          VAL R22
      214 CAPTURE                          VAL R5
      215 CAPTURE                          VAL R39
      216 CAPTURE                          VAL R15
      217 CAPTURE                          VAL R36
      218 RETURN                           R41 1
