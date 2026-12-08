PROTO_0:
        0 LOADK                            R1 K0 ["%* parts"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["one"] ; [+3]
        4 LOADK                            R1 K2 ["1 part"]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["type"]
        8 JUMPIFNOTEQKS                    R1 K3 ["number"] ; [+10]
       10 GETTABLEKS                       R2 R0 K4 ["count"]
       12 LOADK                            R3 K5 ["%* parts"]
       13 MOVE                             R5 R2
       14 NAMECALL                         R3 R3 K6 ["format"]
       16 CALL                             R3 2 1
       17 MOVE                             R1 R3
       18 RETURN                           R1 1
       19 GETTABLEKS                       R1 R0 K0 ["type"]
       21 JUMPIFNOTEQKS                    R1 K7 ["custom"] ; [+3]
       23 LOADK                            R1 K8 ["Custom parts"]
       24 RETURN                           R1 1
       25 LOADK                            R1 K9 ["Auto parts"]
       26 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R1 K1 ["one"] ; [+3]
        4 LOADK                            R1 K1 ["one"]
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["type"]
        8 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+4]
       10 GETTABLEKS                       R1 R0 K3 ["count"]
       12 RETURN                           R1 1
       13 GETTABLEKS                       R1 R0 K0 ["type"]
       15 JUMPIFNOTEQKS                    R1 K4 ["custom"] ; [+3]
       17 LOADK                            R1 K4 ["custom"]
       18 RETURN                           R1 1
       19 LOADK                            R1 K5 ["auto"]
       20 RETURN                           R1 1

PROTO_3:
        0 JUMPIFNOTEQKS                    R0 K0 ["auto"] ; [+3]
        2 DUPTABLE                         R1 K2 [{["type"] = "auto"}]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K3 ["one"] ; [+3]
        6 DUPTABLE                         R1 K4 [{["type"] = "one"}]
        7 RETURN                           R1 1
        8 FASTCALL1                        TYPEOF R0 ; [+3]
        9 MOVE                             R2 R0
       10 GETIMPORT                        R1 K6 [typeof]
       12 CALL                             R1 1 1
       13 JUMPIFNOTEQKS                    R1 K7 ["number"] ; [+5]
       15 DUPTABLE                         R1 K9 [{["type"] = "number", ["count"]}]
       16 SETTABLEKS                       R0 R1 K8 ["count"]
       18 RETURN                           R1 1
       19 LOADNIL                          R1
       20 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R4 2
        3 MOVE                             R2 R0
        4 LOADN                            R3 1
        5 FORNPREP                         R2
        6 DUPTABLE                         R7 K2 [{"id", "text"}]
        7 SETTABLEKS                       R4 R7 K0 ["id"]
        9 LOADK                            R8 K3 ["%* parts"]
       10 MOVE                             R10 R4
       11 NAMECALL                         R8 R8 K4 ["format"]
       13 CALL                             R8 2 1
       14 SETTABLEKS                       R8 R7 K1 ["text"]
       16 FASTCALL2                        TABLE_INSERT R1 R7 ; [+4]
       18 MOVE                             R6 R1
       19 GETIMPORT                        R5 K7 [table.insert]
       21 CALL                             R5 2 0
       22 FORNLOOP                         R2
       23 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["onValueChange"]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onValueChange"]
        3 DUPTABLE                         R2 K4 [{["type"] = "custom", ["names"]}]
        4 SETTABLEKS                       R0 R2 K3 ["names"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K5 [{"items", "onActivated", "back", "testId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["items"]
        8 GETTABLEKS                       R4 R0 K6 ["select"]
       10 SETTABLEKS                       R4 R3 K2 ["onActivated"]
       12 DUPTABLE                         R4 K9 [{["text"] = "Back", ["onActivated"]}]
       13 GETTABLEKS                       R5 R0 K3 ["back"]
       15 SETTABLEKS                       R5 R4 K2 ["onActivated"]
       17 SETTABLEKS                       R4 R3 K3 ["back"]
       19 GETUPVAL                         R5 3
       20 JUMPIFNOT                        R5 ; [+6]
       21 LOADK                            R4 K10 ["%*--count"]
       22 GETUPVAL                         R6 3
       23 NAMECALL                         R4 R4 K11 ["format"]
       25 CALL                             R4 2 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R4
       28 SETTABLEKS                       R4 R3 K4 ["testId"]
       30 CALL                             R1 2 -1
       31 RETURN                           R1 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["close"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{"names", "maxCount", "onApplied", "onCancelled", "testId"}]
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K7 ["type"]
        8 JUMPIFNOTEQKS                    R5 K8 ["custom"] ; [+5]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K1 ["names"]
       13 JUMP                             ; [+1]
       14 LOADNIL                          R4
       15 SETTABLEKS                       R4 R3 K1 ["names"]
       17 GETUPVAL                         R4 3
       18 SETTABLEKS                       R4 R3 K2 ["maxCount"]
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R4 R3 K3 ["onApplied"]
       25 GETTABLEKS                       R4 R0 K9 ["back"]
       27 SETTABLEKS                       R4 R3 K4 ["onCancelled"]
       29 GETUPVAL                         R5 5
       30 JUMPIFNOT                        R5 ; [+6]
       31 LOADK                            R4 K10 ["%*--names"]
       32 GETUPVAL                         R6 5
       33 NAMECALL                         R4 R4 K11 ["format"]
       35 CALL                             R4 2 1
       36 JUMP                             ; [+1]
       37 LOADNIL                          R4
       38 SETTABLEKS                       R4 R3 K5 ["testId"]
       40 CALL                             R1 2 -1
       41 RETURN                           R1 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 NEWTABLE                         R1 0 4
        5 DUPTABLE                         R2 K4 [{[1] = "auto", ["text"] = "Automatic (Default)"}]
        6 DUPTABLE                         R3 K7 [{[1] = "one", ["text"] = "One part"}]
        7 DUPTABLE                         R4 K11 [{[1] = "chooseCount", ["text"] = "Choose count", ["renderSubmenu"]}]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U4
       13 SETTABLEKS                       R5 R4 K10 ["renderSubmenu"]
       15 DUPTABLE                         R5 K14 [{[1] = "custom", ["text"] = "Name parts...", ["renderSubmenu"]}]
       16 NEWCLOSURE                       R6 P1
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U6
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          UPVAL U7
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R6 R5 K10 ["renderSubmenu"]
       25 SETLIST                          R1 R2 4 [1]
       27 RETURN                           R1 1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["maxCount"]
        2 JUMPIF                           R1 ; [+3]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["MAX_PARTS"]
        6 GETTABLEKS                       R2 R0 K2 ["value"]
        8 GETTABLEKS                       R3 R0 K3 ["testId"]
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K4 ["useEventCallback"]
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 CALL                             R4 1 1
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K4 ["useEventCallback"]
       20 NEWCLOSURE                       R6 P1
       21 CAPTURE                          VAL R0
       22 CALL                             R5 1 1
       23 GETUPVAL                         R6 3
       24 GETTABLEKS                       R6 R6 K5 ["useMemo"]
       26 NEWCLOSURE                       R7 P2
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          VAL R1
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          VAL R3
       32 CAPTURE                          UPVAL U6
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R5
       35 NEWTABLE                         R8 0 4
       37 MOVE                             R9 R2
       38 MOVE                             R10 R1
       39 MOVE                             R11 R3
       40 MOVE                             R12 R5
       41 SETLIST                          R8 R9 4 [1]
       43 CALL                             R6 2 1
       44 GETUPVAL                         R7 3
       45 GETTABLEKS                       R7 R7 K6 ["createElement"]
       47 GETUPVAL                         R8 7
       48 DUPTABLE                         R9 K12 [{"value", "onValueChange", "items", "text", "isDisabled", "testId", "LayoutOrder"}]
       49 GETTABLEKS                       R11 R2 K13 ["type"]
       51 JUMPIFNOTEQKS                    R11 K14 ["one"] ; [+3]
       53 LOADK                            R10 K14 ["one"]
       54 JUMP                             ; [+14]
       55 GETTABLEKS                       R11 R2 K13 ["type"]
       57 JUMPIFNOTEQKS                    R11 K15 ["number"] ; [+4]
       59 GETTABLEKS                       R10 R2 K16 ["count"]
       61 JUMP                             ; [+7]
       62 GETTABLEKS                       R11 R2 K13 ["type"]
       64 JUMPIFNOTEQKS                    R11 K17 ["custom"] ; [+3]
       66 LOADK                            R10 K17 ["custom"]
       67 JUMP                             ; [+1]
       68 LOADK                            R10 K18 ["auto"]
       69 SETTABLEKS                       R10 R9 K2 ["value"]
       71 SETTABLEKS                       R4 R9 K7 ["onValueChange"]
       73 SETTABLEKS                       R6 R9 K8 ["items"]
       75 GETTABLEKS                       R11 R2 K13 ["type"]
       77 JUMPIFNOTEQKS                    R11 K14 ["one"] ; [+3]
       79 LOADK                            R10 K19 ["1 part"]
       80 JUMP                             ; [+20]
       81 GETTABLEKS                       R11 R2 K13 ["type"]
       83 JUMPIFNOTEQKS                    R11 K15 ["number"] ; [+10]
       85 GETTABLEKS                       R11 R2 K16 ["count"]
       87 LOADK                            R12 K20 ["%* parts"]
       88 MOVE                             R14 R11
       89 NAMECALL                         R12 R12 K21 ["format"]
       91 CALL                             R12 2 1
       92 MOVE                             R10 R12
       93 JUMP                             ; [+7]
       94 GETTABLEKS                       R11 R2 K13 ["type"]
       96 JUMPIFNOTEQKS                    R11 K17 ["custom"] ; [+3]
       98 LOADK                            R10 K22 ["Custom parts"]
       99 JUMP                             ; [+1]
      100 LOADK                            R10 K23 ["Auto parts"]
      101 SETTABLEKS                       R10 R9 K9 ["text"]
      103 GETTABLEKS                       R10 R0 K10 ["isDisabled"]
      105 SETTABLEKS                       R10 R9 K10 ["isDisabled"]
      107 SETTABLEKS                       R3 R9 K3 ["testId"]
      109 GETTABLEKS                       R10 R0 K11 ["LayoutOrder"]
      111 SETTABLEKS                       R10 R9 K11 ["LayoutOrder"]
      113 CALL                             R7 2 -1
      114 RETURN                           R7 -1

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
       16 GETTABLEKS                       R4 R1 K8 ["ReactUtils"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Components"]
       23 GETTABLEKS                       R5 R5 K10 ["ChipDropdown"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R0 K9 ["Components"]
       30 GETTABLEKS                       R6 R6 K10 ["ChipDropdown"]
       32 GETTABLEKS                       R6 R6 K11 ["ChipDropdownMenu"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K12 ["MeshGen"]
       39 GETTABLEKS                       R7 R7 K13 ["MeshGenConstants"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETIMPORT                        R8 K1 [script]
       46 GETTABLEKS                       R8 R8 K14 ["NamePartsSubmenu"]
       48 CALL                             R7 1 1
       49 DUPCLOSURE                       R8 K15 [PROTO_0]
       50 DUPCLOSURE                       R9 K16 [PROTO_1]
       51 DUPCLOSURE                       R10 K17 [PROTO_2]
       52 DUPCLOSURE                       R11 K18 [PROTO_3]
       53 DUPCLOSURE                       R12 K19 [PROTO_4]
       54 DUPCLOSURE                       R13 K20 [PROTO_11]
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R11
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R12
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R4
       63 GETTABLEKS                       R14 R2 K21 ["memo"]
       65 MOVE                             R15 R13
       66 CALL                             R14 1 -1
       67 RETURN                           R14 -1
