PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["getText"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Contexts"]
        3 GETTABLEKS                       R0 R0 K1 ["Localization"]
        5 GETTABLEKS                       R0 R0 K1 ["Localization"]
        7 GETTABLEKS                       R0 R0 K2 ["new"]
        9 DUPTABLE                         R1 K7 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "Gen3d"}]
       10 GETUPVAL                         R2 1
       11 SETTABLEKS                       R2 R1 K3 ["stringResourceTable"]
       13 GETUPVAL                         R2 2
       14 SETTABLEKS                       R2 R1 K4 ["translationResourceTable"]
       16 CALL                             R0 1 1
       17 NEWCLOSURE                       R1 P0
       18 CAPTURE                          VAL R0
       19 RETURN                           R1 1

PROTO_2:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 LOADNIL                          R2
       10 SETTABLE                         R2 R1 R0
       11 GETUPVAL                         R2 1
       12 GETTABLE                         R1 R2 R0
       13 JUMPIFNOT                        R1 ; [+8]
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K3 ["destroy"]
       17 MOVE                             R3 R1
       18 CALL                             R2 1 0
       19 GETUPVAL                         R2 1
       20 LOADNIL                          R3
       21 SETTABLE                         R3 R2 R0
       22 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getFFlagTextureGenUpgradeToQuality"]
        3 CALL                             R2 0 1
        4 JUMPIF                           R2 ; [+2]
        5 LOADB                            R2 1
        6 RETURN                           R2 1
        7 GETUPVAL                         R3 1
        8 GETTABLE                         R2 R3 R0
        9 JUMPIFEQ                         R2 R1 ; [+3]
       11 LOADB                            R2 0
       12 RETURN                           R2 1
       13 GETUPVAL                         R2 1
       14 LOADNIL                          R3
       15 SETTABLE                         R3 R2 R0
       16 LOADB                            R2 1
       17 RETURN                           R2 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["visible"]
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R2 R0 K1 ["selection"]
        8 GETTABLEKS                       R3 R2 K2 ["uniqueId"]
       10 JUMPIFEQKNIL                     R3 ; [+5]
       12 GETTABLEKS                       R3 R2 K2 ["uniqueId"]
       14 LOADB                            R4 1
       15 SETTABLE                         R4 R1 R3
       16 GETTABLEKS                       R3 R2 K3 ["memberUniqueIds"]
       18 JUMPIFEQKNIL                     R3 ; [+10]
       20 GETTABLEKS                       R3 R2 K3 ["memberUniqueIds"]
       22 LOADNIL                          R4
       23 LOADNIL                          R5
       24 FORGPREP                         R3
       25 LOADB                            R8 1
       26 SETTABLE                         R8 R1 R7
       27 FORGLOOP                         R3 2 ; [-3]
       29 RETURN                           R1 1

PROTO_5:
        0 LOADB                            R2 1
        1 GETUPVAL                         R4 0
        2 GETTABLE                         R3 R4 R0
        3 JUMPIFEQKNIL                     R3 ; [+12]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K0 ["getFFlagGen3dExportPermissionCheck"]
        8 CALL                             R2 0 1
        9 JUMPIFNOT                        R2 ; [+6]
       10 GETTABLEKS                       R3 R1 K1 ["status"]
       12 JUMPIFEQKS                       R3 K2 ["failed"] ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R1 1
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 SETUPVAL                         R1 0
        4 GETUPVAL                         R1 2
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETUPVAL                         R6 3
        9 GETTABLEKS                       R6 R6 K0 ["setLabelVisible"]
       11 MOVE                             R7 R5
       12 LOADB                            R8 1
       13 GETUPVAL                         R10 0
       14 GETTABLE                         R9 R10 R4
       15 JUMPIFEQKNIL                     R9 ; [+12]
       17 GETUPVAL                         R8 4
       18 GETTABLEKS                       R8 R8 K1 ["getFFlagGen3dExportPermissionCheck"]
       20 CALL                             R8 0 1
       21 JUMPIFNOT                        R8 ; [+6]
       22 GETTABLEKS                       R9 R5 K2 ["status"]
       24 JUMPIFEQKS                       R9 K3 ["failed"] ; [+2]
       26 LOADB                            R8 0 +1
       27 LOADB                            R8 1
       28 CALL                             R6 2 0
       29 FORGLOOP                         R1 2 ; [-22]
       31 RETURN                           R0 0

PROTO_7:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["string"] ; [+2]
        7 JUMP                             ; [+14]
        8 GETUPVAL                         R3 0
        9 LOADNIL                          R4
       10 SETTABLE                         R4 R3 R0
       11 GETUPVAL                         R4 1
       12 GETTABLE                         R3 R4 R0
       13 JUMPIFNOT                        R3 ; [+8]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K3 ["destroy"]
       17 MOVE                             R5 R3
       18 CALL                             R4 1 0
       19 GETUPVAL                         R4 1
       20 LOADNIL                          R5
       21 SETTABLE                         R5 R4 R0
       22 GETUPVAL                         R3 2
       23 GETTABLEKS                       R3 R3 K4 ["attachToInstance"]
       25 MOVE                             R4 R1
       26 DUPTABLE                         R5 K6 [{"autoDestroyOnSuccess"}]
       27 JUMPIFNOTEQKB                    R2 FALSE ; [+2]
       29 LOADB                            R6 0 +1
       30 LOADB                            R6 1
       31 SETTABLEKS                       R6 R5 K5 ["autoDestroyOnSuccess"]
       33 CALL                             R3 2 1
       34 GETUPVAL                         R4 2
       35 GETTABLEKS                       R4 R4 K7 ["setLabelVisible"]
       37 MOVE                             R5 R3
       38 LOADB                            R6 1
       39 GETUPVAL                         R8 3
       40 GETTABLE                         R7 R8 R0
       41 JUMPIFEQKNIL                     R7 ; [+12]
       43 GETUPVAL                         R6 4
       44 GETTABLEKS                       R6 R6 K8 ["getFFlagGen3dExportPermissionCheck"]
       46 CALL                             R6 0 1
       47 JUMPIFNOT                        R6 ; [+6]
       48 GETTABLEKS                       R7 R3 K9 ["status"]
       50 JUMPIFEQKS                       R7 K10 ["failed"] ; [+2]
       52 LOADB                            R6 0 +1
       53 LOADB                            R6 1
       54 CALL                             R4 2 0
       55 GETUPVAL                         R4 1
       56 SETTABLE                         R3 R4 R0
       57 RETURN                           R3 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instances"]
        3 GETTABLEKS                       R1 R1 K1 ["getInstanceFromUniqueId"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 JUMPIFEQKNIL                     R1 ; [+5]
        9 GETTABLEKS                       R2 R1 K2 ["Parent"]
       11 JUMPIFNOTEQKNIL                  R2 ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R2 1
       15 NEWTABLE                         R4 0 1
       17 MOVE                             R5 R1
       18 SETLIST                          R4 R5 1 [1]
       20 NAMECALL                         R2 R2 K3 ["Set"]
       22 CALL                             R2 2 0
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K4 ["View"]
       26 GETTABLEKS                       R2 R2 K5 ["sendIntent"]
       28 GETUPVAL                         R3 3
       29 GETUPVAL                         R4 2
       30 GETTABLEKS                       R4 R4 K6 ["Intents"]
       32 GETTABLEKS                       R4 R4 K7 ["Open"]
       34 CALL                             R2 2 0
       35 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["setStatus"]
        3 MOVE                             R4 R0
        4 LOADK                            R5 K1 ["running"]
        5 MOVE                             R6 R2
        6 DUPTABLE                         R7 K5 [{["onActivated"], ["shimmer"] = True}]
        7 NEWCLOSURE                       R8 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R1
       10 SETTABLEKS                       R8 R7 K2 ["onActivated"]
       12 CALL                             R3 4 0
       13 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["TextureGen"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_13:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["setStatus"]
        3 MOVE                             R4 R0
        4 LOADK                            R5 K1 ["failed"]
        5 MOVE                             R6 R2
        6 DUPTABLE                         R7 K4 [{"onActivated", "closeTooltip"}]
        7 NEWCLOSURE                       R8 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R1
       10 SETTABLEKS                       R8 R7 K2 ["onActivated"]
       12 GETUPVAL                         R8 2
       13 LOADK                            R9 K5 ["TextureGen"]
       14 LOADK                            R10 K6 ["ViewportDismiss"]
       15 CALL                             R8 2 1
       16 SETTABLEKS                       R8 R7 K3 ["closeTooltip"]
       18 CALL                             R3 4 0
       19 GETUPVAL                         R3 3
       20 GETTABLEKS                       R3 R3 K7 ["getFFlagGen3dExportPermissionCheck"]
       22 CALL                             R3 0 1
       23 JUMPIFNOT                        R3 ; [+21]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K8 ["setLabelVisible"]
       27 MOVE                             R4 R0
       28 LOADB                            R5 1
       29 GETUPVAL                         R7 4
       30 GETTABLE                         R6 R7 R1
       31 JUMPIFEQKNIL                     R6 ; [+12]
       33 GETUPVAL                         R5 3
       34 GETTABLEKS                       R5 R5 K7 ["getFFlagGen3dExportPermissionCheck"]
       36 CALL                             R5 0 1
       37 JUMPIFNOT                        R5 ; [+6]
       38 GETTABLEKS                       R6 R0 K9 ["status"]
       40 JUMPIFEQKS                       R6 K1 ["failed"] ; [+2]
       42 LOADB                            R5 0 +1
       43 LOADB                            R5 1
       44 CALL                             R3 2 0
       45 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R2
        7 MOVE                             R5 R0
        8 MOVE                             R6 R1
        9 CALL                             R3 3 0
       10 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 LENGTH                           R0 R1
        2 LOADN                            R1 0
        3 JUMPIFNOTLT                      R1 R0 ; [+9]
        5 GETIMPORT                        R0 K2 [table.remove]
        7 GETUPVAL                         R1 0
        8 LOADN                            R2 1
        9 CALL                             R0 2 1
       10 MOVE                             R1 R0
       11 CALL                             R1 0 0
       12 JUMPBACK                         ; [-13]
       13 LOADB                            R0 0
       14 SETUPVAL                         R0 1
       15 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R1 K2 [table.insert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 1
        8 JUMPIFNOT                        R1 ; [+1]
        9 RETURN                           R0 0
       10 LOADB                            R1 1
       11 SETUPVAL                         R1 1
       12 GETIMPORT                        R1 K5 [task.spawn]
       14 NEWCLOSURE                       R2 P0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U1
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R0 R0 K1 ["revertInsertAsync"]
        5 DUPTABLE                         R1 K3 [{"requestId"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["requestId"]
        9 GETUPVAL                         R2 2
       10 GETUPVAL                         R3 3
       11 CALL                             R0 3 -1
       12 RETURN                           R0 -1

PROTO_18:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R2 K1 [pcall]
        8 CALL                             R2 1 2
        9 JUMPIFNOT                        R2 ; [+4]
       10 JUMPIFNOTEQKB                    R3 TRUE ; [+3]
       12 LOADB                            R4 1
       13 RETURN                           R4 1
       14 GETUPVAL                         R5 3
       15 GETTABLE                         R4 R5 R0
       16 JUMPIFNOT                        R4 ; [+16]
       17 JUMPIFNOT                        R2 ; [+5]
       18 GETUPVAL                         R5 4
       19 LOADK                            R6 K2 ["TextureGen"]
       20 LOADK                            R7 K3 ["ViewportFailed"]
       21 CALL                             R5 2 1
       22 JUMP                             ; [+5]
       23 FASTCALL1                        TOSTRING R3 ; [+3]
       24 MOVE                             R6 R3
       25 GETIMPORT                        R5 K5 [tostring]
       27 CALL                             R5 1 1
       28 GETUPVAL                         R6 5
       29 MOVE                             R7 R4
       30 MOVE                             R8 R0
       31 MOVE                             R9 R5
       32 CALL                             R6 3 0
       33 LOADB                            R5 0
       34 RETURN                           R5 1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETTABLEKS                       R3 R3 K0 ["getFFlagTextureGenUpgradeToQuality"]
        5 CALL                             R3 0 1
        6 JUMPIF                           R3 ; [+2]
        7 LOADB                            R0 1
        8 JUMP                             ; [+10]
        9 GETUPVAL                         R4 3
       10 GETTABLE                         R3 R4 R1
       11 JUMPIFEQ                         R3 R2 ; [+3]
       13 LOADB                            R0 0
       14 JUMP                             ; [+4]
       15 GETUPVAL                         R3 3
       16 LOADNIL                          R4
       17 SETTABLE                         R4 R3 R1
       18 LOADB                            R0 1
       19 JUMPIF                           R0 ; [+1]
       20 RETURN                           R0 0
       21 GETUPVAL                         R0 4
       22 GETUPVAL                         R1 0
       23 GETUPVAL                         R2 1
       24 CALL                             R0 2 1
       25 JUMPIFNOT                        R0 ; [+23]
       26 GETUPVAL                         R0 0
       27 FASTCALL1                        TYPEOF R0 ; [+3]
       28 MOVE                             R2 R0
       29 GETIMPORT                        R1 K2 [typeof]
       31 CALL                             R1 1 1
       32 JUMPIFEQKS                       R1 K3 ["string"] ; [+2]
       34 RETURN                           R0 0
       35 GETUPVAL                         R1 3
       36 LOADNIL                          R2
       37 SETTABLE                         R2 R1 R0
       38 GETUPVAL                         R2 5
       39 GETTABLE                         R1 R2 R0
       40 JUMPIFNOT                        R1 ; [+8]
       41 GETUPVAL                         R2 6
       42 GETTABLEKS                       R2 R2 K4 ["destroy"]
       44 MOVE                             R3 R1
       45 CALL                             R2 1 0
       46 GETUPVAL                         R2 5
       47 LOADNIL                          R3
       48 SETTABLE                         R3 R2 R0
       49 RETURN                           R0 0

PROTO_20:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 GETUPVAL                         R4 5
        9 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       11 MOVE                             R5 R2
       12 GETIMPORT                        R3 K2 [table.insert]
       14 CALL                             R3 2 0
       15 GETUPVAL                         R3 6
       16 JUMPIFNOT                        R3 ; [+1]
       17 RETURN                           R0 0
       18 LOADB                            R3 1
       19 SETUPVAL                         R3 6
       20 GETIMPORT                        R3 K5 [task.spawn]
       22 NEWCLOSURE                       R4 P1
       23 CAPTURE                          UPVAL U5
       24 CAPTURE                          UPVAL U6
       25 CALL                             R3 1 0
       26 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["captureSinglePreviewImageAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K1 ["Constants"]
        7 GETTABLEKS                       R2 R2 K2 ["SEED_IMAGE_PREVIEW_AZIMUTH"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K1 ["Constants"]
       12 GETTABLEKS                       R3 R3 K3 ["SEED_IMAGE_PREVIEW_ELEVATION"]
       14 CALL                             R0 3 -1
       15 RETURN                           R0 -1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{[1] = "png"}]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_23:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 JUMPIFNOT                        R1 ; [+9]
        9 FASTCALL1                        TYPEOF R2 ; [+3]
       10 MOVE                             R4 R2
       11 GETIMPORT                        R3 K3 [typeof]
       13 CALL                             R3 1 1
       14 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+3]
       16 JUMPIFNOTEQKS                    R2 K5 [""] ; [+12]
       18 LOADNIL                          R3
       19 LOADK                            R4 K6 ["Failed to snapshot selection: %*"]
       20 FASTCALL1                        TOSTRING R2 ; [+3]
       21 MOVE                             R7 R2
       22 GETIMPORT                        R6 K8 [tostring]
       24 CALL                             R6 1 1
       25 NAMECALL                         R4 R4 K9 ["format"]
       27 CALL                             R4 2 1
       28 RETURN                           R3 2
       29 GETUPVAL                         R3 0
       30 GETTABLEKS                       R3 R3 K10 ["getImageDataBase64Async"]
       32 JUMPIF                           R3 ; [+3]
       33 LOADNIL                          R4
       34 LOADK                            R5 K11 ["getImageDataBase64Async unavailable (AssistantApplication missing)"]
       35 RETURN                           R4 2
       36 NEWCLOSURE                       R5 P1
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R2
       39 FASTPCALL                        pcall 1 ; [+2]
       40 GETIMPORT                        R4 K1 [pcall]
       42 CALL                             R4 1 2
       43 JUMPIFNOT                        R4 ; [+9]
       44 FASTCALL1                        TYPEOF R5 ; [+3]
       45 MOVE                             R7 R5
       46 GETIMPORT                        R6 K3 [typeof]
       48 CALL                             R6 1 1
       49 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+3]
       51 JUMPIFNOTEQKS                    R5 K5 [""] ; [+12]
       53 LOADNIL                          R6
       54 LOADK                            R7 K12 ["Failed to encode snapshot: %*"]
       55 FASTCALL1                        TOSTRING R5 ; [+3]
       56 MOVE                             R10 R5
       57 GETIMPORT                        R9 K8 [tostring]
       59 CALL                             R9 1 1
       60 NAMECALL                         R7 R7 K9 ["format"]
       62 CALL                             R7 2 1
       63 RETURN                           R6 2
       64 MOVE                             R6 R5
       65 LOADNIL                          R7
       66 RETURN                           R6 2

PROTO_24:
        0 GETUPVAL                         R3 0
        1 LOADNIL                          R4
        2 SETTABLE                         R4 R3 R0
        3 GETUPVAL                         R3 1
        4 LOADNIL                          R4
        5 SETTABLE                         R4 R3 R0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["getFFlagGen3dTextureGenBatchedPreview"]
        9 CALL                             R3 0 1
       10 JUMPIF                           R3 ; [+3]
       11 NEWTABLE                         R3 0 0
       13 RETURN                           R3 1
       14 NEWTABLE                         R3 4 0
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K1 ["meshGen"]
       19 JUMPIFNOT                        R4 ; [+9]
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K2 ["TexturePreviewSourceOps"]
       23 GETTABLEKS                       R5 R5 K3 ["prepareSourceAsync"]
       25 MOVE                             R6 R1
       26 MOVE                             R7 R4
       27 CALL                             R5 2 1
       28 JUMP                             ; [+2]
       29 NEWTABLE                         R5 0 0
       31 GETTABLEKS                       R6 R5 K4 ["errorMessage"]
       33 JUMPIFEQKNIL                     R6 ; [+7]
       35 DUPTABLE                         R6 K5 [{"errorMessage"}]
       36 GETTABLEKS                       R7 R5 K4 ["errorMessage"]
       38 SETTABLEKS                       R7 R6 K4 ["errorMessage"]
       40 RETURN                           R6 1
       41 GETTABLEKS                       R6 R5 K6 ["assetId"]
       43 JUMPIFEQKNIL                     R6 ; [+18]
       45 GETTABLEKS                       R6 R5 K6 ["assetId"]
       47 SETTABLEKS                       R6 R3 K6 ["assetId"]
       49 GETUPVAL                         R6 1
       50 DUPTABLE                         R7 K8 [{"assetId", "scale"}]
       51 GETTABLEKS                       R8 R5 K6 ["assetId"]
       53 SETTABLEKS                       R8 R7 K6 ["assetId"]
       55 GETTABLEKS                       R9 R5 K10 ["assetScale"]
       57 ORK                              R8 R9 K9 [1]
       58 SETTABLEKS                       R8 R7 K7 ["scale"]
       60 SETTABLE                         R7 R6 R0
       61 JUMP                             ; [+23]
       62 GETTABLEKS                       R6 R5 K11 ["glb"]
       64 JUMPIFEQKNIL                     R6 ; [+20]
       66 GETIMPORT                        R6 K14 [buffer.tostring]
       68 GETUPVAL                         R7 4
       69 GETIMPORT                        R9 K16 [buffer.fromstring]
       71 GETTABLEKS                       R10 R5 K11 ["glb"]
       73 CALL                             R9 1 -1
       74 NAMECALL                         R7 R7 K17 ["Base64Encode"]
       76 CALL                             R7 -1 -1
       77 CALL                             R6 -1 1
       78 SETTABLEKS                       R6 R3 K18 ["glbBase64"]
       80 GETTABLEKS                       R6 R5 K19 ["cachedExport"]
       82 JUMPIFNOT                        R6 ; [+2]
       83 GETUPVAL                         R7 0
       84 SETTABLE                         R6 R7 R0
       85 GETUPVAL                         R6 5
       86 GETTABLEKS                       R6 R6 K20 ["getStudioCamera"]
       88 JUMPIFNOT                        R2 ; [+4]
       89 JUMPIFNOT                        R6 ; [+3]
       90 MOVE                             R7 R6
       91 CALL                             R7 0 1
       92 JUMP                             ; [+1]
       93 LOADNIL                          R7
       94 JUMPIFEQKNIL                     R7 ; [+13]
       96 GETUPVAL                         R8 2
       97 GETTABLEKS                       R8 R8 K2 ["TexturePreviewSourceOps"]
       99 GETTABLEKS                       R8 R8 K21 ["computeStudioCameraAsync"]
      101 MOVE                             R9 R1
      102 MOVE                             R10 R7
      103 CALL                             R8 2 2
      104 SETTABLEKS                       R8 R3 K22 ["cameraExtrinsic"]
      106 SETTABLEKS                       R9 R3 K23 ["cameraIntrinsic"]
      108 RETURN                           R3 1

PROTO_25:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getClassified"]
        3 CALL                             R3 0 1
        4 GETTABLEKS                       R4 R3 K1 ["kind"]
        6 JUMPIFEQKS                       R4 K2 ["single"] ; [+11]
        8 DUPTABLE                         R4 K6 [{["ok"] = False, ["errorMessage"]}]
        9 LOADK                            R5 K7 ["Selection is '%*'; single MeshPart/Model required"]
       10 GETTABLEKS                       R7 R3 K1 ["kind"]
       12 NAMECALL                         R5 R5 K8 ["format"]
       14 CALL                             R5 2 1
       15 SETTABLEKS                       R5 R4 K5 ["errorMessage"]
       17 RETURN                           R4 1
       18 GETTABLEKS                       R5 R3 K9 ["items"]
       20 GETTABLEN                        R4 R5 1
       21 JUMPIFNOTEQKNIL                  R4 ; [+3]
       23 DUPTABLE                         R5 K11 [{["ok"] = False, ["errorMessage"] = "Selection is empty"}]
       24 RETURN                           R5 1
       25 LOADK                            R8 K12 ["PVInstance"]
       26 NAMECALL                         R6 R4 K13 ["IsA"]
       28 CALL                             R6 2 1
       29 FASTCALL2K                       ASSERT R6 K14 ; [+4]
       31 LOADK                            R7 K14 ["single selection must be a PVInstance"]
       32 GETIMPORT                        R5 K16 [assert]
       34 CALL                             R5 2 0
       35 GETUPVAL                         R5 1
       36 GETTABLEKS                       R5 R5 K17 ["registerInstance"]
       38 MOVE                             R6 R4
       39 CALL                             R5 1 1
       40 GETUPVAL                         R6 2
       41 MOVE                             R7 R5
       42 MOVE                             R8 R4
       43 CALL                             R6 2 1
       44 GETUPVAL                         R7 3
       45 LOADK                            R8 K18 ["TextureGen"]
       46 LOADK                            R9 K19 ["ViewportGenerating"]
       47 CALL                             R7 2 1
       48 GETUPVAL                         R8 4
       49 GETTABLEKS                       R8 R8 K20 ["setStatus"]
       51 MOVE                             R9 R6
       52 LOADK                            R10 K21 ["running"]
       53 MOVE                             R11 R7
       54 DUPTABLE                         R12 K25 [{["onActivated"], ["shimmer"] = True}]
       55 NEWCLOSURE                       R13 P0
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          VAL R5
       58 SETTABLEKS                       R13 R12 K22 ["onActivated"]
       60 CALL                             R8 4 0
       61 GETUPVAL                         R7 6
       62 MOVE                             R8 R4
       63 CALL                             R7 1 2
       64 JUMPIFNOTEQKNIL                  R7 ; [+15]
       66 GETUPVAL                         R9 7
       67 MOVE                             R10 R6
       68 MOVE                             R11 R5
       69 MOVE                             R12 R8
       70 JUMPIF                           R12 ; [+4]
       71 GETUPVAL                         R12 3
       72 LOADK                            R13 K18 ["TextureGen"]
       73 LOADK                            R14 K26 ["ViewportFailed"]
       74 CALL                             R12 2 1
       75 CALL                             R9 3 0
       76 DUPTABLE                         R9 K6 [{["ok"] = False, ["errorMessage"]}]
       77 SETTABLEKS                       R8 R9 K5 ["errorMessage"]
       79 RETURN                           R9 1
       80 LOADB                            R9 0
       81 JUMPIFNOTEQKB                    R2 TRUE ; [+5]
       83 GETUPVAL                         R9 8
       84 GETTABLEKS                       R9 R9 K27 ["getFFlagGen3dTextureGenSkipCameraFitForAutoView"]
       86 CALL                             R9 0 1
       87 GETUPVAL                         R10 9
       88 MOVE                             R11 R5
       89 MOVE                             R12 R4
       90 NOT                              R13 R9
       91 CALL                             R10 3 1
       92 GETTABLEKS                       R11 R10 K5 ["errorMessage"]
       94 JUMPIFEQKNIL                     R11 ; [+13]
       96 GETUPVAL                         R11 7
       97 MOVE                             R12 R6
       98 MOVE                             R13 R5
       99 GETTABLEKS                       R14 R10 K5 ["errorMessage"]
      101 CALL                             R11 3 0
      102 DUPTABLE                         R11 K6 [{["ok"] = False, ["errorMessage"]}]
      103 GETTABLEKS                       R12 R10 K5 ["errorMessage"]
      105 SETTABLEKS                       R12 R11 K5 ["errorMessage"]
      107 RETURN                           R11 1
      108 DUPTABLE                         R11 K36 [{["ok"] = True, ["seedImageBase64"], ["mimeType"] = "image/png", ["selectedUniqueId"], ["glbBase64"], ["assetId"], ["cameraExtrinsic"], ["cameraIntrinsic"]}]
      109 SETTABLEKS                       R7 R11 K28 ["seedImageBase64"]
      111 SETTABLEKS                       R5 R11 K31 ["selectedUniqueId"]
      113 GETTABLEKS                       R12 R10 K32 ["glbBase64"]
      115 SETTABLEKS                       R12 R11 K32 ["glbBase64"]
      117 GETTABLEKS                       R12 R10 K33 ["assetId"]
      119 SETTABLEKS                       R12 R11 K33 ["assetId"]
      121 GETTABLEKS                       R12 R10 K34 ["cameraExtrinsic"]
      123 SETTABLEKS                       R12 R11 K34 ["cameraExtrinsic"]
      125 GETTABLEKS                       R12 R10 K35 ["cameraIntrinsic"]
      127 SETTABLEKS                       R12 R11 K35 ["cameraIntrinsic"]
      129 RETURN                           R11 1

PROTO_26:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+17]
        7 GETTABLEKS                       R3 R1 K3 ["uniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+9]
       15 GETTABLEKS                       R3 R1 K5 ["hasUsableImages"]
       17 FASTCALL1                        TYPEOF R3 ; [+2]
       18 GETIMPORT                        R2 K1 [typeof]
       20 CALL                             R2 1 1
       21 JUMPIFEQKS                       R2 K6 ["boolean"] ; [+2]
       23 RETURN                           R0 0
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R4 R1 K3 ["uniqueId"]
       27 GETTABLE                         R2 R3 R4
       28 JUMPIFNOTEQKNIL                  R2 ; [+2]
       30 RETURN                           R0 0
       31 GETTABLEKS                       R3 R1 K5 ["hasUsableImages"]
       33 JUMPIF                           R3 ; [+32]
       34 GETTABLEKS                       R5 R1 K7 ["errorMessage"]
       36 FASTCALL1                        TYPEOF R5 ; [+2]
       37 GETIMPORT                        R4 K1 [typeof]
       39 CALL                             R4 1 1
       40 JUMPIFNOTEQKS                    R4 K4 ["string"] ; [+8]
       42 GETTABLEKS                       R4 R1 K7 ["errorMessage"]
       44 JUMPIFEQKS                       R4 K8 [""] ; [+4]
       46 GETTABLEKS                       R3 R1 K7 ["errorMessage"]
       48 JUMP                             ; [+4]
       49 GETUPVAL                         R3 1
       50 LOADK                            R4 K9 ["TextureGen"]
       51 LOADK                            R5 K10 ["ViewportFailed"]
       52 CALL                             R3 2 1
       53 GETTABLEKS                       R4 R1 K3 ["uniqueId"]
       55 GETUPVAL                         R6 0
       56 GETTABLE                         R5 R6 R4
       57 JUMPIFNOTEQKNIL                  R5 ; [+2]
       59 RETURN                           R0 0
       60 GETUPVAL                         R6 2
       61 MOVE                             R7 R5
       62 MOVE                             R8 R4
       63 MOVE                             R9 R3
       64 CALL                             R6 3 0
       65 RETURN                           R0 0
       66 GETUPVAL                         R3 3
       67 GETTABLEKS                       R3 R3 K11 ["instances"]
       69 GETTABLEKS                       R3 R3 K12 ["getInstanceFromUniqueId"]
       71 GETTABLEKS                       R4 R1 K3 ["uniqueId"]
       73 CALL                             R3 1 1
       74 JUMPIFNOTEQKNIL                  R3 ; [+2]
       76 RETURN                           R0 0
       77 GETUPVAL                         R4 4
       78 GETTABLEKS                       R4 R4 K13 ["setStatus"]
       80 MOVE                             R5 R2
       81 LOADK                            R6 K14 ["running"]
       82 GETUPVAL                         R7 1
       83 LOADK                            R8 K9 ["TextureGen"]
       84 LOADK                            R9 K15 ["ViewportActionRequired"]
       85 CALL                             R7 2 1
       86 DUPTABLE                         R8 K21 [{["onActivated"], ["emphasized"] = True, ["shimmer"] = False}]
       87 GETTABLEKS                       R10 R1 K3 ["uniqueId"]
       89 NEWCLOSURE                       R9 P0
       90 CAPTURE                          UPVAL U5
       91 CAPTURE                          VAL R10
       92 SETTABLEKS                       R9 R8 K16 ["onActivated"]
       94 CALL                             R4 4 0
       95 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getClassified"]
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R3 R2 K1 ["kind"]
        6 JUMPIFEQKS                       R3 K2 ["multi"] ; [+11]
        8 DUPTABLE                         R3 K6 [{["ok"] = False, ["errorMessage"]}]
        9 LOADK                            R4 K7 ["Selection is '%*'; multiple MeshPart/Model required"]
       10 GETTABLEKS                       R6 R2 K1 ["kind"]
       12 NAMECALL                         R4 R4 K8 ["format"]
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K5 ["errorMessage"]
       17 RETURN                           R3 1
       18 GETTABLEKS                       R4 R2 K9 ["items"]
       20 LENGTH                           R3 R4
       21 JUMPIFNOTEQKN                    R3 K10 [0] ; [+3]
       23 DUPTABLE                         R3 K12 [{["ok"] = False, ["errorMessage"] = "Selection is empty"}]
       24 RETURN                           R3 1
       25 NEWTABLE                         R3 0 0
       27 GETTABLEKS                       R4 R2 K9 ["items"]
       29 LOADNIL                          R5
       30 LOADNIL                          R6
       31 FORGPREP                         R4
       32 LOADK                            R12 K13 ["PVInstance"]
       33 NAMECALL                         R10 R8 K14 ["IsA"]
       35 CALL                             R10 2 1
       36 FASTCALL2K                       ASSERT R10 K15 ; [+4]
       38 LOADK                            R11 K15 ["multi selection must contain only PVInstances"]
       39 GETIMPORT                        R9 K17 [assert]
       41 CALL                             R9 2 0
       42 GETUPVAL                         R9 1
       43 GETTABLEKS                       R9 R9 K18 ["registerInstance"]
       45 MOVE                             R10 R8
       46 CALL                             R9 1 1
       47 GETUPVAL                         R10 2
       48 MOVE                             R11 R9
       49 MOVE                             R12 R8
       50 CALL                             R10 2 1
       51 GETUPVAL                         R11 3
       52 LOADK                            R12 K19 ["TextureGen"]
       53 LOADK                            R13 K20 ["ViewportGenerating"]
       54 CALL                             R11 2 1
       55 GETUPVAL                         R12 4
       56 GETTABLEKS                       R12 R12 K21 ["setStatus"]
       58 MOVE                             R13 R10
       59 LOADK                            R14 K22 ["running"]
       60 MOVE                             R15 R11
       61 DUPTABLE                         R16 K26 [{["onActivated"], ["shimmer"] = True}]
       62 NEWCLOSURE                       R17 P0
       63 CAPTURE                          UPVAL U5
       64 CAPTURE                          VAL R9
       65 SETTABLEKS                       R17 R16 K23 ["onActivated"]
       67 CALL                             R12 4 0
       68 DUPTABLE                         R13 K29 [{"uniqueId", "displayName"}]
       69 SETTABLEKS                       R9 R13 K27 ["uniqueId"]
       71 GETTABLEKS                       R14 R8 K30 ["Name"]
       73 SETTABLEKS                       R14 R13 K28 ["displayName"]
       75 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
       77 MOVE                             R12 R3
       78 GETIMPORT                        R11 K33 [table.insert]
       80 CALL                             R11 2 0
       81 FORGLOOP                         R4 2 ; [-50]
       83 DUPTABLE                         R4 K35 [{["ok"] = True, ["jobs"]}]
       84 SETTABLEKS                       R3 R4 K34 ["jobs"]
       86 RETURN                           R4 1

PROTO_28:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R1 K3 ["uniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+3]
       15 DUPTABLE                         R2 K9 [{["ok"] = False, ["errorMessage"] = "Invalid GetJobSeed payload"}]
       16 RETURN                           R2 1
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K10 ["instances"]
       20 GETTABLEKS                       R2 R2 K11 ["getInstanceFromUniqueId"]
       22 GETTABLEKS                       R3 R1 K3 ["uniqueId"]
       24 CALL                             R2 1 1
       25 JUMPIF                           R2 ; [+22]
       26 LOADK                            R3 K12 ["Instance '%*' no longer available"]
       27 GETTABLEKS                       R5 R1 K3 ["uniqueId"]
       29 NAMECALL                         R3 R3 K13 ["format"]
       31 CALL                             R3 2 1
       32 GETTABLEKS                       R4 R1 K3 ["uniqueId"]
       34 GETUPVAL                         R6 1
       35 GETTABLE                         R5 R6 R4
       36 JUMPIFNOTEQKNIL                  R5 ; [+2]
       38 JUMP                             ; [+5]
       39 GETUPVAL                         R6 2
       40 MOVE                             R7 R5
       41 MOVE                             R8 R4
       42 MOVE                             R9 R3
       43 CALL                             R6 3 0
       44 DUPTABLE                         R4 K14 [{["ok"] = False, ["errorMessage"]}]
       45 SETTABLEKS                       R3 R4 K7 ["errorMessage"]
       47 RETURN                           R4 1
       48 GETUPVAL                         R3 3
       49 MOVE                             R4 R2
       50 CALL                             R3 1 2
       51 JUMPIFNOTEQKNIL                  R3 ; [+23]
       53 GETTABLEKS                       R5 R1 K3 ["uniqueId"]
       55 MOVE                             R6 R4
       56 JUMPIF                           R6 ; [+4]
       57 GETUPVAL                         R6 4
       58 LOADK                            R7 K15 ["TextureGen"]
       59 LOADK                            R8 K16 ["ViewportFailed"]
       60 CALL                             R6 2 1
       61 GETUPVAL                         R8 1
       62 GETTABLE                         R7 R8 R5
       63 JUMPIFNOTEQKNIL                  R7 ; [+2]
       65 JUMP                             ; [+5]
       66 GETUPVAL                         R8 2
       67 MOVE                             R9 R7
       68 MOVE                             R10 R5
       69 MOVE                             R11 R6
       70 CALL                             R8 3 0
       71 DUPTABLE                         R5 K14 [{["ok"] = False, ["errorMessage"]}]
       72 SETTABLEKS                       R4 R5 K7 ["errorMessage"]
       74 RETURN                           R5 1
       75 GETUPVAL                         R5 5
       76 GETTABLEKS                       R6 R1 K3 ["uniqueId"]
       78 MOVE                             R7 R2
       79 LOADB                            R8 0
       80 CALL                             R5 3 1
       81 GETTABLEKS                       R6 R5 K7 ["errorMessage"]
       83 JUMPIFEQKNIL                     R6 ; [+21]
       85 GETTABLEKS                       R6 R1 K3 ["uniqueId"]
       87 GETTABLEKS                       R7 R5 K7 ["errorMessage"]
       89 GETUPVAL                         R9 1
       90 GETTABLE                         R8 R9 R6
       91 JUMPIFNOTEQKNIL                  R8 ; [+2]
       93 JUMP                             ; [+5]
       94 GETUPVAL                         R9 2
       95 MOVE                             R10 R8
       96 MOVE                             R11 R6
       97 MOVE                             R12 R7
       98 CALL                             R9 3 0
       99 DUPTABLE                         R6 K14 [{["ok"] = False, ["errorMessage"]}]
      100 GETTABLEKS                       R7 R5 K7 ["errorMessage"]
      102 SETTABLEKS                       R7 R6 K7 ["errorMessage"]
      104 RETURN                           R6 1
      105 DUPTABLE                         R6 K23 [{["ok"] = True, ["seedImageBase64"], ["mimeType"] = "image/png", ["glbBase64"], ["assetId"]}]
      106 SETTABLEKS                       R3 R6 K18 ["seedImageBase64"]
      108 GETTABLEKS                       R7 R5 K21 ["glbBase64"]
      110 SETTABLEKS                       R7 R6 K21 ["glbBase64"]
      112 GETTABLEKS                       R7 R5 K22 ["assetId"]
      114 SETTABLEKS                       R7 R6 K22 ["assetId"]
      116 RETURN                           R6 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R0 R0 K1 ["generateTextureAsync"]
        5 DUPTABLE                         R1 K17 [{"requestId", "textPrompt", "hintImage", "hintImageContentType", "texturePreviewReference", "selectedUniqueId", "model", "cameraExtrinsic", "cameraIntrinsic", "cachedExport", "cachedAssetId", "cachedAssetScale", "autoSelectView", "keepExistingUv", "telemetryContext"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["requestId"]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K3 ["textPrompt"]
       12 GETUPVAL                         R2 3
       13 GETTABLEKS                       R2 R2 K4 ["hintImage"]
       15 SETTABLEKS                       R2 R1 K4 ["hintImage"]
       17 GETUPVAL                         R2 3
       18 GETTABLEKS                       R2 R2 K5 ["hintImageContentType"]
       20 SETTABLEKS                       R2 R1 K5 ["hintImageContentType"]
       22 GETUPVAL                         R2 3
       23 GETTABLEKS                       R2 R2 K6 ["texturePreviewReference"]
       25 SETTABLEKS                       R2 R1 K6 ["texturePreviewReference"]
       27 GETUPVAL                         R2 4
       28 SETTABLEKS                       R2 R1 K7 ["selectedUniqueId"]
       30 GETUPVAL                         R2 3
       31 GETTABLEKS                       R2 R2 K8 ["model"]
       33 SETTABLEKS                       R2 R1 K8 ["model"]
       35 GETUPVAL                         R2 3
       36 GETTABLEKS                       R2 R2 K9 ["cameraExtrinsic"]
       38 SETTABLEKS                       R2 R1 K9 ["cameraExtrinsic"]
       40 GETUPVAL                         R2 3
       41 GETTABLEKS                       R2 R2 K10 ["cameraIntrinsic"]
       43 SETTABLEKS                       R2 R1 K10 ["cameraIntrinsic"]
       45 GETUPVAL                         R2 5
       46 SETTABLEKS                       R2 R1 K11 ["cachedExport"]
       48 GETUPVAL                         R3 6
       49 JUMPIFNOT                        R3 ; [+4]
       50 GETUPVAL                         R2 6
       51 GETTABLEKS                       R2 R2 K18 ["assetId"]
       53 JUMP                             ; [+1]
       54 LOADNIL                          R2
       55 SETTABLEKS                       R2 R1 K12 ["cachedAssetId"]
       57 GETUPVAL                         R3 6
       58 JUMPIFNOT                        R3 ; [+4]
       59 GETUPVAL                         R2 6
       60 GETTABLEKS                       R2 R2 K19 ["scale"]
       62 JUMP                             ; [+1]
       63 LOADNIL                          R2
       64 SETTABLEKS                       R2 R1 K13 ["cachedAssetScale"]
       66 GETUPVAL                         R2 3
       67 GETTABLEKS                       R2 R2 K14 ["autoSelectView"]
       69 SETTABLEKS                       R2 R1 K14 ["autoSelectView"]
       71 GETUPVAL                         R2 3
       72 GETTABLEKS                       R2 R2 K15 ["keepExistingUv"]
       74 SETTABLEKS                       R2 R1 K15 ["keepExistingUv"]
       76 DUPTABLE                         R2 K23 [{["surface"], ["isManualRun"] = True}]
       77 GETUPVAL                         R3 0
       78 GETTABLEKS                       R3 R3 K24 ["Gen3dTypes"]
       80 GETTABLEKS                       R3 R3 K25 ["Enums"]
       82 GETTABLEKS                       R3 R3 K26 ["TextureGenSurface"]
       84 GETTABLEKS                       R3 R3 K27 ["Gen3dPanel"]
       86 SETTABLEKS                       R3 R2 K20 ["surface"]
       88 SETTABLEKS                       R2 R1 K16 ["telemetryContext"]
       90 GETUPVAL                         R2 7
       91 GETUPVAL                         R3 8
       92 LOADNIL                          R4
       93 CALL                             R0 4 0
       94 RETURN                           R0 0

PROTO_30:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 FASTPCALL                        pcall 1 ; [+2]
       11 GETIMPORT                        R0 K1 [pcall]
       13 CALL                             R0 1 2
       14 JUMPIF                           R0 ; [+21]
       15 GETUPVAL                         R3 9
       16 GETUPVAL                         R4 4
       17 GETTABLE                         R2 R3 R4
       18 JUMPIFNOT                        R2 ; [+9]
       19 GETUPVAL                         R3 10
       20 MOVE                             R4 R2
       21 GETUPVAL                         R5 4
       22 FASTCALL1                        TOSTRING R1 ; [+3]
       23 MOVE                             R7 R1
       24 GETIMPORT                        R6 K3 [tostring]
       26 CALL                             R6 1 1
       27 CALL                             R3 3 0
       28 GETUPVAL                         R3 11
       29 GETUPVAL                         R4 1
       30 LOADNIL                          R5
       31 SETTABLE                         R5 R3 R4
       32 GETUPVAL                         R3 12
       33 GETUPVAL                         R4 1
       34 LOADNIL                          R5
       35 SETTABLE                         R5 R3 R4
       36 GETUPVAL                         R2 13
       37 GETUPVAL                         R4 14
       38 GETTABLEKS                       R4 R4 K4 ["TextureGenerationComplete"]
       40 LOADNIL                          R5
       41 DUPTABLE                         R6 K8 [{"requestId", "ok", "errorMessage"}]
       42 GETUPVAL                         R7 1
       43 SETTABLEKS                       R7 R6 K5 ["requestId"]
       45 SETTABLEKS                       R0 R6 K6 ["ok"]
       47 JUMPIFNOT                        R0 ; [+2]
       48 LOADNIL                          R7
       49 JUMP                             ; [+5]
       50 FASTCALL1                        TOSTRING R1 ; [+3]
       51 MOVE                             R8 R1
       52 GETIMPORT                        R7 K3 [tostring]
       54 CALL                             R7 1 1
       55 SETTABLEKS                       R7 R6 K7 ["errorMessage"]
       57 NAMECALL                         R2 R2 K9 ["FireGuest"]
       59 CALL                             R2 4 0
       60 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R5 0
        1 SETTABLE                         R1 R5 R0
        2 GETUPVAL                         R5 1
        3 GETTABLEKS                       R5 R5 K0 ["getFFlagTextureGenUpgradeToQuality"]
        5 CALL                             R5 0 1
        6 JUMPIFNOT                        R5 ; [+2]
        7 GETUPVAL                         R5 2
        8 SETTABLE                         R2 R5 R0
        9 GETUPVAL                         R6 3
       10 GETTABLE                         R5 R6 R1
       11 JUMPIFEQKNIL                     R5 ; [+18]
       13 GETUPVAL                         R6 4
       14 LOADK                            R7 K1 ["TextureGen"]
       15 LOADK                            R8 K2 ["ViewportRetexturing"]
       16 CALL                             R6 2 1
       17 GETUPVAL                         R7 5
       18 GETTABLEKS                       R7 R7 K3 ["setStatus"]
       20 MOVE                             R8 R5
       21 LOADK                            R9 K4 ["running"]
       22 MOVE                             R10 R6
       23 DUPTABLE                         R11 K8 [{["onActivated"], ["shimmer"] = True}]
       24 NEWCLOSURE                       R12 P0
       25 CAPTURE                          UPVAL U6
       26 CAPTURE                          VAL R1
       27 SETTABLEKS                       R12 R11 K5 ["onActivated"]
       29 CALL                             R7 4 0
       30 GETTABLEKS                       R6 R2 K9 ["prompt"]
       32 GETUPVAL                         R7 1
       33 GETTABLEKS                       R7 R7 K10 ["getFStringTextureGenTexturePromptTemplate"]
       35 CALL                             R7 0 1
       36 GETUPVAL                         R9 1
       37 GETTABLEKS                       R9 R9 K11 ["getFFlagTextureGenTexturePromptTemplateEnabled"]
       39 CALL                             R9 0 1
       40 JUMPIFNOT                        R9 ; [+8]
       41 JUMPIFEQKS                       R7 K12 [""] ; [+7]
       43 GETIMPORT                        R8 K15 [string.format]
       45 MOVE                             R9 R7
       46 MOVE                             R10 R6
       47 CALL                             R8 2 1
       48 JUMP                             ; [+12]
       49 GETUPVAL                         R9 1
       50 GETTABLEKS                       R9 R9 K16 ["getFFlagTextureGenComposerRevamp"]
       52 CALL                             R9 0 1
       53 JUMPIFNOT                        R9 ; [+2]
       54 MOVE                             R8 R6
       55 JUMP                             ; [+5]
       56 GETIMPORT                        R8 K15 [string.format]
       58 LOADK                            R9 K17 ["%s. Do not add any new geometry to the object. Keep the exact alignment of the original image. This is used to generate a texture for a 3D object."]
       59 MOVE                             R10 R6
       60 CALL                             R8 2 1
       61 GETIMPORT                        R9 K20 [task.spawn]
       63 NEWCLOSURE                       R10 P1
       64 CAPTURE                          UPVAL U7
       65 CAPTURE                          VAL R0
       66 CAPTURE                          VAL R8
       67 CAPTURE                          VAL R2
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R4
       71 CAPTURE                          UPVAL U8
       72 CAPTURE                          UPVAL U9
       73 CAPTURE                          UPVAL U3
       74 CAPTURE                          UPVAL U10
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          UPVAL U2
       77 CAPTURE                          UPVAL U11
       78 CAPTURE                          UPVAL U12
       79 CALL                             R9 1 0
       80 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETTABLEKS                       R3 R3 K0 ["getFFlagTextureGenUpgradeToQuality"]
        5 CALL                             R3 0 1
        6 JUMPIF                           R3 ; [+2]
        7 LOADB                            R0 1
        8 JUMP                             ; [+10]
        9 GETUPVAL                         R4 3
       10 GETTABLE                         R3 R4 R1
       11 JUMPIFEQ                         R3 R2 ; [+3]
       13 LOADB                            R0 0
       14 JUMP                             ; [+4]
       15 GETUPVAL                         R3 3
       16 LOADNIL                          R4
       17 SETTABLE                         R4 R3 R1
       18 LOADB                            R0 1
       19 JUMPIFNOT                        R0 ; [+5]
       20 GETUPVAL                         R0 4
       21 GETUPVAL                         R1 0
       22 GETUPVAL                         R2 1
       23 CALL                             R0 2 1
       24 JUMPIF                           R0 ; [+1]
       25 RETURN                           R0 0
       26 GETUPVAL                         R0 5
       27 GETTABLEKS                       R0 R0 K1 ["instances"]
       29 GETTABLEKS                       R0 R0 K2 ["getInstanceFromUniqueId"]
       31 GETUPVAL                         R1 0
       32 CALL                             R0 1 1
       33 JUMPIFEQKNIL                     R0 ; [+6]
       35 LOADK                            R3 K3 ["PVInstance"]
       36 NAMECALL                         R1 R0 K4 ["IsA"]
       38 CALL                             R1 2 1
       39 JUMPIF                           R1 ; [+24]
       40 GETUPVAL                         R1 0
       41 FASTCALL1                        TYPEOF R1 ; [+3]
       42 MOVE                             R3 R1
       43 GETIMPORT                        R2 K6 [typeof]
       45 CALL                             R2 1 1
       46 JUMPIFEQKS                       R2 K7 ["string"] ; [+2]
       48 RETURN                           R0 0
       49 GETUPVAL                         R2 3
       50 LOADNIL                          R3
       51 SETTABLE                         R3 R2 R1
       52 GETUPVAL                         R3 6
       53 GETTABLE                         R2 R3 R1
       54 JUMPIFNOT                        R2 ; [+8]
       55 GETUPVAL                         R3 7
       56 GETTABLEKS                       R3 R3 K8 ["destroy"]
       58 MOVE                             R4 R2
       59 CALL                             R3 1 0
       60 GETUPVAL                         R3 6
       61 LOADNIL                          R4
       62 SETTABLE                         R4 R3 R1
       63 RETURN                           R0 0
       64 GETUPVAL                         R1 8
       65 LOADB                            R3 0
       66 NAMECALL                         R1 R1 K9 ["GenerateGUID"]
       68 CALL                             R1 2 1
       69 GETIMPORT                        R2 K12 [table.clone]
       71 GETUPVAL                         R3 9
       72 CALL                             R2 1 1
       73 GETUPVAL                         R3 10
       74 GETTABLEKS                       R3 R3 K13 ["Constants"]
       76 GETTABLEKS                       R3 R3 K14 ["Enums"]
       78 GETTABLEKS                       R3 R3 K15 ["TextureGenModel"]
       80 GETTABLEKS                       R3 R3 K16 ["RbxTexture2"]
       82 SETTABLEKS                       R3 R2 K17 ["model"]
       84 GETUPVAL                         R3 11
       85 GETUPVAL                         R4 0
       86 MOVE                             R5 R0
       87 CALL                             R3 2 0
       88 GETUPVAL                         R3 12
       89 GETUPVAL                         R5 13
       90 GETTABLEKS                       R5 R5 K18 ["TextureUpgradeStarted"]
       92 LOADNIL                          R6
       93 DUPTABLE                         R7 K21 [{"requestId", "selectedUniqueId"}]
       94 SETTABLEKS                       R1 R7 K19 ["requestId"]
       96 GETUPVAL                         R8 0
       97 SETTABLEKS                       R8 R7 K20 ["selectedUniqueId"]
       99 NAMECALL                         R3 R3 K22 ["FireGuest"]
      101 CALL                             R3 4 0
      102 GETUPVAL                         R3 14
      103 MOVE                             R4 R1
      104 GETUPVAL                         R5 0
      105 MOVE                             R6 R2
      106 LOADNIL                          R7
      107 LOADNIL                          R8
      108 CALL                             R3 5 0
      109 RETURN                           R0 0

PROTO_33:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          VAL R2
       11 CAPTURE                          UPVAL U7
       12 CAPTURE                          UPVAL U8
       13 CAPTURE                          UPVAL U9
       14 CAPTURE                          UPVAL U10
       15 CAPTURE                          UPVAL U11
       16 GETUPVAL                         R5 12
       17 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       19 MOVE                             R6 R3
       20 GETIMPORT                        R4 K2 [table.insert]
       22 CALL                             R4 2 0
       23 GETUPVAL                         R4 13
       24 JUMPIFNOT                        R4 ; [+1]
       25 RETURN                           R0 0
       26 LOADB                            R4 1
       27 SETUPVAL                         R4 13
       28 GETIMPORT                        R4 K5 [task.spawn]
       30 NEWCLOSURE                       R5 P1
       31 CAPTURE                          UPVAL U12
       32 CAPTURE                          UPVAL U13
       33 CALL                             R4 1 0
       34 RETURN                           R0 0

PROTO_34:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R2 R1 K3 ["requestId"]
       10 GETTABLEKS                       R3 R1 K4 ["slotIndex"]
       12 GETTABLEKS                       R4 R1 K5 ["imageBase64"]
       14 GETTABLEKS                       R5 R1 K6 ["mimeType"]
       16 GETTABLEKS                       R6 R1 K7 ["prompt"]
       18 GETTABLEKS                       R7 R1 K8 ["selectedUniqueId"]
       20 GETTABLEKS                       R10 R1 K9 ["model"]
       22 FASTCALL1                        TYPEOF R10 ; [+2]
       23 GETIMPORT                        R9 K1 [typeof]
       25 CALL                             R9 1 1
       26 JUMPIFNOTEQKS                    R9 K10 ["string"] ; [+4]
       28 GETTABLEKS                       R8 R1 K9 ["model"]
       30 JUMP                             ; [+1]
       31 LOADNIL                          R8
       32 GETTABLEKS                       R11 R1 K11 ["cameraExtrinsic"]
       34 FASTCALL1                        TYPEOF R11 ; [+2]
       35 GETIMPORT                        R10 K1 [typeof]
       37 CALL                             R10 1 1
       38 JUMPIFNOTEQKS                    R10 K2 ["table"] ; [+4]
       40 GETTABLEKS                       R9 R1 K11 ["cameraExtrinsic"]
       42 JUMP                             ; [+1]
       43 LOADNIL                          R9
       44 GETTABLEKS                       R12 R1 K12 ["cameraIntrinsic"]
       46 FASTCALL1                        TYPEOF R12 ; [+2]
       47 GETIMPORT                        R11 K1 [typeof]
       49 CALL                             R11 1 1
       50 JUMPIFNOTEQKS                    R11 K2 ["table"] ; [+4]
       52 GETTABLEKS                       R10 R1 K12 ["cameraIntrinsic"]
       54 JUMP                             ; [+1]
       55 LOADNIL                          R10
       56 LOADNIL                          R11
       57 GETTABLEKS                       R12 R1 K13 ["texturePreviewReference"]
       59 FASTCALL1                        TYPEOF R12 ; [+3]
       60 MOVE                             R14 R12
       61 GETIMPORT                        R13 K1 [typeof]
       63 CALL                             R13 1 1
       64 JUMPIFNOTEQKS                    R13 K2 ["table"] ; [+27]
       66 GETTABLEKS                       R14 R12 K14 ["texturePreviewId"]
       68 FASTCALL1                        TYPEOF R14 ; [+2]
       69 GETIMPORT                        R13 K1 [typeof]
       71 CALL                             R13 1 1
       72 JUMPIFNOTEQKS                    R13 K10 ["string"] ; [+19]
       74 GETTABLEKS                       R14 R12 K15 ["imageIndex"]
       76 FASTCALL1                        TYPEOF R14 ; [+2]
       77 GETIMPORT                        R13 K1 [typeof]
       79 CALL                             R13 1 1
       80 JUMPIFNOTEQKS                    R13 K16 ["number"] ; [+11]
       82 DUPTABLE                         R13 K17 [{"texturePreviewId", "imageIndex"}]
       83 GETTABLEKS                       R14 R12 K14 ["texturePreviewId"]
       85 SETTABLEKS                       R14 R13 K14 ["texturePreviewId"]
       87 GETTABLEKS                       R14 R12 K15 ["imageIndex"]
       89 SETTABLEKS                       R14 R13 K15 ["imageIndex"]
       91 MOVE                             R11 R13
       92 GETTABLEKS                       R15 R1 K18 ["autoSelectView"]
       94 FASTCALL1                        TYPEOF R15 ; [+2]
       95 GETIMPORT                        R14 K1 [typeof]
       97 CALL                             R14 1 1
       98 JUMPIFNOTEQKS                    R14 K19 ["boolean"] ; [+4]
      100 GETTABLEKS                       R13 R1 K18 ["autoSelectView"]
      102 JUMP                             ; [+1]
      103 LOADNIL                          R13
      104 GETTABLEKS                       R16 R1 K20 ["keepExistingUv"]
      106 FASTCALL1                        TYPEOF R16 ; [+2]
      107 GETIMPORT                        R15 K1 [typeof]
      109 CALL                             R15 1 1
      110 JUMPIFNOTEQKS                    R15 K19 ["boolean"] ; [+4]
      112 GETTABLEKS                       R14 R1 K20 ["keepExistingUv"]
      114 JUMP                             ; [+1]
      115 LOADNIL                          R14
      116 FASTCALL1                        TYPEOF R2 ; [+3]
      117 MOVE                             R16 R2
      118 GETIMPORT                        R15 K1 [typeof]
      120 CALL                             R15 1 1
      121 JUMPIFNOTEQKS                    R15 K10 ["string"] ; [+33]
      123 FASTCALL1                        TYPEOF R3 ; [+3]
      124 MOVE                             R16 R3
      125 GETIMPORT                        R15 K1 [typeof]
      127 CALL                             R15 1 1
      128 JUMPIFNOTEQKS                    R15 K16 ["number"] ; [+26]
      130 FASTCALL1                        TYPEOF R4 ; [+3]
      131 MOVE                             R16 R4
      132 GETIMPORT                        R15 K1 [typeof]
      134 CALL                             R15 1 1
      135 JUMPIFNOTEQKS                    R15 K10 ["string"] ; [+19]
      137 JUMPIFEQKS                       R4 K21 [""] ; [+17]
      139 FASTCALL1                        TYPEOF R6 ; [+3]
      140 MOVE                             R16 R6
      141 GETIMPORT                        R15 K1 [typeof]
      143 CALL                             R15 1 1
      144 JUMPIFNOTEQKS                    R15 K10 ["string"] ; [+10]
      146 FASTCALL1                        TYPEOF R7 ; [+3]
      147 MOVE                             R16 R7
      148 GETIMPORT                        R15 K1 [typeof]
      150 CALL                             R15 1 1
      151 JUMPIFNOTEQKS                    R15 K10 ["string"] ; [+3]
      153 JUMPIFNOTEQKS                    R7 K21 [""] ; [+13]
      155 GETUPVAL                         R15 0
      156 GETUPVAL                         R17 1
      157 GETTABLEKS                       R17 R17 K22 ["TextureGenerationComplete"]
      159 LOADNIL                          R18
      160 DUPTABLE                         R19 K27 [{["requestId"], ["ok"] = False, ["errorMessage"] = "Invalid PickImageAndGenerateTexture payload"}]
      161 SETTABLEKS                       R2 R19 K3 ["requestId"]
      163 NAMECALL                         R15 R15 K28 ["FireGuest"]
      165 CALL                             R15 4 0
      166 RETURN                           R0 0
      167 GETUPVAL                         R16 2
      168 GETTABLE                         R15 R16 R7
      169 GETUPVAL                         R16 2
      170 LOADNIL                          R17
      171 SETTABLE                         R17 R16 R7
      172 GETUPVAL                         R17 3
      173 GETTABLE                         R16 R17 R7
      174 GETUPVAL                         R17 3
      175 LOADNIL                          R18
      176 SETTABLE                         R18 R17 R7
      177 GETUPVAL                         R17 4
      178 MOVE                             R18 R2
      179 MOVE                             R19 R7
      180 DUPTABLE                         R20 K31 [{"prompt", "hintImage", "hintImageContentType", "texturePreviewReference", "model", "cameraExtrinsic", "cameraIntrinsic", "autoSelectView", "keepExistingUv"}]
      181 SETTABLEKS                       R6 R20 K7 ["prompt"]
      183 GETUPVAL                         R21 5
      184 GETIMPORT                        R23 K34 [buffer.fromstring]
      186 MOVE                             R24 R4
      187 CALL                             R23 1 -1
      188 NAMECALL                         R21 R21 K35 ["Base64Decode"]
      190 CALL                             R21 -1 1
      191 SETTABLEKS                       R21 R20 K29 ["hintImage"]
      193 FASTCALL1                        TYPEOF R5 ; [+3]
      194 MOVE                             R23 R5
      195 GETIMPORT                        R22 K1 [typeof]
      197 CALL                             R22 1 1
      198 JUMPIFNOTEQKS                    R22 K10 ["string"] ; [+5]
      200 JUMPIFEQKS                       R5 K21 [""] ; [+3]
      202 MOVE                             R21 R5
      203 JUMP                             ; [+1]
      204 LOADK                            R21 K36 ["image/png"]
      205 SETTABLEKS                       R21 R20 K30 ["hintImageContentType"]
      207 SETTABLEKS                       R11 R20 K13 ["texturePreviewReference"]
      209 SETTABLEKS                       R8 R20 K9 ["model"]
      211 SETTABLEKS                       R9 R20 K11 ["cameraExtrinsic"]
      213 SETTABLEKS                       R10 R20 K12 ["cameraIntrinsic"]
      215 SETTABLEKS                       R13 R20 K18 ["autoSelectView"]
      217 SETTABLEKS                       R14 R20 K20 ["keepExistingUv"]
      219 MOVE                             R21 R15
      220 MOVE                             R22 R16
      221 CALL                             R17 5 0
      222 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R0 R0 K1 ["insertTexturedModelAsync"]
        5 DUPTABLE                         R1 K6 [{["requestId"], ["replaceInPlace"], ["selectInserted"] = False}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["requestId"]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K7 ["getFFlagTextureGenStudioReplaceInPlace"]
       12 CALL                             R2 0 1
       13 SETTABLEKS                       R2 R1 K3 ["replaceInPlace"]
       15 GETUPVAL                         R2 3
       16 GETUPVAL                         R3 4
       17 CALL                             R0 3 0
       18 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          VAL R2
       14 CAPTURE                          UPVAL U10
       15 CAPTURE                          UPVAL U11
       16 CAPTURE                          UPVAL U12
       17 CAPTURE                          UPVAL U13
       18 CAPTURE                          UPVAL U14
       19 GETUPVAL                         R5 15
       20 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       22 MOVE                             R6 R3
       23 GETIMPORT                        R4 K2 [table.insert]
       25 CALL                             R4 2 0
       26 GETUPVAL                         R4 16
       27 JUMPIFNOT                        R4 ; [+1]
       28 RETURN                           R0 0
       29 LOADB                            R4 1
       30 SETUPVAL                         R4 16
       31 GETIMPORT                        R4 K5 [task.spawn]
       33 NEWCLOSURE                       R5 P1
       34 CAPTURE                          UPVAL U15
       35 CAPTURE                          UPVAL U16
       36 CALL                             R4 1 0
       37 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 GETUPVAL                         R4 7
       11 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       13 MOVE                             R5 R2
       14 GETIMPORT                        R3 K2 [table.insert]
       16 CALL                             R3 2 0
       17 GETUPVAL                         R3 8
       18 JUMPIFNOT                        R3 ; [+1]
       19 RETURN                           R0 0
       20 LOADB                            R3 1
       21 SETUPVAL                         R3 8
       22 GETIMPORT                        R3 K5 [task.spawn]
       24 NEWCLOSURE                       R4 P1
       25 CAPTURE                          UPVAL U7
       26 CAPTURE                          UPVAL U8
       27 CALL                             R3 1 0
       28 RETURN                           R0 0

PROTO_38:
        0 GETTABLEKS                       R1 R0 K0 ["requestId"]
        2 GETUPVAL                         R3 0
        3 GETTABLE                         R2 R3 R1
        4 GETUPVAL                         R3 0
        5 LOADNIL                          R4
        6 SETTABLE                         R4 R3 R1
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 FASTPCALL                        pcall 1 ; [+2]
       14 GETIMPORT                        R3 K2 [pcall]
       16 CALL                             R3 1 2
       17 GETUPVAL                         R6 5
       18 GETTABLE                         R5 R6 R1
       19 GETUPVAL                         R6 5
       20 LOADNIL                          R7
       21 SETTABLE                         R7 R6 R1
       22 MOVE                             R6 R5
       23 JUMPIFNOT                        R6 ; [+2]
       24 GETUPVAL                         R7 6
       25 GETTABLE                         R6 R7 R5
       26 LOADB                            R7 0
       27 JUMPIFNOT                        R6 ; [+166]
       28 JUMPIFNOT                        R3 ; [+156]
       29 GETUPVAL                         R8 4
       30 GETTABLEKS                       R8 R8 K3 ["getGenerationSession"]
       32 MOVE                             R9 R1
       33 CALL                             R8 1 1
       34 GETUPVAL                         R9 2
       35 GETTABLEKS                       R9 R9 K4 ["getFFlagTextureGenRevertAfterInsert"]
       37 CALL                             R9 0 1
       38 JUMPIFNOT                        R9 ; [+16]
       39 LOADB                            R9 0
       40 GETTABLEKS                       R10 R8 K5 ["loadedModel"]
       42 JUMPIFEQKNIL                     R10 ; [+12]
       44 LOADB                            R9 1
       45 GETTABLEKS                       R10 R8 K6 ["replacedInstance"]
       47 JUMPIFNOTEQKNIL                  R10 ; [+7]
       49 GETTABLEKS                       R10 R8 K7 ["reappliedTarget"]
       51 JUMPIFNOTEQKNIL                  R10 ; [+2]
       53 LOADB                            R9 0 +1
       54 LOADB                            R9 1
       55 JUMPIFNOT                        R9 ; [+119]
       56 LOADB                            R7 1
       57 GETTABLEKS                       R10 R8 K5 ["loadedModel"]
       59 GETUPVAL                         R11 7
       60 MOVE                             R12 R5
       61 MOVE                             R13 R10
       62 GETUPVAL                         R15 2
       63 GETTABLEKS                       R15 R15 K8 ["getFFlagTextureGenUpgradeToQuality"]
       65 CALL                             R15 0 1
       66 NOT                              R14 R15
       67 CALL                             R11 3 1
       68 GETUPVAL                         R12 2
       69 GETTABLEKS                       R12 R12 K8 ["getFFlagTextureGenUpgradeToQuality"]
       71 CALL                             R12 0 1
       72 JUMPIFNOT                        R12 ; [+2]
       73 GETUPVAL                         R12 8
       74 SETTABLE                         R1 R12 R5
       75 LOADNIL                          R12
       76 JUMPIFNOT                        R2 ; [+60]
       77 GETTABLEKS                       R13 R2 K9 ["model"]
       79 JUMPIF                           R13 ; [+5]
       80 GETUPVAL                         R13 1
       81 GETTABLEKS                       R13 R13 K10 ["Constants"]
       83 GETTABLEKS                       R13 R13 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
       85 GETUPVAL                         R14 1
       86 GETTABLEKS                       R14 R14 K10 ["Constants"]
       88 GETTABLEKS                       R14 R14 K12 ["Enums"]
       90 GETTABLEKS                       R14 R14 K13 ["TextureGenModel"]
       92 GETTABLEKS                       R14 R14 K14 ["RbxTexture2"]
       94 JUMPIFEQ                         R13 R14 ; [+42]
       96 NEWTABLE                         R13 0 1
       98 DUPTABLE                         R14 K20 [{["icon"], ["tooltip"], ["testId"] = "TextureGenUpgradeToQuality", ["onActivated"]}]
       99 GETUPVAL                         R15 9
      100 GETTABLEKS                       R15 R15 K12 ["Enums"]
      102 GETTABLEKS                       R15 R15 K21 ["IconName"]
      104 GETTABLEKS                       R15 R15 K22 ["DoubleChevronLargeUp"]
      106 SETTABLEKS                       R15 R14 K15 ["icon"]
      108 GETUPVAL                         R15 10
      109 LOADK                            R16 K23 ["TextureGen"]
      110 LOADK                            R17 K24 ["ViewportUpgradeToQuality"]
      111 CALL                             R15 2 1
      112 SETTABLEKS                       R15 R14 K16 ["tooltip"]
      114 NEWCLOSURE                       R15 P1
      115 CAPTURE                          VAL R5
      116 CAPTURE                          VAL R1
      117 CAPTURE                          VAL R2
      118 CAPTURE                          UPVAL U2
      119 CAPTURE                          UPVAL U8
      120 CAPTURE                          UPVAL U11
      121 CAPTURE                          UPVAL U3
      122 CAPTURE                          UPVAL U6
      123 CAPTURE                          UPVAL U12
      124 CAPTURE                          UPVAL U13
      125 CAPTURE                          UPVAL U1
      126 CAPTURE                          UPVAL U7
      127 CAPTURE                          UPVAL U14
      128 CAPTURE                          UPVAL U15
      129 CAPTURE                          UPVAL U16
      130 CAPTURE                          UPVAL U17
      131 CAPTURE                          UPVAL U18
      132 SETTABLEKS                       R15 R14 K19 ["onActivated"]
      134 SETLIST                          R13 R14 1 [1]
      136 MOVE                             R12 R13
      137 GETUPVAL                         R13 12
      138 GETTABLEKS                       R13 R13 K25 ["setStatus"]
      140 MOVE                             R14 R11
      141 LOADK                            R15 K26 ["succeeded"]
      142 GETUPVAL                         R16 10
      143 LOADK                            R17 K23 ["TextureGen"]
      144 LOADK                            R18 K27 ["ViewportRetexturingComplete"]
      145 CALL                             R16 2 1
      146 DUPTABLE                         R17 K32 [{"onRevert", "actions", "revertTooltip", "closeTooltip"}]
      147 NEWCLOSURE                       R18 P2
      148 CAPTURE                          VAL R5
      149 CAPTURE                          VAL R1
      150 CAPTURE                          UPVAL U2
      151 CAPTURE                          UPVAL U8
      152 CAPTURE                          UPVAL U11
      153 CAPTURE                          UPVAL U6
      154 CAPTURE                          UPVAL U12
      155 CAPTURE                          UPVAL U17
      156 CAPTURE                          UPVAL U18
      157 SETTABLEKS                       R18 R17 K28 ["onRevert"]
      159 SETTABLEKS                       R12 R17 K29 ["actions"]
      161 GETUPVAL                         R18 10
      162 LOADK                            R19 K23 ["TextureGen"]
      163 LOADK                            R20 K33 ["ViewportRevert"]
      164 CALL                             R18 2 1
      165 SETTABLEKS                       R18 R17 K30 ["revertTooltip"]
      167 GETUPVAL                         R18 10
      168 LOADK                            R19 K23 ["TextureGen"]
      169 LOADK                            R20 K34 ["ViewportKeep"]
      170 CALL                             R18 2 1
      171 SETTABLEKS                       R18 R17 K31 ["closeTooltip"]
      173 CALL                             R13 4 0
      174 JUMP                             ; [+19]
      175 GETUPVAL                         R10 12
      176 GETTABLEKS                       R10 R10 K25 ["setStatus"]
      178 MOVE                             R11 R6
      179 LOADK                            R12 K26 ["succeeded"]
      180 CALL                             R10 2 0
      181 GETUPVAL                         R10 6
      182 LOADNIL                          R11
      183 SETTABLE                         R11 R10 R5
      184 JUMP                             ; [+9]
      185 GETUPVAL                         R8 19
      186 MOVE                             R9 R6
      187 MOVE                             R10 R5
      188 FASTCALL1                        TOSTRING R4 ; [+3]
      189 MOVE                             R12 R4
      190 GETIMPORT                        R11 K36 [tostring]
      192 CALL                             R11 1 1
      193 CALL                             R8 3 0
      194 JUMPIF                           R7 ; [+10]
      195 GETUPVAL                         R8 1
      196 GETTABLEKS                       R8 R8 K37 ["TextureGenOps"]
      198 GETTABLEKS                       R8 R8 K38 ["releaseRevertSnapshot"]
      200 DUPTABLE                         R9 K39 [{"requestId"}]
      201 SETTABLEKS                       R1 R9 K0 ["requestId"]
      203 GETUPVAL                         R10 4
      204 CALL                             R8 2 0
      205 GETUPVAL                         R8 14
      206 GETUPVAL                         R10 15
      207 GETTABLEKS                       R10 R10 K40 ["InsertComplete"]
      209 LOADNIL                          R11
      210 DUPTABLE                         R12 K44 [{"requestId", "ok", "selectedUniqueId", "errorMessage"}]
      211 SETTABLEKS                       R1 R12 K0 ["requestId"]
      213 SETTABLEKS                       R3 R12 K41 ["ok"]
      215 SETTABLEKS                       R5 R12 K42 ["selectedUniqueId"]
      217 JUMPIFNOT                        R3 ; [+2]
      218 LOADNIL                          R13
      219 JUMP                             ; [+5]
      220 FASTCALL1                        TOSTRING R4 ; [+3]
      221 MOVE                             R14 R4
      222 GETIMPORT                        R13 K36 [tostring]
      224 CALL                             R13 1 1
      225 SETTABLEKS                       R13 R12 K43 ["errorMessage"]
      227 NAMECALL                         R8 R8 K45 ["FireGuest"]
      229 CALL                             R8 4 0
      230 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_40:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R2 R1 K3 ["requestId"]
       10 FASTCALL1                        TYPEOF R2 ; [+3]
       11 MOVE                             R4 R2
       12 GETIMPORT                        R3 K1 [typeof]
       14 CALL                             R3 1 1
       15 JUMPIFEQKS                       R3 K4 ["string"] ; [+2]
       17 RETURN                           R0 0
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          VAL R1
       21 GETUPVAL                         R5 1
       22 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       24 MOVE                             R6 R3
       25 GETIMPORT                        R4 K6 [table.insert]
       27 CALL                             R4 2 0
       28 GETUPVAL                         R4 2
       29 JUMPIFNOT                        R4 ; [+1]
       30 RETURN                           R0 0
       31 LOADB                            R4 1
       32 SETUPVAL                         R4 2
       33 GETIMPORT                        R4 K9 [task.spawn]
       35 NEWCLOSURE                       R5 P1
       36 CAPTURE                          UPVAL U1
       37 CAPTURE                          UPVAL U2
       38 CALL                             R4 1 0
       39 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R0 R0 K1 ["cancelGenerationAsync"]
        5 DUPTABLE                         R1 K3 [{"requestId"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["requestId"]
        9 GETUPVAL                         R2 2
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_42:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R2 R1 K3 ["requestId"]
       10 FASTCALL1                        TYPEOF R2 ; [+3]
       11 MOVE                             R4 R2
       12 GETIMPORT                        R3 K1 [typeof]
       14 CALL                             R3 1 1
       15 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+38]
       17 GETUPVAL                         R5 0
       18 GETTABLE                         R4 R5 R2
       19 JUMPIFNOTEQKNIL                  R4 ; [+2]
       21 LOADB                            R3 0 +1
       22 LOADB                            R3 1
       23 NEWCLOSURE                       R5 P0
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          VAL R2
       26 CAPTURE                          UPVAL U2
       27 FASTPCALL                        pcall 1 ; [+2]
       28 GETIMPORT                        R4 K6 [pcall]
       30 CALL                             R4 1 0
       31 GETUPVAL                         R4 0
       32 LOADNIL                          R5
       33 SETTABLE                         R5 R4 R2
       34 GETUPVAL                         R4 3
       35 LOADNIL                          R5
       36 SETTABLE                         R5 R4 R2
       37 JUMPIFNOT                        R3 ; [+16]
       38 GETUPVAL                         R4 4
       39 GETTABLEKS                       R4 R4 K7 ["getFFlagGen3dTextureGenCancelAbortsJob"]
       41 CALL                             R4 0 1
       42 JUMPIFNOT                        R4 ; [+11]
       43 GETUPVAL                         R4 5
       44 GETUPVAL                         R6 6
       45 GETTABLEKS                       R6 R6 K8 ["TextureGenerationComplete"]
       47 LOADNIL                          R7
       48 DUPTABLE                         R8 K13 [{["requestId"], ["ok"] = False, ["errorMessage"] = "Cancelled"}]
       49 SETTABLEKS                       R2 R8 K3 ["requestId"]
       51 NAMECALL                         R4 R4 K14 ["FireGuest"]
       53 CALL                             R4 4 0
       54 GETTABLEKS                       R3 R1 K15 ["selectedUniqueId"]
       56 FASTCALL1                        TYPEOF R3 ; [+3]
       57 MOVE                             R5 R3
       58 GETIMPORT                        R4 K1 [typeof]
       60 CALL                             R4 1 1
       61 JUMPIFEQKS                       R4 K4 ["string"] ; [+2]
       63 RETURN                           R0 0
       64 GETUPVAL                         R4 7
       65 LOADNIL                          R5
       66 SETTABLE                         R5 R4 R3
       67 GETUPVAL                         R5 8
       68 GETTABLE                         R4 R5 R3
       69 JUMPIFNOT                        R4 ; [+8]
       70 GETUPVAL                         R5 9
       71 GETTABLEKS                       R5 R5 K16 ["destroy"]
       73 MOVE                             R6 R4
       74 CALL                             R5 1 0
       75 GETUPVAL                         R5 8
       76 LOADNIL                          R6
       77 SETTABLE                         R6 R5 R3
       78 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K0 ["destroy"]
        7 MOVE                             R6 R4
        8 CALL                             R5 1 0
        9 FORGLOOP                         R0 2 ; [-6]
       11 GETIMPORT                        R0 K3 [table.clear]
       13 GETUPVAL                         R1 0
       14 CALL                             R0 1 0
       15 GETUPVAL                         R0 2
       16 CALL                             R0 0 0
       17 GETUPVAL                         R0 3
       18 JUMPIFNOT                        R0 ; [+2]
       19 GETUPVAL                         R0 3
       20 CALL                             R0 0 0
       21 GETUPVAL                         R0 4
       22 JUMPIFNOT                        R0 ; [+2]
       23 GETUPVAL                         R0 4
       24 CALL                             R0 0 0
       25 GETUPVAL                         R0 5
       26 JUMPIFNOT                        R0 ; [+2]
       27 GETUPVAL                         R0 5
       28 CALL                             R0 0 0
       29 GETUPVAL                         R0 6
       30 JUMPIFEQKNIL                     R0 ; [+3]
       32 GETUPVAL                         R0 6
       33 CALL                             R0 0 0
       34 GETUPVAL                         R0 7
       35 JUMPIFNOT                        R0 ; [+2]
       36 GETUPVAL                         R0 7
       37 CALL                             R0 0 0
       38 GETUPVAL                         R0 8
       39 JUMPIFNOT                        R0 ; [+2]
       40 GETUPVAL                         R0 8
       41 CALL                             R0 0 0
       42 GETUPVAL                         R0 9
       43 JUMPIFNOT                        R0 ; [+2]
       44 GETUPVAL                         R0 9
       45 CALL                             R0 0 0
       46 RETURN                           R0 0

PROTO_44:
        0 GETTABLEKS                       R6 R1 K0 ["preview"]
        2 GETUPVAL                         R7 0
        3 GETTABLEKS                       R7 R7 K1 ["createGenerationSessions"]
        5 CALL                             R7 0 1
        6 MOVE                             R8 R5
        7 JUMPIF                           R8 ; [+2]
        8 GETUPVAL                         R8 1
        9 CALL                             R8 0 1
       10 NEWTABLE                         R9 0 0
       12 NEWTABLE                         R10 0 0
       14 NEWTABLE                         R11 0 0
       16 NEWTABLE                         R12 0 0
       18 NEWTABLE                         R13 0 0
       20 NEWTABLE                         R14 0 0
       22 NEWCLOSURE                       R15 P0
       23 CAPTURE                          VAL R12
       24 CAPTURE                          VAL R9
       25 CAPTURE                          UPVAL U2
       26 NEWCLOSURE                       R16 P1
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          VAL R12
       29 NEWTABLE                         R17 0 0
       31 DUPCLOSURE                       R18 K2 [PROTO_4]
       32 NEWCLOSURE                       R19 P3
       33 CAPTURE                          REF R17
       34 CAPTURE                          UPVAL U0
       35 GETUPVAL                         R20 4
       36 GETTABLEKS                       R20 R20 K3 ["View"]
       38 GETTABLEKS                       R20 R20 K4 ["subscribe"]
       40 MOVE                             R21 R4
       41 NEWCLOSURE                       R22 P4
       42 CAPTURE                          REF R17
       43 CAPTURE                          VAL R18
       44 CAPTURE                          VAL R9
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          UPVAL U0
       47 CALL                             R20 2 1
       48 NEWCLOSURE                       R21 P5
       49 CAPTURE                          VAL R12
       50 CAPTURE                          VAL R9
       51 CAPTURE                          UPVAL U2
       52 CAPTURE                          REF R17
       53 CAPTURE                          UPVAL U0
       54 NEWCLOSURE                       R22 P6
       55 CAPTURE                          VAL R1
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          VAL R4
       59 NEWCLOSURE                       R23 P7
       60 CAPTURE                          VAL R22
       61 NEWCLOSURE                       R24 P8
       62 CAPTURE                          UPVAL U2
       63 CAPTURE                          VAL R22
       64 NEWCLOSURE                       R25 P9
       65 CAPTURE                          VAL R8
       66 NEWCLOSURE                       R26 P10
       67 CAPTURE                          UPVAL U2
       68 CAPTURE                          VAL R22
       69 CAPTURE                          VAL R8
       70 CAPTURE                          UPVAL U0
       71 CAPTURE                          REF R17
       72 NEWCLOSURE                       R27 P11
       73 CAPTURE                          VAL R9
       74 CAPTURE                          VAL R26
       75 NEWTABLE                         R28 0 0
       77 LOADB                            R29 0
       78 NEWCLOSURE                       R30 P12
       79 CAPTURE                          VAL R28
       80 CAPTURE                          REF R29
       81 NEWCLOSURE                       R31 P13
       82 CAPTURE                          UPVAL U0
       83 CAPTURE                          VAL R1
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R9
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R26
       88 NEWCLOSURE                       R32 P14
       89 CAPTURE                          UPVAL U3
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R31
       92 CAPTURE                          VAL R9
       93 CAPTURE                          UPVAL U2
       94 CAPTURE                          VAL R28
       95 CAPTURE                          REF R29
       96 NEWCLOSURE                       R33 P15
       97 CAPTURE                          VAL R6
       98 CAPTURE                          UPVAL U0
       99 NEWCLOSURE                       R34 P16
      100 CAPTURE                          VAL R13
      101 CAPTURE                          VAL R14
      102 CAPTURE                          UPVAL U0
      103 CAPTURE                          VAL R1
      104 CAPTURE                          UPVAL U6
      105 CAPTURE                          VAL R6
      106 GETUPVAL                         R37 7
      107 GETTABLEKS                       R37 R37 K5 ["PrepareGeneration"]
      109 NEWCLOSURE                       R38 P17
      110 CAPTURE                          VAL R3
      111 CAPTURE                          VAL R2
      112 CAPTURE                          VAL R21
      113 CAPTURE                          VAL R8
      114 CAPTURE                          UPVAL U2
      115 CAPTURE                          VAL R22
      116 CAPTURE                          VAL R33
      117 CAPTURE                          VAL R26
      118 CAPTURE                          UPVAL U0
      119 CAPTURE                          VAL R34
      120 NAMECALL                         R35 R0 K6 ["OnHostInvokeAsync"]
      122 CALL                             R35 3 2
      123 GETUPVAL                         R39 7
      124 GETTABLEKS                       R39 R39 K7 ["ImagePreviewGenerationComplete"]
      126 NEWCLOSURE                       R40 P18
      127 CAPTURE                          VAL R9
      128 CAPTURE                          VAL R8
      129 CAPTURE                          VAL R26
      130 CAPTURE                          VAL R1
      131 CAPTURE                          UPVAL U2
      132 CAPTURE                          VAL R22
      133 NAMECALL                         R37 R0 K8 ["OnHostEvent"]
      135 CALL                             R37 3 2
      136 GETUPVAL                         R41 7
      137 GETTABLEKS                       R41 R41 K9 ["PrepareBatchGeneration"]
      139 NEWCLOSURE                       R42 P19
      140 CAPTURE                          VAL R3
      141 CAPTURE                          VAL R2
      142 CAPTURE                          VAL R21
      143 CAPTURE                          VAL R8
      144 CAPTURE                          UPVAL U2
      145 CAPTURE                          VAL R22
      146 NAMECALL                         R39 R0 K6 ["OnHostInvokeAsync"]
      148 CALL                             R39 3 2
      149 GETUPVAL                         R43 7
      150 GETTABLEKS                       R43 R43 K10 ["GetJobSeed"]
      152 NEWCLOSURE                       R44 P20
      153 CAPTURE                          VAL R1
      154 CAPTURE                          VAL R9
      155 CAPTURE                          VAL R26
      156 CAPTURE                          VAL R33
      157 CAPTURE                          VAL R8
      158 CAPTURE                          VAL R34
      159 NAMECALL                         R41 R0 K6 ["OnHostInvokeAsync"]
      161 CALL                             R41 3 2
      162 NEWCLOSURE                       R43 P21
      163 CAPTURE                          VAL R10
      164 CAPTURE                          UPVAL U3
      165 CAPTURE                          VAL R11
      166 CAPTURE                          VAL R9
      167 CAPTURE                          VAL R8
      168 CAPTURE                          UPVAL U2
      169 CAPTURE                          VAL R22
      170 CAPTURE                          UPVAL U0
      171 CAPTURE                          VAL R1
      172 CAPTURE                          VAL R7
      173 CAPTURE                          VAL R26
      174 CAPTURE                          VAL R0
      175 CAPTURE                          UPVAL U7
      176 NEWCLOSURE                       R44 P22
      177 CAPTURE                          UPVAL U3
      178 CAPTURE                          VAL R12
      179 CAPTURE                          VAL R31
      180 CAPTURE                          VAL R1
      181 CAPTURE                          VAL R9
      182 CAPTURE                          UPVAL U2
      183 CAPTURE                          UPVAL U8
      184 CAPTURE                          UPVAL U0
      185 CAPTURE                          VAL R21
      186 CAPTURE                          VAL R0
      187 CAPTURE                          UPVAL U7
      188 CAPTURE                          VAL R43
      189 CAPTURE                          VAL R28
      190 CAPTURE                          REF R29
      191 GETUPVAL                         R47 7
      192 GETTABLEKS                       R47 R47 K11 ["PickImageAndGenerateTexture"]
      194 NEWCLOSURE                       R48 P23
      195 CAPTURE                          VAL R0
      196 CAPTURE                          UPVAL U7
      197 CAPTURE                          VAL R13
      198 CAPTURE                          VAL R14
      199 CAPTURE                          VAL R43
      200 CAPTURE                          UPVAL U6
      201 NAMECALL                         R45 R0 K8 ["OnHostEvent"]
      203 CALL                             R45 3 2
      204 NEWCLOSURE                       R47 P24
      205 CAPTURE                          VAL R11
      206 CAPTURE                          UPVAL U0
      207 CAPTURE                          UPVAL U3
      208 CAPTURE                          VAL R1
      209 CAPTURE                          VAL R7
      210 CAPTURE                          VAL R10
      211 CAPTURE                          VAL R9
      212 CAPTURE                          VAL R21
      213 CAPTURE                          VAL R12
      214 CAPTURE                          UPVAL U9
      215 CAPTURE                          VAL R8
      216 CAPTURE                          VAL R31
      217 CAPTURE                          UPVAL U2
      218 CAPTURE                          UPVAL U8
      219 CAPTURE                          VAL R0
      220 CAPTURE                          UPVAL U7
      221 CAPTURE                          VAL R43
      222 CAPTURE                          VAL R28
      223 CAPTURE                          REF R29
      224 CAPTURE                          VAL R26
      225 GETUPVAL                         R50 7
      226 GETTABLEKS                       R50 R50 K12 ["InsertTexturedModel"]
      228 NEWCLOSURE                       R51 P25
      229 CAPTURE                          VAL R47
      230 CAPTURE                          VAL R28
      231 CAPTURE                          REF R29
      232 NAMECALL                         R48 R0 K8 ["OnHostEvent"]
      234 CALL                             R48 3 2
      235 GETUPVAL                         R52 7
      236 GETTABLEKS                       R52 R52 K13 ["CancelGeneration"]
      238 NEWCLOSURE                       R53 P26
      239 CAPTURE                          VAL R10
      240 CAPTURE                          UPVAL U0
      241 CAPTURE                          VAL R7
      242 CAPTURE                          VAL R11
      243 CAPTURE                          UPVAL U3
      244 CAPTURE                          VAL R0
      245 CAPTURE                          UPVAL U7
      246 CAPTURE                          VAL R12
      247 CAPTURE                          VAL R9
      248 CAPTURE                          UPVAL U2
      249 NAMECALL                         R50 R0 K8 ["OnHostEvent"]
      251 CALL                             R50 3 2
      252 NEWCLOSURE                       R52 P27
      253 CAPTURE                          VAL R9
      254 CAPTURE                          UPVAL U2
      255 CAPTURE                          VAL R20
      256 CAPTURE                          VAL R36
      257 CAPTURE                          VAL R40
      258 CAPTURE                          VAL R42
      259 CAPTURE                          VAL R38
      260 CAPTURE                          VAL R46
      261 CAPTURE                          VAL R49
      262 CAPTURE                          VAL R51
      263 DUPTABLE                         R53 K15 [{"destroy"}]
      264 SETTABLEKS                       R52 R53 K14 ["destroy"]
      266 CLOSEUPVALS                      R17
      267 RETURN                           R53 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["EncodingService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["HttpService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["Selection"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R0 K12 ["Packages"]
       29 GETTABLEKS                       R5 R5 K13 ["DMNetworking"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Packages"]
       36 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K11 [require]
       41 GETTABLEKS                       R7 R0 K12 ["Packages"]
       43 GETTABLEKS                       R7 R7 K15 ["Gen3dCore"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K11 [require]
       48 GETTABLEKS                       R8 R0 K12 ["Packages"]
       50 GETTABLEKS                       R8 R8 K16 ["LoadingSkeleton3D"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K11 [require]
       55 GETTABLEKS                       R9 R0 K12 ["Packages"]
       57 GETTABLEKS                       R9 R9 K17 ["StudioFoundation"]
       59 CALL                             R8 1 1
       60 GETIMPORT                        R9 K11 [require]
       62 GETTABLEKS                       R10 R0 K18 ["Src"]
       64 GETTABLEKS                       R10 R10 K19 ["Util"]
       66 GETTABLEKS                       R10 R10 K20 ["CrossDMViewModel"]
       68 CALL                             R9 1 1
       69 GETIMPORT                        R10 K11 [require]
       71 GETTABLEKS                       R11 R0 K21 ["Bin"]
       73 GETTABLEKS                       R11 R11 K22 ["Common"]
       75 GETTABLEKS                       R11 R11 K23 ["defineLuaFlags"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K11 [require]
       80 GETTABLEKS                       R12 R0 K18 ["Src"]
       82 GETTABLEKS                       R12 R12 K24 ["Networking"]
       84 GETTABLEKS                       R12 R12 K25 ["Events"]
       86 CALL                             R11 1 1
       87 GETTABLEKS                       R12 R0 K18 ["Src"]
       89 GETTABLEKS                       R12 R12 K26 ["Resources"]
       91 GETTABLEKS                       R12 R12 K27 ["Localization"]
       93 GETTABLEKS                       R12 R12 K28 ["LocalizedStrings"]
       95 GETTABLEKS                       R13 R0 K18 ["Src"]
       97 GETTABLEKS                       R13 R13 K26 ["Resources"]
       99 GETTABLEKS                       R13 R13 K27 ["Localization"]
      101 GETTABLEKS                       R13 R13 K29 ["SourceStrings"]
      103 GETIMPORT                        R14 K11 [require]
      105 GETTABLEKS                       R15 R0 K18 ["Src"]
      107 GETTABLEKS                       R15 R15 K30 ["Types"]
      109 CALL                             R14 1 1
      110 DUPCLOSURE                       R15 K31 [PROTO_1]
      111 CAPTURE                          VAL R8
      112 CAPTURE                          VAL R13
      113 CAPTURE                          VAL R12
      114 DUPCLOSURE                       R16 K32 [PROTO_44]
      115 CAPTURE                          VAL R6
      116 CAPTURE                          VAL R15
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R10
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R3
      121 CAPTURE                          VAL R1
      122 CAPTURE                          VAL R11
      123 CAPTURE                          VAL R2
      124 CAPTURE                          VAL R5
      125 RETURN                           R16 1
