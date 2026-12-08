PROTO_0:
        0 MOVE                             R3 R1
        1 JUMPIFEQKNIL                     R3 ; [+14]
        3 GETUPVAL                         R4 0
        4 MOVE                             R5 R3
        5 CALL                             R4 1 1
        6 JUMPIFNOT                        R4 ; [+9]
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K0 ["patchNodeDescendantCount"]
       10 MOVE                             R5 R3
       11 MOVE                             R6 R2
       12 CALL                             R4 2 0
       13 GETTABLEKS                       R3 R3 K1 ["parent"]
       15 JUMPBACK                         ; [-15]
       16 JUMPIFNOTEQKNIL                  R3 ; [+2]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R5 R0 K2 ["instanceIdsToHiddenChildren"]
       21 GETTABLEKS                       R6 R3 K3 ["datum"]
       23 GETTABLEKS                       R6 R6 K4 ["id"]
       25 GETTABLE                         R4 R5 R6
       26 JUMPIFEQKNIL                     R4 ; [+6]
       28 GETTABLEKS                       R5 R4 K5 ["treeDescendantCount"]
       30 ADD                              R5 R5 R2
       31 SETTABLEKS                       R5 R4 K5 ["treeDescendantCount"]
       33 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["datum"]
        2 GETTABLEKS                       R2 R2 K1 ["hasChildren"]
        4 JUMPIFNOTEQ                      R2 R1 ; [+2]
        6 RETURN                           R0 0
        7 GETIMPORT                        R2 K4 [table.clone]
        9 GETTABLEKS                       R3 R0 K0 ["datum"]
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R0 K0 ["datum"]
       14 GETTABLEKS                       R2 R0 K0 ["datum"]
       16 SETTABLEKS                       R1 R2 K1 ["hasChildren"]
       18 GETIMPORT                        R2 K6 [table.freeze]
       20 GETTABLEKS                       R3 R0 K0 ["datum"]
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETTABLEKS                       R3 R0 K3 ["datum"]
        4 CALL                             R2 1 1
        5 SETTABLEKS                       R2 R0 K3 ["datum"]
        7 GETTABLEKS                       R2 R0 K3 ["datum"]
        9 SETTABLEKS                       R1 R2 K4 ["parentId"]
       11 GETIMPORT                        R2 K6 [table.freeze]
       13 GETTABLEKS                       R3 R0 K3 ["datum"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R1 K0 ["parent"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R4 R0 K1 ["instanceIdsToHiddenChildren"]
        7 GETTABLEKS                       R5 R2 K2 ["datum"]
        9 GETTABLEKS                       R5 R5 K3 ["id"]
       11 GETTABLE                         R3 R4 R5
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K4 ["remove"]
       15 MOVE                             R5 R3
       16 JUMPIF                           R5 ; [+5]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K5 ["ensureChildList"]
       20 MOVE                             R6 R2
       21 CALL                             R5 1 1
       22 MOVE                             R6 R1
       23 CALL                             R4 2 0
       24 LOADNIL                          R4
       25 SETTABLEKS                       R4 R1 K0 ["parent"]
       27 JUMPIFEQKNIL                     R3 ; [+38]
       29 GETTABLEKS                       R4 R3 K6 ["treeDescendantCount"]
       31 GETUPVAL                         R5 1
       32 MOVE                             R6 R1
       33 CALL                             R5 1 1
       34 SUB                              R4 R4 R5
       35 SETTABLEKS                       R4 R3 K6 ["treeDescendantCount"]
       37 GETTABLEKS                       R4 R3 K6 ["treeDescendantCount"]
       39 JUMPIFNOTEQKN                    R4 K7 [1] ; [+64]
       41 GETTABLEKS                       R4 R2 K2 ["datum"]
       43 GETTABLEKS                       R4 R4 K8 ["hasChildren"]
       45 JUMPIFNOTEQKB                    R4 FALSE ; [+2]
       47 RETURN                           R0 0
       48 GETIMPORT                        R4 K11 [table.clone]
       50 GETTABLEKS                       R5 R2 K2 ["datum"]
       52 CALL                             R4 1 1
       53 SETTABLEKS                       R4 R2 K2 ["datum"]
       55 GETTABLEKS                       R4 R2 K2 ["datum"]
       57 LOADB                            R5 0
       58 SETTABLEKS                       R5 R4 K8 ["hasChildren"]
       60 GETIMPORT                        R4 K13 [table.freeze]
       62 GETTABLEKS                       R5 R2 K2 ["datum"]
       64 CALL                             R4 1 0
       65 RETURN                           R0 0
       66 GETUPVAL                         R5 0
       67 GETTABLEKS                       R5 R5 K14 ["isEmpty"]
       69 GETTABLEKS                       R6 R2 K15 ["children"]
       71 CALL                             R5 1 1
       72 NOT                              R4 R5
       73 GETTABLEKS                       R5 R2 K2 ["datum"]
       75 GETTABLEKS                       R5 R5 K8 ["hasChildren"]
       77 JUMPIFNOTEQ                      R5 R4 ; [+2]
       79 JUMP                             ; [+16]
       80 GETIMPORT                        R5 K11 [table.clone]
       82 GETTABLEKS                       R6 R2 K2 ["datum"]
       84 CALL                             R5 1 1
       85 SETTABLEKS                       R5 R2 K2 ["datum"]
       87 GETTABLEKS                       R5 R2 K2 ["datum"]
       89 SETTABLEKS                       R4 R5 K8 ["hasChildren"]
       91 GETIMPORT                        R5 K13 [table.freeze]
       93 GETTABLEKS                       R6 R2 K2 ["datum"]
       95 CALL                             R5 1 0
       96 GETUPVAL                         R4 2
       97 MOVE                             R5 R0
       98 MOVE                             R6 R2
       99 GETUPVAL                         R8 1
      100 MOVE                             R9 R1
      101 CALL                             R8 1 1
      102 MINUS                            R7 R8
      103 CALL                             R4 3 0
      104 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R3 R0 K0 ["instanceIdsToNodes"]
        2 GETTABLEKS                       R4 R2 K1 ["datum"]
        4 GETTABLEKS                       R4 R4 K2 ["id"]
        6 SETTABLE                         R2 R3 R4
        7 GETUPVAL                         R3 0
        8 CALL                             R3 0 1
        9 JUMPIFNOT                        R3 ; [+5]
       10 GETUPVAL                         R3 1
       11 MOVE                             R4 R0
       12 MOVE                             R5 R2
       13 CALL                             R3 2 0
       14 JUMP                             ; [+23]
       15 GETTABLEKS                       R3 R2 K3 ["parent"]
       17 JUMPIFEQKNIL                     R3 ; [+20]
       19 GETUPVAL                         R4 1
       20 MOVE                             R5 R0
       21 MOVE                             R6 R2
       22 CALL                             R4 2 0
       23 GETTABLEKS                       R5 R0 K4 ["instanceIdsToHiddenChildren"]
       25 GETTABLEKS                       R6 R3 K1 ["datum"]
       27 GETTABLEKS                       R6 R6 K2 ["id"]
       29 GETTABLE                         R4 R5 R6
       30 JUMPIFEQKNIL                     R4 ; [+7]
       32 GETUPVAL                         R5 2
       33 GETTABLEKS                       R5 R5 K5 ["remove"]
       35 MOVE                             R6 R4
       36 MOVE                             R7 R2
       37 CALL                             R5 2 0
       38 SETTABLEKS                       R1 R2 K3 ["parent"]
       40 GETTABLEKS                       R3 R1 K1 ["datum"]
       42 GETTABLEKS                       R3 R3 K2 ["id"]
       44 GETIMPORT                        R4 K8 [table.clone]
       46 GETTABLEKS                       R5 R2 K1 ["datum"]
       48 CALL                             R4 1 1
       49 SETTABLEKS                       R4 R2 K1 ["datum"]
       51 GETTABLEKS                       R4 R2 K1 ["datum"]
       53 SETTABLEKS                       R3 R4 K9 ["parentId"]
       55 GETIMPORT                        R4 K11 [table.freeze]
       57 GETTABLEKS                       R5 R2 K1 ["datum"]
       59 CALL                             R4 1 0
       60 GETUPVAL                         R3 3
       61 MOVE                             R4 R1
       62 CALL                             R3 1 1
       63 JUMPIFNOT                        R3 ; [+19]
       64 GETUPVAL                         R3 2
       65 GETTABLEKS                       R3 R3 K12 ["ensureChildList"]
       67 MOVE                             R4 R1
       68 CALL                             R3 1 1
       69 GETUPVAL                         R4 2
       70 GETTABLEKS                       R4 R4 K13 ["insert"]
       72 MOVE                             R5 R3
       73 MOVE                             R6 R2
       74 CALL                             R4 2 0
       75 GETUPVAL                         R4 4
       76 MOVE                             R5 R0
       77 MOVE                             R6 R1
       78 GETUPVAL                         R7 5
       79 MOVE                             R8 R2
       80 CALL                             R7 1 -1
       81 CALL                             R4 -1 0
       82 JUMP                             ; [+45]
       83 GETTABLEKS                       R4 R0 K4 ["instanceIdsToHiddenChildren"]
       85 GETTABLEKS                       R5 R1 K1 ["datum"]
       87 GETTABLEKS                       R5 R5 K2 ["id"]
       89 GETTABLE                         R3 R4 R5
       90 JUMPIFNOTEQKNIL                  R3 ; [+13]
       92 GETUPVAL                         R4 2
       93 GETTABLEKS                       R4 R4 K14 ["empty"]
       95 CALL                             R4 0 1
       96 MOVE                             R3 R4
       97 GETTABLEKS                       R4 R0 K4 ["instanceIdsToHiddenChildren"]
       99 GETTABLEKS                       R5 R1 K1 ["datum"]
      101 GETTABLEKS                       R5 R5 K2 ["id"]
      103 SETTABLE                         R3 R4 R5
      104 JUMPIFNOTEQKNIL                  R3 ; [+2]
      106 LOADB                            R5 0 +1
      107 LOADB                            R5 1
      108 FASTCALL2K                       ASSERT R5 K15 ; [+4]
      110 LOADK                            R6 K15 ["Luau"]
      111 GETIMPORT                        R4 K17 [assert]
      113 CALL                             R4 2 0
      114 GETUPVAL                         R4 2
      115 GETTABLEKS                       R4 R4 K13 ["insert"]
      117 MOVE                             R5 R3
      118 MOVE                             R6 R2
      119 CALL                             R4 2 0
      120 GETTABLEKS                       R4 R3 K18 ["treeDescendantCount"]
      122 GETUPVAL                         R5 5
      123 MOVE                             R6 R2
      124 CALL                             R5 1 1
      125 ADD                              R4 R4 R5
      126 SETTABLEKS                       R4 R3 K18 ["treeDescendantCount"]
      128 GETTABLEKS                       R3 R1 K1 ["datum"]
      130 GETTABLEKS                       R3 R3 K19 ["hasChildren"]
      132 JUMPIFNOTEQKB                    R3 TRUE ; [+2]
      134 JUMP                             ; [+17]
      135 GETIMPORT                        R3 K8 [table.clone]
      137 GETTABLEKS                       R4 R1 K1 ["datum"]
      139 CALL                             R3 1 1
      140 SETTABLEKS                       R3 R1 K1 ["datum"]
      142 GETTABLEKS                       R3 R1 K1 ["datum"]
      144 LOADB                            R4 1
      145 SETTABLEKS                       R4 R3 K19 ["hasChildren"]
      147 GETIMPORT                        R3 K11 [table.freeze]
      149 GETTABLEKS                       R4 R1 K1 ["datum"]
      151 CALL                             R3 1 0
      152 GETTABLEKS                       R4 R0 K20 ["unaddedParentIdsToChildren"]
      154 GETTABLEKS                       R5 R2 K1 ["datum"]
      156 GETTABLEKS                       R5 R5 K2 ["id"]
      158 GETTABLE                         R3 R4 R5
      159 JUMPIFEQKNIL                     R3 ; [+42]
      161 MOVE                             R4 R3
      162 LOADNIL                          R5
      163 LOADNIL                          R6
      164 FORGPREP                         R4
      165 JUMPIFNOTEQKNIL                  R8 ; [+2]
      167 LOADB                            R10 0 +1
      168 LOADB                            R10 1
      169 FASTCALL2K                       ASSERT R10 K21 ; [+4]
      171 LOADK                            R11 K21 ["Child should not be nil"]
      172 GETIMPORT                        R9 K17 [assert]
      174 CALL                             R9 2 0
      175 GETTABLEKS                       R9 R8 K1 ["datum"]
      177 GETTABLEKS                       R9 R9 K9 ["parentId"]
      179 GETTABLEKS                       R10 R2 K1 ["datum"]
      181 GETTABLEKS                       R10 R10 K2 ["id"]
      183 JUMPIFNOTEQ                      R9 R10 ; [+8]
      185 GETUPVAL                         R9 6
      186 GETTABLEKS                       R9 R9 K22 ["insertInto"]
      188 MOVE                             R10 R0
      189 MOVE                             R11 R2
      190 MOVE                             R12 R8
      191 CALL                             R9 3 0
      192 FORGLOOP                         R4 2 ; [-28]
      194 GETTABLEKS                       R4 R0 K20 ["unaddedParentIdsToChildren"]
      196 GETTABLEKS                       R5 R2 K1 ["datum"]
      198 GETTABLEKS                       R5 R5 K2 ["id"]
      200 LOADNIL                          R6
      201 SETTABLE                         R6 R4 R5
      202 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R4 R2 K0 ["treeDescendantCount"]
        2 GETUPVAL                         R5 0
        3 MOVE                             R6 R1
        4 CALL                             R5 1 1
        5 SUB                              R3 R4 R5
        6 GETTABLEKS                       R4 R1 K1 ["parent"]
        8 JUMPIFEQKNIL                     R4 ; [+7]
       10 GETUPVAL                         R4 1
       11 MOVE                             R5 R0
       12 GETTABLEKS                       R6 R1 K1 ["parent"]
       14 MOVE                             R7 R3
       15 CALL                             R4 3 0
       16 GETUPVAL                         R4 2
       17 GETTABLEKS                       R4 R4 K2 ["replaceChildren"]
       19 MOVE                             R5 R1
       20 MOVE                             R6 R2
       21 CALL                             R4 2 -1
       22 RETURN                           R4 -1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 0
        4 GETIMPORT                        R2 K2 [table.clone]
        6 GETTABLEKS                       R3 R1 K3 ["datum"]
        8 CALL                             R2 1 1
        9 SETTABLEKS                       R2 R1 K3 ["datum"]
       11 GETTABLEKS                       R2 R1 K3 ["datum"]
       13 LOADNIL                          R3
       14 SETTABLEKS                       R3 R2 K4 ["parentId"]
       16 GETIMPORT                        R2 K6 [table.freeze]
       18 GETTABLEKS                       R3 R1 K3 ["datum"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["ExplorerNodeChildrenMutable"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["RpcTypes"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Networking"]
       23 GETTABLEKS                       R4 R4 K10 ["createSession"]
       25 GETTABLEKS                       R4 R4 K11 ["createSessionTypes"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K12 ["Flags"]
       32 GETTABLEKS                       R5 R5 K13 ["getFFlagExplorerArrayError"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Util"]
       39 GETTABLEKS                       R6 R6 K14 ["getTreeCount"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K6 ["Util"]
       46 GETTABLEKS                       R7 R7 K15 ["isExpanded"]
       48 CALL                             R6 1 1
       49 NEWTABLE                         R7 4 0
       51 DUPCLOSURE                       R8 K16 [PROTO_0]
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R1
       54 DUPCLOSURE                       R9 K17 [PROTO_1]
       55 DUPCLOSURE                       R10 K18 [PROTO_2]
       56 DUPCLOSURE                       R11 K19 [PROTO_3]
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R8
       60 DUPCLOSURE                       R12 K20 [PROTO_4]
       61 CAPTURE                          VAL R4
       62 CAPTURE                          VAL R11
       63 CAPTURE                          VAL R1
       64 CAPTURE                          VAL R6
       65 CAPTURE                          VAL R8
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R7
       68 SETTABLEKS                       R12 R7 K21 ["insertInto"]
       70 DUPCLOSURE                       R12 K22 [PROTO_5]
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R1
       74 SETTABLEKS                       R12 R7 K23 ["replaceChildren"]
       76 DUPCLOSURE                       R12 K24 [PROTO_6]
       77 CAPTURE                          VAL R11
       78 SETTABLEKS                       R12 R7 K25 ["remove"]
       80 RETURN                           R7 1
