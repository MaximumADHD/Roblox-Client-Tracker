MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../OpenApi"]
        4 CALL                             R0 1 1
        5 NEWTABLE                         R1 0 1
        7 NEWTABLE                         R2 0 1
        9 NEWTABLE                         R3 0 1
       11 DUPTABLE                         R4 K7 [{["name"] = "Roblox-Api-Key", ["scheme"], ["scopes"]}]
       12 DUPTABLE                         R5 K12 [{["type"] = "apiKey", ["location"] = "header", ["name"] = "Roblox-Api-Key"}]
       13 SETTABLEKS                       R5 R4 K5 ["scheme"]
       15 NEWTABLE                         R5 0 0
       17 SETTABLEKS                       R5 R4 K6 ["scopes"]
       19 SETLIST                          R3 R4 1 [1]
       21 SETLIST                          R2 R3 1 [1]
       23 SETLIST                          R1 R2 1 [1]
       25 GETIMPORT                        R2 K15 [table.freeze]
       27 MOVE                             R3 R1
       28 CALL                             R2 1 -1
       29 RETURN                           R2 -1
