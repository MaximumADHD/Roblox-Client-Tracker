PROTO_0:
        0 GETUPVAL                         R2 0
        1 NEWTABLE                         R4 0 1
        3 MOVE                             R5 R0
        4 SETLIST                          R4 R5 1 [1]
        6 NAMECALL                         R2 R2 K0 ["GetAsync"]
        8 CALL                             R2 2 1
        9 GETTABLEN                        R1 R2 1
       10 GETTABLEKS                       R2 R1 K1 ["Enabled"]
       12 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 NEWTABLE                         R5 0 1
        3 MOVE                             R6 R0
        4 SETLIST                          R5 R6 1 [1]
        6 NAMECALL                         R3 R3 K0 ["GetAsync"]
        8 CALL                             R3 2 1
        9 GETTABLEN                        R2 R3 1
       10 GETTABLEKS                       R1 R2 K1 ["Enabled"]
       12 JUMPIF                           R1 ; [+5]
       13 GETIMPORT                        R1 K4 [task.wait]
       15 LOADK                            R2 K5 [0.1]
       16 CALL                             R1 1 0
       17 JUMPBACK                         ; [-18]
       18 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["AssistantApplication"]
        2 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        4 CALL                             R1 2 1
        5 MOVE                             R3 R0
        6 NAMECALL                         R1 R1 K2 ["GetUserSettingsAsync"]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["AssistantApplication"]
        2 NAMECALL                         R2 R2 K1 ["GetPluginComponent"]
        4 CALL                             R2 2 1
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 NAMECALL                         R2 R2 K2 ["SetUserSettingsAsync"]
        9 CALL                             R2 3 0
       10 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R3 2
        4 MOVE                             R4 R0
        5 NAMECALL                         R1 R1 K0 ["RunCodeAsync"]
        7 CALL                             R1 3 -1
        8 RETURN                           R1 -1
        9 GETUPVAL                         R1 1
       10 GETUPVAL                         R3 2
       11 NAMECALL                         R1 R1 K1 ["RunBoundCodeAsync"]
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["AssistantBridge"]
        2 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        4 CALL                             R1 2 1
        5 MOVE                             R4 R0
        6 NAMECALL                         R2 R1 K2 ["BindCodeAsync"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K3 ["EngineFeatureAssistantExecuteLuauArguments"]
       12 JUMPIFEQKB                       R4 TRUE ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          VAL R3
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 MOVE                             R5 R2
       21 MOVE                             R6 R4
       22 RETURN                           R5 2

PROTO_6:
        0 SETUPVAL                         R0 0
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K0 ["Actions"]
        3 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        5 CALL                             R1 2 1
        6 SETUPVAL                         R1 1
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["fromSetting"]
        3 LOADK                            R2 K1 ["RunTools"]
        4 LOADK                            R3 K2 ["PlayersMode"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 1
        7 LOADK                            R4 K3 ["Settings"]
        8 NAMECALL                         R2 R2 K4 ["GetPluginComponent"]
       10 CALL                             R2 2 1
       11 MOVE                             R5 R1
       12 MOVE                             R6 R0
       13 NAMECALL                         R3 R2 K5 ["SetNumberAsync"]
       15 CALL                             R3 3 0
       16 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["fromSetting"]
        3 LOADK                            R2 K1 ["RunTools"]
        4 LOADK                            R3 K2 ["TestMode"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 1
        7 LOADK                            R4 K3 ["Settings"]
        8 NAMECALL                         R2 R2 K4 ["GetPluginComponent"]
       10 CALL                             R2 2 1
       11 MOVE                             R5 R1
       12 MOVE                             R6 R0
       13 NAMECALL                         R3 R2 K5 ["SetNumberAsync"]
       15 CALL                             R3 3 0
       16 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["LaunchTestMode"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 2
        7 MOVE                             R3 R0
        8 NAMECALL                         R1 R1 K1 ["ActivateAsync"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Stop"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 2
        7 MOVE                             R3 R0
        8 NAMECALL                         R1 R1 K1 ["ActivateAsync"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CleanupServerAndClients"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 2
        7 MOVE                             R3 R0
        8 NAMECALL                         R1 R1 K1 ["ActivateAsync"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["fromSetting"]
        5 LOADK                            R4 K1 ["RunTools"]
        6 LOADK                            R5 K2 ["TestMode"]
        7 CALL                             R3 2 1
        8 GETUPVAL                         R4 2
        9 LOADK                            R6 K3 ["Settings"]
       10 NAMECALL                         R4 R4 K4 ["GetPluginComponent"]
       12 CALL                             R4 2 1
       13 MOVE                             R7 R3
       14 MOVE                             R8 R2
       15 NAMECALL                         R5 R4 K5 ["SetNumberAsync"]
       17 CALL                             R5 3 0
       18 GETIMPORT                        R3 K8 [task.wait]
       20 LOADK                            R4 K9 [0.1]
       21 CALL                             R3 1 0
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K10 ["ServerAndClients"]
       25 JUMPIFNOTEQ                      R2 R3 ; [+24]
       27 FASTCALL2K                       ASSERT R1 K11 ; [+5]
       29 MOVE                             R4 R1
       30 LOADK                            R5 K11 ["playerNum is required for server and clients mode"]
       31 GETIMPORT                        R3 K13 [assert]
       33 CALL                             R3 2 0
       34 GETUPVAL                         R3 1
       35 GETTABLEKS                       R3 R3 K0 ["fromSetting"]
       37 LOADK                            R4 K1 ["RunTools"]
       38 LOADK                            R5 K14 ["PlayersMode"]
       39 CALL                             R3 2 1
       40 GETUPVAL                         R4 2
       41 LOADK                            R6 K3 ["Settings"]
       42 NAMECALL                         R4 R4 K4 ["GetPluginComponent"]
       44 CALL                             R4 2 1
       45 MOVE                             R7 R3
       46 MOVE                             R8 R1
       47 NAMECALL                         R5 R4 K5 ["SetNumberAsync"]
       49 CALL                             R5 3 0
       50 GETIMPORT                        R3 K8 [task.wait]
       52 LOADK                            R4 K9 [0.1]
       53 CALL                             R3 1 0
       54 GETUPVAL                         R3 3
       55 GETTABLEKS                       R3 R3 K15 ["LaunchTestMode"]
       57 GETUPVAL                         R4 4
       58 MOVE                             R5 R3
       59 CALL                             R4 1 0
       60 GETUPVAL                         R4 5
       61 MOVE                             R6 R3
       62 NAMECALL                         R4 R4 K16 ["ActivateAsync"]
       64 CALL                             R4 2 0
       65 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CleanupServerAndClients"]
        3 GETUPVAL                         R3 1
        4 NEWTABLE                         R5 0 1
        6 MOVE                             R6 R0
        7 SETLIST                          R5 R6 1 [1]
        9 NAMECALL                         R3 R3 K1 ["GetAsync"]
       11 CALL                             R3 2 1
       12 GETTABLEN                        R2 R3 1
       13 GETTABLEKS                       R1 R2 K2 ["Enabled"]
       15 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CleanupServerAndClients"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R3 R0
        5 NAMECALL                         R1 R1 K1 ["BindToChangedAsync"]
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_15:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["Players"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETTABLEKS                       R1 R0 K4 ["LocalPlayer"]
        8 JUMPIF                           R1 ; [+8]
        9 GETTABLEKS                       R2 R0 K5 ["PlayerAdded"]
       11 NAMECALL                         R2 R2 K6 ["Wait"]
       13 CALL                             R2 1 0
       14 GETTABLEKS                       R1 R0 K4 ["LocalPlayer"]
       16 JUMPBACK                         ; [-9]
       17 FASTCALL2K                       ASSERT R1 K7 ; [+5]
       19 MOVE                             R3 R1
       20 LOADK                            R4 K7 ["Local player not found"]
       21 GETIMPORT                        R2 K9 [assert]
       23 CALL                             R2 2 0
       24 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PlaceManagementSaveToFile"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 2
        7 MOVE                             R3 R0
        8 NAMECALL                         R1 R1 K1 ["ActivateAsync"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_17:
        0 GETIMPORT                        R1 K1 [print]
        2 LOADK                            R2 K2 ["[StudioEvalDriver] saveToRoblox %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_18:
        0 GETIMPORT                        R0 K2 [string.format]
        2 LOADK                            R1 K3 ["%.1fs"]
        3 GETIMPORT                        R3 K6 [os.clock]
        5 CALL                             R3 0 1
        6 GETUPVAL                         R4 0
        7 SUB                              R2 R3 R4
        8 CALL                             R0 2 -1
        9 RETURN                           R0 -1

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PlaceManagementSaveToRoblox"]
        3 GETIMPORT                        R1 K3 [os.clock]
        5 CALL                             R1 0 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          VAL R1
        8 LOADK                            R3 K4 ["start enabled=%*"]
        9 GETUPVAL                         R7 1
       10 NEWTABLE                         R9 0 1
       12 MOVE                             R10 R0
       13 SETLIST                          R9 R10 1 [1]
       15 NAMECALL                         R7 R7 K5 ["GetAsync"]
       17 CALL                             R7 2 1
       18 GETTABLEN                        R6 R7 1
       19 GETTABLEKS                       R5 R6 K6 ["Enabled"]
       21 NAMECALL                         R3 R3 K7 ["format"]
       23 CALL                             R3 2 1
       24 GETIMPORT                        R4 K9 [print]
       26 LOADK                            R5 K10 ["[StudioEvalDriver] saveToRoblox %*"]
       27 MOVE                             R7 R3
       28 NAMECALL                         R5 R5 K7 ["format"]
       30 CALL                             R5 2 1
       31 CALL                             R4 1 0
       32 GETUPVAL                         R5 1
       33 NEWTABLE                         R7 0 1
       35 MOVE                             R8 R0
       36 SETLIST                          R7 R8 1 [1]
       38 NAMECALL                         R5 R5 K5 ["GetAsync"]
       40 CALL                             R5 2 1
       41 GETTABLEN                        R4 R5 1
       42 GETTABLEKS                       R3 R4 K6 ["Enabled"]
       44 JUMPIF                           R3 ; [+40]
       45 GETIMPORT                        R4 K3 [os.clock]
       47 CALL                             R4 0 1
       48 SUB                              R3 R4 R1
       49 LOADN                            R4 30
       50 JUMPIFNOTLT                      R4 R3 ; [+29]
       52 LOADK                            R3 K11 ["action still disabled after %*"]
       53 GETIMPORT                        R5 K13 [string.format]
       55 LOADK                            R6 K14 ["%.1fs"]
       56 GETIMPORT                        R8 K3 [os.clock]
       58 CALL                             R8 0 1
       59 SUB                              R7 R8 R1
       60 CALL                             R5 2 1
       61 NAMECALL                         R3 R3 K7 ["format"]
       63 CALL                             R3 2 1
       64 GETIMPORT                        R4 K9 [print]
       66 LOADK                            R5 K10 ["[StudioEvalDriver] saveToRoblox %*"]
       67 MOVE                             R7 R3
       68 NAMECALL                         R5 R5 K7 ["format"]
       70 CALL                             R5 2 1
       71 CALL                             R4 1 0
       72 GETIMPORT                        R3 K16 [error]
       74 LOADK                            R4 K17 ["PlaceManagement/SaveToRoblox stayed disabled for %*s"]
       75 LOADN                            R6 30
       76 NAMECALL                         R4 R4 K7 ["format"]
       78 CALL                             R4 2 1
       79 CALL                             R3 1 0
       80 GETIMPORT                        R3 K20 [task.wait]
       82 LOADK                            R4 K21 [0.1]
       83 CALL                             R3 1 0
       84 JUMPBACK                         ; [-53]
       85 LOADK                            R3 K22 ["activating after %*"]
       86 GETIMPORT                        R5 K13 [string.format]
       88 LOADK                            R6 K14 ["%.1fs"]
       89 GETIMPORT                        R8 K3 [os.clock]
       91 CALL                             R8 0 1
       92 SUB                              R7 R8 R1
       93 CALL                             R5 2 1
       94 NAMECALL                         R3 R3 K7 ["format"]
       96 CALL                             R3 2 1
       97 GETIMPORT                        R4 K9 [print]
       99 LOADK                            R5 K10 ["[StudioEvalDriver] saveToRoblox %*"]
      100 MOVE                             R7 R3
      101 NAMECALL                         R5 R5 K7 ["format"]
      103 CALL                             R5 2 1
      104 CALL                             R4 1 0
      105 NEWCLOSURE                       R4 P1
      106 CAPTURE                          UPVAL U1
      107 CAPTURE                          VAL R0
      108 FASTPCALL                        pcall 1 ; [+2]
      109 GETIMPORT                        R3 K24 [pcall]
      111 CALL                             R3 1 2
      112 LOADK                            R5 K25 ["activate returned ok=%* result=%* elapsed=%*"]
      113 MOVE                             R7 R3
      114 FASTCALL1                        TOSTRING R4 ; [+3]
      115 MOVE                             R9 R4
      116 GETIMPORT                        R8 K27 [tostring]
      118 CALL                             R8 1 1
      119 GETIMPORT                        R9 K13 [string.format]
      121 LOADK                            R10 K14 ["%.1fs"]
      122 GETIMPORT                        R12 K3 [os.clock]
      124 CALL                             R12 0 1
      125 SUB                              R11 R12 R1
      126 CALL                             R9 2 1
      127 NAMECALL                         R5 R5 K7 ["format"]
      129 CALL                             R5 4 1
      130 GETIMPORT                        R6 K9 [print]
      132 LOADK                            R7 K10 ["[StudioEvalDriver] saveToRoblox %*"]
      133 MOVE                             R9 R5
      134 NAMECALL                         R7 R7 K7 ["format"]
      136 CALL                             R7 2 1
      137 CALL                             R6 1 0
      138 JUMPIF                           R3 ; [+12]
      139 GETIMPORT                        R5 K16 [error]
      141 LOADK                            R6 K28 ["PlaceManagement/SaveToRoblox failed: %*"]
      142 FASTCALL1                        TOSTRING R4 ; [+3]
      143 MOVE                             R9 R4
      144 GETIMPORT                        R8 K27 [tostring]
      146 CALL                             R8 1 1
      147 NAMECALL                         R6 R6 K7 ["format"]
      149 CALL                             R6 2 1
      150 CALL                             R5 1 0
      151 RETURN                           R0 0

PROTO_21:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["LoadedCode"]
        3 NAMECALL                         R0 R0 K3 ["FindFirstChild"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+3]
        7 NAMECALL                         R1 R0 K4 ["Destroy"]
        9 CALL                             R1 1 0
       10 GETIMPORT                        R1 K1 [game]
       12 LOADK                            R3 K5 ["ReplicatedStorage"]
       13 NAMECALL                         R1 R1 K6 ["GetService"]
       15 CALL                             R1 2 1
       16 GETTABLEKS                       R1 R1 K7 ["AssistantEval"]
       18 GETTABLEKS                       R1 R1 K2 ["LoadedCode"]
       20 NAMECALL                         R1 R1 K8 ["Clone"]
       22 CALL                             R1 1 1
       23 GETIMPORT                        R2 K1 [game]
       25 SETTABLEKS                       R2 R1 K9 ["Parent"]
       27 RETURN                           R0 0

PROTO_22:
        0 GETIMPORT                        R2 K2 [string.split]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["."]
        4 CALL                             R2 2 1
        5 MOVE                             R3 R1
        6 JUMPIF                           R3 ; [+17]
        7 LENGTH                           R4 R2
        8 LOADN                            R5 0
        9 JUMPIFNOTLT                      R5 R4 ; [+14]
       11 GETTABLEN                        R4 R2 1
       12 JUMPIFNOTEQKS                    R4 K4 ["game"] ; [+9]
       14 GETIMPORT                        R3 K5 [game]
       16 GETIMPORT                        R4 K8 [table.remove]
       18 MOVE                             R5 R2
       19 LOADN                            R6 1
       20 CALL                             R4 2 0
       21 JUMP                             ; [+2]
       22 LOADNIL                          R4
       23 RETURN                           R4 1
       24 MOVE                             R4 R2
       25 LOADNIL                          R5
       26 LOADNIL                          R6
       27 FORGPREP                         R4
       28 JUMPIF                           R3 ; [+2]
       29 LOADNIL                          R9
       30 RETURN                           R9 1
       31 MOVE                             R11 R8
       32 NAMECALL                         R9 R3 K9 ["FindFirstChild"]
       34 CALL                             R9 2 1
       35 MOVE                             R3 R9
       36 FORGLOOP                         R4 2 ; [-9]
       38 RETURN                           R3 1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["PlaceOpener"]
        2 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        4 CALL                             R1 2 1
        5 MOVE                             R4 R0
        6 NAMECALL                         R2 R1 K2 ["OpenFileAsync"]
        8 CALL                             R2 2 0
        9 GETIMPORT                        R2 K5 [task.wait]
       11 LOADN                            R3 1
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_24:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["ReplicatedStorage"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 LOADK                            R3 K4 ["AssistantEval"]
        7 NAMECALL                         R1 R1 K5 ["FindFirstChild"]
        9 CALL                             R1 2 1
       10 JUMPIFNOTEQKNIL                  R1 ; [+2]
       12 LOADB                            R0 0 +1
       13 LOADB                            R0 1
       14 RETURN                           R0 1

PROTO_25:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["ReplicatedStorage"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETTABLEKS                       R0 R0 K4 ["AssistantEval"]
        8 LOADK                            R2 K5 ["AssistantEvalBridge"]
        9 NAMECALL                         R0 R0 K6 ["FindFirstChild"]
       11 CALL                             R0 2 1
       12 JUMPIF                           R0 ; [+18]
       13 GETIMPORT                        R1 K9 [Instance.new]
       15 LOADK                            R2 K10 ["BindableFunction"]
       16 CALL                             R1 1 1
       17 MOVE                             R0 R1
       18 LOADK                            R1 K5 ["AssistantEvalBridge"]
       19 SETTABLEKS                       R1 R0 K11 ["Name"]
       21 GETIMPORT                        R1 K1 [game]
       23 LOADK                            R3 K2 ["ReplicatedStorage"]
       24 NAMECALL                         R1 R1 K3 ["GetService"]
       26 CALL                             R1 2 1
       27 GETTABLEKS                       R1 R1 K4 ["AssistantEval"]
       29 SETTABLEKS                       R1 R0 K12 ["Parent"]
       31 RETURN                           R0 1

PROTO_26:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Packages"]
       18 GETTABLEKS                       R3 R3 K9 ["ModelContextProtocol"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Packages"]
       25 GETTABLEKS                       R4 R4 K10 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K11 ["Util"]
       30 GETTABLEKS                       R4 R4 K12 ["StudioUri"]
       32 LOADNIL                          R5
       33 LOADNIL                          R6
       34 LOADNIL                          R7
       35 DUPTABLE                         R8 K21 [{["Test"] = 0, ["TestHere"] = 1, ["Run"] = 2, ["ServerAndClients"] = 4}]
       36 DUPTABLE                         R9 K27 [{"CleanupServerAndClients", "Stop", "LaunchTestMode", "PlaceManagementSaveToFile", "PlaceManagementSaveToRoblox"}]
       37 GETTABLEKS                       R10 R4 K28 ["fromAction"]
       39 LOADK                            R11 K29 ["RunTools"]
       40 LOADK                            R12 K22 ["CleanupServerAndClients"]
       41 CALL                             R10 2 1
       42 SETTABLEKS                       R10 R9 K22 ["CleanupServerAndClients"]
       44 GETTABLEKS                       R10 R4 K28 ["fromAction"]
       46 LOADK                            R11 K29 ["RunTools"]
       47 LOADK                            R12 K23 ["Stop"]
       48 CALL                             R10 2 1
       49 SETTABLEKS                       R10 R9 K23 ["Stop"]
       51 GETTABLEKS                       R10 R4 K28 ["fromAction"]
       53 LOADK                            R11 K29 ["RunTools"]
       54 LOADK                            R12 K24 ["LaunchTestMode"]
       55 CALL                             R10 2 1
       56 SETTABLEKS                       R10 R9 K24 ["LaunchTestMode"]
       58 GETTABLEKS                       R10 R4 K28 ["fromAction"]
       60 LOADK                            R11 K30 ["PlaceManagement"]
       61 LOADK                            R12 K31 ["SaveToFile"]
       62 CALL                             R10 2 1
       63 SETTABLEKS                       R10 R9 K25 ["PlaceManagementSaveToFile"]
       65 GETTABLEKS                       R10 R4 K28 ["fromAction"]
       67 LOADK                            R11 K30 ["PlaceManagement"]
       68 LOADK                            R12 K32 ["SaveToRoblox"]
       69 CALL                             R10 2 1
       70 SETTABLEKS                       R10 R9 K26 ["PlaceManagementSaveToRoblox"]
       72 NEWCLOSURE                       R10 P0
       73 CAPTURE                          REF R6
       74 NEWCLOSURE                       R11 P1
       75 CAPTURE                          REF R6
       76 NEWCLOSURE                       R12 P2
       77 CAPTURE                          REF R5
       78 NEWCLOSURE                       R13 P3
       79 CAPTURE                          REF R5
       80 NEWCLOSURE                       R14 P4
       81 CAPTURE                          REF R5
       82 CAPTURE                          VAL R1
       83 NEWCLOSURE                       R15 P5
       84 CAPTURE                          REF R5
       85 CAPTURE                          REF R6
       86 NEWCLOSURE                       R16 P6
       87 CAPTURE                          VAL R4
       88 CAPTURE                          REF R5
       89 NEWCLOSURE                       R17 P7
       90 CAPTURE                          VAL R4
       91 CAPTURE                          REF R5
       92 NEWCLOSURE                       R18 P8
       93 CAPTURE                          VAL R9
       94 CAPTURE                          VAL R11
       95 CAPTURE                          REF R6
       96 NEWCLOSURE                       R19 P9
       97 CAPTURE                          VAL R9
       98 CAPTURE                          VAL R11
       99 CAPTURE                          REF R6
      100 NEWCLOSURE                       R20 P10
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R11
      103 CAPTURE                          REF R6
      104 NEWCLOSURE                       R21 P11
      105 CAPTURE                          VAL R8
      106 CAPTURE                          VAL R4
      107 CAPTURE                          REF R5
      108 CAPTURE                          VAL R9
      109 CAPTURE                          VAL R11
      110 CAPTURE                          REF R6
      111 NEWCLOSURE                       R22 P12
      112 CAPTURE                          VAL R9
      113 CAPTURE                          REF R6
      114 NEWCLOSURE                       R23 P13
      115 CAPTURE                          VAL R9
      116 CAPTURE                          REF R6
      117 DUPCLOSURE                       R24 K33 [PROTO_15]
      118 NEWCLOSURE                       R25 P15
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R11
      121 CAPTURE                          REF R6
      122 DUPCLOSURE                       R26 K34 [PROTO_17]
      123 NEWCLOSURE                       R27 P17
      124 CAPTURE                          VAL R9
      125 CAPTURE                          REF R6
      126 DUPCLOSURE                       R28 K35 [PROTO_21]
      127 DUPCLOSURE                       R29 K36 [PROTO_22]
      128 NEWCLOSURE                       R30 P20
      129 CAPTURE                          REF R5
      130 DUPCLOSURE                       R31 K37 [PROTO_24]
      131 DUPCLOSURE                       R32 K38 [PROTO_25]
      132 NEWCLOSURE                       R33 P23
      133 CAPTURE                          REF R7
      134 NEWCLOSURE                       R34 P24
      135 CAPTURE                          REF R7
      136 DUPTABLE                         R35 K59 [{"RunModeEnum", "init", "getUserSettingsAsync", "setUserSettingsAsync", "loadCode", "runWithMode", "stopPlay", "cleanupServerAndClients", "waitForLocalPlayerReady", "installLoadedCode", "openPlaceFile", "savePlace", "saveToRoblox", "getInstanceByPath", "getAssistantEvalBridge", "hasAssistantEvalFolder", "setMcpClient", "getMcpClient", "isCleanupServerAndClientsAvailable", "getStopMultiPlayerTestStateChangedSignal"}]
      137 SETTABLEKS                       R8 R35 K39 ["RunModeEnum"]
      139 SETTABLEKS                       R15 R35 K40 ["init"]
      141 SETTABLEKS                       R12 R35 K41 ["getUserSettingsAsync"]
      143 SETTABLEKS                       R13 R35 K42 ["setUserSettingsAsync"]
      145 SETTABLEKS                       R14 R35 K43 ["loadCode"]
      147 SETTABLEKS                       R21 R35 K44 ["runWithMode"]
      149 SETTABLEKS                       R19 R35 K45 ["stopPlay"]
      151 SETTABLEKS                       R20 R35 K46 ["cleanupServerAndClients"]
      153 SETTABLEKS                       R24 R35 K47 ["waitForLocalPlayerReady"]
      155 SETTABLEKS                       R28 R35 K48 ["installLoadedCode"]
      157 SETTABLEKS                       R30 R35 K49 ["openPlaceFile"]
      159 SETTABLEKS                       R25 R35 K50 ["savePlace"]
      161 SETTABLEKS                       R27 R35 K51 ["saveToRoblox"]
      163 SETTABLEKS                       R29 R35 K52 ["getInstanceByPath"]
      165 SETTABLEKS                       R32 R35 K53 ["getAssistantEvalBridge"]
      167 SETTABLEKS                       R31 R35 K54 ["hasAssistantEvalFolder"]
      169 SETTABLEKS                       R33 R35 K55 ["setMcpClient"]
      171 SETTABLEKS                       R34 R35 K56 ["getMcpClient"]
      173 SETTABLEKS                       R22 R35 K57 ["isCleanupServerAndClientsAvailable"]
      175 SETTABLEKS                       R23 R35 K58 ["getStopMultiPlayerTestStateChangedSignal"]
      177 CLOSEUPVALS                      R5
      178 RETURN                           R35 1
