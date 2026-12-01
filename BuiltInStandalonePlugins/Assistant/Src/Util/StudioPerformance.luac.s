PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 NEWTABLE                         R0 0 0
       11 SETUPVAL                         R0 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R3 R4 K2 ["ServerMemoryTree"]
        3 GETTABLEKS                       R2 R3 K1 ["totalServerMemory"]
        5 DIVK                             R1 R2 K0 [1024]
        6 DIVK                             R0 R1 K0 [1024]
        7 FASTCALL1                        MATH_FLOOR R0 ; [+3]
        8 MOVE                             R2 R0
        9 GETIMPORT                        R1 K5 [math.floor]
       11 CALL                             R1 1 1
       12 MOVE                             R0 R1
       13 RETURN                           R0 1

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIF                           R1 ; [+1]
        7 LOADNIL                          R2
        8 GETUPVAL                         R4 0
        9 FASTCALL2K                       ASSERT R4 K2 ; [+4]
       11 LOADK                            R5 K2 ["StudioPerformance remote is not initialized."]
       12 GETIMPORT                        R3 K4 [assert]
       14 CALL                             R3 2 0
       15 GETUPVAL                         R3 0
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K5 ["Identity"]
       19 GETTABLEKS                       R5 R5 K6 ["Standalone"]
       21 MOVE                             R6 R2
       22 NAMECALL                         R3 R3 K7 ["Fire"]
       24 CALL                             R3 3 0
       25 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIF                           R1 ; [+1]
        7 LOADNIL                          R2
        8 GETUPVAL                         R4 0
        9 FASTCALL2K                       ASSERT R4 K2 ; [+4]
       11 LOADK                            R5 K2 ["StudioPerformance remote is not initialized."]
       12 GETIMPORT                        R3 K4 [assert]
       14 CALL                             R3 2 0
       15 GETUPVAL                         R3 0
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K5 ["Identity"]
       19 GETTABLEKS                       R5 R5 K6 ["Standalone"]
       21 MOVE                             R6 R2
       22 NAMECALL                         R3 R3 K7 ["Fire"]
       24 CALL                             R3 3 0
       25 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADNIL                          R0
        4 GETIMPORT                        R1 K1 [game]
        6 LOADK                            R3 K2 ["NetworkClient"]
        7 NAMECALL                         R1 R1 K3 ["FindService"]
        9 CALL                             R1 2 1
       10 JUMPIFNOT                        R1 ; [+5]
       11 LOADK                            R4 K4 ["ClientReplicator"]
       12 NAMECALL                         R2 R1 K5 ["FindFirstChildOfClass"]
       14 CALL                             R2 2 1
       15 MOVE                             R0 R2
       16 JUMPIF                           R0 ; [+1]
       17 RETURN                           R0 0
       18 GETTABLEKS                       R2 R0 K6 ["StatsReceived"]
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          UPVAL U3
       23 NAMECALL                         R2 R2 K7 ["Connect"]
       25 CALL                             R2 2 1
       26 SETUPVAL                         R2 1
       27 LOADB                            R4 1
       28 NAMECALL                         R2 R0 K8 ["RequestServerStats"]
       30 CALL                             R2 2 0
       31 LOADB                            R2 1
       32 SETUPVAL                         R2 0
       33 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 LOADB                            R0 0
        9 SETUPVAL                         R0 1
       10 RETURN                           R0 0

PROTO_6:
        0 LOADK                            R3 K0 ["ClientReplicator"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 GETUPVAL                         R1 0
        6 CALL                             R1 0 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["NetworkClient"]
        3 NAMECALL                         R0 R0 K3 ["FindService"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+15]
        7 LOADK                            R3 K4 ["ClientReplicator"]
        8 NAMECALL                         R1 R0 K5 ["FindFirstChildOfClass"]
       10 CALL                             R1 2 1
       11 JUMPIFNOT                        R1 ; [+3]
       12 GETUPVAL                         R1 0
       13 CALL                             R1 0 0
       14 RETURN                           R0 0
       15 GETTABLEKS                       R1 R0 K6 ["ChildAdded"]
       17 DUPCLOSURE                       R3 K7 [PROTO_6]
       18 CAPTURE                          UPVAL U0
       19 NAMECALL                         R1 R1 K8 ["Connect"]
       21 CALL                             R1 2 0
       22 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R2 K2 [os.time]
        2 CALL                             R2 0 1
        3 SETUPVAL                         R2 0
        4 SETUPVAL                         R1 1
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        3 LOADK                            R2 K0 ["StudioPerformance remote is not initialized."]
        4 GETIMPORT                        R0 K2 [assert]
        6 CALL                             R0 2 0
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 0
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 NAMECALL                         R2 R2 K3 ["Connect"]
       14 CALL                             R2 2 -1
       15 FASTCALL                         TABLE_INSERT ; [+2]
       16 GETIMPORT                        R0 K6 [table.insert]
       18 CALL                             R0 -1 0
       19 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 NEWTABLE                         R0 0 0
       11 SETUPVAL                         R0 0
       12 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R2 R0 K0 ["Unloading"]
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          UPVAL U0
        4 NAMECALL                         R2 R2 K1 ["Connect"]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["event"]
       10 MOVE                             R3 R1
       11 LOADK                            R4 K3 ["ResponseServerMemoryKey"]
       12 CALL                             R2 2 1
       13 SETUPVAL                         R2 1
       14 GETUPVAL                         R2 3
       15 GETTABLEKS                       R2 R2 K4 ["getDataModelType"]
       17 CALL                             R2 0 1
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R3 R3 K5 ["Types"]
       21 GETTABLEKS                       R3 R3 K6 ["Edit"]
       23 JUMPIFNOTEQ                      R2 R3 ; [+4]
       25 GETUPVAL                         R3 4
       26 CALL                             R3 0 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R3 3
       29 GETTABLEKS                       R3 R3 K5 ["Types"]
       31 GETTABLEKS                       R3 R3 K7 ["Standalone"]
       33 JUMPIFNOTEQ                      R2 R3 ; [+20]
       35 GETUPVAL                         R4 1
       36 FASTCALL2K                       ASSERT R4 K8 ; [+4]
       38 LOADK                            R5 K8 ["StudioPerformance remote is not initialized."]
       39 GETIMPORT                        R3 K10 [assert]
       41 CALL                             R3 2 0
       42 GETUPVAL                         R4 0
       43 GETUPVAL                         R5 1
       44 NEWCLOSURE                       R7 P1
       45 CAPTURE                          UPVAL U5
       46 CAPTURE                          UPVAL U6
       47 NAMECALL                         R5 R5 K1 ["Connect"]
       49 CALL                             R5 2 -1
       50 FASTCALL                         TABLE_INSERT ; [+2]
       51 GETIMPORT                        R3 K13 [table.insert]
       53 CALL                             R3 -1 0
       54 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getDataModelType"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["Types"]
        7 GETTABLEKS                       R1 R1 K2 ["Standalone"]
        9 JUMPIFEQ                         R0 R1 ; [+3]
       11 LOADNIL                          R0
       12 RETURN                           R0 1
       13 GETUPVAL                         R0 1
       14 GETTABLEKS                       R0 R0 K3 ["isEditDataModelAvailable"]
       16 CALL                             R0 0 1
       17 JUMPIF                           R0 ; [+2]
       18 LOADNIL                          R0
       19 RETURN                           R0 1
       20 GETIMPORT                        R1 K6 [os.time]
       22 CALL                             R1 0 1
       23 GETUPVAL                         R2 2
       24 SUB                              R0 R1 R2
       25 GETUPVAL                         R1 3
       26 GETTABLEKS                       R1 R1 K7 ["FIntAssistantServerMemoryStaleTimeoutSeconds"]
       28 JUMPIFNOTLE                      R1 R0 ; [+3]
       30 LOADNIL                          R0
       31 RETURN                           R0 1
       32 GETUPVAL                         R0 4
       33 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["AssistantUI"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K4 ["Packages"]
       18 GETTABLEKS                       R4 R4 K8 ["DMNetworking"]
       20 CALL                             R3 1 1
       21 GETTABLEKS                       R4 R2 K9 ["Utils"]
       23 GETTABLEKS                       R4 R4 K10 ["DataModelType"]
       25 GETIMPORT                        R5 K6 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Flags"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R0 K11 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Util"]
       38 GETTABLEKS                       R7 R7 K14 ["StudioState"]
       40 CALL                             R6 1 1
       41 GETTABLEKS                       R7 R3 K15 ["Remote"]
       43 LOADNIL                          R8
       44 LOADNIL                          R9
       45 LOADN                            R10 0
       46 NEWTABLE                         R11 0 0
       48 NEWCLOSURE                       R12 P0
       49 CAPTURE                          REF R11
       50 LOADB                            R13 0
       51 LOADNIL                          R14
       52 NEWCLOSURE                       R15 P1
       53 CAPTURE                          REF R8
       54 CAPTURE                          VAL R3
       55 NEWCLOSURE                       R16 P2
       56 CAPTURE                          REF R13
       57 CAPTURE                          REF R14
       58 CAPTURE                          REF R8
       59 CAPTURE                          VAL R3
       60 NEWCLOSURE                       R17 P3
       61 CAPTURE                          REF R14
       62 CAPTURE                          REF R13
       63 DUPCLOSURE                       R18 K16 [PROTO_7]
       64 CAPTURE                          VAL R16
       65 NEWCLOSURE                       R19 P5
       66 CAPTURE                          REF R8
       67 CAPTURE                          REF R11
       68 CAPTURE                          REF R10
       69 CAPTURE                          REF R9
       70 NEWCLOSURE                       R20 P6
       71 CAPTURE                          REF R11
       72 CAPTURE                          REF R8
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R4
       75 CAPTURE                          VAL R18
       76 CAPTURE                          REF R10
       77 CAPTURE                          REF R9
       78 NEWCLOSURE                       R21 P7
       79 CAPTURE                          VAL R4
       80 CAPTURE                          VAL R6
       81 CAPTURE                          REF R10
       82 CAPTURE                          VAL R5
       83 CAPTURE                          REF R9
       84 DUPTABLE                         R22 K19 [{"init", "getServerMemoryMB"}]
       85 SETTABLEKS                       R20 R22 K17 ["init"]
       87 SETTABLEKS                       R21 R22 K18 ["getServerMemoryMB"]
       89 CLOSEUPVALS                      R8
       90 RETURN                           R22 1
