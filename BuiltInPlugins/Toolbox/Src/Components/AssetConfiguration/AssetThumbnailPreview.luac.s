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
       36 JUMPIF                           R3 ; [+12]
       37 JUMPIF                           R4 ; [+11]
       38 GETUPVAL                         R5 1
       39 CALL                             R5 0 1
       40 JUMPIFNOT                        R5 ; [+11]
       41 GETTABLEKS                       R5 R0 K0 ["props"]
       43 GETTABLEKS                       R5 R5 K5 ["CameraPreset"]
       45 GETTABLEKS                       R6 R1 K5 ["CameraPreset"]
       47 JUMPIFEQ                         R5 R6 ; [+4]
       49 NAMECALL                         R5 R0 K6 ["setView"]
       51 CALL                             R5 1 0
       52 RETURN                           R0 0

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
       92 JUMPIFNOT                        R3 ; [+184]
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
      144 NAMECALL                         R5 R0 K36 ["getFixedCameraPreset"]
      146 CALL                             R5 1 1
      147 GETTABLEKS                       R8 R0 K3 ["props"]
      149 GETTABLEKS                       R8 R8 K21 ["instances"]
      151 LENGTH                           R7 R8
      152 JUMPIFNOTEQKN                    R7 K37 [1] ; [+7]
      154 GETTABLEKS                       R7 R0 K3 ["props"]
      156 GETTABLEKS                       R7 R7 K21 ["instances"]
      158 GETTABLEN                        R6 R7 1
      159 JUMPIF                           R6 ; [+1]
      160 MOVE                             R6 R4
      161 LOADK                            R9 K38 ["ThumbnailConfiguration"]
      162 NAMECALL                         R7 R6 K39 ["FindFirstChild"]
      164 CALL                             R7 2 1
      165 LOADK                            R10 K40 ["ThumbnailCamera"]
      166 NAMECALL                         R8 R6 K39 ["FindFirstChild"]
      168 CALL                             R8 2 1
      169 LOADB                            R9 0
      170 JUMPIFNOT                        R5 ; [+9]
      171 GETUPVAL                         R10 13
      172 GETTABLEKS                       R10 R10 K41 ["computePresetCameraCFrame"]
      174 MOVE                             R11 R4
      175 MOVE                             R12 R5
      176 CALL                             R10 2 1
      177 SETTABLEKS                       R10 R3 K42 ["CFrame"]
      179 JUMP                             ; [+58]
      180 JUMPIFNOT                        R7 ; [+43]
      181 LOADK                            R12 K43 ["Configuration"]
      182 NAMECALL                         R10 R7 K33 ["IsA"]
      184 CALL                             R10 2 1
      185 JUMPIFNOT                        R10 ; [+38]
      186 LOADK                            R12 K44 ["ThumbnailCameraTarget"]
      187 NAMECALL                         R10 R7 K39 ["FindFirstChild"]
      189 CALL                             R10 2 1
      190 LOADK                            R13 K45 ["ThumbnailCameraValue"]
      191 NAMECALL                         R11 R7 K39 ["FindFirstChild"]
      193 CALL                             R11 2 1
      194 JUMPIFNOT                        R10 ; [+43]
      195 LOADK                            R14 K46 ["ObjectValue"]
      196 NAMECALL                         R12 R10 K33 ["IsA"]
      198 CALL                             R12 2 1
      199 JUMPIFNOT                        R12 ; [+38]
      200 JUMPIFNOT                        R11 ; [+37]
      201 LOADK                            R14 K47 ["CFrameValue"]
      202 NAMECALL                         R12 R11 K33 ["IsA"]
      204 CALL                             R12 2 1
      205 JUMPIFNOT                        R12 ; [+32]
      206 GETTABLEKS                       R12 R10 K48 ["Value"]
      208 JUMPIFNOT                        R12 ; [+29]
      209 LOADK                            R15 K49 ["BasePart"]
      210 NAMECALL                         R13 R12 K33 ["IsA"]
      212 CALL                             R13 2 1
      213 JUMPIFNOT                        R13 ; [+24]
      214 GETTABLEKS                       R13 R12 K42 ["CFrame"]
      216 GETTABLEKS                       R15 R11 K48 ["Value"]
      218 NAMECALL                         R13 R13 K50 ["toWorldSpace"]
      220 CALL                             R13 2 1
      221 SETTABLEKS                       R13 R3 K42 ["CFrame"]
      223 JUMP                             ; [+14]
      224 JUMPIFNOT                        R8 ; [+8]
      225 LOADK                            R12 K25 ["Camera"]
      226 NAMECALL                         R10 R8 K33 ["IsA"]
      228 CALL                             R10 2 1
      229 JUMPIFNOT                        R10 ; [+3]
      230 SETTABLEKS                       R8 R2 K28 ["CurrentCamera"]
      232 JUMP                             ; [+5]
      233 GETUPVAL                         R10 7
      234 MOVE                             R11 R3
      235 MOVE                             R12 R4
      236 CALL                             R10 2 0
      237 LOADB                            R9 1
      238 LOADNIL                          R10
      239 NAMECALL                         R11 R0 K51 ["shouldZoomToFill"]
      241 CALL                             R11 1 1
      242 JUMPIFNOT                        R11 ; [+27]
      243 GETTABLEKS                       R12 R2 K28 ["CurrentCamera"]
      245 OR                               R11 R12 R3
      246 GETUPVAL                         R12 4
      247 GETTABLEKS                       R12 R12 K52 ["computeCrop"]
      249 MOVE                             R13 R4
      250 GETTABLEKS                       R14 R11 K42 ["CFrame"]
      252 GETTABLEKS                       R15 R11 K53 ["FieldOfView"]
      254 GETUPVAL                         R16 4
      255 GETTABLEKS                       R16 R16 K54 ["getAspect"]
      257 GETTABLEKS                       R17 R2 K27 ["Parent"]
      259 CALL                             R16 1 1
      260 MOVE                             R17 R9
      261 CALL                             R12 5 1
      262 MOVE                             R10 R12
      263 JUMPIFNOT                        R10 ; [+6]
      264 JUMPIFNOTEQ                      R11 R3 ; [+5]
      266 GETTABLEKS                       R12 R10 K55 ["cameraCFrame"]
      268 SETTABLEKS                       R12 R3 K42 ["CFrame"]
      270 JUMPIFNOT                        R10 ; [+6]
      271 GETUPVAL                         R11 4
      272 GETTABLEKS                       R11 R11 K16 ["applyToViewport"]
      274 MOVE                             R12 R2
      275 MOVE                             R13 R10
      276 CALL                             R11 2 0
      277 RETURN                           R0 0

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

PROTO_22:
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

PROTO_23:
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
       21 JUMPIF                           R6 ; [+7]
       22 GETIMPORT                        R6 K10 [UDim2.new]
       24 LOADN                            R7 1
       25 LOADN                            R8 0
       26 LOADN                            R9 1
       27 LOADN                            R10 0
       28 CALL                             R6 4 1
       29 GETTABLEKS                       R8 R1 K12 ["titleHeight"]
       31 ORK                              R7 R8 K11 [24]
       32 GETTABLEKS                       R9 R1 K14 ["titlePadding"]
       34 ORK                              R8 R9 K13 [12]
       35 GETTABLEKS                       R10 R1 K16 ["LayoutOrder"]
       37 ORK                              R9 R10 K15 [1]
       38 GETTABLEKS                       R11 R1 K17 ["AssetType"]
       40 GETIMPORT                        R12 K20 [Enum.AssetType.EmoteAnimation]
       42 JUMPIFEQ                         R11 R12 ; [+2]
       44 LOADB                            R10 0 +1
       45 LOADB                            R10 1
       46 GETUPVAL                         R11 0
       47 GETTABLEKS                       R11 R11 K21 ["isAnimationBundleType"]
       49 GETTABLEKS                       R12 R1 K17 ["AssetType"]
       51 CALL                             R11 1 1
       52 JUMPIF                           R10 ; [+1]
       53 JUMPIFNOT                        R11 ; [+57]
       54 LOADNIL                          R12
       55 LOADNIL                          R13
       56 GETTABLEKS                       R14 R1 K22 ["UploadSucceeded"]
       58 JUMPIFNOTEQKB                    R14 FALSE ; [+22]
       60 GETTABLEKS                       R14 R3 K23 ["dialog"]
       62 GETTABLEKS                       R12 R14 K24 ["alertIcon"]
       64 GETIMPORT                        R14 K10 [UDim2.new]
       66 LOADN                            R15 0
       67 LOADN                            R16 96
       68 LOADN                            R17 0
       69 LOADN                            R18 96
       70 CALL                             R14 4 1
       71 MOVE                             R13 R14
       72 GETIMPORT                        R14 K10 [UDim2.new]
       74 LOADK                            R15 K25 [0.5]
       75 LOADN                            R16 -48
       76 LOADK                            R17 K25 [0.5]
       77 LOADN                            R18 -264
       78 CALL                             R14 4 1
       79 MOVE                             R6 R14
       80 JUMP                             ; [+10]
       81 JUMPIFNOT                        R10 ; [+2]
       82 LOADK                            R12 K26 ["rbxasset://textures/StudioToolbox/DefaultEmoteAnimation.png"]
       83 JUMP                             ; [+5]
       84 GETUPVAL                         R14 1
       85 GETTABLEKS                       R14 R14 K27 ["getAvatarAnimationsBundleThumbnailUri"]
       87 CALL                             R14 0 1
       88 MOVE                             R12 R14
       89 GETTABLEKS                       R13 R1 K28 ["Size"]
       91 GETUPVAL                         R14 2
       92 GETTABLEKS                       R14 R14 K29 ["createElement"]
       94 GETUPVAL                         R15 3
       95 DUPTABLE                         R16 K35 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["Image"], ["ScaleType"], ["defaultImage"] = ""}]
       96 SETTABLEKS                       R13 R16 K28 ["Size"]
       98 SETTABLEKS                       R6 R16 K7 ["Position"]
      100 SETTABLEKS                       R12 R16 K31 ["Image"]
      102 JUMPIFNOT                        R11 ; [+3]
      103 GETIMPORT                        R17 K37 [Enum.ScaleType.Fit]
      105 JUMP                             ; [+1]
      106 LOADNIL                          R17
      107 SETTABLEKS                       R17 R16 K32 ["ScaleType"]
      109 CALL                             R14 2 -1
      110 RETURN                           R14 -1
      111 GETUPVAL                         R12 4
      112 GETTABLEKS                       R12 R12 K9 ["new"]
      114 CALL                             R12 0 1
      115 JUMPIFNOT                        R5 ; [+9]
      116 GETIMPORT                        R13 K10 [UDim2.new]
      118 LOADN                            R14 1
      119 LOADN                            R15 0
      120 LOADN                            R16 1
      121 ADD                              R18 R7 R8
      122 MINUS                            R17 R18
      123 CALL                             R13 4 1
      124 JUMPIF                           R13 ; [+7]
      125 GETIMPORT                        R13 K10 [UDim2.new]
      127 LOADN                            R14 1
      128 LOADN                            R15 0
      129 LOADN                            R16 1
      130 LOADN                            R17 0
      131 CALL                             R13 4 1
      132 GETUPVAL                         R14 5
      133 GETTABLEKS                       R14 R14 K29 ["createElement"]
      135 GETUPVAL                         R15 6
      136 GETTABLEKS                       R15 R15 K38 ["View"]
      138 DUPTABLE                         R16 K41 [{["tag"] = "col align-x-left align-y-top", ["Size"], ["Position"], ["LayoutOrder"]}]
      139 GETTABLEKS                       R17 R1 K28 ["Size"]
      141 SETTABLEKS                       R17 R16 K28 ["Size"]
      143 SETTABLEKS                       R6 R16 K7 ["Position"]
      145 SETTABLEKS                       R9 R16 K16 ["LayoutOrder"]
      147 DUPTABLE                         R17 K44 [{"ViewportWrapper", "Title"}]
      148 GETUPVAL                         R18 5
      149 GETTABLEKS                       R18 R18 K29 ["createElement"]
      151 GETUPVAL                         R19 6
      152 GETTABLEKS                       R19 R19 K38 ["View"]
      154 DUPTABLE                         R20 K48 [{["tag"] = "stroke-default radius-medium", ["LayoutOrder"], ["Size"], ["BackgroundColor3"], ["ClipsDescendants"]}]
      155 NAMECALL                         R21 R12 K49 ["getNextOrder"]
      157 CALL                             R21 1 1
      158 SETTABLEKS                       R21 R20 K16 ["LayoutOrder"]
      160 SETTABLEKS                       R13 R20 K28 ["Size"]
      162 GETTABLEKS                       R21 R3 K50 ["thumbnailPreview"]
      164 GETTABLEKS                       R21 R21 K51 ["background"]
      166 SETTABLEKS                       R21 R20 K46 ["BackgroundColor3"]
      168 GETUPVAL                         R22 7
      169 CALL                             R22 0 1
      170 JUMPIFNOT                        R22 ; [+2]
      171 LOADB                            R21 1
      172 JUMP                             ; [+1]
      173 LOADNIL                          R21
      174 SETTABLEKS                       R21 R20 K47 ["ClipsDescendants"]
      176 GETUPVAL                         R22 8
      177 CALL                             R22 0 1
      178 JUMPIFNOT                        R22 ; [+16]
      179 GETUPVAL                         R22 0
      180 GETTABLEKS                       R22 R22 K52 ["isTextDocumentAsset"]
      182 GETTABLEKS                       R23 R1 K17 ["AssetType"]
      184 CALL                             R22 1 1
      185 JUMPIFNOT                        R22 ; [+9]
      186 DUPTABLE                         R21 K54 [{"TextDocumentIcon"}]
      187 GETUPVAL                         R22 5
      188 GETTABLEKS                       R22 R22 K29 ["createElement"]
      190 GETUPVAL                         R23 9
      191 CALL                             R22 1 1
      192 SETTABLEKS                       R22 R21 K53 ["TextDocumentIcon"]
      194 JUMP                             ; [+98]
      195 GETTABLEKS                       R22 R0 K55 ["state"]
      197 GETTABLEKS                       R22 R22 K56 ["shouldShow"]
      199 JUMPIFNOT                        R22 ; [+29]
      200 DUPTABLE                         R21 K58 [{"Viewport"}]
      201 GETUPVAL                         R22 5
      202 GETTABLEKS                       R22 R22 K29 ["createElement"]
      204 LOADK                            R23 K59 ["ViewportFrame"]
      205 DUPTABLE                         R24 K61 [{["ref"], ["Size"], ["BackgroundColor3"], ["BackgroundTransparency"] = 1}]
      206 GETTABLEKS                       R25 R0 K62 ["viewportRef"]
      208 SETTABLEKS                       R25 R24 K60 ["ref"]
      210 GETIMPORT                        R25 K10 [UDim2.new]
      212 LOADN                            R26 1
      213 LOADN                            R27 0
      214 LOADN                            R28 1
      215 LOADN                            R29 0
      216 CALL                             R25 4 1
      217 SETTABLEKS                       R25 R24 K28 ["Size"]
      219 GETTABLEKS                       R25 R3 K50 ["thumbnailPreview"]
      221 GETTABLEKS                       R25 R25 K51 ["background"]
      223 SETTABLEKS                       R25 R24 K46 ["BackgroundColor3"]
      225 CALL                             R22 2 1
      226 SETTABLEKS                       R22 R21 K57 ["Viewport"]
      228 JUMP                             ; [+64]
      229 DUPTABLE                         R21 K64 [{"Tooltip"}]
      230 GETUPVAL                         R22 5
      231 GETTABLEKS                       R22 R22 K29 ["createElement"]
      233 GETUPVAL                         R23 6
      234 GETTABLEKS                       R23 R23 K63 ["Tooltip"]
      236 DUPTABLE                         R24 K65 [{"title"}]
      237 LOADK                            R27 K66 ["AssetThumbnailPreview"]
      238 LOADK                            R28 K67 ["PreviewTooBig"]
      239 NAMECALL                         R25 R2 K68 ["getText"]
      241 CALL                             R25 3 1
      242 SETTABLEKS                       R25 R24 K3 ["title"]
      244 NEWTABLE                         R25 0 1
      246 GETUPVAL                         R26 5
      247 GETTABLEKS                       R26 R26 K29 ["createElement"]
      249 GETUPVAL                         R27 6
      250 GETTABLEKS                       R27 R27 K38 ["View"]
      252 DUPTABLE                         R28 K70 [{["tag"] = "align-x-center align-y-center size-full"}]
      253 DUPTABLE                         R29 K71 [{"Image"}]
      254 GETUPVAL                         R30 5
      255 GETTABLEKS                       R30 R30 K29 ["createElement"]
      257 GETUPVAL                         R31 6
      258 GETTABLEKS                       R31 R31 K31 ["Image"]
      260 DUPTABLE                         R32 K73 [{"Image", "ImageColor3", "Size"}]
      261 GETUPVAL                         R33 10
      262 GETTABLEKS                       R33 R33 K74 ["WARNING_ICON"]
      264 SETTABLEKS                       R33 R32 K31 ["Image"]
      266 GETTABLEKS                       R33 R3 K50 ["thumbnailPreview"]
      268 GETTABLEKS                       R33 R33 K75 ["text"]
      270 SETTABLEKS                       R33 R32 K72 ["ImageColor3"]
      272 GETTABLEKS                       R33 R3 K50 ["thumbnailPreview"]
      274 GETTABLEKS                       R33 R33 K76 ["warningIconSize"]
      276 JUMPIF                           R33 ; [+5]
      277 GETIMPORT                        R33 K78 [UDim2.fromOffset]
      279 LOADN                            R34 96
      280 LOADN                            R35 96
      281 CALL                             R33 2 1
      282 SETTABLEKS                       R33 R32 K28 ["Size"]
      284 CALL                             R30 2 1
      285 SETTABLEKS                       R30 R29 K31 ["Image"]
      287 CALL                             R26 3 -1
      288 SETLIST                          R25 R26 -1 [1]
      290 CALL                             R22 3 1
      291 SETTABLEKS                       R22 R21 K63 ["Tooltip"]
      293 CALL                             R18 3 1
      294 SETTABLEKS                       R18 R17 K42 ["ViewportWrapper"]
      296 MOVE                             R18 R5
      297 JUMPIFNOT                        R18 ; [+24]
      298 GETUPVAL                         R18 5
      299 GETTABLEKS                       R18 R18 K29 ["createElement"]
      301 GETUPVAL                         R19 6
      302 GETTABLEKS                       R19 R19 K79 ["Text"]
      304 DUPTABLE                         R20 K81 [{["tag"] = "padding-top-medium text-body-medium text-align-x-center text-align-y-top content-default", ["Text"], ["LayoutOrder"], ["Size"]}]
      305 SETTABLEKS                       R4 R20 K79 ["Text"]
      307 NAMECALL                         R21 R12 K49 ["getNextOrder"]
      309 CALL                             R21 1 1
      310 SETTABLEKS                       R21 R20 K16 ["LayoutOrder"]
      312 GETIMPORT                        R21 K10 [UDim2.new]
      314 LOADN                            R22 1
      315 LOADN                            R23 0
      316 LOADN                            R24 0
      317 MOVE                             R25 R7
      318 CALL                             R21 4 1
      319 SETTABLEKS                       R21 R20 K28 ["Size"]
      321 CALL                             R18 2 1
      322 SETTABLEKS                       R18 R17 K43 ["Title"]
      324 CALL                             R14 3 -1
      325 RETURN                           R14 -1

PROTO_24:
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
       72 GETTABLEKS                       R14 R11 K19 ["GetService"]
       74 LOADK                            R15 K20 ["InsertService"]
       75 CALL                             R14 1 1
       76 GETTABLEKS                       R15 R11 K19 ["GetService"]
       78 LOADK                            R16 K21 ["AssetQualityService"]
       79 CALL                             R15 1 1
       80 GETIMPORT                        R16 K23 [game]
       82 LOADK                            R18 K24 ["Players"]
       83 NAMECALL                         R16 R16 K19 ["GetService"]
       85 CALL                             R16 2 1
       86 GETIMPORT                        R17 K23 [game]
       88 LOADK                            R19 K25 ["CoreGui"]
       89 NAMECALL                         R17 R17 K19 ["GetService"]
       91 CALL                             R17 2 1
       92 GETTABLEKS                       R18 R5 K26 ["ContextServices"]
       94 GETTABLEKS                       R19 R18 K27 ["withContext"]
       96 GETTABLEKS                       R20 R18 K28 ["Stylizer"]
       98 GETTABLEKS                       R21 R5 K12 ["Util"]
      100 GETTABLEKS                       R21 R21 K29 ["LayoutOrderIterator"]
      102 GETIMPORT                        R22 K5 [require]
      104 GETTABLEKS                       R23 R0 K11 ["Src"]
      106 GETTABLEKS                       R23 R23 K30 ["Flags"]
      108 GETTABLEKS                       R23 R23 K31 ["getFIntAssetConfigDescendantsPreviewLimit"]
      110 CALL                             R22 1 1
      111 GETIMPORT                        R23 K5 [require]
      113 GETTABLEKS                       R24 R0 K11 ["Src"]
      115 GETTABLEKS                       R24 R24 K30 ["Flags"]
      117 GETTABLEKS                       R24 R24 K32 ["getFStringDefaultDynamicHeadAssetId"]
      119 CALL                             R23 1 1
      120 GETIMPORT                        R24 K5 [require]
      122 GETTABLEKS                       R25 R0 K11 ["Src"]
      124 GETTABLEKS                       R25 R25 K30 ["Flags"]
      126 GETTABLEKS                       R25 R25 K33 ["getFFlagFixMakeupHeadPreloadLeak"]
      128 CALL                             R24 1 1
      129 GETIMPORT                        R25 K5 [require]
      131 GETTABLEKS                       R26 R0 K11 ["Src"]
      133 GETTABLEKS                       R26 R26 K30 ["Flags"]
      135 GETTABLEKS                       R26 R26 K34 ["getEngineFeatureStudioTextDocumentUploadAsset"]
      137 CALL                             R25 1 1
      138 GETIMPORT                        R26 K5 [require]
      140 GETTABLEKS                       R27 R0 K11 ["Src"]
      142 GETTABLEKS                       R27 R27 K30 ["Flags"]
      144 GETTABLEKS                       R27 R27 K35 ["getFFlagToolboxThumbnailCameraPresets"]
      146 CALL                             R26 1 1
      147 GETIMPORT                        R27 K5 [require]
      149 GETTABLEKS                       R28 R7 K36 ["AvatarAnimationStudioToolboxTextures"]
      151 CALL                             R27 1 1
      152 GETIMPORT                        R28 K39 [Color3.fromHex]
      154 LOADK                            R29 K40 ["#A3A2A5"]
      155 CALL                             R28 1 1
      156 GETIMPORT                        R29 K5 [require]
      158 GETTABLEKS                       R30 R7 K41 ["AssetThumbnailPreviewUtil"]
      160 CALL                             R29 1 1
      161 GETIMPORT                        R30 K5 [require]
      163 GETTABLEKS                       R31 R0 K11 ["Src"]
      165 GETTABLEKS                       R31 R31 K30 ["Flags"]
      167 GETTABLEKS                       R31 R31 K42 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      169 CALL                             R30 1 1
      170 GETIMPORT                        R31 K5 [require]
      172 GETTABLEKS                       R32 R0 K11 ["Src"]
      174 GETTABLEKS                       R32 R32 K43 ["Components"]
      176 GETTABLEKS                       R32 R32 K44 ["ImageWithDefault"]
      178 CALL                             R31 1 1
      179 GETIMPORT                        R32 K5 [require]
      181 GETTABLEKS                       R33 R0 K11 ["Src"]
      183 GETTABLEKS                       R33 R33 K43 ["Components"]
      185 GETTABLEKS                       R33 R33 K45 ["AssetConfiguration"]
      187 GETTABLEKS                       R33 R33 K46 ["TextDocumentIcon"]
      189 CALL                             R32 1 1
      190 LOADB                            R33 0
      191 LOADN                            R34 0
      192 DUPCLOSURE                       R35 K47 [PROTO_1]
      193 CAPTURE                          VAL R16
      194 NEWCLOSURE                       R36 P1
      195 CAPTURE                          VAL R23
      196 CAPTURE                          VAL R17
      197 CAPTURE                          REF R33
      198 CAPTURE                          REF R34
      199 CAPTURE                          VAL R35
      200 CAPTURE                          VAL R24
      201 NEWCLOSURE                       R37 P2
      202 CAPTURE                          VAL R24
      203 CAPTURE                          VAL R17
      204 CAPTURE                          REF R34
      205 CAPTURE                          REF R33
      206 DUPCLOSURE                       R38 K48 [PROTO_5]
      207 DUPCLOSURE                       R39 K49 [PROTO_6]
      208 DUPCLOSURE                       R40 K50 [PROTO_7]
      209 CAPTURE                          VAL R26
      210 CAPTURE                          VAL R13
      211 NEWTABLE                         R41 8 0
      213 GETIMPORT                        R42 K54 [Enum.AssetType.EyebrowAccessory]
      215 LOADK                            R43 K55 ["Eyebrow"]
      216 SETTABLE                         R43 R41 R42
      217 GETIMPORT                        R42 K57 [Enum.AssetType.EyelashAccessory]
      219 LOADK                            R43 K58 ["Eyelash"]
      220 SETTABLE                         R43 R41 R42
      221 GETIMPORT                        R42 K60 [Enum.AssetType.EyeMakeup]
      223 LOADK                            R43 K61 ["Eyes"]
      224 SETTABLE                         R43 R41 R42
      225 GETIMPORT                        R42 K63 [Enum.AssetType.FaceMakeup]
      227 LOADK                            R43 K64 ["Face"]
      228 SETTABLE                         R43 R41 R42
      229 GETIMPORT                        R42 K66 [Enum.AssetType.LipMakeup]
      231 LOADK                            R43 K67 ["Lips"]
      232 SETTABLE                         R43 R41 R42
      233 DUPCLOSURE                       R42 K68 [PROTO_10]
      234 CAPTURE                          VAL R41
      235 CAPTURE                          VAL R14
      236 DUPCLOSURE                       R43 K69 [PROTO_11]
      237 CAPTURE                          VAL R42
      238 CAPTURE                          VAL R35
      239 CAPTURE                          VAL R9
      240 CAPTURE                          VAL R28
      241 GETTABLEKS                       R44 R3 K70 ["PureComponent"]
      243 LOADK                            R46 K71 ["AssetThumbnailPreview"]
      244 NAMECALL                         R44 R44 K72 ["extend"]
      246 CALL                             R44 2 1
      247 DUPCLOSURE                       R45 K73 [PROTO_12]
      248 CAPTURE                          VAL R3
      249 SETTABLEKS                       R45 R44 K74 ["init"]
      251 DUPCLOSURE                       R45 K75 [PROTO_13]
      252 CAPTURE                          VAL R36
      253 SETTABLEKS                       R45 R44 K76 ["didMount"]
      255 DUPCLOSURE                       R45 K77 [PROTO_14]
      256 CAPTURE                          VAL R37
      257 SETTABLEKS                       R45 R44 K78 ["willUnmount"]
      259 DUPCLOSURE                       R45 K79 [PROTO_15]
      260 CAPTURE                          VAL R28
      261 CAPTURE                          VAL R26
      262 SETTABLEKS                       R45 R44 K80 ["didUpdate"]
      264 DUPCLOSURE                       R45 K81 [PROTO_18]
      265 CAPTURE                          VAL R25
      266 CAPTURE                          VAL R9
      267 CAPTURE                          VAL R10
      268 CAPTURE                          VAL R26
      269 CAPTURE                          VAL R13
      270 CAPTURE                          VAL R43
      271 CAPTURE                          VAL R23
      272 CAPTURE                          VAL R40
      273 CAPTURE                          VAL R30
      274 CAPTURE                          VAL R15
      275 CAPTURE                          VAL R38
      276 CAPTURE                          VAL R29
      277 CAPTURE                          VAL R39
      278 CAPTURE                          VAL R12
      279 SETTABLEKS                       R45 R44 K82 ["setView"]
      281 DUPCLOSURE                       R45 K83 [PROTO_19]
      282 CAPTURE                          VAL R26
      283 CAPTURE                          VAL R12
      284 SETTABLEKS                       R45 R44 K84 ["shouldZoomToFill"]
      286 DUPCLOSURE                       R45 K85 [PROTO_20]
      287 CAPTURE                          VAL R26
      288 CAPTURE                          VAL R12
      289 SETTABLEKS                       R45 R44 K86 ["getFixedCameraPreset"]
      291 DUPCLOSURE                       R45 K87 [PROTO_21]
      292 SETTABLEKS                       R45 R44 K88 ["getName"]
      294 DUPCLOSURE                       R45 K89 [PROTO_22]
      295 CAPTURE                          VAL R26
      296 CAPTURE                          VAL R29
      297 CAPTURE                          VAL R22
      298 SETTABLEKS                       R45 R44 K90 ["shouldShowInstances"]
      300 DUPCLOSURE                       R45 K91 [PROTO_23]
      301 CAPTURE                          VAL R9
      302 CAPTURE                          VAL R27
      303 CAPTURE                          VAL R3
      304 CAPTURE                          VAL R31
      305 CAPTURE                          VAL R21
      306 CAPTURE                          VAL R2
      307 CAPTURE                          VAL R6
      308 CAPTURE                          VAL R26
      309 CAPTURE                          VAL R25
      310 CAPTURE                          VAL R32
      311 CAPTURE                          VAL R8
      312 SETTABLEKS                       R45 R44 K92 ["render"]
      314 DUPCLOSURE                       R45 K93 [PROTO_24]
      315 MOVE                             R46 R19
      316 DUPTABLE                         R47 K96 [{"Localization", "Stylizer", "Plugin"}]
      317 GETTABLEKS                       R48 R18 K94 ["Localization"]
      319 SETTABLEKS                       R48 R47 K94 ["Localization"]
      321 GETTABLEKS                       R48 R18 K28 ["Stylizer"]
      323 SETTABLEKS                       R48 R47 K28 ["Stylizer"]
      325 GETTABLEKS                       R48 R18 K95 ["Plugin"]
      327 SETTABLEKS                       R48 R47 K95 ["Plugin"]
      329 CALL                             R46 1 1
      330 MOVE                             R47 R44
      331 CALL                             R46 1 1
      332 MOVE                             R44 R46
      333 GETTABLEKS                       R46 R4 K97 ["connect"]
      335 MOVE                             R47 R45
      336 CALL                             R46 1 1
      337 MOVE                             R47 R44
      338 CALL                             R46 1 -1
      339 CLOSEUPVALS                      R33
      340 RETURN                           R46 -1
