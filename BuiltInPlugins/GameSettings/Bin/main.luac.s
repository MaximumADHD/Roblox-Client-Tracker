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
       46 DUPTABLE                         R5 K17 [{"theme", "mouse", "localization", "pluginGui", "plugin", "design"}]
       47 GETUPVAL                         R6 7
       48 CALL                             R6 0 1
       49 SETTABLEKS                       R6 R5 K11 ["theme"]
       51 GETUPVAL                         R6 2
       52 NAMECALL                         R6 R6 K18 ["GetMouse"]
       54 CALL                             R6 1 1
       55 SETTABLEKS                       R6 R5 K12 ["mouse"]
       57 GETUPVAL                         R6 8
       58 SETTABLEKS                       R6 R5 K13 ["localization"]
       60 GETUPVAL                         R6 9
       61 SETTABLEKS                       R6 R5 K14 ["pluginGui"]
       63 GETUPVAL                         R6 2
       64 SETTABLEKS                       R6 R5 K15 ["plugin"]
       66 GETUPVAL                         R6 10
       67 SETTABLEKS                       R6 R5 K16 ["design"]
       69 DUPTABLE                         R6 K20 [{"Content"}]
       70 GETUPVAL                         R7 5
       71 GETTABLEKS                       R7 R7 K10 ["createElement"]
       73 GETUPVAL                         R8 11
       74 GETUPVAL                         R9 12
       75 GETTABLEKS                       R9 R9 K21 ["Dictionary"]
       77 GETTABLEKS                       R9 R9 K22 ["join"]
       79 GETUPVAL                         R10 1
       80 DUPTABLE                         R11 K24 [{"OnResult"}]
       81 NEWCLOSURE                       R12 P0
       82 CAPTURE                          UPVAL U5
       83 CAPTURE                          REF R0
       84 CAPTURE                          REF R2
       85 CAPTURE                          UPVAL U0
       86 CAPTURE                          UPVAL U13
       87 SETTABLEKS                       R12 R11 K23 ["OnResult"]
       89 CALL                             R9 2 -1
       90 CALL                             R7 -1 1
       91 SETTABLEKS                       R7 R6 K19 ["Content"]
       93 CALL                             R3 3 1
       94 NEWCLOSURE                       R6 P1
       95 CAPTURE                          UPVAL U5
       96 CAPTURE                          REF R0
       97 CAPTURE                          REF R2
       98 CAPTURE                          UPVAL U0
       99 CAPTURE                          UPVAL U13
      100 NAMECALL                         R4 R2 K25 ["BindToClose"]
      102 CALL                             R4 2 0
      103 GETUPVAL                         R4 5
      104 GETTABLEKS                       R4 R4 K26 ["mount"]
      106 MOVE                             R5 R3
      107 MOVE                             R6 R2
      108 CALL                             R4 2 1
      109 MOVE                             R0 R4
      110 CLOSEUPVALS                      R0
      111 RETURN                           R0 0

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
       15 CAPTURE                          UPVAL U12
       16 CAPTURE                          VAL R0
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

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
       14 CAPTURE                          UPVAL U10
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U11
       17 CALL                             R2 1 -1
       18 RETURN                           R2 -1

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
       43 JUMPIFEQ                         R2 R4 ; [+164]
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
       75 JUMPIFNOT                        R5 ; [+80]
       76 JUMPIFNOT                        R0 ; [+5]
       77 GETUPVAL                         R6 7
       78 GETTABLEKS                       R6 R6 K4 ["hasDirty"]
       80 CALL                             R6 0 1
       81 JUMPIFNOT                        R6 ; [+74]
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
      141 CAPTURE                          UPVAL U22
      142 CAPTURE                          VAL R8
      143 CAPTURE                          UPVAL U23
      144 CALL                             R10 1 1
      145 MOVE                             R7 R10
      146 NEWCLOSURE                       R9 P2
      147 CAPTURE                          VAL R3
      148 CAPTURE                          UPVAL U0
      149 CAPTURE                          UPVAL U3
      150 CAPTURE                          UPVAL U1
      151 CAPTURE                          UPVAL U4
      152 NAMECALL                         R7 R7 K25 ["andThen"]
      154 CALL                             R7 2 0
      155 RETURN                           R0 0
      156 GETUPVAL                         R6 0
      157 GETUPVAL                         R8 3
      158 GETUPVAL                         R9 1
      159 GETTABLEKS                       R9 R9 K5 ["Closed"]
      161 CALL                             R8 1 -1
      162 NAMECALL                         R6 R6 K8 ["dispatch"]
      164 CALL                             R6 -1 0
      165 GETUPVAL                         R6 4
      166 LOADB                            R7 0
      167 SETTABLEKS                       R7 R6 K26 ["Enabled"]
      169 GETUPVAL                         R6 5
      170 GETTABLEKS                       R6 R6 K27 ["unmount"]
      172 GETUPVAL                         R7 6
      173 CALL                             R6 1 0
      174 LOADNIL                          R6
      175 SETUPVAL                         R6 6
      176 GETUPVAL                         R6 7
      177 GETTABLEKS                       R6 R6 K28 ["clear"]
      179 CALL                             R6 0 0
      180 GETUPVAL                         R6 8
      181 JUMPIFNOT                        R6 ; [+8]
      182 GETUPVAL                         R6 9
      183 JUMPIFNOT                        R6 ; [+6]
      184 GETUPVAL                         R6 9
      185 NAMECALL                         R6 R6 K29 ["destroy"]
      187 CALL                             R6 1 0
      188 LOADNIL                          R6
      189 SETUPVAL                         R6 9
      190 GETUPVAL                         R6 10
      191 JUMPIFNOT                        R6 ; [+16]
      192 GETIMPORT                        R7 K31 [tick]
      194 CALL                             R7 0 1
      195 GETUPVAL                         R8 10
      196 SUB                              R6 R7 R8
      197 LOADNIL                          R7
      198 SETUPVAL                         R7 10
      199 GETUPVAL                         R7 11
      200 GETTABLEKS                       R7 R7 K32 ["onCloseEvent"]
      202 JUMPIFNOT                        R0 ; [+2]
      203 LOADK                            R8 K33 ["Save"]
      204 JUMP                             ; [+1]
      205 LOADK                            R8 K34 ["Cancel"]
      206 MOVE                             R9 R6
      207 CALL                             R7 2 0
      208 RETURN                           R0 0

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
       27 DUPTABLE                         R5 K17 [{"store", "showDialog", "design", "theme", "mouse", "localization", "pluginGui", "plugin"}]
       28 GETUPVAL                         R6 0
       29 SETTABLEKS                       R6 R5 K9 ["store"]
       31 GETUPVAL                         R6 4
       32 SETTABLEKS                       R6 R5 K10 ["showDialog"]
       34 GETUPVAL                         R6 5
       35 SETTABLEKS                       R6 R5 K11 ["design"]
       37 GETUPVAL                         R6 6
       38 CALL                             R6 0 1
       39 SETTABLEKS                       R6 R5 K12 ["theme"]
       41 GETUPVAL                         R6 7
       42 NAMECALL                         R6 R6 K18 ["GetMouse"]
       44 CALL                             R6 1 1
       45 SETTABLEKS                       R6 R5 K13 ["mouse"]
       47 GETUPVAL                         R6 8
       48 SETTABLEKS                       R6 R5 K14 ["localization"]
       50 GETUPVAL                         R6 9
       51 SETTABLEKS                       R6 R5 K15 ["pluginGui"]
       53 GETUPVAL                         R6 7
       54 SETTABLEKS                       R6 R5 K16 ["plugin"]
       56 DUPTABLE                         R6 K20 [{"mainView"}]
       57 GETUPVAL                         R7 2
       58 GETTABLEKS                       R7 R7 K8 ["createElement"]
       60 GETUPVAL                         R8 10
       61 DUPTABLE                         R9 K27 [{"OnClose", "HasOtherUnsavedChanges", "IsEditorOpen", "BlockForTeamCreate", "UnblockForTeamCreate", "FirstSelectedId"}]
       62 GETUPVAL                         R10 11
       63 SETTABLEKS                       R10 R9 K21 ["OnClose"]
       65 NEWCLOSURE                       R10 P0
       66 CAPTURE                          UPVAL U0
       67 CAPTURE                          UPVAL U12
       68 SETTABLEKS                       R10 R9 K22 ["HasOtherUnsavedChanges"]
       70 NEWCLOSURE                       R10 P1
       71 CAPTURE                          UPVAL U13
       72 CAPTURE                          UPVAL U9
       73 SETTABLEKS                       R10 R9 K23 ["IsEditorOpen"]
       75 NEWCLOSURE                       R10 P2
       76 CAPTURE                          UPVAL U0
       77 CAPTURE                          UPVAL U14
       78 CAPTURE                          UPVAL U1
       79 SETTABLEKS                       R10 R9 K24 ["BlockForTeamCreate"]
       81 NEWCLOSURE                       R10 P3
       82 CAPTURE                          UPVAL U13
       83 CAPTURE                          UPVAL U0
       84 CAPTURE                          UPVAL U1
       85 CAPTURE                          UPVAL U14
       86 SETTABLEKS                       R10 R9 K25 ["UnblockForTeamCreate"]
       88 SETTABLEKS                       R2 R9 K26 ["FirstSelectedId"]
       90 CALL                             R7 2 1
       91 SETTABLEKS                       R7 R6 K19 ["mainView"]
       93 CALL                             R3 3 1
       94 GETUPVAL                         R4 0
       95 GETUPVAL                         R6 15
       96 CALL                             R6 0 -1
       97 NAMECALL                         R4 R4 K28 ["dispatch"]
       99 CALL                             R4 -1 0
      100 GETUPVAL                         R4 0
      101 GETUPVAL                         R6 16
      102 MOVE                             R7 R0
      103 CALL                             R6 1 -1
      104 NAMECALL                         R4 R4 K28 ["dispatch"]
      106 CALL                             R4 -1 0
      107 GETUPVAL                         R4 0
      108 GETUPVAL                         R6 17
      109 MOVE                             R7 R1
      110 CALL                             R6 1 -1
      111 NAMECALL                         R4 R4 K28 ["dispatch"]
      113 CALL                             R4 -1 0
      114 GETUPVAL                         R4 0
      115 GETUPVAL                         R6 14
      116 GETUPVAL                         R7 1
      117 GETTABLEKS                       R7 R7 K29 ["Open"]
      119 CALL                             R6 1 -1
      120 NAMECALL                         R4 R4 K28 ["dispatch"]
      122 CALL                             R4 -1 0
      123 GETUPVAL                         R4 2
      124 GETTABLEKS                       R4 R4 K30 ["mount"]
      126 MOVE                             R5 R3
      127 GETUPVAL                         R6 9
      128 CALL                             R4 2 1
      129 SETUPVAL                         R4 13
      130 GETUPVAL                         R4 9
      131 LOADB                            R5 1
      132 SETTABLEKS                       R5 R4 K31 ["Enabled"]
      134 GETUPVAL                         R4 18
      135 JUMPIFNOT                        R4 ; [+28]
      136 GETIMPORT                        R4 K1 [game]
      138 LOADK                            R6 K32 ["StudioService"]
      139 NAMECALL                         R4 R4 K3 ["GetService"]
      141 CALL                             R4 2 1
      142 NAMECALL                         R4 R4 K33 ["HasInternalPermission"]
      144 CALL                             R4 1 1
      145 JUMPIFNOT                        R4 ; [+18]
      146 GETUPVAL                         R4 20
      147 GETTABLEKS                       R4 R4 K34 ["Packages"]
      149 GETTABLEKS                       R4 R4 K35 ["DeveloperTools"]
      151 GETTABLEKS                       R4 R4 K36 ["forPlugin"]
      153 LOADK                            R5 K37 ["Game Settings"]
      154 GETUPVAL                         R6 7
      155 CALL                             R4 2 1
      156 SETUPVAL                         R4 19
      157 GETUPVAL                         R4 19
      158 LOADK                            R6 K38 ["Roact tree"]
      159 GETUPVAL                         R7 13
      160 GETUPVAL                         R8 2
      161 NAMECALL                         R4 R4 K39 ["addRoactTree"]
      163 CALL                             R4 4 0
      164 GETUPVAL                         R4 21
      165 GETTABLEKS                       R4 R4 K40 ["onOpenEvent"]
      167 GETUPVAL                         R5 7
      168 NAMECALL                         R5 R5 K41 ["GetStudioUserId"]
      170 CALL                             R5 1 1
      171 MOVE                             R6 R0
      172 CALL                             R4 2 0
      173 GETIMPORT                        R4 K43 [tick]
      175 CALL                             R4 0 1
      176 SETUPVAL                         R4 22
      177 RETURN                           R0 0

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
      104 GETTABLEKS                       R18 R15 K28 ["Styling"]
      106 GETTABLEKS                       R18 R18 K29 ["registerPluginStyles"]
      108 GETIMPORT                        R19 K13 [require]
      110 GETTABLEKS                       R20 R2 K14 ["Src"]
      112 GETTABLEKS                       R20 R20 K15 ["Flags"]
      114 GETTABLEKS                       R20 R20 K30 ["getFFlagGameSettingsMigrateStyledDialog"]
      116 CALL                             R19 1 1
      117 GETTABLEKS                       R20 R17 K31 ["Promise"]
      119 GETIMPORT                        R21 K13 [require]
      121 GETTABLEKS                       R22 R2 K14 ["Src"]
      123 GETTABLEKS                       R22 R22 K32 ["Components"]
      125 GETTABLEKS                       R22 R22 K33 ["MainView"]
      127 CALL                             R21 1 1
      128 GETIMPORT                        R22 K13 [require]
      130 GETTABLEKS                       R23 R2 K14 ["Src"]
      132 GETTABLEKS                       R23 R23 K32 ["Components"]
      134 GETTABLEKS                       R23 R23 K34 ["Dialog"]
      136 GETTABLEKS                       R23 R23 K35 ["SimpleDialog"]
      138 CALL                             R22 1 1
      139 GETIMPORT                        R23 K13 [require]
      141 GETTABLEKS                       R24 R2 K14 ["Src"]
      143 GETTABLEKS                       R24 R24 K36 ["Reducers"]
      145 GETTABLEKS                       R24 R24 K37 ["MainReducer"]
      147 CALL                             R23 1 1
      148 GETIMPORT                        R24 K13 [require]
      150 GETTABLEKS                       R25 R2 K14 ["Src"]
      152 GETTABLEKS                       R25 R25 K32 ["Components"]
      154 GETTABLEKS                       R25 R25 K38 ["ExternalServicesWrapper"]
      156 CALL                             R24 1 1
      157 GETIMPORT                        R25 K13 [require]
      159 GETTABLEKS                       R26 R2 K14 ["Src"]
      161 GETTABLEKS                       R26 R26 K27 ["Util"]
      163 GETTABLEKS                       R26 R26 K39 ["MakeTheme"]
      165 CALL                             R25 1 1
      166 GETIMPORT                        R26 K13 [require]
      168 GETTABLEKS                       R27 R2 K14 ["Src"]
      170 GETTABLEKS                       R27 R27 K26 ["ContextServices"]
      172 GETTABLEKS                       R27 R27 K40 ["Networking"]
      174 CALL                             R26 1 1
      175 GETIMPORT                        R27 K13 [require]
      177 GETTABLEKS                       R28 R2 K14 ["Src"]
      179 GETTABLEKS                       R28 R28 K41 ["Controllers"]
      181 GETTABLEKS                       R28 R28 K42 ["GameInfoController"]
      183 CALL                             R27 1 1
      184 GETIMPORT                        R28 K13 [require]
      186 GETTABLEKS                       R29 R2 K14 ["Src"]
      188 GETTABLEKS                       R29 R29 K41 ["Controllers"]
      190 GETTABLEKS                       R29 R29 K43 ["GameMetadataController"]
      192 CALL                             R28 1 1
      193 GETIMPORT                        R29 K13 [require]
      195 GETTABLEKS                       R30 R2 K14 ["Src"]
      197 GETTABLEKS                       R30 R30 K41 ["Controllers"]
      199 GETTABLEKS                       R30 R30 K44 ["GroupMetadataController"]
      201 CALL                             R29 1 1
      202 GETIMPORT                        R30 K13 [require]
      204 GETTABLEKS                       R31 R2 K45 ["Pages"]
      206 GETTABLEKS                       R31 R31 K46 ["PermissionsPage"]
      208 GETTABLEKS                       R31 R31 K41 ["Controllers"]
      210 GETTABLEKS                       R31 R31 K47 ["GamePermissionsController"]
      212 CALL                             R30 1 1
      213 GETIMPORT                        R31 K13 [require]
      215 GETTABLEKS                       R32 R2 K14 ["Src"]
      217 GETTABLEKS                       R32 R32 K41 ["Controllers"]
      219 GETTABLEKS                       R32 R32 K48 ["GameOptionsController"]
      221 CALL                             R31 1 1
      222 GETIMPORT                        R32 K13 [require]
      224 GETTABLEKS                       R33 R2 K45 ["Pages"]
      226 GETTABLEKS                       R33 R33 K49 ["CommunicationPage"]
      228 GETTABLEKS                       R33 R33 K41 ["Controllers"]
      230 GETTABLEKS                       R33 R33 K50 ["CommunicationController"]
      232 CALL                             R32 1 1
      233 GETIMPORT                        R33 K13 [require]
      235 GETTABLEKS                       R34 R2 K45 ["Pages"]
      237 GETTABLEKS                       R34 R34 K51 ["MonetizationPage"]
      239 GETTABLEKS                       R34 R34 K41 ["Controllers"]
      241 GETTABLEKS                       R34 R34 K52 ["MonetizationController"]
      243 CALL                             R33 1 1
      244 GETIMPORT                        R34 K13 [require]
      246 GETTABLEKS                       R35 R2 K45 ["Pages"]
      248 GETTABLEKS                       R35 R35 K51 ["MonetizationPage"]
      250 GETTABLEKS                       R35 R35 K41 ["Controllers"]
      252 GETTABLEKS                       R35 R35 K53 ["DevSubsController"]
      254 CALL                             R34 1 1
      255 GETIMPORT                        R35 K13 [require]
      257 GETTABLEKS                       R36 R2 K14 ["Src"]
      259 GETTABLEKS                       R36 R36 K41 ["Controllers"]
      261 GETTABLEKS                       R36 R36 K54 ["PlacesController"]
      263 CALL                             R35 1 1
      264 GETIMPORT                        R36 K13 [require]
      266 GETTABLEKS                       R37 R2 K14 ["Src"]
      268 GETTABLEKS                       R37 R37 K41 ["Controllers"]
      270 GETTABLEKS                       R37 R37 K55 ["PolicyInfoController"]
      272 CALL                             R36 1 1
      273 GETIMPORT                        R37 K13 [require]
      275 GETTABLEKS                       R38 R2 K45 ["Pages"]
      277 GETTABLEKS                       R38 R38 K56 ["SecurityPage"]
      279 GETTABLEKS                       R38 R38 K41 ["Controllers"]
      281 GETTABLEKS                       R38 R38 K57 ["SecurityController"]
      283 CALL                             R37 1 1
      284 GETIMPORT                        R38 K13 [require]
      286 GETTABLEKS                       R39 R2 K14 ["Src"]
      288 GETTABLEKS                       R39 R39 K27 ["Util"]
      290 GETTABLEKS                       R39 R39 K58 ["CurrentStatus"]
      292 CALL                             R38 1 1
      293 GETIMPORT                        R39 K13 [require]
      295 GETTABLEKS                       R40 R2 K14 ["Src"]
      297 GETTABLEKS                       R40 R40 K59 ["Actions"]
      299 GETTABLEKS                       R40 R40 K60 ["ResetStore"]
      301 CALL                             R39 1 1
      302 GETIMPORT                        R40 K13 [require]
      304 GETTABLEKS                       R41 R2 K14 ["Src"]
      306 GETTABLEKS                       R41 R41 K59 ["Actions"]
      308 GETTABLEKS                       R41 R41 K61 ["SetCurrentStatus"]
      310 CALL                             R40 1 1
      311 GETIMPORT                        R41 K13 [require]
      313 GETTABLEKS                       R42 R2 K14 ["Src"]
      315 GETTABLEKS                       R42 R42 K59 ["Actions"]
      317 GETTABLEKS                       R42 R42 K62 ["DiscardChanges"]
      319 CALL                             R41 1 1
      320 GETIMPORT                        R42 K13 [require]
      322 GETTABLEKS                       R43 R2 K14 ["Src"]
      324 GETTABLEKS                       R43 R43 K59 ["Actions"]
      326 GETTABLEKS                       R43 R43 K63 ["SetGameId"]
      328 CALL                             R42 1 1
      329 GETIMPORT                        R43 K13 [require]
      331 GETTABLEKS                       R44 R2 K14 ["Src"]
      333 GETTABLEKS                       R44 R44 K59 ["Actions"]
      335 GETTABLEKS                       R44 R44 K64 ["SetGame"]
      337 CALL                             R43 1 1
      338 GETIMPORT                        R44 K13 [require]
      340 GETTABLEKS                       R45 R2 K14 ["Src"]
      342 GETTABLEKS                       R45 R45 K27 ["Util"]
      344 GETTABLEKS                       R45 R45 K65 ["isEmpty"]
      346 CALL                             R44 1 1
      347 GETIMPORT                        R45 K13 [require]
      349 GETTABLEKS                       R46 R2 K14 ["Src"]
      351 GETTABLEKS                       R46 R46 K27 ["Util"]
      353 GETTABLEKS                       R46 R46 K66 ["Analytics"]
      355 CALL                             R45 1 1
      356 GETIMPORT                        R46 K13 [require]
      358 GETTABLEKS                       R47 R2 K14 ["Src"]
      360 GETTABLEKS                       R47 R47 K67 ["Sdui"]
      362 GETTABLEKS                       R47 R47 K68 ["SduiDirtyRegistry"]
      364 CALL                             R46 1 1
      365 JUMPIFNOT                        R9 ; [+10]
      366 GETIMPORT                        R47 K13 [require]
      368 GETTABLEKS                       R48 R2 K14 ["Src"]
      370 GETTABLEKS                       R48 R48 K67 ["Sdui"]
      372 GETTABLEKS                       R48 R48 K69 ["GameDetailsPrewarm"]
      374 CALL                             R47 1 1
      375 JUMP                             ; [+1]
      376 LOADNIL                          R47
      377 LOADNIL                          R48
      378 LOADNIL                          R49
      379 LOADNIL                          R50
      380 LOADNIL                          R51
      381 LOADNIL                          R52
      382 NEWTABLE                         R53 16 0
      384 GETTABLEKS                       R54 R26 K70 ["new"]
      386 CALL                             R54 0 1
      387 GETTABLEKS                       R55 R27 K70 ["new"]
      389 NAMECALL                         R56 R54 K71 ["get"]
      391 CALL                             R56 1 -1
      392 CALL                             R55 -1 1
      393 GETTABLEKS                       R56 R28 K70 ["new"]
      395 NAMECALL                         R57 R54 K71 ["get"]
      397 CALL                             R57 1 -1
      398 CALL                             R56 -1 1
      399 GETTABLEKS                       R57 R29 K70 ["new"]
      401 NAMECALL                         R58 R54 K71 ["get"]
      403 CALL                             R58 1 -1
      404 CALL                             R57 -1 1
      405 JUMPIFNOT                        R7 ; [+2]
      406 LOADNIL                          R58
      407 JUMP                             ; [+6]
      408 GETTABLEKS                       R58 R30 K70 ["new"]
      410 NAMECALL                         R59 R54 K71 ["get"]
      412 CALL                             R59 1 -1
      413 CALL                             R58 -1 1
      414 JUMPIFNOT                        R7 ; [+2]
      415 LOADNIL                          R59
      416 JUMP                             ; [+6]
      417 GETTABLEKS                       R59 R33 K70 ["new"]
      419 NAMECALL                         R60 R54 K71 ["get"]
      421 CALL                             R60 1 -1
      422 CALL                             R59 -1 1
      423 JUMPIFNOT                        R7 ; [+2]
      424 LOADNIL                          R60
      425 JUMP                             ; [+9]
      426 JUMPIFNOT                        R4 ; [+7]
      427 GETTABLEKS                       R60 R34 K70 ["new"]
      429 NAMECALL                         R61 R54 K71 ["get"]
      431 CALL                             R61 1 -1
      432 CALL                             R60 -1 1
      433 JUMPIF                           R60 ; [+1]
      434 LOADNIL                          R60
      435 GETTABLEKS                       R61 R31 K70 ["new"]
      437 CALL                             R61 0 1
      438 GETTABLEKS                       R62 R32 K70 ["new"]
      440 NAMECALL                         R63 R54 K71 ["get"]
      442 CALL                             R63 1 -1
      443 CALL                             R62 -1 1
      444 GETTABLEKS                       R63 R37 K70 ["new"]
      446 NAMECALL                         R64 R54 K71 ["get"]
      448 CALL                             R64 1 -1
      449 CALL                             R63 -1 1
      450 GETTABLEKS                       R64 R35 K70 ["new"]
      452 NAMECALL                         R65 R54 K71 ["get"]
      454 CALL                             R65 1 -1
      455 CALL                             R64 -1 1
      456 GETTABLEKS                       R65 R36 K70 ["new"]
      458 NAMECALL                         R66 R54 K71 ["get"]
      460 CALL                             R66 1 -1
      461 CALL                             R65 -1 1
      462 NAMECALL                         R66 R54 K71 ["get"]
      464 CALL                             R66 1 1
      465 SETTABLEKS                       R66 R53 K72 ["networking"]
      467 SETTABLEKS                       R55 R53 K73 ["gameInfoController"]
      469 SETTABLEKS                       R56 R53 K74 ["gameMetadataController"]
      471 SETTABLEKS                       R57 R53 K75 ["groupMetadataController"]
      473 SETTABLEKS                       R58 R53 K76 ["gamePermissionsController"]
      475 SETTABLEKS                       R61 R53 K77 ["gameOptionsController"]
      477 SETTABLEKS                       R62 R53 K78 ["communicationController"]
      479 SETTABLEKS                       R59 R53 K79 ["monetizationController"]
      481 SETTABLEKS                       R60 R53 K80 ["devSubsController"]
      483 SETTABLEKS                       R63 R53 K81 ["universePermissionsController"]
      485 SETTABLEKS                       R64 R53 K82 ["placesController"]
      487 SETTABLEKS                       R65 R53 K83 ["policyInfoController"]
      489 GETTABLEKS                       R66 R17 K84 ["ThunkWithArgsMiddleware"]
      491 MOVE                             R67 R53
      492 CALL                             R66 1 1
      493 NEWTABLE                         R67 0 1
      495 MOVE                             R68 R66
      496 SETLIST                          R67 R68 1 [1]
      498 GETTABLEKS                       R68 R13 K85 ["Store"]
      500 GETTABLEKS                       R68 R68 K70 ["new"]
      502 MOVE                             R69 R23
      503 LOADNIL                          R70
      504 MOVE                             R71 R67
      505 CALL                             R68 3 1
      506 GETTABLEKS                       R69 R38 K86 ["Open"]
      508 GETTABLEKS                       R70 R2 K14 ["Src"]
      510 GETTABLEKS                       R70 R70 K87 ["Resources"]
      512 GETTABLEKS                       R70 R70 K88 ["SourceStrings"]
      514 GETTABLEKS                       R71 R2 K14 ["Src"]
      516 GETTABLEKS                       R71 R71 K87 ["Resources"]
      518 GETTABLEKS                       R71 R71 K89 ["LocalizedStrings"]
      520 MOVE                             R73 R19
      521 CALL                             R73 0 1
      522 JUMPIFNOT                        R73 ; [+10]
      523 GETTABLEKS                       R72 R16 K90 ["Design"]
      525 GETTABLEKS                       R72 R72 K70 ["new"]
      527 MOVE                             R73 R18
      528 MOVE                             R74 R0
      529 MOVE                             R75 R2
      530 CALL                             R73 2 -1
      531 CALL                             R72 -1 1
      532 JUMP                             ; [+1]
      533 LOADNIL                          R72
      534 GETTABLEKS                       R73 R16 K91 ["Localization"]
      536 GETTABLEKS                       R73 R73 K70 ["new"]
      538 DUPTABLE                         R74 K97 [{["pluginName"] = "GameSettings", ["stringResourceTable"], ["translationResourceTable"], ["libraries"]}]
      539 SETTABLEKS                       R70 R74 K94 ["stringResourceTable"]
      541 SETTABLEKS                       R71 R74 K95 ["translationResourceTable"]
      543 NEWTABLE                         R75 1 0
      545 GETTABLEKS                       R76 R15 K87 ["Resources"]
      547 GETTABLEKS                       R76 R76 K98 ["LOCALIZATION_PROJECT_NAME"]
      549 DUPTABLE                         R77 K99 [{"stringResourceTable", "translationResourceTable"}]
      550 GETTABLEKS                       R78 R15 K87 ["Resources"]
      552 GETTABLEKS                       R78 R78 K88 ["SourceStrings"]
      554 SETTABLEKS                       R78 R77 K94 ["stringResourceTable"]
      556 GETTABLEKS                       R78 R15 K87 ["Resources"]
      558 GETTABLEKS                       R78 R78 K89 ["LocalizedStrings"]
      560 SETTABLEKS                       R78 R77 K95 ["translationResourceTable"]
      562 SETTABLE                         R77 R75 R76
      563 SETTABLEKS                       R75 R74 K96 ["libraries"]
      565 CALL                             R73 1 1
      566 JUMPIFNOT                        R6 ; [+2]
      567 SETTABLEKS                       R73 R53 K100 ["localization"]
      569 NEWCLOSURE                       R74 P0
      570 CAPTURE                          REF R49
      571 NEWCLOSURE                       R75 P1
      572 CAPTURE                          VAL R20
      573 CAPTURE                          VAL R74
      574 CAPTURE                          VAL R0
      575 CAPTURE                          VAL R11
      576 CAPTURE                          VAL R3
      577 CAPTURE                          VAL R12
      578 CAPTURE                          VAL R24
      579 CAPTURE                          VAL R25
      580 CAPTURE                          VAL R73
      581 CAPTURE                          REF R49
      582 CAPTURE                          VAL R72
      583 CAPTURE                          VAL R14
      584 NEWCLOSURE                       R76 P2
      585 CAPTURE                          REF R50
      586 CAPTURE                          VAL R45
      587 NEWCLOSURE                       R77 P3
      588 CAPTURE                          VAL R68
      589 CAPTURE                          VAL R38
      590 CAPTURE                          VAL R41
      591 CAPTURE                          VAL R40
      592 CAPTURE                          REF R49
      593 CAPTURE                          VAL R12
      594 CAPTURE                          REF R48
      595 CAPTURE                          VAL R46
      596 CAPTURE                          VAL R5
      597 CAPTURE                          REF R51
      598 CAPTURE                          REF R50
      599 CAPTURE                          VAL R45
      600 CAPTURE                          VAL R44
      601 CAPTURE                          VAL R73
      602 CAPTURE                          VAL R22
      603 CAPTURE                          VAL R20
      604 CAPTURE                          VAL R74
      605 CAPTURE                          VAL R0
      606 CAPTURE                          VAL R11
      607 CAPTURE                          VAL R3
      608 CAPTURE                          VAL R24
      609 CAPTURE                          VAL R25
      610 CAPTURE                          VAL R72
      611 CAPTURE                          VAL R14
      612 NEWCLOSURE                       R78 P4
      613 CAPTURE                          VAL R2
      614 CAPTURE                          REF R49
      615 CAPTURE                          VAL R0
      616 CAPTURE                          VAL R3
      617 CAPTURE                          VAL R8
      618 CAPTURE                          VAL R73
      619 CAPTURE                          VAL R77
      620 NEWCLOSURE                       R79 P5
      621 CAPTURE                          VAL R68
      622 CAPTURE                          VAL R38
      623 CAPTURE                          VAL R12
      624 CAPTURE                          VAL R24
      625 CAPTURE                          VAL R75
      626 CAPTURE                          VAL R72
      627 CAPTURE                          VAL R25
      628 CAPTURE                          VAL R0
      629 CAPTURE                          VAL R73
      630 CAPTURE                          REF R49
      631 CAPTURE                          VAL R21
      632 CAPTURE                          VAL R77
      633 CAPTURE                          VAL R46
      634 CAPTURE                          REF R48
      635 CAPTURE                          VAL R40
      636 CAPTURE                          VAL R39
      637 CAPTURE                          VAL R42
      638 CAPTURE                          VAL R43
      639 CAPTURE                          VAL R5
      640 CAPTURE                          REF R51
      641 CAPTURE                          VAL R2
      642 CAPTURE                          VAL R45
      643 CAPTURE                          REF R50
      644 NEWCLOSURE                       R80 P6
      645 CAPTURE                          REF R52
      646 CAPTURE                          REF R48
      647 CAPTURE                          VAL R12
      648 CAPTURE                          REF R51
      649 NEWCLOSURE                       R81 P7
      650 CAPTURE                          VAL R0
      651 CAPTURE                          VAL R2
      652 CAPTURE                          VAL R80
      653 CAPTURE                          VAL R1
      654 CAPTURE                          VAL R10
      655 CAPTURE                          VAL R47
      656 CAPTURE                          REF R52
      657 CAPTURE                          VAL R78
      658 CAPTURE                          VAL R79
      659 CAPTURE                          VAL R68
      660 CAPTURE                          REF R69
      661 CAPTURE                          VAL R38
      662 CAPTURE                          VAL R74
      663 MOVE                             R82 R81
      664 CALL                             R82 0 0
      665 CLOSEUPVALS                      R48
      666 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_23]
        2 RETURN                           R0 1
