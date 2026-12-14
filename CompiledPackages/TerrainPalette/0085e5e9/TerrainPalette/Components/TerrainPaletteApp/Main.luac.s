PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["name"]
        2 RETURN                           R1 1

PROTO_1:
        0 GETTABLEN                        R1 R0 1
        1 GETTABLEN                        R2 R0 2
        2 GETIMPORT                        R3 K2 [UDim2.new]
        4 LOADN                            R4 0
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K3 ["getRenderedWidth"]
        8 MOVE                             R6 R1
        9 MOVE                             R7 R2
       10 CALL                             R5 2 1
       11 LOADN                            R6 1
       12 LOADN                            R7 0
       13 CALL                             R3 4 -1
       14 RETURN                           R3 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onEvent"]
        3 JUMPIFEQKNIL                     R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["onEvent"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 LOADNIL                          R2
        8 FORGPREP                         R0
        9 GETTABLEKS                       R5 R4 K0 ["slotIndex"]
       11 GETUPVAL                         R6 0
       12 JUMPIFNOTEQ                      R5 R6 ; [+2]
       14 RETURN                           R4 1
       15 FORGLOOP                         R0 2 ; [-7]
       17 LOADNIL                          R0
       18 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 LOADK                            R5 K0 ["Plugin"]
        5 LOADK                            R6 K1 ["SlotLabel"]
        6 NAMECALL                         R3 R3 K2 ["getText"]
        8 CALL                             R3 3 -1
        9 CALL                             R0 -1 1
       10 GETUPVAL                         R2 4
       11 CALL                             R2 0 1
       12 JUMPIFNOT                        R2 ; [+7]
       13 GETUPVAL                         R1 5
       14 MOVE                             R2 R0
       15 GETUPVAL                         R3 6
       16 GETUPVAL                         R4 7
       17 GETUPVAL                         R5 8
       18 CALL                             R1 4 1
       19 RETURN                           R1 1
       20 MOVE                             R1 R0
       21 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 DUPTABLE                         R1 K5 [{[1] = "catalogSnapshot", ["catalogSize"], ["variantSlotCount"], ["hasCapacity"]}]
        5 GETUPVAL                         R2 2
        6 SETTABLEKS                       R2 R1 K2 ["catalogSize"]
        8 GETUPVAL                         R2 3
        9 SETTABLEKS                       R2 R1 K3 ["variantSlotCount"]
       11 GETUPVAL                         R2 4
       12 SETTABLEKS                       R2 R1 K4 ["hasCapacity"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSelectionChanged"]
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["onSelectionChanged"]
        8 GETUPVAL                         R1 1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+16]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["record"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 GETUPVAL                         R3 2
        9 JUMPIFNOTEQKNIL                  R3 ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 FASTCALL1                        ASSERT R2 ; [+2]
       14 GETIMPORT                        R1 K2 [assert]
       16 CALL                             R1 1 0
       17 GETUPVAL                         R1 2
       18 CALL                             R1 0 0
       19 GETUPVAL                         R1 3
       20 MOVE                             R2 R0
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectionRequest"]
        3 JUMPIFEQKNIL                     R0 ; [+8]
        5 GETTABLEKS                       R1 R0 K1 ["id"]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["current"]
       10 JUMPIFNOTEQ                      R1 R2 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K3 ["refreshEntries"]
       16 CALL                             R1 0 1
       17 MOVE                             R2 R1
       18 LOADNIL                          R3
       19 LOADNIL                          R4
       20 FORGPREP                         R2
       21 GETTABLEKS                       R7 R6 K4 ["slotIndex"]
       23 GETTABLEKS                       R8 R0 K4 ["slotIndex"]
       25 JUMPIFNOTEQ                      R7 R8 ; [+29]
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R8 R0 K1 ["id"]
       30 SETTABLEKS                       R8 R7 K2 ["current"]
       32 GETUPVAL                         R7 3
       33 LOADK                            R8 K5 [""]
       34 CALL                             R7 1 0
       35 GETUPVAL                         R7 4
       36 GETTABLEKS                       R8 R0 K4 ["slotIndex"]
       38 CALL                             R7 1 0
       39 GETUPVAL                         R7 5
       40 GETTABLEKS                       R8 R0 K4 ["slotIndex"]
       42 CALL                             R7 1 0
       43 GETUPVAL                         R7 6
       44 DUPTABLE                         R8 K11 [{["kind"] = "selectionRequestApplied", ["requestId"], ["slotIndex"], ["outcome"] = "accepted"}]
       45 GETTABLEKS                       R9 R0 K1 ["id"]
       47 SETTABLEKS                       R9 R8 K8 ["requestId"]
       49 GETTABLEKS                       R9 R0 K4 ["slotIndex"]
       51 SETTABLEKS                       R9 R8 K4 ["slotIndex"]
       53 CALL                             R7 1 0
       54 RETURN                           R0 0
       55 FORGLOOP                         R2 2 ; [-35]
       57 GETUPVAL                         R2 1
       58 GETTABLEKS                       R3 R0 K1 ["id"]
       60 SETTABLEKS                       R3 R2 K2 ["current"]
       62 GETUPVAL                         R2 6
       63 DUPTABLE                         R3 K13 [{["kind"] = "selectionRequestApplied", ["requestId"], ["slotIndex"], ["outcome"] = "slotMissing"}]
       64 GETTABLEKS                       R4 R0 K1 ["id"]
       66 SETTABLEKS                       R4 R3 K8 ["requestId"]
       68 GETTABLEKS                       R4 R0 K4 ["slotIndex"]
       70 SETTABLEKS                       R4 R3 K4 ["slotIndex"]
       72 CALL                             R2 1 0
       73 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R1 R0 ; [+5]
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 CALL                             R1 1 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 2
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 3
       11 CALL                             R1 0 1
       12 JUMPIFNOT                        R1 ; [+6]
       13 GETUPVAL                         R1 4
       14 JUMPIFNOTEQKS                    R1 K0 ["recentlyUsed"] ; [+4]
       16 GETUPVAL                         R1 5
       17 MOVE                             R2 R0
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["updateEntry"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["commitEntryUpdate"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["addSlot"]
        3 DUPTABLE                         R1 K5 [{["color"], ["material"], ["name"] = "NewTerrainSlot"}]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K6 ["getColor"]
        7 GETUPVAL                         R3 2
        8 CALL                             R2 1 1
        9 SETTABLEKS                       R2 R1 K1 ["color"]
       11 GETUPVAL                         R2 2
       12 SETTABLEKS                       R2 R1 K2 ["material"]
       14 CALL                             R0 1 1
       15 JUMPIFNOTEQKNIL                  R0 ; [+2]
       17 RETURN                           R0 0
       18 GETUPVAL                         R1 3
       19 LOADK                            R2 K7 [""]
       20 CALL                             R1 1 0
       21 GETUPVAL                         R1 4
       22 MOVE                             R2 R0
       23 CALL                             R1 1 0
       24 GETUPVAL                         R1 5
       25 MOVE                             R2 R0
       26 CALL                             R1 1 0
       27 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["duplicateSlot"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 1
        9 LOADK                            R3 K1 [""]
       10 CALL                             R2 1 0
       11 GETUPVAL                         R2 2
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 3
       15 MOVE                             R3 R1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 0
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["slotIndex"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+5]
        8 GETUPVAL                         R6 1
        9 MOVE                             R7 R5
       10 CALL                             R6 1 0
       11 RETURN                           R0 0
       12 FORGLOOP                         R1 2 ; [-9]
       14 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["deleteSlot"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+6]
        6 GETUPVAL                         R1 1
        7 LOADNIL                          R2
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 2
       10 LOADNIL                          R2
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isDefaultSlotIndex"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 0
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+17]
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R6 R5 K0 ["slotIndex"]
        9 JUMPIFNOTEQ                      R6 R0 ; [+7]
       11 GETUPVAL                         R6 2
       12 DUPTABLE                         R7 K6 [{["kind"] = "deletePrompt", ["outcome"] = "cancelled", ["entry"]}]
       13 SETTABLEKS                       R5 R7 K5 ["entry"]
       15 CALL                             R6 1 0
       16 JUMP                             ; [+2]
       17 FORGLOOP                         R1 2 ; [-11]
       19 GETUPVAL                         R1 3
       20 LOADNIL                          R2
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETTABLEKS                       R6 R5 K0 ["slotIndex"]
       10 JUMPIFNOTEQ                      R6 R0 ; [+7]
       12 GETUPVAL                         R6 2
       13 DUPTABLE                         R7 K6 [{["kind"] = "deletePrompt", ["outcome"] = "confirmed", ["entry"]}]
       14 SETTABLEKS                       R5 R7 K5 ["entry"]
       16 CALL                             R6 1 0
       17 JUMP                             ; [+2]
       18 FORGLOOP                         R1 2 ; [-11]
       20 GETUPVAL                         R1 3
       21 LOADNIL                          R2
       22 CALL                             R1 1 0
       23 GETUPVAL                         R1 4
       24 MOVE                             R2 R0
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+19]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["preferences"]
        6 JUMPIFNOTEQKNIL                  R3 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 FASTCALL1                        ASSERT R2 ; [+2]
       11 GETIMPORT                        R1 K2 [assert]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K0 ["preferences"]
       17 GETTABLEKS                       R1 R1 K3 ["setViewType"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0
       22 GETUPVAL                         R3 2
       23 JUMPIFNOTEQKNIL                  R3 ; [+2]
       25 LOADB                            R2 0 +1
       26 LOADB                            R2 1
       27 FASTCALL1                        ASSERT R2 ; [+2]
       28 GETIMPORT                        R1 K2 [assert]
       30 CALL                             R1 1 0
       31 GETUPVAL                         R1 2
       32 MOVE                             R2 R0
       33 CALL                             R1 1 0
       34 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["preferences"]
        3 JUMPIFNOTEQKNIL                  R3 ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 FASTCALL1                        ASSERT R2 ; [+2]
        8 GETIMPORT                        R1 K2 [assert]
       10 CALL                             R1 1 0
       11 JUMPIFNOTEQKS                    R0 K3 ["recentlyUsed"] ; [+12]
       13 GETUPVAL                         R3 1
       14 JUMPIFNOTEQKNIL                  R3 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 FASTCALL1                        ASSERT R2 ; [+2]
       19 GETIMPORT                        R1 K2 [assert]
       21 CALL                             R1 1 0
       22 GETUPVAL                         R1 1
       23 CALL                             R1 0 0
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K0 ["preferences"]
       27 GETTABLEKS                       R1 R1 K4 ["setSortType"]
       29 MOVE                             R2 R0
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Pressed"]
        3 JUMPIFEQ                         R0 R1 ; [+6]
        5 GETUPVAL                         R1 1
        6 LOADB                            R2 0
        7 SETTABLEKS                       R2 R1 K1 ["current"]
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 2
       11 NAMECALL                         R1 R1 K2 ["get"]
       13 CALL                             R1 1 1
       14 LOADK                            R4 K3 ["PluginGui"]
       15 NAMECALL                         R2 R1 K4 ["IsA"]
       17 CALL                             R2 2 1
       18 JUMPIF                           R2 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R2 3
       21 NAMECALL                         R3 R1 K5 ["GetRelativeMousePosition"]
       23 CALL                             R3 1 1
       24 GETTABLEKS                       R3 R3 K6 ["X"]
       26 SETTABLEKS                       R3 R2 K1 ["current"]
       28 GETUPVAL                         R2 4
       29 GETUPVAL                         R3 5
       30 GETTABLEKS                       R3 R3 K7 ["getRenderedWidth"]
       32 GETUPVAL                         R4 6
       33 NAMECALL                         R4 R4 K8 ["getValue"]
       35 CALL                             R4 1 1
       36 GETUPVAL                         R5 7
       37 NAMECALL                         R5 R5 K8 ["getValue"]
       39 CALL                             R5 1 -1
       40 CALL                             R3 -1 1
       41 SETTABLEKS                       R3 R2 K1 ["current"]
       43 GETUPVAL                         R2 1
       44 LOADB                            R3 1
       45 SETTABLEKS                       R3 R2 K1 ["current"]
       47 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 NAMECALL                         R0 R0 K1 ["get"]
        8 CALL                             R0 1 1
        9 LOADK                            R3 K2 ["PluginGui"]
       10 NAMECALL                         R1 R0 K3 ["IsA"]
       12 CALL                             R1 2 1
       13 JUMPIF                           R1 ; [+5]
       14 GETUPVAL                         R1 0
       15 LOADB                            R2 0
       16 SETTABLEKS                       R2 R1 K0 ["current"]
       18 RETURN                           R0 0
       19 NAMECALL                         R2 R0 K4 ["GetRelativeMousePosition"]
       21 CALL                             R2 1 1
       22 GETTABLEKS                       R2 R2 K5 ["X"]
       24 GETUPVAL                         R3 2
       25 GETTABLEKS                       R3 R3 K0 ["current"]
       27 SUB                              R1 R2 R3
       28 GETUPVAL                         R2 3
       29 GETTABLEKS                       R2 R2 K6 ["getResizeBounds"]
       31 GETUPVAL                         R3 4
       32 NAMECALL                         R3 R3 K7 ["getValue"]
       34 CALL                             R3 1 -1
       35 CALL                             R2 -1 2
       36 GETUPVAL                         R4 5
       37 GETUPVAL                         R7 6
       38 GETTABLEKS                       R7 R7 K0 ["current"]
       40 SUB                              R6 R7 R1
       41 FASTCALL3                        MATH_CLAMP R6 R2 R3
       43 MOVE                             R7 R2
       44 MOVE                             R8 R3
       45 GETIMPORT                        R5 K10 [math.clamp]
       47 CALL                             R5 3 1
       48 CALL                             R4 1 0
       49 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["Focus"]
       10 GETTABLEKS                       R2 R2 K3 ["use"]
       12 CALL                             R2 0 1
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K4 ["useState"]
       16 LOADNIL                          R4
       17 CALL                             R3 1 2
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K4 ["useState"]
       21 LOADK                            R6 K5 [""]
       22 CALL                             R5 1 2
       23 LOADNIL                          R7
       24 LOADNIL                          R8
       25 LOADK                            R9 K6 ["slotNumber"]
       26 NEWTABLE                         R10 0 0
       28 LOADNIL                          R11
       29 GETUPVAL                         R12 3
       30 CALL                             R12 0 1
       31 JUMPIFNOT                        R12 ; [+26]
       32 GETTABLEKS                       R14 R0 K7 ["preferences"]
       34 JUMPIFNOTEQKNIL                  R14 ; [+2]
       36 LOADB                            R13 0 +1
       37 LOADB                            R13 1
       38 FASTCALL1                        ASSERT R13 ; [+2]
       39 GETIMPORT                        R12 K9 [assert]
       41 CALL                             R12 1 0
       42 GETUPVAL                         R12 4
       43 GETTABLEKS                       R13 R0 K7 ["preferences"]
       45 CALL                             R12 1 1
       46 GETTABLEKS                       R7 R12 K10 ["viewType"]
       48 GETTABLEKS                       R9 R12 K11 ["sortType"]
       50 GETUPVAL                         R13 5
       51 MOVE                             R14 R9
       52 GETTABLEKS                       R15 R0 K12 ["isVisible"]
       54 CALL                             R13 2 2
       55 MOVE                             R10 R13
       56 MOVE                             R11 R14
       57 JUMP                             ; [+7]
       58 GETUPVAL                         R12 0
       59 GETTABLEKS                       R12 R12 K4 ["useState"]
       61 LOADK                            R13 K13 ["grid"]
       62 CALL                             R12 1 2
       63 MOVE                             R7 R12
       64 MOVE                             R8 R13
       65 GETUPVAL                         R12 0
       66 GETTABLEKS                       R12 R12 K14 ["useBinding"]
       68 GETUPVAL                         R13 6
       69 GETTABLEKS                       R13 R13 K15 ["DEFAULT_WIDTH"]
       71 CALL                             R12 1 2
       72 GETUPVAL                         R14 0
       73 GETTABLEKS                       R14 R14 K14 ["useBinding"]
       75 LOADN                            R15 0
       76 CALL                             R14 1 2
       77 GETUPVAL                         R16 0
       78 GETTABLEKS                       R16 R16 K16 ["joinBindings"]
       80 NEWTABLE                         R17 0 2
       82 MOVE                             R18 R12
       83 MOVE                             R19 R14
       84 SETLIST                          R17 R18 2 [1]
       86 CALL                             R16 1 1
       87 DUPCLOSURE                       R18 K17 [PROTO_1]
       88 CAPTURE                          UPVAL U6
       89 NAMECALL                         R16 R16 K18 ["map"]
       91 CALL                             R16 2 1
       92 GETUPVAL                         R17 0
       93 GETTABLEKS                       R17 R17 K4 ["useState"]
       95 LOADNIL                          R18
       96 CALL                             R17 1 2
       97 GETUPVAL                         R19 0
       98 GETTABLEKS                       R19 R19 K4 ["useState"]
      100 LOADNIL                          R20
      101 CALL                             R19 1 2
      102 GETUPVAL                         R21 0
      103 GETTABLEKS                       R21 R21 K19 ["useRef"]
      105 LOADB                            R22 0
      106 CALL                             R21 1 1
      107 GETUPVAL                         R22 0
      108 GETTABLEKS                       R22 R22 K19 ["useRef"]
      110 LOADN                            R23 0
      111 CALL                             R22 1 1
      112 GETUPVAL                         R23 0
      113 GETTABLEKS                       R23 R23 K19 ["useRef"]
      115 GETUPVAL                         R24 6
      116 GETTABLEKS                       R24 R24 K15 ["DEFAULT_WIDTH"]
      118 CALL                             R23 1 1
      119 GETUPVAL                         R24 7
      120 GETTABLEKS                       R24 R24 K20 ["Hooks"]
      122 GETTABLEKS                       R24 R24 K21 ["useTokens"]
      124 CALL                             R24 0 1
      125 GETUPVAL                         R25 8
      126 DUPTABLE                         R26 K28 [{"refreshKey", "historyService", "onEvent", "onCatalogChanged", "slotApi", "terrain"}]
      127 GETTABLEKS                       R27 R0 K22 ["refreshKey"]
      129 SETTABLEKS                       R27 R26 K22 ["refreshKey"]
      131 GETTABLEKS                       R27 R0 K23 ["historyService"]
      133 SETTABLEKS                       R27 R26 K23 ["historyService"]
      135 GETTABLEKS                       R27 R0 K24 ["onEvent"]
      137 SETTABLEKS                       R27 R26 K24 ["onEvent"]
      139 GETTABLEKS                       R27 R0 K25 ["onCatalogChanged"]
      141 SETTABLEKS                       R27 R26 K25 ["onCatalogChanged"]
      143 GETTABLEKS                       R27 R0 K26 ["slotApi"]
      145 SETTABLEKS                       R27 R26 K26 ["slotApi"]
      147 GETTABLEKS                       R27 R0 K27 ["terrain"]
      149 SETTABLEKS                       R27 R26 K27 ["terrain"]
      151 CALL                             R25 1 1
      152 GETTABLEKS                       R26 R25 K29 ["entries"]
      154 LENGTH                           R27 R26
      155 LOADN                            R28 0
      156 MOVE                             R29 R26
      157 LOADNIL                          R30
      158 LOADNIL                          R31
      159 FORGPREP                         R29
      160 GETTABLEKS                       R34 R33 K30 ["variantName"]
      162 JUMPIFEQKNIL                     R34 ; [+6]
      164 GETTABLEKS                       R34 R33 K30 ["variantName"]
      166 JUMPIFEQKS                       R34 K5 [""] ; [+2]
      168 ADDK                             R28 R28 K31 [1]
      169 FORGLOOP                         R29 2 ; [-10]
      171 GETTABLEKS                       R29 R25 K32 ["canAddSlot"]
      173 GETTABLEKS                       R31 R0 K24 ["onEvent"]
      175 JUMPIFNOTEQKNIL                  R31 ; [+2]
      177 LOADB                            R30 0 +1
      178 LOADB                            R30 1
      179 GETUPVAL                         R31 9
      180 NEWCLOSURE                       R32 P1
      181 CAPTURE                          VAL R0
      182 CALL                             R31 1 1
      183 GETUPVAL                         R32 0
      184 GETTABLEKS                       R32 R32 K33 ["useMemo"]
      186 NEWCLOSURE                       R33 P2
      187 CAPTURE                          VAL R3
      188 CAPTURE                          VAL R26
      189 NEWTABLE                         R34 0 2
      191 MOVE                             R35 R3
      192 MOVE                             R36 R26
      193 SETLIST                          R34 R35 2 [1]
      195 CALL                             R32 2 1
      196 GETUPVAL                         R33 0
      197 GETTABLEKS                       R33 R33 K33 ["useMemo"]
      199 NEWCLOSURE                       R34 P3
      200 CAPTURE                          UPVAL U10
      201 CAPTURE                          VAL R5
      202 CAPTURE                          VAL R26
      203 CAPTURE                          VAL R1
      204 CAPTURE                          UPVAL U3
      205 CAPTURE                          UPVAL U11
      206 CAPTURE                          REF R9
      207 CAPTURE                          REF R10
      208 CAPTURE                          UPVAL U12
      209 NEWTABLE                         R35 0 5
      211 MOVE                             R36 R1
      212 MOVE                             R37 R5
      213 MOVE                             R38 R26
      214 MOVE                             R39 R9
      215 MOVE                             R40 R10
      216 SETLIST                          R35 R36 5 [1]
      218 CALL                             R33 2 1
      219 GETUPVAL                         R34 0
      220 GETTABLEKS                       R34 R34 K19 ["useRef"]
      222 LOADNIL                          R35
      223 CALL                             R34 1 1
      224 GETUPVAL                         R35 0
      225 GETTABLEKS                       R35 R35 K34 ["useEffect"]
      227 NEWCLOSURE                       R36 P4
      228 CAPTURE                          VAL R30
      229 CAPTURE                          VAL R31
      230 CAPTURE                          VAL R27
      231 CAPTURE                          REF R28
      232 CAPTURE                          VAL R29
      233 NEWTABLE                         R37 0 5
      235 MOVE                             R38 R27
      236 MOVE                             R39 R29
      237 MOVE                             R40 R30
      238 MOVE                             R41 R31
      239 MOVE                             R42 R28
      240 SETLIST                          R37 R38 5 [1]
      242 CALL                             R35 2 0
      243 GETUPVAL                         R35 0
      244 GETTABLEKS                       R35 R35 K34 ["useEffect"]
      246 NEWCLOSURE                       R36 P5
      247 CAPTURE                          VAL R0
      248 CAPTURE                          VAL R3
      249 NEWTABLE                         R37 0 2
      251 GETTABLEKS                       R38 R0 K35 ["onSelectionChanged"]
      253 MOVE                             R39 R3
      254 SETLIST                          R37 R38 2 [1]
      256 CALL                             R35 2 0
      257 GETUPVAL                         R35 9
      258 NEWCLOSURE                       R36 P6
      259 CAPTURE                          UPVAL U3
      260 CAPTURE                          UPVAL U13
      261 CAPTURE                          REF R11
      262 CAPTURE                          VAL R4
      263 CALL                             R35 1 1
      264 GETUPVAL                         R36 0
      265 GETTABLEKS                       R36 R36 K34 ["useEffect"]
      267 NEWCLOSURE                       R37 P7
      268 CAPTURE                          VAL R0
      269 CAPTURE                          VAL R34
      270 CAPTURE                          VAL R25
      271 CAPTURE                          VAL R6
      272 CAPTURE                          VAL R35
      273 CAPTURE                          VAL R18
      274 CAPTURE                          VAL R31
      275 NEWTABLE                         R38 0 4
      277 GETTABLEKS                       R39 R0 K36 ["selectionRequest"]
      279 MOVE                             R40 R31
      280 MOVE                             R41 R35
      281 GETTABLEKS                       R42 R25 K37 ["refreshEntries"]
      283 SETLIST                          R38 R39 4 [1]
      285 CALL                             R36 2 0
      286 GETUPVAL                         R36 9
      287 NEWCLOSURE                       R37 P8
      288 CAPTURE                          VAL R3
      289 CAPTURE                          VAL R4
      290 CAPTURE                          VAL R35
      291 CAPTURE                          UPVAL U3
      292 CAPTURE                          REF R9
      293 CAPTURE                          VAL R18
      294 CALL                             R36 1 1
      295 GETUPVAL                         R37 9
      296 NEWCLOSURE                       R38 P9
      297 CAPTURE                          VAL R25
      298 CALL                             R37 1 1
      299 GETUPVAL                         R38 9
      300 NEWCLOSURE                       R39 P10
      301 CAPTURE                          VAL R25
      302 CALL                             R38 1 1
      303 GETUPVAL                         R39 9
      304 NEWCLOSURE                       R40 P11
      305 CAPTURE                          VAL R25
      306 CAPTURE                          UPVAL U14
      307 CAPTURE                          UPVAL U15
      308 CAPTURE                          VAL R6
      309 CAPTURE                          VAL R35
      310 CAPTURE                          VAL R18
      311 CALL                             R39 1 1
      312 GETUPVAL                         R40 9
      313 NEWCLOSURE                       R41 P12
      314 CAPTURE                          VAL R4
      315 CALL                             R40 1 1
      316 GETUPVAL                         R41 9
      317 NEWCLOSURE                       R42 P13
      318 CAPTURE                          VAL R25
      319 CAPTURE                          VAL R6
      320 CAPTURE                          VAL R35
      321 CAPTURE                          VAL R18
      322 CALL                             R41 1 1
      323 GETUPVAL                         R42 9
      324 NEWCLOSURE                       R43 P14
      325 CAPTURE                          VAL R32
      326 CAPTURE                          VAL R41
      327 CALL                             R42 1 1
      328 GETUPVAL                         R43 9
      329 NEWCLOSURE                       R44 P15
      330 CAPTURE                          VAL R26
      331 CAPTURE                          VAL R41
      332 CALL                             R43 1 1
      333 GETUPVAL                         R44 9
      334 NEWCLOSURE                       R45 P16
      335 CAPTURE                          VAL R25
      336 CAPTURE                          VAL R4
      337 CAPTURE                          VAL R18
      338 CALL                             R44 1 1
      339 GETUPVAL                         R45 9
      340 NEWCLOSURE                       R46 P17
      341 CAPTURE                          UPVAL U14
      342 CAPTURE                          VAL R20
      343 CAPTURE                          VAL R44
      344 CALL                             R45 1 1
      345 GETUPVAL                         R46 9
      346 NEWCLOSURE                       R47 P18
      347 CAPTURE                          VAL R3
      348 CAPTURE                          VAL R45
      349 CALL                             R46 1 1
      350 GETUPVAL                         R47 9
      351 NEWCLOSURE                       R48 P19
      352 CAPTURE                          VAL R19
      353 CAPTURE                          VAL R26
      354 CAPTURE                          VAL R31
      355 CAPTURE                          VAL R20
      356 CALL                             R47 1 1
      357 GETUPVAL                         R48 9
      358 NEWCLOSURE                       R49 P20
      359 CAPTURE                          VAL R19
      360 CAPTURE                          VAL R26
      361 CAPTURE                          VAL R31
      362 CAPTURE                          VAL R20
      363 CAPTURE                          VAL R44
      364 CALL                             R48 1 1
      365 GETUPVAL                         R49 9
      366 NEWCLOSURE                       R50 P21
      367 CAPTURE                          VAL R6
      368 CALL                             R49 1 1
      369 GETUPVAL                         R50 9
      370 NEWCLOSURE                       R51 P22
      371 CAPTURE                          UPVAL U3
      372 CAPTURE                          VAL R0
      373 CAPTURE                          REF R8
      374 CALL                             R50 1 1
      375 GETUPVAL                         R51 9
      376 NEWCLOSURE                       R52 P23
      377 CAPTURE                          VAL R0
      378 CAPTURE                          REF R11
      379 CALL                             R51 1 1
      380 GETUPVAL                         R52 9
      381 NEWCLOSURE                       R53 P24
      382 CAPTURE                          VAL R18
      383 CALL                             R52 1 1
      384 GETUPVAL                         R53 9
      385 NEWCLOSURE                       R54 P25
      386 CAPTURE                          UPVAL U16
      387 CAPTURE                          VAL R21
      388 CAPTURE                          VAL R2
      389 CAPTURE                          VAL R22
      390 CAPTURE                          VAL R23
      391 CAPTURE                          UPVAL U6
      392 CAPTURE                          VAL R12
      393 CAPTURE                          VAL R14
      394 CALL                             R53 1 1
      395 GETUPVAL                         R54 9
      396 NEWCLOSURE                       R55 P26
      397 CAPTURE                          VAL R15
      398 CALL                             R54 1 1
      399 GETUPVAL                         R55 9
      400 NEWCLOSURE                       R56 P27
      401 CAPTURE                          VAL R21
      402 CAPTURE                          VAL R2
      403 CAPTURE                          VAL R22
      404 CAPTURE                          UPVAL U6
      405 CAPTURE                          VAL R14
      406 CAPTURE                          VAL R13
      407 CAPTURE                          VAL R23
      408 CALL                             R55 1 1
      409 GETUPVAL                         R56 17
      410 GETUPVAL                         R57 18
      411 GETTABLEKS                       R57 R57 K38 ["Heartbeat"]
      413 MOVE                             R58 R55
      414 CALL                             R56 2 0
      415 GETUPVAL                         R56 19
      416 CALL                             R56 0 1
      417 GETUPVAL                         R57 0
      418 GETTABLEKS                       R57 R57 K39 ["createElement"]
      420 GETUPVAL                         R58 20
      421 DUPTABLE                         R59 K42 [{["tag"] = "col gap-medium size-full padding-medium"}]
      422 DUPTABLE                         R60 K46 [{"TopBar", "Body", "DeleteWarning"}]
      423 GETUPVAL                         R61 0
      424 GETTABLEKS                       R61 R61 K39 ["createElement"]
      426 GETUPVAL                         R62 21
      427 DUPTABLE                         R63 K53 [{"layoutOrder", "onAddMaterial", "onSearchChanged", "onViewTypeChanged", "onSortTypeChanged", "sortType", "searchText", "viewType"}]
      428 MOVE                             R64 R56
      429 CALL                             R64 0 1
      430 SETTABLEKS                       R64 R63 K47 ["layoutOrder"]
      432 SETTABLEKS                       R39 R63 K48 ["onAddMaterial"]
      434 SETTABLEKS                       R49 R63 K49 ["onSearchChanged"]
      436 SETTABLEKS                       R50 R63 K50 ["onViewTypeChanged"]
      438 SETTABLEKS                       R51 R63 K51 ["onSortTypeChanged"]
      440 SETTABLEKS                       R9 R63 K11 ["sortType"]
      442 SETTABLEKS                       R5 R63 K52 ["searchText"]
      444 SETTABLEKS                       R7 R63 K10 ["viewType"]
      446 CALL                             R61 2 1
      447 SETTABLEKS                       R61 R60 K43 ["TopBar"]
      449 GETUPVAL                         R61 0
      450 GETTABLEKS                       R61 R61 K39 ["createElement"]
      452 GETUPVAL                         R62 20
      453 DUPTABLE                         R63 K57 [{["tag"] = "row grow size-full-0", ["LayoutOrder"], ["onAbsoluteSizeChanged"]}]
      454 MOVE                             R64 R56
      455 CALL                             R64 0 1
      456 SETTABLEKS                       R64 R63 K55 ["LayoutOrder"]
      458 SETTABLEKS                       R54 R63 K56 ["onAbsoluteSizeChanged"]
      460 DUPTABLE                         R64 K61 [{"Grid", "ResizeHandle", "Details"}]
      461 GETUPVAL                         R65 0
      462 GETTABLEKS                       R65 R65 K39 ["createElement"]
      464 GETUPVAL                         R66 20
      465 DUPTABLE                         R67 K63 [{["tag"] = "grow size-0-full", ["LayoutOrder"]}]
      466 MOVE                             R68 R56
      467 CALL                             R68 0 1
      468 SETTABLEKS                       R68 R67 K55 ["LayoutOrder"]
      470 DUPTABLE                         R68 K65 [{"MaterialTileInteractionProvider"}]
      471 GETUPVAL                         R69 0
      472 GETTABLEKS                       R69 R69 K39 ["createElement"]
      474 GETUPVAL                         R70 22
      475 GETTABLEKS                       R70 R70 K66 ["Provider"]
      477 DUPTABLE                         R71 K68 [{"value"}]
      478 JUMPIFNOTEQKNIL                  R19 ; [+2]
      480 LOADB                            R72 0 +1
      481 LOADB                            R72 1
      482 SETTABLEKS                       R72 R71 K67 ["value"]
      484 DUPTABLE                         R72 K70 [{"MaterialGrid"}]
      485 GETUPVAL                         R73 0
      486 GETTABLEKS                       R73 R73 K39 ["createElement"]
      488 GETUPVAL                         R74 23
      489 DUPTABLE                         R75 K79 [{"slotEntries", "selectedSlotIndex", "scrollToSlotIndex", "viewType", "canDuplicate", "onSlotDelete", "onSlotDuplicate", "onSlotSelected", "onScrolledToSlot"}]
      490 SETTABLEKS                       R33 R75 K71 ["slotEntries"]
      492 SETTABLEKS                       R3 R75 K72 ["selectedSlotIndex"]
      494 SETTABLEKS                       R17 R75 K73 ["scrollToSlotIndex"]
      496 SETTABLEKS                       R7 R75 K10 ["viewType"]
      498 GETTABLEKS                       R76 R25 K32 ["canAddSlot"]
      500 SETTABLEKS                       R76 R75 K74 ["canDuplicate"]
      502 SETTABLEKS                       R45 R75 K75 ["onSlotDelete"]
      504 SETTABLEKS                       R43 R75 K76 ["onSlotDuplicate"]
      506 SETTABLEKS                       R36 R75 K77 ["onSlotSelected"]
      508 SETTABLEKS                       R52 R75 K78 ["onScrolledToSlot"]
      510 CALL                             R73 2 1
      511 SETTABLEKS                       R73 R72 K69 ["MaterialGrid"]
      513 CALL                             R69 3 1
      514 SETTABLEKS                       R69 R68 K64 ["MaterialTileInteractionProvider"]
      516 CALL                             R65 3 1
      517 SETTABLEKS                       R65 R64 K58 ["Grid"]
      519 JUMPIFNOT                        R32 ; [+53]
      520 GETUPVAL                         R65 0
      521 GETTABLEKS                       R65 R65 K39 ["createElement"]
      523 GETUPVAL                         R66 20
      524 DUPTABLE                         R67 K84 [{["LayoutOrder"], ["Size"], ["onStateChanged"], ["testId"] = "DetailsResizeHandle"}]
      525 MOVE                             R68 R56
      526 CALL                             R68 0 1
      527 SETTABLEKS                       R68 R67 K55 ["LayoutOrder"]
      529 GETIMPORT                        R68 K87 [UDim2.new]
      531 LOADN                            R69 0
      532 GETUPVAL                         R70 6
      533 GETTABLEKS                       R70 R70 K88 ["RESIZE_HANDLE_WIDTH"]
      535 LOADN                            R71 1
      536 LOADN                            R72 0
      537 CALL                             R68 4 1
      538 SETTABLEKS                       R68 R67 K80 ["Size"]
      540 SETTABLEKS                       R53 R67 K81 ["onStateChanged"]
      542 DUPTABLE                         R68 K90 [{"Divider"}]
      543 GETUPVAL                         R69 0
      544 GETTABLEKS                       R69 R69 K39 ["createElement"]
      546 GETUPVAL                         R70 20
      547 DUPTABLE                         R71 K93 [{["tag"] = "position-top-center anchor-top-center", ["Size"], ["backgroundStyle"]}]
      548 GETIMPORT                        R72 K87 [UDim2.new]
      550 LOADN                            R73 0
      551 GETTABLEKS                       R74 R24 K94 ["Stroke"]
      553 GETTABLEKS                       R74 R74 K95 ["Standard"]
      555 LOADN                            R75 1
      556 LOADN                            R76 0
      557 CALL                             R72 4 1
      558 SETTABLEKS                       R72 R71 K80 ["Size"]
      560 GETTABLEKS                       R72 R24 K96 ["Color"]
      562 GETTABLEKS                       R72 R72 K94 ["Stroke"]
      564 GETTABLEKS                       R72 R72 K97 ["Default"]
      566 SETTABLEKS                       R72 R71 K92 ["backgroundStyle"]
      568 CALL                             R69 2 1
      569 SETTABLEKS                       R69 R68 K89 ["Divider"]
      571 CALL                             R65 3 1
      572 JUMP                             ; [+1]
      573 LOADNIL                          R65
      574 SETTABLEKS                       R65 R64 K59 ["ResizeHandle"]
      576 JUMPIFNOT                        R32 ; [+38]
      577 GETUPVAL                         R65 0
      578 GETTABLEKS                       R65 R65 K39 ["createElement"]
      580 GETUPVAL                         R66 20
      581 DUPTABLE                         R67 K99 [{["tag"] = "no-flex", ["LayoutOrder"], ["Size"]}]
      582 MOVE                             R68 R56
      583 CALL                             R68 0 1
      584 SETTABLEKS                       R68 R67 K55 ["LayoutOrder"]
      586 SETTABLEKS                       R16 R67 K80 ["Size"]
      588 DUPTABLE                         R68 K101 [{"Panel"}]
      589 GETUPVAL                         R69 0
      590 GETTABLEKS                       R69 R69 K39 ["createElement"]
      592 GETUPVAL                         R70 24
      593 DUPTABLE                         R71 K108 [{"canDuplicate", "entry", "onClose", "onDelete", "onDuplicate", "onEntryChangeCommitted", "onEntryChanged"}]
      594 GETTABLEKS                       R72 R25 K32 ["canAddSlot"]
      596 SETTABLEKS                       R72 R71 K74 ["canDuplicate"]
      598 SETTABLEKS                       R32 R71 K102 ["entry"]
      600 SETTABLEKS                       R40 R71 K103 ["onClose"]
      602 SETTABLEKS                       R46 R71 K104 ["onDelete"]
      604 SETTABLEKS                       R42 R71 K105 ["onDuplicate"]
      606 SETTABLEKS                       R38 R71 K106 ["onEntryChangeCommitted"]
      608 SETTABLEKS                       R37 R71 K107 ["onEntryChanged"]
      610 CALL                             R69 2 1
      611 SETTABLEKS                       R69 R68 K100 ["Panel"]
      613 CALL                             R65 3 1
      614 JUMP                             ; [+1]
      615 LOADNIL                          R65
      616 SETTABLEKS                       R65 R64 K60 ["Details"]
      618 CALL                             R61 3 1
      619 SETTABLEKS                       R61 R60 K44 ["Body"]
      621 JUMPIFEQKNIL                     R19 ; [+12]
      623 GETUPVAL                         R61 0
      624 GETTABLEKS                       R61 R61 K39 ["createElement"]
      626 GETUPVAL                         R62 25
      627 DUPTABLE                         R63 K111 [{"onCancel", "onConfirm"}]
      628 SETTABLEKS                       R47 R63 K109 ["onCancel"]
      630 SETTABLEKS                       R48 R63 K110 ["onConfirm"]
      632 CALL                             R61 2 1
      633 JUMP                             ; [+1]
      634 LOADNIL                          R61
      635 SETTABLEKS                       R61 R60 K45 ["DeleteWarning"]
      637 CALL                             R57 3 -1
      638 CLOSEUPVALS                      R8
      639 RETURN                           R57 -1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["localization"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+4]
        5 GETUPVAL                         R0 1
        6 CALL                             R0 0 1
        7 RETURN                           R0 1
        8 LOADNIL                          R0
        9 RETURN                           R0 1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_34:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+5]
        3 GETUPVAL                         R0 0
        4 NAMECALL                         R0 R0 K0 ["destroy"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_36:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_37:
        0 GETTABLEKS                       R1 R0 K0 ["slotApi"]
        2 JUMPIF                           R1 ; [+1]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R2 R0 K1 ["terrain"]
        6 JUMPIF                           R2 ; [+4]
        7 GETIMPORT                        R2 K3 [workspace]
        9 GETTABLEKS                       R2 R2 K4 ["Terrain"]
       11 JUMPIFNOTEQKNIL                  R2 ; [+2]
       13 LOADB                            R4 0 +1
       14 LOADB                            R4 1
       15 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       17 LOADK                            R5 K5 ["Workspace must contain Terrain"]
       18 GETIMPORT                        R3 K7 [assert]
       20 CALL                             R3 2 0
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K8 ["useMemo"]
       24 NEWCLOSURE                       R4 P0
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U2
       27 NEWTABLE                         R5 0 1
       29 GETTABLEKS                       R6 R0 K9 ["localization"]
       31 SETLIST                          R5 R6 1 [1]
       33 CALL                             R3 2 1
       34 GETTABLEKS                       R5 R0 K9 ["localization"]
       36 OR                               R4 R5 R3
       37 JUMPIFNOTEQKNIL                  R4 ; [+2]
       39 LOADB                            R6 0 +1
       40 LOADB                            R6 1
       41 FASTCALL2K                       ASSERT R6 K10 ; [+4]
       43 LOADK                            R7 K10 ["TerrainPaletteApp must have localization"]
       44 GETIMPORT                        R5 K7 [assert]
       46 CALL                             R5 2 0
       47 GETUPVAL                         R5 1
       48 GETTABLEKS                       R5 R5 K8 ["useMemo"]
       50 DUPCLOSURE                       R6 K11 [PROTO_31]
       51 CAPTURE                          UPVAL U3
       52 NEWTABLE                         R7 0 0
       54 CALL                             R5 2 1
       55 GETUPVAL                         R6 1
       56 GETTABLEKS                       R6 R6 K8 ["useMemo"]
       58 DUPCLOSURE                       R7 K12 [PROTO_32]
       59 CAPTURE                          UPVAL U4
       60 CAPTURE                          UPVAL U5
       61 CAPTURE                          UPVAL U6
       62 NEWTABLE                         R8 0 0
       64 CALL                             R6 2 1
       65 GETUPVAL                         R7 1
       66 GETTABLEKS                       R7 R7 K13 ["useEffect"]
       68 NEWCLOSURE                       R8 P3
       69 CAPTURE                          VAL R5
       70 NEWTABLE                         R9 0 1
       72 MOVE                             R10 R5
       73 SETLIST                          R9 R10 1 [1]
       75 CALL                             R7 2 0
       76 GETUPVAL                         R7 1
       77 GETTABLEKS                       R7 R7 K13 ["useEffect"]
       79 NEWCLOSURE                       R8 P4
       80 CAPTURE                          VAL R3
       81 NEWTABLE                         R9 0 1
       83 MOVE                             R10 R3
       84 SETLIST                          R9 R10 1 [1]
       86 CALL                             R7 2 0
       87 GETUPVAL                         R7 1
       88 GETTABLEKS                       R7 R7 K14 ["createElement"]
       90 GETUPVAL                         R8 7
       91 GETTABLEKS                       R8 R8 K15 ["Provider"]
       93 DUPTABLE                         R9 K16 [{"localization"}]
       94 SETTABLEKS                       R4 R9 K9 ["localization"]
       96 DUPTABLE                         R10 K18 [{"Content"}]
       97 GETUPVAL                         R11 8
       98 GETTABLEKS                       R11 R11 K19 ["provide"]
      100 NEWTABLE                         R12 0 2
      102 MOVE                             R13 R5
      103 MOVE                             R14 R6
      104 SETLIST                          R12 R13 2 [1]
      106 DUPTABLE                         R13 K21 [{"FoundationProvider"}]
      107 GETUPVAL                         R14 1
      108 GETTABLEKS                       R14 R14 K14 ["createElement"]
      110 GETUPVAL                         R15 9
      111 DUPTABLE                         R16 K25 [{"onStyleSheetChange", "overlayGui", "plugin"}]
      112 GETTABLEKS                       R17 R0 K22 ["onStyleSheetChange"]
      114 SETTABLEKS                       R17 R16 K22 ["onStyleSheetChange"]
      116 GETTABLEKS                       R17 R0 K23 ["overlayGui"]
      118 SETTABLEKS                       R17 R16 K23 ["overlayGui"]
      120 GETTABLEKS                       R17 R0 K24 ["plugin"]
      122 SETTABLEKS                       R17 R16 K24 ["plugin"]
      124 DUPTABLE                         R17 K18 [{"Content"}]
      125 GETUPVAL                         R18 1
      126 GETTABLEKS                       R18 R18 K14 ["createElement"]
      128 GETUPVAL                         R19 10
      129 DUPTABLE                         R20 K34 [{"preferences", "isVisible", "refreshKey", "selectionRequest", "historyService", "onEvent", "onCatalogChanged", "onSelectionChanged", "slotApi", "terrain"}]
      130 GETTABLEKS                       R21 R0 K26 ["preferences"]
      132 SETTABLEKS                       R21 R20 K26 ["preferences"]
      134 GETTABLEKS                       R21 R0 K27 ["isVisible"]
      136 SETTABLEKS                       R21 R20 K27 ["isVisible"]
      138 GETTABLEKS                       R21 R0 K28 ["refreshKey"]
      140 SETTABLEKS                       R21 R20 K28 ["refreshKey"]
      142 GETTABLEKS                       R21 R0 K29 ["selectionRequest"]
      144 SETTABLEKS                       R21 R20 K29 ["selectionRequest"]
      146 GETTABLEKS                       R21 R0 K30 ["historyService"]
      148 SETTABLEKS                       R21 R20 K30 ["historyService"]
      150 GETTABLEKS                       R21 R0 K31 ["onEvent"]
      152 SETTABLEKS                       R21 R20 K31 ["onEvent"]
      154 GETTABLEKS                       R21 R0 K32 ["onCatalogChanged"]
      156 SETTABLEKS                       R21 R20 K32 ["onCatalogChanged"]
      158 GETTABLEKS                       R21 R0 K33 ["onSelectionChanged"]
      160 SETTABLEKS                       R21 R20 K33 ["onSelectionChanged"]
      162 SETTABLEKS                       R1 R20 K0 ["slotApi"]
      164 SETTABLEKS                       R2 R20 K1 ["terrain"]
      166 CALL                             R18 2 1
      167 SETTABLEKS                       R18 R17 K17 ["Content"]
      169 CALL                             R14 3 1
      170 SETTABLEKS                       R14 R13 K20 ["FoundationProvider"]
      172 CALL                             R11 2 1
      173 SETTABLEKS                       R11 R10 K17 ["Content"]
      175 CALL                             R7 3 -1
      176 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["RunService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Components"]
       17 GETTABLEKS                       R3 R3 K11 ["DeleteWarningDialog"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Components"]
       24 GETTABLEKS                       R4 R4 K12 ["DetailsPanel"]
       26 GETTABLEKS                       R4 R4 K12 ["DetailsPanel"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R0 K13 ["Parent"]
       33 GETTABLEKS                       R5 R5 K14 ["Foundation"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R0 K13 ["Parent"]
       40 GETTABLEKS                       R6 R6 K15 ["Framework"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R0 K13 ["Parent"]
       47 GETTABLEKS                       R7 R7 K16 ["MaterialFrameworkDeprecated"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R0 K10 ["Components"]
       54 GETTABLEKS                       R8 R8 K17 ["MaterialDisplay"]
       56 GETTABLEKS                       R8 R8 K18 ["MaterialGrid"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K9 [require]
       61 GETTABLEKS                       R9 R0 K19 ["Contexts"]
       63 GETTABLEKS                       R9 R9 K20 ["MaterialTileInteractionContext"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K9 [require]
       68 GETTABLEKS                       R10 R0 K13 ["Parent"]
       70 GETTABLEKS                       R10 R10 K21 ["React"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K9 [require]
       75 GETTABLEKS                       R11 R0 K13 ["Parent"]
       77 GETTABLEKS                       R11 R11 K22 ["ReactUtils"]
       79 CALL                             R10 1 1
       80 GETIMPORT                        R11 K9 [require]
       82 GETTABLEKS                       R12 R0 K13 ["Parent"]
       84 GETTABLEKS                       R12 R12 K23 ["StudioFoundation"]
       86 CALL                             R11 1 1
       87 GETIMPORT                        R12 K9 [require]
       89 GETIMPORT                        R13 K1 [script]
       91 GETTABLEKS                       R13 R13 K13 ["Parent"]
       93 GETTABLEKS                       R13 R13 K24 ["DetailsPanelSizing"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K9 [require]
       98 GETTABLEKS                       R14 R0 K25 ["Libraries"]
      100 GETTABLEKS                       R14 R14 K26 ["TerrainPalettePreferences"]
      102 CALL                             R13 1 1
      103 GETIMPORT                        R14 K9 [require]
      105 GETTABLEKS                       R15 R0 K25 ["Libraries"]
      107 GETTABLEKS                       R15 R15 K27 ["RecentTerrainMaterialSlots"]
      109 CALL                             R14 1 1
      110 GETIMPORT                        R15 K9 [require]
      112 GETTABLEKS                       R16 R0 K28 ["Hooks"]
      114 GETTABLEKS                       R16 R16 K29 ["useTerrainPalettePreferences"]
      116 CALL                             R15 1 1
      117 GETIMPORT                        R16 K9 [require]
      119 GETTABLEKS                       R17 R0 K28 ["Hooks"]
      121 GETTABLEKS                       R17 R17 K30 ["useRecentTerrainMaterialSlots"]
      123 CALL                             R16 1 1
      124 GETIMPORT                        R17 K9 [require]
      126 GETTABLEKS                       R18 R0 K31 ["Util"]
      128 GETTABLEKS                       R18 R18 K32 ["sortTerrainMaterials"]
      130 CALL                             R17 1 1
      131 GETIMPORT                        R18 K9 [require]
      133 GETTABLEKS                       R19 R0 K33 ["Flags"]
      135 GETTABLEKS                       R19 R19 K34 ["getFFlagTerrainPaletteViewSort"]
      137 CALL                             R18 1 1
      138 GETIMPORT                        R19 K9 [require]
      140 GETTABLEKS                       R20 R0 K25 ["Libraries"]
      142 GETTABLEKS                       R20 R20 K35 ["TerrainSlotApi"]
      144 CALL                             R19 1 1
      145 GETIMPORT                        R20 K9 [require]
      147 GETTABLEKS                       R21 R0 K36 ["Domain"]
      149 GETTABLEKS                       R21 R21 K37 ["TerrainMaterialTypes"]
      151 CALL                             R20 1 1
      152 GETIMPORT                        R21 K9 [require]
      154 GETTABLEKS                       R22 R0 K36 ["Domain"]
      156 GETTABLEKS                       R22 R22 K38 ["TerrainMaterials"]
      158 CALL                             R21 1 1
      159 GETIMPORT                        R22 K9 [require]
      161 GETTABLEKS                       R23 R0 K39 ["Types"]
      163 CALL                             R22 1 1
      164 GETIMPORT                        R23 K9 [require]
      166 GETIMPORT                        R24 K1 [script]
      168 GETTABLEKS                       R24 R24 K13 ["Parent"]
      170 GETTABLEKS                       R24 R24 K13 ["Parent"]
      172 GETTABLEKS                       R24 R24 K40 ["TopBar"]
      174 CALL                             R23 1 1
      175 GETIMPORT                        R24 K9 [require]
      177 GETTABLEKS                       R25 R0 K41 ["Resources"]
      179 GETTABLEKS                       R25 R25 K42 ["Localization"]
      181 GETTABLEKS                       R25 R25 K43 ["createLocalization"]
      183 CALL                             R24 1 1
      184 GETIMPORT                        R25 K9 [require]
      186 GETTABLEKS                       R26 R0 K31 ["Util"]
      188 GETTABLEKS                       R26 R26 K44 ["filterEntries"]
      190 CALL                             R25 1 1
      191 GETIMPORT                        R26 K9 [require]
      193 GETTABLEKS                       R27 R0 K28 ["Hooks"]
      195 GETTABLEKS                       R27 R27 K45 ["useTerrainSlots"]
      197 CALL                             R26 1 1
      198 GETTABLEKS                       R27 R4 K46 ["View"]
      200 GETTABLEKS                       R28 R4 K47 ["Enums"]
      202 GETTABLEKS                       R28 R28 K48 ["ControlState"]
      204 GETTABLEKS                       R29 R10 K49 ["createNextOrder"]
      206 GETTABLEKS                       R30 R10 K50 ["useEventCallback"]
      208 GETTABLEKS                       R31 R10 K51 ["useEventConnection"]
      210 GETTABLEKS                       R32 R11 K10 ["Components"]
      212 GETTABLEKS                       R32 R32 K52 ["FoundationProviderAdapter"]
      214 GETTABLEKS                       R33 R5 K53 ["ContextServices"]
      216 GETTABLEKS                       R34 R5 K54 ["Style"]
      218 GETTABLEKS                       R34 R34 K55 ["Themes"]
      220 GETTABLEKS                       R34 R34 K56 ["DarkTheme"]
      222 GETTABLEKS                       R35 R5 K54 ["Style"]
      224 GETTABLEKS                       R35 R35 K55 ["Themes"]
      226 GETTABLEKS                       R35 R35 K57 ["LightTheme"]
      228 GETTABLEKS                       R36 R6 K41 ["Resources"]
      230 GETTABLEKS                       R36 R36 K58 ["Theme"]
      232 GETTABLEKS                       R37 R11 K19 ["Contexts"]
      234 GETTABLEKS                       R37 R37 K42 ["Localization"]
      236 GETTABLEKS                       R38 R6 K59 ["Context"]
      238 GETTABLEKS                       R38 R38 K60 ["StudioServices"]
      240 DUPCLOSURE                       R39 K61 [PROTO_0]
      241 GETIMPORT                        R40 K65 [Enum.Material.Asphalt]
      243 DUPCLOSURE                       R41 K66 [PROTO_29]
      244 CAPTURE                          VAL R9
      245 CAPTURE                          VAL R37
      246 CAPTURE                          VAL R33
      247 CAPTURE                          VAL R18
      248 CAPTURE                          VAL R15
      249 CAPTURE                          VAL R16
      250 CAPTURE                          VAL R12
      251 CAPTURE                          VAL R4
      252 CAPTURE                          VAL R26
      253 CAPTURE                          VAL R30
      254 CAPTURE                          VAL R25
      255 CAPTURE                          VAL R17
      256 CAPTURE                          VAL R39
      257 CAPTURE                          VAL R14
      258 CAPTURE                          VAL R21
      259 CAPTURE                          VAL R40
      260 CAPTURE                          VAL R28
      261 CAPTURE                          VAL R31
      262 CAPTURE                          VAL R1
      263 CAPTURE                          VAL R29
      264 CAPTURE                          VAL R27
      265 CAPTURE                          VAL R23
      266 CAPTURE                          VAL R8
      267 CAPTURE                          VAL R7
      268 CAPTURE                          VAL R3
      269 CAPTURE                          VAL R2
      270 DUPCLOSURE                       R42 K67 [PROTO_37]
      271 CAPTURE                          VAL R19
      272 CAPTURE                          VAL R9
      273 CAPTURE                          VAL R24
      274 CAPTURE                          VAL R38
      275 CAPTURE                          VAL R36
      276 CAPTURE                          VAL R34
      277 CAPTURE                          VAL R35
      278 CAPTURE                          VAL R37
      279 CAPTURE                          VAL R33
      280 CAPTURE                          VAL R32
      281 CAPTURE                          VAL R41
      282 RETURN                           R42 1
