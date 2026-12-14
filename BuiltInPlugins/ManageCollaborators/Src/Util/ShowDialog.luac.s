PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["unmount"]
        5 GETUPVAL                         R2 0
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 2
        8 JUMPIFNOT                        R1 ; [+8]
        9 GETUPVAL                         R1 3
       10 JUMPIFNOT                        R1 ; [+6]
       11 GETUPVAL                         R1 3
       12 NAMECALL                         R1 R1 K1 ["destroy"]
       14 CALL                             R1 1 0
       15 LOADNIL                          R1
       16 SETUPVAL                         R1 3
       17 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       19 JUMPIFNOT                        R1 ; [+3]
       20 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       22 CALL                             R1 0 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 JUMPIFNOT                        R1 ; [+5]
        7 GETUPVAL                         R1 3
        8 GETTABLEKS                       R1 R1 K0 ["unmount"]
       10 GETUPVAL                         R2 2
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 4
       13 JUMPIFNOT                        R1 ; [+8]
       14 GETUPVAL                         R1 5
       15 JUMPIFNOT                        R1 ; [+6]
       16 GETUPVAL                         R1 5
       17 NAMECALL                         R1 R1 K1 ["destroy"]
       19 CALL                             R1 1 0
       20 LOADNIL                          R1
       21 SETUPVAL                         R1 5
       22 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       24 JUMPIFNOT                        R1 ; [+3]
       25 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       27 CALL                             R1 0 0
       28 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["unmount"]
        6 GETUPVAL                         R2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 3
        9 JUMPIFNOT                        R1 ; [+8]
       10 GETUPVAL                         R1 4
       11 JUMPIFNOT                        R1 ; [+6]
       12 GETUPVAL                         R1 4
       13 NAMECALL                         R1 R1 K1 ["destroy"]
       15 CALL                             R1 1 0
       16 LOADNIL                          R1
       17 SETUPVAL                         R1 4
       18 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       20 JUMPIFNOT                        R1 ; [+3]
       21 GETTABLEKS                       R1 R0 K2 ["OnClose"]
       23 CALL                             R1 0 0
       24 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnButtonPressed"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 1
        7 JUMPIFNOT                        R2 ; [+5]
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K1 ["unmount"]
       11 GETUPVAL                         R3 1
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 3
       14 JUMPIFNOT                        R2 ; [+8]
       15 GETUPVAL                         R2 4
       16 JUMPIFNOT                        R2 ; [+6]
       17 GETUPVAL                         R2 4
       18 NAMECALL                         R2 R2 K2 ["destroy"]
       20 CALL                             R2 1 0
       21 LOADNIL                          R2
       22 SETUPVAL                         R2 4
       23 GETTABLEKS                       R2 R1 K3 ["OnClose"]
       25 JUMPIFNOT                        R2 ; [+3]
       26 GETTABLEKS                       R2 R1 K3 ["OnClose"]
       28 CALL                             R2 0 0
       29 RETURN                           R0 0

PROTO_5:
        0 LOADNIL                          R6
        1 LOADNIL                          R7
        2 LOADB                            R8 0
        3 NEWCLOSURE                       R9 P0
        4 CAPTURE                          REF R6
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          REF R8
        7 CAPTURE                          REF R7
        8 LOADNIL                          R10
        9 GETUPVAL                         R11 1
       10 CALL                             R11 0 1
       11 JUMPIFNOT                        R11 ; [+74]
       12 FASTCALL2K                       ASSERT R5 K0 ; [+5]
       14 MOVE                             R12 R5
       15 LOADK                            R13 K0 ["showDialog requires a dialogName for StudioFoundation dialogs"]
       16 GETIMPORT                        R11 K2 [assert]
       18 CALL                             R11 2 0
       19 NEWCLOSURE                       R11 P1
       20 CAPTURE                          VAL R3
       21 CAPTURE                          REF R6
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          REF R8
       24 CAPTURE                          REF R7
       25 GETUPVAL                         R12 2
       26 GETTABLEKS                       R12 R12 K3 ["Dictionary"]
       28 GETTABLEKS                       R12 R12 K4 ["join"]
       30 MOVE                             R13 R3
       31 DUPTABLE                         R14 K9 [{"uri", "onConfirm", "onCancel", "onClose"}]
       32 GETUPVAL                         R15 3
       33 GETTABLEKS                       R15 R15 K4 ["join"]
       35 NAMECALL                         R16 R0 K10 ["get"]
       37 CALL                             R16 1 1
       38 NAMECALL                         R16 R16 K11 ["GetUri"]
       40 CALL                             R16 1 1
       41 DUPTABLE                         R17 K15 [{["Category"] = "Widget", ["ItemId"]}]
       42 LOADK                            R19 K16 ["Dialog/"]
       43 MOVE                             R20 R5
       44 CONCAT                           R18 R19 R20
       45 SETTABLEKS                       R18 R17 K14 ["ItemId"]
       47 CALL                             R15 2 1
       48 SETTABLEKS                       R15 R14 K5 ["uri"]
       50 GETTABLEKS                       R16 R3 K6 ["onConfirm"]
       52 NEWCLOSURE                       R15 P2
       53 CAPTURE                          VAL R16
       54 CAPTURE                          VAL R3
       55 CAPTURE                          REF R6
       56 CAPTURE                          UPVAL U0
       57 CAPTURE                          REF R8
       58 CAPTURE                          REF R7
       59 SETTABLEKS                       R15 R14 K6 ["onConfirm"]
       61 GETTABLEKS                       R16 R3 K7 ["onCancel"]
       63 NEWCLOSURE                       R15 P2
       64 CAPTURE                          VAL R16
       65 CAPTURE                          VAL R3
       66 CAPTURE                          REF R6
       67 CAPTURE                          UPVAL U0
       68 CAPTURE                          REF R8
       69 CAPTURE                          REF R7
       70 SETTABLEKS                       R15 R14 K7 ["onCancel"]
       72 GETTABLEKS                       R16 R3 K8 ["onClose"]
       74 NEWCLOSURE                       R15 P2
       75 CAPTURE                          VAL R16
       76 CAPTURE                          VAL R3
       77 CAPTURE                          REF R6
       78 CAPTURE                          UPVAL U0
       79 CAPTURE                          REF R8
       80 CAPTURE                          REF R7
       81 SETTABLEKS                       R15 R14 K8 ["onClose"]
       83 CALL                             R12 2 1
       84 MOVE                             R10 R12
       85 JUMP                             ; [+25]
       86 GETUPVAL                         R11 2
       87 GETTABLEKS                       R11 R11 K3 ["Dictionary"]
       89 GETTABLEKS                       R11 R11 K4 ["join"]
       91 MOVE                             R12 R3
       92 DUPTABLE                         R13 K19 [{"OnClose", "OnButtonPressed"}]
       93 NEWCLOSURE                       R14 P3
       94 CAPTURE                          VAL R3
       95 CAPTURE                          REF R6
       96 CAPTURE                          UPVAL U0
       97 CAPTURE                          REF R8
       98 CAPTURE                          REF R7
       99 SETTABLEKS                       R14 R13 K17 ["OnClose"]
      101 NEWCLOSURE                       R14 P4
      102 CAPTURE                          VAL R3
      103 CAPTURE                          REF R6
      104 CAPTURE                          UPVAL U0
      105 CAPTURE                          REF R8
      106 CAPTURE                          REF R7
      107 SETTABLEKS                       R14 R13 K18 ["OnButtonPressed"]
      109 CALL                             R11 2 1
      110 MOVE                             R10 R11
      111 GETUPVAL                         R11 1
      112 CALL                             R11 0 1
      113 JUMPIFNOT                        R11 ; [+25]
      114 GETTABLEKS                       R11 R0 K20 ["getDesign"]
      116 JUMPIFNOT                        R11 ; [+5]
      117 NAMECALL                         R11 R0 K20 ["getDesign"]
      119 CALL                             R11 1 1
      120 MOVE                             R7 R11
      121 JUMP                             ; [+1]
      122 LOADNIL                          R7
      123 JUMPIFNOTEQKNIL                  R7 ; [+15]
      125 GETUPVAL                         R11 4
      126 GETTABLEKS                       R11 R11 K21 ["Design"]
      128 GETTABLEKS                       R11 R11 K22 ["new"]
      130 GETUPVAL                         R12 5
      131 NAMECALL                         R13 R0 K10 ["get"]
      133 CALL                             R13 1 1
      134 GETUPVAL                         R14 6
      135 CALL                             R12 2 -1
      136 CALL                             R11 -1 1
      137 MOVE                             R7 R11
      138 LOADB                            R8 1
      139 GETUPVAL                         R11 4
      140 GETTABLEKS                       R11 R11 K23 ["provide"]
      142 NEWTABLE                         R12 0 4
      144 MOVE                             R13 R1
      145 GETUPVAL                         R14 7
      146 CALL                             R14 0 1
      147 MOVE                             R15 R0
      148 MOVE                             R16 R7
      149 SETLIST                          R12 R13 4 [1]
      151 NEWTABLE                         R13 0 1
      153 GETUPVAL                         R14 0
      154 GETTABLEKS                       R14 R14 K24 ["createElement"]
      156 MOVE                             R15 R2
      157 MOVE                             R16 R10
      158 MOVE                             R17 R4
      159 CALL                             R14 3 -1
      160 SETLIST                          R13 R14 -1 [1]
      162 CALL                             R11 2 1
      163 GETUPVAL                         R12 0
      164 GETTABLEKS                       R12 R12 K25 ["mount"]
      166 MOVE                             R13 R11
      167 LOADNIL                          R14
      168 CALL                             R12 2 1
      169 MOVE                             R6 R12
      170 CLOSEUPVALS                      R6
      171 RETURN                           R9 1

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
       30 GETTABLEKS                       R4 R3 K9 ["Util"]
       32 GETTABLEKS                       R4 R4 K10 ["StudioUri"]
       34 GETIMPORT                        R5 K4 [require]
       36 GETTABLEKS                       R6 R0 K11 ["Src"]
       38 GETTABLEKS                       R6 R6 K12 ["Resources"]
       40 GETTABLEKS                       R6 R6 K13 ["MakeTheme"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K4 [require]
       45 GETTABLEKS                       R7 R0 K5 ["Packages"]
       47 GETTABLEKS                       R7 R7 K14 ["Cryo"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K4 [require]
       52 GETTABLEKS                       R8 R0 K11 ["Src"]
       54 GETTABLEKS                       R8 R8 K15 ["Flags"]
       56 GETTABLEKS                       R8 R8 K16 ["getFFlagManageCollaboratorsMigrateStyledDialog"]
       58 CALL                             R7 1 1
       59 GETTABLEKS                       R8 R2 K17 ["ContextServices"]
       61 GETTABLEKS                       R9 R2 K18 ["Styling"]
       63 GETTABLEKS                       R9 R9 K19 ["registerPluginStyles"]
       65 DUPCLOSURE                       R10 K20 [PROTO_5]
       66 CAPTURE                          VAL R1
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R9
       72 CAPTURE                          VAL R0
       73 CAPTURE                          VAL R5
       74 RETURN                           R10 1
