PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["root"]
        3 NAMECALL                         R0 R0 K1 ["unmount"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 SETUPVAL                         R1 0
        4 MOVE                             R1 R0
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K0 ["act"]
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          VAL R5
       13 CALL                             R6 1 0
       14 GETTABLEKS                       R6 R5 K1 ["container"]
       16 NAMECALL                         R6 R6 K2 ["Destroy"]
       18 CALL                             R6 1 0
       19 FORGLOOP                         R1 2 ; [-12]
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["render"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Folder"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K4 ["createRoot"]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 1
        9 GETUPVAL                         R4 1
       10 DUPTABLE                         R5 K7 [{"root", "container"}]
       11 SETTABLEKS                       R2 R5 K5 ["root"]
       13 SETTABLEKS                       R1 R5 K6 ["container"]
       15 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       17 GETIMPORT                        R3 K10 [table.insert]
       19 CALL                             R3 2 0
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K11 ["act"]
       23 NEWCLOSURE                       R4 P0
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R0
       26 CALL                             R3 1 0
       27 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["ReactRoblox"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Dev"]
       22 GETTABLEKS                       R3 R3 K8 ["JestGlobals"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K9 ["afterEach"]
       27 NEWTABLE                         R4 0 0
       29 MOVE                             R5 R3
       30 NEWCLOSURE                       R6 P0
       31 CAPTURE                          REF R4
       32 CAPTURE                          VAL R1
       33 CALL                             R5 1 0
       34 NEWCLOSURE                       R5 P1
       35 CAPTURE                          VAL R1
       36 CAPTURE                          REF R4
       37 CLOSEUPVALS                      R4
       38 RETURN                           R5 1
