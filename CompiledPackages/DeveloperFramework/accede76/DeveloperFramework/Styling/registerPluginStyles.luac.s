PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["Theme"]
        5 GETTABLEKS                       R0 R0 K1 ["Name"]
        7 JUMP                             ; [+1]
        8 GETUPVAL                         R0 1
        9 LOADK                            R1 K2 ["PluginStyles%*Theme"]
       10 MOVE                             R3 R0
       11 NAMECALL                         R1 R1 K3 ["format"]
       13 CALL                             R1 2 1
       14 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R0 0 2
        2 LOADK                            R1 K0 ["PluginStylesDarkTheme"]
        3 LOADK                            R2 K1 ["PluginStylesLightTheme"]
        4 SETLIST                          R0 R1 2 [1]
        6 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 DUPTABLE                         R1 K3 [{"GetCurrentName", "GetNames", "Changed"}]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 SETTABLEKS                       R2 R1 K0 ["GetCurrentName"]
        8 DUPCLOSURE                       R2 K4 [PROTO_1]
        9 SETTABLEKS                       R2 R1 K1 ["GetNames"]
       11 JUMPIFNOT                        R0 ; [+3]
       12 GETTABLEKS                       R2 R0 K5 ["ThemeChanged"]
       14 JUMP                             ; [+1]
       15 LOADNIL                          R2
       16 SETTABLEKS                       R2 R1 K2 ["Changed"]
       18 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["Src"]
        2 GETTABLEKS                       R2 R2 K1 ["Resources"]
        4 MOVE                             R4 R1
        5 NAMECALL                         R2 R2 K2 ["FindFirstChild"]
        7 CALL                             R2 2 1
        8 LOADK                            R5 K3 ["Missing StyleSheet expected under Src/Resources: %*"]
        9 MOVE                             R7 R1
       10 NAMECALL                         R5 R5 K4 ["format"]
       12 CALL                             R5 2 1
       13 FASTCALL2                        ASSERT R2 R5 ; [+4]
       15 MOVE                             R4 R2
       16 GETIMPORT                        R3 K6 [assert]
       18 CALL                             R3 2 0
       19 GETIMPORT                        R3 K8 [require]
       21 MOVE                             R4 R2
       22 CALL                             R3 1 1
       23 RETURN                           R3 1

PROTO_4:
        0 GETTABLEKS                       R2 R1 K0 ["GetStyleSheet"]
        2 JUMPIF                           R2 ; [+1]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R3 R1 K1 ["GetCurrentName"]
        6 CALL                             R3 0 1
        7 JUMPIFNOT                        R3 ; [+5]
        8 MOVE                             R4 R2
        9 GETUPVAL                         R5 1
       10 MOVE                             R6 R3
       11 CALL                             R4 2 1
       12 RETURN                           R4 1
       13 LOADNIL                          R4
       14 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CALL                             R0 2 1
        6 GETUPVAL                         R3 4
        7 GETTABLEKS                       R3 R3 K0 ["Design"]
        9 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       11 MOVE                             R2 R0
       12 GETIMPORT                        R1 K3 [table.insert]
       14 CALL                             R1 2 0
       15 GETUPVAL                         R1 5
       16 MOVE                             R3 R0
       17 NAMECALL                         R1 R1 K4 ["SetDerives"]
       19 CALL                             R1 2 0
       20 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R1 K0 ["Changed"]
        2 JUMPIFNOT                        R2 ; [+7]
        3 GETTABLEKS                       R2 R1 K0 ["Changed"]
        5 GETUPVAL                         R4 0
        6 NAMECALL                         R2 R2 K1 ["Connect"]
        8 CALL                             R2 2 -1
        9 RETURN                           R2 -1
       10 LOADNIL                          R2
       11 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_8:
        0 JUMPIF                           R1 ; [+17]
        1 LOADK                            R6 K0 ["Src"]
        2 LOADB                            R7 1
        3 NAMECALL                         R4 R0 K1 ["FindFirstChild"]
        5 CALL                             R4 3 1
        6 JUMPIFNOTEQKNIL                  R4 ; [+2]
        8 LOADB                            R6 0 +1
        9 LOADB                            R6 1
       10 FASTCALL2K                       ASSERT R6 K2 ; [+4]
       12 LOADK                            R7 K2 ["Couldn't find root Src folder"]
       13 GETIMPORT                        R5 K4 [assert]
       15 CALL                             R5 2 0
       16 GETTABLEKS                       R1 R4 K5 ["Parent"]
       18 GETTABLEKS                       R4 R1 K0 ["Src"]
       20 GETTABLEKS                       R4 R4 K6 ["Resources"]
       22 LOADK                            R6 K7 ["PluginStylesDarkTheme"]
       23 NAMECALL                         R4 R4 K1 ["FindFirstChild"]
       25 CALL                             R4 2 1
       26 GETUPVAL                         R5 0
       27 MOVE                             R6 R3
       28 JUMPIF                           R6 ; [+2]
       29 NEWTABLE                         R6 0 0
       31 CALL                             R5 1 1
       32 JUMPIFNOT                        R4 ; [+8]
       33 GETUPVAL                         R8 1
       34 CALL                             R8 0 1
       35 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
       37 MOVE                             R7 R5
       38 GETIMPORT                        R6 K10 [table.insert]
       40 CALL                             R6 2 0
       41 GETTABLEKS                       R6 R1 K11 ["Name"]
       43 GETUPVAL                         R7 2
       44 MOVE                             R9 R6
       45 NAMECALL                         R7 R7 K1 ["FindFirstChild"]
       47 CALL                             R7 2 1
       48 JUMPIFNOT                        R7 ; [+3]
       49 LOADNIL                          R8
       50 SETTABLEKS                       R8 R7 K5 ["Parent"]
       52 GETIMPORT                        R8 K14 [Instance.new]
       54 LOADK                            R9 K15 ["Folder"]
       55 CALL                             R8 1 1
       56 MOVE                             R7 R8
       57 SETTABLEKS                       R6 R7 K11 ["Name"]
       59 LOADNIL                          R8
       60 GETTABLEKS                       R9 R1 K0 ["Src"]
       62 GETTABLEKS                       R9 R9 K6 ["Resources"]
       64 LOADK                            R11 K16 ["PluginStyles"]
       65 NAMECALL                         R9 R9 K1 ["FindFirstChild"]
       67 CALL                             R9 2 1
       68 JUMPIFNOT                        R9 ; [+11]
       69 GETIMPORT                        R9 K18 [require]
       71 GETTABLEKS                       R10 R1 K0 ["Src"]
       73 GETTABLEKS                       R10 R10 K6 ["Resources"]
       75 GETTABLEKS                       R10 R10 K16 ["PluginStyles"]
       77 CALL                             R9 1 1
       78 MOVE                             R8 R9
       79 JUMP                             ; [+5]
       80 GETIMPORT                        R9 K14 [Instance.new]
       82 LOADK                            R10 K19 ["StyleSheet"]
       83 CALL                             R9 1 1
       84 MOVE                             R8 R9
       85 LOADK                            R9 K20 ["Design"]
       86 SETTABLEKS                       R9 R8 K11 ["Name"]
       88 SETTABLEKS                       R7 R8 K5 ["Parent"]
       90 GETTABLEKS                       R9 R1 K0 ["Src"]
       92 LOADK                            R11 K21 ["Components"]
       93 NAMECALL                         R9 R9 K1 ["FindFirstChild"]
       95 CALL                             R9 2 1
       96 JUMPIFNOT                        R9 ; [+26]
       97 NAMECALL                         R10 R9 K22 ["GetDescendants"]
       99 CALL                             R10 1 3
      100 FORGPREP                         R10
      101 LOADK                            R17 K23 ["ModuleScript"]
      102 NAMECALL                         R15 R14 K24 ["IsA"]
      104 CALL                             R15 2 1
      105 JUMPIFNOT                        R15 ; [+15]
      106 GETTABLEKS                       R15 R14 K11 ["Name"]
      108 JUMPIFNOTEQKS                    R15 K25 ["styles"] ; [+12]
      110 GETIMPORT                        R17 K18 [require]
      112 MOVE                             R18 R14
      113 CALL                             R17 1 1
      114 NAMECALL                         R19 R8 K26 ["GetStyleRules"]
      116 CALL                             R19 1 1
      117 LENGTH                           R18 R19
      118 NAMECALL                         R15 R8 K27 ["InsertStyleRule"]
      120 CALL                             R15 3 0
      121 FORGLOOP                         R10 2 ; [-21]
      123 GETUPVAL                         R10 3
      124 CALL                             R10 0 1
      125 MOVE                             R11 R5
      126 LOADNIL                          R12
      127 LOADNIL                          R13
      128 FORGPREP                         R11
      129 GETTABLEKS                       R16 R15 K28 ["GetNames"]
      131 CALL                             R16 0 1
      132 MOVE                             R17 R16
      133 LOADNIL                          R18
      134 LOADNIL                          R19
      135 FORGPREP                         R17
      136 GETTABLEKS                       R22 R15 K29 ["GetStyleSheet"]
      138 JUMPIF                           R22 ; [+1]
      139 GETUPVAL                         R22 4
      140 MOVE                             R23 R22
      141 MOVE                             R24 R1
      142 MOVE                             R25 R21
      143 CALL                             R23 2 1
      144 JUMPIFNOT                        R23 ; [+11]
      145 NEWTABLE                         R26 0 1
      147 GETTABLEKS                       R27 R10 K20 ["Design"]
      149 SETLIST                          R26 R27 1 [1]
      151 NAMECALL                         R24 R23 K30 ["SetDerives"]
      153 CALL                             R24 2 0
      154 SETTABLEKS                       R7 R23 K5 ["Parent"]
      156 FORGLOOP                         R17 2 ; [-21]
      158 FORGLOOP                         R11 2 ; [-30]
      160 NEWCLOSURE                       R11 P0
      161 CAPTURE                          UPVAL U5
      162 CAPTURE                          VAL R5
      163 CAPTURE                          UPVAL U4
      164 CAPTURE                          REF R1
      165 CAPTURE                          VAL R10
      166 CAPTURE                          REF R8
      167 GETUPVAL                         R12 5
      168 MOVE                             R13 R5
      169 NEWCLOSURE                       R14 P1
      170 CAPTURE                          VAL R11
      171 CALL                             R12 2 1
      172 GETTABLEKS                       R13 R0 K31 ["Unloading"]
      174 NEWCLOSURE                       R15 P2
      175 CAPTURE                          VAL R12
      176 NAMECALL                         R13 R13 K32 ["Connect"]
      178 CALL                             R13 2 0
      179 JUMPIF                           R2 ; [+1]
      180 GETUPVAL                         R2 2
      181 SETTABLEKS                       R2 R7 K5 ["Parent"]
      183 GETUPVAL                         R13 5
      184 MOVE                             R14 R5
      185 NEWCLOSURE                       R15 P3
      186 CAPTURE                          UPVAL U4
      187 CAPTURE                          REF R1
      188 CALL                             R13 2 1
      189 GETTABLEKS                       R16 R10 K20 ["Design"]
      191 FASTCALL2                        TABLE_INSERT R13 R16 ; [+4]
      193 MOVE                             R15 R13
      194 GETIMPORT                        R14 K10 [table.insert]
      196 CALL                             R14 2 0
      197 MOVE                             R16 R13
      198 NAMECALL                         R14 R8 K30 ["SetDerives"]
      200 CALL                             R14 2 0
      201 CLOSEUPVALS                      R1
      202 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [game]
        9 LOADK                            R3 K5 ["StylingService"]
       10 NAMECALL                         R1 R1 K6 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K8 [require]
       15 GETTABLEKS                       R3 R0 K2 ["Parent"]
       17 GETTABLEKS                       R3 R3 K9 ["Dash"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R2 K10 ["collectArray"]
       22 GETTABLEKS                       R4 R2 K11 ["copy"]
       24 GETIMPORT                        R5 K8 [require]
       26 GETIMPORT                        R6 K1 [script]
       28 GETTABLEKS                       R6 R6 K2 ["Parent"]
       30 GETTABLEKS                       R6 R6 K12 ["createStudioDesign"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K8 [require]
       35 GETTABLEKS                       R7 R0 K13 ["Util"]
       37 GETTABLEKS                       R7 R7 K14 ["getStudioSettings"]
       39 CALL                             R6 1 1
       40 GETIMPORT                        R7 K8 [require]
       42 GETTABLEKS                       R8 R0 K15 ["Style"]
       44 GETTABLEKS                       R8 R8 K16 ["StudioThemeFallback"]
       46 CALL                             R7 1 1
       47 DUPCLOSURE                       R8 K17 [PROTO_2]
       48 CAPTURE                          VAL R6
       49 CAPTURE                          VAL R7
       50 DUPCLOSURE                       R9 K18 [PROTO_3]
       51 DUPCLOSURE                       R10 K19 [PROTO_8]
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R9
       57 CAPTURE                          VAL R3
       58 RETURN                           R10 1
