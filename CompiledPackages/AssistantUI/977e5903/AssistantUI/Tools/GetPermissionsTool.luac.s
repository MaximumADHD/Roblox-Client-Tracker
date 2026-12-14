PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["validateExperienceId"]
        3 GETTABLEKS                       R3 R0 K1 ["experience_id"]
        5 CALL                             R2 1 1
        6 JUMPIFNOT                        R2 ; [+7]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["errorResult"]
       10 LOADK                            R4 K3 ["INVALID_ARGUMENT"]
       11 MOVE                             R5 R2
       12 CALL                             R3 2 -1
       13 RETURN                           R3 -1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K4 ["getAssistantPermissionsBridge"]
       17 CALL                             R3 0 1
       18 JUMPIF                           R3 ; [+7]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K2 ["errorResult"]
       22 LOADK                            R5 K5 ["PERMISSIONS_UNAVAILABLE"]
       23 LOADK                            R6 K6 ["Assistant permissions aren't available in this Studio."]
       24 CALL                             R4 2 -1
       25 RETURN                           R4 -1
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K7 ["resolve"]
       29 GETUPVAL                         R5 1
       30 GETTABLEKS                       R6 R0 K1 ["experience_id"]
       32 CALL                             R4 2 2
       33 JUMPIF                           R4 ; [+9]
       34 GETUPVAL                         R6 0
       35 GETTABLEKS                       R6 R6 K2 ["errorResult"]
       37 GETTABLEKS                       R7 R5 K8 ["code"]
       39 GETTABLEKS                       R8 R5 K9 ["message"]
       41 CALL                             R6 2 -1
       42 RETURN                           R6 -1
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K10 ["readAsync"]
       46 MOVE                             R8 R3
       47 MOVE                             R9 R4
       48 FASTPCALL                        pcall 3 ; [+2]
       49 GETIMPORT                        R6 K12 [pcall]
       51 CALL                             R6 3 2
       52 JUMPIF                           R6 ; [+11]
       53 GETUPVAL                         R8 0
       54 GETTABLEKS                       R8 R8 K2 ["errorResult"]
       56 LOADK                            R9 K13 ["PERMISSIONS_READ_FAILED"]
       57 FASTCALL1                        TOSTRING R7 ; [+3]
       58 MOVE                             R11 R7
       59 GETIMPORT                        R10 K15 [tostring]
       61 CALL                             R10 1 1
       62 CALL                             R8 2 -1
       63 RETURN                           R8 -1
       64 GETUPVAL                         R9 0
       65 GETTABLEKS                       R9 R9 K16 ["getCategoryNamesAsync"]
       67 MOVE                             R10 R3
       68 FASTPCALL                        pcall 2 ; [+2]
       69 GETIMPORT                        R8 K12 [pcall]
       71 CALL                             R8 2 2
       72 JUMPIF                           R8 ; [+2]
       73 NEWTABLE                         R9 0 0
       75 NEWTABLE                         R10 0 0
       77 LOADB                            R11 0
       78 GETTABLEKS                       R12 R7 K17 ["permissions"]
       80 LOADNIL                          R13
       81 LOADNIL                          R14
       82 FORGPREP                         R12
       83 MOVE                             R18 R10
       84 GETUPVAL                         R19 0
       85 GETTABLEKS                       R19 R19 K18 ["encodePermission"]
       87 MOVE                             R20 R16
       88 MOVE                             R21 R9
       89 CALL                             R19 2 -1
       90 FASTCALL                         TABLE_INSERT ; [+2]
       91 GETIMPORT                        R17 K21 [table.insert]
       93 CALL                             R17 -1 0
       94 GETTABLEKS                       R17 R16 K22 ["key"]
       96 JUMPIFNOTEQKS                    R17 K23 ["script-capability:Network"] ; [+3]
       98 GETTABLEKS                       R11 R16 K24 ["allowed"]
      100 FORGLOOP                         R12 2 ; [-18]
      102 GETUPVAL                         R13 2
      103 GETTABLEKS                       R13 R13 K25 ["getAsync"]
      105 GETUPVAL                         R14 1
      106 FASTPCALL                        pcall 2 ; [+2]
      107 GETIMPORT                        R12 K12 [pcall]
      109 CALL                             R12 2 2
      110 DUPTABLE                         R14 K30 [{"requests_enabled", "elicitation_supported", "target", "upload_directories"}]
      111 GETUPVAL                         R15 0
      112 GETTABLEKS                       R15 R15 K31 ["areRequestsEnabledAsync"]
      114 GETUPVAL                         R16 1
      115 CALL                             R15 1 1
      116 SETTABLEKS                       R15 R14 K26 ["requests_enabled"]
      118 LOADB                            R15 0
      119 JUMPIFEQKNIL                     R1 ; [+7]
      121 GETTABLEKS                       R16 R1 K32 ["roblox_form_elicitation"]
      123 JUMPIFEQKB                       R16 TRUE ; [+2]
      125 LOADB                            R15 0 +1
      126 LOADB                            R15 1
      127 SETTABLEKS                       R15 R14 K27 ["elicitation_supported"]
      129 GETTABLEKS                       R15 R4 K33 ["kind"]
      131 SETTABLEKS                       R15 R14 K28 ["target"]
      133 JUMPIFNOT                        R12 ; [+2]
      134 MOVE                             R15 R13
      135 JUMP                             ; [+2]
      136 NEWTABLE                         R15 0 0
      138 SETTABLEKS                       R15 R14 K29 ["upload_directories"]
      140 GETTABLEKS                       R15 R4 K33 ["kind"]
      142 JUMPIFNOTEQKS                    R15 K34 ["default"] ; [+15]
      144 DUPTABLE                         R15 K39 [{["applies_to"] = "Experiences you own directly that have no permissions of their own", ["preset"], ["permissions"], ["http_domains"]}]
      145 GETTABLEKS                       R16 R7 K37 ["preset"]
      147 SETTABLEKS                       R16 R15 K37 ["preset"]
      149 SETTABLEKS                       R10 R15 K17 ["permissions"]
      151 GETTABLEKS                       R16 R7 K40 ["httpDomains"]
      153 SETTABLEKS                       R16 R15 K38 ["http_domains"]
      155 SETTABLEKS                       R15 R14 K34 ["default"]
      157 JUMP                             ; [+39]
      158 DUPTABLE                         R15 K45 [{"experience_id", "name", "is_open", "has_own_permissions", "preset", "permissions", "http_domains", "network"}]
      159 GETTABLEKS                       R16 R4 K46 ["universeId"]
      161 SETTABLEKS                       R16 R15 K1 ["experience_id"]
      163 GETUPVAL                         R16 0
      164 GETTABLEKS                       R16 R16 K47 ["getExperienceNameAsync"]
      166 GETUPVAL                         R17 1
      167 MOVE                             R18 R4
      168 CALL                             R16 2 1
      169 SETTABLEKS                       R16 R15 K41 ["name"]
      171 GETTABLEKS                       R17 R4 K33 ["kind"]
      173 JUMPIFEQKS                       R17 K48 ["place"] ; [+2]
      175 LOADB                            R16 0 +1
      176 LOADB                            R16 1
      177 SETTABLEKS                       R16 R15 K42 ["is_open"]
      179 GETTABLEKS                       R16 R7 K49 ["hasOwnPermissions"]
      181 SETTABLEKS                       R16 R15 K43 ["has_own_permissions"]
      183 GETTABLEKS                       R16 R7 K37 ["preset"]
      185 SETTABLEKS                       R16 R15 K37 ["preset"]
      187 SETTABLEKS                       R10 R15 K17 ["permissions"]
      189 GETTABLEKS                       R16 R7 K40 ["httpDomains"]
      191 SETTABLEKS                       R16 R15 K38 ["http_domains"]
      193 SETTABLEKS                       R11 R15 K44 ["network"]
      195 SETTABLEKS                       R15 R14 K50 ["experience"]
      197 GETUPVAL                         R15 3
      198 CALL                             R15 0 1
      199 GETUPVAL                         R17 4
      200 MOVE                             R19 R14
      201 NAMECALL                         R17 R17 K51 ["JSONEncode"]
      203 CALL                             R17 2 -1
      204 NAMECALL                         R15 R15 K52 ["addText"]
      206 CALL                             R15 -1 1
      207 NAMECALL                         R15 R15 K53 ["build"]
      209 CALL                             R15 1 -1
      210 RETURN                           R15 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 GETUPVAL                         R3 4
        9 GETTABLEKS                       R3 R3 K1 ["define"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R5 5
       13 GETTABLEKS                       R5 R5 K2 ["GetPermissions"]
       15 NAMECALL                         R3 R3 K3 ["setName"]
       17 CALL                             R3 2 1
       18 LOADK                            R5 K4 ["Lists every Assistant permission for one experience: which Open Cloud scopes and script capabilities are allowed, the allowed HTTP domains, whether scripts can use the network, and the approved upload directories. With a place open it reports that experience; pass experience_id for another one. With no place open and no experience_id, it reports the default permissions that experiences you own directly follow until they have their own. To change permissions or http_domains, call %* with the entries' keys; requests_enabled and elicitation_supported say whether that can work here."]
       19 GETUPVAL                         R7 5
       20 GETTABLEKS                       R7 R7 K5 ["RequestPermissionChange"]
       22 NAMECALL                         R5 R5 K6 ["format"]
       24 CALL                             R5 2 1
       25 NAMECALL                         R3 R3 K7 ["setDescription"]
       27 CALL                             R3 2 1
       28 LOADK                            R5 K8 ["Get Permissions"]
       29 NAMECALL                         R3 R3 K9 ["setTitle"]
       31 CALL                             R3 2 1
       32 LOADK                            R5 K10 ["experience_id"]
       33 DUPTABLE                         R6 K15 [{["type"] = "integer", ["description"] = "Universe id. Defaults to the open experience. With no place open and none given, returns the default permissions for your own experiences."}]
       34 NAMECALL                         R3 R3 K16 ["addOptionalArgument"]
       36 CALL                             R3 3 1
       37 DUPTABLE                         R5 K24 [{["title"] = "Get Permissions", ["readOnlyHint"] = True, ["destructiveHint"] = False, ["idempotentHint"] = True, ["openWorldHint"] = True}]
       38 NAMECALL                         R3 R3 K25 ["setAnnotations"]
       40 CALL                             R3 2 1
       41 MOVE                             R5 R2
       42 NAMECALL                         R3 R3 K26 ["setHandler"]
       44 CALL                             R3 2 1
       45 NAMECALL                         R3 R3 K27 ["build"]
       47 CALL                             R3 1 1
       48 DUPTABLE                         R4 K29 [{"definition"}]
       49 SETTABLEKS                       R3 R4 K28 ["definition"]
       51 RETURN                           R4 1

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
       17 GETTABLEKS                       R3 R3 K11 ["ModelContextProtocol"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Tools"]
       24 GETTABLEKS                       R4 R4 K13 ["PermissionTargets"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K12 ["Tools"]
       31 GETTABLEKS                       R5 R5 K14 ["ToolTypes"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R0 K15 ["Util"]
       38 GETTABLEKS                       R6 R6 K16 ["UploadDirectories"]
       40 CALL                             R5 1 1
       41 GETTABLEKS                       R6 R2 K15 ["Util"]
       43 GETTABLEKS                       R6 R6 K17 ["ToolBuilder"]
       45 GETTABLEKS                       R7 R2 K15 ["Util"]
       47 GETTABLEKS                       R7 R7 K18 ["ToolResult"]
       49 GETTABLEKS                       R8 R4 K19 ["ToolNames"]
       51 DUPCLOSURE                       R9 K20 [PROTO_1]
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R7
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R6
       57 CAPTURE                          VAL R8
       58 RETURN                           R9 1
