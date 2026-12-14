PROTO_0:
        0 LOADK                            R1 K0 ["--start-page-McpPermissions-LocalFolderGrant-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_1:
        0 LOADK                            R1 K0 ["--start-page-McpPermissions-LocalFolderGrant-%*--trailing-accessory"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_2:
        0 LOADK                            R1 K0 ["--start-page-McpPermissions-Section-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_3:
        0 LOADK                            R1 K0 ["--start-page-McpPermissions-Level-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_4:
        0 LOADK                            R1 K0 ["--start-page-McpPermissions-List-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_5:
        0 LOADK                            R2 K0 ["--start-page-McpPermissions-Row-%*-%*"]
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["format"]
        5 CALL                             R2 3 1
        6 RETURN                           R2 1

PROTO_6:
        0 LOADK                            R2 K0 ["--start-page-McpPermissions-Read-%*-%*"]
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["format"]
        5 CALL                             R2 3 1
        6 RETURN                           R2 1

PROTO_7:
        0 LOADK                            R2 K0 ["--start-page-McpPermissions-Write-%*-%*"]
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["format"]
        5 CALL                             R2 3 1
        6 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 64 0
        3 LOADK                            R1 K0 ["--start-page-McpPermissions"]
        4 SETTABLEKS                       R1 R0 K1 ["Page"]
        6 LOADK                            R1 K2 ["--start-page-McpPermissions-LoadFailed"]
        7 SETTABLEKS                       R1 R0 K3 ["LoadFailed"]
        9 LOADK                            R1 K4 ["--start-page-McpPermissions-Save"]
       10 SETTABLEKS                       R1 R0 K5 ["SaveButton"]
       12 LOADK                            R1 K6 ["--start-page-McpPermissions-Cancel"]
       13 SETTABLEKS                       R1 R0 K7 ["CancelButton"]
       15 LOADK                            R1 K8 ["--start-page-McpPermissions-SaveFailed"]
       16 SETTABLEKS                       R1 R0 K9 ["SaveFailed"]
       18 LOADK                            R1 K10 ["--start-page-McpPermissions-Saving"]
       19 SETTABLEKS                       R1 R0 K11 ["Saving"]
       21 LOADK                            R1 K12 ["--start-page-McpPermissions-ListTruncated"]
       22 SETTABLEKS                       R1 R0 K13 ["ListTruncated"]
       24 LOADK                            R1 K14 ["--start-page-McpPermissions-Capabilities"]
       25 SETTABLEKS                       R1 R0 K15 ["CapabilitiesControl"]
       27 LOADK                            R1 K16 ["--start-page-McpPermissions-Access"]
       28 SETTABLEKS                       R1 R0 K17 ["AccessControl"]
       30 LOADK                            R1 K18 ["--start-page-McpPermissions-AccessLoadFailed"]
       31 SETTABLEKS                       R1 R0 K19 ["AccessLoadFailed"]
       33 LOADK                            R1 K20 ["--start-page-McpPermissions-AccessRetry"]
       34 SETTABLEKS                       R1 R0 K21 ["AccessRetry"]
       36 LOADK                            R1 K22 ["--start-page-McpPermissions-Filter"]
       37 SETTABLEKS                       R1 R0 K23 ["FilterInput"]
       39 LOADK                            R1 K24 ["--start-page-McpPermissions-FilterNoResults"]
       40 SETTABLEKS                       R1 R0 K25 ["FilterNoResults"]
       42 LOADK                            R1 K26 ["--start-page-McpPermissions-LocalFolder"]
       43 SETTABLEKS                       R1 R0 K27 ["LocalFolder"]
       45 LOADK                            R1 K28 ["--start-page-McpPermissions-LocalFolderLoading"]
       46 SETTABLEKS                       R1 R0 K29 ["LocalFolderLoading"]
       48 LOADK                            R1 K30 ["--start-page-McpPermissions-LocalFolderLoadFailed"]
       49 SETTABLEKS                       R1 R0 K31 ["LocalFolderLoadFailed"]
       51 LOADK                            R1 K32 ["--start-page-McpPermissions-LocalFolderRetry"]
       52 SETTABLEKS                       R1 R0 K33 ["LocalFolderRetry"]
       54 LOADK                            R1 K34 ["--start-page-McpPermissions-LocalFolderEmpty"]
       55 SETTABLEKS                       R1 R0 K35 ["LocalFolderEmpty"]
       57 LOADK                            R1 K36 ["--start-page-McpPermissions-LocalFolderMessage"]
       58 SETTABLEKS                       R1 R0 K37 ["LocalFolderMessage"]
       60 LOADK                            R1 K38 ["--start-page-McpPermissions-LocalFolderAddDirectory"]
       61 SETTABLEKS                       R1 R0 K39 ["LocalFolderAddDirectory"]
       63 LOADK                            R1 K40 ["--start-page-McpPermissions-LocalFolderAddFiles"]
       64 SETTABLEKS                       R1 R0 K41 ["LocalFolderAddFiles"]
       66 LOADK                            R1 K42 ["--start-page-McpPermissions-ExperiencePicker"]
       67 SETTABLEKS                       R1 R0 K43 ["ExperiencePicker"]
       69 LOADK                            R1 K44 ["--start-page-McpPermissions-LockTooltip"]
       70 SETTABLEKS                       R1 R0 K45 ["LockTooltip"]
       72 LOADK                            R1 K46 ["--start-page-McpPermissions-ExperienceLoading"]
       73 SETTABLEKS                       R1 R0 K47 ["ExperienceLoading"]
       75 LOADK                            R1 K48 ["--start-page-McpPermissions-ExperienceLoadFailed"]
       76 SETTABLEKS                       R1 R0 K49 ["ExperienceLoadFailed"]
       78 LOADK                            R1 K50 ["--start-page-McpPermissions-ExperienceRetry"]
       79 SETTABLEKS                       R1 R0 K51 ["ExperienceRetry"]
       81 DUPCLOSURE                       R1 K52 [PROTO_0]
       82 SETTABLEKS                       R1 R0 K53 ["LocalFolderGrant"]
       84 DUPCLOSURE                       R1 K54 [PROTO_1]
       85 SETTABLEKS                       R1 R0 K55 ["LocalFolderRemove"]
       87 DUPCLOSURE                       R1 K56 [PROTO_2]
       88 SETTABLEKS                       R1 R0 K57 ["Section"]
       90 DUPCLOSURE                       R1 K58 [PROTO_3]
       91 SETTABLEKS                       R1 R0 K59 ["LevelDropdown"]
       93 DUPCLOSURE                       R1 K60 [PROTO_4]
       94 SETTABLEKS                       R1 R0 K61 ["List"]
       96 DUPCLOSURE                       R1 K62 [PROTO_5]
       97 SETTABLEKS                       R1 R0 K63 ["Row"]
       99 DUPCLOSURE                       R1 K64 [PROTO_6]
      100 SETTABLEKS                       R1 R0 K65 ["ReadCheckbox"]
      102 DUPCLOSURE                       R1 K66 [PROTO_7]
      103 SETTABLEKS                       R1 R0 K67 ["WriteCheckbox"]
      105 RETURN                           R0 1
