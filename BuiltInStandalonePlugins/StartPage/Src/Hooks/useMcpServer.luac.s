PROTO_0:
        0 DUPTABLE                         R1 K7 [{[1] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"]}]
        1 SETTABLEKS                       R0 R1 K6 ["ItemId"]
        3 RETURN                           R1 1

PROTO_1:
        0 MOVE                             R1 R0
        1 JUMPIFNOT                        R1 ; [+2]
        2 GETTABLEKS                       R1 R0 K0 ["Value"]
        4 FASTCALL1                        TYPE R1 ; [+3]
        5 MOVE                             R4 R1
        6 GETIMPORT                        R3 K2 [type]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K3 ["boolean"] ; [+7]
       11 GETTABLEKS                       R3 R0 K4 ["Enabled"]
       13 JUMPIFEQKB                       R3 FALSE ; [+3]
       15 MOVE                             R2 R1
       16 RETURN                           R2 1
       17 LOADNIL                          R2
       18 RETURN                           R2 1

PROTO_2:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+4]
        7 LOADNIL                          R1
        8 LOADK                            R2 K3 ["MCP Server not supported"]
        9 RETURN                           R1 2
       10 GETTABLEKS                       R2 R0 K4 ["error"]
       12 FASTCALL1                        TYPEOF R2 ; [+2]
       13 GETIMPORT                        R1 K1 [typeof]
       15 CALL                             R1 1 1
       16 JUMPIFNOTEQKS                    R1 K5 ["string"] ; [+5]
       18 LOADNIL                          R1
       19 GETTABLEKS                       R2 R0 K4 ["error"]
       21 RETURN                           R1 2
       22 GETTABLEKS                       R2 R0 K6 ["mcpServers"]
       24 FASTCALL1                        TYPEOF R2 ; [+2]
       25 GETIMPORT                        R1 K1 [typeof]
       27 CALL                             R1 1 1
       28 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+4]
       30 MOVE                             R1 R0
       31 LOADNIL                          R2
       32 RETURN                           R1 2
       33 LOADNIL                          R1
       34 LOADK                            R2 K3 ["MCP Server not supported"]
       35 RETURN                           R1 2

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U0
        6 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R1 1
        3 ADDK                             R1 R1 K0 [1]
        4 SETUPVAL                         R1 1
        5 GETUPVAL                         R1 2
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["BindAsync"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 2
        6 JUMPIF                           R1 ; [+1]
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 3
        9 NEWCLOSURE                       R5 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 NAMECALL                         R3 R0 K1 ["Connect"]
       15 CALL                             R3 2 -1
       16 FASTCALL                         TABLE_INSERT ; [+2]
       17 GETIMPORT                        R1 K4 [table.insert]
       19 CALL                             R1 -1 0
       20 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 NEWTABLE                         R3 0 1
        3 GETUPVAL                         R4 1
        4 SETLIST                          R3 R4 1 [1]
        6 NAMECALL                         R1 R1 K0 ["GetAsync"]
        8 CALL                             R1 2 1
        9 GETTABLEN                        R0 R1 1
       10 RETURN                           R0 1

PROTO_8:
        0 LOADN                            R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          REF R0
        7 CAPTURE                          UPVAL U4
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R1 K1 [pcall]
       11 CALL                             R1 1 1
       12 GETUPVAL                         R2 2
       13 JUMPIF                           R2 ; [+2]
       14 CLOSEUPVALS                      R0
       15 RETURN                           R0 0
       16 JUMPIF                           R1 ; [+5]
       17 GETUPVAL                         R2 4
       18 LOADNIL                          R3
       19 CALL                             R2 1 0
       20 CLOSEUPVALS                      R0
       21 RETURN                           R0 0
       22 MOVE                             R2 R0
       23 NEWCLOSURE                       R4 P1
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U1
       26 FASTPCALL                        pcall 1 ; [+2]
       27 GETIMPORT                        R3 K1 [pcall]
       29 CALL                             R3 1 2
       30 GETUPVAL                         R5 2
       31 JUMPIFNOT                        R5 ; [+8]
       32 JUMPIFNOTEQ                      R0 R2 ; [+7]
       34 GETUPVAL                         R5 4
       35 JUMPIFNOT                        R3 ; [+2]
       36 MOVE                             R6 R4
       37 JUMP                             ; [+1]
       38 LOADNIL                          R6
       39 CALL                             R5 1 0
       40 CLOSEUPVALS                      R0
       41 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_10:
        0 MOVE                             R1 R0
        1 JUMPIFNOT                        R1 ; [+2]
        2 GETTABLEKS                       R1 R0 K0 ["Value"]
        4 GETUPVAL                         R2 0
        5 DUPTABLE                         R3 K3 [{"status", "tooltip"}]
        6 FASTCALL1                        TYPE R1 ; [+3]
        7 MOVE                             R6 R1
        8 GETIMPORT                        R5 K5 [type]
       10 CALL                             R5 1 1
       11 JUMPIFNOTEQKS                    R5 K6 ["string"] ; [+6]
       13 GETUPVAL                         R6 1
       14 GETTABLE                         R5 R6 R1
       15 JUMPIFNOT                        R5 ; [+2]
       16 MOVE                             R4 R1
       17 JUMP                             ; [+1]
       18 LOADK                            R4 K7 ["unavailable"]
       19 SETTABLEKS                       R4 R3 K1 ["status"]
       21 JUMPIFNOT                        R0 ; [+11]
       22 GETTABLEKS                       R6 R0 K8 ["Tooltip"]
       24 FASTCALL1                        TYPE R6 ; [+2]
       25 GETIMPORT                        R5 K5 [type]
       27 CALL                             R5 1 1
       28 JUMPIFNOTEQKS                    R5 K6 ["string"] ; [+4]
       30 GETTABLEKS                       R4 R0 K8 ["Tooltip"]
       32 JUMP                             ; [+1]
       33 LOADK                            R4 K9 [""]
       34 SETTABLEKS                       R4 R3 K2 ["tooltip"]
       36 CALL                             R2 1 0
       37 RETURN                           R0 0

PROTO_11:
        0 MOVE                             R1 R0
        1 JUMPIFNOT                        R1 ; [+2]
        2 GETTABLEKS                       R1 R0 K0 ["Value"]
        4 GETUPVAL                         R2 0
        5 FASTCALL1                        TYPE R1 ; [+3]
        6 MOVE                             R5 R1
        7 GETIMPORT                        R4 K2 [type]
        9 CALL                             R4 1 1
       10 JUMPIFNOTEQKS                    R4 K3 ["number"] ; [+9]
       12 LOADN                            R4 0
       13 JUMPIFNOTLE                      R4 R1 ; [+6]
       15 MODK                             R4 R1 K4 [1]
       16 JUMPIFNOTEQKN                    R4 K5 [0] ; [+3]
       18 MOVE                             R3 R1
       19 JUMP                             ; [+1]
       20 LOADN                            R3 0
       21 CALL                             R2 1 0
       22 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 JUMPIFEQKNIL                     R2 ; [+4]
        3 GETUPVAL                         R2 0
        4 JUMPIFNOTEQ                      R0 R2 ; [+3]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 MOVE                             R1 R0
        9 RETURN                           R1 1

PROTO_13:
        0 MOVE                             R2 R0
        1 JUMPIFNOT                        R2 ; [+2]
        2 GETTABLEKS                       R2 R0 K0 ["Value"]
        4 FASTCALL1                        TYPE R2 ; [+3]
        5 MOVE                             R4 R2
        6 GETIMPORT                        R3 K2 [type]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K3 ["boolean"] ; [+7]
       11 GETTABLEKS                       R3 R0 K4 ["Enabled"]
       13 JUMPIFEQKB                       R3 FALSE ; [+3]
       15 MOVE                             R1 R2
       16 JUMP                             ; [+1]
       17 LOADNIL                          R1
       18 GETUPVAL                         R2 0
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 GETUPVAL                         R2 1
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          VAL R1
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 JUMPIFEQKNIL                     R2 ; [+4]
        3 GETUPVAL                         R2 0
        4 JUMPIFNOTEQ                      R0 R2 ; [+3]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 MOVE                             R1 R0
        9 RETURN                           R1 1

PROTO_15:
        0 MOVE                             R2 R0
        1 JUMPIFNOT                        R2 ; [+2]
        2 GETTABLEKS                       R2 R0 K0 ["Value"]
        4 FASTCALL1                        TYPE R2 ; [+3]
        5 MOVE                             R4 R2
        6 GETIMPORT                        R3 K2 [type]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K3 ["boolean"] ; [+7]
       11 GETTABLEKS                       R3 R0 K4 ["Enabled"]
       13 JUMPIFEQKB                       R3 FALSE ; [+3]
       15 MOVE                             R1 R2
       16 JUMP                             ; [+1]
       17 LOADNIL                          R1
       18 GETUPVAL                         R2 0
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 GETUPVAL                         R2 1
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          VAL R1
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["SetUpMCPServerAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_17:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 GETUPVAL                         R2 1
        7 JUMPIFNOT                        R2 ; [+46]
        8 JUMPIFNOT                        R0 ; [+2]
        9 MOVE                             R4 R1
       10 JUMP                             ; [+1]
       11 LOADNIL                          R4
       12 FASTCALL1                        TYPEOF R4 ; [+3]
       13 MOVE                             R6 R4
       14 GETIMPORT                        R5 K3 [typeof]
       16 CALL                             R5 1 1
       17 JUMPIFEQKS                       R5 K4 ["table"] ; [+4]
       19 LOADNIL                          R2
       20 LOADK                            R3 K5 ["MCP Server not supported"]
       21 JUMP                             ; [+25]
       22 GETTABLEKS                       R6 R4 K6 ["error"]
       24 FASTCALL1                        TYPEOF R6 ; [+2]
       25 GETIMPORT                        R5 K3 [typeof]
       27 CALL                             R5 1 1
       28 JUMPIFNOTEQKS                    R5 K7 ["string"] ; [+5]
       30 LOADNIL                          R2
       31 GETTABLEKS                       R3 R4 K6 ["error"]
       33 JUMP                             ; [+13]
       34 GETTABLEKS                       R6 R4 K8 ["mcpServers"]
       36 FASTCALL1                        TYPEOF R6 ; [+2]
       37 GETIMPORT                        R5 K3 [typeof]
       39 CALL                             R5 1 1
       40 JUMPIFNOTEQKS                    R5 K4 ["table"] ; [+4]
       42 MOVE                             R2 R4
       43 LOADNIL                          R3
       44 JUMP                             ; [+2]
       45 LOADNIL                          R2
       46 LOADK                            R3 K5 ["MCP Server not supported"]
       47 GETUPVAL                         R4 2
       48 DUPTABLE                         R5 K10 [{"instructions", "error"}]
       49 SETTABLEKS                       R2 R5 K9 ["instructions"]
       51 SETTABLEKS                       R3 R5 K6 ["error"]
       53 CALL                             R4 1 0
       54 RETURN                           R0 0

PROTO_18:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 NAMECALL                         R5 R4 K0 ["Disconnect"]
        8 CALL                             R5 1 0
        9 FORGLOOP                         R0 2 ; [-4]
       11 RETURN                           R0 0

PROTO_19:
        0 LOADB                            R0 1
        1 NEWTABLE                         R1 0 0
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          REF R0
        6 CAPTURE                          VAL R1
        7 DUPTABLE                         R3 K8 [{[1] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"] = "MCPStatus"}]
        8 NEWCLOSURE                       R4 P1
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 GETIMPORT                        R5 K11 [task.spawn]
       13 NEWCLOSURE                       R6 P2
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R3
       16 CAPTURE                          REF R0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R4
       19 CALL                             R5 1 0
       20 DUPTABLE                         R3 K13 [{[1] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"] = "MCPActiveClientCount"}]
       21 NEWCLOSURE                       R4 P3
       22 CAPTURE                          UPVAL U3
       23 GETIMPORT                        R5 K11 [task.spawn]
       25 NEWCLOSURE                       R6 P2
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R3
       28 CAPTURE                          REF R0
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R4
       31 CALL                             R5 1 0
       32 GETUPVAL                         R3 4
       33 NEWCLOSURE                       R4 P4
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 GETIMPORT                        R5 K11 [task.spawn]
       38 NEWCLOSURE                       R6 P2
       39 CAPTURE                          UPVAL U0
       40 CAPTURE                          VAL R3
       41 CAPTURE                          REF R0
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R4
       44 CALL                             R5 1 0
       45 GETUPVAL                         R3 7
       46 NEWCLOSURE                       R4 P5
       47 CAPTURE                          UPVAL U8
       48 CAPTURE                          UPVAL U9
       49 GETIMPORT                        R5 K11 [task.spawn]
       51 NEWCLOSURE                       R6 P2
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          VAL R3
       54 CAPTURE                          REF R0
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R4
       57 CALL                             R5 1 0
       58 GETUPVAL                         R3 10
       59 JUMPIFNOTEQKNIL                  R3 ; [+5]
       61 GETUPVAL                         R3 11
       62 DUPTABLE                         R4 K18 [{["instructions"] = , ["error"] = "MCP Server not supported"}]
       63 CALL                             R3 1 0
       64 JUMP                             ; [+7]
       65 GETIMPORT                        R3 K11 [task.spawn]
       67 NEWCLOSURE                       R4 P6
       68 CAPTURE                          UPVAL U10
       69 CAPTURE                          REF R0
       70 CAPTURE                          UPVAL U11
       71 CALL                             R3 1 0
       72 NEWCLOSURE                       R3 P7
       73 CAPTURE                          REF R0
       74 CAPTURE                          VAL R1
       75 CLOSEUPVALS                      R0
       76 RETURN                           R3 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 NEWTABLE                         R3 0 1
        3 GETUPVAL                         R4 1
        4 SETLIST                          R3 R4 1 [1]
        6 NAMECALL                         R1 R1 K0 ["GetAsync"]
        8 CALL                             R1 2 1
        9 GETTABLEN                        R0 R1 1
       10 RETURN                           R0 1

PROTO_21:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 LOADNIL                          R1
        7 CALL                             R0 1 0
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R0 K1 [pcall]
       14 CALL                             R0 1 2
       15 GETUPVAL                         R2 5
       16 GETTABLEKS                       R2 R2 K2 ["current"]
       18 JUMPIFNOT                        R2 ; [+21]
       19 JUMPIFNOT                        R0 ; [+20]
       20 GETUPVAL                         R2 6
       21 MOVE                             R4 R1
       22 JUMPIFNOT                        R4 ; [+2]
       23 GETTABLEKS                       R4 R1 K3 ["Value"]
       25 FASTCALL1                        TYPE R4 ; [+3]
       26 MOVE                             R6 R4
       27 GETIMPORT                        R5 K5 [type]
       29 CALL                             R5 1 1
       30 JUMPIFNOTEQKS                    R5 K6 ["boolean"] ; [+7]
       32 GETTABLEKS                       R5 R1 K7 ["Enabled"]
       34 JUMPIFEQKB                       R5 FALSE ; [+3]
       36 MOVE                             R3 R4
       37 JUMP                             ; [+1]
       38 LOADNIL                          R3
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_22:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETIMPORT                        R0 K2 [task.cancel]
        6 GETUPVAL                         R1 1
        7 CALL                             R0 1 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 1
       10 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 LOADB                            R0 0
        5 LOADNIL                          R1
        6 GETIMPORT                        R2 K2 [task.delay]
        8 GETUPVAL                         R3 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          REF R1
       11 CAPTURE                          REF R0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CALL                             R2 2 1
       18 MOVE                             R1 R2
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          REF R0
       21 CAPTURE                          REF R1
       22 CLOSEUPVALS                      R0
       23 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 NEWTABLE                         R3 0 1
        3 GETUPVAL                         R4 1
        4 SETLIST                          R3 R4 1 [1]
        6 NAMECALL                         R1 R1 K0 ["GetAsync"]
        8 CALL                             R1 2 1
        9 GETTABLEN                        R0 R1 1
       10 RETURN                           R0 1

PROTO_25:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 LOADNIL                          R1
        7 CALL                             R0 1 0
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R0 K1 [pcall]
       14 CALL                             R0 1 2
       15 GETUPVAL                         R2 5
       16 GETTABLEKS                       R2 R2 K2 ["current"]
       18 JUMPIFNOT                        R2 ; [+21]
       19 JUMPIFNOT                        R0 ; [+20]
       20 GETUPVAL                         R2 6
       21 MOVE                             R4 R1
       22 JUMPIFNOT                        R4 ; [+2]
       23 GETTABLEKS                       R4 R1 K3 ["Value"]
       25 FASTCALL1                        TYPE R4 ; [+3]
       26 MOVE                             R6 R4
       27 GETIMPORT                        R5 K5 [type]
       29 CALL                             R5 1 1
       30 JUMPIFNOTEQKS                    R5 K6 ["boolean"] ; [+7]
       32 GETTABLEKS                       R5 R1 K7 ["Enabled"]
       34 JUMPIFEQKB                       R5 FALSE ; [+3]
       36 MOVE                             R3 R4
       37 JUMP                             ; [+1]
       38 LOADNIL                          R3
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_26:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETIMPORT                        R0 K2 [task.cancel]
        6 GETUPVAL                         R1 1
        7 CALL                             R0 1 0
        8 LOADNIL                          R0
        9 SETUPVAL                         R0 1
       10 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 LOADB                            R0 0
        5 LOADNIL                          R1
        6 GETIMPORT                        R2 K2 [task.delay]
        8 GETUPVAL                         R3 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          REF R1
       11 CAPTURE                          REF R0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CALL                             R2 2 1
       18 MOVE                             R1 R2
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          REF R0
       21 CAPTURE                          REF R1
       22 CLOSEUPVALS                      R0
       23 RETURN                           R2 1

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SetBoolAsync"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_29:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 2
        8 JUMPIF                           R0 ; [+20]
        9 GETIMPORT                        R2 K3 [warn]
       11 LOADK                            R3 K4 ["Couldn't turn the Studio MCP server %*: %*"]
       12 GETUPVAL                         R6 2
       13 JUMPIFNOT                        R6 ; [+2]
       14 LOADK                            R5 K5 ["on"]
       15 JUMP                             ; [+1]
       16 LOADK                            R5 K6 ["off"]
       17 MOVE                             R6 R1
       18 NAMECALL                         R3 R3 K7 ["format"]
       20 CALL                             R3 3 1
       21 CALL                             R2 1 0
       22 GETUPVAL                         R2 3
       23 GETTABLEKS                       R2 R2 K8 ["current"]
       25 JUMPIFNOT                        R2 ; [+3]
       26 GETUPVAL                         R2 4
       27 LOADNIL                          R3
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETIMPORT                        R1 K2 [task.spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["SetBoolAsync"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_32:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 2
        8 JUMPIF                           R0 ; [+20]
        9 GETIMPORT                        R2 K3 [warn]
       11 LOADK                            R3 K4 ["Couldn't turn MCP data access %*: %*"]
       12 GETUPVAL                         R6 2
       13 JUMPIFNOT                        R6 ; [+2]
       14 LOADK                            R5 K5 ["on"]
       15 JUMP                             ; [+1]
       16 LOADK                            R5 K6 ["off"]
       17 MOVE                             R6 R1
       18 NAMECALL                         R3 R3 K7 ["format"]
       20 CALL                             R3 3 1
       21 CALL                             R2 1 0
       22 GETUPVAL                         R2 3
       23 GETTABLEKS                       R2 R2 K8 ["current"]
       25 JUMPIFNOT                        R2 ; [+3]
       26 GETUPVAL                         R2 4
       27 LOADNIL                          R3
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETIMPORT                        R1 K2 [task.spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getSettingsBridge"]
        3 CALL                             R2 0 1
        4 ORK                              R3 R1 K1 [5]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K2 ["useState"]
        8 GETUPVAL                         R5 2
        9 CALL                             R4 1 2
       10 GETUPVAL                         R6 1
       11 GETTABLEKS                       R6 R6 K2 ["useState"]
       13 LOADN                            R7 0
       14 CALL                             R6 1 2
       15 GETUPVAL                         R8 1
       16 GETTABLEKS                       R8 R8 K2 ["useState"]
       18 LOADNIL                          R9
       19 CALL                             R8 1 2
       20 GETUPVAL                         R10 1
       21 GETTABLEKS                       R10 R10 K2 ["useState"]
       23 LOADNIL                          R11
       24 CALL                             R10 1 2
       25 GETUPVAL                         R12 1
       26 GETTABLEKS                       R12 R12 K2 ["useState"]
       28 LOADNIL                          R13
       29 CALL                             R12 1 2
       30 GETUPVAL                         R14 1
       31 GETTABLEKS                       R14 R14 K2 ["useState"]
       33 LOADNIL                          R15
       34 CALL                             R14 1 2
       35 GETUPVAL                         R16 1
       36 GETTABLEKS                       R16 R16 K2 ["useState"]
       38 DUPTABLE                         R17 K6 [{["instructions"] = , ["error"] = }]
       39 CALL                             R16 1 2
       40 GETUPVAL                         R18 1
       41 GETTABLEKS                       R18 R18 K7 ["useRef"]
       43 LOADB                            R19 1
       44 CALL                             R18 1 1
       45 GETUPVAL                         R19 1
       46 GETTABLEKS                       R19 R19 K8 ["useEffect"]
       48 NEWCLOSURE                       R20 P0
       49 CAPTURE                          VAL R18
       50 NEWTABLE                         R21 0 0
       52 CALL                             R19 2 0
       53 GETUPVAL                         R19 1
       54 GETTABLEKS                       R19 R19 K8 ["useEffect"]
       56 NEWCLOSURE                       R20 P1
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R5
       59 CAPTURE                          UPVAL U3
       60 CAPTURE                          VAL R7
       61 CAPTURE                          UPVAL U4
       62 CAPTURE                          VAL R9
       63 CAPTURE                          VAL R11
       64 CAPTURE                          UPVAL U5
       65 CAPTURE                          VAL R13
       66 CAPTURE                          VAL R15
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R17
       69 NEWTABLE                         R21 0 2
       71 MOVE                             R22 R2
       72 MOVE                             R23 R0
       73 SETLIST                          R21 R22 2 [1]
       75 CALL                             R19 2 0
       76 GETUPVAL                         R19 1
       77 GETTABLEKS                       R19 R19 K8 ["useEffect"]
       79 NEWCLOSURE                       R20 P2
       80 CAPTURE                          VAL R10
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R11
       83 CAPTURE                          VAL R2
       84 CAPTURE                          UPVAL U4
       85 CAPTURE                          VAL R18
       86 CAPTURE                          VAL R9
       87 NEWTABLE                         R21 0 3
       89 MOVE                             R22 R10
       90 MOVE                             R23 R2
       91 MOVE                             R24 R3
       92 SETLIST                          R21 R22 3 [1]
       94 CALL                             R19 2 0
       95 GETUPVAL                         R19 1
       96 GETTABLEKS                       R19 R19 K8 ["useEffect"]
       98 NEWCLOSURE                       R20 P3
       99 CAPTURE                          VAL R14
      100 CAPTURE                          VAL R3
      101 CAPTURE                          VAL R15
      102 CAPTURE                          VAL R2
      103 CAPTURE                          UPVAL U5
      104 CAPTURE                          VAL R18
      105 CAPTURE                          VAL R13
      106 NEWTABLE                         R21 0 3
      108 MOVE                             R22 R14
      109 MOVE                             R23 R2
      110 MOVE                             R24 R3
      111 SETLIST                          R21 R22 3 [1]
      113 CALL                             R19 2 0
      114 GETUPVAL                         R19 1
      115 GETTABLEKS                       R19 R19 K9 ["useCallback"]
      117 NEWCLOSURE                       R20 P4
      118 CAPTURE                          VAL R11
      119 CAPTURE                          VAL R2
      120 CAPTURE                          UPVAL U4
      121 CAPTURE                          VAL R18
      122 NEWTABLE                         R21 0 1
      124 MOVE                             R22 R2
      125 SETLIST                          R21 R22 1 [1]
      127 CALL                             R19 2 1
      128 GETUPVAL                         R20 1
      129 GETTABLEKS                       R20 R20 K9 ["useCallback"]
      131 NEWCLOSURE                       R21 P5
      132 CAPTURE                          VAL R15
      133 CAPTURE                          VAL R2
      134 CAPTURE                          UPVAL U5
      135 CAPTURE                          VAL R18
      136 NEWTABLE                         R22 0 1
      138 MOVE                             R23 R2
      139 SETLIST                          R22 R23 1 [1]
      141 CALL                             R20 2 1
      142 GETTABLEKS                       R21 R4 K10 ["status"]
      144 JUMPIFNOTEQKNIL                  R8 ; [+2]
      146 LOADB                            R22 0 +1
      147 LOADB                            R22 1
      148 JUMPIFEQKNIL                     R10 ; [+3]
      150 MOVE                             R23 R10
      151 JUMP                             ; [+13]
      152 JUMPIFNOT                        R22 ; [+5]
      153 JUMPIFEQKB                       R8 TRUE ; [+2]
      155 LOADB                            R23 0 +1
      156 LOADB                            R23 1
      157 JUMP                             ; [+7]
      158 LOADB                            R23 0
      159 JUMPIFEQKS                       R21 K11 ["off"] ; [+5]
      161 JUMPIFNOTEQKS                    R21 K12 ["unavailable"] ; [+2]
      163 LOADB                            R23 0 +1
      164 LOADB                            R23 1
      165 DUPTABLE                         R24 K22 [{"status", "statusTooltip", "clientCount", "isEnabled", "canToggle", "isBusy", "setEnabled", "dataAccess", "setupInstructions", "setupError"}]
      166 SETTABLEKS                       R21 R24 K10 ["status"]
      168 GETTABLEKS                       R25 R4 K23 ["tooltip"]
      170 SETTABLEKS                       R25 R24 K13 ["statusTooltip"]
      172 JUMPIFNOTEQKS                    R21 K24 ["connected"] ; [+3]
      174 MOVE                             R25 R6
      175 JUMP                             ; [+1]
      176 LOADN                            R25 0
      177 SETTABLEKS                       R25 R24 K14 ["clientCount"]
      179 SETTABLEKS                       R23 R24 K15 ["isEnabled"]
      181 SETTABLEKS                       R22 R24 K16 ["canToggle"]
      183 JUMPIFNOTEQKNIL                  R10 ; [+2]
      185 LOADB                            R25 0 +1
      186 LOADB                            R25 1
      187 SETTABLEKS                       R25 R24 K17 ["isBusy"]
      189 SETTABLEKS                       R19 R24 K18 ["setEnabled"]
      191 DUPTABLE                         R25 K25 [{"isEnabled", "canToggle", "isBusy", "setEnabled"}]
      192 JUMPIFEQKNIL                     R14 ; [+3]
      194 MOVE                             R26 R14
      195 JUMP                             ; [+4]
      196 JUMPIFEQKB                       R12 TRUE ; [+2]
      198 LOADB                            R26 0 +1
      199 LOADB                            R26 1
      200 SETTABLEKS                       R26 R25 K15 ["isEnabled"]
      202 JUMPIFNOTEQKNIL                  R12 ; [+2]
      204 LOADB                            R26 0 +1
      205 LOADB                            R26 1
      206 SETTABLEKS                       R26 R25 K16 ["canToggle"]
      208 JUMPIFNOTEQKNIL                  R14 ; [+2]
      210 LOADB                            R26 0 +1
      211 LOADB                            R26 1
      212 SETTABLEKS                       R26 R25 K17 ["isBusy"]
      214 SETTABLEKS                       R20 R25 K18 ["setEnabled"]
      216 SETTABLEKS                       R25 R24 K19 ["dataAccess"]
      218 GETTABLEKS                       R25 R16 K3 ["instructions"]
      220 SETTABLEKS                       R25 R24 K20 ["setupInstructions"]
      222 GETTABLEKS                       R25 R16 K5 ["error"]
      224 SETTABLEKS                       R25 R24 K21 ["setupError"]
      226 RETURN                           R24 1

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
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Services"]
       22 CALL                             R2 1 1
       23 DUPTABLE                         R3 K17 [{["off"] = True, ["indeterminate"] = True, ["ready"] = True, ["connected"] = True, ["error"] = True}]
       24 DUPCLOSURE                       R4 K18 [PROTO_0]
       25 DUPTABLE                         R5 K27 [{["DataModel"] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"] = "MCPServerEnabled"}]
       26 DUPTABLE                         R6 K29 [{["DataModel"] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"] = "MCPDataAccessEnabled"}]
       27 DUPTABLE                         R7 K34 [{["status"] = "unavailable", ["tooltip"] = ""}]
       28 DUPCLOSURE                       R8 K35 [PROTO_1]
       29 DUPCLOSURE                       R9 K36 [PROTO_2]
       30 DUPCLOSURE                       R10 K37 [PROTO_34]
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R7
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R6
       37 RETURN                           R10 1
