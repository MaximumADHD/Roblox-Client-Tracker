PROTO_0:
        0 LOADB                            R1 1
        1 JUMPIFEQKS                       R0 K0 ["single"] ; [+5]
        3 JUMPIFEQKS                       R0 K1 ["multi"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_1:
        0 LOADB                            R1 1
        1 JUMPIFEQKS                       R0 K0 ["single"] ; [+5]
        3 JUMPIFEQKS                       R0 K1 ["multi"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 JUMPIF                           R1 ; [+7]
        8 LOADB                            R1 0
        9 JUMPIFNOTEQKS                    R0 K2 ["invalid"] ; [+5]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K3 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
       14 CALL                             R1 0 1
       15 RETURN                           R1 1

PROTO_2:
        0 LOADB                            R1 1
        1 JUMPIFEQKS                       R0 K0 ["single"] ; [+5]
        3 JUMPIFEQKS                       R0 K1 ["multi"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 JUMPIF                           R1 ; [+7]
        8 LOADB                            R1 0
        9 JUMPIFNOTEQKS                    R0 K2 ["invalid"] ; [+5]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K3 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
       14 CALL                             R1 0 1
       15 JUMPIF                           R1 ; [+7]
       16 LOADB                            R1 0
       17 JUMPIFNOTEQKS                    R0 K4 ["none"] ; [+5]
       19 GETUPVAL                         R1 0
       20 GETTABLEKS                       R1 R1 K3 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
       22 CALL                             R1 0 1
       23 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFFlagGen3dTextureGenPersistPreferences"]
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+6]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["read"]
        8 GETUPVAL                         R1 2
        9 CALL                             R0 1 1
       10 RETURN                           R0 1
       11 NEWTABLE                         R0 0 0
       13 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFFlagGen3dTextureGenPersistPreferences"]
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+9]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["apply"]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K2 ["state"]
       11 GETUPVAL                         R2 3
       12 CALL                             R0 2 1
       13 RETURN                           R0 1
       14 GETUPVAL                         R0 2
       15 GETTABLEKS                       R0 R0 K2 ["state"]
       17 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["BindableEvent"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_8:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["BindableEvent"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_9:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["getFFlagGen3dMeshGen"]
        8 CALL                             R0 0 1
        9 JUMPIFNOT                        R0 ; [+13]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K0 ["current"]
       13 JUMPIFNOT                        R0 ; [+5]
       14 GETUPVAL                         R0 3
       15 NAMECALL                         R0 R0 K2 ["Fire"]
       17 CALL                             R0 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R0 4
       20 LOADB                            R1 1
       21 CALL                             R0 1 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R0 4
       24 DUPCLOSURE                       R1 K3 [PROTO_9]
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["ToggleActionTriggered"]
        5 JUMP                             ; [+6]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["PluginLoaderContext"]
        9 GETTABLEKS                       R1 R1 K2 ["actionTriggeredSignals"]
       11 GETTABLEN                        R0 R1 1
       12 JUMPIF                           R0 ; [+1]
       13 RETURN                           R0 0
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U6
       20 NAMECALL                         R1 R0 K3 ["Connect"]
       22 CALL                             R1 2 1
       23 NEWCLOSURE                       R2 P1
       24 CAPTURE                          VAL R1
       25 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NAMECALL                         R0 R0 K0 ["GetAsync"]
        8 CALL                             R0 2 1
        9 MOVE                             R1 R0
       10 JUMPIFNOT                        R1 ; [+1]
       11 GETTABLEN                        R1 R0 1
       12 JUMPIFNOT                        R1 ; [+4]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R3 R1 K1 ["Checked"]
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["Checkable"]
        2 JUMPIFNOTEQKB                    R1 FALSE ; [+6]
        4 GETUPVAL                         R1 0
        5 LOADB                            R2 0
        6 SETTABLEKS                       R2 R1 K1 ["current"]
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K2 ["getFFlagGen3dMeshGen"]
       12 CALL                             R1 0 1
       13 JUMPIFNOT                        R1 ; [+1]
       14 RETURN                           R0 0
       15 GETIMPORT                        R1 K5 [task.spawn]
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R2 2
        2 NAMECALL                         R0 R0 K0 ["BindToChangedAsync"]
        4 CALL                             R0 2 1
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U5
       11 NAMECALL                         R0 R0 K1 ["Connect"]
       13 CALL                             R0 2 1
       14 SETUPVAL                         R0 0
       15 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_17:
        0 LOADNIL                          R0
        1 GETIMPORT                        R1 K2 [task.spawn]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          REF R0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CALL                             R1 1 0
       11 NEWCLOSURE                       R1 P1
       12 CAPTURE                          REF R0
       13 CLOSEUPVALS                      R0
       14 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 2
        8 LOADB                            R1 0
        9 SETTABLEKS                       R1 R0 K0 ["current"]
       11 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1], ["Checked"] = False}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["Uri"]
        5 NAMECALL                         R0 R0 K4 ["UpdateAsync"]
        7 CALL                             R0 2 0
        8 GETUPVAL                         R0 2
        9 LOADB                            R1 0
       10 SETTABLEKS                       R1 R0 K5 ["current"]
       12 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getFFlagGen3dMeshGen"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+23]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["kind"]
        8 LOADB                            R0 1
        9 JUMPIFEQKS                       R1 K2 ["single"] ; [+5]
       11 JUMPIFEQKS                       R1 K3 ["multi"] ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 JUMPIFNOT                        R0 ; [+11]
       16 GETUPVAL                         R0 2
       17 GETTABLEKS                       R0 R0 K4 ["current"]
       19 JUMPIFNOT                        R0 ; [+7]
       20 GETUPVAL                         R0 3
       21 GETTABLEKS                       R0 R0 K4 ["current"]
       23 JUMPIF                           R0 ; [+3]
       24 GETUPVAL                         R0 4
       25 LOADB                            R1 0
       26 CALL                             R0 1 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R1 1
       29 GETTABLEKS                       R1 R1 K1 ["kind"]
       31 LOADB                            R0 1
       32 JUMPIFEQKS                       R1 K2 ["single"] ; [+5]
       34 JUMPIFEQKS                       R1 K3 ["multi"] ; [+2]
       36 LOADB                            R0 0 +1
       37 LOADB                            R0 1
       38 JUMPIF                           R0 ; [+8]
       39 LOADB                            R0 0
       40 JUMPIFNOTEQKS                    R1 K5 ["invalid"] ; [+6]
       42 GETUPVAL                         R2 0
       43 GETTABLEKS                       R2 R2 K6 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
       45 CALL                             R2 0 1
       46 MOVE                             R0 R2
       47 JUMPIF                           R0 ; [+4]
       48 GETUPVAL                         R0 2
       49 GETTABLEKS                       R0 R0 K4 ["current"]
       51 JUMPIF                           R0 ; [+1]
       52 RETURN                           R0 0
       53 GETUPVAL                         R0 0
       54 GETTABLEKS                       R0 R0 K7 ["getFFlagGen3dExclusivePopups"]
       56 CALL                             R0 0 1
       57 JUMPIFNOT                        R0 ; [+9]
       58 GETUPVAL                         R0 1
       59 GETTABLEKS                       R0 R0 K1 ["kind"]
       61 JUMPIFNOTEQKS                    R0 K5 ["invalid"] ; [+5]
       63 GETUPVAL                         R0 5
       64 LOADB                            R1 1
       65 SETTABLEKS                       R1 R0 K4 ["current"]
       67 GETUPVAL                         R0 6
       68 GETTABLEKS                       R0 R0 K4 ["current"]
       70 JUMPIFNOT                        R0 ; [+1]
       71 RETURN                           R0 0
       72 GETUPVAL                         R0 7
       73 LOADB                            R1 1
       74 SETTABLEKS                       R1 R0 K4 ["current"]
       76 GETUPVAL                         R0 6
       77 LOADB                            R1 1
       78 SETTABLEKS                       R1 R0 K4 ["current"]
       80 GETUPVAL                         R0 4
       81 LOADB                            R1 0
       82 CALL                             R0 1 0
       83 GETUPVAL                         R0 8
       84 GETTABLEKS                       R0 R0 K4 ["current"]
       86 JUMPIFNOT                        R0 ; [+8]
       87 GETIMPORT                        R0 K10 [task.spawn]
       89 NEWCLOSURE                       R1 P0
       90 CAPTURE                          UPVAL U9
       91 CAPTURE                          UPVAL U10
       92 CAPTURE                          UPVAL U6
       93 CALL                             R0 1 0
       94 RETURN                           R0 0
       95 GETUPVAL                         R0 6
       96 LOADB                            R1 0
       97 SETTABLEKS                       R1 R0 K4 ["current"]
       99 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Model"]
        3 GETTABLEKS                       R0 R0 K1 ["publish"]
        5 GETUPVAL                         R1 1
        6 DUPTABLE                         R2 K8 [{"visible", "selection", "generation", "activeGenerationUniqueIds", "referenceImage", "editSessionId"}]
        7 GETUPVAL                         R3 2
        8 JUMPIFNOT                        R3 ; [+4]
        9 GETUPVAL                         R4 3
       10 GETTABLEKS                       R4 R4 K9 ["current"]
       12 NOT                              R3 R4
       13 SETTABLEKS                       R3 R2 K2 ["visible"]
       15 GETUPVAL                         R3 4
       16 SETTABLEKS                       R3 R2 K3 ["selection"]
       18 GETUPVAL                         R3 5
       19 SETTABLEKS                       R3 R2 K4 ["generation"]
       21 GETUPVAL                         R3 6
       22 GETTABLEKS                       R3 R3 K10 ["activeUniqueIds"]
       24 SETTABLEKS                       R3 R2 K5 ["activeGenerationUniqueIds"]
       26 GETUPVAL                         R3 7
       27 GETTABLEKS                       R3 R3 K11 ["state"]
       29 SETTABLEKS                       R3 R2 K6 ["referenceImage"]
       31 GETUPVAL                         R3 8
       32 SETTABLEKS                       R3 R2 K7 ["editSessionId"]
       34 CALL                             R0 2 0
       35 RETURN                           R0 0

PROTO_22:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADB                            R3 1
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_23:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["isUpgradable"]
        7 JUMPIFNOTEQKB                    R2 TRUE ; [+5]
        9 GETUPVAL                         R2 1
       10 LOADB                            R3 1
       11 SETTABLE                         R3 R1 R2
       12 RETURN                           R1 1
       13 GETUPVAL                         R2 1
       14 LOADNIL                          R3
       15 SETTABLE                         R3 R1 R2
       16 RETURN                           R1 1

PROTO_24:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+33]
        7 GETTABLEKS                       R2 R1 K3 ["ok"]
        9 JUMPIFNOT                        R2 ; [+29]
       10 GETTABLEKS                       R3 R1 K4 ["selectedUniqueId"]
       12 FASTCALL1                        TYPEOF R3 ; [+2]
       13 GETIMPORT                        R2 K1 [typeof]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K5 ["string"] ; [+22]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K6 ["clearFor"]
       21 GETTABLEKS                       R3 R1 K4 ["selectedUniqueId"]
       23 CALL                             R2 1 0
       24 GETTABLEKS                       R2 R1 K7 ["isRevertible"]
       26 JUMPIFNOTEQKB                    R2 TRUE ; [+12]
       28 GETTABLEKS                       R2 R1 K4 ["selectedUniqueId"]
       30 GETUPVAL                         R3 1
       31 NEWCLOSURE                       R4 P0
       32 CAPTURE                          VAL R2
       33 CALL                             R3 1 0
       34 GETUPVAL                         R3 2
       35 NEWCLOSURE                       R4 P1
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R2
       38 CALL                             R3 1 0
       39 RETURN                           R0 0

PROTO_25:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_26:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_27:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+19]
        7 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+11]
       15 GETTABLEKS                       R2 R1 K3 ["selectedUniqueId"]
       17 GETUPVAL                         R3 0
       18 NEWCLOSURE                       R4 P0
       19 CAPTURE                          VAL R2
       20 CALL                             R3 1 0
       21 GETUPVAL                         R3 1
       22 NEWCLOSURE                       R4 P1
       23 CAPTURE                          VAL R2
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_28:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_29:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_30:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+19]
        7 GETTABLEKS                       R3 R1 K3 ["selectedUniqueId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+11]
       15 GETTABLEKS                       R2 R1 K3 ["selectedUniqueId"]
       17 GETUPVAL                         R3 0
       18 NEWCLOSURE                       R4 P0
       19 CAPTURE                          VAL R2
       20 CALL                             R3 1 0
       21 GETUPVAL                         R3 1
       22 NEWCLOSURE                       R4 P1
       23 CAPTURE                          VAL R2
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+2]
        6 GETUPVAL                         R0 1
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 2
        9 JUMPIFNOT                        R0 ; [+2]
       10 GETUPVAL                         R0 2
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Networking"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["InsertComplete"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 NAMECALL                         R1 R0 K2 ["OnGuestEvent"]
       14 CALL                             R1 3 2
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K3 ["TextureResultSettled"]
       18 NEWCLOSURE                       R6 P1
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 NAMECALL                         R3 R0 K2 ["OnGuestEvent"]
       23 CALL                             R3 3 2
       24 GETUPVAL                         R7 1
       25 GETTABLEKS                       R7 R7 K4 ["TextureUpgradeStarted"]
       27 NEWCLOSURE                       R8 P2
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          UPVAL U4
       30 NAMECALL                         R5 R0 K2 ["OnGuestEvent"]
       32 CALL                             R5 3 2
       33 NEWCLOSURE                       R7 P3
       34 CAPTURE                          VAL R2
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R6
       37 RETURN                           R7 1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["kind"]
        3 LOADB                            R0 1
        4 JUMPIFEQKS                       R1 K1 ["single"] ; [+5]
        6 JUMPIFEQKS                       R1 K2 ["multi"] ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 JUMPIF                           R0 ; [+8]
       11 LOADB                            R0 0
       12 JUMPIFNOTEQKS                    R1 K3 ["invalid"] ; [+6]
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K4 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
       17 CALL                             R2 0 1
       18 MOVE                             R0 R2
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K5 ["getFFlagGen3dMeshGen"]
       22 CALL                             R1 0 1
       23 JUMPIFNOT                        R1 ; [+1]
       24 RETURN                           R0 0
       25 GETUPVAL                         R1 1
       26 GETTABLEKS                       R1 R1 K6 ["getFFlagGen3dExclusivePopups"]
       28 CALL                             R1 0 1
       29 JUMPIFNOT                        R1 ; [+13]
       30 GETUPVAL                         R1 2
       31 GETTABLEKS                       R1 R1 K7 ["current"]
       33 JUMPIF                           R1 ; [+7]
       34 GETUPVAL                         R1 3
       35 JUMPIFNOT                        R1 ; [+15]
       36 GETUPVAL                         R1 0
       37 GETTABLEKS                       R1 R1 K0 ["kind"]
       39 JUMPIFEQKS                       R1 K8 ["none"] ; [+11]
       41 RETURN                           R0 0
       42 JUMP                             ; [+8]
       43 GETUPVAL                         R1 3
       44 JUMPIF                           R1 ; [+4]
       45 GETUPVAL                         R1 2
       46 GETTABLEKS                       R1 R1 K7 ["current"]
       48 JUMPIFNOT                        R1 ; [+2]
       49 JUMPIFNOT                        R0 ; [+1]
       50 RETURN                           R0 0
       51 GETUPVAL                         R1 4
       52 GETTABLEKS                       R1 R1 K9 ["clearAllExcept"]
       54 GETUPVAL                         R2 5
       55 GETTABLEKS                       R2 R2 K10 ["discardParkedSessions"]
       57 CALL                             R2 0 -1
       58 CALL                             R1 -1 0
       59 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1], ["Checked"] = False}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["Uri"]
        5 NAMECALL                         R0 R0 K4 ["UpdateAsync"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Fire"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["current"]
        7 JUMPIFNOT                        R0 ; [+13]
        8 GETUPVAL                         R0 2
        9 LOADB                            R1 0
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 3
       12 GETTABLEKS                       R0 R0 K1 ["current"]
       14 JUMPIFNOT                        R0 ; [+6]
       15 GETIMPORT                        R0 K4 [task.spawn]
       17 NEWCLOSURE                       R1 P0
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          UPVAL U5
       20 CALL                             R0 1 0
       21 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["startGeneration"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 GETUPVAL                         R7 1
        6 GETTABLEKS                       R7 R7 K1 ["getContent"]
        8 CALL                             R7 0 1
        9 MOVE                             R8 R2
       10 MOVE                             R9 R3
       11 CALL                             R4 5 0
       12 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setPrompt"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_38:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K3 ["model"]
        7 RETURN                           R1 1

PROTO_39:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setModel"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["getFFlagGen3dTextureGenPersistPreferences"]
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+10]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K2 ["writeModel"]
       13 GETUPVAL                         R2 3
       14 MOVE                             R3 R0
       15 CALL                             R1 2 0
       16 GETUPVAL                         R1 4
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          VAL R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_40:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K3 ["autoSelectView"]
        7 RETURN                           R1 1

PROTO_41:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setAutoSelectView"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["getFFlagGen3dTextureGenPersistPreferences"]
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+10]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K2 ["writeAutoSelectView"]
       13 GETUPVAL                         R2 3
       14 MOVE                             R3 R0
       15 CALL                             R1 2 0
       16 GETUPVAL                         R1 4
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          VAL R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_42:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K3 ["keepExistingUv"]
        7 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setKeepExistingUv"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["getFFlagGen3dTextureGenPersistPreferences"]
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+10]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K2 ["writeKeepExistingUv"]
       13 GETUPVAL                         R2 3
       14 MOVE                             R3 R0
       15 CALL                             R1 2 0
       16 GETUPVAL                         R1 4
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          VAL R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["pickSlot"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancel"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["startBatch"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 GETUPVAL                         R5 1
        6 GETTABLEKS                       R5 R5 K1 ["getContent"]
        8 CALL                             R5 0 -1
        9 CALL                             R2 -1 0
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K2 ["setPrompt"]
       13 LOADK                            R3 K3 [""]
       14 CALL                             R2 1 0
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K4 ["clear"]
       18 CALL                             R2 0 0
       19 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1], ["Checked"] = True}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["Uri"]
        5 NAMECALL                         R0 R0 K4 ["UpdateAsync"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+13]
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 1
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["current"]
       10 JUMPIFNOT                        R0 ; [+6]
       11 GETIMPORT                        R0 K3 [task.spawn]
       13 NEWCLOSURE                       R1 P0
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+29]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 JUMPIF                           R0 ; [+25]
        8 GETUPVAL                         R0 2
        9 LOADB                            R1 1
       10 SETTABLEKS                       R1 R0 K0 ["current"]
       12 GETUPVAL                         R0 3
       13 NAMECALL                         R0 R0 K1 ["Fire"]
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K0 ["current"]
       19 JUMPIFNOT                        R0 ; [+13]
       20 GETUPVAL                         R0 4
       21 LOADB                            R1 0
       22 CALL                             R0 1 0
       23 GETUPVAL                         R0 5
       24 GETTABLEKS                       R0 R0 K0 ["current"]
       26 JUMPIFNOT                        R0 ; [+6]
       27 GETIMPORT                        R0 K4 [task.spawn]
       29 NEWCLOSURE                       R1 P0
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          UPVAL U7
       32 CALL                             R0 1 0
       33 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pick"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clear"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_53:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 NEWTABLE                         R1 0 11
        9 GETUPVAL                         R2 6
       10 GETTABLEKS                       R2 R2 K0 ["Model"]
       12 GETTABLEKS                       R2 R2 K1 ["onIntent"]
       14 GETUPVAL                         R3 7
       15 GETUPVAL                         R4 8
       16 GETTABLEKS                       R4 R4 K2 ["StartGeneration"]
       18 NEWCLOSURE                       R5 P1
       19 CAPTURE                          UPVAL U9
       20 CAPTURE                          UPVAL U10
       21 CALL                             R2 3 1
       22 GETUPVAL                         R3 6
       23 GETTABLEKS                       R3 R3 K0 ["Model"]
       25 GETTABLEKS                       R3 R3 K1 ["onIntent"]
       27 GETUPVAL                         R4 7
       28 GETUPVAL                         R5 8
       29 GETTABLEKS                       R5 R5 K3 ["SetPrompt"]
       31 NEWCLOSURE                       R6 P2
       32 CAPTURE                          UPVAL U9
       33 CALL                             R3 3 1
       34 GETUPVAL                         R4 6
       35 GETTABLEKS                       R4 R4 K0 ["Model"]
       37 GETTABLEKS                       R4 R4 K1 ["onIntent"]
       39 GETUPVAL                         R5 7
       40 GETUPVAL                         R6 8
       41 GETTABLEKS                       R6 R6 K4 ["SetModel"]
       43 NEWCLOSURE                       R7 P3
       44 CAPTURE                          UPVAL U9
       45 CAPTURE                          UPVAL U11
       46 CAPTURE                          UPVAL U12
       47 CAPTURE                          UPVAL U7
       48 CAPTURE                          UPVAL U13
       49 CALL                             R4 3 1
       50 GETUPVAL                         R5 6
       51 GETTABLEKS                       R5 R5 K0 ["Model"]
       53 GETTABLEKS                       R5 R5 K1 ["onIntent"]
       55 GETUPVAL                         R6 7
       56 GETUPVAL                         R7 8
       57 GETTABLEKS                       R7 R7 K5 ["SetAutoSelectView"]
       59 NEWCLOSURE                       R8 P4
       60 CAPTURE                          UPVAL U9
       61 CAPTURE                          UPVAL U11
       62 CAPTURE                          UPVAL U12
       63 CAPTURE                          UPVAL U7
       64 CAPTURE                          UPVAL U13
       65 CALL                             R5 3 1
       66 GETUPVAL                         R6 6
       67 GETTABLEKS                       R6 R6 K0 ["Model"]
       69 GETTABLEKS                       R6 R6 K1 ["onIntent"]
       71 GETUPVAL                         R7 7
       72 GETUPVAL                         R8 8
       73 GETTABLEKS                       R8 R8 K6 ["SetKeepExistingUv"]
       75 NEWCLOSURE                       R9 P5
       76 CAPTURE                          UPVAL U9
       77 CAPTURE                          UPVAL U11
       78 CAPTURE                          UPVAL U12
       79 CAPTURE                          UPVAL U7
       80 CAPTURE                          UPVAL U13
       81 CALL                             R6 3 1
       82 GETUPVAL                         R7 6
       83 GETTABLEKS                       R7 R7 K0 ["Model"]
       85 GETTABLEKS                       R7 R7 K1 ["onIntent"]
       87 GETUPVAL                         R8 7
       88 GETUPVAL                         R9 8
       89 GETTABLEKS                       R9 R9 K7 ["PickSlot"]
       91 NEWCLOSURE                       R10 P6
       92 CAPTURE                          UPVAL U9
       93 CALL                             R7 3 1
       94 GETUPVAL                         R8 6
       95 GETTABLEKS                       R8 R8 K0 ["Model"]
       97 GETTABLEKS                       R8 R8 K1 ["onIntent"]
       99 GETUPVAL                         R9 7
      100 GETUPVAL                         R10 8
      101 GETTABLEKS                       R10 R10 K8 ["Cancel"]
      103 NEWCLOSURE                       R11 P7
      104 CAPTURE                          UPVAL U9
      105 CALL                             R8 3 1
      106 GETUPVAL                         R9 6
      107 GETTABLEKS                       R9 R9 K0 ["Model"]
      109 GETTABLEKS                       R9 R9 K1 ["onIntent"]
      111 GETUPVAL                         R10 7
      112 GETUPVAL                         R11 8
      113 GETTABLEKS                       R11 R11 K9 ["StartBatch"]
      115 NEWCLOSURE                       R12 P8
      116 CAPTURE                          UPVAL U14
      117 CAPTURE                          UPVAL U10
      118 CAPTURE                          UPVAL U9
      119 CALL                             R9 3 1
      120 GETUPVAL                         R10 6
      121 GETTABLEKS                       R10 R10 K0 ["Model"]
      123 GETTABLEKS                       R10 R10 K1 ["onIntent"]
      125 GETUPVAL                         R11 7
      126 GETUPVAL                         R12 8
      127 GETTABLEKS                       R12 R12 K10 ["Open"]
      129 NEWCLOSURE                       R13 P9
      130 CAPTURE                          UPVAL U1
      131 CAPTURE                          UPVAL U2
      132 CAPTURE                          UPVAL U3
      133 CAPTURE                          UPVAL U4
      134 CAPTURE                          UPVAL U5
      135 CALL                             R10 3 1
      136 GETUPVAL                         R11 6
      137 GETTABLEKS                       R11 R11 K0 ["Model"]
      139 GETTABLEKS                       R11 R11 K1 ["onIntent"]
      141 GETUPVAL                         R12 7
      142 GETUPVAL                         R13 8
      143 GETTABLEKS                       R13 R13 K11 ["Close"]
      145 MOVE                             R14 R0
      146 CALL                             R11 3 1
      147 GETUPVAL                         R12 6
      148 GETTABLEKS                       R12 R12 K0 ["Model"]
      150 GETTABLEKS                       R12 R12 K1 ["onIntent"]
      152 GETUPVAL                         R13 7
      153 GETUPVAL                         R14 8
      154 GETTABLEKS                       R14 R14 K12 ["Hide"]
      156 NEWCLOSURE                       R15 P10
      157 CAPTURE                          UPVAL U1
      158 CAPTURE                          UPVAL U15
      159 CAPTURE                          UPVAL U16
      160 CAPTURE                          UPVAL U0
      161 CAPTURE                          UPVAL U2
      162 CAPTURE                          UPVAL U3
      163 CAPTURE                          UPVAL U4
      164 CAPTURE                          UPVAL U5
      165 CALL                             R12 3 -1
      166 SETLIST                          R1 R2 -1 [1]
      168 MOVE                             R3 R1
      169 GETUPVAL                         R4 6
      170 GETTABLEKS                       R4 R4 K0 ["Model"]
      172 GETTABLEKS                       R4 R4 K1 ["onIntent"]
      174 GETUPVAL                         R5 7
      175 GETUPVAL                         R6 8
      176 GETTABLEKS                       R6 R6 K13 ["PickReferenceImage"]
      178 NEWCLOSURE                       R7 P11
      179 CAPTURE                          UPVAL U10
      180 CALL                             R4 3 -1
      181 FASTCALL                         TABLE_INSERT ; [+2]
      182 GETIMPORT                        R2 K16 [table.insert]
      184 CALL                             R2 -1 0
      185 MOVE                             R3 R1
      186 GETUPVAL                         R4 6
      187 GETTABLEKS                       R4 R4 K0 ["Model"]
      189 GETTABLEKS                       R4 R4 K1 ["onIntent"]
      191 GETUPVAL                         R5 7
      192 GETUPVAL                         R6 8
      193 GETTABLEKS                       R6 R6 K17 ["ClearReferenceImage"]
      195 NEWCLOSURE                       R7 P12
      196 CAPTURE                          UPVAL U10
      197 CALL                             R4 3 -1
      198 FASTCALL                         TABLE_INSERT ; [+2]
      199 GETIMPORT                        R2 K16 [table.insert]
      201 CALL                             R2 -1 0
      202 NEWCLOSURE                       R2 P13
      203 CAPTURE                          VAL R1
      204 RETURN                           R2 1

PROTO_54:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+34]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["ResultActions"]
        5 GETTABLEKS                       R3 R3 K1 ["Revert"]
        7 JUMPIFNOTEQ                      R1 R3 ; [+5]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K2 ["RevertTextureResult"]
       12 JUMP                             ; [+14]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K0 ["ResultActions"]
       16 GETTABLEKS                       R3 R3 K3 ["Upgrade"]
       18 JUMPIFNOTEQ                      R1 R3 ; [+5]
       20 GETUPVAL                         R2 2
       21 GETTABLEKS                       R2 R2 K4 ["UpgradeTextureResult"]
       23 JUMP                             ; [+3]
       24 GETUPVAL                         R2 2
       25 GETTABLEKS                       R2 R2 K5 ["AcceptTextureResult"]
       27 GETUPVAL                         R3 0
       28 MOVE                             R5 R2
       29 LOADNIL                          R6
       30 DUPTABLE                         R7 K7 [{"selectedUniqueId"}]
       31 SETTABLEKS                       R0 R7 K6 ["selectedUniqueId"]
       33 NAMECALL                         R3 R3 K8 ["FireHost"]
       35 CALL                             R3 4 0
       36 RETURN                           R0 0

PROTO_55:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_56:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 0
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_57:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADB                            R3 1
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_58:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIFEQKNIL                     R1 ; [+2]
        4 RETURN                           R0 1
        5 GETIMPORT                        R1 K2 [table.clone]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 0
       10 DUPTABLE                         R3 K12 [{["stage"] = "Idle", ["requestId"] = "", ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"]}]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K7 ["prompt"]
       14 SETTABLEKS                       R4 R3 K7 ["prompt"]
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K8 ["model"]
       19 SETTABLEKS                       R4 R3 K8 ["model"]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K9 ["autoSelectView"]
       24 SETTABLEKS                       R4 R3 K9 ["autoSelectView"]
       26 GETUPVAL                         R4 1
       27 GETTABLEKS                       R4 R4 K10 ["keepExistingUv"]
       29 SETTABLEKS                       R4 R3 K10 ["keepExistingUv"]
       31 NEWTABLE                         R4 0 0
       33 SETTABLEKS                       R4 R3 K11 ["slots"]
       35 SETTABLE                         R3 R1 R2
       36 RETURN                           R1 1

PROTO_59:
        0 GETTABLEKS                       R2 R1 K0 ["isRevertible"]
        2 JUMPIFNOT                        R2 ; [+4]
        3 GETUPVAL                         R2 0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R2 1 0
        7 GETTABLEKS                       R2 R1 K1 ["textureGenerationId"]
        9 JUMPIFNOT                        R2 ; [+15]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K2 ["sessionsRef"]
       13 GETTABLEKS                       R3 R3 K3 ["current"]
       15 GETTABLE                         R2 R3 R0
       16 JUMPIFNOTEQKNIL                  R2 ; [+8]
       18 GETUPVAL                         R2 2
       19 MOVE                             R3 R0
       20 GETTABLEKS                       R4 R1 K1 ["textureGenerationId"]
       22 MOVE                             R5 R1
       23 CALL                             R2 3 0
       24 RETURN                           R0 0
       25 GETTABLEKS                       R2 R1 K4 ["texturePreviewId"]
       27 JUMPIFNOT                        R2 ; [+15]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K2 ["sessionsRef"]
       31 GETTABLEKS                       R3 R3 K3 ["current"]
       33 GETTABLE                         R2 R3 R0
       34 JUMPIFNOTEQKNIL                  R2 ; [+8]
       36 GETUPVAL                         R2 3
       37 MOVE                             R3 R0
       38 GETTABLEKS                       R4 R1 K4 ["texturePreviewId"]
       40 MOVE                             R5 R1
       41 CALL                             R2 3 0
       42 RETURN                           R0 0
       43 GETUPVAL                         R2 4
       44 NEWCLOSURE                       R3 P1
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R1
       47 CALL                             R2 1 0
       48 RETURN                           R0 0

PROTO_60:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADB                            R3 1
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_61:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 1
        5 GETIMPORT                        R2 K2 [table.clone]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K3 ["prompt"]
       12 SETTABLEKS                       R3 R2 K3 ["prompt"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K4 ["model"]
       17 JUMPIFEQKS                       R4 K5 [""] ; [+5]
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K4 ["model"]
       22 JUMP                             ; [+2]
       23 GETTABLEKS                       R3 R1 K4 ["model"]
       25 SETTABLEKS                       R3 R2 K4 ["model"]
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K6 ["autoSelectView"]
       30 SETTABLEKS                       R3 R2 K6 ["autoSelectView"]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K7 ["keepExistingUv"]
       35 SETTABLEKS                       R3 R2 K7 ["keepExistingUv"]
       37 GETTABLEKS                       R5 R1 K10 ["restoreCount"]
       39 ORK                              R4 R5 K9 [0]
       40 ADDK                             R3 R4 K8 [1]
       41 SETTABLEKS                       R3 R2 K10 ["restoreCount"]
       43 GETIMPORT                        R3 K2 [table.clone]
       45 MOVE                             R4 R0
       46 CALL                             R3 1 1
       47 GETUPVAL                         R4 0
       48 SETTABLE                         R2 R3 R4
       49 RETURN                           R3 1

PROTO_62:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["sessionsRef"]
        3 GETTABLEKS                       R3 R3 K1 ["current"]
        5 GETTABLE                         R2 R3 R0
        6 JUMPIFNOT                        R2 ; [+11]
        7 GETTABLEKS                       R4 R2 K2 ["stage"]
        9 JUMPIFEQKS                       R4 K3 ["GeneratingTexture"] ; [+5]
       11 GETTABLEKS                       R4 R2 K2 ["stage"]
       13 JUMPIFNOTEQKS                    R4 K4 ["Inserting"] ; [+4]
       15 GETTABLEKS                       R3 R2 K5 ["textureGenerationId"]
       17 JUMP                             ; [+1]
       18 LOADNIL                          R3
       19 GETTABLEKS                       R4 R1 K6 ["isRevertible"]
       21 JUMPIFNOT                        R4 ; [+4]
       22 GETUPVAL                         R4 1
       23 NEWCLOSURE                       R5 P0
       24 CAPTURE                          VAL R0
       25 CALL                             R4 1 0
       26 GETUPVAL                         R4 2
       27 GETTABLEKS                       R4 R4 K7 ["getTexturePreviewId"]
       29 MOVE                             R5 R2
       30 CALL                             R4 1 1
       31 GETTABLEKS                       R5 R1 K5 ["textureGenerationId"]
       33 JUMPIFNOT                        R5 ; [+15]
       34 GETTABLEKS                       R5 R1 K5 ["textureGenerationId"]
       36 JUMPIFEQ                         R5 R3 ; [+44]
       38 GETUPVAL                         R5 3
       39 MOVE                             R6 R0
       40 LOADB                            R7 1
       41 CALL                             R5 2 0
       42 GETUPVAL                         R5 4
       43 MOVE                             R6 R0
       44 GETTABLEKS                       R7 R1 K5 ["textureGenerationId"]
       46 MOVE                             R8 R1
       47 CALL                             R5 3 0
       48 JUMP                             ; [+32]
       49 GETTABLEKS                       R5 R1 K8 ["texturePreviewId"]
       51 JUMPIFNOT                        R5 ; [+16]
       52 GETTABLEKS                       R5 R1 K8 ["texturePreviewId"]
       54 JUMPIFNOTEQ                      R5 R4 ; [+2]
       56 JUMPIFNOT                        R3 ; [+24]
       57 GETUPVAL                         R5 3
       58 MOVE                             R6 R0
       59 LOADB                            R7 1
       60 CALL                             R5 2 0
       61 GETUPVAL                         R5 5
       62 MOVE                             R6 R0
       63 GETTABLEKS                       R7 R1 K8 ["texturePreviewId"]
       65 MOVE                             R8 R1
       66 CALL                             R5 3 0
       67 JUMP                             ; [+13]
       68 JUMPIFNOT                        R2 ; [+12]
       69 GETTABLEKS                       R5 R2 K2 ["stage"]
       71 JUMPIFEQKS                       R5 K9 ["Idle"] ; [+9]
       73 GETTABLEKS                       R5 R2 K2 ["stage"]
       75 JUMPIFEQKS                       R5 K10 ["Failed"] ; [+5]
       77 GETUPVAL                         R5 3
       78 MOVE                             R6 R0
       79 LOADB                            R7 1
       80 CALL                             R5 2 0
       81 GETUPVAL                         R5 6
       82 NEWCLOSURE                       R6 P1
       83 CAPTURE                          VAL R0
       84 CAPTURE                          VAL R1
       85 CALL                             R5 1 0
       86 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["TARGET_ID_ATTRIBUTE"]
        3 GETTABLE                         R2 R1 R3
        4 FASTCALL1                        TYPEOF R2 ; [+3]
        5 MOVE                             R5 R2
        6 GETIMPORT                        R4 K2 [typeof]
        8 CALL                             R4 1 1
        9 JUMPIFNOTEQKS                    R4 K3 ["string"] ; [+8]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K4 ["sessionsRef"]
       14 GETTABLEKS                       R4 R4 K5 ["current"]
       16 GETTABLE                         R3 R4 R2
       17 JUMP                             ; [+1]
       18 LOADNIL                          R3
       19 JUMPIFNOT                        R3 ; [+19]
       20 GETTABLEKS                       R4 R3 K6 ["stage"]
       22 JUMPIFEQKS                       R4 K7 ["Idle"] ; [+16]
       24 GETTABLEKS                       R4 R3 K6 ["stage"]
       26 JUMPIFEQKS                       R4 K8 ["Failed"] ; [+12]
       28 FASTCALL1                        TYPEOF R2 ; [+3]
       29 MOVE                             R5 R2
       30 GETIMPORT                        R4 K2 [typeof]
       32 CALL                             R4 1 1
       33 JUMPIFNOTEQKS                    R4 K3 ["string"] ; [+5]
       35 GETUPVAL                         R4 2
       36 MOVE                             R5 R2
       37 LOADB                            R6 1
       38 CALL                             R4 2 0
       39 RETURN                           R0 0

PROTO_64:
        0 JUMPIFNOTEQKNIL                  R0 ; [+6]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["current"]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 JUMPIFNOTEQKNIL                  R0 ; [+2]
       10 LOADB                            R3 0 +1
       11 LOADB                            R3 1
       12 SETTABLEKS                       R3 R2 K0 ["current"]
       14 GETUPVAL                         R2 1
       15 JUMPIFNOTEQKNIL                  R0 ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_65:
        0 DUPTABLE                         R0 K8 [{"sessions", "revertibleUniqueIds", "upgradableUniqueIds", "settleResult", "popupClosed", "discardSession", "restoreForm", "restoreProgress"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["sessions"]
        4 SETTABLEKS                       R1 R0 K0 ["sessions"]
        6 GETUPVAL                         R1 1
        7 SETTABLEKS                       R1 R0 K1 ["revertibleUniqueIds"]
        9 GETUPVAL                         R1 2
       10 SETTABLEKS                       R1 R0 K2 ["upgradableUniqueIds"]
       12 GETUPVAL                         R1 3
       13 SETTABLEKS                       R1 R0 K3 ["settleResult"]
       15 GETUPVAL                         R1 4
       16 GETTABLEKS                       R1 R1 K9 ["Event"]
       18 SETTABLEKS                       R1 R0 K4 ["popupClosed"]
       20 GETUPVAL                         R1 5
       21 SETTABLEKS                       R1 R0 K5 ["discardSession"]
       23 GETUPVAL                         R1 6
       24 SETTABLEKS                       R1 R0 K6 ["restoreForm"]
       26 GETUPVAL                         R1 7
       27 SETTABLEKS                       R1 R0 K7 ["restoreProgress"]
       29 RETURN                           R0 1

PROTO_66:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useState"]
        5 LOADB                            R3 0
        6 CALL                             R2 1 2
        7 GETUPVAL                         R4 1
        8 CALL                             R4 0 1
        9 GETUPVAL                         R5 2
       10 CALL                             R5 0 1
       11 GETTABLEKS                       R7 R4 K3 ["uniqueId"]
       13 ORK                              R6 R7 K2 [""]
       14 GETUPVAL                         R7 3
       15 CALL                             R7 0 1
       16 GETUPVAL                         R8 4
       17 MOVE                             R9 R6
       18 MOVE                             R10 R7
       19 CALL                             R8 2 1
       20 GETUPVAL                         R9 5
       21 MOVE                             R10 R7
       22 CALL                             R9 1 1
       23 GETUPVAL                         R10 0
       24 GETTABLEKS                       R10 R10 K4 ["useMemo"]
       26 NEWCLOSURE                       R11 P0
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          VAL R1
       29 NEWTABLE                         R12 0 1
       31 MOVE                             R13 R1
       32 SETLIST                          R12 R13 1 [1]
       34 CALL                             R10 2 1
       35 GETUPVAL                         R11 7
       36 MOVE                             R12 R10
       37 MOVE                             R13 R6
       38 CALL                             R11 2 1
       39 GETUPVAL                         R12 0
       40 GETTABLEKS                       R12 R12 K1 ["useState"]
       42 NEWCLOSURE                       R13 P1
       43 CAPTURE                          UPVAL U8
       44 CAPTURE                          UPVAL U9
       45 CAPTURE                          VAL R1
       46 CALL                             R12 1 2
       47 GETUPVAL                         R14 0
       48 GETTABLEKS                       R14 R14 K4 ["useMemo"]
       50 NEWCLOSURE                       R15 P2
       51 CAPTURE                          UPVAL U8
       52 CAPTURE                          UPVAL U9
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R12
       55 NEWTABLE                         R16 0 2
       57 GETTABLEKS                       R17 R8 K5 ["state"]
       59 MOVE                             R18 R12
       60 SETLIST                          R16 R17 2 [1]
       62 CALL                             R14 2 1
       63 GETUPVAL                         R15 0
       64 GETTABLEKS                       R15 R15 K4 ["useMemo"]
       66 NEWCLOSURE                       R16 P3
       67 CAPTURE                          VAL R1
       68 NEWTABLE                         R17 0 1
       70 MOVE                             R18 R1
       71 SETLIST                          R17 R18 1 [1]
       73 CALL                             R15 2 1
       74 GETUPVAL                         R16 0
       75 GETTABLEKS                       R16 R16 K4 ["useMemo"]
       77 DUPCLOSURE                       R17 K6 [PROTO_7]
       78 NEWTABLE                         R18 0 0
       80 CALL                             R16 2 1
       81 GETTABLEKS                       R17 R16 K7 ["Event"]
       83 GETUPVAL                         R18 0
       84 GETTABLEKS                       R18 R18 K4 ["useMemo"]
       86 DUPCLOSURE                       R19 K8 [PROTO_8]
       87 NEWTABLE                         R20 0 0
       89 CALL                             R18 2 1
       90 GETUPVAL                         R19 0
       91 GETTABLEKS                       R19 R19 K1 ["useState"]
       93 NEWTABLE                         R20 0 0
       95 CALL                             R19 1 2
       96 GETUPVAL                         R21 0
       97 GETTABLEKS                       R21 R21 K1 ["useState"]
       99 NEWTABLE                         R22 0 0
      101 CALL                             R21 1 2
      102 GETUPVAL                         R23 0
      103 GETTABLEKS                       R23 R23 K9 ["useRef"]
      105 LOADB                            R24 0
      106 CALL                             R23 1 1
      107 SETTABLEKS                       R2 R23 K10 ["current"]
      109 GETUPVAL                         R24 0
      110 GETTABLEKS                       R24 R24 K9 ["useRef"]
      112 LOADB                            R25 0
      113 CALL                             R24 1 1
      114 GETUPVAL                         R25 0
      115 GETTABLEKS                       R25 R25 K9 ["useRef"]
      117 LOADB                            R26 0
      118 CALL                             R25 1 1
      119 GETUPVAL                         R26 0
      120 GETTABLEKS                       R26 R26 K9 ["useRef"]
      122 LOADB                            R27 0
      123 CALL                             R26 1 1
      124 GETUPVAL                         R27 0
      125 GETTABLEKS                       R27 R27 K9 ["useRef"]
      127 LOADB                            R28 1
      128 CALL                             R27 1 1
      129 GETUPVAL                         R28 0
      130 GETTABLEKS                       R28 R28 K9 ["useRef"]
      132 LOADB                            R29 0
      133 CALL                             R28 1 1
      134 GETTABLEKS                       R30 R4 K11 ["kind"]
      136 LOADB                            R29 1
      137 JUMPIFEQKS                       R30 K12 ["single"] ; [+5]
      139 JUMPIFEQKS                       R30 K13 ["multi"] ; [+2]
      141 LOADB                            R29 0 +1
      142 LOADB                            R29 1
      143 JUMPIF                           R29 ; [+8]
      144 LOADB                            R29 0
      145 JUMPIFNOTEQKS                    R30 K14 ["invalid"] ; [+6]
      147 GETUPVAL                         R31 10
      148 GETTABLEKS                       R31 R31 K15 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
      150 CALL                             R31 0 1
      151 MOVE                             R29 R31
      152 JUMPIF                           R29 ; [+8]
      153 LOADB                            R29 0
      154 JUMPIFNOTEQKS                    R30 K16 ["none"] ; [+6]
      156 GETUPVAL                         R31 10
      157 GETTABLEKS                       R31 R31 K15 ["getFFlagGen3dTextureGenKeepPopupOnInvalidSelection"]
      159 CALL                             R31 0 1
      160 MOVE                             R29 R31
      161 SETTABLEKS                       R29 R28 K10 ["current"]
      163 GETUPVAL                         R29 0
      164 GETTABLEKS                       R29 R29 K9 ["useRef"]
      166 LOADB                            R30 0
      167 CALL                             R29 1 1
      168 GETTABLEKS                       R31 R4 K11 ["kind"]
      170 LOADB                            R30 1
      171 JUMPIFEQKS                       R31 K12 ["single"] ; [+5]
      173 JUMPIFEQKS                       R31 K13 ["multi"] ; [+2]
      175 LOADB                            R30 0 +1
      176 LOADB                            R30 1
      177 SETTABLEKS                       R30 R29 K10 ["current"]
      179 GETUPVAL                         R30 0
      180 GETTABLEKS                       R30 R30 K9 ["useRef"]
      182 LOADB                            R31 0
      183 CALL                             R30 1 1
      184 GETUPVAL                         R31 0
      185 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      187 NEWCLOSURE                       R32 P6
      188 CAPTURE                          UPVAL U11
      189 CAPTURE                          VAL R0
      190 CAPTURE                          VAL R28
      191 CAPTURE                          UPVAL U10
      192 CAPTURE                          VAL R29
      193 CAPTURE                          VAL R16
      194 CAPTURE                          VAL R3
      195 NEWTABLE                         R33 0 1
      197 GETUPVAL                         R35 11
      198 JUMPIFNOT                        R35 ; [+3]
      199 GETTABLEKS                       R34 R0 K18 ["ToggleActionTriggered"]
      201 JUMP                             ; [+2]
      202 GETTABLEKS                       R34 R0 K19 ["PluginLoaderContext"]
      204 SETLIST                          R33 R34 1 [1]
      206 CALL                             R31 2 0
      207 GETUPVAL                         R31 0
      208 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      210 NEWCLOSURE                       R32 P7
      211 CAPTURE                          VAL R15
      212 CAPTURE                          UPVAL U12
      213 CAPTURE                          VAL R27
      214 CAPTURE                          UPVAL U10
      215 CAPTURE                          VAL R3
      216 NEWTABLE                         R33 0 1
      218 MOVE                             R34 R15
      219 SETLIST                          R33 R34 1 [1]
      221 CALL                             R31 2 0
      222 GETUPVAL                         R31 0
      223 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      225 NEWCLOSURE                       R32 P8
      226 CAPTURE                          VAL R2
      227 CAPTURE                          VAL R24
      228 CAPTURE                          VAL R26
      229 NEWTABLE                         R33 0 1
      231 MOVE                             R34 R2
      232 SETLIST                          R33 R34 1 [1]
      234 CALL                             R31 2 0
      235 GETUPVAL                         R31 0
      236 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      238 NEWCLOSURE                       R32 P9
      239 CAPTURE                          UPVAL U10
      240 CAPTURE                          VAL R4
      241 CAPTURE                          VAL R23
      242 CAPTURE                          VAL R30
      243 CAPTURE                          VAL R3
      244 CAPTURE                          VAL R26
      245 CAPTURE                          VAL R25
      246 CAPTURE                          VAL R24
      247 CAPTURE                          VAL R27
      248 CAPTURE                          VAL R15
      249 CAPTURE                          UPVAL U12
      250 NEWTABLE                         R33 0 2
      252 MOVE                             R34 R4
      253 MOVE                             R35 R15
      254 SETLIST                          R33 R34 2 [1]
      256 CALL                             R31 2 0
      257 GETUPVAL                         R31 0
      258 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      260 NEWCLOSURE                       R32 P10
      261 CAPTURE                          UPVAL U13
      262 CAPTURE                          VAL R1
      263 CAPTURE                          VAL R2
      264 CAPTURE                          VAL R24
      265 CAPTURE                          VAL R4
      266 CAPTURE                          VAL R14
      267 CAPTURE                          VAL R7
      268 CAPTURE                          VAL R11
      269 CAPTURE                          VAL R5
      270 NEWTABLE                         R33 0 7
      272 MOVE                             R34 R2
      273 MOVE                             R35 R4
      274 MOVE                             R36 R14
      275 GETTABLEKS                       R37 R7 K20 ["activeUniqueIds"]
      277 GETTABLEKS                       R38 R11 K5 ["state"]
      279 MOVE                             R39 R5
      280 MOVE                             R40 R1
      281 SETLIST                          R33 R34 7 [1]
      283 CALL                             R31 2 0
      284 GETUPVAL                         R31 0
      285 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      287 NEWCLOSURE                       R32 P11
      288 CAPTURE                          VAL R0
      289 CAPTURE                          UPVAL U14
      290 CAPTURE                          VAL R11
      291 CAPTURE                          VAL R20
      292 CAPTURE                          VAL R22
      293 NEWTABLE                         R33 0 2
      295 GETTABLEKS                       R34 R0 K21 ["Networking"]
      297 GETTABLEKS                       R35 R11 K22 ["clearFor"]
      299 SETLIST                          R33 R34 2 [1]
      301 CALL                             R31 2 0
      302 GETUPVAL                         R31 0
      303 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      305 NEWCLOSURE                       R32 P12
      306 CAPTURE                          VAL R4
      307 CAPTURE                          UPVAL U10
      308 CAPTURE                          VAL R26
      309 CAPTURE                          VAL R2
      310 CAPTURE                          VAL R11
      311 CAPTURE                          VAL R8
      312 NEWTABLE                         R33 0 4
      314 MOVE                             R34 R2
      315 GETTABLEKS                       R35 R4 K11 ["kind"]
      317 GETTABLEKS                       R36 R8 K23 ["discardParkedSessions"]
      319 GETTABLEKS                       R37 R11 K24 ["clearAllExcept"]
      321 SETLIST                          R33 R34 4 [1]
      323 CALL                             R31 2 0
      324 GETUPVAL                         R31 0
      325 GETTABLEKS                       R31 R31 K17 ["useEffect"]
      327 NEWCLOSURE                       R32 P13
      328 CAPTURE                          VAL R18
      329 CAPTURE                          VAL R23
      330 CAPTURE                          VAL R3
      331 CAPTURE                          VAL R27
      332 CAPTURE                          VAL R15
      333 CAPTURE                          UPVAL U12
      334 CAPTURE                          UPVAL U13
      335 CAPTURE                          VAL R1
      336 CAPTURE                          UPVAL U15
      337 CAPTURE                          VAL R8
      338 CAPTURE                          VAL R11
      339 CAPTURE                          UPVAL U8
      340 CAPTURE                          UPVAL U9
      341 CAPTURE                          VAL R13
      342 CAPTURE                          VAL R9
      343 CAPTURE                          VAL R24
      344 CAPTURE                          VAL R26
      345 NEWTABLE                         R33 0 13
      347 MOVE                             R34 R1
      348 MOVE                             R35 R15
      349 GETTABLEKS                       R36 R8 K25 ["startGeneration"]
      351 GETTABLEKS                       R37 R8 K26 ["setPrompt"]
      353 GETTABLEKS                       R38 R8 K27 ["setModel"]
      355 GETTABLEKS                       R39 R8 K28 ["setAutoSelectView"]
      357 GETTABLEKS                       R40 R8 K29 ["setKeepExistingUv"]
      359 GETTABLEKS                       R41 R8 K30 ["pickSlot"]
      361 GETTABLEKS                       R42 R8 K31 ["cancel"]
      363 GETTABLEKS                       R43 R9 K32 ["startBatch"]
      365 GETTABLEKS                       R44 R11 K33 ["getContent"]
      367 GETTABLEKS                       R45 R11 K34 ["pick"]
      369 GETTABLEKS                       R46 R11 K35 ["clear"]
      371 SETLIST                          R33 R34 13 [1]
      373 CALL                             R31 2 0
      374 GETTABLEKS                       R31 R0 K21 ["Networking"]
      376 GETUPVAL                         R32 0
      377 GETTABLEKS                       R32 R32 K36 ["useCallback"]
      379 NEWCLOSURE                       R33 P14
      380 CAPTURE                          VAL R31
      381 CAPTURE                          UPVAL U16
      382 CAPTURE                          UPVAL U14
      383 NEWTABLE                         R34 0 1
      385 MOVE                             R35 R31
      386 SETLIST                          R34 R35 1 [1]
      388 CALL                             R32 2 1
      389 GETTABLEKS                       R33 R7 K37 ["setSessions"]
      391 GETTABLEKS                       R34 R11 K22 ["clearFor"]
      393 GETUPVAL                         R35 0
      394 GETTABLEKS                       R35 R35 K36 ["useCallback"]
      396 NEWCLOSURE                       R36 P15
      397 CAPTURE                          VAL R33
      398 CAPTURE                          VAL R34
      399 NEWTABLE                         R37 0 2
      401 MOVE                             R38 R33
      402 MOVE                             R39 R34
      403 SETLIST                          R37 R38 2 [1]
      405 CALL                             R35 2 1
      406 GETTABLEKS                       R36 R8 K38 ["resumePreviews"]
      408 GETTABLEKS                       R37 R8 K39 ["resumeTexture"]
      410 GETUPVAL                         R38 0
      411 GETTABLEKS                       R38 R38 K36 ["useCallback"]
      413 NEWCLOSURE                       R39 P16
      414 CAPTURE                          VAL R20
      415 CAPTURE                          VAL R7
      416 CAPTURE                          VAL R37
      417 CAPTURE                          VAL R36
      418 CAPTURE                          VAL R33
      419 NEWTABLE                         R40 0 4
      421 MOVE                             R41 R33
      422 MOVE                             R42 R36
      423 MOVE                             R43 R37
      424 GETTABLEKS                       R44 R7 K40 ["sessionsRef"]
      426 SETLIST                          R40 R41 4 [1]
      428 CALL                             R38 2 1
      429 GETTABLEKS                       R39 R8 K41 ["cancelFor"]
      431 GETUPVAL                         R40 0
      432 GETTABLEKS                       R40 R40 K36 ["useCallback"]
      434 NEWCLOSURE                       R41 P17
      435 CAPTURE                          VAL R7
      436 CAPTURE                          VAL R20
      437 CAPTURE                          UPVAL U17
      438 CAPTURE                          VAL R39
      439 CAPTURE                          VAL R37
      440 CAPTURE                          VAL R36
      441 CAPTURE                          VAL R33
      442 NEWTABLE                         R42 0 5
      444 GETTABLEKS                       R43 R7 K40 ["sessionsRef"]
      446 MOVE                             R44 R39
      447 MOVE                             R45 R37
      448 MOVE                             R46 R36
      449 MOVE                             R47 R33
      450 SETLIST                          R42 R43 5 [1]
      452 CALL                             R40 2 1
      453 GETUPVAL                         R41 0
      454 GETTABLEKS                       R41 R41 K36 ["useCallback"]
      456 NEWCLOSURE                       R42 P18
      457 CAPTURE                          UPVAL U18
      458 CAPTURE                          VAL R7
      459 CAPTURE                          VAL R39
      460 NEWTABLE                         R43 0 2
      462 GETTABLEKS                       R44 R7 K40 ["sessionsRef"]
      464 MOVE                             R45 R39
      465 SETLIST                          R43 R44 2 [1]
      467 CALL                             R41 2 1
      468 GETUPVAL                         R42 0
      469 GETTABLEKS                       R42 R42 K36 ["useCallback"]
      471 NEWCLOSURE                       R43 P19
      472 CAPTURE                          VAL R30
      473 CAPTURE                          VAL R3
      474 NEWTABLE                         R44 0 0
      476 CALL                             R42 2 1
      477 GETUPVAL                         R43 0
      478 GETTABLEKS                       R43 R43 K4 ["useMemo"]
      480 NEWCLOSURE                       R44 P20
      481 CAPTURE                          VAL R7
      482 CAPTURE                          VAL R19
      483 CAPTURE                          VAL R21
      484 CAPTURE                          VAL R32
      485 CAPTURE                          VAL R18
      486 CAPTURE                          VAL R35
      487 CAPTURE                          VAL R38
      488 CAPTURE                          VAL R40
      489 NEWTABLE                         R45 0 8
      491 GETTABLEKS                       R46 R7 K42 ["sessions"]
      493 MOVE                             R47 R19
      494 MOVE                             R48 R21
      495 MOVE                             R49 R32
      496 MOVE                             R50 R18
      497 MOVE                             R51 R35
      498 MOVE                             R52 R38
      499 MOVE                             R53 R40
      500 SETLIST                          R45 R46 8 [1]
      502 CALL                             R43 2 1
      503 GETUPVAL                         R44 10
      504 GETTABLEKS                       R44 R44 K43 ["getFFlagGen3dMeshGen"]
      506 CALL                             R44 0 1
      507 JUMPIFNOT                        R44 ; [+44]
      508 GETUPVAL                         R44 0
      509 GETTABLEKS                       R44 R44 K44 ["createElement"]
      511 GETUPVAL                         R45 17
      512 GETTABLEKS                       R45 R45 K45 ["Context"]
      514 GETTABLEKS                       R45 R45 K46 ["Provider"]
      516 DUPTABLE                         R46 K48 [{"value"}]
      517 SETTABLEKS                       R43 R46 K47 ["value"]
      519 DUPTABLE                         R47 K50 [{"Sessions"}]
      520 GETUPVAL                         R48 0
      521 GETTABLEKS                       R48 R48 K44 ["createElement"]
      523 GETUPVAL                         R49 19
      524 DUPTABLE                         R50 K58 [{"Plugin", "Channel", "EditSessionId", "StartTriggered", "NewAttributes", "Session", "PublishPanel", "SessionEnded"}]
      525 SETTABLEKS                       R1 R50 K0 ["Plugin"]
      527 GETUPVAL                         R51 13
      528 GETTABLEKS                       R51 R51 K59 ["BoxSessions"]
      530 SETTABLEKS                       R51 R50 K51 ["Channel"]
      532 SETTABLEKS                       R5 R50 K52 ["EditSessionId"]
      534 SETTABLEKS                       R17 R50 K53 ["StartTriggered"]
      536 GETUPVAL                         R51 20
      537 SETTABLEKS                       R51 R50 K54 ["NewAttributes"]
      539 GETUPVAL                         R51 17
      540 GETTABLEKS                       R51 R51 K55 ["Session"]
      542 SETTABLEKS                       R51 R50 K55 ["Session"]
      544 SETTABLEKS                       R42 R50 K56 ["PublishPanel"]
      546 SETTABLEKS                       R41 R50 K57 ["SessionEnded"]
      548 CALL                             R48 2 1
      549 SETTABLEKS                       R48 R47 K49 ["Sessions"]
      551 CALL                             R44 3 1
      552 RETURN                           R44 1

PROTO_67:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Provider"]
        6 DUPTABLE                         R3 K3 [{"value"}]
        7 GETTABLEKS                       R4 R0 K4 ["Networking"]
        9 SETTABLEKS                       R4 R3 K2 ["value"]
       11 DUPTABLE                         R4 K6 [{"Inner"}]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K0 ["createElement"]
       15 GETUPVAL                         R6 2
       16 DUPTABLE                         R7 K10 [{"Plugin", "PluginLoaderContext", "ToggleActionTriggered", "Networking"}]
       17 GETTABLEKS                       R8 R0 K7 ["Plugin"]
       19 SETTABLEKS                       R8 R7 K7 ["Plugin"]
       21 GETTABLEKS                       R8 R0 K8 ["PluginLoaderContext"]
       23 SETTABLEKS                       R8 R7 K8 ["PluginLoaderContext"]
       25 GETTABLEKS                       R8 R0 K9 ["ToggleActionTriggered"]
       27 SETTABLEKS                       R8 R7 K9 ["ToggleActionTriggered"]
       29 GETTABLEKS                       R8 R0 K4 ["Networking"]
       31 SETTABLEKS                       R8 R7 K4 ["Networking"]
       33 CALL                             R5 2 1
       34 SETTABLEKS                       R5 R4 K5 ["Inner"]
       36 CALL                             R1 3 -1
       37 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Util"]
       30 GETTABLEKS                       R4 R4 K11 ["StudioUri"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K13 ["Contexts"]
       38 GETTABLEKS                       R6 R6 K14 ["NetworkingContext"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K12 ["Src"]
       45 GETTABLEKS                       R7 R7 K10 ["Util"]
       47 GETTABLEKS                       R7 R7 K15 ["CrossDMViewModel"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K12 ["Src"]
       54 GETTABLEKS                       R8 R8 K16 ["Networking"]
       56 GETTABLEKS                       R8 R8 K17 ["Events"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K5 [require]
       61 GETTABLEKS                       R9 R0 K12 ["Src"]
       63 GETTABLEKS                       R9 R9 K18 ["Hooks"]
       65 GETTABLEKS                       R9 R9 K19 ["useSelection"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K5 [require]
       70 GETTABLEKS                       R10 R0 K12 ["Src"]
       72 GETTABLEKS                       R10 R10 K18 ["Hooks"]
       74 GETTABLEKS                       R10 R10 K20 ["useHostSessionId"]
       76 CALL                             R9 1 1
       77 GETIMPORT                        R10 K5 [require]
       79 GETTABLEKS                       R11 R0 K12 ["Src"]
       81 GETTABLEKS                       R11 R11 K18 ["Hooks"]
       83 GETTABLEKS                       R11 R11 K21 ["useGeneration"]
       85 CALL                             R10 1 1
       86 GETIMPORT                        R11 K5 [require]
       88 GETTABLEKS                       R12 R0 K12 ["Src"]
       90 GETTABLEKS                       R12 R12 K18 ["Hooks"]
       92 GETTABLEKS                       R12 R12 K22 ["useBatchGeneration"]
       94 CALL                             R11 1 1
       95 GETIMPORT                        R12 K5 [require]
       97 GETTABLEKS                       R13 R0 K12 ["Src"]
       99 GETTABLEKS                       R13 R13 K18 ["Hooks"]
      101 GETTABLEKS                       R13 R13 K23 ["useGenerationSessions"]
      103 CALL                             R12 1 1
      104 GETIMPORT                        R13 K5 [require]
      106 GETTABLEKS                       R14 R0 K12 ["Src"]
      108 GETTABLEKS                       R14 R14 K18 ["Hooks"]
      110 GETTABLEKS                       R14 R14 K24 ["useReferenceImage"]
      112 CALL                             R13 1 1
      113 GETIMPORT                        R14 K5 [require]
      115 GETTABLEKS                       R15 R0 K12 ["Src"]
      117 GETTABLEKS                       R15 R15 K25 ["Guest"]
      119 GETTABLEKS                       R15 R15 K26 ["createReferenceImageService"]
      121 CALL                             R14 1 1
      122 GETIMPORT                        R15 K5 [require]
      124 GETTABLEKS                       R16 R0 K12 ["Src"]
      126 GETTABLEKS                       R16 R16 K27 ["Standalone"]
      128 GETTABLEKS                       R16 R16 K28 ["BoxSessions"]
      130 CALL                             R15 1 1
      131 GETIMPORT                        R16 K5 [require]
      133 GETTABLEKS                       R17 R0 K12 ["Src"]
      135 GETTABLEKS                       R17 R17 K10 ["Util"]
      137 GETTABLEKS                       R17 R17 K29 ["BoxSessionsViewModel"]
      139 CALL                             R16 1 1
      140 GETIMPORT                        R17 K5 [require]
      142 GETTABLEKS                       R18 R0 K12 ["Src"]
      144 GETTABLEKS                       R18 R18 K10 ["Util"]
      146 GETTABLEKS                       R18 R18 K30 ["TextureGenPreferences"]
      148 CALL                             R17 1 1
      149 GETIMPORT                        R18 K5 [require]
      151 GETTABLEKS                       R19 R0 K12 ["Src"]
      153 GETTABLEKS                       R19 R19 K27 ["Standalone"]
      155 GETTABLEKS                       R19 R19 K31 ["TextureGenSessions"]
      157 CALL                             R18 1 1
      158 GETIMPORT                        R19 K5 [require]
      160 GETTABLEKS                       R20 R0 K12 ["Src"]
      162 GETTABLEKS                       R20 R20 K32 ["Host"]
      164 GETTABLEKS                       R20 R20 K33 ["createModelBoxes"]
      166 CALL                             R19 1 1
      167 GETIMPORT                        R20 K5 [require]
      169 GETTABLEKS                       R21 R0 K12 ["Src"]
      171 GETTABLEKS                       R21 R21 K34 ["Types"]
      173 CALL                             R20 1 1
      174 GETIMPORT                        R21 K5 [require]
      176 GETTABLEKS                       R22 R0 K35 ["Bin"]
      178 GETTABLEKS                       R22 R22 K36 ["Common"]
      180 GETTABLEKS                       R22 R22 K37 ["defineLuaFlags"]
      182 CALL                             R21 1 1
      183 GETTABLEKS                       R22 R21 K38 ["getFFlagGen3dUseActionsDirectly"]
      185 CALL                             R22 0 1
      186 GETIMPORT                        R23 K41 [table.freeze]
      188 NEWTABLE                         R24 0 0
      190 CALL                             R23 1 1
      191 GETTABLEKS                       R24 R6 K42 ["Intents"]
      193 GETTABLEKS                       R25 R4 K43 ["fromAction"]
      195 LOADK                            R26 K2 ["Gen3d"]
      196 LOADK                            R27 K44 ["Toggle"]
      197 CALL                             R25 2 1
      198 DUPCLOSURE                       R26 K45 [PROTO_0]
      199 DUPCLOSURE                       R27 K46 [PROTO_1]
      200 CAPTURE                          VAL R21
      201 DUPCLOSURE                       R28 K47 [PROTO_2]
      202 CAPTURE                          VAL R21
      203 DUPCLOSURE                       R29 K48 [PROTO_66]
      204 CAPTURE                          VAL R2
      205 CAPTURE                          VAL R8
      206 CAPTURE                          VAL R9
      207 CAPTURE                          VAL R12
      208 CAPTURE                          VAL R10
      209 CAPTURE                          VAL R11
      210 CAPTURE                          VAL R14
      211 CAPTURE                          VAL R13
      212 CAPTURE                          VAL R1
      213 CAPTURE                          VAL R17
      214 CAPTURE                          VAL R21
      215 CAPTURE                          VAL R22
      216 CAPTURE                          VAL R25
      217 CAPTURE                          VAL R6
      218 CAPTURE                          VAL R7
      219 CAPTURE                          VAL R24
      220 CAPTURE                          VAL R16
      221 CAPTURE                          VAL R18
      222 CAPTURE                          VAL R19
      223 CAPTURE                          VAL R15
      224 CAPTURE                          VAL R23
      225 DUPCLOSURE                       R30 K49 [PROTO_67]
      226 CAPTURE                          VAL R2
      227 CAPTURE                          VAL R5
      228 CAPTURE                          VAL R29
      229 RETURN                           R30 1
