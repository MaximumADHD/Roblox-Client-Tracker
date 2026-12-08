PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["index"]
        2 GETTABLEKS                       R4 R1 K0 ["index"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R2 K2 [{"kind", "children"}]
        1 SETTABLEKS                       R0 R2 K0 ["kind"]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R2 K1 ["children"]
        7 NEWTABLE                         R3 0 0
        9 MOVE                             R4 R1
       10 LOADNIL                          R5
       11 LOADNIL                          R6
       12 FORGPREP                         R4
       13 FASTCALL1                        TYPE R7 ; [+3]
       14 MOVE                             R10 R7
       15 GETIMPORT                        R9 K4 [type]
       17 CALL                             R9 1 1
       18 JUMPIFNOTEQKS                    R9 K5 ["number"] ; [+13]
       20 DUPTABLE                         R11 K8 [{"index", "value"}]
       21 SETTABLEKS                       R7 R11 K6 ["index"]
       23 SETTABLEKS                       R8 R11 K7 ["value"]
       25 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       27 MOVE                             R10 R3
       28 GETIMPORT                        R9 K11 [table.insert]
       30 CALL                             R9 2 0
       31 JUMP                             ; [+4]
       32 GETUPVAL                         R10 0
       33 GETTABLE                         R9 R10 R7
       34 JUMPIF                           R9 ; [+1]
       35 SETTABLE                         R8 R2 R7
       36 FORGLOOP                         R4 2 ; [-24]
       38 GETIMPORT                        R4 K13 [table.sort]
       40 MOVE                             R5 R3
       41 DUPCLOSURE                       R6 K14 [PROTO_0]
       42 CALL                             R4 2 0
       43 MOVE                             R4 R3
       44 LOADNIL                          R5
       45 LOADNIL                          R6
       46 FORGPREP                         R4
       47 GETTABLEKS                       R10 R2 K1 ["children"]
       49 GETTABLEKS                       R11 R8 K7 ["value"]
       51 FASTCALL2                        TABLE_INSERT R10 R11 ; [+3]
       53 GETIMPORT                        R9 K11 [table.insert]
       55 CALL                             R9 2 0
       56 FORGLOOP                         R4 2 ; [-10]
       58 GETTABLEKS                       R4 R1 K1 ["children"]
       60 JUMPIFEQKNIL                     R4 ; [+16]
       62 GETTABLEKS                       R4 R1 K1 ["children"]
       64 LOADNIL                          R5
       65 LOADNIL                          R6
       66 FORGPREP                         R4
       67 GETTABLEKS                       R10 R2 K1 ["children"]
       69 FASTCALL2                        TABLE_INSERT R10 R8 ; [+4]
       71 MOVE                             R11 R8
       72 GETIMPORT                        R9 K11 [table.insert]
       74 CALL                             R9 2 0
       75 FORGLOOP                         R4 2 ; [-9]
       77 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 RETURN                           R1 1

PROTO_4:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 FASTCALL1                        TYPE R6 ; [+3]
        8 MOVE                             R8 R6
        9 GETIMPORT                        R7 K1 [type]
       11 CALL                             R7 1 1
       12 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+22]
       14 GETTABLEKS                       R7 R6 K3 ["contains"]
       16 JUMPIFNOTEQKB                    R7 TRUE ; [+18]
       18 GETTABLEKS                       R8 R6 K4 ["name"]
       20 FASTCALL1                        TYPE R8 ; [+2]
       21 GETIMPORT                        R7 K1 [type]
       23 CALL                             R7 1 1
       24 JUMPIFNOTEQKS                    R7 K5 ["string"] ; [+10]
       26 GETIMPORT                        R7 K7 [string.lower]
       28 GETTABLEKS                       R8 R6 K4 ["name"]
       30 CALL                             R7 1 1
       31 JUMPIFNOTEQ                      R7 R1 ; [+3]
       33 LOADB                            R7 1
       34 RETURN                           R7 1
       35 FORGLOOP                         R2 2 ; [-29]
       37 LOADB                            R2 0
       38 RETURN                           R2 1

PROTO_5:
        0 GETTABLE                         R2 R0 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 DUPTABLE                         R2 K11 [{["kind"] = True, ["children"] = True}]
       15 DUPCLOSURE                       R3 K12 [PROTO_1]
       16 CAPTURE                          VAL R2
       17 DUPCLOSURE                       R4 K13 [PROTO_3]
       18 CAPTURE                          VAL R3
       19 NEWTABLE                         R5 64 0
       21 LOADK                            R7 K14 ["Layout"]
       22 NEWCLOSURE                       R6 P2
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R7
       25 SETTABLEKS                       R6 R5 K14 ["Layout"]
       27 LOADK                            R7 K15 ["Group"]
       28 NEWCLOSURE                       R6 P2
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R7
       31 SETTABLEKS                       R6 R5 K15 ["Group"]
       33 LOADK                            R7 K16 ["Tabs"]
       34 NEWCLOSURE                       R6 P2
       35 CAPTURE                          VAL R3
       36 CAPTURE                          VAL R7
       37 SETTABLEKS                       R6 R5 K16 ["Tabs"]
       39 LOADK                            R7 K17 ["Tab"]
       40 NEWCLOSURE                       R6 P2
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R7
       43 SETTABLEKS                       R6 R5 K17 ["Tab"]
       45 LOADK                            R7 K18 ["Choice"]
       46 NEWCLOSURE                       R6 P2
       47 CAPTURE                          VAL R3
       48 CAPTURE                          VAL R7
       49 SETTABLEKS                       R6 R5 K18 ["Choice"]
       51 LOADK                            R7 K19 ["TextInput"]
       52 NEWCLOSURE                       R6 P2
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R7
       55 SETTABLEKS                       R6 R5 K19 ["TextInput"]
       57 LOADK                            R7 K20 ["TextArea"]
       58 NEWCLOSURE                       R6 P2
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R7
       61 SETTABLEKS                       R6 R5 K20 ["TextArea"]
       63 LOADK                            R7 K21 ["Segmented"]
       64 NEWCLOSURE                       R6 P2
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R7
       67 SETTABLEKS                       R6 R5 K21 ["Segmented"]
       69 LOADK                            R7 K22 ["Media"]
       70 NEWCLOSURE                       R6 P2
       71 CAPTURE                          VAL R3
       72 CAPTURE                          VAL R7
       73 SETTABLEKS                       R6 R5 K22 ["Media"]
       75 LOADK                            R7 K23 ["Icon"]
       76 NEWCLOSURE                       R6 P2
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R7
       79 SETTABLEKS                       R6 R5 K23 ["Icon"]
       81 LOADK                            R7 K24 ["Divider"]
       82 NEWCLOSURE                       R6 P2
       83 CAPTURE                          VAL R3
       84 CAPTURE                          VAL R7
       85 SETTABLEKS                       R6 R5 K24 ["Divider"]
       87 LOADK                            R7 K25 ["Menu"]
       88 NEWCLOSURE                       R6 P2
       89 CAPTURE                          VAL R3
       90 CAPTURE                          VAL R7
       91 SETTABLEKS                       R6 R5 K25 ["Menu"]
       93 LOADK                            R7 K26 ["Table"]
       94 NEWCLOSURE                       R6 P2
       95 CAPTURE                          VAL R3
       96 CAPTURE                          VAL R7
       97 SETTABLEKS                       R6 R5 K26 ["Table"]
       99 LOADK                            R7 K27 ["Entity"]
      100 NEWCLOSURE                       R6 P2
      101 CAPTURE                          VAL R3
      102 CAPTURE                          VAL R7
      103 SETTABLEKS                       R6 R5 K27 ["Entity"]
      105 LOADK                            R7 K28 ["Switch"]
      106 NEWCLOSURE                       R6 P2
      107 CAPTURE                          VAL R3
      108 CAPTURE                          VAL R7
      109 SETTABLEKS                       R6 R5 K28 ["Switch"]
      111 LOADK                            R7 K29 ["Toggle"]
      112 NEWCLOSURE                       R6 P2
      113 CAPTURE                          VAL R3
      114 CAPTURE                          VAL R7
      115 SETTABLEKS                       R6 R5 K29 ["Toggle"]
      117 LOADK                            R7 K30 ["Money"]
      118 NEWCLOSURE                       R6 P2
      119 CAPTURE                          VAL R3
      120 CAPTURE                          VAL R7
      121 SETTABLEKS                       R6 R5 K30 ["Money"]
      123 LOADK                            R7 K31 ["Countries"]
      124 NEWCLOSURE                       R6 P2
      125 CAPTURE                          VAL R3
      126 CAPTURE                          VAL R7
      127 SETTABLEKS                       R6 R5 K31 ["Countries"]
      129 LOADK                            R7 K32 ["Note"]
      130 NEWCLOSURE                       R6 P2
      131 CAPTURE                          VAL R3
      132 CAPTURE                          VAL R7
      133 SETTABLEKS                       R6 R5 K32 ["Note"]
      135 LOADK                            R7 K33 ["Action"]
      136 NEWCLOSURE                       R6 P2
      137 CAPTURE                          VAL R3
      138 CAPTURE                          VAL R7
      139 SETTABLEKS                       R6 R5 K33 ["Action"]
      141 LOADK                            R7 K34 ["Alert"]
      142 NEWCLOSURE                       R6 P2
      143 CAPTURE                          VAL R3
      144 CAPTURE                          VAL R7
      145 SETTABLEKS                       R6 R5 K34 ["Alert"]
      147 LOADK                            R7 K35 ["Effect"]
      148 NEWCLOSURE                       R6 P2
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R7
      151 SETTABLEKS                       R6 R5 K35 ["Effect"]
      153 LOADK                            R7 K36 ["Expect"]
      154 NEWCLOSURE                       R6 P2
      155 CAPTURE                          VAL R3
      156 CAPTURE                          VAL R7
      157 SETTABLEKS                       R6 R5 K36 ["Expect"]
      159 LOADK                            R7 K37 ["Confirm"]
      160 NEWCLOSURE                       R6 P2
      161 CAPTURE                          VAL R3
      162 CAPTURE                          VAL R7
      163 SETTABLEKS                       R6 R5 K37 ["Confirm"]
      165 LOADK                            R7 K38 ["Dialog"]
      166 NEWCLOSURE                       R6 P2
      167 CAPTURE                          VAL R3
      168 CAPTURE                          VAL R7
      169 SETTABLEKS                       R6 R5 K38 ["Dialog"]
      171 LOADK                            R7 K39 ["DialogRequirement"]
      172 NEWCLOSURE                       R6 P2
      173 CAPTURE                          VAL R3
      174 CAPTURE                          VAL R7
      175 SETTABLEKS                       R6 R5 K39 ["DialogRequirement"]
      177 GETTABLEKS                       R6 R1 K40 ["includes"]
      179 SETTABLEKS                       R6 R5 K40 ["includes"]
      181 DUPCLOSURE                       R6 K41 [PROTO_4]
      182 SETTABLEKS                       R6 R5 K42 ["hasDescriptor"]
      184 GETTABLEKS                       R6 R1 K43 ["complement"]
      186 SETTABLEKS                       R6 R5 K43 ["complement"]
      188 GETTABLEKS                       R6 R1 K44 ["including"]
      190 SETTABLEKS                       R6 R5 K44 ["including"]
      192 GETTABLEKS                       R6 R1 K45 ["floor"]
      194 SETTABLEKS                       R6 R5 K45 ["floor"]
      196 GETTABLEKS                       R6 R1 K46 ["map"]
      198 SETTABLEKS                       R6 R5 K46 ["map"]
      200 DUPCLOSURE                       R6 K47 [PROTO_5]
      201 SETTABLEKS                       R6 R5 K48 ["lookup"]
      203 LOADK                            R6 K49 ["cancel"]
      204 SETTABLEKS                       R6 R5 K50 ["Revert"]
      206 LOADK                            R6 K51 ["submit"]
      207 SETTABLEKS                       R6 R5 K52 ["Save"]
      209 RETURN                           R5 1
