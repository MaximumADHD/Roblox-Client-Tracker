PROTO_0:
        0 DUPTABLE                         R0 K10 [{"ManageIntegrations", "IntegrationNameExists", "IntegrationUrlExists", "Add", "Integrations", "Permissions", "ApiKeys", "Internal", "Skills", "Usage"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K11 ["IntegrationManagement"]
        3 LOADK                            R4 K0 ["ManageIntegrations"]
        4 NAMECALL                         R1 R1 K12 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["ManageIntegrations"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K11 ["IntegrationManagement"]
       11 LOADK                            R4 K13 ["IntegrationNameAlreadyExists"]
       12 NAMECALL                         R1 R1 K12 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["IntegrationNameExists"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K11 ["IntegrationManagement"]
       19 LOADK                            R4 K14 ["IntegrationUrlAlreadyExists"]
       20 NAMECALL                         R1 R1 K12 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["IntegrationUrlExists"]
       25 GETUPVAL                         R1 0
       26 LOADK                            R3 K15 ["Settings"]
       27 LOADK                            R4 K3 ["Add"]
       28 NAMECALL                         R1 R1 K12 ["getText"]
       30 CALL                             R1 3 1
       31 SETTABLEKS                       R1 R0 K3 ["Add"]
       33 GETUPVAL                         R1 0
       34 LOADK                            R3 K16 ["SettingsDialog"]
       35 LOADK                            R4 K17 ["ManageIntegrationsTab"]
       36 NAMECALL                         R1 R1 K12 ["getText"]
       38 CALL                             R1 3 1
       39 SETTABLEKS                       R1 R0 K4 ["Integrations"]
       41 GETUPVAL                         R1 0
       42 LOADK                            R3 K16 ["SettingsDialog"]
       43 LOADK                            R4 K18 ["PermissionsTab"]
       44 NAMECALL                         R1 R1 K12 ["getText"]
       46 CALL                             R1 3 1
       47 SETTABLEKS                       R1 R0 K5 ["Permissions"]
       49 GETUPVAL                         R1 0
       50 LOADK                            R3 K16 ["SettingsDialog"]
       51 LOADK                            R4 K19 ["APIKeysTab"]
       52 NAMECALL                         R1 R1 K12 ["getText"]
       54 CALL                             R1 3 1
       55 SETTABLEKS                       R1 R0 K6 ["ApiKeys"]
       57 GETUPVAL                         R1 0
       58 LOADK                            R3 K16 ["SettingsDialog"]
       59 LOADK                            R4 K20 ["InternalTab"]
       60 NAMECALL                         R1 R1 K12 ["getText"]
       62 CALL                             R1 3 1
       63 SETTABLEKS                       R1 R0 K7 ["Internal"]
       65 GETUPVAL                         R1 0
       66 LOADK                            R3 K16 ["SettingsDialog"]
       67 LOADK                            R4 K21 ["SkillsTab"]
       68 NAMECALL                         R1 R1 K12 ["getText"]
       70 CALL                             R1 3 1
       71 SETTABLEKS                       R1 R0 K8 ["Skills"]
       73 GETUPVAL                         R2 1
       74 CALL                             R2 0 1
       75 JUMPIFNOT                        R2 ; [+7]
       76 GETUPVAL                         R1 0
       77 LOADK                            R3 K22 ["CreditMetering"]
       78 LOADK                            R4 K23 ["UsageTitle"]
       79 NAMECALL                         R1 R1 K12 ["getText"]
       81 CALL                             R1 3 1
       82 JUMP                             ; [+1]
       83 LOADNIL                          R1
       84 SETTABLEKS                       R1 R0 K9 ["Usage"]
       86 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Failed to connect client %*: %*"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K3 ["label"]
        6 MOVE                             R5 R0
        7 NAMECALL                         R2 R2 K4 ["format"]
        9 CALL                             R2 3 1
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+83]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["label"]
        5 NAMECALL                         R1 R0 K1 ["getClient"]
        7 CALL                             R1 2 1
        8 JUMPIFNOT                        R1 ; [+14]
        9 GETUPVAL                         R2 2
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K0 ["label"]
       13 NAMECALL                         R2 R2 K2 ["getAuthorizer"]
       15 CALL                             R2 2 1
       16 FASTCALL2K                       ASSERT R2 K3 ; [+4]
       18 LOADK                            R3 K3 ["Client exists but Authorizer not found"]
       19 GETIMPORT                        R1 K5 [assert]
       21 CALL                             R1 2 0
       22 RETURN                           R0 0
       23 GETUPVAL                         R1 2
       24 GETUPVAL                         R3 1
       25 GETTABLEKS                       R3 R3 K0 ["label"]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K6 ["url"]
       30 NAMECALL                         R1 R1 K7 ["getOrCreateAuthorizer"]
       32 CALL                             R1 3 1
       33 LOADNIL                          R2
       34 GETUPVAL                         R3 3
       35 GETTABLEKS                       R3 R3 K8 ["FFlagAssistantUseVariantHttpTransport"]
       37 JUMPIFNOT                        R3 ; [+10]
       38 GETUPVAL                         R3 4
       39 GETTABLEKS                       R3 R3 K9 ["new"]
       41 GETUPVAL                         R4 1
       42 GETTABLEKS                       R4 R4 K6 ["url"]
       44 MOVE                             R5 R1
       45 CALL                             R3 2 1
       46 MOVE                             R2 R3
       47 JUMP                             ; [+9]
       48 GETUPVAL                         R3 5
       49 GETTABLEKS                       R3 R3 K9 ["new"]
       51 GETUPVAL                         R4 1
       52 GETTABLEKS                       R4 R4 K6 ["url"]
       54 MOVE                             R5 R1
       55 CALL                             R3 2 1
       56 MOVE                             R2 R3
       57 DUPTABLE                         R5 K13 [{"identifier", "transport", "clientOptions"}]
       58 GETUPVAL                         R6 1
       59 GETTABLEKS                       R6 R6 K0 ["label"]
       61 SETTABLEKS                       R6 R5 K10 ["identifier"]
       63 GETTABLEKS                       R6 R2 K11 ["transport"]
       65 SETTABLEKS                       R6 R5 K11 ["transport"]
       67 GETUPVAL                         R6 6
       68 SETTABLEKS                       R6 R5 K12 ["clientOptions"]
       70 NAMECALL                         R3 R0 K14 ["addClient"]
       72 CALL                             R3 2 0
       73 GETUPVAL                         R5 1
       74 GETTABLEKS                       R5 R5 K0 ["label"]
       76 NAMECALL                         R3 R0 K15 ["connectClient"]
       78 CALL                             R3 2 1
       79 NEWCLOSURE                       R5 P0
       80 CAPTURE                          UPVAL U1
       81 NAMECALL                         R3 R3 K16 ["catch"]
       83 CALL                             R3 2 0
       84 JUMP                             ; [+24]
       85 GETUPVAL                         R3 1
       86 GETTABLEKS                       R3 R3 K0 ["label"]
       88 NAMECALL                         R1 R0 K1 ["getClient"]
       90 CALL                             R1 2 1
       91 JUMPIFNOT                        R1 ; [+17]
       92 GETUPVAL                         R3 1
       93 GETTABLEKS                       R3 R3 K0 ["label"]
       95 NAMECALL                         R1 R0 K17 ["closeClient"]
       97 CALL                             R1 2 1
       98 DUPCLOSURE                       R3 K18 [PROTO_2]
       99 NAMECALL                         R1 R1 K16 ["catch"]
      101 CALL                             R1 2 0
      102 GETUPVAL                         R1 2
      103 GETUPVAL                         R3 1
      104 GETTABLEKS                       R3 R3 K0 ["label"]
      106 NAMECALL                         R1 R1 K19 ["removeAuthorizer"]
      108 CALL                             R1 2 0
      109 GETUPVAL                         R1 7
      110 GETUPVAL                         R2 1
      111 GETUPVAL                         R3 0
      112 CALL                             R1 2 0
      113 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 1
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 JUMPIF                           R2 ; [+2]
        4 NEWTABLE                         R2 0 0
        6 CALL                             R1 1 1
        7 DUPTABLE                         R4 K5 [{"label", "url"}]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K3 ["label"]
       11 SETTABLEKS                       R5 R4 K3 ["label"]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K4 ["url"]
       16 SETTABLEKS                       R5 R4 K4 ["url"]
       18 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       20 MOVE                             R3 R1
       21 GETIMPORT                        R2 K7 [table.insert]
       23 CALL                             R2 2 0
       24 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 0
        4 GETUPVAL                         R1 1
        5 LOADNIL                          R2
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 2
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["label"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["label"]
        5 JUMPIFNOTEQ                      R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["filter"]
        3 MOVE                             R2 R0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U1
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["label"]
        4 NAMECALL                         R0 R0 K1 ["promiseInvalidateCredentials"]
        6 CALL                             R0 2 1
        7 NAMECALL                         R0 R0 K2 ["await"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 0
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K0 ["label"]
       14 NAMECALL                         R0 R0 K3 ["removeAuthorizer"]
       16 CALL                             R0 2 0
       17 GETUPVAL                         R0 2
       18 NEWCLOSURE                       R1 P0
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U1
       21 CALL                             R0 1 0
       22 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["run"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["label"]
        3 NAMECALL                         R1 R0 K1 ["getClient"]
        5 CALL                             R1 2 1
        6 JUMPIFNOT                        R1 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K0 ["label"]
       10 NAMECALL                         R1 R0 K2 ["closeClient"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["label"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["label"]
        5 JUMPIFNOTEQ                      R1 R2 ; [+3]
        7 GETUPVAL                         R1 1
        8 RETURN                           R1 1
        9 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["map"]
        3 MOVE                             R2 R0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["label"]
        4 NAMECALL                         R0 R0 K1 ["promiseInvalidateCredentials"]
        6 CALL                             R0 2 1
        7 NAMECALL                         R0 R0 K2 ["await"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 0
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K0 ["label"]
       14 NAMECALL                         R0 R0 K3 ["removeAuthorizer"]
       16 CALL                             R0 2 0
       17 GETUPVAL                         R0 2
       18 NEWCLOSURE                       R1 P0
       19 CAPTURE                          UPVAL U1
       20 CALL                             R0 1 0
       21 GETUPVAL                         R0 3
       22 NEWCLOSURE                       R1 P1
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          UPVAL U5
       26 CALL                             R0 1 0
       27 GETUPVAL                         R0 6
       28 LOADNIL                          R1
       29 CALL                             R0 1 0
       30 GETUPVAL                         R0 7
       31 GETUPVAL                         R1 5
       32 CALL                             R0 1 0
       33 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["run"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_17:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 GETUPVAL                         R2 5
       10 DUPTABLE                         R3 K2 [{"integration", "onSave"}]
       11 SETTABLEKS                       R0 R3 K0 ["integration"]
       13 SETTABLEKS                       R1 R3 K1 ["onSave"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_19:
        0 NEWTABLE                         R2 2 0
        2 GETUPVAL                         R3 0
        3 JUMPIF                           R3 ; [+2]
        4 LOADNIL                          R3
        5 RETURN                           R3 1
        6 GETUPVAL                         R3 0
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R8 R7 K0 ["label"]
       12 GETTABLEKS                       R9 R0 K0 ["label"]
       14 JUMPIFNOTEQ                      R8 R9 ; [+12]
       16 GETTABLEKS                       R8 R7 K0 ["label"]
       18 GETTABLEKS                       R9 R1 K0 ["label"]
       20 JUMPIFEQ                         R8 R9 ; [+6]
       22 GETUPVAL                         R8 1
       23 GETTABLEKS                       R8 R8 K1 ["IntegrationNameExists"]
       25 SETTABLEKS                       R8 R2 K2 ["nameError"]
       27 GETTABLEKS                       R8 R7 K3 ["url"]
       29 GETTABLEKS                       R9 R0 K3 ["url"]
       31 JUMPIFNOTEQ                      R8 R9 ; [+12]
       33 GETTABLEKS                       R8 R7 K3 ["url"]
       35 GETTABLEKS                       R9 R1 K3 ["url"]
       37 JUMPIFEQ                         R8 R9 ; [+6]
       39 GETUPVAL                         R8 1
       40 GETTABLEKS                       R8 R8 K4 ["IntegrationUrlExists"]
       42 SETTABLEKS                       R8 R2 K5 ["urlError"]
       44 FORGLOOP                         R3 2 ; [-35]
       46 GETIMPORT                        R3 K7 [next]
       48 MOVE                             R4 R2
       49 CALL                             R3 1 1
       50 JUMPIF                           R3 ; [+2]
       51 LOADNIL                          R3
       52 RETURN                           R3 1
       53 RETURN                           R2 1

PROTO_20:
        0 DUPTABLE                         R0 K3 [{[1] = "", ["url"] = ""}]
        1 GETUPVAL                         R1 0
        2 DUPTABLE                         R2 K6 [{"integration", "onSave"}]
        3 SETTABLEKS                       R0 R2 K4 ["integration"]
        5 GETUPVAL                         R3 1
        6 SETTABLEKS                       R3 R2 K5 ["onSave"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+8]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["AssistantExecutionPermissionsModel"]
        5 GETTABLEKS                       R0 R0 K1 ["new"]
        7 GETUPVAL                         R1 0
        8 CALL                             R0 1 1
        9 RETURN                           R0 1
       10 LOADNIL                          R0
       11 RETURN                           R0 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["hasInternalPermission"]
        6 CALL                             R0 0 -1
        7 RETURN                           R0 -1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["id"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 RETURN                           R0 0

PROTO_25:
        0 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETTABLEKS                       R3 R0 K1 ["initialTab"]
        6 JUMPIFNOT                        R3 ; [+3]
        7 GETTABLEKS                       R2 R0 K1 ["initialTab"]
        9 JUMP                             ; [+1]
       10 LOADK                            R2 K2 ["integrations"]
       11 CALL                             R1 1 2
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K3 ["useContext"]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K4 ["Context"]
       18 CALL                             R3 1 1
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K3 ["useContext"]
       22 GETUPVAL                         R5 2
       23 GETTABLEKS                       R5 R5 K4 ["Context"]
       25 CALL                             R4 1 1
       26 GETTABLEKS                       R5 R4 K5 ["authorizerManager"]
       28 GETTABLEKS                       R6 R3 K6 ["persistedIntegrations"]
       30 GETUPVAL                         R7 0
       31 GETTABLEKS                       R7 R7 K3 ["useContext"]
       33 GETUPVAL                         R8 3
       34 GETTABLEKS                       R8 R8 K4 ["Context"]
       36 CALL                             R7 1 1
       37 GETTABLEKS                       R8 R6 K2 ["integrations"]
       39 GETTABLEKS                       R9 R6 K7 ["setIntegrations"]
       41 GETTABLEKS                       R10 R6 K8 ["setEnabled"]
       43 GETTABLEKS                       R11 R6 K9 ["saveAuthPersistInfo"]
       45 GETUPVAL                         R12 0
       46 GETTABLEKS                       R12 R12 K0 ["useState"]
       48 LOADNIL                          R13
       49 CALL                             R12 1 2
       50 GETUPVAL                         R14 4
       51 CALL                             R14 0 1
       52 GETUPVAL                         R15 0
       53 GETTABLEKS                       R15 R15 K10 ["useMemo"]
       55 DUPCLOSURE                       R16 K11 [PROTO_0]
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          UPVAL U6
       58 NEWTABLE                         R17 0 1
       60 GETUPVAL                         R18 5
       61 GETTABLEKS                       R18 R18 K12 ["locale"]
       63 SETLIST                          R17 R18 1 [1]
       65 CALL                             R15 2 1
       66 GETUPVAL                         R16 7
       67 CALL                             R16 0 1
       68 GETUPVAL                         R17 0
       69 GETTABLEKS                       R17 R17 K13 ["useCallback"]
       71 NEWCLOSURE                       R18 P1
       72 CAPTURE                          VAL R16
       73 CAPTURE                          VAL R5
       74 CAPTURE                          UPVAL U8
       75 CAPTURE                          UPVAL U9
       76 CAPTURE                          UPVAL U10
       77 CAPTURE                          UPVAL U11
       78 CAPTURE                          VAL R10
       79 NEWTABLE                         R19 0 2
       81 MOVE                             R20 R16
       82 MOVE                             R21 R5
       83 SETLIST                          R19 R20 2 [1]
       85 CALL                             R17 2 1
       86 GETUPVAL                         R18 0
       87 GETTABLEKS                       R18 R18 K13 ["useCallback"]
       89 NEWCLOSURE                       R19 P2
       90 CAPTURE                          VAL R17
       91 NEWTABLE                         R20 0 1
       93 MOVE                             R21 R17
       94 SETLIST                          R20 R21 1 [1]
       96 CALL                             R18 2 1
       97 GETUPVAL                         R19 0
       98 GETTABLEKS                       R19 R19 K13 ["useCallback"]
      100 NEWCLOSURE                       R20 P3
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R13
      103 CAPTURE                          VAL R18
      104 NEWTABLE                         R21 0 1
      106 MOVE                             R22 R18
      107 SETLIST                          R21 R22 1 [1]
      109 CALL                             R19 2 1
      110 GETUPVAL                         R20 0
      111 GETTABLEKS                       R20 R20 K13 ["useCallback"]
      113 NEWCLOSURE                       R21 P4
      114 CAPTURE                          VAL R14
      115 CAPTURE                          VAL R5
      116 CAPTURE                          VAL R9
      117 CAPTURE                          UPVAL U12
      118 NEWTABLE                         R22 0 2
      120 GETTABLEKS                       R23 R14 K14 ["run"]
      122 MOVE                             R24 R5
      123 SETLIST                          R22 R23 2 [1]
      125 CALL                             R20 2 1
      126 GETUPVAL                         R21 0
      127 GETTABLEKS                       R21 R21 K13 ["useCallback"]
      129 NEWCLOSURE                       R22 P5
      130 CAPTURE                          VAL R14
      131 CAPTURE                          VAL R5
      132 CAPTURE                          VAL R16
      133 CAPTURE                          VAL R9
      134 CAPTURE                          UPVAL U12
      135 CAPTURE                          VAL R13
      136 CAPTURE                          VAL R18
      137 NEWTABLE                         R23 0 4
      139 GETTABLEKS                       R24 R14 K14 ["run"]
      141 MOVE                             R25 R16
      142 MOVE                             R26 R18
      143 MOVE                             R27 R5
      144 SETLIST                          R23 R24 4 [1]
      146 CALL                             R21 2 1
      147 GETUPVAL                         R22 0
      148 GETTABLEKS                       R22 R22 K13 ["useCallback"]
      150 NEWCLOSURE                       R23 P6
      151 CAPTURE                          VAL R13
      152 NEWTABLE                         R24 0 0
      154 CALL                             R22 2 1
      155 GETUPVAL                         R23 0
      156 GETTABLEKS                       R23 R23 K13 ["useCallback"]
      158 NEWCLOSURE                       R24 P7
      159 CAPTURE                          VAL R8
      160 CAPTURE                          VAL R15
      161 NEWTABLE                         R25 0 2
      163 MOVE                             R26 R8
      164 MOVE                             R27 R15
      165 SETLIST                          R25 R26 2 [1]
      167 CALL                             R23 2 1
      168 GETUPVAL                         R24 0
      169 GETTABLEKS                       R24 R24 K13 ["useCallback"]
      171 NEWCLOSURE                       R25 P8
      172 CAPTURE                          VAL R13
      173 CAPTURE                          VAL R19
      174 NEWTABLE                         R26 0 1
      176 MOVE                             R27 R19
      177 SETLIST                          R26 R27 1 [1]
      179 CALL                             R24 2 1
      180 GETUPVAL                         R25 8
      181 GETTABLEKS                       R25 R25 K15 ["FFlagMCPAssistantManagementMenu"]
      183 JUMPIF                           R25 ; [+3]
      184 GETUPVAL                         R25 8
      185 GETTABLEKS                       R25 R25 K16 ["FFlagAssistantMultiEditExternalClient"]
      187 GETUPVAL                         R26 13
      188 GETUPVAL                         R27 14
      189 DUPTABLE                         R28 K21 [{["tag"] = "col gap-medium size-full-full padding-bottom-xlarge padding-left-xlarge padding-right-xxlarge padding-top-xlarge", ["scroll"], ["layout"]}]
      190 GETUPVAL                         R29 15
      191 SETTABLEKS                       R29 R28 K19 ["scroll"]
      193 GETUPVAL                         R29 16
      194 SETTABLEKS                       R29 R28 K20 ["layout"]
      196 DUPTABLE                         R29 K23 [{"ApiKeySettings"}]
      197 GETUPVAL                         R30 13
      198 GETUPVAL                         R31 17
      199 CALL                             R30 1 1
      200 SETTABLEKS                       R30 R29 K22 ["ApiKeySettings"]
      202 CALL                             R26 3 1
      203 NEWTABLE                         R27 0 0
      205 GETUPVAL                         R28 6
      206 CALL                             R28 0 1
      207 JUMPIFNOT                        R28 ; [+29]
      208 DUPTABLE                         R30 K28 [{["id"] = "usage", ["text"], ["content"]}]
      209 GETTABLEKS                       R31 R15 K29 ["Usage"]
      211 SETTABLEKS                       R31 R30 K26 ["text"]
      213 GETUPVAL                         R31 13
      214 GETUPVAL                         R32 14
      215 DUPTABLE                         R33 K21 [{["tag"] = "col gap-medium size-full-full padding-bottom-xlarge padding-left-xlarge padding-right-xxlarge padding-top-xlarge", ["scroll"], ["layout"]}]
      216 GETUPVAL                         R34 15
      217 SETTABLEKS                       R34 R33 K19 ["scroll"]
      219 GETUPVAL                         R34 16
      220 SETTABLEKS                       R34 R33 K20 ["layout"]
      222 DUPTABLE                         R34 K31 [{"UsagePage"}]
      223 GETUPVAL                         R35 13
      224 GETUPVAL                         R36 18
      225 CALL                             R35 1 1
      226 SETTABLEKS                       R35 R34 K30 ["UsagePage"]
      228 CALL                             R31 3 1
      229 SETTABLEKS                       R31 R30 K27 ["content"]
      231 FASTCALL2                        TABLE_INSERT R27 R30 ; [+4]
      233 MOVE                             R29 R27
      234 GETIMPORT                        R28 K34 [table.insert]
      236 CALL                             R28 2 0
      237 GETUPVAL                         R28 19
      238 CALL                             R28 0 1
      239 JUMPIF                           R28 ; [+16]
      240 GETUPVAL                         R28 20
      241 CALL                             R28 0 1
      242 JUMPIF                           R28 ; [+13]
      243 DUPTABLE                         R30 K36 [{["id"] = "apiKeys", ["text"], ["content"]}]
      244 GETTABLEKS                       R31 R15 K37 ["ApiKeys"]
      246 SETTABLEKS                       R31 R30 K26 ["text"]
      248 SETTABLEKS                       R26 R30 K27 ["content"]
      250 FASTCALL2                        TABLE_INSERT R27 R30 ; [+4]
      252 MOVE                             R29 R27
      253 GETIMPORT                        R28 K34 [table.insert]
      255 CALL                             R28 2 0
      256 JUMPIFNOT                        R25 ; [+38]
      257 GETUPVAL                         R28 13
      258 GETUPVAL                         R29 21
      259 DUPTABLE                         R30 K44 [{"integrations", "onAddIntegration", "onRemove", "onEdit", "onStatusChange", "onAuthorizationChange", "setEnableStatus"}]
      260 SETTABLEKS                       R8 R30 K2 ["integrations"]
      262 SETTABLEKS                       R24 R30 K38 ["onAddIntegration"]
      264 SETTABLEKS                       R20 R30 K39 ["onRemove"]
      266 SETTABLEKS                       R21 R30 K40 ["onEdit"]
      268 SETTABLEKS                       R10 R30 K41 ["onStatusChange"]
      270 SETTABLEKS                       R11 R30 K42 ["onAuthorizationChange"]
      272 SETTABLEKS                       R17 R30 K43 ["setEnableStatus"]
      274 CALL                             R28 2 1
      275 DUPTABLE                         R31 K45 [{["id"] = "integrations", ["text"], ["content"]}]
      276 GETTABLEKS                       R32 R15 K46 ["Integrations"]
      278 SETTABLEKS                       R32 R31 K26 ["text"]
      280 GETUPVAL                         R32 13
      281 GETUPVAL                         R33 22
      282 DUPTABLE                         R34 K48 [{["tag"] = "col gap-medium size-full-full padding-xlarge"}]
      283 DUPTABLE                         R35 K50 [{"MainContent"}]
      284 SETTABLEKS                       R28 R35 K49 ["MainContent"]
      286 CALL                             R32 3 1
      287 SETTABLEKS                       R32 R31 K27 ["content"]
      289 FASTCALL2                        TABLE_INSERT R27 R31 ; [+4]
      291 MOVE                             R30 R27
      292 GETIMPORT                        R29 K34 [table.insert]
      294 CALL                             R29 2 0
      295 GETUPVAL                         R28 23
      296 GETTABLEKS                       R28 R28 K51 ["get"]
      298 CALL                             R28 0 1
      299 GETTABLEKS                       R29 R28 K52 ["getEngineFeature"]
      301 LOADK                            R30 K53 ["StudioAssistantPermissions"]
      302 CALL                             R29 1 1
      303 MOVE                             R30 R29
      304 JUMPIFNOT                        R30 ; [+3]
      305 GETTABLEKS                       R30 R28 K54 ["getAssistantPermissionsBridge"]
      307 CALL                             R30 0 1
      308 GETUPVAL                         R31 0
      309 GETTABLEKS                       R31 R31 K10 ["useMemo"]
      311 NEWCLOSURE                       R32 P9
      312 CAPTURE                          VAL R30
      313 CAPTURE                          UPVAL U24
      314 NEWTABLE                         R33 0 1
      316 MOVE                             R34 R30
      317 SETLIST                          R33 R34 1 [1]
      319 CALL                             R31 2 1
      320 GETUPVAL                         R32 8
      321 GETTABLEKS                       R32 R32 K55 ["FFlagStudioAssistantPermissionSaveCancelFrame"]
      323 JUMPIFNOT                        R32 ; [+37]
      324 JUMPIFNOT                        R31 ; [+36]
      325 DUPTABLE                         R34 K57 [{["id"] = "permissions", ["text"], ["content"]}]
      326 GETTABLEKS                       R35 R15 K58 ["Permissions"]
      328 SETTABLEKS                       R35 R34 K26 ["text"]
      330 GETUPVAL                         R35 13
      331 GETUPVAL                         R36 22
      332 DUPTABLE                         R37 K60 [{["tag"] = "col size-full-full"}]
      333 DUPTABLE                         R38 K62 [{"ExecutionPermissionsContent"}]
      334 GETUPVAL                         R39 13
      335 GETUPVAL                         R40 25
      336 DUPTABLE                         R41 K65 [{"model", "isDisabled"}]
      337 SETTABLEKS                       R31 R41 K63 ["model"]
      339 GETTABLEKS                       R43 R28 K66 ["getGameId"]
      341 CALL                             R43 0 1
      342 JUMPIFEQKN                       R43 K67 [0] ; [+2]
      344 LOADB                            R42 0 +1
      345 LOADB                            R42 1
      346 SETTABLEKS                       R42 R41 K64 ["isDisabled"]
      348 CALL                             R39 2 1
      349 SETTABLEKS                       R39 R38 K61 ["ExecutionPermissionsContent"]
      351 CALL                             R35 3 1
      352 SETTABLEKS                       R35 R34 K27 ["content"]
      354 FASTCALL2                        TABLE_INSERT R27 R34 ; [+4]
      356 MOVE                             R33 R27
      357 GETIMPORT                        R32 K34 [table.insert]
      359 CALL                             R32 2 0
      360 JUMP                             ; [+49]
      361 JUMPIFNOT                        R31 ; [+48]
      362 DUPTABLE                         R34 K57 [{["id"] = "permissions", ["text"], ["content"]}]
      363 GETTABLEKS                       R35 R15 K58 ["Permissions"]
      365 SETTABLEKS                       R35 R34 K26 ["text"]
      367 GETUPVAL                         R35 13
      368 GETUPVAL                         R36 14
      369 DUPTABLE                         R37 K21 [{["tag"] = "col gap-medium size-full-full padding-bottom-xlarge padding-left-xlarge padding-right-xxlarge padding-top-xlarge", ["scroll"], ["layout"]}]
      370 GETUPVAL                         R38 26
      371 SETTABLEKS                       R38 R37 K19 ["scroll"]
      373 GETUPVAL                         R38 16
      374 SETTABLEKS                       R38 R37 K20 ["layout"]
      376 DUPTABLE                         R38 K69 [{"ContentPadding"}]
      377 GETUPVAL                         R39 13
      378 GETUPVAL                         R40 22
      379 DUPTABLE                         R41 K71 [{["tag"] = "col size-full-0 auto-y padding-right-medium"}]
      380 DUPTABLE                         R42 K62 [{"ExecutionPermissionsContent"}]
      381 GETUPVAL                         R43 13
      382 GETUPVAL                         R44 25
      383 DUPTABLE                         R45 K65 [{"model", "isDisabled"}]
      384 SETTABLEKS                       R31 R45 K63 ["model"]
      386 GETTABLEKS                       R47 R28 K66 ["getGameId"]
      388 CALL                             R47 0 1
      389 JUMPIFEQKN                       R47 K67 [0] ; [+2]
      391 LOADB                            R46 0 +1
      392 LOADB                            R46 1
      393 SETTABLEKS                       R46 R45 K64 ["isDisabled"]
      395 CALL                             R43 2 1
      396 SETTABLEKS                       R43 R42 K61 ["ExecutionPermissionsContent"]
      398 CALL                             R39 3 1
      399 SETTABLEKS                       R39 R38 K68 ["ContentPadding"]
      401 CALL                             R35 3 1
      402 SETTABLEKS                       R35 R34 K27 ["content"]
      404 FASTCALL2                        TABLE_INSERT R27 R34 ; [+4]
      406 MOVE                             R33 R27
      407 GETIMPORT                        R32 K34 [table.insert]
      409 CALL                             R32 2 0
      410 DUPTABLE                         R34 K73 [{["id"] = "skills", ["text"], ["content"]}]
      411 GETTABLEKS                       R35 R15 K74 ["Skills"]
      413 SETTABLEKS                       R35 R34 K26 ["text"]
      415 GETUPVAL                         R35 13
      416 GETUPVAL                         R36 22
      417 DUPTABLE                         R37 K76 [{["tag"] = "col size-full-full padding-bottom-xlarge padding-left-xlarge padding-right-xxlarge padding-top-xlarge"}]
      418 DUPTABLE                         R38 K78 [{"SkillsContent"}]
      419 GETUPVAL                         R39 13
      420 GETUPVAL                         R40 27
      421 DUPTABLE                         R41 K80 [{"onClose"}]
      422 JUMPIFNOT                        R0 ; [+3]
      423 GETTABLEKS                       R42 R0 K79 ["onClose"]
      425 JUMP                             ; [+1]
      426 LOADNIL                          R42
      427 SETTABLEKS                       R42 R41 K79 ["onClose"]
      429 CALL                             R39 2 1
      430 SETTABLEKS                       R39 R38 K77 ["SkillsContent"]
      432 CALL                             R35 3 1
      433 SETTABLEKS                       R35 R34 K27 ["content"]
      435 FASTCALL2                        TABLE_INSERT R27 R34 ; [+4]
      437 MOVE                             R33 R27
      438 GETIMPORT                        R32 K34 [table.insert]
      440 CALL                             R32 2 0
      441 GETUPVAL                         R32 0
      442 GETTABLEKS                       R32 R32 K10 ["useMemo"]
      444 DUPCLOSURE                       R33 K81 [PROTO_22]
      445 CAPTURE                          UPVAL U23
      446 NEWTABLE                         R34 0 0
      448 CALL                             R32 2 1
      449 JUMPIFNOT                        R32 ; [+23]
      450 DUPTABLE                         R35 K83 [{["id"] = "internal", ["text"], ["content"]}]
      451 GETTABLEKS                       R36 R15 K84 ["Internal"]
      453 SETTABLEKS                       R36 R35 K26 ["text"]
      455 GETUPVAL                         R36 13
      456 GETUPVAL                         R37 22
      457 DUPTABLE                         R38 K48 [{["tag"] = "col gap-medium size-full-full padding-xlarge"}]
      458 DUPTABLE                         R39 K86 [{"InternalFeaturesContent"}]
      459 GETUPVAL                         R40 13
      460 GETUPVAL                         R41 28
      461 CALL                             R40 1 1
      462 SETTABLEKS                       R40 R39 K85 ["InternalFeaturesContent"]
      464 CALL                             R36 3 1
      465 SETTABLEKS                       R36 R35 K27 ["content"]
      467 FASTCALL2                        TABLE_INSERT R27 R35 ; [+4]
      469 MOVE                             R34 R27
      470 GETIMPORT                        R33 K34 [table.insert]
      472 CALL                             R33 2 0
      473 JUMPIFNOT                        R29 ; [+2]
      474 LOADN                            R33 150
      475 JUMP                             ; [+1]
      476 LOADN                            R33 125
      477 LOADNIL                          R34
      478 MOVE                             R35 R27
      479 LOADNIL                          R36
      480 LOADNIL                          R37
      481 FORGPREP                         R35
      482 GETTABLEKS                       R40 R39 K24 ["id"]
      484 JUMPIFNOTEQ                      R40 R1 ; [+4]
      486 GETTABLEKS                       R34 R39 K27 ["content"]
      488 JUMP                             ; [+2]
      489 FORGLOOP                         R35 2 ; [-8]
      491 NEWTABLE                         R35 0 0
      493 MOVE                             R36 R27
      494 LOADNIL                          R37
      495 LOADNIL                          R38
      496 FORGPREP                         R36
      497 GETTABLEKS                       R42 R40 K24 ["id"]
      499 JUMPIFEQ                         R42 R1 ; [+2]
      501 LOADB                            R41 0 +1
      502 LOADB                            R41 1
      503 GETTABLEKS                       R42 R40 K24 ["id"]
      505 GETUPVAL                         R43 13
      506 GETUPVAL                         R44 29
      507 DUPTABLE                         R45 K92 [{["LayoutOrder"], ["text"], ["onActivated"], ["size"], ["variant"], ["tag"] = "size-full-0"}]
      508 SETTABLEKS                       R39 R45 K87 ["LayoutOrder"]
      510 GETTABLEKS                       R46 R40 K26 ["text"]
      512 SETTABLEKS                       R46 R45 K26 ["text"]
      514 NEWCLOSURE                       R46 P11
      515 CAPTURE                          VAL R2
      516 CAPTURE                          VAL R40
      517 SETTABLEKS                       R46 R45 K88 ["onActivated"]
      519 GETUPVAL                         R46 30
      520 GETTABLEKS                       R46 R46 K93 ["Small"]
      522 SETTABLEKS                       R46 R45 K89 ["size"]
      524 JUMPIFNOT                        R41 ; [+4]
      525 GETUPVAL                         R46 31
      526 GETTABLEKS                       R46 R46 K94 ["Standard"]
      528 JUMP                             ; [+3]
      529 GETUPVAL                         R46 31
      530 GETTABLEKS                       R46 R46 K95 ["Text"]
      532 SETTABLEKS                       R46 R45 K90 ["variant"]
      534 CALL                             R43 2 1
      535 SETTABLE                         R43 R35 R42
      536 FORGLOOP                         R36 2 ; [-40]
      538 GETUPVAL                         R36 32
      539 CALL                             R36 0 1
      540 GETUPVAL                         R37 13
      541 GETUPVAL                         R38 22
      542 DUPTABLE                         R39 K98 [{["tag"] = "row size-full-full", ["testId"]}]
      543 GETUPVAL                         R40 33
      544 GETTABLEKS                       R40 R40 K99 ["IntegrationMenu"]
      546 GETTABLEKS                       R40 R40 K100 ["AddIntegrationDialog"]
      548 SETTABLEKS                       R40 R39 K97 ["testId"]
      550 DUPTABLE                         R40 K106 [{"Dialog", "RobuxPackageModal", "TabList", "Divider", "ContentArea"}]
      551 JUMPIFNOT                        R12 ; [+17]
      552 GETUPVAL                         R41 13
      553 GETUPVAL                         R42 34
      554 DUPTABLE                         R43 K110 [{"initialIntegration", "onSave", "checkError", "onClose"}]
      555 GETTABLEKS                       R44 R12 K111 ["integration"]
      557 SETTABLEKS                       R44 R43 K107 ["initialIntegration"]
      559 GETTABLEKS                       R44 R12 K108 ["onSave"]
      561 SETTABLEKS                       R44 R43 K108 ["onSave"]
      563 SETTABLEKS                       R23 R43 K109 ["checkError"]
      565 SETTABLEKS                       R22 R43 K79 ["onClose"]
      567 CALL                             R41 2 1
      568 JUMP                             ; [+1]
      569 LOADNIL                          R41
      570 SETTABLEKS                       R41 R40 K101 ["Dialog"]
      572 GETUPVAL                         R42 6
      573 CALL                             R42 0 1
      574 JUMPIFNOT                        R42 ; [+45]
      575 GETUPVAL                         R42 8
      576 GETTABLEKS                       R42 R42 K112 ["FFlagAssistantCreditMeteringAdditionalUsage"]
      578 JUMPIFNOT                        R42 ; [+41]
      579 GETTABLEKS                       R42 R7 K113 ["isBuyRobuxModalOpen"]
      581 JUMPIFNOT                        R42 ; [+38]
      582 GETUPVAL                         R41 13
      583 GETUPVAL                         R42 35
      584 DUPTABLE                         R43 K119 [{"packages", "isLoading", "hasError", "robuxBalance", "onBuyPackage", "onClose"}]
      585 GETTABLEKS                       R44 R7 K120 ["robuxPackages"]
      587 SETTABLEKS                       R44 R43 K114 ["packages"]
      589 GETTABLEKS                       R44 R7 K121 ["isFetchingRobuxPackages"]
      591 SETTABLEKS                       R44 R43 K115 ["isLoading"]
      593 GETTABLEKS                       R44 R7 K122 ["robuxPackagesError"]
      595 SETTABLEKS                       R44 R43 K116 ["hasError"]
      597 GETTABLEKS                       R44 R7 K123 ["quotaSummary"]
      599 JUMPIFNOT                        R44 ; [+4]
      600 GETTABLEKS                       R44 R7 K123 ["quotaSummary"]
      602 GETTABLEKS                       R44 R44 K117 ["robuxBalance"]
      604 SETTABLEKS                       R44 R43 K117 ["robuxBalance"]
      606 GETTABLEKS                       R44 R7 K124 ["confirmBuyRobuxPackage"]
      608 JUMPIF                           R44 ; [+1]
      609 DUPCLOSURE                       R44 K125 [PROTO_24]
      610 SETTABLEKS                       R44 R43 K118 ["onBuyPackage"]
      612 GETTABLEKS                       R44 R7 K126 ["closeBuyRobuxModal"]
      614 JUMPIF                           R44 ; [+1]
      615 DUPCLOSURE                       R44 K127 [PROTO_25]
      616 SETTABLEKS                       R44 R43 K79 ["onClose"]
      618 CALL                             R41 2 1
      619 JUMP                             ; [+1]
      620 LOADNIL                          R41
      621 SETTABLEKS                       R41 R40 K102 ["RobuxPackageModal"]
      623 GETUPVAL                         R41 13
      624 GETUPVAL                         R42 22
      625 DUPTABLE                         R43 K130 [{["Size"], ["LayoutOrder"], ["tag"] = "col gap-small padding-medium"}]
      626 GETIMPORT                        R44 K133 [UDim2.new]
      628 LOADN                            R45 0
      629 MOVE                             R46 R33
      630 LOADN                            R47 1
      631 LOADN                            R48 0
      632 CALL                             R44 4 1
      633 SETTABLEKS                       R44 R43 K128 ["Size"]
      635 MOVE                             R44 R36
      636 CALL                             R44 0 1
      637 SETTABLEKS                       R44 R43 K87 ["LayoutOrder"]
      639 MOVE                             R44 R35
      640 CALL                             R41 3 1
      641 SETTABLEKS                       R41 R40 K103 ["TabList"]
      643 GETUPVAL                         R41 13
      644 GETUPVAL                         R42 36
      645 DUPTABLE                         R43 K135 [{"LayoutOrder", "variant", "orientation"}]
      646 MOVE                             R44 R36
      647 CALL                             R44 0 1
      648 SETTABLEKS                       R44 R43 K87 ["LayoutOrder"]
      650 GETUPVAL                         R44 37
      651 GETTABLEKS                       R44 R44 K136 ["Default"]
      653 SETTABLEKS                       R44 R43 K90 ["variant"]
      655 GETUPVAL                         R44 38
      656 GETTABLEKS                       R44 R44 K137 ["Vertical"]
      658 SETTABLEKS                       R44 R43 K134 ["orientation"]
      660 CALL                             R41 2 1
      661 SETTABLEKS                       R41 R40 K104 ["Divider"]
      663 GETUPVAL                         R41 13
      664 GETUPVAL                         R42 22
      665 DUPTABLE                         R43 K138 [{"Size", "LayoutOrder", "testId"}]
      666 GETIMPORT                        R44 K133 [UDim2.new]
      668 LOADN                            R45 1
      669 MINUS                            R46 R33
      670 LOADN                            R47 1
      671 LOADN                            R48 0
      672 CALL                             R44 4 1
      673 SETTABLEKS                       R44 R43 K128 ["Size"]
      675 MOVE                             R44 R36
      676 CALL                             R44 0 1
      677 SETTABLEKS                       R44 R43 K87 ["LayoutOrder"]
      679 GETUPVAL                         R44 33
      680 GETTABLEKS                       R44 R44 K99 ["IntegrationMenu"]
      682 GETTABLEKS                       R44 R44 K139 ["TabContent"]
      684 SETTABLEKS                       R44 R43 K97 ["testId"]
      686 DUPTABLE                         R44 K141 [{"Content"}]
      687 SETTABLEKS                       R34 R44 K140 ["Content"]
      689 CALL                             R41 3 1
      690 SETTABLEKS                       R41 R40 K105 ["ContentArea"]
      692 CALL                             R37 3 -1
      693 RETURN                           R37 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["AddIntegrationDialog"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K8 ["Components"]
       20 GETTABLEKS                       R3 R3 K9 ["APIKeyManagement"]
       22 GETTABLEKS                       R3 R3 K10 ["ApiKeySettingsContent"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K8 ["Components"]
       29 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       31 GETTABLEKS                       R4 R4 K12 ["CreditMeteringContext"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K8 ["Components"]
       38 GETTABLEKS                       R5 R5 K13 ["IntegrationManagement"]
       40 GETTABLEKS                       R5 R5 K14 ["ExecutionPermissionsContent"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K8 ["Components"]
       47 GETTABLEKS                       R6 R6 K13 ["IntegrationManagement"]
       49 GETTABLEKS                       R6 R6 K15 ["ExecutionPermissionsModel"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETIMPORT                        R7 K1 [script]
       56 GETTABLEKS                       R7 R7 K6 ["Parent"]
       58 GETTABLEKS                       R7 R7 K16 ["IntegrationMenuContent"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETIMPORT                        R8 K1 [script]
       65 GETTABLEKS                       R8 R8 K6 ["Parent"]
       67 GETTABLEKS                       R8 R8 K17 ["IntegrationTypes"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETIMPORT                        R9 K1 [script]
       74 GETTABLEKS                       R9 R9 K6 ["Parent"]
       76 GETTABLEKS                       R9 R9 K18 ["InternalFeaturesContent"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K8 ["Components"]
       83 GETTABLEKS                       R10 R10 K11 ["Contexts"]
       85 GETTABLEKS                       R10 R10 K19 ["McpAuthorizerManagerContext"]
       87 CALL                             R9 1 1
       88 GETIMPORT                        R10 K5 [require]
       90 GETTABLEKS                       R11 R0 K8 ["Components"]
       92 GETTABLEKS                       R11 R11 K20 ["DailyUsage"]
       94 GETTABLEKS                       R11 R11 K21 ["RobuxPackageModal"]
       96 CALL                             R10 1 1
       97 GETIMPORT                        R11 K5 [require]
       99 GETTABLEKS                       R12 R0 K8 ["Components"]
      101 GETTABLEKS                       R12 R12 K22 ["SkillsManagement"]
      103 GETTABLEKS                       R12 R12 K23 ["SkillsTabContent"]
      105 CALL                             R11 1 1
      106 GETIMPORT                        R12 K5 [require]
      108 GETTABLEKS                       R13 R0 K8 ["Components"]
      110 GETTABLEKS                       R13 R13 K20 ["DailyUsage"]
      112 GETTABLEKS                       R13 R13 K24 ["UsagePage"]
      114 CALL                             R12 1 1
      115 GETIMPORT                        R13 K5 [require]
      117 GETTABLEKS                       R14 R0 K6 ["Parent"]
      119 GETTABLEKS                       R14 R14 K25 ["Dash"]
      121 CALL                             R13 1 1
      122 GETIMPORT                        R14 K5 [require]
      124 GETTABLEKS                       R15 R0 K6 ["Parent"]
      126 GETTABLEKS                       R15 R15 K26 ["Foundation"]
      128 CALL                             R14 1 1
      129 GETIMPORT                        R15 K5 [require]
      131 GETTABLEKS                       R16 R0 K6 ["Parent"]
      133 GETTABLEKS                       R16 R16 K27 ["ModelContextProtocol"]
      135 CALL                             R15 1 1
      136 GETIMPORT                        R16 K5 [require]
      138 GETTABLEKS                       R17 R0 K8 ["Components"]
      140 GETTABLEKS                       R17 R17 K11 ["Contexts"]
      142 GETTABLEKS                       R17 R17 K28 ["PersistedIntegrationContext"]
      144 CALL                             R16 1 1
      145 GETIMPORT                        R17 K5 [require]
      147 GETTABLEKS                       R18 R0 K6 ["Parent"]
      149 GETTABLEKS                       R18 R18 K29 ["React"]
      151 CALL                             R17 1 1
      152 GETIMPORT                        R18 K5 [require]
      154 GETTABLEKS                       R19 R0 K6 ["Parent"]
      156 GETTABLEKS                       R19 R19 K30 ["ReactUtils"]
      158 CALL                             R18 1 1
      159 GETIMPORT                        R19 K5 [require]
      161 GETTABLEKS                       R20 R0 K31 ["Util"]
      163 GETTABLEKS                       R20 R20 K32 ["TestIds"]
      165 CALL                             R19 1 1
      166 GETIMPORT                        R20 K5 [require]
      168 GETTABLEKS                       R21 R0 K33 ["Resources"]
      170 GETTABLEKS                       R21 R21 K34 ["Localization"]
      172 GETTABLEKS                       R21 R21 K35 ["Translator"]
      174 CALL                             R20 1 1
      175 GETIMPORT                        R21 K5 [require]
      177 GETTABLEKS                       R22 R0 K36 ["Hooks"]
      179 GETTABLEKS                       R22 R22 K37 ["useAsyncGuard"]
      181 CALL                             R21 1 1
      182 GETIMPORT                        R22 K5 [require]
      184 GETTABLEKS                       R23 R0 K36 ["Hooks"]
      186 GETTABLEKS                       R23 R23 K38 ["useWithClient"]
      188 CALL                             R22 1 1
      189 GETIMPORT                        R23 K5 [require]
      191 GETTABLEKS                       R24 R0 K39 ["Guest"]
      193 GETTABLEKS                       R24 R24 K40 ["Environment"]
      195 CALL                             R23 1 1
      196 GETIMPORT                        R24 K5 [require]
      198 GETTABLEKS                       R25 R0 K41 ["Flags"]
      200 CALL                             R24 1 1
      201 GETIMPORT                        R25 K5 [require]
      203 GETTABLEKS                       R26 R0 K42 ["FlagUtils"]
      205 GETTABLEKS                       R26 R26 K43 ["getIsAssistantBuildParityUX"]
      207 CALL                             R25 1 1
      208 GETTABLEKS                       R25 R25 K44 ["get"]
      210 GETIMPORT                        R26 K5 [require]
      212 GETTABLEKS                       R27 R0 K42 ["FlagUtils"]
      214 GETTABLEKS                       R27 R27 K45 ["getIsAssistantUseRemoteService"]
      216 CALL                             R26 1 1
      217 GETTABLEKS                       R26 R26 K44 ["get"]
      219 GETIMPORT                        R27 K5 [require]
      221 GETTABLEKS                       R28 R0 K42 ["FlagUtils"]
      223 GETTABLEKS                       R28 R28 K46 ["getIsCreditMeteringEnabled"]
      225 CALL                             R27 1 1
      226 GETTABLEKS                       R28 R15 K47 ["HttpVariantClientTransport"]
      228 GETTABLEKS                       R28 R28 K47 ["HttpVariantClientTransport"]
      230 GETTABLEKS                       R29 R15 K48 ["StreamableHttpClient"]
      232 GETTABLEKS                       R29 R29 K49 ["StreamableHttpClientTransport"]
      234 GETTABLEKS                       R30 R14 K50 ["Button"]
      236 GETTABLEKS                       R31 R14 K51 ["Divider"]
      238 GETTABLEKS                       R32 R14 K52 ["View"]
      240 GETTABLEKS                       R33 R14 K53 ["ScrollView"]
      242 GETTABLEKS                       R34 R14 K54 ["Enums"]
      244 GETTABLEKS                       R34 R34 K55 ["ButtonSize"]
      246 GETTABLEKS                       R35 R14 K54 ["Enums"]
      248 GETTABLEKS                       R35 R35 K56 ["ButtonVariant"]
      250 GETTABLEKS                       R36 R14 K54 ["Enums"]
      252 GETTABLEKS                       R36 R36 K57 ["DividerVariant"]
      254 GETTABLEKS                       R37 R14 K54 ["Enums"]
      256 GETTABLEKS                       R37 R37 K58 ["DividerOrientation"]
      258 GETTABLEKS                       R38 R18 K59 ["createNextOrder"]
      260 GETTABLEKS                       R39 R17 K60 ["createElement"]
      262 GETTABLEKS                       R40 R15 K61 ["Types"]
      264 GETTABLEKS                       R40 R40 K62 ["emptyObject"]
      266 DUPTABLE                         R41 K70 [{"CanvasSize", "AutomaticSize", "AutomaticCanvasSize", "ScrollingDirection", "scrollBarVisibility", "HorizontalScrollBarInset", "VerticalScrollBarInset"}]
      267 GETIMPORT                        R42 K73 [UDim2.fromOffset]
      269 LOADN                            R43 0
      270 LOADN                            R44 0
      271 CALL                             R42 2 1
      272 SETTABLEKS                       R42 R41 K63 ["CanvasSize"]
      274 GETIMPORT                        R42 K76 [Enum.AutomaticSize.X]
      276 SETTABLEKS                       R42 R41 K64 ["AutomaticSize"]
      278 GETIMPORT                        R42 K78 [Enum.AutomaticSize.Y]
      280 SETTABLEKS                       R42 R41 K65 ["AutomaticCanvasSize"]
      282 GETIMPORT                        R42 K79 [Enum.ScrollingDirection.Y]
      284 SETTABLEKS                       R42 R41 K66 ["ScrollingDirection"]
      286 GETTABLEKS                       R42 R14 K54 ["Enums"]
      288 GETTABLEKS                       R42 R42 K80 ["Visibility"]
      290 GETTABLEKS                       R42 R42 K81 ["Auto"]
      292 SETTABLEKS                       R42 R41 K67 ["scrollBarVisibility"]
      294 GETIMPORT                        R42 K84 [Enum.ScrollBarInset.None]
      296 SETTABLEKS                       R42 R41 K68 ["HorizontalScrollBarInset"]
      298 GETIMPORT                        R42 K86 [Enum.ScrollBarInset.Always]
      300 SETTABLEKS                       R42 R41 K69 ["VerticalScrollBarInset"]
      302 DUPTABLE                         R42 K89 [{"SortOrder", "FillDirection"}]
      303 GETIMPORT                        R43 K91 [Enum.SortOrder.LayoutOrder]
      305 SETTABLEKS                       R43 R42 K87 ["SortOrder"]
      307 GETIMPORT                        R43 K93 [Enum.FillDirection.Vertical]
      309 SETTABLEKS                       R43 R42 K88 ["FillDirection"]
      311 DUPTABLE                         R43 K94 [{"CanvasSize", "AutomaticCanvasSize", "ScrollingDirection", "scrollBarVisibility", "VerticalScrollBarInset"}]
      312 GETIMPORT                        R44 K73 [UDim2.fromOffset]
      314 LOADN                            R45 0
      315 LOADN                            R46 0
      316 CALL                             R44 2 1
      317 SETTABLEKS                       R44 R43 K63 ["CanvasSize"]
      319 GETIMPORT                        R44 K78 [Enum.AutomaticSize.Y]
      321 SETTABLEKS                       R44 R43 K65 ["AutomaticCanvasSize"]
      323 GETIMPORT                        R44 K79 [Enum.ScrollingDirection.Y]
      325 SETTABLEKS                       R44 R43 K66 ["ScrollingDirection"]
      327 GETTABLEKS                       R44 R14 K54 ["Enums"]
      329 GETTABLEKS                       R44 R44 K80 ["Visibility"]
      331 GETTABLEKS                       R44 R44 K85 ["Always"]
      333 SETTABLEKS                       R44 R43 K67 ["scrollBarVisibility"]
      335 GETIMPORT                        R44 K86 [Enum.ScrollBarInset.Always]
      337 SETTABLEKS                       R44 R43 K69 ["VerticalScrollBarInset"]
      339 DUPTABLE                         R44 K96 [{"capabilities"}]
      340 DUPTABLE                         R45 K100 [{"prompts", "resources", "tools"}]
      341 MOVE                             R46 R40
      342 CALL                             R46 0 1
      343 SETTABLEKS                       R46 R45 K97 ["prompts"]
      345 MOVE                             R46 R40
      346 CALL                             R46 0 1
      347 SETTABLEKS                       R46 R45 K98 ["resources"]
      349 MOVE                             R46 R40
      350 CALL                             R46 0 1
      351 SETTABLEKS                       R46 R45 K99 ["tools"]
      353 SETTABLEKS                       R45 R44 K95 ["capabilities"]
      355 DUPCLOSURE                       R45 K101 [PROTO_26]
      356 CAPTURE                          VAL R17
      357 CAPTURE                          VAL R16
      358 CAPTURE                          VAL R9
      359 CAPTURE                          VAL R3
      360 CAPTURE                          VAL R21
      361 CAPTURE                          VAL R20
      362 CAPTURE                          VAL R27
      363 CAPTURE                          VAL R22
      364 CAPTURE                          VAL R24
      365 CAPTURE                          VAL R28
      366 CAPTURE                          VAL R29
      367 CAPTURE                          VAL R44
      368 CAPTURE                          VAL R13
      369 CAPTURE                          VAL R39
      370 CAPTURE                          VAL R33
      371 CAPTURE                          VAL R41
      372 CAPTURE                          VAL R42
      373 CAPTURE                          VAL R2
      374 CAPTURE                          VAL R12
      375 CAPTURE                          VAL R26
      376 CAPTURE                          VAL R25
      377 CAPTURE                          VAL R6
      378 CAPTURE                          VAL R32
      379 CAPTURE                          VAL R23
      380 CAPTURE                          VAL R5
      381 CAPTURE                          VAL R4
      382 CAPTURE                          VAL R43
      383 CAPTURE                          VAL R11
      384 CAPTURE                          VAL R8
      385 CAPTURE                          VAL R30
      386 CAPTURE                          VAL R34
      387 CAPTURE                          VAL R35
      388 CAPTURE                          VAL R38
      389 CAPTURE                          VAL R19
      390 CAPTURE                          VAL R1
      391 CAPTURE                          VAL R10
      392 CAPTURE                          VAL R31
      393 CAPTURE                          VAL R36
      394 CAPTURE                          VAL R37
      395 RETURN                           R45 1
