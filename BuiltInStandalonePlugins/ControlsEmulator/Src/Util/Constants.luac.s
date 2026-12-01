PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R1
        2 GETUPVAL                         R4 1
        3 GETTABLE                         R3 R4 R1
        4 SETTABLE                         R2 R0 R3
        5 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R1
        2 SETTABLE                         R1 R0 R2
        3 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKB                    R2 TRUE ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["KEY_NAMES_DEFINITIONS"]
        3 GETTABLE                         R2 R3 R1
        4 GETTABLEKS                       R4 R2 K1 ["keyCode"]
        6 GETTABLE                         R3 R0 R4
        7 JUMPIFNOTEQKNIL                  R3 ; [+6]
        9 GETTABLEKS                       R3 R2 K1 ["keyCode"]
       11 NEWTABLE                         R4 0 0
       13 SETTABLE                         R4 R0 R3
       14 GETTABLEKS                       R4 R2 K1 ["keyCode"]
       16 GETTABLE                         R3 R0 R4
       17 GETTABLEKS                       R4 R2 K2 ["direction"]
       19 SETTABLE                         R1 R3 R4
       20 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ControlsEmulator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["KeyNamesConstants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["Dash"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Bin"]
       27 GETTABLEKS                       R4 R4 K12 ["Common"]
       29 GETTABLEKS                       R4 R4 K13 ["preinitConstants"]
       31 CALL                             R3 1 1
       32 NEWTABLE                         R4 8 0
       34 GETIMPORT                        R5 K17 [Enum.GamepadType.Unknown]
       36 SETTABLEKS                       R5 R4 K18 ["Generic"]
       38 GETIMPORT                        R5 K20 [Enum.GamepadType.PS4]
       40 SETTABLEKS                       R5 R4 K19 ["PS4"]
       42 GETIMPORT                        R5 K22 [Enum.GamepadType.PS5]
       44 SETTABLEKS                       R5 R4 K21 ["PS5"]
       46 GETIMPORT                        R5 K24 [Enum.GamepadType.XboxOne]
       48 SETTABLEKS                       R5 R4 K23 ["XboxOne"]
       50 GETIMPORT                        R5 K17 [Enum.GamepadType.Unknown]
       52 SETTABLEKS                       R5 R4 K25 ["Quest2"]
       54 GETIMPORT                        R5 K17 [Enum.GamepadType.Unknown]
       56 SETTABLEKS                       R5 R4 K26 ["Quest3"]
       58 GETIMPORT                        R5 K17 [Enum.GamepadType.Unknown]
       60 SETTABLEKS                       R5 R4 K27 ["GenericHandheld"]
       62 GETIMPORT                        R5 K17 [Enum.GamepadType.Unknown]
       64 SETTABLEKS                       R5 R4 K28 ["TVRemote"]
       66 NEWTABLE                         R5 8 0
       68 LOADN                            R6 101
       69 SETTABLEKS                       R6 R5 K18 ["Generic"]
       71 LOADN                            R6 102
       72 SETTABLEKS                       R6 R5 K19 ["PS4"]
       74 LOADN                            R6 103
       75 SETTABLEKS                       R6 R5 K21 ["PS5"]
       77 LOADN                            R6 104
       78 SETTABLEKS                       R6 R5 K23 ["XboxOne"]
       80 LOADN                            R6 105
       81 SETTABLEKS                       R6 R5 K25 ["Quest2"]
       83 LOADN                            R6 106
       84 SETTABLEKS                       R6 R5 K26 ["Quest3"]
       86 LOADN                            R6 107
       87 SETTABLEKS                       R6 R5 K27 ["GenericHandheld"]
       89 LOADN                            R6 108
       90 SETTABLEKS                       R6 R5 K28 ["TVRemote"]
       92 NEWTABLE                         R6 2 0
       94 GETIMPORT                        R7 K31 [Enum.KeyCode.Thumbstick1]
       96 GETIMPORT                        R8 K33 [Enum.KeyCode.ButtonL3]
       98 SETTABLE                         R8 R6 R7
       99 GETIMPORT                        R7 K35 [Enum.KeyCode.Thumbstick2]
      101 GETIMPORT                        R8 K37 [Enum.KeyCode.ButtonR3]
      103 SETTABLE                         R8 R6 R7
      104 NEWTABLE                         R7 2 0
      106 GETTABLEKS                       R8 R5 K25 ["Quest2"]
      108 LOADB                            R9 1
      109 SETTABLE                         R9 R7 R8
      110 GETTABLEKS                       R8 R5 K26 ["Quest3"]
      112 LOADB                            R9 1
      113 SETTABLE                         R9 R7 R8
      114 GETTABLEKS                       R8 R2 K38 ["reduce"]
      116 GETTABLEKS                       R9 R2 K39 ["keys"]
      118 MOVE                             R10 R5
      119 CALL                             R9 1 1
      120 DUPCLOSURE                       R10 K40 [PROTO_0]
      121 CAPTURE                          VAL R4
      122 CAPTURE                          VAL R5
      123 NEWTABLE                         R11 0 0
      125 CALL                             R8 3 1
      126 GETTABLEKS                       R9 R2 K38 ["reduce"]
      128 GETTABLEKS                       R10 R2 K39 ["keys"]
      130 MOVE                             R11 R5
      131 CALL                             R10 1 1
      132 DUPCLOSURE                       R11 K41 [PROTO_1]
      133 CAPTURE                          VAL R5
      134 NEWTABLE                         R12 0 0
      136 CALL                             R9 3 1
      137 GETTABLEKS                       R10 R2 K42 ["values"]
      139 MOVE                             R11 R5
      140 CALL                             R10 1 1
      141 GETTABLEKS                       R11 R2 K43 ["filter"]
      143 MOVE                             R12 R10
      144 DUPCLOSURE                       R13 K44 [PROTO_2]
      145 CAPTURE                          VAL R7
      146 CALL                             R11 2 1
      147 GETTABLEKS                       R12 R2 K38 ["reduce"]
      149 GETTABLEKS                       R13 R2 K39 ["keys"]
      151 GETTABLEKS                       R14 R1 K45 ["KEY_NAMES_DEFINITIONS"]
      153 CALL                             R13 1 1
      154 DUPCLOSURE                       R14 K46 [PROTO_3]
      155 CAPTURE                          VAL R1
      156 NEWTABLE                         R15 0 0
      158 CALL                             R12 3 1
      159 GETTABLEKS                       R13 R3 K47 ["ANDROID_TV_1080_EMULATED_DEVICE_ID"]
      161 DUPTABLE                         R14 K96 [{["NO_CONNECTED_GAMEPAD_ID"] = , ["DEFAULT_THUMBSTICK_SIZE_RELATIVE"] = 0.3, ["DEFAULT_THUMBSTICK_SOCKET_SIZE_RELATIVE"] = 0.15, ["KEY_TO_KEY_NAME"], ["VECTOR_PRESSED"] = {0, 0, 1}, ["VECTOR_RELEASED"] = {0, 0, 0}, ["DEFAULT_ROOT_CONTAINER_INPUT_CONTEXT_STATE"], ["DEFAULT_MAPPINGS_STATE"], ["GAMEPAD_TYPE_TO_ID"], ["HAND_TRACKED_DEVICES"], ["GAMEPAD_ID_TO_ENUM"], ["GAMEPAD_ID_TO_TYPE"], ["LISTED_DEVICE_IDS"], ["MAPPING_LABELS_OFFSET_FROM_CENTER"] = 0.075, ["MAPPING_LABELS_TEXT_GAP_X"] = 0.04, ["MAPPING_LABELS_TEXT_GAP_Y"] = 0.01, ["MAPPING_LABELS_TEXT_SCALE"] = 1.8, ["THUMBSTICK_KEYCODE_TO_THUMBSTICK_CLICK"], ["NUMBER_OF_HORIZONTAL_BARS_TRIGGER"] = 10, ["MAPPINGS_KEYS_BLACKLIST"], ["DEFAULT_EMULATED_DEVICE_ID"] = "default", ["PS4_EMULATED_DEVICE_ID"] = "ps4", ["QUEST2_EMULATED_DEVICE_ID"] = "meta_quest_2", ["QUEST3_EMULATED_DEVICE_ID"] = "meta_quest_3", ["META_QUEST_3_NAME"] = "Meta Quest 3", ["GENERIC_HANDHELD_720_EMULATED_DEVICE_ID"] = "generic_handheld_720", ["GENERIC_HANDHELD_1080_EMULATED_DEVICE_ID"] = "generic_handheld_1080", ["ANDROID_TV_1080_EMULATED_DEVICE_ID"], ["TOOLTIP_SHOWN_COUNT_SETTING"] = "TooltipShownCount999", ["MAX_NUM_TOOLTIP_SHOWN"] = 3}]
      162 SETTABLEKS                       R12 R14 K54 ["KEY_TO_KEY_NAME"]
      164 DUPTABLE                         R15 K100 [{["InputChanged"] = , ["InputEnded"] = , ["InputBegan"] = }]
      165 SETTABLEKS                       R15 R14 K59 ["DEFAULT_ROOT_CONTAINER_INPUT_CONTEXT_STATE"]
      167 DUPTABLE                         R15 K114 [{["mappings"], ["mappingsOverrides"], ["gamepadId"] = , ["isUpdatingMappingForGamepadId"] = , ["isUpdatingMappingForKey"] = , ["isMappingsDialogOpen"] = False, ["latestErrorMessage"] = , ["isVRConnected"] = False, ["emulatedDeviceId"] = , ["availableDeviceIds"], ["activeVRUserCFrames"], ["shouldVRControlsRespond"] = False}]
      168 NEWTABLE                         R16 0 0
      170 SETTABLEKS                       R16 R15 K101 ["mappings"]
      172 NEWTABLE                         R16 0 0
      174 SETTABLEKS                       R16 R15 K102 ["mappingsOverrides"]
      176 SETTABLEKS                       R11 R15 K111 ["availableDeviceIds"]
      178 NEWTABLE                         R16 4 0
      180 GETIMPORT                        R17 K117 [Enum.UserCFrame.Head]
      182 LOADB                            R18 1
      183 SETTABLE                         R18 R16 R17
      184 GETIMPORT                        R17 K119 [Enum.UserCFrame.LeftHand]
      186 LOADB                            R18 1
      187 SETTABLE                         R18 R16 R17
      188 GETIMPORT                        R17 K121 [Enum.UserCFrame.RightHand]
      190 LOADB                            R18 1
      191 SETTABLE                         R18 R16 R17
      192 SETTABLEKS                       R16 R15 K112 ["activeVRUserCFrames"]
      194 SETTABLEKS                       R15 R14 K60 ["DEFAULT_MAPPINGS_STATE"]
      196 SETTABLEKS                       R5 R14 K61 ["GAMEPAD_TYPE_TO_ID"]
      198 SETTABLEKS                       R7 R14 K62 ["HAND_TRACKED_DEVICES"]
      200 SETTABLEKS                       R8 R14 K63 ["GAMEPAD_ID_TO_ENUM"]
      202 SETTABLEKS                       R9 R14 K64 ["GAMEPAD_ID_TO_TYPE"]
      204 SETTABLEKS                       R10 R14 K65 ["LISTED_DEVICE_IDS"]
      206 SETTABLEKS                       R6 R14 K74 ["THUMBSTICK_KEYCODE_TO_THUMBSTICK_CLICK"]
      208 NEWTABLE                         R15 0 2
      210 GETIMPORT                        R16 K123 [Enum.KeyCode.Backspace]
      212 GETIMPORT                        R17 K125 [Enum.KeyCode.Delete]
      214 SETLIST                          R15 R16 2 [1]
      216 SETTABLEKS                       R15 R14 K77 ["MAPPINGS_KEYS_BLACKLIST"]
      218 SETTABLEKS                       R13 R14 K47 ["ANDROID_TV_1080_EMULATED_DEVICE_ID"]
      220 RETURN                           R14 1
