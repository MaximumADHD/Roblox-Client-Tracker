PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{["method"], ["pathTemplate"] = "/v1/abuse-report", ["operationId"] = "abuse-report"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K8 ["GET"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 CALL                             R1 2 1
       13 LOADK                            R3 K9 ["reportId"]
       14 GETTABLEKS                       R4 R0 K9 ["reportId"]
       16 NAMECALL                         R1 R1 K10 ["addQueryParameter"]
       18 CALL                             R1 3 1
       19 GETUPVAL                         R3 2
       20 NEWTABLE                         R4 4 0
       22 GETUPVAL                         R5 3
       23 GETTABLEKS                       R5 R5 K11 ["String"]
       25 SETTABLEKS                       R5 R4 K12 ["400"]
       27 GETUPVAL                         R5 3
       28 GETTABLEKS                       R5 R5 K11 ["String"]
       30 SETTABLEKS                       R5 R4 K13 ["403"]
       32 GETUPVAL                         R5 3
       33 GETTABLEKS                       R5 R5 K11 ["String"]
       35 SETTABLEKS                       R5 R4 K14 ["404"]
       37 GETUPVAL                         R5 3
       38 GETTABLEKS                       R5 R5 K11 ["String"]
       40 SETTABLEKS                       R5 R4 K15 ["500"]
       42 NAMECALL                         R1 R1 K16 ["returns"]
       44 CALL                             R1 3 -1
       45 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{["method"], ["pathTemplate"] = "/v1/abuse-report", ["operationId"] = "submit-abuse-report"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K8 ["POST"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R4 R0 K9 ["payload"]
       16 NAMECALL                         R1 R1 K10 ["setBody"]
       18 CALL                             R1 3 1
       19 GETUPVAL                         R3 3
       20 NEWTABLE                         R4 4 0
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K11 ["Dict"]
       25 SETTABLEKS                       R5 R4 K12 ["400"]
       27 GETUPVAL                         R5 4
       28 GETTABLEKS                       R5 R5 K11 ["Dict"]
       30 SETTABLEKS                       R5 R4 K13 ["403"]
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R5 R5 K11 ["Dict"]
       35 SETTABLEKS                       R5 R4 K14 ["500"]
       37 NAMECALL                         R1 R1 K15 ["returns"]
       39 CALL                             R1 3 -1
       40 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["buildRequest"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K6 [{["method"], ["pathTemplate"] = "/v1/add-game-server-enrichment", ["operationId"] = "add-game-server-enrichment"}]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R3 R3 K8 ["POST"]
       10 SETTABLEKS                       R3 R2 K1 ["method"]
       12 CALL                             R0 2 1
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K9 ["String"]
       16 NEWTABLE                         R3 4 0
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K9 ["String"]
       21 SETTABLEKS                       R4 R3 K10 ["400"]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K9 ["String"]
       26 SETTABLEKS                       R4 R3 K11 ["404"]
       28 GETUPVAL                         R4 2
       29 GETTABLEKS                       R4 R4 K9 ["String"]
       31 SETTABLEKS                       R4 R3 K12 ["500"]
       33 NAMECALL                         R0 R0 K13 ["returns"]
       35 CALL                             R0 3 -1
       36 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["buildRequest"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K6 [{["method"], ["pathTemplate"] = "/v1/create-abuse-report", ["operationId"] = "create-abuse-report"}]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R3 R3 K8 ["POST"]
       10 SETTABLEKS                       R3 R2 K1 ["method"]
       12 CALL                             R0 2 1
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K9 ["String"]
       16 NEWTABLE                         R3 1 0
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K9 ["String"]
       21 SETTABLEKS                       R4 R3 K10 ["404"]
       23 NAMECALL                         R0 R0 K11 ["returns"]
       25 CALL                             R0 3 -1
       26 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{["method"], ["pathTemplate"] = "/v1/safety-event", ["operationId"] = "AbuseReporting.postV1SafetyEvent"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K8 ["POST"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R4 R0 K9 ["payload"]
       16 NAMECALL                         R1 R1 K10 ["setBody"]
       18 CALL                             R1 3 1
       19 GETUPVAL                         R3 3
       20 NEWTABLE                         R4 4 0
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K11 ["Dict"]
       25 SETTABLEKS                       R5 R4 K12 ["400"]
       27 GETUPVAL                         R5 4
       28 GETTABLEKS                       R5 R5 K11 ["Dict"]
       30 SETTABLEKS                       R5 R4 K13 ["401"]
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R5 R5 K11 ["Dict"]
       35 SETTABLEKS                       R5 R4 K14 ["500"]
       37 NAMECALL                         R1 R1 K15 ["returns"]
       39 CALL                             R1 3 -1
       40 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{["method"], ["pathTemplate"] = "/v1/scrub-abuse-report", ["operationId"] = "scrub-abuse-report"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K8 ["POST"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R4 R0 K9 ["payload"]
       16 NAMECALL                         R1 R1 K10 ["setBody"]
       18 CALL                             R1 3 1
       19 GETUPVAL                         R3 3
       20 GETTABLEKS                       R3 R3 K11 ["Dict"]
       22 NEWTABLE                         R4 4 0
       24 GETUPVAL                         R5 3
       25 GETTABLEKS                       R5 R5 K11 ["Dict"]
       27 SETTABLEKS                       R5 R4 K12 ["400"]
       29 GETUPVAL                         R5 3
       30 GETTABLEKS                       R5 R5 K11 ["Dict"]
       32 SETTABLEKS                       R5 R4 K13 ["403"]
       34 GETUPVAL                         R5 3
       35 GETTABLEKS                       R5 R5 K11 ["Dict"]
       37 SETTABLEKS                       R5 R4 K14 ["404"]
       39 GETUPVAL                         R5 3
       40 GETTABLEKS                       R5 R5 K11 ["Dict"]
       42 SETTABLEKS                       R5 R4 K15 ["500"]
       44 NAMECALL                         R1 R1 K16 ["returns"]
       46 CALL                             R1 3 -1
       47 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K6 [{["method"], ["pathTemplate"] = "/v2/abuse-report", ["operationId"] = "create-abuse-report-v2"}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K7 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K8 ["POST"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R4 R0 K9 ["payload"]
       16 NAMECALL                         R1 R1 K10 ["setBody"]
       18 CALL                             R1 3 1
       19 GETUPVAL                         R3 3
       20 NEWTABLE                         R4 4 0
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K11 ["Dict"]
       25 SETTABLEKS                       R5 R4 K12 ["400"]
       27 GETUPVAL                         R5 4
       28 GETTABLEKS                       R5 R5 K11 ["Dict"]
       30 SETTABLEKS                       R5 R4 K13 ["403"]
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R5 R5 K11 ["Dict"]
       35 SETTABLEKS                       R5 R4 K14 ["500"]
       37 NAMECALL                         R1 R1 K15 ["returns"]
       39 CALL                             R1 3 -1
       40 RETURN                           R1 -1

PROTO_7:
        0 NEWTABLE                         R1 8 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 SETTABLEKS                       R2 R1 K0 ["getAbuseReport"]
        9 NEWCLOSURE                       R2 P1
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U2
       15 SETTABLEKS                       R2 R1 K1 ["postSubmitAbuseReport"]
       17 NEWCLOSURE                       R2 P2
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U2
       21 SETTABLEKS                       R2 R1 K2 ["postAddGameServerEnrichment"]
       23 NEWCLOSURE                       R2 P3
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U2
       27 SETTABLEKS                       R2 R1 K3 ["postCreateAbuseReport"]
       29 NEWCLOSURE                       R2 P4
       30 CAPTURE                          UPVAL U0
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U5
       33 CAPTURE                          UPVAL U6
       34 CAPTURE                          UPVAL U2
       35 SETTABLEKS                       R2 R1 K4 ["postV1SafetyEvent"]
       37 NEWCLOSURE                       R2 P5
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U7
       41 CAPTURE                          UPVAL U2
       42 SETTABLEKS                       R2 R1 K5 ["postScrubAbuseReport"]
       44 NEWCLOSURE                       R2 P6
       45 CAPTURE                          UPVAL U0
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U8
       48 CAPTURE                          UPVAL U9
       49 CAPTURE                          UPVAL U2
       50 SETTABLEKS                       R2 R1 K6 ["postCreateAbuseReportV2"]
       52 GETIMPORT                        R2 K9 [table.freeze]
       54 MOVE                             R3 R1
       55 CALL                             R2 1 -1
       56 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["../Models/CreateAbuseReportV2Request"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["../Models/CreateAbuseReportV2Response"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/GetAbuseReportResponse"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/ScrubAbuseReportRequest"]
       22 CALL                             R5 1 1
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["../Models/SubmitAbuseReportRequest"]
       26 CALL                             R6 1 1
       27 GETIMPORT                        R7 K1 [require]
       29 LOADK                            R8 K9 ["../Models/SubmitAbuseReportResponse"]
       30 CALL                             R7 1 1
       31 GETIMPORT                        R8 K1 [require]
       33 LOADK                            R9 K10 ["../Models/SubmitSafetyEventV1Request"]
       34 CALL                             R8 1 1
       35 GETIMPORT                        R9 K1 [require]
       37 LOADK                            R10 K11 ["../Models/SubmitSafetyEventV1Response"]
       38 CALL                             R9 1 1
       39 NEWTABLE                         R10 1 0
       41 DUPCLOSURE                       R11 K12 [PROTO_7]
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R6
       46 CAPTURE                          VAL R7
       47 CAPTURE                          VAL R8
       48 CAPTURE                          VAL R9
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R3
       52 SETTABLEKS                       R11 R10 K13 ["new"]
       54 GETIMPORT                        R11 K16 [table.freeze]
       56 MOVE                             R12 R10
       57 CALL                             R11 1 -1
       58 RETURN                           R11 -1
