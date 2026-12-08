PROTO_0:
        0 GETUPVAL                         R0 1
        1 GETUPVAL                         R1 2
        2 CALL                             R0 1 1
        3 SETUPVAL                         R0 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R4 K2 [Instance.new]
        2 LOADK                            R5 K3 ["StyleSheet"]
        3 CALL                             R4 1 1
        4 SETTABLEKS                       R0 R4 K4 ["Name"]
        6 GETUPVAL                         R5 0
        7 SETTABLEKS                       R5 R4 K5 ["Parent"]
        9 JUMPIFNOT                        R2 ; [+123]
       10 MOVE                             R5 R2
       11 LOADNIL                          R6
       12 LOADNIL                          R7
       13 FORGPREP                         R5
       14 FASTCALL1                        TYPEOF R9 ; [+3]
       15 MOVE                             R11 R9
       16 GETIMPORT                        R10 K7 [typeof]
       18 CALL                             R10 1 1
       19 JUMPIFNOTEQKS                    R10 K8 ["Color3"] ; [+38]
       21 GETUPVAL                         R10 1
       22 MOVE                             R11 R9
       23 CALL                             R10 1 3
       24 GETUPVAL                         R13 2
       25 JUMPIFNOT                        R13 ; [+26]
       26 JUMPIFEQ                         R9 R10 ; [+25]
       28 GETIMPORT                        R13 K10 [print]
       30 LOADK                            R14 K11 ["[DebugDeveloperFrameworkSdk] Stylesheet rule %s: (%s) replaced with the closest color system color %s[%s]: (%s)"]
       31 FASTCALL1                        TOSTRING R8 ; [+3]
       32 MOVE                             R17 R8
       33 GETIMPORT                        R16 K13 [tostring]
       35 CALL                             R16 1 1
       36 FASTCALL1                        TOSTRING R9 ; [+3]
       37 MOVE                             R18 R9
       38 GETIMPORT                        R17 K13 [tostring]
       40 CALL                             R17 1 1
       41 MOVE                             R18 R11
       42 MOVE                             R19 R12
       43 FASTCALL1                        TOSTRING R10 ; [+3]
       44 MOVE                             R21 R10
       45 GETIMPORT                        R20 K13 [tostring]
       47 CALL                             R20 1 1
       48 NAMECALL                         R14 R14 K14 ["format"]
       50 CALL                             R14 6 -1
       51 CALL                             R13 -1 0
       52 MOVE                             R15 R8
       53 MOVE                             R16 R10
       54 NAMECALL                         R13 R4 K15 ["SetAttribute"]
       56 CALL                             R13 3 0
       57 JUMP                             ; [+73]
       58 FASTCALL1                        TYPEOF R9 ; [+3]
       59 MOVE                             R11 R9
       60 GETIMPORT                        R10 K7 [typeof]
       62 CALL                             R10 1 1
       63 JUMPIFNOTEQKS                    R10 K16 ["ColorSequence"] ; [+62]
       65 NEWTABLE                         R10 0 0
       67 GETTABLEKS                       R11 R9 K17 ["Keypoints"]
       69 LOADNIL                          R12
       70 LOADNIL                          R13
       71 FORGPREP                         R11
       72 GETUPVAL                         R16 1
       73 GETTABLEKS                       R17 R15 K18 ["Value"]
       75 CALL                             R16 1 3
       76 GETUPVAL                         R19 2
       77 JUMPIFNOT                        R19 ; [+26]
       78 JUMPIFEQ                         R9 R16 ; [+25]
       80 GETIMPORT                        R19 K10 [print]
       82 LOADK                            R20 K19 ["[DebugDeveloperFrameworkSdk] Stylesheet rule %s: (%s) replaced color sequence color with the closest color system color %s[%s]: (%s)"]
       83 FASTCALL1                        TOSTRING R8 ; [+3]
       84 MOVE                             R23 R8
       85 GETIMPORT                        R22 K13 [tostring]
       87 CALL                             R22 1 1
       88 FASTCALL1                        TOSTRING R9 ; [+3]
       89 MOVE                             R24 R9
       90 GETIMPORT                        R23 K13 [tostring]
       92 CALL                             R23 1 1
       93 MOVE                             R24 R17
       94 MOVE                             R25 R18
       95 FASTCALL1                        TOSTRING R16 ; [+3]
       96 MOVE                             R27 R16
       97 GETIMPORT                        R26 K13 [tostring]
       99 CALL                             R26 1 1
      100 NAMECALL                         R20 R20 K14 ["format"]
      102 CALL                             R20 6 -1
      103 CALL                             R19 -1 0
      104 MOVE                             R20 R10
      105 GETIMPORT                        R21 K21 [ColorSequenceKeypoint.new]
      107 GETTABLEKS                       R22 R15 K22 ["Time"]
      109 MOVE                             R23 R16
      110 CALL                             R21 2 -1
      111 FASTCALL                         TABLE_INSERT ; [+2]
      112 GETIMPORT                        R19 K25 [table.insert]
      114 CALL                             R19 -1 0
      115 FORGLOOP                         R11 2 ; [-44]
      117 MOVE                             R13 R8
      118 GETIMPORT                        R14 K26 [ColorSequence.new]
      120 MOVE                             R15 R10
      121 CALL                             R14 1 -1
      122 NAMECALL                         R11 R4 K15 ["SetAttribute"]
      124 CALL                             R11 -1 0
      125 JUMP                             ; [+5]
      126 MOVE                             R12 R8
      127 MOVE                             R13 R9
      128 NAMECALL                         R10 R4 K15 ["SetAttribute"]
      130 CALL                             R10 3 0
      131 FORGLOOP                         R5 2 ; [-118]
      133 JUMPIFNOT                        R1 ; [+37]
      134 LOADNIL                          R5
      135 NEWCLOSURE                       R7 P0
      136 CAPTURE                          REF R5
      137 CAPTURE                          UPVAL U3
      138 CAPTURE                          VAL R1
      139 FASTPCALL                        pcall 1 ; [+2]
      140 GETIMPORT                        R6 K28 [pcall]
      142 CALL                             R6 1 1
      143 JUMPIF                           R6 ; [+8]
      144 GETIMPORT                        R6 K30 [error]
      146 LOADK                            R7 K31 ["Zero priorities mixed with non-zero priorities in StyleRule children for StyleSheet: %*"]
      147 MOVE                             R9 R0
      148 NAMECALL                         R7 R7 K14 ["format"]
      150 CALL                             R7 2 1
      151 CALL                             R6 1 0
      152 MOVE                             R6 R1
      153 LOADNIL                          R7
      154 LOADNIL                          R8
      155 FORGPREP                         R6
      156 JUMPIFNOT                        R5 ; [+9]
      157 MOVE                             R13 R10
      158 NAMECALL                         R15 R4 K32 ["GetStyleRules"]
      160 CALL                             R15 1 1
      161 LENGTH                           R14 R15
      162 NAMECALL                         R11 R4 K33 ["InsertStyleRule"]
      164 CALL                             R11 3 0
      165 JUMP                             ; [+2]
      166 SETTABLEKS                       R4 R10 K5 ["Parent"]
      168 FORGLOOP                         R6 2 ; [-13]
      170 CLOSEUPVALS                      R5
      171 JUMPIFNOT                        R3 ; [+4]
      172 MOVE                             R7 R3
      173 NAMECALL                         R5 R4 K34 ["SetDerives"]
      175 CALL                             R5 2 0
      176 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StylingService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R2 R1 K6 ["Parent"]
       13 GETIMPORT                        R3 K8 [require]
       15 GETTABLEKS                       R4 R1 K9 ["shouldOrderStyleRulesByInsertion"]
       17 CALL                             R3 1 1
       18 GETIMPORT                        R4 K8 [require]
       20 GETTABLEKS                       R5 R2 K10 ["Style"]
       22 GETTABLEKS                       R5 R5 K11 ["getClosestColorSystemColor"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K1 [game]
       27 LOADK                            R7 K12 ["DebugDeveloperFrameworkSdk"]
       28 NAMECALL                         R5 R5 K13 ["GetFastFlag"]
       30 CALL                             R5 2 1
       31 DUPCLOSURE                       R6 K14 [PROTO_1]
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R4
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R3
       36 RETURN                           R6 1
