PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["EnumItem"] ; [+4]
        7 GETTABLEKS                       R1 R0 K3 ["Name"]
        9 RETURN                           R1 1
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K4 ["castPropertyValue"]
       13 MOVE                             R2 R0
       14 GETUPVAL                         R3 1
       15 CALL                             R1 2 1
       16 RETURN                           R1 1

PROTO_1:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R2
        3 LOADB                            R4 0
        4 JUMPIFEQKNIL                     R0 ; [+40]
        6 LOADB                            R4 1
        7 JUMPIFEQKNIL                     R1 ; [+37]
        9 FASTCALL1                        TYPEOF R0 ; [+3]
       10 MOVE                             R7 R0
       11 GETIMPORT                        R6 K1 [typeof]
       13 CALL                             R6 1 1
       14 JUMPIFNOTEQKS                    R6 K2 ["EnumItem"] ; [+4]
       16 GETTABLEKS                       R5 R0 K3 ["Name"]
       18 JUMP                             ; [+6]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K4 ["castPropertyValue"]
       22 MOVE                             R6 R0
       23 MOVE                             R7 R2
       24 CALL                             R5 2 1
       25 FASTCALL1                        TYPEOF R1 ; [+3]
       26 MOVE                             R8 R1
       27 GETIMPORT                        R7 K1 [typeof]
       29 CALL                             R7 1 1
       30 JUMPIFNOTEQKS                    R7 K2 ["EnumItem"] ; [+4]
       32 GETTABLEKS                       R6 R1 K3 ["Name"]
       34 JUMP                             ; [+6]
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K4 ["castPropertyValue"]
       38 MOVE                             R7 R1
       39 MOVE                             R8 R2
       40 CALL                             R6 2 1
       41 JUMPIFNOTEQ                      R5 R6 ; [+2]
       43 LOADB                            R4 0 +1
       44 LOADB                            R4 1
       45 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnPropertyChanged"]
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 FASTCALL1                        TYPE R1 ; [+3]
        7 MOVE                             R4 R1
        8 GETIMPORT                        R3 K2 [type]
       10 CALL                             R3 1 1
       11 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+9]
       13 JUMPIFEQKS                       R1 K4 [""] ; [+7]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K5 ["loadSchema"]
       18 MOVE                             R3 R1
       19 CALL                             R2 1 1
       20 JUMP                             ; [+1]
       21 LOADNIL                          R2
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K6 ["TABLE_PROPERTY"]
       28 MOVE                             R5 R1
       29 CALL                             R3 2 0
       30 JUMPIFEQKNIL                     R2 ; [+24]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K7 ["staleSearchInputs"]
       35 MOVE                             R4 R2
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K8 ["PropertyLookup"]
       39 CALL                             R3 2 3
       40 FORGPREP                         R3
       41 GETUPVAL                         R8 2
       42 GETTABLEKS                       R8 R8 K9 ["isBound"]
       44 MOVE                             R9 R7
       45 CALL                             R8 1 1
       46 JUMPIF                           R8 ; [+6]
       47 GETUPVAL                         R8 0
       48 GETTABLEKS                       R8 R8 K0 ["OnPropertyChanged"]
       50 MOVE                             R9 R7
       51 LOADNIL                          R10
       52 CALL                             R8 2 0
       53 FORGLOOP                         R3 2 ; [-13]
       55 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnPropertyChanged"]
        3 JUMPIFEQKNIL                     R0 ; [+7]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["OnPropertyChanged"]
        8 GETUPVAL                         R1 1
        9 LOADNIL                          R2
       10 CALL                             R0 2 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["build"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isBound"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R4 R1 K1 ["set"]
        7 JUMPIFNOT                        R4 ; [+8]
        8 JUMPIF                           R2 ; [+7]
        9 DUPTABLE                         R3 K5 [{["IsNonDefault"] = True, ["OnResetToDefault"]}]
       10 NEWCLOSURE                       R4 P0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R4 R3 K4 ["OnResetToDefault"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 DUPTABLE                         R4 K14 [{"key", "used", "wired", "group", "advanced", "unused", "label", "build"}]
       18 GETTABLEKS                       R5 R1 K6 ["key"]
       20 SETTABLEKS                       R5 R4 K6 ["key"]
       22 MOVE                             R5 R2
       23 JUMPIF                           R5 ; [+2]
       24 GETTABLEKS                       R5 R1 K1 ["set"]
       26 SETTABLEKS                       R5 R4 K7 ["used"]
       28 SETTABLEKS                       R2 R4 K8 ["wired"]
       30 GETTABLEKS                       R5 R1 K9 ["group"]
       32 SETTABLEKS                       R5 R4 K9 ["group"]
       34 GETTABLEKS                       R5 R1 K10 ["advanced"]
       36 SETTABLEKS                       R5 R4 K10 ["advanced"]
       38 GETTABLEKS                       R6 R1 K15 ["section"]
       40 GETUPVAL                         R7 2
       41 GETTABLEKS                       R7 R7 K16 ["UNUSED_SECTION"]
       43 JUMPIFEQ                         R6 R7 ; [+2]
       45 LOADB                            R5 0 +1
       46 LOADB                            R5 1
       47 SETTABLEKS                       R5 R4 K11 ["unused"]
       49 GETTABLEKS                       R5 R1 K12 ["label"]
       51 SETTABLEKS                       R5 R4 K12 ["label"]
       53 NEWCLOSURE                       R5 P1
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R3
       56 SETTABLEKS                       R5 R4 K13 ["build"]
       58 GETTABLEKS                       R5 R1 K15 ["section"]
       60 GETTABLEKS                       R5 R5 K17 ["id"]
       62 GETTABLEKS                       R6 R1 K9 ["group"]
       64 JUMPIFEQKNIL                     R6 ; [+17]
       66 GETUPVAL                         R6 3
       67 GETUPVAL                         R8 3
       68 GETTABLE                         R7 R8 R5
       69 JUMPIF                           R7 ; [+2]
       70 NEWTABLE                         R7 0 0
       72 SETTABLE                         R7 R6 R5
       73 GETUPVAL                         R8 3
       74 GETTABLE                         R7 R8 R5
       75 FASTCALL2                        TABLE_INSERT R7 R4 ; [+4]
       77 MOVE                             R8 R4
       78 GETIMPORT                        R6 K20 [table.insert]
       80 CALL                             R6 2 0
       81 RETURN                           R0 0
       82 GETUPVAL                         R6 4
       83 GETUPVAL                         R8 4
       84 GETTABLE                         R7 R8 R5
       85 JUMPIF                           R7 ; [+2]
       86 NEWTABLE                         R7 0 0
       88 SETTABLE                         R7 R6 R5
       89 GETUPVAL                         R8 4
       90 GETTABLE                         R7 R8 R5
       91 DUPTABLE                         R8 K23 [{"name", "row"}]
       92 SETTABLEKS                       R0 R8 K21 ["name"]
       94 SETTABLEKS                       R4 R8 K22 ["row"]
       96 FASTCALL2                        TABLE_INSERT R7 R8 ; [+3]
       98 GETIMPORT                        R6 K20 [table.insert]
      100 CALL                             R6 2 0
      101 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["nextProperty"]
        3 DUPTABLE                         R3 K9 [{"Name", "Label", "Type", "Value", "DefaultValue", "HidePin", "OnChanged", "ExtraProps"}]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["Name"]
        7 SETTABLEKS                       R4 R3 K1 ["Name"]
        9 SETTABLEKS                       R0 R3 K2 ["Label"]
       11 GETUPVAL                         R4 2
       12 GETTABLEKS                       R4 R4 K10 ["type"]
       14 JUMPIF                           R4 ; [+3]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K3 ["Type"]
       18 SETTABLEKS                       R4 R3 K3 ["Type"]
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R5 R5 K11 ["PropertyLookup"]
       23 GETUPVAL                         R6 1
       24 GETTABLEKS                       R6 R6 K1 ["Name"]
       26 GETTABLE                         R4 R5 R6
       27 SETTABLEKS                       R4 R3 K4 ["Value"]
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K4 ["Value"]
       32 SETTABLEKS                       R4 R3 K5 ["DefaultValue"]
       34 GETUPVAL                         R6 4
       35 GETUPVAL                         R7 1
       36 GETTABLEKS                       R7 R7 K1 ["Name"]
       38 GETTABLE                         R5 R6 R7
       39 NOT                              R4 R5
       40 SETTABLEKS                       R4 R3 K6 ["HidePin"]
       42 GETUPVAL                         R5 1
       43 GETTABLEKS                       R5 R5 K1 ["Name"]
       45 GETUPVAL                         R6 5
       46 GETTABLEKS                       R6 R6 K12 ["TABLE_PROPERTY"]
       48 JUMPIFNOTEQ                      R5 R6 ; [+3]
       50 GETUPVAL                         R4 6
       51 JUMP                             ; [+1]
       52 LOADNIL                          R4
       53 SETTABLEKS                       R4 R3 K7 ["OnChanged"]
       55 SETTABLEKS                       R1 R3 K8 ["ExtraProps"]
       57 CALL                             R2 1 -1
       58 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["nextProperty"]
        3 DUPTABLE                         R3 K6 [{"Name", "Label", "Type", "Value", "ExtraProps"}]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["Name"]
        7 SETTABLEKS                       R4 R3 K1 ["Name"]
        9 SETTABLEKS                       R0 R3 K2 ["Label"]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K3 ["Type"]
       14 SETTABLEKS                       R4 R3 K3 ["Type"]
       16 GETUPVAL                         R5 2
       17 JUMPIFEQKNIL                     R5 ; [+3]
       19 GETUPVAL                         R4 2
       20 JUMP                             ; [+3]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K7 ["default"]
       24 SETTABLEKS                       R4 R3 K4 ["Value"]
       26 SETTABLEKS                       R1 R3 K5 ["ExtraProps"]
       28 CALL                             R2 1 -1
       29 RETURN                           R2 -1

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["name"]
        2 GETTABLEKS                       R4 R1 K0 ["name"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R0 K0 ["id"]
        3 GETTABLE                         R2 R3 R4
        4 JUMPIF                           R2 ; [+2]
        5 NEWTABLE                         R2 0 0
        7 GETIMPORT                        R3 K3 [table.sort]
        9 MOVE                             R4 R2
       10 DUPCLOSURE                       R5 K4 [PROTO_8]
       11 CALL                             R3 2 0
       12 NEWTABLE                         R3 0 0
       14 MOVE                             R4 R2
       15 LOADNIL                          R5
       16 LOADNIL                          R6
       17 FORGPREP                         R4
       18 GETTABLEKS                       R11 R8 K5 ["row"]
       20 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       22 MOVE                             R10 R3
       23 GETIMPORT                        R9 K7 [table.insert]
       25 CALL                             R9 2 0
       26 FORGLOOP                         R4 2 ; [-9]
       28 GETUPVAL                         R5 1
       29 GETTABLEKS                       R6 R0 K0 ["id"]
       31 GETTABLE                         R4 R5 R6
       32 JUMPIF                           R4 ; [+2]
       33 NEWTABLE                         R4 0 0
       35 MOVE                             R5 R4
       36 LOADNIL                          R6
       37 LOADNIL                          R7
       38 FORGPREP                         R5
       39 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       41 MOVE                             R11 R3
       42 MOVE                             R12 R9
       43 GETIMPORT                        R10 K7 [table.insert]
       45 CALL                             R10 2 0
       46 FORGLOOP                         R5 2 ; [-8]
       48 DUPTABLE                         R5 K11 [{"info", "rows", "fixed"}]
       49 SETTABLEKS                       R0 R5 K8 ["info"]
       51 SETTABLEKS                       R3 R5 K9 ["rows"]
       53 SETTABLEKS                       R1 R5 K10 ["fixed"]
       55 RETURN                           R5 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["join"]
        3 MOVE                             R2 R0
        4 DUPTABLE                         R3 K5 [{["Collapsible"] = False, ["ResizableHorizontal"] = True}]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K6 ["CompositorNodeUtils"]
        9 GETTABLEKS                       R2 R2 K7 ["createPropertyHelpers"]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K8 ["useView"]
       16 GETTABLEKS                       R4 R0 K9 ["GraphPayload"]
       18 GETTABLEKS                       R4 R4 K10 ["id"]
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 3
       22 GETTABLEKS                       R4 R4 K11 ["useMemo"]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K12 ["nodeDefinition"]
       27 NEWTABLE                         R6 0 0
       29 CALL                             R4 2 1
       30 GETUPVAL                         R5 3
       31 GETTABLEKS                       R5 R5 K13 ["useCallback"]
       33 NEWCLOSURE                       R6 P0
       34 CAPTURE                          VAL R0
       35 CAPTURE                          UPVAL U4
       36 CAPTURE                          VAL R2
       37 NEWTABLE                         R7 0 3
       39 GETTABLEKS                       R8 R0 K14 ["OnPropertyChanged"]
       41 GETTABLEKS                       R9 R0 K15 ["PropertyLookup"]
       43 GETTABLEKS                       R10 R2 K16 ["isBound"]
       45 SETLIST                          R7 R8 3 [1]
       47 CALL                             R5 2 1
       48 GETTABLEKS                       R6 R0 K9 ["GraphPayload"]
       50 GETTABLEKS                       R6 R6 K17 ["valueInputPins"]
       52 JUMPIF                           R6 ; [+2]
       53 NEWTABLE                         R6 0 0
       55 NEWTABLE                         R7 0 0
       57 MOVE                             R8 R6
       58 LOADNIL                          R9
       59 LOADNIL                          R10
       60 FORGPREP                         R8
       61 GETTABLEKS                       R13 R12 K18 ["Name"]
       63 LOADB                            R14 1
       64 SETTABLE                         R14 R7 R13
       65 FORGLOOP                         R8 2 ; [-5]
       67 NEWTABLE                         R8 0 0
       69 JUMPIFEQKNIL                     R4 ; [+7]
       71 GETTABLEKS                       R9 R4 K19 ["Properties"]
       73 JUMPIF                           R9 ; [+5]
       74 NEWTABLE                         R9 0 0
       76 JUMP                             ; [+2]
       77 NEWTABLE                         R9 0 0
       79 MOVE                             R10 R9
       80 LOADNIL                          R11
       81 LOADNIL                          R12
       82 FORGPREP                         R10
       83 GETTABLEKS                       R15 R14 K18 ["Name"]
       85 LOADB                            R16 1
       86 SETTABLE                         R16 R8 R15
       87 FORGLOOP                         R10 2 ; [-5]
       89 GETTABLEKS                       R10 R0 K9 ["GraphPayload"]
       91 GETTABLEKS                       R10 R10 K20 ["outputPinToConnectionMap"]
       93 JUMPIF                           R10 ; [+2]
       94 NEWTABLE                         R10 0 0
       96 GETUPVAL                         R11 2
       97 GETTABLEKS                       R11 R11 K21 ["outputSections"]
       99 GETTABLEKS                       R12 R0 K9 ["GraphPayload"]
      101 GETTABLEKS                       R12 R12 K22 ["outputPins"]
      103 JUMPIF                           R12 ; [+2]
      104 NEWTABLE                         R12 0 0
      106 MOVE                             R13 R10
      107 MOVE                             R14 R2
      108 GETUPVAL                         R15 4
      109 GETTABLEKS                       R15 R15 K23 ["outputBefore"]
      111 CALL                             R11 4 1
      112 NEWTABLE                         R12 0 0
      114 NEWTABLE                         R13 0 0
      116 NEWCLOSURE                       R14 P1
      117 CAPTURE                          VAL R2
      118 CAPTURE                          VAL R0
      119 CAPTURE                          UPVAL U4
      120 CAPTURE                          VAL R13
      121 CAPTURE                          VAL R12
      122 MOVE                             R15 R9
      123 LOADNIL                          R16
      124 LOADNIL                          R17
      125 FORGPREP                         R15
      126 GETUPVAL                         R20 4
      127 GETTABLEKS                       R20 R20 K24 ["describeInput"]
      129 GETTABLEKS                       R21 R19 K18 ["Name"]
      131 CALL                             R20 1 1
      132 MOVE                             R21 R14
      133 GETTABLEKS                       R22 R19 K18 ["Name"]
      135 DUPTABLE                         R23 K32 [{"key", "set", "section", "group", "advanced", "label", "build"}]
      136 LOADK                            R24 K33 ["Property_%*"]
      137 GETTABLEKS                       R26 R19 K18 ["Name"]
      139 NAMECALL                         R24 R24 K34 ["format"]
      141 CALL                             R24 2 1
      142 SETTABLEKS                       R24 R23 K25 ["key"]
      144 GETTABLEKS                       R26 R0 K15 ["PropertyLookup"]
      146 GETTABLEKS                       R27 R19 K18 ["Name"]
      148 GETTABLE                         R25 R26 R27
      149 GETTABLEKS                       R26 R19 K35 ["Value"]
      151 GETTABLEKS                       R27 R19 K36 ["Type"]
      153 NEWCLOSURE                       R28 P2
      154 CAPTURE                          UPVAL U1
      155 CAPTURE                          VAL R27
      156 LOADB                            R24 0
      157 JUMPIFEQKNIL                     R25 ; [+40]
      159 LOADB                            R24 1
      160 JUMPIFEQKNIL                     R26 ; [+37]
      162 FASTCALL1                        TYPEOF R25 ; [+3]
      163 MOVE                             R31 R25
      164 GETIMPORT                        R30 K38 [typeof]
      166 CALL                             R30 1 1
      167 JUMPIFNOTEQKS                    R30 K39 ["EnumItem"] ; [+4]
      169 GETTABLEKS                       R29 R25 K18 ["Name"]
      171 JUMP                             ; [+6]
      172 GETUPVAL                         R29 1
      173 GETTABLEKS                       R29 R29 K40 ["castPropertyValue"]
      175 MOVE                             R30 R25
      176 MOVE                             R31 R27
      177 CALL                             R29 2 1
      178 FASTCALL1                        TYPEOF R26 ; [+3]
      179 MOVE                             R32 R26
      180 GETIMPORT                        R31 K38 [typeof]
      182 CALL                             R31 1 1
      183 JUMPIFNOTEQKS                    R31 K39 ["EnumItem"] ; [+4]
      185 GETTABLEKS                       R30 R26 K18 ["Name"]
      187 JUMP                             ; [+6]
      188 GETUPVAL                         R30 1
      189 GETTABLEKS                       R30 R30 K40 ["castPropertyValue"]
      191 MOVE                             R31 R26
      192 MOVE                             R32 R27
      193 CALL                             R30 2 1
      194 JUMPIFNOTEQ                      R29 R30 ; [+2]
      196 LOADB                            R24 0 +1
      197 LOADB                            R24 1
      198 SETTABLEKS                       R24 R23 K26 ["set"]
      200 GETTABLEKS                       R24 R20 K27 ["section"]
      202 SETTABLEKS                       R24 R23 K27 ["section"]
      204 GETTABLEKS                       R24 R20 K28 ["group"]
      206 SETTABLEKS                       R24 R23 K28 ["group"]
      208 GETTABLEKS                       R24 R20 K29 ["advanced"]
      210 SETTABLEKS                       R24 R23 K29 ["advanced"]
      212 GETTABLEKS                       R24 R20 K30 ["label"]
      214 SETTABLEKS                       R24 R23 K30 ["label"]
      216 NEWCLOSURE                       R24 P3
      217 CAPTURE                          VAL R2
      218 CAPTURE                          VAL R19
      219 CAPTURE                          VAL R20
      220 CAPTURE                          VAL R0
      221 CAPTURE                          VAL R7
      222 CAPTURE                          UPVAL U4
      223 CAPTURE                          VAL R5
      224 SETTABLEKS                       R24 R23 K31 ["build"]
      226 CALL                             R21 2 0
      227 FORGLOOP                         R15 2 ; [-102]
      229 MOVE                             R15 R6
      230 LOADNIL                          R16
      231 LOADNIL                          R17
      232 FORGPREP                         R15
      233 GETTABLEKS                       R20 R2 K16 ["isBound"]
      235 GETTABLEKS                       R21 R19 K18 ["Name"]
      237 CALL                             R20 1 1
      238 GETTABLEKS                       R22 R19 K18 ["Name"]
      240 GETTABLE                         R21 R8 R22
      241 JUMPIF                           R21 ; [+91]
      242 GETTABLEKS                       R21 R19 K41 ["unread"]
      244 JUMPIFNOT                        R21 ; [+1]
      245 JUMPIFNOT                        R20 ; [+87]
      246 GETTABLEKS                       R22 R0 K15 ["PropertyLookup"]
      248 GETTABLEKS                       R23 R19 K18 ["Name"]
      250 GETTABLE                         R21 R22 R23
      251 MOVE                             R22 R14
      252 GETTABLEKS                       R23 R19 K18 ["Name"]
      254 DUPTABLE                         R24 K42 [{"key", "set", "section", "group", "label", "build"}]
      255 LOADK                            R25 K33 ["Property_%*"]
      256 GETTABLEKS                       R27 R19 K18 ["Name"]
      258 NAMECALL                         R25 R25 K34 ["format"]
      260 CALL                             R25 2 1
      261 SETTABLEKS                       R25 R24 K25 ["key"]
      263 GETTABLEKS                       R26 R19 K43 ["default"]
      265 GETTABLEKS                       R27 R19 K36 ["Type"]
      267 NEWCLOSURE                       R28 P2
      268 CAPTURE                          UPVAL U1
      269 CAPTURE                          VAL R27
      270 LOADB                            R25 0
      271 JUMPIFEQKNIL                     R21 ; [+40]
      273 LOADB                            R25 1
      274 JUMPIFEQKNIL                     R26 ; [+37]
      276 FASTCALL1                        TYPEOF R21 ; [+3]
      277 MOVE                             R31 R21
      278 GETIMPORT                        R30 K38 [typeof]
      280 CALL                             R30 1 1
      281 JUMPIFNOTEQKS                    R30 K39 ["EnumItem"] ; [+4]
      283 GETTABLEKS                       R29 R21 K18 ["Name"]
      285 JUMP                             ; [+6]
      286 GETUPVAL                         R29 1
      287 GETTABLEKS                       R29 R29 K40 ["castPropertyValue"]
      289 MOVE                             R30 R21
      290 MOVE                             R31 R27
      291 CALL                             R29 2 1
      292 FASTCALL1                        TYPEOF R26 ; [+3]
      293 MOVE                             R32 R26
      294 GETIMPORT                        R31 K38 [typeof]
      296 CALL                             R31 1 1
      297 JUMPIFNOTEQKS                    R31 K39 ["EnumItem"] ; [+4]
      299 GETTABLEKS                       R30 R26 K18 ["Name"]
      301 JUMP                             ; [+6]
      302 GETUPVAL                         R30 1
      303 GETTABLEKS                       R30 R30 K40 ["castPropertyValue"]
      305 MOVE                             R31 R26
      306 MOVE                             R32 R27
      307 CALL                             R30 2 1
      308 JUMPIFNOTEQ                      R29 R30 ; [+2]
      310 LOADB                            R25 0 +1
      311 LOADB                            R25 1
      312 SETTABLEKS                       R25 R24 K26 ["set"]
      314 GETTABLEKS                       R25 R19 K27 ["section"]
      316 SETTABLEKS                       R25 R24 K27 ["section"]
      318 GETTABLEKS                       R25 R19 K28 ["group"]
      320 SETTABLEKS                       R25 R24 K28 ["group"]
      322 GETTABLEKS                       R25 R19 K30 ["label"]
      324 SETTABLEKS                       R25 R24 K30 ["label"]
      326 NEWCLOSURE                       R25 P4
      327 CAPTURE                          VAL R2
      328 CAPTURE                          VAL R19
      329 CAPTURE                          VAL R21
      330 SETTABLEKS                       R25 R24 K31 ["build"]
      332 CALL                             R22 2 0
      333 FORGLOOP                         R15 2 ; [-101]
      335 NEWCLOSURE                       R15 P5
      336 CAPTURE                          VAL R12
      337 CAPTURE                          VAL R13
      338 NEWTABLE                         R16 0 1
      340 MOVE                             R17 R15
      341 GETUPVAL                         R18 4
      342 GETTABLEKS                       R18 R18 K44 ["TABLE_SECTION"]
      344 LOADB                            R19 1
      345 CALL                             R17 2 1
      346 SETLIST                          R16 R17 1 [1]
      348 MOVE                             R17 R11
      349 LOADNIL                          R18
      350 LOADNIL                          R19
      351 FORGPREP                         R17
      352 FASTCALL2                        TABLE_INSERT R16 R21 ; [+5]
      354 MOVE                             R23 R16
      355 MOVE                             R24 R21
      356 GETIMPORT                        R22 K47 [table.insert]
      358 CALL                             R22 2 0
      359 FORGLOOP                         R17 2 ; [-8]
      361 GETUPVAL                         R17 4
      362 GETTABLEKS                       R17 R17 K48 ["INPUT_SECTIONS"]
      364 LOADNIL                          R18
      365 LOADNIL                          R19
      366 FORGPREP                         R17
      367 MOVE                             R24 R15
      368 MOVE                             R25 R21
      369 LOADB                            R26 0
      370 CALL                             R24 2 1
      371 FASTCALL2                        TABLE_INSERT R16 R24 ; [+4]
      373 MOVE                             R23 R16
      374 GETIMPORT                        R22 K47 [table.insert]
      376 CALL                             R22 2 0
      377 FORGLOOP                         R17 2 ; [-11]
      379 NEWTABLE                         R17 0 0
      381 GETUPVAL                         R18 2
      382 GETTABLEKS                       R18 R18 K49 ["render"]
      384 MOVE                             R19 R16
      385 MOVE                             R20 R3
      386 MOVE                             R21 R2
      387 MOVE                             R22 R17
      388 CALL                             R18 4 0
      389 GETUPVAL                         R18 3
      390 GETTABLEKS                       R18 R18 K50 ["createElement"]
      392 GETUPVAL                         R19 1
      393 GETTABLEKS                       R19 R19 K51 ["CompositorNode"]
      395 GETTABLEKS                       R20 R2 K52 ["nodeProps"]
      397 DUPTABLE                         R21 K55 [{["OutputPin"] = }]
      398 CALL                             R20 1 1
      399 MOVE                             R21 R17
      400 CALL                             R18 3 -1
      401 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Contexts"]
       18 GETTABLEKS                       R3 R3 K9 ["NativeGraphContext"]
       20 GETTABLEKS                       R3 R3 K10 ["FeatureMatchNodeUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K6 ["Parent"]
       29 GETTABLEKS                       R4 R4 K11 ["FoldableRows"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Parent"]
       36 GETTABLEKS                       R5 R5 K12 ["NodeGraphing"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Parent"]
       43 GETTABLEKS                       R6 R6 K13 ["React"]
       45 CALL                             R5 1 1
       46 DUPCLOSURE                       R6 K14 [PROTO_1]
       47 CAPTURE                          VAL R4
       48 DUPCLOSURE                       R7 K15 [PROTO_10]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R2
       54 RETURN                           R7 1
