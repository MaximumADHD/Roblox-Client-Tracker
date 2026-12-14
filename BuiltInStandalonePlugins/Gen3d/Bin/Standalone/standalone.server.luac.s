PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["MemStorageService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["TestLoader"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R2 K12 ["isCli"]
       22 CALL                             R3 0 1
       23 JUMPIFNOT                        R3 ; [+5]
       24 GETIMPORT                        R3 K14 [error]
       26 LOADK                            R4 K15 ["roblox-cli should not be loading standalone plugins"]
       27 CALL                             R3 1 0
       28 RETURN                           R0 0
       29 GETIMPORT                        R3 K9 [require]
       31 GETTABLEKS                       R4 R1 K16 ["Bin"]
       33 GETTABLEKS                       R4 R4 K17 ["Common"]
       35 GETTABLEKS                       R4 R4 K18 ["pluginType"]
       37 CALL                             R3 1 1
       38 GETTABLEKS                       R4 R3 K19 ["get"]
       40 CALL                             R4 0 1
       41 GETTABLEKS                       R5 R3 K20 ["Standalone"]
       43 JUMPIFEQ                         R4 R5 ; [+2]
       45 RETURN                           R0 0
       46 LOADK                            R6 K21 ["Gen3dLoaded"]
       47 LOADK                            R7 K22 ["true"]
       48 NAMECALL                         R4 R0 K23 ["SetItem"]
       50 CALL                             R4 3 0
       51 GETIMPORT                        R4 K25 [plugin]
       53 LOADK                            R6 K26 ["Opened"]
       54 NAMECALL                         R4 R4 K27 ["Invoke"]
       56 CALL                             R4 2 0
       57 GETIMPORT                        R4 K9 [require]
       59 GETTABLEKS                       R5 R1 K16 ["Bin"]
       61 GETTABLEKS                       R5 R5 K17 ["Common"]
       63 GETTABLEKS                       R5 R5 K28 ["StudioNetworking"]
       65 CALL                             R4 1 1
       66 GETTABLEKS                       R5 R4 K29 ["create"]
       68 DUPTABLE                         R6 K35 [{["plugin"], ["isGuest"] = True, ["isHost"] = False, ["useSuspendOverride"] = True}]
       69 GETIMPORT                        R7 K25 [plugin]
       71 SETTABLEKS                       R7 R6 K24 ["plugin"]
       73 CALL                             R5 1 0
       74 GETIMPORT                        R5 K25 [plugin]
       76 GETTABLEKS                       R5 R5 K36 ["Unloading"]
       78 DUPCLOSURE                       R7 K37 [PROTO_0]
       79 CAPTURE                          VAL R4
       80 NAMECALL                         R5 R5 K38 ["Connect"]
       82 CALL                             R5 2 0
       83 GETIMPORT                        R5 K9 [require]
       85 GETTABLEKS                       R6 R1 K39 ["Src"]
       87 GETTABLEKS                       R6 R6 K40 ["Guest"]
       89 GETTABLEKS                       R6 R6 K41 ["GuestEnvironmentStore"]
       91 CALL                             R5 1 1
       92 GETIMPORT                        R6 K9 [require]
       94 GETTABLEKS                       R7 R1 K39 ["Src"]
       96 GETTABLEKS                       R7 R7 K40 ["Guest"]
       98 GETTABLEKS                       R7 R7 K42 ["createStudioEnvironment"]
      100 CALL                             R6 1 1
      101 MOVE                             R7 R6
      102 GETIMPORT                        R8 K25 [plugin]
      104 CALL                             R7 1 1
      105 GETTABLEKS                       R8 R5 K43 ["set"]
      107 MOVE                             R9 R7
      108 CALL                             R8 1 0
      109 GETIMPORT                        R8 K9 [require]
      111 GETTABLEKS                       R9 R1 K16 ["Bin"]
      113 GETTABLEKS                       R9 R9 K17 ["Common"]
      115 GETTABLEKS                       R9 R9 K44 ["setup"]
      117 CALL                             R8 1 1
      118 GETIMPORT                        R9 K9 [require]
      120 GETTABLEKS                       R10 R1 K16 ["Bin"]
      122 GETTABLEKS                       R10 R10 K17 ["Common"]
      124 GETTABLEKS                       R10 R10 K45 ["setupMain"]
      126 CALL                             R9 1 1
      127 MOVE                             R10 R8
      128 GETIMPORT                        R11 K25 [plugin]
      130 MOVE                             R12 R9
      131 CALL                             R10 2 0
      132 RETURN                           R0 0
