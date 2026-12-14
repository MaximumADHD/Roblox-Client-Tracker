PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 JUMPIFNOTEQ                      R4 R0 ; [+2]
        6 RETURN                           R4 1
        7 FORGLOOP                         R1 1 ; [-4]
        9 LOADNIL                          R1
       10 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 DUPTABLE                         R2 K16 [{"INVALID_INPUT", "QUOTA_EXCEEDED", "MODERATION_BLOCKED", "NODE_BUSY", "TIMEOUT", "STAGE_FAILED", "INTERNAL_ERROR", "REFERENCE_IMAGE_UPLOAD_FAILED"}]
       15 DUPTABLE                         R3 K21 [{["messageKey"] = "ErrorInvalidInput", ["retryable"] = False}]
       16 SETTABLEKS                       R3 R2 K8 ["INVALID_INPUT"]
       18 DUPTABLE                         R3 K23 [{["messageKey"] = "ErrorQuotaExceeded", ["retryable"] = False}]
       19 SETTABLEKS                       R3 R2 K9 ["QUOTA_EXCEEDED"]
       21 DUPTABLE                         R3 K25 [{["messageKey"] = "ErrorModerationBlocked", ["retryable"] = False}]
       22 SETTABLEKS                       R3 R2 K10 ["MODERATION_BLOCKED"]
       24 DUPTABLE                         R3 K28 [{["messageKey"] = "ErrorNodeBusy", ["retryable"] = True}]
       25 SETTABLEKS                       R3 R2 K11 ["NODE_BUSY"]
       27 DUPTABLE                         R3 K30 [{["messageKey"] = "ErrorTimeout", ["retryable"] = True}]
       28 SETTABLEKS                       R3 R2 K12 ["TIMEOUT"]
       30 DUPTABLE                         R3 K32 [{["messageKey"] = "ErrorStageFailed", ["retryable"] = True}]
       31 SETTABLEKS                       R3 R2 K13 ["STAGE_FAILED"]
       33 DUPTABLE                         R3 K34 [{["messageKey"] = "ErrorGenerationFailed", ["retryable"] = True}]
       34 SETTABLEKS                       R3 R2 K14 ["INTERNAL_ERROR"]
       36 DUPTABLE                         R3 K36 [{["messageKey"] = "ErrorReferenceImageUpload", ["retryable"] = True}]
       37 SETTABLEKS                       R3 R2 K15 ["REFERENCE_IMAGE_UPLOAD_FAILED"]
       39 DUPTABLE                         R3 K38 [{"byCode"}]
       40 SETTABLEKS                       R2 R3 K37 ["byCode"]
       42 DUPCLOSURE                       R4 K39 [PROTO_0]
       43 CAPTURE                          VAL R2
       44 SETTABLEKS                       R4 R3 K40 ["classify"]
       46 RETURN                           R3 1
