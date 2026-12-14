PROTO_0:
        0 GETUPVAL                         R1 1
        1 GETIMPORT                        R2 K1 [select]
        3 LOADN                            R3 2
        4 GETUPVAL                         R5 2
        5 GETTABLEKS                       R5 R5 K2 ["throwError"]
        7 MOVE                             R6 R0
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R4 K4 [pcall]
       11 CALL                             R4 2 -1
       12 CALL                             R2 -1 1
       13 LOADK                            R3 K5 ["Part suggestion"]
       14 CALL                             R1 2 1
       15 SETUPVAL                         R1 0
       16 GETIMPORT                        R1 K7 [error]
       18 GETUPVAL                         R2 0
       19 LOADN                            R3 0
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R1
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["suggestAsync"]
        4 GETUPVAL                         R4 1
        5 DUPTABLE                         R5 K2 [{"textPrompt"}]
        6 SETTABLEKS                       R0 R5 K1 ["textPrompt"]
        8 DUPTABLE                         R6 K7 [{["pollIntervalSec"], ["maxPollAttempts"] = 20, ["throwError"]}]
        9 GETUPVAL                         R7 2
       10 GETTABLEKS                       R7 R7 K8 ["Constants"]
       12 GETTABLEKS                       R7 R7 K9 ["POLL_INTERVAL_SEC"]
       14 SETTABLEKS                       R7 R6 K3 ["pollIntervalSec"]
       16 NEWCLOSURE                       R7 P0
       17 CAPTURE                          REF R1
       18 CAPTURE                          UPVAL U3
       19 CAPTURE                          UPVAL U4
       20 SETTABLEKS                       R7 R6 K6 ["throwError"]
       22 FASTPCALL                        pcall 4 ; [+2]
       23 GETIMPORT                        R2 K11 [pcall]
       25 CALL                             R2 4 2
       26 JUMPIF                           R2 ; [+46]
       27 FASTCALL1                        TYPEOF R3 ; [+3]
       28 MOVE                             R5 R3
       29 GETIMPORT                        R4 K13 [typeof]
       31 CALL                             R4 1 1
       32 JUMPIFNOTEQKS                    R4 K14 ["string"] ; [+16]
       34 GETUPVAL                         R4 0
       35 GETTABLEKS                       R4 R4 K15 ["CANCELED_ERROR"]
       37 JUMPIFNOTEQ                      R3 R4 ; [+11]
       39 GETIMPORT                        R4 K17 [error]
       41 GETUPVAL                         R5 5
       42 LOADK                            R7 K18 ["SegmentationSuggestion"]
       43 LOADK                            R8 K19 ["UserCancelled"]
       44 NAMECALL                         R5 R5 K20 ["getText"]
       46 CALL                             R5 3 1
       47 LOADN                            R6 0
       48 CALL                             R4 2 0
       49 GETIMPORT                        R4 K22 [warn]
       51 LOADK                            R5 K23 ["[SegmentationSuggestion] %*"]
       52 FASTCALL1                        TOSTRING R3 ; [+3]
       53 MOVE                             R8 R3
       54 GETIMPORT                        R7 K25 [tostring]
       56 CALL                             R7 1 1
       57 NAMECALL                         R5 R5 K26 ["format"]
       59 CALL                             R5 2 1
       60 CALL                             R4 1 0
       61 GETIMPORT                        R4 K17 [error]
       63 MOVE                             R5 R1
       64 JUMPIF                           R5 ; [+6]
       65 GETUPVAL                         R5 5
       66 LOADK                            R7 K18 ["SegmentationSuggestion"]
       67 LOADK                            R8 K27 ["FailedToSuggest"]
       68 NAMECALL                         R5 R5 K20 ["getText"]
       70 CALL                             R5 3 1
       71 LOADN                            R6 0
       72 CALL                             R4 2 0
       73 GETTABLEKS                       R4 R3 K28 ["segmentation"]
       75 GETUPVAL                         R5 2
       76 GETTABLEKS                       R5 R5 K29 ["SegmentationEnums"]
       78 GETTABLEKS                       R5 R5 K30 ["SuggestedSegmentation"]
       80 GETTABLEKS                       R5 R5 K31 ["None"]
       82 JUMPIFNOTEQ                      R4 R5 ; [+4]
       84 LOADNIL                          R4
       85 CLOSEUPVALS                      R1
       86 RETURN                           R4 1
       87 GETTABLEKS                       R4 R3 K32 ["parts"]
       89 CLOSEUPVALS                      R1
       90 RETURN                           R4 1

PROTO_2:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 GETUPVAL                         R2 0
        5 CALL                             R2 0 1
        6 GETTABLEKS                       R3 R1 K0 ["segmentationSuggestionApi"]
        8 JUMPIF                           R3 ; [+4]
        9 GETUPVAL                         R3 1
       10 CALL                             R3 0 1
       11 GETTABLEKS                       R3 R3 K1 ["SegmentationSuggestion"]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K2 ["apiFromClient"]
       16 MOVE                             R5 R3
       17 CALL                             R4 1 1
       18 DUPTABLE                         R5 K4 [{"suggestPartsAsync"}]
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          VAL R4
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          UPVAL U5
       25 CAPTURE                          VAL R2
       26 SETTABLEKS                       R6 R5 K3 ["suggestPartsAsync"]
       28 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["StudioEndpointUtil"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Util"]
       29 GETTABLEKS                       R4 R4 K11 ["createGatewayClient"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K9 ["Util"]
       38 GETTABLEKS                       R5 R5 K12 ["createLocalization"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K9 ["Util"]
       47 GETTABLEKS                       R6 R6 K13 ["formatBackendError"]
       49 CALL                             R5 1 1
       50 GETTABLEKS                       R6 R1 K14 ["SegmentationSuggestionOps"]
       52 DUPCLOSURE                       R7 K15 [PROTO_2]
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R3
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R1
       57 CAPTURE                          VAL R5
       58 CAPTURE                          VAL R2
       59 RETURN                           R7 1
