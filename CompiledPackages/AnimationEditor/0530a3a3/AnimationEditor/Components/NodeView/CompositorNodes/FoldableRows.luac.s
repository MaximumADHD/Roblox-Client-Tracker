PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 NEWTABLE                         R1 0 0
       11 MOVE                             R2 R0
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 FASTCALL1                        TYPE R5 ; [+3]
       16 MOVE                             R8 R5
       17 GETIMPORT                        R7 K4 [type]
       19 CALL                             R7 1 1
       20 JUMPIFNOTEQKS                    R7 K5 ["string"] ; [+5]
       22 JUMPIFNOTEQKB                    R6 TRUE ; [+3]
       24 LOADB                            R7 1
       25 SETTABLE                         R7 R1 R5
       26 FORGLOOP                         R2 2 ; [-12]
       28 RETURN                           R1 1

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R0 ; [+4]
        2 NEWTABLE                         R1 0 0
        4 RETURN                           R1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["JSONDecode"]
        8 GETUPVAL                         R3 0
        9 MOVE                             R4 R0
       10 FASTPCALL                        pcall 3 ; [+2]
       11 GETIMPORT                        R1 K2 [pcall]
       13 CALL                             R1 3 2
       14 JUMPIFNOT                        R1 ; [+7]
       15 FASTCALL1                        TYPEOF R2 ; [+3]
       16 MOVE                             R4 R2
       17 GETIMPORT                        R3 K4 [typeof]
       19 CALL                             R3 1 1
       20 JUMPIFEQKS                       R3 K5 ["table"] ; [+4]
       22 NEWTABLE                         R3 0 0
       24 RETURN                           R3 1
       25 DUPTABLE                         R3 K9 [{"compact", "hideUnwired", "expanded"}]
       26 GETTABLEKS                       R5 R2 K6 ["compact"]
       28 JUMPIFNOTEQKB                    R5 TRUE ; [+3]
       30 LOADB                            R4 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R4
       33 SETTABLEKS                       R4 R3 K6 ["compact"]
       35 GETTABLEKS                       R5 R2 K7 ["hideUnwired"]
       37 JUMPIFNOTEQKB                    R5 TRUE ; [+3]
       39 LOADB                            R4 1
       40 JUMP                             ; [+1]
       41 LOADNIL                          R4
       42 SETTABLEKS                       R4 R3 K7 ["hideUnwired"]
       44 GETUPVAL                         R4 1
       45 GETTABLEKS                       R5 R2 K8 ["expanded"]
       47 CALL                             R4 1 1
       48 SETTABLEKS                       R4 R3 K8 ["expanded"]
       50 RETURN                           R3 1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["expanded"]
        2 JUMPIF                           R2 ; [+2]
        3 NEWTABLE                         R2 0 0
        5 NEWTABLE                         R3 0 0
        7 MOVE                             R4 R2
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 GETTABLE                         R9 R1 R7
       12 JUMPIFNOT                        R9 ; [+2]
       13 LOADB                            R9 1
       14 SETTABLE                         R9 R3 R7
       15 FORGLOOP                         R4 1 ; [-5]
       17 DUPTABLE                         R4 K3 [{"compact", "hideUnwired", "expanded"}]
       18 GETTABLEKS                       R6 R0 K1 ["compact"]
       20 JUMPIFNOT                        R6 ; [+2]
       21 LOADB                            R5 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R5
       24 SETTABLEKS                       R5 R4 K1 ["compact"]
       26 GETTABLEKS                       R6 R0 K2 ["hideUnwired"]
       28 JUMPIFNOT                        R6 ; [+2]
       29 LOADB                            R5 1
       30 JUMP                             ; [+1]
       31 LOADNIL                          R5
       32 SETTABLEKS                       R5 R4 K2 ["hideUnwired"]
       34 GETIMPORT                        R6 K5 [next]
       36 MOVE                             R7 R3
       37 CALL                             R6 1 1
       38 JUMPIFEQKNIL                     R6 ; [+3]
       40 MOVE                             R5 R3
       41 JUMP                             ; [+1]
       42 LOADNIL                          R5
       43 SETTABLEKS                       R5 R4 K0 ["expanded"]
       45 GETIMPORT                        R6 K5 [next]
       47 MOVE                             R7 R4
       48 CALL                             R6 1 1
       49 JUMPIFEQKNIL                     R6 ; [+7]
       51 GETUPVAL                         R5 0
       52 MOVE                             R7 R4
       53 NAMECALL                         R5 R5 K6 ["JSONEncode"]
       55 CALL                             R5 2 1
       56 RETURN                           R5 1
       57 LOADNIL                          R5
       58 RETURN                           R5 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["nodeRenderInfoDispatcher"]
        3 GETTABLEKS                       R0 R0 K1 ["observe"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+6]
        3 GETUPVAL                         R0 1
        4 JUMPIF                           R0 ; [+3]
        5 GETUPVAL                         R0 2
        6 LOADNIL                          R1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_6:
        0 JUMPIFEQKNIL                     R0 ; [+8]
        2 GETTABLEKS                       R2 R0 K0 ["text"]
        4 GETUPVAL                         R3 0
        5 JUMPIFNOTEQ                      R2 R3 ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 MOVE                             R1 R0
       10 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 FASTPCALL                        pcall 3 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 3 2
        7 JUMPIFNOT                        R0 ; [+2]
        8 JUMPIFEQKB                       R1 TRUE ; [+5]
       10 GETUPVAL                         R2 3
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          UPVAL U4
       13 CALL                             R2 1 0
       14 JUMPIF                           R0 ; [+5]
       15 GETIMPORT                        R2 K3 [error]
       17 MOVE                             R3 R1
       18 LOADN                            R4 0
       19 CALL                             R2 2 0
       20 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setViewState"]
        3 JUMPIFEQKNIL                     R2 ; [+51]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K1 ["join"]
        9 GETUPVAL                         R5 3
       10 MOVE                             R6 R0
       11 CALL                             R4 2 1
       12 MOVE                             R5 R1
       13 CALL                             R3 2 1
       14 ORK                              R4 R3 K2 [""]
       15 GETUPVAL                         R6 4
       16 JUMPIFEQKNIL                     R6 ; [+10]
       18 GETUPVAL                         R6 5
       19 JUMPIFNOT                        R6 ; [+7]
       20 GETIMPORT                        R5 K5 [table.clone]
       22 GETUPVAL                         R6 4
       23 GETTABLEKS                       R6 R6 K6 ["waitingOn"]
       25 CALL                             R5 1 1
       26 JUMP                             ; [+5]
       27 NEWTABLE                         R5 1 0
       29 GETUPVAL                         R6 6
       30 LOADB                            R7 1
       31 SETTABLE                         R7 R5 R6
       32 LOADB                            R6 1
       33 SETTABLE                         R6 R5 R4
       34 GETUPVAL                         R6 7
       35 DUPTABLE                         R7 K9 [{"view", "text", "waitingOn"}]
       36 GETUPVAL                         R8 8
       37 MOVE                             R9 R3
       38 CALL                             R8 1 1
       39 SETTABLEKS                       R8 R7 K7 ["view"]
       41 SETTABLEKS                       R4 R7 K8 ["text"]
       43 SETTABLEKS                       R5 R7 K6 ["waitingOn"]
       45 CALL                             R6 1 0
       46 GETIMPORT                        R6 K12 [task.spawn]
       48 NEWCLOSURE                       R7 P0
       49 CAPTURE                          VAL R2
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          VAL R3
       52 CAPTURE                          UPVAL U7
       53 CAPTURE                          VAL R4
       54 CALL                             R6 1 0
       55 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K1 [{"expanded"}]
        2 MOVE                             R4 R0
        3 GETUPVAL                         R5 1
        4 CALL                             R4 1 1
        5 SETTABLEKS                       R4 R3 K0 ["expanded"]
        7 MOVE                             R4 R1
        8 CALL                             R2 2 0
        9 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K1 [{"compact"}]
        2 SETTABLEKS                       R0 R3 K0 ["compact"]
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K1 [{"hideUnwired"}]
        2 SETTABLEKS                       R0 R3 K0 ["hideUnwired"]
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["GraphContext"]
        6 GETTABLEKS                       R2 R2 K2 ["Context"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K3 ["useSignalState"]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K4 ["useMemo"]
       15 NEWCLOSURE                       R4 P0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R0
       18 NEWTABLE                         R5 0 2
       20 MOVE                             R6 R0
       21 GETTABLEKS                       R7 R1 K5 ["nodeRenderInfoDispatcher"]
       23 GETTABLEKS                       R7 R7 K6 ["observe"]
       25 SETLIST                          R5 R6 2 [1]
       27 CALL                             R3 2 -1
       28 CALL                             R2 -1 1
       29 JUMPIFNOT                        R2 ; [+3]
       30 GETTABLEKS                       R3 R2 K7 ["viewState"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R3
       34 GETUPVAL                         R4 0
       35 GETTABLEKS                       R4 R4 K4 ["useMemo"]
       37 NEWCLOSURE                       R5 P1
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          VAL R3
       40 NEWTABLE                         R6 0 1
       42 MOVE                             R7 R3
       43 SETLIST                          R6 R7 1 [1]
       45 CALL                             R4 2 1
       46 GETUPVAL                         R5 0
       47 GETTABLEKS                       R5 R5 K8 ["useState"]
       49 LOADNIL                          R6
       50 CALL                             R5 1 2
       51 ORK                              R7 R3 K9 [""]
       52 LOADB                            R8 0
       53 JUMPIFEQKNIL                     R5 ; [+13]
       55 LOADB                            R8 0
       56 GETTABLEKS                       R9 R5 K10 ["text"]
       58 JUMPIFEQ                         R9 R7 ; [+8]
       60 GETTABLEKS                       R10 R5 K11 ["waitingOn"]
       62 GETTABLE                         R9 R10 R7
       63 JUMPIFEQKB                       R9 TRUE ; [+2]
       65 LOADB                            R8 0 +1
       66 LOADB                            R8 1
       67 GETUPVAL                         R9 0
       68 GETTABLEKS                       R9 R9 K12 ["useEffect"]
       70 NEWCLOSURE                       R10 P2
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R6
       74 NEWTABLE                         R11 0 2
       76 MOVE                             R12 R5
       77 MOVE                             R13 R8
       78 SETLIST                          R11 R12 2 [1]
       80 CALL                             R9 2 0
       81 JUMPIFEQKNIL                     R5 ; [+5]
       83 JUMPIFNOT                        R8 ; [+3]
       84 GETTABLEKS                       R9 R5 K13 ["view"]
       86 JUMP                             ; [+1]
       87 MOVE                             R9 R4
       88 NEWCLOSURE                       R10 P3
       89 CAPTURE                          VAL R1
       90 CAPTURE                          UPVAL U4
       91 CAPTURE                          UPVAL U5
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R8
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R6
       97 CAPTURE                          UPVAL U3
       98 CAPTURE                          VAL R0
       99 GETTABLEKS                       R11 R9 K14 ["expanded"]
      101 JUMPIF                           R11 ; [+2]
      102 NEWTABLE                         R11 0 0
      104 DUPTABLE                         R12 K21 [{"expanded", "setExpanded", "compact", "setCompact", "hideUnwired", "setHideUnwired", "labelInset"}]
      105 SETTABLEKS                       R11 R12 K14 ["expanded"]
      107 NEWCLOSURE                       R13 P4
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R11
      110 SETTABLEKS                       R13 R12 K15 ["setExpanded"]
      112 GETTABLEKS                       R14 R9 K16 ["compact"]
      114 JUMPIFEQKB                       R14 TRUE ; [+2]
      116 LOADB                            R13 0 +1
      117 LOADB                            R13 1
      118 SETTABLEKS                       R13 R12 K16 ["compact"]
      120 NEWCLOSURE                       R13 P5
      121 CAPTURE                          VAL R10
      122 SETTABLEKS                       R13 R12 K17 ["setCompact"]
      124 GETTABLEKS                       R14 R9 K18 ["hideUnwired"]
      126 JUMPIFEQKB                       R14 TRUE ; [+2]
      128 LOADB                            R13 0 +1
      129 LOADB                            R13 1
      130 SETTABLEKS                       R13 R12 K18 ["hideUnwired"]
      132 NEWCLOSURE                       R13 P6
      133 CAPTURE                          VAL R10
      134 SETTABLEKS                       R13 R12 K19 ["setHideUnwired"]
      136 GETUPVAL                         R13 6
      137 GETTABLEKS                       R13 R13 K22 ["useLabelInset"]
      139 CALL                             R13 0 1
      140 SETTABLEKS                       R13 R12 K20 ["labelInset"]
      142 RETURN                           R12 1

PROTO_13:
        0 JUMPIFNOTEQKNIL                  R0 ; [+2]
        2 RETURN                           R1 1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K0 ["createElement"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["PropertyRowContext"]
        9 GETTABLEKS                       R3 R3 K2 ["Indent"]
       11 GETTABLEKS                       R3 R3 K3 ["Provider"]
       13 DUPTABLE                         R4 K5 [{"value"}]
       14 SETTABLEKS                       R0 R4 K4 ["value"]
       16 MOVE                             R5 R1
       17 CALL                             R2 3 -1
       18 RETURN                           R2 -1

PROTO_14:
        0 GETTABLEKS                       R4 R1 K0 ["compact"]
        2 JUMPIFNOT                        R4 ; [+13]
        3 GETTABLEKS                       R4 R0 K1 ["group"]
        5 JUMPIFEQKNIL                     R4 ; [+10]
        7 LOADK                            R3 K2 ["%*.%*"]
        8 GETTABLEKS                       R5 R0 K1 ["group"]
       10 GETTABLEKS                       R6 R0 K3 ["label"]
       12 NAMECALL                         R3 R3 K4 ["format"]
       14 CALL                             R3 3 1
       15 JUMP                             ; [+2]
       16 GETTABLEKS                       R3 R0 K3 ["label"]
       18 GETUPVAL                         R4 0
       19 MOVE                             R5 R2
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K5 ["createElement"]
       23 GETUPVAL                         R7 2
       24 GETTABLEKS                       R7 R7 K6 ["PropertyRowContext"]
       26 GETTABLEKS                       R7 R7 K7 ["Context"]
       28 GETTABLEKS                       R7 R7 K8 ["Provider"]
       30 DUPTABLE                         R8 K10 [{"value"}]
       31 GETTABLEKS                       R10 R0 K11 ["used"]
       33 NOT                              R9 R10
       34 JUMPIF                           R9 ; [+6]
       35 GETTABLEKS                       R10 R0 K12 ["unused"]
       37 JUMPIFEQKB                       R10 TRUE ; [+2]
       39 LOADB                            R9 0 +1
       40 LOADB                            R9 1
       41 SETTABLEKS                       R9 R8 K9 ["value"]
       43 NEWTABLE                         R9 1 0
       45 GETTABLEKS                       R10 R0 K13 ["key"]
       47 GETTABLEKS                       R11 R0 K14 ["build"]
       49 MOVE                             R12 R3
       50 CALL                             R11 1 1
       51 SETTABLE                         R11 R9 R10
       52 CALL                             R6 3 -1
       53 CALL                             R4 -1 -1
       54 RETURN                           R4 -1

PROTO_15:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R3 0
        5 GETTABLE                         R2 R0 R3
        6 JUMPIFNOT                        R2 ; [+4]
        7 GETUPVAL                         R2 0
        8 LOADNIL                          R3
        9 SETTABLE                         R3 R1 R2
       10 RETURN                           R1 1
       11 GETUPVAL                         R2 0
       12 LOADB                            R3 1
       13 SETTABLE                         R3 R1 R2
       14 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setExpanded"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 GETUPVAL                         R2 2
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R4 R0 K0 ["id"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["createElement"]
        5 GETUPVAL                         R6 1
        6 GETTABLEKS                       R6 R6 K2 ["Component"]
        8 DUPTABLE                         R7 K12 [{"Id", "Label", "Count", "Expanded", "Foldable", "Locked", "Italic", "LayoutOrder", "OnToggled"}]
        9 SETTABLEKS                       R4 R7 K3 ["Id"]
       11 GETTABLEKS                       R8 R0 K13 ["label"]
       13 SETTABLEKS                       R8 R7 K4 ["Label"]
       15 GETTABLEKS                       R8 R0 K14 ["count"]
       17 SETTABLEKS                       R8 R7 K5 ["Count"]
       19 GETTABLEKS                       R10 R1 K15 ["expanded"]
       21 GETTABLE                         R9 R10 R4
       22 JUMPIFEQKB                       R9 TRUE ; [+2]
       24 LOADB                            R8 0 +1
       25 LOADB                            R8 1
       26 SETTABLEKS                       R8 R7 K6 ["Expanded"]
       28 GETTABLEKS                       R8 R0 K16 ["foldable"]
       30 SETTABLEKS                       R8 R7 K7 ["Foldable"]
       32 GETTABLEKS                       R8 R0 K17 ["locked"]
       34 SETTABLEKS                       R8 R7 K8 ["Locked"]
       36 GETTABLEKS                       R8 R0 K18 ["italic"]
       38 SETTABLEKS                       R8 R7 K9 ["Italic"]
       40 GETTABLEKS                       R8 R2 K19 ["nextOrder"]
       42 CALL                             R8 0 1
       43 SETTABLEKS                       R8 R7 K10 ["LayoutOrder"]
       45 NEWCLOSURE                       R8 P0
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R3
       49 SETTABLEKS                       R8 R7 K11 ["OnToggled"]
       51 CALL                             R5 2 -1
       52 RETURN                           R5 -1

PROTO_18:
        0 NEWTABLE                         R3 0 0
        2 NEWTABLE                         R4 0 0
        4 NEWTABLE                         R5 0 0
        6 DUPTABLE                         R6 K10 [{[1], ["label"] = "Advanced", ["italic"] = True, ["leaves"] = False, ["rows"], ["usedCount"] = 0}]
        7 LOADK                            R7 K11 ["%*_Advanced"]
        8 MOVE                             R9 R0
        9 NAMECALL                         R7 R7 K12 ["format"]
       11 CALL                             R7 2 1
       12 SETTABLEKS                       R7 R6 K0 ["id"]
       14 NEWTABLE                         R7 0 0
       16 SETTABLEKS                       R7 R6 K7 ["rows"]
       18 MOVE                             R7 R1
       19 LOADNIL                          R8
       20 LOADNIL                          R9
       21 FORGPREP                         R7
       22 JUMPIF                           R2 ; [+8]
       23 GETTABLEKS                       R12 R11 K13 ["group"]
       25 JUMPIFNOTEQKNIL                  R12 ; [+13]
       27 GETTABLEKS                       R12 R11 K14 ["advanced"]
       29 JUMPIFEQKB                       R12 TRUE ; [+9]
       31 FASTCALL2                        TABLE_INSERT R3 R11 ; [+5]
       33 MOVE                             R13 R3
       34 MOVE                             R14 R11
       35 GETIMPORT                        R12 K17 [table.insert]
       37 CALL                             R12 2 0
       38 JUMP                             ; [+49]
       39 MOVE                             R12 R6
       40 GETTABLEKS                       R13 R11 K13 ["group"]
       42 JUMPIFEQKNIL                     R13 ; [+29]
       44 GETTABLE                         R14 R5 R13
       45 JUMPIFNOTEQKNIL                  R14 ; [+25]
       47 DUPTABLE                         R15 K18 [{[1], ["label"], ["italic"] = False, ["leaves"] = True, ["rows"], ["usedCount"] = 0}]
       48 LOADK                            R16 K19 ["%*.%*"]
       49 MOVE                             R18 R0
       50 MOVE                             R19 R13
       51 NAMECALL                         R16 R16 K12 ["format"]
       53 CALL                             R16 3 1
       54 SETTABLEKS                       R16 R15 K0 ["id"]
       56 SETTABLEKS                       R13 R15 K1 ["label"]
       58 NEWTABLE                         R16 0 0
       60 SETTABLEKS                       R16 R15 K7 ["rows"]
       62 MOVE                             R14 R15
       63 SETTABLE                         R14 R5 R13
       64 FASTCALL2                        TABLE_INSERT R4 R14 ; [+5]
       66 MOVE                             R16 R4
       67 MOVE                             R17 R14
       68 GETIMPORT                        R15 K17 [table.insert]
       70 CALL                             R15 2 0
       71 MOVE                             R12 R14
       72 GETTABLEKS                       R15 R12 K7 ["rows"]
       74 FASTCALL2                        TABLE_INSERT R15 R11 ; [+4]
       76 MOVE                             R16 R11
       77 GETIMPORT                        R14 K17 [table.insert]
       79 CALL                             R14 2 0
       80 GETTABLEKS                       R14 R11 K20 ["used"]
       82 JUMPIFNOT                        R14 ; [+5]
       83 GETTABLEKS                       R14 R12 K8 ["usedCount"]
       85 ADDK                             R14 R14 K21 [1]
       86 SETTABLEKS                       R14 R12 K8 ["usedCount"]
       88 FORGLOOP                         R7 2 ; [-67]
       90 GETTABLEKS                       R8 R6 K7 ["rows"]
       92 LENGTH                           R7 R8
       93 LOADN                            R8 0
       94 JUMPIFNOTLT                      R8 R7 ; [+8]
       96 FASTCALL2                        TABLE_INSERT R4 R6 ; [+5]
       98 MOVE                             R8 R4
       99 MOVE                             R9 R6
      100 GETIMPORT                        R7 K17 [table.insert]
      102 CALL                             R7 2 0
      103 RETURN                           R3 2

PROTO_19:
        0 LOADN                            R1 0
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K0 ["used"]
        7 JUMPIFNOT                        R7 ; [+1]
        8 ADDK                             R1 R1 K1 [1]
        9 FORGLOOP                         R2 2 ; [-5]
       11 RETURN                           R1 1

PROTO_20:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 MOVE                             R8 R1
        7 MOVE                             R9 R7
        8 CALL                             R8 1 1
        9 JUMPIFNOT                        R8 ; [+7]
       10 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 GETIMPORT                        R8 K2 [table.insert]
       16 CALL                             R8 2 0
       17 FORGLOOP                         R3 2 ; [-12]
       19 RETURN                           R2 1

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["wired"]
        2 RETURN                           R1 1

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["used"]
        2 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["Name"]
        3 GETTABLEKS                       R4 R1 K0 ["Name"]
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["nextOutputPin"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Name"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_25:
        0 NEWTABLE                         R4 0 0
        2 NEWTABLE                         R5 0 0
        4 MOVE                             R6 R0
        5 LOADNIL                          R7
        6 LOADNIL                          R8
        7 FORGPREP                         R6
        8 GETTABLEKS                       R11 R10 K0 ["section"]
       10 GETTABLEKS                       R11 R11 K1 ["id"]
       12 GETTABLE                         R12 R5 R11
       13 JUMPIFNOTEQKNIL                  R12 ; [+12]
       15 NEWTABLE                         R12 0 0
       17 SETTABLE                         R12 R5 R11
       18 GETTABLEKS                       R14 R10 K0 ["section"]
       20 FASTCALL2                        TABLE_INSERT R4 R14 ; [+4]
       22 MOVE                             R13 R4
       23 GETIMPORT                        R12 K4 [table.insert]
       25 CALL                             R12 2 0
       26 GETTABLE                         R13 R5 R11
       27 FASTCALL2                        TABLE_INSERT R13 R10 ; [+4]
       29 MOVE                             R14 R10
       30 GETIMPORT                        R12 K4 [table.insert]
       32 CALL                             R12 2 0
       33 FORGLOOP                         R6 2 ; [-26]
       35 NEWTABLE                         R6 0 0
       37 MOVE                             R7 R4
       38 LOADNIL                          R8
       39 LOADNIL                          R9
       40 FORGPREP                         R7
       41 GETTABLEKS                       R13 R11 K1 ["id"]
       43 GETTABLE                         R12 R5 R13
       44 JUMPIFEQKNIL                     R3 ; [+7]
       46 GETIMPORT                        R13 K6 [table.sort]
       48 MOVE                             R14 R12
       49 NEWCLOSURE                       R15 P0
       50 CAPTURE                          VAL R3
       51 CALL                             R13 2 0
       52 NEWTABLE                         R13 0 0
       54 MOVE                             R14 R12
       55 LOADNIL                          R15
       56 LOADNIL                          R16
       57 FORGPREP                         R14
       58 GETTABLEKS                       R21 R18 K7 ["Name"]
       60 GETTABLE                         R20 R1 R21
       61 JUMPIFNOTEQKNIL                  R20 ; [+2]
       63 LOADB                            R19 0 +1
       64 LOADB                            R19 1
       65 DUPTABLE                         R22 K13 [{"key", "used", "wired", "label", "build"}]
       66 LOADK                            R23 K14 ["Output_%*"]
       67 GETTABLEKS                       R25 R18 K7 ["Name"]
       69 NAMECALL                         R23 R23 K15 ["format"]
       71 CALL                             R23 2 1
       72 SETTABLEKS                       R23 R22 K8 ["key"]
       74 SETTABLEKS                       R19 R22 K9 ["used"]
       76 SETTABLEKS                       R19 R22 K10 ["wired"]
       78 GETTABLEKS                       R23 R18 K11 ["label"]
       80 SETTABLEKS                       R23 R22 K11 ["label"]
       82 NEWCLOSURE                       R23 P1
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R18
       85 SETTABLEKS                       R23 R22 K12 ["build"]
       87 FASTCALL2                        TABLE_INSERT R13 R22 ; [+4]
       89 MOVE                             R21 R13
       90 GETIMPORT                        R20 K4 [table.insert]
       92 CALL                             R20 2 0
       93 FORGLOOP                         R14 2 ; [-36]
       95 DUPTABLE                         R16 K18 [{"info", "rows"}]
       96 SETTABLEKS                       R11 R16 K16 ["info"]
       98 SETTABLEKS                       R13 R16 K17 ["rows"]
      100 FASTCALL2                        TABLE_INSERT R6 R16 ; [+4]
      102 MOVE                             R15 R6
      103 GETIMPORT                        R14 K4 [table.insert]
      105 CALL                             R14 2 0
      106 FORGLOOP                         R7 2 ; [-66]
      108 RETURN                           R6 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["createElement"]
        3 GETUPVAL                         R6 1
        4 GETTABLEKS                       R6 R6 K1 ["Checkbox"]
        6 DUPTABLE                         R7 K8 [{"testId", "isChecked", "label", "onActivated", "size", "LayoutOrder"}]
        7 LOADK                            R8 K9 ["CompositorNodeViewOption-%*"]
        8 MOVE                             R10 R1
        9 NAMECALL                         R8 R8 K10 ["format"]
       11 CALL                             R8 2 1
       12 SETTABLEKS                       R8 R7 K2 ["testId"]
       14 SETTABLEKS                       R3 R7 K3 ["isChecked"]
       16 SETTABLEKS                       R2 R7 K4 ["label"]
       18 NEWCLOSURE                       R8 P0
       19 CAPTURE                          VAL R4
       20 CAPTURE                          VAL R3
       21 SETTABLEKS                       R8 R7 K5 ["onActivated"]
       23 GETUPVAL                         R8 1
       24 GETTABLEKS                       R8 R8 K11 ["Enums"]
       26 GETTABLEKS                       R8 R8 K12 ["InputSize"]
       28 GETTABLEKS                       R8 R8 K13 ["XSmall"]
       30 SETTABLEKS                       R8 R7 K6 ["size"]
       32 SETTABLEKS                       R0 R7 K7 ["LayoutOrder"]
       34 CALL                             R5 2 -1
       35 RETURN                           R5 -1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setCompact"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setHideUnwired"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_30:
        0 NEWTABLE                         R4 0 0
        2 MOVE                             R5 R0
        3 LOADNIL                          R6
        4 LOADNIL                          R7
        5 FORGPREP                         R5
        6 GETTABLEKS                       R10 R9 K0 ["fixed"]
        8 JUMPIFEQKB                       R10 TRUE ; [+26]
       10 GETTABLEKS                       R10 R9 K1 ["info"]
       12 GETTABLEKS                       R10 R10 K2 ["id"]
       14 LOADB                            R11 1
       15 SETTABLE                         R11 R4 R10
       16 GETUPVAL                         R10 0
       17 GETTABLEKS                       R11 R9 K1 ["info"]
       19 GETTABLEKS                       R11 R11 K2 ["id"]
       21 GETTABLEKS                       R12 R9 K3 ["rows"]
       23 LOADB                            R13 0
       24 CALL                             R10 3 2
       25 MOVE                             R12 R11
       26 LOADNIL                          R13
       27 LOADNIL                          R14
       28 FORGPREP                         R12
       29 GETTABLEKS                       R17 R16 K2 ["id"]
       31 LOADB                            R18 1
       32 SETTABLE                         R18 R4 R17
       33 FORGLOOP                         R12 2 ; [-5]
       35 FORGLOOP                         R5 2 ; [-30]
       37 GETUPVAL                         R5 1
       38 GETTABLEKS                       R5 R5 K4 ["createElement"]
       40 GETUPVAL                         R6 2
       41 GETTABLEKS                       R6 R6 K5 ["View"]
       43 DUPTABLE                         R7 K9 [{["tag"] = "row wrap gap-medium size-full-0 auto-y padding-x-small padding-y-xsmall", ["LayoutOrder"]}]
       44 GETTABLEKS                       R8 R2 K10 ["nextOrder"]
       46 CALL                             R8 0 1
       47 SETTABLEKS                       R8 R7 K8 ["LayoutOrder"]
       49 DUPTABLE                         R8 K13 [{"Compact", "HideUnwired"}]
       50 GETUPVAL                         R9 3
       51 LOADN                            R10 1
       52 LOADK                            R11 K11 ["Compact"]
       53 LOADK                            R12 K14 ["Compact view"]
       54 GETTABLEKS                       R13 R1 K15 ["compact"]
       56 NEWCLOSURE                       R14 P0
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R4
       59 CALL                             R9 5 1
       60 SETTABLEKS                       R9 R8 K11 ["Compact"]
       62 GETUPVAL                         R9 3
       63 LOADN                            R10 2
       64 LOADK                            R11 K12 ["HideUnwired"]
       65 LOADK                            R12 K16 ["Hide unwired"]
       66 GETTABLEKS                       R13 R1 K17 ["hideUnwired"]
       68 NEWCLOSURE                       R14 P1
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R4
       71 CALL                             R9 5 1
       72 SETTABLEKS                       R9 R8 K12 ["HideUnwired"]
       74 CALL                             R5 3 1
       75 SETTABLEKS                       R5 R3 K18 ["ViewOptions"]
       77 MOVE                             R5 R0
       78 LOADNIL                          R6
       79 LOADNIL                          R7
       80 FORGPREP                         R5
       81 GETTABLEKS                       R10 R9 K3 ["rows"]
       83 GETTABLEKS                       R11 R9 K0 ["fixed"]
       85 JUMPIFEQKB                       R11 TRUE ; [+17]
       87 GETTABLEKS                       R11 R1 K17 ["hideUnwired"]
       89 JUMPIFNOT                        R11 ; [+5]
       90 GETUPVAL                         R11 4
       91 MOVE                             R12 R10
       92 GETUPVAL                         R13 5
       93 CALL                             R11 2 1
       94 MOVE                             R10 R11
       95 GETTABLEKS                       R11 R1 K15 ["compact"]
       97 JUMPIFNOT                        R11 ; [+5]
       98 GETUPVAL                         R11 4
       99 MOVE                             R12 R10
      100 GETUPVAL                         R13 6
      101 CALL                             R11 2 1
      102 MOVE                             R10 R11
      103 LENGTH                           R11 R10
      104 JUMPIFEQKN                       R11 K19 [0] ; [+227]
      106 GETTABLEKS                       R11 R9 K1 ["info"]
      108 GETTABLEKS                       R11 R11 K2 ["id"]
      110 LOADB                            R12 0
      111 GETTABLEKS                       R13 R9 K0 ["fixed"]
      113 JUMPIFEQKB                       R13 TRUE ; [+4]
      115 GETTABLEKS                       R13 R1 K15 ["compact"]
      117 NOT                              R12 R13
      118 LOADN                            R14 0
      119 MOVE                             R16 R10
      120 LOADNIL                          R17
      121 LOADNIL                          R18
      122 FORGPREP                         R16
      123 GETTABLEKS                       R21 R20 K20 ["used"]
      125 JUMPIFNOT                        R21 ; [+1]
      126 ADDK                             R14 R14 K21 [1]
      127 FORGLOOP                         R16 2 ; [-5]
      129 LENGTH                           R15 R10
      130 JUMPIFEQ                         R14 R15 ; [+2]
      132 LOADB                            R13 0 +1
      133 LOADB                            R13 1
      134 LOADB                            R14 1
      135 GETTABLEKS                       R15 R9 K0 ["fixed"]
      137 JUMPIFEQKB                       R15 TRUE ; [+12]
      139 MOVE                             R14 R12
      140 JUMPIFNOT                        R14 ; [+9]
      141 MOVE                             R14 R13
      142 JUMPIF                           R14 ; [+7]
      143 GETTABLEKS                       R16 R1 K22 ["expanded"]
      145 GETTABLE                         R15 R16 R11
      146 JUMPIFEQKB                       R15 TRUE ; [+2]
      148 LOADB                            R14 0 +1
      149 LOADB                            R14 1
      150 NEWTABLE                         R15 2 0
      152 GETUPVAL                         R16 1
      153 GETTABLEKS                       R16 R16 K4 ["createElement"]
      155 GETUPVAL                         R17 2
      156 GETTABLEKS                       R17 R17 K23 ["Divider"]
      158 DUPTABLE                         R18 K24 [{["LayoutOrder"] = 0}]
      159 CALL                             R16 2 1
      160 SETTABLEKS                       R16 R15 K23 ["Divider"]
      162 GETUPVAL                         R16 7
      163 DUPTABLE                         R17 K29 [{"id", "label", "count", "foldable", "locked"}]
      164 SETTABLEKS                       R11 R17 K2 ["id"]
      166 GETTABLEKS                       R18 R9 K1 ["info"]
      168 GETTABLEKS                       R18 R18 K25 ["label"]
      170 SETTABLEKS                       R18 R17 K25 ["label"]
      172 LENGTH                           R18 R10
      173 SETTABLEKS                       R18 R17 K26 ["count"]
      175 SETTABLEKS                       R12 R17 K27 ["foldable"]
      177 SETTABLEKS                       R13 R17 K28 ["locked"]
      179 MOVE                             R18 R1
      180 MOVE                             R19 R2
      181 MOVE                             R20 R4
      182 CALL                             R16 4 1
      183 SETTABLEKS                       R16 R15 K30 ["Header"]
      185 GETUPVAL                         R16 0
      186 MOVE                             R17 R11
      187 MOVE                             R18 R10
      188 GETTABLEKS                       R19 R1 K15 ["compact"]
      190 CALL                             R16 3 2
      191 MOVE                             R18 R16
      192 LOADNIL                          R19
      193 LOADNIL                          R20
      194 FORGPREP                         R18
      195 JUMPIF                           R14 ; [+3]
      196 GETTABLEKS                       R23 R22 K20 ["used"]
      198 JUMPIFNOT                        R23 ; [+7]
      199 GETTABLEKS                       R23 R22 K31 ["key"]
      201 GETUPVAL                         R24 8
      202 MOVE                             R25 R22
      203 MOVE                             R26 R1
      204 CALL                             R24 2 1
      205 SETTABLE                         R24 R15 R23
      206 FORGLOOP                         R18 2 ; [-12]
      208 MOVE                             R18 R17
      209 LOADNIL                          R19
      210 LOADNIL                          R20
      211 FORGPREP                         R18
      212 JUMPIF                           R14 ; [+4]
      213 GETTABLEKS                       R23 R22 K32 ["usedCount"]
      215 JUMPIFEQKN                       R23 K19 [0] ; [+94]
      217 GETTABLEKS                       R24 R22 K32 ["usedCount"]
      219 GETTABLEKS                       R26 R22 K3 ["rows"]
      221 LENGTH                           R25 R26
      222 JUMPIFEQ                         R24 R25 ; [+2]
      224 LOADB                            R23 0 +1
      225 LOADB                            R23 1
      226 MOVE                             R24 R23
      227 JUMPIF                           R24 ; [+9]
      228 GETTABLEKS                       R26 R1 K22 ["expanded"]
      230 GETTABLEKS                       R27 R22 K2 ["id"]
      232 GETTABLE                         R25 R26 R27
      233 JUMPIFEQKB                       R25 TRUE ; [+2]
      235 LOADB                            R24 0 +1
      236 LOADB                            R24 1
      237 LOADK                            R25 K33 ["Group_%*"]
      238 GETTABLEKS                       R27 R22 K2 ["id"]
      240 NAMECALL                         R25 R25 K34 ["format"]
      242 CALL                             R25 2 1
      243 GETUPVAL                         R27 7
      244 DUPTABLE                         R28 K37 [{["id"], ["label"], ["count"], ["foldable"] = True, ["locked"], ["italic"]}]
      245 GETTABLEKS                       R29 R22 K2 ["id"]
      247 SETTABLEKS                       R29 R28 K2 ["id"]
      249 GETTABLEKS                       R29 R22 K25 ["label"]
      251 SETTABLEKS                       R29 R28 K25 ["label"]
      253 GETTABLEKS                       R30 R22 K3 ["rows"]
      255 LENGTH                           R29 R30
      256 SETTABLEKS                       R29 R28 K26 ["count"]
      258 SETTABLEKS                       R23 R28 K28 ["locked"]
      260 GETTABLEKS                       R29 R22 K36 ["italic"]
      262 SETTABLEKS                       R29 R28 K36 ["italic"]
      264 MOVE                             R29 R1
      265 MOVE                             R30 R2
      266 MOVE                             R31 R4
      267 CALL                             R27 4 1
      268 GETUPVAL                         R28 1
      269 GETTABLEKS                       R28 R28 K4 ["createElement"]
      271 GETUPVAL                         R29 9
      272 GETTABLEKS                       R29 R29 K38 ["PropertyRowContext"]
      274 GETTABLEKS                       R29 R29 K39 ["Indent"]
      276 GETTABLEKS                       R29 R29 K40 ["Provider"]
      278 DUPTABLE                         R30 K43 [{["value"] = 12}]
      279 MOVE                             R31 R27
      280 CALL                             R28 3 1
      281 MOVE                             R26 R28
      282 SETTABLE                         R26 R15 R25
      283 GETTABLEKS                       R26 R22 K44 ["leaves"]
      285 JUMPIFNOT                        R26 ; [+4]
      286 GETTABLEKS                       R26 R1 K46 ["labelInset"]
      288 ADDK                             R25 R26 K45 [24]
      289 JUMP                             ; [+1]
      290 LOADN                            R25 12
      291 GETTABLEKS                       R26 R22 K3 ["rows"]
      293 LOADNIL                          R27
      294 LOADNIL                          R28
      295 FORGPREP                         R26
      296 JUMPIF                           R24 ; [+3]
      297 GETTABLEKS                       R31 R30 K20 ["used"]
      299 JUMPIFNOT                        R31 ; [+8]
      300 GETTABLEKS                       R31 R30 K31 ["key"]
      302 GETUPVAL                         R32 8
      303 MOVE                             R33 R30
      304 MOVE                             R34 R1
      305 MOVE                             R35 R25
      306 CALL                             R32 3 1
      307 SETTABLE                         R32 R15 R31
      308 FORGLOOP                         R26 2 ; [-13]
      310 FORGLOOP                         R18 2 ; [-99]
      312 LOADK                            R18 K47 ["Section_%*"]
      313 MOVE                             R20 R11
      314 NAMECALL                         R18 R18 K34 ["format"]
      316 CALL                             R18 2 1
      317 GETUPVAL                         R19 1
      318 GETTABLEKS                       R19 R19 K4 ["createElement"]
      320 GETUPVAL                         R20 2
      321 GETTABLEKS                       R20 R20 K5 ["View"]
      323 DUPTABLE                         R21 K49 [{["tag"] = "col size-full-0 auto-y padding-bottom-xxsmall", ["LayoutOrder"]}]
      324 GETTABLEKS                       R22 R2 K10 ["nextOrder"]
      326 CALL                             R22 0 1
      327 SETTABLEKS                       R22 R21 K8 ["LayoutOrder"]
      329 MOVE                             R22 R15
      330 CALL                             R19 3 1
      331 SETTABLE                         R19 R3 R18
      332 FORGLOOP                         R5 2 ; [-252]
      334 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["NodeGraphing"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETIMPORT                        R5 K1 [script]
       32 GETTABLEKS                       R5 R5 K6 ["Parent"]
       34 GETTABLEKS                       R5 R5 K10 ["NodeSection"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Parent"]
       41 GETTABLEKS                       R6 R6 K11 ["React"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Parent"]
       48 GETTABLEKS                       R7 R7 K12 ["SignalsReact"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K14 [game]
       53 LOADK                            R9 K15 ["HttpService"]
       54 NAMECALL                         R7 R7 K16 ["GetService"]
       56 CALL                             R7 2 1
       57 DUPCLOSURE                       R8 K17 [PROTO_0]
       58 DUPCLOSURE                       R9 K18 [PROTO_1]
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R8
       61 DUPCLOSURE                       R10 K19 [PROTO_2]
       62 CAPTURE                          VAL R7
       63 DUPCLOSURE                       R11 K20 [PROTO_12]
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R9
       68 CAPTURE                          VAL R10
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R4
       71 DUPCLOSURE                       R12 K21 [PROTO_13]
       72 CAPTURE                          VAL R5
       73 CAPTURE                          VAL R3
       74 DUPCLOSURE                       R13 K22 [PROTO_14]
       75 CAPTURE                          VAL R12
       76 CAPTURE                          VAL R5
       77 CAPTURE                          VAL R3
       78 DUPCLOSURE                       R14 K23 [PROTO_17]
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R4
       81 DUPCLOSURE                       R15 K24 [PROTO_18]
       82 DUPCLOSURE                       R16 K25 [PROTO_19]
       83 DUPCLOSURE                       R17 K26 [PROTO_20]
       84 DUPCLOSURE                       R18 K27 [PROTO_21]
       85 DUPCLOSURE                       R19 K28 [PROTO_22]
       86 DUPCLOSURE                       R20 K29 [PROTO_25]
       87 DUPCLOSURE                       R21 K30 [PROTO_27]
       88 CAPTURE                          VAL R5
       89 CAPTURE                          VAL R2
       90 DUPCLOSURE                       R22 K31 [PROTO_30]
       91 CAPTURE                          VAL R15
       92 CAPTURE                          VAL R5
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R21
       95 CAPTURE                          VAL R17
       96 CAPTURE                          VAL R18
       97 CAPTURE                          VAL R19
       98 CAPTURE                          VAL R14
       99 CAPTURE                          VAL R13
      100 CAPTURE                          VAL R3
      101 DUPTABLE                         R23 K35 [{"render", "useView", "outputSections"}]
      102 SETTABLEKS                       R22 R23 K32 ["render"]
      104 SETTABLEKS                       R11 R23 K33 ["useView"]
      106 SETTABLEKS                       R20 R23 K34 ["outputSections"]
      108 RETURN                           R23 1
