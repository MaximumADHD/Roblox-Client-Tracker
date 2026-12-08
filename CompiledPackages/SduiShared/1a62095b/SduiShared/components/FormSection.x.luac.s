PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{[1] = "Title", ["Text"], ["tag"] = "auto-y size-full-0 text-title-medium text-wrap text-align-x-left content-emphasis"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K2 ["Text"]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{[1] = "Description", ["Text"], ["tag"] = "auto-y size-full-0 text-body-small text-wrap text-align-x-left content-muted"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K2 ["Text"]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 3
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K0 ["id"]
        7 SETTABLEKS                       R6 R2 K1 ["Name"]
        9 GETUPVAL                         R6 3
       10 SETTABLEKS                       R6 R2 K2 ["tag"]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K3 ["If"]
       15 DUPTABLE                         R4 K6 [{"when", "Then"}]
       16 GETUPVAL                         R5 4
       17 SETTABLEKS                       R5 R4 K4 ["when"]
       19 NEWCLOSURE                       R5 P0
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          UPVAL U5
       22 CAPTURE                          UPVAL U6
       23 SETTABLEKS                       R5 R4 K5 ["Then"]
       25 CALL                             R3 1 1
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K3 ["If"]
       29 DUPTABLE                         R5 K6 [{"when", "Then"}]
       30 GETUPVAL                         R6 7
       31 SETTABLEKS                       R6 R5 K4 ["when"]
       33 NEWCLOSURE                       R6 P1
       34 CAPTURE                          UPVAL U0
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          UPVAL U8
       37 SETTABLEKS                       R6 R5 K5 ["Then"]
       39 CALL                             R4 1 1
       40 GETUPVAL                         R5 1
       41 NEWTABLE                         R6 2 2
       43 LOADK                            R9 K7 ["Fields"]
       44 SETTABLEKS                       R9 R6 K1 ["Name"]
       46 GETUPVAL                         R9 2
       47 GETTABLEKS                       R9 R9 K8 ["fieldsTag"]
       49 JUMPIF                           R9 ; [+5]
       50 GETUPVAL                         R10 4
       51 JUMPIFNOT                        R10 ; [+2]
       52 LOADK                            R9 K9 ["col gap-medium size-full-0 auto-y"]
       53 JUMP                             ; [+1]
       54 GETUPVAL                         R9 3
       55 SETTABLEKS                       R9 R6 K2 ["tag"]
       57 GETUPVAL                         R7 0
       58 GETTABLEKS                       R7 R7 K3 ["If"]
       60 DUPTABLE                         R8 K6 [{"when", "Then"}]
       61 GETUPVAL                         R9 9
       62 SETTABLEKS                       R9 R8 K4 ["when"]
       64 NEWCLOSURE                       R9 P2
       65 CAPTURE                          UPVAL U0
       66 CAPTURE                          UPVAL U10
       67 CAPTURE                          UPVAL U11
       68 SETTABLEKS                       R9 R8 K5 ["Then"]
       70 CALL                             R7 1 1
       71 GETUPVAL                         R8 0
       72 GETTABLEKS                       R8 R8 K10 ["Put"]
       74 DUPTABLE                         R9 K12 [{"children"}]
       75 GETUPVAL                         R10 2
       76 GETTABLEKS                       R10 R10 K11 ["children"]
       78 SETTABLEKS                       R10 R9 K11 ["children"]
       80 CALL                             R8 1 -1
       81 SETLIST                          R6 R7 -1 [1]
       83 CALL                             R5 1 -1
       84 SETLIST                          R2 R3 -1 [1]
       86 CALL                             R1 1 -1
       87 CALL                             R0 -1 -1
       88 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 CALL                             R1 0 1
        8 GETTABLEKS                       R1 R1 K2 ["translate"]
       10 GETUPVAL                         R2 2
       11 LOADB                            R3 1
       12 GETTABLEKS                       R4 R0 K3 ["when"]
       14 JUMPIFEQKNIL                     R4 ; [+3]
       16 GETTABLEKS                       R3 R0 K3 ["when"]
       18 CALL                             R2 1 1
       19 GETUPVAL                         R3 2
       20 LOADB                            R4 0
       21 GETTABLEKS                       R5 R0 K4 ["title"]
       23 JUMPIFEQKNIL                     R5 ; [+7]
       25 GETTABLEKS                       R5 R0 K4 ["title"]
       27 JUMPIFNOTEQKS                    R5 K5 [""] ; [+2]
       29 LOADB                            R4 0 +1
       30 LOADB                            R4 1
       31 CALL                             R3 1 1
       32 GETUPVAL                         R4 2
       33 LOADB                            R5 0
       34 GETTABLEKS                       R6 R0 K6 ["description"]
       36 JUMPIFEQKNIL                     R6 ; [+7]
       38 GETTABLEKS                       R6 R0 K6 ["description"]
       40 JUMPIFNOTEQKS                    R6 K5 [""] ; [+2]
       42 LOADB                            R5 0 +1
       43 LOADB                            R5 1
       44 CALL                             R4 1 1
       45 GETUPVAL                         R5 2
       46 GETUPVAL                         R6 1
       47 GETTABLEKS                       R6 R6 K7 ["resolve"]
       49 MOVE                             R7 R1
       50 GETTABLEKS                       R8 R0 K4 ["title"]
       52 CALL                             R6 2 -1
       53 CALL                             R5 -1 1
       54 GETUPVAL                         R6 2
       55 GETUPVAL                         R7 1
       56 GETTABLEKS                       R7 R7 K7 ["resolve"]
       58 MOVE                             R8 R1
       59 GETTABLEKS                       R9 R0 K6 ["description"]
       61 CALL                             R7 2 -1
       62 CALL                             R6 -1 1
       63 GETTABLEKS                       R7 R0 K8 ["field"]
       65 JUMPIFNOTEQKNIL                  R7 ; [+18]
       67 GETIMPORT                        R8 K11 [table.clone]
       69 MOVE                             R9 R0
       70 CALL                             R8 1 1
       71 MOVE                             R7 R8
       72 LOADNIL                          R8
       73 SETTABLEKS                       R8 R7 K4 ["title"]
       75 LOADNIL                          R8
       76 SETTABLEKS                       R8 R7 K6 ["description"]
       78 LOADNIL                          R8
       79 SETTABLEKS                       R8 R7 K12 ["children"]
       81 LOADNIL                          R8
       82 SETTABLEKS                       R8 R7 K3 ["when"]
       84 GETUPVAL                         R8 2
       85 LOADB                            R9 1
       86 GETTABLEKS                       R10 R0 K8 ["field"]
       88 JUMPIFNOTEQKNIL                  R10 ; [+7]
       90 GETTABLEKS                       R10 R0 K13 ["type"]
       92 JUMPIFNOTEQKNIL                  R10 ; [+2]
       94 LOADB                            R9 0 +1
       95 LOADB                            R9 1
       96 CALL                             R8 1 1
       97 GETUPVAL                         R9 2
       98 JUMPIFNOT                        R3 ; [+2]
       99 LOADK                            R10 K14 ["col gap-medium size-full-0 auto-y padding-medium"]
      100 JUMP                             ; [+1]
      101 LOADK                            R10 K15 ["col gap-small size-full-0 auto-y"]
      102 CALL                             R9 1 1
      103 GETUPVAL                         R10 2
      104 GETTABLEKS                       R10 R10 K16 ["If"]
      106 DUPTABLE                         R11 K18 [{"when", "Then"}]
      107 SETTABLEKS                       R2 R11 K3 ["when"]
      109 NEWCLOSURE                       R12 P0
      110 CAPTURE                          UPVAL U2
      111 CAPTURE                          UPVAL U3
      112 CAPTURE                          VAL R0
      113 CAPTURE                          VAL R9
      114 CAPTURE                          VAL R3
      115 CAPTURE                          UPVAL U4
      116 CAPTURE                          VAL R5
      117 CAPTURE                          VAL R4
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R8
      120 CAPTURE                          UPVAL U5
      121 CAPTURE                          REF R7
      122 SETTABLEKS                       R12 R11 K17 ["Then"]
      124 CALL                             R10 1 -1
      125 CLOSEUPVALS                      R7
      126 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETIMPORT                        R3 K5 [require]
       16 GETIMPORT                        R4 K1 [script]
       18 GETTABLEKS                       R4 R4 K8 ["Parent"]
       20 GETTABLEKS                       R4 R4 K9 ["Registry"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K10 ["Text"]
       25 GETTABLEKS                       R5 R3 K11 ["View"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETIMPORT                        R7 K1 [script]
       31 GETTABLEKS                       R7 R7 K8 ["Parent"]
       33 GETTABLEKS                       R7 R7 K12 ["FormField"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K13 ["form"]
       40 GETTABLEKS                       R8 R8 K14 ["FormLocalization"]
       42 CALL                             R7 1 1
       43 DUPCLOSURE                       R8 K15 [PROTO_4]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R7
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R6
       50 RETURN                           R8 1
