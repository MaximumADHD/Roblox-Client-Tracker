PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTEQ                      R0 R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 0
        6 JUMPIFNOT                        R0 ; [+6]
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K0 ["current"]
       10 GETUPVAL                         R1 0
       11 GETUPVAL                         R2 3
       12 SETTABLE                         R2 R0 R1
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K0 ["current"]
       16 GETUPVAL                         R2 1
       17 GETTABLE                         R0 R1 R2
       18 JUMPIF                           R0 ; [+2]
       19 NEWTABLE                         R0 0 0
       21 GETUPVAL                         R1 4
       22 MOVE                             R2 R0
       23 CALL                             R1 1 0
       24 GETUPVAL                         R1 5
       25 GETUPVAL                         R2 1
       26 CALL                             R1 1 0
       27 GETUPVAL                         R1 6
       28 LOADN                            R2 1
       29 SETTABLEKS                       R2 R1 K0 ["current"]
       31 GETUPVAL                         R1 7
       32 LOADNIL                          R2
       33 CALL                             R1 1 0
       34 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R3 1
        2 LENGTH                           R2 R3
        3 ADDK                             R1 R2 K0 [1]
        4 SETTABLEKS                       R1 R0 K1 ["current"]
        6 GETUPVAL                         R0 2
        7 LOADNIL                          R1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 LENGTH                           R2 R0
        1 GETTABLE                         R1 R0 R2
        2 GETUPVAL                         R2 0
        3 JUMPIFNOTEQ                      R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K2 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETUPVAL                         R4 0
       11 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       13 MOVE                             R3 R1
       14 GETIMPORT                        R2 K4 [table.insert]
       16 CALL                             R2 2 0
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K5 ["FIntMCPAssistantMaxPromptHistory"]
       20 LENGTH                           R3 R1
       21 JUMPIFNOTLT                      R2 R3 ; [+13]
       23 GETUPVAL                         R3 2
       24 GETTABLEKS                       R3 R3 K6 ["List"]
       26 GETTABLEKS                       R3 R3 K7 ["getRange"]
       28 MOVE                             R4 R1
       29 LENGTH                           R7 R1
       30 SUB                              R6 R7 R2
       31 ADDK                             R5 R6 K8 [1]
       32 LENGTH                           R6 R1
       33 CALL                             R3 3 1
       34 MOVE                             R1 R3
       35 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["textBoxRef"]
        3 GETTABLEKS                       R1 R1 K1 ["current"]
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETTABLEKS                       R3 R1 K2 ["Text"]
        9 LENGTH                           R2 R3
       10 LOADN                            R3 0
       11 JUMPIFNOTLT                      R3 R2 ; [+2]
       13 RETURN                           R0 0
       14 NAMECALL                         R2 R1 K3 ["IsFocused"]
       16 CALL                             R2 1 1
       17 JUMPIF                           R2 ; [+1]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R2 R0 K4 ["UserInputType"]
       21 GETIMPORT                        R3 K7 [Enum.UserInputType.Keyboard]
       23 JUMPIFEQ                         R2 R3 ; [+2]
       25 RETURN                           R0 0
       26 GETUPVAL                         R2 1
       27 GETTABLEKS                       R2 R2 K1 ["current"]
       29 GETTABLEKS                       R3 R0 K8 ["KeyCode"]
       31 GETIMPORT                        R4 K10 [Enum.KeyCode.Tab]
       33 JUMPIFNOTEQ                      R3 R4 ; [+34]
       35 LOADN                            R3 1
       36 JUMPIFNOTLE                      R3 R2 ; [+30]
       38 GETUPVAL                         R4 2
       39 LENGTH                           R3 R4
       40 JUMPIFNOTLE                      R2 R3 ; [+26]
       42 GETUPVAL                         R3 1
       43 GETUPVAL                         R6 2
       44 LENGTH                           R5 R6
       45 ADDK                             R4 R5 K11 [1]
       46 SETTABLEKS                       R4 R3 K1 ["current"]
       48 GETUPVAL                         R3 3
       49 LOADNIL                          R4
       50 CALL                             R3 1 0
       51 GETUPVAL                         R3 0
       52 GETTABLEKS                       R3 R3 K12 ["setInputText"]
       54 GETUPVAL                         R5 2
       55 GETTABLE                         R4 R5 R2
       56 CALL                             R3 1 0
       57 LOADB                            R5 0
       58 NAMECALL                         R3 R1 K13 ["ReleaseFocus"]
       60 CALL                             R3 2 0
       61 GETIMPORT                        R3 K16 [task.wait]
       63 CALL                             R3 0 0
       64 NAMECALL                         R3 R1 K17 ["CaptureFocus"]
       66 CALL                             R3 1 0
       67 RETURN                           R0 0
       68 GETTABLEKS                       R3 R0 K8 ["KeyCode"]
       70 GETIMPORT                        R4 K19 [Enum.KeyCode.Up]
       72 JUMPIFNOTEQ                      R3 R4 ; [+3]
       74 SUBK                             R2 R2 K11 [1]
       75 JUMP                             ; [+9]
       76 GETTABLEKS                       R3 R0 K8 ["KeyCode"]
       78 GETIMPORT                        R4 K21 [Enum.KeyCode.Down]
       80 JUMPIFNOTEQ                      R3 R4 ; [+3]
       82 ADDK                             R2 R2 K11 [1]
       83 JUMP                             ; [+1]
       84 RETURN                           R0 0
       85 LOADN                            R5 1
       86 GETUPVAL                         R8 2
       87 LENGTH                           R7 R8
       88 ADDK                             R6 R7 K11 [1]
       89 FASTCALL3                        MATH_CLAMP R2 R5 R6
       91 MOVE                             R4 R2
       92 GETIMPORT                        R3 K24 [math.clamp]
       94 CALL                             R3 3 1
       95 MOVE                             R2 R3
       96 GETUPVAL                         R3 1
       97 SETTABLEKS                       R2 R3 K1 ["current"]
       99 GETUPVAL                         R3 3
      100 GETUPVAL                         R5 2
      101 GETTABLE                         R4 R5 R2
      102 CALL                             R3 1 0
      103 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["useRef"]
        9 LOADN                            R4 1
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["useState"]
       14 LOADNIL                          R5
       15 CALL                             R4 1 2
       16 GETUPVAL                         R6 0
       17 GETTABLEKS                       R6 R6 K2 ["useContext"]
       19 GETUPVAL                         R7 1
       20 GETTABLEKS                       R7 R7 K3 ["Context"]
       22 CALL                             R6 1 1
       23 GETTABLEKS                       R7 R6 K4 ["threadId"]
       25 GETUPVAL                         R8 0
       26 GETTABLEKS                       R8 R8 K1 ["useRef"]
       28 NEWTABLE                         R9 0 0
       30 CALL                             R8 1 1
       31 GETUPVAL                         R9 0
       32 GETTABLEKS                       R9 R9 K0 ["useState"]
       34 MOVE                             R10 R7
       35 CALL                             R9 1 2
       36 GETUPVAL                         R11 0
       37 GETTABLEKS                       R11 R11 K5 ["useEffect"]
       39 NEWCLOSURE                       R12 P0
       40 CAPTURE                          VAL R9
       41 CAPTURE                          VAL R7
       42 CAPTURE                          VAL R8
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R2
       45 CAPTURE                          VAL R10
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R5
       48 NEWTABLE                         R13 0 3
       50 MOVE                             R14 R1
       51 MOVE                             R15 R9
       52 MOVE                             R16 R7
       53 SETLIST                          R13 R14 3 [1]
       55 CALL                             R11 2 0
       56 GETUPVAL                         R11 0
       57 GETTABLEKS                       R11 R11 K5 ["useEffect"]
       59 NEWCLOSURE                       R12 P1
       60 CAPTURE                          VAL R3
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R5
       63 NEWTABLE                         R13 0 1
       65 MOVE                             R14 R1
       66 SETLIST                          R13 R14 1 [1]
       68 CALL                             R11 2 0
       69 GETUPVAL                         R11 0
       70 GETTABLEKS                       R11 R11 K6 ["useCallback"]
       72 NEWCLOSURE                       R12 P2
       73 CAPTURE                          VAL R2
       74 CAPTURE                          UPVAL U2
       75 CAPTURE                          UPVAL U3
       76 NEWTABLE                         R13 0 0
       78 CALL                             R11 2 1
       79 GETUPVAL                         R12 0
       80 GETTABLEKS                       R12 R12 K2 ["useContext"]
       82 GETUPVAL                         R13 4
       83 GETTABLEKS                       R13 R13 K3 ["Context"]
       85 CALL                             R12 1 1
       86 GETUPVAL                         R13 5
       87 GETTABLEKS                       R14 R12 K7 ["inputBeganSignal"]
       89 NEWCLOSURE                       R15 P3
       90 CAPTURE                          VAL R0
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R5
       94 NEWTABLE                         R16 0 3
       96 MOVE                             R17 R1
       97 MOVE                             R18 R5
       98 GETTABLEKS                       R19 R0 K8 ["setInputText"]
      100 SETLIST                          R16 R17 3 [1]
      102 CALL                             R13 3 0
      103 MOVE                             R13 R11
      104 MOVE                             R14 R4
      105 RETURN                           R13 2

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteCanvasSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["Y"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R2 R0 K1 ["AbsoluteCanvasSize"]
        7 GETTABLEKS                       R2 R2 K2 ["X"]
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K0 ["current"]
       13 JUMPIFNOT                        R1 ; [+6]
       14 GETUPVAL                         R2 3
       15 GETTABLEKS                       R3 R1 K3 ["AbsoluteSize"]
       17 GETTABLEKS                       R3 R3 K4 ["Y"]
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onChanged"]
        3 GETTABLEKS                       R2 R0 K1 ["Text"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_10:
        0 JUMPIF                           R1 ; [+1]
        1 RETURN                           R0 0
        2 GETIMPORT                        R5 K3 [Enum.ModifierKey.Shift]
        4 NAMECALL                         R3 R2 K4 ["IsModifierKeyDown"]
        6 CALL                             R3 2 1
        7 JUMPIFNOT                        R3 ; [+42]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K5 ["current"]
       11 JUMPIF                           R4 ; [+1]
       12 RETURN                           R0 0
       13 LOADN                            R5 0
       14 JUMPIFNOTLT                      R5 R4 ; [+7]
       16 GETTABLEKS                       R7 R0 K7 ["Text"]
       18 LENGTH                           R6 R7
       19 ADDK                             R5 R6 K6 [1]
       20 JUMPIFLE                         R4 R5 ; [+2]
       22 RETURN                           R0 0
       23 GETTABLEKS                       R6 R0 K7 ["Text"]
       25 LOADN                            R8 1
       26 SUBK                             R9 R4 K6 [1]
       27 NAMECALL                         R6 R6 K8 ["sub"]
       29 CALL                             R6 3 1
       30 LOADK                            R7 K9 ["\n"]
       31 GETTABLEKS                       R8 R0 K7 ["Text"]
       33 MOVE                             R10 R4
       34 NAMECALL                         R8 R8 K8 ["sub"]
       36 CALL                             R8 2 1
       37 CONCAT                           R5 R6 R8
       38 SETTABLEKS                       R5 R0 K7 ["Text"]
       40 GETIMPORT                        R5 K12 [task.wait]
       42 CALL                             R5 0 0
       43 NAMECALL                         R5 R0 K13 ["CaptureFocus"]
       45 CALL                             R5 1 0
       46 ADDK                             R5 R4 K6 [1]
       47 SETTABLEKS                       R5 R0 K14 ["CursorPosition"]
       49 RETURN                           R0 0
       50 GETUPVAL                         R4 1
       51 GETTABLEKS                       R4 R4 K15 ["onReturnPressed"]
       53 CALL                             R4 0 0
       54 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["CursorPosition"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["onCursorPositionChanged"]
        5 JUMPIFNOT                        R2 ; [+5]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["onCursorPositionChanged"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 JUMPIFNOTEQKN                    R1 K2 [-1] ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K3 ["current"]
       17 JUMPIF                           R2 ; [+1]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R5 R0 K5 ["TextSize"]
       21 GETTABLEKS                       R6 R0 K6 ["LineHeight"]
       23 MUL                              R4 R5 R6
       24 DIVK                             R3 R4 K4 [2]
       25 GETTABLEKS                       R5 R0 K7 ["AbsoluteSize"]
       27 GETTABLEKS                       R5 R5 K8 ["X"]
       29 DIV                              R4 R5 R3
       30 GETIMPORT                        R5 K11 [string.find]
       32 GETTABLEKS                       R6 R0 K12 ["Text"]
       34 LOADK                            R7 K13 ["\n"]
       35 SUBK                             R8 R1 K14 [1]
       36 CALL                             R5 3 1
       37 GETIMPORT                        R6 K11 [string.find]
       39 GETTABLEKS                       R7 R0 K12 ["Text"]
       41 LOADK                            R8 K15 [" "]
       42 MOVE                             R9 R1
       43 CALL                             R6 3 1
       44 JUMPIFNOT                        R5 ; [+9]
       45 JUMPIFNOT                        R6 ; [+8]
       46 FASTCALL2                        MATH_MIN R5 R6 ; [+5]
       48 MOVE                             R8 R5
       49 MOVE                             R9 R6
       50 GETIMPORT                        R7 K18 [math.min]
       52 CALL                             R7 2 1
       53 MOVE                             R6 R7
       54 ADD                              R8 R1 R4
       55 MOVE                             R9 R6
       56 JUMPIF                           R9 ; [+3]
       57 GETTABLEKS                       R10 R0 K12 ["Text"]
       59 LENGTH                           R9 R10
       60 FASTCALL2                        MATH_MIN R8 R9 ; [+3]
       62 GETIMPORT                        R7 K18 [math.min]
       64 CALL                             R7 2 1
       65 GETTABLEKS                       R8 R0 K12 ["Text"]
       67 LOADN                            R10 1
       68 MOVE                             R11 R7
       69 NAMECALL                         R8 R8 K19 ["sub"]
       71 CALL                             R8 3 1
       72 GETUPVAL                         R9 2
       73 SETTABLEKS                       R1 R9 K3 ["current"]
       75 GETUPVAL                         R9 3
       76 SETTABLEKS                       R8 R9 K3 ["current"]
       78 SETTABLEKS                       R8 R2 K12 ["Text"]
       80 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R2 K3 [task.wait]
        7 CALL                             R2 0 0
        8 GETTABLEKS                       R2 R1 K4 ["CursorPosition"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K0 ["current"]
       13 JUMPIFEQ                         R2 R3 ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R2 R0 K5 ["Text"]
       18 GETUPVAL                         R3 2
       19 GETTABLEKS                       R3 R3 K0 ["current"]
       21 JUMPIFEQ                         R2 R3 ; [+2]
       23 RETURN                           R0 0
       24 GETUPVAL                         R2 3
       25 GETTABLEKS                       R2 R2 K6 ["onCaretEdgeChanged"]
       27 JUMPIFNOT                        R2 ; [+30]
       28 GETTABLEKS                       R3 R1 K7 ["TextSize"]
       30 GETTABLEKS                       R4 R1 K8 ["LineHeight"]
       32 MUL                              R2 R3 R4
       33 GETTABLEKS                       R3 R0 K9 ["TextBounds"]
       35 GETTABLEKS                       R3 R3 K10 ["Y"]
       37 GETTABLEKS                       R4 R1 K9 ["TextBounds"]
       39 GETTABLEKS                       R4 R4 K10 ["Y"]
       41 MULK                             R6 R2 K11 [1.5]
       42 JUMPIFLE                         R3 R6 ; [+2]
       44 LOADB                            R5 0 +1
       45 LOADB                            R5 1
       46 MULK                             R8 R2 K12 [0.5]
       47 SUB                              R7 R4 R8
       48 JUMPIFLE                         R7 R3 ; [+2]
       50 LOADB                            R6 0 +1
       51 LOADB                            R6 1
       52 GETUPVAL                         R7 3
       53 GETTABLEKS                       R7 R7 K6 ["onCaretEdgeChanged"]
       55 MOVE                             R8 R5
       56 MOVE                             R9 R6
       57 CALL                             R7 2 0
       58 GETUPVAL                         R2 4
       59 GETTABLEKS                       R2 R2 K0 ["current"]
       61 JUMPIF                           R2 ; [+1]
       62 RETURN                           R0 0
       63 GETTABLEKS                       R3 R2 K13 ["AbsoluteSize"]
       65 GETTABLEKS                       R3 R3 K10 ["Y"]
       67 GETTABLEKS                       R4 R2 K14 ["AbsolutePosition"]
       69 GETTABLEKS                       R4 R4 K10 ["Y"]
       71 ADD                              R5 R4 R3
       72 GETTABLEKS                       R7 R1 K14 ["AbsolutePosition"]
       74 GETTABLEKS                       R7 R7 K10 ["Y"]
       76 GETTABLEKS                       R8 R0 K9 ["TextBounds"]
       78 GETTABLEKS                       R8 R8 K10 ["Y"]
       80 ADD                              R6 R7 R8
       81 GETTABLEKS                       R9 R1 K7 ["TextSize"]
       83 GETTABLEKS                       R10 R1 K8 ["LineHeight"]
       85 MUL                              R8 R9 R10
       86 SUB                              R7 R6 R8
       87 LOADNIL                          R8
       88 JUMPIFNOTLT                      R7 R4 ; [+3]
       90 SUB                              R8 R4 R7
       91 JUMP                             ; [+5]
       92 JUMPIFNOTLT                      R5 R6 ; [+3]
       94 SUB                              R8 R5 R6
       95 JUMP                             ; [+1]
       96 RETURN                           R0 0
       97 GETTABLEKS                       R9 R2 K15 ["CanvasPosition"]
       99 GETIMPORT                        R10 K18 [Vector2.new]
      101 LOADN                            R11 0
      102 MOVE                             R12 R8
      103 CALL                             R10 2 1
      104 SUB                              R9 R9 R10
      105 SETTABLEKS                       R9 R2 K15 ["CanvasPosition"]
      107 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["TextBox"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["Dictionary"]
        5 GETTABLEKS                       R4 R4 K2 ["join"]
        7 DUPTABLE                         R5 K19 [{["PlaceholderText"], ["TextWrapped"], ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"], ["ClearTextOnFocus"] = False, ["FontFace"], ["TextSize"], ["LineHeight"], ["TextColor3"], ["PlaceholderColor3"], ["TextEditable"], ["Interactable"], ["BackgroundTransparency"] = 1}]
        8 GETUPVAL                         R6 2
        9 GETTABLEKS                       R6 R6 K20 ["placeholder"]
       11 SETTABLEKS                       R6 R5 K3 ["PlaceholderText"]
       13 GETUPVAL                         R6 3
       14 SETTABLEKS                       R6 R5 K4 ["TextWrapped"]
       16 GETUPVAL                         R7 3
       17 JUMPIFNOT                        R7 ; [+3]
       18 GETIMPORT                        R6 K23 [Enum.TextTruncate.None]
       20 JUMP                             ; [+2]
       21 GETIMPORT                        R6 K25 [Enum.TextTruncate.AtEnd]
       23 SETTABLEKS                       R6 R5 K5 ["TextTruncate"]
       25 GETIMPORT                        R6 K27 [Enum.TextXAlignment.Left]
       27 SETTABLEKS                       R6 R5 K6 ["TextXAlignment"]
       29 GETIMPORT                        R6 K29 [Enum.TextYAlignment.Center]
       31 SETTABLEKS                       R6 R5 K7 ["TextYAlignment"]
       33 GETUPVAL                         R6 4
       34 GETUPVAL                         R7 5
       35 GETTABLEKS                       R7 R7 K30 ["Font"]
       37 CALL                             R6 1 1
       38 SETTABLEKS                       R6 R5 K10 ["FontFace"]
       40 GETUPVAL                         R6 5
       41 GETTABLEKS                       R6 R6 K31 ["FontSize"]
       43 SETTABLEKS                       R6 R5 K11 ["TextSize"]
       45 GETUPVAL                         R6 5
       46 GETTABLEKS                       R6 R6 K12 ["LineHeight"]
       48 SETTABLEKS                       R6 R5 K12 ["LineHeight"]
       50 GETUPVAL                         R6 6
       51 GETTABLEKS                       R6 R6 K32 ["Color3"]
       53 SETTABLEKS                       R6 R5 K13 ["TextColor3"]
       55 GETUPVAL                         R6 7
       56 GETTABLEKS                       R6 R6 K32 ["Color3"]
       58 SETTABLEKS                       R6 R5 K14 ["PlaceholderColor3"]
       60 GETUPVAL                         R7 2
       61 GETTABLEKS                       R7 R7 K33 ["isDisabled"]
       63 NOT                              R6 R7
       64 SETTABLEKS                       R6 R5 K15 ["TextEditable"]
       66 GETUPVAL                         R7 2
       67 GETTABLEKS                       R7 R7 K33 ["isDisabled"]
       69 NOT                              R6 R7
       70 SETTABLEKS                       R6 R5 K16 ["Interactable"]
       72 MOVE                             R6 R0
       73 JUMPIF                           R6 ; [+2]
       74 NEWTABLE                         R6 0 0
       76 CALL                             R4 2 1
       77 MOVE                             R5 R1
       78 CALL                             R2 3 -1
       79 RETURN                           R2 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R1 K2 ["Typography"]
        8 GETTABLEKS                       R2 R2 K3 ["BodySmall"]
       10 GETTABLEKS                       R3 R1 K4 ["Color"]
       12 GETTABLEKS                       R3 R3 K5 ["Content"]
       14 GETTABLEKS                       R3 R3 K6 ["Muted"]
       16 GETTABLEKS                       R4 R1 K4 ["Color"]
       18 GETTABLEKS                       R4 R4 K5 ["Content"]
       20 GETTABLEKS                       R4 R4 K7 ["Emphasis"]
       22 GETTABLEKS                       R5 R1 K4 ["Color"]
       24 GETTABLEKS                       R5 R5 K8 ["Common"]
       26 GETTABLEKS                       R5 R5 K9 ["Shimmer"]
       28 GETTABLEKS                       R6 R1 K10 ["Size"]
       30 GETTABLEKS                       R6 R6 K11 ["Size_300"]
       32 GETTABLEKS                       R7 R1 K12 ["Padding"]
       34 GETTABLEKS                       R7 R7 K13 ["XXSmall"]
       36 GETUPVAL                         R8 1
       37 GETTABLEKS                       R8 R8 K14 ["useRef"]
       39 LOADNIL                          R9
       40 CALL                             R8 1 1
       41 GETTABLEKS                       R9 R0 K15 ["textBoxRef"]
       43 GETUPVAL                         R10 1
       44 GETTABLEKS                       R10 R10 K16 ["useState"]
       46 LOADN                            R11 0
       47 CALL                             R10 1 2
       48 GETUPVAL                         R12 1
       49 GETTABLEKS                       R12 R12 K16 ["useState"]
       51 LOADN                            R13 0
       52 CALL                             R12 1 2
       53 GETTABLEKS                       R16 R0 K17 ["text"]
       55 LENGTH                           R15 R16
       56 LOADN                            R16 0
       57 JUMPIFLT                         R16 R15 ; [+2]
       59 LOADB                            R14 0 +1
       60 LOADB                            R14 1
       61 GETUPVAL                         R15 1
       62 GETTABLEKS                       R15 R15 K18 ["useCallback"]
       64 NEWCLOSURE                       R16 P0
       65 CAPTURE                          VAL R13
       66 NEWTABLE                         R17 0 1
       68 MOVE                             R18 R13
       69 SETLIST                          R17 R18 1 [1]
       71 CALL                             R15 2 1
       72 GETUPVAL                         R16 1
       73 GETTABLEKS                       R16 R16 K18 ["useCallback"]
       75 NEWCLOSURE                       R17 P1
       76 CAPTURE                          VAL R11
       77 NEWTABLE                         R18 0 1
       79 MOVE                             R19 R11
       80 SETLIST                          R18 R19 1 [1]
       82 CALL                             R16 2 1
       83 GETUPVAL                         R17 1
       84 GETTABLEKS                       R17 R17 K19 ["useEffect"]
       86 NEWCLOSURE                       R18 P2
       87 CAPTURE                          VAL R8
       88 CAPTURE                          VAL R13
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R11
       91 NEWTABLE                         R19 0 0
       93 CALL                             R17 2 0
       94 GETUPVAL                         R17 1
       95 GETTABLEKS                       R17 R17 K18 ["useCallback"]
       97 NEWCLOSURE                       R18 P3
       98 CAPTURE                          VAL R0
       99 NEWTABLE                         R19 0 1
      101 GETTABLEKS                       R20 R0 K20 ["onChanged"]
      103 SETLIST                          R19 R20 1 [1]
      105 CALL                             R17 2 1
      106 GETUPVAL                         R18 1
      107 GETTABLEKS                       R18 R18 K14 ["useRef"]
      109 LOADNIL                          R19
      110 CALL                             R18 1 1
      111 GETUPVAL                         R19 1
      112 GETTABLEKS                       R19 R19 K14 ["useRef"]
      114 LOADNIL                          R20
      115 CALL                             R19 1 1
      116 GETUPVAL                         R20 1
      117 GETTABLEKS                       R20 R20 K14 ["useRef"]
      119 LOADNIL                          R21
      120 CALL                             R20 1 1
      121 GETUPVAL                         R21 1
      122 GETTABLEKS                       R21 R21 K18 ["useCallback"]
      124 NEWCLOSURE                       R22 P4
      125 CAPTURE                          VAL R19
      126 CAPTURE                          VAL R0
      127 NEWTABLE                         R23 0 1
      129 GETTABLEKS                       R24 R0 K21 ["onReturnPressed"]
      131 SETLIST                          R23 R24 1 [1]
      133 CALL                             R21 2 1
      134 GETUPVAL                         R22 1
      135 GETTABLEKS                       R22 R22 K18 ["useCallback"]
      137 NEWCLOSURE                       R23 P5
      138 CAPTURE                          VAL R0
      139 CAPTURE                          VAL R18
      140 CAPTURE                          VAL R19
      141 CAPTURE                          VAL R20
      142 NEWTABLE                         R24 0 2
      144 GETTABLEKS                       R25 R18 K22 ["current"]
      146 GETTABLEKS                       R26 R0 K23 ["onCursorPositionChanged"]
      148 SETLIST                          R24 R25 2 [1]
      150 CALL                             R22 2 1
      151 GETUPVAL                         R23 1
      152 GETTABLEKS                       R23 R23 K18 ["useCallback"]
      154 NEWCLOSURE                       R24 P6
      155 CAPTURE                          VAL R9
      156 CAPTURE                          VAL R19
      157 CAPTURE                          VAL R20
      158 CAPTURE                          VAL R0
      159 CAPTURE                          VAL R8
      160 NEWTABLE                         R25 0 1
      162 GETTABLEKS                       R26 R0 K24 ["onCaretEdgeChanged"]
      164 SETLIST                          R25 R26 1 [1]
      166 CALL                             R23 2 1
      167 NEWCLOSURE                       R24 P7
      168 CAPTURE                          UPVAL U2
      169 CAPTURE                          UPVAL U3
      170 CAPTURE                          VAL R0
      171 CAPTURE                          VAL R14
      172 CAPTURE                          UPVAL U4
      173 CAPTURE                          VAL R2
      174 CAPTURE                          VAL R4
      175 CAPTURE                          VAL R3
      176 GETUPVAL                         R25 5
      177 GETTABLEKS                       R25 R25 K25 ["get"]
      179 CALL                             R25 0 1
      180 GETTABLEKS                       R26 R25 K26 ["isRobloxScriptSecurity"]
      182 CALL                             R26 0 1
      183 GETUPVAL                         R27 2
      184 LOADK                            R28 K27 ["ScrollingFrame"]
      185 NEWTABLE                         R29 16 0
      187 GETIMPORT                        R30 K30 [UDim2.new]
      189 LOADN                            R31 1
      190 LOADN                            R32 0
      191 LOADN                            R33 0
      192 FASTCALL2K                       MATH_MIN R10 K31 ; [+5]
      194 MOVE                             R35 R10
      195 LOADK                            R36 K31 [140]
      196 GETIMPORT                        R34 K34 [math.min]
      198 CALL                             R34 2 1
      199 CALL                             R30 4 1
      200 SETTABLEKS                       R30 R29 K10 ["Size"]
      202 GETIMPORT                        R30 K38 [Enum.AutomaticSize.Y]
      204 SETTABLEKS                       R30 R29 K39 ["AutomaticCanvasSize"]
      206 GETIMPORT                        R30 K30 [UDim2.new]
      208 LOADN                            R31 0
      209 LOADN                            R32 0
      210 LOADN                            R33 0
      211 LOADN                            R34 0
      212 CALL                             R30 4 1
      213 SETTABLEKS                       R30 R29 K40 ["CanvasSize"]
      215 GETIMPORT                        R30 K42 [Enum.ScrollingDirection.Y]
      217 SETTABLEKS                       R30 R29 K41 ["ScrollingDirection"]
      219 GETTABLEKS                       R30 R5 K43 ["Color3"]
      221 SETTABLEKS                       R30 R29 K44 ["ScrollBarImageColor3"]
      223 LOADN                            R31 140
      224 JUMPIFNOTLT                      R31 R10 ; [+4]
      226 GETTABLEKS                       R30 R5 K45 ["Transparency"]
      228 JUMP                             ; [+1]
      229 LOADN                            R30 1
      230 SETTABLEKS                       R30 R29 K46 ["ScrollBarImageTransparency"]
      232 SETTABLEKS                       R6 R29 K47 ["ScrollBarThickness"]
      234 LOADN                            R31 140
      235 JUMPIFLT                         R31 R10 ; [+2]
      237 LOADB                            R30 0 +1
      238 LOADB                            R30 1
      239 SETTABLEKS                       R30 R29 K48 ["ScrollingEnabled"]
      241 GETIMPORT                        R30 K51 [Enum.ScrollBarInset.Always]
      243 SETTABLEKS                       R30 R29 K52 ["VerticalScrollBarInset"]
      245 LOADN                            R30 1
      246 SETTABLEKS                       R30 R29 K53 ["BackgroundTransparency"]
      248 LOADN                            R30 0
      249 SETTABLEKS                       R30 R29 K54 ["BorderSizePixel"]
      251 GETUPVAL                         R30 1
      252 GETTABLEKS                       R30 R30 K55 ["Change"]
      254 GETTABLEKS                       R30 R30 K56 ["AbsoluteCanvasSize"]
      256 SETTABLE                         R15 R29 R30
      257 SETTABLEKS                       R8 R29 K57 ["ref"]
      259 DUPTABLE                         R30 K62 [{"TextBox", "UIFlexItem", "UIListLayout", "UIPadding"}]
      260 MOVE                             R31 R24
      261 NEWTABLE                         R32 16 0
      263 GETTABLEKS                       R33 R0 K17 ["text"]
      265 SETTABLEKS                       R33 R32 K63 ["Text"]
      267 GETIMPORT                        R33 K65 [UDim2.fromOffset]
      269 LOADN                            R36 2
      270 MUL                              R35 R36 R7
      271 SUB                              R34 R12 R35
      272 LOADN                            R35 28
      273 CALL                             R33 2 1
      274 SETTABLEKS                       R33 R32 K10 ["Size"]
      276 GETIMPORT                        R33 K38 [Enum.AutomaticSize.Y]
      278 SETTABLEKS                       R33 R32 K36 ["AutomaticSize"]
      280 JUMPIFNOT                        R26 ; [+2]
      281 LOADB                            R33 1
      282 JUMP                             ; [+1]
      283 LOADNIL                          R33
      284 SETTABLEKS                       R33 R32 K66 ["ShouldEmitUpAndDownArrowEvents"]
      286 JUMPIFNOT                        R26 ; [+2]
      287 LOADB                            R33 1
      288 JUMP                             ; [+1]
      289 LOADNIL                          R33
      290 SETTABLEKS                       R33 R32 K67 ["ShouldEmitTabEvents"]
      292 GETUPVAL                         R33 1
      293 GETTABLEKS                       R33 R33 K55 ["Change"]
      295 GETTABLEKS                       R33 R33 K63 ["Text"]
      297 SETTABLE                         R17 R32 R33
      298 GETUPVAL                         R33 1
      299 GETTABLEKS                       R33 R33 K68 ["Event"]
      301 GETTABLEKS                       R33 R33 K69 ["FocusLost"]
      303 SETTABLE                         R21 R32 R33
      304 GETUPVAL                         R33 1
      305 GETTABLEKS                       R33 R33 K55 ["Change"]
      307 GETTABLEKS                       R33 R33 K70 ["AbsoluteSize"]
      309 SETTABLE                         R16 R32 R33
      310 GETUPVAL                         R33 1
      311 GETTABLEKS                       R33 R33 K55 ["Change"]
      313 GETTABLEKS                       R33 R33 K71 ["CursorPosition"]
      315 SETTABLE                         R22 R32 R33
      316 SETTABLEKS                       R9 R32 K57 ["ref"]
      318 DUPTABLE                         R33 K73 [{"TextBoundChecker", "UIListLayout"}]
      319 MOVE                             R34 R24
      320 NEWTABLE                         R35 8 0
      322 GETIMPORT                        R36 K75 [UDim2.fromScale]
      324 LOADN                            R37 1
      325 LOADN                            R38 0
      326 CALL                             R36 2 1
      327 SETTABLEKS                       R36 R35 K10 ["Size"]
      329 LOADN                            R36 1
      330 SETTABLEKS                       R36 R35 K76 ["TextTransparency"]
      332 GETIMPORT                        R36 K79 [Enum.TextYAlignment.Top]
      334 SETTABLEKS                       R36 R35 K77 ["TextYAlignment"]
      336 LOADB                            R36 0
      337 SETTABLEKS                       R36 R35 K80 ["Interactable"]
      339 LOADB                            R36 0
      340 SETTABLEKS                       R36 R35 K81 ["TextEditable"]
      342 LOADB                            R36 0
      343 SETTABLEKS                       R36 R35 K82 ["Selectable"]
      345 GETUPVAL                         R36 1
      346 GETTABLEKS                       R36 R36 K55 ["Change"]
      348 GETTABLEKS                       R36 R36 K83 ["TextBounds"]
      350 SETTABLE                         R23 R35 R36
      351 SETTABLEKS                       R18 R35 K57 ["ref"]
      353 CALL                             R34 1 1
      354 SETTABLEKS                       R34 R33 K72 ["TextBoundChecker"]
      356 GETUPVAL                         R34 2
      357 LOADK                            R35 K60 ["UIListLayout"]
      358 DUPTABLE                         R36 K85 [{"VerticalFlex"}]
      359 GETIMPORT                        R37 K88 [Enum.UIFlexAlignment.Fill]
      361 SETTABLEKS                       R37 R36 K84 ["VerticalFlex"]
      363 CALL                             R34 2 1
      364 SETTABLEKS                       R34 R33 K60 ["UIListLayout"]
      366 CALL                             R31 2 1
      367 SETTABLEKS                       R31 R30 K58 ["TextBox"]
      369 GETUPVAL                         R31 2
      370 LOADK                            R32 K59 ["UIFlexItem"]
      371 DUPTABLE                         R33 K91 [{"FlexMode", "ItemLineAlignment"}]
      372 GETIMPORT                        R34 K93 [Enum.UIFlexMode.Fill]
      374 SETTABLEKS                       R34 R33 K89 ["FlexMode"]
      376 GETIMPORT                        R34 K95 [Enum.ItemLineAlignment.Center]
      378 SETTABLEKS                       R34 R33 K90 ["ItemLineAlignment"]
      380 CALL                             R31 2 1
      381 SETTABLEKS                       R31 R30 K59 ["UIFlexItem"]
      383 GETUPVAL                         R31 2
      384 LOADK                            R32 K60 ["UIListLayout"]
      385 DUPTABLE                         R33 K96 [{"ItemLineAlignment"}]
      386 GETIMPORT                        R34 K95 [Enum.ItemLineAlignment.Center]
      388 SETTABLEKS                       R34 R33 K90 ["ItemLineAlignment"]
      390 CALL                             R31 2 1
      391 SETTABLEKS                       R31 R30 K60 ["UIListLayout"]
      393 GETUPVAL                         R31 2
      394 LOADK                            R32 K61 ["UIPadding"]
      395 DUPTABLE                         R33 K99 [{"PaddingLeft", "PaddingRight"}]
      396 GETIMPORT                        R34 K101 [UDim.new]
      398 LOADN                            R35 0
      399 MOVE                             R36 R7
      400 CALL                             R34 2 1
      401 SETTABLEKS                       R34 R33 K97 ["PaddingLeft"]
      403 GETIMPORT                        R34 K101 [UDim.new]
      405 LOADN                            R35 0
      406 MOVE                             R36 R7
      407 CALL                             R34 2 1
      408 SETTABLEKS                       R34 R33 K98 ["PaddingRight"]
      410 CALL                             R31 2 1
      411 SETTABLEKS                       R31 R30 K61 ["UIPadding"]
      413 CALL                             R27 3 -1
      414 RETURN                           R27 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTEQ                      R0 R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["textBoxRef"]
        8 GETTABLEKS                       R0 R0 K1 ["current"]
       10 JUMPIF                           R0 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 0
       13 JUMPIFNOT                        R1 ; [+8]
       14 GETUPVAL                         R1 3
       15 GETTABLEKS                       R1 R1 K1 ["current"]
       17 GETUPVAL                         R2 0
       18 GETUPVAL                         R3 2
       19 GETTABLEKS                       R3 R3 K2 ["inputText"]
       21 SETTABLE                         R3 R1 R2
       22 GETUPVAL                         R2 3
       23 GETTABLEKS                       R2 R2 K1 ["current"]
       25 GETUPVAL                         R3 1
       26 GETTABLE                         R1 R2 R3
       27 ORK                              R2 R1 K3 [""]
       28 SETTABLEKS                       R2 R0 K4 ["Text"]
       30 GETUPVAL                         R2 4
       31 GETUPVAL                         R3 1
       32 CALL                             R2 1 0
       33 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["useContext"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K2 ["Context"]
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R3 R2 K3 ["threadId"]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K4 ["useState"]
       18 MOVE                             R5 R3
       19 CALL                             R4 1 2
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R6 R6 K5 ["useEffect"]
       23 NEWCLOSURE                       R7 P0
       24 CAPTURE                          VAL R4
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R5
       29 NEWTABLE                         R8 0 3
       31 GETTABLEKS                       R9 R0 K6 ["inputText"]
       33 MOVE                             R10 R4
       34 MOVE                             R11 R3
       35 SETLIST                          R8 R9 3 [1]
       37 CALL                             R6 2 0
       38 RETURN                           R0 0

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["isDisabled"]
        2 GETUPVAL                         R2 0
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K4 [{["tag"] = "auto-xy", ["LayoutOrder"]}]
        5 GETTABLEKS                       R5 R0 K3 ["LayoutOrder"]
        7 SETTABLEKS                       R5 R4 K3 ["LayoutOrder"]
        9 DUPTABLE                         R5 K6 [{"SendButtonRotation"}]
       10 GETUPVAL                         R6 0
       11 GETUPVAL                         R7 1
       12 DUPTABLE                         R8 K9 [{["tag"] = "auto-xy", ["Rotation"] = -90}]
       13 DUPTABLE                         R9 K11 [{"SendButton"}]
       14 GETUPVAL                         R10 0
       15 GETUPVAL                         R11 2
       16 DUPTABLE                         R12 K20 [{["icon"] = "icons/navigation/seeAllArrow_small", ["size"], ["variant"], ["isCircular"] = True, [5], ["onActivated"], ["testId"]}]
       17 GETUPVAL                         R13 3
       18 GETTABLEKS                       R13 R13 K21 ["Enums"]
       20 GETTABLEKS                       R13 R13 K22 ["InputSize"]
       22 GETTABLEKS                       R13 R13 K23 ["XSmall"]
       24 SETTABLEKS                       R13 R12 K14 ["size"]
       26 JUMPIFNOT                        R1 ; [+8]
       27 GETUPVAL                         R13 3
       28 GETTABLEKS                       R13 R13 K21 ["Enums"]
       30 GETTABLEKS                       R13 R13 K24 ["ButtonVariant"]
       32 GETTABLEKS                       R13 R13 K25 ["Standard"]
       34 JUMP                             ; [+7]
       35 GETUPVAL                         R13 3
       36 GETTABLEKS                       R13 R13 K21 ["Enums"]
       38 GETTABLEKS                       R13 R13 K24 ["ButtonVariant"]
       40 GETTABLEKS                       R13 R13 K26 ["Emphasis"]
       42 SETTABLEKS                       R13 R12 K15 ["variant"]
       44 SETTABLEKS                       R1 R12 K0 ["isDisabled"]
       46 GETTABLEKS                       R13 R0 K18 ["onActivated"]
       48 SETTABLEKS                       R13 R12 K18 ["onActivated"]
       50 GETUPVAL                         R13 4
       51 GETTABLEKS                       R13 R13 K27 ["InputArea"]
       53 GETTABLEKS                       R13 R13 K10 ["SendButton"]
       55 SETTABLEKS                       R13 R12 K19 ["testId"]
       57 CALL                             R10 2 1
       58 SETTABLEKS                       R10 R9 K10 ["SendButton"]
       60 CALL                             R6 3 1
       61 SETTABLEKS                       R6 R5 K5 ["SendButtonRotation"]
       63 CALL                             R2 3 -1
       64 RETURN                           R2 -1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setInputEnabled"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onInputStateChanged"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 CALL                             R0 3 0
        7 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_21:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["promptAndLoadImageAsync"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+11]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["current"]
        8 JUMPIFNOT                        R1 ; [+7]
        9 GETUPVAL                         R1 2
       10 NEWTABLE                         R2 0 1
       12 MOVE                             R3 R0
       13 SETLIST                          R2 R3 1 [1]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_23:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 2
        8 JUMPIF                           R0 ; [+11]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K2 ["current"]
       12 JUMPIFNOT                        R2 ; [+7]
       13 GETUPVAL                         R2 3
       14 FASTCALL1                        TOSTRING R1 ; [+3]
       15 MOVE                             R4 R1
       16 GETIMPORT                        R3 K4 [tostring]
       18 CALL                             R3 1 1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 CALL                             R0 1 0
        7 GETIMPORT                        R0 K3 [task.spawn]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U1
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["removeImage"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_27:
        0 DUPTABLE                         R0 K3 [{"AskAssistant", "DescribeAnIdea", "Responding"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K4 ["InputArea"]
        3 LOADK                            R4 K0 ["AskAssistant"]
        4 NAMECALL                         R1 R1 K5 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["AskAssistant"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K4 ["InputArea"]
       11 LOADK                            R4 K1 ["DescribeAnIdea"]
       12 NAMECALL                         R1 R1 K5 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["DescribeAnIdea"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K4 ["InputArea"]
       19 LOADK                            R4 K2 ["Responding"]
       20 NAMECALL                         R1 R1 K5 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["Responding"]
       25 RETURN                           R0 1

PROTO_28:
        0 LENGTH                           R1 R0
        1 JUMPIFNOTEQKN                    R1 K0 [0] ; [+2]
        3 RETURN                           R0 1
        4 NEWTABLE                         R1 0 0
        6 RETURN                           R1 1

PROTO_29:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+3]
        2 GETUPVAL                         R1 0
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 JUMPIFNOT                        R1 ; [+3]
        7 GETUPVAL                         R1 2
        8 LOADNIL                          R2
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 3
       11 GETTABLEKS                       R1 R1 K0 ["FIntMCPAssistantInputAreaCharLimit"]
       13 GETIMPORT                        R2 K3 [utf8.len]
       15 MOVE                             R3 R0
       16 CALL                             R2 1 1
       17 JUMPIFNOTEQKNIL                  R2 ; [+5]
       19 GETUPVAL                         R3 4
       20 LOADK                            R4 K4 [""]
       21 CALL                             R3 1 0
       22 RETURN                           R0 0
       23 JUMPIFNOTLT                      R1 R2 ; [+14]
       25 GETIMPORT                        R3 K6 [utf8.offset]
       27 MOVE                             R4 R0
       28 ADDK                             R5 R1 K7 [1]
       29 LOADN                            R6 1
       30 CALL                             R3 3 1
       31 JUMPIFNOT                        R3 ; [+6]
       32 LOADN                            R6 1
       33 SUBK                             R7 R3 K7 [1]
       34 NAMECALL                         R4 R0 K8 ["sub"]
       36 CALL                             R4 3 1
       37 MOVE                             R0 R4
       38 GETUPVAL                         R3 4
       39 MOVE                             R4 R0
       40 CALL                             R3 1 0
       41 GETUPVAL                         R3 5
       42 GETTABLEKS                       R3 R3 K9 ["CommandPrefix"]
       44 LOADN                            R6 1
       45 LENGTH                           R7 R3
       46 NAMECALL                         R4 R0 K8 ["sub"]
       48 CALL                             R4 3 1
       49 JUMPIFNOTEQ                      R4 R3 ; [+52]
       51 GETUPVAL                         R6 5
       52 GETTABLEKS                       R6 R6 K10 ["CommandDelimiter"]
       54 NAMECALL                         R4 R0 K11 ["find"]
       56 CALL                             R4 2 1
       57 JUMPIF                           R4 ; [+44]
       58 LENGTH                           R7 R3
       59 ADDK                             R6 R7 K7 [1]
       60 NAMECALL                         R4 R0 K8 ["sub"]
       62 CALL                             R4 2 1
       63 GETUPVAL                         R5 5
       64 GETTABLEKS                       R5 R5 K12 ["getRegisteredSlashCommands"]
       66 GETUPVAL                         R6 6
       67 CALL                             R5 1 1
       68 GETIMPORT                        R6 K15 [table.create]
       70 LENGTH                           R7 R5
       71 CALL                             R6 1 1
       72 NAMECALL                         R7 R4 K16 ["lower"]
       74 CALL                             R7 1 1
       75 MOVE                             R8 R5
       76 LOADNIL                          R9
       77 LOADNIL                          R10
       78 FORGPREP                         R8
       79 GETIMPORT                        R13 K18 [string.find]
       81 NAMECALL                         R14 R12 K16 ["lower"]
       83 CALL                             R14 1 1
       84 MOVE                             R15 R7
       85 LOADN                            R16 1
       86 LOADB                            R17 1
       87 CALL                             R13 4 1
       88 JUMPIFNOT                        R13 ; [+7]
       89 FASTCALL2                        TABLE_INSERT R6 R12 ; [+5]
       91 MOVE                             R14 R6
       92 MOVE                             R15 R12
       93 GETIMPORT                        R13 K20 [table.insert]
       95 CALL                             R13 2 0
       96 FORGLOOP                         R8 2 ; [-18]
       98 GETUPVAL                         R8 7
       99 MOVE                             R9 R6
      100 CALL                             R8 1 0
      101 RETURN                           R0 0
      102 GETUPVAL                         R4 7
      103 DUPCLOSURE                       R5 K21 [PROTO_28]
      104 CALL                             R4 1 0
      105 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 JUMPIFNOT                        R0 ; [+6]
        7 GETTABLEKS                       R3 R0 K2 ["Text"]
        9 LENGTH                           R2 R3
       10 ADDK                             R1 R2 K1 [1]
       11 SETTABLEKS                       R1 R0 K3 ["CursorPosition"]
       13 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 NEWTABLE                         R2 0 0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FocusInput"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 NAMECALL                         R0 R0 K1 ["Connect"]
        7 CALL                             R0 2 1
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETIMPORT                        R0 K2 [string.gsub]
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K3 ["^%s+"]
        7 LOADK                            R3 K4 [""]
        8 CALL                             R0 3 1
        9 GETIMPORT                        R1 K2 [string.gsub]
       11 MOVE                             R2 R0
       12 LOADK                            R3 K5 ["%s+$"]
       13 LOADK                            R4 K4 [""]
       14 CALL                             R1 3 1
       15 LENGTH                           R2 R1
       16 JUMPIFNOTEQKN                    R2 K6 [0] ; [+6]
       18 GETUPVAL                         R3 2
       19 LENGTH                           R2 R3
       20 JUMPIFNOTEQKN                    R2 K6 [0] ; [+2]
       22 RETURN                           R0 0
       23 GETUPVAL                         R2 3
       24 LOADK                            R3 K4 [""]
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 4
       27 NEWTABLE                         R3 0 0
       29 CALL                             R2 1 0
       30 GETUPVAL                         R2 5
       31 DUPTABLE                         R3 K9 [{"text", "images"}]
       32 SETTABLEKS                       R1 R3 K7 ["text"]
       34 GETUPVAL                         R6 2
       35 LENGTH                           R5 R6
       36 LOADN                            R6 0
       37 JUMPIFNOTLT                      R6 R5 ; [+3]
       39 GETUPVAL                         R4 2
       40 JUMP                             ; [+1]
       41 LOADNIL                          R4
       42 SETTABLEKS                       R4 R3 K8 ["images"]
       44 CALL                             R2 1 0
       45 LENGTH                           R2 R1
       46 LOADN                            R3 0
       47 JUMPIFNOTLT                      R3 R2 ; [+6]
       49 GETUPVAL                         R2 6
       50 JUMPIFNOT                        R2 ; [+3]
       51 GETUPVAL                         R2 6
       52 MOVE                             R3 R1
       53 CALL                             R2 1 0
       54 GETUPVAL                         R2 7
       55 JUMPIFNOT                        R2 ; [+2]
       56 GETUPVAL                         R2 7
       57 CALL                             R2 0 0
       58 GETUPVAL                         R2 8
       59 JUMPIFNOT                        R2 ; [+3]
       60 GETUPVAL                         R2 8
       61 MOVE                             R3 R1
       62 CALL                             R2 1 0
       63 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+16]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["get"]
        5 CALL                             R0 0 1
        6 GETTABLEKS                       R0 R0 K1 ["EventLogger"]
        8 GETTABLEKS                       R1 R0 K2 ["logStopGeneration"]
       10 DUPTABLE                         R2 K5 [{"messageGuid", "sessionId"}]
       11 GETUPVAL                         R3 0
       12 SETTABLEKS                       R3 R2 K3 ["messageGuid"]
       14 GETUPVAL                         R3 2
       15 SETTABLEKS                       R3 R2 K4 ["sessionId"]
       17 CALL                             R1 1 0
       18 GETUPVAL                         R0 3
       19 CALL                             R0 0 0
       20 GETUPVAL                         R0 4
       21 CALL                             R0 0 0
       22 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 0
        5 LOADB                            R1 0
        6 SETTABLEKS                       R1 R0 K0 ["current"]
        8 GETUPVAL                         R0 1
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["log"]
        3 LOADK                            R2 K1 ["Send Prompt: %*"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 CALL                             R1 1 0
        9 JUMPIFNOTEQKS                    R0 K3 [""] ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 1
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 GETUPVAL                         R1 2
       16 LOADB                            R2 1
       17 SETTABLEKS                       R2 R1 K4 ["current"]
       19 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_40:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 LOADNIL                          R1
        5 GETUPVAL                         R2 3
        6 GETTABLEKS                       R2 R2 K0 ["popCurrentPlayerPrompt"]
        8 CALL                             R2 0 1
        9 JUMPIFNOT                        R2 ; [+20]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K1 ["log"]
       13 LOADK                            R4 K2 ["Send Prompt: %*"]
       14 MOVE                             R6 R2
       15 NAMECALL                         R4 R4 K3 ["format"]
       17 CALL                             R4 2 1
       18 CALL                             R3 1 0
       19 JUMPIFNOTEQKS                    R2 K4 [""] ; [+2]
       21 JUMP                             ; [+17]
       22 GETUPVAL                         R3 1
       23 MOVE                             R4 R2
       24 CALL                             R3 1 0
       25 GETUPVAL                         R3 2
       26 LOADB                            R4 1
       27 SETTABLEKS                       R4 R3 K5 ["current"]
       29 JUMP                             ; [+9]
       30 GETUPVAL                         R3 3
       31 GETTABLEKS                       R3 R3 K6 ["getCurrentPlayerPromptReadySignal"]
       33 CALL                             R3 0 1
       34 MOVE                             R5 R0
       35 NAMECALL                         R3 R3 K7 ["Connect"]
       37 CALL                             R3 2 1
       38 MOVE                             R1 R3
       39 NEWCLOSURE                       R3 P1
       40 CAPTURE                          REF R1
       41 CLOSEUPVALS                      R1
       42 RETURN                           R3 1

PROTO_41:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 1
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["registerFunction"]
        3 LOADK                            R1 K1 ["SendMessage"]
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R0 2 1
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

PROTO_44:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["registerFunction"]
        3 LOADK                            R1 K1 ["ClearConversation"]
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R0 2 1
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

PROTO_47:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Requested"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 NAMECALL                         R0 R0 K1 ["Connect"]
        7 CALL                             R0 2 1
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

PROTO_50:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["hasInternalPermission"]
        6 CALL                             R0 0 -1
        7 RETURN                           R0 -1

PROTO_51:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R1 K2 ["cancelCurrentAcpSession"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K0 ["useContext"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K1 ["Context"]
       15 CALL                             R3 1 1
       16 GETTABLEKS                       R4 R3 K3 ["inputEnabled"]
       18 GETTABLEKS                       R5 R3 K4 ["reasonDisabled"]
       20 GETTABLEKS                       R6 R3 K5 ["clearInputDisabled"]
       22 GETUPVAL                         R7 3
       23 CALL                             R7 0 1
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K0 ["useContext"]
       27 GETUPVAL                         R9 4
       28 GETTABLEKS                       R9 R9 K1 ["Context"]
       30 CALL                             R8 1 1
       31 GETTABLEKS                       R9 R8 K6 ["sessionId"]
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R10 R10 K0 ["useContext"]
       36 GETUPVAL                         R11 5
       37 GETTABLEKS                       R11 R11 K1 ["Context"]
       39 CALL                             R10 1 1
       40 GETUPVAL                         R11 0
       41 GETTABLEKS                       R11 R11 K0 ["useContext"]
       43 GETUPVAL                         R12 6
       44 GETTABLEKS                       R12 R12 K1 ["Context"]
       46 CALL                             R11 1 1
       47 GETTABLEKS                       R13 R11 K7 ["selectedModel"]
       49 GETUPVAL                         R14 7
       50 GETTABLEKS                       R14 R14 K8 ["DEFAULT_STUDIO_MODEL"]
       52 JUMPIFEQ                         R13 R14 ; [+2]
       54 LOADB                            R12 0 +1
       55 LOADB                            R12 1
       56 GETUPVAL                         R13 8
       57 CALL                             R13 0 1
       58 JUMPIFNOT                        R13 ; [+8]
       59 MOVE                             R13 R12
       60 JUMPIFNOT                        R13 ; [+6]
       61 GETTABLEKS                       R14 R10 K9 ["blockReason"]
       63 JUMPIFNOTEQKNIL                  R14 ; [+2]
       65 LOADB                            R13 0 +1
       66 LOADB                            R13 1
       67 NOT                              R15 R4
       68 OR                               R14 R15 R13
       69 GETUPVAL                         R15 9
       70 CALL                             R15 0 1
       71 GETUPVAL                         R16 10
       72 CALL                             R16 0 1
       73 GETUPVAL                         R17 11
       74 CALL                             R17 0 1
       75 GETUPVAL                         R18 0
       76 GETTABLEKS                       R18 R18 K10 ["useState"]
       78 LOADK                            R19 K11 [""]
       79 CALL                             R18 1 2
       80 GETTABLEKS                       R21 R0 K12 ["textBoxRef"]
       82 JUMPIFNOT                        R21 ; [+3]
       83 GETTABLEKS                       R20 R0 K12 ["textBoxRef"]
       85 JUMP                             ; [+5]
       86 GETUPVAL                         R20 0
       87 GETTABLEKS                       R20 R20 K13 ["useRef"]
       89 LOADNIL                          R21
       90 CALL                             R20 1 1
       91 GETUPVAL                         R21 12
       92 DUPTABLE                         R22 K15 [{"inputText", "textBoxRef"}]
       93 SETTABLEKS                       R18 R22 K14 ["inputText"]
       95 SETTABLEKS                       R20 R22 K12 ["textBoxRef"]
       97 CALL                             R21 1 0
       98 NEWTABLE                         R21 0 0
      100 LOADNIL                          R22
      101 LOADNIL                          R23
      102 LOADNIL                          R24
      103 GETUPVAL                         R25 0
      104 GETTABLEKS                       R25 R25 K10 ["useState"]
      106 LOADNIL                          R26
      107 CALL                             R25 1 2
      108 GETUPVAL                         R27 0
      109 GETTABLEKS                       R27 R27 K13 ["useRef"]
      111 LOADB                            R28 1
      112 CALL                             R27 1 1
      113 GETUPVAL                         R28 13
      114 GETTABLEKS                       R28 R28 K16 ["FFlagDebugAssistantEval"]
      116 JUMPIFNOT                        R28 ; [+12]
      117 GETUPVAL                         R28 0
      118 GETTABLEKS                       R28 R28 K17 ["useEffect"]
      120 NEWCLOSURE                       R29 P0
      121 CAPTURE                          UPVAL U14
      122 CAPTURE                          VAL R4
      123 NEWTABLE                         R30 0 1
      125 MOVE                             R31 R4
      126 SETLIST                          R30 R31 1 [1]
      128 CALL                             R28 2 0
      129 GETUPVAL                         R28 13
      130 GETTABLEKS                       R28 R28 K18 ["FFlagAssistantMultiPlayerAgents"]
      132 JUMPIFNOT                        R28 ; [+14]
      133 GETUPVAL                         R28 0
      134 GETTABLEKS                       R28 R28 K17 ["useEffect"]
      136 NEWCLOSURE                       R29 P1
      137 CAPTURE                          UPVAL U15
      138 CAPTURE                          VAL R4
      139 CAPTURE                          VAL R5
      140 CAPTURE                          VAL R16
      141 NEWTABLE                         R30 0 1
      143 MOVE                             R31 R4
      144 SETLIST                          R30 R31 1 [1]
      146 CALL                             R28 2 0
      147 GETUPVAL                         R28 0
      148 GETTABLEKS                       R28 R28 K17 ["useEffect"]
      150 NEWCLOSURE                       R29 P2
      151 CAPTURE                          VAL R27
      152 NEWTABLE                         R30 0 0
      154 CALL                             R28 2 0
      155 GETUPVAL                         R28 0
      156 GETTABLEKS                       R28 R28 K10 ["useState"]
      158 NEWTABLE                         R29 0 0
      160 CALL                             R28 1 2
      161 MOVE                             R21 R28
      162 MOVE                             R22 R29
      163 GETUPVAL                         R28 0
      164 GETTABLEKS                       R28 R28 K19 ["useCallback"]
      166 NEWCLOSURE                       R29 P3
      167 CAPTURE                          VAL R27
      168 CAPTURE                          VAL R26
      169 CAPTURE                          UPVAL U16
      170 CAPTURE                          REF R22
      171 NEWTABLE                         R30 0 0
      173 CALL                             R28 2 1
      174 MOVE                             R23 R28
      175 GETUPVAL                         R28 0
      176 GETTABLEKS                       R28 R28 K19 ["useCallback"]
      178 NEWCLOSURE                       R29 P4
      179 CAPTURE                          REF R22
      180 CAPTURE                          UPVAL U16
      181 NEWTABLE                         R30 0 0
      183 CALL                             R28 2 1
      184 MOVE                             R24 R28
      185 GETUPVAL                         R28 0
      186 GETTABLEKS                       R28 R28 K10 ["useState"]
      188 NEWTABLE                         R29 0 0
      190 CALL                             R28 1 2
      191 GETTABLEKS                       R30 R0 K20 ["OnMessageSent"]
      193 GETUPVAL                         R31 17
      194 DUPTABLE                         R32 K22 [{"setInputEnabled"}]
      195 GETUPVAL                         R33 18
      196 MOVE                             R34 R3
      197 CALL                             R33 1 1
      198 SETTABLEKS                       R33 R32 K21 ["setInputEnabled"]
      200 CALL                             R31 1 1
      201 LOADNIL                          R32
      202 LOADNIL                          R33
      203 LOADNIL                          R34
      204 GETUPVAL                         R35 13
      205 GETTABLEKS                       R35 R35 K23 ["FFlagAssistantPromptHistoryFromConversation"]
      207 JUMPIFNOT                        R35 ; [+9]
      208 GETUPVAL                         R35 19
      209 DUPTABLE                         R36 K25 [{"textBoxRef", "setInputText"}]
      210 SETTABLEKS                       R20 R36 K12 ["textBoxRef"]
      212 SETTABLEKS                       R19 R36 K24 ["setInputText"]
      214 CALL                             R35 1 1
      215 MOVE                             R32 R35
      216 JUMP                             ; [+9]
      217 GETUPVAL                         R35 20
      218 DUPTABLE                         R36 K25 [{"textBoxRef", "setInputText"}]
      219 SETTABLEKS                       R20 R36 K12 ["textBoxRef"]
      221 SETTABLEKS                       R19 R36 K24 ["setInputText"]
      223 CALL                             R35 1 2
      224 MOVE                             R33 R35
      225 MOVE                             R34 R36
      226 MOVE                             R35 R32
      227 JUMPIFNOT                        R35 ; [+2]
      228 GETTABLEKS                       R35 R32 K26 ["onUserEdit"]
      230 MOVE                             R36 R32
      231 JUMPIFNOT                        R36 ; [+2]
      232 GETTABLEKS                       R36 R32 K27 ["onCursorPositionChanged"]
      234 MOVE                             R37 R32
      235 JUMPIFNOT                        R37 ; [+2]
      236 GETTABLEKS                       R37 R32 K28 ["onCaretEdgeChanged"]
      238 MOVE                             R38 R32
      239 JUMPIFNOT                        R38 ; [+2]
      240 GETTABLEKS                       R38 R32 K29 ["resetNavigation"]
      242 GETUPVAL                         R39 0
      243 GETTABLEKS                       R39 R39 K30 ["useMemo"]
      245 DUPCLOSURE                       R40 K31 [PROTO_27]
      246 CAPTURE                          UPVAL U21
      247 NEWTABLE                         R41 0 1
      249 GETUPVAL                         R42 21
      250 GETTABLEKS                       R42 R42 K32 ["locale"]
      252 SETLIST                          R41 R42 1 [1]
      254 CALL                             R39 2 1
      255 GETUPVAL                         R40 0
      256 GETTABLEKS                       R40 R40 K19 ["useCallback"]
      258 NEWCLOSURE                       R41 P6
      259 CAPTURE                          VAL R35
      260 CAPTURE                          VAL R25
      261 CAPTURE                          VAL R26
      262 CAPTURE                          UPVAL U13
      263 CAPTURE                          VAL R19
      264 CAPTURE                          UPVAL U22
      265 CAPTURE                          VAL R17
      266 CAPTURE                          VAL R29
      267 NEWTABLE                         R42 0 5
      269 MOVE                             R43 R19
      270 MOVE                             R44 R29
      271 MOVE                             R45 R17
      272 MOVE                             R46 R25
      273 MOVE                             R47 R35
      274 SETLIST                          R42 R43 5 [1]
      276 CALL                             R40 2 1
      277 GETUPVAL                         R41 0
      278 GETTABLEKS                       R41 R41 K10 ["useState"]
      280 LOADNIL                          R42
      281 CALL                             R41 1 2
      282 GETUPVAL                         R43 0
      283 GETTABLEKS                       R43 R43 K17 ["useEffect"]
      285 NEWCLOSURE                       R44 P7
      286 CAPTURE                          VAL R41
      287 CAPTURE                          VAL R20
      288 NEWTABLE                         R45 0 1
      290 MOVE                             R46 R41
      291 SETLIST                          R45 R46 1 [1]
      293 CALL                             R43 2 0
      294 GETUPVAL                         R43 0
      295 GETTABLEKS                       R43 R43 K19 ["useCallback"]
      297 NEWCLOSURE                       R44 P8
      298 CAPTURE                          VAL R19
      299 CAPTURE                          VAL R42
      300 NEWTABLE                         R45 0 0
      302 CALL                             R43 2 1
      303 GETUPVAL                         R44 0
      304 GETTABLEKS                       R44 R44 K17 ["useEffect"]
      306 NEWCLOSURE                       R45 P9
      307 CAPTURE                          UPVAL U23
      308 CAPTURE                          VAL R42
      309 NEWTABLE                         R46 0 0
      311 CALL                             R44 2 0
      312 GETUPVAL                         R44 0
      313 GETTABLEKS                       R44 R44 K19 ["useCallback"]
      315 NEWCLOSURE                       R45 P10
      316 CAPTURE                          VAL R14
      317 CAPTURE                          VAL R18
      318 CAPTURE                          REF R21
      319 CAPTURE                          VAL R19
      320 CAPTURE                          REF R22
      321 CAPTURE                          VAL R31
      322 CAPTURE                          REF R33
      323 CAPTURE                          VAL R38
      324 CAPTURE                          VAL R30
      325 NEWTABLE                         R46 0 9
      327 MOVE                             R47 R18
      328 MOVE                             R48 R19
      329 MOVE                             R49 R31
      330 MOVE                             R50 R33
      331 MOVE                             R51 R38
      332 MOVE                             R52 R30
      333 MOVE                             R53 R21
      334 MOVE                             R54 R22
      335 MOVE                             R55 R14
      336 SETLIST                          R46 R47 9 [1]
      338 CALL                             R44 2 1
      339 GETUPVAL                         R45 0
      340 GETTABLEKS                       R45 R45 K19 ["useCallback"]
      342 NEWCLOSURE                       R46 P11
      343 CAPTURE                          VAL R15
      344 CAPTURE                          UPVAL U24
      345 CAPTURE                          VAL R9
      346 CAPTURE                          VAL R2
      347 CAPTURE                          VAL R6
      348 NEWTABLE                         R47 0 4
      350 MOVE                             R48 R2
      351 MOVE                             R49 R6
      352 MOVE                             R50 R9
      353 MOVE                             R51 R15
      354 SETLIST                          R47 R48 4 [1]
      356 CALL                             R45 2 1
      357 LOADNIL                          R46
      358 GETUPVAL                         R47 13
      359 GETTABLEKS                       R47 R47 K18 ["FFlagAssistantMultiPlayerAgents"]
      361 JUMPIF                           R47 ; [+4]
      362 GETUPVAL                         R47 13
      363 GETTABLEKS                       R47 R47 K16 ["FFlagDebugAssistantEval"]
      365 JUMPIFNOT                        R47 ; [+19]
      366 GETUPVAL                         R47 0
      367 GETTABLEKS                       R47 R47 K13 ["useRef"]
      369 LOADB                            R48 0
      370 CALL                             R47 1 1
      371 MOVE                             R46 R47
      372 GETUPVAL                         R47 0
      373 GETTABLEKS                       R47 R47 K17 ["useEffect"]
      375 NEWCLOSURE                       R48 P12
      376 CAPTURE                          REF R46
      377 CAPTURE                          VAL R44
      378 NEWTABLE                         R49 0 2
      380 MOVE                             R50 R18
      381 MOVE                             R51 R44
      382 SETLIST                          R49 R50 2 [1]
      384 CALL                             R47 2 0
      385 GETUPVAL                         R47 13
      386 GETTABLEKS                       R47 R47 K18 ["FFlagAssistantMultiPlayerAgents"]
      388 JUMPIFNOT                        R47 ; [+14]
      389 GETUPVAL                         R47 0
      390 GETTABLEKS                       R47 R47 K17 ["useEffect"]
      392 NEWCLOSURE                       R48 P13
      393 CAPTURE                          UPVAL U25
      394 CAPTURE                          VAL R19
      395 CAPTURE                          REF R46
      396 CAPTURE                          UPVAL U15
      397 NEWTABLE                         R49 0 1
      399 MOVE                             R50 R19
      400 SETLIST                          R49 R50 1 [1]
      402 CALL                             R47 2 0
      403 GETUPVAL                         R47 13
      404 GETTABLEKS                       R47 R47 K16 ["FFlagDebugAssistantEval"]
      406 JUMPIFNOT                        R47 ; [+37]
      407 GETUPVAL                         R47 0
      408 GETTABLEKS                       R47 R47 K17 ["useEffect"]
      410 NEWCLOSURE                       R48 P14
      411 CAPTURE                          UPVAL U26
      412 CAPTURE                          VAL R19
      413 CAPTURE                          REF R46
      414 NEWTABLE                         R49 0 1
      416 MOVE                             R50 R19
      417 SETLIST                          R49 R50 1 [1]
      419 CALL                             R47 2 0
      420 GETUPVAL                         R47 0
      421 GETTABLEKS                       R47 R47 K13 ["useRef"]
      423 MOVE                             R48 R45
      424 CALL                             R47 1 1
      425 SETTABLEKS                       R45 R47 K33 ["current"]
      427 GETUPVAL                         R48 0
      428 GETTABLEKS                       R48 R48 K13 ["useRef"]
      430 MOVE                             R49 R7
      431 CALL                             R48 1 1
      432 SETTABLEKS                       R7 R48 K33 ["current"]
      434 GETUPVAL                         R49 0
      435 GETTABLEKS                       R49 R49 K17 ["useEffect"]
      437 NEWCLOSURE                       R50 P15
      438 CAPTURE                          UPVAL U26
      439 CAPTURE                          VAL R47
      440 CAPTURE                          VAL R48
      441 NEWTABLE                         R51 0 0
      443 CALL                             R49 2 0
      444 GETUPVAL                         R47 0
      445 GETTABLEKS                       R47 R47 K17 ["useEffect"]
      447 NEWCLOSURE                       R48 P16
      448 CAPTURE                          UPVAL U27
      449 CAPTURE                          VAL R19
      450 NEWTABLE                         R49 0 1
      452 MOVE                             R50 R19
      453 SETLIST                          R49 R50 1 [1]
      455 CALL                             R47 2 0
      456 MOVE                             R47 R5
      457 JUMPIFNOT                        R47 ; [+9]
      458 GETTABLEKS                       R48 R5 K4 ["reasonDisabled"]
      460 GETUPVAL                         R49 28
      461 GETTABLEKS                       R49 R49 K34 ["Generation"]
      463 JUMPIFEQ                         R48 R49 ; [+2]
      465 LOADB                            R47 0 +1
      466 LOADB                            R47 1
      467 LENGTH                           R49 R18
      468 JUMPIFNOTEQKN                    R49 K35 [0] ; [+5]
      470 LOADB                            R48 1
      471 LENGTH                           R49 R21
      472 JUMPIFEQKN                       R49 K35 [0] ; [+2]
      474 MOVE                             R48 R14
      475 GETUPVAL                         R49 29
      476 CALL                             R49 0 1
      477 GETUPVAL                         R50 0
      478 GETTABLEKS                       R50 R50 K36 ["useBinding"]
      480 LOADN                            R51 0
      481 CALL                             R50 1 2
      482 GETUPVAL                         R52 0
      483 GETTABLEKS                       R52 R52 K30 ["useMemo"]
      485 DUPCLOSURE                       R53 K37 [PROTO_50]
      486 CAPTURE                          UPVAL U24
      487 NEWTABLE                         R54 0 0
      489 CALL                             R52 2 1
      490 GETUPVAL                         R53 30
      491 CALL                             R53 0 1
      492 GETUPVAL                         R54 13
      493 GETTABLEKS                       R54 R54 K38 ["FFlagDebugAssistantAgentSpecPicker"]
      495 JUMPIFNOT                        R54 ; [+4]
      496 GETUPVAL                         R54 31
      497 CALL                             R54 0 1
      498 JUMPIFNOT                        R54 ; [+1]
      499 MOVE                             R54 R52
      500 LOADB                            R55 0
      501 LENGTH                           R56 R21
      502 LOADN                            R57 0
      503 JUMPIFNOTLT                      R57 R56 ; [+20]
      505 GETUPVAL                         R55 32
      506 GETUPVAL                         R56 33
      507 DUPTABLE                         R57 K42 [{["tag"] = "row size-full-0 auto-y", ["LayoutOrder"]}]
      508 MOVE                             R58 R49
      509 CALL                             R58 0 1
      510 SETTABLEKS                       R58 R57 K41 ["LayoutOrder"]
      512 DUPTABLE                         R58 K44 [{"List"}]
      513 GETUPVAL                         R59 32
      514 GETUPVAL                         R60 34
      515 DUPTABLE                         R61 K47 [{"attachedImages", "onRemoveImage"}]
      516 SETTABLEKS                       R21 R61 K45 ["attachedImages"]
      518 SETTABLEKS                       R24 R61 K46 ["onRemoveImage"]
      520 CALL                             R59 2 1
      521 SETTABLEKS                       R59 R58 K43 ["List"]
      523 CALL                             R55 3 1
      524 GETUPVAL                         R56 32
      525 GETUPVAL                         R57 33
      526 DUPTABLE                         R58 K49 [{["tag"] = "col flex-between flex-y-fill align-y-center gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
      527 MOVE                             R59 R49
      528 CALL                             R59 0 1
      529 SETTABLEKS                       R59 R58 K41 ["LayoutOrder"]
      531 DUPTABLE                         R59 K52 [{"TextInput", "ActionButtons"}]
      532 GETUPVAL                         R60 32
      533 GETUPVAL                         R61 35
      534 DUPTABLE                         R62 K58 [{"text", "placeholder", "isDisabled", "LayoutOrder", "onChanged", "onReturnPressed", "onCursorPositionChanged", "onCaretEdgeChanged", "textBoxRef"}]
      535 SETTABLEKS                       R18 R62 K53 ["text"]
      537 JUMPIFNOT                        R47 ; [+3]
      538 GETTABLEKS                       R63 R39 K59 ["Responding"]
      540 JUMP                             ; [+10]
      541 JUMPIFEQKNIL                     R34 ; [+3]
      543 MOVE                             R63 R34
      544 JUMP                             ; [+6]
      545 JUMPIFNOT                        R53 ; [+3]
      546 GETTABLEKS                       R63 R39 K60 ["DescribeAnIdea"]
      548 JUMP                             ; [+2]
      549 GETTABLEKS                       R63 R39 K61 ["AskAssistant"]
      551 SETTABLEKS                       R63 R62 K54 ["placeholder"]
      553 SETTABLEKS                       R14 R62 K55 ["isDisabled"]
      555 MOVE                             R63 R49
      556 CALL                             R63 0 1
      557 SETTABLEKS                       R63 R62 K41 ["LayoutOrder"]
      559 SETTABLEKS                       R40 R62 K56 ["onChanged"]
      561 SETTABLEKS                       R44 R62 K57 ["onReturnPressed"]
      563 SETTABLEKS                       R36 R62 K27 ["onCursorPositionChanged"]
      565 SETTABLEKS                       R37 R62 K28 ["onCaretEdgeChanged"]
      567 SETTABLEKS                       R20 R62 K12 ["textBoxRef"]
      569 CALL                             R60 2 1
      570 SETTABLEKS                       R60 R59 K50 ["TextInput"]
      572 GETUPVAL                         R60 32
      573 GETUPVAL                         R61 33
      574 DUPTABLE                         R62 K63 [{["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y", ["LayoutOrder"]}]
      575 MOVE                             R63 R49
      576 CALL                             R63 0 1
      577 SETTABLEKS                       R63 R62 K41 ["LayoutOrder"]
      579 DUPTABLE                         R63 K71 [{"AttachImageButton", "ServerManagementButton", "Spacer", "SelectAgentSpec", "SelectAssistantMode", "SendButtonContainer", "StopButton"}]
      580 GETUPVAL                         R64 32
      581 GETUPVAL                         R65 36
      582 DUPTABLE                         R66 K73 [{"isDisabled", "onActivated", "LayoutOrder"}]
      583 SETTABLEKS                       R14 R66 K55 ["isDisabled"]
      585 SETTABLEKS                       R23 R66 K72 ["onActivated"]
      587 MOVE                             R67 R49
      588 CALL                             R67 0 1
      589 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      591 CALL                             R64 2 1
      592 SETTABLEKS                       R64 R63 K64 ["AttachImageButton"]
      594 NOT                              R64 R53
      595 JUMPIFNOT                        R64 ; [+8]
      596 GETUPVAL                         R64 32
      597 GETUPVAL                         R65 37
      598 DUPTABLE                         R66 K74 [{"LayoutOrder"}]
      599 MOVE                             R67 R49
      600 CALL                             R67 0 1
      601 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      603 CALL                             R64 2 1
      604 SETTABLEKS                       R64 R63 K65 ["ServerManagementButton"]
      606 GETUPVAL                         R64 32
      607 GETUPVAL                         R65 33
      608 DUPTABLE                         R66 K76 [{["tag"] = "fill", ["LayoutOrder"]}]
      609 MOVE                             R67 R49
      610 CALL                             R67 0 1
      611 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      613 CALL                             R64 2 1
      614 SETTABLEKS                       R64 R63 K66 ["Spacer"]
      616 MOVE                             R64 R54
      617 JUMPIFNOT                        R64 ; [+8]
      618 GETUPVAL                         R64 32
      619 GETUPVAL                         R65 38
      620 DUPTABLE                         R66 K74 [{"LayoutOrder"}]
      621 MOVE                             R67 R49
      622 CALL                             R67 0 1
      623 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      625 CALL                             R64 2 1
      626 SETTABLEKS                       R64 R63 K67 ["SelectAgentSpec"]
      628 GETUPVAL                         R65 31
      629 CALL                             R65 0 1
      630 NOT                              R64 R65
      631 JUMPIFNOT                        R64 ; [+10]
      632 NOT                              R64 R53
      633 JUMPIFNOT                        R64 ; [+8]
      634 GETUPVAL                         R64 32
      635 GETUPVAL                         R65 39
      636 DUPTABLE                         R66 K74 [{"LayoutOrder"}]
      637 MOVE                             R67 R49
      638 CALL                             R67 0 1
      639 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      641 CALL                             R64 2 1
      642 SETTABLEKS                       R64 R63 K68 ["SelectAssistantMode"]
      644 NOT                              R64 R47
      645 JUMPIFNOT                        R64 ; [+12]
      646 GETUPVAL                         R64 32
      647 GETUPVAL                         R65 40
      648 DUPTABLE                         R66 K77 [{"LayoutOrder", "isDisabled", "onActivated"}]
      649 MOVE                             R67 R49
      650 CALL                             R67 0 1
      651 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      653 SETTABLEKS                       R48 R66 K55 ["isDisabled"]
      655 SETTABLEKS                       R44 R66 K72 ["onActivated"]
      657 CALL                             R64 2 1
      658 SETTABLEKS                       R64 R63 K69 ["SendButtonContainer"]
      660 MOVE                             R64 R47
      661 JUMPIFNOT                        R64 ; [+44]
      662 GETUPVAL                         R64 32
      663 GETUPVAL                         R65 41
      664 DUPTABLE                         R66 K84 [{["icon"], ["size"], ["variant"], ["isCircular"] = True, ["onActivated"], ["LayoutOrder"], ["testId"]}]
      665 GETUPVAL                         R67 42
      666 GETTABLEKS                       R67 R67 K85 ["Enums"]
      668 GETTABLEKS                       R67 R67 K86 ["IconName"]
      670 GETTABLEKS                       R67 R67 K87 ["StopSmall"]
      672 SETTABLEKS                       R67 R66 K78 ["icon"]
      674 GETUPVAL                         R67 42
      675 GETTABLEKS                       R67 R67 K85 ["Enums"]
      677 GETTABLEKS                       R67 R67 K88 ["InputSize"]
      679 GETTABLEKS                       R67 R67 K89 ["XSmall"]
      681 SETTABLEKS                       R67 R66 K79 ["size"]
      683 GETUPVAL                         R67 42
      684 GETTABLEKS                       R67 R67 K85 ["Enums"]
      686 GETTABLEKS                       R67 R67 K90 ["ButtonVariant"]
      688 GETTABLEKS                       R67 R67 K91 ["Standard"]
      690 SETTABLEKS                       R67 R66 K80 ["variant"]
      692 SETTABLEKS                       R45 R66 K72 ["onActivated"]
      694 MOVE                             R67 R49
      695 CALL                             R67 0 1
      696 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      698 GETUPVAL                         R67 43
      699 GETTABLEKS                       R67 R67 K92 ["InputArea"]
      701 GETTABLEKS                       R67 R67 K70 ["StopButton"]
      703 SETTABLEKS                       R67 R66 K83 ["testId"]
      705 CALL                             R64 2 1
      706 SETTABLEKS                       R64 R63 K70 ["StopButton"]
      708 CALL                             R60 3 1
      709 SETTABLEKS                       R60 R59 K51 ["ActionButtons"]
      711 CALL                             R56 3 1
      712 GETUPVAL                         R57 32
      713 LOADK                            R58 K93 ["UIFlexItem"]
      714 DUPTABLE                         R59 K96 [{"FlexMode", "ItemLineAlignment"}]
      715 GETIMPORT                        R60 K100 [Enum.UIFlexMode.Fill]
      717 SETTABLEKS                       R60 R59 K94 ["FlexMode"]
      719 GETIMPORT                        R60 K102 [Enum.ItemLineAlignment.Center]
      721 SETTABLEKS                       R60 R59 K95 ["ItemLineAlignment"]
      723 CALL                             R57 2 1
      724 LOADNIL                          R58
      725 LOADNIL                          R59
      726 GETUPVAL                         R60 8
      727 CALL                             R60 0 1
      728 JUMPIFNOT                        R60 ; [+48]
      729 NEWTABLE                         R60 4 0
      731 LOADB                            R61 1
      732 SETTABLEKS                       R61 R60 K103 ["col size-full-0 auto-y radius-large"]
      734 JUMPIFNOTEQKNIL                  R25 ; [+2]
      736 LOADB                            R61 0 +1
      737 LOADB                            R61 1
      738 SETTABLEKS                       R61 R60 K104 ["stroke-system-alert"]
      740 JUMPIFEQKNIL                     R25 ; [+2]
      742 LOADB                            R61 0 +1
      743 LOADB                            R61 1
      744 SETTABLEKS                       R61 R60 K105 ["stroke-emphasis"]
      746 MOVE                             R58 R60
      747 DUPTABLE                         R60 K108 [{"UIFlexItem", "UsageBanner", "PaddedContent"}]
      748 SETTABLEKS                       R57 R60 K93 ["UIFlexItem"]
      750 GETUPVAL                         R61 32
      751 GETUPVAL                         R62 44
      752 DUPTABLE                         R63 K74 [{"LayoutOrder"}]
      753 MOVE                             R64 R49
      754 CALL                             R64 0 1
      755 SETTABLEKS                       R64 R63 K41 ["LayoutOrder"]
      757 CALL                             R61 2 1
      758 SETTABLEKS                       R61 R60 K106 ["UsageBanner"]
      760 GETUPVAL                         R61 32
      761 GETUPVAL                         R62 33
      762 DUPTABLE                         R63 K110 [{["tag"] = "col gap-small size-full-0 auto-y padding-medium", ["LayoutOrder"]}]
      763 MOVE                             R64 R49
      764 CALL                             R64 0 1
      765 SETTABLEKS                       R64 R63 K41 ["LayoutOrder"]
      767 DUPTABLE                         R64 K113 [{"AttachedImagesPreview", "InputRow"}]
      768 SETTABLEKS                       R55 R64 K111 ["AttachedImagesPreview"]
      770 SETTABLEKS                       R56 R64 K112 ["InputRow"]
      772 CALL                             R61 3 1
      773 SETTABLEKS                       R61 R60 K107 ["PaddedContent"]
      775 MOVE                             R59 R60
      776 JUMP                             ; [+26]
      777 NEWTABLE                         R60 4 0
      779 LOADB                            R61 1
      780 SETTABLEKS                       R61 R60 K114 ["col gap-small size-full-0 auto-y padding-medium radius-large"]
      782 JUMPIFNOTEQKNIL                  R25 ; [+2]
      784 LOADB                            R61 0 +1
      785 LOADB                            R61 1
      786 SETTABLEKS                       R61 R60 K104 ["stroke-system-alert"]
      788 JUMPIFEQKNIL                     R25 ; [+2]
      790 LOADB                            R61 0 +1
      791 LOADB                            R61 1
      792 SETTABLEKS                       R61 R60 K105 ["stroke-emphasis"]
      794 MOVE                             R58 R60
      795 DUPTABLE                         R60 K115 [{"UIFlexItem", "AttachedImagesPreview", "InputRow"}]
      796 SETTABLEKS                       R57 R60 K93 ["UIFlexItem"]
      798 SETTABLEKS                       R55 R60 K111 ["AttachedImagesPreview"]
      800 SETTABLEKS                       R56 R60 K112 ["InputRow"]
      802 MOVE                             R59 R60
      803 GETUPVAL                         R60 32
      804 GETUPVAL                         R61 33
      805 DUPTABLE                         R62 K117 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"], ["testId"]}]
      806 GETTABLEKS                       R63 R0 K41 ["LayoutOrder"]
      808 SETTABLEKS                       R63 R62 K41 ["LayoutOrder"]
      810 GETUPVAL                         R63 43
      811 GETTABLEKS                       R63 R63 K92 ["InputArea"]
      813 GETTABLEKS                       R63 R63 K118 ["Container"]
      815 SETTABLEKS                       R63 R62 K83 ["testId"]
      817 DUPTABLE                         R63 K121 [{"Menu", "Footer"}]
      818 GETUPVAL                         R64 32
      819 GETUPVAL                         R65 45
      820 DUPTABLE                         R66 K126 [{"isOpen", "items", "width", "textBoxRef", "setTextAndFocus", "LayoutOrder"}]
      821 LENGTH                           R68 R28
      822 LOADN                            R69 0
      823 JUMPIFLT                         R69 R68 ; [+2]
      825 LOADB                            R67 0 +1
      826 LOADB                            R67 1
      827 SETTABLEKS                       R67 R66 K122 ["isOpen"]
      829 SETTABLEKS                       R28 R66 K123 ["items"]
      831 SETTABLEKS                       R50 R66 K124 ["width"]
      833 SETTABLEKS                       R20 R66 K12 ["textBoxRef"]
      835 SETTABLEKS                       R43 R66 K125 ["setTextAndFocus"]
      837 MOVE                             R67 R49
      838 CALL                             R67 0 1
      839 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      841 DUPTABLE                         R67 K128 [{"MessageField"}]
      842 GETUPVAL                         R68 32
      843 GETUPVAL                         R69 33
      844 DUPTABLE                         R70 K130 [{"tag", "onAbsoluteSizeChanged", "LayoutOrder"}]
      845 SETTABLEKS                       R58 R70 K39 ["tag"]
      847 NEWCLOSURE                       R71 P18
      848 CAPTURE                          VAL R51
      849 SETTABLEKS                       R71 R70 K129 ["onAbsoluteSizeChanged"]
      851 MOVE                             R71 R49
      852 CALL                             R71 0 1
      853 SETTABLEKS                       R71 R70 K41 ["LayoutOrder"]
      855 MOVE                             R71 R59
      856 CALL                             R68 3 1
      857 SETTABLEKS                       R68 R67 K127 ["MessageField"]
      859 CALL                             R64 3 1
      860 SETTABLEKS                       R64 R63 K119 ["Menu"]
      862 GETUPVAL                         R64 32
      863 GETUPVAL                         R65 46
      864 DUPTABLE                         R66 K132 [{"imageAttachError", "LayoutOrder"}]
      865 SETTABLEKS                       R25 R66 K131 ["imageAttachError"]
      867 MOVE                             R67 R49
      868 CALL                             R67 0 1
      869 SETTABLEKS                       R67 R66 K41 ["LayoutOrder"]
      871 CALL                             R64 2 1
      872 SETTABLEKS                       R64 R63 K120 ["Footer"]
      874 CALL                             R60 3 -1
      875 CLOSEUPVALS                      R21
      876 RETURN                           R60 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["AgentSpecDropdown"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Components"]
       18 GETTABLEKS                       R3 R3 K8 ["AssistantModeDropdown"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Components"]
       25 GETTABLEKS                       R4 R4 K9 ["AttachedImagesPreviewList"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Util"]
       32 GETTABLEKS                       R5 R5 K11 ["ComposerPrefill"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Components"]
       39 GETTABLEKS                       R6 R6 K12 ["Contexts"]
       41 GETTABLEKS                       R6 R6 K13 ["CreditMeteringContext"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K14 ["Parent"]
       48 GETTABLEKS                       R7 R7 K15 ["Cryo"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K16 ["Guest"]
       55 GETTABLEKS                       R8 R8 K17 ["Environment"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K10 ["Util"]
       62 GETTABLEKS                       R9 R9 K18 ["AssistantEval"]
       64 GETTABLEKS                       R9 R9 K19 ["EvalController"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K10 ["Util"]
       71 GETTABLEKS                       R10 R10 K18 ["AssistantEval"]
       73 GETTABLEKS                       R10 R10 K20 ["EvalFunctionRegistry"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K21 ["Events"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K22 ["FlagUtils"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K5 [require]
       88 GETTABLEKS                       R13 R0 K23 ["Flags"]
       90 CALL                             R12 1 1
       91 GETIMPORT                        R13 K5 [require]
       93 GETTABLEKS                       R14 R0 K14 ["Parent"]
       95 GETTABLEKS                       R14 R14 K24 ["Foundation"]
       97 CALL                             R13 1 1
       98 GETTABLEKS                       R14 R11 K25 ["getIsAssistantBuildParityUX"]
      100 GETTABLEKS                       R14 R14 K26 ["get"]
      102 GETTABLEKS                       R15 R11 K27 ["getIsAssistantUseRemoteService"]
      104 GETTABLEKS                       R15 R15 K26 ["get"]
      106 GETTABLEKS                       R16 R11 K28 ["getIsCreditMeteringEnabled"]
      108 GETIMPORT                        R17 K5 [require]
      110 GETTABLEKS                       R18 R0 K6 ["Components"]
      112 GETTABLEKS                       R18 R18 K29 ["ImageAttachmentButton"]
      114 CALL                             R17 1 1
      115 GETIMPORT                        R18 K5 [require]
      117 GETTABLEKS                       R19 R0 K10 ["Util"]
      119 GETTABLEKS                       R19 R19 K30 ["ImageAttachmentUtils"]
      121 CALL                             R18 1 1
      122 GETIMPORT                        R19 K5 [require]
      124 GETTABLEKS                       R20 R0 K6 ["Components"]
      126 GETTABLEKS                       R20 R20 K31 ["InputFooter"]
      128 CALL                             R19 1 1
      129 GETIMPORT                        R20 K5 [require]
      131 GETTABLEKS                       R21 R0 K6 ["Components"]
      133 GETTABLEKS                       R21 R21 K12 ["Contexts"]
      135 GETTABLEKS                       R21 R21 K32 ["InputStateContext"]
      137 CALL                             R20 1 1
      138 GETIMPORT                        R21 K5 [require]
      140 GETTABLEKS                       R22 R0 K6 ["Components"]
      142 GETTABLEKS                       R22 R22 K12 ["Contexts"]
      144 GETTABLEKS                       R22 R22 K33 ["LLMProviderSelectionContext"]
      146 CALL                             R21 1 1
      147 GETIMPORT                        R22 K5 [require]
      149 GETTABLEKS                       R23 R0 K10 ["Util"]
      151 GETTABLEKS                       R23 R23 K34 ["MultiPlayersConnection"]
      153 GETTABLEKS                       R23 R23 K35 ["MultiPlayersAgentClient"]
      155 CALL                             R22 1 1
      156 GETIMPORT                        R23 K5 [require]
      158 GETTABLEKS                       R24 R0 K10 ["Util"]
      160 GETTABLEKS                       R24 R24 K34 ["MultiPlayersConnection"]
      162 GETTABLEKS                       R24 R24 K36 ["MultiPlayersModeUtils"]
      164 CALL                             R23 1 1
      165 GETIMPORT                        R24 K5 [require]
      167 GETTABLEKS                       R25 R0 K6 ["Components"]
      169 GETTABLEKS                       R25 R25 K12 ["Contexts"]
      171 GETTABLEKS                       R25 R25 K37 ["OngoingAcpPromptContext"]
      173 CALL                             R24 1 1
      174 GETIMPORT                        R25 K5 [require]
      176 GETTABLEKS                       R26 R0 K14 ["Parent"]
      178 GETTABLEKS                       R26 R26 K38 ["React"]
      180 CALL                             R25 1 1
      181 GETIMPORT                        R26 K5 [require]
      183 GETTABLEKS                       R27 R0 K14 ["Parent"]
      185 GETTABLEKS                       R27 R27 K39 ["ReactUtils"]
      187 CALL                             R26 1 1
      188 GETIMPORT                        R27 K5 [require]
      190 GETTABLEKS                       R28 R0 K6 ["Components"]
      192 GETTABLEKS                       R28 R28 K40 ["ServerManagementDropdown"]
      194 CALL                             R27 1 1
      195 GETIMPORT                        R28 K5 [require]
      197 GETTABLEKS                       R29 R0 K6 ["Components"]
      199 GETTABLEKS                       R29 R29 K12 ["Contexts"]
      201 GETTABLEKS                       R29 R29 K41 ["SessionIdContext"]
      203 CALL                             R28 1 1
      204 GETIMPORT                        R29 K5 [require]
      206 GETTABLEKS                       R30 R0 K6 ["Components"]
      208 GETTABLEKS                       R30 R30 K42 ["SlashCommandMenu"]
      210 CALL                             R29 1 1
      211 GETIMPORT                        R30 K5 [require]
      213 GETTABLEKS                       R31 R0 K10 ["Util"]
      215 GETTABLEKS                       R31 R31 K43 ["TestIds"]
      217 CALL                             R30 1 1
      218 GETIMPORT                        R31 K5 [require]
      220 GETTABLEKS                       R32 R0 K6 ["Components"]
      222 GETTABLEKS                       R32 R32 K12 ["Contexts"]
      224 GETTABLEKS                       R32 R32 K44 ["ThreadIdContext"]
      226 CALL                             R31 1 1
      227 GETIMPORT                        R32 K5 [require]
      229 GETTABLEKS                       R33 R0 K45 ["Resources"]
      231 GETTABLEKS                       R33 R33 K46 ["Localization"]
      233 GETTABLEKS                       R33 R33 K47 ["Translator"]
      235 CALL                             R32 1 1
      236 GETIMPORT                        R33 K5 [require]
      238 GETTABLEKS                       R34 R0 K48 ["Types"]
      240 CALL                             R33 1 1
      241 GETIMPORT                        R34 K5 [require]
      243 GETTABLEKS                       R35 R0 K6 ["Components"]
      245 GETTABLEKS                       R35 R35 K49 ["UIToolRegistry"]
      247 CALL                             R34 1 1
      248 GETIMPORT                        R35 K5 [require]
      250 GETTABLEKS                       R36 R0 K6 ["Components"]
      252 GETTABLEKS                       R36 R36 K50 ["DailyUsage"]
      254 GETTABLEKS                       R36 R36 K51 ["UsageLimitBanner"]
      256 CALL                             R35 1 1
      257 GETIMPORT                        R36 K5 [require]
      259 GETTABLEKS                       R37 R0 K6 ["Components"]
      261 GETTABLEKS                       R37 R37 K12 ["Contexts"]
      263 GETTABLEKS                       R37 R37 K52 ["WindowInputContext"]
      265 CALL                             R36 1 1
      266 GETIMPORT                        R37 K5 [require]
      268 GETTABLEKS                       R38 R0 K10 ["Util"]
      270 GETTABLEKS                       R38 R38 K53 ["getToggleGenerationInputFunc"]
      272 CALL                             R37 1 1
      273 GETIMPORT                        R38 K5 [require]
      275 GETTABLEKS                       R39 R0 K54 ["Hooks"]
      277 GETTABLEKS                       R39 R39 K55 ["useAssistantMode"]
      279 CALL                             R38 1 1
      280 GETIMPORT                        R39 K5 [require]
      282 GETTABLEKS                       R40 R0 K54 ["Hooks"]
      284 GETTABLEKS                       R40 R40 K56 ["useClearConversation"]
      286 CALL                             R39 1 1
      287 GETIMPORT                        R40 K5 [require]
      289 GETTABLEKS                       R41 R0 K54 ["Hooks"]
      291 GETTABLEKS                       R41 R41 K57 ["useCurrentAssistantMessageId"]
      293 CALL                             R40 1 1
      294 GETIMPORT                        R41 K5 [require]
      296 GETTABLEKS                       R42 R0 K54 ["Hooks"]
      298 GETTABLEKS                       R42 R42 K58 ["useCurrentThread"]
      300 CALL                             R41 1 1
      301 GETIMPORT                        R42 K5 [require]
      303 GETTABLEKS                       R43 R0 K54 ["Hooks"]
      305 GETTABLEKS                       R43 R43 K59 ["useEventConnection"]
      307 CALL                             R42 1 1
      308 GETIMPORT                        R43 K5 [require]
      310 GETTABLEKS                       R44 R0 K54 ["Hooks"]
      312 GETTABLEKS                       R44 R44 K60 ["usePromptHistory"]
      314 CALL                             R43 1 1
      315 GETIMPORT                        R44 K5 [require]
      317 GETTABLEKS                       R45 R0 K54 ["Hooks"]
      319 GETTABLEKS                       R45 R45 K61 ["useSendMessage"]
      321 CALL                             R44 1 1
      322 GETTABLEKS                       R45 R20 K62 ["InputDisabledReasons"]
      324 GETTABLEKS                       R46 R13 K63 ["IconButton"]
      326 GETTABLEKS                       R47 R13 K64 ["View"]
      328 GETTABLEKS                       R48 R13 K65 ["Utility"]
      330 GETTABLEKS                       R48 R48 K66 ["normalizeFontFace"]
      332 GETTABLEKS                       R49 R26 K67 ["createNextOrder"]
      334 GETTABLEKS                       R50 R25 K68 ["createElement"]
      336 DUPCLOSURE                       R51 K69 [PROTO_5]
      337 CAPTURE                          VAL R25
      338 CAPTURE                          VAL R31
      339 CAPTURE                          VAL R12
      340 CAPTURE                          VAL R6
      341 CAPTURE                          VAL R36
      342 CAPTURE                          VAL R42
      343 DUPCLOSURE                       R52 K70 [PROTO_14]
      344 CAPTURE                          VAL R13
      345 CAPTURE                          VAL R25
      346 CAPTURE                          VAL R50
      347 CAPTURE                          VAL R6
      348 CAPTURE                          VAL R48
      349 CAPTURE                          VAL R7
      350 DUPCLOSURE                       R53 K71 [PROTO_16]
      351 CAPTURE                          VAL R25
      352 CAPTURE                          VAL R31
      353 DUPCLOSURE                       R54 K72 [PROTO_17]
      354 CAPTURE                          VAL R50
      355 CAPTURE                          VAL R47
      356 CAPTURE                          VAL R46
      357 CAPTURE                          VAL R13
      358 CAPTURE                          VAL R30
      359 DUPCLOSURE                       R55 K73 [PROTO_52]
      360 CAPTURE                          VAL R25
      361 CAPTURE                          VAL R24
      362 CAPTURE                          VAL R20
      363 CAPTURE                          VAL R39
      364 CAPTURE                          VAL R28
      365 CAPTURE                          VAL R5
      366 CAPTURE                          VAL R21
      367 CAPTURE                          VAL R33
      368 CAPTURE                          VAL R16
      369 CAPTURE                          VAL R40
      370 CAPTURE                          VAL R41
      371 CAPTURE                          VAL R38
      372 CAPTURE                          VAL R53
      373 CAPTURE                          VAL R12
      374 CAPTURE                          VAL R8
      375 CAPTURE                          VAL R22
      376 CAPTURE                          VAL R18
      377 CAPTURE                          VAL R44
      378 CAPTURE                          VAL R37
      379 CAPTURE                          VAL R43
      380 CAPTURE                          VAL R51
      381 CAPTURE                          VAL R32
      382 CAPTURE                          VAL R34
      383 CAPTURE                          VAL R10
      384 CAPTURE                          VAL R7
      385 CAPTURE                          VAL R23
      386 CAPTURE                          VAL R9
      387 CAPTURE                          VAL R4
      388 CAPTURE                          VAL R45
      389 CAPTURE                          VAL R49
      390 CAPTURE                          VAL R14
      391 CAPTURE                          VAL R15
      392 CAPTURE                          VAL R50
      393 CAPTURE                          VAL R47
      394 CAPTURE                          VAL R3
      395 CAPTURE                          VAL R52
      396 CAPTURE                          VAL R17
      397 CAPTURE                          VAL R27
      398 CAPTURE                          VAL R1
      399 CAPTURE                          VAL R2
      400 CAPTURE                          VAL R54
      401 CAPTURE                          VAL R46
      402 CAPTURE                          VAL R13
      403 CAPTURE                          VAL R30
      404 CAPTURE                          VAL R35
      405 CAPTURE                          VAL R29
      406 CAPTURE                          VAL R19
      407 RETURN                           R55 1
