PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_1:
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

PROTO_2:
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

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getFFlagGen3dToggleActionUpdateAsync"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+5]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["current"]
        8 JUMPIF                           R0 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 2
       11 DUPCLOSURE                       R1 K2 [PROTO_4]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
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
       18 NAMECALL                         R1 R0 K3 ["Connect"]
       20 CALL                             R1 2 1
       21 NEWCLOSURE                       R2 P1
       22 CAPTURE                          VAL R1
       23 RETURN                           R2 1

PROTO_8:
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

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFFlagGen3dToggleActionUpdateAsync"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R2 R0 K1 ["Checkable"]
        6 JUMPIFNOTEQKB                    R2 FALSE ; [+7]
        8 JUMPIFNOT                        R1 ; [+4]
        9 GETUPVAL                         R2 1
       10 LOADB                            R3 0
       11 SETTABLEKS                       R3 R2 K2 ["current"]
       13 RETURN                           R0 0
       14 JUMPIF                           R1 ; [+5]
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R3 R0 K3 ["Checked"]
       18 CALL                             R2 1 0
       19 RETURN                           R0 0
       20 GETIMPORT                        R2 K6 [task.spawn]
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U2
       26 CALL                             R2 1 0
       27 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R2 2
        2 NAMECALL                         R0 R0 K0 ["BindToChangedAsync"]
        4 CALL                             R0 2 1
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 NAMECALL                         R0 R0 K1 ["Connect"]
       13 CALL                             R0 2 1
       14 SETUPVAL                         R0 0
       15 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_12:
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

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_15:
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

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["kind"]
        3 LOADB                            R1 1
        4 JUMPIFEQKS                       R0 K1 ["single"] ; [+5]
        6 JUMPIFEQKS                       R0 K2 ["multi"] ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 JUMPIF                           R1 ; [+4]
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K3 ["current"]
       14 JUMPIF                           R2 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 2
       17 GETTABLEKS                       R2 R2 K4 ["getFFlagGen3dToggleActionUpdateAsync"]
       19 CALL                             R2 0 1
       20 JUMPIF                           R2 ; [+11]
       21 GETUPVAL                         R2 3
       22 LOADB                            R3 1
       23 SETTABLEKS                       R3 R2 K3 ["current"]
       25 GETIMPORT                        R2 K7 [task.spawn]
       27 NEWCLOSURE                       R3 P0
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          UPVAL U5
       30 CALL                             R2 1 0
       31 RETURN                           R0 0
       32 GETUPVAL                         R2 6
       33 GETTABLEKS                       R2 R2 K3 ["current"]
       35 JUMPIFNOT                        R2 ; [+1]
       36 RETURN                           R0 0
       37 GETUPVAL                         R2 3
       38 LOADB                            R3 1
       39 SETTABLEKS                       R3 R2 K3 ["current"]
       41 GETUPVAL                         R2 6
       42 LOADB                            R3 1
       43 SETTABLEKS                       R3 R2 K3 ["current"]
       45 GETUPVAL                         R2 7
       46 LOADB                            R3 0
       47 CALL                             R2 1 0
       48 GETUPVAL                         R2 8
       49 GETTABLEKS                       R2 R2 K3 ["current"]
       51 JUMPIFNOT                        R2 ; [+8]
       52 GETIMPORT                        R2 K7 [task.spawn]
       54 NEWCLOSURE                       R3 P1
       55 CAPTURE                          UPVAL U4
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          UPVAL U6
       58 CALL                             R2 1 0
       59 RETURN                           R0 0
       60 GETUPVAL                         R2 6
       61 LOADB                            R3 0
       62 SETTABLEKS                       R3 R2 K3 ["current"]
       64 RETURN                           R0 0

PROTO_17:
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

PROTO_18:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+18]
        7 GETTABLEKS                       R2 R1 K3 ["ok"]
        9 JUMPIFNOT                        R2 ; [+14]
       10 GETTABLEKS                       R3 R1 K4 ["selectedUniqueId"]
       12 FASTCALL1                        TYPEOF R3 ; [+2]
       13 GETIMPORT                        R2 K1 [typeof]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K5 ["string"] ; [+7]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K6 ["clearFor"]
       21 GETTABLEKS                       R3 R1 K4 ["selectedUniqueId"]
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Networking"]
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["getFFlagTextureGenReferenceImage"]
        7 CALL                             R1 0 1
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K2 ["InsertComplete"]
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          UPVAL U3
       15 NAMECALL                         R1 R0 K3 ["OnGuestEvent"]
       17 CALL                             R1 3 2
       18 NEWCLOSURE                       R3 P1
       19 CAPTURE                          VAL R2
       20 RETURN                           R3 1

PROTO_21:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["kind"]
        4 JUMPIFEQKS                       R1 K1 ["single"] ; [+8]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["kind"]
        9 JUMPIFEQKS                       R1 K2 ["multi"] ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 GETUPVAL                         R1 1
       14 JUMPIFNOT                        R1 ; [+2]
       15 JUMPIFNOT                        R0 ; [+1]
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K3 ["clearAllExcept"]
       20 GETUPVAL                         R2 3
       21 GETTABLEKS                       R2 R2 K4 ["discardParkedSessions"]
       23 CALL                             R2 0 -1
       24 CALL                             R1 -1 0
       25 RETURN                           R0 0

PROTO_22:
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

PROTO_23:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setPrompt"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K3 ["model"]
        7 RETURN                           R1 1

PROTO_25:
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

PROTO_26:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K3 ["autoSelectView"]
        7 RETURN                           R1 1

PROTO_27:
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

PROTO_28:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K3 ["keepExistingUv"]
        7 RETURN                           R1 1

PROTO_29:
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

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["pickSlot"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancel"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_32:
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

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1], ["Checked"] = True}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["Uri"]
        5 NAMECALL                         R0 R0 K4 ["UpdateAsync"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+12]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["getFFlagGen3dToggleActionUpdateAsync"]
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+7]
        9 GETIMPORT                        R0 K4 [task.spawn]
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CALL                             R0 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K0 ["current"]
       19 JUMPIF                           R0 ; [+13]
       20 GETUPVAL                         R0 4
       21 LOADB                            R1 1
       22 CALL                             R0 1 0
       23 GETUPVAL                         R0 5
       24 GETTABLEKS                       R0 R0 K0 ["current"]
       26 JUMPIFNOT                        R0 ; [+6]
       27 GETIMPORT                        R0 K4 [task.spawn]
       29 NEWCLOSURE                       R1 P1
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          UPVAL U3
       32 CALL                             R0 1 0
       33 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1], ["Checked"] = False}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["Uri"]
        5 NAMECALL                         R0 R0 K4 ["UpdateAsync"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+12]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["getFFlagGen3dToggleActionUpdateAsync"]
        7 CALL                             R0 0 1
        8 JUMPIF                           R0 ; [+7]
        9 GETIMPORT                        R0 K4 [task.spawn]
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CALL                             R0 1 0
       15 RETURN                           R0 0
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
       29 NEWCLOSURE                       R1 P1
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          UPVAL U3
       32 CALL                             R0 1 0
       33 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pick"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clear"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_42:
        0 NEWTABLE                         R0 0 10
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["Model"]
        5 GETTABLEKS                       R1 R1 K1 ["onIntent"]
        7 GETUPVAL                         R2 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["StartGeneration"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CALL                             R1 3 1
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K0 ["Model"]
       18 GETTABLEKS                       R2 R2 K1 ["onIntent"]
       20 GETUPVAL                         R3 1
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K3 ["SetPrompt"]
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          UPVAL U3
       26 CALL                             R2 3 1
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K0 ["Model"]
       30 GETTABLEKS                       R3 R3 K1 ["onIntent"]
       32 GETUPVAL                         R4 1
       33 GETUPVAL                         R5 2
       34 GETTABLEKS                       R5 R5 K4 ["SetModel"]
       36 NEWCLOSURE                       R6 P2
       37 CAPTURE                          UPVAL U3
       38 CAPTURE                          UPVAL U5
       39 CAPTURE                          UPVAL U6
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          UPVAL U7
       42 CALL                             R3 3 1
       43 GETUPVAL                         R4 0
       44 GETTABLEKS                       R4 R4 K0 ["Model"]
       46 GETTABLEKS                       R4 R4 K1 ["onIntent"]
       48 GETUPVAL                         R5 1
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K5 ["SetAutoSelectView"]
       52 NEWCLOSURE                       R7 P3
       53 CAPTURE                          UPVAL U3
       54 CAPTURE                          UPVAL U5
       55 CAPTURE                          UPVAL U6
       56 CAPTURE                          UPVAL U1
       57 CAPTURE                          UPVAL U7
       58 CALL                             R4 3 1
       59 GETUPVAL                         R5 0
       60 GETTABLEKS                       R5 R5 K0 ["Model"]
       62 GETTABLEKS                       R5 R5 K1 ["onIntent"]
       64 GETUPVAL                         R6 1
       65 GETUPVAL                         R7 2
       66 GETTABLEKS                       R7 R7 K6 ["SetKeepExistingUv"]
       68 NEWCLOSURE                       R8 P4
       69 CAPTURE                          UPVAL U3
       70 CAPTURE                          UPVAL U5
       71 CAPTURE                          UPVAL U6
       72 CAPTURE                          UPVAL U1
       73 CAPTURE                          UPVAL U7
       74 CALL                             R5 3 1
       75 GETUPVAL                         R6 0
       76 GETTABLEKS                       R6 R6 K0 ["Model"]
       78 GETTABLEKS                       R6 R6 K1 ["onIntent"]
       80 GETUPVAL                         R7 1
       81 GETUPVAL                         R8 2
       82 GETTABLEKS                       R8 R8 K7 ["PickSlot"]
       84 NEWCLOSURE                       R9 P5
       85 CAPTURE                          UPVAL U3
       86 CALL                             R6 3 1
       87 GETUPVAL                         R7 0
       88 GETTABLEKS                       R7 R7 K0 ["Model"]
       90 GETTABLEKS                       R7 R7 K1 ["onIntent"]
       92 GETUPVAL                         R8 1
       93 GETUPVAL                         R9 2
       94 GETTABLEKS                       R9 R9 K8 ["Cancel"]
       96 NEWCLOSURE                       R10 P6
       97 CAPTURE                          UPVAL U3
       98 CALL                             R7 3 1
       99 GETUPVAL                         R8 0
      100 GETTABLEKS                       R8 R8 K0 ["Model"]
      102 GETTABLEKS                       R8 R8 K1 ["onIntent"]
      104 GETUPVAL                         R9 1
      105 GETUPVAL                         R10 2
      106 GETTABLEKS                       R10 R10 K9 ["StartBatch"]
      108 NEWCLOSURE                       R11 P7
      109 CAPTURE                          UPVAL U8
      110 CAPTURE                          UPVAL U4
      111 CAPTURE                          UPVAL U3
      112 CALL                             R8 3 1
      113 GETUPVAL                         R9 0
      114 GETTABLEKS                       R9 R9 K0 ["Model"]
      116 GETTABLEKS                       R9 R9 K1 ["onIntent"]
      118 GETUPVAL                         R10 1
      119 GETUPVAL                         R11 2
      120 GETTABLEKS                       R11 R11 K10 ["Open"]
      122 NEWCLOSURE                       R12 P8
      123 CAPTURE                          UPVAL U9
      124 CAPTURE                          UPVAL U10
      125 CAPTURE                          UPVAL U11
      126 CAPTURE                          UPVAL U12
      127 CAPTURE                          UPVAL U13
      128 CAPTURE                          UPVAL U14
      129 CALL                             R9 3 1
      130 GETUPVAL                         R10 0
      131 GETTABLEKS                       R10 R10 K0 ["Model"]
      133 GETTABLEKS                       R10 R10 K1 ["onIntent"]
      135 GETUPVAL                         R11 1
      136 GETUPVAL                         R12 2
      137 GETTABLEKS                       R12 R12 K11 ["Close"]
      139 NEWCLOSURE                       R13 P9
      140 CAPTURE                          UPVAL U9
      141 CAPTURE                          UPVAL U10
      142 CAPTURE                          UPVAL U11
      143 CAPTURE                          UPVAL U12
      144 CAPTURE                          UPVAL U13
      145 CAPTURE                          UPVAL U14
      146 CALL                             R10 3 -1
      147 SETLIST                          R0 R1 -1 [1]
      149 GETUPVAL                         R1 10
      150 GETTABLEKS                       R1 R1 K12 ["getFFlagTextureGenReferenceImage"]
      152 CALL                             R1 0 1
      153 JUMPIFNOT                        R1 ; [+34]
      154 MOVE                             R2 R0
      155 GETUPVAL                         R3 0
      156 GETTABLEKS                       R3 R3 K0 ["Model"]
      158 GETTABLEKS                       R3 R3 K1 ["onIntent"]
      160 GETUPVAL                         R4 1
      161 GETUPVAL                         R5 2
      162 GETTABLEKS                       R5 R5 K13 ["PickReferenceImage"]
      164 NEWCLOSURE                       R6 P10
      165 CAPTURE                          UPVAL U4
      166 CALL                             R3 3 -1
      167 FASTCALL                         TABLE_INSERT ; [+2]
      168 GETIMPORT                        R1 K16 [table.insert]
      170 CALL                             R1 -1 0
      171 MOVE                             R2 R0
      172 GETUPVAL                         R3 0
      173 GETTABLEKS                       R3 R3 K0 ["Model"]
      175 GETTABLEKS                       R3 R3 K1 ["onIntent"]
      177 GETUPVAL                         R4 1
      178 GETUPVAL                         R5 2
      179 GETTABLEKS                       R5 R5 K17 ["ClearReferenceImage"]
      181 NEWCLOSURE                       R6 P11
      182 CAPTURE                          UPVAL U4
      183 CALL                             R3 3 -1
      184 FASTCALL                         TABLE_INSERT ; [+2]
      185 GETIMPORT                        R1 K16 [table.insert]
      187 CALL                             R1 -1 0
      188 NEWCLOSURE                       R1 P12
      189 CAPTURE                          VAL R0
      190 RETURN                           R1 1

PROTO_43:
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
       75 GETTABLEKS                       R16 R16 K6 ["useRef"]
       77 LOADB                            R17 0
       78 CALL                             R16 1 1
       79 SETTABLEKS                       R2 R16 K7 ["current"]
       81 GETUPVAL                         R17 0
       82 GETTABLEKS                       R17 R17 K6 ["useRef"]
       84 LOADB                            R18 0
       85 CALL                             R17 1 1
       86 GETUPVAL                         R18 0
       87 GETTABLEKS                       R18 R18 K6 ["useRef"]
       89 LOADB                            R19 0
       90 CALL                             R18 1 1
       91 GETUPVAL                         R19 0
       92 GETTABLEKS                       R19 R19 K6 ["useRef"]
       94 LOADB                            R20 1
       95 CALL                             R19 1 1
       96 GETUPVAL                         R20 0
       97 GETTABLEKS                       R20 R20 K6 ["useRef"]
       99 LOADB                            R21 0
      100 CALL                             R20 1 1
      101 LOADB                            R21 1
      102 GETTABLEKS                       R22 R4 K8 ["kind"]
      104 JUMPIFEQKS                       R22 K9 ["single"] ; [+7]
      106 GETTABLEKS                       R22 R4 K8 ["kind"]
      108 JUMPIFEQKS                       R22 K10 ["multi"] ; [+2]
      110 LOADB                            R21 0 +1
      111 LOADB                            R21 1
      112 SETTABLEKS                       R21 R20 K7 ["current"]
      114 GETUPVAL                         R21 0
      115 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      117 NEWCLOSURE                       R22 P4
      118 CAPTURE                          UPVAL U10
      119 CAPTURE                          VAL R0
      120 CAPTURE                          UPVAL U11
      121 CAPTURE                          VAL R20
      122 CAPTURE                          VAL R3
      123 NEWTABLE                         R23 0 1
      125 GETUPVAL                         R25 10
      126 JUMPIFNOT                        R25 ; [+3]
      127 GETTABLEKS                       R24 R0 K12 ["ToggleActionTriggered"]
      129 JUMP                             ; [+2]
      130 GETTABLEKS                       R24 R0 K13 ["PluginLoaderContext"]
      132 SETLIST                          R23 R24 1 [1]
      134 CALL                             R21 2 0
      135 GETUPVAL                         R21 0
      136 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      138 NEWCLOSURE                       R22 P5
      139 CAPTURE                          VAL R15
      140 CAPTURE                          UPVAL U12
      141 CAPTURE                          UPVAL U11
      142 CAPTURE                          VAL R19
      143 CAPTURE                          VAL R3
      144 NEWTABLE                         R23 0 1
      146 MOVE                             R24 R15
      147 SETLIST                          R23 R24 1 [1]
      149 CALL                             R21 2 0
      150 GETUPVAL                         R21 0
      151 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      153 NEWCLOSURE                       R22 P6
      154 CAPTURE                          VAL R2
      155 CAPTURE                          VAL R17
      156 NEWTABLE                         R23 0 1
      158 MOVE                             R24 R2
      159 SETLIST                          R23 R24 1 [1]
      161 CALL                             R21 2 0
      162 GETUPVAL                         R21 0
      163 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      165 NEWCLOSURE                       R22 P7
      166 CAPTURE                          VAL R4
      167 CAPTURE                          VAL R16
      168 CAPTURE                          UPVAL U11
      169 CAPTURE                          VAL R17
      170 CAPTURE                          VAL R15
      171 CAPTURE                          UPVAL U12
      172 CAPTURE                          VAL R18
      173 CAPTURE                          VAL R3
      174 CAPTURE                          VAL R19
      175 NEWTABLE                         R23 0 2
      177 MOVE                             R24 R4
      178 MOVE                             R25 R15
      179 SETLIST                          R23 R24 2 [1]
      181 CALL                             R21 2 0
      182 GETUPVAL                         R21 0
      183 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      185 NEWCLOSURE                       R22 P8
      186 CAPTURE                          UPVAL U13
      187 CAPTURE                          VAL R1
      188 CAPTURE                          VAL R2
      189 CAPTURE                          VAL R17
      190 CAPTURE                          VAL R4
      191 CAPTURE                          VAL R14
      192 CAPTURE                          VAL R7
      193 CAPTURE                          VAL R11
      194 CAPTURE                          VAL R5
      195 NEWTABLE                         R23 0 7
      197 MOVE                             R24 R2
      198 MOVE                             R25 R4
      199 MOVE                             R26 R14
      200 GETTABLEKS                       R27 R7 K14 ["activeUniqueIds"]
      202 GETTABLEKS                       R28 R11 K5 ["state"]
      204 MOVE                             R29 R5
      205 MOVE                             R30 R1
      206 SETLIST                          R23 R24 7 [1]
      208 CALL                             R21 2 0
      209 GETUPVAL                         R21 0
      210 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      212 NEWCLOSURE                       R22 P9
      213 CAPTURE                          VAL R0
      214 CAPTURE                          UPVAL U11
      215 CAPTURE                          UPVAL U14
      216 CAPTURE                          VAL R11
      217 NEWTABLE                         R23 0 2
      219 GETTABLEKS                       R24 R0 K15 ["Networking"]
      221 GETTABLEKS                       R25 R11 K16 ["clearFor"]
      223 SETLIST                          R23 R24 2 [1]
      225 CALL                             R21 2 0
      226 GETUPVAL                         R21 0
      227 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      229 NEWCLOSURE                       R22 P10
      230 CAPTURE                          VAL R4
      231 CAPTURE                          VAL R2
      232 CAPTURE                          VAL R11
      233 CAPTURE                          VAL R8
      234 NEWTABLE                         R23 0 4
      236 MOVE                             R24 R2
      237 GETTABLEKS                       R25 R4 K8 ["kind"]
      239 GETTABLEKS                       R26 R8 K17 ["discardParkedSessions"]
      241 GETTABLEKS                       R27 R11 K18 ["clearAllExcept"]
      243 SETLIST                          R23 R24 4 [1]
      245 CALL                             R21 2 0
      246 GETUPVAL                         R21 0
      247 GETTABLEKS                       R21 R21 K11 ["useEffect"]
      249 NEWCLOSURE                       R22 P11
      250 CAPTURE                          UPVAL U13
      251 CAPTURE                          VAL R1
      252 CAPTURE                          UPVAL U15
      253 CAPTURE                          VAL R8
      254 CAPTURE                          VAL R11
      255 CAPTURE                          UPVAL U8
      256 CAPTURE                          UPVAL U9
      257 CAPTURE                          VAL R13
      258 CAPTURE                          VAL R9
      259 CAPTURE                          VAL R16
      260 CAPTURE                          UPVAL U11
      261 CAPTURE                          VAL R15
      262 CAPTURE                          UPVAL U12
      263 CAPTURE                          VAL R3
      264 CAPTURE                          VAL R19
      265 NEWTABLE                         R23 0 13
      267 MOVE                             R24 R1
      268 MOVE                             R25 R15
      269 GETTABLEKS                       R26 R8 K19 ["startGeneration"]
      271 GETTABLEKS                       R27 R8 K20 ["setPrompt"]
      273 GETTABLEKS                       R28 R8 K21 ["setModel"]
      275 GETTABLEKS                       R29 R8 K22 ["setAutoSelectView"]
      277 GETTABLEKS                       R30 R8 K23 ["setKeepExistingUv"]
      279 GETTABLEKS                       R31 R8 K24 ["pickSlot"]
      281 GETTABLEKS                       R32 R8 K25 ["cancel"]
      283 GETTABLEKS                       R33 R9 K26 ["startBatch"]
      285 GETTABLEKS                       R34 R11 K27 ["getContent"]
      287 GETTABLEKS                       R35 R11 K28 ["pick"]
      289 GETTABLEKS                       R36 R11 K29 ["clear"]
      291 SETLIST                          R23 R24 13 [1]
      293 CALL                             R21 2 0
      294 LOADNIL                          R21
      295 RETURN                           R21 1

PROTO_44:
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
      126 GETTABLEKS                       R16 R16 K10 ["Util"]
      128 GETTABLEKS                       R16 R16 K27 ["TextureGenPreferences"]
      130 CALL                             R15 1 1
      131 GETIMPORT                        R16 K5 [require]
      133 GETTABLEKS                       R17 R0 K28 ["Bin"]
      135 GETTABLEKS                       R17 R17 K29 ["Common"]
      137 GETTABLEKS                       R17 R17 K30 ["defineLuaFlags"]
      139 CALL                             R16 1 1
      140 GETTABLEKS                       R17 R16 K31 ["getFFlagGen3dUseActionsDirectly"]
      142 CALL                             R17 0 1
      143 GETTABLEKS                       R18 R6 K32 ["Intents"]
      145 GETTABLEKS                       R19 R4 K33 ["fromAction"]
      147 LOADK                            R20 K2 ["Gen3d"]
      148 LOADK                            R21 K34 ["Toggle"]
      149 CALL                             R19 2 1
      150 DUPCLOSURE                       R20 K35 [PROTO_43]
      151 CAPTURE                          VAL R2
      152 CAPTURE                          VAL R8
      153 CAPTURE                          VAL R9
      154 CAPTURE                          VAL R12
      155 CAPTURE                          VAL R10
      156 CAPTURE                          VAL R11
      157 CAPTURE                          VAL R14
      158 CAPTURE                          VAL R13
      159 CAPTURE                          VAL R1
      160 CAPTURE                          VAL R15
      161 CAPTURE                          VAL R17
      162 CAPTURE                          VAL R16
      163 CAPTURE                          VAL R19
      164 CAPTURE                          VAL R6
      165 CAPTURE                          VAL R7
      166 CAPTURE                          VAL R18
      167 DUPCLOSURE                       R21 K36 [PROTO_44]
      168 CAPTURE                          VAL R2
      169 CAPTURE                          VAL R5
      170 CAPTURE                          VAL R20
      171 RETURN                           R21 1
