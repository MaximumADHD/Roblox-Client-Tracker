PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+3]
        7 MOVE                             R1 R0
        8 JUMP                             ; [+2]
        9 NEWTABLE                         R1 0 0
       11 GETTABLEKS                       R2 R1 K3 ["sortType"]
       13 GETTABLEKS                       R3 R1 K4 ["viewType"]
       15 DUPTABLE                         R4 K5 [{"sortType", "viewType"}]
       16 JUMPIFEQKS                       R2 K6 ["name"] ; [+3]
       18 JUMPIFNOTEQKS                    R2 K7 ["slotNumber"] ; [+3]
       20 MOVE                             R5 R2
       21 JUMP                             ; [+1]
       22 LOADK                            R5 K8 ["recentlyUsed"]
       23 SETTABLEKS                       R5 R4 K3 ["sortType"]
       25 JUMPIFNOTEQKS                    R3 K9 ["list"] ; [+3]
       27 LOADK                            R5 K9 ["list"]
       28 JUMP                             ; [+1]
       29 LOADK                            R5 K10 ["grid"]
       30 SETTABLEKS                       R5 R4 K4 ["viewType"]
       32 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["GetAttributes"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 1
        6 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NAMECALL                         R1 R1 K0 ["GetAttributes"]
        4 CALL                             R1 1 -1
        5 CALL                             R0 -1 1
        6 GETUPVAL                         R1 2
        7 JUMPIF                           R1 ; [+14]
        8 GETUPVAL                         R1 3
        9 GETTABLEKS                       R1 R1 K1 ["sortType"]
       11 GETTABLEKS                       R2 R0 K1 ["sortType"]
       13 JUMPIFNOTEQ                      R1 R2 ; [+9]
       15 GETUPVAL                         R1 3
       16 GETTABLEKS                       R1 R1 K2 ["viewType"]
       18 GETTABLEKS                       R2 R0 K2 ["viewType"]
       20 JUMPIFNOTEQ                      R1 R2 ; [+2]
       22 RETURN                           R0 0
       23 SETUPVAL                         R0 3
       24 GETUPVAL                         R1 4
       25 JUMPIFEQKNIL                     R1 ; [+6]
       27 GETUPVAL                         R1 4
       28 GETTABLEKS                       R1 R1 K3 ["write"]
       30 MOVE                             R2 R0
       31 CALL                             R1 1 0
       32 GETUPVAL                         R1 5
       33 LOADNIL                          R2
       34 LOADNIL                          R3
       35 FORGPREP                         R1
       36 MOVE                             R6 R4
       37 MOVE                             R7 R0
       38 CALL                             R6 1 0
       39 FORGLOOP                         R1 1 ; [-4]
       41 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["sortType"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["SetAttribute"]
        5 CALL                             R1 3 0
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["viewType"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["SetAttribute"]
        5 CALL                             R1 3 0
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 GETUPVAL                         R2 0
        3 LOADB                            R3 1
        4 SETTABLE                         R3 R2 R1
        5 NEWCLOSURE                       R2 P1
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          VAL R1
        8 RETURN                           R2 1

PROTO_8:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 GETIMPORT                        R0 K3 [table.clear]
        8 GETUPVAL                         R1 2
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Util"]
        3 GETTABLEKS                       R2 R2 K1 ["CrossPluginCommunication"]
        5 GETTABLEKS                       R2 R2 K2 ["new"]
        7 LOADK                            R3 K3 ["TerrainPalettePreferences"]
        8 MOVE                             R4 R1
        9 CALL                             R2 2 1
       10 NAMECALL                         R3 R2 K4 ["getNamespaceFolder"]
       12 CALL                             R3 1 1
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          VAL R3
       16 JUMPIFEQKNIL                     R0 ; [+51]
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R6 R0 K5 ["read"]
       21 CALL                             R6 0 -1
       22 CALL                             R5 -1 1
       23 LOADK                            R8 K6 ["sortType"]
       24 NAMECALL                         R6 R3 K7 ["GetAttribute"]
       26 CALL                             R6 2 1
       27 JUMPIFNOTEQKNIL                  R6 ; [+7]
       29 LOADK                            R8 K6 ["sortType"]
       30 GETTABLEKS                       R9 R5 K6 ["sortType"]
       32 NAMECALL                         R6 R3 K8 ["SetAttribute"]
       34 CALL                             R6 3 0
       35 LOADK                            R8 K9 ["viewType"]
       36 NAMECALL                         R6 R3 K7 ["GetAttribute"]
       38 CALL                             R6 2 1
       39 JUMPIFNOTEQKNIL                  R6 ; [+7]
       41 LOADK                            R8 K9 ["viewType"]
       42 GETTABLEKS                       R9 R5 K9 ["viewType"]
       44 NAMECALL                         R6 R3 K8 ["SetAttribute"]
       46 CALL                             R6 3 0
       47 GETUPVAL                         R6 1
       48 NAMECALL                         R7 R3 K10 ["GetAttributes"]
       50 CALL                             R7 1 -1
       51 CALL                             R6 -1 1
       52 GETTABLEKS                       R7 R6 K6 ["sortType"]
       54 GETTABLEKS                       R8 R5 K6 ["sortType"]
       56 JUMPIFNOTEQ                      R7 R8 ; [+7]
       58 GETTABLEKS                       R7 R6 K9 ["viewType"]
       60 GETTABLEKS                       R8 R5 K9 ["viewType"]
       62 JUMPIFEQ                         R7 R8 ; [+5]
       64 GETTABLEKS                       R7 R0 K11 ["write"]
       66 MOVE                             R8 R6
       67 CALL                             R7 1 0
       68 GETUPVAL                         R5 1
       69 NAMECALL                         R6 R3 K10 ["GetAttributes"]
       71 CALL                             R6 1 -1
       72 CALL                             R5 -1 1
       73 LOADB                            R6 0
       74 NEWTABLE                         R7 0 0
       76 NEWCLOSURE                       R8 P1
       77 CAPTURE                          UPVAL U1
       78 CAPTURE                          VAL R3
       79 CAPTURE                          REF R6
       80 CAPTURE                          REF R5
       81 CAPTURE                          VAL R0
       82 CAPTURE                          VAL R7
       83 GETTABLEKS                       R9 R3 K12 ["AttributeChanged"]
       85 MOVE                             R11 R8
       86 NAMECALL                         R9 R9 K13 ["Connect"]
       88 CALL                             R9 2 1
       89 DUPTABLE                         R10 K19 [{"get", "setSortType", "setViewType", "subscribe", "destroy"}]
       90 SETTABLEKS                       R4 R10 K14 ["get"]
       92 NEWCLOSURE                       R11 P2
       93 CAPTURE                          VAL R3
       94 CAPTURE                          VAL R8
       95 SETTABLEKS                       R11 R10 K15 ["setSortType"]
       97 NEWCLOSURE                       R11 P3
       98 CAPTURE                          VAL R3
       99 CAPTURE                          VAL R8
      100 SETTABLEKS                       R11 R10 K16 ["setViewType"]
      102 NEWCLOSURE                       R11 P4
      103 CAPTURE                          VAL R7
      104 SETTABLEKS                       R11 R10 K17 ["subscribe"]
      106 NEWCLOSURE                       R11 P5
      107 CAPTURE                          REF R6
      108 CAPTURE                          VAL R9
      109 CAPTURE                          VAL R7
      110 SETTABLEKS                       R11 R10 K18 ["destroy"]
      112 CLOSEUPVALS                      R5
      113 RETURN                           R10 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Types"]
       18 CALL                             R2 1 1
       19 DUPCLOSURE                       R3 K9 [PROTO_0]
       20 DUPCLOSURE                       R4 K10 [PROTO_9]
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R3
       23 DUPTABLE                         R5 K12 [{"new"}]
       24 SETTABLEKS                       R4 R5 K11 ["new"]
       26 RETURN                           R5 1
