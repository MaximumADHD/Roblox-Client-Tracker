PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTLT                      R0 R1 ; [+17]
        4 GETUPVAL                         R1 2
        5 LENGTH                           R0 R1
        6 LOADN                            R1 0
        7 JUMPIFNOTLT                      R1 R0 ; [+12]
        9 GETUPVAL                         R0 0
       10 ADDK                             R0 R0 K0 [1]
       11 SETUPVAL                         R0 0
       12 GETIMPORT                        R0 K3 [table.remove]
       14 GETUPVAL                         R1 2
       15 LOADN                            R2 1
       16 CALL                             R0 2 1
       17 MOVE                             R1 R0
       18 CALL                             R1 0 0
       19 JUMPBACK                         ; [-20]
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 1
        6 SUBK                             R2 R2 K2 [1]
        7 SETUPVAL                         R2 1
        8 GETUPVAL                         R2 2
        9 CALL                             R2 0 0
       10 JUMPIFNOT                        R0 ; [+4]
       11 GETUPVAL                         R2 3
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R2 4
       16 MOVE                             R3 R1
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
        9 GETIMPORT                        R2 K2 [table.insert]
       11 CALL                             R2 2 0
       12 GETUPVAL                         R2 3
       13 CALL                             R2 0 0
       14 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_5:
        0 LOADN                            R1 0
        1 NEWTABLE                         R2 0 0
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          REF R1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R2
        7 NEWCLOSURE                       R4 P1
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          VAL R2
       10 CAPTURE                          REF R1
       11 CAPTURE                          VAL R3
       12 CLOSEUPVALS                      R1
       13 RETURN                           R4 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 SETTABLE                         R0 R1 R2
        3 GETUPVAL                         R1 2
        4 SUBK                             R1 R1 K0 [1]
        5 SETUPVAL                         R1 2
        6 GETUPVAL                         R1 2
        7 JUMPIFNOTEQKN                    R1 K1 [0] ; [+8]
        9 GETUPVAL                         R1 3
       10 JUMPIF                           R1 ; [+5]
       11 LOADB                            R1 1
       12 SETUPVAL                         R1 3
       13 GETUPVAL                         R1 4
       14 GETUPVAL                         R2 0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+5]
        2 LOADB                            R1 1
        3 SETUPVAL                         R1 0
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R2 K2 [table.create]
        2 GETUPVAL                         R4 0
        3 LENGTH                           R3 R4
        4 CALL                             R2 1 1
        5 GETUPVAL                         R4 0
        6 LENGTH                           R3 R4
        7 LOADB                            R4 0
        8 JUMPIFNOTEQKN                    R3 K3 [0] ; [+6]
       10 MOVE                             R5 R0
       11 MOVE                             R6 R2
       12 CALL                             R5 1 0
       13 CLOSEUPVALS                      R3
       14 RETURN                           R0 0
       15 GETUPVAL                         R5 0
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 NEWCLOSURE                       R12 P0
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R8
       22 CAPTURE                          REF R3
       23 CAPTURE                          REF R4
       24 CAPTURE                          VAL R0
       25 NEWCLOSURE                       R13 P1
       26 CAPTURE                          REF R4
       27 CAPTURE                          VAL R1
       28 NAMECALL                         R10 R9 K4 ["andThen"]
       30 CALL                             R10 3 0
       31 FORGLOOP                         R5 2 ; [-13]
       33 CLOSEUPVALS                      R3
       34 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 SUBK                             R0 R0 K0 [1]
        2 SETUPVAL                         R0 0
        3 GETUPVAL                         R0 0
        4 LOADN                            R1 0
        5 JUMPIFNOTLT                      R1 R0 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 1
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETUPVAL                         R0 2
       11 GETUPVAL                         R1 3
       12 CALL                             R0 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 4
       15 GETUPVAL                         R1 5
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 SETTABLE                         R0 R1 R2
        3 GETUPVAL                         R1 2
        4 SUBK                             R1 R1 K0 [1]
        5 SETUPVAL                         R1 2
        6 GETUPVAL                         R1 2
        7 LOADN                            R2 0
        8 JUMPIFNOTLT                      R2 R1 ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 3
       12 JUMPIFNOT                        R1 ; [+4]
       13 GETUPVAL                         R1 4
       14 GETUPVAL                         R2 5
       15 CALL                             R1 1 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 6
       18 GETUPVAL                         R2 0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+3]
        2 LOADB                            R1 1
        3 SETUPVAL                         R1 0
        4 SETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 SUBK                             R1 R1 K0 [1]
        7 SETUPVAL                         R1 2
        8 GETUPVAL                         R1 2
        9 LOADN                            R2 0
       10 JUMPIFNOTLT                      R2 R1 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R1 0
       14 JUMPIFNOT                        R1 ; [+4]
       15 GETUPVAL                         R1 3
       16 GETUPVAL                         R2 1
       17 CALL                             R1 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 4
       20 GETUPVAL                         R2 5
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R2 K2 [table.create]
        2 GETUPVAL                         R4 0
        3 LENGTH                           R3 R4
        4 CALL                             R2 1 1
        5 GETUPVAL                         R4 0
        6 LENGTH                           R3 R4
        7 LOADB                            R4 0
        8 LOADNIL                          R5
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          REF R3
       11 CAPTURE                          REF R4
       12 CAPTURE                          VAL R1
       13 CAPTURE                          REF R5
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R2
       16 JUMPIFNOTEQKN                    R3 K3 [0] ; [+6]
       18 MOVE                             R7 R0
       19 MOVE                             R8 R2
       20 CALL                             R7 1 0
       21 CLOSEUPVALS                      R3
       22 RETURN                           R0 0
       23 GETUPVAL                         R7 0
       24 LOADNIL                          R8
       25 LOADNIL                          R9
       26 FORGPREP                         R7
       27 NEWCLOSURE                       R14 P1
       28 CAPTURE                          VAL R2
       29 CAPTURE                          VAL R10
       30 CAPTURE                          REF R3
       31 CAPTURE                          REF R4
       32 CAPTURE                          VAL R1
       33 CAPTURE                          REF R5
       34 CAPTURE                          VAL R0
       35 NEWCLOSURE                       R15 P2
       36 CAPTURE                          REF R4
       37 CAPTURE                          REF R5
       38 CAPTURE                          REF R3
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R0
       41 CAPTURE                          VAL R2
       42 NAMECALL                         R12 R11 K4 ["andThen"]
       44 CALL                             R12 3 0
       45 FORGLOOP                         R7 2 ; [-19]
       47 CLOSEUPVALS                      R3
       48 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAvailablePermissionsForDefaultAsync"]
        3 CALL                             R0 1 1
        4 RETURN                           R0 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetAcceptedPermissionsForDefaultAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAllowedHttpDomainsForDefaultAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetSelectedPresetForDefaultAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetPresetPermissionsForDefaultAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SavePermissionsForDefaultAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_26:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CALL                             R2 1 -1
        6 RETURN                           R2 -1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetAcceptedPermissionsForAccountAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SavePermissionsForAccountAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_30:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CALL                             R2 1 -1
        6 RETURN                           R2 -1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["GetAcceptedPermissionsForUniverseAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CALL                             R2 1 -1
        6 RETURN                           R2 -1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetAllowedHttpDomainsForUniverseAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_34:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetSelectedPresetForUniverseAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_36:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 NAMECALL                         R0 R0 K0 ["SavePermissionsForUniverseAsync"]
        6 CALL                             R0 4 -1
        7 RETURN                           R0 -1

PROTO_38:
        0 GETUPVAL                         R3 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R2
        6 CALL                             R3 1 -1
        7 RETURN                           R3 -1

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["HasOwnPermissionsForUniverseAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_40:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ResetPermissionsForUniverseAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_42:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["CanManageUniverseAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_44:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetAllowPermissionRequestsAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_46:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_47:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["SetAllowPermissionRequestsAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_48:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PermissionsChanged"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["Connect"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_50:
        0 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_52:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+1]
        8 JUMPIF                           R2 ; [+2]
        9 DUPCLOSURE                       R3 K2 [PROTO_50]
       10 RETURN                           R3 1
       11 NEWCLOSURE                       R3 P2
       12 CAPTURE                          VAL R2
       13 RETURN                           R3 1

PROTO_53:
        0 GETUPVAL                         R2 0
        1 ORK                              R3 R1 K0 [8]
        2 CALL                             R2 1 1
        3 DUPTABLE                         R3 K19 [{"getAvailablePermissionsForDefault", "getAcceptedPermissionsForDefault", "getAllowedHttpDomainsForDefault", "getSelectedPresetForDefault", "getPresetPermissionsForDefault", "savePermissionsForDefault", "getAcceptedPermissionsForAccount", "savePermissionsForAccount", "getAcceptedPermissionsForUniverse", "getAllowedHttpDomainsForUniverse", "getSelectedPresetForUniverse", "savePermissionsForUniverse", "hasOwnPermissionsForUniverse", "resetPermissionsForUniverse", "canManageUniverse", "getAllowPermissionRequests", "setAllowPermissionRequests", "onPermissionsChanged"}]
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R2
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R4 R3 K1 ["getAvailablePermissionsForDefault"]
        9 NEWCLOSURE                       R4 P1
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R4 R3 K2 ["getAcceptedPermissionsForDefault"]
       14 NEWCLOSURE                       R4 P2
       15 CAPTURE                          VAL R2
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R4 R3 K3 ["getAllowedHttpDomainsForDefault"]
       19 NEWCLOSURE                       R4 P3
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R4 R3 K4 ["getSelectedPresetForDefault"]
       24 NEWCLOSURE                       R4 P4
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R0
       27 SETTABLEKS                       R4 R3 K5 ["getPresetPermissionsForDefault"]
       29 NEWCLOSURE                       R4 P5
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R4 R3 K6 ["savePermissionsForDefault"]
       34 NEWCLOSURE                       R4 P6
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R0
       37 SETTABLEKS                       R4 R3 K7 ["getAcceptedPermissionsForAccount"]
       39 NEWCLOSURE                       R4 P7
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R0
       42 SETTABLEKS                       R4 R3 K8 ["savePermissionsForAccount"]
       44 NEWCLOSURE                       R4 P8
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R0
       47 SETTABLEKS                       R4 R3 K9 ["getAcceptedPermissionsForUniverse"]
       49 NEWCLOSURE                       R4 P9
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R0
       52 SETTABLEKS                       R4 R3 K10 ["getAllowedHttpDomainsForUniverse"]
       54 NEWCLOSURE                       R4 P10
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R0
       57 SETTABLEKS                       R4 R3 K11 ["getSelectedPresetForUniverse"]
       59 NEWCLOSURE                       R4 P11
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R0
       62 SETTABLEKS                       R4 R3 K12 ["savePermissionsForUniverse"]
       64 NEWCLOSURE                       R4 P12
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R0
       67 SETTABLEKS                       R4 R3 K13 ["hasOwnPermissionsForUniverse"]
       69 NEWCLOSURE                       R4 P13
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R0
       72 SETTABLEKS                       R4 R3 K14 ["resetPermissionsForUniverse"]
       74 NEWCLOSURE                       R4 P14
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R0
       77 SETTABLEKS                       R4 R3 K15 ["canManageUniverse"]
       79 NEWCLOSURE                       R4 P15
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R0
       82 SETTABLEKS                       R4 R3 K16 ["getAllowPermissionRequests"]
       84 NEWCLOSURE                       R4 P16
       85 CAPTURE                          VAL R2
       86 CAPTURE                          VAL R0
       87 SETTABLEKS                       R4 R3 K17 ["setAllowPermissionRequests"]
       89 NEWCLOSURE                       R4 P17
       90 CAPTURE                          VAL R0
       91 SETTABLEKS                       R4 R3 K18 ["onPermissionsChanged"]
       93 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["TypedPromise"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["Services"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K10 [PROTO_5]
       26 CAPTURE                          VAL R1
       27 DUPCLOSURE                       R4 K11 [PROTO_9]
       28 CAPTURE                          VAL R1
       29 DUPCLOSURE                       R5 K12 [PROTO_14]
       30 CAPTURE                          VAL R1
       31 DUPCLOSURE                       R6 K13 [PROTO_53]
       32 CAPTURE                          VAL R3
       33 DUPTABLE                         R7 K17 [{"new", "all", "allSettled"}]
       34 SETTABLEKS                       R6 R7 K14 ["new"]
       36 SETTABLEKS                       R4 R7 K15 ["all"]
       38 SETTABLEKS                       R5 R7 K16 ["allSettled"]
       40 RETURN                           R7 1
