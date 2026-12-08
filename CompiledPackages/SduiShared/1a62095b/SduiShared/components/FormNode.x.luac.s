PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"children"}]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K2 ["use"]
        5 MOVE                             R5 R0
        6 GETUPVAL                         R6 2
        7 LOADK                            R7 K0 ["children"]
        8 CALL                             R4 3 1
        9 JUMPIF                           R4 ; [+2]
       10 NEWTABLE                         R4 0 0
       12 SETTABLEKS                       R4 R3 K0 ["children"]
       14 NAMECALL                         R1 R1 K3 ["set"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["href"]
        4 CALL                             R0 1 1
        5 JUMPIFEQKNIL                     R0 ; [+7]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["openLink"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K2 ["invoke"]
       16 GETUPVAL                         R2 0
       17 GETUPVAL                         R3 3
       18 CALL                             R2 1 -1
       19 CALL                             R1 -1 0
       20 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R1 1 3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R6 R5 K0 ["id"]
        9 JUMPIFNOTEQ                      R6 R0 ; [+23]
       11 GETTABLEKS                       R6 R5 K1 ["isDisabled"]
       13 JUMPIF                           R6 ; [+19]
       14 GETTABLEKS                       R6 R5 K2 ["href"]
       16 JUMPIFEQKNIL                     R6 ; [+8]
       18 GETUPVAL                         R6 3
       19 GETTABLEKS                       R6 R6 K3 ["openLink"]
       21 GETTABLEKS                       R7 R5 K2 ["href"]
       23 CALL                             R6 1 0
       24 RETURN                           R0 0
       25 GETUPVAL                         R6 3
       26 GETTABLEKS                       R6 R6 K4 ["invoke"]
       28 GETTABLEKS                       R8 R5 K5 ["action"]
       30 OR                               R7 R8 R0
       31 CALL                             R6 1 0
       32 RETURN                           R0 0
       33 FORGLOOP                         R1 2 ; [-27]
       35 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["openLink"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["invoke"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 CALL                             R1 1 1
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["isTabDisabled"]
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R3 3
       10 CALL                             R2 1 1
       11 MOVE                             R3 R0
       12 CALL                             R1 2 1
       13 JUMPIFNOT                        R1 ; [+1]
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 4
       16 MOVE                             R2 R0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{"Name", "LayoutOrder", "Text", "webTag", "tag"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K6 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K1 ["LayoutOrder"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K7 ["text"]
       14 SETTABLEKS                       R3 R2 K2 ["Text"]
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K3 ["webTag"]
       19 SETTABLEKS                       R3 R2 K3 ["webTag"]
       21 GETUPVAL                         R3 4
       22 SETTABLEKS                       R3 R2 K4 ["tag"]
       24 CALL                             R1 1 -1
       25 CALL                             R0 -1 -1
       26 RETURN                           R0 -1

PROTO_7:
        0 GETTABLE                         R4 R1 R0
        1 ORK                              R3 R4 K0 ["—"]
        2 FASTCALL1                        TOSTRING R3 ; [+2]
        3 GETIMPORT                        R2 K2 [tostring]
        5 CALL                             R2 1 1
        6 RETURN                           R2 1

PROTO_8:
        0 GETTABLEKS                       R4 R0 K0 ["id"]
        2 OR                               R3 R4 R1
        3 FASTCALL1                        TOSTRING R3 ; [+2]
        4 GETIMPORT                        R2 K2 [tostring]
        6 CALL                             R2 1 1
        7 RETURN                           R2 1

PROTO_9:
        0 GETTABLEKS                       R2 R0 K1 ["icon"]
        2 ORK                              R1 R2 K0 [False]
        3 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["action"]
        4 CALL                             R1 1 1
        5 JUMPIFEQKNIL                     R1 ; [+24]
        7 GETTABLEKS                       R2 R0 K1 ["details"]
        9 JUMPIFEQKNIL                     R2 ; [+20]
       11 GETTABLEKS                       R2 R0 K1 ["details"]
       13 JUMPIFEQKS                       R2 K2 [""] ; [+16]
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K3 ["invoke"]
       18 LOADK                            R3 K4 ["%*:%*"]
       19 MOVE                             R5 R1
       20 GETTABLEKS                       R7 R0 K5 ["id"]
       22 FASTCALL1                        TOSTRING R7 ; [+2]
       23 GETIMPORT                        R6 K7 [tostring]
       25 CALL                             R6 1 1
       26 NAMECALL                         R3 R3 K8 ["format"]
       28 CALL                             R3 3 1
       29 CALL                             R2 1 0
       30 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K9 [{[1], ["Columns"], ["Rows"], ["MaxVisibleRows"] = 100, ["RenderCellText"], ["GetRowKey"], ["GetRowIcon"], ["OnRowActivated"]}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["LayoutOrder"]
        6 GETUPVAL                         R3 3
        7 GETTABLEKS                       R3 R3 K10 ["columns"]
        9 JUMPIF                           R3 ; [+2]
       10 NEWTABLE                         R3 0 0
       12 SETTABLEKS                       R3 R2 K1 ["Columns"]
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K11 ["rows"]
       17 JUMPIF                           R3 ; [+2]
       18 NEWTABLE                         R3 0 0
       20 SETTABLEKS                       R3 R2 K2 ["Rows"]
       22 DUPCLOSURE                       R3 K12 [PROTO_7]
       23 SETTABLEKS                       R3 R2 K5 ["RenderCellText"]
       25 DUPCLOSURE                       R3 K13 [PROTO_8]
       26 SETTABLEKS                       R3 R2 K6 ["GetRowKey"]
       28 DUPCLOSURE                       R3 K14 [PROTO_9]
       29 SETTABLEKS                       R3 R2 K7 ["GetRowIcon"]
       31 NEWCLOSURE                       R3 P3
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U3
       34 CAPTURE                          UPVAL U5
       35 SETTABLEKS                       R3 R2 K8 ["OnRowActivated"]
       37 CALL                             R1 1 -1
       38 CALL                             R0 -1 -1
       39 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"LayoutOrder"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["LayoutOrder"]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{"name", "size", "variant", "color", "LayoutOrder"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K0 ["name"]
        6 SETTABLEKS                       R3 R2 K0 ["name"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["size"]
       11 ORK                              R3 R4 K6 [20]
       12 SETTABLEKS                       R3 R2 K1 ["size"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K2 ["variant"]
       17 SETTABLEKS                       R3 R2 K2 ["variant"]
       19 GETUPVAL                         R3 2
       20 GETTABLEKS                       R3 R3 K3 ["color"]
       22 SETTABLEKS                       R3 R2 K3 ["color"]
       24 GETUPVAL                         R3 3
       25 SETTABLEKS                       R3 R2 K4 ["LayoutOrder"]
       27 CALL                             R1 1 -1
       28 CALL                             R0 -1 -1
       29 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 CALL                             R2 1 1
        4 NOT                              R1 R2
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 8 1
        4 GETUPVAL                         R4 2
        5 SETTABLEKS                       R4 R2 K0 ["LayoutOrder"]
        7 GETUPVAL                         R4 3
        8 SETTABLEKS                       R4 R2 K1 ["isOpen"]
       10 GETUPVAL                         R4 4
       11 SETTABLEKS                       R4 R2 K2 ["items"]
       13 GETUPVAL                         R4 5
       14 GETTABLEKS                       R4 R4 K3 ["label"]
       16 SETTABLEKS                       R4 R2 K3 ["label"]
       18 GETUPVAL                         R4 6
       19 GETTABLEKS                       R4 R4 K4 ["overlayTarget"]
       21 SETTABLEKS                       R4 R2 K4 ["overlayTarget"]
       23 GETUPVAL                         R4 7
       24 SETTABLEKS                       R4 R2 K5 ["onActivated"]
       26 NEWCLOSURE                       R4 P0
       27 CAPTURE                          UPVAL U8
       28 SETTABLEKS                       R4 R2 K6 ["onPressedOutside"]
       30 GETUPVAL                         R3 9
       31 DUPTABLE                         R4 K14 [{["Name"], ["icon"] = "three-dots-horizontal", ["text"] = "", ["variant"] = "Utility", ["onActivated"]}]
       32 GETUPVAL                         R5 5
       33 GETTABLEKS                       R5 R5 K15 ["id"]
       35 SETTABLEKS                       R5 R4 K7 ["Name"]
       37 NEWCLOSURE                       R5 P1
       38 CAPTURE                          UPVAL U8
       39 CAPTURE                          UPVAL U10
       40 CAPTURE                          UPVAL U3
       41 SETTABLEKS                       R5 R4 K5 ["onActivated"]
       43 CALL                             R3 1 -1
       44 SETLIST                          R2 R3 -1 [1]
       46 CALL                             R1 1 -1
       47 CALL                             R0 -1 -1
       48 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_18:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETUPVAL                         R3 1
        7 CALL                             R2 1 1
        8 JUMPIF                           R2 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K2 ["isTabDisabled"]
       13 GETUPVAL                         R3 0
       14 GETUPVAL                         R4 3
       15 CALL                             R3 1 1
       16 MOVE                             R4 R1
       17 CALL                             R2 2 1
       18 JUMPIFNOT                        R2 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R2 4
       21 MOVE                             R3 R1
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 1
        4 GETUPVAL                         R4 2
        5 GETTABLEKS                       R4 R4 K0 ["id"]
        7 SETTABLEKS                       R4 R2 K1 ["Name"]
        9 LOADK                            R4 K2 ["col gap-medium size-full-0 auto-y"]
       10 SETTABLEKS                       R4 R2 K3 ["tag"]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K4 ["For"]
       15 DUPTABLE                         R4 K8 [{["items"], ["keyBy"] = "id", ["Each"]}]
       16 GETUPVAL                         R5 2
       17 GETTABLEKS                       R5 R5 K9 ["children"]
       19 SETTABLEKS                       R5 R4 K5 ["items"]
       21 DUPCLOSURE                       R5 K10 [PROTO_19]
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U3
       24 SETTABLEKS                       R5 R4 K7 ["Each"]
       26 CALL                             R3 1 -1
       27 SETLIST                          R2 R3 -1 [1]
       29 CALL                             R1 1 -1
       30 CALL                             R0 -1 -1
       31 RETURN                           R0 -1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["If"]
        3 DUPTABLE                         R3 K3 [{"when", "Then"}]
        4 LOADB                            R4 0
        5 GETTABLEKS                       R5 R1 K4 ["type"]
        7 JUMPIFNOTEQKS                    R5 K5 ["tab"] ; [+13]
        9 LOADB                            R4 0
       10 GETTABLEKS                       R5 R1 K1 ["when"]
       12 JUMPIFEQKB                       R5 FALSE ; [+8]
       14 GETTABLEKS                       R5 R1 K6 ["id"]
       16 GETUPVAL                         R6 1
       17 JUMPIFEQ                         R5 R6 ; [+2]
       19 LOADB                            R4 0 +1
       20 LOADB                            R4 1
       21 SETTABLEKS                       R4 R3 K1 ["when"]
       23 NEWCLOSURE                       R4 P0
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U3
       28 SETTABLEKS                       R4 R3 K2 ["Then"]
       30 CALL                             R2 1 -1
       31 RETURN                           R2 -1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["invoke"]
        3 LOADK                            R1 K1 ["cancel"]
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["adjacentTabId"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 3
        8 CALL                             R2 1 1
        9 LOADN                            R3 -1
       10 CALL                             R0 3 1
       11 JUMPIFNOT                        R0 ; [+18]
       12 GETUPVAL                         R1 1
       13 GETUPVAL                         R2 4
       14 CALL                             R1 1 1
       15 JUMPIF                           R1 ; [+1]
       16 RETURN                           R0 0
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K1 ["isTabDisabled"]
       20 GETUPVAL                         R2 1
       21 GETUPVAL                         R3 5
       22 CALL                             R2 1 1
       23 MOVE                             R3 R0
       24 CALL                             R1 2 1
       25 JUMPIFNOT                        R1 ; [+1]
       26 RETURN                           R0 0
       27 GETUPVAL                         R1 6
       28 MOVE                             R2 R0
       29 CALL                             R1 1 0
       30 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K7 [{[1] = "Back", ["text"], ["size"] = "XSmall", ["isDisabled"], ["onActivated"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K8 ["backText"]
        6 SETTABLEKS                       R3 R2 K2 ["text"]
        8 GETUPVAL                         R4 3
        9 NOT                              R3 R4
       10 SETTABLEKS                       R3 R2 K5 ["isDisabled"]
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U6
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U8
       19 CAPTURE                          UPVAL U9
       20 SETTABLEKS                       R3 R2 K6 ["onActivated"]
       22 CALL                             R1 1 -1
       23 CALL                             R0 -1 -1
       24 RETURN                           R0 -1

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["adjacentTabId"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 3
        8 CALL                             R2 1 1
        9 LOADN                            R3 1
       10 CALL                             R0 3 1
       11 JUMPIFNOT                        R0 ; [+4]
       12 GETUPVAL                         R1 4
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 5
       17 GETTABLEKS                       R1 R1 K1 ["saveDraft"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 3
        4 LOADK                            R6 K0 ["StepActions"]
        5 SETTABLEKS                       R6 R2 K1 ["Name"]
        7 LOADK                            R6 K2 ["row gap-small size-full-0 auto-y align-x-right"]
        8 SETTABLEKS                       R6 R2 K3 ["tag"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K10 [{["Name"] = "Cancel", ["text"], ["size"] = "XSmall", ["isDisabled"], ["onActivated"]}]
       12 GETUPVAL                         R5 3
       13 GETTABLEKS                       R5 R5 K11 ["cancelText"]
       15 SETTABLEKS                       R5 R4 K5 ["text"]
       17 GETUPVAL                         R6 4
       18 NOT                              R5 R6
       19 SETTABLEKS                       R5 R4 K8 ["isDisabled"]
       21 NEWCLOSURE                       R5 P0
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          UPVAL U6
       24 SETTABLEKS                       R5 R4 K9 ["onActivated"]
       26 CALL                             R3 1 1
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K12 ["If"]
       30 DUPTABLE                         R5 K15 [{"when", "Then"}]
       31 GETUPVAL                         R7 7
       32 LOADN                            R8 1
       33 JUMPIFLT                         R8 R7 ; [+2]
       35 LOADB                            R6 0 +1
       36 LOADB                            R6 1
       37 SETTABLEKS                       R6 R5 K13 ["when"]
       39 NEWCLOSURE                       R6 P1
       40 CAPTURE                          UPVAL U0
       41 CAPTURE                          UPVAL U2
       42 CAPTURE                          UPVAL U3
       43 CAPTURE                          UPVAL U8
       44 CAPTURE                          UPVAL U9
       45 CAPTURE                          UPVAL U10
       46 CAPTURE                          UPVAL U11
       47 CAPTURE                          UPVAL U12
       48 CAPTURE                          UPVAL U13
       49 CAPTURE                          UPVAL U6
       50 SETTABLEKS                       R6 R5 K14 ["Then"]
       52 CALL                             R4 1 1
       53 GETUPVAL                         R5 2
       54 DUPTABLE                         R6 K19 [{["Name"] = "Continue", ["text"], ["variant"] = "Emphasis", ["size"] = "XSmall", ["isDisabled"], ["onActivated"]}]
       55 GETUPVAL                         R7 14
       56 SETTABLEKS                       R7 R6 K5 ["text"]
       58 GETUPVAL                         R8 7
       59 GETUPVAL                         R10 11
       60 LENGTH                           R9 R10
       61 JUMPIFNOTLT                      R8 R9 ; [+7]
       63 GETUPVAL                         R8 8
       64 NOT                              R7 R8
       65 JUMPIF                           R7 ; [+5]
       66 GETUPVAL                         R8 15
       67 NOT                              R7 R8
       68 JUMP                             ; [+2]
       69 GETUPVAL                         R8 4
       70 NOT                              R7 R8
       71 SETTABLEKS                       R7 R6 K8 ["isDisabled"]
       73 NEWCLOSURE                       R7 P2
       74 CAPTURE                          UPVAL U9
       75 CAPTURE                          UPVAL U10
       76 CAPTURE                          UPVAL U11
       77 CAPTURE                          UPVAL U12
       78 CAPTURE                          UPVAL U6
       79 CAPTURE                          UPVAL U5
       80 SETTABLEKS                       R7 R6 K9 ["onActivated"]
       82 CALL                             R5 1 -1
       83 SETLIST                          R2 R3 -1 [1]
       85 CALL                             R1 1 -1
       86 CALL                             R0 -1 -1
       87 RETURN                           R0 -1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Put"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K3 [{"text", "linkCallback"}]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K4 ["guidance"]
        8 SETTABLEKS                       R3 R2 K1 ["text"]
       10 GETUPVAL                         R3 3
       11 GETTABLEKS                       R3 R3 K5 ["openLink"]
       13 SETTABLEKS                       R3 R2 K2 ["linkCallback"]
       15 CALL                             R1 1 -1
       16 CALL                             R0 -1 -1
       17 RETURN                           R0 -1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K3 [{[1], ["tag"] = "auto-y size-full-0 text-body-medium text-wrap content-default"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K4 ["guidance"]
        6 SETTABLEKS                       R3 R2 K0 ["Text"]
        8 CALL                             R1 1 -1
        9 CALL                             R0 -1 -1
       10 RETURN                           R0 -1

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 2
        4 LOADK                            R5 K0 ["RobloxGuidance"]
        5 SETTABLEKS                       R5 R2 K1 ["Name"]
        7 GETUPVAL                         R6 2
        8 JUMPIFNOT                        R6 ; [+6]
        9 GETIMPORT                        R5 K4 [UDim2.fromOffset]
       11 LOADN                            R6 360
       12 LOADN                            R7 0
       13 CALL                             R5 2 1
       14 JUMP                             ; [+5]
       15 GETIMPORT                        R5 K6 [UDim2.fromScale]
       17 LOADN                            R6 1
       18 LOADN                            R7 0
       19 CALL                             R5 2 1
       20 SETTABLEKS                       R5 R2 K7 ["Size"]
       22 LOADK                            R5 K8 ["col gap-medium auto-y padding-large radius-large bg-surface-100"]
       23 SETTABLEKS                       R5 R2 K9 ["tag"]
       25 GETUPVAL                         R3 1
       26 NEWTABLE                         R4 1 2
       28 LOADK                            R7 K10 ["row gap-medium size-full-0 auto-y align-y-center"]
       29 SETTABLEKS                       R7 R4 K9 ["tag"]
       31 GETUPVAL                         R5 3
       32 DUPTABLE                         R6 K13 [{["Text"], ["tag"] = "grow auto-y text-heading-small content-emphasis"}]
       33 GETUPVAL                         R7 4
       34 GETTABLEKS                       R7 R7 K14 ["guidanceTitle"]
       36 SETTABLEKS                       R7 R6 K11 ["Text"]
       38 CALL                             R5 1 1
       39 GETUPVAL                         R6 5
       40 DUPTABLE                         R7 K22 [{["Name"], ["icon"] = "icon-regular-x-small", ["variant"] = "Utility", ["size"] = "Large", ["onActivated"]}]
       41 GETUPVAL                         R8 4
       42 GETTABLEKS                       R8 R8 K23 ["guidanceCloseText"]
       44 SETTABLEKS                       R8 R7 K1 ["Name"]
       46 NEWCLOSURE                       R8 P0
       47 CAPTURE                          UPVAL U6
       48 SETTABLEKS                       R8 R7 K21 ["onActivated"]
       50 CALL                             R6 1 -1
       51 SETLIST                          R4 R5 -1 [1]
       53 CALL                             R3 1 1
       54 GETUPVAL                         R4 0
       55 GETTABLEKS                       R4 R4 K24 ["If"]
       57 DUPTABLE                         R5 K27 [{"when", "Then"}]
       58 GETUPVAL                         R7 7
       59 JUMPIFNOTEQKNIL                  R7 ; [+2]
       61 LOADB                            R6 0 +1
       62 LOADB                            R6 1
       63 SETTABLEKS                       R6 R5 K25 ["when"]
       65 NEWCLOSURE                       R6 P1
       66 CAPTURE                          UPVAL U0
       67 CAPTURE                          UPVAL U7
       68 CAPTURE                          UPVAL U4
       69 CAPTURE                          UPVAL U8
       70 SETTABLEKS                       R6 R5 K26 ["Then"]
       72 DUPTABLE                         R6 K29 [{"Else"}]
       73 NEWCLOSURE                       R7 P2
       74 CAPTURE                          UPVAL U0
       75 CAPTURE                          UPVAL U3
       76 CAPTURE                          UPVAL U4
       77 SETTABLEKS                       R7 R6 K28 ["Else"]
       79 CALL                             R4 2 -1
       80 SETLIST                          R2 R3 -1 [1]
       82 CALL                             R1 1 -1
       83 CALL                             R0 -1 -1
       84 RETURN                           R0 -1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 1
        4 LOADK                            R4 K0 ["GuidanceButtonRow"]
        5 SETTABLEKS                       R4 R2 K1 ["Name"]
        7 LOADK                            R4 K2 ["row size-full-0 auto-y align-x-right"]
        8 SETTABLEKS                       R4 R2 K3 ["tag"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K13 [{["Name"], ["icon"] = "icon-regular-book-open", ["isCircular"] = True, ["variant"] = "Standard", ["size"] = "Large", ["onActivated"]}]
       12 GETUPVAL                         R5 3
       13 GETTABLEKS                       R5 R5 K14 ["guidanceButtonText"]
       15 SETTABLEKS                       R5 R4 K1 ["Name"]
       17 NEWCLOSURE                       R5 P0
       18 CAPTURE                          UPVAL U4
       19 SETTABLEKS                       R5 R4 K12 ["onActivated"]
       21 CALL                             R3 1 -1
       22 SETLIST                          R2 R3 -1 [1]
       24 CALL                             R1 1 -1
       25 CALL                             R0 -1 -1
       26 RETURN                           R0 -1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 3
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["id"]
        7 SETTABLEKS                       R6 R2 K1 ["Name"]
        9 GETUPVAL                         R6 3
       10 SETTABLEKS                       R6 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R7 4
       13 JUMPIFNOT                        R7 ; [+6]
       14 GETUPVAL                         R7 5
       15 JUMPIFNOT                        R7 ; [+4]
       16 GETUPVAL                         R7 6
       17 JUMPIFNOT                        R7 ; [+2]
       18 LOADK                            R6 K3 ["row gap-large size-full-0 auto-y"]
       19 JUMP                             ; [+1]
       20 LOADK                            R6 K4 ["col gap-medium size-full-0 auto-y"]
       21 SETTABLEKS                       R6 R2 K5 ["tag"]
       23 NEWCLOSURE                       R6 P0
       24 CAPTURE                          UPVAL U7
       25 SETTABLEKS                       R6 R2 K6 ["onAbsoluteSizeChanged"]
       27 GETUPVAL                         R3 1
       28 NEWTABLE                         R4 2 3
       30 LOADK                            R8 K7 ["TabContent"]
       31 SETTABLEKS                       R8 R4 K1 ["Name"]
       33 GETUPVAL                         R9 4
       34 JUMPIFNOT                        R9 ; [+6]
       35 GETUPVAL                         R9 5
       36 JUMPIFNOT                        R9 ; [+4]
       37 GETUPVAL                         R9 6
       38 JUMPIFNOT                        R9 ; [+2]
       39 LOADK                            R8 K8 ["col gap-medium grow auto-y"]
       40 JUMP                             ; [+1]
       41 LOADK                            R8 K4 ["col gap-medium size-full-0 auto-y"]
       42 SETTABLEKS                       R8 R4 K5 ["tag"]
       44 GETUPVAL                         R5 8
       45 DUPTABLE                         R6 K16 [{["activeTabId"], ["onActivated"], ["size"] = "Large", ["fillBehavior"] = "Fit", ["tabs"]}]
       46 GETUPVAL                         R7 9
       47 SETTABLEKS                       R7 R6 K9 ["activeTabId"]
       49 NEWCLOSURE                       R7 P1
       50 CAPTURE                          UPVAL U10
       51 CAPTURE                          UPVAL U11
       52 CAPTURE                          UPVAL U12
       53 CAPTURE                          UPVAL U13
       54 CAPTURE                          UPVAL U14
       55 SETTABLEKS                       R7 R6 K10 ["onActivated"]
       57 GETUPVAL                         R7 13
       58 SETTABLEKS                       R7 R6 K15 ["tabs"]
       60 CALL                             R5 1 1
       61 GETUPVAL                         R6 0
       62 GETTABLEKS                       R6 R6 K17 ["For"]
       64 DUPTABLE                         R7 K21 [{["items"], ["keyBy"] = "id", ["Each"]}]
       65 GETUPVAL                         R8 15
       66 SETTABLEKS                       R8 R7 K18 ["items"]
       68 NEWCLOSURE                       R8 P2
       69 CAPTURE                          UPVAL U0
       70 CAPTURE                          UPVAL U9
       71 CAPTURE                          UPVAL U1
       72 CAPTURE                          UPVAL U16
       73 SETTABLEKS                       R8 R7 K20 ["Each"]
       75 CALL                             R6 1 1
       76 GETUPVAL                         R7 0
       77 GETTABLEKS                       R7 R7 K22 ["If"]
       79 DUPTABLE                         R8 K25 [{"when", "Then"}]
       80 GETUPVAL                         R9 17
       81 SETTABLEKS                       R9 R8 K23 ["when"]
       83 NEWCLOSURE                       R9 P3
       84 CAPTURE                          UPVAL U0
       85 CAPTURE                          UPVAL U1
       86 CAPTURE                          UPVAL U18
       87 CAPTURE                          UPVAL U2
       88 CAPTURE                          UPVAL U19
       89 CAPTURE                          UPVAL U20
       90 CAPTURE                          UPVAL U14
       91 CAPTURE                          UPVAL U21
       92 CAPTURE                          UPVAL U11
       93 CAPTURE                          UPVAL U12
       94 CAPTURE                          UPVAL U10
       95 CAPTURE                          UPVAL U22
       96 CAPTURE                          UPVAL U9
       97 CAPTURE                          UPVAL U13
       98 CAPTURE                          UPVAL U23
       99 CAPTURE                          UPVAL U24
      100 SETTABLEKS                       R9 R8 K24 ["Then"]
      102 CALL                             R7 1 -1
      103 SETLIST                          R4 R5 -1 [1]
      105 CALL                             R3 1 1
      106 GETUPVAL                         R4 0
      107 GETTABLEKS                       R4 R4 K22 ["If"]
      109 DUPTABLE                         R5 K25 [{"when", "Then"}]
      110 GETUPVAL                         R6 4
      111 JUMPIFNOT                        R6 ; [+1]
      112 GETUPVAL                         R6 6
      113 SETTABLEKS                       R6 R5 K23 ["when"]
      115 NEWCLOSURE                       R6 P4
      116 CAPTURE                          UPVAL U0
      117 CAPTURE                          UPVAL U1
      118 CAPTURE                          UPVAL U5
      119 CAPTURE                          UPVAL U25
      120 CAPTURE                          UPVAL U2
      121 CAPTURE                          UPVAL U26
      122 CAPTURE                          UPVAL U27
      123 CAPTURE                          UPVAL U28
      124 CAPTURE                          UPVAL U20
      125 SETTABLEKS                       R6 R5 K24 ["Then"]
      127 CALL                             R4 1 1
      128 GETUPVAL                         R5 0
      129 GETTABLEKS                       R5 R5 K22 ["If"]
      131 DUPTABLE                         R6 K25 [{"when", "Then"}]
      132 GETUPVAL                         R7 4
      133 JUMPIFNOT                        R7 ; [+2]
      134 GETUPVAL                         R8 6
      135 NOT                              R7 R8
      136 SETTABLEKS                       R7 R6 K23 ["when"]
      138 NEWCLOSURE                       R7 P5
      139 CAPTURE                          UPVAL U0
      140 CAPTURE                          UPVAL U1
      141 CAPTURE                          UPVAL U26
      142 CAPTURE                          UPVAL U2
      143 CAPTURE                          UPVAL U27
      144 SETTABLEKS                       R7 R6 K24 ["Then"]
      146 CALL                             R5 1 -1
      147 SETLIST                          R2 R3 -1 [1]
      149 CALL                             R1 1 -1
      150 CALL                             R0 -1 -1
      151 RETURN                           R0 -1

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K8 [{"Name", "LayoutOrder", "text", "icon", "variant", "size", "isDisabled", "onActivated"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K9 ["id"]
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K1 ["LayoutOrder"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["text"]
       14 SETTABLEKS                       R3 R2 K2 ["text"]
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K3 ["icon"]
       19 SETTABLEKS                       R3 R2 K3 ["icon"]
       21 GETUPVAL                         R3 4
       22 SETTABLEKS                       R3 R2 K4 ["variant"]
       24 GETUPVAL                         R4 2
       25 GETTABLEKS                       R4 R4 K5 ["size"]
       27 ORK                              R3 R4 K10 ["XSmall"]
       28 SETTABLEKS                       R3 R2 K5 ["size"]
       30 GETUPVAL                         R3 5
       31 SETTABLEKS                       R3 R2 K6 ["isDisabled"]
       33 GETUPVAL                         R3 6
       34 SETTABLEKS                       R3 R2 K7 ["onActivated"]
       36 CALL                             R1 1 -1
       37 CALL                             R0 -1 -1
       38 RETURN                           R0 -1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_36:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 CALL                             R2 1 1
        4 NOT                              R1 R2
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K4 [{[1] = "icon-filled-circle-check", ["size"] = 20}]
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 1
        4 LOADK                            R4 K0 ["Status"]
        5 SETTABLEKS                       R4 R2 K1 ["Name"]
        7 LOADK                            R4 K2 ["row auto-xy padding-x-small padding-y-xsmall radius-small bg-shift-100"]
        8 SETTABLEKS                       R4 R2 K3 ["tag"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K5 [{"Text", "tag"}]
       12 GETUPVAL                         R5 3
       13 GETTABLEKS                       R5 R5 K6 ["statusText"]
       15 SETTABLEKS                       R5 R4 K4 ["Text"]
       17 GETUPVAL                         R5 4
       18 SETTABLEKS                       R5 R4 K3 ["tag"]
       20 CALL                             R3 1 -1
       21 SETLIST                          R2 R3 -1 [1]
       23 CALL                             R1 1 -1
       24 CALL                             R0 -1 -1
       25 RETURN                           R0 -1

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K8 [{[1] = "Description", ["LayoutOrder"] = 0, ["text"], ["links"], ["size"], ["textTag"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K9 ["description"]
        6 SETTABLEKS                       R3 R2 K4 ["text"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K5 ["links"]
       11 GETUPVAL                         R3 4
       12 SETTABLEKS                       R3 R2 K6 ["size"]
       14 GETUPVAL                         R3 5
       15 SETTABLEKS                       R3 R2 K7 ["textTag"]
       17 CALL                             R1 1 -1
       18 CALL                             R0 -1 -1
       19 RETURN                           R0 -1

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K6 [{[1] = "Description", ["LayoutOrder"] = 0, ["Text"], ["tag"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K7 ["description"]
        6 SETTABLEKS                       R3 R2 K4 ["Text"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K5 ["tag"]
       11 CALL                             R1 1 -1
       12 CALL                             R0 -1 -1
       13 RETURN                           R0 -1

PROTO_41:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 2
        4 LOADK                            R5 K0 ["Body"]
        5 SETTABLEKS                       R5 R2 K1 ["Name"]
        7 LOADK                            R5 K2 ["col gap-medium size-full-0 auto-y padding-medium"]
        8 SETTABLEKS                       R5 R2 K3 ["tag"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K4 ["If"]
       13 DUPTABLE                         R4 K7 [{"when", "Then"}]
       14 GETUPVAL                         R5 2
       15 JUMPIFNOT                        R5 ; [+1]
       16 GETUPVAL                         R5 3
       17 SETTABLEKS                       R5 R4 K5 ["when"]
       19 NEWCLOSURE                       R5 P0
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          UPVAL U4
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U7
       25 CAPTURE                          UPVAL U8
       26 SETTABLEKS                       R5 R4 K6 ["Then"]
       28 DUPTABLE                         R5 K7 [{"when", "Then"}]
       29 GETUPVAL                         R6 2
       30 SETTABLEKS                       R6 R5 K5 ["when"]
       32 NEWCLOSURE                       R6 P1
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U9
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          UPVAL U10
       37 SETTABLEKS                       R6 R5 K6 ["Then"]
       39 CALL                             R3 2 1
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K8 ["For"]
       43 DUPTABLE                         R5 K13 [{["items"], ["keyBy"] = "id", ["Each"]}]
       44 GETUPVAL                         R6 11
       45 SETTABLEKS                       R6 R5 K9 ["items"]
       47 DUPCLOSURE                       R6 K14 [PROTO_41]
       48 CAPTURE                          UPVAL U0
       49 CAPTURE                          UPVAL U12
       50 SETTABLEKS                       R6 R5 K12 ["Each"]
       52 CALL                             R4 1 -1
       53 SETLIST                          R2 R3 -1 [1]
       55 CALL                             R1 1 -1
       56 CALL                             R0 -1 -1
       57 RETURN                           R0 -1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 3
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["id"]
        7 SETTABLEKS                       R6 R2 K1 ["Name"]
        9 GETUPVAL                         R6 3
       10 SETTABLEKS                       R6 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R7 2
       13 GETTABLEKS                       R7 R7 K4 ["tag"]
       15 ORK                              R6 R7 K3 ["col gap-small size-full-0 auto-y"]
       16 SETTABLEKS                       R6 R2 K4 ["tag"]
       18 GETUPVAL                         R3 1
       19 NEWTABLE                         R4 4 4
       21 LOADK                            R9 K5 ["Header"]
       22 SETTABLEKS                       R9 R4 K1 ["Name"]
       24 LOADK                            R9 K6 ["row gap-medium size-full-0 auto-y align-y-center padding-x-small padding-y-medium"]
       25 SETTABLEKS                       R9 R4 K4 ["tag"]
       27 LOADB                            R9 1
       28 SETTABLEKS                       R9 R4 K7 ["interactiveRow"]
       30 NEWCLOSURE                       R9 P0
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          UPVAL U5
       33 CAPTURE                          UPVAL U6
       34 SETTABLEKS                       R9 R4 K8 ["onActivated"]
       36 GETUPVAL                         R5 7
       37 DUPTABLE                         R6 K12 [{["Name"] = "Title", ["Text"], ["tag"] = "grow auto-y text-heading-small text-wrap text-align-x-left content-emphasis"}]
       38 GETUPVAL                         R7 2
       39 GETTABLEKS                       R7 R7 K13 ["title"]
       41 SETTABLEKS                       R7 R6 K10 ["Text"]
       43 CALL                             R5 1 1
       44 GETUPVAL                         R6 0
       45 GETTABLEKS                       R6 R6 K14 ["If"]
       47 DUPTABLE                         R7 K17 [{"when", "Then"}]
       48 GETUPVAL                         R8 8
       49 SETTABLEKS                       R8 R7 K15 ["when"]
       51 DUPCLOSURE                       R8 K18 [PROTO_37]
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          UPVAL U9
       54 SETTABLEKS                       R8 R7 K16 ["Then"]
       56 CALL                             R6 1 1
       57 GETUPVAL                         R7 0
       58 GETTABLEKS                       R7 R7 K14 ["If"]
       60 DUPTABLE                         R8 K17 [{"when", "Then"}]
       61 GETUPVAL                         R10 2
       62 GETTABLEKS                       R10 R10 K19 ["statusText"]
       64 JUMPIFNOTEQKNIL                  R10 ; [+2]
       66 LOADB                            R9 0 +1
       67 LOADB                            R9 1
       68 SETTABLEKS                       R9 R8 K15 ["when"]
       70 NEWCLOSURE                       R9 P2
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          UPVAL U1
       73 CAPTURE                          UPVAL U7
       74 CAPTURE                          UPVAL U2
       75 CAPTURE                          UPVAL U10
       76 SETTABLEKS                       R9 R8 K16 ["Then"]
       78 CALL                             R7 1 1
       79 GETUPVAL                         R8 9
       80 DUPTABLE                         R9 K23 [{["name"], ["size"] = 20}]
       81 GETUPVAL                         R11 6
       82 JUMPIFNOT                        R11 ; [+2]
       83 LOADK                            R10 K24 ["chevron-small-up"]
       84 JUMP                             ; [+1]
       85 LOADK                            R10 K25 ["chevron-small-down"]
       86 SETTABLEKS                       R10 R9 K20 ["name"]
       88 CALL                             R8 1 -1
       89 SETLIST                          R4 R5 -1 [1]
       91 CALL                             R3 1 1
       92 GETUPVAL                         R4 0
       93 GETTABLEKS                       R4 R4 K14 ["If"]
       95 DUPTABLE                         R5 K17 [{"when", "Then"}]
       96 GETUPVAL                         R6 6
       97 SETTABLEKS                       R6 R5 K15 ["when"]
       99 NEWCLOSURE                       R6 P3
      100 CAPTURE                          UPVAL U0
      101 CAPTURE                          UPVAL U1
      102 CAPTURE                          UPVAL U11
      103 CAPTURE                          UPVAL U12
      104 CAPTURE                          UPVAL U13
      105 CAPTURE                          UPVAL U2
      106 CAPTURE                          UPVAL U14
      107 CAPTURE                          UPVAL U15
      108 CAPTURE                          UPVAL U16
      109 CAPTURE                          UPVAL U7
      110 CAPTURE                          UPVAL U17
      111 CAPTURE                          UPVAL U18
      112 CAPTURE                          UPVAL U19
      113 SETTABLEKS                       R6 R5 K16 ["Then"]
      115 CALL                             R4 1 1
      116 GETUPVAL                         R5 20
      117 NEWTABLE                         R6 0 0
      119 CALL                             R5 1 -1
      120 SETLIST                          R2 R3 -1 [1]
      122 CALL                             R1 1 -1
      123 CALL                             R0 -1 -1
      124 RETURN                           R0 -1

PROTO_44:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 1
        4 GETUPVAL                         R4 2
        5 GETTABLEKS                       R4 R4 K0 ["id"]
        7 SETTABLEKS                       R4 R2 K1 ["Name"]
        9 GETUPVAL                         R4 3
       10 SETTABLEKS                       R4 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R5 2
       13 GETTABLEKS                       R5 R5 K4 ["tag"]
       15 ORK                              R4 R5 K3 ["size-full-0 auto-y"]
       16 SETTABLEKS                       R4 R2 K4 ["tag"]
       18 GETUPVAL                         R3 4
       19 NEWTABLE                         R4 4 1
       21 GETUPVAL                         R6 2
       22 GETTABLEKS                       R6 R6 K5 ["title"]
       24 SETTABLEKS                       R6 R4 K6 ["legend"]
       26 GETUPVAL                         R7 2
       27 GETTABLEKS                       R7 R7 K8 ["size"]
       29 ORK                              R6 R7 K7 ["Medium"]
       30 SETTABLEKS                       R6 R4 K8 ["size"]
       32 GETUPVAL                         R6 2
       33 GETTABLEKS                       R6 R6 K9 ["placement"]
       35 SETTABLEKS                       R6 R4 K9 ["placement"]
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K10 ["For"]
       40 DUPTABLE                         R6 K14 [{["items"], ["keyBy"] = "id", ["Each"]}]
       41 GETUPVAL                         R7 5
       42 SETTABLEKS                       R7 R6 K11 ["items"]
       44 DUPCLOSURE                       R7 K15 [PROTO_44]
       45 CAPTURE                          UPVAL U0
       46 CAPTURE                          UPVAL U6
       47 SETTABLEKS                       R7 R6 K13 ["Each"]
       49 CALL                             R5 1 -1
       50 SETLIST                          R4 R5 -1 [1]
       52 CALL                             R3 1 -1
       53 SETLIST                          R2 R3 -1 [1]
       55 CALL                             R1 1 -1
       56 CALL                             R0 -1 -1
       57 RETURN                           R0 -1

PROTO_46:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_47:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 8 2
        4 GETUPVAL                         R5 2
        5 GETTABLEKS                       R5 R5 K0 ["id"]
        7 SETTABLEKS                       R5 R2 K1 ["Name"]
        9 GETUPVAL                         R5 3
       10 SETTABLEKS                       R5 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R5 4
       13 SETTABLEKS                       R5 R2 K3 ["tag"]
       15 GETUPVAL                         R5 5
       16 GETTABLEKS                       R5 R5 K4 ["webTag"]
       18 SETTABLEKS                       R5 R2 K4 ["webTag"]
       20 GETUPVAL                         R5 5
       21 GETTABLEKS                       R5 R5 K5 ["layout"]
       23 SETTABLEKS                       R5 R2 K5 ["layout"]
       25 GETUPVAL                         R3 6
       26 DUPTABLE                         R4 K9 [{["node"], ["listOrder"] = 1}]
       27 GETUPVAL                         R5 7
       28 SETTABLEKS                       R5 R4 K6 ["node"]
       30 CALL                             R3 1 1
       31 GETUPVAL                         R4 1
       32 NEWTABLE                         R5 8 1
       34 LOADK                            R7 K10 ["Controls"]
       35 SETTABLEKS                       R7 R5 K1 ["Name"]
       37 LOADN                            R7 2
       38 SETTABLEKS                       R7 R5 K2 ["LayoutOrder"]
       40 GETUPVAL                         R8 2
       41 GETTABLEKS                       R8 R8 K11 ["controlsInline"]
       43 JUMPIFNOT                        R8 ; [+2]
       44 LOADK                            R7 K12 ["row gap-medium auto-y align-y-center"]
       45 JUMP                             ; [+1]
       46 LOADK                            R7 K13 ["col gap-small auto-y"]
       47 SETTABLEKS                       R7 R5 K3 ["tag"]
       49 GETUPVAL                         R8 2
       50 GETTABLEKS                       R8 R8 K11 ["controlsInline"]
       52 JUMPIFNOT                        R8 ; [+2]
       53 LOADK                            R7 K14 ["flex flex-wrap items-center gap-medium"]
       54 JUMP                             ; [+3]
       55 GETUPVAL                         R7 8
       56 GETTABLEKS                       R7 R7 K4 ["webTag"]
       58 SETTABLEKS                       R7 R5 K4 ["webTag"]
       60 GETUPVAL                         R7 8
       61 GETTABLEKS                       R7 R7 K15 ["webStyle"]
       63 SETTABLEKS                       R7 R5 K15 ["webStyle"]
       65 GETUPVAL                         R7 8
       66 GETTABLEKS                       R7 R7 K16 ["size"]
       68 SETTABLEKS                       R7 R5 K17 ["Size"]
       70 GETUPVAL                         R6 0
       71 GETTABLEKS                       R6 R6 K18 ["For"]
       73 DUPTABLE                         R7 K22 [{["items"], ["keyBy"] = "id", ["Each"]}]
       74 GETUPVAL                         R8 9
       75 SETTABLEKS                       R8 R7 K19 ["items"]
       77 DUPCLOSURE                       R8 K23 [PROTO_46]
       78 CAPTURE                          UPVAL U0
       79 CAPTURE                          UPVAL U6
       80 SETTABLEKS                       R8 R7 K21 ["Each"]
       82 CALL                             R6 1 -1
       83 SETLIST                          R5 R6 -1 [1]
       85 CALL                             R4 1 -1
       86 SETLIST                          R2 R3 -1 [1]
       88 CALL                             R1 1 -1
       89 CALL                             R0 -1 -1
       90 RETURN                           R0 -1

PROTO_48:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 16 1
        4 GETUPVAL                         R4 2
        5 GETTABLEKS                       R4 R4 K0 ["id"]
        7 SETTABLEKS                       R4 R2 K1 ["Name"]
        9 GETUPVAL                         R4 3
       10 SETTABLEKS                       R4 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K3 ["tag"]
       15 JUMPIF                           R4 ; [+1]
       16 GETUPVAL                         R4 4
       17 SETTABLEKS                       R4 R2 K3 ["tag"]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K4 ["webTag"]
       22 JUMPIF                           R4 ; [+3]
       23 GETUPVAL                         R4 5
       24 GETTABLEKS                       R4 R4 K4 ["webTag"]
       26 SETTABLEKS                       R4 R2 K4 ["webTag"]
       28 GETUPVAL                         R4 5
       29 GETTABLEKS                       R4 R4 K5 ["webStyle"]
       31 SETTABLEKS                       R4 R2 K5 ["webStyle"]
       33 GETUPVAL                         R4 5
       34 GETTABLEKS                       R4 R4 K6 ["layout"]
       36 SETTABLEKS                       R4 R2 K6 ["layout"]
       38 GETUPVAL                         R4 5
       39 GETTABLEKS                       R4 R4 K7 ["size"]
       41 SETTABLEKS                       R4 R2 K8 ["Size"]
       43 GETUPVAL                         R4 6
       44 SETTABLEKS                       R4 R2 K9 ["sizeConstraint"]
       46 GETUPVAL                         R4 7
       47 SETTABLEKS                       R4 R2 K10 ["onActivated"]
       49 LOADB                            R4 1
       50 SETTABLEKS                       R4 R2 K11 ["interactiveRow"]
       52 GETUPVAL                         R3 0
       53 GETTABLEKS                       R3 R3 K12 ["For"]
       55 DUPTABLE                         R4 K16 [{["items"], ["keyBy"] = "id", ["Each"]}]
       56 GETUPVAL                         R5 8
       57 SETTABLEKS                       R5 R4 K13 ["items"]
       59 DUPCLOSURE                       R5 K17 [PROTO_48]
       60 CAPTURE                          UPVAL U0
       61 CAPTURE                          UPVAL U9
       62 SETTABLEKS                       R5 R4 K15 ["Each"]
       64 CALL                             R3 1 -1
       65 SETLIST                          R2 R3 -1 [1]
       67 CALL                             R1 1 -1
       68 CALL                             R0 -1 -1
       69 RETURN                           R0 -1

PROTO_50:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 8 1
        4 GETUPVAL                         R4 2
        5 GETTABLEKS                       R4 R4 K0 ["id"]
        7 SETTABLEKS                       R4 R2 K1 ["Name"]
        9 GETUPVAL                         R4 3
       10 SETTABLEKS                       R4 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K3 ["tag"]
       15 JUMPIF                           R4 ; [+1]
       16 GETUPVAL                         R4 4
       17 SETTABLEKS                       R4 R2 K3 ["tag"]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K4 ["webTag"]
       22 JUMPIF                           R4 ; [+3]
       23 GETUPVAL                         R4 5
       24 GETTABLEKS                       R4 R4 K4 ["webTag"]
       26 SETTABLEKS                       R4 R2 K4 ["webTag"]
       28 GETUPVAL                         R4 5
       29 GETTABLEKS                       R4 R4 K5 ["webStyle"]
       31 SETTABLEKS                       R4 R2 K5 ["webStyle"]
       33 GETUPVAL                         R4 5
       34 GETTABLEKS                       R4 R4 K6 ["layout"]
       36 SETTABLEKS                       R4 R2 K6 ["layout"]
       38 GETUPVAL                         R4 5
       39 GETTABLEKS                       R4 R4 K7 ["size"]
       41 SETTABLEKS                       R4 R2 K8 ["Size"]
       43 GETUPVAL                         R4 6
       44 SETTABLEKS                       R4 R2 K9 ["sizeConstraint"]
       46 GETUPVAL                         R3 0
       47 GETTABLEKS                       R3 R3 K10 ["For"]
       49 DUPTABLE                         R4 K14 [{["items"], ["keyBy"] = "id", ["Each"]}]
       50 GETUPVAL                         R5 7
       51 SETTABLEKS                       R5 R4 K11 ["items"]
       53 DUPCLOSURE                       R5 K15 [PROTO_50]
       54 CAPTURE                          UPVAL U0
       55 CAPTURE                          UPVAL U8
       56 SETTABLEKS                       R5 R4 K13 ["Each"]
       58 CALL                             R3 1 -1
       59 SETLIST                          R2 R3 -1 [1]
       61 CALL                             R1 1 -1
       62 CALL                             R0 -1 -1
       63 RETURN                           R0 -1

PROTO_52:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["If"]
        3 DUPTABLE                         R1 K3 [{"when", "Then"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["when"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          UPVAL U7
       15 CAPTURE                          UPVAL U8
       16 CAPTURE                          UPVAL U9
       17 CAPTURE                          UPVAL U10
       18 SETTABLEKS                       R2 R1 K2 ["Then"]
       20 DUPTABLE                         R2 K5 [{"Else"}]
       21 NEWCLOSURE                       R3 P1
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U5
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U7
       29 CAPTURE                          UPVAL U9
       30 CAPTURE                          UPVAL U10
       31 SETTABLEKS                       R3 R2 K4 ["Else"]
       33 CALL                             R0 2 -1
       34 RETURN                           R0 -1

PROTO_53:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{[1] = "Title", ["Text"], ["webTag"], ["tag"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K6 ["title"]
        6 SETTABLEKS                       R3 R2 K2 ["Text"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K7 ["webTitleTag"]
       11 SETTABLEKS                       R3 R2 K3 ["webTag"]
       13 GETUPVAL                         R3 3
       14 SETTABLEKS                       R3 R2 K4 ["tag"]
       16 CALL                             R1 1 -1
       17 CALL                             R0 -1 -1
       18 RETURN                           R0 -1

PROTO_54:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Put"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K3 [{"text", "linkCallback"}]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K4 ["description"]
        8 SETTABLEKS                       R3 R2 K1 ["text"]
       10 GETUPVAL                         R3 3
       11 GETTABLEKS                       R3 R3 K5 ["openLink"]
       13 SETTABLEKS                       R3 R2 K2 ["linkCallback"]
       15 CALL                             R1 1 -1
       16 CALL                             R0 -1 -1
       17 RETURN                           R0 -1

PROTO_55:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K10 [{[1] = "Description", ["text"], ["links"], ["size"], ["useDeclaredSize"], ["textTag"], ["webTextTag"], ["linkColor"], ["linkUnderline"]}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K11 ["description"]
        6 SETTABLEKS                       R3 R2 K2 ["text"]
        8 GETUPVAL                         R3 3
        9 SETTABLEKS                       R3 R2 K3 ["links"]
       11 GETUPVAL                         R3 4
       12 SETTABLEKS                       R3 R2 K4 ["size"]
       14 GETUPVAL                         R3 5
       15 SETTABLEKS                       R3 R2 K5 ["useDeclaredSize"]
       17 GETUPVAL                         R3 6
       18 SETTABLEKS                       R3 R2 K6 ["textTag"]
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K12 ["webDescriptionTag"]
       23 SETTABLEKS                       R3 R2 K7 ["webTextTag"]
       25 GETUPVAL                         R3 2
       26 GETTABLEKS                       R3 R3 K13 ["descriptionLinkColor"]
       28 SETTABLEKS                       R3 R2 K8 ["linkColor"]
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K14 ["descriptionLinkUnderline"]
       33 SETTABLEKS                       R3 R2 K9 ["linkUnderline"]
       35 CALL                             R1 1 -1
       36 CALL                             R0 -1 -1
       37 RETURN                           R0 -1

PROTO_56:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K4 [{"Name", "Text", "webTag", "tag"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["Name"]
        6 GETUPVAL                         R3 3
        7 GETTABLEKS                       R3 R3 K5 ["description"]
        9 SETTABLEKS                       R3 R2 K1 ["Text"]
       11 GETUPVAL                         R3 3
       12 GETTABLEKS                       R3 R3 K6 ["webDescriptionTag"]
       14 SETTABLEKS                       R3 R2 K2 ["webTag"]
       16 GETUPVAL                         R3 4
       17 SETTABLEKS                       R3 R2 K3 ["tag"]
       19 CALL                             R1 1 -1
       20 CALL                             R0 -1 -1
       21 RETURN                           R0 -1

PROTO_57:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 1
        4 LOADN                            R4 -1
        5 SETTABLEKS                       R4 R2 K0 ["LayoutOrder"]
        7 LOADK                            R4 K1 ["col size-full-0 auto-y"]
        8 SETTABLEKS                       R4 R2 K2 ["tag"]
       10 GETUPVAL                         R3 2
       11 GETUPVAL                         R4 3
       12 CALL                             R3 1 -1
       13 SETLIST                          R2 R3 -1 [1]
       15 CALL                             R1 1 -1
       16 CALL                             R0 -1 -1
       17 RETURN                           R0 -1

PROTO_58:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{[1] = "FieldError", ["Text"], ["tag"] = "auto-y size-full-0 text-caption-small text-wrap content-action-alert"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K6 ["errorText"]
        6 SETTABLEKS                       R3 R2 K2 ["Text"]
        8 CALL                             R1 1 -1
        9 CALL                             R0 -1 -1
       10 RETURN                           R0 -1

PROTO_59:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_60:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 8 3
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["id"]
        7 SETTABLEKS                       R6 R2 K1 ["Name"]
        9 GETUPVAL                         R6 3
       10 SETTABLEKS                       R6 R2 K2 ["LayoutOrder"]
       12 GETUPVAL                         R6 2
       13 GETTABLEKS                       R6 R6 K3 ["tag"]
       15 JUMPIF                           R6 ; [+1]
       16 GETUPVAL                         R6 4
       17 SETTABLEKS                       R6 R2 K3 ["tag"]
       19 GETUPVAL                         R6 2
       20 GETTABLEKS                       R6 R6 K4 ["webTag"]
       22 JUMPIF                           R6 ; [+3]
       23 GETUPVAL                         R6 5
       24 GETTABLEKS                       R6 R6 K4 ["webTag"]
       26 SETTABLEKS                       R6 R2 K4 ["webTag"]
       28 GETUPVAL                         R6 5
       29 GETTABLEKS                       R6 R6 K5 ["webStyle"]
       31 SETTABLEKS                       R6 R2 K5 ["webStyle"]
       33 GETUPVAL                         R6 5
       34 GETTABLEKS                       R6 R6 K6 ["layout"]
       36 SETTABLEKS                       R6 R2 K6 ["layout"]
       38 GETUPVAL                         R6 5
       39 GETTABLEKS                       R6 R6 K7 ["size"]
       41 SETTABLEKS                       R6 R2 K8 ["Size"]
       43 GETUPVAL                         R3 0
       44 GETTABLEKS                       R3 R3 K9 ["If"]
       46 DUPTABLE                         R4 K12 [{"when", "Then"}]
       47 GETUPVAL                         R5 6
       48 SETTABLEKS                       R5 R4 K10 ["when"]
       50 NEWCLOSURE                       R5 P0
       51 CAPTURE                          UPVAL U0
       52 CAPTURE                          UPVAL U7
       53 CAPTURE                          UPVAL U2
       54 CAPTURE                          UPVAL U8
       55 SETTABLEKS                       R5 R4 K11 ["Then"]
       57 CALL                             R3 1 1
       58 GETUPVAL                         R4 0
       59 GETTABLEKS                       R4 R4 K9 ["If"]
       61 DUPTABLE                         R5 K12 [{"when", "Then"}]
       62 GETUPVAL                         R6 9
       63 JUMPIFNOT                        R6 ; [+1]
       64 GETUPVAL                         R6 10
       65 SETTABLEKS                       R6 R5 K10 ["when"]
       67 NEWCLOSURE                       R6 P1
       68 CAPTURE                          UPVAL U0
       69 CAPTURE                          UPVAL U11
       70 CAPTURE                          UPVAL U2
       71 CAPTURE                          UPVAL U12
       72 SETTABLEKS                       R6 R5 K11 ["Then"]
       74 DUPTABLE                         R6 K12 [{"when", "Then"}]
       75 GETUPVAL                         R7 9
       76 JUMPIFNOT                        R7 ; [+1]
       77 GETUPVAL                         R7 13
       78 SETTABLEKS                       R7 R6 K10 ["when"]
       80 NEWCLOSURE                       R7 P2
       81 CAPTURE                          UPVAL U0
       82 CAPTURE                          UPVAL U14
       83 CAPTURE                          UPVAL U2
       84 CAPTURE                          UPVAL U15
       85 CAPTURE                          UPVAL U16
       86 CAPTURE                          UPVAL U17
       87 CAPTURE                          UPVAL U18
       88 SETTABLEKS                       R7 R6 K11 ["Then"]
       90 DUPTABLE                         R7 K12 [{"when", "Then"}]
       91 GETUPVAL                         R8 9
       92 SETTABLEKS                       R8 R7 K10 ["when"]
       94 NEWCLOSURE                       R8 P3
       95 CAPTURE                          UPVAL U0
       96 CAPTURE                          UPVAL U7
       97 CAPTURE                          UPVAL U19
       98 CAPTURE                          UPVAL U2
       99 CAPTURE                          UPVAL U20
      100 SETTABLEKS                       R8 R7 K11 ["Then"]
      102 CALL                             R4 3 1
      103 GETUPVAL                         R5 1
      104 NEWTABLE                         R6 2 3
      106 LOADK                            R10 K13 ["Fields"]
      107 SETTABLEKS                       R10 R6 K1 ["Name"]
      109 GETUPVAL                         R10 21
      110 SETTABLEKS                       R10 R6 K3 ["tag"]
      112 GETUPVAL                         R7 0
      113 GETTABLEKS                       R7 R7 K9 ["If"]
      115 DUPTABLE                         R8 K12 [{"when", "Then"}]
      116 GETUPVAL                         R10 22
      117 NOT                              R9 R10
      118 SETTABLEKS                       R9 R8 K10 ["when"]
      120 NEWCLOSURE                       R9 P4
      121 CAPTURE                          UPVAL U0
      122 CAPTURE                          UPVAL U1
      123 CAPTURE                          UPVAL U23
      124 CAPTURE                          UPVAL U24
      125 SETTABLEKS                       R9 R8 K11 ["Then"]
      127 CALL                             R7 1 1
      128 GETUPVAL                         R8 0
      129 GETTABLEKS                       R8 R8 K9 ["If"]
      131 DUPTABLE                         R9 K12 [{"when", "Then"}]
      132 GETUPVAL                         R10 25
      133 SETTABLEKS                       R10 R9 K10 ["when"]
      135 NEWCLOSURE                       R10 P5
      136 CAPTURE                          UPVAL U0
      137 CAPTURE                          UPVAL U7
      138 CAPTURE                          UPVAL U2
      139 SETTABLEKS                       R10 R9 K11 ["Then"]
      141 CALL                             R8 1 1
      142 GETUPVAL                         R9 0
      143 GETTABLEKS                       R9 R9 K14 ["For"]
      145 DUPTABLE                         R10 K18 [{["items"], ["keyBy"] = "id", ["Each"]}]
      146 GETUPVAL                         R11 26
      147 SETTABLEKS                       R11 R10 K15 ["items"]
      149 DUPCLOSURE                       R11 K19 [PROTO_59]
      150 CAPTURE                          UPVAL U0
      151 CAPTURE                          UPVAL U27
      152 SETTABLEKS                       R11 R10 K17 ["Each"]
      154 CALL                             R9 1 -1
      155 SETLIST                          R6 R7 -1 [1]
      157 CALL                             R5 1 -1
      158 SETLIST                          R2 R3 -1 [1]
      160 CALL                             R1 1 -1
      161 CALL                             R0 -1 -1
      162 RETURN                           R0 -1

PROTO_61:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["If"]
        3 DUPTABLE                         R1 K3 [{"when", "Then"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["when"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 SETTABLEKS                       R2 R1 K2 ["Then"]
       15 DUPTABLE                         R2 K3 [{"when", "Then"}]
       16 GETUPVAL                         R3 6
       17 SETTABLEKS                       R3 R2 K1 ["when"]
       19 NEWCLOSURE                       R3 P1
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          UPVAL U7
       22 CAPTURE                          UPVAL U4
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          UPVAL U8
       25 CAPTURE                          UPVAL U9
       26 SETTABLEKS                       R3 R2 K2 ["Then"]
       28 DUPTABLE                         R3 K3 [{"when", "Then"}]
       29 GETUPVAL                         R4 10
       30 SETTABLEKS                       R4 R3 K1 ["when"]
       32 NEWCLOSURE                       R4 P2
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U11
       35 CAPTURE                          UPVAL U4
       36 SETTABLEKS                       R4 R3 K2 ["Then"]
       38 DUPTABLE                         R4 K3 [{"when", "Then"}]
       39 GETUPVAL                         R5 12
       40 SETTABLEKS                       R5 R4 K1 ["when"]
       42 NEWCLOSURE                       R5 P3
       43 CAPTURE                          UPVAL U0
       44 CAPTURE                          UPVAL U13
       45 CAPTURE                          UPVAL U3
       46 CAPTURE                          UPVAL U4
       47 SETTABLEKS                       R5 R4 K2 ["Then"]
       49 DUPTABLE                         R5 K3 [{"when", "Then"}]
       50 GETUPVAL                         R6 14
       51 SETTABLEKS                       R6 R5 K1 ["when"]
       53 NEWCLOSURE                       R6 P4
       54 CAPTURE                          UPVAL U0
       55 CAPTURE                          UPVAL U15
       56 CAPTURE                          UPVAL U4
       57 CAPTURE                          UPVAL U16
       58 CAPTURE                          UPVAL U17
       59 CAPTURE                          UPVAL U3
       60 CAPTURE                          UPVAL U9
       61 CAPTURE                          UPVAL U18
       62 CAPTURE                          UPVAL U19
       63 CAPTURE                          UPVAL U20
       64 CAPTURE                          UPVAL U8
       65 SETTABLEKS                       R6 R5 K2 ["Then"]
       67 DUPTABLE                         R6 K3 [{"when", "Then"}]
       68 GETUPVAL                         R7 21
       69 SETTABLEKS                       R7 R6 K1 ["when"]
       71 NEWCLOSURE                       R7 P5
       72 CAPTURE                          UPVAL U0
       73 CAPTURE                          UPVAL U22
       74 CAPTURE                          UPVAL U3
       75 CAPTURE                          UPVAL U4
       76 CAPTURE                          UPVAL U23
       77 CAPTURE                          UPVAL U24
       78 CAPTURE                          UPVAL U25
       79 CAPTURE                          UPVAL U26
       80 CAPTURE                          UPVAL U27
       81 CAPTURE                          UPVAL U28
       82 CAPTURE                          UPVAL U8
       83 CAPTURE                          UPVAL U29
       84 CAPTURE                          UPVAL U30
       85 CAPTURE                          UPVAL U31
       86 CAPTURE                          UPVAL U32
       87 CAPTURE                          UPVAL U33
       88 CAPTURE                          UPVAL U34
       89 CAPTURE                          UPVAL U35
       90 CAPTURE                          UPVAL U20
       91 CAPTURE                          UPVAL U36
       92 CAPTURE                          UPVAL U9
       93 CAPTURE                          UPVAL U37
       94 CAPTURE                          UPVAL U38
       95 CAPTURE                          UPVAL U39
       96 CAPTURE                          UPVAL U40
       97 CAPTURE                          UPVAL U2
       98 CAPTURE                          UPVAL U41
       99 CAPTURE                          UPVAL U42
      100 CAPTURE                          UPVAL U43
      101 SETTABLEKS                       R7 R6 K2 ["Then"]
      103 DUPTABLE                         R7 K3 [{"when", "Then"}]
      104 GETUPVAL                         R8 44
      105 SETTABLEKS                       R8 R7 K1 ["when"]
      107 NEWCLOSURE                       R8 P6
      108 CAPTURE                          UPVAL U0
      109 CAPTURE                          UPVAL U20
      110 CAPTURE                          UPVAL U3
      111 CAPTURE                          UPVAL U4
      112 CAPTURE                          UPVAL U45
      113 CAPTURE                          UPVAL U46
      114 CAPTURE                          UPVAL U47
      115 SETTABLEKS                       R8 R7 K2 ["Then"]
      117 DUPTABLE                         R8 K3 [{"when", "Then"}]
      118 GETUPVAL                         R9 48
      119 SETTABLEKS                       R9 R8 K1 ["when"]
      121 NEWCLOSURE                       R9 P7
      122 CAPTURE                          UPVAL U0
      123 CAPTURE                          UPVAL U49
      124 CAPTURE                          UPVAL U50
      125 SETTABLEKS                       R9 R8 K2 ["Then"]
      127 DUPTABLE                         R9 K3 [{"when", "Then"}]
      128 GETUPVAL                         R10 51
      129 SETTABLEKS                       R10 R9 K1 ["when"]
      131 NEWCLOSURE                       R10 P8
      132 CAPTURE                          UPVAL U0
      133 CAPTURE                          UPVAL U22
      134 CAPTURE                          UPVAL U3
      135 CAPTURE                          UPVAL U4
      136 CAPTURE                          UPVAL U52
      137 CAPTURE                          UPVAL U8
      138 CAPTURE                          UPVAL U53
      139 CAPTURE                          UPVAL U2
      140 CAPTURE                          UPVAL U54
      141 CAPTURE                          UPVAL U13
      142 CAPTURE                          UPVAL U55
      143 CAPTURE                          UPVAL U56
      144 CAPTURE                          UPVAL U57
      145 CAPTURE                          UPVAL U58
      146 CAPTURE                          UPVAL U59
      147 CAPTURE                          UPVAL U60
      148 CAPTURE                          UPVAL U61
      149 CAPTURE                          UPVAL U62
      150 CAPTURE                          UPVAL U33
      151 CAPTURE                          UPVAL U34
      152 CAPTURE                          UPVAL U11
      153 SETTABLEKS                       R10 R9 K2 ["Then"]
      155 DUPTABLE                         R10 K3 [{"when", "Then"}]
      156 GETUPVAL                         R11 63
      157 SETTABLEKS                       R11 R10 K1 ["when"]
      159 NEWCLOSURE                       R11 P9
      160 CAPTURE                          UPVAL U0
      161 CAPTURE                          UPVAL U22
      162 CAPTURE                          UPVAL U3
      163 CAPTURE                          UPVAL U4
      164 CAPTURE                          UPVAL U64
      165 CAPTURE                          UPVAL U33
      166 CAPTURE                          UPVAL U34
      167 SETTABLEKS                       R11 R10 K2 ["Then"]
      169 DUPTABLE                         R11 K3 [{"when", "Then"}]
      170 LOADB                            R12 0
      171 GETUPVAL                         R13 3
      172 GETTABLEKS                       R13 R13 K4 ["variant"]
      174 JUMPIFNOTEQKS                    R13 K5 ["settingsRow"] ; [+2]
      176 GETUPVAL                         R12 65
      177 SETTABLEKS                       R12 R11 K1 ["when"]
      179 NEWCLOSURE                       R12 P10
      180 CAPTURE                          UPVAL U0
      181 CAPTURE                          UPVAL U22
      182 CAPTURE                          UPVAL U3
      183 CAPTURE                          UPVAL U4
      184 CAPTURE                          UPVAL U66
      185 CAPTURE                          UPVAL U67
      186 CAPTURE                          UPVAL U34
      187 CAPTURE                          UPVAL U68
      188 CAPTURE                          UPVAL U69
      189 CAPTURE                          UPVAL U33
      190 SETTABLEKS                       R12 R11 K2 ["Then"]
      192 DUPTABLE                         R12 K3 [{"when", "Then"}]
      193 GETUPVAL                         R13 70
      194 SETTABLEKS                       R13 R12 K1 ["when"]
      196 NEWCLOSURE                       R13 P11
      197 CAPTURE                          UPVAL U0
      198 CAPTURE                          UPVAL U71
      199 CAPTURE                          UPVAL U22
      200 CAPTURE                          UPVAL U3
      201 CAPTURE                          UPVAL U4
      202 CAPTURE                          UPVAL U66
      203 CAPTURE                          UPVAL U67
      204 CAPTURE                          UPVAL U72
      205 CAPTURE                          UPVAL U47
      206 CAPTURE                          UPVAL U33
      207 CAPTURE                          UPVAL U34
      208 SETTABLEKS                       R13 R12 K2 ["Then"]
      210 DUPTABLE                         R13 K7 [{"Else"}]
      211 NEWCLOSURE                       R14 P12
      212 CAPTURE                          UPVAL U0
      213 CAPTURE                          UPVAL U22
      214 CAPTURE                          UPVAL U3
      215 CAPTURE                          UPVAL U4
      216 CAPTURE                          UPVAL U66
      217 CAPTURE                          UPVAL U67
      218 CAPTURE                          UPVAL U65
      219 CAPTURE                          UPVAL U2
      220 CAPTURE                          UPVAL U73
      221 CAPTURE                          UPVAL U74
      222 CAPTURE                          UPVAL U75
      223 CAPTURE                          UPVAL U43
      224 CAPTURE                          UPVAL U9
      225 CAPTURE                          UPVAL U57
      226 CAPTURE                          UPVAL U58
      227 CAPTURE                          UPVAL U59
      228 CAPTURE                          UPVAL U76
      229 CAPTURE                          UPVAL U77
      230 CAPTURE                          UPVAL U78
      231 CAPTURE                          UPVAL U79
      232 CAPTURE                          UPVAL U80
      233 CAPTURE                          UPVAL U81
      234 CAPTURE                          UPVAL U82
      235 CAPTURE                          UPVAL U49
      236 CAPTURE                          UPVAL U50
      237 CAPTURE                          UPVAL U83
      238 CAPTURE                          UPVAL U33
      239 CAPTURE                          UPVAL U34
      240 SETTABLEKS                       R14 R13 K6 ["Else"]
      242 CALL                             R0 13 -1
      243 RETURN                           R0 -1

PROTO_62:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMetrics"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["provide"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["Context"]
       10 CALL                             R2 1 1
       11 CALL                             R2 0 1
       12 GETTABLEKS                       R4 R0 K3 ["node"]
       14 OR                               R3 R4 R0
       15 GETUPVAL                         R4 3
       16 GETTABLEKS                       R4 R4 K4 ["live"]
       18 MOVE                             R5 R3
       19 CALL                             R4 1 1
       20 GETUPVAL                         R5 4
       21 GETTABLEKS                       R6 R4 K5 ["layoutOrder"]
       23 JUMPIF                           R6 ; [+2]
       24 GETTABLEKS                       R6 R0 K6 ["listOrder"]
       26 CALL                             R5 1 1
       27 GETUPVAL                         R6 1
       28 GETTABLEKS                       R6 R6 K7 ["store"]
       30 DUPTABLE                         R7 K9 [{"children"}]
       31 NEWTABLE                         R8 0 0
       33 SETTABLEKS                       R8 R7 K8 ["children"]
       35 CALL                             R6 1 1
       36 GETUPVAL                         R7 1
       37 GETTABLEKS                       R7 R7 K10 ["effect"]
       39 NEWCLOSURE                       R8 P0
       40 CAPTURE                          VAL R6
       41 CAPTURE                          UPVAL U1
       42 CAPTURE                          VAL R3
       43 CALL                             R7 1 0
       44 GETTABLEKS                       R7 R6 K8 ["children"]
       46 GETUPVAL                         R8 4
       47 GETTABLEKS                       R10 R4 K12 ["type"]
       49 ORK                              R9 R10 K11 ["section"]
       50 CALL                             R8 1 1
       51 GETUPVAL                         R9 4
       52 JUMPIFEQKS                       R8 K13 ["tabs"] ; [+2]
       54 LOADB                            R10 0 +1
       55 LOADB                            R10 1
       56 CALL                             R9 1 1
       57 GETUPVAL                         R10 4
       58 LOADB                            R11 1
       59 GETTABLEKS                       R12 R4 K14 ["when"]
       61 JUMPIFEQKNIL                     R12 ; [+3]
       63 GETTABLEKS                       R11 R4 K14 ["when"]
       65 CALL                             R10 1 1
       66 GETUPVAL                         R11 4
       67 JUMPIFEQKS                       R8 K15 ["text"] ; [+2]
       69 LOADB                            R12 0 +1
       70 LOADB                            R12 1
       71 CALL                             R11 1 1
       72 GETUPVAL                         R12 4
       73 JUMPIFEQKS                       R8 K16 ["icon"] ; [+2]
       75 LOADB                            R13 0 +1
       76 LOADB                            R13 1
       77 CALL                             R12 1 1
       78 GETUPVAL                         R13 4
       79 JUMPIFEQKS                       R8 K17 ["divider"] ; [+2]
       81 LOADB                            R14 0 +1
       82 LOADB                            R14 1
       83 CALL                             R13 1 1
       84 GETUPVAL                         R14 4
       85 JUMPIFEQKS                       R8 K18 ["table"] ; [+2]
       87 LOADB                            R15 0 +1
       88 LOADB                            R15 1
       89 CALL                             R14 1 1
       90 GETUPVAL                         R15 4
       91 JUMPIFEQKS                       R8 K19 ["menu"] ; [+2]
       93 LOADB                            R16 0 +1
       94 LOADB                            R16 1
       95 CALL                             R15 1 1
       96 GETUPVAL                         R16 4
       97 JUMPIFEQKS                       R8 K20 ["button"] ; [+2]
       99 LOADB                            R17 0 +1
      100 LOADB                            R17 1
      101 CALL                             R16 1 1
      102 GETUPVAL                         R17 4
      103 JUMPIFEQKS                       R8 K21 ["media"] ; [+2]
      105 LOADB                            R18 0 +1
      106 LOADB                            R18 1
      107 CALL                             R17 1 1
      108 GETUPVAL                         R18 4
      109 JUMPIFEQKS                       R8 K11 ["section"] ; [+2]
      111 LOADB                            R19 0 +1
      112 LOADB                            R19 1
      113 CALL                             R18 1 1
      114 GETUPVAL                         R19 4
      115 MOVE                             R20 R18
      116 JUMPIFNOT                        R20 ; [+6]
      117 GETTABLEKS                       R21 R4 K22 ["variant"]
      119 JUMPIFEQKS                       R21 K23 ["accordion"] ; [+2]
      121 LOADB                            R20 0 +1
      122 LOADB                            R20 1
      123 CALL                             R19 1 1
      124 GETUPVAL                         R20 4
      125 MOVE                             R21 R18
      126 JUMPIFNOT                        R21 ; [+6]
      127 GETTABLEKS                       R22 R4 K22 ["variant"]
      129 JUMPIFEQKS                       R22 K24 ["checkboxGroup"] ; [+2]
      131 LOADB                            R21 0 +1
      132 LOADB                            R21 1
      133 CALL                             R20 1 1
      134 GETUPVAL                         R21 4
      135 LOADB                            R22 0
      136 GETTABLEKS                       R23 R4 K25 ["title"]
      138 JUMPIFEQKNIL                     R23 ; [+7]
      140 GETTABLEKS                       R23 R4 K25 ["title"]
      142 JUMPIFNOTEQKS                    R23 K26 [""] ; [+2]
      144 LOADB                            R22 0 +1
      145 LOADB                            R22 1
      146 CALL                             R21 1 1
      147 GETUPVAL                         R22 4
      148 LOADB                            R23 0
      149 GETTABLEKS                       R24 R4 K27 ["description"]
      151 JUMPIFEQKNIL                     R24 ; [+7]
      153 GETTABLEKS                       R24 R4 K27 ["description"]
      155 JUMPIFNOTEQKS                    R24 K26 [""] ; [+2]
      157 LOADB                            R23 0 +1
      158 LOADB                            R23 1
      159 CALL                             R22 1 1
      160 GETUPVAL                         R23 4
      161 MOVE                             R24 R22
      162 JUMPIFNOT                        R24 ; [+13]
      163 LOADB                            R24 0
      164 JUMPIFEQKS                       R8 K28 ["textbox"] ; [+11]
      166 LOADB                            R24 0
      167 JUMPIFEQKS                       R8 K29 ["textarea"] ; [+8]
      169 LOADB                            R24 0
      170 JUMPIFEQKS                       R8 K30 ["number"] ; [+5]
      172 JUMPIFNOTEQKS                    R8 K31 ["robux"] ; [+2]
      174 LOADB                            R24 0 +1
      175 LOADB                            R24 1
      176 CALL                             R23 1 1
      177 GETUPVAL                         R24 4
      178 MOVE                             R25 R18
      179 JUMPIFNOT                        R25 ; [+3]
      180 NOT                              R25 R21
      181 JUMPIFNOT                        R25 ; [+1]
      182 NOT                              R25 R22
      183 CALL                             R24 1 1
      184 GETUPVAL                         R25 4
      185 MOVE                             R26 R1
      186 GETTABLEKS                       R27 R4 K22 ["variant"]
      188 GETTABLEKS                       R28 R4 K32 ["controlWidth"]
      190 CALL                             R26 2 -1
      191 CALL                             R25 -1 1
      192 GETUPVAL                         R26 4
      193 MOVE                             R27 R1
      194 LOADK                            R28 K33 ["settingsControl"]
      195 GETTABLEKS                       R29 R4 K32 ["controlWidth"]
      197 CALL                             R27 2 -1
      198 CALL                             R26 -1 1
      199 GETUPVAL                         R27 4
      200 GETUPVAL                         R28 3
      201 GETTABLEKS                       R28 R28 K34 ["settingsDetails"]
      203 GETTABLEKS                       R30 R4 K36 ["id"]
      205 ORK                              R29 R30 K35 ["Row"]
      206 GETTABLEKS                       R30 R4 K25 ["title"]
      208 GETTABLEKS                       R31 R4 K27 ["description"]
      210 GETTABLEKS                       R32 R4 K37 ["descriptionLinks"]
      212 GETTABLEKS                       R33 R4 K32 ["controlWidth"]
      214 GETTABLEKS                       R34 R4 K38 ["details"]
      216 CALL                             R28 6 -1
      217 CALL                             R27 -1 1
      218 GETUPVAL                         R28 4
      219 GETTABLEKS                       R30 R4 K39 ["maxWidth"]
      221 JUMPIFEQKNIL                     R30 ; [+11]
      223 DUPTABLE                         R29 K41 [{"MaxSize"}]
      224 GETIMPORT                        R30 K44 [Vector2.new]
      226 GETTABLEKS                       R31 R4 K39 ["maxWidth"]
      228 LOADN                            R32 10000
      229 CALL                             R30 2 1
      230 SETTABLEKS                       R30 R29 K40 ["MaxSize"]
      232 JUMP                             ; [+1]
      233 LOADNIL                          R29
      234 CALL                             R28 1 1
      235 GETUPVAL                         R29 4
      236 MOVE                             R30 R24
      237 JUMPIFNOT                        R30 ; [+11]
      238 LOADB                            R30 1
      239 GETTABLEKS                       R31 R4 K45 ["action"]
      241 JUMPIFNOTEQKNIL                  R31 ; [+7]
      243 GETTABLEKS                       R31 R4 K46 ["href"]
      245 JUMPIFNOTEQKNIL                  R31 ; [+2]
      247 LOADB                            R30 0 +1
      248 LOADB                            R30 1
      249 CALL                             R29 1 1
      250 GETUPVAL                         R30 4
      251 GETTABLEKS                       R31 R4 K45 ["action"]
      253 JUMPIF                           R31 ; [+4]
      254 GETTABLEKS                       R31 R4 K36 ["id"]
      256 JUMPIF                           R31 ; [+1]
      257 LOADK                            R31 K26 [""]
      258 CALL                             R30 1 1
      259 GETUPVAL                         R31 4
      260 GETTABLEKS                       R33 R4 K22 ["variant"]
      262 JUMPIFNOTEQKS                    R33 K47 ["emphasis"] ; [+3]
      264 LOADK                            R32 K48 ["Emphasis"]
      265 JUMP                             ; [+12]
      266 GETTABLEKS                       R33 R4 K22 ["variant"]
      268 JUMPIFNOTEQKS                    R33 K49 ["link"] ; [+3]
      270 LOADK                            R32 K50 ["Link"]
      271 JUMP                             ; [+6]
      272 GETTABLEKS                       R33 R4 K51 ["softEmphasis"]
      274 JUMPIFNOT                        R33 ; [+2]
      275 LOADK                            R32 K52 ["SoftEmphasis"]
      276 JUMP                             ; [+1]
      277 LOADK                            R32 K53 ["Standard"]
      278 CALL                             R31 1 1
      279 GETUPVAL                         R32 4
      280 LOADB                            R33 1
      281 GETTABLEKS                       R34 R4 K54 ["isDisabled"]
      283 JUMPIFEQKB                       R34 TRUE ; [+3]
      285 GETTABLEKS                       R33 R2 K55 ["isSaving"]
      287 CALL                             R32 1 1
      288 GETUPVAL                         R33 4
      289 GETTABLEKS                       R34 R4 K56 ["titleTag"]
      291 JUMPIF                           R34 ; [+7]
      292 GETTABLEKS                       R35 R4 K22 ["variant"]
      294 JUMPIFNOTEQKS                    R35 K34 ["settingsDetails"] ; [+3]
      296 LOADK                            R34 K57 ["auto-y size-full-0 text-label-medium text-wrap text-align-x-left content-emphasis"]
      297 JUMP                             ; [+1]
      298 LOADK                            R34 K58 ["auto-y size-full-0 text-title-medium text-wrap text-align-x-left content-emphasis"]
      299 CALL                             R33 1 1
      300 GETUPVAL                         R34 4
      301 GETTABLEKS                       R36 R4 K59 ["status"]
      303 JUMPIFNOTEQKS                    R36 K60 ["Assigned"] ; [+3]
      305 LOADK                            R35 K61 ["auto-xy text-label-small content-action-success"]
      306 JUMP                             ; [+7]
      307 GETTABLEKS                       R36 R4 K59 ["status"]
      309 JUMPIFNOTEQKS                    R36 K62 ["Rejected"] ; [+3]
      311 LOADK                            R35 K63 ["auto-xy text-label-small content-action-alert"]
      312 JUMP                             ; [+1]
      313 LOADK                            R35 K64 ["auto-xy text-label-small content-muted"]
      314 CALL                             R34 1 1
      315 GETUPVAL                         R35 4
      316 GETTABLEKS                       R37 R4 K22 ["variant"]
      318 JUMPIFNOTEQKS                    R37 K65 ["card"] ; [+3]
      320 LOADK                            R36 K66 ["col gap-medium size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium"]
      321 JUMP                             ; [+52]
      322 GETTABLEKS                       R37 R4 K22 ["variant"]
      324 JUMPIFNOTEQKS                    R37 K67 ["mediaRow"] ; [+3]
      326 LOADK                            R36 K68 ["row wrap gap-medium size-full-0 auto-y"]
      327 JUMP                             ; [+46]
      328 GETTABLEKS                       R37 R4 K22 ["variant"]
      330 JUMPIFNOTEQKS                    R37 K69 ["genreRow"] ; [+3]
      332 LOADK                            R36 K70 ["row gap-medium size-full-0 auto-y"]
      333 JUMP                             ; [+40]
      334 GETTABLEKS                       R37 R4 K22 ["variant"]
      336 JUMPIFNOTEQKS                    R37 K71 ["settingsSection"] ; [+3]
      338 LOADK                            R36 K72 ["col gap-large size-full-0 auto-y"]
      339 JUMP                             ; [+34]
      340 GETTABLEKS                       R37 R4 K22 ["variant"]
      342 JUMPIFNOTEQKS                    R37 K34 ["settingsDetails"] ; [+3]
      344 LOADK                            R36 K73 ["col gap-xsmall auto-y"]
      345 JUMP                             ; [+28]
      346 GETTABLEKS                       R37 R4 K22 ["variant"]
      348 JUMPIFNOTEQKS                    R37 K33 ["settingsControl"] ; [+3]
      350 LOADK                            R36 K74 ["col auto-y"]
      351 JUMP                             ; [+22]
      352 GETTABLEKS                       R37 R4 K22 ["variant"]
      354 JUMPIFNOTEQKS                    R37 K75 ["settingsRow"] ; [+3]
      356 LOADK                            R36 K76 ["row gap-medium size-full-0 auto-y align-y-center"]
      357 JUMP                             ; [+16]
      358 GETTABLEKS                       R37 R4 K22 ["variant"]
      360 JUMPIFNOTEQKS                    R37 K77 ["horizontal"] ; [+3]
      362 LOADK                            R36 K76 ["row gap-medium size-full-0 auto-y align-y-center"]
      363 JUMP                             ; [+10]
      364 GETTABLEKS                       R37 R4 K22 ["variant"]
      366 JUMPIFNOTEQKS                    R37 K78 ["row"] ; [+3]
      368 LOADK                            R36 K79 ["col gap-medium size-full-0 auto-y"]
      369 JUMP                             ; [+4]
      370 JUMPIFNOT                        R21 ; [+2]
      371 LOADK                            R36 K80 ["col gap-medium size-full-0 auto-y padding-medium"]
      372 JUMP                             ; [+1]
      373 LOADK                            R36 K81 ["col gap-small size-full-0 auto-y"]
      374 CALL                             R35 1 1
      375 GETUPVAL                         R36 4
      376 GETTABLEKS                       R37 R4 K82 ["tag"]
      378 JUMPIF                           R37 ; [+13]
      379 GETTABLEKS                       R38 R4 K22 ["variant"]
      381 JUMPIFNOTEQKS                    R38 K83 ["pageTitle"] ; [+3]
      383 LOADK                            R37 K84 ["auto-y size-full-0 text-title-large text-wrap text-align-x-left content-emphasis"]
      384 JUMP                             ; [+7]
      385 GETTABLEKS                       R38 R4 K22 ["variant"]
      387 JUMPIFNOTEQKS                    R38 K85 ["heading"] ; [+3]
      389 LOADK                            R37 K58 ["auto-y size-full-0 text-title-medium text-wrap text-align-x-left content-emphasis"]
      390 JUMP                             ; [+1]
      391 LOADK                            R37 K86 ["auto-y size-full-0 text-body-small text-wrap text-align-x-left content-muted"]
      392 CALL                             R36 1 1
      393 GETUPVAL                         R37 4
      394 GETTABLEKS                       R39 R4 K87 ["complete"]
      396 JUMPIFEQKB                       R39 TRUE ; [+2]
      398 LOADB                            R38 0 +1
      399 LOADB                            R38 1
      400 CALL                             R37 1 1
      401 GETUPVAL                         R38 4
      402 GETTABLEKS                       R40 R4 K89 ["descriptionSize"]
      404 ORK                              R39 R40 K88 ["Medium"]
      405 CALL                             R38 1 1
      406 GETUPVAL                         R39 4
      407 GETTABLEKS                       R41 R4 K91 ["descriptionTextTag"]
      409 ORK                              R40 R41 K90 ["content-default"]
      410 CALL                             R39 1 1
      411 GETUPVAL                         R40 4
      412 LOADK                            R41 K92 ["auto-y size-full-0 text-body-medium text-wrap %*"]
      413 GETTABLEKS                       R44 R4 K91 ["descriptionTextTag"]
      415 ORK                              R43 R44 K93 ["content-muted"]
      416 NAMECALL                         R41 R41 K94 ["format"]
      418 CALL                             R41 2 1
      419 CALL                             R40 1 1
      420 GETUPVAL                         R41 4
      421 GETTABLEKS                       R43 R4 K89 ["descriptionSize"]
      423 ORK                              R42 R43 K95 ["Small"]
      424 CALL                             R41 1 1
      425 GETUPVAL                         R42 4
      426 GETTABLEKS                       R44 R4 K89 ["descriptionSize"]
      428 JUMPIFNOTEQKNIL                  R44 ; [+2]
      430 LOADB                            R43 0 +1
      431 LOADB                            R43 1
      432 CALL                             R42 1 1
      433 GETUPVAL                         R43 4
      434 GETTABLEKS                       R45 R4 K96 ["descriptionTypography"]
      436 JUMPIFNOTEQKS                    R45 K97 ["CaptionSmall"] ; [+3]
      438 LOADK                            R44 K98 ["text-caption-small content-muted"]
      439 JUMP                             ; [+3]
      440 GETTABLEKS                       R45 R4 K91 ["descriptionTextTag"]
      442 ORK                              R44 R45 K93 ["content-muted"]
      443 CALL                             R43 1 1
      444 GETUPVAL                         R44 4
      445 GETTABLEKS                       R46 R4 K89 ["descriptionSize"]
      447 JUMPIFNOTEQKS                    R46 K95 ["Small"] ; [+3]
      449 LOADK                            R45 K99 ["Caption"]
      450 JUMP                             ; [+1]
      451 LOADK                            R45 K100 ["Description"]
      452 CALL                             R44 1 1
      453 GETUPVAL                         R45 4
      454 LOADK                            R46 K101 ["auto-y size-full-0 %* text-wrap text-align-x-left %*"]
      455 GETTABLEKS                       R49 R4 K96 ["descriptionTypography"]
      457 JUMPIFNOTEQKS                    R49 K97 ["CaptionSmall"] ; [+3]
      459 LOADK                            R48 K102 ["text-caption-small"]
      460 JUMP                             ; [+1]
      461 LOADK                            R48 K103 ["text-body-small"]
      462 GETTABLEKS                       R50 R4 K91 ["descriptionTextTag"]
      464 ORK                              R49 R50 K93 ["content-muted"]
      465 NAMECALL                         R46 R46 K94 ["format"]
      467 CALL                             R46 3 1
      468 CALL                             R45 1 1
      469 GETUPVAL                         R46 4
      470 JUMPIF                           R21 ; [+4]
      471 GETTABLEKS                       R48 R4 K22 ["variant"]
      473 JUMPIFNOTEQKS                    R48 K65 ["card"] ; [+3]
      475 LOADK                            R47 K79 ["col gap-medium size-full-0 auto-y"]
      476 JUMP                             ; [+1]
      477 MOVE                             R47 R35
      478 CALL                             R46 1 1
      479 GETUPVAL                         R47 4
      480 LOADB                            R48 0
      481 GETTABLEKS                       R49 R4 K104 ["hasError"]
      483 JUMPIFNOTEQKB                    R49 TRUE ; [+27]
      485 LOADB                            R48 0
      486 GETTABLEKS                       R49 R4 K12 ["type"]
      488 JUMPIFEQKS                       R49 K31 ["robux"] ; [+22]
      490 LOADB                            R48 0
      491 GETTABLEKS                       R49 R4 K12 ["type"]
      493 JUMPIFEQKS                       R49 K30 ["number"] ; [+17]
      495 LOADB                            R48 0
      496 GETTABLEKS                       R49 R4 K12 ["type"]
      498 JUMPIFEQKS                       R49 K28 ["textbox"] ; [+12]
      500 LOADB                            R48 0
      501 GETTABLEKS                       R49 R4 K12 ["type"]
      503 JUMPIFEQKS                       R49 K29 ["textarea"] ; [+7]
      505 GETTABLEKS                       R49 R4 K12 ["type"]
      507 JUMPIFNOTEQKS                    R49 K105 ["country"] ; [+2]
      509 LOADB                            R48 0 +1
      510 LOADB                            R48 1
      511 CALL                             R47 1 1
      512 NEWCLOSURE                       R48 P1
      513 CAPTURE                          UPVAL U5
      514 CAPTURE                          VAL R4
      515 CAPTURE                          VAL R2
      516 CAPTURE                          VAL R30
      517 GETUPVAL                         R49 6
      518 LOADB                            R50 0
      519 CALL                             R49 1 2
      520 GETUPVAL                         R51 6
      521 GETUPVAL                         R53 5
      522 GETTABLEKS                       R54 R4 K106 ["initiallyOpen"]
      524 CALL                             R53 1 1
      525 JUMPIFEQKB                       R53 TRUE ; [+2]
      527 LOADB                            R52 0 +1
      528 LOADB                            R52 1
      529 CALL                             R51 1 2
      530 GETUPVAL                         R53 4
      531 MOVE                             R54 R7
      532 CALL                             R53 1 1
      533 NEWCLOSURE                       R54 P2
      534 CAPTURE                          VAL R50
      535 CAPTURE                          UPVAL U5
      536 CAPTURE                          VAL R53
      537 CAPTURE                          VAL R2
      538 NEWCLOSURE                       R55 P3
      539 CAPTURE                          VAL R2
      540 NEWCLOSURE                       R56 P4
      541 CAPTURE                          VAL R2
      542 GETUPVAL                         R57 4
      543 GETTABLEKS                       R59 R4 K37 ["descriptionLinks"]
      545 JUMPIFNOTEQKNIL                  R59 ; [+2]
      547 LOADB                            R58 0 +1
      548 LOADB                            R58 1
      549 CALL                             R57 1 1
      550 GETUPVAL                         R58 4
      551 GETUPVAL                         R59 3
      552 GETTABLEKS                       R59 R59 K107 ["links"]
      554 GETTABLEKS                       R60 R4 K37 ["descriptionLinks"]
      556 MOVE                             R61 R55
      557 MOVE                             R62 R56
      558 CALL                             R59 3 -1
      559 CALL                             R58 -1 1
      560 GETTABLEKS                       R59 R2 K108 ["components"]
      562 GETTABLEKS                       R59 R59 K109 ["Markdown"]
      564 GETUPVAL                         R60 4
      565 LOADB                            R61 0
      566 GETTABLEKS                       R62 R4 K110 ["textFormat"]
      568 JUMPIFNOTEQKS                    R62 K111 ["markdown"] ; [+5]
      570 JUMPIFNOTEQKNIL                  R59 ; [+2]
      572 LOADB                            R61 0 +1
      573 LOADB                            R61 1
      574 CALL                             R60 1 1
      575 GETUPVAL                         R61 6
      576 LOADNIL                          R62
      577 CALL                             R61 1 2
      578 GETUPVAL                         R63 6
      579 LOADN                            R64 0
      580 CALL                             R63 1 2
      581 GETUPVAL                         R65 6
      582 LOADNIL                          R66
      583 CALL                             R65 1 2
      584 GETUPVAL                         R67 4
      585 GETUPVAL                         R68 3
      586 GETTABLEKS                       R68 R68 K13 ["tabs"]
      588 MOVE                             R69 R7
      589 GETTABLEKS                       R70 R4 K22 ["variant"]
      591 CALL                             R68 2 -1
      592 CALL                             R67 -1 1
      593 GETUPVAL                         R68 4
      594 GETUPVAL                         R69 3
      595 GETTABLEKS                       R69 R69 K112 ["activeTabId"]
      597 MOVE                             R70 R67
      598 MOVE                             R71 R61
      599 CALL                             R69 2 -1
      600 CALL                             R68 -1 1
      601 GETUPVAL                         R69 4
      602 GETUPVAL                         R70 3
      603 GETTABLEKS                       R70 R70 K113 ["stepTabs"]
      605 MOVE                             R71 R67
      606 MOVE                             R72 R68
      607 CALL                             R70 2 -1
      608 CALL                             R69 -1 1
      609 GETUPVAL                         R70 4
      610 GETUPVAL                         R71 3
      611 GETTABLEKS                       R71 R71 K114 ["tabIndex"]
      613 MOVE                             R72 R67
      614 MOVE                             R73 R68
      615 CALL                             R71 2 -1
      616 CALL                             R70 -1 1
      617 GETUPVAL                         R71 4
      618 GETUPVAL                         R72 3
      619 GETTABLEKS                       R72 R72 K115 ["canContinue"]
      621 MOVE                             R73 R67
      622 MOVE                             R74 R68
      623 CALL                             R72 2 -1
      624 CALL                             R71 -1 1
      625 GETUPVAL                         R72 4
      626 LOADB                            R73 0
      627 GETTABLEKS                       R74 R4 K116 ["guidance"]
      629 JUMPIFEQKNIL                     R74 ; [+12]
      631 LOADB                            R73 0
      632 GETTABLEKS                       R74 R4 K116 ["guidance"]
      634 JUMPIFEQKS                       R74 K26 [""] ; [+7]
      636 GETTABLEKS                       R74 R4 K117 ["guidanceTabId"]
      638 JUMPIFEQ                         R74 R68 ; [+2]
      640 LOADB                            R73 0 +1
      641 LOADB                            R73 1
      642 CALL                             R72 1 1
      643 GETUPVAL                         R73 4
      644 LOADN                            R75 600
      645 JUMPIFLT                         R75 R63 ; [+2]
      647 LOADB                            R74 0 +1
      648 LOADB                            R74 1
      649 CALL                             R73 1 1
      650 GETUPVAL                         R74 4
      651 JUMPIFNOTEQKNIL                  R65 ; [+3]
      653 MOVE                             R75 R73
      654 JUMP                             ; [+1]
      655 MOVE                             R75 R65
      656 CALL                             R74 1 1
      657 GETUPVAL                         R75 4
      658 GETTABLEKS                       R77 R4 K22 ["variant"]
      660 JUMPIFEQKS                       R77 K118 ["steps"] ; [+2]
      662 LOADB                            R76 0 +1
      663 LOADB                            R76 1
      664 CALL                             R75 1 1
      665 GETUPVAL                         R76 4
      666 GETTABLEKS                       R78 R2 K55 ["isSaving"]
      668 NOT                              R77 R78
      669 CALL                             R76 1 1
      670 GETUPVAL                         R77 4
      671 GETTABLEKS                       R78 R2 K119 ["canEdit"]
      673 JUMPIFNOT                        R78 ; [+6]
      674 GETTABLEKS                       R78 R2 K120 ["canSaveDraft"]
      676 JUMPIFNOT                        R78 ; [+3]
      677 GETTABLEKS                       R79 R2 K55 ["isSaving"]
      679 NOT                              R78 R79
      680 CALL                             R77 1 1
      681 GETUPVAL                         R78 4
      682 LENGTH                           R80 R67
      683 JUMPIFNOTLT                      R70 R80 ; [+4]
      685 GETTABLEKS                       R79 R4 K121 ["continueText"]
      687 JUMP                             ; [+2]
      688 GETTABLEKS                       R79 R4 K122 ["saveText"]
      690 CALL                             R78 1 1
      691 NEWCLOSURE                       R79 P5
      692 CAPTURE                          UPVAL U5
      693 CAPTURE                          VAL R76
      694 CAPTURE                          UPVAL U3
      695 CAPTURE                          VAL R69
      696 CAPTURE                          VAL R62
      697 GETUPVAL                         R80 4
      698 GETTABLEKS                       R80 R80 K123 ["If"]
      700 DUPTABLE                         R81 K125 [{"when", "Then"}]
      701 SETTABLEKS                       R10 R81 K14 ["when"]
      703 NEWCLOSURE                       R82 P6
      704 CAPTURE                          UPVAL U4
      705 CAPTURE                          VAL R11
      706 CAPTURE                          UPVAL U7
      707 CAPTURE                          VAL R4
      708 CAPTURE                          VAL R5
      709 CAPTURE                          VAL R36
      710 CAPTURE                          VAL R14
      711 CAPTURE                          UPVAL U8
      712 CAPTURE                          UPVAL U5
      713 CAPTURE                          VAL R2
      714 CAPTURE                          VAL R13
      715 CAPTURE                          UPVAL U9
      716 CAPTURE                          VAL R12
      717 CAPTURE                          UPVAL U10
      718 CAPTURE                          VAL R15
      719 CAPTURE                          UPVAL U11
      720 CAPTURE                          VAL R49
      721 CAPTURE                          VAL R53
      722 CAPTURE                          VAL R54
      723 CAPTURE                          VAL R50
      724 CAPTURE                          UPVAL U12
      725 CAPTURE                          VAL R9
      726 CAPTURE                          UPVAL U13
      727 CAPTURE                          VAL R72
      728 CAPTURE                          VAL R73
      729 CAPTURE                          VAL R74
      730 CAPTURE                          VAL R64
      731 CAPTURE                          UPVAL U14
      732 CAPTURE                          VAL R68
      733 CAPTURE                          VAL R76
      734 CAPTURE                          UPVAL U3
      735 CAPTURE                          VAL R69
      736 CAPTURE                          VAL R62
      737 CAPTURE                          VAL R7
      738 CAPTURE                          UPVAL U15
      739 CAPTURE                          VAL R75
      740 CAPTURE                          VAL R77
      741 CAPTURE                          VAL R70
      742 CAPTURE                          VAL R67
      743 CAPTURE                          VAL R78
      744 CAPTURE                          VAL R71
      745 CAPTURE                          UPVAL U16
      746 CAPTURE                          VAL R66
      747 CAPTURE                          VAL R59
      748 CAPTURE                          VAL R16
      749 CAPTURE                          VAL R31
      750 CAPTURE                          VAL R32
      751 CAPTURE                          VAL R48
      752 CAPTURE                          VAL R17
      753 CAPTURE                          UPVAL U17
      754 CAPTURE                          VAL R3
      755 CAPTURE                          VAL R19
      756 CAPTURE                          VAL R52
      757 CAPTURE                          VAL R51
      758 CAPTURE                          VAL R37
      759 CAPTURE                          VAL R34
      760 CAPTURE                          VAL R22
      761 CAPTURE                          VAL R57
      762 CAPTURE                          UPVAL U18
      763 CAPTURE                          VAL R58
      764 CAPTURE                          VAL R38
      765 CAPTURE                          VAL R39
      766 CAPTURE                          VAL R40
      767 CAPTURE                          VAL R20
      768 CAPTURE                          UPVAL U19
      769 CAPTURE                          VAL R21
      770 CAPTURE                          VAL R35
      771 CAPTURE                          VAL R25
      772 CAPTURE                          VAL R27
      773 CAPTURE                          VAL R26
      774 CAPTURE                          VAL R24
      775 CAPTURE                          VAL R29
      776 CAPTURE                          VAL R28
      777 CAPTURE                          VAL R33
      778 CAPTURE                          VAL R23
      779 CAPTURE                          VAL R60
      780 CAPTURE                          VAL R41
      781 CAPTURE                          VAL R42
      782 CAPTURE                          VAL R43
      783 CAPTURE                          VAL R44
      784 CAPTURE                          VAL R45
      785 CAPTURE                          VAL R46
      786 CAPTURE                          VAL R18
      787 CAPTURE                          VAL R47
      788 SETTABLEKS                       R82 R81 K124 ["Then"]
      790 CALL                             R80 1 -1
      791 RETURN                           R80 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETTABLEKS                       R3 R1 K8 ["peek"]
       16 GETTABLEKS                       R4 R1 K9 ["source"]
       18 GETIMPORT                        R5 K5 [require]
       20 GETIMPORT                        R6 K1 [script]
       22 GETTABLEKS                       R6 R6 K10 ["Parent"]
       24 GETTABLEKS                       R6 R6 K11 ["SettingsRowLayout"]
       26 CALL                             R5 1 1
       27 GETIMPORT                        R6 K5 [require]
       29 GETIMPORT                        R7 K1 [script]
       31 GETTABLEKS                       R7 R7 K10 ["Parent"]
       33 GETTABLEKS                       R7 R7 K12 ["Registry"]
       35 CALL                             R6 1 1
       36 GETTABLEKS                       R7 R6 K13 ["Button"]
       38 GETTABLEKS                       R8 R6 K14 ["CheckboxGroup"]
       40 GETTABLEKS                       R9 R6 K15 ["Divider"]
       42 GETTABLEKS                       R10 R6 K16 ["DataTable"]
       44 GETTABLEKS                       R11 R6 K17 ["Icon"]
       46 GETTABLEKS                       R12 R6 K18 ["IconButton"]
       48 GETTABLEKS                       R13 R6 K19 ["Menu"]
       50 GETTABLEKS                       R14 R6 K20 ["Tabs"]
       52 GETTABLEKS                       R15 R6 K21 ["Text"]
       54 GETTABLEKS                       R16 R6 K22 ["TextWithLinks"]
       56 GETTABLEKS                       R17 R6 K23 ["View"]
       58 GETIMPORT                        R18 K5 [require]
       60 GETIMPORT                        R19 K1 [script]
       62 GETTABLEKS                       R19 R19 K10 ["Parent"]
       64 GETTABLEKS                       R19 R19 K24 ["FormContext"]
       66 CALL                             R18 1 1
       67 GETIMPORT                        R19 K5 [require]
       69 GETIMPORT                        R20 K1 [script]
       71 GETTABLEKS                       R20 R20 K10 ["Parent"]
       73 GETTABLEKS                       R20 R20 K25 ["FormField"]
       75 CALL                             R19 1 1
       76 GETIMPORT                        R20 K5 [require]
       78 GETIMPORT                        R21 K1 [script]
       80 GETTABLEKS                       R21 R21 K10 ["Parent"]
       82 GETTABLEKS                       R21 R21 K26 ["FormNodeProps"]
       84 CALL                             R20 1 1
       85 DUPCLOSURE                       R21 K27 [PROTO_62]
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R1
       88 CAPTURE                          VAL R18
       89 CAPTURE                          VAL R20
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R4
       93 CAPTURE                          VAL R15
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R11
       97 CAPTURE                          VAL R13
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R17
      100 CAPTURE                          VAL R14
      101 CAPTURE                          VAL R21
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R19
      104 CAPTURE                          VAL R16
      105 CAPTURE                          VAL R8
      106 RETURN                           R21 1
