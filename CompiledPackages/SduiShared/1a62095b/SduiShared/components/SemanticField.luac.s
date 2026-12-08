PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 JUMPIF                           R2 ; [+2]
        4 NEWTABLE                         R2 0 0
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETTABLEKS                       R7 R6 K0 ["id"]
       11 JUMPIF                           R7 ; [+2]
       12 GETTABLEKS                       R7 R6 K1 ["value"]
       14 JUMPIFEQKNIL                     R7 ; [+17]
       16 DUPTABLE                         R10 K3 [{"id", "text"}]
       17 SETTABLEKS                       R7 R10 K0 ["id"]
       19 GETTABLEKS                       R11 R6 K2 ["text"]
       21 JUMPIF                           R11 ; [+2]
       22 GETTABLEKS                       R11 R6 K4 ["label"]
       24 SETTABLEKS                       R11 R10 K2 ["text"]
       26 FASTCALL2                        TABLE_INSERT R1 R10 ; [+4]
       28 MOVE                             R9 R1
       29 GETIMPORT                        R8 K7 [table.insert]
       31 CALL                             R8 2 0
       32 FORGLOOP                         R2 2 ; [-24]
       34 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["id"]
        5 CALL                             R2 2 1
        6 GETUPVAL                         R3 0
        7 MOVE                             R4 R0
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K1 ["value"]
       11 CALL                             R3 2 1
       12 JUMPIFEQ                         R2 R3 ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["Hover"]
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADB                            R2 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["Pressed"]
        7 JUMPIFEQ                         R1 R3 ; [+8]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["SelectedPressed"]
       12 JUMPIFEQ                         R1 R3 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 GETUPVAL                         R5 3
       10 MOVE                             R6 R0
       11 CALL                             R5 1 1
       12 JUMPIFNOT                        R5 ; [+23]
       13 JUMPIFNOT                        R1 ; [+7]
       14 GETTABLEKS                       R4 R2 K0 ["Color"]
       16 GETTABLEKS                       R4 R4 K1 ["Shift"]
       18 GETTABLEKS                       R4 R4 K2 ["Shift_400"]
       20 RETURN                           R4 1
       21 JUMPIFNOT                        R3 ; [+7]
       22 GETTABLEKS                       R4 R2 K0 ["Color"]
       24 GETTABLEKS                       R4 R4 K1 ["Shift"]
       26 GETTABLEKS                       R4 R4 K2 ["Shift_400"]
       28 RETURN                           R4 1
       29 GETTABLEKS                       R4 R2 K0 ["Color"]
       31 GETTABLEKS                       R4 R4 K1 ["Shift"]
       33 GETTABLEKS                       R4 R4 K3 ["Shift_300"]
       35 RETURN                           R4 1
       36 JUMPIFNOT                        R1 ; [+7]
       37 GETTABLEKS                       R4 R2 K0 ["Color"]
       39 GETTABLEKS                       R4 R4 K1 ["Shift"]
       41 GETTABLEKS                       R4 R4 K2 ["Shift_400"]
       43 RETURN                           R4 1
       44 JUMPIFNOT                        R3 ; [+7]
       45 GETTABLEKS                       R4 R2 K0 ["Color"]
       47 GETTABLEKS                       R4 R4 K1 ["Shift"]
       49 GETTABLEKS                       R4 R4 K3 ["Shift_300"]
       51 RETURN                           R4 1
       52 DUPTABLE                         R4 K6 [{["Transparency"] = 1}]
       53 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["id"]
        5 CALL                             R2 2 -1
        6 FASTCALL                         TOSTRING ; [+2]
        7 GETIMPORT                        R1 K2 [tostring]
        9 CALL                             R1 -1 1
       10 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onActivated"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["id"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K3 [{[1], ["tag"] = "auto-x text-label-medium content-emphasis"}]
        3 GETUPVAL                         R8 2
        4 GETTABLEKS                       R8 R8 K4 ["text"]
        6 SETTABLEKS                       R8 R7 K0 ["Text"]
        8 MOVE                             R8 R0
        9 MOVE                             R9 R1
       10 MOVE                             R10 R2
       11 MOVE                             R11 R3
       12 MOVE                             R12 R4
       13 LOADB                            R13 0
       14 CALL                             R5 8 0
       15 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["provide"]
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K1 ["provider"]
        6 CALL                             R6 1 1
        7 GETUPVAL                         R7 2
        8 NEWCLOSURE                       R8 P0
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R0
       11 CALL                             R7 1 1
       12 GETUPVAL                         R8 4
       13 GETUPVAL                         R9 5
       14 GETTABLEKS                       R9 R9 K2 ["Default"]
       16 CALL                             R8 1 2
       17 GETUPVAL                         R10 2
       18 NEWCLOSURE                       R11 P1
       19 CAPTURE                          VAL R8
       20 CAPTURE                          UPVAL U5
       21 CALL                             R10 1 1
       22 GETUPVAL                         R11 2
       23 NEWCLOSURE                       R12 P2
       24 CAPTURE                          VAL R8
       25 CAPTURE                          UPVAL U5
       26 CALL                             R11 1 1
       27 GETUPVAL                         R12 2
       28 NEWCLOSURE                       R13 P3
       29 CAPTURE                          VAL R11
       30 CAPTURE                          VAL R6
       31 CAPTURE                          VAL R10
       32 CAPTURE                          VAL R7
       33 GETUPVAL                         R14 6
       34 CALL                             R12 2 1
       35 GETUPVAL                         R13 7
       36 GETUPVAL                         R14 8
       37 DUPTABLE                         R15 K13 [{["Name"], ["LayoutOrder"], ["tag"] = "row align-x-center align-y-center size-0-full auto-x padding-x-medium radius-small", ["backgroundStyle"], ["stateLayer"], ["isDisabled"], ["onStateChanged"], ["onActivated"], ["children"]}]
       38 GETUPVAL                         R16 2
       39 NEWCLOSURE                       R17 P4
       40 CAPTURE                          UPVAL U3
       41 CAPTURE                          VAL R0
       42 CALL                             R16 1 1
       43 SETTABLEKS                       R16 R15 K3 ["Name"]
       45 GETTABLEKS                       R16 R0 K14 ["layoutOrder"]
       47 SETTABLEKS                       R16 R15 K4 ["LayoutOrder"]
       49 SETTABLEKS                       R12 R15 K7 ["backgroundStyle"]
       51 DUPTABLE                         R16 K16 [{"affordance"}]
       52 GETUPVAL                         R17 9
       53 GETTABLEKS                       R17 R17 K17 ["None"]
       55 SETTABLEKS                       R17 R16 K15 ["affordance"]
       57 SETTABLEKS                       R16 R15 K8 ["stateLayer"]
       59 GETTABLEKS                       R16 R0 K9 ["isDisabled"]
       61 SETTABLEKS                       R16 R15 K9 ["isDisabled"]
       63 SETTABLEKS                       R9 R15 K10 ["onStateChanged"]
       65 NEWCLOSURE                       R16 P5
       66 CAPTURE                          VAL R0
       67 CAPTURE                          UPVAL U10
       68 SETTABLEKS                       R16 R15 K11 ["onActivated"]
       70 NEWCLOSURE                       R16 P6
       71 CAPTURE                          UPVAL U7
       72 CAPTURE                          UPVAL U11
       73 CAPTURE                          VAL R0
       74 SETTABLEKS                       R16 R15 K12 ["children"]
       76 MOVE                             R16 R1
       77 MOVE                             R17 R2
       78 MOVE                             R18 R3
       79 MOVE                             R19 R4
       80 MOVE                             R20 R5
       81 LOADB                            R21 0
       82 CALL                             R13 8 0
       83 RETURN                           R0 0

PROTO_9:
        0 JUMPIFNOT                        R0 ; [+6]
        1 LOADK                            R3 K0 ["TextBox"]
        2 LOADB                            R4 1
        3 NAMECALL                         R1 R0 K1 ["FindFirstChildWhichIsA"]
        5 CALL                             R1 3 1
        6 JUMP                             ; [+1]
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["maximum"]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+5]
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K1 ["max"]
       10 CALL                             R1 1 1
       11 FASTCALL1                        TYPE R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K3 [type]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K4 ["number"] ; [+30]
       18 LOADN                            R2 0
       19 JUMPIFNOTLE                      R2 R1 ; [+27]
       21 GETIMPORT                        R2 K7 [utf8.offset]
       23 MOVE                             R3 R0
       24 ADDK                             R4 R1 K8 [1]
       25 CALL                             R2 2 1
       26 JUMPIFEQKNIL                     R2 ; [+20]
       28 LOADN                            R5 1
       29 SUBK                             R6 R2 K8 [1]
       30 FASTCALL3                        STRING_SUB R0 R5 R6
       32 MOVE                             R4 R0
       33 GETIMPORT                        R3 K11 [string.sub]
       35 CALL                             R3 3 1
       36 MOVE                             R0 R3
       37 GETUPVAL                         R3 2
       38 JUMPIFNOT                        R3 ; [+8]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K12 ["Text"]
       42 JUMPIFEQ                         R3 R0 ; [+4]
       44 GETUPVAL                         R3 2
       45 SETTABLEKS                       R0 R3 K12 ["Text"]
       47 GETUPVAL                         R2 1
       48 GETTABLEKS                       R2 R2 K13 ["onValueChanged"]
       50 JUMPIFEQKNIL                     R2 ; [+6]
       52 GETUPVAL                         R2 1
       53 GETTABLEKS                       R2 R2 K13 ["onValueChanged"]
       55 MOVE                             R3 R0
       56 CALL                             R2 1 0
       57 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["type"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 ["text"]
        7 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["segmented"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_13:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 JUMPIFNOTEQKS                    R2 K0 ["switch"] ; [+11]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["variant"]
       11 CALL                             R2 2 1
       12 JUMPIFEQKS                       R2 K2 ["checkbox"] ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["entity"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["media"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+10]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K0 ["variant"]
        9 CALL                             R2 2 1
       10 JUMPIFEQKS                       R2 K1 ["video"] ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["textarea"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADB                            R2 1
        4 JUMPIFEQKS                       R1 K0 ["robux"] ; [+5]
        6 JUMPIFEQKS                       R1 K1 ["number"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 RETURN                           R2 1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["textbox"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K0 ["options"]
        6 CALL                             R2 2 -1
        7 CALL                             R1 -1 1
        8 RETURN                           R1 1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["thumbnailId"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R3 0
        7 MOVE                             R4 R0
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K1 ["thumbnailType"]
       11 CALL                             R3 2 1
       12 JUMPIFNOTEQKS                    R3 K2 ["GameIcon"] ; [+17]
       14 FASTCALL1                        TYPE R1 ; [+3]
       15 MOVE                             R4 R1
       16 GETIMPORT                        R3 K4 [type]
       18 CALL                             R3 1 1
       19 JUMPIFNOTEQKS                    R3 K5 ["number"] ; [+10]
       21 LOADN                            R3 0
       22 JUMPIFNOTLT                      R3 R1 ; [+7]
       24 LOADK                            R2 K6 ["rbxthumb://type=GameIcon&id=%*&w=150&h=150"]
       25 MOVE                             R4 R1
       26 NAMECALL                         R2 R2 K7 ["format"]
       28 CALL                             R2 2 1
       29 RETURN                           R2 1
       30 GETUPVAL                         R2 0
       31 MOVE                             R3 R0
       32 GETUPVAL                         R4 1
       33 GETTABLEKS                       R4 R4 K8 ["image"]
       35 CALL                             R2 2 1
       36 RETURN                           R2 1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K0 ["status"]
        8 CALL                             R2 2 1
        9 JUMPIF                           R2 ; [+7]
       10 JUMPIFEQKNIL                     R1 ; [+3]
       12 JUMPIFNOTEQKS                    R1 K1 [""] ; [+3]
       14 LOADK                            R2 K2 ["empty"]
       15 RETURN                           R2 1
       16 LOADK                            R2 K3 ["ready"]
       17 RETURN                           R2 1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["tileWidth"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 0
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K1 ["tileHeight"]
       11 CALL                             R2 2 1
       12 FASTCALL1                        TYPE R1 ; [+3]
       13 MOVE                             R5 R1
       14 GETIMPORT                        R4 K3 [type]
       16 CALL                             R4 1 1
       17 JUMPIFNOTEQKS                    R4 K4 ["number"] ; [+14]
       19 FASTCALL1                        TYPE R2 ; [+3]
       20 MOVE                             R5 R2
       21 GETIMPORT                        R4 K3 [type]
       23 CALL                             R4 1 1
       24 JUMPIFNOTEQKS                    R4 K4 ["number"] ; [+7]
       26 GETIMPORT                        R3 K7 [UDim2.fromOffset]
       28 MOVE                             R4 R1
       29 MOVE                             R5 R2
       30 CALL                             R3 2 1
       31 RETURN                           R3 1
       32 GETUPVAL                         R4 0
       33 MOVE                             R5 R0
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K8 ["variant"]
       37 CALL                             R4 2 1
       38 JUMPIFNOTEQKS                    R4 K9 ["illustration"] ; [+7]
       40 GETIMPORT                        R3 K7 [UDim2.fromOffset]
       42 LOADN                            R4 280
       43 LOADN                            R5 158
       44 CALL                             R3 2 1
       45 RETURN                           R3 1
       46 GETUPVAL                         R4 0
       47 MOVE                             R5 R0
       48 GETUPVAL                         R6 1
       49 GETTABLEKS                       R6 R6 K10 ["size"]
       51 CALL                             R4 2 1
       52 JUMPIFNOTEQKS                    R4 K11 ["Small"] ; [+7]
       54 GETIMPORT                        R3 K7 [UDim2.fromOffset]
       56 LOADN                            R4 80
       57 LOADN                            R5 80
       58 CALL                             R3 2 1
       59 RETURN                           R3 1
       60 GETUPVAL                         R4 0
       61 MOVE                             R5 R0
       62 GETUPVAL                         R6 1
       63 GETTABLEKS                       R6 R6 K12 ["shape"]
       65 CALL                             R4 2 1
       66 JUMPIFNOTEQKS                    R4 K13 ["Landscape"] ; [+7]
       68 GETIMPORT                        R3 K7 [UDim2.fromOffset]
       70 LOADN                            R4 220
       71 LOADN                            R5 124
       72 CALL                             R3 2 1
       73 RETURN                           R3 1
       74 GETIMPORT                        R3 K7 [UDim2.fromOffset]
       76 LOADN                            R4 110
       77 LOADN                            R5 110
       78 CALL                             R3 2 1
       79 RETURN                           R3 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["isDisabled"]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+10]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["onValueChanged"]
        9 JUMPIFEQKNIL                     R1 ; [+6]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K1 ["onValueChanged"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["label"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [""]
        7 RETURN                           R1 1

PROTO_26:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["value"]
        5 CALL                             R2 2 1
        6 JUMPIFEQKB                       R2 TRUE ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_28:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K9 [{[1], ["label"], ["isChecked"], ["isDisabled"], ["placement"] = "Start", ["size"] = "Small", ["onActivated"]}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K10 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 3
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U2
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K1 ["label"]
       17 GETUPVAL                         R6 3
       18 NEWCLOSURE                       R7 P1
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U2
       21 CALL                             R6 1 1
       22 SETTABLEKS                       R6 R5 K2 ["isChecked"]
       24 GETUPVAL                         R6 2
       25 GETTABLEKS                       R6 R6 K3 ["isDisabled"]
       27 SETTABLEKS                       R6 R5 K3 ["isDisabled"]
       29 GETUPVAL                         R6 2
       30 GETTABLEKS                       R6 R6 K11 ["onValueChanged"]
       32 SETTABLEKS                       R6 R5 K8 ["onActivated"]
       34 MOVE                             R6 R0
       35 MOVE                             R7 R1
       36 GETUPVAL                         R8 5
       37 MOVE                             R9 R2
       38 GETUPVAL                         R10 6
       39 LOADB                            R11 0
       40 CALL                             R3 8 0
       41 NEWCLOSURE                       R3 P2
       42 CAPTURE                          VAL R2
       43 LOADNIL                          R4
       44 RETURN                           R3 2

PROTO_29:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K6 [{"id", "text", "value", "layoutOrder", "isDisabled", "onActivated"}]
        3 GETUPVAL                         R8 2
        4 MOVE                             R9 R1
        5 LOADK                            R10 K0 ["id"]
        6 CALL                             R8 2 1
        7 SETTABLEKS                       R8 R7 K0 ["id"]
        9 GETTABLEKS                       R8 R1 K1 ["text"]
       11 SETTABLEKS                       R8 R7 K1 ["text"]
       13 GETUPVAL                         R8 3
       14 GETTABLEKS                       R8 R8 K2 ["value"]
       16 SETTABLEKS                       R8 R7 K2 ["value"]
       18 SETTABLEKS                       R0 R7 K3 ["layoutOrder"]
       20 GETUPVAL                         R8 3
       21 GETTABLEKS                       R8 R8 K4 ["isDisabled"]
       23 SETTABLEKS                       R8 R7 K4 ["isDisabled"]
       25 GETUPVAL                         R8 4
       26 SETTABLEKS                       R8 R7 K5 ["onActivated"]
       28 MOVE                             R8 R2
       29 MOVE                             R9 R3
       30 GETUPVAL                         R10 5
       31 MOVE                             R11 R4
       32 GETUPVAL                         R12 6
       33 LOADB                            R13 0
       34 CALL                             R5 8 0
       35 NEWCLOSURE                       R5 P0
       36 CAPTURE                          VAL R4
       37 LOADNIL                          R6
       38 LOADNIL                          R7
       39 RETURN                           R5 3

PROTO_31:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K6 [{[1], ["keyBy"] = "id", ["each"], ["parent"], ["childOrder"]}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["items"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          VAL R2
       12 CAPTURE                          VAL R4
       13 SETTABLEKS                       R7 R6 K3 ["each"]
       15 SETTABLEKS                       R0 R6 K4 ["parent"]
       17 SETTABLEKS                       R1 R6 K5 ["childOrder"]
       19 MOVE                             R7 R2
       20 MOVE                             R8 R3
       21 MOVE                             R9 R4
       22 CALL                             R5 4 0
       23 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_33:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K4 [{[1], ["tag"] = "row align-y-center gap-xxsmall auto-x size-0-1000 padding-xsmall bg-surface-300 radius-medium", ["children"]}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K5 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U6
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U7
       18 SETTABLEKS                       R6 R5 K3 ["children"]
       20 MOVE                             R6 R0
       21 MOVE                             R7 R1
       22 GETUPVAL                         R8 8
       23 MOVE                             R9 R2
       24 GETUPVAL                         R10 9
       25 LOADB                            R11 0
       26 CALL                             R3 8 0
       27 NEWCLOSURE                       R3 P1
       28 CAPTURE                          VAL R2
       29 LOADNIL                          R4
       30 RETURN                           R3 2

PROTO_34:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_35:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K16 [{[1], ["kind"], ["id"], ["name"], ["size"], ["label"], ["nameTag"], ["avatarSize"], ["actionWidth"], ["actionAutoWidth"] = True, ["subtitle"], ["actionText"], ["actionDisabled"], ["actionDisabledReason"], ["onAction"]}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K2 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 2
       11 GETTABLEKS                       R6 R6 K1 ["kind"]
       13 SETTABLEKS                       R6 R5 K1 ["kind"]
       15 GETUPVAL                         R6 2
       16 GETTABLEKS                       R6 R6 K17 ["entityId"]
       18 SETTABLEKS                       R6 R5 K2 ["id"]
       20 GETUPVAL                         R6 2
       21 GETTABLEKS                       R6 R6 K3 ["name"]
       23 SETTABLEKS                       R6 R5 K3 ["name"]
       25 GETUPVAL                         R6 2
       26 GETTABLEKS                       R6 R6 K4 ["size"]
       28 SETTABLEKS                       R6 R5 K4 ["size"]
       30 GETUPVAL                         R6 2
       31 GETTABLEKS                       R6 R6 K5 ["label"]
       33 SETTABLEKS                       R6 R5 K5 ["label"]
       35 GETUPVAL                         R6 2
       36 GETTABLEKS                       R6 R6 K6 ["nameTag"]
       38 SETTABLEKS                       R6 R5 K6 ["nameTag"]
       40 GETUPVAL                         R6 2
       41 GETTABLEKS                       R6 R6 K7 ["avatarSize"]
       43 SETTABLEKS                       R6 R5 K7 ["avatarSize"]
       45 GETUPVAL                         R6 2
       46 GETTABLEKS                       R6 R6 K8 ["actionWidth"]
       48 SETTABLEKS                       R6 R5 K8 ["actionWidth"]
       50 GETUPVAL                         R6 2
       51 GETTABLEKS                       R6 R6 K11 ["subtitle"]
       53 SETTABLEKS                       R6 R5 K11 ["subtitle"]
       55 GETUPVAL                         R6 2
       56 GETTABLEKS                       R6 R6 K12 ["actionText"]
       58 SETTABLEKS                       R6 R5 K12 ["actionText"]
       60 GETUPVAL                         R6 2
       61 GETTABLEKS                       R6 R6 K13 ["actionDisabled"]
       63 SETTABLEKS                       R6 R5 K13 ["actionDisabled"]
       65 GETUPVAL                         R6 2
       66 GETTABLEKS                       R6 R6 K14 ["actionDisabledReason"]
       68 SETTABLEKS                       R6 R5 K14 ["actionDisabledReason"]
       70 GETUPVAL                         R6 2
       71 GETTABLEKS                       R6 R6 K15 ["onAction"]
       73 SETTABLEKS                       R6 R5 K15 ["onAction"]
       75 MOVE                             R6 R0
       76 MOVE                             R7 R1
       77 GETUPVAL                         R8 3
       78 MOVE                             R9 R2
       79 GETUPVAL                         R10 4
       80 LOADB                            R11 0
       81 CALL                             R3 8 0
       82 NEWCLOSURE                       R3 P0
       83 CAPTURE                          VAL R2
       84 LOADNIL                          R4
       85 RETURN                           R3 2

PROTO_36:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["emptyTitle"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 ["Gameplay video"]
        7 RETURN                           R1 1

PROTO_37:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["emptyDescription"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 ["Manage the video for your start place."]
        7 RETURN                           R1 1

PROTO_38:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["actionText"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 ["Continue"]
        7 RETURN                           R1 1

PROTO_39:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K3 [{[1], ["tag"] = "auto-y size-full-0 text-label-medium text-align-x-center content-emphasis"}]
        3 GETUPVAL                         R8 2
        4 NEWCLOSURE                       R9 P0
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CALL                             R8 1 1
        8 SETTABLEKS                       R8 R7 K0 ["Text"]
       10 MOVE                             R8 R0
       11 MOVE                             R9 R1
       12 MOVE                             R10 R2
       13 MOVE                             R11 R3
       14 MOVE                             R12 R4
       15 LOADB                            R13 0
       16 CALL                             R5 8 0
       17 GETUPVAL                         R5 0
       18 GETUPVAL                         R6 1
       19 DUPTABLE                         R7 K5 [{[1], ["tag"] = "auto-y size-full-0 text-body-small text-wrap text-align-x-center content-default"}]
       20 GETUPVAL                         R8 2
       21 NEWCLOSURE                       R9 P1
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U4
       24 CALL                             R8 1 1
       25 SETTABLEKS                       R8 R7 K0 ["Text"]
       27 MOVE                             R8 R0
       28 ADDK                             R9 R1 K6 [1]
       29 MOVE                             R10 R2
       30 MOVE                             R11 R3
       31 MOVE                             R12 R4
       32 LOADB                            R13 0
       33 CALL                             R5 8 0
       34 GETUPVAL                         R5 0
       35 GETUPVAL                         R6 5
       36 DUPTABLE                         R7 K12 [{["text"], ["size"] = "XSmall", ["isDisabled"], ["onActivated"]}]
       37 GETUPVAL                         R8 2
       38 NEWCLOSURE                       R9 P2
       39 CAPTURE                          UPVAL U3
       40 CAPTURE                          UPVAL U4
       41 CALL                             R8 1 1
       42 SETTABLEKS                       R8 R7 K7 ["text"]
       44 GETUPVAL                         R8 4
       45 GETTABLEKS                       R8 R8 K10 ["isDisabled"]
       47 SETTABLEKS                       R8 R7 K10 ["isDisabled"]
       49 GETUPVAL                         R8 4
       50 GETTABLEKS                       R8 R8 K11 ["onActivated"]
       52 SETTABLEKS                       R8 R7 K11 ["onActivated"]
       54 MOVE                             R8 R0
       55 ADDK                             R9 R1 K13 [2]
       56 MOVE                             R10 R2
       57 MOVE                             R11 R3
       58 MOVE                             R12 R4
       59 LOADB                            R13 0
       60 CALL                             R5 8 0
       61 RETURN                           R0 0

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
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1], ["Size"], ["tag"] = "col align-x-center align-y-center gap-xsmall padding-xsmall radius-large bg-surface-200 stroke-standard stroke-default", ["children"]}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K6 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 3
       11 SETTABLEKS                       R6 R5 K1 ["Size"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U6
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U7
       20 SETTABLEKS                       R6 R5 K4 ["children"]
       22 MOVE                             R6 R0
       23 MOVE                             R7 R1
       24 GETUPVAL                         R8 8
       25 MOVE                             R9 R2
       26 GETUPVAL                         R10 9
       27 LOADB                            R11 0
       28 CALL                             R3 8 0
       29 NEWCLOSURE                       R3 P1
       30 CAPTURE                          VAL R2
       31 LOADNIL                          R4
       32 RETURN                           R3 2

PROTO_42:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K0 ["label"]
        6 CALL                             R2 2 1
        7 JUMPIFEQKNIL                     R2 ; [+20]
        9 LOADB                            R1 0
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K1 ["displayOnly"]
       15 CALL                             R2 2 1
       16 JUMPIFEQKB                       R2 TRUE ; [+11]
       18 GETUPVAL                         R2 0
       19 MOVE                             R3 R0
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K2 ["labelPosition"]
       23 CALL                             R2 2 1
       24 JUMPIFEQKS                       R2 K3 ["top"] ; [+2]
       26 LOADB                            R1 0 +1
       27 LOADB                            R1 1
       28 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["labelTag"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 ["auto-xy text-body-medium content-emphasis"]
        7 RETURN                           R1 1

PROTO_44:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_45:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K2 [{"Text", "tag"}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K3 ["label"]
        8 SETTABLEKS                       R6 R5 K0 ["Text"]
       10 GETUPVAL                         R6 3
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U2
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K1 ["tag"]
       17 MOVE                             R6 R0
       18 MOVE                             R7 R1
       19 GETUPVAL                         R8 5
       20 MOVE                             R9 R2
       21 GETUPVAL                         R10 6
       22 LOADB                            R11 0
       23 CALL                             R3 8 0
       24 NEWCLOSURE                       R3 P1
       25 CAPTURE                          VAL R2
       26 LOADNIL                          R4
       27 RETURN                           R3 2

PROTO_46:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["isDisabled"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+6]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["displayOnly"]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_47:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["displayOnly"]
        5 CALL                             R2 2 1
        6 JUMPIFEQKB                       R2 TRUE ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_48:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 ORK                              R1 R2 K0 [""]
        4 RETURN                           R1 1

PROTO_49:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["variant"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKS                    R2 K1 ["illustration"] ; [+3]
        8 LOADK                            R1 K2 [""]
        9 RETURN                           R1 1
       10 LOADK                            R1 K3 ["radius-medium"]
       11 RETURN                           R1 1

PROTO_50:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_51:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K3 [{"Image", "Size", "tag"}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CALL                             R6 1 1
        9 SETTABLEKS                       R6 R5 K0 ["Image"]
       11 GETUPVAL                         R6 4
       12 SETTABLEKS                       R6 R5 K1 ["Size"]
       14 GETUPVAL                         R6 2
       15 NEWCLOSURE                       R7 P1
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U6
       18 CALL                             R6 1 1
       19 SETTABLEKS                       R6 R5 K2 ["tag"]
       21 MOVE                             R6 R0
       22 MOVE                             R7 R1
       23 GETUPVAL                         R8 7
       24 MOVE                             R9 R2
       25 GETUPVAL                         R10 8
       26 LOADB                            R11 0
       27 CALL                             R3 8 0
       28 NEWCLOSURE                       R3 P2
       29 CAPTURE                          VAL R2
       30 LOADNIL                          R4
       31 RETURN                           R3 2

PROTO_52:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFEQKS                       R2 K0 ["empty"] ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_53:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K4 [{[1] = "Image", ["size"] = 24}]
        3 MOVE                             R8 R0
        4 MOVE                             R9 R1
        5 MOVE                             R10 R2
        6 MOVE                             R11 R3
        7 MOVE                             R12 R4
        8 LOADB                            R13 0
        9 CALL                             R5 8 0
       10 GETUPVAL                         R5 0
       11 GETUPVAL                         R6 2
       12 DUPTABLE                         R7 K9 [{["Text"] = "Add media", ["tag"] = "auto-xy text-body-medium content-default"}]
       13 MOVE                             R8 R0
       14 ADDK                             R9 R1 K10 [1]
       15 MOVE                             R10 R2
       16 MOVE                             R11 R3
       17 MOVE                             R12 R4
       18 LOADB                            R13 0
       19 CALL                             R5 8 0
       20 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_55:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K6 [{[1] = "EmptyContent", ["Size"], ["tag"] = "col align-x-center align-y-center gap-xsmall", ["children"]}]
        5 GETUPVAL                         R6 2
        6 SETTABLEKS                       R6 R5 K2 ["Size"]
        8 DUPCLOSURE                       R6 K7 [PROTO_53]
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 SETTABLEKS                       R6 R5 K5 ["children"]
       14 MOVE                             R6 R0
       15 MOVE                             R7 R1
       16 GETUPVAL                         R8 5
       17 MOVE                             R9 R2
       18 GETUPVAL                         R10 6
       19 LOADB                            R11 0
       20 CALL                             R3 8 0
       21 NEWCLOSURE                       R3 P1
       22 CAPTURE                          VAL R2
       23 LOADNIL                          R4
       24 RETURN                           R3 2

PROTO_56:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKS                    R2 K0 ["moderated"] ; [+3]
        5 LOADK                            R1 K1 ["rbxasset://textures/GameSettings/ModeratedAsset.jpg"]
        6 RETURN                           R1 1
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 ORK                              R1 R2 K2 [""]
       11 RETURN                           R1 1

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
        4 DUPTABLE                         R5 K4 [{[1], ["Size"], ["tag"] = "radius-medium"}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K0 ["Image"]
       12 GETUPVAL                         R6 5
       13 SETTABLEKS                       R6 R5 K1 ["Size"]
       15 MOVE                             R6 R0
       16 MOVE                             R7 R1
       17 GETUPVAL                         R8 6
       18 MOVE                             R9 R2
       19 GETUPVAL                         R10 7
       20 LOADB                            R11 0
       21 CALL                             R3 8 0
       22 NEWCLOSURE                       R3 P1
       23 CAPTURE                          VAL R2
       24 LOADNIL                          R4
       25 RETURN                           R3 2

PROTO_59:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_60:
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
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U6
       15 CAPTURE                          UPVAL U7
       16 CAPTURE                          UPVAL U8
       17 CAPTURE                          UPVAL U9
       18 SETTABLEKS                       R5 R4 K1 ["thenFn"]
       20 SETTABLEKS                       R0 R4 K2 ["parent"]
       22 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       24 DUPTABLE                         R5 K6 [{"elseFn"}]
       25 NEWCLOSURE                       R6 P2
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          UPVAL U10
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          UPVAL U11
       31 CAPTURE                          UPVAL U5
       32 CAPTURE                          UPVAL U8
       33 CAPTURE                          UPVAL U9
       34 SETTABLEKS                       R6 R5 K5 ["elseFn"]
       36 GETUPVAL                         R6 8
       37 MOVE                             R7 R2
       38 GETUPVAL                         R8 9
       39 CALL                             R3 5 0
       40 NEWCLOSURE                       R3 P3
       41 CAPTURE                          VAL R2
       42 LOADNIL                          R4
       43 RETURN                           R3 2

PROTO_61:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["displayOnly"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKB                    R2 TRUE ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_62:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K4 [{[1] = "pencil", ["size"] = 16}]
        3 MOVE                             R8 R0
        4 MOVE                             R9 R1
        5 MOVE                             R10 R2
        6 MOVE                             R11 R3
        7 MOVE                             R12 R4
        8 LOADB                            R13 0
        9 CALL                             R5 8 0
       10 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_64:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K12 [{[1] = "Edit", ["Size"], ["tag"] = "row align-x-center align-y-center radius-circle bg-surface-100 shadow-raised-100", ["isDisabled"], ["onActivated"], ["Position"], ["AnchorPoint"], ["ZIndex"] = 5, ["children"]}]
        5 GETIMPORT                        R6 K15 [UDim2.fromOffset]
        7 LOADN                            R7 32
        8 LOADN                            R8 32
        9 CALL                             R6 2 1
       10 SETTABLEKS                       R6 R5 K2 ["Size"]
       12 GETUPVAL                         R6 2
       13 GETTABLEKS                       R6 R6 K5 ["isDisabled"]
       15 SETTABLEKS                       R6 R5 K5 ["isDisabled"]
       17 GETUPVAL                         R6 2
       18 GETTABLEKS                       R6 R6 K6 ["onActivated"]
       20 SETTABLEKS                       R6 R5 K6 ["onActivated"]
       22 GETIMPORT                        R6 K17 [UDim2.new]
       24 LOADN                            R7 1
       25 LOADN                            R8 -8
       26 LOADN                            R9 0
       27 LOADN                            R10 8
       28 CALL                             R6 4 1
       29 SETTABLEKS                       R6 R5 K7 ["Position"]
       31 GETIMPORT                        R6 K19 [Vector2.new]
       33 LOADN                            R7 1
       34 LOADN                            R8 0
       35 CALL                             R6 2 1
       36 SETTABLEKS                       R6 R5 K8 ["AnchorPoint"]
       38 DUPCLOSURE                       R6 K20 [PROTO_62]
       39 CAPTURE                          UPVAL U0
       40 CAPTURE                          UPVAL U3
       41 SETTABLEKS                       R6 R5 K11 ["children"]
       43 MOVE                             R6 R0
       44 MOVE                             R7 R1
       45 GETUPVAL                         R8 4
       46 MOVE                             R9 R2
       47 GETUPVAL                         R10 5
       48 LOADB                            R11 0
       49 CALL                             R3 8 0
       50 NEWCLOSURE                       R3 P1
       51 CAPTURE                          VAL R2
       52 LOADNIL                          R4
       53 RETURN                           R3 2

PROTO_65:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
        2 GETUPVAL                         R7 1
        3 NEWCLOSURE                       R8 P0
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CALL                             R7 1 1
        7 SETTABLEKS                       R7 R6 K0 ["when"]
        9 NEWCLOSURE                       R7 P1
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          UPVAL U7
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          VAL R2
       18 CAPTURE                          VAL R4
       19 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       21 SETTABLEKS                       R0 R6 K2 ["parent"]
       23 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       25 DUPTABLE                         R7 K6 [{"elseFn"}]
       26 NEWCLOSURE                       R8 P2
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U8
       30 CAPTURE                          UPVAL U4
       31 CAPTURE                          UPVAL U9
       32 CAPTURE                          UPVAL U7
       33 CAPTURE                          UPVAL U10
       34 CAPTURE                          UPVAL U11
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R4
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          UPVAL U6
       39 SETTABLEKS                       R8 R7 K5 ["elseFn"]
       41 MOVE                             R8 R2
       42 MOVE                             R9 R3
       43 MOVE                             R10 R4
       44 CALL                             R5 5 0
       45 GETUPVAL                         R5 0
       46 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
       47 GETUPVAL                         R7 1
       48 NEWCLOSURE                       R8 P3
       49 CAPTURE                          UPVAL U2
       50 CAPTURE                          UPVAL U3
       51 CALL                             R7 1 1
       52 SETTABLEKS                       R7 R6 K0 ["when"]
       54 NEWCLOSURE                       R7 P4
       55 CAPTURE                          UPVAL U4
       56 CAPTURE                          UPVAL U9
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          UPVAL U10
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R4
       61 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       63 SETTABLEKS                       R0 R6 K2 ["parent"]
       65 ADDK                             R7 R1 K7 [1]
       66 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       68 MOVE                             R7 R2
       69 MOVE                             R8 R3
       70 MOVE                             R9 R4
       71 CALL                             R5 4 0
       72 RETURN                           R0 0

PROTO_66:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K0 ["label"]
        6 CALL                             R2 2 1
        7 JUMPIFEQKNIL                     R2 ; [+20]
        9 LOADB                            R1 0
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K1 ["displayOnly"]
       15 CALL                             R2 2 1
       16 JUMPIFEQKB                       R2 TRUE ; [+11]
       18 GETUPVAL                         R2 0
       19 MOVE                             R3 R0
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K2 ["labelPosition"]
       23 CALL                             R2 2 1
       24 JUMPIFNOTEQKS                    R2 K3 ["top"] ; [+2]
       26 LOADB                            R1 0 +1
       27 LOADB                            R1 1
       28 RETURN                           R1 1

PROTO_67:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["labelTag"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 ["auto-xy text-body-medium content-emphasis"]
        7 RETURN                           R1 1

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
        4 DUPTABLE                         R5 K2 [{"Text", "tag"}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K3 ["label"]
        8 SETTABLEKS                       R6 R5 K0 ["Text"]
       10 GETUPVAL                         R6 3
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U2
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K1 ["tag"]
       17 MOVE                             R6 R0
       18 MOVE                             R7 R1
       19 GETUPVAL                         R8 5
       20 MOVE                             R9 R2
       21 GETUPVAL                         R10 6
       22 LOADB                            R11 0
       23 CALL                             R3 8 0
       24 NEWCLOSURE                       R3 P1
       25 CAPTURE                          VAL R2
       26 LOADNIL                          R4
       27 RETURN                           R3 2

PROTO_70:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
        2 GETUPVAL                         R7 1
        3 NEWCLOSURE                       R8 P0
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CALL                             R7 1 1
        7 SETTABLEKS                       R7 R6 K0 ["when"]
        9 NEWCLOSURE                       R7 P1
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R2
       16 CAPTURE                          VAL R4
       17 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       19 SETTABLEKS                       R0 R6 K2 ["parent"]
       21 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       23 MOVE                             R7 R2
       24 MOVE                             R8 R3
       25 MOVE                             R9 R4
       26 CALL                             R5 4 0
       27 GETUPVAL                         R5 4
       28 GETUPVAL                         R6 6
       29 DUPTABLE                         R7 K15 [{["Name"] = "Tile", ["Size"], ["ClipsDescendants"] = True, ["tag"] = "bg-shift-200 radius-medium", ["isDisabled"], ["onActivated"], ["children"]}]
       30 GETUPVAL                         R8 7
       31 SETTABLEKS                       R8 R7 K7 ["Size"]
       33 GETUPVAL                         R8 1
       34 NEWCLOSURE                       R9 P2
       35 CAPTURE                          UPVAL U2
       36 CAPTURE                          UPVAL U3
       37 CALL                             R8 1 1
       38 SETTABLEKS                       R8 R7 K12 ["isDisabled"]
       40 GETUPVAL                         R8 3
       41 GETTABLEKS                       R8 R8 K13 ["onActivated"]
       43 SETTABLEKS                       R8 R7 K13 ["onActivated"]
       45 NEWCLOSURE                       R8 P3
       46 CAPTURE                          UPVAL U0
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          UPVAL U3
       50 CAPTURE                          UPVAL U4
       51 CAPTURE                          UPVAL U8
       52 CAPTURE                          UPVAL U9
       53 CAPTURE                          UPVAL U7
       54 CAPTURE                          UPVAL U10
       55 CAPTURE                          UPVAL U6
       56 CAPTURE                          UPVAL U11
       57 CAPTURE                          UPVAL U5
       58 SETTABLEKS                       R8 R7 K14 ["children"]
       60 MOVE                             R8 R0
       61 ADDK                             R9 R1 K16 [1]
       62 MOVE                             R10 R2
       63 MOVE                             R11 R3
       64 MOVE                             R12 R4
       65 LOADB                            R13 0
       66 CALL                             R5 8 0
       67 GETUPVAL                         R5 0
       68 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
       69 GETUPVAL                         R7 1
       70 NEWCLOSURE                       R8 P4
       71 CAPTURE                          UPVAL U2
       72 CAPTURE                          UPVAL U3
       73 CALL                             R7 1 1
       74 SETTABLEKS                       R7 R6 K0 ["when"]
       76 NEWCLOSURE                       R7 P5
       77 CAPTURE                          UPVAL U4
       78 CAPTURE                          UPVAL U5
       79 CAPTURE                          UPVAL U3
       80 CAPTURE                          UPVAL U1
       81 CAPTURE                          UPVAL U2
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R4
       84 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       86 SETTABLEKS                       R0 R6 K2 ["parent"]
       88 ADDK                             R7 R1 K17 [2]
       89 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       91 MOVE                             R7 R2
       92 MOVE                             R8 R3
       93 MOVE                             R9 R4
       94 CALL                             R5 4 0
       95 RETURN                           R0 0

PROTO_71:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_72:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K4 [{[1], ["tag"] = "col gap-small auto-xy", ["children"]}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K5 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          UPVAL U7
       19 CAPTURE                          UPVAL U8
       20 CAPTURE                          UPVAL U9
       21 CAPTURE                          UPVAL U10
       22 CAPTURE                          UPVAL U11
       23 SETTABLEKS                       R6 R5 K3 ["children"]
       25 MOVE                             R6 R0
       26 MOVE                             R7 R1
       27 GETUPVAL                         R8 12
       28 MOVE                             R9 R2
       29 GETUPVAL                         R10 13
       30 LOADB                            R11 0
       31 CALL                             R3 8 0
       32 NEWCLOSURE                       R3 P1
       33 CAPTURE                          VAL R2
       34 LOADNIL                          R4
       35 RETURN                           R3 2

PROTO_73:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["value"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [""]
        7 RETURN                           R1 1

PROTO_74:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["label"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [""]
        7 RETURN                           R1 1

PROTO_75:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["hint"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+6]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["description"]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_76:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["labelTag"]
        5 CALL                             R2 2 1
        6 JUMPIFEQKNIL                     R2 ; [+3]
        8 LOADNIL                          R1
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K1 ["required"]
       15 CALL                             R2 2 1
       16 JUMPIFEQKB                       R2 TRUE ; [+2]
       18 LOADB                            R1 0 +1
       19 LOADB                            R1 1
       20 RETURN                           R1 1

PROTO_77:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["numLines"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [3]
        7 RETURN                           R1 1

PROTO_78:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_79:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K13 [{"Name", "text", "label", "hint", "hasError", "isDisabled", "isRequired", "numLines", "size", "variant", "width", "inputRef", "onChanged"}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K14 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 3
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U2
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K1 ["text"]
       17 GETUPVAL                         R6 3
       18 NEWCLOSURE                       R7 P1
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U2
       21 CALL                             R6 1 1
       22 SETTABLEKS                       R6 R5 K2 ["label"]
       24 GETUPVAL                         R6 3
       25 NEWCLOSURE                       R7 P2
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U2
       28 CALL                             R6 1 1
       29 SETTABLEKS                       R6 R5 K3 ["hint"]
       31 GETUPVAL                         R6 2
       32 GETTABLEKS                       R6 R6 K4 ["hasError"]
       34 SETTABLEKS                       R6 R5 K4 ["hasError"]
       36 GETUPVAL                         R6 2
       37 GETTABLEKS                       R6 R6 K5 ["isDisabled"]
       39 SETTABLEKS                       R6 R5 K5 ["isDisabled"]
       41 GETUPVAL                         R6 3
       42 NEWCLOSURE                       R7 P3
       43 CAPTURE                          UPVAL U4
       44 CAPTURE                          UPVAL U2
       45 CALL                             R6 1 1
       46 SETTABLEKS                       R6 R5 K6 ["isRequired"]
       48 GETUPVAL                         R6 3
       49 NEWCLOSURE                       R7 P4
       50 CAPTURE                          UPVAL U4
       51 CAPTURE                          UPVAL U2
       52 CALL                             R6 1 1
       53 SETTABLEKS                       R6 R5 K7 ["numLines"]
       55 GETUPVAL                         R6 2
       56 GETTABLEKS                       R6 R6 K8 ["size"]
       58 SETTABLEKS                       R6 R5 K8 ["size"]
       60 GETUPVAL                         R6 2
       61 GETTABLEKS                       R6 R6 K15 ["inputVariant"]
       63 SETTABLEKS                       R6 R5 K9 ["variant"]
       65 GETIMPORT                        R6 K18 [UDim.new]
       67 LOADN                            R7 1
       68 LOADN                            R8 0
       69 CALL                             R6 2 1
       70 SETTABLEKS                       R6 R5 K10 ["width"]
       72 GETUPVAL                         R6 5
       73 SETTABLEKS                       R6 R5 K11 ["inputRef"]
       75 GETUPVAL                         R6 6
       76 SETTABLEKS                       R6 R5 K12 ["onChanged"]
       78 MOVE                             R6 R0
       79 MOVE                             R7 R1
       80 GETUPVAL                         R8 7
       81 MOVE                             R9 R2
       82 GETUPVAL                         R10 8
       83 LOADB                            R11 0
       84 CALL                             R3 8 0
       85 NEWCLOSURE                       R3 P5
       86 CAPTURE                          VAL R2
       87 LOADNIL                          R4
       88 RETURN                           R3 2

PROTO_80:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["label"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [""]
        7 RETURN                           R1 1

PROTO_81:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["hint"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+6]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["description"]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_82:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKS                    R2 K0 ["robux"] ; [+3]
        5 LOADK                            R1 K0 ["robux"]
        6 RETURN                           R1 1
        7 LOADNIL                          R1
        8 RETURN                           R1 1

PROTO_83:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["minimum"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+6]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["min"]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_84:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["maximum"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+6]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["max"]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_85:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_86:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K17 [{[1], ["value"], ["label"], ["hint"], ["hasError"], ["hasControls"] = False, ["leadingIcon"], ["minimum"], ["maximum"], ["precision"] = 0, ["isDisabled"], ["size"], ["width"], ["onChanged"], ["onTextChanged"]}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K18 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 2
       11 GETTABLEKS                       R6 R6 K1 ["value"]
       13 SETTABLEKS                       R6 R5 K1 ["value"]
       15 GETUPVAL                         R6 3
       16 NEWCLOSURE                       R7 P0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U2
       19 CALL                             R6 1 1
       20 SETTABLEKS                       R6 R5 K2 ["label"]
       22 GETUPVAL                         R6 3
       23 NEWCLOSURE                       R7 P1
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U2
       26 CALL                             R6 1 1
       27 SETTABLEKS                       R6 R5 K3 ["hint"]
       29 GETUPVAL                         R6 2
       30 GETTABLEKS                       R6 R6 K4 ["hasError"]
       32 SETTABLEKS                       R6 R5 K4 ["hasError"]
       34 GETUPVAL                         R6 3
       35 NEWCLOSURE                       R7 P2
       36 CAPTURE                          UPVAL U5
       37 CALL                             R6 1 1
       38 SETTABLEKS                       R6 R5 K7 ["leadingIcon"]
       40 GETUPVAL                         R6 3
       41 NEWCLOSURE                       R7 P3
       42 CAPTURE                          UPVAL U4
       43 CAPTURE                          UPVAL U2
       44 CALL                             R6 1 1
       45 SETTABLEKS                       R6 R5 K8 ["minimum"]
       47 GETUPVAL                         R6 3
       48 NEWCLOSURE                       R7 P4
       49 CAPTURE                          UPVAL U4
       50 CAPTURE                          UPVAL U2
       51 CALL                             R6 1 1
       52 SETTABLEKS                       R6 R5 K9 ["maximum"]
       54 GETUPVAL                         R6 2
       55 GETTABLEKS                       R6 R6 K12 ["isDisabled"]
       57 SETTABLEKS                       R6 R5 K12 ["isDisabled"]
       59 GETUPVAL                         R6 2
       60 GETTABLEKS                       R6 R6 K13 ["size"]
       62 SETTABLEKS                       R6 R5 K13 ["size"]
       64 GETIMPORT                        R6 K21 [UDim.new]
       66 LOADN                            R7 1
       67 LOADN                            R8 0
       68 CALL                             R6 2 1
       69 SETTABLEKS                       R6 R5 K14 ["width"]
       71 GETUPVAL                         R6 2
       72 GETTABLEKS                       R6 R6 K22 ["onValueChanged"]
       74 SETTABLEKS                       R6 R5 K15 ["onChanged"]
       76 GETUPVAL                         R6 2
       77 GETTABLEKS                       R6 R6 K16 ["onTextChanged"]
       79 SETTABLEKS                       R6 R5 K16 ["onTextChanged"]
       81 MOVE                             R6 R0
       82 MOVE                             R7 R1
       83 GETUPVAL                         R8 6
       84 MOVE                             R9 R2
       85 GETUPVAL                         R10 7
       86 LOADB                            R11 0
       87 CALL                             R3 8 0
       88 NEWCLOSURE                       R3 P5
       89 CAPTURE                          VAL R2
       90 LOADNIL                          R4
       91 RETURN                           R3 2

PROTO_87:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["value"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [""]
        7 RETURN                           R1 1

PROTO_88:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["label"]
        5 CALL                             R2 2 1
        6 ORK                              R1 R2 K0 [""]
        7 RETURN                           R1 1

PROTO_89:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["hint"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+6]
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["description"]
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_90:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["labelTag"]
        5 CALL                             R2 2 1
        6 JUMPIFEQKNIL                     R2 ; [+3]
        8 LOADNIL                          R1
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K1 ["required"]
       15 CALL                             R2 2 1
       16 JUMPIFEQKB                       R2 TRUE ; [+2]
       18 LOADB                            R1 0 +1
       19 LOADB                            R1 1
       20 RETURN                           R1 1

PROTO_91:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_92:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K12 [{"Name", "text", "label", "hint", "hasError", "isRequired", "isDisabled", "size", "variant", "width", "inputRef", "onChanged"}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K13 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 3
       11 NEWCLOSURE                       R7 P0
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U2
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K1 ["text"]
       17 GETUPVAL                         R6 3
       18 NEWCLOSURE                       R7 P1
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          UPVAL U2
       21 CALL                             R6 1 1
       22 SETTABLEKS                       R6 R5 K2 ["label"]
       24 GETUPVAL                         R6 3
       25 NEWCLOSURE                       R7 P2
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U2
       28 CALL                             R6 1 1
       29 SETTABLEKS                       R6 R5 K3 ["hint"]
       31 GETUPVAL                         R6 2
       32 GETTABLEKS                       R6 R6 K4 ["hasError"]
       34 SETTABLEKS                       R6 R5 K4 ["hasError"]
       36 GETUPVAL                         R6 3
       37 NEWCLOSURE                       R7 P3
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          UPVAL U2
       40 CALL                             R6 1 1
       41 SETTABLEKS                       R6 R5 K5 ["isRequired"]
       43 GETUPVAL                         R6 2
       44 GETTABLEKS                       R6 R6 K6 ["isDisabled"]
       46 SETTABLEKS                       R6 R5 K6 ["isDisabled"]
       48 GETUPVAL                         R6 2
       49 GETTABLEKS                       R6 R6 K7 ["size"]
       51 SETTABLEKS                       R6 R5 K7 ["size"]
       53 GETUPVAL                         R6 2
       54 GETTABLEKS                       R6 R6 K14 ["inputVariant"]
       56 SETTABLEKS                       R6 R5 K8 ["variant"]
       58 GETIMPORT                        R6 K17 [UDim.new]
       60 LOADN                            R7 1
       61 LOADN                            R8 0
       62 CALL                             R6 2 1
       63 SETTABLEKS                       R6 R5 K9 ["width"]
       65 GETUPVAL                         R6 5
       66 SETTABLEKS                       R6 R5 K10 ["inputRef"]
       68 GETUPVAL                         R6 6
       69 SETTABLEKS                       R6 R5 K11 ["onChanged"]
       71 MOVE                             R6 R0
       72 MOVE                             R7 R1
       73 GETUPVAL                         R8 7
       74 MOVE                             R9 R2
       75 GETUPVAL                         R10 8
       76 LOADB                            R11 0
       77 CALL                             R3 8 0
       78 NEWCLOSURE                       R3 P4
       79 CAPTURE                          VAL R2
       80 LOADNIL                          R4
       81 RETURN                           R3 2

PROTO_93:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_94:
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

PROTO_95:
        0 LOADNIL                          R6
        1 NEWCLOSURE                       R7 P0
        2 CAPTURE                          REF R6
        3 NEWCLOSURE                       R8 P1
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          REF R6
        7 GETUPVAL                         R9 1
        8 NEWCLOSURE                       R10 P2
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R0
       11 CALL                             R9 1 1
       12 GETUPVAL                         R10 1
       13 NEWCLOSURE                       R11 P3
       14 CAPTURE                          VAL R9
       15 CALL                             R10 1 1
       16 GETUPVAL                         R11 1
       17 NEWCLOSURE                       R12 P4
       18 CAPTURE                          VAL R9
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R0
       21 CALL                             R11 1 1
       22 GETUPVAL                         R12 1
       23 NEWCLOSURE                       R13 P5
       24 CAPTURE                          VAL R9
       25 CALL                             R12 1 1
       26 GETUPVAL                         R13 1
       27 NEWCLOSURE                       R14 P6
       28 CAPTURE                          VAL R9
       29 CALL                             R13 1 1
       30 GETUPVAL                         R14 1
       31 NEWCLOSURE                       R15 P7
       32 CAPTURE                          VAL R13
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          VAL R0
       35 CALL                             R14 1 1
       36 GETUPVAL                         R15 1
       37 NEWCLOSURE                       R16 P8
       38 CAPTURE                          VAL R9
       39 CALL                             R15 1 1
       40 GETUPVAL                         R16 1
       41 NEWCLOSURE                       R17 P9
       42 CAPTURE                          VAL R9
       43 CALL                             R16 1 1
       44 GETUPVAL                         R17 1
       45 NEWCLOSURE                       R18 P10
       46 CAPTURE                          VAL R9
       47 CALL                             R17 1 1
       48 GETUPVAL                         R18 1
       49 NEWCLOSURE                       R19 P11
       50 CAPTURE                          UPVAL U3
       51 CAPTURE                          UPVAL U2
       52 CAPTURE                          VAL R0
       53 CALL                             R18 1 1
       54 GETUPVAL                         R19 1
       55 NEWCLOSURE                       R20 P12
       56 CAPTURE                          UPVAL U2
       57 CAPTURE                          VAL R0
       58 CALL                             R19 1 1
       59 GETUPVAL                         R20 1
       60 NEWCLOSURE                       R21 P13
       61 CAPTURE                          VAL R19
       62 CAPTURE                          UPVAL U2
       63 CAPTURE                          VAL R0
       64 CALL                             R20 1 1
       65 GETUPVAL                         R21 1
       66 NEWCLOSURE                       R22 P14
       67 CAPTURE                          UPVAL U2
       68 CAPTURE                          VAL R0
       69 CALL                             R21 1 1
       70 NEWCLOSURE                       R22 P15
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          VAL R0
       73 GETUPVAL                         R23 4
       74 DUPTABLE                         R24 K4 [{"when", "thenFn", "parent", "childOrder"}]
       75 SETTABLEKS                       R11 R24 K0 ["when"]
       77 NEWCLOSURE                       R25 P16
       78 CAPTURE                          UPVAL U5
       79 CAPTURE                          UPVAL U6
       80 CAPTURE                          VAL R0
       81 CAPTURE                          UPVAL U1
       82 CAPTURE                          UPVAL U2
       83 CAPTURE                          VAL R3
       84 CAPTURE                          VAL R5
       85 SETTABLEKS                       R25 R24 K1 ["thenFn"]
       87 SETTABLEKS                       R1 R24 K2 ["parent"]
       89 SETTABLEKS                       R2 R24 K3 ["childOrder"]
       91 DUPTABLE                         R25 K5 [{"when", "thenFn"}]
       92 SETTABLEKS                       R10 R25 K0 ["when"]
       94 NEWCLOSURE                       R26 P17
       95 CAPTURE                          UPVAL U5
       96 CAPTURE                          UPVAL U7
       97 CAPTURE                          VAL R0
       98 CAPTURE                          UPVAL U8
       99 CAPTURE                          VAL R18
      100 CAPTURE                          UPVAL U9
      101 CAPTURE                          UPVAL U10
      102 CAPTURE                          VAL R22
      103 CAPTURE                          VAL R3
      104 CAPTURE                          VAL R5
      105 SETTABLEKS                       R26 R25 K1 ["thenFn"]
      107 DUPTABLE                         R26 K5 [{"when", "thenFn"}]
      108 SETTABLEKS                       R12 R26 K0 ["when"]
      110 NEWCLOSURE                       R27 P18
      111 CAPTURE                          UPVAL U5
      112 CAPTURE                          UPVAL U11
      113 CAPTURE                          VAL R0
      114 CAPTURE                          VAL R3
      115 CAPTURE                          VAL R5
      116 SETTABLEKS                       R27 R26 K1 ["thenFn"]
      118 DUPTABLE                         R27 K5 [{"when", "thenFn"}]
      119 SETTABLEKS                       R14 R27 K0 ["when"]
      121 NEWCLOSURE                       R28 P19
      122 CAPTURE                          UPVAL U5
      123 CAPTURE                          UPVAL U7
      124 CAPTURE                          VAL R0
      125 CAPTURE                          VAL R21
      126 CAPTURE                          UPVAL U12
      127 CAPTURE                          UPVAL U1
      128 CAPTURE                          UPVAL U2
      129 CAPTURE                          UPVAL U13
      130 CAPTURE                          VAL R3
      131 CAPTURE                          VAL R5
      132 SETTABLEKS                       R28 R27 K1 ["thenFn"]
      134 DUPTABLE                         R28 K5 [{"when", "thenFn"}]
      135 SETTABLEKS                       R13 R28 K0 ["when"]
      137 NEWCLOSURE                       R29 P20
      138 CAPTURE                          UPVAL U5
      139 CAPTURE                          UPVAL U7
      140 CAPTURE                          VAL R0
      141 CAPTURE                          UPVAL U4
      142 CAPTURE                          UPVAL U1
      143 CAPTURE                          UPVAL U2
      144 CAPTURE                          UPVAL U12
      145 CAPTURE                          VAL R21
      146 CAPTURE                          UPVAL U14
      147 CAPTURE                          VAL R19
      148 CAPTURE                          VAL R20
      149 CAPTURE                          UPVAL U15
      150 CAPTURE                          VAL R3
      151 CAPTURE                          VAL R5
      152 SETTABLEKS                       R29 R28 K1 ["thenFn"]
      154 DUPTABLE                         R29 K5 [{"when", "thenFn"}]
      155 SETTABLEKS                       R15 R29 K0 ["when"]
      157 NEWCLOSURE                       R30 P21
      158 CAPTURE                          UPVAL U5
      159 CAPTURE                          UPVAL U16
      160 CAPTURE                          VAL R0
      161 CAPTURE                          UPVAL U1
      162 CAPTURE                          UPVAL U2
      163 CAPTURE                          VAL R7
      164 CAPTURE                          VAL R8
      165 CAPTURE                          VAL R3
      166 CAPTURE                          VAL R5
      167 SETTABLEKS                       R30 R29 K1 ["thenFn"]
      169 DUPTABLE                         R30 K5 [{"when", "thenFn"}]
      170 SETTABLEKS                       R16 R30 K0 ["when"]
      172 NEWCLOSURE                       R31 P22
      173 CAPTURE                          UPVAL U5
      174 CAPTURE                          UPVAL U17
      175 CAPTURE                          VAL R0
      176 CAPTURE                          UPVAL U1
      177 CAPTURE                          UPVAL U2
      178 CAPTURE                          VAL R9
      179 CAPTURE                          VAL R3
      180 CAPTURE                          VAL R5
      181 SETTABLEKS                       R31 R30 K1 ["thenFn"]
      183 DUPTABLE                         R31 K5 [{"when", "thenFn"}]
      184 SETTABLEKS                       R17 R31 K0 ["when"]
      186 NEWCLOSURE                       R32 P23
      187 CAPTURE                          UPVAL U5
      188 CAPTURE                          UPVAL U18
      189 CAPTURE                          VAL R0
      190 CAPTURE                          UPVAL U1
      191 CAPTURE                          UPVAL U2
      192 CAPTURE                          VAL R7
      193 CAPTURE                          VAL R8
      194 CAPTURE                          VAL R3
      195 CAPTURE                          VAL R5
      196 SETTABLEKS                       R32 R31 K1 ["thenFn"]
      198 DUPTABLE                         R32 K7 [{"elseFn"}]
      199 NEWCLOSURE                       R33 P24
      200 CAPTURE                          UPVAL U5
      201 CAPTURE                          UPVAL U19
      202 CAPTURE                          VAL R0
      203 CAPTURE                          VAL R3
      204 CAPTURE                          VAL R5
      205 SETTABLEKS                       R33 R32 K6 ["elseFn"]
      207 MOVE                             R33 R3
      208 MOVE                             R34 R4
      209 MOVE                             R35 R5
      210 CALL                             R23 12 0
      211 CLOSEUPVALS                      R6
      212 RETURN                           R0 0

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
       21 GETTABLEKS                       R7 R3 K11 ["runFor"]
       23 GETTABLEKS                       R8 R2 K12 ["use"]
       25 GETTABLEKS                       R9 R2 K13 ["peek"]
       27 GETTABLEKS                       R10 R2 K14 ["memo"]
       29 GETTABLEKS                       R11 R2 K15 ["shallowEquals"]
       31 GETTABLEKS                       R12 R2 K13 ["peek"]
       33 GETTABLEKS                       R13 R2 K16 ["source"]
       35 GETIMPORT                        R14 K6 [require]
       37 GETTABLEKS                       R15 R0 K17 ["Parent"]
       39 GETTABLEKS                       R15 R15 K18 ["Foundation"]
       41 CALL                             R14 1 1
       42 GETTABLEKS                       R15 R14 K19 ["BloxComponents"]
       44 GETTABLEKS                       R16 R14 K20 ["Enums"]
       46 GETTABLEKS                       R16 R16 K21 ["ControlState"]
       48 GETTABLEKS                       R17 R14 K20 ["Enums"]
       50 GETTABLEKS                       R17 R17 K22 ["StateLayerAffordance"]
       52 GETTABLEKS                       R18 R15 K23 ["BloxTokens"]
       54 GETTABLEKS                       R19 R15 K24 ["EntityRow"]
       56 GETTABLEKS                       R20 R15 K25 ["Field"]
       58 GETTABLEKS                       R21 R15 K26 ["NumberInput"]
       60 GETTABLEKS                       R22 R15 K27 ["TextInput"]
       62 GETTABLEKS                       R23 R15 K28 ["Button"]
       64 GETTABLEKS                       R24 R15 K29 ["Checkbox"]
       66 GETTABLEKS                       R25 R15 K30 ["Image"]
       68 GETTABLEKS                       R26 R15 K31 ["Icon"]
       70 GETTABLEKS                       R27 R15 K32 ["Text"]
       72 GETTABLEKS                       R28 R15 K33 ["TextArea"]
       74 GETTABLEKS                       R29 R15 K34 ["View"]
       76 DUPCLOSURE                       R30 K35 [PROTO_0]
       77 MOVE                             R31 R4
       78 DUPCLOSURE                       R32 K36 [PROTO_8]
       79 CAPTURE                          VAL R2
       80 CAPTURE                          VAL R18
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R13
       84 CAPTURE                          VAL R16
       85 CAPTURE                          VAL R11
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R29
       88 CAPTURE                          VAL R17
       89 CAPTURE                          VAL R12
       90 CAPTURE                          VAL R27
       91 DUPTABLE                         R33 K39 [{["tier"] = 2}]
       92 CALL                             R31 2 1
       93 MOVE                             R32 R4
       94 DUPCLOSURE                       R33 K40 [PROTO_95]
       95 CAPTURE                          VAL R12
       96 CAPTURE                          VAL R10
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R30
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R24
      102 CAPTURE                          VAL R29
      103 CAPTURE                          VAL R7
      104 CAPTURE                          VAL R31
      105 CAPTURE                          VAL R9
      106 CAPTURE                          VAL R19
      107 CAPTURE                          VAL R27
      108 CAPTURE                          VAL R23
      109 CAPTURE                          VAL R25
      110 CAPTURE                          VAL R26
      111 CAPTURE                          VAL R28
      112 CAPTURE                          VAL R21
      113 CAPTURE                          VAL R22
      114 CAPTURE                          VAL R20
      115 DUPTABLE                         R34 K42 [{["tier"] = 1}]
      116 CALL                             R32 2 1
      117 RETURN                           R32 1
