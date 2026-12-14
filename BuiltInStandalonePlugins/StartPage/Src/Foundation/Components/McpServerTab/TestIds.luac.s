PROTO_0:
        0 LOADK                            R1 K0 ["--start-page-McpServer-QuickConnect-Toggle-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_1:
        0 LOADK                            R1 K0 ["--start-page-McpServer-QuickConnect-CommandLabel-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_2:
        0 LOADK                            R1 K0 ["--start-page-McpServer-QuickConnect-CommandCopy-%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K27 [{[1] = "--start-page-McpServer", ["Toggle"] = "--start-page-McpServer-Toggle", ["ConnectionStatus"] = "--start-page-McpServer-ConnectionStatus", ["DataAccess"] = "--start-page-McpServer-DataAccess", ["DataAccessToggle"] = "--start-page-McpServer-DataAccess-Toggle", ["Instructions"] = "--start-page-McpServer-Instructions", ["JsonConfigLabel"] = "--start-page-McpServer-JsonConfigLabel", ["JsonConfigCopy"] = "--start-page-McpServer-JsonConfigCopy", ["StartupCommandLabel"] = "--start-page-McpServer-StartupCommandLabel", ["StartupCommandCopy"] = "--start-page-McpServer-StartupCommandCopy", ["LearnMoreLink"] = "--start-page-McpServer-LearnMore", ["QuickConnectSection"] = "--start-page-McpServer-QuickConnect", ["QuickConnectToggle"], ["QuickConnectCommandLabel"], ["QuickConnectCommandCopy"]}]
        2 DUPCLOSURE                       R1 K28 [PROTO_0]
        3 SETTABLEKS                       R1 R0 K24 ["QuickConnectToggle"]
        5 DUPCLOSURE                       R1 K29 [PROTO_1]
        6 SETTABLEKS                       R1 R0 K25 ["QuickConnectCommandLabel"]
        8 DUPCLOSURE                       R1 K30 [PROTO_2]
        9 SETTABLEKS                       R1 R0 K26 ["QuickConnectCommandCopy"]
       11 RETURN                           R0 1
