PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R5 R0
        2 GETIMPORT                        R4 K1 [type]
        4 CALL                             R4 1 1
        5 JUMPIFEQKS                       R4 K2 ["table"] ; [+2]
        7 LOADB                            R3 0 +1
        8 LOADB                            R3 1
        9 FASTCALL2K                       ASSERT R3 K3 ; [+4]
       11 LOADK                            R4 K3 ["ConfigDrivenForm template is missing a prop"]
       12 GETIMPORT                        R2 K5 [assert]
       14 CALL                             R2 2 0
       15 GETTABLEKS                       R2 R0 K6 ["literal"]
       17 JUMPIFEQKNIL                     R2 ; [+4]
       19 GETTABLEKS                       R2 R0 K6 ["literal"]
       21 RETURN                           R2 1
       22 GETTABLEKS                       R5 R0 K7 ["bindingPath"]
       24 FASTCALL1                        TYPE R5 ; [+2]
       25 GETIMPORT                        R4 K1 [type]
       27 CALL                             R4 1 1
       28 JUMPIFEQKS                       R4 K8 ["string"] ; [+2]
       30 LOADB                            R3 0 +1
       31 LOADB                            R3 1
       32 FASTCALL2K                       ASSERT R3 K9 ; [+4]
       34 LOADK                            R4 K9 ["ConfigDrivenForm prop has no binding path"]
       35 GETIMPORT                        R2 K5 [assert]
       37 CALL                             R2 2 0
       38 MOVE                             R2 R1
       39 GETIMPORT                        R3 K11 [string.gmatch]
       41 GETTABLEKS                       R4 R0 K7 ["bindingPath"]
       43 LOADK                            R5 K12 ["[^.]+"]
       44 CALL                             R3 2 3
       45 FORGPREP                         R3
       46 FASTCALL1                        TYPE R2 ; [+3]
       47 MOVE                             R11 R2
       48 GETIMPORT                        R10 K1 [type]
       50 CALL                             R10 1 1
       51 JUMPIFEQKS                       R10 K2 ["table"] ; [+2]
       53 LOADB                            R9 0 +1
       54 LOADB                            R9 1
       55 FASTCALL2K                       ASSERT R9 K13 ; [+4]
       57 LOADK                            R10 K13 ["ConfigDrivenForm binding traverses a non-object"]
       58 GETIMPORT                        R8 K5 [assert]
       60 CALL                             R8 2 0
       61 GETTABLE                         R2 R2 R6
       62 FORGLOOP                         R3 1 ; [-17]
       64 JUMPIFNOTEQKNIL                  R2 ; [+2]
       66 LOADB                            R4 0 +1
       67 LOADB                            R4 1
       68 FASTCALL2K                       ASSERT R4 K14 ; [+4]
       70 LOADK                            R5 K14 ["ConfigDrivenForm binding has no resolved value"]
       71 GETIMPORT                        R3 K5 [assert]
       73 CALL                             R3 2 0
       74 RETURN                           R2 1

PROTO_1:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["pageEntries"]
        3 JUMPIF                           R2 ; [+2]
        4 NEWTABLE                         R2 0 0
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 GETTABLEKS                       R7 R6 K1 ["inputData"]
       11 JUMPIFEQKNIL                     R7 ; [+9]
       13 GETTABLEKS                       R7 R6 K1 ["inputData"]
       15 GETTABLEKS                       R7 R7 K2 ["configDrivenForm"]
       17 JUMPIFEQKNIL                     R7 ; [+3]
       19 MOVE                             R1 R6
       20 JUMP                             ; [+2]
       21 FORGLOOP                         R2 2 ; [-13]
       23 LOADB                            R3 0
       24 JUMPIFEQKNIL                     R1 ; [+7]
       26 GETTABLEKS                       R4 R1 K3 ["pageEntry"]
       28 JUMPIFNOTEQKNIL                  R4 ; [+2]
       30 LOADB                            R3 0 +1
       31 LOADB                            R3 1
       32 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       34 LOADK                            R4 K4 ["Settings page has no ConfigDrivenForm entry"]
       35 GETIMPORT                        R2 K6 [assert]
       37 CALL                             R2 2 0
       38 GETTABLEKS                       R2 R1 K3 ["pageEntry"]
       40 GETTABLEKS                       R2 R2 K7 ["robloxComponent"]
       42 FASTCALL1                        TYPE R2 ; [+3]
       43 MOVE                             R6 R2
       44 GETIMPORT                        R5 K9 [type]
       46 CALL                             R5 1 1
       47 JUMPIFEQKS                       R5 K10 ["string"] ; [+2]
       49 LOADB                            R4 0 +1
       50 LOADB                            R4 1
       51 FASTCALL2K                       ASSERT R4 K11 ; [+4]
       53 LOADK                            R5 K11 ["ConfigDrivenForm entry has no component"]
       54 GETIMPORT                        R3 K6 [assert]
       56 CALL                             R3 2 0
       57 LOADNIL                          R3
       58 GETTABLEKS                       R4 R0 K12 ["templates"]
       60 JUMPIF                           R4 ; [+2]
       61 NEWTABLE                         R4 0 0
       63 LOADNIL                          R5
       64 LOADNIL                          R6
       65 FORGPREP                         R4
       66 GETTABLEKS                       R9 R8 K7 ["robloxComponent"]
       68 JUMPIFNOTEQ                      R9 R2 ; [+16]
       70 JUMPIFEQKNIL                     R3 ; [+2]
       72 LOADB                            R10 0 +1
       73 LOADB                            R10 1
       74 LOADK                            R11 K13 ["Multiple templates resolved for %*"]
       75 MOVE                             R13 R2
       76 NAMECALL                         R11 R11 K14 ["format"]
       78 CALL                             R11 2 1
       79 FASTCALL2                        ASSERT R10 R11 ; [+3]
       81 GETIMPORT                        R9 K6 [assert]
       83 CALL                             R9 2 0
       84 MOVE                             R3 R8
       85 FORGLOOP                         R4 2 ; [-20]
       87 JUMPIFNOTEQKNIL                  R3 ; [+2]
       89 LOADB                            R5 0 +1
       90 LOADB                            R5 1
       91 LOADK                            R6 K15 ["No template resolved for %*"]
       92 MOVE                             R8 R2
       93 NAMECALL                         R6 R6 K14 ["format"]
       95 CALL                             R6 2 1
       96 FASTCALL2                        ASSERT R5 R6 ; [+3]
       98 GETIMPORT                        R4 K6 [assert]
      100 CALL                             R4 2 0
      101 GETTABLEKS                       R4 R3 K16 ["template"]
      103 JUMPIFNOT                        R4 ; [+4]
      104 GETTABLEKS                       R4 R3 K16 ["template"]
      106 GETTABLEKS                       R4 R4 K2 ["configDrivenForm"]
      108 LOADB                            R6 0
      109 JUMPIFEQKNIL                     R4 ; [+11]
      111 GETTABLEKS                       R8 R4 K17 ["props"]
      113 FASTCALL1                        TYPE R8 ; [+2]
      114 GETIMPORT                        R7 K9 [type]
      116 CALL                             R7 1 1
      117 JUMPIFEQKS                       R7 K18 ["table"] ; [+2]
      119 LOADB                            R6 0 +1
      120 LOADB                            R6 1
      121 LOADK                            R7 K19 ["Template for %* is not ConfigDrivenFormSchema"]
      122 MOVE                             R9 R2
      123 NAMECALL                         R7 R7 K14 ["format"]
      125 CALL                             R7 2 1
      126 FASTCALL2                        ASSERT R6 R7 ; [+3]
      128 GETIMPORT                        R5 K6 [assert]
      130 CALL                             R5 2 0
      131 GETTABLEKS                       R5 R4 K17 ["props"]
      133 GETTABLEKS                       R7 R5 K20 ["version"]
      135 JUMPIFNOT                        R7 ; [+8]
      136 GETTABLEKS                       R8 R5 K20 ["version"]
      138 GETTABLEKS                       R8 R8 K21 ["literal"]
      140 JUMPIFNOTEQKNIL                  R8 ; [+2]
      142 LOADB                            R7 0 +1
      143 LOADB                            R7 1
      144 FASTCALL2K                       ASSERT R7 K22 ; [+4]
      146 LOADK                            R8 K22 ["ConfigDrivenForm version must be a template literal"]
      147 GETIMPORT                        R6 K6 [assert]
      149 CALL                             R6 2 0
      150 GETTABLEKS                       R7 R5 K23 ["layout"]
      152 JUMPIFNOT                        R7 ; [+8]
      153 GETTABLEKS                       R8 R5 K23 ["layout"]
      155 GETTABLEKS                       R8 R8 K21 ["literal"]
      157 JUMPIFNOTEQKNIL                  R8 ; [+2]
      159 LOADB                            R7 0 +1
      160 LOADB                            R7 1
      161 FASTCALL2K                       ASSERT R7 K24 ; [+4]
      163 LOADK                            R8 K24 ["ConfigDrivenForm layout must be a template literal"]
      164 GETIMPORT                        R6 K6 [assert]
      166 CALL                             R6 2 0
      167 GETTABLEKS                       R6 R1 K1 ["inputData"]
      169 GETTABLEKS                       R6 R6 K2 ["configDrivenForm"]
      171 GETUPVAL                         R7 0
      172 GETTABLEKS                       R8 R5 K20 ["version"]
      174 MOVE                             R9 R6
      175 CALL                             R7 2 1
      176 GETUPVAL                         R8 0
      177 GETTABLEKS                       R9 R5 K23 ["layout"]
      179 MOVE                             R10 R6
      180 CALL                             R8 2 1
      181 GETUPVAL                         R9 0
      182 GETTABLEKS                       R10 R5 K25 ["saved"]
      184 MOVE                             R11 R6
      185 CALL                             R9 2 1
      186 GETUPVAL                         R10 0
      187 GETTABLEKS                       R11 R5 K26 ["catalogs"]
      189 MOVE                             R12 R6
      190 CALL                             R10 2 1
      191 GETUPVAL                         R11 0
      192 GETTABLEKS                       R12 R5 K27 ["capabilities"]
      194 MOVE                             R13 R6
      195 CALL                             R11 2 1
      196 FASTCALL1                        TYPE R7 ; [+3]
      197 MOVE                             R15 R7
      198 GETIMPORT                        R14 K9 [type]
      200 CALL                             R14 1 1
      201 JUMPIFEQKS                       R14 K10 ["string"] ; [+2]
      203 LOADB                            R13 0 +1
      204 LOADB                            R13 1
      205 FASTCALL2K                       ASSERT R13 K28 ; [+4]
      207 LOADK                            R14 K28 ["ConfigDrivenForm version must be a string"]
      208 GETIMPORT                        R12 K6 [assert]
      210 CALL                             R12 2 0
      211 FASTCALL1                        TYPE R8 ; [+3]
      212 MOVE                             R15 R8
      213 GETIMPORT                        R14 K9 [type]
      215 CALL                             R14 1 1
      216 JUMPIFEQKS                       R14 K18 ["table"] ; [+2]
      218 LOADB                            R13 0 +1
      219 LOADB                            R13 1
      220 FASTCALL2K                       ASSERT R13 K29 ; [+4]
      222 LOADK                            R14 K29 ["ConfigDrivenForm layout must be an object"]
      223 GETIMPORT                        R12 K6 [assert]
      225 CALL                             R12 2 0
      226 FASTCALL1                        TYPE R9 ; [+3]
      227 MOVE                             R15 R9
      228 GETIMPORT                        R14 K9 [type]
      230 CALL                             R14 1 1
      231 JUMPIFEQKS                       R14 K18 ["table"] ; [+2]
      233 LOADB                            R13 0 +1
      234 LOADB                            R13 1
      235 FASTCALL2K                       ASSERT R13 K30 ; [+4]
      237 LOADK                            R14 K30 ["ConfigDrivenForm saved must be an object"]
      238 GETIMPORT                        R12 K6 [assert]
      240 CALL                             R12 2 0
      241 FASTCALL1                        TYPE R10 ; [+3]
      242 MOVE                             R15 R10
      243 GETIMPORT                        R14 K9 [type]
      245 CALL                             R14 1 1
      246 JUMPIFEQKS                       R14 K18 ["table"] ; [+2]
      248 LOADB                            R13 0 +1
      249 LOADB                            R13 1
      250 FASTCALL2K                       ASSERT R13 K31 ; [+4]
      252 LOADK                            R14 K31 ["ConfigDrivenForm catalogs must be an object"]
      253 GETIMPORT                        R12 K6 [assert]
      255 CALL                             R12 2 0
      256 FASTCALL1                        TYPE R11 ; [+3]
      257 MOVE                             R15 R11
      258 GETIMPORT                        R14 K9 [type]
      260 CALL                             R14 1 1
      261 JUMPIFEQKS                       R14 K18 ["table"] ; [+2]
      263 LOADB                            R13 0 +1
      264 LOADB                            R13 1
      265 FASTCALL2K                       ASSERT R13 K32 ; [+4]
      267 LOADK                            R14 K32 ["ConfigDrivenForm capabilities must be an object"]
      268 GETIMPORT                        R12 K6 [assert]
      270 CALL                             R12 2 0
      271 DUPTABLE                         R12 K33 [{"version", "layout", "saved", "catalogs", "capabilities"}]
      272 SETTABLEKS                       R7 R12 K20 ["version"]
      274 SETTABLEKS                       R8 R12 K23 ["layout"]
      276 SETTABLEKS                       R9 R12 K25 ["saved"]
      278 SETTABLEKS                       R10 R12 K26 ["catalogs"]
      280 SETTABLEKS                       R11 R12 K27 ["capabilities"]
      282 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 CAPTURE                          VAL R0
        4 RETURN                           R1 1
