PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEN                        R2 R0 1
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 FASTCALL1                        TYPEOF R6 ; [+3]
        7 MOVE                             R8 R6
        8 GETIMPORT                        R7 K1 [typeof]
       10 CALL                             R7 1 1
       11 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+13]
       13 GETTABLEKS                       R8 R6 K3 ["key"]
       15 FASTCALL1                        TYPEOF R8 ; [+2]
       16 GETIMPORT                        R7 K1 [typeof]
       18 CALL                             R7 1 1
       19 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
       21 GETTABLEKS                       R7 R6 K3 ["key"]
       23 LOADB                            R8 1
       24 SETTABLE                         R8 R1 R7
       25 FORGLOOP                         R2 2 ; [-20]
       27 NEWTABLE                         R2 0 0
       29 GETUPVAL                         R3 0
       30 GETTABLEKS                       R3 R3 K5 ["LEVELS"]
       32 LOADNIL                          R4
       33 LOADNIL                          R5
       34 FORGPREP                         R3
       35 GETUPVAL                         R8 1
       36 GETTABLEKS                       R8 R8 K6 ["setOf"]
       38 ADDK                             R10 R6 K7 [1]
       39 GETTABLE                         R9 R0 R10
       40 CALL                             R8 1 1
       41 SETTABLE                         R8 R2 R7
       42 FORGLOOP                         R3 2 ; [-8]
       44 DUPTABLE                         R3 K11 [{"available", "presets", "universe"}]
       45 SETTABLEKS                       R1 R3 K8 ["available"]
       47 SETTABLEKS                       R2 R3 K9 ["presets"]
       49 GETUPVAL                         R4 0
       50 GETTABLEKS                       R4 R4 K12 ["UNIVERSE"]
       52 SETTABLEKS                       R4 R3 K10 ["universe"]
       54 RETURN                           R3 1

PROTO_1:
        0 NEWTABLE                         R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["getAvailablePermissionsForDefault"]
        4 CALL                             R2 0 -1
        5 SETLIST                          R1 R2 -1 [1]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K1 ["LEVELS"]
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 MOVE                             R8 R1
       14 GETTABLEKS                       R9 R0 K2 ["getPresetPermissionsForDefault"]
       16 GETUPVAL                         R11 1
       17 GETTABLEKS                       R11 R11 K3 ["PRESET_IDS"]
       19 GETTABLE                         R10 R11 R6
       20 CALL                             R9 1 -1
       21 FASTCALL                         TABLE_INSERT ; [+2]
       22 GETIMPORT                        R7 K6 [table.insert]
       24 CALL                             R7 -1 0
       25 FORGLOOP                         R2 2 ; [-13]
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K7 ["all"]
       30 MOVE                             R3 R1
       31 CALL                             R2 1 1
       32 DUPCLOSURE                       R4 K8 [PROTO_0]
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U1
       35 NAMECALL                         R2 R2 K9 ["andThen"]
       37 CALL                             R2 2 1
       38 RETURN                           R2 1

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R4 1
        3 GETUPVAL                         R5 0
        4 LENGTH                           R2 R5
        5 LOADN                            R3 1
        6 FORNPREP                         R2
        7 ADDK                             R8 R4 K0 [2]
        8 GETTABLE                         R5 R0 R8
        9 LOADNIL                          R6
       10 LOADNIL                          R7
       11 FORGPREP                         R5
       12 GETUPVAL                         R11 1
       13 GETTABLEKS                       R11 R11 K1 ["available"]
       15 GETTABLE                         R10 R11 R9
       16 JUMPIFNOT                        R10 ; [+2]
       17 LOADB                            R10 1
       18 SETTABLE                         R10 R1 R9
       19 FORGLOOP                         R5 2 ; [-8]
       21 FORNLOOP                         R2
       22 DUPTABLE                         R2 K5 [{"accepted", "domains", "level"}]
       23 SETTABLEKS                       R1 R2 K2 ["accepted"]
       25 GETTABLEN                        R3 R0 1
       26 SETTABLEKS                       R3 R2 K3 ["domains"]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K6 ["levelOf"]
       31 GETTABLEN                        R4 R0 2
       32 CALL                             R3 1 1
       33 SETTABLEKS                       R3 R2 K4 ["level"]
       35 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R4 0 2
        2 MOVE                             R5 R2
        3 MOVE                             R6 R3
        4 SETLIST                          R4 R5 2 [1]
        6 GETUPVAL                         R5 0
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 MOVE                             R11 R4
       11 MOVE                             R12 R1
       12 MOVE                             R13 R9
       13 CALL                             R12 1 -1
       14 FASTCALL                         TABLE_INSERT ; [+2]
       15 GETIMPORT                        R10 K2 [table.insert]
       17 CALL                             R10 -1 0
       18 FORGLOOP                         R5 2 ; [-9]
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K3 ["all"]
       23 MOVE                             R6 R4
       24 CALL                             R5 1 1
       25 NEWCLOSURE                       R7 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U2
       29 NAMECALL                         R5 R5 K4 ["andThen"]
       31 CALL                             R5 2 1
       32 RETURN                           R5 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETTABLEKS                       R4 R0 K0 ["getAcceptedPermissionsForDefault"]
        4 GETTABLEKS                       R5 R0 K1 ["getAllowedHttpDomainsForDefault"]
        6 CALL                             R5 0 1
        7 GETTABLEKS                       R6 R0 K2 ["getSelectedPresetForDefault"]
        9 CALL                             R6 0 -1
       10 CALL                             R2 -1 1
       11 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAcceptedPermissionsForUniverse"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_6:
        0 DUPTABLE                         R1 K5 [{[1] = "ready", ["canManage"] = True, ["grant"]}]
        1 SETTABLEKS                       R0 R1 K4 ["grant"]
        3 RETURN                           R1 1

PROTO_7:
        0 JUMPIF                           R0 ; [+2]
        1 DUPTABLE                         R1 K4 [{[1] = "ready", ["canManage"] = True}]
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K5 ["getAllowedHttpDomainsForUniverse"]
       11 GETUPVAL                         R5 3
       12 CALL                             R4 1 1
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K6 ["getSelectedPresetForUniverse"]
       16 GETUPVAL                         R6 3
       17 CALL                             R5 1 -1
       18 CALL                             R1 -1 1
       19 DUPCLOSURE                       R3 K7 [PROTO_6]
       20 NAMECALL                         R1 R1 K8 ["andThen"]
       22 CALL                             R1 2 -1
       23 RETURN                           R1 -1

PROTO_8:
        0 JUMPIF                           R0 ; [+2]
        1 DUPTABLE                         R1 K4 [{[1] = "ready", ["canManage"] = False}]
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K5 ["hasOwnPermissionsForUniverse"]
        6 GETUPVAL                         R2 1
        7 CALL                             R1 1 1
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U1
       13 NAMECALL                         R1 R1 K6 ["andThen"]
       15 CALL                             R1 2 -1
       16 RETURN                           R1 -1

PROTO_9:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load experience %*: %*"]
        3 GETUPVAL                         R4 0
        4 MOVE                             R5 R0
        5 NAMECALL                         R2 R2 K3 ["format"]
        7 CALL                             R2 3 1
        8 CALL                             R1 1 0
        9 DUPTABLE                         R1 K6 [{["status"] = "failed"}]
       10 RETURN                           R1 1

PROTO_10:
        0 GETTABLEKS                       R3 R2 K0 ["offer"]
        2 GETTABLEKS                       R5 R2 K1 ["isGroup"]
        4 NOT                              R4 R5
        5 JUMPIFNOT                        R4 ; [+6]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K2 ["resolve"]
        9 LOADB                            R6 1
       10 CALL                             R5 1 1
       11 JUMP                             ; [+4]
       12 GETTABLEKS                       R5 R0 K3 ["canManageUniverse"]
       14 MOVE                             R6 R1
       15 CALL                             R5 1 1
       16 NEWCLOSURE                       R8 P0
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          VAL R3
       21 NAMECALL                         R6 R5 K4 ["andThen"]
       23 CALL                             R6 2 1
       24 NEWCLOSURE                       R8 P1
       25 CAPTURE                          VAL R1
       26 NAMECALL                         R6 R6 K5 ["catch"]
       28 CALL                             R6 2 1
       29 RETURN                           R6 1

PROTO_11:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLE                         R7 R0 R5
        7 SETTABLE                         R7 R1 R6
        8 FORGLOOP                         R2 2 ; [-3]
       10 RETURN                           R1 1

PROTO_12:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R1
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETUPVAL                         R11 0
        7 MOVE                             R12 R0
        8 FASTCALL1                        TONUMBER R8 ; [+3]
        9 MOVE                             R14 R8
       10 GETIMPORT                        R13 K1 [tonumber]
       12 CALL                             R13 1 1
       13 MOVE                             R14 R2
       14 CALL                             R11 3 1
       15 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       17 MOVE                             R10 R3
       18 GETIMPORT                        R9 K4 [table.insert]
       20 CALL                             R9 2 0
       21 FORGLOOP                         R4 2 ; [-16]
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K5 ["all"]
       26 MOVE                             R5 R3
       27 CALL                             R4 1 1
       28 NEWCLOSURE                       R6 P0
       29 CAPTURE                          VAL R1
       30 NAMECALL                         R4 R4 K6 ["andThen"]
       32 CALL                             R4 2 1
       33 RETURN                           R4 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["default"]
        3 GETUPVAL                         R1 0
        4 RETURN                           R1 1

PROTO_14:
        0 GETTABLEN                        R1 R0 2
        1 DUPTABLE                         R2 K3 [{"isGroup", "offer", "experiences"}]
        2 GETUPVAL                         R3 0
        3 SETTABLEKS                       R3 R2 K0 ["isGroup"]
        5 GETTABLEN                        R3 R0 1
        6 SETTABLEKS                       R3 R2 K1 ["offer"]
        8 GETTABLEKS                       R3 R1 K2 ["experiences"]
       10 SETTABLEKS                       R3 R2 K2 ["experiences"]
       12 GETUPVAL                         R3 0
       13 JUMPIFNOT                        R3 ; [+1]
       14 RETURN                           R2 1
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R5 R2 K1 ["offer"]
       18 GETUPVAL                         R6 2
       19 MOVE                             R7 R5
       20 GETTABLEKS                       R8 R4 K4 ["getAcceptedPermissionsForDefault"]
       22 GETTABLEKS                       R9 R4 K5 ["getAllowedHttpDomainsForDefault"]
       24 CALL                             R9 0 1
       25 GETTABLEKS                       R10 R4 K6 ["getSelectedPresetForDefault"]
       27 CALL                             R10 0 -1
       28 CALL                             R6 -1 1
       29 MOVE                             R3 R6
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          VAL R2
       32 NAMECALL                         R3 R3 K7 ["andThen"]
       34 CALL                             R3 2 -1
       35 RETURN                           R3 -1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["all"]
        3 NEWTABLE                         R4 0 2
        5 GETUPVAL                         R5 1
        6 MOVE                             R6 R0
        7 CALL                             R5 1 1
        8 GETUPVAL                         R6 2
        9 GETTABLEKS                       R6 R6 K1 ["ownedBy"]
       11 MOVE                             R7 R1
       12 CALL                             R6 1 -1
       13 SETLIST                          R4 R5 -1 [1]
       15 CALL                             R3 1 1
       16 NEWCLOSURE                       R5 P0
       17 CAPTURE                          VAL R2
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U3
       20 NAMECALL                         R3 R3 K2 ["andThen"]
       22 CALL                             R3 2 1
       23 RETURN                           R3 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["valuesOf"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["offer"]
        6 GETTABLEKS                       R2 R2 K2 ["universe"]
        8 MOVE                             R3 R0
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_17:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 NEWTABLE                         R3 0 0
        5 MOVE                             R4 R1
        6 LOADNIL                          R5
        7 LOADNIL                          R6
        8 FORGPREP                         R4
        9 GETTABLEKS                       R9 R8 K0 ["grant"]
       11 JUMPIFNOT                        R9 ; [+15]
       12 GETTABLEKS                       R10 R8 K0 ["grant"]
       14 GETTABLEKS                       R10 R10 K1 ["accepted"]
       16 GETUPVAL                         R11 0
       17 GETTABLEKS                       R11 R11 K2 ["valuesOf"]
       19 GETTABLEKS                       R12 R0 K3 ["offer"]
       21 GETTABLEKS                       R12 R12 K4 ["universe"]
       23 MOVE                             R13 R10
       24 CALL                             R11 2 1
       25 MOVE                             R9 R11
       26 SETTABLE                         R9 R3 R7
       27 FORGLOOP                         R4 2 ; [-19]
       29 GETTABLEKS                       R4 R0 K5 ["default"]
       31 JUMPIFNOT                        R4 ; [+3]
       32 GETTABLEKS                       R5 R4 K1 ["accepted"]
       34 JUMP                             ; [+2]
       35 NEWTABLE                         R5 0 0
       37 DUPTABLE                         R6 K10 [{"capabilities", "account", "assets", "default", "own", "offer"}]
       38 JUMPIFNOT                        R4 ; [+6]
       39 GETTABLEKS                       R8 R4 K11 ["level"]
       41 JUMPIFNOT                        R8 ; [+3]
       42 GETTABLEKS                       R7 R4 K11 ["level"]
       44 JUMP                             ; [+1]
       45 LOADK                            R7 K12 ["manual"]
       46 SETTABLEKS                       R7 R6 K6 ["capabilities"]
       48 GETUPVAL                         R7 0
       49 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       51 GETUPVAL                         R8 1
       52 GETTABLEKS                       R8 R8 K13 ["ACCOUNT"]
       54 MOVE                             R9 R5
       55 CALL                             R7 2 1
       56 SETTABLEKS                       R7 R6 K7 ["account"]
       58 GETUPVAL                         R7 0
       59 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       61 GETUPVAL                         R8 1
       62 GETTABLEKS                       R8 R8 K14 ["ASSETS"]
       64 MOVE                             R9 R5
       65 CALL                             R7 2 1
       66 SETTABLEKS                       R7 R6 K8 ["assets"]
       68 GETUPVAL                         R7 0
       69 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       71 GETTABLEKS                       R8 R0 K3 ["offer"]
       73 GETTABLEKS                       R8 R8 K4 ["universe"]
       75 MOVE                             R9 R5
       76 CALL                             R7 2 1
       77 SETTABLEKS                       R7 R6 K5 ["default"]
       79 SETTABLEKS                       R3 R6 K9 ["own"]
       81 GETTABLEKS                       R7 R0 K3 ["offer"]
       83 SETTABLEKS                       R7 R6 K3 ["offer"]
       85 RETURN                           R6 1

PROTO_18:
        0 GETTABLEKS                       R2 R0 K0 ["loaded"]
        2 GETTABLEKS                       R3 R0 K1 ["draft"]
        4 GETIMPORT                        R4 K4 [table.clone]
        6 GETTABLEKS                       R5 R0 K5 ["entries"]
        8 CALL                             R4 1 1
        9 MOVE                             R5 R1
       10 LOADNIL                          R6
       11 LOADNIL                          R7
       12 FORGPREP                         R5
       13 SETTABLE                         R9 R4 R8
       14 FORGLOOP                         R5 2 ; [-2]
       16 GETUPVAL                         R5 0
       17 MOVE                             R6 R2
       18 MOVE                             R7 R4
       19 CALL                             R5 2 1
       20 GETIMPORT                        R6 K4 [table.clone]
       22 MOVE                             R7 R3
       23 CALL                             R6 1 1
       24 GETIMPORT                        R7 K4 [table.clone]
       26 GETTABLEKS                       R8 R3 K6 ["own"]
       28 CALL                             R7 1 1
       29 SETTABLEKS                       R7 R6 K6 ["own"]
       31 MOVE                             R7 R1
       32 LOADNIL                          R8
       33 LOADNIL                          R9
       34 FORGPREP                         R7
       35 GETTABLEKS                       R12 R11 K7 ["grant"]
       37 JUMPIFNOT                        R12 ; [+11]
       38 GETTABLEKS                       R13 R6 K6 ["own"]
       40 GETTABLE                         R12 R13 R10
       41 JUMPIFNOTEQKNIL                  R12 ; [+7]
       43 GETTABLEKS                       R12 R6 K6 ["own"]
       45 GETTABLEKS                       R14 R5 K6 ["own"]
       47 GETTABLE                         R13 R14 R10
       48 SETTABLE                         R13 R12 R10
       49 FORGLOOP                         R7 2 ; [-15]
       51 GETIMPORT                        R7 K4 [table.clone]
       53 MOVE                             R8 R0
       54 CALL                             R7 1 1
       55 SETTABLEKS                       R4 R7 K5 ["entries"]
       57 SETTABLEKS                       R5 R7 K8 ["baseline"]
       59 SETTABLEKS                       R6 R7 K1 ["draft"]
       61 RETURN                           R7 1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["valuesOf"]
        4 MOVE                             R5 R0
        5 MOVE                             R6 R2
        6 CALL                             R4 2 1
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K0 ["valuesOf"]
       10 MOVE                             R6 R1
       11 MOVE                             R7 R2
       12 CALL                             R5 2 -1
       13 CALL                             R3 -1 -1
       14 RETURN                           R3 -1

PROTO_20:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["preset"]
        3 MOVE                             R4 R2
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R4 R0 K1 ["default"]
        7 JUMPIFNOT                        R3 ; [+7]
        8 JUMPIFNOT                        R4 ; [+6]
        9 GETTABLEKS                       R5 R2 K2 ["capabilities"]
       11 GETTABLEKS                       R6 R1 K2 ["capabilities"]
       13 JUMPIFNOTEQ                      R5 R6 ; [+3]
       15 LOADB                            R5 0
       16 RETURN                           R5 1
       17 GETTABLEKS                       R5 R0 K3 ["offer"]
       19 GETTABLEKS                       R7 R5 K4 ["presets"]
       21 GETTABLE                         R6 R7 R3
       22 NEWTABLE                         R7 0 2
       24 GETUPVAL                         R10 1
       25 GETTABLEKS                       R10 R10 K5 ["ACCOUNT"]
       27 GETUPVAL                         R11 1
       28 GETTABLEKS                       R11 R11 K6 ["ASSETS"]
       30 SETLIST                          R7 R10 2 [1]
       32 LOADNIL                          R8
       33 LOADNIL                          R9
       34 FORGPREP                         R7
       35 MOVE                             R12 R11
       36 LOADNIL                          R13
       37 LOADNIL                          R14
       38 FORGPREP                         R12
       39 GETUPVAL                         R17 2
       40 GETTABLEKS                       R17 R17 K7 ["isAvailable"]
       42 MOVE                             R18 R16
       43 GETTABLEKS                       R19 R5 K8 ["available"]
       45 CALL                             R17 2 1
       46 JUMPIFNOT                        R17 ; [+24]
       47 GETUPVAL                         R17 2
       48 GETTABLEKS                       R17 R17 K9 ["rowKeys"]
       50 MOVE                             R18 R16
       51 CALL                             R17 1 3
       52 FORGPREP                         R17
       53 GETTABLE                         R23 R6 R21
       54 JUMPIFEQKB                       R23 TRUE ; [+2]
       56 LOADB                            R22 0 +1
       57 LOADB                            R22 1
       58 GETTABLEKS                       R25 R4 K10 ["accepted"]
       60 GETTABLE                         R24 R25 R21
       61 JUMPIFEQKB                       R24 TRUE ; [+2]
       63 LOADB                            R23 0 +1
       64 LOADB                            R23 1
       65 JUMPIFEQ                         R22 R23 ; [+3]
       67 LOADB                            R22 1
       68 RETURN                           R22 1
       69 FORGLOOP                         R17 2 ; [-17]
       71 FORGLOOP                         R12 2 ; [-33]
       73 FORGLOOP                         R7 2 ; [-39]
       75 LOADB                            R7 0
       76 RETURN                           R7 1

PROTO_21:
        0 GETTABLEKS                       R4 R0 K0 ["isGroup"]
        2 NOT                              R3 R4
        3 JUMPIFNOT                        R3 ; [+45]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K1 ["ACCOUNT"]
        7 GETUPVAL                         R6 1
        8 GETUPVAL                         R7 0
        9 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       11 MOVE                             R8 R2
       12 MOVE                             R9 R5
       13 CALL                             R7 2 1
       14 GETUPVAL                         R8 0
       15 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       17 MOVE                             R9 R1
       18 MOVE                             R10 R5
       19 CALL                             R8 2 -1
       20 CALL                             R6 -1 1
       21 MOVE                             R4 R6
       22 NOT                              R3 R4
       23 JUMPIF                           R3 ; [+25]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K3 ["ASSETS"]
       27 GETUPVAL                         R6 1
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       31 MOVE                             R8 R2
       32 MOVE                             R9 R5
       33 CALL                             R7 2 1
       34 GETUPVAL                         R8 0
       35 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       37 MOVE                             R9 R1
       38 MOVE                             R10 R5
       39 CALL                             R8 2 -1
       40 CALL                             R6 -1 1
       41 MOVE                             R4 R6
       42 NOT                              R3 R4
       43 JUMPIF                           R3 ; [+5]
       44 GETUPVAL                         R3 2
       45 MOVE                             R4 R0
       46 MOVE                             R5 R1
       47 MOVE                             R6 R2
       48 CALL                             R3 3 1
       49 RETURN                           R3 1

PROTO_22:
        0 GETTABLEKS                       R4 R0 K0 ["isGroup"]
        2 NOT                              R3 R4
        3 JUMPIFNOT                        R3 ; [+76]
        4 LOADB                            R3 1
        5 GETTABLEKS                       R4 R2 K1 ["capabilities"]
        7 GETTABLEKS                       R5 R1 K1 ["capabilities"]
        9 JUMPIFNOTEQ                      R4 R5 ; [+70]
       11 GETTABLEKS                       R4 R0 K0 ["isGroup"]
       13 NOT                              R3 R4
       14 JUMPIFNOT                        R3 ; [+45]
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K2 ["ACCOUNT"]
       18 GETUPVAL                         R6 1
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K3 ["valuesOf"]
       22 MOVE                             R8 R2
       23 MOVE                             R9 R5
       24 CALL                             R7 2 1
       25 GETUPVAL                         R8 0
       26 GETTABLEKS                       R8 R8 K3 ["valuesOf"]
       28 MOVE                             R9 R1
       29 MOVE                             R10 R5
       30 CALL                             R8 2 -1
       31 CALL                             R6 -1 1
       32 MOVE                             R4 R6
       33 NOT                              R3 R4
       34 JUMPIF                           R3 ; [+25]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K4 ["ASSETS"]
       38 GETUPVAL                         R6 1
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K3 ["valuesOf"]
       42 MOVE                             R8 R2
       43 MOVE                             R9 R5
       44 CALL                             R7 2 1
       45 GETUPVAL                         R8 0
       46 GETTABLEKS                       R8 R8 K3 ["valuesOf"]
       48 MOVE                             R9 R1
       49 MOVE                             R10 R5
       50 CALL                             R8 2 -1
       51 CALL                             R6 -1 1
       52 MOVE                             R4 R6
       53 NOT                              R3 R4
       54 JUMPIF                           R3 ; [+5]
       55 GETUPVAL                         R3 2
       56 MOVE                             R4 R0
       57 MOVE                             R5 R1
       58 MOVE                             R6 R2
       59 CALL                             R3 3 1
       60 JUMPIF                           R3 ; [+19]
       61 GETUPVAL                         R5 0
       62 GETTABLEKS                       R5 R5 K5 ["DEFAULT"]
       64 GETUPVAL                         R6 1
       65 GETUPVAL                         R7 0
       66 GETTABLEKS                       R7 R7 K3 ["valuesOf"]
       68 MOVE                             R8 R2
       69 MOVE                             R9 R5
       70 CALL                             R7 2 1
       71 GETUPVAL                         R8 0
       72 GETTABLEKS                       R8 R8 K3 ["valuesOf"]
       74 MOVE                             R9 R1
       75 MOVE                             R10 R5
       76 CALL                             R8 2 -1
       77 CALL                             R6 -1 1
       78 MOVE                             R4 R6
       79 NOT                              R3 R4
       80 RETURN                           R3 1

PROTO_23:
        0 GETTABLEKS                       R4 R0 K0 ["isGroup"]
        2 NOT                              R3 R4
        3 JUMPIFNOT                        R3 ; [+45]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K1 ["ACCOUNT"]
        7 GETUPVAL                         R6 1
        8 GETUPVAL                         R7 0
        9 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       11 MOVE                             R8 R2
       12 MOVE                             R9 R5
       13 CALL                             R7 2 1
       14 GETUPVAL                         R8 0
       15 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       17 MOVE                             R9 R1
       18 MOVE                             R10 R5
       19 CALL                             R8 2 -1
       20 CALL                             R6 -1 1
       21 MOVE                             R4 R6
       22 NOT                              R3 R4
       23 JUMPIF                           R3 ; [+25]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K3 ["ASSETS"]
       27 GETUPVAL                         R6 1
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K2 ["valuesOf"]
       31 MOVE                             R8 R2
       32 MOVE                             R9 R5
       33 CALL                             R7 2 1
       34 GETUPVAL                         R8 0
       35 GETTABLEKS                       R8 R8 K2 ["valuesOf"]
       37 MOVE                             R9 R1
       38 MOVE                             R10 R5
       39 CALL                             R8 2 -1
       40 CALL                             R6 -1 1
       41 MOVE                             R4 R6
       42 NOT                              R3 R4
       43 JUMPIF                           R3 ; [+5]
       44 GETUPVAL                         R3 2
       45 MOVE                             R4 R0
       46 MOVE                             R5 R1
       47 MOVE                             R6 R2
       48 CALL                             R3 3 1
       49 RETURN                           R3 1

PROTO_24:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETTABLEKS                       R2 R1 K0 ["status"]
        5 JUMPIFEQKS                       R2 K1 ["ready"] ; [+14]
        7 GETUPVAL                         R3 1
        8 GETTABLE                         R2 R3 R0
        9 JUMPIF                           R2 ; [+10]
       10 GETUPVAL                         R2 1
       11 LOADB                            R3 1
       12 SETTABLE                         R3 R2 R0
       13 GETUPVAL                         R3 2
       14 FASTCALL2                        TABLE_INSERT R3 R0 ; [+4]
       16 MOVE                             R4 R0
       17 GETIMPORT                        R2 K4 [table.insert]
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_25:
        0 NEWTABLE                         R4 0 0
        2 NEWTABLE                         R5 0 0
        4 NEWCLOSURE                       R6 P0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R5
        7 CAPTURE                          VAL R4
        8 GETTABLEKS                       R7 R3 K0 ["own"]
       10 LOADNIL                          R8
       11 LOADNIL                          R9
       12 FORGPREP                         R7
       13 GETTABLE                         R12 R1 R10
       14 JUMPIFNOT                        R12 ; [+4]
       15 GETTABLEKS                       R13 R12 K1 ["status"]
       17 JUMPIFEQKS                       R13 K2 ["ready"] ; [+12]
       19 GETTABLE                         R13 R5 R10
       20 JUMPIF                           R13 ; [+9]
       21 LOADB                            R13 1
       22 SETTABLE                         R13 R5 R10
       23 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       25 MOVE                             R14 R4
       26 MOVE                             R15 R10
       27 GETIMPORT                        R13 K5 [table.insert]
       29 CALL                             R13 2 0
       30 FORGLOOP                         R7 1 ; [-18]
       32 GETTABLEKS                       R8 R0 K6 ["isGroup"]
       34 NOT                              R7 R8
       35 JUMPIFNOT                        R7 ; [+45]
       36 GETUPVAL                         R9 0
       37 GETTABLEKS                       R9 R9 K7 ["ACCOUNT"]
       39 GETUPVAL                         R10 1
       40 GETUPVAL                         R11 0
       41 GETTABLEKS                       R11 R11 K8 ["valuesOf"]
       43 MOVE                             R12 R3
       44 MOVE                             R13 R9
       45 CALL                             R11 2 1
       46 GETUPVAL                         R12 0
       47 GETTABLEKS                       R12 R12 K8 ["valuesOf"]
       49 MOVE                             R13 R2
       50 MOVE                             R14 R9
       51 CALL                             R12 2 -1
       52 CALL                             R10 -1 1
       53 MOVE                             R8 R10
       54 NOT                              R7 R8
       55 JUMPIF                           R7 ; [+25]
       56 GETUPVAL                         R9 0
       57 GETTABLEKS                       R9 R9 K9 ["ASSETS"]
       59 GETUPVAL                         R10 1
       60 GETUPVAL                         R11 0
       61 GETTABLEKS                       R11 R11 K8 ["valuesOf"]
       63 MOVE                             R12 R3
       64 MOVE                             R13 R9
       65 CALL                             R11 2 1
       66 GETUPVAL                         R12 0
       67 GETTABLEKS                       R12 R12 K8 ["valuesOf"]
       69 MOVE                             R13 R2
       70 MOVE                             R14 R9
       71 CALL                             R12 2 -1
       72 CALL                             R10 -1 1
       73 MOVE                             R8 R10
       74 NOT                              R7 R8
       75 JUMPIF                           R7 ; [+5]
       76 GETUPVAL                         R7 2
       77 MOVE                             R8 R0
       78 MOVE                             R9 R2
       79 MOVE                             R10 R3
       80 CALL                             R7 3 1
       81 JUMPIFNOT                        R7 ; [+30]
       82 GETTABLEKS                       R7 R0 K10 ["experiences"]
       84 LOADNIL                          R8
       85 LOADNIL                          R9
       86 FORGPREP                         R7
       87 GETTABLEKS                       R13 R11 K11 ["id"]
       89 FASTCALL1                        TOSTRING R13 ; [+2]
       90 GETIMPORT                        R12 K13 [tostring]
       92 CALL                             R12 1 1
       93 GETTABLE                         R13 R1 R12
       94 JUMPIFNOT                        R13 ; [+4]
       95 GETTABLEKS                       R14 R13 K1 ["status"]
       97 JUMPIFEQKS                       R14 K2 ["ready"] ; [+12]
       99 GETTABLE                         R14 R5 R12
      100 JUMPIF                           R14 ; [+9]
      101 LOADB                            R14 1
      102 SETTABLE                         R14 R5 R12
      103 FASTCALL2                        TABLE_INSERT R4 R12 ; [+5]
      105 MOVE                             R15 R4
      106 MOVE                             R16 R12
      107 GETIMPORT                        R14 K5 [table.insert]
      109 CALL                             R14 2 0
      110 FORGLOOP                         R7 2 ; [-24]
      112 GETIMPORT                        R7 K15 [table.sort]
      114 MOVE                             R8 R4
      115 CALL                             R7 1 0
      116 RETURN                           R4 1

PROTO_26:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["sameKeys"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_27:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["valuesOf"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_28:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R2
        3 CALL                             R3 1 1
        4 GETUPVAL                         R4 0
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 JUMPIFNOT                        R8 ; [+2]
        9 LOADB                            R9 1
       10 JUMP                             ; [+1]
       11 LOADNIL                          R9
       12 SETTABLE                         R9 R3 R7
       13 FORGLOOP                         R4 2 ; [-6]
       15 NEWTABLE                         R4 0 1
       17 DUPTABLE                         R5 K6 [{"items", "values", "baseline"}]
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K7 ["universe"]
       21 SETTABLEKS                       R6 R5 K3 ["items"]
       23 SETTABLEKS                       R0 R5 K4 ["values"]
       25 SETTABLEKS                       R1 R5 K5 ["baseline"]
       27 SETLIST                          R4 R5 1 [1]
       29 GETUPVAL                         R5 2
       30 GETTABLEKS                       R5 R5 K8 ["grantKeys"]
       32 MOVE                             R6 R4
       33 MOVE                             R7 R3
       34 GETUPVAL                         R8 1
       35 GETTABLEKS                       R8 R8 K9 ["available"]
       37 CALL                             R5 3 -1
       38 RETURN                           R5 -1

PROTO_29:
        0 GETTABLEKS                       R4 R0 K0 ["offer"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["preset"]
        5 MOVE                             R6 R3
        6 CALL                             R5 1 1
        7 DUPCLOSURE                       R6 K2 [PROTO_26]
        8 CAPTURE                          UPVAL U1
        9 DUPCLOSURE                       R7 K3 [PROTO_27]
       10 CAPTURE                          UPVAL U0
       11 GETTABLEKS                       R9 R0 K4 ["isGroup"]
       13 JUMPIFNOT                        R9 ; [+3]
       14 NEWTABLE                         R8 0 0
       16 JUMP                             ; [+64]
       17 NEWTABLE                         R8 0 2
       19 DUPTABLE                         R9 K8 [{"items", "values", "baseline"}]
       20 GETUPVAL                         R10 2
       21 GETTABLEKS                       R10 R10 K9 ["ACCOUNT"]
       23 SETTABLEKS                       R10 R9 K5 ["items"]
       25 GETUPVAL                         R11 0
       26 GETTABLEKS                       R11 R11 K9 ["ACCOUNT"]
       28 GETUPVAL                         R12 0
       29 GETTABLEKS                       R12 R12 K10 ["valuesOf"]
       31 MOVE                             R13 R3
       32 MOVE                             R14 R11
       33 CALL                             R12 2 1
       34 MOVE                             R10 R12
       35 SETTABLEKS                       R10 R9 K6 ["values"]
       37 GETUPVAL                         R11 0
       38 GETTABLEKS                       R11 R11 K9 ["ACCOUNT"]
       40 GETUPVAL                         R12 0
       41 GETTABLEKS                       R12 R12 K10 ["valuesOf"]
       43 MOVE                             R13 R2
       44 MOVE                             R14 R11
       45 CALL                             R12 2 1
       46 MOVE                             R10 R12
       47 SETTABLEKS                       R10 R9 K7 ["baseline"]
       49 DUPTABLE                         R10 K8 [{"items", "values", "baseline"}]
       50 GETUPVAL                         R11 2
       51 GETTABLEKS                       R11 R11 K11 ["ASSETS"]
       53 SETTABLEKS                       R11 R10 K5 ["items"]
       55 GETUPVAL                         R12 0
       56 GETTABLEKS                       R12 R12 K11 ["ASSETS"]
       58 GETUPVAL                         R13 0
       59 GETTABLEKS                       R13 R13 K10 ["valuesOf"]
       61 MOVE                             R14 R3
       62 MOVE                             R15 R12
       63 CALL                             R13 2 1
       64 MOVE                             R11 R13
       65 SETTABLEKS                       R11 R10 K6 ["values"]
       67 GETUPVAL                         R12 0
       68 GETTABLEKS                       R12 R12 K11 ["ASSETS"]
       70 GETUPVAL                         R13 0
       71 GETTABLEKS                       R13 R13 K10 ["valuesOf"]
       73 MOVE                             R14 R2
       74 MOVE                             R15 R12
       75 CALL                             R13 2 1
       76 MOVE                             R11 R13
       77 SETTABLEKS                       R11 R10 K7 ["baseline"]
       79 SETLIST                          R8 R9 2 [1]
       81 GETTABLEKS                       R9 R0 K12 ["default"]
       83 LOADB                            R10 0
       84 JUMPIFEQKNIL                     R9 ; [+81]
       86 GETTABLEKS                       R11 R0 K4 ["isGroup"]
       88 NOT                              R10 R11
       89 JUMPIFNOT                        R10 ; [+76]
       90 LOADB                            R10 1
       91 GETTABLEKS                       R11 R3 K13 ["capabilities"]
       93 GETTABLEKS                       R12 R2 K13 ["capabilities"]
       95 JUMPIFNOTEQ                      R11 R12 ; [+70]
       97 GETTABLEKS                       R11 R0 K4 ["isGroup"]
       99 NOT                              R10 R11
      100 JUMPIFNOT                        R10 ; [+45]
      101 GETUPVAL                         R12 0
      102 GETTABLEKS                       R12 R12 K9 ["ACCOUNT"]
      104 GETUPVAL                         R13 3
      105 GETUPVAL                         R14 0
      106 GETTABLEKS                       R14 R14 K10 ["valuesOf"]
      108 MOVE                             R15 R3
      109 MOVE                             R16 R12
      110 CALL                             R14 2 1
      111 GETUPVAL                         R15 0
      112 GETTABLEKS                       R15 R15 K10 ["valuesOf"]
      114 MOVE                             R16 R2
      115 MOVE                             R17 R12
      116 CALL                             R15 2 -1
      117 CALL                             R13 -1 1
      118 MOVE                             R11 R13
      119 NOT                              R10 R11
      120 JUMPIF                           R10 ; [+25]
      121 GETUPVAL                         R12 0
      122 GETTABLEKS                       R12 R12 K11 ["ASSETS"]
      124 GETUPVAL                         R13 3
      125 GETUPVAL                         R14 0
      126 GETTABLEKS                       R14 R14 K10 ["valuesOf"]
      128 MOVE                             R15 R3
      129 MOVE                             R16 R12
      130 CALL                             R14 2 1
      131 GETUPVAL                         R15 0
      132 GETTABLEKS                       R15 R15 K10 ["valuesOf"]
      134 MOVE                             R16 R2
      135 MOVE                             R17 R12
      136 CALL                             R15 2 -1
      137 CALL                             R13 -1 1
      138 MOVE                             R11 R13
      139 NOT                              R10 R11
      140 JUMPIF                           R10 ; [+5]
      141 GETUPVAL                         R10 4
      142 MOVE                             R11 R0
      143 MOVE                             R12 R2
      144 MOVE                             R13 R3
      145 CALL                             R10 3 1
      146 JUMPIF                           R10 ; [+19]
      147 GETUPVAL                         R12 0
      148 GETTABLEKS                       R12 R12 K14 ["DEFAULT"]
      150 GETUPVAL                         R13 3
      151 GETUPVAL                         R14 0
      152 GETTABLEKS                       R14 R14 K10 ["valuesOf"]
      154 MOVE                             R15 R3
      155 MOVE                             R16 R12
      156 CALL                             R14 2 1
      157 GETUPVAL                         R15 0
      158 GETTABLEKS                       R15 R15 K10 ["valuesOf"]
      160 MOVE                             R16 R2
      161 MOVE                             R17 R12
      162 CALL                             R15 2 -1
      163 CALL                             R13 -1 1
      164 MOVE                             R11 R13
      165 NOT                              R10 R11
      166 JUMPIFNOT                        R10 ; [+9]
      167 JUMPIFNOT                        R5 ; [+8]
      168 GETUPVAL                         R11 1
      169 GETTABLEKS                       R11 R11 K15 ["sorted"]
      171 GETTABLEKS                       R13 R4 K16 ["presets"]
      173 GETTABLE                         R12 R13 R5
      174 CALL                             R11 1 1
      175 JUMP                             ; [+1]
      176 LOADNIL                          R11
      177 NEWTABLE                         R12 0 0
      179 JUMPIFNOT                        R9 ; [+50]
      180 GETUPVAL                         R13 1
      181 GETTABLEKS                       R13 R13 K17 ["setOf"]
      183 MOVE                             R14 R11
      184 JUMPIF                           R14 ; [+9]
      185 GETUPVAL                         R14 1
      186 GETTABLEKS                       R14 R14 K18 ["grantKeys"]
      188 MOVE                             R15 R8
      189 GETTABLEKS                       R16 R9 K19 ["accepted"]
      191 GETTABLEKS                       R17 R4 K20 ["available"]
      193 CALL                             R14 3 1
      194 CALL                             R13 1 1
      195 MOVE                             R14 R8
      196 LOADNIL                          R15
      197 LOADNIL                          R16
      198 FORGPREP                         R14
      199 GETTABLEKS                       R19 R18 K5 ["items"]
      201 LOADNIL                          R20
      202 LOADNIL                          R21
      203 FORGPREP                         R19
      204 GETUPVAL                         R24 1
      205 GETTABLEKS                       R24 R24 K21 ["isAvailable"]
      207 MOVE                             R25 R23
      208 GETTABLEKS                       R26 R4 K20 ["available"]
      210 CALL                             R24 2 1
      211 JUMPIFNOT                        R24 ; [+14]
      212 GETUPVAL                         R24 1
      213 GETTABLEKS                       R24 R24 K22 ["rowKeys"]
      215 MOVE                             R25 R23
      216 CALL                             R24 1 3
      217 FORGPREP                         R24
      218 GETTABLE                         R30 R13 R28
      219 JUMPIFEQKB                       R30 TRUE ; [+2]
      221 LOADB                            R29 0 +1
      222 LOADB                            R29 1
      223 SETTABLE                         R29 R12 R28
      224 FORGLOOP                         R24 2 ; [-7]
      226 FORGLOOP                         R19 2 ; [-23]
      228 FORGLOOP                         R14 2 ; [-30]
      230 NEWCLOSURE                       R13 P2
      231 CAPTURE                          VAL R12
      232 CAPTURE                          VAL R4
      233 CAPTURE                          UPVAL U1
      234 DUPTABLE                         R14 K25 [{"writes", "resets"}]
      235 NEWTABLE                         R15 0 0
      237 SETTABLEKS                       R15 R14 K23 ["writes"]
      239 NEWTABLE                         R15 0 0
      241 SETTABLEKS                       R15 R14 K24 ["resets"]
      243 GETUPVAL                         R16 0
      244 GETTABLEKS                       R16 R16 K14 ["DEFAULT"]
      246 GETUPVAL                         R17 0
      247 GETTABLEKS                       R17 R17 K10 ["valuesOf"]
      249 MOVE                             R18 R2
      250 MOVE                             R19 R16
      251 CALL                             R17 2 1
      252 MOVE                             R15 R17
      253 JUMPIFNOT                        R9 ; [+29]
      254 JUMPIFNOT                        R10 ; [+28]
      255 MOVE                             R16 R11
      256 JUMPIF                           R16 ; [+7]
      257 MOVE                             R16 R13
      258 GETTABLEKS                       R17 R3 K12 ["default"]
      260 MOVE                             R18 R15
      261 GETTABLEKS                       R19 R9 K19 ["accepted"]
      263 CALL                             R16 3 1
      264 GETTABLEKS                       R18 R9 K19 ["accepted"]
      266 GETUPVAL                         R19 1
      267 GETTABLEKS                       R19 R19 K26 ["sameKeys"]
      269 MOVE                             R20 R16
      270 MOVE                             R21 R18
      271 CALL                             R19 2 1
      272 MOVE                             R17 R19
      273 JUMPIF                           R17 ; [+9]
      274 DUPTABLE                         R17 K29 [{"keys", "domains"}]
      275 SETTABLEKS                       R16 R17 K27 ["keys"]
      277 GETTABLEKS                       R18 R9 K28 ["domains"]
      279 SETTABLEKS                       R18 R17 K28 ["domains"]
      281 SETTABLEKS                       R17 R14 K12 ["default"]
      283 GETTABLEKS                       R16 R0 K30 ["experiences"]
      285 LOADNIL                          R17
      286 LOADNIL                          R18
      287 FORGPREP                         R16
      288 GETTABLEKS                       R22 R20 K31 ["id"]
      290 FASTCALL1                        TOSTRING R22 ; [+2]
      291 GETIMPORT                        R21 K33 [tostring]
      293 CALL                             R21 1 1
      294 GETTABLE                         R22 R1 R21
      295 JUMPIFNOT                        R22 ; [+74]
      296 GETTABLEKS                       R23 R22 K34 ["status"]
      298 JUMPIFNOTEQKS                    R23 K35 ["ready"] ; [+71]
      300 GETTABLEKS                       R23 R22 K36 ["canManage"]
      302 JUMPIFNOT                        R23 ; [+67]
      303 GETTABLEKS                       R23 R22 K37 ["grant"]
      305 GETTABLEKS                       R25 R3 K38 ["own"]
      307 GETTABLE                         R24 R25 R21
      308 JUMPIFNOT                        R24 ; [+51]
      309 OR                               R25 R23 R9
      310 JUMPIFNOT                        R23 ; [+4]
      311 GETTABLEKS                       R27 R2 K38 ["own"]
      313 GETTABLE                         R26 R27 R21
      314 JUMP                             ; [+1]
      315 MOVE                             R26 R15
      316 MOVE                             R27 R13
      317 MOVE                             R28 R24
      318 MOVE                             R29 R26
      319 JUMPIFNOT                        R25 ; [+3]
      320 GETTABLEKS                       R30 R25 K19 ["accepted"]
      322 JUMP                             ; [+2]
      323 NEWTABLE                         R30 0 0
      325 CALL                             R27 3 1
      326 JUMPIFNOT                        R23 ; [+10]
      327 GETTABLEKS                       R29 R23 K19 ["accepted"]
      329 GETUPVAL                         R30 1
      330 GETTABLEKS                       R30 R30 K26 ["sameKeys"]
      332 MOVE                             R31 R27
      333 MOVE                             R32 R29
      334 CALL                             R30 2 1
      335 MOVE                             R28 R30
      336 JUMPIF                           R28 ; [+33]
      337 GETTABLEKS                       R29 R14 K23 ["writes"]
      339 DUPTABLE                         R30 K40 [{"universeId", "keys", "domains"}]
      340 GETTABLEKS                       R31 R20 K31 ["id"]
      342 SETTABLEKS                       R31 R30 K39 ["universeId"]
      344 SETTABLEKS                       R27 R30 K27 ["keys"]
      346 JUMPIFNOT                        R25 ; [+3]
      347 GETTABLEKS                       R31 R25 K28 ["domains"]
      349 JUMP                             ; [+2]
      350 NEWTABLE                         R31 0 0
      352 SETTABLEKS                       R31 R30 K28 ["domains"]
      354 FASTCALL2                        TABLE_INSERT R29 R30 ; [+3]
      356 GETIMPORT                        R28 K43 [table.insert]
      358 CALL                             R28 2 0
      359 JUMP                             ; [+10]
      360 JUMPIFNOT                        R23 ; [+9]
      361 GETTABLEKS                       R26 R14 K24 ["resets"]
      363 GETTABLEKS                       R27 R20 K31 ["id"]
      365 FASTCALL2                        TABLE_INSERT R26 R27 ; [+3]
      367 GETIMPORT                        R25 K43 [table.insert]
      369 CALL                             R25 2 0
      370 FORGLOOP                         R16 2 ; [-83]
      372 RETURN                           R14 1

PROTO_30:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["writes"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R10 R6 K1 ["universeId"]
        9 FASTCALL1                        TOSTRING R10 ; [+2]
       10 GETIMPORT                        R9 K3 [tostring]
       12 CALL                             R9 1 1
       13 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       15 MOVE                             R8 R1
       16 GETIMPORT                        R7 K6 [table.insert]
       18 CALL                             R7 2 0
       19 FORGLOOP                         R2 2 ; [-13]
       21 GETTABLEKS                       R2 R0 K7 ["resets"]
       23 LOADNIL                          R3
       24 LOADNIL                          R4
       25 FORGPREP                         R2
       26 FASTCALL1                        TOSTRING R6 ; [+3]
       27 MOVE                             R10 R6
       28 GETIMPORT                        R9 K3 [tostring]
       30 CALL                             R9 1 1
       31 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       33 MOVE                             R8 R1
       34 GETIMPORT                        R7 K6 [table.insert]
       36 CALL                             R7 2 0
       37 FORGLOOP                         R2 2 ; [-12]
       39 RETURN                           R1 1

PROTO_31:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["reject"]
        4 LOADK                            R2 K1 ["not persisted"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 LOADNIL                          R1
        8 RETURN                           R1 1

PROTO_32:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["writes"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 MOVE                             R7 R0
        9 GETUPVAL                         R8 1
       10 GETTABLEKS                       R8 R8 K1 ["savePermissionsForUniverse"]
       12 GETTABLEKS                       R9 R5 K2 ["universeId"]
       14 GETTABLEKS                       R10 R5 K3 ["keys"]
       16 GETTABLEKS                       R11 R5 K4 ["domains"]
       18 CALL                             R8 3 1
       19 GETUPVAL                         R10 2
       20 NAMECALL                         R8 R8 K5 ["andThen"]
       22 CALL                             R8 2 -1
       23 FASTCALL                         TABLE_INSERT ; [+2]
       24 GETIMPORT                        R6 K8 [table.insert]
       26 CALL                             R6 -1 0
       27 FORGLOOP                         R1 2 ; [-20]
       29 GETUPVAL                         R1 0
       30 GETTABLEKS                       R1 R1 K9 ["resets"]
       32 LOADNIL                          R2
       33 LOADNIL                          R3
       34 FORGPREP                         R1
       35 MOVE                             R7 R0
       36 GETUPVAL                         R8 1
       37 GETTABLEKS                       R8 R8 K10 ["resetPermissionsForUniverse"]
       39 MOVE                             R9 R5
       40 CALL                             R8 1 1
       41 GETUPVAL                         R10 2
       42 NAMECALL                         R8 R8 K5 ["andThen"]
       44 CALL                             R8 2 -1
       45 FASTCALL                         TABLE_INSERT ; [+2]
       46 GETIMPORT                        R6 K8 [table.insert]
       48 CALL                             R6 -1 0
       49 FORGLOOP                         R1 2 ; [-15]
       51 GETUPVAL                         R1 3
       52 GETTABLEKS                       R1 R1 K11 ["allSettled"]
       54 MOVE                             R2 R0
       55 CALL                             R1 1 -1
       56 RETURN                           R1 -1

PROTO_33:
        0 GETTABLEKS                       R2 R1 K0 ["default"]
        2 JUMPIFNOT                        R2 ; [+12]
        3 GETTABLEKS                       R3 R0 K1 ["savePermissionsForDefault"]
        5 GETTABLEKS                       R4 R2 K2 ["keys"]
        7 GETTABLEKS                       R5 R2 K3 ["domains"]
        9 CALL                             R3 2 1
       10 GETUPVAL                         R5 0
       11 NAMECALL                         R3 R3 K4 ["andThen"]
       13 CALL                             R3 2 1
       14 JUMP                             ; [+5]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K5 ["resolve"]
       18 LOADNIL                          R4
       19 CALL                             R3 1 1
       20 NEWCLOSURE                       R6 P0
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          UPVAL U2
       25 NAMECALL                         R4 R3 K4 ["andThen"]
       27 CALL                             R4 2 1
       28 RETURN                           R4 1

PROTO_34:
        0 DUPTABLE                         R1 K2 [{"default", "entries"}]
        1 GETTABLEN                        R2 R0 1
        2 SETTABLEKS                       R2 R1 K0 ["default"]
        4 GETTABLEN                        R2 R0 2
        5 SETTABLEKS                       R2 R1 K1 ["entries"]
        7 RETURN                           R1 1

PROTO_35:
        0 NEWTABLE                         R3 0 2
        2 GETTABLEKS                       R5 R1 K0 ["isGroup"]
        4 JUMPIFNOT                        R5 ; [+6]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["resolve"]
        8 LOADNIL                          R5
        9 CALL                             R4 1 1
       10 JUMP                             ; [+14]
       11 GETTABLEKS                       R5 R1 K2 ["offer"]
       13 GETUPVAL                         R6 1
       14 MOVE                             R7 R5
       15 GETTABLEKS                       R8 R0 K3 ["getAcceptedPermissionsForDefault"]
       17 GETTABLEKS                       R9 R0 K4 ["getAllowedHttpDomainsForDefault"]
       19 CALL                             R9 0 1
       20 GETTABLEKS                       R10 R0 K5 ["getSelectedPresetForDefault"]
       22 CALL                             R10 0 -1
       23 CALL                             R6 -1 1
       24 MOVE                             R4 R6
       25 GETUPVAL                         R5 2
       26 MOVE                             R6 R0
       27 MOVE                             R7 R2
       28 MOVE                             R8 R1
       29 CALL                             R5 3 1
       30 SETLIST                          R3 R4 2 [1]
       32 GETUPVAL                         R4 3
       33 GETTABLEKS                       R4 R4 K6 ["all"]
       35 MOVE                             R5 R3
       36 CALL                             R4 1 1
       37 DUPCLOSURE                       R6 K7 [PROTO_34]
       38 NAMECALL                         R4 R4 K8 ["andThen"]
       40 CALL                             R4 2 1
       41 RETURN                           R4 1

PROTO_36:
        0 GETIMPORT                        R4 K2 [table.clone]
        2 GETTABLEKS                       R5 R0 K3 ["loaded"]
        4 CALL                             R4 1 1
        5 SETTABLEKS                       R1 R4 K4 ["default"]
        7 GETIMPORT                        R5 K2 [table.clone]
        9 GETTABLEKS                       R6 R0 K5 ["entries"]
       11 CALL                             R5 1 1
       12 MOVE                             R6 R2
       13 LOADNIL                          R7
       14 LOADNIL                          R8
       15 FORGPREP                         R6
       16 SETTABLE                         R10 R5 R9
       17 FORGLOOP                         R6 2 ; [-2]
       19 GETUPVAL                         R6 0
       20 MOVE                             R7 R4
       21 MOVE                             R8 R5
       22 CALL                             R6 2 1
       23 GETIMPORT                        R7 K2 [table.clone]
       25 MOVE                             R8 R0
       26 CALL                             R7 1 1
       27 SETTABLEKS                       R4 R7 K3 ["loaded"]
       29 SETTABLEKS                       R5 R7 K5 ["entries"]
       31 SETTABLEKS                       R6 R7 K6 ["baseline"]
       33 JUMPIFNOT                        R3 ; [+2]
       34 MOVE                             R8 R6
       35 JUMP                             ; [+2]
       36 GETTABLEKS                       R8 R0 K7 ["draft"]
       38 SETTABLEKS                       R8 R7 K7 ["draft"]
       40 LOADB                            R8 0
       41 SETTABLEKS                       R8 R7 K8 ["isSaving"]
       43 NOT                              R8 R3
       44 SETTABLEKS                       R8 R7 K9 ["saveFailed"]
       46 RETURN                           R7 1

PROTO_37:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["status"]
        6 JUMPIFNOTEQKS                    R6 K1 ["loading"] ; [+3]
        8 LOADB                            R6 1
        9 RETURN                           R6 1
       10 FORGLOOP                         R1 2 ; [-7]
       12 LOADB                            R1 0
       13 RETURN                           R1 1

PROTO_38:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 NEWTABLE                         R3 0 0
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 2
        9 DUPTABLE                         R3 K10 [{[1] = "ready", ["session"], ["loaded"], ["entries"], ["baseline"], ["draft"], ["isSaving"] = False, ["saveFailed"] = False}]
       10 NEWTABLE                         R4 0 0
       12 SETTABLEKS                       R4 R3 K2 ["session"]
       14 SETTABLEKS                       R0 R3 K3 ["loaded"]
       16 NEWTABLE                         R4 0 0
       18 SETTABLEKS                       R4 R3 K4 ["entries"]
       20 SETTABLEKS                       R1 R3 K5 ["baseline"]
       22 SETTABLEKS                       R1 R3 K6 ["draft"]
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_39:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 JUMPIFNOT                        R1 ; [+3]
       10 GETUPVAL                         R1 1
       11 GETUPVAL                         R2 2
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_40:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_41:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 GETUPVAL                         R2 1
        3 CALL                             R1 1 0
        4 GETUPVAL                         R1 2
        5 GETUPVAL                         R2 3
        6 GETUPVAL                         R3 4
        7 GETUPVAL                         R4 5
        8 CALL                             R1 3 1
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          REF R0
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U0
       13 NAMECALL                         R1 R1 K0 ["andThen"]
       15 CALL                             R1 2 1
       16 NEWCLOSURE                       R3 P1
       17 CAPTURE                          REF R0
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          UPVAL U7
       20 NAMECALL                         R1 R1 K1 ["catch"]
       22 CALL                             R1 2 0
       23 NEWCLOSURE                       R1 P2
       24 CAPTURE                          REF R0
       25 CLOSEUPVALS                      R0
       26 RETURN                           R1 1

PROTO_42:
        0 GETTABLEKS                       R1 R0 K0 ["status"]
        2 JUMPIFNOTEQKS                    R1 K1 ["ready"] ; [+7]
        4 GETTABLEKS                       R1 R0 K2 ["isSaving"]
        6 JUMPIF                           R1 ; [+3]
        7 GETTABLEKS                       R1 R0 K3 ["draft"]
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 1
       11 GETIMPORT                        R1 K6 [table.clone]
       13 MOVE                             R2 R0
       14 CALL                             R1 1 1
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R3 R0 K3 ["draft"]
       18 CALL                             R2 1 1
       19 SETTABLEKS                       R2 R1 K3 ["draft"]
       21 LOADB                            R2 0
       22 SETTABLEKS                       R2 R1 K7 ["saveFailed"]
       24 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_44:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K3 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K3 [table.clone]
       12 GETTABLEKS                       R3 R0 K4 ["entries"]
       14 CALL                             R2 1 1
       15 SETTABLEKS                       R2 R1 K4 ["entries"]
       17 GETTABLEKS                       R2 R1 K4 ["entries"]
       19 GETUPVAL                         R3 1
       20 DUPTABLE                         R4 K7 [{["status"] = "loading"}]
       21 SETTABLE                         R4 R2 R3
       22 RETURN                           R1 1

PROTO_45:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 NEWTABLE                         R3 1 0
       10 GETUPVAL                         R4 2
       11 GETUPVAL                         R5 3
       12 SETTABLE                         R5 R3 R4
       13 CALL                             R1 2 1
       14 RETURN                           R1 1

PROTO_46:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETUPVAL                         R3 1
        4 GETTABLE                         R1 R2 R3
        5 GETUPVAL                         R2 2
        6 JUMPIFNOTEQ                      R1 R2 ; [+7]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["current"]
       11 GETUPVAL                         R2 1
       12 LOADNIL                          R3
       13 SETTABLE                         R3 R1 R2
       14 GETUPVAL                         R1 3
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETTABLEKS                       R2 R1 K1 ["loaded"]
        5 GETTABLEKS                       R3 R1 K2 ["session"]
        7 GETTABLEKS                       R5 R1 K3 ["entries"]
        9 GETTABLE                         R4 R5 R0
       10 GETTABLEKS                       R5 R1 K4 ["status"]
       12 JUMPIFNOTEQKS                    R5 K5 ["ready"] ; [+6]
       14 GETTABLEKS                       R5 R1 K6 ["isSaving"]
       16 JUMPIF                           R5 ; [+2]
       17 JUMPIFNOT                        R2 ; [+1]
       18 JUMPIF                           R3 ; [+1]
       19 RETURN                           R0 0
       20 JUMPIFNOT                        R4 ; [+4]
       21 GETTABLEKS                       R5 R4 K4 ["status"]
       23 JUMPIFNOTEQKS                    R5 K7 ["failed"] ; [+7]
       25 GETUPVAL                         R6 1
       26 GETTABLEKS                       R6 R6 K0 ["current"]
       28 GETTABLE                         R5 R6 R0
       29 JUMPIFNOTEQ                      R5 R3 ; [+2]
       31 RETURN                           R0 0
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K0 ["current"]
       35 SETTABLE                         R3 R5 R0
       36 GETUPVAL                         R5 2
       37 NEWCLOSURE                       R6 P0
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R0
       40 CALL                             R5 1 0
       41 GETUPVAL                         R5 3
       42 GETUPVAL                         R6 4
       43 FASTCALL1                        TONUMBER R0 ; [+3]
       44 MOVE                             R8 R0
       45 GETIMPORT                        R7 K9 [tonumber]
       47 CALL                             R7 1 1
       48 MOVE                             R8 R2
       49 CALL                             R5 3 1
       50 NEWCLOSURE                       R7 P1
       51 CAPTURE                          UPVAL U1
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R3
       54 CAPTURE                          UPVAL U2
       55 CAPTURE                          UPVAL U5
       56 NAMECALL                         R5 R5 K10 ["andThen"]
       58 CALL                             R5 2 0
       59 RETURN                           R0 0

PROTO_48:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K3 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 LOADB                            R2 1
       11 SETTABLEKS                       R2 R1 K4 ["isSaving"]
       13 LOADB                            R2 0
       14 SETTABLEKS                       R2 R1 K5 ["saveFailed"]
       16 RETURN                           R1 1

PROTO_49:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["default"]
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K2 ["entries"]
       14 GETUPVAL                         R5 3
       15 CALL                             R1 4 1
       16 RETURN                           R1 1

PROTO_50:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U3
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_51:
        0 GETTABLEKS                       R2 R0 K0 ["session"]
        2 GETUPVAL                         R3 0
        3 JUMPIFNOTEQ                      R2 R3 ; [+3]
        5 GETUPVAL                         R1 1
        6 RETURN                           R1 1
        7 MOVE                             R1 R0
        8 RETURN                           R1 1

PROTO_52:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to load: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 CALL                             R1 3 1
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 CAPTURE                          VAL R0
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U7
       14 NAMECALL                         R1 R1 K0 ["andThen"]
       16 CALL                             R1 3 0
       17 RETURN                           R0 0

PROTO_54:
        0 GETTABLEKS                       R1 R0 K0 ["session"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 2
        9 CALL                             R1 2 1
       10 RETURN                           R1 1

PROTO_55:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 0
        6 NEWTABLE                         R1 0 0
        8 GETUPVAL                         R2 3
        9 GETTABLEKS                       R2 R2 K0 ["experiences"]
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R9 R6 K1 ["id"]
       16 FASTCALL1                        TOSTRING R9 ; [+2]
       17 GETIMPORT                        R8 K3 [tostring]
       19 CALL                             R8 1 1
       20 GETTABLE                         R7 R0 R8
       21 JUMPIFNOT                        R7 ; [+12]
       22 GETTABLEKS                       R8 R7 K4 ["status"]
       24 JUMPIFNOTEQKS                    R8 K5 ["failed"] ; [+9]
       26 GETTABLEKS                       R10 R6 K6 ["name"]
       28 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       30 MOVE                             R9 R1
       31 GETIMPORT                        R8 K9 [table.insert]
       33 CALL                             R8 2 0
       34 FORGLOOP                         R2 2 ; [-21]
       36 LENGTH                           R2 R1
       37 LOADN                            R3 0
       38 JUMPIFNOTLT                      R3 R2 ; [+15]
       40 GETUPVAL                         R2 4
       41 GETTABLEKS                       R2 R2 K10 ["reject"]
       43 LOADK                            R3 K11 ["%* couldn't be read"]
       44 GETIMPORT                        R5 K13 [table.concat]
       46 MOVE                             R6 R1
       47 LOADK                            R7 K14 [", "]
       48 CALL                             R5 2 1
       49 NAMECALL                         R3 R3 K15 ["format"]
       51 CALL                             R3 2 1
       52 CALL                             R2 1 -1
       53 RETURN                           R2 -1
       54 GETUPVAL                         R2 2
       55 GETUPVAL                         R3 5
       56 MOVE                             R4 R0
       57 CALL                             R2 2 1
       58 GETUPVAL                         R3 6
       59 GETUPVAL                         R4 3
       60 GETTABLEKS                       R5 R2 K16 ["entries"]
       62 GETTABLEKS                       R6 R2 K17 ["baseline"]
       64 GETTABLEKS                       R7 R2 K18 ["draft"]
       66 CALL                             R3 4 1
       67 GETUPVAL                         R4 8
       68 MOVE                             R5 R3
       69 CALL                             R4 1 1
       70 SETUPVAL                         R4 7
       71 GETUPVAL                         R4 9
       72 GETUPVAL                         R5 10
       73 MOVE                             R6 R3
       74 CALL                             R4 2 1
       75 RETURN                           R4 1

PROTO_56:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_57:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Background agents permissions failed to save: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 LOADB                            R2 0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_58:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R1 R0 K1 ["loaded"]
        5 GETTABLEKS                       R2 R0 K2 ["baseline"]
        7 GETTABLEKS                       R3 R0 K3 ["draft"]
        9 GETTABLEKS                       R4 R0 K4 ["session"]
       11 GETTABLEKS                       R5 R0 K5 ["status"]
       13 JUMPIFNOTEQKS                    R5 K6 ["ready"] ; [+24]
       15 GETTABLEKS                       R5 R0 K7 ["isSaving"]
       17 JUMPIF                           R5 ; [+20]
       18 JUMPIFNOT                        R1 ; [+19]
       19 JUMPIFNOT                        R2 ; [+18]
       20 JUMPIFNOT                        R3 ; [+17]
       21 JUMPIFNOT                        R4 ; [+16]
       22 GETTABLEKS                       R6 R0 K8 ["entries"]
       24 MOVE                             R7 R6
       25 LOADNIL                          R8
       26 LOADNIL                          R9
       27 FORGPREP                         R7
       28 GETTABLEKS                       R12 R11 K5 ["status"]
       30 JUMPIFNOTEQKS                    R12 K9 ["loading"] ; [+3]
       32 LOADB                            R5 1
       33 JUMP                             ; [+3]
       34 FORGLOOP                         R7 2 ; [-7]
       36 LOADB                            R5 0
       37 JUMPIFNOT                        R5 ; [+1]
       38 RETURN                           R0 0
       39 GETIMPORT                        R5 K12 [table.clone]
       41 MOVE                             R6 R0
       42 CALL                             R5 1 1
       43 LOADB                            R6 1
       44 SETTABLEKS                       R6 R5 K7 ["isSaving"]
       46 LOADB                            R6 0
       47 SETTABLEKS                       R6 R5 K13 ["saveFailed"]
       49 GETUPVAL                         R6 1
       50 NEWCLOSURE                       R7 P0
       51 CAPTURE                          VAL R4
       52 CALL                             R6 1 0
       53 NEWTABLE                         R6 0 0
       55 NEWCLOSURE                       R7 P1
       56 CAPTURE                          UPVAL U2
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          VAL R1
       59 CAPTURE                          REF R6
       60 CAPTURE                          UPVAL U1
       61 CAPTURE                          VAL R4
       62 CAPTURE                          UPVAL U4
       63 CAPTURE                          UPVAL U5
       64 GETUPVAL                         R8 6
       65 MOVE                             R9 R1
       66 GETTABLEKS                       R10 R0 K8 ["entries"]
       68 MOVE                             R11 R2
       69 MOVE                             R12 R3
       70 CALL                             R8 4 1
       71 GETUPVAL                         R9 7
       72 GETUPVAL                         R10 3
       73 MOVE                             R11 R8
       74 MOVE                             R12 R1
       75 CALL                             R9 3 1
       76 NEWCLOSURE                       R11 P2
       77 CAPTURE                          UPVAL U1
       78 CAPTURE                          VAL R4
       79 CAPTURE                          UPVAL U8
       80 CAPTURE                          VAL R1
       81 CAPTURE                          UPVAL U9
       82 CAPTURE                          VAL R5
       83 CAPTURE                          UPVAL U10
       84 CAPTURE                          REF R6
       85 CAPTURE                          UPVAL U11
       86 CAPTURE                          UPVAL U12
       87 CAPTURE                          UPVAL U3
       88 NAMECALL                         R9 R9 K14 ["andThen"]
       90 CALL                             R9 2 1
       91 NEWCLOSURE                       R11 P3
       92 CAPTURE                          VAL R7
       93 NEWCLOSURE                       R12 P4
       94 CAPTURE                          VAL R7
       95 NAMECALL                         R9 R9 K14 ["andThen"]
       97 CALL                             R9 3 0
       98 CLOSEUPVALS                      R6
       99 RETURN                           R0 0

PROTO_59:
        0 GETTABLEKS                       R1 R0 K0 ["status"]
        2 JUMPIFNOTEQKS                    R1 K1 ["ready"] ; [+4]
        4 GETTABLEKS                       R1 R0 K2 ["isSaving"]
        6 JUMPIFNOT                        R1 ; [+1]
        7 RETURN                           R0 1
        8 GETIMPORT                        R1 K5 [table.clone]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R0 K6 ["baseline"]
       14 SETTABLEKS                       R2 R1 K7 ["draft"]
       16 LOADB                            R2 0
       17 SETTABLEKS                       R2 R1 K8 ["saveFailed"]
       19 RETURN                           R1 1

PROTO_60:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_59]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_61:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_62:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_61]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_63:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 0
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R7 R6 K0 ["status"]
       10 SETTABLE                         R7 R0 R5
       11 GETTABLEKS                       R7 R6 K1 ["canManage"]
       13 JUMPIFNOT                        R7 ; [+2]
       14 LOADB                            R7 1
       15 SETTABLE                         R7 R1 R5
       16 FORGLOOP                         R2 2 ; [-9]
       18 DUPTABLE                         R2 K4 [{"experienceStatus", "manageable"}]
       19 SETTABLEKS                       R0 R2 K2 ["experienceStatus"]
       21 SETTABLEKS                       R1 R2 K3 ["manageable"]
       23 RETURN                           R2 1

PROTO_64:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAssistantPermissionsBridge"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useRef"]
        7 LOADNIL                          R3
        8 CALL                             R2 1 1
        9 GETTABLEKS                       R3 R2 K2 ["current"]
       11 JUMPIF                           R3 ; [+7]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K3 ["new"]
       15 MOVE                             R4 R1
       16 CALL                             R3 1 1
       17 SETTABLEKS                       R3 R2 K2 ["current"]
       19 GETTABLEKS                       R3 R2 K2 ["current"]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K4 ["useState"]
       24 GETUPVAL                         R5 3
       25 CALL                             R4 1 2
       26 GETUPVAL                         R6 1
       27 GETTABLEKS                       R6 R6 K4 ["useState"]
       29 LOADN                            R7 0
       30 CALL                             R6 1 2
       31 GETTABLEKS                       R9 R0 K5 ["creatorType"]
       33 GETIMPORT                        R10 K9 [Enum.CreatorType.Group]
       35 JUMPIFEQ                         R9 R10 ; [+2]
       37 LOADB                            R8 0 +1
       38 LOADB                            R8 1
       39 GETUPVAL                         R9 1
       40 GETTABLEKS                       R9 R9 K1 ["useRef"]
       42 MOVE                             R10 R4
       43 CALL                             R9 1 1
       44 SETTABLEKS                       R4 R9 K2 ["current"]
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K1 ["useRef"]
       49 NEWTABLE                         R11 0 0
       51 CALL                             R10 1 1
       52 GETUPVAL                         R11 1
       53 GETTABLEKS                       R11 R11 K10 ["useEffect"]
       55 NEWCLOSURE                       R12 P0
       56 CAPTURE                          VAL R5
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          UPVAL U4
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R0
       61 CAPTURE                          VAL R8
       62 CAPTURE                          UPVAL U5
       63 CAPTURE                          UPVAL U6
       64 NEWTABLE                         R13 0 3
       66 GETTABLEKS                       R14 R0 K5 ["creatorType"]
       68 GETTABLEKS                       R15 R0 K11 ["id"]
       70 MOVE                             R16 R6
       71 SETLIST                          R13 R14 3 [1]
       73 CALL                             R11 2 0
       74 GETUPVAL                         R11 1
       75 GETTABLEKS                       R11 R11 K12 ["useCallback"]
       77 NEWCLOSURE                       R12 P1
       78 CAPTURE                          VAL R5
       79 NEWTABLE                         R13 0 0
       81 CALL                             R11 2 1
       82 GETUPVAL                         R12 1
       83 GETTABLEKS                       R12 R12 K12 ["useCallback"]
       85 NEWCLOSURE                       R13 P2
       86 CAPTURE                          VAL R9
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R5
       89 CAPTURE                          UPVAL U7
       90 CAPTURE                          VAL R3
       91 CAPTURE                          UPVAL U8
       92 NEWTABLE                         R14 0 0
       94 CALL                             R12 2 1
       95 GETUPVAL                         R13 1
       96 GETTABLEKS                       R13 R13 K12 ["useCallback"]
       98 NEWCLOSURE                       R14 P3
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R5
      101 CAPTURE                          UPVAL U9
      102 CAPTURE                          VAL R3
      103 CAPTURE                          UPVAL U10
      104 CAPTURE                          UPVAL U6
      105 CAPTURE                          UPVAL U11
      106 CAPTURE                          UPVAL U12
      107 CAPTURE                          UPVAL U8
      108 CAPTURE                          UPVAL U13
      109 CAPTURE                          UPVAL U14
      110 CAPTURE                          UPVAL U15
      111 CAPTURE                          UPVAL U16
      112 NEWTABLE                         R15 0 0
      114 CALL                             R13 2 1
      115 GETUPVAL                         R14 1
      116 GETTABLEKS                       R14 R14 K12 ["useCallback"]
      118 NEWCLOSURE                       R15 P4
      119 CAPTURE                          VAL R5
      120 NEWTABLE                         R16 0 0
      122 CALL                             R14 2 1
      123 GETUPVAL                         R15 1
      124 GETTABLEKS                       R15 R15 K12 ["useCallback"]
      126 NEWCLOSURE                       R16 P5
      127 CAPTURE                          VAL R7
      128 NEWTABLE                         R17 0 0
      130 CALL                             R15 2 1
      131 GETTABLEKS                       R16 R4 K13 ["entries"]
      133 GETUPVAL                         R17 1
      134 GETTABLEKS                       R17 R17 K14 ["useMemo"]
      136 NEWCLOSURE                       R18 P6
      137 CAPTURE                          VAL R16
      138 NEWTABLE                         R19 0 1
      140 MOVE                             R20 R16
      141 SETLIST                          R19 R20 1 [1]
      143 CALL                             R17 2 1
      144 GETTABLEKS                       R18 R4 K15 ["loaded"]
      146 GETTABLEKS                       R19 R4 K16 ["isSaving"]
      148 LOADB                            R20 0
      149 GETTABLEKS                       R21 R4 K17 ["draft"]
      151 JUMPIFEQKNIL                     R21 ; [+15]
      153 LOADB                            R20 0
      154 GETTABLEKS                       R21 R4 K18 ["baseline"]
      156 JUMPIFEQKNIL                     R21 ; [+10]
      158 GETUPVAL                         R21 17
      159 GETTABLEKS                       R21 R21 K19 ["equals"]
      161 GETTABLEKS                       R22 R4 K17 ["draft"]
      163 GETTABLEKS                       R23 R4 K18 ["baseline"]
      165 CALL                             R21 2 1
      166 NOT                              R20 R21
      167 DUPTABLE                         R21 K33 [{"status", "draft", "experiences", "experienceStatus", "manageable", "isGroup", "isSaving", "saveFailed", "isDirty", "canSave", "setDraft", "save", "cancel", "retry", "loadExperience"}]
      168 GETTABLEKS                       R22 R4 K20 ["status"]
      170 SETTABLEKS                       R22 R21 K20 ["status"]
      172 GETTABLEKS                       R22 R4 K17 ["draft"]
      174 SETTABLEKS                       R22 R21 K17 ["draft"]
      176 JUMPIFNOT                        R18 ; [+3]
      177 GETTABLEKS                       R22 R18 K21 ["experiences"]
      179 JUMP                             ; [+2]
      180 NEWTABLE                         R22 0 0
      182 SETTABLEKS                       R22 R21 K21 ["experiences"]
      184 GETTABLEKS                       R22 R17 K22 ["experienceStatus"]
      186 SETTABLEKS                       R22 R21 K22 ["experienceStatus"]
      188 GETTABLEKS                       R22 R17 K23 ["manageable"]
      190 SETTABLEKS                       R22 R21 K23 ["manageable"]
      192 SETTABLEKS                       R8 R21 K24 ["isGroup"]
      194 SETTABLEKS                       R19 R21 K16 ["isSaving"]
      196 GETTABLEKS                       R22 R4 K25 ["saveFailed"]
      198 SETTABLEKS                       R22 R21 K25 ["saveFailed"]
      200 SETTABLEKS                       R20 R21 K26 ["isDirty"]
      202 LOADB                            R22 0
      203 GETTABLEKS                       R23 R4 K20 ["status"]
      205 JUMPIFNOTEQKS                    R23 K34 ["ready"] ; [+19]
      207 NOT                              R22 R19
      208 JUMPIFNOT                        R22 ; [+16]
      209 MOVE                             R22 R20
      210 JUMPIFNOT                        R22 ; [+14]
      211 MOVE                             R24 R16
      212 LOADNIL                          R25
      213 LOADNIL                          R26
      214 FORGPREP                         R24
      215 GETTABLEKS                       R29 R28 K20 ["status"]
      217 JUMPIFNOTEQKS                    R29 K35 ["loading"] ; [+3]
      219 LOADB                            R23 1
      220 JUMP                             ; [+3]
      221 FORGLOOP                         R24 2 ; [-7]
      223 LOADB                            R23 0
      224 NOT                              R22 R23
      225 SETTABLEKS                       R22 R21 K27 ["canSave"]
      227 SETTABLEKS                       R11 R21 K28 ["setDraft"]
      229 SETTABLEKS                       R13 R21 K29 ["save"]
      231 SETTABLEKS                       R14 R21 K30 ["cancel"]
      233 SETTABLEKS                       R15 R21 K31 ["retry"]
      235 SETTABLEKS                       R12 R21 K32 ["loadExperience"]
      237 RETURN                           R21 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Network"]
       20 GETTABLEKS                       R3 R3 K10 ["ListCreatorExperiences"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Util"]
       29 GETTABLEKS                       R4 R4 K12 ["TypedPromise"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Util"]
       38 GETTABLEKS                       R5 R5 K13 ["Services"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K14 ["Types"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETIMPORT                        R7 K1 [script]
       52 GETTABLEKS                       R7 R7 K15 ["Parent"]
       54 GETTABLEKS                       R7 R7 K16 ["PermissionCatalog"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETIMPORT                        R8 K1 [script]
       61 GETTABLEKS                       R8 R8 K15 ["Parent"]
       63 GETTABLEKS                       R8 R8 K17 ["PermissionKeys"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETIMPORT                        R9 K1 [script]
       70 GETTABLEKS                       R9 R9 K15 ["Parent"]
       72 GETTABLEKS                       R9 R9 K18 ["PermissionsBridge"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETIMPORT                        R10 K1 [script]
       79 GETTABLEKS                       R10 R10 K15 ["Parent"]
       81 GETTABLEKS                       R10 R10 K19 ["PermissionsDraft"]
       83 CALL                             R9 1 1
       84 GETTABLEKS                       R10 R9 K20 ["valuesEqual"]
       86 DUPTABLE                         R11 K27 [{["status"] = "loading", ["entries"], ["isSaving"] = False, ["saveFailed"] = False}]
       87 NEWTABLE                         R12 0 0
       89 SETTABLEKS                       R12 R11 K23 ["entries"]
       91 DUPTABLE                         R12 K29 [{["status"] = "failed", ["entries"], ["isSaving"] = False, ["saveFailed"] = False}]
       92 NEWTABLE                         R13 0 0
       94 SETTABLEKS                       R13 R12 K23 ["entries"]
       96 DUPCLOSURE                       R13 K30 [PROTO_1]
       97 CAPTURE                          VAL R6
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R8
      100 NEWTABLE                         R14 0 2
      102 LOADK                            R15 K31 ["open-cloud"]
      103 LOADK                            R16 K32 ["script-capability"]
      104 SETLIST                          R14 R15 2 [1]
      106 DUPCLOSURE                       R15 K33 [PROTO_3]
      107 CAPTURE                          VAL R14
      108 CAPTURE                          VAL R8
      109 CAPTURE                          VAL R7
      110 DUPCLOSURE                       R16 K34 [PROTO_4]
      111 CAPTURE                          VAL R15
      112 DUPCLOSURE                       R17 K35 [PROTO_10]
      113 CAPTURE                          VAL R3
      114 CAPTURE                          VAL R15
      115 DUPCLOSURE                       R18 K36 [PROTO_12]
      116 CAPTURE                          VAL R17
      117 CAPTURE                          VAL R8
      118 DUPCLOSURE                       R19 K37 [PROTO_15]
      119 CAPTURE                          VAL R8
      120 CAPTURE                          VAL R13
      121 CAPTURE                          VAL R2
      122 CAPTURE                          VAL R15
      123 DUPCLOSURE                       R20 K38 [PROTO_17]
      124 CAPTURE                          VAL R7
      125 CAPTURE                          VAL R6
      126 DUPCLOSURE                       R21 K39 [PROTO_18]
      127 CAPTURE                          VAL R20
      128 DUPCLOSURE                       R22 K40 [PROTO_19]
      129 CAPTURE                          VAL R10
      130 CAPTURE                          VAL R9
      131 DUPCLOSURE                       R23 K41 [PROTO_20]
      132 CAPTURE                          VAL R9
      133 CAPTURE                          VAL R6
      134 CAPTURE                          VAL R7
      135 DUPCLOSURE                       R24 K42 [PROTO_21]
      136 CAPTURE                          VAL R9
      137 CAPTURE                          VAL R10
      138 CAPTURE                          VAL R23
      139 DUPCLOSURE                       R25 K43 [PROTO_22]
      140 CAPTURE                          VAL R9
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R23
      143 DUPCLOSURE                       R26 K44 [PROTO_23]
      144 CAPTURE                          VAL R9
      145 CAPTURE                          VAL R10
      146 CAPTURE                          VAL R23
      147 DUPCLOSURE                       R27 K45 [PROTO_25]
      148 CAPTURE                          VAL R9
      149 CAPTURE                          VAL R10
      150 CAPTURE                          VAL R23
      151 DUPCLOSURE                       R28 K46 [PROTO_29]
      152 CAPTURE                          VAL R9
      153 CAPTURE                          VAL R7
      154 CAPTURE                          VAL R6
      155 CAPTURE                          VAL R10
      156 CAPTURE                          VAL R23
      157 DUPCLOSURE                       R29 K47 [PROTO_30]
      158 DUPCLOSURE                       R30 K48 [PROTO_31]
      159 CAPTURE                          VAL R3
      160 DUPCLOSURE                       R31 K49 [PROTO_33]
      161 CAPTURE                          VAL R30
      162 CAPTURE                          VAL R3
      163 CAPTURE                          VAL R8
      164 DUPCLOSURE                       R32 K50 [PROTO_35]
      165 CAPTURE                          VAL R3
      166 CAPTURE                          VAL R15
      167 CAPTURE                          VAL R18
      168 CAPTURE                          VAL R8
      169 DUPCLOSURE                       R33 K51 [PROTO_36]
      170 CAPTURE                          VAL R20
      171 DUPCLOSURE                       R34 K52 [PROTO_37]
      172 DUPCLOSURE                       R35 K53 [PROTO_64]
      173 CAPTURE                          VAL R4
      174 CAPTURE                          VAL R1
      175 CAPTURE                          VAL R8
      176 CAPTURE                          VAL R11
      177 CAPTURE                          VAL R19
      178 CAPTURE                          VAL R20
      179 CAPTURE                          VAL R12
      180 CAPTURE                          VAL R17
      181 CAPTURE                          VAL R21
      182 CAPTURE                          VAL R32
      183 CAPTURE                          VAL R33
      184 CAPTURE                          VAL R27
      185 CAPTURE                          VAL R18
      186 CAPTURE                          VAL R3
      187 CAPTURE                          VAL R28
      188 CAPTURE                          VAL R29
      189 CAPTURE                          VAL R31
      190 CAPTURE                          VAL R9
      191 RETURN                           R35 1
