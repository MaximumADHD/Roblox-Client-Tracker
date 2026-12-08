PROTO_0:
        0 JUMPIFNOTEQKNIL                  R2 ; [+7]
        2 LOADK                            R5 K0 ["General"]
        3 MOVE                             R6 R1
        4 NAMECALL                         R3 R0 K1 ["getText"]
        6 CALL                             R3 3 -1
        7 RETURN                           R3 -1
        8 GETTABLEKS                       R4 R0 K1 ["getText"]
       10 MOVE                             R5 R0
       11 LOADK                            R6 K0 ["General"]
       12 MOVE                             R7 R1
       13 FASTPCALL                        pcall 4 ; [+2]
       14 GETIMPORT                        R3 K3 [pcall]
       16 CALL                             R3 4 2
       17 JUMPIFNOT                        R3 ; [+18]
       18 FASTCALL1                        TYPE R4 ; [+3]
       19 MOVE                             R7 R4
       20 GETIMPORT                        R6 K5 [type]
       22 CALL                             R6 1 1
       23 JUMPIFNOTEQKS                    R6 K6 ["string"] ; [+12]
       25 JUMPIFEQKS                       R4 K7 [""] ; [+10]
       27 JUMPIFEQ                         R4 R1 ; [+8]
       29 LOADK                            R7 K8 ["Studio.GameSettings.General."]
       30 MOVE                             R8 R1
       31 CONCAT                           R6 R7 R8
       32 JUMPIFEQ                         R4 R6 ; [+3]
       34 MOVE                             R5 R4
       35 RETURN                           R5 1
       36 MOVE                             R5 R2
       37 RETURN                           R5 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["SelectionChanged"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 DUPTABLE                         R4 K4 [{"Layout"}]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K5 ["createElement"]
       10 LOADK                            R6 K6 ["UIListLayout"]
       11 DUPTABLE                         R7 K8 [{"Padding"}]
       12 GETIMPORT                        R8 K11 [UDim.new]
       14 LOADN                            R9 0
       15 LOADN                            R10 1
       16 CALL                             R8 2 1
       17 SETTABLEKS                       R8 R7 K7 ["Padding"]
       19 CALL                             R5 2 1
       20 SETTABLEKS                       R5 R4 K3 ["Layout"]
       22 GETIMPORT                        R5 K13 [ipairs]
       24 GETTABLEKS                       R6 R1 K14 ["Entries"]
       26 CALL                             R5 1 3
       27 FORGPREP_INEXT                   R5
       28 GETTABLEKS                       R11 R1 K15 ["TitleLocalizationIds"]
       30 JUMPIFEQKNIL                     R11 ; [+5]
       32 GETTABLEKS                       R11 R1 K15 ["TitleLocalizationIds"]
       34 GETTABLE                         R10 R11 R8
       35 JUMP                             ; [+1]
       36 MOVE                             R10 R9
       37 LOADK                            R12 K16 ["Category"]
       38 MOVE                             R13 R10
       39 CONCAT                           R11 R12 R13
       40 GETUPVAL                         R12 1
       41 MOVE                             R13 R3
       42 MOVE                             R14 R11
       43 GETTABLEKS                       R16 R1 K17 ["TitleFallbacks"]
       45 JUMPIFNOT                        R16 ; [+4]
       46 GETTABLEKS                       R16 R1 K17 ["TitleFallbacks"]
       48 GETTABLE                         R15 R16 R8
       49 JUMP                             ; [+1]
       50 LOADNIL                          R15
       51 CALL                             R12 3 1
       52 LOADB                            R13 0
       53 GETUPVAL                         R15 2
       54 GETTABLE                         R14 R15 R9
       55 JUMPIFNOT                        R14 ; [+14]
       56 GETIMPORT                        R14 K19 [pairs]
       58 GETTABLEKS                       R15 R1 K20 ["Errors"]
       60 CALL                             R14 1 3
       61 FORGPREP_NEXT                    R14
       62 GETUPVAL                         R21 2
       63 GETTABLE                         R20 R21 R9
       64 GETTABLE                         R19 R20 R17
       65 JUMPIFNOT                        R19 ; [+2]
       66 LOADB                            R13 1
       67 JUMP                             ; [+2]
       68 FORGLOOP                         R14 1 ; [-7]
       70 LOADB                            R14 0
       71 GETUPVAL                         R16 3
       72 GETTABLE                         R15 R16 R9
       73 JUMPIFNOT                        R15 ; [+14]
       74 GETIMPORT                        R15 K13 [ipairs]
       76 GETTABLEKS                       R16 R1 K21 ["Warnings"]
       78 CALL                             R15 1 3
       79 FORGPREP_INEXT                   R15
       80 GETUPVAL                         R22 3
       81 GETTABLE                         R21 R22 R9
       82 GETTABLE                         R20 R21 R19
       83 JUMPIFNOT                        R20 ; [+2]
       84 LOADB                            R14 1
       85 JUMP                             ; [+2]
       86 FORGLOOP                         R15 2 [inext] ; [-7]
       88 MOVE                             R16 R4
       89 GETUPVAL                         R17 0
       90 GETTABLEKS                       R17 R17 K5 ["createElement"]
       92 GETUPVAL                         R18 4
       93 DUPTABLE                         R19 K28 [{"Title", "Selected", "Index", "Error", "Warning", "OnClicked"}]
       94 SETTABLEKS                       R12 R19 K22 ["Title"]
       96 GETTABLEKS                       R21 R1 K23 ["Selected"]
       98 JUMPIFEQ                         R21 R8 ; [+2]
      100 LOADB                            R20 0 +1
      101 LOADB                            R20 1
      102 SETTABLEKS                       R20 R19 K23 ["Selected"]
      104 SETTABLEKS                       R8 R19 K24 ["Index"]
      106 SETTABLEKS                       R13 R19 K25 ["Error"]
      108 SETTABLEKS                       R14 R19 K26 ["Warning"]
      110 NEWCLOSURE                       R20 P0
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R8
      113 SETTABLEKS                       R20 R19 K27 ["OnClicked"]
      115 CALL                             R17 2 -1
      116 FASTCALL                         TABLE_INSERT ; [+2]
      117 GETIMPORT                        R15 K31 [table.insert]
      119 CALL                             R15 -1 0
      120 FORGLOOP                         R5 2 [inext] ; [-93]
      122 GETUPVAL                         R5 0
      123 GETTABLEKS                       R5 R5 K5 ["createElement"]
      125 LOADK                            R6 K32 ["Frame"]
      126 DUPTABLE                         R7 K37 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      127 GETIMPORT                        R8 K39 [UDim2.new]
      129 LOADN                            R9 0
      130 GETUPVAL                         R10 5
      131 GETTABLEKS                       R10 R10 K40 ["MENU_BAR_WIDTH"]
      133 LOADN                            R11 1
      134 LOADN                            R12 0
      135 CALL                             R8 4 1
      136 SETTABLEKS                       R8 R7 K33 ["Size"]
      138 GETTABLEKS                       R8 R2 K41 ["menuBar"]
      140 GETTABLEKS                       R8 R8 K42 ["backgroundColor"]
      142 SETTABLEKS                       R8 R7 K34 ["BackgroundColor3"]
      144 MOVE                             R8 R4
      145 CALL                             R5 3 -1
      146 RETURN                           R5 -1

PROTO_3:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 DUPTABLE                         R2 K2 [{"Errors", "Warnings"}]
        3 GETTABLEKS                       R3 R0 K3 ["Settings"]
        5 GETTABLEKS                       R3 R3 K0 ["Errors"]
        7 SETTABLEKS                       R3 R2 K0 ["Errors"]
        9 GETTABLEKS                       R3 R0 K3 ["Settings"]
       11 GETTABLEKS                       R3 R3 K1 ["Warnings"]
       13 SETTABLEKS                       R3 R2 K1 ["Warnings"]
       15 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["RoactRodux"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETIMPORT                        R6 K4 [require]
       36 GETTABLEKS                       R7 R0 K11 ["Src"]
       38 GETTABLEKS                       R7 R7 K12 ["Util"]
       40 GETTABLEKS                       R7 R7 K13 ["DEPRECATED_Constants"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K4 [require]
       45 GETTABLEKS                       R8 R0 K11 ["Src"]
       47 GETTABLEKS                       R8 R8 K14 ["Components"]
       49 GETTABLEKS                       R8 R8 K15 ["MenuEntry"]
       51 CALL                             R7 1 1
       52 GETTABLEKS                       R8 R1 K16 ["PureComponent"]
       54 LOADK                            R10 K17 ["MenuBar"]
       55 NAMECALL                         R8 R8 K18 ["extend"]
       57 CALL                             R8 2 1
       58 GETIMPORT                        R9 K20 [game]
       60 LOADK                            R11 K21 ["RemoveGameSettingsMonetizationPage"]
       61 NAMECALL                         R9 R9 K22 ["GetFastFlag"]
       63 CALL                             R9 2 1
       64 LOADNIL                          R10
       65 NEWTABLE                         R11 2 0
       67 DUPTABLE                         R12 K27 [{["name"] = True, ["description"] = True, ["playableDevices"] = True}]
       68 SETTABLEKS                       R12 R11 K28 ["BasicInfo"]
       70 DUPTABLE                         R12 K32 [{["gravity"] = True, ["walkSpeed"] = True, ["maxSlopeAngle"] = True}]
       71 SETTABLEKS                       R12 R11 K33 ["World"]
       73 MOVE                             R10 R11
       74 NEWTABLE                         R11 0 0
       76 DUPCLOSURE                       R12 K34 [PROTO_0]
       77 GETTABLEKS                       R13 R10 K28 ["BasicInfo"]
       79 LOADB                            R14 1
       80 SETTABLEKS                       R14 R13 K35 ["thumbnails"]
       82 GETTABLEKS                       R13 R10 K28 ["BasicInfo"]
       84 LOADB                            R14 1
       85 SETTABLEKS                       R14 R13 K36 ["gameIcon"]
       87 JUMPIF                           R9 ; [+11]
       88 GETIMPORT                        R13 K38 [settings]
       90 CALL                             R13 0 1
       91 LOADK                            R15 K39 ["DeveloperSubscriptionsEnabled"]
       92 NAMECALL                         R13 R13 K40 ["GetFFlag"]
       94 CALL                             R13 2 1
       95 JUMPIFNOT                        R13 ; [+3]
       96 DUPTABLE                         R13 K42 [{["DeveloperSubscriptions"] = True}]
       97 SETTABLEKS                       R13 R10 K43 ["Monetization"]
       99 NEWCLOSURE                       R13 P1
      100 CAPTURE                          VAL R1
      101 CAPTURE                          VAL R12
      102 CAPTURE                          REF R10
      103 CAPTURE                          VAL R11
      104 CAPTURE                          VAL R7
      105 CAPTURE                          VAL R6
      106 SETTABLEKS                       R13 R8 K44 ["render"]
      108 MOVE                             R13 R5
      109 DUPTABLE                         R14 K47 [{"Stylizer", "Localization"}]
      110 GETTABLEKS                       R15 R4 K45 ["Stylizer"]
      112 SETTABLEKS                       R15 R14 K45 ["Stylizer"]
      114 GETTABLEKS                       R15 R4 K46 ["Localization"]
      116 SETTABLEKS                       R15 R14 K46 ["Localization"]
      118 CALL                             R13 1 1
      119 MOVE                             R14 R8
      120 CALL                             R13 1 1
      121 MOVE                             R8 R13
      122 GETTABLEKS                       R13 R3 K48 ["connect"]
      124 DUPCLOSURE                       R14 K49 [PROTO_3]
      125 CALL                             R13 1 1
      126 MOVE                             R14 R8
      127 CALL                             R13 1 -1
      128 CLOSEUPVALS                      R10
      129 RETURN                           R13 -1
