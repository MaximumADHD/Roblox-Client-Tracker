PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+3]
        7 LOADB                            R1 0
        8 RETURN                           R1 1
        9 GETUPVAL                         R1 0
       10 CALL                             R1 0 1
       11 GETUPVAL                         R2 1
       12 JUMPIFEQ                         R1 R2 ; [+21]
       14 NEWTABLE                         R2 0 0
       16 SETUPVAL                         R2 2
       17 GETIMPORT                        R2 K4 [string.gmatch]
       19 MOVE                             R3 R1
       20 LOADK                            R4 K5 ["[^,]+"]
       21 CALL                             R2 2 3
       22 FORGPREP                         R2
       23 GETUPVAL                         R7 2
       24 GETIMPORT                        R8 K7 [string.match]
       26 MOVE                             R9 R5
       27 LOADK                            R10 K8 ["^%s*(.-)%s*$"]
       28 CALL                             R8 2 1
       29 LOADB                            R9 1
       30 SETTABLE                         R9 R7 R8
       31 FORGLOOP                         R2 1 ; [-9]
       33 SETUPVAL                         R1 1
       34 GETUPVAL                         R4 2
       35 GETTABLE                         R3 R4 R0
       36 JUMPIFEQKB                       R3 TRUE ; [+2]
       38 LOADB                            R2 0 +1
       39 LOADB                            R2 1
       40 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Flags"]
       20 GETTABLEKS                       R3 R3 K9 ["getFStringAmrAddToProjectAssetTypes"]
       22 CALL                             R2 1 1
       23 NEWTABLE                         R3 1 0
       25 LOADNIL                          R4
       26 NEWTABLE                         R5 0 0
       28 NEWCLOSURE                       R6 P0
       29 CAPTURE                          VAL R2
       30 CAPTURE                          REF R4
       31 CAPTURE                          REF R5
       32 SETTABLEKS                       R6 R3 K10 ["includes"]
       34 CLOSEUPVALS                      R4
       35 RETURN                           R3 1
