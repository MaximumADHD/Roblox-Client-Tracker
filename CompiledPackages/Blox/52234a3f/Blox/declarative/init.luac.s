PROTO_0:
        0 DUPTABLE                         R2 K6 [{[1] = "component", ["render"], ["props"], ["defer"] = True}]
        1 SETTABLEKS                       R0 R2 K2 ["render"]
        3 MOVE                             R3 R1
        4 JUMPIF                           R3 ; [+1]
        5 GETUPVAL                         R3 0
        6 SETTABLEKS                       R3 R2 K3 ["props"]
        8 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R3 K4 [{[1] = "component", ["render"], ["props"]}]
        1 SETTABLEKS                       R1 R3 K2 ["render"]
        3 MOVE                             R4 R2
        4 JUMPIF                           R4 ; [+1]
        5 GETUPVAL                         R4 0
        6 SETTABLEKS                       R4 R3 K3 ["props"]
        8 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_3:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 FASTCALL3                        RAWSET R0 R1 R2
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 MOVE                             R6 R2
        8 GETIMPORT                        R3 K1 [rawset]
       10 CALL                             R3 3 0
       11 RETURN                           R2 1

PROTO_4:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["table"] ; [+15]
        7 GETIMPORT                        R3 K4 [error]
        9 LOADK                            R5 K5 ["Blox: %* is not a valid child of a declarative tree. "]
       10 FASTCALL1                        TYPEOF R0 ; [+3]
       11 MOVE                             R8 R0
       12 GETIMPORT                        R7 K7 [typeof]
       14 CALL                             R7 1 1
       15 NAMECALL                         R5 R5 K8 ["format"]
       17 CALL                             R5 2 1
       18 LOADK                            R6 K9 ["Children must be X.<ClassName>, X(Component) or a builtin node."]
       19 CONCAT                           R4 R5 R6
       20 CALL                             R3 1 0
       21 GETTABLEKS                       R3 R0 K10 ["kind"]
       23 JUMPIFNOTEQKS                    R3 K11 ["component"] ; [+14]
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K12 ["mount"]
       28 GETTABLEKS                       R5 R0 K13 ["render"]
       30 GETTABLEKS                       R6 R0 K14 ["props"]
       32 MOVE                             R7 R1
       33 MOVE                             R8 R2
       34 GETTABLEKS                       R9 R0 K15 ["defer"]
       36 CALL                             R4 5 0
       37 RETURN                           R0 0
       38 GETUPVAL                         R5 1
       39 GETTABLE                         R4 R5 R3
       40 JUMPIFNOTEQKNIL                  R4 ; [+13]
       42 GETIMPORT                        R5 K4 [error]
       44 LOADK                            R6 K16 ["Blox: unrecognised declarative child of kind '%*'"]
       45 FASTCALL1                        TOSTRING R3 ; [+3]
       46 MOVE                             R9 R3
       47 GETIMPORT                        R8 K18 [tostring]
       49 CALL                             R8 1 1
       50 NAMECALL                         R6 R6 K8 ["format"]
       52 CALL                             R6 2 1
       53 CALL                             R5 1 0
       54 MOVE                             R5 R4
       55 GETTABLEKS                       R6 R0 K19 ["config"]
       57 MOVE                             R7 R1
       58 MOVE                             R8 R2
       59 CALL                             R5 3 0
       60 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["mountImperative"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["mountFnFor"]
        6 MOVE                             R5 R0
        7 CALL                             R4 1 1
        8 MOVE                             R5 R1
        9 MOVE                             R6 R2
       10 CALL                             R3 3 -1
       11 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K4 [require]
        7 GETTABLEKS                       R2 R0 K5 ["imperative"]
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K4 [require]
       12 GETTABLEKS                       R3 R0 K6 ["runtime"]
       14 GETTABLEKS                       R3 R3 K7 ["Api"]
       16 CALL                             R2 1 1
       17 GETIMPORT                        R3 K4 [require]
       19 GETIMPORT                        R4 K1 [script]
       21 GETTABLEKS                       R4 R4 K8 ["Env"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K4 [require]
       26 GETIMPORT                        R5 K1 [script]
       28 GETTABLEKS                       R5 R5 K9 ["createNode"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K4 [require]
       33 GETIMPORT                        R6 K1 [script]
       35 GETTABLEKS                       R6 R6 K10 ["Components"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K4 [require]
       40 GETIMPORT                        R7 K1 [script]
       42 GETTABLEKS                       R7 R7 K11 ["controlFlow"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K4 [require]
       47 GETIMPORT                        R8 K1 [script]
       49 GETTABLEKS                       R8 R8 K12 ["handleApis"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K15 [table.freeze]
       54 NEWTABLE                         R9 0 0
       56 CALL                             R8 1 1
       57 NEWTABLE                         R9 16 0
       59 GETTABLEKS                       R10 R6 K16 ["For"]
       61 SETTABLEKS                       R10 R9 K16 ["For"]
       63 GETTABLEKS                       R10 R6 K17 ["If"]
       65 SETTABLEKS                       R10 R9 K17 ["If"]
       67 GETTABLEKS                       R10 R6 K18 ["VirtualList"]
       69 SETTABLEKS                       R10 R9 K18 ["VirtualList"]
       71 GETTABLEKS                       R10 R6 K19 ["Provide"]
       73 SETTABLEKS                       R10 R9 K19 ["Provide"]
       75 GETTABLEKS                       R10 R6 K20 ["Put"]
       77 SETTABLEKS                       R10 R9 K20 ["Put"]
       79 GETTABLEKS                       R10 R6 K21 ["Portal"]
       81 SETTABLEKS                       R10 R9 K21 ["Portal"]
       83 GETTABLEKS                       R10 R3 K22 ["effect"]
       85 SETTABLEKS                       R10 R9 K22 ["effect"]
       87 GETTABLEKS                       R10 R7 K23 ["createRef"]
       89 SETTABLEKS                       R10 R9 K23 ["createRef"]
       91 GETTABLEKS                       R10 R7 K24 ["provide"]
       93 SETTABLEKS                       R10 R9 K24 ["provide"]
       95 GETTABLEKS                       R10 R7 K25 ["registerProvider"]
       97 SETTABLEKS                       R10 R9 K25 ["registerProvider"]
       99 GETTABLEKS                       R10 R7 K26 ["deferredEffect"]
      101 SETTABLEKS                       R10 R9 K26 ["deferredEffect"]
      103 GETTABLEKS                       R10 R2 K27 ["peek"]
      105 SETTABLEKS                       R10 R9 K28 ["const"]
      107 DUPCLOSURE                       R10 K29 [PROTO_0]
      108 CAPTURE                          VAL R8
      109 SETTABLEKS                       R10 R9 K30 ["defer"]
      111 DUPTABLE                         R12 K33 [{"__call", "__index"}]
      112 DUPCLOSURE                       R13 K34 [PROTO_1]
      113 CAPTURE                          VAL R8
      114 SETTABLEKS                       R13 R12 K31 ["__call"]
      116 DUPCLOSURE                       R13 K35 [PROTO_3]
      117 CAPTURE                          VAL R4
      118 SETTABLEKS                       R13 R12 K32 ["__index"]
      120 FASTCALL2                        SETMETATABLE R9 R12 ; [+4]
      122 MOVE                             R11 R9
      123 GETIMPORT                        R10 K37 [setmetatable]
      125 CALL                             R10 2 0
      126 NEWTABLE                         R10 8 0
      128 GETTABLEKS                       R11 R6 K38 ["realizeFor"]
      130 SETTABLEKS                       R11 R10 K39 ["for"]
      132 GETTABLEKS                       R11 R6 K40 ["realizeIf"]
      134 SETTABLEKS                       R11 R10 K41 ["if"]
      136 GETTABLEKS                       R11 R6 K42 ["realizeVirtualList"]
      138 SETTABLEKS                       R11 R10 K43 ["virtualList"]
      140 GETTABLEKS                       R11 R6 K44 ["realizeProvide"]
      142 SETTABLEKS                       R11 R10 K24 ["provide"]
      144 GETTABLEKS                       R11 R6 K45 ["realizePut"]
      146 SETTABLEKS                       R11 R10 K46 ["put"]
      148 GETTABLEKS                       R11 R6 K47 ["realizePortal"]
      150 SETTABLEKS                       R11 R10 K48 ["portal"]
      152 DUPCLOSURE                       R11 K49 [PROTO_4]
      153 CAPTURE                          VAL R5
      154 CAPTURE                          VAL R10
      155 GETTABLEKS                       R12 R3 K50 ["registerRealize"]
      157 MOVE                             R13 R11
      158 CALL                             R12 1 0
      159 DUPCLOSURE                       R12 K51 [PROTO_5]
      160 CAPTURE                          VAL R1
      161 CAPTURE                          VAL R5
      162 DUPTABLE                         R13 K56 [{"X", "mountDeclarative", "mountFnFor", "resetTierCache"}]
      163 SETTABLEKS                       R9 R13 K52 ["X"]
      165 SETTABLEKS                       R12 R13 K53 ["mountDeclarative"]
      167 GETTABLEKS                       R14 R5 K54 ["mountFnFor"]
      169 SETTABLEKS                       R14 R13 K54 ["mountFnFor"]
      171 GETTABLEKS                       R14 R5 K55 ["resetTierCache"]
      173 SETTABLEKS                       R14 R13 K55 ["resetTierCache"]
      175 RETURN                           R13 1
