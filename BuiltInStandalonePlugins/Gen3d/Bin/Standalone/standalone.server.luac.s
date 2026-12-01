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
       15 GETTABLEKS                       R3 R1 K10 ["Bin"]
       17 GETTABLEKS                       R3 R3 K11 ["Common"]
       19 GETTABLEKS                       R3 R3 K12 ["defineLuaFlags"]
       21 CALL                             R2 1 1
       22 GETTABLEKS                       R3 R2 K13 ["getFFlagEnableTextureGenStudio"]
       24 CALL                             R3 0 1
       25 JUMPIF                           R3 ; [+1]
       26 RETURN                           R0 0
       27 GETIMPORT                        R3 K9 [require]
       29 GETTABLEKS                       R4 R1 K14 ["Packages"]
       31 GETTABLEKS                       R4 R4 K15 ["TestLoader"]
       33 CALL                             R3 1 1
       34 GETTABLEKS                       R4 R3 K16 ["isCli"]
       36 CALL                             R4 0 1
       37 JUMPIFNOT                        R4 ; [+5]
       38 GETIMPORT                        R4 K18 [error]
       40 LOADK                            R5 K19 ["roblox-cli should not be loading standalone plugins"]
       41 CALL                             R4 1 0
       42 RETURN                           R0 0
       43 GETIMPORT                        R4 K9 [require]
       45 GETTABLEKS                       R5 R1 K10 ["Bin"]
       47 GETTABLEKS                       R5 R5 K11 ["Common"]
       49 GETTABLEKS                       R5 R5 K20 ["pluginType"]
       51 CALL                             R4 1 1
       52 GETTABLEKS                       R5 R4 K21 ["get"]
       54 CALL                             R5 0 1
       55 GETTABLEKS                       R6 R4 K22 ["Standalone"]
       57 JUMPIFEQ                         R5 R6 ; [+2]
       59 RETURN                           R0 0
       60 LOADK                            R7 K23 ["Gen3dLoaded"]
       61 LOADK                            R8 K24 ["true"]
       62 NAMECALL                         R5 R0 K25 ["SetItem"]
       64 CALL                             R5 3 0
       65 GETIMPORT                        R5 K27 [plugin]
       67 LOADK                            R7 K28 ["Opened"]
       68 NAMECALL                         R5 R5 K29 ["Invoke"]
       70 CALL                             R5 2 0
       71 GETIMPORT                        R5 K9 [require]
       73 GETTABLEKS                       R6 R1 K10 ["Bin"]
       75 GETTABLEKS                       R6 R6 K11 ["Common"]
       77 GETTABLEKS                       R6 R6 K30 ["StudioNetworking"]
       79 CALL                             R5 1 1
       80 GETTABLEKS                       R6 R5 K31 ["create"]
       82 DUPTABLE                         R7 K37 [{["plugin"], ["isGuest"] = True, ["isHost"] = False, ["useSuspendOverride"] = True}]
       83 GETIMPORT                        R8 K27 [plugin]
       85 SETTABLEKS                       R8 R7 K26 ["plugin"]
       87 CALL                             R6 1 0
       88 GETIMPORT                        R6 K27 [plugin]
       90 GETTABLEKS                       R6 R6 K38 ["Unloading"]
       92 DUPCLOSURE                       R8 K39 [PROTO_0]
       93 CAPTURE                          VAL R5
       94 NAMECALL                         R6 R6 K40 ["Connect"]
       96 CALL                             R6 2 0
       97 GETIMPORT                        R6 K9 [require]
       99 GETTABLEKS                       R7 R1 K41 ["Src"]
      101 GETTABLEKS                       R7 R7 K42 ["Guest"]
      103 GETTABLEKS                       R7 R7 K43 ["GuestEnvironmentStore"]
      105 CALL                             R6 1 1
      106 GETIMPORT                        R7 K9 [require]
      108 GETTABLEKS                       R8 R1 K41 ["Src"]
      110 GETTABLEKS                       R8 R8 K42 ["Guest"]
      112 GETTABLEKS                       R8 R8 K44 ["createStudioEnvironment"]
      114 CALL                             R7 1 1
      115 MOVE                             R8 R7
      116 GETIMPORT                        R9 K27 [plugin]
      118 CALL                             R8 1 1
      119 GETTABLEKS                       R9 R6 K45 ["set"]
      121 MOVE                             R10 R8
      122 CALL                             R9 1 0
      123 GETIMPORT                        R9 K9 [require]
      125 GETTABLEKS                       R10 R1 K10 ["Bin"]
      127 GETTABLEKS                       R10 R10 K11 ["Common"]
      129 GETTABLEKS                       R10 R10 K46 ["setup"]
      131 CALL                             R9 1 1
      132 GETIMPORT                        R10 K9 [require]
      134 GETTABLEKS                       R11 R1 K10 ["Bin"]
      136 GETTABLEKS                       R11 R11 K11 ["Common"]
      138 GETTABLEKS                       R11 R11 K47 ["setupMain"]
      140 CALL                             R10 1 1
      141 MOVE                             R11 R9
      142 GETIMPORT                        R12 K27 [plugin]
      144 MOVE                             R13 R10
      145 CALL                             R11 2 0
      146 RETURN                           R0 0
