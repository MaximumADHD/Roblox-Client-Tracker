PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["navigation"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["createElement"]
        5 GETUPVAL                         R3 1
        6 DUPTABLE                         R4 K2 [{"navigation"}]
        7 SETTABLEKS                       R1 R4 K0 ["navigation"]
        9 GETUPVAL                         R5 2
       10 MOVE                             R6 R1
       11 CALL                             R5 1 -1
       12 CALL                             R2 -1 -1
       13 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["withNavigation"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R0
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"navigation"}]
        5 SETTABLEKS                       R0 R3 K1 ["navigation"]
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["getParam"]
        2 LOADK                            R2 K1 ["assetId"]
        3 CALL                             R1 1 1
        4 DUPTABLE                         R2 K3 [{"assetId", "navigation"}]
        5 SETTABLEKS                       R1 R2 K1 ["assetId"]
        7 SETTABLEKS                       R0 R2 K2 ["navigation"]
        9 GETUPVAL                         R3 0
       10 CALL                             R3 0 1
       11 JUMPIFNOT                        R3 ; [+6]
       12 GETTABLEKS                       R3 R0 K0 ["getParam"]
       14 LOADK                            R4 K4 ["pluginId"]
       15 CALL                             R3 1 1
       16 SETTABLEKS                       R3 R2 K4 ["pluginId"]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K5 ["createElement"]
       21 GETUPVAL                         R4 2
       22 MOVE                             R5 R2
       23 CALL                             R3 2 -1
       24 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["RoactNavigation"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K8 ["Src"]
       29 GETTABLEKS                       R4 R4 K9 ["Components"]
       31 GETTABLEKS                       R4 R4 K10 ["Navigation"]
       33 GETTABLEKS                       R4 R4 K11 ["NavigatableView"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K4 [require]
       38 GETTABLEKS                       R5 R0 K8 ["Src"]
       40 GETTABLEKS                       R5 R5 K9 ["Components"]
       42 GETTABLEKS                       R5 R5 K12 ["ManagementMainView"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K4 [require]
       47 GETTABLEKS                       R6 R0 K8 ["Src"]
       49 GETTABLEKS                       R6 R6 K9 ["Components"]
       51 GETTABLEKS                       R6 R6 K13 ["PluginDetails"]
       53 GETTABLEKS                       R6 R6 K14 ["PluginDetailsView"]
       55 CALL                             R5 1 1
       56 GETIMPORT                        R6 K4 [require]
       58 GETTABLEKS                       R7 R0 K8 ["Src"]
       60 GETTABLEKS                       R7 R7 K15 ["Util"]
       62 GETTABLEKS                       R7 R7 K16 ["Constants"]
       64 CALL                             R6 1 1
       65 GETIMPORT                        R7 K4 [require]
       67 GETTABLEKS                       R8 R0 K8 ["Src"]
       69 GETTABLEKS                       R8 R8 K17 ["Flags"]
       71 GETTABLEKS                       R8 R8 K18 ["getFFlagVirtualFileSystem"]
       73 CALL                             R7 1 1
       74 DUPCLOSURE                       R8 K19 [PROTO_1]
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R1
       77 CAPTURE                          VAL R3
       78 NEWTABLE                         R9 0 2
       80 NEWTABLE                         R10 1 0
       82 GETTABLEKS                       R11 R6 K20 ["APP_PAGE"]
       84 GETTABLEKS                       R11 R11 K21 ["Main"]
       86 DUPCLOSURE                       R13 K22 [PROTO_2]
       87 CAPTURE                          VAL R1
       88 CAPTURE                          VAL R4
       89 GETTABLEKS                       R14 R2 K23 ["withNavigation"]
       91 DUPCLOSURE                       R15 K24 [PROTO_0]
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R3
       94 CAPTURE                          VAL R13
       95 CALL                             R14 1 1
       96 MOVE                             R12 R14
       97 SETTABLE                         R12 R10 R11
       98 NEWTABLE                         R11 1 0
      100 GETTABLEKS                       R12 R6 K20 ["APP_PAGE"]
      102 GETTABLEKS                       R12 R12 K25 ["Detail"]
      104 DUPCLOSURE                       R14 K26 [PROTO_3]
      105 CAPTURE                          VAL R7
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R5
      108 GETTABLEKS                       R15 R2 K23 ["withNavigation"]
      110 DUPCLOSURE                       R16 K24 [PROTO_0]
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R3
      113 CAPTURE                          VAL R14
      114 CALL                             R15 1 1
      115 MOVE                             R13 R15
      116 SETTABLE                         R13 R11 R12
      117 SETLIST                          R9 R10 2 [1]
      119 DUPTABLE                         R10 K28 [{"order"}]
      120 NEWTABLE                         R11 0 2
      122 GETTABLEKS                       R12 R6 K20 ["APP_PAGE"]
      124 GETTABLEKS                       R12 R12 K21 ["Main"]
      126 GETTABLEKS                       R13 R6 K20 ["APP_PAGE"]
      128 GETTABLEKS                       R13 R13 K25 ["Detail"]
      130 SETLIST                          R11 R12 2 [1]
      132 SETTABLEKS                       R11 R10 K27 ["order"]
      134 GETTABLEKS                       R11 R2 K29 ["createRobloxStackNavigator"]
      136 MOVE                             R12 R9
      137 MOVE                             R13 R10
      138 CALL                             R11 2 1
      139 GETTABLEKS                       R12 R2 K30 ["createAppContainer"]
      141 MOVE                             R13 R11
      142 CALL                             R12 1 -1
      143 RETURN                           R12 -1
