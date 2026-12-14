PROTO_0:
        0 GETIMPORT                        R2 K2 [string.match]
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 0
        4 CALL                             R2 2 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 LOADK                            R1 K0 ["^"]
        2 GETIMPORT                        R2 K3 [string.rep]
        4 LOADK                            R3 K4 ["[0-9a-f]"]
        5 LOADN                            R4 16
        6 CALL                             R2 2 1
        7 LOADK                            R3 K5 ["$"]
        8 CONCAT                           R0 R1 R3
        9 NEWTABLE                         R1 1 0
       11 DUPCLOSURE                       R2 K6 [PROTO_0]
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R2 R1 K7 ["isStudioSessionId"]
       15 RETURN                           R1 1
