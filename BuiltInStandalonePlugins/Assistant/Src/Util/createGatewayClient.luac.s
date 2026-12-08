PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K1 ["FStringCubeGenerationGatewayApiKey"]
        3 LOADK                            R5 K2 ["^%s*(.-)%s*$"]
        4 NAMECALL                         R3 R3 K3 ["match"]
        6 CALL                             R3 2 1
        7 ORK                              R2 R3 K0 [""]
        8 JUMPIFEQKS                       R2 K0 [""] ; [+5]
       10 GETTABLEKS                       R3 R0 K4 ["headers"]
       12 SETTABLEKS                       R2 R3 K5 ["Roblox-Api-Key"]
       14 GETUPVAL                         R3 1
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 CALL                             R3 2 -1
       18 RETURN                           R3 -1

PROTO_1:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["createRuntime"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R1 K1 ["request"]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R2
       11 SETTABLEKS                       R3 R1 K1 ["request"]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K2 ["FStringCubeGenerationGatewayBaseUrlOverride"]
       16 GETUPVAL                         R4 2
       17 GETTABLEKS                       R4 R4 K3 ["new"]
       19 MOVE                             R5 R1
       20 JUMPIFEQKS                       R3 K4 [""] ; [+5]
       22 DUPTABLE                         R6 K6 [{"baseUrl"}]
       23 SETTABLEKS                       R3 R6 K5 ["baseUrl"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R6
       27 CALL                             R4 2 -1
       28 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Packages"]
       18 GETTABLEKS                       R3 R3 K9 ["OpenApiCubeGenerationGateway"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Packages"]
       25 GETTABLEKS                       R4 R4 K10 ["StudioOpenApi"]
       27 CALL                             R3 1 1
       28 DUPCLOSURE                       R4 K11 [PROTO_1]
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R2
       32 RETURN                           R4 1
