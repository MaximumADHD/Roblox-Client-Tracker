PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantExecLuauCancellation"]
        3 JUMPIF                           R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["FFlagAssistantExecLuauTimeout"]
        7 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["get"]
        3 CALL                             R3 0 1
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K1 ["FFlagAssistantExecLuauTimeout"]
        9 JUMPIFNOT                        R6 ; [+13]
       10 GETTABLEKS                       R6 R3 K2 ["tools"]
       12 GETTABLEKS                       R6 R6 K3 ["executeLuau"]
       14 GETTABLEKS                       R6 R6 K4 ["loadCode"]
       16 MOVE                             R7 R0
       17 MOVE                             R8 R1
       18 MOVE                             R9 R2
       19 CALL                             R6 3 2
       20 MOVE                             R4 R6
       21 MOVE                             R5 R7
       22 JUMP                             ; [+11]
       23 GETTABLEKS                       R6 R3 K2 ["tools"]
       25 GETTABLEKS                       R6 R6 K3 ["executeLuau"]
       27 GETTABLEKS                       R6 R6 K4 ["loadCode"]
       29 MOVE                             R7 R0
       30 MOVE                             R8 R1
       31 CALL                             R6 2 2
       32 MOVE                             R4 R6
       33 MOVE                             R5 R7
       34 GETUPVAL                         R6 2
       35 SETTABLE                         R5 R6 R4
       36 GETUPVAL                         R6 3
       37 LOADNIL                          R7
       38 SETTABLE                         R7 R6 R4
       39 GETUPVAL                         R6 4
       40 LOADNIL                          R7
       41 SETTABLE                         R7 R6 R4
       42 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+2]
        6 LOADK                            R2 K2 ["complete"]
        7 JUMP                             ; [+1]
        8 LOADK                            R2 K3 ["error"]
        9 SETUPVAL                         R2 1
       10 SETUPVAL                         R1 2
       11 GETIMPORT                        R2 K6 [coroutine.status]
       13 GETUPVAL                         R3 3
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K7 ["suspended"] ; [+5]
       17 GETIMPORT                        R2 K10 [task.spawn]
       19 GETUPVAL                         R3 3
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 FASTCALL2K                       ASSERT R1 K0 ; [+5]
        4 MOVE                             R3 R1
        5 LOADK                            R4 K0 ["Code not loaded"]
        6 GETIMPORT                        R2 K2 [assert]
        8 CALL                             R2 2 0
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantExecLuauCancellation"]
       12 JUMPIF                           R2 ; [+3]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K4 ["FFlagAssistantExecLuauTimeout"]
       16 JUMPIFNOT                        R2 ; [+15]
       17 GETUPVAL                         R2 2
       18 LOADB                            R3 1
       19 SETTABLE                         R3 R2 R0
       20 GETUPVAL                         R3 3
       21 GETTABLE                         R2 R3 R0
       22 JUMPIFNOT                        R2 ; [+9]
       23 GETUPVAL                         R2 3
       24 LOADNIL                          R3
       25 SETTABLE                         R3 R2 R0
       26 GETIMPORT                        R2 K6 [error]
       28 GETUPVAL                         R3 4
       29 GETTABLEKS                       R3 R3 K7 ["CANCELLED_MESSAGE"]
       31 CALL                             R2 1 0
       32 GETIMPORT                        R2 K10 [coroutine.running]
       34 CALL                             R2 0 1
       35 LOADNIL                          R3
       36 LOADK                            R4 K11 ["incomplete"]
       37 GETIMPORT                        R5 K13 [coroutine.create]
       39 NEWCLOSURE                       R6 P0
       40 CAPTURE                          VAL R1
       41 CAPTURE                          REF R4
       42 CAPTURE                          REF R3
       43 CAPTURE                          VAL R2
       44 CALL                             R5 1 1
       45 GETUPVAL                         R6 5
       46 NEWTABLE                         R7 0 2
       48 MOVE                             R8 R5
       49 MOVE                             R9 R2
       50 SETLIST                          R7 R8 2 [1]
       52 SETTABLE                         R7 R6 R0
       53 GETIMPORT                        R6 K16 [task.spawn]
       55 MOVE                             R7 R5
       56 CALL                             R6 1 0
       57 GETIMPORT                        R6 K18 [coroutine.status]
       59 MOVE                             R7 R5
       60 CALL                             R6 1 1
       61 JUMPIFEQKS                       R6 K19 ["dead"] ; [+4]
       63 GETIMPORT                        R6 K21 [coroutine.yield]
       65 CALL                             R6 0 0
       66 GETUPVAL                         R6 5
       67 LOADNIL                          R7
       68 SETTABLE                         R7 R6 R0
       69 JUMPIFNOTEQKS                    R4 K11 ["incomplete"] ; [+7]
       71 GETIMPORT                        R6 K6 [error]
       73 GETUPVAL                         R7 4
       74 GETTABLEKS                       R7 R7 K7 ["CANCELLED_MESSAGE"]
       76 CALL                             R6 1 0
       77 JUMPIFNOTEQKS                    R4 K5 ["error"] ; [+5]
       79 GETIMPORT                        R6 K6 [error]
       81 MOVE                             R7 R3
       82 CALL                             R6 1 0
       83 CLOSEUPVALS                      R3
       84 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tools"]
        3 GETTABLEKS                       R0 R0 K1 ["executeLuau"]
        5 GETTABLEKS                       R0 R0 K2 ["stopCode"]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 0
        9 LOADNIL                          R0
       10 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantExecLuauCancellation"]
        3 JUMPIF                           R1 ; [+3]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["FFlagAssistantExecLuauTimeout"]
        7 JUMPIFNOT                        R1 ; [+13]
        8 GETUPVAL                         R2 1
        9 GETTABLE                         R1 R2 R0
       10 JUMPIF                           R1 ; [+10]
       11 GETUPVAL                         R2 2
       12 GETTABLE                         R1 R2 R0
       13 JUMPIFNOT                        R1 ; [+7]
       14 GETUPVAL                         R2 3
       15 GETTABLE                         R1 R2 R0
       16 JUMPIF                           R1 ; [+3]
       17 GETUPVAL                         R1 4
       18 LOADB                            R2 1
       19 SETTABLE                         R2 R1 R0
       20 RETURN                           R0 0
       21 GETUPVAL                         R2 1
       22 GETTABLE                         R1 R2 R0
       23 JUMPIFNOT                        R1 ; [+20]
       24 GETUPVAL                         R3 1
       25 GETTABLE                         R2 R3 R0
       26 FASTCALL1                        TABLE_UNPACK R2 ; [+2]
       27 GETIMPORT                        R1 K4 [table.unpack]
       29 CALL                             R1 1 2
       30 GETIMPORT                        R3 K7 [coroutine.status]
       32 MOVE                             R4 R2
       33 CALL                             R3 1 1
       34 JUMPIFNOTEQKS                    R3 K8 ["suspended"] ; [+9]
       36 GETIMPORT                        R3 K11 [task.cancel]
       38 MOVE                             R4 R1
       39 CALL                             R3 1 0
       40 GETIMPORT                        R3 K13 [task.spawn]
       42 MOVE                             R4 R2
       43 CALL                             R3 1 0
       44 GETUPVAL                         R1 5
       45 GETTABLEKS                       R1 R1 K14 ["get"]
       47 CALL                             R1 0 1
       48 GETUPVAL                         R2 0
       49 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantExecLuauCancellation"]
       51 JUMPIF                           R2 ; [+3]
       52 GETUPVAL                         R2 0
       53 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantExecLuauTimeout"]
       55 JUMPIFNOT                        R2 ; [+26]
       56 NEWCLOSURE                       R3 P0
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R0
       59 FASTPCALL                        pcall 1 ; [+2]
       60 GETIMPORT                        R2 K16 [pcall]
       62 CALL                             R2 1 2
       63 JUMPIF                           R2 ; [+26]
       64 GETIMPORT                        R4 K19 [string.find]
       66 FASTCALL1                        TOSTRING R3 ; [+3]
       67 MOVE                             R6 R3
       68 GETIMPORT                        R5 K21 [tostring]
       70 CALL                             R5 1 1
       71 LOADK                            R6 K22 ["No script found with the provided ID"]
       72 LOADN                            R7 1
       73 LOADB                            R8 1
       74 CALL                             R4 4 1
       75 JUMPIF                           R4 ; [+14]
       76 GETIMPORT                        R4 K24 [error]
       78 MOVE                             R5 R3
       79 LOADN                            R6 0
       80 CALL                             R4 2 0
       81 RETURN                           R0 0
       82 GETTABLEKS                       R2 R1 K25 ["tools"]
       84 GETTABLEKS                       R2 R2 K26 ["executeLuau"]
       86 GETTABLEKS                       R2 R2 K27 ["stopCode"]
       88 MOVE                             R3 R0
       89 CALL                             R2 1 0
       90 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 NEWTABLE                         R3 0 0
       21 NEWTABLE                         R4 0 0
       23 NEWTABLE                         R5 0 0
       25 NEWTABLE                         R6 0 0
       27 DUPCLOSURE                       R7 K9 [PROTO_0]
       28 CAPTURE                          VAL R2
       29 NEWTABLE                         R8 8 0
       31 LOADK                            R9 K10 ["Script execution was cancelled"]
       32 SETTABLEKS                       R9 R8 K11 ["CANCELLED_MESSAGE"]
       34 DUPCLOSURE                       R9 K12 [PROTO_1]
       35 CAPTURE                          VAL R4
       36 SETTABLEKS                       R9 R8 K13 ["isRunning"]
       38 DUPCLOSURE                       R9 K14 [PROTO_2]
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R6
       44 SETTABLEKS                       R9 R8 K15 ["loadCode"]
       46 DUPCLOSURE                       R9 K16 [PROTO_4]
       47 CAPTURE                          VAL R3
       48 CAPTURE                          VAL R2
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R8
       52 CAPTURE                          VAL R4
       53 SETTABLEKS                       R9 R8 K17 ["runCode"]
       55 DUPCLOSURE                       R9 K18 [PROTO_6]
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R1
       62 SETTABLEKS                       R9 R8 K19 ["stopCode"]
       64 RETURN                           R8 1
