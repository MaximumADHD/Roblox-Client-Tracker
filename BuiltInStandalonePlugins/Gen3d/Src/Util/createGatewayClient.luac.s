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
       16 JUMPIFNOT                        R3 ; [+8]
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R3 R3 K6 ["apiKey"]
       20 JUMPIFNOT                        R3 ; [+4]
       21 GETUPVAL                         R2 2
       22 GETTABLEKS                       R2 R2 K6 ["apiKey"]
       24 JUMP                             ; [+4]
       25 GETUPVAL                         R2 3
       26 GETTABLEKS                       R2 R2 K7 ["getFStringCubeGenerationGatewayApiKey"]
       28 CALL                             R2 0 1
       29 LOADK                            R6 K8 ["^%s*(.-)%s*$"]
       30 NAMECALL                         R4 R2 K9 ["match"]
       32 CALL                             R4 2 1
       33 ORK                              R3 R4 K0 [""]
       34 JUMPIFEQKS                       R3 K0 [""] ; [+5]
       36 GETTABLEKS                       R4 R0 K1 ["headers"]
       38 SETTABLEKS                       R3 R4 K10 ["Roblox-Api-Key"]
       40 GETUPVAL                         R4 4
       41 MOVE                             R5 R0
       42 MOVE                             R6 R1
       43 CALL                             R4 2 -1
       44 RETURN                           R4 -1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETTABLEKS                       R2 R0 K0 ["baseUrl"]
        3 JUMPIFNOT                        R2 ; [+3]
        4 GETTABLEKS                       R1 R0 K0 ["baseUrl"]
        6 JUMP                             ; [+4]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["getFStringCubeGenerationGatewayBaseUrlOverride"]
       10 CALL                             R1 0 1
       11 JUMPIFNOT                        R0 ; [+6]
       12 GETTABLEKS                       R3 R0 K2 ["runtime"]
       14 JUMPIFNOT                        R3 ; [+3]
       15 GETTABLEKS                       R2 R0 K2 ["runtime"]
       17 JUMP                             ; [+4]
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K3 ["createRuntime"]
       21 CALL                             R2 0 1
       22 GETTABLEKS                       R3 R2 K4 ["request"]
       24 NEWCLOSURE                       R4 P0
       25 CAPTURE                          VAL R1
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U0
       29 CAPTURE                          VAL R3
       30 SETTABLEKS                       R4 R2 K4 ["request"]
       32 GETUPVAL                         R4 3
       33 GETTABLEKS                       R4 R4 K5 ["new"]
       35 MOVE                             R5 R2
       36 JUMPIFEQKS                       R1 K6 [""] ; [+5]
       38 DUPTABLE                         R6 K7 [{"baseUrl"}]
       39 SETTABLEKS                       R1 R6 K0 ["baseUrl"]
       41 JUMP                             ; [+1]
       42 LOADNIL                          R6
       43 CALL                             R4 2 -1
       44 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["StudioService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["OpenApiCubeGenerationGateway"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["StudioOpenApi"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K13 ["Bin"]
       31 GETTABLEKS                       R5 R5 K14 ["Common"]
       33 GETTABLEKS                       R5 R5 K15 ["defineLuaFlags"]
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K16 [PROTO_1]
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R2
       41 RETURN                           R5 1
