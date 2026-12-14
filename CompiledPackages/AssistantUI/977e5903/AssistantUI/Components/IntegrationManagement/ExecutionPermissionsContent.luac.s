PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K6 [{[1], ["severity"], ["text"], ["testId"], ["LayoutOrder"] = 1}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K7 ["Feedback"]
        6 SETTABLEKS                       R3 R2 K0 ["variant"]
        8 GETUPVAL                         R3 3
        9 GETTABLEKS                       R3 R3 K8 ["Info"]
       11 SETTABLEKS                       R3 R2 K1 ["severity"]
       13 GETUPVAL                         R3 4
       14 LOADK                            R5 K9 ["Permissions"]
       15 LOADK                            R6 K10 ["UnpublishedNotice"]
       16 NAMECALL                         R3 R3 K11 ["getText"]
       18 CALL                             R3 3 1
       19 SETTABLEKS                       R3 R2 K2 ["text"]
       21 GETUPVAL                         R3 5
       22 GETTABLEKS                       R3 R3 K12 ["ScopePermissions"]
       24 GETTABLEKS                       R3 R3 K10 ["UnpublishedNotice"]
       26 SETTABLEKS                       R3 R2 K3 ["testId"]
       28 CALL                             R0 2 -1
       29 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K2 [{[1] = "col gap-medium size-full-full padding-y-xlarge padding-left-xlarge padding-right-xxlarge"}]
        3 MOVE                             R4 R0
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_2:
        0 DUPTABLE                         R0 K10 [{"LoadError", "Retry", "Loading", "Header", "Description", "SaveError", "Save", "Cancel", "UploadDirectoryDialogTitle", "FilterPlaceholder"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K11 ["Permissions"]
        3 LOADK                            R4 K0 ["LoadError"]
        4 NAMECALL                         R1 R1 K12 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["LoadError"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K11 ["Permissions"]
       11 LOADK                            R4 K1 ["Retry"]
       12 NAMECALL                         R1 R1 K12 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["Retry"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K13 ["FFlagStudioAssistantPermissionsLoadingSpinner"]
       20 JUMPIF                           R2 ; [+7]
       21 GETUPVAL                         R1 0
       22 LOADK                            R3 K11 ["Permissions"]
       23 LOADK                            R4 K2 ["Loading"]
       24 NAMECALL                         R1 R1 K12 ["getText"]
       26 CALL                             R1 3 1
       27 JUMP                             ; [+1]
       28 LOADNIL                          R1
       29 SETTABLEKS                       R1 R0 K2 ["Loading"]
       31 GETUPVAL                         R1 0
       32 LOADK                            R3 K14 ["SettingsDialog"]
       33 LOADK                            R4 K15 ["PermissionsTab"]
       34 NAMECALL                         R1 R1 K12 ["getText"]
       36 CALL                             R1 3 1
       37 SETTABLEKS                       R1 R0 K3 ["Header"]
       39 GETUPVAL                         R1 0
       40 LOADK                            R3 K11 ["Permissions"]
       41 LOADK                            R4 K4 ["Description"]
       42 NAMECALL                         R1 R1 K12 ["getText"]
       44 CALL                             R1 3 1
       45 SETTABLEKS                       R1 R0 K4 ["Description"]
       47 GETUPVAL                         R1 0
       48 LOADK                            R3 K11 ["Permissions"]
       49 LOADK                            R4 K5 ["SaveError"]
       50 NAMECALL                         R1 R1 K12 ["getText"]
       52 CALL                             R1 3 1
       53 SETTABLEKS                       R1 R0 K5 ["SaveError"]
       55 GETUPVAL                         R1 0
       56 LOADK                            R3 K16 ["Settings"]
       57 LOADK                            R4 K6 ["Save"]
       58 NAMECALL                         R1 R1 K12 ["getText"]
       60 CALL                             R1 3 1
       61 SETTABLEKS                       R1 R0 K6 ["Save"]
       63 GETUPVAL                         R1 0
       64 LOADK                            R3 K16 ["Settings"]
       65 LOADK                            R4 K7 ["Cancel"]
       66 NAMECALL                         R1 R1 K12 ["getText"]
       68 CALL                             R1 3 1
       69 SETTABLEKS                       R1 R0 K7 ["Cancel"]
       71 GETUPVAL                         R1 0
       72 LOADK                            R3 K11 ["Permissions"]
       73 LOADK                            R4 K8 ["UploadDirectoryDialogTitle"]
       74 NAMECALL                         R1 R1 K12 ["getText"]
       76 CALL                             R1 3 1
       77 SETTABLEKS                       R1 R0 K8 ["UploadDirectoryDialogTitle"]
       79 GETUPVAL                         R2 1
       80 GETTABLEKS                       R2 R2 K17 ["FFlagStudioAssistantPermissionsFilter"]
       82 JUMPIFNOT                        R2 ; [+7]
       83 GETUPVAL                         R1 0
       84 LOADK                            R3 K11 ["Permissions"]
       85 LOADK                            R4 K9 ["FilterPlaceholder"]
       86 NAMECALL                         R1 R1 K12 ["getText"]
       88 CALL                             R1 3 1
       89 JUMP                             ; [+1]
       90 LOADNIL                          R1
       91 SETTABLEKS                       R1 R0 K9 ["FilterPlaceholder"]
       93 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["getCategories"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 0
        6 GETUPVAL                         R0 2
        7 GETUPVAL                         R1 1
        8 NAMECALL                         R1 R1 K1 ["getSelectedPreset"]
       10 CALL                             R1 1 -1
       11 CALL                             R0 -1 0
       12 GETUPVAL                         R0 3
       13 GETUPVAL                         R1 1
       14 NAMECALL                         R1 R1 K2 ["getHttpDomains"]
       16 CALL                             R1 1 -1
       17 CALL                             R0 -1 0
       18 GETUPVAL                         R0 4
       19 GETUPVAL                         R1 1
       20 NAMECALL                         R1 R1 K3 ["hasUnsavedChanges"]
       22 CALL                             R1 1 -1
       23 CALL                             R0 -1 0
       24 GETUPVAL                         R0 5
       25 GETUPVAL                         R1 1
       26 NAMECALL                         R1 R1 K4 ["hasSaveFailed"]
       28 CALL                             R1 1 -1
       29 CALL                             R0 -1 0
       30 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U0
        6 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["loadAsync"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 LOADB                            R2 1
        7 NEWTABLE                         R3 0 0
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K2 ["EngineFeatureVirtualFileSystemAgentGrants"]
       12 JUMPIF                           R4 ; [+13]
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K3 ["getAsync"]
       16 GETUPVAL                         R6 3
       17 GETTABLEKS                       R6 R6 K4 ["get"]
       19 CALL                             R6 0 -1
       20 FASTPCALL                        pcall 1 ; [+2]
       21 GETIMPORT                        R4 K1 [pcall]
       23 CALL                             R4 -1 2
       24 MOVE                             R2 R4
       25 MOVE                             R3 R5
       26 JUMPIF                           R2 ; [+14]
       27 GETIMPORT                        R4 K6 [warn]
       29 LOADK                            R5 K7 ["[Assistant] Failed to load approved upload directories: %*"]
       30 FASTCALL1                        TOSTRING R3 ; [+3]
       31 MOVE                             R8 R3
       32 GETIMPORT                        R7 K9 [tostring]
       34 CALL                             R7 1 1
       35 NAMECALL                         R5 R5 K10 ["format"]
       37 CALL                             R5 2 1
       38 CALL                             R4 1 0
       39 NEWTABLE                         R3 0 0
       41 GETUPVAL                         R4 4
       42 GETTABLEKS                       R4 R4 K11 ["current"]
       44 JUMPIF                           R4 ; [+1]
       45 RETURN                           R0 0
       46 JUMPIF                           R0 ; [+16]
       47 GETIMPORT                        R4 K6 [warn]
       49 LOADK                            R5 K12 ["[Assistant] Failed to load execution permissions: %*"]
       50 FASTCALL1                        TOSTRING R1 ; [+3]
       51 MOVE                             R8 R1
       52 GETIMPORT                        R7 K9 [tostring]
       54 CALL                             R7 1 1
       55 NAMECALL                         R5 R5 K10 ["format"]
       57 CALL                             R5 2 1
       58 CALL                             R4 1 0
       59 GETUPVAL                         R4 5
       60 LOADB                            R5 1
       61 CALL                             R4 1 0
       62 RETURN                           R0 0
       63 GETUPVAL                         R4 6
       64 MOVE                             R5 R3
       65 CALL                             R4 1 0
       66 GETUPVAL                         R4 7
       67 MOVE                             R5 R3
       68 CALL                             R4 1 0
       69 GETUPVAL                         R4 8
       70 GETUPVAL                         R5 0
       71 NAMECALL                         R5 R5 K13 ["getPresets"]
       73 CALL                             R5 1 -1
       74 CALL                             R4 -1 0
       75 GETUPVAL                         R4 9
       76 CALL                             R4 0 0
       77 GETUPVAL                         R4 10
       78 LOADB                            R5 1
       79 CALL                             R4 1 0
       80 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETIMPORT                        R0 K2 [task.spawn]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 CAPTURE                          UPVAL U10
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["setPreset"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 JUMPIF                           R0 ; [+13]
        8 GETIMPORT                        R2 K3 [warn]
       10 LOADK                            R3 K4 ["[Assistant] Failed to preview access level '%*': %*"]
       11 GETUPVAL                         R5 1
       12 FASTCALL1                        TOSTRING R1 ; [+3]
       13 MOVE                             R7 R1
       14 GETIMPORT                        R6 K6 [tostring]
       16 CALL                             R6 1 1
       17 NAMECALL                         R3 R3 K7 ["format"]
       19 CALL                             R3 3 1
       20 CALL                             R2 1 0
       21 GETUPVAL                         R2 2
       22 GETTABLEKS                       R2 R2 K8 ["current"]
       24 JUMPIF                           R2 ; [+1]
       25 RETURN                           R0 0
       26 GETUPVAL                         R2 3
       27 LOADB                            R3 0
       28 CALL                             R2 1 0
       29 GETUPVAL                         R2 4
       30 CALL                             R2 0 0
       31 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 CALL                             R1 1 0
        3 GETIMPORT                        R1 K2 [task.spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U3
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["setPendingValue"]
        5 CALL                             R2 3 0
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 0
        8 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["setCategoryValue"]
        5 CALL                             R2 3 0
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 0
        8 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["addHttpDomain"]
        4 CALL                             R1 2 0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["removeHttpDomain"]
        4 CALL                             R1 2 0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["withDirectory"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K1 ["openDirectoryDialogAsync"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["UploadDirectoryDialogTitle"]
        9 LOADK                            R3 K3 [""]
       10 FASTPCALL                        pcall 3 ; [+2]
       11 GETIMPORT                        R0 K5 [pcall]
       13 CALL                             R0 3 2
       14 JUMPIF                           R0 ; [+12]
       15 GETIMPORT                        R2 K7 [warn]
       17 LOADK                            R3 K8 ["[Assistant] Failed to open the upload directory picker: %*"]
       18 FASTCALL1                        TOSTRING R1 ; [+3]
       19 MOVE                             R6 R1
       20 GETIMPORT                        R5 K10 [tostring]
       22 CALL                             R5 1 1
       23 NAMECALL                         R3 R3 K11 ["format"]
       25 CALL                             R3 2 1
       26 CALL                             R2 1 0
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K12 ["current"]
       30 JUMPIF                           R2 ; [+1]
       31 RETURN                           R0 0
       32 GETUPVAL                         R2 3
       33 LOADB                            R3 0
       34 CALL                             R2 1 0
       35 JUMPIFNOT                        R0 ; [+14]
       36 FASTCALL1                        TYPE R1 ; [+3]
       37 MOVE                             R3 R1
       38 GETIMPORT                        R2 K14 [type]
       40 CALL                             R2 1 1
       41 JUMPIFNOTEQKS                    R2 K15 ["string"] ; [+8]
       43 JUMPIFEQKS                       R1 K3 [""] ; [+6]
       45 GETUPVAL                         R2 4
       46 NEWCLOSURE                       R3 P0
       47 CAPTURE                          UPVAL U5
       48 CAPTURE                          VAL R1
       49 CALL                             R2 1 0
       50 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 GETIMPORT                        R0 K2 [task.spawn]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["withoutDirectory"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["hasUnsavedChanges"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 0
        6 NAMECALL                         R0 R0 K1 ["save"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_23:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIF                           R0 ; [+12]
        7 GETIMPORT                        R2 K3 [warn]
        9 LOADK                            R3 K4 ["[Assistant] Failed to save execution permissions: %*"]
       10 FASTCALL1                        TOSTRING R1 ; [+3]
       11 MOVE                             R6 R1
       12 GETIMPORT                        R5 K6 [tostring]
       14 CALL                             R5 1 1
       15 NAMECALL                         R3 R3 K7 ["format"]
       17 CALL                             R3 2 1
       18 CALL                             R2 1 0
       19 LOADB                            R2 1
       20 GETUPVAL                         R3 1
       21 JUMPIFNOT                        R3 ; [+28]
       22 LOADNIL                          R3
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R5 R5 K8 ["setAsync"]
       26 GETUPVAL                         R6 3
       27 GETTABLEKS                       R6 R6 K9 ["get"]
       29 CALL                             R6 0 1
       30 GETUPVAL                         R7 4
       31 FASTPCALL                        pcall 3 ; [+2]
       32 GETIMPORT                        R4 K1 [pcall]
       34 CALL                             R4 3 2
       35 MOVE                             R2 R4
       36 MOVE                             R3 R5
       37 JUMPIF                           R2 ; [+12]
       38 GETIMPORT                        R4 K3 [warn]
       40 LOADK                            R5 K10 ["[Assistant] Failed to save approved upload directories: %*"]
       41 FASTCALL1                        TOSTRING R3 ; [+3]
       42 MOVE                             R8 R3
       43 GETIMPORT                        R7 K6 [tostring]
       45 CALL                             R7 1 1
       46 NAMECALL                         R5 R5 K7 ["format"]
       48 CALL                             R5 2 1
       49 CALL                             R4 1 0
       50 GETUPVAL                         R3 5
       51 GETTABLEKS                       R3 R3 K11 ["current"]
       53 JUMPIF                           R3 ; [+1]
       54 RETURN                           R0 0
       55 JUMPIFNOT                        R2 ; [+3]
       56 GETUPVAL                         R3 6
       57 GETUPVAL                         R4 4
       58 CALL                             R3 1 0
       59 GETUPVAL                         R3 7
       60 NOT                              R4 R2
       61 CALL                             R3 1 0
       62 GETUPVAL                         R3 8
       63 LOADB                            R4 0
       64 CALL                             R3 1 0
       65 GETUPVAL                         R3 9
       66 CALL                             R3 0 0
       67 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 GETIMPORT                        R0 K2 [task.spawn]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U8
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U9
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["revert"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 3
        8 LOADB                            R1 0
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 4
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_26:
        0 GETTABLEKS                       R2 R0 K0 ["model"]
        2 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        4 LOADK                            R3 K1 ["ExecutionPermissionsContent requires a model prop"]
        5 GETIMPORT                        R1 K3 [assert]
        7 CALL                             R1 2 0
        8 GETTABLEKS                       R1 R0 K0 ["model"]
       10 GETTABLEKS                       R3 R0 K4 ["isDisabled"]
       12 JUMPIFEQKB                       R3 TRUE ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K5 ["useMemo"]
       19 DUPCLOSURE                       R4 K6 [PROTO_2]
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          UPVAL U2
       22 NEWTABLE                         R5 0 1
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K7 ["locale"]
       27 SETLIST                          R5 R6 1 [1]
       29 CALL                             R3 2 1
       30 GETUPVAL                         R4 3
       31 GETTABLEKS                       R4 R4 K8 ["Hooks"]
       33 GETTABLEKS                       R4 R4 K9 ["useScaledValue"]
       35 LOADN                            R5 160
       36 CALL                             R4 1 1
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K10 ["useState"]
       40 NEWTABLE                         R6 0 0
       42 CALL                             R5 1 2
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K10 ["useState"]
       46 NEWTABLE                         R8 0 0
       48 CALL                             R7 1 2
       49 GETUPVAL                         R9 0
       50 GETTABLEKS                       R9 R9 K10 ["useState"]
       52 LOADK                            R10 K11 [""]
       53 CALL                             R9 1 2
       54 GETUPVAL                         R11 0
       55 GETTABLEKS                       R11 R11 K10 ["useState"]
       57 NEWTABLE                         R12 0 0
       59 CALL                             R11 1 2
       60 GETUPVAL                         R13 0
       61 GETTABLEKS                       R13 R13 K10 ["useState"]
       63 LOADB                            R14 0
       64 CALL                             R13 1 2
       65 GETUPVAL                         R15 0
       66 GETTABLEKS                       R15 R15 K10 ["useState"]
       68 LOADB                            R16 0
       69 CALL                             R15 1 2
       70 GETUPVAL                         R17 0
       71 GETTABLEKS                       R17 R17 K10 ["useState"]
       73 LOADB                            R18 0
       74 CALL                             R17 1 2
       75 GETUPVAL                         R19 0
       76 GETTABLEKS                       R19 R19 K10 ["useState"]
       78 LOADB                            R20 0
       79 CALL                             R19 1 2
       80 GETUPVAL                         R21 0
       81 GETTABLEKS                       R21 R21 K10 ["useState"]
       83 LOADB                            R22 0
       84 CALL                             R21 1 2
       85 GETUPVAL                         R23 0
       86 GETTABLEKS                       R23 R23 K12 ["useRef"]
       88 LOADB                            R24 1
       89 CALL                             R23 1 1
       90 GETUPVAL                         R24 0
       91 GETTABLEKS                       R24 R24 K10 ["useState"]
       93 NEWTABLE                         R25 0 0
       95 CALL                             R24 1 2
       96 GETUPVAL                         R26 0
       97 GETTABLEKS                       R26 R26 K10 ["useState"]
       99 NEWTABLE                         R27 0 0
      101 CALL                             R26 1 2
      102 GETUPVAL                         R28 0
      103 GETTABLEKS                       R28 R28 K10 ["useState"]
      105 LOADB                            R29 0
      106 CALL                             R28 1 2
      107 GETUPVAL                         R30 0
      108 GETTABLEKS                       R30 R30 K10 ["useState"]
      110 LOADB                            R31 0
      111 CALL                             R30 1 2
      112 GETUPVAL                         R32 0
      113 GETTABLEKS                       R32 R32 K10 ["useState"]
      115 LOADK                            R33 K11 [""]
      116 CALL                             R32 1 2
      117 GETUPVAL                         R35 4
      118 GETTABLEKS                       R35 R35 K13 ["areEqual"]
      120 MOVE                             R36 R24
      121 MOVE                             R37 R26
      122 CALL                             R35 2 1
      123 NOT                              R34 R35
      124 GETUPVAL                         R35 0
      125 GETTABLEKS                       R35 R35 K14 ["useCallback"]
      127 NEWCLOSURE                       R36 P1
      128 CAPTURE                          VAL R6
      129 CAPTURE                          VAL R1
      130 CAPTURE                          VAL R10
      131 CAPTURE                          VAL R12
      132 CAPTURE                          VAL R14
      133 CAPTURE                          VAL R16
      134 NEWTABLE                         R37 0 1
      136 MOVE                             R38 R1
      137 SETLIST                          R37 R38 1 [1]
      139 CALL                             R35 2 1
      140 GETUPVAL                         R36 0
      141 GETTABLEKS                       R36 R36 K15 ["useEffect"]
      143 NEWCLOSURE                       R37 P2
      144 CAPTURE                          VAL R23
      145 NEWTABLE                         R38 0 0
      147 CALL                             R36 2 0
      148 GETUPVAL                         R36 0
      149 GETTABLEKS                       R36 R36 K14 ["useCallback"]
      151 NEWCLOSURE                       R37 P3
      152 CAPTURE                          VAL R20
      153 CAPTURE                          VAL R1
      154 CAPTURE                          UPVAL U2
      155 CAPTURE                          UPVAL U4
      156 CAPTURE                          UPVAL U5
      157 CAPTURE                          VAL R23
      158 CAPTURE                          VAL R25
      159 CAPTURE                          VAL R27
      160 CAPTURE                          VAL R8
      161 CAPTURE                          VAL R35
      162 CAPTURE                          VAL R18
      163 NEWTABLE                         R38 0 2
      165 MOVE                             R39 R1
      166 MOVE                             R40 R35
      167 SETLIST                          R38 R39 2 [1]
      169 CALL                             R36 2 1
      170 GETUPVAL                         R37 0
      171 GETTABLEKS                       R37 R37 K15 ["useEffect"]
      173 NEWCLOSURE                       R38 P4
      174 CAPTURE                          VAL R36
      175 NEWTABLE                         R39 0 1
      177 MOVE                             R40 R36
      178 SETLIST                          R39 R40 1 [1]
      180 CALL                             R37 2 0
      181 GETUPVAL                         R37 0
      182 GETTABLEKS                       R37 R37 K14 ["useCallback"]
      184 NEWCLOSURE                       R38 P5
      185 CAPTURE                          VAL R22
      186 CAPTURE                          VAL R1
      187 CAPTURE                          VAL R23
      188 CAPTURE                          VAL R35
      189 NEWTABLE                         R39 0 2
      191 MOVE                             R40 R1
      192 MOVE                             R41 R35
      193 SETLIST                          R39 R40 2 [1]
      195 CALL                             R37 2 1
      196 GETUPVAL                         R38 0
      197 GETTABLEKS                       R38 R38 K14 ["useCallback"]
      199 NEWCLOSURE                       R39 P6
      200 CAPTURE                          VAL R1
      201 CAPTURE                          VAL R35
      202 NEWTABLE                         R40 0 2
      204 MOVE                             R41 R1
      205 MOVE                             R42 R35
      206 SETLIST                          R40 R41 2 [1]
      208 CALL                             R38 2 1
      209 GETUPVAL                         R39 0
      210 GETTABLEKS                       R39 R39 K14 ["useCallback"]
      212 NEWCLOSURE                       R40 P7
      213 CAPTURE                          VAL R1
      214 CAPTURE                          VAL R35
      215 NEWTABLE                         R41 0 2
      217 MOVE                             R42 R1
      218 MOVE                             R43 R35
      219 SETLIST                          R41 R42 2 [1]
      221 CALL                             R39 2 1
      222 GETUPVAL                         R40 0
      223 GETTABLEKS                       R40 R40 K14 ["useCallback"]
      225 NEWCLOSURE                       R41 P8
      226 CAPTURE                          VAL R1
      227 CAPTURE                          VAL R35
      228 NEWTABLE                         R42 0 2
      230 MOVE                             R43 R1
      231 MOVE                             R44 R35
      232 SETLIST                          R42 R43 2 [1]
      234 CALL                             R40 2 1
      235 GETUPVAL                         R41 0
      236 GETTABLEKS                       R41 R41 K14 ["useCallback"]
      238 NEWCLOSURE                       R42 P9
      239 CAPTURE                          VAL R1
      240 CAPTURE                          VAL R35
      241 NEWTABLE                         R43 0 2
      243 MOVE                             R44 R1
      244 MOVE                             R45 R35
      245 SETLIST                          R43 R44 2 [1]
      247 CALL                             R41 2 1
      248 GETUPVAL                         R42 0
      249 GETTABLEKS                       R42 R42 K14 ["useCallback"]
      251 NEWCLOSURE                       R43 P10
      252 CAPTURE                          VAL R31
      253 CAPTURE                          UPVAL U5
      254 CAPTURE                          VAL R3
      255 CAPTURE                          VAL R23
      256 CAPTURE                          VAL R27
      257 CAPTURE                          UPVAL U4
      258 NEWTABLE                         R44 0 1
      260 GETTABLEKS                       R45 R3 K16 ["UploadDirectoryDialogTitle"]
      262 SETLIST                          R44 R45 1 [1]
      264 CALL                             R42 2 1
      265 GETUPVAL                         R43 0
      266 GETTABLEKS                       R43 R43 K14 ["useCallback"]
      268 NEWCLOSURE                       R44 P11
      269 CAPTURE                          VAL R27
      270 CAPTURE                          UPVAL U4
      271 NEWTABLE                         R45 0 0
      273 CALL                             R43 2 1
      274 GETUPVAL                         R44 0
      275 GETTABLEKS                       R44 R44 K14 ["useCallback"]
      277 NEWCLOSURE                       R45 P12
      278 CAPTURE                          VAL R22
      279 CAPTURE                          VAL R1
      280 CAPTURE                          VAL R34
      281 CAPTURE                          UPVAL U4
      282 CAPTURE                          UPVAL U5
      283 CAPTURE                          VAL R26
      284 CAPTURE                          VAL R23
      285 CAPTURE                          VAL R25
      286 CAPTURE                          VAL R29
      287 CAPTURE                          VAL R35
      288 NEWTABLE                         R46 0 4
      290 MOVE                             R47 R1
      291 MOVE                             R48 R35
      292 MOVE                             R49 R34
      293 MOVE                             R50 R26
      294 SETLIST                          R46 R47 4 [1]
      296 CALL                             R44 2 1
      297 GETUPVAL                         R45 0
      298 GETTABLEKS                       R45 R45 K14 ["useCallback"]
      300 NEWCLOSURE                       R46 P13
      301 CAPTURE                          VAL R1
      302 CAPTURE                          VAL R27
      303 CAPTURE                          VAL R24
      304 CAPTURE                          VAL R29
      305 CAPTURE                          VAL R35
      306 NEWTABLE                         R47 0 3
      308 MOVE                             R48 R1
      309 MOVE                             R49 R35
      310 MOVE                             R50 R24
      311 SETLIST                          R47 R48 3 [1]
      313 CALL                             R45 2 1
      314 OR                               R46 R13 R34
      315 GETUPVAL                         R48 2
      316 GETTABLEKS                       R48 R48 K17 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      318 JUMPIFNOT                        R48 ; [+5]
      319 JUMPIFNOT                        R2 ; [+4]
      320 GETUPVAL                         R47 6
      321 GETUPVAL                         R48 7
      322 CALL                             R47 1 1
      323 JUMP                             ; [+1]
      324 LOADNIL                          R47
      325 JUMPIFNOT                        R19 ; [+64]
      326 GETUPVAL                         R48 6
      327 GETUPVAL                         R49 8
      328 DUPTABLE                         R50 K23 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"] = 2}]
      329 GETUPVAL                         R51 9
      330 GETTABLEKS                       R51 R51 K24 ["ScopePermissions"]
      332 GETTABLEKS                       R51 R51 K25 ["LoadError"]
      334 SETTABLEKS                       R51 R50 K20 ["testId"]
      336 DUPTABLE                         R51 K28 [{"Message", "RetryButton"}]
      337 GETUPVAL                         R52 6
      338 GETUPVAL                         R53 10
      339 DUPTABLE                         R54 K32 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["Text"], ["LayoutOrder"] = 1}]
      340 GETTABLEKS                       R55 R3 K25 ["LoadError"]
      342 SETTABLEKS                       R55 R54 K30 ["Text"]
      344 CALL                             R52 2 1
      345 SETTABLEKS                       R52 R51 K26 ["Message"]
      347 GETUPVAL                         R52 6
      348 GETUPVAL                         R53 11
      349 DUPTABLE                         R54 K37 [{["text"], ["size"], ["variant"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      350 GETTABLEKS                       R55 R3 K38 ["Retry"]
      352 SETTABLEKS                       R55 R54 K33 ["text"]
      354 GETUPVAL                         R55 12
      355 GETTABLEKS                       R55 R55 K39 ["Small"]
      357 SETTABLEKS                       R55 R54 K34 ["size"]
      359 GETUPVAL                         R55 13
      360 GETTABLEKS                       R55 R55 K40 ["Standard"]
      362 SETTABLEKS                       R55 R54 K35 ["variant"]
      364 SETTABLEKS                       R36 R54 K36 ["onActivated"]
      366 GETUPVAL                         R55 9
      367 GETTABLEKS                       R55 R55 K24 ["ScopePermissions"]
      369 GETTABLEKS                       R55 R55 K27 ["RetryButton"]
      371 SETTABLEKS                       R55 R54 K20 ["testId"]
      373 CALL                             R52 2 1
      374 SETTABLEKS                       R52 R51 K27 ["RetryButton"]
      376 CALL                             R48 3 1
      377 GETUPVAL                         R49 2
      378 GETTABLEKS                       R49 R49 K17 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      380 JUMPIFNOT                        R49 ; [+8]
      381 GETUPVAL                         R49 14
      382 DUPTABLE                         R50 K42 [{"Notice", "LoadError"}]
      383 SETTABLEKS                       R47 R50 K41 ["Notice"]
      385 SETTABLEKS                       R48 R50 K25 ["LoadError"]
      387 CALL                             R49 1 -1
      388 RETURN                           R49 -1
      389 RETURN                           R48 1
      390 JUMPIF                           R17 ; [+49]
      391 GETUPVAL                         R49 2
      392 GETTABLEKS                       R49 R49 K43 ["FFlagStudioAssistantPermissionsLoadingSpinner"]
      394 JUMPIFNOT                        R49 ; [+17]
      395 GETUPVAL                         R48 6
      396 GETUPVAL                         R49 8
      397 DUPTABLE                         R50 K45 [{["tag"] = "col align-x-center align-y-center size-full", ["LayoutOrder"] = 2}]
      398 DUPTABLE                         R51 K47 [{"Loading"}]
      399 GETUPVAL                         R52 6
      400 GETUPVAL                         R53 15
      401 DUPTABLE                         R54 K48 [{"size"}]
      402 GETUPVAL                         R55 16
      403 GETTABLEKS                       R55 R55 K49 ["Medium"]
      405 SETTABLEKS                       R55 R54 K34 ["size"]
      407 CALL                             R52 2 1
      408 SETTABLEKS                       R52 R51 K46 ["Loading"]
      410 CALL                             R48 3 1
      411 JUMP                             ; [+15]
      412 GETUPVAL                         R48 6
      413 GETUPVAL                         R49 8
      414 DUPTABLE                         R50 K50 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"] = 2}]
      415 DUPTABLE                         R51 K47 [{"Loading"}]
      416 GETUPVAL                         R52 6
      417 GETUPVAL                         R53 10
      418 DUPTABLE                         R54 K52 [{["tag"] = "auto-xy text-body-small text-align-x-left content-muted", ["Text"]}]
      419 GETTABLEKS                       R55 R3 K46 ["Loading"]
      421 SETTABLEKS                       R55 R54 K30 ["Text"]
      423 CALL                             R52 2 1
      424 SETTABLEKS                       R52 R51 K46 ["Loading"]
      426 CALL                             R48 3 1
      427 GETUPVAL                         R49 2
      428 GETTABLEKS                       R49 R49 K17 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      430 JUMPIFNOT                        R49 ; [+8]
      431 GETUPVAL                         R49 14
      432 DUPTABLE                         R50 K53 [{"Notice", "Loading"}]
      433 SETTABLEKS                       R47 R50 K41 ["Notice"]
      435 SETTABLEKS                       R48 R50 K46 ["Loading"]
      437 CALL                             R49 1 -1
      438 RETURN                           R49 -1
      439 RETURN                           R48 1
      440 GETUPVAL                         R49 2
      441 GETTABLEKS                       R49 R49 K54 ["FFlagStudioAssistantPermissionsFilter"]
      443 JUMPIFNOT                        R49 ; [+7]
      444 GETUPVAL                         R48 17
      445 GETTABLEKS                       R48 R48 K55 ["filterPermissions"]
      447 MOVE                             R49 R5
      448 MOVE                             R50 R32
      449 CALL                             R48 2 1
      450 JUMP                             ; [+1]
      451 LOADNIL                          R48
      452 JUMPIFNOTEQKNIL                  R48 ; [+2]
      454 LOADB                            R49 0 +1
      455 LOADB                            R49 1
      456 NEWTABLE                         R50 2 0
      458 GETUPVAL                         R51 2
      459 GETTABLEKS                       R51 R51 K56 ["FFlagStudioAssistantPermissionsFirstCategorySpacing"]
      461 JUMPIFNOT                        R51 ; [+6]
      462 GETUPVAL                         R51 6
      463 GETUPVAL                         R52 18
      464 DUPTABLE                         R53 K58 [{["LayoutOrder"] = 0}]
      465 CALL                             R51 2 1
      466 SETTABLEKS                       R51 R50 K59 ["IntroDivider"]
      468 GETUPVAL                         R51 19
      469 CALL                             R51 0 1
      470 LOADB                            R52 0
      471 MOVE                             R53 R5
      472 LOADNIL                          R54
      473 LOADNIL                          R55
      474 FORGPREP                         R53
      475 GETTABLEKS                       R59 R57 K60 ["key"]
      477 JUMPIFEQKS                       R59 K61 ["connect-to-the-internet"] ; [+2]
      479 LOADB                            R58 0 +1
      480 LOADB                            R58 1
      481 GETUPVAL                         R59 2
      482 GETTABLEKS                       R59 R59 K62 ["FFlagStudioAssistantPermissionsHideNetwork"]
      484 JUMPIFNOT                        R59 ; [+1]
      485 OR                               R52 R52 R58
      486 GETTABLEKS                       R59 R57 K60 ["key"]
      488 GETUPVAL                         R60 6
      489 GETUPVAL                         R61 20
      490 DUPTABLE                         R62 K67 [{"category", "onToggle", "onCategoryValue", "extraContent", "isDisabled", "LayoutOrder"}]
      491 SETTABLEKS                       R57 R62 K63 ["category"]
      493 SETTABLEKS                       R38 R62 K64 ["onToggle"]
      495 SETTABLEKS                       R39 R62 K65 ["onCategoryValue"]
      497 JUMPIFNOT                        R58 ; [+13]
      498 GETUPVAL                         R63 6
      499 GETUPVAL                         R64 21
      500 DUPTABLE                         R65 K71 [{"domains", "onAdd", "onRemove", "isDisabled"}]
      501 SETTABLEKS                       R11 R65 K68 ["domains"]
      503 SETTABLEKS                       R40 R65 K69 ["onAdd"]
      505 SETTABLEKS                       R41 R65 K70 ["onRemove"]
      507 SETTABLEKS                       R2 R65 K4 ["isDisabled"]
      509 CALL                             R63 2 1
      510 JUMP                             ; [+1]
      511 LOADNIL                          R63
      512 SETTABLEKS                       R63 R62 K66 ["extraContent"]
      514 SETTABLEKS                       R2 R62 K4 ["isDisabled"]
      516 MOVE                             R63 R51
      517 CALL                             R63 0 1
      518 SETTABLEKS                       R63 R62 K21 ["LayoutOrder"]
      520 CALL                             R60 2 1
      521 SETTABLE                         R60 R50 R59
      522 LOADK                            R59 K72 ["%*-divider"]
      523 GETTABLEKS                       R61 R57 K60 ["key"]
      525 NAMECALL                         R59 R59 K73 ["format"]
      527 CALL                             R59 2 1
      528 GETUPVAL                         R60 6
      529 GETUPVAL                         R61 18
      530 DUPTABLE                         R62 K74 [{"LayoutOrder"}]
      531 MOVE                             R63 R51
      532 CALL                             R63 0 1
      533 SETTABLEKS                       R63 R62 K21 ["LayoutOrder"]
      535 CALL                             R60 2 1
      536 SETTABLE                         R60 R50 R59
      537 FORGLOOP                         R53 2 ; [-63]
      539 GETUPVAL                         R53 2
      540 GETTABLEKS                       R53 R53 K62 ["FFlagStudioAssistantPermissionsHideNetwork"]
      542 JUMPIFNOT                        R53 ; [+36]
      543 JUMPIF                           R52 ; [+35]
      544 GETUPVAL                         R53 6
      545 GETUPVAL                         R54 8
      546 DUPTABLE                         R55 K76 [{["tag"] = "col size-full-0 auto-y padding-y-medium", ["LayoutOrder"]}]
      547 MOVE                             R56 R51
      548 CALL                             R56 0 1
      549 SETTABLEKS                       R56 R55 K21 ["LayoutOrder"]
      551 DUPTABLE                         R56 K78 [{"Content"}]
      552 GETUPVAL                         R57 6
      553 GETUPVAL                         R58 21
      554 DUPTABLE                         R59 K71 [{"domains", "onAdd", "onRemove", "isDisabled"}]
      555 SETTABLEKS                       R11 R59 K68 ["domains"]
      557 SETTABLEKS                       R40 R59 K69 ["onAdd"]
      559 SETTABLEKS                       R41 R59 K70 ["onRemove"]
      561 SETTABLEKS                       R2 R59 K4 ["isDisabled"]
      563 CALL                             R57 2 1
      564 SETTABLEKS                       R57 R56 K77 ["Content"]
      566 CALL                             R53 3 1
      567 SETTABLEKS                       R53 R50 K79 ["HttpDomains"]
      569 GETUPVAL                         R53 6
      570 GETUPVAL                         R54 18
      571 DUPTABLE                         R55 K74 [{"LayoutOrder"}]
      572 MOVE                             R56 R51
      573 CALL                             R56 0 1
      574 SETTABLEKS                       R56 R55 K21 ["LayoutOrder"]
      576 CALL                             R53 2 1
      577 SETTABLEKS                       R53 R50 K80 ["HttpDomains-divider"]
      579 GETUPVAL                         R53 6
      580 GETUPVAL                         R54 8
      581 DUPTABLE                         R55 K82 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"] = 2}]
      582 DUPTABLE                         R56 K90 [{"Header", "AccessLevel", "Description", "IntroDivider", "CategoryList", "FilteredList", "UploadDirectories", "AgentFileAccess"}]
      583 GETUPVAL                         R57 6
      584 GETUPVAL                         R58 10
      585 DUPTABLE                         R59 K92 [{["tag"] = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
      586 GETTABLEKS                       R60 R3 K83 ["Header"]
      588 SETTABLEKS                       R60 R59 K30 ["Text"]
      590 CALL                             R57 2 1
      591 SETTABLEKS                       R57 R56 K83 ["Header"]
      593 GETUPVAL                         R58 2
      594 GETTABLEKS                       R58 R58 K54 ["FFlagStudioAssistantPermissionsFilter"]
      596 JUMPIFNOT                        R58 ; [+94]
      597 GETUPVAL                         R57 6
      598 GETUPVAL                         R58 8
      599 DUPTABLE                         R59 K94 [{["tag"] = "row wrap align-y-bottom gap-medium size-full-0 auto-y", ["LayoutOrder"] = 2}]
      600 DUPTABLE                         R60 K97 [{"Selector", "Filter"}]
      601 LENGTH                           R62 R7
      602 LOADN                            R63 0
      603 JUMPIFNOTLT                      R63 R62 ; [+15]
      605 GETUPVAL                         R61 6
      606 GETUPVAL                         R62 22
      607 DUPTABLE                         R63 K101 [{["presets"], ["selectedPreset"], ["onSelect"], ["isDisabled"], ["LayoutOrder"] = 1}]
      608 SETTABLEKS                       R7 R63 K98 ["presets"]
      610 SETTABLEKS                       R9 R63 K99 ["selectedPreset"]
      612 SETTABLEKS                       R37 R63 K100 ["onSelect"]
      614 OR                               R64 R21 R2
      615 SETTABLEKS                       R64 R63 K4 ["isDisabled"]
      617 CALL                             R61 2 1
      618 JUMP                             ; [+1]
      619 LOADNIL                          R61
      620 SETTABLEKS                       R61 R60 K95 ["Selector"]
      622 GETUPVAL                         R61 6
      623 GETUPVAL                         R62 8
      624 DUPTABLE                         R63 K104 [{["tag"] = "row grow auto-y", ["Size"], ["LayoutOrder"] = 2}]
      625 GETIMPORT                        R64 K107 [UDim2.fromOffset]
      627 MOVE                             R65 R4
      628 LOADN                            R66 0
      629 CALL                             R64 2 1
      630 SETTABLEKS                       R64 R63 K103 ["Size"]
      632 DUPTABLE                         R64 K109 [{"Input"}]
      633 GETUPVAL                         R66 2
      634 GETTABLEKS                       R66 R66 K110 ["FFlagStudioAssistantPermissionsFilterInput"]
      636 JUMPIFNOT                        R66 ; [+11]
      637 GETUPVAL                         R65 6
      638 GETUPVAL                         R66 23
      639 DUPTABLE                         R67 K113 [{"placeholder", "onQueryChanged"}]
      640 GETTABLEKS                       R68 R3 K114 ["FilterPlaceholder"]
      642 SETTABLEKS                       R68 R67 K111 ["placeholder"]
      644 SETTABLEKS                       R33 R67 K112 ["onQueryChanged"]
      646 CALL                             R65 2 1
      647 JUMP                             ; [+36]
      648 GETUPVAL                         R65 6
      649 GETUPVAL                         R66 24
      650 DUPTABLE                         R67 K120 [{["text"], ["placeholder"], ["onChanged"], ["size"], ["shape"], ["width"], ["hasClearButton"] = True, ["testId"]}]
      651 SETTABLEKS                       R32 R67 K33 ["text"]
      653 GETTABLEKS                       R68 R3 K114 ["FilterPlaceholder"]
      655 SETTABLEKS                       R68 R67 K111 ["placeholder"]
      657 SETTABLEKS                       R33 R67 K115 ["onChanged"]
      659 GETUPVAL                         R68 25
      660 GETTABLEKS                       R68 R68 K39 ["Small"]
      662 SETTABLEKS                       R68 R67 K34 ["size"]
      664 GETUPVAL                         R68 26
      665 GETTABLEKS                       R68 R68 K121 ["Rounded"]
      667 SETTABLEKS                       R68 R67 K116 ["shape"]
      669 GETIMPORT                        R68 K124 [UDim.new]
      671 LOADN                            R69 1
      672 LOADN                            R70 0
      673 CALL                             R68 2 1
      674 SETTABLEKS                       R68 R67 K117 ["width"]
      676 GETUPVAL                         R68 9
      677 GETTABLEKS                       R68 R68 K24 ["ScopePermissions"]
      679 GETTABLEKS                       R68 R68 K125 ["FilterInput"]
      681 SETTABLEKS                       R68 R67 K20 ["testId"]
      683 CALL                             R65 2 1
      684 SETTABLEKS                       R65 R64 K108 ["Input"]
      686 CALL                             R61 3 1
      687 SETTABLEKS                       R61 R60 K96 ["Filter"]
      689 CALL                             R57 3 1
      690 JUMP                             ; [+19]
      691 LENGTH                           R58 R7
      692 LOADN                            R59 0
      693 JUMPIFNOTLT                      R59 R58 ; [+15]
      695 GETUPVAL                         R57 6
      696 GETUPVAL                         R58 22
      697 DUPTABLE                         R59 K126 [{["presets"], ["selectedPreset"], ["onSelect"], ["isDisabled"], ["LayoutOrder"] = 2}]
      698 SETTABLEKS                       R7 R59 K98 ["presets"]
      700 SETTABLEKS                       R9 R59 K99 ["selectedPreset"]
      702 SETTABLEKS                       R37 R59 K100 ["onSelect"]
      704 OR                               R60 R21 R2
      705 SETTABLEKS                       R60 R59 K4 ["isDisabled"]
      707 CALL                             R57 2 1
      708 JUMP                             ; [+1]
      709 LOADNIL                          R57
      710 SETTABLEKS                       R57 R56 K84 ["AccessLevel"]
      712 GETUPVAL                         R57 6
      713 GETUPVAL                         R58 10
      714 DUPTABLE                         R59 K129 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 3}]
      715 GETTABLEKS                       R60 R3 K85 ["Description"]
      717 SETTABLEKS                       R60 R59 K30 ["Text"]
      719 CALL                             R57 2 1
      720 SETTABLEKS                       R57 R56 K85 ["Description"]
      722 GETUPVAL                         R58 2
      723 GETTABLEKS                       R58 R58 K56 ["FFlagStudioAssistantPermissionsFirstCategorySpacing"]
      725 JUMPIFNOT                        R58 ; [+1]
      726 JUMPIFNOT                        R49 ; [+5]
      727 GETUPVAL                         R57 6
      728 GETUPVAL                         R58 18
      729 DUPTABLE                         R59 K131 [{["LayoutOrder"] = 4}]
      730 CALL                             R57 2 1
      731 JUMP                             ; [+1]
      732 LOADNIL                          R57
      733 SETTABLEKS                       R57 R56 K59 ["IntroDivider"]
      735 GETUPVAL                         R57 6
      736 GETUPVAL                         R58 8
      737 DUPTABLE                         R59 K135 [{["tag"] = "col size-full-0 auto-y", ["Visible"], ["LayoutOrder"] = 5}]
      738 NOT                              R60 R49
      739 SETTABLEKS                       R60 R59 K133 ["Visible"]
      741 MOVE                             R60 R50
      742 CALL                             R57 3 1
      743 SETTABLEKS                       R57 R56 K86 ["CategoryList"]
      745 JUMPIFNOT                        R48 ; [+13]
      746 GETUPVAL                         R57 6
      747 GETUPVAL                         R58 27
      748 DUPTABLE                         R59 K138 [{["results"], ["query"], ["onToggle"], ["isDisabled"], ["LayoutOrder"] = 5}]
      749 SETTABLEKS                       R48 R59 K136 ["results"]
      751 SETTABLEKS                       R32 R59 K137 ["query"]
      753 SETTABLEKS                       R38 R59 K64 ["onToggle"]
      755 SETTABLEKS                       R2 R59 K4 ["isDisabled"]
      757 CALL                             R57 2 1
      758 JUMP                             ; [+1]
      759 LOADNIL                          R57
      760 SETTABLEKS                       R57 R56 K87 ["FilteredList"]
      762 JUMPIF                           R49 ; [+4]
      763 GETUPVAL                         R58 2
      764 GETTABLEKS                       R58 R58 K139 ["EngineFeatureVirtualFileSystemAgentGrants"]
      766 JUMPIFNOT                        R58 ; [+2]
      767 LOADNIL                          R57
      768 JUMP                             ; [+14]
      769 GETUPVAL                         R57 6
      770 GETUPVAL                         R58 28
      771 DUPTABLE                         R59 K143 [{["directories"], ["onAdd"], ["onRemove"], ["isAddDisabled"], ["isDisabled"], ["LayoutOrder"] = 6}]
      772 SETTABLEKS                       R26 R59 K140 ["directories"]
      774 SETTABLEKS                       R42 R59 K69 ["onAdd"]
      776 SETTABLEKS                       R43 R59 K70 ["onRemove"]
      778 SETTABLEKS                       R30 R59 K141 ["isAddDisabled"]
      780 SETTABLEKS                       R2 R59 K4 ["isDisabled"]
      782 CALL                             R57 2 1
      783 SETTABLEKS                       R57 R56 K88 ["UploadDirectories"]
      785 GETUPVAL                         R58 2
      786 GETTABLEKS                       R58 R58 K139 ["EngineFeatureVirtualFileSystemAgentGrants"]
      788 JUMPIFNOT                        R58 ; [+5]
      789 GETUPVAL                         R57 6
      790 GETUPVAL                         R58 29
      791 DUPTABLE                         R59 K145 [{["LayoutOrder"] = 7}]
      792 CALL                             R57 2 1
      793 JUMP                             ; [+1]
      794 LOADNIL                          R57
      795 SETTABLEKS                       R57 R56 K89 ["AgentFileAccess"]
      797 CALL                             R53 3 1
      798 GETUPVAL                         R54 6
      799 GETUPVAL                         R55 8
      800 DUPTABLE                         R56 K146 [{["tag"], ["LayoutOrder"] = 3}]
      801 NEWTABLE                         R57 4 0
      803 LOADB                            R58 1
      804 SETTABLEKS                       R58 R57 K147 ["row align-x-right align-y-center gap-small size-full-0 auto-y"]
      806 GETUPVAL                         R58 2
      807 GETTABLEKS                       R58 R58 K17 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      809 SETTABLEKS                       R58 R57 K148 ["padding-y-medium padding-left-xlarge padding-right-xxlarge"]
      811 GETUPVAL                         R59 2
      812 GETTABLEKS                       R59 R59 K17 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      814 NOT                              R58 R59
      815 SETTABLEKS                       R58 R57 K149 ["padding-top-medium"]
      817 SETTABLEKS                       R57 R56 K18 ["tag"]
      819 DUPTABLE                         R57 K153 [{"SaveError", "SaveButton", "CancelButton"}]
      820 JUMPIF                           R15 ; [+1]
      821 JUMPIFNOT                        R28 ; [+23]
      822 GETUPVAL                         R58 6
      823 GETUPVAL                         R59 8
      824 DUPTABLE                         R60 K155 [{["tag"] = "row align-y-center grow size-0-0 auto-y", ["testId"], ["LayoutOrder"] = 0}]
      825 GETUPVAL                         R61 9
      826 GETTABLEKS                       R61 R61 K24 ["ScopePermissions"]
      828 GETTABLEKS                       R61 R61 K150 ["SaveError"]
      830 SETTABLEKS                       R61 R60 K20 ["testId"]
      832 DUPTABLE                         R61 K157 [{"Label"}]
      833 GETUPVAL                         R62 6
      834 GETUPVAL                         R63 10
      835 DUPTABLE                         R64 K159 [{["tag"] = "size-full-0 auto-y text-body-small text-align-x-left content-alert", ["Text"]}]
      836 GETTABLEKS                       R65 R3 K150 ["SaveError"]
      838 SETTABLEKS                       R65 R64 K30 ["Text"]
      840 CALL                             R62 2 1
      841 SETTABLEKS                       R62 R61 K156 ["Label"]
      843 CALL                             R58 3 1
      844 JUMPIF                           R58 ; [+1]
      845 LOADNIL                          R58
      846 SETTABLEKS                       R58 R57 K150 ["SaveError"]
      848 GETUPVAL                         R58 6
      849 GETUPVAL                         R59 11
      850 DUPTABLE                         R60 K160 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 1}]
      851 GETTABLEKS                       R61 R3 K161 ["Save"]
      853 SETTABLEKS                       R61 R60 K33 ["text"]
      855 GETUPVAL                         R62 2
      856 GETTABLEKS                       R62 R62 K162 ["FFlagAssistantSmallerSettingsButtons"]
      858 JUMPIFNOT                        R62 ; [+4]
      859 GETUPVAL                         R61 12
      860 GETTABLEKS                       R61 R61 K163 ["XSmall"]
      862 JUMP                             ; [+3]
      863 GETUPVAL                         R61 12
      864 GETTABLEKS                       R61 R61 K39 ["Small"]
      866 SETTABLEKS                       R61 R60 K34 ["size"]
      868 GETUPVAL                         R61 13
      869 GETTABLEKS                       R61 R61 K164 ["Emphasis"]
      871 SETTABLEKS                       R61 R60 K35 ["variant"]
      873 NOT                              R61 R46
      874 JUMPIF                           R61 ; [+3]
      875 MOVE                             R61 R21
      876 JUMPIF                           R61 ; [+1]
      877 MOVE                             R61 R2
      878 SETTABLEKS                       R61 R60 K4 ["isDisabled"]
      880 SETTABLEKS                       R44 R60 K36 ["onActivated"]
      882 GETUPVAL                         R61 9
      883 GETTABLEKS                       R61 R61 K24 ["ScopePermissions"]
      885 GETTABLEKS                       R61 R61 K151 ["SaveButton"]
      887 SETTABLEKS                       R61 R60 K20 ["testId"]
      889 CALL                             R58 2 1
      890 SETTABLEKS                       R58 R57 K151 ["SaveButton"]
      892 GETUPVAL                         R58 6
      893 GETUPVAL                         R59 11
      894 DUPTABLE                         R60 K165 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      895 GETTABLEKS                       R61 R3 K166 ["Cancel"]
      897 SETTABLEKS                       R61 R60 K33 ["text"]
      899 GETUPVAL                         R62 2
      900 GETTABLEKS                       R62 R62 K162 ["FFlagAssistantSmallerSettingsButtons"]
      902 JUMPIFNOT                        R62 ; [+4]
      903 GETUPVAL                         R61 12
      904 GETTABLEKS                       R61 R61 K163 ["XSmall"]
      906 JUMP                             ; [+3]
      907 GETUPVAL                         R61 12
      908 GETTABLEKS                       R61 R61 K39 ["Small"]
      910 SETTABLEKS                       R61 R60 K34 ["size"]
      912 GETUPVAL                         R61 13
      913 GETTABLEKS                       R61 R61 K40 ["Standard"]
      915 SETTABLEKS                       R61 R60 K35 ["variant"]
      917 NOT                              R61 R46
      918 JUMPIF                           R61 ; [+3]
      919 MOVE                             R61 R21
      920 JUMPIF                           R61 ; [+1]
      921 MOVE                             R61 R2
      922 SETTABLEKS                       R61 R60 K4 ["isDisabled"]
      924 SETTABLEKS                       R45 R60 K36 ["onActivated"]
      926 GETUPVAL                         R61 9
      927 GETTABLEKS                       R61 R61 K24 ["ScopePermissions"]
      929 GETTABLEKS                       R61 R61 K152 ["CancelButton"]
      931 SETTABLEKS                       R61 R60 K20 ["testId"]
      933 CALL                             R58 2 1
      934 SETTABLEKS                       R58 R57 K152 ["CancelButton"]
      936 CALL                             R54 3 1
      937 GETUPVAL                         R55 2
      938 GETTABLEKS                       R55 R55 K17 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      940 JUMPIF                           R55 ; [+17]
      941 GETUPVAL                         R55 6
      942 GETUPVAL                         R56 8
      943 DUPTABLE                         R57 K167 [{["tag"] = "col gap-medium size-full-0 auto-y", ["testId"]}]
      944 GETUPVAL                         R58 9
      945 GETTABLEKS                       R58 R58 K24 ["ScopePermissions"]
      947 GETTABLEKS                       R58 R58 K168 ["Container"]
      949 SETTABLEKS                       R58 R57 K20 ["testId"]
      951 DUPTABLE                         R58 K171 [{"Permissions", "ButtonRow"}]
      952 SETTABLEKS                       R53 R58 K169 ["Permissions"]
      954 SETTABLEKS                       R54 R58 K170 ["ButtonRow"]
      956 CALL                             R55 3 -1
      957 RETURN                           R55 -1
      958 GETUPVAL                         R55 6
      959 GETUPVAL                         R56 8
      960 DUPTABLE                         R57 K173 [{["tag"] = "col size-full-full", ["testId"]}]
      961 GETUPVAL                         R58 9
      962 GETTABLEKS                       R58 R58 K24 ["ScopePermissions"]
      964 GETTABLEKS                       R58 R58 K168 ["Container"]
      966 SETTABLEKS                       R58 R57 K20 ["testId"]
      968 DUPTABLE                         R58 K176 [{"ScrollBody", "FooterDivider", "ButtonRow"}]
      969 GETUPVAL                         R59 6
      970 GETUPVAL                         R60 30
      971 DUPTABLE                         R61 K180 [{["tag"] = "col fill size-full-0 padding-top-xlarge padding-left-xlarge padding-right-xxlarge", ["scroll"], ["layout"], ["testId"], ["LayoutOrder"] = 1}]
      972 GETUPVAL                         R62 31
      973 SETTABLEKS                       R62 R61 K178 ["scroll"]
      975 GETUPVAL                         R62 32
      976 SETTABLEKS                       R62 R61 K179 ["layout"]
      978 GETUPVAL                         R62 9
      979 GETTABLEKS                       R62 R62 K24 ["ScopePermissions"]
      981 GETTABLEKS                       R62 R62 K174 ["ScrollBody"]
      983 SETTABLEKS                       R62 R61 K20 ["testId"]
      985 DUPTABLE                         R62 K182 [{"ContentPadding"}]
      986 GETUPVAL                         R63 6
      987 GETUPVAL                         R64 8
      988 DUPTABLE                         R65 K184 [{["tag"] = "col gap-medium size-full-0 auto-y padding-bottom-medium padding-right-medium"}]
      989 DUPTABLE                         R66 K185 [{"Notice", "Permissions"}]
      990 SETTABLEKS                       R47 R66 K41 ["Notice"]
      992 SETTABLEKS                       R53 R66 K169 ["Permissions"]
      994 CALL                             R63 3 1
      995 SETTABLEKS                       R63 R62 K181 ["ContentPadding"]
      997 CALL                             R59 3 1
      998 SETTABLEKS                       R59 R58 K174 ["ScrollBody"]
     1000 GETUPVAL                         R59 6
     1001 GETUPVAL                         R60 18
     1002 DUPTABLE                         R61 K186 [{["LayoutOrder"] = 2}]
     1003 CALL                             R59 2 1
     1004 SETTABLEKS                       R59 R58 K175 ["FooterDivider"]
     1006 SETTABLEKS                       R54 R58 K170 ["ButtonRow"]
     1008 CALL                             R55 3 -1
     1009 RETURN                           R55 -1

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["isDisabled"]
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
        6 JUMPIFNOT                        R1 ; [+5]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 2
        9 MOVE                             R3 R0
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1
       12 GETUPVAL                         R1 1
       13 GETUPVAL                         R2 3
       14 DUPTABLE                         R3 K4 [{["tag"] = "col gap-medium size-full-0 auto-y"}]
       15 DUPTABLE                         R4 K7 [{"UnpublishedNotice", "Body"}]
       16 GETUPVAL                         R5 1
       17 GETUPVAL                         R6 4
       18 CALL                             R5 1 1
       19 SETTABLEKS                       R5 R4 K5 ["UnpublishedNotice"]
       21 GETUPVAL                         R5 1
       22 GETUPVAL                         R6 3
       23 DUPTABLE                         R7 K11 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"] = 2}]
       24 DUPTABLE                         R8 K13 [{"Content"}]
       25 GETUPVAL                         R9 1
       26 GETUPVAL                         R10 2
       27 MOVE                             R11 R0
       28 CALL                             R9 2 1
       29 SETTABLEKS                       R9 R8 K12 ["Content"]
       31 CALL                             R5 3 1
       32 SETTABLEKS                       R5 R4 K6 ["Body"]
       34 CALL                             R1 3 -1
       35 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["IntegrationManagement"]
       13 GETTABLEKS                       R2 R2 K8 ["AccessLevelSelector"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Components"]
       20 GETTABLEKS                       R3 R3 K7 ["IntegrationManagement"]
       22 GETTABLEKS                       R3 R3 K9 ["AgentFileAccessContent"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Components"]
       29 GETTABLEKS                       R4 R4 K7 ["IntegrationManagement"]
       31 GETTABLEKS                       R4 R4 K10 ["CategoryRow"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Guest"]
       38 GETTABLEKS                       R5 R5 K12 ["Environment"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Components"]
       45 GETTABLEKS                       R6 R6 K7 ["IntegrationManagement"]
       47 GETTABLEKS                       R6 R6 K13 ["ExecutionPermissionsModel"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Components"]
       54 GETTABLEKS                       R7 R7 K7 ["IntegrationManagement"]
       56 GETTABLEKS                       R7 R7 K14 ["FilteredPermissionList"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K15 ["Flags"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K6 ["Components"]
       68 GETTABLEKS                       R9 R9 K7 ["IntegrationManagement"]
       70 GETTABLEKS                       R9 R9 K16 ["HttpDomainsContent"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K6 ["Components"]
       77 GETTABLEKS                       R10 R10 K7 ["IntegrationManagement"]
       79 GETTABLEKS                       R10 R10 K17 ["PermissionFilter"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K6 ["Components"]
       86 GETTABLEKS                       R11 R11 K7 ["IntegrationManagement"]
       88 GETTABLEKS                       R11 R11 K18 ["PermissionFilterInput"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K5 [require]
       93 GETTABLEKS                       R12 R0 K19 ["Util"]
       95 GETTABLEKS                       R12 R12 K20 ["TestIds"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K21 ["Resources"]
      102 GETTABLEKS                       R13 R13 K22 ["Localization"]
      104 GETTABLEKS                       R13 R13 K23 ["Translator"]
      106 CALL                             R12 1 1
      107 GETIMPORT                        R13 K5 [require]
      109 GETTABLEKS                       R14 R0 K19 ["Util"]
      111 GETTABLEKS                       R14 R14 K24 ["UploadDirectories"]
      113 CALL                             R13 1 1
      114 GETIMPORT                        R14 K5 [require]
      116 GETTABLEKS                       R15 R0 K6 ["Components"]
      118 GETTABLEKS                       R15 R15 K7 ["IntegrationManagement"]
      120 GETTABLEKS                       R15 R15 K25 ["UploadDirectoriesContent"]
      122 CALL                             R14 1 1
      123 GETIMPORT                        R15 K5 [require]
      125 GETTABLEKS                       R16 R0 K26 ["Parent"]
      127 GETTABLEKS                       R16 R16 K27 ["Foundation"]
      129 CALL                             R15 1 1
      130 GETIMPORT                        R16 K5 [require]
      132 GETTABLEKS                       R17 R0 K26 ["Parent"]
      134 GETTABLEKS                       R17 R17 K28 ["React"]
      136 CALL                             R16 1 1
      137 GETIMPORT                        R17 K5 [require]
      139 GETTABLEKS                       R18 R0 K26 ["Parent"]
      141 GETTABLEKS                       R18 R18 K29 ["ReactUtils"]
      143 CALL                             R17 1 1
      144 GETTABLEKS                       R18 R15 K30 ["Alert"]
      146 GETTABLEKS                       R19 R15 K31 ["Button"]
      148 GETTABLEKS                       R20 R15 K32 ["Divider"]
      150 GETTABLEKS                       R21 R15 K33 ["Loading"]
      152 GETTABLEKS                       R22 R15 K34 ["ScrollView"]
      154 GETTABLEKS                       R23 R15 K35 ["SearchInput"]
      156 GETTABLEKS                       R24 R15 K36 ["Text"]
      158 GETTABLEKS                       R25 R15 K37 ["View"]
      160 GETTABLEKS                       R26 R15 K38 ["Enums"]
      162 GETTABLEKS                       R26 R26 K39 ["AlertSeverity"]
      164 GETTABLEKS                       R27 R15 K38 ["Enums"]
      166 GETTABLEKS                       R27 R27 K40 ["AlertVariant"]
      168 GETTABLEKS                       R28 R15 K38 ["Enums"]
      170 GETTABLEKS                       R28 R28 K41 ["ButtonSize"]
      172 GETTABLEKS                       R29 R15 K38 ["Enums"]
      174 GETTABLEKS                       R29 R29 K42 ["ButtonVariant"]
      176 GETTABLEKS                       R30 R15 K38 ["Enums"]
      178 GETTABLEKS                       R30 R30 K43 ["IconSize"]
      180 GETTABLEKS                       R31 R15 K38 ["Enums"]
      182 GETTABLEKS                       R31 R31 K44 ["InputSize"]
      184 GETTABLEKS                       R32 R15 K38 ["Enums"]
      186 GETTABLEKS                       R32 R32 K45 ["SearchInputShape"]
      188 GETTABLEKS                       R33 R17 K46 ["createNextOrder"]
      190 GETTABLEKS                       R34 R16 K47 ["createElement"]
      192 DUPTABLE                         R35 K53 [{"CanvasSize", "AutomaticCanvasSize", "ScrollingDirection", "scrollBarVisibility", "VerticalScrollBarInset"}]
      193 GETIMPORT                        R36 K56 [UDim2.fromOffset]
      195 LOADN                            R37 0
      196 LOADN                            R38 0
      197 CALL                             R36 2 1
      198 SETTABLEKS                       R36 R35 K48 ["CanvasSize"]
      200 GETIMPORT                        R36 K60 [Enum.AutomaticSize.Y]
      202 SETTABLEKS                       R36 R35 K49 ["AutomaticCanvasSize"]
      204 GETIMPORT                        R36 K61 [Enum.ScrollingDirection.Y]
      206 SETTABLEKS                       R36 R35 K50 ["ScrollingDirection"]
      208 GETTABLEKS                       R36 R15 K38 ["Enums"]
      210 GETTABLEKS                       R36 R36 K62 ["Visibility"]
      212 GETTABLEKS                       R36 R36 K63 ["Always"]
      214 SETTABLEKS                       R36 R35 K51 ["scrollBarVisibility"]
      216 GETIMPORT                        R36 K65 [Enum.ScrollBarInset.Always]
      218 SETTABLEKS                       R36 R35 K52 ["VerticalScrollBarInset"]
      220 DUPTABLE                         R36 K68 [{"SortOrder", "FillDirection"}]
      221 GETIMPORT                        R37 K70 [Enum.SortOrder.LayoutOrder]
      223 SETTABLEKS                       R37 R36 K66 ["SortOrder"]
      225 GETIMPORT                        R37 K72 [Enum.FillDirection.Vertical]
      227 SETTABLEKS                       R37 R36 K67 ["FillDirection"]
      229 DUPCLOSURE                       R37 K73 [PROTO_0]
      230 CAPTURE                          VAL R34
      231 CAPTURE                          VAL R18
      232 CAPTURE                          VAL R27
      233 CAPTURE                          VAL R26
      234 CAPTURE                          VAL R12
      235 CAPTURE                          VAL R11
      236 DUPCLOSURE                       R38 K74 [PROTO_1]
      237 CAPTURE                          VAL R34
      238 CAPTURE                          VAL R25
      239 DUPCLOSURE                       R39 K75 [PROTO_26]
      240 CAPTURE                          VAL R16
      241 CAPTURE                          VAL R12
      242 CAPTURE                          VAL R7
      243 CAPTURE                          VAL R15
      244 CAPTURE                          VAL R13
      245 CAPTURE                          VAL R4
      246 CAPTURE                          VAL R34
      247 CAPTURE                          VAL R37
      248 CAPTURE                          VAL R25
      249 CAPTURE                          VAL R11
      250 CAPTURE                          VAL R24
      251 CAPTURE                          VAL R19
      252 CAPTURE                          VAL R28
      253 CAPTURE                          VAL R29
      254 CAPTURE                          VAL R38
      255 CAPTURE                          VAL R21
      256 CAPTURE                          VAL R30
      257 CAPTURE                          VAL R9
      258 CAPTURE                          VAL R20
      259 CAPTURE                          VAL R33
      260 CAPTURE                          VAL R3
      261 CAPTURE                          VAL R8
      262 CAPTURE                          VAL R1
      263 CAPTURE                          VAL R10
      264 CAPTURE                          VAL R23
      265 CAPTURE                          VAL R31
      266 CAPTURE                          VAL R32
      267 CAPTURE                          VAL R6
      268 CAPTURE                          VAL R14
      269 CAPTURE                          VAL R2
      270 CAPTURE                          VAL R22
      271 CAPTURE                          VAL R35
      272 CAPTURE                          VAL R36
      273 DUPCLOSURE                       R40 K76 [PROTO_27]
      274 CAPTURE                          VAL R7
      275 CAPTURE                          VAL R34
      276 CAPTURE                          VAL R39
      277 CAPTURE                          VAL R25
      278 CAPTURE                          VAL R37
      279 GETTABLEKS                       R41 R16 K77 ["memo"]
      281 MOVE                             R42 R40
      282 CALL                             R41 1 -1
      283 RETURN                           R41 -1
