PROTO_0:
        0 JUMPIFNOTEQKS                    R2 K0 ["none"] ; [+14]
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R1
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLEKS                       R9 R8 K1 ["key"]
       10 LOADK                            R10 K0 ["none"]
       11 SETTABLE                         R10 R3 R9
       12 FORGLOOP                         R4 2 ; [-5]
       14 RETURN                           R3 1
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K2 ["valuesOf"]
       18 MOVE                             R4 R1
       19 GETTABLEKS                       R6 R0 K3 ["presets"]
       21 GETTABLE                         R5 R6 R2
       22 CALL                             R3 2 -1
       23 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 GETUPVAL                         R8 1
        5 MOVE                             R9 R0
        6 MOVE                             R10 R1
        7 MOVE                             R11 R7
        8 CALL                             R8 3 1
        9 LOADB                            R9 1
       10 MOVE                             R10 R1
       11 LOADNIL                          R11
       12 LOADNIL                          R12
       13 FORGPREP                         R10
       14 GETTABLEKS                       R16 R14 K0 ["key"]
       16 GETTABLE                         R15 R8 R16
       17 GETTABLEKS                       R18 R14 K0 ["key"]
       19 GETTABLE                         R17 R2 R18
       20 ORK                              R16 R17 K1 ["none"]
       21 JUMPIFEQ                         R15 R16 ; [+3]
       23 LOADB                            R9 0
       24 JUMP                             ; [+2]
       25 FORGLOOP                         R10 2 ; [-12]
       27 JUMPIFNOT                        R9 ; [+1]
       28 RETURN                           R7 1
       29 FORGLOOP                         R3 2 ; [-26]
       31 LOADK                            R3 K2 ["custom"]
       32 RETURN                           R3 1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 JUMPIFNOTEQKS                    R2 K1 ["manual"] ; [+3]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["capabilities"]
        8 RETURN                           R1 1

PROTO_3:
        0 DUPTABLE                         R2 K7 [{"capabilities", "account", "assets", "accountOther", "default", "universePerms", "supportedPermissions"}]
        1 SETTABLEKS                       R1 R2 K0 ["capabilities"]
        3 GETUPVAL                         R3 0
        4 MOVE                             R4 R0
        5 GETTABLEKS                       R5 R0 K1 ["account"]
        7 MOVE                             R6 R1
        8 CALL                             R3 3 1
        9 SETTABLEKS                       R3 R2 K1 ["account"]
       11 GETUPVAL                         R3 0
       12 MOVE                             R4 R0
       13 GETTABLEKS                       R5 R0 K2 ["assets"]
       15 MOVE                             R6 R1
       16 CALL                             R3 3 1
       17 SETTABLEKS                       R3 R2 K2 ["assets"]
       19 GETUPVAL                         R3 0
       20 MOVE                             R4 R0
       21 GETTABLEKS                       R5 R0 K3 ["accountOther"]
       23 MOVE                             R6 R1
       24 CALL                             R3 3 1
       25 SETTABLEKS                       R3 R2 K3 ["accountOther"]
       27 GETUPVAL                         R3 0
       28 MOVE                             R4 R0
       29 GETTABLEKS                       R5 R0 K8 ["universe"]
       31 MOVE                             R6 R1
       32 CALL                             R3 3 1
       33 SETTABLEKS                       R3 R2 K4 ["default"]
       35 NEWTABLE                         R3 0 0
       37 SETTABLEKS                       R3 R2 K5 ["universePerms"]
       39 SETTABLEKS                       R0 R2 K6 ["supportedPermissions"]
       41 RETURN                           R2 1

PROTO_4:
        0 LOADB                            R1 0
        1 JUMPIFEQKS                       R0 K0 ["account"] ; [+11]
        3 LOADB                            R1 0
        4 JUMPIFEQKS                       R0 K1 ["assets"] ; [+8]
        6 LOADB                            R1 0
        7 JUMPIFEQKS                       R0 K2 ["accountOther"] ; [+5]
        9 JUMPIFNOTEQKS                    R0 K3 ["default"] ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_5:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R3 R0 K0 ["independentIds"]
        3 JUMPIFEQKNIL                     R3 ; [+8]
        5 GETTABLEKS                       R4 R0 K0 ["independentIds"]
        7 GETTABLE                         R3 R4 R1
        8 JUMPIFEQKB                       R3 TRUE ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 RETURN                           R2 1

PROTO_6:
        0 LOADB                            R2 0
        1 JUMPIFEQKS                       R1 K0 ["account"] ; [+11]
        3 LOADB                            R2 0
        4 JUMPIFEQKS                       R1 K1 ["assets"] ; [+8]
        6 LOADB                            R2 0
        7 JUMPIFEQKS                       R1 K2 ["accountOther"] ; [+5]
        9 JUMPIFNOTEQKS                    R1 K3 ["default"] ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 JUMPIFNOT                        R2 ; [+21]
       14 LOADB                            R3 0
       15 GETTABLEKS                       R4 R0 K4 ["independentIds"]
       17 JUMPIFEQKNIL                     R4 ; [+8]
       19 GETTABLEKS                       R5 R0 K4 ["independentIds"]
       21 GETTABLE                         R4 R5 R1
       22 JUMPIFEQKB                       R4 TRUE ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 NOT                              R2 R3
       27 JUMPIFNOT                        R2 ; [+7]
       28 GETTABLEKS                       R4 R0 K5 ["universePerms"]
       30 GETTABLE                         R3 R4 R1
       31 JUMPIFEQKNIL                     R3 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 RETURN                           R2 1

PROTO_7:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R4 R0 K0 ["capabilities"]
        3 JUMPIFNOTEQKS                    R4 K1 ["manual"] ; [+3]
        5 LOADNIL                          R3
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R3 R0 K0 ["capabilities"]
        9 JUMPIFEQKNIL                     R3 ; [+15]
       11 LOADB                            R3 0
       12 JUMPIFEQKS                       R1 K2 ["account"] ; [+11]
       14 LOADB                            R3 0
       15 JUMPIFEQKS                       R1 K3 ["assets"] ; [+8]
       17 LOADB                            R3 0
       18 JUMPIFEQKS                       R1 K4 ["accountOther"] ; [+5]
       20 JUMPIFNOTEQKS                    R1 K5 ["default"] ; [+2]
       22 LOADB                            R3 0 +1
       23 LOADB                            R3 1
       24 NOT                              R2 R3
       25 RETURN                           R2 1

PROTO_8:
        0 JUMPIFNOTEQKS                    R1 K0 ["account"] ; [+6]
        2 GETTABLEKS                       R2 R0 K1 ["supportedPermissions"]
        4 GETTABLEKS                       R2 R2 K0 ["account"]
        6 RETURN                           R2 1
        7 JUMPIFNOTEQKS                    R1 K2 ["assets"] ; [+6]
        9 GETTABLEKS                       R2 R0 K1 ["supportedPermissions"]
       11 GETTABLEKS                       R2 R2 K2 ["assets"]
       13 RETURN                           R2 1
       14 JUMPIFNOTEQKS                    R1 K3 ["accountOther"] ; [+6]
       16 GETTABLEKS                       R2 R0 K1 ["supportedPermissions"]
       18 GETTABLEKS                       R2 R2 K3 ["accountOther"]
       20 RETURN                           R2 1
       21 GETTABLEKS                       R2 R0 K1 ["supportedPermissions"]
       23 GETTABLEKS                       R2 R2 K4 ["universe"]
       25 RETURN                           R2 1

PROTO_9:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R3 R0 K0 ["independentIds"]
        3 JUMPIFEQKNIL                     R3 ; [+8]
        5 GETTABLEKS                       R4 R0 K0 ["independentIds"]
        7 GETTABLE                         R3 R4 R1
        8 JUMPIFEQKB                       R3 TRUE ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 JUMPIFNOT                        R2 ; [+24]
       13 GETTABLEKS                       R3 R0 K1 ["universePerms"]
       15 GETTABLE                         R2 R3 R1
       16 JUMPIF                           R2 ; [+19]
       17 GETTABLEKS                       R3 R0 K2 ["supportedPermissions"]
       19 GETTABLEKS                       R4 R0 K2 ["supportedPermissions"]
       21 GETTABLEKS                       R4 R4 K3 ["universe"]
       23 NEWTABLE                         R5 0 0
       25 MOVE                             R6 R4
       26 LOADNIL                          R7
       27 LOADNIL                          R8
       28 FORGPREP                         R6
       29 GETTABLEKS                       R11 R10 K4 ["key"]
       31 LOADK                            R12 K5 ["none"]
       32 SETTABLE                         R12 R5 R11
       33 FORGLOOP                         R6 2 ; [-5]
       35 MOVE                             R2 R5
       36 RETURN                           R2 1
       37 LOADB                            R2 0
       38 JUMPIFEQKS                       R1 K6 ["account"] ; [+11]
       40 LOADB                            R2 0
       41 JUMPIFEQKS                       R1 K7 ["assets"] ; [+8]
       43 LOADB                            R2 0
       44 JUMPIFEQKS                       R1 K8 ["accountOther"] ; [+5]
       46 JUMPIFNOTEQKS                    R1 K9 ["default"] ; [+2]
       48 LOADB                            R2 0 +1
       49 LOADB                            R2 1
       50 JUMPIFNOT                        R2 ; [+8]
       51 GETTABLEKS                       R3 R0 K1 ["universePerms"]
       53 GETTABLE                         R2 R3 R1
       54 JUMPIFNOT                        R2 ; [+4]
       55 GETTABLEKS                       R3 R0 K1 ["universePerms"]
       57 GETTABLE                         R2 R3 R1
       58 RETURN                           R2 1
       59 GETTABLEKS                       R3 R0 K10 ["capabilities"]
       61 JUMPIFNOTEQKS                    R3 K11 ["manual"] ; [+3]
       63 LOADNIL                          R2
       64 JUMP                             ; [+2]
       65 GETTABLEKS                       R2 R0 K10 ["capabilities"]
       67 JUMPIFNOT                        R2 ; [+31]
       68 GETUPVAL                         R3 0
       69 GETTABLEKS                       R4 R0 K2 ["supportedPermissions"]
       71 JUMPIFNOTEQKS                    R1 K6 ["account"] ; [+6]
       73 GETTABLEKS                       R5 R0 K2 ["supportedPermissions"]
       75 GETTABLEKS                       R5 R5 K6 ["account"]
       77 JUMP                             ; [+18]
       78 JUMPIFNOTEQKS                    R1 K7 ["assets"] ; [+6]
       80 GETTABLEKS                       R5 R0 K2 ["supportedPermissions"]
       82 GETTABLEKS                       R5 R5 K7 ["assets"]
       84 JUMP                             ; [+11]
       85 JUMPIFNOTEQKS                    R1 K8 ["accountOther"] ; [+6]
       87 GETTABLEKS                       R5 R0 K2 ["supportedPermissions"]
       89 GETTABLEKS                       R5 R5 K8 ["accountOther"]
       91 JUMP                             ; [+4]
       92 GETTABLEKS                       R5 R0 K2 ["supportedPermissions"]
       94 GETTABLEKS                       R5 R5 K3 ["universe"]
       96 MOVE                             R6 R2
       97 CALL                             R3 3 -1
       98 RETURN                           R3 -1
       99 JUMPIFNOTEQKS                    R1 K6 ["account"] ; [+4]
      101 GETTABLEKS                       R3 R0 K6 ["account"]
      103 RETURN                           R3 1
      104 JUMPIFNOTEQKS                    R1 K7 ["assets"] ; [+4]
      106 GETTABLEKS                       R3 R0 K7 ["assets"]
      108 RETURN                           R3 1
      109 JUMPIFNOTEQKS                    R1 K8 ["accountOther"] ; [+4]
      111 GETTABLEKS                       R3 R0 K8 ["accountOther"]
      113 RETURN                           R3 1
      114 GETTABLEKS                       R3 R0 K9 ["default"]
      116 RETURN                           R3 1

PROTO_10:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 JUMPIFNOTEQ                      R2 R1 ; [+2]
        4 RETURN                           R0 1
        5 GETTABLEKS                       R3 R0 K0 ["capabilities"]
        7 JUMPIFNOTEQKS                    R3 K1 ["manual"] ; [+3]
        9 LOADNIL                          R2
       10 JUMP                             ; [+2]
       11 GETTABLEKS                       R2 R0 K0 ["capabilities"]
       13 JUMPIFNOTEQKS                    R1 K1 ["manual"] ; [+23]
       15 JUMPIFNOT                        R2 ; [+21]
       16 GETUPVAL                         R3 0
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R5 R0 K2 ["supportedPermissions"]
       20 MOVE                             R6 R2
       21 CALL                             R4 2 1
       22 DUPTABLE                         R5 K6 [{[1] = "manual", ["universePerms"], ["independentIds"], ["allowPermissionRequests"]}]
       23 GETTABLEKS                       R6 R0 K3 ["universePerms"]
       25 SETTABLEKS                       R6 R5 K3 ["universePerms"]
       27 GETTABLEKS                       R6 R0 K4 ["independentIds"]
       29 SETTABLEKS                       R6 R5 K4 ["independentIds"]
       31 GETTABLEKS                       R6 R0 K5 ["allowPermissionRequests"]
       33 SETTABLEKS                       R6 R5 K5 ["allowPermissionRequests"]
       35 CALL                             R3 2 -1
       36 RETURN                           R3 -1
       37 GETUPVAL                         R3 0
       38 MOVE                             R4 R0
       39 DUPTABLE                         R5 K7 [{"capabilities"}]
       40 SETTABLEKS                       R1 R5 K0 ["capabilities"]
       42 CALL                             R3 2 -1
       43 RETURN                           R3 -1

PROTO_11:
        0 GETTABLEKS                       R2 R0 K0 ["allowPermissionRequests"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 1
        5 GETUPVAL                         R2 0
        6 MOVE                             R3 R0
        7 DUPTABLE                         R4 K1 [{"allowPermissionRequests"}]
        8 SETTABLEKS                       R1 R4 K0 ["allowPermissionRequests"]
       10 CALL                             R2 2 -1
       11 RETURN                           R2 -1

PROTO_12:
        0 JUMPIFNOTEQKS                    R1 K0 ["account"] ; [+8]
        2 GETUPVAL                         R3 0
        3 MOVE                             R4 R0
        4 DUPTABLE                         R5 K1 [{"account"}]
        5 SETTABLEKS                       R2 R5 K0 ["account"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1
        9 JUMPIFNOTEQKS                    R1 K2 ["assets"] ; [+8]
       11 GETUPVAL                         R3 0
       12 MOVE                             R4 R0
       13 DUPTABLE                         R5 K3 [{"assets"}]
       14 SETTABLEKS                       R2 R5 K2 ["assets"]
       16 CALL                             R3 2 -1
       17 RETURN                           R3 -1
       18 JUMPIFNOTEQKS                    R1 K4 ["accountOther"] ; [+8]
       20 GETUPVAL                         R3 0
       21 MOVE                             R4 R0
       22 DUPTABLE                         R5 K5 [{"accountOther"}]
       23 SETTABLEKS                       R2 R5 K4 ["accountOther"]
       25 CALL                             R3 2 -1
       26 RETURN                           R3 -1
       27 JUMPIFNOTEQKS                    R1 K6 ["default"] ; [+8]
       29 GETUPVAL                         R3 0
       30 MOVE                             R4 R0
       31 DUPTABLE                         R5 K7 [{"default"}]
       32 SETTABLEKS                       R2 R5 K6 ["default"]
       34 CALL                             R3 2 -1
       35 RETURN                           R3 -1
       36 GETUPVAL                         R3 0
       37 MOVE                             R4 R0
       38 DUPTABLE                         R5 K9 [{"universePerms"}]
       39 GETUPVAL                         R6 0
       40 GETTABLEKS                       R7 R0 K8 ["universePerms"]
       42 NEWTABLE                         R8 1 0
       44 SETTABLE                         R2 R8 R1
       45 CALL                             R6 2 1
       46 SETTABLEKS                       R6 R5 K8 ["universePerms"]
       48 CALL                             R3 2 -1
       49 RETURN                           R3 -1

PROTO_13:
        0 NEWTABLE                         R2 0 4
        2 GETTABLEKS                       R5 R0 K0 ["supportedPermissions"]
        4 GETTABLEKS                       R5 R5 K1 ["account"]
        6 GETTABLEKS                       R6 R0 K0 ["supportedPermissions"]
        8 GETTABLEKS                       R6 R6 K2 ["assets"]
       10 GETTABLEKS                       R7 R0 K0 ["supportedPermissions"]
       12 GETTABLEKS                       R7 R7 K3 ["accountOther"]
       14 GETTABLEKS                       R8 R0 K0 ["supportedPermissions"]
       16 GETTABLEKS                       R8 R8 K4 ["universe"]
       18 SETLIST                          R2 R5 4 [1]
       20 LOADNIL                          R3
       21 LOADNIL                          R4
       22 FORGPREP                         R2
       23 MOVE                             R7 R6
       24 LOADNIL                          R8
       25 LOADNIL                          R9
       26 FORGPREP                         R7
       27 GETTABLEKS                       R12 R11 K5 ["key"]
       29 JUMPIFNOTEQ                      R12 R1 ; [+2]
       31 RETURN                           R11 1
       32 FORGLOOP                         R7 2 ; [-6]
       34 FORGLOOP                         R2 2 ; [-12]
       36 GETIMPORT                        R2 K7 [error]
       38 LOADK                            R3 K8 ["Unknown permission row %*"]
       39 MOVE                             R5 R1
       40 NAMECALL                         R3 R3 K9 ["format"]
       42 CALL                             R3 2 1
       43 CALL                             R2 1 0
       44 RETURN                           R0 0

PROTO_14:
        0 LOADB                            R5 0
        1 GETTABLEKS                       R7 R0 K0 ["capabilities"]
        3 JUMPIFNOTEQKS                    R7 K1 ["manual"] ; [+3]
        5 LOADNIL                          R6
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R6 R0 K0 ["capabilities"]
        9 JUMPIFEQKNIL                     R6 ; [+15]
       11 LOADB                            R6 0
       12 JUMPIFEQKS                       R1 K2 ["account"] ; [+11]
       14 LOADB                            R6 0
       15 JUMPIFEQKS                       R1 K3 ["assets"] ; [+8]
       17 LOADB                            R6 0
       18 JUMPIFEQKS                       R1 K4 ["accountOther"] ; [+5]
       20 JUMPIFNOTEQKS                    R1 K5 ["default"] ; [+2]
       22 LOADB                            R6 0 +1
       23 LOADB                            R6 1
       24 NOT                              R5 R6
       25 JUMPIFNOT                        R5 ; [+1]
       26 RETURN                           R0 1
       27 GETUPVAL                         R5 0
       28 MOVE                             R6 R0
       29 MOVE                             R7 R2
       30 CALL                             R5 2 1
       31 LOADNIL                          R6
       32 JUMPIFNOTEQKS                    R3 K6 ["write"] ; [+14]
       34 JUMPIFNOT                        R4 ; [+2]
       35 LOADK                            R6 K7 ["rw"]
       36 JUMP                             ; [+20]
       37 GETTABLEKS                       R8 R5 K8 ["read"]
       39 LENGTH                           R7 R8
       40 LOADN                            R8 0
       41 JUMPIFNOTLT                      R8 R7 ; [+3]
       43 LOADK                            R6 K8 ["read"]
       44 JUMP                             ; [+12]
       45 LOADK                            R6 K9 ["none"]
       46 JUMP                             ; [+10]
       47 JUMPIFNOT                        R4 ; [+8]
       48 GETTABLEKS                       R8 R5 K8 ["read"]
       50 LENGTH                           R7 R8
       51 LOADN                            R8 0
       52 JUMPIFNOTLT                      R8 R7 ; [+3]
       54 LOADK                            R6 K8 ["read"]
       55 JUMP                             ; [+1]
       56 LOADK                            R6 K9 ["none"]
       57 GETUPVAL                         R7 1
       58 MOVE                             R8 R0
       59 MOVE                             R9 R1
       60 GETUPVAL                         R10 2
       61 GETUPVAL                         R11 3
       62 MOVE                             R12 R0
       63 MOVE                             R13 R1
       64 CALL                             R11 2 1
       65 NEWTABLE                         R12 1 0
       67 SETTABLE                         R6 R12 R2
       68 CALL                             R10 2 -1
       69 CALL                             R7 -1 -1
       70 RETURN                           R7 -1

PROTO_15:
        0 LOADB                            R3 0
        1 GETTABLEKS                       R5 R0 K0 ["capabilities"]
        3 JUMPIFNOTEQKS                    R5 K1 ["manual"] ; [+3]
        5 LOADNIL                          R4
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R4 R0 K0 ["capabilities"]
        9 JUMPIFEQKNIL                     R4 ; [+15]
       11 LOADB                            R4 0
       12 JUMPIFEQKS                       R1 K2 ["account"] ; [+11]
       14 LOADB                            R4 0
       15 JUMPIFEQKS                       R1 K3 ["assets"] ; [+8]
       17 LOADB                            R4 0
       18 JUMPIFEQKS                       R1 K4 ["accountOther"] ; [+5]
       20 JUMPIFNOTEQKS                    R1 K5 ["default"] ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 NOT                              R3 R4
       25 JUMPIFNOT                        R3 ; [+1]
       26 RETURN                           R0 1
       27 JUMPIFNOTEQKS                    R2 K5 ["default"] ; [+46]
       29 LOADB                            R3 0
       30 JUMPIFEQKS                       R1 K2 ["account"] ; [+11]
       32 LOADB                            R3 0
       33 JUMPIFEQKS                       R1 K3 ["assets"] ; [+8]
       35 LOADB                            R3 0
       36 JUMPIFEQKS                       R1 K4 ["accountOther"] ; [+5]
       38 JUMPIFNOTEQKS                    R1 K5 ["default"] ; [+2]
       40 LOADB                            R3 0 +1
       41 LOADB                            R3 1
       42 JUMPIFNOT                        R3 ; [+13]
       43 LOADB                            R3 0
       44 GETTABLEKS                       R4 R0 K6 ["independentIds"]
       46 JUMPIFEQKNIL                     R4 ; [+8]
       48 GETTABLEKS                       R5 R0 K6 ["independentIds"]
       50 GETTABLE                         R4 R5 R1
       51 JUMPIFEQKB                       R4 TRUE ; [+2]
       53 LOADB                            R3 0 +1
       54 LOADB                            R3 1
       55 JUMPIFNOT                        R3 ; [+1]
       56 RETURN                           R0 1
       57 GETUPVAL                         R3 0
       58 MOVE                             R4 R0
       59 DUPTABLE                         R5 K8 [{"universePerms"}]
       60 GETUPVAL                         R6 0
       61 GETTABLEKS                       R7 R0 K7 ["universePerms"]
       63 NEWTABLE                         R8 1 0
       65 GETUPVAL                         R9 1
       66 GETTABLEKS                       R9 R9 K9 ["None"]
       68 SETTABLE                         R9 R8 R1
       69 CALL                             R6 2 1
       70 SETTABLEKS                       R6 R5 K7 ["universePerms"]
       72 CALL                             R3 2 -1
       73 RETURN                           R3 -1
       74 GETUPVAL                         R3 2
       75 MOVE                             R4 R0
       76 MOVE                             R5 R1
       77 GETUPVAL                         R6 3
       78 GETTABLEKS                       R7 R0 K10 ["supportedPermissions"]
       80 JUMPIFNOTEQKS                    R1 K2 ["account"] ; [+6]
       82 GETTABLEKS                       R8 R0 K10 ["supportedPermissions"]
       84 GETTABLEKS                       R8 R8 K2 ["account"]
       86 JUMP                             ; [+18]
       87 JUMPIFNOTEQKS                    R1 K3 ["assets"] ; [+6]
       89 GETTABLEKS                       R8 R0 K10 ["supportedPermissions"]
       91 GETTABLEKS                       R8 R8 K3 ["assets"]
       93 JUMP                             ; [+11]
       94 JUMPIFNOTEQKS                    R1 K4 ["accountOther"] ; [+6]
       96 GETTABLEKS                       R8 R0 K10 ["supportedPermissions"]
       98 GETTABLEKS                       R8 R8 K4 ["accountOther"]
      100 JUMP                             ; [+4]
      101 GETTABLEKS                       R8 R0 K10 ["supportedPermissions"]
      103 GETTABLEKS                       R8 R8 K11 ["universe"]
      105 MOVE                             R9 R2
      106 CALL                             R6 3 -1
      107 CALL                             R3 -1 -1
      108 RETURN                           R3 -1

PROTO_16:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLE                         R7 R1 R5
        5 JUMPIFEQ                         R7 R6 ; [+3]
        7 LOADB                            R7 0
        8 RETURN                           R7 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 MOVE                             R2 R1
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETTABLE                         R7 R0 R5
       16 JUMPIFEQ                         R7 R6 ; [+3]
       18 LOADB                            R7 0
       19 RETURN                           R7 1
       20 FORGLOOP                         R2 2 ; [-6]
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_17:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 GETTABLEKS                       R3 R1 K0 ["capabilities"]
        4 JUMPIFNOTEQ                      R2 R3 ; [+7]
        6 GETTABLEKS                       R2 R0 K1 ["allowPermissionRequests"]
        8 GETTABLEKS                       R3 R1 K1 ["allowPermissionRequests"]
       10 JUMPIFEQ                         R2 R3 ; [+3]
       12 LOADB                            R2 0
       13 RETURN                           R2 1
       14 NEWTABLE                         R2 0 4
       16 LOADK                            R5 K2 ["account"]
       17 LOADK                            R6 K3 ["assets"]
       18 LOADK                            R7 K4 ["accountOther"]
       19 LOADK                            R8 K5 ["default"]
       20 SETLIST                          R2 R5 4 [1]
       22 LOADNIL                          R3
       23 LOADNIL                          R4
       24 FORGPREP                         R2
       25 GETUPVAL                         R8 0
       26 MOVE                             R9 R0
       27 MOVE                             R10 R6
       28 CALL                             R8 2 1
       29 GETUPVAL                         R9 0
       30 MOVE                             R10 R1
       31 MOVE                             R11 R6
       32 CALL                             R9 2 1
       33 MOVE                             R10 R8
       34 LOADNIL                          R11
       35 LOADNIL                          R12
       36 FORGPREP                         R10
       37 GETTABLE                         R15 R9 R13
       38 JUMPIFEQ                         R15 R14 ; [+3]
       40 LOADB                            R7 0
       41 JUMP                             ; [+14]
       42 FORGLOOP                         R10 2 ; [-6]
       44 MOVE                             R10 R9
       45 LOADNIL                          R11
       46 LOADNIL                          R12
       47 FORGPREP                         R10
       48 GETTABLE                         R15 R8 R13
       49 JUMPIFEQ                         R15 R14 ; [+3]
       51 LOADB                            R7 0
       52 JUMP                             ; [+3]
       53 FORGLOOP                         R10 2 ; [-6]
       55 LOADB                            R7 1
       56 JUMPIF                           R7 ; [+2]
       57 LOADB                            R7 0
       58 RETURN                           R7 1
       59 FORGLOOP                         R2 2 ; [-35]
       61 GETTABLEKS                       R2 R0 K6 ["universePerms"]
       63 LOADNIL                          R3
       64 LOADNIL                          R4
       65 FORGPREP                         R2
       66 GETTABLEKS                       R8 R1 K6 ["universePerms"]
       68 GETTABLE                         R7 R8 R5
       69 JUMPIFNOT                        R7 ; [+27]
       70 GETTABLEKS                       R9 R1 K6 ["universePerms"]
       72 GETTABLE                         R8 R9 R5
       73 MOVE                             R9 R6
       74 LOADNIL                          R10
       75 LOADNIL                          R11
       76 FORGPREP                         R9
       77 GETTABLE                         R14 R8 R12
       78 JUMPIFEQ                         R14 R13 ; [+3]
       80 LOADB                            R7 0
       81 JUMP                             ; [+14]
       82 FORGLOOP                         R9 2 ; [-6]
       84 MOVE                             R9 R8
       85 LOADNIL                          R10
       86 LOADNIL                          R11
       87 FORGPREP                         R9
       88 GETTABLE                         R14 R6 R12
       89 JUMPIFEQ                         R14 R13 ; [+3]
       91 LOADB                            R7 0
       92 JUMP                             ; [+3]
       93 FORGLOOP                         R9 2 ; [-6]
       95 LOADB                            R7 1
       96 JUMPIF                           R7 ; [+2]
       97 LOADB                            R7 0
       98 RETURN                           R7 1
       99 FORGLOOP                         R2 2 ; [-34]
      101 GETTABLEKS                       R2 R1 K6 ["universePerms"]
      103 LOADNIL                          R3
      104 LOADNIL                          R4
      105 FORGPREP                         R2
      106 GETTABLEKS                       R8 R0 K6 ["universePerms"]
      108 GETTABLE                         R7 R8 R5
      109 JUMPIF                           R7 ; [+2]
      110 LOADB                            R7 0
      111 RETURN                           R7 1
      112 FORGLOOP                         R2 1 ; [-7]
      114 LOADB                            R2 1
      115 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["join"]
       16 GETIMPORT                        R3 K5 [require]
       18 GETIMPORT                        R4 K1 [script]
       20 GETTABLEKS                       R4 R4 K9 ["Parent"]
       22 GETTABLEKS                       R4 R4 K10 ["PermissionCatalog"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETIMPORT                        R5 K1 [script]
       29 GETTABLEKS                       R5 R5 K9 ["Parent"]
       31 GETTABLEKS                       R5 R5 K11 ["PermissionKeys"]
       33 CALL                             R4 1 1
       34 NEWTABLE                         R5 0 4
       36 LOADK                            R6 K12 ["none"]
       37 LOADK                            R7 K13 ["readonly"]
       38 LOADK                            R8 K14 ["balanced"]
       39 LOADK                            R9 K15 ["permissive"]
       40 SETLIST                          R5 R6 4 [1]
       42 DUPCLOSURE                       R6 K16 [PROTO_0]
       43 CAPTURE                          VAL R4
       44 DUPCLOSURE                       R7 K17 [PROTO_1]
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R6
       47 DUPCLOSURE                       R8 K18 [PROTO_2]
       48 DUPCLOSURE                       R9 K19 [PROTO_3]
       49 CAPTURE                          VAL R6
       50 DUPCLOSURE                       R10 K20 [PROTO_4]
       51 DUPCLOSURE                       R11 K21 [PROTO_5]
       52 DUPCLOSURE                       R12 K22 [PROTO_6]
       53 DUPCLOSURE                       R13 K23 [PROTO_7]
       54 DUPCLOSURE                       R14 K24 [PROTO_8]
       55 DUPCLOSURE                       R15 K25 [PROTO_9]
       56 CAPTURE                          VAL R6
       57 DUPCLOSURE                       R16 K26 [PROTO_10]
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R9
       60 DUPCLOSURE                       R17 K27 [PROTO_11]
       61 CAPTURE                          VAL R2
       62 DUPCLOSURE                       R18 K28 [PROTO_12]
       63 CAPTURE                          VAL R2
       64 DUPCLOSURE                       R19 K29 [PROTO_13]
       65 DUPCLOSURE                       R20 K30 [PROTO_14]
       66 CAPTURE                          VAL R19
       67 CAPTURE                          VAL R18
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R15
       70 DUPCLOSURE                       R21 K31 [PROTO_15]
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R18
       74 CAPTURE                          VAL R6
       75 DUPCLOSURE                       R22 K32 [PROTO_16]
       76 DUPCLOSURE                       R23 K33 [PROTO_17]
       77 CAPTURE                          VAL R15
       78 DUPTABLE                         R24 K56 [{["ACCOUNT"] = "account", ["ASSETS"] = "assets", ["ACCOUNT_OTHER"] = "accountOther", ["DEFAULT"] = "default", ["preset"], ["presetValues"], ["matchLevel"], ["fromPreset"], ["follows"], ["isIndependent"], ["isPresetLocked"], ["valuesOf"], ["setCapabilities"], ["setAllowPermissionRequests"], ["setCell"], ["applyLevel"], ["valuesEqual"], ["equals"]}]
       79 SETTABLEKS                       R8 R24 K42 ["preset"]
       81 SETTABLEKS                       R6 R24 K43 ["presetValues"]
       83 SETTABLEKS                       R7 R24 K44 ["matchLevel"]
       85 SETTABLEKS                       R9 R24 K45 ["fromPreset"]
       87 SETTABLEKS                       R12 R24 K46 ["follows"]
       89 SETTABLEKS                       R11 R24 K47 ["isIndependent"]
       91 SETTABLEKS                       R13 R24 K48 ["isPresetLocked"]
       93 SETTABLEKS                       R15 R24 K49 ["valuesOf"]
       95 SETTABLEKS                       R16 R24 K50 ["setCapabilities"]
       97 SETTABLEKS                       R17 R24 K51 ["setAllowPermissionRequests"]
       99 SETTABLEKS                       R20 R24 K52 ["setCell"]
      101 SETTABLEKS                       R21 R24 K53 ["applyLevel"]
      103 SETTABLEKS                       R22 R24 K54 ["valuesEqual"]
      105 SETTABLEKS                       R23 R24 K55 ["equals"]
      107 RETURN                           R24 1
