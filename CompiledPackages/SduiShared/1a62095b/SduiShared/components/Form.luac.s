PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["document"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKNIL                  R2 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["hasContent"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 JUMPIFNOT                        R3 ; [+8]
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K1 ["document"]
       15 LOADK                            R5 K0 ["hasContent"]
       16 CALL                             R2 3 1
       17 RETURN                           R2 1
       18 LOADB                            R2 1
       19 JUMPIFEQKNIL                     R1 ; [+2]
       21 MOVE                             R2 R1
       22 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+12]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K0 ["document"]
        9 LOADK                            R5 K1 ["isLoading"]
       10 CALL                             R2 3 1
       11 JUMPIFEQKB                       R2 TRUE ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 RETURN                           R1 1
       16 GETUPVAL                         R2 1
       17 MOVE                             R3 R0
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K1 ["isLoading"]
       21 CALL                             R2 2 1
       22 JUMPIFEQKB                       R2 TRUE ; [+2]
       24 LOADB                            R1 0 +1
       25 LOADB                            R1 1
       26 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["document"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R4 K4 [{"alerts", "sections", "footer"}]
        5 JUMPIFEQKNIL                     R1 ; [+10]
        7 GETUPVAL                         R5 2
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 LOADK                            R8 K1 ["alerts"]
       11 CALL                             R5 3 1
       12 JUMPIF                           R5 ; [+12]
       13 NEWTABLE                         R5 0 0
       15 JUMP                             ; [+9]
       16 GETUPVAL                         R5 2
       17 MOVE                             R6 R0
       18 GETUPVAL                         R7 0
       19 GETTABLEKS                       R7 R7 K1 ["alerts"]
       21 CALL                             R5 2 1
       22 JUMPIF                           R5 ; [+2]
       23 NEWTABLE                         R5 0 0
       25 SETTABLEKS                       R5 R4 K1 ["alerts"]
       27 JUMPIFEQKNIL                     R1 ; [+10]
       29 GETUPVAL                         R5 2
       30 MOVE                             R6 R0
       31 MOVE                             R7 R1
       32 LOADK                            R8 K2 ["sections"]
       33 CALL                             R5 3 1
       34 JUMPIF                           R5 ; [+12]
       35 NEWTABLE                         R5 0 0
       37 JUMP                             ; [+9]
       38 GETUPVAL                         R5 2
       39 MOVE                             R6 R0
       40 GETUPVAL                         R7 0
       41 GETTABLEKS                       R7 R7 K2 ["sections"]
       43 CALL                             R5 2 1
       44 JUMPIF                           R5 ; [+2]
       45 NEWTABLE                         R5 0 0
       47 SETTABLEKS                       R5 R4 K2 ["sections"]
       49 JUMPIFEQKNIL                     R1 ; [+10]
       51 GETUPVAL                         R5 2
       52 MOVE                             R6 R0
       53 MOVE                             R7 R1
       54 LOADK                            R8 K3 ["footer"]
       55 CALL                             R5 3 1
       56 JUMPIF                           R5 ; [+5]
       57 NEWTABLE                         R5 0 0
       59 JUMP                             ; [+2]
       60 NEWTABLE                         R5 0 0
       62 SETTABLEKS                       R5 R4 K3 ["footer"]
       64 NAMECALL                         R2 R2 K5 ["set"]
       66 CALL                             R2 2 0
       67 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 GETUPVAL                         R5 1
        3 CALL                             R3 2 1
        4 LENGTH                           R2 R3
        5 LOADN                            R3 0
        6 JUMPIFLT                         R3 R2 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+8]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["document"]
        9 LOADK                            R4 K1 ["message"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1
       12 GETUPVAL                         R1 1
       13 MOVE                             R2 R0
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K1 ["message"]
       17 CALL                             R1 2 1
       18 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 CALL                             R3 1 -1
        7 CALL                             R1 -1 -1
        8 RETURN                           R1 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+8]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["document"]
        9 LOADK                            R4 K1 ["loadErrorDetail"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1
       12 LOADNIL                          R1
       13 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+8]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["document"]
        9 LOADK                            R4 K1 ["canEdit"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+8]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K0 ["document"]
        9 LOADK                            R4 K1 ["isSaving"]
       10 CALL                             R1 3 1
       11 RETURN                           R1 1
       12 LOADB                            R1 0
       13 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+9]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K1 ["document"]
        9 LOADK                            R5 K2 ["name"]
       10 CALL                             R2 3 1
       11 ORK                              R1 R2 K0 ["Form"]
       12 RETURN                           R1 1
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K2 ["name"]
       16 ORK                              R1 R2 K0 ["Form"]
       17 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["set"]
        3 JUMPIFEQKNIL                     R2 ; [+7]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["set"]
        8 MOVE                             R3 R0
        9 MOVE                             R4 R1
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["invoke"]
        3 JUMPIFEQKNIL                     R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["invoke"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["saveDraft"]
        3 JUMPIFEQKNIL                     R2 ; [+7]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["saveDraft"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 RETURN                           R1 1
       11 LOADB                            R1 0
       12 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["openLink"]
        3 JUMPIFEQKNIL                     R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["openLink"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_16:
        0 DUPTABLE                         R1 K10 [{"set", "setInputError", "invoke", "saveDraft", "openLink", "canEdit", "canSaveDraft", "isSaving", "components", "overlayTarget"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["set"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["setInputError"]
        7 SETTABLEKS                       R2 R1 K1 ["setInputError"]
        9 GETUPVAL                         R2 2
       10 SETTABLEKS                       R2 R1 K2 ["invoke"]
       12 GETUPVAL                         R2 3
       13 SETTABLEKS                       R2 R1 K3 ["saveDraft"]
       15 GETUPVAL                         R2 4
       16 SETTABLEKS                       R2 R1 K4 ["openLink"]
       18 GETUPVAL                         R2 5
       19 MOVE                             R3 R0
       20 CALL                             R2 1 1
       21 SETTABLEKS                       R2 R1 K5 ["canEdit"]
       23 GETUPVAL                         R3 1
       24 GETTABLEKS                       R3 R3 K6 ["canSaveDraft"]
       26 JUMPIFEQKB                       R3 TRUE ; [+2]
       28 LOADB                            R2 0 +1
       29 LOADB                            R2 1
       30 SETTABLEKS                       R2 R1 K6 ["canSaveDraft"]
       32 GETUPVAL                         R2 6
       33 MOVE                             R3 R0
       34 CALL                             R2 1 1
       35 SETTABLEKS                       R2 R1 K7 ["isSaving"]
       37 GETUPVAL                         R2 7
       38 SETTABLEKS                       R2 R1 K8 ["components"]
       40 GETUPVAL                         R2 8
       41 MOVE                             R3 R0
       42 GETUPVAL                         R4 9
       43 GETTABLEKS                       R4 R4 K9 ["overlayTarget"]
       45 CALL                             R2 2 1
       46 SETTABLEKS                       R2 R1 K9 ["overlayTarget"]
       48 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_18:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K2 [{"items", "messages"}]
        5 GETUPVAL                         R6 2
        6 SETTABLEKS                       R6 R5 K0 ["items"]
        8 GETUPVAL                         R6 3
        9 GETTABLEKS                       R6 R6 K1 ["messages"]
       11 SETTABLEKS                       R6 R5 K1 ["messages"]
       13 MOVE                             R6 R0
       14 MOVE                             R7 R1
       15 GETUPVAL                         R8 4
       16 MOVE                             R9 R2
       17 GETUPVAL                         R10 5
       18 LOADB                            R11 0
       19 CALL                             R3 8 0
       20 NEWCLOSURE                       R3 P0
       21 CAPTURE                          VAL R2
       22 LOADNIL                          R4
       23 RETURN                           R3 2

PROTO_19:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R7 K0 ["node"]
        5 SETTABLEKS                       R0 R7 K1 ["listOrder"]
        7 MOVE                             R8 R2
        8 MOVE                             R9 R3
        9 GETUPVAL                         R10 2
       10 MOVE                             R11 R4
       11 GETUPVAL                         R12 3
       12 LOADB                            R13 0
       13 CALL                             R5 8 0
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          VAL R4
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 RETURN                           R5 3

PROTO_21:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["when"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R4
       12 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       14 SETTABLEKS                       R0 R6 K2 ["parent"]
       16 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       18 MOVE                             R7 R2
       19 MOVE                             R8 R3
       20 MOVE                             R9 R4
       21 CALL                             R5 4 0
       22 GETUPVAL                         R5 6
       23 DUPTABLE                         R6 K9 [{["items"], ["keyBy"] = "id", ["each"], ["parent"], ["childOrder"]}]
       24 GETUPVAL                         R7 7
       25 SETTABLEKS                       R7 R6 K5 ["items"]
       27 NEWCLOSURE                       R7 P1
       28 CAPTURE                          UPVAL U2
       29 CAPTURE                          UPVAL U8
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R4
       32 SETTABLEKS                       R7 R6 K8 ["each"]
       34 SETTABLEKS                       R0 R6 K2 ["parent"]
       36 ADDK                             R7 R1 K10 [1]
       37 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       39 MOVE                             R7 R2
       40 MOVE                             R8 R3
       41 MOVE                             R9 R4
       42 CALL                             R5 4 0
       43 GETUPVAL                         R5 9
       44 DUPTABLE                         R6 K12 [{"children", "parent", "childOrder"}]
       45 GETUPVAL                         R7 5
       46 GETTABLEKS                       R7 R7 K11 ["children"]
       48 SETTABLEKS                       R7 R6 K11 ["children"]
       50 SETTABLEKS                       R0 R6 K2 ["parent"]
       52 ADDK                             R7 R1 K13 [2]
       53 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       55 MOVE                             R7 R2
       56 MOVE                             R8 R3
       57 MOVE                             R9 R4
       58 CALL                             R5 4 0
       59 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K6 [{[1] = "Body", ["tag"] = "col gap-large size-full-0 auto-y", ["padding"], ["children"]}]
        3 GETIMPORT                        R8 K9 [UDim2.fromOffset]
        5 LOADN                            R9 2
        6 LOADN                            R10 2
        7 CALL                             R8 2 1
        8 SETTABLEKS                       R8 R7 K4 ["padding"]
       10 NEWCLOSURE                       R8 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U7
       18 CAPTURE                          UPVAL U8
       19 CAPTURE                          UPVAL U9
       20 CAPTURE                          UPVAL U10
       21 SETTABLEKS                       R8 R7 K5 ["children"]
       23 MOVE                             R8 R0
       24 MOVE                             R9 R1
       25 MOVE                             R10 R2
       26 MOVE                             R11 R3
       27 MOVE                             R12 R4
       28 LOADB                            R13 0
       29 CALL                             R5 8 0
       30 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_24:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K7 [{[1] = "Form", ["tag"] = "grow size-full-0", ["layout"], ["scroll"], ["children"]}]
        5 DUPTABLE                         R6 K9 [{"FillDirection"}]
        6 GETIMPORT                        R7 K12 [Enum.FillDirection.Vertical]
        8 SETTABLEKS                       R7 R6 K8 ["FillDirection"]
       10 SETTABLEKS                       R6 R5 K4 ["layout"]
       12 DUPTABLE                         R6 K17 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection", "VerticalScrollBarInset"}]
       13 GETIMPORT                        R7 K20 [Enum.AutomaticSize.Y]
       15 SETTABLEKS                       R7 R6 K13 ["AutomaticCanvasSize"]
       17 GETIMPORT                        R7 K23 [UDim2.fromOffset]
       19 LOADN                            R8 0
       20 LOADN                            R9 0
       21 CALL                             R7 2 1
       22 SETTABLEKS                       R7 R6 K14 ["CanvasSize"]
       24 GETIMPORT                        R7 K24 [Enum.ScrollingDirection.Y]
       26 SETTABLEKS                       R7 R6 K15 ["ScrollingDirection"]
       28 GETIMPORT                        R7 K27 [Enum.ScrollBarInset.ScrollBar]
       30 SETTABLEKS                       R7 R6 K16 ["VerticalScrollBarInset"]
       32 SETTABLEKS                       R6 R5 K5 ["scroll"]
       34 NEWCLOSURE                       R6 P0
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          UPVAL U2
       37 CAPTURE                          UPVAL U3
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          UPVAL U5
       40 CAPTURE                          UPVAL U6
       41 CAPTURE                          UPVAL U7
       42 CAPTURE                          UPVAL U8
       43 CAPTURE                          UPVAL U9
       44 CAPTURE                          UPVAL U10
       45 CAPTURE                          UPVAL U11
       46 SETTABLEKS                       R6 R5 K6 ["children"]
       48 MOVE                             R6 R0
       49 MOVE                             R7 R1
       50 GETUPVAL                         R8 12
       51 MOVE                             R9 R2
       52 GETUPVAL                         R10 13
       53 LOADB                            R11 0
       54 CALL                             R3 8 0
       55 NEWCLOSURE                       R3 P1
       56 CAPTURE                          VAL R2
       57 LOADNIL                          R4
       58 RETURN                           R3 2

PROTO_25:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 ORK                              R1 R2 K0 [""]
        4 RETURN                           R1 1

PROTO_26:
        0 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K4 [{[1] = "Error", ["text"], ["link"]}]
        3 GETUPVAL                         R8 2
        4 SETTABLEKS                       R8 R7 K2 ["text"]
        6 GETUPVAL                         R9 3
        7 GETTABLEKS                       R9 R9 K5 ["onRetry"]
        9 JUMPIFEQKNIL                     R9 ; [+11]
       11 DUPTABLE                         R8 K7 [{"text", "onActivated"}]
       12 GETUPVAL                         R9 4
       13 SETTABLEKS                       R9 R8 K2 ["text"]
       15 GETUPVAL                         R9 3
       16 GETTABLEKS                       R9 R9 K5 ["onRetry"]
       18 SETTABLEKS                       R9 R8 K6 ["onActivated"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R8
       22 SETTABLEKS                       R8 R7 K3 ["link"]
       24 MOVE                             R8 R0
       25 MOVE                             R9 R1
       26 MOVE                             R10 R2
       27 MOVE                             R11 R3
       28 MOVE                             R12 R4
       29 LOADB                            R13 0
       30 CALL                             R5 8 0
       31 GETUPVAL                         R5 0
       32 GETUPVAL                         R6 5
       33 DUPTABLE                         R7 K18 [{["Name"] = "LoadErrorDetails", ["text"], ["label"] = "", ["numLines"] = 2, ["size"] = "Small", ["width"], ["onChanged"]}]
       34 GETUPVAL                         R8 6
       35 NEWCLOSURE                       R9 P0
       36 CAPTURE                          UPVAL U7
       37 CALL                             R8 1 1
       38 SETTABLEKS                       R8 R7 K2 ["text"]
       40 GETIMPORT                        R8 K21 [UDim.new]
       42 LOADN                            R9 1
       43 LOADN                            R10 0
       44 CALL                             R8 2 1
       45 SETTABLEKS                       R8 R7 K16 ["width"]
       47 DUPCLOSURE                       R8 K22 [PROTO_26]
       48 SETTABLEKS                       R8 R7 K17 ["onChanged"]
       50 MOVE                             R8 R0
       51 ADDK                             R9 R1 K23 [1]
       52 MOVE                             R10 R2
       53 MOVE                             R11 R3
       54 MOVE                             R12 R4
       55 LOADB                            R13 0
       56 CALL                             R5 8 0
       57 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_29:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "LoadError", ["tag"] = "col gap-small size-full-0 auto-y", ["children"]}]
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U8
       14 SETTABLEKS                       R6 R5 K4 ["children"]
       16 MOVE                             R6 R0
       17 MOVE                             R7 R1
       18 GETUPVAL                         R8 9
       19 MOVE                             R9 R2
       20 GETUPVAL                         R10 10
       21 LOADB                            R11 0
       22 CALL                             R3 8 0
       23 NEWCLOSURE                       R3 P1
       24 CAPTURE                          VAL R2
       25 LOADNIL                          R4
       26 RETURN                           R3 2

PROTO_30:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K1 [{"ariaLabel"}]
        3 GETUPVAL                         R8 2
        4 SETTABLEKS                       R8 R7 K0 ["ariaLabel"]
        6 MOVE                             R8 R0
        7 MOVE                             R9 R1
        8 MOVE                             R10 R2
        9 MOVE                             R11 R3
       10 MOVE                             R12 R4
       11 LOADB                            R13 0
       12 CALL                             R5 8 0
       13 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_32:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "LoadingContainer", ["tag"] = "grow size-full-full row align-x-center align-y-center", ["children"]}]
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 SETTABLEKS                       R6 R5 K4 ["children"]
       11 MOVE                             R6 R0
       12 MOVE                             R7 R1
       13 GETUPVAL                         R8 4
       14 MOVE                             R9 R2
       15 GETUPVAL                         R10 5
       16 LOADB                            R11 0
       17 CALL                             R3 8 0
       18 NEWCLOSURE                       R3 P1
       19 CAPTURE                          VAL R2
       20 LOADNIL                          R4
       21 RETURN                           R3 2

PROTO_33:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_34:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "Message", ["Text"], ["tag"] = "auto-y size-full-0 text-body-large text-wrap text-align-x-left"}]
        5 GETUPVAL                         R6 2
        6 SETTABLEKS                       R6 R5 K2 ["Text"]
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 GETUPVAL                         R8 3
       11 MOVE                             R9 R2
       12 GETUPVAL                         R10 4
       13 LOADB                            R11 0
       14 CALL                             R3 8 0
       15 NEWCLOSURE                       R3 P0
       16 CAPTURE                          VAL R2
       17 LOADNIL                          R4
       18 RETURN                           R3 2

PROTO_35:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_36:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"when", "thenFn", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 SETTABLEKS                       R5 R4 K0 ["when"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 SETTABLEKS                       R5 R4 K1 ["thenFn"]
       16 SETTABLEKS                       R0 R4 K2 ["parent"]
       18 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       20 DUPTABLE                         R5 K6 [{"elseFn"}]
       21 NEWCLOSURE                       R6 P1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          UPVAL U8
       24 CAPTURE                          UPVAL U5
       25 CAPTURE                          UPVAL U6
       26 CAPTURE                          UPVAL U7
       27 SETTABLEKS                       R6 R5 K5 ["elseFn"]
       29 GETUPVAL                         R6 6
       30 MOVE                             R7 R2
       31 GETUPVAL                         R8 7
       32 CALL                             R3 5 0
       33 NEWCLOSURE                       R3 P2
       34 CAPTURE                          VAL R2
       35 LOADNIL                          R4
       36 RETURN                           R3 2

PROTO_37:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_38:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"when", "thenFn", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 SETTABLEKS                       R5 R4 K0 ["when"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 CAPTURE                          UPVAL U10
       17 CAPTURE                          UPVAL U11
       18 CAPTURE                          UPVAL U12
       19 SETTABLEKS                       R5 R4 K1 ["thenFn"]
       21 SETTABLEKS                       R0 R4 K2 ["parent"]
       23 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       25 DUPTABLE                         R5 K6 [{"elseFn"}]
       26 NEWCLOSURE                       R6 P1
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          UPVAL U13
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          UPVAL U14
       32 CAPTURE                          UPVAL U5
       33 CAPTURE                          UPVAL U11
       34 CAPTURE                          UPVAL U12
       35 CAPTURE                          UPVAL U15
       36 SETTABLEKS                       R6 R5 K5 ["elseFn"]
       38 GETUPVAL                         R6 11
       39 MOVE                             R7 R2
       40 GETUPVAL                         R8 12
       41 CALL                             R3 5 0
       42 NEWCLOSURE                       R3 P2
       43 CAPTURE                          VAL R2
       44 LOADNIL                          R4
       45 RETURN                           R3 2

PROTO_39:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["document"]
        5 LOADK                            R5 K2 ["footerTag"]
        6 CALL                             R2 3 1
        7 ORK                              R1 R2 K0 ["size-full-0 auto-y"]
        8 RETURN                           R1 1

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
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R7 K0 ["node"]
        5 SETTABLEKS                       R0 R7 K1 ["listOrder"]
        7 MOVE                             R8 R2
        8 MOVE                             R9 R3
        9 GETUPVAL                         R10 2
       10 MOVE                             R11 R4
       11 GETUPVAL                         R12 3
       12 LOADB                            R13 0
       13 CALL                             R5 8 0
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          VAL R4
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 RETURN                           R5 3

PROTO_42:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K6 [{[1], ["keyBy"] = "id", ["each"], ["parent"], ["childOrder"]}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["items"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          VAL R2
        9 CAPTURE                          VAL R4
       10 SETTABLEKS                       R7 R6 K3 ["each"]
       12 SETTABLEKS                       R0 R6 K4 ["parent"]
       14 SETTABLEKS                       R1 R6 K5 ["childOrder"]
       16 MOVE                             R7 R2
       17 MOVE                             R8 R3
       18 MOVE                             R9 R4
       19 CALL                             R5 4 0
       20 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_44:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "Footer", ["tag"], ["layout"], ["children"]}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K2 ["tag"]
       12 DUPTABLE                         R6 K10 [{"FillDirection", "HorizontalAlignment", "Padding", "SortOrder"}]
       13 GETIMPORT                        R7 K13 [Enum.FillDirection.Horizontal]
       15 SETTABLEKS                       R7 R6 K6 ["FillDirection"]
       17 GETIMPORT                        R7 K15 [Enum.HorizontalAlignment.Right]
       19 SETTABLEKS                       R7 R6 K7 ["HorizontalAlignment"]
       21 GETIMPORT                        R7 K18 [UDim.new]
       23 LOADN                            R8 0
       24 LOADN                            R9 8
       25 CALL                             R7 2 1
       26 SETTABLEKS                       R7 R6 K8 ["Padding"]
       28 GETIMPORT                        R7 K20 [Enum.SortOrder.LayoutOrder]
       30 SETTABLEKS                       R7 R6 K9 ["SortOrder"]
       32 SETTABLEKS                       R6 R5 K3 ["layout"]
       34 NEWCLOSURE                       R6 P1
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          UPVAL U6
       37 CAPTURE                          UPVAL U0
       38 CAPTURE                          UPVAL U7
       39 SETTABLEKS                       R6 R5 K4 ["children"]
       41 MOVE                             R6 R0
       42 MOVE                             R7 R1
       43 GETUPVAL                         R8 8
       44 MOVE                             R9 R2
       45 GETUPVAL                         R10 9
       46 LOADB                            R11 0
       47 CALL                             R3 8 0
       48 NEWCLOSURE                       R3 P2
       49 CAPTURE                          VAL R2
       50 LOADNIL                          R4
       51 RETURN                           R3 2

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
        3 DUPTABLE                         R4 K3 [{"children", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K4 ["footer"]
        7 SETTABLEKS                       R5 R4 K0 ["children"]
        9 SETTABLEKS                       R0 R4 K1 ["parent"]
       11 SETTABLEKS                       R1 R4 K2 ["childOrder"]
       13 GETUPVAL                         R5 2
       14 MOVE                             R6 R2
       15 GETUPVAL                         R7 3
       16 CALL                             R3 4 0
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          VAL R2
       19 LOADNIL                          R4
       20 RETURN                           R3 2

PROTO_47:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["when"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U8
       14 CAPTURE                          UPVAL U9
       15 CAPTURE                          UPVAL U10
       16 CAPTURE                          UPVAL U11
       17 CAPTURE                          UPVAL U12
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R4
       20 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       22 SETTABLEKS                       R0 R6 K2 ["parent"]
       24 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       26 DUPTABLE                         R7 K6 [{"elseFn"}]
       27 NEWCLOSURE                       R8 P1
       28 CAPTURE                          UPVAL U0
       29 CAPTURE                          UPVAL U13
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          UPVAL U14
       33 CAPTURE                          UPVAL U15
       34 CAPTURE                          UPVAL U8
       35 CAPTURE                          UPVAL U16
       36 CAPTURE                          UPVAL U17
       37 CAPTURE                          UPVAL U18
       38 CAPTURE                          UPVAL U19
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R4
       41 CAPTURE                          UPVAL U20
       42 CAPTURE                          UPVAL U21
       43 CAPTURE                          UPVAL U22
       44 SETTABLEKS                       R8 R7 K5 ["elseFn"]
       46 MOVE                             R8 R2
       47 MOVE                             R9 R3
       48 MOVE                             R10 R4
       49 CALL                             R5 5 0
       50 GETUPVAL                         R5 0
       51 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
       52 GETUPVAL                         R7 23
       53 SETTABLEKS                       R7 R6 K0 ["when"]
       55 NEWCLOSURE                       R7 P2
       56 CAPTURE                          UPVAL U2
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          UPVAL U18
       59 CAPTURE                          UPVAL U24
       60 CAPTURE                          UPVAL U8
       61 CAPTURE                          UPVAL U9
       62 CAPTURE                          UPVAL U25
       63 CAPTURE                          UPVAL U11
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R4
       66 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       68 SETTABLEKS                       R0 R6 K2 ["parent"]
       70 ADDK                             R7 R1 K7 [1]
       71 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       73 DUPTABLE                         R7 K6 [{"elseFn"}]
       74 NEWCLOSURE                       R8 P3
       75 CAPTURE                          UPVAL U12
       76 CAPTURE                          UPVAL U8
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R4
       79 SETTABLEKS                       R8 R7 K5 ["elseFn"]
       81 MOVE                             R8 R2
       82 MOVE                             R9 R3
       83 MOVE                             R10 R4
       84 CALL                             R5 5 0
       85 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_49:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1], ["Size"], ["tag"] = "col gap-medium", ["children"]}]
        5 GETUPVAL                         R6 2
        6 SETTABLEKS                       R6 R5 K0 ["Name"]
        8 GETIMPORT                        R6 K8 [UDim2.fromScale]
       10 LOADN                            R7 1
       11 LOADN                            R8 1
       12 CALL                             R6 2 1
       13 SETTABLEKS                       R6 R5 K1 ["Size"]
       15 NEWCLOSURE                       R6 P0
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          UPVAL U5
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          UPVAL U6
       22 CAPTURE                          UPVAL U7
       23 CAPTURE                          UPVAL U8
       24 CAPTURE                          UPVAL U9
       25 CAPTURE                          UPVAL U10
       26 CAPTURE                          UPVAL U11
       27 CAPTURE                          UPVAL U12
       28 CAPTURE                          UPVAL U13
       29 CAPTURE                          UPVAL U14
       30 CAPTURE                          UPVAL U15
       31 CAPTURE                          UPVAL U16
       32 CAPTURE                          UPVAL U17
       33 CAPTURE                          UPVAL U18
       34 CAPTURE                          UPVAL U19
       35 CAPTURE                          UPVAL U20
       36 CAPTURE                          UPVAL U21
       37 CAPTURE                          UPVAL U22
       38 CAPTURE                          UPVAL U23
       39 CAPTURE                          UPVAL U24
       40 CAPTURE                          UPVAL U25
       41 CAPTURE                          UPVAL U26
       42 SETTABLEKS                       R6 R5 K4 ["children"]
       44 MOVE                             R6 R0
       45 MOVE                             R7 R1
       46 GETUPVAL                         R8 27
       47 MOVE                             R9 R2
       48 GETUPVAL                         R10 28
       49 LOADB                            R11 0
       50 CALL                             R3 8 0
       51 NEWCLOSURE                       R3 P1
       52 CAPTURE                          VAL R2
       53 LOADNIL                          R4
       54 RETURN                           R3 2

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
        3 DUPTABLE                         R4 K5 [{"provider", "value", "childFn", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K6 ["Context"]
        7 SETTABLEKS                       R5 R4 K0 ["provider"]
        9 GETUPVAL                         R5 2
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U6
       15 CAPTURE                          UPVAL U7
       16 CAPTURE                          UPVAL U8
       17 CAPTURE                          UPVAL U9
       18 CAPTURE                          UPVAL U10
       19 CAPTURE                          UPVAL U11
       20 CAPTURE                          UPVAL U12
       21 CALL                             R5 1 1
       22 SETTABLEKS                       R5 R4 K1 ["value"]
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          UPVAL U13
       26 CAPTURE                          UPVAL U14
       27 CAPTURE                          UPVAL U15
       28 CAPTURE                          UPVAL U16
       29 CAPTURE                          UPVAL U17
       30 CAPTURE                          UPVAL U18
       31 CAPTURE                          UPVAL U19
       32 CAPTURE                          UPVAL U20
       33 CAPTURE                          UPVAL U21
       34 CAPTURE                          UPVAL U12
       35 CAPTURE                          UPVAL U22
       36 CAPTURE                          UPVAL U23
       37 CAPTURE                          UPVAL U24
       38 CAPTURE                          UPVAL U25
       39 CAPTURE                          UPVAL U26
       40 CAPTURE                          UPVAL U27
       41 CAPTURE                          UPVAL U28
       42 CAPTURE                          UPVAL U29
       43 CAPTURE                          UPVAL U30
       44 CAPTURE                          UPVAL U2
       45 CAPTURE                          UPVAL U31
       46 CAPTURE                          UPVAL U32
       47 CAPTURE                          UPVAL U33
       48 CAPTURE                          UPVAL U34
       49 CAPTURE                          UPVAL U35
       50 CAPTURE                          UPVAL U11
       51 CAPTURE                          UPVAL U36
       52 CAPTURE                          UPVAL U37
       53 CAPTURE                          UPVAL U38
       54 SETTABLEKS                       R5 R4 K2 ["childFn"]
       56 SETTABLEKS                       R0 R4 K3 ["parent"]
       58 SETTABLEKS                       R1 R4 K4 ["childOrder"]
       60 GETUPVAL                         R5 37
       61 MOVE                             R6 R2
       62 GETUPVAL                         R7 38
       63 CALL                             R3 4 0
       64 NEWCLOSURE                       R3 P2
       65 CAPTURE                          VAL R2
       66 LOADNIL                          R4
       67 RETURN                           R3 2

PROTO_52:
        0 GETTABLEKS                       R6 R0 K0 ["translate"]
        2 JUMPIF                           R6 ; [+3]
        3 GETUPVAL                         R6 0
        4 GETTABLEKS                       R6 R6 K1 ["fallback"]
        6 GETUPVAL                         R7 1
        7 NEWCLOSURE                       R8 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R0
       10 CALL                             R7 1 1
       11 GETUPVAL                         R8 1
       12 NEWCLOSURE                       R9 P1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R7
       16 CALL                             R8 1 1
       17 GETUPVAL                         R9 1
       18 NEWCLOSURE                       R10 P2
       19 CAPTURE                          VAL R7
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          VAL R0
       22 CALL                             R9 1 1
       23 GETUPVAL                         R10 3
       24 GETTABLEKS                       R10 R10 K2 ["store"]
       26 DUPTABLE                         R11 K6 [{"alerts", "sections", "footer"}]
       27 NEWTABLE                         R12 0 0
       29 SETTABLEKS                       R12 R11 K3 ["alerts"]
       31 NEWTABLE                         R12 0 0
       33 SETTABLEKS                       R12 R11 K4 ["sections"]
       35 NEWTABLE                         R12 0 0
       37 SETTABLEKS                       R12 R11 K5 ["footer"]
       39 CALL                             R10 1 1
       40 GETUPVAL                         R11 3
       41 GETTABLEKS                       R11 R11 K7 ["effect"]
       43 NEWCLOSURE                       R12 P3
       44 CAPTURE                          VAL R0
       45 CAPTURE                          VAL R10
       46 CAPTURE                          UPVAL U2
       47 CALL                             R11 1 0
       48 GETTABLEKS                       R11 R10 K3 ["alerts"]
       50 GETUPVAL                         R12 1
       51 NEWCLOSURE                       R13 P4
       52 CAPTURE                          UPVAL U2
       53 CAPTURE                          VAL R11
       54 CALL                             R12 1 1
       55 GETTABLEKS                       R13 R10 K4 ["sections"]
       57 GETTABLEKS                       R14 R10 K5 ["footer"]
       59 GETUPVAL                         R15 1
       60 NEWCLOSURE                       R16 P5
       61 CAPTURE                          VAL R7
       62 CAPTURE                          UPVAL U2
       63 CAPTURE                          VAL R0
       64 CALL                             R15 1 1
       65 GETUPVAL                         R16 1
       66 NEWCLOSURE                       R17 P6
       67 CAPTURE                          UPVAL U0
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R15
       70 CALL                             R16 1 1
       71 GETUPVAL                         R17 1
       72 NEWCLOSURE                       R18 P7
       73 CAPTURE                          VAL R7
       74 CAPTURE                          UPVAL U2
       75 CAPTURE                          VAL R0
       76 CALL                             R17 1 1
       77 GETUPVAL                         R18 1
       78 NEWCLOSURE                       R19 P8
       79 CAPTURE                          VAL R17
       80 CALL                             R18 1 1
       81 GETTABLEKS                       R19 R0 K8 ["messages"]
       83 JUMPIF                           R19 ; [+2]
       84 NEWTABLE                         R19 0 0
       86 GETUPVAL                         R20 0
       87 GETTABLEKS                       R20 R20 K9 ["resolve"]
       89 MOVE                             R21 R6
       90 GETTABLEKS                       R23 R19 K10 ["Retry"]
       92 ORK                              R22 R23 K10 ["Retry"]
       93 CALL                             R20 2 1
       94 GETUPVAL                         R21 1
       95 NEWCLOSURE                       R22 P9
       96 CAPTURE                          VAL R7
       97 CAPTURE                          UPVAL U2
       98 CAPTURE                          VAL R0
       99 CALL                             R21 1 1
      100 GETUPVAL                         R22 1
      101 NEWCLOSURE                       R23 P10
      102 CAPTURE                          VAL R7
      103 CAPTURE                          UPVAL U2
      104 CAPTURE                          VAL R0
      105 CALL                             R22 1 1
      106 GETUPVAL                         R23 1
      107 NEWCLOSURE                       R24 P11
      108 CAPTURE                          VAL R7
      109 CAPTURE                          UPVAL U2
      110 CAPTURE                          VAL R0
      111 CALL                             R23 1 1
      112 GETTABLEKS                       R24 R0 K11 ["actions"]
      114 JUMPIF                           R24 ; [+2]
      115 NEWTABLE                         R24 0 0
      117 GETTABLEKS                       R25 R0 K12 ["components"]
      119 JUMPIF                           R25 ; [+2]
      120 NEWTABLE                         R25 0 0
      122 NEWCLOSURE                       R26 P12
      123 CAPTURE                          VAL R24
      124 NEWCLOSURE                       R27 P13
      125 CAPTURE                          VAL R24
      126 NEWCLOSURE                       R28 P14
      127 CAPTURE                          VAL R24
      128 NEWCLOSURE                       R29 P15
      129 CAPTURE                          VAL R24
      130 GETUPVAL                         R30 4
      131 DUPTABLE                         R31 K18 [{"provider", "value", "childFn", "parent", "childOrder"}]
      132 GETUPVAL                         R32 0
      133 GETTABLEKS                       R32 R32 K19 ["Context"]
      135 SETTABLEKS                       R32 R31 K13 ["provider"]
      137 DUPTABLE                         R32 K20 [{"translate"}]
      138 SETTABLEKS                       R6 R32 K0 ["translate"]
      140 SETTABLEKS                       R32 R31 K14 ["value"]
      142 NEWCLOSURE                       R32 P16
      143 CAPTURE                          UPVAL U4
      144 CAPTURE                          UPVAL U5
      145 CAPTURE                          UPVAL U1
      146 CAPTURE                          VAL R26
      147 CAPTURE                          VAL R24
      148 CAPTURE                          VAL R27
      149 CAPTURE                          VAL R28
      150 CAPTURE                          VAL R29
      151 CAPTURE                          VAL R21
      152 CAPTURE                          VAL R22
      153 CAPTURE                          VAL R25
      154 CAPTURE                          UPVAL U2
      155 CAPTURE                          VAL R0
      156 CAPTURE                          UPVAL U6
      157 CAPTURE                          UPVAL U7
      158 CAPTURE                          VAL R23
      159 CAPTURE                          UPVAL U8
      160 CAPTURE                          VAL R8
      161 CAPTURE                          UPVAL U9
      162 CAPTURE                          VAL R12
      163 CAPTURE                          UPVAL U10
      164 CAPTURE                          VAL R11
      165 CAPTURE                          UPVAL U11
      166 CAPTURE                          VAL R13
      167 CAPTURE                          UPVAL U12
      168 CAPTURE                          UPVAL U13
      169 CAPTURE                          VAL R18
      170 CAPTURE                          UPVAL U14
      171 CAPTURE                          VAL R16
      172 CAPTURE                          VAL R20
      173 CAPTURE                          UPVAL U15
      174 CAPTURE                          VAL R17
      175 CAPTURE                          VAL R9
      176 CAPTURE                          UPVAL U16
      177 CAPTURE                          UPVAL U17
      178 CAPTURE                          VAL R7
      179 CAPTURE                          VAL R14
      180 CAPTURE                          VAL R3
      181 CAPTURE                          VAL R5
      182 SETTABLEKS                       R32 R31 K15 ["childFn"]
      184 SETTABLEKS                       R1 R31 K16 ["parent"]
      186 SETTABLEKS                       R2 R31 K17 ["childOrder"]
      188 MOVE                             R32 R3
      189 MOVE                             R33 R4
      190 MOVE                             R34 R5
      191 CALL                             R30 4 0
      192 RETURN                           R0 0

PROTO_53:
        0 DUPCLOSURE                       R0 K0 [PROTO_52]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 CAPTURE                          UPVAL U9
       11 CAPTURE                          UPVAL U10
       12 CAPTURE                          UPVAL U11
       13 CAPTURE                          UPVAL U12
       14 CAPTURE                          UPVAL U13
       15 CAPTURE                          UPVAL U14
       16 CAPTURE                          UPVAL U15
       17 CAPTURE                          UPVAL U16
       18 CAPTURE                          UPVAL U17
       19 GETUPVAL                         R1 18
       20 MOVE                             R2 R0
       21 DUPTABLE                         R3 K3 [{["tier"] = 2}]
       22 CALL                             R1 2 -1
       23 RETURN                           R1 -1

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
       23 GETTABLEKS                       R8 R3 K12 ["runPut"]
       25 GETTABLEKS                       R9 R3 K13 ["runProvide"]
       27 GETTABLEKS                       R10 R2 K14 ["use"]
       29 GETTABLEKS                       R11 R2 K15 ["memo"]
       31 GETIMPORT                        R12 K6 [require]
       33 GETIMPORT                        R13 K1 [script]
       35 GETTABLEKS                       R13 R13 K16 ["Parent"]
       37 GETTABLEKS                       R13 R13 K17 ["Registry"]
       39 CALL                             R12 1 1
       40 GETTABLEKS                       R13 R12 K18 ["ScrollView"]
       42 GETTABLEKS                       R14 R12 K19 ["Loading"]
       44 GETTABLEKS                       R15 R12 K20 ["Alert"]
       46 GETTABLEKS                       R16 R12 K21 ["Text"]
       48 GETTABLEKS                       R17 R12 K22 ["TextArea"]
       50 GETTABLEKS                       R18 R12 K23 ["View"]
       52 GETIMPORT                        R19 K6 [require]
       54 GETIMPORT                        R20 K1 [script]
       56 GETTABLEKS                       R20 R20 K16 ["Parent"]
       58 GETTABLEKS                       R20 R20 K24 ["FormFeedback"]
       60 CALL                             R19 1 1
       61 GETIMPORT                        R20 K6 [require]
       63 GETIMPORT                        R21 K1 [script]
       65 GETTABLEKS                       R21 R21 K16 ["Parent"]
       67 GETTABLEKS                       R21 R21 K25 ["FormContext"]
       69 CALL                             R20 1 1
       70 GETIMPORT                        R21 K6 [require]
       72 GETTABLEKS                       R22 R0 K26 ["form"]
       74 GETTABLEKS                       R22 R22 K27 ["FormLocalization"]
       76 CALL                             R21 1 1
       77 GETIMPORT                        R22 K6 [require]
       79 GETTABLEKS                       R23 R0 K26 ["form"]
       81 GETTABLEKS                       R23 R23 K28 ["createWireDocument"]
       83 CALL                             R22 1 1
       84 GETIMPORT                        R23 K6 [require]
       86 GETIMPORT                        R24 K1 [script]
       88 GETTABLEKS                       R24 R24 K16 ["Parent"]
       90 GETTABLEKS                       R24 R24 K29 ["FormNode"]
       92 CALL                             R23 1 1
       93 DUPCLOSURE                       R25 K30 [PROTO_52]
       94 CAPTURE                          VAL R21
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R10
       97 CAPTURE                          VAL R2
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R20
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R18
      102 CAPTURE                          VAL R6
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R19
      105 CAPTURE                          VAL R7
      106 CAPTURE                          VAL R23
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R15
      109 CAPTURE                          VAL R17
      110 CAPTURE                          VAL R14
      111 CAPTURE                          VAL R16
      112 MOVE                             R26 R4
      113 MOVE                             R27 R25
      114 DUPTABLE                         R28 K33 [{["tier"] = 2}]
      115 CALL                             R26 2 1
      116 MOVE                             R24 R26
      117 RETURN                           R24 1
