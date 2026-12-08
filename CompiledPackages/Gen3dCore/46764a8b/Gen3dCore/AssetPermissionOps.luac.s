PROTO_0:
        0 JUMPIFNOT                        R1 ; [+7]
        1 LOADN                            R2 0
        2 JUMPIFNOTLT                      R2 R1 ; [+5]
        4 DUPTABLE                         R2 K3 [{[1] = "Universe", ["subjectId"]}]
        5 SETTABLEKS                       R1 R2 K2 ["subjectId"]
        7 RETURN                           R2 1
        8 DUPTABLE                         R2 K5 [{[1] = "User", ["subjectId"]}]
        9 SETTABLEKS                       R0 R2 K2 ["subjectId"]
       11 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 DUPTABLE                         R9 K4 [{[1], ["action"] = "ForkAsset", ["assetId"]}]
        7 GETUPVAL                         R10 0
        8 SETTABLEKS                       R10 R9 K0 ["subject"]
       10 SETTABLEKS                       R6 R9 K3 ["assetId"]
       12 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       14 MOVE                             R8 R1
       15 GETIMPORT                        R7 K7 [table.insert]
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-13]
       20 GETUPVAL                         R2 1
       21 GETUPVAL                         R4 2
       22 GETUPVAL                         R5 3
       23 GETUPVAL                         R6 1
       24 DUPTABLE                         R8 K9 [{"requests"}]
       25 SETTABLEKS                       R1 R8 K8 ["requests"]
       27 NAMECALL                         R6 R6 K10 ["JSONEncode"]
       29 CALL                             R6 2 -1
       30 CALL                             R4 -1 -1
       31 NAMECALL                         R2 R2 K11 ["JSONDecode"]
       33 CALL                             R2 -1 1
       34 MOVE                             R3 R2
       35 JUMPIFNOT                        R3 ; [+2]
       36 GETTABLEKS                       R3 R2 K12 ["results"]
       38 FASTCALL1                        TYPEOF R3 ; [+3]
       39 MOVE                             R7 R3
       40 GETIMPORT                        R6 K14 [typeof]
       42 CALL                             R6 1 1
       43 JUMPIFEQKS                       R6 K5 ["table"] ; [+2]
       45 LOADB                            R5 0 +1
       46 LOADB                            R5 1
       47 FASTCALL2K                       ASSERT R5 K15 ; [+4]
       49 LOADK                            R6 K15 ["check-permissions response has no results"]
       50 GETIMPORT                        R4 K17 [assert]
       52 CALL                             R4 2 0
       53 NEWTABLE                         R4 0 0
       55 MOVE                             R5 R0
       56 LOADNIL                          R6
       57 LOADNIL                          R7
       58 FORGPREP                         R5
       59 GETTABLE                         R10 R3 R8
       60 JUMPIFNOTEQKNIL                  R10 ; [+2]
       62 LOADB                            R12 0 +1
       63 LOADB                            R12 1
       64 FASTCALL2K                       ASSERT R12 K18 ; [+4]
       66 LOADK                            R13 K18 ["check-permissions response is missing results"]
       67 GETIMPORT                        R11 K17 [assert]
       69 CALL                             R11 2 0
       70 LOADB                            R11 0
       71 GETTABLEKS                       R12 R10 K19 ["value"]
       73 JUMPIFEQKNIL                     R12 ; [+9]
       75 GETTABLEKS                       R12 R10 K19 ["value"]
       77 GETTABLEKS                       R12 R12 K20 ["status"]
       79 JUMPIFEQKS                       R12 K21 ["HasPermission"] ; [+2]
       81 LOADB                            R11 0 +1
       82 LOADB                            R11 1
       83 SETTABLE                         R11 R4 R9
       84 FORGLOOP                         R5 2 ; [-26]
       86 RETURN                           R4 1

PROTO_2:
        0 GETIMPORT                        R5 K2 [string.gsub]
        2 MOVE                             R6 R0
        3 LOADK                            R7 K3 ["/+$"]
        4 LOADK                            R8 K4 [""]
        5 CALL                             R5 3 1
        6 LOADK                            R6 K5 ["/asset-permissions-api/v1/assets/check-permissions"]
        7 CONCAT                           R4 R5 R6
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K6 ["getPermissionSubject"]
       11 MOVE                             R6 R2
       12 MOVE                             R7 R3
       13 CALL                             R5 2 1
       14 NEWCLOSURE                       R6 P0
       15 CAPTURE                          VAL R5
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R4
       19 RETURN                           R6 1

PROTO_3:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETIMPORT                        R1 K3 [string.match]
        8 MOVE                             R2 R0
        9 LOADK                            R3 K4 ["^rbxassetid://(%d+)"]
       10 CALL                             R1 2 1
       11 JUMPIF                           R1 ; [+11]
       12 GETIMPORT                        R1 K3 [string.match]
       14 MOVE                             R2 R0
       15 LOADK                            R3 K5 ["[?&][iI][dD]=(%d+)"]
       16 CALL                             R1 2 1
       17 JUMPIF                           R1 ; [+5]
       18 GETIMPORT                        R1 K3 [string.match]
       20 MOVE                             R2 R0
       21 LOADK                            R3 K6 ["^(%d+)$"]
       22 CALL                             R1 2 1
       23 JUMPIFNOT                        R1 ; [+6]
       24 FASTCALL1                        TONUMBER R1 ; [+3]
       25 MOVE                             R3 R1
       26 GETIMPORT                        R2 K8 [tonumber]
       28 CALL                             R2 1 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R2
       31 JUMPIFNOT                        R2 ; [+5]
       32 LOADN                            R4 0
       33 JUMPIFNOTLT                      R4 R2 ; [+3]
       35 MOVE                             R3 R2
       36 RETURN                           R3 1
       37 LOADNIL                          R3
       38 RETURN                           R3 1

PROTO_4:
        0 LOADK                            R3 K0 ["MeshPart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["parseAssetId"]
        9 GETTABLEKS                       R2 R0 K3 ["MeshContent"]
       11 GETTABLEKS                       R2 R2 K4 ["Uri"]
       13 CALL                             R1 1 1
       14 JUMPIF                           R1 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R3 1
       17 GETTABLE                         R2 R3 R1
       18 JUMPIF                           R2 ; [+11]
       19 NEWTABLE                         R2 0 0
       21 GETUPVAL                         R3 1
       22 SETTABLE                         R2 R3 R1
       23 GETUPVAL                         R4 2
       24 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       26 MOVE                             R5 R1
       27 GETIMPORT                        R3 K7 [table.insert]
       29 CALL                             R3 2 0
       30 GETTABLEKS                       R5 R0 K8 ["Name"]
       32 FASTCALL2                        TABLE_INSERT R2 R5 ; [+4]
       34 MOVE                             R4 R2
       35 GETIMPORT                        R3 K7 [table.insert]
       37 CALL                             R3 2 0
       38 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R2
        7 CAPTURE                          VAL R1
        8 MOVE                             R4 R3
        9 MOVE                             R5 R0
       10 CALL                             R4 1 0
       11 NAMECALL                         R4 R0 K0 ["GetDescendants"]
       13 CALL                             R4 1 3
       14 FORGPREP                         R4
       15 MOVE                             R9 R3
       16 MOVE                             R10 R8
       17 CALL                             R9 1 0
       18 FORGLOOP                         R4 2 ; [-4]
       20 RETURN                           R1 2

PROTO_6:
        0 GETTABLEKS                       R2 R1 K0 ["checkAssetPermissionsAsync"]
        2 GETUPVAL                         R3 0
        3 CALL                             R3 0 1
        4 JUMPIFNOT                        R3 ; [+1]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["collectMeshAssetIds"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 2
       12 NEWTABLE                         R5 0 0
       14 LOADN                            R8 1
       15 LENGTH                           R6 R3
       16 LOADN                            R7 50
       17 FORNPREP                         R6
       18 GETIMPORT                        R9 K4 [table.move]
       20 MOVE                             R10 R3
       21 MOVE                             R11 R8
       22 ADDK                             R14 R8 K6 [50]
       23 SUBK                             R13 R14 K5 [1]
       24 LENGTH                           R14 R3
       25 FASTCALL2                        MATH_MIN R13 R14 ; [+3]
       27 GETIMPORT                        R12 K9 [math.min]
       29 CALL                             R12 2 1
       30 LOADN                            R13 1
       31 NEWTABLE                         R14 0 0
       33 CALL                             R9 5 1
       34 MOVE                             R11 R2
       35 MOVE                             R12 R9
       36 FASTPCALL                        pcall 2 ; [+2]
       37 GETIMPORT                        R10 K11 [pcall]
       39 CALL                             R10 2 2
       40 JUMPIFNOT                        R10 ; [+7]
       41 FASTCALL1                        TYPEOF R11 ; [+3]
       42 MOVE                             R13 R11
       43 GETIMPORT                        R12 K13 [typeof]
       45 CALL                             R12 1 1
       46 JUMPIFEQKS                       R12 K2 ["table"] ; [+20]
       48 GETIMPORT                        R12 K15 [warn]
       50 LOADK                            R13 K16 ["[Gen3d] export permission check failed: %*"]
       51 FASTCALL1                        TOSTRING R11 ; [+3]
       52 MOVE                             R16 R11
       53 GETIMPORT                        R15 K18 [tostring]
       55 CALL                             R15 1 1
       56 NAMECALL                         R13 R13 K19 ["format"]
       58 CALL                             R13 2 1
       59 CALL                             R12 1 0
       60 GETIMPORT                        R12 K21 [error]
       62 GETUPVAL                         R13 1
       63 GETTABLEKS                       R13 R13 K22 ["UNVERIFIED_MESSAGE"]
       65 LOADN                            R14 0
       66 CALL                             R12 2 0
       67 MOVE                             R12 R9
       68 LOADNIL                          R13
       69 LOADNIL                          R14
       70 FORGPREP                         R12
       71 GETTABLE                         R17 R11 R16
       72 JUMPIFEQKB                       R17 TRUE ; [+14]
       74 GETTABLE                         R17 R4 R16
       75 LOADNIL                          R18
       76 LOADNIL                          R19
       77 FORGPREP                         R17
       78 FASTCALL2                        TABLE_INSERT R5 R21 ; [+5]
       80 MOVE                             R23 R5
       81 MOVE                             R24 R21
       82 GETIMPORT                        R22 K24 [table.insert]
       84 CALL                             R22 2 0
       85 FORGLOOP                         R17 2 ; [-8]
       87 FORGLOOP                         R12 2 ; [-17]
       89 FORNLOOP                         R6
       90 LENGTH                           R6 R5
       91 LOADN                            R7 0
       92 JUMPIFNOTLT                      R7 R6 ; [+17]
       94 GETIMPORT                        R6 K21 [error]
       96 LOADK                            R7 K25 ["%* %*"]
       97 GETUPVAL                         R9 1
       98 GETTABLEKS                       R9 R9 K26 ["DENIED_PREFIX"]
      100 GETIMPORT                        R10 K28 [table.concat]
      102 MOVE                             R11 R5
      103 LOADK                            R12 K29 [", "]
      104 CALL                             R10 2 1
      105 NAMECALL                         R7 R7 K19 ["format"]
      107 CALL                             R7 3 1
      108 LOADN                            R8 0
      109 CALL                             R6 2 0
      110 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["HostSurface"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K9 [require]
       20 GETTABLEKS                       R4 R0 K11 ["Flags"]
       22 GETTABLEKS                       R4 R4 K12 ["getFFlagGen3dExportPermissionCheck"]
       24 CALL                             R3 1 1
       25 NEWTABLE                         R4 8 0
       27 LOADK                            R5 K13 ["You do not have permission to export the following parts:"]
       28 SETTABLEKS                       R5 R4 K14 ["DENIED_PREFIX"]
       30 LOADK                            R5 K15 ["Unable to verify export permissions."]
       31 SETTABLEKS                       R5 R4 K16 ["UNVERIFIED_MESSAGE"]
       33 DUPCLOSURE                       R5 K17 [PROTO_0]
       34 SETTABLEKS                       R5 R4 K18 ["getPermissionSubject"]
       36 DUPCLOSURE                       R5 K19 [PROTO_2]
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R1
       39 SETTABLEKS                       R5 R4 K20 ["createChecker"]
       41 DUPCLOSURE                       R5 K21 [PROTO_3]
       42 SETTABLEKS                       R5 R4 K22 ["parseAssetId"]
       44 DUPCLOSURE                       R5 K23 [PROTO_5]
       45 CAPTURE                          VAL R4
       46 SETTABLEKS                       R5 R4 K24 ["collectMeshAssetIds"]
       48 DUPCLOSURE                       R5 K25 [PROTO_6]
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R4
       51 SETTABLEKS                       R5 R4 K26 ["assertCanExportAsync"]
       53 RETURN                           R4 1
