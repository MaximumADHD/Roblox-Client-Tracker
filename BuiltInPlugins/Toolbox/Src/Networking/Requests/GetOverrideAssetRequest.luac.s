PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 JUMPIFNOT                        R0 ; [+26]
        3 GETIMPORT                        R2 K1 [pairs]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 3
        7 FORGPREP_NEXT                    R2
        8 DUPTABLE                         R7 K3 [{"Asset"}]
        9 DUPTABLE                         R8 K6 [{"Id", "Name"}]
       10 GETTABLEKS                       R9 R6 K7 ["id"]
       12 JUMPIF                           R9 ; [+2]
       13 GETTABLEKS                       R9 R6 K8 ["assetId"]
       15 SETTABLEKS                       R9 R8 K4 ["Id"]
       17 GETTABLEKS                       R10 R6 K10 ["name"]
       19 ORK                              R9 R10 K9 [""]
       20 SETTABLEKS                       R9 R8 K5 ["Name"]
       22 SETTABLEKS                       R8 R7 K2 ["Asset"]
       24 LENGTH                           R9 R1
       25 ADDK                             R8 R9 K11 [1]
       26 SETTABLE                         R7 R1 R8
       27 FORGLOOP                         R2 2 ; [-20]
       29 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 JUMPIFNOT                        R0 ; [+39]
        3 GETIMPORT                        R2 K1 [pairs]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 3
        7 FORGPREP_NEXT                    R2
        8 LENGTH                           R8 R1
        9 ADDK                             R7 R8 K2 [1]
       10 DUPTABLE                         R8 K4 [{"Asset"}]
       11 DUPTABLE                         R9 K8 [{"Id", "Name", "UpdateTime"}]
       12 GETTABLEKS                       R10 R6 K9 ["assetItem"]
       14 GETTABLEKS                       R10 R10 K10 ["asset"]
       16 GETTABLEKS                       R10 R10 K11 ["assetId"]
       18 SETTABLEKS                       R10 R9 K5 ["Id"]
       20 GETTABLEKS                       R11 R6 K9 ["assetItem"]
       22 GETTABLEKS                       R11 R11 K10 ["asset"]
       24 GETTABLEKS                       R11 R11 K13 ["displayName"]
       26 ORK                              R10 R11 K12 [""]
       27 SETTABLEKS                       R10 R9 K6 ["Name"]
       29 GETTABLEKS                       R10 R6 K9 ["assetItem"]
       31 GETTABLEKS                       R10 R10 K10 ["asset"]
       33 GETTABLEKS                       R10 R10 K14 ["updateTime"]
       35 SETTABLEKS                       R10 R9 K7 ["UpdateTime"]
       37 SETTABLEKS                       R9 R8 K3 ["Asset"]
       39 SETTABLE                         R8 R1 R7
       40 FORGLOOP                         R2 2 ; [-33]
       42 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K1 ["Asset"]
        2 GETTABLEKS                       R3 R3 K2 ["UpdateTime"]
        4 ORK                              R2 R3 K0 [""]
        5 GETTABLEKS                       R4 R1 K1 ["Asset"]
        7 GETTABLEKS                       R4 R4 K2 ["UpdateTime"]
        9 ORK                              R3 R4 K0 [""]
       10 JUMPIFEQ                         R2 R3 ; [+6]
       12 JUMPIFLT                         R3 R2 ; [+2]
       14 LOADB                            R4 0 +1
       15 LOADB                            R4 1
       16 RETURN                           R4 1
       17 GETTABLEKS                       R5 R0 K1 ["Asset"]
       19 GETTABLEKS                       R5 R5 K3 ["Name"]
       21 ORK                              R4 R5 K0 [""]
       22 GETTABLEKS                       R6 R1 K1 ["Asset"]
       24 GETTABLEKS                       R6 R6 K3 ["Name"]
       26 ORK                              R5 R6 K0 [""]
       27 JUMPIFEQ                         R4 R5 ; [+6]
       29 JUMPIFLT                         R4 R5 ; [+2]
       31 LOADB                            R6 0 +1
       32 LOADB                            R6 1
       33 RETURN                           R6 1
       34 GETTABLEKS                       R7 R0 K1 ["Asset"]
       36 GETTABLEKS                       R7 R7 K4 ["Id"]
       38 GETTABLEKS                       R8 R1 K1 ["Asset"]
       40 GETTABLEKS                       R8 R8 K4 ["Id"]
       42 JUMPIFLT                         R7 R8 ; [+2]
       44 LOADB                            R6 0 +1
       45 LOADB                            R6 1
       46 RETURN                           R6 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [table.sort]
        2 MOVE                             R2 R0
        3 DUPCLOSURE                       R3 K3 [PROTO_2]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 NAMECALL                         R1 R0 K0 ["getState"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R1 R1 K1 ["overrideCursor"]
        5 LOADK                            R2 K2 [""]
        6 GETTABLEKS                       R3 R1 K3 ["nextPageCursor"]
        8 JUMPIFNOT                        R3 ; [+2]
        9 GETTABLEKS                       R2 R1 K3 ["nextPageCursor"]
       11 RETURN                           R2 1

PROTO_5:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 JUMPIFEQKNIL                     R1 ; [+4]
        4 GETUPVAL                         R1 0
        5 CALL                             R1 0 1
        6 NOT                              R0 R1
        7 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 LOADB                            R1 0
        4 GETUPVAL                         R2 1
        5 JUMPIFEQKNIL                     R2 ; [+4]
        7 GETUPVAL                         R2 1
        8 CALL                             R2 0 1
        9 NOT                              R1 R2
       10 JUMPIFNOT                        R1 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 2
       13 GETUPVAL                         R3 3
       14 MOVE                             R4 R0
       15 CALL                             R3 1 -1
       16 NAMECALL                         R1 R1 K0 ["dispatch"]
       18 CALL                             R1 -1 0
       19 GETUPVAL                         R1 2
       20 GETUPVAL                         R3 4
       21 LOADN                            R4 0
       22 CALL                             R3 1 -1
       23 NAMECALL                         R1 R1 K0 ["dispatch"]
       25 CALL                             R1 -1 0
       26 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+9]
        3 LOADB                            R1 0
        4 GETUPVAL                         R2 1
        5 JUMPIFEQKNIL                     R2 ; [+4]
        7 GETUPVAL                         R2 1
        8 CALL                             R2 0 1
        9 NOT                              R1 R2
       10 JUMPIFNOT                        R1 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K0 ["shouldDebugOverrideAssetLoading"]
       15 CALL                             R1 0 1
       16 JUMPIFNOT                        R1 ; [+32]
       17 GETIMPORT                        R1 K2 [print]
       19 GETIMPORT                        R2 K5 [string.format]
       21 LOADK                            R3 K6 ["handleGetCreationOverrideSuccess: curr=%s, loading=%s, target=%s"]
       22 GETUPVAL                         R5 3
       23 NAMECALL                         R5 R5 K7 ["getState"]
       25 CALL                             R5 1 1
       26 GETTABLEKS                       R5 R5 K8 ["currentPage"]
       28 FASTCALL1                        TOSTRING R5 ; [+2]
       29 GETIMPORT                        R4 K10 [tostring]
       31 CALL                             R4 1 1
       32 GETUPVAL                         R6 3
       33 NAMECALL                         R6 R6 K7 ["getState"]
       35 CALL                             R6 1 1
       36 GETTABLEKS                       R6 R6 K11 ["loadingPage"]
       38 FASTCALL1                        TOSTRING R6 ; [+2]
       39 GETIMPORT                        R5 K10 [tostring]
       41 CALL                             R5 1 1
       42 GETUPVAL                         R7 4
       43 FASTCALL1                        TOSTRING R7 ; [+2]
       44 GETIMPORT                        R6 K10 [tostring]
       46 CALL                             R6 1 1
       47 CALL                             R2 4 -1
       48 CALL                             R1 -1 0
       49 GETUPVAL                         R1 5
       50 JUMPIFNOT                        R1 ; [+116]
       51 GETTABLEKS                       R1 R0 K12 ["responseBody"]
       53 GETUPVAL                         R2 6
       54 GETTABLEKS                       R3 R1 K13 ["items"]
       56 CALL                             R2 1 1
       57 GETTABLEKS                       R3 R1 K14 ["nextPageToken"]
       59 GETUPVAL                         R4 4
       60 JUMPIFNOTEQKN                    R4 K15 [1] ; [+42]
       62 GETUPVAL                         R4 7
       63 CALL                             R4 0 1
       64 JUMPIF                           R4 ; [+5]
       65 GETIMPORT                        R4 K18 [table.sort]
       67 MOVE                             R5 R2
       68 DUPCLOSURE                       R6 K19 [PROTO_2]
       69 CALL                             R4 2 0
       70 GETUPVAL                         R4 3
       71 GETUPVAL                         R6 8
       72 MOVE                             R7 R2
       73 CALL                             R6 1 -1
       74 NAMECALL                         R4 R4 K20 ["dispatch"]
       76 CALL                             R4 -1 0
       77 GETUPVAL                         R4 3
       78 GETUPVAL                         R6 9
       79 DUPTABLE                         R7 K22 [{"nextPageCursor"}]
       80 SETTABLEKS                       R3 R7 K21 ["nextPageCursor"]
       82 CALL                             R6 1 -1
       83 NAMECALL                         R4 R4 K20 ["dispatch"]
       85 CALL                             R4 -1 0
       86 GETUPVAL                         R4 0
       87 CALL                             R4 0 1
       88 JUMPIFNOT                        R4 ; [+70]
       89 GETUPVAL                         R4 3
       90 GETUPVAL                         R6 10
       91 DUPTABLE                         R7 K24 [{"fetchedAll"}]
       92 JUMPIFEQKNIL                     R3 ; [+2]
       94 LOADB                            R8 0 +1
       95 LOADB                            R8 1
       96 SETTABLEKS                       R8 R7 K23 ["fetchedAll"]
       98 CALL                             R6 1 -1
       99 NAMECALL                         R4 R4 K20 ["dispatch"]
      101 CALL                             R4 -1 0
      102 JUMP                             ; [+56]
      103 GETUPVAL                         R4 3
      104 NAMECALL                         R4 R4 K7 ["getState"]
      106 CALL                             R4 1 1
      107 GETTABLEKS                       R4 R4 K25 ["resultsArray"]
      109 JUMPIF                           R4 ; [+2]
      110 NEWTABLE                         R4 0 0
      112 GETUPVAL                         R5 11
      113 GETTABLEKS                       R5 R5 K26 ["List"]
      115 GETTABLEKS                       R5 R5 K27 ["join"]
      117 MOVE                             R6 R4
      118 MOVE                             R7 R2
      119 CALL                             R5 2 1
      120 GETUPVAL                         R6 7
      121 CALL                             R6 0 1
      122 JUMPIF                           R6 ; [+5]
      123 GETIMPORT                        R6 K18 [table.sort]
      125 MOVE                             R7 R5
      126 DUPCLOSURE                       R8 K19 [PROTO_2]
      127 CALL                             R6 2 0
      128 JUMPIFNOTEQKNIL                  R3 ; [+2]
      130 LOADB                            R6 0 +1
      131 LOADB                            R6 1
      132 NOT                              R7 R6
      133 GETUPVAL                         R8 3
      134 GETUPVAL                         R10 8
      135 MOVE                             R11 R5
      136 CALL                             R10 1 -1
      137 NAMECALL                         R8 R8 K20 ["dispatch"]
      139 CALL                             R8 -1 0
      140 GETUPVAL                         R8 3
      141 GETUPVAL                         R10 10
      142 DUPTABLE                         R11 K24 [{"fetchedAll"}]
      143 SETTABLEKS                       R7 R11 K23 ["fetchedAll"]
      145 CALL                             R10 1 -1
      146 NAMECALL                         R8 R8 K20 ["dispatch"]
      148 CALL                             R8 -1 0
      149 JUMPIFNOT                        R6 ; [+9]
      150 GETUPVAL                         R8 3
      151 GETUPVAL                         R10 9
      152 DUPTABLE                         R11 K22 [{"nextPageCursor"}]
      153 SETTABLEKS                       R3 R11 K21 ["nextPageCursor"]
      155 CALL                             R10 1 -1
      156 NAMECALL                         R8 R8 K20 ["dispatch"]
      158 CALL                             R8 -1 0
      159 GETUPVAL                         R4 3
      160 GETUPVAL                         R6 12
      161 GETUPVAL                         R7 4
      162 CALL                             R6 1 -1
      163 NAMECALL                         R4 R4 K20 ["dispatch"]
      165 CALL                             R4 -1 0
      166 JUMP                             ; [+81]
      167 GETTABLEKS                       R1 R0 K12 ["responseBody"]
      169 GETUPVAL                         R2 13
      170 GETTABLEKS                       R3 R1 K28 ["data"]
      172 CALL                             R2 1 1
      173 GETUPVAL                         R4 14
      174 JUMPIFNOT                        R4 ; [+6]
      175 GETUPVAL                         R4 15
      176 CALL                             R4 0 1
      177 JUMPIFNOT                        R4 ; [+3]
      178 GETTABLEKS                       R3 R1 K29 ["nextCursor"]
      180 JUMP                             ; [+2]
      181 GETTABLEKS                       R3 R1 K21 ["nextPageCursor"]
      183 GETUPVAL                         R4 4
      184 JUMPIFNOTEQKN                    R4 K15 [1] ; [+25]
      186 GETUPVAL                         R4 3
      187 GETUPVAL                         R6 8
      188 MOVE                             R7 R2
      189 CALL                             R6 1 -1
      190 NAMECALL                         R4 R4 K20 ["dispatch"]
      192 CALL                             R4 -1 0
      193 GETUPVAL                         R4 3
      194 GETUPVAL                         R6 9
      195 DUPTABLE                         R7 K22 [{"nextPageCursor"}]
      196 SETTABLEKS                       R3 R7 K21 ["nextPageCursor"]
      198 CALL                             R6 1 -1
      199 NAMECALL                         R4 R4 K20 ["dispatch"]
      201 CALL                             R4 -1 0
      202 GETUPVAL                         R4 3
      203 GETUPVAL                         R6 12
      204 LOADN                            R7 1
      205 CALL                             R6 1 -1
      206 NAMECALL                         R4 R4 K20 ["dispatch"]
      208 CALL                             R4 -1 0
      209 JUMP                             ; [+38]
      210 GETUPVAL                         R4 3
      211 NAMECALL                         R4 R4 K7 ["getState"]
      213 CALL                             R4 1 1
      214 GETTABLEKS                       R4 R4 K30 ["overrideCursor"]
      216 JUMPIFNOTEQKNIL                  R3 ; [+2]
      218 LOADB                            R5 0 +1
      219 LOADB                            R5 1
      220 NOT                              R6 R5
      221 JUMPIFNOT                        R5 ; [+4]
      222 DUPTABLE                         R7 K22 [{"nextPageCursor"}]
      223 SETTABLEKS                       R3 R7 K21 ["nextPageCursor"]
      225 MOVE                             R4 R7
      226 GETUPVAL                         R7 3
      227 GETUPVAL                         R9 16
      228 MOVE                             R10 R2
      229 MOVE                             R11 R6
      230 CALL                             R9 2 -1
      231 NAMECALL                         R7 R7 K20 ["dispatch"]
      233 CALL                             R7 -1 0
      234 GETUPVAL                         R7 3
      235 GETUPVAL                         R9 9
      236 MOVE                             R10 R4
      237 CALL                             R9 1 -1
      238 NAMECALL                         R7 R7 K20 ["dispatch"]
      240 CALL                             R7 -1 0
      241 GETUPVAL                         R7 3
      242 GETUPVAL                         R9 12
      243 GETUPVAL                         R10 4
      244 CALL                             R9 1 -1
      245 NAMECALL                         R7 R7 K20 ["dispatch"]
      247 CALL                             R7 -1 0
      248 GETUPVAL                         R1 3
      249 GETUPVAL                         R3 17
      250 LOADN                            R4 0
      251 CALL                             R3 1 -1
      252 NAMECALL                         R1 R1 K20 ["dispatch"]
      254 CALL                             R1 -1 0
      255 RETURN                           R0 0

PROTO_8:
        0 NAMECALL                         R2 R0 K1 ["getState"]
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R2 R2 K2 ["loadingPage"]
        5 ORK                              R1 R2 K0 [0]
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+5]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K3 ["isCatalogAsset"]
       12 GETUPVAL                         R3 2
       13 CALL                             R2 1 1
       14 NOT                              R3 R2
       15 GETUPVAL                         R4 3
       16 GETTABLEKS                       R4 R4 K4 ["shouldDebugOverrideAssetLoading"]
       18 CALL                             R4 0 1
       19 JUMPIFNOT                        R4 ; [+30]
       20 GETIMPORT                        R4 K6 [print]
       22 GETIMPORT                        R5 K9 [string.format]
       24 LOADK                            R6 K10 ["GetOverrideAssetRequest: curr=%s, loading=%s, target=%s"]
       25 NAMECALL                         R8 R0 K1 ["getState"]
       27 CALL                             R8 1 1
       28 GETTABLEKS                       R8 R8 K11 ["currentPage"]
       30 FASTCALL1                        TOSTRING R8 ; [+2]
       31 GETIMPORT                        R7 K13 [tostring]
       33 CALL                             R7 1 1
       34 NAMECALL                         R9 R0 K1 ["getState"]
       36 CALL                             R9 1 1
       37 GETTABLEKS                       R9 R9 K2 ["loadingPage"]
       39 FASTCALL1                        TOSTRING R9 ; [+2]
       40 GETIMPORT                        R8 K13 [tostring]
       42 CALL                             R8 1 1
       43 GETUPVAL                         R10 4
       44 FASTCALL1                        TOSTRING R10 ; [+2]
       45 GETIMPORT                        R9 K13 [tostring]
       47 CALL                             R9 1 1
       48 CALL                             R5 4 -1
       49 CALL                             R4 -1 0
       50 GETUPVAL                         R4 4
       51 LOADN                            R5 1
       52 JUMPIFNOTLT                      R5 R4 ; [+30]
       54 NAMECALL                         R4 R0 K1 ["getState"]
       56 CALL                             R4 1 1
       57 GETTABLEKS                       R4 R4 K14 ["fetchedAll"]
       59 JUMPIFNOT                        R4 ; [+10]
       60 GETUPVAL                         R4 3
       61 GETTABLEKS                       R4 R4 K4 ["shouldDebugOverrideAssetLoading"]
       63 CALL                             R4 0 1
       64 JUMPIFNOT                        R4 ; [+4]
       65 GETIMPORT                        R4 K6 [print]
       67 LOADK                            R5 K15 ["GetOverrideAssetRequest: fetchedAll, stopping"]
       68 CALL                             R4 1 0
       69 RETURN                           R0 0
       70 GETUPVAL                         R4 4
       71 JUMPIFNOTLE                      R4 R1 ; [+11]
       73 GETUPVAL                         R4 3
       74 GETTABLEKS                       R4 R4 K4 ["shouldDebugOverrideAssetLoading"]
       76 CALL                             R4 0 1
       77 JUMPIFNOT                        R4 ; [+4]
       78 GETIMPORT                        R4 K6 [print]
       80 LOADK                            R5 K16 ["GetOverrideAssetRequest: loadingPage >= targetPage, stopping"]
       81 CALL                             R4 1 0
       82 RETURN                           R0 0
       83 GETUPVAL                         R4 3
       84 GETTABLEKS                       R4 R4 K4 ["shouldDebugOverrideAssetLoading"]
       86 CALL                             R4 0 1
       87 JUMPIFNOT                        R4 ; [+4]
       88 GETIMPORT                        R4 K6 [print]
       90 LOADK                            R5 K17 ["GetOverrideAssetRequest: continuing to run request"]
       91 CALL                             R4 1 0
       92 GETUPVAL                         R6 5
       93 GETUPVAL                         R7 4
       94 CALL                             R6 1 -1
       95 NAMECALL                         R4 R0 K18 ["dispatch"]
       97 CALL                             R4 -1 0
       98 NEWCLOSURE                       R4 P0
       99 CAPTURE                          UPVAL U6
      100 NEWCLOSURE                       R5 P1
      101 CAPTURE                          UPVAL U7
      102 CAPTURE                          UPVAL U6
      103 CAPTURE                          VAL R0
      104 CAPTURE                          UPVAL U8
      105 CAPTURE                          UPVAL U5
      106 NEWCLOSURE                       R6 P2
      107 CAPTURE                          UPVAL U7
      108 CAPTURE                          UPVAL U6
      109 CAPTURE                          UPVAL U3
      110 CAPTURE                          VAL R0
      111 CAPTURE                          UPVAL U4
      112 CAPTURE                          VAL R3
      113 CAPTURE                          UPVAL U9
      114 CAPTURE                          UPVAL U10
      115 CAPTURE                          UPVAL U11
      116 CAPTURE                          UPVAL U12
      117 CAPTURE                          UPVAL U13
      118 CAPTURE                          UPVAL U14
      119 CAPTURE                          UPVAL U15
      120 CAPTURE                          UPVAL U16
      121 CAPTURE                          VAL R2
      122 CAPTURE                          UPVAL U17
      123 CAPTURE                          UPVAL U18
      124 CAPTURE                          UPVAL U5
      125 JUMPIFNOT                        R3 ; [+57]
      126 NAMECALL                         R8 R0 K1 ["getState"]
      128 CALL                             R8 1 1
      129 GETTABLEKS                       R8 R8 K19 ["overrideCursor"]
      131 LOADK                            R7 K20 [""]
      132 GETTABLEKS                       R9 R8 K21 ["nextPageCursor"]
      134 JUMPIFNOT                        R9 ; [+2]
      135 GETTABLEKS                       R7 R8 K21 ["nextPageCursor"]
      137 GETUPVAL                         R8 19
      138 DUPTABLE                         R10 K31 [{["query"], ["assetType"], ["scopeParams"], ["maxPageSize"], ["pageToken"], ["includeFolders"] = False, ["sources"] = "created"}]
      139 GETUPVAL                         R12 7
      140 CALL                             R12 0 1
      141 JUMPIFNOT                        R12 ; [+3]
      142 GETUPVAL                         R12 20
      143 ORK                              R11 R12 K20 [""]
      144 JUMP                             ; [+1]
      145 LOADK                            R11 K20 [""]
      146 SETTABLEKS                       R11 R10 K22 ["query"]
      148 GETUPVAL                         R12 21
      149 JUMPIFNOTEQKS                    R12 K32 ["AnimationGraph"] ; [+3]
      151 LOADK                            R11 K32 ["AnimationGraph"]
      152 JUMP                             ; [+3]
      153 GETUPVAL                         R11 2
      154 GETTABLEKS                       R11 R11 K33 ["Name"]
      156 SETTABLEKS                       R11 R10 K23 ["assetType"]
      158 DUPTABLE                         R11 K36 [{"Id", "Type"}]
      159 GETUPVAL                         R12 22
      160 SETTABLEKS                       R12 R11 K34 ["Id"]
      162 GETUPVAL                         R12 23
      163 SETTABLEKS                       R12 R11 K35 ["Type"]
      165 SETTABLEKS                       R11 R10 K24 ["scopeParams"]
      167 GETUPVAL                         R11 24
      168 GETTABLEKS                       R11 R11 K37 ["CREATOR_INVENTORY_MAX_PAGE_SIZE"]
      170 SETTABLEKS                       R11 R10 K25 ["maxPageSize"]
      172 SETTABLEKS                       R7 R10 K26 ["pageToken"]
      174 NAMECALL                         R8 R8 K38 ["requestCreatorInventoryAssets"]
      176 CALL                             R8 2 1
      177 MOVE                             R10 R6
      178 MOVE                             R11 R5
      179 NAMECALL                         R8 R8 K39 ["andThen"]
      181 CALL                             R8 3 -1
      182 RETURN                           R8 -1
      183 LOADNIL                          R7
      184 GETUPVAL                         R8 23
      185 JUMPIFNOTEQKS                    R8 K40 ["Group"] ; [+2]
      187 GETUPVAL                         R7 22
      188 GETUPVAL                         R8 23
      189 JUMPIFNOTEQKS                    R8 K40 ["Group"] ; [+26]
      191 NAMECALL                         R9 R0 K1 ["getState"]
      193 CALL                             R9 1 1
      194 GETTABLEKS                       R9 R9 K19 ["overrideCursor"]
      196 LOADK                            R8 K20 [""]
      197 GETTABLEKS                       R10 R9 K21 ["nextPageCursor"]
      199 JUMPIFNOT                        R10 ; [+2]
      200 GETTABLEKS                       R8 R9 K21 ["nextPageCursor"]
      202 GETUPVAL                         R9 19
      203 LOADNIL                          R11
      204 MOVE                             R12 R8
      205 GETUPVAL                         R13 2
      206 MOVE                             R14 R7
      207 NAMECALL                         R9 R9 K41 ["getAssetGroupCreations"]
      209 CALL                             R9 5 1
      210 MOVE                             R11 R6
      211 MOVE                             R12 R5
      212 NAMECALL                         R9 R9 K39 ["andThen"]
      214 CALL                             R9 3 0
      215 RETURN                           R0 0
      216 NAMECALL                         R9 R0 K1 ["getState"]
      218 CALL                             R9 1 1
      219 GETTABLEKS                       R9 R9 K19 ["overrideCursor"]
      221 LOADK                            R8 K20 [""]
      222 GETTABLEKS                       R10 R9 K21 ["nextPageCursor"]
      224 JUMPIFNOT                        R10 ; [+2]
      225 GETTABLEKS                       R8 R9 K21 ["nextPageCursor"]
      227 GETUPVAL                         R9 19
      228 LOADNIL                          R11
      229 MOVE                             R12 R8
      230 GETUPVAL                         R13 2
      231 NAMECALL                         R9 R9 K42 ["getAssetCreations"]
      233 CALL                             R9 4 1
      234 MOVE                             R11 R6
      235 MOVE                             R12 R5
      236 NAMECALL                         R9 R9 K39 ["andThen"]
      238 CALL                             R9 3 -1
      239 RETURN                           R9 -1
      240 RETURN                           R0 0

PROTO_9:
        0 NEWCLOSURE                       R8 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          VAL R5
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          VAL R7
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 CAPTURE                          UPVAL U8
       13 CAPTURE                          UPVAL U9
       14 CAPTURE                          UPVAL U10
       15 CAPTURE                          UPVAL U11
       16 CAPTURE                          UPVAL U12
       17 CAPTURE                          UPVAL U13
       18 CAPTURE                          UPVAL U14
       19 CAPTURE                          UPVAL U15
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R6
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R4
       24 CAPTURE                          VAL R3
       25 CAPTURE                          UPVAL U16
       26 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Cryo"]
       17 CALL                             R2 1 1
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["Util"]
       22 GETIMPORT                        R4 K5 [require]
       24 GETTABLEKS                       R5 R3 K9 ["DebugFlags"]
       26 CALL                             R4 1 1
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R3 K10 ["Constants"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R3 K11 ["AssetConfigUtil"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K5 [require]
       39 GETTABLEKS                       R8 R0 K7 ["Src"]
       41 GETTABLEKS                       R8 R8 K12 ["Flags"]
       43 GETTABLEKS                       R8 R8 K13 ["getFFlagEnableUpdateAvatarItem"]
       45 CALL                             R7 1 1
       46 GETIMPORT                        R8 K5 [require]
       48 GETTABLEKS                       R9 R0 K7 ["Src"]
       50 GETTABLEKS                       R9 R9 K12 ["Flags"]
       52 GETTABLEKS                       R9 R9 K14 ["getFFlagAvatarVersioningPagination"]
       54 CALL                             R8 1 1
       55 GETIMPORT                        R9 K5 [require]
       57 GETTABLEKS                       R10 R0 K7 ["Src"]
       59 GETTABLEKS                       R10 R10 K12 ["Flags"]
       61 GETTABLEKS                       R10 R10 K15 ["getFFlagToolboxCreatorInventoryRemoveClientSort"]
       63 CALL                             R9 1 1
       64 GETIMPORT                        R10 K5 [require]
       66 GETTABLEKS                       R11 R0 K7 ["Src"]
       68 GETTABLEKS                       R11 R11 K12 ["Flags"]
       70 GETTABLEKS                       R11 R11 K16 ["getFFlagToolboxOverrideAssetServerSearch"]
       72 CALL                             R10 1 1
       73 GETTABLEKS                       R11 R0 K7 ["Src"]
       75 GETTABLEKS                       R11 R11 K17 ["Actions"]
       77 GETIMPORT                        R12 K5 [require]
       79 GETTABLEKS                       R13 R11 K18 ["NetworkError"]
       81 CALL                             R12 1 1
       82 GETIMPORT                        R13 K5 [require]
       84 GETTABLEKS                       R14 R11 K19 ["SetOverrideAssets"]
       86 CALL                             R13 1 1
       87 GETIMPORT                        R14 K5 [require]
       89 GETTABLEKS                       R15 R11 K20 ["SetLoadingPage"]
       91 CALL                             R14 1 1
       92 GETIMPORT                        R15 K5 [require]
       94 GETTABLEKS                       R16 R11 K21 ["UpdateOverrideAssetData"]
       96 CALL                             R15 1 1
       97 GETIMPORT                        R16 K5 [require]
       99 GETTABLEKS                       R17 R11 K22 ["UpdateAssetConfigStore"]
      101 CALL                             R16 1 1
      102 GETIMPORT                        R17 K5 [require]
      104 GETTABLEKS                       R18 R11 K23 ["SetCurrentPage"]
      106 CALL                             R17 1 1
      107 GETIMPORT                        R18 K5 [require]
      109 GETTABLEKS                       R19 R11 K24 ["SetOverrideCursor"]
      111 CALL                             R18 1 1
      112 DUPCLOSURE                       R19 K25 [PROTO_0]
      113 DUPCLOSURE                       R20 K26 [PROTO_1]
      114 DUPCLOSURE                       R21 K27 [PROTO_3]
      115 DUPCLOSURE                       R22 K28 [PROTO_4]
      116 DUPCLOSURE                       R23 K29 [PROTO_9]
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R4
      120 CAPTURE                          VAL R14
      121 CAPTURE                          VAL R10
      122 CAPTURE                          VAL R12
      123 CAPTURE                          VAL R20
      124 CAPTURE                          VAL R9
      125 CAPTURE                          VAL R13
      126 CAPTURE                          VAL R18
      127 CAPTURE                          VAL R16
      128 CAPTURE                          VAL R2
      129 CAPTURE                          VAL R17
      130 CAPTURE                          VAL R19
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R15
      133 CAPTURE                          VAL R5
      134 RETURN                           R23 1
