PROTO_0:
        0 ORK                              R1 R1 K0 [""]
        1 LOADK                            R4 K1 ["[A-Za-z#?]+"]
        2 NAMECALL                         R2 R1 K2 ["find"]
        4 CALL                             R2 2 2
        5 JUMPIFNOT                        R2 ; [+50]
        6 MOVE                             R6 R2
        7 MOVE                             R7 R3
        8 NAMECALL                         R4 R1 K3 ["sub"]
       10 CALL                             R4 3 1
       11 LOADK                            R6 K4 ["%"]
       12 LOADN                            R9 1
       13 SUBK                             R10 R2 K5 [1]
       14 NAMECALL                         R7 R1 K3 ["sub"]
       16 CALL                             R7 3 1
       17 ADDK                             R10 R3 K5 [1]
       18 NAMECALL                         R8 R1 K3 ["sub"]
       20 CALL                             R8 2 1
       21 LOADK                            R9 K6 ["s"]
       22 CONCAT                           R5 R6 R9
       23 GETIMPORT                        R6 K8 [require]
       25 GETUPVAL                         R7 0
       26 GETTABLEKS                       R7 R7 K9 ["pretty"]
       28 CALL                             R6 1 1
       29 JUMPIFNOTEQKS                    R4 K10 ["#?"] ; [+9]
       31 MOVE                             R9 R6
       32 MOVE                             R10 R0
       33 DUPTABLE                         R11 K13 [{["multiline"] = True}]
       34 CALL                             R9 2 -1
       35 NAMECALL                         R7 R5 K14 ["format"]
       37 CALL                             R7 -1 -1
       38 RETURN                           R7 -1
       39 JUMPIFNOTEQKS                    R4 K15 ["?"] ; [+8]
       41 MOVE                             R9 R6
       42 MOVE                             R10 R0
       43 CALL                             R9 1 -1
       44 NAMECALL                         R7 R5 K14 ["format"]
       46 CALL                             R7 -1 -1
       47 RETURN                           R7 -1
       48 LOADK                            R8 K4 ["%"]
       49 MOVE                             R9 R1
       50 CONCAT                           R7 R8 R9
       51 MOVE                             R9 R0
       52 NAMECALL                         R7 R7 K14 ["format"]
       54 CALL                             R7 2 -1
       55 RETURN                           R7 -1
       56 LOADK                            R4 K6 ["s"]
       57 FASTCALL1                        TYPE R0 ; [+3]
       58 MOVE                             R6 R0
       59 GETIMPORT                        R5 K17 [type]
       61 CALL                             R5 1 1
       62 JUMPIFNOTEQKS                    R5 K18 ["number"] ; [+12]
       64 FASTCALL1                        MATH_MODF R0 ; [+3]
       65 MOVE                             R6 R0
       66 GETIMPORT                        R5 K21 [math.modf]
       68 CALL                             R5 1 2
       69 JUMPIFNOTEQKN                    R6 K22 [0] ; [+3]
       71 LOADK                            R7 K23 ["d"]
       72 JUMP                             ; [+1]
       73 LOADK                            R7 K24 ["f"]
       74 MOVE                             R4 R7
       75 LOADK                            R6 K4 ["%"]
       76 MOVE                             R7 R1
       77 MOVE                             R8 R4
       78 CONCAT                           R5 R6 R8
       79 FASTCALL1                        TOSTRING R0 ; [+3]
       80 MOVE                             R8 R0
       81 GETIMPORT                        R7 K26 [tostring]
       83 CALL                             R7 1 1
       84 NAMECALL                         R5 R5 K14 ["format"]
       86 CALL                             R5 2 -1
       87 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 DUPCLOSURE                       R1 K3 [PROTO_0]
        6 CAPTURE                          VAL R0
        7 RETURN                           R1 1
