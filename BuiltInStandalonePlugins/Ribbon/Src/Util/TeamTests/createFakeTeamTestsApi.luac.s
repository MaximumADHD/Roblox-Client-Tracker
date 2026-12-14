PROTO_0:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 GETUPVAL                         R2 0
        3 LOADB                            R3 1
        4 MOVE                             R4 R0
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 GETUPVAL                         R2 0
        3 LOADB                            R3 0
        4 MOVE                             R4 R0
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_2:
        0 PREPVARARGS                      1
        1 GETIMPORT                        R1 K2 [coroutine.running]
        3 CALL                             R1 0 1
        4 DUPTABLE                         R4 K6 [{"args", "resolve", "reject"}]
        5 NEWTABLE                         R5 0 0
        7 GETVARARGS                       R6 -1
        8 SETLIST                          R5 R6 -1 [1]
       10 SETTABLEKS                       R5 R4 K3 ["args"]
       12 NEWCLOSURE                       R5 P0
       13 CAPTURE                          VAL R1
       14 SETTABLEKS                       R5 R4 K4 ["resolve"]
       16 NEWCLOSURE                       R5 P1
       17 CAPTURE                          VAL R1
       18 SETTABLEKS                       R5 R4 K5 ["reject"]
       20 FASTCALL2                        TABLE_INSERT R0 R4 ; [+4]
       22 MOVE                             R3 R0
       23 GETIMPORT                        R2 K9 [table.insert]
       25 CALL                             R2 2 0
       26 GETIMPORT                        R2 K11 [coroutine.yield]
       28 CALL                             R2 0 2
       29 JUMPIF                           R2 ; [+5]
       30 GETIMPORT                        R4 K13 [error]
       32 MOVE                             R5 R3
       33 LOADN                            R6 0
       34 CALL                             R4 2 0
       35 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 SETTABLE                         R0 R2 R1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R1
        7 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 SETTABLE                         R0 R2 R1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R1
        7 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 SETTABLE                         R0 R2 R1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R1
        7 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["lists"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["joins"]
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["destroyCount"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["destroyCount"]
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["loggedJoins"]
        3 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R1 K3 [table.insert]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["loggedLists"]
        3 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R1 K3 [table.insert]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_15:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 MOVE                             R6 R5
        6 MOVE                             R7 R0
        7 CALL                             R6 1 0
        8 FORGLOOP                         R1 2 ; [-4]
       10 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 MOVE                             R6 R5
        5 MOVE                             R7 R0
        6 CALL                             R6 1 0
        7 FORGLOOP                         R1 2 ; [-4]
        9 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 MOVE                             R6 R5
        5 MOVE                             R7 R0
        6 CALL                             R6 1 0
        7 FORGLOOP                         R1 2 ; [-4]
        9 RETURN                           R0 0

PROTO_18:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 NEWTABLE                         R4 0 0
        6 LOADNIL                          R5
        7 DUPTABLE                         R6 K10 [{[1], ["joins"], ["destroyCount"] = 0, ["loggedJoins"], ["loggedLists"], ["api"], ["focus"], ["endPlace"], ["setTestMode"]}]
        8 NEWTABLE                         R7 0 0
       10 SETTABLEKS                       R7 R6 K0 ["lists"]
       12 NEWTABLE                         R7 0 0
       14 SETTABLEKS                       R7 R6 K1 ["joins"]
       16 NEWTABLE                         R7 0 0
       18 SETTABLEKS                       R7 R6 K4 ["loggedJoins"]
       20 NEWTABLE                         R7 0 0
       22 SETTABLEKS                       R7 R6 K5 ["loggedLists"]
       24 DUPTABLE                         R7 K19 [{"getFocusedPlaceSessionIdAsync", "onFocusedPlaceSessionChanged", "onPlaceSessionEnded", "onTestModeChanged", "listSessionsAsync", "joinSessionAsync", "destroy", "telemetry"}]
       25 NEWCLOSURE                       R8 P0
       26 CAPTURE                          REF R0
       27 SETTABLEKS                       R8 R7 K11 ["getFocusedPlaceSessionIdAsync"]
       29 NEWCLOSURE                       R8 P1
       30 CAPTURE                          VAL R2
       31 SETTABLEKS                       R8 R7 K12 ["onFocusedPlaceSessionChanged"]
       33 NEWCLOSURE                       R8 P2
       34 CAPTURE                          VAL R3
       35 SETTABLEKS                       R8 R7 K13 ["onPlaceSessionEnded"]
       37 NEWCLOSURE                       R8 P3
       38 CAPTURE                          VAL R4
       39 SETTABLEKS                       R8 R7 K14 ["onTestModeChanged"]
       41 NEWCLOSURE                       R8 P4
       42 CAPTURE                          UPVAL U0
       43 CAPTURE                          REF R5
       44 SETTABLEKS                       R8 R7 K15 ["listSessionsAsync"]
       46 NEWCLOSURE                       R8 P5
       47 CAPTURE                          UPVAL U0
       48 CAPTURE                          REF R5
       49 SETTABLEKS                       R8 R7 K16 ["joinSessionAsync"]
       51 NEWCLOSURE                       R8 P6
       52 CAPTURE                          REF R5
       53 SETTABLEKS                       R8 R7 K17 ["destroy"]
       55 JUMPIFNOT                        R1 ; [+13]
       56 GETTABLEKS                       R9 R1 K18 ["telemetry"]
       58 JUMPIFNOT                        R9 ; [+10]
       59 DUPTABLE                         R8 K22 [{"logJoin", "logListed"}]
       60 NEWCLOSURE                       R9 P7
       61 CAPTURE                          REF R5
       62 SETTABLEKS                       R9 R8 K20 ["logJoin"]
       64 NEWCLOSURE                       R9 P8
       65 CAPTURE                          REF R5
       66 SETTABLEKS                       R9 R8 K21 ["logListed"]
       68 JUMP                             ; [+1]
       69 LOADNIL                          R8
       70 SETTABLEKS                       R8 R7 K18 ["telemetry"]
       72 SETTABLEKS                       R7 R6 K6 ["api"]
       74 NEWCLOSURE                       R7 P9
       75 CAPTURE                          REF R0
       76 CAPTURE                          VAL R2
       77 SETTABLEKS                       R7 R6 K7 ["focus"]
       79 NEWCLOSURE                       R7 P10
       80 CAPTURE                          VAL R3
       81 SETTABLEKS                       R7 R6 K8 ["endPlace"]
       83 NEWCLOSURE                       R7 P11
       84 CAPTURE                          VAL R4
       85 SETTABLEKS                       R7 R6 K9 ["setTestMode"]
       87 MOVE                             R5 R6
       88 CLOSEUPVALS                      R0
       89 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["TeamTests"]
       15 GETTABLEKS                       R2 R2 K9 ["TeamTestsApi"]
       17 CALL                             R1 1 1
       18 DUPCLOSURE                       R2 K10 [PROTO_2]
       19 DUPCLOSURE                       R3 K11 [PROTO_18]
       20 CAPTURE                          VAL R2
       21 RETURN                           R3 1
