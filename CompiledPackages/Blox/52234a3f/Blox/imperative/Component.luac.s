PROTO_0:
        0 PREPVARARGS                      1
        1 JUMPIFNOTEQKNIL                  R0 ; [+9]
        3 GETUPVAL                         R1 0
        4 GETIMPORT                        R2 K2 [table.clone]
        6 GETUPVAL                         R3 1
        7 CALL                             R2 1 1
        8 GETVARARGS                       R3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1
       11 MOVE                             R1 R0
       12 GETUPVAL                         R2 1
       13 LOADNIL                          R3
       14 LOADNIL                          R4
       15 FORGPREP                         R2
       16 GETTABLE                         R7 R1 R5
       17 JUMPIFNOTEQKNIL                  R7 ; [+9]
       19 JUMPIFNOTEQ                      R1 R0 ; [+6]
       21 GETIMPORT                        R7 K2 [table.clone]
       23 MOVE                             R8 R0
       24 CALL                             R7 1 1
       25 MOVE                             R1 R7
       26 SETTABLE                         R6 R1 R5
       27 FORGLOOP                         R2 2 ; [-12]
       29 GETUPVAL                         R2 0
       30 MOVE                             R3 R1
       31 GETVARARGS                       R4 -1
       32 CALL                             R2 -1 -1
       33 RETURN                           R2 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 RETURN                           R2 1

PROTO_2:
        0 PREPVARARGS                      1
        1 GETTABLEKS                       R1 R0 K0 ["mount"]
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 RETURN                           R1 -1

PROTO_3:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R2 R1 K0 ["defaults"]
        3 JUMP                             ; [+1]
        4 LOADNIL                          R2
        5 DUPTABLE                         R4 K3 [{"mount", "tier", "defaults"}]
        6 JUMPIFEQKNIL                     R2 ; [+5]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R2
       11 JUMP                             ; [+1]
       12 MOVE                             R5 R0
       13 SETTABLEKS                       R5 R4 K1 ["mount"]
       15 JUMPIFNOT                        R1 ; [+7]
       16 GETTABLEKS                       R6 R1 K2 ["tier"]
       18 JUMPIFEQKNIL                     R6 ; [+4]
       20 GETTABLEKS                       R5 R1 K2 ["tier"]
       22 JUMP                             ; [+1]
       23 LOADN                            R5 2
       24 SETTABLEKS                       R5 R4 K2 ["tier"]
       26 SETTABLEKS                       R2 R4 K0 ["defaults"]
       28 DUPTABLE                         R5 K5 [{"__call"}]
       29 DUPCLOSURE                       R6 K6 [PROTO_2]
       30 SETTABLEKS                       R6 R5 K4 ["__call"]
       32 FASTCALL2                        SETMETATABLE R4 R5 ; [+3]
       34 GETIMPORT                        R3 K8 [setmetatable]
       36 CALL                             R3 2 1
       37 GETUPVAL                         R4 0
       38 SETTABLE                         R3 R4 R0
       39 RETURN                           R3 1

PROTO_4:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+8]
        7 GETTABLEKS                       R1 R0 K3 ["mount"]
        9 JUMPIFEQKNIL                     R1 ; [+4]
       11 GETTABLEKS                       R1 R0 K3 ["mount"]
       13 RETURN                           R1 1
       14 GETUPVAL                         R2 0
       15 GETTABLE                         R1 R2 R0
       16 JUMPIFNOT                        R1 ; [+3]
       17 GETTABLEKS                       R2 R1 K3 ["mount"]
       19 RETURN                           R2 1
       20 RETURN                           R0 1

PROTO_5:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+8]
        7 GETTABLEKS                       R1 R0 K3 ["tier"]
        9 JUMPIFEQKNIL                     R1 ; [+4]
       11 GETTABLEKS                       R1 R0 K3 ["tier"]
       13 RETURN                           R1 1
       14 GETUPVAL                         R2 0
       15 GETTABLE                         R1 R2 R0
       16 JUMPIFNOT                        R1 ; [+3]
       17 GETTABLEKS                       R2 R1 K3 ["tier"]
       19 RETURN                           R2 1
       20 LOADN                            R2 2
       21 RETURN                           R2 1

PROTO_6:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["function"] ; [+5]
        7 GETUPVAL                         R2 0
        8 GETTABLE                         R1 R2 R0
        9 JUMPIFNOT                        R1 ; [+1]
       10 RETURN                           R1 1
       11 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_1]
        2 NEWTABLE                         R2 0 0
        4 DUPTABLE                         R3 K3 [{["__mode"] = "kv"}]
        5 FASTCALL2                        SETMETATABLE R2 R3 ; [+3]
        7 GETIMPORT                        R1 K5 [setmetatable]
        9 CALL                             R1 2 1
       10 DUPCLOSURE                       R2 K6 [PROTO_3]
       11 CAPTURE                          VAL R1
       12 DUPCLOSURE                       R3 K7 [PROTO_4]
       13 CAPTURE                          VAL R1
       14 DUPCLOSURE                       R4 K8 [PROTO_5]
       15 CAPTURE                          VAL R1
       16 DUPCLOSURE                       R5 K9 [PROTO_6]
       17 CAPTURE                          VAL R1
       18 DUPTABLE                         R6 K14 [{"component", "componentOf", "getComponentMount", "getComponentTier"}]
       19 SETTABLEKS                       R2 R6 K10 ["component"]
       21 SETTABLEKS                       R5 R6 K11 ["componentOf"]
       23 SETTABLEKS                       R3 R6 K12 ["getComponentMount"]
       25 SETTABLEKS                       R4 R6 K13 ["getComponentTier"]
       27 RETURN                           R6 1
