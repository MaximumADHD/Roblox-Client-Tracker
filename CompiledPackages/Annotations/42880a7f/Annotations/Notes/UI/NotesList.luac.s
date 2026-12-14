PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["StudioLocaleId"]
        3 RETURN                           R0 1

PROTO_1:
        0 DUPCLOSURE                       R2 K0 [PROTO_0]
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K2 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIFNOT                        R1 ; [+11]
        7 FASTCALL1                        TYPE R2 ; [+3]
        8 MOVE                             R5 R2
        9 GETIMPORT                        R4 K4 [type]
       11 CALL                             R4 1 1
       12 JUMPIFNOTEQKS                    R4 K5 ["string"] ; [+5]
       14 JUMPIFEQKS                       R2 K6 [""] ; [+3]
       16 MOVE                             R3 R2
       17 JUMP                             ; [+1]
       18 LOADK                            R3 K7 ["en-us"]
       19 GETIMPORT                        R4 K10 [DateTime.fromUnixTimestampMillis]
       21 GETTABLEKS                       R5 R0 K11 ["metadata"]
       23 GETTABLEKS                       R5 R5 K12 ["modifiedTimestamp"]
       25 CALL                             R4 1 1
       26 LOADK                            R6 K13 ["LT MMM D"]
       27 MOVE                             R7 R3
       28 NAMECALL                         R4 R4 K14 ["FormatLocalTime"]
       30 CALL                             R4 3 -1
       31 RETURN                           R4 -1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["metadata"]
        2 GETTABLEKS                       R2 R2 K1 ["modifiedTimestamp"]
        4 GETTABLEKS                       R3 R1 K0 ["metadata"]
        6 GETTABLEKS                       R3 R3 K1 ["modifiedTimestamp"]
        8 JUMPIFEQ                         R2 R3 ; [+14]
       10 GETTABLEKS                       R3 R0 K0 ["metadata"]
       12 GETTABLEKS                       R3 R3 K1 ["modifiedTimestamp"]
       14 GETTABLEKS                       R4 R1 K0 ["metadata"]
       16 GETTABLEKS                       R4 R4 K1 ["modifiedTimestamp"]
       18 JUMPIFLT                         R4 R3 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 RETURN                           R2 1
       23 GETTABLEKS                       R3 R0 K0 ["metadata"]
       25 GETTABLEKS                       R3 R3 K2 ["id"]
       27 GETTABLEKS                       R4 R1 K0 ["metadata"]
       29 GETTABLEKS                       R4 R4 K2 ["id"]
       31 JUMPIFLT                         R4 R3 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onNoteOpened"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["note"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolvedToggled"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["note"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["note"]
        2 GETTABLEKS                       R1 R1 K1 ["metadata"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K2 ["useCallback"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 NEWTABLE                         R4 0 2
       11 GETTABLEKS                       R5 R0 K3 ["onNoteOpened"]
       13 GETTABLEKS                       R6 R0 K0 ["note"]
       15 SETLIST                          R4 R5 2 [1]
       17 CALL                             R2 2 1
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K2 ["useCallback"]
       21 NEWCLOSURE                       R4 P1
       22 CAPTURE                          VAL R0
       23 NEWTABLE                         R5 0 2
       25 GETTABLEKS                       R6 R0 K4 ["onResolvedToggled"]
       27 GETTABLEKS                       R7 R0 K0 ["note"]
       29 SETLIST                          R5 R6 2 [1]
       31 CALL                             R3 2 1
       32 GETUPVAL                         R4 1
       33 GETTABLEKS                       R4 R4 K5 ["createNextOrder"]
       35 CALL                             R4 0 1
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K5 ["createNextOrder"]
       39 CALL                             R5 0 1
       40 GETUPVAL                         R6 2
       41 GETUPVAL                         R7 3
       42 GETTABLEKS                       R7 R7 K6 ["View"]
       44 DUPTABLE                         R8 K14 [{["tag"] = "row align-y-center gap-small padding-x-small radius-medium", ["Size"], ["onActivated"], ["LayoutOrder"], ["testId"] = "AnnotationsNotesListRow"}]
       45 GETIMPORT                        R9 K17 [UDim2.new]
       47 LOADN                            R10 1
       48 LOADN                            R11 0
       49 LOADN                            R12 0
       50 LOADN                            R13 56
       51 CALL                             R9 4 1
       52 SETTABLEKS                       R9 R8 K9 ["Size"]
       54 SETTABLEKS                       R2 R8 K10 ["onActivated"]
       56 GETTABLEKS                       R9 R0 K11 ["LayoutOrder"]
       58 SETTABLEKS                       R9 R8 K11 ["LayoutOrder"]
       60 DUPTABLE                         R9 K20 [{"Summary", "Resolve"}]
       61 GETUPVAL                         R10 2
       62 GETUPVAL                         R11 3
       63 GETTABLEKS                       R11 R11 K6 ["View"]
       65 DUPTABLE                         R12 K22 [{["tag"] = "col gap-xsmall grow size-0-0 auto-y", ["LayoutOrder"]}]
       66 MOVE                             R13 R4
       67 CALL                             R13 0 1
       68 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
       70 DUPTABLE                         R13 K25 [{"Prompt", "ModifiedTime"}]
       71 GETUPVAL                         R14 2
       72 GETUPVAL                         R15 3
       73 GETTABLEKS                       R15 R15 K26 ["Text"]
       75 DUPTABLE                         R16 K29 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-truncate-end text-align-x-left content-emphasis", ["LayoutOrder"], ["testId"] = "AnnotationsNotesListPrompt"}]
       76 GETIMPORT                        R17 K32 [string.gsub]
       78 GETTABLEKS                       R18 R1 K33 ["prompt"]
       80 LOADK                            R19 K34 ["%s*[\r\n]+%s*"]
       81 LOADK                            R20 K35 [" "]
       82 CALL                             R17 3 1
       83 SETTABLEKS                       R17 R16 K26 ["Text"]
       85 MOVE                             R17 R5
       86 CALL                             R17 0 1
       87 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
       89 CALL                             R14 2 1
       90 SETTABLEKS                       R14 R13 K23 ["Prompt"]
       92 GETUPVAL                         R14 2
       93 GETUPVAL                         R15 3
       94 GETTABLEKS                       R15 R15 K26 ["Text"]
       96 DUPTABLE                         R16 K38 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-align-x-left content-muted", ["LayoutOrder"], ["testId"] = "AnnotationsNotesListTime"}]
       97 GETUPVAL                         R17 4
       98 GETTABLEKS                       R18 R0 K0 ["note"]
      100 CALL                             R17 1 1
      101 SETTABLEKS                       R17 R16 K26 ["Text"]
      103 MOVE                             R17 R5
      104 CALL                             R17 0 1
      105 SETTABLEKS                       R17 R16 K11 ["LayoutOrder"]
      107 CALL                             R14 2 1
      108 SETTABLEKS                       R14 R13 K24 ["ModifiedTime"]
      110 CALL                             R10 3 1
      111 SETTABLEKS                       R10 R9 K18 ["Summary"]
      113 GETTABLEKS                       R11 R0 K39 ["isReadOnly"]
      115 JUMPIFNOT                        R11 ; [+2]
      116 LOADNIL                          R10
      117 JUMP                             ; [+18]
      118 GETUPVAL                         R10 2
      119 GETUPVAL                         R11 5
      120 DUPTABLE                         R12 K42 [{["isResolved"], ["onActivated"], ["LayoutOrder"], ["testId"] = "AnnotationsNotesListResolve"}]
      121 GETTABLEKS                       R14 R1 K43 ["status"]
      123 JUMPIFEQKS                       R14 K44 ["done"] ; [+2]
      125 LOADB                            R13 0 +1
      126 LOADB                            R13 1
      127 SETTABLEKS                       R13 R12 K40 ["isResolved"]
      129 SETTABLEKS                       R3 R12 K10 ["onActivated"]
      131 MOVE                             R13 R4
      132 CALL                             R13 0 1
      133 SETTABLEKS                       R13 R12 K11 ["LayoutOrder"]
      135 CALL                             R10 2 1
      136 SETTABLEKS                       R10 R9 K19 ["Resolve"]
      138 CALL                             R6 3 -1
      139 RETURN                           R6 -1

PROTO_6:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_6]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 JUMPIFNOTEQKS                    R0 K0 ["showsOnlyResolved"] ; [+10]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["onShowsOnlyResolvedChanged"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K0 ["showsOnlyResolved"]
        8 NOT                              R2 R3
        9 CALL                             R1 1 0
       10 JUMP                             ; [+31]
       11 JUMPIFNOTEQKS                    R0 K2 ["showsPins"] ; [+10]
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K3 ["onShowsPinsChanged"]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K2 ["showsPins"]
       19 NOT                              R2 R3
       20 CALL                             R1 1 0
       21 JUMP                             ; [+20]
       22 JUMPIFNOTEQKS                    R0 K4 ["poppedOut"] ; [+19]
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K5 ["current"]
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K6 ["onPoppedOutChanged"]
       30 GETUPVAL                         R4 0
       31 GETTABLEKS                       R4 R4 K7 ["isPoppedOut"]
       33 NOT                              R3 R4
       34 JUMPIFEQKNIL                     R1 ; [+4]
       36 GETTABLEKS                       R4 R1 K8 ["AbsoluteSize"]
       38 JUMP                             ; [+2]
       39 GETIMPORT                        R4 K11 [Vector2.zero]
       41 CALL                             R2 2 0
       42 GETUPVAL                         R1 2
       43 LOADB                            R2 0
       44 CALL                             R1 1 0
       45 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["onResolvedChanged"]
        4 GETTABLEKS                       R3 R0 K1 ["metadata"]
        6 GETTABLEKS                       R3 R3 K2 ["id"]
        8 GETTABLEKS                       R5 R0 K1 ["metadata"]
       10 GETTABLEKS                       R5 R5 K3 ["status"]
       12 JUMPIFNOTEQKS                    R5 K4 ["done"] ; [+2]
       14 LOADB                            R4 0 +1
       15 LOADB                            R4 1
       16 CALL                             R2 2 -1
       17 CALL                             R1 -1 0
       18 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Enums"]
        3 GETTABLEKS                       R1 R1 K1 ["ControlState"]
        5 GETTABLEKS                       R1 R1 K2 ["Pressed"]
        7 JUMPIFNOTEQ                      R0 R1 ; [+11]
        9 GETUPVAL                         R1 1
       10 GETUPVAL                         R2 2
       11 NAMECALL                         R2 R2 K3 ["GetMouseLocation"]
       13 CALL                             R2 1 1
       14 SETTABLEKS                       R2 R1 K4 ["current"]
       16 GETUPVAL                         R1 3
       17 LOADB                            R2 1
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMouseLocation"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["current"]
        7 JUMPIFEQKNIL                     R1 ; [+6]
        9 GETUPVAL                         R2 2
       10 GETTABLEKS                       R2 R2 K2 ["onMoved"]
       12 SUB                              R3 R0 R1
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 1
       15 SETTABLEKS                       R0 R2 K1 ["current"]
       17 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R1 R2 ; [+3]
        6 GETUPVAL                         R1 0
        7 CALL                             R1 0 0
        8 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFNOTEQ                      R1 R2 ; [+3]
        6 GETUPVAL                         R1 0
        7 CALL                             R1 0 0
        8 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 NEWTABLE                         R0 0 3
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["InputChanged"]
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U2
       11 NAMECALL                         R1 R1 K1 ["Connect"]
       13 CALL                             R1 2 1
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K2 ["InputEnded"]
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          UPVAL U3
       19 NAMECALL                         R2 R2 K1 ["Connect"]
       21 CALL                             R2 2 1
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K3 ["WindowFocusReleased"]
       25 GETUPVAL                         R5 3
       26 NAMECALL                         R3 R3 K1 ["Connect"]
       28 CALL                             R3 2 -1
       29 SETLIST                          R0 R1 -1 [1]
       31 NEWCLOSURE                       R1 P2
       32 CAPTURE                          VAL R0
       33 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useRef"]
        9 LOADNIL                          R3
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K2 ["useRef"]
       14 LOADNIL                          R4
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K3 ["useState"]
       19 LOADB                            R5 0
       20 CALL                             R4 1 2
       21 GETUPVAL                         R6 1
       22 GETTABLEKS                       R6 R6 K3 ["useState"]
       24 LOADB                            R7 0
       25 CALL                             R6 1 2
       26 GETUPVAL                         R8 1
       27 GETTABLEKS                       R8 R8 K3 ["useState"]
       29 LOADNIL                          R9
       30 CALL                             R8 1 2
       31 GETUPVAL                         R10 1
       32 GETTABLEKS                       R10 R10 K4 ["useCallback"]
       34 NEWCLOSURE                       R11 P0
       35 CAPTURE                          VAL R7
       36 NEWTABLE                         R12 0 0
       38 CALL                             R10 2 1
       39 GETUPVAL                         R11 1
       40 GETTABLEKS                       R11 R11 K4 ["useCallback"]
       42 NEWCLOSURE                       R12 P1
       43 CAPTURE                          VAL R7
       44 NEWTABLE                         R13 0 0
       46 CALL                             R11 2 1
       47 GETUPVAL                         R12 2
       48 GETTABLEKS                       R12 R12 K5 ["useEventCallback"]
       50 NEWCLOSURE                       R13 P2
       51 CAPTURE                          VAL R0
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R7
       54 CALL                             R12 1 1
       55 GETUPVAL                         R13 2
       56 GETTABLEKS                       R13 R13 K5 ["useEventCallback"]
       58 NEWCLOSURE                       R14 P3
       59 CAPTURE                          VAL R9
       60 CAPTURE                          VAL R0
       61 CALL                             R13 1 1
       62 GETUPVAL                         R14 1
       63 GETTABLEKS                       R14 R14 K4 ["useCallback"]
       65 NEWCLOSURE                       R15 P4
       66 CAPTURE                          UPVAL U0
       67 CAPTURE                          VAL R3
       68 CAPTURE                          UPVAL U3
       69 CAPTURE                          VAL R5
       70 NEWTABLE                         R16 0 0
       72 CALL                             R14 2 1
       73 GETUPVAL                         R15 1
       74 GETTABLEKS                       R15 R15 K4 ["useCallback"]
       76 NEWCLOSURE                       R16 P5
       77 CAPTURE                          VAL R5
       78 NEWTABLE                         R17 0 0
       80 CALL                             R15 2 1
       81 GETUPVAL                         R16 2
       82 GETTABLEKS                       R16 R16 K5 ["useEventCallback"]
       84 NEWCLOSURE                       R17 P6
       85 CAPTURE                          UPVAL U3
       86 CAPTURE                          VAL R3
       87 CAPTURE                          VAL R0
       88 CALL                             R16 1 1
       89 GETUPVAL                         R17 1
       90 GETTABLEKS                       R17 R17 K6 ["useEffect"]
       92 NEWCLOSURE                       R18 P7
       93 CAPTURE                          VAL R4
       94 CAPTURE                          UPVAL U3
       95 CAPTURE                          VAL R16
       96 CAPTURE                          VAL R15
       97 NEWTABLE                         R19 0 1
       99 MOVE                             R20 R4
      100 SETLIST                          R19 R20 1 [1]
      102 CALL                             R17 2 0
      103 NEWTABLE                         R17 0 0
      105 GETTABLEKS                       R18 R0 K7 ["notes"]
      107 LOADNIL                          R19
      108 LOADNIL                          R20
      109 FORGPREP                         R18
      110 GETTABLEKS                       R24 R22 K8 ["metadata"]
      112 GETTABLEKS                       R24 R24 K9 ["status"]
      114 JUMPIFEQKS                       R24 K10 ["done"] ; [+2]
      116 LOADB                            R23 0 +1
      117 LOADB                            R23 1
      118 GETTABLEKS                       R24 R0 K11 ["showsOnlyResolved"]
      120 JUMPIFNOTEQ                      R23 R24 ; [+8]
      122 FASTCALL2                        TABLE_INSERT R17 R22 ; [+5]
      124 MOVE                             R24 R17
      125 MOVE                             R25 R22
      126 GETIMPORT                        R23 K14 [table.insert]
      128 CALL                             R23 2 0
      129 FORGLOOP                         R18 2 ; [-20]
      131 GETIMPORT                        R18 K16 [table.sort]
      133 MOVE                             R19 R17
      134 GETUPVAL                         R20 4
      135 CALL                             R18 2 0
      136 NEWTABLE                         R18 1 0
      138 GETUPVAL                         R19 2
      139 GETTABLEKS                       R19 R19 K17 ["createNextOrder"]
      141 CALL                             R19 0 1
      142 MOVE                             R20 R17
      143 LOADNIL                          R21
      144 LOADNIL                          R22
      145 FORGPREP                         R20
      146 LOADN                            R25 1
      147 JUMPIFNOTLT                      R25 R23 ; [+20]
      149 LOADK                            R25 K18 ["Divider_%*"]
      150 GETTABLEKS                       R27 R24 K8 ["metadata"]
      152 GETTABLEKS                       R27 R27 K19 ["id"]
      154 NAMECALL                         R25 R25 K20 ["format"]
      156 CALL                             R25 2 1
      157 GETUPVAL                         R26 5
      158 GETUPVAL                         R27 0
      159 GETTABLEKS                       R27 R27 K21 ["Divider"]
      161 DUPTABLE                         R28 K23 [{"LayoutOrder"}]
      162 MOVE                             R29 R19
      163 CALL                             R29 0 1
      164 SETTABLEKS                       R29 R28 K22 ["LayoutOrder"]
      166 CALL                             R26 2 1
      167 SETTABLE                         R26 R18 R25
      168 GETTABLEKS                       R25 R24 K8 ["metadata"]
      170 GETTABLEKS                       R25 R25 K19 ["id"]
      172 GETUPVAL                         R26 5
      173 GETUPVAL                         R27 6
      174 DUPTABLE                         R28 K28 [{"note", "isReadOnly", "onNoteOpened", "onResolvedToggled", "LayoutOrder"}]
      175 SETTABLEKS                       R24 R28 K24 ["note"]
      177 GETTABLEKS                       R29 R0 K25 ["isReadOnly"]
      179 SETTABLEKS                       R29 R28 K25 ["isReadOnly"]
      181 GETTABLEKS                       R29 R0 K26 ["onNoteOpened"]
      183 SETTABLEKS                       R29 R28 K26 ["onNoteOpened"]
      185 SETTABLEKS                       R13 R28 K27 ["onResolvedToggled"]
      187 MOVE                             R29 R19
      188 CALL                             R29 0 1
      189 SETTABLEKS                       R29 R28 K22 ["LayoutOrder"]
      191 CALL                             R26 2 1
      192 SETTABLE                         R26 R18 R25
      193 FORGLOOP                         R20 2 ; [-48]
      195 LENGTH                           R20 R17
      196 LOADN                            R21 6
      197 JUMPIFNOTLT                      R21 R20 ; [+17]
      199 GETUPVAL                         R20 5
      200 LOADK                            R21 K29 ["UIPadding"]
      201 DUPTABLE                         R22 K31 [{"PaddingRight"}]
      202 GETIMPORT                        R23 K34 [UDim.new]
      204 LOADN                            R24 0
      205 GETTABLEKS                       R25 R1 K35 ["Gap"]
      207 GETTABLEKS                       R25 R25 K36 ["XSmall"]
      209 CALL                             R23 2 1
      210 SETTABLEKS                       R23 R22 K30 ["PaddingRight"]
      212 CALL                             R20 2 1
      213 SETTABLEKS                       R20 R18 K37 ["ScrollBarGap"]
      215 LENGTH                           R21 R17
      216 FASTCALL2K                       MATH_MIN R21 K38 ; [+4]
      218 LOADK                            R22 K38 [6]
      219 GETIMPORT                        R20 K41 [math.min]
      221 CALL                             R20 2 1
      222 MULK                             R22 R20 K42 [56]
      223 SUBK                             R24 R20 K43 [1]
      224 GETTABLEKS                       R25 R1 K44 ["Stroke"]
      226 GETTABLEKS                       R25 R25 K45 ["Standard"]
      228 MUL                              R23 R24 R25
      229 ADD                              R21 R22 R23
      230 GETUPVAL                         R22 2
      231 GETTABLEKS                       R22 R22 K17 ["createNextOrder"]
      233 CALL                             R22 0 1
      234 GETUPVAL                         R23 2
      235 GETTABLEKS                       R23 R23 K17 ["createNextOrder"]
      237 CALL                             R23 0 1
      238 GETUPVAL                         R24 5
      239 GETUPVAL                         R25 0
      240 GETTABLEKS                       R25 R25 K46 ["View"]
      242 DUPTABLE                         R26 K53 [{["ref"], ["tag"] = "col gap-small padding-small auto-y", ["Size"], ["testId"] = "AnnotationsNotesList"}]
      243 SETTABLEKS                       R2 R26 K47 ["ref"]
      245 GETIMPORT                        R27 K56 [UDim2.fromOffset]
      247 LOADN                            R28 300
      248 LOADN                            R29 0
      249 CALL                             R27 2 1
      250 SETTABLEKS                       R27 R26 K50 ["Size"]
      252 DUPTABLE                         R27 K60 [{"Header", "Error", "Rows"}]
      253 GETUPVAL                         R28 5
      254 GETUPVAL                         R29 0
      255 GETTABLEKS                       R29 R29 K46 ["View"]
      257 DUPTABLE                         R30 K65 [{["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y padding-left-small", ["onStateChanged"], ["onActivated"], ["stateLayer"], ["LayoutOrder"]}]
      258 GETTABLEKS                       R32 R0 K66 ["isPoppedOut"]
      260 JUMPIFNOT                        R32 ; [+2]
      261 MOVE                             R31 R14
      262 JUMP                             ; [+1]
      263 LOADNIL                          R31
      264 SETTABLEKS                       R31 R30 K62 ["onStateChanged"]
      266 GETTABLEKS                       R32 R0 K66 ["isPoppedOut"]
      268 JUMPIFNOT                        R32 ; [+2]
      269 MOVE                             R31 R15
      270 JUMP                             ; [+1]
      271 LOADNIL                          R31
      272 SETTABLEKS                       R31 R30 K63 ["onActivated"]
      274 DUPTABLE                         R31 K68 [{"affordance"}]
      275 GETUPVAL                         R32 0
      276 GETTABLEKS                       R32 R32 K69 ["Enums"]
      278 GETTABLEKS                       R32 R32 K70 ["StateLayerAffordance"]
      280 GETTABLEKS                       R32 R32 K71 ["None"]
      282 SETTABLEKS                       R32 R31 K67 ["affordance"]
      284 SETTABLEKS                       R31 R30 K64 ["stateLayer"]
      286 MOVE                             R31 R22
      287 CALL                             R31 0 1
      288 SETTABLEKS                       R31 R30 K22 ["LayoutOrder"]
      290 DUPTABLE                         R31 K75 [{"Title", "Settings", "Close"}]
      291 GETUPVAL                         R32 5
      292 GETUPVAL                         R33 0
      293 GETTABLEKS                       R33 R33 K76 ["Text"]
      295 DUPTABLE                         R34 K79 [{["Text"] = "Notes", ["tag"] = "grow size-0-0 auto-y text-title-medium text-align-x-left content-emphasis", ["LayoutOrder"]}]
      296 MOVE                             R35 R23
      297 CALL                             R35 0 1
      298 SETTABLEKS                       R35 R34 K22 ["LayoutOrder"]
      300 CALL                             R32 2 1
      301 SETTABLEKS                       R32 R31 K72 ["Title"]
      303 GETUPVAL                         R32 5
      304 GETUPVAL                         R33 0
      305 GETTABLEKS                       R33 R33 K80 ["Menu"]
      307 DUPTABLE                         R34 K87 [{"isOpen", "items", "size", "side", "align", "onActivated", "onPressedOutside", "LayoutOrder"}]
      308 SETTABLEKS                       R6 R34 K81 ["isOpen"]
      310 NEWTABLE                         R35 0 2
      312 DUPTABLE                         R36 K88 [{"items"}]
      313 NEWTABLE                         R37 0 2
      315 DUPTABLE                         R38 K92 [{["id"] = "showsOnlyResolved", ["text"] = "Show only resolved", ["isChecked"]}]
      316 GETTABLEKS                       R39 R0 K11 ["showsOnlyResolved"]
      318 SETTABLEKS                       R39 R38 K91 ["isChecked"]
      320 DUPTABLE                         R39 K95 [{["id"] = "showsPins", ["text"] = "Show pins", ["isChecked"]}]
      321 GETTABLEKS                       R40 R0 K93 ["showsPins"]
      323 SETTABLEKS                       R40 R39 K91 ["isChecked"]
      325 SETLIST                          R37 R38 2 [1]
      327 SETTABLEKS                       R37 R36 K82 ["items"]
      329 DUPTABLE                         R37 K88 [{"items"}]
      330 NEWTABLE                         R38 0 1
      332 DUPTABLE                         R39 K98 [{["id"] = "poppedOut", ["text"] = "Pop out", ["isChecked"]}]
      333 GETTABLEKS                       R40 R0 K66 ["isPoppedOut"]
      335 SETTABLEKS                       R40 R39 K91 ["isChecked"]
      337 SETLIST                          R38 R39 1 [1]
      339 SETTABLEKS                       R38 R37 K82 ["items"]
      341 SETLIST                          R35 R36 2 [1]
      343 SETTABLEKS                       R35 R34 K82 ["items"]
      345 GETUPVAL                         R35 0
      346 GETTABLEKS                       R35 R35 K69 ["Enums"]
      348 GETTABLEKS                       R35 R35 K99 ["InputSize"]
      350 GETTABLEKS                       R35 R35 K100 ["Small"]
      352 SETTABLEKS                       R35 R34 K83 ["size"]
      354 GETUPVAL                         R35 0
      355 GETTABLEKS                       R35 R35 K69 ["Enums"]
      357 GETTABLEKS                       R35 R35 K101 ["PopoverSide"]
      359 GETTABLEKS                       R35 R35 K102 ["Bottom"]
      361 SETTABLEKS                       R35 R34 K84 ["side"]
      363 GETUPVAL                         R35 0
      364 GETTABLEKS                       R35 R35 K69 ["Enums"]
      366 GETTABLEKS                       R35 R35 K103 ["PopoverAlign"]
      368 GETTABLEKS                       R35 R35 K104 ["End"]
      370 SETTABLEKS                       R35 R34 K85 ["align"]
      372 SETTABLEKS                       R12 R34 K63 ["onActivated"]
      374 SETTABLEKS                       R11 R34 K86 ["onPressedOutside"]
      376 MOVE                             R35 R23
      377 CALL                             R35 0 1
      378 SETTABLEKS                       R35 R34 K22 ["LayoutOrder"]
      380 DUPTABLE                         R35 K106 [{"Button"}]
      381 GETUPVAL                         R36 5
      382 GETUPVAL                         R37 0
      383 GETTABLEKS                       R37 R37 K107 ["IconButton"]
      385 DUPTABLE                         R38 K111 [{["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "AnnotationsNotesListSettings"}]
      386 GETUPVAL                         R39 0
      387 GETTABLEKS                       R39 R39 K69 ["Enums"]
      389 GETTABLEKS                       R39 R39 K112 ["IconName"]
      391 GETTABLEKS                       R39 R39 K113 ["ThreeDotsHorizontal"]
      393 SETTABLEKS                       R39 R38 K108 ["icon"]
      395 GETUPVAL                         R39 0
      396 GETTABLEKS                       R39 R39 K69 ["Enums"]
      398 GETTABLEKS                       R39 R39 K99 ["InputSize"]
      400 GETTABLEKS                       R39 R39 K100 ["Small"]
      402 SETTABLEKS                       R39 R38 K83 ["size"]
      404 GETUPVAL                         R39 0
      405 GETTABLEKS                       R39 R39 K69 ["Enums"]
      407 GETTABLEKS                       R39 R39 K114 ["ButtonVariant"]
      409 GETTABLEKS                       R39 R39 K115 ["Utility"]
      411 SETTABLEKS                       R39 R38 K109 ["variant"]
      413 SETTABLEKS                       R10 R38 K63 ["onActivated"]
      415 CALL                             R36 2 1
      416 SETTABLEKS                       R36 R35 K105 ["Button"]
      418 CALL                             R32 3 1
      419 SETTABLEKS                       R32 R31 K73 ["Settings"]
      421 GETUPVAL                         R32 5
      422 GETUPVAL                         R33 0
      423 GETTABLEKS                       R33 R33 K107 ["IconButton"]
      425 DUPTABLE                         R34 K117 [{["icon"], ["size"], ["variant"], ["onActivated"], ["LayoutOrder"], ["testId"] = "AnnotationsNotesListClose"}]
      426 GETUPVAL                         R35 0
      427 GETTABLEKS                       R35 R35 K69 ["Enums"]
      429 GETTABLEKS                       R35 R35 K112 ["IconName"]
      431 GETTABLEKS                       R35 R35 K118 ["X"]
      433 SETTABLEKS                       R35 R34 K108 ["icon"]
      435 GETUPVAL                         R35 0
      436 GETTABLEKS                       R35 R35 K69 ["Enums"]
      438 GETTABLEKS                       R35 R35 K99 ["InputSize"]
      440 GETTABLEKS                       R35 R35 K100 ["Small"]
      442 SETTABLEKS                       R35 R34 K83 ["size"]
      444 GETUPVAL                         R35 0
      445 GETTABLEKS                       R35 R35 K69 ["Enums"]
      447 GETTABLEKS                       R35 R35 K114 ["ButtonVariant"]
      449 GETTABLEKS                       R35 R35 K115 ["Utility"]
      451 SETTABLEKS                       R35 R34 K109 ["variant"]
      453 GETTABLEKS                       R35 R0 K119 ["onClosed"]
      455 SETTABLEKS                       R35 R34 K63 ["onActivated"]
      457 MOVE                             R35 R23
      458 CALL                             R35 0 1
      459 SETTABLEKS                       R35 R34 K22 ["LayoutOrder"]
      461 CALL                             R32 2 1
      462 SETTABLEKS                       R32 R31 K74 ["Close"]
      464 CALL                             R28 3 1
      465 SETTABLEKS                       R28 R27 K57 ["Header"]
      467 JUMPIFEQKNIL                     R8 ; [+14]
      469 GETUPVAL                         R28 5
      470 GETUPVAL                         R29 0
      471 GETTABLEKS                       R29 R29 K76 ["Text"]
      473 DUPTABLE                         R30 K122 [{["Text"], ["tag"] = "size-full-0 auto-y padding-x-small text-body-small text-wrap text-align-x-left content-system-alert", ["LayoutOrder"], ["testId"] = "AnnotationsNotesListError"}]
      474 SETTABLEKS                       R8 R30 K76 ["Text"]
      476 MOVE                             R31 R22
      477 CALL                             R31 0 1
      478 SETTABLEKS                       R31 R30 K22 ["LayoutOrder"]
      480 CALL                             R28 2 1
      481 JUMP                             ; [+1]
      482 LOADNIL                          R28
      483 SETTABLEKS                       R28 R27 K58 ["Error"]
      485 LENGTH                           R29 R17
      486 LOADN                            R30 0
      487 JUMPIFNOTLT                      R30 R29 ; [+53]
      489 GETUPVAL                         R28 5
      490 GETUPVAL                         R29 0
      491 GETTABLEKS                       R29 R29 K123 ["ScrollView"]
      493 DUPTABLE                         R30 K126 [{"Size", "layout", "scroll", "LayoutOrder"}]
      494 GETIMPORT                        R31 K127 [UDim2.new]
      496 LOADN                            R32 1
      497 LOADN                            R33 0
      498 LOADN                            R34 0
      499 MOVE                             R35 R21
      500 CALL                             R31 4 1
      501 SETTABLEKS                       R31 R30 K50 ["Size"]
      503 DUPTABLE                         R31 K130 [{"FillDirection", "SortOrder"}]
      504 GETIMPORT                        R32 K133 [Enum.FillDirection.Vertical]
      506 SETTABLEKS                       R32 R31 K128 ["FillDirection"]
      508 GETIMPORT                        R32 K134 [Enum.SortOrder.LayoutOrder]
      510 SETTABLEKS                       R32 R31 K129 ["SortOrder"]
      512 SETTABLEKS                       R31 R30 K124 ["layout"]
      514 DUPTABLE                         R31 K139 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection", "VerticalScrollBarInset"}]
      515 GETIMPORT                        R32 K142 [Enum.AutomaticSize.Y]
      517 SETTABLEKS                       R32 R31 K135 ["AutomaticCanvasSize"]
      519 GETIMPORT                        R32 K127 [UDim2.new]
      521 CALL                             R32 0 1
      522 SETTABLEKS                       R32 R31 K136 ["CanvasSize"]
      524 GETIMPORT                        R32 K143 [Enum.ScrollingDirection.Y]
      526 SETTABLEKS                       R32 R31 K137 ["ScrollingDirection"]
      528 GETIMPORT                        R32 K146 [Enum.ScrollBarInset.ScrollBar]
      530 SETTABLEKS                       R32 R31 K138 ["VerticalScrollBarInset"]
      532 SETTABLEKS                       R31 R30 K125 ["scroll"]
      534 MOVE                             R31 R22
      535 CALL                             R31 0 1
      536 SETTABLEKS                       R31 R30 K22 ["LayoutOrder"]
      538 MOVE                             R31 R18
      539 CALL                             R28 3 1
      540 JUMP                             ; [+25]
      541 GETUPVAL                         R28 5
      542 GETUPVAL                         R29 0
      543 GETTABLEKS                       R29 R29 K76 ["Text"]
      545 DUPTABLE                         R30 K149 [{["Text"], ["tag"] = "size-full-0 auto-y padding-small text-body-medium text-align-x-left content-muted", ["LayoutOrder"], ["testId"] = "AnnotationsNotesListEmpty"}]
      546 GETTABLEKS                       R32 R0 K11 ["showsOnlyResolved"]
      548 JUMPIFNOT                        R32 ; [+2]
      549 LOADK                            R31 K150 ["No resolved notes"]
      550 JUMP                             ; [+8]
      551 GETTABLEKS                       R33 R0 K7 ["notes"]
      553 LENGTH                           R32 R33
      554 JUMPIFNOTEQKN                    R32 K151 [0] ; [+3]
      556 LOADK                            R31 K152 ["No notes yet"]
      557 JUMP                             ; [+1]
      558 LOADK                            R31 K153 ["No open notes"]
      559 SETTABLEKS                       R31 R30 K76 ["Text"]
      561 MOVE                             R31 R22
      562 CALL                             R31 0 1
      563 SETTABLEKS                       R31 R30 K22 ["LayoutOrder"]
      565 CALL                             R28 2 1
      566 SETTABLEKS                       R28 R27 K59 ["Rows"]
      568 CALL                             R24 3 -1
      569 RETURN                           R24 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["UserInputService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Annotations"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Parent"]
       23 GETTABLEKS                       R4 R4 K12 ["Foundation"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K11 ["Parent"]
       30 GETTABLEKS                       R5 R5 K13 ["React"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K10 [require]
       35 GETTABLEKS                       R6 R2 K11 ["Parent"]
       37 GETTABLEKS                       R6 R6 K14 ["ReactUtils"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K10 [require]
       42 GETTABLEKS                       R7 R2 K15 ["Adapters"]
       44 GETTABLEKS                       R7 R7 K16 ["Persistence"]
       46 GETTABLEKS                       R7 R7 K17 ["Types"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K10 [require]
       51 GETTABLEKS                       R8 R2 K18 ["Notes"]
       53 GETTABLEKS                       R8 R8 K19 ["UI"]
       55 GETTABLEKS                       R8 R8 K20 ["ResolveButton"]
       57 CALL                             R7 1 1
       58 GETTABLEKS                       R8 R4 K21 ["createElement"]
       60 DUPCLOSURE                       R9 K22 [PROTO_1]
       61 CAPTURE                          VAL R0
       62 DUPCLOSURE                       R10 K23 [PROTO_2]
       63 DUPCLOSURE                       R11 K24 [PROTO_5]
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R5
       66 CAPTURE                          VAL R8
       67 CAPTURE                          VAL R3
       68 CAPTURE                          VAL R9
       69 CAPTURE                          VAL R7
       70 DUPCLOSURE                       R12 K25 [PROTO_18]
       71 CAPTURE                          VAL R3
       72 CAPTURE                          VAL R4
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R10
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R11
       78 RETURN                           R12 1
