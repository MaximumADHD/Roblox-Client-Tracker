PROTO_0:
        0 GETIMPORT                        R1 K2 [string.format]
        2 LOADK                            R2 K3 ["%.6g"]
        3 MOVE                             R3 R0
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["Vector3"] ; [+30]
        7 LOADK                            R1 K3 ["%*, %*, %*"]
        8 GETTABLEKS                       R4 R0 K4 ["X"]
       10 GETIMPORT                        R5 K7 [string.format]
       12 LOADK                            R6 K8 ["%.6g"]
       13 MOVE                             R7 R4
       14 CALL                             R5 2 1
       15 MOVE                             R3 R5
       16 GETTABLEKS                       R5 R0 K9 ["Y"]
       18 GETIMPORT                        R6 K7 [string.format]
       20 LOADK                            R7 K8 ["%.6g"]
       21 MOVE                             R8 R5
       22 CALL                             R6 2 1
       23 MOVE                             R4 R6
       24 GETTABLEKS                       R6 R0 K10 ["Z"]
       26 GETIMPORT                        R7 K7 [string.format]
       28 LOADK                            R8 K8 ["%.6g"]
       29 MOVE                             R9 R6
       30 CALL                             R7 2 1
       31 MOVE                             R5 R7
       32 NAMECALL                         R1 R1 K6 ["format"]
       34 CALL                             R1 4 1
       35 RETURN                           R1 1
       36 FASTCALL1                        TYPEOF R0 ; [+3]
       37 MOVE                             R2 R0
       38 GETIMPORT                        R1 K1 [typeof]
       40 CALL                             R1 1 1
       41 JUMPIFNOTEQKS                    R1 K11 ["Vector2"] ; [+22]
       43 LOADK                            R1 K12 ["%*, %*"]
       44 GETTABLEKS                       R4 R0 K4 ["X"]
       46 GETIMPORT                        R5 K7 [string.format]
       48 LOADK                            R6 K8 ["%.6g"]
       49 MOVE                             R7 R4
       50 CALL                             R5 2 1
       51 MOVE                             R3 R5
       52 GETTABLEKS                       R5 R0 K9 ["Y"]
       54 GETIMPORT                        R6 K7 [string.format]
       56 LOADK                            R7 K8 ["%.6g"]
       57 MOVE                             R8 R5
       58 CALL                             R6 2 1
       59 MOVE                             R4 R6
       60 NAMECALL                         R1 R1 K6 ["format"]
       62 CALL                             R1 3 1
       63 RETURN                           R1 1
       64 LOADK                            R1 K13 [""]
       65 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [string.gmatch]
        4 MOVE                             R4 R0
        5 LOADK                            R5 K3 ["[^,%s]+"]
        6 CALL                             R3 2 3
        7 FORGPREP                         R3
        8 FASTCALL1                        TONUMBER R6 ; [+3]
        9 MOVE                             R9 R6
       10 GETIMPORT                        R8 K5 [tonumber]
       12 CALL                             R8 1 1
       13 JUMPIFNOTEQKNIL                  R8 ; [+3]
       15 LOADNIL                          R9
       16 RETURN                           R9 1
       17 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       19 MOVE                             R10 R2
       20 MOVE                             R11 R8
       21 GETIMPORT                        R9 K8 [table.insert]
       23 CALL                             R9 2 0
       24 FORGLOOP                         R3 1 ; [-17]
       26 JUMPIFNOTEQKS                    R1 K9 ["Vector3"] ; [+12]
       28 LENGTH                           R3 R2
       29 JUMPIFNOTEQKN                    R3 K10 [3] ; [+9]
       31 GETTABLEN                        R4 R2 1
       32 GETTABLEN                        R5 R2 2
       33 GETTABLEN                        R6 R2 3
       34 FASTCALL                         VECTOR ; [+2]
       35 GETIMPORT                        R3 K12 [Vector3.new]
       37 CALL                             R3 3 1
       38 RETURN                           R3 1
       39 JUMPIFNOTEQKS                    R1 K13 ["Vector2"] ; [+10]
       41 LENGTH                           R3 R2
       42 JUMPIFNOTEQKN                    R3 K14 [2] ; [+7]
       44 GETIMPORT                        R3 K15 [Vector2.new]
       46 GETTABLEN                        R4 R2 1
       47 GETTABLEN                        R5 R2 2
       48 CALL                             R3 2 -1
       49 RETURN                           R3 -1
       50 LOADNIL                          R3
       51 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 SETTABLEKS                       R2 R0 K2 ["formatVector"]
        7 DUPCLOSURE                       R2 K3 [PROTO_2]
        8 SETTABLEKS                       R2 R0 K4 ["parseVector"]
       10 RETURN                           R0 1
