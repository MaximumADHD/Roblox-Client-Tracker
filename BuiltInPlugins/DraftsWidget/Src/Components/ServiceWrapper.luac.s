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
       18 GETTABLEKS                       R3 R3 K5 ["draftsService"]
       20 JUMPIFNOTEQKNIL                  R3 ; [+2]
       22 LOADB                            R2 0 +1
       23 LOADB                            R2 1
       24 FASTCALL2K                       ASSERT R2 K6 ; [+4]
       26 LOADK                            R3 K6 ["Expected a DraftsService object"]
       27 GETIMPORT                        R1 K4 [assert]
       29 CALL                             R1 2 0
       30 GETTABLEKS                       R3 R0 K0 ["props"]
       32 GETTABLEKS                       R3 R3 K7 ["localization"]
       34 JUMPIFNOTEQKNIL                  R3 ; [+2]
       36 LOADB                            R2 0 +1
       37 LOADB                            R2 1
       38 FASTCALL2K                       ASSERT R2 K8 ; [+4]
       40 LOADK                            R3 K8 ["Expected a Localization object"]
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
       60 GETTABLEKS                       R3 R3 K11 ["store"]
       62 JUMPIFNOTEQKNIL                  R3 ; [+2]
       64 LOADB                            R2 0 +1
       65 LOADB                            R2 1
       66 FASTCALL2K                       ASSERT R2 K12 ; [+4]
       68 LOADK                            R3 K12 ["Expected a Rodux Store object"]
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
       88 JUMPIFNOT                        R2 ; [+14]
       89 GETUPVAL                         R1 2
       90 GETTABLEKS                       R1 R1 K15 ["Design"]
       92 GETTABLEKS                       R1 R1 K16 ["new"]
       94 GETUPVAL                         R2 3
       95 GETTABLEKS                       R3 R0 K0 ["props"]
       97 GETTABLEKS                       R3 R3 K9 ["plugin"]
       99 GETUPVAL                         R4 4
      100 CALL                             R2 2 -1
      101 CALL                             R1 -1 1
      102 JUMP                             ; [+1]
      103 LOADNIL                          R1
      104 SETTABLEKS                       R1 R0 K17 ["design"]
      106 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["design"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["design"]
        5 NAMECALL                         R1 R1 K1 ["destroy"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["design"]
       11 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["Children"]
        5 GETTABLE                         R1 R2 R3
        6 GETTABLEKS                       R2 R0 K0 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["draftsService"]
       10 GETTABLEKS                       R3 R0 K0 ["props"]
       12 GETTABLEKS                       R3 R3 K3 ["localization"]
       14 GETTABLEKS                       R4 R0 K0 ["props"]
       16 GETTABLEKS                       R4 R4 K4 ["plugin"]
       18 GETTABLEKS                       R5 R0 K0 ["props"]
       20 GETTABLEKS                       R5 R5 K5 ["focusGui"]
       22 GETTABLEKS                       R6 R0 K0 ["props"]
       24 GETTABLEKS                       R6 R6 K6 ["store"]
       26 GETTABLEKS                       R7 R0 K0 ["props"]
       28 GETTABLEKS                       R7 R7 K7 ["theme"]
       30 GETUPVAL                         R8 1
       31 GETTABLEKS                       R8 R8 K8 ["provide"]
       33 NEWTABLE                         R9 0 7
       35 GETUPVAL                         R10 1
       36 GETTABLEKS                       R10 R10 K9 ["Store"]
       38 GETTABLEKS                       R10 R10 K10 ["new"]
       40 MOVE                             R11 R6
       41 CALL                             R10 1 1
       42 GETUPVAL                         R11 1
       43 GETTABLEKS                       R11 R11 K11 ["Focus"]
       45 GETTABLEKS                       R11 R11 K10 ["new"]
       47 MOVE                             R12 R5
       48 CALL                             R11 1 1
       49 MOVE                             R12 R7
       50 MOVE                             R13 R3
       51 GETUPVAL                         R14 1
       52 GETTABLEKS                       R14 R14 K12 ["Plugin"]
       54 GETTABLEKS                       R14 R14 K10 ["new"]
       56 MOVE                             R15 R4
       57 CALL                             R14 1 1
       58 GETUPVAL                         R15 2
       59 GETTABLEKS                       R15 R15 K10 ["new"]
       61 MOVE                             R16 R2
       62 CALL                             R15 1 1
       63 GETTABLEKS                       R16 R0 K13 ["design"]
       65 SETLIST                          R9 R10 7 [1]
       67 MOVE                             R10 R1
       68 CALL                             R8 2 -1
       69 RETURN                           R8 -1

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
       31 GETTABLEKS                       R5 R5 K10 ["DraftsService"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K4 [require]
       36 GETTABLEKS                       R6 R0 K9 ["Src"]
       38 GETTABLEKS                       R6 R6 K11 ["Flags"]
       40 GETTABLEKS                       R6 R6 K12 ["getFFlagDraftsWidgetMigrateStyledDialog"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R6 R2 K13 ["Styling"]
       45 GETTABLEKS                       R6 R6 K14 ["registerPluginStyles"]
       47 GETTABLEKS                       R7 R1 K15 ["PureComponent"]
       49 LOADK                            R9 K16 ["ServiceWrapper"]
       50 NAMECALL                         R7 R7 K17 ["extend"]
       52 CALL                             R7 2 1
       53 DUPCLOSURE                       R8 K18 [PROTO_0]
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R0
       59 SETTABLEKS                       R8 R7 K19 ["init"]
       61 DUPCLOSURE                       R8 K20 [PROTO_1]
       62 SETTABLEKS                       R8 R7 K21 ["willUnmount"]
       64 DUPCLOSURE                       R8 K22 [PROTO_2]
       65 CAPTURE                          VAL R1
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R4
       68 SETTABLEKS                       R8 R7 K23 ["render"]
       70 RETURN                           R7 1
