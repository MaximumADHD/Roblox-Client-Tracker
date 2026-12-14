PROTO_0:
        0 GETUPVAL                         R2 0
        1 JUMPIFEQKS                       R2 K0 [""] ; [+13]
        3 GETTABLEKS                       R2 R0 K1 ["headers"]
        5 GETUPVAL                         R4 1
        6 NAMECALL                         R4 R4 K2 ["GetUserId"]
        8 CALL                             R4 1 -1
        9 FASTCALL                         TOSTRING ; [+2]
       10 GETIMPORT                        R3 K4 [tostring]
       12 CALL                             R3 -1 1
       13 SETTABLEKS                       R3 R2 K5 ["robloxctx-authenticated-userid"]
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K6 ["FStringCubeGenerationGatewayApiKey"]
       18 LOADK                            R5 K7 ["^%s*(.-)%s*$"]
       19 NAMECALL                         R3 R3 K8 ["match"]
       21 CALL                             R3 2 1
       22 ORK                              R2 R3 K0 [""]
       23 JUMPIFEQKS                       R2 K0 [""] ; [+5]
       25 GETTABLEKS                       R3 R0 K1 ["headers"]
       27 SETTABLEKS                       R2 R3 K9 ["Roblox-Api-Key"]
       29 GETUPVAL                         R3 3
       30 MOVE                             R4 R0
       31 MOVE                             R5 R1
       32 CALL                             R3 2 -1
       33 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FStringCubeGenerationGatewayBaseUrlOverride"]
        3 MOVE                             R2 R0
        4 JUMPIF                           R2 ; [+4]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["createRuntime"]
        8 CALL                             R2 0 1
        9 GETTABLEKS                       R3 R2 K2 ["request"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R3
       16 SETTABLEKS                       R4 R2 K2 ["request"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K3 ["new"]
       21 MOVE                             R5 R2
       22 JUMPIFEQKS                       R1 K4 [""] ; [+5]
       24 DUPTABLE                         R6 K6 [{"baseUrl"}]
       25 SETTABLEKS                       R1 R6 K5 ["baseUrl"]
       27 JUMP                             ; [+1]
       28 LOADNIL                          R6
       29 CALL                             R4 2 -1
       30 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["StudioService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Flags"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Packages"]
       24 GETTABLEKS                       R4 R4 K13 ["OpenApiCubeGenerationGateway"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K12 ["Packages"]
       31 GETTABLEKS                       R5 R5 K14 ["StudioOpenApi"]
       33 CALL                             R4 1 1
       34 DUPCLOSURE                       R5 K15 [PROTO_1]
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R3
       39 RETURN                           R5 1
