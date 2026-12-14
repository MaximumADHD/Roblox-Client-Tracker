PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+13]
        7 LOADN                            R2 0
        8 JUMPIFNOTLE                      R2 R0 ; [+8]
       10 MODK                             R2 R0 K3 [1]
       11 JUMPIFNOTEQKN                    R2 K4 [0] ; [+5]
       13 DUPTABLE                         R1 K6 [{"assetId"}]
       14 SETTABLEKS                       R0 R1 K5 ["assetId"]
       16 RETURN                           R1 1
       17 LOADNIL                          R1
       18 RETURN                           R1 1
       19 GETIMPORT                        R1 K9 [string.lower]
       21 MOVE                             R2 R0
       22 CALL                             R1 1 1
       23 GETIMPORT                        R2 K11 [string.match]
       25 MOVE                             R3 R1
       26 LOADK                            R4 K12 ["^rbxassetid://(%d+)$"]
       27 CALL                             R2 2 1
       28 JUMPIFEQKNIL                     R2 ; [+10]
       30 DUPTABLE                         R3 K6 [{"assetId"}]
       31 FASTCALL1                        TONUMBER R2 ; [+3]
       32 MOVE                             R5 R2
       33 GETIMPORT                        R4 K14 [tonumber]
       35 CALL                             R4 1 1
       36 SETTABLEKS                       R4 R3 K5 ["assetId"]
       38 RETURN                           R3 1
       39 GETIMPORT                        R3 K11 [string.match]
       41 MOVE                             R4 R1
       42 LOADK                            R5 K15 ["^rbxassetid://(%d+)[?&]version=(%d+)$"]
       43 CALL                             R3 2 2
       44 JUMPIFEQKNIL                     R3 ; [+17]
       46 DUPTABLE                         R5 K17 [{"assetId", "version"}]
       47 FASTCALL1                        TONUMBER R3 ; [+3]
       48 MOVE                             R7 R3
       49 GETIMPORT                        R6 K14 [tonumber]
       51 CALL                             R6 1 1
       52 SETTABLEKS                       R6 R5 K5 ["assetId"]
       54 FASTCALL1                        TONUMBER R4 ; [+3]
       55 MOVE                             R7 R4
       56 GETIMPORT                        R6 K14 [tonumber]
       58 CALL                             R6 1 1
       59 SETTABLEKS                       R6 R5 K16 ["version"]
       61 RETURN                           R5 1
       62 LOADNIL                          R5
       63 RETURN                           R5 1

PROTO_1:
        0 JUMPIFEQKNIL                     R1 ; [+8]
        2 GETIMPORT                        R2 K2 [string.format]
        4 LOADK                            R3 K3 ["rbxassetid://%d&version=%d"]
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R2 3 -1
        8 RETURN                           R2 -1
        9 GETIMPORT                        R2 K2 [string.format]
       11 LOADK                            R3 K4 ["rbxassetid://%d"]
       12 MOVE                             R4 R0
       13 CALL                             R2 2 -1
       14 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getAssetIdAndVersion"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+8]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["buildContentId"]
        9 GETTABLEKS                       R4 R2 K2 ["assetId"]
       11 MOVE                             R5 R1
       12 CALL                             R3 2 1
       13 RETURN                           R3 1
       14 LOADNIL                          R3
       15 RETURN                           R3 1

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+16]
        1 GETTABLEKS                       R2 R0 K0 ["status"]
        3 JUMPIFNOTEQKS                    R2 K1 ["ok"] ; [+13]
        5 GETTABLEKS                       R3 R0 K2 ["versions"]
        7 LENGTH                           R2 R3
        8 LOADN                            R3 0
        9 JUMPIFNOTLT                      R3 R2 ; [+7]
       11 GETTABLEKS                       R2 R0 K2 ["versions"]
       13 GETTABLEN                        R1 R2 1
       14 GETTABLEKS                       R1 R1 K3 ["number"]
       16 RETURN                           R1 1
       17 LOADNIL                          R1
       18 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Types"]
       11 CALL                             R1 1 1
       12 NEWTABLE                         R2 4 0
       14 DUPCLOSURE                       R3 K7 [PROTO_0]
       15 SETTABLEKS                       R3 R2 K8 ["getAssetIdAndVersion"]
       17 DUPCLOSURE                       R3 K9 [PROTO_1]
       18 SETTABLEKS                       R3 R2 K10 ["buildContentId"]
       20 DUPCLOSURE                       R3 K11 [PROTO_2]
       21 CAPTURE                          VAL R2
       22 SETTABLEKS                       R3 R2 K12 ["withVersion"]
       24 DUPCLOSURE                       R3 K13 [PROTO_3]
       25 SETTABLEKS                       R3 R2 K14 ["getNewestVersion"]
       27 RETURN                           R2 1
