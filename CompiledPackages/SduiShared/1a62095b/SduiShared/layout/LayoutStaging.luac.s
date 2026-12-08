PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+2]
        7 RETURN                           R0 1
        8 NEWTABLE                         R1 0 0
       10 MOVE                             R2 R0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETUPVAL                         R7 0
       15 MOVE                             R8 R6
       16 CALL                             R7 1 1
       17 SETTABLE                         R7 R1 R5
       18 FORGLOOP                         R2 2 ; [-5]
       20 RETURN                           R1 1

PROTO_1:
        0 GETTABLE                         R4 R3 R1
        1 JUMPIFNOTEQKNIL                  R4 ; [+2]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R6 R4 K0 ["group"]
        6 GETTABLE                         R5 R0 R6
        7 FASTCALL1                        TYPE R5 ; [+3]
        8 MOVE                             R7 R5
        9 GETIMPORT                        R6 K2 [type]
       11 CALL                             R6 1 1
       12 JUMPIFEQKS                       R6 K3 ["table"] ; [+2]
       14 RETURN                           R0 0
       15 GETTABLEKS                       R6 R4 K4 ["key"]
       17 SETTABLE                         R2 R5 R6
       18 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 CALL                             R5 1 1
        3 JUMPIFEQKNIL                     R2 ; [+4]
        5 LENGTH                           R6 R2
        6 JUMPIFNOTEQKN                    R6 K0 [0] ; [+2]
        8 RETURN                           R5 1
        9 NEWTABLE                         R6 0 1
       11 DUPTABLE                         R7 K3 [{["id"], ["depth"] = 0}]
       12 SETTABLEKS                       R1 R7 K1 ["id"]
       14 SETLIST                          R6 R7 1 [1]
       16 LENGTH                           R7 R6
       17 LOADN                            R8 0
       18 JUMPIFNOTLT                      R8 R7 ; [+94]
       20 GETIMPORT                        R8 K6 [table.remove]
       22 MOVE                             R9 R6
       23 LOADN                            R10 1
       24 CALL                             R8 2 -1
       25 FASTCALL                         ASSERT ; [+2]
       26 GETIMPORT                        R7 K8 [assert]
       28 CALL                             R7 -1 1
       29 GETTABLEKS                       R8 R7 K2 ["depth"]
       31 LOADN                            R9 8
       32 JUMPIFLE                         R9 R8 ; [+79]
       34 MOVE                             R8 R2
       35 LOADNIL                          R9
       36 LOADNIL                          R10
       37 FORGPREP                         R8
       38 FASTCALL1                        TYPE R12 ; [+3]
       39 MOVE                             R14 R12
       40 GETIMPORT                        R13 K10 [type]
       42 CALL                             R13 1 1
       43 JUMPIFNOTEQKS                    R13 K4 ["table"] ; [+66]
       45 GETTABLEKS                       R13 R12 K11 ["on"]
       47 GETTABLEKS                       R14 R7 K1 ["id"]
       49 JUMPIFNOTEQ                      R13 R14 ; [+60]
       51 DUPTABLE                         R13 K13 [{"data"}]
       52 SETTABLEKS                       R5 R13 K12 ["data"]
       54 MOVE                             R14 R4
       55 GETTABLEKS                       R15 R12 K14 ["when"]
       57 MOVE                             R16 R13
       58 CALL                             R14 2 1
       59 JUMPIFNOTEQKB                    R14 TRUE ; [+50]
       61 GETTABLEKS                       R15 R12 K15 ["set"]
       63 FASTCALL1                        TYPE R15 ; [+2]
       64 GETIMPORT                        R14 K10 [type]
       66 CALL                             R14 1 1
       67 JUMPIFNOTEQKS                    R14 K16 ["string"] ; [+42]
       69 GETTABLEKS                       R14 R12 K15 ["set"]
       71 MOVE                             R15 R4
       72 GETTABLEKS                       R16 R12 K17 ["to"]
       74 MOVE                             R17 R13
       75 CALL                             R15 2 1
       76 GETTABLE                         R16 R3 R14
       77 JUMPIFNOTEQKNIL                  R16 ; [+2]
       79 JUMP                             ; [+14]
       80 GETTABLEKS                       R18 R16 K18 ["group"]
       82 GETTABLE                         R17 R5 R18
       83 FASTCALL1                        TYPE R17 ; [+3]
       84 MOVE                             R19 R17
       85 GETIMPORT                        R18 K10 [type]
       87 CALL                             R18 1 1
       88 JUMPIFEQKS                       R18 K4 ["table"] ; [+2]
       90 JUMP                             ; [+3]
       91 GETTABLEKS                       R18 R16 K19 ["key"]
       93 SETTABLE                         R15 R17 R18
       94 DUPTABLE                         R16 K20 [{"id", "depth"}]
       95 GETTABLEKS                       R17 R12 K15 ["set"]
       97 SETTABLEKS                       R17 R16 K1 ["id"]
       99 GETTABLEKS                       R18 R7 K2 ["depth"]
      101 ADDK                             R17 R18 K21 [1]
      102 SETTABLEKS                       R17 R16 K2 ["depth"]
      104 FASTCALL2                        TABLE_INSERT R6 R16 ; [+4]
      106 MOVE                             R15 R6
      107 GETIMPORT                        R14 K23 [table.insert]
      109 CALL                             R14 2 0
      110 FORGLOOP                         R8 2 ; [-73]
      112 JUMPBACK                         ; [-97]
      113 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 4 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 CAPTURE                          VAL R1
        5 DUPCLOSURE                       R2 K1 [PROTO_1]
        6 DUPCLOSURE                       R3 K2 [PROTO_2]
        7 CAPTURE                          VAL R1
        8 SETTABLEKS                       R3 R0 K3 ["applyEffects"]
       10 LOADN                            R3 8
       11 SETTABLEKS                       R3 R0 K4 ["MAX_DEPTH"]
       13 SETTABLEKS                       R2 R0 K5 ["routeWrite"]
       15 RETURN                           R0 1
