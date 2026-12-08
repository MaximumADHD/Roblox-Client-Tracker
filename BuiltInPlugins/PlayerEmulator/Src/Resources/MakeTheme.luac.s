PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["rbxasset://textures/StudioSharedUI/arrowSpritesheet.png"]
        2 DUPTABLE                         R2 K5 [{["SpriteSize"] = 12, ["NumSprites"] = 4}]
        3 CALL                             R0 2 1
        4 DUPTABLE                         R1 K9 [{["rightArrowImage"], ["downArrowImage"], ["dimension"] = 12}]
        5 GETTABLEN                        R2 R0 1
        6 SETTABLEKS                       R2 R1 K6 ["rightArrowImage"]
        8 GETTABLEN                        R2 R0 3
        9 SETTABLEKS                       R2 R1 K7 ["downArrowImage"]
       11 DUPTABLE                         R2 K22 [{"Arrow", "BackgroundColor", "ButtonColor", "HoverColor", "PressedColor", "BorderColor", "TextColor", "ErrorColor", "LinkColor", "Green", "White", "DisabledColor"}]
       12 SETTABLEKS                       R1 R2 K10 ["Arrow"]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K23 ["MainBackground"]
       17 SETTABLEKS                       R3 R2 K11 ["BackgroundColor"]
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K23 ["MainBackground"]
       22 SETTABLEKS                       R3 R2 K12 ["ButtonColor"]
       24 GETUPVAL                         R3 1
       25 GETTABLEKS                       R3 R3 K24 ["ButtonHover"]
       27 SETTABLEKS                       R3 R2 K13 ["HoverColor"]
       29 GETUPVAL                         R3 1
       30 GETTABLEKS                       R3 R3 K25 ["ButtonPressed"]
       32 SETTABLEKS                       R3 R2 K14 ["PressedColor"]
       34 GETUPVAL                         R3 1
       35 GETTABLEKS                       R3 R3 K26 ["Border"]
       37 SETTABLEKS                       R3 R2 K15 ["BorderColor"]
       39 GETUPVAL                         R3 1
       40 GETTABLEKS                       R3 R3 K27 ["MainText"]
       42 SETTABLEKS                       R3 R2 K16 ["TextColor"]
       44 GETUPVAL                         R3 1
       45 GETTABLEKS                       R3 R3 K28 ["ErrorText"]
       47 SETTABLEKS                       R3 R2 K17 ["ErrorColor"]
       49 GETUPVAL                         R3 1
       50 GETTABLEKS                       R3 R3 K29 ["LinkText"]
       52 SETTABLEKS                       R3 R2 K18 ["LinkColor"]
       54 GETIMPORT                        R3 K32 [Color3.fromRGB]
       56 LOADN                            R4 64
       57 LOADN                            R5 166
       58 LOADN                            R6 81
       59 CALL                             R3 3 1
       60 SETTABLEKS                       R3 R2 K19 ["Green"]
       62 GETIMPORT                        R3 K32 [Color3.fromRGB]
       64 LOADN                            R4 255
       65 LOADN                            R5 255
       66 LOADN                            R6 255
       67 CALL                             R3 3 1
       68 SETTABLEKS                       R3 R2 K20 ["White"]
       70 GETUPVAL                         R3 1
       71 GETTABLEKS                       R3 R3 K33 ["MainTextDisabled"]
       73 SETTABLEKS                       R3 R2 K21 ["DisabledColor"]
       75 DUPTABLE                         R3 K72 [{["ROW_HEIGHT"] = 25, ["MAINVIEW_PADDING_TOP"], ["MAINVIEW_PADDING_LEFT"], ["MAINSWITCH_LABEL_SIZE"], ["TEXT_INDENT_PADDING"], ["HORIZONTAL_LISTLAYOUT_PADDING"], ["DROPDOWN_BUTTON_SIZE"], ["DROPDOWN_ARROW_IMAGE"] = "rbxasset://textures/menuDownArrow.png", ["DROPDOWN_ARROW_POSITION"], ["DROPDOWN_ARROW_SIZE"], ["SELECTOR_SIZE"], ["DROPDOWN_MAX_HEIGHT"] = 200, ["SCROLLBAR_THICKNESS"] = 10, ["LANGUAGE_SECTION_SIZE"], ["LANGUAGE_INSTRUCTION_SIZE"], ["LANGUAGE_INSTRUCTION_TEXT_SIZE"] = 14, ["LOCALEID_TEXTBOX_SIZE"], ["PSEUDOLOCALIZATION_SECTION_SIZE"], ["TOGGLE_ITEM_FRAME_SIZE"], ["TOGGLE_BUTTON_HEIGHT"] = 15, ["TOGGLE_BUTTON_WIDTH"] = 25, ["TOGGLE_BUTTON_OFFSET"] = 255, ["COLLAPSE_ARROW_OFFSET"] = 265, ["LISTITEM_INDENT_LEFT"], ["LISTITEM_CHECKBOX_HEIGHT"] = 18, ["CHECKBOX_FRAME_SIZE"], ["CHECKBOX_HEIGHT"] = 18, ["CHECKBOX_TEXT_SIZE"] = 11}]
       76 GETIMPORT                        R4 K75 [UDim.new]
       78 LOADN                            R5 0
       79 LOADN                            R6 15
       80 CALL                             R4 2 1
       81 SETTABLEKS                       R4 R3 K36 ["MAINVIEW_PADDING_TOP"]
       83 GETIMPORT                        R4 K75 [UDim.new]
       85 LOADN                            R5 0
       86 LOADN                            R6 10
       87 CALL                             R4 2 1
       88 SETTABLEKS                       R4 R3 K37 ["MAINVIEW_PADDING_LEFT"]
       90 GETIMPORT                        R4 K78 [UDim2.fromOffset]
       92 LOADN                            R5 150
       93 LOADN                            R6 25
       94 CALL                             R4 2 1
       95 SETTABLEKS                       R4 R3 K38 ["MAINSWITCH_LABEL_SIZE"]
       97 GETIMPORT                        R4 K75 [UDim.new]
       99 LOADN                            R5 0
      100 LOADN                            R6 4
      101 CALL                             R4 2 1
      102 SETTABLEKS                       R4 R3 K39 ["TEXT_INDENT_PADDING"]
      104 GETIMPORT                        R4 K75 [UDim.new]
      106 LOADN                            R5 0
      107 LOADN                            R6 5
      108 CALL                             R4 2 1
      109 SETTABLEKS                       R4 R3 K40 ["HORIZONTAL_LISTLAYOUT_PADDING"]
      111 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      113 LOADN                            R5 170
      114 LOADN                            R6 25
      115 CALL                             R4 2 1
      116 SETTABLEKS                       R4 R3 K41 ["DROPDOWN_BUTTON_SIZE"]
      118 GETIMPORT                        R4 K79 [UDim2.new]
      120 LOADN                            R5 1
      121 LOADN                            R6 -15
      122 LOADK                            R7 K80 [0.5]
      123 LOADN                            R8 0
      124 CALL                             R4 4 1
      125 SETTABLEKS                       R4 R3 K44 ["DROPDOWN_ARROW_POSITION"]
      127 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      129 LOADN                            R5 5
      130 LOADN                            R6 3
      131 CALL                             R4 2 1
      132 SETTABLEKS                       R4 R3 K45 ["DROPDOWN_ARROW_SIZE"]
      134 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      136 LOADN                            R5 300
      137 LOADN                            R6 32
      138 CALL                             R4 2 1
      139 SETTABLEKS                       R4 R3 K46 ["SELECTOR_SIZE"]
      141 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      143 LOADN                            R5 300
      144 LOADN                            R6 50
      145 CALL                             R4 2 1
      146 SETTABLEKS                       R4 R3 K51 ["LANGUAGE_SECTION_SIZE"]
      148 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      150 LOADN                            R5 300
      151 LOADN                            R6 20
      152 CALL                             R4 2 1
      153 SETTABLEKS                       R4 R3 K52 ["LANGUAGE_INSTRUCTION_SIZE"]
      155 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      157 LOADN                            R5 90
      158 LOADN                            R6 25
      159 CALL                             R4 2 1
      160 SETTABLEKS                       R4 R3 K55 ["LOCALEID_TEXTBOX_SIZE"]
      162 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      164 LOADN                            R5 300
      165 LOADN                            R6 50
      166 CALL                             R4 2 1
      167 SETTABLEKS                       R4 R3 K56 ["PSEUDOLOCALIZATION_SECTION_SIZE"]
      169 GETIMPORT                        R4 K78 [UDim2.fromOffset]
      171 LOADN                            R5 300
      172 LOADN                            R6 25
      173 CALL                             R4 2 1
      174 SETTABLEKS                       R4 R3 K57 ["TOGGLE_ITEM_FRAME_SIZE"]
      176 GETIMPORT                        R4 K75 [UDim.new]
      178 LOADN                            R5 0
      179 LOADN                            R6 20
      180 CALL                             R4 2 1
      181 SETTABLEKS                       R4 R3 K65 ["LISTITEM_INDENT_LEFT"]
      183 GETIMPORT                        R4 K79 [UDim2.new]
      185 LOADN                            R5 1
      186 LOADN                            R6 0
      187 LOADN                            R7 0
      188 LOADN                            R8 20
      189 CALL                             R4 4 1
      190 SETTABLEKS                       R4 R3 K68 ["CHECKBOX_FRAME_SIZE"]
      192 GETUPVAL                         R4 2
      193 GETTABLEKS                       R4 R4 K81 ["Dictionary"]
      195 GETTABLEKS                       R4 R4 K82 ["join"]
      197 MOVE                             R5 R2
      198 MOVE                             R6 R3
      199 CALL                             R4 2 -1
      200 RETURN                           R4 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["RunningUnderCLI"]
        3 CALL                             R0 0 1
        4 LOADNIL                          R1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["mock"]
        9 CALL                             R2 0 1
       10 MOVE                             R1 R2
       11 JUMP                             ; [+5]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K2 ["new"]
       15 CALL                             R2 0 1
       16 MOVE                             R1 R2
       17 GETUPVAL                         R4 2
       18 CALL                             R4 0 -1
       19 NAMECALL                         R2 R1 K3 ["extend"]
       21 CALL                             R2 -1 0
       22 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Util"]
       15 GETTABLEKS                       R2 R2 K7 ["DebugFlags"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K8 ["Packages"]
       22 GETTABLEKS                       R3 R3 K9 ["Cryo"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K8 ["Packages"]
       29 GETTABLEKS                       R4 R4 K10 ["Framework"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R3 K11 ["Style"]
       34 GETTABLEKS                       R4 R4 K12 ["Themes"]
       36 GETTABLEKS                       R4 R4 K13 ["StudioTheme"]
       38 GETTABLEKS                       R5 R3 K11 ["Style"]
       40 GETTABLEKS                       R5 R5 K14 ["StyleKey"]
       42 GETTABLEKS                       R6 R3 K6 ["Util"]
       44 GETTABLEKS                       R6 R6 K15 ["Spritesheet"]
       46 DUPCLOSURE                       R7 K16 [PROTO_0]
       47 CAPTURE                          VAL R6
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R2
       50 DUPCLOSURE                       R8 K17 [PROTO_1]
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R7
       54 RETURN                           R8 1
