PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onToggle"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["entry"]
        6 GETTABLEKS                       R2 R2 K2 ["id"]
        8 MOVE                             R3 R0
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 2
        7 GETTABLEKS                       R4 R0 K1 ["onToggle"]
        9 GETTABLEKS                       R5 R0 K2 ["entry"]
       11 GETTABLEKS                       R5 R5 K3 ["id"]
       13 SETLIST                          R3 R4 2 [1]
       15 CALL                             R1 2 1
       16 GETUPVAL                         R2 1
       17 GETUPVAL                         R3 2
       18 DUPTABLE                         R4 K7 [{["tag"] = "row align-y-center size-full-0 auto-y padding-y-xxsmall", ["LayoutOrder"]}]
       19 GETTABLEKS                       R5 R0 K6 ["LayoutOrder"]
       21 SETTABLEKS                       R5 R4 K6 ["LayoutOrder"]
       23 DUPTABLE                         R5 K11 [{"Label", "Spacer", "Toggle"}]
       24 GETUPVAL                         R6 1
       25 GETUPVAL                         R7 3
       26 DUPTABLE                         R8 K15 [{["tag"] = "auto-xy text-body-medium text-align-x-left", ["Text"], ["LayoutOrder"] = 1}]
       27 GETTABLEKS                       R9 R0 K2 ["entry"]
       29 GETTABLEKS                       R9 R9 K16 ["label"]
       31 SETTABLEKS                       R9 R8 K13 ["Text"]
       33 CALL                             R6 2 1
       34 SETTABLEKS                       R6 R5 K8 ["Label"]
       36 GETUPVAL                         R6 1
       37 GETUPVAL                         R7 2
       38 DUPTABLE                         R8 K19 [{["tag"] = "fill", ["LayoutOrder"] = 2}]
       39 CALL                             R6 2 1
       40 SETTABLEKS                       R6 R5 K9 ["Spacer"]
       42 GETUPVAL                         R6 1
       43 GETUPVAL                         R7 4
       44 DUPTABLE                         R8 K27 [{["testId"], ["label"] = "", ["isChecked"], ["isDisabled"], ["onActivated"], ["size"], ["LayoutOrder"] = 3}]
       45 GETUPVAL                         R9 5
       46 GETTABLEKS                       R9 R9 K28 ["QuickConnectToggle"]
       48 GETTABLEKS                       R10 R0 K2 ["entry"]
       50 GETTABLEKS                       R10 R10 K3 ["id"]
       52 CALL                             R9 1 1
       53 SETTABLEKS                       R9 R8 K20 ["testId"]
       55 GETTABLEKS                       R9 R0 K29 ["isEnabled"]
       57 SETTABLEKS                       R9 R8 K22 ["isChecked"]
       59 GETTABLEKS                       R9 R0 K23 ["isDisabled"]
       61 SETTABLEKS                       R9 R8 K23 ["isDisabled"]
       63 SETTABLEKS                       R1 R8 K24 ["onActivated"]
       65 GETUPVAL                         R9 6
       66 GETTABLEKS                       R9 R9 K30 ["Small"]
       68 SETTABLEKS                       R9 R8 K25 ["size"]
       70 CALL                             R6 2 1
       71 SETTABLEKS                       R6 R5 K10 ["Toggle"]
       73 CALL                             R2 3 -1
       74 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["mcpServerInfo"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["entry"]
        2 GETTABLEKS                       R1 R1 K1 ["data"]
        4 GETTABLEKS                       R4 R1 K2 ["kind"]
        6 JUMPIFEQKS                       R4 K3 ["command"] ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       12 LOADK                            R4 K4 ["QuickConnectCommandRow should only be used with command kind entries"]
       13 GETIMPORT                        R2 K6 [assert]
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R2 R1 K7 ["formatCommand"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K8 ["useMemo"]
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R0
       24 NEWTABLE                         R5 0 2
       26 GETTABLEKS                       R6 R0 K9 ["mcpServerInfo"]
       28 MOVE                             R7 R2
       29 SETLIST                          R5 R6 2 [1]
       31 CALL                             R3 2 1
       32 GETUPVAL                         R4 1
       33 GETUPVAL                         R5 2
       34 DUPTABLE                         R6 K19 [{["label"], ["labelTestId"], ["data"], ["copiedText"], ["copyButtonTestId"], ["description"], ["variant"] = "inline", ["isDisabled"], ["LayoutOrder"]}]
       35 GETTABLEKS                       R7 R0 K0 ["entry"]
       37 GETTABLEKS                       R7 R7 K10 ["label"]
       39 SETTABLEKS                       R7 R6 K10 ["label"]
       41 GETUPVAL                         R7 3
       42 GETTABLEKS                       R7 R7 K20 ["QuickConnectCommandLabel"]
       44 GETTABLEKS                       R8 R0 K0 ["entry"]
       46 GETTABLEKS                       R8 R8 K21 ["id"]
       48 CALL                             R7 1 1
       49 SETTABLEKS                       R7 R6 K11 ["labelTestId"]
       51 DUPTABLE                         R7 K24 [{"text", "copyText"}]
       52 SETTABLEKS                       R3 R7 K22 ["text"]
       54 SETTABLEKS                       R3 R7 K23 ["copyText"]
       56 SETTABLEKS                       R7 R6 K1 ["data"]
       58 GETTABLEKS                       R7 R0 K12 ["copiedText"]
       60 SETTABLEKS                       R7 R6 K12 ["copiedText"]
       62 GETUPVAL                         R7 3
       63 GETTABLEKS                       R7 R7 K25 ["QuickConnectCommandCopy"]
       65 GETTABLEKS                       R8 R0 K0 ["entry"]
       67 GETTABLEKS                       R8 R8 K21 ["id"]
       69 CALL                             R7 1 1
       70 SETTABLEKS                       R7 R6 K13 ["copyButtonTestId"]
       72 GETTABLEKS                       R7 R0 K14 ["description"]
       74 SETTABLEKS                       R7 R6 K14 ["description"]
       76 GETTABLEKS                       R7 R0 K17 ["isDisabled"]
       78 SETTABLEKS                       R7 R6 K17 ["isDisabled"]
       80 GETTABLEKS                       R7 R0 K18 ["LayoutOrder"]
       82 SETTABLEKS                       R7 R6 K18 ["LayoutOrder"]
       84 CALL                             R4 2 -1
       85 RETURN                           R4 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["getEnvironment"]
        7 GETUPVAL                         R1 0
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U0
        6 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isAvailableAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 0
        5 CALL                             R0 2 1
        6 JUMPIF                           R0 ; [+1]
        7 RETURN                           R0 0
        8 LOADB                            R0 0
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K1 ["data"]
       12 GETTABLEKS                       R1 R1 K2 ["kind"]
       14 JUMPIFNOTEQKS                    R1 K3 ["toggle"] ; [+11]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K1 ["data"]
       19 GETTABLEKS                       R1 R1 K4 ["checkEnabledAsync"]
       21 GETUPVAL                         R2 1
       22 GETUPVAL                         R3 0
       23 GETUPVAL                         R4 2
       24 CALL                             R1 3 1
       25 MOVE                             R0 R1
       26 GETUPVAL                         R1 3
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K5 ["id"]
       30 DUPTABLE                         R3 K9 [{["available"] = True, ["enabled"]}]
       31 SETTABLEKS                       R0 R3 K8 ["enabled"]
       33 SETTABLE                         R3 R1 R2
       34 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R8 1
        9 GETTABLEKS                       R8 R8 K3 ["current"]
       11 GETTABLE                         R7 R8 R5
       12 GETUPVAL                         R9 2
       13 GETTABLE                         R8 R9 R5
       14 JUMPIFEQ                         R7 R8 ; [+2]
       16 SETTABLE                         R6 R1 R5
       17 FORGLOOP                         R2 2 ; [-10]
       19 RETURN                           R1 1

PROTO_9:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["entries"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETUPVAL                         R6 1
        9 JUMPIFNOT                        R6 ; [+1]
       10 RETURN                           R0 0
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          VAL R5
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          VAL R0
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R6 K2 [pcall]
       19 CALL                             R6 1 2
       20 JUMPIF                           R6 ; [+10]
       21 GETIMPORT                        R8 K4 [warn]
       23 LOADK                            R9 K5 ["Couldn't check whether %* has the Studio MCP server: %*"]
       24 GETTABLEKS                       R11 R5 K6 ["label"]
       26 MOVE                             R12 R7
       27 NAMECALL                         R9 R9 K7 ["format"]
       29 CALL                             R9 3 1
       30 CALL                             R8 1 0
       31 FORGLOOP                         R1 2 ; [-24]
       33 GETUPVAL                         R1 1
       34 JUMPIF                           R1 ; [+9]
       35 GETUPVAL                         R1 4
       36 NEWCLOSURE                       R2 P1
       37 CAPTURE                          VAL R0
       38 CAPTURE                          UPVAL U5
       39 CAPTURE                          UPVAL U6
       40 CALL                             R1 1 0
       41 GETUPVAL                         R1 7
       42 LOADB                            R2 1
       43 CALL                             R1 1 0
       44 RETURN                           R0 0

PROTO_10:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+8]
        2 GETUPVAL                         R0 1
        3 NEWTABLE                         R1 0 0
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 2
        7 LOADB                            R1 0
        8 CALL                             R0 1 0
        9 RETURN                           R0 0
       10 LOADB                            R0 0
       11 GETIMPORT                        R1 K2 [table.clone]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K3 ["current"]
       16 CALL                             R1 1 1
       17 GETIMPORT                        R2 K6 [task.spawn]
       19 NEWCLOSURE                       R3 P0
       20 CAPTURE                          UPVAL U4
       21 CAPTURE                          REF R0
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U5
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U2
       28 CALL                             R2 1 0
       29 NEWCLOSURE                       R2 P1
       30 CAPTURE                          REF R0
       31 CLOSEUPVALS                      R0
       32 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 1
        4 GETIMPORT                        R1 K2 [table.clone]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 0
        9 DUPTABLE                         R3 K6 [{["available"] = True, ["enabled"]}]
       10 GETUPVAL                         R4 1
       11 SETTABLEKS                       R4 R3 K5 ["enabled"]
       13 SETTABLE                         R3 R1 R2
       14 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 1
        4 GETIMPORT                        R1 K2 [table.clone]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 0
        9 DUPTABLE                         R3 K6 [{["available"] = True, ["enabled"]}]
       10 GETUPVAL                         R5 1
       11 NOT                              R4 R5
       12 SETTABLEKS                       R4 R3 K5 ["enabled"]
       14 SETTABLE                         R3 R1 R2
       15 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setEnabledAsync"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETUPVAL                         R4 3
        6 GETUPVAL                         R5 4
        7 FASTPCALL                        pcall 5 ; [+2]
        8 GETIMPORT                        R0 K2 [pcall]
       10 CALL                             R0 5 2
       11 JUMPIF                           R0 ; [+28]
       12 GETIMPORT                        R2 K4 [warn]
       14 LOADK                            R3 K5 ["Couldn't update %*'s MCP config: %*"]
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K6 ["label"]
       18 MOVE                             R6 R1
       19 NAMECALL                         R3 R3 K7 ["format"]
       21 CALL                             R3 3 1
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 5
       24 GETTABLEKS                       R2 R2 K8 ["current"]
       26 JUMPIFNOT                        R2 ; [+13]
       27 GETUPVAL                         R3 6
       28 GETTABLEKS                       R3 R3 K8 ["current"]
       30 GETUPVAL                         R4 7
       31 GETTABLE                         R2 R3 R4
       32 GETUPVAL                         R3 8
       33 JUMPIFNOTEQ                      R2 R3 ; [+6]
       35 GETUPVAL                         R2 9
       36 NEWCLOSURE                       R3 P0
       37 CAPTURE                          UPVAL U7
       38 CAPTURE                          UPVAL U3
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 LOADNIL                          R2
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["entries"]
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R8 R7 K1 ["id"]
       12 JUMPIFNOTEQ                      R8 R0 ; [+3]
       14 MOVE                             R2 R7
       15 JUMP                             ; [+2]
       16 FORGLOOP                         R3 2 ; [-7]
       18 JUMPIFNOT                        R2 ; [+6]
       19 GETTABLEKS                       R3 R2 K2 ["data"]
       21 GETTABLEKS                       R3 R3 K3 ["kind"]
       23 JUMPIFEQKS                       R3 K4 ["toggle"] ; [+3]
       25 CLOSEUPVALS                      R2
       26 RETURN                           R0 0
       27 GETTABLEKS                       R3 R2 K2 ["data"]
       29 GETUPVAL                         R7 2
       30 GETTABLEKS                       R7 R7 K7 ["current"]
       32 GETTABLE                         R6 R7 R0
       33 ORK                              R5 R6 K6 [0]
       34 ADDK                             R4 R5 K5 [1]
       35 GETUPVAL                         R5 2
       36 GETTABLEKS                       R5 R5 K7 ["current"]
       38 SETTABLE                         R4 R5 R0
       39 GETUPVAL                         R5 3
       40 NEWCLOSURE                       R6 P0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R1
       43 CALL                             R5 1 0
       44 GETIMPORT                        R5 K10 [task.spawn]
       46 NEWCLOSURE                       R6 P1
       47 CAPTURE                          VAL R3
       48 CAPTURE                          UPVAL U0
       49 CAPTURE                          REF R2
       50 CAPTURE                          VAL R1
       51 CAPTURE                          UPVAL U4
       52 CAPTURE                          UPVAL U5
       53 CAPTURE                          UPVAL U2
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R4
       56 CAPTURE                          UPVAL U3
       57 CALL                             R5 1 0
       58 CLOSEUPVALS                      R2
       59 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETTABLEKS                       R3 R0 K1 ["application"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K2 ["useMemo"]
       11 NEWCLOSURE                       R5 P0
       12 CAPTURE                          VAL R3
       13 CAPTURE                          UPVAL U3
       14 NEWTABLE                         R6 0 1
       16 MOVE                             R7 R3
       17 SETLIST                          R6 R7 1 [1]
       19 CALL                             R4 2 1
       20 GETTABLEKS                       R5 R0 K3 ["mcpServerInfo"]
       22 GETUPVAL                         R6 2
       23 GETTABLEKS                       R6 R6 K4 ["useState"]
       25 NEWTABLE                         R7 0 0
       27 CALL                             R6 1 2
       28 GETUPVAL                         R8 2
       29 GETTABLEKS                       R8 R8 K4 ["useState"]
       31 LOADB                            R9 0
       32 CALL                             R8 1 2
       33 GETUPVAL                         R10 2
       34 GETTABLEKS                       R10 R10 K5 ["useRef"]
       36 NEWTABLE                         R11 0 0
       38 CALL                             R10 1 1
       39 GETUPVAL                         R11 2
       40 GETTABLEKS                       R11 R11 K5 ["useRef"]
       42 LOADB                            R12 1
       43 CALL                             R11 1 1
       44 GETUPVAL                         R12 2
       45 GETTABLEKS                       R12 R12 K6 ["useEffect"]
       47 NEWCLOSURE                       R13 P1
       48 CAPTURE                          VAL R11
       49 NEWTABLE                         R14 0 0
       51 CALL                             R12 2 0
       52 GETUPVAL                         R12 2
       53 GETTABLEKS                       R12 R12 K6 ["useEffect"]
       55 NEWCLOSURE                       R13 P2
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R7
       58 CAPTURE                          VAL R9
       59 CAPTURE                          VAL R10
       60 CAPTURE                          UPVAL U3
       61 CAPTURE                          VAL R5
       62 NEWTABLE                         R14 0 3
       64 MOVE                             R15 R4
       65 MOVE                             R16 R5
       66 GETTABLEKS                       R17 R0 K7 ["isDisabled"]
       68 SETLIST                          R14 R15 3 [1]
       70 CALL                             R12 2 0
       71 GETUPVAL                         R12 2
       72 GETTABLEKS                       R12 R12 K8 ["useCallback"]
       74 NEWCLOSURE                       R13 P3
       75 CAPTURE                          VAL R4
       76 CAPTURE                          UPVAL U3
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R11
       81 NEWTABLE                         R14 0 2
       83 MOVE                             R15 R4
       84 MOVE                             R16 R5
       85 SETLIST                          R14 R15 2 [1]
       87 CALL                             R12 2 1
       88 JUMPIF                           R8 ; [+2]
       89 LOADNIL                          R13
       90 RETURN                           R13 1
       91 GETTABLEKS                       R14 R0 K7 ["isDisabled"]
       93 JUMPIFEQKB                       R14 TRUE ; [+2]
       95 LOADB                            R13 0 +1
       96 LOADB                            R13 1
       97 NEWTABLE                         R14 0 0
       99 GETUPVAL                         R15 3
      100 GETTABLEKS                       R15 R15 K9 ["entries"]
      102 LOADNIL                          R16
      103 LOADNIL                          R17
      104 FORGPREP                         R15
      105 GETTABLEKS                       R21 R19 K10 ["id"]
      107 GETTABLE                         R20 R6 R21
      108 JUMPIFNOT                        R20 ; [+63]
      109 GETTABLEKS                       R21 R19 K11 ["data"]
      111 GETTABLEKS                       R21 R21 K12 ["kind"]
      113 JUMPIFNOTEQKS                    R21 K13 ["command"] ; [+37]
      115 GETTABLEKS                       R21 R19 K10 ["id"]
      117 GETUPVAL                         R22 4
      118 GETUPVAL                         R23 5
      119 DUPTABLE                         R24 K18 [{"entry", "mcpServerInfo", "isDisabled", "description", "copiedText", "LayoutOrder"}]
      120 SETTABLEKS                       R19 R24 K14 ["entry"]
      122 SETTABLEKS                       R5 R24 K3 ["mcpServerInfo"]
      124 SETTABLEKS                       R13 R24 K7 ["isDisabled"]
      126 LOADK                            R27 K19 ["Studio"]
      127 LOADK                            R28 K20 ["Assistant"]
      128 LOADK                            R29 K21 ["McpSetup"]
      129 LOADK                            R30 K22 ["QuickCommandDescription"]
      130 NAMECALL                         R25 R1 K23 ["getExternalText"]
      132 CALL                             R25 5 1
      133 SETTABLEKS                       R25 R24 K15 ["description"]
      135 LOADK                            R27 K19 ["Studio"]
      136 LOADK                            R28 K20 ["Assistant"]
      137 LOADK                            R29 K21 ["McpSetup"]
      138 LOADK                            R30 K24 ["Copied"]
      139 NAMECALL                         R25 R1 K23 ["getExternalText"]
      141 CALL                             R25 5 1
      142 SETTABLEKS                       R25 R24 K16 ["copiedText"]
      144 MOVE                             R25 R2
      145 CALL                             R25 0 1
      146 SETTABLEKS                       R25 R24 K17 ["LayoutOrder"]
      148 CALL                             R22 2 1
      149 SETTABLE                         R22 R14 R21
      150 JUMP                             ; [+21]
      151 GETTABLEKS                       R21 R19 K10 ["id"]
      153 GETUPVAL                         R22 4
      154 GETUPVAL                         R23 6
      155 DUPTABLE                         R24 K27 [{"entry", "isEnabled", "isDisabled", "onToggle", "LayoutOrder"}]
      156 SETTABLEKS                       R19 R24 K14 ["entry"]
      158 GETTABLEKS                       R25 R20 K28 ["enabled"]
      160 SETTABLEKS                       R25 R24 K25 ["isEnabled"]
      162 SETTABLEKS                       R13 R24 K7 ["isDisabled"]
      164 SETTABLEKS                       R12 R24 K26 ["onToggle"]
      166 MOVE                             R25 R2
      167 CALL                             R25 0 1
      168 SETTABLEKS                       R25 R24 K17 ["LayoutOrder"]
      170 CALL                             R22 2 1
      171 SETTABLE                         R22 R14 R21
      172 FORGLOOP                         R15 2 ; [-68]
      174 GETIMPORT                        R15 K30 [next]
      176 MOVE                             R16 R14
      177 CALL                             R15 1 1
      178 JUMPIFNOTEQKNIL                  R15 ; [+3]
      180 LOADNIL                          R15
      181 RETURN                           R15 1
      182 GETUPVAL                         R15 4
      183 GETUPVAL                         R16 7
      184 GETTABLEKS                       R16 R16 K31 ["Root"]
      186 DUPTABLE                         R17 K34 [{"size", "testId", "LayoutOrder"}]
      187 GETUPVAL                         R18 8
      188 GETTABLEKS                       R18 R18 K35 ["Small"]
      190 SETTABLEKS                       R18 R17 K32 ["size"]
      192 GETUPVAL                         R18 9
      193 GETTABLEKS                       R18 R18 K36 ["QuickConnectSection"]
      195 SETTABLEKS                       R18 R17 K33 ["testId"]
      197 GETTABLEKS                       R18 R0 K17 ["LayoutOrder"]
      199 SETTABLEKS                       R18 R17 K17 ["LayoutOrder"]
      201 DUPTABLE                         R18 K38 [{"Item"}]
      202 GETUPVAL                         R19 4
      203 GETUPVAL                         R20 7
      204 GETTABLEKS                       R20 R20 K37 ["Item"]
      206 DUPTABLE                         R21 K45 [{["id"] = "quick_connect", ["text"], ["isExpanded"] = True, ["hasDivider"] = False}]
      207 LOADK                            R24 K19 ["Studio"]
      208 LOADK                            R25 K20 ["Assistant"]
      209 LOADK                            R26 K21 ["McpSetup"]
      210 LOADK                            R27 K46 ["QuickConnectTitle"]
      211 NAMECALL                         R22 R1 K23 ["getExternalText"]
      213 CALL                             R22 5 1
      214 SETTABLEKS                       R22 R21 K40 ["text"]
      216 DUPTABLE                         R22 K48 [{"Rows"}]
      217 GETUPVAL                         R23 4
      218 GETUPVAL                         R24 10
      219 DUPTABLE                         R25 K51 [{["tag"] = "col gap-small size-full-0 auto-y"}]
      220 MOVE                             R26 R14
      221 CALL                             R23 3 1
      222 SETTABLEKS                       R23 R22 K47 ["Rows"]
      224 CALL                             R19 3 1
      225 SETTABLEKS                       R19 R18 K37 ["Item"]
      227 CALL                             R15 3 -1
      228 RETURN                           R15 -1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       30 GETTABLEKS                       R4 R4 K11 ["Localization"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K13 ["Util"]
       38 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K12 ["Src"]
       45 GETTABLEKS                       R7 R7 K13 ["Util"]
       47 GETTABLEKS                       R7 R7 K15 ["Services"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K12 ["Src"]
       54 GETTABLEKS                       R8 R8 K16 ["Hooks"]
       56 GETTABLEKS                       R8 R8 K17 ["useMcpServer"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K5 [require]
       61 GETIMPORT                        R9 K1 [script]
       63 GETTABLEKS                       R9 R9 K18 ["Parent"]
       65 GETTABLEKS                       R9 R9 K19 ["CopyableCodeBlock"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K5 [require]
       70 GETIMPORT                        R10 K1 [script]
       72 GETTABLEKS                       R10 R10 K18 ["Parent"]
       74 GETTABLEKS                       R10 R10 K20 ["QuickConnectConfig"]
       76 CALL                             R9 1 1
       77 GETIMPORT                        R10 K5 [require]
       79 GETIMPORT                        R11 K1 [script]
       81 GETTABLEKS                       R11 R11 K18 ["Parent"]
       83 GETTABLEKS                       R11 R11 K21 ["TestIds"]
       85 CALL                             R10 1 1
       86 GETTABLEKS                       R11 R5 K22 ["Accordion"]
       88 GETTABLEKS                       R12 R5 K23 ["Toggle"]
       90 GETTABLEKS                       R13 R5 K24 ["Text"]
       92 GETTABLEKS                       R14 R5 K25 ["View"]
       94 GETTABLEKS                       R15 R5 K26 ["Enums"]
       96 GETTABLEKS                       R15 R15 K27 ["InputSize"]
       98 GETTABLEKS                       R16 R2 K28 ["createNextOrder"]
      100 GETTABLEKS                       R17 R1 K29 ["createElement"]
      102 DUPCLOSURE                       R18 K30 [PROTO_1]
      103 CAPTURE                          VAL R1
      104 CAPTURE                          VAL R17
      105 CAPTURE                          VAL R14
      106 CAPTURE                          VAL R13
      107 CAPTURE                          VAL R12
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R15
      110 DUPCLOSURE                       R19 K31 [PROTO_3]
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R17
      113 CAPTURE                          VAL R8
      114 CAPTURE                          VAL R10
      115 DUPCLOSURE                       R20 K32 [PROTO_16]
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R16
      118 CAPTURE                          VAL R1
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R17
      121 CAPTURE                          VAL R19
      122 CAPTURE                          VAL R18
      123 CAPTURE                          VAL R11
      124 CAPTURE                          VAL R15
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R14
      127 GETTABLEKS                       R21 R1 K33 ["memo"]
      129 MOVE                             R22 R20
      130 CALL                             R21 1 -1
      131 RETURN                           R21 -1
