PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R7 1
        2 GETTABLE                         R6 R7 R0
        3 GETUPVAL                         R8 1
        4 GETTABLE                         R7 R8 R1
        5 GETUPVAL                         R9 1
        6 GETTABLE                         R8 R9 R2
        7 NAMECALL                         R4 R4 K0 ["AddTriangle"]
        9 CALL                             R4 4 0
       10 GETUPVAL                         R4 0
       11 GETUPVAL                         R7 1
       12 GETTABLE                         R6 R7 R0
       13 GETUPVAL                         R8 1
       14 GETTABLE                         R7 R8 R2
       15 GETUPVAL                         R9 1
       16 GETTABLE                         R8 R9 R3
       17 NAMECALL                         R4 R4 K0 ["AddTriangle"]
       19 CALL                             R4 4 0
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["CreateEditableMesh"]
        3 CALL                             R1 1 1
        4 NEWTABLE                         R2 0 8
        6 GETTABLEKS                       R6 R0 K2 ["X"]
        8 MINUS                            R5 R6
        9 DIVK                             R4 R5 K1 [2]
       10 GETTABLEKS                       R7 R0 K3 ["Y"]
       12 MINUS                            R6 R7
       13 DIVK                             R5 R6 K1 [2]
       14 GETTABLEKS                       R8 R0 K4 ["Z"]
       16 MINUS                            R7 R8
       17 DIVK                             R6 R7 K1 [2]
       18 FASTCALL                         VECTOR ; [+2]
       19 GETIMPORT                        R3 K7 [Vector3.new]
       21 CALL                             R3 3 1
       22 GETTABLEKS                       R6 R0 K2 ["X"]
       24 DIVK                             R5 R6 K1 [2]
       25 GETTABLEKS                       R8 R0 K3 ["Y"]
       27 MINUS                            R7 R8
       28 DIVK                             R6 R7 K1 [2]
       29 GETTABLEKS                       R9 R0 K4 ["Z"]
       31 MINUS                            R8 R9
       32 DIVK                             R7 R8 K1 [2]
       33 FASTCALL                         VECTOR ; [+2]
       34 GETIMPORT                        R4 K7 [Vector3.new]
       36 CALL                             R4 3 1
       37 GETTABLEKS                       R7 R0 K2 ["X"]
       39 DIVK                             R6 R7 K1 [2]
       40 GETTABLEKS                       R8 R0 K3 ["Y"]
       42 DIVK                             R7 R8 K1 [2]
       43 GETTABLEKS                       R10 R0 K4 ["Z"]
       45 MINUS                            R9 R10
       46 DIVK                             R8 R9 K1 [2]
       47 FASTCALL                         VECTOR ; [+2]
       48 GETIMPORT                        R5 K7 [Vector3.new]
       50 CALL                             R5 3 1
       51 GETTABLEKS                       R9 R0 K2 ["X"]
       53 MINUS                            R8 R9
       54 DIVK                             R7 R8 K1 [2]
       55 GETTABLEKS                       R9 R0 K3 ["Y"]
       57 DIVK                             R8 R9 K1 [2]
       58 GETTABLEKS                       R11 R0 K4 ["Z"]
       60 MINUS                            R10 R11
       61 DIVK                             R9 R10 K1 [2]
       62 FASTCALL                         VECTOR ; [+2]
       63 GETIMPORT                        R6 K7 [Vector3.new]
       65 CALL                             R6 3 1
       66 GETTABLEKS                       R10 R0 K2 ["X"]
       68 MINUS                            R9 R10
       69 DIVK                             R8 R9 K1 [2]
       70 GETTABLEKS                       R11 R0 K3 ["Y"]
       72 MINUS                            R10 R11
       73 DIVK                             R9 R10 K1 [2]
       74 GETTABLEKS                       R11 R0 K4 ["Z"]
       76 DIVK                             R10 R11 K1 [2]
       77 FASTCALL                         VECTOR ; [+2]
       78 GETIMPORT                        R7 K7 [Vector3.new]
       80 CALL                             R7 3 1
       81 GETTABLEKS                       R10 R0 K2 ["X"]
       83 DIVK                             R9 R10 K1 [2]
       84 GETTABLEKS                       R12 R0 K3 ["Y"]
       86 MINUS                            R11 R12
       87 DIVK                             R10 R11 K1 [2]
       88 GETTABLEKS                       R12 R0 K4 ["Z"]
       90 DIVK                             R11 R12 K1 [2]
       91 FASTCALL                         VECTOR ; [+2]
       92 GETIMPORT                        R8 K7 [Vector3.new]
       94 CALL                             R8 3 1
       95 GETTABLEKS                       R11 R0 K2 ["X"]
       97 DIVK                             R10 R11 K1 [2]
       98 GETTABLEKS                       R12 R0 K3 ["Y"]
      100 DIVK                             R11 R12 K1 [2]
      101 GETTABLEKS                       R13 R0 K4 ["Z"]
      103 DIVK                             R12 R13 K1 [2]
      104 FASTCALL                         VECTOR ; [+2]
      105 GETIMPORT                        R9 K7 [Vector3.new]
      107 CALL                             R9 3 1
      108 GETTABLEKS                       R13 R0 K2 ["X"]
      110 MINUS                            R12 R13
      111 DIVK                             R11 R12 K1 [2]
      112 GETTABLEKS                       R13 R0 K3 ["Y"]
      114 DIVK                             R12 R13 K1 [2]
      115 GETTABLEKS                       R14 R0 K4 ["Z"]
      117 DIVK                             R13 R14 K1 [2]
      118 FASTCALL                         VECTOR ; [+2]
      119 GETIMPORT                        R10 K7 [Vector3.new]
      121 CALL                             R10 3 1
      122 SETLIST                          R2 R3 8 [1]
      124 NEWTABLE                         R3 0 0
      126 MOVE                             R4 R2
      127 LOADNIL                          R5
      128 LOADNIL                          R6
      129 FORGPREP                         R4
      130 MOVE                             R11 R8
      131 NAMECALL                         R9 R1 K8 ["AddVertex"]
      133 CALL                             R9 2 1
      134 SETTABLE                         R9 R3 R7
      135 FORGLOOP                         R4 2 ; [-6]
      137 NEWCLOSURE                       R4 P0
      138 CAPTURE                          VAL R1
      139 CAPTURE                          VAL R3
      140 GETTABLEN                        R7 R3 1
      141 GETTABLEN                        R8 R3 4
      142 GETTABLEN                        R9 R3 3
      143 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      145 CALL                             R5 4 0
      146 GETTABLEN                        R7 R3 1
      147 GETTABLEN                        R8 R3 3
      148 GETTABLEN                        R9 R3 2
      149 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      151 CALL                             R5 4 0
      152 GETTABLEN                        R7 R3 5
      153 GETTABLEN                        R8 R3 6
      154 GETTABLEN                        R9 R3 7
      155 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      157 CALL                             R5 4 0
      158 GETTABLEN                        R7 R3 5
      159 GETTABLEN                        R8 R3 7
      160 GETTABLEN                        R9 R3 8
      161 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      163 CALL                             R5 4 0
      164 GETTABLEN                        R7 R3 1
      165 GETTABLEN                        R8 R3 2
      166 GETTABLEN                        R9 R3 6
      167 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      169 CALL                             R5 4 0
      170 GETTABLEN                        R7 R3 1
      171 GETTABLEN                        R8 R3 6
      172 GETTABLEN                        R9 R3 5
      173 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      175 CALL                             R5 4 0
      176 GETTABLEN                        R7 R3 4
      177 GETTABLEN                        R8 R3 8
      178 GETTABLEN                        R9 R3 7
      179 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      181 CALL                             R5 4 0
      182 GETTABLEN                        R7 R3 4
      183 GETTABLEN                        R8 R3 7
      184 GETTABLEN                        R9 R3 3
      185 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      187 CALL                             R5 4 0
      188 GETTABLEN                        R7 R3 2
      189 GETTABLEN                        R8 R3 3
      190 GETTABLEN                        R9 R3 7
      191 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      193 CALL                             R5 4 0
      194 GETTABLEN                        R7 R3 2
      195 GETTABLEN                        R8 R3 7
      196 GETTABLEN                        R9 R3 6
      197 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      199 CALL                             R5 4 0
      200 GETTABLEN                        R7 R3 1
      201 GETTABLEN                        R8 R3 5
      202 GETTABLEN                        R9 R3 8
      203 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      205 CALL                             R5 4 0
      206 GETTABLEN                        R7 R3 1
      207 GETTABLEN                        R8 R3 8
      208 GETTABLEN                        R9 R3 4
      209 NAMECALL                         R5 R1 K9 ["AddTriangle"]
      211 CALL                             R5 4 0
      212 GETUPVAL                         R5 0
      213 GETIMPORT                        R7 K12 [Content.fromObject]
      215 MOVE                             R8 R1
      216 CALL                             R7 1 -1
      217 NAMECALL                         R5 R5 K13 ["CreateMeshPartAsync"]
      219 CALL                             R5 -1 -1
      220 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AssetService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_1]
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1
