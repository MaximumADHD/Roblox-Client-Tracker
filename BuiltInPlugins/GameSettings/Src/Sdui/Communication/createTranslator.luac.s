PROTO_0:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K4 [{[1] = "Studio.GameSettings", ["key"], ["fallback"]}]
        2 LOADK                            R5 K5 ["General."]
        3 MOVE                             R6 R0
        4 CONCAT                           R4 R5 R6
        5 SETTABLEKS                       R4 R3 K2 ["key"]
        7 SETTABLEKS                       R1 R3 K3 ["fallback"]
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1

PROTO_1:
        0 JUMPIFNOTEQKS                    R0 K0 ["link3"] ; [+11]
        2 GETUPVAL                         R1 0
        3 JUMPIFEQKNIL                     R1 ; [+8]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["link3"]
        8 JUMPIFNOTEQKS                    R1 K1 [""] ; [+3]
       10 LOADK                            R1 K1 [""]
       11 RETURN                           R1 1
       12 GETUPVAL                         R2 1
       13 GETTABLE                         R1 R2 R0
       14 JUMPIFNOT                        R1 ; [+9]
       15 LOADK                            R3 K2 ["{"]
       16 MOVE                             R4 R0
       17 LOADK                            R5 K3 ["}"]
       18 MOVE                             R6 R1
       19 LOADK                            R7 K4 ["{/"]
       20 MOVE                             R8 R0
       21 LOADK                            R9 K3 ["}"]
       22 CONCAT                           R2 R3 R9
       23 RETURN                           R2 1
       24 LOADK                            R3 K5 ["["]
       25 MOVE                             R4 R0
       26 LOADK                            R5 K6 ["]"]
       27 CONCAT                           R2 R3 R5
       28 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 LOADK                            R4 K0 ["%[(link%d?)%]"]
        5 NEWCLOSURE                       R5 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 NAMECALL                         R2 R2 K1 ["gsub"]
       10 CALL                             R2 3 1
       11 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FormLocalization"]
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 MOVE                             R3 R0
        6 DUPTABLE                         R4 K4 [{["studioNamespace"] = "Studio.GameSettings"}]
        7 CALL                             R2 2 1
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          VAL R2
       10 DUPTABLE                         R4 K9 [{"link", "link1", "link2", "link3"}]
       11 MOVE                             R5 R2
       12 DUPTABLE                         R6 K15 [{["namespace"] = "Studio.GameSettings", ["key"] = "General.LearnMoreLink", ["fallback"] = "Learn more"}]
       13 CALL                             R5 1 1
       14 SETTABLEKS                       R5 R4 K5 ["link"]
       16 MOVE                             R5 R2
       17 DUPTABLE                         R6 K18 [{["namespace"] = "Studio.GameSettings", ["key"] = "General.TermsOfUseLink", ["fallback"] = "Terms of Use"}]
       18 CALL                             R5 1 1
       19 SETTABLEKS                       R5 R4 K6 ["link1"]
       21 MOVE                             R5 R2
       22 DUPTABLE                         R6 K21 [{["namespace"] = "Studio.GameSettings", ["key"] = "General.CommunityStandardsLink", ["fallback"] = "Community Standards"}]
       23 CALL                             R5 1 1
       24 SETTABLEKS                       R5 R4 K7 ["link2"]
       26 MOVE                             R5 R2
       27 DUPTABLE                         R6 K15 [{["namespace"] = "Studio.GameSettings", ["key"] = "General.LearnMoreLink", ["fallback"] = "Learn more"}]
       28 CALL                             R5 1 1
       29 SETTABLEKS                       R5 R4 K8 ["link3"]
       31 NEWCLOSURE                       R5 P1
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R4
       35 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["SduiStudio"]
       17 CALL                             R1 1 1
       18 DUPCLOSURE                       R2 K7 [PROTO_3]
       19 CAPTURE                          VAL R1
       20 RETURN                           R2 1
