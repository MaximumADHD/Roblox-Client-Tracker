PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K4 [{["tag"] = "self-center auto-xy stroke-standard stroke-default radius-small bg-shift-300", ["LayoutOrder"]}]
        5 GETTABLEKS                       R4 R0 K3 ["LayoutOrder"]
        7 SETTABLEKS                       R4 R3 K3 ["LayoutOrder"]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K0 ["createElement"]
       12 GETUPVAL                         R5 2
       13 DUPTABLE                         R6 K7 [{["Text"], ["tag"] = "auto-xy padding-x-small padding-y-xsmall text-label-small content-default"}]
       14 GETTABLEKS                       R7 R0 K5 ["Text"]
       16 SETTABLEKS                       R7 R6 K5 ["Text"]
       18 CALL                             R4 2 -1
       19 CALL                             R1 -1 -1
       20 RETURN                           R1 -1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+6]
        1 LOADK                            R3 K0 ["\n"]
        2 LOADK                            R4 K1 [" "]
        3 NAMECALL                         R1 R0 K2 ["gsub"]
        5 CALL                             R1 3 1
        6 JUMPIF                           R1 ; [+1]
        7 LOADK                            R1 K3 [""]
        8 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fflagManageCollaboratorsSearchTermLengthLimit"]
        3 JUMPIFNOT                        R0 ; [+10]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["state"]
        7 GETTABLEKS                       R1 R1 K2 ["text"]
        9 LENGTH                           R0 R1
       10 LOADN                            R1 26
       11 JUMPIFNOTLT                      R1 R0 ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K3 ["props"]
       17 GETTABLEKS                       R0 R0 K4 ["onSearchRequested"]
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K1 ["state"]
       22 GETTABLEKS                       R1 R1 K2 ["text"]
       24 CALL                             R0 1 0
       25 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["state"]
        4 GETTABLEKS                       R1 R1 K1 ["lastDelay"]
        6 JUMPIFNOTEQ                      R0 R1 ; [+30]
        8 GETUPVAL                         R0 2
        9 JUMPIFEQKS                       R0 K2 [""] ; [+27]
       11 GETUPVAL                         R0 3
       12 JUMPIF                           R0 ; [+24]
       13 GETUPVAL                         R0 1
       14 GETTABLEKS                       R0 R0 K3 ["requestSearch"]
       16 CALL                             R0 0 0
       17 GETUPVAL                         R0 1
       18 GETTABLEKS                       R0 R0 K0 ["state"]
       20 GETTABLEKS                       R0 R0 K4 ["showDropdown"]
       22 JUMPIF                           R0 ; [+14]
       23 GETIMPORT                        R0 K6 [next]
       25 GETUPVAL                         R1 1
       26 GETTABLEKS                       R1 R1 K0 ["state"]
       28 GETTABLEKS                       R1 R1 K7 ["mergedItems"]
       30 CALL                             R0 1 1
       31 JUMPIFEQKNIL                     R0 ; [+5]
       33 GETUPVAL                         R0 1
       34 GETTABLEKS                       R0 R0 K4 ["showDropdown"]
       36 CALL                             R0 0 0
       37 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["Text"]
        2 JUMPIFNOT                        R2 ; [+7]
        3 LOADK                            R5 K1 ["\n"]
        4 LOADK                            R6 K2 [" "]
        5 NAMECALL                         R3 R2 K3 ["gsub"]
        7 CALL                             R3 3 1
        8 MOVE                             R1 R3
        9 JUMPIF                           R1 ; [+1]
       10 LOADK                            R1 K4 [""]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K5 ["textBoxRef"]
       14 GETTABLEKS                       R2 R2 K6 ["current"]
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K7 ["fflagManageCollaboratorsSearchTermLengthLimit"]
       19 JUMPIFNOT                        R3 ; [+6]
       20 LENGTH                           R4 R1
       21 LOADN                            R5 26
       22 JUMPIFLT                         R5 R4 ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 JUMPIFNOT                        R2 ; [+85]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K8 ["state"]
       30 GETTABLEKS                       R4 R4 K9 ["text"]
       32 JUMPIFNOTEQ                      R4 R1 ; [+8]
       34 GETUPVAL                         R4 0
       35 GETTABLEKS                       R4 R4 K8 ["state"]
       37 GETTABLEKS                       R4 R4 K10 ["isLengthExceeded"]
       39 JUMPIFEQ                         R4 R3 ; [+72]
       41 GETUPVAL                         R4 0
       42 DUPTABLE                         R6 K11 [{"text", "isLengthExceeded"}]
       43 SETTABLEKS                       R1 R6 K9 ["text"]
       45 SETTABLEKS                       R3 R6 K10 ["isLengthExceeded"]
       47 NAMECALL                         R4 R4 K12 ["setState"]
       49 CALL                             R4 2 0
       50 JUMPIFNOT                        R3 ; [+1]
       51 RETURN                           R0 0
       52 GETUPVAL                         R4 0
       53 GETTABLEKS                       R4 R4 K13 ["props"]
       55 GETTABLEKS                       R4 R4 K14 ["onTextChanged"]
       57 JUMPIFNOT                        R4 ; [+7]
       58 GETUPVAL                         R4 0
       59 GETTABLEKS                       R4 R4 K13 ["props"]
       61 GETTABLEKS                       R4 R4 K14 ["onTextChanged"]
       63 MOVE                             R5 R1
       64 CALL                             R4 1 0
       65 NEWTABLE                         R4 0 0
       67 GETUPVAL                         R5 0
       68 GETTABLEKS                       R5 R5 K8 ["state"]
       70 SETTABLEKS                       R4 R5 K15 ["lastDelay"]
       72 GETIMPORT                        R5 K17 [delay]
       74 LOADK                            R6 K18 [0.5]
       75 NEWCLOSURE                       R7 P0
       76 CAPTURE                          VAL R4
       77 CAPTURE                          UPVAL U0
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R3
       80 CALL                             R5 2 0
       81 GETUPVAL                         R5 2
       82 MOVE                             R7 R1
       83 GETTABLEKS                       R8 R2 K19 ["TextSize"]
       85 GETTABLEKS                       R9 R2 K20 ["Font"]
       87 GETIMPORT                        R10 K23 [Vector2.new]
       89 LOADN                            R11 0
       90 LOADK                            R12 K24 [Infinity]
       91 CALL                             R10 2 -1
       92 NAMECALL                         R5 R5 K25 ["GetTextSize"]
       94 CALL                             R5 -1 1
       95 GETTABLEKS                       R6 R5 K26 ["x"]
       97 GETTABLEKS                       R7 R2 K27 ["AbsoluteSize"]
       99 GETTABLEKS                       R7 R7 K26 ["x"]
      101 JUMPIFNOTLT                      R7 R6 ; [+6]
      103 GETIMPORT                        R6 K31 [Enum.TextXAlignment.Right]
      105 SETTABLEKS                       R6 R2 K29 ["TextXAlignment"]
      107 RETURN                           R0 0
      108 GETIMPORT                        R6 K33 [Enum.TextXAlignment.Left]
      110 SETTABLEKS                       R6 R2 K29 ["TextXAlignment"]
      112 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["textBoxRef"]
        3 GETTABLEKS                       R2 R2 K1 ["current"]
        5 GETUPVAL                         R3 0
        6 DUPTABLE                         R5 K4 [{["isFocused"] = True}]
        7 NAMECALL                         R3 R3 K5 ["setState"]
        9 CALL                             R3 2 0
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K6 ["props"]
       13 GETTABLEKS                       R3 R3 K7 ["onTextBoxFocused"]
       15 JUMPIFNOT                        R3 ; [+6]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K6 ["props"]
       19 GETTABLEKS                       R3 R3 K7 ["onTextBoxFocused"]
       21 CALL                             R3 0 0
       22 JUMPIF                           R0 ; [+3]
       23 NAMECALL                         R3 R2 K8 ["ReleaseFocus"]
       25 CALL                             R3 1 0
       26 GETIMPORT                        R3 K10 [next]
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K11 ["state"]
       31 GETTABLEKS                       R4 R4 K12 ["mergedItems"]
       33 CALL                             R3 1 1
       34 JUMPIFEQKNIL                     R3 ; [+5]
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K13 ["showDropdown"]
       39 CALL                             R3 0 0
       40 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+5]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["isUnmounting"]
        5 JUMPIFNOT                        R3 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R3 1
        8 DUPTABLE                         R5 K4 [{["isFocused"] = False, ["isContainerHovered"] = False}]
        9 NAMECALL                         R3 R3 K5 ["setState"]
       11 CALL                             R3 2 0
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K6 ["state"]
       15 GETTABLEKS                       R3 R3 K7 ["dropdownItem"]
       17 JUMPIF                           R3 ; [+4]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K8 ["hideDropdown"]
       21 CALL                             R3 0 0
       22 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["textBoxRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 GETUPVAL                         R1 0
        6 DUPTABLE                         R3 K4 [{["isFocused"] = True}]
        7 NAMECALL                         R1 R1 K5 ["setState"]
        9 CALL                             R1 2 0
       10 LOADK                            R1 K6 [""]
       11 SETTABLEKS                       R1 R0 K7 ["Text"]
       13 NAMECALL                         R1 R0 K8 ["CaptureFocus"]
       15 CALL                             R1 1 0
       16 GETIMPORT                        R1 K12 [Enum.TextXAlignment.Left]
       18 SETTABLEKS                       R1 R0 K10 ["TextXAlignment"]
       20 GETUPVAL                         R1 0
       21 GETTABLEKS                       R1 R1 K13 ["onClearButtonHoverEnded"]
       23 CALL                             R1 0 0
       24 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["OnItemClicked"]
        5 GETTABLEKS                       R2 R0 K2 ["Key"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K3 ["hideDropdown"]
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["isFocused"]
        5 JUMPIF                           R0 ; [+20]
        6 GETUPVAL                         R0 0
        7 DUPTABLE                         R2 K6 [{["showDropdown"] = False, ["dropdownItem"], ["isKeyHovered"] = False}]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K7 ["None"]
       11 SETTABLEKS                       R3 R2 K4 ["dropdownItem"]
       13 NAMECALL                         R0 R0 K8 ["setState"]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K0 ["state"]
       19 GETTABLEKS                       R0 R0 K9 ["isClearButtonHovered"]
       21 JUMPIFNOT                        R0 ; [+4]
       22 GETUPVAL                         R0 0
       23 GETTABLEKS                       R0 R0 K10 ["onClearButtonClicked"]
       25 CALL                             R0 0 0
       26 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K3 [{[1], ["isKeyHovered"] = True}]
        2 SETTABLEKS                       R0 R3 K0 ["dropdownItem"]
        4 NAMECALL                         R1 R1 K4 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["dropdownItem"]
        5 JUMPIFNOTEQ                      R1 R0 ; [+11]
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K4 [{["dropdownItem"], ["isKeyHovered"] = False}]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K5 ["None"]
       12 SETTABLEKS                       R4 R3 K1 ["dropdownItem"]
       14 NAMECALL                         R1 R1 K6 ["setState"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hover"]
        3 JUMPIFEQ                         R0 R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["Pressed"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+7]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K2 ["onKeyMouseEnter"]
       13 GETUPVAL                         R2 2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K3 ["Default"]
       19 JUMPIFNOTEQ                      R0 R1 ; [+6]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K4 ["onKeyMouseLeave"]
       24 GETUPVAL                         R2 2
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onKeyMouseEnter"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onKeyMouseLeave"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R4 R3 K1 ["Stylizer"]
        5 GETTABLEKS                       R5 R3 K2 ["IsGroupGame"]
        7 GETTABLEKS                       R6 R3 K3 ["Localization"]
        9 GETTABLEKS                       R7 R4 K4 ["searchBar"]
       11 GETUPVAL                         R8 0
       12 GETTABLEKS                       R8 R8 K5 ["state"]
       14 GETTABLEKS                       R8 R8 K6 ["dropdownItem"]
       16 GETTABLEKS                       R9 R3 K7 ["NoResultsText"]
       18 GETTABLEKS                       R10 R3 K8 ["HeaderHeight"]
       20 GETTABLEKS                       R11 R3 K9 ["ItemHeight"]
       22 GETTABLEKS                       R12 R7 K10 ["textPadding"]
       24 LOADNIL                          R13
       25 GETUPVAL                         R14 0
       26 GETTABLEKS                       R14 R14 K11 ["textBoxRef"]
       28 JUMPIFNOT                        R14 ; [+5]
       29 GETUPVAL                         R14 0
       30 GETTABLEKS                       R14 R14 K11 ["textBoxRef"]
       32 GETTABLEKS                       R14 R14 K12 ["current"]
       34 GETTABLEKS                       R15 R3 K13 ["Is17PlusGame"]
       36 JUMPIFNOT                        R14 ; [+19]
       37 GETTABLEKS                       R14 R14 K14 ["Parent"]
       39 GETTABLEKS                       R16 R14 K15 ["AbsolutePosition"]
       41 GETTABLEKS                       R17 R14 K16 ["AbsoluteSize"]
       43 ADD                              R18 R16 R17
       44 GETIMPORT                        R19 K19 [Rect.new]
       46 GETTABLEKS                       R20 R16 K20 ["X"]
       48 GETTABLEKS                       R21 R16 K21 ["Y"]
       50 GETTABLEKS                       R22 R18 K20 ["X"]
       52 GETTABLEKS                       R23 R18 K21 ["Y"]
       54 CALL                             R19 4 1
       55 MOVE                             R13 R19
       56 GETTABLEKS                       R17 R13 K22 ["Width"]
       58 GETTABLEKS                       R18 R7 K23 ["dropDown"]
       60 GETTABLEKS                       R18 R18 K24 ["item"]
       62 GETTABLEKS                       R18 R18 K25 ["offset"]
       64 SUB                              R16 R17 R18
       65 FASTCALL1                        TYPEOF R0 ; [+3]
       66 MOVE                             R18 R0
       67 GETIMPORT                        R17 K27 [typeof]
       69 CALL                             R17 1 1
       70 JUMPIFNOTEQKS                    R17 K28 ["string"] ; [+133]
       72 JUMPIFEQKS                       R0 K29 ["LoadingIndicator"] ; [+131]
       74 JUMPIFEQKS                       R0 K30 ["NoResults"] ; [+129]
       76 GETUPVAL                         R17 1
       77 JUMPIFNOT                        R17 ; [+16]
       78 GETUPVAL                         R17 2
       79 GETTABLEKS                       R17 R17 K31 ["createElement"]
       81 GETUPVAL                         R18 3
       82 DUPTABLE                         R19 K36 [{["Text"], ["tag"] = "auto-xy padding-x-large padding-y-medium text-caption-large content-emphasis", ["LayoutOrder"]}]
       83 LOADK                            R22 K37 ["CollaboratorTypes"]
       84 MOVE                             R23 R0
       85 NAMECALL                         R20 R6 K38 ["getText"]
       87 CALL                             R20 3 1
       88 SETTABLEKS                       R20 R19 K32 ["Text"]
       90 SETTABLEKS                       R1 R19 K35 ["LayoutOrder"]
       92 CALL                             R17 2 -1
       93 RETURN                           R17 -1
       94 GETUPVAL                         R17 4
       95 GETTABLEKS                       R17 R17 K31 ["createElement"]
       97 LOADK                            R18 K39 ["Frame"]
       98 DUPTABLE                         R19 K44 [{["Size"], ["BackgroundColor3"], ["LayoutOrder"], ["BorderSizePixel"] = 0}]
       99 GETIMPORT                        R20 K47 [UDim2.fromOffset]
      101 MOVE                             R21 R16
      102 MOVE                             R22 R10
      103 CALL                             R20 2 1
      104 SETTABLEKS                       R20 R19 K40 ["Size"]
      106 GETTABLEKS                       R20 R7 K23 ["dropDown"]
      108 GETTABLEKS                       R20 R20 K48 ["backgroundColor"]
      110 SETTABLEKS                       R20 R19 K41 ["BackgroundColor3"]
      112 SETTABLEKS                       R1 R19 K35 ["LayoutOrder"]
      114 DUPTABLE                         R20 K51 [{"CollabTypeText", "FriendsEditAccessText"}]
      115 GETUPVAL                         R21 4
      116 GETTABLEKS                       R21 R21 K31 ["createElement"]
      118 LOADK                            R22 K52 ["TextLabel"]
      119 GETUPVAL                         R23 5
      120 GETTABLEKS                       R23 R23 K53 ["Dictionary"]
      122 GETTABLEKS                       R23 R23 K54 ["join"]
      124 GETTABLEKS                       R24 R4 K4 ["searchBar"]
      126 GETTABLEKS                       R24 R24 K23 ["dropDown"]
      128 GETTABLEKS                       R24 R24 K55 ["collaboratorTypeText"]
      130 DUPTABLE                         R25 K60 [{["Text"], ["TextXAlignment"], ["Position"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      131 LOADK                            R28 K37 ["CollaboratorTypes"]
      132 MOVE                             R29 R0
      133 NAMECALL                         R26 R6 K38 ["getText"]
      135 CALL                             R26 3 1
      136 SETTABLEKS                       R26 R25 K32 ["Text"]
      138 GETIMPORT                        R26 K63 [Enum.TextXAlignment.Left]
      140 SETTABLEKS                       R26 R25 K56 ["TextXAlignment"]
      142 GETTABLEKS                       R26 R4 K4 ["searchBar"]
      144 GETTABLEKS                       R26 R26 K64 ["collabTypeTextPosition"]
      146 SETTABLEKS                       R26 R25 K57 ["Position"]
      148 CALL                             R23 2 -1
      149 CALL                             R21 -1 1
      150 SETTABLEKS                       R21 R20 K49 ["CollabTypeText"]
      152 JUMPIF                           R15 ; [+46]
      153 JUMPIF                           R5 ; [+45]
      154 GETUPVAL                         R22 6
      155 JUMPIFNOTEQ                      R0 R22 ; [+43]
      157 GETUPVAL                         R21 4
      158 GETTABLEKS                       R21 R21 K31 ["createElement"]
      160 LOADK                            R22 K52 ["TextLabel"]
      161 GETUPVAL                         R23 5
      162 GETTABLEKS                       R23 R23 K53 ["Dictionary"]
      164 GETTABLEKS                       R23 R23 K54 ["join"]
      166 GETTABLEKS                       R24 R4 K4 ["searchBar"]
      168 GETTABLEKS                       R24 R24 K23 ["dropDown"]
      170 GETTABLEKS                       R24 R24 K55 ["collaboratorTypeText"]
      172 DUPTABLE                         R25 K60 [{["Text"], ["TextXAlignment"], ["Position"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      173 GETUPVAL                         R27 7
      174 JUMPIFNOT                        R27 ; [+6]
      175 LOADK                            R28 K65 ["Description"]
      176 LOADK                            R29 K66 ["ConnectionsEditAccess"]
      177 NAMECALL                         R26 R6 K38 ["getText"]
      179 CALL                             R26 3 1
      180 JUMP                             ; [+5]
      181 LOADK                            R28 K65 ["Description"]
      182 LOADK                            R29 K67 ["FriendsEditAccess"]
      183 NAMECALL                         R26 R6 K38 ["getText"]
      185 CALL                             R26 3 1
      186 SETTABLEKS                       R26 R25 K32 ["Text"]
      188 GETIMPORT                        R26 K69 [Enum.TextXAlignment.Right]
      190 SETTABLEKS                       R26 R25 K56 ["TextXAlignment"]
      192 GETTABLEKS                       R26 R7 K70 ["friendsAccessTextPosition"]
      194 SETTABLEKS                       R26 R25 K57 ["Position"]
      196 CALL                             R23 2 -1
      197 CALL                             R21 -1 1
      198 JUMPIF                           R21 ; [+1]
      199 LOADNIL                          R21
      200 SETTABLEKS                       R21 R20 K50 ["FriendsEditAccessText"]
      202 CALL                             R17 3 -1
      203 RETURN                           R17 -1
      204 JUMPIFNOTEQKS                    R0 K30 ["NoResults"] ; [+55]
      206 GETUPVAL                         R17 4
      207 GETTABLEKS                       R17 R17 K31 ["createElement"]
      209 LOADK                            R18 K52 ["TextLabel"]
      210 GETUPVAL                         R19 5
      211 GETTABLEKS                       R19 R19 K53 ["Dictionary"]
      213 GETTABLEKS                       R19 R19 K54 ["join"]
      215 GETTABLEKS                       R20 R4 K71 ["fontStyle"]
      217 GETTABLEKS                       R20 R20 K72 ["Normal"]
      219 DUPTABLE                         R21 K75 [{["Size"], ["Text"], ["TextXAlignment"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["TextWrapped"] = True, ["LayoutOrder"]}]
      220 GETIMPORT                        R22 K47 [UDim2.fromOffset]
      222 MOVE                             R23 R16
      223 MOVE                             R24 R11
      224 CALL                             R22 2 1
      225 SETTABLEKS                       R22 R21 K40 ["Size"]
      227 SETTABLEKS                       R9 R21 K32 ["Text"]
      229 GETIMPORT                        R22 K63 [Enum.TextXAlignment.Left]
      231 SETTABLEKS                       R22 R21 K56 ["TextXAlignment"]
      233 GETTABLEKS                       R22 R7 K23 ["dropDown"]
      235 GETTABLEKS                       R22 R22 K48 ["backgroundColor"]
      237 SETTABLEKS                       R22 R21 K41 ["BackgroundColor3"]
      239 SETTABLEKS                       R1 R21 K35 ["LayoutOrder"]
      241 CALL                             R19 2 1
      242 DUPTABLE                         R20 K77 [{"Padding"}]
      243 GETUPVAL                         R21 4
      244 GETTABLEKS                       R21 R21 K31 ["createElement"]
      246 LOADK                            R22 K78 ["UIPadding"]
      247 DUPTABLE                         R23 K80 [{"PaddingLeft"}]
      248 GETIMPORT                        R24 K82 [UDim.new]
      250 LOADN                            R25 0
      251 MOVE                             R26 R12
      252 CALL                             R24 2 1
      253 SETTABLEKS                       R24 R23 K79 ["PaddingLeft"]
      255 CALL                             R21 2 1
      256 SETTABLEKS                       R21 R20 K76 ["Padding"]
      258 CALL                             R17 3 -1
      259 RETURN                           R17 -1
      260 JUMPIFNOTEQKS                    R0 K29 ["LoadingIndicator"] ; [+46]
      262 GETUPVAL                         R17 4
      263 GETTABLEKS                       R17 R17 K31 ["createElement"]
      265 LOADK                            R18 K39 ["Frame"]
      266 DUPTABLE                         R19 K83 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
      267 GETIMPORT                        R20 K47 [UDim2.fromOffset]
      269 MOVE                             R21 R16
      270 MOVE                             R22 R11
      271 CALL                             R20 2 1
      272 SETTABLEKS                       R20 R19 K40 ["Size"]
      274 GETTABLEKS                       R20 R7 K23 ["dropDown"]
      276 GETTABLEKS                       R20 R20 K48 ["backgroundColor"]
      278 SETTABLEKS                       R20 R19 K41 ["BackgroundColor3"]
      280 SETTABLEKS                       R1 R19 K35 ["LayoutOrder"]
      282 DUPTABLE                         R20 K84 [{"LoadingIndicator"}]
      283 GETUPVAL                         R21 4
      284 GETTABLEKS                       R21 R21 K31 ["createElement"]
      286 GETUPVAL                         R22 8
      287 DUPTABLE                         R23 K88 [{["AnchorPoint"], ["Position"], ["ZIndex"] = 3}]
      288 GETIMPORT                        R24 K90 [Vector2.new]
      290 LOADK                            R25 K91 [0.5]
      291 LOADK                            R26 K91 [0.5]
      292 CALL                             R24 2 1
      293 SETTABLEKS                       R24 R23 K85 ["AnchorPoint"]
      295 GETIMPORT                        R24 K93 [UDim2.fromScale]
      297 LOADK                            R25 K91 [0.5]
      298 LOADK                            R26 K91 [0.5]
      299 CALL                             R24 2 1
      300 SETTABLEKS                       R24 R23 K57 ["Position"]
      302 CALL                             R21 2 1
      303 SETTABLEKS                       R21 R20 K29 ["LoadingIndicator"]
      305 CALL                             R17 3 -1
      306 RETURN                           R17 -1
      307 GETTABLEKS                       R17 R0 K94 ["Key"]
      309 GETTABLEKS                       R18 R0 K95 ["IsFriend"]
      311 GETTABLEKS                       R20 R17 K96 ["Type"]
      313 GETUPVAL                         R21 9
      314 GETTABLEKS                       R21 R21 K97 ["UserSubjectKey"]
      316 JUMPIFEQ                         R20 R21 ; [+2]
      318 LOADB                            R19 0 +1
      319 LOADB                            R19 1
      320 GETTABLEKS                       R21 R17 K98 ["IsEligible"]
      322 NOT                              R20 R21
      323 MOVE                             R21 R20
      324 JUMPIFNOT                        R21 ; [+9]
      325 GETTABLEKS                       R21 R3 K13 ["Is17PlusGame"]
      327 JUMPIF                           R21 ; [+6]
      328 GETTABLEKS                       R22 R17 K99 ["ShowRestriction"]
      330 JUMPIFEQKB                       R22 TRUE ; [+2]
      332 LOADB                            R21 0 +1
      333 LOADB                            R21 1
      334 LOADNIL                          R22
      335 JUMPIFNOT                        R20 ; [+9]
      336 GETTABLEKS                       R22 R17 K100 ["EligibilityText"]
      338 JUMPIF                           R22 ; [+6]
      339 LOADK                            R25 K101 ["SearchBar"]
      340 LOADK                            R26 K102 ["UnknownError"]
      341 NAMECALL                         R23 R6 K38 ["getText"]
      343 CALL                             R23 3 1
      344 MOVE                             R22 R23
      345 JUMPIFNOT                        R18 ; [+3]
      346 GETTABLEKS                       R23 R7 K103 ["nameHeight"]
      348 JUMP                             ; [+1]
      349 MOVE                             R23 R11
      350 LOADB                            R24 0
      351 JUMPIFNOTEQ                      R8 R17 ; [+2]
      353 NOT                              R24 R20
      354 GETUPVAL                         R25 10
      355 GETTABLEKS                       R25 R25 K18 ["new"]
      357 CALL                             R25 0 1
      358 JUMPIFNOT                        R24 ; [+7]
      359 GETTABLEKS                       R26 R7 K23 ["dropDown"]
      361 GETTABLEKS                       R26 R26 K104 ["hovered"]
      363 GETTABLEKS                       R26 R26 K48 ["backgroundColor"]
      365 JUMPIF                           R26 ; [+4]
      366 GETTABLEKS                       R26 R7 K23 ["dropDown"]
      368 GETTABLEKS                       R26 R26 K48 ["backgroundColor"]
      370 GETUPVAL                         R27 1
      371 JUMPIFNOT                        R27 ; [+252]
      372 AND                              R27 R21 R19
      373 MOVE                             R28 R27
      374 JUMPIFNOT                        R28 ; [+6]
      375 GETTABLEKS                       R29 R17 K105 ["ShowCantInvite"]
      377 JUMPIFEQKB                       R29 TRUE ; [+2]
      379 LOADB                            R28 0 +1
      380 LOADB                            R28 1
      381 JUMPIFNOT                        R19 ; [+21]
      382 GETUPVAL                         R29 2
      383 GETTABLEKS                       R29 R29 K31 ["createElement"]
      385 GETUPVAL                         R30 11
      386 DUPTABLE                         R31 K108 [{"userId", "size", "LayoutOrder"}]
      387 GETTABLEKS                       R32 R17 K109 ["Id"]
      389 SETTABLEKS                       R32 R31 K106 ["userId"]
      391 GETUPVAL                         R32 12
      392 GETTABLEKS                       R32 R32 K110 ["XSmall"]
      394 SETTABLEKS                       R32 R31 K107 ["size"]
      396 NAMECALL                         R32 R25 K111 ["getNextOrder"]
      398 CALL                             R32 1 1
      399 SETTABLEKS                       R32 R31 K35 ["LayoutOrder"]
      401 CALL                             R29 2 1
      402 JUMP                             ; [+1]
      403 LOADNIL                          R29
      404 GETUPVAL                         R30 2
      405 GETTABLEKS                       R30 R30 K31 ["createElement"]
      407 GETUPVAL                         R31 13
      408 DUPTABLE                         R32 K115 [{["tag"] = "size-full-1800 auto-xy", ["LayoutOrder"], ["onActivated"], ["onStateChanged"]}]
      409 SETTABLEKS                       R1 R32 K35 ["LayoutOrder"]
      411 JUMPIF                           R20 ; [+2]
      412 MOVE                             R33 R2
      413 JUMP                             ; [+1]
      414 LOADNIL                          R33
      415 SETTABLEKS                       R33 R32 K113 ["onActivated"]
      417 GETUPVAL                         R34 14
      418 GETTABLEKS                       R34 R34 K116 ["fflagFixMCSearchWidgetErrors"]
      420 JUMPIFNOT                        R34 ; [+5]
      421 NEWCLOSURE                       R33 P0
      422 CAPTURE                          UPVAL U15
      423 CAPTURE                          UPVAL U0
      424 CAPTURE                          VAL R17
      425 JUMP                             ; [+1]
      426 LOADNIL                          R33
      427 SETTABLEKS                       R33 R32 K114 ["onStateChanged"]
      429 DUPTABLE                         R33 K119 [{"GrayOutBox", "ItemDetails"}]
      430 JUMPIFNOT                        R21 ; [+21]
      431 JUMPIF                           R28 ; [+20]
      432 GETUPVAL                         R34 2
      433 GETTABLEKS                       R34 R34 K31 ["createElement"]
      435 GETUPVAL                         R35 13
      436 DUPTABLE                         R36 K122 [{["backgroundStyle"], ["tag"] = "anchor-top-left size-full", ["LayoutOrder"]}]
      437 DUPTABLE                         R37 K126 [{["Color3"], ["Transparency"] = 0.63}]
      438 GETIMPORT                        R38 K127 [Color3.new]
      440 LOADN                            R39 0
      441 LOADN                            R40 0
      442 LOADN                            R41 0
      443 CALL                             R38 3 1
      444 SETTABLEKS                       R38 R37 K123 ["Color3"]
      446 SETTABLEKS                       R37 R36 K120 ["backgroundStyle"]
      448 SETTABLEKS                       R1 R36 K35 ["LayoutOrder"]
      450 CALL                             R34 2 1
      451 JUMP                             ; [+1]
      452 LOADNIL                          R34
      453 SETTABLEKS                       R34 R33 K117 ["GrayOutBox"]
      455 GETUPVAL                         R34 2
      456 GETTABLEKS                       R34 R34 K31 ["createElement"]
      458 GETUPVAL                         R35 13
      459 DUPTABLE                         R36 K129 [{["tag"] = "row gap-medium size-full padding-x-xxlarge padding-y-large", ["LayoutOrder"]}]
      460 SETTABLEKS                       R1 R36 K35 ["LayoutOrder"]
      462 DUPTABLE                         R37 K133 [{"Icon", "NamesAndFriendStatus", "Label"}]
      463 JUMPIFNOT                        R28 ; [+15]
      464 GETUPVAL                         R38 2
      465 GETTABLEKS                       R38 R38 K31 ["createElement"]
      467 GETUPVAL                         R39 13
      468 DUPTABLE                         R40 K136 [{["tag"] = "auto-xy", ["GroupTransparency"] = 0.5, ["LayoutOrder"]}]
      469 NAMECALL                         R41 R25 K111 ["getNextOrder"]
      471 CALL                             R41 1 1
      472 SETTABLEKS                       R41 R40 K35 ["LayoutOrder"]
      474 DUPTABLE                         R41 K138 [{"Avatar"}]
      475 SETTABLEKS                       R29 R41 K137 ["Avatar"]
      477 CALL                             R38 3 1
      478 JUMP                             ; [+19]
      479 JUMPIFNOT                        R19 ; [+2]
      480 MOVE                             R38 R29
      481 JUMP                             ; [+16]
      482 GETUPVAL                         R38 2
      483 GETTABLEKS                       R38 R38 K31 ["createElement"]
      485 GETUPVAL                         R39 13
      486 DUPTABLE                         R40 K140 [{["tag"] = "size-600-600 radius-small", ["LayoutOrder"]}]
      487 NAMECALL                         R41 R25 K111 ["getNextOrder"]
      489 CALL                             R41 1 1
      490 SETTABLEKS                       R41 R40 K35 ["LayoutOrder"]
      492 DUPTABLE                         R41 K141 [{"Icon"}]
      493 GETTABLEKS                       R42 R0 K130 ["Icon"]
      495 SETTABLEKS                       R42 R41 K130 ["Icon"]
      497 CALL                             R38 3 1
      498 SETTABLEKS                       R38 R37 K130 ["Icon"]
      500 GETUPVAL                         R38 2
      501 GETTABLEKS                       R38 R38 K31 ["createElement"]
      503 GETUPVAL                         R39 13
      504 DUPTABLE                         R40 K143 [{["tag"] = "col grow auto-y", ["GroupTransparency"], ["LayoutOrder"]}]
      505 JUMPIFNOT                        R28 ; [+2]
      506 LOADK                            R41 K91 [0.5]
      507 JUMP                             ; [+1]
      508 LOADNIL                          R41
      509 SETTABLEKS                       R41 R40 K135 ["GroupTransparency"]
      511 NAMECALL                         R41 R25 K111 ["getNextOrder"]
      513 CALL                             R41 1 1
      514 SETTABLEKS                       R41 R40 K35 ["LayoutOrder"]
      516 DUPTABLE                         R41 K146 [{"PrimaryName", "AtName"}]
      517 GETUPVAL                         R42 2
      518 GETTABLEKS                       R42 R42 K31 ["createElement"]
      520 GETUPVAL                         R43 3
      521 DUPTABLE                         R44 K148 [{["Text"], ["tag"] = "auto-xy text-body-large text-align-x-left content-emphasis", ["LayoutOrder"] = 1}]
      522 GETTABLEKS                       R46 R17 K149 ["DisplayName"]
      524 JUMPIFNOT                        R46 ; [+3]
      525 GETTABLEKS                       R45 R17 K149 ["DisplayName"]
      527 JUMP                             ; [+2]
      528 GETTABLEKS                       R45 R0 K150 ["Name"]
      530 SETTABLEKS                       R45 R44 K32 ["Text"]
      532 CALL                             R42 2 1
      533 SETTABLEKS                       R42 R41 K144 ["PrimaryName"]
      535 JUMPIFNOT                        R19 ; [+13]
      536 GETUPVAL                         R42 2
      537 GETTABLEKS                       R42 R42 K31 ["createElement"]
      539 GETUPVAL                         R43 3
      540 DUPTABLE                         R44 K153 [{["Text"], ["tag"] = "auto-xy text-body-large content-default", ["LayoutOrder"] = 2}]
      541 LOADK                            R46 K154 ["@"]
      542 GETTABLEKS                       R47 R0 K150 ["Name"]
      544 CONCAT                           R45 R46 R47
      545 SETTABLEKS                       R45 R44 K32 ["Text"]
      547 CALL                             R42 2 1
      548 JUMP                             ; [+1]
      549 LOADNIL                          R42
      550 SETTABLEKS                       R42 R41 K145 ["AtName"]
      552 CALL                             R38 3 1
      553 SETTABLEKS                       R38 R37 K131 ["NamesAndFriendStatus"]
      555 JUMPIFNOT                        R27 ; [+17]
      556 GETTABLEKS                       R39 R17 K105 ["ShowCantInvite"]
      558 JUMPIFNOT                        R39 ; [+14]
      559 GETUPVAL                         R38 2
      560 GETTABLEKS                       R38 R38 K31 ["createElement"]
      562 GETUPVAL                         R39 16
      563 DUPTABLE                         R40 K155 [{"Localization", "LayoutOrder"}]
      564 SETTABLEKS                       R6 R40 K3 ["Localization"]
      566 NAMECALL                         R41 R25 K111 ["getNextOrder"]
      568 CALL                             R41 1 1
      569 SETTABLEKS                       R41 R40 K35 ["LayoutOrder"]
      571 CALL                             R38 2 1
      572 JUMP                             ; [+44]
      573 JUMPIFNOT                        R27 ; [+14]
      574 GETUPVAL                         R38 2
      575 GETTABLEKS                       R38 R38 K31 ["createElement"]
      577 GETUPVAL                         R39 17
      578 DUPTABLE                         R40 K156 [{"Text", "LayoutOrder"}]
      579 SETTABLEKS                       R22 R40 K32 ["Text"]
      581 NAMECALL                         R41 R25 K111 ["getNextOrder"]
      583 CALL                             R41 1 1
      584 SETTABLEKS                       R41 R40 K35 ["LayoutOrder"]
      586 CALL                             R38 2 1
      587 JUMP                             ; [+29]
      588 JUMPIFNOT                        R18 ; [+27]
      589 GETUPVAL                         R38 2
      590 GETTABLEKS                       R38 R38 K31 ["createElement"]
      592 GETUPVAL                         R39 17
      593 DUPTABLE                         R40 K156 [{"Text", "LayoutOrder"}]
      594 GETUPVAL                         R42 7
      595 JUMPIFNOT                        R42 ; [+6]
      596 LOADK                            R43 K101 ["SearchBar"]
      597 LOADK                            R44 K157 ["ConnectionLabel"]
      598 NAMECALL                         R41 R6 K38 ["getText"]
      600 CALL                             R41 3 1
      601 JUMP                             ; [+5]
      602 LOADK                            R43 K101 ["SearchBar"]
      603 LOADK                            R44 K158 ["FriendLabel"]
      604 NAMECALL                         R41 R6 K38 ["getText"]
      606 CALL                             R41 3 1
      607 SETTABLEKS                       R41 R40 K32 ["Text"]
      609 NAMECALL                         R41 R25 K111 ["getNextOrder"]
      611 CALL                             R41 1 1
      612 SETTABLEKS                       R41 R40 K35 ["LayoutOrder"]
      614 CALL                             R38 2 1
      615 JUMP                             ; [+1]
      616 LOADNIL                          R38
      617 SETTABLEKS                       R38 R37 K132 ["Label"]
      619 CALL                             R34 3 1
      620 SETTABLEKS                       R34 R33 K118 ["ItemDetails"]
      622 CALL                             R30 3 -1
      623 RETURN                           R30 -1
      624 GETUPVAL                         R27 4
      625 GETTABLEKS                       R27 R27 K31 ["createElement"]
      627 LOADK                            R28 K159 ["ImageButton"]
      628 NEWTABLE                         R29 16 0
      630 GETIMPORT                        R30 K47 [UDim2.fromOffset]
      632 MOVE                             R31 R16
      633 MOVE                             R32 R11
      634 CALL                             R30 2 1
      635 SETTABLEKS                       R30 R29 K40 ["Size"]
      637 SETTABLEKS                       R26 R29 K41 ["BackgroundColor3"]
      639 LOADN                            R30 0
      640 SETTABLEKS                       R30 R29 K42 ["BorderSizePixel"]
      642 SETTABLEKS                       R1 R29 K35 ["LayoutOrder"]
      644 LOADB                            R30 0
      645 SETTABLEKS                       R30 R29 K160 ["AutoButtonColor"]
      647 NOT                              R30 R20
      648 SETTABLEKS                       R30 R29 K161 ["Active"]
      650 GETUPVAL                         R30 4
      651 GETTABLEKS                       R30 R30 K162 ["Event"]
      653 GETTABLEKS                       R30 R30 K163 ["Activated"]
      655 JUMPIF                           R20 ; [+2]
      656 MOVE                             R31 R2
      657 JUMP                             ; [+1]
      658 LOADNIL                          R31
      659 SETTABLE                         R31 R29 R30
      660 GETUPVAL                         R30 4
      661 GETTABLEKS                       R30 R30 K162 ["Event"]
      663 GETTABLEKS                       R30 R30 K164 ["MouseEnter"]
      665 NEWCLOSURE                       R31 P1
      666 CAPTURE                          UPVAL U0
      667 CAPTURE                          VAL R17
      668 SETTABLE                         R31 R29 R30
      669 GETUPVAL                         R30 4
      670 GETTABLEKS                       R30 R30 K162 ["Event"]
      672 GETTABLEKS                       R30 R30 K165 ["MouseLeave"]
      674 NEWCLOSURE                       R31 P2
      675 CAPTURE                          UPVAL U0
      676 CAPTURE                          VAL R17
      677 SETTABLE                         R31 R29 R30
      678 NEWTABLE                         R30 1 1
      680 JUMPIFNOT                        R21 ; [+23]
      681 GETUPVAL                         R32 4
      682 GETTABLEKS                       R32 R32 K31 ["createElement"]
      684 LOADK                            R33 K39 ["Frame"]
      685 DUPTABLE                         R34 K167 [{["AnchorPoint"], ["Size"], ["BackgroundTransparency"] = 0.75, ["LayoutOrder"]}]
      686 GETIMPORT                        R35 K90 [Vector2.new]
      688 LOADN                            R36 0
      689 LOADN                            R37 0
      690 CALL                             R35 2 1
      691 SETTABLEKS                       R35 R34 K85 ["AnchorPoint"]
      693 GETIMPORT                        R35 K47 [UDim2.fromOffset]
      695 MOVE                             R36 R16
      696 MOVE                             R37 R11
      697 CALL                             R35 2 1
      698 SETTABLEKS                       R35 R34 K40 ["Size"]
      700 SETTABLEKS                       R1 R34 K35 ["LayoutOrder"]
      702 CALL                             R32 2 1
      703 JUMP                             ; [+1]
      704 LOADNIL                          R32
      705 SETTABLEKS                       R32 R30 K117 ["GrayOutBox"]
      707 GETUPVAL                         R31 4
      708 GETTABLEKS                       R31 R31 K31 ["createElement"]
      710 GETUPVAL                         R32 18
      711 DUPTABLE                         R33 K168 [{["LayoutOrder"], ["BackgroundTransparency"] = 1}]
      712 SETTABLEKS                       R1 R33 K35 ["LayoutOrder"]
      714 DUPTABLE                         R34 K172 [{"IconFrame", "NameAndFriendStatus", "RestrictionLabel"}]
      715 GETUPVAL                         R35 4
      716 GETTABLEKS                       R35 R35 K31 ["createElement"]
      718 LOADK                            R36 K39 ["Frame"]
      719 DUPTABLE                         R37 K173 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
      720 NAMECALL                         R38 R25 K111 ["getNextOrder"]
      722 CALL                             R38 1 1
      723 SETTABLEKS                       R38 R37 K35 ["LayoutOrder"]
      725 GETIMPORT                        R38 K47 [UDim2.fromOffset]
      727 MOVE                             R39 R11
      728 MOVE                             R40 R11
      729 CALL                             R38 2 1
      730 SETTABLEKS                       R38 R37 K40 ["Size"]
      732 DUPTABLE                         R38 K175 [{"SmallIcon", "Padding"}]
      733 GETUPVAL                         R39 4
      734 GETTABLEKS                       R39 R39 K31 ["createElement"]
      736 LOADK                            R40 K39 ["Frame"]
      737 DUPTABLE                         R41 K176 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      738 GETIMPORT                        R42 K90 [Vector2.new]
      740 LOADK                            R43 K91 [0.5]
      741 LOADK                            R44 K91 [0.5]
      742 CALL                             R42 2 1
      743 SETTABLEKS                       R42 R41 K85 ["AnchorPoint"]
      745 GETIMPORT                        R42 K93 [UDim2.fromScale]
      747 LOADK                            R43 K91 [0.5]
      748 LOADK                            R44 K91 [0.5]
      749 CALL                             R42 2 1
      750 SETTABLEKS                       R42 R41 K57 ["Position"]
      752 GETIMPORT                        R42 K47 [UDim2.fromOffset]
      754 GETTABLEKS                       R43 R7 K177 ["thumbnailSize"]
      756 GETTABLEKS                       R44 R7 K177 ["thumbnailSize"]
      758 CALL                             R42 2 1
      759 SETTABLEKS                       R42 R41 K40 ["Size"]
      761 SETTABLEKS                       R26 R41 K41 ["BackgroundColor3"]
      763 DUPTABLE                         R42 K141 [{"Icon"}]
      764 GETTABLEKS                       R43 R0 K130 ["Icon"]
      766 SETTABLEKS                       R43 R42 K130 ["Icon"]
      768 CALL                             R39 3 1
      769 SETTABLEKS                       R39 R38 K174 ["SmallIcon"]
      771 GETUPVAL                         R39 4
      772 GETTABLEKS                       R39 R39 K31 ["createElement"]
      774 LOADK                            R40 K78 ["UIPadding"]
      775 DUPTABLE                         R41 K80 [{"PaddingLeft"}]
      776 GETIMPORT                        R42 K82 [UDim.new]
      778 LOADN                            R43 0
      779 GETTABLEKS                       R44 R7 K178 ["thumbnailPaddingLeft"]
      781 CALL                             R42 2 1
      782 SETTABLEKS                       R42 R41 K79 ["PaddingLeft"]
      784 CALL                             R39 2 1
      785 SETTABLEKS                       R39 R38 K76 ["Padding"]
      787 CALL                             R35 3 1
      788 SETTABLEKS                       R35 R34 K169 ["IconFrame"]
      790 GETUPVAL                         R35 4
      791 GETTABLEKS                       R35 R35 K31 ["createElement"]
      793 LOADK                            R36 K39 ["Frame"]
      794 DUPTABLE                         R37 K179 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
      795 NAMECALL                         R38 R25 K111 ["getNextOrder"]
      797 CALL                             R38 1 1
      798 SETTABLEKS                       R38 R37 K35 ["LayoutOrder"]
      800 GETIMPORT                        R38 K180 [UDim2.new]
      802 LOADN                            R39 0
      803 GETTABLEKS                       R40 R7 K181 ["nameLabelWidth"]
      805 LOADN                            R41 1
      806 LOADN                            R42 0
      807 CALL                             R38 4 1
      808 SETTABLEKS                       R38 R37 K40 ["Size"]
      810 DUPTABLE                         R38 K185 [{"Layout", "TextFrame", "FriendFrame"}]
      811 GETUPVAL                         R39 4
      812 GETTABLEKS                       R39 R39 K31 ["createElement"]
      814 LOADK                            R40 K186 ["UIListLayout"]
      815 DUPTABLE                         R41 K189 [{"FillDirection", "SortOrder", "Padding"}]
      816 GETIMPORT                        R42 K191 [Enum.FillDirection.Vertical]
      818 SETTABLEKS                       R42 R41 K187 ["FillDirection"]
      820 GETIMPORT                        R42 K192 [Enum.SortOrder.LayoutOrder]
      822 SETTABLEKS                       R42 R41 K188 ["SortOrder"]
      824 GETIMPORT                        R42 K82 [UDim.new]
      826 LOADN                            R43 0
      827 LOADN                            R44 0
      828 CALL                             R42 2 1
      829 SETTABLEKS                       R42 R41 K76 ["Padding"]
      831 CALL                             R39 2 1
      832 SETTABLEKS                       R39 R38 K182 ["Layout"]
      834 GETUPVAL                         R39 4
      835 GETTABLEKS                       R39 R39 K31 ["createElement"]
      837 LOADK                            R40 K52 ["TextLabel"]
      838 GETUPVAL                         R41 5
      839 GETTABLEKS                       R41 R41 K53 ["Dictionary"]
      841 GETTABLEKS                       R41 R41 K54 ["join"]
      843 GETTABLEKS                       R42 R4 K71 ["fontStyle"]
      845 GETTABLEKS                       R42 R42 K72 ["Normal"]
      847 DUPTABLE                         R43 K196 [{["Size"], ["Text"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["ClipsDescendants"] = True, ["LayoutOrder"] = 1, ["BorderSizePixel"] = 0}]
      848 GETIMPORT                        R44 K47 [UDim2.fromOffset]
      850 GETTABLEKS                       R45 R7 K181 ["nameLabelWidth"]
      852 MOVE                             R46 R23
      853 CALL                             R44 2 1
      854 SETTABLEKS                       R44 R43 K40 ["Size"]
      856 GETTABLEKS                       R44 R0 K150 ["Name"]
      858 SETTABLEKS                       R44 R43 K32 ["Text"]
      860 GETIMPORT                        R44 K63 [Enum.TextXAlignment.Left]
      862 SETTABLEKS                       R44 R43 K56 ["TextXAlignment"]
      864 GETIMPORT                        R44 K198 [Enum.TextYAlignment.Center]
      866 SETTABLEKS                       R44 R43 K193 ["TextYAlignment"]
      868 JUMPIFNOT                        R24 ; [+7]
      869 GETTABLEKS                       R44 R7 K23 ["dropDown"]
      871 GETTABLEKS                       R44 R44 K104 ["hovered"]
      873 GETTABLEKS                       R44 R44 K199 ["displayText"]
      875 JUMPIF                           R44 ; [+4]
      876 GETTABLEKS                       R44 R7 K23 ["dropDown"]
      878 GETTABLEKS                       R44 R44 K199 ["displayText"]
      880 SETTABLEKS                       R44 R43 K194 ["TextColor3"]
      882 CALL                             R41 2 1
      883 DUPTABLE                         R42 K77 [{"Padding"}]
      884 GETUPVAL                         R43 4
      885 GETTABLEKS                       R43 R43 K31 ["createElement"]
      887 LOADK                            R44 K78 ["UIPadding"]
      888 DUPTABLE                         R45 K80 [{"PaddingLeft"}]
      889 GETIMPORT                        R46 K82 [UDim.new]
      891 LOADN                            R47 0
      892 GETTABLEKS                       R48 R7 K200 ["renderItemTextPadding"]
      894 CALL                             R46 2 1
      895 SETTABLEKS                       R46 R45 K79 ["PaddingLeft"]
      897 CALL                             R43 2 1
      898 SETTABLEKS                       R43 R42 K76 ["Padding"]
      900 CALL                             R39 3 1
      901 SETTABLEKS                       R39 R38 K183 ["TextFrame"]
      903 JUMPIFNOT                        R18 ; [+144]
      904 GETUPVAL                         R39 4
      905 GETTABLEKS                       R39 R39 K31 ["createElement"]
      907 GETUPVAL                         R40 18
      908 DUPTABLE                         R41 K201 [{["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1}]
      909 DUPTABLE                         R42 K204 [{"Padding", "FriendImageLabel", "FriendTextLabel"}]
      910 GETUPVAL                         R43 4
      911 GETTABLEKS                       R43 R43 K31 ["createElement"]
      913 LOADK                            R44 K78 ["UIPadding"]
      914 DUPTABLE                         R45 K206 [{"PaddingLeft", "PaddingBottom"}]
      915 GETIMPORT                        R46 K82 [UDim.new]
      917 LOADN                            R47 0
      918 GETTABLEKS                       R48 R7 K200 ["renderItemTextPadding"]
      920 CALL                             R46 2 1
      921 SETTABLEKS                       R46 R45 K79 ["PaddingLeft"]
      923 GETIMPORT                        R46 K82 [UDim.new]
      925 LOADN                            R47 0
      926 GETTABLEKS                       R48 R7 K200 ["renderItemTextPadding"]
      928 CALL                             R46 2 1
      929 SETTABLEKS                       R46 R45 K205 ["PaddingBottom"]
      931 CALL                             R43 2 1
      932 SETTABLEKS                       R43 R42 K76 ["Padding"]
      934 GETUPVAL                         R43 4
      935 GETTABLEKS                       R43 R43 K31 ["createElement"]
      937 LOADK                            R44 K207 ["ImageLabel"]
      938 DUPTABLE                         R45 K209 [{["Size"], ["Image"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      939 GETIMPORT                        R46 K47 [UDim2.fromOffset]
      941 GETTABLEKS                       R47 R7 K210 ["friendIcon"]
      943 GETTABLEKS                       R47 R47 K22 ["Width"]
      945 GETTABLEKS                       R48 R7 K210 ["friendIcon"]
      947 GETTABLEKS                       R48 R48 K211 ["Height"]
      949 CALL                             R46 2 1
      950 SETTABLEKS                       R46 R45 K40 ["Size"]
      952 GETTABLEKS                       R46 R7 K210 ["friendIcon"]
      954 GETTABLEKS                       R46 R46 K208 ["Image"]
      956 SETTABLEKS                       R46 R45 K208 ["Image"]
      958 CALL                             R43 2 1
      959 SETTABLEKS                       R43 R42 K202 ["FriendImageLabel"]
      961 GETUPVAL                         R43 4
      962 GETTABLEKS                       R43 R43 K31 ["createElement"]
      964 LOADK                            R44 K52 ["TextLabel"]
      965 GETUPVAL                         R45 5
      966 GETTABLEKS                       R45 R45 K53 ["Dictionary"]
      968 GETTABLEKS                       R45 R45 K54 ["join"]
      970 GETTABLEKS                       R46 R4 K71 ["fontStyle"]
      972 GETTABLEKS                       R46 R46 K212 ["Subtext"]
      974 DUPTABLE                         R47 K214 [{["Size"], ["AutomaticSize"], ["Text"], ["TextXAlignment"], ["TextColor3"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["BorderSizePixel"] = 0}]
      975 GETIMPORT                        R48 K180 [UDim2.new]
      977 LOADN                            R49 1
      978 LOADN                            R50 0
      979 LOADN                            R51 0
      980 GETTABLEKS                       R52 R7 K210 ["friendIcon"]
      982 GETTABLEKS                       R52 R52 K215 ["LabelHeight"]
      984 CALL                             R48 4 1
      985 SETTABLEKS                       R48 R47 K40 ["Size"]
      987 GETIMPORT                        R48 K216 [Enum.AutomaticSize.X]
      989 SETTABLEKS                       R48 R47 K213 ["AutomaticSize"]
      991 GETUPVAL                         R49 7
      992 JUMPIFNOT                        R49 ; [+6]
      993 LOADK                            R50 K101 ["SearchBar"]
      994 LOADK                            R51 K157 ["ConnectionLabel"]
      995 NAMECALL                         R48 R6 K38 ["getText"]
      997 CALL                             R48 3 1
      998 JUMP                             ; [+5]
      999 LOADK                            R50 K101 ["SearchBar"]
     1000 LOADK                            R51 K158 ["FriendLabel"]
     1001 NAMECALL                         R48 R6 K38 ["getText"]
     1003 CALL                             R48 3 1
     1004 SETTABLEKS                       R48 R47 K32 ["Text"]
     1006 GETIMPORT                        R48 K63 [Enum.TextXAlignment.Left]
     1008 SETTABLEKS                       R48 R47 K56 ["TextXAlignment"]
     1010 JUMPIFNOT                        R24 ; [+7]
     1011 GETTABLEKS                       R48 R7 K23 ["dropDown"]
     1013 GETTABLEKS                       R48 R48 K104 ["hovered"]
     1015 GETTABLEKS                       R48 R48 K199 ["displayText"]
     1017 JUMPIF                           R48 ; [+4]
     1018 GETTABLEKS                       R48 R7 K23 ["dropDown"]
     1020 GETTABLEKS                       R48 R48 K199 ["displayText"]
     1022 SETTABLEKS                       R48 R47 K194 ["TextColor3"]
     1024 CALL                             R45 2 1
     1025 DUPTABLE                         R46 K77 [{"Padding"}]
     1026 GETUPVAL                         R47 4
     1027 GETTABLEKS                       R47 R47 K31 ["createElement"]
     1029 LOADK                            R48 K78 ["UIPadding"]
     1030 DUPTABLE                         R49 K80 [{"PaddingLeft"}]
     1031 GETIMPORT                        R50 K82 [UDim.new]
     1033 LOADN                            R51 0
     1034 GETTABLEKS                       R53 R7 K200 ["renderItemTextPadding"]
     1036 DIVK                             R52 R53 K152 [2]
     1037 CALL                             R50 2 1
     1038 SETTABLEKS                       R50 R49 K79 ["PaddingLeft"]
     1040 CALL                             R47 2 1
     1041 SETTABLEKS                       R47 R46 K76 ["Padding"]
     1043 CALL                             R43 3 1
     1044 SETTABLEKS                       R43 R42 K203 ["FriendTextLabel"]
     1046 CALL                             R39 3 1
     1047 JUMP                             ; [+1]
     1048 LOADNIL                          R39
     1049 SETTABLEKS                       R39 R38 K184 ["FriendFrame"]
     1051 CALL                             R35 3 1
     1052 SETTABLEKS                       R35 R34 K170 ["NameAndFriendStatus"]
     1054 JUMPIFNOT                        R21 ; [+53]
     1055 JUMPIFNOT                        R19 ; [+52]
     1056 GETUPVAL                         R35 4
     1057 GETTABLEKS                       R35 R35 K31 ["createElement"]
     1059 LOADK                            R36 K52 ["TextLabel"]
     1060 GETUPVAL                         R37 5
     1061 GETTABLEKS                       R37 R37 K53 ["Dictionary"]
     1063 GETTABLEKS                       R37 R37 K54 ["join"]
     1065 GETTABLEKS                       R38 R4 K71 ["fontStyle"]
     1067 GETTABLEKS                       R38 R38 K72 ["Normal"]
     1069 DUPTABLE                         R39 K217 [{["Size"], ["Text"], ["TextXAlignment"], ["TextColor3"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["BorderSizePixel"] = 0}]
     1070 GETIMPORT                        R40 K47 [UDim2.fromOffset]
     1072 GETTABLEKS                       R41 R7 K23 ["dropDown"]
     1074 GETTABLEKS                       R41 R41 K218 ["eligibilityLabelWidth"]
     1076 MOVE                             R42 R11
     1077 CALL                             R40 2 1
     1078 SETTABLEKS                       R40 R39 K40 ["Size"]
     1080 SETTABLEKS                       R22 R39 K32 ["Text"]
     1082 GETIMPORT                        R40 K63 [Enum.TextXAlignment.Left]
     1084 SETTABLEKS                       R40 R39 K56 ["TextXAlignment"]
     1086 JUMPIFNOT                        R24 ; [+7]
     1087 GETTABLEKS                       R40 R7 K23 ["dropDown"]
     1089 GETTABLEKS                       R40 R40 K104 ["hovered"]
     1091 GETTABLEKS                       R40 R40 K199 ["displayText"]
     1093 JUMPIF                           R40 ; [+4]
     1094 GETTABLEKS                       R40 R7 K23 ["dropDown"]
     1096 GETTABLEKS                       R40 R40 K199 ["displayText"]
     1098 SETTABLEKS                       R40 R39 K194 ["TextColor3"]
     1100 NAMECALL                         R40 R25 K111 ["getNextOrder"]
     1102 CALL                             R40 1 1
     1103 SETTABLEKS                       R40 R39 K35 ["LayoutOrder"]
     1105 CALL                             R37 2 -1
     1106 CALL                             R35 -1 1
     1107 JUMP                             ; [+1]
     1108 LOADNIL                          R35
     1109 SETTABLEKS                       R35 R34 K171 ["RestrictionLabel"]
     1111 CALL                             R31 3 -1
     1112 SETLIST                          R30 R31 -1 [1]
     1114 CALL                             R27 3 -1
     1115 RETURN                           R27 -1

PROTO_21:
        0 DUPTABLE                         R1 K14 [{[1] = "", ["isFocused"] = False, ["isContainerHovered"] = False, ["isClearButtonHovered"] = False, ["isKeyHovered"] = False, ["isLengthExceeded"], ["showDropdown"] = False, ["dropdownItem"] = , ["lastDelay"], ["lastResults"], ["mergedItems"]}]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K15 ["fflagManageCollaboratorsSearchTermLengthLimit"]
        4 JUMPIFNOT                        R3 ; [+2]
        5 LOADB                            R2 0
        6 JUMP                             ; [+1]
        7 LOADNIL                          R2
        8 SETTABLEKS                       R2 R1 K7 ["isLengthExceeded"]
       10 NEWTABLE                         R2 0 0
       12 SETTABLEKS                       R2 R1 K11 ["lastDelay"]
       14 NEWTABLE                         R2 0 0
       16 SETTABLEKS                       R2 R1 K12 ["lastResults"]
       18 NEWTABLE                         R2 0 0
       20 SETTABLEKS                       R2 R1 K13 ["mergedItems"]
       22 SETTABLEKS                       R1 R0 K16 ["state"]
       24 GETUPVAL                         R1 1
       25 GETTABLEKS                       R1 R1 K17 ["createRef"]
       27 CALL                             R1 0 1
       28 SETTABLEKS                       R1 R0 K18 ["textBoxRef"]
       30 NEWCLOSURE                       R1 P0
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          VAL R0
       33 SETTABLEKS                       R1 R0 K19 ["requestSearch"]
       35 NEWCLOSURE                       R1 P1
       36 CAPTURE                          VAL R0
       37 SETTABLEKS                       R1 R0 K20 ["onContainerHovered"]
       39 NEWCLOSURE                       R1 P2
       40 CAPTURE                          VAL R0
       41 SETTABLEKS                       R1 R0 K21 ["onContainerHoverEnded"]
       43 NEWCLOSURE                       R1 P3
       44 CAPTURE                          VAL R0
       45 CAPTURE                          UPVAL U0
       46 CAPTURE                          UPVAL U2
       47 SETTABLEKS                       R1 R0 K22 ["onTextChanged"]
       49 NEWCLOSURE                       R1 P4
       50 CAPTURE                          VAL R0
       51 SETTABLEKS                       R1 R0 K23 ["onTextBoxFocused"]
       53 NEWCLOSURE                       R1 P5
       54 CAPTURE                          UPVAL U3
       55 CAPTURE                          VAL R0
       56 SETTABLEKS                       R1 R0 K24 ["onTextBoxFocusLost"]
       58 NEWCLOSURE                       R1 P6
       59 CAPTURE                          VAL R0
       60 SETTABLEKS                       R1 R0 K25 ["onClearButtonHovered"]
       62 NEWCLOSURE                       R1 P7
       63 CAPTURE                          VAL R0
       64 SETTABLEKS                       R1 R0 K26 ["onClearButtonHoverEnded"]
       66 NEWCLOSURE                       R1 P8
       67 CAPTURE                          VAL R0
       68 SETTABLEKS                       R1 R0 K27 ["onClearButtonClicked"]
       70 NEWCLOSURE                       R1 P9
       71 CAPTURE                          VAL R0
       72 SETTABLEKS                       R1 R0 K28 ["onItemClicked"]
       74 NEWCLOSURE                       R1 P10
       75 CAPTURE                          VAL R0
       76 SETTABLEKS                       R1 R0 K8 ["showDropdown"]
       78 NEWCLOSURE                       R1 P11
       79 CAPTURE                          VAL R0
       80 CAPTURE                          UPVAL U1
       81 SETTABLEKS                       R1 R0 K29 ["hideDropdown"]
       83 NEWCLOSURE                       R1 P12
       84 CAPTURE                          VAL R0
       85 SETTABLEKS                       R1 R0 K30 ["onKeyMouseEnter"]
       87 NEWCLOSURE                       R1 P13
       88 CAPTURE                          VAL R0
       89 CAPTURE                          UPVAL U1
       90 SETTABLEKS                       R1 R0 K31 ["onKeyMouseLeave"]
       92 NEWCLOSURE                       R1 P14
       93 CAPTURE                          VAL R0
       94 CAPTURE                          UPVAL U4
       95 CAPTURE                          UPVAL U5
       96 CAPTURE                          UPVAL U6
       97 CAPTURE                          UPVAL U1
       98 CAPTURE                          UPVAL U7
       99 CAPTURE                          UPVAL U8
      100 CAPTURE                          UPVAL U9
      101 CAPTURE                          UPVAL U10
      102 CAPTURE                          UPVAL U11
      103 CAPTURE                          UPVAL U12
      104 CAPTURE                          UPVAL U13
      105 CAPTURE                          UPVAL U14
      106 CAPTURE                          UPVAL U15
      107 CAPTURE                          UPVAL U0
      108 CAPTURE                          UPVAL U16
      109 CAPTURE                          UPVAL U17
      110 CAPTURE                          UPVAL U18
      111 CAPTURE                          UPVAL U19
      112 SETTABLEKS                       R1 R0 K32 ["onRenderItem"]
      114 GETTABLEKS                       R1 R0 K33 ["props"]
      116 GETTABLEKS                       R1 R1 K22 ["onTextChanged"]
      118 JUMPIFNOT                        R1 ; [+6]
      119 GETTABLEKS                       R1 R0 K33 ["props"]
      121 GETTABLEKS                       R1 R1 K22 ["onTextChanged"]
      123 LOADK                            R2 K1 [""]
      124 CALL                             R1 1 0
      125 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 GETTABLEKS                       R3 R3 K0 ["LayoutOrder"]
        4 GETUPVAL                         R5 0
        5 GETTABLE                         R4 R5 R1
        6 GETTABLEKS                       R4 R4 K0 ["LayoutOrder"]
        8 JUMPIFLT                         R3 R4 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 RETURN                           R2 1

PROTO_23:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K1 [next]
        4 MOVE                             R4 R1
        5 CALL                             R3 1 1
        6 JUMPIFNOTEQKNIL                  R3 ; [+20]
        8 GETTABLEKS                       R3 R0 K2 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["LoadingMore"]
       12 JUMPIF                           R3 ; [+64]
       13 GETTABLEKS                       R3 R0 K4 ["state"]
       15 GETTABLEKS                       R3 R3 K5 ["text"]
       17 JUMPIFEQKS                       R3 K6 [""] ; [+59]
       19 FASTCALL2K                       TABLE_INSERT R2 K7 ; [+5]
       21 MOVE                             R4 R2
       22 LOADK                            R5 K7 ["NoResults"]
       23 GETIMPORT                        R3 K10 [table.insert]
       25 CALL                             R3 2 0
       26 JUMP                             ; [+50]
       27 NEWTABLE                         R3 0 0
       29 GETIMPORT                        R4 K12 [pairs]
       31 MOVE                             R5 R1
       32 CALL                             R4 1 3
       33 FORGPREP_NEXT                    R4
       34 FASTCALL2                        TABLE_INSERT R3 R7 ; [+5]
       36 MOVE                             R10 R3
       37 MOVE                             R11 R7
       38 GETIMPORT                        R9 K10 [table.insert]
       40 CALL                             R9 2 0
       41 FORGLOOP                         R4 2 ; [-8]
       43 GETIMPORT                        R4 K14 [table.sort]
       45 MOVE                             R5 R3
       46 NEWCLOSURE                       R6 P0
       47 CAPTURE                          VAL R1
       48 CALL                             R4 2 0
       49 GETIMPORT                        R4 K16 [ipairs]
       51 MOVE                             R5 R3
       52 CALL                             R4 1 3
       53 FORGPREP_INEXT                   R4
       54 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       56 MOVE                             R10 R2
       57 MOVE                             R11 R8
       58 GETIMPORT                        R9 K10 [table.insert]
       60 CALL                             R9 2 0
       61 GETIMPORT                        R9 K16 [ipairs]
       63 GETTABLE                         R10 R1 R8
       64 CALL                             R9 1 3
       65 FORGPREP_INEXT                   R9
       66 FASTCALL2                        TABLE_INSERT R2 R13 ; [+5]
       68 MOVE                             R15 R2
       69 MOVE                             R16 R13
       70 GETIMPORT                        R14 K10 [table.insert]
       72 CALL                             R14 2 0
       73 FORGLOOP                         R9 2 [inext] ; [-8]
       75 FORGLOOP                         R4 2 [inext] ; [-22]
       77 GETTABLEKS                       R3 R0 K2 ["props"]
       79 GETTABLEKS                       R3 R3 K3 ["LoadingMore"]
       81 JUMPIFNOT                        R3 ; [+7]
       82 FASTCALL2K                       TABLE_INSERT R2 K17 ; [+5]
       84 MOVE                             R4 R2
       85 LOADK                            R5 K17 ["LoadingIndicator"]
       86 GETIMPORT                        R3 K10 [table.insert]
       88 CALL                             R3 2 0
       89 RETURN                           R2 1

PROTO_24:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETTABLEKS                       R0 R0 K0 ["onTextBoxFocused"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["Enabled"]
        7 GETVARARGS                       R2 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Mouse"]
        6 GETTABLEKS                       R4 R0 K3 ["state"]
        8 GETTABLEKS                       R6 R1 K5 ["LayoutOrder"]
       10 ORK                              R5 R6 K4 [0]
       11 GETTABLEKS                       R6 R4 K6 ["text"]
       13 GETTABLEKS                       R7 R4 K7 ["isFocused"]
       15 JUMPIFNOT                        R7 ; [+2]
       16 GETTABLEKS                       R7 R1 K8 ["Enabled"]
       18 GETTABLEKS                       R8 R4 K9 ["isContainerHovered"]
       20 JUMPIFNOT                        R8 ; [+2]
       21 GETTABLEKS                       R8 R1 K8 ["Enabled"]
       23 GETTABLEKS                       R10 R0 K3 ["state"]
       25 GETTABLEKS                       R10 R10 K10 ["isClearButtonHovered"]
       27 JUMPIF                           R10 ; [+5]
       28 GETTABLEKS                       R9 R0 K3 ["state"]
       30 GETTABLEKS                       R9 R9 K11 ["isKeyHovered"]
       32 JUMPIFNOT                        R9 ; [+2]
       33 GETTABLEKS                       R9 R1 K8 ["Enabled"]
       35 GETTABLEKS                       R10 R0 K3 ["state"]
       37 GETTABLEKS                       R10 R10 K9 ["isContainerHovered"]
       39 JUMPIFNOT                        R10 ; [+2]
       40 GETTABLEKS                       R10 R1 K8 ["Enabled"]
       42 JUMPIFNOT                        R9 ; [+5]
       43 LOADK                            R13 K12 ["PointingHand"]
       44 NAMECALL                         R11 R3 K13 ["__pushCursor"]
       46 CALL                             R11 2 0
       47 JUMP                             ; [+9]
       48 JUMPIFNOT                        R10 ; [+5]
       49 LOADK                            R13 K14 ["IBeam"]
       50 NAMECALL                         R11 R3 K13 ["__pushCursor"]
       52 CALL                             R11 2 0
       53 JUMP                             ; [+3]
       54 NAMECALL                         R11 R3 K15 ["__resetCursor"]
       56 CALL                             R11 1 0
       57 GETTABLEKS                       R11 R2 K16 ["searchBar"]
       59 GETTABLEKS                       R12 R1 K17 ["DefaultText"]
       61 GETTABLEKS                       R13 R1 K18 ["ErrorText"]
       63 GETTABLEKS                       R14 R1 K19 ["ErrorSubtitle"]
       65 GETTABLEKS                       R15 R1 K20 ["Localization"]
       67 GETUPVAL                         R17 0
       68 GETTABLEKS                       R17 R17 K21 ["fflagManageCollaboratorsSearchTermLengthLimit"]
       70 JUMPIFNOT                        R17 ; [+17]
       71 GETTABLEKS                       R17 R4 K22 ["isLengthExceeded"]
       73 JUMPIFNOT                        R17 ; [+14]
       74 LOADK                            R18 K23 ["SearchBar"]
       75 LOADK                            R19 K24 ["LengthExceeded"]
       76 DUPTABLE                         R20 K26 [{"maxLength"}]
       77 LOADN                            R22 26
       78 FASTCALL1                        TOSTRING R22 ; [+2]
       79 GETIMPORT                        R21 K28 [tostring]
       81 CALL                             R21 1 1
       82 SETTABLEKS                       R21 R20 K25 ["maxLength"]
       84 NAMECALL                         R16 R15 K29 ["getText"]
       86 CALL                             R16 4 1
       87 JUMP                             ; [+1]
       88 LOADNIL                          R16
       89 LOADNIL                          R17
       90 GETUPVAL                         R18 0
       91 GETTABLEKS                       R18 R18 K30 ["fflagManageCollaboratorsOwnerCountryBlocked"]
       93 JUMPIFNOT                        R18 ; [+1]
       94 JUMPIF                           R14 ; [+1]
       95 JUMPIFNOT                        R16 ; [+3]
       96 GETTABLEKS                       R17 R11 K31 ["borderError"]
       98 JUMP                             ; [+10]
       99 JUMPIFNOT                        R7 ; [+3]
      100 GETTABLEKS                       R17 R11 K32 ["borderSelected"]
      102 JUMP                             ; [+6]
      103 JUMPIFNOT                        R8 ; [+3]
      104 GETTABLEKS                       R17 R11 K33 ["borderHover"]
      106 JUMP                             ; [+2]
      107 GETTABLEKS                       R17 R11 K34 ["border"]
      109 GETUPVAL                         R18 0
      110 GETTABLEKS                       R18 R18 K21 ["fflagManageCollaboratorsSearchTermLengthLimit"]
      112 JUMPIFNOT                        R18 ; [+2]
      113 GETTABLEKS                       R18 R4 K22 ["isLengthExceeded"]
      115 GETUPVAL                         R20 1
      116 JUMPIFNOT                        R20 ; [+5]
      117 GETTABLEKS                       R19 R4 K35 ["showDropdown"]
      119 JUMPIFNOT                        R19 ; [+13]
      120 NOT                              R19 R18
      121 JUMP                             ; [+11]
      122 GETTABLEKS                       R19 R4 K35 ["showDropdown"]
      124 JUMPIFNOT                        R19 ; [+8]
      125 LOADB                            R19 0
      126 GETTABLEKS                       R20 R0 K3 ["state"]
      128 GETTABLEKS                       R20 R20 K6 ["text"]
      130 JUMPIFEQKS                       R20 K36 [""] ; [+2]
      132 NOT                              R19 R18
      133 GETTABLEKS                       R20 R0 K37 ["textBoxRef"]
      135 JUMPIFNOT                        R20 ; [+4]
      136 GETTABLEKS                       R20 R0 K37 ["textBoxRef"]
      138 GETTABLEKS                       R20 R20 K38 ["current"]
      140 JUMPIFNOT                        R20 ; [+2]
      141 GETTABLEKS                       R20 R20 K39 ["Parent"]
      143 LOADNIL                          R21
      144 JUMPIFNOT                        R20 ; [+17]
      145 GETTABLEKS                       R22 R20 K40 ["AbsolutePosition"]
      147 GETTABLEKS                       R23 R20 K41 ["AbsoluteSize"]
      149 ADD                              R24 R22 R23
      150 GETIMPORT                        R25 K44 [Rect.new]
      152 GETTABLEKS                       R26 R22 K45 ["X"]
      154 GETTABLEKS                       R27 R22 K46 ["Y"]
      156 GETTABLEKS                       R28 R24 K45 ["X"]
      158 GETTABLEKS                       R29 R24 K46 ["Y"]
      160 CALL                             R25 4 1
      161 MOVE                             R21 R25
      162 GETTABLEKS                       R22 R1 K47 ["Results"]
      164 JUMPIF                           R22 ; [+2]
      165 NEWTABLE                         R22 0 0
      167 GETTABLEKS                       R23 R4 K48 ["lastResults"]
      169 JUMPIFEQ                         R23 R22 ; [+9]
      171 MOVE                             R25 R22
      172 NAMECALL                         R23 R0 K49 ["mergeResultsTable"]
      174 CALL                             R23 2 1
      175 SETTABLEKS                       R23 R4 K50 ["mergedItems"]
      177 SETTABLEKS                       R22 R4 K48 ["lastResults"]
      179 GETUPVAL                         R23 2
      180 GETTABLEKS                       R23 R23 K51 ["createElement"]
      182 GETUPVAL                         R24 3
      183 DUPTABLE                         R25 K54 [{["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      184 SETTABLEKS                       R5 R25 K5 ["LayoutOrder"]
      186 DUPTABLE                         R26 K57 [{"ErrorLabel", "Background"}]
      187 GETUPVAL                         R28 0
      188 GETTABLEKS                       R28 R28 K30 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      190 JUMPIFNOT                        R28 ; [+1]
      191 JUMPIF                           R14 ; [+2]
      192 MOVE                             R27 R16
      193 JUMPIFNOT                        R27 ; [+56]
      194 GETUPVAL                         R27 2
      195 GETTABLEKS                       R27 R27 K51 ["createElement"]
      197 LOADK                            R28 K58 ["TextLabel"]
      198 GETUPVAL                         R29 4
      199 GETTABLEKS                       R29 R29 K59 ["Dictionary"]
      201 GETTABLEKS                       R29 R29 K60 ["join"]
      203 GETTABLEKS                       R30 R2 K61 ["fontStyle"]
      205 GETTABLEKS                       R30 R30 K62 ["Subtext"]
      207 DUPTABLE                         R31 K69 [{["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["Size"], ["Text"], ["TextColor3"], ["TextXAlignment"], ["TextTruncate"]}]
      208 GETIMPORT                        R32 K71 [UDim2.new]
      210 LOADN                            R33 1
      211 LOADN                            R34 0
      212 LOADN                            R35 0
      213 LOADN                            R36 20
      214 CALL                             R32 4 1
      215 SETTABLEKS                       R32 R31 K64 ["Size"]
      217 OR                               R32 R14 R16
      218 SETTABLEKS                       R32 R31 K65 ["Text"]
      220 GETTABLEKS                       R32 R11 K31 ["borderError"]
      222 SETTABLEKS                       R32 R31 K66 ["TextColor3"]
      224 GETIMPORT                        R32 K74 [Enum.TextXAlignment.Left]
      226 SETTABLEKS                       R32 R31 K67 ["TextXAlignment"]
      228 GETIMPORT                        R32 K76 [Enum.TextTruncate.AtEnd]
      230 SETTABLEKS                       R32 R31 K68 ["TextTruncate"]
      232 CALL                             R29 2 1
      233 DUPTABLE                         R30 K78 [{"Padding"}]
      234 GETUPVAL                         R31 2
      235 GETTABLEKS                       R31 R31 K51 ["createElement"]
      237 LOADK                            R32 K79 ["UIPadding"]
      238 DUPTABLE                         R33 K81 [{"PaddingTop"}]
      239 GETIMPORT                        R34 K83 [UDim.new]
      241 LOADN                            R35 0
      242 LOADN                            R36 4
      243 CALL                             R34 2 1
      244 SETTABLEKS                       R34 R33 K80 ["PaddingTop"]
      246 CALL                             R31 2 1
      247 SETTABLEKS                       R31 R30 K77 ["Padding"]
      249 CALL                             R27 3 1
      250 SETTABLEKS                       R27 R26 K55 ["ErrorLabel"]
      252 GETUPVAL                         R27 2
      253 GETTABLEKS                       R27 R27 K51 ["createElement"]
      255 GETUPVAL                         R28 5
      256 NEWTABLE                         R29 8 0
      258 LOADN                            R30 1
      259 SETTABLEKS                       R30 R29 K52 ["BackgroundTransparency"]
      261 GETUPVAL                         R30 6
      262 GETTABLEKS                       R30 R30 K84 ["ROUNDED_BORDER_IMAGE"]
      264 SETTABLEKS                       R30 R29 K85 ["Image"]
      266 SETTABLEKS                       R17 R29 K86 ["ImageColor3"]
      268 GETIMPORT                        R30 K89 [Enum.ScaleType.Slice]
      270 SETTABLEKS                       R30 R29 K87 ["ScaleType"]
      272 GETUPVAL                         R30 6
      273 GETTABLEKS                       R30 R30 K90 ["ROUNDED_FRAME_SLICE"]
      275 SETTABLEKS                       R30 R29 K91 ["SliceCenter"]
      277 GETUPVAL                         R30 2
      278 GETTABLEKS                       R30 R30 K92 ["Event"]
      280 GETTABLEKS                       R30 R30 K93 ["MouseEnter"]
      282 GETTABLEKS                       R31 R0 K94 ["onContainerHovered"]
      284 SETTABLE                         R31 R29 R30
      285 GETUPVAL                         R30 2
      286 GETTABLEKS                       R30 R30 K92 ["Event"]
      288 GETTABLEKS                       R30 R30 K95 ["MouseMoved"]
      290 GETTABLEKS                       R31 R0 K94 ["onContainerHovered"]
      292 SETTABLE                         R31 R29 R30
      293 GETUPVAL                         R30 2
      294 GETTABLEKS                       R30 R30 K92 ["Event"]
      296 GETTABLEKS                       R30 R30 K96 ["MouseLeave"]
      298 GETTABLEKS                       R31 R0 K97 ["onContainerHoverEnded"]
      300 SETTABLE                         R31 R29 R30
      301 DUPTABLE                         R30 K100 [{"Padding", "TextBox", "ClearButtonFrame"}]
      302 GETUPVAL                         R31 2
      303 GETTABLEKS                       R31 R31 K51 ["createElement"]
      305 LOADK                            R32 K79 ["UIPadding"]
      306 DUPTABLE                         R33 K102 [{"PaddingLeft"}]
      307 GETIMPORT                        R34 K83 [UDim.new]
      309 LOADN                            R35 0
      310 LOADN                            R36 12
      311 CALL                             R34 2 1
      312 SETTABLEKS                       R34 R33 K101 ["PaddingLeft"]
      314 CALL                             R31 2 1
      315 SETTABLEKS                       R31 R30 K77 ["Padding"]
      317 GETUPVAL                         R31 2
      318 GETTABLEKS                       R31 R31 K51 ["createElement"]
      320 LOADK                            R32 K98 ["TextBox"]
      321 GETUPVAL                         R33 4
      322 GETTABLEKS                       R33 R33 K59 ["Dictionary"]
      324 GETTABLEKS                       R33 R33 K60 ["join"]
      326 GETTABLEKS                       R34 R2 K61 ["fontStyle"]
      328 GETTABLEKS                       R34 R34 K103 ["Normal"]
      330 NEWTABLE                         R35 16 0
      332 LOADN                            R36 1
      333 SETTABLEKS                       R36 R35 K5 ["LayoutOrder"]
      335 GETIMPORT                        R36 K71 [UDim2.new]
      337 LOADN                            R37 1
      338 GETTABLEKS                       R39 R11 K104 ["searchBarHeight"]
      340 MINUS                            R38 R39
      341 LOADN                            R39 0
      342 GETTABLEKS                       R40 R11 K104 ["searchBarHeight"]
      344 CALL                             R36 4 1
      345 SETTABLEKS                       R36 R35 K64 ["Size"]
      347 LOADN                            R36 1
      348 SETTABLEKS                       R36 R35 K52 ["BackgroundTransparency"]
      350 LOADB                            R36 1
      351 SETTABLEKS                       R36 R35 K105 ["ClipsDescendants"]
      353 LOADB                            R36 0
      354 SETTABLEKS                       R36 R35 K106 ["ClearTextOnFocus"]
      356 GETIMPORT                        R36 K74 [Enum.TextXAlignment.Left]
      358 SETTABLEKS                       R36 R35 K67 ["TextXAlignment"]
      360 GETTABLEKS                       R37 R1 K8 ["Enabled"]
      362 JUMPIFNOT                        R37 ; [+2]
      363 MOVE                             R36 R6
      364 JUMPIF                           R36 ; [+1]
      365 LOADK                            R36 K36 [""]
      366 SETTABLEKS                       R36 R35 K65 ["Text"]
      368 GETTABLEKS                       R36 R1 K8 ["Enabled"]
      370 SETTABLEKS                       R36 R35 K107 ["TextEditable"]
      372 OR                               R36 R13 R12
      373 SETTABLEKS                       R36 R35 K108 ["PlaceholderText"]
      375 JUMPIFNOT                        R13 ; [+3]
      376 GETTABLEKS                       R36 R2 K109 ["warningColor"]
      378 JUMPIF                           R36 ; [+2]
      379 GETTABLEKS                       R36 R11 K110 ["placeholderText"]
      381 SETTABLEKS                       R36 R35 K111 ["PlaceholderColor3"]
      383 GETUPVAL                         R36 2
      384 GETTABLEKS                       R36 R36 K112 ["Ref"]
      386 GETTABLEKS                       R37 R0 K37 ["textBoxRef"]
      388 SETTABLE                         R37 R35 R36
      389 GETUPVAL                         R36 2
      390 GETTABLEKS                       R36 R36 K113 ["Change"]
      392 GETTABLEKS                       R36 R36 K65 ["Text"]
      394 GETTABLEKS                       R37 R0 K114 ["onTextChanged"]
      396 SETTABLE                         R37 R35 R36
      397 GETUPVAL                         R36 2
      398 GETTABLEKS                       R36 R36 K92 ["Event"]
      400 GETTABLEKS                       R36 R36 K115 ["Focused"]
      402 NEWCLOSURE                       R37 P0
      403 CAPTURE                          VAL R0
      404 CAPTURE                          VAL R1
      405 SETTABLE                         R37 R35 R36
      406 GETUPVAL                         R36 2
      407 GETTABLEKS                       R36 R36 K92 ["Event"]
      409 GETTABLEKS                       R36 R36 K116 ["FocusLost"]
      411 GETTABLEKS                       R37 R0 K117 ["onTextBoxFocusLost"]
      413 SETTABLE                         R37 R35 R36
      414 CALL                             R33 2 1
      415 DUPTABLE                         R34 K119 [{"Dropdown"}]
      416 MOVE                             R35 R20
      417 JUMPIFNOT                        R35 ; [+37]
      418 GETUPVAL                         R35 2
      419 GETTABLEKS                       R35 R35 K51 ["createElement"]
      421 GETUPVAL                         R36 7
      422 DUPTABLE                         R37 K129 [{["Hide"], ["Items"], ["OnFocusLost"], ["OnItemActivated"], ["OnRenderItem"], ["Style"] = "Search", ["Width"], ["MaxHeight"]}]
      423 NOT                              R38 R19
      424 SETTABLEKS                       R38 R37 K120 ["Hide"]
      426 GETTABLEKS                       R38 R0 K3 ["state"]
      428 GETTABLEKS                       R38 R38 K50 ["mergedItems"]
      430 SETTABLEKS                       R38 R37 K121 ["Items"]
      432 GETTABLEKS                       R38 R0 K130 ["hideDropdown"]
      434 SETTABLEKS                       R38 R37 K122 ["OnFocusLost"]
      436 GETTABLEKS                       R38 R0 K131 ["onItemClicked"]
      438 SETTABLEKS                       R38 R37 K123 ["OnItemActivated"]
      440 GETTABLEKS                       R38 R0 K132 ["onRenderItem"]
      442 SETTABLEKS                       R38 R37 K124 ["OnRenderItem"]
      444 GETTABLEKS                       R38 R21 K127 ["Width"]
      446 SETTABLEKS                       R38 R37 K127 ["Width"]
      448 GETTABLEKS                       R38 R11 K133 ["dropDown"]
      450 GETTABLEKS                       R38 R38 K134 ["maxHeight"]
      452 SETTABLEKS                       R38 R37 K128 ["MaxHeight"]
      454 CALL                             R35 2 1
      455 SETTABLEKS                       R35 R34 K118 ["Dropdown"]
      457 CALL                             R31 3 1
      458 SETTABLEKS                       R31 R30 K98 ["TextBox"]
      460 GETUPVAL                         R31 2
      461 GETTABLEKS                       R31 R31 K51 ["createElement"]
      463 LOADK                            R32 K135 ["Frame"]
      464 DUPTABLE                         R33 K136 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["Size"]}]
      465 GETIMPORT                        R34 K138 [UDim2.fromOffset]
      467 GETTABLEKS                       R35 R11 K104 ["searchBarHeight"]
      469 GETTABLEKS                       R36 R11 K104 ["searchBarHeight"]
      471 CALL                             R34 2 1
      472 SETTABLEKS                       R34 R33 K64 ["Size"]
      474 DUPTABLE                         R34 K140 [{"ClearButton"}]
      475 GETUPVAL                         R35 2
      476 GETTABLEKS                       R35 R35 K51 ["createElement"]
      478 LOADK                            R36 K141 ["ImageButton"]
      479 NEWTABLE                         R37 16 0
      481 GETIMPORT                        R38 K143 [Vector2.new]
      483 LOADK                            R39 K144 [0.5]
      484 LOADK                            R40 K144 [0.5]
      485 CALL                             R38 2 1
      486 SETTABLEKS                       R38 R37 K145 ["AnchorPoint"]
      488 GETIMPORT                        R38 K147 [UDim2.fromScale]
      490 LOADK                            R39 K144 [0.5]
      491 LOADK                            R40 K144 [0.5]
      492 CALL                             R38 2 1
      493 SETTABLEKS                       R38 R37 K148 ["Position"]
      495 GETIMPORT                        R38 K138 [UDim2.fromOffset]
      497 GETTABLEKS                       R39 R11 K149 ["clearButtonIconSize"]
      499 GETTABLEKS                       R40 R11 K149 ["clearButtonIconSize"]
      501 CALL                             R38 2 1
      502 SETTABLEKS                       R38 R37 K64 ["Size"]
      504 LOADN                            R38 1
      505 SETTABLEKS                       R38 R37 K52 ["BackgroundTransparency"]
      507 JUMPIFNOTEQKS                    R6 K36 [""] ; [+2]
      509 LOADB                            R38 0 +1
      510 LOADB                            R38 1
      511 SETTABLEKS                       R38 R37 K150 ["Visible"]
      513 GETTABLEKS                       R38 R2 K151 ["deleteIcon"]
      515 SETTABLEKS                       R38 R37 K85 ["Image"]
      517 GETUPVAL                         R38 2
      518 GETTABLEKS                       R38 R38 K92 ["Event"]
      520 GETTABLEKS                       R38 R38 K93 ["MouseEnter"]
      522 GETTABLEKS                       R39 R0 K152 ["onClearButtonHovered"]
      524 SETTABLE                         R39 R37 R38
      525 GETUPVAL                         R38 2
      526 GETTABLEKS                       R38 R38 K92 ["Event"]
      528 GETTABLEKS                       R38 R38 K95 ["MouseMoved"]
      530 GETTABLEKS                       R39 R0 K152 ["onClearButtonHovered"]
      532 SETTABLE                         R39 R37 R38
      533 GETUPVAL                         R38 2
      534 GETTABLEKS                       R38 R38 K92 ["Event"]
      536 GETTABLEKS                       R38 R38 K96 ["MouseLeave"]
      538 GETTABLEKS                       R39 R0 K153 ["onClearButtonHoverEnded"]
      540 SETTABLE                         R39 R37 R38
      541 GETUPVAL                         R38 2
      542 GETTABLEKS                       R38 R38 K92 ["Event"]
      544 GETTABLEKS                       R38 R38 K154 ["MouseButton1Down"]
      546 GETTABLEKS                       R39 R0 K155 ["onClearButtonClicked"]
      548 SETTABLE                         R39 R37 R38
      549 CALL                             R35 2 1
      550 SETTABLEKS                       R35 R34 K139 ["ClearButton"]
      552 CALL                             R31 3 1
      553 SETTABLEKS                       R31 R30 K99 ["ClearButtonFrame"]
      555 CALL                             R27 3 1
      556 SETTABLEKS                       R27 R26 K56 ["Background"]
      558 CALL                             R23 3 -1
      559 RETURN                           R23 -1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+3]
        2 LOADB                            R1 0
        3 SETTABLEKS                       R1 R0 K0 ["isUnmounting"]
        5 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+3]
        2 LOADB                            R1 1
        3 SETTABLEKS                       R1 R0 K0 ["isUnmounting"]
        5 RETURN                           R0 0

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
       20 GETTABLEKS                       R3 R3 K7 ["Cryo"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["React"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K4 [require]
       32 GETTABLEKS                       R5 R0 K5 ["Packages"]
       34 GETTABLEKS                       R5 R5 K9 ["Foundation"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R4 K10 ["View"]
       39 GETTABLEKS                       R6 R4 K11 ["Text"]
       41 GETTABLEKS                       R7 R4 K12 ["Avatar"]
       43 GETTABLEKS                       R8 R4 K13 ["Enums"]
       45 GETTABLEKS                       R8 R8 K14 ["InputSize"]
       47 GETTABLEKS                       R9 R4 K13 ["Enums"]
       49 GETTABLEKS                       R9 R9 K15 ["ControlState"]
       51 GETIMPORT                        R10 K4 [require]
       53 GETTABLEKS                       R11 R0 K16 ["Src"]
       55 GETTABLEKS                       R11 R11 K17 ["Util"]
       57 GETTABLEKS                       R11 R11 K18 ["Constants"]
       59 CALL                             R10 1 1
       60 GETIMPORT                        R11 K4 [require]
       62 GETTABLEKS                       R12 R0 K5 ["Packages"]
       64 GETTABLEKS                       R12 R12 K19 ["Framework"]
       66 CALL                             R11 1 1
       67 GETTABLEKS                       R11 R11 K20 ["ContextServices"]
       69 GETTABLEKS                       R12 R11 K21 ["withContext"]
       71 GETTABLEKS                       R13 R11 K22 ["Localization"]
       73 GETIMPORT                        R14 K4 [require]
       75 GETTABLEKS                       R15 R0 K5 ["Packages"]
       77 GETTABLEKS                       R15 R15 K19 ["Framework"]
       79 CALL                             R14 1 1
       80 GETTABLEKS                       R15 R14 K23 ["Style"]
       82 GETTABLEKS                       R15 R15 K24 ["Stylizer"]
       84 GETTABLEKS                       R16 R14 K17 ["Util"]
       86 GETTABLEKS                       R16 R16 K25 ["LayoutOrderIterator"]
       88 GETTABLEKS                       R17 R10 K26 ["COLLABORATORTYPE_USER"]
       90 GETIMPORT                        R18 K4 [require]
       92 GETTABLEKS                       R19 R0 K16 ["Src"]
       94 GETTABLEKS                       R19 R19 K17 ["Util"]
       96 GETTABLEKS                       R19 R19 K27 ["PermissionsConstants"]
       98 CALL                             R18 1 1
       99 GETTABLEKS                       R19 R14 K28 ["UI"]
      101 GETTABLEKS                       R20 R19 K29 ["DropdownMenu"]
      103 GETIMPORT                        R21 K4 [require]
      105 GETTABLEKS                       R22 R0 K16 ["Src"]
      107 GETTABLEKS                       R22 R22 K17 ["Util"]
      109 GETTABLEKS                       R22 R22 K30 ["CreateFitToContent"]
      111 CALL                             R21 1 1
      112 GETIMPORT                        R22 K4 [require]
      114 GETTABLEKS                       R23 R0 K16 ["Src"]
      116 GETTABLEKS                       R23 R23 K31 ["Components"]
      118 GETTABLEKS                       R23 R23 K32 ["EarlyTesters"]
      120 GETTABLEKS                       R23 R23 K33 ["CantInviteLabel"]
      122 CALL                             R22 1 1
      123 GETTABLEKS                       R23 R14 K28 ["UI"]
      125 GETTABLEKS                       R23 R23 K34 ["LoadingIndicator"]
      127 GETIMPORT                        R24 K36 [game]
      129 LOADK                            R26 K37 ["TextService"]
      130 NAMECALL                         R24 R24 K38 ["GetService"]
      132 CALL                             R24 2 1
      133 GETIMPORT                        R25 K4 [require]
      135 GETTABLEKS                       R26 R0 K39 ["Bin"]
      137 GETTABLEKS                       R26 R26 K40 ["defineLuaFlags"]
      139 CALL                             R25 1 1
      140 GETIMPORT                        R26 K36 [game]
      142 LOADK                            R28 K41 ["StudioManageCollabFixFocusError"]
      143 NAMECALL                         R26 R26 K42 ["GetFastFlag"]
      145 CALL                             R26 2 1
      146 GETIMPORT                        R27 K36 [game]
      148 LOADK                            R29 K43 ["StudioFriendToConnection"]
      149 NAMECALL                         R27 R27 K42 ["GetFastFlag"]
      151 CALL                             R27 2 1
      152 GETIMPORT                        R28 K36 [game]
      154 LOADK                            R30 K44 ["Collab8818_ShowSearchItemDisplayName"]
      155 NAMECALL                         R28 R28 K42 ["GetFastFlag"]
      157 CALL                             R28 2 1
      158 GETIMPORT                        R29 K4 [require]
      160 GETTABLEKS                       R30 R0 K16 ["Src"]
      162 GETTABLEKS                       R30 R30 K17 ["Util"]
      164 GETTABLEKS                       R30 R30 K45 ["IsLikelyCollaboratorPrefetchEnabled"]
      166 CALL                             R29 1 1
      167 MOVE                             R30 R29
      168 CALL                             R30 0 1
      169 MOVE                             R31 R21
      170 LOADK                            R32 K46 ["Frame"]
      171 LOADK                            R33 K47 ["UIListLayout"]
      172 DUPTABLE                         R34 K50 [{"SortOrder", "Padding"}]
      173 GETIMPORT                        R35 K53 [Enum.SortOrder.LayoutOrder]
      175 SETTABLEKS                       R35 R34 K48 ["SortOrder"]
      177 GETIMPORT                        R35 K56 [UDim.new]
      179 LOADN                            R36 0
      180 LOADN                            R37 0
      181 CALL                             R35 2 1
      182 SETTABLEKS                       R35 R34 K49 ["Padding"]
      184 CALL                             R31 3 1
      185 MOVE                             R32 R21
      186 LOADK                            R33 K46 ["Frame"]
      187 LOADK                            R34 K47 ["UIListLayout"]
      188 DUPTABLE                         R35 K58 [{"SortOrder", "Padding", "FillDirection"}]
      189 GETIMPORT                        R36 K53 [Enum.SortOrder.LayoutOrder]
      191 SETTABLEKS                       R36 R35 K48 ["SortOrder"]
      193 GETIMPORT                        R36 K56 [UDim.new]
      195 LOADN                            R37 0
      196 LOADN                            R38 0
      197 CALL                             R36 2 1
      198 SETTABLEKS                       R36 R35 K49 ["Padding"]
      200 GETIMPORT                        R36 K60 [Enum.FillDirection.Horizontal]
      202 SETTABLEKS                       R36 R35 K57 ["FillDirection"]
      204 CALL                             R32 3 1
      205 MOVE                             R33 R21
      206 LOADK                            R34 K61 ["ImageLabel"]
      207 LOADK                            R35 K47 ["UIListLayout"]
      208 DUPTABLE                         R36 K58 [{"SortOrder", "Padding", "FillDirection"}]
      209 GETIMPORT                        R37 K53 [Enum.SortOrder.LayoutOrder]
      211 SETTABLEKS                       R37 R36 K48 ["SortOrder"]
      213 GETIMPORT                        R37 K56 [UDim.new]
      215 LOADN                            R38 0
      216 LOADN                            R39 0
      217 CALL                             R37 2 1
      218 SETTABLEKS                       R37 R36 K49 ["Padding"]
      220 GETIMPORT                        R37 K60 [Enum.FillDirection.Horizontal]
      222 SETTABLEKS                       R37 R36 K57 ["FillDirection"]
      224 CALL                             R33 3 1
      225 LOADNIL                          R34
      226 JUMPIFNOT                        R28 ; [+4]
      227 DUPCLOSURE                       R34 K62 [PROTO_0]
      228 CAPTURE                          VAL R3
      229 CAPTURE                          VAL R5
      230 CAPTURE                          VAL R6
      231 GETTABLEKS                       R35 R1 K63 ["PureComponent"]
      233 LOADK                            R37 K64 ["SearchBar"]
      234 NAMECALL                         R35 R35 K65 ["extend"]
      236 CALL                             R35 2 1
      237 DUPCLOSURE                       R36 K66 [PROTO_1]
      238 NEWCLOSURE                       R37 P2
      239 CAPTURE                          VAL R25
      240 CAPTURE                          VAL R1
      241 CAPTURE                          VAL R24
      242 CAPTURE                          VAL R26
      243 CAPTURE                          VAL R28
      244 CAPTURE                          VAL R3
      245 CAPTURE                          VAL R6
      246 CAPTURE                          VAL R2
      247 CAPTURE                          VAL R17
      248 CAPTURE                          VAL R27
      249 CAPTURE                          VAL R23
      250 CAPTURE                          VAL R18
      251 CAPTURE                          VAL R16
      252 CAPTURE                          VAL R7
      253 CAPTURE                          VAL R8
      254 CAPTURE                          VAL R5
      255 CAPTURE                          VAL R9
      256 CAPTURE                          VAL R22
      257 CAPTURE                          REF R34
      258 CAPTURE                          VAL R32
      259 SETTABLEKS                       R37 R35 K67 ["init"]
      261 DUPCLOSURE                       R37 K68 [PROTO_23]
      262 SETTABLEKS                       R37 R35 K69 ["mergeResultsTable"]
      264 DUPCLOSURE                       R37 K70 [PROTO_25]
      265 CAPTURE                          VAL R25
      266 CAPTURE                          VAL R30
      267 CAPTURE                          VAL R1
      268 CAPTURE                          VAL R31
      269 CAPTURE                          VAL R2
      270 CAPTURE                          VAL R33
      271 CAPTURE                          VAL R10
      272 CAPTURE                          VAL R20
      273 SETTABLEKS                       R37 R35 K71 ["render"]
      275 DUPCLOSURE                       R37 K72 [PROTO_26]
      276 CAPTURE                          VAL R26
      277 SETTABLEKS                       R37 R35 K73 ["didMount"]
      279 DUPCLOSURE                       R37 K74 [PROTO_27]
      280 CAPTURE                          VAL R26
      281 SETTABLEKS                       R37 R35 K75 ["willUnmount"]
      283 MOVE                             R37 R12
      284 DUPTABLE                         R38 K77 [{"Stylizer", "Localization", "Mouse"}]
      285 SETTABLEKS                       R15 R38 K24 ["Stylizer"]
      287 SETTABLEKS                       R13 R38 K22 ["Localization"]
      289 GETTABLEKS                       R39 R11 K76 ["Mouse"]
      291 SETTABLEKS                       R39 R38 K76 ["Mouse"]
      293 CALL                             R37 1 1
      294 MOVE                             R38 R35
      295 CALL                             R37 1 1
      296 MOVE                             R35 R37
      297 CLOSEUPVALS                      R34
      298 RETURN                           R35 1
