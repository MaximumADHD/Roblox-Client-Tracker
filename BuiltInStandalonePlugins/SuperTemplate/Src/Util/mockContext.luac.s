PROTO_0:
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
       16 GETTABLEKS                       R1 R1 K6 ["createElement"]
       18 GETUPVAL                         R2 1
       19 DUPTABLE                         R3 K8 [{"providers"}]
       20 NEWTABLE                         R4 0 2
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K6 ["createElement"]
       25 GETUPVAL                         R6 2
       26 DUPTABLE                         R7 K12 [{["colorMode"] = "Dark", ["device"]}]
       27 GETUPVAL                         R8 3
       28 GETTABLEKS                       R8 R8 K13 ["Desktop"]
       30 SETTABLEKS                       R8 R7 K11 ["device"]
       32 CALL                             R5 2 1
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K6 ["createElement"]
       36 GETUPVAL                         R7 4
       37 GETTABLEKS                       R7 R7 K14 ["MockProvider"]
       39 CALL                             R6 1 -1
       40 SETLIST                          R4 R5 -1 [1]
       42 SETTABLEKS                       R4 R3 K7 ["providers"]
       44 MOVE                             R4 R0
       45 CALL                             R1 3 -1
       46 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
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
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R2 K11 ["ContextStack"]
       37 GETTABLEKS                       R6 R3 K12 ["FoundationProvider"]
       39 GETTABLEKS                       R7 R3 K13 ["Enums"]
       41 GETTABLEKS                       R7 R7 K14 ["Device"]
       43 GETTABLEKS                       R8 R4 K15 ["Contexts"]
       45 GETTABLEKS                       R8 R8 K16 ["Localization"]
       47 DUPCLOSURE                       R9 K17 [PROTO_0]
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R7
       52 CAPTURE                          VAL R8
       53 RETURN                           R9 1
