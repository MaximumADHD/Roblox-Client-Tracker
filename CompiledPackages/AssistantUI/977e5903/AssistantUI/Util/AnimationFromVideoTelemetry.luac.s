PROTO_0:
        0 JUMPIFEQKNIL                     R0 ; [+6]
        2 GETTABLEKS                       R1 R0 K0 ["isThirdPartyRequest"]
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADK                            R1 K1 ["mcp_external"]
        6 RETURN                           R1 1
        7 LOADK                            R1 K2 ["assistant"]
        8 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantAnimationFromVideoTelemetry"]
        3 JUMPIFNOT                        R2 ; [+2]
        4 JUMPIFNOTEQKNIL                  R0 ; [+2]
        6 RETURN                           R0 0
        7 GETTABLEKS                       R2 R0 K1 ["logAnimationFromVideoCompleted"]
        9 DUPTABLE                         R3 K10 [{"requestId", "entryPoint", "success", "failureReason", "durationMilliseconds", "fileSizeBytes", "published", "cancelled"}]
       10 GETTABLEKS                       R4 R1 K2 ["requestId"]
       12 SETTABLEKS                       R4 R3 K2 ["requestId"]
       14 GETTABLEKS                       R5 R1 K11 ["meta"]
       16 JUMPIFEQKNIL                     R5 ; [+6]
       18 GETTABLEKS                       R6 R5 K12 ["isThirdPartyRequest"]
       20 JUMPIFNOT                        R6 ; [+2]
       21 LOADK                            R4 K13 ["mcp_external"]
       22 JUMP                             ; [+1]
       23 LOADK                            R4 K14 ["assistant"]
       24 SETTABLEKS                       R4 R3 K3 ["entryPoint"]
       26 GETTABLEKS                       R4 R1 K4 ["success"]
       28 SETTABLEKS                       R4 R3 K4 ["success"]
       30 GETTABLEKS                       R4 R1 K5 ["failureReason"]
       32 SETTABLEKS                       R4 R3 K5 ["failureReason"]
       34 GETTABLEKS                       R4 R1 K6 ["durationMilliseconds"]
       36 SETTABLEKS                       R4 R3 K6 ["durationMilliseconds"]
       38 GETTABLEKS                       R4 R1 K7 ["fileSizeBytes"]
       40 SETTABLEKS                       R4 R3 K7 ["fileSizeBytes"]
       42 GETTABLEKS                       R4 R1 K8 ["published"]
       44 SETTABLEKS                       R4 R3 K8 ["published"]
       46 GETTABLEKS                       R4 R1 K9 ["cancelled"]
       48 SETTABLEKS                       R4 R3 K9 ["cancelled"]
       50 CALL                             R2 1 0
       51 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Types"]
       23 CALL                             R3 1 1
       24 NEWTABLE                         R4 1 0
       26 DUPCLOSURE                       R5 K10 [PROTO_0]
       27 DUPCLOSURE                       R6 K11 [PROTO_1]
       28 CAPTURE                          VAL R2
       29 SETTABLEKS                       R6 R4 K12 ["logCompleted"]
       31 RETURN                           R4 1
