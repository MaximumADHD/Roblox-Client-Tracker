PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 NAMECALL                         R2 R2 K0 ["JSONEncode"]
        4 CALL                             R2 2 -1
        5 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 NAMECALL                         R2 R2 K0 ["JSONDecode"]
        4 CALL                             R2 2 -1
        5 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["RequestAsync"]
        3 GETUPVAL                         R4 0
        4 GETUPVAL                         R5 1
        5 FASTPCALL                        pcall 3 ; [+2]
        6 GETIMPORT                        R2 K2 [pcall]
        8 CALL                             R2 3 2
        9 JUMPIF                           R2 ; [+19]
       10 GETIMPORT                        R4 K4 [error]
       12 LOADK                            R5 K5 ["%* %*: %*"]
       13 GETUPVAL                         R7 1
       14 GETTABLEKS                       R7 R7 K6 ["Method"]
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K7 ["Url"]
       19 FASTCALL1                        TOSTRING R3 ; [+3]
       20 MOVE                             R10 R3
       21 GETIMPORT                        R9 K9 [tostring]
       23 CALL                             R9 1 1
       24 NAMECALL                         R5 R5 K10 ["format"]
       26 CALL                             R5 4 1
       27 LOADN                            R6 0
       28 CALL                             R4 2 0
       29 FASTCALL1                        TYPE R3 ; [+3]
       30 MOVE                             R7 R3
       31 GETIMPORT                        R6 K12 [type]
       33 CALL                             R6 1 1
       34 JUMPIFEQKS                       R6 K13 ["string"] ; [+2]
       36 LOADB                            R5 0 +1
       37 LOADB                            R5 1
       38 FASTCALL2K                       ASSERT R5 K14 ; [+4]
       40 LOADK                            R6 K14 ["Unexpected response from HttpRbxApiService"]
       41 GETIMPORT                        R4 K16 [assert]
       43 CALL                             R4 2 0
       44 LOADN                            R4 200
       45 GETUPVAL                         R5 1
       46 GETTABLEKS                       R5 R5 K6 ["Method"]
       48 JUMPIFEQKS                       R5 K17 ["GET"] ; [+53]
       50 GETUPVAL                         R6 2
       51 GETTABLEKS                       R6 R6 K18 ["JSONDecode"]
       53 GETUPVAL                         R7 2
       54 MOVE                             R8 R3
       55 FASTPCALL                        pcall 3 ; [+2]
       56 GETIMPORT                        R5 K2 [pcall]
       58 CALL                             R5 3 2
       59 JUMPIFNOT                        R5 ; [+42]
       60 FASTCALL1                        TYPE R6 ; [+3]
       61 MOVE                             R8 R6
       62 GETIMPORT                        R7 K12 [type]
       64 CALL                             R7 1 1
       65 JUMPIFNOTEQKS                    R7 K19 ["table"] ; [+36]
       67 GETTABLEKS                       R8 R6 K20 ["writeErrors"]
       69 FASTCALL1                        TYPE R8 ; [+2]
       70 GETIMPORT                        R7 K12 [type]
       72 CALL                             R7 1 1
       73 JUMPIFNOTEQKS                    R7 K19 ["table"] ; [+8]
       75 GETIMPORT                        R7 K22 [next]
       77 GETTABLEKS                       R8 R6 K20 ["writeErrors"]
       79 CALL                             R7 1 1
       80 JUMPIFNOTEQKNIL                  R7 ; [+20]
       82 GETTABLEKS                       R7 R6 K23 ["ready"]
       84 JUMPIFNOTEQKB                    R7 FALSE ; [+17]
       86 GETTABLEKS                       R8 R6 K24 ["committed"]
       88 FASTCALL1                        TYPE R8 ; [+2]
       89 GETIMPORT                        R7 K12 [type]
       91 CALL                             R7 1 1
       92 JUMPIFNOTEQKS                    R7 K19 ["table"] ; [+9]
       94 GETIMPORT                        R7 K22 [next]
       96 GETTABLEKS                       R8 R6 K24 ["committed"]
       98 CALL                             R7 1 1
       99 JUMPIFEQKNIL                     R7 ; [+2]
      101 LOADN                            R4 207
      102 MOVE                             R5 R1
      103 LOADB                            R6 1
      104 DUPTABLE                         R7 K28 [{"StatusCode", "StatusMessage", "Body"}]
      105 SETTABLEKS                       R4 R7 K25 ["StatusCode"]
      107 JUMPIFNOTEQKN                    R4 K29 [207] ; [+3]
      109 LOADK                            R8 K30 ["Multi-Status"]
      110 JUMP                             ; [+1]
      111 LOADK                            R8 K31 ["OK"]
      112 SETTABLEKS                       R8 R7 K26 ["StatusMessage"]
      114 SETTABLEKS                       R3 R7 K27 ["Body"]
      116 CALL                             R5 2 0
      117 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R2 K2 [string.match]
        2 GETTABLEKS                       R3 R1 K3 ["Url"]
        4 LOADK                            R4 K4 ["^http://localhost[:/]"]
        5 CALL                             R2 2 1
        6 JUMPIF                           R2 ; [+7]
        7 GETIMPORT                        R2 K2 [string.match]
        9 GETTABLEKS                       R3 R1 K3 ["Url"]
       11 LOADK                            R4 K5 ["^http://127%.0%.0%.1[:/]"]
       12 CALL                             R2 2 1
       13 JUMPIFNOT                        R2 ; [+6]
       14 GETUPVAL                         R2 0
       15 MOVE                             R4 R1
       16 NAMECALL                         R2 R2 K6 ["RequestInternal"]
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1
       20 DUPTABLE                         R2 K8 [{"Start"}]
       21 NEWCLOSURE                       R3 P0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R1
       24 CAPTURE                          UPVAL U0
       25 SETTABLEKS                       R3 R2 K7 ["Start"]
       27 RETURN                           R2 1

PROTO_4:
        0 DUPTABLE                         R2 K3 [{"JSONEncode", "JSONDecode", "RequestInternal"}]
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 SETTABLEKS                       R3 R2 K0 ["JSONEncode"]
        5 NEWCLOSURE                       R3 P1
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R3 R2 K1 ["JSONDecode"]
        9 NEWCLOSURE                       R3 P2
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R1
       12 SETTABLEKS                       R3 R2 K2 ["RequestInternal"]
       14 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_4]
        2 RETURN                           R0 1
