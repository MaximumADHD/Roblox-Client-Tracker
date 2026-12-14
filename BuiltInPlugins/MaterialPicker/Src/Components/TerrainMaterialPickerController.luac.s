PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["TerrainPalettePreferences"]
        2 NAMECALL                         R0 R0 K1 ["GetSetting"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["TerrainPalettePreferences"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["SetSetting"]
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["Parent"]
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["catalogCommunication"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["CPC_EVENTS"]
        6 GETTABLEKS                       R2 R2 K2 ["CATALOG_CHANGED"]
        8 NAMECALL                         R0 R0 K3 ["Fire"]
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["telemetry"]
        3 NAMECALL                         R0 R0 K1 ["recordCatalogReadFailure"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["telemetry"]
        3 NAMECALL                         R0 R0 K1 ["recordSearchUsed"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["telemetry"]
        3 NAMECALL                         R0 R0 K1 ["recordSearchNoResults"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["telemetry"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["beginQuickAdd"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_9:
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

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["slotCreated"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["setInvalidSourceSelected"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_12:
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

PROTO_13:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["selected"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["completeRequest"]
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["cancel"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["telemetry"]
        3 GETTABLEKS                       R3 R0 K1 ["sortType"]
        5 NAMECALL                         R1 R1 K2 ["setSortType"]
        7 CALL                             R1 2 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["telemetry"]
       11 GETTABLEKS                       R3 R0 K3 ["viewType"]
       13 NAMECALL                         R1 R1 K4 ["setViewType"]
       15 CALL                             R1 2 0
       16 GETUPVAL                         R1 0
       17 MOVE                             R3 R0
       18 NAMECALL                         R1 R1 K5 ["setState"]
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_16:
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

PROTO_17:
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

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TerrainMaterialCatalog"]
        3 GETTABLEKS                       R0 R0 K1 ["read"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_19:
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

PROTO_20:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+23]
        3 GETTABLEKS                       R2 R1 K0 ["plugin"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["new"]
        8 JUMPIFEQKNIL                     R2 ; [+11]
       10 DUPTABLE                         R4 K4 [{"read", "write"}]
       11 NEWCLOSURE                       R5 P0
       12 CAPTURE                          VAL R2
       13 SETTABLEKS                       R5 R4 K2 ["read"]
       15 NEWCLOSURE                       R5 P1
       16 CAPTURE                          VAL R2
       17 SETTABLEKS                       R5 R4 K3 ["write"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R4
       21 GETTABLEKS                       R5 R1 K5 ["hostService"]
       23 CALL                             R3 2 1
       24 SETTABLEKS                       R3 R0 K6 ["preferences"]
       26 GETUPVAL                         R3 0
       27 CALL                             R3 0 1
       28 JUMPIFNOT                        R3 ; [+6]
       29 GETTABLEKS                       R2 R0 K6 ["preferences"]
       31 GETTABLEKS                       R2 R2 K7 ["get"]
       33 CALL                             R2 0 1
       34 JUMP                             ; [+1]
       35 DUPTABLE                         R2 K12 [{["sortType"] = "recentlyUsed", ["viewType"] = "grid"}]
       36 DUPTABLE                         R5 K18 [{["catalog"], ["refreshKey"] = 0, ["request"] = False, ["sortType"], ["viewType"]}]
       37 GETIMPORT                        R6 K21 [table.freeze]
       39 NEWTABLE                         R7 0 0
       41 CALL                             R6 1 1
       42 SETTABLEKS                       R6 R5 K13 ["catalog"]
       44 GETTABLEKS                       R6 R2 K8 ["sortType"]
       46 SETTABLEKS                       R6 R5 K8 ["sortType"]
       48 GETTABLEKS                       R6 R2 K10 ["viewType"]
       50 SETTABLEKS                       R6 R5 K10 ["viewType"]
       52 NAMECALL                         R3 R0 K22 ["setState"]
       54 CALL                             R3 2 0
       55 GETUPVAL                         R3 2
       56 GETTABLEKS                       R3 R3 K1 ["new"]
       58 GETTABLEKS                       R4 R1 K23 ["telemetry"]
       60 CALL                             R3 1 1
       61 SETTABLEKS                       R3 R0 K23 ["telemetry"]
       63 GETUPVAL                         R3 3
       64 CALL                             R3 0 1
       65 JUMPIFNOT                        R3 ; [+26]
       66 GETIMPORT                        R3 K25 [Instance.new]
       68 LOADK                            R4 K26 ["Frame"]
       69 CALL                             R3 1 1
       70 LOADK                            R4 K27 ["NestedPopoverOverlay"]
       71 SETTABLEKS                       R4 R3 K28 ["Name"]
       73 LOADN                            R4 1
       74 SETTABLEKS                       R4 R3 K29 ["BackgroundTransparency"]
       76 LOADN                            R4 0
       77 SETTABLEKS                       R4 R3 K30 ["BorderSizePixel"]
       79 GETIMPORT                        R4 K33 [UDim2.fromScale]
       81 LOADN                            R5 1
       82 LOADN                            R6 1
       83 CALL                             R4 2 1
       84 SETTABLEKS                       R4 R3 K34 ["Size"]
       86 SETTABLEKS                       R3 R0 K35 ["nestedPopoverOverlay"]
       88 NEWCLOSURE                       R4 P2
       89 CAPTURE                          VAL R3
       90 SETTABLEKS                       R4 R0 K36 ["setPickerContainer"]
       92 GETUPVAL                         R3 4
       93 GETTABLEKS                       R3 R3 K1 ["new"]
       95 GETUPVAL                         R4 5
       96 GETTABLEKS                       R4 R4 K37 ["MATERIAL_PICKER_CPC_ID"]
       98 GETTABLEKS                       R5 R1 K5 ["hostService"]
      100 CALL                             R3 2 1
      101 SETTABLEKS                       R3 R0 K38 ["communication"]
      103 GETUPVAL                         R3 4
      104 GETTABLEKS                       R3 R3 K1 ["new"]
      106 GETUPVAL                         R4 5
      107 GETTABLEKS                       R4 R4 K39 ["CPC_ID"]
      109 GETTABLEKS                       R5 R1 K5 ["hostService"]
      111 CALL                             R3 2 1
      112 SETTABLEKS                       R3 R0 K40 ["catalogCommunication"]
      114 NEWCLOSURE                       R3 P3
      115 CAPTURE                          VAL R0
      116 CAPTURE                          UPVAL U5
      117 SETTABLEKS                       R3 R0 K41 ["onCatalogChanged"]
      119 NEWCLOSURE                       R3 P4
      120 CAPTURE                          VAL R0
      121 SETTABLEKS                       R3 R0 K42 ["onCatalogRead"]
      123 NEWCLOSURE                       R3 P5
      124 CAPTURE                          VAL R0
      125 SETTABLEKS                       R3 R0 K43 ["onCatalogReadFailed"]
      127 NEWCLOSURE                       R3 P6
      128 CAPTURE                          VAL R0
      129 SETTABLEKS                       R3 R0 K44 ["onSearchUsed"]
      131 NEWCLOSURE                       R3 P7
      132 CAPTURE                          VAL R0
      133 SETTABLEKS                       R3 R0 K45 ["onSearchNoResults"]
      135 NEWCLOSURE                       R3 P8
      136 CAPTURE                          VAL R0
      137 SETTABLEKS                       R3 R0 K46 ["onQuickAddOpened"]
      139 NEWCLOSURE                       R3 P9
      140 CAPTURE                          VAL R0
      141 SETTABLEKS                       R3 R0 K47 ["onQuickAddResult"]
      143 NEWCLOSURE                       R3 P10
      144 CAPTURE                          VAL R0
      145 SETTABLEKS                       R3 R0 K48 ["onSlotCreated"]
      147 NEWCLOSURE                       R3 P11
      148 CAPTURE                          VAL R0
      149 SETTABLEKS                       R3 R0 K49 ["onInvalidSourceChanged"]
      151 NEWCLOSURE                       R3 P12
      152 CAPTURE                          VAL R0
      153 CAPTURE                          VAL R1
      154 SETTABLEKS                       R3 R0 K50 ["onEditSlot"]
      156 NEWCLOSURE                       R3 P13
      157 CAPTURE                          VAL R0
      158 SETTABLEKS                       R3 R0 K51 ["onSlotSelected"]
      160 NEWCLOSURE                       R3 P14
      161 CAPTURE                          VAL R0
      162 SETTABLEKS                       R3 R0 K52 ["onPressedOutside"]
      164 GETUPVAL                         R3 0
      165 CALL                             R3 0 1
      166 JUMPIFNOT                        R3 ; [+22]
      167 GETTABLEKS                       R3 R0 K6 ["preferences"]
      169 GETTABLEKS                       R3 R3 K53 ["setSortType"]
      171 SETTABLEKS                       R3 R0 K54 ["onSortTypeChanged"]
      173 GETTABLEKS                       R3 R0 K6 ["preferences"]
      175 GETTABLEKS                       R3 R3 K55 ["setViewType"]
      177 SETTABLEKS                       R3 R0 K56 ["onViewTypeChanged"]
      179 GETTABLEKS                       R3 R0 K6 ["preferences"]
      181 GETTABLEKS                       R3 R3 K57 ["subscribe"]
      183 NEWCLOSURE                       R4 P15
      184 CAPTURE                          VAL R0
      185 CALL                             R3 1 1
      186 SETTABLEKS                       R3 R0 K58 ["disconnectPreferences"]
      188 JUMP                             ; [+8]
      189 NEWCLOSURE                       R3 P16
      190 CAPTURE                          VAL R0
      191 SETTABLEKS                       R3 R0 K54 ["onSortTypeChanged"]
      193 NEWCLOSURE                       R3 P17
      194 CAPTURE                          VAL R0
      195 SETTABLEKS                       R3 R0 K56 ["onViewTypeChanged"]
      197 GETTABLEKS                       R3 R0 K38 ["communication"]
      199 GETUPVAL                         R5 5
      200 GETTABLEKS                       R5 R5 K59 ["CPC_CALLBACKS"]
      202 GETTABLEKS                       R5 R5 K60 ["OPEN_MATERIAL_PICKER"]
      204 NEWCLOSURE                       R6 P18
      205 CAPTURE                          UPVAL U6
      206 CAPTURE                          VAL R0
      207 CAPTURE                          UPVAL U7
      208 NAMECALL                         R3 R3 K61 ["OnInvoke"]
      210 CALL                             R3 3 0
      211 RETURN                           R0 0

PROTO_21:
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

PROTO_22:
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

PROTO_23:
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

PROTO_24:
        0 DUPTABLE                         R1 K2 [{"refreshKey", "request"}]
        1 GETTABLEKS                       R3 R0 K0 ["refreshKey"]
        3 ADDK                             R2 R3 K3 [1]
        4 SETTABLEKS                       R2 R1 K0 ["refreshKey"]
        6 GETUPVAL                         R2 0
        7 SETTABLEKS                       R2 R1 K1 ["request"]
        9 RETURN                           R1 1

PROTO_25:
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

PROTO_26:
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

PROTO_27:
        0 LOADK                            R3 K0 ["cancelled"]
        1 NAMECALL                         R1 R0 K1 ["completeRequest"]
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_28:
        0 GETTABLEKS                       R2 R0 K0 ["activeRequest"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_29:
        0 DUPTABLE                         R1 K1 [{"refreshKey"}]
        1 GETTABLEKS                       R3 R0 K0 ["refreshKey"]
        3 ADDK                             R2 R3 K2 [1]
        4 SETTABLEKS                       R2 R1 K0 ["refreshKey"]
        6 RETURN                           R1 1

PROTO_30:
        0 GETTABLEKS                       R1 R0 K0 ["activeRequest"]
        2 JUMPIFNOT                        R1 ; [+4]
        3 DUPCLOSURE                       R3 K1 [PROTO_29]
        4 NAMECALL                         R1 R0 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_31:
        0 GETTABLEKS                       R1 R0 K0 ["activeRequest"]
        2 JUMPIFNOT                        R1 ; [+10]
        3 GETTABLEKS                       R1 R0 K0 ["activeRequest"]
        5 LOADNIL                          R2
        6 SETTABLEKS                       R2 R0 K0 ["activeRequest"]
        8 MOVE                             R4 R1
        9 LOADK                            R5 K1 ["cancelled"]
       10 NAMECALL                         R2 R0 K2 ["fireResponse"]
       12 CALL                             R2 3 0
       13 GETUPVAL                         R1 0
       14 CALL                             R1 0 1
       15 JUMPIFNOT                        R1 ; [+8]
       16 GETTABLEKS                       R1 R0 K3 ["disconnectPreferences"]
       18 CALL                             R1 0 0
       19 GETTABLEKS                       R1 R0 K4 ["preferences"]
       21 GETTABLEKS                       R1 R1 K5 ["destroy"]
       23 CALL                             R1 0 0
       24 GETTABLEKS                       R1 R0 K6 ["communication"]
       26 NAMECALL                         R1 R1 K7 ["cleanup"]
       28 CALL                             R1 1 0
       29 GETTABLEKS                       R1 R0 K8 ["catalogCommunication"]
       31 NAMECALL                         R1 R1 K7 ["cleanup"]
       33 CALL                             R1 1 0
       34 GETTABLEKS                       R1 R0 K9 ["nestedPopoverOverlay"]
       36 JUMPIFNOT                        R1 ; [+5]
       37 GETTABLEKS                       R1 R0 K9 ["nestedPopoverOverlay"]
       39 NAMECALL                         R1 R1 K10 ["Destroy"]
       41 CALL                             R1 1 0
       42 RETURN                           R0 0

PROTO_32:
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
       96 GETTABLEKS                       R16 R16 K27 ["getFFlagTerrainPaletteViewSort"]
       98 CALL                             R15 1 1
       99 GETIMPORT                        R16 K5 [require]
      101 GETTABLEKS                       R17 R0 K20 ["Src"]
      103 GETTABLEKS                       R17 R17 K26 ["Flags"]
      105 GETTABLEKS                       R17 R17 K28 ["getFFlagMaterialPickerNestedPopoverOverlay"]
      107 CALL                             R16 1 1
      108 GETTABLEKS                       R17 R3 K24 ["Util"]
      110 GETTABLEKS                       R17 R17 K29 ["CrossPluginCommunication"]
      112 GETTABLEKS                       R18 R5 K30 ["TerrainPalettePreferences"]
      114 GETTABLEKS                       R19 R5 K31 ["TerrainMaterialPickerProtocol"]
      116 GETTABLEKS                       R20 R4 K32 ["PureComponent"]
      118 LOADK                            R22 K33 ["TerrainMaterialPickerController"]
      119 NAMECALL                         R20 R20 K34 ["extend"]
      121 CALL                             R20 2 1
      122 DUPCLOSURE                       R21 K35 [PROTO_20]
      123 CAPTURE                          VAL R15
      124 CAPTURE                          VAL R18
      125 CAPTURE                          VAL R14
      126 CAPTURE                          VAL R16
      127 CAPTURE                          VAL R17
      128 CAPTURE                          VAL R11
      129 CAPTURE                          VAL R19
      130 CAPTURE                          VAL R5
      131 SETTABLEKS                       R21 R20 K36 ["init"]
      133 DUPCLOSURE                       R21 K37 [PROTO_21]
      134 CAPTURE                          VAL R11
      135 SETTABLEKS                       R21 R20 K38 ["fireInvalidSourceResponse"]
      137 DUPCLOSURE                       R21 K39 [PROTO_22]
      138 SETTABLEKS                       R21 R20 K40 ["setInvalidSourceSelected"]
      140 DUPCLOSURE                       R21 K41 [PROTO_23]
      141 CAPTURE                          VAL R11
      142 SETTABLEKS                       R21 R20 K42 ["fireResponse"]
      144 DUPCLOSURE                       R21 K43 [PROTO_25]
      145 SETTABLEKS                       R21 R20 K44 ["slotCreated"]
      147 DUPCLOSURE                       R21 K45 [PROTO_26]
      148 SETTABLEKS                       R21 R20 K46 ["completeRequest"]
      150 DUPCLOSURE                       R21 K47 [PROTO_27]
      151 SETTABLEKS                       R21 R20 K48 ["cancel"]
      153 DUPCLOSURE                       R21 K49 [PROTO_28]
      154 SETTABLEKS                       R21 R20 K50 ["hasActiveRequest"]
      156 DUPCLOSURE                       R21 K51 [PROTO_30]
      157 SETTABLEKS                       R21 R20 K52 ["refresh"]
      159 DUPCLOSURE                       R21 K53 [PROTO_31]
      160 CAPTURE                          VAL R15
      161 SETTABLEKS                       R21 R20 K54 ["willUnmount"]
      163 DUPCLOSURE                       R21 K55 [PROTO_32]
      164 CAPTURE                          VAL R4
      165 CAPTURE                          VAL R12
      166 CAPTURE                          VAL R7
      167 CAPTURE                          VAL R8
      168 CAPTURE                          VAL R9
      169 CAPTURE                          VAL R10
      170 CAPTURE                          VAL R16
      171 CAPTURE                          VAL R6
      172 SETTABLEKS                       R21 R20 K56 ["render"]
      174 RETURN                           R20 1
