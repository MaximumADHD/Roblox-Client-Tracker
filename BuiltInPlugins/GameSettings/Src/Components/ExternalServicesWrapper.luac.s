PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["Children"]
        5 GETTABLE                         R3 R4 R5
        6 JUMPIFNOTEQKNIL                  R3 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 FASTCALL2K                       ASSERT R2 K2 ; [+4]
       12 LOADK                            R3 K2 ["Expected child elements to wrap"]
       13 GETIMPORT                        R1 K4 [assert]
       15 CALL                             R1 2 0
       16 GETTABLEKS                       R3 R0 K0 ["props"]
       18 GETTABLEKS                       R3 R3 K5 ["localization"]
       20 JUMPIFNOTEQKNIL                  R3 ; [+2]
       22 LOADB                            R2 0 +1
       23 LOADB                            R2 1
       24 FASTCALL2K                       ASSERT R2 K6 ; [+4]
       26 LOADK                            R3 K6 ["Expected a Localization object"]
       27 GETIMPORT                        R1 K4 [assert]
       29 CALL                             R1 2 0
       30 GETTABLEKS                       R3 R0 K0 ["props"]
       32 GETTABLEKS                       R3 R3 K7 ["mouse"]
       34 JUMPIFNOTEQKNIL                  R3 ; [+2]
       36 LOADB                            R2 0 +1
       37 LOADB                            R2 1
       38 FASTCALL2K                       ASSERT R2 K8 ; [+4]
       40 LOADK                            R3 K8 ["Expected a mouse object"]
       41 GETIMPORT                        R1 K4 [assert]
       43 CALL                             R1 2 0
       44 GETTABLEKS                       R3 R0 K0 ["props"]
       46 GETTABLEKS                       R3 R3 K9 ["plugin"]
       48 JUMPIFNOTEQKNIL                  R3 ; [+2]
       50 LOADB                            R2 0 +1
       51 LOADB                            R2 1
       52 FASTCALL2K                       ASSERT R2 K10 ; [+4]
       54 LOADK                            R3 K10 ["Expected a plugin object"]
       55 GETIMPORT                        R1 K4 [assert]
       57 CALL                             R1 2 0
       58 GETTABLEKS                       R3 R0 K0 ["props"]
       60 GETTABLEKS                       R3 R3 K11 ["pluginGui"]
       62 JUMPIFNOTEQKNIL                  R3 ; [+2]
       64 LOADB                            R2 0 +1
       65 LOADB                            R2 1
       66 FASTCALL2K                       ASSERT R2 K12 ; [+4]
       68 LOADK                            R3 K12 ["Expected a pluginGui object"]
       69 GETIMPORT                        R1 K4 [assert]
       71 CALL                             R1 2 0
       72 GETTABLEKS                       R3 R0 K0 ["props"]
       74 GETTABLEKS                       R3 R3 K13 ["theme"]
       76 JUMPIFNOTEQKNIL                  R3 ; [+2]
       78 LOADB                            R2 0 +1
       79 LOADB                            R2 1
       80 FASTCALL2K                       ASSERT R2 K14 ; [+4]
       82 LOADK                            R3 K14 ["Expected a PluginTheme object"]
       83 GETIMPORT                        R1 K4 [assert]
       85 CALL                             R1 2 0
       86 GETUPVAL                         R2 1
       87 CALL                             R2 0 1
       88 JUMPIFNOT                        R2 ; [+5]
       89 GETTABLEKS                       R1 R0 K0 ["props"]
       91 GETTABLEKS                       R1 R1 K15 ["design"]
       93 JUMP                             ; [+1]
       94 LOADNIL                          R1
       95 SETTABLEKS                       R1 R0 K15 ["design"]
       97 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R1
        1 SETTABLEKS                       R1 R0 K0 ["design"]
        3 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["Children"]
        5 GETTABLE                         R1 R2 R3
        6 GETTABLEKS                       R2 R0 K0 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["localization"]
       10 GETTABLEKS                       R3 R0 K0 ["props"]
       12 GETTABLEKS                       R3 R3 K3 ["mouse"]
       14 GETTABLEKS                       R4 R0 K0 ["props"]
       16 GETTABLEKS                       R4 R4 K4 ["plugin"]
       18 GETTABLEKS                       R5 R0 K0 ["props"]
       20 GETTABLEKS                       R5 R5 K5 ["pluginGui"]
       22 GETTABLEKS                       R6 R0 K0 ["props"]
       24 GETTABLEKS                       R6 R6 K6 ["showDialog"]
       26 GETTABLEKS                       R7 R0 K0 ["props"]
       28 GETTABLEKS                       R7 R7 K7 ["store"]
       30 GETTABLEKS                       R8 R0 K0 ["props"]
       32 GETTABLEKS                       R8 R8 K8 ["theme"]
       34 NEWTABLE                         R9 0 4
       36 GETUPVAL                         R10 1
       37 GETTABLEKS                       R10 R10 K9 ["Focus"]
       39 GETTABLEKS                       R10 R10 K10 ["new"]
       41 MOVE                             R11 R5
       42 CALL                             R10 1 1
       43 GETUPVAL                         R11 1
       44 GETTABLEKS                       R11 R11 K11 ["Plugin"]
       46 GETTABLEKS                       R11 R11 K10 ["new"]
       48 MOVE                             R12 R4
       49 CALL                             R11 1 1
       50 MOVE                             R12 R2
       51 MOVE                             R13 R8
       52 SETLIST                          R9 R10 4 [1]
       54 JUMPIFNOT                        R6 ; [+10]
       55 MOVE                             R11 R9
       56 GETUPVAL                         R12 2
       57 GETTABLEKS                       R12 R12 K10 ["new"]
       59 MOVE                             R13 R6
       60 CALL                             R12 1 -1
       61 FASTCALL                         TABLE_INSERT ; [+2]
       62 GETIMPORT                        R10 K14 [table.insert]
       64 CALL                             R10 -1 0
       65 JUMPIFNOT                        R7 ; [+12]
       66 MOVE                             R11 R9
       67 GETUPVAL                         R12 1
       68 GETTABLEKS                       R12 R12 K15 ["Store"]
       70 GETTABLEKS                       R12 R12 K10 ["new"]
       72 MOVE                             R13 R7
       73 CALL                             R12 1 -1
       74 FASTCALL                         TABLE_INSERT ; [+2]
       75 GETIMPORT                        R10 K14 [table.insert]
       77 CALL                             R10 -1 0
       78 MOVE                             R11 R9
       79 GETUPVAL                         R12 1
       80 GETTABLEKS                       R12 R12 K16 ["API"]
       82 GETTABLEKS                       R12 R12 K10 ["new"]
       84 CALL                             R12 0 -1
       85 FASTCALL                         TABLE_INSERT ; [+2]
       86 GETIMPORT                        R10 K14 [table.insert]
       88 CALL                             R10 -1 0
       89 MOVE                             R11 R9
       90 GETUPVAL                         R12 1
       91 GETTABLEKS                       R12 R12 K17 ["Mouse"]
       93 GETTABLEKS                       R12 R12 K10 ["new"]
       95 MOVE                             R13 R3
       96 CALL                             R12 1 -1
       97 FASTCALL                         TABLE_INSERT ; [+2]
       98 GETIMPORT                        R10 K14 [table.insert]
      100 CALL                             R10 -1 0
      101 GETTABLEKS                       R10 R0 K18 ["design"]
      103 JUMPIFNOT                        R10 ; [+8]
      104 GETTABLEKS                       R12 R0 K18 ["design"]
      106 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
      108 MOVE                             R11 R9
      109 GETIMPORT                        R10 K14 [table.insert]
      111 CALL                             R10 2 0
      112 GETUPVAL                         R10 1
      113 GETTABLEKS                       R10 R10 K19 ["provide"]
      115 MOVE                             R11 R9
      116 MOVE                             R12 R1
      117 CALL                             R10 2 -1
      118 RETURN                           R10 -1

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
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETIMPORT                        R4 K4 [require]
       27 GETTABLEKS                       R5 R0 K9 ["Src"]
       29 GETTABLEKS                       R5 R5 K8 ["ContextServices"]
       31 GETTABLEKS                       R5 R5 K10 ["Dialog"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K4 [require]
       36 GETTABLEKS                       R6 R0 K9 ["Src"]
       38 GETTABLEKS                       R6 R6 K11 ["Flags"]
       40 GETTABLEKS                       R6 R6 K12 ["getFFlagGameSettingsMigrateStyledDialog"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R6 R1 K13 ["PureComponent"]
       45 LOADK                            R8 K14 ["ServiceWrapper"]
       46 NAMECALL                         R6 R6 K15 ["extend"]
       48 CALL                             R6 2 1
       49 DUPCLOSURE                       R7 K16 [PROTO_0]
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R5
       52 SETTABLEKS                       R7 R6 K17 ["init"]
       54 DUPCLOSURE                       R7 K18 [PROTO_1]
       55 SETTABLEKS                       R7 R6 K19 ["willUnmount"]
       57 DUPCLOSURE                       R7 K20 [PROTO_2]
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R4
       61 SETTABLEKS                       R7 R6 K21 ["render"]
       63 RETURN                           R6 1
