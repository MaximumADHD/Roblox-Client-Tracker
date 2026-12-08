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
        0 DUPTABLE                         R2 K6 [{"capabilities", "account", "assets", "default", "own", "offer"}]
        1 SETTABLEKS                       R1 R2 K0 ["capabilities"]
        3 GETUPVAL                         R3 0
        4 MOVE                             R4 R0
        5 GETUPVAL                         R5 1
        6 GETTABLEKS                       R5 R5 K7 ["ACCOUNT"]
        8 MOVE                             R6 R1
        9 CALL                             R3 3 1
       10 SETTABLEKS                       R3 R2 K1 ["account"]
       12 GETUPVAL                         R3 0
       13 MOVE                             R4 R0
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K8 ["ASSETS"]
       17 MOVE                             R6 R1
       18 CALL                             R3 3 1
       19 SETTABLEKS                       R3 R2 K2 ["assets"]
       21 GETUPVAL                         R3 0
       22 MOVE                             R4 R0
       23 GETTABLEKS                       R5 R0 K9 ["universe"]
       25 MOVE                             R6 R1
       26 CALL                             R3 3 1
       27 SETTABLEKS                       R3 R2 K3 ["default"]
       29 NEWTABLE                         R3 0 0
       31 SETTABLEKS                       R3 R2 K4 ["own"]
       33 SETTABLEKS                       R0 R2 K5 ["offer"]
       35 RETURN                           R2 1

PROTO_4:
        0 LOADB                            R1 0
        1 JUMPIFEQKS                       R0 K0 ["account"] ; [+8]
        3 LOADB                            R1 0
        4 JUMPIFEQKS                       R0 K1 ["assets"] ; [+5]
        6 JUMPIFNOTEQKS                    R0 K2 ["default"] ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_5:
        0 LOADB                            R2 0
        1 JUMPIFEQKS                       R1 K0 ["account"] ; [+8]
        3 LOADB                            R2 0
        4 JUMPIFEQKS                       R1 K1 ["assets"] ; [+5]
        6 JUMPIFNOTEQKS                    R1 K2 ["default"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 JUMPIFNOT                        R2 ; [+7]
       11 GETTABLEKS                       R4 R0 K3 ["own"]
       13 GETTABLE                         R3 R4 R1
       14 JUMPIFEQKNIL                     R3 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_6:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R4 R0 K0 ["capabilities"]
        3 JUMPIFNOTEQKS                    R4 K1 ["manual"] ; [+3]
        5 LOADNIL                          R3
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R3 R0 K0 ["capabilities"]
        9 JUMPIFEQKNIL                     R3 ; [+12]
       11 LOADB                            R3 0
       12 JUMPIFEQKS                       R1 K2 ["account"] ; [+8]
       14 LOADB                            R3 0
       15 JUMPIFEQKS                       R1 K3 ["assets"] ; [+5]
       17 JUMPIFNOTEQKS                    R1 K4 ["default"] ; [+2]
       19 LOADB                            R3 0 +1
       20 LOADB                            R3 1
       21 NOT                              R2 R3
       22 RETURN                           R2 1

PROTO_7:
        0 JUMPIFNOTEQKS                    R1 K0 ["account"] ; [+5]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["ACCOUNT"]
        5 RETURN                           R2 1
        6 JUMPIFNOTEQKS                    R1 K2 ["assets"] ; [+5]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["ASSETS"]
       11 RETURN                           R2 1
       12 GETTABLEKS                       R2 R0 K4 ["offer"]
       14 GETTABLEKS                       R2 R2 K5 ["universe"]
       16 RETURN                           R2 1

PROTO_8:
        0 LOADB                            R2 0
        1 JUMPIFEQKS                       R1 K0 ["account"] ; [+8]
        3 LOADB                            R2 0
        4 JUMPIFEQKS                       R1 K1 ["assets"] ; [+5]
        6 JUMPIFNOTEQKS                    R1 K2 ["default"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 JUMPIFNOT                        R2 ; [+8]
       11 GETTABLEKS                       R3 R0 K3 ["own"]
       13 GETTABLE                         R2 R3 R1
       14 JUMPIFNOT                        R2 ; [+4]
       15 GETTABLEKS                       R3 R0 K3 ["own"]
       17 GETTABLE                         R2 R3 R1
       18 RETURN                           R2 1
       19 GETTABLEKS                       R3 R0 K4 ["capabilities"]
       21 JUMPIFNOTEQKS                    R3 K5 ["manual"] ; [+3]
       23 LOADNIL                          R2
       24 JUMP                             ; [+2]
       25 GETTABLEKS                       R2 R0 K4 ["capabilities"]
       27 JUMPIFNOT                        R2 ; [+22]
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R4 R0 K6 ["offer"]
       31 JUMPIFNOTEQKS                    R1 K0 ["account"] ; [+5]
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K7 ["ACCOUNT"]
       36 JUMP                             ; [+10]
       37 JUMPIFNOTEQKS                    R1 K1 ["assets"] ; [+5]
       39 GETUPVAL                         R5 1
       40 GETTABLEKS                       R5 R5 K8 ["ASSETS"]
       42 JUMP                             ; [+4]
       43 GETTABLEKS                       R5 R0 K6 ["offer"]
       45 GETTABLEKS                       R5 R5 K9 ["universe"]
       47 MOVE                             R6 R2
       48 CALL                             R3 3 -1
       49 RETURN                           R3 -1
       50 JUMPIFNOTEQKS                    R1 K0 ["account"] ; [+4]
       52 GETTABLEKS                       R3 R0 K0 ["account"]
       54 RETURN                           R3 1
       55 JUMPIFNOTEQKS                    R1 K1 ["assets"] ; [+4]
       57 GETTABLEKS                       R3 R0 K1 ["assets"]
       59 RETURN                           R3 1
       60 GETTABLEKS                       R3 R0 K2 ["default"]
       62 RETURN                           R3 1

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 JUMPIFNOTEQ                      R2 R1 ; [+2]
        4 RETURN                           R0 1
        5 GETTABLEKS                       R3 R0 K0 ["capabilities"]
        7 JUMPIFNOTEQKS                    R3 K1 ["manual"] ; [+3]
        9 LOADNIL                          R2
       10 JUMP                             ; [+2]
       11 GETTABLEKS                       R2 R0 K0 ["capabilities"]
       13 JUMPIFNOTEQKS                    R1 K1 ["manual"] ; [+15]
       15 JUMPIFNOT                        R2 ; [+13]
       16 GETUPVAL                         R3 0
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R5 R0 K2 ["offer"]
       20 MOVE                             R6 R2
       21 CALL                             R4 2 1
       22 DUPTABLE                         R5 K4 [{[1] = "manual", ["own"]}]
       23 GETTABLEKS                       R6 R0 K3 ["own"]
       25 SETTABLEKS                       R6 R5 K3 ["own"]
       27 CALL                             R3 2 -1
       28 RETURN                           R3 -1
       29 GETUPVAL                         R3 0
       30 MOVE                             R4 R0
       31 DUPTABLE                         R5 K5 [{"capabilities"}]
       32 SETTABLEKS                       R1 R5 K0 ["capabilities"]
       34 CALL                             R3 2 -1
       35 RETURN                           R3 -1

PROTO_10:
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
       18 JUMPIFNOTEQKS                    R1 K4 ["default"] ; [+8]
       20 GETUPVAL                         R3 0
       21 MOVE                             R4 R0
       22 DUPTABLE                         R5 K5 [{"default"}]
       23 SETTABLEKS                       R2 R5 K4 ["default"]
       25 CALL                             R3 2 -1
       26 RETURN                           R3 -1
       27 GETUPVAL                         R3 0
       28 MOVE                             R4 R0
       29 DUPTABLE                         R5 K7 [{"own"}]
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R7 R0 K6 ["own"]
       33 NEWTABLE                         R8 1 0
       35 SETTABLE                         R2 R8 R1
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K6 ["own"]
       39 CALL                             R3 2 -1
       40 RETURN                           R3 -1

PROTO_11:
        0 NEWTABLE                         R2 0 3
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K0 ["ACCOUNT"]
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["ASSETS"]
        8 GETTABLEKS                       R7 R0 K2 ["offer"]
       10 GETTABLEKS                       R7 R7 K3 ["universe"]
       12 SETLIST                          R2 R5 3 [1]
       14 LOADNIL                          R3
       15 LOADNIL                          R4
       16 FORGPREP                         R2
       17 MOVE                             R7 R6
       18 LOADNIL                          R8
       19 LOADNIL                          R9
       20 FORGPREP                         R7
       21 GETTABLEKS                       R12 R11 K4 ["key"]
       23 JUMPIFNOTEQ                      R12 R1 ; [+2]
       25 RETURN                           R11 1
       26 FORGLOOP                         R7 2 ; [-6]
       28 FORGLOOP                         R2 2 ; [-12]
       30 GETIMPORT                        R2 K6 [error]
       32 LOADK                            R3 K7 ["Unknown permission row %*"]
       33 MOVE                             R5 R1
       34 NAMECALL                         R3 R3 K8 ["format"]
       36 CALL                             R3 2 1
       37 CALL                             R2 1 0
       38 RETURN                           R0 0

PROTO_12:
        0 LOADB                            R5 0
        1 GETTABLEKS                       R7 R0 K0 ["capabilities"]
        3 JUMPIFNOTEQKS                    R7 K1 ["manual"] ; [+3]
        5 LOADNIL                          R6
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R6 R0 K0 ["capabilities"]
        9 JUMPIFEQKNIL                     R6 ; [+12]
       11 LOADB                            R6 0
       12 JUMPIFEQKS                       R1 K2 ["account"] ; [+8]
       14 LOADB                            R6 0
       15 JUMPIFEQKS                       R1 K3 ["assets"] ; [+5]
       17 JUMPIFNOTEQKS                    R1 K4 ["default"] ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 NOT                              R5 R6
       22 JUMPIFNOT                        R5 ; [+1]
       23 RETURN                           R0 1
       24 GETUPVAL                         R5 0
       25 MOVE                             R6 R0
       26 MOVE                             R7 R2
       27 CALL                             R5 2 1
       28 LOADNIL                          R6
       29 JUMPIFNOTEQKS                    R3 K5 ["write"] ; [+14]
       31 JUMPIFNOT                        R4 ; [+2]
       32 LOADK                            R6 K6 ["rw"]
       33 JUMP                             ; [+20]
       34 GETTABLEKS                       R8 R5 K7 ["read"]
       36 LENGTH                           R7 R8
       37 LOADN                            R8 0
       38 JUMPIFNOTLT                      R8 R7 ; [+3]
       40 LOADK                            R6 K7 ["read"]
       41 JUMP                             ; [+12]
       42 LOADK                            R6 K8 ["none"]
       43 JUMP                             ; [+10]
       44 JUMPIFNOT                        R4 ; [+8]
       45 GETTABLEKS                       R8 R5 K7 ["read"]
       47 LENGTH                           R7 R8
       48 LOADN                            R8 0
       49 JUMPIFNOTLT                      R8 R7 ; [+3]
       51 LOADK                            R6 K7 ["read"]
       52 JUMP                             ; [+1]
       53 LOADK                            R6 K8 ["none"]
       54 GETUPVAL                         R7 1
       55 MOVE                             R8 R0
       56 MOVE                             R9 R1
       57 GETUPVAL                         R10 2
       58 GETUPVAL                         R11 3
       59 MOVE                             R12 R0
       60 MOVE                             R13 R1
       61 CALL                             R11 2 1
       62 NEWTABLE                         R12 1 0
       64 SETTABLE                         R6 R12 R2
       65 CALL                             R10 2 -1
       66 CALL                             R7 -1 -1
       67 RETURN                           R7 -1

PROTO_13:
        0 LOADB                            R3 0
        1 GETTABLEKS                       R5 R0 K0 ["capabilities"]
        3 JUMPIFNOTEQKS                    R5 K1 ["manual"] ; [+3]
        5 LOADNIL                          R4
        6 JUMP                             ; [+2]
        7 GETTABLEKS                       R4 R0 K0 ["capabilities"]
        9 JUMPIFEQKNIL                     R4 ; [+12]
       11 LOADB                            R4 0
       12 JUMPIFEQKS                       R1 K2 ["account"] ; [+8]
       14 LOADB                            R4 0
       15 JUMPIFEQKS                       R1 K3 ["assets"] ; [+5]
       17 JUMPIFNOTEQKS                    R1 K4 ["default"] ; [+2]
       19 LOADB                            R4 0 +1
       20 LOADB                            R4 1
       21 NOT                              R3 R4
       22 JUMPIFNOT                        R3 ; [+1]
       23 RETURN                           R0 1
       24 JUMPIFNOTEQKS                    R2 K4 ["default"] ; [+30]
       26 LOADB                            R3 0
       27 JUMPIFEQKS                       R1 K2 ["account"] ; [+8]
       29 LOADB                            R3 0
       30 JUMPIFEQKS                       R1 K3 ["assets"] ; [+5]
       32 JUMPIFNOTEQKS                    R1 K4 ["default"] ; [+2]
       34 LOADB                            R3 0 +1
       35 LOADB                            R3 1
       36 JUMPIF                           R3 ; [+1]
       37 RETURN                           R0 1
       38 GETUPVAL                         R3 0
       39 MOVE                             R4 R0
       40 DUPTABLE                         R5 K6 [{"own"}]
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R7 R0 K5 ["own"]
       44 NEWTABLE                         R8 1 0
       46 GETUPVAL                         R9 1
       47 GETTABLEKS                       R9 R9 K7 ["None"]
       49 SETTABLE                         R9 R8 R1
       50 CALL                             R6 2 1
       51 SETTABLEKS                       R6 R5 K5 ["own"]
       53 CALL                             R3 2 -1
       54 RETURN                           R3 -1
       55 GETUPVAL                         R3 2
       56 MOVE                             R4 R0
       57 MOVE                             R5 R1
       58 GETUPVAL                         R6 3
       59 GETTABLEKS                       R7 R0 K8 ["offer"]
       61 JUMPIFNOTEQKS                    R1 K2 ["account"] ; [+5]
       63 GETUPVAL                         R8 4
       64 GETTABLEKS                       R8 R8 K9 ["ACCOUNT"]
       66 JUMP                             ; [+10]
       67 JUMPIFNOTEQKS                    R1 K3 ["assets"] ; [+5]
       69 GETUPVAL                         R8 4
       70 GETTABLEKS                       R8 R8 K10 ["ASSETS"]
       72 JUMP                             ; [+4]
       73 GETTABLEKS                       R8 R0 K8 ["offer"]
       75 GETTABLEKS                       R8 R8 K11 ["universe"]
       77 MOVE                             R9 R2
       78 CALL                             R6 3 -1
       79 CALL                             R3 -1 -1
       80 RETURN                           R3 -1

PROTO_14:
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

PROTO_15:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 GETTABLEKS                       R3 R1 K0 ["capabilities"]
        4 JUMPIFEQ                         R2 R3 ; [+3]
        6 LOADB                            R2 0
        7 RETURN                           R2 1
        8 NEWTABLE                         R2 0 3
       10 LOADK                            R5 K1 ["account"]
       11 LOADK                            R6 K2 ["assets"]
       12 LOADK                            R7 K3 ["default"]
       13 SETLIST                          R2 R5 3 [1]
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 FORGPREP                         R2
       18 GETUPVAL                         R8 0
       19 MOVE                             R9 R0
       20 MOVE                             R10 R6
       21 CALL                             R8 2 1
       22 GETUPVAL                         R9 0
       23 MOVE                             R10 R1
       24 MOVE                             R11 R6
       25 CALL                             R9 2 1
       26 MOVE                             R10 R8
       27 LOADNIL                          R11
       28 LOADNIL                          R12
       29 FORGPREP                         R10
       30 GETTABLE                         R15 R9 R13
       31 JUMPIFEQ                         R15 R14 ; [+3]
       33 LOADB                            R7 0
       34 JUMP                             ; [+14]
       35 FORGLOOP                         R10 2 ; [-6]
       37 MOVE                             R10 R9
       38 LOADNIL                          R11
       39 LOADNIL                          R12
       40 FORGPREP                         R10
       41 GETTABLE                         R15 R8 R13
       42 JUMPIFEQ                         R15 R14 ; [+3]
       44 LOADB                            R7 0
       45 JUMP                             ; [+3]
       46 FORGLOOP                         R10 2 ; [-6]
       48 LOADB                            R7 1
       49 JUMPIF                           R7 ; [+2]
       50 LOADB                            R7 0
       51 RETURN                           R7 1
       52 FORGLOOP                         R2 2 ; [-35]
       54 GETTABLEKS                       R2 R0 K4 ["own"]
       56 LOADNIL                          R3
       57 LOADNIL                          R4
       58 FORGPREP                         R2
       59 GETTABLEKS                       R8 R1 K4 ["own"]
       61 GETTABLE                         R7 R8 R5
       62 JUMPIFNOT                        R7 ; [+27]
       63 GETTABLEKS                       R9 R1 K4 ["own"]
       65 GETTABLE                         R8 R9 R5
       66 MOVE                             R9 R6
       67 LOADNIL                          R10
       68 LOADNIL                          R11
       69 FORGPREP                         R9
       70 GETTABLE                         R14 R8 R12
       71 JUMPIFEQ                         R14 R13 ; [+3]
       73 LOADB                            R7 0
       74 JUMP                             ; [+14]
       75 FORGLOOP                         R9 2 ; [-6]
       77 MOVE                             R9 R8
       78 LOADNIL                          R10
       79 LOADNIL                          R11
       80 FORGPREP                         R9
       81 GETTABLE                         R14 R6 R12
       82 JUMPIFEQ                         R14 R13 ; [+3]
       84 LOADB                            R7 0
       85 JUMP                             ; [+3]
       86 FORGLOOP                         R9 2 ; [-6]
       88 LOADB                            R7 1
       89 JUMPIF                           R7 ; [+2]
       90 LOADB                            R7 0
       91 RETURN                           R7 1
       92 FORGLOOP                         R2 2 ; [-34]
       94 GETTABLEKS                       R2 R1 K4 ["own"]
       96 LOADNIL                          R3
       97 LOADNIL                          R4
       98 FORGPREP                         R2
       99 GETTABLEKS                       R8 R0 K4 ["own"]
      101 GETTABLE                         R7 R8 R5
      102 JUMPIF                           R7 ; [+2]
      103 LOADB                            R7 0
      104 RETURN                           R7 1
      105 FORGLOOP                         R2 1 ; [-7]
      107 LOADB                            R2 1
      108 RETURN                           R2 1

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
       50 CAPTURE                          VAL R3
       51 DUPCLOSURE                       R10 K20 [PROTO_4]
       52 DUPCLOSURE                       R11 K21 [PROTO_5]
       53 DUPCLOSURE                       R12 K22 [PROTO_6]
       54 DUPCLOSURE                       R13 K23 [PROTO_7]
       55 CAPTURE                          VAL R3
       56 DUPCLOSURE                       R14 K24 [PROTO_8]
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R3
       59 DUPCLOSURE                       R15 K25 [PROTO_9]
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R9
       62 DUPCLOSURE                       R16 K26 [PROTO_10]
       63 CAPTURE                          VAL R2
       64 DUPCLOSURE                       R17 K27 [PROTO_11]
       65 CAPTURE                          VAL R3
       66 DUPCLOSURE                       R18 K28 [PROTO_12]
       67 CAPTURE                          VAL R17
       68 CAPTURE                          VAL R16
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R14
       71 DUPCLOSURE                       R19 K29 [PROTO_13]
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R1
       74 CAPTURE                          VAL R16
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R3
       77 DUPCLOSURE                       R20 K30 [PROTO_14]
       78 DUPCLOSURE                       R21 K31 [PROTO_15]
       79 CAPTURE                          VAL R14
       80 DUPTABLE                         R22 K50 [{["ACCOUNT"] = "account", ["ASSETS"] = "assets", ["DEFAULT"] = "default", ["preset"], ["presetValues"], ["matchLevel"], ["fromPreset"], ["follows"], ["isPresetLocked"], ["valuesOf"], ["setCapabilities"], ["setCell"], ["applyLevel"], ["valuesEqual"], ["equals"]}]
       81 SETTABLEKS                       R8 R22 K38 ["preset"]
       83 SETTABLEKS                       R6 R22 K39 ["presetValues"]
       85 SETTABLEKS                       R7 R22 K40 ["matchLevel"]
       87 SETTABLEKS                       R9 R22 K41 ["fromPreset"]
       89 SETTABLEKS                       R11 R22 K42 ["follows"]
       91 SETTABLEKS                       R12 R22 K43 ["isPresetLocked"]
       93 SETTABLEKS                       R14 R22 K44 ["valuesOf"]
       95 SETTABLEKS                       R15 R22 K45 ["setCapabilities"]
       97 SETTABLEKS                       R18 R22 K46 ["setCell"]
       99 SETTABLEKS                       R19 R22 K47 ["applyLevel"]
      101 SETTABLEKS                       R20 R22 K48 ["valuesEqual"]
      103 SETTABLEKS                       R21 R22 K49 ["equals"]
      105 RETURN                           R22 1
