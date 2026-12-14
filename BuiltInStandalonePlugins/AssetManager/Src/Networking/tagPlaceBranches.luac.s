PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["KnownBranchSourcePlaceIds"]
        2 JUMPIF                           R4 ; [+2]
        3 NEWTABLE                         R4 0 0
        5 SETTABLEKS                       R4 R0 K0 ["KnownBranchSourcePlaceIds"]
        7 NEWTABLE                         R5 0 0
        9 MOVE                             R6 R1
       10 LOADNIL                          R7
       11 LOADNIL                          R8
       12 FORGPREP                         R6
       13 GETTABLEKS                       R12 R10 K1 ["AssetId"]
       15 GETTABLE                         R11 R4 R12
       16 JUMPIFNOTEQKNIL                  R11 ; [+9]
       18 GETTABLEKS                       R13 R10 K1 ["AssetId"]
       20 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       22 MOVE                             R12 R5
       23 GETIMPORT                        R11 K4 [table.insert]
       25 CALL                             R11 2 0
       26 FORGLOOP                         R6 2 ; [-14]
       28 LENGTH                           R6 R5
       29 LOADN                            R7 0
       30 JUMPIFNOTLT                      R7 R6 ; [+36]
       32 GETUPVAL                         R7 0
       33 GETTABLEKS                       R7 R7 K5 ["fetchBranchesForPlacesAsync"]
       35 MOVE                             R8 R2
       36 JUMPIF                           R8 ; [+1]
       37 GETTABLEN                        R8 R5 1
       38 MOVE                             R9 R5
       39 MOVE                             R10 R3
       40 FASTPCALL                        pcall 4 ; [+2]
       41 GETIMPORT                        R6 K7 [pcall]
       43 CALL                             R6 4 3
       44 JUMPIFNOT                        R6 ; [+11]
       45 JUMPIFNOT                        R7 ; [+10]
       46 MOVE                             R9 R8
       47 LOADNIL                          R10
       48 LOADNIL                          R11
       49 FORGPREP                         R9
       50 GETTABLEKS                       R14 R13 K8 ["sourcePlaceId"]
       52 SETTABLE                         R14 R4 R12
       53 FORGLOOP                         R9 2 ; [-4]
       55 JUMP                             ; [+11]
       56 GETUPVAL                         R9 1
       57 LOADK                            R10 K9 ["Failed to fetch place branches: %*"]
       58 JUMPIFNOT                        R6 ; [+2]
       59 MOVE                             R12 R8
       60 JUMP                             ; [+1]
       61 MOVE                             R12 R7
       62 NAMECALL                         R10 R10 K10 ["format"]
       64 CALL                             R10 2 1
       65 LOADK                            R11 K11 ["WARN"]
       66 CALL                             R9 2 0
       67 MOVE                             R6 R3
       68 CALL                             R6 0 1
       69 JUMPIF                           R6 ; [+1]
       70 RETURN                           R0 0
       71 MOVE                             R6 R1
       72 LOADNIL                          R7
       73 LOADNIL                          R8
       74 FORGPREP                         R6
       75 GETTABLEKS                       R12 R10 K1 ["AssetId"]
       77 GETTABLE                         R11 R4 R12
       78 SETTABLEKS                       R11 R10 K12 ["BranchSourcePlaceId"]
       80 FORGLOOP                         R6 2 ; [-6]
       82 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["PlaceBranches"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["logIfDebug"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K12 [PROTO_0]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 RETURN                           R4 1
