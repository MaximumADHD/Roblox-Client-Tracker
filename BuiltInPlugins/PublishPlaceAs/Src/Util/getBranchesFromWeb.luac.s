PROTO_0:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["HttpRbxApiService"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 MOVE                             R3 R0
        7 NAMECALL                         R1 R1 K4 ["GetAsyncFullUrl"]
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_1:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R2 K0 ["baseUrl"]
        6 JUMPIF                           R3 ; [+8]
        7 GETIMPORT                        R3 K2 [game]
        9 LOADK                            R5 K3 ["ContentProvider"]
       10 NAMECALL                         R3 R3 K4 ["GetService"]
       12 CALL                             R3 2 1
       13 GETTABLEKS                       R3 R3 K5 ["BaseUrl"]
       15 GETIMPORT                        R4 K8 [string.match]
       17 MOVE                             R5 R3
       18 LOADK                            R6 K9 ["^https?://[^./]+%.([^/]+)"]
       19 CALL                             R4 2 1
       20 JUMPIF                           R4 ; [+9]
       21 GETIMPORT                        R5 K11 [error]
       23 LOADK                            R6 K12 ["Can't find the API domain in ContentProvider.BaseUrl \"%*\""]
       24 MOVE                             R8 R3
       25 NAMECALL                         R6 R6 K13 ["format"]
       27 CALL                             R6 2 1
       28 LOADN                            R7 0
       29 CALL                             R5 2 0
       30 GETIMPORT                        R5 K14 [string.format]
       32 LOADK                            R6 K15 ["https://apis.%s/creation-storage-api/v1/branches/%d"]
       33 MOVE                             R7 R4
       34 MOVE                             R8 R0
       35 CALL                             R5 3 1
       36 GETTABLEKS                       R6 R2 K16 ["httpGetAsync"]
       38 JUMPIF                           R6 ; [+1]
       39 GETUPVAL                         R6 0
       40 MOVE                             R7 R5
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K2 [game]
       44 LOADK                            R9 K17 ["HttpService"]
       45 NAMECALL                         R7 R7 K4 ["GetService"]
       47 CALL                             R7 2 1
       48 GETTABLEKS                       R9 R7 K18 ["JSONDecode"]
       50 MOVE                             R10 R7
       51 MOVE                             R11 R6
       52 FASTPCALL                        pcall 3 ; [+2]
       53 GETIMPORT                        R8 K20 [pcall]
       55 CALL                             R8 3 2
       56 JUMPIFNOT                        R8 ; [+7]
       57 FASTCALL1                        TYPE R9 ; [+3]
       58 MOVE                             R11 R9
       59 GETIMPORT                        R10 K22 [type]
       61 CALL                             R10 1 1
       62 JUMPIFEQKS                       R10 K23 ["table"] ; [+10]
       64 GETIMPORT                        R10 K11 [error]
       66 LOADK                            R11 K24 ["Unexpected branches response for place %*"]
       67 MOVE                             R13 R0
       68 NAMECALL                         R11 R11 K13 ["format"]
       70 CALL                             R11 2 1
       71 LOADN                            R12 0
       72 CALL                             R10 2 0
       73 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 1
