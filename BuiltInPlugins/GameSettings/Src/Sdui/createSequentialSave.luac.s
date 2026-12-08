PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["write"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["name"]
        7 GETTABLE                         R1 R2 R3
        8 CALL                             R0 1 0
        9 LOADNIL                          R0
       10 RETURN                           R0 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["diff"]
        2 JUMPIF                           R1 ; [+2]
        3 NEWTABLE                         R1 0 0
        5 NEWTABLE                         R2 0 0
        7 NEWTABLE                         R3 0 0
        9 NEWTABLE                         R4 0 0
       11 GETUPVAL                         R5 0
       12 LOADNIL                          R6
       13 LOADNIL                          R7
       14 FORGPREP                         R5
       15 GETTABLEKS                       R10 R9 K1 ["name"]
       17 LOADB                            R11 1
       18 SETTABLE                         R11 R4 R10
       19 FORGLOOP                         R5 2 ; [-5]
       21 MOVE                             R5 R1
       22 LOADNIL                          R6
       23 LOADNIL                          R7
       24 FORGPREP                         R5
       25 GETTABLE                         R11 R4 R8
       26 LOADK                            R13 K2 ["Unknown save group: "]
       27 FASTCALL1                        TOSTRING R8 ; [+3]
       28 MOVE                             R15 R8
       29 GETIMPORT                        R14 K4 [tostring]
       31 CALL                             R14 1 1
       32 CONCAT                           R12 R13 R14
       33 FASTCALL2                        ASSERT R11 R12 ; [+3]
       35 GETIMPORT                        R10 K6 [assert]
       37 CALL                             R10 2 0
       38 FORGLOOP                         R5 1 ; [-14]
       40 GETUPVAL                         R5 0
       41 LOADNIL                          R6
       42 LOADNIL                          R7
       43 FORGPREP                         R5
       44 GETTABLEKS                       R11 R9 K1 ["name"]
       46 GETTABLE                         R10 R1 R11
       47 JUMPIFEQKNIL                     R10 ; [+36]
       49 NEWCLOSURE                       R11 P0
       50 CAPTURE                          VAL R9
       51 CAPTURE                          VAL R1
       52 FASTPCALL                        pcall 1 ; [+2]
       53 GETIMPORT                        R10 K8 [pcall]
       55 CALL                             R10 1 2
       56 JUMPIF                           R10 ; [+19]
       57 DUPTABLE                         R14 K10 [{"name", "message"}]
       58 GETTABLEKS                       R15 R9 K1 ["name"]
       60 SETTABLEKS                       R15 R14 K1 ["name"]
       62 FASTCALL1                        TOSTRING R11 ; [+3]
       63 MOVE                             R16 R11
       64 GETIMPORT                        R15 K4 [tostring]
       66 CALL                             R15 1 1
       67 SETTABLEKS                       R15 R14 K9 ["message"]
       69 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
       71 MOVE                             R13 R3
       72 GETIMPORT                        R12 K13 [table.insert]
       74 CALL                             R12 2 0
       75 JUMP                             ; [+10]
       76 GETTABLEKS                       R14 R9 K1 ["name"]
       78 FASTCALL2                        TABLE_INSERT R2 R14 ; [+4]
       80 MOVE                             R13 R2
       81 GETIMPORT                        R12 K13 [table.insert]
       83 CALL                             R12 2 0
       84 FORGLOOP                         R5 2 ; [-41]
       86 LOADNIL                          R5
       87 GETIMPORT                        R6 K15 [next]
       89 MOVE                             R7 R1
       90 CALL                             R6 1 1
       91 JUMPIFEQKNIL                     R6 ; [+36]
       93 GETUPVAL                         R7 1
       94 FASTPCALL                        pcall 1 ; [+2]
       95 GETIMPORT                        R6 K8 [pcall]
       97 CALL                             R6 1 2
       98 JUMPIFNOT                        R6 ; [+15]
       99 DUPTABLE                         R8 K19 [{"saved", "catalogs", "capabilities"}]
      100 GETTABLEKS                       R9 R7 K16 ["saved"]
      102 SETTABLEKS                       R9 R8 K16 ["saved"]
      104 GETTABLEKS                       R9 R7 K17 ["catalogs"]
      106 SETTABLEKS                       R9 R8 K17 ["catalogs"]
      108 GETTABLEKS                       R9 R7 K18 ["capabilities"]
      110 SETTABLEKS                       R9 R8 K18 ["capabilities"]
      112 MOVE                             R5 R8
      113 JUMP                             ; [+14]
      114 DUPTABLE                         R10 K21 [{["name"] = "refresh", ["message"]}]
      115 FASTCALL1                        TOSTRING R7 ; [+3]
      116 MOVE                             R12 R7
      117 GETIMPORT                        R11 K4 [tostring]
      119 CALL                             R11 1 1
      120 SETTABLEKS                       R11 R10 K9 ["message"]
      122 FASTCALL2                        TABLE_INSERT R3 R10 ; [+4]
      124 MOVE                             R9 R3
      125 GETIMPORT                        R8 K13 [table.insert]
      127 CALL                             R8 2 0
      128 DUPTABLE                         R6 K26 [{"status", "committedGroups", "writeErrors", "refreshedData"}]
      129 LENGTH                           R8 R3
      130 JUMPIFNOTEQKN                    R8 K27 [0] ; [+3]
      132 LOADN                            R7 200
      133 JUMP                             ; [+1]
      134 LOADN                            R7 207
      135 SETTABLEKS                       R7 R6 K22 ["status"]
      137 SETTABLEKS                       R2 R6 K23 ["committedGroups"]
      139 SETTABLEKS                       R3 R6 K24 ["writeErrors"]
      141 SETTABLEKS                       R5 R6 K25 ["refreshedData"]
      143 RETURN                           R6 1

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R1
        2 CAPTURE                          VAL R0
        3 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_2]
        2 RETURN                           R0 1
