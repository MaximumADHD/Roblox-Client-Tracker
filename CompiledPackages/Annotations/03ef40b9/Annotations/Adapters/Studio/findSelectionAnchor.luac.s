PROTO_0:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+5]
        5 LOADK                            R3 K2 ["Terrain"]
        6 NAMECALL                         R1 R0 K1 ["IsA"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 0
       12 OR                               R1 R2 R0
       13 SETUPVAL                         R1 0
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R3 R0 K3 ["Position"]
       17 NAMECALL                         R1 R1 K4 ["WorldToViewportPoint"]
       19 CALL                             R1 2 2
       20 JUMPIFNOT                        R2 ; [+16]
       21 GETIMPORT                        R4 K7 [Vector2.new]
       23 GETTABLEKS                       R5 R1 K8 ["X"]
       25 GETTABLEKS                       R6 R1 K9 ["Y"]
       27 CALL                             R4 2 1
       28 GETUPVAL                         R5 2
       29 SUB                              R3 R4 R5
       30 GETTABLEKS                       R3 R3 K10 ["Magnitude"]
       32 GETUPVAL                         R4 3
       33 JUMPIFNOTLT                      R3 R4 ; [+3]
       35 SETUPVAL                         R0 4
       36 SETUPVAL                         R3 3
       37 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CurrentCamera"]
        3 JUMPIF                           R2 ; [+4]
        4 DUPTABLE                         R3 K4 [{["kind"] = "screen", ["position"]}]
        5 SETTABLEKS                       R1 R3 K3 ["position"]
        7 RETURN                           R3 1
        8 NEWTABLE                         R3 0 0
       10 MOVE                             R4 R0
       11 LOADNIL                          R5
       12 LOADNIL                          R6
       13 FORGPREP                         R4
       14 LOADK                            R11 K5 ["BasePart"]
       15 NAMECALL                         R9 R8 K6 ["IsA"]
       17 CALL                             R9 2 1
       18 JUMPIF                           R9 ; [+5]
       19 LOADK                            R11 K7 ["Model"]
       20 NAMECALL                         R9 R8 K6 ["IsA"]
       22 CALL                             R9 2 1
       23 JUMPIFNOT                        R9 ; [+12]
       24 GETUPVAL                         R11 0
       25 NAMECALL                         R9 R8 K8 ["IsDescendantOf"]
       27 CALL                             R9 2 1
       28 JUMPIFNOT                        R9 ; [+7]
       29 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       31 MOVE                             R10 R3
       32 MOVE                             R11 R8
       33 GETIMPORT                        R9 K11 [table.insert]
       35 CALL                             R9 2 0
       36 FORGLOOP                         R4 2 ; [-23]
       38 LENGTH                           R4 R3
       39 JUMPIFNOTEQKN                    R4 K12 [0] ; [+5]
       41 DUPTABLE                         R4 K4 [{["kind"] = "screen", ["position"]}]
       42 SETTABLEKS                       R1 R4 K3 ["position"]
       44 RETURN                           R4 1
       45 GETTABLEKS                       R4 R2 K13 ["ViewportSize"]
       47 LOADB                            R5 0
       48 GETTABLEKS                       R6 R1 K14 ["X"]
       50 LOADN                            R7 0
       51 JUMPIFNOTLE                      R7 R6 ; [+22]
       53 LOADB                            R5 0
       54 GETTABLEKS                       R6 R1 K15 ["Y"]
       56 LOADN                            R7 0
       57 JUMPIFNOTLE                      R7 R6 ; [+16]
       59 LOADB                            R5 0
       60 GETTABLEKS                       R6 R1 K14 ["X"]
       62 GETTABLEKS                       R7 R4 K14 ["X"]
       64 JUMPIFNOTLT                      R6 R7 ; [+9]
       66 GETTABLEKS                       R6 R1 K15 ["Y"]
       68 GETTABLEKS                       R7 R4 K15 ["Y"]
       70 JUMPIFLT                         R6 R7 ; [+2]
       72 LOADB                            R5 0 +1
       73 LOADB                            R5 1
       74 JUMPIFNOT                        R5 ; [+62]
       75 GETIMPORT                        R6 K18 [RaycastParams.new]
       77 CALL                             R6 0 1
       78 GETIMPORT                        R7 K22 [Enum.RaycastFilterType.Include]
       80 SETTABLEKS                       R7 R6 K23 ["FilterType"]
       82 SETTABLEKS                       R3 R6 K24 ["FilterDescendantsInstances"]
       84 GETTABLEKS                       R9 R1 K14 ["X"]
       86 GETTABLEKS                       R10 R1 K15 ["Y"]
       88 NAMECALL                         R7 R2 K25 ["ViewportPointToRay"]
       90 CALL                             R7 3 1
       91 GETUPVAL                         R8 0
       92 GETTABLEKS                       R10 R7 K26 ["Origin"]
       94 GETTABLEKS                       R12 R7 K28 ["Direction"]
       96 MULK                             R11 R12 K27 [10000]
       97 MOVE                             R12 R6
       98 NAMECALL                         R8 R8 K29 ["Raycast"]
      100 CALL                             R8 4 1
      101 JUMPIFNOT                        R8 ; [+35]
      102 GETTABLEKS                       R9 R8 K30 ["Instance"]
      104 LOADK                            R11 K31 ["Terrain"]
      105 NAMECALL                         R9 R9 K6 ["IsA"]
      107 CALL                             R9 2 1
      108 JUMPIF                           R9 ; [+28]
      109 GETTABLEKS                       R9 R8 K30 ["Instance"]
      111 GETTABLEKS                       R9 R9 K32 ["Transparency"]
      113 LOADN                            R10 1
      114 JUMPIFNOTLT                      R9 R10 ; [+22]
      116 DUPTABLE                         R9 K36 [{["kind"] = "world", ["position"], ["part"], ["localPosition"]}]
      117 GETTABLEKS                       R10 R8 K37 ["Position"]
      119 SETTABLEKS                       R10 R9 K3 ["position"]
      121 GETTABLEKS                       R10 R8 K30 ["Instance"]
      123 SETTABLEKS                       R10 R9 K34 ["part"]
      125 GETTABLEKS                       R10 R8 K30 ["Instance"]
      127 GETTABLEKS                       R10 R10 K38 ["CFrame"]
      129 GETTABLEKS                       R12 R8 K37 ["Position"]
      131 NAMECALL                         R10 R10 K39 ["PointToObjectSpace"]
      133 CALL                             R10 2 1
      134 SETTABLEKS                       R10 R9 K35 ["localPosition"]
      136 RETURN                           R9 1
      137 JUMPIFNOT                        R5 ; [+2]
      138 MOVE                             R6 R1
      139 JUMP                             ; [+1]
      140 DIVK                             R6 R4 K40 [2]
      141 LOADNIL                          R7
      142 LOADNIL                          R8
      143 LOADK                            R9 K41 [Infinity]
      144 NEWCLOSURE                       R10 P0
      145 CAPTURE                          REF R8
      146 CAPTURE                          VAL R2
      147 CAPTURE                          VAL R6
      148 CAPTURE                          REF R9
      149 CAPTURE                          REF R7
      150 MOVE                             R11 R3
      151 LOADNIL                          R12
      152 LOADNIL                          R13
      153 FORGPREP                         R11
      154 LOADK                            R18 K5 ["BasePart"]
      155 NAMECALL                         R16 R15 K6 ["IsA"]
      157 CALL                             R16 2 1
      158 JUMPIFNOT                        R16 ; [+4]
      159 MOVE                             R16 R10
      160 MOVE                             R17 R15
      161 CALL                             R16 1 0
      162 JUMP                             ; [+19]
      163 GETTABLEKS                       R16 R15 K42 ["PrimaryPart"]
      165 JUMPIFNOT                        R16 ; [+7]
      166 MOVE                             R20 R15
      167 NAMECALL                         R18 R16 K8 ["IsDescendantOf"]
      169 CALL                             R18 2 1
      170 JUMPIFNOT                        R18 ; [+2]
      171 MOVE                             R17 R16
      172 JUMP                             ; [+5]
      173 LOADK                            R19 K5 ["BasePart"]
      174 LOADB                            R20 1
      175 NAMECALL                         R17 R15 K43 ["FindFirstChildWhichIsA"]
      177 CALL                             R17 3 1
      178 JUMPIFNOT                        R17 ; [+3]
      179 MOVE                             R18 R10
      180 MOVE                             R19 R17
      181 CALL                             R18 1 0
      182 FORGLOOP                         R11 2 ; [-29]
      184 OR                               R11 R7 R8
      185 JUMPIFNOT                        R11 ; [+8]
      186 DUPTABLE                         R12 K45 [{["kind"] = "world", ["position"], ["part"], ["localPosition"] = {0, 0, 0}}]
      187 GETTABLEKS                       R13 R11 K37 ["Position"]
      189 SETTABLEKS                       R13 R12 K3 ["position"]
      191 SETTABLEKS                       R11 R12 K34 ["part"]
      193 JUMP                             ; [+3]
      194 DUPTABLE                         R12 K4 [{["kind"] = "screen", ["position"]}]
      195 SETTABLEKS                       R1 R12 K3 ["position"]
      197 CLOSEUPVALS                      R7
      198 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Viewport"]
       17 GETTABLEKS                       R3 R3 K11 ["Types"]
       19 CALL                             R2 1 1
       20 DUPCLOSURE                       R3 K12 [PROTO_1]
       21 CAPTURE                          VAL R0
       22 RETURN                           R3 1
