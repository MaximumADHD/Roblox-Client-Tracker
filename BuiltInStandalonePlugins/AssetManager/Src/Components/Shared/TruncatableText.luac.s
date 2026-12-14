PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["function"] ; [+5]
        7 MOVE                             R2 R0
        8 MOVE                             R3 R1
        9 CALL                             R2 1 0
       10 RETURN                           R0 0
       11 FASTCALL1                        TYPEOF R0 ; [+3]
       12 MOVE                             R3 R0
       13 GETIMPORT                        R2 K1 [typeof]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K3 ["table"] ; [+3]
       18 SETTABLEKS                       R1 R0 K4 ["current"]
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 JUMPIF                           R1 ; [+3]
        6 GETUPVAL                         R1 2
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 3
       10 FASTCALL1                        TYPEOF R1 ; [+3]
       11 MOVE                             R3 R1
       12 GETIMPORT                        R2 K2 [typeof]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K3 ["function"] ; [+5]
       17 MOVE                             R2 R1
       18 MOVE                             R3 R0
       19 CALL                             R2 1 0
       20 RETURN                           R0 0
       21 FASTCALL1                        TYPEOF R1 ; [+3]
       22 MOVE                             R3 R1
       23 GETIMPORT                        R2 K2 [typeof]
       25 CALL                             R2 1 1
       26 JUMPIFNOTEQKS                    R2 K4 ["table"] ; [+3]
       28 SETTABLEKS                       R0 R1 K0 ["current"]
       30 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+11]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 GETUPVAL                         R1 2
        7 JUMPIFEQ                         R0 R1 ; [+6]
        9 GETUPVAL                         R0 3
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K0 ["current"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["GuiState"]
        4 GETIMPORT                        R3 K3 [Enum.GuiState.Hover]
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 NEWCLOSURE                       R0 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U0
        8 GETUPVAL                         R1 1
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K0 ["GuiState"]
       12 GETIMPORT                        R4 K3 [Enum.GuiState.Hover]
       14 JUMPIFEQ                         R3 R4 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 CALL                             R1 1 0
       19 GETUPVAL                         R1 0
       20 LOADK                            R3 K0 ["GuiState"]
       21 NAMECALL                         R1 R1 K4 ["GetPropertyChangedSignal"]
       23 CALL                             R1 2 1
       24 MOVE                             R3 R0
       25 NAMECALL                         R1 R1 K5 ["Connect"]
       27 CALL                             R1 2 1
       28 NEWCLOSURE                       R2 P1
       29 CAPTURE                          VAL R1
       30 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Hooks"]
        3 GETTABLEKS                       R2 R2 K1 ["useTokens"]
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["Hooks"]
        9 GETTABLEKS                       R3 R3 K2 ["useScaledValue"]
       11 LOADN                            R4 280
       12 CALL                             R3 1 1
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K3 ["useState"]
       16 LOADNIL                          R5
       17 CALL                             R4 1 2
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K4 ["useRef"]
       21 LOADNIL                          R7
       22 CALL                             R6 1 1
       23 GETUPVAL                         R7 1
       24 GETTABLEKS                       R7 R7 K3 ["useState"]
       26 LOADB                            R8 0
       27 CALL                             R7 1 2
       28 GETUPVAL                         R9 2
       29 GETTABLEKS                       R10 R0 K5 ["Text"]
       31 MOVE                             R11 R4
       32 CALL                             R9 2 1
       33 GETUPVAL                         R10 1
       34 GETTABLEKS                       R10 R10 K6 ["useCallback"]
       36 NEWCLOSURE                       R11 P0
       37 CAPTURE                          VAL R6
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R1
       41 NEWTABLE                         R12 0 1
       43 MOVE                             R13 R1
       44 SETLIST                          R12 R13 1 [1]
       46 CALL                             R10 2 1
       47 GETUPVAL                         R11 1
       48 GETTABLEKS                       R11 R11 K7 ["useEffect"]
       50 NEWCLOSURE                       R12 P1
       51 CAPTURE                          UPVAL U3
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R5
       55 CALL                             R11 1 0
       56 GETUPVAL                         R11 1
       57 GETTABLEKS                       R11 R11 K7 ["useEffect"]
       59 NEWCLOSURE                       R12 P2
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R8
       62 NEWTABLE                         R13 0 1
       64 MOVE                             R14 R4
       65 SETLIST                          R13 R14 1 [1]
       67 CALL                             R11 2 0
       68 GETIMPORT                        R11 K10 [table.clone]
       70 MOVE                             R12 R0
       71 CALL                             R11 1 1
       72 LOADNIL                          R12
       73 SETTABLEKS                       R12 R11 K11 ["tooltipSide"]
       75 SETTABLEKS                       R10 R11 K12 ["ref"]
       77 GETUPVAL                         R12 1
       78 GETTABLEKS                       R12 R12 K13 ["createElement"]
       80 GETUPVAL                         R13 1
       81 GETTABLEKS                       R13 R13 K14 ["Fragment"]
       83 LOADNIL                          R14
       84 DUPTABLE                         R15 K17 [{"Label", "Tooltip"}]
       85 GETUPVAL                         R16 1
       86 GETTABLEKS                       R16 R16 K13 ["createElement"]
       88 GETUPVAL                         R17 0
       89 GETTABLEKS                       R17 R17 K5 ["Text"]
       91 MOVE                             R18 R11
       92 CALL                             R16 2 1
       93 SETTABLEKS                       R16 R15 K15 ["Label"]
       95 JUMPIFNOT                        R9 ; [+166]
       96 GETUPVAL                         R16 1
       97 GETTABLEKS                       R16 R16 K13 ["createElement"]
       99 GETUPVAL                         R17 0
      100 GETTABLEKS                       R17 R17 K18 ["Popover"]
      102 GETTABLEKS                       R17 R17 K19 ["Root"]
      104 DUPTABLE                         R18 K23 [{["isOpen"], ["testId"] = "truncated-text-tooltip"}]
      105 SETTABLEKS                       R7 R18 K20 ["isOpen"]
      107 DUPTABLE                         R19 K26 [{"Anchor", "Content"}]
      108 GETUPVAL                         R20 1
      109 GETTABLEKS                       R20 R20 K13 ["createElement"]
      111 GETUPVAL                         R21 0
      112 GETTABLEKS                       R21 R21 K18 ["Popover"]
      114 GETTABLEKS                       R21 R21 K24 ["Anchor"]
      116 DUPTABLE                         R22 K28 [{"anchorRef"}]
      117 SETTABLEKS                       R6 R22 K27 ["anchorRef"]
      119 CALL                             R20 2 1
      120 SETTABLEKS                       R20 R19 K24 ["Anchor"]
      122 GETUPVAL                         R20 1
      123 GETTABLEKS                       R20 R20 K13 ["createElement"]
      125 GETUPVAL                         R21 0
      126 GETTABLEKS                       R21 R21 K18 ["Popover"]
      128 GETTABLEKS                       R21 R21 K25 ["Content"]
      130 DUPTABLE                         R22 K35 [{["align"], ["side"], ["radius"], ["backgroundStyle"], ["selectionGroup"] = False}]
      131 GETUPVAL                         R23 0
      132 GETTABLEKS                       R23 R23 K36 ["Enums"]
      134 GETTABLEKS                       R23 R23 K37 ["PopoverAlign"]
      136 GETTABLEKS                       R23 R23 K38 ["Start"]
      138 SETTABLEKS                       R23 R22 K29 ["align"]
      140 DUPTABLE                         R23 K41 [{"position", "offset"}]
      141 GETTABLEKS                       R24 R0 K11 ["tooltipSide"]
      143 JUMPIF                           R24 ; [+7]
      144 GETUPVAL                         R24 0
      145 GETTABLEKS                       R24 R24 K36 ["Enums"]
      147 GETTABLEKS                       R24 R24 K42 ["PopoverSide"]
      149 GETTABLEKS                       R24 R24 K43 ["Bottom"]
      151 SETTABLEKS                       R24 R23 K39 ["position"]
      153 GETTABLEKS                       R24 R2 K44 ["Size"]
      155 GETTABLEKS                       R24 R24 K45 ["Size_200"]
      157 SETTABLEKS                       R24 R23 K40 ["offset"]
      159 SETTABLEKS                       R23 R22 K30 ["side"]
      161 GETUPVAL                         R23 0
      162 GETTABLEKS                       R23 R23 K36 ["Enums"]
      164 GETTABLEKS                       R23 R23 K46 ["Radius"]
      166 GETTABLEKS                       R23 R23 K47 ["Small"]
      168 SETTABLEKS                       R23 R22 K31 ["radius"]
      170 GETTABLEKS                       R23 R2 K48 ["Inverse"]
      172 GETTABLEKS                       R23 R23 K49 ["Surface"]
      174 GETTABLEKS                       R23 R23 K50 ["Surface_0"]
      176 SETTABLEKS                       R23 R22 K32 ["backgroundStyle"]
      178 DUPTABLE                         R23 K52 [{"Container"}]
      179 GETUPVAL                         R24 1
      180 GETTABLEKS                       R24 R24 K13 ["createElement"]
      182 GETUPVAL                         R25 0
      183 GETTABLEKS                       R25 R25 K53 ["View"]
      185 DUPTABLE                         R26 K58 [{["tag"] = "auto-xy", ["padding"], ["sizeConstraint"]}]
      186 DUPTABLE                         R27 K63 [{"top", "bottom", "left", "right"}]
      187 GETIMPORT                        R28 K66 [UDim.new]
      189 LOADN                            R29 0
      190 GETTABLEKS                       R30 R2 K44 ["Size"]
      192 GETTABLEKS                       R30 R30 K67 ["Size_100"]
      194 CALL                             R28 2 1
      195 SETTABLEKS                       R28 R27 K59 ["top"]
      197 GETIMPORT                        R28 K66 [UDim.new]
      199 LOADN                            R29 0
      200 GETTABLEKS                       R30 R2 K44 ["Size"]
      202 GETTABLEKS                       R30 R30 K68 ["Size_150"]
      204 CALL                             R28 2 1
      205 SETTABLEKS                       R28 R27 K60 ["bottom"]
      207 GETIMPORT                        R28 K66 [UDim.new]
      209 LOADN                            R29 0
      210 GETTABLEKS                       R30 R2 K44 ["Size"]
      212 GETTABLEKS                       R30 R30 K68 ["Size_150"]
      214 CALL                             R28 2 1
      215 SETTABLEKS                       R28 R27 K61 ["left"]
      217 GETIMPORT                        R28 K66 [UDim.new]
      219 LOADN                            R29 0
      220 GETTABLEKS                       R30 R2 K44 ["Size"]
      222 GETTABLEKS                       R30 R30 K68 ["Size_150"]
      224 CALL                             R28 2 1
      225 SETTABLEKS                       R28 R27 K62 ["right"]
      227 SETTABLEKS                       R27 R26 K56 ["padding"]
      229 DUPTABLE                         R27 K70 [{"MaxSize"}]
      230 GETIMPORT                        R28 K72 [Vector2.new]
      232 MOVE                             R29 R3
      233 LOADK                            R30 K73 [Infinity]
      234 CALL                             R28 2 1
      235 SETTABLEKS                       R28 R27 K69 ["MaxSize"]
      237 SETTABLEKS                       R27 R26 K57 ["sizeConstraint"]
      239 DUPTABLE                         R27 K75 [{"Title"}]
      240 GETUPVAL                         R28 1
      241 GETTABLEKS                       R28 R28 K13 ["createElement"]
      243 GETUPVAL                         R29 0
      244 GETTABLEKS                       R29 R29 K5 ["Text"]
      246 DUPTABLE                         R30 K78 [{["Text"], ["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-emphasis", ["testId"] = "truncated-text-tooltip-title"}]
      247 GETTABLEKS                       R31 R0 K5 ["Text"]
      249 SETTABLEKS                       R31 R30 K5 ["Text"]
      251 CALL                             R28 2 1
      252 SETTABLEKS                       R28 R27 K74 ["Title"]
      254 CALL                             R24 3 1
      255 SETTABLEKS                       R24 R23 K51 ["Container"]
      257 CALL                             R20 3 1
      258 SETTABLEKS                       R20 R19 K25 ["Content"]
      260 CALL                             R16 3 1
      261 JUMP                             ; [+1]
      262 LOADNIL                          R16
      263 SETTABLEKS                       R16 R15 K16 ["Tooltip"]
      265 CALL                             R12 3 -1
      266 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Hooks"]
       27 GETTABLEKS                       R4 R4 K11 ["useIsTextTruncated"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Flags"]
       36 GETTABLEKS                       R5 R5 K13 ["getFFlagAmrAvoidCommitStateUpdates"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Src"]
       43 GETTABLEKS                       R6 R6 K12 ["Flags"]
       45 GETTABLEKS                       R6 R6 K14 ["getFFlagAmrMemoizeBrowserItems"]
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K15 [PROTO_0]
       49 DUPCLOSURE                       R7 K16 [PROTO_6]
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R4
       54 MOVE                             R9 R5
       55 CALL                             R9 0 1
       56 JUMPIFNOT                        R9 ; [+8]
       57 GETTABLEKS                       R8 R2 K17 ["memo"]
       59 GETTABLEKS                       R9 R2 K18 ["forwardRef"]
       61 MOVE                             R10 R7
       62 CALL                             R9 1 -1
       63 CALL                             R8 -1 1
       64 RETURN                           R8 1
       65 GETTABLEKS                       R8 R2 K18 ["forwardRef"]
       67 MOVE                             R9 R7
       68 CALL                             R8 1 1
       69 RETURN                           R8 1
