PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R1 K2 [table.pack]
        3 GETUPVAL                         R2 1
        4 CALL                             R2 0 -1
        5 CALL                             R1 -1 1
        6 SETTABLEKS                       R1 R0 K3 ["current"]
        8 LOADNIL                          R0
        9 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["createElement"]
        4 GETUPVAL                         R3 2
        5 CALL                             R2 1 -1
        6 NAMECALL                         R0 R0 K1 ["render"]
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 FASTCALL1                        TABLE_UNPACK R1 ; [+2]
        4 GETIMPORT                        R0 K3 [table.unpack]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["unmount"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createRef"]
        3 CALL                             R1 0 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R0
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["createRoot"]
       10 GETIMPORT                        R4 K4 [Instance.new]
       12 LOADK                            R5 K5 ["Folder"]
       13 CALL                             R4 1 -1
       14 CALL                             R3 -1 1
       15 GETUPVAL                         R4 2
       16 NEWCLOSURE                       R5 P1
       17 CAPTURE                          VAL R3
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R2
       20 CALL                             R4 1 0
       21 NEWCLOSURE                       R4 P2
       22 CAPTURE                          VAL R1
       23 NEWCLOSURE                       R5 P3
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          VAL R3
       26 RETURN                           R4 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Dev"]
       18 GETTABLEKS                       R4 R4 K9 ["ReactRoblox"]
       20 CALL                             R3 1 1
       21 GETTABLEKS                       R4 R3 K10 ["act"]
       23 DUPCLOSURE                       R5 K11 [PROTO_5]
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R4
       27 RETURN                           R5 1
