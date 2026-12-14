PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Hooks"]
        3 GETTABLEKS                       R0 R0 K1 ["useStyleSheet"]
        5 CALL                             R0 0 1
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K2 ["createPortal"]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K3 ["createElement"]
       12 LOADK                            R3 K4 ["StyleLink"]
       13 DUPTABLE                         R4 K6 [{"StyleSheet"}]
       14 SETTABLEKS                       R0 R4 K5 ["StyleSheet"]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R3 3
       18 CALL                             R1 2 -1
       19 RETURN                           R1 -1

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R5 R0
        2 GETIMPORT                        R4 K1 [type]
        4 CALL                             R4 1 1
        5 JUMPIFEQKS                       R4 K2 ["table"] ; [+2]
        7 LOADB                            R3 0 +1
        8 LOADB                            R3 1
        9 FASTCALL2K                       ASSERT R3 K3 ; [+4]
       11 LOADK                            R4 K3 ["Expected children to be a table"]
       12 GETIMPORT                        R2 K5 [assert]
       14 CALL                             R2 2 0
       15 JUMPIFNOT                        R1 ; [+6]
       16 GETTABLEKS                       R3 R1 K6 ["colorMode"]
       18 JUMPIFNOT                        R3 ; [+3]
       19 GETTABLEKS                       R2 R1 K6 ["colorMode"]
       21 JUMP                             ; [+1]
       22 LOADK                            R2 K7 ["Dark"]
       23 JUMPIFNOT                        R1 ; [+3]
       24 GETTABLEKS                       R3 R1 K8 ["plugin"]
       26 JUMP                             ; [+1]
       27 LOADNIL                          R3
       28 NEWTABLE                         R4 0 3
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K9 ["createElement"]
       33 GETUPVAL                         R6 1
       34 GETTABLEKS                       R6 R6 K10 ["Provider"]
       36 DUPTABLE                         R7 K12 [{"value"}]
       37 SETTABLEKS                       R2 R7 K11 ["value"]
       39 CALL                             R5 2 1
       40 GETUPVAL                         R6 0
       41 GETTABLEKS                       R6 R6 K9 ["createElement"]
       43 GETUPVAL                         R7 2
       44 DUPTABLE                         R8 K15 [{"colorMode", "device", "overlayGui", "plugin"}]
       45 SETTABLEKS                       R2 R8 K6 ["colorMode"]
       47 GETUPVAL                         R9 3
       48 GETTABLEKS                       R9 R9 K16 ["Desktop"]
       50 SETTABLEKS                       R9 R8 K13 ["device"]
       52 GETUPVAL                         R9 4
       53 SETTABLEKS                       R9 R8 K14 ["overlayGui"]
       55 SETTABLEKS                       R3 R8 K8 ["plugin"]
       57 CALL                             R6 2 1
       58 GETUPVAL                         R7 0
       59 GETTABLEKS                       R7 R7 K9 ["createElement"]
       61 GETUPVAL                         R8 5
       62 GETTABLEKS                       R8 R8 K17 ["MockProvider"]
       64 CALL                             R7 1 -1
       65 SETLIST                          R4 R5 -1 [1]
       67 JUMPIFNOT                        R3 ; [+16]
       68 MOVE                             R6 R4
       69 LOADN                            R7 1
       70 GETUPVAL                         R8 0
       71 GETTABLEKS                       R8 R8 K9 ["createElement"]
       73 GETUPVAL                         R9 6
       74 GETTABLEKS                       R9 R9 K10 ["Provider"]
       76 DUPTABLE                         R10 K12 [{"value"}]
       77 SETTABLEKS                       R3 R10 K11 ["value"]
       79 CALL                             R8 2 -1
       80 FASTCALL                         TABLE_INSERT ; [+2]
       81 GETIMPORT                        R5 K19 [table.insert]
       83 CALL                             R5 -1 0
       84 GETUPVAL                         R5 0
       85 GETTABLEKS                       R5 R5 K9 ["createElement"]
       87 LOADK                            R6 K20 ["Frame"]
       88 DUPTABLE                         R7 K24 [{["Size"], ["BackgroundTransparency"] = 1}]
       89 GETIMPORT                        R8 K27 [UDim2.fromOffset]
       91 LOADN                            R9 800
       92 LOADN                            R10 600
       93 CALL                             R8 2 1
       94 SETTABLEKS                       R8 R7 K21 ["Size"]
       96 DUPTABLE                         R8 K29 [{"Contexts"}]
       97 GETUPVAL                         R9 0
       98 GETTABLEKS                       R9 R9 K9 ["createElement"]
      100 GETUPVAL                         R10 7
      101 DUPTABLE                         R11 K31 [{"providers"}]
      102 SETTABLEKS                       R4 R11 K30 ["providers"]
      104 DUPTABLE                         R12 K34 [{"OverlayStyleLink", "Children"}]
      105 GETUPVAL                         R13 0
      106 GETTABLEKS                       R13 R13 K9 ["createElement"]
      108 GETUPVAL                         R14 8
      109 CALL                             R13 1 1
      110 SETTABLEKS                       R13 R12 K32 ["OverlayStyleLink"]
      112 GETUPVAL                         R13 0
      113 GETTABLEKS                       R13 R13 K9 ["createElement"]
      115 GETUPVAL                         R14 0
      116 GETTABLEKS                       R14 R14 K35 ["Fragment"]
      118 LOADNIL                          R15
      119 MOVE                             R16 R0
      120 CALL                             R13 3 1
      121 SETTABLEKS                       R13 R12 K33 ["Children"]
      123 CALL                             R9 3 1
      124 SETTABLEKS                       R9 R8 K28 ["Contexts"]
      126 CALL                             R5 3 -1
      127 RETURN                           R5 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["ReactRoblox"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Dev"]
       34 GETTABLEKS                       R5 R5 K11 ["ReactTestingLibrary"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Packages"]
       41 GETTABLEKS                       R6 R6 K12 ["Foundation"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Packages"]
       48 GETTABLEKS                       R7 R7 K13 ["StudioFoundation"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K14 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Contexts"]
       57 GETTABLEKS                       R8 R8 K16 ["PluginContext"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R3 K17 ["ContextStack"]
       62 GETTABLEKS                       R9 R5 K18 ["FoundationProvider"]
       64 GETTABLEKS                       R10 R5 K19 ["Enums"]
       66 GETTABLEKS                       R10 R10 K20 ["Device"]
       68 GETTABLEKS                       R11 R6 K15 ["Contexts"]
       70 GETTABLEKS                       R11 R11 K21 ["Localization"]
       72 GETTABLEKS                       R12 R6 K15 ["Contexts"]
       74 GETTABLEKS                       R12 R12 K22 ["ThemeContext"]
       76 GETIMPORT                        R13 K25 [Instance.new]
       78 LOADK                            R14 K26 ["Frame"]
       79 CALL                             R13 1 1
       80 LOADK                            R14 K27 ["FoundationOverlay"]
       81 SETTABLEKS                       R14 R13 K28 ["Name"]
       83 GETIMPORT                        R14 K31 [UDim2.fromOffset]
       85 LOADN                            R15 800
       86 LOADN                            R16 600
       87 CALL                             R14 2 1
       88 SETTABLEKS                       R14 R13 K32 ["Size"]
       90 GETTABLEKS                       R14 R4 K33 ["document"]
       92 SETTABLEKS                       R14 R13 K34 ["Parent"]
       94 GETTABLEKS                       R14 R4 K33 ["document"]
       96 LOADK                            R16 K35 ["ScreenGui"]
       97 NAMECALL                         R14 R14 K36 ["FindFirstAncestorWhichIsA"]
       99 CALL                             R14 2 1
      100 JUMPIFNOT                        R14 ; [+4]
      101 GETIMPORT                        R15 K40 [Enum.ZIndexBehavior.Sibling]
      103 SETTABLEKS                       R15 R14 K38 ["ZIndexBehavior"]
      105 DUPCLOSURE                       R15 K41 [PROTO_0]
      106 CAPTURE                          VAL R5
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R1
      109 CAPTURE                          VAL R13
      110 DUPCLOSURE                       R16 K42 [PROTO_1]
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R12
      113 CAPTURE                          VAL R9
      114 CAPTURE                          VAL R10
      115 CAPTURE                          VAL R13
      116 CAPTURE                          VAL R11
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R8
      119 CAPTURE                          VAL R15
      120 RETURN                           R16 1
