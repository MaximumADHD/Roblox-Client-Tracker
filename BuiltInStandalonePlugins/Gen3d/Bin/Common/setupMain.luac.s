PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["unmount"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R3 K1 [require]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K2 ["Packages"]
        5 GETTABLEKS                       R4 R4 K3 ["React"]
        7 CALL                             R3 1 1
        8 GETIMPORT                        R4 K1 [require]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K2 ["Packages"]
       13 GETTABLEKS                       R5 R5 K4 ["ReactRoblox"]
       15 CALL                             R4 1 1
       16 GETIMPORT                        R5 K1 [require]
       18 GETUPVAL                         R6 0
       19 GETTABLEKS                       R6 R6 K5 ["Src"]
       21 GETTABLEKS                       R6 R6 K6 ["Standalone"]
       23 GETTABLEKS                       R6 R6 K7 ["StandaloneModel"]
       25 CALL                             R5 1 1
       26 GETIMPORT                        R6 K1 [require]
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K5 ["Src"]
       31 GETTABLEKS                       R7 R7 K6 ["Standalone"]
       33 GETTABLEKS                       R7 R7 K8 ["SceneGenModel"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K1 [require]
       38 GETUPVAL                         R8 0
       39 GETTABLEKS                       R8 R8 K5 ["Src"]
       41 GETTABLEKS                       R8 R8 K6 ["Standalone"]
       43 GETTABLEKS                       R8 R8 K9 ["MeshGenModel"]
       45 CALL                             R7 1 1
       46 GETUPVAL                         R8 1
       47 GETTABLEKS                       R8 R8 K10 ["tryGet"]
       49 CALL                             R8 0 1
       50 GETTABLEKS                       R9 R1 K11 ["actionTriggeredSignals"]
       52 JUMPIF                           R9 ; [+2]
       53 NEWTABLE                         R9 0 0
       55 DUPTABLE                         R10 K13 [{"Texture"}]
       56 GETTABLEKS                       R11 R3 K14 ["createElement"]
       58 MOVE                             R12 R5
       59 DUPTABLE                         R13 K19 [{"Plugin", "PluginLoaderContext", "ToggleActionTriggered", "Networking"}]
       60 SETTABLEKS                       R0 R13 K15 ["Plugin"]
       62 GETUPVAL                         R15 2
       63 GETTABLEKS                       R15 R15 K20 ["getFFlagGen3dUseActionsDirectly"]
       65 CALL                             R15 0 1
       66 JUMPIFNOT                        R15 ; [+2]
       67 LOADNIL                          R14
       68 JUMP                             ; [+1]
       69 MOVE                             R14 R1
       70 SETTABLEKS                       R14 R13 K16 ["PluginLoaderContext"]
       72 GETUPVAL                         R15 2
       73 GETTABLEKS                       R15 R15 K20 ["getFFlagGen3dUseActionsDirectly"]
       75 CALL                             R15 0 1
       76 JUMPIFNOT                        R15 ; [+4]
       77 GETTABLEKS                       R15 R2 K21 ["Toggle"]
       79 GETTABLE                         R14 R9 R15
       80 JUMP                             ; [+1]
       81 LOADNIL                          R14
       82 SETTABLEKS                       R14 R13 K17 ["ToggleActionTriggered"]
       84 SETTABLEKS                       R8 R13 K18 ["Networking"]
       86 CALL                             R11 2 1
       87 SETTABLEKS                       R11 R10 K12 ["Texture"]
       89 GETTABLEKS                       R11 R3 K14 ["createElement"]
       91 MOVE                             R12 R6
       92 DUPTABLE                         R13 K19 [{"Plugin", "PluginLoaderContext", "ToggleActionTriggered", "Networking"}]
       93 SETTABLEKS                       R0 R13 K15 ["Plugin"]
       95 GETUPVAL                         R15 2
       96 GETTABLEKS                       R15 R15 K20 ["getFFlagGen3dUseActionsDirectly"]
       98 CALL                             R15 0 1
       99 JUMPIFNOT                        R15 ; [+2]
      100 LOADNIL                          R14
      101 JUMP                             ; [+1]
      102 MOVE                             R14 R1
      103 SETTABLEKS                       R14 R13 K16 ["PluginLoaderContext"]
      105 GETUPVAL                         R15 2
      106 GETTABLEKS                       R15 R15 K20 ["getFFlagGen3dUseActionsDirectly"]
      108 CALL                             R15 0 1
      109 JUMPIFNOT                        R15 ; [+4]
      110 GETTABLEKS                       R15 R2 K22 ["ToggleSceneGen"]
      112 GETTABLE                         R14 R9 R15
      113 JUMP                             ; [+1]
      114 LOADNIL                          R14
      115 SETTABLEKS                       R14 R13 K17 ["ToggleActionTriggered"]
      117 SETTABLEKS                       R8 R13 K18 ["Networking"]
      119 CALL                             R11 2 1
      120 SETTABLEKS                       R11 R10 K23 ["SceneGen"]
      122 GETUPVAL                         R12 2
      123 GETTABLEKS                       R12 R12 K20 ["getFFlagGen3dUseActionsDirectly"]
      125 CALL                             R12 0 1
      126 JUMPIFNOT                        R12 ; [+4]
      127 GETTABLEKS                       R12 R2 K24 ["Generate"]
      129 GETTABLE                         R11 R9 R12
      130 JUMP                             ; [+1]
      131 LOADNIL                          R11
      132 GETUPVAL                         R12 2
      133 GETTABLEKS                       R12 R12 K25 ["getFFlagGen3dMeshGen"]
      135 CALL                             R12 0 1
      136 JUMPIFNOT                        R12 ; [+14]
      137 JUMPIFNOT                        R11 ; [+13]
      138 GETTABLEKS                       R12 R3 K14 ["createElement"]
      140 MOVE                             R13 R7
      141 DUPTABLE                         R14 K27 [{"Plugin", "MeshGenActionTriggered", "Networking"}]
      142 SETTABLEKS                       R0 R14 K15 ["Plugin"]
      144 SETTABLEKS                       R11 R14 K26 ["MeshGenActionTriggered"]
      146 SETTABLEKS                       R8 R14 K18 ["Networking"]
      148 CALL                             R12 2 1
      149 SETTABLEKS                       R12 R10 K28 ["MeshGen"]
      151 GETTABLEKS                       R12 R3 K14 ["createElement"]
      153 GETTABLEKS                       R13 R3 K29 ["Fragment"]
      155 LOADNIL                          R14
      156 MOVE                             R15 R10
      157 CALL                             R12 3 1
      158 GETIMPORT                        R13 K32 [Instance.new]
      160 LOADK                            R14 K33 ["Frame"]
      161 CALL                             R13 1 1
      162 GETTABLEKS                       R14 R4 K34 ["createRoot"]
      164 MOVE                             R15 R13
      165 CALL                             R14 1 1
      166 MOVE                             R17 R12
      167 NAMECALL                         R15 R14 K35 ["render"]
      169 CALL                             R15 2 0
      170 GETTABLEKS                       R15 R0 K36 ["Unloading"]
      172 NEWCLOSURE                       R17 P0
      173 CAPTURE                          VAL R14
      174 NAMECALL                         R15 R15 K37 ["Connect"]
      176 CALL                             R15 2 0
      177 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["PluginLoader"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Bin"]
       18 GETTABLEKS                       R3 R3 K9 ["Common"]
       20 GETTABLEKS                       R3 R3 K10 ["StudioNetworking"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Bin"]
       27 GETTABLEKS                       R4 R4 K9 ["Common"]
       29 GETTABLEKS                       R4 R4 K11 ["defineLuaFlags"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K12 [PROTO_1]
       33 CAPTURE                          VAL R0
       34 CAPTURE                          VAL R2
       35 CAPTURE                          VAL R3
       36 RETURN                           R4 1
