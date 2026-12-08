PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["Plugin"]
       10 GETTABLEKS                       R2 R2 K3 ["use"]
       12 CALL                             R2 0 1
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K4 ["createElement"]
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K5 ["StudioFormProvider"]
       19 DUPTABLE                         R5 K11 [{"themeName", "plugin", "LocalizationProvider", "localization", "contentTag"}]
       20 SETTABLEKS                       R1 R5 K6 ["themeName"]
       22 NAMECALL                         R6 R2 K12 ["get"]
       24 CALL                             R6 1 1
       25 SETTABLEKS                       R6 R5 K7 ["plugin"]
       27 GETUPVAL                         R6 4
       28 GETTABLEKS                       R6 R6 K13 ["Provider"]
       30 SETTABLEKS                       R6 R5 K8 ["LocalizationProvider"]
       32 GETTABLEKS                       R6 R0 K9 ["localization"]
       34 JUMPIF                           R6 ; [+1]
       35 GETUPVAL                         R6 5
       36 SETTABLEKS                       R6 R5 K9 ["localization"]
       38 GETTABLEKS                       R6 R0 K10 ["contentTag"]
       40 SETTABLEKS                       R6 R5 K10 ["contentTag"]
       42 GETTABLEKS                       R6 R0 K14 ["children"]
       44 CALL                             R3 3 -1
       45 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Stylizer"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 GETTABLEKS                       R1 R1 K2 ["backgroundColor"]
        8 LOADK                            R5 K3 [0.2126]
        9 GETTABLEKS                       R6 R1 K4 ["R"]
       11 MUL                              R4 R5 R6
       12 LOADK                            R6 K5 [0.7152]
       13 GETTABLEKS                       R7 R1 K6 ["G"]
       15 MUL                              R5 R6 R7
       16 ADD                              R3 R4 R5
       17 LOADK                            R5 K7 [0.0722]
       18 GETTABLEKS                       R6 R1 K8 ["B"]
       20 MUL                              R4 R5 R6
       21 ADD                              R2 R3 R4
       22 LOADK                            R4 K9 [0.5]
       23 JUMPIFNOTLT                      R4 R2 ; [+3]
       25 LOADK                            R3 K10 ["Light"]
       26 JUMP                             ; [+1]
       27 LOADK                            R3 K11 ["Dark"]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K12 ["createElement"]
       31 GETUPVAL                         R5 2
       32 GETTABLEKS                       R5 R5 K13 ["Provider"]
       34 DUPTABLE                         R6 K15 [{"value"}]
       35 SETTABLEKS                       R3 R6 K14 ["value"]
       37 DUPTABLE                         R7 K17 [{"FoundationHost"}]
       38 GETUPVAL                         R8 1
       39 GETTABLEKS                       R8 R8 K12 ["createElement"]
       41 GETUPVAL                         R9 3
       42 DUPTABLE                         R10 K20 [{"contentTag", "localization"}]
       43 GETTABLEKS                       R12 R0 K18 ["contentTag"]
       45 ORK                              R11 R12 K21 ["col size-full-full padding-medium bg-surface-100"]
       46 SETTABLEKS                       R11 R10 K18 ["contentTag"]
       48 GETTABLEKS                       R11 R0 K19 ["localization"]
       50 SETTABLEKS                       R11 R10 K19 ["localization"]
       52 GETTABLEKS                       R11 R0 K22 ["children"]
       54 CALL                             R8 3 1
       55 SETTABLEKS                       R8 R7 K16 ["FoundationHost"]
       57 CALL                             R4 3 -1
       58 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Framework"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["React"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R1 K8 ["SduiStudio"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K5 [require]
       28 GETTABLEKS                       R6 R1 K9 ["StudioFoundation"]
       30 CALL                             R5 1 1
       31 GETTABLEKS                       R6 R2 K10 ["ContextServices"]
       33 GETTABLEKS                       R7 R5 K11 ["Contexts"]
       35 GETTABLEKS                       R7 R7 K12 ["Localization"]
       37 GETTABLEKS                       R8 R5 K11 ["Contexts"]
       39 GETTABLEKS                       R8 R8 K13 ["ThemeContext"]
       41 GETTABLEKS                       R9 R0 K14 ["Src"]
       43 GETTABLEKS                       R9 R9 K15 ["Resources"]
       45 GETTABLEKS                       R9 R9 K16 ["SourceStrings"]
       47 GETTABLEKS                       R10 R0 K14 ["Src"]
       49 GETTABLEKS                       R10 R10 K15 ["Resources"]
       51 GETTABLEKS                       R10 R10 K17 ["LocalizedStrings"]
       53 GETTABLEKS                       R11 R7 K12 ["Localization"]
       55 GETTABLEKS                       R11 R11 K18 ["new"]
       57 DUPTABLE                         R12 K26 [{["stringResourceTable"], ["translationResourceTable"], ["namespace"] = "CreatorDashboard", ["pluginName"] = "GameDetails", ["libraries"]}]
       58 SETTABLEKS                       R9 R12 K19 ["stringResourceTable"]
       60 SETTABLEKS                       R10 R12 K20 ["translationResourceTable"]
       62 DUPTABLE                         R13 K33 [{"Creations", "ConfigureItem", "OwnershipTransfer", "Publishing", "Controls", "Error"}]
       63 DUPTABLE                         R14 K34 [{"stringResourceTable", "translationResourceTable"}]
       64 SETTABLEKS                       R9 R14 K19 ["stringResourceTable"]
       66 SETTABLEKS                       R10 R14 K20 ["translationResourceTable"]
       68 SETTABLEKS                       R14 R13 K27 ["Creations"]
       70 DUPTABLE                         R14 K34 [{"stringResourceTable", "translationResourceTable"}]
       71 SETTABLEKS                       R9 R14 K19 ["stringResourceTable"]
       73 SETTABLEKS                       R10 R14 K20 ["translationResourceTable"]
       75 SETTABLEKS                       R14 R13 K28 ["ConfigureItem"]
       77 DUPTABLE                         R14 K34 [{"stringResourceTable", "translationResourceTable"}]
       78 SETTABLEKS                       R9 R14 K19 ["stringResourceTable"]
       80 SETTABLEKS                       R10 R14 K20 ["translationResourceTable"]
       82 SETTABLEKS                       R14 R13 K29 ["OwnershipTransfer"]
       84 DUPTABLE                         R14 K34 [{"stringResourceTable", "translationResourceTable"}]
       85 SETTABLEKS                       R9 R14 K19 ["stringResourceTable"]
       87 SETTABLEKS                       R10 R14 K20 ["translationResourceTable"]
       89 SETTABLEKS                       R14 R13 K30 ["Publishing"]
       91 DUPTABLE                         R14 K34 [{"stringResourceTable", "translationResourceTable"}]
       92 SETTABLEKS                       R9 R14 K19 ["stringResourceTable"]
       94 SETTABLEKS                       R10 R14 K20 ["translationResourceTable"]
       96 SETTABLEKS                       R14 R13 K31 ["Controls"]
       98 DUPTABLE                         R14 K34 [{"stringResourceTable", "translationResourceTable"}]
       99 SETTABLEKS                       R9 R14 K19 ["stringResourceTable"]
      101 SETTABLEKS                       R10 R14 K20 ["translationResourceTable"]
      103 SETTABLEKS                       R14 R13 K32 ["Error"]
      105 SETTABLEKS                       R13 R12 K25 ["libraries"]
      107 CALL                             R11 1 1
      108 DUPCLOSURE                       R12 K35 [PROTO_0]
      109 CAPTURE                          VAL R3
      110 CAPTURE                          VAL R8
      111 CAPTURE                          VAL R6
      112 CAPTURE                          VAL R4
      113 CAPTURE                          VAL R7
      114 CAPTURE                          VAL R11
      115 DUPCLOSURE                       R13 K36 [PROTO_1]
      116 CAPTURE                          VAL R6
      117 CAPTURE                          VAL R3
      118 CAPTURE                          VAL R8
      119 CAPTURE                          VAL R12
      120 RETURN                           R13 1
