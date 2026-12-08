PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R4 R1 K1 ["settings"]
        7 JUMPIFNOTEQKNIL                  R4 ; [+2]
        9 LOADB                            R3 0 +1
       10 LOADB                            R3 1
       11 FASTCALL2K                       ASSERT R3 K2 ; [+4]
       13 LOADK                            R4 K2 ["Settings must not be nil in AvatarSettingsContext"]
       14 GETIMPORT                        R2 K4 [assert]
       16 CALL                             R2 2 0
       17 GETUPVAL                         R2 2
       18 CALL                             R2 0 1
       19 GETTABLEKS                       R4 R1 K1 ["settings"]
       21 GETTABLEKS                       R4 R4 K5 ["navigationBarSettings"]
       23 GETTABLEKS                       R4 R4 K6 ["avatarType"]
       25 GETTABLEKS                       R4 R4 K7 ["value"]
       27 GETIMPORT                        R5 K11 [Enum.GameAvatarType.R6]
       29 JUMPIFEQ                         R4 R5 ; [+2]
       31 LOADB                            R3 0 +1
       32 LOADB                            R3 1
       33 GETUPVAL                         R4 3
       34 CALL                             R4 0 1
       35 GETTABLEKS                       R5 R1 K1 ["settings"]
       37 GETTABLEKS                       R5 R5 K12 ["movementSettings"]
       39 MOVE                             R6 R3
       40 JUMPIF                           R6 ; [+5]
       41 GETUPVAL                         R6 4
       42 GETTABLEKS                       R6 R6 K13 ["isEnabled"]
       44 MOVE                             R7 R5
       45 CALL                             R6 1 1
       46 MOVE                             R7 R4
       47 JUMPIFNOT                        R7 ; [+9]
       48 GETUPVAL                         R8 4
       49 GETTABLEKS                       R8 R8 K14 ["get"]
       51 MOVE                             R9 R5
       52 CALL                             R8 1 1
       53 JUMPIFEQKS                       R8 K15 ["LegacyHumanoid"] ; [+2]
       55 LOADB                            R7 0 +1
       56 LOADB                            R7 1
       57 GETUPVAL                         R8 5
       58 GETUPVAL                         R9 6
       59 NEWTABLE                         R10 1 0
       61 GETUPVAL                         R11 0
       62 GETTABLEKS                       R11 R11 K16 ["Tag"]
       64 LOADK                            R12 K17 ["AvatarSettings-SettingsPage X-Column"]
       65 SETTABLE                         R12 R10 R11
       66 DUPTABLE                         R11 K23 [{"MotionSystemSection", "CollisionSection", "AnimationPacksSection", "AnimationClipsSection", "DefaultAbilitiesSection"}]
       67 JUMPIFNOT                        R4 ; [+9]
       68 GETUPVAL                         R12 5
       69 GETUPVAL                         R13 7
       70 DUPTABLE                         R14 K25 [{"layoutOrder"}]
       71 MOVE                             R15 R2
       72 CALL                             R15 0 1
       73 SETTABLEKS                       R15 R14 K24 ["layoutOrder"]
       75 CALL                             R12 2 1
       76 JUMP                             ; [+1]
       77 LOADNIL                          R12
       78 SETTABLEKS                       R12 R11 K18 ["MotionSystemSection"]
       80 JUMPIFNOT                        R3 ; [+2]
       81 LOADNIL                          R12
       82 JUMP                             ; [+8]
       83 GETUPVAL                         R12 5
       84 GETUPVAL                         R13 8
       85 DUPTABLE                         R14 K25 [{"layoutOrder"}]
       86 MOVE                             R15 R2
       87 CALL                             R15 0 1
       88 SETTABLEKS                       R15 R14 K24 ["layoutOrder"]
       90 CALL                             R12 2 1
       91 SETTABLEKS                       R12 R11 K19 ["CollisionSection"]
       93 JUMPIFNOT                        R6 ; [+2]
       94 LOADNIL                          R12
       95 JUMP                             ; [+8]
       96 GETUPVAL                         R12 5
       97 GETUPVAL                         R13 9
       98 DUPTABLE                         R14 K25 [{"layoutOrder"}]
       99 MOVE                             R15 R2
      100 CALL                             R15 0 1
      101 SETTABLEKS                       R15 R14 K24 ["layoutOrder"]
      103 CALL                             R12 2 1
      104 SETTABLEKS                       R12 R11 K20 ["AnimationPacksSection"]
      106 JUMPIFNOT                        R6 ; [+2]
      107 LOADNIL                          R12
      108 JUMP                             ; [+8]
      109 GETUPVAL                         R12 5
      110 GETUPVAL                         R13 10
      111 DUPTABLE                         R14 K25 [{"layoutOrder"}]
      112 MOVE                             R15 R2
      113 CALL                             R15 0 1
      114 SETTABLEKS                       R15 R14 K24 ["layoutOrder"]
      116 CALL                             R12 2 1
      117 SETTABLEKS                       R12 R11 K21 ["AnimationClipsSection"]
      119 JUMPIFNOT                        R7 ; [+2]
      120 LOADNIL                          R12
      121 JUMP                             ; [+8]
      122 GETUPVAL                         R12 5
      123 GETUPVAL                         R13 11
      124 DUPTABLE                         R14 K25 [{"layoutOrder"}]
      125 MOVE                             R15 R2
      126 CALL                             R15 0 1
      127 SETTABLEKS                       R15 R14 K24 ["layoutOrder"]
      129 CALL                             R12 2 1
      130 SETTABLEKS                       R12 R11 K22 ["DefaultAbilitiesSection"]
      132 CALL                             R8 3 -1
      133 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["MovementSettings"]
       15 GETTABLEKS                       R2 R2 K9 ["AnimationClipsSection"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K7 ["Components"]
       24 GETTABLEKS                       R3 R3 K8 ["MovementSettings"]
       26 GETTABLEKS                       R3 R3 K10 ["AnimationPacksSection"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K6 ["Src"]
       33 GETTABLEKS                       R4 R4 K7 ["Components"]
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["AvatarSettingsContext"]
       39 CALL                             R3 1 1
       40 GETIMPORT                        R4 K5 [require]
       42 GETTABLEKS                       R5 R0 K6 ["Src"]
       44 GETTABLEKS                       R5 R5 K7 ["Components"]
       46 GETTABLEKS                       R5 R5 K8 ["MovementSettings"]
       48 GETTABLEKS                       R5 R5 K13 ["CollisionSection"]
       50 CALL                             R4 1 1
       51 GETIMPORT                        R5 K5 [require]
       53 GETTABLEKS                       R6 R0 K6 ["Src"]
       55 GETTABLEKS                       R6 R6 K7 ["Components"]
       57 GETTABLEKS                       R6 R6 K8 ["MovementSettings"]
       59 GETTABLEKS                       R6 R6 K14 ["DefaultAbilitiesSection"]
       61 CALL                             R5 1 1
       62 GETIMPORT                        R6 K5 [require]
       64 GETTABLEKS                       R7 R0 K15 ["Packages"]
       66 GETTABLEKS                       R7 R7 K16 ["Framework"]
       68 CALL                             R6 1 1
       69 GETIMPORT                        R7 K5 [require]
       71 GETTABLEKS                       R8 R0 K6 ["Src"]
       73 GETTABLEKS                       R8 R8 K7 ["Components"]
       75 GETTABLEKS                       R8 R8 K8 ["MovementSettings"]
       77 GETTABLEKS                       R8 R8 K17 ["MotionSystemSection"]
       79 CALL                             R7 1 1
       80 GETIMPORT                        R8 K5 [require]
       82 GETTABLEKS                       R9 R0 K15 ["Packages"]
       84 GETTABLEKS                       R9 R9 K18 ["React"]
       86 CALL                             R8 1 1
       87 GETIMPORT                        R9 K5 [require]
       89 GETTABLEKS                       R10 R0 K15 ["Packages"]
       91 GETTABLEKS                       R10 R10 K19 ["ReactUtils"]
       93 CALL                             R9 1 1
       94 GETIMPORT                        R10 K5 [require]
       96 GETTABLEKS                       R11 R0 K6 ["Src"]
       98 GETTABLEKS                       R11 R11 K20 ["Flags"]
      100 GETTABLEKS                       R11 R11 K21 ["getEngineFeatureAvatarSettingsHighFidelityMotion"]
      102 CALL                             R10 1 1
      103 GETIMPORT                        R11 K5 [require]
      105 GETTABLEKS                       R12 R0 K6 ["Src"]
      107 GETTABLEKS                       R12 R12 K22 ["Util"]
      109 GETTABLEKS                       R12 R12 K23 ["motionSystemUtil"]
      111 CALL                             R11 1 1
      112 GETTABLEKS                       R12 R6 K24 ["UI"]
      114 GETTABLEKS                       R13 R12 K25 ["Pane"]
      116 GETTABLEKS                       R14 R9 K26 ["createNextOrder"]
      118 GETTABLEKS                       R15 R8 K27 ["createElement"]
      120 DUPCLOSURE                       R16 K28 [PROTO_0]
      121 CAPTURE                          VAL R8
      122 CAPTURE                          VAL R3
      123 CAPTURE                          VAL R14
      124 CAPTURE                          VAL R10
      125 CAPTURE                          VAL R11
      126 CAPTURE                          VAL R15
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R7
      129 CAPTURE                          VAL R4
      130 CAPTURE                          VAL R2
      131 CAPTURE                          VAL R1
      132 CAPTURE                          VAL R5
      133 RETURN                           R16 1
