PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["https://create.roblox.com/docs/projects/collaboration"] ; [+4]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 JUMP                             ; [+1]
        5 MOVE                             R1 R0
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Src"]
       15 GETTABLEKS                       R2 R2 K6 ["Flags"]
       17 GETTABLEKS                       R2 R2 K7 ["getFStringTeamCreateLearnMoreLinkDest"]
       19 CALL                             R1 1 1
       20 DUPCLOSURE                       R2 K8 [PROTO_1]
       21 CAPTURE                          VAL R1
       22 RETURN                           R2 1
