PROTO_0:
        0 LOADK                            R3 K0 ["ScrollingFrame"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstAncestorWhichIsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETTABLEKS                       R4 R0 K2 ["AbsolutePosition"]
        8 GETTABLEKS                       R4 R4 K3 ["Y"]
       10 GETTABLEKS                       R5 R0 K4 ["AbsoluteSize"]
       12 GETTABLEKS                       R5 R5 K3 ["Y"]
       14 ADD                              R3 R4 R5
       15 GETTABLEKS                       R5 R1 K2 ["AbsolutePosition"]
       17 GETTABLEKS                       R5 R5 K3 ["Y"]
       19 GETTABLEKS                       R6 R1 K4 ["AbsoluteSize"]
       21 GETTABLEKS                       R6 R6 K3 ["Y"]
       23 ADD                              R4 R5 R6
       24 SUB                              R2 R3 R4
       25 LOADN                            R3 0
       26 JUMPIFNOTLT                      R3 R2 ; [+36]
       28 LOADN                            R4 0
       29 GETTABLEKS                       R6 R1 K5 ["AbsoluteCanvasSize"]
       31 GETTABLEKS                       R6 R6 K3 ["Y"]
       33 GETTABLEKS                       R7 R1 K4 ["AbsoluteSize"]
       35 GETTABLEKS                       R7 R7 K3 ["Y"]
       37 SUB                              R5 R6 R7
       38 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
       40 GETIMPORT                        R3 K8 [math.max]
       42 CALL                             R3 2 1
       43 GETIMPORT                        R4 K11 [Vector2.new]
       45 GETTABLEKS                       R5 R1 K12 ["CanvasPosition"]
       47 GETTABLEKS                       R5 R5 K13 ["X"]
       49 GETTABLEKS                       R8 R1 K12 ["CanvasPosition"]
       51 GETTABLEKS                       R8 R8 K3 ["Y"]
       53 ADD                              R7 R8 R2
       54 FASTCALL2                        MATH_MIN R7 R3 ; [+4]
       56 MOVE                             R8 R3
       57 GETIMPORT                        R6 K15 [math.min]
       59 CALL                             R6 2 1
       60 CALL                             R4 2 1
       61 SETTABLEKS                       R4 R1 K12 ["CanvasPosition"]
       63 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R5 R2 K0 ["ruleInstance"]
        2 GETTABLEKS                       R7 R2 K1 ["property"]
        4 LOADK                            R8 K2 ["Id"]
        5 CONCAT                           R6 R7 R8
        6 GETTABLEKS                       R8 R2 K1 ["property"]
        8 LOADK                            R9 K3 ["Enabled"]
        9 CONCAT                           R7 R8 R9
       10 MOVE                             R8 R3
       11 GETUPVAL                         R10 0
       12 GETTABLEKS                       R10 R10 K4 ["validAnimationAssetIdMap"]
       14 GETTABLE                         R9 R10 R3
       15 JUMPIFNOT                        R9 ; [+17]
       16 GETTABLEKS                       R9 R2 K1 ["property"]
       18 JUMPIFEQKS                       R9 K5 ["CustomIdleAlt1Animation"] ; [+5]
       20 GETTABLEKS                       R9 R2 K1 ["property"]
       22 JUMPIFNOTEQKS                    R9 K6 ["CustomSwimIdleAnimation"] ; [+3]
       24 ADDK                             R8 R8 K7 [200]
       25 JUMP                             ; [+7]
       26 GETTABLEKS                       R9 R2 K1 ["property"]
       28 JUMPIFNOTEQKS                    R9 K8 ["CustomIdleAlt2Animation"] ; [+3]
       30 ADDK                             R8 R8 K9 [300]
       31 JUMP                             ; [+1]
       32 ADDK                             R8 R8 K10 [100]
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R10 R1 K11 ["assetIdInput"]
       36 CALL                             R9 1 0
       37 GETTABLEKS                       R9 R0 K12 ["mouseClickOverInstanceAndEnterText"]
       39 GETTABLEKS                       R10 R1 K11 ["assetIdInput"]
       41 FASTCALL1                        TOSTRING R3 ; [+3]
       42 MOVE                             R12 R3
       43 GETIMPORT                        R11 K14 [tostring]
       45 CALL                             R11 1 1
       46 CALL                             R9 2 0
       47 GETUPVAL                         R9 2
       48 GETTABLEKS                       R10 R1 K11 ["assetIdInput"]
       50 GETTABLEKS                       R10 R10 K15 ["Text"]
       52 CALL                             R9 1 1
       53 GETTABLEKS                       R9 R9 K16 ["toBe"]
       55 FASTCALL1                        TOSTRING R8 ; [+3]
       56 MOVE                             R11 R8
       57 GETIMPORT                        R10 K14 [tostring]
       59 CALL                             R10 1 1
       60 CALL                             R9 1 0
       61 GETUPVAL                         R9 2
       62 GETTABLE                         R10 R5 R6
       63 CALL                             R9 1 1
       64 GETTABLEKS                       R9 R9 K16 ["toBe"]
       66 MOVE                             R10 R8
       67 CALL                             R9 1 0
       68 GETUPVAL                         R9 2
       69 GETTABLE                         R10 R5 R7
       70 CALL                             R9 1 1
       71 GETTABLEKS                       R9 R9 K16 ["toBe"]
       73 GETTABLEKS                       R10 R1 K17 ["isChecked"]
       75 CALL                             R10 0 -1
       76 CALL                             R9 -1 0
       77 SETTABLE                         R4 R5 R6
       78 GETTABLE                         R10 R5 R7
       79 NOT                              R9 R10
       80 SETTABLE                         R9 R5 R7
       81 GETTABLEKS                       R9 R0 K18 ["updateStylingServiceUnitTestOnly"]
       83 CALL                             R9 0 0
       84 GETUPVAL                         R9 2
       85 GETTABLEKS                       R10 R1 K11 ["assetIdInput"]
       87 GETTABLEKS                       R10 R10 K15 ["Text"]
       89 CALL                             R9 1 1
       90 GETTABLEKS                       R9 R9 K16 ["toBe"]
       92 FASTCALL1                        TOSTRING R4 ; [+3]
       93 MOVE                             R11 R4
       94 GETIMPORT                        R10 K14 [tostring]
       96 CALL                             R10 1 1
       97 CALL                             R9 1 0
       98 GETUPVAL                         R9 2
       99 GETTABLEKS                       R10 R1 K17 ["isChecked"]
      101 CALL                             R10 0 -1
      102 CALL                             R9 -1 1
      103 GETTABLEKS                       R9 R9 K16 ["toBe"]
      105 GETTABLE                         R10 R5 R7
      106 CALL                             R9 1 0
      107 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dev"]
       13 GETTABLEKS                       R2 R2 K8 ["JestGlobals"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Src"]
       20 GETTABLEKS                       R3 R3 K10 ["tests"]
       22 GETTABLEKS                       R3 R3 K11 ["Util"]
       24 GETTABLEKS                       R3 R3 K12 ["TestConstants"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K9 ["Src"]
       31 GETTABLEKS                       R4 R4 K11 ["Util"]
       33 GETTABLEKS                       R4 R4 K13 ["BridgingFiles"]
       35 GETTABLEKS                       R4 R4 K14 ["AssetDmFiles"]
       37 GETTABLEKS                       R4 R4 K15 ["assetDmTypes"]
       39 CALL                             R3 1 1
       40 GETIMPORT                        R4 K5 [require]
       42 GETTABLEKS                       R5 R0 K9 ["Src"]
       44 GETTABLEKS                       R5 R5 K10 ["tests"]
       46 GETTABLEKS                       R5 R5 K11 ["Util"]
       48 GETTABLEKS                       R5 R5 K16 ["setup"]
       50 CALL                             R4 1 1
       51 GETTABLEKS                       R5 R1 K17 ["expect"]
       53 DUPCLOSURE                       R6 K18 [PROTO_0]
       54 DUPCLOSURE                       R7 K19 [PROTO_1]
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R6
       57 CAPTURE                          VAL R5
       58 RETURN                           R7 1
