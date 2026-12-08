PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["when"]
        5 CALL                             R1 2 1
        6 LOADB                            R2 1
        7 JUMPIFEQKNIL                     R1 ; [+2]
        9 MOVE                             R2 R1
       10 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["title"]
        5 CALL                             R1 2 1
        6 LOADB                            R2 0
        7 JUMPIFEQKNIL                     R1 ; [+5]
        9 JUMPIFNOTEQKS                    R1 K1 [""] ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["description"]
        5 CALL                             R1 2 1
        6 LOADB                            R2 0
        7 JUMPIFEQKNIL                     R1 ; [+5]
        9 JUMPIFNOTEQKS                    R1 K1 [""] ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 GETTABLEKS                       R5 R5 K1 ["title"]
        9 CALL                             R3 2 -1
       10 CALL                             R1 -1 -1
       11 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["resolve"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 GETUPVAL                         R5 3
        7 GETTABLEKS                       R5 R5 K1 ["description"]
        9 CALL                             R3 2 -1
       10 CALL                             R1 -1 -1
       11 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+2]
        4 LOADK                            R1 K0 ["col gap-medium size-full-0 auto-y padding-medium"]
        5 RETURN                           R1 1
        6 LOADK                            R1 K1 ["col gap-small size-full-0 auto-y"]
        7 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "Title", ["Text"], ["tag"] = "auto-y size-full-0 text-title-medium text-wrap text-align-x-left content-emphasis"}]
        5 GETUPVAL                         R6 2
        6 SETTABLEKS                       R6 R5 K2 ["Text"]
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 GETUPVAL                         R8 3
       11 MOVE                             R9 R2
       12 GETUPVAL                         R10 4
       13 LOADB                            R11 0
       14 CALL                             R3 8 0
       15 NEWCLOSURE                       R3 P0
       16 CAPTURE                          VAL R2
       17 LOADNIL                          R4
       18 RETURN                           R3 2

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_9:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "Description", ["Text"], ["tag"] = "auto-y size-full-0 text-body-small text-wrap text-align-x-left content-muted"}]
        5 GETUPVAL                         R6 2
        6 SETTABLEKS                       R6 R5 K2 ["Text"]
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 GETUPVAL                         R8 3
       11 MOVE                             R9 R2
       12 GETUPVAL                         R10 4
       13 LOADB                            R11 0
       14 CALL                             R3 8 0
       15 NEWCLOSURE                       R3 P0
       16 CAPTURE                          VAL R2
       17 LOADNIL                          R4
       18 RETURN                           R3 2

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["fieldsTag"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+9]
        7 GETUPVAL                         R2 2
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 JUMPIFNOT                        R2 ; [+2]
       11 LOADK                            R1 K1 ["col gap-medium size-full-0 auto-y"]
       12 RETURN                           R1 1
       13 GETUPVAL                         R1 3
       14 MOVE                             R2 R0
       15 CALL                             R1 1 1
       16 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_12:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R5 2
        5 MOVE                             R6 R0
        6 MOVE                             R7 R1
        7 GETUPVAL                         R8 3
        8 MOVE                             R9 R2
        9 GETUPVAL                         R10 4
       10 LOADB                            R11 0
       11 CALL                             R3 8 0
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          VAL R2
       14 LOADNIL                          R4
       15 RETURN                           R3 2

PROTO_13:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K6 [{[1], ["thenFn"], ["parent"], ["childOrder"], ["constant"] = True}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["when"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          VAL R2
       10 CAPTURE                          VAL R4
       11 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       13 SETTABLEKS                       R0 R6 K2 ["parent"]
       15 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       17 MOVE                             R7 R2
       18 MOVE                             R8 R3
       19 MOVE                             R9 R4
       20 CALL                             R5 4 0
       21 GETUPVAL                         R5 5
       22 DUPTABLE                         R6 K8 [{"children", "parent", "childOrder"}]
       23 GETUPVAL                         R7 6
       24 GETTABLEKS                       R7 R7 K7 ["children"]
       26 SETTABLEKS                       R7 R6 K7 ["children"]
       28 SETTABLEKS                       R0 R6 K2 ["parent"]
       30 ADDK                             R7 R1 K9 [1]
       31 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       33 MOVE                             R7 R2
       34 MOVE                             R8 R3
       35 MOVE                             R9 R4
       36 CALL                             R5 4 0
       37 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R5 0
        1 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
        2 GETUPVAL                         R7 1
        3 SETTABLEKS                       R7 R6 K0 ["when"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          VAL R2
       10 CAPTURE                          VAL R4
       11 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       13 SETTABLEKS                       R0 R6 K2 ["parent"]
       15 SETTABLEKS                       R1 R6 K3 ["childOrder"]
       17 MOVE                             R7 R2
       18 MOVE                             R8 R3
       19 MOVE                             R9 R4
       20 CALL                             R5 4 0
       21 GETUPVAL                         R5 0
       22 DUPTABLE                         R6 K4 [{"when", "thenFn", "parent", "childOrder"}]
       23 GETUPVAL                         R7 5
       24 SETTABLEKS                       R7 R6 K0 ["when"]
       26 NEWCLOSURE                       R7 P1
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          UPVAL U6
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R4
       32 SETTABLEKS                       R7 R6 K1 ["thenFn"]
       34 SETTABLEKS                       R0 R6 K2 ["parent"]
       36 ADDK                             R7 R1 K5 [1]
       37 SETTABLEKS                       R7 R6 K3 ["childOrder"]
       39 MOVE                             R7 R2
       40 MOVE                             R8 R3
       41 MOVE                             R9 R4
       42 CALL                             R5 4 0
       43 GETUPVAL                         R5 2
       44 GETUPVAL                         R6 7
       45 DUPTABLE                         R7 K10 [{["Name"] = "Fields", ["tag"], ["children"]}]
       46 GETUPVAL                         R8 8
       47 NEWCLOSURE                       R9 P2
       48 CAPTURE                          UPVAL U9
       49 CAPTURE                          UPVAL U10
       50 CAPTURE                          UPVAL U1
       51 CAPTURE                          UPVAL U11
       52 CALL                             R8 1 1
       53 SETTABLEKS                       R8 R7 K8 ["tag"]
       55 NEWCLOSURE                       R8 P3
       56 CAPTURE                          UPVAL U0
       57 CAPTURE                          UPVAL U12
       58 CAPTURE                          UPVAL U2
       59 CAPTURE                          UPVAL U13
       60 CAPTURE                          UPVAL U14
       61 CAPTURE                          UPVAL U15
       62 CAPTURE                          UPVAL U10
       63 SETTABLEKS                       R8 R7 K9 ["children"]
       65 MOVE                             R8 R0
       66 ADDK                             R9 R1 K11 [2]
       67 MOVE                             R10 R2
       68 MOVE                             R11 R3
       69 MOVE                             R12 R4
       70 LOADB                            R13 0
       71 CALL                             R5 8 0
       72 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_16:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K3 [{"Name", "tag", "children"}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K4 ["id"]
        8 SETTABLEKS                       R6 R5 K0 ["Name"]
       10 GETUPVAL                         R6 3
       11 SETTABLEKS                       R6 R5 K1 ["tag"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U6
       18 CAPTURE                          UPVAL U7
       19 CAPTURE                          UPVAL U8
       20 CAPTURE                          UPVAL U9
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U10
       23 CAPTURE                          UPVAL U11
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          UPVAL U12
       27 CAPTURE                          UPVAL U13
       28 CAPTURE                          UPVAL U14
       29 CAPTURE                          UPVAL U15
       30 SETTABLEKS                       R6 R5 K2 ["children"]
       32 MOVE                             R6 R0
       33 MOVE                             R7 R1
       34 GETUPVAL                         R8 16
       35 MOVE                             R9 R2
       36 GETUPVAL                         R10 17
       37 LOADB                            R11 0
       38 CALL                             R3 8 0
       39 NEWCLOSURE                       R3 P1
       40 CAPTURE                          VAL R2
       41 LOADNIL                          R4
       42 RETURN                           R3 2

PROTO_17:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["provide"]
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K1 ["Context"]
        6 CALL                             R6 1 1
        7 CALL                             R6 0 1
        8 GETTABLEKS                       R6 R6 K2 ["translate"]
       10 GETUPVAL                         R7 2
       11 NEWCLOSURE                       R8 P0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          VAL R0
       14 CALL                             R7 1 1
       15 GETUPVAL                         R8 2
       16 NEWCLOSURE                       R9 P1
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          VAL R0
       19 CALL                             R8 1 1
       20 GETUPVAL                         R9 2
       21 NEWCLOSURE                       R10 P2
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          VAL R0
       24 CALL                             R9 1 1
       25 GETUPVAL                         R10 2
       26 NEWCLOSURE                       R11 P3
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          VAL R6
       29 CAPTURE                          UPVAL U3
       30 CAPTURE                          VAL R0
       31 CALL                             R10 1 1
       32 GETUPVAL                         R11 2
       33 NEWCLOSURE                       R12 P4
       34 CAPTURE                          UPVAL U1
       35 CAPTURE                          VAL R6
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          VAL R0
       38 CALL                             R11 1 1
       39 GETTABLEKS                       R12 R0 K3 ["field"]
       41 JUMPIFNOTEQKNIL                  R12 ; [+18]
       43 GETIMPORT                        R13 K6 [table.clone]
       45 MOVE                             R14 R0
       46 CALL                             R13 1 1
       47 MOVE                             R12 R13
       48 LOADNIL                          R13
       49 SETTABLEKS                       R13 R12 K7 ["title"]
       51 LOADNIL                          R13
       52 SETTABLEKS                       R13 R12 K8 ["description"]
       54 LOADNIL                          R13
       55 SETTABLEKS                       R13 R12 K9 ["children"]
       57 LOADNIL                          R13
       58 SETTABLEKS                       R13 R12 K10 ["when"]
       60 LOADB                            R13 1
       61 GETTABLEKS                       R14 R0 K3 ["field"]
       63 JUMPIFNOTEQKNIL                  R14 ; [+7]
       65 GETTABLEKS                       R14 R0 K11 ["type"]
       67 JUMPIFNOTEQKNIL                  R14 ; [+2]
       69 LOADB                            R13 0 +1
       70 LOADB                            R13 1
       71 GETUPVAL                         R14 2
       72 NEWCLOSURE                       R15 P5
       73 CAPTURE                          VAL R8
       74 CALL                             R14 1 1
       75 GETUPVAL                         R15 4
       76 DUPTABLE                         R16 K15 [{"when", "thenFn", "parent", "childOrder"}]
       77 SETTABLEKS                       R7 R16 K10 ["when"]
       79 NEWCLOSURE                       R17 P6
       80 CAPTURE                          UPVAL U5
       81 CAPTURE                          UPVAL U6
       82 CAPTURE                          VAL R0
       83 CAPTURE                          VAL R14
       84 CAPTURE                          UPVAL U4
       85 CAPTURE                          VAL R8
       86 CAPTURE                          UPVAL U7
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R11
       90 CAPTURE                          UPVAL U2
       91 CAPTURE                          UPVAL U3
       92 CAPTURE                          VAL R13
       93 CAPTURE                          UPVAL U8
       94 CAPTURE                          REF R12
       95 CAPTURE                          UPVAL U9
       96 CAPTURE                          VAL R3
       97 CAPTURE                          VAL R5
       98 SETTABLEKS                       R17 R16 K12 ["thenFn"]
      100 SETTABLEKS                       R1 R16 K13 ["parent"]
      102 SETTABLEKS                       R2 R16 K14 ["childOrder"]
      104 MOVE                             R17 R3
      105 MOVE                             R18 R4
      106 MOVE                             R19 R5
      107 CALL                             R15 4 0
      108 CLOSEUPVALS                      R12
      109 RETURN                           R0 0

PROTO_18:
        0 DUPCLOSURE                       R0 K0 [PROTO_17]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 CAPTURE                          UPVAL U9
       11 GETUPVAL                         R1 10
       12 MOVE                             R2 R0
       13 DUPTABLE                         R3 K3 [{["tier"] = 2}]
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["BloxAdapter"]
        9 GETIMPORT                        R2 K6 [require]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R3 R2 K7 ["runtime"]
       15 GETTABLEKS                       R4 R3 K8 ["component"]
       17 GETTABLEKS                       R5 R3 K9 ["mountComponent"]
       19 GETTABLEKS                       R6 R3 K10 ["runIf"]
       21 GETTABLEKS                       R7 R3 K11 ["runPut"]
       23 GETTABLEKS                       R8 R2 K12 ["use"]
       25 GETTABLEKS                       R9 R2 K13 ["memo"]
       27 GETIMPORT                        R10 K6 [require]
       29 GETIMPORT                        R11 K1 [script]
       31 GETTABLEKS                       R11 R11 K14 ["Parent"]
       33 GETTABLEKS                       R11 R11 K15 ["Registry"]
       35 CALL                             R10 1 1
       36 GETTABLEKS                       R11 R10 K16 ["Text"]
       38 GETTABLEKS                       R12 R10 K17 ["View"]
       40 GETIMPORT                        R13 K6 [require]
       42 GETIMPORT                        R14 K1 [script]
       44 GETTABLEKS                       R14 R14 K14 ["Parent"]
       46 GETTABLEKS                       R14 R14 K18 ["FormField"]
       48 CALL                             R13 1 1
       49 GETIMPORT                        R14 K6 [require]
       51 GETTABLEKS                       R15 R0 K19 ["form"]
       53 GETTABLEKS                       R15 R15 K20 ["FormLocalization"]
       55 CALL                             R14 1 1
       56 DUPCLOSURE                       R16 K21 [PROTO_17]
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R14
       59 CAPTURE                          VAL R9
       60 CAPTURE                          VAL R8
       61 CAPTURE                          VAL R6
       62 CAPTURE                          VAL R5
       63 CAPTURE                          VAL R12
       64 CAPTURE                          VAL R11
       65 CAPTURE                          VAL R13
       66 CAPTURE                          VAL R7
       67 MOVE                             R17 R4
       68 MOVE                             R18 R16
       69 DUPTABLE                         R19 K24 [{["tier"] = 2}]
       70 CALL                             R17 2 1
       71 MOVE                             R15 R17
       72 RETURN                           R15 1
