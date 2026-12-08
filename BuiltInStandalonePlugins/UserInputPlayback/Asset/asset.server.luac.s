PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 NAMECALL                         R0 R0 K4 ["HasInternalPermission"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Cryo"]
        7 CALL                             R1 1 1
        8 SETUPVAL                         R1 0
        9 DUPTABLE                         R1 K9 [{"mouseButton", "mouseMove", "touch", "keyboard", "gamepad"}]
       10 NEWTABLE                         R2 0 3
       12 GETIMPORT                        R3 K13 [Enum.UserInputType.MouseButton1]
       14 GETIMPORT                        R4 K15 [Enum.UserInputType.MouseButton2]
       16 GETIMPORT                        R5 K17 [Enum.UserInputType.MouseButton3]
       18 SETLIST                          R2 R3 3 [1]
       20 SETTABLEKS                       R2 R1 K4 ["mouseButton"]
       22 NEWTABLE                         R2 0 1
       24 GETIMPORT                        R3 K19 [Enum.UserInputType.MouseMovement]
       26 SETLIST                          R2 R3 1 [1]
       28 SETTABLEKS                       R2 R1 K5 ["mouseMove"]
       30 NEWTABLE                         R2 0 1
       32 GETIMPORT                        R3 K21 [Enum.UserInputType.Touch]
       34 SETLIST                          R2 R3 1 [1]
       36 SETTABLEKS                       R2 R1 K6 ["touch"]
       38 NEWTABLE                         R2 0 1
       40 GETIMPORT                        R3 K23 [Enum.UserInputType.Keyboard]
       42 SETLIST                          R2 R3 1 [1]
       44 SETTABLEKS                       R2 R1 K7 ["keyboard"]
       46 NEWTABLE                         R2 0 8
       48 GETIMPORT                        R3 K25 [Enum.UserInputType.Gamepad1]
       50 GETIMPORT                        R4 K27 [Enum.UserInputType.Gamepad2]
       52 GETIMPORT                        R5 K29 [Enum.UserInputType.Gamepad3]
       54 GETIMPORT                        R6 K31 [Enum.UserInputType.Gamepad4]
       56 GETIMPORT                        R7 K33 [Enum.UserInputType.Gamepad5]
       58 GETIMPORT                        R8 K35 [Enum.UserInputType.Gamepad6]
       60 GETIMPORT                        R9 K37 [Enum.UserInputType.Gamepad7]
       62 GETIMPORT                        R10 K39 [Enum.UserInputType.Gamepad8]
       64 SETLIST                          R2 R3 8 [1]
       66 SETTABLEKS                       R2 R1 K8 ["gamepad"]
       68 NEWTABLE                         R2 0 0
       70 GETIMPORT                        R3 K41 [pairs]
       72 MOVE                             R4 R0
       73 CALL                             R3 1 3
       74 FORGPREP_NEXT                    R3
       75 JUMPIF                           R7 ; [+9]
       76 GETUPVAL                         R8 0
       77 GETTABLEKS                       R8 R8 K42 ["List"]
       79 GETTABLEKS                       R8 R8 K43 ["join"]
       81 MOVE                             R9 R2
       82 GETTABLE                         R10 R1 R6
       83 CALL                             R8 2 1
       84 MOVE                             R2 R8
       85 FORGLOOP                         R3 2 ; [-11]
       87 GETUPVAL                         R3 2
       88 MOVE                             R5 R2
       89 NAMECALL                         R3 R3 K44 ["SetInputTypesToIgnore"]
       91 CALL                             R3 2 0
       92 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getRoduxState"]
        3 CALL                             R0 0 1
        4 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        6 MOVE                             R2 R0
        7 LOADK                            R3 K1 ["Access rodux state"]
        8 GETIMPORT                        R1 K3 [assert]
       10 CALL                             R1 2 0
       11 GETTABLEKS                       R1 R0 K4 ["playbackTab"]
       13 GETTABLEKS                       R1 R1 K5 ["shouldSetEmulationDevice"]
       15 JUMPIFNOT                        R1 ; [+42]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K6 ["getCurrentPlaybackRecordingDataObj"]
       19 CALL                             R1 0 1
       20 FASTCALL2K                       ASSERT R1 K7 ; [+5]
       22 MOVE                             R3 R1
       23 LOADK                            R4 K7 ["Could not get recording data"]
       24 GETIMPORT                        R2 K3 [assert]
       26 CALL                             R2 2 0
       27 GETTABLEKS                       R2 R1 K8 ["additionalMetadata"]
       29 GETTABLEKS                       R3 R2 K9 ["resolution"]
       31 GETTABLEKS                       R4 R2 K10 ["deviceId"]
       33 GETTABLEKS                       R5 R2 K11 ["orientation"]
       35 JUMPIFNOTEQKS                    R4 K12 ["default"] ; [+12]
       37 GETUPVAL                         R6 1
       38 LOADK                            R8 K13 ["Test Computer Device"]
       39 GETIMPORT                        R9 K16 [Vector2.new]
       41 GETTABLEN                        R10 R3 1
       42 GETTABLEN                        R11 R3 2
       43 CALL                             R9 2 -1
       44 NAMECALL                         R6 R6 K17 ["EmulatePCDeviceWithResolution"]
       46 CALL                             R6 -1 0
       47 RETURN                           R0 0
       48 GETUPVAL                         R6 1
       49 MOVE                             R8 R4
       50 NAMECALL                         R6 R6 K18 ["SetCurrentDeviceId"]
       52 CALL                             R6 2 0
       53 GETUPVAL                         R6 1
       54 MOVE                             R8 R5
       55 NAMECALL                         R6 R6 K19 ["SetCurrentOrientation"]
       57 CALL                             R6 2 0
       58 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K2 ["Src"]
        5 GETTABLEKS                       R1 R1 K3 ["Components"]
        7 GETTABLEKS                       R1 R1 K4 ["InputVisualizer"]
        9 CALL                             R0 1 1
       10 SETUPVAL                         R0 0
       11 GETIMPORT                        R0 K1 [require]
       13 GETUPVAL                         R1 1
       14 GETTABLEKS                       R1 R1 K5 ["Packages"]
       16 GETTABLEKS                       R1 R1 K6 ["Roact"]
       18 CALL                             R0 1 1
       19 SETUPVAL                         R0 2
       20 GETIMPORT                        R0 K1 [require]
       22 GETUPVAL                         R1 1
       23 GETTABLEKS                       R1 R1 K5 ["Packages"]
       25 GETTABLEKS                       R1 R1 K7 ["Framework"]
       27 CALL                             R0 1 1
       28 SETUPVAL                         R0 3
       29 GETUPVAL                         R0 3
       30 GETTABLEKS                       R0 R0 K8 ["ContextServices"]
       32 SETUPVAL                         R0 4
       33 GETUPVAL                         R0 4
       34 GETTABLEKS                       R0 R0 K9 ["Plugin"]
       36 SETUPVAL                         R0 5
       37 GETIMPORT                        R0 K1 [require]
       39 GETUPVAL                         R1 1
       40 GETTABLEKS                       R1 R1 K2 ["Src"]
       42 GETTABLEKS                       R1 R1 K10 ["Resources"]
       44 GETTABLEKS                       R1 R1 K11 ["MakeTheme"]
       46 CALL                             R0 1 1
       47 SETUPVAL                         R0 6
       48 GETUPVAL                         R0 4
       49 GETTABLEKS                       R0 R0 K12 ["provide"]
       51 NEWTABLE                         R1 0 2
       53 GETUPVAL                         R2 5
       54 GETTABLEKS                       R2 R2 K13 ["new"]
       56 GETIMPORT                        R3 K15 [plugin]
       58 CALL                             R2 1 1
       59 GETUPVAL                         R3 6
       60 CALL                             R3 0 -1
       61 SETLIST                          R1 R2 -1 [1]
       63 DUPTABLE                         R2 K16 [{"InputVisualizer"}]
       64 GETUPVAL                         R3 2
       65 GETTABLEKS                       R3 R3 K17 ["createElement"]
       67 LOADK                            R4 K18 ["ScreenGui"]
       68 DUPTABLE                         R5 K23 [{["DisplayOrder"] = 1000, ["Enabled"] = True}]
       69 DUPTABLE                         R6 K16 [{"InputVisualizer"}]
       70 GETUPVAL                         R7 2
       71 GETTABLEKS                       R7 R7 K17 ["createElement"]
       73 GETUPVAL                         R8 0
       74 CALL                             R7 1 1
       75 SETTABLEKS                       R7 R6 K4 ["InputVisualizer"]
       77 CALL                             R3 3 1
       78 SETTABLEKS                       R3 R2 K4 ["InputVisualizer"]
       80 CALL                             R0 2 1
       81 GETUPVAL                         R3 7
       82 JUMPIFEQKNIL                     R3 ; [+2]
       84 LOADB                            R2 0 +1
       85 LOADB                            R2 1
       86 FASTCALL1                        ASSERT R2 ; [+2]
       87 GETIMPORT                        R1 K25 [assert]
       89 CALL                             R1 1 0
       90 GETUPVAL                         R1 2
       91 GETTABLEKS                       R1 R1 K26 ["mount"]
       93 MOVE                             R2 R0
       94 GETUPVAL                         R3 8
       95 CALL                             R1 2 1
       96 SETUPVAL                         R1 7
       97 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K1 [require]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K2 ["Packages"]
        5 GETTABLEKS                       R1 R1 K3 ["Roact"]
        7 CALL                             R0 1 1
        8 SETUPVAL                         R0 0
        9 GETUPVAL                         R0 2
       10 JUMPIFNOT                        R0 ; [+7]
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K4 ["unmount"]
       14 GETUPVAL                         R1 2
       15 CALL                             R0 1 0
       16 LOADNIL                          R0
       17 SETUPVAL                         R0 2
       18 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R2 K1 [plugin]
        2 GETTABLEKS                       R2 R2 K2 ["HostDataModelType"]
        4 GETIMPORT                        R3 K6 [Enum.StudioDataModelType.PlayClient]
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 FASTCALL2K                       ASSERT R1 K7 ; [+4]
       12 LOADK                            R2 K7 ["Correct datamodel game state type"]
       13 GETIMPORT                        R0 K9 [assert]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 0
       17 JUMPIFNOT                        R0 ; [+6]
       18 GETUPVAL                         R0 0
       19 NAMECALL                         R0 R0 K10 ["Disconnect"]
       21 CALL                             R0 1 0
       22 LOADNIL                          R0
       23 SETUPVAL                         R0 0
       24 GETUPVAL                         R2 1
       25 GETTABLEKS                       R2 R2 K11 ["getPluginState"]
       27 CALL                             R2 0 1
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K12 ["PluginState"]
       31 GETTABLEKS                       R3 R3 K13 ["Playing"]
       33 JUMPIFEQ                         R2 R3 ; [+2]
       35 LOADB                            R1 0 +1
       36 LOADB                            R1 1
       37 FASTCALL1                        ASSERT R1 ; [+2]
       38 GETIMPORT                        R0 K9 [assert]
       40 CALL                             R0 1 0
       41 GETUPVAL                         R0 1
       42 GETTABLEKS                       R0 R0 K14 ["setPluginState"]
       44 GETUPVAL                         R1 2
       45 GETTABLEKS                       R1 R1 K12 ["PluginState"]
       47 GETTABLEKS                       R1 R1 K15 ["Default"]
       49 CALL                             R0 1 0
       50 GETIMPORT                        R0 K17 [require]
       52 GETUPVAL                         R1 4
       53 GETTABLEKS                       R1 R1 K18 ["Packages"]
       55 GETTABLEKS                       R1 R1 K19 ["Roact"]
       57 CALL                             R0 1 1
       58 SETUPVAL                         R0 3
       59 GETUPVAL                         R0 5
       60 JUMPIFNOT                        R0 ; [+7]
       61 GETUPVAL                         R0 3
       62 GETTABLEKS                       R0 R0 K20 ["unmount"]
       64 GETUPVAL                         R1 5
       65 CALL                             R0 1 0
       66 LOADNIL                          R0
       67 SETUPVAL                         R0 5
       68 GETUPVAL                         R0 6
       69 GETIMPORT                        R1 K23 [Enum.OverrideMouseIconBehavior.None]
       71 SETTABLEKS                       R1 R0 K21 ["OverrideMouseIconBehavior"]
       73 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getPluginState"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["PluginState"]
        7 GETTABLEKS                       R3 R3 K2 ["Playing"]
        9 JUMPIFEQ                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 FASTCALL1                        ASSERT R1 ; [+2]
       14 GETIMPORT                        R0 K4 [assert]
       16 CALL                             R0 1 0
       17 GETIMPORT                        R2 K6 [plugin]
       19 GETTABLEKS                       R2 R2 K7 ["HostDataModelType"]
       21 GETIMPORT                        R3 K11 [Enum.StudioDataModelType.PlayClient]
       23 JUMPIFEQ                         R2 R3 ; [+2]
       25 LOADB                            R1 0 +1
       26 LOADB                            R1 1
       27 FASTCALL2K                       ASSERT R1 K12 ; [+4]
       29 LOADK                            R2 K12 ["Correct datamodel game state type"]
       30 GETIMPORT                        R0 K4 [assert]
       32 CALL                             R0 2 0
       33 GETUPVAL                         R0 2
       34 NAMECALL                         R0 R0 K13 ["StopPlaying"]
       36 CALL                             R0 1 0
       37 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getPluginState"]
        3 CALL                             R0 0 1
        4 LOADB                            R2 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["PluginState"]
        8 GETTABLEKS                       R3 R3 K2 ["Default"]
       10 JUMPIFEQ                         R0 R3 ; [+10]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K1 ["PluginState"]
       15 GETTABLEKS                       R3 R3 K3 ["ShouldStartPlayback"]
       17 JUMPIFEQ                         R0 R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 FASTCALL1                        ASSERT R2 ; [+2]
       22 GETIMPORT                        R1 K5 [assert]
       24 CALL                             R1 1 0
       25 GETIMPORT                        R3 K7 [plugin]
       27 GETTABLEKS                       R3 R3 K8 ["HostDataModelType"]
       29 GETIMPORT                        R4 K12 [Enum.StudioDataModelType.PlayClient]
       31 JUMPIFEQ                         R3 R4 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 FASTCALL2K                       ASSERT R2 K13 ; [+4]
       37 LOADK                            R3 K13 ["Correct datamodel game state type"]
       38 GETIMPORT                        R1 K5 [assert]
       40 CALL                             R1 2 0
       41 GETUPVAL                         R1 0
       42 GETTABLEKS                       R1 R1 K14 ["getRoduxState"]
       44 CALL                             R1 0 1
       45 FASTCALL2K                       ASSERT R1 K15 ; [+5]
       47 MOVE                             R3 R1
       48 LOADK                            R4 K15 ["Access rodux state"]
       49 GETIMPORT                        R2 K5 [assert]
       51 CALL                             R2 2 0
       52 GETUPVAL                         R2 0
       53 GETTABLEKS                       R2 R2 K16 ["getCurrentPlaybackRecordingDataStr"]
       55 CALL                             R2 0 1
       56 FASTCALL2K                       ASSERT R2 K17 ; [+5]
       58 MOVE                             R4 R2
       59 LOADK                            R5 K17 ["Recording data string not found"]
       60 GETIMPORT                        R3 K5 [assert]
       62 CALL                             R3 2 0
       63 GETUPVAL                         R3 0
       64 GETTABLEKS                       R3 R3 K18 ["setPluginState"]
       66 GETUPVAL                         R4 1
       67 GETTABLEKS                       R4 R4 K1 ["PluginState"]
       69 GETTABLEKS                       R4 R4 K19 ["Disabled"]
       71 CALL                             R3 1 0
       72 GETUPVAL                         R3 2
       73 DUPTABLE                         R4 K25 [{"mouseMove", "mouseButton", "keyboard", "gamepad", "touch"}]
       74 GETTABLEKS                       R5 R1 K26 ["playbackTabFilter"]
       76 GETTABLEKS                       R5 R5 K20 ["mouseMove"]
       78 SETTABLEKS                       R5 R4 K20 ["mouseMove"]
       80 GETTABLEKS                       R5 R1 K26 ["playbackTabFilter"]
       82 GETTABLEKS                       R5 R5 K27 ["mouseClick"]
       84 SETTABLEKS                       R5 R4 K21 ["mouseButton"]
       86 GETTABLEKS                       R5 R1 K26 ["playbackTabFilter"]
       88 GETTABLEKS                       R5 R5 K22 ["keyboard"]
       90 SETTABLEKS                       R5 R4 K22 ["keyboard"]
       92 GETTABLEKS                       R5 R1 K26 ["playbackTabFilter"]
       94 GETTABLEKS                       R5 R5 K23 ["gamepad"]
       96 SETTABLEKS                       R5 R4 K23 ["gamepad"]
       98 GETTABLEKS                       R5 R1 K26 ["playbackTabFilter"]
      100 GETTABLEKS                       R5 R5 K24 ["touch"]
      102 SETTABLEKS                       R5 R4 K24 ["touch"]
      104 CALL                             R3 1 0
      105 GETUPVAL                         R3 3
      106 CALL                             R3 0 0
      107 GETIMPORT                        R3 K29 [game]
      109 LOADK                            R5 K30 ["Players"]
      110 NAMECALL                         R3 R3 K31 ["GetService"]
      112 CALL                             R3 2 1
      113 GETTABLEKS                       R3 R3 K32 ["LocalPlayer"]
      115 JUMPIFNOTEQKNIL                  R3 ; [+5]
      117 GETIMPORT                        R3 K34 [wait]
      119 CALL                             R3 0 0
      120 JUMPBACK                         ; [-14]
      121 GETIMPORT                        R3 K29 [game]
      123 NAMECALL                         R3 R3 K35 ["IsLoaded"]
      125 CALL                             R3 1 1
      126 JUMPIF                           R3 ; [+7]
      127 GETIMPORT                        R3 K29 [game]
      129 GETTABLEKS                       R3 R3 K36 ["Loaded"]
      131 NAMECALL                         R3 R3 K37 ["Wait"]
      133 CALL                             R3 1 0
      134 GETUPVAL                         R3 0
      135 GETTABLEKS                       R3 R3 K18 ["setPluginState"]
      137 GETUPVAL                         R4 1
      138 GETTABLEKS                       R4 R4 K1 ["PluginState"]
      140 GETTABLEKS                       R4 R4 K38 ["Playing"]
      142 CALL                             R3 1 0
      143 GETUPVAL                         R3 4
      144 CALL                             R3 0 0
      145 GETUPVAL                         R3 5
      146 JUMPIFNOT                        R3 ; [+6]
      147 GETUPVAL                         R3 5
      148 NAMECALL                         R3 R3 K39 ["Disconnect"]
      150 CALL                             R3 1 0
      151 LOADNIL                          R3
      152 SETUPVAL                         R3 5
      153 GETUPVAL                         R3 6
      154 GETTABLEKS                       R3 R3 K40 ["PlaybackCompleted"]
      156 GETUPVAL                         R5 7
      157 NAMECALL                         R3 R3 K41 ["Connect"]
      159 CALL                             R3 2 1
      160 SETUPVAL                         R3 5
      161 GETUPVAL                         R3 6
      162 MOVE                             R5 R2
      163 NAMECALL                         R3 R3 K42 ["StartPlayingJSON"]
      165 CALL                             R3 2 0
      166 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getPluginState"]
        3 CALL                             R0 0 1
        4 LOADB                            R2 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["PluginState"]
        8 GETTABLEKS                       R3 R3 K2 ["Default"]
       10 JUMPIFEQ                         R0 R3 ; [+10]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K1 ["PluginState"]
       15 GETTABLEKS                       R3 R3 K3 ["ShouldStartRecording"]
       17 JUMPIFEQ                         R0 R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 FASTCALL1                        ASSERT R2 ; [+2]
       22 GETIMPORT                        R1 K5 [assert]
       24 CALL                             R1 1 0
       25 GETIMPORT                        R3 K7 [plugin]
       27 GETTABLEKS                       R3 R3 K8 ["HostDataModelType"]
       29 GETIMPORT                        R4 K12 [Enum.StudioDataModelType.PlayClient]
       31 JUMPIFEQ                         R3 R4 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 FASTCALL2K                       ASSERT R2 K13 ; [+4]
       37 LOADK                            R3 K13 ["Correct datamodel game state type"]
       38 GETIMPORT                        R1 K5 [assert]
       40 CALL                             R1 2 0
       41 GETUPVAL                         R1 0
       42 GETTABLEKS                       R1 R1 K14 ["getRoduxState"]
       44 CALL                             R1 0 1
       45 FASTCALL2K                       ASSERT R1 K15 ; [+5]
       47 MOVE                             R3 R1
       48 LOADK                            R4 K15 ["Access rodux state"]
       49 GETIMPORT                        R2 K5 [assert]
       51 CALL                             R2 2 0
       52 GETUPVAL                         R2 2
       53 NAMECALL                         R2 R2 K16 ["StopRecording"]
       55 CALL                             R2 1 0
       56 GETUPVAL                         R2 0
       57 GETTABLEKS                       R2 R2 K17 ["setPluginState"]
       59 GETUPVAL                         R3 1
       60 GETTABLEKS                       R3 R3 K1 ["PluginState"]
       62 GETTABLEKS                       R3 R3 K18 ["Disabled"]
       64 CALL                             R2 1 0
       65 GETIMPORT                        R2 K20 [game]
       67 NAMECALL                         R2 R2 K21 ["IsLoaded"]
       69 CALL                             R2 1 1
       70 JUMPIF                           R2 ; [+7]
       71 GETIMPORT                        R2 K20 [game]
       73 GETTABLEKS                       R2 R2 K22 ["Loaded"]
       75 NAMECALL                         R2 R2 K23 ["Wait"]
       77 CALL                             R2 1 0
       78 GETIMPORT                        R2 K20 [game]
       80 LOADK                            R4 K24 ["Players"]
       81 NAMECALL                         R2 R2 K25 ["GetService"]
       83 CALL                             R2 2 1
       84 GETTABLEKS                       R2 R2 K26 ["LocalPlayer"]
       86 JUMPIFNOTEQKNIL                  R2 ; [+13]
       88 GETIMPORT                        R2 K20 [game]
       90 LOADK                            R4 K24 ["Players"]
       91 NAMECALL                         R2 R2 K25 ["GetService"]
       93 CALL                             R2 2 1
       94 GETTABLEKS                       R2 R2 K27 ["PlayerAdded"]
       96 NAMECALL                         R2 R2 K23 ["Wait"]
       98 CALL                             R2 1 0
       99 JUMPBACK                         ; [-22]
      100 GETUPVAL                         R2 0
      101 GETTABLEKS                       R2 R2 K17 ["setPluginState"]
      103 GETUPVAL                         R3 1
      104 GETTABLEKS                       R3 R3 K1 ["PluginState"]
      106 GETTABLEKS                       R3 R3 K28 ["Recording"]
      108 CALL                             R2 1 0
      109 GETIMPORT                        R2 K20 [game]
      111 GETTABLEKS                       R2 R2 K29 ["Workspace"]
      113 GETTABLEKS                       R2 R2 K30 ["CurrentCamera"]
      115 GETTABLEKS                       R2 R2 K31 ["ViewportSize"]
      117 FASTCALL2K                       ASSERT R2 K32 ; [+5]
      119 MOVE                             R4 R2
      120 LOADK                            R5 K32 ["Get viewport resolution"]
      121 GETIMPORT                        R3 K5 [assert]
      123 CALL                             R3 2 0
      124 GETUPVAL                         R3 3
      125 NAMECALL                         R3 R3 K33 ["GetCurrentDeviceId"]
      127 CALL                             R3 1 1
      128 FASTCALL1                        ASSERT R3 ; [+3]
      129 MOVE                             R5 R3
      130 GETIMPORT                        R4 K5 [assert]
      132 CALL                             R4 1 0
      133 GETUPVAL                         R4 3
      134 NAMECALL                         R4 R4 K34 ["GetCurrentOrientation"]
      136 CALL                             R4 1 1
      137 GETTABLEKS                       R4 R4 K35 ["Name"]
      139 FASTCALL1                        ASSERT R4 ; [+3]
      140 MOVE                             R6 R4
      141 GETIMPORT                        R5 K5 [assert]
      143 CALL                             R5 1 0
      144 DUPTABLE                         R5 K39 [{"resolution", "deviceId", "orientation"}]
      145 NEWTABLE                         R6 0 2
      147 GETTABLEKS                       R8 R2 K40 ["x"]
      149 FASTCALL1                        MATH_FLOOR R8 ; [+2]
      150 GETIMPORT                        R7 K43 [math.floor]
      152 CALL                             R7 1 1
      153 GETTABLEKS                       R9 R2 K44 ["y"]
      155 FASTCALL1                        MATH_FLOOR R9 ; [+2]
      156 GETIMPORT                        R8 K43 [math.floor]
      158 CALL                             R8 1 1
      159 SETLIST                          R6 R7 2 [1]
      161 SETTABLEKS                       R6 R5 K36 ["resolution"]
      163 SETTABLEKS                       R3 R5 K37 ["deviceId"]
      165 SETTABLEKS                       R4 R5 K38 ["orientation"]
      167 SETUPVAL                         R5 4
      168 GETUPVAL                         R5 5
      169 DUPTABLE                         R6 K50 [{"mouseMove", "mouseButton", "keyboard", "gamepad", "touch"}]
      170 GETTABLEKS                       R7 R1 K51 ["recordTabFilter"]
      172 GETTABLEKS                       R7 R7 K45 ["mouseMove"]
      174 SETTABLEKS                       R7 R6 K45 ["mouseMove"]
      176 GETTABLEKS                       R7 R1 K51 ["recordTabFilter"]
      178 GETTABLEKS                       R7 R7 K52 ["mouseClick"]
      180 SETTABLEKS                       R7 R6 K46 ["mouseButton"]
      182 GETTABLEKS                       R7 R1 K51 ["recordTabFilter"]
      184 GETTABLEKS                       R7 R7 K47 ["keyboard"]
      186 SETTABLEKS                       R7 R6 K47 ["keyboard"]
      188 GETTABLEKS                       R7 R1 K51 ["recordTabFilter"]
      190 GETTABLEKS                       R7 R7 K48 ["gamepad"]
      192 SETTABLEKS                       R7 R6 K48 ["gamepad"]
      194 GETTABLEKS                       R7 R1 K51 ["recordTabFilter"]
      196 GETTABLEKS                       R7 R7 K49 ["touch"]
      198 SETTABLEKS                       R7 R6 K49 ["touch"]
      200 CALL                             R5 1 0
      201 GETUPVAL                         R5 2
      202 NAMECALL                         R5 R5 K53 ["StartRecording"]
      204 CALL                             R5 1 0
      205 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["JSONDecode"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 SETTABLEKS                       R2 R1 K1 ["additionalMetadata"]
        8 GETTABLEKS                       R2 R1 K2 ["additionalLuaState"]
       10 JUMPIF                           R2 ; [+7]
       11 NEWTABLE                         R2 0 1
       13 LOADK                            R3 K3 ["dummy state"]
       14 SETLIST                          R2 R3 1 [1]
       16 SETTABLEKS                       R2 R1 K2 ["additionalLuaState"]
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K4 ["saveRecordingDataToDM"]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 2
       24 GETTABLEKS                       R2 R2 K5 ["setPluginState"]
       26 GETUPVAL                         R3 3
       27 GETTABLEKS                       R3 R3 K6 ["PluginState"]
       29 GETTABLEKS                       R3 R3 K7 ["Default"]
       31 CALL                             R2 1 0
       32 GETUPVAL                         R2 4
       33 JUMPIFNOT                        R2 ; [+4]
       34 GETUPVAL                         R2 4
       35 NAMECALL                         R2 R2 K8 ["Disconnect"]
       37 CALL                             R2 1 0
       38 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getPluginState"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["PluginState"]
        7 GETTABLEKS                       R3 R3 K2 ["Recording"]
        9 JUMPIFEQ                         R2 R3 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 FASTCALL1                        ASSERT R1 ; [+2]
       14 GETIMPORT                        R0 K4 [assert]
       16 CALL                             R0 1 0
       17 LOADNIL                          R0
       18 GETUPVAL                         R1 2
       19 GETTABLEKS                       R1 R1 K5 ["RecordingCompleted"]
       21 NEWCLOSURE                       R3 P0
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          REF R0
       27 NAMECALL                         R1 R1 K6 ["Connect"]
       29 CALL                             R1 2 1
       30 MOVE                             R0 R1
       31 GETUPVAL                         R1 2
       32 NAMECALL                         R1 R1 K7 ["StopRecording"]
       34 CALL                             R1 1 0
       35 CLOSEUPVALS                      R0
       36 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getPluginState"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["PluginState"]
        7 GETTABLEKS                       R1 R1 K2 ["ShouldStartRecording"]
        9 JUMPIFNOTEQ                      R0 R1 ; [+4]
       11 GETUPVAL                         R1 2
       12 CALL                             R1 0 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K1 ["PluginState"]
       17 GETTABLEKS                       R1 R1 K3 ["ShouldStartPlayback"]
       19 JUMPIFNOTEQ                      R0 R1 ; [+3]
       21 GETUPVAL                         R1 3
       22 CALL                             R1 0 0
       23 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R1 K1 [plugin]
        2 GETTABLEKS                       R1 R1 K2 ["HostDataModelTypeIsCurrent"]
        4 JUMPIFNOT                        R1 ; [+84]
        5 GETIMPORT                        R1 K6 [Enum.StudioDataModelType.Edit]
        7 JUMPIFNOTEQ                      R0 R1 ; [+81]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K7 ["setIsPlayMode"]
       12 LOADB                            R2 0
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K8 ["getPluginState"]
       17 CALL                             R1 0 1
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K9 ["PluginState"]
       21 GETTABLEKS                       R2 R2 K10 ["Recording"]
       23 JUMPIFNOTEQ                      R1 R2 ; [+4]
       25 GETUPVAL                         R2 2
       26 CALL                             R2 0 0
       27 RETURN                           R0 0
       28 GETUPVAL                         R2 1
       29 GETTABLEKS                       R2 R2 K9 ["PluginState"]
       31 GETTABLEKS                       R2 R2 K11 ["Playing"]
       33 JUMPIFNOTEQ                      R1 R2 ; [+39]
       35 GETUPVAL                         R4 0
       36 GETTABLEKS                       R4 R4 K8 ["getPluginState"]
       38 CALL                             R4 0 1
       39 GETUPVAL                         R5 1
       40 GETTABLEKS                       R5 R5 K9 ["PluginState"]
       42 GETTABLEKS                       R5 R5 K11 ["Playing"]
       44 JUMPIFEQ                         R4 R5 ; [+2]
       46 LOADB                            R3 0 +1
       47 LOADB                            R3 1
       48 FASTCALL1                        ASSERT R3 ; [+2]
       49 GETIMPORT                        R2 K13 [assert]
       51 CALL                             R2 1 0
       52 GETIMPORT                        R4 K1 [plugin]
       54 GETTABLEKS                       R4 R4 K14 ["HostDataModelType"]
       56 GETIMPORT                        R5 K16 [Enum.StudioDataModelType.PlayClient]
       58 JUMPIFEQ                         R4 R5 ; [+2]
       60 LOADB                            R3 0 +1
       61 LOADB                            R3 1
       62 FASTCALL2K                       ASSERT R3 K17 ; [+4]
       64 LOADK                            R4 K17 ["Correct datamodel game state type"]
       65 GETIMPORT                        R2 K13 [assert]
       67 CALL                             R2 2 0
       68 GETUPVAL                         R2 3
       69 NAMECALL                         R2 R2 K18 ["StopPlaying"]
       71 CALL                             R2 1 0
       72 RETURN                           R0 0
       73 GETUPVAL                         R2 1
       74 GETTABLEKS                       R2 R2 K9 ["PluginState"]
       76 GETTABLEKS                       R2 R2 K19 ["Disabled"]
       78 JUMPIFNOTEQ                      R1 R2 ; [+10]
       80 GETUPVAL                         R2 0
       81 GETTABLEKS                       R2 R2 K20 ["setPluginState"]
       83 GETUPVAL                         R3 1
       84 GETTABLEKS                       R3 R3 K9 ["PluginState"]
       86 GETTABLEKS                       R3 R3 K21 ["Default"]
       88 CALL                             R2 1 0
       89 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setupPlayClientDMEventListeners"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["connectToStartRecordButtonClicked"]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K2 ["connectToStopRecordButtonClicked"]
       12 GETUPVAL                         R1 2
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 0
       15 GETTABLEKS                       R0 R0 K3 ["connectToStartPlaybackButtonClicked"]
       17 GETUPVAL                         R1 3
       18 CALL                             R0 1 0
       19 GETUPVAL                         R0 0
       20 GETTABLEKS                       R0 R0 K4 ["connectToStopPlaybackButtonClicked"]
       22 GETUPVAL                         R1 4
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 5
       25 GETTABLEKS                       R0 R0 K5 ["FocusedDataModelSession"]
       27 GETTABLEKS                       R1 R0 K6 ["CurrentDataModelTypeAboutToChange"]
       29 DUPCLOSURE                       R3 K7 [PROTO_13]
       30 CAPTURE                          UPVAL U0
       31 CAPTURE                          UPVAL U6
       32 CAPTURE                          UPVAL U2
       33 CAPTURE                          UPVAL U7
       34 NAMECALL                         R1 R1 K8 ["Connect"]
       36 CALL                             R1 2 0
       37 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setIsPlayMode"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 1
        6 CALL                             R0 0 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K1 ["onPlayClientSessionStarted"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_16:
        0 GETIMPORT                        R0 K1 [plugin]
        2 GETTABLEKS                       R0 R0 K2 ["HostDataModelType"]
        4 GETIMPORT                        R1 K6 [Enum.StudioDataModelType.PlayClient]
        6 JUMPIFNOTEQ                      R0 R1 ; [+29]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K7 ["EnableDeveloperTools"]
       11 CALL                             R0 0 1
       12 JUMPIFNOT                        R0 ; [+23]
       13 GETIMPORT                        R0 K9 [require]
       15 GETUPVAL                         R1 2
       16 GETTABLEKS                       R1 R1 K10 ["Packages"]
       18 GETTABLEKS                       R1 R1 K11 ["DeveloperTools"]
       20 CALL                             R0 1 1
       21 GETTABLEKS                       R0 R0 K12 ["forPlugin"]
       23 GETUPVAL                         R1 2
       24 GETTABLEKS                       R1 R1 K13 ["Name"]
       26 GETIMPORT                        R2 K1 [plugin]
       28 CALL                             R0 2 1
       29 SETUPVAL                         R0 1
       30 GETUPVAL                         R0 1
       31 GETIMPORT                        R2 K1 [plugin]
       33 NAMECALL                         R0 R0 K14 ["addPluginRouter"]
       35 CALL                             R0 2 0
       36 GETIMPORT                        R0 K1 [plugin]
       38 GETTABLEKS                       R0 R0 K2 ["HostDataModelType"]
       40 GETIMPORT                        R1 K16 [Enum.StudioDataModelType.Edit]
       42 JUMPIFNOTEQ                      R0 R1 ; [+6]
       44 GETUPVAL                         R0 3
       45 GETTABLEKS                       R0 R0 K17 ["setupEditDMEventListeners"]
       47 CALL                             R0 0 0
       48 RETURN                           R0 0
       49 GETIMPORT                        R0 K1 [plugin]
       51 GETTABLEKS                       R0 R0 K2 ["HostDataModelType"]
       53 GETIMPORT                        R1 K6 [Enum.StudioDataModelType.PlayClient]
       55 JUMPIFNOTEQ                      R0 R1 ; [+40]
       57 GETUPVAL                         R0 3
       58 GETTABLEKS                       R0 R0 K18 ["getPluginEnabled"]
       60 CALL                             R0 0 1
       61 JUMPIFNOT                        R0 ; [+34]
       62 GETUPVAL                         R0 3
       63 GETTABLEKS                       R0 R0 K19 ["setIsPlayMode"]
       65 LOADB                            R1 1
       66 CALL                             R0 1 0
       67 GETUPVAL                         R0 4
       68 CALL                             R0 0 0
       69 GETUPVAL                         R0 3
       70 GETTABLEKS                       R0 R0 K20 ["onPlayClientSessionStarted"]
       72 CALL                             R0 0 0
       73 GETUPVAL                         R0 3
       74 GETTABLEKS                       R0 R0 K21 ["getPluginState"]
       76 CALL                             R0 0 1
       77 GETUPVAL                         R1 5
       78 GETTABLEKS                       R1 R1 K22 ["PluginState"]
       80 GETTABLEKS                       R1 R1 K23 ["ShouldStartRecording"]
       82 JUMPIFNOTEQ                      R0 R1 ; [+4]
       84 GETUPVAL                         R1 6
       85 CALL                             R1 0 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R1 5
       88 GETTABLEKS                       R1 R1 K22 ["PluginState"]
       90 GETTABLEKS                       R1 R1 K24 ["ShouldStartPlayback"]
       92 JUMPIFNOTEQ                      R0 R1 ; [+3]
       94 GETUPVAL                         R1 7
       95 CALL                             R1 0 0
       96 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["destroy"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FocusedDataModelSession"]
        3 GETTABLEKS                       R1 R0 K1 ["CurrentDataModelTypeAboutToChange"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U1
        7 NAMECALL                         R1 R1 K2 ["Connect"]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 2
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R1 K0 [PROTO_0]
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K2 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIF                           R0 ; [+1]
        7 LOADB                            R1 0
        8 JUMPIF                           R1 ; [+1]
        9 RETURN                           R0 0
       10 GETIMPORT                        R2 K4 [script]
       12 GETTABLEKS                       R2 R2 K5 ["Parent"]
       14 GETTABLEKS                       R2 R2 K5 ["Parent"]
       16 GETTABLEKS                       R3 R2 K6 ["Common"]
       18 GETIMPORT                        R4 K8 [require]
       20 GETTABLEKS                       R5 R3 K9 ["commonInit"]
       22 CALL                             R4 1 1
       23 MOVE                             R5 R4
       24 CALL                             R5 0 0
       25 GETIMPORT                        R5 K8 [require]
       27 GETTABLEKS                       R6 R2 K10 ["Src"]
       29 GETTABLEKS                       R6 R6 K11 ["Util"]
       31 GETTABLEKS                       R6 R6 K12 ["DebugFlags"]
       33 CALL                             R5 1 1
       34 GETTABLEKS                       R6 R5 K13 ["RunningUnderCLI"]
       36 CALL                             R6 0 1
       37 JUMPIFNOT                        R6 ; [+1]
       38 RETURN                           R0 0
       39 GETIMPORT                        R6 K15 [game]
       41 LOADK                            R8 K16 ["VirtualInputManager"]
       42 NAMECALL                         R6 R6 K17 ["GetService"]
       44 CALL                             R6 2 1
       45 GETIMPORT                        R7 K15 [game]
       47 LOADK                            R9 K18 ["StudioDeviceEmulatorService"]
       48 NAMECALL                         R7 R7 K17 ["GetService"]
       50 CALL                             R7 2 1
       51 GETIMPORT                        R8 K15 [game]
       53 LOADK                            R10 K19 ["HttpService"]
       54 NAMECALL                         R8 R8 K17 ["GetService"]
       56 CALL                             R8 2 1
       57 GETIMPORT                        R9 K15 [game]
       59 LOADK                            R11 K20 ["CoreGui"]
       60 NAMECALL                         R9 R9 K17 ["GetService"]
       62 CALL                             R9 2 1
       63 GETIMPORT                        R10 K15 [game]
       65 LOADK                            R12 K21 ["UserInputService"]
       66 NAMECALL                         R10 R10 K17 ["GetService"]
       68 CALL                             R10 2 1
       69 GETIMPORT                        R11 K23 [plugin]
       71 GETTABLEKS                       R11 R11 K24 ["MultipleDocumentInterfaceInstance"]
       73 GETIMPORT                        R12 K8 [require]
       75 GETTABLEKS                       R13 R2 K10 ["Src"]
       77 GETTABLEKS                       R13 R13 K11 ["Util"]
       79 GETTABLEKS                       R13 R13 K25 ["DMBridge"]
       81 CALL                             R12 1 1
       82 GETIMPORT                        R13 K8 [require]
       84 GETTABLEKS                       R14 R2 K10 ["Src"]
       86 GETTABLEKS                       R14 R14 K26 ["Types"]
       88 CALL                             R13 1 1
       89 GETIMPORT                        R14 K8 [require]
       91 GETTABLEKS                       R15 R2 K10 ["Src"]
       93 GETTABLEKS                       R15 R15 K11 ["Util"]
       95 GETTABLEKS                       R15 R15 K27 ["Enums"]
       97 CALL                             R14 1 1
       98 LOADNIL                          R15
       99 LOADNIL                          R16
      100 LOADNIL                          R17
      101 LOADNIL                          R18
      102 LOADNIL                          R19
      103 LOADNIL                          R20
      104 LOADNIL                          R21
      105 GETTABLEKS                       R22 R12 K28 ["setPluginObject"]
      107 GETIMPORT                        R23 K23 [plugin]
      109 CALL                             R22 1 0
      110 LOADNIL                          R22
      111 NEWCLOSURE                       R23 P1
      112 CAPTURE                          REF R16
      113 CAPTURE                          VAL R2
      114 CAPTURE                          VAL R6
      115 DUPCLOSURE                       R24 K29 [PROTO_2]
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R7
      118 LOADNIL                          R25
      119 NEWCLOSURE                       R26 P3
      120 CAPTURE                          REF R25
      121 LOADNIL                          R27
      122 NEWCLOSURE                       R28 P4
      123 CAPTURE                          REF R15
      124 CAPTURE                          VAL R2
      125 CAPTURE                          REF R17
      126 CAPTURE                          REF R18
      127 CAPTURE                          REF R19
      128 CAPTURE                          REF R20
      129 CAPTURE                          REF R21
      130 CAPTURE                          REF R27
      131 CAPTURE                          VAL R9
      132 NEWCLOSURE                       R29 P5
      133 CAPTURE                          REF R17
      134 CAPTURE                          VAL R2
      135 CAPTURE                          REF R27
      136 NEWCLOSURE                       R30 P6
      137 CAPTURE                          REF R25
      138 CAPTURE                          VAL R12
      139 CAPTURE                          VAL R14
      140 CAPTURE                          REF R17
      141 CAPTURE                          VAL R2
      142 CAPTURE                          REF R27
      143 CAPTURE                          VAL R10
      144 DUPCLOSURE                       R31 K30 [PROTO_7]
      145 CAPTURE                          VAL R12
      146 CAPTURE                          VAL R14
      147 CAPTURE                          VAL R6
      148 NEWCLOSURE                       R32 P8
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R14
      151 CAPTURE                          VAL R23
      152 CAPTURE                          VAL R28
      153 CAPTURE                          VAL R24
      154 CAPTURE                          REF R25
      155 CAPTURE                          VAL R6
      156 CAPTURE                          VAL R30
      157 NEWCLOSURE                       R33 P9
      158 CAPTURE                          VAL R12
      159 CAPTURE                          VAL R14
      160 CAPTURE                          VAL R6
      161 CAPTURE                          VAL R7
      162 CAPTURE                          REF R22
      163 CAPTURE                          VAL R23
      164 NEWCLOSURE                       R34 P10
      165 CAPTURE                          VAL R12
      166 CAPTURE                          VAL R14
      167 CAPTURE                          VAL R6
      168 CAPTURE                          VAL R8
      169 CAPTURE                          REF R22
      170 DUPCLOSURE                       R35 K31 [PROTO_12]
      171 CAPTURE                          VAL R12
      172 CAPTURE                          VAL R14
      173 CAPTURE                          VAL R33
      174 CAPTURE                          VAL R32
      175 DUPCLOSURE                       R36 K32 [PROTO_14]
      176 CAPTURE                          VAL R12
      177 CAPTURE                          VAL R33
      178 CAPTURE                          VAL R34
      179 CAPTURE                          VAL R32
      180 CAPTURE                          VAL R31
      181 CAPTURE                          VAL R11
      182 CAPTURE                          VAL R14
      183 CAPTURE                          VAL R6
      184 DUPCLOSURE                       R37 K33 [PROTO_15]
      185 CAPTURE                          VAL R12
      186 CAPTURE                          VAL R36
      187 LOADNIL                          R38
      188 NEWCLOSURE                       R39 P14
      189 CAPTURE                          VAL R5
      190 CAPTURE                          REF R38
      191 CAPTURE                          VAL R2
      192 CAPTURE                          VAL R12
      193 CAPTURE                          VAL R36
      194 CAPTURE                          VAL R14
      195 CAPTURE                          VAL R33
      196 CAPTURE                          VAL R32
      197 NEWCLOSURE                       R40 P15
      198 CAPTURE                          VAL R11
      199 CAPTURE                          REF R38
      200 CAPTURE                          VAL R39
      201 GETTABLEKS                       R41 R11 K34 ["FocusedDataModelSession"]
      203 GETTABLEKS                       R42 R41 K35 ["CurrentDataModelTypeAboutToChange"]
      205 NEWCLOSURE                       R44 P16
      206 CAPTURE                          REF R38
      207 NAMECALL                         R42 R42 K36 ["Connect"]
      209 CALL                             R42 2 0
      210 MOVE                             R42 R39
      211 CALL                             R42 0 0
      212 CLOSEUPVALS                      R15
      213 RETURN                           R0 0
