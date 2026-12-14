PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["User"] ; [+3]
        2 LOADK                            R1 K1 ["userids"]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K2 ["Group"] ; [+3]
        6 LOADK                            R1 K3 ["groupids"]
        7 RETURN                           R1 1
        8 JUMPIFNOTEQKS                    R0 K4 ["Universe"] ; [+3]
       10 LOADK                            R1 K5 ["universeids"]
       11 RETURN                           R1 1
       12 GETIMPORT                        R1 K7 [error]
       14 LOADK                            R2 K8 ["Invalid sourceType"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R5 0 0
        2 JUMPIFEQKNIL                     R0 ; [+20]
        4 LENGTH                           R6 R0
        5 LOADN                            R7 0
        6 JUMPIFNOTLT                      R7 R6 ; [+16]
        8 LOADK                            R8 K0 ["assetTypes=%*"]
        9 GETIMPORT                        R10 K3 [table.concat]
       11 MOVE                             R11 R0
       12 LOADK                            R12 K4 [","]
       13 CALL                             R10 2 1
       14 NAMECALL                         R8 R8 K5 ["format"]
       16 CALL                             R8 2 1
       17 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
       19 MOVE                             R7 R5
       20 GETIMPORT                        R6 K7 [table.insert]
       22 CALL                             R6 2 0
       23 JUMPIFNOT                        R1 ; [+7]
       24 FASTCALL2K                       TABLE_INSERT R5 K8 ; [+5]
       26 MOVE                             R7 R5
       27 LOADK                            R8 K8 ["includeFolders=true"]
       28 GETIMPORT                        R6 K7 [table.insert]
       30 CALL                             R6 2 0
       31 JUMPIFEQKNIL                     R2 ; [+12]
       33 LOADK                            R8 K9 ["sources=%*"]
       34 MOVE                             R10 R2
       35 NAMECALL                         R8 R8 K5 ["format"]
       37 CALL                             R8 2 1
       38 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
       40 MOVE                             R7 R5
       41 GETIMPORT                        R6 K7 [table.insert]
       43 CALL                             R6 2 0
       44 LOADK                            R8 K10 ["%*=%*"]
       45 MOVE                             R10 R3
       46 MOVE                             R11 R4
       47 NAMECALL                         R8 R8 K5 ["format"]
       49 CALL                             R8 3 1
       50 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
       52 MOVE                             R7 R5
       53 GETIMPORT                        R6 K7 [table.insert]
       55 CALL                             R6 2 0
       56 GETIMPORT                        R6 K3 [table.concat]
       58 MOVE                             R7 R5
       59 LOADK                            R8 K11 [";"]
       60 CALL                             R6 2 -1
       61 RETURN                           R6 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["get"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 0
        6 MOVE                             R3 R0
        7 NAMECALL                         R1 R1 K1 ["handleRetry"]
        9 CALL                             R1 2 1
       10 GETUPVAL                         R2 0
       11 MOVE                             R4 R1
       12 NAMECALL                         R2 R2 K2 ["parseJson"]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_4:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R11 R0
        2 GETIMPORT                        R10 K1 [type]
        4 CALL                             R10 1 1
        5 JUMPIFEQKS                       R10 K2 ["string"] ; [+2]
        7 LOADB                            R9 0 +1
        8 LOADB                            R9 1
        9 LOADK                            R10 K3 ["searchQuery must be string, received %*"]
       10 FASTCALL1                        TYPE R0 ; [+3]
       11 MOVE                             R13 R0
       12 GETIMPORT                        R12 K1 [type]
       14 CALL                             R12 1 1
       15 NAMECALL                         R10 R10 K4 ["format"]
       17 CALL                             R10 2 1
       18 FASTCALL2                        ASSERT R9 R10 ; [+3]
       20 GETIMPORT                        R8 K6 [assert]
       22 CALL                             R8 2 0
       23 FASTCALL1                        TYPE R2 ; [+3]
       24 MOVE                             R11 R2
       25 GETIMPORT                        R10 K1 [type]
       27 CALL                             R10 1 1
       28 JUMPIFEQKS                       R10 K7 ["table"] ; [+2]
       30 LOADB                            R9 0 +1
       31 LOADB                            R9 1
       32 LOADK                            R10 K8 ["source must be table, received %*"]
       33 FASTCALL1                        TYPE R2 ; [+3]
       34 MOVE                             R13 R2
       35 GETIMPORT                        R12 K1 [type]
       37 CALL                             R12 1 1
       38 NAMECALL                         R10 R10 K4 ["format"]
       40 CALL                             R10 2 1
       41 FASTCALL2                        ASSERT R9 R10 ; [+3]
       43 GETIMPORT                        R8 K6 [assert]
       45 CALL                             R8 2 0
       46 JUMPIFNOTEQKNIL                  R3 ; [+2]
       48 LOADN                            R3 1
       49 GETTABLEKS                       R9 R2 K9 ["Type"]
       51 JUMPIFNOTEQKS                    R9 K10 ["User"] ; [+3]
       53 LOADK                            R8 K11 ["userids"]
       54 JUMP                             ; [+13]
       55 JUMPIFNOTEQKS                    R9 K12 ["Group"] ; [+3]
       57 LOADK                            R8 K13 ["groupids"]
       58 JUMP                             ; [+9]
       59 JUMPIFNOTEQKS                    R9 K14 ["Universe"] ; [+3]
       61 LOADK                            R8 K15 ["universeids"]
       62 JUMP                             ; [+5]
       63 GETIMPORT                        R10 K17 [error]
       65 LOADK                            R11 K18 ["Invalid sourceType"]
       66 CALL                             R10 1 0
       67 LOADNIL                          R8
       68 GETUPVAL                         R9 0
       69 MOVE                             R10 R1
       70 MOVE                             R11 R5
       71 MOVE                             R12 R6
       72 MOVE                             R13 R8
       73 GETTABLEKS                       R14 R2 K19 ["Id"]
       75 CALL                             R9 5 1
       76 JUMPIFNOT                        R7 ; [+19]
       77 GETTABLEKS                       R10 R7 K20 ["ParentFolderIds"]
       79 JUMPIFNOT                        R10 ; [+16]
       80 MOVE                             R10 R9
       81 LOADK                            R11 K21 [";parentFolderIds=%*"]
       82 GETUPVAL                         R13 1
       83 GETIMPORT                        R15 K23 [table.concat]
       85 GETTABLEKS                       R16 R7 K20 ["ParentFolderIds"]
       87 LOADK                            R17 K24 [","]
       88 CALL                             R15 2 -1
       89 NAMECALL                         R13 R13 K25 ["UrlEncode"]
       91 CALL                             R13 -1 1
       92 NAMECALL                         R11 R11 K4 ["format"]
       94 CALL                             R11 2 1
       95 CONCAT                           R9 R10 R11
       96 GETUPVAL                         R11 2
       97 CALL                             R11 0 1
       98 JUMPIFNOT                        R11 ; [+6]
       99 GETUPVAL                         R10 1
      100 ORK                              R12 R4 K26 [""]
      101 NAMECALL                         R10 R10 K25 ["UrlEncode"]
      103 CALL                             R10 2 1
      104 JUMP                             ; [+1]
      105 MOVE                             R10 R4
      106 JUMPIFNOT                        R7 ; [+14]
      107 GETTABLEKS                       R12 R7 K27 ["OrderBy"]
      109 JUMPIFNOT                        R12 ; [+11]
      110 LOADK                            R11 K28 ["&orderBy=%*"]
      111 GETUPVAL                         R13 1
      112 GETTABLEKS                       R15 R7 K27 ["OrderBy"]
      114 NAMECALL                         R13 R13 K25 ["UrlEncode"]
      116 CALL                             R13 2 1
      117 NAMECALL                         R11 R11 K4 ["format"]
      119 CALL                             R11 2 1
      120 JUMP                             ; [+1]
      121 LOADK                            R11 K26 [""]
      122 GETUPVAL                         R13 3
      123 CALL                             R13 0 1
      124 JUMPIFNOT                        R13 ; [+6]
      125 GETUPVAL                         R12 1
      126 MOVE                             R14 R0
      127 NAMECALL                         R12 R12 K25 ["UrlEncode"]
      129 CALL                             R12 2 1
      130 JUMP                             ; [+1]
      131 MOVE                             R12 R0
      132 GETUPVAL                         R13 4
      133 GETTABLEKS                       R13 R13 K29 ["composeUrl"]
      135 GETUPVAL                         R14 4
      136 GETTABLEKS                       R14 R14 K30 ["APIS_URL"]
      138 LOADK                            R15 K31 ["creator-inventory-api/v1/-/creator-inventory-items:search?query=%*&filter=%*&maxPageSize=%*&pageToken=%*%*"]
      139 MOVE                             R17 R12
      140 MOVE                             R18 R9
      141 MOVE                             R19 R3
      142 MOVE                             R20 R10
      143 MOVE                             R21 R11
      144 NAMECALL                         R15 R15 K4 ["format"]
      146 CALL                             R15 6 1
      147 CALL                             R13 2 1
      148 DUPTABLE                         R14 K34 [{"getUrl", "makeRequest"}]
      149 NEWCLOSURE                       R15 P0
      150 CAPTURE                          VAL R13
      151 SETTABLEKS                       R15 R14 K32 ["getUrl"]
      153 NEWCLOSURE                       R15 P1
      154 CAPTURE                          UPVAL U5
      155 CAPTURE                          VAL R13
      156 SETTABLEKS                       R15 R14 K33 ["makeRequest"]
      158 RETURN                           R14 1

PROTO_5:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R0
        7 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Networking"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Flags"]
       17 GETTABLEKS                       R3 R3 K11 ["CreatorInventory"]
       19 GETTABLEKS                       R3 R3 K12 ["getFFlagCreatorInventoryEncodePageToken"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Flags"]
       26 GETTABLEKS                       R4 R4 K11 ["CreatorInventory"]
       28 GETTABLEKS                       R4 R4 K13 ["getFFlagCreatorInventoryEncodeSearchQuery"]
       30 CALL                             R3 1 1
       31 DUPCLOSURE                       R4 K14 [PROTO_0]
       32 DUPCLOSURE                       R5 K15 [PROTO_1]
       33 DUPCLOSURE                       R6 K16 [PROTO_5]
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R3
       38 RETURN                           R6 1
