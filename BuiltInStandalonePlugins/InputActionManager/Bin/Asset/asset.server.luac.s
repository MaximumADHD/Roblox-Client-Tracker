PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["Destroy"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 MOVE                             R8 R1
        7 GETUPVAL                         R9 0
        8 MOVE                             R11 R6
        9 NAMECALL                         R9 R9 K0 ["GetOrCreateUniqueId"]
       11 CALL                             R9 2 -1
       12 FASTCALL                         TABLE_INSERT ; [+2]
       13 GETIMPORT                        R7 K3 [table.insert]
       15 CALL                             R7 -1 0
       16 FORGLOOP                         R2 2 ; [-11]
       18 GETIMPORT                        R2 K5 [plugin]
       20 LOADK                            R4 K6 ["FilterInstances"]
       21 MOVE                             R5 R1
       22 NAMECALL                         R2 R2 K7 ["Invoke"]
       24 CALL                             R2 3 0
       25 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ContextActionService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["UniqueIdLookupService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [plugin]
       15 JUMPIF                           R2 ; [+1]
       16 RETURN                           R0 0
       17 GETIMPORT                        R2 K8 [script]
       19 LOADK                            R4 K9 ["InputActionManager"]
       20 NAMECALL                         R2 R2 K10 ["FindFirstAncestor"]
       22 CALL                             R2 2 1
       23 GETIMPORT                        R3 K12 [require]
       25 GETTABLEKS                       R4 R2 K13 ["Packages"]
       27 GETTABLEKS                       R4 R4 K14 ["TestLoader"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K15 ["launch"]
       32 LOADK                            R5 K9 ["InputActionManager"]
       33 GETTABLEKS                       R6 R2 K16 ["Src"]
       35 CALL                             R4 2 0
       36 GETTABLEKS                       R4 R3 K17 ["isCli"]
       38 CALL                             R4 0 1
       39 JUMPIFNOT                        R4 ; [+1]
       40 RETURN                           R0 0
       41 GETIMPORT                        R4 K12 [require]
       43 GETTABLEKS                       R5 R2 K18 ["Bin"]
       45 GETTABLEKS                       R5 R5 K19 ["Common"]
       47 GETTABLEKS                       R5 R5 K20 ["pluginType"]
       49 CALL                             R4 1 1
       50 GETIMPORT                        R5 K12 [require]
       52 GETTABLEKS                       R6 R2 K16 ["Src"]
       54 GETTABLEKS                       R6 R6 K21 ["Guest"]
       56 GETTABLEKS                       R6 R6 K22 ["createGuestInterface"]
       58 CALL                             R5 1 1
       59 GETIMPORT                        R6 K12 [require]
       61 GETTABLEKS                       R7 R2 K18 ["Bin"]
       63 GETTABLEKS                       R7 R7 K19 ["Common"]
       65 GETTABLEKS                       R7 R7 K23 ["StudioNetworking"]
       67 CALL                             R6 1 1
       68 GETTABLEKS                       R7 R6 K24 ["create"]
       70 DUPTABLE                         R8 K28 [{["plugin"], ["isGuest"], ["isHost"] = True}]
       71 GETIMPORT                        R9 K6 [plugin]
       73 SETTABLEKS                       R9 R8 K5 ["plugin"]
       75 GETTABLEKS                       R10 R4 K29 ["get"]
       77 CALL                             R10 0 1
       78 GETTABLEKS                       R11 R4 K30 ["Asset"]
       80 JUMPIFEQ                         R10 R11 ; [+2]
       82 LOADB                            R9 0 +1
       83 LOADB                            R9 1
       84 SETTABLEKS                       R9 R8 K25 ["isGuest"]
       86 CALL                             R7 1 0
       87 GETTABLEKS                       R7 R6 K29 ["get"]
       89 CALL                             R7 0 1
       90 MOVE                             R8 R5
       91 MOVE                             R9 R7
       92 GETIMPORT                        R10 K6 [plugin]
       94 CALL                             R8 2 1
       95 GETIMPORT                        R9 K6 [plugin]
       97 GETTABLEKS                       R9 R9 K31 ["Unloading"]
       99 DUPCLOSURE                       R11 K32 [PROTO_0]
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R8
      102 NAMECALL                         R9 R9 K33 ["Connect"]
      104 CALL                             R9 2 0
      105 GETTABLEKS                       R9 R0 K34 ["OpenInputActionManagerSignal"]
      107 DUPCLOSURE                       R11 K35 [PROTO_1]
      108 CAPTURE                          VAL R1
      109 NAMECALL                         R9 R9 K33 ["Connect"]
      111 CALL                             R9 2 0
      112 GETTABLEKS                       R9 R4 K29 ["get"]
      114 CALL                             R9 0 1
      115 GETTABLEKS                       R10 R4 K30 ["Asset"]
      117 JUMPIFEQ                         R9 R10 ; [+2]
      119 RETURN                           R0 0
      120 GETIMPORT                        R9 K12 [require]
      122 GETTABLEKS                       R10 R2 K18 ["Bin"]
      124 GETTABLEKS                       R10 R10 K19 ["Common"]
      126 GETTABLEKS                       R10 R10 K36 ["setup"]
      128 CALL                             R9 1 1
      129 GETIMPORT                        R10 K12 [require]
      131 GETTABLEKS                       R11 R2 K18 ["Bin"]
      133 GETTABLEKS                       R11 R11 K19 ["Common"]
      135 GETTABLEKS                       R11 R11 K37 ["setupMain"]
      137 CALL                             R10 1 1
      138 MOVE                             R11 R9
      139 GETIMPORT                        R12 K6 [plugin]
      141 MOVE                             R13 R10
      142 CALL                             R11 2 0
      143 RETURN                           R0 0
