PROTO_0:
        0 LOADK                            R1 K0 ["https://develop.roblox.com/v1/teamtest/places/%*/runninggames?includeSessionDetails=true&limit=100"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["getJsonAsync"]
        2 GETTABLEKS                       R3 R0 K1 ["resolveUrl"]
        4 LOADK                            R4 K2 ["https://develop.roblox.com/v1/teamtest/places/%*/runninggames?includeSessionDetails=true&limit=100"]
        5 MOVE                             R6 R1
        6 NAMECALL                         R4 R4 K3 ["format"]
        8 CALL                             R4 2 1
        9 CALL                             R3 1 -1
       10 CALL                             R2 -1 1
       11 FASTCALL1                        TYPE R2 ; [+3]
       12 MOVE                             R5 R2
       13 GETIMPORT                        R4 K5 [type]
       15 CALL                             R4 1 1
       16 JUMPIFNOTEQKS                    R4 K6 ["table"] ; [+4]
       18 GETTABLEKS                       R3 R2 K7 ["data"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R3
       22 FASTCALL1                        TYPE R3 ; [+3]
       23 MOVE                             R5 R3
       24 GETIMPORT                        R4 K5 [type]
       26 CALL                             R4 1 1
       27 JUMPIFEQKS                       R4 K6 ["table"] ; [+6]
       29 GETIMPORT                        R4 K9 [error]
       31 LOADK                            R5 K10 ["The running servers response has no data"]
       32 LOADN                            R6 0
       33 CALL                             R4 2 0
       34 NEWTABLE                         R4 0 0
       36 LOADB                            R5 0
       37 MOVE                             R6 R3
       38 LOADNIL                          R7
       39 LOADNIL                          R8
       40 FORGPREP                         R6
       41 FASTCALL1                        TYPE R10 ; [+3]
       42 MOVE                             R13 R10
       43 GETIMPORT                        R12 K5 [type]
       45 CALL                             R12 1 1
       46 JUMPIFNOTEQKS                    R12 K6 ["table"] ; [+15]
       48 GETTABLEKS                       R13 R10 K11 ["started"]
       50 FASTCALL1                        TYPE R13 ; [+2]
       51 GETIMPORT                        R12 K5 [type]
       53 CALL                             R12 1 1
       54 JUMPIFNOTEQKS                    R12 K12 ["string"] ; [+7]
       56 GETIMPORT                        R11 K15 [DateTime.fromIsoDate]
       58 GETTABLEKS                       R12 R10 K11 ["started"]
       60 CALL                             R11 1 1
       61 JUMP                             ; [+1]
       62 LOADNIL                          R11
       63 JUMPIFNOT                        R11 ; [+83]
       64 LOADB                            R5 1
       65 GETTABLEKS                       R13 R10 K16 ["id"]
       67 FASTCALL1                        TYPE R13 ; [+2]
       68 GETIMPORT                        R12 K5 [type]
       70 CALL                             R12 1 1
       71 JUMPIFNOTEQKS                    R12 K12 ["string"] ; [+75]
       73 GETTABLEKS                       R13 R10 K17 ["gameCode"]
       75 FASTCALL1                        TYPE R13 ; [+2]
       76 GETIMPORT                        R12 K5 [type]
       78 CALL                             R12 1 1
       79 JUMPIFNOTEQKS                    R12 K12 ["string"] ; [+67]
       81 NEWTABLE                         R12 0 0
       83 GETTABLEKS                       R14 R10 K18 ["playerIds"]
       85 FASTCALL1                        TYPE R14 ; [+2]
       86 GETIMPORT                        R13 K5 [type]
       88 CALL                             R13 1 1
       89 JUMPIFNOTEQKS                    R13 K6 ["table"] ; [+22]
       91 GETTABLEKS                       R13 R10 K18 ["playerIds"]
       93 LOADNIL                          R14
       94 LOADNIL                          R15
       95 FORGPREP                         R13
       96 FASTCALL1                        TYPE R17 ; [+3]
       97 MOVE                             R19 R17
       98 GETIMPORT                        R18 K5 [type]
      100 CALL                             R18 1 1
      101 JUMPIFNOTEQKS                    R18 K19 ["number"] ; [+8]
      103 FASTCALL2                        TABLE_INSERT R12 R17 ; [+5]
      105 MOVE                             R19 R12
      106 MOVE                             R20 R17
      107 GETIMPORT                        R18 K21 [table.insert]
      109 CALL                             R18 2 0
      110 FORGLOOP                         R13 2 ; [-15]
      112 DUPTABLE                         R15 K25 [{"gameId", "gameCode", "startedAt", "playerIds", "capacity"}]
      113 GETTABLEKS                       R16 R10 K16 ["id"]
      115 SETTABLEKS                       R16 R15 K22 ["gameId"]
      117 GETTABLEKS                       R16 R10 K17 ["gameCode"]
      119 SETTABLEKS                       R16 R15 K17 ["gameCode"]
      121 GETTABLEKS                       R16 R11 K26 ["UnixTimestamp"]
      123 SETTABLEKS                       R16 R15 K23 ["startedAt"]
      125 SETTABLEKS                       R12 R15 K18 ["playerIds"]
      127 GETTABLEKS                       R18 R10 K24 ["capacity"]
      129 FASTCALL1                        TYPE R18 ; [+2]
      130 GETIMPORT                        R17 K5 [type]
      132 CALL                             R17 1 1
      133 JUMPIFNOTEQKS                    R17 K19 ["number"] ; [+4]
      135 GETTABLEKS                       R16 R10 K24 ["capacity"]
      137 JUMP                             ; [+1]
      138 LOADNIL                          R16
      139 SETTABLEKS                       R16 R15 K24 ["capacity"]
      141 FASTCALL2                        TABLE_INSERT R4 R15 ; [+4]
      143 MOVE                             R14 R4
      144 GETIMPORT                        R13 K21 [table.insert]
      146 CALL                             R13 2 0
      147 FORGLOOP                         R6 2 ; [-107]
      149 JUMPIF                           R5 ; [+11]
      150 GETIMPORT                        R6 K28 [next]
      152 MOVE                             R7 R3
      153 CALL                             R6 1 1
      154 JUMPIFEQKNIL                     R6 ; [+6]
      156 GETIMPORT                        R6 K9 [error]
      158 LOADK                            R7 K29 ["The running servers came back without session details"]
      159 LOADN                            R8 0
      160 CALL                             R6 2 0
      161 RETURN                           R4 1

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
       15 DUPCLOSURE                       R4 K8 [PROTO_1]
       16 SETTABLEKS                       R4 R2 K9 ["fetchAsync"]
       18 RETURN                           R2 1
