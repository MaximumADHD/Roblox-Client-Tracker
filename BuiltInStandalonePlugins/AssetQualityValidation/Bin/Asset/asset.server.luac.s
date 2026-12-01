PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 NEWTABLE                         R1 0 0
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 LOADB                            R7 1
       11 SETTABLE                         R7 R1 R6
       12 FORGLOOP                         R2 2 ; [-3]
       14 NEWTABLE                         R2 0 0
       16 MOVE                             R3 R0
       17 LOADNIL                          R4
       18 LOADNIL                          R5
       19 FORGPREP                         R3
       20 LOADB                            R8 0
       21 GETTABLEKS                       R9 R7 K1 ["Parent"]
       23 JUMPIFNOT                        R9 ; [+7]
       24 GETTABLE                         R10 R1 R9
       25 JUMPIFNOT                        R10 ; [+2]
       26 LOADB                            R8 1
       27 JUMP                             ; [+3]
       28 GETTABLEKS                       R9 R9 K1 ["Parent"]
       30 JUMPBACK                         ; [-8]
       31 JUMPIF                           R8 ; [+7]
       32 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       34 MOVE                             R11 R2
       35 MOVE                             R12 R7
       36 GETIMPORT                        R10 K4 [table.insert]
       38 CALL                             R10 2 0
       39 FORGLOOP                         R3 2 ; [-20]
       41 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 JUMPIFNOT                        R4 ; [+3]
        5 NAMECALL                         R5 R4 K0 ["Disconnect"]
        7 CALL                             R5 1 0
        8 FORGLOOP                         R0 2 ; [-5]
       10 GETIMPORT                        R0 K3 [table.clear]
       12 GETUPVAL                         R1 0
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R3 K0 ["UGC_Validation"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R1 1
        6 GETIMPORT                        R2 K4 [Instance.new]
        8 LOADK                            R3 K5 ["Folder"]
        9 CALL                             R2 1 1
       10 LOADK                            R3 K0 ["UGC_Validation"]
       11 SETTABLEKS                       R3 R2 K6 ["Name"]
       13 LOADB                            R3 0
       14 SETTABLEKS                       R3 R2 K7 ["Archivable"]
       16 SETTABLEKS                       R0 R2 K8 ["Parent"]
       18 GETUPVAL                         R4 0
       19 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       21 MOVE                             R5 R2
       22 GETIMPORT                        R3 K11 [table.insert]
       24 CALL                             R3 2 0
       25 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["Parent"]
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["Parent"]
        4 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADB                            R7 1
        7 SETTABLE                         R7 R1 R6
        8 FORGLOOP                         R2 2 ; [-3]
       10 GETUPVAL                         R2 0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLE                         R7 R1 R6
       15 JUMPIF                           R7 ; [+6]
       16 NEWCLOSURE                       R8 P0
       17 CAPTURE                          VAL R6
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R7 K1 [pcall]
       21 CALL                             R7 1 0
       22 FORGLOOP                         R2 2 ; [-9]
       24 NEWTABLE                         R2 0 0
       26 MOVE                             R3 R0
       27 LOADNIL                          R4
       28 LOADNIL                          R5
       29 FORGPREP                         R3
       30 GETUPVAL                         R8 1
       31 JUMPIFNOT                        R8 ; [+42]
       32 LOADK                            R12 K2 ["UGC_Validation"]
       33 NAMECALL                         R10 R8 K3 ["FindFirstChild"]
       35 CALL                             R10 2 1
       36 JUMPIFNOT                        R10 ; [+2]
       37 MOVE                             R9 R10
       38 JUMP                             ; [+20]
       39 GETIMPORT                        R11 K6 [Instance.new]
       41 LOADK                            R12 K7 ["Folder"]
       42 CALL                             R11 1 1
       43 LOADK                            R12 K2 ["UGC_Validation"]
       44 SETTABLEKS                       R12 R11 K8 ["Name"]
       46 LOADB                            R12 0
       47 SETTABLEKS                       R12 R11 K9 ["Archivable"]
       49 SETTABLEKS                       R8 R11 K10 ["Parent"]
       51 GETUPVAL                         R13 2
       52 FASTCALL2                        TABLE_INSERT R13 R11 ; [+4]
       54 MOVE                             R14 R11
       55 GETIMPORT                        R12 K13 [table.insert]
       57 CALL                             R12 2 0
       58 MOVE                             R9 R11
       59 NEWCLOSURE                       R11 P1
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R9
       62 FASTPCALL                        pcall 1 ; [+2]
       63 GETIMPORT                        R10 K1 [pcall]
       65 CALL                             R10 1 1
       66 JUMPIFNOT                        R10 ; [+7]
       67 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       69 MOVE                             R12 R2
       70 MOVE                             R13 R7
       71 GETIMPORT                        R11 K13 [table.insert]
       73 CALL                             R11 2 0
       74 FORGLOOP                         R3 2 ; [-45]
       76 SETUPVAL                         R2 0
       77 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["MEASURE_VIS_EXCLUSIONS"]
        5 GETTABLE                         R3 R4 R0
        6 JUMPIFNOT                        R1 ; [+6]
        7 NEWTABLE                         R4 0 1
        9 MOVE                             R5 R1
       10 SETLIST                          R4 R5 1 [1]
       12 JUMP                             ; [+5]
       13 GETUPVAL                         R5 2
       14 GETTABLE                         R4 R5 R0
       15 JUMPIF                           R4 ; [+2]
       16 NEWTABLE                         R4 0 0
       18 NEWTABLE                         R5 0 0
       20 MOVE                             R6 R4
       21 LOADNIL                          R7
       22 LOADNIL                          R8
       23 FORGPREP                         R6
       24 GETUPVAL                         R11 3
       25 LOADNIL                          R12
       26 LOADNIL                          R13
       27 FORGPREP                         R11
       28 JUMPIFNOTEQ                      R14 R10 ; [+10]
       30 JUMPIF                           R2 ; [+8]
       31 FASTCALL2                        TABLE_INSERT R5 R15 ; [+5]
       33 MOVE                             R17 R5
       34 MOVE                             R18 R15
       35 GETIMPORT                        R16 K3 [table.insert]
       37 CALL                             R16 2 0
       38 JUMP                             ; [+72]
       39 LOADN                            R18 1
       40 LENGTH                           R20 R10
       41 ADDK                             R19 R20 K4 [1]
       42 FASTCALL3                        STRING_SUB R14 R18 R19
       44 MOVE                             R17 R14
       45 GETIMPORT                        R16 K7 [string.sub]
       47 CALL                             R16 3 1
       48 MOVE                             R18 R10
       49 LOADK                            R19 K8 ["_"]
       50 CONCAT                           R17 R18 R19
       51 JUMPIFNOTEQ                      R16 R17 ; [+59]
       53 LENGTH                           R19 R10
       54 ADDK                             R18 R19 K9 [2]
       55 FASTCALL2                        STRING_SUB R14 R18 ; [+4]
       57 MOVE                             R17 R14
       58 GETIMPORT                        R16 K7 [string.sub]
       60 CALL                             R16 2 1
       61 NOT                              R17 R2
       62 JUMPIF                           R17 ; [+12]
       63 LOADN                            R20 1
       64 LENGTH                           R21 R2
       65 FASTCALL3                        STRING_SUB R16 R20 R21
       67 MOVE                             R19 R16
       68 GETIMPORT                        R18 K7 [string.sub]
       70 CALL                             R18 3 1
       71 JUMPIFEQ                         R18 R2 ; [+2]
       73 LOADB                            R17 0 +1
       74 LOADB                            R17 1
       75 JUMPIFNOT                        R17 ; [+35]
       76 GETUPVAL                         R18 4
       77 GETTABLEKS                       R18 R18 K10 ["getEngineFeatureAssetQualityVisualizationShapes"]
       79 CALL                             R18 0 1
       80 JUMPIFNOT                        R18 ; [+6]
       81 GETUPVAL                         R18 1
       82 GETTABLEKS                       R18 R18 K11 ["isShapeVolumesPartForOtherMeasure"]
       84 MOVE                             R19 R16
       85 MOVE                             R20 R0
       86 CALL                             R18 2 1
       87 JUMPIF                           R18 ; [+15]
       88 JUMPIFNOT                        R3 ; [+14]
       89 MOVE                             R19 R3
       90 LOADNIL                          R20
       91 LOADNIL                          R21
       92 FORGPREP                         R19
       93 GETIMPORT                        R24 K13 [string.find]
       95 MOVE                             R25 R16
       96 MOVE                             R26 R22
       97 CALL                             R24 2 1
       98 JUMPIFNOT                        R24 ; [+2]
       99 LOADB                            R18 1
      100 JUMP                             ; [+2]
      101 FORGLOOP                         R19 1 ; [-9]
      103 JUMPIF                           R18 ; [+7]
      104 FASTCALL2                        TABLE_INSERT R5 R15 ; [+5]
      106 MOVE                             R20 R5
      107 MOVE                             R21 R15
      108 GETIMPORT                        R19 K3 [table.insert]
      110 CALL                             R19 2 0
      111 FORGLOOP                         R11 2 ; [-84]
      113 FORGLOOP                         R6 2 ; [-90]
      115 RETURN                           R5 1

PROTO_7:
        0 JUMPIF                           R0 ; [+5]
        1 GETUPVAL                         R1 0
        2 NEWTABLE                         R2 0 0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R0
        9 LOADNIL                          R4
       10 CALL                             R2 2 1
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 JUMPIFNOT                        R3 ; [+1]
        3 RETURN                           R3 1
        4 GETIMPORT                        R4 K2 [Instance.new]
        6 LOADK                            R5 K3 ["Part"]
        7 CALL                             R4 1 1
        8 SETTABLEKS                       R0 R4 K4 ["Name"]
       10 LOADB                            R5 1
       11 SETTABLEKS                       R5 R4 K5 ["Anchored"]
       13 LOADB                            R5 0
       14 SETTABLEKS                       R5 R4 K6 ["CanCollide"]
       16 LOADB                            R5 0
       17 SETTABLEKS                       R5 R4 K7 ["CanQuery"]
       19 LOADB                            R5 0
       20 SETTABLEKS                       R5 R4 K8 ["CanTouch"]
       22 LOADN                            R5 1
       23 SETTABLEKS                       R5 R4 K9 ["Transparency"]
       25 LOADK                            R5 K10 [{0.01, 0.01, 0.01}]
       26 SETTABLEKS                       R5 R4 K11 ["Size"]
       28 SETTABLEKS                       R1 R4 K12 ["CFrame"]
       30 LOADB                            R5 0
       31 SETTABLEKS                       R5 R4 K13 ["Archivable"]
       33 LOADNIL                          R5
       34 SETTABLEKS                       R5 R4 K14 ["Parent"]
       36 GETUPVAL                         R5 0
       37 SETTABLE                         R4 R5 R0
       38 RETURN                           R4 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Destroy"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 GETUPVAL                         R0 1
       10 LOADNIL                          R1
       11 LOADNIL                          R2
       12 FORGPREP                         R0
       13 NAMECALL                         R5 R4 K0 ["Destroy"]
       15 CALL                             R5 1 0
       16 FORGLOOP                         R0 2 ; [-4]
       18 GETUPVAL                         R0 2
       19 LOADNIL                          R1
       20 LOADNIL                          R2
       21 FORGPREP                         R0
       22 NAMECALL                         R5 R4 K0 ["Destroy"]
       24 CALL                             R5 1 0
       25 FORGLOOP                         R0 2 ; [-4]
       27 GETIMPORT                        R0 K3 [table.clear]
       29 GETUPVAL                         R1 2
       30 CALL                             R0 1 0
       31 GETIMPORT                        R0 K3 [table.clear]
       33 GETUPVAL                         R1 0
       34 CALL                             R0 1 0
       35 GETIMPORT                        R0 K3 [table.clear]
       37 GETUPVAL                         R1 3
       38 CALL                             R0 1 0
       39 GETIMPORT                        R0 K3 [table.clear]
       41 GETUPVAL                         R1 4
       42 CALL                             R0 1 0
       43 GETIMPORT                        R0 K3 [table.clear]
       45 GETUPVAL                         R1 1
       46 CALL                             R0 1 0
       47 NEWTABLE                         R0 0 0
       49 SETUPVAL                         R0 5
       50 LOADNIL                          R0
       51 SETUPVAL                         R0 6
       52 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["instance3DMesh"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETTABLEKS                       R2 R0 K1 ["instanceVisualizationData"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 LENGTH                           R3 R2
       11 JUMPIFNOTEQKN                    R3 K2 [0] ; [+3]
       13 LOADNIL                          R3
       14 RETURN                           R3 1
       15 NAMECALL                         R3 R1 K3 ["GetVertices"]
       17 CALL                             R3 1 1
       18 GETIMPORT                        R4 K6 [Instance.new]
       20 LOADK                            R5 K7 ["Part"]
       21 CALL                             R4 1 1
       22 GETTABLEKS                       R7 R0 K9 ["stateName"]
       24 ORK                              R6 R7 K8 ["ValidationMesh"]
       25 FASTCALL1                        TOSTRING R6 ; [+2]
       26 GETIMPORT                        R5 K11 [tostring]
       28 CALL                             R5 1 1
       29 SETTABLEKS                       R5 R4 K12 ["Name"]
       31 LOADB                            R5 1
       32 SETTABLEKS                       R5 R4 K13 ["Anchored"]
       34 LOADB                            R5 0
       35 SETTABLEKS                       R5 R4 K14 ["CanCollide"]
       37 LOADB                            R5 0
       38 SETTABLEKS                       R5 R4 K15 ["CanQuery"]
       40 LOADB                            R5 0
       41 SETTABLEKS                       R5 R4 K16 ["CanTouch"]
       43 LOADN                            R5 1
       44 SETTABLEKS                       R5 R4 K17 ["Transparency"]
       46 LOADK                            R5 K18 [{0.01, 0.01, 0.01}]
       47 SETTABLEKS                       R5 R4 K19 ["Size"]
       49 LOADB                            R5 0
       50 SETTABLEKS                       R5 R4 K20 ["Archivable"]
       52 GETIMPORT                        R5 K22 [pcall]
       54 GETUPVAL                         R6 0
       55 GETTABLEKS                       R6 R6 K23 ["build"]
       57 DUPTABLE                         R7 K28 [{"editableMesh", "vertexIds", "indices", "adornee"}]
       58 SETTABLEKS                       R1 R7 K24 ["editableMesh"]
       60 SETTABLEKS                       R3 R7 K25 ["vertexIds"]
       62 SETTABLEKS                       R2 R7 K26 ["indices"]
       64 SETTABLEKS                       R4 R7 K27 ["adornee"]
       66 CALL                             R5 2 2
       67 JUMPIF                           R5 ; [+5]
       68 GETIMPORT                        R7 K30 [warn]
       70 LOADK                            R8 K31 ["[AssetQualityValidation] VertexIncidentEdges failed:"]
       71 MOVE                             R9 R6
       72 CALL                             R7 2 0
       73 GETIMPORT                        R7 K22 [pcall]
       75 GETUPVAL                         R8 1
       76 GETTABLEKS                       R8 R8 K23 ["build"]
       78 DUPTABLE                         R9 K28 [{"editableMesh", "vertexIds", "indices", "adornee"}]
       79 SETTABLEKS                       R1 R9 K24 ["editableMesh"]
       81 SETTABLEKS                       R3 R9 K25 ["vertexIds"]
       83 SETTABLEKS                       R2 R9 K26 ["indices"]
       85 SETTABLEKS                       R4 R9 K27 ["adornee"]
       87 CALL                             R7 2 2
       88 JUMPIF                           R7 ; [+5]
       89 GETIMPORT                        R9 K30 [warn]
       91 LOADK                            R10 K32 ["[AssetQualityValidation] VertexSphereMarkers failed:"]
       92 MOVE                             R11 R8
       93 CALL                             R9 2 0
       94 GETIMPORT                        R9 K22 [pcall]
       96 GETUPVAL                         R10 2
       97 GETTABLEKS                       R10 R10 K23 ["build"]
       99 DUPTABLE                         R11 K28 [{"editableMesh", "vertexIds", "indices", "adornee"}]
      100 SETTABLEKS                       R1 R11 K24 ["editableMesh"]
      102 SETTABLEKS                       R3 R11 K25 ["vertexIds"]
      104 SETTABLEKS                       R2 R11 K26 ["indices"]
      106 SETTABLEKS                       R4 R11 K27 ["adornee"]
      108 CALL                             R9 2 2
      109 JUMPIF                           R9 ; [+5]
      110 GETIMPORT                        R11 K30 [warn]
      112 LOADK                            R12 K33 ["[AssetQualityValidation] FaceColorHeatmap failed:"]
      113 MOVE                             R13 R10
      114 CALL                             R11 2 0
      115 RETURN                           R4 1

PROTO_11:
        0 GETUPVAL                         R0 1
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 2
        6 CALL                             R0 0 1
        7 NEWTABLE                         R1 0 0
        9 MOVE                             R2 R0
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 DUPTABLE                         R9 K4 [{"Name", "ClassName", "IsLayered"}]
       14 GETTABLEKS                       R10 R6 K1 ["Name"]
       16 SETTABLEKS                       R10 R9 K1 ["Name"]
       18 GETTABLEKS                       R10 R6 K2 ["ClassName"]
       20 SETTABLEKS                       R10 R9 K2 ["ClassName"]
       22 GETUPVAL                         R11 3
       23 GETTABLEKS                       R11 R11 K5 ["getFFlagAQVFollowup"]
       25 CALL                             R11 0 1
       26 JUMPIFNOT                        R11 ; [+15]
       27 LOADK                            R13 K6 ["Accessory"]
       28 NAMECALL                         R11 R6 K7 ["IsA"]
       30 CALL                             R11 2 1
       31 JUMPIFNOT                        R11 ; [+10]
       32 LOADK                            R13 K8 ["WrapLayer"]
       33 LOADB                            R14 1
       34 NAMECALL                         R11 R6 K9 ["FindFirstChildWhichIsA"]
       36 CALL                             R11 3 1
       37 JUMPIFNOTEQKNIL                  R11 ; [+2]
       39 LOADB                            R10 0 +1
       40 LOADB                            R10 1
       41 JUMP                             ; [+1]
       42 LOADNIL                          R10
       43 SETTABLEKS                       R10 R9 K3 ["IsLayered"]
       45 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       47 MOVE                             R8 R1
       48 GETIMPORT                        R7 K12 [table.insert]
       50 CALL                             R7 2 0
       51 FORGLOOP                         R2 2 ; [-39]
       53 GETIMPORT                        R2 K14 [plugin]
       55 LOADK                            R4 K15 ["SetStateAndRefresh"]
       56 NEWTABLE                         R5 4 0
       58 GETUPVAL                         R8 0
       59 GETTABLEN                        R7 R8 1
       60 JUMPIFNOT                        R7 ; [+5]
       61 GETUPVAL                         R7 0
       62 GETTABLEN                        R6 R7 1
       63 GETTABLEKS                       R6 R6 K2 ["ClassName"]
       65 JUMPIF                           R6 ; [+1]
       66 LOADNIL                          R6
       67 SETTABLEKS                       R6 R5 K2 ["ClassName"]
       69 GETUPVAL                         R8 0
       70 GETTABLEN                        R7 R8 1
       71 JUMPIFNOT                        R7 ; [+5]
       72 GETUPVAL                         R7 0
       73 GETTABLEN                        R6 R7 1
       74 GETTABLEKS                       R6 R6 K1 ["Name"]
       76 JUMPIF                           R6 ; [+1]
       77 LOADNIL                          R6
       78 SETTABLEKS                       R6 R5 K1 ["Name"]
       80 SETTABLEKS                       R1 R5 K16 ["selectedModels"]
       82 NAMECALL                         R2 R2 K17 ["Invoke"]
       84 CALL                             R2 3 0
       85 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTEQ                      R0 R1 ; [+26]
        4 GETUPVAL                         R0 2
        5 JUMPIFNOT                        R0 ; [+23]
        6 GETUPVAL                         R0 1
        7 ADDK                             R0 R0 K0 [1]
        8 SETUPVAL                         R0 1
        9 LOADB                            R0 0
       10 SETUPVAL                         R0 2
       11 GETIMPORT                        R0 K2 [plugin]
       13 LOADK                            R2 K3 ["SetStateAndRefresh"]
       14 NEWTABLE                         R3 2 0
       16 LOADB                            R4 0
       17 SETTABLEKS                       R4 R3 K4 ["isValidationRunning"]
       19 NEWTABLE                         R4 0 1
       21 DUPTABLE                         R5 K11 [{["entryIndex"] = 1, ["groupKey"] = "Error", ["validationEnum"] = "Validation timed out. Please try again.", ["severity"] = "Error"}]
       22 SETLIST                          R4 R5 1 [1]
       24 SETTABLEKS                       R4 R3 K12 ["validationEntries"]
       26 NAMECALL                         R0 R0 K13 ["Invoke"]
       28 CALL                             R0 3 0
       29 RETURN                           R0 0

PROTO_13:
        0 LOADK                            R3 K0 ["_OuterCage$"]
        1 LOADK                            R4 K1 [""]
        2 NAMECALL                         R1 R0 K2 ["gsub"]
        4 CALL                             R1 3 1
        5 LOADK                            R3 K3 ["_InnerCage$"]
        6 LOADK                            R4 K1 [""]
        7 NAMECALL                         R1 R1 K2 ["gsub"]
        9 CALL                             R1 3 1
       10 GETIMPORT                        R2 K6 [string.split]
       12 MOVE                             R3 R1
       13 LOADK                            R4 K7 ["_"]
       14 CALL                             R2 2 1
       15 LOADNIL                          R3
       16 LENGTH                           R4 R2
       17 LOADN                            R5 0
       18 JUMPIFNOTLT                      R5 R4 ; [+25]
       20 GETIMPORT                        R4 K10 [table.concat]
       22 MOVE                             R5 R2
       23 LOADK                            R6 K7 ["_"]
       24 CALL                             R4 2 1
       25 GETUPVAL                         R5 0
       26 MOVE                             R7 R4
       27 LOADB                            R8 1
       28 NAMECALL                         R5 R5 K11 ["FindFirstChild"]
       30 CALL                             R5 3 1
       31 JUMPIFNOT                        R5 ; [+7]
       32 LOADK                            R8 K12 ["BasePart"]
       33 NAMECALL                         R6 R5 K13 ["IsA"]
       35 CALL                             R6 2 1
       36 JUMPIFNOT                        R6 ; [+2]
       37 MOVE                             R3 R5
       38 JUMP                             ; [+5]
       39 GETIMPORT                        R6 K15 [table.remove]
       41 MOVE                             R7 R2
       42 CALL                             R6 1 0
       43 JUMPBACK                         ; [-28]
       44 JUMPIFNOT                        R3 ; [+27]
       45 LOADK                            R6 K16 ["MeshPart"]
       46 NAMECALL                         R4 R3 K13 ["IsA"]
       48 CALL                             R4 2 1
       49 JUMPIFNOT                        R4 ; [+22]
       50 GETTABLEKS                       R4 R3 K17 ["MeshSize"]
       52 LOADNIL                          R5
       53 GETTABLEKS                       R6 R4 K18 ["Magnitude"]
       55 LOADN                            R7 0
       56 JUMPIFNOTLT                      R7 R6 ; [+4]
       58 GETTABLEKS                       R6 R3 K19 ["Size"]
       60 DIV                              R5 R6 R4
       61 GETUPVAL                         R6 1
       62 JUMPIFNOT                        R6 ; [+4]
       63 GETUPVAL                         R6 2
       64 MOVE                             R7 R3
       65 MOVE                             R8 R5
       66 RETURN                           R6 3
       67 GETTABLEKS                       R6 R3 K20 ["CFrame"]
       69 MOVE                             R7 R3
       70 MOVE                             R8 R5
       71 RETURN                           R6 3
       72 JUMPIFNOT                        R3 ; [+4]
       73 GETUPVAL                         R4 2
       74 MOVE                             R5 R3
       75 LOADNIL                          R6
       76 RETURN                           R4 3
       77 GETUPVAL                         R4 2
       78 GETUPVAL                         R5 3
       79 LOADNIL                          R6
       80 RETURN                           R4 3

PROTO_14:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 ADDK                             R1 R1 K0 [1]
        5 SETUPVAL                         R1 1
        6 GETUPVAL                         R1 1
        7 LOADB                            R2 1
        8 SETUPVAL                         R2 0
        9 GETIMPORT                        R2 K2 [plugin]
       11 LOADK                            R4 K3 ["SetStateAndRefresh"]
       12 NEWTABLE                         R5 2 0
       14 LOADB                            R6 1
       15 SETTABLEKS                       R6 R5 K4 ["isValidationRunning"]
       17 LOADB                            R6 0
       18 SETTABLEKS                       R6 R5 K5 ["validationCompleted"]
       20 NAMECALL                         R2 R2 K6 ["Invoke"]
       22 CALL                             R2 3 0
       23 GETIMPORT                        R2 K9 [task.delay]
       25 GETUPVAL                         R3 2
       26 GETTABLEKS                       R3 R3 K10 ["getFIntAssetQualityValidationTimeoutSeconds"]
       28 CALL                             R3 0 1
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          VAL R1
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          UPVAL U0
       33 CALL                             R2 2 0
       34 FASTCALL1                        TYPEOF R0 ; [+3]
       35 MOVE                             R4 R0
       36 GETIMPORT                        R3 K12 [typeof]
       38 CALL                             R3 1 1
       39 JUMPIFNOTEQKS                    R3 K13 ["table"] ; [+12]
       41 GETTABLEKS                       R4 R0 K14 ["models"]
       43 FASTCALL1                        TYPEOF R4 ; [+2]
       44 GETIMPORT                        R3 K12 [typeof]
       46 CALL                             R3 1 1
       47 JUMPIFNOTEQKS                    R3 K13 ["table"] ; [+4]
       49 GETTABLEKS                       R2 R0 K14 ["models"]
       51 JUMP                             ; [+2]
       52 NEWTABLE                         R2 0 0
       54 GETUPVAL                         R3 3
       55 CALL                             R3 0 1
       56 LENGTH                           R4 R3
       57 JUMPIFNOTEQKN                    R4 K15 [0] ; [+19]
       59 GETIMPORT                        R4 K17 [warn]
       61 LOADK                            R5 K18 ["[AssetQualityValidation] RunValidation requires at least one instance to be selected in the workspace"]
       62 CALL                             R4 1 0
       63 LOADB                            R4 0
       64 SETUPVAL                         R4 0
       65 GETIMPORT                        R4 K2 [plugin]
       67 LOADK                            R6 K3 ["SetStateAndRefresh"]
       68 NEWTABLE                         R7 1 0
       70 LOADB                            R8 0
       71 SETTABLEKS                       R8 R7 K4 ["isValidationRunning"]
       73 NAMECALL                         R4 R4 K6 ["Invoke"]
       75 CALL                             R4 3 0
       76 RETURN                           R0 0
       77 LENGTH                           R4 R2
       78 LENGTH                           R5 R3
       79 JUMPIFEQ                         R4 R5 ; [+19]
       81 GETIMPORT                        R4 K17 [warn]
       83 LOADK                            R5 K19 ["[AssetQualityValidation] selection changed since the dialog opened; reopen UGC Validation and resubmit"]
       84 CALL                             R4 1 0
       85 LOADB                            R4 0
       86 SETUPVAL                         R4 0
       87 GETIMPORT                        R4 K2 [plugin]
       89 LOADK                            R6 K3 ["SetStateAndRefresh"]
       90 NEWTABLE                         R7 1 0
       92 LOADB                            R8 0
       93 SETTABLEKS                       R8 R7 K4 ["isValidationRunning"]
       95 NAMECALL                         R4 R4 K6 ["Invoke"]
       97 CALL                             R4 3 0
       98 RETURN                           R0 0
       99 MOVE                             R4 R3
      100 LOADNIL                          R5
      101 LOADNIL                          R6
      102 FORGPREP                         R4
      103 GETTABLE                         R9 R2 R7
      104 JUMPIFNOT                        R9 ; [+12]
      105 GETTABLEKS                       R10 R9 K20 ["Name"]
      107 GETTABLEKS                       R11 R8 K20 ["Name"]
      109 JUMPIFNOTEQ                      R10 R11 ; [+7]
      111 GETTABLEKS                       R10 R9 K21 ["ClassName"]
      113 GETTABLEKS                       R11 R8 K21 ["ClassName"]
      115 JUMPIFEQ                         R10 R11 ; [+19]
      117 GETIMPORT                        R10 K17 [warn]
      119 LOADK                            R11 K19 ["[AssetQualityValidation] selection changed since the dialog opened; reopen UGC Validation and resubmit"]
      120 CALL                             R10 1 0
      121 LOADB                            R10 0
      122 SETUPVAL                         R10 0
      123 GETIMPORT                        R10 K2 [plugin]
      125 LOADK                            R12 K3 ["SetStateAndRefresh"]
      126 NEWTABLE                         R13 1 0
      128 LOADB                            R14 0
      129 SETTABLEKS                       R14 R13 K4 ["isValidationRunning"]
      131 NAMECALL                         R10 R10 K6 ["Invoke"]
      133 CALL                             R10 3 0
      134 RETURN                           R0 0
      135 FORGLOOP                         R4 2 ; [-33]
      137 FASTCALL1                        TYPEOF R0 ; [+3]
      138 MOVE                             R6 R0
      139 GETIMPORT                        R5 K12 [typeof]
      141 CALL                             R5 1 1
      142 JUMPIFNOTEQKS                    R5 K13 ["table"] ; [+12]
      144 GETTABLEKS                       R6 R0 K22 ["allowedBundleTypeSettings"]
      146 FASTCALL1                        TYPEOF R6 ; [+2]
      147 GETIMPORT                        R5 K12 [typeof]
      149 CALL                             R5 1 1
      150 JUMPIFNOTEQKS                    R5 K13 ["table"] ; [+4]
      152 GETTABLEKS                       R4 R0 K22 ["allowedBundleTypeSettings"]
      154 JUMP                             ; [+2]
      155 NEWTABLE                         R4 0 0
      157 MOVE                             R5 R2
      158 LOADNIL                          R6
      159 LOADNIL                          R7
      160 FORGPREP                         R5
      161 GETTABLE                         R10 R3 R8
      162 GETTABLEKS                       R11 R9 K23 ["assetTypeId"]
      164 LOADB                            R12 0
      165 FASTCALL1                        TYPEOF R11 ; [+3]
      166 MOVE                             R14 R11
      167 GETIMPORT                        R13 K12 [typeof]
      169 CALL                             R13 1 1
      170 JUMPIFNOTEQKS                    R13 K24 ["string"] ; [+5]
      172 JUMPIFNOTEQKS                    R11 K25 ["bundle:Body"] ; [+3]
      174 LOADB                            R12 1
      175 JUMP                             ; [+25]
      176 FASTCALL1                        TYPEOF R11 ; [+3]
      177 MOVE                             R14 R11
      178 GETIMPORT                        R13 K12 [typeof]
      180 CALL                             R13 1 1
      181 JUMPIFNOTEQKS                    R13 K24 ["string"] ; [+5]
      183 JUMPIFNOTEQKS                    R11 K26 ["bundle:DynamicHead"] ; [+3]
      185 LOADB                            R12 1
      186 JUMP                             ; [+14]
      187 FASTCALL1                        TYPEOF R11 ; [+3]
      188 MOVE                             R14 R11
      189 GETIMPORT                        R13 K12 [typeof]
      191 CALL                             R13 1 1
      192 JUMPIFNOTEQKS                    R13 K27 ["number"] ; [+8]
      194 GETIMPORT                        R13 K31 [Enum.AssetType.DynamicHead]
      196 GETTABLEKS                       R13 R13 K32 ["Value"]
      198 JUMPIFNOTEQ                      R11 R13 ; [+2]
      200 LOADB                            R12 1
      201 JUMPIFNOT                        R12 ; [+2]
      202 LOADK                            R13 K33 ["Model"]
      203 JUMP                             ; [+1]
      204 LOADK                            R13 K34 ["Accessory"]
      205 MOVE                             R16 R13
      206 NAMECALL                         R14 R10 K35 ["IsA"]
      208 CALL                             R14 2 1
      209 JUMPIF                           R14 ; [+32]
      210 LOADB                            R15 0
      211 SETUPVAL                         R15 0
      212 GETIMPORT                        R15 K2 [plugin]
      214 LOADK                            R17 K3 ["SetStateAndRefresh"]
      215 NEWTABLE                         R18 2 0
      217 LOADB                            R19 0
      218 SETTABLEKS                       R19 R18 K4 ["isValidationRunning"]
      220 NEWTABLE                         R19 0 1
      222 DUPTABLE                         R20 K41 [{["entryIndex"] = 1, ["groupKey"] = "Error", ["validationEnum"], ["severity"] = "Error"}]
      223 LOADK                            R21 K42 ["Incorrect instance type: expected %* for \"%*\" but got %*."]
      224 MOVE                             R23 R13
      225 GETTABLEKS                       R24 R10 K20 ["Name"]
      227 GETTABLEKS                       R25 R10 K21 ["ClassName"]
      229 NAMECALL                         R21 R21 K43 ["format"]
      231 CALL                             R21 4 1
      232 SETTABLEKS                       R21 R20 K39 ["validationEnum"]
      234 SETLIST                          R19 R20 1 [1]
      236 SETTABLEKS                       R19 R18 K44 ["validationEntries"]
      238 NAMECALL                         R15 R15 K6 ["Invoke"]
      240 CALL                             R15 3 0
      241 RETURN                           R0 0
      242 FORGLOOP                         R5 2 ; [-82]
      244 GETUPVAL                         R5 2
      245 GETTABLEKS                       R5 R5 K45 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      247 CALL                             R5 0 1
      248 NEWTABLE                         R6 0 0
      250 NEWTABLE                         R7 0 0
      252 LOADB                            R8 0
      253 JUMPIFNOT                        R5 ; [+7]
      254 GETUPVAL                         R9 4
      255 GETTABLEKS                       R9 R9 K46 ["isBodyBundleSelected"]
      257 MOVE                             R10 R2
      258 CALL                             R9 1 1
      259 MOVE                             R8 R9
      260 JUMP                             ; [+10]
      261 GETUPVAL                         R9 4
      262 GETTABLEKS                       R9 R9 K47 ["buildValidationInputs"]
      264 MOVE                             R10 R3
      265 MOVE                             R11 R2
      266 MOVE                             R12 R4
      267 CALL                             R9 3 3
      268 MOVE                             R6 R9
      269 MOVE                             R7 R10
      270 MOVE                             R8 R11
      271 JUMPIFNOT                        R5 ; [+2]
      272 LOADNIL                          R9
      273 JUMP                             ; [+5]
      274 GETUPVAL                         R9 4
      275 GETTABLEKS                       R9 R9 K48 ["buildValidationSettings"]
      277 MOVE                             R10 R8
      278 CALL                             R9 1 1
      279 GETUPVAL                         R10 5
      280 CALL                             R10 0 0
      281 GETIMPORT                        R10 K2 [plugin]
      283 LOADK                            R12 K3 ["SetStateAndRefresh"]
      284 NEWTABLE                         R13 1 0
      286 NEWTABLE                         R14 0 0
      288 SETTABLEKS                       R14 R13 K44 ["validationEntries"]
      290 NAMECALL                         R10 R10 K6 ["Invoke"]
      292 CALL                             R10 3 0
      293 GETTABLEN                        R10 R3 1
      294 SETUPVAL                         R10 6
      295 GETIMPORT                        R11 K51 [CFrame.new]
      297 CALL                             R11 0 1
      298 LOADB                            R12 0
      299 JUMPIF                           R8 ; [+8]
      300 JUMPIFNOT                        R5 ; [+7]
      301 GETUPVAL                         R13 4
      302 GETTABLEKS                       R13 R13 K52 ["isDynamicHeadSelected"]
      304 MOVE                             R14 R2
      305 CALL                             R13 1 1
      306 MOVE                             R12 R13
      307 JUMP                             ; [+15]
      308 JUMPIF                           R8 ; [+14]
      309 MOVE                             R13 R7
      310 LOADNIL                          R14
      311 LOADNIL                          R15
      312 FORGPREP                         R13
      313 GETIMPORT                        R18 K31 [Enum.AssetType.DynamicHead]
      315 GETTABLEKS                       R18 R18 K32 ["Value"]
      317 JUMPIFNOTEQ                      R17 R18 ; [+3]
      319 LOADB                            R12 1
      320 JUMP                             ; [+2]
      321 FORGLOOP                         R13 2 ; [-9]
      323 JUMPIFNOT                        R12 ; [+14]
      324 LOADK                            R15 K53 ["Head"]
      325 LOADB                            R16 1
      326 NAMECALL                         R13 R10 K54 ["FindFirstChild"]
      328 CALL                             R13 3 1
      329 JUMPIFNOT                        R13 ; [+28]
      330 LOADK                            R16 K55 ["BasePart"]
      331 NAMECALL                         R14 R13 K35 ["IsA"]
      333 CALL                             R14 2 1
      334 JUMPIFNOT                        R14 ; [+23]
      335 GETTABLEKS                       R11 R13 K49 ["CFrame"]
      337 JUMP                             ; [+20]
      338 LOADK                            R15 K33 ["Model"]
      339 NAMECALL                         R13 R10 K35 ["IsA"]
      341 CALL                             R13 2 1
      342 JUMPIFNOT                        R13 ; [+8]
      343 GETTABLEKS                       R13 R10 K56 ["PrimaryPart"]
      345 JUMPIFNOT                        R13 ; [+5]
      346 GETTABLEKS                       R13 R10 K56 ["PrimaryPart"]
      348 GETTABLEKS                       R11 R13 K49 ["CFrame"]
      350 JUMP                             ; [+7]
      351 LOADK                            R15 K55 ["BasePart"]
      352 NAMECALL                         R13 R10 K35 ["IsA"]
      354 CALL                             R13 2 1
      355 JUMPIFNOT                        R13 ; [+2]
      356 GETTABLEKS                       R11 R10 K49 ["CFrame"]
      358 NEWCLOSURE                       R13 P1
      359 CAPTURE                          VAL R10
      360 CAPTURE                          REF R8
      361 CAPTURE                          REF R11
      362 CAPTURE                          VAL R10
      363 JUMPIFNOT                        R5 ; [+7]
      364 GETUPVAL                         R14 4
      365 GETTABLEKS                       R14 R14 K57 ["validateViaUploadUtil"]
      367 MOVE                             R15 R3
      368 MOVE                             R16 R2
      369 CALL                             R14 2 1
      370 JUMP                             ; [+7]
      371 GETUPVAL                         R14 7
      372 MOVE                             R16 R6
      373 MOVE                             R17 R7
      374 MOVE                             R18 R9
      375 NAMECALL                         R14 R14 K58 ["FetchAssetQualityValidationEntriesFromModelsAsync"]
      377 CALL                             R14 4 1
      378 MOVE                             R15 R6
      379 LOADNIL                          R16
      380 LOADNIL                          R17
      381 FORGPREP                         R15
      382 JUMPIFEQ                         R19 R10 ; [+4]
      384 NAMECALL                         R20 R19 K59 ["Destroy"]
      386 CALL                             R20 1 0
      387 FORGLOOP                         R15 2 ; [-6]
      389 GETUPVAL                         R15 1
      390 JUMPIFEQ                         R1 R15 ; [+5]
      392 GETUPVAL                         R15 5
      393 CALL                             R15 0 0
      394 CLOSEUPVALS                      R8
      395 RETURN                           R0 0
      396 GETTABLEKS                       R16 R14 K60 ["error"]
      398 FASTCALL1                        TYPEOF R16 ; [+2]
      399 GETIMPORT                        R15 K12 [typeof]
      401 CALL                             R15 1 1
      402 JUMPIFNOTEQKS                    R15 K24 ["string"] ; [+27]
      404 NEWTABLE                         R15 0 1
      406 DUPTABLE                         R16 K41 [{["entryIndex"] = 1, ["groupKey"] = "Error", ["validationEnum"], ["severity"] = "Error"}]
      407 GETTABLEKS                       R17 R14 K60 ["error"]
      409 SETTABLEKS                       R17 R16 K39 ["validationEnum"]
      411 SETLIST                          R15 R16 1 [1]
      413 LOADB                            R16 0
      414 SETUPVAL                         R16 0
      415 GETIMPORT                        R16 K2 [plugin]
      417 LOADK                            R18 K3 ["SetStateAndRefresh"]
      418 NEWTABLE                         R19 2 0
      420 LOADB                            R20 0
      421 SETTABLEKS                       R20 R19 K4 ["isValidationRunning"]
      423 SETTABLEKS                       R15 R19 K44 ["validationEntries"]
      425 NAMECALL                         R16 R16 K6 ["Invoke"]
      427 CALL                             R16 3 0
      428 CLOSEUPVALS                      R8
      429 RETURN                           R0 0
      430 JUMPIFNOT                        R14 ; [+43]
      431 GETTABLEKS                       R16 R14 K61 ["measurements"]
      433 FASTCALL1                        TYPEOF R16 ; [+2]
      434 GETIMPORT                        R15 K12 [typeof]
      436 CALL                             R15 1 1
      437 JUMPIFNOTEQKS                    R15 K13 ["table"] ; [+36]
      439 GETTABLEKS                       R15 R14 K61 ["measurements"]
      441 LOADNIL                          R16
      442 LOADNIL                          R17
      443 FORGPREP                         R15
      444 FASTCALL1                        TYPEOF R19 ; [+3]
      445 MOVE                             R21 R19
      446 GETIMPORT                        R20 K12 [typeof]
      448 CALL                             R20 1 1
      449 JUMPIFNOTEQKS                    R20 K13 ["table"] ; [+22]
      451 NEWTABLE                         R20 0 0
      453 MOVE                             R21 R19
      454 LOADNIL                          R22
      455 LOADNIL                          R23
      456 FORGPREP                         R21
      457 FASTCALL2                        TABLE_INSERT R20 R24 ; [+5]
      459 MOVE                             R27 R20
      460 MOVE                             R28 R24
      461 GETIMPORT                        R26 K63 [table.insert]
      463 CALL                             R26 2 0
      464 FORGLOOP                         R21 1 ; [-8]
      466 LENGTH                           R21 R20
      467 LOADN                            R22 0
      468 JUMPIFNOTLT                      R22 R21 ; [+3]
      470 GETUPVAL                         R21 8
      471 SETTABLE                         R20 R21 R18
      472 FORGLOOP                         R15 2 ; [-29]
      474 GETUPVAL                         R15 4
      475 GETTABLEKS                       R15 R15 K64 ["processValidationEntries"]
      477 MOVE                             R16 R14
      478 DUPTABLE                         R17 K69 [{"entriesByIndex", "measureNameToMeshNames", "entryVisualMeshParts", "buildVertexVisualizationMeshPart"}]
      479 GETUPVAL                         R18 9
      480 SETTABLEKS                       R18 R17 K65 ["entriesByIndex"]
      482 GETUPVAL                         R18 8
      483 SETTABLEKS                       R18 R17 K66 ["measureNameToMeshNames"]
      485 GETUPVAL                         R18 10
      486 SETTABLEKS                       R18 R17 K67 ["entryVisualMeshParts"]
      488 GETUPVAL                         R18 11
      489 SETTABLEKS                       R18 R17 K68 ["buildVertexVisualizationMeshPart"]
      491 CALL                             R15 2 2
      492 GETUPVAL                         R17 4
      493 GETTABLEKS                       R17 R17 K70 ["buildMeasurementVisualization"]
      495 MOVE                             R18 R14
      496 MOVE                             R19 R16
      497 MOVE                             R20 R13
      498 GETUPVAL                         R21 12
      499 GETUPVAL                         R22 8
      500 CALL                             R17 5 0
      501 GETUPVAL                         R17 9
      502 LOADNIL                          R18
      503 LOADNIL                          R19
      504 FORGPREP                         R17
      505 GETTABLEKS                       R22 R21 K71 ["measureName"]
      507 JUMPIFNOTEQKS                    R22 K72 ["Measure_Dynamic_Head"] ; [+31]
      509 GETTABLE                         R22 R15 R20
      510 JUMPIFNOT                        R22 ; [+28]
      511 GETUPVAL                         R24 8
      512 GETTABLEKS                       R23 R24 K72 ["Measure_Dynamic_Head"]
      514 JUMPIF                           R23 ; [+2]
      515 NEWTABLE                         R23 0 0
      517 GETTABLEKS                       R25 R22 K40 ["severity"]
      519 JUMPIFNOTEQKS                    R25 K38 ["Error"] ; [+3]
      521 LOADK                            R24 K73 ["_DynHead_Colored"]
      522 JUMP                             ; [+1]
      523 LOADK                            R24 K74 ["_DynHead_Gray"]
      524 MOVE                             R25 R23
      525 LOADNIL                          R26
      526 LOADNIL                          R27
      527 FORGPREP                         R25
      528 GETUPVAL                         R31 13
      529 MOVE                             R33 R29
      530 MOVE                             R34 R24
      531 CONCAT                           R32 R33 R34
      532 GETTABLE                         R30 R31 R32
      533 JUMPIFNOT                        R30 ; [+3]
      534 GETUPVAL                         R31 10
      535 SETTABLE                         R30 R31 R20
      536 JUMP                             ; [+2]
      537 FORGLOOP                         R25 2 ; [-10]
      539 FORGLOOP                         R17 2 ; [-35]
      541 LOADB                            R17 0
      542 SETUPVAL                         R17 0
      543 GETIMPORT                        R17 K2 [plugin]
      545 LOADK                            R19 K3 ["SetStateAndRefresh"]
      546 NEWTABLE                         R20 4 0
      548 LOADB                            R21 0
      549 SETTABLEKS                       R21 R20 K4 ["isValidationRunning"]
      551 LOADB                            R21 1
      552 SETTABLEKS                       R21 R20 K5 ["validationCompleted"]
      554 SETTABLEKS                       R15 R20 K44 ["validationEntries"]
      556 NAMECALL                         R17 R17 K6 ["Invoke"]
      558 CALL                             R17 3 0
      559 CLOSEUPVALS                      R8
      560 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+16]
        2 GETUPVAL                         R1 1
        3 ADDK                             R1 R1 K0 [1]
        4 SETUPVAL                         R1 1
        5 LOADB                            R1 0
        6 SETUPVAL                         R1 0
        7 GETIMPORT                        R1 K2 [plugin]
        9 LOADK                            R3 K3 ["SetStateAndRefresh"]
       10 NEWTABLE                         R4 1 0
       12 LOADB                            R5 0
       13 SETTABLEKS                       R5 R4 K4 ["isValidationRunning"]
       15 NAMECALL                         R1 R1 K5 ["Invoke"]
       17 CALL                             R1 3 0
       18 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["entryIndex"]
        2 MOVE                             R2 R1
        3 JUMPIFNOT                        R2 ; [+2]
        4 GETUPVAL                         R3 0
        5 GETTABLE                         R2 R3 R1
        6 JUMPIFNOT                        R2 ; [+8]
        7 GETUPVAL                         R3 1
        8 NEWTABLE                         R4 0 1
       10 MOVE                             R5 R2
       11 SETLIST                          R4 R5 1 [1]
       13 CALL                             R3 1 0
       14 RETURN                           R0 0
       15 MOVE                             R3 R1
       16 JUMPIFNOT                        R3 ; [+2]
       17 GETUPVAL                         R4 2
       18 GETTABLE                         R3 R4 R1
       19 JUMPIF                           R3 ; [+5]
       20 GETUPVAL                         R4 1
       21 NEWTABLE                         R5 0 0
       23 CALL                             R4 1 0
       24 RETURN                           R0 0
       25 GETTABLEKS                       R4 R3 K1 ["meshName"]
       27 JUMPIFNOT                        R4 ; [+14]
       28 GETUPVAL                         R4 3
       29 GETTABLEKS                       R5 R3 K2 ["measureName"]
       31 GETTABLEKS                       R6 R3 K1 ["meshName"]
       33 CALL                             R4 2 1
       34 LENGTH                           R5 R4
       35 LOADN                            R6 0
       36 JUMPIFNOTLT                      R6 R5 ; [+5]
       38 GETUPVAL                         R5 1
       39 MOVE                             R6 R4
       40 CALL                             R5 1 0
       41 RETURN                           R0 0
       42 GETTABLEKS                       R4 R3 K2 ["measureName"]
       44 JUMPIF                           R4 ; [+5]
       45 GETUPVAL                         R5 1
       46 NEWTABLE                         R6 0 0
       48 CALL                             R5 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R5 1
       51 GETUPVAL                         R6 3
       52 MOVE                             R7 R4
       53 LOADNIL                          R8
       54 CALL                             R6 2 1
       55 CALL                             R5 1 0
       56 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["groupKey"]
        2 JUMPIF                           R1 ; [+5]
        3 GETUPVAL                         R2 0
        4 NEWTABLE                         R3 0 0
        6 CALL                             R2 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R3 1
       10 MOVE                             R4 R1
       11 LOADNIL                          R5
       12 CALL                             R3 2 1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 NEWTABLE                         R2 0 0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 NEWCLOSURE                       R0 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 MOVE                             R1 R0
       11 CALL                             R1 0 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K0 ["SelectionChanged"]
       15 MOVE                             R3 R0
       16 NAMECALL                         R1 R1 K1 ["Connect"]
       18 CALL                             R1 2 1
       19 GETUPVAL                         R3 5
       20 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       22 MOVE                             R4 R1
       23 GETIMPORT                        R2 K4 [table.insert]
       25 CALL                             R2 2 0
       26 GETIMPORT                        R2 K6 [plugin]
       28 LOADK                            R4 K7 ["RunValidation"]
       29 NEWCLOSURE                       R5 P1
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          UPVAL U7
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          UPVAL U8
       35 CAPTURE                          UPVAL U9
       36 CAPTURE                          UPVAL U10
       37 CAPTURE                          UPVAL U11
       38 CAPTURE                          UPVAL U12
       39 CAPTURE                          UPVAL U13
       40 CAPTURE                          UPVAL U14
       41 CAPTURE                          UPVAL U15
       42 CAPTURE                          UPVAL U16
       43 CAPTURE                          UPVAL U17
       44 NAMECALL                         R2 R2 K8 ["OnInvoke"]
       46 CALL                             R2 3 1
       47 JUMPIFNOT                        R2 ; [+10]
       48 LOADK                            R3 K9 ["runValidationConnection"]
       49 SETTABLEKS                       R3 R2 K10 ["Name"]
       51 GETUPVAL                         R4 5
       52 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       54 MOVE                             R5 R2
       55 GETIMPORT                        R3 K4 [table.insert]
       57 CALL                             R3 2 0
       58 GETIMPORT                        R3 K6 [plugin]
       60 LOADK                            R5 K11 ["CancelValidation"]
       61 NEWCLOSURE                       R6 P2
       62 CAPTURE                          UPVAL U6
       63 CAPTURE                          UPVAL U7
       64 NAMECALL                         R3 R3 K8 ["OnInvoke"]
       66 CALL                             R3 3 1
       67 JUMPIFNOT                        R3 ; [+10]
       68 LOADK                            R4 K12 ["cancelValidationConnection"]
       69 SETTABLEKS                       R4 R3 K10 ["Name"]
       71 GETUPVAL                         R5 5
       72 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       74 MOVE                             R6 R3
       75 GETIMPORT                        R4 K4 [table.insert]
       77 CALL                             R4 2 0
       78 GETIMPORT                        R4 K6 [plugin]
       80 LOADK                            R6 K13 ["ShowMesh"]
       81 DUPCLOSURE                       R7 K14 [PROTO_16]
       82 CAPTURE                          UPVAL U14
       83 CAPTURE                          UPVAL U18
       84 CAPTURE                          UPVAL U13
       85 CAPTURE                          UPVAL U19
       86 NAMECALL                         R4 R4 K8 ["OnInvoke"]
       88 CALL                             R4 3 1
       89 JUMPIFNOT                        R4 ; [+10]
       90 LOADK                            R5 K15 ["showMeshConnection"]
       91 SETTABLEKS                       R5 R4 K10 ["Name"]
       93 GETUPVAL                         R6 5
       94 FASTCALL2                        TABLE_INSERT R6 R4 ; [+4]
       96 MOVE                             R7 R4
       97 GETIMPORT                        R5 K4 [table.insert]
       99 CALL                             R5 2 0
      100 GETIMPORT                        R5 K6 [plugin]
      102 LOADK                            R7 K16 ["ExplorerSelect"]
      103 DUPCLOSURE                       R8 K17 [PROTO_17]
      104 CAPTURE                          UPVAL U18
      105 CAPTURE                          UPVAL U19
      106 NAMECALL                         R5 R5 K8 ["OnInvoke"]
      108 CALL                             R5 3 1
      109 JUMPIFNOT                        R5 ; [+10]
      110 LOADK                            R6 K18 ["explorerSelectConnection"]
      111 SETTABLEKS                       R6 R5 K10 ["Name"]
      113 GETUPVAL                         R7 5
      114 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
      116 MOVE                             R8 R5
      117 GETIMPORT                        R6 K4 [table.insert]
      119 CALL                             R6 2 0
      120 GETIMPORT                        R6 K6 [plugin]
      122 LOADK                            R8 K19 ["HideMesh"]
      123 DUPCLOSURE                       R9 K20 [PROTO_18]
      124 CAPTURE                          UPVAL U18
      125 NAMECALL                         R6 R6 K8 ["OnInvoke"]
      127 CALL                             R6 3 1
      128 JUMPIFNOT                        R6 ; [+10]
      129 LOADK                            R7 K21 ["hideMeshConnection"]
      130 SETTABLEKS                       R7 R6 K10 ["Name"]
      132 GETUPVAL                         R8 5
      133 FASTCALL2                        TABLE_INSERT R8 R6 ; [+4]
      135 MOVE                             R9 R6
      136 GETIMPORT                        R7 K4 [table.insert]
      138 CALL                             R7 2 0
      139 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 0
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 LOADNIL                          R2
        8 FORGPREP                         R0
        9 JUMPIFNOT                        R4 ; [+3]
       10 NAMECALL                         R5 R4 K0 ["Disconnect"]
       12 CALL                             R5 1 0
       13 FORGLOOP                         R0 2 ; [-5]
       15 GETIMPORT                        R0 K3 [table.clear]
       17 GETUPVAL                         R1 1
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 0
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R1 1
        6 LOADNIL                          R2
        7 LOADNIL                          R3
        8 FORGPREP                         R1
        9 JUMPIFNOT                        R5 ; [+3]
       10 NAMECALL                         R6 R5 K0 ["Disconnect"]
       12 CALL                             R6 1 0
       13 FORGLOOP                         R1 2 ; [-5]
       15 GETIMPORT                        R1 K3 [table.clear]
       17 GETUPVAL                         R2 1
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_22:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETTABLEKS                       R0 R0 K2 ["HostDataModelTypeIsCurrent"]
        4 JUMPIFNOT                        R0 ; [+2]
        5 GETUPVAL                         R0 0
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_23:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R1 R0 K0 ["CurrentDataModelTypeAboutToChange"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 NAMECALL                         R1 R1 K1 ["Connect"]
        9 CALL                             R1 2 0
       10 GETTABLEKS                       R1 R0 K2 ["CurrentDataModelTypeChanged"]
       12 DUPCLOSURE                       R3 K3 [PROTO_22]
       13 CAPTURE                          UPVAL U2
       14 NAMECALL                         R1 R1 K1 ["Connect"]
       16 CALL                             R1 2 0
       17 GETIMPORT                        R1 K5 [plugin]
       19 GETTABLEKS                       R1 R1 K6 ["HostDataModelTypeIsCurrent"]
       21 JUMPIFNOT                        R1 ; [+2]
       22 GETUPVAL                         R1 2
       23 CALL                             R1 0 0
       24 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["AssetQualityValidation"]
        8 NAMECALL                         R0 R0 K5 ["FindFirstAncestor"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K7 [game]
       13 LOADK                            R3 K8 ["Selection"]
       14 NAMECALL                         R1 R1 K9 ["GetService"]
       16 CALL                             R1 2 1
       17 GETIMPORT                        R2 K7 [game]
       19 LOADK                            R4 K10 ["AssetQualityService"]
       20 NAMECALL                         R2 R2 K9 ["GetService"]
       22 CALL                             R2 2 1
       23 GETIMPORT                        R3 K12 [require]
       25 GETTABLEKS                       R4 R0 K13 ["Src"]
       27 GETTABLEKS                       R4 R4 K14 ["Util"]
       29 GETTABLEKS                       R4 R4 K15 ["validationHelpers"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K12 [require]
       34 GETTABLEKS                       R5 R0 K13 ["Src"]
       36 GETTABLEKS                       R5 R5 K14 ["Util"]
       38 GETTABLEKS                       R5 R5 K16 ["Visualization"]
       40 GETTABLEKS                       R5 R5 K17 ["VertexIncidentEdges"]
       42 GETTABLEKS                       R5 R5 K17 ["VertexIncidentEdges"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K12 [require]
       47 GETTABLEKS                       R6 R0 K13 ["Src"]
       49 GETTABLEKS                       R6 R6 K14 ["Util"]
       51 GETTABLEKS                       R6 R6 K16 ["Visualization"]
       53 GETTABLEKS                       R6 R6 K18 ["VertexSphereMarkers"]
       55 GETTABLEKS                       R6 R6 K18 ["VertexSphereMarkers"]
       57 CALL                             R5 1 1
       58 GETIMPORT                        R6 K12 [require]
       60 GETTABLEKS                       R7 R0 K13 ["Src"]
       62 GETTABLEKS                       R7 R7 K14 ["Util"]
       64 GETTABLEKS                       R7 R7 K16 ["Visualization"]
       66 GETTABLEKS                       R7 R7 K19 ["FaceColorHeatmap"]
       68 GETTABLEKS                       R7 R7 K19 ["FaceColorHeatmap"]
       70 CALL                             R6 1 1
       71 GETIMPORT                        R7 K12 [require]
       73 GETTABLEKS                       R8 R0 K20 ["Packages"]
       75 GETTABLEKS                       R8 R8 K21 ["TestLoader"]
       77 CALL                             R7 1 1
       78 GETTABLEKS                       R8 R7 K22 ["launch"]
       80 LOADK                            R9 K4 ["AssetQualityValidation"]
       81 GETTABLEKS                       R10 R0 K13 ["Src"]
       83 CALL                             R8 2 0
       84 GETTABLEKS                       R8 R7 K23 ["isCli"]
       86 CALL                             R8 0 1
       87 JUMPIFNOT                        R8 ; [+1]
       88 RETURN                           R0 0
       89 GETIMPORT                        R8 K12 [require]
       91 GETTABLEKS                       R9 R0 K24 ["Bin"]
       93 GETTABLEKS                       R9 R9 K25 ["Common"]
       95 GETTABLEKS                       R9 R9 K26 ["defineLuaFlags"]
       97 CALL                             R8 1 1
       98 GETTABLEKS                       R9 R8 K27 ["getFFlagEnableAssetQualityValidation"]
      100 CALL                             R9 0 1
      101 JUMPIF                           R9 ; [+1]
      102 RETURN                           R0 0
      103 GETIMPORT                        R9 K7 [game]
      105 LOADK                            R11 K28 ["EngineAssetQualityValidationV2"]
      106 NAMECALL                         R9 R9 K29 ["GetEngineFeature"]
      108 CALL                             R9 2 1
      109 JUMPIF                           R9 ; [+1]
      110 RETURN                           R0 0
      111 LOADB                            R9 0
      112 NEWTABLE                         R10 0 0
      114 NAMECALL                         R11 R1 K30 ["Get"]
      116 CALL                             R11 1 1
      117 DUPCLOSURE                       R12 K31 [PROTO_0]
      118 CAPTURE                          VAL R1
      119 NEWTABLE                         R13 0 0
      121 NEWTABLE                         R14 0 0
      123 NEWTABLE                         R15 0 0
      125 NEWTABLE                         R16 0 0
      127 NEWTABLE                         R17 0 0
      129 LOADNIL                          R18
      130 NEWTABLE                         R19 0 0
      132 LOADB                            R20 0
      133 LOADN                            R21 0
      134 DUPCLOSURE                       R22 K32 [PROTO_1]
      135 CAPTURE                          VAL R10
      136 DUPCLOSURE                       R23 K33 [PROTO_2]
      137 CAPTURE                          VAL R19
      138 NEWCLOSURE                       R24 P3
      139 CAPTURE                          REF R17
      140 CAPTURE                          REF R18
      141 CAPTURE                          VAL R19
      142 NEWTABLE                         R25 8 0
      144 LOADK                            R26 K34 ["CageDist"]
      145 SETTABLEKS                       R26 R25 K35 ["Measure_Cage_Mesh_Distance"]
      147 LOADK                            R26 K36 ["CageRelevancy"]
      148 SETTABLEKS                       R26 R25 K37 ["Measure_Cage_Relevancy"]
      150 LOADK                            R26 K38 ["DegenTriangles"]
      151 SETTABLEKS                       R26 R25 K39 ["Measure_Degen_Triangles"]
      153 LOADK                            R26 K40 ["TriIntersection"]
      154 SETTABLEKS                       R26 R25 K41 ["Measure_Triangle_Intersection"]
      156 LOADK                            R26 K42 ["DynHead"]
      157 SETTABLEKS                       R26 R25 K43 ["Measure_Dynamic_Head"]
      159 LOADK                            R26 K44 ["OutsideCage"]
      160 SETTABLEKS                       R26 R25 K45 ["Measure_Mesh_Outside_OuterCage"]
      162 LOADK                            R26 K46 ["VertexSim"]
      163 SETTABLEKS                       R26 R25 K47 ["Measure_Vertex_Similarity"]
      165 LOADK                            R26 K48 ["Manifold"]
      166 SETTABLEKS                       R26 R25 K49 ["Measure_Mesh_Manifold"]
      168 DUPCLOSURE                       R26 K50 [PROTO_6]
      169 CAPTURE                          VAL R25
      170 CAPTURE                          VAL R3
      171 CAPTURE                          VAL R14
      172 CAPTURE                          VAL R13
      173 CAPTURE                          VAL R8
      174 DUPCLOSURE                       R27 K51 [PROTO_7]
      175 CAPTURE                          VAL R24
      176 CAPTURE                          VAL R26
      177 DUPCLOSURE                       R28 K52 [PROTO_8]
      178 CAPTURE                          VAL R13
      179 NEWCLOSURE                       R29 P7
      180 CAPTURE                          VAL R13
      181 CAPTURE                          VAL R16
      182 CAPTURE                          VAL R19
      183 CAPTURE                          VAL R14
      184 CAPTURE                          VAL R15
      185 CAPTURE                          REF R17
      186 CAPTURE                          REF R18
      187 DUPCLOSURE                       R30 K53 [PROTO_10]
      188 CAPTURE                          VAL R4
      189 CAPTURE                          VAL R5
      190 CAPTURE                          VAL R6
      191 NEWCLOSURE                       R31 P9
      192 CAPTURE                          REF R9
      193 CAPTURE                          REF R11
      194 CAPTURE                          VAL R1
      195 CAPTURE                          VAL R12
      196 CAPTURE                          VAL R8
      197 CAPTURE                          VAL R10
      198 CAPTURE                          REF R20
      199 CAPTURE                          REF R21
      200 CAPTURE                          VAL R3
      201 CAPTURE                          VAL R29
      202 CAPTURE                          REF R18
      203 CAPTURE                          VAL R2
      204 CAPTURE                          VAL R14
      205 CAPTURE                          VAL R15
      206 CAPTURE                          VAL R16
      207 CAPTURE                          VAL R30
      208 CAPTURE                          VAL R28
      209 CAPTURE                          VAL R13
      210 CAPTURE                          VAL R24
      211 CAPTURE                          VAL R26
      212 NEWCLOSURE                       R32 P10
      213 CAPTURE                          REF R9
      214 CAPTURE                          VAL R10
      215 NEWCLOSURE                       R33 P11
      216 CAPTURE                          REF R9
      217 CAPTURE                          VAL R10
      218 CAPTURE                          VAL R31
      219 GETIMPORT                        R34 K1 [plugin]
      221 GETTABLEKS                       R34 R34 K54 ["MultipleDocumentInterfaceInstance"]
      223 MOVE                             R35 R33
      224 GETTABLEKS                       R36 R34 K55 ["FocusedDataModelSession"]
      226 CALL                             R35 1 0
      227 GETIMPORT                        R35 K12 [require]
      229 GETTABLEKS                       R36 R0 K24 ["Bin"]
      231 GETTABLEKS                       R36 R36 K25 ["Common"]
      233 GETTABLEKS                       R36 R36 K56 ["pluginType"]
      235 CALL                             R35 1 1
      236 GETTABLEKS                       R36 R35 K57 ["get"]
      238 CALL                             R36 0 1
      239 GETTABLEKS                       R37 R35 K58 ["Asset"]
      241 JUMPIFEQ                         R36 R37 ; [+3]
      243 CLOSEUPVALS                      R9
      244 RETURN                           R0 0
      245 GETIMPORT                        R36 K12 [require]
      247 GETTABLEKS                       R37 R0 K24 ["Bin"]
      249 GETTABLEKS                       R37 R37 K25 ["Common"]
      251 GETTABLEKS                       R37 R37 K59 ["setup"]
      253 CALL                             R36 1 1
      254 GETIMPORT                        R37 K12 [require]
      256 GETTABLEKS                       R38 R0 K24 ["Bin"]
      258 GETTABLEKS                       R38 R38 K25 ["Common"]
      260 GETTABLEKS                       R38 R38 K60 ["setupMain"]
      262 CALL                             R37 1 1
      263 MOVE                             R38 R36
      264 GETIMPORT                        R39 K1 [plugin]
      266 MOVE                             R40 R37
      267 CALL                             R38 2 0
      268 CLOSEUPVALS                      R9
      269 RETURN                           R0 0
