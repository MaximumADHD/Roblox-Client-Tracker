PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+14]
        7 GETTABLEKS                       R4 R0 K3 ["catalogs"]
        9 FASTCALL1                        TYPE R4 ; [+2]
       10 GETIMPORT                        R3 K1 [type]
       12 CALL                             R3 1 1
       13 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+6]
       15 GETTABLEKS                       R2 R0 K3 ["catalogs"]
       17 GETTABLEKS                       R2 R2 K4 ["media"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 FASTCALL1                        TYPE R2 ; [+3]
       22 MOVE                             R4 R2
       23 GETIMPORT                        R3 K1 [type]
       25 CALL                             R3 1 1
       26 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+16]
       28 GETTABLEKS                       R4 R2 K5 ["thumbnail"]
       30 FASTCALL1                        TYPE R4 ; [+2]
       31 GETIMPORT                        R3 K1 [type]
       33 CALL                             R3 1 1
       34 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+8]
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R4 R2 K5 ["thumbnail"]
       39 MOVE                             R5 R1
       40 CALL                             R3 2 1
       41 SETTABLEKS                       R3 R2 K5 ["thumbnail"]
       43 RETURN                           R0 0

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        7 RETURN                           R0 1
        8 FASTCALL1                        TYPE R0 ; [+3]
        9 MOVE                             R4 R0
       10 GETIMPORT                        R3 K1 [type]
       12 CALL                             R3 1 1
       13 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+14]
       15 GETTABLEKS                       R4 R0 K3 ["catalogs"]
       17 FASTCALL1                        TYPE R4 ; [+2]
       18 GETIMPORT                        R3 K1 [type]
       20 CALL                             R3 1 1
       21 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+6]
       23 GETTABLEKS                       R2 R0 K3 ["catalogs"]
       25 GETTABLEKS                       R2 R2 K4 ["media"]
       27 JUMP                             ; [+1]
       28 LOADNIL                          R2
       29 FASTCALL1                        TYPE R2 ; [+3]
       30 MOVE                             R4 R2
       31 GETIMPORT                        R3 K1 [type]
       33 CALL                             R3 1 1
       34 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+16]
       36 GETTABLEKS                       R4 R2 K5 ["thumbnail"]
       38 FASTCALL1                        TYPE R4 ; [+2]
       39 GETIMPORT                        R3 K1 [type]
       41 CALL                             R3 1 1
       42 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+8]
       44 GETUPVAL                         R3 0
       45 GETTABLEKS                       R4 R2 K5 ["thumbnail"]
       47 MOVE                             R5 R1
       48 CALL                             R3 2 1
       49 SETTABLEKS                       R3 R2 K5 ["thumbnail"]
       51 GETTABLEKS                       R2 R0 K7 ["pageEntries"]
       53 JUMPIF                           R2 ; [+2]
       54 NEWTABLE                         R2 0 0
       56 LOADNIL                          R3
       57 LOADNIL                          R4
       58 FORGPREP                         R2
       59 GETTABLEKS                       R8 R6 K8 ["inputData"]
       61 FASTCALL1                        TYPE R8 ; [+2]
       62 GETIMPORT                        R7 K1 [type]
       64 CALL                             R7 1 1
       65 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+48]
       67 GETTABLEKS                       R7 R6 K8 ["inputData"]
       69 GETTABLEKS                       R7 R7 K9 ["sandboxContent"]
       71 FASTCALL1                        TYPE R7 ; [+3]
       72 MOVE                             R10 R7
       73 GETIMPORT                        R9 K1 [type]
       75 CALL                             R9 1 1
       76 JUMPIFNOTEQKS                    R9 K2 ["table"] ; [+14]
       78 GETTABLEKS                       R10 R7 K3 ["catalogs"]
       80 FASTCALL1                        TYPE R10 ; [+2]
       81 GETIMPORT                        R9 K1 [type]
       83 CALL                             R9 1 1
       84 JUMPIFNOTEQKS                    R9 K2 ["table"] ; [+6]
       86 GETTABLEKS                       R8 R7 K3 ["catalogs"]
       88 GETTABLEKS                       R8 R8 K4 ["media"]
       90 JUMP                             ; [+1]
       91 LOADNIL                          R8
       92 FASTCALL1                        TYPE R8 ; [+3]
       93 MOVE                             R10 R8
       94 GETIMPORT                        R9 K1 [type]
       96 CALL                             R9 1 1
       97 JUMPIFNOTEQKS                    R9 K2 ["table"] ; [+16]
       99 GETTABLEKS                       R10 R8 K5 ["thumbnail"]
      101 FASTCALL1                        TYPE R10 ; [+2]
      102 GETIMPORT                        R9 K1 [type]
      104 CALL                             R9 1 1
      105 JUMPIFNOTEQKS                    R9 K6 ["string"] ; [+8]
      107 GETUPVAL                         R9 0
      108 GETTABLEKS                       R10 R8 K5 ["thumbnail"]
      110 MOVE                             R11 R1
      111 CALL                             R9 2 1
      112 SETTABLEKS                       R9 R8 K5 ["thumbnail"]
      114 FORGLOOP                         R2 2 ; [-56]
      116 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["fetch"]
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 CALL                             R3 2 1
        7 MOVE                             R4 R0
        8 CALL                             R2 2 1
        9 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["save"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 MOVE                             R6 R2
        6 CALL                             R3 3 1
        7 GETTABLEKS                       R6 R1 K1 ["diff"]
        9 FASTCALL1                        TYPE R6 ; [+2]
       10 GETIMPORT                        R5 K3 [type]
       12 CALL                             R5 1 1
       13 JUMPIFNOTEQKS                    R5 K4 ["table"] ; [+6]
       15 GETTABLEKS                       R4 R1 K1 ["diff"]
       17 GETTABLEKS                       R4 R4 K5 ["config"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R4
       21 GETTABLEKS                       R5 R3 K6 ["committedGroups"]
       23 JUMPIF                           R5 ; [+2]
       24 GETTABLEKS                       R5 R3 K7 ["committed"]
       26 JUMPIFEQKNIL                     R5 ; [+11]
       28 GETIMPORT                        R7 K9 [table.find]
       30 MOVE                             R8 R5
       31 LOADK                            R9 K5 ["config"]
       32 CALL                             R7 2 1
       33 JUMPIFNOTEQKNIL                  R7 ; [+2]
       35 LOADB                            R6 0 +1
       36 LOADB                            R6 1
       37 JUMP                             ; [+15]
       38 LOADB                            R6 0
       39 GETTABLEKS                       R7 R3 K10 ["status"]
       41 JUMPIFNOTEQKN                    R7 K11 [200] ; [+11]
       43 GETTABLEKS                       R8 R3 K12 ["writeErrors"]
       45 JUMPIF                           R8 ; [+2]
       46 NEWTABLE                         R8 0 0
       48 LENGTH                           R7 R8
       49 JUMPIFEQKN                       R7 K13 [0] ; [+2]
       51 LOADB                            R6 0 +1
       52 LOADB                            R6 1
       53 FASTCALL1                        TYPE R4 ; [+3]
       54 MOVE                             R8 R4
       55 GETIMPORT                        R7 K3 [type]
       57 CALL                             R7 1 1
       58 JUMPIFNOTEQKS                    R7 K4 ["table"] ; [+56]
       60 GETTABLEKS                       R8 R4 K14 ["name"]
       62 FASTCALL1                        TYPE R8 ; [+2]
       63 GETIMPORT                        R7 K3 [type]
       65 CALL                             R7 1 1
       66 JUMPIFNOTEQKS                    R7 K15 ["string"] ; [+48]
       68 JUMPIFNOT                        R6 ; [+46]
       69 GETTABLEKS                       R7 R3 K16 ["refreshedData"]
       71 FASTCALL1                        TYPE R7 ; [+3]
       72 MOVE                             R10 R7
       73 GETIMPORT                        R9 K3 [type]
       75 CALL                             R9 1 1
       76 JUMPIFNOTEQKS                    R9 K4 ["table"] ; [+14]
       78 GETTABLEKS                       R10 R7 K17 ["saved"]
       80 FASTCALL1                        TYPE R10 ; [+2]
       81 GETIMPORT                        R9 K3 [type]
       83 CALL                             R9 1 1
       84 JUMPIFNOTEQKS                    R9 K4 ["table"] ; [+6]
       86 GETTABLEKS                       R8 R7 K17 ["saved"]
       88 GETTABLEKS                       R8 R8 K5 ["config"]
       90 JUMP                             ; [+1]
       91 LOADNIL                          R8
       92 FASTCALL1                        TYPE R8 ; [+3]
       93 MOVE                             R11 R8
       94 GETIMPORT                        R10 K3 [type]
       96 CALL                             R10 1 1
       97 JUMPIFNOTEQKS                    R10 K4 ["table"] ; [+12]
       99 GETTABLEKS                       R11 R8 K14 ["name"]
      101 FASTCALL1                        TYPE R11 ; [+2]
      102 GETIMPORT                        R10 K3 [type]
      104 CALL                             R10 1 1
      105 JUMPIFNOTEQKS                    R10 K15 ["string"] ; [+4]
      107 GETTABLEKS                       R9 R8 K14 ["name"]
      109 JUMP                             ; [+2]
      110 GETTABLEKS                       R9 R4 K14 ["name"]
      112 GETUPVAL                         R10 1
      113 MOVE                             R11 R9
      114 CALL                             R10 1 0
      115 GETUPVAL                         R7 2
      116 GETTABLEKS                       R8 R3 K16 ["refreshedData"]
      118 MOVE                             R9 R0
      119 CALL                             R7 2 0
      120 RETURN                           R3 1

PROTO_4:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R1
        2 NEWCLOSURE                       R4 P1
        3 CAPTURE                          VAL R1
        4 DUPTABLE                         R5 K2 [{"fetch", "save"}]
        5 NEWCLOSURE                       R6 P2
        6 CAPTURE                          VAL R4
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R6 R5 K0 ["fetch"]
       10 NEWCLOSURE                       R6 P3
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R2
       13 CAPTURE                          VAL R4
       14 SETTABLEKS                       R6 R5 K1 ["save"]
       16 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_4]
        2 RETURN                           R0 1
