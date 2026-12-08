PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+3]
        3 GETUPVAL                         R0 0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["createRoot"]
        8 GETIMPORT                        R1 K3 [Instance.new]
       10 LOADK                            R2 K4 ["Folder"]
       11 CALL                             R1 1 -1
       12 CALL                             R0 -1 1
       13 SETUPVAL                         R0 0
       14 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 JUMPIFEQKNIL                     R3 ; [+3]
        3 GETUPVAL                         R2 0
        4 JUMP                             ; [+10]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["createRoot"]
        8 GETIMPORT                        R4 K3 [Instance.new]
       10 LOADK                            R5 K4 ["Folder"]
       11 CALL                             R4 1 -1
       12 CALL                             R3 -1 1
       13 SETUPVAL                         R3 0
       14 MOVE                             R2 R3
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K5 ["ContextServices"]
       18 GETTABLEKS                       R4 R4 K6 ["provide"]
       20 NEWTABLE                         R5 0 2
       22 GETUPVAL                         R6 2
       23 GETTABLEKS                       R6 R6 K5 ["ContextServices"]
       25 GETTABLEKS                       R6 R6 K7 ["Plugin"]
       27 GETTABLEKS                       R6 R6 K2 ["new"]
       29 GETUPVAL                         R7 3
       30 CALL                             R6 1 1
       31 GETUPVAL                         R7 2
       32 GETTABLEKS                       R7 R7 K5 ["ContextServices"]
       34 GETTABLEKS                       R7 R7 K8 ["Design"]
       36 GETTABLEKS                       R7 R7 K2 ["new"]
       38 GETIMPORT                        R8 K3 [Instance.new]
       40 LOADK                            R9 K9 ["StyleSheet"]
       41 CALL                             R8 1 -1
       42 CALL                             R7 -1 -1
       43 SETLIST                          R5 R6 -1 [1]
       45 GETUPVAL                         R6 4
       46 GETTABLEKS                       R6 R6 K10 ["createElement"]
       48 GETUPVAL                         R7 5
       49 GETTABLEKS                       R7 R7 K11 ["ContextStack"]
       51 DUPTABLE                         R8 K13 [{"providers"}]
       52 NEWTABLE                         R9 0 2
       54 GETUPVAL                         R10 4
       55 GETTABLEKS                       R10 R10 K10 ["createElement"]
       57 GETUPVAL                         R11 6
       58 GETTABLEKS                       R11 R11 K14 ["Components"]
       60 GETTABLEKS                       R11 R11 K15 ["FoundationProviderAdapter"]
       62 DUPTABLE                         R12 K17 [{"overlayGui"}]
       63 GETUPVAL                         R13 7
       64 GETIMPORT                        R14 K3 [Instance.new]
       66 LOADK                            R15 K18 ["ScreenGui"]
       67 CALL                             R14 1 -1
       68 CALL                             R13 -1 1
       69 SETTABLEKS                       R13 R12 K16 ["overlayGui"]
       71 CALL                             R10 2 1
       72 GETUPVAL                         R11 4
       73 GETTABLEKS                       R11 R11 K10 ["createElement"]
       75 GETUPVAL                         R12 6
       76 GETTABLEKS                       R12 R12 K19 ["Contexts"]
       78 GETTABLEKS                       R12 R12 K20 ["Localization"]
       80 GETTABLEKS                       R12 R12 K21 ["Provider"]
       82 DUPTABLE                         R13 K23 [{"localization"}]
       83 GETUPVAL                         R14 6
       84 GETTABLEKS                       R14 R14 K19 ["Contexts"]
       86 GETTABLEKS                       R14 R14 K20 ["Localization"]
       88 GETTABLEKS                       R14 R14 K20 ["Localization"]
       90 GETTABLEKS                       R14 R14 K2 ["new"]
       92 DUPTABLE                         R15 K28 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "AnimatedImageImporter"}]
       93 GETUPVAL                         R16 8
       94 GETTABLEKS                       R16 R16 K29 ["Src"]
       96 GETTABLEKS                       R16 R16 K30 ["Resources"]
       98 GETTABLEKS                       R16 R16 K20 ["Localization"]
      100 GETTABLEKS                       R16 R16 K31 ["SourceStrings"]
      102 SETTABLEKS                       R16 R15 K24 ["stringResourceTable"]
      104 GETUPVAL                         R16 8
      105 GETTABLEKS                       R16 R16 K29 ["Src"]
      107 GETTABLEKS                       R16 R16 K30 ["Resources"]
      109 GETTABLEKS                       R16 R16 K20 ["Localization"]
      111 GETTABLEKS                       R16 R16 K32 ["LocalizedStrings"]
      113 SETTABLEKS                       R16 R15 K25 ["translationResourceTable"]
      115 CALL                             R14 1 1
      116 SETTABLEKS                       R14 R13 K22 ["localization"]
      118 CALL                             R11 2 -1
      119 SETLIST                          R9 R10 -1 [1]
      121 SETTABLEKS                       R9 R8 K12 ["providers"]
      123 GETUPVAL                         R9 4
      124 GETTABLEKS                       R9 R9 K10 ["createElement"]
      126 GETUPVAL                         R10 9
      127 DUPTABLE                         R11 K36 [{"key", "initialScreen", "initialProblem"}]
      128 GETIMPORT                        R13 K39 [os.clock]
      130 CALL                             R13 0 -1
      131 FASTCALL                         TOSTRING ; [+2]
      132 GETIMPORT                        R12 K41 [tostring]
      134 CALL                             R12 -1 1
      135 SETTABLEKS                       R12 R11 K33 ["key"]
      137 MOVE                             R12 R0
      138 JUMPIF                           R12 ; [+1]
      139 DUPTABLE                         R12 K44 [{["type"] = "fileDialog"}]
      140 SETTABLEKS                       R12 R11 K34 ["initialScreen"]
      142 SETTABLEKS                       R1 R11 K35 ["initialProblem"]
      144 CALL                             R9 2 -1
      145 CALL                             R6 -1 -1
      146 CALL                             R4 -1 -1
      147 NAMECALL                         R2 R2 K45 ["render"]
      149 CALL                             R2 -1 0
      150 RETURN                           R0 0

PROTO_2:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 NEWCLOSURE                       R2 P1
        5 CAPTURE                          REF R0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CLOSEUPVALS                      R0
       16 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["App"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K9 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["React"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["ReactRoblox"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K9 ["Packages"]
       41 GETTABLEKS                       R6 R6 K13 ["ReactUtils"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K9 ["Packages"]
       48 GETTABLEKS                       R7 R7 K14 ["StudioFoundation"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K6 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Types"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K6 ["Src"]
       62 GETTABLEKS                       R9 R9 K16 ["Libraries"]
       64 GETTABLEKS                       R9 R9 K17 ["as"]
       66 CALL                             R8 1 1
       67 GETTABLEKS                       R9 R0 K18 ["Parent"]
       69 LOADK                            R13 K19 ["Plugin"]
       70 NAMECALL                         R11 R9 K20 ["IsA"]
       72 CALL                             R11 2 1
       73 FASTCALL2K                       ASSERT R11 K21 ; [+4]
       75 LOADK                            R12 K21 ["Main.Parent is not a Plugin"]
       76 GETIMPORT                        R10 K23 [assert]
       78 CALL                             R10 2 0
       79 DUPCLOSURE                       R10 K24 [PROTO_2]
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R2
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R3
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R0
       88 CAPTURE                          VAL R1
       89 RETURN                           R10 1
