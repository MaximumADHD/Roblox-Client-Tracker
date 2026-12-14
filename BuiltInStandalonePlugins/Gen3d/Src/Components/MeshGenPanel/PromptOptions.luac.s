PROTO_0:
        0 NEWTABLE                         R1 0 2
        2 DUPTABLE                         R2 K3 [{[1] = "meshAndTexture", ["text"]}]
        3 LOADK                            R5 K4 ["MeshGenPanel"]
        4 LOADK                            R6 K5 ["OutputMeshAndTexture"]
        5 NAMECALL                         R3 R0 K6 ["getText"]
        7 CALL                             R3 3 1
        8 SETTABLEKS                       R3 R2 K2 ["text"]
       10 DUPTABLE                         R3 K8 [{[1] = "meshOnly", ["text"]}]
       11 LOADK                            R6 K4 ["MeshGenPanel"]
       12 LOADK                            R7 K9 ["OutputMeshOnly"]
       13 NAMECALL                         R4 R0 K6 ["getText"]
       15 CALL                             R4 3 1
       16 SETTABLEKS                       R4 R3 K2 ["text"]
       18 SETLIST                          R1 R2 2 [1]
       20 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["MeshGenConstants"]
        3 GETTABLEKS                       R2 R2 K1 ["DEFAULT_MAX_TRIANGLES"]
        5 NEWTABLE                         R3 0 1
        7 DUPTABLE                         R4 K5 [{"id", "text", "isChecked"}]
        8 SETTABLEKS                       R2 R4 K2 ["id"]
       10 LOADK                            R7 K6 ["MeshGenPanel"]
       11 LOADK                            R8 K7 ["TriangleBudgetDefault"]
       12 DUPTABLE                         R9 K9 [{"count"}]
       13 GETUPVAL                         R10 1
       14 MOVE                             R11 R2
       15 CALL                             R10 1 1
       16 SETTABLEKS                       R10 R9 K8 ["count"]
       18 NAMECALL                         R5 R1 K10 ["getText"]
       20 CALL                             R5 4 1
       21 SETTABLEKS                       R5 R4 K3 ["text"]
       23 JUMPIFEQ                         R0 R2 ; [+2]
       25 LOADB                            R5 0 +1
       26 LOADB                            R5 1
       27 SETTABLEKS                       R5 R4 K4 ["isChecked"]
       29 SETLIST                          R3 R4 1 [1]
       31 GETUPVAL                         R4 2
       32 LOADNIL                          R5
       33 LOADNIL                          R6
       34 FORGPREP                         R4
       35 JUMPIFEQ                         R8 R2 ; [+21]
       37 DUPTABLE                         R11 K5 [{"id", "text", "isChecked"}]
       38 SETTABLEKS                       R8 R11 K2 ["id"]
       40 GETUPVAL                         R12 1
       41 MOVE                             R13 R8
       42 CALL                             R12 1 1
       43 SETTABLEKS                       R12 R11 K3 ["text"]
       45 JUMPIFEQ                         R0 R8 ; [+2]
       47 LOADB                            R12 0 +1
       48 LOADB                            R12 1
       49 SETTABLEKS                       R12 R11 K4 ["isChecked"]
       51 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       53 MOVE                             R10 R3
       54 GETIMPORT                        R9 K13 [table.insert]
       56 CALL                             R9 2 0
       57 FORGLOOP                         R4 2 ; [-23]
       59 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["close"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{["items"], ["onActivated"], ["back"], ["testId"] = "MeshGenMore--triangleBudget"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["items"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U3
       11 SETTABLEKS                       R4 R3 K2 ["onActivated"]
       13 DUPTABLE                         R4 K8 [{"text", "onActivated"}]
       14 GETUPVAL                         R5 4
       15 LOADK                            R7 K9 ["MeshGenPanel"]
       16 LOADK                            R8 K10 ["Back"]
       17 NAMECALL                         R5 R5 K11 ["getText"]
       19 CALL                             R5 3 1
       20 SETTABLEKS                       R5 R4 K7 ["text"]
       22 GETTABLEKS                       R5 R0 K3 ["back"]
       24 SETTABLEKS                       R5 R4 K2 ["onActivated"]
       26 SETTABLEKS                       R4 R3 K3 ["back"]
       28 CALL                             R1 2 -1
       29 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R2
        3 CALL                             R3 2 1
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R3
        8 CAPTURE                          VAL R1
        9 CAPTURE                          VAL R2
       10 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onOptionsChanged"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["join"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["options"]
        9 DUPTABLE                         R4 K4 [{"output"}]
       10 SETTABLEKS                       R0 R4 K3 ["output"]
       12 CALL                             R2 2 -1
       13 CALL                             R1 -1 0
       14 RETURN                           R0 0

PROTO_7:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+22]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K3 ["options"]
       10 GETTABLEKS                       R1 R1 K4 ["maxTriangles"]
       12 JUMPIFEQ                         R0 R1 ; [+15]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K5 ["onOptionsChanged"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K6 ["join"]
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K3 ["options"]
       23 DUPTABLE                         R4 K7 [{"maxTriangles"}]
       24 SETTABLEKS                       R0 R4 K4 ["maxTriangles"]
       26 CALL                             R2 2 -1
       27 CALL                             R1 -1 0
       28 RETURN                           R0 0

PROTO_8:
        0 JUMPIFNOTEQKS                    R0 K0 ["reset"] ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["onOptionsChanged"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["DEFAULT_OPTIONS"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R0 0 2
        2 DUPTABLE                         R1 K4 [{[1] = "triangleBudget", ["text"], ["renderSubmenu"]}]
        3 GETUPVAL                         R2 0
        4 LOADK                            R4 K5 ["MeshGenPanel"]
        5 LOADK                            R5 K6 ["TriangleBudget"]
        6 DUPTABLE                         R6 K8 [{"count"}]
        7 GETUPVAL                         R7 1
        8 GETUPVAL                         R8 2
        9 CALL                             R7 1 1
       10 SETTABLEKS                       R7 R6 K7 ["count"]
       12 NAMECALL                         R2 R2 K9 ["getText"]
       14 CALL                             R2 4 1
       15 SETTABLEKS                       R2 R1 K2 ["text"]
       17 GETUPVAL                         R3 2
       18 GETUPVAL                         R4 3
       19 GETUPVAL                         R5 0
       20 GETUPVAL                         R6 4
       21 MOVE                             R7 R3
       22 MOVE                             R8 R5
       23 CALL                             R6 2 1
       24 NEWCLOSURE                       R2 P0
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          UPVAL U6
       27 CAPTURE                          VAL R6
       28 CAPTURE                          VAL R4
       29 CAPTURE                          VAL R5
       30 SETTABLEKS                       R2 R1 K3 ["renderSubmenu"]
       32 DUPTABLE                         R2 K11 [{[1] = "reset", ["text"]}]
       33 GETUPVAL                         R3 0
       34 LOADK                            R5 K5 ["MeshGenPanel"]
       35 LOADK                            R6 K12 ["ResetOptions"]
       36 NAMECALL                         R3 R3 K9 ["getText"]
       38 CALL                             R3 3 1
       39 SETTABLEKS                       R3 R2 K2 ["text"]
       41 SETLIST                          R0 R1 2 [1]
       43 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["useMemo"]
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R1
       17 NEWTABLE                         R5 0 1
       19 MOVE                             R6 R1
       20 SETLIST                          R5 R6 1 [1]
       22 CALL                             R3 2 1
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K4 ["useEventCallback"]
       26 NEWCLOSURE                       R5 P1
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U4
       29 CALL                             R4 1 1
       30 GETUPVAL                         R5 2
       31 GETTABLEKS                       R5 R5 K4 ["useEventCallback"]
       33 NEWCLOSURE                       R6 P2
       34 CAPTURE                          VAL R0
       35 CAPTURE                          UPVAL U4
       36 CALL                             R5 1 1
       37 GETUPVAL                         R6 2
       38 GETTABLEKS                       R6 R6 K4 ["useEventCallback"]
       40 NEWCLOSURE                       R7 P3
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U5
       43 CALL                             R6 1 1
       44 GETTABLEKS                       R7 R0 K5 ["options"]
       46 GETTABLEKS                       R7 R7 K6 ["maxTriangles"]
       48 GETUPVAL                         R8 0
       49 GETTABLEKS                       R8 R8 K3 ["useMemo"]
       51 NEWCLOSURE                       R9 P4
       52 CAPTURE                          VAL R1
       53 CAPTURE                          UPVAL U6
       54 CAPTURE                          VAL R7
       55 CAPTURE                          VAL R5
       56 CAPTURE                          UPVAL U7
       57 CAPTURE                          UPVAL U0
       58 CAPTURE                          UPVAL U8
       59 NEWTABLE                         R10 0 3
       61 MOVE                             R11 R7
       62 MOVE                             R12 R5
       63 MOVE                             R13 R1
       64 SETLIST                          R10 R11 3 [1]
       66 CALL                             R8 2 1
       67 GETUPVAL                         R9 0
       68 GETTABLEKS                       R9 R9 K7 ["createElement"]
       70 GETUPVAL                         R10 9
       71 GETTABLEKS                       R10 R10 K8 ["View"]
       73 DUPTABLE                         R11 K12 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"]}]
       74 GETTABLEKS                       R12 R0 K11 ["LayoutOrder"]
       76 SETTABLEKS                       R12 R11 K11 ["LayoutOrder"]
       78 DUPTABLE                         R12 K16 [{"Add", "Output", "More"}]
       79 GETUPVAL                         R13 0
       80 GETTABLEKS                       R13 R13 K7 ["createElement"]
       82 GETUPVAL                         R14 9
       83 GETTABLEKS                       R14 R14 K17 ["IconButton"]
       85 DUPTABLE                         R15 K25 [{["icon"], ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["testId"] = "MeshGenAdd", ["LayoutOrder"]}]
       86 DUPTABLE                         R16 K27 [{"name"}]
       87 GETUPVAL                         R17 9
       88 GETTABLEKS                       R17 R17 K28 ["Enums"]
       90 GETTABLEKS                       R17 R17 K29 ["IconName"]
       92 GETTABLEKS                       R17 R17 K30 ["PlusLarge"]
       94 SETTABLEKS                       R17 R16 K26 ["name"]
       96 SETTABLEKS                       R16 R15 K18 ["icon"]
       98 GETTABLEKS                       R16 R0 K31 ["onAddImage"]
      100 SETTABLEKS                       R16 R15 K19 ["onActivated"]
      102 GETTABLEKS                       R16 R0 K32 ["isAddImageDisabled"]
      104 SETTABLEKS                       R16 R15 K20 ["isDisabled"]
      106 GETUPVAL                         R16 9
      107 GETTABLEKS                       R16 R16 K28 ["Enums"]
      109 GETTABLEKS                       R16 R16 K33 ["InputSize"]
      111 GETTABLEKS                       R16 R16 K34 ["XSmall"]
      113 SETTABLEKS                       R16 R15 K21 ["size"]
      115 GETUPVAL                         R16 9
      116 GETTABLEKS                       R16 R16 K28 ["Enums"]
      118 GETTABLEKS                       R16 R16 K35 ["ButtonVariant"]
      120 GETTABLEKS                       R16 R16 K36 ["Utility"]
      122 SETTABLEKS                       R16 R15 K22 ["variant"]
      124 MOVE                             R16 R2
      125 CALL                             R16 0 1
      126 SETTABLEKS                       R16 R15 K11 ["LayoutOrder"]
      128 CALL                             R13 2 1
      129 SETTABLEKS                       R13 R12 K13 ["Add"]
      131 GETUPVAL                         R13 0
      132 GETTABLEKS                       R13 R13 K7 ["createElement"]
      134 GETUPVAL                         R14 10
      135 DUPTABLE                         R15 K41 [{["value"], ["onValueChange"], ["items"], ["testId"] = "MeshGenOutput", ["LayoutOrder"]}]
      136 GETTABLEKS                       R16 R0 K5 ["options"]
      138 GETTABLEKS                       R16 R16 K42 ["output"]
      140 SETTABLEKS                       R16 R15 K37 ["value"]
      142 SETTABLEKS                       R4 R15 K38 ["onValueChange"]
      144 SETTABLEKS                       R3 R15 K39 ["items"]
      146 MOVE                             R16 R2
      147 CALL                             R16 0 1
      148 SETTABLEKS                       R16 R15 K11 ["LayoutOrder"]
      150 CALL                             R13 2 1
      151 SETTABLEKS                       R13 R12 K14 ["Output"]
      153 GETUPVAL                         R13 0
      154 GETTABLEKS                       R13 R13 K7 ["createElement"]
      156 GETUPVAL                         R14 11
      157 DUPTABLE                         R15 K45 [{["icon"], ["onItemActivated"], ["items"], ["testId"] = "MeshGenMore", ["LayoutOrder"]}]
      158 GETUPVAL                         R16 9
      159 GETTABLEKS                       R16 R16 K28 ["Enums"]
      161 GETTABLEKS                       R16 R16 K29 ["IconName"]
      163 GETTABLEKS                       R16 R16 K46 ["ThreeDotsHorizontal"]
      165 SETTABLEKS                       R16 R15 K18 ["icon"]
      167 SETTABLEKS                       R6 R15 K43 ["onItemActivated"]
      169 SETTABLEKS                       R8 R15 K39 ["items"]
      171 MOVE                             R16 R2
      172 CALL                             R16 0 1
      173 SETTABLEKS                       R16 R15 K11 ["LayoutOrder"]
      175 CALL                             R13 2 1
      176 SETTABLEKS                       R13 R12 K15 ["More"]
      178 CALL                             R9 3 -1
      179 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Gen3dCore"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["ReactUtils"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K6 ["Packages"]
       46 GETTABLEKS                       R7 R7 K12 ["StudioFoundation"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R6 R6 K13 ["Contexts"]
       51 GETTABLEKS                       R6 R6 K14 ["Localization"]
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K15 ["Src"]
       57 GETTABLEKS                       R8 R8 K16 ["Util"]
       59 GETTABLEKS                       R8 R8 K17 ["MeshGenViewModel"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K15 ["Src"]
       66 GETTABLEKS                       R9 R9 K16 ["Util"]
       68 GETTABLEKS                       R9 R9 K18 ["createLocalization"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K15 ["Src"]
       75 GETTABLEKS                       R10 R10 K16 ["Util"]
       77 GETTABLEKS                       R10 R10 K19 ["formatCount"]
       79 CALL                             R9 1 1
       80 GETTABLEKS                       R10 R3 K20 ["Components"]
       82 GETTABLEKS                       R10 R10 K21 ["ChipDropdown"]
       84 GETTABLEKS                       R11 R3 K20 ["Components"]
       86 GETTABLEKS                       R11 R11 K22 ["ChipDropdownMenu"]
       88 GETTABLEKS                       R12 R3 K20 ["Components"]
       90 GETTABLEKS                       R12 R12 K23 ["IconButtonMenu"]
       92 NEWTABLE                         R13 0 3
       94 LOADN                            R14 5000
       95 LOADN                            R15 10000
       96 LOADN                            R16 20000
       97 SETLIST                          R13 R14 3 [1]
       99 DUPCLOSURE                       R14 K24 [PROTO_0]
      100 DUPCLOSURE                       R15 K25 [PROTO_1]
      101 CAPTURE                          VAL R3
      102 CAPTURE                          VAL R9
      103 CAPTURE                          VAL R13
      104 DUPCLOSURE                       R16 K26 [PROTO_4]
      105 CAPTURE                          VAL R15
      106 CAPTURE                          VAL R4
      107 CAPTURE                          VAL R11
      108 DUPCLOSURE                       R17 K27 [PROTO_10]
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R6
      111 CAPTURE                          VAL R5
      112 CAPTURE                          VAL R14
      113 CAPTURE                          VAL R1
      114 CAPTURE                          VAL R7
      115 CAPTURE                          VAL R9
      116 CAPTURE                          VAL R15
      117 CAPTURE                          VAL R11
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R10
      120 CAPTURE                          VAL R12
      121 GETTABLEKS                       R18 R4 K28 ["memo"]
      123 MOVE                             R19 R17
      124 CALL                             R18 1 -1
      125 RETURN                           R18 -1
