PROTO_0:
        0 GETIMPORT                        R1 K2 [table.find]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["LIMBS"]
        5 MOVE                             R3 R0
        6 CALL                             R1 2 1
        7 JUMPIFEQKNIL                     R1 ; [+2]
        9 RETURN                           R0 1
       10 GETIMPORT                        R1 K6 [string.match]
       12 GETIMPORT                        R2 K8 [string.lower]
       14 MOVE                             R3 R0
       15 CALL                             R2 1 1
       16 LOADK                            R3 K9 ["%*$"]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K10 ["BODY_MESH_SUFFIX"]
       20 NAMECALL                         R3 R3 K11 ["format"]
       22 CALL                             R3 2 1
       23 CALL                             R1 2 1
       24 JUMPIFNOTEQKNIL                  R1 ; [+3]
       26 LOADNIL                          R1
       27 RETURN                           R1 1
       28 LOADN                            R3 1
       29 LENGTH                           R5 R0
       30 GETUPVAL                         R7 0
       31 GETTABLEKS                       R7 R7 K10 ["BODY_MESH_SUFFIX"]
       33 LENGTH                           R6 R7
       34 SUB                              R4 R5 R6
       35 FASTCALL3                        STRING_SUB R0 R3 R4
       37 MOVE                             R2 R0
       38 GETIMPORT                        R1 K13 [string.sub]
       40 CALL                             R1 3 1
       41 GETIMPORT                        R2 K2 [table.find]
       43 GETUPVAL                         R3 0
       44 GETTABLEKS                       R3 R3 K3 ["LIMBS"]
       46 MOVE                             R4 R1
       47 CALL                             R2 2 1
       48 JUMPIFEQKNIL                     R2 ; [+2]
       50 RETURN                           R1 1
       51 LOADNIL                          R2
       52 RETURN                           R2 1

PROTO_1:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 JUMPIFNOTEQKS                    R2 K0 ["Head"] ; [+19]
        6 GETIMPORT                        R2 K3 [string.match]
        8 GETIMPORT                        R3 K5 [string.lower]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 LOADK                            R4 K6 ["%*$"]
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K7 ["BODY_MESH_SUFFIX"]
       16 NAMECALL                         R4 R4 K8 ["format"]
       18 CALL                             R4 2 1
       19 CALL                             R2 2 1
       20 JUMPIFNOTEQKNIL                  R2 ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 NAMECALL                         R2 R0 K0 ["GetDescendants"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 LOADK                            R9 K1 ["MeshPart"]
        7 NAMECALL                         R7 R6 K2 ["IsA"]
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+12]
       11 GETUPVAL                         R7 0
       12 GETTABLEKS                       R8 R6 K3 ["Name"]
       14 CALL                             R7 1 1
       15 JUMPIFEQKNIL                     R7 ; [+7]
       17 GETTABLE                         R8 R1 R7
       18 JUMPIFEQKNIL                     R8 ; [+3]
       20 LOADNIL                          R8
       21 RETURN                           R8 1
       22 SETTABLE                         R6 R1 R7
       23 FORGLOOP                         R2 2 ; [-18]
       25 NEWTABLE                         R2 0 0
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K4 ["LIMBS"]
       30 LOADNIL                          R4
       31 LOADNIL                          R5
       32 FORGPREP                         R3
       33 GETTABLE                         R8 R1 R7
       34 JUMPIFNOTEQKNIL                  R8 ; [+3]
       36 LOADNIL                          R9
       37 RETURN                           R9 1
       38 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       40 MOVE                             R10 R2
       41 MOVE                             R11 R8
       42 GETIMPORT                        R9 K7 [table.insert]
       44 CALL                             R9 2 0
       45 FORGLOOP                         R3 2 ; [-13]
       47 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NAMECALL                         R3 R0 K0 ["GetDescendants"]
        6 CALL                             R3 1 3
        7 FORGPREP                         R3
        8 LOADK                            R10 K1 ["MeshPart"]
        9 NAMECALL                         R8 R7 K2 ["IsA"]
       11 CALL                             R8 2 1
       12 JUMPIFNOT                        R8 ; [+27]
       13 LOADK                            R10 K3 ["Accessory"]
       14 NAMECALL                         R8 R7 K4 ["FindFirstAncestorWhichIsA"]
       16 CALL                             R8 2 1
       17 JUMPIFNOTEQKNIL                  R8 ; [+22]
       19 GETUPVAL                         R8 0
       20 GETTABLEKS                       R9 R7 K5 ["Name"]
       22 CALL                             R8 1 1
       23 JUMPIFNOTEQKS                    R8 K6 ["Head"] ; [+9]
       25 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       27 MOVE                             R9 R1
       28 MOVE                             R10 R7
       29 GETIMPORT                        R8 K9 [table.insert]
       31 CALL                             R8 2 0
       32 JUMP                             ; [+7]
       33 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       35 MOVE                             R9 R2
       36 MOVE                             R10 R7
       37 GETIMPORT                        R8 K9 [table.insert]
       39 CALL                             R8 2 0
       40 FORGLOOP                         R3 2 ; [-33]
       42 RETURN                           R1 2

PROTO_4:
        0 JUMPIFEQKNIL                     R0 ; [+17]
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 LOADK                            R10 K0 ["WrapTarget"]
        7 NAMECALL                         R8 R7 K1 ["FindFirstChildWhichIsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOTEQKNIL                  R8 ; [+3]
       12 LOADB                            R8 0
       13 RETURN                           R8 1
       14 FORGLOOP                         R3 2 ; [-9]
       16 LOADB                            R3 1
       17 RETURN                           R3 1
       18 LENGTH                           R4 R2
       19 LOADN                            R5 0
       20 JUMPIFNOTLT                      R5 R4 ; [+3]
       22 MOVE                             R3 R2
       23 JUMP                             ; [+1]
       24 MOVE                             R3 R1
       25 MOVE                             R4 R3
       26 LOADNIL                          R5
       27 LOADNIL                          R6
       28 FORGPREP                         R4
       29 LOADK                            R11 K0 ["WrapTarget"]
       30 NAMECALL                         R9 R8 K1 ["FindFirstChildWhichIsA"]
       32 CALL                             R9 2 1
       33 JUMPIFEQKNIL                     R9 ; [+3]
       35 LOADB                            R9 1
       36 RETURN                           R9 1
       37 FORGLOOP                         R4 2 ; [-9]
       39 LOADB                            R4 0
       40 RETURN                           R4 1

PROTO_5:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["TextureID"]
        6 JUMPIFEQKS                       R6 K1 [""] ; [+3]
        8 LOADB                            R6 1
        9 RETURN                           R6 1
       10 LOADK                            R8 K2 ["SurfaceAppearance"]
       11 NAMECALL                         R6 R5 K3 ["FindFirstChildWhichIsA"]
       13 CALL                             R6 2 1
       14 JUMPIFEQKNIL                     R6 ; [+7]
       16 GETTABLEKS                       R7 R6 K4 ["ColorMap"]
       18 JUMPIFEQKS                       R7 K1 [""] ; [+3]
       20 LOADB                            R7 1
       21 RETURN                           R7 1
       22 FORGLOOP                         R1 2 ; [-19]
       24 LOADB                            R1 0
       25 RETURN                           R1 1

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["Parent"]
        2 JUMPIFEQKNIL                     R2 ; [+16]
        4 JUMPIFEQ                         R2 R1 ; [+14]
        6 GETIMPORT                        R3 K3 [table.find]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R5 R2 K4 ["Name"]
       11 CALL                             R3 2 1
       12 JUMPIFEQKNIL                     R3 ; [+3]
       14 LOADB                            R3 1
       15 RETURN                           R3 1
       16 GETTABLEKS                       R2 R2 K0 ["Parent"]
       18 JUMPBACK                         ; [-17]
       19 LOADB                            R3 0
       20 RETURN                           R3 1

PROTO_7:
        0 LOADB                            R1 0
        1 LOADB                            R2 0
        2 NAMECALL                         R3 R0 K0 ["GetDescendants"]
        4 CALL                             R3 1 3
        5 FORGPREP                         R3
        6 LOADK                            R10 K1 ["MeshPart"]
        7 NAMECALL                         R8 R7 K2 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+29]
       11 GETTABLEKS                       R9 R7 K3 ["Name"]
       13 LOADB                            R8 0
       14 GETUPVAL                         R10 0
       15 MOVE                             R11 R9
       16 CALL                             R10 1 1
       17 JUMPIFNOTEQKS                    R10 K4 ["Head"] ; [+19]
       19 GETIMPORT                        R10 K7 [string.match]
       21 GETIMPORT                        R11 K9 [string.lower]
       23 MOVE                             R12 R9
       24 CALL                             R11 1 1
       25 LOADK                            R12 K10 ["%*$"]
       26 GETUPVAL                         R14 1
       27 GETTABLEKS                       R14 R14 K11 ["BODY_MESH_SUFFIX"]
       29 NAMECALL                         R12 R12 K12 ["format"]
       31 CALL                             R12 2 1
       32 CALL                             R10 2 1
       33 JUMPIFNOTEQKNIL                  R10 ; [+2]
       35 LOADB                            R8 0 +1
       36 LOADB                            R8 1
       37 JUMPIFNOT                        R8 ; [+2]
       38 LOADB                            R1 1
       39 JUMP                             ; [+15]
       40 LOADK                            R10 K13 ["Bone"]
       41 NAMECALL                         R8 R7 K2 ["IsA"]
       43 CALL                             R8 2 1
       44 JUMPIFNOT                        R8 ; [+10]
       45 GETTABLEKS                       R8 R7 K3 ["Name"]
       47 JUMPIFNOTEQKS                    R8 K14 ["DynamicHead"] ; [+7]
       49 GETUPVAL                         R8 2
       50 MOVE                             R9 R7
       51 MOVE                             R10 R0
       52 CALL                             R8 2 1
       53 JUMPIFNOT                        R8 ; [+1]
       54 LOADB                            R2 1
       55 JUMPIFNOT                        R1 ; [+4]
       56 JUMPIFNOT                        R2 ; [+3]
       57 LOADB                            R8 1
       58 LOADB                            R9 1
       59 RETURN                           R8 2
       60 FORGLOOP                         R3 2 ; [-55]
       62 RETURN                           R1 2

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 2
        6 GETUPVAL                         R4 2
        7 MOVE                             R5 R0
        8 CALL                             R4 1 2
        9 DUPTABLE                         R6 K5 [{"Cage", "R15Split", "DynamicHead", "HeadMesh", "HeadTexture"}]
       10 GETUPVAL                         R7 3
       11 MOVE                             R8 R1
       12 MOVE                             R9 R4
       13 MOVE                             R10 R5
       14 CALL                             R7 3 1
       15 SETTABLEKS                       R7 R6 K0 ["Cage"]
       17 JUMPIFNOTEQKNIL                  R1 ; [+2]
       19 LOADB                            R7 0 +1
       20 LOADB                            R7 1
       21 SETTABLEKS                       R7 R6 K1 ["R15Split"]
       23 SETTABLEKS                       R3 R6 K2 ["DynamicHead"]
       25 SETTABLEKS                       R2 R6 K3 ["HeadMesh"]
       27 GETUPVAL                         R7 4
       28 LENGTH                           R9 R4
       29 LOADN                            R10 0
       30 JUMPIFNOTLT                      R10 R9 ; [+3]
       32 MOVE                             R8 R4
       33 JUMP                             ; [+1]
       34 MOVE                             R8 R5
       35 CALL                             R7 1 1
       36 SETTABLEKS                       R7 R6 K4 ["HeadTexture"]
       38 RETURN                           R6 1

PROTO_9:
        0 GETTABLE                         R3 R2 R0
        1 JUMPIFNOT                        R3 ; [+2]
        2 LOADB                            R3 1
        3 RETURN                           R3 1
        4 GETUPVAL                         R4 0
        5 GETTABLE                         R3 R4 R0
        6 LOADB                            R4 0
        7 JUMPIFEQKNIL                     R3 ; [+2]
        9 GETTABLE                         R4 R1 R3
       10 RETURN                           R4 1

PROTO_10:
        0 NEWTABLE                         R3 0 0
        2 GETUPVAL                         R7 0
        3 GETTABLE                         R4 R7 R0
        4 LOADNIL                          R5
        5 LOADNIL                          R6
        6 FORGPREP                         R4
        7 GETTABLE                         R10 R2 R8
        8 JUMPIFNOT                        R10 ; [+2]
        9 LOADB                            R9 1
       10 JUMP                             ; [+6]
       11 GETUPVAL                         R11 1
       12 GETTABLE                         R10 R11 R8
       13 LOADB                            R9 0
       14 JUMPIFEQKNIL                     R10 ; [+2]
       16 GETTABLE                         R9 R1 R10
       17 JUMPIF                           R9 ; [+2]
       18 LOADB                            R9 1
       19 SETTABLE                         R9 R3 R8
       20 FORGLOOP                         R4 2 ; [-14]
       22 RETURN                           R3 1

PROTO_11:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLE                         R8 R0 R7
        7 JUMPIFNOT                        R8 ; [+12]
        8 GETUPVAL                         R8 1
        9 GETTABLEKS                       R8 R8 K0 ["getMissingRequirementsForStage"]
       11 MOVE                             R9 R7
       12 MOVE                             R10 R0
       13 MOVE                             R11 R1
       14 CALL                             R8 3 3
       15 FORGPREP                         R8
       16 LOADB                            R13 1
       17 SETTABLE                         R13 R2 R11
       18 FORGLOOP                         R8 1 ; [-3]
       20 FORGLOOP                         R3 2 ; [-15]
       22 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_13:
        0 GETIMPORT                        R2 K2 [table.find]
        2 GETUPVAL                         R3 0
        3 MOVE                             R4 R0
        4 CALL                             R2 2 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_14:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 LOADB                            R7 0
        9 SETTABLE                         R7 R1 R6
       10 FORGLOOP                         R2 2 ; [-3]
       12 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Types"]
       22 CALL                             R2 1 1
       23 NEWTABLE                         R3 0 4
       25 LOADK                            R4 K10 ["EnableCaging"]
       26 LOADK                            R5 K11 ["EnableR15Split"]
       27 LOADK                            R6 K12 ["EnableFACSShim"]
       28 LOADK                            R7 K13 ["EnableImproveFacialCaging"]
       29 SETLIST                          R3 R4 4 [1]
       31 NEWTABLE                         R4 0 4
       33 LOADK                            R5 K10 ["EnableCaging"]
       34 LOADK                            R6 K11 ["EnableR15Split"]
       35 LOADK                            R7 K12 ["EnableFACSShim"]
       36 LOADK                            R8 K13 ["EnableImproveFacialCaging"]
       37 SETLIST                          R4 R5 4 [1]
       39 DUPTABLE                         R5 K14 [{"EnableCaging", "EnableR15Split", "EnableFACSShim", "EnableImproveFacialCaging"}]
       40 NEWTABLE                         R6 0 0
       42 SETTABLEKS                       R6 R5 K10 ["EnableCaging"]
       44 NEWTABLE                         R6 0 1
       46 LOADK                            R7 K15 ["Cage"]
       47 SETLIST                          R6 R7 1 [1]
       49 SETTABLEKS                       R6 R5 K11 ["EnableR15Split"]
       51 NEWTABLE                         R6 0 2
       53 LOADK                            R7 K16 ["DynamicHead"]
       54 LOADK                            R8 K17 ["HeadMesh"]
       55 SETLIST                          R6 R7 2 [1]
       57 SETTABLEKS                       R6 R5 K12 ["EnableFACSShim"]
       59 NEWTABLE                         R6 0 3
       61 LOADK                            R7 K15 ["Cage"]
       62 LOADK                            R8 K18 ["R15Split"]
       63 LOADK                            R9 K19 ["HeadTexture"]
       64 SETLIST                          R6 R7 3 [1]
       66 SETTABLEKS                       R6 R5 K13 ["EnableImproveFacialCaging"]
       68 DUPTABLE                         R6 K21 [{["Cage"] = "EnableCaging", ["R15Split"] = "EnableR15Split", ["DynamicHead"] = , ["HeadMesh"] = "EnableR15Split", ["HeadTexture"] = }]
       69 NEWTABLE                         R7 0 2
       71 LOADK                            R8 K22 ["RootPart"]
       72 LOADK                            R9 K23 ["HumanoidRootPart"]
       73 SETLIST                          R7 R8 2 [1]
       75 NEWTABLE                         R8 8 0
       77 DUPCLOSURE                       R9 K24 [PROTO_0]
       78 CAPTURE                          VAL R1
       79 DUPCLOSURE                       R10 K25 [PROTO_1]
       80 CAPTURE                          VAL R9
       81 CAPTURE                          VAL R1
       82 DUPCLOSURE                       R11 K26 [PROTO_2]
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R1
       85 DUPCLOSURE                       R12 K27 [PROTO_3]
       86 CAPTURE                          VAL R9
       87 DUPCLOSURE                       R13 K28 [PROTO_4]
       88 DUPCLOSURE                       R14 K29 [PROTO_5]
       89 DUPCLOSURE                       R15 K30 [PROTO_6]
       90 CAPTURE                          VAL R7
       91 DUPCLOSURE                       R16 K31 [PROTO_7]
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R1
       94 CAPTURE                          VAL R15
       95 DUPCLOSURE                       R17 K32 [PROTO_8]
       96 CAPTURE                          VAL R11
       97 CAPTURE                          VAL R16
       98 CAPTURE                          VAL R12
       99 CAPTURE                          VAL R13
      100 CAPTURE                          VAL R14
      101 SETTABLEKS                       R17 R8 K33 ["detectPresence"]
      103 DUPCLOSURE                       R17 K34 [PROTO_9]
      104 CAPTURE                          VAL R6
      105 DUPCLOSURE                       R18 K35 [PROTO_10]
      106 CAPTURE                          VAL R5
      107 CAPTURE                          VAL R6
      108 SETTABLEKS                       R18 R8 K36 ["getMissingRequirementsForStage"]
      110 DUPCLOSURE                       R18 K37 [PROTO_11]
      111 CAPTURE                          VAL R3
      112 CAPTURE                          VAL R8
      113 SETTABLEKS                       R18 R8 K38 ["getMissingRequirements"]
      115 DUPCLOSURE                       R18 K39 [PROTO_12]
      116 CAPTURE                          VAL R3
      117 SETTABLEKS                       R18 R8 K40 ["getStagesInOrder"]
      119 DUPCLOSURE                       R18 K41 [PROTO_13]
      120 CAPTURE                          VAL R4
      121 SETTABLEKS                       R18 R8 K42 ["isHumanoidOnlyStage"]
      123 DUPCLOSURE                       R18 K43 [PROTO_14]
      124 CAPTURE                          VAL R4
      125 SETTABLEKS                       R18 R8 K44 ["withoutHumanoidOnlyStages"]
      127 DUPCLOSURE                       R18 K45 [PROTO_15]
      128 CAPTURE                          VAL R6
      129 SETTABLEKS                       R18 R8 K46 ["getProducer"]
      131 RETURN                           R8 1
