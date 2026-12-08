PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Parent"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 LOADB                            R2 1
        8 SETUPVAL                         R2 1
        9 GETUPVAL                         R2 0
       10 LOADK                            R4 K1 ["DataModel"]
       11 NAMECALL                         R2 R2 K2 ["IsA"]
       13 CALL                             R2 2 1
       14 JUMPIFNOT                        R2 ; [+9]
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K3 ["isServiceVisible"]
       18 JUMPIFNOT                        R3 ; [+5]
       19 MOVE                             R4 R3
       20 MOVE                             R5 R0
       21 CALL                             R4 1 1
       22 JUMPIF                           R4 ; [+1]
       23 RETURN                           R0 0
       24 JUMPIF                           R1 ; [+10]
       25 GETUPVAL                         R3 2
       26 GETTABLEKS                       R3 R3 K4 ["hostRpcInterface"]
       28 GETTABLEKS                       R3 R3 K5 ["instanceReplaced"]
       30 GETUPVAL                         R4 3
       31 GETUPVAL                         R5 2
       32 GETUPVAL                         R6 0
       33 CALL                             R4 2 -1
       34 CALL                             R3 -1 0
       35 GETUPVAL                         R4 2
       36 GETTABLEKS                       R4 R4 K6 ["expandedInstances"]
       38 GETUPVAL                         R5 0
       39 GETTABLE                         R3 R4 R5
       40 JUMPIFNOT                        R3 ; [+5]
       41 GETUPVAL                         R4 2
       42 GETTABLEKS                       R4 R4 K7 ["watchingInstanceConnections"]
       44 GETTABLE                         R3 R4 R0
       45 JUMPIFNOT                        R3 ; [+1]
       46 RETURN                           R0 0
       47 GETUPVAL                         R3 4
       48 LOADK                            R4 K8 ["Child added to %*: %*"]
       49 GETUPVAL                         R5 0
       50 MOVE                             R6 R0
       51 CALL                             R3 3 0
       52 GETUPVAL                         R3 5
       53 GETUPVAL                         R4 2
       54 MOVE                             R5 R0
       55 CALL                             R3 2 0
       56 GETUPVAL                         R3 3
       57 GETUPVAL                         R4 2
       58 MOVE                             R5 R0
       59 CALL                             R3 2 1
       60 GETUPVAL                         R4 2
       61 GETTABLEKS                       R4 R4 K4 ["hostRpcInterface"]
       63 GETTABLEKS                       R4 R4 K9 ["instanceAdded"]
       65 MOVE                             R5 R3
       66 CALL                             R4 1 0
       67 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["streamingInterface"]
        3 JUMPIFEQKNIL                     R1 ; [+10]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["streamingInterface"]
        8 GETTABLEKS                       R1 R1 K1 ["isInstanceStreamedOut"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 JUMPIFNOT                        R1 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R2 2
       15 GETUPVAL                         R4 3
       16 NAMECALL                         R2 R2 K2 ["CountChildren"]
       18 CALL                             R2 2 1
       19 LOADN                            R3 0
       20 JUMPIFLT                         R3 R2 ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 SETUPVAL                         R1 1
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K3 ["expandedInstances"]
       28 GETUPVAL                         R3 3
       29 GETTABLE                         R1 R2 R3
       30 JUMPIFNOT                        R1 ; [+13]
       31 GETTABLEKS                       R1 R0 K4 ["Parent"]
       33 JUMPIFEQKNIL                     R1 ; [+10]
       35 GETUPVAL                         R2 0
       36 GETTABLEKS                       R2 R2 K5 ["watchingInstanceConnections"]
       38 GETTABLEKS                       R3 R0 K4 ["Parent"]
       40 GETTABLE                         R1 R2 R3
       41 JUMPIFEQKNIL                     R1 ; [+2]
       43 RETURN                           R0 0
       44 GETUPVAL                         R1 1
       45 JUMPIF                           R1 ; [+10]
       46 GETUPVAL                         R1 0
       47 GETTABLEKS                       R1 R1 K6 ["hostRpcInterface"]
       49 GETTABLEKS                       R1 R1 K7 ["instanceReplaced"]
       51 GETUPVAL                         R2 4
       52 GETUPVAL                         R3 0
       53 GETUPVAL                         R4 3
       54 CALL                             R2 2 -1
       55 CALL                             R1 -1 0
       56 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hostRpcInterface"]
        3 GETTABLEKS                       R0 R0 K1 ["instanceReplaced"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 0
        7 GETUPVAL                         R3 2
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_3:
        0 LOADK                            R0 K0 ["Parent of %* changed to be at %*"]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K1 ["getInstanceId"]
        4 GETUPVAL                         R3 1
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 1
        7 NAMECALL                         R3 R3 K2 ["GetFullName"]
        9 CALL                             R3 1 1
       10 NAMECALL                         R0 R0 K3 ["format"]
       12 CALL                             R0 3 1
       13 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["root"]
        4 NAMECALL                         R0 R0 K1 ["IsDescendantOf"]
        6 CALL                             R0 2 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K2 ["Parent"]
       10 GETUPVAL                         R2 2
       11 JUMPIFNOTEQ                      R1 R2 ; [+5]
       13 GETUPVAL                         R1 3
       14 JUMPIFNOTEQ                      R1 R0 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 4
       18 NEWCLOSURE                       R2 P0
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          UPVAL U0
       21 CALL                             R1 1 0
       22 GETUPVAL                         R1 0
       23 GETTABLEKS                       R1 R1 K2 ["Parent"]
       25 SETUPVAL                         R1 2
       26 SETUPVAL                         R0 3
       27 GETUPVAL                         R1 1
       28 GETTABLEKS                       R1 R1 K3 ["streamingInterface"]
       30 JUMPIFEQKNIL                     R1 ; [+21]
       32 GETUPVAL                         R1 1
       33 GETTABLEKS                       R1 R1 K3 ["streamingInterface"]
       35 GETTABLEKS                       R1 R1 K4 ["isInstanceStreamedOut"]
       37 GETUPVAL                         R2 0
       38 CALL                             R1 1 1
       39 JUMPIFNOT                        R1 ; [+12]
       40 GETUPVAL                         R1 1
       41 GETTABLEKS                       R1 R1 K5 ["hostRpcInterface"]
       43 GETTABLEKS                       R1 R1 K6 ["instanceStreamedOut"]
       45 GETUPVAL                         R2 1
       46 GETTABLEKS                       R2 R2 K7 ["getInstanceId"]
       48 GETUPVAL                         R3 0
       49 CALL                             R2 1 -1
       50 CALL                             R1 -1 0
       51 RETURN                           R0 0
       52 GETUPVAL                         R1 1
       53 GETTABLEKS                       R1 R1 K5 ["hostRpcInterface"]
       55 GETTABLEKS                       R1 R1 K8 ["instanceReplaced"]
       57 GETUPVAL                         R2 5
       58 GETUPVAL                         R3 1
       59 GETUPVAL                         R4 0
       60 CALL                             R2 2 -1
       61 CALL                             R1 -1 0
       62 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R3 R0 K0 ["watchingInstanceConnections"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIFEQKNIL                     R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 0
        7 MOVE                             R5 R1
        8 NAMECALL                         R3 R3 K1 ["CountChildren"]
       10 CALL                             R3 2 1
       11 LOADN                            R4 0
       12 JUMPIFLT                         R4 R3 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 GETTABLEKS                       R3 R1 K2 ["Parent"]
       18 GETTABLEKS                       R6 R0 K3 ["root"]
       20 NAMECALL                         R4 R1 K4 ["IsDescendantOf"]
       22 CALL                             R4 2 1
       23 NEWCLOSURE                       R5 P0
       24 CAPTURE                          VAL R1
       25 CAPTURE                          REF R2
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          UPVAL U2
       29 CAPTURE                          UPVAL U3
       30 NEWCLOSURE                       R6 P1
       31 CAPTURE                          VAL R0
       32 CAPTURE                          REF R2
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          VAL R1
       35 CAPTURE                          UPVAL U1
       36 NEWCLOSURE                       R7 P2
       37 CAPTURE                          VAL R0
       38 CAPTURE                          UPVAL U1
       39 CAPTURE                          VAL R1
       40 NEWTABLE                         R8 0 0
       42 MOVE                             R10 R8
       43 GETTABLEKS                       R11 R1 K5 ["ChildAdded"]
       45 MOVE                             R13 R5
       46 NAMECALL                         R11 R11 K6 ["Connect"]
       48 CALL                             R11 2 -1
       49 FASTCALL                         TABLE_INSERT ; [+2]
       50 GETIMPORT                        R9 K9 [table.insert]
       52 CALL                             R9 -1 0
       53 MOVE                             R10 R8
       54 GETTABLEKS                       R11 R1 K10 ["ChildRemoved"]
       56 MOVE                             R13 R6
       57 NAMECALL                         R11 R11 K6 ["Connect"]
       59 CALL                             R11 2 -1
       60 FASTCALL                         TABLE_INSERT ; [+2]
       61 GETIMPORT                        R9 K9 [table.insert]
       63 CALL                             R9 -1 0
       64 MOVE                             R10 R8
       65 LOADK                            R13 K11 ["Name"]
       66 NAMECALL                         R11 R1 K12 ["GetPropertyChangedSignal"]
       68 CALL                             R11 2 1
       69 MOVE                             R13 R7
       70 NAMECALL                         R11 R11 K6 ["Connect"]
       72 CALL                             R11 2 -1
       73 FASTCALL                         TABLE_INSERT ; [+2]
       74 GETIMPORT                        R9 K9 [table.insert]
       76 CALL                             R9 -1 0
       77 MOVE                             R10 R8
       78 GETTABLEKS                       R11 R1 K13 ["AncestryChanged"]
       80 NEWCLOSURE                       R13 P3
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R0
       83 CAPTURE                          REF R3
       84 CAPTURE                          REF R4
       85 CAPTURE                          UPVAL U2
       86 CAPTURE                          UPVAL U1
       87 NAMECALL                         R11 R11 K6 ["Connect"]
       89 CALL                             R11 2 -1
       90 FASTCALL                         TABLE_INSERT ; [+2]
       91 GETIMPORT                        R9 K9 [table.insert]
       93 CALL                             R9 -1 0
       94 GETTABLEKS                       R9 R0 K0 ["watchingInstanceConnections"]
       96 SETTABLE                         R8 R9 R1
       97 CLOSEUPVALS                      R2
       98 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["InstanceExtensionsService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Explorer"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Guest"]
       17 GETTABLEKS                       R3 R3 K11 ["InstanceGuestRPCInterface"]
       19 GETTABLEKS                       R3 R3 K12 ["InstanceGuestRPCInterfaceTypes"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Guest"]
       26 GETTABLEKS                       R4 R4 K11 ["InstanceGuestRPCInterface"]
       28 GETTABLEKS                       R4 R4 K13 ["Util"]
       30 GETTABLEKS                       R4 R4 K14 ["createDatumFromInstance"]
       32 CALL                             R3 1 1
       33 GETIMPORT                        R4 K9 [require]
       35 GETTABLEKS                       R5 R1 K13 ["Util"]
       37 GETTABLEKS                       R5 R5 K15 ["createDebugLogger"]
       39 CALL                             R4 1 1
       40 MOVE                             R5 R4
       41 LOADK                            R6 K16 ["startTrackingInstance"]
       42 CALL                             R5 1 1
       43 DUPCLOSURE                       R6 K17 [PROTO_5]
       44 CAPTURE                          VAL R0
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R6
       48 RETURN                           R6 1
