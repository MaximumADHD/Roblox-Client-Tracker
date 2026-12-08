PROTO_0:
        0 DUPTABLE                         R1 K3 [{[1] = "for", ["config"]}]
        1 SETTABLEKS                       R0 R1 K2 ["config"]
        3 RETURN                           R1 1

PROTO_1:
        0 DUPTABLE                         R1 K3 [{[1] = "if", ["config"]}]
        1 SETTABLEKS                       R0 R1 K2 ["config"]
        3 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R1 K3 [{[1] = "virtualList", ["config"]}]
        1 SETTABLEKS                       R0 R1 K2 ["config"]
        3 RETURN                           R1 1

PROTO_3:
        0 DUPTABLE                         R1 K3 [{[1] = "provide", ["config"]}]
        1 SETTABLEKS                       R0 R1 K2 ["config"]
        3 RETURN                           R1 1

PROTO_4:
        0 DUPTABLE                         R1 K3 [{[1] = "put", ["config"]}]
        1 SETTABLEKS                       R0 R1 K2 ["config"]
        3 RETURN                           R1 1

PROTO_5:
        0 DUPTABLE                         R1 K3 [{[1] = "portal", ["config"]}]
        1 SETTABLEKS                       R0 R1 K2 ["config"]
        3 RETURN                           R1 1

PROTO_6:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 MOVE                             R6 R5
        5 CALL                             R6 0 0
        6 FORGLOOP                         R1 2 ; [-3]
        8 RETURN                           R0 0

PROTO_7:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETVARARGS                       R1 -1
        3 CALL                             R0 -1 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["drain"]
        7 CALL                             R1 0 0
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["attach"]
       11 MOVE                             R2 R0
       12 GETUPVAL                         R3 2
       13 GETUPVAL                         R4 3
       14 CALL                             R1 3 -1
       15 RETURN                           R1 -1

PROTO_8:
        0 GETIMPORT                        R1 K2 [debug.traceback]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 LOADN                            R3 2
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 MOVE                             R1 R0
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 MOVE                             R6 R5
        6 CALL                             R6 0 0
        7 FORGLOOP                         R1 2 ; [-3]
        9 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hydrateScope"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_11:
        0 PREPVARARGS                      7
        1 JUMPIFNOT                        R6 ; [+14]
        2 GETUPVAL                         R7 0
        3 GETTABLEKS                       R7 R7 K0 ["createLazyScope"]
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETTABLEKS                       R10 R1 K3 ["depth"]
        8 ORK                              R9 R10 K2 [0]
        9 JUMP                             ; [+1]
       10 LOADN                            R9 0
       11 ADDK                             R8 R9 K1 [1]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R1
       14 CALL                             R7 3 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R7
       17 GETUPVAL                         R8 1
       18 GETTABLEKS                       R8 R8 K4 ["newBoundary"]
       20 MOVE                             R9 R1
       21 MOVE                             R10 R2
       22 CALL                             R8 2 1
       23 JUMPIFEQKNIL                     R8 ; [+5]
       25 JUMPIFEQKNIL                     R7 ; [+3]
       27 SETTABLEKS                       R7 R8 K5 ["scope"]
       29 GETUPVAL                         R9 1
       30 GETTABLEKS                       R9 R9 K6 ["enter"]
       32 MOVE                             R10 R1
       33 MOVE                             R11 R7
       34 MOVE                             R12 R5
       35 MOVE                             R13 R2
       36 MOVE                             R14 R8
       37 CALL                             R9 5 6
       38 NEWCLOSURE                       R16 P0
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R4
       43 DUPCLOSURE                       R17 K7 [PROTO_8]
       44 GETVARARGS                       R18 -1
       45 FASTPCALL                        xpcall 2 ; [+2]
       46 GETIMPORT                        R15 K9 [xpcall]
       48 CALL                             R15 -1 2
       49 GETUPVAL                         R17 1
       50 GETTABLEKS                       R17 R17 K10 ["exit"]
       52 MOVE                             R18 R9
       53 MOVE                             R19 R10
       54 MOVE                             R20 R11
       55 MOVE                             R21 R12
       56 MOVE                             R22 R13
       57 MOVE                             R23 R14
       58 CALL                             R17 6 0
       59 JUMPIF                           R15 ; [+5]
       60 GETIMPORT                        R17 K12 [error]
       62 MOVE                             R18 R16
       63 LOADN                            R19 0
       64 CALL                             R17 2 0
       65 NEWCLOSURE                       R17 P2
       66 CAPTURE                          VAL R5
       67 LOADNIL                          R18
       68 JUMPIFEQKNIL                     R7 ; [+5]
       70 NEWCLOSURE                       R18 P3
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R5
       74 MOVE                             R19 R17
       75 JUMPIFEQKNIL                     R16 ; [+7]
       77 NEWTABLE                         R20 0 1
       79 MOVE                             R21 R16
       80 SETLIST                          R20 R21 1 [1]
       82 JUMP                             ; [+1]
       83 LOADNIL                          R20
       84 MOVE                             R21 R18
       85 RETURN                           R19 3

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETUPVAL                         R4 2
        3 GETUPVAL                         R5 3
        4 MOVE                             R6 R0
        5 MOVE                             R7 R1
        6 NEWTABLE                         R8 0 0
        8 LOADB                            R9 0
        9 CALL                             R2 7 -1
       10 RETURN                           R2 -1

PROTO_13:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 RETURN                           R3 1

PROTO_14:
        0 GETTABLEKS                       R2 R0 K0 ["children"]
        2 JUMPIF                           R2 ; [+2]
        3 GETTABLEKS                       R2 R0 K1 ["Children"]
        5 LENGTH                           R3 R0
        6 LOADN                            R4 0
        7 JUMPIFNOTLT                      R4 R3 ; [+16]
        9 GETIMPORT                        R3 K3 [error]
       11 LOADK                            R5 K4 ["Blox: %* takes its children as a function, not inline. "]
       12 MOVE                             R7 R1
       13 NAMECALL                         R5 R5 K5 ["format"]
       15 CALL                             R5 2 1
       16 LOADK                            R6 K6 ["Write "]
       17 LOADK                            R7 K7 ["%* { ..., children = function() return X.Frame { ... } end }"]
       18 MOVE                             R9 R1
       19 NAMECALL                         R7 R7 K5 ["format"]
       21 CALL                             R7 2 1
       22 CONCAT                           R4 R5 R7
       23 CALL                             R3 1 0
       24 JUMPIFNOTEQKNIL                  R2 ; [+3]
       26 LOADNIL                          R3
       27 RETURN                           R3 1
       28 FASTCALL1                        TYPE R2 ; [+3]
       29 MOVE                             R4 R2
       30 GETIMPORT                        R3 K9 [type]
       32 CALL                             R3 1 1
       33 JUMPIFEQKS                       R3 K10 ["function"] ; [+14]
       35 GETIMPORT                        R3 K3 [error]
       37 LOADK                            R4 K11 ["Blox: %* children must be a function, got %*"]
       38 MOVE                             R6 R1
       39 FASTCALL1                        TYPEOF R2 ; [+3]
       40 MOVE                             R8 R2
       41 GETIMPORT                        R7 K13 [typeof]
       43 CALL                             R7 1 1
       44 NAMECALL                         R4 R4 K5 ["format"]
       46 CALL                             R4 3 1
       47 CALL                             R3 1 0
       48 RETURN                           R2 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["childOwner"]
        6 CALL                             R1 0 1
        7 GETTABLEKS                       R2 R0 K2 ["disposal"]
        9 GETTABLEKS                       R3 R0 K3 ["publish"]
       11 RETURN                           R1 3

PROTO_16:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 GETUPVAL                         R7 2
        3 GETUPVAL                         R8 3
        4 MOVE                             R9 R2
        5 MOVE                             R10 R3
        6 MOVE                             R11 R4
        7 GETUPVAL                         R12 4
        8 MOVE                             R13 R0
        9 MOVE                             R14 R1
       10 CALL                             R5 9 -1
       11 RETURN                           R5 -1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETUPVAL                         R4 2
        3 GETUPVAL                         R5 3
        4 MOVE                             R6 R0
        5 MOVE                             R7 R1
        6 NEWTABLE                         R8 0 0
        8 LOADB                            R9 0
        9 CALL                             R2 7 -1
       10 RETURN                           R2 -1

PROTO_18:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["current"]
        3 GETUPVAL                         R7 0
        4 GETTABLEKS                       R7 R7 K1 ["childOwner"]
        6 CALL                             R7 0 1
        7 MOVE                             R3 R7
        8 GETTABLEKS                       R4 R6 K2 ["disposal"]
       10 GETTABLEKS                       R5 R6 K3 ["publish"]
       12 GETTABLEKS                       R6 R0 K4 ["each"]
       14 JUMPIF                           R6 ; [+2]
       15 GETTABLEKS                       R6 R0 K5 ["Each"]
       17 GETTABLEKS                       R7 R0 K6 ["none"]
       19 JUMPIF                           R7 ; [+2]
       20 GETTABLEKS                       R7 R0 K7 ["None"]
       22 GETTABLEKS                       R8 R0 K8 ["hydrateRows"]
       24 JUMPIFNOTEQKNIL                  R8 ; [+2]
       26 LOADB                            R9 0 +1
       27 LOADB                            R9 1
       28 LOADNIL                          R10
       29 JUMPIFNOT                        R6 ; [+6]
       30 NEWCLOSURE                       R10 P0
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          VAL R6
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R9
       36 LOADNIL                          R11
       37 JUMPIFNOT                        R7 ; [+5]
       38 NEWCLOSURE                       R11 P1
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          VAL R7
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R5
       43 GETUPVAL                         R12 2
       44 DUPTABLE                         R13 K13 [{"items", "keyBy", "each", "none", "hydrateRows", "parent", "childOrder"}]
       45 GETTABLEKS                       R14 R0 K9 ["items"]
       47 SETTABLEKS                       R14 R13 K9 ["items"]
       49 GETTABLEKS                       R14 R0 K10 ["keyBy"]
       51 SETTABLEKS                       R14 R13 K10 ["keyBy"]
       53 SETTABLEKS                       R10 R13 K4 ["each"]
       55 SETTABLEKS                       R11 R13 K6 ["none"]
       57 SETTABLEKS                       R8 R13 K8 ["hydrateRows"]
       59 SETTABLEKS                       R1 R13 K11 ["parent"]
       61 SETTABLEKS                       R2 R13 K12 ["childOrder"]
       63 MOVE                             R14 R3
       64 MOVE                             R15 R4
       65 MOVE                             R16 R5
       66 CALL                             R12 4 0
       67 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CAPTURE                          VAL R2
        6 CAPTURE                          VAL R3
        7 RETURN                           R1 1

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["Then"]
        2 JUMPIF                           R1 ; [+2]
        3 GETTABLEKS                       R1 R0 K1 ["thenFn"]
        5 GETTABLEKS                       R2 R0 K2 ["Else"]
        7 JUMPIF                           R2 ; [+2]
        8 GETTABLEKS                       R2 R0 K3 ["elseFn"]
       10 GETUPVAL                         R4 0
       11 DUPTABLE                         R5 K7 [{"when", "thenFn", "elseFn", "parent", "childOrder"}]
       12 GETTABLEKS                       R6 R0 K4 ["when"]
       14 SETTABLEKS                       R6 R5 K4 ["when"]
       16 JUMPIFNOT                        R1 ; [+8]
       17 GETUPVAL                         R7 1
       18 GETUPVAL                         R8 2
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R7
       23 CAPTURE                          VAL R8
       24 JUMP                             ; [+1]
       25 LOADNIL                          R6
       26 SETTABLEKS                       R6 R5 K1 ["thenFn"]
       28 JUMPIFNOT                        R2 ; [+8]
       29 GETUPVAL                         R7 1
       30 GETUPVAL                         R8 2
       31 NEWCLOSURE                       R6 P0
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R7
       35 CAPTURE                          VAL R8
       36 JUMP                             ; [+1]
       37 LOADNIL                          R6
       38 SETTABLEKS                       R6 R5 K3 ["elseFn"]
       40 GETUPVAL                         R6 4
       41 SETTABLEKS                       R6 R5 K5 ["parent"]
       43 GETUPVAL                         R6 5
       44 SETTABLEKS                       R6 R5 K6 ["childOrder"]
       46 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       48 GETIMPORT                        R3 K10 [table.insert]
       50 CALL                             R3 2 0
       51 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["current"]
        3 GETUPVAL                         R7 0
        4 GETTABLEKS                       R7 R7 K1 ["childOwner"]
        6 CALL                             R7 0 1
        7 MOVE                             R3 R7
        8 GETTABLEKS                       R4 R6 K2 ["disposal"]
       10 GETTABLEKS                       R5 R6 K3 ["publish"]
       12 NEWCLOSURE                       R6 P0
       13 CAPTURE                          VAL R3
       14 CAPTURE                          VAL R5
       15 CAPTURE                          UPVAL U1
       16 NEWTABLE                         R7 0 0
       18 NEWCLOSURE                       R8 P1
       19 CAPTURE                          VAL R7
       20 CAPTURE                          VAL R3
       21 CAPTURE                          VAL R5
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 LOADN                            R11 1
       26 LENGTH                           R9 R0
       27 LOADN                            R10 1
       28 FORNPREP                         R9
       29 MOVE                             R12 R8
       30 GETTABLE                         R13 R0 R11
       31 CALL                             R12 1 0
       32 FORNLOOP                         R9
       33 GETTABLEKS                       R9 R0 K4 ["when"]
       35 JUMPIFNOTEQKNIL                  R9 ; [+9]
       37 GETTABLEKS                       R9 R0 K5 ["Then"]
       39 JUMPIFNOTEQKNIL                  R9 ; [+5]
       41 GETTABLEKS                       R9 R0 K6 ["Else"]
       43 JUMPIFEQKNIL                     R9 ; [+4]
       45 MOVE                             R9 R8
       46 MOVE                             R10 R0
       47 CALL                             R9 1 0
       48 LENGTH                           R11 R7
       49 LOADN                            R12 0
       50 JUMPIFLT                         R12 R11 ; [+2]
       52 LOADB                            R10 0 +1
       53 LOADB                            R10 1
       54 FASTCALL2K                       ASSERT R10 K7 ; [+4]
       56 LOADK                            R11 K7 ["Blox: X.If requires at least one branch"]
       57 GETIMPORT                        R9 K9 [assert]
       59 CALL                             R9 2 0
       60 FASTCALL2                        TABLE_INSERT R7 R3 ; [+5]
       62 MOVE                             R10 R7
       63 MOVE                             R11 R3
       64 GETIMPORT                        R9 K12 [table.insert]
       66 CALL                             R9 2 0
       67 FASTCALL2                        TABLE_INSERT R7 R4 ; [+5]
       69 MOVE                             R10 R7
       70 MOVE                             R11 R4
       71 GETIMPORT                        R9 K12 [table.insert]
       73 CALL                             R9 2 0
       74 FASTCALL2                        TABLE_INSERT R7 R5 ; [+5]
       76 MOVE                             R10 R7
       77 MOVE                             R11 R5
       78 GETIMPORT                        R9 K12 [table.insert]
       80 CALL                             R9 2 0
       81 GETUPVAL                         R9 2
       82 LOADN                            R12 1
       83 LENGTH                           R13 R7
       84 FASTCALL3                        TABLE_UNPACK R7 R12 R13
       86 MOVE                             R11 R7
       87 GETIMPORT                        R10 K14 [table.unpack]
       89 CALL                             R10 3 -1
       90 CALL                             R9 -1 0
       91 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 GETUPVAL                         R7 2
        3 GETUPVAL                         R8 3
        4 MOVE                             R9 R2
        5 MOVE                             R10 R3
        6 MOVE                             R11 R4
        7 LOADB                            R12 0
        8 MOVE                             R13 R0
        9 MOVE                             R14 R1
       10 CALL                             R5 9 -1
       11 RETURN                           R5 -1

PROTO_23:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["current"]
        3 GETUPVAL                         R7 0
        4 GETTABLEKS                       R7 R7 K1 ["childOwner"]
        6 CALL                             R7 0 1
        7 MOVE                             R3 R7
        8 GETTABLEKS                       R4 R6 K2 ["disposal"]
       10 GETTABLEKS                       R5 R6 K3 ["publish"]
       12 GETTABLEKS                       R6 R0 K4 ["each"]
       14 JUMPIF                           R6 ; [+2]
       15 GETTABLEKS                       R6 R0 K5 ["Each"]
       17 GETTABLEKS                       R7 R0 K6 ["none"]
       19 JUMPIF                           R7 ; [+2]
       20 GETTABLEKS                       R7 R0 K7 ["None"]
       22 GETTABLEKS                       R8 R0 K8 ["content"]
       24 JUMPIF                           R8 ; [+2]
       25 GETTABLEKS                       R8 R0 K9 ["Content"]
       27 LOADNIL                          R9
       28 JUMPIFNOT                        R6 ; [+5]
       29 NEWCLOSURE                       R9 P0
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          VAL R6
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R5
       34 GETUPVAL                         R10 2
       35 DUPTABLE                         R11 K26 [{"items", "itemSize", "overscan", "strategy", "cacheSize", "keyBy", "tags", "direction", "useParentScroll", "spacing", "getHeight", "heightVersion", "loadRows", "each", "none", "contentFn", "parent", "childOrder"}]
       36 GETTABLEKS                       R12 R0 K10 ["items"]
       38 SETTABLEKS                       R12 R11 K10 ["items"]
       40 GETTABLEKS                       R12 R0 K11 ["itemSize"]
       42 SETTABLEKS                       R12 R11 K11 ["itemSize"]
       44 GETTABLEKS                       R12 R0 K12 ["overscan"]
       46 SETTABLEKS                       R12 R11 K12 ["overscan"]
       48 GETTABLEKS                       R12 R0 K13 ["strategy"]
       50 SETTABLEKS                       R12 R11 K13 ["strategy"]
       52 GETTABLEKS                       R12 R0 K14 ["cacheSize"]
       54 SETTABLEKS                       R12 R11 K14 ["cacheSize"]
       56 GETTABLEKS                       R12 R0 K15 ["keyBy"]
       58 SETTABLEKS                       R12 R11 K15 ["keyBy"]
       60 GETTABLEKS                       R12 R0 K16 ["tags"]
       62 SETTABLEKS                       R12 R11 K16 ["tags"]
       64 GETTABLEKS                       R12 R0 K17 ["direction"]
       66 SETTABLEKS                       R12 R11 K17 ["direction"]
       68 GETTABLEKS                       R12 R0 K18 ["useParentScroll"]
       70 SETTABLEKS                       R12 R11 K18 ["useParentScroll"]
       72 GETTABLEKS                       R12 R0 K19 ["spacing"]
       74 SETTABLEKS                       R12 R11 K19 ["spacing"]
       76 GETTABLEKS                       R12 R0 K20 ["getHeight"]
       78 SETTABLEKS                       R12 R11 K20 ["getHeight"]
       80 GETTABLEKS                       R12 R0 K21 ["heightVersion"]
       82 SETTABLEKS                       R12 R11 K21 ["heightVersion"]
       84 GETTABLEKS                       R12 R0 K22 ["loadRows"]
       86 SETTABLEKS                       R12 R11 K22 ["loadRows"]
       88 SETTABLEKS                       R9 R11 K4 ["each"]
       90 JUMPIFNOT                        R7 ; [+6]
       91 NEWCLOSURE                       R12 P1
       92 CAPTURE                          UPVAL U1
       93 CAPTURE                          VAL R7
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R5
       96 JUMP                             ; [+1]
       97 LOADNIL                          R12
       98 SETTABLEKS                       R12 R11 K6 ["none"]
      100 JUMPIFNOT                        R8 ; [+6]
      101 NEWCLOSURE                       R12 P1
      102 CAPTURE                          UPVAL U1
      103 CAPTURE                          VAL R8
      104 CAPTURE                          VAL R3
      105 CAPTURE                          VAL R5
      106 JUMP                             ; [+1]
      107 LOADNIL                          R12
      108 SETTABLEKS                       R12 R11 K23 ["contentFn"]
      110 SETTABLEKS                       R1 R11 K24 ["parent"]
      112 SETTABLEKS                       R2 R11 K25 ["childOrder"]
      114 MOVE                             R12 R3
      115 MOVE                             R13 R4
      116 MOVE                             R14 R5
      117 CALL                             R10 4 0
      118 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["current"]
        3 GETUPVAL                         R7 0
        4 GETTABLEKS                       R7 R7 K1 ["childOwner"]
        6 CALL                             R7 0 1
        7 MOVE                             R3 R7
        8 GETTABLEKS                       R4 R6 K2 ["disposal"]
       10 GETTABLEKS                       R5 R6 K3 ["publish"]
       12 GETUPVAL                         R6 1
       13 GETTABLEKS                       R6 R6 K4 ["claimHandle"]
       15 LOADK                            R7 K5 ["X.Provide"]
       16 CALL                             R6 1 1
       17 GETTABLEKS                       R8 R0 K6 ["children"]
       19 JUMPIF                           R8 ; [+2]
       20 GETTABLEKS                       R8 R0 K7 ["Children"]
       22 LENGTH                           R9 R0
       23 LOADN                            R10 0
       24 JUMPIFNOTLT                      R10 R9 ; [+5]
       26 GETIMPORT                        R9 K9 [error]
       28 LOADK                            R10 K10 ["Blox: X.Provide takes its children as a function, not inline. Write X.Provide { ..., children = function() return X.Frame { ... } end }"]
       29 CALL                             R9 1 0
       30 JUMPIFNOTEQKNIL                  R8 ; [+3]
       32 LOADNIL                          R7
       33 JUMP                             ; [+20]
       34 FASTCALL1                        TYPE R8 ; [+3]
       35 MOVE                             R10 R8
       36 GETIMPORT                        R9 K12 [type]
       38 CALL                             R9 1 1
       39 JUMPIFEQKS                       R9 K13 ["function"] ; [+13]
       41 GETIMPORT                        R9 K9 [error]
       43 LOADK                            R10 K14 ["Blox: X.Provide children must be a function, got %*"]
       44 FASTCALL1                        TYPEOF R8 ; [+3]
       45 MOVE                             R13 R8
       46 GETIMPORT                        R12 K16 [typeof]
       48 CALL                             R12 1 1
       49 NAMECALL                         R10 R10 K17 ["format"]
       51 CALL                             R10 2 1
       52 CALL                             R9 1 0
       53 MOVE                             R7 R8
       54 GETUPVAL                         R8 2
       55 DUPTABLE                         R9 K23 [{"provider", "value", "childFn", "parent", "childOrder"}]
       56 GETTABLEKS                       R10 R0 K18 ["provider"]
       58 SETTABLEKS                       R10 R9 K18 ["provider"]
       60 GETTABLEKS                       R10 R0 K19 ["value"]
       62 SETTABLEKS                       R10 R9 K19 ["value"]
       64 JUMPIFNOT                        R7 ; [+6]
       65 NEWCLOSURE                       R10 P0
       66 CAPTURE                          UPVAL U3
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R5
       70 JUMP                             ; [+1]
       71 LOADNIL                          R10
       72 SETTABLEKS                       R10 R9 K20 ["childFn"]
       74 SETTABLEKS                       R1 R9 K21 ["parent"]
       76 SETTABLEKS                       R2 R9 K22 ["childOrder"]
       78 MOVE                             R10 R6
       79 MOVE                             R11 R4
       80 MOVE                             R12 R5
       81 CALL                             R8 4 0
       82 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["current"]
        3 GETUPVAL                         R7 0
        4 GETTABLEKS                       R7 R7 K1 ["childOwner"]
        6 CALL                             R7 0 1
        7 MOVE                             R3 R7
        8 GETTABLEKS                       R4 R6 K2 ["disposal"]
       10 GETTABLEKS                       R5 R6 K3 ["publish"]
       12 GETTABLEKS                       R7 R0 K4 ["children"]
       14 JUMPIF                           R7 ; [+2]
       15 GETTABLEKS                       R7 R0 K5 ["Children"]
       17 LENGTH                           R8 R0
       18 LOADN                            R9 0
       19 JUMPIFNOTLT                      R9 R8 ; [+5]
       21 GETIMPORT                        R8 K7 [error]
       23 LOADK                            R9 K8 ["Blox: X.Put takes its children as a function, not inline. Write X.Put { ..., children = function() return X.Frame { ... } end }"]
       24 CALL                             R8 1 0
       25 JUMPIFNOTEQKNIL                  R7 ; [+3]
       27 LOADNIL                          R6
       28 JUMP                             ; [+20]
       29 FASTCALL1                        TYPE R7 ; [+3]
       30 MOVE                             R9 R7
       31 GETIMPORT                        R8 K10 [type]
       33 CALL                             R8 1 1
       34 JUMPIFEQKS                       R8 K11 ["function"] ; [+13]
       36 GETIMPORT                        R8 K7 [error]
       38 LOADK                            R9 K12 ["Blox: X.Put children must be a function, got %*"]
       39 FASTCALL1                        TYPEOF R7 ; [+3]
       40 MOVE                             R12 R7
       41 GETIMPORT                        R11 K14 [typeof]
       43 CALL                             R11 1 1
       44 NAMECALL                         R9 R9 K15 ["format"]
       46 CALL                             R9 2 1
       47 CALL                             R8 1 0
       48 MOVE                             R6 R7
       49 GETUPVAL                         R7 1
       50 DUPTABLE                         R8 K22 [{"templateFn", "templateProps", "immediate", "childFn", "parent", "childOrder"}]
       51 GETTABLEKS                       R9 R0 K23 ["Template"]
       53 JUMPIF                           R9 ; [+2]
       54 GETTABLEKS                       R9 R0 K16 ["templateFn"]
       56 SETTABLEKS                       R9 R8 K16 ["templateFn"]
       58 GETTABLEKS                       R9 R0 K24 ["params"]
       60 JUMPIF                           R9 ; [+2]
       61 GETTABLEKS                       R9 R0 K17 ["templateProps"]
       63 SETTABLEKS                       R9 R8 K17 ["templateProps"]
       65 GETTABLEKS                       R9 R0 K18 ["immediate"]
       67 SETTABLEKS                       R9 R8 K18 ["immediate"]
       69 JUMPIFNOT                        R6 ; [+6]
       70 NEWCLOSURE                       R9 P0
       71 CAPTURE                          UPVAL U2
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R3
       74 CAPTURE                          VAL R5
       75 JUMP                             ; [+1]
       76 LOADNIL                          R9
       77 SETTABLEKS                       R9 R8 K19 ["childFn"]
       79 SETTABLEKS                       R1 R8 K20 ["parent"]
       81 SETTABLEKS                       R2 R8 K21 ["childOrder"]
       83 MOVE                             R9 R3
       84 MOVE                             R10 R4
       85 MOVE                             R11 R5
       86 CALL                             R7 4 0
       87 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["current"]
        3 GETUPVAL                         R7 0
        4 GETTABLEKS                       R7 R7 K1 ["childOwner"]
        6 CALL                             R7 0 1
        7 MOVE                             R3 R7
        8 GETTABLEKS                       R4 R6 K2 ["disposal"]
       10 GETTABLEKS                       R5 R6 K3 ["publish"]
       12 GETTABLEKS                       R7 R0 K4 ["children"]
       14 JUMPIF                           R7 ; [+2]
       15 GETTABLEKS                       R7 R0 K5 ["Children"]
       17 LENGTH                           R8 R0
       18 LOADN                            R9 0
       19 JUMPIFNOTLT                      R9 R8 ; [+5]
       21 GETIMPORT                        R8 K7 [error]
       23 LOADK                            R9 K8 ["Blox: X.Portal takes its children as a function, not inline. Write X.Portal { ..., children = function() return X.Frame { ... } end }"]
       24 CALL                             R8 1 0
       25 JUMPIFNOTEQKNIL                  R7 ; [+3]
       27 LOADNIL                          R6
       28 JUMP                             ; [+20]
       29 FASTCALL1                        TYPE R7 ; [+3]
       30 MOVE                             R9 R7
       31 GETIMPORT                        R8 K10 [type]
       33 CALL                             R8 1 1
       34 JUMPIFEQKS                       R8 K11 ["function"] ; [+13]
       36 GETIMPORT                        R8 K7 [error]
       38 LOADK                            R9 K12 ["Blox: X.Portal children must be a function, got %*"]
       39 FASTCALL1                        TYPEOF R7 ; [+3]
       40 MOVE                             R12 R7
       41 GETIMPORT                        R11 K14 [typeof]
       43 CALL                             R11 1 1
       44 NAMECALL                         R9 R9 K15 ["format"]
       46 CALL                             R9 2 1
       47 CALL                             R8 1 0
       48 MOVE                             R6 R7
       49 GETUPVAL                         R7 1
       50 DUPTABLE                         R8 K20 [{"target", "childFn", "parent", "childOrder"}]
       51 GETTABLEKS                       R9 R0 K16 ["target"]
       53 SETTABLEKS                       R9 R8 K16 ["target"]
       55 JUMPIFNOT                        R6 ; [+6]
       56 NEWCLOSURE                       R9 P0
       57 CAPTURE                          UPVAL U2
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R5
       61 JUMP                             ; [+1]
       62 LOADNIL                          R9
       63 SETTABLEKS                       R9 R8 K17 ["childFn"]
       65 SETTABLEKS                       R1 R8 K18 ["parent"]
       67 SETTABLEKS                       R2 R8 K19 ["childOrder"]
       69 MOVE                             R9 R3
       70 MOVE                             R10 R4
       71 MOVE                             R11 R5
       72 CALL                             R7 4 0
       73 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["imperative"]
       11 GETTABLEKS                       R2 R2 K6 ["runFor"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K5 ["imperative"]
       18 GETTABLEKS                       R3 R3 K7 ["runIf"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K5 ["imperative"]
       25 GETTABLEKS                       R4 R4 K8 ["runPortal"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K4 [require]
       30 GETTABLEKS                       R5 R0 K5 ["imperative"]
       32 GETTABLEKS                       R5 R5 K9 ["runProvide"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K4 [require]
       37 GETTABLEKS                       R6 R0 K5 ["imperative"]
       39 GETTABLEKS                       R6 R6 K10 ["runPut"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K4 [require]
       44 GETTABLEKS                       R7 R0 K5 ["imperative"]
       46 GETTABLEKS                       R7 R7 K11 ["runVirtualList"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K4 [require]
       51 GETTABLEKS                       R8 R0 K5 ["imperative"]
       53 GETTABLEKS                       R8 R8 K12 ["Scope"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K4 [require]
       58 GETIMPORT                        R9 K1 [script]
       60 GETTABLEKS                       R9 R9 K2 ["Parent"]
       62 GETTABLEKS                       R9 R9 K13 ["Env"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K4 [require]
       67 GETIMPORT                        R10 K1 [script]
       69 GETTABLEKS                       R10 R10 K2 ["Parent"]
       71 GETTABLEKS                       R10 R10 K14 ["handleApis"]
       73 CALL                             R9 1 1
       74 NEWTABLE                         R10 16 0
       76 DUPCLOSURE                       R11 K15 [PROTO_0]
       77 SETTABLEKS                       R11 R10 K16 ["For"]
       79 DUPCLOSURE                       R11 K17 [PROTO_1]
       80 SETTABLEKS                       R11 R10 K18 ["If"]
       82 DUPCLOSURE                       R11 K19 [PROTO_2]
       83 SETTABLEKS                       R11 R10 K20 ["VirtualList"]
       85 DUPCLOSURE                       R11 K21 [PROTO_3]
       86 SETTABLEKS                       R11 R10 K22 ["Provide"]
       88 DUPCLOSURE                       R11 K23 [PROTO_4]
       89 SETTABLEKS                       R11 R10 K24 ["Put"]
       91 DUPCLOSURE                       R11 K25 [PROTO_5]
       92 SETTABLEKS                       R11 R10 K26 ["Portal"]
       94 DUPCLOSURE                       R11 K27 [PROTO_6]
       95 DUPCLOSURE                       R12 K28 [PROTO_11]
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R8
       98 DUPCLOSURE                       R13 K29 [PROTO_13]
       99 CAPTURE                          VAL R12
      100 DUPCLOSURE                       R14 K30 [PROTO_14]
      101 DUPCLOSURE                       R15 K31 [PROTO_15]
      102 CAPTURE                          VAL R8
      103 DUPCLOSURE                       R16 K32 [PROTO_18]
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R12
      106 CAPTURE                          VAL R1
      107 SETTABLEKS                       R16 R10 K33 ["realizeFor"]
      109 DUPCLOSURE                       R16 K34 [PROTO_21]
      110 CAPTURE                          VAL R8
      111 CAPTURE                          VAL R12
      112 CAPTURE                          VAL R2
      113 SETTABLEKS                       R16 R10 K35 ["realizeIf"]
      115 DUPCLOSURE                       R16 K36 [PROTO_23]
      116 CAPTURE                          VAL R8
      117 CAPTURE                          VAL R12
      118 CAPTURE                          VAL R6
      119 SETTABLEKS                       R16 R10 K37 ["realizeVirtualList"]
      121 DUPCLOSURE                       R16 K38 [PROTO_24]
      122 CAPTURE                          VAL R8
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R4
      125 CAPTURE                          VAL R12
      126 SETTABLEKS                       R16 R10 K39 ["realizeProvide"]
      128 DUPCLOSURE                       R16 K40 [PROTO_25]
      129 CAPTURE                          VAL R8
      130 CAPTURE                          VAL R5
      131 CAPTURE                          VAL R12
      132 SETTABLEKS                       R16 R10 K41 ["realizePut"]
      134 DUPCLOSURE                       R16 K42 [PROTO_26]
      135 CAPTURE                          VAL R8
      136 CAPTURE                          VAL R3
      137 CAPTURE                          VAL R12
      138 SETTABLEKS                       R16 R10 K43 ["realizePortal"]
      140 RETURN                           R10 1
