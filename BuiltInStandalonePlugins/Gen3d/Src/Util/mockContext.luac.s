PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 FASTCALL2K                       ASSERT R2 K3 ; [+4]
       11 LOADK                            R3 K3 ["Expected children to be a table"]
       12 GETIMPORT                        R1 K5 [assert]
       14 CALL                             R1 2 0
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K6 ["provideMockContext"]
       18 GETUPVAL                         R2 1
       19 DUPTABLE                         R3 K8 [{"ContextStack"}]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K9 ["createElement"]
       23 GETUPVAL                         R5 3
       24 GETTABLEKS                       R5 R5 K7 ["ContextStack"]
       26 DUPTABLE                         R6 K11 [{"providers"}]
       27 NEWTABLE                         R7 0 2
       29 GETUPVAL                         R8 2
       30 GETTABLEKS                       R8 R8 K9 ["createElement"]
       32 GETUPVAL                         R9 4
       33 GETTABLEKS                       R9 R9 K12 ["MockProvider"]
       35 CALL                             R8 1 1
       36 GETUPVAL                         R9 2
       37 GETTABLEKS                       R9 R9 K9 ["createElement"]
       39 GETUPVAL                         R10 5
       40 GETTABLEKS                       R10 R10 K13 ["Context"]
       42 GETTABLEKS                       R10 R10 K14 ["Provider"]
       44 DUPTABLE                         R11 K16 [{"value"}]
       45 GETUPVAL                         R12 6
       46 SETTABLEKS                       R12 R11 K15 ["value"]
       48 CALL                             R9 2 -1
       49 SETLIST                          R7 R8 -1 [1]
       51 SETTABLEKS                       R7 R6 K10 ["providers"]
       53 MOVE                             R7 R0
       54 CALL                             R4 3 1
       55 SETTABLEKS                       R4 R3 K7 ["ContextStack"]
       57 CALL                             R1 2 1
       58 GETUPVAL                         R2 2
       59 GETTABLEKS                       R2 R2 K9 ["createElement"]
       61 GETUPVAL                         R3 7
       62 DUPTABLE                         R4 K21 [{["theme"] = "Dark", ["device"] = "Desktop"}]
       63 MOVE                             R5 R1
       64 CALL                             R2 3 -1
       65 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["TestHelpers"]
       30 GETTABLEKS                       R5 R3 K11 ["ContextServices"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K6 ["Packages"]
       36 GETTABLEKS                       R7 R7 K12 ["Foundation"]
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R7 R6 K13 ["FoundationProvider"]
       41 GETIMPORT                        R8 K5 [require]
       43 GETTABLEKS                       R9 R0 K6 ["Packages"]
       45 GETTABLEKS                       R9 R9 K14 ["StudioFoundation"]
       47 CALL                             R8 1 1
       48 GETTABLEKS                       R9 R8 K15 ["Contexts"]
       50 GETTABLEKS                       R9 R9 K16 ["Localization"]
       52 GETIMPORT                        R10 K5 [require]
       54 GETTABLEKS                       R11 R0 K17 ["Src"]
       56 GETTABLEKS                       R11 R11 K15 ["Contexts"]
       58 GETTABLEKS                       R11 R11 K18 ["GeneratedModelContext"]
       60 CALL                             R10 1 1
       61 NEWTABLE                         R11 0 2
       63 GETTABLEKS                       R12 R5 K19 ["Analytics"]
       65 GETTABLEKS                       R12 R12 K20 ["mock"]
       67 CALL                             R12 0 1
       68 GETTABLEKS                       R13 R5 K21 ["Design"]
       70 GETTABLEKS                       R13 R13 K20 ["mock"]
       72 GETIMPORT                        R14 K24 [Instance.new]
       74 LOADK                            R15 K25 ["StyleSheet"]
       75 CALL                             R14 1 -1
       76 CALL                             R13 -1 -1
       77 SETLIST                          R11 R12 -1 [1]
       79 GETIMPORT                        R12 K28 [table.freeze]
       81 DUPTABLE                         R13 K32 [{"generatedModels", "loadGeneratedModelAsync", "releaseGeneratedModel"}]
       82 GETIMPORT                        R14 K28 [table.freeze]
       84 NEWTABLE                         R15 0 0
       86 CALL                             R14 1 1
       87 SETTABLEKS                       R14 R13 K29 ["generatedModels"]
       89 DUPCLOSURE                       R14 K33 [PROTO_0]
       90 SETTABLEKS                       R14 R13 K30 ["loadGeneratedModelAsync"]
       92 DUPCLOSURE                       R14 K34 [PROTO_1]
       93 SETTABLEKS                       R14 R13 K31 ["releaseGeneratedModel"]
       95 CALL                             R12 1 1
       96 DUPCLOSURE                       R13 K35 [PROTO_2]
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R2
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R12
      104 CAPTURE                          VAL R7
      105 RETURN                           R13 1
