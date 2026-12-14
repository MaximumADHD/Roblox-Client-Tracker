PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CubeCornerOn"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+3]
        5 LOADN                            R1 40
        6 RETURN                           R1 1
        7 LOADN                            R1 70
        8 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CubeCornerOn"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+3]
        5 LOADK                            R1 K1 [1.9238044001630872]
        6 RETURN                           R1 1
        7 LOADN                            R1 1
        8 RETURN                           R1 1

PROTO_2:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 GETTABLEKS                       R3 R0 K0 ["Magnitude"]
        4 GETUPVAL                         R7 0
        5 GETTABLEKS                       R7 R7 K2 ["CubeCornerOn"]
        7 JUMPIFNOTEQ                      R1 R7 ; [+3]
        9 LOADK                            R6 K3 [1.9238044001630872]
       10 JUMP                             ; [+1]
       11 LOADN                            R6 1
       12 MUL                              R5 R3 R6
       13 MULK                             R4 R5 K1 [0.8]
       14 GETIMPORT                        R5 K6 [CFrame.new]
       16 LOADK                            R7 K7 [{0, 0, 0}]
       17 LOADK                            R9 K8 [{0, 0, -1}]
       18 GETTABLEKS                       R9 R9 K9 ["Unit"]
       20 MUL                              R8 R4 R9
       21 ADD                              R6 R7 R8
       22 LOADK                            R7 K7 [{0, 0, 0}]
       23 CALL                             R5 2 1
       24 DUPTABLE                         R6 K12 [{"cframe", "fieldOfView"}]
       25 SETTABLEKS                       R5 R6 K10 ["cframe"]
       27 GETUPVAL                         R8 0
       28 GETTABLEKS                       R8 R8 K2 ["CubeCornerOn"]
       30 JUMPIFNOTEQ                      R1 R8 ; [+3]
       32 LOADN                            R7 40
       33 JUMP                             ; [+1]
       34 LOADN                            R7 70
       35 SETTABLEKS                       R7 R6 K11 ["fieldOfView"]
       37 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K4 ["Parent"]
        9 GETTABLEKS                       R1 R1 K5 ["Enums"]
       11 CALL                             R0 1 1
       12 GETIMPORT                        R1 K1 [require]
       14 GETIMPORT                        R2 K3 [script]
       16 GETTABLEKS                       R2 R2 K4 ["Parent"]
       18 GETTABLEKS                       R2 R2 K4 ["Parent"]
       20 GETTABLEKS                       R2 R2 K6 ["Types"]
       22 CALL                             R1 1 1
       23 GETTABLEKS                       R2 R0 K7 ["MaterialPreviewGeometryType"]
       25 DUPCLOSURE                       R3 K8 [PROTO_0]
       26 CAPTURE                          VAL R2
       27 DUPCLOSURE                       R4 K9 [PROTO_1]
       28 CAPTURE                          VAL R2
       29 DUPCLOSURE                       R5 K10 [PROTO_2]
       30 CAPTURE                          VAL R2
       31 DUPTABLE                         R6 K16 [{["frameCamera"], ["DEFAULT_FIELD_OF_VIEW"] = 70, ["CUBE_CORNER_ON_FIELD_OF_VIEW"] = 40}]
       32 SETTABLEKS                       R5 R6 K11 ["frameCamera"]
       34 RETURN                           R6 1
