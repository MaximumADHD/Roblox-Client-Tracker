PROTO_0:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K0 ["ErrorMessage"]
        3 MOVE                             R4 R0
        4 GETVARARGS                       R5 -1
        5 NAMECALL                         R1 R1 K1 ["getText"]
        7 CALL                             R1 -1 -1
        8 RETURN                           R1 -1

PROTO_1:
        0 JUMPIFNOTEQKS                    R0 K0 ["quota_exceeded"] ; [+30]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+4]
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K1 ["QuotaErrorTwo"]
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1
        9 GETUPVAL                         R1 2
       10 CALL                             R1 0 1
       11 GETUPVAL                         R2 3
       12 CALL                             R2 0 1
       13 JUMPIFNOT                        R2 ; [+10]
       14 GETUPVAL                         R2 4
       15 CALL                             R2 0 1
       16 JUMPIFNOT                        R2 ; [+7]
       17 GETUPVAL                         R2 1
       18 JUMPIFNOT                        R1 ; [+2]
       19 LOADK                            R3 K2 ["TooManyRequest"]
       20 JUMP                             ; [+1]
       21 LOADK                            R3 K3 ["QuotaExceededAPIKeyCMS"]
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1
       24 GETUPVAL                         R2 1
       25 JUMPIFNOT                        R1 ; [+2]
       26 LOADK                            R3 K1 ["QuotaErrorTwo"]
       27 JUMP                             ; [+1]
       28 LOADK                            R3 K4 ["QuotaErrorAPIKey"]
       29 CALL                             R2 1 -1
       30 RETURN                           R2 -1
       31 JUMPIFNOTEQKS                    R0 K5 ["too_many_request"] ; [+5]
       33 GETUPVAL                         R1 1
       34 LOADK                            R2 K2 ["TooManyRequest"]
       35 CALL                             R1 1 -1
       36 RETURN                           R1 -1
       37 JUMPIFNOTEQKS                    R0 K6 ["request_failed"] ; [+5]
       39 GETUPVAL                         R1 1
       40 LOADK                            R2 K7 ["ConnectionLostOne"]
       41 CALL                             R1 1 -1
       42 RETURN                           R1 -1
       43 JUMPIFNOTEQKS                    R0 K8 ["timeout"] ; [+5]
       45 GETUPVAL                         R1 1
       46 LOADK                            R2 K9 ["Timeout"]
       47 CALL                             R1 1 -1
       48 RETURN                           R1 -1
       49 JUMPIFNOTEQKS                    R0 K10 ["rate_limit_error"] ; [+5]
       51 GETUPVAL                         R1 1
       52 LOADK                            R2 K11 ["ServersAtMaxCapacity"]
       53 CALL                             R1 1 -1
       54 RETURN                           R1 -1
       55 JUMPIFNOTEQKS                    R0 K12 ["external_connection_quota_exceeded_error"] ; [+5]
       57 GETUPVAL                         R1 1
       58 LOADK                            R2 K13 ["ExternalQuotaExceeded"]
       59 CALL                             R1 1 -1
       60 RETURN                           R1 -1
       61 JUMPIFEQKS                       R0 K14 ["api_connection_error"] ; [+25]
       63 JUMPIFEQKS                       R0 K15 ["api_status_error"] ; [+23]
       65 JUMPIFEQKS                       R0 K16 ["generic_error"] ; [+21]
       67 JUMPIFEQKS                       R0 K17 ["external_connection_general_error"] ; [+19]
       69 JUMPIFEQKS                       R0 K18 ["invalid_request_error"] ; [+17]
       71 JUMPIFEQKS                       R0 K19 ["request_timeout_error"] ; [+15]
       73 JUMPIFEQKS                       R0 K20 ["service_unavailable_error"] ; [+13]
       75 JUMPIFEQKS                       R0 K21 ["server_overload_error"] ; [+11]
       77 JUMPIFEQKS                       R0 K22 ["server_error"] ; [+9]
       79 JUMPIFEQKS                       R0 K23 ["token_limit_error"] ; [+7]
       81 JUMPIFEQKS                       R0 K24 ["tool_call_truncated_error"] ; [+5]
       83 JUMPIFEQKS                       R0 K25 ["notification_delivery_error"] ; [+3]
       85 JUMPIFNOTEQKS                    R0 K26 ["malformed_tool_call_error"] ; [+5]
       87 GETUPVAL                         R1 1
       88 LOADK                            R2 K27 ["GeneralError"]
       89 CALL                             R1 1 -1
       90 RETURN                           R1 -1
       91 JUMPIFNOTEQKS                    R0 K28 ["input_token_limit_error"] ; [+5]
       93 GETUPVAL                         R1 1
       94 LOADK                            R2 K29 ["InputTokenLimit"]
       95 CALL                             R1 1 -1
       96 RETURN                           R1 -1
       97 JUMPIFEQKS                       R0 K30 ["client_error"] ; [+3]
       99 JUMPIFNOTEQKS                    R0 K31 ["invalid_tool_call_json"] ; [+5]
      101 GETUPVAL                         R1 1
      102 LOADK                            R2 K32 ["ClientError"]
      103 CALL                             R1 1 -1
      104 RETURN                           R1 -1
      105 JUMPIFNOTEQKS                    R0 K33 ["prompt_moderated"] ; [+8]
      107 GETUPVAL                         R1 5
      108 LOADK                            R3 K34 ["Common"]
      109 LOADK                            R4 K35 ["ErrorModerated"]
      110 NAMECALL                         R1 R1 K36 ["getText"]
      112 CALL                             R1 3 -1
      113 RETURN                           R1 -1
      114 JUMPIFNOTEQKS                    R0 K37 ["token_limit"] ; [+5]
      116 GETUPVAL                         R1 1
      117 LOADK                            R2 K38 ["TokenLimit"]
      118 CALL                             R1 1 -1
      119 RETURN                           R1 -1
      120 JUMPIFNOTEQKS                    R0 K39 ["safety_filter"] ; [+5]
      122 GETUPVAL                         R1 1
      123 LOADK                            R2 K40 ["SafetyFilter"]
      124 CALL                             R1 1 -1
      125 RETURN                           R1 -1
      126 JUMPIFNOTEQKS                    R0 K41 ["max_tool_calls"] ; [+11]
      128 GETUPVAL                         R1 1
      129 LOADK                            R2 K42 ["MaxToolCalls"]
      130 DUPTABLE                         R3 K44 [{"count"}]
      131 GETUPVAL                         R4 6
      132 GETTABLEKS                       R4 R4 K45 ["FIntMCPAssistantMaxToolCalls"]
      134 SETTABLEKS                       R4 R3 K43 ["count"]
      136 CALL                             R1 2 -1
      137 RETURN                           R1 -1
      138 JUMPIFNOTEQKS                    R0 K46 ["input_disabled"] ; [+5]
      140 GETUPVAL                         R1 1
      141 LOADK                            R2 K47 ["ExternalError"]
      142 CALL                             R1 1 -1
      143 RETURN                           R1 -1
      144 JUMPIFNOTEQKS                    R0 K48 ["external_connection_unauthorized_error"] ; [+5]
      146 GETUPVAL                         R1 1
      147 LOADK                            R2 K49 ["ExternalAPIError"]
      148 CALL                             R1 1 -1
      149 RETURN                           R1 -1
      150 JUMPIFNOTEQKS                    R0 K50 ["free_trial_exhausted"] ; [+5]
      152 GETUPVAL                         R1 1
      153 LOADK                            R2 K51 ["FreeTrialExhausted"]
      154 CALL                             R1 1 -1
      155 RETURN                           R1 -1
      156 JUMPIFNOTEQKS                    R0 K52 ["daily_limit_reached"] ; [+5]
      158 GETUPVAL                         R1 1
      159 LOADK                            R2 K53 ["DailyLimitReached"]
      160 CALL                             R1 1 -1
      161 RETURN                           R1 -1
      162 JUMPIFNOTEQKS                    R0 K54 ["insufficient_robux_balance"] ; [+5]
      164 GETUPVAL                         R1 1
      165 LOADK                            R2 K55 ["InsufficientRobuxBalance"]
      166 CALL                             R1 1 -1
      167 RETURN                           R1 -1
      168 GETUPVAL                         R1 7
      169 GETTABLEKS                       R1 R1 K56 ["assertNever"]
      171 MOVE                             R2 R0
      172 CALL                             R1 1 -1
      173 RETURN                           R1 -1

PROTO_2:
        0 JUMPIFEQKS                       R0 K0 ["token_limit"] ; [+33]
        2 JUMPIFEQKS                       R0 K1 ["max_tool_calls"] ; [+31]
        4 JUMPIFEQKS                       R0 K2 ["timeout"] ; [+29]
        6 JUMPIFEQKS                       R0 K3 ["api_connection_error"] ; [+27]
        8 JUMPIFEQKS                       R0 K4 ["api_status_error"] ; [+25]
       10 JUMPIFEQKS                       R0 K5 ["generic_error"] ; [+23]
       12 JUMPIFEQKS                       R0 K6 ["rate_limit_error"] ; [+21]
       14 JUMPIFEQKS                       R0 K7 ["input_disabled"] ; [+19]
       16 JUMPIFEQKS                       R0 K8 ["invalid_request_error"] ; [+17]
       18 JUMPIFEQKS                       R0 K9 ["request_timeout_error"] ; [+15]
       20 JUMPIFEQKS                       R0 K10 ["service_unavailable_error"] ; [+13]
       22 JUMPIFEQKS                       R0 K11 ["server_overload_error"] ; [+11]
       24 JUMPIFEQKS                       R0 K12 ["server_error"] ; [+9]
       26 JUMPIFEQKS                       R0 K13 ["token_limit_error"] ; [+7]
       28 JUMPIFEQKS                       R0 K14 ["tool_call_truncated_error"] ; [+5]
       30 JUMPIFEQKS                       R0 K15 ["notification_delivery_error"] ; [+3]
       32 JUMPIFNOTEQKS                    R0 K16 ["malformed_tool_call_error"] ; [+3]
       34 LOADB                            R1 1
       35 RETURN                           R1 1
       36 JUMPIFEQKS                       R0 K17 ["input_token_limit_error"] ; [+27]
       38 JUMPIFEQKS                       R0 K18 ["safety_filter"] ; [+25]
       40 JUMPIFEQKS                       R0 K19 ["quota_exceeded"] ; [+23]
       42 JUMPIFEQKS                       R0 K20 ["too_many_request"] ; [+21]
       44 JUMPIFEQKS                       R0 K21 ["request_failed"] ; [+19]
       46 JUMPIFEQKS                       R0 K22 ["client_error"] ; [+17]
       48 JUMPIFEQKS                       R0 K23 ["prompt_moderated"] ; [+15]
       50 JUMPIFEQKS                       R0 K24 ["external_connection_general_error"] ; [+13]
       52 JUMPIFEQKS                       R0 K25 ["external_connection_quota_exceeded_error"] ; [+11]
       54 JUMPIFEQKS                       R0 K26 ["external_connection_unauthorized_error"] ; [+9]
       56 JUMPIFEQKS                       R0 K27 ["invalid_tool_call_json"] ; [+7]
       58 JUMPIFEQKS                       R0 K28 ["free_trial_exhausted"] ; [+5]
       60 JUMPIFEQKS                       R0 K29 ["daily_limit_reached"] ; [+3]
       62 JUMPIFNOTEQKS                    R0 K30 ["insufficient_robux_balance"] ; [+3]
       64 LOADB                            R1 0
       65 RETURN                           R1 1
       66 GETUPVAL                         R1 0
       67 GETTABLEKS                       R1 R1 K31 ["assertNever"]
       69 MOVE                             R2 R0
       70 CALL                             R1 1 -1
       71 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+3]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+2]
        6 LOADB                            R1 0
        7 RETURN                           R1 1
        8 LOADB                            R1 1
        9 JUMPIFEQKS                       R0 K0 ["external_connection_general_error"] ; [+11]
       11 LOADB                            R1 1
       12 JUMPIFEQKS                       R0 K1 ["external_connection_quota_exceeded_error"] ; [+8]
       14 LOADB                            R1 1
       15 JUMPIFEQKS                       R0 K2 ["external_connection_unauthorized_error"] ; [+5]
       17 JUMPIFEQKS                       R0 K3 ["quota_exceeded"] ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 RETURN                           R1 1

PROTO_4:
        0 JUMPIFEQKS                       R0 K0 ["free_trial_exhausted"] ; [+3]
        2 JUMPIFNOTEQKS                    R0 K1 ["daily_limit_reached"] ; [+3]
        4 LOADB                            R1 1
        5 RETURN                           R1 1
        6 LOADB                            R1 0
        7 JUMPIFNOTEQKS                    R0 K2 ["insufficient_robux_balance"] ; [+5]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantCreditMeteringAdditionalUsage"]
       12 NOT                              R1 R2
       13 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantCreditMeteringAdditionalUsage"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 JUMPIFEQKS                       R0 K1 ["insufficient_robux_balance"] ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["errorType"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 DUPTABLE                         R0 K5 [{"Title", "Continue", "EditApiKeys", "GoToSettings", "BuyRobux"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K6 ["ErrorMessage"]
        3 LOADK                            R4 K0 ["Title"]
        4 NAMECALL                         R1 R1 K7 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["Title"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K6 ["ErrorMessage"]
       11 LOADK                            R4 K1 ["Continue"]
       12 NAMECALL                         R1 R1 K7 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["Continue"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K8 ["SettingsDialog"]
       19 LOADK                            R4 K2 ["EditApiKeys"]
       20 NAMECALL                         R1 R1 K7 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["EditApiKeys"]
       25 GETUPVAL                         R2 1
       26 CALL                             R2 0 1
       27 JUMPIFNOT                        R2 ; [+7]
       28 GETUPVAL                         R1 0
       29 LOADK                            R3 K9 ["CreditMetering"]
       30 LOADK                            R4 K3 ["GoToSettings"]
       31 NAMECALL                         R1 R1 K7 ["getText"]
       33 CALL                             R1 3 1
       34 JUMPIF                           R1 ; [+1]
       35 LOADK                            R1 K10 [""]
       36 SETTABLEKS                       R1 R0 K3 ["GoToSettings"]
       38 GETUPVAL                         R2 1
       39 CALL                             R2 0 1
       40 JUMPIFNOT                        R2 ; [+11]
       41 GETUPVAL                         R2 2
       42 GETTABLEKS                       R2 R2 K11 ["FFlagAssistantCreditMeteringAdditionalUsage"]
       44 JUMPIFNOT                        R2 ; [+7]
       45 GETUPVAL                         R1 0
       46 LOADK                            R3 K9 ["CreditMetering"]
       47 LOADK                            R4 K4 ["BuyRobux"]
       48 NAMECALL                         R1 R1 K7 ["getText"]
       50 CALL                             R1 3 1
       51 JUMPIF                           R1 ; [+1]
       52 LOADK                            R1 K10 [""]
       53 SETTABLEKS                       R1 R0 K4 ["BuyRobux"]
       55 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K1 [{"messageId"}]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["messageId"]
        5 SETTABLEKS                       R2 R1 K0 ["messageId"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["sendMessage"]
        3 DUPTABLE                         R1 K3 [{["text"] = "Continue"}]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["showApiKeys"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["showUsage"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["openBuyRobux"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["showUsage"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+28]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["errorType"]
        6 JUMPIFEQKS                       R1 K1 ["free_trial_exhausted"] ; [+3]
        8 JUMPIFNOTEQKS                    R1 K2 ["daily_limit_reached"] ; [+3]
       10 LOADB                            R0 1
       11 JUMP                             ; [+7]
       12 LOADB                            R0 0
       13 JUMPIFNOTEQKS                    R1 K3 ["insufficient_robux_balance"] ; [+5]
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K4 ["FFlagAssistantCreditMeteringAdditionalUsage"]
       18 NOT                              R0 R2
       19 JUMPIFNOT                        R0 ; [+11]
       20 DUPTABLE                         R0 K9 [{["Text"], ["OnClick"], ["Disabled"] = False}]
       21 GETUPVAL                         R1 3
       22 GETTABLEKS                       R1 R1 K10 ["GoToSettings"]
       24 SETTABLEKS                       R1 R0 K5 ["Text"]
       26 NEWCLOSURE                       R1 P0
       27 CAPTURE                          UPVAL U4
       28 SETTABLEKS                       R1 R0 K6 ["OnClick"]
       30 RETURN                           R0 1
       31 GETUPVAL                         R0 5
       32 GETUPVAL                         R1 1
       33 GETTABLEKS                       R1 R1 K0 ["errorType"]
       35 CALL                             R0 1 1
       36 JUMPIF                           R0 ; [+2]
       37 LOADNIL                          R0
       38 RETURN                           R0 1
       39 DUPTABLE                         R0 K11 [{"Text", "OnClick", "Disabled"}]
       40 GETUPVAL                         R1 3
       41 GETTABLEKS                       R1 R1 K12 ["Continue"]
       43 SETTABLEKS                       R1 R0 K5 ["Text"]
       45 NEWCLOSURE                       R1 P1
       46 CAPTURE                          UPVAL U6
       47 SETTABLEKS                       R1 R0 K6 ["OnClick"]
       49 GETUPVAL                         R2 7
       50 NOT                              R1 R2
       51 SETTABLEKS                       R1 R0 K7 ["Disabled"]
       53 RETURN                           R0 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+27]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantCreditMeteringAdditionalUsage"]
        6 JUMPIFNOT                        R0 ; [+23]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["errorType"]
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantCreditMeteringAdditionalUsage"]
       13 JUMPIFNOT                        R0 ; [+4]
       14 JUMPIFEQKS                       R1 K2 ["insufficient_robux_balance"] ; [+2]
       16 LOADB                            R0 0 +1
       17 LOADB                            R0 1
       18 JUMPIFNOT                        R0 ; [+11]
       19 DUPTABLE                         R0 K7 [{["Text"], ["OnClick"], ["Disabled"] = False}]
       20 GETUPVAL                         R1 3
       21 GETTABLEKS                       R1 R1 K8 ["BuyRobux"]
       23 SETTABLEKS                       R1 R0 K3 ["Text"]
       25 NEWCLOSURE                       R1 P0
       26 CAPTURE                          UPVAL U4
       27 SETTABLEKS                       R1 R0 K4 ["OnClick"]
       29 RETURN                           R0 1
       30 GETUPVAL                         R1 2
       31 GETTABLEKS                       R1 R1 K1 ["errorType"]
       33 GETUPVAL                         R2 5
       34 CALL                             R2 0 1
       35 JUMPIF                           R2 ; [+3]
       36 GETUPVAL                         R2 6
       37 CALL                             R2 0 1
       38 JUMPIFNOT                        R2 ; [+2]
       39 LOADB                            R0 0
       40 JUMP                             ; [+13]
       41 LOADB                            R0 1
       42 JUMPIFEQKS                       R1 K9 ["external_connection_general_error"] ; [+11]
       44 LOADB                            R0 1
       45 JUMPIFEQKS                       R1 K10 ["external_connection_quota_exceeded_error"] ; [+8]
       47 LOADB                            R0 1
       48 JUMPIFEQKS                       R1 K11 ["external_connection_unauthorized_error"] ; [+5]
       50 JUMPIFEQKS                       R1 K12 ["quota_exceeded"] ; [+2]
       52 LOADB                            R0 0 +1
       53 LOADB                            R0 1
       54 JUMPIF                           R0 ; [+2]
       55 LOADNIL                          R0
       56 RETURN                           R0 1
       57 DUPTABLE                         R0 K7 [{["Text"], ["OnClick"], ["Disabled"] = False}]
       58 GETUPVAL                         R1 3
       59 GETTABLEKS                       R1 R1 K13 ["EditApiKeys"]
       61 SETTABLEKS                       R1 R0 K3 ["Text"]
       63 NEWCLOSURE                       R1 P1
       64 CAPTURE                          UPVAL U7
       65 SETTABLEKS                       R1 R0 K4 ["OnClick"]
       67 RETURN                           R0 1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R1 K2 ["inputEnabled"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K0 ["useContext"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K1 ["Context"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 3
       17 CALL                             R4 0 1
       18 GETUPVAL                         R5 4
       19 CALL                             R5 0 1
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R6 R6 K3 ["useMemo"]
       23 NEWCLOSURE                       R7 P0
       24 CAPTURE                          UPVAL U5
       25 CAPTURE                          VAL R0
       26 NEWTABLE                         R8 0 2
       28 GETTABLEKS                       R9 R0 K4 ["errorType"]
       30 GETUPVAL                         R10 6
       31 GETTABLEKS                       R10 R10 K5 ["locale"]
       33 SETLIST                          R8 R9 2 [1]
       35 CALL                             R6 2 1
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K3 ["useMemo"]
       39 DUPCLOSURE                       R8 K6 [PROTO_7]
       40 CAPTURE                          UPVAL U6
       41 CAPTURE                          UPVAL U7
       42 CAPTURE                          UPVAL U8
       43 NEWTABLE                         R9 0 1
       45 GETUPVAL                         R10 6
       46 GETTABLEKS                       R10 R10 K5 ["locale"]
       48 SETLIST                          R9 R10 1 [1]
       50 CALL                             R7 2 1
       51 GETUPVAL                         R8 0
       52 GETTABLEKS                       R8 R8 K7 ["useCallback"]
       54 NEWCLOSURE                       R9 P2
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R0
       57 NEWTABLE                         R10 0 2
       59 GETTABLEKS                       R11 R0 K8 ["messageId"]
       61 MOVE                             R12 R4
       62 SETLIST                          R10 R11 2 [1]
       64 CALL                             R8 2 1
       65 GETUPVAL                         R9 0
       66 GETTABLEKS                       R9 R9 K7 ["useCallback"]
       68 NEWCLOSURE                       R10 P3
       69 CAPTURE                          VAL R0
       70 NEWTABLE                         R11 0 1
       72 GETTABLEKS                       R12 R0 K9 ["sendMessage"]
       74 SETLIST                          R11 R12 1 [1]
       76 CALL                             R9 2 1
       77 GETUPVAL                         R10 0
       78 GETTABLEKS                       R10 R10 K7 ["useCallback"]
       80 NEWCLOSURE                       R11 P4
       81 CAPTURE                          VAL R5
       82 NEWTABLE                         R12 0 1
       84 GETTABLEKS                       R13 R5 K10 ["showApiKeys"]
       86 SETLIST                          R12 R13 1 [1]
       88 CALL                             R10 2 1
       89 GETUPVAL                         R11 0
       90 GETTABLEKS                       R11 R11 K7 ["useCallback"]
       92 NEWCLOSURE                       R12 P5
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R3
       95 NEWTABLE                         R13 0 2
       97 GETTABLEKS                       R14 R5 K11 ["showUsage"]
       99 GETTABLEKS                       R15 R3 K12 ["openBuyRobux"]
      101 SETLIST                          R13 R14 2 [1]
      103 CALL                             R11 2 1
      104 GETUPVAL                         R12 0
      105 GETTABLEKS                       R12 R12 K7 ["useCallback"]
      107 NEWCLOSURE                       R13 P6
      108 CAPTURE                          VAL R5
      109 NEWTABLE                         R14 0 1
      111 GETTABLEKS                       R15 R5 K11 ["showUsage"]
      113 SETLIST                          R14 R15 1 [1]
      115 CALL                             R12 2 1
      116 GETUPVAL                         R13 0
      117 GETTABLEKS                       R13 R13 K3 ["useMemo"]
      119 NEWCLOSURE                       R14 P7
      120 CAPTURE                          UPVAL U7
      121 CAPTURE                          VAL R0
      122 CAPTURE                          UPVAL U8
      123 CAPTURE                          VAL R7
      124 CAPTURE                          VAL R12
      125 CAPTURE                          UPVAL U9
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R2
      128 NEWTABLE                         R15 0 6
      130 MOVE                             R16 R2
      131 MOVE                             R17 R9
      132 MOVE                             R18 R12
      133 GETTABLEKS                       R19 R0 K4 ["errorType"]
      135 GETTABLEKS                       R20 R7 K13 ["Continue"]
      137 GETTABLEKS                       R21 R7 K14 ["GoToSettings"]
      139 SETLIST                          R15 R16 6 [1]
      141 CALL                             R13 2 1
      142 GETUPVAL                         R14 0
      143 GETTABLEKS                       R14 R14 K3 ["useMemo"]
      145 NEWCLOSURE                       R15 P8
      146 CAPTURE                          UPVAL U7
      147 CAPTURE                          UPVAL U8
      148 CAPTURE                          VAL R0
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R11
      151 CAPTURE                          UPVAL U10
      152 CAPTURE                          UPVAL U11
      153 CAPTURE                          VAL R10
      154 NEWTABLE                         R16 0 5
      156 GETTABLEKS                       R17 R0 K4 ["errorType"]
      158 MOVE                             R18 R10
      159 MOVE                             R19 R11
      160 GETTABLEKS                       R20 R7 K15 ["EditApiKeys"]
      162 GETTABLEKS                       R21 R7 K16 ["BuyRobux"]
      164 SETLIST                          R16 R17 5 [1]
      166 CALL                             R14 2 1
      167 GETUPVAL                         R15 12
      168 CALL                             R15 0 1
      169 GETUPVAL                         R16 13
      170 GETUPVAL                         R17 14
      171 DUPTABLE                         R18 K20 [{["tag"] = "auto-xy", ["LayoutOrder"]}]
      172 GETTABLEKS                       R19 R0 K19 ["LayoutOrder"]
      174 SETTABLEKS                       R19 R18 K19 ["LayoutOrder"]
      176 DUPTABLE                         R19 K23 [{"AlertContent", "DialogWidget"}]
      177 GETUPVAL                         R20 13
      178 GETUPVAL                         R21 15
      179 DUPTABLE                         R22 K28 [{"LayoutOrder", "Text", "ButtonContent", "SecondaryButtonContent", "OnClose"}]
      180 MOVE                             R23 R15
      181 CALL                             R23 0 1
      182 SETTABLEKS                       R23 R22 K19 ["LayoutOrder"]
      184 SETTABLEKS                       R6 R22 K24 ["Text"]
      186 SETTABLEKS                       R13 R22 K25 ["ButtonContent"]
      188 SETTABLEKS                       R14 R22 K26 ["SecondaryButtonContent"]
      190 SETTABLEKS                       R8 R22 K27 ["OnClose"]
      192 CALL                             R20 2 1
      193 SETTABLEKS                       R20 R19 K21 ["AlertContent"]
      195 GETTABLEKS                       R22 R0 K4 ["errorType"]
      197 GETUPVAL                         R23 10
      198 CALL                             R23 0 1
      199 JUMPIF                           R23 ; [+3]
      200 GETUPVAL                         R23 11
      201 CALL                             R23 0 1
      202 JUMPIFNOT                        R23 ; [+2]
      203 LOADB                            R21 0
      204 JUMP                             ; [+13]
      205 LOADB                            R21 1
      206 JUMPIFEQKS                       R22 K29 ["external_connection_general_error"] ; [+11]
      208 LOADB                            R21 1
      209 JUMPIFEQKS                       R22 K30 ["external_connection_quota_exceeded_error"] ; [+8]
      211 LOADB                            R21 1
      212 JUMPIFEQKS                       R22 K31 ["external_connection_unauthorized_error"] ; [+5]
      214 JUMPIFEQKS                       R22 K32 ["quota_exceeded"] ; [+2]
      216 LOADB                            R21 0 +1
      217 LOADB                            R21 1
      218 JUMPIF                           R21 ; [+30]
      219 GETUPVAL                         R21 7
      220 CALL                             R21 0 1
      221 JUMPIFNOT                        R21 ; [+30]
      222 GETTABLEKS                       R22 R0 K4 ["errorType"]
      224 JUMPIFEQKS                       R22 K33 ["free_trial_exhausted"] ; [+3]
      226 JUMPIFNOTEQKS                    R22 K34 ["daily_limit_reached"] ; [+3]
      228 LOADB                            R21 1
      229 JUMP                             ; [+7]
      230 LOADB                            R21 0
      231 JUMPIFNOTEQKS                    R22 K35 ["insufficient_robux_balance"] ; [+5]
      233 GETUPVAL                         R23 8
      234 GETTABLEKS                       R23 R23 K36 ["FFlagAssistantCreditMeteringAdditionalUsage"]
      236 NOT                              R21 R23
      237 JUMPIF                           R21 ; [+11]
      238 GETTABLEKS                       R22 R0 K4 ["errorType"]
      240 GETUPVAL                         R21 8
      241 GETTABLEKS                       R21 R21 K36 ["FFlagAssistantCreditMeteringAdditionalUsage"]
      243 JUMPIFNOT                        R21 ; [+4]
      244 JUMPIFEQKS                       R22 K35 ["insufficient_robux_balance"] ; [+2]
      246 LOADB                            R21 0 +1
      247 LOADB                            R21 1
      248 JUMPIFNOT                        R21 ; [+3]
      249 GETTABLEKS                       R20 R5 K37 ["root"]
      251 JUMP                             ; [+1]
      252 LOADNIL                          R20
      253 SETTABLEKS                       R20 R19 K22 ["DialogWidget"]
      255 CALL                             R16 3 -1
      256 RETURN                           R16 -1

PROTO_20:
        0 DUPTABLE                         R1 K2 [{"errorType", "sourceMessageGuid"}]
        1 GETTABLEKS                       R2 R0 K0 ["errorType"]
        3 SETTABLEKS                       R2 R1 K0 ["errorType"]
        5 GETTABLEKS                       R2 R0 K1 ["sourceMessageGuid"]
        7 SETTABLEKS                       R2 R1 K1 ["sourceMessageGuid"]
        9 RETURN                           R1 1

PROTO_21:
        0 DUPTABLE                         R2 K4 [{[1] = "Error", ["errorType"], ["sourceMessageGuid"]}]
        1 GETTABLEKS                       R3 R0 K2 ["errorType"]
        3 JUMPIF                           R3 ; [+5]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K5 ["ClientErrorLiteral"]
        7 GETTABLEKS                       R3 R3 K6 ["ClientError"]
        9 SETTABLEKS                       R3 R2 K2 ["errorType"]
       11 GETTABLEKS                       R3 R0 K3 ["sourceMessageGuid"]
       13 SETTABLEKS                       R3 R2 K3 ["sourceMessageGuid"]
       15 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["AlertContent"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Components"]
       18 GETTABLEKS                       R3 R3 K8 ["Contexts"]
       20 GETTABLEKS                       R3 R3 K9 ["CreditMeteringContext"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K10 ["Flags"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Parent"]
       32 GETTABLEKS                       R5 R5 K12 ["Foundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Components"]
       39 GETTABLEKS                       R6 R6 K8 ["Contexts"]
       41 GETTABLEKS                       R6 R6 K13 ["InputStateContext"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Parent"]
       48 GETTABLEKS                       R7 R7 K14 ["React"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K11 ["Parent"]
       55 GETTABLEKS                       R8 R8 K15 ["ReactUtils"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K16 ["Util"]
       62 GETTABLEKS                       R9 R9 K17 ["Serializer"]
       64 GETTABLEKS                       R9 R9 K18 ["SerializerTypes"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K19 ["Resources"]
       71 GETTABLEKS                       R10 R10 K20 ["Localization"]
       73 GETTABLEKS                       R10 R10 K21 ["Translator"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K22 ["Types"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K23 ["FlagUtils"]
       85 GETTABLEKS                       R12 R12 K24 ["getIsAssistantBuildParityUX"]
       87 CALL                             R11 1 1
       88 GETTABLEKS                       R11 R11 K25 ["get"]
       90 GETIMPORT                        R12 K5 [require]
       92 GETTABLEKS                       R13 R0 K23 ["FlagUtils"]
       94 GETTABLEKS                       R13 R13 K26 ["getIsAssistantUseRemoteService"]
       96 CALL                             R12 1 1
       97 GETTABLEKS                       R12 R12 K25 ["get"]
       99 GETIMPORT                        R13 K5 [require]
      101 GETTABLEKS                       R14 R0 K23 ["FlagUtils"]
      103 GETTABLEKS                       R14 R14 K27 ["getIsCreditMeteringEnabled"]
      105 CALL                             R13 1 1
      106 GETIMPORT                        R14 K5 [require]
      108 GETTABLEKS                       R15 R0 K23 ["FlagUtils"]
      110 GETTABLEKS                       R15 R15 K28 ["getIsCreditMeteringLocalBackend"]
      112 CALL                             R14 1 1
      113 GETTABLEKS                       R14 R14 K25 ["get"]
      115 GETIMPORT                        R15 K5 [require]
      117 GETTABLEKS                       R16 R0 K29 ["Hooks"]
      119 GETTABLEKS                       R16 R16 K30 ["useRemoveMessage"]
      121 CALL                             R15 1 1
      122 GETIMPORT                        R16 K5 [require]
      124 GETTABLEKS                       R17 R0 K29 ["Hooks"]
      126 GETTABLEKS                       R17 R17 K31 ["useSettingsDialog"]
      128 CALL                             R16 1 1
      129 GETTABLEKS                       R17 R4 K32 ["View"]
      131 GETTABLEKS                       R18 R7 K33 ["createNextOrder"]
      133 GETTABLEKS                       R19 R6 K34 ["createElement"]
      135 DUPCLOSURE                       R20 K35 [PROTO_0]
      136 CAPTURE                          VAL R9
      137 DUPCLOSURE                       R21 K36 [PROTO_1]
      138 CAPTURE                          VAL R12
      139 CAPTURE                          VAL R20
      140 CAPTURE                          VAL R11
      141 CAPTURE                          VAL R13
      142 CAPTURE                          VAL R14
      143 CAPTURE                          VAL R9
      144 CAPTURE                          VAL R3
      145 CAPTURE                          VAL R10
      146 DUPCLOSURE                       R22 K37 [PROTO_2]
      147 CAPTURE                          VAL R10
      148 DUPCLOSURE                       R23 K38 [PROTO_3]
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R11
      151 DUPCLOSURE                       R24 K39 [PROTO_4]
      152 CAPTURE                          VAL R3
      153 DUPCLOSURE                       R25 K40 [PROTO_5]
      154 CAPTURE                          VAL R3
      155 DUPCLOSURE                       R26 K41 [PROTO_19]
      156 CAPTURE                          VAL R6
      157 CAPTURE                          VAL R5
      158 CAPTURE                          VAL R2
      159 CAPTURE                          VAL R15
      160 CAPTURE                          VAL R16
      161 CAPTURE                          VAL R21
      162 CAPTURE                          VAL R9
      163 CAPTURE                          VAL R13
      164 CAPTURE                          VAL R3
      165 CAPTURE                          VAL R22
      166 CAPTURE                          VAL R12
      167 CAPTURE                          VAL R11
      168 CAPTURE                          VAL R18
      169 CAPTURE                          VAL R19
      170 CAPTURE                          VAL R17
      171 CAPTURE                          VAL R1
      172 DUPTABLE                         R27 K44 [{"toMeta", "fromMeta"}]
      173 DUPCLOSURE                       R28 K45 [PROTO_20]
      174 SETTABLEKS                       R28 R27 K42 ["toMeta"]
      176 DUPCLOSURE                       R28 K46 [PROTO_21]
      177 CAPTURE                          VAL R10
      178 SETTABLEKS                       R28 R27 K43 ["fromMeta"]
      180 DUPTABLE                         R28 K51 [{["Type"] = "Error", ["ContentWidget"], ["Serialization"]}]
      181 GETTABLEKS                       R29 R6 K52 ["memo"]
      183 MOVE                             R30 R26
      184 CALL                             R29 1 1
      185 SETTABLEKS                       R29 R28 K49 ["ContentWidget"]
      187 SETTABLEKS                       R27 R28 K50 ["Serialization"]
      189 RETURN                           R28 1
