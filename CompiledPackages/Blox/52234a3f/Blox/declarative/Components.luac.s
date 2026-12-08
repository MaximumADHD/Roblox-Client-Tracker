PROTO_0:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["drain"]
        6 CALL                             R1 0 0
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["attach"]
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 3
       12 GETUPVAL                         R4 4
       13 CALL                             R1 3 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K2 [debug.traceback]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 LOADN                            R3 2
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_3:
        0 MOVE                             R9 R2
        1 JUMPIFNOT                        R9 ; [+12]
        2 LOADB                            R9 0
        3 GETTABLEKS                       R10 R1 K0 ["needsHandle"]
        5 JUMPIFNOTEQKNIL                  R10 ; [+8]
        7 GETUPVAL                         R10 0
        8 GETTABLEKS                       R10 R10 K1 ["DECLARATIVE_TIERS"]
       10 JUMPIFEQKS                       R10 K2 ["auto"] ; [+2]
       12 LOADB                            R9 0 +1
       13 LOADB                            R9 1
       14 JUMPIF                           R2 ; [+5]
       15 JUMPIFEQKNIL                     R6 ; [+6]
       17 GETTABLEKS                       R11 R6 K3 ["lazy"]
       19 JUMPIFNOT                        R11 ; [+2]
       20 MOVE                             R10 R6
       21 JUMP                             ; [+1]
       22 LOADNIL                          R10
       23 JUMPIFNOT                        R2 ; [+2]
       24 LOADNIL                          R11
       25 JUMP                             ; [+5]
       26 GETUPVAL                         R11 1
       27 GETTABLEKS                       R11 R11 K4 ["current"]
       29 GETTABLEKS                       R11 R11 K5 ["boundary"]
       31 GETUPVAL                         R12 2
       32 LOADNIL                          R13
       33 SETUPVAL                         R13 2
       34 GETUPVAL                         R13 3
       35 GETTABLEKS                       R13 R13 K6 ["getContext"]
       37 CALL                             R13 0 2
       38 GETUPVAL                         R15 1
       39 GETTABLEKS                       R15 R15 K7 ["enter"]
       41 MOVE                             R16 R6
       42 MOVE                             R17 R10
       43 MOVE                             R18 R7
       44 MOVE                             R19 R8
       45 MOVE                             R20 R11
       46 CALL                             R15 5 6
       47 NEWCLOSURE                       R22 P0
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R3
       50 CAPTURE                          UPVAL U1
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R5
       53 DUPCLOSURE                       R23 K8 [PROTO_2]
       54 FASTPCALL                        xpcall 2 ; [+2]
       55 GETIMPORT                        R21 K10 [xpcall]
       57 CALL                             R21 2 2
       58 GETUPVAL                         R23 1
       59 GETTABLEKS                       R23 R23 K11 ["exit"]
       61 MOVE                             R24 R15
       62 MOVE                             R25 R16
       63 MOVE                             R26 R17
       64 MOVE                             R27 R18
       65 MOVE                             R28 R19
       66 MOVE                             R29 R20
       67 CALL                             R23 6 0
       68 GETUPVAL                         R23 3
       69 GETTABLEKS                       R23 R23 K12 ["restoreContext"]
       71 MOVE                             R24 R13
       72 MOVE                             R25 R14
       73 CALL                             R23 2 0
       74 JUMPIF                           R21 ; [+6]
       75 SETUPVAL                         R12 2
       76 GETIMPORT                        R23 K14 [error]
       78 MOVE                             R24 R22
       79 LOADN                            R25 0
       80 CALL                             R23 2 0
       81 GETUPVAL                         R23 2
       82 JUMPIFEQKNIL                     R23 ; [+11]
       84 LOADB                            R23 1
       85 SETTABLEKS                       R23 R1 K0 ["needsHandle"]
       87 GETUPVAL                         R23 4
       88 GETTABLEKS                       R23 R23 K15 ["flushDeferredEffects"]
       90 GETUPVAL                         R24 2
       91 MOVE                             R25 R8
       92 CALL                             R23 2 0
       93 JUMP                             ; [+9]
       94 JUMPIFNOT                        R9 ; [+8]
       95 GETTABLEKS                       R24 R6 K16 ["apiUses"]
       97 JUMPIFNOTEQKNIL                  R24 ; [+2]
       99 LOADB                            R23 0 +1
      100 LOADB                            R23 1
      101 SETTABLEKS                       R23 R1 K0 ["needsHandle"]
      103 SETUPVAL                         R12 2
      104 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R6 0
        1 GETUPVAL                         R7 1
        2 GETUPVAL                         R8 2
        3 LOADB                            R9 1
        4 MOVE                             R10 R0
        5 MOVE                             R11 R1
        6 MOVE                             R12 R2
        7 MOVE                             R13 R3
        8 MOVE                             R14 R4
        9 MOVE                             R15 R5
       10 CALL                             R6 9 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+11]
        4 NEWTABLE                         R1 0 0
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          REF R1
       10 SETTABLEKS                       R2 R1 K0 ["mountFn"]
       12 GETUPVAL                         R2 0
       13 SETTABLE                         R1 R2 R0
       14 CLOSEUPVALS                      R1
       15 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R7 0
        1 GETTABLE                         R6 R7 R0
        2 JUMPIFNOTEQKNIL                  R6 ; [+11]
        4 NEWTABLE                         R6 0 0
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          REF R6
       10 SETTABLEKS                       R7 R6 K0 ["mountFn"]
       12 GETUPVAL                         R7 0
       13 SETTABLE                         R6 R7 R0
       14 MOVE                             R5 R6
       15 CLOSEUPVALS                      R6
       16 GETUPVAL                         R6 2
       17 GETTABLEKS                       R6 R6 K1 ["current"]
       19 GETUPVAL                         R7 2
       20 GETTABLEKS                       R7 R7 K2 ["childOwner"]
       22 CALL                             R7 0 1
       23 GETTABLEKS                       R8 R6 K3 ["disposal"]
       25 GETTABLEKS                       R9 R6 K4 ["publish"]
       27 MOVE                             R10 R4
       28 JUMPIF                           R10 ; [+6]
       29 GETTABLEKS                       R11 R5 K5 ["needsHandle"]
       31 JUMPIFEQKB                       R11 TRUE ; [+2]
       33 LOADB                            R10 0 +1
       34 LOADB                            R10 1
       35 JUMPIFEQKNIL                     R7 ; [+27]
       37 GETTABLEKS                       R11 R7 K6 ["lazy"]
       39 JUMPIFNOT                        R11 ; [+23]
       40 JUMPIFNOT                        R10 ; [+22]
       41 GETUPVAL                         R12 3
       42 GETTABLE                         R11 R12 R0
       43 JUMPIFNOTEQKNIL                  R11 ; [+19]
       45 GETUPVAL                         R11 3
       46 LOADB                            R12 1
       47 SETTABLE                         R12 R11 R0
       48 JUMPIFNOT                        R4 ; [+2]
       49 LOADK                            R11 K7 ["it is scheduled"]
       50 JUMP                             ; [+1]
       51 LOADK                            R11 K8 ["it needs a handle"]
       52 GETUPVAL                         R12 4
       53 GETTABLEKS                       R12 R12 K9 ["warn"]
       55 LOADK                            R14 K10 ["Blox: a hydrating For cannot defer this child's effects because %*. "]
       56 MOVE                             R16 R11
       57 NAMECALL                         R14 R14 K11 ["format"]
       59 CALL                             R14 2 1
       60 LOADK                            R15 K12 ["They will subscribe at mount instead of on hydrate."]
       61 CONCAT                           R13 R14 R15
       62 CALL                             R12 1 0
       63 JUMPIFNOT                        R4 ; [+14]
       64 GETUPVAL                         R11 5
       65 GETTABLEKS                       R11 R11 K13 ["schedule"]
       67 GETTABLEKS                       R12 R5 K0 ["mountFn"]
       69 MOVE                             R13 R1
       70 MOVE                             R14 R2
       71 MOVE                             R15 R3
       72 MOVE                             R16 R7
       73 MOVE                             R17 R8
       74 MOVE                             R18 R9
       75 LOADB                            R19 1
       76 CALL                             R11 8 0
       77 RETURN                           R0 0
       78 GETTABLEKS                       R11 R5 K5 ["needsHandle"]
       80 JUMPIFNOTEQKB                    R11 FALSE ; [+18]
       82 GETUPVAL                         R11 4
       83 GETTABLEKS                       R11 R11 K14 ["DECLARATIVE_TIERS"]
       85 JUMPIFNOTEQKS                    R11 K15 ["auto"] ; [+13]
       87 GETUPVAL                         R11 1
       88 MOVE                             R12 R0
       89 MOVE                             R13 R5
       90 LOADB                            R14 0
       91 MOVE                             R15 R1
       92 MOVE                             R16 R2
       93 MOVE                             R17 R3
       94 MOVE                             R18 R7
       95 MOVE                             R19 R8
       96 MOVE                             R20 R9
       97 CALL                             R11 9 0
       98 RETURN                           R0 0
       99 GETUPVAL                         R11 5
      100 GETTABLEKS                       R11 R11 K16 ["mountImmediate"]
      102 GETTABLEKS                       R12 R5 K0 ["mountFn"]
      104 MOVE                             R13 R1
      105 MOVE                             R14 R2
      106 MOVE                             R15 R3
      107 MOVE                             R16 R7
      108 MOVE                             R17 R8
      109 MOVE                             R18 R9
      110 CALL                             R11 7 0
      111 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+11]
        4 NEWTABLE                         R2 0 0
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R0
        9 CAPTURE                          REF R2
       10 SETTABLEKS                       R3 R2 K0 ["mountFn"]
       12 GETUPVAL                         R3 0
       13 SETTABLE                         R2 R3 R0
       14 MOVE                             R1 R2
       15 CLOSEUPVALS                      R2
       16 GETTABLEKS                       R1 R1 K0 ["mountFn"]
       18 RETURN                           R1 1

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 DUPTABLE                         R2 K2 [{[1] = "k"}]
        3 FASTCALL2                        SETMETATABLE R1 R2 ; [+3]
        5 GETIMPORT                        R0 K4 [setmetatable]
        7 CALL                             R0 2 1
        8 SETUPVAL                         R0 0
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Debug"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K4 [require]
       14 GETTABLEKS                       R3 R0 K6 ["runtime"]
       16 GETTABLEKS                       R3 R3 K7 ["Api"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K4 [require]
       21 GETTABLEKS                       R4 R0 K8 ["imperative"]
       23 GETTABLEKS                       R4 R4 K9 ["Handle"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K4 [require]
       28 GETIMPORT                        R5 K1 [script]
       30 GETTABLEKS                       R5 R5 K2 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["Env"]
       34 CALL                             R4 1 1
       35 NEWTABLE                         R6 0 0
       37 DUPTABLE                         R7 K13 [{["__mode"] = "k"}]
       38 FASTCALL2                        SETMETATABLE R6 R7 ; [+3]
       40 GETIMPORT                        R5 K15 [setmetatable]
       42 CALL                             R5 2 1
       43 LOADNIL                          R6
       44 NEWTABLE                         R8 0 0
       46 DUPTABLE                         R9 K13 [{["__mode"] = "k"}]
       47 FASTCALL2                        SETMETATABLE R8 R9 ; [+3]
       49 GETIMPORT                        R7 K15 [setmetatable]
       51 CALL                             R7 2 1
       52 NEWTABLE                         R8 4 0
       54 NEWCLOSURE                       R9 P0
       55 CAPTURE                          REF R6
       56 SETTABLEKS                       R9 R8 K16 ["markMaterialised"]
       58 NEWCLOSURE                       R9 P1
       59 CAPTURE                          VAL R1
       60 CAPTURE                          VAL R4
       61 CAPTURE                          REF R6
       62 CAPTURE                          VAL R2
       63 CAPTURE                          VAL R3
       64 NEWCLOSURE                       R10 P2
       65 CAPTURE                          REF R5
       66 CAPTURE                          VAL R9
       67 NEWCLOSURE                       R11 P3
       68 CAPTURE                          REF R5
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R3
       74 SETTABLEKS                       R11 R8 K17 ["mount"]
       76 NEWCLOSURE                       R11 P4
       77 CAPTURE                          REF R5
       78 CAPTURE                          VAL R9
       79 SETTABLEKS                       R11 R8 K18 ["mountFnFor"]
       81 NEWCLOSURE                       R11 P5
       82 CAPTURE                          REF R5
       83 SETTABLEKS                       R11 R8 K19 ["resetTierCache"]
       85 CLOSEUPVALS                      R5
       86 RETURN                           R8 1
