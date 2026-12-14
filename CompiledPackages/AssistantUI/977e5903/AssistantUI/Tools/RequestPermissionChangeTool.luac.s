PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["expiresAtMs"]
        6 JUMPIFNOTLE                      R6 R0 ; [+4]
        8 GETUPVAL                         R6 0
        9 LOADNIL                          R7
       10 SETTABLE                         R7 R6 R4
       11 FORGLOOP                         R1 2 ; [-8]
       13 RETURN                           R0 0

PROTO_1:
        0 LENGTH                           R1 R0
        1 JUMPIFEQKN                       R1 K0 [0] ; [+5]
        3 LENGTH                           R1 R0
        4 LOADN                            R2 253
        5 JUMPIFNOTLT                      R2 R1 ; [+3]
        7 LOADB                            R1 0
        8 RETURN                           R1 1
        9 MOVE                             R1 R0
       10 LOADN                            R4 1
       11 LOADN                            R5 2
       12 FASTCALL3                        STRING_SUB R1 R4 R5
       14 MOVE                             R3 R1
       15 GETIMPORT                        R2 K3 [string.sub]
       17 CALL                             R2 3 1
       18 JUMPIFNOTEQKS                    R2 K4 ["*."] ; [+22]
       20 FASTCALL2K                       STRING_SUB R1 K5 ; [+5]
       22 MOVE                             R3 R1
       23 LOADK                            R4 K5 [3]
       24 GETIMPORT                        R2 K3 [string.sub]
       26 CALL                             R2 2 1
       27 MOVE                             R1 R2
       28 LENGTH                           R2 R1
       29 JUMPIFEQKN                       R2 K0 [0] ; [+9]
       31 GETIMPORT                        R2 K7 [string.find]
       33 MOVE                             R3 R1
       34 LOADK                            R4 K8 ["."]
       35 LOADN                            R5 1
       36 LOADB                            R6 1
       37 CALL                             R2 4 1
       38 JUMPIF                           R2 ; [+2]
       39 LOADB                            R2 0
       40 RETURN                           R2 1
       41 GETIMPORT                        R2 K7 [string.find]
       43 MOVE                             R3 R1
       44 LOADK                            R4 K9 ["[^A-Za-z0-9%-%.]"]
       45 CALL                             R2 2 1
       46 JUMPIFNOT                        R2 ; [+2]
       47 LOADB                            R2 0
       48 RETURN                           R2 1
       49 LOADN                            R4 1
       50 LOADN                            R5 1
       51 FASTCALL3                        STRING_SUB R1 R4 R5
       53 MOVE                             R3 R1
       54 GETIMPORT                        R2 K3 [string.sub]
       56 CALL                             R2 3 1
       57 JUMPIFEQKS                       R2 K8 ["."] ; [+16]
       59 FASTCALL2K                       STRING_SUB R1 K10 ; [+5]
       61 MOVE                             R3 R1
       62 LOADK                            R4 K10 [-1]
       63 GETIMPORT                        R2 K3 [string.sub]
       65 CALL                             R2 2 1
       66 JUMPIFEQKS                       R2 K8 ["."] ; [+7]
       68 GETIMPORT                        R2 K7 [string.find]
       70 MOVE                             R3 R1
       71 LOADK                            R4 K11 ["%.%."]
       72 CALL                             R2 2 1
       73 JUMPIFNOT                        R2 ; [+2]
       74 LOADB                            R2 0
       75 RETURN                           R2 1
       76 GETIMPORT                        R2 K13 [string.gmatch]
       78 MOVE                             R3 R1
       79 LOADK                            R4 K14 ["[^%.]+"]
       80 CALL                             R2 2 3
       81 FORGPREP                         R2
       82 LENGTH                           R7 R5
       83 LOADN                            R8 63
       84 JUMPIFNOTLT                      R8 R7 ; [+3]
       86 LOADB                            R7 0
       87 RETURN                           R7 1
       88 LOADN                            R9 1
       89 LOADN                            R10 1
       90 FASTCALL3                        STRING_SUB R5 R9 R10
       92 MOVE                             R8 R5
       93 GETIMPORT                        R7 K3 [string.sub]
       95 CALL                             R7 3 1
       96 JUMPIFEQKS                       R7 K15 ["-"] ; [+10]
       98 FASTCALL2K                       STRING_SUB R5 K10 ; [+5]
      100 MOVE                             R8 R5
      101 LOADK                            R9 K10 [-1]
      102 GETIMPORT                        R7 K3 [string.sub]
      104 CALL                             R7 2 1
      105 JUMPIFNOTEQKS                    R7 K15 ["-"] ; [+3]
      107 LOADB                            R7 0
      108 RETURN                           R7 1
      109 FORGLOOP                         R2 1 ; [-28]
      111 LOADB                            R2 1
      112 RETURN                           R2 1

PROTO_2:
        0 LOADB                            R2 0
        1 MOVE                             R3 R0
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 GETIMPORT                        R8 K2 [table.find]
        7 MOVE                             R9 R1
        8 MOVE                             R10 R7
        9 CALL                             R8 2 1
       10 JUMPIF                           R8 ; [+13]
       11 LOADB                            R2 1
       12 GETIMPORT                        R8 K4 [string.find]
       14 MOVE                             R9 R7
       15 LOADK                            R10 K5 ["%c"]
       16 CALL                             R8 2 1
       17 JUMPIF                           R8 ; [+4]
       18 GETUPVAL                         R8 0
       19 MOVE                             R9 R7
       20 CALL                             R8 1 1
       21 JUMPIF                           R8 ; [+2]
       22 LOADK                            R8 K6 ["Invalid HTTP domain: must be a valid hostname (e.g. \"example.com\" or \"*.example.com\")"]
       23 RETURN                           R8 1
       24 FORGLOOP                         R3 2 ; [-20]
       26 JUMPIFNOT                        R2 ; [+10]
       27 LENGTH                           R3 R0
       28 LOADN                            R4 50
       29 JUMPIFNOTLT                      R4 R3 ; [+7]
       31 LOADK                            R3 K7 ["http_domains can have at most %* domains"]
       32 LOADN                            R5 50
       33 NAMECALL                         R3 R3 K8 ["format"]
       35 CALL                             R3 2 1
       36 RETURN                           R3 1
       37 LOADNIL                          R3
       38 RETURN                           R3 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["permission"]
        4 JUMPIFNOTEQKNIL                  R2 ; [+5]
        6 GETTABLEKS                       R2 R0 K1 ["allowed"]
        8 JUMPIFEQKNIL                     R2 ; [+42]
       10 GETTABLEKS                       R3 R0 K0 ["permission"]
       12 FASTCALL1                        TYPEOF R3 ; [+2]
       13 GETIMPORT                        R2 K3 [typeof]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+5]
       18 GETTABLEKS                       R2 R0 K0 ["permission"]
       20 JUMPIFNOTEQKS                    R2 K5 [""] ; [+4]
       22 LOADNIL                          R2
       23 LOADK                            R3 K6 ["permission must be a non-empty string"]
       24 RETURN                           R2 2
       25 GETTABLEKS                       R3 R0 K1 ["allowed"]
       27 FASTCALL1                        TYPEOF R3 ; [+2]
       28 GETIMPORT                        R2 K3 [typeof]
       30 CALL                             R2 1 1
       31 JUMPIFEQKS                       R2 K7 ["boolean"] ; [+4]
       33 LOADNIL                          R2
       34 LOADK                            R3 K8 ["allowed must be a boolean"]
       35 RETURN                           R2 2
       36 DUPTABLE                         R4 K9 [{"permission", "allowed"}]
       37 GETTABLEKS                       R5 R0 K0 ["permission"]
       39 SETTABLEKS                       R5 R4 K0 ["permission"]
       41 GETTABLEKS                       R5 R0 K1 ["allowed"]
       43 SETTABLEKS                       R5 R4 K1 ["allowed"]
       45 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       47 MOVE                             R3 R1
       48 GETIMPORT                        R2 K12 [table.insert]
       50 CALL                             R2 2 0
       51 GETTABLEKS                       R2 R0 K13 ["changes"]
       53 JUMPIFEQKNIL                     R2 ; [+67]
       55 GETTABLEKS                       R3 R0 K13 ["changes"]
       57 FASTCALL1                        TYPEOF R3 ; [+2]
       58 GETIMPORT                        R2 K3 [typeof]
       60 CALL                             R2 1 1
       61 JUMPIFEQKS                       R2 K10 ["table"] ; [+4]
       63 LOADNIL                          R2
       64 LOADK                            R3 K14 ["changes must be an array of { permission, allowed }"]
       65 RETURN                           R2 2
       66 GETTABLEKS                       R2 R0 K13 ["changes"]
       68 LOADNIL                          R3
       69 LOADNIL                          R4
       70 FORGPREP                         R2
       71 FASTCALL1                        TYPEOF R6 ; [+3]
       72 MOVE                             R8 R6
       73 GETIMPORT                        R7 K3 [typeof]
       75 CALL                             R7 1 1
       76 JUMPIFNOTEQKS                    R7 K10 ["table"] ; [+13]
       78 GETTABLEKS                       R8 R6 K0 ["permission"]
       80 FASTCALL1                        TYPEOF R8 ; [+2]
       81 GETIMPORT                        R7 K3 [typeof]
       83 CALL                             R7 1 1
       84 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+5]
       86 GETTABLEKS                       R7 R6 K0 ["permission"]
       88 JUMPIFNOTEQKS                    R7 K5 [""] ; [+4]
       90 LOADNIL                          R7
       91 LOADK                            R8 K15 ["each change needs a non-empty permission"]
       92 RETURN                           R7 2
       93 GETTABLEKS                       R8 R6 K1 ["allowed"]
       95 FASTCALL1                        TYPEOF R8 ; [+2]
       96 GETIMPORT                        R7 K3 [typeof]
       98 CALL                             R7 1 1
       99 JUMPIFEQKS                       R7 K7 ["boolean"] ; [+4]
      101 LOADNIL                          R7
      102 LOADK                            R8 K16 ["each change needs allowed set to true or false"]
      103 RETURN                           R7 2
      104 DUPTABLE                         R9 K9 [{"permission", "allowed"}]
      105 GETTABLEKS                       R10 R6 K0 ["permission"]
      107 SETTABLEKS                       R10 R9 K0 ["permission"]
      109 GETTABLEKS                       R10 R6 K1 ["allowed"]
      111 SETTABLEKS                       R10 R9 K1 ["allowed"]
      113 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
      115 MOVE                             R8 R1
      116 GETIMPORT                        R7 K12 [table.insert]
      118 CALL                             R7 2 0
      119 FORGLOOP                         R2 2 ; [-49]
      121 LOADNIL                          R2
      122 GETTABLEKS                       R3 R0 K17 ["http_domains"]
      124 JUMPIFEQKNIL                     R3 ; [+57]
      126 GETTABLEKS                       R4 R0 K17 ["http_domains"]
      128 FASTCALL1                        TYPEOF R4 ; [+2]
      129 GETIMPORT                        R3 K3 [typeof]
      131 CALL                             R3 1 1
      132 JUMPIFEQKS                       R3 K10 ["table"] ; [+4]
      134 LOADNIL                          R3
      135 LOADK                            R4 K18 ["http_domains must be an array of strings"]
      136 RETURN                           R3 2
      137 NEWTABLE                         R3 0 0
      139 GETTABLEKS                       R4 R0 K17 ["http_domains"]
      141 LOADNIL                          R5
      142 LOADNIL                          R6
      143 FORGPREP                         R4
      144 FASTCALL1                        TYPEOF R8 ; [+3]
      145 MOVE                             R10 R8
      146 GETIMPORT                        R9 K3 [typeof]
      148 CALL                             R9 1 1
      149 JUMPIFNOTEQKS                    R9 K4 ["string"] ; [+7]
      151 GETIMPORT                        R9 K20 [string.match]
      153 MOVE                             R10 R8
      154 LOADK                            R11 K21 ["^%s*$"]
      155 CALL                             R9 2 1
      156 JUMPIFNOT                        R9 ; [+3]
      157 LOADNIL                          R9
      158 LOADK                            R10 K22 ["http_domains must only contain non-empty strings"]
      159 RETURN                           R9 2
      160 GETIMPORT                        R10 K20 [string.match]
      162 MOVE                             R11 R8
      163 LOADK                            R12 K23 ["^ *(.-) *$"]
      164 CALL                             R10 2 1
      165 OR                               R9 R10 R8
      166 GETIMPORT                        R10 K25 [table.find]
      168 MOVE                             R11 R3
      169 MOVE                             R12 R9
      170 CALL                             R10 2 1
      171 JUMPIF                           R10 ; [+7]
      172 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
      174 MOVE                             R11 R3
      175 MOVE                             R12 R9
      176 GETIMPORT                        R10 K12 [table.insert]
      178 CALL                             R10 2 0
      179 FORGLOOP                         R4 2 ; [-36]
      181 MOVE                             R2 R3
      182 LENGTH                           R3 R1
      183 JUMPIFNOTEQKN                    R3 K26 [0] ; [+6]
      185 JUMPIFNOTEQKNIL                  R2 ; [+4]
      187 LOADNIL                          R3
      188 LOADK                            R4 K27 ["Pass permission and allowed, changes, or http_domains."]
      189 RETURN                           R3 2
      190 DUPTABLE                         R3 K29 [{"changes", "httpDomains"}]
      191 SETTABLEKS                       R1 R3 K13 ["changes"]
      193 SETTABLEKS                       R2 R3 K28 ["httpDomains"]
      195 LOADNIL                          R4
      196 RETURN                           R3 2

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["reason"]
        2 FASTCALL1                        TYPEOF R2 ; [+2]
        3 GETIMPORT                        R1 K2 [typeof]
        5 CALL                             R1 1 1
        6 JUMPIFNOTEQKS                    R1 K3 ["string"] ; [+8]
        8 GETIMPORT                        R1 K5 [string.match]
       10 GETTABLEKS                       R2 R0 K0 ["reason"]
       12 LOADK                            R3 K6 ["^%s*$"]
       13 CALL                             R1 2 1
       14 JUMPIFNOT                        R1 ; [+3]
       15 LOADNIL                          R1
       16 LOADK                            R2 K7 ["reason must be a non-empty string"]
       17 RETURN                           R1 2
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K8 ["validateExperienceId"]
       21 GETTABLEKS                       R2 R0 K9 ["experience_id"]
       23 CALL                             R1 1 1
       24 JUMPIFNOT                        R1 ; [+3]
       25 LOADNIL                          R2
       26 MOVE                             R3 R1
       27 RETURN                           R2 2
       28 GETUPVAL                         R2 1
       29 MOVE                             R3 R0
       30 CALL                             R2 1 -1
       31 RETURN                           R2 -1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["permissions"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K1 ["key"]
        7 JUMPIFNOTEQ                      R7 R1 ; [+2]
        9 RETURN                           R6 1
       10 FORGLOOP                         R2 2 ; [-6]
       12 LOADNIL                          R2
       13 RETURN                           R2 1

PROTO_6:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R1
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLEKS                       R10 R8 K0 ["permission"]
       10 GETTABLEKS                       R11 R0 K1 ["permissions"]
       12 LOADNIL                          R12
       13 LOADNIL                          R13
       14 FORGPREP                         R11
       15 GETTABLEKS                       R16 R15 K2 ["key"]
       17 JUMPIFNOTEQ                      R16 R10 ; [+3]
       19 MOVE                             R9 R15
       20 JUMP                             ; [+3]
       21 FORGLOOP                         R11 2 ; [-7]
       23 LOADNIL                          R9
       24 JUMPIF                           R9 ; [+20]
       25 GETUPVAL                         R11 0
       26 GETTABLEKS                       R11 R11 K3 ["OPEN_CLOUD_PREFIX"]
       28 GETTABLEKS                       R12 R8 K0 ["permission"]
       30 CONCAT                           R10 R11 R12
       31 GETTABLEKS                       R11 R0 K1 ["permissions"]
       33 LOADNIL                          R12
       34 LOADNIL                          R13
       35 FORGPREP                         R11
       36 GETTABLEKS                       R16 R15 K2 ["key"]
       38 JUMPIFNOTEQ                      R16 R10 ; [+3]
       40 MOVE                             R9 R15
       41 JUMP                             ; [+3]
       42 FORGLOOP                         R11 2 ; [-7]
       44 LOADNIL                          R9
       45 JUMPIF                           R9 ; [+14]
       46 LOADNIL                          R10
       47 DUPTABLE                         R11 K7 [{["code"] = "UNSUPPORTED_PERMISSION", ["message"]}]
       48 LOADK                            R12 K8 ["%* isn't a permission this experience offers. Call %* for the keys."]
       49 GETTABLEKS                       R14 R8 K0 ["permission"]
       51 GETUPVAL                         R15 1
       52 GETTABLEKS                       R15 R15 K9 ["GetPermissions"]
       54 NAMECALL                         R12 R12 K10 ["format"]
       56 CALL                             R12 3 1
       57 SETTABLEKS                       R12 R11 K6 ["message"]
       59 RETURN                           R10 2
       60 GETTABLEKS                       R11 R9 K2 ["key"]
       62 GETTABLE                         R10 R3 R11
       63 JUMPIFNOT                        R10 ; [+11]
       64 LOADNIL                          R10
       65 DUPTABLE                         R11 K12 [{["code"] = "INVALID_ARGUMENT", ["message"]}]
       66 LOADK                            R12 K13 ["%* is listed more than once."]
       67 GETTABLEKS                       R14 R9 K2 ["key"]
       69 NAMECALL                         R12 R12 K10 ["format"]
       71 CALL                             R12 2 1
       72 SETTABLEKS                       R12 R11 K6 ["message"]
       74 RETURN                           R10 2
       75 GETTABLEKS                       R10 R9 K2 ["key"]
       77 LOADB                            R11 1
       78 SETTABLE                         R11 R3 R10
       79 GETTABLEKS                       R10 R8 K14 ["allowed"]
       81 JUMPIF                           R10 ; [+22]
       82 GETUPVAL                         R11 2
       83 GETTABLEKS                       R11 R11 K15 ["FFlagStudioAssistantPermissionsHideNetwork"]
       85 JUMPIFNOT                        R11 ; [+18]
       86 GETUPVAL                         R12 3
       87 GETTABLEKS                       R12 R12 K16 ["KEYS"]
       89 GETTABLEKS                       R13 R9 K2 ["key"]
       91 GETTABLE                         R11 R12 R13
       92 JUMPIFNOT                        R11 ; [+11]
       93 LOADNIL                          R11
       94 DUPTABLE                         R12 K18 [{["code"] = "FORCED_PERMISSION", ["message"]}]
       95 LOADK                            R13 K19 ["%* is always allowed in this experience, so it can't be denied."]
       96 GETTABLEKS                       R15 R9 K20 ["name"]
       98 NAMECALL                         R13 R13 K10 ["format"]
      100 CALL                             R13 2 1
      101 SETTABLEKS                       R13 R12 K6 ["message"]
      103 RETURN                           R11 2
      104 DUPTABLE                         R13 K21 [{"permission", "allowed"}]
      105 SETTABLEKS                       R9 R13 K0 ["permission"]
      107 GETTABLEKS                       R14 R8 K14 ["allowed"]
      109 SETTABLEKS                       R14 R13 K14 ["allowed"]
      111 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
      113 MOVE                             R12 R2
      114 GETIMPORT                        R11 K24 [table.insert]
      116 CALL                             R11 2 0
      117 FORGLOOP                         R4 2 ; [-110]
      119 MOVE                             R4 R2
      120 LOADNIL                          R5
      121 RETURN                           R4 2

PROTO_7:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETIMPORT                        R7 K2 [table.find]
        6 MOVE                             R8 R1
        7 MOVE                             R9 R6
        8 CALL                             R7 2 1
        9 JUMPIF                           R7 ; [+2]
       10 LOADB                            R7 0
       11 RETURN                           R7 1
       12 FORGLOOP                         R2 2 ; [-9]
       14 MOVE                             R2 R1
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 FORGPREP                         R2
       18 GETIMPORT                        R7 K2 [table.find]
       20 MOVE                             R8 R0
       21 MOVE                             R9 R6
       22 CALL                             R7 2 1
       23 JUMPIF                           R7 ; [+2]
       24 LOADB                            R7 0
       25 RETURN                           R7 1
       26 FORGLOOP                         R2 2 ; [-9]
       28 LOADB                            R2 1
       29 RETURN                           R2 1

PROTO_8:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 LOADK                            R10 K0 ["%*=%*"]
        7 GETTABLEKS                       R12 R7 K1 ["permission"]
        9 GETTABLEKS                       R12 R12 K2 ["key"]
       11 GETTABLEKS                       R14 R7 K3 ["allowed"]
       13 JUMPIFNOT                        R14 ; [+2]
       14 LOADK                            R13 K4 ["allow"]
       15 JUMP                             ; [+1]
       16 LOADK                            R13 K5 ["deny"]
       17 NAMECALL                         R10 R10 K6 ["format"]
       19 CALL                             R10 3 1
       20 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       22 MOVE                             R9 R2
       23 GETIMPORT                        R8 K9 [table.insert]
       25 CALL                             R8 2 0
       26 FORGLOOP                         R3 2 ; [-21]
       28 GETIMPORT                        R3 K11 [table.sort]
       30 MOVE                             R4 R2
       31 CALL                             R3 1 0
       32 JUMPIFNOT                        R1 ; [+23]
       33 GETIMPORT                        R3 K13 [table.clone]
       35 MOVE                             R4 R1
       36 CALL                             R3 1 1
       37 GETIMPORT                        R4 K11 [table.sort]
       39 MOVE                             R5 R3
       40 CALL                             R4 1 0
       41 LOADK                            R6 K14 ["http_domains=%*"]
       42 GETUPVAL                         R8 0
       43 MOVE                             R10 R3
       44 NAMECALL                         R8 R8 K15 ["JSONEncode"]
       46 CALL                             R8 2 1
       47 NAMECALL                         R6 R6 K6 ["format"]
       49 CALL                             R6 2 1
       50 FASTCALL2                        TABLE_INSERT R2 R6 ; [+4]
       52 MOVE                             R5 R2
       53 GETIMPORT                        R4 K9 [table.insert]
       55 CALL                             R4 2 0
       56 GETIMPORT                        R3 K17 [table.concat]
       58 MOVE                             R4 R2
       59 LOADK                            R5 K18 ["\n"]
       60 CALL                             R3 2 -1
       61 RETURN                           R3 -1

PROTO_9:
        0 JUMPIFNOT                        R0 ; [+2]
        1 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        3 LOADK                            R1 K1 ["An MCP client"]
        4 RETURN                           R1 1
        5 GETUPVAL                         R3 0
        6 GETTABLE                         R2 R3 R0
        7 OR                               R1 R2 R0
        8 RETURN                           R1 1

PROTO_10:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["%c+"]
        4 LOADK                            R4 K4 [" "]
        5 CALL                             R1 3 1
        6 GETIMPORT                        R2 K2 [string.gsub]
        8 MOVE                             R3 R1
        9 LOADK                            R4 K5 [" +"]
       10 LOADK                            R5 K4 [" "]
       11 CALL                             R2 3 1
       12 GETIMPORT                        R3 K2 [string.gsub]
       14 MOVE                             R4 R2
       15 LOADK                            R5 K6 ["\""]
       16 LOADK                            R6 K7 ["'"]
       17 CALL                             R3 3 1
       18 GETIMPORT                        R5 K9 [string.match]
       20 MOVE                             R6 R3
       21 LOADK                            R7 K10 ["^ *(.-) *$"]
       22 CALL                             R5 2 1
       23 OR                               R4 R5 R3
       24 GETIMPORT                        R5 K13 [utf8.offset]
       26 MOVE                             R6 R4
       27 LOADN                            R7 301
       28 CALL                             R5 2 1
       29 JUMPIFNOT                        R5 ; [+14]
       30 LENGTH                           R6 R4
       31 JUMPIFNOTLE                      R5 R6 ; [+12]
       33 LOADN                            R9 1
       34 SUBK                             R10 R5 K14 [1]
       35 FASTCALL3                        STRING_SUB R4 R9 R10
       37 MOVE                             R8 R4
       38 GETIMPORT                        R7 K16 [string.sub]
       40 CALL                             R7 3 1
       41 LOADK                            R8 K17 ["…"]
       42 CONCAT                           R6 R7 R8
       43 RETURN                           R6 1
       44 RETURN                           R4 1

PROTO_11:
        0 GETTABLEKS                       R2 R0 K0 ["kind"]
        2 JUMPIFNOTEQKS                    R2 K1 ["default"] ; [+3]
        4 LOADK                            R2 K2 ["your experiences that have no permissions of their own"]
        5 RETURN                           R2 1
        6 JUMPIFNOT                        R1 ; [+6]
        7 LOADK                            R2 K3 ["\"%*\""]
        8 MOVE                             R4 R1
        9 NAMECALL                         R2 R2 K4 ["format"]
       11 CALL                             R2 2 1
       12 RETURN                           R2 1
       13 LOADK                            R2 K5 ["experience %*"]
       14 GETTABLEKS                       R4 R0 K6 ["universeId"]
       16 NAMECALL                         R2 R2 K4 ["format"]
       18 CALL                             R2 2 1
       19 RETURN                           R2 1

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["permission"]
        2 GETTABLEKS                       R4 R2 K1 ["description"]
        4 JUMPIFEQKS                       R4 K2 [""] ; [+4]
        6 GETTABLEKS                       R3 R2 K1 ["description"]
        8 JUMP                             ; [+2]
        9 GETTABLEKS                       R3 R2 K3 ["name"]
       11 GETTABLEKS                       R5 R2 K4 ["category"]
       13 JUMPIFNOT                        R5 ; [+4]
       14 GETTABLEKS                       R5 R2 K4 ["category"]
       16 GETTABLE                         R4 R1 R5
       17 JUMP                             ; [+1]
       18 LOADNIL                          R4
       19 JUMPIFNOT                        R4 ; [+6]
       20 LOADK                            R5 K5 [" (%*)"]
       21 MOVE                             R7 R4
       22 NAMECALL                         R5 R5 K6 ["format"]
       24 CALL                             R5 2 1
       25 JUMP                             ; [+1]
       26 LOADK                            R5 K2 [""]
       27 LOADK                            R6 K7 ["\"%*\"%*"]
       28 MOVE                             R8 R3
       29 MOVE                             R9 R5
       30 NAMECALL                         R6 R6 K6 ["format"]
       32 CALL                             R6 3 1
       33 RETURN                           R6 1

PROTO_13:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["%c+"]
        4 LOADK                            R4 K4 [" "]
        5 CALL                             R1 3 1
        6 RETURN                           R1 1

PROTO_14:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETIMPORT                        R10 K2 [string.gsub]
        8 MOVE                             R11 R7
        9 LOADK                            R12 K3 ["%c+"]
       10 LOADK                            R13 K4 [" "]
       11 CALL                             R10 3 1
       12 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       14 MOVE                             R9 R2
       15 GETIMPORT                        R8 K7 [table.insert]
       17 CALL                             R8 2 0
       18 FORGLOOP                         R3 2 ; [-13]
       20 LENGTH                           R4 R2
       21 JUMPIFNOTEQKN                    R4 K8 [0] ; [+3]
       23 LOADK                            R3 K9 ["none"]
       24 JUMP                             ; [+5]
       25 GETIMPORT                        R3 K11 [table.concat]
       27 MOVE                             R4 R2
       28 LOADK                            R5 K12 [", "]
       29 CALL                             R3 2 1
       30 NEWTABLE                         R4 0 0
       32 MOVE                             R5 R0
       33 LOADNIL                          R6
       34 LOADNIL                          R7
       35 FORGPREP                         R5
       36 GETIMPORT                        R10 K14 [table.find]
       38 MOVE                             R11 R1
       39 MOVE                             R12 R9
       40 CALL                             R10 2 1
       41 JUMPIF                           R10 ; [+12]
       42 GETIMPORT                        R12 K2 [string.gsub]
       44 MOVE                             R13 R9
       45 LOADK                            R14 K3 ["%c+"]
       46 LOADK                            R15 K4 [" "]
       47 CALL                             R12 3 1
       48 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       50 MOVE                             R11 R4
       51 GETIMPORT                        R10 K7 [table.insert]
       53 CALL                             R10 2 0
       54 FORGLOOP                         R5 2 ; [-19]
       56 NEWTABLE                         R5 0 0
       58 MOVE                             R6 R1
       59 LOADNIL                          R7
       60 LOADNIL                          R8
       61 FORGPREP                         R6
       62 GETIMPORT                        R11 K14 [table.find]
       64 MOVE                             R12 R0
       65 MOVE                             R13 R10
       66 CALL                             R11 2 1
       67 JUMPIF                           R11 ; [+12]
       68 GETIMPORT                        R13 K2 [string.gsub]
       70 MOVE                             R14 R10
       71 LOADK                            R15 K3 ["%c+"]
       72 LOADK                            R16 K4 [" "]
       73 CALL                             R13 3 1
       74 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       76 MOVE                             R12 R5
       77 GETIMPORT                        R11 K7 [table.insert]
       79 CALL                             R11 2 0
       80 FORGLOOP                         R6 2 ; [-19]
       82 NEWTABLE                         R6 0 0
       84 LENGTH                           R7 R4
       85 LOADN                            R8 0
       86 JUMPIFNOTLT                      R8 R7 ; [+16]
       88 LOADK                            R9 K15 ["added %*"]
       89 GETIMPORT                        R11 K11 [table.concat]
       91 MOVE                             R12 R4
       92 LOADK                            R13 K12 [", "]
       93 CALL                             R11 2 1
       94 NAMECALL                         R9 R9 K16 ["format"]
       96 CALL                             R9 2 1
       97 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
       99 MOVE                             R8 R6
      100 GETIMPORT                        R7 K7 [table.insert]
      102 CALL                             R7 2 0
      103 LENGTH                           R7 R5
      104 LOADN                            R8 0
      105 JUMPIFNOTLT                      R8 R7 ; [+16]
      107 LOADK                            R9 K17 ["removed %*"]
      108 GETIMPORT                        R11 K11 [table.concat]
      110 MOVE                             R12 R5
      111 LOADK                            R13 K12 [", "]
      112 CALL                             R11 2 1
      113 NAMECALL                         R9 R9 K16 ["format"]
      115 CALL                             R9 2 1
      116 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
      118 MOVE                             R8 R6
      119 GETIMPORT                        R7 K7 [table.insert]
      121 CALL                             R7 2 0
      122 LENGTH                           R8 R6
      123 LOADN                            R9 0
      124 JUMPIFNOTLT                      R9 R8 ; [+11]
      126 LOADK                            R7 K18 [" (%*)"]
      127 GETIMPORT                        R9 K11 [table.concat]
      129 MOVE                             R10 R6
      130 LOADK                            R11 K19 ["; "]
      131 CALL                             R9 2 1
      132 NAMECALL                         R7 R7 K16 ["format"]
      134 CALL                             R7 2 1
      135 JUMP                             ; [+1]
      136 LOADK                            R7 K20 [""]
      137 LOADK                            R8 K21 ["HTTP domains: %*%*"]
      138 MOVE                             R10 R3
      139 MOVE                             R11 R7
      140 NAMECALL                         R8 R8 K16 ["format"]
      142 CALL                             R8 3 1
      143 RETURN                           R8 1

PROTO_15:
        0 JUMPIFNOT                        R0 ; [+2]
        1 JUMPIFNOTEQKS                    R0 K0 [""] ; [+3]
        3 LOADK                            R8 K1 ["An MCP client"]
        4 JUMP                             ; [+3]
        5 GETUPVAL                         R10 0
        6 GETTABLE                         R9 R10 R0
        7 OR                               R8 R9 R0
        8 GETTABLEKS                       R10 R5 K2 ["kind"]
       10 JUMPIFNOTEQKS                    R10 K3 ["default"] ; [+3]
       12 LOADK                            R9 K4 ["your experiences that have no permissions of their own"]
       13 JUMP                             ; [+13]
       14 JUMPIFNOT                        R6 ; [+6]
       15 LOADK                            R9 K5 ["\"%*\""]
       16 MOVE                             R11 R6
       17 NAMECALL                         R9 R9 K6 ["format"]
       19 CALL                             R9 2 1
       20 JUMP                             ; [+6]
       21 LOADK                            R9 K7 ["experience %*"]
       22 GETTABLEKS                       R11 R5 K8 ["universeId"]
       24 NAMECALL                         R9 R9 K6 ["format"]
       26 CALL                             R9 2 1
       27 LENGTH                           R10 R1
       28 JUMPIFNOTEQKN                    R10 K9 [1] ; [+56]
       30 JUMPIFNOTEQKNIL                  R2 ; [+54]
       32 GETTABLEN                        R10 R1 1
       33 GETTABLEKS                       R12 R10 K10 ["allowed"]
       35 JUMPIFNOT                        R12 ; [+2]
       36 LOADK                            R11 K11 ["allow"]
       37 JUMP                             ; [+1]
       38 LOADK                            R11 K12 ["deny"]
       39 GETTABLEKS                       R13 R10 K13 ["permission"]
       41 GETTABLEKS                       R15 R13 K14 ["description"]
       43 JUMPIFEQKS                       R15 K0 [""] ; [+4]
       45 GETTABLEKS                       R14 R13 K14 ["description"]
       47 JUMP                             ; [+2]
       48 GETTABLEKS                       R14 R13 K15 ["name"]
       50 GETTABLEKS                       R16 R13 K16 ["category"]
       52 JUMPIFNOT                        R16 ; [+4]
       53 GETTABLEKS                       R16 R13 K16 ["category"]
       55 GETTABLE                         R15 R4 R16
       56 JUMP                             ; [+1]
       57 LOADNIL                          R15
       58 JUMPIFNOT                        R15 ; [+6]
       59 LOADK                            R16 K17 [" (%*)"]
       60 MOVE                             R18 R15
       61 NAMECALL                         R16 R16 K6 ["format"]
       63 CALL                             R16 2 1
       64 JUMP                             ; [+1]
       65 LOADK                            R16 K0 [""]
       66 LOADK                            R17 K18 ["\"%*\"%*"]
       67 MOVE                             R19 R14
       68 MOVE                             R20 R16
       69 NAMECALL                         R17 R17 K6 ["format"]
       71 CALL                             R17 3 1
       72 MOVE                             R12 R17
       73 LOADK                            R13 K19 ["%* wants to %* %* in %*.\nAgent's reason: \"%*\""]
       74 MOVE                             R15 R8
       75 MOVE                             R16 R11
       76 MOVE                             R17 R12
       77 MOVE                             R18 R9
       78 GETUPVAL                         R19 1
       79 MOVE                             R20 R7
       80 CALL                             R19 1 1
       81 NAMECALL                         R13 R13 K6 ["format"]
       83 CALL                             R13 6 1
       84 RETURN                           R13 1
       85 NEWTABLE                         R10 0 1
       87 LOADK                            R11 K20 ["%* wants to change permissions in %*:"]
       88 MOVE                             R13 R8
       89 MOVE                             R14 R9
       90 NAMECALL                         R11 R11 K6 ["format"]
       92 CALL                             R11 3 1
       93 SETLIST                          R10 R11 1 [1]
       95 MOVE                             R11 R1
       96 LOADNIL                          R12
       97 LOADNIL                          R13
       98 FORGPREP                         R11
       99 LOADK                            R18 K21 ["- %* %*"]
      100 GETTABLEKS                       R21 R15 K10 ["allowed"]
      102 JUMPIFNOT                        R21 ; [+2]
      103 LOADK                            R20 K22 ["Allow"]
      104 JUMP                             ; [+1]
      105 LOADK                            R20 K23 ["Deny"]
      106 GETTABLEKS                       R22 R15 K13 ["permission"]
      108 GETTABLEKS                       R24 R22 K14 ["description"]
      110 JUMPIFEQKS                       R24 K0 [""] ; [+4]
      112 GETTABLEKS                       R23 R22 K14 ["description"]
      114 JUMP                             ; [+2]
      115 GETTABLEKS                       R23 R22 K15 ["name"]
      117 GETTABLEKS                       R25 R22 K16 ["category"]
      119 JUMPIFNOT                        R25 ; [+4]
      120 GETTABLEKS                       R25 R22 K16 ["category"]
      122 GETTABLE                         R24 R4 R25
      123 JUMP                             ; [+1]
      124 LOADNIL                          R24
      125 JUMPIFNOT                        R24 ; [+6]
      126 LOADK                            R25 K17 [" (%*)"]
      127 MOVE                             R27 R24
      128 NAMECALL                         R25 R25 K6 ["format"]
      130 CALL                             R25 2 1
      131 JUMP                             ; [+1]
      132 LOADK                            R25 K0 [""]
      133 LOADK                            R26 K18 ["\"%*\"%*"]
      134 MOVE                             R28 R23
      135 MOVE                             R29 R25
      136 NAMECALL                         R26 R26 K6 ["format"]
      138 CALL                             R26 3 1
      139 MOVE                             R21 R26
      140 NAMECALL                         R18 R18 K6 ["format"]
      142 CALL                             R18 3 1
      143 FASTCALL2                        TABLE_INSERT R10 R18 ; [+4]
      145 MOVE                             R17 R10
      146 GETIMPORT                        R16 K26 [table.insert]
      148 CALL                             R16 2 0
      149 FORGLOOP                         R11 2 ; [-51]
      151 JUMPIFNOT                        R2 ; [+14]
      152 LOADK                            R13 K27 ["- %*"]
      153 GETUPVAL                         R15 2
      154 MOVE                             R16 R2
      155 MOVE                             R17 R3
      156 CALL                             R15 2 1
      157 NAMECALL                         R13 R13 K6 ["format"]
      159 CALL                             R13 2 1
      160 FASTCALL2                        TABLE_INSERT R10 R13 ; [+4]
      162 MOVE                             R12 R10
      163 GETIMPORT                        R11 K26 [table.insert]
      165 CALL                             R11 2 0
      166 LOADK                            R13 K28 ["Agent's reason: \"%*\""]
      167 GETUPVAL                         R15 1
      168 MOVE                             R16 R7
      169 CALL                             R15 1 1
      170 NAMECALL                         R13 R13 K6 ["format"]
      172 CALL                             R13 2 1
      173 FASTCALL2                        TABLE_INSERT R10 R13 ; [+4]
      175 MOVE                             R12 R10
      176 GETIMPORT                        R11 K26 [table.insert]
      178 CALL                             R11 2 0
      179 GETIMPORT                        R11 K30 [table.concat]
      181 MOVE                             R12 R10
      182 LOADK                            R13 K31 ["\n"]
      183 CALL                             R11 2 -1
      184 RETURN                           R11 -1

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+10]
        3 GETUPVAL                         R1 0
        4 LOADB                            R2 1
        5 SETTABLE                         R2 R1 R0
        6 GETUPVAL                         R2 1
        7 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        9 MOVE                             R3 R0
       10 GETIMPORT                        R1 K2 [table.insert]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_17:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R3
        6 CAPTURE                          VAL R2
        7 GETTABLEKS                       R5 R0 K0 ["permissions"]
        9 LOADNIL                          R6
       10 LOADNIL                          R7
       11 FORGPREP                         R5
       12 GETTABLEKS                       R11 R9 K1 ["key"]
       14 GETTABLE                         R10 R1 R11
       15 JUMPIFNOTEQKNIL                  R10 ; [+3]
       17 GETTABLEKS                       R10 R9 K2 ["allowed"]
       19 JUMPIFNOT                        R10 ; [+13]
       20 GETTABLEKS                       R11 R9 K1 ["key"]
       22 GETTABLE                         R12 R3 R11
       23 JUMPIF                           R12 ; [+9]
       24 LOADB                            R12 1
       25 SETTABLE                         R12 R3 R11
       26 FASTCALL2                        TABLE_INSERT R2 R11 ; [+5]
       28 MOVE                             R13 R2
       29 MOVE                             R14 R11
       30 GETIMPORT                        R12 K5 [table.insert]
       32 CALL                             R12 2 0
       33 FORGLOOP                         R5 2 ; [-22]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K6 ["FFlagStudioAssistantPermissionsHideNetwork"]
       38 JUMPIFNOT                        R5 ; [+27]
       39 GETTABLEKS                       R5 R0 K0 ["permissions"]
       41 LOADNIL                          R6
       42 LOADNIL                          R7
       43 FORGPREP                         R5
       44 GETUPVAL                         R11 1
       45 GETTABLEKS                       R11 R11 K7 ["KEYS"]
       47 GETTABLEKS                       R12 R9 K1 ["key"]
       49 GETTABLE                         R10 R11 R12
       50 JUMPIFNOT                        R10 ; [+13]
       51 GETTABLEKS                       R10 R9 K1 ["key"]
       53 GETTABLE                         R11 R3 R10
       54 JUMPIF                           R11 ; [+9]
       55 LOADB                            R11 1
       56 SETTABLE                         R11 R3 R10
       57 FASTCALL2                        TABLE_INSERT R2 R10 ; [+5]
       59 MOVE                             R12 R2
       60 MOVE                             R13 R10
       61 GETIMPORT                        R11 K5 [table.insert]
       63 CALL                             R11 2 0
       64 FORGLOOP                         R5 2 ; [-21]
       66 RETURN                           R2 1

PROTO_18:
        0 LENGTH                           R4 R2
        1 LOADN                            R5 0
        2 JUMPIFNOTLT                      R5 R4 ; [+43]
        4 NEWTABLE                         R4 0 0
        6 MOVE                             R5 R2
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 GETTABLEKS                       R12 R9 K0 ["permission"]
       12 GETTABLEKS                       R12 R12 K1 ["key"]
       14 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       16 MOVE                             R11 R4
       17 GETIMPORT                        R10 K4 [table.insert]
       19 CALL                             R10 2 0
       20 FORGLOOP                         R5 2 ; [-11]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K5 ["getPermissionsAsync"]
       25 MOVE                             R6 R0
       26 MOVE                             R7 R1
       27 MOVE                             R8 R4
       28 CALL                             R5 3 1
       29 MOVE                             R6 R2
       30 LOADNIL                          R7
       31 LOADNIL                          R8
       32 FORGPREP                         R6
       33 GETTABLEKS                       R12 R10 K0 ["permission"]
       35 GETTABLEKS                       R12 R12 K1 ["key"]
       37 GETTABLE                         R11 R5 R12
       38 GETTABLEKS                       R12 R10 K6 ["allowed"]
       40 JUMPIFEQ                         R11 R12 ; [+3]
       42 DUPTABLE                         R11 K11 [{["matched"] = False, ["httpDomains"] = }]
       43 RETURN                           R11 1
       44 FORGLOOP                         R6 2 ; [-12]
       46 JUMPIFEQKNIL                     R3 ; [+18]
       48 GETUPVAL                         R4 0
       49 GETTABLEKS                       R4 R4 K12 ["getAllowedHttpDomainsAsync"]
       51 MOVE                             R5 R0
       52 MOVE                             R6 R1
       53 CALL                             R4 2 1
       54 GETUPVAL                         R5 1
       55 MOVE                             R6 R4
       56 MOVE                             R7 R3
       57 CALL                             R5 2 1
       58 JUMPIF                           R5 ; [+2]
       59 DUPTABLE                         R5 K11 [{["matched"] = False, ["httpDomains"] = }]
       60 RETURN                           R5 1
       61 DUPTABLE                         R5 K14 [{["matched"] = True, ["httpDomains"]}]
       62 SETTABLEKS                       R4 R5 K9 ["httpDomains"]
       64 RETURN                           R5 1
       65 DUPTABLE                         R4 K15 [{["matched"] = True, ["httpDomains"] = }]
       66 RETURN                           R4 1

PROTO_19:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETTABLEKS                       R3 R0 K3 ["permission"]
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R3 R0 K4 ["allowed"]
        7 SETTABLEKS                       R3 R2 K4 ["allowed"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K5 ["encodePermission"]
       12 MOVE                             R4 R2
       13 MOVE                             R5 R1
       14 CALL                             R3 2 -1
       15 RETURN                           R3 -1

PROTO_20:
        0 NEWTABLE                         R5 0 0
        2 MOVE                             R6 R1
        3 LOADNIL                          R7
        4 LOADNIL                          R8
        5 FORGPREP                         R6
        6 MOVE                             R12 R5
        7 GETUPVAL                         R13 0
        8 MOVE                             R14 R10
        9 MOVE                             R15 R3
       10 CALL                             R13 2 -1
       11 FASTCALL                         TABLE_INSERT ; [+2]
       12 GETIMPORT                        R11 K2 [table.insert]
       14 CALL                             R11 -1 0
       15 FORGLOOP                         R6 2 ; [-10]
       17 DUPTABLE                         R6 K11 [{["status"] = "applied", ["changed"], ["target"], ["experience_id"], ["permissions"], ["http_domains"], ["preset"]}]
       18 SETTABLEKS                       R2 R6 K5 ["changed"]
       20 GETTABLEKS                       R7 R0 K12 ["kind"]
       22 SETTABLEKS                       R7 R6 K6 ["target"]
       24 GETTABLEKS                       R7 R0 K13 ["universeId"]
       26 SETTABLEKS                       R7 R6 K7 ["experience_id"]
       28 SETTABLEKS                       R5 R6 K8 ["permissions"]
       30 GETTABLEKS                       R7 R4 K14 ["httpDomains"]
       32 SETTABLEKS                       R7 R6 K9 ["http_domains"]
       34 GETTABLEKS                       R7 R4 K10 ["preset"]
       36 SETTABLEKS                       R7 R6 K10 ["preset"]
       38 LENGTH                           R7 R5
       39 JUMPIFNOTEQKN                    R7 K15 [1] ; [+4]
       41 GETTABLEN                        R7 R5 1
       42 SETTABLEKS                       R7 R6 K16 ["permission"]
       44 GETUPVAL                         R7 1
       45 CALL                             R7 0 1
       46 GETUPVAL                         R9 2
       47 MOVE                             R11 R6
       48 NAMECALL                         R9 R9 K17 ["JSONEncode"]
       50 CALL                             R9 2 -1
       51 NAMECALL                         R7 R7 K18 ["addText"]
       53 CALL                             R7 -1 1
       54 NAMECALL                         R7 R7 K19 ["build"]
       56 CALL                             R7 1 -1
       57 RETURN                           R7 -1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getTimestampMilliseconds"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLEKS                       R8 R7 K1 ["expiresAtMs"]
       10 JUMPIFNOTLE                      R8 R2 ; [+4]
       12 GETUPVAL                         R8 1
       13 LOADNIL                          R9
       14 SETTABLE                         R9 R8 R6
       15 FORGLOOP                         R3 2 ; [-8]
       17 GETUPVAL                         R3 2
       18 LOADB                            R5 0
       19 NAMECALL                         R3 R3 K2 ["GenerateGUID"]
       21 CALL                             R3 2 1
       22 ADDK                             R4 R2 K3 [600000]
       23 SETTABLEKS                       R4 R0 K1 ["expiresAtMs"]
       25 GETUPVAL                         R4 1
       26 SETTABLE                         R0 R4 R3
       27 DUPTABLE                         R4 K8 [{["resultType"] = "input_required", ["inputRequests"], ["requestState"]}]
       28 NEWTABLE                         R5 1 0
       30 DUPTABLE                         R6 K12 [{["method"] = "elicitation/create", ["params"]}]
       31 DUPTABLE                         R7 K17 [{["mode"] = "form", ["message"], ["requestedSchema"]}]
       32 SETTABLEKS                       R1 R7 K15 ["message"]
       34 DUPTABLE                         R8 K21 [{["type"] = "object", ["properties"]}]
       35 GETUPVAL                         R9 3
       36 GETTABLEKS                       R9 R9 K22 ["emptyObject"]
       38 CALL                             R9 0 1
       39 SETTABLEKS                       R9 R8 K20 ["properties"]
       41 SETTABLEKS                       R8 R7 K16 ["requestedSchema"]
       43 SETTABLEKS                       R7 R6 K11 ["params"]
       45 SETTABLEKS                       R6 R5 K23 ["approval"]
       47 SETTABLEKS                       R5 R4 K6 ["inputRequests"]
       49 SETTABLEKS                       R3 R4 K7 ["requestState"]
       51 RETURN                           R4 1

PROTO_22:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["string"] ; [+3]
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 GETUPVAL                         R3 0
       10 GETTABLE                         R2 R3 R0
       11 GETUPVAL                         R3 0
       12 LOADNIL                          R4
       13 SETTABLE                         R4 R3 R0
       14 LOADB                            R3 0
       15 JUMPIFEQKNIL                     R2 ; [+41]
       17 LOADB                            R3 0
       18 GETTABLEKS                       R4 R2 K3 ["expiresAtMs"]
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K4 ["getTimestampMilliseconds"]
       23 CALL                             R5 0 1
       24 JUMPIFNOTLT                      R5 R4 ; [+32]
       26 LOADB                            R3 0
       27 GETTABLEKS                       R4 R2 K5 ["signature"]
       29 GETTABLEKS                       R5 R1 K5 ["signature"]
       31 JUMPIFNOTEQ                      R4 R5 ; [+25]
       33 GETUPVAL                         R3 2
       34 GETTABLEKS                       R3 R3 K6 ["isSameTarget"]
       36 GETTABLEKS                       R4 R2 K7 ["target"]
       38 GETTABLEKS                       R5 R1 K7 ["target"]
       40 CALL                             R3 2 1
       41 JUMPIFNOT                        R3 ; [+15]
       42 LOADB                            R3 0
       43 GETTABLEKS                       R4 R2 K8 ["clientName"]
       45 GETTABLEKS                       R5 R1 K8 ["clientName"]
       47 JUMPIFNOTEQ                      R4 R5 ; [+9]
       49 GETTABLEKS                       R4 R2 K9 ["studioSessionId"]
       51 GETTABLEKS                       R5 R1 K9 ["studioSessionId"]
       53 JUMPIFEQ                         R4 R5 ; [+2]
       55 LOADB                            R3 0 +1
       56 LOADB                            R3 1
       57 RETURN                           R3 1

PROTO_23:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K0 ["areRequestsEnabledAsync"]
        7 GETUPVAL                         R4 1
        8 CALL                             R3 1 1
        9 JUMPIF                           R3 ; [+7]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K1 ["errorResult"]
       13 LOADK                            R4 K2 ["PERMISSION_REQUESTS_DISABLED"]
       14 LOADK                            R5 K3 ["The user has turned off permission requests from MCP clients. Ask them to enable 'Allow agents to request permissions?' in Roblox Studio under Start Page > Background agents > Permissions, or to change the permission there instead."]
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1
       17 GETTABLEKS                       R6 R0 K4 ["reason"]
       19 FASTCALL1                        TYPEOF R6 ; [+2]
       20 GETIMPORT                        R5 K6 [typeof]
       22 CALL                             R5 1 1
       23 JUMPIFNOTEQKS                    R5 K7 ["string"] ; [+8]
       25 GETIMPORT                        R5 K9 [string.match]
       27 GETTABLEKS                       R6 R0 K4 ["reason"]
       29 LOADK                            R7 K10 ["^%s*$"]
       30 CALL                             R5 2 1
       31 JUMPIFNOT                        R5 ; [+3]
       32 LOADNIL                          R3
       33 LOADK                            R4 K11 ["reason must be a non-empty string"]
       34 JUMP                             ; [+15]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K12 ["validateExperienceId"]
       38 GETTABLEKS                       R6 R0 K13 ["experience_id"]
       40 CALL                             R5 1 1
       41 JUMPIFNOT                        R5 ; [+3]
       42 LOADNIL                          R3
       43 MOVE                             R4 R5
       44 JUMP                             ; [+5]
       45 GETUPVAL                         R6 2
       46 MOVE                             R7 R0
       47 CALL                             R6 1 2
       48 MOVE                             R3 R6
       49 MOVE                             R4 R7
       50 JUMPIF                           R3 ; [+7]
       51 GETUPVAL                         R5 0
       52 GETTABLEKS                       R5 R5 K1 ["errorResult"]
       54 LOADK                            R6 K14 ["INVALID_ARGUMENT"]
       55 MOVE                             R7 R4
       56 CALL                             R5 2 -1
       57 RETURN                           R5 -1
       58 GETUPVAL                         R5 1
       59 GETTABLEKS                       R5 R5 K15 ["getAssistantPermissionsBridge"]
       61 CALL                             R5 0 1
       62 JUMPIF                           R5 ; [+7]
       63 GETUPVAL                         R6 0
       64 GETTABLEKS                       R6 R6 K1 ["errorResult"]
       66 LOADK                            R7 K16 ["PERMISSIONS_UNAVAILABLE"]
       67 LOADK                            R8 K17 ["Assistant permissions aren't available in this Studio."]
       68 CALL                             R6 2 -1
       69 RETURN                           R6 -1
       70 GETUPVAL                         R6 0
       71 GETTABLEKS                       R6 R6 K18 ["resolve"]
       73 GETUPVAL                         R7 1
       74 GETTABLEKS                       R8 R0 K13 ["experience_id"]
       76 CALL                             R6 2 2
       77 JUMPIF                           R6 ; [+9]
       78 GETUPVAL                         R8 0
       79 GETTABLEKS                       R8 R8 K1 ["errorResult"]
       81 GETTABLEKS                       R9 R7 K19 ["code"]
       83 GETTABLEKS                       R10 R7 K20 ["message"]
       85 CALL                             R8 2 -1
       86 RETURN                           R8 -1
       87 GETUPVAL                         R9 0
       88 GETTABLEKS                       R9 R9 K21 ["readAsync"]
       90 MOVE                             R10 R5
       91 MOVE                             R11 R6
       92 FASTPCALL                        pcall 3 ; [+2]
       93 GETIMPORT                        R8 K23 [pcall]
       95 CALL                             R8 3 2
       96 JUMPIF                           R8 ; [+11]
       97 GETUPVAL                         R10 0
       98 GETTABLEKS                       R10 R10 K1 ["errorResult"]
      100 LOADK                            R11 K24 ["PERMISSIONS_READ_FAILED"]
      101 FASTCALL1                        TOSTRING R9 ; [+3]
      102 MOVE                             R13 R9
      103 GETIMPORT                        R12 K26 [tostring]
      105 CALL                             R12 1 1
      106 CALL                             R10 2 -1
      107 RETURN                           R10 -1
      108 GETUPVAL                         R10 3
      109 MOVE                             R11 R9
      110 GETTABLEKS                       R12 R3 K27 ["changes"]
      112 CALL                             R10 2 2
      113 JUMPIF                           R10 ; [+9]
      114 GETUPVAL                         R12 0
      115 GETTABLEKS                       R12 R12 K1 ["errorResult"]
      117 GETTABLEKS                       R13 R11 K19 ["code"]
      119 GETTABLEKS                       R14 R11 K20 ["message"]
      121 CALL                             R12 2 -1
      122 RETURN                           R12 -1
      123 GETTABLEKS                       R12 R3 K28 ["httpDomains"]
      125 JUMPIFNOT                        R12 ; [+14]
      126 GETUPVAL                         R12 4
      127 GETTABLEKS                       R13 R3 K28 ["httpDomains"]
      129 GETTABLEKS                       R14 R9 K28 ["httpDomains"]
      131 CALL                             R12 2 1
      132 JUMPIFNOT                        R12 ; [+7]
      133 GETUPVAL                         R13 0
      134 GETTABLEKS                       R13 R13 K1 ["errorResult"]
      136 LOADK                            R14 K14 ["INVALID_ARGUMENT"]
      137 MOVE                             R15 R12
      138 CALL                             R13 2 -1
      139 RETURN                           R13 -1
      140 GETUPVAL                         R13 0
      141 GETTABLEKS                       R13 R13 K29 ["getCategoryNamesAsync"]
      143 MOVE                             R14 R5
      144 FASTPCALL                        pcall 2 ; [+2]
      145 GETIMPORT                        R12 K23 [pcall]
      147 CALL                             R12 2 2
      148 JUMPIF                           R12 ; [+2]
      149 NEWTABLE                         R13 0 0
      151 NEWTABLE                         R14 0 0
      153 MOVE                             R15 R10
      154 LOADNIL                          R16
      155 LOADNIL                          R17
      156 FORGPREP                         R15
      157 GETTABLEKS                       R20 R19 K30 ["permission"]
      159 GETTABLEKS                       R20 R20 K31 ["allowed"]
      161 GETTABLEKS                       R21 R19 K31 ["allowed"]
      163 JUMPIFEQ                         R20 R21 ; [+8]
      165 FASTCALL2                        TABLE_INSERT R14 R19 ; [+5]
      167 MOVE                             R21 R14
      168 MOVE                             R22 R19
      169 GETIMPORT                        R20 K34 [table.insert]
      171 CALL                             R20 2 0
      172 FORGLOOP                         R15 2 ; [-16]
      174 LOADNIL                          R15
      175 GETTABLEKS                       R16 R3 K28 ["httpDomains"]
      177 JUMPIFNOT                        R16 ; [+9]
      178 GETUPVAL                         R16 5
      179 GETTABLEKS                       R17 R3 K28 ["httpDomains"]
      181 GETTABLEKS                       R18 R9 K28 ["httpDomains"]
      183 CALL                             R16 2 1
      184 JUMPIF                           R16 ; [+2]
      185 GETTABLEKS                       R15 R3 K28 ["httpDomains"]
      187 LENGTH                           R16 R14
      188 JUMPIFNOTEQKN                    R16 K35 [0] ; [+19]
      190 JUMPIFNOTEQKNIL                  R15 ; [+17]
      192 GETUPVAL                         R16 6
      193 MOVE                             R17 R6
      194 MOVE                             R18 R10
      195 LOADB                            R19 0
      196 MOVE                             R20 R13
      197 DUPTABLE                         R21 K37 [{"preset", "httpDomains"}]
      198 GETTABLEKS                       R22 R9 K36 ["preset"]
      200 SETTABLEKS                       R22 R21 K36 ["preset"]
      202 GETTABLEKS                       R22 R9 K28 ["httpDomains"]
      204 SETTABLEKS                       R22 R21 K28 ["httpDomains"]
      206 CALL                             R16 5 -1
      207 RETURN                           R16 -1
      208 GETTABLEKS                       R16 R2 K38 ["roblox_form_elicitation"]
      210 JUMPIFEQKB                       R16 TRUE ; [+8]
      212 GETUPVAL                         R16 0
      213 GETTABLEKS                       R16 R16 K1 ["errorResult"]
      215 LOADK                            R17 K39 ["ELICITATION_UNSUPPORTED"]
      216 LOADK                            R18 K40 ["This MCP client can't show approval forms, so the request can't be completed here. Ask the user to change the permission in Roblox Studio instead."]
      217 CALL                             R16 2 -1
      218 RETURN                           R16 -1
      219 DUPTABLE                         R16 K46 [{["signature"], ["target"], ["clientName"], ["studioSessionId"], ["expiresAtMs"] = 0}]
      220 GETUPVAL                         R17 7
      221 MOVE                             R18 R14
      222 MOVE                             R19 R15
      223 CALL                             R17 2 1
      224 SETTABLEKS                       R17 R16 K41 ["signature"]
      226 SETTABLEKS                       R6 R16 K42 ["target"]
      228 GETTABLEKS                       R19 R2 K47 ["client_name"]
      230 FASTCALL1                        TYPEOF R19 ; [+2]
      231 GETIMPORT                        R18 K6 [typeof]
      233 CALL                             R18 1 1
      234 JUMPIFNOTEQKS                    R18 K7 ["string"] ; [+4]
      236 GETTABLEKS                       R17 R2 K47 ["client_name"]
      238 JUMP                             ; [+1]
      239 LOADNIL                          R17
      240 SETTABLEKS                       R17 R16 K43 ["clientName"]
      242 GETUPVAL                         R17 1
      243 GETTABLEKS                       R17 R17 K48 ["getStudioSessionId"]
      245 CALL                             R17 0 1
      246 SETTABLEKS                       R17 R16 K44 ["studioSessionId"]
      248 GETTABLEKS                       R17 R2 K49 ["requestState"]
      250 JUMPIFEQKNIL                     R17 ; [+7]
      252 GETUPVAL                         R17 8
      253 GETTABLEKS                       R18 R2 K49 ["requestState"]
      255 MOVE                             R19 R16
      256 CALL                             R17 2 1
      257 JUMPIF                           R17 ; [+23]
      258 GETUPVAL                         R17 9
      259 GETTABLEKS                       R18 R16 K43 ["clientName"]
      261 MOVE                             R19 R14
      262 MOVE                             R20 R15
      263 GETTABLEKS                       R21 R9 K28 ["httpDomains"]
      265 MOVE                             R22 R13
      266 MOVE                             R23 R6
      267 GETUPVAL                         R24 0
      268 GETTABLEKS                       R24 R24 K50 ["getExperienceNameAsync"]
      270 GETUPVAL                         R25 1
      271 MOVE                             R26 R6
      272 CALL                             R24 2 1
      273 GETTABLEKS                       R25 R0 K4 ["reason"]
      275 CALL                             R17 8 1
      276 GETUPVAL                         R18 10
      277 MOVE                             R19 R16
      278 MOVE                             R20 R17
      279 CALL                             R18 2 1
      280 RETURN                           R18 1
      281 GETTABLEKS                       R17 R2 K51 ["inputResponses"]
      283 FASTCALL1                        TYPEOF R17 ; [+3]
      284 MOVE                             R20 R17
      285 GETIMPORT                        R19 K6 [typeof]
      287 CALL                             R19 1 1
      288 JUMPIFNOTEQKS                    R19 K32 ["table"] ; [+4]
      290 GETTABLEKS                       R18 R17 K52 ["approval"]
      292 JUMP                             ; [+1]
      293 LOADNIL                          R18
      294 FASTCALL1                        TYPEOF R18 ; [+3]
      295 MOVE                             R21 R18
      296 GETIMPORT                        R20 K6 [typeof]
      298 CALL                             R20 1 1
      299 JUMPIFNOTEQKS                    R20 K32 ["table"] ; [+4]
      301 GETTABLEKS                       R19 R18 K53 ["action"]
      303 JUMP                             ; [+1]
      304 LOADNIL                          R19
      305 JUMPIFEQKS                       R19 K54 ["accept"] ; [+11]
      307 GETUPVAL                         R20 11
      308 CALL                             R20 0 1
      309 LOADK                            R22 K55 ["User declined."]
      310 NAMECALL                         R20 R20 K56 ["addText"]
      312 CALL                             R20 2 1
      313 NAMECALL                         R20 R20 K57 ["build"]
      315 CALL                             R20 1 -1
      316 RETURN                           R20 -1
      317 NEWTABLE                         R20 0 0
      319 MOVE                             R21 R10
      320 LOADNIL                          R22
      321 LOADNIL                          R23
      322 FORGPREP                         R21
      323 GETTABLEKS                       R26 R25 K30 ["permission"]
      325 GETTABLEKS                       R26 R26 K58 ["key"]
      327 GETTABLEKS                       R27 R25 K31 ["allowed"]
      329 SETTABLE                         R27 R20 R26
      330 FORGLOOP                         R21 2 ; [-8]
      332 GETUPVAL                         R21 12
      333 MOVE                             R22 R9
      334 MOVE                             R23 R20
      335 CALL                             R21 2 1
      336 GETUPVAL                         R23 0
      337 GETTABLEKS                       R23 R23 K59 ["saveAsync"]
      339 MOVE                             R24 R5
      340 MOVE                             R25 R6
      341 MOVE                             R26 R21
      342 MOVE                             R27 R15
      343 JUMPIF                           R27 ; [+2]
      344 GETTABLEKS                       R27 R9 K28 ["httpDomains"]
      346 FASTPCALL                        pcall 5 ; [+2]
      347 GETIMPORT                        R22 K23 [pcall]
      349 CALL                             R22 5 2
      350 JUMPIFNOT                        R22 ; [+2]
      351 JUMPIFEQKB                       R23 TRUE ; [+20]
      353 JUMPIFNOT                        R22 ; [+2]
      354 LOADK                            R24 K60 ["the save was rejected"]
      355 JUMP                             ; [+5]
      356 FASTCALL1                        TOSTRING R23 ; [+3]
      357 MOVE                             R25 R23
      358 GETIMPORT                        R24 K26 [tostring]
      360 CALL                             R24 1 1
      361 GETUPVAL                         R25 0
      362 GETTABLEKS                       R25 R25 K1 ["errorResult"]
      364 LOADK                            R26 K61 ["SAVE_FAILED"]
      365 LOADK                            R27 K62 ["Couldn't save the permission: %*"]
      366 MOVE                             R29 R24
      367 NAMECALL                         R27 R27 K63 ["format"]
      369 CALL                             R27 2 1
      370 CALL                             R25 2 -1
      371 RETURN                           R25 -1
      372 GETUPVAL                         R25 13
      373 MOVE                             R26 R5
      374 MOVE                             R27 R6
      375 MOVE                             R28 R10
      376 MOVE                             R29 R15
      377 FASTPCALL                        pcall 5 ; [+2]
      378 GETIMPORT                        R24 K23 [pcall]
      380 CALL                             R24 5 2
      381 JUMPIF                           R24 ; [+15]
      382 GETUPVAL                         R26 0
      383 GETTABLEKS                       R26 R26 K1 ["errorResult"]
      385 LOADK                            R27 K64 ["SAVE_CONFIRMATION_FAILED"]
      386 LOADK                            R28 K65 ["The permissions were saved, but couldn't be read back to confirm: %*. Ask the user to check the Permissions page."]
      387 FASTCALL1                        TOSTRING R25 ; [+3]
      388 MOVE                             R31 R25
      389 GETIMPORT                        R30 K26 [tostring]
      391 CALL                             R30 1 1
      392 NAMECALL                         R28 R28 K63 ["format"]
      394 CALL                             R28 2 1
      395 CALL                             R26 2 -1
      396 RETURN                           R26 -1
      397 GETTABLEKS                       R26 R25 K66 ["matched"]
      399 JUMPIF                           R26 ; [+7]
      400 GETUPVAL                         R26 0
      401 GETTABLEKS                       R26 R26 K1 ["errorResult"]
      403 LOADK                            R27 K61 ["SAVE_FAILED"]
      404 LOADK                            R28 K67 ["The permissions were saved, but the change didn't take effect. Ask the user to check the Permissions page."]
      405 CALL                             R26 2 -1
      406 RETURN                           R26 -1
      407 GETUPVAL                         R27 0
      408 GETTABLEKS                       R27 R27 K68 ["getSelectedPresetAsync"]
      410 MOVE                             R28 R5
      411 MOVE                             R29 R6
      412 FASTPCALL                        pcall 3 ; [+2]
      413 GETIMPORT                        R26 K23 [pcall]
      415 CALL                             R26 3 2
      416 GETUPVAL                         R28 6
      417 MOVE                             R29 R6
      418 MOVE                             R30 R10
      419 LOADB                            R31 1
      420 MOVE                             R32 R13
      421 DUPTABLE                         R33 K37 [{"preset", "httpDomains"}]
      422 JUMPIFNOT                        R26 ; [+2]
      423 MOVE                             R34 R27
      424 JUMP                             ; [+1]
      425 LOADNIL                          R34
      426 SETTABLEKS                       R34 R33 K36 ["preset"]
      428 GETTABLEKS                       R34 R25 K28 ["httpDomains"]
      430 JUMPIF                           R34 ; [+2]
      431 GETTABLEKS                       R34 R9 K28 ["httpDomains"]
      433 SETTABLEKS                       R34 R33 K28 ["httpDomains"]
      435 CALL                             R28 5 -1
      436 RETURN                           R28 -1

PROTO_24:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 DUPCLOSURE                       R2 K1 [PROTO_21]
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 DUPCLOSURE                       R3 K2 [PROTO_22]
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U4
       11 NEWCLOSURE                       R4 P2
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U5
       15 CAPTURE                          UPVAL U6
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U8
       18 CAPTURE                          UPVAL U9
       19 CAPTURE                          UPVAL U10
       20 CAPTURE                          VAL R3
       21 CAPTURE                          UPVAL U11
       22 CAPTURE                          VAL R2
       23 CAPTURE                          UPVAL U12
       24 CAPTURE                          UPVAL U13
       25 CAPTURE                          UPVAL U14
       26 GETUPVAL                         R5 15
       27 GETTABLEKS                       R5 R5 K3 ["define"]
       29 CALL                             R5 0 1
       30 GETUPVAL                         R7 16
       31 GETTABLEKS                       R7 R7 K4 ["RequestPermissionChange"]
       33 NAMECALL                         R5 R5 K5 ["setName"]
       35 CALL                             R5 2 1
       36 LOADK                            R7 K6 ["Asks the user to approve permission changes and, optionally, a new HTTP domain list, in one prompt; on approval they are saved before this returns, and apply immediately for the open experience. Pass permission and allowed for one change, or changes for several. Keys come from %* and can be Open Cloud scopes or script capabilities. http_domains replaces the whole list. Permissions with always_allowed = true can't be denied. To copy another experience's permissions, read it with %*, then send the differences here as one request. If permission requests are disabled (requests_enabled is false), ask the user to enable 'Allow agents to request permissions?' in Roblox Studio under Start Page > Background agents > Permissions (or change the permission there). Ask for the narrowest change you need, and never repeat a request the user declined."]
       37 GETUPVAL                         R9 16
       38 GETTABLEKS                       R9 R9 K7 ["GetPermissions"]
       40 GETUPVAL                         R10 16
       41 GETTABLEKS                       R10 R10 K7 ["GetPermissions"]
       43 NAMECALL                         R7 R7 K8 ["format"]
       45 CALL                             R7 3 1
       46 NAMECALL                         R5 R5 K9 ["setDescription"]
       48 CALL                             R5 2 1
       49 LOADK                            R7 K10 ["Request Permission Change"]
       50 NAMECALL                         R5 R5 K11 ["setTitle"]
       52 CALL                             R5 2 1
       53 LOADK                            R7 K12 ["permission"]
       54 DUPTABLE                         R8 K17 [{["type"] = "string", ["description"] = "Permission key from get_permissions (open-cloud:<scope>:<op> or script-capability:<name>), or the bare Open Cloud scope open_cloud_invoke uses (e.g. universe-datastores.objects:delete). Use with allowed for a single change."}]
       55 NAMECALL                         R5 R5 K18 ["addOptionalArgument"]
       57 CALL                             R5 3 1
       58 LOADK                            R7 K19 ["allowed"]
       59 DUPTABLE                         R8 K22 [{["type"] = "boolean", ["description"] = "True to allow the permission in permission, false to deny it."}]
       60 NAMECALL                         R5 R5 K18 ["addOptionalArgument"]
       62 CALL                             R5 3 1
       63 LOADK                            R7 K23 ["changes"]
       64 DUPTABLE                         R8 K27 [{["type"] = "array", ["description"] = "Several changes approved together in one dialog. Entries that already have the requested value are skipped.", ["items"]}]
       65 DUPTABLE                         R9 K31 [{["type"] = "object", ["properties"], ["required"]}]
       66 DUPTABLE                         R10 K32 [{"permission", "allowed"}]
       67 DUPTABLE                         R11 K34 [{["type"] = "string", ["description"] = "Permission key, as for the permission argument."}]
       68 SETTABLEKS                       R11 R10 K12 ["permission"]
       70 DUPTABLE                         R11 K36 [{["type"] = "boolean", ["description"] = "True to allow the permission, false to deny it."}]
       71 SETTABLEKS                       R11 R10 K19 ["allowed"]
       73 SETTABLEKS                       R10 R9 K29 ["properties"]
       75 NEWTABLE                         R10 0 2
       77 LOADK                            R11 K12 ["permission"]
       78 LOADK                            R12 K19 ["allowed"]
       79 SETLIST                          R10 R11 2 [1]
       81 SETTABLEKS                       R10 R9 K30 ["required"]
       83 SETTABLEKS                       R9 R8 K26 ["items"]
       85 NAMECALL                         R5 R5 K18 ["addOptionalArgument"]
       87 CALL                             R5 3 1
       88 LOADK                            R7 K37 ["http_domains"]
       89 DUPTABLE                         R8 K39 [{["type"] = "array", ["description"] = "The full list of HTTP domains scripts may call, replacing the current list. Pass an empty array to allow none. Omit to leave the domains unchanged.", ["items"]}]
       90 DUPTABLE                         R9 K40 [{["type"] = "string"}]
       91 SETTABLEKS                       R9 R8 K26 ["items"]
       93 NAMECALL                         R5 R5 K18 ["addOptionalArgument"]
       95 CALL                             R5 3 1
       96 LOADK                            R7 K41 ["reason"]
       97 DUPTABLE                         R8 K43 [{["type"] = "string", ["description"] = "Shown to the user. One sentence."}]
       98 NAMECALL                         R5 R5 K44 ["addArgument"]
      100 CALL                             R5 3 1
      101 LOADK                            R7 K45 ["experience_id"]
      102 DUPTABLE                         R8 K48 [{["type"] = "integer", ["description"] = "Universe id, when the change is for an experience that is not open."}]
      103 NAMECALL                         R5 R5 K18 ["addOptionalArgument"]
      105 CALL                             R5 3 1
      106 DUPTABLE                         R7 K56 [{["title"] = "Request Permission Change", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = True, ["openWorldHint"] = True}]
      107 NAMECALL                         R5 R5 K57 ["setAnnotations"]
      109 CALL                             R5 2 1
      110 MOVE                             R7 R4
      111 NAMECALL                         R5 R5 K58 ["setHandler"]
      113 CALL                             R5 2 1
      114 NAMECALL                         R5 R5 K59 ["build"]
      116 CALL                             R5 1 1
      117 DUPTABLE                         R6 K61 [{"definition"}]
      118 SETTABLEKS                       R5 R6 K60 ["definition"]
      120 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["AssistantHarness"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Flags"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K9 [require]
       27 GETTABLEKS                       R5 R0 K13 ["Components"]
       29 GETTABLEKS                       R5 R5 K14 ["IntegrationManagement"]
       31 GETTABLEKS                       R5 R5 K15 ["ForcedExecutionPermissions"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R0 K10 ["Parent"]
       38 GETTABLEKS                       R6 R6 K16 ["ModelContextProtocol"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R0 K17 ["Tools"]
       45 GETTABLEKS                       R7 R7 K18 ["PermissionTargets"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K9 [require]
       50 GETTABLEKS                       R8 R0 K17 ["Tools"]
       52 GETTABLEKS                       R8 R8 K19 ["ToolTypes"]
       54 CALL                             R7 1 1
       55 GETTABLEKS                       R8 R5 K20 ["Types"]
       57 GETTABLEKS                       R9 R2 K21 ["Engine"]
       59 GETTABLEKS                       R9 R9 K22 ["Time"]
       61 GETTABLEKS                       R10 R5 K23 ["Util"]
       63 GETTABLEKS                       R10 R10 K24 ["ToolBuilder"]
       65 GETTABLEKS                       R11 R5 K23 ["Util"]
       67 GETTABLEKS                       R11 R11 K25 ["ToolResult"]
       69 GETTABLEKS                       R12 R7 K26 ["ToolNames"]
       71 NEWTABLE                         R13 1 0
       73 LOADK                            R14 K27 ["Claude Code"]
       74 SETTABLEKS                       R14 R13 K28 ["claude-code"]
       76 NEWTABLE                         R14 0 0
       78 DUPCLOSURE                       R15 K29 [PROTO_0]
       79 CAPTURE                          VAL R14
       80 DUPCLOSURE                       R16 K30 [PROTO_1]
       81 DUPCLOSURE                       R17 K31 [PROTO_2]
       82 CAPTURE                          VAL R16
       83 DUPCLOSURE                       R18 K32 [PROTO_3]
       84 DUPCLOSURE                       R19 K33 [PROTO_4]
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R18
       87 DUPCLOSURE                       R20 K34 [PROTO_5]
       88 DUPCLOSURE                       R21 K35 [PROTO_6]
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R4
       93 DUPCLOSURE                       R22 K36 [PROTO_7]
       94 DUPCLOSURE                       R23 K37 [PROTO_8]
       95 CAPTURE                          VAL R1
       96 DUPCLOSURE                       R24 K38 [PROTO_9]
       97 CAPTURE                          VAL R13
       98 DUPCLOSURE                       R25 K39 [PROTO_10]
       99 DUPCLOSURE                       R26 K40 [PROTO_11]
      100 DUPCLOSURE                       R27 K41 [PROTO_12]
      101 DUPCLOSURE                       R28 K42 [PROTO_13]
      102 DUPCLOSURE                       R29 K43 [PROTO_14]
      103 DUPCLOSURE                       R30 K44 [PROTO_15]
      104 CAPTURE                          VAL R13
      105 CAPTURE                          VAL R25
      106 CAPTURE                          VAL R29
      107 DUPCLOSURE                       R31 K45 [PROTO_17]
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R4
      110 DUPCLOSURE                       R32 K46 [PROTO_18]
      111 CAPTURE                          VAL R6
      112 CAPTURE                          VAL R22
      113 DUPCLOSURE                       R33 K47 [PROTO_19]
      114 CAPTURE                          VAL R6
      115 DUPCLOSURE                       R34 K48 [PROTO_20]
      116 CAPTURE                          VAL R33
      117 CAPTURE                          VAL R11
      118 CAPTURE                          VAL R1
      119 DUPCLOSURE                       R35 K49 [PROTO_24]
      120 CAPTURE                          VAL R9
      121 CAPTURE                          VAL R14
      122 CAPTURE                          VAL R1
      123 CAPTURE                          VAL R8
      124 CAPTURE                          VAL R6
      125 CAPTURE                          VAL R18
      126 CAPTURE                          VAL R21
      127 CAPTURE                          VAL R17
      128 CAPTURE                          VAL R22
      129 CAPTURE                          VAL R34
      130 CAPTURE                          VAL R23
      131 CAPTURE                          VAL R30
      132 CAPTURE                          VAL R11
      133 CAPTURE                          VAL R31
      134 CAPTURE                          VAL R32
      135 CAPTURE                          VAL R10
      136 CAPTURE                          VAL R12
      137 RETURN                           R35 1
