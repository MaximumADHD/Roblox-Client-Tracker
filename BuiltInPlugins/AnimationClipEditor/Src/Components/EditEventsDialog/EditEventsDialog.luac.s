PROTO_0:
        0 JUMPIFNOT                        R0 ; [+11]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["props"]
        4 GETTABLEKS                       R1 R1 K1 ["OnSaved"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["state"]
        9 GETTABLEKS                       R2 R2 K3 ["CurrentEvents"]
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K0 ["props"]
       15 GETTABLEKS                       R1 R1 K4 ["OnClose"]
       17 CALL                             R1 0 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["state"]
        4 GETTABLEKS                       R1 R1 K1 ["CurrentEvents"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["props"]
       10 GETTABLEKS                       R1 R1 K3 ["Tick"]
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K4 ["addEvent"]
       15 MOVE                             R3 R0
       16 MOVE                             R4 R1
       17 LOADK                            R5 K5 [""]
       18 LOADK                            R6 K5 [""]
       19 CALL                             R2 4 0
       20 GETUPVAL                         R2 1
       21 DUPTABLE                         R4 K6 [{"CurrentEvents"}]
       22 SETTABLEKS                       R0 R4 K1 ["CurrentEvents"]
       24 NAMECALL                         R2 R2 K7 ["setState"]
       26 CALL                             R2 2 0
       27 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["state"]
        4 GETTABLEKS                       R3 R3 K1 ["CurrentEvents"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K2 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Tick"]
       12 GETTABLEKS                       R5 R2 K4 ["Data"]
       14 GETTABLE                         R4 R5 R3
       15 JUMPIFNOT                        R4 ; [+24]
       16 GETTABLEKS                       R6 R2 K4 ["Data"]
       18 GETTABLE                         R5 R6 R3
       19 GETTABLE                         R4 R5 R0
       20 JUMPIFNOT                        R4 ; [+19]
       21 GETTABLEKS                       R6 R2 K4 ["Data"]
       23 GETTABLE                         R5 R6 R3
       24 GETTABLE                         R4 R5 R0
       25 GETUPVAL                         R5 2
       26 GETTABLEKS                       R5 R5 K5 ["removeEvent"]
       28 MOVE                             R6 R2
       29 MOVE                             R7 R3
       30 MOVE                             R8 R0
       31 CALL                             R5 3 0
       32 GETUPVAL                         R5 2
       33 GETTABLEKS                       R5 R5 K6 ["addEvent"]
       35 MOVE                             R6 R2
       36 MOVE                             R7 R3
       37 MOVE                             R8 R1
       38 MOVE                             R9 R4
       39 CALL                             R5 4 0
       40 GETUPVAL                         R4 1
       41 DUPTABLE                         R6 K7 [{"CurrentEvents"}]
       42 SETTABLEKS                       R2 R6 K1 ["CurrentEvents"]
       44 NAMECALL                         R4 R4 K8 ["setState"]
       46 CALL                             R4 2 0
       47 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["state"]
        4 GETTABLEKS                       R3 R3 K1 ["CurrentEvents"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K2 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Tick"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K4 ["setEventValue"]
       15 MOVE                             R5 R2
       16 MOVE                             R6 R3
       17 MOVE                             R7 R0
       18 MOVE                             R8 R1
       19 CALL                             R4 4 0
       20 GETUPVAL                         R4 1
       21 DUPTABLE                         R6 K5 [{"CurrentEvents"}]
       22 SETTABLEKS                       R2 R6 K1 ["CurrentEvents"]
       24 NAMECALL                         R4 R4 K6 ["setState"]
       26 CALL                             R4 2 0
       27 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["state"]
        4 GETTABLEKS                       R2 R2 K1 ["CurrentEvents"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["props"]
       10 GETTABLEKS                       R2 R2 K3 ["Tick"]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K4 ["removeEvent"]
       15 MOVE                             R4 R1
       16 MOVE                             R5 R2
       17 MOVE                             R6 R0
       18 CALL                             R3 3 0
       19 GETUPVAL                         R3 1
       20 DUPTABLE                         R5 K5 [{"CurrentEvents"}]
       21 SETTABLEKS                       R1 R5 K1 ["CurrentEvents"]
       23 NAMECALL                         R3 R3 K6 ["setState"]
       25 CALL                             R3 2 0
       26 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["state"]
        4 GETTABLEKS                       R2 R2 K1 ["CurrentEvents"]
        6 CALL                             R1 1 1
        7 GETIMPORT                        R2 K3 [pairs]
        9 GETTABLEKS                       R3 R1 K4 ["Data"]
       11 CALL                             R2 1 3
       12 FORGPREP_NEXT                    R2
       13 GETTABLE                         R7 R6 R0
       14 JUMPIFNOT                        R7 ; [+7]
       15 GETUPVAL                         R7 2
       16 GETTABLEKS                       R7 R7 K5 ["removeEvent"]
       18 MOVE                             R8 R1
       19 MOVE                             R9 R5
       20 MOVE                             R10 R0
       21 CALL                             R7 3 0
       22 FORGLOOP                         R2 2 ; [-10]
       24 GETUPVAL                         R2 1
       25 DUPTABLE                         R4 K6 [{"CurrentEvents"}]
       26 SETTABLEKS                       R1 R4 K1 ["CurrentEvents"]
       28 NAMECALL                         R2 R2 K7 ["setState"]
       30 CALL                             R2 2 0
       31 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["state"]
        4 GETTABLEKS                       R3 R3 K1 ["CurrentEvents"]
        6 CALL                             R2 1 1
        7 GETIMPORT                        R3 K3 [pairs]
        9 GETTABLEKS                       R4 R2 K4 ["Data"]
       11 CALL                             R3 1 3
       12 FORGPREP_NEXT                    R3
       13 GETTABLE                         R8 R7 R0
       14 JUMPIFNOT                        R8 ; [+16]
       15 GETTABLE                         R8 R7 R0
       16 GETUPVAL                         R9 2
       17 GETTABLEKS                       R9 R9 K5 ["removeEvent"]
       19 MOVE                             R10 R2
       20 MOVE                             R11 R6
       21 MOVE                             R12 R0
       22 CALL                             R9 3 0
       23 GETUPVAL                         R9 2
       24 GETTABLEKS                       R9 R9 K6 ["addEvent"]
       26 MOVE                             R10 R2
       27 MOVE                             R11 R6
       28 MOVE                             R12 R1
       29 MOVE                             R13 R8
       30 CALL                             R9 4 0
       31 FORGLOOP                         R3 2 ; [-19]
       33 GETUPVAL                         R3 1
       34 DUPTABLE                         R5 K7 [{"CurrentEvents"}]
       35 SETTABLEKS                       R2 R5 K1 ["CurrentEvents"]
       37 NAMECALL                         R3 R3 K8 ["setState"]
       39 CALL                             R3 2 0
       40 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"deleteAllName"}]
        2 SETTABLEKS                       R0 R3 K0 ["deleteAllName"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"deleteAllName"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["None"]
        5 SETTABLEKS                       R3 R2 K0 ["deleteAllName"]
        7 NAMECALL                         R0 R0 K3 ["setState"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R4 K1 [{"renameAllNames"}]
        2 DUPTABLE                         R5 K4 [{"Name", "NewName"}]
        3 SETTABLEKS                       R0 R5 K2 ["Name"]
        5 SETTABLEKS                       R1 R5 K3 ["NewName"]
        7 SETTABLEKS                       R5 R4 K0 ["renameAllNames"]
        9 NAMECALL                         R2 R2 K5 ["setState"]
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"renameAllNames"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["None"]
        5 SETTABLEKS                       R3 R2 K0 ["renameAllNames"]
        7 NAMECALL                         R0 R0 K3 ["setState"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_11:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["state"]
        5 GETTABLEKS                       R2 R2 K1 ["CurrentEvents"]
        7 GETIMPORT                        R3 K3 [pairs]
        9 GETTABLEKS                       R4 R2 K4 ["Data"]
       11 CALL                             R3 1 3
       12 FORGPREP_NEXT                    R3
       13 GETIMPORT                        R8 K3 [pairs]
       15 MOVE                             R9 R7
       16 CALL                             R8 1 3
       17 FORGPREP_NEXT                    R8
       18 LOADB                            R13 1
       19 SETTABLE                         R13 R1 R11
       20 FORGLOOP                         R8 2 ; [-3]
       22 FORGLOOP                         R3 2 ; [-10]
       24 GETTABLEKS                       R4 R2 K4 ["Data"]
       26 GETTABLE                         R3 R4 R0
       27 JUMPIFNOT                        R3 ; [+11]
       28 GETIMPORT                        R3 K3 [pairs]
       30 GETTABLEKS                       R6 R2 K4 ["Data"]
       32 GETTABLE                         R4 R6 R0
       33 CALL                             R3 1 3
       34 FORGPREP_NEXT                    R3
       35 LOADNIL                          R8
       36 SETTABLE                         R8 R1 R6
       37 FORGLOOP                         R3 2 ; [-3]
       39 GETUPVAL                         R3 1
       40 GETTABLEKS                       R3 R3 K5 ["Dictionary"]
       42 GETTABLEKS                       R3 R3 K6 ["keys"]
       44 MOVE                             R4 R1
       45 CALL                             R3 1 1
       46 GETIMPORT                        R4 K9 [table.sort]
       48 MOVE                             R5 R3
       49 CALL                             R4 1 0
       50 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R1 K0 ["Events"]
        3 CALL                             R2 1 1
        4 DUPTABLE                         R3 K5 [{["CurrentEvents"], ["deleteAllName"] = , ["renameAllNames"] = }]
        5 SETTABLEKS                       R2 R3 K1 ["CurrentEvents"]
        7 SETTABLEKS                       R3 R0 K6 ["state"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R3 R0 K7 ["onButtonClicked"]
       13 NEWCLOSURE                       R3 P1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U1
       17 SETTABLEKS                       R3 R0 K8 ["onAddEvent"]
       19 NEWCLOSURE                       R3 P2
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U1
       23 SETTABLEKS                       R3 R0 K9 ["onRenameEvent"]
       25 NEWCLOSURE                       R3 P3
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U1
       29 SETTABLEKS                       R3 R0 K10 ["onSetEventValue"]
       31 NEWCLOSURE                       R3 P4
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          VAL R0
       34 CAPTURE                          UPVAL U1
       35 SETTABLEKS                       R3 R0 K11 ["onDeleteEvent"]
       37 NEWCLOSURE                       R3 P5
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U1
       41 SETTABLEKS                       R3 R0 K12 ["onDeleteAllEvents"]
       43 NEWCLOSURE                       R3 P6
       44 CAPTURE                          UPVAL U0
       45 CAPTURE                          VAL R0
       46 CAPTURE                          UPVAL U1
       47 SETTABLEKS                       R3 R0 K13 ["onRenameAllEvents"]
       49 NEWCLOSURE                       R3 P7
       50 CAPTURE                          VAL R0
       51 SETTABLEKS                       R3 R0 K14 ["showDeleteAllPrompt"]
       53 NEWCLOSURE                       R3 P8
       54 CAPTURE                          VAL R0
       55 CAPTURE                          UPVAL U2
       56 SETTABLEKS                       R3 R0 K15 ["hideDeleteAllPrompt"]
       58 NEWCLOSURE                       R3 P9
       59 CAPTURE                          VAL R0
       60 SETTABLEKS                       R3 R0 K16 ["showRenameAllPrompt"]
       62 NEWCLOSURE                       R3 P10
       63 CAPTURE                          VAL R0
       64 CAPTURE                          UPVAL U2
       65 SETTABLEKS                       R3 R0 K17 ["hideRenameAllPrompt"]
       67 NEWCLOSURE                       R3 P11
       68 CAPTURE                          VAL R0
       69 CAPTURE                          UPVAL U3
       70 SETTABLEKS                       R3 R0 K18 ["getUnusedEvents"]
       72 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Mouse"]
        4 NAMECALL                         R1 R1 K2 ["__resetCursor"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["createElement"]
        3 LOADK                            R6 K1 ["TextLabel"]
        4 DUPTABLE                         R7 K12 [{["LayoutOrder"] = 0, ["Size"], ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["BackgroundTransparency"] = 1}]
        5 GETIMPORT                        R8 K15 [UDim2.fromOffset]
        7 LOADN                            R9 220
        8 LOADN                            R10 22
        9 CALL                             R8 2 1
       10 SETTABLEKS                       R8 R7 K4 ["Size"]
       12 SETTABLEKS                       R2 R7 K5 ["Text"]
       14 MOVE                             R8 R3
       15 JUMPIF                           R8 ; [+4]
       16 GETTABLEKS                       R8 R1 K16 ["dialogTheme"]
       18 GETTABLEKS                       R8 R8 K17 ["textColor"]
       20 SETTABLEKS                       R8 R7 K6 ["TextColor3"]
       22 GETTABLEKS                       R8 R1 K18 ["font"]
       24 SETTABLEKS                       R8 R7 K7 ["Font"]
       26 GETTABLEKS                       R8 R1 K16 ["dialogTheme"]
       28 GETTABLEKS                       R8 R8 K19 ["textSize"]
       30 SETTABLEKS                       R8 R7 K8 ["TextSize"]
       32 GETIMPORT                        R8 K22 [Enum.TextXAlignment.Left]
       34 SETTABLEKS                       R8 R7 K9 ["TextXAlignment"]
       36 DUPTABLE                         R8 K24 [{"Padding"}]
       37 GETUPVAL                         R9 0
       38 GETTABLEKS                       R9 R9 K0 ["createElement"]
       40 LOADK                            R10 K25 ["UIPadding"]
       41 DUPTABLE                         R11 K28 [{"PaddingLeft", "PaddingRight"}]
       42 GETIMPORT                        R12 K31 [UDim.new]
       44 LOADN                            R13 0
       45 JUMPIFNOT                        R4 ; [+2]
       46 LOADN                            R14 8
       47 JUMP                             ; [+1]
       48 LOADN                            R14 20
       49 CALL                             R12 2 1
       50 SETTABLEKS                       R12 R11 K26 ["PaddingLeft"]
       52 GETIMPORT                        R12 K31 [UDim.new]
       54 LOADN                            R13 0
       55 JUMPIFNOT                        R4 ; [+2]
       56 LOADN                            R14 20
       57 JUMP                             ; [+1]
       58 LOADN                            R14 8
       59 CALL                             R12 2 1
       60 SETTABLEKS                       R12 R11 K27 ["PaddingRight"]
       62 CALL                             R9 2 1
       63 SETTABLEKS                       R9 R8 K23 ["Padding"]
       65 CALL                             R5 3 -1
       66 RETURN                           R5 -1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createElement"]
        3 LOADK                            R4 K1 ["Frame"]
        4 DUPTABLE                         R5 K6 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
        5 GETIMPORT                        R6 K9 [UDim2.fromOffset]
        7 LOADN                            R7 440
        8 LOADN                            R8 22
        9 CALL                             R6 2 1
       10 SETTABLEKS                       R6 R5 K2 ["Size"]
       12 GETTABLEKS                       R6 R0 K10 ["layout"]
       14 NAMECALL                         R6 R6 K11 ["getNextOrder"]
       16 CALL                             R6 1 1
       17 SETTABLEKS                       R6 R5 K5 ["LayoutOrder"]
       19 NEWTABLE                         R6 0 2
       21 MOVE                             R9 R1
       22 LOADK                            R12 K12 ["Title"]
       23 LOADK                            R13 K13 ["EventName"]
       24 NAMECALL                         R10 R2 K14 ["getText"]
       26 CALL                             R10 3 -1
       27 NAMECALL                         R7 R0 K15 ["makeText"]
       29 CALL                             R7 -1 1
       30 SETTABLEN                        R7 R6 1
       31 MOVE                             R9 R1
       32 LOADK                            R12 K12 ["Title"]
       33 LOADK                            R13 K16 ["Parameter"]
       34 NAMECALL                         R10 R2 K14 ["getText"]
       36 CALL                             R10 3 1
       37 LOADNIL                          R11
       38 LOADB                            R12 1
       39 NAMECALL                         R7 R0 K15 ["makeText"]
       41 CALL                             R7 5 1
       42 SETTABLEN                        R7 R6 2
       43 CALL                             R3 3 -1
       44 RETURN                           R3 -1

PROTO_16:
        0 JUMPIFNOTEQKS                    R0 K0 [""] ; [+8]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["onRenameEvent"]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0
        9 JUMPIFEQ                         R0 R1 ; [+7]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K2 ["showRenameAllPrompt"]
       14 MOVE                             R3 R0
       15 MOVE                             R4 R1
       16 CALL                             R2 2 0
       17 RETURN                           R0 0

PROTO_17:
        0 JUMPIF                           R1 ; [+7]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["onSetEventValue"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R4 R0 K1 ["Text"]
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R5 R0 K0 ["layout"]
        2 NAMECALL                         R5 R5 K1 ["getNextOrder"]
        4 CALL                             R5 1 1
        5 GETTABLEKS                       R6 R1 K2 ["trackTheme"]
        7 GETTABLEKS                       R6 R6 K3 ["shadedBackgroundColor"]
        9 GETUPVAL                         R7 0
       10 GETTABLEKS                       R7 R7 K4 ["createElement"]
       12 LOADK                            R8 K5 ["Frame"]
       13 DUPTABLE                         R9 K10 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       14 GETIMPORT                        R10 K13 [UDim2.fromOffset]
       16 LOADN                            R11 440
       17 LOADN                            R12 22
       18 CALL                             R10 2 1
       19 SETTABLEKS                       R10 R9 K6 ["Size"]
       21 SETTABLEKS                       R5 R9 K9 ["LayoutOrder"]
       23 NEWTABLE                         R10 0 2
       25 GETUPVAL                         R11 0
       26 GETTABLEKS                       R11 R11 K4 ["createElement"]
       28 GETUPVAL                         R12 1
       29 DUPTABLE                         R13 K21 [{"Size", "Name", "PaddingLeft", "PaddingRight", "OnDeleteEvent", "OnDeleteAllEvents", "UnusedEvents", "OnRenameEvent"}]
       30 GETIMPORT                        R14 K13 [UDim2.fromOffset]
       32 LOADN                            R15 220
       33 LOADN                            R16 22
       34 CALL                             R14 2 1
       35 SETTABLEKS                       R14 R13 K6 ["Size"]
       37 SETTABLEKS                       R2 R13 K14 ["Name"]
       39 GETIMPORT                        R14 K24 [UDim.new]
       41 LOADN                            R15 0
       42 LOADN                            R16 20
       43 CALL                             R14 2 1
       44 SETTABLEKS                       R14 R13 K15 ["PaddingLeft"]
       46 GETIMPORT                        R14 K24 [UDim.new]
       48 LOADN                            R15 0
       49 LOADN                            R16 8
       50 CALL                             R14 2 1
       51 SETTABLEKS                       R14 R13 K16 ["PaddingRight"]
       53 GETTABLEKS                       R14 R0 K25 ["onDeleteEvent"]
       55 SETTABLEKS                       R14 R13 K17 ["OnDeleteEvent"]
       57 GETTABLEKS                       R14 R0 K26 ["showDeleteAllPrompt"]
       59 SETTABLEKS                       R14 R13 K18 ["OnDeleteAllEvents"]
       61 SETTABLEKS                       R4 R13 K19 ["UnusedEvents"]
       63 NEWCLOSURE                       R14 P0
       64 CAPTURE                          VAL R0
       65 SETTABLEKS                       R14 R13 K20 ["OnRenameEvent"]
       67 CALL                             R11 2 1
       68 SETTABLEN                        R11 R10 1
       69 GETUPVAL                         R11 0
       70 GETTABLEKS                       R11 R11 K4 ["createElement"]
       72 LOADK                            R12 K5 ["Frame"]
       73 DUPTABLE                         R13 K29 [{"Size", "BackgroundColor3", "BorderColor3"}]
       74 GETIMPORT                        R14 K13 [UDim2.fromOffset]
       76 LOADN                            R15 220
       77 LOADN                            R16 22
       78 CALL                             R14 2 1
       79 SETTABLEKS                       R14 R13 K6 ["Size"]
       81 SETTABLEKS                       R6 R13 K27 ["BackgroundColor3"]
       83 GETTABLEKS                       R14 R1 K30 ["borderColor"]
       85 SETTABLEKS                       R14 R13 K28 ["BorderColor3"]
       87 DUPTABLE                         R14 K33 [{"Padding", "TextBox"}]
       88 GETUPVAL                         R15 0
       89 GETTABLEKS                       R15 R15 K4 ["createElement"]
       91 LOADK                            R16 K34 ["UIPadding"]
       92 DUPTABLE                         R17 K37 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
       93 GETIMPORT                        R18 K24 [UDim.new]
       95 LOADN                            R19 0
       96 LOADN                            R20 8
       97 CALL                             R18 2 1
       98 SETTABLEKS                       R18 R17 K15 ["PaddingLeft"]
      100 GETIMPORT                        R18 K24 [UDim.new]
      102 LOADN                            R19 0
      103 LOADN                            R20 20
      104 CALL                             R18 2 1
      105 SETTABLEKS                       R18 R17 K16 ["PaddingRight"]
      107 GETIMPORT                        R18 K24 [UDim.new]
      109 LOADN                            R19 0
      110 LOADN                            R20 2
      111 CALL                             R18 2 1
      112 SETTABLEKS                       R18 R17 K35 ["PaddingTop"]
      114 GETIMPORT                        R18 K24 [UDim.new]
      116 LOADN                            R19 0
      117 LOADN                            R20 2
      118 CALL                             R18 2 1
      119 SETTABLEKS                       R18 R17 K36 ["PaddingBottom"]
      121 CALL                             R15 2 1
      122 SETTABLEKS                       R15 R14 K31 ["Padding"]
      124 GETUPVAL                         R15 0
      125 GETTABLEKS                       R15 R15 K4 ["createElement"]
      127 GETUPVAL                         R16 2
      128 DUPTABLE                         R17 K43 [{["Size"], ["TextXAlignment"], ["Text"], ["ClearTextOnFocus"] = False, ["FocusChanged"]}]
      129 GETIMPORT                        R18 K45 [UDim2.fromScale]
      131 LOADN                            R19 1
      132 LOADN                            R20 1
      133 CALL                             R18 2 1
      134 SETTABLEKS                       R18 R17 K6 ["Size"]
      136 GETIMPORT                        R18 K48 [Enum.TextXAlignment.Left]
      138 SETTABLEKS                       R18 R17 K38 ["TextXAlignment"]
      140 SETTABLEKS                       R3 R17 K39 ["Text"]
      142 NEWCLOSURE                       R18 P1
      143 CAPTURE                          VAL R0
      144 CAPTURE                          VAL R2
      145 SETTABLEKS                       R18 R17 K42 ["FocusChanged"]
      147 CALL                             R15 2 1
      148 SETTABLEKS                       R15 R14 K32 ["TextBox"]
      150 CALL                             R11 3 1
      151 SETTABLEN                        R11 R10 2
      152 CALL                             R7 3 -1
      153 RETURN                           R7 -1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createElement"]
        3 LOADK                            R4 K1 ["Frame"]
        4 DUPTABLE                         R5 K6 [{"Size", "BorderColor3", "BackgroundColor3", "LayoutOrder"}]
        5 GETIMPORT                        R6 K9 [UDim2.fromOffset]
        7 LOADN                            R7 440
        8 LOADN                            R8 22
        9 CALL                             R6 2 1
       10 SETTABLEKS                       R6 R5 K2 ["Size"]
       12 GETTABLEKS                       R6 R1 K10 ["borderColor"]
       14 SETTABLEKS                       R6 R5 K3 ["BorderColor3"]
       16 GETTABLEKS                       R6 R1 K11 ["backgroundColor"]
       18 SETTABLEKS                       R6 R5 K4 ["BackgroundColor3"]
       20 GETTABLEKS                       R6 R0 K12 ["layout"]
       22 NAMECALL                         R6 R6 K13 ["getNextOrder"]
       24 CALL                             R6 1 1
       25 SETTABLEKS                       R6 R5 K5 ["LayoutOrder"]
       27 DUPTABLE                         R6 K15 [{"AddEventEntry"}]
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K0 ["createElement"]
       31 GETUPVAL                         R8 1
       32 DUPTABLE                         R9 K19 [{"Size", "PaddingLeft", "PaddingRight", "OnAddEvent"}]
       33 GETIMPORT                        R10 K9 [UDim2.fromOffset]
       35 LOADN                            R11 220
       36 LOADN                            R12 22
       37 CALL                             R10 2 1
       38 SETTABLEKS                       R10 R9 K2 ["Size"]
       40 GETIMPORT                        R10 K22 [UDim.new]
       42 LOADN                            R11 0
       43 LOADN                            R12 20
       44 CALL                             R10 2 1
       45 SETTABLEKS                       R10 R9 K16 ["PaddingLeft"]
       47 GETIMPORT                        R10 K22 [UDim.new]
       49 LOADN                            R11 0
       50 LOADN                            R12 8
       51 CALL                             R10 2 1
       52 SETTABLEKS                       R10 R9 K17 ["PaddingRight"]
       54 GETTABLEKS                       R10 R0 K23 ["onAddEvent"]
       56 SETTABLEKS                       R10 R9 K18 ["OnAddEvent"]
       58 CALL                             R7 2 1
       59 SETTABLEKS                       R7 R6 K14 ["AddEventEntry"]
       61 CALL                             R3 3 -1
       62 RETURN                           R3 -1

PROTO_20:
        0 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        2 LOADB                            R2 0
        3 RETURN                           R2 1
        4 JUMPIFNOTEQKS                    R1 K0 [""] ; [+3]
        6 LOADB                            R2 1
        7 RETURN                           R2 1
        8 JUMPIFLT                         R0 R1 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 RETURN                           R2 1

PROTO_21:
        0 GETTABLEKS                       R3 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R0 K1 ["state"]
        4 GETTABLEKS                       R5 R3 K2 ["Tick"]
        6 GETTABLEKS                       R6 R4 K3 ["CurrentEvents"]
        8 LOADN                            R7 66
        9 JUMPIFNOT                        R6 ; [+48]
       10 GETTABLEKS                       R8 R6 K4 ["Data"]
       12 JUMPIFNOT                        R8 ; [+45]
       13 GETTABLEKS                       R9 R6 K4 ["Data"]
       15 GETTABLE                         R8 R9 R5
       16 JUMPIFNOT                        R8 ; [+41]
       17 GETTABLEKS                       R8 R0 K5 ["getUnusedEvents"]
       19 MOVE                             R9 R5
       20 CALL                             R8 1 1
       21 GETUPVAL                         R9 0
       22 GETTABLEKS                       R9 R9 K6 ["Dictionary"]
       24 GETTABLEKS                       R9 R9 K7 ["keys"]
       26 GETTABLEKS                       R11 R6 K4 ["Data"]
       28 GETTABLE                         R10 R11 R5
       29 CALL                             R9 1 1
       30 GETIMPORT                        R10 K10 [table.sort]
       32 MOVE                             R11 R9
       33 DUPCLOSURE                       R12 K11 [PROTO_20]
       34 CALL                             R10 2 0
       35 GETIMPORT                        R10 K13 [ipairs]
       37 MOVE                             R11 R9
       38 CALL                             R10 1 3
       39 FORGPREP_INEXT                   R10
       40 GETTABLEKS                       R17 R6 K4 ["Data"]
       42 GETTABLE                         R16 R17 R5
       43 GETTABLE                         R15 R16 R14
       44 LOADK                            R17 K14 ["Event_"]
       45 MOVE                             R18 R14
       46 CONCAT                           R16 R17 R18
       47 MOVE                             R19 R1
       48 MOVE                             R20 R14
       49 MOVE                             R21 R15
       50 MOVE                             R22 R8
       51 NAMECALL                         R17 R0 K15 ["addEventRow"]
       53 CALL                             R17 5 1
       54 SETTABLE                         R17 R2 R16
       55 ADDK                             R7 R7 K16 [22]
       56 FORGLOOP                         R10 2 [inext] ; [-17]
       58 RETURN                           R7 1

PROTO_22:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["onDeleteAllEvents"]
        4 GETUPVAL                         R2 1
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["hideDeleteAllPrompt"]
        9 CALL                             R1 0 0
       10 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R3 R0 K0 ["state"]
        2 GETTABLEKS                       R4 R3 K1 ["deleteAllName"]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K2 ["createElement"]
        7 GETUPVAL                         R6 1
        8 DUPTABLE                         R7 K7 [{"Buttons", "PromptText", "OnButtonClicked", "OnClose"}]
        9 NEWTABLE                         R8 0 2
       11 DUPTABLE                         R9 K13 [{["Key"] = False, ["Text"], ["Style"] = "Round"}]
       12 LOADK                            R12 K14 ["Dialog"]
       13 LOADK                            R13 K15 ["No"]
       14 NAMECALL                         R10 R2 K16 ["getText"]
       16 CALL                             R10 3 1
       17 SETTABLEKS                       R10 R9 K10 ["Text"]
       19 DUPTABLE                         R10 K19 [{["Key"] = True, ["Text"], ["Style"] = "RoundPrimary"}]
       20 LOADK                            R13 K14 ["Dialog"]
       21 LOADK                            R14 K20 ["Yes"]
       22 NAMECALL                         R11 R2 K16 ["getText"]
       24 CALL                             R11 3 1
       25 SETTABLEKS                       R11 R10 K10 ["Text"]
       27 SETLIST                          R8 R9 2 [1]
       29 SETTABLEKS                       R8 R7 K3 ["Buttons"]
       31 LOADK                            R10 K14 ["Dialog"]
       32 LOADK                            R11 K21 ["DeleteAllPrompt_Migrated"]
       33 DUPTABLE                         R12 K23 [{"name"}]
       34 SETTABLEKS                       R4 R12 K22 ["name"]
       36 NAMECALL                         R8 R2 K16 ["getText"]
       38 CALL                             R8 4 1
       39 SETTABLEKS                       R8 R7 K4 ["PromptText"]
       41 NEWCLOSURE                       R8 P0
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R4
       44 SETTABLEKS                       R8 R7 K5 ["OnButtonClicked"]
       46 GETTABLEKS                       R8 R0 K24 ["hideDeleteAllPrompt"]
       48 SETTABLEKS                       R8 R7 K6 ["OnClose"]
       50 CALL                             R5 2 -1
       51 RETURN                           R5 -1

PROTO_24:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["onRenameAllEvents"]
        4 GETUPVAL                         R2 1
        5 GETUPVAL                         R3 2
        6 CALL                             R1 2 0
        7 JUMP                             ; [+6]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["onRenameEvent"]
       11 GETUPVAL                         R2 1
       12 GETUPVAL                         R3 2
       13 CALL                             R1 2 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K2 ["hideRenameAllPrompt"]
       17 CALL                             R1 0 0
       18 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R3 R0 K0 ["state"]
        2 GETTABLEKS                       R4 R3 K1 ["renameAllNames"]
        4 GETTABLEKS                       R4 R4 K2 ["Name"]
        6 GETTABLEKS                       R5 R3 K1 ["renameAllNames"]
        8 GETTABLEKS                       R5 R5 K3 ["NewName"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K4 ["createElement"]
       13 GETUPVAL                         R7 1
       14 DUPTABLE                         R8 K9 [{"Buttons", "PromptText", "OnButtonClicked", "OnClose"}]
       15 NEWTABLE                         R9 0 2
       17 DUPTABLE                         R10 K15 [{["Key"] = False, ["Text"], ["Style"] = "Round"}]
       18 LOADK                            R13 K16 ["Dialog"]
       19 LOADK                            R14 K17 ["ChangeThis"]
       20 NAMECALL                         R11 R2 K18 ["getText"]
       22 CALL                             R11 3 1
       23 SETTABLEKS                       R11 R10 K12 ["Text"]
       25 DUPTABLE                         R11 K20 [{["Key"] = True, ["Text"], ["Style"] = "Round"}]
       26 LOADK                            R14 K16 ["Dialog"]
       27 LOADK                            R15 K21 ["ChangeAll"]
       28 NAMECALL                         R12 R2 K18 ["getText"]
       30 CALL                             R12 3 1
       31 SETTABLEKS                       R12 R11 K12 ["Text"]
       33 SETLIST                          R9 R10 2 [1]
       35 SETTABLEKS                       R9 R8 K5 ["Buttons"]
       37 LOADK                            R11 K16 ["Dialog"]
       38 LOADK                            R12 K22 ["RenameAllPrompt_Migrated"]
       39 DUPTABLE                         R13 K25 [{"name", "newName"}]
       40 SETTABLEKS                       R4 R13 K23 ["name"]
       42 SETTABLEKS                       R5 R13 K24 ["newName"]
       44 NAMECALL                         R9 R2 K18 ["getText"]
       46 CALL                             R9 4 1
       47 SETTABLEKS                       R9 R8 K6 ["PromptText"]
       49 NEWCLOSURE                       R9 P0
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R5
       53 SETTABLEKS                       R9 R8 K7 ["OnButtonClicked"]
       55 GETTABLEKS                       R9 R0 K26 ["hideRenameAllPrompt"]
       57 SETTABLEKS                       R9 R8 K8 ["OnClose"]
       59 CALL                             R6 2 -1
       60 RETURN                           R6 -1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["new"]
       11 CALL                             R3 0 1
       12 SETTABLEKS                       R3 R0 K4 ["layout"]
       14 GETTABLEKS                       R3 R0 K0 ["props"]
       16 GETTABLEKS                       R4 R0 K5 ["state"]
       18 GETTABLEKS                       R5 R1 K6 ["dialogTheme"]
       20 GETTABLEKS                       R7 R4 K7 ["deleteAllName"]
       22 JUMPIFNOTEQKNIL                  R7 ; [+2]
       24 LOADB                            R6 0 +1
       25 LOADB                            R6 1
       26 GETTABLEKS                       R8 R4 K8 ["renameAllNames"]
       28 JUMPIFNOTEQKNIL                  R8 ; [+2]
       30 LOADB                            R7 0 +1
       31 LOADB                            R7 1
       32 NEWTABLE                         R8 0 2
       34 DUPTABLE                         R9 K14 [{["Key"] = False, ["Text"], ["Style"] = "Round"}]
       35 LOADK                            R12 K15 ["Dialog"]
       36 LOADK                            R13 K16 ["Cancel"]
       37 NAMECALL                         R10 R2 K17 ["getText"]
       39 CALL                             R10 3 1
       40 SETTABLEKS                       R10 R9 K11 ["Text"]
       42 DUPTABLE                         R10 K20 [{["Key"] = True, ["Text"], ["Style"] = "RoundPrimary"}]
       43 LOADK                            R13 K15 ["Dialog"]
       44 LOADK                            R14 K21 ["Save"]
       45 NAMECALL                         R11 R2 K17 ["getText"]
       47 CALL                             R11 3 1
       48 SETTABLEKS                       R11 R10 K11 ["Text"]
       50 SETLIST                          R8 R9 2 [1]
       52 DUPTABLE                         R9 K23 [{"Layout"}]
       53 GETUPVAL                         R10 1
       54 GETTABLEKS                       R10 R10 K24 ["createElement"]
       56 LOADK                            R11 K25 ["UITableLayout"]
       57 DUPTABLE                         R12 K28 [{["SortOrder"], ["FillEmptySpaceColumns"] = True}]
       58 GETIMPORT                        R13 K31 [Enum.SortOrder.LayoutOrder]
       60 SETTABLEKS                       R13 R12 K26 ["SortOrder"]
       62 CALL                             R10 2 1
       63 SETTABLEKS                       R10 R9 K22 ["Layout"]
       65 MOVE                             R12 R1
       66 MOVE                             R13 R2
       67 NAMECALL                         R10 R0 K32 ["addTitleRow"]
       69 CALL                             R10 3 1
       70 SETTABLEKS                       R10 R9 K33 ["TitleRow"]
       72 MOVE                             R12 R1
       73 MOVE                             R13 R9
       74 NAMECALL                         R10 R0 K34 ["renderEvents"]
       76 CALL                             R10 3 1
       77 MOVE                             R13 R1
       78 MOVE                             R14 R2
       79 NAMECALL                         R11 R0 K35 ["addNewEventRow"]
       81 CALL                             R11 3 1
       82 SETTABLEKS                       R11 R9 K36 ["AddNew"]
       84 JUMPIFNOT                        R6 ; [+8]
       85 MOVE                             R13 R1
       86 MOVE                             R14 R2
       87 NAMECALL                         R11 R0 K37 ["renderDeleteAllPrompt"]
       89 CALL                             R11 3 1
       90 SETTABLEKS                       R11 R9 K38 ["DeleteAllPrompt"]
       92 JUMP                             ; [+8]
       93 JUMPIFNOT                        R7 ; [+7]
       94 MOVE                             R13 R1
       95 MOVE                             R14 R2
       96 NAMECALL                         R11 R0 K39 ["renderRenameAllPrompt"]
       98 CALL                             R11 3 1
       99 SETTABLEKS                       R11 R9 K40 ["RenameAllPrompt"]
      101 GETIMPORT                        R11 K42 [Vector2.new]
      103 LOADN                            R12 460
      104 FASTCALL2K                       MATH_MAX R10 K43 ; [+5]
      106 MOVE                             R15 R10
      107 LOADK                            R16 K43 [110]
      108 GETIMPORT                        R14 K46 [math.max]
      110 CALL                             R14 2 1
      111 GETUPVAL                         R15 2
      112 ADD                              R13 R14 R15
      113 CALL                             R11 2 1
      114 GETUPVAL                         R12 1
      115 GETTABLEKS                       R12 R12 K24 ["createElement"]
      117 LOADK                            R13 K47 ["ScrollingFrame"]
      118 DUPTABLE                         R14 K55 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["Size"], ["ScrollBarThickness"] = 8, ["CanvasSize"]}]
      119 GETTABLEKS                       R15 R1 K56 ["backgroundColor"]
      121 SETTABLEKS                       R15 R14 K50 ["BackgroundColor3"]
      123 GETIMPORT                        R15 K58 [UDim2.new]
      125 LOADN                            R16 1
      126 LOADN                            R17 0
      127 LOADN                            R18 1
      128 LOADN                            R19 -10
      129 CALL                             R15 4 1
      130 SETTABLEKS                       R15 R14 K51 ["Size"]
      132 GETIMPORT                        R15 K60 [UDim2.fromOffset]
      134 LOADN                            R16 0
      135 MOVE                             R17 R10
      136 CALL                             R15 2 1
      137 SETTABLEKS                       R15 R14 K54 ["CanvasSize"]
      139 MOVE                             R15 R9
      140 CALL                             R12 3 1
      141 GETUPVAL                         R13 3
      142 JUMPIFNOT                        R13 ; [+75]
      143 GETUPVAL                         R13 4
      144 GETTABLEKS                       R13 R13 K61 ["join"]
      146 GETTABLEKS                       R14 R3 K62 ["Plugin"]
      148 NAMECALL                         R14 R14 K63 ["get"]
      150 CALL                             R14 1 1
      151 NAMECALL                         R14 R14 K64 ["GetUri"]
      153 CALL                             R14 1 1
      154 DUPTABLE                         R15 K69 [{["Category"] = "Widget", ["ItemId"] = "Dialog/EditEvents"}]
      155 CALL                             R13 2 1
      156 GETUPVAL                         R14 5
      157 MOVE                             R15 R13
      158 MOVE                             R16 R8
      159 GETTABLEKS                       R17 R0 K70 ["onButtonClicked"]
      161 CALL                             R14 3 1
      162 GETUPVAL                         R15 1
      163 GETTABLEKS                       R15 R15 K24 ["createElement"]
      165 GETUPVAL                         R16 6
      166 DUPTABLE                         R17 K88 [{["primaryAction"], ["secondaryAction"], ["tertiaryAction"], ["uri"], ["type"] = "Default", ["description"] = , ["image"] = , ["showIndeterminateProgressIndicator"] = , ["title"] = , ["windowTitle"], ["modal"] = False, ["resizable"] = True, ["minSize"], ["width"], ["escapeAction"]}]
      167 GETTABLEKS                       R18 R14 K71 ["primaryAction"]
      169 SETTABLEKS                       R18 R17 K71 ["primaryAction"]
      171 GETTABLEKS                       R18 R14 K72 ["secondaryAction"]
      173 SETTABLEKS                       R18 R17 K72 ["secondaryAction"]
      175 GETTABLEKS                       R18 R14 K73 ["tertiaryAction"]
      177 SETTABLEKS                       R18 R17 K73 ["tertiaryAction"]
      179 SETTABLEKS                       R13 R17 K74 ["uri"]
      181 LOADK                            R20 K89 ["Title"]
      182 LOADK                            R21 K90 ["EditEvents"]
      183 NAMECALL                         R18 R2 K17 ["getText"]
      185 CALL                             R18 3 1
      186 SETTABLEKS                       R18 R17 K82 ["windowTitle"]
      188 GETUPVAL                         R18 7
      189 GETUPVAL                         R19 8
      190 CALL                             R18 1 1
      191 SETTABLEKS                       R18 R17 K85 ["minSize"]
      193 GETTABLEKS                       R19 R11 K92 ["X"]
      195 ADDK                             R18 R19 K91 [40]
      196 SETTABLEKS                       R18 R17 K86 ["width"]
      198 DUPTABLE                         R18 K94 [{"uri", "onClose"}]
      199 GETUPVAL                         R19 4
      200 GETTABLEKS                       R19 R19 K95 ["child"]
      202 MOVE                             R20 R13
      203 LOADK                            R21 K96 ["Escape"]
      204 CALL                             R19 2 1
      205 SETTABLEKS                       R19 R18 K74 ["uri"]
      207 GETTABLEKS                       R19 R3 K97 ["OnClose"]
      209 SETTABLEKS                       R19 R18 K93 ["onClose"]
      211 SETTABLEKS                       R18 R17 K87 ["escapeAction"]
      213 DUPTABLE                         R18 K99 [{"Container"}]
      214 SETTABLEKS                       R12 R18 K98 ["Container"]
      216 CALL                             R15 3 -1
      217 RETURN                           R15 -1
      218 GETUPVAL                         R13 1
      219 GETTABLEKS                       R13 R13 K24 ["createElement"]
      221 GETUPVAL                         R14 9
      222 DUPTABLE                         R15 K110 [{["Size"], ["MinContentSize"], ["TextSize"], ["Resizable"] = True, ["Buttons"], ["OnButtonPressed"], ["OnClose"], ["BorderPadding"] = 10, ["ButtonPadding"], ["ButtonHeight"], ["ButtonWidth"], ["Title"]}]
      223 SETTABLEKS                       R11 R15 K51 ["Size"]
      225 SETTABLEKS                       R11 R15 K100 ["MinContentSize"]
      227 GETTABLEKS                       R16 R5 K111 ["textSize"]
      229 SETTABLEKS                       R16 R15 K101 ["TextSize"]
      231 SETTABLEKS                       R8 R15 K103 ["Buttons"]
      233 GETTABLEKS                       R16 R0 K70 ["onButtonClicked"]
      235 SETTABLEKS                       R16 R15 K104 ["OnButtonPressed"]
      237 GETTABLEKS                       R16 R3 K97 ["OnClose"]
      239 SETTABLEKS                       R16 R15 K97 ["OnClose"]
      241 GETUPVAL                         R16 10
      242 GETTABLEKS                       R16 R16 K112 ["PROMPT_BUTTON_PADDING"]
      244 SETTABLEKS                       R16 R15 K107 ["ButtonPadding"]
      246 GETUPVAL                         R16 10
      247 GETTABLEKS                       R16 R16 K113 ["PROMPT_BUTTON_SIZE"]
      249 GETTABLEKS                       R16 R16 K114 ["Y"]
      251 SETTABLEKS                       R16 R15 K108 ["ButtonHeight"]
      253 GETUPVAL                         R16 10
      254 GETTABLEKS                       R16 R16 K113 ["PROMPT_BUTTON_SIZE"]
      256 GETTABLEKS                       R16 R16 K92 ["X"]
      258 SETTABLEKS                       R16 R15 K109 ["ButtonWidth"]
      260 LOADK                            R18 K89 ["Title"]
      261 LOADK                            R19 K90 ["EditEvents"]
      262 NAMECALL                         R16 R2 K17 ["getText"]
      264 CALL                             R16 3 1
      265 SETTABLEKS                       R16 R15 K89 ["Title"]
      267 DUPTABLE                         R16 K99 [{"Container"}]
      268 SETTABLEKS                       R12 R16 K98 ["Container"]
      270 CALL                             R13 3 -1
      271 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R3 R1 K10 ["PROMPT_BUTTON_SIZE"]
       18 GETTABLEKS                       R3 R3 K11 ["Y"]
       20 ADDK                             R2 R3 K9 [30]
       21 GETIMPORT                        R3 K14 [Vector2.new]
       23 LOADN                            R4 460
       24 LOADN                            R6 110
       25 ADD                              R5 R6 R2
       26 CALL                             R3 2 1
       27 GETIMPORT                        R4 K5 [require]
       29 GETTABLEKS                       R5 R0 K15 ["Packages"]
       31 GETTABLEKS                       R5 R5 K16 ["Roact"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K15 ["Packages"]
       38 GETTABLEKS                       R6 R6 K17 ["Cryo"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K6 ["Src"]
       45 GETTABLEKS                       R7 R7 K7 ["Util"]
       47 GETTABLEKS                       R7 R7 K18 ["LayoutOrderIterator"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K6 ["Src"]
       54 GETTABLEKS                       R8 R8 K7 ["Util"]
       56 GETTABLEKS                       R8 R8 K19 ["AnimationData"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K5 [require]
       61 GETTABLEKS                       R9 R0 K6 ["Src"]
       63 GETTABLEKS                       R9 R9 K7 ["Util"]
       65 GETTABLEKS                       R9 R9 K20 ["deepCopy"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K5 [require]
       70 GETTABLEKS                       R10 R0 K15 ["Packages"]
       72 GETTABLEKS                       R10 R10 K21 ["Framework"]
       74 CALL                             R9 1 1
       75 GETTABLEKS                       R10 R9 K22 ["UI"]
       77 GETTABLEKS                       R11 R10 K23 ["StyledDialog"]
       79 GETIMPORT                        R12 K5 [require]
       81 GETTABLEKS                       R13 R0 K15 ["Packages"]
       83 GETTABLEKS                       R13 R13 K24 ["StudioFoundation"]
       85 CALL                             R12 1 1
       86 GETTABLEKS                       R13 R12 K25 ["Components"]
       88 GETTABLEKS                       R13 R13 K26 ["Dialog"]
       90 GETTABLEKS                       R14 R12 K25 ["Components"]
       92 GETTABLEKS                       R14 R14 K27 ["getResizableDialogWindowSize"]
       94 GETTABLEKS                       R15 R12 K7 ["Util"]
       96 GETTABLEKS                       R15 R15 K28 ["StudioUri"]
       98 GETIMPORT                        R16 K5 [require]
      100 GETTABLEKS                       R17 R0 K6 ["Src"]
      102 GETTABLEKS                       R17 R17 K7 ["Util"]
      104 GETTABLEKS                       R17 R17 K29 ["getFoundationDialogActions"]
      106 CALL                             R16 1 1
      107 GETIMPORT                        R17 K5 [require]
      109 GETTABLEKS                       R18 R0 K6 ["Src"]
      111 GETTABLEKS                       R18 R18 K30 ["Flags"]
      113 GETTABLEKS                       R18 R18 K31 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
      115 CALL                             R17 1 1
      116 CALL                             R17 0 1
      117 GETTABLEKS                       R18 R9 K32 ["ContextServices"]
      119 GETTABLEKS                       R19 R18 K33 ["withContext"]
      121 GETIMPORT                        R20 K5 [require]
      123 GETTABLEKS                       R21 R0 K6 ["Src"]
      125 GETTABLEKS                       R21 R21 K25 ["Components"]
      127 GETTABLEKS                       R21 R21 K34 ["TextBox"]
      129 CALL                             R20 1 1
      130 GETIMPORT                        R21 K5 [require]
      132 GETTABLEKS                       R22 R0 K6 ["Src"]
      134 GETTABLEKS                       R22 R22 K25 ["Components"]
      136 GETTABLEKS                       R22 R22 K35 ["EditEventsDialog"]
      138 GETTABLEKS                       R22 R22 K36 ["EventNameEntry"]
      140 CALL                             R21 1 1
      141 GETIMPORT                        R22 K5 [require]
      143 GETTABLEKS                       R23 R0 K6 ["Src"]
      145 GETTABLEKS                       R23 R23 K25 ["Components"]
      147 GETTABLEKS                       R23 R23 K35 ["EditEventsDialog"]
      149 GETTABLEKS                       R23 R23 K37 ["AddEventEntry"]
      151 CALL                             R22 1 1
      152 GETIMPORT                        R23 K5 [require]
      154 GETTABLEKS                       R24 R0 K6 ["Src"]
      156 GETTABLEKS                       R24 R24 K25 ["Components"]
      158 GETTABLEKS                       R24 R24 K35 ["EditEventsDialog"]
      160 GETTABLEKS                       R24 R24 K38 ["FocusedPrompt"]
      162 CALL                             R23 1 1
      163 GETTABLEKS                       R24 R4 K39 ["PureComponent"]
      165 LOADK                            R26 K35 ["EditEventsDialog"]
      166 NAMECALL                         R24 R24 K40 ["extend"]
      168 CALL                             R24 2 1
      169 DUPCLOSURE                       R25 K41 [PROTO_12]
      170 CAPTURE                          VAL R8
      171 CAPTURE                          VAL R7
      172 CAPTURE                          VAL R4
      173 CAPTURE                          VAL R5
      174 SETTABLEKS                       R25 R24 K42 ["init"]
      176 DUPCLOSURE                       R25 K43 [PROTO_13]
      177 SETTABLEKS                       R25 R24 K44 ["didMount"]
      179 DUPCLOSURE                       R25 K45 [PROTO_14]
      180 CAPTURE                          VAL R4
      181 SETTABLEKS                       R25 R24 K46 ["makeText"]
      183 DUPCLOSURE                       R25 K47 [PROTO_15]
      184 CAPTURE                          VAL R4
      185 SETTABLEKS                       R25 R24 K48 ["addTitleRow"]
      187 DUPCLOSURE                       R25 K49 [PROTO_18]
      188 CAPTURE                          VAL R4
      189 CAPTURE                          VAL R21
      190 CAPTURE                          VAL R20
      191 SETTABLEKS                       R25 R24 K50 ["addEventRow"]
      193 DUPCLOSURE                       R25 K51 [PROTO_19]
      194 CAPTURE                          VAL R4
      195 CAPTURE                          VAL R22
      196 SETTABLEKS                       R25 R24 K52 ["addNewEventRow"]
      198 DUPCLOSURE                       R25 K53 [PROTO_21]
      199 CAPTURE                          VAL R5
      200 SETTABLEKS                       R25 R24 K54 ["renderEvents"]
      202 DUPCLOSURE                       R25 K55 [PROTO_23]
      203 CAPTURE                          VAL R4
      204 CAPTURE                          VAL R23
      205 SETTABLEKS                       R25 R24 K56 ["renderDeleteAllPrompt"]
      207 DUPCLOSURE                       R25 K57 [PROTO_25]
      208 CAPTURE                          VAL R4
      209 CAPTURE                          VAL R23
      210 SETTABLEKS                       R25 R24 K58 ["renderRenameAllPrompt"]
      212 DUPCLOSURE                       R25 K59 [PROTO_26]
      213 CAPTURE                          VAL R6
      214 CAPTURE                          VAL R4
      215 CAPTURE                          VAL R2
      216 CAPTURE                          VAL R17
      217 CAPTURE                          VAL R15
      218 CAPTURE                          VAL R16
      219 CAPTURE                          VAL R13
      220 CAPTURE                          VAL R14
      221 CAPTURE                          VAL R3
      222 CAPTURE                          VAL R11
      223 CAPTURE                          VAL R1
      224 SETTABLEKS                       R25 R24 K60 ["render"]
      226 MOVE                             R25 R19
      227 DUPTABLE                         R26 K65 [{"Stylizer", "Localization", "Mouse", "Plugin"}]
      228 GETTABLEKS                       R27 R18 K61 ["Stylizer"]
      230 SETTABLEKS                       R27 R26 K61 ["Stylizer"]
      232 GETTABLEKS                       R27 R18 K62 ["Localization"]
      234 SETTABLEKS                       R27 R26 K62 ["Localization"]
      236 GETTABLEKS                       R27 R18 K63 ["Mouse"]
      238 SETTABLEKS                       R27 R26 K63 ["Mouse"]
      240 GETTABLEKS                       R27 R18 K64 ["Plugin"]
      242 SETTABLEKS                       R27 R26 K64 ["Plugin"]
      244 CALL                             R25 1 1
      245 MOVE                             R26 R24
      246 CALL                             R25 1 1
      247 MOVE                             R24 R25
      248 RETURN                           R24 1
