PROTO_0:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["HumanoidDescription"]
        3 CALL                             R0 1 1
        4 LOADN                            R1 0
        5 SETTABLEKS                       R1 R0 K4 ["BodyTypeScale"]
        7 LOADN                            R1 0
        8 SETTABLEKS                       R1 R0 K5 ["ProportionScale"]
       10 GETUPVAL                         R1 0
       11 SETTABLEKS                       R1 R0 K6 ["HeadColor"]
       13 GETUPVAL                         R1 0
       14 SETTABLEKS                       R1 R0 K7 ["LeftArmColor"]
       16 GETUPVAL                         R1 0
       17 SETTABLEKS                       R1 R0 K8 ["LeftLegColor"]
       19 GETUPVAL                         R1 0
       20 SETTABLEKS                       R1 R0 K9 ["RightArmColor"]
       22 GETUPVAL                         R1 0
       23 SETTABLEKS                       R1 R0 K10 ["RightLegColor"]
       25 GETUPVAL                         R1 0
       26 SETTABLEKS                       R1 R0 K11 ["TorsoColor"]
       28 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["CreateHumanoidModelFromDescriptionAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["HumanoidDescription"]
        3 CALL                             R1 1 1
        4 LOADN                            R2 0
        5 SETTABLEKS                       R2 R1 K4 ["BodyTypeScale"]
        7 LOADN                            R2 0
        8 SETTABLEKS                       R2 R1 K5 ["ProportionScale"]
       10 GETUPVAL                         R2 0
       11 SETTABLEKS                       R2 R1 K6 ["HeadColor"]
       13 GETUPVAL                         R2 0
       14 SETTABLEKS                       R2 R1 K7 ["LeftArmColor"]
       16 GETUPVAL                         R2 0
       17 SETTABLEKS                       R2 R1 K8 ["LeftLegColor"]
       19 GETUPVAL                         R2 0
       20 SETTABLEKS                       R2 R1 K9 ["RightArmColor"]
       22 GETUPVAL                         R2 0
       23 SETTABLEKS                       R2 R1 K10 ["RightLegColor"]
       25 GETUPVAL                         R2 0
       26 SETTABLEKS                       R2 R1 K11 ["TorsoColor"]
       28 NEWCLOSURE                       R3 P0
       29 CAPTURE                          UPVAL U1
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R0
       32 FASTPCALL                        pcall 1 ; [+2]
       33 GETIMPORT                        R2 K13 [pcall]
       35 CALL                             R2 1 2
       36 JUMPIF                           R2 ; [+16]
       37 GETIMPORT                        R4 K15 [warn]
       39 LOADK                            R5 K16 ["[AnimationGen] Failed to build default rig:"]
       40 FASTCALL1                        TOSTRING R3 ; [+3]
       41 MOVE                             R7 R3
       42 GETIMPORT                        R6 K18 [tostring]
       44 CALL                             R6 1 1
       45 CALL                             R4 2 0
       46 LOADNIL                          R4
       47 FASTCALL1                        TOSTRING R3 ; [+3]
       48 MOVE                             R6 R3
       49 GETIMPORT                        R5 K18 [tostring]
       51 CALL                             R5 1 1
       52 RETURN                           R4 2
       53 JUMPIFNOTEQKNIL                  R3 ; [+4]
       55 LOADNIL                          R4
       56 LOADK                            R5 K19 ["CreateHumanoidModelFromDescriptionAsync returned no rig"]
       57 RETURN                           R4 2
       58 LOADK                            R4 K20 ["Rig"]
       59 SETTABLEKS                       R4 R3 K21 ["Name"]
       61 GETUPVAL                         R6 2
       62 GETTABLEKS                       R6 R6 K22 ["DEFAULT_RIG_ATTRIBUTE"]
       64 LOADB                            R7 1
       65 NAMECALL                         R4 R3 K23 ["SetAttribute"]
       67 CALL                             R4 3 0
       68 NAMECALL                         R4 R3 K24 ["GetDescendants"]
       70 CALL                             R4 1 3
       71 FORGPREP                         R4
       72 LOADK                            R11 K25 ["BasePart"]
       73 NAMECALL                         R9 R8 K26 ["IsA"]
       75 CALL                             R9 2 1
       76 JUMPIFNOT                        R9 ; [+3]
       77 LOADB                            R9 0
       78 SETTABLEKS                       R9 R8 K27 ["Locked"]
       80 FORGLOOP                         R4 2 ; [-9]
       82 GETIMPORT                        R4 K29 [workspace]
       84 SETTABLEKS                       R4 R3 K30 ["Parent"]
       86 GETIMPORT                        R4 K29 [workspace]
       88 GETTABLEKS                       R4 R4 K31 ["CurrentCamera"]
       90 JUMPIFEQKNIL                     R4 ; [+20]
       92 GETUPVAL                         R5 3
       93 GETTABLEKS                       R6 R4 K32 ["CFrame"]
       95 GETTABLEKS                       R6 R6 K33 ["LookVector"]
       97 CALL                             R5 1 1
       98 GETIMPORT                        R6 K37 [Enum.HumanoidRigType.R6]
      100 JUMPIFNOTEQ                      R0 R6 ; [+2]
      102 MINUS                            R5 R5
      103 GETUPVAL                         R6 4
      104 GETTABLEKS                       R6 R6 K38 ["setPositionOnGround"]
      106 MOVE                             R7 R3
      107 LOADB                            R8 1
      108 LOADNIL                          R9
      109 MOVE                             R10 R5
      110 CALL                             R6 4 0
      111 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Players"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AssistantUI"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Util"]
       17 GETTABLEKS                       R3 R3 K11 ["AnimationGen"]
       19 GETTABLEKS                       R3 R3 K12 ["AnimationGenConstants"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K10 ["Util"]
       26 GETTABLEKS                       R4 R4 K13 ["ToolUtils"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K10 ["Util"]
       33 GETTABLEKS                       R5 R5 K11 ["AnimationGen"]
       35 GETTABLEKS                       R5 R5 K14 ["getDirectionTowardCamera"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K17 [Color3.new]
       40 LOADK                            R6 K18 [0.5]
       41 LOADK                            R7 K18 [0.5]
       42 LOADK                            R8 K18 [0.5]
       43 CALL                             R5 3 1
       44 DUPCLOSURE                       R6 K19 [PROTO_0]
       45 CAPTURE                          VAL R5
       46 DUPCLOSURE                       R7 K20 [PROTO_2]
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R3
       52 RETURN                           R7 1
