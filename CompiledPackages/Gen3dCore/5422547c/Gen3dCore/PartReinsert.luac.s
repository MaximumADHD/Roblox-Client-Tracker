PROTO_0:
        0 DUPTABLE                         R6 K3 [{"instance", "property", "previous"}]
        1 SETTABLEKS                       R1 R6 K0 ["instance"]
        3 SETTABLEKS                       R2 R6 K1 ["property"]
        5 GETTABLE                         R7 R1 R2
        6 SETTABLEKS                       R7 R6 K2 ["previous"]
        8 FASTCALL2                        TABLE_INSERT R0 R6 ; [+4]
       10 MOVE                             R5 R0
       11 GETIMPORT                        R4 K6 [table.insert]
       13 CALL                             R4 2 0
       14 SETTABLE                         R3 R1 R2
       15 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 LOADK                            R10 K0 ["Attachment"]
        7 NAMECALL                         R8 R7 K1 ["IsA"]
        9 CALL                             R8 2 1
       10 JUMPIFNOT                        R8 ; [+2]
       11 LOADB                            R8 1
       12 SETTABLE                         R8 R2 R7
       13 FORGLOOP                         R3 2 ; [-8]
       15 NEWTABLE                         R3 0 0
       17 GETIMPORT                        R4 K3 [next]
       19 MOVE                             R5 R2
       20 CALL                             R4 1 1
       21 JUMPIFNOTEQKNIL                  R4 ; [+2]
       23 RETURN                           R3 1
       24 NAMECALL                         R4 R0 K4 ["GetDescendants"]
       26 CALL                             R4 1 3
       27 FORGPREP                         R4
       28 LOADK                            R11 K5 ["Constraint"]
       29 NAMECALL                         R9 R8 K1 ["IsA"]
       31 CALL                             R9 2 1
       32 JUMPIFNOT                        R9 ; [+23]
       33 GETTABLEKS                       R9 R8 K6 ["Enabled"]
       35 JUMPIFNOT                        R9 ; [+20]
       36 GETTABLEKS                       R9 R8 K7 ["Attachment0"]
       38 GETTABLEKS                       R10 R8 K8 ["Attachment1"]
       40 JUMPIFNOT                        R9 ; [+2]
       41 GETTABLE                         R11 R2 R9
       42 JUMPIF                           R11 ; [+3]
       43 JUMPIFNOT                        R10 ; [+12]
       44 GETTABLE                         R11 R2 R10
       45 JUMPIFNOT                        R11 ; [+10]
       46 LOADB                            R11 0
       47 SETTABLEKS                       R11 R8 K6 ["Enabled"]
       49 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       51 MOVE                             R12 R3
       52 MOVE                             R13 R8
       53 GETIMPORT                        R11 K11 [table.insert]
       55 CALL                             R11 2 0
       56 FORGLOOP                         R4 2 ; [-29]
       58 RETURN                           R3 1

PROTO_2:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 LOADB                            R6 1
        5 SETTABLEKS                       R6 R5 K0 ["Enabled"]
        7 FORGLOOP                         R1 2 ; [-4]
        9 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R5 R2 K0 ["CFrame"]
        2 NAMECALL                         R5 R5 K1 ["Inverse"]
        4 CALL                             R5 1 1
        5 GETTABLEKS                       R6 R1 K0 ["CFrame"]
        7 MUL                              R4 R5 R6
        8 NAMECALL                         R5 R0 K2 ["GetDescendants"]
       10 CALL                             R5 1 1
       11 FASTCALL2                        TABLE_INSERT R5 R0 ; [+5]
       13 MOVE                             R7 R5
       14 MOVE                             R8 R0
       15 GETIMPORT                        R6 K5 [table.insert]
       17 CALL                             R6 2 0
       18 MOVE                             R6 R5
       19 LOADNIL                          R7
       20 LOADNIL                          R8
       21 FORGPREP                         R6
       22 LOADK                            R13 K6 ["JointInstance"]
       23 NAMECALL                         R11 R10 K7 ["IsA"]
       25 CALL                             R11 2 1
       26 JUMPIFNOT                        R11 ; [+90]
       27 GETTABLEKS                       R11 R10 K8 ["Part0"]
       29 JUMPIFEQ                         R11 R1 ; [+5]
       31 GETTABLEKS                       R11 R10 K9 ["Part1"]
       33 JUMPIFNOTEQ                      R11 R1 ; [+181]
       35 GETTABLEKS                       R11 R10 K10 ["Enabled"]
       37 LOADB                            R12 0
       38 SETTABLEKS                       R12 R10 K10 ["Enabled"]
       40 GETTABLEKS                       R12 R10 K8 ["Part0"]
       42 JUMPIFNOTEQ                      R12 R1 ; [+34]
       44 GETTABLEKS                       R13 R10 K11 ["C0"]
       46 MUL                              R12 R4 R13
       47 DUPTABLE                         R15 K15 [{["instance"], ["property"] = "C0", ["previous"]}]
       48 SETTABLEKS                       R10 R15 K12 ["instance"]
       50 GETTABLEKS                       R16 R10 K11 ["C0"]
       52 SETTABLEKS                       R16 R15 K14 ["previous"]
       54 FASTCALL2                        TABLE_INSERT R3 R15 ; [+4]
       56 MOVE                             R14 R3
       57 GETIMPORT                        R13 K5 [table.insert]
       59 CALL                             R13 2 0
       60 SETTABLEKS                       R12 R10 K11 ["C0"]
       62 DUPTABLE                         R14 K16 [{["instance"], ["property"] = "Part0", ["previous"]}]
       63 SETTABLEKS                       R10 R14 K12 ["instance"]
       65 GETTABLEKS                       R15 R10 K8 ["Part0"]
       67 SETTABLEKS                       R15 R14 K14 ["previous"]
       69 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
       71 MOVE                             R13 R3
       72 GETIMPORT                        R12 K5 [table.insert]
       74 CALL                             R12 2 0
       75 SETTABLEKS                       R2 R10 K8 ["Part0"]
       77 GETTABLEKS                       R12 R10 K9 ["Part1"]
       79 JUMPIFNOTEQ                      R12 R1 ; [+34]
       81 GETTABLEKS                       R13 R10 K17 ["C1"]
       83 MUL                              R12 R4 R13
       84 DUPTABLE                         R15 K18 [{["instance"], ["property"] = "C1", ["previous"]}]
       85 SETTABLEKS                       R10 R15 K12 ["instance"]
       87 GETTABLEKS                       R16 R10 K17 ["C1"]
       89 SETTABLEKS                       R16 R15 K14 ["previous"]
       91 FASTCALL2                        TABLE_INSERT R3 R15 ; [+4]
       93 MOVE                             R14 R3
       94 GETIMPORT                        R13 K5 [table.insert]
       96 CALL                             R13 2 0
       97 SETTABLEKS                       R12 R10 K17 ["C1"]
       99 DUPTABLE                         R14 K19 [{["instance"], ["property"] = "Part1", ["previous"]}]
      100 SETTABLEKS                       R10 R14 K12 ["instance"]
      102 GETTABLEKS                       R15 R10 K9 ["Part1"]
      104 SETTABLEKS                       R15 R14 K14 ["previous"]
      106 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
      108 MOVE                             R13 R3
      109 GETIMPORT                        R12 K5 [table.insert]
      111 CALL                             R12 2 0
      112 SETTABLEKS                       R2 R10 K9 ["Part1"]
      114 SETTABLEKS                       R11 R10 K10 ["Enabled"]
      116 JUMP                             ; [+98]
      117 LOADK                            R13 K20 ["WeldConstraint"]
      118 NAMECALL                         R11 R10 K7 ["IsA"]
      120 CALL                             R11 2 1
      121 JUMPIF                           R11 ; [+5]
      122 LOADK                            R13 K21 ["NoCollisionConstraint"]
      123 NAMECALL                         R11 R10 K7 ["IsA"]
      125 CALL                             R11 2 1
      126 JUMPIFNOT                        R11 ; [+39]
      127 GETTABLEKS                       R11 R10 K8 ["Part0"]
      129 JUMPIFNOTEQ                      R11 R1 ; [+16]
      131 DUPTABLE                         R13 K16 [{["instance"], ["property"] = "Part0", ["previous"]}]
      132 SETTABLEKS                       R10 R13 K12 ["instance"]
      134 GETTABLEKS                       R14 R10 K8 ["Part0"]
      136 SETTABLEKS                       R14 R13 K14 ["previous"]
      138 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
      140 MOVE                             R12 R3
      141 GETIMPORT                        R11 K5 [table.insert]
      143 CALL                             R11 2 0
      144 SETTABLEKS                       R2 R10 K8 ["Part0"]
      146 GETTABLEKS                       R11 R10 K9 ["Part1"]
      148 JUMPIFNOTEQ                      R11 R1 ; [+66]
      150 DUPTABLE                         R13 K19 [{["instance"], ["property"] = "Part1", ["previous"]}]
      151 SETTABLEKS                       R10 R13 K12 ["instance"]
      153 GETTABLEKS                       R14 R10 K9 ["Part1"]
      155 SETTABLEKS                       R14 R13 K14 ["previous"]
      157 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
      159 MOVE                             R12 R3
      160 GETIMPORT                        R11 K5 [table.insert]
      162 CALL                             R11 2 0
      163 SETTABLEKS                       R2 R10 K9 ["Part1"]
      165 JUMP                             ; [+49]
      166 LOADK                            R13 K22 ["ObjectValue"]
      167 NAMECALL                         R11 R10 K7 ["IsA"]
      169 CALL                             R11 2 1
      170 JUMPIFNOT                        R11 ; [+20]
      171 GETTABLEKS                       R11 R10 K23 ["Value"]
      173 JUMPIFNOTEQ                      R11 R1 ; [+41]
      175 DUPTABLE                         R13 K24 [{["instance"], ["property"] = "Value", ["previous"]}]
      176 SETTABLEKS                       R10 R13 K12 ["instance"]
      178 GETTABLEKS                       R14 R10 K23 ["Value"]
      180 SETTABLEKS                       R14 R13 K14 ["previous"]
      182 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
      184 MOVE                             R12 R3
      185 GETIMPORT                        R11 K5 [table.insert]
      187 CALL                             R11 2 0
      188 SETTABLEKS                       R2 R10 K23 ["Value"]
      190 JUMP                             ; [+24]
      191 LOADK                            R13 K25 ["Model"]
      192 NAMECALL                         R11 R10 K7 ["IsA"]
      194 CALL                             R11 2 1
      195 JUMPIFNOT                        R11 ; [+19]
      196 GETTABLEKS                       R11 R10 K26 ["PrimaryPart"]
      198 JUMPIFNOTEQ                      R11 R1 ; [+16]
      200 DUPTABLE                         R13 K27 [{["instance"], ["property"] = "PrimaryPart", ["previous"]}]
      201 SETTABLEKS                       R10 R13 K12 ["instance"]
      203 GETTABLEKS                       R14 R10 K26 ["PrimaryPart"]
      205 SETTABLEKS                       R14 R13 K14 ["previous"]
      207 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
      209 MOVE                             R12 R3
      210 GETIMPORT                        R11 K5 [table.insert]
      212 CALL                             R11 2 0
      213 SETTABLEKS                       R2 R10 K26 ["PrimaryPart"]
      215 FORGLOOP                         R6 2 ; [-194]
      217 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R4 0
        1 LOADNIL                          R5
        2 LOADNIL                          R6
        3 FORGPREP                         R4
        4 GETTABLE                         R9 R0 R8
        5 SETTABLE                         R9 R1 R8
        6 FORGLOOP                         R4 2 ; [-3]
        8 JUMPIFNOT                        R3 ; [+11]
        9 GETTABLEKS                       R4 R3 K0 ["preservePhysics"]
       11 JUMPIFNOT                        R4 ; [+8]
       12 GETUPVAL                         R4 1
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 FORGPREP                         R4
       16 GETTABLE                         R9 R0 R8
       17 SETTABLE                         R9 R1 R8
       18 FORGLOOP                         R4 2 ; [-3]
       20 NAMECALL                         R4 R0 K1 ["GetAttributes"]
       22 CALL                             R4 1 3
       23 FORGPREP                         R4
       24 MOVE                             R11 R7
       25 MOVE                             R12 R8
       26 NAMECALL                         R9 R1 K2 ["SetAttribute"]
       28 CALL                             R9 3 0
       29 FORGLOOP                         R4 2 ; [-6]
       31 NAMECALL                         R4 R0 K3 ["GetTags"]
       33 CALL                             R4 1 3
       34 FORGPREP                         R4
       35 MOVE                             R11 R8
       36 NAMECALL                         R9 R1 K4 ["AddTag"]
       38 CALL                             R9 2 0
       39 FORGLOOP                         R4 2 ; [-5]
       41 GETTABLEKS                       R4 R1 K5 ["CFrame"]
       43 NAMECALL                         R6 R0 K6 ["GetPivot"]
       45 CALL                             R6 1 -1
       46 NAMECALL                         R4 R4 K7 ["ToObjectSpace"]
       48 CALL                             R4 -1 1
       49 SETTABLEKS                       R4 R1 K8 ["PivotOffset"]
       51 NEWTABLE                         R4 0 0
       53 NEWTABLE                         R5 0 0
       55 LOADK                            R8 K9 ["MeshPart"]
       56 NAMECALL                         R6 R0 K10 ["IsA"]
       58 CALL                             R6 2 1
       59 LOADB                            R7 0
       60 JUMPIFEQKNIL                     R3 ; [+7]
       62 GETTABLEKS                       R8 R3 K0 ["preservePhysics"]
       64 JUMPIFEQKB                       R8 TRUE ; [+2]
       66 LOADB                            R7 0 +1
       67 LOADB                            R7 1
       68 NEWTABLE                         R8 0 0
       70 JUMPIFNOT                        R7 ; [+11]
       71 GETTABLEKS                       R9 R0 K11 ["Parent"]
       73 SETTABLEKS                       R9 R1 K11 ["Parent"]
       75 GETUPVAL                         R9 2
       76 MOVE                             R10 R2
       77 NAMECALL                         R11 R0 K12 ["GetChildren"]
       79 CALL                             R11 1 -1
       80 CALL                             R9 -1 1
       81 MOVE                             R8 R9
       82 NAMECALL                         R9 R0 K12 ["GetChildren"]
       84 CALL                             R9 1 3
       85 FORGPREP                         R9
       86 LOADK                            R16 K13 ["SurfaceAppearance"]
       87 NAMECALL                         R14 R13 K10 ["IsA"]
       89 CALL                             R14 2 1
       90 JUMPIF                           R14 ; [+30]
       91 JUMPIF                           R6 ; [+5]
       92 LOADK                            R16 K14 ["DataModelMesh"]
       93 NAMECALL                         R14 R13 K10 ["IsA"]
       95 CALL                             R14 2 1
       96 JUMPIF                           R14 ; [+24]
       97 FASTCALL2                        TABLE_INSERT R4 R13 ; [+5]
       99 MOVE                             R15 R4
      100 MOVE                             R16 R13
      101 GETIMPORT                        R14 K17 [table.insert]
      103 CALL                             R14 2 0
      104 LOADK                            R16 K18 ["Attachment"]
      105 NAMECALL                         R14 R13 K10 ["IsA"]
      107 CALL                             R14 2 1
      108 JUMPIFNOT                        R14 ; [+10]
      109 GETTABLEKS                       R14 R13 K5 ["CFrame"]
      111 SETTABLE                         R14 R5 R13
      112 GETTABLEKS                       R14 R13 K19 ["WorldCFrame"]
      114 SETTABLEKS                       R1 R13 K11 ["Parent"]
      116 SETTABLEKS                       R14 R13 K19 ["WorldCFrame"]
      118 JUMP                             ; [+2]
      119 SETTABLEKS                       R1 R13 K11 ["Parent"]
      121 FORGLOOP                         R9 2 ; [-36]
      123 MOVE                             R10 R8
      124 LOADNIL                          R11
      125 LOADNIL                          R12
      126 FORGPREP                         R10
      127 LOADB                            R15 1
      128 SETTABLEKS                       R15 R14 K20 ["Enabled"]
      130 FORGLOOP                         R10 2 ; [-4]
      132 JUMPIF                           R7 ; [+4]
      133 GETTABLEKS                       R9 R0 K11 ["Parent"]
      135 SETTABLEKS                       R9 R1 K11 ["Parent"]
      137 NEWTABLE                         R9 0 0
      139 GETUPVAL                         R10 3
      140 MOVE                             R11 R2
      141 MOVE                             R12 R0
      142 MOVE                             R13 R1
      143 MOVE                             R14 R9
      144 CALL                             R10 4 0
      145 LOADNIL                          R10
      146 SETTABLEKS                       R10 R0 K11 ["Parent"]
      148 DUPTABLE                         R10 K27 [{"original", "replacement", "movedChildren", "attachmentCFrames", "changes", "constraintScope"}]
      149 SETTABLEKS                       R0 R10 K21 ["original"]
      151 SETTABLEKS                       R1 R10 K22 ["replacement"]
      153 SETTABLEKS                       R4 R10 K23 ["movedChildren"]
      155 SETTABLEKS                       R5 R10 K24 ["attachmentCFrames"]
      157 SETTABLEKS                       R9 R10 K25 ["changes"]
      159 JUMPIFNOT                        R7 ; [+2]
      160 MOVE                             R11 R2
      161 JUMP                             ; [+1]
      162 LOADNIL                          R11
      163 SETTABLEKS                       R11 R10 K26 ["constraintScope"]
      165 RETURN                           R10 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["original"]
        2 GETTABLEKS                       R2 R0 K1 ["replacement"]
        4 GETTABLEKS                       R3 R2 K2 ["Parent"]
        6 SETTABLEKS                       R3 R1 K2 ["Parent"]
        8 GETTABLEKS                       R3 R0 K3 ["constraintScope"]
       10 JUMPIFNOT                        R3 ; [+6]
       11 GETUPVAL                         R4 0
       12 MOVE                             R5 R3
       13 GETTABLEKS                       R6 R0 K4 ["movedChildren"]
       15 CALL                             R4 2 1
       16 JUMP                             ; [+2]
       17 NEWTABLE                         R4 0 0
       19 GETTABLEKS                       R5 R0 K4 ["movedChildren"]
       21 LOADNIL                          R6
       22 LOADNIL                          R7
       23 FORGPREP                         R5
       24 SETTABLEKS                       R1 R9 K2 ["Parent"]
       26 LOADK                            R12 K5 ["Attachment"]
       27 NAMECALL                         R10 R9 K6 ["IsA"]
       29 CALL                             R10 2 1
       30 JUMPIFNOT                        R10 ; [+6]
       31 GETTABLEKS                       R11 R0 K7 ["attachmentCFrames"]
       33 GETTABLE                         R10 R11 R9
       34 JUMPIFNOT                        R10 ; [+2]
       35 SETTABLEKS                       R10 R9 K8 ["CFrame"]
       37 FORGLOOP                         R5 2 ; [-14]
       39 MOVE                             R5 R4
       40 LOADNIL                          R6
       41 LOADNIL                          R7
       42 FORGPREP                         R5
       43 LOADB                            R10 1
       44 SETTABLEKS                       R10 R9 K9 ["Enabled"]
       46 FORGLOOP                         R5 2 ; [-4]
       48 NEWTABLE                         R5 0 0
       50 GETTABLEKS                       R6 R0 K10 ["changes"]
       52 LOADNIL                          R7
       53 LOADNIL                          R8
       54 FORGPREP                         R6
       55 GETTABLEKS                       R11 R10 K11 ["instance"]
       57 LOADK                            R14 K12 ["JointInstance"]
       58 NAMECALL                         R12 R11 K6 ["IsA"]
       60 CALL                             R12 2 1
       61 JUMPIFNOT                        R12 ; [+9]
       62 GETTABLE                         R12 R5 R11
       63 JUMPIFNOTEQKNIL                  R12 ; [+7]
       65 GETTABLEKS                       R12 R11 K9 ["Enabled"]
       67 SETTABLE                         R12 R5 R11
       68 LOADB                            R12 0
       69 SETTABLEKS                       R12 R11 K9 ["Enabled"]
       71 FORGLOOP                         R6 2 ; [-17]
       73 GETTABLEKS                       R9 R0 K10 ["changes"]
       75 LENGTH                           R8 R9
       76 LOADN                            R6 1
       77 LOADN                            R7 -1
       78 FORNPREP                         R6
       79 GETTABLEKS                       R10 R0 K10 ["changes"]
       81 GETTABLE                         R9 R10 R8
       82 GETTABLEKS                       R10 R9 K11 ["instance"]
       84 GETTABLEKS                       R11 R9 K13 ["property"]
       86 GETTABLEKS                       R12 R9 K14 ["previous"]
       88 SETTABLE                         R12 R10 R11
       89 FORNLOOP                         R6
       90 MOVE                             R6 R5
       91 LOADNIL                          R7
       92 LOADNIL                          R8
       93 FORGPREP                         R6
       94 SETTABLEKS                       R10 R9 K9 ["Enabled"]
       96 FORGLOOP                         R6 2 ; [-3]
       98 LOADNIL                          R6
       99 SETTABLEKS                       R6 R2 K2 ["Parent"]
      101 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 NEWTABLE                         R1 0 10
        5 LOADK                            R2 K0 ["Name"]
        6 LOADK                            R3 K1 ["Anchored"]
        7 LOADK                            R4 K2 ["CanCollide"]
        8 LOADK                            R5 K3 ["CanQuery"]
        9 LOADK                            R6 K4 ["CanTouch"]
       10 LOADK                            R7 K5 ["CastShadow"]
       11 LOADK                            R8 K6 ["Massless"]
       12 LOADK                            R9 K7 ["CollisionGroup"]
       13 LOADK                            R10 K8 ["Transparency"]
       14 LOADK                            R11 K9 ["Locked"]
       15 SETLIST                          R1 R2 10 [1]
       17 DUPCLOSURE                       R2 K10 [PROTO_0]
       18 DUPCLOSURE                       R3 K11 [PROTO_1]
       19 DUPCLOSURE                       R4 K12 [PROTO_2]
       20 DUPCLOSURE                       R5 K13 [PROTO_3]
       21 NEWTABLE                         R6 0 2
       23 LOADK                            R7 K14 ["CustomPhysicalProperties"]
       24 LOADK                            R8 K15 ["RootPriority"]
       25 SETLIST                          R6 R7 2 [1]
       27 DUPCLOSURE                       R7 K16 [PROTO_4]
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R6
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R5
       32 SETTABLEKS                       R7 R0 K17 ["reinsert"]
       34 DUPCLOSURE                       R7 K18 [PROTO_5]
       35 CAPTURE                          VAL R3
       36 SETTABLEKS                       R7 R0 K19 ["undo"]
       38 RETURN                           R0 1
