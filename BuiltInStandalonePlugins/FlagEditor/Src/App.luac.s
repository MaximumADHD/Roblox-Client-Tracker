PROTO_0:
        0 JUMPIFNOT                        R1 ; [+33]
        1 LOADK                            R7 K0 ["Dialog"]
        2 LOADK                            R8 K1 ["AppliedTitle"]
        3 NAMECALL                         R5 R0 K2 ["getText"]
        5 CALL                             R5 3 1
        6 LOADK                            R8 K0 ["Dialog"]
        7 LOADK                            R9 K3 ["AppliedBody"]
        8 NAMECALL                         R6 R0 K2 ["getText"]
       10 CALL                             R6 3 1
       11 DUPTABLE                         R7 K7 [{["LayoutOrder"] = 2, ["actions"]}]
       12 NEWTABLE                         R8 0 1
       14 DUPTABLE                         R9 K11 [{"text", "variant", "onActivated"}]
       15 LOADK                            R12 K12 ["Button"]
       16 LOADK                            R13 K13 ["Ok"]
       17 NAMECALL                         R10 R0 K2 ["getText"]
       19 CALL                             R10 3 1
       20 SETTABLEKS                       R10 R9 K8 ["text"]
       22 GETUPVAL                         R10 0
       23 GETTABLEKS                       R10 R10 K14 ["Emphasis"]
       25 SETTABLEKS                       R10 R9 K9 ["variant"]
       27 SETTABLEKS                       R3 R9 K10 ["onActivated"]
       29 SETLIST                          R8 R9 1 [1]
       31 SETTABLEKS                       R8 R7 K6 ["actions"]
       33 RETURN                           R5 3
       34 JUMPIFNOT                        R4 ; [+44]
       35 JUMPIF                           R2 ; [+43]
       36 LOADK                            R7 K0 ["Dialog"]
       37 LOADK                            R8 K15 ["SavedTitle"]
       38 NAMECALL                         R5 R0 K2 ["getText"]
       40 CALL                             R5 3 1
       41 LOADK                            R8 K0 ["Dialog"]
       42 LOADK                            R9 K16 ["SavedBody"]
       43 NAMECALL                         R6 R0 K2 ["getText"]
       45 CALL                             R6 3 1
       46 DUPTABLE                         R7 K7 [{["LayoutOrder"] = 2, ["actions"]}]
       47 NEWTABLE                         R8 0 2
       49 DUPTABLE                         R9 K17 [{"text", "onActivated"}]
       50 LOADK                            R12 K12 ["Button"]
       51 LOADK                            R13 K18 ["RestartLater"]
       52 NAMECALL                         R10 R0 K2 ["getText"]
       54 CALL                             R10 3 1
       55 SETTABLEKS                       R10 R9 K8 ["text"]
       57 SETTABLEKS                       R3 R9 K10 ["onActivated"]
       59 DUPTABLE                         R10 K11 [{"text", "variant", "onActivated"}]
       60 LOADK                            R13 K12 ["Button"]
       61 LOADK                            R14 K19 ["Restart"]
       62 NAMECALL                         R11 R0 K2 ["getText"]
       64 CALL                             R11 3 1
       65 SETTABLEKS                       R11 R10 K8 ["text"]
       67 GETUPVAL                         R11 0
       68 GETTABLEKS                       R11 R11 K14 ["Emphasis"]
       70 SETTABLEKS                       R11 R10 K9 ["variant"]
       72 SETTABLEKS                       R4 R10 K10 ["onActivated"]
       74 SETLIST                          R8 R9 2 [1]
       76 SETTABLEKS                       R8 R7 K6 ["actions"]
       78 RETURN                           R5 3
       79 LOADK                            R7 K0 ["Dialog"]
       80 LOADK                            R8 K15 ["SavedTitle"]
       81 NAMECALL                         R5 R0 K2 ["getText"]
       83 CALL                             R5 3 1
       84 JUMPIFNOT                        R2 ; [+6]
       85 LOADK                            R8 K0 ["Dialog"]
       86 LOADK                            R9 K20 ["RestartFailedBody"]
       87 NAMECALL                         R6 R0 K2 ["getText"]
       89 CALL                             R6 3 1
       90 JUMP                             ; [+5]
       91 LOADK                            R8 K0 ["Dialog"]
       92 LOADK                            R9 K16 ["SavedBody"]
       93 NAMECALL                         R6 R0 K2 ["getText"]
       95 CALL                             R6 3 1
       96 DUPTABLE                         R7 K7 [{["LayoutOrder"] = 2, ["actions"]}]
       97 NEWTABLE                         R8 0 1
       99 DUPTABLE                         R9 K11 [{"text", "variant", "onActivated"}]
      100 LOADK                            R12 K12 ["Button"]
      101 LOADK                            R13 K13 ["Ok"]
      102 NAMECALL                         R10 R0 K2 ["getText"]
      104 CALL                             R10 3 1
      105 SETTABLEKS                       R10 R9 K8 ["text"]
      107 GETUPVAL                         R10 0
      108 GETTABLEKS                       R10 R10 K14 ["Emphasis"]
      110 SETTABLEKS                       R10 R9 K9 ["variant"]
      112 SETTABLEKS                       R3 R9 K10 ["onActivated"]
      114 SETLIST                          R8 R9 1 [1]
      116 SETTABLEKS                       R8 R7 K6 ["actions"]
      118 RETURN                           R5 3

PROTO_1:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 GETTABLEKS                       R0 R0 K3 ["Theme"]
        7 GETTABLEKS                       R0 R0 K4 ["Name"]
        9 RETURN                           R0 1

PROTO_2:
        0 DUPCLOSURE                       R1 K0 [PROTO_1]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+6]
        6 JUMPIFNOTEQKS                    R1 K3 ["Light"] ; [+5]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["Light"]
       11 RETURN                           R2 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K4 ["Dark"]
       15 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADB                            R1 0
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 2
        7 LOADB                            R1 1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADB                            R1 1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["widget"]
        6 LOADB                            R1 0
        7 SETTABLEKS                       R1 R0 K1 ["Enabled"]
        9 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Flag Editor failed to restart Studio:"]
        3 MOVE                             R3 R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 DUPCLOSURE                       R2 K0 [PROTO_7]
        2 FASTPCALL                        xpcall 2 ; [+2]
        3 GETIMPORT                        R0 K2 [xpcall]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+4]
        7 GETUPVAL                         R1 1
        8 LOADB                            R2 0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 2
       12 LOADB                            R2 1
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETIMPORT                        R0 K2 [task.spawn]
        6 NEWCLOSURE                       R1 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R3 K0 [PROTO_1]
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R2 K2 [pcall]
        5 CALL                             R2 1 2
        6 JUMPIFNOT                        R2 ; [+6]
        7 JUMPIFNOTEQKS                    R3 K3 ["Light"] ; [+5]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["Light"]
       12 JUMP                             ; [+3]
       13 GETUPVAL                         R1 1
       14 GETTABLEKS                       R1 R1 K4 ["Dark"]
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_11:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETTABLEKS                       R0 R0 K2 ["Studio"]
        5 GETTABLEKS                       R0 R0 K3 ["ThemeChanged"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 NAMECALL                         R0 R0 K4 ["Connect"]
       12 CALL                             R0 2 1
       13 SETUPVAL                         R0 0
       14 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_13:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R1 K1 [pcall]
        8 CALL                             R1 1 0
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          REF R0
       11 CLOSEUPVALS                      R0
       12 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 DUPCLOSURE                       R4 K1 [PROTO_1]
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R3 K3 [pcall]
        7 CALL                             R3 1 2
        8 JUMPIFNOT                        R3 ; [+6]
        9 JUMPIFNOTEQKS                    R4 K4 ["Light"] ; [+5]
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K4 ["Light"]
       14 JUMP                             ; [+3]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K5 ["Dark"]
       18 CALL                             R1 1 2
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K0 ["useState"]
       22 LOADB                            R4 0
       23 CALL                             R3 1 2
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K0 ["useState"]
       27 LOADB                            R6 0
       28 CALL                             R5 1 2
       29 GETUPVAL                         R7 0
       30 GETTABLEKS                       R7 R7 K0 ["useState"]
       32 LOADB                            R8 0
       33 CALL                             R7 1 2
       34 GETUPVAL                         R9 2
       35 GETTABLEKS                       R10 R0 K6 ["plugin"]
       37 CALL                             R9 1 1
       38 GETUPVAL                         R10 0
       39 GETTABLEKS                       R10 R10 K7 ["useCallback"]
       41 NEWCLOSURE                       R11 P1
       42 CAPTURE                          VAL R4
       43 NEWTABLE                         R12 0 0
       45 CALL                             R10 2 1
       46 GETUPVAL                         R11 0
       47 GETTABLEKS                       R11 R11 K7 ["useCallback"]
       49 NEWCLOSURE                       R12 P2
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R8
       52 CAPTURE                          VAL R4
       53 NEWTABLE                         R13 0 0
       55 CALL                             R11 2 1
       56 GETUPVAL                         R12 0
       57 GETTABLEKS                       R12 R12 K7 ["useCallback"]
       59 NEWCLOSURE                       R13 P3
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R4
       62 NEWTABLE                         R14 0 0
       64 CALL                             R12 2 1
       65 GETUPVAL                         R13 0
       66 GETTABLEKS                       R13 R13 K7 ["useCallback"]
       68 NEWCLOSURE                       R14 P4
       69 CAPTURE                          VAL R4
       70 CAPTURE                          VAL R0
       71 NEWTABLE                         R15 0 1
       73 GETTABLEKS                       R16 R0 K8 ["widget"]
       75 SETLIST                          R15 R16 1 [1]
       77 CALL                             R13 2 1
       78 GETUPVAL                         R14 0
       79 GETTABLEKS                       R14 R14 K7 ["useCallback"]
       81 NEWCLOSURE                       R15 P5
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R8
       85 NEWTABLE                         R16 0 1
       87 MOVE                             R17 R9
       88 SETLIST                          R16 R17 1 [1]
       90 CALL                             R14 2 1
       91 GETUPVAL                         R15 0
       92 GETTABLEKS                       R15 R15 K9 ["useEffect"]
       94 NEWCLOSURE                       R16 P6
       95 CAPTURE                          VAL R2
       96 CAPTURE                          UPVAL U1
       97 NEWTABLE                         R17 0 0
       99 CALL                             R15 2 0
      100 GETUPVAL                         R15 3
      101 CALL                             R15 0 1
      102 LOADNIL                          R16
      103 LOADNIL                          R17
      104 LOADNIL                          R18
      105 JUMPIFNOT                        R3 ; [+13]
      106 GETUPVAL                         R19 4
      107 MOVE                             R20 R15
      108 MOVE                             R21 R5
      109 MOVE                             R22 R7
      110 MOVE                             R23 R10
      111 JUMPIFNOT                        R9 ; [+2]
      112 MOVE                             R24 R14
      113 JUMP                             ; [+1]
      114 LOADNIL                          R24
      115 CALL                             R19 5 3
      116 MOVE                             R16 R19
      117 MOVE                             R17 R20
      118 MOVE                             R18 R21
      119 GETUPVAL                         R19 0
      120 GETTABLEKS                       R19 R19 K10 ["createElement"]
      122 GETUPVAL                         R20 5
      123 DUPTABLE                         R21 K12 [{"colorMode", "plugin"}]
      124 SETTABLEKS                       R1 R21 K11 ["colorMode"]
      126 GETTABLEKS                       R22 R0 K6 ["plugin"]
      128 SETTABLEKS                       R22 R21 K6 ["plugin"]
      130 DUPTABLE                         R22 K15 [{"FlagEditor", "SavedDialog"}]
      131 GETUPVAL                         R23 0
      132 GETTABLEKS                       R23 R23 K10 ["createElement"]
      134 GETUPVAL                         R24 6
      135 DUPTABLE                         R25 K21 [{"Size", "onSaved", "onApply", "onCancel", "reloadToken"}]
      136 GETIMPORT                        R26 K24 [UDim2.fromScale]
      138 LOADN                            R27 1
      139 LOADN                            R28 1
      140 CALL                             R26 2 1
      141 SETTABLEKS                       R26 R25 K16 ["Size"]
      143 SETTABLEKS                       R11 R25 K17 ["onSaved"]
      145 SETTABLEKS                       R12 R25 K18 ["onApply"]
      147 SETTABLEKS                       R13 R25 K19 ["onCancel"]
      149 GETTABLEKS                       R26 R0 K20 ["reloadToken"]
      151 SETTABLEKS                       R26 R25 K20 ["reloadToken"]
      153 CALL                             R23 2 1
      154 SETTABLEKS                       R23 R22 K13 ["FlagEditor"]
      156 JUMPIFNOT                        R16 ; [+64]
      157 JUMPIFNOT                        R17 ; [+63]
      158 JUMPIFNOT                        R18 ; [+62]
      159 GETUPVAL                         R23 0
      160 GETTABLEKS                       R23 R23 K10 ["createElement"]
      162 GETUPVAL                         R24 7
      163 GETTABLEKS                       R24 R24 K25 ["Root"]
      165 DUPTABLE                         R25 K33 [{["disablePortal"] = True, ["hasBackdrop"] = True, ["onClose"], ["size"], ["testId"] = "flag-editor-overrides-saved"}]
      166 SETTABLEKS                       R10 R25 K29 ["onClose"]
      168 GETUPVAL                         R26 8
      169 GETTABLEKS                       R26 R26 K34 ["Small"]
      171 SETTABLEKS                       R26 R25 K30 ["size"]
      173 DUPTABLE                         R26 K38 [{"Title", "Content", "Actions"}]
      174 GETUPVAL                         R27 0
      175 GETTABLEKS                       R27 R27 K10 ["createElement"]
      177 GETUPVAL                         R28 7
      178 GETTABLEKS                       R28 R28 K35 ["Title"]
      180 DUPTABLE                         R29 K40 [{"text"}]
      181 SETTABLEKS                       R16 R29 K39 ["text"]
      183 CALL                             R27 2 1
      184 SETTABLEKS                       R27 R26 K35 ["Title"]
      186 GETUPVAL                         R27 0
      187 GETTABLEKS                       R27 R27 K10 ["createElement"]
      189 GETUPVAL                         R28 7
      190 GETTABLEKS                       R28 R28 K36 ["Content"]
      192 DUPTABLE                         R29 K43 [{["LayoutOrder"] = 1}]
      193 DUPTABLE                         R30 K45 [{"Body"}]
      194 GETUPVAL                         R31 0
      195 GETTABLEKS                       R31 R31 K10 ["createElement"]
      197 GETUPVAL                         R32 7
      198 GETTABLEKS                       R32 R32 K46 ["Text"]
      200 DUPTABLE                         R33 K47 [{"Text"}]
      201 SETTABLEKS                       R17 R33 K46 ["Text"]
      203 CALL                             R31 2 1
      204 SETTABLEKS                       R31 R30 K44 ["Body"]
      206 CALL                             R27 3 1
      207 SETTABLEKS                       R27 R26 K36 ["Content"]
      209 GETUPVAL                         R27 0
      210 GETTABLEKS                       R27 R27 K10 ["createElement"]
      212 GETUPVAL                         R28 7
      213 GETTABLEKS                       R28 R28 K37 ["Actions"]
      215 MOVE                             R29 R18
      216 CALL                             R27 2 1
      217 SETTABLEKS                       R27 R26 K37 ["Actions"]
      219 CALL                             R23 3 1
      220 JUMP                             ; [+1]
      221 LOADNIL                          R23
      222 SETTABLEKS                       R23 R22 K14 ["SavedDialog"]
      224 CALL                             R19 3 -1
      225 RETURN                           R19 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K2 ["FlagEditor"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETIMPORT                        R6 K1 [script]
       28 GETTABLEKS                       R6 R6 K9 ["Parent"]
       30 GETTABLEKS                       R6 R6 K10 ["Hooks"]
       32 GETTABLEKS                       R6 R6 K11 ["useLocalization"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETIMPORT                        R7 K1 [script]
       39 GETTABLEKS                       R7 R7 K9 ["Parent"]
       41 GETTABLEKS                       R7 R7 K10 ["Hooks"]
       43 GETTABLEKS                       R7 R7 K12 ["useRestartStudio"]
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R7 R3 K13 ["Enums"]
       48 GETTABLEKS                       R7 R7 K14 ["ButtonVariant"]
       50 GETTABLEKS                       R8 R3 K13 ["Enums"]
       52 GETTABLEKS                       R8 R8 K15 ["ColorMode"]
       54 GETTABLEKS                       R9 R3 K16 ["Dialog"]
       56 GETTABLEKS                       R10 R3 K13 ["Enums"]
       58 GETTABLEKS                       R10 R10 K17 ["DialogSize"]
       60 GETTABLEKS                       R11 R3 K18 ["FoundationProvider"]
       62 DUPCLOSURE                       R12 K19 [PROTO_0]
       63 CAPTURE                          VAL R7
       64 DUPCLOSURE                       R13 K20 [PROTO_2]
       65 CAPTURE                          VAL R8
       66 DUPCLOSURE                       R14 K21 [PROTO_14]
       67 CAPTURE                          VAL R2
       68 CAPTURE                          VAL R8
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R5
       71 CAPTURE                          VAL R12
       72 CAPTURE                          VAL R11
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R9
       75 CAPTURE                          VAL R10
       76 RETURN                           R14 1
