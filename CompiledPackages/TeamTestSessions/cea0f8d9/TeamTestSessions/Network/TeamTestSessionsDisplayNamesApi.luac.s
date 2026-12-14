PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["resolveUrl"]
        2 LOADK                            R4 K1 ["https://users.roblox.com/v1/users"]
        3 CALL                             R3 1 1
        4 NEWTABLE                         R4 0 0
        6 LOADN                            R7 1
        7 LENGTH                           R5 R1
        8 LOADN                            R6 100
        9 FORNPREP                         R5
       10 GETIMPORT                        R8 K4 [table.move]
       12 MOVE                             R9 R1
       13 MOVE                             R10 R7
       14 ADDK                             R13 R7 K6 [100]
       15 SUBK                             R12 R13 K5 [1]
       16 LENGTH                           R13 R1
       17 FASTCALL2                        MATH_MIN R12 R13 ; [+3]
       19 GETIMPORT                        R11 K9 [math.min]
       21 CALL                             R11 2 1
       22 LOADN                            R12 1
       23 NEWTABLE                         R13 0 0
       25 CALL                             R8 5 1
       26 GETTABLEKS                       R10 R0 K10 ["postJsonAsync"]
       28 MOVE                             R11 R3
       29 DUPTABLE                         R12 K14 [{["userIds"], ["excludeBannedUsers"] = True}]
       30 SETTABLEKS                       R8 R12 K11 ["userIds"]
       32 FASTPCALL                        pcall 3 ; [+2]
       33 GETIMPORT                        R9 K16 [pcall]
       35 CALL                             R9 3 2
       36 JUMPIF                           R9 ; [+8]
       37 MOVE                             R11 R2
       38 FASTCALL1                        TOSTRING R10 ; [+3]
       39 MOVE                             R13 R10
       40 GETIMPORT                        R12 K18 [tostring]
       42 CALL                             R12 1 1
       43 CALL                             R11 1 0
       44 JUMP                             ; [+56]
       45 FASTCALL1                        TYPE R10 ; [+3]
       46 MOVE                             R13 R10
       47 GETIMPORT                        R12 K20 [type]
       49 CALL                             R12 1 1
       50 JUMPIFNOTEQKS                    R12 K2 ["table"] ; [+4]
       52 GETTABLEKS                       R11 R10 K21 ["data"]
       54 JUMP                             ; [+1]
       55 LOADNIL                          R11
       56 FASTCALL1                        TYPE R11 ; [+3]
       57 MOVE                             R13 R11
       58 GETIMPORT                        R12 K20 [type]
       60 CALL                             R12 1 1
       61 JUMPIFEQKS                       R12 K2 ["table"] ; [+5]
       63 MOVE                             R12 R2
       64 LOADK                            R13 K22 ["The users response has no data"]
       65 CALL                             R12 1 0
       66 JUMP                             ; [+34]
       67 MOVE                             R12 R11
       68 LOADNIL                          R13
       69 LOADNIL                          R14
       70 FORGPREP                         R12
       71 FASTCALL1                        TYPE R16 ; [+3]
       72 MOVE                             R18 R16
       73 GETIMPORT                        R17 K20 [type]
       75 CALL                             R17 1 1
       76 JUMPIFNOTEQKS                    R17 K2 ["table"] ; [+22]
       78 GETTABLEKS                       R18 R16 K23 ["id"]
       80 FASTCALL1                        TYPE R18 ; [+2]
       81 GETIMPORT                        R17 K20 [type]
       83 CALL                             R17 1 1
       84 JUMPIFNOTEQKS                    R17 K24 ["number"] ; [+14]
       86 GETTABLEKS                       R18 R16 K25 ["displayName"]
       88 FASTCALL1                        TYPE R18 ; [+2]
       89 GETIMPORT                        R17 K20 [type]
       91 CALL                             R17 1 1
       92 JUMPIFNOTEQKS                    R17 K26 ["string"] ; [+6]
       94 GETTABLEKS                       R17 R16 K23 ["id"]
       96 GETTABLEKS                       R18 R16 K25 ["displayName"]
       98 SETTABLE                         R18 R4 R17
       99 FORGLOOP                         R12 2 ; [-29]
      101 FORNLOOP                         R5
      102 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TeamTestSessions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["TeamTestSessionsTypes"]
       11 CALL                             R1 1 1
       12 NEWTABLE                         R2 1 0
       14 DUPCLOSURE                       R3 K7 [PROTO_0]
       15 SETTABLEKS                       R3 R2 K8 ["fetchAsync"]
       17 RETURN                           R2 1
