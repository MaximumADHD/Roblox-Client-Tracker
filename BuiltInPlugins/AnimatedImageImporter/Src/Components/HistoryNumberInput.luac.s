PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getNextState"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["Enums"]
        6 GETTABLEKS                       R3 R3 K1 ["OnChangeCallbackReason"]
        8 GETTABLEKS                       R3 R3 K2 ["FocusLost"]
       10 JUMPIFNOTEQ                      R1 R3 ; [+24]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K3 ["isRecording"]
       15 CALL                             R3 0 1
       16 JUMPIFNOT                        R3 ; [+10]
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R3 R3 K4 ["set"]
       20 MOVE                             R4 R2
       21 CALL                             R3 1 0
       22 GETUPVAL                         R3 2
       23 GETTABLEKS                       R3 R3 K5 ["finish"]
       25 CALL                             R3 0 0
       26 JUMP                             ; [+13]
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K6 ["historyState"]
       30 GETTABLEKS                       R3 R3 K4 ["set"]
       32 MOVE                             R4 R2
       33 CALL                             R3 1 0
       34 JUMP                             ; [+5]
       35 GETUPVAL                         R3 2
       36 GETTABLEKS                       R3 R3 K4 ["set"]
       38 MOVE                             R4 R2
       39 CALL                             R3 1 0
       40 GETUPVAL                         R3 0
       41 GETTABLEKS                       R3 R3 K7 ["onChanged"]
       43 JUMPIFEQKNIL                     R3 ; [+6]
       45 GETUPVAL                         R3 0
       46 GETTABLEKS                       R3 R3 K7 ["onChanged"]
       48 MOVE                             R4 R0
       49 CALL                             R3 1 0
       50 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["historyState"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useEventCallback"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R1
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K2 ["createElement"]
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K3 ["NumberInput"]
       18 DUPTABLE                         R5 K21 [{["isRequired"] = True, ["label"] = "", ["onChanged"], ["size"], ["variant"], ["width"], ["value"], ["suffix"], ["minimum"], ["maximum"], ["controlsVariant"], ["isScrubbable"] = True, ["onScrubStarted"], ["onScrubEnded"], ["testId"]}]
       19 SETTABLEKS                       R2 R5 K8 ["onChanged"]
       21 GETUPVAL                         R6 2
       22 GETTABLEKS                       R6 R6 K22 ["Enums"]
       24 GETTABLEKS                       R6 R6 K23 ["InputSize"]
       26 GETTABLEKS                       R6 R6 K24 ["XSmall"]
       28 SETTABLEKS                       R6 R5 K9 ["size"]
       30 GETUPVAL                         R6 2
       31 GETTABLEKS                       R6 R6 K22 ["Enums"]
       33 GETTABLEKS                       R6 R6 K25 ["InputVariant"]
       35 GETTABLEKS                       R6 R6 K26 ["Contrast"]
       37 SETTABLEKS                       R6 R5 K10 ["variant"]
       39 GETIMPORT                        R6 K29 [UDim.new]
       41 LOADN                            R7 1
       42 LOADN                            R8 0
       43 CALL                             R6 2 1
       44 SETTABLEKS                       R6 R5 K11 ["width"]
       46 GETTABLEKS                       R6 R0 K12 ["value"]
       48 SETTABLEKS                       R6 R5 K12 ["value"]
       50 GETTABLEKS                       R6 R0 K13 ["suffix"]
       52 SETTABLEKS                       R6 R5 K13 ["suffix"]
       54 GETTABLEKS                       R6 R0 K14 ["minimum"]
       56 SETTABLEKS                       R6 R5 K14 ["minimum"]
       58 GETTABLEKS                       R6 R0 K15 ["maximum"]
       60 SETTABLEKS                       R6 R5 K15 ["maximum"]
       62 GETUPVAL                         R6 2
       63 GETTABLEKS                       R6 R6 K22 ["Enums"]
       65 GETTABLEKS                       R6 R6 K30 ["NumberInputControlsVariant"]
       67 GETTABLEKS                       R6 R6 K31 ["None"]
       69 SETTABLEKS                       R6 R5 K16 ["controlsVariant"]
       71 GETTABLEKS                       R6 R1 K32 ["start"]
       73 SETTABLEKS                       R6 R5 K18 ["onScrubStarted"]
       75 GETTABLEKS                       R6 R1 K33 ["finish"]
       77 SETTABLEKS                       R6 R5 K19 ["onScrubEnded"]
       79 GETTABLEKS                       R6 R0 K20 ["testId"]
       81 SETTABLEKS                       R6 R5 K20 ["testId"]
       83 CALL                             R3 2 -1
       84 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Libraries"]
       34 GETTABLEKS                       R5 R5 K12 ["useHistoryRecording"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Libraries"]
       43 GETTABLEKS                       R6 R6 K13 ["useHistoryState"]
       45 CALL                             R5 1 1
       46 DUPCLOSURE                       R6 K14 [PROTO_2]
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R2
       51 RETURN                           R6 1
