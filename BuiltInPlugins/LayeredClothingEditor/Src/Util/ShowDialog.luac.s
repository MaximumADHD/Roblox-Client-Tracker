PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["unmount"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 2
       10 JUMPIFNOT                        R1 ; [+8]
       11 GETUPVAL                         R1 3
       12 JUMPIFNOT                        R1 ; [+6]
       13 GETUPVAL                         R1 3
       14 NAMECALL                         R1 R1 K1 ["destroy"]
       16 CALL                             R1 1 0
       17 LOADNIL                          R1
       18 SETUPVAL                         R1 3
       19 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       21 JUMPIFNOT                        R1 ; [+3]
       22 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       24 CALL                             R1 0 0
       25 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["unmount"]
        6 GETUPVAL                         R2 1
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R1 3
       11 JUMPIFNOT                        R1 ; [+8]
       12 GETUPVAL                         R1 4
       13 JUMPIFNOT                        R1 ; [+6]
       14 GETUPVAL                         R1 4
       15 NAMECALL                         R1 R1 K1 ["destroy"]
       17 CALL                             R1 1 0
       18 LOADNIL                          R1
       19 SETUPVAL                         R1 4
       20 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       22 JUMPIFNOT                        R1 ; [+3]
       23 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       25 CALL                             R1 0 0
       26 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["unmount"]
        6 GETUPVAL                         R2 1
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R1 3
       11 JUMPIFNOT                        R1 ; [+8]
       12 GETUPVAL                         R1 4
       13 JUMPIFNOT                        R1 ; [+6]
       14 GETUPVAL                         R1 4
       15 NAMECALL                         R1 R1 K1 ["destroy"]
       17 CALL                             R1 1 0
       18 LOADNIL                          R1
       19 SETUPVAL                         R1 4
       20 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       22 JUMPIFNOT                        R1 ; [+3]
       23 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       25 CALL                             R1 0 0
       26 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R5
        1 LOADNIL                          R6
        2 LOADB                            R7 0
        3 NEWCLOSURE                       R8 P0
        4 CAPTURE                          REF R5
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          REF R7
        7 CAPTURE                          REF R6
        8 GETUPVAL                         R9 1
        9 GETTABLEKS                       R9 R9 K0 ["RunTests"]
       11 CALL                             R9 0 1
       12 LOADNIL                          R10
       13 JUMPIFNOT                        R9 ; [+6]
       14 GETUPVAL                         R11 2
       15 GETTABLEKS                       R11 R11 K1 ["mock"]
       17 CALL                             R11 0 1
       18 MOVE                             R10 R11
       19 JUMP                             ; [+5]
       20 GETUPVAL                         R11 2
       21 GETTABLEKS                       R11 R11 K2 ["makePluginTheme"]
       23 CALL                             R11 0 1
       24 MOVE                             R10 R11
       25 LOADNIL                          R11
       26 GETUPVAL                         R12 3
       27 CALL                             R12 0 1
       28 JUMPIFNOT                        R12 ; [+67]
       29 FASTCALL2K                       ASSERT R4 K3 ; [+5]
       31 MOVE                             R13 R4
       32 LOADK                            R14 K3 ["showDialog requires a dialogName for StudioFoundation dialogs"]
       33 GETIMPORT                        R12 K5 [assert]
       35 CALL                             R12 2 0
       36 GETTABLEKS                       R12 R0 K6 ["getDesign"]
       38 JUMPIFNOT                        R12 ; [+5]
       39 NAMECALL                         R12 R0 K6 ["getDesign"]
       41 CALL                             R12 1 1
       42 MOVE                             R6 R12
       43 JUMP                             ; [+1]
       44 LOADNIL                          R6
       45 JUMPIFNOTEQKNIL                  R6 ; [+15]
       47 GETUPVAL                         R12 4
       48 GETTABLEKS                       R12 R12 K7 ["Design"]
       50 GETTABLEKS                       R12 R12 K8 ["new"]
       52 GETUPVAL                         R13 5
       53 NAMECALL                         R14 R0 K9 ["get"]
       55 CALL                             R14 1 1
       56 GETUPVAL                         R15 6
       57 CALL                             R13 2 -1
       58 CALL                             R12 -1 1
       59 MOVE                             R6 R12
       60 LOADB                            R7 1
       61 GETUPVAL                         R12 7
       62 GETTABLEKS                       R12 R12 K10 ["join"]
       64 NAMECALL                         R13 R0 K9 ["get"]
       66 CALL                             R13 1 1
       67 NAMECALL                         R13 R13 K11 ["GetUri"]
       69 CALL                             R13 1 1
       70 DUPTABLE                         R14 K15 [{["Category"] = "Widget", ["ItemId"]}]
       71 LOADK                            R16 K16 ["Dialog/"]
       72 MOVE                             R17 R4
       73 CONCAT                           R15 R16 R17
       74 SETTABLEKS                       R15 R14 K14 ["ItemId"]
       76 CALL                             R12 2 1
       77 GETUPVAL                         R13 0
       78 GETTABLEKS                       R13 R13 K17 ["createElement"]
       80 GETUPVAL                         R14 8
       81 GETUPVAL                         R15 9
       82 MOVE                             R16 R1
       83 MOVE                             R17 R2
       84 MOVE                             R18 R3
       85 MOVE                             R19 R12
       86 NEWCLOSURE                       R20 P1
       87 CAPTURE                          VAL R3
       88 CAPTURE                          REF R5
       89 CAPTURE                          UPVAL U0
       90 CAPTURE                          REF R7
       91 CAPTURE                          REF R6
       92 CALL                             R15 5 -1
       93 CALL                             R13 -1 1
       94 MOVE                             R11 R13
       95 JUMP                             ; [+22]
       96 GETUPVAL                         R12 0
       97 GETTABLEKS                       R12 R12 K17 ["createElement"]
       99 MOVE                             R13 R2
      100 GETUPVAL                         R14 10
      101 GETTABLEKS                       R14 R14 K18 ["Dictionary"]
      103 GETTABLEKS                       R14 R14 K10 ["join"]
      105 MOVE                             R15 R3
      106 DUPTABLE                         R16 K20 [{"OnClose"}]
      107 NEWCLOSURE                       R17 P2
      108 CAPTURE                          VAL R3
      109 CAPTURE                          REF R5
      110 CAPTURE                          UPVAL U0
      111 CAPTURE                          REF R7
      112 CAPTURE                          REF R6
      113 SETTABLEKS                       R17 R16 K19 ["OnClose"]
      115 CALL                             R14 2 -1
      116 CALL                             R12 -1 1
      117 MOVE                             R11 R12
      118 GETUPVAL                         R12 4
      119 GETTABLEKS                       R12 R12 K21 ["provide"]
      121 NEWTABLE                         R13 0 5
      123 MOVE                             R14 R1
      124 MOVE                             R15 R10
      125 MOVE                             R16 R0
      126 GETUPVAL                         R17 11
      127 GETTABLEKS                       R17 R17 K8 ["new"]
      129 NAMECALL                         R18 R0 K9 ["get"]
      131 CALL                             R18 1 1
      132 NAMECALL                         R18 R18 K22 ["GetMouse"]
      134 CALL                             R18 1 -1
      135 CALL                             R17 -1 1
      136 MOVE                             R18 R6
      137 SETLIST                          R13 R14 5 [1]
      139 NEWTABLE                         R14 0 1
      141 MOVE                             R15 R11
      142 SETLIST                          R14 R15 1 [1]
      144 CALL                             R12 2 1
      145 GETUPVAL                         R13 0
      146 GETTABLEKS                       R13 R13 K23 ["mount"]
      148 MOVE                             R14 R12
      149 LOADNIL                          R15
      150 CALL                             R13 2 1
      151 MOVE                             R5 R13
      152 CLOSEUPVALS                      R5
      153 RETURN                           R8 1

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
       27 GETTABLEKS                       R4 R4 K8 ["StudioFoundation"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K9 ["Components"]
       32 GETTABLEKS                       R4 R4 K10 ["ConfirmDialog"]
       34 GETTABLEKS                       R5 R3 K11 ["Util"]
       36 GETTABLEKS                       R5 R5 K12 ["StudioUri"]
       38 GETTABLEKS                       R6 R2 K13 ["ContextServices"]
       40 GETTABLEKS                       R7 R6 K14 ["Mouse"]
       42 GETTABLEKS                       R8 R2 K15 ["Styling"]
       44 GETTABLEKS                       R8 R8 K16 ["registerPluginStyles"]
       46 GETIMPORT                        R9 K4 [require]
       48 GETTABLEKS                       R10 R0 K17 ["Src"]
       50 GETTABLEKS                       R10 R10 K18 ["Flags"]
       52 GETTABLEKS                       R10 R10 K19 ["getFFlagLayeredClothingEditorMigrateStyledDialog"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K4 [require]
       57 GETTABLEKS                       R11 R0 K17 ["Src"]
       59 GETTABLEKS                       R11 R11 K20 ["Resources"]
       61 GETTABLEKS                       R11 R11 K21 ["PluginTheme"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K4 [require]
       66 GETTABLEKS                       R12 R0 K17 ["Src"]
       68 GETTABLEKS                       R12 R12 K11 ["Util"]
       70 GETTABLEKS                       R12 R12 K22 ["DebugFlags"]
       72 CALL                             R11 1 1
       73 GETIMPORT                        R12 K4 [require]
       75 GETTABLEKS                       R13 R0 K17 ["Src"]
       77 GETTABLEKS                       R13 R13 K11 ["Util"]
       79 GETTABLEKS                       R13 R13 K23 ["getFoundationConfirmDialogProps"]
       81 CALL                             R12 1 1
       82 GETIMPORT                        R13 K4 [require]
       84 GETTABLEKS                       R14 R0 K5 ["Packages"]
       86 GETTABLEKS                       R14 R14 K24 ["Cryo"]
       88 CALL                             R13 1 1
       89 DUPCLOSURE                       R14 K25 [PROTO_3]
       90 CAPTURE                          VAL R1
       91 CAPTURE                          VAL R11
       92 CAPTURE                          VAL R10
       93 CAPTURE                          VAL R9
       94 CAPTURE                          VAL R6
       95 CAPTURE                          VAL R8
       96 CAPTURE                          VAL R0
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R12
      100 CAPTURE                          VAL R13
      101 CAPTURE                          VAL R7
      102 RETURN                           R14 1
