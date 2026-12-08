PROTO_0:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["HumanoidDescription"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 0
        5 SETTABLEKS                       R1 R0 K4 ["Head"]
        7 GETUPVAL                         R1 1
        8 MOVE                             R3 R0
        9 GETIMPORT                        R4 K8 [Enum.HumanoidRigType.R15]
       11 GETIMPORT                        R5 K11 [Enum.AssetTypeVerification.Always]
       13 NAMECALL                         R1 R1 K12 ["CreateHumanoidModelFromDescription"]
       15 CALL                             R1 4 -1
       16 RETURN                           R1 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+1]
        8 JUMPIF                           R2 ; [+8]
        9 GETIMPORT                        R3 K3 [warn]
       11 LOADK                            R4 K4 ["Failed to create character from HumanoidDescription:"]
       12 MOVE                             R5 R2
       13 CALL                             R3 2 0
       14 LOADNIL                          R3
       15 LOADNIL                          R4
       16 RETURN                           R3 2
       17 LOADK                            R5 K5 ["Head"]
       18 NAMECALL                         R3 R2 K6 ["FindFirstChild"]
       20 CALL                             R3 2 1
       21 NAMECALL                         R4 R2 K7 ["GetChildren"]
       23 CALL                             R4 1 3
       24 FORGPREP                         R4
       25 LOADK                            R11 K8 ["BasePart"]
       26 NAMECALL                         R9 R8 K9 ["IsA"]
       28 CALL                             R9 2 1
       29 JUMPIFNOT                        R9 ; [+7]
       30 GETTABLEKS                       R9 R8 K10 ["Name"]
       32 JUMPIFEQKS                       R9 K5 ["Head"] ; [+4]
       34 LOADN                            R9 1
       35 SETTABLEKS                       R9 R8 K11 ["Transparency"]
       37 FORGLOOP                         R4 2 ; [-13]
       39 LOADK                            R6 K12 ["Humanoid"]
       40 NAMECALL                         R4 R2 K13 ["FindFirstChildOfClass"]
       42 CALL                             R4 2 1
       43 JUMPIFNOT                        R4 ; [+4]
       44 GETIMPORT                        R5 K17 [Enum.HumanoidDisplayDistanceType.None]
       46 SETTABLEKS                       R5 R4 K18 ["DisplayDistanceType"]
       48 RETURN                           R2 2

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 2
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+9]
        6 GETUPVAL                         R1 3
        7 GETUPVAL                         R2 4
        8 JUMPIFEQ                         R1 R2 ; [+6]
       10 JUMPIFNOT                        R0 ; [+3]
       11 NAMECALL                         R1 R0 K0 ["Destroy"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0
       15 JUMPIFNOT                        R0 ; [+6]
       16 LOADK                            R1 K1 ["PreloadedDefaultDynamicMakeupHead"]
       17 SETTABLEKS                       R1 R0 K2 ["Name"]
       19 GETUPVAL                         R1 5
       20 SETTABLEKS                       R1 R0 K3 ["Parent"]
       22 LOADB                            R1 0
       23 SETUPVAL                         R1 6
       24 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 -1
        2 FASTCALL                         TONUMBER ; [+2]
        3 GETIMPORT                        R0 K1 [tonumber]
        5 CALL                             R0 -1 1
        6 JUMPIFNOT                        R0 ; [+2]
        7 JUMPIFNOTEQKN                    R0 K2 [0] ; [+2]
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 1
       11 LOADK                            R3 K3 ["PreloadedDefaultDynamicMakeupHead"]
       12 NAMECALL                         R1 R1 K4 ["FindFirstChild"]
       14 CALL                             R1 2 1
       15 JUMPIF                           R1 ; [+2]
       16 GETUPVAL                         R2 2
       17 JUMPIFNOT                        R2 ; [+1]
       18 RETURN                           R0 0
       19 LOADB                            R2 1
       20 SETUPVAL                         R2 2
       21 GETUPVAL                         R2 3
       22 ADDK                             R2 R2 K5 [1]
       23 SETUPVAL                         R2 3
       24 GETUPVAL                         R2 3
       25 GETIMPORT                        R3 K8 [task.spawn]
       27 NEWCLOSURE                       R4 P0
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          VAL R2
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U2
       35 CALL                             R3 1 0
       36 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+10]
        3 GETUPVAL                         R0 1
        4 LOADK                            R2 K0 ["PreloadedDefaultDynamicMakeupHead"]
        5 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        7 CALL                             R0 2 1
        8 JUMPIFNOT                        R0 ; [+3]
        9 NAMECALL                         R1 R0 K2 ["Destroy"]
       11 CALL                             R1 1 0
       12 RETURN                           R0 0
       13 GETUPVAL                         R0 2
       14 ADDK                             R0 R0 K3 [1]
       15 SETUPVAL                         R0 2
       16 LOADB                            R0 0
       17 SETUPVAL                         R0 3
       18 GETUPVAL                         R0 1
       19 NAMECALL                         R0 R0 K4 ["GetChildren"]
       21 CALL                             R0 1 3
       22 FORGPREP                         R0
       23 GETTABLEKS                       R5 R4 K5 ["Name"]
       25 JUMPIFNOTEQKS                    R5 K0 ["PreloadedDefaultDynamicMakeupHead"] ; [+4]
       27 NAMECALL                         R5 R4 K2 ["Destroy"]
       29 CALL                             R5 1 0
       30 FORGLOOP                         R0 2 ; [-8]
       32 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K1 [pairs]
        2 NAMECALL                         R2 R0 K2 ["GetDescendants"]
        4 CALL                             R2 1 -1
        5 CALL                             R1 -1 3
        6 FORGPREP_NEXT                    R1
        7 LOADK                            R8 K3 ["LuaSourceContainer"]
        8 NAMECALL                         R6 R5 K4 ["IsA"]
       10 CALL                             R6 2 1
       11 JUMPIFNOT                        R6 ; [+3]
       12 NAMECALL                         R6 R5 K5 ["Destroy"]
       14 CALL                             R6 1 0
       15 FORGLOOP                         R1 2 ; [-9]
       17 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R1 K1 [pairs]
        2 NAMECALL                         R2 R0 K2 ["GetDescendants"]
        4 CALL                             R2 1 -1
        5 CALL                             R1 -1 3
        6 FORGPREP_NEXT                    R1
        7 LOADK                            R8 K3 ["Sound"]
        8 NAMECALL                         R6 R5 K4 ["IsA"]
       10 CALL                             R6 2 1
       11 JUMPIFNOT                        R6 ; [+6]
       12 GETTABLEKS                       R6 R5 K5 ["Playing"]
       14 JUMPIFNOT                        R6 ; [+3]
       15 LOADB                            R6 0
       16 SETTABLEKS                       R6 R5 K5 ["Playing"]
       18 FORGLOOP                         R1 2 ; [-12]
       20 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+7]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["applyDefaultCameraView"]
        6 MOVE                             R3 R0
        7 MOVE                             R4 R1
        8 CALL                             R2 2 0
        9 RETURN                           R0 0
       10 NAMECALL                         R2 R1 K1 ["GetModelCFrame"]
       12 CALL                             R2 1 1
       13 MOVE                             R5 R2
       14 NAMECALL                         R3 R0 K2 ["SetImageServerView"]
       16 CALL                             R3 2 0
       17 NAMECALL                         R4 R1 K4 ["GetExtentsSize"]
       19 CALL                             R4 1 1
       20 GETTABLEKS                       R4 R4 K5 ["magnitude"]
       22 DIVK                             R3 R4 K3 [2]
       23 GETTABLEKS                       R6 R0 K6 ["FieldOfView"]
       25 FASTCALL1                        MATH_RAD R6 ; [+2]
       26 GETIMPORT                        R5 K9 [math.rad]
       28 CALL                             R5 1 1
       29 DIVK                             R4 R5 K3 [2]
       30 FASTCALL1                        MATH_TAN R4 ; [+3]
       31 MOVE                             R7 R4
       32 GETIMPORT                        R6 K11 [math.tan]
       34 CALL                             R6 1 1
       35 DIV                              R5 R3 R6
       36 GETTABLEKS                       R9 R0 K12 ["CFrame"]
       38 GETTABLEKS                       R10 R0 K12 ["CFrame"]
       40 GETTABLEKS                       R10 R10 K13 ["p"]
       42 SUB                              R8 R9 R10
       43 GETTABLEKS                       R9 R2 K13 ["p"]
       45 ADD                              R7 R8 R9
       46 GETTABLEKS                       R10 R0 K12 ["CFrame"]
       48 GETTABLEKS                       R10 R10 K13 ["p"]
       50 GETTABLEKS                       R11 R2 K13 ["p"]
       52 SUB                              R9 R10 R11
       53 GETTABLEKS                       R9 R9 K14 ["unit"]
       55 MUL                              R8 R9 R5
       56 ADD                              R6 R7 R8
       57 SETTABLEKS                       R6 R0 K12 ["CFrame"]
       59 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["rbxasset://models/Thumbnails/MakeupCameras.rbxm"]
        2 NAMECALL                         R0 R0 K1 ["LoadLocalAsset"]
        4 CALL                             R0 2 1
        5 LOADK                            R3 K2 ["Folder"]
        6 NAMECALL                         R1 R0 K3 ["IsA"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+25]
       10 GETUPVAL                         R3 1
       11 NAMECALL                         R1 R0 K4 ["FindFirstChild"]
       13 CALL                             R1 2 1
       14 JUMPIFNOT                        R1 ; [+10]
       15 LOADK                            R4 K5 ["Camera"]
       16 NAMECALL                         R2 R1 K3 ["IsA"]
       18 CALL                             R2 2 1
       19 JUMPIFNOT                        R2 ; [+5]
       20 NAMECALL                         R2 R1 K6 ["Clone"]
       22 CALL                             R2 1 1
       23 SETUPVAL                         R2 2
       24 RETURN                           R0 0
       25 LOADK                            R4 K5 ["Camera"]
       26 LOADB                            R5 1
       27 NAMECALL                         R2 R0 K7 ["FindFirstChildWhichIsA"]
       29 CALL                             R2 3 1
       30 JUMPIFNOT                        R2 ; [+4]
       31 NAMECALL                         R3 R2 K6 ["Clone"]
       33 CALL                             R3 1 1
       34 SETUPVAL                         R3 2
       35 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["rbxasset://models/Thumbnails/MakeupLighting.rbxm"]
        2 NAMECALL                         R0 R0 K1 ["LoadLocalAsset"]
        4 CALL                             R0 2 1
        5 NAMECALL                         R1 R0 K2 ["Clone"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 SETTABLEKS                       R2 R1 K3 ["Parent"]
       11 RETURN                           R0 0

PROTO_10:
        0 LOADK                            R2 K0 ["Face"]
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOT                        R3 ; [+3]
        4 GETUPVAL                         R4 0
        5 GETTABLE                         R3 R4 R1
        6 ORK                              R2 R3 K0 ["Face"]
        7 LOADNIL                          R3
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          REF R2
       11 CAPTURE                          REF R3
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R4 K2 [pcall]
       15 CALL                             R4 1 2
       16 JUMPIF                           R4 ; [+5]
       17 GETIMPORT                        R6 K4 [warn]
       19 LOADK                            R7 K5 ["Failed to load MakeupCameras.rbxm:"]
       20 MOVE                             R8 R5
       21 CALL                             R6 2 0
       22 MOVE                             R6 R3
       23 GETIMPORT                        R7 K8 [Instance.new]
       25 LOADK                            R8 K9 ["Camera"]
       26 CALL                             R7 1 1
       27 MOVE                             R3 R7
       28 LOADK                            R7 K9 ["Camera"]
       29 SETTABLEKS                       R7 R3 K10 ["Name"]
       31 GETIMPORT                        R7 K14 [Enum.CameraType.Scriptable]
       33 SETTABLEKS                       R7 R3 K12 ["CameraType"]
       35 JUMPIFNOT                        R6 ; [+9]
       36 GETTABLEKS                       R7 R6 K15 ["CFrame"]
       38 SETTABLEKS                       R7 R3 K15 ["CFrame"]
       40 GETTABLEKS                       R7 R6 K16 ["FieldOfView"]
       42 SETTABLEKS                       R7 R3 K16 ["FieldOfView"]
       44 JUMP                             ; [+4]
       45 GETIMPORT                        R7 K4 [warn]
       47 LOADK                            R8 K17 ["Using fallback camera for makeup preview"]
       48 CALL                             R7 1 0
       49 SETTABLEKS                       R0 R3 K18 ["Parent"]
       51 SETTABLEKS                       R3 R0 K19 ["CurrentCamera"]
       53 NEWCLOSURE                       R8 P1
       54 CAPTURE                          UPVAL U1
       55 CAPTURE                          VAL R0
       56 FASTPCALL                        pcall 1 ; [+2]
       57 GETIMPORT                        R7 K2 [pcall]
       59 CALL                             R7 1 2
       60 JUMPIF                           R7 ; [+5]
       61 GETIMPORT                        R9 K4 [warn]
       63 LOADK                            R10 K20 ["Failed to load MakeupLighting.rbxm:"]
       64 MOVE                             R11 R8
       65 CALL                             R9 2 0
       66 CLOSEUPVALS                      R2
       67 RETURN                           R3 1

PROTO_11:
        0 JUMPIFNOT                        R1 ; [+2]
        1 JUMPIFNOT                        R0 ; [+1]
        2 JUMPIF                           R3 ; [+1]
        3 RETURN                           R0 0
        4 NAMECALL                         R7 R0 K0 ["ClearAllChildren"]
        6 CALL                             R7 1 0
        7 GETUPVAL                         R7 0
        8 MOVE                             R8 R0
        9 MOVE                             R9 R5
       10 CALL                             R7 2 1
       11 JUMPIF                           R7 ; [+5]
       12 GETIMPORT                        R8 K2 [warn]
       14 LOADK                            R9 K3 ["Failed to set up camera for makeup preview"]
       15 CALL                             R8 1 0
       16 RETURN                           R0 0
       17 GETIMPORT                        R8 K6 [Instance.new]
       19 LOADK                            R9 K7 ["WorldModel"]
       20 CALL                             R8 1 1
       21 LOADK                            R9 K8 ["Thumbnail"]
       22 SETTABLEKS                       R9 R8 K9 ["Name"]
       24 SETTABLEKS                       R0 R8 K10 ["Parent"]
       26 GETUPVAL                         R9 1
       27 MOVE                             R10 R1
       28 CALL                             R9 1 2
       29 JUMPIFNOT                        R9 ; [+1]
       30 JUMPIF                           R10 ; [+5]
       31 GETIMPORT                        R11 K2 [warn]
       33 LOADK                            R12 K11 ["Failed to find head on character"]
       34 CALL                             R11 1 0
       35 RETURN                           R0 0
       36 LOADK                            R11 K12 ["RenderRig"]
       37 SETTABLEKS                       R11 R9 K9 ["Name"]
       39 SETTABLEKS                       R8 R9 K10 ["Parent"]
       41 GETTABLEKS                       R11 R10 K13 ["CFrame"]
       43 NAMECALL                         R12 R9 K14 ["GetPivot"]
       45 CALL                             R12 1 1
       46 MOVE                             R15 R11
       47 NAMECALL                         R13 R12 K15 ["ToObjectSpace"]
       49 CALL                             R13 2 1
       50 NAMECALL                         R16 R13 K16 ["Inverse"]
       52 CALL                             R16 1 -1
       53 NAMECALL                         R14 R9 K17 ["PivotTo"]
       55 CALL                             R14 -1 0
       56 GETTABLEKS                       R14 R10 K13 ["CFrame"]
       58 SETTABLEKS                       R14 R7 K18 ["Focus"]
       60 MOVE                             R14 R4
       61 JUMPIF                           R14 ; [+8]
       62 JUMPIFNOT                        R6 ; [+6]
       63 GETUPVAL                         R14 2
       64 GETTABLEKS                       R14 R14 K19 ["getThumbnailSkinColor"]
       66 MOVE                             R15 R6
       67 CALL                             R14 1 1
       68 JUMPIF                           R14 ; [+1]
       69 GETUPVAL                         R14 3
       70 JUMPIFNOT                        R14 ; [+2]
       71 SETTABLEKS                       R14 R10 K20 ["Color"]
       73 JUMPIFNOT                        R3 ; [+41]
       74 LENGTH                           R15 R3
       75 LOADN                            R16 0
       76 JUMPIFNOTLT                      R16 R15 ; [+38]
       78 LOADK                            R17 K21 ["Humanoid"]
       79 NAMECALL                         R15 R9 K22 ["FindFirstChildOfClass"]
       81 CALL                             R15 2 1
       82 GETIMPORT                        R16 K24 [pairs]
       84 MOVE                             R17 R3
       85 CALL                             R16 1 3
       86 FORGPREP_NEXT                    R16
       87 LOADK                            R23 K25 ["LuaSourceContainer"]
       88 NAMECALL                         R21 R20 K26 ["IsA"]
       90 CALL                             R21 2 1
       91 JUMPIF                           R21 ; [+21]
       92 NAMECALL                         R21 R20 K27 ["Clone"]
       94 CALL                             R21 1 1
       95 LOADK                            R24 K28 ["Decal"]
       96 NAMECALL                         R22 R21 K26 ["IsA"]
       98 CALL                             R22 2 1
       99 JUMPIFNOT                        R22 ; [+3]
      100 SETTABLEKS                       R10 R21 K10 ["Parent"]
      102 JUMP                             ; [+10]
      103 LOADK                            R24 K29 ["Accessory"]
      104 NAMECALL                         R22 R21 K26 ["IsA"]
      106 CALL                             R22 2 1
      107 JUMPIFNOT                        R22 ; [+5]
      108 JUMPIFNOT                        R15 ; [+4]
      109 MOVE                             R24 R21
      110 NAMECALL                         R22 R15 K30 ["AddAccessory"]
      112 CALL                             R22 2 0
      113 FORGLOOP                         R16 2 ; [-27]
      115 RETURN                           R10 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createRef"]
        3 CALL                             R2 0 1
        4 SETTABLEKS                       R2 R0 K1 ["viewportRef"]
        6 LOADNIL                          R2
        7 SETTABLEKS                       R2 R0 K2 ["makeupHeadRef"]
        9 DUPTABLE                         R2 K4 [{"shouldShow"}]
       10 NAMECALL                         R3 R0 K5 ["shouldShowInstances"]
       12 CALL                             R3 1 1
       13 SETTABLEKS                       R3 R2 K3 ["shouldShow"]
       15 SETTABLEKS                       R2 R0 K6 ["state"]
       17 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 NAMECALL                         R1 R0 K0 ["setView"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R4 K1 ["AssetType"]
        4 GETTABLEKS                       R5 R1 K1 ["AssetType"]
        6 JUMPIFNOTEQ                      R4 R5 ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 GETTABLEKS                       R5 R0 K0 ["props"]
       12 GETTABLEKS                       R5 R5 K2 ["selectedColor"]
       14 GETTABLEKS                       R6 R1 K2 ["selectedColor"]
       16 JUMPIFNOTEQ                      R5 R6 ; [+2]
       18 LOADB                            R4 0 +1
       19 LOADB                            R4 1
       20 JUMPIFNOT                        R4 ; [+15]
       21 JUMPIF                           R3 ; [+14]
       22 GETTABLEKS                       R5 R0 K3 ["makeupHeadRef"]
       24 JUMPIFNOT                        R5 ; [+11]
       25 GETTABLEKS                       R5 R0 K0 ["props"]
       27 GETTABLEKS                       R5 R5 K2 ["selectedColor"]
       29 JUMPIF                           R5 ; [+1]
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R6 R0 K3 ["makeupHeadRef"]
       33 SETTABLEKS                       R5 R6 K4 ["Color"]
       35 RETURN                           R0 0
       36 JUMPIF                           R3 ; [+23]
       37 JUMPIF                           R4 ; [+22]
       38 GETUPVAL                         R5 1
       39 CALL                             R5 0 1
       40 JUMPIFNOT                        R5 ; [+8]
       41 GETTABLEKS                       R5 R0 K0 ["props"]
       43 GETTABLEKS                       R5 R5 K5 ["CameraPreset"]
       45 GETTABLEKS                       R6 R1 K5 ["CameraPreset"]
       47 JUMPIFNOTEQ                      R5 R6 ; [+12]
       49 GETUPVAL                         R5 2
       50 CALL                             R5 0 1
       51 JUMPIFNOT                        R5 ; [+11]
       52 GETTABLEKS                       R5 R0 K0 ["props"]
       54 GETTABLEKS                       R5 R5 K6 ["SkinColor"]
       56 GETTABLEKS                       R6 R1 K6 ["SkinColor"]
       58 JUMPIFEQ                         R5 R6 ; [+4]
       60 NAMECALL                         R5 R0 K7 ["setView"]
       62 CALL                             R5 1 0
       63 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Plugin"]
        5 JUMPIFNOT                        R0 ; [+8]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["Plugin"]
       11 NAMECALL                         R0 R0 K2 ["get"]
       13 CALL                             R0 1 1
       14 GETUPVAL                         R1 1
       15 GETUPVAL                         R2 2
       16 GETUPVAL                         R4 3
       17 CALL                             R4 0 -1
       18 FASTCALL                         TONUMBER ; [+2]
       19 GETIMPORT                        R3 K4 [tonumber]
       21 CALL                             R3 -1 1
       22 GETUPVAL                         R4 4
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K0 ["props"]
       26 GETTABLEKS                       R5 R5 K5 ["instances"]
       28 GETUPVAL                         R6 0
       29 GETTABLEKS                       R6 R6 K0 ["props"]
       31 GETTABLEKS                       R6 R6 K6 ["selectedColor"]
       33 GETUPVAL                         R7 0
       34 GETTABLEKS                       R7 R7 K0 ["props"]
       36 GETTABLEKS                       R7 R7 K7 ["AssetType"]
       38 MOVE                             R8 R0
       39 CALL                             R1 7 1
       40 GETUPVAL                         R2 0
       41 SETTABLEKS                       R1 R2 K8 ["makeupHeadRef"]
       43 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isUGCBundleType"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["props"]
        6 GETTABLEKS                       R1 R1 K2 ["AssetType"]
        8 CALL                             R0 1 1
        9 JUMPIFNOT                        R0 ; [+9]
       10 GETUPVAL                         R2 2
       11 CALL                             R2 0 1
       12 JUMPIFNOT                        R2 ; [+6]
       13 GETUPVAL                         R1 3
       14 GETUPVAL                         R3 4
       15 NAMECALL                         R1 R1 K3 ["CloneAndFixUpForUpload"]
       17 CALL                             R1 2 1
       18 JUMP                             ; [+4]
       19 GETUPVAL                         R1 4
       20 NAMECALL                         R1 R1 K4 ["Clone"]
       22 CALL                             R1 1 1
       23 GETUPVAL                         R2 5
       24 MOVE                             R3 R1
       25 CALL                             R2 1 0
       26 JUMPIFNOT                        R0 ; [+15]
       27 GETUPVAL                         R2 6
       28 GETTABLEKS                       R2 R2 K5 ["removeAllUGCBUndleUnknownMeshParts"]
       30 MOVE                             R3 R1
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K1 ["props"]
       34 GETTABLEKS                       R4 R4 K2 ["AssetType"]
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K1 ["props"]
       39 GETTABLEKS                       R5 R5 K6 ["AllowedBundleTypeSettings"]
       41 CALL                             R2 3 0
       42 GETUPVAL                         R2 7
       43 SETTABLEKS                       R2 R1 K7 ["Parent"]
       45 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["shouldShow"]
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 CALL                             R1 0 1
        8 JUMPIFNOT                        R1 ; [+10]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K2 ["isTextDocumentAsset"]
       12 GETTABLEKS                       R2 R0 K3 ["props"]
       14 GETTABLEKS                       R2 R2 K4 ["AssetType"]
       16 CALL                             R1 1 1
       17 JUMPIFNOT                        R1 ; [+1]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R1 R0 K3 ["props"]
       21 GETTABLEKS                       R1 R1 K4 ["AssetType"]
       23 GETIMPORT                        R2 K7 [Enum.AssetType.EmoteAnimation]
       25 JUMPIFNOTEQ                      R1 R2 ; [+2]
       27 RETURN                           R0 0
       28 GETUPVAL                         R1 1
       29 GETTABLEKS                       R1 R1 K8 ["isAnimationBundleType"]
       31 GETTABLEKS                       R2 R0 K3 ["props"]
       33 GETTABLEKS                       R2 R2 K4 ["AssetType"]
       35 CALL                             R1 1 1
       36 JUMPIFNOT                        R1 ; [+1]
       37 RETURN                           R0 0
       38 GETTABLEKS                       R1 R0 K3 ["props"]
       40 GETTABLEKS                       R1 R1 K4 ["AssetType"]
       42 JUMPIFNOT                        R1 ; [+14]
       43 GETUPVAL                         R1 2
       44 GETTABLEKS                       R1 R1 K9 ["MAKEUP_ASSET_TYPES"]
       46 JUMPIFNOT                        R1 ; [+10]
       47 GETIMPORT                        R1 K12 [table.find]
       49 GETUPVAL                         R2 2
       50 GETTABLEKS                       R2 R2 K9 ["MAKEUP_ASSET_TYPES"]
       52 GETTABLEKS                       R3 R0 K3 ["props"]
       54 GETTABLEKS                       R3 R3 K4 ["AssetType"]
       56 CALL                             R1 2 1
       57 GETTABLEKS                       R2 R0 K13 ["viewportRef"]
       59 GETTABLEKS                       R2 R2 K14 ["current"]
       61 JUMPIFNOT                        R2 ; [+15]
       62 NAMECALL                         R3 R2 K15 ["ClearAllChildren"]
       64 CALL                             R3 1 0
       65 GETUPVAL                         R3 3
       66 CALL                             R3 0 1
       67 JUMPIFNOT                        R3 ; [+6]
       68 GETUPVAL                         R3 4
       69 GETTABLEKS                       R3 R3 K16 ["applyToViewport"]
       71 MOVE                             R4 R2
       72 LOADNIL                          R5
       73 CALL                             R3 2 0
       74 LOADNIL                          R3
       75 SETTABLEKS                       R3 R0 K17 ["makeupHeadRef"]
       77 JUMPIFNOT                        R1 ; [+10]
       78 GETIMPORT                        R3 K20 [task.spawn]
       80 NEWCLOSURE                       R4 P0
       81 CAPTURE                          VAL R0
       82 CAPTURE                          UPVAL U5
       83 CAPTURE                          VAL R2
       84 CAPTURE                          UPVAL U6
       85 CAPTURE                          UPVAL U7
       86 CALL                             R3 1 0
       87 RETURN                           R0 0
       88 GETTABLEKS                       R3 R0 K3 ["props"]
       90 GETTABLEKS                       R3 R3 K21 ["instances"]
       92 JUMPIFNOT                        R3 ; [+194]
       93 NAMECALL                         R3 R2 K15 ["ClearAllChildren"]
       95 CALL                             R3 1 0
       96 GETIMPORT                        R3 K24 [Instance.new]
       98 LOADK                            R4 K25 ["Camera"]
       99 CALL                             R3 1 1
      100 LOADK                            R4 K25 ["Camera"]
      101 SETTABLEKS                       R4 R3 K26 ["Name"]
      103 SETTABLEKS                       R2 R3 K27 ["Parent"]
      105 SETTABLEKS                       R3 R2 K28 ["CurrentCamera"]
      107 GETIMPORT                        R4 K24 [Instance.new]
      109 LOADK                            R5 K29 ["Model"]
      110 CALL                             R4 1 1
      111 SETTABLEKS                       R2 R4 K27 ["Parent"]
      113 GETIMPORT                        R5 K31 [pairs]
      115 GETTABLEKS                       R6 R0 K3 ["props"]
      117 GETTABLEKS                       R6 R6 K21 ["instances"]
      119 CALL                             R5 1 3
      120 FORGPREP_NEXT                    R5
      121 LOADK                            R12 K32 ["LuaSourceContainer"]
      122 NAMECALL                         R10 R9 K33 ["IsA"]
      124 CALL                             R10 2 1
      125 JUMPIF                           R10 ; [+13]
      126 NEWCLOSURE                       R11 P1
      127 CAPTURE                          UPVAL U1
      128 CAPTURE                          VAL R0
      129 CAPTURE                          UPVAL U8
      130 CAPTURE                          UPVAL U9
      131 CAPTURE                          VAL R9
      132 CAPTURE                          UPVAL U10
      133 CAPTURE                          UPVAL U11
      134 CAPTURE                          VAL R4
      135 FASTPCALL                        pcall 1 ; [+2]
      136 GETIMPORT                        R10 K35 [pcall]
      138 CALL                             R10 1 0
      139 FORGLOOP                         R5 2 ; [-19]
      141 GETUPVAL                         R5 12
      142 MOVE                             R6 R4
      143 CALL                             R5 1 0
      144 NAMECALL                         R5 R0 K36 ["getSkinColor"]
      146 CALL                             R5 1 1
      147 JUMPIFNOT                        R5 ; [+6]
      148 GETUPVAL                         R6 13
      149 GETTABLEKS                       R6 R6 K37 ["applyToBodyParts"]
      151 MOVE                             R7 R4
      152 MOVE                             R8 R5
      153 CALL                             R6 2 0
      154 NAMECALL                         R6 R0 K38 ["getFixedCameraPreset"]
      156 CALL                             R6 1 1
      157 GETTABLEKS                       R9 R0 K3 ["props"]
      159 GETTABLEKS                       R9 R9 K21 ["instances"]
      161 LENGTH                           R8 R9
      162 JUMPIFNOTEQKN                    R8 K39 [1] ; [+7]
      164 GETTABLEKS                       R8 R0 K3 ["props"]
      166 GETTABLEKS                       R8 R8 K21 ["instances"]
      168 GETTABLEN                        R7 R8 1
      169 JUMPIF                           R7 ; [+1]
      170 MOVE                             R7 R4
      171 LOADK                            R10 K40 ["ThumbnailConfiguration"]
      172 NAMECALL                         R8 R7 K41 ["FindFirstChild"]
      174 CALL                             R8 2 1
      175 LOADK                            R11 K42 ["ThumbnailCamera"]
      176 NAMECALL                         R9 R7 K41 ["FindFirstChild"]
      178 CALL                             R9 2 1
      179 LOADB                            R10 0
      180 JUMPIFNOT                        R6 ; [+9]
      181 GETUPVAL                         R11 14
      182 GETTABLEKS                       R11 R11 K43 ["computePresetCameraCFrame"]
      184 MOVE                             R12 R4
      185 MOVE                             R13 R6
      186 CALL                             R11 2 1
      187 SETTABLEKS                       R11 R3 K44 ["CFrame"]
      189 JUMP                             ; [+58]
      190 JUMPIFNOT                        R8 ; [+43]
      191 LOADK                            R13 K45 ["Configuration"]
      192 NAMECALL                         R11 R8 K33 ["IsA"]
      194 CALL                             R11 2 1
      195 JUMPIFNOT                        R11 ; [+38]
      196 LOADK                            R13 K46 ["ThumbnailCameraTarget"]
      197 NAMECALL                         R11 R8 K41 ["FindFirstChild"]
      199 CALL                             R11 2 1
      200 LOADK                            R14 K47 ["ThumbnailCameraValue"]
      201 NAMECALL                         R12 R8 K41 ["FindFirstChild"]
      203 CALL                             R12 2 1
      204 JUMPIFNOT                        R11 ; [+43]
      205 LOADK                            R15 K48 ["ObjectValue"]
      206 NAMECALL                         R13 R11 K33 ["IsA"]
      208 CALL                             R13 2 1
      209 JUMPIFNOT                        R13 ; [+38]
      210 JUMPIFNOT                        R12 ; [+37]
      211 LOADK                            R15 K49 ["CFrameValue"]
      212 NAMECALL                         R13 R12 K33 ["IsA"]
      214 CALL                             R13 2 1
      215 JUMPIFNOT                        R13 ; [+32]
      216 GETTABLEKS                       R13 R11 K50 ["Value"]
      218 JUMPIFNOT                        R13 ; [+29]
      219 LOADK                            R16 K51 ["BasePart"]
      220 NAMECALL                         R14 R13 K33 ["IsA"]
      222 CALL                             R14 2 1
      223 JUMPIFNOT                        R14 ; [+24]
      224 GETTABLEKS                       R14 R13 K44 ["CFrame"]
      226 GETTABLEKS                       R16 R12 K50 ["Value"]
      228 NAMECALL                         R14 R14 K52 ["toWorldSpace"]
      230 CALL                             R14 2 1
      231 SETTABLEKS                       R14 R3 K44 ["CFrame"]
      233 JUMP                             ; [+14]
      234 JUMPIFNOT                        R9 ; [+8]
      235 LOADK                            R13 K25 ["Camera"]
      236 NAMECALL                         R11 R9 K33 ["IsA"]
      238 CALL                             R11 2 1
      239 JUMPIFNOT                        R11 ; [+3]
      240 SETTABLEKS                       R9 R2 K28 ["CurrentCamera"]
      242 JUMP                             ; [+5]
      243 GETUPVAL                         R11 7
      244 MOVE                             R12 R3
      245 MOVE                             R13 R4
      246 CALL                             R11 2 0
      247 LOADB                            R10 1
      248 LOADNIL                          R11
      249 NAMECALL                         R12 R0 K53 ["shouldZoomToFill"]
      251 CALL                             R12 1 1
      252 JUMPIFNOT                        R12 ; [+27]
      253 GETTABLEKS                       R13 R2 K28 ["CurrentCamera"]
      255 OR                               R12 R13 R3
      256 GETUPVAL                         R13 4
      257 GETTABLEKS                       R13 R13 K54 ["computeCrop"]
      259 MOVE                             R14 R4
      260 GETTABLEKS                       R15 R12 K44 ["CFrame"]
      262 GETTABLEKS                       R16 R12 K55 ["FieldOfView"]
      264 GETUPVAL                         R17 4
      265 GETTABLEKS                       R17 R17 K56 ["getAspect"]
      267 GETTABLEKS                       R18 R2 K27 ["Parent"]
      269 CALL                             R17 1 1
      270 MOVE                             R18 R10
      271 CALL                             R13 5 1
      272 MOVE                             R11 R13
      273 JUMPIFNOT                        R11 ; [+6]
      274 JUMPIFNOTEQ                      R12 R3 ; [+5]
      276 GETTABLEKS                       R13 R11 K57 ["cameraCFrame"]
      278 SETTABLEKS                       R13 R3 K44 ["CFrame"]
      280 JUMPIFNOT                        R11 ; [+6]
      281 GETUPVAL                         R12 4
      282 GETTABLEKS                       R12 R12 K16 ["applyToViewport"]
      284 MOVE                             R13 R2
      285 MOVE                             R14 R11
      286 CALL                             R12 2 0
      287 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["supportsAssetType"]
        6 GETTABLEKS                       R2 R0 K1 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["AssetType"]
       10 CALL                             R1 1 1
       11 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K0 ["props"]
        7 GETTABLEKS                       R1 R1 K1 ["CameraPreset"]
        9 JUMPIFNOT                        R1 ; [+6]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["isIdentityPreset"]
       13 MOVE                             R3 R1
       14 CALL                             R2 1 1
       15 JUMPIFNOT                        R2 ; [+2]
       16 LOADNIL                          R2
       17 RETURN                           R2 1
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K3 ["canApply"]
       21 GETTABLEKS                       R3 R0 K0 ["props"]
       23 GETTABLEKS                       R3 R3 K4 ["AssetType"]
       25 GETTABLEKS                       R4 R0 K0 ["props"]
       27 GETTABLEKS                       R4 R4 K5 ["instances"]
       29 CALL                             R2 2 1
       30 JUMPIF                           R2 ; [+2]
       31 LOADNIL                          R2
       32 RETURN                           R2 1
       33 RETURN                           R1 1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["supportsAssetType"]
        8 GETTABLEKS                       R2 R0 K1 ["props"]
       10 GETTABLEKS                       R2 R2 K2 ["AssetType"]
       12 CALL                             R1 1 1
       13 JUMPIF                           R1 ; [+2]
       14 LOADNIL                          R1
       15 RETURN                           R1 1
       16 GETTABLEKS                       R1 R0 K1 ["props"]
       18 GETTABLEKS                       R1 R1 K3 ["SkinColor"]
       20 RETURN                           R1 1

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["instances"]
        4 JUMPIFNOT                        R1 ; [+16]
        5 GETTABLEKS                       R2 R0 K0 ["props"]
        7 GETTABLEKS                       R2 R2 K1 ["instances"]
        9 LENGTH                           R1 R2
       10 LOADN                            R2 0
       11 JUMPIFNOTLT                      R2 R1 ; [+9]
       13 GETTABLEKS                       R2 R0 K0 ["props"]
       15 GETTABLEKS                       R2 R2 K1 ["instances"]
       17 GETTABLEN                        R1 R2 1
       18 GETTABLEKS                       R1 R1 K2 ["Name"]
       20 RETURN                           R1 1
       21 LOADK                            R1 K3 [""]
       22 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["isWithinPreviewLimit"]
        6 GETTABLEKS                       R2 R0 K1 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["instances"]
       10 CALL                             R1 1 -1
       11 RETURN                           R1 -1
       12 GETTABLEKS                       R1 R0 K1 ["props"]
       14 GETTABLEKS                       R1 R1 K2 ["instances"]
       16 JUMPIFNOTEQKNIL                  R1 ; [+3]
       18 LOADB                            R1 0
       19 RETURN                           R1 1
       20 LOADN                            R1 0
       21 GETTABLEKS                       R2 R0 K1 ["props"]
       23 GETTABLEKS                       R2 R2 K2 ["instances"]
       25 LOADNIL                          R3
       26 LOADNIL                          R4
       27 FORGPREP                         R2
       28 NAMECALL                         R8 R6 K3 ["GetDescendants"]
       30 CALL                             R8 1 1
       31 LENGTH                           R7 R8
       32 ADD                              R1 R1 R7
       33 GETUPVAL                         R7 2
       34 CALL                             R7 0 1
       35 JUMPIFNOTLE                      R7 R1 ; [+3]
       37 LOADB                            R7 0
       38 RETURN                           R7 1
       39 FORGLOOP                         R2 2 ; [-12]
       41 LOADB                            R2 1
       42 RETURN                           R2 1

PROTO_24:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["title"]
        8 JUMPIF                           R4 ; [+3]
        9 NAMECALL                         R4 R0 K4 ["getName"]
       11 CALL                             R4 1 1
       12 LOADB                            R5 1
       13 GETTABLEKS                       R6 R1 K5 ["ShowTitle"]
       15 JUMPIFEQKNIL                     R6 ; [+3]
       17 GETTABLEKS                       R5 R1 K6 ["showTitle"]
       19 GETTABLEKS                       R6 R1 K7 ["Position"]
       21 JUMPIF                           R6 ; [+5]
       22 GETIMPORT                        R6 K10 [UDim2.fromScale]
       24 LOADN                            R7 1
       25 LOADN                            R8 1
       26 CALL                             R6 2 1
       27 GETTABLEKS                       R8 R1 K12 ["titleHeight"]
       29 ORK                              R7 R8 K11 [24]
       30 GETTABLEKS                       R9 R1 K14 ["titlePadding"]
       32 ORK                              R8 R9 K13 [12]
       33 GETTABLEKS                       R10 R1 K16 ["LayoutOrder"]
       35 ORK                              R9 R10 K15 [1]
       36 GETTABLEKS                       R11 R1 K17 ["AssetType"]
       38 GETIMPORT                        R12 K20 [Enum.AssetType.EmoteAnimation]
       40 JUMPIFEQ                         R11 R12 ; [+2]
       42 LOADB                            R10 0 +1
       43 LOADB                            R10 1
       44 GETUPVAL                         R11 0
       45 GETTABLEKS                       R11 R11 K21 ["isAnimationBundleType"]
       47 GETTABLEKS                       R12 R1 K17 ["AssetType"]
       49 CALL                             R11 1 1
       50 JUMPIF                           R10 ; [+1]
       51 JUMPIFNOT                        R11 ; [+55]
       52 LOADNIL                          R12
       53 LOADNIL                          R13
       54 GETTABLEKS                       R14 R1 K22 ["UploadSucceeded"]
       56 JUMPIFNOTEQKB                    R14 FALSE ; [+20]
       58 GETTABLEKS                       R14 R3 K23 ["dialog"]
       60 GETTABLEKS                       R12 R14 K24 ["alertIcon"]
       62 GETIMPORT                        R14 K26 [UDim2.fromOffset]
       64 LOADN                            R15 96
       65 LOADN                            R16 96
       66 CALL                             R14 2 1
       67 MOVE                             R13 R14
       68 GETIMPORT                        R14 K28 [UDim2.new]
       70 LOADK                            R15 K29 [0.5]
       71 LOADN                            R16 -48
       72 LOADK                            R17 K29 [0.5]
       73 LOADN                            R18 -264
       74 CALL                             R14 4 1
       75 MOVE                             R6 R14
       76 JUMP                             ; [+10]
       77 JUMPIFNOT                        R10 ; [+2]
       78 LOADK                            R12 K30 ["rbxasset://textures/StudioToolbox/DefaultEmoteAnimation.png"]
       79 JUMP                             ; [+5]
       80 GETUPVAL                         R14 1
       81 GETTABLEKS                       R14 R14 K31 ["getAvatarAnimationsBundleThumbnailUri"]
       83 CALL                             R14 0 1
       84 MOVE                             R12 R14
       85 GETTABLEKS                       R13 R1 K32 ["Size"]
       87 GETUPVAL                         R14 2
       88 GETTABLEKS                       R14 R14 K33 ["createElement"]
       90 GETUPVAL                         R15 3
       91 DUPTABLE                         R16 K39 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"], ["defaultImage"] = ""}]
       92 SETTABLEKS                       R13 R16 K32 ["Size"]
       94 SETTABLEKS                       R6 R16 K7 ["Position"]
       96 SETTABLEKS                       R12 R16 K35 ["Image"]
       98 JUMPIFNOT                        R11 ; [+3]
       99 GETIMPORT                        R17 K41 [Enum.ScaleType.Fit]
      101 JUMP                             ; [+1]
      102 LOADNIL                          R17
      103 SETTABLEKS                       R17 R16 K36 ["ScaleType"]
      105 CALL                             R14 2 -1
      106 RETURN                           R14 -1
      107 GETUPVAL                         R12 4
      108 GETTABLEKS                       R12 R12 K27 ["new"]
      110 CALL                             R12 0 1
      111 JUMPIFNOT                        R5 ; [+9]
      112 GETIMPORT                        R13 K28 [UDim2.new]
      114 LOADN                            R14 1
      115 LOADN                            R15 0
      116 LOADN                            R16 1
      117 ADD                              R18 R7 R8
      118 MINUS                            R17 R18
      119 CALL                             R13 4 1
      120 JUMPIF                           R13 ; [+5]
      121 GETIMPORT                        R13 K10 [UDim2.fromScale]
      123 LOADN                            R14 1
      124 LOADN                            R15 1
      125 CALL                             R13 2 1
      126 GETUPVAL                         R14 5
      127 GETTABLEKS                       R14 R14 K33 ["createElement"]
      129 GETUPVAL                         R15 6
      130 GETTABLEKS                       R15 R15 K42 ["View"]
      132 DUPTABLE                         R16 K45 [{["tag"] = "col align-x-left align-y-top", ["Size"], ["Position"], ["LayoutOrder"]}]
      133 GETTABLEKS                       R17 R1 K32 ["Size"]
      135 SETTABLEKS                       R17 R16 K32 ["Size"]
      137 SETTABLEKS                       R6 R16 K7 ["Position"]
      139 SETTABLEKS                       R9 R16 K16 ["LayoutOrder"]
      141 DUPTABLE                         R17 K48 [{"ViewportWrapper", "Title"}]
      142 GETUPVAL                         R18 5
      143 GETTABLEKS                       R18 R18 K33 ["createElement"]
      145 GETUPVAL                         R19 6
      146 GETTABLEKS                       R19 R19 K42 ["View"]
      148 DUPTABLE                         R20 K52 [{["tag"] = "stroke-default radius-medium", ["LayoutOrder"], ["Size"], ["BackgroundColor3"], ["ClipsDescendants"]}]
      149 NAMECALL                         R21 R12 K53 ["getNextOrder"]
      151 CALL                             R21 1 1
      152 SETTABLEKS                       R21 R20 K16 ["LayoutOrder"]
      154 SETTABLEKS                       R13 R20 K32 ["Size"]
      156 GETTABLEKS                       R21 R3 K54 ["thumbnailPreview"]
      158 GETTABLEKS                       R21 R21 K55 ["background"]
      160 SETTABLEKS                       R21 R20 K50 ["BackgroundColor3"]
      162 GETUPVAL                         R22 7
      163 CALL                             R22 0 1
      164 JUMPIFNOT                        R22 ; [+2]
      165 LOADB                            R21 1
      166 JUMP                             ; [+1]
      167 LOADNIL                          R21
      168 SETTABLEKS                       R21 R20 K51 ["ClipsDescendants"]
      170 GETUPVAL                         R22 8
      171 CALL                             R22 0 1
      172 JUMPIFNOT                        R22 ; [+16]
      173 GETUPVAL                         R22 0
      174 GETTABLEKS                       R22 R22 K56 ["isTextDocumentAsset"]
      176 GETTABLEKS                       R23 R1 K17 ["AssetType"]
      178 CALL                             R22 1 1
      179 JUMPIFNOT                        R22 ; [+9]
      180 DUPTABLE                         R21 K58 [{"TextDocumentIcon"}]
      181 GETUPVAL                         R22 5
      182 GETTABLEKS                       R22 R22 K33 ["createElement"]
      184 GETUPVAL                         R23 9
      185 CALL                             R22 1 1
      186 SETTABLEKS                       R22 R21 K57 ["TextDocumentIcon"]
      188 JUMP                             ; [+96]
      189 GETTABLEKS                       R22 R0 K59 ["state"]
      191 GETTABLEKS                       R22 R22 K60 ["shouldShow"]
      193 JUMPIFNOT                        R22 ; [+27]
      194 DUPTABLE                         R21 K62 [{"Viewport"}]
      195 GETUPVAL                         R22 5
      196 GETTABLEKS                       R22 R22 K33 ["createElement"]
      198 LOADK                            R23 K63 ["ViewportFrame"]
      199 DUPTABLE                         R24 K65 [{["ref"], ["Size"], ["BackgroundColor3"], ["BackgroundTransparency"] = 1}]
      200 GETTABLEKS                       R25 R0 K66 ["viewportRef"]
      202 SETTABLEKS                       R25 R24 K64 ["ref"]
      204 GETIMPORT                        R25 K10 [UDim2.fromScale]
      206 LOADN                            R26 1
      207 LOADN                            R27 1
      208 CALL                             R25 2 1
      209 SETTABLEKS                       R25 R24 K32 ["Size"]
      211 GETTABLEKS                       R25 R3 K54 ["thumbnailPreview"]
      213 GETTABLEKS                       R25 R25 K55 ["background"]
      215 SETTABLEKS                       R25 R24 K50 ["BackgroundColor3"]
      217 CALL                             R22 2 1
      218 SETTABLEKS                       R22 R21 K61 ["Viewport"]
      220 JUMP                             ; [+64]
      221 DUPTABLE                         R21 K68 [{"Tooltip"}]
      222 GETUPVAL                         R22 5
      223 GETTABLEKS                       R22 R22 K33 ["createElement"]
      225 GETUPVAL                         R23 6
      226 GETTABLEKS                       R23 R23 K67 ["Tooltip"]
      228 DUPTABLE                         R24 K69 [{"title"}]
      229 LOADK                            R27 K70 ["AssetThumbnailPreview"]
      230 LOADK                            R28 K71 ["PreviewTooBig"]
      231 NAMECALL                         R25 R2 K72 ["getText"]
      233 CALL                             R25 3 1
      234 SETTABLEKS                       R25 R24 K3 ["title"]
      236 NEWTABLE                         R25 0 1
      238 GETUPVAL                         R26 5
      239 GETTABLEKS                       R26 R26 K33 ["createElement"]
      241 GETUPVAL                         R27 6
      242 GETTABLEKS                       R27 R27 K42 ["View"]
      244 DUPTABLE                         R28 K74 [{["tag"] = "align-x-center align-y-center size-full"}]
      245 DUPTABLE                         R29 K75 [{"Image"}]
      246 GETUPVAL                         R30 5
      247 GETTABLEKS                       R30 R30 K33 ["createElement"]
      249 GETUPVAL                         R31 6
      250 GETTABLEKS                       R31 R31 K35 ["Image"]
      252 DUPTABLE                         R32 K77 [{"Image", "ImageColor3", "Size"}]
      253 GETUPVAL                         R33 10
      254 GETTABLEKS                       R33 R33 K78 ["WARNING_ICON"]
      256 SETTABLEKS                       R33 R32 K35 ["Image"]
      258 GETTABLEKS                       R33 R3 K54 ["thumbnailPreview"]
      260 GETTABLEKS                       R33 R33 K79 ["text"]
      262 SETTABLEKS                       R33 R32 K76 ["ImageColor3"]
      264 GETTABLEKS                       R33 R3 K54 ["thumbnailPreview"]
      266 GETTABLEKS                       R33 R33 K80 ["warningIconSize"]
      268 JUMPIF                           R33 ; [+5]
      269 GETIMPORT                        R33 K26 [UDim2.fromOffset]
      271 LOADN                            R34 96
      272 LOADN                            R35 96
      273 CALL                             R33 2 1
      274 SETTABLEKS                       R33 R32 K32 ["Size"]
      276 CALL                             R30 2 1
      277 SETTABLEKS                       R30 R29 K35 ["Image"]
      279 CALL                             R26 3 -1
      280 SETLIST                          R25 R26 -1 [1]
      282 CALL                             R22 3 1
      283 SETTABLEKS                       R22 R21 K67 ["Tooltip"]
      285 CALL                             R18 3 1
      286 SETTABLEKS                       R18 R17 K46 ["ViewportWrapper"]
      288 MOVE                             R18 R5
      289 JUMPIFNOT                        R18 ; [+24]
      290 GETUPVAL                         R18 5
      291 GETTABLEKS                       R18 R18 K33 ["createElement"]
      293 GETUPVAL                         R19 6
      294 GETTABLEKS                       R19 R19 K81 ["Text"]
      296 DUPTABLE                         R20 K83 [{["tag"] = "padding-top-medium text-body-medium text-align-x-center text-align-y-top content-default", ["Text"], ["LayoutOrder"], ["Size"]}]
      297 SETTABLEKS                       R4 R20 K81 ["Text"]
      299 NAMECALL                         R21 R12 K53 ["getNextOrder"]
      301 CALL                             R21 1 1
      302 SETTABLEKS                       R21 R20 K16 ["LayoutOrder"]
      304 GETIMPORT                        R21 K28 [UDim2.new]
      306 LOADN                            R22 1
      307 LOADN                            R23 0
      308 LOADN                            R24 0
      309 MOVE                             R25 R7
      310 CALL                             R21 4 1
      311 SETTABLEKS                       R21 R20 K32 ["Size"]
      313 CALL                             R18 2 1
      314 SETTABLEKS                       R18 R17 K47 ["Title"]
      316 CALL                             R14 3 -1
      317 RETURN                           R14 -1

PROTO_25:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K1 [{"instances"}]
        6 GETTABLEKS                       R3 R0 K0 ["instances"]
        8 SETTABLEKS                       R3 R2 K0 ["instances"]
       10 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["React"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Roact"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["RoactRodux"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R1 K9 ["Framework"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K5 [require]
       35 GETTABLEKS                       R7 R1 K10 ["Foundation"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R0 K11 ["Src"]
       40 GETTABLEKS                       R7 R7 K12 ["Util"]
       42 GETIMPORT                        R8 K5 [require]
       44 GETTABLEKS                       R9 R7 K13 ["Images"]
       46 CALL                             R8 1 1
       47 GETIMPORT                        R9 K5 [require]
       49 GETTABLEKS                       R10 R7 K14 ["AssetConfigUtil"]
       51 CALL                             R9 1 1
       52 GETIMPORT                        R10 K5 [require]
       54 GETTABLEKS                       R11 R7 K15 ["AssetConfigConstants"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K5 [require]
       59 GETTABLEKS                       R12 R7 K16 ["Services"]
       61 CALL                             R11 1 1
       62 GETIMPORT                        R12 K5 [require]
       64 GETTABLEKS                       R13 R7 K17 ["ThumbnailCameraPresets"]
       66 CALL                             R12 1 1
       67 GETIMPORT                        R13 K5 [require]
       69 GETTABLEKS                       R14 R7 K18 ["ThumbnailCamera"]
       71 CALL                             R13 1 1
       72 GETIMPORT                        R14 K5 [require]
       74 GETTABLEKS                       R15 R7 K19 ["ThumbnailSkinColor"]
       76 CALL                             R14 1 1
       77 GETTABLEKS                       R15 R11 K20 ["GetService"]
       79 LOADK                            R16 K21 ["InsertService"]
       80 CALL                             R15 1 1
       81 GETTABLEKS                       R16 R11 K20 ["GetService"]
       83 LOADK                            R17 K22 ["AssetQualityService"]
       84 CALL                             R16 1 1
       85 GETIMPORT                        R17 K24 [game]
       87 LOADK                            R19 K25 ["Players"]
       88 NAMECALL                         R17 R17 K20 ["GetService"]
       90 CALL                             R17 2 1
       91 GETIMPORT                        R18 K24 [game]
       93 LOADK                            R20 K26 ["CoreGui"]
       94 NAMECALL                         R18 R18 K20 ["GetService"]
       96 CALL                             R18 2 1
       97 GETTABLEKS                       R19 R5 K27 ["ContextServices"]
       99 GETTABLEKS                       R20 R19 K28 ["withContext"]
      101 GETTABLEKS                       R21 R19 K29 ["Stylizer"]
      103 GETTABLEKS                       R22 R5 K12 ["Util"]
      105 GETTABLEKS                       R22 R22 K30 ["LayoutOrderIterator"]
      107 GETIMPORT                        R23 K5 [require]
      109 GETTABLEKS                       R24 R0 K11 ["Src"]
      111 GETTABLEKS                       R24 R24 K31 ["Flags"]
      113 GETTABLEKS                       R24 R24 K32 ["getFIntAssetConfigDescendantsPreviewLimit"]
      115 CALL                             R23 1 1
      116 GETIMPORT                        R24 K5 [require]
      118 GETTABLEKS                       R25 R0 K11 ["Src"]
      120 GETTABLEKS                       R25 R25 K31 ["Flags"]
      122 GETTABLEKS                       R25 R25 K33 ["getFStringDefaultDynamicHeadAssetId"]
      124 CALL                             R24 1 1
      125 GETIMPORT                        R25 K5 [require]
      127 GETTABLEKS                       R26 R0 K11 ["Src"]
      129 GETTABLEKS                       R26 R26 K31 ["Flags"]
      131 GETTABLEKS                       R26 R26 K34 ["getFFlagFixMakeupHeadPreloadLeak"]
      133 CALL                             R25 1 1
      134 GETIMPORT                        R26 K5 [require]
      136 GETTABLEKS                       R27 R0 K11 ["Src"]
      138 GETTABLEKS                       R27 R27 K31 ["Flags"]
      140 GETTABLEKS                       R27 R27 K35 ["getEngineFeatureStudioTextDocumentUploadAsset"]
      142 CALL                             R26 1 1
      143 GETIMPORT                        R27 K5 [require]
      145 GETTABLEKS                       R28 R0 K11 ["Src"]
      147 GETTABLEKS                       R28 R28 K31 ["Flags"]
      149 GETTABLEKS                       R28 R28 K36 ["getFFlagToolboxThumbnailCameraPresets"]
      151 CALL                             R27 1 1
      152 GETIMPORT                        R28 K5 [require]
      154 GETTABLEKS                       R29 R0 K11 ["Src"]
      156 GETTABLEKS                       R29 R29 K31 ["Flags"]
      158 GETTABLEKS                       R29 R29 K37 ["getFFlagToolboxThumbnailSkinColor"]
      160 CALL                             R28 1 1
      161 GETIMPORT                        R29 K5 [require]
      163 GETTABLEKS                       R30 R7 K38 ["AvatarAnimationStudioToolboxTextures"]
      165 CALL                             R29 1 1
      166 GETIMPORT                        R30 K41 [Color3.fromHex]
      168 LOADK                            R31 K42 ["#A3A2A5"]
      169 CALL                             R30 1 1
      170 GETIMPORT                        R31 K5 [require]
      172 GETTABLEKS                       R32 R7 K43 ["AssetThumbnailPreviewUtil"]
      174 CALL                             R31 1 1
      175 GETIMPORT                        R32 K5 [require]
      177 GETTABLEKS                       R33 R0 K11 ["Src"]
      179 GETTABLEKS                       R33 R33 K31 ["Flags"]
      181 GETTABLEKS                       R33 R33 K44 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      183 CALL                             R32 1 1
      184 GETIMPORT                        R33 K5 [require]
      186 GETTABLEKS                       R34 R0 K11 ["Src"]
      188 GETTABLEKS                       R34 R34 K45 ["Components"]
      190 GETTABLEKS                       R34 R34 K46 ["ImageWithDefault"]
      192 CALL                             R33 1 1
      193 GETIMPORT                        R34 K5 [require]
      195 GETTABLEKS                       R35 R0 K11 ["Src"]
      197 GETTABLEKS                       R35 R35 K45 ["Components"]
      199 GETTABLEKS                       R35 R35 K47 ["AssetConfiguration"]
      201 GETTABLEKS                       R35 R35 K48 ["TextDocumentIcon"]
      203 CALL                             R34 1 1
      204 LOADB                            R35 0
      205 LOADN                            R36 0
      206 DUPCLOSURE                       R37 K49 [PROTO_1]
      207 CAPTURE                          VAL R17
      208 NEWCLOSURE                       R38 P1
      209 CAPTURE                          VAL R24
      210 CAPTURE                          VAL R18
      211 CAPTURE                          REF R35
      212 CAPTURE                          REF R36
      213 CAPTURE                          VAL R37
      214 CAPTURE                          VAL R25
      215 NEWCLOSURE                       R39 P2
      216 CAPTURE                          VAL R25
      217 CAPTURE                          VAL R18
      218 CAPTURE                          REF R36
      219 CAPTURE                          REF R35
      220 DUPCLOSURE                       R40 K50 [PROTO_5]
      221 DUPCLOSURE                       R41 K51 [PROTO_6]
      222 DUPCLOSURE                       R42 K52 [PROTO_7]
      223 CAPTURE                          VAL R27
      224 CAPTURE                          VAL R13
      225 NEWTABLE                         R43 8 0
      227 GETIMPORT                        R44 K56 [Enum.AssetType.EyebrowAccessory]
      229 LOADK                            R45 K57 ["Eyebrow"]
      230 SETTABLE                         R45 R43 R44
      231 GETIMPORT                        R44 K59 [Enum.AssetType.EyelashAccessory]
      233 LOADK                            R45 K60 ["Eyelash"]
      234 SETTABLE                         R45 R43 R44
      235 GETIMPORT                        R44 K62 [Enum.AssetType.EyeMakeup]
      237 LOADK                            R45 K63 ["Eyes"]
      238 SETTABLE                         R45 R43 R44
      239 GETIMPORT                        R44 K65 [Enum.AssetType.FaceMakeup]
      241 LOADK                            R45 K66 ["Face"]
      242 SETTABLE                         R45 R43 R44
      243 GETIMPORT                        R44 K68 [Enum.AssetType.LipMakeup]
      245 LOADK                            R45 K69 ["Lips"]
      246 SETTABLE                         R45 R43 R44
      247 DUPCLOSURE                       R44 K70 [PROTO_10]
      248 CAPTURE                          VAL R43
      249 CAPTURE                          VAL R15
      250 DUPCLOSURE                       R45 K71 [PROTO_11]
      251 CAPTURE                          VAL R44
      252 CAPTURE                          VAL R37
      253 CAPTURE                          VAL R9
      254 CAPTURE                          VAL R30
      255 GETTABLEKS                       R46 R3 K72 ["PureComponent"]
      257 LOADK                            R48 K73 ["AssetThumbnailPreview"]
      258 NAMECALL                         R46 R46 K74 ["extend"]
      260 CALL                             R46 2 1
      261 DUPCLOSURE                       R47 K75 [PROTO_12]
      262 CAPTURE                          VAL R3
      263 SETTABLEKS                       R47 R46 K76 ["init"]
      265 DUPCLOSURE                       R47 K77 [PROTO_13]
      266 CAPTURE                          VAL R38
      267 SETTABLEKS                       R47 R46 K78 ["didMount"]
      269 DUPCLOSURE                       R47 K79 [PROTO_14]
      270 CAPTURE                          VAL R39
      271 SETTABLEKS                       R47 R46 K80 ["willUnmount"]
      273 DUPCLOSURE                       R47 K81 [PROTO_15]
      274 CAPTURE                          VAL R30
      275 CAPTURE                          VAL R27
      276 CAPTURE                          VAL R28
      277 SETTABLEKS                       R47 R46 K82 ["didUpdate"]
      279 DUPCLOSURE                       R47 K83 [PROTO_18]
      280 CAPTURE                          VAL R26
      281 CAPTURE                          VAL R9
      282 CAPTURE                          VAL R10
      283 CAPTURE                          VAL R27
      284 CAPTURE                          VAL R13
      285 CAPTURE                          VAL R45
      286 CAPTURE                          VAL R24
      287 CAPTURE                          VAL R42
      288 CAPTURE                          VAL R32
      289 CAPTURE                          VAL R16
      290 CAPTURE                          VAL R40
      291 CAPTURE                          VAL R31
      292 CAPTURE                          VAL R41
      293 CAPTURE                          VAL R14
      294 CAPTURE                          VAL R12
      295 SETTABLEKS                       R47 R46 K84 ["setView"]
      297 DUPCLOSURE                       R47 K85 [PROTO_19]
      298 CAPTURE                          VAL R27
      299 CAPTURE                          VAL R12
      300 SETTABLEKS                       R47 R46 K86 ["shouldZoomToFill"]
      302 DUPCLOSURE                       R47 K87 [PROTO_20]
      303 CAPTURE                          VAL R27
      304 CAPTURE                          VAL R12
      305 SETTABLEKS                       R47 R46 K88 ["getFixedCameraPreset"]
      307 DUPCLOSURE                       R47 K89 [PROTO_21]
      308 CAPTURE                          VAL R28
      309 CAPTURE                          VAL R14
      310 SETTABLEKS                       R47 R46 K90 ["getSkinColor"]
      312 DUPCLOSURE                       R47 K91 [PROTO_22]
      313 SETTABLEKS                       R47 R46 K92 ["getName"]
      315 DUPCLOSURE                       R47 K93 [PROTO_23]
      316 CAPTURE                          VAL R27
      317 CAPTURE                          VAL R31
      318 CAPTURE                          VAL R23
      319 SETTABLEKS                       R47 R46 K94 ["shouldShowInstances"]
      321 DUPCLOSURE                       R47 K95 [PROTO_24]
      322 CAPTURE                          VAL R9
      323 CAPTURE                          VAL R29
      324 CAPTURE                          VAL R3
      325 CAPTURE                          VAL R33
      326 CAPTURE                          VAL R22
      327 CAPTURE                          VAL R2
      328 CAPTURE                          VAL R6
      329 CAPTURE                          VAL R27
      330 CAPTURE                          VAL R26
      331 CAPTURE                          VAL R34
      332 CAPTURE                          VAL R8
      333 SETTABLEKS                       R47 R46 K96 ["render"]
      335 DUPCLOSURE                       R47 K97 [PROTO_25]
      336 MOVE                             R48 R20
      337 DUPTABLE                         R49 K100 [{"Localization", "Stylizer", "Plugin"}]
      338 GETTABLEKS                       R50 R19 K98 ["Localization"]
      340 SETTABLEKS                       R50 R49 K98 ["Localization"]
      342 GETTABLEKS                       R50 R19 K29 ["Stylizer"]
      344 SETTABLEKS                       R50 R49 K29 ["Stylizer"]
      346 GETTABLEKS                       R50 R19 K99 ["Plugin"]
      348 SETTABLEKS                       R50 R49 K99 ["Plugin"]
      350 CALL                             R48 1 1
      351 MOVE                             R49 R46
      352 CALL                             R48 1 1
      353 MOVE                             R46 R48
      354 GETTABLEKS                       R48 R4 K101 ["connect"]
      356 MOVE                             R49 R47
      357 CALL                             R48 1 1
      358 MOVE                             R49 R46
      359 CALL                             R48 1 -1
      360 CLOSEUPVALS                      R35
      361 RETURN                           R48 -1
