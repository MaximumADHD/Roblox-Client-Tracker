PROTO_0:
        0 DUPTABLE                         R1 K3 [{"x", "y", "z"}]
        1 GETTABLEKS                       R2 R0 K4 ["X"]
        3 SETTABLEKS                       R2 R1 K0 ["x"]
        5 GETTABLEKS                       R2 R0 K5 ["Y"]
        7 SETTABLEKS                       R2 R1 K1 ["y"]
        9 GETTABLEKS                       R2 R0 K6 ["Z"]
       11 SETTABLEKS                       R2 R1 K2 ["z"]
       13 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["camera"]
        2 DUPTABLE                         R2 K2 [{"viewportSize", "camera"}]
        3 GETIMPORT                        R3 K5 [Vector2.new]
        5 GETTABLEKS                       R4 R0 K6 ["viewport"]
        7 GETTABLEKS                       R4 R4 K7 ["x"]
        9 GETTABLEKS                       R5 R0 K6 ["viewport"]
       11 GETTABLEKS                       R5 R5 K8 ["y"]
       13 CALL                             R3 2 1
       14 SETTABLEKS                       R3 R2 K1 ["viewportSize"]
       16 JUMPIFNOT                        R1 ; [+24]
       17 DUPTABLE                         R3 K12 [{"transform", "fieldOfView", "fieldOfViewMode"}]
       18 GETIMPORT                        R4 K14 [CFrame.new]
       20 GETTABLEKS                       R6 R1 K9 ["transform"]
       22 FASTCALL1                        TABLE_UNPACK R6 ; [+2]
       23 GETIMPORT                        R5 K17 [table.unpack]
       25 CALL                             R5 1 -1
       26 CALL                             R4 -1 1
       27 SETTABLEKS                       R4 R3 K9 ["transform"]
       29 GETTABLEKS                       R4 R1 K10 ["fieldOfView"]
       31 SETTABLEKS                       R4 R3 K10 ["fieldOfView"]
       33 GETIMPORT                        R5 K20 [Enum.FieldOfViewMode]
       35 GETTABLEKS                       R6 R1 K11 ["fieldOfViewMode"]
       37 GETTABLE                         R4 R5 R6
       38 SETTABLEKS                       R4 R3 K11 ["fieldOfViewMode"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R3
       42 SETTABLEKS                       R3 R2 K0 ["camera"]
       44 RETURN                           R2 1

PROTO_2:
        0 MOVE                             R5 R1
        1 NAMECALL                         R3 R0 K0 ["GetAttribute"]
        3 CALL                             R3 2 1
        4 FASTCALL1                        TYPEOF R3 ; [+3]
        5 MOVE                             R7 R3
        6 GETIMPORT                        R6 K2 [typeof]
        8 CALL                             R6 1 1
        9 JUMPIFEQ                         R6 R2 ; [+2]
       11 LOADB                            R5 0 +1
       12 LOADB                            R5 1
       13 LOADK                            R6 K3 ["%* needs a %* %* attribute"]
       14 GETTABLEKS                       R8 R0 K4 ["Name"]
       16 MOVE                             R9 R2
       17 MOVE                             R10 R1
       18 NAMECALL                         R6 R6 K5 ["format"]
       20 CALL                             R6 4 1
       21 FASTCALL2                        ASSERT R5 R6 ; [+3]
       23 GETIMPORT                        R4 K7 [assert]
       25 CALL                             R4 2 0
       26 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R6 R1
        2 NAMECALL                         R4 R0 K0 ["GetAttribute"]
        4 CALL                             R4 2 1
        5 FASTCALL1                        TYPEOF R4 ; [+3]
        6 MOVE                             R8 R4
        7 GETIMPORT                        R7 K2 [typeof]
        9 CALL                             R7 1 1
       10 JUMPIFEQKS                       R7 K3 ["string"] ; [+2]
       12 LOADB                            R6 0 +1
       13 LOADB                            R6 1
       14 LOADK                            R7 K4 ["%* needs a string %* attribute"]
       15 GETTABLEKS                       R9 R0 K5 ["Name"]
       17 MOVE                             R10 R1
       18 NAMECALL                         R7 R7 K6 ["format"]
       20 CALL                             R7 3 1
       21 FASTCALL2                        ASSERT R6 R7 ; [+3]
       23 GETIMPORT                        R5 K8 [assert]
       25 CALL                             R5 2 0
       26 NAMECALL                         R2 R2 K9 ["JSONDecode"]
       28 CALL                             R2 2 -1
       29 RETURN                           R2 -1

PROTO_4:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["FindFirstChild"]
        3 CALL                             R2 2 1
        4 MOVE                             R4 R2
        5 JUMPIFNOT                        R4 ; [+4]
        6 LOADK                            R6 K1 ["ObjectValue"]
        7 NAMECALL                         R4 R2 K2 ["IsA"]
        9 CALL                             R4 2 1
       10 LOADK                            R5 K3 ["%* needs a %* ObjectValue"]
       11 GETTABLEKS                       R7 R0 K4 ["Name"]
       13 MOVE                             R8 R1
       14 NAMECALL                         R5 R5 K5 ["format"]
       16 CALL                             R5 3 1
       17 FASTCALL2                        ASSERT R4 R5 ; [+3]
       19 GETIMPORT                        R3 K7 [assert]
       21 CALL                             R3 2 0
       22 RETURN                           R2 1

PROTO_5:
        0 JUMPIFNOT                        R0 ; [+29]
        1 LOADK                            R4 K0 ["playtestMatchedBy"]
        2 GETTABLEKS                       R5 R0 K1 ["by"]
        4 NAMECALL                         R2 R1 K2 ["SetAttribute"]
        6 CALL                             R2 3 0
        7 LOADK                            R4 K3 ["playtestMatchInPlace"]
        8 GETTABLEKS                       R5 R0 K4 ["inPlace"]
       10 NAMECALL                         R2 R1 K2 ["SetAttribute"]
       12 CALL                             R2 3 0
       13 GETTABLEKS                       R2 R0 K5 ["worldPosition"]
       15 JUMPIFNOT                        R2 ; [+14]
       16 LOADK                            R5 K6 ["playtestMatchWorldPosition"]
       17 GETTABLEKS                       R7 R2 K7 ["x"]
       19 GETTABLEKS                       R8 R2 K8 ["y"]
       21 GETTABLEKS                       R9 R2 K9 ["z"]
       23 FASTCALL                         VECTOR ; [+2]
       24 GETIMPORT                        R6 K12 [Vector3.new]
       26 CALL                             R6 3 1
       27 NAMECALL                         R3 R1 K2 ["SetAttribute"]
       29 CALL                             R3 3 0
       30 RETURN                           R0 0

PROTO_6:
        0 LOADK                            R3 K0 ["playtestMatchedBy"]
        1 NAMECALL                         R1 R0 K1 ["GetAttribute"]
        3 CALL                             R1 2 1
        4 JUMPIFNOTEQKNIL                  R1 ; [+3]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 LOADK                            R4 K2 ["playtestMatchWorldPosition"]
        9 NAMECALL                         R2 R0 K1 ["GetAttribute"]
       11 CALL                             R2 2 1
       12 DUPTABLE                         R3 K6 [{"by", "inPlace", "worldPosition"}]
       13 SETTABLEKS                       R1 R3 K3 ["by"]
       15 LOADK                            R6 K7 ["playtestMatchInPlace"]
       16 NAMECALL                         R4 R0 K1 ["GetAttribute"]
       18 CALL                             R4 2 1
       19 SETTABLEKS                       R4 R3 K4 ["inPlace"]
       21 FASTCALL1                        TYPEOF R2 ; [+3]
       22 MOVE                             R6 R2
       23 GETIMPORT                        R5 K9 [typeof]
       25 CALL                             R5 1 1
       26 JUMPIFNOTEQKS                    R5 K10 ["Vector3"] ; [+15]
       28 DUPTABLE                         R4 K14 [{"x", "y", "z"}]
       29 GETTABLEKS                       R5 R2 K15 ["X"]
       31 SETTABLEKS                       R5 R4 K11 ["x"]
       33 GETTABLEKS                       R5 R2 K16 ["Y"]
       35 SETTABLEKS                       R5 R4 K12 ["y"]
       37 GETTABLEKS                       R5 R2 K17 ["Z"]
       39 SETTABLEKS                       R5 R4 K13 ["z"]
       41 JUMP                             ; [+1]
       42 LOADNIL                          R4
       43 SETTABLEKS                       R4 R3 K5 ["worldPosition"]
       45 RETURN                           R3 1

PROTO_7:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["ObjectValue"]
        3 CALL                             R3 1 1
        4 SETTABLEKS                       R0 R3 K4 ["Name"]
        6 GETTABLEKS                       R4 R1 K5 ["target"]
        8 SETTABLEKS                       R4 R3 K6 ["Value"]
       10 LOADK                            R6 K7 ["name"]
       11 GETTABLEKS                       R7 R1 K7 ["name"]
       13 NAMECALL                         R4 R3 K8 ["SetAttribute"]
       15 CALL                             R4 3 0
       16 LOADK                            R6 K9 ["className"]
       17 GETTABLEKS                       R7 R1 K9 ["className"]
       19 NAMECALL                         R4 R3 K8 ["SetAttribute"]
       21 CALL                             R4 3 0
       22 LOADK                            R6 K10 ["path"]
       23 GETTABLEKS                       R7 R1 K10 ["path"]
       25 NAMECALL                         R4 R3 K8 ["SetAttribute"]
       27 CALL                             R4 3 0
       28 GETTABLEKS                       R4 R1 K11 ["playtestMatch"]
       30 JUMPIFNOT                        R4 ; [+29]
       31 LOADK                            R7 K12 ["playtestMatchedBy"]
       32 GETTABLEKS                       R8 R4 K13 ["by"]
       34 NAMECALL                         R5 R3 K8 ["SetAttribute"]
       36 CALL                             R5 3 0
       37 LOADK                            R7 K14 ["playtestMatchInPlace"]
       38 GETTABLEKS                       R8 R4 K15 ["inPlace"]
       40 NAMECALL                         R5 R3 K8 ["SetAttribute"]
       42 CALL                             R5 3 0
       43 GETTABLEKS                       R5 R4 K16 ["worldPosition"]
       45 JUMPIFNOT                        R5 ; [+14]
       46 LOADK                            R8 K17 ["playtestMatchWorldPosition"]
       47 GETTABLEKS                       R10 R5 K18 ["x"]
       49 GETTABLEKS                       R11 R5 K19 ["y"]
       51 GETTABLEKS                       R12 R5 K20 ["z"]
       53 FASTCALL                         VECTOR ; [+2]
       54 GETIMPORT                        R9 K22 [Vector3.new]
       56 CALL                             R9 3 1
       57 NAMECALL                         R6 R3 K8 ["SetAttribute"]
       59 CALL                             R6 3 0
       60 SETTABLEKS                       R2 R3 K23 ["Parent"]
       62 RETURN                           R0 0

PROTO_8:
        0 DUPTABLE                         R1 K5 [{"target", "name", "className", "path", "playtestMatch"}]
        1 GETTABLEKS                       R2 R0 K6 ["Value"]
        3 SETTABLEKS                       R2 R1 K0 ["target"]
        5 LOADK                            R4 K1 ["name"]
        6 NAMECALL                         R2 R0 K7 ["GetAttribute"]
        8 CALL                             R2 2 1
        9 FASTCALL1                        TYPEOF R2 ; [+3]
       10 MOVE                             R6 R2
       11 GETIMPORT                        R5 K9 [typeof]
       13 CALL                             R5 1 1
       14 JUMPIFEQKS                       R5 K10 ["string"] ; [+2]
       16 LOADB                            R4 0 +1
       17 LOADB                            R4 1
       18 LOADK                            R5 K11 ["%* needs a string name attribute"]
       19 GETTABLEKS                       R7 R0 K12 ["Name"]
       21 NAMECALL                         R5 R5 K13 ["format"]
       23 CALL                             R5 2 1
       24 FASTCALL2                        ASSERT R4 R5 ; [+3]
       26 GETIMPORT                        R3 K15 [assert]
       28 CALL                             R3 2 0
       29 SETTABLEKS                       R2 R1 K1 ["name"]
       31 LOADK                            R4 K2 ["className"]
       32 NAMECALL                         R2 R0 K7 ["GetAttribute"]
       34 CALL                             R2 2 1
       35 FASTCALL1                        TYPEOF R2 ; [+3]
       36 MOVE                             R6 R2
       37 GETIMPORT                        R5 K9 [typeof]
       39 CALL                             R5 1 1
       40 JUMPIFEQKS                       R5 K10 ["string"] ; [+2]
       42 LOADB                            R4 0 +1
       43 LOADB                            R4 1
       44 LOADK                            R5 K16 ["%* needs a string className attribute"]
       45 GETTABLEKS                       R7 R0 K12 ["Name"]
       47 NAMECALL                         R5 R5 K13 ["format"]
       49 CALL                             R5 2 1
       50 FASTCALL2                        ASSERT R4 R5 ; [+3]
       52 GETIMPORT                        R3 K15 [assert]
       54 CALL                             R3 2 0
       55 SETTABLEKS                       R2 R1 K2 ["className"]
       57 LOADK                            R4 K3 ["path"]
       58 NAMECALL                         R2 R0 K7 ["GetAttribute"]
       60 CALL                             R2 2 1
       61 FASTCALL1                        TYPEOF R2 ; [+3]
       62 MOVE                             R6 R2
       63 GETIMPORT                        R5 K9 [typeof]
       65 CALL                             R5 1 1
       66 JUMPIFEQKS                       R5 K10 ["string"] ; [+2]
       68 LOADB                            R4 0 +1
       69 LOADB                            R4 1
       70 LOADK                            R5 K17 ["%* needs a string path attribute"]
       71 GETTABLEKS                       R7 R0 K12 ["Name"]
       73 NAMECALL                         R5 R5 K13 ["format"]
       75 CALL                             R5 2 1
       76 FASTCALL2                        ASSERT R4 R5 ; [+3]
       78 GETIMPORT                        R3 K15 [assert]
       80 CALL                             R3 2 0
       81 SETTABLEKS                       R2 R1 K3 ["path"]
       83 GETUPVAL                         R2 0
       84 MOVE                             R3 R0
       85 CALL                             R2 1 1
       86 SETTABLEKS                       R2 R1 K4 ["playtestMatch"]
       88 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Adapters"]
       17 GETTABLEKS                       R3 R3 K11 ["Persistence"]
       19 GETTABLEKS                       R3 R3 K12 ["CommonTypes"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K13 ["Viewport"]
       26 GETTABLEKS                       R4 R4 K14 ["Types"]
       28 CALL                             R3 1 1
       29 DUPCLOSURE                       R4 K15 [PROTO_0]
       30 DUPCLOSURE                       R5 K16 [PROTO_1]
       31 DUPCLOSURE                       R6 K17 [PROTO_2]
       32 DUPCLOSURE                       R7 K18 [PROTO_3]
       33 CAPTURE                          VAL R0
       34 DUPCLOSURE                       R8 K19 [PROTO_4]
       35 DUPCLOSURE                       R9 K20 [PROTO_5]
       36 DUPCLOSURE                       R10 K21 [PROTO_6]
       37 DUPCLOSURE                       R11 K22 [PROTO_7]
       38 DUPCLOSURE                       R12 K23 [PROTO_8]
       39 CAPTURE                          VAL R10
       40 DUPTABLE                         R13 K33 [{"point3", "readView", "readAttribute", "readJsonAttribute", "findReference", "writePlaytestMatch", "readPlaytestMatch", "writeTargetReference", "readTargetReference"}]
       41 SETTABLEKS                       R4 R13 K24 ["point3"]
       43 SETTABLEKS                       R5 R13 K25 ["readView"]
       45 SETTABLEKS                       R6 R13 K26 ["readAttribute"]
       47 SETTABLEKS                       R7 R13 K27 ["readJsonAttribute"]
       49 SETTABLEKS                       R8 R13 K28 ["findReference"]
       51 SETTABLEKS                       R9 R13 K29 ["writePlaytestMatch"]
       53 SETTABLEKS                       R10 R13 K30 ["readPlaytestMatch"]
       55 SETTABLEKS                       R11 R13 K31 ["writeTargetReference"]
       57 SETTABLEKS                       R12 R13 K32 ["readTargetReference"]
       59 RETURN                           R13 1
