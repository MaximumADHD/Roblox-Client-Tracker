PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+2]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 DUPTABLE                         R1 K5 [{"text", "context", "anchor", "view", "requiresScreenshot"}]
        5 JUMPIFNOT                        R0 ; [+3]
        6 GETTABLEKS                       R2 R0 K0 ["text"]
        8 JUMP                             ; [+1]
        9 LOADK                            R2 K6 [""]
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
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K4 ["requiresScreenshot"]
       30 SETTABLEKS                       R2 R1 K4 ["requiresScreenshot"]
       32 RETURN                           R1 1

PROTO_3:
        0 JUMPIF                           R0 ; [+18]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R2 R1 K0 ["current"]
        4 ADDK                             R2 R2 K1 [1]
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 GETUPVAL                         R1 1
        8 LOADB                            R2 0
        9 SETTABLEKS                       R2 R1 K0 ["current"]
       11 GETUPVAL                         R1 2
       12 LOADNIL                          R2
       13 SETTABLEKS                       R2 R1 K0 ["current"]
       15 GETUPVAL                         R1 3
       16 LOADB                            R2 0
       17 CALL                             R1 1 0
       18 JUMP                             ; [+5]
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K0 ["current"]
       22 JUMPIFNOT                        R1 ; [+1]
       23 RETURN                           R0 0
       24 GETUPVAL                         R1 4
       25 LOADNIL                          R2
       26 CALL                             R1 1 0
       27 GETUPVAL                         R1 5
       28 NEWCLOSURE                       R2 P0
       29 CAPTURE                          VAL R0
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_4:
        0 JUMPIF                           R0 ; [+2]
        1 LOADNIL                          R1
        2 RETURN                           R1 1
        3 DUPTABLE                         R1 K5 [{"text", "context", "anchor", "view", "requiresScreenshot"}]
        4 GETUPVAL                         R2 0
        5 SETTABLEKS                       R2 R1 K0 ["text"]
        7 GETTABLEKS                       R2 R0 K1 ["context"]
        9 SETTABLEKS                       R2 R1 K1 ["context"]
       11 GETTABLEKS                       R2 R0 K2 ["anchor"]
       13 SETTABLEKS                       R2 R1 K2 ["anchor"]
       15 GETTABLEKS                       R2 R0 K3 ["view"]
       17 SETTABLEKS                       R2 R1 K3 ["view"]
       19 GETTABLEKS                       R2 R0 K4 ["requiresScreenshot"]
       21 SETTABLEKS                       R2 R1 K4 ["requiresScreenshot"]
       23 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 LOADNIL                          R2
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 2
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          VAL R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 1
        7 LOADB                            R1 0
        8 SETTABLEKS                       R1 R0 K0 ["current"]
       10 GETUPVAL                         R0 2
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K0 ["current"]
       14 GETUPVAL                         R0 3
       15 LOADB                            R1 0
       16 CALL                             R0 1 0
       17 GETUPVAL                         R0 4
       18 LOADNIL                          R1
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 5
       21 LOADNIL                          R1
       22 CALL                             R0 1 0
       23 GETUPVAL                         R0 6
       24 CALL                             R0 0 0
       25 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 FASTPCALL                        pcall 4 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 4 2
        8 GETUPVAL                         R3 4
        9 GETTABLEKS                       R3 R3 K2 ["current"]
       11 GETUPVAL                         R4 5
       12 JUMPIFEQ                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 JUMPIF                           R2 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 6
       19 LOADB                            R3 0
       20 SETTABLEKS                       R3 R2 K2 ["current"]
       22 GETUPVAL                         R2 7
       23 LOADB                            R3 0
       24 CALL                             R2 1 0
       25 JUMPIFNOT                        R0 ; [+1]
       26 JUMPIFNOT                        R1 ; [+7]
       27 GETUPVAL                         R2 8
       28 JUMPIFNOT                        R0 ; [+2]
       29 MOVE                             R3 R1
       30 JUMP                             ; [+1]
       31 LOADK                            R3 K3 ["Could not save the annotation. Try again."]
       32 CALL                             R2 1 0
       33 RETURN                           R0 0
       34 GETUPVAL                         R2 9
       35 CALL                             R2 0 0
       36 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIF                           R1 ; [+6]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R1 2
        7 JUMPIFNOT                        R1 ; [+2]
        8 GETUPVAL                         R1 3
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 0
       11 GETIMPORT                        R1 K3 [table.clone]
       13 GETUPVAL                         R2 1
       14 CALL                             R1 1 1
       15 GETTABLEKS                       R2 R1 K4 ["anchor"]
       17 GETTABLEKS                       R2 R2 K5 ["kind"]
       19 JUMPIFNOTEQKS                    R2 K6 ["screen"] ; [+11]
       21 GETTABLEKS                       R2 R1 K4 ["anchor"]
       23 GETTABLEKS                       R2 R2 K7 ["viewportSize"]
       25 JUMPIF                           R2 ; [+5]
       26 DUPTABLE                         R2 K9 [{["kind"] = "screen", ["position"]}]
       27 SETTABLEKS                       R0 R2 K8 ["position"]
       29 SETTABLEKS                       R2 R1 K4 ["anchor"]
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R3 R2 K0 ["current"]
       34 ADDK                             R3 R3 K10 [1]
       35 SETTABLEKS                       R3 R2 K0 ["current"]
       37 GETUPVAL                         R2 4
       38 GETTABLEKS                       R2 R2 K0 ["current"]
       40 GETUPVAL                         R3 2
       41 GETUPVAL                         R4 5
       42 GETTABLEKS                       R4 R4 K0 ["current"]
       44 JUMPIF                           R4 ; [+5]
       45 GETUPVAL                         R4 6
       46 LOADB                            R6 0
       47 NAMECALL                         R4 R4 K11 ["GenerateGUID"]
       49 CALL                             R4 2 1
       50 GETUPVAL                         R5 5
       51 SETTABLEKS                       R4 R5 K0 ["current"]
       53 NEWCLOSURE                       R5 P0
       54 CAPTURE                          UPVAL U4
       55 CAPTURE                          VAL R2
       56 GETUPVAL                         R6 0
       57 LOADB                            R7 1
       58 SETTABLEKS                       R7 R6 K0 ["current"]
       60 GETUPVAL                         R6 7
       61 LOADB                            R7 1
       62 CALL                             R6 1 0
       63 GETUPVAL                         R6 8
       64 LOADNIL                          R7
       65 CALL                             R6 1 0
       66 GETIMPORT                        R6 K14 [task.spawn]
       68 NEWCLOSURE                       R7 P1
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R5
       73 CAPTURE                          UPVAL U4
       74 CAPTURE                          VAL R2
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          UPVAL U7
       77 CAPTURE                          UPVAL U8
       78 CAPTURE                          UPVAL U9
       79 CALL                             R6 1 0
       80 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADNIL                          R3
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["useState"]
        8 LOADNIL                          R5
        9 CALL                             R4 1 2
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K0 ["useState"]
       13 LOADB                            R7 0
       14 CALL                             R6 1 2
       15 GETUPVAL                         R8 0
       16 GETTABLEKS                       R8 R8 K1 ["useRef"]
       18 LOADN                            R9 0
       19 CALL                             R8 1 1
       20 GETUPVAL                         R9 0
       21 GETTABLEKS                       R9 R9 K1 ["useRef"]
       23 LOADB                            R10 0
       24 CALL                             R9 1 1
       25 GETUPVAL                         R10 0
       26 GETTABLEKS                       R10 R10 K1 ["useRef"]
       28 LOADNIL                          R11
       29 CALL                             R10 1 1
       30 GETUPVAL                         R11 0
       31 GETTABLEKS                       R11 R11 K2 ["useEffect"]
       33 NEWCLOSURE                       R12 P0
       34 CAPTURE                          VAL R8
       35 NEWTABLE                         R13 0 0
       37 CALL                             R11 2 0
       38 NOT                              R11 R6
       39 JUMPIFNOT                        R11 ; [+16]
       40 LOADB                            R11 0
       41 JUMPIFEQKNIL                     R1 ; [+14]
       43 LOADB                            R11 0
       44 JUMPIFEQKNIL                     R2 ; [+11]
       46 GETIMPORT                        R12 K5 [string.find]
       48 GETTABLEKS                       R13 R2 K6 ["text"]
       50 LOADK                            R14 K7 ["%S"]
       51 CALL                             R12 2 1
       52 JUMPIFNOTEQKNIL                  R12 ; [+2]
       54 LOADB                            R11 0 +1
       55 LOADB                            R11 1
       56 GETUPVAL                         R12 0
       57 GETTABLEKS                       R12 R12 K8 ["useCallback"]
       59 NEWCLOSURE                       R13 P1
       60 CAPTURE                          VAL R8
       61 CAPTURE                          VAL R9
       62 CAPTURE                          VAL R10
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R3
       66 NEWTABLE                         R14 0 0
       68 CALL                             R12 2 1
       69 GETUPVAL                         R13 0
       70 GETTABLEKS                       R13 R13 K8 ["useCallback"]
       72 NEWCLOSURE                       R14 P2
       73 CAPTURE                          VAL R9
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R3
       76 NEWTABLE                         R15 0 0
       78 CALL                             R13 2 1
       79 GETUPVAL                         R14 1
       80 GETTABLEKS                       R14 R14 K9 ["useEventCallback"]
       82 NEWCLOSURE                       R15 P3
       83 CAPTURE                          VAL R8
       84 CAPTURE                          VAL R9
       85 CAPTURE                          VAL R10
       86 CAPTURE                          VAL R7
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R5
       89 CAPTURE                          VAL R0
       90 CALL                             R14 1 1
       91 GETUPVAL                         R15 1
       92 GETTABLEKS                       R15 R15 K9 ["useEventCallback"]
       94 NEWCLOSURE                       R16 P4
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R10
      101 CAPTURE                          UPVAL U2
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R5
      104 CAPTURE                          VAL R14
      105 CALL                             R15 1 1
      106 DUPTABLE                         R16 K18 [{"draft", "isSaving", "saveError", "canSave", "onCaptureChanged", "onTextChanged", "onSave", "onCancel"}]
      107 SETTABLEKS                       R2 R16 K10 ["draft"]
      109 SETTABLEKS                       R6 R16 K11 ["isSaving"]
      111 SETTABLEKS                       R4 R16 K12 ["saveError"]
      113 SETTABLEKS                       R11 R16 K13 ["canSave"]
      115 SETTABLEKS                       R12 R16 K14 ["onCaptureChanged"]
      117 SETTABLEKS                       R13 R16 K15 ["onTextChanged"]
      119 SETTABLEKS                       R15 R16 K16 ["onSave"]
      121 SETTABLEKS                       R14 R16 K17 ["onCancel"]
      123 RETURN                           R16 1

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
       41 DUPCLOSURE                       R6 K16 [PROTO_10]
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R0
       45 RETURN                           R6 1
