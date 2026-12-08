PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
        7 RETURN                           R1 1
        8 GETTABLEKS                       R2 R0 K3 ["responseBody"]
       10 FASTCALL1                        TYPE R2 ; [+3]
       11 MOVE                             R5 R2
       12 GETIMPORT                        R4 K1 [type]
       14 CALL                             R4 1 1
       15 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+4]
       17 GETTABLEKS                       R3 R2 K4 ["errors"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R3
       21 FASTCALL1                        TYPE R3 ; [+3]
       22 MOVE                             R6 R3
       23 GETIMPORT                        R5 K1 [type]
       25 CALL                             R5 1 1
       26 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+3]
       28 GETTABLEN                        R4 R3 1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R4
       31 FASTCALL1                        TYPE R4 ; [+3]
       32 MOVE                             R7 R4
       33 GETIMPORT                        R6 K1 [type]
       35 CALL                             R6 1 1
       36 JUMPIFNOTEQKS                    R6 K2 ["table"] ; [+4]
       38 GETTABLEKS                       R5 R4 K5 ["message"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R5
       42 FASTCALL1                        TYPE R5 ; [+3]
       43 MOVE                             R8 R5
       44 GETIMPORT                        R7 K1 [type]
       46 CALL                             R7 1 1
       47 JUMPIFNOTEQKS                    R7 K6 ["string"] ; [+16]
       49 JUMPIFEQKS                       R5 K7 [""] ; [+14]
       51 GETIMPORT                        R7 K9 [string.gsub]
       53 MOVE                             R8 R5
       54 LOADK                            R9 K10 ["%c"]
       55 LOADK                            R10 K11 [" "]
       56 CALL                             R7 3 1
       57 LOADN                            R8 1
       58 LOADN                            R9 200
       59 FASTCALL                         STRING_SUB ; [+2]
       60 GETIMPORT                        R6 K13 [string.sub]
       62 CALL                             R6 3 1
       63 JUMP                             ; [+1]
       64 LOADNIL                          R6
       65 GETTABLEKS                       R7 R0 K14 ["responseCode"]
       67 FASTCALL1                        TYPE R7 ; [+3]
       68 MOVE                             R10 R7
       69 GETIMPORT                        R9 K1 [type]
       71 CALL                             R9 1 1
       72 JUMPIFNOTEQKS                    R9 K15 ["number"] ; [+9]
       74 LOADK                            R8 K16 ["%* (HTTP %*) %*"]
       75 MOVE                             R10 R1
       76 MOVE                             R11 R7
       77 ORK                              R12 R6 K7 [""]
       78 NAMECALL                         R8 R8 K17 ["format"]
       80 CALL                             R8 4 1
       81 RETURN                           R8 1
       82 JUMPIFNOT                        R6 ; [+7]
       83 LOADK                            R8 K18 ["%* %*"]
       84 MOVE                             R10 R1
       85 MOVE                             R11 R6
       86 NAMECALL                         R8 R8 K17 ["format"]
       88 CALL                             R8 3 1
       89 RETURN                           R8 1
       90 MOVE                             R8 R1
       91 RETURN                           R8 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["PromptImportFileAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 MOVE                             R2 R0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R1 K1 [pcall]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+5]
        6 GETUPVAL                         R1 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["unavailable"]
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenExperienceSettings"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenManageAudience"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenExperienceGenres"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenPublishGamesDocs"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenAccountSettings"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenRobloxHome"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OpenPlaceVideos"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 1
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_10:
        0 LOADB                            R1 1
        1 SETUPVAL                         R1 0
        2 SETUPVAL                         R0 1
        3 RETURN                           R0 0

PROTO_11:
        0 LOADB                            R1 0
        1 LOADNIL                          R2
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          REF R1
        4 CAPTURE                          REF R2
        5 NAMECALL                         R3 R0 K0 ["catch"]
        7 CALL                             R3 2 1
        8 NAMECALL                         R3 R3 K1 ["await"]
       10 CALL                             R3 1 1
       11 JUMPIFNOT                        R1 ; [+10]
       12 GETIMPORT                        R4 K3 [error]
       14 GETUPVAL                         R5 0
       15 MOVE                             R6 R2
       16 GETUPVAL                         R7 1
       17 GETTABLEKS                       R7 R7 K4 ["uploadFailed"]
       19 CALL                             R5 2 1
       20 LOADN                            R6 0
       21 CALL                             R4 2 0
       22 CLOSEUPVALS                      R1
       23 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIF                           R0 ; [+7]
        6 GETIMPORT                        R2 K3 [error]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K4 ["unavailable"]
       11 LOADN                            R4 0
       12 CALL                             R2 2 0
       13 JUMPIFEQKNIL                     R1 ; [+6]
       15 LOADK                            R4 K5 ["File"]
       16 NAMECALL                         R2 R1 K6 ["IsA"]
       18 CALL                             R2 2 1
       19 JUMPIF                           R2 ; [+2]
       20 LOADNIL                          R2
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 2
       23 JUMPIFEQKNIL                     R2 ; [+13]
       25 GETTABLEKS                       R2 R1 K7 ["Size"]
       27 GETUPVAL                         R3 2
       28 JUMPIFNOTLT                      R3 R2 ; [+8]
       30 GETIMPORT                        R2 K3 [error]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K8 ["imageTooLarge"]
       35 LOADN                            R4 0
       36 CALL                             R2 2 0
       37 GETTABLEKS                       R3 R1 K9 ["GetTemporaryId"]
       39 MOVE                             R4 R1
       40 FASTPCALL                        pcall 2 ; [+2]
       41 GETIMPORT                        R2 K1 [pcall]
       43 CALL                             R2 2 2
       44 JUMPIFNOT                        R2 ; [+9]
       45 FASTCALL1                        TYPE R3 ; [+3]
       46 MOVE                             R5 R3
       47 GETIMPORT                        R4 K11 [type]
       49 CALL                             R4 1 1
       50 JUMPIFNOTEQKS                    R4 K12 ["string"] ; [+3]
       52 JUMPIFNOTEQKS                    R3 K13 [""] ; [+8]
       54 GETIMPORT                        R4 K3 [error]
       56 GETUPVAL                         R5 1
       57 GETTABLEKS                       R5 R5 K14 ["invalidImage"]
       59 LOADN                            R6 0
       60 CALL                             R4 2 0
       61 SETUPVAL                         R3 3
       62 GETUPVAL                         R4 4
       63 GETUPVAL                         R5 5
       64 CALL                             R4 1 1
       65 JUMPIF                           R4 ; [+2]
       66 NEWTABLE                         R4 0 0
       68 GETUPVAL                         R6 7
       69 GETTABLE                         R5 R4 R6
       70 SETUPVAL                         R5 6
       71 GETIMPORT                        R5 K17 [table.clone]
       73 MOVE                             R6 R4
       74 CALL                             R5 1 1
       75 GETUPVAL                         R6 7
       76 GETUPVAL                         R7 3
       77 SETTABLE                         R7 R5 R6
       78 GETUPVAL                         R6 8
       79 GETUPVAL                         R7 5
       80 MOVE                             R8 R5
       81 CALL                             R6 2 0
       82 NEWCLOSURE                       R6 P0
       83 CAPTURE                          UPVAL U9
       84 CAPTURE                          UPVAL U1
       85 GETUPVAL                         R7 7
       86 JUMPIFNOTEQKS                    R7 K18 ["icon"] ; [+10]
       88 MOVE                             R7 R6
       89 GETUPVAL                         R8 10
       90 GETUPVAL                         R10 11
       91 MOVE                             R11 R1
       92 NAMECALL                         R8 R8 K19 ["iconV1POST"]
       94 CALL                             R8 3 -1
       95 CALL                             R7 -1 0
       96 JUMP                             ; [+74]
       97 MOVE                             R7 R6
       98 GETUPVAL                         R8 10
       99 GETUPVAL                         R10 11
      100 MOVE                             R11 R1
      101 NAMECALL                         R8 R8 K20 ["thumbnailV1POST"]
      103 CALL                             R8 3 -1
      104 CALL                             R7 -1 1
      105 GETTABLEKS                       R9 R7 K21 ["responseBody"]
      107 GETTABLEKS                       R9 R9 K22 ["targetId"]
      109 FASTCALL1                        TONUMBER R9 ; [+2]
      110 GETIMPORT                        R8 K24 [tonumber]
      112 CALL                             R8 1 1
      113 JUMPIFNOTEQKNIL                  R8 ; [+2]
      115 LOADB                            R10 0 +1
      116 LOADB                            R10 1
      117 GETUPVAL                         R11 1
      118 GETTABLEKS                       R11 R11 K25 ["uploadFailed"]
      120 FASTCALL2                        ASSERT R10 R11 ; [+3]
      122 GETIMPORT                        R9 K27 [assert]
      124 CALL                             R9 2 0
      125 MOVE                             R9 R6
      126 GETUPVAL                         R10 10
      127 GETUPVAL                         R12 11
      128 NAMECALL                         R10 R10 K28 ["thumbnailsV2GET"]
      130 CALL                             R10 2 -1
      131 CALL                             R9 -1 1
      132 NEWTABLE                         R10 0 1
      134 MOVE                             R11 R8
      135 SETLIST                          R10 R11 1 [1]
      137 GETTABLEKS                       R11 R9 K21 ["responseBody"]
      139 GETTABLEKS                       R11 R11 K29 ["data"]
      141 LOADNIL                          R12
      142 LOADNIL                          R13
      143 FORGPREP                         R11
      144 GETTABLEKS                       R17 R15 K30 ["id"]
      146 FASTCALL1                        TONUMBER R17 ; [+2]
      147 GETIMPORT                        R16 K24 [tonumber]
      149 CALL                             R16 1 1
      150 JUMPIFEQKNIL                     R16 ; [+10]
      152 JUMPIFEQ                         R16 R8 ; [+8]
      154 FASTCALL2                        TABLE_INSERT R10 R16 ; [+5]
      156 MOVE                             R18 R10
      157 MOVE                             R19 R16
      158 GETIMPORT                        R17 K32 [table.insert]
      160 CALL                             R17 2 0
      161 FORGLOOP                         R11 2 ; [-18]
      163 MOVE                             R11 R6
      164 GETUPVAL                         R12 10
      165 GETUPVAL                         R14 11
      166 MOVE                             R15 R10
      167 NAMECALL                         R12 R12 K33 ["thumbnailOrderV1POST"]
      169 CALL                             R12 3 -1
      170 CALL                             R11 -1 0
      171 LOADNIL                          R7
      172 RETURN                           R7 1

PROTO_13:
        0 LOADNIL                          R0
        1 LOADNIL                          R1
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          REF R1
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          REF R0
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U8
       14 CAPTURE                          UPVAL U9
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R2 K1 [pcall]
       18 CALL                             R2 1 2
       19 GETUPVAL                         R4 10
       20 GETUPVAL                         R5 5
       21 LOADNIL                          R6
       22 SETTABLE                         R6 R4 R5
       23 JUMPIF                           R2 ; [+40]
       24 GETUPVAL                         R4 3
       25 GETUPVAL                         R5 4
       26 CALL                             R4 1 1
       27 JUMPIFEQKNIL                     R1 ; [+22]
       29 FASTCALL1                        TYPE R4 ; [+3]
       30 MOVE                             R6 R4
       31 GETIMPORT                        R5 K3 [type]
       33 CALL                             R5 1 1
       34 JUMPIFNOTEQKS                    R5 K4 ["table"] ; [+15]
       36 GETUPVAL                         R6 5
       37 GETTABLE                         R5 R4 R6
       38 JUMPIFNOTEQ                      R5 R1 ; [+11]
       40 GETIMPORT                        R5 K6 [table.clone]
       42 MOVE                             R6 R4
       43 CALL                             R5 1 1
       44 GETUPVAL                         R6 5
       45 SETTABLE                         R0 R5 R6
       46 GETUPVAL                         R6 6
       47 GETUPVAL                         R7 4
       48 MOVE                             R8 R5
       49 CALL                             R6 2 0
       50 GETUPVAL                         R5 11
       51 FASTCALL1                        TYPE R3 ; [+3]
       52 MOVE                             R8 R3
       53 GETIMPORT                        R7 K3 [type]
       55 CALL                             R7 1 1
       56 JUMPIFNOTEQKS                    R7 K7 ["string"] ; [+3]
       58 MOVE                             R6 R3
       59 JUMP                             ; [+3]
       60 GETUPVAL                         R6 1
       61 GETTABLEKS                       R6 R6 K8 ["uploadFailed"]
       63 CALL                             R5 1 0
       64 CLOSEUPVALS                      R0
       65 RETURN                           R0 0

PROTO_14:
        0 FASTCALL1                        TYPE R2 ; [+3]
        1 MOVE                             R6 R2
        2 GETIMPORT                        R5 K1 [type]
        4 CALL                             R5 1 1
        5 JUMPIFEQKS                       R5 K2 ["table"] ; [+7]
        7 MOVE                             R5 R4
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K3 ["unavailable"]
       11 CALL                             R5 1 0
       12 RETURN                           R0 0
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R4
       15 CAPTURE                          UPVAL U0
       16 GETTABLEKS                       R6 R2 K4 ["kind"]
       18 JUMPIFNOTEQKS                    R6 K5 ["openExperienceSettings"] ; [+16]
       20 NEWCLOSURE                       R6 P1
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 MOVE                             R8 R6
       24 FASTPCALL                        pcall 1 ; [+2]
       25 GETIMPORT                        R7 K7 [pcall]
       27 CALL                             R7 1 1
       28 JUMPIF                           R7 ; [+5]
       29 MOVE                             R7 R4
       30 GETUPVAL                         R8 0
       31 GETTABLEKS                       R8 R8 K3 ["unavailable"]
       33 CALL                             R7 1 0
       34 RETURN                           R0 0
       35 GETTABLEKS                       R6 R2 K4 ["kind"]
       37 JUMPIFNOTEQKS                    R6 K8 ["openManageAudience"] ; [+16]
       39 NEWCLOSURE                       R6 P2
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          UPVAL U2
       42 MOVE                             R8 R6
       43 FASTPCALL                        pcall 1 ; [+2]
       44 GETIMPORT                        R7 K7 [pcall]
       46 CALL                             R7 1 1
       47 JUMPIF                           R7 ; [+5]
       48 MOVE                             R7 R4
       49 GETUPVAL                         R8 0
       50 GETTABLEKS                       R8 R8 K3 ["unavailable"]
       52 CALL                             R7 1 0
       53 RETURN                           R0 0
       54 GETTABLEKS                       R6 R2 K4 ["kind"]
       56 JUMPIFNOTEQKS                    R6 K9 ["openGenreDocs"] ; [+15]
       58 DUPCLOSURE                       R6 K10 [PROTO_5]
       59 CAPTURE                          UPVAL U1
       60 MOVE                             R8 R6
       61 FASTPCALL                        pcall 1 ; [+2]
       62 GETIMPORT                        R7 K7 [pcall]
       64 CALL                             R7 1 1
       65 JUMPIF                           R7 ; [+5]
       66 MOVE                             R7 R4
       67 GETUPVAL                         R8 0
       68 GETTABLEKS                       R8 R8 K3 ["unavailable"]
       70 CALL                             R7 1 0
       71 RETURN                           R0 0
       72 GETTABLEKS                       R6 R2 K4 ["kind"]
       74 JUMPIFNOTEQKS                    R6 K11 ["openPublishGamesDocs"] ; [+15]
       76 DUPCLOSURE                       R6 K12 [PROTO_6]
       77 CAPTURE                          UPVAL U1
       78 MOVE                             R8 R6
       79 FASTPCALL                        pcall 1 ; [+2]
       80 GETIMPORT                        R7 K7 [pcall]
       82 CALL                             R7 1 1
       83 JUMPIF                           R7 ; [+5]
       84 MOVE                             R7 R4
       85 GETUPVAL                         R8 0
       86 GETTABLEKS                       R8 R8 K3 ["unavailable"]
       88 CALL                             R7 1 0
       89 RETURN                           R0 0
       90 GETTABLEKS                       R6 R2 K4 ["kind"]
       92 JUMPIFNOTEQKS                    R6 K13 ["openAccountSettings"] ; [+15]
       94 DUPCLOSURE                       R6 K14 [PROTO_7]
       95 CAPTURE                          UPVAL U1
       96 MOVE                             R8 R6
       97 FASTPCALL                        pcall 1 ; [+2]
       98 GETIMPORT                        R7 K7 [pcall]
      100 CALL                             R7 1 1
      101 JUMPIF                           R7 ; [+5]
      102 MOVE                             R7 R4
      103 GETUPVAL                         R8 0
      104 GETTABLEKS                       R8 R8 K3 ["unavailable"]
      106 CALL                             R7 1 0
      107 RETURN                           R0 0
      108 GETTABLEKS                       R6 R2 K4 ["kind"]
      110 JUMPIFNOTEQKS                    R6 K15 ["openRobloxHome"] ; [+15]
      112 DUPCLOSURE                       R6 K16 [PROTO_8]
      113 CAPTURE                          UPVAL U1
      114 MOVE                             R8 R6
      115 FASTPCALL                        pcall 1 ; [+2]
      116 GETIMPORT                        R7 K7 [pcall]
      118 CALL                             R7 1 1
      119 JUMPIF                           R7 ; [+5]
      120 MOVE                             R7 R4
      121 GETUPVAL                         R8 0
      122 GETTABLEKS                       R8 R8 K3 ["unavailable"]
      124 CALL                             R7 1 0
      125 RETURN                           R0 0
      126 GETTABLEKS                       R6 R2 K4 ["kind"]
      128 JUMPIFNOTEQKS                    R6 K17 ["openPlaceVideos"] ; [+56]
      130 JUMPIFNOTEQKNIL                  R3 ; [+7]
      132 MOVE                             R6 R4
      133 GETUPVAL                         R7 0
      134 GETTABLEKS                       R7 R7 K3 ["unavailable"]
      136 CALL                             R6 1 0
      137 RETURN                           R0 0
      138 MOVE                             R6 R3
      139 GETTABLEKS                       R7 R2 K18 ["catalog"]
      141 CALL                             R6 1 1
      142 FASTCALL1                        TYPE R6 ; [+3]
      143 MOVE                             R9 R6
      144 GETIMPORT                        R8 K1 [type]
      146 CALL                             R8 1 1
      147 JUMPIFNOTEQKS                    R8 K2 ["table"] ; [+4]
      149 GETTABLEKS                       R7 R6 K19 ["rootPlaceId"]
      151 JUMP                             ; [+1]
      152 LOADNIL                          R7
      153 FASTCALL1                        TYPE R7 ; [+3]
      154 MOVE                             R9 R7
      155 GETIMPORT                        R8 K1 [type]
      157 CALL                             R8 1 1
      158 JUMPIFNOTEQKS                    R8 K20 ["number"] ; [+4]
      160 LOADN                            R8 0
      161 JUMPIFNOTLE                      R7 R8 ; [+7]
      163 MOVE                             R8 R4
      164 GETUPVAL                         R9 0
      165 GETTABLEKS                       R9 R9 K3 ["unavailable"]
      167 CALL                             R8 1 0
      168 RETURN                           R0 0
      169 NEWCLOSURE                       R8 P7
      170 CAPTURE                          UPVAL U1
      171 CAPTURE                          UPVAL U2
      172 CAPTURE                          VAL R7
      173 MOVE                             R10 R8
      174 FASTPCALL                        pcall 1 ; [+2]
      175 GETIMPORT                        R9 K7 [pcall]
      177 CALL                             R9 1 1
      178 JUMPIF                           R9 ; [+5]
      179 MOVE                             R9 R4
      180 GETUPVAL                         R10 0
      181 GETTABLEKS                       R10 R10 K3 ["unavailable"]
      183 CALL                             R9 1 0
      184 RETURN                           R0 0
      185 GETTABLEKS                       R6 R2 K4 ["kind"]
      187 JUMPIFEQKS                       R6 K21 ["uploadImage"] ; [+7]
      189 MOVE                             R6 R4
      190 GETUPVAL                         R7 0
      191 GETTABLEKS                       R7 R7 K3 ["unavailable"]
      193 CALL                             R6 1 0
      194 RETURN                           R0 0
      195 JUMPIFNOTEQKNIL                  R3 ; [+7]
      197 MOVE                             R6 R4
      198 GETUPVAL                         R7 0
      199 GETTABLEKS                       R7 R7 K3 ["unavailable"]
      201 CALL                             R6 1 0
      202 RETURN                           R0 0
      203 GETTABLEKS                       R6 R2 K22 ["destination"]
      205 GETTABLEKS                       R7 R2 K18 ["catalog"]
      207 JUMPIFEQKS                       R6 K23 ["icon"] ; [+3]
      209 JUMPIFNOTEQKS                    R6 K24 ["thumbnail"] ; [+8]
      211 FASTCALL1                        TYPE R7 ; [+3]
      212 MOVE                             R9 R7
      213 GETIMPORT                        R8 K1 [type]
      215 CALL                             R8 1 1
      216 JUMPIFEQKS                       R8 K25 ["string"] ; [+7]
      218 MOVE                             R8 R4
      219 GETUPVAL                         R9 0
      220 GETTABLEKS                       R9 R9 K3 ["unavailable"]
      222 CALL                             R8 1 0
      223 RETURN                           R0 0
      224 GETUPVAL                         R9 3
      225 GETTABLE                         R8 R9 R6
      226 JUMPIFNOT                        R8 ; [+1]
      227 RETURN                           R0 0
      228 GETUPVAL                         R8 3
      229 LOADB                            R9 1
      230 SETTABLE                         R9 R8 R6
      231 GETUPVAL                         R8 4
      232 NEWCLOSURE                       R9 P8
      233 CAPTURE                          UPVAL U5
      234 CAPTURE                          UPVAL U0
      235 CAPTURE                          UPVAL U6
      236 CAPTURE                          VAL R3
      237 CAPTURE                          VAL R7
      238 CAPTURE                          VAL R6
      239 CAPTURE                          VAL R1
      240 CAPTURE                          UPVAL U7
      241 CAPTURE                          UPVAL U8
      242 CAPTURE                          UPVAL U2
      243 CAPTURE                          UPVAL U3
      244 CAPTURE                          VAL R4
      245 CALL                             R8 1 0
      246 RETURN                           R0 0

PROTO_15:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R4 R3 K0 ["mediaController"]
        6 JUMPIF                           R4 ; [+1]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R5 R3 K1 ["promptImportFile"]
       10 JUMPIF                           R5 ; [+3]
       11 DUPCLOSURE                       R5 K2 [PROTO_1]
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 GETTABLEKS                       R6 R3 K3 ["spawn"]
       16 JUMPIF                           R6 ; [+2]
       17 GETIMPORT                        R6 K5 [task.spawn]
       19 GETTABLEKS                       R7 R3 K6 ["maxImageBytes"]
       21 JUMPIF                           R7 ; [+1]
       22 GETUPVAL                         R7 3
       23 NEWTABLE                         R8 0 0
       25 NEWCLOSURE                       R9 P1
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R8
       30 CAPTURE                          VAL R6
       31 CAPTURE                          VAL R5
       32 CAPTURE                          VAL R7
       33 CAPTURE                          UPVAL U5
       34 CAPTURE                          VAL R4
       35 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Controllers"]
       15 GETTABLEKS                       R2 R2 K7 ["GameInfoController"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       24 GETTABLEKS                       R3 R3 K9 ["Networking"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETTABLEKS                       R4 R0 K5 ["Src"]
       31 GETTABLEKS                       R4 R4 K10 ["Util"]
       33 GETTABLEKS                       R4 R4 K11 ["BrowserUtils"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K4 [require]
       38 GETTABLEKS                       R5 R0 K5 ["Src"]
       40 GETTABLEKS                       R5 R5 K10 ["Util"]
       42 GETTABLEKS                       R5 R5 K12 ["DEPRECATED_Constants"]
       44 CALL                             R4 1 1
       45 GETTABLEKS                       R4 R4 K13 ["IMAGE_TYPES"]
       47 GETIMPORT                        R5 K15 [game]
       49 LOADK                            R7 K16 ["StudioService"]
       50 NAMECALL                         R5 R5 K17 ["GetService"]
       52 CALL                             R5 2 1
       53 GETIMPORT                        R7 K19 [settings]
       55 CALL                             R7 0 1
       56 LOADK                            R9 K20 ["FileMaxSizeBytes"]
       57 NAMECALL                         R7 R7 K21 ["GetFVariable"]
       59 CALL                             R7 2 -1
       60 FASTCALL                         TONUMBER ; [+2]
       61 GETIMPORT                        R6 K23 [tonumber]
       63 CALL                             R6 -1 1
       64 GETTABLEKS                       R7 R1 K24 ["new"]
       66 GETTABLEKS                       R8 R2 K24 ["new"]
       68 CALL                             R8 0 1
       69 NAMECALL                         R8 R8 K25 ["get"]
       71 CALL                             R8 1 -1
       72 CALL                             R7 -1 1
       73 DUPCLOSURE                       R8 K26 [PROTO_0]
       74 DUPCLOSURE                       R9 K27 [PROTO_15]
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R5
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R6
       79 CAPTURE                          VAL R3
       80 CAPTURE                          VAL R8
       81 RETURN                           R9 1
