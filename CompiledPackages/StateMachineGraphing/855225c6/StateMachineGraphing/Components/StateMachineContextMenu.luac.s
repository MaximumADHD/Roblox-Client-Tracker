PROTO_0:
        0 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADB                            R0 0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["targetPinPosition"]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["nodeRenderInfoDispatcher"]
       11 GETTABLEKS                       R1 R1 K2 ["getMap"]
       13 CALL                             R1 0 3
       14 FORGPREP                         R1
       15 GETTABLEKS                       R6 R5 K3 ["position"]
       17 GETTABLEKS                       R7 R5 K4 ["size"]
       19 GETTABLEKS                       R8 R0 K5 ["X"]
       21 GETTABLEKS                       R9 R6 K5 ["X"]
       23 JUMPIFNOTLE                      R9 R8 ; [+27]
       25 GETTABLEKS                       R8 R0 K5 ["X"]
       27 GETTABLEKS                       R10 R6 K5 ["X"]
       29 GETTABLEKS                       R11 R7 K5 ["X"]
       31 ADD                              R9 R10 R11
       32 JUMPIFNOTLE                      R8 R9 ; [+18]
       34 GETTABLEKS                       R8 R0 K6 ["Y"]
       36 GETTABLEKS                       R9 R6 K6 ["Y"]
       38 JUMPIFNOTLE                      R8 R9 ; [+12]
       40 GETTABLEKS                       R8 R0 K6 ["Y"]
       42 GETTABLEKS                       R10 R6 K6 ["Y"]
       44 GETTABLEKS                       R11 R7 K6 ["Y"]
       46 SUB                              R9 R10 R11
       47 JUMPIFNOTLE                      R9 R8 ; [+3]
       49 LOADB                            R8 1
       50 RETURN                           R8 1
       51 FORGLOOP                         R1 2 ; [-37]
       53 LOADB                            R1 0
       54 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+11]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["createNode"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["STATE_NODE_TYPE"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["targetPinPosition"]
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K3 ["close"]
       16 CALL                             R0 0 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["deleteSelection"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["close"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["frameSelection"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["close"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+9]
        3 GETUPVAL                         R0 1
        4 JUMPIFEQKNIL                     R0 ; [+6]
        6 GETUPVAL                         R0 2
        7 JUMPIFNOT                        R0 ; [+3]
        8 GETUPVAL                         R0 0
        9 GETUPVAL                         R1 1
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 3
       12 GETTABLEKS                       R0 R0 K0 ["close"]
       14 CALL                             R0 0 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Localization"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["useContext"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K4 ["Context"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K3 ["useContext"]
       18 GETUPVAL                         R4 3
       19 GETTABLEKS                       R4 R4 K5 ["ViewportRectContext"]
       21 GETTABLEKS                       R4 R4 K4 ["Context"]
       23 CALL                             R3 1 1
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R4 R4 K3 ["useContext"]
       27 GETUPVAL                         R5 3
       28 GETTABLEKS                       R5 R5 K6 ["GraphContext"]
       30 GETTABLEKS                       R5 R5 K4 ["Context"]
       32 CALL                             R4 1 1
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K3 ["useContext"]
       36 GETUPVAL                         R6 3
       37 GETTABLEKS                       R6 R6 K7 ["InsertNodeContext"]
       39 GETTABLEKS                       R6 R6 K4 ["Context"]
       41 CALL                             R5 1 1
       42 GETUPVAL                         R6 1
       43 GETTABLEKS                       R6 R6 K3 ["useContext"]
       45 GETUPVAL                         R7 4
       46 GETTABLEKS                       R7 R7 K4 ["Context"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R7 R2 K8 ["hasDeletableSelection"]
       51 CALL                             R7 0 1
       52 GETTABLEKS                       R8 R6 K9 ["switchToState"]
       54 JUMPIFNOT                        R8 ; [+4]
       55 GETTABLEKS                       R9 R2 K10 ["getSelectedStateId"]
       57 CALL                             R9 0 1
       58 JUMP                             ; [+1]
       59 LOADNIL                          R9
       60 LOADB                            R10 0
       61 JUMPIFEQKNIL                     R9 ; [+4]
       63 GETTABLEKS                       R11 R6 K11 ["isSwitchToStateDisabled"]
       65 NOT                              R10 R11
       66 GETTABLEKS                       R11 R5 K12 ["visibleMenuState"]
       68 GETUPVAL                         R12 1
       69 GETTABLEKS                       R12 R12 K13 ["useMemo"]
       71 NEWCLOSURE                       R13 P0
       72 CAPTURE                          VAL R11
       73 CAPTURE                          VAL R4
       74 NEWTABLE                         R14 0 2
       76 MOVE                             R15 R11
       77 GETTABLEKS                       R16 R4 K14 ["nodeRenderInfoDispatcher"]
       79 SETLIST                          R14 R15 2 [1]
       81 CALL                             R12 2 1
       82 GETUPVAL                         R13 1
       83 GETTABLEKS                       R13 R13 K15 ["useCallback"]
       85 NEWCLOSURE                       R14 P1
       86 CAPTURE                          VAL R11
       87 CAPTURE                          VAL R4
       88 CAPTURE                          UPVAL U5
       89 CAPTURE                          VAL R0
       90 NEWTABLE                         R15 0 3
       92 GETTABLEKS                       R16 R4 K16 ["createNode"]
       94 MOVE                             R17 R11
       95 GETTABLEKS                       R18 R0 K17 ["close"]
       97 SETLIST                          R15 R16 3 [1]
       99 CALL                             R13 2 1
      100 GETUPVAL                         R14 1
      101 GETTABLEKS                       R14 R14 K15 ["useCallback"]
      103 NEWCLOSURE                       R15 P2
      104 CAPTURE                          VAL R2
      105 CAPTURE                          VAL R0
      106 NEWTABLE                         R16 0 2
      108 GETTABLEKS                       R17 R2 K18 ["deleteSelection"]
      110 GETTABLEKS                       R18 R0 K17 ["close"]
      112 SETLIST                          R16 R17 2 [1]
      114 CALL                             R14 2 1
      115 GETUPVAL                         R15 1
      116 GETTABLEKS                       R15 R15 K15 ["useCallback"]
      118 NEWCLOSURE                       R16 P3
      119 CAPTURE                          VAL R3
      120 CAPTURE                          VAL R0
      121 NEWTABLE                         R17 0 2
      123 GETTABLEKS                       R18 R3 K19 ["frameSelection"]
      125 GETTABLEKS                       R19 R0 K17 ["close"]
      127 SETLIST                          R17 R18 2 [1]
      129 CALL                             R15 2 1
      130 GETUPVAL                         R16 1
      131 GETTABLEKS                       R16 R16 K15 ["useCallback"]
      133 NEWCLOSURE                       R17 P4
      134 CAPTURE                          VAL R8
      135 CAPTURE                          VAL R9
      136 CAPTURE                          VAL R10
      137 CAPTURE                          VAL R0
      138 NEWTABLE                         R18 0 4
      140 MOVE                             R19 R8
      141 MOVE                             R20 R9
      142 MOVE                             R21 R10
      143 GETTABLEKS                       R22 R0 K17 ["close"]
      145 SETLIST                          R18 R19 4 [1]
      147 CALL                             R16 2 1
      148 GETTABLEKS                       R17 R0 K20 ["isOpen"]
      150 JUMPIF                           R17 ; [+2]
      151 LOADNIL                          R17
      152 RETURN                           R17 1
      153 NEWTABLE                         R17 0 2
      155 DUPTABLE                         R18 K22 [{"items"}]
      156 NEWTABLE                         R19 0 2
      158 DUPTABLE                         R20 K28 [{["id"] = "addState", ["text"], ["isDisabled"], ["onActivated"]}]
      159 GETUPVAL                         R22 6
      160 CALL                             R22 0 1
      161 JUMPIFNOT                        R22 ; [+8]
      162 LOADK                            R23 K29 ["Common"]
      163 LOADK                            R24 K30 ["StateMachineGraphing"]
      164 LOADK                            R25 K31 ["ContextMenu"]
      165 LOADK                            R26 K32 ["AddState"]
      166 NAMECALL                         R21 R1 K33 ["getExternalText"]
      168 CALL                             R21 5 1
      169 JUMP                             ; [+1]
      170 LOADK                            R21 K34 ["Add State"]
      171 SETTABLEKS                       R21 R20 K25 ["text"]
      173 SETTABLEKS                       R12 R20 K26 ["isDisabled"]
      175 SETTABLEKS                       R13 R20 K27 ["onActivated"]
      177 DUPTABLE                         R21 K36 [{["id"] = "delete", ["text"], ["isDisabled"], ["onActivated"]}]
      178 GETUPVAL                         R23 6
      179 CALL                             R23 0 1
      180 JUMPIFNOT                        R23 ; [+8]
      181 LOADK                            R24 K29 ["Common"]
      182 LOADK                            R25 K30 ["StateMachineGraphing"]
      183 LOADK                            R26 K31 ["ContextMenu"]
      184 LOADK                            R27 K37 ["Delete"]
      185 NAMECALL                         R22 R1 K33 ["getExternalText"]
      187 CALL                             R22 5 1
      188 JUMP                             ; [+1]
      189 LOADK                            R22 K37 ["Delete"]
      190 SETTABLEKS                       R22 R21 K25 ["text"]
      192 NOT                              R22 R7
      193 SETTABLEKS                       R22 R21 K26 ["isDisabled"]
      195 SETTABLEKS                       R14 R21 K27 ["onActivated"]
      197 SETLIST                          R19 R20 2 [1]
      199 SETTABLEKS                       R19 R18 K21 ["items"]
      201 DUPTABLE                         R19 K22 [{"items"}]
      202 NEWTABLE                         R20 0 1
      204 DUPTABLE                         R21 K38 [{["id"] = "frameSelection", ["text"], ["onActivated"]}]
      205 GETUPVAL                         R23 6
      206 CALL                             R23 0 1
      207 JUMPIFNOT                        R23 ; [+8]
      208 LOADK                            R24 K29 ["Common"]
      209 LOADK                            R25 K30 ["StateMachineGraphing"]
      210 LOADK                            R26 K31 ["ContextMenu"]
      211 LOADK                            R27 K39 ["FrameSelection"]
      212 NAMECALL                         R22 R1 K33 ["getExternalText"]
      214 CALL                             R22 5 1
      215 JUMP                             ; [+1]
      216 LOADK                            R22 K40 ["Frame Selection"]
      217 SETTABLEKS                       R22 R21 K25 ["text"]
      219 SETTABLEKS                       R15 R21 K27 ["onActivated"]
      221 SETLIST                          R20 R21 1 [1]
      223 SETTABLEKS                       R20 R19 K21 ["items"]
      225 SETLIST                          R17 R18 2 [1]
      227 JUMPIFEQKNIL                     R8 ; [+35]
      229 LOADN                            R20 2
      230 DUPTABLE                         R21 K22 [{"items"}]
      231 NEWTABLE                         R22 0 1
      233 DUPTABLE                         R23 K41 [{["id"] = "switchToState", ["text"], ["isDisabled"], ["onActivated"]}]
      234 GETUPVAL                         R25 6
      235 CALL                             R25 0 1
      236 JUMPIFNOT                        R25 ; [+8]
      237 LOADK                            R26 K29 ["Common"]
      238 LOADK                            R27 K30 ["StateMachineGraphing"]
      239 LOADK                            R28 K31 ["ContextMenu"]
      240 LOADK                            R29 K42 ["SwitchToState"]
      241 NAMECALL                         R24 R1 K33 ["getExternalText"]
      243 CALL                             R24 5 1
      244 JUMP                             ; [+1]
      245 LOADK                            R24 K43 ["Switch to State"]
      246 SETTABLEKS                       R24 R23 K25 ["text"]
      248 NOT                              R24 R10
      249 SETTABLEKS                       R24 R23 K26 ["isDisabled"]
      251 SETTABLEKS                       R16 R23 K27 ["onActivated"]
      253 SETLIST                          R22 R23 1 [1]
      255 SETTABLEKS                       R22 R21 K21 ["items"]
      257 FASTCALL3                        TABLE_INSERT R17 R20 R21
      259 MOVE                             R19 R17
      260 GETIMPORT                        R18 K46 [table.insert]
      262 CALL                             R18 3 0
      263 GETUPVAL                         R18 1
      264 GETTABLEKS                       R18 R18 K47 ["createElement"]
      266 GETUPVAL                         R19 7
      267 GETTABLEKS                       R19 R19 K48 ["Menu"]
      269 DUPTABLE                         R20 K51 [{"isOpen", "items", "onPressedOutside", "size"}]
      270 GETTABLEKS                       R21 R0 K20 ["isOpen"]
      272 SETTABLEKS                       R21 R20 K20 ["isOpen"]
      274 SETTABLEKS                       R17 R20 K21 ["items"]
      276 GETTABLEKS                       R21 R0 K17 ["close"]
      278 SETTABLEKS                       R21 R20 K49 ["onPressedOutside"]
      280 GETUPVAL                         R21 7
      281 GETTABLEKS                       R21 R21 K52 ["Enums"]
      283 GETTABLEKS                       R21 R21 K53 ["InputSize"]
      285 GETTABLEKS                       R21 R21 K54 ["XSmall"]
      287 SETTABLEKS                       R21 R20 K50 ["size"]
      289 CALL                             R18 2 -1
      290 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StateMachineGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["NodeGraphing"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Contexts"]
       39 GETTABLEKS                       R6 R6 K12 ["StateMachineNodeLibrary"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K11 ["Contexts"]
       46 GETTABLEKS                       R7 R7 K13 ["StateMachinePreviewContext"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K11 ["Contexts"]
       53 GETTABLEKS                       R8 R8 K14 ["StateMachineSelectionContext"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K15 ["Flags"]
       60 GETTABLEKS                       R9 R9 K16 ["getFFlagAnimGraphUI_Localization2"]
       62 CALL                             R8 1 1
       63 DUPCLOSURE                       R9 K17 [PROTO_0]
       64 DUPCLOSURE                       R10 K18 [PROTO_6]
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R4
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R5
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R1
       73 RETURN                           R10 1
