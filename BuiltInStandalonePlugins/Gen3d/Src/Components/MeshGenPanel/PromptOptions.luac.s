PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["MeshGenConstants"]
        3 GETTABLEKS                       R1 R1 K1 ["DEFAULT_MAX_TRIANGLES"]
        5 NEWTABLE                         R2 0 1
        7 DUPTABLE                         R3 K5 [{"id", "text", "isChecked"}]
        8 SETTABLEKS                       R1 R3 K2 ["id"]
       10 LOADK                            R4 K6 ["%* (Default)"]
       11 GETUPVAL                         R6 1
       12 MOVE                             R7 R1
       13 CALL                             R6 1 1
       14 NAMECALL                         R4 R4 K7 ["format"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K3 ["text"]
       19 JUMPIFEQ                         R0 R1 ; [+2]
       21 LOADB                            R4 0 +1
       22 LOADB                            R4 1
       23 SETTABLEKS                       R4 R3 K4 ["isChecked"]
       25 SETLIST                          R2 R3 1 [1]
       27 GETUPVAL                         R3 2
       28 LOADNIL                          R4
       29 LOADNIL                          R5
       30 FORGPREP                         R3
       31 JUMPIFEQ                         R7 R1 ; [+21]
       33 DUPTABLE                         R10 K5 [{"id", "text", "isChecked"}]
       34 SETTABLEKS                       R7 R10 K2 ["id"]
       36 GETUPVAL                         R11 1
       37 MOVE                             R12 R7
       38 CALL                             R11 1 1
       39 SETTABLEKS                       R11 R10 K3 ["text"]
       41 JUMPIFEQ                         R0 R7 ; [+2]
       43 LOADB                            R11 0 +1
       44 LOADB                            R11 1
       45 SETTABLEKS                       R11 R10 K4 ["isChecked"]
       47 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       49 MOVE                             R9 R2
       50 GETIMPORT                        R8 K10 [table.insert]
       52 CALL                             R8 2 0
       53 FORGLOOP                         R3 2 ; [-23]
       55 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["close"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_2:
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
       13 DUPTABLE                         R4 K9 [{["text"] = "Back", ["onActivated"]}]
       14 GETTABLEKS                       R5 R0 K3 ["back"]
       16 SETTABLEKS                       R5 R4 K2 ["onActivated"]
       18 SETTABLEKS                       R4 R3 K3 ["back"]
       20 CALL                             R1 2 -1
       21 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R2
        7 CAPTURE                          VAL R1
        8 RETURN                           R3 1

PROTO_4:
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

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onOptionsChanged"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["join"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["options"]
        9 DUPTABLE                         R4 K4 [{"parts"}]
       10 SETTABLEKS                       R0 R4 K3 ["parts"]
       12 CALL                             R2 2 -1
       13 CALL                             R1 -1 0
       14 RETURN                           R0 0

PROTO_6:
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

PROTO_7:
        0 JUMPIFNOTEQKS                    R0 K0 ["reset"] ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["onOptionsChanged"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["DEFAULT_OPTIONS"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R0 0 2
        2 DUPTABLE                         R1 K4 [{[1] = "triangleBudget", ["text"], ["renderSubmenu"]}]
        3 LOADK                            R2 K5 ["Triangle budget: %*"]
        4 GETUPVAL                         R4 0
        5 GETUPVAL                         R5 1
        6 CALL                             R4 1 1
        7 NAMECALL                         R2 R2 K6 ["format"]
        9 CALL                             R2 2 1
       10 SETTABLEKS                       R2 R1 K2 ["text"]
       12 GETUPVAL                         R3 1
       13 GETUPVAL                         R4 2
       14 GETUPVAL                         R5 3
       15 MOVE                             R6 R3
       16 CALL                             R5 1 1
       17 NEWCLOSURE                       R2 P0
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          UPVAL U5
       20 CAPTURE                          VAL R5
       21 CAPTURE                          VAL R4
       22 SETTABLEKS                       R2 R1 K3 ["renderSubmenu"]
       24 DUPTABLE                         R2 K9 [{[1] = "reset", ["text"] = "Reset options"}]
       25 SETLIST                          R0 R1 2 [1]
       27 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["useEventCallback"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U1
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K1 ["useEventCallback"]
       14 NEWCLOSURE                       R4 P1
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U1
       17 CALL                             R3 1 1
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K1 ["useEventCallback"]
       21 NEWCLOSURE                       R5 P2
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U1
       24 CALL                             R4 1 1
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K1 ["useEventCallback"]
       28 NEWCLOSURE                       R6 P3
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U2
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R0 K2 ["options"]
       34 GETTABLEKS                       R6 R6 K3 ["maxTriangles"]
       36 GETUPVAL                         R7 3
       37 GETTABLEKS                       R7 R7 K4 ["useMemo"]
       39 NEWCLOSURE                       R8 P4
       40 CAPTURE                          UPVAL U4
       41 CAPTURE                          VAL R6
       42 CAPTURE                          VAL R4
       43 CAPTURE                          UPVAL U5
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U6
       46 NEWTABLE                         R9 0 2
       48 MOVE                             R10 R6
       49 MOVE                             R11 R4
       50 SETLIST                          R9 R10 2 [1]
       52 CALL                             R7 2 1
       53 GETUPVAL                         R8 3
       54 GETTABLEKS                       R8 R8 K5 ["createElement"]
       56 GETUPVAL                         R9 7
       57 GETTABLEKS                       R9 R9 K6 ["View"]
       59 DUPTABLE                         R10 K10 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"]}]
       60 GETTABLEKS                       R11 R0 K9 ["LayoutOrder"]
       62 SETTABLEKS                       R11 R10 K9 ["LayoutOrder"]
       64 DUPTABLE                         R11 K15 [{"Add", "Output", "Parts", "More"}]
       65 GETUPVAL                         R12 3
       66 GETTABLEKS                       R12 R12 K5 ["createElement"]
       68 GETUPVAL                         R13 7
       69 GETTABLEKS                       R13 R13 K16 ["IconButton"]
       71 DUPTABLE                         R14 K24 [{["icon"], ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["testId"] = "MeshGenAdd", ["LayoutOrder"]}]
       72 DUPTABLE                         R15 K26 [{"name"}]
       73 GETUPVAL                         R16 7
       74 GETTABLEKS                       R16 R16 K27 ["Enums"]
       76 GETTABLEKS                       R16 R16 K28 ["IconName"]
       78 GETTABLEKS                       R16 R16 K29 ["PlusLarge"]
       80 SETTABLEKS                       R16 R15 K25 ["name"]
       82 SETTABLEKS                       R15 R14 K17 ["icon"]
       84 GETTABLEKS                       R15 R0 K30 ["onAddImage"]
       86 SETTABLEKS                       R15 R14 K18 ["onActivated"]
       88 GETTABLEKS                       R15 R0 K31 ["isAddImageDisabled"]
       90 SETTABLEKS                       R15 R14 K19 ["isDisabled"]
       92 GETUPVAL                         R15 7
       93 GETTABLEKS                       R15 R15 K27 ["Enums"]
       95 GETTABLEKS                       R15 R15 K32 ["InputSize"]
       97 GETTABLEKS                       R15 R15 K33 ["XSmall"]
       99 SETTABLEKS                       R15 R14 K20 ["size"]
      101 GETUPVAL                         R15 7
      102 GETTABLEKS                       R15 R15 K27 ["Enums"]
      104 GETTABLEKS                       R15 R15 K34 ["ButtonVariant"]
      106 GETTABLEKS                       R15 R15 K35 ["Utility"]
      108 SETTABLEKS                       R15 R14 K21 ["variant"]
      110 MOVE                             R15 R1
      111 CALL                             R15 0 1
      112 SETTABLEKS                       R15 R14 K9 ["LayoutOrder"]
      114 CALL                             R12 2 1
      115 SETTABLEKS                       R12 R11 K11 ["Add"]
      117 GETUPVAL                         R12 3
      118 GETTABLEKS                       R12 R12 K5 ["createElement"]
      120 GETUPVAL                         R13 8
      121 DUPTABLE                         R14 K40 [{["value"], ["onValueChange"], ["items"], ["testId"] = "MeshGenOutput", ["LayoutOrder"]}]
      122 GETTABLEKS                       R15 R0 K2 ["options"]
      124 GETTABLEKS                       R15 R15 K41 ["output"]
      126 SETTABLEKS                       R15 R14 K36 ["value"]
      128 SETTABLEKS                       R2 R14 K37 ["onValueChange"]
      130 GETUPVAL                         R15 9
      131 SETTABLEKS                       R15 R14 K38 ["items"]
      133 MOVE                             R15 R1
      134 CALL                             R15 0 1
      135 SETTABLEKS                       R15 R14 K9 ["LayoutOrder"]
      137 CALL                             R12 2 1
      138 SETTABLEKS                       R12 R11 K12 ["Output"]
      140 GETUPVAL                         R12 3
      141 GETTABLEKS                       R12 R12 K5 ["createElement"]
      143 GETUPVAL                         R13 10
      144 DUPTABLE                         R14 K43 [{["value"], ["onValueChange"], ["testId"] = "MeshGenParts", ["LayoutOrder"]}]
      145 GETTABLEKS                       R15 R0 K2 ["options"]
      147 GETTABLEKS                       R15 R15 K44 ["parts"]
      149 SETTABLEKS                       R15 R14 K36 ["value"]
      151 SETTABLEKS                       R3 R14 K37 ["onValueChange"]
      153 MOVE                             R15 R1
      154 CALL                             R15 0 1
      155 SETTABLEKS                       R15 R14 K9 ["LayoutOrder"]
      157 CALL                             R12 2 1
      158 SETTABLEKS                       R12 R11 K13 ["Parts"]
      160 GETUPVAL                         R12 3
      161 GETTABLEKS                       R12 R12 K5 ["createElement"]
      163 GETUPVAL                         R13 11
      164 DUPTABLE                         R14 K47 [{["icon"], ["onItemActivated"], ["items"], ["testId"] = "MeshGenMore", ["LayoutOrder"]}]
      165 GETUPVAL                         R15 7
      166 GETTABLEKS                       R15 R15 K27 ["Enums"]
      168 GETTABLEKS                       R15 R15 K28 ["IconName"]
      170 GETTABLEKS                       R15 R15 K48 ["ThreeDotsHorizontal"]
      172 SETTABLEKS                       R15 R14 K17 ["icon"]
      174 SETTABLEKS                       R5 R14 K45 ["onItemActivated"]
      176 SETTABLEKS                       R7 R14 K38 ["items"]
      178 MOVE                             R15 R1
      179 CALL                             R15 0 1
      180 SETTABLEKS                       R15 R14 K9 ["LayoutOrder"]
      182 CALL                             R12 2 1
      183 SETTABLEKS                       R12 R11 K14 ["More"]
      185 CALL                             R8 3 -1
      186 RETURN                           R8 -1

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
       44 GETTABLEKS                       R7 R0 K12 ["Src"]
       46 GETTABLEKS                       R7 R7 K13 ["Util"]
       48 GETTABLEKS                       R7 R7 K14 ["MeshGenViewModel"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K12 ["Src"]
       55 GETTABLEKS                       R8 R8 K13 ["Util"]
       57 GETTABLEKS                       R8 R8 K15 ["formatCount"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R3 K16 ["Components"]
       62 GETTABLEKS                       R8 R8 K17 ["ChipDropdown"]
       64 GETTABLEKS                       R9 R3 K16 ["Components"]
       66 GETTABLEKS                       R9 R9 K18 ["ChipDropdownMenu"]
       68 GETTABLEKS                       R10 R3 K16 ["Components"]
       70 GETTABLEKS                       R10 R10 K19 ["IconButtonMenu"]
       72 GETTABLEKS                       R11 R3 K16 ["Components"]
       74 GETTABLEKS                       R11 R11 K20 ["PartsChipDropdown"]
       76 NEWTABLE                         R12 0 2
       78 DUPTABLE                         R13 K25 [{["id"] = "meshAndTexture", ["text"] = "Mesh + texture"}]
       79 DUPTABLE                         R14 K28 [{["id"] = "meshOnly", ["text"] = "Mesh only"}]
       80 SETLIST                          R12 R13 2 [1]
       82 NEWTABLE                         R13 0 3
       84 LOADN                            R14 5000
       85 LOADN                            R15 10000
       86 LOADN                            R16 20000
       87 SETLIST                          R13 R14 3 [1]
       89 DUPCLOSURE                       R14 K29 [PROTO_0]
       90 CAPTURE                          VAL R3
       91 CAPTURE                          VAL R7
       92 CAPTURE                          VAL R13
       93 DUPCLOSURE                       R15 K30 [PROTO_3]
       94 CAPTURE                          VAL R14
       95 CAPTURE                          VAL R4
       96 CAPTURE                          VAL R9
       97 DUPCLOSURE                       R16 K31 [PROTO_9]
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R6
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R14
      104 CAPTURE                          VAL R9
      105 CAPTURE                          VAL R2
      106 CAPTURE                          VAL R8
      107 CAPTURE                          VAL R12
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R10
      110 GETTABLEKS                       R17 R4 K32 ["memo"]
      112 MOVE                             R18 R16
      113 CALL                             R17 1 -1
      114 RETURN                           R17 -1
