PROTO_0:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 GETTABLEKS                       R4 R0 K3 ["datum"]
        4 CALL                             R3 1 1
        5 SETTABLEKS                       R3 R0 K3 ["datum"]
        7 GETTABLEKS                       R4 R0 K3 ["datum"]
        9 GETTABLEKS                       R4 R4 K4 ["fieldValues"]
       11 JUMPIFNOTEQKNIL                  R4 ; [+4]
       13 NEWTABLE                         R3 0 0
       15 JUMP                             ; [+7]
       16 GETIMPORT                        R3 K2 [table.clone]
       18 GETTABLEKS                       R4 R0 K3 ["datum"]
       20 GETTABLEKS                       R4 R4 K4 ["fieldValues"]
       22 CALL                             R3 1 1
       23 SETTABLE                         R2 R3 R1
       24 FASTCALL1                        TYPEOF R2 ; [+3]
       25 MOVE                             R5 R2
       26 GETIMPORT                        R4 K6 [typeof]
       28 CALL                             R4 1 1
       29 JUMPIFNOTEQKS                    R4 K0 ["table"] ; [+10]
       31 GETIMPORT                        R4 K8 [table.isfrozen]
       33 MOVE                             R5 R2
       34 CALL                             R4 1 1
       35 JUMPIF                           R4 ; [+4]
       36 GETIMPORT                        R4 K10 [table.freeze]
       38 MOVE                             R5 R2
       39 CALL                             R4 1 0
       40 GETTABLEKS                       R4 R0 K3 ["datum"]
       42 SETTABLEKS                       R3 R4 K4 ["fieldValues"]
       44 GETIMPORT                        R4 K10 [table.freeze]
       46 MOVE                             R5 R3
       47 CALL                             R4 1 0
       48 GETIMPORT                        R4 K10 [table.freeze]
       50 GETTABLEKS                       R5 R0 K3 ["datum"]
       52 CALL                             R4 1 0
       53 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["rootState"]
        3 GETTABLEKS                       R4 R4 K1 ["instanceIdsToNodes"]
        5 GETTABLE                         R3 R4 R0
        6 JUMPIFNOTEQKNIL                  R3 ; [+2]
        8 LOADB                            R5 0 +1
        9 LOADB                            R5 1
       10 FASTCALL2K                       ASSERT R5 K2 ; [+4]
       12 LOADK                            R6 K2 ["Setting field value for unknown instance ID"]
       13 GETIMPORT                        R4 K4 [assert]
       15 CALL                             R4 2 0
       16 GETUPVAL                         R4 1
       17 MOVE                             R5 R3
       18 MOVE                             R6 R1
       19 MOVE                             R7 R2
       20 CALL                             R4 3 0
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K5 ["searchRootState"]
       24 JUMPIFEQKNIL                     R4 ; [+14]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K5 ["searchRootState"]
       29 GETTABLEKS                       R5 R5 K1 ["instanceIdsToNodes"]
       31 GETTABLE                         R4 R5 R0
       32 JUMPIFEQKNIL                     R4 ; [+6]
       34 GETUPVAL                         R5 1
       35 MOVE                             R6 R4
       36 MOVE                             R7 R1
       37 MOVE                             R8 R2
       38 CALL                             R5 3 0
       39 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R0 R1
        5 MOVE                             R2 R0
        6 GETIMPORT                        R3 K4 [table.freeze]
        8 DUPTABLE                         R4 K9 [{["token"] = , ["field"], ["parameters"]}]
        9 GETUPVAL                         R5 0
       10 SETTABLEKS                       R5 R4 K7 ["field"]
       12 GETUPVAL                         R5 1
       13 SETTABLEKS                       R5 R4 K8 ["parameters"]
       15 CALL                             R3 1 -1
       16 FASTCALL                         TABLE_INSERT ; [+2]
       17 GETIMPORT                        R1 K11 [table.insert]
       19 CALL                             R1 -1 0
       20 GETIMPORT                        R1 K4 [table.freeze]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 -1
       24 RETURN                           R1 -1

PROTO_3:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["field"]
        3 GETUPVAL                         R3 0
        4 JUMPIFNOTEQ                      R2 R3 ; [+8]
        6 GETTABLEKS                       R2 R0 K1 ["parameters"]
        8 GETUPVAL                         R3 1
        9 JUMPIFEQ                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CALL                             R1 2 2
        6 JUMPIFNOTEQKNIL                  R2 ; [+8]
        8 GETUPVAL                         R3 3
        9 LOADK                            R4 K0 ["Field %s was removed before we received the token and values for it"]
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K1 ["key"]
       13 CALL                             R3 2 0
       14 RETURN                           R0 1
       15 GETIMPORT                        R3 K4 [table.clone]
       17 MOVE                             R4 R0
       18 CALL                             R3 1 1
       19 MOVE                             R0 R3
       20 GETIMPORT                        R3 K4 [table.clone]
       22 GETTABLE                         R4 R0 R2
       23 CALL                             R3 1 1
       24 GETUPVAL                         R4 4
       25 SETTABLEKS                       R4 R3 K5 ["token"]
       27 GETIMPORT                        R4 K7 [table.freeze]
       29 MOVE                             R5 R3
       30 CALL                             R4 1 1
       31 SETTABLE                         R4 R0 R2
       32 GETIMPORT                        R4 K7 [table.freeze]
       34 MOVE                             R5 R0
       35 CALL                             R4 1 -1
       36 RETURN                           R4 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["guestRpcInterface"]
        3 GETTABLEKS                       R0 R0 K1 ["createFieldAsync"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["key"]
        8 GETUPVAL                         R2 2
        9 CALL                             R0 2 2
       10 GETUPVAL                         R2 3
       11 JUMPIFNOT                        R2 ; [+8]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["guestRpcInterface"]
       15 GETTABLEKS                       R2 R2 K3 ["deleteField"]
       17 MOVE                             R3 R0
       18 CALL                             R2 1 0
       19 RETURN                           R0 0
       20 SETUPVAL                         R0 4
       21 GETUPVAL                         R2 5
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          UPVAL U7
       27 CAPTURE                          VAL R0
       28 CALL                             R2 1 0
       29 MOVE                             R2 R1
       30 LOADNIL                          R3
       31 LOADNIL                          R4
       32 FORGPREP                         R2
       33 GETUPVAL                         R8 0
       34 GETTABLEKS                       R8 R8 K4 ["rootState"]
       36 GETTABLEKS                       R8 R8 K5 ["instanceIdsToNodes"]
       38 GETTABLE                         R7 R8 R5
       39 JUMPIFNOTEQKNIL                  R7 ; [+2]
       41 LOADB                            R9 0 +1
       42 LOADB                            R9 1
       43 FASTCALL2K                       ASSERT R9 K6 ; [+4]
       45 LOADK                            R10 K6 ["Setting field value for unknown instance ID"]
       46 GETIMPORT                        R8 K8 [assert]
       48 CALL                             R8 2 0
       49 GETUPVAL                         R8 8
       50 MOVE                             R9 R7
       51 MOVE                             R10 R0
       52 MOVE                             R11 R6
       53 CALL                             R8 3 0
       54 GETUPVAL                         R8 0
       55 GETTABLEKS                       R8 R8 K9 ["searchRootState"]
       57 JUMPIFEQKNIL                     R8 ; [+14]
       59 GETUPVAL                         R9 0
       60 GETTABLEKS                       R9 R9 K9 ["searchRootState"]
       62 GETTABLEKS                       R9 R9 K5 ["instanceIdsToNodes"]
       64 GETTABLE                         R8 R9 R5
       65 JUMPIFEQKNIL                     R8 ; [+6]
       67 GETUPVAL                         R9 8
       68 MOVE                             R10 R8
       69 MOVE                             R11 R0
       70 MOVE                             R12 R6
       71 CALL                             R9 3 0
       72 FORGLOOP                         R2 2 ; [-40]
       74 GETUPVAL                         R2 0
       75 GETTABLEKS                       R2 R2 K4 ["rootState"]
       77 GETTABLEKS                       R2 R2 K10 ["queueRootChanged"]
       79 CALL                             R2 0 0
       80 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFEQKNIL                     R0 ; [+8]
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["guestRpcInterface"]
        8 GETTABLEKS                       R0 R0 K1 ["deleteField"]
       10 GETUPVAL                         R1 1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CALL                             R2 1 0
        5 LOADNIL                          R2
        6 LOADB                            R3 0
        7 GETIMPORT                        R4 K2 [task.spawn]
        9 NEWCLOSURE                       R5 P1
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          REF R3
       14 CAPTURE                          REF R2
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 CALL                             R4 1 0
       20 NEWCLOSURE                       R4 P2
       21 CAPTURE                          REF R3
       22 CAPTURE                          REF R2
       23 CAPTURE                          UPVAL U1
       24 CLOSEUPVALS                      R2
       25 RETURN                           R4 1

PROTO_8:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R0 R1
        5 GETUPVAL                         R1 0
        6 LOADB                            R2 1
        7 SETTABLE                         R2 R0 R1
        8 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["rootState"]
        3 GETTABLEKS                       R5 R5 K1 ["instanceIdsToNodes"]
        5 GETTABLE                         R4 R5 R1
        6 JUMPIFNOTEQKNIL                  R4 ; [+2]
        8 LOADB                            R6 0 +1
        9 LOADB                            R6 1
       10 FASTCALL2K                       ASSERT R6 K2 ; [+4]
       12 LOADK                            R7 K2 ["Setting field value for unknown instance ID"]
       13 GETIMPORT                        R5 K4 [assert]
       15 CALL                             R5 2 0
       16 GETUPVAL                         R5 1
       17 MOVE                             R6 R4
       18 MOVE                             R7 R0
       19 MOVE                             R8 R2
       20 CALL                             R5 3 0
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R5 R5 K5 ["searchRootState"]
       24 JUMPIFEQKNIL                     R5 ; [+14]
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K5 ["searchRootState"]
       29 GETTABLEKS                       R6 R6 K1 ["instanceIdsToNodes"]
       31 GETTABLE                         R5 R6 R1
       32 JUMPIFEQKNIL                     R5 ; [+6]
       34 GETUPVAL                         R6 1
       35 MOVE                             R7 R5
       36 MOVE                             R8 R0
       37 MOVE                             R9 R2
       38 CALL                             R6 3 0
       39 JUMPIFNOT                        R3 ; [+4]
       40 GETUPVAL                         R4 2
       41 NEWCLOSURE                       R5 P0
       42 CAPTURE                          VAL R0
       43 CALL                             R4 1 0
       44 GETUPVAL                         R4 0
       45 GETTABLEKS                       R4 R4 K0 ["rootState"]
       47 GETTABLEKS                       R4 R4 K6 ["queueRootChanged"]
       49 CALL                             R4 0 0
       50 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["rootState"]
        3 GETTABLEKS                       R2 R2 K1 ["instanceIdsToNodes"]
        5 GETTABLE                         R1 R2 R0
        6 JUMPIFNOTEQKNIL                  R1 ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 FASTCALL2K                       ASSERT R3 K2 ; [+4]
       12 LOADK                            R4 K2 ["Could not find node of instance ID being viewed"]
       13 GETIMPORT                        R2 K4 [assert]
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R3 R1 K5 ["datum"]
       18 GETTABLEKS                       R3 R3 K6 ["isGhost"]
       20 NOT                              R2 R3
       21 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U1
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_12:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R0 R1
        5 GETUPVAL                         R1 0
        6 LOADNIL                          R2
        7 LOADNIL                          R3
        8 FORGPREP                         R1
        9 LOADB                            R6 1
       10 SETTABLE                         R6 R0 R4
       11 FORGLOOP                         R1 2 ; [-3]
       13 RETURN                           R0 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R1
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          UPVAL U2
        5 CALL                             R2 2 1
        6 MOVE                             R0 R2
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K0 ["guestRpcInterface"]
       11 GETTABLEKS                       R0 R0 K1 ["viewInstancesAsync"]
       13 GETUPVAL                         R1 0
       14 CALL                             R0 1 2
       15 GETUPVAL                         R2 3
       16 GETTABLEKS                       R2 R2 K2 ["get"]
       18 CALL                             R2 0 1
       19 NEWTABLE                         R3 0 0
       21 MOVE                             R4 R2
       22 LOADNIL                          R5
       23 LOADNIL                          R6
       24 FORGPREP                         R4
       25 GETTABLEKS                       R9 R8 K3 ["token"]
       27 JUMPIFEQKNIL                     R9 ; [+5]
       29 GETTABLEKS                       R9 R8 K3 ["token"]
       31 LOADB                            R10 1
       32 SETTABLE                         R10 R3 R9
       33 FORGLOOP                         R4 2 ; [-9]
       35 GETUPVAL                         R4 2
       36 GETTABLEKS                       R4 R4 K4 ["rootState"]
       38 MOVE                             R5 R0
       39 LOADNIL                          R6
       40 LOADNIL                          R7
       41 FORGPREP                         R5
       42 GETTABLEKS                       R11 R4 K5 ["instanceIdsToNodes"]
       44 GETTABLE                         R10 R11 R8
       45 JUMPIFNOTEQKNIL                  R10 ; [+2]
       47 LOADB                            R12 0 +1
       48 LOADB                            R12 1
       49 FASTCALL2K                       ASSERT R12 K6 ; [+4]
       51 LOADK                            R13 K6 ["Server is telling us about field for instance we don't know about"]
       52 GETIMPORT                        R11 K8 [assert]
       54 CALL                             R11 2 0
       55 GETIMPORT                        R11 K11 [table.clone]
       57 GETTABLEKS                       R12 R10 K12 ["datum"]
       59 CALL                             R11 1 1
       60 SETTABLEKS                       R11 R10 K12 ["datum"]
       62 GETTABLEKS                       R11 R10 K12 ["datum"]
       64 LOADNIL                          R12
       65 SETTABLEKS                       R12 R11 K13 ["fieldValues"]
       67 MOVE                             R11 R9
       68 LOADNIL                          R12
       69 LOADNIL                          R13
       70 FORGPREP                         R11
       71 GETTABLE                         R16 R3 R14
       72 JUMPIF                           R16 ; [+5]
       73 GETUPVAL                         R16 4
       74 LOADK                            R17 K14 ["Unknown field token received, so should be one we've removed before: %s"]
       75 MOVE                             R18 R14
       76 CALL                             R16 2 0
       77 JUMP                             ; [+39]
       78 GETUPVAL                         R17 2
       79 GETTABLEKS                       R17 R17 K4 ["rootState"]
       81 GETTABLEKS                       R17 R17 K5 ["instanceIdsToNodes"]
       83 GETTABLE                         R16 R17 R8
       84 JUMPIFNOTEQKNIL                  R16 ; [+2]
       86 LOADB                            R18 0 +1
       87 LOADB                            R18 1
       88 FASTCALL2K                       ASSERT R18 K15 ; [+4]
       90 LOADK                            R19 K15 ["Setting field value for unknown instance ID"]
       91 GETIMPORT                        R17 K8 [assert]
       93 CALL                             R17 2 0
       94 GETUPVAL                         R17 5
       95 MOVE                             R18 R16
       96 MOVE                             R19 R14
       97 MOVE                             R20 R15
       98 CALL                             R17 3 0
       99 GETUPVAL                         R17 2
      100 GETTABLEKS                       R17 R17 K16 ["searchRootState"]
      102 JUMPIFEQKNIL                     R17 ; [+14]
      104 GETUPVAL                         R18 2
      105 GETTABLEKS                       R18 R18 K16 ["searchRootState"]
      107 GETTABLEKS                       R18 R18 K5 ["instanceIdsToNodes"]
      109 GETTABLE                         R17 R18 R8
      110 JUMPIFEQKNIL                     R17 ; [+6]
      112 GETUPVAL                         R18 5
      113 MOVE                             R19 R17
      114 MOVE                             R20 R14
      115 MOVE                             R21 R15
      116 CALL                             R18 3 0
      117 FORGLOOP                         R11 2 ; [-47]
      119 FORGLOOP                         R5 2 ; [-78]
      121 GETUPVAL                         R5 6
      122 NEWCLOSURE                       R6 P1
      123 CAPTURE                          VAL R1
      124 CALL                             R5 1 0
      125 GETTABLEKS                       R5 R4 K17 ["queueRootChanged"]
      127 CALL                             R5 0 0
      128 RETURN                           R0 0

PROTO_14:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          REF R0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CALL                             R1 1 0
       11 CLOSEUPVALS                      R0
       12 RETURN                           R0 0

PROTO_15:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R1
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R2 2 1
        6 MOVE                             R0 R2
        7 GETUPVAL                         R1 2
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K0 ["getFocusedRootState"]
       11 CALL                             R2 0 1
       12 JUMPIFEQ                         R1 R2 ; [+23]
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K1 ["guestRpcInterface"]
       17 GETTABLEKS                       R1 R1 K2 ["stopViewingInstances"]
       19 GETUPVAL                         R2 3
       20 LOADK                            R3 K3 ["A"]
       21 CALL                             R1 2 0
       22 MOVE                             R1 R0
       23 GETIMPORT                        R2 K6 [task.spawn]
       25 NEWCLOSURE                       R3 P1
       26 CAPTURE                          REF R1
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          UPVAL U6
       32 CAPTURE                          UPVAL U7
       33 CALL                             R2 1 0
       34 CLOSEUPVALS                      R1
       35 JUMP                             ; [+33]
       36 GETUPVAL                         R1 8
       37 MOVE                             R2 R0
       38 GETUPVAL                         R3 3
       39 CALL                             R1 2 2
       40 LENGTH                           R3 R1
       41 LOADN                            R4 0
       42 JUMPIFNOTLT                      R4 R3 ; [+14]
       44 MOVE                             R3 R1
       45 GETIMPORT                        R4 K6 [task.spawn]
       47 NEWCLOSURE                       R5 P1
       48 CAPTURE                          REF R3
       49 CAPTURE                          UPVAL U0
       50 CAPTURE                          UPVAL U1
       51 CAPTURE                          UPVAL U4
       52 CAPTURE                          UPVAL U5
       53 CAPTURE                          UPVAL U6
       54 CAPTURE                          UPVAL U7
       55 CALL                             R4 1 0
       56 CLOSEUPVALS                      R3
       57 LENGTH                           R3 R2
       58 LOADN                            R4 0
       59 JUMPIFNOTLT                      R4 R3 ; [+9]
       61 GETUPVAL                         R3 1
       62 GETTABLEKS                       R3 R3 K1 ["guestRpcInterface"]
       64 GETTABLEKS                       R3 R3 K2 ["stopViewingInstances"]
       66 MOVE                             R4 R2
       67 LOADK                            R5 K7 ["B"]
       68 CALL                             R3 2 0
       69 SETUPVAL                         R0 3
       70 GETUPVAL                         R1 1
       71 GETTABLEKS                       R1 R1 K0 ["getFocusedRootState"]
       73 CALL                             R1 0 1
       74 SETUPVAL                         R1 2
       75 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["create"]
        3 GETIMPORT                        R2 K3 [table.freeze]
        5 NEWTABLE                         R3 0 0
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 2
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K0 ["create"]
       12 GETIMPORT                        R4 K3 [table.freeze]
       14 NEWTABLE                         R5 0 0
       16 CALL                             R4 1 1
       17 CALL                             R3 1 2
       18 NEWCLOSURE                       R5 P0
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U1
       21 NEWCLOSURE                       R6 P1
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          UPVAL U1
       27 NEWCLOSURE                       R7 P2
       28 CAPTURE                          VAL R0
       29 CAPTURE                          UPVAL U1
       30 CAPTURE                          VAL R4
       31 NEWCLOSURE                       R8 P3
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          VAL R0
       34 NEWCLOSURE                       R9 P4
       35 CAPTURE                          UPVAL U4
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          VAL R4
       41 NEWTABLE                         R10 0 0
       43 GETTABLEKS                       R11 R0 K4 ["getFocusedRootState"]
       45 CALL                             R11 0 1
       46 NEWCLOSURE                       R12 P5
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          VAL R0
       49 CAPTURE                          REF R11
       50 CAPTURE                          REF R10
       51 CAPTURE                          VAL R1
       52 CAPTURE                          UPVAL U3
       53 CAPTURE                          UPVAL U1
       54 CAPTURE                          VAL R4
       55 CAPTURE                          UPVAL U5
       56 GETUPVAL                         R13 6
       57 LOADNIL                          R14
       58 LOADNIL                          R15
       59 FORGPREP                         R13
       60 JUMPIFNOTEQKNIL                  R17 ; [+2]
       62 LOADB                            R19 0 +1
       63 LOADB                            R19 1
       64 FASTCALL2K                       ASSERT R19 K5 ; [+4]
       66 LOADK                            R20 K5 ["Luau"]
       67 GETIMPORT                        R18 K7 [assert]
       69 CALL                             R18 2 0
       70 GETTABLEKS                       R18 R17 K8 ["permanent"]
       72 JUMPIFNOT                        R18 ; [+4]
       73 MOVE                             R18 R6
       74 MOVE                             R19 R17
       75 LOADNIL                          R20
       76 CALL                             R18 2 0
       77 FORGLOOP                         R13 2 ; [-18]
       79 DUPTABLE                         R13 K14 [{"addField", "requestedFieldsObservable", "seenFieldsObservable", "updateFieldValue", "setViewingInstances"}]
       80 SETTABLEKS                       R6 R13 K9 ["addField"]
       82 SETTABLEKS                       R1 R13 K10 ["requestedFieldsObservable"]
       84 SETTABLEKS                       R3 R13 K11 ["seenFieldsObservable"]
       86 SETTABLEKS                       R7 R13 K12 ["updateFieldValue"]
       88 SETTABLEKS                       R12 R13 K13 ["setViewingInstances"]
       90 CLOSEUPVALS                      R10
       91 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Fields"]
       11 GETTABLEKS                       R2 R2 K7 ["AllFields"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Fields"]
       18 GETTABLEKS                       R3 R3 K8 ["FieldTypes"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Util"]
       25 GETTABLEKS                       R4 R4 K10 ["Observable"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["RpcTypes"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K9 ["Util"]
       37 GETTABLEKS                       R6 R6 K12 ["createDebugLogger"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K13 ["Networking"]
       44 GETTABLEKS                       R7 R7 K14 ["createSession"]
       46 GETTABLEKS                       R7 R7 K15 ["createSessionTypes"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K9 ["Util"]
       53 GETTABLEKS                       R8 R8 K16 ["diffArray"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K9 ["Util"]
       60 GETTABLEKS                       R9 R9 K17 ["filterList"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K9 ["Util"]
       67 GETTABLEKS                       R10 R10 K18 ["find"]
       69 CALL                             R9 1 1
       70 MOVE                             R10 R5
       71 LOADK                            R11 K19 ["createSessionFields"]
       72 CALL                             R10 1 1
       73 DUPCLOSURE                       R11 K20 [PROTO_0]
       74 DUPCLOSURE                       R12 K21 [PROTO_16]
       75 CAPTURE                          VAL R3
       76 CAPTURE                          VAL R11
       77 CAPTURE                          VAL R9
       78 CAPTURE                          VAL R10
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R7
       81 CAPTURE                          VAL R1
       82 RETURN                           R12 1
