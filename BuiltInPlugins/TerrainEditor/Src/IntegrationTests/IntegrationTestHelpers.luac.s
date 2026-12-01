PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K1 [{"AppContainer"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["createElement"]
        5 GETUPVAL                         R4 2
        6 DUPTABLE                         R5 K4 [{"Size"}]
        7 GETIMPORT                        R6 K7 [UDim2.new]
        9 LOADN                            R7 0
       10 LOADN                            R8 500
       11 LOADN                            R9 1
       12 LOADN                            R10 0
       13 CALL                             R6 4 1
       14 SETTABLEKS                       R6 R5 K3 ["Size"]
       16 DUPTABLE                         R6 K9 [{"App"}]
       17 GETUPVAL                         R7 1
       18 GETTABLEKS                       R7 R7 K2 ["createElement"]
       20 GETUPVAL                         R8 3
       21 CALL                             R7 1 1
       22 SETTABLEKS                       R7 R6 K8 ["App"]
       24 CALL                             R3 3 1
       25 SETTABLEKS                       R3 R2 K0 ["AppContainer"]
       27 MOVE                             R3 R0
       28 CALL                             R1 2 1
       29 GETUPVAL                         R2 4
       30 MOVE                             R3 R1
       31 CALL                             R2 1 0
       32 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getByText"]
        3 LOADK                            R2 K1 ["Studio.Test.Tabs.%*:[]"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 CALL                             R1 1 1
        9 GETTABLEKS                       R1 R1 K3 ["Parent"]
       11 GETTABLEKS                       R1 R1 K3 ["Parent"]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K4 ["fireEvent"]
       16 GETTABLEKS                       R2 R2 K5 ["click"]
       18 MOVE                             R3 R1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_2:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 CALL                             R2 0 1
        3 JUMPIFNOT                        R2 ; [+16]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["getByText"]
        7 LOADK                            R3 K1 ["Studio.Test.BaseTool.%*:[]"]
        8 MOVE                             R5 R0
        9 NAMECALL                         R3 R3 K2 ["format"]
       11 CALL                             R3 2 1
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R2 R2 K3 ["Parent"]
       15 GETTABLEKS                       R2 R2 K4 ["ButtonContainer"]
       17 GETTABLEKS                       R1 R2 K5 ["Button"]
       19 JUMP                             ; [+13]
       20 GETUPVAL                         R2 1
       21 GETTABLEKS                       R2 R2 K0 ["getByText"]
       23 LOADK                            R3 K1 ["Studio.Test.BaseTool.%*:[]"]
       24 MOVE                             R5 R0
       25 NAMECALL                         R3 R3 K2 ["format"]
       27 CALL                             R3 2 1
       28 CALL                             R2 1 1
       29 GETTABLEKS                       R2 R2 K3 ["Parent"]
       31 GETTABLEKS                       R1 R2 K3 ["Parent"]
       33 GETUPVAL                         R2 2
       34 GETTABLEKS                       R2 R2 K6 ["fireEvent"]
       36 GETTABLEKS                       R2 R2 K7 ["click"]
       38 MOVE                             R3 R1
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["Move"]
        2 NAMECALL                         R2 R2 K1 ["Fire"]
        4 CALL                             R2 1 0
        5 DUPTABLE                         R4 K4 [{["cycles"] = 1}]
        6 NAMECALL                         R2 R1 K5 ["startOperation"]
        8 CALL                             R2 2 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_operation"]
        3 LOADNIL                          R1
        4 SETTABLEKS                       R1 R0 K1 ["_budget"]
        6 GETIMPORT                        R0 K3 [wait]
        8 LOADK                            R1 K4 [0.1]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["Move"]
        2 NAMECALL                         R2 R2 K1 ["Fire"]
        4 CALL                             R2 1 0
        5 GETTABLEKS                       R2 R0 K2 ["Button1Down"]
        7 NAMECALL                         R2 R2 K1 ["Fire"]
        9 CALL                             R2 1 0
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K3 ["act"]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R1
       15 CALL                             R2 1 0
       16 GETTABLEKS                       R2 R0 K4 ["Button1Up"]
       18 NAMECALL                         R2 R2 K1 ["Fire"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getByText"]
        3 LOADK                            R3 K1 ["Studio.Test.%*.%*:[]"]
        4 MOVE                             R5 R0
        5 MOVE                             R6 R1
        6 NAMECALL                         R3 R3 K2 ["format"]
        8 CALL                             R3 3 1
        9 CALL                             R2 1 1
       10 GETTABLEKS                       R2 R2 K3 ["Parent"]
       12 GETTABLEKS                       R2 R2 K3 ["Parent"]
       14 GETTABLEKS                       R2 R2 K3 ["Parent"]
       16 GETTABLEKS                       R2 R2 K4 ["Property"]
       18 LOADK                            R5 K5 ["PropertyCell"]
       19 NAMECALL                         R3 R2 K6 ["FindFirstChild"]
       21 CALL                             R3 2 1
       22 JUMPIFNOT                        R3 ; [+5]
       23 GETTABLEKS                       R3 R2 K5 ["PropertyCell"]
       25 GETTABLEKS                       R3 R3 K7 ["Content"]
       27 RETURN                           R3 1
       28 GETTABLEKS                       R3 R2 K7 ["Content"]
       30 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetSettingsContainer"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 LOADK                            R6 K1 ["TextBox"]
        7 LOADB                            R7 1
        8 NAMECALL                         R4 R3 K2 ["FindFirstChildWhichIsA"]
       10 CALL                             R4 3 1
       11 NAMECALL                         R5 R4 K3 ["CaptureFocus"]
       13 CALL                             R5 1 0
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K4 ["fireEvent"]
       17 GETTABLEKS                       R5 R5 K5 ["change"]
       19 MOVE                             R6 R4
       20 DUPTABLE                         R7 K7 [{"target"}]
       21 DUPTABLE                         R8 K9 [{"Text"}]
       22 FASTCALL1                        TOSTRING R2 ; [+3]
       23 MOVE                             R10 R2
       24 GETIMPORT                        R9 K11 [tostring]
       26 CALL                             R9 1 1
       27 SETTABLEKS                       R9 R8 K8 ["Text"]
       29 SETTABLEKS                       R8 R7 K6 ["target"]
       31 CALL                             R5 2 0
       32 NAMECALL                         R5 R4 K12 ["ReleaseFocus"]
       34 CALL                             R5 1 0
       35 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["LayoutOrder"]
        2 GETTABLEKS                       R4 R1 K0 ["LayoutOrder"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetSettingsContainer"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 NAMECALL                         R4 R3 K1 ["GetChildren"]
        8 CALL                             R4 1 1
        9 NEWTABLE                         R5 0 0
       11 MOVE                             R6 R4
       12 LOADNIL                          R7
       13 LOADNIL                          R8
       14 FORGPREP                         R6
       15 LOADK                            R13 K2 ["Frame"]
       16 NAMECALL                         R11 R10 K3 ["IsA"]
       18 CALL                             R11 2 1
       19 JUMPIFNOT                        R11 ; [+10]
       20 MOVE                             R12 R5
       21 LOADK                            R15 K4 ["TextBox"]
       22 LOADB                            R16 1
       23 NAMECALL                         R13 R10 K5 ["FindFirstChildWhichIsA"]
       25 CALL                             R13 3 -1
       26 FASTCALL                         TABLE_INSERT ; [+2]
       27 GETIMPORT                        R11 K8 [table.insert]
       29 CALL                             R11 -1 0
       30 FORGLOOP                         R6 2 ; [-16]
       32 GETIMPORT                        R6 K10 [table.sort]
       34 MOVE                             R7 R5
       35 DUPCLOSURE                       R8 K11 [PROTO_8]
       36 CALL                             R6 2 0
       37 GETTABLEN                        R6 R5 1
       38 NAMECALL                         R6 R6 K12 ["CaptureFocus"]
       40 CALL                             R6 1 0
       41 GETUPVAL                         R6 1
       42 GETTABLEKS                       R6 R6 K13 ["fireEvent"]
       44 GETTABLEKS                       R6 R6 K14 ["change"]
       46 GETTABLEN                        R7 R5 1
       47 DUPTABLE                         R8 K16 [{"target"}]
       48 DUPTABLE                         R9 K18 [{"Text"}]
       49 GETTABLEKS                       R11 R2 K19 ["X"]
       51 FASTCALL1                        TOSTRING R11 ; [+2]
       52 GETIMPORT                        R10 K21 [tostring]
       54 CALL                             R10 1 1
       55 SETTABLEKS                       R10 R9 K17 ["Text"]
       57 SETTABLEKS                       R9 R8 K15 ["target"]
       59 CALL                             R6 2 0
       60 GETTABLEN                        R6 R5 1
       61 NAMECALL                         R6 R6 K22 ["ReleaseFocus"]
       63 CALL                             R6 1 0
       64 GETTABLEN                        R6 R5 2
       65 NAMECALL                         R6 R6 K12 ["CaptureFocus"]
       67 CALL                             R6 1 0
       68 GETUPVAL                         R6 1
       69 GETTABLEKS                       R6 R6 K13 ["fireEvent"]
       71 GETTABLEKS                       R6 R6 K14 ["change"]
       73 GETTABLEN                        R7 R5 2
       74 DUPTABLE                         R8 K16 [{"target"}]
       75 DUPTABLE                         R9 K18 [{"Text"}]
       76 GETTABLEKS                       R11 R2 K23 ["Y"]
       78 FASTCALL1                        TOSTRING R11 ; [+2]
       79 GETIMPORT                        R10 K21 [tostring]
       81 CALL                             R10 1 1
       82 SETTABLEKS                       R10 R9 K17 ["Text"]
       84 SETTABLEKS                       R9 R8 K15 ["target"]
       86 CALL                             R6 2 0
       87 GETTABLEN                        R6 R5 2
       88 NAMECALL                         R6 R6 K22 ["ReleaseFocus"]
       90 CALL                             R6 1 0
       91 GETTABLEN                        R6 R5 3
       92 NAMECALL                         R6 R6 K12 ["CaptureFocus"]
       94 CALL                             R6 1 0
       95 GETUPVAL                         R6 1
       96 GETTABLEKS                       R6 R6 K13 ["fireEvent"]
       98 GETTABLEKS                       R6 R6 K14 ["change"]
      100 GETTABLEN                        R7 R5 3
      101 DUPTABLE                         R8 K16 [{"target"}]
      102 DUPTABLE                         R9 K18 [{"Text"}]
      103 GETTABLEKS                       R11 R2 K24 ["Z"]
      105 FASTCALL1                        TOSTRING R11 ; [+2]
      106 GETIMPORT                        R10 K21 [tostring]
      108 CALL                             R10 1 1
      109 SETTABLEKS                       R10 R9 K17 ["Text"]
      111 SETTABLEKS                       R9 R8 K15 ["target"]
      113 CALL                             R6 2 0
      114 GETTABLEN                        R6 R5 3
      115 NAMECALL                         R6 R6 K22 ["ReleaseFocus"]
      117 CALL                             R6 1 0
      118 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetSettingsContainer"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 MOVE                             R6 R2
        7 LOADB                            R7 1
        8 NAMECALL                         R4 R3 K1 ["FindFirstChild"]
       10 CALL                             R4 3 1
       11 GETTABLEKS                       R5 R4 K2 ["Contents"]
       13 GETTABLEKS                       R5 R5 K3 ["TextButton"]
       15 GETUPVAL                         R6 1
       16 GETTABLEKS                       R6 R6 K4 ["fireEvent"]
       18 GETTABLEKS                       R6 R6 K5 ["click"]
       20 MOVE                             R7 R5
       21 CALL                             R6 1 0
       22 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetSettingsContainer"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 NAMECALL                         R4 R3 K1 ["GetChildren"]
        8 CALL                             R4 1 3
        9 FORGPREP                         R4
       10 LOADK                            R11 K2 ["ImageButton"]
       11 NAMECALL                         R9 R8 K3 ["IsA"]
       13 CALL                             R9 2 1
       14 JUMPIFNOT                        R9 ; [+12]
       15 GETTABLEKS                       R9 R8 K4 ["Text"]
       17 JUMPIFNOTEQ                      R9 R2 ; [+9]
       19 GETUPVAL                         R9 1
       20 GETTABLEKS                       R9 R9 K5 ["fireEvent"]
       22 GETTABLEKS                       R9 R9 K6 ["click"]
       24 MOVE                             R10 R8
       25 CALL                             R9 1 0
       26 RETURN                           R0 0
       27 FORGLOOP                         R4 2 ; [-18]
       29 RETURN                           R0 0

PROTO_12:
        0 LOADK                            R3 K0 ["ScrollingFrame"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstAncestorWhichIsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+15]
        5 GETIMPORT                        R2 K4 [Vector2.new]
        7 LOADN                            R3 0
        8 GETTABLEKS                       R5 R0 K5 ["AbsolutePosition"]
       10 GETTABLEKS                       R5 R5 K6 ["Y"]
       12 GETTABLEKS                       R6 R1 K5 ["AbsolutePosition"]
       14 GETTABLEKS                       R6 R6 K6 ["Y"]
       16 SUB                              R4 R5 R6
       17 CALL                             R2 2 1
       18 SETTABLEKS                       R2 R1 K7 ["CanvasPosition"]
       20 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetSettingsContainer"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 LOADK                            R6 K1 ["TextButton"]
        7 NAMECALL                         R4 R2 K2 ["IsA"]
        9 CALL                             R4 2 1
       10 JUMPIFNOT                        R4 ; [+2]
       11 MOVE                             R3 R2
       12 JUMP                             ; [+5]
       13 LOADK                            R5 K1 ["TextButton"]
       14 LOADB                            R6 1
       15 NAMECALL                         R3 R2 K3 ["FindFirstChildWhichIsA"]
       17 CALL                             R3 3 1
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K4 ["MaybeScrollTo"]
       21 MOVE                             R5 R3
       22 CALL                             R4 1 0
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K5 ["fireEvent"]
       26 GETTABLEKS                       R4 R4 K6 ["click"]
       28 MOVE                             R5 R3
       29 CALL                             R4 1 0
       30 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GetSettingsContainer"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 1
        6 LOADK                            R6 K1 ["ScrollingFrame"]
        7 LOADB                            R7 1
        8 NAMECALL                         R4 R3 K2 ["FindFirstChildWhichIsA"]
       10 CALL                             R4 3 1
       11 NAMECALL                         R5 R4 K3 ["GetChildren"]
       13 CALL                             R5 1 3
       14 FORGPREP                         R5
       15 LOADK                            R12 K4 ["MeshPart"]
       16 NAMECALL                         R10 R9 K2 ["FindFirstChildWhichIsA"]
       18 CALL                             R10 2 1
       19 GETTABLEKS                       R11 R10 K5 ["Material"]
       21 JUMPIFNOTEQ                      R11 R2 ; [+8]
       23 GETUPVAL                         R11 1
       24 GETTABLEKS                       R11 R11 K6 ["fireEvent"]
       26 GETTABLEKS                       R11 R11 K7 ["click"]
       28 MOVE                             R12 R9
       29 CALL                             R11 1 0
       30 FORGLOOP                         R5 2 ; [-16]
       32 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["GetSettingsContainer"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 CALL                             R4 2 1
        6 LOADK                            R7 K1 ["TextButton"]
        7 LOADB                            R8 1
        8 NAMECALL                         R5 R4 K2 ["FindFirstChildWhichIsA"]
       10 CALL                             R5 3 1
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K3 ["fireEvent"]
       14 GETTABLEKS                       R6 R6 K4 ["click"]
       16 MOVE                             R7 R5
       17 CALL                             R6 1 0
       18 GETUPVAL                         R6 2
       19 GETTABLEKS                       R6 R6 K5 ["getByText"]
       21 LOADK                            R7 K6 ["Studio.Test.%*.%*:[]"]
       22 MOVE                             R9 R2
       23 MOVE                             R10 R3
       24 NAMECALL                         R7 R7 K7 ["format"]
       26 CALL                             R7 3 1
       27 CALL                             R6 1 1
       28 LOADK                            R8 K1 ["TextButton"]
       29 NAMECALL                         R6 R6 K8 ["FindFirstAncestorWhichIsA"]
       31 CALL                             R6 2 1
       32 GETUPVAL                         R7 1
       33 GETTABLEKS                       R7 R7 K3 ["fireEvent"]
       35 GETTABLEKS                       R7 R7 K4 ["click"]
       37 MOVE                             R8 R6
       38 CALL                             R7 1 0
       39 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetSettingsContainer"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 LOADK                            R5 K1 ["TextButton"]
        7 LOADB                            R6 1
        8 NAMECALL                         R3 R2 K2 ["FindFirstChildWhichIsA"]
       10 CALL                             R3 3 1
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K3 ["fireEvent"]
       14 GETTABLEKS                       R4 R4 K4 ["click"]
       16 MOVE                             R5 R3
       17 CALL                             R4 1 0
       18 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["GetSettingsContainer"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 CALL                             R4 2 1
        6 LOADK                            R7 K1 ["MinSlope"]
        7 LOADB                            R8 1
        8 NAMECALL                         R5 R4 K2 ["FindFirstChild"]
       10 CALL                             R5 3 1
       11 LOADK                            R7 K3 ["TextBox"]
       12 LOADB                            R8 1
       13 NAMECALL                         R5 R5 K4 ["FindFirstChildWhichIsA"]
       15 CALL                             R5 3 1
       16 LOADK                            R8 K5 ["MaxSlope"]
       17 LOADB                            R9 1
       18 NAMECALL                         R6 R4 K2 ["FindFirstChild"]
       20 CALL                             R6 3 1
       21 LOADK                            R8 K3 ["TextBox"]
       22 LOADB                            R9 1
       23 NAMECALL                         R6 R6 K4 ["FindFirstChildWhichIsA"]
       25 CALL                             R6 3 1
       26 NAMECALL                         R7 R5 K6 ["CaptureFocus"]
       28 CALL                             R7 1 0
       29 GETUPVAL                         R7 1
       30 GETTABLEKS                       R7 R7 K7 ["fireEvent"]
       32 GETTABLEKS                       R7 R7 K8 ["change"]
       34 MOVE                             R8 R5
       35 DUPTABLE                         R9 K10 [{"target"}]
       36 DUPTABLE                         R10 K12 [{"Text"}]
       37 FASTCALL1                        TOSTRING R2 ; [+3]
       38 MOVE                             R12 R2
       39 GETIMPORT                        R11 K14 [tostring]
       41 CALL                             R11 1 1
       42 SETTABLEKS                       R11 R10 K11 ["Text"]
       44 SETTABLEKS                       R10 R9 K9 ["target"]
       46 CALL                             R7 2 0
       47 NAMECALL                         R7 R5 K15 ["ReleaseFocus"]
       49 CALL                             R7 1 0
       50 NAMECALL                         R7 R6 K6 ["CaptureFocus"]
       52 CALL                             R7 1 0
       53 GETUPVAL                         R7 1
       54 GETTABLEKS                       R7 R7 K7 ["fireEvent"]
       56 GETTABLEKS                       R7 R7 K8 ["change"]
       58 MOVE                             R8 R6
       59 DUPTABLE                         R9 K10 [{"target"}]
       60 DUPTABLE                         R10 K12 [{"Text"}]
       61 FASTCALL1                        TOSTRING R3 ; [+3]
       62 MOVE                             R12 R3
       63 GETIMPORT                        R11 K14 [tostring]
       65 CALL                             R11 1 1
       66 SETTABLEKS                       R11 R10 K11 ["Text"]
       68 SETTABLEKS                       R10 R9 K9 ["target"]
       70 CALL                             R7 2 0
       71 NAMECALL                         R7 R6 K15 ["ReleaseFocus"]
       73 CALL                             R7 1 0
       74 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getByText"]
        3 LOADK                            R3 K1 ["Studio.Test.Category.ElevationSettings:[]"]
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R2 R2 K2 ["Parent"]
        7 GETTABLEKS                       R2 R2 K2 ["Parent"]
        9 MOVE                             R4 R0
       10 LOADB                            R5 1
       11 NAMECALL                         R2 R2 K3 ["FindFirstChild"]
       13 CALL                             R2 3 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K4 ["dragElementBy"]
       17 MOVE                             R4 R2
       18 GETIMPORT                        R5 K7 [Vector2.new]
       20 LOADN                            R6 0
       21 MOVE                             R7 R1
       22 CALL                             R5 2 1
       23 DUPTABLE                         R6 K14 [{["applyInset"] = True, ["dragSteps"] = 1, ["scrollIntoView"] = False}]
       24 CALL                             R3 3 0
       25 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["UpperKnob"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["LowerKnob"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getByText"]
        3 LOADK                            R1 K1 ["Studio.Test.Category.ElevationSettings:[]"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 LOADK                            R2 K3 ["Delete"]
       10 LOADB                            R3 1
       11 NAMECALL                         R0 R0 K4 ["FindFirstChild"]
       13 CALL                             R0 3 1
       14 LOADK                            R2 K5 ["TextButton"]
       15 LOADB                            R3 1
       16 NAMECALL                         R0 R0 K6 ["FindFirstChildWhichIsA"]
       18 CALL                             R0 3 1
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K7 ["fireEvent"]
       22 GETTABLEKS                       R1 R1 K8 ["click"]
       24 MOVE                             R2 R0
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getByText"]
        3 LOADK                            R1 K1 ["Studio.Test.Category.ElevationSettings:[]"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 LOADK                            R2 K3 ["AddMaterial"]
       10 LOADB                            R3 1
       11 NAMECALL                         R0 R0 K4 ["FindFirstChild"]
       13 CALL                             R0 3 1
       14 LOADK                            R2 K5 ["TextButton"]
       15 LOADB                            R3 1
       16 NAMECALL                         R0 R0 K6 ["FindFirstChildWhichIsA"]
       18 CALL                             R0 3 1
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R1 R1 K7 ["fireEvent"]
       22 GETTABLEKS                       R1 R1 K8 ["click"]
       24 MOVE                             R2 R0
       25 CALL                             R1 1 0
       26 RETURN                           R0 0

PROTO_23:
        0 LOADNIL                          R2
        1 GETUPVAL                         R3 0
        2 CALL                             R3 0 1
        3 JUMPIFNOT                        R3 ; [+12]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["getByTestId"]
        7 LOADK                            R4 K1 ["button-Studio.Test.%*.%*:[]"]
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 NAMECALL                         R4 R4 K2 ["format"]
       12 CALL                             R4 3 1
       13 CALL                             R3 1 1
       14 MOVE                             R2 R3
       15 JUMP                             ; [+15]
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K3 ["getByText"]
       19 LOADK                            R4 K4 ["Studio.Test.%*.%*:[]"]
       20 MOVE                             R6 R0
       21 MOVE                             R7 R1
       22 NAMECALL                         R4 R4 K2 ["format"]
       24 CALL                             R4 3 1
       25 CALL                             R3 1 1
       26 LOADK                            R5 K5 ["TextButton"]
       27 NAMECALL                         R3 R3 K6 ["FindFirstAncestorWhichIsA"]
       29 CALL                             R3 2 1
       30 MOVE                             R2 R3
       31 GETUPVAL                         R3 2
       32 GETTABLEKS                       R3 R3 K7 ["MaybeScrollTo"]
       34 MOVE                             R4 R2
       35 CALL                             R3 1 0
       36 GETUPVAL                         R3 3
       37 GETTABLEKS                       R3 R3 K8 ["fireEvent"]
       39 GETTABLEKS                       R3 R3 K9 ["click"]
       41 MOVE                             R4 R2
       42 CALL                             R3 1 0
       43 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["scrollWheel"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 1
        5 GETUPVAL                         R3 2
        6 CALL                             R0 3 0
        7 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_24]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["scrollWheel"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 0
        5 GETUPVAL                         R3 2
        6 CALL                             R0 3 0
        7 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_26]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["IsKeyDown"]
        4 CALL                             R0 2 1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K1 ["releaseKey"]
        9 GETUPVAL                         R1 1
       10 CALL                             R0 1 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K2 ["pressKey"]
       15 GETUPVAL                         R1 1
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["act"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_30:
        0 GETIMPORT                        R0 K3 [Enum.KeyCode.LeftControl]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K4 ["act"]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U2
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_31:
        0 GETIMPORT                        R0 K3 [Enum.KeyCode.LeftShift]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K4 ["act"]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U2
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_32:
        0 GETIMPORT                        R0 K3 [Enum.KeyCode.LeftAlt]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K4 ["act"]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U2
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_33:
        0 GETIMPORT                        R0 K3 [Enum.KeyCode.B]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K4 ["act"]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U2
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hitKey"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["act"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactRoblox"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Dev"]
       34 GETTABLEKS                       R5 R5 K11 ["ReactTestingLibrary"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Packages"]
       41 GETTABLEKS                       R6 R6 K10 ["Dev"]
       43 GETTABLEKS                       R6 R6 K12 ["StudioTestingUtils"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R4 K13 ["render"]
       48 GETTABLEKS                       R7 R4 K14 ["screen"]
       50 GETTABLEKS                       R8 R1 K15 ["UI"]
       52 GETTABLEKS                       R8 R8 K16 ["Pane"]
       54 GETIMPORT                        R9 K5 [require]
       56 GETTABLEKS                       R10 R0 K17 ["Src"]
       58 GETTABLEKS                       R10 R10 K18 ["Util"]
       60 GETTABLEKS                       R10 R10 K19 ["mockContext"]
       62 CALL                             R9 1 1
       63 GETIMPORT                        R10 K5 [require]
       65 GETTABLEKS                       R11 R0 K17 ["Src"]
       67 GETTABLEKS                       R11 R11 K20 ["Components"]
       69 GETTABLEKS                       R11 R11 K21 ["App"]
       71 CALL                             R10 1 1
       72 GETIMPORT                        R11 K5 [require]
       74 GETTABLEKS                       R12 R0 K17 ["Src"]
       76 GETTABLEKS                       R12 R12 K22 ["Types"]
       78 CALL                             R11 1 1
       79 GETIMPORT                        R12 K24 [game]
       81 LOADK                            R14 K25 ["UserInputService"]
       82 NAMECALL                         R12 R12 K26 ["GetService"]
       84 CALL                             R12 2 1
       85 GETIMPORT                        R13 K5 [require]
       87 GETTABLEKS                       R14 R0 K17 ["Src"]
       89 GETTABLEKS                       R14 R14 K27 ["Flags"]
       91 GETTABLEKS                       R14 R14 K28 ["getFFlagTerrainEditorMigrateFoundationFonts"]
       93 CALL                             R13 1 1
       94 DUPTABLE                         R14 K31 [{["applyInset"] = True}]
       95 GETIMPORT                        R15 K34 [Vector2.new]
       97 LOADN                            R16 350
       98 LOADN                            R17 150
       99 CALL                             R15 2 1
      100 NEWTABLE                         R16 32 0
      102 DUPCLOSURE                       R17 K35 [PROTO_0]
      103 CAPTURE                          VAL R9
      104 CAPTURE                          VAL R2
      105 CAPTURE                          VAL R8
      106 CAPTURE                          VAL R10
      107 CAPTURE                          VAL R6
      108 SETTABLEKS                       R17 R16 K36 ["MountApp"]
      110 DUPCLOSURE                       R17 K37 [PROTO_1]
      111 CAPTURE                          VAL R7
      112 CAPTURE                          VAL R4
      113 SETTABLEKS                       R17 R16 K38 ["SelectTab"]
      115 DUPCLOSURE                       R17 K39 [PROTO_2]
      116 CAPTURE                          VAL R13
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R4
      119 SETTABLEKS                       R17 R16 K40 ["SelectTool"]
      121 DUPCLOSURE                       R17 K41 [PROTO_3]
      122 SETTABLEKS                       R17 R16 K42 ["UseBrush"]
      124 DUPCLOSURE                       R17 K43 [PROTO_5]
      125 CAPTURE                          VAL R3
      126 SETTABLEKS                       R17 R16 K44 ["UseBrushWithMouse"]
      128 DUPCLOSURE                       R17 K45 [PROTO_6]
      129 CAPTURE                          VAL R7
      130 SETTABLEKS                       R17 R16 K46 ["GetSettingsContainer"]
      132 DUPCLOSURE                       R17 K47 [PROTO_7]
      133 CAPTURE                          VAL R16
      134 CAPTURE                          VAL R4
      135 SETTABLEKS                       R17 R16 K48 ["SetNumber"]
      137 DUPCLOSURE                       R17 K49 [PROTO_9]
      138 CAPTURE                          VAL R16
      139 CAPTURE                          VAL R4
      140 SETTABLEKS                       R17 R16 K50 ["SetVector"]
      142 DUPCLOSURE                       R17 K51 [PROTO_10]
      143 CAPTURE                          VAL R16
      144 CAPTURE                          VAL R4
      145 SETTABLEKS                       R17 R16 K52 ["SetTabbedEnum"]
      147 DUPCLOSURE                       R17 K53 [PROTO_11]
      148 CAPTURE                          VAL R16
      149 CAPTURE                          VAL R4
      150 SETTABLEKS                       R17 R16 K54 ["SetSegmentedControl"]
      152 DUPCLOSURE                       R17 K55 [PROTO_12]
      153 SETTABLEKS                       R17 R16 K56 ["MaybeScrollTo"]
      155 DUPCLOSURE                       R17 K57 [PROTO_13]
      156 CAPTURE                          VAL R16
      157 CAPTURE                          VAL R4
      158 SETTABLEKS                       R17 R16 K58 ["ToggleCheckbox"]
      160 DUPCLOSURE                       R17 K59 [PROTO_14]
      161 CAPTURE                          VAL R16
      162 CAPTURE                          VAL R4
      163 SETTABLEKS                       R17 R16 K60 ["SetMaterial"]
      165 DUPCLOSURE                       R17 K61 [PROTO_15]
      166 CAPTURE                          VAL R16
      167 CAPTURE                          VAL R4
      168 CAPTURE                          VAL R7
      169 SETTABLEKS                       R17 R16 K62 ["SetDropdown"]
      171 DUPCLOSURE                       R17 K63 [PROTO_16]
      172 CAPTURE                          VAL R16
      173 CAPTURE                          VAL R4
      174 SETTABLEKS                       R17 R16 K64 ["OpenDropdown"]
      176 DUPCLOSURE                       R17 K65 [PROTO_17]
      177 CAPTURE                          VAL R16
      178 CAPTURE                          VAL R4
      179 SETTABLEKS                       R17 R16 K66 ["SetSlope"]
      181 DUPCLOSURE                       R17 K67 [PROTO_18]
      182 CAPTURE                          VAL R7
      183 CAPTURE                          VAL R5
      184 DUPCLOSURE                       R18 K68 [PROTO_19]
      185 CAPTURE                          VAL R17
      186 SETTABLEKS                       R18 R16 K69 ["MoveUpperKnob"]
      188 DUPCLOSURE                       R18 K70 [PROTO_20]
      189 CAPTURE                          VAL R17
      190 SETTABLEKS                       R18 R16 K71 ["MoveLowerKnob"]
      192 DUPCLOSURE                       R18 K72 [PROTO_21]
      193 CAPTURE                          VAL R7
      194 CAPTURE                          VAL R4
      195 SETTABLEKS                       R18 R16 K73 ["RemoveMaterial"]
      197 DUPCLOSURE                       R18 K74 [PROTO_22]
      198 CAPTURE                          VAL R7
      199 CAPTURE                          VAL R4
      200 SETTABLEKS                       R18 R16 K75 ["AddMaterial"]
      202 DUPCLOSURE                       R18 K76 [PROTO_23]
      203 CAPTURE                          VAL R13
      204 CAPTURE                          VAL R7
      205 CAPTURE                          VAL R16
      206 CAPTURE                          VAL R4
      207 SETTABLEKS                       R18 R16 K77 ["ClickButton"]
      209 DUPCLOSURE                       R18 K78 [PROTO_25]
      210 CAPTURE                          VAL R3
      211 CAPTURE                          VAL R5
      212 CAPTURE                          VAL R15
      213 CAPTURE                          VAL R14
      214 SETTABLEKS                       R18 R16 K79 ["ScrollUp"]
      216 DUPCLOSURE                       R18 K80 [PROTO_27]
      217 CAPTURE                          VAL R3
      218 CAPTURE                          VAL R5
      219 CAPTURE                          VAL R15
      220 CAPTURE                          VAL R14
      221 SETTABLEKS                       R18 R16 K81 ["ScrollDown"]
      223 DUPCLOSURE                       R18 K82 [PROTO_29]
      224 CAPTURE                          VAL R3
      225 CAPTURE                          VAL R12
      226 CAPTURE                          VAL R5
      227 DUPCLOSURE                       R19 K83 [PROTO_30]
      228 CAPTURE                          VAL R3
      229 CAPTURE                          VAL R12
      230 CAPTURE                          VAL R5
      231 SETTABLEKS                       R19 R16 K84 ["ToggleControl"]
      233 DUPCLOSURE                       R19 K85 [PROTO_31]
      234 CAPTURE                          VAL R3
      235 CAPTURE                          VAL R12
      236 CAPTURE                          VAL R5
      237 SETTABLEKS                       R19 R16 K86 ["ToggleShift"]
      239 DUPCLOSURE                       R19 K87 [PROTO_32]
      240 CAPTURE                          VAL R3
      241 CAPTURE                          VAL R12
      242 CAPTURE                          VAL R5
      243 SETTABLEKS                       R19 R16 K88 ["ToggleAlt"]
      245 DUPCLOSURE                       R19 K89 [PROTO_33]
      246 CAPTURE                          VAL R3
      247 CAPTURE                          VAL R12
      248 CAPTURE                          VAL R5
      249 SETTABLEKS                       R19 R16 K90 ["ToggleB"]
      251 DUPCLOSURE                       R19 K91 [PROTO_35]
      252 CAPTURE                          VAL R3
      253 CAPTURE                          VAL R5
      254 SETTABLEKS                       R19 R16 K92 ["HitKey"]
      256 RETURN                           R16 1
