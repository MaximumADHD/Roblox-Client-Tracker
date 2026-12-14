PROTO_0:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R1 R2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R3 R0 K0 ["Size"]
        8 GETTABLEKS                       R4 R1 K0 ["Size"]
       10 GETIMPORT                        R5 K3 [UDim2.fromScale]
       12 LOADN                            R6 1
       13 LOADN                            R7 1
       14 CALL                             R5 2 -1
       15 CALL                             R2 -1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R4 R0 K4 ["Width"]
       19 GETTABLEKS                       R5 R1 K4 ["Width"]
       21 CALL                             R3 2 1
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R5 R0 K5 ["Height"]
       25 GETTABLEKS                       R6 R1 K5 ["Height"]
       27 CALL                             R4 2 1
       28 FASTCALL1                        TYPEOF R3 ; [+3]
       29 MOVE                             R6 R3
       30 GETIMPORT                        R5 K7 [typeof]
       32 CALL                             R5 1 1
       33 JUMPIFNOTEQKS                    R5 K8 ["number"] ; [+13]
       35 GETIMPORT                        R5 K10 [UDim2.new]
       37 GETIMPORT                        R6 K12 [UDim.new]
       39 LOADN                            R7 0
       40 MOVE                             R8 R3
       41 CALL                             R6 2 1
       42 GETTABLEKS                       R7 R2 K13 ["Y"]
       44 CALL                             R5 2 1
       45 MOVE                             R2 R5
       46 JUMP                             ; [+14]
       47 FASTCALL1                        TYPEOF R3 ; [+3]
       48 MOVE                             R6 R3
       49 GETIMPORT                        R5 K7 [typeof]
       51 CALL                             R5 1 1
       52 JUMPIFNOTEQKS                    R5 K11 ["UDim"] ; [+8]
       54 GETIMPORT                        R5 K10 [UDim2.new]
       56 MOVE                             R6 R3
       57 GETTABLEKS                       R7 R2 K13 ["Y"]
       59 CALL                             R5 2 1
       60 MOVE                             R2 R5
       61 FASTCALL1                        TYPEOF R4 ; [+3]
       62 MOVE                             R6 R4
       63 GETIMPORT                        R5 K7 [typeof]
       65 CALL                             R5 1 1
       66 JUMPIFNOTEQKS                    R5 K8 ["number"] ; [+13]
       68 GETIMPORT                        R5 K10 [UDim2.new]
       70 GETTABLEKS                       R6 R2 K14 ["X"]
       72 GETIMPORT                        R7 K12 [UDim.new]
       74 LOADN                            R8 0
       75 MOVE                             R9 R4
       76 CALL                             R7 2 -1
       77 CALL                             R5 -1 1
       78 MOVE                             R2 R5
       79 RETURN                           R2 1
       80 FASTCALL1                        TYPEOF R4 ; [+3]
       81 MOVE                             R6 R4
       82 GETIMPORT                        R5 K7 [typeof]
       84 CALL                             R5 1 1
       85 JUMPIFNOTEQKS                    R5 K11 ["UDim"] ; [+8]
       87 GETIMPORT                        R5 K10 [UDim2.new]
       89 GETTABLEKS                       R6 R2 K14 ["X"]
       91 MOVE                             R7 R4
       92 CALL                             R5 2 1
       93 MOVE                             R2 R5
       94 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Util"]
       11 GETTABLEKS                       R2 R2 K6 ["prioritize"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K7 [PROTO_0]
       15 CAPTURE                          VAL R1
       16 RETURN                           R2 1
