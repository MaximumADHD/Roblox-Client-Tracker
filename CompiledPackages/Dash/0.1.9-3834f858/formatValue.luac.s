PROTO_0:
        0 ORK                              R1 R1 K0 [""]
        1 GETUPVAL                         R2 0
        2 FASTCALL1                        TYPEOF R1 ; [+3]
        3 MOVE                             R4 R1
        4 GETIMPORT                        R3 K2 [typeof]
        6 CALL                             R3 1 1
        7 LOADK                            R4 K3 ["string"]
        8 LOADK                            R5 K4 ["Attempted to call Dash.formatValue with argument #2 of type {left:?} not {right:?}"]
        9 CALL                             R2 3 0
       10 LOADK                            R4 K5 ["[A-Za-z#?]+"]
       11 NAMECALL                         R2 R1 K6 ["find"]
       13 CALL                             R2 2 2
       14 JUMPIFNOT                        R2 ; [+50]
       15 MOVE                             R6 R2
       16 MOVE                             R7 R3
       17 NAMECALL                         R4 R1 K7 ["sub"]
       19 CALL                             R4 3 1
       20 LOADK                            R6 K8 ["%"]
       21 LOADN                            R9 1
       22 SUBK                             R10 R2 K9 [1]
       23 NAMECALL                         R7 R1 K7 ["sub"]
       25 CALL                             R7 3 1
       26 ADDK                             R10 R3 K9 [1]
       27 NAMECALL                         R8 R1 K7 ["sub"]
       29 CALL                             R8 2 1
       30 LOADK                            R9 K10 ["s"]
       31 CONCAT                           R5 R6 R9
       32 GETIMPORT                        R6 K12 [require]
       34 GETUPVAL                         R7 1
       35 GETTABLEKS                       R7 R7 K13 ["pretty"]
       37 CALL                             R6 1 1
       38 JUMPIFNOTEQKS                    R4 K14 ["#?"] ; [+9]
       40 MOVE                             R9 R6
       41 MOVE                             R10 R0
       42 DUPTABLE                         R11 K17 [{["multiline"] = True}]
       43 CALL                             R9 2 -1
       44 NAMECALL                         R7 R5 K18 ["format"]
       46 CALL                             R7 -1 -1
       47 RETURN                           R7 -1
       48 JUMPIFNOTEQKS                    R4 K19 ["?"] ; [+8]
       50 MOVE                             R9 R6
       51 MOVE                             R10 R0
       52 CALL                             R9 1 -1
       53 NAMECALL                         R7 R5 K18 ["format"]
       55 CALL                             R7 -1 -1
       56 RETURN                           R7 -1
       57 LOADK                            R8 K8 ["%"]
       58 MOVE                             R9 R1
       59 CONCAT                           R7 R8 R9
       60 MOVE                             R9 R0
       61 NAMECALL                         R7 R7 K18 ["format"]
       63 CALL                             R7 2 -1
       64 RETURN                           R7 -1
       65 LOADK                            R4 K10 ["s"]
       66 FASTCALL1                        TYPE R0 ; [+3]
       67 MOVE                             R6 R0
       68 GETIMPORT                        R5 K21 [type]
       70 CALL                             R5 1 1
       71 JUMPIFNOTEQKS                    R5 K22 ["number"] ; [+12]
       73 FASTCALL1                        MATH_MODF R0 ; [+3]
       74 MOVE                             R6 R0
       75 GETIMPORT                        R5 K25 [math.modf]
       77 CALL                             R5 1 2
       78 JUMPIFNOTEQKN                    R6 K26 [0] ; [+3]
       80 LOADK                            R7 K27 ["d"]
       81 JUMP                             ; [+1]
       82 LOADK                            R7 K28 ["f"]
       83 MOVE                             R4 R7
       84 LOADK                            R6 K8 ["%"]
       85 MOVE                             R7 R1
       86 MOVE                             R8 R4
       87 CONCAT                           R5 R6 R8
       88 FASTCALL1                        TOSTRING R0 ; [+3]
       89 MOVE                             R8 R0
       90 GETIMPORT                        R7 K30 [tostring]
       92 CALL                             R7 1 1
       93 NAMECALL                         R5 R5 K18 ["format"]
       95 CALL                             R5 2 -1
       96 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K4 [require]
        7 GETTABLEKS                       R2 R0 K5 ["assertEqual"]
        9 CALL                             R1 1 1
       10 DUPCLOSURE                       R2 K6 [PROTO_0]
       11 CAPTURE                          VAL R1
       12 CAPTURE                          VAL R0
       13 RETURN                           R2 1
