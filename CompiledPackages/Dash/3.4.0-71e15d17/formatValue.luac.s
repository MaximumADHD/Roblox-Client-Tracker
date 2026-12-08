PROTO_0:
        0 ORK                              R2 R1 K0 [""]
        1 LOADK                            R5 K1 ["[A-Za-z#?]+"]
        2 NAMECALL                         R3 R2 K2 ["find"]
        4 CALL                             R3 2 2
        5 JUMPIFNOT                        R3 ; [+50]
        6 MOVE                             R7 R3
        7 MOVE                             R8 R4
        8 NAMECALL                         R5 R2 K3 ["sub"]
       10 CALL                             R5 3 1
       11 LOADK                            R7 K4 ["%"]
       12 LOADN                            R10 1
       13 SUBK                             R11 R3 K5 [1]
       14 NAMECALL                         R8 R2 K3 ["sub"]
       16 CALL                             R8 3 1
       17 ADDK                             R11 R4 K5 [1]
       18 NAMECALL                         R9 R2 K3 ["sub"]
       20 CALL                             R9 2 1
       21 LOADK                            R10 K6 ["s"]
       22 CONCAT                           R6 R7 R10
       23 GETIMPORT                        R7 K8 [require]
       25 GETUPVAL                         R8 0
       26 GETTABLEKS                       R8 R8 K9 ["pretty"]
       28 CALL                             R7 1 1
       29 JUMPIFNOTEQKS                    R5 K10 ["#?"] ; [+9]
       31 MOVE                             R10 R7
       32 MOVE                             R11 R0
       33 DUPTABLE                         R12 K13 [{["multiline"] = True}]
       34 CALL                             R10 2 -1
       35 NAMECALL                         R8 R6 K14 ["format"]
       37 CALL                             R8 -1 -1
       38 RETURN                           R8 -1
       39 JUMPIFNOTEQKS                    R5 K15 ["?"] ; [+8]
       41 MOVE                             R10 R7
       42 MOVE                             R11 R0
       43 CALL                             R10 1 -1
       44 NAMECALL                         R8 R6 K14 ["format"]
       46 CALL                             R8 -1 -1
       47 RETURN                           R8 -1
       48 LOADK                            R9 K4 ["%"]
       49 MOVE                             R10 R2
       50 CONCAT                           R8 R9 R10
       51 MOVE                             R10 R0
       52 NAMECALL                         R8 R8 K14 ["format"]
       54 CALL                             R8 2 -1
       55 RETURN                           R8 -1
       56 LOADK                            R5 K6 ["s"]
       57 FASTCALL1                        TYPE R0 ; [+3]
       58 MOVE                             R7 R0
       59 GETIMPORT                        R6 K17 [type]
       61 CALL                             R6 1 1
       62 JUMPIFNOTEQKS                    R6 K18 ["number"] ; [+12]
       64 FASTCALL1                        MATH_MODF R0 ; [+3]
       65 MOVE                             R7 R0
       66 GETIMPORT                        R6 K21 [math.modf]
       68 CALL                             R6 1 2
       69 JUMPIFNOTEQKN                    R7 K22 [0] ; [+3]
       71 LOADK                            R8 K23 ["d"]
       72 JUMP                             ; [+1]
       73 LOADK                            R8 K24 ["f"]
       74 MOVE                             R5 R8
       75 LOADK                            R7 K4 ["%"]
       76 MOVE                             R8 R2
       77 MOVE                             R9 R5
       78 CONCAT                           R6 R7 R9
       79 FASTCALL1                        TOSTRING R0 ; [+3]
       80 MOVE                             R9 R0
       81 GETIMPORT                        R8 K26 [tostring]
       83 CALL                             R8 1 1
       84 NAMECALL                         R6 R6 K14 ["format"]
       86 CALL                             R6 2 -1
       87 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 DUPCLOSURE                       R1 K3 [PROTO_0]
        6 CAPTURE                          VAL R0
        7 RETURN                           R1 1
