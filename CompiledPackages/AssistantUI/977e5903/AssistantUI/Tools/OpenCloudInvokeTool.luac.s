PROTO_0:
        0 GETIMPORT                        R2 K3 [string.match]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K4 ["[^/\\]+$"]
        4 CALL                             R2 2 1
        5 ORK                              R1 R2 K0 ["file"]
        6 GETIMPORT                        R2 K6 [string.gsub]
        8 MOVE                             R3 R1
        9 LOADK                            R4 K7 ["[%c\"\\]"]
       10 LOADK                            R5 K8 ["_"]
       11 CALL                             R2 3 1
       12 RETURN                           R2 1

PROTO_1:
        0 LOADB                            R1 1
        1 GETIMPORT                        R2 K2 [string.find]
        3 MOVE                             R3 R0
        4 LOADK                            R4 K3 ["\"code\"%s*:%s*9009%f[%D]"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKNIL                  R2 ; [+10]
        8 GETIMPORT                        R2 K2 [string.find]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K4 ["%f[%w]WAF%f[%W]"]
       12 CALL                             R2 2 1
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [string.find]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["is unauthorized to create .- as "]
        4 CALL                             R2 2 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_3:
        0 JUMPIFNOTEQKN                    R0 K0 [401] ; [+3]
        2 LOADK                            R4 K1 ["The access token was rejected. Retry the request to mint a fresh token."]
        3 RETURN                           R4 1
        4 JUMPIFNOTEQKN                    R0 K2 [403] ; [+25]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
        9 JUMPIFNOT                        R4 ; [+20]
       10 LOADB                            R4 1
       11 GETIMPORT                        R5 K6 [string.find]
       13 MOVE                             R6 R1
       14 LOADK                            R7 K7 ["\"code\"%s*:%s*9009%f[%D]"]
       15 CALL                             R5 2 1
       16 JUMPIFNOTEQKNIL                  R5 ; [+10]
       18 GETIMPORT                        R5 K6 [string.find]
       20 MOVE                             R6 R1
       21 LOADK                            R7 K8 ["%f[%w]WAF%f[%W]"]
       22 CALL                             R5 2 1
       23 JUMPIFNOTEQKNIL                  R5 ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 JUMPIFNOT                        R4 ; [+2]
       28 LOADK                            R4 K9 ["The request was blocked before reaching the API (a request-level block, not a missing scope), so granting scopes will not help. Tell the creator the request was blocked rather than asking for permissions."]
       29 RETURN                           R4 1
       30 JUMPIFNOTEQKN                    R0 K2 [403] ; [+17]
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K3 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
       35 JUMPIFNOT                        R4 ; [+12]
       36 GETIMPORT                        R5 K6 [string.find]
       38 MOVE                             R6 R1
       39 LOADK                            R7 K10 ["is unauthorized to create .- as "]
       40 CALL                             R5 2 1
       41 JUMPIFNOTEQKNIL                  R5 ; [+2]
       43 LOADB                            R4 0 +1
       44 LOADB                            R4 1
       45 JUMPIFNOT                        R4 ; [+2]
       46 LOADK                            R4 K11 ["This isn't a missing scope. Set creationContext.creator to the signed-in user or a group they can upload for."]
       47 RETURN                           R4 1
       48 JUMPIFNOTEQKN                    R0 K2 [403] ; [+15]
       50 GETUPVAL                         R4 0
       51 GETTABLEKS                       R4 R4 K3 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
       53 JUMPIFNOT                        R4 ; [+10]
       54 GETIMPORT                        R4 K6 [string.find]
       56 MOVE                             R5 R1
       57 LOADK                            R6 K12 ["Scope must be configured to allow all resources"]
       58 LOADN                            R7 1
       59 LOADB                            R8 1
       60 CALL                             R4 4 1
       61 JUMPIFNOT                        R4 ; [+2]
       62 LOADK                            R4 K13 ["This endpoint doesn't accept the MCP token, so granting scopes will not help. Use another documented endpoint for the same data, or point the creator to the Creator Dashboard."]
       63 RETURN                           R4 1
       64 JUMPIFNOTEQKN                    R0 K2 [403] ; [+3]
       66 LOADK                            R4 K14 ["The token lacks permission for this endpoint. Pass the endpoint's scopes in `scopes` to see which one is missing. Ask the creator to grant the required scope in the Assistant MCP Permissions settings, then retry."]
       67 RETURN                           R4 1
       68 JUMPIFNOTEQKN                    R0 K15 [404] ; [+20]
       70 GETUPVAL                         R4 0
       71 GETTABLEKS                       R4 R4 K3 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
       73 JUMPIFNOT                        R4 ; [+15]
       74 JUMPIF                           R3 ; [+14]
       75 GETIMPORT                        R4 K17 [table.find]
       77 GETUPVAL                         R5 1
       78 MOVE                             R6 R2
       79 CALL                             R4 2 1
       80 JUMPIFNOT                        R4 ; [+8]
       81 GETIMPORT                        R4 K19 [string.match]
       83 MOVE                             R5 R1
       84 LOADK                            R6 K20 ["^%s*$"]
       85 CALL                             R4 2 1
       86 JUMPIFNOT                        R4 ; [+2]
       87 LOADK                            R4 K21 ["If the endpoint takes multipart/form-data, resend with bodyEncoding: \"multipart\"."]
       88 RETURN                           R4 1
       89 LOADNIL                          R4
       90 RETURN                           R4 1

PROTO_4:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+4]
        7 LENGTH                           R1 R0
        8 JUMPIFNOTEQKN                    R1 K3 [0] ; [+4]
       10 LOADNIL                          R1
       11 LOADK                            R2 K4 ["files must be a non-empty array of { name, path } objects"]
       12 RETURN                           R1 2
       13 LENGTH                           R1 R0
       14 LOADN                            R2 5
       15 JUMPIFNOTLT                      R2 R1 ; [+8]
       17 LOADNIL                          R1
       18 LOADK                            R2 K5 ["files accepts at most %* files per request"]
       19 LOADN                            R4 5
       20 NAMECALL                         R2 R2 K6 ["format"]
       22 CALL                             R2 2 1
       23 RETURN                           R1 2
       24 NEWTABLE                         R1 0 0
       26 LOADN                            R4 1
       27 LENGTH                           R2 R0
       28 LOADN                            R3 1
       29 FORNPREP                         R2
       30 GETTABLE                         R5 R0 R4
       31 FASTCALL1                        TYPE R5 ; [+3]
       32 MOVE                             R7 R5
       33 GETIMPORT                        R6 K1 [type]
       35 CALL                             R6 1 1
       36 JUMPIFEQKS                       R6 K2 ["table"] ; [+8]
       38 LOADNIL                          R6
       39 LOADK                            R7 K7 ["files[%*] must be an object with name and path"]
       40 MOVE                             R9 R4
       41 NAMECALL                         R7 R7 K6 ["format"]
       43 CALL                             R7 2 1
       44 RETURN                           R6 2
       45 GETTABLEKS                       R6 R5 K8 ["name"]
       47 GETTABLEKS                       R7 R5 K9 ["path"]
       49 GETTABLEKS                       R8 R5 K10 ["contentType"]
       51 FASTCALL1                        TYPE R6 ; [+3]
       52 MOVE                             R10 R6
       53 GETIMPORT                        R9 K1 [type]
       55 CALL                             R9 1 1
       56 JUMPIFNOTEQKS                    R9 K11 ["string"] ; [+7]
       58 GETIMPORT                        R9 K13 [string.match]
       60 MOVE                             R10 R6
       61 LOADK                            R11 K14 ["^[%w_%-%.]+$"]
       62 CALL                             R9 2 1
       63 JUMPIF                           R9 ; [+7]
       64 LOADNIL                          R9
       65 LOADK                            R10 K15 ["files[%*].name must be a form field name such as \"fileContent\""]
       66 MOVE                             R12 R4
       67 NAMECALL                         R10 R10 K6 ["format"]
       69 CALL                             R10 2 1
       70 RETURN                           R9 2
       71 FASTCALL1                        TYPE R7 ; [+3]
       72 MOVE                             R10 R7
       73 GETIMPORT                        R9 K1 [type]
       75 CALL                             R9 1 1
       76 JUMPIFNOTEQKS                    R9 K11 ["string"] ; [+13]
       78 GETUPVAL                         R9 0
       79 GETTABLEKS                       R9 R9 K16 ["isAbsolute"]
       81 MOVE                             R10 R7
       82 CALL                             R9 1 1
       83 JUMPIFNOT                        R9 ; [+6]
       84 GETUPVAL                         R9 0
       85 GETTABLEKS                       R9 R9 K17 ["hasRelativeSegment"]
       87 MOVE                             R10 R7
       88 CALL                             R9 1 1
       89 JUMPIFNOT                        R9 ; [+7]
       90 LOADNIL                          R9
       91 LOADK                            R10 K18 ["files[%*].path must be an absolute local file path without '.' or '..' segments"]
       92 MOVE                             R12 R4
       93 NAMECALL                         R10 R10 K6 ["format"]
       95 CALL                             R10 2 1
       96 RETURN                           R9 2
       97 GETIMPORT                        R9 K20 [string.lower]
       99 GETIMPORT                        R11 K13 [string.match]
      101 MOVE                             R12 R7
      102 LOADK                            R13 K22 ["%.([^%./\\]+)$"]
      103 CALL                             R11 2 1
      104 ORK                              R10 R11 K21 [""]
      105 CALL                             R9 1 1
      106 GETUPVAL                         R11 1
      107 GETTABLE                         R10 R11 R9
      108 JUMPIF                           R10 ; [+12]
      109 LOADNIL                          R11
      110 LOADK                            R12 K23 ["files[%*].path must be an asset file with one of these extensions: %*"]
      111 MOVE                             R14 R4
      112 GETIMPORT                        R15 K25 [table.concat]
      114 GETUPVAL                         R16 2
      115 LOADK                            R17 K26 [", "]
      116 CALL                             R15 2 1
      117 NAMECALL                         R12 R12 K6 ["format"]
      119 CALL                             R12 3 1
      120 RETURN                           R11 2
      121 JUMPIFEQKNIL                     R8 ; [+22]
      123 FASTCALL1                        TYPE R8 ; [+3]
      124 MOVE                             R12 R8
      125 GETIMPORT                        R11 K1 [type]
      127 CALL                             R11 1 1
      128 JUMPIFNOTEQKS                    R11 K11 ["string"] ; [+7]
      130 GETIMPORT                        R11 K13 [string.match]
      132 MOVE                             R12 R8
      133 LOADK                            R13 K27 ["^[%w%-%.%+]+/[%w%-%.%+]+$"]
      134 CALL                             R11 2 1
      135 JUMPIF                           R11 ; [+8]
      136 LOADNIL                          R11
      137 LOADK                            R12 K28 ["files[%*].contentType must be a MIME type such as \"%*\""]
      138 MOVE                             R14 R4
      139 MOVE                             R15 R10
      140 NAMECALL                         R12 R12 K6 ["format"]
      142 CALL                             R12 3 1
      143 RETURN                           R11 2
      144 DUPTABLE                         R13 K29 [{"name", "path", "contentType"}]
      145 SETTABLEKS                       R6 R13 K8 ["name"]
      147 SETTABLEKS                       R7 R13 K9 ["path"]
      149 OR                               R14 R8 R10
      150 SETTABLEKS                       R14 R13 K10 ["contentType"]
      152 FASTCALL2                        TABLE_INSERT R1 R13 ; [+4]
      154 MOVE                             R12 R1
      155 GETIMPORT                        R11 K31 [table.insert]
      157 CALL                             R11 2 0
      158 FORNLOOP                         R2
      159 MOVE                             R2 R1
      160 LOADNIL                          R3
      161 RETURN                           R2 2

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["apisUrl"]
        3 JUMPIFEQKNIL                     R0 ; [+3]
        5 JUMPIFNOTEQKS                    R0 K1 [""] ; [+3]
        7 LOADK                            R1 K2 ["https://apis.roblox.com"]
        8 RETURN                           R1 1
        9 GETIMPORT                        R1 K5 [string.gsub]
       11 MOVE                             R2 R0
       12 LOADK                            R3 K6 ["/+$"]
       13 LOADK                            R4 K1 [""]
       14 CALL                             R1 3 1
       15 RETURN                           R1 1

PROTO_6:
        0 LOADN                            R3 1
        1 LOADN                            R4 1
        2 FASTCALL3                        STRING_SUB R0 R3 R4
        4 MOVE                             R2 R0
        5 GETIMPORT                        R1 K2 [string.sub]
        7 CALL                             R1 3 1
        8 JUMPIFEQKS                       R1 K3 ["/"] ; [+4]
       10 LOADNIL                          R1
       11 LOADK                            R2 K4 ["endpoint must be a path starting with /, such as /cloud/v2/universes/123"]
       12 RETURN                           R1 2
       13 GETIMPORT                        R2 K6 [string.match]
       15 MOVE                             R3 R0
       16 LOADK                            R4 K7 ["^[^?#]*"]
       17 CALL                             R2 2 1
       18 OR                               R1 R2 R0
       19 GETIMPORT                        R2 K9 [string.find]
       21 MOVE                             R3 R1
       22 LOADK                            R4 K10 ["/%.%./"]
       23 CALL                             R2 2 1
       24 JUMPIF                           R2 ; [+12]
       25 GETIMPORT                        R2 K9 [string.find]
       27 MOVE                             R3 R1
       28 LOADK                            R4 K11 ["/%.%.$"]
       29 CALL                             R2 2 1
       30 JUMPIF                           R2 ; [+6]
       31 GETIMPORT                        R2 K9 [string.find]
       33 MOVE                             R3 R0
       34 LOADK                            R4 K12 ["[%s\\]"]
       35 CALL                             R2 2 1
       36 JUMPIFNOT                        R2 ; [+3]
       37 LOADNIL                          R2
       38 LOADK                            R3 K13 ["endpoint must not contain '..' path segments, whitespace, or backslashes"]
       39 RETURN                           R2 2
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K14 ["apisUrl"]
       43 JUMPIFEQKNIL                     R4 ; [+3]
       45 JUMPIFNOTEQKS                    R4 K15 [""] ; [+3]
       47 LOADK                            R3 K16 ["https://apis.roblox.com"]
       48 JUMP                             ; [+7]
       49 GETIMPORT                        R5 K18 [string.gsub]
       51 MOVE                             R6 R4
       52 LOADK                            R7 K19 ["/+$"]
       53 LOADK                            R8 K15 [""]
       54 CALL                             R5 3 1
       55 MOVE                             R3 R5
       56 MOVE                             R4 R0
       57 CONCAT                           R2 R3 R4
       58 LOADNIL                          R3
       59 RETURN                           R2 2

PROTO_7:
        0 GETTABLEKS                       R3 R0 K0 ["name"]
        2 GETTABLEKS                       R4 R1 K0 ["name"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
        3 JUMPIFNOT                        R2 ; [+2]
        4 LOADK                            R1 K1 ["With files or bodyEncoding \"multipart\", body must be a JSON object whose keys are form field names, for example {\"request\":{...}}"]
        5 JUMP                             ; [+1]
        6 LOADK                            R1 K2 ["With files, body must be a JSON object whose keys are form field names, for example {\"request\":{...}}"]
        7 JUMPIFEQKNIL                     R0 ; [+3]
        9 JUMPIFNOTEQKS                    R0 K3 [""] ; [+5]
       11 NEWTABLE                         R2 0 0
       13 LOADNIL                          R3
       14 RETURN                           R2 2
       15 FASTCALL1                        TYPE R0 ; [+3]
       16 MOVE                             R3 R0
       17 GETIMPORT                        R2 K5 [type]
       19 CALL                             R2 1 1
       20 JUMPIFNOTEQKS                    R2 K6 ["string"] ; [+16]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K7 ["json"]
       25 GETTABLEKS                       R3 R3 K8 ["decodeAsync"]
       27 MOVE                             R4 R0
       28 FASTPCALL                        pcall 2 ; [+2]
       29 GETIMPORT                        R2 K10 [pcall]
       31 CALL                             R2 2 2
       32 JUMPIF                           R2 ; [+3]
       33 LOADNIL                          R4
       34 MOVE                             R5 R1
       35 RETURN                           R4 2
       36 MOVE                             R0 R3
       37 FASTCALL1                        TYPE R0 ; [+3]
       38 MOVE                             R3 R0
       39 GETIMPORT                        R2 K5 [type]
       41 CALL                             R2 1 1
       42 JUMPIFNOTEQKS                    R2 K11 ["table"] ; [+5]
       44 LENGTH                           R2 R0
       45 LOADN                            R3 0
       46 JUMPIFNOTLT                      R3 R2 ; [+4]
       48 LOADNIL                          R2
       49 MOVE                             R3 R1
       50 RETURN                           R2 2
       51 NEWTABLE                         R2 0 0
       53 MOVE                             R3 R0
       54 LOADNIL                          R4
       55 LOADNIL                          R5
       56 FORGPREP                         R3
       57 FASTCALL1                        TYPE R6 ; [+3]
       58 MOVE                             R9 R6
       59 GETIMPORT                        R8 K5 [type]
       61 CALL                             R8 1 1
       62 JUMPIFNOTEQKS                    R8 K6 ["string"] ; [+7]
       64 GETIMPORT                        R8 K13 [string.match]
       66 MOVE                             R9 R6
       67 LOADK                            R10 K14 ["^[%w_%-%.]+$"]
       68 CALL                             R8 2 1
       69 JUMPIF                           R8 ; [+3]
       70 LOADNIL                          R8
       71 MOVE                             R9 R1
       72 RETURN                           R8 2
       73 FASTCALL1                        TYPE R7 ; [+3]
       74 MOVE                             R10 R7
       75 GETIMPORT                        R9 K5 [type]
       77 CALL                             R9 1 1
       78 JUMPIFNOTEQKS                    R9 K11 ["table"] ; [+9]
       80 GETUPVAL                         R8 1
       81 GETTABLEKS                       R8 R8 K7 ["json"]
       83 GETTABLEKS                       R8 R8 K15 ["encodeAsync"]
       85 MOVE                             R9 R7
       86 CALL                             R8 1 1
       87 JUMP                             ; [+5]
       88 FASTCALL1                        TOSTRING R7 ; [+3]
       89 MOVE                             R9 R7
       90 GETIMPORT                        R8 K17 [tostring]
       92 CALL                             R8 1 1
       93 DUPTABLE                         R11 K20 [{"name", "value"}]
       94 SETTABLEKS                       R6 R11 K18 ["name"]
       96 SETTABLEKS                       R8 R11 K19 ["value"]
       98 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
      100 MOVE                             R10 R2
      101 GETIMPORT                        R9 K22 [table.insert]
      103 CALL                             R9 2 0
      104 FORGLOOP                         R3 2 ; [-48]
      106 GETIMPORT                        R3 K24 [table.sort]
      108 MOVE                             R4 R2
      109 DUPCLOSURE                       R5 K25 [PROTO_7]
      110 CALL                             R3 2 0
      111 MOVE                             R3 R2
      112 LOADNIL                          R4
      113 RETURN                           R3 2

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureVirtualFileSystemAgentGrants"]
        3 JUMPIFNOT                        R1 ; [+43]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["agentFileAccess"]
        7 GETTABLEKS                       R2 R2 K2 ["getGrantsAsync"]
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R1 K4 [pcall]
       12 CALL                             R1 1 2
       13 JUMPIF                           R1 ; [+10]
       14 LOADK                            R3 K5 ["Could not read the files and directories shared with the Assistant: %*"]
       15 FASTCALL1                        TOSTRING R2 ; [+3]
       16 MOVE                             R6 R2
       17 GETIMPORT                        R5 K7 [tostring]
       19 CALL                             R5 1 1
       20 NAMECALL                         R3 R3 K8 ["format"]
       22 CALL                             R3 2 1
       23 RETURN                           R3 1
       24 MOVE                             R3 R0
       25 LOADNIL                          R4
       26 LOADNIL                          R5
       27 FORGPREP                         R3
       28 GETUPVAL                         R8 2
       29 GETTABLEKS                       R8 R8 K9 ["isPathGranted"]
       31 GETTABLEKS                       R9 R7 K10 ["path"]
       33 MOVE                             R10 R2
       34 CALL                             R8 2 1
       35 JUMPIF                           R8 ; [+7]
       36 LOADK                            R8 K11 ["%* is not a file or inside a directory shared with the Assistant. Ask the creator to add the file or its directory under Local file access in Assistant Settings -> MCP Permissions, then retry with the path as it is listed there. Do not copy or move the file to work around this."]
       37 GETTABLEKS                       R10 R7 K10 ["path"]
       39 NAMECALL                         R8 R8 K8 ["format"]
       41 CALL                             R8 2 1
       42 RETURN                           R8 1
       43 FORGLOOP                         R3 2 ; [-16]
       45 LOADNIL                          R3
       46 RETURN                           R3 1
       47 GETUPVAL                         R2 3
       48 GETTABLEKS                       R2 R2 K12 ["getAsync"]
       50 GETUPVAL                         R3 1
       51 FASTPCALL                        pcall 2 ; [+2]
       52 GETIMPORT                        R1 K4 [pcall]
       54 CALL                             R1 2 2
       55 JUMPIF                           R1 ; [+10]
       56 LOADK                            R3 K13 ["Could not read the approved upload directories: %*"]
       57 FASTCALL1                        TOSTRING R2 ; [+3]
       58 MOVE                             R6 R2
       59 GETIMPORT                        R5 K7 [tostring]
       61 CALL                             R5 1 1
       62 NAMECALL                         R3 R3 K8 ["format"]
       64 CALL                             R3 2 1
       65 RETURN                           R3 1
       66 MOVE                             R3 R0
       67 LOADNIL                          R4
       68 LOADNIL                          R5
       69 FORGPREP                         R3
       70 GETUPVAL                         R8 3
       71 GETTABLEKS                       R8 R8 K14 ["isPathAllowed"]
       73 GETTABLEKS                       R9 R7 K10 ["path"]
       75 MOVE                             R10 R2
       76 CALL                             R8 2 1
       77 JUMPIF                           R8 ; [+7]
       78 LOADK                            R8 K15 ["%* is not inside a directory approved for uploads. Ask the creator to add the file's directory to the approved upload directories in Assistant Settings -> MCP Permissions, then retry. Do not copy or move the file to work around this."]
       79 GETTABLEKS                       R10 R7 K10 ["path"]
       81 NAMECALL                         R8 R8 K8 ["format"]
       83 CALL                             R8 2 1
       84 RETURN                           R8 1
       85 FORGLOOP                         R3 2 ; [-16]
       87 LOADNIL                          R3
       88 RETURN                           R3 1

PROTO_10:
        0 LENGTH                           R2 R1
        1 LOADN                            R3 0
        2 JUMPIFNOTLT                      R3 R2 ; [+9]
        4 GETUPVAL                         R2 0
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 JUMPIFNOT                        R2 ; [+4]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 MOVE                             R5 R2
       11 RETURN                           R3 3
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K0 ["new"]
       15 CALL                             R2 0 1
       16 LOADB                            R5 1
       17 NAMECALL                         R3 R2 K1 ["forceMultipart"]
       19 CALL                             R3 2 0
       20 MOVE                             R3 R0
       21 LOADNIL                          R4
       22 LOADNIL                          R5
       23 FORGPREP                         R3
       24 GETTABLEKS                       R10 R7 K2 ["name"]
       26 GETTABLEKS                       R11 R7 K3 ["value"]
       28 NAMECALL                         R8 R2 K4 ["addField"]
       30 CALL                             R8 3 0
       31 FORGLOOP                         R3 2 ; [-8]
       33 MOVE                             R3 R1
       34 LOADNIL                          R4
       35 LOADNIL                          R5
       36 FORGPREP                         R3
       37 GETUPVAL                         R9 2
       38 GETTABLEKS                       R9 R9 K5 ["importFileBinaryAsync"]
       40 GETTABLEKS                       R10 R7 K6 ["path"]
       42 GETUPVAL                         R11 3
       43 FASTPCALL                        pcall 3 ; [+2]
       44 GETIMPORT                        R8 K8 [pcall]
       46 CALL                             R8 3 2
       47 JUMPIFNOT                        R8 ; [+9]
       48 FASTCALL1                        TYPE R9 ; [+3]
       49 MOVE                             R11 R9
       50 GETIMPORT                        R10 K10 [type]
       52 CALL                             R10 1 1
       53 JUMPIFNOTEQKS                    R10 K11 ["string"] ; [+3]
       55 JUMPIFNOTEQKS                    R9 K12 [""] ; [+17]
       57 LOADNIL                          R10
       58 LOADNIL                          R11
       59 LOADK                            R12 K13 ["Could not read %* (files must exist and be at most %* MB): %*"]
       60 GETTABLEKS                       R14 R7 K6 ["path"]
       62 GETUPVAL                         R16 3
       63 IDIVK                            R15 R16 K14 [1048576]
       64 FASTCALL1                        TOSTRING R9 ; [+3]
       65 MOVE                             R17 R9
       66 GETIMPORT                        R16 K16 [tostring]
       68 CALL                             R16 1 1
       69 NAMECALL                         R12 R12 K17 ["format"]
       71 CALL                             R12 4 1
       72 RETURN                           R10 3
       73 GETTABLEKS                       R12 R7 K2 ["name"]
       75 GETUPVAL                         R13 1
       76 GETTABLEKS                       R13 R13 K18 ["file"]
       78 GETTABLEKS                       R15 R7 K6 ["path"]
       80 GETIMPORT                        R17 K20 [string.match]
       82 MOVE                             R18 R15
       83 LOADK                            R19 K21 ["[^/\\]+$"]
       84 CALL                             R17 2 1
       85 ORK                              R16 R17 K18 ["file"]
       86 GETIMPORT                        R17 K23 [string.gsub]
       88 MOVE                             R18 R16
       89 LOADK                            R19 K24 ["[%c\"\\]"]
       90 LOADK                            R20 K25 ["_"]
       91 CALL                             R17 3 1
       92 MOVE                             R14 R17
       93 GETIMPORT                        R15 K28 [buffer.fromstring]
       95 MOVE                             R16 R9
       96 CALL                             R15 1 1
       97 GETTABLEKS                       R16 R7 K29 ["contentType"]
       99 CALL                             R13 3 -1
      100 NAMECALL                         R10 R2 K30 ["addFile"]
      102 CALL                             R10 -1 0
      103 FORGLOOP                         R3 2 ; [-67]
      105 NAMECALL                         R3 R2 K31 ["build"]
      107 CALL                             R3 1 1
      108 NAMECALL                         R4 R2 K32 ["getContentType"]
      110 CALL                             R4 1 1
      111 LOADNIL                          R5
      112 RETURN                           R3 3

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tools"]
        3 GETTABLEKS                       R0 R0 K1 ["executeLuau"]
        5 GETTABLEKS                       R0 R0 K2 ["loadCode"]
        7 LOADK                            R1 K3 ["local HttpService = game:GetService(\"HttpService\")\nlocal request = ...\n\nlocal tokenOk, token = pcall(function()\n\treturn HttpService:RequestAccessTokenScopesAsync(HttpService:JSONDecode(request.scopesJson))\nend)\nif not tokenOk then\n\treturn { ok = false, tokenError = tostring(token) }\nend\n\nlocal headers = {}\nif request.useApiKeyHeader then\n\theaders[\"x-api-key\"] = token\nelse\n\theaders.Authorization = token\nend\nif request.body then\n\theaders[\"Content-Type\"] = request.contentType\nend\n\nlocal requestOk, response = pcall(function()\n\treturn HttpService:RequestAsync({ Url = request.url, Method = request.method, Headers = headers, Body = request.body })\nend)\nif not requestOk then\n\treturn { ok = false, error = tostring(response) }\nend\n\nreturn {\n\tok = true,\n\tstatusCode = response.StatusCode,\n\tstatusMessage = response.StatusMessage,\n\tbody = response.Body,\n}\n"]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K4 ["isMcpOriginated"]
       11 CALL                             R0 2 2
       12 MOVE                             R2 R1
       13 GETUPVAL                         R3 2
       14 CALL                             R2 1 -1
       15 RETURN                           R2 -1

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["body"]
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADK                            R2 K1 ["application/json"]
        4 JUMP                             ; [+1]
        5 LOADNIL                          R2
        6 GETTABLEKS                       R3 R0 K2 ["formFields"]
        8 JUMPIFNOT                        R3 ; [+16]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R4 R0 K2 ["formFields"]
       12 GETTABLEKS                       R5 R0 K3 ["files"]
       14 JUMPIF                           R5 ; [+2]
       15 NEWTABLE                         R5 0 0
       17 CALL                             R3 2 3
       18 JUMPIFNOT                        R5 ; [+4]
       19 DUPTABLE                         R6 K7 [{["ok"] = False, ["error"]}]
       20 SETTABLEKS                       R5 R6 K6 ["error"]
       22 RETURN                           R6 1
       23 MOVE                             R1 R3
       24 MOVE                             R2 R4
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K8 ["json"]
       28 GETTABLEKS                       R3 R3 K9 ["encodeAsync"]
       30 GETTABLEKS                       R4 R0 K10 ["scopes"]
       32 CALL                             R3 1 1
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K11 ["getEngineFeature"]
       36 LOADK                            R6 K12 ["StudioAssistantPermissions"]
       37 CALL                             R5 1 1
       38 JUMPIFEQKB                       R5 TRUE ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 DUPTABLE                         R5 K18 [{"method", "url", "body", "contentType", "scopesJson", "useApiKeyHeader"}]
       43 GETTABLEKS                       R6 R0 K13 ["method"]
       45 SETTABLEKS                       R6 R5 K13 ["method"]
       47 GETTABLEKS                       R6 R0 K14 ["url"]
       49 SETTABLEKS                       R6 R5 K14 ["url"]
       51 SETTABLEKS                       R1 R5 K0 ["body"]
       53 SETTABLEKS                       R2 R5 K15 ["contentType"]
       55 SETTABLEKS                       R3 R5 K16 ["scopesJson"]
       57 SETTABLEKS                       R4 R5 K17 ["useApiKeyHeader"]
       59 NEWCLOSURE                       R7 P0
       60 CAPTURE                          UPVAL U1
       61 CAPTURE                          VAL R0
       62 CAPTURE                          VAL R5
       63 FASTPCALL                        pcall 1 ; [+2]
       64 GETIMPORT                        R6 K20 [pcall]
       66 CALL                             R6 1 2
       67 JUMPIF                           R6 ; [+13]
       68 DUPTABLE                         R8 K7 [{["ok"] = False, ["error"]}]
       69 LOADK                            R9 K21 ["Open Cloud request failed: %*"]
       70 FASTCALL1                        TOSTRING R7 ; [+3]
       71 MOVE                             R12 R7
       72 GETIMPORT                        R11 K23 [tostring]
       74 CALL                             R11 1 1
       75 NAMECALL                         R9 R9 K24 ["format"]
       77 CALL                             R9 2 1
       78 SETTABLEKS                       R9 R8 K6 ["error"]
       80 RETURN                           R8 1
       81 FASTCALL1                        TYPE R7 ; [+3]
       82 MOVE                             R9 R7
       83 GETIMPORT                        R8 K26 [type]
       85 CALL                             R8 1 1
       86 JUMPIFEQKS                       R8 K27 ["table"] ; [+14]
       88 DUPTABLE                         R8 K7 [{["ok"] = False, ["error"]}]
       89 LOADK                            R9 K28 ["Open Cloud request returned an unexpected result: %*"]
       90 FASTCALL1                        TOSTRING R7 ; [+3]
       91 MOVE                             R12 R7
       92 GETIMPORT                        R11 K23 [tostring]
       94 CALL                             R11 1 1
       95 NAMECALL                         R9 R9 K24 ["format"]
       97 CALL                             R9 2 1
       98 SETTABLEKS                       R9 R8 K6 ["error"]
      100 RETURN                           R8 1
      101 RETURN                           R7 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 RETURN                           R2 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 MOVE                             R4 R0
        3 NAMECALL                         R2 R2 K0 ["addText"]
        5 CALL                             R2 2 1
        6 MOVE                             R4 R1
        7 NAMECALL                         R2 R2 K1 ["setStructuredContent"]
        9 CALL                             R2 2 1
       10 LOADB                            R4 1
       11 NAMECALL                         R2 R2 K2 ["setError"]
       13 CALL                             R2 2 1
       14 NAMECALL                         R2 R2 K3 ["build"]
       16 CALL                             R2 1 -1
       17 RETURN                           R2 -1

PROTO_16:
        0 GETIMPORT                        R2 K2 [string.upper]
        2 GETTABLEKS                       R4 R0 K4 ["method"]
        4 ORK                              R3 R4 K3 [""]
        5 CALL                             R2 1 1
        6 GETIMPORT                        R3 K7 [table.find]
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R2
       10 CALL                             R3 2 1
       11 JUMPIF                           R3 ; [+17]
       12 GETUPVAL                         R3 1
       13 LOADK                            R4 K8 ["method must be one of %*"]
       14 GETIMPORT                        R6 K10 [table.concat]
       16 GETUPVAL                         R7 0
       17 LOADK                            R8 K11 [", "]
       18 CALL                             R6 2 1
       19 NAMECALL                         R4 R4 K12 ["format"]
       21 CALL                             R4 2 1
       22 DUPTABLE                         R5 K13 [{"method"}]
       23 GETTABLEKS                       R6 R0 K4 ["method"]
       25 SETTABLEKS                       R6 R5 K4 ["method"]
       27 CALL                             R3 2 -1
       28 RETURN                           R3 -1
       29 GETUPVAL                         R3 2
       30 GETTABLEKS                       R5 R0 K14 ["endpoint"]
       32 ORK                              R4 R5 K3 [""]
       33 CALL                             R3 1 2
       34 JUMPIF                           R3 ; [+11]
       35 GETUPVAL                         R5 1
       36 MOVE                             R6 R4
       37 DUPTABLE                         R7 K15 [{"method", "endpoint"}]
       38 SETTABLEKS                       R2 R7 K4 ["method"]
       40 GETTABLEKS                       R8 R0 K14 ["endpoint"]
       42 SETTABLEKS                       R8 R7 K14 ["endpoint"]
       44 CALL                             R5 2 -1
       45 RETURN                           R5 -1
       46 DUPTABLE                         R5 K19 [{"method", "url", "scopes", "isMcpOriginated"}]
       47 SETTABLEKS                       R2 R5 K4 ["method"]
       49 SETTABLEKS                       R3 R5 K16 ["url"]
       51 GETTABLEKS                       R6 R0 K17 ["scopes"]
       53 JUMPIF                           R6 ; [+2]
       54 NEWTABLE                         R6 0 0
       56 SETTABLEKS                       R6 R5 K17 ["scopes"]
       58 JUMPIFNOT                        R1 ; [+3]
       59 GETTABLEKS                       R6 R1 K20 ["isThirdPartyRequest"]
       61 JUMPIF                           R6 ; [+1]
       62 LOADNIL                          R6
       63 SETTABLEKS                       R6 R5 K18 ["isMcpOriginated"]
       65 GETUPVAL                         R6 3
       66 GETTABLEKS                       R6 R6 K21 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
       68 JUMPIFNOT                        R6 ; [+18]
       69 GETTABLEKS                       R7 R0 K22 ["files"]
       71 FASTCALL1                        TYPE R7 ; [+2]
       72 GETIMPORT                        R6 K24 [type]
       74 CALL                             R6 1 1
       75 JUMPIFNOTEQKS                    R6 K5 ["table"] ; [+11]
       77 GETIMPORT                        R6 K26 [next]
       79 GETTABLEKS                       R7 R0 K22 ["files"]
       81 CALL                             R6 1 1
       82 JUMPIFNOTEQKNIL                  R6 ; [+4]
       84 LOADNIL                          R6
       85 SETTABLEKS                       R6 R0 K22 ["files"]
       87 GETTABLEKS                       R7 R0 K22 ["files"]
       89 JUMPIFEQKNIL                     R7 ; [+3]
       91 LOADK                            R6 K27 ["multipart"]
       92 JUMP                             ; [+1]
       93 LOADK                            R6 K28 ["json"]
       94 GETUPVAL                         R8 3
       95 GETTABLEKS                       R8 R8 K21 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
       97 JUMPIFNOT                        R8 ; [+4]
       98 GETTABLEKS                       R8 R0 K29 ["bodyEncoding"]
      100 OR                               R7 R8 R6
      101 JUMP                             ; [+1]
      102 MOVE                             R7 R6
      103 GETIMPORT                        R8 K7 [table.find]
      105 GETUPVAL                         R9 4
      106 MOVE                             R10 R7
      107 CALL                             R8 2 1
      108 JUMPIF                           R8 ; [+17]
      109 GETUPVAL                         R8 1
      110 LOADK                            R9 K30 ["bodyEncoding must be one of %*"]
      111 GETIMPORT                        R11 K10 [table.concat]
      113 GETUPVAL                         R12 4
      114 LOADK                            R13 K11 [", "]
      115 CALL                             R11 2 1
      116 NAMECALL                         R9 R9 K12 ["format"]
      118 CALL                             R9 2 1
      119 DUPTABLE                         R10 K31 [{"method", "url"}]
      120 SETTABLEKS                       R2 R10 K4 ["method"]
      122 SETTABLEKS                       R3 R10 K16 ["url"]
      124 CALL                             R8 2 -1
      125 RETURN                           R8 -1
      126 JUMPIFNOTEQKS                    R7 K28 ["json"] ; [+14]
      128 GETTABLEKS                       R8 R0 K22 ["files"]
      130 JUMPIFEQKNIL                     R8 ; [+10]
      132 GETUPVAL                         R8 1
      133 LOADK                            R9 K32 ["files are sent as multipart/form-data, so bodyEncoding must be \"multipart\" or omitted"]
      134 DUPTABLE                         R10 K31 [{"method", "url"}]
      135 SETTABLEKS                       R2 R10 K4 ["method"]
      137 SETTABLEKS                       R3 R10 K16 ["url"]
      139 CALL                             R8 2 -1
      140 RETURN                           R8 -1
      141 JUMPIFNOTEQKS                    R7 K27 ["multipart"] ; [+85]
      143 GETIMPORT                        R8 K7 [table.find]
      145 GETUPVAL                         R9 5
      146 MOVE                             R10 R2
      147 CALL                             R8 2 1
      148 JUMPIF                           R8 ; [+25]
      149 GETTABLEKS                       R9 R0 K22 ["files"]
      151 JUMPIFEQKNIL                     R9 ; [+3]
      153 LOADK                            R8 K22 ["files"]
      154 JUMP                             ; [+1]
      155 LOADK                            R8 K33 ["Multipart bodies"]
      156 GETUPVAL                         R9 1
      157 LOADK                            R10 K34 ["%* can only be sent with %*"]
      158 MOVE                             R12 R8
      159 GETIMPORT                        R13 K10 [table.concat]
      161 GETUPVAL                         R14 5
      162 LOADK                            R15 K11 [", "]
      163 CALL                             R13 2 1
      164 NAMECALL                         R10 R10 K12 ["format"]
      166 CALL                             R10 3 1
      167 DUPTABLE                         R11 K31 [{"method", "url"}]
      168 SETTABLEKS                       R2 R11 K4 ["method"]
      170 SETTABLEKS                       R3 R11 K16 ["url"]
      172 CALL                             R9 2 -1
      173 RETURN                           R9 -1
      174 GETTABLEKS                       R8 R0 K22 ["files"]
      176 JUMPIFEQKNIL                     R8 ; [+17]
      178 GETUPVAL                         R8 6
      179 GETTABLEKS                       R9 R0 K22 ["files"]
      181 CALL                             R8 1 2
      182 JUMPIF                           R8 ; [+9]
      183 GETUPVAL                         R10 1
      184 MOVE                             R11 R9
      185 DUPTABLE                         R12 K31 [{"method", "url"}]
      186 SETTABLEKS                       R2 R12 K4 ["method"]
      188 SETTABLEKS                       R3 R12 K16 ["url"]
      190 CALL                             R10 2 -1
      191 RETURN                           R10 -1
      192 SETTABLEKS                       R8 R5 K22 ["files"]
      194 GETUPVAL                         R8 7
      195 GETTABLEKS                       R9 R0 K35 ["body"]
      197 CALL                             R8 1 2
      198 JUMPIF                           R8 ; [+9]
      199 GETUPVAL                         R10 1
      200 MOVE                             R11 R9
      201 DUPTABLE                         R12 K31 [{"method", "url"}]
      202 SETTABLEKS                       R2 R12 K4 ["method"]
      204 SETTABLEKS                       R3 R12 K16 ["url"]
      206 CALL                             R10 2 -1
      207 RETURN                           R10 -1
      208 LENGTH                           R10 R8
      209 JUMPIFNOTEQKN                    R10 K36 [0] ; [+14]
      211 GETTABLEKS                       R10 R5 K22 ["files"]
      213 JUMPIFNOTEQKNIL                  R10 ; [+10]
      215 GETUPVAL                         R10 1
      216 LOADK                            R11 K37 ["bodyEncoding \"multipart\" needs at least one form field in body, or files to upload"]
      217 DUPTABLE                         R12 K31 [{"method", "url"}]
      218 SETTABLEKS                       R2 R12 K4 ["method"]
      220 SETTABLEKS                       R3 R12 K16 ["url"]
      222 CALL                             R10 2 -1
      223 RETURN                           R10 -1
      224 SETTABLEKS                       R8 R5 K38 ["formFields"]
      226 JUMP                             ; [+24]
      227 GETTABLEKS                       R8 R0 K35 ["body"]
      229 FASTCALL1                        TYPE R8 ; [+3]
      230 MOVE                             R10 R8
      231 GETIMPORT                        R9 K24 [type]
      233 CALL                             R9 1 1
      234 JUMPIFNOTEQKS                    R9 K5 ["table"] ; [+9]
      236 GETUPVAL                         R9 8
      237 GETTABLEKS                       R9 R9 K28 ["json"]
      239 GETTABLEKS                       R9 R9 K39 ["encodeAsync"]
      241 MOVE                             R10 R8
      242 CALL                             R9 1 1
      243 MOVE                             R8 R9
      244 JUMPIFNOTEQKS                    R8 K3 [""] ; [+3]
      246 LOADNIL                          R9
      247 JUMP                             ; [+1]
      248 MOVE                             R9 R8
      249 SETTABLEKS                       R9 R5 K35 ["body"]
      251 GETUPVAL                         R8 9
      252 GETUPVAL                         R10 10
      253 GETTABLEKS                       R10 R10 K40 ["Identity"]
      255 GETTABLEKS                       R10 R10 K41 ["Edit"]
      257 MOVE                             R11 R5
      258 NAMECALL                         R8 R8 K42 ["InvokeAsync"]
      260 CALL                             R8 3 1
      261 GETTABLEKS                       R9 R8 K43 ["tokenError"]
      263 JUMPIFNOT                        R9 ; [+14]
      264 GETUPVAL                         R9 1
      265 LOADK                            R10 K44 ["Could not acquire an Open Cloud access token: %*. Ask the creator to grant the required scope in the Assistant MCP Permissions settings, then retry."]
      266 GETTABLEKS                       R12 R8 K43 ["tokenError"]
      268 NAMECALL                         R10 R10 K12 ["format"]
      270 CALL                             R10 2 1
      271 DUPTABLE                         R11 K31 [{"method", "url"}]
      272 SETTABLEKS                       R2 R11 K4 ["method"]
      274 SETTABLEKS                       R3 R11 K16 ["url"]
      276 CALL                             R9 2 -1
      277 RETURN                           R9 -1
      278 GETTABLEKS                       R9 R8 K45 ["ok"]
      280 JUMPIF                           R9 ; [+11]
      281 GETUPVAL                         R9 1
      282 GETTABLEKS                       R11 R8 K47 ["error"]
      284 ORK                              R10 R11 K46 ["Open Cloud request failed"]
      285 DUPTABLE                         R11 K31 [{"method", "url"}]
      286 SETTABLEKS                       R2 R11 K4 ["method"]
      288 SETTABLEKS                       R3 R11 K16 ["url"]
      290 CALL                             R9 2 -1
      291 RETURN                           R9 -1
      292 GETTABLEKS                       R9 R8 K48 ["statusCode"]
      294 LOADB                            R10 0
      295 LOADN                            R11 200
      296 JUMPIFNOTLE                      R11 R9 ; [+6]
      298 LOADN                            R11 300
      299 JUMPIFLT                         R9 R11 ; [+2]
      301 LOADB                            R10 0 +1
      302 LOADB                            R10 1
      303 GETTABLEKS                       R12 R8 K35 ["body"]
      305 ORK                              R11 R12 K3 [""]
      306 LENGTH                           R12 R11
      307 LOADK                            R14 K49 [50000]
      308 JUMPIFLT                         R14 R12 ; [+2]
      310 LOADB                            R13 0 +1
      311 LOADB                            R13 1
      312 JUMPIFNOT                        R13 ; [+15]
      313 LOADN                            R16 1
      314 LOADK                            R17 K49 [50000]
      315 FASTCALL3                        STRING_SUB R11 R16 R17
      317 MOVE                             R15 R11
      318 GETIMPORT                        R14 K51 [string.sub]
      320 CALL                             R14 3 1
      321 LOADK                            R15 K52 ["\n\n[Response truncated to %* of %* characters. Use paging parameters such as maxPageSize to request less data.]"]
      322 LOADK                            R17 K49 [50000]
      323 MOVE                             R18 R12
      324 NAMECALL                         R15 R15 K12 ["format"]
      326 CALL                             R15 3 1
      327 CONCAT                           R11 R14 R15
      328 NEWTABLE                         R14 0 1
      330 LOADK                            R15 K53 ["%* %* -> %* %*"]
      331 MOVE                             R17 R2
      332 MOVE                             R18 R3
      333 MOVE                             R19 R9
      334 GETTABLEKS                       R21 R8 K54 ["statusMessage"]
      336 ORK                              R20 R21 K3 [""]
      337 NAMECALL                         R15 R15 K12 ["format"]
      339 CALL                             R15 5 1
      340 SETLIST                          R14 R15 1 [1]
      342 GETUPVAL                         R15 11
      343 MOVE                             R16 R9
      344 GETTABLEKS                       R18 R8 K35 ["body"]
      346 ORK                              R17 R18 K3 [""]
      347 MOVE                             R18 R2
      348 GETTABLEKS                       R20 R5 K38 ["formFields"]
      350 JUMPIFNOTEQKNIL                  R20 ; [+2]
      352 LOADB                            R19 0 +1
      353 LOADB                            R19 1
      354 CALL                             R15 4 1
      355 JUMPIFNOT                        R15 ; [+7]
      356 FASTCALL2                        TABLE_INSERT R14 R15 ; [+5]
      358 MOVE                             R17 R14
      359 MOVE                             R18 R15
      360 GETIMPORT                        R16 K56 [table.insert]
      362 CALL                             R16 2 0
      363 JUMPIFEQKS                       R11 K3 [""] ; [+15]
      365 FASTCALL2K                       TABLE_INSERT R14 K3 ; [+5]
      367 MOVE                             R17 R14
      368 LOADK                            R18 K3 [""]
      369 GETIMPORT                        R16 K56 [table.insert]
      371 CALL                             R16 2 0
      372 FASTCALL2                        TABLE_INSERT R14 R11 ; [+5]
      374 MOVE                             R17 R14
      375 MOVE                             R18 R11
      376 GETIMPORT                        R16 K56 [table.insert]
      378 CALL                             R16 2 0
      379 GETUPVAL                         R16 12
      380 CALL                             R16 0 1
      381 GETIMPORT                        R18 K10 [table.concat]
      383 MOVE                             R19 R14
      384 LOADK                            R20 K57 ["\n"]
      385 CALL                             R18 2 -1
      386 NAMECALL                         R16 R16 K58 ["addText"]
      388 CALL                             R16 -1 1
      389 DUPTABLE                         R18 K61 [{"method", "url", "statusCode", "success", "truncated"}]
      390 SETTABLEKS                       R2 R18 K4 ["method"]
      392 SETTABLEKS                       R3 R18 K16 ["url"]
      394 SETTABLEKS                       R9 R18 K48 ["statusCode"]
      396 SETTABLEKS                       R10 R18 K59 ["success"]
      398 SETTABLEKS                       R13 R18 K60 ["truncated"]
      400 NAMECALL                         R16 R16 K62 ["setStructuredContent"]
      402 CALL                             R16 2 1
      403 NOT                              R18 R10
      404 NAMECALL                         R16 R16 K63 ["setError"]
      406 CALL                             R16 2 1
      407 NAMECALL                         R16 R16 K64 ["build"]
      409 CALL                             R16 1 -1
      410 RETURN                           R16 -1

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETTABLEKS                       R2 R0 K1 ["net"]
        4 GETTABLEKS                       R3 R0 K2 ["destroying"]
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          VAL R1
        8 NEWCLOSURE                       R5 P1
        9 CAPTURE                          VAL R1
       10 NEWCLOSURE                       R6 P2
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          VAL R1
       13 NEWCLOSURE                       R7 P3
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R1
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U2
       18 NEWCLOSURE                       R8 P4
       19 CAPTURE                          VAL R7
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          VAL R1
       22 CAPTURE                          UPVAL U4
       23 NEWCLOSURE                       R9 P5
       24 CAPTURE                          VAL R8
       25 CAPTURE                          VAL R1
       26 GETUPVAL                         R10 5
       27 GETTABLEKS                       R10 R10 K3 ["invoke"]
       29 MOVE                             R11 R2
       30 LOADK                            R12 K4 ["OpenCloudInvokeTool.invoke"]
       31 CALL                             R10 2 1
       32 GETUPVAL                         R11 6
       33 GETTABLEKS                       R11 R11 K5 ["new"]
       35 CALL                             R11 0 1
       36 NAMECALL                         R12 R2 K6 ["GetIdentity"]
       38 CALL                             R12 1 1
       39 GETUPVAL                         R13 7
       40 GETTABLEKS                       R13 R13 K7 ["Identity"]
       42 GETTABLEKS                       R13 R13 K8 ["Standalone"]
       44 JUMPIFEQ                         R12 R13 ; [+9]
       46 NEWCLOSURE                       R16 P6
       47 CAPTURE                          VAL R9
       48 NAMECALL                         R14 R10 K9 ["Connect"]
       50 CALL                             R14 2 -1
       51 NAMECALL                         R12 R11 K10 ["Add"]
       53 CALL                             R12 -1 0
       54 NEWCLOSURE                       R14 P7
       55 CAPTURE                          VAL R11
       56 NAMECALL                         R12 R3 K11 ["Once"]
       58 CALL                             R12 2 0
       59 DUPCLOSURE                       R12 K12 [PROTO_15]
       60 CAPTURE                          UPVAL U8
       61 NEWCLOSURE                       R13 P9
       62 CAPTURE                          UPVAL U9
       63 CAPTURE                          VAL R12
       64 CAPTURE                          VAL R5
       65 CAPTURE                          UPVAL U0
       66 CAPTURE                          UPVAL U10
       67 CAPTURE                          UPVAL U11
       68 CAPTURE                          UPVAL U12
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R10
       72 CAPTURE                          UPVAL U7
       73 CAPTURE                          UPVAL U13
       74 CAPTURE                          UPVAL U8
       75 GETUPVAL                         R14 0
       76 GETTABLEKS                       R14 R14 K13 ["FFlagAssistantOpenCloudInvokeFormFieldsAndBlocks"]
       78 DUPTABLE                         R15 K27 [{["APIS_URL"] = "https://apis.roblox.com", ["UPLOAD_EXTENSIONS"], ["MAX_FILES"], ["MAX_FILE_MB"], ["BODY_USAGE"] = "- body is a JSON-encoded string, sent with Content-Type: application/json.", ["REQUEST_BLOCK_ERROR"] = "", ["UNSUPPORTED_MEDIA_ERROR"] = "", ["FORM_FIELDS_EXAMPLE"] = "", ["UPLOAD_ACCESS"] = "- Files must be inside a directory the creator has approved in Assistant Settings -> MCP Permissions. If a file is rejected, ask the creator to approve its directory there."}]
       79 GETIMPORT                        R16 K30 [table.concat]
       81 GETUPVAL                         R17 14
       82 LOADK                            R18 K31 [", "]
       83 CALL                             R16 2 1
       84 SETTABLEKS                       R16 R15 K16 ["UPLOAD_EXTENSIONS"]
       86 LOADN                            R17 5
       87 FASTCALL1                        TOSTRING R17 ; [+2]
       88 GETIMPORT                        R16 K33 [tostring]
       90 CALL                             R16 1 1
       91 SETTABLEKS                       R16 R15 K17 ["MAX_FILES"]
       93 GETUPVAL                         R18 4
       94 IDIVK                            R17 R18 K34 [1048576]
       95 FASTCALL1                        TOSTRING R17 ; [+2]
       96 GETIMPORT                        R16 K33 [tostring]
       98 CALL                             R16 1 1
       99 SETTABLEKS                       R16 R15 K18 ["MAX_FILE_MB"]
      101 GETUPVAL                         R16 0
      102 GETTABLEKS                       R16 R16 K35 ["EngineFeatureVirtualFileSystemAgentGrants"]
      104 JUMPIFNOT                        R16 ; [+3]
      105 LOADK                            R16 K36 ["- Files must be shared with the Assistant under Local file access in Assistant Settings -> MCP Permissions, either themselves or through a directory that contains them. If a file is rejected, ask the creator to add it or its directory there."]
      106 SETTABLEKS                       R16 R15 K25 ["UPLOAD_ACCESS"]
      108 JUMPIFNOT                        R14 ; [+18]
      109 LOADK                            R16 K37 ["- body is a JSON-encoded string, sent with Content-Type: application/json by default.\n- bodyEncoding \"multipart\" sends body as multipart/form-data instead, for endpoints that only accept form data (such as developer product and game pass create or update). body must then be a JSON object whose keys become form fields; no files are needed."]
      110 SETTABLEKS                       R16 R15 K19 ["BODY_USAGE"]
      112 LOADK                            R16 K38 ["\n- The exception is a 403 whose body reports a blocked request (error code 9009 or \"WAF Blocked Request\"). That is a request-level block, not a permission problem, and granting scopes will not fix it."]
      113 SETTABLEKS                       R16 R15 K21 ["REQUEST_BLOCK_ERROR"]
      115 LOADK                            R16 K39 ["\n- A 415 response usually means the endpoint expects multipart/form-data. Retry with bodyEncoding \"multipart\"."]
      116 SETTABLEKS                       R16 R15 K23 ["UNSUPPORTED_MEDIA_ERROR"]
      118 LOADK                            R16 K40 ["\n- %*(method: \"POST\", endpoint: \"/game-passes/v1/universes/123/game-passes\", body: '{\"name\":\"VIP\",\"description\":\"VIP access\",\"isForSale\":\"true\",\"price\":\"100\"}', bodyEncoding: \"multipart\", scopes: [\"game-pass:write\"])"]
      119 GETUPVAL                         R18 15
      120 GETTABLEKS                       R18 R18 K41 ["OpenCloudInvoke"]
      122 NAMECALL                         R16 R16 K42 ["format"]
      124 CALL                             R16 2 1
      125 SETTABLEKS                       R16 R15 K24 ["FORM_FIELDS_EXAMPLE"]
      127 GETUPVAL                         R16 16
      128 GETTABLEKS                       R16 R16 K43 ["define"]
      130 CALL                             R16 0 1
      131 GETUPVAL                         R18 15
      132 GETTABLEKS                       R18 R18 K41 ["OpenCloudInvoke"]
      134 NAMECALL                         R16 R16 K44 ["setName"]
      136 CALL                             R16 2 1
      137 GETUPVAL                         R18 15
      138 GETTABLEKS                       R18 R18 K45 ["replaceTokens"]
      140 LOADK                            R19 K46 ["Sends an authenticated request to a Roblox Open Cloud API and returns the status code and response body.\n\nAuthentication is handled automatically: the request runs with the Assistant's permissions, using an access token limited to the Open Cloud scopes the creator has granted. Never pass API keys or auth headers yourself.\n\nUsage:\n- endpoint is the path under {APIS_URL}, starting with / and including any query string (for example /cloud/v2/universes/123/developer-products). Full URLs are not accepted.\n{BODY_USAGE}\n- scopes lists the Open Cloud scopes the endpoint needs, for example [\"universe:write\"]. Optional, but passing them produces a precise error if the creator has not granted one.\n- Read the endpoint's reference at https://create.roblox.com/docs/cloud with {ToolNames.HttpGet} to find its endpoint, method, body shape, and required scopes.\n\nErrors:\n- A denied or ungranted scope, or a 403 response, means the creator has not allowed that permission. Ask them to enable it in the Assistant MCP Permissions settings. Do not try to work around it.{REQUEST_BLOCK_ERROR}\n- A 401 response means the token was rejected. Retry once.{UNSUPPORTED_MEDIA_ERROR}\n\nExamples:\n- {ToolNames.OpenCloudInvoke}(method: \"GET\", endpoint: \"/cloud/v2/universes/123\", scopes: [\"universe:read\"])\n- {ToolNames.OpenCloudInvoke}(method: \"PATCH\", endpoint: \"/cloud/v2/universes/123?updateMask=voiceChatEnabled\", body: '{\"voiceChatEnabled\":true}', scopes: [\"universe:write\"]){FORM_FIELDS_EXAMPLE}\n\nFile uploads:\n- files uploads local asset files as a multipart/form-data request. Each entry is { name, path, contentType? }: name is the form field (the Assets API uses \"fileContent\"), path is an absolute path on the creator's machine, and contentType defaults from the file extension.\n- With files, body must be a JSON object whose keys become form fields. Object values are JSON-encoded, so pass the Assets API \"request\" field as an object.\n- Only asset files can be uploaded ({UPLOAD_EXTENSIONS}), up to {MAX_FILES} files of {MAX_FILE_MB} MB each.\n{UPLOAD_ACCESS}\n- Asset uploads return an operation. Poll GET /assets/v1/operations/{operationId} until done is true to get the asset ID.\n- Set creationContext.creator to the signed-in user's userId, or the groupId when the place is group-owned.\n- Upload images with assetType \"Image\"; a \"Decal\" upload's ID doesn't load in texture properties.\n- {ToolNames.OpenCloudInvoke}(method: \"POST\", endpoint: \"/assets/v1/assets\", body: '{\"request\":{\"assetType\":\"Model\",\"displayName\":\"Tree\",\"description\":\"A tree\",\"creationContext\":{\"creator\":{\"userId\":\"<creatorUserId>\"}}}}', files: [{ name: \"fileContent\", path: \"/Users/me/tree.fbx\" }], scopes: [\"asset:read\", \"asset:write\"])\n"]
      141 MOVE                             R20 R15
      142 CALL                             R18 2 -1
      143 NAMECALL                         R16 R16 K47 ["setDescription"]
      145 CALL                             R16 -1 1
      146 LOADK                            R18 K48 ["method"]
      147 DUPTABLE                         R19 K54 [{["type"] = "string", ["enum"], ["description"] = "HTTP method."}]
      148 GETUPVAL                         R20 9
      149 SETTABLEKS                       R20 R19 K51 ["enum"]
      151 NAMECALL                         R16 R16 K55 ["addArgument"]
      153 CALL                             R16 3 1
      154 LOADK                            R18 K56 ["endpoint"]
      155 DUPTABLE                         R19 K58 [{["type"] = "string", ["description"] = "Open Cloud path under https://apis.roblox.com, starting with / and including any query string."}]
      156 NAMECALL                         R16 R16 K55 ["addArgument"]
      158 CALL                             R16 3 1
      159 LOADK                            R18 K59 ["body"]
      160 DUPTABLE                         R19 K60 [{["type"] = "string", ["description"]}]
      161 JUMPIFNOT                        R14 ; [+2]
      162 LOADK                            R20 K61 ["JSON-encoded request body. Omit for GET and DELETE. With files or bodyEncoding \"multipart\", a JSON object of form fields."]
      163 JUMP                             ; [+1]
      164 LOADK                            R20 K62 ["JSON-encoded request body. Omit for GET and DELETE. With files, a JSON object of form fields."]
      165 SETTABLEKS                       R20 R19 K52 ["description"]
      167 NAMECALL                         R16 R16 K63 ["addOptionalArgument"]
      169 CALL                             R16 3 1
      170 JUMPIFNOT                        R14 ; [+8]
      171 LOADK                            R19 K64 ["bodyEncoding"]
      172 DUPTABLE                         R20 K66 [{["type"] = "string", ["enum"], ["description"] = "How body is sent. \"json\" (the default without files) sends application/json. \"multipart\" (the default with files) sends multipart/form-data, with or without files. Requires POST, PUT, or PATCH."}]
      173 GETUPVAL                         R21 10
      174 SETTABLEKS                       R21 R20 K51 ["enum"]
      176 NAMECALL                         R17 R16 K63 ["addOptionalArgument"]
      178 CALL                             R17 3 0
      179 LOADK                            R19 K67 ["scopes"]
      180 DUPTABLE                         R20 K71 [{["type"] = "array", ["items"], ["description"] = "Open Cloud scopes the endpoint requires, such as \"universe:read\" or \"game-pass:write\"."}]
      181 DUPTABLE                         R21 K72 [{["type"] = "string"}]
      182 SETTABLEKS                       R21 R20 K69 ["items"]
      184 NAMECALL                         R17 R16 K63 ["addOptionalArgument"]
      186 CALL                             R17 3 1
      187 LOADK                            R19 K73 ["files"]
      188 DUPTABLE                         R20 K75 [{["type"] = "array", ["items"], ["description"] = "Local files to upload as multipart/form-data. Requires POST, PUT, or PATCH."}]
      189 DUPTABLE                         R21 K79 [{["type"] = "object", ["properties"], ["required"]}]
      190 DUPTABLE                         R22 K83 [{"name", "path", "contentType"}]
      191 DUPTABLE                         R23 K85 [{["type"] = "string", ["description"] = "Form field name, such as \"fileContent\"."}]
      192 SETTABLEKS                       R23 R22 K80 ["name"]
      194 DUPTABLE                         R23 K87 [{["type"] = "string", ["description"] = "Absolute path to a local asset file."}]
      195 SETTABLEKS                       R23 R22 K81 ["path"]
      197 DUPTABLE                         R23 K89 [{["type"] = "string", ["description"] = "MIME type for the file part. Defaults from the file extension."}]
      198 SETTABLEKS                       R23 R22 K82 ["contentType"]
      200 SETTABLEKS                       R22 R21 K77 ["properties"]
      202 NEWTABLE                         R22 0 2
      204 LOADK                            R23 K80 ["name"]
      205 LOADK                            R24 K81 ["path"]
      206 SETLIST                          R22 R23 2 [1]
      208 SETTABLEKS                       R22 R21 K78 ["required"]
      210 SETTABLEKS                       R21 R20 K69 ["items"]
      212 NAMECALL                         R17 R17 K63 ["addOptionalArgument"]
      214 CALL                             R17 3 1
      215 LOADK                            R19 K90 ["Open Cloud Request"]
      216 NAMECALL                         R17 R17 K91 ["setTitle"]
      218 CALL                             R17 2 1
      219 DUPTABLE                         R19 K99 [{["title"] = "Open Cloud Request", ["readOnlyHint"] = False, ["destructiveHint"] = True, ["idempotentHint"] = False, ["openWorldHint"] = True}]
      220 NAMECALL                         R17 R17 K100 ["setAnnotations"]
      222 CALL                             R17 2 1
      223 MOVE                             R19 R13
      224 NAMECALL                         R17 R17 K101 ["setHandler"]
      226 CALL                             R17 2 1
      227 NAMECALL                         R17 R17 K102 ["build"]
      229 CALL                             R17 1 1
      230 DUPTABLE                         R18 K104 [{"definition"}]
      231 SETTABLEKS                       R17 R18 K103 ["definition"]
      233 RETURN                           R18 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Bin"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["DMNetworking"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ModelContextProtocol"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Util"]
       28 GETTABLEKS                       R6 R6 K11 ["AgentFileAccess"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Flags"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K6 [require]
       38 GETTABLEKS                       R8 R0 K10 ["Util"]
       40 GETTABLEKS                       R8 R8 K13 ["FormRequestBuilder"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K6 [require]
       45 GETTABLEKS                       R9 R0 K10 ["Util"]
       47 GETTABLEKS                       R9 R9 K14 ["LocalFilePath"]
       49 CALL                             R8 1 1
       50 GETIMPORT                        R9 K6 [require]
       52 GETTABLEKS                       R10 R0 K15 ["Tools"]
       54 GETTABLEKS                       R10 R10 K16 ["ToolTypes"]
       56 CALL                             R9 1 1
       57 GETIMPORT                        R10 K6 [require]
       59 GETTABLEKS                       R11 R0 K10 ["Util"]
       61 GETTABLEKS                       R11 R11 K17 ["UploadDirectories"]
       63 CALL                             R10 1 1
       64 GETTABLEKS                       R11 R3 K18 ["Remote"]
       66 GETTABLEKS                       R12 R4 K10 ["Util"]
       68 GETTABLEKS                       R12 R12 K19 ["ToolBuilder"]
       70 GETTABLEKS                       R13 R4 K10 ["Util"]
       72 GETTABLEKS                       R13 R13 K20 ["ToolResult"]
       74 GETTABLEKS                       R14 R9 K21 ["ToolNames"]
       76 GETIMPORT                        R15 K23 [game]
       78 LOADK                            R17 K24 ["AssistantAsepriteFormat"]
       79 LOADB                            R18 0
       80 NAMECALL                         R15 R15 K25 ["DefineFastFlag"]
       82 CALL                             R15 3 1
       83 NEWTABLE                         R16 0 5
       85 LOADK                            R17 K26 ["GET"]
       86 LOADK                            R18 K27 ["POST"]
       87 LOADK                            R19 K28 ["PUT"]
       88 LOADK                            R20 K29 ["PATCH"]
       89 LOADK                            R21 K30 ["DELETE"]
       90 SETLIST                          R16 R17 5 [1]
       92 NEWTABLE                         R17 0 3
       94 LOADK                            R18 K27 ["POST"]
       95 LOADK                            R19 K28 ["PUT"]
       96 LOADK                            R20 K29 ["PATCH"]
       97 SETLIST                          R17 R18 3 [1]
       99 NEWTABLE                         R18 0 2
      101 LOADK                            R19 K31 ["json"]
      102 LOADK                            R20 K32 ["multipart"]
      103 SETLIST                          R18 R19 2 [1]
      105 GETTABLEKS                       R19 R6 K33 ["FIntAssistantOpenCloudInvokeMaxFileSize"]
      107 DUPTABLE                         R20 K65 [{["bmp"] = "image/bmp", ["fbx"] = "model/fbx", ["flac"] = "audio/flac", ["glb"] = "model/gltf-binary", ["gltf"] = "model/gltf+json", ["jpeg"] = "image/jpeg", ["jpg"] = "image/jpeg", ["mov"] = "video/mov", ["mp3"] = "audio/mpeg", ["mp4"] = "video/mp4", ["ogg"] = "audio/ogg", ["png"] = "image/png", ["rbxm"] = "model/x-rbxm", ["rbxmx"] = "model/x-rbxmx", ["tga"] = "image/tga", ["wav"] = "audio/wav"}]
      108 JUMPIFNOT                        R15 ; [+6]
      109 LOADK                            R21 K66 ["application/octet-stream"]
      110 SETTABLEKS                       R21 R20 K67 ["ase"]
      112 LOADK                            R21 K66 ["application/octet-stream"]
      113 SETTABLEKS                       R21 R20 K68 ["aseprite"]
      115 NEWTABLE                         R21 0 0
      117 MOVE                             R22 R20
      118 LOADNIL                          R23
      119 LOADNIL                          R24
      120 FORGPREP                         R22
      121 FASTCALL2                        TABLE_INSERT R21 R25 ; [+5]
      123 MOVE                             R28 R21
      124 MOVE                             R29 R25
      125 GETIMPORT                        R27 K71 [table.insert]
      127 CALL                             R27 2 0
      128 FORGLOOP                         R22 1 ; [-8]
      130 GETIMPORT                        R22 K73 [table.sort]
      132 MOVE                             R23 R21
      133 CALL                             R22 1 0
      134 DUPCLOSURE                       R22 K74 [PROTO_0]
      135 DUPCLOSURE                       R23 K75 [PROTO_1]
      136 DUPCLOSURE                       R24 K76 [PROTO_2]
      137 DUPCLOSURE                       R25 K77 [PROTO_3]
      138 CAPTURE                          VAL R6
      139 CAPTURE                          VAL R17
      140 DUPCLOSURE                       R26 K78 [PROTO_4]
      141 CAPTURE                          VAL R8
      142 CAPTURE                          VAL R20
      143 CAPTURE                          VAL R21
      144 DUPCLOSURE                       R27 K79 [PROTO_17]
      145 CAPTURE                          VAL R6
      146 CAPTURE                          VAL R5
      147 CAPTURE                          VAL R10
      148 CAPTURE                          VAL R7
      149 CAPTURE                          VAL R19
      150 CAPTURE                          VAL R11
      151 CAPTURE                          VAL R2
      152 CAPTURE                          VAL R3
      153 CAPTURE                          VAL R13
      154 CAPTURE                          VAL R16
      155 CAPTURE                          VAL R18
      156 CAPTURE                          VAL R17
      157 CAPTURE                          VAL R26
      158 CAPTURE                          VAL R25
      159 CAPTURE                          VAL R21
      160 CAPTURE                          VAL R14
      161 CAPTURE                          VAL R12
      162 RETURN                           R27 1
