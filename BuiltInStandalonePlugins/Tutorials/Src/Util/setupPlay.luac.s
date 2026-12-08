PROTO_0:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["ChangeHumanoidState"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["Invoke"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["Players"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 GETTABLEKS                       R1 R1 K4 ["LocalPlayer"]
        8 JUMPIFNOTEQKNIL                  R1 ; [+15]
       10 GETIMPORT                        R1 K1 [game]
       12 LOADK                            R3 K2 ["Players"]
       13 NAMECALL                         R1 R1 K3 ["GetService"]
       15 CALL                             R1 2 1
       16 LOADK                            R3 K4 ["LocalPlayer"]
       17 NAMECALL                         R1 R1 K5 ["GetPropertyChangedSignal"]
       19 CALL                             R1 2 1
       20 NAMECALL                         R1 R1 K6 ["Wait"]
       22 CALL                             R1 1 0
       23 JUMPBACK                         ; [-24]
       24 GETIMPORT                        R1 K1 [game]
       26 LOADK                            R3 K2 ["Players"]
       27 NAMECALL                         R1 R1 K3 ["GetService"]
       29 CALL                             R1 2 1
       30 GETTABLEKS                       R1 R1 K4 ["LocalPlayer"]
       32 GETTABLEKS                       R2 R1 K7 ["Character"]
       34 JUMPIF                           R2 ; [+5]
       35 GETTABLEKS                       R2 R1 K8 ["CharacterAdded"]
       37 NAMECALL                         R2 R2 K6 ["Wait"]
       39 CALL                             R2 1 1
       40 LOADK                            R5 K9 ["Humanoid"]
       41 LOADN                            R6 20
       42 NAMECALL                         R3 R2 K10 ["WaitForChild"]
       44 CALL                             R3 3 1
       45 JUMPIFNOT                        R3 ; [+7]
       46 GETTABLEKS                       R4 R3 K11 ["StateChanged"]
       48 NEWCLOSURE                       R6 P0
       49 CAPTURE                          VAL R0
       50 NAMECALL                         R4 R4 K12 ["Connect"]
       52 CALL                             R4 2 0
       53 GETUPVAL                         R4 0
       54 GETTABLEKS                       R4 R4 K13 ["createRoot"]
       56 GETIMPORT                        R5 K16 [Instance.new]
       58 LOADK                            R6 K17 ["Frame"]
       59 CALL                             R5 1 -1
       60 CALL                             R4 -1 1
       61 GETUPVAL                         R7 1
       62 GETTABLEKS                       R7 R7 K18 ["createElement"]
       64 GETUPVAL                         R8 2
       65 DUPTABLE                         R9 K20 [{"Plugin"}]
       66 SETTABLEKS                       R0 R9 K19 ["Plugin"]
       68 CALL                             R7 2 -1
       69 NAMECALL                         R5 R4 K21 ["render"]
       71 CALL                             R5 -1 0
       72 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Components"]
       15 GETTABLEKS                       R2 R2 K7 ["PlayRoot"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K8 ["Packages"]
       22 GETTABLEKS                       R3 R3 K9 ["React"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K8 ["Packages"]
       29 GETTABLEKS                       R4 R4 K10 ["ReactRoblox"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K11 [PROTO_1]
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R2
       35 CAPTURE                          VAL R1
       36 RETURN                           R4 1
