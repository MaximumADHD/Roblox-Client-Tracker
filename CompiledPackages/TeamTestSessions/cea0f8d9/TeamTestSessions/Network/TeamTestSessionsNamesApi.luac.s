PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["resolveUrl"]
        2 LOADK                            R5 K1 ["https://apis.roblox.com/team-create-service/v1/places/%*/team-test-sessions/names"]
        3 MOVE                             R7 R1
        4 NAMECALL                         R5 R5 K2 ["format"]
        6 CALL                             R5 2 1
        7 CALL                             R4 1 1
        8 NEWTABLE                         R5 0 0
       10 LOADN                            R8 1
       11 LENGTH                           R6 R2
       12 LOADN                            R7 100
       13 FORNPREP                         R6
       14 GETIMPORT                        R9 K5 [table.move]
       16 MOVE                             R10 R2
       17 MOVE                             R11 R8
       18 ADDK                             R14 R8 K7 [100]
       19 SUBK                             R13 R14 K6 [1]
       20 LENGTH                           R14 R2
       21 FASTCALL2                        MATH_MIN R13 R14 ; [+3]
       23 GETIMPORT                        R12 K10 [math.min]
       25 CALL                             R12 2 1
       26 LOADN                            R13 1
       27 NEWTABLE                         R14 0 0
       29 CALL                             R9 5 1
       30 GETTABLEKS                       R11 R0 K11 ["postJsonAsync"]
       32 MOVE                             R12 R4
       33 DUPTABLE                         R13 K13 [{"sessionIds"}]
       34 SETTABLEKS                       R9 R13 K12 ["sessionIds"]
       36 FASTPCALL                        pcall 3 ; [+2]
       37 GETIMPORT                        R10 K15 [pcall]
       39 CALL                             R10 3 2
       40 JUMPIF                           R10 ; [+8]
       41 MOVE                             R12 R3
       42 FASTCALL1                        TOSTRING R11 ; [+3]
       43 MOVE                             R14 R11
       44 GETIMPORT                        R13 K17 [tostring]
       46 CALL                             R13 1 1
       47 CALL                             R12 1 0
       48 JUMP                             ; [+79]
       49 FASTCALL1                        TYPE R11 ; [+3]
       50 MOVE                             R14 R11
       51 GETIMPORT                        R13 K19 [type]
       53 CALL                             R13 1 1
       54 JUMPIFNOTEQKS                    R13 K3 ["table"] ; [+4]
       56 GETTABLEKS                       R12 R11 K20 ["names"]
       58 JUMP                             ; [+1]
       59 LOADNIL                          R12
       60 FASTCALL1                        TYPE R12 ; [+3]
       61 MOVE                             R14 R12
       62 GETIMPORT                        R13 K19 [type]
       64 CALL                             R13 1 1
       65 JUMPIFEQKS                       R13 K3 ["table"] ; [+5]
       67 MOVE                             R13 R3
       68 LOADK                            R14 K21 ["The names response has no names"]
       69 CALL                             R13 1 0
       70 JUMP                             ; [+57]
       71 MOVE                             R13 R12
       72 LOADNIL                          R14
       73 LOADNIL                          R15
       74 FORGPREP                         R13
       75 FASTCALL1                        TYPE R17 ; [+3]
       76 MOVE                             R19 R17
       77 GETIMPORT                        R18 K19 [type]
       79 CALL                             R18 1 1
       80 JUMPIFNOTEQKS                    R18 K3 ["table"] ; [+45]
       82 GETTABLEKS                       R19 R17 K22 ["sessionId"]
       84 FASTCALL1                        TYPE R19 ; [+2]
       85 GETIMPORT                        R18 K19 [type]
       87 CALL                             R18 1 1
       88 JUMPIFNOTEQKS                    R18 K23 ["string"] ; [+37]
       90 GETTABLEKS                       R18 R17 K22 ["sessionId"]
       92 DUPTABLE                         R19 K26 [{"name", "starterUserId"}]
       93 GETTABLEKS                       R22 R17 K24 ["name"]
       95 FASTCALL1                        TYPE R22 ; [+2]
       96 GETIMPORT                        R21 K19 [type]
       98 CALL                             R21 1 1
       99 JUMPIFNOTEQKS                    R21 K23 ["string"] ; [+8]
      101 GETTABLEKS                       R21 R17 K24 ["name"]
      103 JUMPIFEQKS                       R21 K27 [""] ; [+4]
      105 GETTABLEKS                       R20 R17 K24 ["name"]
      107 JUMP                             ; [+1]
      108 LOADNIL                          R20
      109 SETTABLEKS                       R20 R19 K24 ["name"]
      111 GETTABLEKS                       R22 R17 K25 ["starterUserId"]
      113 FASTCALL1                        TYPE R22 ; [+2]
      114 GETIMPORT                        R21 K19 [type]
      116 CALL                             R21 1 1
      117 JUMPIFNOTEQKS                    R21 K28 ["number"] ; [+4]
      119 GETTABLEKS                       R20 R17 K25 ["starterUserId"]
      121 JUMP                             ; [+1]
      122 LOADNIL                          R20
      123 SETTABLEKS                       R20 R19 K25 ["starterUserId"]
      125 SETTABLE                         R19 R5 R18
      126 FORGLOOP                         R13 2 ; [-52]
      128 FORNLOOP                         R6
      129 RETURN                           R5 1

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
