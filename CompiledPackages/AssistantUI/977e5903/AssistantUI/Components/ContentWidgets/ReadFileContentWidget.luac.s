PROTO_0:
        0 LOADK                            R3 K0 ["."]
        1 NAMECALL                         R1 R0 K1 ["split"]
        3 CALL                             R1 2 1
        4 LENGTH                           R4 R1
        5 GETTABLE                         R3 R1 R4
        6 OR                               R2 R3 R0
        7 RETURN                           R2 1

PROTO_1:
        0 JUMPIF                           R0 ; [+2]
        1 LOADK                            R2 K0 [""]
        2 RETURN                           R2 1
        3 JUMPIFNOT                        R1 ; [+2]
        4 JUMPIFNOTEQ                      R0 R1 ; [+7]
        6 LOADK                            R2 K1 [" L%*"]
        7 MOVE                             R4 R0
        8 NAMECALL                         R2 R2 K2 ["format"]
       10 CALL                             R2 2 1
       11 RETURN                           R2 1
       12 LOADK                            R2 K3 [" L%*-%*"]
       13 MOVE                             R4 R0
       14 MOVE                             R5 R1
       15 NAMECALL                         R2 R2 K2 ["format"]
       17 CALL                             R2 3 1
       18 RETURN                           R2 1

PROTO_2:
        0 DUPTABLE                         R0 K2 [{"Complete", "Pending"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K3 ["ReadFile"]
        3 LOADK                            R4 K0 ["Complete"]
        4 NAMECALL                         R1 R1 K4 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["Complete"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K3 ["ReadFile"]
       11 LOADK                            R4 K1 ["Pending"]
       12 NAMECALL                         R1 R1 K4 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["Pending"]
       17 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openScriptAsync"]
        3 DUPTABLE                         R1 K4 [{"path", "startLine", "endLine"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["path"]
        7 GETUPVAL                         R2 2
        8 SETTABLEKS                       R2 R1 K2 ["startLine"]
       10 GETUPVAL                         R2 3
       11 SETTABLEKS                       R2 R1 K3 ["endLine"]
       13 GETUPVAL                         R2 4
       14 CALL                             R0 2 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 0
        3 JUMPIFNOTEQKS                    R0 K0 [""] ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 1
        7 JUMPIF                           R0 ; [+1]
        8 RETURN                           R0 0
        9 GETIMPORT                        R0 K3 [task.spawn]
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["toolUse"]
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["toolUse"]
        5 GETTABLEKS                       R1 R1 K1 ["input"]
        7 JUMP                             ; [+1]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R3 R1 K3 ["target_file"]
       11 ORK                              R2 R3 K2 [""]
       12 GETTABLEKS                       R3 R1 K4 ["start_line_one_indexed"]
       14 GETTABLEKS                       R4 R1 K5 ["end_line_one_indexed_inclusive"]
       16 GETTABLEKS                       R5 R1 K6 ["datamodel_type"]
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K7 ["useContext"]
       21 GETUPVAL                         R7 2
       22 GETTABLEKS                       R7 R7 K8 ["Context"]
       24 CALL                             R6 1 1
       25 GETUPVAL                         R7 3
       26 CALL                             R7 0 1
       27 GETUPVAL                         R8 4
       28 GETTABLEKS                       R8 R8 K9 ["get"]
       30 CALL                             R8 0 1
       31 LOADK                            R12 K10 ["."]
       32 NAMECALL                         R10 R2 K11 ["split"]
       34 CALL                             R10 2 1
       35 LENGTH                           R12 R10
       36 GETTABLE                         R11 R10 R12
       37 OR                               R9 R11 R2
       38 GETTABLEKS                       R11 R0 K12 ["toolResult"]
       40 JUMPIFNOTEQKNIL                  R11 ; [+2]
       42 LOADB                            R10 0 +1
       43 LOADB                            R10 1
       44 MOVE                             R11 R10
       45 JUMPIFNOT                        R11 ; [+4]
       46 JUMPIFNOTEQKS                    R2 K2 [""] ; [+2]
       48 LOADB                            R11 0 +1
       49 LOADB                            R11 1
       50 GETUPVAL                         R12 1
       51 GETTABLEKS                       R12 R12 K13 ["useMemo"]
       53 DUPCLOSURE                       R13 K14 [PROTO_2]
       54 CAPTURE                          UPVAL U5
       55 NEWTABLE                         R14 0 1
       57 GETUPVAL                         R15 5
       58 GETTABLEKS                       R15 R15 K15 ["locale"]
       60 SETLIST                          R14 R15 1 [1]
       62 CALL                             R12 2 1
       63 LOADNIL                          R13
       64 LOADNIL                          R14
       65 JUMPIFNOTEQKS                    R9 K2 [""] ; [+9]
       67 JUMPIFNOT                        R10 ; [+3]
       68 GETTABLEKS                       R13 R12 K16 ["Complete"]
       70 JUMP                             ; [+2]
       71 GETTABLEKS                       R13 R12 K17 ["Pending"]
       73 LOADK                            R14 K2 [""]
       74 JUMP                             ; [+40]
       75 JUMPIFNOT                        R10 ; [+11]
       76 GETUPVAL                         R15 5
       77 LOADK                            R17 K18 ["ReadFile"]
       78 LOADK                            R18 K19 ["Read"]
       79 DUPTABLE                         R19 K21 [{"file"}]
       80 SETTABLEKS                       R9 R19 K20 ["file"]
       82 NAMECALL                         R15 R15 K22 ["getText"]
       84 CALL                             R15 4 1
       85 MOVE                             R13 R15
       86 JUMP                             ; [+10]
       87 GETUPVAL                         R15 5
       88 LOADK                            R17 K18 ["ReadFile"]
       89 LOADK                            R18 K23 ["Reading"]
       90 DUPTABLE                         R19 K21 [{"file"}]
       91 SETTABLEKS                       R9 R19 K20 ["file"]
       93 NAMECALL                         R15 R15 K22 ["getText"]
       95 CALL                             R15 4 1
       96 MOVE                             R13 R15
       97 JUMPIF                           R3 ; [+2]
       98 LOADK                            R14 K2 [""]
       99 JUMP                             ; [+15]
      100 JUMPIFNOT                        R4 ; [+2]
      101 JUMPIFNOTEQ                      R3 R4 ; [+7]
      103 LOADK                            R14 K24 [" L%*"]
      104 MOVE                             R16 R3
      105 NAMECALL                         R14 R14 K25 ["format"]
      107 CALL                             R14 2 1
      108 JUMP                             ; [+6]
      109 LOADK                            R14 K26 [" L%*-%*"]
      110 MOVE                             R16 R3
      111 MOVE                             R17 R4
      112 NAMECALL                         R14 R14 K25 ["format"]
      114 CALL                             R14 3 1
      115 GETUPVAL                         R15 1
      116 GETTABLEKS                       R15 R15 K27 ["useCallback"]
      118 NEWCLOSURE                       R16 P1
      119 CAPTURE                          VAL R2
      120 CAPTURE                          VAL R6
      121 CAPTURE                          VAL R3
      122 CAPTURE                          VAL R4
      123 CAPTURE                          VAL R5
      124 NEWTABLE                         R17 0 6
      126 MOVE                             R18 R8
      127 MOVE                             R19 R6
      128 MOVE                             R20 R2
      129 MOVE                             R21 R3
      130 MOVE                             R22 R4
      131 MOVE                             R23 R5
      132 SETLIST                          R17 R18 6 [1]
      134 CALL                             R15 2 1
      135 GETUPVAL                         R16 6
      136 GETUPVAL                         R17 7
      137 DUPTABLE                         R18 K31 [{["tag"] = "col gap-small size-full-0 auto-xy", ["LayoutOrder"]}]
      138 GETTABLEKS                       R19 R0 K30 ["LayoutOrder"]
      140 SETTABLEKS                       R19 R18 K30 ["LayoutOrder"]
      142 DUPTABLE                         R19 K33 [{"Title"}]
      143 GETUPVAL                         R20 6
      144 GETUPVAL                         R21 7
      145 DUPTABLE                         R22 K37 [{["tag"] = "row align-y-center size-full-600 padding-x-small radius-medium", ["LayoutOrder"], ["onActivated"], ["testId"]}]
      146 MOVE                             R23 R7
      147 CALL                             R23 0 1
      148 SETTABLEKS                       R23 R22 K30 ["LayoutOrder"]
      150 JUMPIFNOT                        R11 ; [+2]
      151 MOVE                             R23 R15
      152 JUMP                             ; [+1]
      153 LOADNIL                          R23
      154 SETTABLEKS                       R23 R22 K35 ["onActivated"]
      156 JUMPIFNOT                        R11 ; [+6]
      157 GETUPVAL                         R23 8
      158 GETTABLEKS                       R23 R23 K18 ["ReadFile"]
      160 GETTABLEKS                       R23 R23 K32 ["Title"]
      162 JUMP                             ; [+1]
      163 LOADNIL                          R23
      164 SETTABLEKS                       R23 R22 K36 ["testId"]
      166 DUPTABLE                         R23 K40 [{"Action", "Detail"}]
      167 GETUPVAL                         R24 6
      168 GETUPVAL                         R25 9
      169 DUPTABLE                         R26 K43 [{["tag"] = "auto-xy text-caption-medium content-muted", ["Text"], ["LayoutOrder"]}]
      170 SETTABLEKS                       R13 R26 K42 ["Text"]
      172 MOVE                             R27 R7
      173 CALL                             R27 0 1
      174 SETTABLEKS                       R27 R26 K30 ["LayoutOrder"]
      176 DUPTABLE                         R27 K45 [{"Shimmer"}]
      177 GETTABLEKS                       R29 R0 K12 ["toolResult"]
      179 NOT                              R28 R29
      180 JUMPIFNOT                        R28 ; [+3]
      181 GETUPVAL                         R28 6
      182 GETUPVAL                         R29 10
      183 CALL                             R28 1 1
      184 SETTABLEKS                       R28 R27 K44 ["Shimmer"]
      186 CALL                             R24 3 1
      187 SETTABLEKS                       R24 R23 K38 ["Action"]
      189 LOADB                            R24 0
      190 JUMPIFEQKS                       R14 K2 [""] ; [+11]
      192 GETUPVAL                         R24 6
      193 GETUPVAL                         R25 9
      194 DUPTABLE                         R26 K47 [{["tag"] = "auto-xy text-caption-medium text-truncate-end content-muted", ["Text"], ["LayoutOrder"]}]
      195 SETTABLEKS                       R14 R26 K42 ["Text"]
      197 MOVE                             R27 R7
      198 CALL                             R27 0 1
      199 SETTABLEKS                       R27 R26 K30 ["LayoutOrder"]
      201 CALL                             R24 2 1
      202 SETTABLEKS                       R24 R23 K39 ["Detail"]
      204 CALL                             R20 3 1
      205 SETTABLEKS                       R20 R19 K32 ["Title"]
      207 CALL                             R16 3 -1
      208 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["DataModelType"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Guest"]
       18 GETTABLEKS                       R3 R3 K9 ["Environment"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Parent"]
       25 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Parent"]
       32 GETTABLEKS                       R5 R5 K12 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K10 ["Parent"]
       39 GETTABLEKS                       R6 R6 K13 ["ReactUtils"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K14 ["Components"]
       46 GETTABLEKS                       R7 R7 K15 ["Contexts"]
       48 GETTABLEKS                       R7 R7 K16 ["Actions"]
       50 GETTABLEKS                       R7 R7 K17 ["ReadFileActionsContext"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K14 ["Components"]
       57 GETTABLEKS                       R8 R8 K18 ["ShimmerGradient"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K6 ["Util"]
       64 GETTABLEKS                       R9 R9 K19 ["TestIds"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K20 ["Resources"]
       71 GETTABLEKS                       R10 R10 K21 ["Localization"]
       73 GETTABLEKS                       R10 R10 K22 ["Translator"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K23 ["Types"]
       80 CALL                             R10 1 1
       81 GETTABLEKS                       R11 R3 K24 ["Text"]
       83 GETTABLEKS                       R12 R3 K25 ["View"]
       85 GETTABLEKS                       R13 R5 K26 ["createNextOrder"]
       87 GETTABLEKS                       R14 R4 K27 ["createElement"]
       89 NEWTABLE                         R15 0 0
       91 DUPCLOSURE                       R16 K28 [PROTO_0]
       92 DUPCLOSURE                       R17 K29 [PROTO_1]
       93 DUPCLOSURE                       R18 K30 [PROTO_5]
       94 CAPTURE                          VAL R15
       95 CAPTURE                          VAL R4
       96 CAPTURE                          VAL R6
       97 CAPTURE                          VAL R13
       98 CAPTURE                          VAL R2
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R14
      101 CAPTURE                          VAL R12
      102 CAPTURE                          VAL R8
      103 CAPTURE                          VAL R11
      104 CAPTURE                          VAL R7
      105 DUPTABLE                         R19 K34 [{["Type"] = "ReadFile", ["ContentWidget"]}]
      106 GETTABLEKS                       R20 R4 K35 ["memo"]
      108 MOVE                             R21 R18
      109 CALL                             R20 1 1
      110 SETTABLEKS                       R20 R19 K33 ["ContentWidget"]
      112 RETURN                           R19 1
