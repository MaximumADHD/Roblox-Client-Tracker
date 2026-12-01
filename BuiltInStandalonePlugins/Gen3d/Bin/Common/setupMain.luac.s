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
       89 GETUPVAL                         R11 2
       90 GETTABLEKS                       R11 R11 K22 ["getFFlagGen3dSceneGenSurface"]
       92 CALL                             R11 0 1
       93 JUMPIFNOT                        R11 ; [+33]
       94 GETTABLEKS                       R11 R3 K14 ["createElement"]
       96 MOVE                             R12 R6
       97 DUPTABLE                         R13 K19 [{"Plugin", "PluginLoaderContext", "ToggleActionTriggered", "Networking"}]
       98 SETTABLEKS                       R0 R13 K15 ["Plugin"]
      100 GETUPVAL                         R15 2
      101 GETTABLEKS                       R15 R15 K20 ["getFFlagGen3dUseActionsDirectly"]
      103 CALL                             R15 0 1
      104 JUMPIFNOT                        R15 ; [+2]
      105 LOADNIL                          R14
      106 JUMP                             ; [+1]
      107 MOVE                             R14 R1
      108 SETTABLEKS                       R14 R13 K16 ["PluginLoaderContext"]
      110 GETUPVAL                         R15 2
      111 GETTABLEKS                       R15 R15 K20 ["getFFlagGen3dUseActionsDirectly"]
      113 CALL                             R15 0 1
      114 JUMPIFNOT                        R15 ; [+4]
      115 GETTABLEKS                       R15 R2 K23 ["ToggleSceneGen"]
      117 GETTABLE                         R14 R9 R15
      118 JUMP                             ; [+1]
      119 LOADNIL                          R14
      120 SETTABLEKS                       R14 R13 K17 ["ToggleActionTriggered"]
      122 SETTABLEKS                       R8 R13 K18 ["Networking"]
      124 CALL                             R11 2 1
      125 SETTABLEKS                       R11 R10 K24 ["SceneGen"]
      127 GETUPVAL                         R12 2
      128 GETTABLEKS                       R12 R12 K20 ["getFFlagGen3dUseActionsDirectly"]
      130 CALL                             R12 0 1
      131 JUMPIFNOT                        R12 ; [+4]
      132 GETTABLEKS                       R12 R2 K25 ["Generate"]
      134 GETTABLE                         R11 R9 R12
      135 JUMP                             ; [+1]
      136 LOADNIL                          R11
      137 GETUPVAL                         R12 2
      138 GETTABLEKS                       R12 R12 K26 ["getFFlagGen3dMeshGen"]
      140 CALL                             R12 0 1
      141 JUMPIFNOT                        R12 ; [+14]
      142 JUMPIFNOT                        R11 ; [+13]
      143 GETTABLEKS                       R12 R3 K14 ["createElement"]
      145 MOVE                             R13 R7
      146 DUPTABLE                         R14 K28 [{"Plugin", "MeshGenActionTriggered", "Networking"}]
      147 SETTABLEKS                       R0 R14 K15 ["Plugin"]
      149 SETTABLEKS                       R11 R14 K27 ["MeshGenActionTriggered"]
      151 SETTABLEKS                       R8 R14 K18 ["Networking"]
      153 CALL                             R12 2 1
      154 SETTABLEKS                       R12 R10 K29 ["MeshGen"]
      156 GETTABLEKS                       R12 R3 K14 ["createElement"]
      158 GETTABLEKS                       R13 R3 K30 ["Fragment"]
      160 LOADNIL                          R14
      161 MOVE                             R15 R10
      162 CALL                             R12 3 1
      163 GETIMPORT                        R13 K33 [Instance.new]
      165 LOADK                            R14 K34 ["Frame"]
      166 CALL                             R13 1 1
      167 GETTABLEKS                       R14 R4 K35 ["createRoot"]
      169 MOVE                             R15 R13
      170 CALL                             R14 1 1
      171 MOVE                             R17 R12
      172 NAMECALL                         R15 R14 K36 ["render"]
      174 CALL                             R15 2 0
      175 GETTABLEKS                       R15 R0 K37 ["Unloading"]
      177 NEWCLOSURE                       R17 P0
      178 CAPTURE                          VAL R14
      179 NAMECALL                         R15 R15 K38 ["Connect"]
      181 CALL                             R15 2 0
      182 RETURN                           R0 0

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
