MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["SafeFlags"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["createGetFString"]
       16 LOADK                            R3 K9 ["MCPDocsUrl"]
       17 LOADK                            R4 K10 ["https://create.roblox.com/docs/studio/mcp/"]
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1
