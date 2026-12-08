PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["label"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["description"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["hint"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 LOADK                            R5 K0 ["hasError"]
        4 CALL                             R2 3 1
        5 JUMPIFNOTEQKB                    R2 TRUE ; [+7]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 LOADK                            R4 K1 ["errorText"]
       11 CALL                             R1 3 1
       12 RETURN                           R1 1
       13 GETUPVAL                         R1 2
       14 MOVE                             R2 R0
       15 CALL                             R1 1 1
       16 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 LOADK                            R5 K0 ["hideHint"]
        4 CALL                             R2 3 1
        5 JUMPIFNOT                        R2 ; [+9]
        6 GETUPVAL                         R2 0
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 1
        9 LOADK                            R5 K1 ["hasError"]
       10 CALL                             R2 3 1
       11 JUMPIFEQKB                       R2 TRUE ; [+3]
       13 LOADNIL                          R1
       14 RETURN                           R1 1
       15 GETUPVAL                         R1 2
       16 MOVE                             R2 R0
       17 CALL                             R1 1 1
       18 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["emptyText"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["name"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["subtitle"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["actionText"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["actionDisabledReason"]
        8 CALL                             R3 3 -1
        9 CALL                             R1 -1 -1
       10 RETURN                           R1 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolveOptions"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 LOADK                            R6 K1 ["options"]
        8 CALL                             R3 3 1
        9 JUMPIF                           R3 ; [+2]
       10 NEWTABLE                         R3 0 0
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["emptyValue"]
        4 CALL                             R1 3 1
        5 GETUPVAL                         R2 0
        6 MOVE                             R3 R0
        7 GETUPVAL                         R4 1
        8 LOADK                            R5 K1 ["value"]
        9 CALL                             R2 3 1
       10 JUMPIFEQKNIL                     R1 ; [+5]
       12 JUMPIFNOTEQKS                    R2 K2 [""] ; [+3]
       14 MOVE                             R3 R1
       15 RETURN                           R3 1
       16 MOVE                             R3 R2
       17 RETURN                           R3 1

PROTO_12:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 1
        4 LOADK                            R5 K0 ["textFormat"]
        5 CALL                             R2 3 1
        6 JUMPIFNOTEQKS                    R2 K1 ["markdown"] ; [+2]
        8 GETUPVAL                         R1 2
        9 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+2]
        4 LOADK                            R1 K0 [""]
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 LOADK                            R5 K1 ["id"]
        4 CALL                             R2 3 1
        5 ORK                              R1 R2 K0 [""]
        6 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 LOADK                            R5 K1 ["type"]
        4 CALL                             R2 3 1
        5 ORK                              R1 R2 K0 ["text"]
        6 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADB                            R2 0
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 2
        7 LOADK                            R6 K0 ["labelTag"]
        8 CALL                             R3 3 1
        9 JUMPIFEQKNIL                     R3 ; [+11]
       11 LOADB                            R2 1
       12 JUMPIFEQKS                       R1 K1 ["textbox"] ; [+8]
       14 LOADB                            R2 1
       15 JUMPIFEQKS                       R1 K2 ["textarea"] ; [+5]
       17 JUMPIFEQKS                       R1 K3 ["select"] ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 RETURN                           R2 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 JUMPIFEQKS                       R1 K0 ["textbox"] ; [+3]
        8 JUMPIFNOTEQKS                    R1 K1 ["textarea"] ; [+16]
       10 GETUPVAL                         R4 2
       11 MOVE                             R5 R0
       12 GETUPVAL                         R6 3
       13 LOADK                            R7 K2 ["required"]
       14 CALL                             R4 3 1
       15 JUMPIFNOTEQKB                    R4 TRUE ; [+7]
       17 LOADK                            R3 K3 ["%* *"]
       18 MOVE                             R5 R2
       19 NAMECALL                         R3 R3 K4 ["format"]
       21 CALL                             R3 2 1
       22 RETURN                           R3 1
       23 MOVE                             R3 R2
       24 RETURN                           R3 1
       25 MOVE                             R3 R2
       26 RETURN                           R3 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIF                           R2 ; [+6]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 GETUPVAL                         R4 2
        7 LOADK                            R5 K0 ["hideLabel"]
        8 CALL                             R2 3 1
        9 JUMPIFNOT                        R2 ; [+2]
       10 LOADK                            R1 K1 [""]
       11 RETURN                           R1 1
       12 GETUPVAL                         R1 3
       13 MOVE                             R2 R0
       14 CALL                             R1 1 1
       15 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 LOADK                            R5 K0 ["components"]
        4 CALL                             R2 3 1
        5 GETUPVAL                         R3 2
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 GETTABLE                         R1 R2 R3
        9 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_21:
        0 LOADB                            R1 1
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 1
        4 LOADK                            R5 K0 ["isDisabled"]
        5 CALL                             R2 3 1
        6 JUMPIFEQKB                       R2 TRUE ; [+29]
        8 LOADB                            R1 1
        9 GETUPVAL                         R2 0
       10 MOVE                             R3 R0
       11 GETUPVAL                         R4 1
       12 LOADK                            R5 K1 ["disabled"]
       13 CALL                             R2 3 1
       14 JUMPIFEQKB                       R2 TRUE ; [+21]
       16 LOADB                            R1 1
       17 GETUPVAL                         R2 0
       18 MOVE                             R3 R0
       19 GETUPVAL                         R4 1
       20 LOADK                            R5 K2 ["isEditable"]
       21 CALL                             R2 3 1
       22 JUMPIFEQKB                       R2 FALSE ; [+13]
       24 GETUPVAL                         R2 0
       25 MOVE                             R3 R0
       26 GETUPVAL                         R4 2
       27 LOADK                            R5 K3 ["canEdit"]
       28 CALL                             R2 3 1
       29 NOT                              R1 R2
       30 JUMPIF                           R1 ; [+5]
       31 GETUPVAL                         R1 0
       32 MOVE                             R2 R0
       33 GETUPVAL                         R3 2
       34 LOADK                            R4 K4 ["isSaving"]
       35 CALL                             R1 3 1
       36 RETURN                           R1 1

PROTO_22:
        0 LOADB                            R1 1
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 1
        4 LOADK                            R5 K0 ["actionDisabled"]
        5 CALL                             R2 3 1
        6 JUMPIFEQKB                       R2 TRUE ; [+4]
        8 GETUPVAL                         R1 2
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["labelTag"]
        4 CALL                             R1 3 1
        5 GETUPVAL                         R3 2
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 JUMPIFNOT                        R3 ; [+7]
        9 GETUPVAL                         R3 0
       10 MOVE                             R4 R0
       11 GETUPVAL                         R5 1
       12 LOADK                            R6 K1 ["disabledLabelTag"]
       13 CALL                             R3 3 1
       14 OR                               R2 R3 R1
       15 RETURN                           R2 1
       16 MOVE                             R2 R1
       17 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["action"]
        4 CALL                             R1 3 1
        5 JUMPIF                           R1 ; [+7]
        6 GETUPVAL                         R1 0
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 1
        9 LOADK                            R4 K1 ["id"]
       10 CALL                             R1 3 1
       11 JUMPIF                           R1 ; [+1]
       12 LOADK                            R1 K2 [""]
       13 RETURN                           R1 1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOTEQKS                    R1 K0 ["radio"] ; [+3]
        5 LOADK                            R2 K1 ["select"]
        6 RETURN                           R2 1
        7 JUMPIFNOTEQKS                    R1 K2 ["checkbox"] ; [+3]
        9 LOADK                            R2 K3 ["checkboxGroup"]
       10 RETURN                           R2 1
       11 MOVE                             R2 R1
       12 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKS                    R2 K0 ["radio"] ; [+3]
        5 LOADK                            R1 K0 ["radio"]
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 1
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 2
       10 LOADK                            R4 K1 ["variant"]
       11 CALL                             R1 3 1
       12 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["emptyValue"]
        3 JUMPIFEQKNIL                     R1 ; [+9]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["emptyValue"]
        9 CALL                             R1 1 1
       10 JUMPIFNOTEQ                      R0 R1 ; [+2]
       12 LOADK                            R0 K1 [""]
       13 GETUPVAL                         R1 1
       14 GETUPVAL                         R2 2
       15 CALL                             R1 1 1
       16 JUMPIFNOTEQKS                    R1 K2 ["robux"] ; [+22]
       18 FASTCALL1                        TYPE R0 ; [+3]
       19 MOVE                             R2 R0
       20 GETIMPORT                        R1 K4 [type]
       22 CALL                             R1 1 1
       23 JUMPIFEQKS                       R1 K5 ["number"] ; [+15]
       25 GETUPVAL                         R1 3
       26 GETTABLEKS                       R1 R1 K6 ["setInputError"]
       28 JUMPIFEQKNIL                     R1 ; [+9]
       30 GETUPVAL                         R1 3
       31 GETTABLEKS                       R1 R1 K6 ["setInputError"]
       33 GETUPVAL                         R2 1
       34 GETUPVAL                         R3 4
       35 CALL                             R2 1 1
       36 LOADB                            R3 1
       37 CALL                             R1 2 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R1 0
       40 GETTABLEKS                       R1 R1 K7 ["onValueChanged"]
       42 JUMPIFEQKNIL                     R1 ; [+7]
       44 GETUPVAL                         R1 0
       45 GETTABLEKS                       R1 R1 K7 ["onValueChanged"]
       47 MOVE                             R2 R0
       48 CALL                             R1 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R1 3
       51 GETTABLEKS                       R1 R1 K8 ["set"]
       53 GETUPVAL                         R2 1
       54 GETUPVAL                         R3 4
       55 CALL                             R2 1 1
       56 MOVE                             R3 R0
       57 CALL                             R1 2 0
       58 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setInputError"]
        3 JUMPIFEQKNIL                     R1 ; [+17]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["setInputError"]
        8 GETUPVAL                         R2 1
        9 GETUPVAL                         R3 2
       10 CALL                             R2 1 1
       11 GETIMPORT                        R4 K3 [string.match]
       13 MOVE                             R5 R0
       14 LOADK                            R6 K4 ["^%d+$"]
       15 CALL                             R4 2 1
       16 JUMPIFEQKNIL                     R4 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K1 ["invoke"]
       13 GETUPVAL                         R1 2
       14 GETUPVAL                         R2 3
       15 CALL                             R1 1 -1
       16 CALL                             R0 -1 0
       17 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onAction"]
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["onAction"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K1 ["onActivated"]
       13 JUMPIFEQKNIL                     R0 ; [+6]
       15 GETUPVAL                         R0 0
       16 GETTABLEKS                       R0 R0 K1 ["onActivated"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0
       20 GETUPVAL                         R0 1
       21 GETTABLEKS                       R0 R0 K2 ["invoke"]
       23 GETUPVAL                         R1 2
       24 GETUPVAL                         R2 3
       25 CALL                             R1 1 -1
       26 CALL                             R0 -1 0
       27 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["multiSelection"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R4 2
        7 MOVE                             R5 R0
        8 CALL                             R4 1 1
        9 JUMPIFNOTEQKS                    R4 K1 ["multiselect"] ; [+7]
       11 GETUPVAL                         R3 3
       12 MOVE                             R4 R0
       13 GETUPVAL                         R5 4
       14 LOADK                            R6 K2 ["value"]
       15 CALL                             R3 3 1
       16 JUMP                             ; [+2]
       17 NEWTABLE                         R3 0 0
       19 GETUPVAL                         R4 3
       20 MOVE                             R5 R0
       21 GETUPVAL                         R6 4
       22 LOADK                            R7 K3 ["hiddenOptions"]
       23 CALL                             R4 3 1
       24 GETUPVAL                         R5 3
       25 MOVE                             R6 R0
       26 GETUPVAL                         R7 4
       27 LOADK                            R8 K4 ["lockedOptions"]
       28 CALL                             R5 3 1
       29 GETUPVAL                         R6 3
       30 MOVE                             R7 R0
       31 GETUPVAL                         R8 4
       32 LOADK                            R9 K5 ["disabledOptions"]
       33 CALL                             R6 3 1
       34 GETUPVAL                         R7 5
       35 MOVE                             R8 R0
       36 CALL                             R7 1 1
       37 JUMPIF                           R7 ; [+3]
       38 GETUPVAL                         R7 6
       39 MOVE                             R8 R0
       40 CALL                             R7 1 1
       41 CALL                             R1 6 -1
       42 RETURN                           R1 -1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["multiselect"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["items"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_34:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["selected"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_35:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["summary"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_36:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["overlayTarget"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_37:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["set"]
        8 GETUPVAL                         R3 0
        9 GETUPVAL                         R4 3
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 4
       12 GETTABLEKS                       R4 R4 K1 ["toggleSelection"]
       14 GETUPVAL                         R5 0
       15 GETUPVAL                         R6 5
       16 GETTABLEKS                       R6 R6 K2 ["value"]
       18 CALL                             R5 1 1
       19 GETUPVAL                         R6 6
       20 GETUPVAL                         R7 0
       21 GETUPVAL                         R8 7
       22 CALL                             R7 1 -1
       23 CALL                             R6 -1 1
       24 GETTABLEKS                       R6 R6 K3 ["items"]
       26 MOVE                             R7 R0
       27 MOVE                             R8 R1
       28 CALL                             R4 4 -1
       29 CALL                             R2 -1 0
       30 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_39:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K11 [{[1], ["selected"], ["summary"], ["label"], ["accessibilityLabel"], ["width"], ["size"] = "Small", ["isDisabled"], ["overlayTarget"], ["onItemToggled"]}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K0 ["items"]
       12 GETUPVAL                         R6 2
       13 NEWCLOSURE                       R7 P1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CALL                             R6 1 1
       17 SETTABLEKS                       R6 R5 K1 ["selected"]
       19 GETUPVAL                         R6 2
       20 NEWCLOSURE                       R7 P2
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 CALL                             R6 1 1
       24 SETTABLEKS                       R6 R5 K2 ["summary"]
       26 GETUPVAL                         R6 5
       27 SETTABLEKS                       R6 R5 K3 ["label"]
       29 GETUPVAL                         R6 6
       30 SETTABLEKS                       R6 R5 K4 ["accessibilityLabel"]
       32 GETIMPORT                        R6 K14 [UDim.new]
       34 LOADN                            R7 1
       35 LOADN                            R8 0
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K5 ["width"]
       39 GETUPVAL                         R6 7
       40 SETTABLEKS                       R6 R5 K8 ["isDisabled"]
       42 GETUPVAL                         R6 2
       43 NEWCLOSURE                       R7 P3
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U8
       46 CALL                             R6 1 1
       47 SETTABLEKS                       R6 R5 K9 ["overlayTarget"]
       49 NEWCLOSURE                       R6 P4
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          UPVAL U8
       53 CAPTURE                          UPVAL U10
       54 CAPTURE                          UPVAL U11
       55 CAPTURE                          UPVAL U12
       56 CAPTURE                          UPVAL U13
       57 CAPTURE                          UPVAL U4
       58 SETTABLEKS                       R6 R5 K10 ["onItemToggled"]
       60 MOVE                             R6 R0
       61 MOVE                             R7 R1
       62 GETUPVAL                         R8 14
       63 MOVE                             R9 R2
       64 GETUPVAL                         R10 15
       65 LOADB                            R11 0
       66 CALL                             R3 8 0
       67 NEWCLOSURE                       R3 P5
       68 CAPTURE                          VAL R2
       69 LOADNIL                          R4
       70 RETURN                           R3 2

PROTO_40:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_41:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"templateFn", "templateProps", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 SETTABLEKS                       R5 R4 K0 ["templateFn"]
        7 GETUPVAL                         R5 2
        8 SETTABLEKS                       R5 R4 K1 ["templateProps"]
       10 SETTABLEKS                       R0 R4 K2 ["parent"]
       12 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       14 GETUPVAL                         R5 3
       15 MOVE                             R6 R2
       16 GETUPVAL                         R7 4
       17 CALL                             R3 4 0
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          VAL R2
       20 LOADNIL                          R4
       21 RETURN                           R3 2

PROTO_42:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_43:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R5 2
        5 MOVE                             R6 R0
        6 MOVE                             R7 R1
        7 GETUPVAL                         R8 3
        8 MOVE                             R9 R2
        9 GETUPVAL                         R10 4
       10 LOADB                            R11 0
       11 CALL                             R3 8 0
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R2
       14 LOADNIL                          R4
       15 RETURN                           R3 2

PROTO_44:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K2 [{"Text", "tag"}]
        3 GETUPVAL                         R8 2
        4 SETTABLEKS                       R8 R7 K0 ["Text"]
        6 GETUPVAL                         R8 3
        7 SETTABLEKS                       R8 R7 K1 ["tag"]
        9 MOVE                             R8 R0
       10 MOVE                             R9 R1
       11 MOVE                             R10 R2
       12 MOVE                             R11 R3
       13 MOVE                             R12 R4
       14 LOADB                            R13 0
       15 CALL                             R5 8 0
       16 GETUPVAL                         R5 4
       17 DUPTABLE                         R6 K7 [{"when", "thenFn", "parent", "childOrder"}]
       18 GETUPVAL                         R7 5
       19 NEWCLOSURE                       R8 P0
       20 CAPTURE                          UPVAL U6
       21 CALL                             R7 1 1
       22 SETTABLEKS                       R7 R6 K3 ["when"]
       24 NEWCLOSURE                       R7 P1
       25 CAPTURE                          UPVAL U0
       26 CAPTURE                          UPVAL U7
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          UPVAL U8
       29 CAPTURE                          UPVAL U9
       30 CAPTURE                          UPVAL U10
       31 CAPTURE                          UPVAL U11
       32 CAPTURE                          UPVAL U12
       33 CAPTURE                          UPVAL U13
       34 CAPTURE                          UPVAL U14
       35 CAPTURE                          UPVAL U15
       36 CAPTURE                          UPVAL U16
       37 CAPTURE                          UPVAL U17
       38 CAPTURE                          UPVAL U18
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R4
       41 SETTABLEKS                       R7 R6 K4 ["thenFn"]
       43 SETTABLEKS                       R0 R6 K5 ["parent"]
       45 ADDK                             R7 R1 K8 [1]
       46 SETTABLEKS                       R7 R6 K6 ["childOrder"]
       48 DUPTABLE                         R7 K9 [{"when", "thenFn"}]
       49 GETUPVAL                         R8 19
       50 SETTABLEKS                       R8 R7 K3 ["when"]
       52 NEWCLOSURE                       R8 P2
       53 CAPTURE                          UPVAL U20
       54 CAPTURE                          UPVAL U21
       55 CAPTURE                          UPVAL U22
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R4
       58 SETTABLEKS                       R8 R7 K4 ["thenFn"]
       60 DUPTABLE                         R8 K11 [{"elseFn"}]
       61 NEWCLOSURE                       R9 P3
       62 CAPTURE                          UPVAL U0
       63 CAPTURE                          UPVAL U23
       64 CAPTURE                          UPVAL U22
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R4
       67 SETTABLEKS                       R9 R8 K10 ["elseFn"]
       69 MOVE                             R9 R2
       70 MOVE                             R10 R3
       71 MOVE                             R11 R4
       72 CALL                             R5 6 0
       73 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_46:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K3 [{[1] = "col gap-small size-full-0 auto-y", ["children"]}]
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U8
       14 CAPTURE                          UPVAL U9
       15 CAPTURE                          UPVAL U10
       16 CAPTURE                          UPVAL U11
       17 CAPTURE                          UPVAL U12
       18 CAPTURE                          UPVAL U13
       19 CAPTURE                          UPVAL U14
       20 CAPTURE                          UPVAL U15
       21 CAPTURE                          UPVAL U16
       22 CAPTURE                          UPVAL U17
       23 CAPTURE                          UPVAL U18
       24 CAPTURE                          UPVAL U19
       25 CAPTURE                          UPVAL U20
       26 CAPTURE                          UPVAL U21
       27 CAPTURE                          UPVAL U22
       28 CAPTURE                          UPVAL U23
       29 CAPTURE                          UPVAL U24
       30 SETTABLEKS                       R6 R5 K2 ["children"]
       32 MOVE                             R6 R0
       33 MOVE                             R7 R1
       34 GETUPVAL                         R8 25
       35 MOVE                             R9 R2
       36 GETUPVAL                         R10 26
       37 LOADB                            R11 0
       38 CALL                             R3 8 0
       39 NEWCLOSURE                       R3 P1
       40 CAPTURE                          VAL R2
       41 LOADNIL                          R4
       42 RETURN                           R3 2

PROTO_47:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["multiselect"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_48:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["items"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_49:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["selected"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_50:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["summary"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_51:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["overlayTarget"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_52:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["set"]
        8 GETUPVAL                         R3 0
        9 GETUPVAL                         R4 3
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 4
       12 GETTABLEKS                       R4 R4 K1 ["toggleSelection"]
       14 GETUPVAL                         R5 0
       15 GETUPVAL                         R6 5
       16 GETTABLEKS                       R6 R6 K2 ["value"]
       18 CALL                             R5 1 1
       19 GETUPVAL                         R6 6
       20 GETUPVAL                         R7 0
       21 GETUPVAL                         R8 7
       22 CALL                             R7 1 -1
       23 CALL                             R6 -1 1
       24 GETTABLEKS                       R6 R6 K3 ["items"]
       26 MOVE                             R7 R0
       27 MOVE                             R8 R1
       28 CALL                             R4 4 -1
       29 CALL                             R2 -1 0
       30 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_54:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K11 [{[1], ["selected"], ["summary"], ["label"], ["accessibilityLabel"], ["width"], ["size"] = "Small", ["isDisabled"], ["overlayTarget"], ["onItemToggled"]}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K0 ["items"]
       12 GETUPVAL                         R6 2
       13 NEWCLOSURE                       R7 P1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CALL                             R6 1 1
       17 SETTABLEKS                       R6 R5 K1 ["selected"]
       19 GETUPVAL                         R6 2
       20 NEWCLOSURE                       R7 P2
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 CALL                             R6 1 1
       24 SETTABLEKS                       R6 R5 K2 ["summary"]
       26 GETUPVAL                         R6 5
       27 SETTABLEKS                       R6 R5 K3 ["label"]
       29 GETUPVAL                         R6 6
       30 SETTABLEKS                       R6 R5 K4 ["accessibilityLabel"]
       32 GETIMPORT                        R6 K14 [UDim.new]
       34 LOADN                            R7 1
       35 LOADN                            R8 0
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K5 ["width"]
       39 GETUPVAL                         R6 7
       40 SETTABLEKS                       R6 R5 K8 ["isDisabled"]
       42 GETUPVAL                         R6 2
       43 NEWCLOSURE                       R7 P3
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U8
       46 CALL                             R6 1 1
       47 SETTABLEKS                       R6 R5 K9 ["overlayTarget"]
       49 NEWCLOSURE                       R6 P4
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          UPVAL U8
       53 CAPTURE                          UPVAL U10
       54 CAPTURE                          UPVAL U11
       55 CAPTURE                          UPVAL U12
       56 CAPTURE                          UPVAL U13
       57 CAPTURE                          UPVAL U4
       58 SETTABLEKS                       R6 R5 K10 ["onItemToggled"]
       60 MOVE                             R6 R0
       61 MOVE                             R7 R1
       62 GETUPVAL                         R8 14
       63 MOVE                             R9 R2
       64 GETUPVAL                         R10 15
       65 LOADB                            R11 0
       66 CALL                             R3 8 0
       67 NEWCLOSURE                       R3 P5
       68 CAPTURE                          VAL R2
       69 LOADNIL                          R4
       70 RETURN                           R3 2

PROTO_55:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_56:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"templateFn", "templateProps", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 SETTABLEKS                       R5 R4 K0 ["templateFn"]
        7 GETUPVAL                         R5 2
        8 SETTABLEKS                       R5 R4 K1 ["templateProps"]
       10 SETTABLEKS                       R0 R4 K2 ["parent"]
       12 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       14 GETUPVAL                         R5 3
       15 MOVE                             R6 R2
       16 GETUPVAL                         R7 4
       17 CALL                             R3 4 0
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          VAL R2
       20 LOADNIL                          R4
       21 RETURN                           R3 2

PROTO_57:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_58:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R5 2
        5 MOVE                             R6 R0
        6 MOVE                             R7 R1
        7 GETUPVAL                         R8 3
        8 MOVE                             R9 R2
        9 GETUPVAL                         R10 4
       10 LOADB                            R11 0
       11 CALL                             R3 8 0
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R2
       14 LOADNIL                          R4
       15 RETURN                           R3 2

PROTO_59:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K4 [{"templateFn", "templateProps", "parent", "childOrder"}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["templateFn"]
        5 DUPTABLE                         R7 K7 [{"text", "linkCallback"}]
        6 GETUPVAL                         R8 2
        7 SETTABLEKS                       R8 R7 K5 ["text"]
        9 GETUPVAL                         R8 3
       10 SETTABLEKS                       R8 R7 K6 ["linkCallback"]
       12 SETTABLEKS                       R7 R6 K1 ["templateProps"]
       14 SETTABLEKS                       R0 R6 K2 ["parent"]
       16 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       18 MOVE                             R7 R2
       19 MOVE                             R8 R3
       20 MOVE                             R9 R4
       21 CALL                             R5 4 0
       22 GETUPVAL                         R5 4
       23 DUPTABLE                         R6 K10 [{"when", "thenFn", "parent", "childOrder"}]
       24 GETUPVAL                         R7 5
       25 NEWCLOSURE                       R8 P0
       26 CAPTURE                          UPVAL U6
       27 CALL                             R7 1 1
       28 SETTABLEKS                       R7 R6 K8 ["when"]
       30 NEWCLOSURE                       R7 P1
       31 CAPTURE                          UPVAL U7
       32 CAPTURE                          UPVAL U8
       33 CAPTURE                          UPVAL U5
       34 CAPTURE                          UPVAL U9
       35 CAPTURE                          UPVAL U10
       36 CAPTURE                          UPVAL U11
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          UPVAL U12
       39 CAPTURE                          UPVAL U13
       40 CAPTURE                          UPVAL U14
       41 CAPTURE                          UPVAL U15
       42 CAPTURE                          UPVAL U16
       43 CAPTURE                          UPVAL U17
       44 CAPTURE                          UPVAL U18
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R4
       47 SETTABLEKS                       R7 R6 K9 ["thenFn"]
       49 SETTABLEKS                       R0 R6 K2 ["parent"]
       51 ADDK                             R7 R1 K11 [1]
       52 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       54 DUPTABLE                         R7 K12 [{"when", "thenFn"}]
       55 GETUPVAL                         R8 19
       56 SETTABLEKS                       R8 R7 K8 ["when"]
       58 NEWCLOSURE                       R8 P2
       59 CAPTURE                          UPVAL U0
       60 CAPTURE                          UPVAL U20
       61 CAPTURE                          UPVAL U21
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R4
       64 SETTABLEKS                       R8 R7 K9 ["thenFn"]
       66 DUPTABLE                         R8 K14 [{"elseFn"}]
       67 NEWCLOSURE                       R9 P3
       68 CAPTURE                          UPVAL U7
       69 CAPTURE                          UPVAL U22
       70 CAPTURE                          UPVAL U21
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R4
       73 SETTABLEKS                       R9 R8 K13 ["elseFn"]
       75 MOVE                             R9 R2
       76 MOVE                             R10 R3
       77 MOVE                             R11 R4
       78 CALL                             R5 6 0
       79 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_61:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K3 [{[1] = "col gap-small size-full-0 auto-y", ["children"]}]
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 CAPTURE                          UPVAL U8
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U9
       15 CAPTURE                          UPVAL U10
       16 CAPTURE                          UPVAL U11
       17 CAPTURE                          UPVAL U12
       18 CAPTURE                          UPVAL U13
       19 CAPTURE                          UPVAL U14
       20 CAPTURE                          UPVAL U15
       21 CAPTURE                          UPVAL U16
       22 CAPTURE                          UPVAL U17
       23 CAPTURE                          UPVAL U18
       24 CAPTURE                          UPVAL U19
       25 CAPTURE                          UPVAL U20
       26 CAPTURE                          UPVAL U21
       27 CAPTURE                          UPVAL U22
       28 CAPTURE                          UPVAL U23
       29 SETTABLEKS                       R6 R5 K2 ["children"]
       31 MOVE                             R6 R0
       32 MOVE                             R7 R1
       33 GETUPVAL                         R8 24
       34 MOVE                             R9 R2
       35 GETUPVAL                         R10 25
       36 LOADB                            R11 0
       37 CALL                             R3 8 0
       38 NEWCLOSURE                       R3 P1
       39 CAPTURE                          VAL R2
       40 LOADNIL                          R4
       41 RETURN                           R3 2

PROTO_62:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["multiselect"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_63:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["items"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_64:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["selected"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_65:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["summary"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_66:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["overlayTarget"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_67:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["set"]
        8 GETUPVAL                         R3 0
        9 GETUPVAL                         R4 3
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 4
       12 GETTABLEKS                       R4 R4 K1 ["toggleSelection"]
       14 GETUPVAL                         R5 0
       15 GETUPVAL                         R6 5
       16 GETTABLEKS                       R6 R6 K2 ["value"]
       18 CALL                             R5 1 1
       19 GETUPVAL                         R6 6
       20 GETUPVAL                         R7 0
       21 GETUPVAL                         R8 7
       22 CALL                             R7 1 -1
       23 CALL                             R6 -1 1
       24 GETTABLEKS                       R6 R6 K3 ["items"]
       26 MOVE                             R7 R0
       27 MOVE                             R8 R1
       28 CALL                             R4 4 -1
       29 CALL                             R2 -1 0
       30 RETURN                           R0 0

PROTO_68:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_69:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K11 [{[1], ["selected"], ["summary"], ["label"], ["accessibilityLabel"], ["width"], ["size"] = "Small", ["isDisabled"], ["overlayTarget"], ["onItemToggled"]}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K0 ["items"]
       12 GETUPVAL                         R6 2
       13 NEWCLOSURE                       R7 P1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CALL                             R6 1 1
       17 SETTABLEKS                       R6 R5 K1 ["selected"]
       19 GETUPVAL                         R6 2
       20 NEWCLOSURE                       R7 P2
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 CALL                             R6 1 1
       24 SETTABLEKS                       R6 R5 K2 ["summary"]
       26 GETUPVAL                         R6 5
       27 SETTABLEKS                       R6 R5 K3 ["label"]
       29 GETUPVAL                         R6 6
       30 SETTABLEKS                       R6 R5 K4 ["accessibilityLabel"]
       32 GETIMPORT                        R6 K14 [UDim.new]
       34 LOADN                            R7 1
       35 LOADN                            R8 0
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K5 ["width"]
       39 GETUPVAL                         R6 7
       40 SETTABLEKS                       R6 R5 K8 ["isDisabled"]
       42 GETUPVAL                         R6 2
       43 NEWCLOSURE                       R7 P3
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U8
       46 CALL                             R6 1 1
       47 SETTABLEKS                       R6 R5 K9 ["overlayTarget"]
       49 NEWCLOSURE                       R6 P4
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          UPVAL U8
       53 CAPTURE                          UPVAL U10
       54 CAPTURE                          UPVAL U11
       55 CAPTURE                          UPVAL U12
       56 CAPTURE                          UPVAL U13
       57 CAPTURE                          UPVAL U4
       58 SETTABLEKS                       R6 R5 K10 ["onItemToggled"]
       60 MOVE                             R6 R0
       61 MOVE                             R7 R1
       62 GETUPVAL                         R8 14
       63 MOVE                             R9 R2
       64 GETUPVAL                         R10 15
       65 LOADB                            R11 0
       66 CALL                             R3 8 0
       67 NEWCLOSURE                       R3 P5
       68 CAPTURE                          VAL R2
       69 LOADNIL                          R4
       70 RETURN                           R3 2

PROTO_70:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_71:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"templateFn", "templateProps", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 SETTABLEKS                       R5 R4 K0 ["templateFn"]
        7 GETUPVAL                         R5 2
        8 SETTABLEKS                       R5 R4 K1 ["templateProps"]
       10 SETTABLEKS                       R0 R4 K2 ["parent"]
       12 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       14 GETUPVAL                         R5 3
       15 MOVE                             R6 R2
       16 GETUPVAL                         R7 4
       17 CALL                             R3 4 0
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          VAL R2
       20 LOADNIL                          R4
       21 RETURN                           R3 2

PROTO_72:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_73:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R5 2
        5 MOVE                             R6 R0
        6 MOVE                             R7 R1
        7 GETUPVAL                         R8 3
        8 MOVE                             R9 R2
        9 GETUPVAL                         R10 4
       10 LOADB                            R11 0
       11 CALL                             R3 8 0
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R2
       14 LOADNIL                          R4
       15 RETURN                           R3 2

PROTO_74:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_75:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"when", "thenFn", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          UPVAL U2
        7 CALL                             R5 1 1
        8 SETTABLEKS                       R5 R4 K0 ["when"]
       10 NEWCLOSURE                       R5 P1
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U6
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U8
       18 CAPTURE                          UPVAL U9
       19 CAPTURE                          UPVAL U10
       20 CAPTURE                          UPVAL U11
       21 CAPTURE                          UPVAL U12
       22 CAPTURE                          UPVAL U13
       23 CAPTURE                          UPVAL U14
       24 CAPTURE                          UPVAL U15
       25 CAPTURE                          UPVAL U16
       26 CAPTURE                          UPVAL U17
       27 SETTABLEKS                       R5 R4 K1 ["thenFn"]
       29 SETTABLEKS                       R0 R4 K2 ["parent"]
       31 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       33 DUPTABLE                         R5 K5 [{"when", "thenFn"}]
       34 GETUPVAL                         R6 18
       35 SETTABLEKS                       R6 R5 K0 ["when"]
       37 NEWCLOSURE                       R6 P2
       38 CAPTURE                          UPVAL U19
       39 CAPTURE                          UPVAL U20
       40 CAPTURE                          UPVAL U21
       41 CAPTURE                          UPVAL U16
       42 CAPTURE                          UPVAL U17
       43 SETTABLEKS                       R6 R5 K1 ["thenFn"]
       45 DUPTABLE                         R6 K7 [{"elseFn"}]
       46 NEWCLOSURE                       R7 P3
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          UPVAL U22
       49 CAPTURE                          UPVAL U21
       50 CAPTURE                          UPVAL U16
       51 CAPTURE                          UPVAL U17
       52 SETTABLEKS                       R7 R6 K6 ["elseFn"]
       54 GETUPVAL                         R7 16
       55 MOVE                             R8 R2
       56 GETUPVAL                         R9 17
       57 CALL                             R3 6 0
       58 NEWCLOSURE                       R3 P4
       59 CAPTURE                          VAL R2
       60 LOADNIL                          R4
       61 RETURN                           R3 2

PROTO_76:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["provide"]
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K1 ["Context"]
        6 CALL                             R6 1 1
        7 CALL                             R6 0 1
        8 GETTABLEKS                       R6 R6 K2 ["translate"]
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K0 ["provide"]
       13 GETUPVAL                         R8 2
       14 GETTABLEKS                       R8 R8 K1 ["Context"]
       16 CALL                             R7 1 1
       17 CALL                             R7 0 1
       18 GETUPVAL                         R8 3
       19 GETTABLEKS                       R8 R8 K3 ["live"]
       21 MOVE                             R9 R0
       22 CALL                             R8 1 1
       23 GETUPVAL                         R9 4
       24 NEWCLOSURE                       R10 P0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          VAL R6
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          VAL R8
       29 CALL                             R9 1 1
       30 GETUPVAL                         R10 4
       31 NEWCLOSURE                       R11 P1
       32 CAPTURE                          UPVAL U1
       33 CAPTURE                          VAL R6
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          VAL R8
       36 CALL                             R10 1 1
       37 GETUPVAL                         R11 4
       38 NEWCLOSURE                       R12 P2
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          VAL R6
       41 CAPTURE                          UPVAL U5
       42 CAPTURE                          VAL R8
       43 CALL                             R11 1 1
       44 GETUPVAL                         R12 4
       45 NEWCLOSURE                       R13 P3
       46 CAPTURE                          UPVAL U5
       47 CAPTURE                          VAL R8
       48 CAPTURE                          VAL R11
       49 CALL                             R12 1 1
       50 GETUPVAL                         R13 4
       51 NEWCLOSURE                       R14 P4
       52 CAPTURE                          UPVAL U5
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R12
       55 CALL                             R13 1 1
       56 GETUPVAL                         R14 4
       57 NEWCLOSURE                       R15 P5
       58 CAPTURE                          UPVAL U1
       59 CAPTURE                          VAL R6
       60 CAPTURE                          UPVAL U5
       61 CAPTURE                          VAL R8
       62 CALL                             R14 1 1
       63 GETUPVAL                         R15 4
       64 NEWCLOSURE                       R16 P6
       65 CAPTURE                          UPVAL U1
       66 CAPTURE                          VAL R6
       67 CAPTURE                          UPVAL U5
       68 CAPTURE                          VAL R8
       69 CALL                             R15 1 1
       70 GETUPVAL                         R16 4
       71 NEWCLOSURE                       R17 P7
       72 CAPTURE                          UPVAL U1
       73 CAPTURE                          VAL R6
       74 CAPTURE                          UPVAL U5
       75 CAPTURE                          VAL R8
       76 CALL                             R16 1 1
       77 GETUPVAL                         R17 4
       78 NEWCLOSURE                       R18 P8
       79 CAPTURE                          UPVAL U1
       80 CAPTURE                          VAL R6
       81 CAPTURE                          UPVAL U5
       82 CAPTURE                          VAL R8
       83 CALL                             R17 1 1
       84 GETUPVAL                         R18 4
       85 NEWCLOSURE                       R19 P9
       86 CAPTURE                          UPVAL U1
       87 CAPTURE                          VAL R6
       88 CAPTURE                          UPVAL U5
       89 CAPTURE                          VAL R8
       90 CALL                             R18 1 1
       91 GETUPVAL                         R19 4
       92 NEWCLOSURE                       R20 P10
       93 CAPTURE                          UPVAL U1
       94 CAPTURE                          VAL R6
       95 CAPTURE                          UPVAL U5
       96 CAPTURE                          VAL R8
       97 CALL                             R19 1 1
       98 GETUPVAL                         R20 4
       99 NEWCLOSURE                       R21 P11
      100 CAPTURE                          UPVAL U5
      101 CAPTURE                          VAL R8
      102 CALL                             R20 1 1
      103 GETTABLEKS                       R21 R7 K4 ["components"]
      105 GETTABLEKS                       R21 R21 K5 ["Markdown"]
      107 JUMPIFNOTEQKNIL                  R21 ; [+2]
      109 LOADB                            R22 0 +1
      110 LOADB                            R22 1
      111 GETUPVAL                         R23 4
      112 NEWCLOSURE                       R24 P12
      113 CAPTURE                          UPVAL U5
      114 CAPTURE                          VAL R8
      115 CAPTURE                          VAL R22
      116 CALL                             R23 1 1
      117 GETTABLEKS                       R24 R7 K6 ["openLink"]
      119 GETUPVAL                         R25 4
      120 NEWCLOSURE                       R26 P13
      121 CAPTURE                          VAL R23
      122 CAPTURE                          VAL R9
      123 CALL                             R25 1 1
      124 GETUPVAL                         R26 4
      125 NEWCLOSURE                       R27 P14
      126 CAPTURE                          UPVAL U5
      127 CAPTURE                          VAL R8
      128 CALL                             R26 1 1
      129 GETUPVAL                         R27 4
      130 NEWCLOSURE                       R28 P15
      131 CAPTURE                          UPVAL U5
      132 CAPTURE                          VAL R8
      133 CALL                             R27 1 1
      134 GETUPVAL                         R28 4
      135 NEWCLOSURE                       R29 P16
      136 CAPTURE                          VAL R27
      137 CAPTURE                          UPVAL U5
      138 CAPTURE                          VAL R8
      139 CALL                             R28 1 1
      140 GETUPVAL                         R29 4
      141 NEWCLOSURE                       R30 P17
      142 CAPTURE                          VAL R27
      143 CAPTURE                          VAL R9
      144 CAPTURE                          UPVAL U5
      145 CAPTURE                          VAL R8
      146 CALL                             R29 1 1
      147 GETUPVAL                         R30 4
      148 NEWCLOSURE                       R31 P18
      149 CAPTURE                          VAL R28
      150 CAPTURE                          UPVAL U5
      151 CAPTURE                          VAL R8
      152 CAPTURE                          VAL R25
      153 CALL                             R30 1 1
      154 GETUPVAL                         R31 4
      155 NEWCLOSURE                       R32 P19
      156 CAPTURE                          UPVAL U5
      157 CAPTURE                          VAL R7
      158 CAPTURE                          VAL R27
      159 CALL                             R31 1 1
      160 GETUPVAL                         R32 4
      161 NEWCLOSURE                       R33 P20
      162 CAPTURE                          VAL R31
      163 CALL                             R32 1 1
      164 GETUPVAL                         R33 4
      165 NEWCLOSURE                       R34 P21
      166 CAPTURE                          UPVAL U5
      167 CAPTURE                          VAL R8
      168 CAPTURE                          VAL R7
      169 CALL                             R33 1 1
      170 GETUPVAL                         R34 4
      171 NEWCLOSURE                       R35 P22
      172 CAPTURE                          UPVAL U5
      173 CAPTURE                          VAL R8
      174 CAPTURE                          VAL R33
      175 CALL                             R34 1 1
      176 GETUPVAL                         R35 4
      177 NEWCLOSURE                       R36 P23
      178 CAPTURE                          UPVAL U5
      179 CAPTURE                          VAL R8
      180 CAPTURE                          VAL R33
      181 CALL                             R35 1 1
      182 GETUPVAL                         R36 4
      183 NEWCLOSURE                       R37 P24
      184 CAPTURE                          UPVAL U5
      185 CAPTURE                          VAL R8
      186 CALL                             R36 1 1
      187 GETUPVAL                         R37 4
      188 NEWCLOSURE                       R38 P25
      189 CAPTURE                          VAL R27
      190 CALL                             R37 1 1
      191 GETUPVAL                         R38 4
      192 NEWCLOSURE                       R39 P26
      193 CAPTURE                          VAL R27
      194 CAPTURE                          UPVAL U5
      195 CAPTURE                          VAL R8
      196 CALL                             R38 1 1
      197 GETIMPORT                        R39 K9 [table.clone]
      199 MOVE                             R40 R8
      200 CALL                             R39 1 1
      201 DUPTABLE                         R40 K18 [{"label", "description", "hint", "emptyText", "name", "subtitle", "actionText", "actionDisabledReason"}]
      202 SETTABLEKS                       R9 R40 K10 ["label"]
      204 SETTABLEKS                       R10 R40 K11 ["description"]
      206 SETTABLEKS                       R11 R40 K12 ["hint"]
      208 SETTABLEKS                       R14 R40 K13 ["emptyText"]
      210 SETTABLEKS                       R15 R40 K14 ["name"]
      212 SETTABLEKS                       R16 R40 K15 ["subtitle"]
      214 SETTABLEKS                       R17 R40 K16 ["actionText"]
      216 SETTABLEKS                       R18 R40 K17 ["actionDisabledReason"]
      218 MOVE                             R41 R40
      219 LOADNIL                          R42
      220 LOADNIL                          R43
      221 FORGPREP                         R41
      222 GETTABLE                         R46 R8 R44
      223 JUMPIFEQKNIL                     R46 ; [+2]
      225 SETTABLE                         R45 R39 R44
      226 FORGLOOP                         R41 2 ; [-5]
      228 SETTABLEKS                       R19 R39 K19 ["options"]
      230 SETTABLEKS                       R20 R39 K20 ["value"]
      232 SETTABLEKS                       R30 R39 K10 ["label"]
      234 SETTABLEKS                       R9 R39 K21 ["accessibilityLabel"]
      236 GETTABLEKS                       R41 R8 K22 ["fieldTag"]
      238 SETTABLEKS                       R41 R39 K23 ["tag"]
      240 SETTABLEKS                       R37 R39 K24 ["type"]
      242 SETTABLEKS                       R38 R39 K25 ["variant"]
      244 GETTABLEKS                       R42 R8 K27 ["size"]
      246 ORK                              R41 R42 K26 ["XSmall"]
      247 SETTABLEKS                       R41 R39 K27 ["size"]
      249 SETTABLEKS                       R13 R39 K12 ["hint"]
      251 SETTABLEKS                       R33 R39 K28 ["isDisabled"]
      253 GETTABLEKS                       R41 R7 K29 ["overlayTarget"]
      255 SETTABLEKS                       R41 R39 K29 ["overlayTarget"]
      257 NEWCLOSURE                       R41 P27
      258 CAPTURE                          VAL R8
      259 CAPTURE                          UPVAL U6
      260 CAPTURE                          VAL R27
      261 CAPTURE                          VAL R7
      262 CAPTURE                          VAL R26
      263 SETTABLEKS                       R41 R39 K30 ["onValueChanged"]
      265 NEWCLOSURE                       R41 P28
      266 CAPTURE                          VAL R7
      267 CAPTURE                          UPVAL U6
      268 CAPTURE                          VAL R26
      269 SETTABLEKS                       R41 R39 K31 ["onTextChanged"]
      271 NEWCLOSURE                       R41 P29
      272 CAPTURE                          VAL R8
      273 CAPTURE                          VAL R7
      274 CAPTURE                          UPVAL U6
      275 CAPTURE                          VAL R36
      276 NEWCLOSURE                       R42 P30
      277 CAPTURE                          VAL R8
      278 CAPTURE                          VAL R7
      279 CAPTURE                          UPVAL U6
      280 CAPTURE                          VAL R36
      281 SETTABLEKS                       R34 R39 K32 ["actionDisabled"]
      283 SETTABLEKS                       R41 R39 K33 ["onActivated"]
      285 SETTABLEKS                       R42 R39 K34 ["onAction"]
      287 GETUPVAL                         R43 4
      288 NEWCLOSURE                       R44 P31
      289 CAPTURE                          UPVAL U3
      290 CAPTURE                          VAL R19
      291 CAPTURE                          VAL R27
      292 CAPTURE                          UPVAL U5
      293 CAPTURE                          VAL R8
      294 CAPTURE                          VAL R14
      295 CAPTURE                          VAL R9
      296 CALL                             R43 1 1
      297 GETUPVAL                         R44 7
      298 DUPTABLE                         R45 K39 [{"when", "thenFn", "parent", "childOrder"}]
      299 SETTABLEKS                       R28 R45 K35 ["when"]
      301 NEWCLOSURE                       R46 P32
      302 CAPTURE                          UPVAL U8
      303 CAPTURE                          UPVAL U9
      304 CAPTURE                          UPVAL U10
      305 CAPTURE                          VAL R29
      306 CAPTURE                          VAL R35
      307 CAPTURE                          UPVAL U7
      308 CAPTURE                          UPVAL U4
      309 CAPTURE                          VAL R27
      310 CAPTURE                          UPVAL U11
      311 CAPTURE                          UPVAL U5
      312 CAPTURE                          VAL R43
      313 CAPTURE                          VAL R30
      314 CAPTURE                          VAL R9
      315 CAPTURE                          VAL R33
      316 CAPTURE                          VAL R7
      317 CAPTURE                          UPVAL U6
      318 CAPTURE                          VAL R26
      319 CAPTURE                          UPVAL U3
      320 CAPTURE                          VAL R8
      321 CAPTURE                          UPVAL U12
      322 CAPTURE                          VAL R32
      323 CAPTURE                          UPVAL U13
      324 CAPTURE                          VAL R31
      325 CAPTURE                          VAL R39
      326 CAPTURE                          UPVAL U14
      327 CAPTURE                          VAL R3
      328 CAPTURE                          VAL R5
      329 SETTABLEKS                       R46 R45 K36 ["thenFn"]
      331 SETTABLEKS                       R1 R45 K37 ["parent"]
      333 SETTABLEKS                       R2 R45 K38 ["childOrder"]
      335 DUPTABLE                         R46 K40 [{"when", "thenFn"}]
      336 SETTABLEKS                       R23 R46 K35 ["when"]
      338 NEWCLOSURE                       R47 P33
      339 CAPTURE                          UPVAL U8
      340 CAPTURE                          UPVAL U9
      341 CAPTURE                          UPVAL U13
      342 CAPTURE                          VAL R21
      343 CAPTURE                          VAL R9
      344 CAPTURE                          VAL R24
      345 CAPTURE                          UPVAL U7
      346 CAPTURE                          UPVAL U4
      347 CAPTURE                          VAL R27
      348 CAPTURE                          UPVAL U11
      349 CAPTURE                          UPVAL U5
      350 CAPTURE                          VAL R43
      351 CAPTURE                          VAL R30
      352 CAPTURE                          VAL R33
      353 CAPTURE                          VAL R7
      354 CAPTURE                          UPVAL U6
      355 CAPTURE                          VAL R26
      356 CAPTURE                          UPVAL U3
      357 CAPTURE                          VAL R8
      358 CAPTURE                          UPVAL U12
      359 CAPTURE                          VAL R32
      360 CAPTURE                          VAL R31
      361 CAPTURE                          VAL R39
      362 CAPTURE                          UPVAL U14
      363 CAPTURE                          VAL R3
      364 CAPTURE                          VAL R5
      365 SETTABLEKS                       R47 R46 K36 ["thenFn"]
      367 DUPTABLE                         R47 K42 [{"elseFn"}]
      368 NEWCLOSURE                       R48 P34
      369 CAPTURE                          UPVAL U7
      370 CAPTURE                          UPVAL U4
      371 CAPTURE                          VAL R27
      372 CAPTURE                          UPVAL U8
      373 CAPTURE                          UPVAL U11
      374 CAPTURE                          UPVAL U5
      375 CAPTURE                          VAL R43
      376 CAPTURE                          VAL R30
      377 CAPTURE                          VAL R9
      378 CAPTURE                          VAL R33
      379 CAPTURE                          VAL R7
      380 CAPTURE                          UPVAL U6
      381 CAPTURE                          VAL R26
      382 CAPTURE                          UPVAL U3
      383 CAPTURE                          VAL R8
      384 CAPTURE                          UPVAL U12
      385 CAPTURE                          VAL R3
      386 CAPTURE                          VAL R5
      387 CAPTURE                          VAL R32
      388 CAPTURE                          UPVAL U13
      389 CAPTURE                          VAL R31
      390 CAPTURE                          VAL R39
      391 CAPTURE                          UPVAL U14
      392 SETTABLEKS                       R48 R47 K41 ["elseFn"]
      394 MOVE                             R48 R3
      395 MOVE                             R49 R4
      396 MOVE                             R50 R5
      397 CALL                             R44 6 0
      398 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["BloxAdapter"]
        9 GETIMPORT                        R2 K6 [require]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R3 R2 K7 ["runtime"]
       15 GETTABLEKS                       R4 R3 K8 ["component"]
       17 GETTABLEKS                       R5 R3 K9 ["mountComponent"]
       19 GETTABLEKS                       R6 R3 K10 ["runIf"]
       21 GETTABLEKS                       R7 R3 K11 ["runPut"]
       23 GETTABLEKS                       R8 R2 K12 ["use"]
       25 GETTABLEKS                       R9 R2 K13 ["peek"]
       27 GETTABLEKS                       R10 R2 K14 ["memo"]
       29 GETTABLEKS                       R11 R2 K13 ["peek"]
       31 GETIMPORT                        R12 K6 [require]
       33 GETIMPORT                        R13 K1 [script]
       35 GETTABLEKS                       R13 R13 K15 ["Parent"]
       37 GETTABLEKS                       R13 R13 K16 ["FormContext"]
       39 CALL                             R12 1 1
       40 GETIMPORT                        R13 K6 [require]
       42 GETTABLEKS                       R14 R0 K17 ["form"]
       44 GETTABLEKS                       R14 R14 K18 ["FormLocalization"]
       46 CALL                             R13 1 1
       47 GETIMPORT                        R14 K6 [require]
       49 GETIMPORT                        R15 K1 [script]
       51 GETTABLEKS                       R15 R15 K15 ["Parent"]
       53 GETTABLEKS                       R15 R15 K19 ["FormNodeProps"]
       55 CALL                             R14 1 1
       56 GETIMPORT                        R15 K6 [require]
       58 GETIMPORT                        R16 K1 [script]
       60 GETTABLEKS                       R16 R16 K15 ["Parent"]
       62 GETTABLEKS                       R16 R16 K20 ["Registry"]
       64 CALL                             R15 1 1
       65 GETTABLEKS                       R15 R15 K21 ["MultiSelect"]
       67 GETIMPORT                        R16 K6 [require]
       69 GETIMPORT                        R17 K1 [script]
       71 GETTABLEKS                       R17 R17 K15 ["Parent"]
       73 GETTABLEKS                       R17 R17 K20 ["Registry"]
       75 CALL                             R16 1 1
       76 GETTABLEKS                       R16 R16 K22 ["Field"]
       78 GETIMPORT                        R17 K6 [require]
       80 GETIMPORT                        R18 K1 [script]
       82 GETTABLEKS                       R18 R18 K15 ["Parent"]
       84 GETTABLEKS                       R18 R18 K20 ["Registry"]
       86 CALL                             R17 1 1
       87 GETTABLEKS                       R17 R17 K23 ["Text"]
       89 GETIMPORT                        R18 K6 [require]
       91 GETIMPORT                        R19 K1 [script]
       93 GETTABLEKS                       R19 R19 K15 ["Parent"]
       95 GETTABLEKS                       R19 R19 K20 ["Registry"]
       97 CALL                             R18 1 1
       98 GETTABLEKS                       R18 R18 K24 ["View"]
      100 MOVE                             R19 R4
      101 DUPCLOSURE                       R20 K25 [PROTO_76]
      102 CAPTURE                          VAL R2
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R14
      106 CAPTURE                          VAL R10
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R5
      111 CAPTURE                          VAL R18
      112 CAPTURE                          VAL R17
      113 CAPTURE                          VAL R15
      114 CAPTURE                          VAL R9
      115 CAPTURE                          VAL R7
      116 CAPTURE                          VAL R16
      117 DUPTABLE                         R21 K28 [{["tier"] = 2}]
      118 CALL                             R19 2 1
      119 RETURN                           R19 1
