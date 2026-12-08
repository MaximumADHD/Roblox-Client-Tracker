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

PROTO_2:
        0 GETUPVAL                         R3 0
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 GETTABLE                         R8 R0 R7
        5 SETTABLE                         R8 R1 R7
        6 FORGLOOP                         R3 2 ; [-3]
        8 NAMECALL                         R3 R0 K0 ["GetAttributes"]
       10 CALL                             R3 1 3
       11 FORGPREP                         R3
       12 MOVE                             R10 R6
       13 MOVE                             R11 R7
       14 NAMECALL                         R8 R1 K1 ["SetAttribute"]
       16 CALL                             R8 3 0
       17 FORGLOOP                         R3 2 ; [-6]
       19 NAMECALL                         R3 R0 K2 ["GetTags"]
       21 CALL                             R3 1 3
       22 FORGPREP                         R3
       23 MOVE                             R10 R7
       24 NAMECALL                         R8 R1 K3 ["AddTag"]
       26 CALL                             R8 2 0
       27 FORGLOOP                         R3 2 ; [-5]
       29 NEWTABLE                         R3 0 0
       31 NEWTABLE                         R4 0 0
       33 NAMECALL                         R5 R0 K4 ["GetChildren"]
       35 CALL                             R5 1 3
       36 FORGPREP                         R5
       37 LOADK                            R12 K5 ["SurfaceAppearance"]
       38 NAMECALL                         R10 R9 K6 ["IsA"]
       40 CALL                             R10 2 1
       41 JUMPIF                           R10 ; [+24]
       42 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       44 MOVE                             R11 R3
       45 MOVE                             R12 R9
       46 GETIMPORT                        R10 K9 [table.insert]
       48 CALL                             R10 2 0
       49 LOADK                            R12 K10 ["Attachment"]
       50 NAMECALL                         R10 R9 K6 ["IsA"]
       52 CALL                             R10 2 1
       53 JUMPIFNOT                        R10 ; [+10]
       54 GETTABLEKS                       R10 R9 K11 ["CFrame"]
       56 SETTABLE                         R10 R4 R9
       57 GETTABLEKS                       R10 R9 K12 ["WorldCFrame"]
       59 SETTABLEKS                       R1 R9 K13 ["Parent"]
       61 SETTABLEKS                       R10 R9 K12 ["WorldCFrame"]
       63 JUMP                             ; [+2]
       64 SETTABLEKS                       R1 R9 K13 ["Parent"]
       66 FORGLOOP                         R5 2 ; [-30]
       68 GETTABLEKS                       R5 R0 K13 ["Parent"]
       70 SETTABLEKS                       R5 R1 K13 ["Parent"]
       72 NEWTABLE                         R5 0 0
       74 GETUPVAL                         R6 1
       75 MOVE                             R7 R2
       76 MOVE                             R8 R0
       77 MOVE                             R9 R1
       78 MOVE                             R10 R5
       79 CALL                             R6 4 0
       80 LOADNIL                          R6
       81 SETTABLEKS                       R6 R0 K13 ["Parent"]
       83 DUPTABLE                         R6 K19 [{"original", "replacement", "movedChildren", "attachmentCFrames", "changes"}]
       84 SETTABLEKS                       R0 R6 K14 ["original"]
       86 SETTABLEKS                       R1 R6 K15 ["replacement"]
       88 SETTABLEKS                       R3 R6 K16 ["movedChildren"]
       90 SETTABLEKS                       R4 R6 K17 ["attachmentCFrames"]
       92 SETTABLEKS                       R5 R6 K18 ["changes"]
       94 RETURN                           R6 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["original"]
        2 GETTABLEKS                       R2 R0 K1 ["replacement"]
        4 GETTABLEKS                       R3 R2 K2 ["Parent"]
        6 SETTABLEKS                       R3 R1 K2 ["Parent"]
        8 GETTABLEKS                       R3 R0 K3 ["movedChildren"]
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 FORGPREP                         R3
       13 SETTABLEKS                       R1 R7 K2 ["Parent"]
       15 LOADK                            R10 K4 ["Attachment"]
       16 NAMECALL                         R8 R7 K5 ["IsA"]
       18 CALL                             R8 2 1
       19 JUMPIFNOT                        R8 ; [+6]
       20 GETTABLEKS                       R9 R0 K6 ["attachmentCFrames"]
       22 GETTABLE                         R8 R9 R7
       23 JUMPIFNOT                        R8 ; [+2]
       24 SETTABLEKS                       R8 R7 K7 ["CFrame"]
       26 FORGLOOP                         R3 2 ; [-14]
       28 NEWTABLE                         R3 0 0
       30 GETTABLEKS                       R4 R0 K8 ["changes"]
       32 LOADNIL                          R5
       33 LOADNIL                          R6
       34 FORGPREP                         R4
       35 GETTABLEKS                       R9 R8 K9 ["instance"]
       37 LOADK                            R12 K10 ["JointInstance"]
       38 NAMECALL                         R10 R9 K5 ["IsA"]
       40 CALL                             R10 2 1
       41 JUMPIFNOT                        R10 ; [+9]
       42 GETTABLE                         R10 R3 R9
       43 JUMPIFNOTEQKNIL                  R10 ; [+7]
       45 GETTABLEKS                       R10 R9 K11 ["Enabled"]
       47 SETTABLE                         R10 R3 R9
       48 LOADB                            R10 0
       49 SETTABLEKS                       R10 R9 K11 ["Enabled"]
       51 FORGLOOP                         R4 2 ; [-17]
       53 GETTABLEKS                       R7 R0 K8 ["changes"]
       55 LENGTH                           R6 R7
       56 LOADN                            R4 1
       57 LOADN                            R5 -1
       58 FORNPREP                         R4
       59 GETTABLEKS                       R8 R0 K8 ["changes"]
       61 GETTABLE                         R7 R8 R6
       62 GETTABLEKS                       R8 R7 K9 ["instance"]
       64 GETTABLEKS                       R9 R7 K12 ["property"]
       66 GETTABLEKS                       R10 R7 K13 ["previous"]
       68 SETTABLE                         R10 R8 R9
       69 FORNLOOP                         R4
       70 MOVE                             R4 R3
       71 LOADNIL                          R5
       72 LOADNIL                          R6
       73 FORGPREP                         R4
       74 SETTABLEKS                       R8 R7 K11 ["Enabled"]
       76 FORGLOOP                         R4 2 ; [-3]
       78 LOADNIL                          R4
       79 SETTABLEKS                       R4 R2 K2 ["Parent"]
       81 RETURN                           R0 0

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
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R3
       22 SETTABLEKS                       R4 R0 K13 ["reinsert"]
       24 DUPCLOSURE                       R4 K14 [PROTO_3]
       25 SETTABLEKS                       R4 R0 K15 ["undo"]
       27 RETURN                           R0 1
