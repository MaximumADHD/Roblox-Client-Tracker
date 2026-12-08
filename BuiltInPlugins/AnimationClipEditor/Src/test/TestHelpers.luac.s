PROTO_0:
        0 DUPTABLE                         R1 K3 [{[1] = True, ["window"]}]
        1 SETTABLEKS                       R0 R1 K2 ["window"]
        3 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["inputOptionsIn"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 SETTABLEKS                       R1 R2 K1 ["duration"]
        7 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Dummy"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 JUMPIFEQKNIL                     R0 ; [+11]
        7 NAMECALL                         R1 R0 K2 ["Destroy"]
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 0
       11 LOADK                            R3 K0 ["Dummy"]
       12 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
       14 CALL                             R1 2 1
       15 MOVE                             R0 R1
       16 JUMPBACK                         ; [-12]
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K3 ["BuildAnthroRig"]
       20 LOADK                            R2 K4 ["AnthroNormal"]
       21 CALL                             R1 1 1
       22 SETUPVAL                         R1 1
       23 GETUPVAL                         R1 1
       24 LOADK                            R2 K0 ["Dummy"]
       25 SETTABLEKS                       R2 R1 K5 ["Name"]
       27 GETUPVAL                         R1 1
       28 GETTABLEKS                       R1 R1 K6 ["HumanoidRootPart"]
       30 LOADB                            R2 1
       31 SETTABLEKS                       R2 R1 K7 ["Anchored"]
       33 GETUPVAL                         R1 3
       34 GETTABLEKS                       R1 R1 K8 ["delay"]
       36 CALL                             R1 0 0
       37 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+16]
        2 GETUPVAL                         R0 0
        3 LOADK                            R2 K0 ["AnimSaves"]
        4 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        6 CALL                             R0 2 1
        7 JUMPIFNOT                        R0 ; [+10]
        8 NAMECALL                         R1 R0 K2 ["Destroy"]
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 0
       12 LOADK                            R3 K0 ["AnimSaves"]
       13 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
       15 CALL                             R1 2 1
       16 MOVE                             R0 R1
       17 JUMPBACK                         ; [-11]
       18 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 LOADNIL                          R0
        1 GETUPVAL                         R1 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          REF R0
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 4
        9 NEWCLOSURE                       R2 P1
       10 CAPTURE                          REF R0
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 5
       13 NEWCLOSURE                       R2 P2
       14 CAPTURE                          REF R0
       15 CALL                             R1 1 0
       16 CLOSEUPVALS                      R0
       17 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["mock"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["mock"]
        7 CALL                             R3 0 1
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["clearCache"]
       11 CALL                             R4 0 0
       12 GETUPVAL                         R6 3
       13 GETUPVAL                         R7 4
       14 GETTABLEKS                       R7 R7 K2 ["Dummy"]
       16 MOVE                             R8 R2
       17 MOVE                             R9 R3
       18 CALL                             R6 3 -1
       19 NAMECALL                         R4 R0 K3 ["dispatch"]
       21 CALL                             R4 -1 0
       22 GETUPVAL                         R6 5
       23 MOVE                             R7 R1
       24 MOVE                             R8 R2
       25 CALL                             R6 2 -1
       26 NAMECALL                         R4 R0 K3 ["dispatch"]
       28 CALL                             R4 -1 0
       29 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["waitUntil"]
        3 MOVE                             R3 R0
        4 ORK                              R4 R1 K1 [2]
        5 CALL                             R2 2 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R1 K2 [task.wait]
        2 ORK                              R2 R0 K3 [0.1]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["inputOptionsIn"]
        3 LOADK                            R4 K1 ["DockWidgetPluginGui"]
        4 NAMECALL                         R2 R0 K2 ["FindFirstAncestorOfClass"]
        6 CALL                             R2 2 -1
        7 CALL                             R1 -1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["scrollIntoView"]
       11 MOVE                             R3 R0
       12 GETTABLEKS                       R4 R0 K4 ["Parent"]
       14 CALL                             R2 2 0
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K5 ["clickAt"]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K6 ["getCenter"]
       21 MOVE                             R4 R0
       22 CALL                             R3 1 1
       23 MOVE                             R4 R1
       24 CALL                             R2 2 0
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K7 ["delay"]
       28 CALL                             R2 0 0
       29 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getCenter"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R6 R3 K1 ["X"]
        8 GETTABLEKS                       R7 R3 K2 ["Y"]
       10 LOADN                            R8 0
       11 MOVE                             R9 R1
       12 DUPTABLE                         R10 K6 [{["StartOfScroll"], ["IsPartOfGesture"] = True}]
       13 SETTABLEKS                       R2 R10 K3 ["StartOfScroll"]
       15 LOADK                            R13 K7 ["LayerCollector"]
       16 NAMECALL                         R11 R0 K8 ["FindFirstAncestorWhichIsA"]
       18 CALL                             R11 2 -1
       19 NAMECALL                         R4 R4 K9 ["SendScroll"]
       21 CALL                             R4 -1 0
       22 GETUPVAL                         R4 2
       23 GETTABLEKS                       R4 R4 K10 ["delay"]
       25 CALL                             R4 0 0
       26 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 GETUPVAL                         R3 1
        3 LOADB                            R4 0
        4 GETUPVAL                         R5 2
        5 NAMECALL                         R0 R0 K0 ["SendKeyEvent"]
        7 CALL                             R0 5 0
        8 GETUPVAL                         R0 3
        9 GETTABLEKS                       R0 R0 K1 ["delay"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_12:
        0 LOADK                            R4 K0 ["LayerCollector"]
        1 NAMECALL                         R2 R0 K1 ["FindFirstAncestorWhichIsA"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 LOADB                            R5 1
        6 MOVE                             R6 R1
        7 LOADB                            R7 0
        8 MOVE                             R8 R2
        9 NAMECALL                         R3 R3 K2 ["SendKeyEvent"]
       11 CALL                             R3 5 0
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K3 ["delay"]
       15 CALL                             R3 0 0
       16 NEWCLOSURE                       R3 P0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 CAPTURE                          UPVAL U1
       21 RETURN                           R3 1

PROTO_13:
        0 MOVE                             R3 R0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R2 K1 [pcall]
        4 CALL                             R2 1 2
        5 MOVE                             R4 R1
        6 CALL                             R4 0 0
        7 JUMPIF                           R2 ; [+5]
        8 GETIMPORT                        R4 K3 [error]
       10 MOVE                             R5 R3
       11 LOADN                            R6 0
       12 CALL                             R4 2 0
       13 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["pressKey"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 MOVE                             R5 R2
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R4 K2 [pcall]
       10 CALL                             R4 1 2
       11 MOVE                             R6 R3
       12 CALL                             R6 0 0
       13 JUMPIF                           R4 ; [+5]
       14 GETIMPORT                        R6 K4 [error]
       16 MOVE                             R7 R5
       17 LOADN                            R8 0
       18 CALL                             R6 2 0
       19 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R1 K1 ["run"]
        7 CALL                             R2 2 2
        8 NAMECALL                         R4 R1 K2 ["destroy"]
       10 CALL                             R4 1 0
       11 JUMPIF                           R2 ; [+4]
       12 GETIMPORT                        R4 K4 [error]
       14 MOVE                             R5 R3
       15 CALL                             R4 1 0
       16 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["VirtualInputManager"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["AnimationClipEditor"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Packages"]
       23 GETTABLEKS                       R4 R4 K12 ["Framework"]
       25 CALL                             R3 1 1
       26 GETTABLEKS                       R4 R3 K13 ["ContextServices"]
       28 GETTABLEKS                       R4 R4 K14 ["Analytics"]
       30 GETTABLEKS                       R5 R3 K13 ["ContextServices"]
       32 GETTABLEKS                       R5 R5 K15 ["Localization"]
       34 GETIMPORT                        R6 K10 [require]
       36 GETTABLEKS                       R7 R2 K11 ["Packages"]
       38 GETTABLEKS                       R7 R7 K16 ["Dev"]
       40 GETTABLEKS                       R7 R7 K17 ["JestGlobals"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K10 [require]
       45 GETTABLEKS                       R8 R2 K11 ["Packages"]
       47 GETTABLEKS                       R8 R8 K16 ["Dev"]
       49 GETTABLEKS                       R8 R8 K18 ["StudioTestingUtils"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K10 [require]
       54 GETTABLEKS                       R9 R2 K11 ["Packages"]
       56 GETTABLEKS                       R9 R9 K19 ["TestLoader"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K10 [require]
       61 GETTABLEKS                       R10 R2 K20 ["Src"]
       63 GETTABLEKS                       R10 R10 K21 ["test"]
       65 GETTABLEKS                       R10 R10 K22 ["EditorTest"]
       67 CALL                             R9 1 1
       68 GETIMPORT                        R10 K10 [require]
       70 GETTABLEKS                       R11 R2 K20 ["Src"]
       72 GETTABLEKS                       R11 R11 K21 ["test"]
       74 GETTABLEKS                       R11 R11 K23 ["RigCreator"]
       76 CALL                             R10 1 1
       77 GETIMPORT                        R11 K10 [require]
       79 GETTABLEKS                       R12 R2 K20 ["Src"]
       81 GETTABLEKS                       R12 R12 K24 ["Util"]
       83 GETTABLEKS                       R12 R12 K25 ["RigInfo"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K10 [require]
       88 GETTABLEKS                       R13 R2 K20 ["Src"]
       90 GETTABLEKS                       R13 R13 K26 ["Thunks"]
       92 GETTABLEKS                       R13 R13 K27 ["LoadAnimationData"]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K10 [require]
       97 GETTABLEKS                       R14 R2 K20 ["Src"]
       99 GETTABLEKS                       R14 R14 K26 ["Thunks"]
      101 GETTABLEKS                       R14 R14 K28 ["UpdateRootInstance"]
      103 CALL                             R13 1 1
      104 GETTABLEKS                       R14 R6 K29 ["afterAll"]
      106 GETTABLEKS                       R15 R6 K30 ["afterEach"]
      108 GETTABLEKS                       R16 R6 K31 ["beforeAll"]
      110 NEWTABLE                         R17 16 0
      112 DUPTABLE                         R18 K34 [{["applyInset"] = True}]
      113 SETTABLEKS                       R18 R17 K35 ["inputOptions"]
      115 DUPCLOSURE                       R18 K36 [PROTO_0]
      116 SETTABLEKS                       R18 R17 K37 ["inputOptionsIn"]
      118 DUPCLOSURE                       R18 K38 [PROTO_1]
      119 CAPTURE                          VAL R17
      120 SETTABLEKS                       R18 R17 K39 ["dragOptions"]
      122 DUPCLOSURE                       R18 K40 [PROTO_5]
      123 CAPTURE                          VAL R16
      124 CAPTURE                          VAL R0
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R17
      127 CAPTURE                          VAL R15
      128 CAPTURE                          VAL R14
      129 SETTABLEKS                       R18 R17 K41 ["useDummyRig"]
      131 DUPCLOSURE                       R18 K42 [PROTO_6]
      132 CAPTURE                          VAL R4
      133 CAPTURE                          VAL R5
      134 CAPTURE                          VAL R11
      135 CAPTURE                          VAL R13
      136 CAPTURE                          VAL R0
      137 CAPTURE                          VAL R12
      138 SETTABLEKS                       R18 R17 K43 ["loadAnimation"]
      140 DUPCLOSURE                       R18 K44 [PROTO_7]
      141 CAPTURE                          VAL R8
      142 SETTABLEKS                       R18 R17 K45 ["waitUntil"]
      144 DUPCLOSURE                       R18 K46 [PROTO_8]
      145 SETTABLEKS                       R18 R17 K47 ["delay"]
      147 DUPCLOSURE                       R18 K48 [PROTO_9]
      148 CAPTURE                          VAL R17
      149 CAPTURE                          VAL R7
      150 SETTABLEKS                       R18 R17 K49 ["clickInstance"]
      152 DUPCLOSURE                       R18 K50 [PROTO_10]
      153 CAPTURE                          VAL R7
      154 CAPTURE                          VAL R1
      155 CAPTURE                          VAL R17
      156 SETTABLEKS                       R18 R17 K51 ["scrollInstance"]
      158 DUPCLOSURE                       R18 K52 [PROTO_12]
      159 CAPTURE                          VAL R1
      160 CAPTURE                          VAL R17
      161 SETTABLEKS                       R18 R17 K53 ["pressKey"]
      163 DUPCLOSURE                       R18 K54 [PROTO_13]
      164 SETTABLEKS                       R18 R17 K55 ["ensureCleanup"]
      166 DUPCLOSURE                       R18 K56 [PROTO_14]
      167 CAPTURE                          VAL R17
      168 SETTABLEKS                       R18 R17 K57 ["withKeyHeld"]
      170 DUPCLOSURE                       R18 K58 [PROTO_15]
      171 CAPTURE                          VAL R9
      172 SETTABLEKS                       R18 R17 K59 ["runTest"]
      174 RETURN                           R17 1
