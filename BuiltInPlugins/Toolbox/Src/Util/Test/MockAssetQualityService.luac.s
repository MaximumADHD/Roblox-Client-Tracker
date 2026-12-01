PROTO_0:
        0 DUPTABLE                         R1 K1 [{"bundleUploadParts"}]
        1 NEWTABLE                         R2 0 0
        3 SETTABLEKS                       R2 R1 K0 ["bundleUploadParts"]
        5 GETUPVAL                         R2 0
        6 FASTCALL2                        SETMETATABLE R1 R2 ; [+3]
        8 GETIMPORT                        R0 K3 [setmetatable]
       10 CALL                             R0 2 1
       11 RETURN                           R0 1

PROTO_1:
        0 NEWTABLE                         R5 0 0
        2 MOVE                             R6 R2
        3 LOADNIL                          R7
        4 LOADNIL                          R8
        5 FORGPREP                         R6
        6 DUPTABLE                         R13 K2 [{"assetTypeId", "validationData"}]
        7 SETTABLEKS                       R10 R13 K0 ["assetTypeId"]
        9 DUPTABLE                         R14 K5 [{["pass"] = True}]
       10 SETTABLEKS                       R14 R13 K1 ["validationData"]
       12 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       14 MOVE                             R12 R5
       15 GETIMPORT                        R11 K8 [table.insert]
       17 CALL                             R11 2 0
       18 FORGLOOP                         R6 2 ; [-13]
       20 DUPTABLE                         R6 K11 [{"assetResults", "jobResults"}]
       21 SETTABLEKS                       R5 R6 K9 ["assetResults"]
       23 NEWTABLE                         R7 0 0
       25 SETTABLEKS                       R7 R6 K10 ["jobResults"]
       27 RETURN                           R6 1

PROTO_2:
        0 NAMECALL                         R2 R1 K0 ["Clone"]
        2 CALL                             R2 1 -1
        3 RETURN                           R2 -1

PROTO_3:
        0 GETTABLEKS                       R3 R0 K0 ["bundleUploadParts"]
        2 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 8 0
        3 SETTABLEKS                       R0 R0 K0 ["__index"]
        5 DUPCLOSURE                       R1 K1 [PROTO_0]
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R1 R0 K2 ["new"]
        9 DUPCLOSURE                       R1 K3 [PROTO_1]
       10 SETTABLEKS                       R1 R0 K4 ["ValidateForUploadAsync"]
       12 DUPCLOSURE                       R1 K5 [PROTO_2]
       13 SETTABLEKS                       R1 R0 K6 ["CloneAndFixUpForUpload"]
       15 DUPCLOSURE                       R1 K7 [PROTO_3]
       16 SETTABLEKS                       R1 R0 K8 ["GetBundleUploadParts"]
       18 RETURN                           R0 1
