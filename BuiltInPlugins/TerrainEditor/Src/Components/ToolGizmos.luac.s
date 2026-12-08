PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 JUMPIFEQKN                       R0 K0 [-1] ; [+9]
        5 GETUPVAL                         R0 2
        6 NAMECALL                         R0 R0 K1 ["enable"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 3
       10 LOADB                            R1 1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0
       13 GETUPVAL                         R0 2
       14 NAMECALL                         R0 R0 K2 ["disable"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 LOADB                            R4 0
       10 CALL                             R3 1 2
       11 GETUPVAL                         R5 3
       12 MOVE                             R6 R1
       13 MOVE                             R7 R3
       14 CALL                             R5 2 4
       15 GETUPVAL                         R9 4
       16 MOVE                             R10 R1
       17 MOVE                             R11 R3
       18 CALL                             R9 2 1
       19 GETUPVAL                         R10 5
       20 GETTABLEKS                       R11 R2 K1 ["Activation"]
       22 MOVE                             R12 R4
       23 NEWTABLE                         R13 0 0
       25 CALL                             R10 3 0
       26 NAMECALL                         R10 R1 K2 ["getToolIndex"]
       28 CALL                             R10 1 1
       29 GETUPVAL                         R11 6
       30 NEWCLOSURE                       R12 P0
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R10
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R4
       35 NEWTABLE                         R13 0 2
       37 MOVE                             R14 R10
       38 MOVE                             R15 R3
       39 SETLIST                          R13 R14 2 [1]
       41 CALL                             R11 2 0
       42 JUMPIF                           R3 ; [+9]
       43 GETUPVAL                         R11 7
       44 GETTABLEKS                       R11 R11 K3 ["createElement"]
       46 GETUPVAL                         R12 8
       47 MOVE                             R13 R0
       48 NEWTABLE                         R14 0 0
       50 CALL                             R11 3 -1
       51 RETURN                           R11 -1
       52 NEWTABLE                         R11 0 0
       54 MOVE                             R12 R5
       55 LOADNIL                          R13
       56 LOADNIL                          R14
       57 FORGPREP                         R12
       58 GETUPVAL                         R18 9
       59 GETTABLEKS                       R19 R16 K4 ["Schema"]
       61 GETTABLEKS                       R19 R19 K5 ["Type"]
       63 GETTABLE                         R17 R18 R19
       64 JUMPIF                           R17 ; [+11]
       65 GETIMPORT                        R18 K7 [error]
       67 LOADK                            R19 K8 ["No renderer found for gizmo schema %*"]
       68 GETTABLEKS                       R21 R16 K4 ["Schema"]
       70 GETTABLEKS                       R21 R21 K5 ["Type"]
       72 NAMECALL                         R19 R19 K9 ["format"]
       74 CALL                             R19 2 1
       75 CALL                             R18 1 0
       76 GETTABLEKS                       R18 R16 K10 ["Id"]
       78 GETUPVAL                         R19 7
       79 GETTABLEKS                       R19 R19 K3 ["createElement"]
       81 MOVE                             R20 R17
       82 GETUPVAL                         R21 10
       83 GETTABLEKS                       R21 R21 K11 ["join"]
       85 MOVE                             R22 R16
       86 DUPTABLE                         R23 K15 [{"Tool", "FromSelf", "Save"}]
       87 GETTABLEKS                       R24 R7 K16 ["_name"]
       89 SETTABLEKS                       R24 R23 K12 ["Tool"]
       91 SETTABLEKS                       R8 R23 K13 ["FromSelf"]
       93 NEWCLOSURE                       R24 P1
       94 CAPTURE                          VAL R6
       95 SETTABLEKS                       R24 R23 K14 ["Save"]
       97 CALL                             R21 2 -1
       98 CALL                             R19 -1 1
       99 SETTABLE                         R19 R11 R18
      100 FORGLOOP                         R12 2 ; [-43]
      102 JUMPIFNOT                        R9 ; [+12]
      103 GETUPVAL                         R12 11
      104 GETTABLEKS                       R12 R12 K17 ["Note"]
      106 GETUPVAL                         R13 7
      107 GETTABLEKS                       R13 R13 K3 ["createElement"]
      109 GETUPVAL                         R14 12
      110 DUPTABLE                         R15 K19 [{"Key"}]
      111 SETTABLEKS                       R9 R15 K18 ["Key"]
      113 CALL                             R13 2 1
      114 SETTABLE                         R13 R11 R12
      115 GETUPVAL                         R12 7
      116 GETTABLEKS                       R12 R12 K3 ["createElement"]
      118 GETUPVAL                         R13 8
      119 MOVE                             R14 R0
      120 MOVE                             R15 R11
      121 CALL                             R12 3 -1
      122 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["useEffect"]
       30 GETTABLEKS                       R5 R2 K11 ["useState"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K12 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Hooks"]
       38 GETTABLEKS                       R7 R7 K14 ["useEventConnection"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K5 [require]
       43 GETTABLEKS                       R8 R0 K12 ["Src"]
       45 GETTABLEKS                       R8 R8 K13 ["Hooks"]
       47 GETTABLEKS                       R8 R8 K15 ["useGizmos"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K5 [require]
       52 GETTABLEKS                       R9 R0 K12 ["Src"]
       54 GETTABLEKS                       R9 R9 K13 ["Hooks"]
       56 GETTABLEKS                       R9 R9 K16 ["useNote"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K5 [require]
       61 GETTABLEKS                       R10 R0 K12 ["Src"]
       63 GETTABLEKS                       R10 R10 K17 ["Components"]
       65 GETTABLEKS                       R10 R10 K18 ["Gizmos"]
       67 GETTABLEKS                       R10 R10 K19 ["Brush"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K5 [require]
       72 GETTABLEKS                       R11 R0 K12 ["Src"]
       74 GETTABLEKS                       R11 R11 K17 ["Components"]
       76 GETTABLEKS                       R11 R11 K18 ["Gizmos"]
       78 GETTABLEKS                       R11 R11 K20 ["Plane"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K12 ["Src"]
       85 GETTABLEKS                       R12 R12 K17 ["Components"]
       87 GETTABLEKS                       R12 R12 K18 ["Gizmos"]
       89 GETTABLEKS                       R12 R12 K21 ["Region"]
       91 CALL                             R11 1 1
       92 GETIMPORT                        R12 K5 [require]
       94 GETTABLEKS                       R13 R0 K12 ["Src"]
       96 GETTABLEKS                       R13 R13 K17 ["Components"]
       98 GETTABLEKS                       R13 R13 K18 ["Gizmos"]
      100 GETTABLEKS                       R13 R13 K22 ["Note"]
      102 CALL                             R12 1 1
      103 GETIMPORT                        R13 K5 [require]
      105 GETTABLEKS                       R14 R0 K12 ["Src"]
      107 GETTABLEKS                       R14 R14 K23 ["Controllers"]
      109 GETTABLEKS                       R14 R14 K24 ["PluginController"]
      111 CALL                             R13 1 1
      112 GETIMPORT                        R14 K5 [require]
      114 GETTABLEKS                       R15 R0 K12 ["Src"]
      116 GETTABLEKS                       R15 R15 K23 ["Controllers"]
      118 GETTABLEKS                       R15 R15 K25 ["ToolController"]
      120 CALL                             R14 1 1
      121 GETTABLEKS                       R15 R3 K26 ["UI"]
      123 GETTABLEKS                       R16 R15 K27 ["Pane"]
      125 GETIMPORT                        R17 K5 [require]
      127 GETTABLEKS                       R18 R0 K12 ["Src"]
      129 GETTABLEKS                       R18 R18 K28 ["Types"]
      131 CALL                             R17 1 1
      132 GETTABLEKS                       R18 R17 K29 ["Gizmo"]
      134 NEWTABLE                         R19 4 0
      136 GETTABLEKS                       R20 R18 K19 ["Brush"]
      138 SETTABLE                         R9 R19 R20
      139 GETTABLEKS                       R20 R18 K20 ["Plane"]
      141 SETTABLE                         R10 R19 R20
      142 GETTABLEKS                       R20 R18 K21 ["Region"]
      144 SETTABLE                         R11 R19 R20
      145 DUPCLOSURE                       R20 K30 [PROTO_2]
      146 CAPTURE                          VAL R14
      147 CAPTURE                          VAL R13
      148 CAPTURE                          VAL R5
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R8
      151 CAPTURE                          VAL R6
      152 CAPTURE                          VAL R4
      153 CAPTURE                          VAL R2
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R19
      156 CAPTURE                          VAL R1
      157 CAPTURE                          VAL R18
      158 CAPTURE                          VAL R12
      159 RETURN                           R20 1
