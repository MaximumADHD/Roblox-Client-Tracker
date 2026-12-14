PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["value"]
        3 JUMPIFEQKNIL                     R0 ; [+5]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["value"]
        8 RETURN                           R0 1
        9 GETIMPORT                        R1 K2 [game]
       11 LOADK                            R3 K3 ["EnableCreateAssetAsyncPluginPermissions"]
       12 NAMECALL                         R1 R1 K4 ["GetEngineFeature"]
       14 CALL                             R1 2 1
       15 JUMPIFEQKB                       R1 TRUE ; [+2]
       17 LOADB                            R0 0 +1
       18 LOADB                            R0 1
       19 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["AssetCreateUpdatePermissionsOverride"]
        9 CALL                             R0 1 1
       10 DUPCLOSURE                       R1 K6 [PROTO_0]
       11 CAPTURE                          VAL R0
       12 RETURN                           R1 1
