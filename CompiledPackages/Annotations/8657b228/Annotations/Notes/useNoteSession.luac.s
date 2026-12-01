PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+2]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 DUPTABLE                         R1 K4 [{"text", "context", "anchor", "view"}]
        5 JUMPIFNOT                        R0 ; [+3]
        6 GETTABLEKS                       R2 R0 K0 ["text"]
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K5 [""]
       10 SETTABLEKS                       R2 R1 K0 ["text"]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["context"]
       15 SETTABLEKS                       R2 R1 K1 ["context"]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K2 ["anchor"]
       20 SETTABLEKS                       R2 R1 K2 ["anchor"]
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K3 ["view"]
       25 SETTABLEKS                       R2 R1 K3 ["view"]
       27 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 JUMPIF                           R0 ; [+2]
        1 LOADNIL                          R1
        2 RETURN                           R1 1
        3 DUPTABLE                         R1 K4 [{"text", "context", "anchor", "view"}]
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K0 ["text"]
        7 GETTABLEKS                       R2 R0 K1 ["context"]
        9 SETTABLEKS                       R2 R1 K1 ["context"]
       11 GETTABLEKS                       R2 R0 K2 ["anchor"]
       13 SETTABLEKS                       R2 R1 K2 ["anchor"]
       15 GETTABLEKS                       R2 R0 K3 ["view"]
       17 SETTABLEKS                       R2 R1 K3 ["view"]
       19 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+2]
        4 GETUPVAL                         R1 2
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETIMPORT                        R1 K2 [table.clone]
        9 GETUPVAL                         R2 0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K3 ["anchor"]
       13 GETTABLEKS                       R2 R2 K4 ["kind"]
       15 JUMPIFNOTEQKS                    R2 K5 ["screen"] ; [+11]
       17 GETTABLEKS                       R2 R1 K3 ["anchor"]
       19 GETTABLEKS                       R2 R2 K6 ["viewportSize"]
       21 JUMPIF                           R2 ; [+5]
       22 DUPTABLE                         R2 K8 [{["kind"] = "screen", ["position"]}]
       23 SETTABLEKS                       R0 R2 K7 ["position"]
       25 SETTABLEKS                       R2 R1 K3 ["anchor"]
       27 GETUPVAL                         R2 1
       28 MOVE                             R3 R1
       29 GETUPVAL                         R4 3
       30 LOADB                            R6 0
       31 NAMECALL                         R4 R4 K9 ["GenerateGUID"]
       33 CALL                             R4 2 -1
       34 CALL                             R2 -1 1
       35 JUMPIFNOT                        R2 ; [+4]
       36 GETUPVAL                         R3 4
       37 MOVE                             R4 R2
       38 CALL                             R3 1 0
       39 RETURN                           R0 0
       40 GETUPVAL                         R3 5
       41 CALL                             R3 0 0
       42 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADNIL                          R3
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["useState"]
        8 LOADNIL                          R5
        9 CALL                             R4 1 2
       10 LOADB                            R6 0
       11 JUMPIFEQKNIL                     R1 ; [+14]
       13 LOADB                            R6 0
       14 JUMPIFEQKNIL                     R2 ; [+11]
       16 GETIMPORT                        R7 K3 [string.find]
       18 GETTABLEKS                       R8 R2 K4 ["text"]
       20 LOADK                            R9 K5 ["%S"]
       21 CALL                             R7 2 1
       22 JUMPIFNOTEQKNIL                  R7 ; [+2]
       24 LOADB                            R6 0 +1
       25 LOADB                            R6 1
       26 GETUPVAL                         R7 0
       27 GETTABLEKS                       R7 R7 K6 ["useCallback"]
       29 NEWCLOSURE                       R8 P0
       30 CAPTURE                          VAL R5
       31 CAPTURE                          VAL R3
       32 NEWTABLE                         R9 0 0
       34 CALL                             R7 2 1
       35 GETUPVAL                         R8 0
       36 GETTABLEKS                       R8 R8 K6 ["useCallback"]
       38 NEWCLOSURE                       R9 P1
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R3
       41 NEWTABLE                         R10 0 0
       43 CALL                             R8 2 1
       44 GETUPVAL                         R9 1
       45 GETTABLEKS                       R9 R9 K7 ["useEventCallback"]
       47 NEWCLOSURE                       R10 P2
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R0
       51 CALL                             R9 1 1
       52 GETUPVAL                         R10 1
       53 GETTABLEKS                       R10 R10 K7 ["useEventCallback"]
       55 NEWCLOSURE                       R11 P3
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R6
       59 CAPTURE                          UPVAL U2
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R9
       62 CALL                             R10 1 1
       63 DUPTABLE                         R11 K15 [{"draft", "saveError", "canSave", "onCaptureChanged", "onTextChanged", "onSave", "onCancel"}]
       64 SETTABLEKS                       R2 R11 K8 ["draft"]
       66 SETTABLEKS                       R4 R11 K9 ["saveError"]
       68 SETTABLEKS                       R6 R11 K10 ["canSave"]
       70 SETTABLEKS                       R7 R11 K11 ["onCaptureChanged"]
       72 SETTABLEKS                       R8 R11 K12 ["onTextChanged"]
       74 SETTABLEKS                       R10 R11 K13 ["onSave"]
       76 SETTABLEKS                       R9 R11 K14 ["onCancel"]
       78 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["ReactUtils"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Notes"]
       31 GETTABLEKS                       R5 R5 K14 ["Types"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K15 ["Tools"]
       38 GETTABLEKS                       R6 R6 K14 ["Types"]
       40 CALL                             R5 1 1
       41 DUPCLOSURE                       R6 K16 [PROTO_6]
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R0
       45 RETURN                           R6 1
