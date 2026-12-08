PROTO_0:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["Parent"]
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["catalogCommunication"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["CPC_EVENTS"]
        6 GETTABLEKS                       R2 R2 K2 ["CATALOG_CHANGED"]
        8 NAMECALL                         R0 R0 K3 ["Fire"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["activeCatalog"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["telemetry"]
        6 MOVE                             R3 R0
        7 NAMECALL                         R1 R1 K2 ["updateCatalog"]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 0
       11 DUPTABLE                         R3 K4 [{"catalog"}]
       12 SETTABLEKS                       R0 R3 K3 ["catalog"]
       14 NAMECALL                         R1 R1 K5 ["setState"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["telemetry"]
        3 NAMECALL                         R0 R0 K1 ["recordCatalogReadFailure"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["telemetry"]
        3 NAMECALL                         R0 R0 K1 ["recordSearchUsed"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["telemetry"]
        3 NAMECALL                         R0 R0 K1 ["recordSearchNoResults"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["telemetry"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["beginQuickAdd"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["telemetry"]
        3 MOVE                             R7 R0
        4 MOVE                             R8 R2
        5 MOVE                             R9 R3
        6 JUMPIFNOT                        R1 ; [+3]
        7 GETTABLEKS                       R10 R1 K1 ["material"]
        9 JUMP                             ; [+1]
       10 LOADNIL                          R10
       11 JUMPIFNOT                        R1 ; [+7]
       12 GETTABLEKS                       R12 R1 K2 ["variantName"]
       14 JUMPIFNOTEQKNIL                  R12 ; [+2]
       16 LOADB                            R11 0 +1
       17 LOADB                            R11 1
       18 JUMP                             ; [+1]
       19 LOADNIL                          R11
       20 MOVE                             R12 R4
       21 NAMECALL                         R5 R5 K3 ["reportQuickAddResult"]
       23 CALL                             R5 7 0
       24 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["slotCreated"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["setInvalidSourceSelected"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["activeRequest"]
        3 GETUPVAL                         R2 0
        4 NAMECALL                         R2 R2 K1 ["cancel"]
        6 CALL                             R2 1 0
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K2 ["onEditSlot"]
       11 MOVE                             R3 R0
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["selected"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["completeRequest"]
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["cancel"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["telemetry"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["setSortType"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K3 [{"sortType"}]
        9 SETTABLEKS                       R0 R3 K2 ["sortType"]
       11 NAMECALL                         R1 R1 K4 ["setState"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["telemetry"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["setViewType"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K3 [{"viewType"}]
        9 SETTABLEKS                       R0 R3 K2 ["viewType"]
       11 NAMECALL                         R1 R1 K4 ["setState"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TerrainMaterialCatalog"]
        3 GETTABLEKS                       R0 R0 K1 ["read"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isValidRequest"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+8]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["telemetry"]
        9 NAMECALL                         R1 R1 K2 ["reportInvalidRequest"]
       11 CALL                             R1 1 0
       12 LOADB                            R1 0
       13 RETURN                           R1 1
       14 GETIMPORT                        R1 K5 [table.clone]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [table.clone]
       20 GETTABLEKS                       R3 R0 K6 ["anchorWidgetUri"]
       22 CALL                             R2 1 1
       23 SETTABLEKS                       R2 R1 K6 ["anchorWidgetUri"]
       25 GETUPVAL                         R2 1
       26 GETTABLEKS                       R2 R2 K7 ["activeRequest"]
       28 JUMPIFNOT                        R2 ; [+5]
       29 GETUPVAL                         R2 1
       30 LOADK                            R4 K8 ["cancelled"]
       31 NAMECALL                         R2 R2 K9 ["completeRequest"]
       33 CALL                             R2 2 0
       34 GETIMPORT                        R2 K11 [workspace]
       36 GETTABLEKS                       R2 R2 K12 ["Terrain"]
       38 JUMPIFNOTEQKNIL                  R2 ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 FASTCALL2K                       ASSERT R4 K13 ; [+4]
       44 LOADK                            R5 K13 ["Workspace must contain Terrain"]
       45 GETIMPORT                        R3 K15 [assert]
       47 CALL                             R3 2 0
       48 NEWCLOSURE                       R4 P0
       49 CAPTURE                          UPVAL U2
       50 CAPTURE                          VAL R2
       51 FASTPCALL                        pcall 1 ; [+2]
       52 GETIMPORT                        R3 K17 [pcall]
       54 CALL                             R3 1 2
       55 JUMPIF                           R3 ; [+6]
       56 GETIMPORT                        R5 K19 [table.freeze]
       58 NEWTABLE                         R6 0 0
       60 CALL                             R5 1 1
       61 MOVE                             R4 R5
       62 GETUPVAL                         R5 1
       63 SETTABLEKS                       R1 R5 K7 ["activeRequest"]
       65 GETUPVAL                         R5 1
       66 SETTABLEKS                       R4 R5 K20 ["activeCatalog"]
       68 GETUPVAL                         R5 1
       69 GETTABLEKS                       R5 R5 K1 ["telemetry"]
       71 MOVE                             R7 R1
       72 MOVE                             R8 R4
       73 GETUPVAL                         R9 1
       74 GETTABLEKS                       R9 R9 K21 ["state"]
       76 GETTABLEKS                       R9 R9 K22 ["viewType"]
       78 GETUPVAL                         R10 1
       79 GETTABLEKS                       R10 R10 K21 ["state"]
       81 GETTABLEKS                       R10 R10 K23 ["sortType"]
       83 NAMECALL                         R5 R5 K24 ["beginRequest"]
       85 CALL                             R5 5 0
       86 JUMPIF                           R3 ; [+6]
       87 GETUPVAL                         R5 1
       88 GETTABLEKS                       R5 R5 K1 ["telemetry"]
       90 NAMECALL                         R5 R5 K25 ["recordCatalogReadFailure"]
       92 CALL                             R5 1 0
       93 GETUPVAL                         R5 1
       94 DUPTABLE                         R7 K28 [{"catalog", "request"}]
       95 SETTABLEKS                       R4 R7 K26 ["catalog"]
       97 SETTABLEKS                       R1 R7 K27 ["request"]
       99 NAMECALL                         R5 R5 K29 ["setState"]
      101 CALL                             R5 2 0
      102 GETUPVAL                         R5 1
      103 GETTABLEKS                       R5 R5 K30 ["props"]
      105 GETTABLEKS                       R5 R5 K31 ["onRequestOpened"]
      107 CALL                             R5 0 0
      108 LOADB                            R5 1
      109 RETURN                           R5 1

PROTO_17:
        0 DUPTABLE                         R4 K9 [{[1], ["refreshKey"] = 0, ["request"] = False, ["sortType"] = "recentlyUsed", ["viewType"] = "grid"}]
        1 GETIMPORT                        R5 K12 [table.freeze]
        3 NEWTABLE                         R6 0 0
        5 CALL                             R5 1 1
        6 SETTABLEKS                       R5 R4 K0 ["catalog"]
        8 NAMECALL                         R2 R0 K13 ["setState"]
       10 CALL                             R2 2 0
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K14 ["new"]
       14 GETTABLEKS                       R3 R1 K15 ["telemetry"]
       16 CALL                             R2 1 1
       17 SETTABLEKS                       R2 R0 K15 ["telemetry"]
       19 GETUPVAL                         R2 1
       20 CALL                             R2 0 1
       21 JUMPIFNOT                        R2 ; [+26]
       22 GETIMPORT                        R2 K17 [Instance.new]
       24 LOADK                            R3 K18 ["Frame"]
       25 CALL                             R2 1 1
       26 LOADK                            R3 K19 ["NestedPopoverOverlay"]
       27 SETTABLEKS                       R3 R2 K20 ["Name"]
       29 LOADN                            R3 1
       30 SETTABLEKS                       R3 R2 K21 ["BackgroundTransparency"]
       32 LOADN                            R3 0
       33 SETTABLEKS                       R3 R2 K22 ["BorderSizePixel"]
       35 GETIMPORT                        R3 K25 [UDim2.fromScale]
       37 LOADN                            R4 1
       38 LOADN                            R5 1
       39 CALL                             R3 2 1
       40 SETTABLEKS                       R3 R2 K26 ["Size"]
       42 SETTABLEKS                       R2 R0 K27 ["nestedPopoverOverlay"]
       44 NEWCLOSURE                       R3 P0
       45 CAPTURE                          VAL R2
       46 SETTABLEKS                       R3 R0 K28 ["setPickerContainer"]
       48 GETUPVAL                         R2 2
       49 GETTABLEKS                       R2 R2 K14 ["new"]
       51 GETUPVAL                         R3 3
       52 GETTABLEKS                       R3 R3 K29 ["MATERIAL_PICKER_CPC_ID"]
       54 GETTABLEKS                       R4 R1 K30 ["hostService"]
       56 CALL                             R2 2 1
       57 SETTABLEKS                       R2 R0 K31 ["communication"]
       59 GETUPVAL                         R2 2
       60 GETTABLEKS                       R2 R2 K14 ["new"]
       62 GETUPVAL                         R3 3
       63 GETTABLEKS                       R3 R3 K32 ["CPC_ID"]
       65 GETTABLEKS                       R4 R1 K30 ["hostService"]
       67 CALL                             R2 2 1
       68 SETTABLEKS                       R2 R0 K33 ["catalogCommunication"]
       70 NEWCLOSURE                       R2 P1
       71 CAPTURE                          VAL R0
       72 CAPTURE                          UPVAL U3
       73 SETTABLEKS                       R2 R0 K34 ["onCatalogChanged"]
       75 NEWCLOSURE                       R2 P2
       76 CAPTURE                          VAL R0
       77 SETTABLEKS                       R2 R0 K35 ["onCatalogRead"]
       79 NEWCLOSURE                       R2 P3
       80 CAPTURE                          VAL R0
       81 SETTABLEKS                       R2 R0 K36 ["onCatalogReadFailed"]
       83 NEWCLOSURE                       R2 P4
       84 CAPTURE                          VAL R0
       85 SETTABLEKS                       R2 R0 K37 ["onSearchUsed"]
       87 NEWCLOSURE                       R2 P5
       88 CAPTURE                          VAL R0
       89 SETTABLEKS                       R2 R0 K38 ["onSearchNoResults"]
       91 NEWCLOSURE                       R2 P6
       92 CAPTURE                          VAL R0
       93 SETTABLEKS                       R2 R0 K39 ["onQuickAddOpened"]
       95 NEWCLOSURE                       R2 P7
       96 CAPTURE                          VAL R0
       97 SETTABLEKS                       R2 R0 K40 ["onQuickAddResult"]
       99 NEWCLOSURE                       R2 P8
      100 CAPTURE                          VAL R0
      101 SETTABLEKS                       R2 R0 K41 ["onSlotCreated"]
      103 NEWCLOSURE                       R2 P9
      104 CAPTURE                          VAL R0
      105 SETTABLEKS                       R2 R0 K42 ["onInvalidSourceChanged"]
      107 NEWCLOSURE                       R2 P10
      108 CAPTURE                          VAL R0
      109 CAPTURE                          VAL R1
      110 SETTABLEKS                       R2 R0 K43 ["onEditSlot"]
      112 NEWCLOSURE                       R2 P11
      113 CAPTURE                          VAL R0
      114 SETTABLEKS                       R2 R0 K44 ["onSlotSelected"]
      116 NEWCLOSURE                       R2 P12
      117 CAPTURE                          VAL R0
      118 SETTABLEKS                       R2 R0 K45 ["onPressedOutside"]
      120 NEWCLOSURE                       R2 P13
      121 CAPTURE                          VAL R0
      122 SETTABLEKS                       R2 R0 K46 ["onSortTypeChanged"]
      124 NEWCLOSURE                       R2 P14
      125 CAPTURE                          VAL R0
      126 SETTABLEKS                       R2 R0 K47 ["onViewTypeChanged"]
      128 GETTABLEKS                       R2 R0 K31 ["communication"]
      130 GETUPVAL                         R4 3
      131 GETTABLEKS                       R4 R4 K48 ["CPC_CALLBACKS"]
      133 GETTABLEKS                       R4 R4 K49 ["OPEN_MATERIAL_PICKER"]
      135 NEWCLOSURE                       R5 P15
      136 CAPTURE                          UPVAL U4
      137 CAPTURE                          VAL R0
      138 CAPTURE                          UPVAL U5
      139 NAMECALL                         R2 R2 K50 ["OnInvoke"]
      141 CALL                             R2 3 0
      142 RETURN                           R0 0

PROTO_18:
        0 DUPTABLE                         R3 K4 [{[1], ["outcome"] = "invalidSourceChanged", ["invalidSourceSelected"]}]
        1 GETTABLEKS                       R4 R1 K0 ["requestId"]
        3 SETTABLEKS                       R4 R3 K0 ["requestId"]
        5 SETTABLEKS                       R2 R3 K3 ["invalidSourceSelected"]
        7 GETTABLEKS                       R4 R0 K5 ["communication"]
        9 GETUPVAL                         R6 0
       10 GETTABLEKS                       R6 R6 K6 ["CPC_EVENTS"]
       12 GETTABLEKS                       R6 R6 K7 ["MATERIAL_PICKER_RESPONSE"]
       14 MOVE                             R7 R3
       15 NAMECALL                         R4 R4 K8 ["Fire"]
       17 CALL                             R4 3 0
       18 RETURN                           R0 0

PROTO_19:
        0 GETTABLEKS                       R2 R0 K0 ["activeRequest"]
        2 JUMPIFEQKNIL                     R2 ; [+4]
        4 GETTABLEKS                       R3 R2 K1 ["allowInvalidSource"]
        6 JUMPIF                           R3 ; [+1]
        7 RETURN                           R0 0
        8 GETIMPORT                        R3 K4 [table.clone]
       10 MOVE                             R4 R2
       11 CALL                             R3 1 1
       12 SETTABLEKS                       R1 R3 K5 ["invalidSourceSelected"]
       14 SETTABLEKS                       R3 R0 K0 ["activeRequest"]
       16 DUPTABLE                         R6 K7 [{"request"}]
       17 SETTABLEKS                       R3 R6 K6 ["request"]
       19 NAMECALL                         R4 R0 K8 ["setState"]
       21 CALL                             R4 2 0
       22 MOVE                             R6 R2
       23 MOVE                             R7 R1
       24 NAMECALL                         R4 R0 K9 ["fireInvalidSourceResponse"]
       26 CALL                             R4 3 0
       27 RETURN                           R0 0

PROTO_20:
        0 JUMPIFEQKS                       R2 K0 ["slotCreated"] ; [+8]
        2 GETTABLEKS                       R4 R0 K1 ["telemetry"]
        4 MOVE                             R6 R2
        5 MOVE                             R7 R3
        6 NAMECALL                         R4 R4 K2 ["reportResponse"]
        8 CALL                             R4 3 0
        9 GETTABLEKS                       R4 R0 K3 ["communication"]
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K4 ["CPC_EVENTS"]
       14 GETTABLEKS                       R6 R6 K5 ["MATERIAL_PICKER_RESPONSE"]
       16 DUPTABLE                         R7 K9 [{"requestId", "outcome", "slotIndex"}]
       17 GETTABLEKS                       R8 R1 K6 ["requestId"]
       19 SETTABLEKS                       R8 R7 K6 ["requestId"]
       21 SETTABLEKS                       R2 R7 K7 ["outcome"]
       23 SETTABLEKS                       R3 R7 K8 ["slotIndex"]
       25 NAMECALL                         R4 R4 K10 ["Fire"]
       27 CALL                             R4 3 0
       28 RETURN                           R0 0

PROTO_21:
        0 DUPTABLE                         R1 K2 [{"refreshKey", "request"}]
        1 GETTABLEKS                       R3 R0 K0 ["refreshKey"]
        3 ADDK                             R2 R3 K3 [1]
        4 SETTABLEKS                       R2 R1 K0 ["refreshKey"]
        6 GETUPVAL                         R2 0
        7 SETTABLEKS                       R2 R1 K1 ["request"]
        9 RETURN                           R1 1

PROTO_22:
        0 GETTABLEKS                       R2 R0 K0 ["activeRequest"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 GETIMPORT                        R3 K3 [table.clone]
        7 MOVE                             R4 R2
        8 CALL                             R3 1 1
        9 LOADB                            R4 0
       10 SETTABLEKS                       R4 R3 K4 ["invalidSourceSelected"]
       12 SETTABLEKS                       R1 R3 K5 ["selectedSlotIndex"]
       14 SETTABLEKS                       R3 R0 K0 ["activeRequest"]
       16 GETTABLEKS                       R4 R0 K6 ["telemetry"]
       18 NAMECALL                         R4 R4 K7 ["recordSlotCreated"]
       20 CALL                             R4 1 0
       21 NEWCLOSURE                       R6 P0
       22 CAPTURE                          VAL R3
       23 NAMECALL                         R4 R0 K8 ["setState"]
       25 CALL                             R4 2 0
       26 MOVE                             R6 R2
       27 LOADK                            R7 K9 ["slotCreated"]
       28 MOVE                             R8 R1
       29 NAMECALL                         R4 R0 K10 ["fireResponse"]
       31 CALL                             R4 4 0
       32 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R3 R0 K0 ["activeRequest"]
        2 JUMPIFNOTEQKNIL                  R3 ; [+2]
        4 RETURN                           R0 0
        5 LOADNIL                          R4
        6 SETTABLEKS                       R4 R0 K0 ["activeRequest"]
        8 DUPTABLE                         R6 K3 [{["request"] = False}]
        9 NAMECALL                         R4 R0 K4 ["setState"]
       11 CALL                             R4 2 0
       12 MOVE                             R6 R3
       13 MOVE                             R7 R1
       14 MOVE                             R8 R2
       15 NAMECALL                         R4 R0 K5 ["fireResponse"]
       17 CALL                             R4 4 0
       18 GETTABLEKS                       R4 R0 K6 ["props"]
       20 GETTABLEKS                       R4 R4 K7 ["onRequestCompleted"]
       22 CALL                             R4 0 0
       23 RETURN                           R0 0

PROTO_24:
        0 LOADK                            R3 K0 ["cancelled"]
        1 NAMECALL                         R1 R0 K1 ["completeRequest"]
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R2 R0 K0 ["activeRequest"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_26:
        0 DUPTABLE                         R1 K1 [{"refreshKey"}]
        1 GETTABLEKS                       R3 R0 K0 ["refreshKey"]
        3 ADDK                             R2 R3 K2 [1]
        4 SETTABLEKS                       R2 R1 K0 ["refreshKey"]
        6 RETURN                           R1 1

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["activeRequest"]
        2 JUMPIFNOT                        R1 ; [+4]
        3 DUPCLOSURE                       R3 K1 [PROTO_26]
        4 NAMECALL                         R1 R0 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_28:
        0 GETTABLEKS                       R1 R0 K0 ["activeRequest"]
        2 JUMPIFNOT                        R1 ; [+10]
        3 GETTABLEKS                       R1 R0 K0 ["activeRequest"]
        5 LOADNIL                          R2
        6 SETTABLEKS                       R2 R0 K0 ["activeRequest"]
        8 MOVE                             R4 R1
        9 LOADK                            R5 K1 ["cancelled"]
       10 NAMECALL                         R2 R0 K2 ["fireResponse"]
       12 CALL                             R2 3 0
       13 GETTABLEKS                       R1 R0 K3 ["communication"]
       15 NAMECALL                         R1 R1 K4 ["cleanup"]
       17 CALL                             R1 1 0
       18 GETTABLEKS                       R1 R0 K5 ["catalogCommunication"]
       20 NAMECALL                         R1 R1 K4 ["cleanup"]
       22 CALL                             R1 1 0
       23 GETTABLEKS                       R1 R0 K6 ["nestedPopoverOverlay"]
       25 JUMPIFNOT                        R1 ; [+5]
       26 GETTABLEKS                       R1 R0 K6 ["nestedPopoverOverlay"]
       28 NAMECALL                         R1 R1 K7 ["Destroy"]
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_29:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["request"]
        4 JUMPIF                           R1 ; [+13]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["createElement"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["Fragment"]
       11 LOADNIL                          R4
       12 GETTABLEKS                       R5 R0 K4 ["props"]
       14 GETTABLEKS                       R5 R5 K5 ["children"]
       16 CALL                             R2 3 -1
       17 RETURN                           R2 -1
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K2 ["createElement"]
       21 GETUPVAL                         R3 1
       22 DUPTABLE                         R4 K24 [{"hostService", "initialCatalog", "onCatalogRead", "onCatalogReadFailed", "onCatalogChanged", "onEditSlot", "onInvalidSourceChanged", "onQuickAddOpened", "onQuickAddResult", "onSlotCreated", "onSlotSelected", "onSearchNoResults", "onSearchUsed", "onSortTypeChanged", "onViewTypeChanged", "refreshKey", "request", "sortType", "viewType"}]
       23 GETTABLEKS                       R5 R0 K4 ["props"]
       25 GETTABLEKS                       R5 R5 K6 ["hostService"]
       27 SETTABLEKS                       R5 R4 K6 ["hostService"]
       29 GETTABLEKS                       R5 R0 K0 ["state"]
       31 GETTABLEKS                       R5 R5 K25 ["catalog"]
       33 SETTABLEKS                       R5 R4 K7 ["initialCatalog"]
       35 GETTABLEKS                       R5 R0 K8 ["onCatalogRead"]
       37 SETTABLEKS                       R5 R4 K8 ["onCatalogRead"]
       39 GETTABLEKS                       R5 R0 K9 ["onCatalogReadFailed"]
       41 SETTABLEKS                       R5 R4 K9 ["onCatalogReadFailed"]
       43 GETTABLEKS                       R5 R0 K10 ["onCatalogChanged"]
       45 SETTABLEKS                       R5 R4 K10 ["onCatalogChanged"]
       47 GETTABLEKS                       R5 R0 K11 ["onEditSlot"]
       49 SETTABLEKS                       R5 R4 K11 ["onEditSlot"]
       51 GETTABLEKS                       R5 R0 K12 ["onInvalidSourceChanged"]
       53 SETTABLEKS                       R5 R4 K12 ["onInvalidSourceChanged"]
       55 GETTABLEKS                       R5 R0 K13 ["onQuickAddOpened"]
       57 SETTABLEKS                       R5 R4 K13 ["onQuickAddOpened"]
       59 GETTABLEKS                       R5 R0 K14 ["onQuickAddResult"]
       61 SETTABLEKS                       R5 R4 K14 ["onQuickAddResult"]
       63 GETTABLEKS                       R5 R0 K15 ["onSlotCreated"]
       65 SETTABLEKS                       R5 R4 K15 ["onSlotCreated"]
       67 GETTABLEKS                       R5 R0 K16 ["onSlotSelected"]
       69 SETTABLEKS                       R5 R4 K16 ["onSlotSelected"]
       71 GETTABLEKS                       R5 R0 K17 ["onSearchNoResults"]
       73 SETTABLEKS                       R5 R4 K17 ["onSearchNoResults"]
       75 GETTABLEKS                       R5 R0 K18 ["onSearchUsed"]
       77 SETTABLEKS                       R5 R4 K18 ["onSearchUsed"]
       79 GETTABLEKS                       R5 R0 K19 ["onSortTypeChanged"]
       81 SETTABLEKS                       R5 R4 K19 ["onSortTypeChanged"]
       83 GETTABLEKS                       R5 R0 K20 ["onViewTypeChanged"]
       85 SETTABLEKS                       R5 R4 K20 ["onViewTypeChanged"]
       87 GETTABLEKS                       R5 R0 K0 ["state"]
       89 GETTABLEKS                       R5 R5 K21 ["refreshKey"]
       91 SETTABLEKS                       R5 R4 K21 ["refreshKey"]
       93 SETTABLEKS                       R1 R4 K1 ["request"]
       95 GETTABLEKS                       R5 R0 K0 ["state"]
       97 GETTABLEKS                       R5 R5 K22 ["sortType"]
       99 SETTABLEKS                       R5 R4 K22 ["sortType"]
      101 GETTABLEKS                       R5 R0 K0 ["state"]
      103 GETTABLEKS                       R5 R5 K23 ["viewType"]
      105 SETTABLEKS                       R5 R4 K23 ["viewType"]
      107 CALL                             R2 2 1
      108 GETUPVAL                         R3 0
      109 GETTABLEKS                       R3 R3 K2 ["createElement"]
      111 GETUPVAL                         R4 2
      112 GETTABLEKS                       R4 R4 K26 ["Root"]
      114 DUPTABLE                         R5 K29 [{["isOpen"] = True}]
      115 DUPTABLE                         R6 K32 [{"Anchor", "Content"}]
      116 GETUPVAL                         R7 0
      117 GETTABLEKS                       R7 R7 K2 ["createElement"]
      119 GETUPVAL                         R8 2
      120 GETTABLEKS                       R8 R8 K30 ["Anchor"]
      122 DUPTABLE                         R9 K34 [{"anchorRef"}]
      123 GETTABLEKS                       R10 R1 K35 ["anchorWidgetUri"]
      125 SETTABLEKS                       R10 R9 K33 ["anchorRef"]
      127 CALL                             R7 2 1
      128 SETTABLEKS                       R7 R6 K30 ["Anchor"]
      130 GETUPVAL                         R7 0
      131 GETTABLEKS                       R7 R7 K2 ["createElement"]
      133 GETUPVAL                         R8 2
      134 GETTABLEKS                       R8 R8 K31 ["Content"]
      136 DUPTABLE                         R9 K42 [{["align"], ["hasArrow"] = False, ["isFocusable"] = True, ["onPressedOutside"], ["side"]}]
      137 GETUPVAL                         R10 3
      138 GETTABLEKS                       R10 R10 K43 ["Start"]
      140 SETTABLEKS                       R10 R9 K36 ["align"]
      142 GETTABLEKS                       R10 R0 K40 ["onPressedOutside"]
      144 SETTABLEKS                       R10 R9 K40 ["onPressedOutside"]
      146 GETUPVAL                         R10 4
      147 GETTABLEKS                       R10 R10 K44 ["Bottom"]
      149 SETTABLEKS                       R10 R9 K41 ["side"]
      151 DUPTABLE                         R10 K46 [{"Picker"}]
      152 GETUPVAL                         R11 0
      153 GETTABLEKS                       R11 R11 K2 ["createElement"]
      155 GETUPVAL                         R12 5
      156 DUPTABLE                         R13 K49 [{"Size", "ref"}]
      157 GETIMPORT                        R14 K52 [UDim2.fromOffset]
      159 LOADN                            R15 272
      160 LOADN                            R16 340
      161 CALL                             R14 2 1
      162 SETTABLEKS                       R14 R13 K47 ["Size"]
      164 GETTABLEKS                       R14 R0 K53 ["setPickerContainer"]
      166 SETTABLEKS                       R14 R13 K48 ["ref"]
      168 DUPTABLE                         R14 K54 [{"Content"}]
      169 GETUPVAL                         R16 6
      170 CALL                             R16 0 1
      171 JUMPIFNOT                        R16 ; [+14]
      172 GETUPVAL                         R15 0
      173 GETTABLEKS                       R15 R15 K2 ["createElement"]
      175 GETUPVAL                         R16 7
      176 DUPTABLE                         R17 K56 [{"gui"}]
      177 GETTABLEKS                       R18 R0 K57 ["nestedPopoverOverlay"]
      179 SETTABLEKS                       R18 R17 K55 ["gui"]
      181 DUPTABLE                         R18 K54 [{"Content"}]
      182 SETTABLEKS                       R2 R18 K31 ["Content"]
      184 CALL                             R15 3 1
      185 JUMP                             ; [+1]
      186 MOVE                             R15 R2
      187 SETTABLEKS                       R15 R14 K31 ["Content"]
      189 CALL                             R11 3 1
      190 SETTABLEKS                       R11 R10 K45 ["Picker"]
      192 CALL                             R7 3 1
      193 SETTABLEKS                       R7 R6 K31 ["Content"]
      195 CALL                             R3 3 -1
      196 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["MaterialPicker"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Analytics"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["TerrainPalette"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R2 K12 ["OverlayProvider"]
       44 GETTABLEKS                       R7 R2 K13 ["Popover"]
       46 GETTABLEKS                       R8 R2 K14 ["Enums"]
       48 GETTABLEKS                       R8 R8 K15 ["PopoverAlign"]
       50 GETTABLEKS                       R9 R2 K14 ["Enums"]
       52 GETTABLEKS                       R9 R9 K16 ["PopoverSide"]
       54 GETTABLEKS                       R10 R2 K17 ["View"]
       56 GETIMPORT                        R11 K5 [require]
       58 GETTABLEKS                       R12 R0 K6 ["Packages"]
       60 GETTABLEKS                       R12 R12 K18 ["SharedPluginConstants"]
       62 CALL                             R11 1 1
       63 GETTABLEKS                       R11 R11 K19 ["TERRAIN"]
       65 GETIMPORT                        R12 K5 [require]
       67 GETTABLEKS                       R13 R0 K20 ["Src"]
       69 GETTABLEKS                       R13 R13 K21 ["Components"]
       71 GETTABLEKS                       R13 R13 K22 ["TerrainMaterialPickerContent"]
       73 CALL                             R12 1 1
       74 GETIMPORT                        R13 K5 [require]
       76 GETTABLEKS                       R14 R0 K20 ["Src"]
       78 GETTABLEKS                       R14 R14 K23 ["Types"]
       80 CALL                             R13 1 1
       81 GETIMPORT                        R14 K5 [require]
       83 GETTABLEKS                       R15 R0 K20 ["Src"]
       85 GETTABLEKS                       R15 R15 K24 ["Util"]
       87 GETTABLEKS                       R15 R15 K25 ["TerrainMaterialTelemetry"]
       89 CALL                             R14 1 1
       90 GETIMPORT                        R15 K5 [require]
       92 GETTABLEKS                       R16 R0 K20 ["Src"]
       94 GETTABLEKS                       R16 R16 K26 ["Flags"]
       96 GETTABLEKS                       R16 R16 K27 ["getFFlagMaterialPickerNestedPopoverOverlay"]
       98 CALL                             R15 1 1
       99 GETTABLEKS                       R16 R3 K24 ["Util"]
      101 GETTABLEKS                       R16 R16 K28 ["CrossPluginCommunication"]
      103 GETTABLEKS                       R17 R5 K29 ["TerrainMaterialPickerProtocol"]
      105 GETTABLEKS                       R18 R4 K30 ["PureComponent"]
      107 LOADK                            R20 K31 ["TerrainMaterialPickerController"]
      108 NAMECALL                         R18 R18 K32 ["extend"]
      110 CALL                             R18 2 1
      111 DUPCLOSURE                       R19 K33 [PROTO_17]
      112 CAPTURE                          VAL R14
      113 CAPTURE                          VAL R15
      114 CAPTURE                          VAL R16
      115 CAPTURE                          VAL R11
      116 CAPTURE                          VAL R17
      117 CAPTURE                          VAL R5
      118 SETTABLEKS                       R19 R18 K34 ["init"]
      120 DUPCLOSURE                       R19 K35 [PROTO_18]
      121 CAPTURE                          VAL R11
      122 SETTABLEKS                       R19 R18 K36 ["fireInvalidSourceResponse"]
      124 DUPCLOSURE                       R19 K37 [PROTO_19]
      125 SETTABLEKS                       R19 R18 K38 ["setInvalidSourceSelected"]
      127 DUPCLOSURE                       R19 K39 [PROTO_20]
      128 CAPTURE                          VAL R11
      129 SETTABLEKS                       R19 R18 K40 ["fireResponse"]
      131 DUPCLOSURE                       R19 K41 [PROTO_22]
      132 SETTABLEKS                       R19 R18 K42 ["slotCreated"]
      134 DUPCLOSURE                       R19 K43 [PROTO_23]
      135 SETTABLEKS                       R19 R18 K44 ["completeRequest"]
      137 DUPCLOSURE                       R19 K45 [PROTO_24]
      138 SETTABLEKS                       R19 R18 K46 ["cancel"]
      140 DUPCLOSURE                       R19 K47 [PROTO_25]
      141 SETTABLEKS                       R19 R18 K48 ["hasActiveRequest"]
      143 DUPCLOSURE                       R19 K49 [PROTO_27]
      144 SETTABLEKS                       R19 R18 K50 ["refresh"]
      146 DUPCLOSURE                       R19 K51 [PROTO_28]
      147 SETTABLEKS                       R19 R18 K52 ["willUnmount"]
      149 DUPCLOSURE                       R19 K53 [PROTO_29]
      150 CAPTURE                          VAL R4
      151 CAPTURE                          VAL R12
      152 CAPTURE                          VAL R7
      153 CAPTURE                          VAL R8
      154 CAPTURE                          VAL R9
      155 CAPTURE                          VAL R10
      156 CAPTURE                          VAL R15
      157 CAPTURE                          VAL R6
      158 SETTABLEKS                       R19 R18 K54 ["render"]
      160 RETURN                           R18 1
