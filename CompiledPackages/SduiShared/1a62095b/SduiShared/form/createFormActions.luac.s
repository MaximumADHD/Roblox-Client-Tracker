PROTO_0:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R7 R6 K0 ["id"]
        9 JUMPIFNOTEQ                      R7 R1 ; [+2]
       11 RETURN                           R6 1
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R8 R6 K1 ["children"]
       15 MOVE                             R9 R1
       16 CALL                             R7 2 1
       17 JUMPIFEQKNIL                     R7 ; [+2]
       19 RETURN                           R7 1
       20 FORGLOOP                         R2 2 ; [-14]
       22 LOADNIL                          R2
       23 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getDocument"]
        3 JUMPIFNOT                        R3 ; [+5]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["getDocument"]
        7 CALL                             R2 0 1
        8 JUMP                             ; [+1]
        9 LOADNIL                          R2
       10 JUMPIFNOT                        R2 ; [+12]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R4 R2 K1 ["sections"]
       14 MOVE                             R5 R0
       15 CALL                             R3 2 1
       16 JUMPIF                           R3 ; [+7]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R4 R2 K2 ["footer"]
       20 MOVE                             R5 R0
       21 CALL                             R3 2 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R3
       24 JUMPIFEQKNIL                     R3 ; [+19]
       26 GETTABLEKS                       R4 R3 K3 ["type"]
       28 JUMPIFNOTEQKS                    R4 K4 ["switch"] ; [+15]
       30 GETTABLEKS                       R4 R3 K5 ["on"]
       32 JUMPIFEQKNIL                     R4 ; [+11]
       34 GETTABLEKS                       R4 R3 K6 ["off"]
       36 JUMPIFEQKNIL                     R4 ; [+7]
       38 JUMPIFNOT                        R1 ; [+3]
       39 GETTABLEKS                       R1 R3 K5 ["on"]
       41 JUMP                             ; [+2]
       42 GETTABLEKS                       R1 R3 K6 ["off"]
       44 JUMPIFEQKNIL                     R3 ; [+8]
       46 GETTABLEKS                       R5 R3 K7 ["set"]
       48 JUMPIFEQKNIL                     R5 ; [+4]
       50 GETTABLEKS                       R4 R3 K7 ["set"]
       52 JUMP                             ; [+1]
       53 MOVE                             R4 R0
       54 MOVE                             R5 R1
       55 RETURN                           R4 2

PROTO_2:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+13]
        3 LOADB                            R1 0
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["confirm"]
        7 JUMPIFEQKNIL                     R2 ; [+7]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["confirm"]
       12 MOVE                             R3 R0
       13 CALL                             R2 1 1
       14 NOT                              R1 R2
       15 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getValue"]
        3 CALL                             R0 0 1
        4 JUMPIFNOTEQKNIL                  R0 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["getDocument"]
       10 JUMPIFNOT                        R1 ; [+5]
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K1 ["getDocument"]
       14 CALL                             R0 0 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R0
       17 JUMPIFEQKNIL                     R0 ; [+6]
       19 GETTABLEKS                       R1 R0 K2 ["cannotSave"]
       21 JUMPIFNOTEQKB                    R1 TRUE ; [+2]
       23 RETURN                           R0 0
       24 JUMPIFNOT                        R0 ; [+7]
       25 GETUPVAL                         R1 1
       26 GETTABLEKS                       R1 R1 K3 ["firstConfirm"]
       28 GETTABLEKS                       R2 R0 K4 ["confirm"]
       30 CALL                             R1 1 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R1
       33 LOADB                            R2 0
       34 JUMPIFEQKNIL                     R1 ; [+13]
       36 LOADB                            R2 0
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K4 ["confirm"]
       40 JUMPIFEQKNIL                     R3 ; [+7]
       42 GETUPVAL                         R3 0
       43 GETTABLEKS                       R3 R3 K4 ["confirm"]
       45 MOVE                             R4 R1
       46 CALL                             R3 1 1
       47 NOT                              R2 R3
       48 JUMPIFNOT                        R2 ; [+1]
       49 RETURN                           R0 0
       50 GETUPVAL                         R2 1
       51 GETTABLEKS                       R2 R2 K5 ["expectsPass"]
       53 JUMPIFNOT                        R0 ; [+3]
       54 GETTABLEKS                       R3 R0 K6 ["validate"]
       56 JUMP                             ; [+1]
       57 LOADNIL                          R3
       58 CALL                             R2 1 1
       59 JUMPIF                           R2 ; [+1]
       60 RETURN                           R0 0
       61 GETUPVAL                         R2 0
       62 GETTABLEKS                       R2 R2 K7 ["save"]
       64 CALL                             R2 0 0
       65 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["revert"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["onCancel"]
        7 JUMPIFEQKNIL                     R0 ; [+5]
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K1 ["onCancel"]
       12 CALL                             R0 0 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 2
        4 MOVE                             R0 R2
        5 MOVE                             R1 R3
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K0 ["setField"]
        9 MOVE                             R3 R0
       10 MOVE                             R4 R1
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOTEQKS                    R0 K0 ["submit"] ; [+4]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 0
        4 RETURN                           R0 0
        5 JUMPIFNOTEQKS                    R0 K1 ["cancel"] ; [+15]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["revert"]
       10 CALL                             R1 0 0
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["onCancel"]
       14 JUMPIFEQKNIL                     R1 ; [+16]
       16 GETUPVAL                         R1 1
       17 GETTABLEKS                       R1 R1 K3 ["onCancel"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K4 ["invoke"]
       24 JUMPIFEQKNIL                     R1 ; [+6]
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R1 R1 K4 ["invoke"]
       29 MOVE                             R2 R0
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["openLink"]
        3 JUMPIFEQKNIL                     R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["openLink"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_8:
        0 DUPCLOSURE                       R1 K0 [PROTO_0]
        1 CAPTURE                          VAL R1
        2 NEWCLOSURE                       R2 P1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 NEWCLOSURE                       R3 P2
        6 CAPTURE                          VAL R0
        7 NEWCLOSURE                       R4 P3
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U0
       10 NEWCLOSURE                       R5 P4
       11 CAPTURE                          VAL R0
       12 DUPTABLE                         R6 K7 [{"saveDraft", "canSaveDraft", "setInputError", "set", "invoke", "openLink"}]
       13 GETTABLEKS                       R7 R0 K1 ["saveDraft"]
       15 SETTABLEKS                       R7 R6 K1 ["saveDraft"]
       17 GETTABLEKS                       R8 R0 K2 ["canSaveDraft"]
       19 JUMPIFEQKB                       R8 TRUE ; [+2]
       21 LOADB                            R7 0 +1
       22 LOADB                            R7 1
       23 SETTABLEKS                       R7 R6 K2 ["canSaveDraft"]
       25 GETTABLEKS                       R7 R0 K3 ["setInputError"]
       27 SETTABLEKS                       R7 R6 K3 ["setInputError"]
       29 NEWCLOSURE                       R7 P5
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R7 R6 K4 ["set"]
       34 NEWCLOSURE                       R7 P6
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R0
       37 SETTABLEKS                       R7 R6 K5 ["invoke"]
       39 NEWCLOSURE                       R7 P7
       40 CAPTURE                          VAL R0
       41 SETTABLEKS                       R7 R6 K6 ["openLink"]
       43 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["layout"]
       11 GETTABLEKS                       R2 R2 K7 ["LayoutMaterialize"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_8]
       15 CAPTURE                          VAL R1
       16 RETURN                           R2 1
