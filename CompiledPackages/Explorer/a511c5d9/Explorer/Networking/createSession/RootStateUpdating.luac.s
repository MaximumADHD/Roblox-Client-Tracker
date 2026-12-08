PROTO_0:
        0 GETTABLEKS                       R3 R1 K0 ["parentId"]
        2 JUMPIFNOTEQKNIL                  R3 ; [+12]
        4 GETIMPORT                        R3 K2 [error]
        6 LOADK                            R4 K3 ["%* (%*) is being parented to nil"]
        7 GETTABLEKS                       R6 R1 K4 ["name"]
        9 GETTABLEKS                       R7 R1 K5 ["id"]
       11 NAMECALL                         R4 R4 K6 ["format"]
       13 CALL                             R4 3 1
       14 CALL                             R3 1 0
       15 GETTABLEKS                       R6 R0 K7 ["instanceIdsToNodes"]
       17 GETTABLEKS                       R7 R1 K5 ["id"]
       19 GETTABLE                         R5 R6 R7
       20 JUMPIFEQKNIL                     R5 ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 FASTCALL2K                       ASSERT R4 K8 ; [+4]
       26 LOADK                            R5 K8 ["Receiving instance added about instance we already know about"]
       27 GETIMPORT                        R3 K10 [assert]
       29 CALL                             R3 2 0
       30 GETTABLEKS                       R4 R0 K7 ["instanceIdsToNodes"]
       32 GETTABLEKS                       R5 R1 K0 ["parentId"]
       34 GETTABLE                         R3 R4 R5
       35 JUMPIFNOTEQKNIL                  R3 ; [+15]
       37 GETIMPORT                        R4 K2 [error]
       39 LOADK                            R5 K11 ["Instance added to parent we don't know about: %* (datum.id = %*) (datum.name = %*) (search = %*)"]
       40 GETTABLEKS                       R7 R1 K0 ["parentId"]
       42 GETTABLEKS                       R8 R1 K5 ["id"]
       44 GETTABLEKS                       R9 R1 K4 ["name"]
       46 MOVE                             R10 R2
       47 NAMECALL                         R5 R5 K6 ["format"]
       49 CALL                             R5 5 1
       50 CALL                             R4 1 0
       51 GETUPVAL                         R4 0
       52 GETTABLEKS                       R4 R4 K12 ["createFromDatum"]
       54 MOVE                             R5 R1
       55 CALL                             R4 1 1
       56 GETUPVAL                         R5 1
       57 GETTABLEKS                       R5 R5 K13 ["insertInto"]
       59 MOVE                             R6 R0
       60 MOVE                             R7 R3
       61 MOVE                             R8 R4
       62 CALL                             R5 3 0
       63 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["instanceIdsToNodes"]
        2 GETTABLEKS                       R4 R1 K1 ["id"]
        4 GETTABLE                         R2 R3 R4
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 FASTCALL2K                       ASSERT R4 K2 ; [+4]
       11 LOADK                            R5 K2 ["Replacing instance we don't know about"]
       12 GETIMPORT                        R3 K4 [assert]
       14 CALL                             R3 2 0
       15 GETTABLEKS                       R3 R2 K5 ["datum"]
       17 GETTABLEKS                       R3 R3 K6 ["name"]
       19 GETTABLEKS                       R4 R1 K6 ["name"]
       21 JUMPIFEQ                         R3 R4 ; [+19]
       23 GETTABLEKS                       R3 R2 K7 ["uiState"]
       25 JUMPIFEQKNIL                     R3 ; [+15]
       27 GETIMPORT                        R3 K10 [table.clone]
       29 GETTABLEKS                       R4 R2 K7 ["uiState"]
       31 CALL                             R3 1 1
       32 LOADNIL                          R4
       33 SETTABLEKS                       R4 R3 K11 ["textWidth"]
       35 GETIMPORT                        R4 K13 [table.freeze]
       37 MOVE                             R5 R3
       38 CALL                             R4 1 1
       39 SETTABLEKS                       R4 R2 K7 ["uiState"]
       41 GETTABLEKS                       R3 R2 K14 ["parent"]
       43 JUMPIFNOT                        R3 ; [+6]
       44 GETTABLEKS                       R3 R2 K14 ["parent"]
       46 GETTABLEKS                       R3 R3 K5 ["datum"]
       48 GETTABLEKS                       R3 R3 K1 ["id"]
       50 GETTABLEKS                       R5 R1 K15 ["parentId"]
       52 JUMPIFNOTEQ                      R5 R3 ; [+2]
       54 LOADB                            R4 0 +1
       55 LOADB                            R4 1
       56 JUMPIFNOT                        R4 ; [+6]
       57 GETUPVAL                         R5 0
       58 GETTABLEKS                       R5 R5 K16 ["remove"]
       60 MOVE                             R6 R0
       61 MOVE                             R7 R2
       62 CALL                             R5 2 0
       63 GETTABLEKS                       R5 R2 K5 ["datum"]
       65 GETTABLEKS                       R5 R5 K17 ["fieldValues"]
       67 JUMPIFEQKNIL                     R5 ; [+17]
       69 GETIMPORT                        R5 K10 [table.clone]
       71 MOVE                             R6 R1
       72 CALL                             R5 1 1
       73 MOVE                             R1 R5
       74 GETTABLEKS                       R5 R2 K5 ["datum"]
       76 GETTABLEKS                       R5 R5 K17 ["fieldValues"]
       78 SETTABLEKS                       R5 R1 K17 ["fieldValues"]
       80 GETIMPORT                        R5 K13 [table.freeze]
       82 MOVE                             R6 R1
       83 CALL                             R5 1 1
       84 MOVE                             R1 R5
       85 GETTABLEKS                       R5 R2 K18 ["isReceivingChildrenUpdates"]
       87 JUMPIFNOT                        R5 ; [+34]
       88 GETUPVAL                         R6 1
       89 GETTABLEKS                       R6 R6 K19 ["isEmpty"]
       91 GETTABLEKS                       R7 R2 K20 ["children"]
       93 CALL                             R6 1 1
       94 NOT                              R5 R6
       95 JUMPIF                           R5 ; [+10]
       96 GETUPVAL                         R6 1
       97 GETTABLEKS                       R6 R6 K19 ["isEmpty"]
       99 GETTABLEKS                       R8 R0 K21 ["instanceIdsToHiddenChildren"]
      101 GETTABLEKS                       R9 R1 K1 ["id"]
      103 GETTABLE                         R7 R8 R9
      104 CALL                             R6 1 1
      105 NOT                              R5 R6
      106 GETTABLEKS                       R6 R1 K22 ["hasChildren"]
      108 JUMPIFEQ                         R6 R5 ; [+13]
      110 GETIMPORT                        R6 K10 [table.clone]
      112 MOVE                             R7 R1
      113 CALL                             R6 1 1
      114 MOVE                             R1 R6
      115 SETTABLEKS                       R5 R1 K22 ["hasChildren"]
      117 GETIMPORT                        R6 K13 [table.freeze]
      119 MOVE                             R7 R1
      120 CALL                             R6 1 1
      121 MOVE                             R1 R6
      122 SETTABLEKS                       R1 R2 K5 ["datum"]
      124 JUMPIFNOT                        R4 ; [+49]
      125 GETTABLEKS                       R5 R1 K15 ["parentId"]
      127 JUMPIFNOT                        R5 ; [+5]
      128 GETTABLEKS                       R6 R0 K0 ["instanceIdsToNodes"]
      130 GETTABLEKS                       R7 R1 K15 ["parentId"]
      132 GETTABLE                         R5 R6 R7
      133 JUMPIFNOTEQKNIL                  R5 ; [+33]
      135 LOADNIL                          R6
      136 SETTABLEKS                       R6 R2 K14 ["parent"]
      138 GETTABLEKS                       R6 R1 K15 ["parentId"]
      140 JUMPIFEQKNIL                     R6 ; [+33]
      142 GETTABLEKS                       R7 R0 K23 ["unaddedParentIdsToChildren"]
      144 GETTABLEKS                       R8 R1 K15 ["parentId"]
      146 GETTABLE                         R6 R7 R8
      147 JUMPIFNOTEQKNIL                  R6 ; [+8]
      149 GETTABLEKS                       R6 R0 K23 ["unaddedParentIdsToChildren"]
      151 GETTABLEKS                       R7 R1 K15 ["parentId"]
      153 NEWTABLE                         R8 0 0
      155 SETTABLE                         R8 R6 R7
      156 GETTABLEKS                       R7 R0 K23 ["unaddedParentIdsToChildren"]
      158 GETTABLEKS                       R8 R1 K15 ["parentId"]
      160 GETTABLE                         R6 R7 R8
      161 GETTABLEKS                       R7 R2 K5 ["datum"]
      163 GETTABLEKS                       R7 R7 K1 ["id"]
      165 SETTABLE                         R2 R6 R7
      166 RETURN                           R0 0
      167 GETUPVAL                         R6 0
      168 GETTABLEKS                       R6 R6 K24 ["insertInto"]
      170 MOVE                             R7 R0
      171 MOVE                             R8 R5
      172 MOVE                             R9 R2
      173 CALL                             R6 3 0
      174 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Networking"]
       11 GETTABLEKS                       R2 R2 K7 ["createSession"]
       13 GETTABLEKS                       R2 R2 K8 ["ExplorerNode"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["ExplorerNodeChildrenMutable"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["RpcTypes"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Networking"]
       32 GETTABLEKS                       R5 R5 K7 ["createSession"]
       34 GETTABLEKS                       R5 R5 K12 ["SessionChildren"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Networking"]
       41 GETTABLEKS                       R6 R6 K7 ["createSession"]
       43 GETTABLEKS                       R6 R6 K13 ["createSessionTypes"]
       45 CALL                             R5 1 1
       46 NEWTABLE                         R6 2 0
       48 DUPCLOSURE                       R7 K14 [PROTO_0]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R4
       51 SETTABLEKS                       R7 R6 K15 ["instanceAdded"]
       53 DUPCLOSURE                       R7 K16 [PROTO_1]
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R2
       56 SETTABLEKS                       R7 R6 K17 ["instanceReplaced"]
       58 RETURN                           R6 1
