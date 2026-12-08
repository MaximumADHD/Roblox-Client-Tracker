PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Localization"]
        2 GETTABLEKS                       R3 R0 K1 ["OwnerIsNotAgeVerified"]
        4 JUMPIFEQKB                       R3 TRUE ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 GETTABLEKS                       R3 R0 K2 ["LoadError"]
       10 JUMPIFNOT                        R3 ; [+63]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["createElement"]
       14 GETUPVAL                         R4 1
       15 DUPTABLE                         R5 K7 [{["LayoutOrder"], ["tag"] = "col size-full-0 auto-y padding-x-xlarge padding-top-small"}]
       16 GETTABLEKS                       R6 R0 K4 ["LayoutOrder"]
       18 SETTABLEKS                       R6 R5 K4 ["LayoutOrder"]
       20 DUPTABLE                         R6 K9 [{"LoadErrorPanel"}]
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K3 ["createElement"]
       24 GETUPVAL                         R8 1
       25 DUPTABLE                         R9 K12 [{["Size"], ["tag"] = "col align-x-center align-y-center gap-medium padding-x-large"}]
       26 GETIMPORT                        R10 K15 [UDim2.new]
       28 LOADN                            R11 1
       29 LOADN                            R12 0
       30 LOADN                            R13 0
       31 LOADN                            R14 260
       32 CALL                             R10 4 1
       33 SETTABLEKS                       R10 R9 K10 ["Size"]
       35 DUPTABLE                         R10 K18 [{"ErrorIcon", "ErrorText"}]
       36 GETUPVAL                         R11 0
       37 GETTABLEKS                       R11 R11 K3 ["createElement"]
       39 GETUPVAL                         R12 2
       40 DUPTABLE                         R13 K22 [{["LayoutOrder"] = 1, ["name"], ["size"]}]
       41 GETUPVAL                         R14 3
       42 GETTABLEKS                       R14 R14 K23 ["TriangleExclamation"]
       44 SETTABLEKS                       R14 R13 K20 ["name"]
       46 GETUPVAL                         R14 4
       47 GETTABLEKS                       R14 R14 K24 ["XXLarge"]
       49 SETTABLEKS                       R14 R13 K21 ["size"]
       51 CALL                             R11 2 1
       52 SETTABLEKS                       R11 R10 K16 ["ErrorIcon"]
       54 GETUPVAL                         R11 0
       55 GETTABLEKS                       R11 R11 K3 ["createElement"]
       57 GETUPVAL                         R12 5
       58 DUPTABLE                         R13 K28 [{["LayoutOrder"] = 2, ["tag"] = "auto-xy text-body-medium text-align-x-center", ["Text"]}]
       59 LOADK                            R16 K29 ["FailureMessage"]
       60 LOADK                            R17 K30 ["LoadFailure"]
       61 NAMECALL                         R14 R1 K31 ["getText"]
       63 CALL                             R14 3 1
       64 SETTABLEKS                       R14 R13 K27 ["Text"]
       66 CALL                             R11 2 1
       67 SETTABLEKS                       R11 R10 K17 ["ErrorText"]
       69 CALL                             R7 3 1
       70 SETTABLEKS                       R7 R6 K8 ["LoadErrorPanel"]
       72 CALL                             R3 3 -1
       73 RETURN                           R3 -1
       74 LOADN                            R3 0
       75 NEWTABLE                         R4 0 0
       77 GETTABLEKS                       R5 R0 K32 ["PendingMembers"]
       79 LOADNIL                          R6
       80 LOADNIL                          R7
       81 FORGPREP                         R5
       82 ADDK                             R3 R3 K19 [1]
       83 LOADB                            R10 1
       84 SETTABLE                         R10 R4 R8
       85 FORGLOOP                         R5 1 ; [-4]
       87 MOVE                             R5 R3
       88 GETTABLEKS                       R6 R0 K33 ["SearchSelection"]
       90 LOADNIL                          R7
       91 LOADNIL                          R8
       92 FORGPREP                         R6
       93 ADDK                             R5 R5 K19 [1]
       94 FORGLOOP                         R6 1 ; [-2]
       96 LOADNIL                          R6
       97 GETTABLEKS                       R7 R0 K34 ["Screen"]
       99 GETUPVAL                         R8 6
      100 GETTABLEKS                       R8 R8 K35 ["RolePicker"]
      102 JUMPIFNOTEQ                      R7 R8 ; [+31]
      104 GETUPVAL                         R7 0
      105 GETTABLEKS                       R7 R7 K3 ["createElement"]
      107 GETUPVAL                         R8 7
      108 DUPTABLE                         R9 K41 [{"Localization", "AllRoles", "PendingRoleId", "PickedRoleId", "OnPickRole", "OnBack"}]
      109 SETTABLEKS                       R1 R9 K0 ["Localization"]
      111 GETTABLEKS                       R10 R0 K36 ["AllRoles"]
      113 SETTABLEKS                       R10 R9 K36 ["AllRoles"]
      115 GETTABLEKS                       R10 R0 K37 ["PendingRoleId"]
      117 SETTABLEKS                       R10 R9 K37 ["PendingRoleId"]
      119 GETTABLEKS                       R10 R0 K38 ["PickedRoleId"]
      121 SETTABLEKS                       R10 R9 K38 ["PickedRoleId"]
      123 GETTABLEKS                       R10 R0 K42 ["PickRole"]
      125 SETTABLEKS                       R10 R9 K39 ["OnPickRole"]
      127 GETTABLEKS                       R10 R0 K43 ["CloseScreen"]
      129 SETTABLEKS                       R10 R9 K40 ["OnBack"]
      131 CALL                             R7 2 1
      132 MOVE                             R6 R7
      133 JUMP                             ; [+214]
      134 GETTABLEKS                       R7 R0 K34 ["Screen"]
      136 GETUPVAL                         R8 6
      137 GETTABLEKS                       R8 R8 K44 ["AddFriends"]
      139 JUMPIFNOTEQ                      R7 R8 ; [+75]
      141 GETUPVAL                         R7 0
      142 GETTABLEKS                       R7 R7 K3 ["createElement"]
      144 GETUPVAL                         R8 8
      145 DUPTABLE                         R9 K60 [{"Localization", "GroupId", "PendingRoleName", "PendingMemberCount", "PendingMemberIds", "GroupMembers", "GroupMembersExhausted", "GroupMembersLoading", "SearchResults", "SearchResultsExhausted", "SearchResultsLoading", "SearchSelection", "MemberEligibility", "OnLoadMore", "OnSearch", "OnLoadMoreSearchResults", "OnToggleSelection", "OnBack"}]
      146 SETTABLEKS                       R1 R9 K0 ["Localization"]
      148 GETTABLEKS                       R10 R0 K45 ["GroupId"]
      150 SETTABLEKS                       R10 R9 K45 ["GroupId"]
      152 GETTABLEKS                       R10 R0 K46 ["PendingRoleName"]
      154 SETTABLEKS                       R10 R9 K46 ["PendingRoleName"]
      156 SETTABLEKS                       R5 R9 K47 ["PendingMemberCount"]
      158 SETTABLEKS                       R4 R9 K48 ["PendingMemberIds"]
      160 GETTABLEKS                       R10 R0 K49 ["GroupMembers"]
      162 SETTABLEKS                       R10 R9 K49 ["GroupMembers"]
      164 GETTABLEKS                       R10 R0 K50 ["GroupMembersExhausted"]
      166 SETTABLEKS                       R10 R9 K50 ["GroupMembersExhausted"]
      168 GETTABLEKS                       R10 R0 K51 ["GroupMembersLoading"]
      170 SETTABLEKS                       R10 R9 K51 ["GroupMembersLoading"]
      172 GETTABLEKS                       R10 R0 K52 ["SearchResults"]
      174 SETTABLEKS                       R10 R9 K52 ["SearchResults"]
      176 GETTABLEKS                       R10 R0 K53 ["SearchResultsExhausted"]
      178 SETTABLEKS                       R10 R9 K53 ["SearchResultsExhausted"]
      180 GETTABLEKS                       R10 R0 K54 ["SearchResultsLoading"]
      182 SETTABLEKS                       R10 R9 K54 ["SearchResultsLoading"]
      184 GETTABLEKS                       R10 R0 K33 ["SearchSelection"]
      186 SETTABLEKS                       R10 R9 K33 ["SearchSelection"]
      188 GETTABLEKS                       R10 R0 K55 ["MemberEligibility"]
      190 SETTABLEKS                       R10 R9 K55 ["MemberEligibility"]
      192 GETTABLEKS                       R10 R0 K61 ["LoadMoreMembers"]
      194 SETTABLEKS                       R10 R9 K56 ["OnLoadMore"]
      196 GETTABLEKS                       R10 R0 K62 ["SearchMembers"]
      198 SETTABLEKS                       R10 R9 K57 ["OnSearch"]
      200 GETTABLEKS                       R10 R0 K63 ["LoadMoreSearchResults"]
      202 SETTABLEKS                       R10 R9 K58 ["OnLoadMoreSearchResults"]
      204 GETTABLEKS                       R10 R0 K64 ["ToggleSelection"]
      206 SETTABLEKS                       R10 R9 K59 ["OnToggleSelection"]
      208 GETTABLEKS                       R10 R0 K43 ["CloseScreen"]
      210 SETTABLEKS                       R10 R9 K40 ["OnBack"]
      212 CALL                             R7 2 1
      213 MOVE                             R6 R7
      214 JUMP                             ; [+133]
      215 GETTABLEKS                       R7 R0 K65 ["Mode"]
      217 GETUPVAL                         R8 9
      218 GETTABLEKS                       R8 R8 K66 ["Unset"]
      220 JUMPIFNOTEQ                      R7 R8 ; [+71]
      222 GETUPVAL                         R7 0
      223 GETTABLEKS                       R7 R7 K3 ["createElement"]
      225 GETUPVAL                         R8 10
      226 DUPTABLE                         R9 K69 [{"Localization", "GroupId", "PendingMemberCount", "GroupMembers", "GroupMembersExhausted", "GroupMembersLoading", "SearchResults", "SearchResultsExhausted", "SearchResultsLoading", "SearchSelection", "MemberEligibility", "OnLoadMore", "OnSearch", "OnLoadMoreSearchResults", "OnToggleSelection", "OnOpenRolePicker", "IsAddDisabled"}]
      227 SETTABLEKS                       R1 R9 K0 ["Localization"]
      229 GETTABLEKS                       R10 R0 K45 ["GroupId"]
      231 SETTABLEKS                       R10 R9 K45 ["GroupId"]
      233 SETTABLEKS                       R5 R9 K47 ["PendingMemberCount"]
      235 GETTABLEKS                       R10 R0 K49 ["GroupMembers"]
      237 SETTABLEKS                       R10 R9 K49 ["GroupMembers"]
      239 GETTABLEKS                       R10 R0 K50 ["GroupMembersExhausted"]
      241 SETTABLEKS                       R10 R9 K50 ["GroupMembersExhausted"]
      243 GETTABLEKS                       R10 R0 K51 ["GroupMembersLoading"]
      245 SETTABLEKS                       R10 R9 K51 ["GroupMembersLoading"]
      247 GETTABLEKS                       R10 R0 K52 ["SearchResults"]
      249 SETTABLEKS                       R10 R9 K52 ["SearchResults"]
      251 GETTABLEKS                       R10 R0 K53 ["SearchResultsExhausted"]
      253 SETTABLEKS                       R10 R9 K53 ["SearchResultsExhausted"]
      255 GETTABLEKS                       R10 R0 K54 ["SearchResultsLoading"]
      257 SETTABLEKS                       R10 R9 K54 ["SearchResultsLoading"]
      259 GETTABLEKS                       R10 R0 K33 ["SearchSelection"]
      261 SETTABLEKS                       R10 R9 K33 ["SearchSelection"]
      263 GETTABLEKS                       R10 R0 K55 ["MemberEligibility"]
      265 SETTABLEKS                       R10 R9 K55 ["MemberEligibility"]
      267 GETTABLEKS                       R10 R0 K61 ["LoadMoreMembers"]
      269 SETTABLEKS                       R10 R9 K56 ["OnLoadMore"]
      271 GETTABLEKS                       R10 R0 K62 ["SearchMembers"]
      273 SETTABLEKS                       R10 R9 K57 ["OnSearch"]
      275 GETTABLEKS                       R10 R0 K63 ["LoadMoreSearchResults"]
      277 SETTABLEKS                       R10 R9 K58 ["OnLoadMoreSearchResults"]
      279 GETTABLEKS                       R10 R0 K64 ["ToggleSelection"]
      281 SETTABLEKS                       R10 R9 K59 ["OnToggleSelection"]
      283 GETTABLEKS                       R10 R0 K70 ["OpenRolePicker"]
      285 SETTABLEKS                       R10 R9 K67 ["OnOpenRolePicker"]
      287 SETTABLEKS                       R2 R9 K68 ["IsAddDisabled"]
      289 CALL                             R7 2 1
      290 MOVE                             R6 R7
      291 JUMP                             ; [+56]
      292 GETUPVAL                         R7 0
      293 GETTABLEKS                       R7 R7 K3 ["createElement"]
      295 GETUPVAL                         R8 11
      296 DUPTABLE                         R9 K76 [{"Localization", "GroupId", "PendingRoleName", "PendingRoleIsPrivate", "PendingRoleColor", "PendingMembers", "MemberEligibility", "SaveError", "OnRemoveMember", "OnOpenRolePicker", "OnOpenAddFriends", "IsAddDisabled"}]
      297 SETTABLEKS                       R1 R9 K0 ["Localization"]
      299 GETTABLEKS                       R10 R0 K45 ["GroupId"]
      301 SETTABLEKS                       R10 R9 K45 ["GroupId"]
      303 GETTABLEKS                       R10 R0 K46 ["PendingRoleName"]
      305 SETTABLEKS                       R10 R9 K46 ["PendingRoleName"]
      307 GETTABLEKS                       R10 R0 K71 ["PendingRoleIsPrivate"]
      309 SETTABLEKS                       R10 R9 K71 ["PendingRoleIsPrivate"]
      311 GETTABLEKS                       R10 R0 K72 ["PendingRoleColor"]
      313 SETTABLEKS                       R10 R9 K72 ["PendingRoleColor"]
      315 GETTABLEKS                       R10 R0 K32 ["PendingMembers"]
      317 SETTABLEKS                       R10 R9 K32 ["PendingMembers"]
      319 GETTABLEKS                       R10 R0 K55 ["MemberEligibility"]
      321 SETTABLEKS                       R10 R9 K55 ["MemberEligibility"]
      323 GETTABLEKS                       R10 R0 K73 ["SaveError"]
      325 SETTABLEKS                       R10 R9 K73 ["SaveError"]
      327 GETTABLEKS                       R10 R0 K77 ["RemoveMember"]
      329 SETTABLEKS                       R10 R9 K74 ["OnRemoveMember"]
      331 GETTABLEKS                       R11 R0 K78 ["IsGroupOwner"]
      333 JUMPIFNOT                        R11 ; [+3]
      334 GETTABLEKS                       R10 R0 K70 ["OpenRolePicker"]
      336 JUMP                             ; [+1]
      337 LOADNIL                          R10
      338 SETTABLEKS                       R10 R9 K67 ["OnOpenRolePicker"]
      340 GETTABLEKS                       R10 R0 K79 ["OpenAddFriends"]
      342 SETTABLEKS                       R10 R9 K75 ["OnOpenAddFriends"]
      344 SETTABLEKS                       R2 R9 K68 ["IsAddDisabled"]
      346 CALL                             R7 2 1
      347 MOVE                             R6 R7
      348 GETUPVAL                         R7 0
      349 GETTABLEKS                       R7 R7 K3 ["createElement"]
      351 GETUPVAL                         R8 1
      352 DUPTABLE                         R9 K7 [{["LayoutOrder"], ["tag"] = "col size-full-0 auto-y padding-x-xlarge padding-top-small"}]
      353 GETTABLEKS                       R10 R0 K4 ["LayoutOrder"]
      355 SETTABLEKS                       R10 R9 K4 ["LayoutOrder"]
      357 DUPTABLE                         R10 K80 [{"Screen"}]
      358 GETUPVAL                         R11 0
      359 GETTABLEKS                       R11 R11 K3 ["createElement"]
      361 GETUPVAL                         R12 1
      362 DUPTABLE                         R13 K82 [{["LayoutOrder"] = 1, ["tag"] = "size-full-0 auto-y"}]
      363 NEWTABLE                         R14 0 1
      365 MOVE                             R15 R6
      366 SETLIST                          R14 R15 1 [1]
      368 CALL                             R11 3 1
      369 SETTABLEKS                       R11 R10 K34 ["Screen"]
      371 CALL                             R7 3 -1
      372 RETURN                           R7 -1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["EarlyTesters"]
        2 DUPTABLE                         R3 K23 [{"GroupId", "Mode", "Screen", "PendingRoleId", "PendingRoleName", "PendingRoleIsPrivate", "PendingRoleColor", "PendingMembers", "AllRoles", "GroupMembers", "GroupMembersExhausted", "GroupMembersLoading", "SearchResults", "SearchResultsExhausted", "SearchResultsLoading", "SearchSelection", "MemberEligibility", "PickedRoleId", "SaveError", "LoadError", "OwnerIsNotAgeVerified", "IsGroupOwner"}]
        3 GETTABLEKS                       R4 R0 K24 ["GameOwnerMetadata"]
        5 GETTABLEKS                       R4 R4 K25 ["creatorId"]
        7 SETTABLEKS                       R4 R3 K1 ["GroupId"]
        9 GETTABLEKS                       R4 R2 K2 ["Mode"]
       11 SETTABLEKS                       R4 R3 K2 ["Mode"]
       13 GETTABLEKS                       R4 R2 K3 ["Screen"]
       15 SETTABLEKS                       R4 R3 K3 ["Screen"]
       17 GETTABLEKS                       R4 R2 K4 ["PendingRoleId"]
       19 SETTABLEKS                       R4 R3 K4 ["PendingRoleId"]
       21 GETTABLEKS                       R4 R2 K5 ["PendingRoleName"]
       23 SETTABLEKS                       R4 R3 K5 ["PendingRoleName"]
       25 GETTABLEKS                       R4 R2 K6 ["PendingRoleIsPrivate"]
       27 SETTABLEKS                       R4 R3 K6 ["PendingRoleIsPrivate"]
       29 GETTABLEKS                       R4 R2 K7 ["PendingRoleColor"]
       31 SETTABLEKS                       R4 R3 K7 ["PendingRoleColor"]
       33 GETTABLEKS                       R4 R2 K8 ["PendingMembers"]
       35 SETTABLEKS                       R4 R3 K8 ["PendingMembers"]
       37 GETUPVAL                         R4 0
       38 MOVE                             R5 R0
       39 CALL                             R4 1 1
       40 SETTABLEKS                       R4 R3 K9 ["AllRoles"]
       42 GETTABLEKS                       R4 R2 K10 ["GroupMembers"]
       44 SETTABLEKS                       R4 R3 K10 ["GroupMembers"]
       46 GETTABLEKS                       R4 R2 K11 ["GroupMembersExhausted"]
       48 SETTABLEKS                       R4 R3 K11 ["GroupMembersExhausted"]
       50 GETTABLEKS                       R4 R2 K12 ["GroupMembersLoading"]
       52 SETTABLEKS                       R4 R3 K12 ["GroupMembersLoading"]
       54 GETTABLEKS                       R4 R2 K13 ["SearchResults"]
       56 SETTABLEKS                       R4 R3 K13 ["SearchResults"]
       58 GETTABLEKS                       R4 R2 K14 ["SearchResultsExhausted"]
       60 SETTABLEKS                       R4 R3 K14 ["SearchResultsExhausted"]
       62 GETTABLEKS                       R4 R2 K15 ["SearchResultsLoading"]
       64 SETTABLEKS                       R4 R3 K15 ["SearchResultsLoading"]
       66 GETTABLEKS                       R4 R2 K16 ["SearchSelection"]
       68 SETTABLEKS                       R4 R3 K16 ["SearchSelection"]
       70 GETTABLEKS                       R4 R2 K17 ["MemberEligibility"]
       72 SETTABLEKS                       R4 R3 K17 ["MemberEligibility"]
       74 GETTABLEKS                       R4 R2 K18 ["PickedRoleId"]
       76 SETTABLEKS                       R4 R3 K18 ["PickedRoleId"]
       78 GETTABLEKS                       R4 R2 K19 ["SaveError"]
       80 SETTABLEKS                       R4 R3 K19 ["SaveError"]
       82 GETTABLEKS                       R4 R2 K20 ["LoadError"]
       84 SETTABLEKS                       R4 R3 K20 ["LoadError"]
       86 GETUPVAL                         R4 1
       87 MOVE                             R5 R0
       88 CALL                             R4 1 1
       89 SETTABLEKS                       R4 R3 K21 ["OwnerIsNotAgeVerified"]
       91 GETUPVAL                         R4 2
       92 MOVE                             R5 R0
       93 CALL                             R4 1 1
       94 SETTABLEKS                       R4 R3 K22 ["IsGroupOwner"]
       96 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_11:
        0 DUPTABLE                         R1 K9 [{"OpenRolePicker", "PickRole", "OpenAddFriends", "CloseScreen", "LoadMoreMembers", "SearchMembers", "LoadMoreSearchResults", "ToggleSelection", "RemoveMember"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["OpenRolePicker"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["PickRole"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["OpenAddFriends"]
       16 NEWCLOSURE                       R2 P3
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U3
       19 SETTABLEKS                       R2 R1 K3 ["CloseScreen"]
       21 NEWCLOSURE                       R2 P4
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U4
       24 SETTABLEKS                       R2 R1 K4 ["LoadMoreMembers"]
       26 NEWCLOSURE                       R2 P5
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U5
       29 SETTABLEKS                       R2 R1 K5 ["SearchMembers"]
       31 NEWCLOSURE                       R2 P6
       32 CAPTURE                          VAL R0
       33 CAPTURE                          UPVAL U6
       34 SETTABLEKS                       R2 R1 K6 ["LoadMoreSearchResults"]
       36 NEWCLOSURE                       R2 P7
       37 CAPTURE                          VAL R0
       38 CAPTURE                          UPVAL U7
       39 SETTABLEKS                       R2 R1 K7 ["ToggleSelection"]
       41 NEWCLOSURE                       R2 P8
       42 CAPTURE                          VAL R0
       43 CAPTURE                          UPVAL U8
       44 SETTABLEKS                       R2 R1 K8 ["RemoveMember"]
       46 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["React"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["Foundation"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R3 K9 ["View"]
       34 GETTABLEKS                       R5 R3 K10 ["Icon"]
       36 GETTABLEKS                       R6 R3 K11 ["Text"]
       38 GETTABLEKS                       R7 R3 K12 ["Enums"]
       40 GETTABLEKS                       R7 R7 K13 ["IconName"]
       42 GETTABLEKS                       R8 R3 K12 ["Enums"]
       44 GETTABLEKS                       R8 R8 K14 ["IconSize"]
       46 GETIMPORT                        R9 K4 [require]
       48 GETTABLEKS                       R10 R0 K15 ["Src"]
       50 GETTABLEKS                       R10 R10 K16 ["Util"]
       52 GETTABLEKS                       R10 R10 K17 ["EarlyTesterMode"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K4 [require]
       57 GETTABLEKS                       R11 R0 K15 ["Src"]
       59 GETTABLEKS                       R11 R11 K16 ["Util"]
       61 GETTABLEKS                       R11 R11 K18 ["EarlyTesterScreen"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K4 [require]
       66 GETTABLEKS                       R12 R0 K15 ["Src"]
       68 GETTABLEKS                       R12 R12 K19 ["Components"]
       70 GETTABLEKS                       R12 R12 K20 ["EarlyTesters"]
       72 GETTABLEKS                       R12 R12 K21 ["ChooseMembersScreen"]
       74 CALL                             R11 1 1
       75 GETIMPORT                        R12 K4 [require]
       77 GETTABLEKS                       R13 R0 K15 ["Src"]
       79 GETTABLEKS                       R13 R13 K19 ["Components"]
       81 GETTABLEKS                       R13 R13 K20 ["EarlyTesters"]
       83 GETTABLEKS                       R13 R13 K22 ["ManagingScreen"]
       85 CALL                             R12 1 1
       86 GETIMPORT                        R13 K4 [require]
       88 GETTABLEKS                       R14 R0 K15 ["Src"]
       90 GETTABLEKS                       R14 R14 K19 ["Components"]
       92 GETTABLEKS                       R14 R14 K20 ["EarlyTesters"]
       94 GETTABLEKS                       R14 R14 K23 ["RolePickerScreen"]
       96 CALL                             R13 1 1
       97 GETIMPORT                        R14 K4 [require]
       99 GETTABLEKS                       R15 R0 K15 ["Src"]
      101 GETTABLEKS                       R15 R15 K19 ["Components"]
      103 GETTABLEKS                       R15 R15 K20 ["EarlyTesters"]
      105 GETTABLEKS                       R15 R15 K24 ["AddFriendsScreen"]
      107 CALL                             R14 1 1
      108 GETIMPORT                        R15 K4 [require]
      110 GETTABLEKS                       R16 R0 K15 ["Src"]
      112 GETTABLEKS                       R16 R16 K25 ["Thunks"]
      114 GETTABLEKS                       R16 R16 K26 ["OpenEarlyTesterRolePicker"]
      116 CALL                             R15 1 1
      117 GETIMPORT                        R16 K4 [require]
      119 GETTABLEKS                       R17 R0 K15 ["Src"]
      121 GETTABLEKS                       R17 R17 K25 ["Thunks"]
      123 GETTABLEKS                       R17 R17 K27 ["OpenAddFriendsScreen"]
      125 CALL                             R16 1 1
      126 GETIMPORT                        R17 K4 [require]
      128 GETTABLEKS                       R18 R0 K15 ["Src"]
      130 GETTABLEKS                       R18 R18 K25 ["Thunks"]
      132 GETTABLEKS                       R18 R18 K28 ["CloseEarlyTesterScreen"]
      134 CALL                             R17 1 1
      135 GETIMPORT                        R18 K4 [require]
      137 GETTABLEKS                       R19 R0 K15 ["Src"]
      139 GETTABLEKS                       R19 R19 K25 ["Thunks"]
      141 GETTABLEKS                       R19 R19 K29 ["LoadGroupMembersPage"]
      143 CALL                             R18 1 1
      144 GETIMPORT                        R19 K4 [require]
      146 GETTABLEKS                       R20 R0 K15 ["Src"]
      148 GETTABLEKS                       R20 R20 K25 ["Thunks"]
      150 GETTABLEKS                       R20 R20 K30 ["SearchGroupMembers"]
      152 CALL                             R19 1 1
      153 GETIMPORT                        R20 K4 [require]
      155 GETTABLEKS                       R21 R0 K15 ["Src"]
      157 GETTABLEKS                       R21 R21 K25 ["Thunks"]
      159 GETTABLEKS                       R21 R21 K31 ["LoadMoreGroupMemberSearchResults"]
      161 CALL                             R20 1 1
      162 GETIMPORT                        R21 K4 [require]
      164 GETTABLEKS                       R22 R0 K15 ["Src"]
      166 GETTABLEKS                       R22 R22 K32 ["Actions"]
      168 GETTABLEKS                       R22 R22 K33 ["ToggleEarlyTesterSelection"]
      170 CALL                             R21 1 1
      171 GETIMPORT                        R22 K4 [require]
      173 GETTABLEKS                       R23 R0 K15 ["Src"]
      175 GETTABLEKS                       R23 R23 K32 ["Actions"]
      177 GETTABLEKS                       R23 R23 K34 ["SetEarlyTesterPickedRoleId"]
      179 CALL                             R22 1 1
      180 GETIMPORT                        R23 K4 [require]
      182 GETTABLEKS                       R24 R0 K15 ["Src"]
      184 GETTABLEKS                       R24 R24 K25 ["Thunks"]
      186 GETTABLEKS                       R24 R24 K35 ["RemoveEarlyTesterMember"]
      188 CALL                             R23 1 1
      189 GETIMPORT                        R24 K4 [require]
      191 GETTABLEKS                       R25 R0 K15 ["Src"]
      193 GETTABLEKS                       R25 R25 K36 ["Selectors"]
      195 GETTABLEKS                       R25 R25 K37 ["GetEarlyTesterAllRoles"]
      197 CALL                             R24 1 1
      198 GETIMPORT                        R25 K4 [require]
      200 GETTABLEKS                       R26 R0 K15 ["Src"]
      202 GETTABLEKS                       R26 R26 K36 ["Selectors"]
      204 GETTABLEKS                       R26 R26 K38 ["GetOwnerIsNotAgeVerified"]
      206 CALL                             R25 1 1
      207 GETIMPORT                        R26 K4 [require]
      209 GETTABLEKS                       R27 R0 K15 ["Src"]
      211 GETTABLEKS                       R27 R27 K36 ["Selectors"]
      213 GETTABLEKS                       R27 R27 K39 ["IsViewerGroupOwner"]
      215 CALL                             R26 1 1
      216 DUPCLOSURE                       R27 K40 [PROTO_0]
      217 CAPTURE                          VAL R1
      218 CAPTURE                          VAL R4
      219 CAPTURE                          VAL R5
      220 CAPTURE                          VAL R7
      221 CAPTURE                          VAL R8
      222 CAPTURE                          VAL R6
      223 CAPTURE                          VAL R10
      224 CAPTURE                          VAL R13
      225 CAPTURE                          VAL R14
      226 CAPTURE                          VAL R9
      227 CAPTURE                          VAL R11
      228 CAPTURE                          VAL R12
      229 GETTABLEKS                       R28 R2 K41 ["connect"]
      231 DUPCLOSURE                       R29 K42 [PROTO_1]
      232 CAPTURE                          VAL R24
      233 CAPTURE                          VAL R25
      234 CAPTURE                          VAL R26
      235 DUPCLOSURE                       R30 K43 [PROTO_11]
      236 CAPTURE                          VAL R15
      237 CAPTURE                          VAL R22
      238 CAPTURE                          VAL R16
      239 CAPTURE                          VAL R17
      240 CAPTURE                          VAL R18
      241 CAPTURE                          VAL R19
      242 CAPTURE                          VAL R20
      243 CAPTURE                          VAL R21
      244 CAPTURE                          VAL R23
      245 CALL                             R28 2 1
      246 MOVE                             R29 R27
      247 CALL                             R28 1 1
      248 MOVE                             R27 R28
      249 RETURN                           R27 1
