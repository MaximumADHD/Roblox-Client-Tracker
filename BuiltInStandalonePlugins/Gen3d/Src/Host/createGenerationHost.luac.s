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
        0 DUPTABLE                         R2 K4 [{[1] = "pending", ["isHidden"] = True}]
        1 RETURN                           R2 1

PROTO_3:
        0 PREPVARARGS                      2
        1 SETTABLEKS                       R1 R0 K0 ["status"]
        3 RETURN                           R0 0

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["isHidden"]
        2 JUMPIFNOT                        R2 ; [+2]
        3 GETUPVAL                         R1 0
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 1
        6 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+13]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["getSessionId"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 JUMPIFNOT                        R2 ; [+7]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K1 ["attachToInstance"]
       11 MOVE                             R3 R0
       12 MOVE                             R4 R1
       13 CALL                             R2 2 -1
       14 RETURN                           R2 -1
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K1 ["attachToInstance"]
       18 MOVE                             R3 R0
       19 MOVE                             R4 R1
       20 CALL                             R2 2 -1
       21 RETURN                           R2 -1

PROTO_8:
        0 PREPVARARGS                      1
        1 GETTABLEKS                       R2 R0 K0 ["isHidden"]
        3 JUMPIFNOT                        R2 ; [+2]
        4 GETUPVAL                         R1 0
        5 JUMP                             ; [+1]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["setStatus"]
        9 MOVE                             R2 R0
       10 GETVARARGS                       R3 -1
       11 CALL                             R1 -1 0
       12 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R3 R0 K0 ["isHidden"]
        2 JUMPIFNOT                        R3 ; [+2]
        3 GETUPVAL                         R2 0
        4 JUMP                             ; [+1]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["setLabelVisible"]
        8 MOVE                             R3 R0
        9 MOVE                             R4 R1
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R2 R0 K0 ["isHidden"]
        2 JUMPIFNOT                        R2 ; [+2]
        3 GETUPVAL                         R1 0
        4 JUMP                             ; [+1]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["destroy"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getGenerationSession"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["loadedModel"]
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K2 ["release"]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_12:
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
       13 JUMPIFNOT                        R1 ; [+13]
       14 GETTABLEKS                       R3 R1 K3 ["isHidden"]
       16 JUMPIFNOT                        R3 ; [+2]
       17 GETUPVAL                         R2 2
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R2 3
       20 GETTABLEKS                       R2 R2 K4 ["destroy"]
       22 MOVE                             R3 R1
       23 CALL                             R2 1 0
       24 GETUPVAL                         R2 1
       25 LOADNIL                          R3
       26 SETTABLE                         R3 R2 R0
       27 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQ                         R2 R1 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 GETUPVAL                         R2 0
        7 LOADNIL                          R3
        8 SETTABLE                         R3 R2 R0
        9 LOADB                            R2 1
       10 RETURN                           R2 1

PROTO_14:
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

PROTO_15:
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

PROTO_16:
        0 GETUPVAL                         R1 1
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 SETUPVAL                         R1 0
        4 GETUPVAL                         R1 2
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 LOADB                            R6 1
        9 GETUPVAL                         R8 0
       10 GETTABLE                         R7 R8 R4
       11 JUMPIFEQKNIL                     R7 ; [+12]
       13 GETUPVAL                         R6 3
       14 GETTABLEKS                       R6 R6 K0 ["getFFlagGen3dExportPermissionCheck"]
       16 CALL                             R6 0 1
       17 JUMPIFNOT                        R6 ; [+6]
       18 GETTABLEKS                       R7 R5 K1 ["status"]
       20 JUMPIFEQKS                       R7 K2 ["failed"] ; [+2]
       22 LOADB                            R6 0 +1
       23 LOADB                            R6 1
       24 GETTABLEKS                       R8 R5 K3 ["isHidden"]
       26 JUMPIFNOT                        R8 ; [+2]
       27 GETUPVAL                         R7 4
       28 JUMP                             ; [+1]
       29 GETUPVAL                         R7 5
       30 GETTABLEKS                       R7 R7 K4 ["setLabelVisible"]
       32 MOVE                             R8 R5
       33 MOVE                             R9 R6
       34 CALL                             R7 2 0
       35 FORGLOOP                         R1 2 ; [-28]
       37 RETURN                           R0 0

PROTO_17:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["string"] ; [+2]
        7 JUMP                             ; [+19]
        8 GETUPVAL                         R3 0
        9 LOADNIL                          R4
       10 SETTABLE                         R4 R3 R0
       11 GETUPVAL                         R4 1
       12 GETTABLE                         R3 R4 R0
       13 JUMPIFNOT                        R3 ; [+13]
       14 GETTABLEKS                       R5 R3 K3 ["isHidden"]
       16 JUMPIFNOT                        R5 ; [+2]
       17 GETUPVAL                         R4 2
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K4 ["destroy"]
       22 MOVE                             R5 R3
       23 CALL                             R4 1 0
       24 GETUPVAL                         R4 1
       25 LOADNIL                          R5
       26 SETTABLE                         R5 R4 R0
       27 DUPTABLE                         R4 K6 [{"autoDestroyOnSuccess"}]
       28 JUMPIFNOTEQKB                    R2 FALSE ; [+2]
       30 LOADB                            R5 0 +1
       31 LOADB                            R5 1
       32 SETTABLEKS                       R5 R4 K5 ["autoDestroyOnSuccess"]
       34 GETUPVAL                         R5 4
       35 JUMPIFNOT                        R5 ; [+14]
       36 GETUPVAL                         R5 4
       37 GETTABLEKS                       R5 R5 K7 ["getSessionId"]
       39 MOVE                             R6 R1
       40 CALL                             R5 1 1
       41 JUMPIFNOT                        R5 ; [+8]
       42 GETUPVAL                         R5 2
       43 GETTABLEKS                       R5 R5 K8 ["attachToInstance"]
       45 MOVE                             R6 R1
       46 MOVE                             R7 R4
       47 CALL                             R5 2 1
       48 MOVE                             R3 R5
       49 JUMP                             ; [+7]
       50 GETUPVAL                         R5 3
       51 GETTABLEKS                       R5 R5 K8 ["attachToInstance"]
       53 MOVE                             R6 R1
       54 MOVE                             R7 R4
       55 CALL                             R5 2 1
       56 MOVE                             R3 R5
       57 LOADB                            R4 1
       58 GETUPVAL                         R6 5
       59 GETTABLE                         R5 R6 R0
       60 JUMPIFEQKNIL                     R5 ; [+12]
       62 GETUPVAL                         R4 6
       63 GETTABLEKS                       R4 R4 K9 ["getFFlagGen3dExportPermissionCheck"]
       65 CALL                             R4 0 1
       66 JUMPIFNOT                        R4 ; [+6]
       67 GETTABLEKS                       R5 R3 K10 ["status"]
       69 JUMPIFEQKS                       R5 K11 ["failed"] ; [+2]
       71 LOADB                            R4 0 +1
       72 LOADB                            R4 1
       73 GETTABLEKS                       R6 R3 K3 ["isHidden"]
       75 JUMPIFNOT                        R6 ; [+2]
       76 GETUPVAL                         R5 2
       77 JUMP                             ; [+1]
       78 GETUPVAL                         R5 3
       79 GETTABLEKS                       R5 R5 K12 ["setLabelVisible"]
       81 MOVE                             R6 R3
       82 MOVE                             R7 R4
       83 CALL                             R5 2 0
       84 GETUPVAL                         R4 1
       85 SETTABLE                         R3 R4 R0
       86 RETURN                           R3 1

PROTO_18:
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

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_20:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 RETURN                           R1 1

PROTO_21:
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

PROTO_22:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["TextureGen"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_23:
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
       23 JUMPIFNOT                        R3 ; [+27]
       24 LOADB                            R3 1
       25 GETUPVAL                         R5 4
       26 GETTABLE                         R4 R5 R1
       27 JUMPIFEQKNIL                     R4 ; [+12]
       29 GETUPVAL                         R3 3
       30 GETTABLEKS                       R3 R3 K7 ["getFFlagGen3dExportPermissionCheck"]
       32 CALL                             R3 0 1
       33 JUMPIFNOT                        R3 ; [+6]
       34 GETTABLEKS                       R4 R0 K8 ["status"]
       36 JUMPIFEQKS                       R4 K1 ["failed"] ; [+2]
       38 LOADB                            R3 0 +1
       39 LOADB                            R3 1
       40 GETTABLEKS                       R5 R0 K9 ["isHidden"]
       42 JUMPIFNOT                        R5 ; [+2]
       43 GETUPVAL                         R4 5
       44 JUMP                             ; [+1]
       45 GETUPVAL                         R4 6
       46 GETTABLEKS                       R4 R4 K10 ["setLabelVisible"]
       48 MOVE                             R5 R0
       49 MOVE                             R6 R3
       50 CALL                             R4 2 0
       51 RETURN                           R0 0

PROTO_24:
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

PROTO_25:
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

PROTO_26:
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

PROTO_27:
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

PROTO_28:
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

PROTO_29:
        0 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+16]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+14]
        4 GETUPVAL                         R0 2
        5 JUMPIFNOT                        R0 ; [+12]
        6 GETUPVAL                         R0 2
        7 LOADK                            R2 K0 ["PVInstance"]
        8 NAMECALL                         R0 R0 K1 ["IsA"]
       10 CALL                             R0 2 1
       11 JUMPIFNOT                        R0 ; [+6]
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K2 ["moveBox"]
       15 GETUPVAL                         R1 1
       16 GETUPVAL                         R2 2
       17 CALL                             R0 2 0
       18 NEWTABLE                         R0 0 2
       20 GETUPVAL                         R3 2
       21 GETUPVAL                         R4 3
       22 SETLIST                          R0 R3 2 [1]
       24 LOADNIL                          R1
       25 LOADNIL                          R2
       26 FORGPREP                         R0
       27 JUMPIFNOT                        R4 ; [+5]
       28 GETUPVAL                         R5 4
       29 GETTABLEKS                       R5 R5 K3 ["release"]
       31 MOVE                             R6 R4
       32 CALL                             R5 1 0
       33 FORGLOOP                         R0 2 ; [-7]
       35 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["getGenerationSession"]
        4 MOVE                             R4 R1
        5 CALL                             R3 1 1
        6 GETTABLEKS                       R4 R3 K1 ["loadedModel"]
        8 GETTABLEKS                       R5 R3 K2 ["replacedInstance"]
       10 JUMPIFNOT                        R2 ; [+6]
       11 JUMPIFNOT                        R4 ; [+5]
       12 GETTABLEKS                       R6 R2 K3 ["getSessionId"]
       14 MOVE                             R7 R4
       15 CALL                             R6 1 1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R6
       18 JUMPIFNOT                        R2 ; [+6]
       19 JUMPIFNOT                        R6 ; [+5]
       20 GETTABLEKS                       R7 R2 K4 ["holdBox"]
       22 MOVE                             R8 R6
       23 CALL                             R7 1 1
       24 JUMP                             ; [+1]
       25 DUPCLOSURE                       R7 K5 [PROTO_29]
       26 GETUPVAL                         R8 2
       27 MOVE                             R9 R0
       28 MOVE                             R10 R1
       29 CALL                             R8 2 1
       30 JUMPIFNOT                        R8 ; [+15]
       31 GETUPVAL                         R9 3
       32 NEWCLOSURE                       R10 P1
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R6
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R4
       37 CAPTURE                          UPVAL U4
       38 CALL                             R9 1 0
       39 JUMPIFNOT                        R2 ; [+8]
       40 JUMPIFNOT                        R6 ; [+7]
       41 GETTABLEKS                       R9 R2 K6 ["refreshBox"]
       43 MOVE                             R10 R6
       44 CALL                             R9 1 0
       45 JUMP                             ; [+2]
       46 GETUPVAL                         R9 5
       47 SETTABLE                         R1 R9 R0
       48 GETIMPORT                        R9 K9 [task.defer]
       50 MOVE                             R10 R7
       51 CALL                             R9 1 0
       52 RETURN                           R8 1

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["getGenerationSession"]
        4 MOVE                             R2 R0
        5 CALL                             R1 1 1
        6 GETTABLEKS                       R1 R1 K1 ["loadedModel"]
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K2 ["release"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 2
        3 GETTABLE                         R3 R4 R1
        4 JUMPIFEQ                         R3 R2 ; [+3]
        6 LOADB                            R0 0
        7 JUMP                             ; [+4]
        8 GETUPVAL                         R3 2
        9 LOADNIL                          R4
       10 SETTABLE                         R4 R3 R1
       11 LOADB                            R0 1
       12 JUMPIF                           R0 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 3
       15 GETUPVAL                         R1 0
       16 GETUPVAL                         R2 1
       17 CALL                             R0 2 1
       18 JUMPIFNOT                        R0 ; [+34]
       19 GETUPVAL                         R0 4
       20 NEWCLOSURE                       R1 P0
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          UPVAL U6
       24 CALL                             R0 1 0
       25 GETUPVAL                         R0 0
       26 FASTCALL1                        TYPEOF R0 ; [+3]
       27 MOVE                             R2 R0
       28 GETIMPORT                        R1 K1 [typeof]
       30 CALL                             R1 1 1
       31 JUMPIFEQKS                       R1 K2 ["string"] ; [+2]
       33 RETURN                           R0 0
       34 GETUPVAL                         R1 2
       35 LOADNIL                          R2
       36 SETTABLE                         R2 R1 R0
       37 GETUPVAL                         R2 7
       38 GETTABLE                         R1 R2 R0
       39 JUMPIFNOT                        R1 ; [+13]
       40 GETTABLEKS                       R3 R1 K3 ["isHidden"]
       42 JUMPIFNOT                        R3 ; [+2]
       43 GETUPVAL                         R2 8
       44 JUMP                             ; [+1]
       45 GETUPVAL                         R2 9
       46 GETTABLEKS                       R2 R2 K4 ["destroy"]
       48 MOVE                             R3 R1
       49 CALL                             R2 1 0
       50 GETUPVAL                         R2 7
       51 LOADNIL                          R3
       52 SETTABLE                         R3 R2 R0
       53 RETURN                           R0 0

PROTO_34:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 GETUPVAL                         R4 8
       12 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       14 MOVE                             R5 R2
       15 GETIMPORT                        R3 K2 [table.insert]
       17 CALL                             R3 2 0
       18 GETUPVAL                         R3 9
       19 JUMPIFNOT                        R3 ; [+1]
       20 RETURN                           R0 0
       21 LOADB                            R3 1
       22 SETUPVAL                         R3 9
       23 GETIMPORT                        R3 K5 [task.spawn]
       25 NEWCLOSURE                       R4 P1
       26 CAPTURE                          UPVAL U8
       27 CAPTURE                          UPVAL U9
       28 CALL                             R3 1 0
       29 RETURN                           R0 0

PROTO_35:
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

PROTO_36:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{[1] = "png"}]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_37:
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

PROTO_38:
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

PROTO_39:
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

PROTO_40:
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

PROTO_41:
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

PROTO_42:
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

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["TextureGenerationStarted"]
        4 LOADNIL                          R4
        5 DUPTABLE                         R5 K3 [{"requestId", "textureGenerationId"}]
        6 GETUPVAL                         R6 2
        7 SETTABLEKS                       R6 R5 K1 ["requestId"]
        9 SETTABLEKS                       R0 R5 K2 ["textureGenerationId"]
       11 NAMECALL                         R1 R1 K4 ["FireGuest"]
       13 CALL                             R1 4 0
       14 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R0 R0 K1 ["generateTextureAsync"]
        5 DUPTABLE                         R1 K18 [{"requestId", "textPrompt", "hintImage", "hintImageContentType", "texturePreviewReference", "selectedUniqueId", "model", "cameraExtrinsic", "cameraIntrinsic", "cachedExport", "cachedAssetId", "cachedAssetScale", "autoSelectView", "keepExistingUv", "textureGenerationId", "telemetryContext"}]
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
       51 GETTABLEKS                       R2 R2 K19 ["assetId"]
       53 JUMP                             ; [+1]
       54 LOADNIL                          R2
       55 SETTABLEKS                       R2 R1 K12 ["cachedAssetId"]
       57 GETUPVAL                         R3 6
       58 JUMPIFNOT                        R3 ; [+4]
       59 GETUPVAL                         R2 6
       60 GETTABLEKS                       R2 R2 K20 ["scale"]
       62 JUMP                             ; [+1]
       63 LOADNIL                          R2
       64 SETTABLEKS                       R2 R1 K13 ["cachedAssetScale"]
       66 GETUPVAL                         R2 3
       67 GETTABLEKS                       R2 R2 K14 ["autoSelectView"]
       69 SETTABLEKS                       R2 R1 K14 ["autoSelectView"]
       71 GETUPVAL                         R2 3
       72 GETTABLEKS                       R2 R2 K15 ["keepExistingUv"]
       74 SETTABLEKS                       R2 R1 K15 ["keepExistingUv"]
       76 GETUPVAL                         R2 3
       77 GETTABLEKS                       R2 R2 K16 ["textureGenerationId"]
       79 SETTABLEKS                       R2 R1 K16 ["textureGenerationId"]
       81 DUPTABLE                         R2 K24 [{["surface"], ["isManualRun"] = True}]
       82 GETUPVAL                         R3 0
       83 GETTABLEKS                       R3 R3 K25 ["Gen3dTypes"]
       85 GETTABLEKS                       R3 R3 K26 ["Enums"]
       87 GETTABLEKS                       R3 R3 K27 ["TextureGenSurface"]
       89 GETTABLEKS                       R3 R3 K28 ["Gen3dPanel"]
       91 SETTABLEKS                       R3 R2 K21 ["surface"]
       93 SETTABLEKS                       R2 R1 K17 ["telemetryContext"]
       95 GETUPVAL                         R2 7
       96 GETUPVAL                         R3 8
       97 DUPTABLE                         R4 K30 [{"onStarted"}]
       98 NEWCLOSURE                       R5 P0
       99 CAPTURE                          UPVAL U9
      100 CAPTURE                          UPVAL U10
      101 CAPTURE                          UPVAL U1
      102 SETTABLEKS                       R5 R4 K29 ["onStarted"]
      104 CALL                             R0 4 0
      105 RETURN                           R0 0

PROTO_45:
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
       10 CAPTURE                          UPVAL U9
       11 CAPTURE                          UPVAL U10
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R0 K1 [pcall]
       15 CALL                             R0 1 2
       16 JUMPIF                           R0 ; [+21]
       17 GETUPVAL                         R3 11
       18 GETUPVAL                         R4 4
       19 GETTABLE                         R2 R3 R4
       20 JUMPIFNOT                        R2 ; [+9]
       21 GETUPVAL                         R3 12
       22 MOVE                             R4 R2
       23 GETUPVAL                         R5 4
       24 FASTCALL1                        TOSTRING R1 ; [+3]
       25 MOVE                             R7 R1
       26 GETIMPORT                        R6 K3 [tostring]
       28 CALL                             R6 1 1
       29 CALL                             R3 3 0
       30 GETUPVAL                         R3 13
       31 GETUPVAL                         R4 1
       32 LOADNIL                          R5
       33 SETTABLE                         R5 R3 R4
       34 GETUPVAL                         R3 14
       35 GETUPVAL                         R4 1
       36 LOADNIL                          R5
       37 SETTABLE                         R5 R3 R4
       38 GETUPVAL                         R2 9
       39 GETUPVAL                         R4 10
       40 GETTABLEKS                       R4 R4 K4 ["TextureGenerationComplete"]
       42 LOADNIL                          R5
       43 DUPTABLE                         R6 K8 [{"requestId", "ok", "errorMessage"}]
       44 GETUPVAL                         R7 1
       45 SETTABLEKS                       R7 R6 K5 ["requestId"]
       47 SETTABLEKS                       R0 R6 K6 ["ok"]
       49 JUMPIFNOT                        R0 ; [+2]
       50 LOADNIL                          R7
       51 JUMP                             ; [+5]
       52 FASTCALL1                        TOSTRING R1 ; [+3]
       53 MOVE                             R8 R1
       54 GETIMPORT                        R7 K3 [tostring]
       56 CALL                             R7 1 1
       57 SETTABLEKS                       R7 R6 K7 ["errorMessage"]
       59 NAMECALL                         R2 R2 K9 ["FireGuest"]
       61 CALL                             R2 4 0
       62 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R5 0
        1 SETTABLE                         R1 R5 R0
        2 GETUPVAL                         R5 1
        3 SETTABLE                         R2 R5 R0
        4 GETUPVAL                         R6 2
        5 GETTABLE                         R5 R6 R1
        6 JUMPIFEQKNIL                     R5 ; [+18]
        8 GETUPVAL                         R6 3
        9 LOADK                            R7 K0 ["TextureGen"]
       10 LOADK                            R8 K1 ["ViewportRetexturing"]
       11 CALL                             R6 2 1
       12 GETUPVAL                         R7 4
       13 GETTABLEKS                       R7 R7 K2 ["setStatus"]
       15 MOVE                             R8 R5
       16 LOADK                            R9 K3 ["running"]
       17 MOVE                             R10 R6
       18 DUPTABLE                         R11 K7 [{["onActivated"], ["shimmer"] = True}]
       19 NEWCLOSURE                       R12 P0
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R12 R11 K4 ["onActivated"]
       24 CALL                             R7 4 0
       25 GETTABLEKS                       R6 R2 K8 ["prompt"]
       27 GETUPVAL                         R7 6
       28 GETTABLEKS                       R7 R7 K9 ["getFStringTextureGenTexturePromptTemplate"]
       30 CALL                             R7 0 1
       31 GETUPVAL                         R9 6
       32 GETTABLEKS                       R9 R9 K10 ["getFFlagTextureGenTexturePromptTemplateEnabled"]
       34 CALL                             R9 0 1
       35 JUMPIFNOT                        R9 ; [+8]
       36 JUMPIFEQKS                       R7 K11 [""] ; [+7]
       38 GETIMPORT                        R8 K14 [string.format]
       40 MOVE                             R9 R7
       41 MOVE                             R10 R6
       42 CALL                             R8 2 1
       43 JUMP                             ; [+1]
       44 MOVE                             R8 R6
       45 GETIMPORT                        R9 K17 [task.spawn]
       47 NEWCLOSURE                       R10 P1
       48 CAPTURE                          UPVAL U7
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R8
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R1
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R4
       55 CAPTURE                          UPVAL U8
       56 CAPTURE                          UPVAL U9
       57 CAPTURE                          UPVAL U10
       58 CAPTURE                          UPVAL U11
       59 CAPTURE                          UPVAL U2
       60 CAPTURE                          UPVAL U12
       61 CAPTURE                          UPVAL U0
       62 CAPTURE                          UPVAL U1
       63 CALL                             R9 1 0
       64 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 2
        3 GETTABLE                         R3 R4 R1
        4 JUMPIFEQ                         R3 R2 ; [+3]
        6 LOADB                            R0 0
        7 JUMP                             ; [+4]
        8 GETUPVAL                         R3 2
        9 LOADNIL                          R4
       10 SETTABLE                         R4 R3 R1
       11 LOADB                            R0 1
       12 JUMPIF                           R0 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 3
       15 GETUPVAL                         R1 0
       16 LOADNIL                          R2
       17 SETTABLE                         R2 R0 R1
       18 GETUPVAL                         R0 4
       19 JUMPIFNOT                        R0 ; [+7]
       20 GETUPVAL                         R0 5
       21 GETUPVAL                         R1 0
       22 GETUPVAL                         R2 1
       23 CALL                             R0 2 1
       24 JUMPIF                           R0 ; [+22]
       25 RETURN                           R0 0
       26 JUMP                             ; [+20]
       27 GETUPVAL                         R0 1
       28 GETUPVAL                         R1 6
       29 GETTABLEKS                       R1 R1 K0 ["getGenerationSession"]
       31 MOVE                             R2 R0
       32 CALL                             R1 1 1
       33 GETTABLEKS                       R1 R1 K1 ["loadedModel"]
       35 JUMPIFNOT                        R1 ; [+5]
       36 GETUPVAL                         R2 7
       37 GETTABLEKS                       R2 R2 K2 ["release"]
       39 MOVE                             R3 R1
       40 CALL                             R2 1 0
       41 GETUPVAL                         R0 8
       42 GETUPVAL                         R1 0
       43 GETUPVAL                         R2 1
       44 CALL                             R0 2 1
       45 JUMPIF                           R0 ; [+1]
       46 RETURN                           R0 0
       47 GETUPVAL                         R0 9
       48 GETTABLEKS                       R0 R0 K3 ["instances"]
       50 GETTABLEKS                       R0 R0 K4 ["getInstanceFromUniqueId"]
       52 GETUPVAL                         R1 0
       53 CALL                             R0 1 1
       54 JUMPIFEQKNIL                     R0 ; [+6]
       56 LOADK                            R3 K5 ["PVInstance"]
       57 NAMECALL                         R1 R0 K6 ["IsA"]
       59 CALL                             R1 2 1
       60 JUMPIF                           R1 ; [+29]
       61 GETUPVAL                         R1 0
       62 FASTCALL1                        TYPEOF R1 ; [+3]
       63 MOVE                             R3 R1
       64 GETIMPORT                        R2 K8 [typeof]
       66 CALL                             R2 1 1
       67 JUMPIFEQKS                       R2 K9 ["string"] ; [+2]
       69 RETURN                           R0 0
       70 GETUPVAL                         R2 2
       71 LOADNIL                          R3
       72 SETTABLE                         R3 R2 R1
       73 GETUPVAL                         R3 10
       74 GETTABLE                         R2 R3 R1
       75 JUMPIFNOT                        R2 ; [+13]
       76 GETTABLEKS                       R4 R2 K10 ["isHidden"]
       78 JUMPIFNOT                        R4 ; [+2]
       79 GETUPVAL                         R3 11
       80 JUMP                             ; [+1]
       81 GETUPVAL                         R3 12
       82 GETTABLEKS                       R3 R3 K11 ["destroy"]
       84 MOVE                             R4 R2
       85 CALL                             R3 1 0
       86 GETUPVAL                         R3 10
       87 LOADNIL                          R4
       88 SETTABLE                         R4 R3 R1
       89 RETURN                           R0 0
       90 GETUPVAL                         R1 13
       91 LOADB                            R3 0
       92 NAMECALL                         R1 R1 K12 ["GenerateGUID"]
       94 CALL                             R1 2 1
       95 GETIMPORT                        R2 K15 [table.clone]
       97 GETUPVAL                         R3 14
       98 CALL                             R2 1 1
       99 GETUPVAL                         R3 15
      100 GETTABLEKS                       R3 R3 K16 ["Constants"]
      102 GETTABLEKS                       R3 R3 K17 ["Enums"]
      104 GETTABLEKS                       R3 R3 K18 ["TextureGenModel"]
      106 GETTABLEKS                       R3 R3 K19 ["RbxTexture2"]
      108 SETTABLEKS                       R3 R2 K20 ["model"]
      110 GETUPVAL                         R3 16
      111 GETUPVAL                         R4 0
      112 MOVE                             R5 R0
      113 CALL                             R3 2 0
      114 GETUPVAL                         R3 17
      115 GETUPVAL                         R5 18
      116 GETTABLEKS                       R5 R5 K21 ["TextureUpgradeStarted"]
      118 LOADNIL                          R6
      119 DUPTABLE                         R7 K24 [{"requestId", "selectedUniqueId"}]
      120 SETTABLEKS                       R1 R7 K22 ["requestId"]
      122 GETUPVAL                         R8 0
      123 SETTABLEKS                       R8 R7 K23 ["selectedUniqueId"]
      125 NAMECALL                         R3 R3 K25 ["FireGuest"]
      127 CALL                             R3 4 0
      128 GETUPVAL                         R3 19
      129 MOVE                             R4 R1
      130 GETUPVAL                         R5 0
      131 MOVE                             R6 R2
      132 LOADNIL                          R7
      133 LOADNIL                          R8
      134 CALL                             R3 5 0
      135 RETURN                           R0 0

PROTO_48:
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
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          VAL R2
       16 CAPTURE                          UPVAL U12
       17 CAPTURE                          UPVAL U13
       18 CAPTURE                          UPVAL U14
       19 CAPTURE                          UPVAL U15
       20 CAPTURE                          UPVAL U16
       21 GETUPVAL                         R5 17
       22 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       24 MOVE                             R6 R3
       25 GETIMPORT                        R4 K2 [table.insert]
       27 CALL                             R4 2 0
       28 GETUPVAL                         R4 18
       29 JUMPIFNOT                        R4 ; [+1]
       30 RETURN                           R0 0
       31 LOADB                            R4 1
       32 SETUPVAL                         R4 18
       33 GETIMPORT                        R4 K5 [task.spawn]
       35 NEWCLOSURE                       R5 P1
       36 CAPTURE                          UPVAL U17
       37 CAPTURE                          UPVAL U18
       38 CALL                             R4 1 0
       39 RETURN                           R0 0

PROTO_49:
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

PROTO_50:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+25]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+17]
       15 GETTABLEKS                       R3 R1 K5 ["selectedUniqueId"]
       17 FASTCALL1                        TYPEOF R3 ; [+2]
       18 GETIMPORT                        R2 K1 [typeof]
       20 CALL                             R2 1 1
       21 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+9]
       23 GETTABLEKS                       R3 R1 K6 ["textureGenerationId"]
       25 FASTCALL1                        TYPEOF R3 ; [+2]
       26 GETIMPORT                        R2 K1 [typeof]
       28 CALL                             R2 1 1
       29 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       31 RETURN                           R0 0
       32 GETTABLEKS                       R2 R1 K3 ["requestId"]
       34 GETTABLEKS                       R3 R1 K5 ["selectedUniqueId"]
       36 GETUPVAL                         R4 0
       37 GETTABLEKS                       R4 R4 K7 ["instances"]
       39 GETTABLEKS                       R4 R4 K8 ["getInstanceFromUniqueId"]
       41 MOVE                             R5 R3
       42 CALL                             R4 1 1
       43 JUMPIFEQKNIL                     R4 ; [+6]
       45 LOADK                            R7 K9 ["PVInstance"]
       46 NAMECALL                         R5 R4 K10 ["IsA"]
       48 CALL                             R5 2 1
       49 JUMPIF                           R5 ; [+18]
       50 GETUPVAL                         R5 1
       51 GETUPVAL                         R7 2
       52 GETTABLEKS                       R7 R7 K11 ["TextureGenerationComplete"]
       54 LOADNIL                          R8
       55 DUPTABLE                         R9 K15 [{["requestId"], ["ok"] = False, ["errorMessage"]}]
       56 SETTABLEKS                       R2 R9 K3 ["requestId"]
       58 GETUPVAL                         R10 3
       59 LOADK                            R11 K16 ["Common"]
       60 LOADK                            R12 K17 ["UnknownError"]
       61 CALL                             R10 2 1
       62 SETTABLEKS                       R10 R9 K14 ["errorMessage"]
       64 NAMECALL                         R5 R5 K18 ["FireGuest"]
       66 CALL                             R5 4 0
       67 RETURN                           R0 0
       68 GETUPVAL                         R5 4
       69 MOVE                             R6 R3
       70 MOVE                             R7 R4
       71 CALL                             R5 2 0
       72 GETTABLEKS                       R5 R1 K19 ["texturePreviewReference"]
       74 FASTCALL1                        TYPEOF R5 ; [+3]
       75 MOVE                             R8 R5
       76 GETIMPORT                        R7 K1 [typeof]
       78 CALL                             R7 1 1
       79 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+27]
       81 GETTABLEKS                       R8 R5 K20 ["texturePreviewId"]
       83 FASTCALL1                        TYPEOF R8 ; [+2]
       84 GETIMPORT                        R7 K1 [typeof]
       86 CALL                             R7 1 1
       87 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+19]
       89 GETTABLEKS                       R8 R5 K21 ["imageIndex"]
       91 FASTCALL1                        TYPEOF R8 ; [+2]
       92 GETIMPORT                        R7 K1 [typeof]
       94 CALL                             R7 1 1
       95 JUMPIFNOTEQKS                    R7 K22 ["number"] ; [+11]
       97 DUPTABLE                         R6 K23 [{"texturePreviewId", "imageIndex"}]
       98 GETTABLEKS                       R7 R5 K20 ["texturePreviewId"]
      100 SETTABLEKS                       R7 R6 K20 ["texturePreviewId"]
      102 GETTABLEKS                       R7 R5 K21 ["imageIndex"]
      104 SETTABLEKS                       R7 R6 K21 ["imageIndex"]
      106 JUMP                             ; [+1]
      107 LOADNIL                          R6
      108 GETUPVAL                         R7 5
      109 MOVE                             R8 R2
      110 MOVE                             R9 R3
      111 DUPTABLE                         R10 K28 [{"prompt", "textureGenerationId", "texturePreviewReference", "model", "autoSelectView", "keepExistingUv"}]
      112 GETTABLEKS                       R13 R1 K24 ["prompt"]
      114 FASTCALL1                        TYPEOF R13 ; [+2]
      115 GETIMPORT                        R12 K1 [typeof]
      117 CALL                             R12 1 1
      118 JUMPIFNOTEQKS                    R12 K4 ["string"] ; [+4]
      120 GETTABLEKS                       R11 R1 K24 ["prompt"]
      122 JUMP                             ; [+1]
      123 LOADK                            R11 K29 [""]
      124 SETTABLEKS                       R11 R10 K24 ["prompt"]
      126 GETTABLEKS                       R11 R1 K6 ["textureGenerationId"]
      128 SETTABLEKS                       R11 R10 K6 ["textureGenerationId"]
      130 SETTABLEKS                       R6 R10 K19 ["texturePreviewReference"]
      132 GETTABLEKS                       R13 R1 K25 ["model"]
      134 FASTCALL1                        TYPEOF R13 ; [+2]
      135 GETIMPORT                        R12 K1 [typeof]
      137 CALL                             R12 1 1
      138 JUMPIFNOTEQKS                    R12 K4 ["string"] ; [+4]
      140 GETTABLEKS                       R11 R1 K25 ["model"]
      142 JUMP                             ; [+1]
      143 LOADNIL                          R11
      144 SETTABLEKS                       R11 R10 K25 ["model"]
      146 GETTABLEKS                       R13 R1 K26 ["autoSelectView"]
      148 FASTCALL1                        TYPEOF R13 ; [+2]
      149 GETIMPORT                        R12 K1 [typeof]
      151 CALL                             R12 1 1
      152 JUMPIFNOTEQKS                    R12 K30 ["boolean"] ; [+4]
      154 GETTABLEKS                       R11 R1 K26 ["autoSelectView"]
      156 JUMP                             ; [+1]
      157 LOADNIL                          R11
      158 SETTABLEKS                       R11 R10 K26 ["autoSelectView"]
      160 GETTABLEKS                       R13 R1 K27 ["keepExistingUv"]
      162 FASTCALL1                        TYPEOF R13 ; [+2]
      163 GETIMPORT                        R12 K1 [typeof]
      165 CALL                             R12 1 1
      166 JUMPIFNOTEQKS                    R12 K30 ["boolean"] ; [+4]
      168 GETTABLEKS                       R11 R1 K27 ["keepExistingUv"]
      170 JUMP                             ; [+1]
      171 LOADNIL                          R11
      172 SETTABLEKS                       R11 R10 K27 ["keepExistingUv"]
      174 LOADNIL                          R11
      175 LOADNIL                          R12
      176 CALL                             R7 5 0
      177 RETURN                           R0 0

PROTO_51:
        0 RETURN                           R0 0

PROTO_52:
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

PROTO_53:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["keep"]
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 0
        8 GETUPVAL                         R0 3
        9 JUMPIFNOT                        R0 ; [+8]
       10 GETUPVAL                         R0 4
       11 JUMPIFNOT                        R0 ; [+6]
       12 GETUPVAL                         R0 3
       13 GETTABLEKS                       R0 R0 K1 ["moveBox"]
       15 GETUPVAL                         R1 4
       16 GETUPVAL                         R2 2
       17 CALL                             R0 2 0
       18 RETURN                           R0 0

PROTO_54:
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
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          UPVAL U12
       16 CAPTURE                          UPVAL U13
       17 CAPTURE                          UPVAL U14
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U15
       20 CAPTURE                          UPVAL U16
       21 CAPTURE                          UPVAL U17
       22 CAPTURE                          UPVAL U18
       23 CAPTURE                          UPVAL U19
       24 GETUPVAL                         R5 20
       25 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       27 MOVE                             R6 R3
       28 GETIMPORT                        R4 K2 [table.insert]
       30 CALL                             R4 2 0
       31 GETUPVAL                         R4 21
       32 JUMPIFNOT                        R4 ; [+1]
       33 RETURN                           R0 0
       34 LOADB                            R4 1
       35 SETUPVAL                         R4 21
       36 GETIMPORT                        R4 K5 [task.spawn]
       38 NEWCLOSURE                       R5 P1
       39 CAPTURE                          UPVAL U20
       40 CAPTURE                          UPVAL U21
       41 CALL                             R4 1 0
       42 RETURN                           R0 0

PROTO_55:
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
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 GETUPVAL                         R4 10
       14 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       16 MOVE                             R5 R2
       17 GETIMPORT                        R3 K2 [table.insert]
       19 CALL                             R3 2 0
       20 GETUPVAL                         R3 11
       21 JUMPIFNOT                        R3 ; [+1]
       22 RETURN                           R0 0
       23 LOADB                            R3 1
       24 SETUPVAL                         R3 11
       25 GETIMPORT                        R3 K5 [task.spawn]
       27 NEWCLOSURE                       R4 P1
       28 CAPTURE                          UPVAL U10
       29 CAPTURE                          UPVAL U11
       30 CALL                             R3 1 0
       31 RETURN                           R0 0

PROTO_56:
        0 GETTABLEKS                       R1 R0 K0 ["requestId"]
        2 GETUPVAL                         R3 0
        3 GETTABLE                         R2 R3 R1
        4 GETUPVAL                         R3 0
        5 LOADNIL                          R4
        6 SETTABLE                         R4 R3 R1
        7 GETUPVAL                         R4 1
        8 GETTABLE                         R3 R4 R1
        9 JUMPIFNOT                        R3 ; [+8]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K1 ["instances"]
       13 GETTABLEKS                       R4 R4 K2 ["getInstanceFromUniqueId"]
       15 MOVE                             R5 R3
       16 CALL                             R4 1 1
       17 JUMP                             ; [+1]
       18 LOADNIL                          R4
       19 GETUPVAL                         R6 3
       20 JUMPIFNOT                        R6 ; [+7]
       21 JUMPIFNOT                        R4 ; [+6]
       22 GETUPVAL                         R5 3
       23 GETTABLEKS                       R5 R5 K3 ["getSessionId"]
       25 MOVE                             R6 R4
       26 CALL                             R5 1 1
       27 JUMP                             ; [+1]
       28 LOADNIL                          R5
       29 GETUPVAL                         R7 3
       30 JUMPIFNOT                        R7 ; [+7]
       31 JUMPIFNOT                        R5 ; [+6]
       32 GETUPVAL                         R6 3
       33 GETTABLEKS                       R6 R6 K4 ["holdBox"]
       35 MOVE                             R7 R5
       36 CALL                             R6 1 1
       37 JUMP                             ; [+1]
       38 DUPCLOSURE                       R6 K5 [PROTO_51]
       39 JUMPIFNOT                        R5 ; [+12]
       40 JUMPIFNOT                        R4 ; [+11]
       41 LOADK                            R10 K6 ["PVInstance"]
       42 NAMECALL                         R8 R4 K7 ["IsA"]
       44 CALL                             R8 2 1
       45 JUMPIFNOT                        R8 ; [+6]
       46 GETUPVAL                         R7 4
       47 GETTABLEKS                       R7 R7 K8 ["capture"]
       49 MOVE                             R8 R4
       50 CALL                             R7 1 1
       51 JUMP                             ; [+1]
       52 LOADNIL                          R7
       53 NEWCLOSURE                       R9 P1
       54 CAPTURE                          UPVAL U5
       55 CAPTURE                          VAL R1
       56 CAPTURE                          UPVAL U6
       57 CAPTURE                          UPVAL U2
       58 CAPTURE                          UPVAL U7
       59 FASTPCALL                        pcall 1 ; [+2]
       60 GETIMPORT                        R8 K10 [pcall]
       62 CALL                             R8 1 2
       63 GETUPVAL                         R11 1
       64 GETTABLE                         R10 R11 R1
       65 GETUPVAL                         R11 1
       66 LOADNIL                          R12
       67 SETTABLE                         R12 R11 R1
       68 MOVE                             R11 R10
       69 JUMPIFNOT                        R11 ; [+2]
       70 GETUPVAL                         R12 8
       71 GETTABLE                         R11 R12 R10
       72 LOADB                            R12 0
       73 JUMPIFNOT                        R11 ; [+176]
       74 JUMPIFNOT                        R8 ; [+166]
       75 GETUPVAL                         R13 7
       76 GETTABLEKS                       R13 R13 K11 ["getGenerationSession"]
       78 MOVE                             R14 R1
       79 CALL                             R13 1 1
       80 LOADB                            R14 0
       81 GETTABLEKS                       R15 R13 K12 ["loadedModel"]
       83 JUMPIFEQKNIL                     R15 ; [+12]
       85 LOADB                            R14 1
       86 GETTABLEKS                       R15 R13 K13 ["replacedInstance"]
       88 JUMPIFNOTEQKNIL                  R15 ; [+7]
       90 GETTABLEKS                       R15 R13 K14 ["reappliedTarget"]
       92 JUMPIFNOTEQKNIL                  R15 ; [+2]
       94 LOADB                            R14 0 +1
       95 LOADB                            R14 1
       96 JUMPIFNOT                        R14 ; [+134]
       97 LOADB                            R12 1
       98 GETTABLEKS                       R15 R13 K12 ["loadedModel"]
      100 MOVE                             R16 R7
      101 LOADNIL                          R7
      102 GETUPVAL                         R17 9
      103 NEWCLOSURE                       R18 P2
      104 CAPTURE                          VAL R16
      105 CAPTURE                          UPVAL U4
      106 CAPTURE                          VAL R15
      107 CAPTURE                          UPVAL U3
      108 CAPTURE                          VAL R5
      109 CALL                             R17 1 0
      110 GETUPVAL                         R17 10
      111 MOVE                             R18 R10
      112 MOVE                             R19 R15
      113 LOADB                            R20 0
      114 CALL                             R17 3 1
      115 GETUPVAL                         R18 11
      116 SETTABLE                         R1 R18 R10
      117 LOADNIL                          R18
      118 JUMPIFNOT                        R2 ; [+71]
      119 GETTABLEKS                       R19 R2 K15 ["textureGenerationId"]
      121 JUMPIFNOTEQKNIL                  R19 ; [+68]
      123 GETTABLEKS                       R19 R2 K16 ["model"]
      125 JUMPIF                           R19 ; [+5]
      126 GETUPVAL                         R19 5
      127 GETTABLEKS                       R19 R19 K17 ["Constants"]
      129 GETTABLEKS                       R19 R19 K18 ["DEFAULT_TEXTURE_GEN_MODEL"]
      131 GETUPVAL                         R20 5
      132 GETTABLEKS                       R20 R20 K17 ["Constants"]
      134 GETTABLEKS                       R20 R20 K19 ["Enums"]
      136 GETTABLEKS                       R20 R20 K20 ["TextureGenModel"]
      138 GETTABLEKS                       R20 R20 K21 ["RbxTexture2"]
      140 JUMPIFEQ                         R19 R20 ; [+49]
      142 GETUPVAL                         R19 12
      143 SETTABLE                         R2 R19 R10
      144 NEWTABLE                         R19 0 1
      146 DUPTABLE                         R20 K27 [{["icon"], ["tooltip"], ["testId"] = "TextureGenUpgradeToQuality", ["onActivated"]}]
      147 GETUPVAL                         R21 13
      148 GETTABLEKS                       R21 R21 K19 ["Enums"]
      150 GETTABLEKS                       R21 R21 K28 ["IconName"]
      152 GETTABLEKS                       R21 R21 K29 ["DoubleChevronLargeUp"]
      154 SETTABLEKS                       R21 R20 K22 ["icon"]
      156 GETUPVAL                         R21 14
      157 LOADK                            R22 K30 ["TextureGen"]
      158 LOADK                            R23 K31 ["ViewportUpgradeToQuality"]
      159 CALL                             R21 2 1
      160 SETTABLEKS                       R21 R20 K23 ["tooltip"]
      162 NEWCLOSURE                       R21 P3
      163 CAPTURE                          VAL R10
      164 CAPTURE                          VAL R1
      165 CAPTURE                          VAL R2
      166 CAPTURE                          UPVAL U11
      167 CAPTURE                          UPVAL U12
      168 CAPTURE                          UPVAL U3
      169 CAPTURE                          UPVAL U15
      170 CAPTURE                          UPVAL U7
      171 CAPTURE                          UPVAL U4
      172 CAPTURE                          UPVAL U16
      173 CAPTURE                          UPVAL U2
      174 CAPTURE                          UPVAL U8
      175 CAPTURE                          UPVAL U17
      176 CAPTURE                          UPVAL U18
      177 CAPTURE                          UPVAL U19
      178 CAPTURE                          UPVAL U5
      179 CAPTURE                          UPVAL U10
      180 CAPTURE                          UPVAL U20
      181 CAPTURE                          UPVAL U21
      182 CAPTURE                          UPVAL U22
      183 CAPTURE                          UPVAL U23
      184 CAPTURE                          UPVAL U24
      185 SETTABLEKS                       R21 R20 K26 ["onActivated"]
      187 SETLIST                          R19 R20 1 [1]
      189 MOVE                             R18 R19
      190 GETUPVAL                         R19 25
      191 GETTABLEKS                       R19 R19 K32 ["setStatus"]
      193 MOVE                             R20 R17
      194 LOADK                            R21 K33 ["succeeded"]
      195 GETUPVAL                         R22 14
      196 LOADK                            R23 K30 ["TextureGen"]
      197 LOADK                            R24 K34 ["ViewportRetexturingComplete"]
      198 CALL                             R22 2 1
      199 DUPTABLE                         R23 K39 [{"onRevert", "actions", "revertTooltip", "closeTooltip"}]
      200 NEWCLOSURE                       R24 P4
      201 CAPTURE                          VAL R10
      202 CAPTURE                          VAL R1
      203 CAPTURE                          UPVAL U11
      204 CAPTURE                          UPVAL U16
      205 CAPTURE                          UPVAL U9
      206 CAPTURE                          UPVAL U7
      207 CAPTURE                          UPVAL U4
      208 CAPTURE                          UPVAL U8
      209 CAPTURE                          UPVAL U17
      210 CAPTURE                          UPVAL U18
      211 CAPTURE                          UPVAL U23
      212 CAPTURE                          UPVAL U24
      213 SETTABLEKS                       R24 R23 K35 ["onRevert"]
      215 SETTABLEKS                       R18 R23 K36 ["actions"]
      217 GETUPVAL                         R24 14
      218 LOADK                            R25 K30 ["TextureGen"]
      219 LOADK                            R26 K40 ["ViewportRevert"]
      220 CALL                             R24 2 1
      221 SETTABLEKS                       R24 R23 K37 ["revertTooltip"]
      223 GETUPVAL                         R24 14
      224 LOADK                            R25 K30 ["TextureGen"]
      225 LOADK                            R26 K41 ["ViewportKeep"]
      226 CALL                             R24 2 1
      227 SETTABLEKS                       R24 R23 K38 ["closeTooltip"]
      229 CALL                             R19 4 0
      230 JUMP                             ; [+19]
      231 GETUPVAL                         R15 25
      232 GETTABLEKS                       R15 R15 K32 ["setStatus"]
      234 MOVE                             R16 R11
      235 LOADK                            R17 K33 ["succeeded"]
      236 CALL                             R15 2 0
      237 GETUPVAL                         R15 8
      238 LOADNIL                          R16
      239 SETTABLE                         R16 R15 R10
      240 JUMP                             ; [+9]
      241 GETUPVAL                         R13 26
      242 MOVE                             R14 R11
      243 MOVE                             R15 R10
      244 FASTCALL1                        TOSTRING R9 ; [+3]
      245 MOVE                             R17 R9
      246 GETIMPORT                        R16 K43 [tostring]
      248 CALL                             R16 1 1
      249 CALL                             R13 3 0
      250 GETIMPORT                        R13 K46 [task.defer]
      252 MOVE                             R14 R6
      253 CALL                             R13 1 0
      254 JUMPIFNOT                        R7 ; [+3]
      255 NAMECALL                         R13 R7 K47 ["Destroy"]
      257 CALL                             R13 1 0
      258 JUMPIF                           R12 ; [+10]
      259 GETUPVAL                         R13 5
      260 GETTABLEKS                       R13 R13 K48 ["TextureGenOps"]
      262 GETTABLEKS                       R13 R13 K49 ["releaseRevertSnapshot"]
      264 DUPTABLE                         R14 K50 [{"requestId"}]
      265 SETTABLEKS                       R1 R14 K0 ["requestId"]
      267 GETUPVAL                         R15 7
      268 CALL                             R13 2 0
      269 GETUPVAL                         R13 20
      270 GETUPVAL                         R15 21
      271 GETTABLEKS                       R15 R15 K51 ["InsertComplete"]
      273 LOADNIL                          R16
      274 DUPTABLE                         R17 K57 [{"requestId", "ok", "selectedUniqueId", "isRevertible", "isUpgradable", "errorMessage"}]
      275 SETTABLEKS                       R1 R17 K0 ["requestId"]
      277 SETTABLEKS                       R8 R17 K52 ["ok"]
      279 SETTABLEKS                       R10 R17 K53 ["selectedUniqueId"]
      281 SETTABLEKS                       R12 R17 K54 ["isRevertible"]
      283 MOVE                             R18 R12
      284 JUMPIFNOT                        R18 ; [+9]
      285 LOADB                            R18 0
      286 JUMPIFEQKNIL                     R10 ; [+7]
      288 GETUPVAL                         R20 12
      289 GETTABLE                         R19 R20 R10
      290 JUMPIFNOTEQKNIL                  R19 ; [+2]
      292 LOADB                            R18 0 +1
      293 LOADB                            R18 1
      294 SETTABLEKS                       R18 R17 K55 ["isUpgradable"]
      296 JUMPIFNOT                        R8 ; [+2]
      297 LOADNIL                          R18
      298 JUMP                             ; [+5]
      299 FASTCALL1                        TOSTRING R9 ; [+3]
      300 MOVE                             R19 R9
      301 GETIMPORT                        R18 K43 [tostring]
      303 CALL                             R18 1 1
      304 SETTABLEKS                       R18 R17 K56 ["errorMessage"]
      306 NAMECALL                         R13 R13 K58 ["FireGuest"]
      308 CALL                             R13 4 0
      309 RETURN                           R0 0

PROTO_57:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_58:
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

PROTO_59:
        0 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["moveBox"]
        5 GETUPVAL                         R2 0
        6 MOVE                             R3 R0
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["release"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_62:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getSessionId"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 JUMPIFNOT                        R1 ; [+28]
        7 JUMPIFNOT                        R0 ; [+6]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["holdBox"]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 1
       13 JUMP                             ; [+1]
       14 DUPCLOSURE                       R1 K2 [PROTO_59]
       15 GETUPVAL                         R2 3
       16 GETTABLEKS                       R2 R2 K3 ["restore"]
       18 GETUPVAL                         R3 1
       19 GETUPVAL                         R4 4
       20 LOADK                            R5 K4 ["TextureGen"]
       21 LOADK                            R6 K5 ["ViewportRevert"]
       22 CALL                             R4 2 1
       23 NEWCLOSURE                       R5 P1
       24 CAPTURE                          VAL R0
       25 CAPTURE                          UPVAL U0
       26 CALL                             R2 3 1
       27 GETIMPORT                        R3 K8 [task.defer]
       29 MOVE                             R4 R1
       30 CALL                             R3 1 0
       31 JUMPIFNOTEQKNIL                  R2 ; [+15]
       33 RETURN                           R0 0
       34 JUMP                             ; [+12]
       35 JUMPIFNOT                        R0 ; [+6]
       36 GETUPVAL                         R1 0
       37 GETTABLEKS                       R1 R1 K9 ["removeSession"]
       39 MOVE                             R2 R0
       40 CALL                             R1 1 0
       41 JUMP                             ; [+5]
       42 GETUPVAL                         R1 5
       43 NEWCLOSURE                       R2 P2
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U1
       46 CALL                             R1 1 0
       47 GETUPVAL                         R1 6
       48 GETUPVAL                         R3 7
       49 GETTABLEKS                       R3 R3 K10 ["TextureResultSettled"]
       51 LOADNIL                          R4
       52 DUPTABLE                         R5 K13 [{"selectedUniqueId", "isReverted"}]
       53 GETUPVAL                         R6 8
       54 SETTABLEKS                       R6 R5 K11 ["selectedUniqueId"]
       56 GETUPVAL                         R6 2
       57 SETTABLEKS                       R6 R5 K12 ["isReverted"]
       59 NAMECALL                         R1 R1 K14 ["FireGuest"]
       61 CALL                             R1 4 0
       62 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["instances"]
        4 GETTABLEKS                       R3 R3 K1 ["getInstanceFromUniqueId"]
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 JUMPIFEQKNIL                     R2 ; [+9]
       10 JUMPIFEQKNIL                     R3 ; [+7]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K2 ["hasOriginal"]
       15 MOVE                             R5 R3
       16 CALL                             R4 1 1
       17 JUMPIF                           R4 ; [+1]
       18 RETURN                           R0 0
       19 NEWCLOSURE                       R4 P0
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R1
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U5
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          VAL R0
       29 GETUPVAL                         R6 7
       30 FASTCALL2                        TABLE_INSERT R6 R4 ; [+4]
       32 MOVE                             R7 R4
       33 GETIMPORT                        R5 K5 [table.insert]
       35 CALL                             R5 2 0
       36 GETUPVAL                         R5 8
       37 JUMPIFNOT                        R5 ; [+1]
       38 RETURN                           R0 0
       39 LOADB                            R5 1
       40 SETUPVAL                         R5 8
       41 GETIMPORT                        R5 K8 [task.spawn]
       43 NEWCLOSURE                       R6 P1
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          UPVAL U8
       46 CALL                             R5 1 0
       47 RETURN                           R0 0

PROTO_64:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["release"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 2
        3 GETTABLE                         R3 R4 R1
        4 JUMPIFEQ                         R3 R2 ; [+3]
        6 LOADB                            R0 0
        7 JUMP                             ; [+4]
        8 GETUPVAL                         R3 2
        9 LOADNIL                          R4
       10 SETTABLE                         R4 R3 R1
       11 LOADB                            R0 1
       12 JUMPIF                           R0 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 3
       15 GETUPVAL                         R1 0
       16 LOADNIL                          R2
       17 SETTABLE                         R2 R0 R1
       18 GETUPVAL                         R0 4
       19 JUMPIFNOT                        R0 ; [+7]
       20 GETUPVAL                         R0 5
       21 GETUPVAL                         R1 0
       22 GETUPVAL                         R2 1
       23 CALL                             R0 2 1
       24 JUMPIF                           R0 ; [+29]
       25 RETURN                           R0 0
       26 JUMP                             ; [+27]
       27 GETUPVAL                         R0 6
       28 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
       30 GETTABLEKS                       R0 R0 K1 ["releaseRevertSnapshot"]
       32 DUPTABLE                         R1 K3 [{"requestId"}]
       33 GETUPVAL                         R2 1
       34 SETTABLEKS                       R2 R1 K2 ["requestId"]
       36 GETUPVAL                         R2 7
       37 CALL                             R0 2 0
       38 GETUPVAL                         R0 8
       39 JUMPIFNOT                        R0 ; [+6]
       40 GETUPVAL                         R0 9
       41 GETTABLEKS                       R0 R0 K4 ["removeSession"]
       43 GETUPVAL                         R1 8
       44 CALL                             R0 1 0
       45 JUMP                             ; [+8]
       46 GETUPVAL                         R0 10
       47 JUMPIFNOT                        R0 ; [+6]
       48 GETUPVAL                         R0 10
       49 GETUPVAL                         R1 11
       50 NEWCLOSURE                       R2 P0
       51 CAPTURE                          UPVAL U12
       52 CAPTURE                          VAL R0
       53 CALL                             R1 1 0
       54 GETUPVAL                         R0 0
       55 FASTCALL1                        TYPEOF R0 ; [+3]
       56 MOVE                             R2 R0
       57 GETIMPORT                        R1 K6 [typeof]
       59 CALL                             R1 1 1
       60 JUMPIFEQKS                       R1 K7 ["string"] ; [+2]
       62 JUMP                             ; [+19]
       63 GETUPVAL                         R1 2
       64 LOADNIL                          R2
       65 SETTABLE                         R2 R1 R0
       66 GETUPVAL                         R2 13
       67 GETTABLE                         R1 R2 R0
       68 JUMPIFNOT                        R1 ; [+13]
       69 GETTABLEKS                       R3 R1 K8 ["isHidden"]
       71 JUMPIFNOT                        R3 ; [+2]
       72 GETUPVAL                         R2 14
       73 JUMP                             ; [+1]
       74 GETUPVAL                         R2 15
       75 GETTABLEKS                       R2 R2 K9 ["destroy"]
       77 MOVE                             R3 R1
       78 CALL                             R2 1 0
       79 GETUPVAL                         R2 13
       80 LOADNIL                          R3
       81 SETTABLE                         R3 R2 R0
       82 GETUPVAL                         R0 16
       83 GETUPVAL                         R2 17
       84 GETTABLEKS                       R2 R2 K10 ["TextureResultSettled"]
       86 LOADNIL                          R3
       87 DUPTABLE                         R4 K13 [{"selectedUniqueId", "isReverted"}]
       88 GETUPVAL                         R5 0
       89 SETTABLEKS                       R5 R4 K11 ["selectedUniqueId"]
       91 GETUPVAL                         R5 4
       92 SETTABLEKS                       R5 R4 K12 ["isReverted"]
       94 NAMECALL                         R0 R0 K14 ["FireGuest"]
       96 CALL                             R0 4 0
       97 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+6]
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R3 2 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R3 2
       10 JUMPIFNOTEQKNIL                  R3 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R3 3
       14 GETTABLEKS                       R3 R3 K0 ["getGenerationSession"]
       16 MOVE                             R4 R2
       17 CALL                             R3 1 1
       18 GETTABLEKS                       R4 R3 K1 ["loadedModel"]
       20 JUMPIFNOT                        R4 ; [+6]
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K2 ["getSessionId"]
       24 MOVE                             R6 R4
       25 CALL                             R5 1 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R5
       28 NEWCLOSURE                       R6 P0
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R2
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          VAL R5
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R4
       40 CAPTURE                          UPVAL U7
       41 CAPTURE                          UPVAL U8
       42 CAPTURE                          UPVAL U9
       43 CAPTURE                          UPVAL U10
       44 CAPTURE                          UPVAL U11
       45 CAPTURE                          UPVAL U12
       46 CAPTURE                          UPVAL U13
       47 GETUPVAL                         R8 14
       48 FASTCALL2                        TABLE_INSERT R8 R6 ; [+4]
       50 MOVE                             R9 R6
       51 GETIMPORT                        R7 K5 [table.insert]
       53 CALL                             R7 2 0
       54 GETUPVAL                         R7 15
       55 JUMPIFNOT                        R7 ; [+1]
       56 RETURN                           R0 0
       57 LOADB                            R7 1
       58 SETUPVAL                         R7 15
       59 GETIMPORT                        R7 K8 [task.spawn]
       61 NEWCLOSURE                       R8 P1
       62 CAPTURE                          UPVAL U14
       63 CAPTURE                          UPVAL U15
       64 CALL                             R7 1 0
       65 RETURN                           R0 0

PROTO_67:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+14]
        7 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+6]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
       18 LOADB                            R4 1
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_68:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R2 R1 K3 ["selectedUniqueId"]
       18 GETUPVAL                         R4 0
       19 GETTABLE                         R3 R4 R2
       20 GETUPVAL                         R5 1
       21 GETTABLE                         R4 R5 R2
       22 JUMPIFNOT                        R3 ; [+40]
       23 JUMPIFNOT                        R4 ; [+39]
       24 NEWCLOSURE                       R5 P0
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R3
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          UPVAL U5
       33 CAPTURE                          UPVAL U6
       34 CAPTURE                          UPVAL U7
       35 CAPTURE                          UPVAL U8
       36 CAPTURE                          UPVAL U9
       37 CAPTURE                          UPVAL U10
       38 CAPTURE                          UPVAL U11
       39 CAPTURE                          VAL R4
       40 CAPTURE                          UPVAL U12
       41 CAPTURE                          UPVAL U13
       42 CAPTURE                          UPVAL U14
       43 CAPTURE                          UPVAL U15
       44 CAPTURE                          UPVAL U16
       45 GETUPVAL                         R7 17
       46 FASTCALL2                        TABLE_INSERT R7 R5 ; [+4]
       48 MOVE                             R8 R5
       49 GETIMPORT                        R6 K6 [table.insert]
       51 CALL                             R6 2 0
       52 GETUPVAL                         R6 18
       53 JUMPIFNOT                        R6 ; [+1]
       54 RETURN                           R0 0
       55 LOADB                            R6 1
       56 SETUPVAL                         R6 18
       57 GETIMPORT                        R6 K9 [task.spawn]
       59 NEWCLOSURE                       R7 P1
       60 CAPTURE                          UPVAL U17
       61 CAPTURE                          UPVAL U18
       62 CALL                             R6 1 0
       63 RETURN                           R0 0

PROTO_69:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+14]
        7 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+6]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
       18 LOADB                            R4 0
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_70:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextureGenOps"]
        3 GETTABLEKS                       R0 R0 K1 ["cancelGenerationAsync"]
        5 DUPTABLE                         R1 K3 [{"requestId"}]
        6 GETUPVAL                         R2 1
        7 SETTABLEKS                       R2 R1 K2 ["requestId"]
        9 GETUPVAL                         R2 2
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_71:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R2 R1 K3 ["selectedUniqueId"]
       10 GETTABLEKS                       R3 R1 K4 ["settlesOffer"]
       12 JUMPIFEQKB                       R3 FALSE ; [+18]
       14 GETUPVAL                         R3 0
       15 JUMPIFNOT                        R3 ; [+15]
       16 FASTCALL1                        TYPEOF R2 ; [+3]
       17 MOVE                             R4 R2
       18 GETIMPORT                        R3 K1 [typeof]
       20 CALL                             R3 1 1
       21 JUMPIFNOTEQKS                    R3 K5 ["string"] ; [+9]
       23 GETUPVAL                         R4 1
       24 GETTABLE                         R3 R4 R2
       25 JUMPIFNOT                        R3 ; [+5]
       26 GETUPVAL                         R3 2
       27 MOVE                             R4 R2
       28 LOADB                            R5 0
       29 CALL                             R3 2 0
       30 RETURN                           R0 0
       31 GETTABLEKS                       R3 R1 K6 ["requestId"]
       33 FASTCALL1                        TYPEOF R3 ; [+3]
       34 MOVE                             R5 R3
       35 GETIMPORT                        R4 K1 [typeof]
       37 CALL                             R4 1 1
       38 JUMPIFNOTEQKS                    R4 K5 ["string"] ; [+33]
       40 GETUPVAL                         R6 3
       41 GETTABLE                         R5 R6 R3
       42 JUMPIFNOTEQKNIL                  R5 ; [+2]
       44 LOADB                            R4 0 +1
       45 LOADB                            R4 1
       46 NEWCLOSURE                       R6 P0
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          VAL R3
       49 CAPTURE                          UPVAL U5
       50 FASTPCALL                        pcall 1 ; [+2]
       51 GETIMPORT                        R5 K8 [pcall]
       53 CALL                             R5 1 0
       54 GETUPVAL                         R5 3
       55 LOADNIL                          R6
       56 SETTABLE                         R6 R5 R3
       57 GETUPVAL                         R5 6
       58 LOADNIL                          R6
       59 SETTABLE                         R6 R5 R3
       60 JUMPIFNOT                        R4 ; [+11]
       61 GETUPVAL                         R5 7
       62 GETUPVAL                         R7 8
       63 GETTABLEKS                       R7 R7 K9 ["TextureGenerationComplete"]
       65 LOADNIL                          R8
       66 DUPTABLE                         R9 K14 [{["requestId"], ["ok"] = False, ["errorMessage"] = "Cancelled"}]
       67 SETTABLEKS                       R3 R9 K6 ["requestId"]
       69 NAMECALL                         R5 R5 K15 ["FireGuest"]
       71 CALL                             R5 4 0
       72 GETTABLEKS                       R4 R1 K4 ["settlesOffer"]
       74 JUMPIFNOTEQKB                    R4 FALSE ; [+5]
       76 GETUPVAL                         R5 1
       77 GETTABLE                         R4 R5 R2
       78 JUMPIFNOTEQKNIL                  R4 ; [+28]
       80 FASTCALL1                        TYPEOF R2 ; [+3]
       81 MOVE                             R5 R2
       82 GETIMPORT                        R4 K1 [typeof]
       84 CALL                             R4 1 1
       85 JUMPIFEQKS                       R4 K5 ["string"] ; [+2]
       87 RETURN                           R0 0
       88 GETUPVAL                         R4 1
       89 LOADNIL                          R5
       90 SETTABLE                         R5 R4 R2
       91 GETUPVAL                         R5 9
       92 GETTABLE                         R4 R5 R2
       93 JUMPIFNOT                        R4 ; [+13]
       94 GETTABLEKS                       R6 R4 K16 ["isHidden"]
       96 JUMPIFNOT                        R6 ; [+2]
       97 GETUPVAL                         R5 10
       98 JUMP                             ; [+1]
       99 GETUPVAL                         R5 11
      100 GETTABLEKS                       R5 R5 K17 ["destroy"]
      102 MOVE                             R6 R4
      103 CALL                             R5 1 0
      104 GETUPVAL                         R5 9
      105 LOADNIL                          R6
      106 SETTABLE                         R6 R5 R2
      107 RETURN                           R0 0

PROTO_72:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETTABLEKS                       R6 R4 K0 ["isHidden"]
        6 JUMPIFNOT                        R6 ; [+2]
        7 GETUPVAL                         R5 1
        8 JUMP                             ; [+1]
        9 GETUPVAL                         R5 2
       10 GETTABLEKS                       R5 R5 K1 ["destroy"]
       12 MOVE                             R6 R4
       13 CALL                             R5 1 0
       14 FORGLOOP                         R0 2 ; [-11]
       16 GETIMPORT                        R0 K4 [table.clear]
       18 GETUPVAL                         R1 0
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 3
       21 CALL                             R0 0 0
       22 GETUPVAL                         R0 4
       23 JUMPIFNOT                        R0 ; [+2]
       24 GETUPVAL                         R0 4
       25 CALL                             R0 0 0
       26 GETUPVAL                         R0 5
       27 JUMPIFNOT                        R0 ; [+2]
       28 GETUPVAL                         R0 5
       29 CALL                             R0 0 0
       30 GETUPVAL                         R0 6
       31 JUMPIFNOT                        R0 ; [+2]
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
       46 GETUPVAL                         R0 10
       47 JUMPIFNOT                        R0 ; [+2]
       48 GETUPVAL                         R0 10
       49 CALL                             R0 0 0
       50 GETUPVAL                         R0 11
       51 JUMPIFEQKNIL                     R0 ; [+3]
       53 GETUPVAL                         R0 11
       54 CALL                             R0 0 0
       55 GETUPVAL                         R0 12
       56 JUMPIFNOT                        R0 ; [+2]
       57 GETUPVAL                         R0 12
       58 CALL                             R0 0 0
       59 GETUPVAL                         R0 13
       60 JUMPIFNOT                        R0 ; [+2]
       61 GETUPVAL                         R0 13
       62 CALL                             R0 0 0
       63 GETUPVAL                         R0 14
       64 JUMPIFNOT                        R0 ; [+2]
       65 GETUPVAL                         R0 14
       66 CALL                             R0 0 0
       67 RETURN                           R0 0

PROTO_73:
        0 DUPCLOSURE                       R7 K0 [PROTO_6]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 DUPTABLE                         R8 K5 [{"attachToInstance", "setStatus", "setLabelVisible", "destroy"}]
        4 NEWCLOSURE                       R9 P1
        5 CAPTURE                          VAL R6
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 SETTABLEKS                       R9 R8 K1 ["attachToInstance"]
       10 DUPCLOSURE                       R9 K6 [PROTO_8]
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U1
       13 SETTABLEKS                       R9 R8 K2 ["setStatus"]
       15 DUPCLOSURE                       R9 K7 [PROTO_9]
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U1
       18 SETTABLEKS                       R9 R8 K3 ["setLabelVisible"]
       20 DUPCLOSURE                       R9 K8 [PROTO_10]
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U1
       23 SETTABLEKS                       R9 R8 K4 ["destroy"]
       25 GETTABLEKS                       R9 R1 K9 ["preview"]
       27 GETUPVAL                         R10 2
       28 GETTABLEKS                       R10 R10 K10 ["createGenerationSessions"]
       30 CALL                             R10 0 1
       31 MOVE                             R11 R5
       32 JUMPIF                           R11 ; [+2]
       33 GETUPVAL                         R11 3
       34 CALL                             R11 0 1
       35 GETUPVAL                         R12 4
       36 GETTABLEKS                       R12 R12 K11 ["create"]
       38 CALL                             R12 0 1
       39 GETTABLEKS                       R13 R12 K12 ["prune"]
       41 CALL                             R13 0 0
       42 NEWCLOSURE                       R13 P5
       43 CAPTURE                          VAL R10
       44 CAPTURE                          VAL R12
       45 NEWTABLE                         R14 0 0
       47 NEWTABLE                         R15 0 0
       49 NEWTABLE                         R16 0 0
       51 NEWTABLE                         R17 0 0
       53 NEWTABLE                         R18 0 0
       55 NEWTABLE                         R19 0 0
       57 NEWTABLE                         R20 0 0
       59 NEWCLOSURE                       R21 P6
       60 CAPTURE                          VAL R17
       61 CAPTURE                          VAL R14
       62 CAPTURE                          UPVAL U0
       63 CAPTURE                          UPVAL U1
       64 NEWCLOSURE                       R22 P7
       65 CAPTURE                          VAL R17
       66 NEWTABLE                         R23 0 0
       68 DUPCLOSURE                       R24 K13 [PROTO_14]
       69 NEWCLOSURE                       R25 P9
       70 CAPTURE                          REF R23
       71 CAPTURE                          UPVAL U2
       72 GETUPVAL                         R26 5
       73 GETTABLEKS                       R26 R26 K14 ["View"]
       75 GETTABLEKS                       R26 R26 K15 ["subscribe"]
       77 MOVE                             R27 R4
       78 NEWCLOSURE                       R28 P10
       79 CAPTURE                          REF R23
       80 CAPTURE                          VAL R24
       81 CAPTURE                          VAL R14
       82 CAPTURE                          UPVAL U2
       83 CAPTURE                          UPVAL U0
       84 CAPTURE                          UPVAL U1
       85 CALL                             R26 2 1
       86 NEWCLOSURE                       R27 P11
       87 CAPTURE                          VAL R17
       88 CAPTURE                          VAL R14
       89 CAPTURE                          UPVAL U0
       90 CAPTURE                          UPVAL U1
       91 CAPTURE                          VAL R6
       92 CAPTURE                          REF R23
       93 CAPTURE                          UPVAL U2
       94 NEWCLOSURE                       R28 P12
       95 CAPTURE                          VAL R1
       96 CAPTURE                          UPVAL U6
       97 CAPTURE                          UPVAL U5
       98 CAPTURE                          VAL R4
       99 NEWCLOSURE                       R29 P13
      100 CAPTURE                          VAL R28
      101 NEWCLOSURE                       R30 P14
      102 CAPTURE                          VAL R8
      103 CAPTURE                          VAL R28
      104 NEWCLOSURE                       R31 P15
      105 CAPTURE                          VAL R11
      106 NEWCLOSURE                       R32 P16
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R28
      109 CAPTURE                          VAL R11
      110 CAPTURE                          UPVAL U2
      111 CAPTURE                          REF R23
      112 CAPTURE                          UPVAL U0
      113 CAPTURE                          UPVAL U1
      114 NEWCLOSURE                       R33 P17
      115 CAPTURE                          VAL R14
      116 CAPTURE                          VAL R32
      117 NEWTABLE                         R34 0 0
      119 LOADB                            R35 0
      120 NEWCLOSURE                       R36 P18
      121 CAPTURE                          VAL R34
      122 CAPTURE                          REF R35
      123 NEWCLOSURE                       R37 P19
      124 CAPTURE                          UPVAL U2
      125 CAPTURE                          VAL R1
      126 CAPTURE                          VAL R10
      127 CAPTURE                          VAL R14
      128 CAPTURE                          VAL R11
      129 CAPTURE                          VAL R32
      130 NEWCLOSURE                       R38 P20
      131 CAPTURE                          VAL R6
      132 CAPTURE                          VAL R10
      133 CAPTURE                          VAL R37
      134 CAPTURE                          UPVAL U7
      135 CAPTURE                          VAL R12
      136 CAPTURE                          VAL R17
      137 NEWCLOSURE                       R39 P21
      138 CAPTURE                          VAL R17
      139 CAPTURE                          VAL R37
      140 CAPTURE                          UPVAL U7
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R12
      143 CAPTURE                          VAL R14
      144 CAPTURE                          UPVAL U0
      145 CAPTURE                          UPVAL U1
      146 CAPTURE                          VAL R34
      147 CAPTURE                          REF R35
      148 NEWCLOSURE                       R40 P22
      149 CAPTURE                          VAL R9
      150 CAPTURE                          UPVAL U2
      151 NEWCLOSURE                       R41 P23
      152 CAPTURE                          VAL R19
      153 CAPTURE                          VAL R20
      154 CAPTURE                          UPVAL U2
      155 CAPTURE                          VAL R1
      156 CAPTURE                          UPVAL U8
      157 CAPTURE                          VAL R9
      158 GETUPVAL                         R44 9
      159 GETTABLEKS                       R44 R44 K16 ["PrepareGeneration"]
      161 NEWCLOSURE                       R45 P24
      162 CAPTURE                          VAL R3
      163 CAPTURE                          VAL R2
      164 CAPTURE                          VAL R27
      165 CAPTURE                          VAL R11
      166 CAPTURE                          VAL R8
      167 CAPTURE                          VAL R28
      168 CAPTURE                          VAL R40
      169 CAPTURE                          VAL R32
      170 CAPTURE                          UPVAL U2
      171 CAPTURE                          VAL R41
      172 NAMECALL                         R42 R0 K17 ["OnHostInvokeAsync"]
      174 CALL                             R42 3 2
      175 GETUPVAL                         R46 9
      176 GETTABLEKS                       R46 R46 K18 ["ImagePreviewGenerationComplete"]
      178 NEWCLOSURE                       R47 P25
      179 CAPTURE                          VAL R14
      180 CAPTURE                          VAL R11
      181 CAPTURE                          VAL R32
      182 CAPTURE                          VAL R1
      183 CAPTURE                          VAL R8
      184 CAPTURE                          VAL R28
      185 NAMECALL                         R44 R0 K19 ["OnHostEvent"]
      187 CALL                             R44 3 2
      188 GETUPVAL                         R48 9
      189 GETTABLEKS                       R48 R48 K20 ["PrepareBatchGeneration"]
      191 NEWCLOSURE                       R49 P26
      192 CAPTURE                          VAL R3
      193 CAPTURE                          VAL R2
      194 CAPTURE                          VAL R27
      195 CAPTURE                          VAL R11
      196 CAPTURE                          VAL R8
      197 CAPTURE                          VAL R28
      198 NAMECALL                         R46 R0 K17 ["OnHostInvokeAsync"]
      200 CALL                             R46 3 2
      201 GETUPVAL                         R50 9
      202 GETTABLEKS                       R50 R50 K21 ["GetJobSeed"]
      204 NEWCLOSURE                       R51 P27
      205 CAPTURE                          VAL R1
      206 CAPTURE                          VAL R14
      207 CAPTURE                          VAL R32
      208 CAPTURE                          VAL R40
      209 CAPTURE                          VAL R11
      210 CAPTURE                          VAL R41
      211 NAMECALL                         R48 R0 K17 ["OnHostInvokeAsync"]
      213 CALL                             R48 3 2
      214 NEWCLOSURE                       R50 P28
      215 CAPTURE                          VAL R15
      216 CAPTURE                          VAL R16
      217 CAPTURE                          VAL R14
      218 CAPTURE                          VAL R11
      219 CAPTURE                          VAL R8
      220 CAPTURE                          VAL R28
      221 CAPTURE                          UPVAL U10
      222 CAPTURE                          UPVAL U2
      223 CAPTURE                          VAL R1
      224 CAPTURE                          VAL R10
      225 CAPTURE                          VAL R0
      226 CAPTURE                          UPVAL U9
      227 CAPTURE                          VAL R32
      228 NEWCLOSURE                       R51 P29
      229 CAPTURE                          VAL R17
      230 CAPTURE                          VAL R18
      231 CAPTURE                          VAL R6
      232 CAPTURE                          VAL R38
      233 CAPTURE                          VAL R10
      234 CAPTURE                          VAL R12
      235 CAPTURE                          VAL R37
      236 CAPTURE                          VAL R1
      237 CAPTURE                          VAL R14
      238 CAPTURE                          UPVAL U0
      239 CAPTURE                          UPVAL U1
      240 CAPTURE                          UPVAL U11
      241 CAPTURE                          UPVAL U2
      242 CAPTURE                          VAL R27
      243 CAPTURE                          VAL R0
      244 CAPTURE                          UPVAL U9
      245 CAPTURE                          VAL R50
      246 CAPTURE                          VAL R34
      247 CAPTURE                          REF R35
      248 GETUPVAL                         R54 9
      249 GETTABLEKS                       R54 R54 K22 ["PickImageAndGenerateTexture"]
      251 NEWCLOSURE                       R55 P30
      252 CAPTURE                          VAL R0
      253 CAPTURE                          UPVAL U9
      254 CAPTURE                          VAL R19
      255 CAPTURE                          VAL R20
      256 CAPTURE                          VAL R50
      257 CAPTURE                          UPVAL U8
      258 NAMECALL                         R52 R0 K19 ["OnHostEvent"]
      260 CALL                             R52 3 2
      261 GETUPVAL                         R56 9
      262 GETTABLEKS                       R56 R56 K23 ["ResumeTextureGeneration"]
      264 NEWCLOSURE                       R57 P31
      265 CAPTURE                          VAL R1
      266 CAPTURE                          VAL R0
      267 CAPTURE                          UPVAL U9
      268 CAPTURE                          VAL R11
      269 CAPTURE                          VAL R27
      270 CAPTURE                          VAL R50
      271 NAMECALL                         R54 R0 K19 ["OnHostEvent"]
      273 CALL                             R54 3 2
      274 NEWCLOSURE                       R56 P32
      275 CAPTURE                          VAL R16
      276 CAPTURE                          VAL R15
      277 CAPTURE                          VAL R1
      278 CAPTURE                          VAL R6
      279 CAPTURE                          VAL R12
      280 CAPTURE                          UPVAL U2
      281 CAPTURE                          UPVAL U10
      282 CAPTURE                          VAL R10
      283 CAPTURE                          VAL R14
      284 CAPTURE                          UPVAL U7
      285 CAPTURE                          VAL R27
      286 CAPTURE                          VAL R17
      287 CAPTURE                          VAL R18
      288 CAPTURE                          UPVAL U12
      289 CAPTURE                          VAL R11
      290 CAPTURE                          VAL R38
      291 CAPTURE                          VAL R37
      292 CAPTURE                          UPVAL U0
      293 CAPTURE                          UPVAL U1
      294 CAPTURE                          UPVAL U11
      295 CAPTURE                          VAL R0
      296 CAPTURE                          UPVAL U9
      297 CAPTURE                          VAL R50
      298 CAPTURE                          VAL R34
      299 CAPTURE                          REF R35
      300 CAPTURE                          VAL R8
      301 CAPTURE                          VAL R32
      302 GETUPVAL                         R59 9
      303 GETTABLEKS                       R59 R59 K24 ["InsertTexturedModel"]
      305 NEWCLOSURE                       R60 P33
      306 CAPTURE                          VAL R56
      307 CAPTURE                          VAL R34
      308 CAPTURE                          REF R35
      309 NAMECALL                         R57 R0 K19 ["OnHostEvent"]
      311 CALL                             R57 3 2
      312 NEWCLOSURE                       R59 P34
      313 CAPTURE                          VAL R6
      314 CAPTURE                          VAL R1
      315 CAPTURE                          VAL R12
      316 CAPTURE                          VAL R11
      317 CAPTURE                          UPVAL U7
      318 CAPTURE                          VAL R0
      319 CAPTURE                          UPVAL U9
      320 CAPTURE                          VAL R34
      321 CAPTURE                          REF R35
      322 NEWCLOSURE                       R60 P35
      323 CAPTURE                          VAL R17
      324 CAPTURE                          VAL R59
      325 CAPTURE                          VAL R6
      326 CAPTURE                          VAL R10
      327 CAPTURE                          VAL R18
      328 CAPTURE                          VAL R38
      329 CAPTURE                          UPVAL U2
      330 CAPTURE                          UPVAL U7
      331 CAPTURE                          VAL R12
      332 CAPTURE                          VAL R14
      333 CAPTURE                          UPVAL U0
      334 CAPTURE                          UPVAL U1
      335 CAPTURE                          VAL R0
      336 CAPTURE                          UPVAL U9
      337 CAPTURE                          VAL R34
      338 CAPTURE                          REF R35
      339 GETUPVAL                         R63 9
      340 GETTABLEKS                       R63 R63 K25 ["RevertTextureResult"]
      342 NEWCLOSURE                       R64 P36
      343 CAPTURE                          VAL R60
      344 NAMECALL                         R61 R0 K19 ["OnHostEvent"]
      346 CALL                             R61 3 2
      347 GETUPVAL                         R65 9
      348 GETTABLEKS                       R65 R65 K26 ["UpgradeTextureResult"]
      350 NEWCLOSURE                       R66 P37
      351 CAPTURE                          VAL R17
      352 CAPTURE                          VAL R18
      353 CAPTURE                          VAL R6
      354 CAPTURE                          VAL R38
      355 CAPTURE                          VAL R10
      356 CAPTURE                          VAL R12
      357 CAPTURE                          VAL R37
      358 CAPTURE                          VAL R1
      359 CAPTURE                          VAL R14
      360 CAPTURE                          UPVAL U0
      361 CAPTURE                          UPVAL U1
      362 CAPTURE                          UPVAL U11
      363 CAPTURE                          UPVAL U2
      364 CAPTURE                          VAL R27
      365 CAPTURE                          VAL R0
      366 CAPTURE                          UPVAL U9
      367 CAPTURE                          VAL R50
      368 CAPTURE                          VAL R34
      369 CAPTURE                          REF R35
      370 NAMECALL                         R63 R0 K19 ["OnHostEvent"]
      372 CALL                             R63 3 2
      373 GETUPVAL                         R67 9
      374 GETTABLEKS                       R67 R67 K27 ["AcceptTextureResult"]
      376 NEWCLOSURE                       R68 P38
      377 CAPTURE                          VAL R60
      378 NAMECALL                         R65 R0 K19 ["OnHostEvent"]
      380 CALL                             R65 3 2
      381 GETUPVAL                         R69 9
      382 GETTABLEKS                       R69 R69 K28 ["CancelGeneration"]
      384 NEWCLOSURE                       R70 P39
      385 CAPTURE                          VAL R6
      386 CAPTURE                          VAL R17
      387 CAPTURE                          VAL R60
      388 CAPTURE                          VAL R15
      389 CAPTURE                          UPVAL U2
      390 CAPTURE                          VAL R10
      391 CAPTURE                          VAL R16
      392 CAPTURE                          VAL R0
      393 CAPTURE                          UPVAL U9
      394 CAPTURE                          VAL R14
      395 CAPTURE                          UPVAL U0
      396 CAPTURE                          UPVAL U1
      397 NAMECALL                         R67 R0 K19 ["OnHostEvent"]
      399 CALL                             R67 3 2
      400 NEWCLOSURE                       R69 P40
      401 CAPTURE                          VAL R14
      402 CAPTURE                          UPVAL U0
      403 CAPTURE                          UPVAL U1
      404 CAPTURE                          VAL R26
      405 CAPTURE                          VAL R55
      406 CAPTURE                          VAL R64
      407 CAPTURE                          VAL R43
      408 CAPTURE                          VAL R62
      409 CAPTURE                          VAL R66
      410 CAPTURE                          VAL R47
      411 CAPTURE                          VAL R49
      412 CAPTURE                          VAL R45
      413 CAPTURE                          VAL R53
      414 CAPTURE                          VAL R58
      415 CAPTURE                          VAL R68
      416 DUPTABLE                         R70 K29 [{"destroy"}]
      417 SETTABLEKS                       R69 R70 K4 ["destroy"]
      419 CLOSEUPVALS                      R23
      420 RETURN                           R70 1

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
       71 GETTABLEKS                       R11 R0 K18 ["Src"]
       73 GETTABLEKS                       R11 R11 K21 ["Host"]
       75 GETTABLEKS                       R11 R11 K22 ["createBoxSessionsHost"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K11 [require]
       80 GETTABLEKS                       R12 R0 K18 ["Src"]
       82 GETTABLEKS                       R12 R12 K21 ["Host"]
       84 GETTABLEKS                       R12 R12 K23 ["createHeldOriginals"]
       86 CALL                             R11 1 1
       87 GETIMPORT                        R12 K11 [require]
       89 GETTABLEKS                       R13 R0 K18 ["Src"]
       91 GETTABLEKS                       R13 R13 K21 ["Host"]
       93 GETTABLEKS                       R13 R13 K24 ["recordWithLastChange"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K11 [require]
       98 GETTABLEKS                       R14 R0 K25 ["Bin"]
      100 GETTABLEKS                       R14 R14 K26 ["Common"]
      102 GETTABLEKS                       R14 R14 K27 ["defineLuaFlags"]
      104 CALL                             R13 1 1
      105 GETIMPORT                        R14 K11 [require]
      107 GETTABLEKS                       R15 R0 K18 ["Src"]
      109 GETTABLEKS                       R15 R15 K28 ["Networking"]
      111 GETTABLEKS                       R15 R15 K29 ["Events"]
      113 CALL                             R14 1 1
      114 GETTABLEKS                       R15 R0 K18 ["Src"]
      116 GETTABLEKS                       R15 R15 K30 ["Resources"]
      118 GETTABLEKS                       R15 R15 K31 ["Localization"]
      120 GETTABLEKS                       R15 R15 K32 ["LocalizedStrings"]
      122 GETTABLEKS                       R16 R0 K18 ["Src"]
      124 GETTABLEKS                       R16 R16 K30 ["Resources"]
      126 GETTABLEKS                       R16 R16 K31 ["Localization"]
      128 GETTABLEKS                       R16 R16 K33 ["SourceStrings"]
      130 GETIMPORT                        R17 K11 [require]
      132 GETTABLEKS                       R18 R0 K18 ["Src"]
      134 GETTABLEKS                       R18 R18 K34 ["Types"]
      136 CALL                             R17 1 1
      137 DUPCLOSURE                       R18 K35 [PROTO_1]
      138 CAPTURE                          VAL R8
      139 CAPTURE                          VAL R16
      140 CAPTURE                          VAL R15
      141 DUPTABLE                         R19 K40 [{"attachToInstance", "setStatus", "setLabelVisible", "destroy"}]
      142 DUPCLOSURE                       R20 K41 [PROTO_2]
      143 SETTABLEKS                       R20 R19 K36 ["attachToInstance"]
      145 DUPCLOSURE                       R20 K42 [PROTO_3]
      146 SETTABLEKS                       R20 R19 K37 ["setStatus"]
      148 DUPCLOSURE                       R20 K43 [PROTO_4]
      149 SETTABLEKS                       R20 R19 K38 ["setLabelVisible"]
      151 DUPCLOSURE                       R20 K44 [PROTO_5]
      152 SETTABLEKS                       R20 R19 K39 ["destroy"]
      154 DUPCLOSURE                       R20 K45 [PROTO_73]
      155 CAPTURE                          VAL R19
      156 CAPTURE                          VAL R7
      157 CAPTURE                          VAL R6
      158 CAPTURE                          VAL R18
      159 CAPTURE                          VAL R11
      160 CAPTURE                          VAL R9
      161 CAPTURE                          VAL R3
      162 CAPTURE                          VAL R12
      163 CAPTURE                          VAL R1
      164 CAPTURE                          VAL R14
      165 CAPTURE                          VAL R13
      166 CAPTURE                          VAL R2
      167 CAPTURE                          VAL R5
      168 RETURN                           R20 1
