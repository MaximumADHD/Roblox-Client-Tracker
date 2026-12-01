PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["Set"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetSelectedRibbonTool"]
        3 CALL                             R0 1 1
        4 GETIMPORT                        R1 K4 [Enum.RibbonTool.Scale]
        6 JUMPIFEQ                         R0 R1 ; [+10]
        8 GETUPVAL                         R0 0
        9 GETIMPORT                        R2 K4 [Enum.RibbonTool.Scale]
       11 GETIMPORT                        R3 K7 [UDim2.new]
       13 CALL                             R3 0 -1
       14 NAMECALL                         R0 R0 K8 ["SelectRibbonTool"]
       16 CALL                             R0 -1 0
       17 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K2 [{"setSelection", "activateScaleTool"}]
        1 DUPCLOSURE                       R2 K3 [PROTO_0]
        2 CAPTURE                          UPVAL U0
        3 SETTABLEKS                       R2 R1 K0 ["setSelection"]
        5 NEWCLOSURE                       R2 P1
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R2 R1 K1 ["activateScaleTool"]
        9 RETURN                           R1 1

PROTO_3:
        0 JUMPIFEQKNIL                     R0 ; [+13]
        2 GETTABLEKS                       R2 R0 K0 ["status"]
        4 GETTABLEKS                       R3 R1 K0 ["status"]
        6 JUMPIFNOTEQ                      R2 R3 ; [+7]
        8 GETTABLEKS                       R2 R0 K1 ["message"]
       10 GETTABLEKS                       R3 R1 K1 ["message"]
       12 JUMPIFEQ                         R2 R3 ; [+3]
       14 LOADB                            R2 0
       15 RETURN                           R2 1
       16 GETTABLEKS                       R2 R0 K2 ["actions"]
       18 JUMPIF                           R2 ; [+2]
       19 NEWTABLE                         R2 0 0
       21 GETTABLEKS                       R3 R1 K2 ["actions"]
       23 JUMPIF                           R3 ; [+2]
       24 NEWTABLE                         R3 0 0
       26 LENGTH                           R4 R2
       27 LENGTH                           R5 R3
       28 JUMPIFEQ                         R4 R5 ; [+3]
       30 LOADB                            R4 0
       31 RETURN                           R4 1
       32 MOVE                             R4 R2
       33 LOADNIL                          R5
       34 LOADNIL                          R6
       35 FORGPREP                         R4
       36 GETTABLE                         R9 R3 R7
       37 GETTABLEKS                       R10 R8 K3 ["id"]
       39 GETTABLEKS                       R11 R9 K3 ["id"]
       41 JUMPIFNOTEQ                      R10 R11 ; [+13]
       43 GETTABLEKS                       R10 R8 K4 ["icon"]
       45 GETTABLEKS                       R11 R9 K4 ["icon"]
       47 JUMPIFNOTEQ                      R10 R11 ; [+7]
       49 GETTABLEKS                       R10 R8 K5 ["tooltip"]
       51 GETTABLEKS                       R11 R9 K5 ["tooltip"]
       53 JUMPIFEQ                         R10 R11 ; [+3]
       55 LOADB                            R10 0
       56 RETURN                           R10 1
       57 FORGLOOP                         R4 2 ; [-22]
       59 LOADB                            R4 1
       60 RETURN                           R4 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 NAMECALL                         R2 R0 K0 ["GetAttributes"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 FASTCALL1                        TYPEOF R6 ; [+3]
        7 MOVE                             R8 R6
        8 GETIMPORT                        R7 K2 [typeof]
       10 CALL                             R7 1 1
       11 JUMPIFEQKS                       R5 K3 ["RBX_Gen3dBoxSessionId"] ; [+8]
       13 JUMPIFEQKS                       R7 K4 ["string"] ; [+5]
       15 JUMPIFEQKS                       R7 K5 ["number"] ; [+3]
       17 JUMPIFNOTEQKS                    R7 K6 ["boolean"] ; [+2]
       19 SETTABLE                         R6 R1 R5
       20 FORGLOOP                         R2 2 ; [-15]
       22 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R3 R0 K0 ["sessionId"]
        2 GETTABLEKS                       R4 R1 K0 ["sessionId"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_6:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R8 K2 [{"sessionId", "attributes"}]
        7 SETTABLEKS                       R4 R8 K0 ["sessionId"]
        9 GETUPVAL                         R9 1
       10 GETTABLEKS                       R10 R5 K3 ["part"]
       12 CALL                             R9 1 1
       13 SETTABLEKS                       R9 R8 K1 ["attributes"]
       15 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       17 MOVE                             R7 R0
       18 GETIMPORT                        R6 K6 [table.insert]
       20 CALL                             R6 2 0
       21 FORGLOOP                         R1 2 ; [-16]
       23 GETIMPORT                        R1 K8 [table.sort]
       25 MOVE                             R2 R0
       26 DUPCLOSURE                       R3 K9 [PROTO_5]
       27 CALL                             R1 2 0
       28 GETUPVAL                         R1 2
       29 GETTABLEKS                       R1 R1 K10 ["Edit"]
       31 GETTABLEKS                       R1 R1 K11 ["publishBoxes"]
       33 GETUPVAL                         R2 3
       34 DUPTABLE                         R3 K14 [{"boxes", "editSessionId"}]
       35 SETTABLEKS                       R0 R3 K12 ["boxes"]
       37 GETUPVAL                         R4 4
       38 SETTABLEKS                       R4 R3 K13 ["editSessionId"]
       40 CALL                             R1 2 0
       41 RETURN                           R0 0

PROTO_7:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["Edit"]
        4 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETVARARGS                       R4 -1
        9 CALL                             R1 -1 0
       10 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Action"]
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 GETTABLEKS                       R3 R3 K1 ["id"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Focus"]
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R1 K0 ["shown"]
        3 MOVE                             R5 R2
        4 CALL                             R3 2 1
        5 JUMPIFNOT                        R3 ; [+1]
        6 RETURN                           R0 0
        7 SETTABLEKS                       R2 R1 K0 ["shown"]
        9 GETTABLEKS                       R3 R2 K1 ["actions"]
       11 JUMPIF                           R3 ; [+2]
       12 NEWTABLE                         R3 0 0
       14 NEWTABLE                         R4 0 0
       16 MOVE                             R5 R3
       17 LOADNIL                          R6
       18 LOADNIL                          R7
       19 FORGPREP                         R5
       20 DUPTABLE                         R12 K5 [{"icon", "tooltip", "onActivated"}]
       21 GETTABLEKS                       R13 R9 K2 ["icon"]
       23 SETTABLEKS                       R13 R12 K2 ["icon"]
       25 GETTABLEKS                       R13 R9 K3 ["tooltip"]
       27 SETTABLEKS                       R13 R12 K3 ["tooltip"]
       29 NEWCLOSURE                       R13 P0
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          UPVAL U2
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R9
       34 SETTABLEKS                       R13 R12 K4 ["onActivated"]
       36 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       38 MOVE                             R11 R4
       39 GETIMPORT                        R10 K8 [table.insert]
       41 CALL                             R10 2 0
       42 FORGLOOP                         R5 2 ; [-23]
       44 GETUPVAL                         R5 3
       45 GETTABLEKS                       R5 R5 K9 ["setStatus"]
       47 GETTABLEKS                       R6 R1 K10 ["box"]
       49 GETTABLEKS                       R7 R2 K11 ["status"]
       51 GETTABLEKS                       R8 R2 K12 ["message"]
       53 DUPTABLE                         R9 K13 [{"onActivated", "actions"}]
       54 NEWCLOSURE                       R10 P1
       55 CAPTURE                          UPVAL U1
       56 CAPTURE                          UPVAL U2
       57 CAPTURE                          VAL R0
       58 SETTABLEKS                       R10 R9 K4 ["onActivated"]
       60 SETTABLEKS                       R4 R9 K1 ["actions"]
       62 CALL                             R5 4 0
       63 RETURN                           R0 0

PROTO_11:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R3 R0 K0 ["written"]
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLE                         R8 R1 R6
        7 JUMPIFNOTEQKNIL                  R8 ; [+9]
        9 GETTABLEKS                       R8 R0 K1 ["part"]
       11 MOVE                             R10 R6
       12 LOADNIL                          R11
       13 NAMECALL                         R8 R8 K2 ["SetAttribute"]
       15 CALL                             R8 3 0
       16 LOADB                            R2 1
       17 FORGLOOP                         R3 1 ; [-12]
       19 MOVE                             R3 R1
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 JUMPIFEQKS                       R6 K3 ["RBX_Gen3dBoxSessionId"] ; [+17]
       25 GETTABLEKS                       R8 R0 K1 ["part"]
       27 MOVE                             R10 R6
       28 NAMECALL                         R8 R8 K4 ["GetAttribute"]
       30 CALL                             R8 2 1
       31 JUMPIFEQ                         R8 R7 ; [+9]
       33 GETTABLEKS                       R8 R0 K1 ["part"]
       35 MOVE                             R10 R6
       36 MOVE                             R11 R7
       37 NAMECALL                         R8 R8 K2 ["SetAttribute"]
       39 CALL                             R8 3 0
       40 LOADB                            R2 1
       41 FORGLOOP                         R3 2 ; [-19]
       43 GETIMPORT                        R3 K7 [table.clone]
       45 MOVE                             R4 R1
       46 CALL                             R3 1 1
       47 SETTABLEKS                       R3 R0 K0 ["written"]
       49 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+7]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["findSession"]
        5 GETUPVAL                         R3 0
        6 MOVE                             R4 R0
        7 CALL                             R2 2 1
        8 JUMP                             ; [+1]
        9 LOADNIL                          R2
       10 JUMPIFNOTEQKNIL                  R2 ; [+3]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 GETUPVAL                         R3 2
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 GETTABLEKS                       R6 R2 K1 ["box"]
       19 CALL                             R3 3 0
       20 GETUPVAL                         R3 3
       21 GETTABLEKS                       R3 R3 K2 ["setLabelVisible"]
       23 GETTABLEKS                       R4 R1 K1 ["box"]
       25 GETUPVAL                         R6 4
       26 JUMPIFNOTEQ                      R0 R6 ; [+2]
       28 LOADB                            R5 0 +1
       29 LOADB                            R5 1
       30 CALL                             R3 2 0
       31 GETUPVAL                         R3 5
       32 MOVE                             R4 R1
       33 GETTABLEKS                       R5 R2 K3 ["attributes"]
       35 CALL                             R3 2 1
       36 RETURN                           R3 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 0
        6 LOADNIL                          R3
        7 SETTABLE                         R3 R2 R0
        8 GETTABLEKS                       R2 R1 K0 ["ancestryConnection"]
       10 NAMECALL                         R2 R2 K1 ["Disconnect"]
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K2 ["destroy"]
       16 GETTABLEKS                       R3 R1 K3 ["box"]
       18 CALL                             R2 1 0
       19 GETUPVAL                         R2 2
       20 MOVE                             R4 R0
       21 NAMECALL                         R2 R2 K4 ["Fire"]
       23 CALL                             R2 2 0
       24 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["part"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+2]
        8 RETURN                           R4 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADNIL                          R1
       12 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["IsDescendantOf"]
        4 CALL                             R0 2 1
        5 JUMPIF                           R0 ; [+33]
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R2 3
        8 GETTABLE                         R0 R1 R2
        9 GETUPVAL                         R1 4
       10 JUMPIFNOTEQ                      R0 R1 ; [+28]
       12 GETUPVAL                         R0 3
       13 GETUPVAL                         R2 2
       14 GETTABLE                         R1 R2 R0
       15 JUMPIFNOTEQKNIL                  R1 ; [+2]
       17 JUMP                             ; [+19]
       18 GETUPVAL                         R2 2
       19 LOADNIL                          R3
       20 SETTABLE                         R3 R2 R0
       21 GETTABLEKS                       R2 R1 K1 ["ancestryConnection"]
       23 NAMECALL                         R2 R2 K2 ["Disconnect"]
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 5
       27 GETTABLEKS                       R2 R2 K3 ["destroy"]
       29 GETTABLEKS                       R3 R1 K4 ["box"]
       31 CALL                             R2 1 0
       32 GETUPVAL                         R2 6
       33 MOVE                             R4 R0
       34 NAMECALL                         R2 R2 K5 ["Fire"]
       36 CALL                             R2 2 0
       37 GETUPVAL                         R0 7
       38 CALL                             R0 0 0
       39 RETURN                           R0 0

PROTO_16:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+19]
        5 GETUPVAL                         R3 0
        6 NAMECALL                         R1 R0 K2 ["IsDescendantOf"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+14]
       10 GETUPVAL                         R2 1
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R7 R6 K3 ["part"]
       16 JUMPIFNOTEQ                      R7 R0 ; [+3]
       18 MOVE                             R1 R5
       19 JUMP                             ; [+3]
       20 FORGLOOP                         R2 2 ; [-7]
       22 LOADNIL                          R1
       23 JUMPIFNOT                        R1 ; [+2]
       24 LOADB                            R1 0
       25 RETURN                           R1 1
       26 LOADK                            R3 K4 ["RBX_Gen3dBoxSessionId"]
       27 NAMECALL                         R1 R0 K5 ["GetAttribute"]
       29 CALL                             R1 2 1
       30 FASTCALL1                        TYPEOF R1 ; [+3]
       31 MOVE                             R4 R1
       32 GETIMPORT                        R3 K7 [typeof]
       34 CALL                             R3 1 1
       35 JUMPIFNOTEQKS                    R3 K8 ["string"] ; [+5]
       37 JUMPIFEQKS                       R1 K9 [""] ; [+3]
       39 MOVE                             R2 R1
       40 JUMP                             ; [+1]
       41 LOADNIL                          R2
       42 JUMPIFEQKNIL                     R2 ; [+5]
       44 GETUPVAL                         R4 1
       45 GETTABLE                         R3 R4 R2
       46 JUMPIFEQKNIL                     R3 ; [+12]
       48 GETUPVAL                         R3 2
       49 LOADB                            R5 0
       50 NAMECALL                         R3 R3 K10 ["GenerateGUID"]
       52 CALL                             R3 2 1
       53 MOVE                             R2 R3
       54 LOADK                            R5 K4 ["RBX_Gen3dBoxSessionId"]
       55 MOVE                             R6 R2
       56 NAMECALL                         R3 R0 K11 ["SetAttribute"]
       58 CALL                             R3 3 0
       59 FASTCALL2K                       ASSERT R2 K12 ; [+5]
       61 MOVE                             R4 R2
       62 LOADK                            R5 K12 ["Expected a session id"]
       63 GETIMPORT                        R3 K14 [assert]
       65 CALL                             R3 2 0
       66 LOADB                            R3 0
       67 SETTABLEKS                       R3 R0 K15 ["Locked"]
       69 LOADNIL                          R3
       70 DUPTABLE                         R4 K21 [{["part"], ["box"], ["shown"] = , ["written"], ["ancestryConnection"]}]
       71 SETTABLEKS                       R0 R4 K3 ["part"]
       73 GETUPVAL                         R5 3
       74 GETTABLEKS                       R5 R5 K22 ["attachToInstance"]
       76 MOVE                             R6 R0
       77 DUPTABLE                         R7 K27 [{["autoDestroyOnSuccess"] = False, ["labelStyle"] = "callout"}]
       78 CALL                             R5 2 1
       79 SETTABLEKS                       R5 R4 K16 ["box"]
       81 NEWTABLE                         R5 0 0
       83 SETTABLEKS                       R5 R4 K19 ["written"]
       85 GETTABLEKS                       R5 R0 K28 ["AncestryChanged"]
       87 NEWCLOSURE                       R7 P0
       88 CAPTURE                          VAL R0
       89 CAPTURE                          UPVAL U0
       90 CAPTURE                          UPVAL U1
       91 CAPTURE                          REF R2
       92 CAPTURE                          REF R3
       93 CAPTURE                          UPVAL U3
       94 CAPTURE                          UPVAL U4
       95 CAPTURE                          UPVAL U5
       96 NAMECALL                         R5 R5 K29 ["Connect"]
       98 CALL                             R5 2 1
       99 SETTABLEKS                       R5 R4 K20 ["ancestryConnection"]
      101 MOVE                             R3 R4
      102 GETUPVAL                         R4 1
      103 SETTABLE                         R3 R4 R2
      104 GETUPVAL                         R4 4
      105 MOVE                             R6 R2
      106 NAMECALL                         R4 R4 K30 ["Fire"]
      108 CALL                             R4 2 0
      109 MOVE                             R4 R2
      110 MOVE                             R5 R3
      111 GETUPVAL                         R7 6
      112 JUMPIFNOT                        R7 ; [+7]
      113 GETUPVAL                         R6 7
      114 GETTABLEKS                       R6 R6 K31 ["findSession"]
      116 GETUPVAL                         R7 6
      117 MOVE                             R8 R4
      118 CALL                             R6 2 1
      119 JUMP                             ; [+1]
      120 LOADNIL                          R6
      121 JUMPIFNOTEQKNIL                  R6 ; [+2]
      123 JUMP                             ; [+22]
      124 GETUPVAL                         R7 8
      125 MOVE                             R8 R4
      126 MOVE                             R9 R5
      127 GETTABLEKS                       R10 R6 K16 ["box"]
      129 CALL                             R7 3 0
      130 GETUPVAL                         R7 3
      131 GETTABLEKS                       R7 R7 K32 ["setLabelVisible"]
      133 GETTABLEKS                       R8 R5 K16 ["box"]
      135 GETUPVAL                         R10 9
      136 JUMPIFNOTEQ                      R4 R10 ; [+2]
      138 LOADB                            R9 0 +1
      139 LOADB                            R9 1
      140 CALL                             R7 2 0
      141 GETUPVAL                         R7 10
      142 MOVE                             R8 R5
      143 GETTABLEKS                       R9 R6 K33 ["attributes"]
      145 CALL                             R7 2 1
      146 LOADB                            R4 1
      147 CLOSEUPVALS                      R2
      148 RETURN                           R4 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+2]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_18:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+7]
        7 JUMPIFEQKS                       R0 K3 [""] ; [+5]
        9 GETUPVAL                         R3 0
       10 GETTABLE                         R2 R3 R0
       11 JUMPIFEQKNIL                     R2 ; [+2]
       13 RETURN                           R0 0
       14 NEWTABLE                         R2 0 0
       16 FASTCALL1                        TYPEOF R1 ; [+3]
       17 MOVE                             R4 R1
       18 GETIMPORT                        R3 K1 [typeof]
       20 CALL                             R3 1 1
       21 JUMPIFNOTEQKS                    R3 K4 ["table"] ; [+8]
       23 MOVE                             R3 R1
       24 LOADNIL                          R4
       25 LOADNIL                          R5
       26 FORGPREP                         R3
       27 SETTABLE                         R7 R2 R6
       28 FORGLOOP                         R3 2 ; [-2]
       30 SETTABLEKS                       R0 R2 K5 ["RBX_Gen3dBoxSessionId"]
       32 GETIMPORT                        R3 K7 [table.clone]
       34 GETUPVAL                         R4 1
       35 GETTABLEKS                       R4 R4 K8 ["spawn"]
       37 CALL                             R3 1 1
       38 SETTABLEKS                       R2 R3 K9 ["attributes"]
       40 GETUPVAL                         R4 2
       41 GETTABLEKS                       R4 R4 K10 ["BoundingBoxOps"]
       43 GETTABLEKS                       R4 R4 K8 ["spawn"]
       45 MOVE                             R5 R3
       46 GETUPVAL                         R6 3
       47 CALL                             R4 2 1
       48 GETUPVAL                         R5 4
       49 MOVE                             R6 R4
       50 CALL                             R5 1 1
       51 JUMPIFNOT                        R5 ; [+2]
       52 GETUPVAL                         R5 5
       53 CALL                             R5 0 0
       54 RETURN                           R0 0

PROTO_19:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 0
        9 GETTABLE                         R1 R2 R0
       10 JUMPIFNOTEQKNIL                  R1 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R3 0
       14 GETTABLE                         R2 R3 R0
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 JUMP                             ; [+19]
       18 GETUPVAL                         R3 0
       19 LOADNIL                          R4
       20 SETTABLE                         R4 R3 R0
       21 GETTABLEKS                       R3 R2 K3 ["ancestryConnection"]
       23 NAMECALL                         R3 R3 K4 ["Disconnect"]
       25 CALL                             R3 1 0
       26 GETUPVAL                         R3 1
       27 GETTABLEKS                       R3 R3 K5 ["destroy"]
       29 GETTABLEKS                       R4 R2 K6 ["box"]
       31 CALL                             R3 1 0
       32 GETUPVAL                         R3 2
       33 MOVE                             R5 R0
       34 NAMECALL                         R3 R3 K7 ["Fire"]
       36 CALL                             R3 2 0
       37 GETTABLEKS                       R2 R1 K8 ["part"]
       39 NAMECALL                         R2 R2 K9 ["Destroy"]
       41 CALL                             R2 1 0
       42 GETUPVAL                         R2 3
       43 CALL                             R2 0 0
       44 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R2 R0 K0 ["editSessionId"]
        2 GETUPVAL                         R3 1
        3 JUMPIFNOTEQ                      R2 R3 ; [+3]
        5 MOVE                             R1 R0
        6 JUMP                             ; [+1]
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R3 0
       11 JUMPIFNOT                        R3 ; [+4]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["focusedSessionId"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 SETUPVAL                         R2 2
       18 LOADB                            R2 0
       19 GETUPVAL                         R3 3
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 GETUPVAL                         R10 0
       24 JUMPIFNOT                        R10 ; [+7]
       25 GETUPVAL                         R9 4
       26 GETTABLEKS                       R9 R9 K2 ["findSession"]
       28 GETUPVAL                         R10 0
       29 MOVE                             R11 R6
       30 CALL                             R9 2 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R9
       33 JUMPIFNOTEQKNIL                  R9 ; [+3]
       35 LOADB                            R8 0
       36 JUMP                             ; [+23]
       37 GETUPVAL                         R10 5
       38 MOVE                             R11 R6
       39 MOVE                             R12 R7
       40 GETTABLEKS                       R13 R9 K3 ["box"]
       42 CALL                             R10 3 0
       43 GETUPVAL                         R10 6
       44 GETTABLEKS                       R10 R10 K4 ["setLabelVisible"]
       46 GETTABLEKS                       R11 R7 K3 ["box"]
       48 GETUPVAL                         R13 2
       49 JUMPIFNOTEQ                      R6 R13 ; [+2]
       51 LOADB                            R12 0 +1
       52 LOADB                            R12 1
       53 CALL                             R10 2 0
       54 GETUPVAL                         R10 7
       55 MOVE                             R11 R7
       56 GETTABLEKS                       R12 R9 K5 ["attributes"]
       58 CALL                             R10 2 1
       59 MOVE                             R8 R10
       60 OR                               R2 R8 R2
       61 FORGLOOP                         R3 2 ; [-39]
       63 JUMPIFNOT                        R2 ; [+2]
       64 GETUPVAL                         R3 8
       65 CALL                             R3 0 0
       66 GETUPVAL                         R4 2
       67 JUMPIFNOT                        R4 ; [+7]
       68 GETUPVAL                         R4 2
       69 JUMPIFEQ                         R4 R1 ; [+5]
       71 GETUPVAL                         R4 3
       72 GETUPVAL                         R5 2
       73 GETTABLE                         R3 R4 R5
       74 JUMP                             ; [+1]
       75 LOADNIL                          R3
       76 JUMPIFNOT                        R3 ; [+19]
       77 GETTABLEKS                       R4 R3 K6 ["part"]
       79 GETTABLEKS                       R4 R4 K7 ["Locked"]
       81 JUMPIF                           R4 ; [+14]
       82 GETUPVAL                         R4 9
       83 GETTABLEKS                       R4 R4 K8 ["setSelection"]
       85 NEWTABLE                         R5 0 1
       87 GETTABLEKS                       R6 R3 K6 ["part"]
       89 SETLIST                          R5 R6 1 [1]
       91 CALL                             R4 1 0
       92 GETUPVAL                         R4 9
       93 GETTABLEKS                       R4 R4 K9 ["activateScaleTool"]
       95 CALL                             R4 0 0
       96 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["part"]
        6 JUMPIFNOTEQ                      R7 R0 ; [+3]
        8 MOVE                             R1 R5
        9 JUMP                             ; [+3]
       10 FORGLOOP                         R2 2 ; [-7]
       12 LOADNIL                          R1
       13 JUMPIFNOT                        R1 ; [+26]
       14 GETUPVAL                         R3 0
       15 GETTABLE                         R2 R3 R1
       16 JUMPIFNOTEQKNIL                  R2 ; [+2]
       18 JUMP                             ; [+19]
       19 GETUPVAL                         R3 0
       20 LOADNIL                          R4
       21 SETTABLE                         R4 R3 R1
       22 GETTABLEKS                       R3 R2 K1 ["ancestryConnection"]
       24 NAMECALL                         R3 R3 K2 ["Disconnect"]
       26 CALL                             R3 1 0
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K3 ["destroy"]
       30 GETTABLEKS                       R4 R2 K4 ["box"]
       32 CALL                             R3 1 0
       33 GETUPVAL                         R3 2
       34 MOVE                             R5 R1
       35 NAMECALL                         R3 R3 K5 ["Fire"]
       37 CALL                             R3 2 0
       38 GETUPVAL                         R2 3
       39 CALL                             R2 0 0
       40 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R3 0
        1 NAMECALL                         R1 R0 K0 ["HasTag"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+6]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMPIFNOT                        R1 ; [+2]
        9 GETUPVAL                         R1 2
       10 CALL                             R1 0 0
       11 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K0 ["part"]
        5 RETURN                           R2 1
        6 LOADNIL                          R2
        7 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Disconnect"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 3
       13 LOADNIL                          R1
       14 LOADNIL                          R2
       15 FORGPREP                         R0
       16 MOVE                             R5 R4
       17 CALL                             R5 0 0
       18 FORGLOOP                         R0 2 ; [-3]
       20 GETUPVAL                         R0 4
       21 LOADNIL                          R1
       22 LOADNIL                          R2
       23 FORGPREP                         R0
       24 GETUPVAL                         R6 4
       25 GETTABLE                         R5 R6 R3
       26 JUMPIFNOTEQKNIL                  R5 ; [+2]
       28 JUMP                             ; [+19]
       29 GETUPVAL                         R6 4
       30 LOADNIL                          R7
       31 SETTABLE                         R7 R6 R3
       32 GETTABLEKS                       R6 R5 K1 ["ancestryConnection"]
       34 NAMECALL                         R6 R6 K0 ["Disconnect"]
       36 CALL                             R6 1 0
       37 GETUPVAL                         R6 5
       38 GETTABLEKS                       R6 R6 K2 ["destroy"]
       40 GETTABLEKS                       R7 R5 K3 ["box"]
       42 CALL                             R6 1 0
       43 GETUPVAL                         R6 6
       44 MOVE                             R8 R3
       45 NAMECALL                         R6 R6 K4 ["Fire"]
       47 CALL                             R6 2 0
       48 FORGLOOP                         R0 1 ; [-25]
       50 GETUPVAL                         R0 6
       51 NAMECALL                         R0 R0 K5 ["Destroy"]
       53 CALL                             R0 1 0
       54 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["channel"]
        2 GETTABLEKS                       R2 R0 K1 ["plugin"]
        4 GETTABLEKS                       R3 R0 K2 ["editSessionId"]
        6 GETTABLEKS                       R5 R0 K3 ["spawn"]
        8 GETTABLEKS                       R5 R5 K4 ["tag"]
       10 JUMPIFNOT                        R5 ; [+6]
       11 GETTABLEKS                       R5 R0 K3 ["spawn"]
       13 GETTABLEKS                       R5 R5 K4 ["tag"]
       15 GETTABLEN                        R4 R5 1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 FASTCALL2K                       ASSERT R4 K5 ; [+5]
       20 MOVE                             R6 R4
       21 LOADK                            R7 K5 ["Box sessions need a tag to find their boxes by"]
       22 GETIMPORT                        R5 K7 [assert]
       24 CALL                             R5 2 0
       25 GETTABLEKS                       R5 R0 K8 ["spawnServices"]
       27 JUMPIF                           R5 ; [+3]
       28 GETUPVAL                         R5 0
       29 MOVE                             R6 R2
       30 CALL                             R5 1 1
       31 GETTABLEKS                       R6 R0 K9 ["skeleton"]
       33 JUMPIF                           R6 ; [+1]
       34 GETUPVAL                         R6 1
       35 NEWTABLE                         R7 0 0
       37 LOADNIL                          R8
       38 LOADNIL                          R9
       39 GETIMPORT                        R10 K12 [Instance.new]
       41 LOADK                            R11 K13 ["BindableEvent"]
       42 CALL                             R10 1 1
       43 NEWCLOSURE                       R11 P0
       44 CAPTURE                          VAL R7
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R3
       49 NEWCLOSURE                       R12 P1
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R2
       52 NEWCLOSURE                       R13 P2
       53 CAPTURE                          UPVAL U3
       54 CAPTURE                          VAL R12
       55 CAPTURE                          UPVAL U4
       56 CAPTURE                          VAL R6
       57 DUPCLOSURE                       R14 K14 [PROTO_11]
       58 NEWCLOSURE                       R15 P4
       59 CAPTURE                          REF R8
       60 CAPTURE                          UPVAL U5
       61 CAPTURE                          VAL R13
       62 CAPTURE                          VAL R6
       63 CAPTURE                          REF R9
       64 CAPTURE                          VAL R14
       65 NEWCLOSURE                       R16 P5
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R10
       69 NEWCLOSURE                       R17 P6
       70 CAPTURE                          VAL R7
       71 NEWCLOSURE                       R18 P7
       72 CAPTURE                          UPVAL U6
       73 CAPTURE                          VAL R7
       74 CAPTURE                          UPVAL U7
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R10
       77 CAPTURE                          VAL R11
       78 CAPTURE                          REF R8
       79 CAPTURE                          UPVAL U5
       80 CAPTURE                          VAL R13
       81 CAPTURE                          REF R9
       82 CAPTURE                          VAL R14
       83 NEWCLOSURE                       R19 P8
       84 CAPTURE                          VAL R18
       85 CAPTURE                          VAL R11
       86 NEWCLOSURE                       R20 P9
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R0
       89 CAPTURE                          UPVAL U8
       90 CAPTURE                          VAL R5
       91 CAPTURE                          VAL R18
       92 CAPTURE                          VAL R11
       93 NEWCLOSURE                       R21 P10
       94 CAPTURE                          VAL R7
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R10
       97 CAPTURE                          VAL R11
       98 NEWTABLE                         R22 0 3
      100 GETTABLEKS                       R23 R1 K15 ["Edit"]
      102 GETTABLEKS                       R23 R23 K16 ["onCommand"]
      104 MOVE                             R24 R2
      105 GETUPVAL                         R25 9
      106 GETTABLEKS                       R25 R25 K17 ["Spawn"]
      108 MOVE                             R26 R20
      109 CALL                             R23 3 1
      110 GETTABLEKS                       R24 R1 K15 ["Edit"]
      112 GETTABLEKS                       R24 R24 K16 ["onCommand"]
      114 MOVE                             R25 R2
      115 GETUPVAL                         R26 9
      116 GETTABLEKS                       R26 R26 K18 ["Remove"]
      118 MOVE                             R27 R21
      119 CALL                             R24 3 1
      120 GETTABLEKS                       R25 R1 K15 ["Edit"]
      122 GETTABLEKS                       R25 R25 K19 ["subscribe"]
      124 MOVE                             R26 R2
      125 NEWCLOSURE                       R27 P11
      126 CAPTURE                          REF R8
      127 CAPTURE                          VAL R3
      128 CAPTURE                          REF R9
      129 CAPTURE                          VAL R7
      130 CAPTURE                          UPVAL U5
      131 CAPTURE                          VAL R13
      132 CAPTURE                          VAL R6
      133 CAPTURE                          VAL R14
      134 CAPTURE                          VAL R11
      135 CAPTURE                          VAL R5
      136 CALL                             R25 2 -1
      137 SETLIST                          R22 R23 -1 [1]
      139 GETUPVAL                         R23 10
      140 MOVE                             R25 R4
      141 NAMECALL                         R23 R23 K20 ["GetInstanceAddedSignal"]
      143 CALL                             R23 2 1
      144 MOVE                             R25 R19
      145 NAMECALL                         R23 R23 K21 ["Connect"]
      147 CALL                             R23 2 1
      148 GETUPVAL                         R24 10
      149 MOVE                             R26 R4
      150 NAMECALL                         R24 R24 K22 ["GetInstanceRemovedSignal"]
      152 CALL                             R24 2 1
      153 NEWCLOSURE                       R26 P12
      154 CAPTURE                          VAL R7
      155 CAPTURE                          VAL R6
      156 CAPTURE                          VAL R10
      157 CAPTURE                          VAL R11
      158 NAMECALL                         R24 R24 K21 ["Connect"]
      160 CALL                             R24 2 1
      161 GETUPVAL                         R25 6
      162 GETTABLEKS                       R25 R25 K23 ["DescendantAdded"]
      164 NEWCLOSURE                       R27 P13
      165 CAPTURE                          VAL R4
      166 CAPTURE                          VAL R18
      167 CAPTURE                          VAL R11
      168 NAMECALL                         R25 R25 K21 ["Connect"]
      170 CALL                             R25 2 1
      171 GETUPVAL                         R26 10
      172 MOVE                             R28 R4
      173 NAMECALL                         R26 R26 K24 ["GetTagged"]
      175 CALL                             R26 2 3
      176 FORGPREP                         R26
      177 MOVE                             R31 R18
      178 MOVE                             R32 R30
      179 CALL                             R31 1 0
      180 FORGLOOP                         R26 2 ; [-4]
      182 MOVE                             R26 R11
      183 CALL                             R26 0 0
      184 DUPTABLE                         R26 K28 [{"getPart", "boxChanged", "destroy"}]
      185 NEWCLOSURE                       R27 P14
      186 CAPTURE                          VAL R7
      187 SETTABLEKS                       R27 R26 K25 ["getPart"]
      189 GETTABLEKS                       R27 R10 K29 ["Event"]
      191 SETTABLEKS                       R27 R26 K26 ["boxChanged"]
      193 NEWCLOSURE                       R27 P15
      194 CAPTURE                          VAL R23
      195 CAPTURE                          VAL R24
      196 CAPTURE                          VAL R25
      197 CAPTURE                          VAL R22
      198 CAPTURE                          VAL R7
      199 CAPTURE                          VAL R6
      200 CAPTURE                          VAL R10
      201 SETTABLEKS                       R27 R26 K27 ["destroy"]
      203 CLOSEUPVALS                      R8
      204 RETURN                           R26 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CollectionService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["HttpService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Selection"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["Workspace"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K8 [script]
       27 LOADK                            R6 K9 ["Gen3d"]
       28 NAMECALL                         R4 R4 K10 ["FindFirstAncestor"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K12 [require]
       33 GETTABLEKS                       R6 R4 K13 ["Packages"]
       35 GETTABLEKS                       R6 R6 K14 ["Gen3dCore"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K12 [require]
       40 GETTABLEKS                       R7 R4 K13 ["Packages"]
       42 GETTABLEKS                       R7 R7 K15 ["LoadingSkeleton3D"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K12 [require]
       47 GETTABLEKS                       R8 R4 K16 ["Src"]
       49 GETTABLEKS                       R8 R8 K17 ["Util"]
       51 GETTABLEKS                       R8 R8 K18 ["BoxSessionsViewModel"]
       53 CALL                             R7 1 1
       54 GETTABLEKS                       R8 R7 K19 ["Commands"]
       56 GETTABLEKS                       R9 R7 K20 ["Intents"]
       58 DUPCLOSURE                       R10 K21 [PROTO_2]
       59 CAPTURE                          VAL R2
       60 DUPCLOSURE                       R11 K22 [PROTO_3]
       61 DUPCLOSURE                       R12 K23 [PROTO_4]
       62 DUPCLOSURE                       R13 K24 [PROTO_25]
       63 CAPTURE                          VAL R10
       64 CAPTURE                          VAL R6
       65 CAPTURE                          VAL R12
       66 CAPTURE                          VAL R11
       67 CAPTURE                          VAL R9
       68 CAPTURE                          VAL R7
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R0
       74 RETURN                           R13 1
