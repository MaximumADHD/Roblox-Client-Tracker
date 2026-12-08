PROTO_0:
        0 LOADN                            R3 1
        1 LOADN                            R4 5
        2 FASTCALL3                        STRING_SUB R0 R3 R4
        4 MOVE                             R2 R0
        5 GETIMPORT                        R1 K2 [string.sub]
        7 CALL                             R1 3 1
        8 JUMPIFNOTEQKS                    R1 K3 ["user_"] ; [+9]
       10 FASTCALL2K                       STRING_SUB R0 K4 ; [+5]
       12 MOVE                             R2 R0
       13 LOADK                            R3 K4 [6]
       14 GETIMPORT                        R1 K2 [string.sub]
       16 CALL                             R1 2 1
       17 RETURN                           R1 1
       18 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 LOADN                            R5 1
        3 LOADN                            R6 5
        4 FASTCALL3                        STRING_SUB R0 R5 R6
        6 MOVE                             R4 R0
        7 GETIMPORT                        R3 K4 [string.sub]
        9 CALL                             R3 3 1
       10 JUMPIFNOTEQKS                    R3 K5 ["user_"] ; [+9]
       12 FASTCALL2K                       STRING_SUB R0 K6 ; [+5]
       14 MOVE                             R3 R0
       15 LOADK                            R4 K6 [6]
       16 GETIMPORT                        R2 K4 [string.sub]
       18 CALL                             R2 2 1
       19 JUMP                             ; [+1]
       20 MOVE                             R2 R0
       21 LOADK                            R3 K7 ["\\"]
       22 LOADK                            R4 K8 ["/"]
       23 CALL                             R1 3 1
       24 GETIMPORT                        R3 K10 [string.match]
       26 MOVE                             R4 R1
       27 LOADK                            R5 K11 ["([^/]+)$"]
       28 CALL                             R3 2 1
       29 OR                               R2 R3 R0
       30 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 DUPTABLE                         R2 K4 [{"getName", "getPath"}]
        4 SETTABLEKS                       R1 R2 K2 ["getName"]
        6 SETTABLEKS                       R0 R2 K3 ["getPath"]
        8 RETURN                           R2 1
