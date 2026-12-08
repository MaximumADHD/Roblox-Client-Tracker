PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["createElement"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K3 ["View"]
       13 DUPTABLE                         R4 K7 [{["LayoutOrder"], ["tag"] = "grow size-full-0"}]
       14 GETTABLEKS                       R5 R0 K8 ["layoutOrder"]
       16 SETTABLEKS                       R5 R4 K4 ["LayoutOrder"]
       18 DUPTABLE                         R5 K10 [{"Host"}]
       19 GETUPVAL                         R6 0
       20 GETTABLEKS                       R6 R6 K2 ["createElement"]
       22 GETUPVAL                         R7 2
       23 GETTABLEKS                       R7 R7 K11 ["BloxComponents"]
       25 GETTABLEKS                       R7 R7 K12 ["BloxHost"]
       27 DUPTABLE                         R8 K18 [{"colorMode", "template", "staticParams", "Size", "AutomaticSize"}]
       28 SETTABLEKS                       R1 R8 K13 ["colorMode"]
       30 GETUPVAL                         R9 3
       31 GETTABLEKS                       R9 R9 K19 ["SduiForm"]
       33 SETTABLEKS                       R9 R8 K14 ["template"]
       35 SETTABLEKS                       R0 R8 K15 ["staticParams"]
       37 GETIMPORT                        R9 K22 [UDim2.fromScale]
       39 LOADN                            R10 1
       40 LOADN                            R11 1
       41 CALL                             R9 2 1
       42 SETTABLEKS                       R9 R8 K16 ["Size"]
       44 GETIMPORT                        R9 K25 [Enum.AutomaticSize.None]
       46 SETTABLEKS                       R9 R8 K17 ["AutomaticSize"]
       48 CALL                             R6 2 1
       49 SETTABLEKS                       R6 R5 K9 ["Host"]
       51 CALL                             R2 3 -1
       52 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Foundation"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["React"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R1 K8 ["SduiShared"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K5 [require]
       28 GETTABLEKS                       R6 R1 K9 ["StudioFoundation"]
       30 CALL                             R5 1 1
       31 GETTABLEKS                       R6 R5 K10 ["Contexts"]
       33 GETTABLEKS                       R6 R6 K11 ["ThemeContext"]
       35 DUPCLOSURE                       R7 K12 [PROTO_0]
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R6
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R4
       40 RETURN                           R7 1
