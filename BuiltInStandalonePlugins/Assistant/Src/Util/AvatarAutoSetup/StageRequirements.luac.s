PROTO_0:
        0 GETIMPORT                        R1 K2 [table.find]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R1 2 1
        5 JUMPIFEQKNIL                     R1 ; [+2]
        7 RETURN                           R0 1
        8 GETIMPORT                        R1 K5 [string.match]
       10 GETIMPORT                        R2 K7 [string.lower]
       12 MOVE                             R3 R0
       13 CALL                             R2 1 1
       14 LOADK                            R3 K8 ["_geo$"]
       15 CALL                             R1 2 1
       16 JUMPIFNOTEQKNIL                  R1 ; [+3]
       18 LOADNIL                          R1
       19 RETURN                           R1 1
       20 LOADN                            R3 1
       21 LENGTH                           R5 R0
       22 SUBK                             R4 R5 K9 [4]
       23 FASTCALL3                        STRING_SUB R0 R3 R4
       25 MOVE                             R2 R0
       26 GETIMPORT                        R1 K11 [string.sub]
       28 CALL                             R1 3 1
       29 GETIMPORT                        R2 K2 [table.find]
       31 GETUPVAL                         R3 0
       32 MOVE                             R4 R1
       33 CALL                             R2 2 1
       34 JUMPIFEQKNIL                     R2 ; [+2]
       36 RETURN                           R1 1
       37 LOADNIL                          R2
       38 RETURN                           R2 1

PROTO_1:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 JUMPIFNOTEQKS                    R2 K0 ["Head"] ; [+13]
        6 GETIMPORT                        R2 K3 [string.match]
        8 GETIMPORT                        R3 K5 [string.lower]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 LOADK                            R4 K6 ["_geo$"]
       13 CALL                             R2 2 1
       14 JUMPIFNOTEQKNIL                  R2 ; [+2]
       16 LOADB                            R1 0 +1
       17 LOADB                            R1 1
       18 RETURN                           R1 1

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
       28 LOADNIL                          R4
       29 LOADNIL                          R5
       30 FORGPREP                         R3
       31 GETTABLE                         R8 R1 R7
       32 JUMPIFNOTEQKNIL                  R8 ; [+3]
       34 LOADNIL                          R9
       35 RETURN                           R9 1
       36 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       38 MOVE                             R10 R2
       39 MOVE                             R11 R8
       40 GETIMPORT                        R9 K6 [table.insert]
       42 CALL                             R9 2 0
       43 FORGLOOP                         R3 2 ; [-13]
       45 RETURN                           R2 1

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
       10 JUMPIFNOT                        R8 ; [+23]
       11 GETTABLEKS                       R9 R7 K3 ["Name"]
       13 LOADB                            R8 0
       14 GETUPVAL                         R10 0
       15 MOVE                             R11 R9
       16 CALL                             R10 1 1
       17 JUMPIFNOTEQKS                    R10 K4 ["Head"] ; [+13]
       19 GETIMPORT                        R10 K7 [string.match]
       21 GETIMPORT                        R11 K9 [string.lower]
       23 MOVE                             R12 R9
       24 CALL                             R11 1 1
       25 LOADK                            R12 K10 ["_geo$"]
       26 CALL                             R10 2 1
       27 JUMPIFNOTEQKNIL                  R10 ; [+2]
       29 LOADB                            R8 0 +1
       30 LOADB                            R8 1
       31 JUMPIFNOT                        R8 ; [+2]
       32 LOADB                            R1 1
       33 JUMP                             ; [+15]
       34 LOADK                            R10 K11 ["Bone"]
       35 NAMECALL                         R8 R7 K2 ["IsA"]
       37 CALL                             R8 2 1
       38 JUMPIFNOT                        R8 ; [+10]
       39 GETTABLEKS                       R8 R7 K3 ["Name"]
       41 JUMPIFNOTEQKS                    R8 K12 ["DynamicHead"] ; [+7]
       43 GETUPVAL                         R8 1
       44 MOVE                             R9 R7
       45 MOVE                             R10 R0
       46 CALL                             R8 2 1
       47 JUMPIFNOT                        R8 ; [+1]
       48 LOADB                            R2 1
       49 FORGLOOP                         R3 2 ; [-44]
       51 RETURN                           R1 2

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
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETIMPORT                        R7 K2 [table.find]
        6 GETUPVAL                         R9 0
        7 GETTABLE                         R8 R9 R6
        8 MOVE                             R9 R0
        9 CALL                             R7 2 1
       10 JUMPIFEQKNIL                     R7 ; [+3]
       12 LOADB                            R7 1
       13 RETURN                           R7 1
       14 FORGLOOP                         R2 2 ; [-11]
       16 LOADB                            R2 0
       17 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 NEWTABLE                         R3 0 0
        5 GETUPVAL                         R4 1
        6 LOADNIL                          R5
        7 LOADNIL                          R6
        8 FORGPREP                         R4
        9 GETUPVAL                         R10 2
       10 GETTABLE                         R9 R10 R8
       11 LOADB                            R10 0
       12 JUMPIFEQKNIL                     R9 ; [+10]
       14 GETIMPORT                        R11 K2 [table.find]
       16 MOVE                             R12 R1
       17 MOVE                             R13 R9
       18 CALL                             R11 2 1
       19 JUMPIFNOTEQKNIL                  R11 ; [+2]
       21 LOADB                            R10 0 +1
       22 LOADB                            R10 1
       23 GETTABLE                         R11 R2 R8
       24 JUMPIF                           R11 ; [+13]
       25 JUMPIF                           R10 ; [+12]
       26 GETUPVAL                         R11 3
       27 MOVE                             R12 R8
       28 MOVE                             R13 R1
       29 CALL                             R11 2 1
       30 JUMPIFNOT                        R11 ; [+7]
       31 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       33 MOVE                             R12 R3
       34 MOVE                             R13 R8
       35 GETIMPORT                        R11 K4 [table.insert]
       37 CALL                             R11 2 0
       38 FORGLOOP                         R4 2 ; [-30]
       40 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AvatarAutoSetup"]
       15 GETTABLEKS                       R2 R2 K9 ["Types"]
       17 CALL                             R1 1 1
       18 NEWTABLE                         R2 0 5
       20 LOADK                            R3 K10 ["Cage"]
       21 LOADK                            R4 K11 ["R15Split"]
       22 LOADK                            R5 K12 ["DynamicHead"]
       23 LOADK                            R6 K13 ["HeadMesh"]
       24 LOADK                            R7 K14 ["HeadTexture"]
       25 SETLIST                          R2 R3 5 [1]
       27 DUPTABLE                         R3 K18 [{"Caging", "R15Split", "FACSShim", "ImproveFacialCaging"}]
       28 NEWTABLE                         R4 0 0
       30 SETTABLEKS                       R4 R3 K15 ["Caging"]
       32 NEWTABLE                         R4 0 1
       34 LOADK                            R5 K10 ["Cage"]
       35 SETLIST                          R4 R5 1 [1]
       37 SETTABLEKS                       R4 R3 K11 ["R15Split"]
       39 NEWTABLE                         R4 0 2
       41 LOADK                            R5 K12 ["DynamicHead"]
       42 LOADK                            R6 K13 ["HeadMesh"]
       43 SETLIST                          R4 R5 2 [1]
       45 SETTABLEKS                       R4 R3 K16 ["FACSShim"]
       47 NEWTABLE                         R4 0 3
       49 LOADK                            R5 K10 ["Cage"]
       50 LOADK                            R6 K11 ["R15Split"]
       51 LOADK                            R7 K14 ["HeadTexture"]
       52 SETLIST                          R4 R5 3 [1]
       54 SETTABLEKS                       R4 R3 K17 ["ImproveFacialCaging"]
       56 DUPTABLE                         R4 K19 [{["Cage"] = "Caging", ["R15Split"] = "R15Split", ["HeadMesh"] = "R15Split"}]
       57 NEWTABLE                         R5 0 15
       59 LOADK                            R6 K20 ["Head"]
       60 LOADK                            R7 K21 ["UpperTorso"]
       61 LOADK                            R8 K22 ["LowerTorso"]
       62 LOADK                            R9 K23 ["LeftUpperLeg"]
       63 LOADK                            R10 K24 ["LeftLowerLeg"]
       64 LOADK                            R11 K25 ["LeftFoot"]
       65 LOADK                            R12 K26 ["RightUpperLeg"]
       66 LOADK                            R13 K27 ["RightLowerLeg"]
       67 LOADK                            R14 K28 ["RightFoot"]
       68 LOADK                            R15 K29 ["LeftUpperArm"]
       69 LOADK                            R16 K30 ["LeftLowerArm"]
       70 LOADK                            R17 K31 ["LeftHand"]
       71 LOADK                            R18 K32 ["RightUpperArm"]
       72 LOADK                            R19 K33 ["RightLowerArm"]
       73 LOADK                            R20 K34 ["RightHand"]
       74 SETLIST                          R5 R6 15 [1]
       76 NEWTABLE                         R6 0 2
       78 LOADK                            R7 K35 ["RootPart"]
       79 LOADK                            R8 K36 ["HumanoidRootPart"]
       80 SETLIST                          R6 R7 2 [1]
       82 NEWTABLE                         R7 1 0
       84 DUPCLOSURE                       R8 K37 [PROTO_0]
       85 CAPTURE                          VAL R5
       86 DUPCLOSURE                       R9 K38 [PROTO_1]
       87 CAPTURE                          VAL R8
       88 DUPCLOSURE                       R10 K39 [PROTO_2]
       89 CAPTURE                          VAL R8
       90 CAPTURE                          VAL R5
       91 DUPCLOSURE                       R11 K40 [PROTO_3]
       92 CAPTURE                          VAL R8
       93 DUPCLOSURE                       R12 K41 [PROTO_4]
       94 DUPCLOSURE                       R13 K42 [PROTO_5]
       95 DUPCLOSURE                       R14 K43 [PROTO_6]
       96 CAPTURE                          VAL R6
       97 DUPCLOSURE                       R15 K44 [PROTO_7]
       98 CAPTURE                          VAL R8
       99 CAPTURE                          VAL R14
      100 DUPCLOSURE                       R16 K45 [PROTO_8]
      101 CAPTURE                          VAL R10
      102 CAPTURE                          VAL R15
      103 CAPTURE                          VAL R11
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R13
      106 DUPCLOSURE                       R17 K46 [PROTO_9]
      107 CAPTURE                          VAL R3
      108 DUPCLOSURE                       R18 K47 [PROTO_10]
      109 CAPTURE                          VAL R16
      110 CAPTURE                          VAL R2
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R17
      113 SETTABLEKS                       R18 R7 K48 ["findMissing"]
      115 RETURN                           R7 1
