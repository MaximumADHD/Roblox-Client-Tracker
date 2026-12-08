PROTO_0:
        0 NEWTABLE                         R3 2 0
        2 GETTABLEKS                       R4 R0 K0 ["TrimStart"]
        4 GETTABLEKS                       R5 R0 K1 ["TrimEnd"]
        6 FASTCALL1                        TYPEOF R5 ; [+3]
        7 MOVE                             R7 R5
        8 GETIMPORT                        R6 K3 [typeof]
       10 CALL                             R6 1 1
       11 JUMPIFNOTEQKS                    R6 K4 ["number"] ; [+7]
       13 JUMPIFLT                         R2 R5 ; [+3]
       15 JUMPIFNOTEQ                      R5 R1 ; [+3]
       17 SETTABLEKS                       R2 R3 K1 ["TrimEnd"]
       19 FASTCALL1                        TYPEOF R4 ; [+3]
       20 MOVE                             R7 R4
       21 GETIMPORT                        R6 K3 [typeof]
       23 CALL                             R6 1 1
       24 JUMPIFNOTEQKS                    R6 K4 ["number"] ; [+6]
       26 JUMPIFNOTLE                      R2 R4 ; [+4]
       28 LOADN                            R6 0
       29 SETTABLEKS                       R6 R3 K0 ["TrimStart"]
       31 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeGraphing"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 RETURN                           R2 1
