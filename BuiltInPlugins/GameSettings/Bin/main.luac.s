PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+17]
        2 GETIMPORT                        R1 K1 [pairs]
        4 GETUPVAL                         R2 0
        5 NAMECALL                         R2 R2 K2 ["GetDescendants"]
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 3
        9 FORGPREP_NEXT                    R1
       10 LOADK                            R8 K3 ["GuiObject"]
       11 NAMECALL                         R6 R5 K4 ["IsA"]
       13 CALL                             R6 2 1
       14 JUMPIFNOT                        R6 ; [+2]
       15 SETTABLEKS                       R0 R5 K5 ["Active"]
       17 FORGLOOP                         R1 2 ; [-8]
       19 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["unmount"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 2
        6 NAMECALL                         R1 R1 K1 ["Destroy"]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 3
       10 LOADB                            R2 1
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 4
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["unmount"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 NAMECALL                         R0 R0 K1 ["Destroy"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 3
       10 LOADB                            R1 1
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 4
       13 LOADB                            R1 0
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 LOADNIL                          R0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["Size"]
        7 JUMPIF                           R1 ; [+5]
        8 GETIMPORT                        R1 K3 [Vector2.new]
       10 LOADN                            R2 473
       11 LOADN                            R3 197
       12 CALL                             R1 2 1
       13 LOADNIL                          R2
       14 GETUPVAL                         R3 2
       15 GETUPVAL                         R6 1
       16 GETTABLEKS                       R6 R6 K4 ["Title"]
       18 GETUPVAL                         R7 3
       19 NAMECALL                         R7 R7 K5 ["GenerateGUID"]
       21 CALL                             R7 1 1
       22 CONCAT                           R5 R6 R7
       23 DUPTABLE                         R6 K7 [{"Size", "Modal"}]
       24 SETTABLEKS                       R1 R6 K0 ["Size"]
       26 GETUPVAL                         R8 4
       27 NOT                              R7 R8
       28 SETTABLEKS                       R7 R6 K6 ["Modal"]
       30 NAMECALL                         R3 R3 K8 ["CreateQWidgetPluginGui"]
       32 CALL                             R3 3 1
       33 MOVE                             R2 R3
       34 LOADB                            R3 1
       35 SETTABLEKS                       R3 R2 K9 ["Enabled"]
       37 GETUPVAL                         R3 1
       38 GETTABLEKS                       R3 R3 K4 ["Title"]
       40 SETTABLEKS                       R3 R2 K4 ["Title"]
       42 GETUPVAL                         R3 5
       43 GETTABLEKS                       R3 R3 K10 ["createElement"]
       45 GETUPVAL                         R4 6
       46 DUPTABLE                         R5 K16 [{"theme", "mouse", "localization", "pluginGui", "plugin"}]
       47 GETUPVAL                         R6 7
       48 CALL                             R6 0 1
       49 SETTABLEKS                       R6 R5 K11 ["theme"]
       51 GETUPVAL                         R6 2
       52 NAMECALL                         R6 R6 K17 ["GetMouse"]
       54 CALL                             R6 1 1
       55 SETTABLEKS                       R6 R5 K12 ["mouse"]
       57 GETUPVAL                         R6 8
       58 SETTABLEKS                       R6 R5 K13 ["localization"]
       60 GETUPVAL                         R6 9
       61 SETTABLEKS                       R6 R5 K14 ["pluginGui"]
       63 GETUPVAL                         R6 2
       64 SETTABLEKS                       R6 R5 K15 ["plugin"]
       66 DUPTABLE                         R6 K19 [{"Content"}]
       67 GETUPVAL                         R7 5
       68 GETTABLEKS                       R7 R7 K10 ["createElement"]
       70 GETUPVAL                         R8 10
       71 GETUPVAL                         R9 11
       72 GETTABLEKS                       R9 R9 K20 ["Dictionary"]
       74 GETTABLEKS                       R9 R9 K21 ["join"]
       76 GETUPVAL                         R10 1
       77 DUPTABLE                         R11 K23 [{"OnResult"}]
       78 NEWCLOSURE                       R12 P0
       79 CAPTURE                          UPVAL U5
       80 CAPTURE                          REF R0
       81 CAPTURE                          REF R2
       82 CAPTURE                          UPVAL U0
       83 CAPTURE                          UPVAL U12
       84 SETTABLEKS                       R12 R11 K22 ["OnResult"]
       86 CALL                             R9 2 -1
       87 CALL                             R7 -1 1
       88 SETTABLEKS                       R7 R6 K18 ["Content"]
       90 CALL                             R3 3 1
       91 NEWCLOSURE                       R6 P1
       92 CAPTURE                          UPVAL U5
       93 CAPTURE                          REF R0
       94 CAPTURE                          REF R2
       95 CAPTURE                          UPVAL U0
       96 CAPTURE                          UPVAL U12
       97 NAMECALL                         R4 R2 K24 ["BindToClose"]
       99 CALL                             R4 2 0
      100 GETUPVAL                         R4 5
      101 GETTABLEKS                       R4 R4 K25 ["mount"]
      103 MOVE                             R5 R3
      104 MOVE                             R6 R2
      105 CALL                             R4 2 1
      106 MOVE                             R0 R4
      107 CLOSEUPVALS                      R0
      108 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R2 K1 [spawn]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          VAL R0
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 CAPTURE                          UPVAL U8
       13 CAPTURE                          UPVAL U9
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U10
       16 CALL                             R2 1 -1
       17 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+16]
        2 GETIMPORT                        R2 K1 [tick]
        4 CALL                             R2 0 1
        5 GETUPVAL                         R3 0
        6 SUB                              R1 R2 R3
        7 LOADNIL                          R2
        8 SETUPVAL                         R2 0
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K2 ["onCloseEvent"]
       12 JUMPIFNOT                        R0 ; [+2]
       13 LOADK                            R3 K3 ["Save"]
       14 JUMP                             ; [+1]
       15 LOADK                            R3 K4 ["Cancel"]
       16 MOVE                             R4 R1
       17 CALL                             R2 2 0
       18 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 CALL                             R2 0 -1
        3 NAMECALL                         R0 R0 K0 ["dispatch"]
        5 CALL                             R0 -1 0
        6 GETUPVAL                         R0 0
        7 GETUPVAL                         R2 2
        8 GETUPVAL                         R3 3
        9 GETTABLEKS                       R3 R3 K1 ["Closed"]
       11 CALL                             R2 1 -1
       12 NAMECALL                         R0 R0 K0 ["dispatch"]
       14 CALL                             R0 -1 0
       15 GETUPVAL                         R0 4
       16 LOADB                            R1 0
       17 SETTABLEKS                       R1 R0 K2 ["Enabled"]
       19 GETUPVAL                         R0 5
       20 GETTABLEKS                       R0 R0 K3 ["unmount"]
       22 GETUPVAL                         R1 6
       23 CALL                             R0 1 0
       24 LOADNIL                          R0
       25 SETUPVAL                         R0 6
       26 GETUPVAL                         R0 7
       27 GETTABLEKS                       R0 R0 K4 ["clear"]
       29 CALL                             R0 0 0
       30 GETUPVAL                         R0 8
       31 JUMPIFNOT                        R0 ; [+8]
       32 GETUPVAL                         R0 9
       33 JUMPIFNOT                        R0 ; [+6]
       34 GETUPVAL                         R0 9
       35 NAMECALL                         R0 R0 K5 ["destroy"]
       37 CALL                             R0 1 0
       38 LOADNIL                          R0
       39 SETUPVAL                         R0 9
       40 GETUPVAL                         R0 10
       41 GETUPVAL                         R1 11
       42 JUMPIFNOT                        R1 ; [+16]
       43 GETIMPORT                        R2 K7 [tick]
       45 CALL                             R2 0 1
       46 GETUPVAL                         R3 11
       47 SUB                              R1 R2 R3
       48 LOADNIL                          R2
       49 SETUPVAL                         R2 11
       50 GETUPVAL                         R2 12
       51 GETTABLEKS                       R2 R2 K8 ["onCloseEvent"]
       53 JUMPIFNOT                        R0 ; [+2]
       54 LOADK                            R3 K9 ["Save"]
       55 JUMP                             ; [+1]
       56 LOADK                            R3 K10 ["Cancel"]
       57 MOVE                             R4 R1
       58 CALL                             R2 2 0
       59 RETURN                           R0 0

PROTO_8:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 0
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 GETUPVAL                         R3 2
        6 GETUPVAL                         R4 3
        7 GETTABLEKS                       R4 R4 K0 ["Open"]
        9 CALL                             R3 1 -1
       10 NAMECALL                         R1 R1 K1 ["dispatch"]
       12 CALL                             R1 -1 0
       13 GETUPVAL                         R1 4
       14 GETTABLEKS                       R1 R1 K2 ["Enabled"]
       16 JUMPIF                           R1 ; [+4]
       17 GETUPVAL                         R1 4
       18 LOADB                            R2 1
       19 SETTABLEKS                       R2 R1 K2 ["Enabled"]
       21 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["getState"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R1 K1 ["Status"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["ChangingTeamCreate"]
        9 JUMPIFNOTEQ                      R2 R3 ; [+2]
       11 RETURN                           R0 0
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U6
       20 CAPTURE                          UPVAL U7
       21 CAPTURE                          UPVAL U8
       22 CAPTURE                          UPVAL U9
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U10
       25 CAPTURE                          UPVAL U11
       26 GETUPVAL                         R4 1
       27 GETTABLEKS                       R4 R4 K3 ["Working"]
       29 JUMPIFNOTEQ                      R2 R4 ; [+10]
       31 JUMPIF                           R0 ; [+8]
       32 GETUPVAL                         R4 7
       33 GETTABLEKS                       R4 R4 K4 ["hasDirty"]
       35 CALL                             R4 0 1
       36 JUMPIF                           R4 ; [+3]
       37 MOVE                             R4 R3
       38 CALL                             R4 0 0
       39 RETURN                           R0 0
       40 GETUPVAL                         R4 1
       41 GETTABLEKS                       R4 R4 K5 ["Closed"]
       43 JUMPIFEQ                         R2 R4 ; [+163]
       45 GETUPVAL                         R4 1
       46 GETTABLEKS                       R4 R4 K6 ["Error"]
       48 JUMPIFNOTEQ                      R2 R4 ; [+12]
       50 JUMPIFNOT                        R0 ; [+10]
       51 GETUPVAL                         R4 0
       52 GETUPVAL                         R6 3
       53 GETUPVAL                         R7 1
       54 GETTABLEKS                       R7 R7 K7 ["Open"]
       56 CALL                             R6 1 -1
       57 NAMECALL                         R4 R4 K8 ["dispatch"]
       59 CALL                             R4 -1 0
       60 RETURN                           R0 0
       61 GETTABLEKS                       R4 R1 K9 ["Settings"]
       63 GETTABLEKS                       R4 R4 K10 ["Changed"]
       65 JUMPIFNOT                        R4 ; [+5]
       66 GETUPVAL                         R6 12
       67 MOVE                             R7 R4
       68 CALL                             R6 1 1
       69 NOT                              R5 R6
       70 JUMPIF                           R5 ; [+4]
       71 GETUPVAL                         R5 7
       72 GETTABLEKS                       R5 R5 K4 ["hasDirty"]
       74 CALL                             R5 0 1
       75 JUMPIFNOT                        R5 ; [+79]
       76 JUMPIFNOT                        R0 ; [+5]
       77 GETUPVAL                         R6 7
       78 GETTABLEKS                       R6 R6 K4 ["hasDirty"]
       80 CALL                             R6 0 1
       81 JUMPIFNOT                        R6 ; [+73]
       82 LOADNIL                          R6
       83 DUPTABLE                         R7 K15 [{"Size", "Title", "Header", "Buttons"}]
       84 GETIMPORT                        R8 K18 [Vector2.new]
       86 LOADN                            R9 343
       87 LOADN                            R10 145
       88 CALL                             R8 2 1
       89 SETTABLEKS                       R8 R7 K11 ["Size"]
       91 GETUPVAL                         R8 13
       92 LOADK                            R10 K19 ["General"]
       93 LOADK                            R11 K20 ["CancelDialogHeader"]
       94 NAMECALL                         R8 R8 K21 ["getText"]
       96 CALL                             R8 3 1
       97 SETTABLEKS                       R8 R7 K12 ["Title"]
       99 GETUPVAL                         R8 13
      100 LOADK                            R10 K19 ["General"]
      101 LOADK                            R11 K22 ["CancelDialogBody"]
      102 NAMECALL                         R8 R8 K21 ["getText"]
      104 CALL                             R8 3 1
      105 SETTABLEKS                       R8 R7 K13 ["Header"]
      107 NEWTABLE                         R8 0 2
      109 GETUPVAL                         R9 13
      110 LOADK                            R11 K19 ["General"]
      111 LOADK                            R12 K23 ["ReplyNo"]
      112 NAMECALL                         R9 R9 K21 ["getText"]
      114 CALL                             R9 3 1
      115 GETUPVAL                         R10 13
      116 LOADK                            R12 K19 ["General"]
      117 LOADK                            R13 K24 ["ReplyYes"]
      118 NAMECALL                         R10 R10 K21 ["getText"]
      120 CALL                             R10 3 -1
      121 SETLIST                          R8 R9 -1 [1]
      123 SETTABLEKS                       R8 R7 K14 ["Buttons"]
      125 MOVE                             R6 R7
      126 GETUPVAL                         R8 14
      127 GETUPVAL                         R10 15
      128 GETTABLEKS                       R10 R10 K17 ["new"]
      130 NEWCLOSURE                       R11 P1
      131 CAPTURE                          UPVAL U16
      132 CAPTURE                          VAL R6
      133 CAPTURE                          UPVAL U17
      134 CAPTURE                          UPVAL U18
      135 CAPTURE                          UPVAL U19
      136 CAPTURE                          UPVAL U5
      137 CAPTURE                          UPVAL U20
      138 CAPTURE                          UPVAL U21
      139 CAPTURE                          UPVAL U13
      140 CAPTURE                          UPVAL U4
      141 CAPTURE                          VAL R8
      142 CAPTURE                          UPVAL U22
      143 CALL                             R10 1 1
      144 MOVE                             R7 R10
      145 NEWCLOSURE                       R9 P2
      146 CAPTURE                          VAL R3
      147 CAPTURE                          UPVAL U0
      148 CAPTURE                          UPVAL U3
      149 CAPTURE                          UPVAL U1
      150 CAPTURE                          UPVAL U4
      151 NAMECALL                         R7 R7 K25 ["andThen"]
      153 CALL                             R7 2 0
      154 RETURN                           R0 0
      155 GETUPVAL                         R6 0
      156 GETUPVAL                         R8 3
      157 GETUPVAL                         R9 1
      158 GETTABLEKS                       R9 R9 K5 ["Closed"]
      160 CALL                             R8 1 -1
      161 NAMECALL                         R6 R6 K8 ["dispatch"]
      163 CALL                             R6 -1 0
      164 GETUPVAL                         R6 4
      165 LOADB                            R7 0
      166 SETTABLEKS                       R7 R6 K26 ["Enabled"]
      168 GETUPVAL                         R6 5
      169 GETTABLEKS                       R6 R6 K27 ["unmount"]
      171 GETUPVAL                         R7 6
      172 CALL                             R6 1 0
      173 LOADNIL                          R6
      174 SETUPVAL                         R6 6
      175 GETUPVAL                         R6 7
      176 GETTABLEKS                       R6 R6 K28 ["clear"]
      178 CALL                             R6 0 0
      179 GETUPVAL                         R6 8
      180 JUMPIFNOT                        R6 ; [+8]
      181 GETUPVAL                         R6 9
      182 JUMPIFNOT                        R6 ; [+6]
      183 GETUPVAL                         R6 9
      184 NAMECALL                         R6 R6 K29 ["destroy"]
      186 CALL                             R6 1 0
      187 LOADNIL                          R6
      188 SETUPVAL                         R6 9
      189 GETUPVAL                         R6 10
      190 JUMPIFNOT                        R6 ; [+16]
      191 GETIMPORT                        R7 K31 [tick]
      193 CALL                             R7 0 1
      194 GETUPVAL                         R8 10
      195 SUB                              R6 R7 R8
      196 LOADNIL                          R7
      197 SETUPVAL                         R7 10
      198 GETUPVAL                         R7 11
      199 GETTABLEKS                       R7 R7 K32 ["onCloseEvent"]
      201 JUMPIFNOT                        R0 ; [+2]
      202 LOADK                            R8 K33 ["Save"]
      203 JUMP                             ; [+1]
      204 LOADK                            R8 K34 ["Cancel"]
      205 MOVE                             R9 R6
      206 CALL                             R7 2 0
      207 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Name"]
        3 GETIMPORT                        R1 K3 [Vector2.new]
        5 LOADN                            R2 960
        6 LOADN                            R3 600
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 2
        9 MOVE                             R4 R0
       10 DUPTABLE                         R5 K11 [{["Size"], ["MinSize"], ["Resizable"] = True, ["Modal"], ["InitialEnabled"] = False}]
       11 SETTABLEKS                       R1 R5 K4 ["Size"]
       13 SETTABLEKS                       R1 R5 K5 ["MinSize"]
       15 GETUPVAL                         R7 3
       16 NOT                              R6 R7
       17 SETTABLEKS                       R6 R5 K8 ["Modal"]
       19 NAMECALL                         R2 R2 K12 ["CreateQWidgetPluginGui"]
       21 CALL                             R2 3 1
       22 SETUPVAL                         R2 1
       23 GETUPVAL                         R2 1
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K0 ["Name"]
       27 SETTABLEKS                       R3 R2 K0 ["Name"]
       29 GETUPVAL                         R2 1
       30 GETUPVAL                         R4 4
       31 JUMPIFNOT                        R4 ; [+7]
       32 GETUPVAL                         R3 5
       33 LOADK                            R5 K13 ["General"]
       34 LOADK                            R6 K14 ["PluginNameExp"]
       35 NAMECALL                         R3 R3 K15 ["getText"]
       37 CALL                             R3 3 1
       38 JUMP                             ; [+6]
       39 GETUPVAL                         R3 5
       40 LOADK                            R5 K13 ["General"]
       41 LOADK                            R6 K16 ["PluginName"]
       42 NAMECALL                         R3 R3 K15 ["getText"]
       44 CALL                             R3 3 1
       45 SETTABLEKS                       R3 R2 K17 ["Title"]
       47 GETUPVAL                         R2 1
       48 GETIMPORT                        R3 K21 [Enum.ZIndexBehavior.Sibling]
       50 SETTABLEKS                       R3 R2 K19 ["ZIndexBehavior"]
       52 GETUPVAL                         R2 1
       53 NEWCLOSURE                       R4 P0
       54 CAPTURE                          UPVAL U6
       55 NAMECALL                         R2 R2 K22 ["BindToClose"]
       57 CALL                             R2 2 0
       58 RETURN                           R0 0

PROTO_12:
        0 LOADB                            R0 1
        1 GETIMPORT                        R1 K1 [next]
        3 GETUPVAL                         R2 0
        4 NAMECALL                         R2 R2 K2 ["getState"]
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R2 R2 K3 ["Settings"]
        9 GETTABLEKS                       R2 R2 K4 ["Changed"]
       11 JUMPIF                           R2 ; [+2]
       12 NEWTABLE                         R2 0 0
       14 CALL                             R1 1 1
       15 JUMPIFNOTEQKNIL                  R1 ; [+6]
       17 GETUPVAL                         R0 1
       18 GETTABLEKS                       R0 R0 K5 ["hasDirty"]
       20 LOADK                            R1 K6 ["Collaboration"]
       21 CALL                             R0 1 1
       22 RETURN                           R0 1

PROTO_13:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 JUMPIFEQKNIL                     R1 ; [+4]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["Enabled"]
        7 RETURN                           R0 1

PROTO_14:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["UserInputService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 NAMECALL                         R0 R0 K4 ["GetFocusedTextBox"]
        8 CALL                             R0 1 1
        9 JUMPIFNOT                        R0 ; [+3]
       10 NAMECALL                         R1 R0 K5 ["ReleaseFocus"]
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 0
       14 GETUPVAL                         R3 1
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K6 ["ChangingTeamCreate"]
       18 CALL                             R3 1 -1
       19 NAMECALL                         R1 R1 K7 ["dispatch"]
       21 CALL                             R1 -1 0
       22 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+20]
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["getState"]
        5 CALL                             R0 1 1
        6 GETTABLEKS                       R0 R0 K1 ["Status"]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K2 ["ChangingTeamCreate"]
       11 JUMPIFNOTEQ                      R0 R1 ; [+10]
       13 GETUPVAL                         R0 1
       14 GETUPVAL                         R2 3
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K3 ["Open"]
       18 CALL                             R2 1 -1
       19 NAMECALL                         R0 R0 K4 ["dispatch"]
       21 CALL                             R0 -1 0
       22 RETURN                           R0 0

PROTO_16:
        0 GETIMPORT                        R3 K1 [game]
        2 LOADK                            R5 K2 ["TeamCreateService"]
        3 NAMECALL                         R3 R3 K3 ["GetService"]
        5 CALL                             R3 2 1
        6 NAMECALL                         R3 R3 K4 ["CloseGameIfUserDoesntHavePerms"]
        8 CALL                             R3 1 0
        9 GETUPVAL                         R3 0
       10 JUMPIFNOT                        R3 ; [+12]
       11 GETUPVAL                         R3 0
       12 NAMECALL                         R3 R3 K5 ["getState"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R3 K6 ["Status"]
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K7 ["Closed"]
       20 JUMPIFEQ                         R4 R5 ; [+2]
       22 RETURN                           R0 0
       23 GETUPVAL                         R3 2
       24 GETTABLEKS                       R3 R3 K8 ["createElement"]
       26 GETUPVAL                         R4 3
       27 DUPTABLE                         R5 K16 [{"store", "showDialog", "theme", "mouse", "localization", "pluginGui", "plugin"}]
       28 GETUPVAL                         R6 0
       29 SETTABLEKS                       R6 R5 K9 ["store"]
       31 GETUPVAL                         R6 4
       32 SETTABLEKS                       R6 R5 K10 ["showDialog"]
       34 GETUPVAL                         R6 5
       35 CALL                             R6 0 1
       36 SETTABLEKS                       R6 R5 K11 ["theme"]
       38 GETUPVAL                         R6 6
       39 NAMECALL                         R6 R6 K17 ["GetMouse"]
       41 CALL                             R6 1 1
       42 SETTABLEKS                       R6 R5 K12 ["mouse"]
       44 GETUPVAL                         R6 7
       45 SETTABLEKS                       R6 R5 K13 ["localization"]
       47 GETUPVAL                         R6 8
       48 SETTABLEKS                       R6 R5 K14 ["pluginGui"]
       50 GETUPVAL                         R6 6
       51 SETTABLEKS                       R6 R5 K15 ["plugin"]
       53 DUPTABLE                         R6 K19 [{"mainView"}]
       54 GETUPVAL                         R7 2
       55 GETTABLEKS                       R7 R7 K8 ["createElement"]
       57 GETUPVAL                         R8 9
       58 DUPTABLE                         R9 K26 [{"OnClose", "HasOtherUnsavedChanges", "IsEditorOpen", "BlockForTeamCreate", "UnblockForTeamCreate", "FirstSelectedId"}]
       59 GETUPVAL                         R10 10
       60 SETTABLEKS                       R10 R9 K20 ["OnClose"]
       62 NEWCLOSURE                       R10 P0
       63 CAPTURE                          UPVAL U0
       64 CAPTURE                          UPVAL U11
       65 SETTABLEKS                       R10 R9 K21 ["HasOtherUnsavedChanges"]
       67 NEWCLOSURE                       R10 P1
       68 CAPTURE                          UPVAL U12
       69 CAPTURE                          UPVAL U8
       70 SETTABLEKS                       R10 R9 K22 ["IsEditorOpen"]
       72 NEWCLOSURE                       R10 P2
       73 CAPTURE                          UPVAL U0
       74 CAPTURE                          UPVAL U13
       75 CAPTURE                          UPVAL U1
       76 SETTABLEKS                       R10 R9 K23 ["BlockForTeamCreate"]
       78 NEWCLOSURE                       R10 P3
       79 CAPTURE                          UPVAL U12
       80 CAPTURE                          UPVAL U0
       81 CAPTURE                          UPVAL U1
       82 CAPTURE                          UPVAL U13
       83 SETTABLEKS                       R10 R9 K24 ["UnblockForTeamCreate"]
       85 SETTABLEKS                       R2 R9 K25 ["FirstSelectedId"]
       87 CALL                             R7 2 1
       88 SETTABLEKS                       R7 R6 K18 ["mainView"]
       90 CALL                             R3 3 1
       91 GETUPVAL                         R4 0
       92 GETUPVAL                         R6 14
       93 CALL                             R6 0 -1
       94 NAMECALL                         R4 R4 K27 ["dispatch"]
       96 CALL                             R4 -1 0
       97 GETUPVAL                         R4 0
       98 GETUPVAL                         R6 15
       99 MOVE                             R7 R0
      100 CALL                             R6 1 -1
      101 NAMECALL                         R4 R4 K27 ["dispatch"]
      103 CALL                             R4 -1 0
      104 GETUPVAL                         R4 0
      105 GETUPVAL                         R6 16
      106 MOVE                             R7 R1
      107 CALL                             R6 1 -1
      108 NAMECALL                         R4 R4 K27 ["dispatch"]
      110 CALL                             R4 -1 0
      111 GETUPVAL                         R4 0
      112 GETUPVAL                         R6 13
      113 GETUPVAL                         R7 1
      114 GETTABLEKS                       R7 R7 K28 ["Open"]
      116 CALL                             R6 1 -1
      117 NAMECALL                         R4 R4 K27 ["dispatch"]
      119 CALL                             R4 -1 0
      120 GETUPVAL                         R4 2
      121 GETTABLEKS                       R4 R4 K29 ["mount"]
      123 MOVE                             R5 R3
      124 GETUPVAL                         R6 8
      125 CALL                             R4 2 1
      126 SETUPVAL                         R4 12
      127 GETUPVAL                         R4 8
      128 LOADB                            R5 1
      129 SETTABLEKS                       R5 R4 K30 ["Enabled"]
      131 GETUPVAL                         R4 17
      132 JUMPIFNOT                        R4 ; [+28]
      133 GETIMPORT                        R4 K1 [game]
      135 LOADK                            R6 K31 ["StudioService"]
      136 NAMECALL                         R4 R4 K3 ["GetService"]
      138 CALL                             R4 2 1
      139 NAMECALL                         R4 R4 K32 ["HasInternalPermission"]
      141 CALL                             R4 1 1
      142 JUMPIFNOT                        R4 ; [+18]
      143 GETUPVAL                         R4 19
      144 GETTABLEKS                       R4 R4 K33 ["Packages"]
      146 GETTABLEKS                       R4 R4 K34 ["DeveloperTools"]
      148 GETTABLEKS                       R4 R4 K35 ["forPlugin"]
      150 LOADK                            R5 K36 ["Game Settings"]
      151 GETUPVAL                         R6 6
      152 CALL                             R4 2 1
      153 SETUPVAL                         R4 18
      154 GETUPVAL                         R4 18
      155 LOADK                            R6 K37 ["Roact tree"]
      156 GETUPVAL                         R7 12
      157 GETUPVAL                         R8 2
      158 NAMECALL                         R4 R4 K38 ["addRoactTree"]
      160 CALL                             R4 4 0
      161 GETUPVAL                         R4 20
      162 GETTABLEKS                       R4 R4 K39 ["onOpenEvent"]
      164 GETUPVAL                         R5 6
      165 NAMECALL                         R5 R5 K40 ["GetStudioUserId"]
      167 CALL                             R5 1 1
      168 MOVE                             R6 R0
      169 CALL                             R4 2 0
      170 GETIMPORT                        R4 K42 [tick]
      172 CALL                             R4 0 1
      173 SETUPVAL                         R4 21
      174 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 JUMPIFNOT                        R0 ; [+7]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K1 ["unmount"]
       13 GETUPVAL                         R1 1
       14 CALL                             R0 1 0
       15 LOADNIL                          R0
       16 SETUPVAL                         R0 1
       17 GETUPVAL                         R0 3
       18 JUMPIFNOT                        R0 ; [+6]
       19 GETUPVAL                         R0 3
       20 NAMECALL                         R0 R0 K2 ["destroy"]
       22 CALL                             R0 1 0
       23 LOADNIL                          R0
       24 SETUPVAL                         R0 3
       25 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["start"]
        3 GETIMPORT                        R1 K2 [game]
        5 GETTABLEKS                       R1 R1 K3 ["GameId"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R1 K1 [game]
        3 GETTABLEKS                       R1 R1 K2 ["GameId"]
        5 GETIMPORT                        R2 K1 [game]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["Status"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+28]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R4 R0 K0 ["Status"]
        8 GETUPVAL                         R5 2
        9 GETTABLEKS                       R5 R5 K1 ["Closed"]
       11 JUMPIFNOTEQ                      R4 R5 ; [+2]
       13 LOADB                            R3 0 +1
       14 LOADB                            R3 1
       15 NAMECALL                         R1 R1 K2 ["SetActive"]
       17 CALL                             R1 2 0
       18 GETUPVAL                         R1 3
       19 GETTABLEKS                       R3 R0 K0 ["Status"]
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K3 ["Working"]
       24 JUMPIFNOTEQ                      R3 R4 ; [+2]
       26 LOADB                            R2 0 +1
       27 LOADB                            R2 1
       28 CALL                             R1 1 0
       29 GETTABLEKS                       R1 R0 K0 ["Status"]
       31 SETUPVAL                         R1 0
       32 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K1 [game]
        3 GETTABLEKS                       R2 R2 K2 ["GameId"]
        5 GETIMPORT                        R3 K1 [game]
        7 MOVE                             R4 R0
        8 CALL                             R1 3 0
        9 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Name"]
        4 SETTABLEKS                       R1 R0 K0 ["Name"]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K1 ["Unloading"]
        9 GETUPVAL                         R2 2
       10 NAMECALL                         R0 R0 K2 ["Connect"]
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K3 ["mainButton"]
       16 GETUPVAL                         R1 4
       17 NAMECALL                         R1 R1 K4 ["IsEdit"]
       19 CALL                             R1 1 1
       20 JUMPIFNOT                        R1 ; [+60]
       21 GETUPVAL                         R1 5
       22 JUMPIFNOT                        R1 ; [+20]
       23 GETUPVAL                         R1 5
       24 GETTABLEKS                       R1 R1 K5 ["start"]
       26 GETIMPORT                        R2 K7 [game]
       28 GETTABLEKS                       R2 R2 K8 ["GameId"]
       30 CALL                             R1 1 0
       31 GETIMPORT                        R1 K7 [game]
       33 LOADK                            R3 K8 ["GameId"]
       34 NAMECALL                         R1 R1 K9 ["GetPropertyChangedSignal"]
       36 CALL                             R1 2 1
       37 NEWCLOSURE                       R3 P0
       38 CAPTURE                          UPVAL U5
       39 NAMECALL                         R1 R1 K2 ["Connect"]
       41 CALL                             R1 2 1
       42 SETUPVAL                         R1 6
       43 GETUPVAL                         R1 7
       44 CALL                             R1 0 0
       45 LOADB                            R1 1
       46 SETTABLEKS                       R1 R0 K10 ["ClickableWhenViewportHidden"]
       48 LOADB                            R1 1
       49 SETTABLEKS                       R1 R0 K11 ["Enabled"]
       51 GETUPVAL                         R1 3
       52 GETTABLEKS                       R1 R1 K12 ["mainButtonClickedSignal"]
       54 NEWCLOSURE                       R3 P1
       55 CAPTURE                          UPVAL U8
       56 NAMECALL                         R1 R1 K2 ["Connect"]
       58 CALL                             R1 2 0
       59 GETUPVAL                         R1 9
       60 GETTABLEKS                       R1 R1 K13 ["changed"]
       62 NEWCLOSURE                       R3 P2
       63 CAPTURE                          UPVAL U10
       64 CAPTURE                          VAL R0
       65 CAPTURE                          UPVAL U11
       66 CAPTURE                          UPVAL U12
       67 NAMECALL                         R1 R1 K14 ["connect"]
       69 CALL                             R1 2 0
       70 GETUPVAL                         R2 3
       71 GETTABLEKS                       R2 R2 K16 ["signals"]
       73 GETTABLEKS                       R1 R2 K15 ["StudioService.OnOpenGameSettings"]
       75 NEWCLOSURE                       R3 P3
       76 CAPTURE                          UPVAL U8
       77 NAMECALL                         R1 R1 K2 ["Connect"]
       79 CALL                             R1 2 0
       80 RETURN                           R0 0
       81 LOADB                            R1 0
       82 SETTABLEKS                       R1 R0 K11 ["Enabled"]
       84 RETURN                           R0 0

PROTO_23:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETIMPORT                        R2 K1 [script]
        4 GETTABLEKS                       R2 R2 K2 ["Parent"]
        6 GETTABLEKS                       R2 R2 K2 ["Parent"]
        8 GETIMPORT                        R3 K4 [game]
       10 LOADK                            R5 K5 ["DebugBuiltInPluginModalsNotBlocking"]
       11 NAMECALL                         R3 R3 K6 ["GetFastFlag"]
       13 CALL                             R3 2 1
       14 GETIMPORT                        R4 K4 [game]
       16 LOADK                            R6 K7 ["DeveloperSubscriptionsEnabled"]
       17 NAMECALL                         R4 R4 K6 ["GetFastFlag"]
       19 CALL                             R4 2 1
       20 GETIMPORT                        R5 K4 [game]
       22 LOADK                            R7 K8 ["GameSettingsRoactInspector"]
       23 LOADB                            R8 0
       24 NAMECALL                         R5 R5 K9 ["DefineFastFlag"]
       26 CALL                             R5 3 1
       27 GETIMPORT                        R6 K4 [game]
       29 LOADK                            R8 K10 ["TranslateGameModeratedErrors"]
       30 LOADB                            R9 0
       31 NAMECALL                         R6 R6 K9 ["DefineFastFlag"]
       33 CALL                             R6 3 1
       34 GETIMPORT                        R7 K4 [game]
       36 LOADK                            R9 K11 ["RemoveGameSettingsMonetizationPage"]
       37 NAMECALL                         R7 R7 K6 ["GetFastFlag"]
       39 CALL                             R7 2 1
       40 GETIMPORT                        R8 K13 [require]
       42 GETTABLEKS                       R9 R2 K14 ["Src"]
       44 GETTABLEKS                       R9 R9 K15 ["Flags"]
       46 GETTABLEKS                       R9 R9 K16 ["getFFlagGameSettingsGameToExperience"]
       48 CALL                             R8 1 1
       49 CALL                             R8 0 1
       50 GETIMPORT                        R9 K13 [require]
       52 GETTABLEKS                       R10 R2 K14 ["Src"]
       54 GETTABLEKS                       R10 R10 K15 ["Flags"]
       56 GETTABLEKS                       R10 R10 K17 ["getFFlagGameSettingsSduiGameDetails"]
       58 CALL                             R9 1 1
       59 CALL                             R9 0 1
       60 GETIMPORT                        R10 K4 [game]
       62 LOADK                            R12 K18 ["RunService"]
       63 NAMECALL                         R10 R10 K19 ["GetService"]
       65 CALL                             R10 2 1
       66 GETIMPORT                        R11 K4 [game]
       68 LOADK                            R13 K20 ["HttpService"]
       69 NAMECALL                         R11 R11 K19 ["GetService"]
       71 CALL                             R11 2 1
       72 GETIMPORT                        R12 K13 [require]
       74 GETTABLEKS                       R13 R2 K21 ["Packages"]
       76 GETTABLEKS                       R13 R13 K22 ["Roact"]
       78 CALL                             R12 1 1
       79 GETIMPORT                        R13 K13 [require]
       81 GETTABLEKS                       R14 R2 K21 ["Packages"]
       83 GETTABLEKS                       R14 R14 K23 ["Rodux"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K13 [require]
       88 GETTABLEKS                       R15 R2 K21 ["Packages"]
       90 GETTABLEKS                       R15 R15 K24 ["Cryo"]
       92 CALL                             R14 1 1
       93 GETIMPORT                        R15 K13 [require]
       95 GETTABLEKS                       R16 R2 K21 ["Packages"]
       97 GETTABLEKS                       R16 R16 K25 ["Framework"]
       99 CALL                             R15 1 1
      100 GETTABLEKS                       R16 R15 K26 ["ContextServices"]
      102 GETTABLEKS                       R17 R15 K27 ["Util"]
      104 GETTABLEKS                       R18 R17 K28 ["Promise"]
      106 GETIMPORT                        R19 K13 [require]
      108 GETTABLEKS                       R20 R2 K14 ["Src"]
      110 GETTABLEKS                       R20 R20 K29 ["Components"]
      112 GETTABLEKS                       R20 R20 K30 ["MainView"]
      114 CALL                             R19 1 1
      115 GETIMPORT                        R20 K13 [require]
      117 GETTABLEKS                       R21 R2 K14 ["Src"]
      119 GETTABLEKS                       R21 R21 K29 ["Components"]
      121 GETTABLEKS                       R21 R21 K31 ["Dialog"]
      123 GETTABLEKS                       R21 R21 K32 ["SimpleDialog"]
      125 CALL                             R20 1 1
      126 GETIMPORT                        R21 K13 [require]
      128 GETTABLEKS                       R22 R2 K14 ["Src"]
      130 GETTABLEKS                       R22 R22 K33 ["Reducers"]
      132 GETTABLEKS                       R22 R22 K34 ["MainReducer"]
      134 CALL                             R21 1 1
      135 GETIMPORT                        R22 K13 [require]
      137 GETTABLEKS                       R23 R2 K14 ["Src"]
      139 GETTABLEKS                       R23 R23 K29 ["Components"]
      141 GETTABLEKS                       R23 R23 K35 ["ExternalServicesWrapper"]
      143 CALL                             R22 1 1
      144 GETIMPORT                        R23 K13 [require]
      146 GETTABLEKS                       R24 R2 K14 ["Src"]
      148 GETTABLEKS                       R24 R24 K27 ["Util"]
      150 GETTABLEKS                       R24 R24 K36 ["MakeTheme"]
      152 CALL                             R23 1 1
      153 GETIMPORT                        R24 K13 [require]
      155 GETTABLEKS                       R25 R2 K14 ["Src"]
      157 GETTABLEKS                       R25 R25 K26 ["ContextServices"]
      159 GETTABLEKS                       R25 R25 K37 ["Networking"]
      161 CALL                             R24 1 1
      162 GETIMPORT                        R25 K13 [require]
      164 GETTABLEKS                       R26 R2 K14 ["Src"]
      166 GETTABLEKS                       R26 R26 K38 ["Controllers"]
      168 GETTABLEKS                       R26 R26 K39 ["GameInfoController"]
      170 CALL                             R25 1 1
      171 GETIMPORT                        R26 K13 [require]
      173 GETTABLEKS                       R27 R2 K14 ["Src"]
      175 GETTABLEKS                       R27 R27 K38 ["Controllers"]
      177 GETTABLEKS                       R27 R27 K40 ["GameMetadataController"]
      179 CALL                             R26 1 1
      180 GETIMPORT                        R27 K13 [require]
      182 GETTABLEKS                       R28 R2 K14 ["Src"]
      184 GETTABLEKS                       R28 R28 K38 ["Controllers"]
      186 GETTABLEKS                       R28 R28 K41 ["GroupMetadataController"]
      188 CALL                             R27 1 1
      189 GETIMPORT                        R28 K13 [require]
      191 GETTABLEKS                       R29 R2 K42 ["Pages"]
      193 GETTABLEKS                       R29 R29 K43 ["PermissionsPage"]
      195 GETTABLEKS                       R29 R29 K38 ["Controllers"]
      197 GETTABLEKS                       R29 R29 K44 ["GamePermissionsController"]
      199 CALL                             R28 1 1
      200 GETIMPORT                        R29 K13 [require]
      202 GETTABLEKS                       R30 R2 K14 ["Src"]
      204 GETTABLEKS                       R30 R30 K38 ["Controllers"]
      206 GETTABLEKS                       R30 R30 K45 ["GameOptionsController"]
      208 CALL                             R29 1 1
      209 GETIMPORT                        R30 K13 [require]
      211 GETTABLEKS                       R31 R2 K42 ["Pages"]
      213 GETTABLEKS                       R31 R31 K46 ["CommunicationPage"]
      215 GETTABLEKS                       R31 R31 K38 ["Controllers"]
      217 GETTABLEKS                       R31 R31 K47 ["CommunicationController"]
      219 CALL                             R30 1 1
      220 GETIMPORT                        R31 K13 [require]
      222 GETTABLEKS                       R32 R2 K42 ["Pages"]
      224 GETTABLEKS                       R32 R32 K48 ["MonetizationPage"]
      226 GETTABLEKS                       R32 R32 K38 ["Controllers"]
      228 GETTABLEKS                       R32 R32 K49 ["MonetizationController"]
      230 CALL                             R31 1 1
      231 GETIMPORT                        R32 K13 [require]
      233 GETTABLEKS                       R33 R2 K42 ["Pages"]
      235 GETTABLEKS                       R33 R33 K48 ["MonetizationPage"]
      237 GETTABLEKS                       R33 R33 K38 ["Controllers"]
      239 GETTABLEKS                       R33 R33 K50 ["DevSubsController"]
      241 CALL                             R32 1 1
      242 GETIMPORT                        R33 K13 [require]
      244 GETTABLEKS                       R34 R2 K14 ["Src"]
      246 GETTABLEKS                       R34 R34 K38 ["Controllers"]
      248 GETTABLEKS                       R34 R34 K51 ["PlacesController"]
      250 CALL                             R33 1 1
      251 GETIMPORT                        R34 K13 [require]
      253 GETTABLEKS                       R35 R2 K14 ["Src"]
      255 GETTABLEKS                       R35 R35 K38 ["Controllers"]
      257 GETTABLEKS                       R35 R35 K52 ["PolicyInfoController"]
      259 CALL                             R34 1 1
      260 GETIMPORT                        R35 K13 [require]
      262 GETTABLEKS                       R36 R2 K42 ["Pages"]
      264 GETTABLEKS                       R36 R36 K53 ["SecurityPage"]
      266 GETTABLEKS                       R36 R36 K38 ["Controllers"]
      268 GETTABLEKS                       R36 R36 K54 ["SecurityController"]
      270 CALL                             R35 1 1
      271 GETIMPORT                        R36 K13 [require]
      273 GETTABLEKS                       R37 R2 K14 ["Src"]
      275 GETTABLEKS                       R37 R37 K27 ["Util"]
      277 GETTABLEKS                       R37 R37 K55 ["CurrentStatus"]
      279 CALL                             R36 1 1
      280 GETIMPORT                        R37 K13 [require]
      282 GETTABLEKS                       R38 R2 K14 ["Src"]
      284 GETTABLEKS                       R38 R38 K56 ["Actions"]
      286 GETTABLEKS                       R38 R38 K57 ["ResetStore"]
      288 CALL                             R37 1 1
      289 GETIMPORT                        R38 K13 [require]
      291 GETTABLEKS                       R39 R2 K14 ["Src"]
      293 GETTABLEKS                       R39 R39 K56 ["Actions"]
      295 GETTABLEKS                       R39 R39 K58 ["SetCurrentStatus"]
      297 CALL                             R38 1 1
      298 GETIMPORT                        R39 K13 [require]
      300 GETTABLEKS                       R40 R2 K14 ["Src"]
      302 GETTABLEKS                       R40 R40 K56 ["Actions"]
      304 GETTABLEKS                       R40 R40 K59 ["DiscardChanges"]
      306 CALL                             R39 1 1
      307 GETIMPORT                        R40 K13 [require]
      309 GETTABLEKS                       R41 R2 K14 ["Src"]
      311 GETTABLEKS                       R41 R41 K56 ["Actions"]
      313 GETTABLEKS                       R41 R41 K60 ["SetGameId"]
      315 CALL                             R40 1 1
      316 GETIMPORT                        R41 K13 [require]
      318 GETTABLEKS                       R42 R2 K14 ["Src"]
      320 GETTABLEKS                       R42 R42 K56 ["Actions"]
      322 GETTABLEKS                       R42 R42 K61 ["SetGame"]
      324 CALL                             R41 1 1
      325 GETIMPORT                        R42 K13 [require]
      327 GETTABLEKS                       R43 R2 K14 ["Src"]
      329 GETTABLEKS                       R43 R43 K27 ["Util"]
      331 GETTABLEKS                       R43 R43 K62 ["isEmpty"]
      333 CALL                             R42 1 1
      334 GETIMPORT                        R43 K13 [require]
      336 GETTABLEKS                       R44 R2 K14 ["Src"]
      338 GETTABLEKS                       R44 R44 K27 ["Util"]
      340 GETTABLEKS                       R44 R44 K63 ["Analytics"]
      342 CALL                             R43 1 1
      343 GETIMPORT                        R44 K13 [require]
      345 GETTABLEKS                       R45 R2 K14 ["Src"]
      347 GETTABLEKS                       R45 R45 K64 ["Sdui"]
      349 GETTABLEKS                       R45 R45 K65 ["SduiDirtyRegistry"]
      351 CALL                             R44 1 1
      352 JUMPIFNOT                        R9 ; [+10]
      353 GETIMPORT                        R45 K13 [require]
      355 GETTABLEKS                       R46 R2 K14 ["Src"]
      357 GETTABLEKS                       R46 R46 K64 ["Sdui"]
      359 GETTABLEKS                       R46 R46 K66 ["GameDetailsPrewarm"]
      361 CALL                             R45 1 1
      362 JUMP                             ; [+1]
      363 LOADNIL                          R45
      364 LOADNIL                          R46
      365 LOADNIL                          R47
      366 LOADNIL                          R48
      367 LOADNIL                          R49
      368 LOADNIL                          R50
      369 NEWTABLE                         R51 16 0
      371 GETTABLEKS                       R52 R24 K67 ["new"]
      373 CALL                             R52 0 1
      374 GETTABLEKS                       R53 R25 K67 ["new"]
      376 NAMECALL                         R54 R52 K68 ["get"]
      378 CALL                             R54 1 -1
      379 CALL                             R53 -1 1
      380 GETTABLEKS                       R54 R26 K67 ["new"]
      382 NAMECALL                         R55 R52 K68 ["get"]
      384 CALL                             R55 1 -1
      385 CALL                             R54 -1 1
      386 GETTABLEKS                       R55 R27 K67 ["new"]
      388 NAMECALL                         R56 R52 K68 ["get"]
      390 CALL                             R56 1 -1
      391 CALL                             R55 -1 1
      392 JUMPIFNOT                        R7 ; [+2]
      393 LOADNIL                          R56
      394 JUMP                             ; [+6]
      395 GETTABLEKS                       R56 R28 K67 ["new"]
      397 NAMECALL                         R57 R52 K68 ["get"]
      399 CALL                             R57 1 -1
      400 CALL                             R56 -1 1
      401 JUMPIFNOT                        R7 ; [+2]
      402 LOADNIL                          R57
      403 JUMP                             ; [+6]
      404 GETTABLEKS                       R57 R31 K67 ["new"]
      406 NAMECALL                         R58 R52 K68 ["get"]
      408 CALL                             R58 1 -1
      409 CALL                             R57 -1 1
      410 JUMPIFNOT                        R7 ; [+2]
      411 LOADNIL                          R58
      412 JUMP                             ; [+9]
      413 JUMPIFNOT                        R4 ; [+7]
      414 GETTABLEKS                       R58 R32 K67 ["new"]
      416 NAMECALL                         R59 R52 K68 ["get"]
      418 CALL                             R59 1 -1
      419 CALL                             R58 -1 1
      420 JUMPIF                           R58 ; [+1]
      421 LOADNIL                          R58
      422 GETTABLEKS                       R59 R29 K67 ["new"]
      424 CALL                             R59 0 1
      425 GETTABLEKS                       R60 R30 K67 ["new"]
      427 NAMECALL                         R61 R52 K68 ["get"]
      429 CALL                             R61 1 -1
      430 CALL                             R60 -1 1
      431 GETTABLEKS                       R61 R35 K67 ["new"]
      433 NAMECALL                         R62 R52 K68 ["get"]
      435 CALL                             R62 1 -1
      436 CALL                             R61 -1 1
      437 GETTABLEKS                       R62 R33 K67 ["new"]
      439 NAMECALL                         R63 R52 K68 ["get"]
      441 CALL                             R63 1 -1
      442 CALL                             R62 -1 1
      443 GETTABLEKS                       R63 R34 K67 ["new"]
      445 NAMECALL                         R64 R52 K68 ["get"]
      447 CALL                             R64 1 -1
      448 CALL                             R63 -1 1
      449 NAMECALL                         R64 R52 K68 ["get"]
      451 CALL                             R64 1 1
      452 SETTABLEKS                       R64 R51 K69 ["networking"]
      454 SETTABLEKS                       R53 R51 K70 ["gameInfoController"]
      456 SETTABLEKS                       R54 R51 K71 ["gameMetadataController"]
      458 SETTABLEKS                       R55 R51 K72 ["groupMetadataController"]
      460 SETTABLEKS                       R56 R51 K73 ["gamePermissionsController"]
      462 SETTABLEKS                       R59 R51 K74 ["gameOptionsController"]
      464 SETTABLEKS                       R60 R51 K75 ["communicationController"]
      466 SETTABLEKS                       R57 R51 K76 ["monetizationController"]
      468 SETTABLEKS                       R58 R51 K77 ["devSubsController"]
      470 SETTABLEKS                       R61 R51 K78 ["universePermissionsController"]
      472 SETTABLEKS                       R62 R51 K79 ["placesController"]
      474 SETTABLEKS                       R63 R51 K80 ["policyInfoController"]
      476 GETTABLEKS                       R64 R17 K81 ["ThunkWithArgsMiddleware"]
      478 MOVE                             R65 R51
      479 CALL                             R64 1 1
      480 NEWTABLE                         R65 0 1
      482 MOVE                             R66 R64
      483 SETLIST                          R65 R66 1 [1]
      485 GETTABLEKS                       R66 R13 K82 ["Store"]
      487 GETTABLEKS                       R66 R66 K67 ["new"]
      489 MOVE                             R67 R21
      490 LOADNIL                          R68
      491 MOVE                             R69 R65
      492 CALL                             R66 3 1
      493 GETTABLEKS                       R67 R36 K83 ["Open"]
      495 GETTABLEKS                       R68 R2 K14 ["Src"]
      497 GETTABLEKS                       R68 R68 K84 ["Resources"]
      499 GETTABLEKS                       R68 R68 K85 ["SourceStrings"]
      501 GETTABLEKS                       R69 R2 K14 ["Src"]
      503 GETTABLEKS                       R69 R69 K84 ["Resources"]
      505 GETTABLEKS                       R69 R69 K86 ["LocalizedStrings"]
      507 GETTABLEKS                       R70 R16 K87 ["Localization"]
      509 GETTABLEKS                       R70 R70 K67 ["new"]
      511 DUPTABLE                         R71 K93 [{["pluginName"] = "GameSettings", ["stringResourceTable"], ["translationResourceTable"], ["libraries"]}]
      512 SETTABLEKS                       R68 R71 K90 ["stringResourceTable"]
      514 SETTABLEKS                       R69 R71 K91 ["translationResourceTable"]
      516 NEWTABLE                         R72 1 0
      518 GETTABLEKS                       R73 R15 K84 ["Resources"]
      520 GETTABLEKS                       R73 R73 K94 ["LOCALIZATION_PROJECT_NAME"]
      522 DUPTABLE                         R74 K95 [{"stringResourceTable", "translationResourceTable"}]
      523 GETTABLEKS                       R75 R15 K84 ["Resources"]
      525 GETTABLEKS                       R75 R75 K85 ["SourceStrings"]
      527 SETTABLEKS                       R75 R74 K90 ["stringResourceTable"]
      529 GETTABLEKS                       R75 R15 K84 ["Resources"]
      531 GETTABLEKS                       R75 R75 K86 ["LocalizedStrings"]
      533 SETTABLEKS                       R75 R74 K91 ["translationResourceTable"]
      535 SETTABLE                         R74 R72 R73
      536 SETTABLEKS                       R72 R71 K92 ["libraries"]
      538 CALL                             R70 1 1
      539 JUMPIFNOT                        R6 ; [+2]
      540 SETTABLEKS                       R70 R51 K96 ["localization"]
      542 NEWCLOSURE                       R71 P0
      543 CAPTURE                          REF R47
      544 NEWCLOSURE                       R72 P1
      545 CAPTURE                          VAL R18
      546 CAPTURE                          VAL R71
      547 CAPTURE                          VAL R0
      548 CAPTURE                          VAL R11
      549 CAPTURE                          VAL R3
      550 CAPTURE                          VAL R12
      551 CAPTURE                          VAL R22
      552 CAPTURE                          VAL R23
      553 CAPTURE                          VAL R70
      554 CAPTURE                          REF R47
      555 CAPTURE                          VAL R14
      556 NEWCLOSURE                       R73 P2
      557 CAPTURE                          REF R48
      558 CAPTURE                          VAL R43
      559 NEWCLOSURE                       R74 P3
      560 CAPTURE                          VAL R66
      561 CAPTURE                          VAL R36
      562 CAPTURE                          VAL R39
      563 CAPTURE                          VAL R38
      564 CAPTURE                          REF R47
      565 CAPTURE                          VAL R12
      566 CAPTURE                          REF R46
      567 CAPTURE                          VAL R44
      568 CAPTURE                          VAL R5
      569 CAPTURE                          REF R49
      570 CAPTURE                          REF R48
      571 CAPTURE                          VAL R43
      572 CAPTURE                          VAL R42
      573 CAPTURE                          VAL R70
      574 CAPTURE                          VAL R20
      575 CAPTURE                          VAL R18
      576 CAPTURE                          VAL R71
      577 CAPTURE                          VAL R0
      578 CAPTURE                          VAL R11
      579 CAPTURE                          VAL R3
      580 CAPTURE                          VAL R22
      581 CAPTURE                          VAL R23
      582 CAPTURE                          VAL R14
      583 NEWCLOSURE                       R75 P4
      584 CAPTURE                          VAL R2
      585 CAPTURE                          REF R47
      586 CAPTURE                          VAL R0
      587 CAPTURE                          VAL R3
      588 CAPTURE                          VAL R8
      589 CAPTURE                          VAL R70
      590 CAPTURE                          VAL R74
      591 NEWCLOSURE                       R76 P5
      592 CAPTURE                          VAL R66
      593 CAPTURE                          VAL R36
      594 CAPTURE                          VAL R12
      595 CAPTURE                          VAL R22
      596 CAPTURE                          VAL R72
      597 CAPTURE                          VAL R23
      598 CAPTURE                          VAL R0
      599 CAPTURE                          VAL R70
      600 CAPTURE                          REF R47
      601 CAPTURE                          VAL R19
      602 CAPTURE                          VAL R74
      603 CAPTURE                          VAL R44
      604 CAPTURE                          REF R46
      605 CAPTURE                          VAL R38
      606 CAPTURE                          VAL R37
      607 CAPTURE                          VAL R40
      608 CAPTURE                          VAL R41
      609 CAPTURE                          VAL R5
      610 CAPTURE                          REF R49
      611 CAPTURE                          VAL R2
      612 CAPTURE                          VAL R43
      613 CAPTURE                          REF R48
      614 NEWCLOSURE                       R77 P6
      615 CAPTURE                          REF R50
      616 CAPTURE                          REF R46
      617 CAPTURE                          VAL R12
      618 CAPTURE                          REF R49
      619 NEWCLOSURE                       R78 P7
      620 CAPTURE                          VAL R0
      621 CAPTURE                          VAL R2
      622 CAPTURE                          VAL R77
      623 CAPTURE                          VAL R1
      624 CAPTURE                          VAL R10
      625 CAPTURE                          VAL R45
      626 CAPTURE                          REF R50
      627 CAPTURE                          VAL R75
      628 CAPTURE                          VAL R76
      629 CAPTURE                          VAL R66
      630 CAPTURE                          REF R67
      631 CAPTURE                          VAL R36
      632 CAPTURE                          VAL R71
      633 MOVE                             R79 R78
      634 CALL                             R79 0 0
      635 CLOSEUPVALS                      R46
      636 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_23]
        2 RETURN                           R0 1
