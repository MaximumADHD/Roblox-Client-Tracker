PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 GETUPVAL                         R5 2
        3 NAMECALL                         R2 R2 K0 ["getText"]
        5 CALL                             R2 3 1
        6 DUPTABLE                         R3 K6 [{"Uri", "Text", "Tooltip", "Enabled", "Value"}]
        7 GETUPVAL                         R4 3
        8 SETTABLEKS                       R4 R3 K1 ["Uri"]
       10 SETTABLEKS                       R2 R3 K2 ["Text"]
       12 SETTABLEKS                       R2 R3 K3 ["Tooltip"]
       14 SETTABLEKS                       R1 R3 K4 ["Enabled"]
       16 SETTABLEKS                       R0 R3 K5 ["Value"]
       18 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+7]
        2 FASTCALL1                        TYPEOF R0 ; [+3]
        3 MOVE                             R2 R0
        4 GETIMPORT                        R1 K1 [typeof]
        6 CALL                             R1 1 1
        7 JUMPIFEQKS                       R1 K2 ["table"] ; [+2]
        9 RETURN                           R0 0
       10 GETTABLEKS                       R1 R0 K3 ["Value"]
       12 FASTCALL1                        TYPEOF R1 ; [+3]
       13 MOVE                             R3 R1
       14 GETIMPORT                        R2 K1 [typeof]
       16 CALL                             R2 1 1
       17 JUMPIFEQKS                       R2 K4 ["boolean"] ; [+2]
       19 RETURN                           R0 0
       20 GETUPVAL                         R2 1
       21 JUMPIFNOT                        R2 ; [+6]
       22 GETUPVAL                         R2 2
       23 JUMPIFEQ                         R1 R2 ; [+11]
       25 LOADB                            R2 1
       26 SETUPVAL                         R2 3
       27 RETURN                           R0 0
       28 GETUPVAL                         R2 4
       29 JUMPIFEQ                         R1 R2 ; [+5]
       31 LOADB                            R2 1
       32 SETUPVAL                         R2 3
       33 GETUPVAL                         R2 5
       34 CALL                             R2 0 0
       35 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 LOADK                            R2 K0 ["Settings"]
        4 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        6 CALL                             R0 2 1
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R1 2
        9 JUMPIF                           R1 ; [+52]
       10 NEWTABLE                         R4 0 1
       12 GETUPVAL                         R5 3
       13 SETLIST                          R4 R5 1 [1]
       15 NAMECALL                         R2 R0 K2 ["GetAsync"]
       17 CALL                             R2 2 1
       18 LENGTH                           R1 R2
       19 JUMPIFNOTEQKN                    R1 K3 [0] ; [+29]
       21 NEWTABLE                         R3 0 1
       23 GETUPVAL                         R6 4
       24 JUMPIFEQKB                       R6 TRUE ; [+2]
       26 LOADB                            R5 0 +1
       27 LOADB                            R5 1
       28 GETUPVAL                         R6 5
       29 GETUPVAL                         R8 6
       30 GETUPVAL                         R9 7
       31 NAMECALL                         R6 R6 K4 ["getText"]
       33 CALL                             R6 3 1
       34 DUPTABLE                         R4 K11 [{["Uri"], ["Text"], ["Tooltip"], ["Enabled"] = False, ["Value"]}]
       35 GETUPVAL                         R7 3
       36 SETTABLEKS                       R7 R4 K5 ["Uri"]
       38 SETTABLEKS                       R6 R4 K6 ["Text"]
       40 SETTABLEKS                       R6 R4 K7 ["Tooltip"]
       42 SETTABLEKS                       R5 R4 K10 ["Value"]
       44 SETLIST                          R3 R4 1 [1]
       46 NAMECALL                         R1 R0 K12 ["CreateAsync"]
       48 CALL                             R1 2 0
       49 GETUPVAL                         R3 3
       50 NAMECALL                         R1 R0 K13 ["BindAsync"]
       52 CALL                             R1 2 1
       53 GETUPVAL                         R2 8
       54 JUMPIF                           R2 ; [+5]
       55 GETUPVAL                         R4 10
       56 NAMECALL                         R2 R1 K14 ["Connect"]
       58 CALL                             R2 2 1
       59 SETUPVAL                         R2 9
       60 LOADB                            R2 1
       61 SETUPVAL                         R2 2
       62 GETUPVAL                         R1 8
       63 JUMPIF                           R1 ; [+73]
       64 GETUPVAL                         R1 4
       65 JUMPIFEQKNIL                     R1 ; [+34]
       67 GETUPVAL                         R1 11
       68 GETUPVAL                         R2 4
       69 JUMPIFEQ                         R1 R2 ; [+30]
       71 GETUPVAL                         R1 4
       72 SETUPVAL                         R1 12
       73 LOADNIL                          R2
       74 SETUPVAL                         R2 13
       75 NEWTABLE                         R4 0 1
       77 GETUPVAL                         R6 5
       78 GETUPVAL                         R8 6
       79 GETUPVAL                         R9 7
       80 NAMECALL                         R6 R6 K4 ["getText"]
       82 CALL                             R6 3 1
       83 DUPTABLE                         R5 K16 [{["Uri"], ["Text"], ["Tooltip"], ["Enabled"] = True, ["Value"]}]
       84 GETUPVAL                         R7 3
       85 SETTABLEKS                       R7 R5 K5 ["Uri"]
       87 SETTABLEKS                       R6 R5 K6 ["Text"]
       89 SETTABLEKS                       R6 R5 K7 ["Tooltip"]
       91 SETTABLEKS                       R1 R5 K10 ["Value"]
       93 SETLIST                          R4 R5 1 [1]
       95 NAMECALL                         R2 R0 K17 ["UpdateAsync"]
       97 CALL                             R2 2 0
       98 SETUPVAL                         R1 11
       99 JUMP                             ; [+36]
      100 GETUPVAL                         R1 14
      101 JUMPIFNOT                        R1 ; [+35]
      102 LOADB                            R1 0
      103 SETUPVAL                         R1 14
      104 LOADNIL                          R1
      105 SETUPVAL                         R1 12
      106 NEWTABLE                         R4 0 1
      108 GETUPVAL                         R5 3
      109 SETLIST                          R4 R5 1 [1]
      111 NAMECALL                         R2 R0 K2 ["GetAsync"]
      113 CALL                             R2 2 1
      114 GETTABLEN                        R1 R2 1
      115 JUMPIFNOT                        R1 ; [+3]
      116 GETTABLEKS                       R2 R1 K10 ["Value"]
      118 JUMP                             ; [+1]
      119 LOADNIL                          R2
      120 FASTCALL1                        TYPEOF R2 ; [+3]
      121 MOVE                             R5 R2
      122 GETIMPORT                        R4 K19 [typeof]
      124 CALL                             R4 1 1
      125 JUMPIFNOTEQKS                    R4 K20 ["boolean"] ; [+6]
      127 GETUPVAL                         R4 4
      128 JUMPIFEQ                         R2 R4 ; [+3]
      130 MOVE                             R3 R2
      131 JUMP                             ; [+1]
      132 LOADNIL                          R3
      133 SETUPVAL                         R3 13
      134 JUMP                             ; [+1]
      135 JUMP                             ; [+1]
      136 JUMPBACK                         ; [-75]
      137 GETUPVAL                         R1 8
      138 JUMPIFNOT                        R1 ; [+21]
      139 NEWTABLE                         R3 0 1
      141 GETUPVAL                         R5 5
      142 GETUPVAL                         R7 6
      143 GETUPVAL                         R8 7
      144 NAMECALL                         R5 R5 K4 ["getText"]
      146 CALL                             R5 3 1
      147 DUPTABLE                         R4 K21 [{["Uri"], ["Text"], ["Tooltip"], ["Enabled"] = False, ["Value"] = False}]
      148 GETUPVAL                         R6 3
      149 SETTABLEKS                       R6 R4 K5 ["Uri"]
      151 SETTABLEKS                       R5 R4 K6 ["Text"]
      153 SETTABLEKS                       R5 R4 K7 ["Tooltip"]
      155 SETLIST                          R3 R4 1 [1]
      157 NAMECALL                         R1 R0 K17 ["UpdateAsync"]
      159 CALL                             R1 2 0
      160 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 CAPTURE                          UPVAL U7
       10 CAPTURE                          UPVAL U8
       11 CAPTURE                          UPVAL U9
       12 CAPTURE                          UPVAL U10
       13 CAPTURE                          UPVAL U11
       14 CAPTURE                          UPVAL U12
       15 CAPTURE                          REF R0
       16 CAPTURE                          UPVAL U13
       17 FASTPCALL                        pcall 1 ; [+2]
       18 GETIMPORT                        R1 K1 [pcall]
       20 CALL                             R1 1 2
       21 LOADNIL                          R3
       22 SETUPVAL                         R3 12
       23 LOADB                            R3 0
       24 SETUPVAL                         R3 13
       25 LOADB                            R3 0
       26 SETUPVAL                         R3 14
       27 JUMPIF                           R1 ; [+8]
       28 GETUPVAL                         R3 15
       29 GETTABLEKS                       R3 R3 K2 ["FFlagDebugLogAssistantUI"]
       31 JUMPIFNOT                        R3 ; [+4]
       32 GETIMPORT                        R3 K4 [warn]
       34 MOVE                             R4 R2
       35 CALL                             R3 1 0
       36 JUMPIFEQKNIL                     R0 ; [+11]
       38 GETUPVAL                         R3 8
       39 JUMPIF                           R3 ; [+8]
       40 GETUPVAL                         R3 4
       41 JUMPIFEQ                         R0 R3 ; [+6]
       43 LOADNIL                          R3
       44 SETUPVAL                         R3 11
       45 GETUPVAL                         R3 16
       46 MOVE                             R4 R0
       47 CALL                             R3 1 0
       48 CLOSEUPVALS                      R0
       49 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETIMPORT                        R0 K2 [task.spawn]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          UPVAL U7
       15 CAPTURE                          UPVAL U8
       16 CAPTURE                          UPVAL U9
       17 CAPTURE                          UPVAL U10
       18 CAPTURE                          UPVAL U11
       19 CAPTURE                          UPVAL U12
       20 CAPTURE                          UPVAL U13
       21 CAPTURE                          UPVAL U14
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U15
       24 CAPTURE                          UPVAL U16
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 SETUPVAL                         R0 1
        4 GETUPVAL                         R1 2
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 JUMPIFNOT                        R0 ; [+6]
        7 GETUPVAL                         R0 1
        8 NAMECALL                         R0 R0 K0 ["Disconnect"]
       10 CALL                             R0 1 0
       11 LOADNIL                          R0
       12 SETUPVAL                         R0 1
       13 GETUPVAL                         R0 2
       14 JUMPIFNOT                        R0 ; [+2]
       15 GETUPVAL                         R0 3
       16 CALL                             R0 0 0
       17 RETURN                           R0 0

PROTO_7:
        0 LOADNIL                          R6
        1 LOADNIL                          R7
        2 LOADB                            R8 0
        3 LOADB                            R9 0
        4 LOADNIL                          R10
        5 LOADNIL                          R11
        6 LOADNIL                          R12
        7 LOADB                            R13 0
        8 LOADB                            R14 0
        9 NEWCLOSURE                       R15 P0
       10 CAPTURE                          VAL R1
       11 CAPTURE                          VAL R3
       12 CAPTURE                          VAL R4
       13 CAPTURE                          VAL R2
       14 LOADNIL                          R16
       15 NEWCLOSURE                       R17 P1
       16 CAPTURE                          REF R9
       17 CAPTURE                          REF R14
       18 CAPTURE                          REF R12
       19 CAPTURE                          REF R13
       20 CAPTURE                          REF R10
       21 CAPTURE                          REF R16
       22 NEWCLOSURE                       R16 P2
       23 CAPTURE                          REF R14
       24 CAPTURE                          REF R6
       25 CAPTURE                          VAL R0
       26 CAPTURE                          REF R8
       27 CAPTURE                          VAL R2
       28 CAPTURE                          REF R10
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R4
       32 CAPTURE                          REF R9
       33 CAPTURE                          REF R7
       34 CAPTURE                          VAL R17
       35 CAPTURE                          REF R11
       36 CAPTURE                          REF R12
       37 CAPTURE                          REF R13
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          VAL R5
       40 NEWCLOSURE                       R18 P3
       41 CAPTURE                          REF R9
       42 CAPTURE                          REF R10
       43 CAPTURE                          REF R16
       44 NEWCLOSURE                       R19 P4
       45 CAPTURE                          REF R9
       46 CAPTURE                          REF R7
       47 CAPTURE                          REF R8
       48 CAPTURE                          REF R16
       49 DUPTABLE                         R20 K2 [{"publish", "destroy"}]
       50 SETTABLEKS                       R18 R20 K0 ["publish"]
       52 SETTABLEKS                       R19 R20 K1 ["destroy"]
       54 CLOSEUPVALS                      R6
       55 RETURN                           R20 1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 LOADK                            R7 K0 ["McpSetup"]
        5 LOADK                            R8 K1 ["Title"]
        6 MOVE                             R9 R2
        7 CALL                             R3 6 1
        8 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 LOADK                            R7 K0 ["McpSetup"]
        5 LOADK                            R8 K1 ["DataSharingTitle"]
        6 MOVE                             R9 R2
        7 CALL                             R3 6 1
        8 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 CALL                             R1 1 1
       14 DUPTABLE                         R2 K15 [{["DataModel"] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"] = "MCPServerEnabled"}]
       15 DUPTABLE                         R3 K17 [{["DataModel"] = "Standalone", ["PluginId"] = "Assistant", ["Category"] = "Settings", ["ItemId"] = "MCPDataAccessEnabled"}]
       16 DUPCLOSURE                       R4 K18 [PROTO_7]
       17 CAPTURE                          VAL R1
       18 DUPCLOSURE                       R5 K19 [PROTO_8]
       19 CAPTURE                          VAL R4
       20 CAPTURE                          VAL R2
       21 DUPCLOSURE                       R6 K20 [PROTO_9]
       22 CAPTURE                          VAL R4
       23 CAPTURE                          VAL R3
       24 DUPTABLE                         R7 K26 [{"URI", "DATA_ACCESS_URI", "create", "new", "newDataAccess"}]
       25 SETTABLEKS                       R2 R7 K21 ["URI"]
       27 SETTABLEKS                       R3 R7 K22 ["DATA_ACCESS_URI"]
       29 SETTABLEKS                       R4 R7 K23 ["create"]
       31 SETTABLEKS                       R5 R7 K24 ["new"]
       33 SETTABLEKS                       R6 R7 K25 ["newDataAccess"]
       35 RETURN                           R7 1
