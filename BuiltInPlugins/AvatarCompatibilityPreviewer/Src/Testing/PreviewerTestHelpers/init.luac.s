PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 LOADN                            R2 0
        3 LOADN                            R3 1
        4 CALL                             R1 2 1
        5 SETTABLEKS                       R1 R0 K3 ["Size"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K4 ["act"]
       10 NEWCLOSURE                       R2 P0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          VAL R0
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R0 K2 [coroutine.running]
        2 CALL                             R0 0 1
        3 GETIMPORT                        R1 K5 [task.defer]
        5 GETIMPORT                        R2 K7 [task.spawn]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 0
        9 GETIMPORT                        R1 K9 [coroutine.yield]
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R2 0
        1 NEWCLOSURE                       R5 P0
        2 CAPTURE                          REF R2
        3 NAMECALL                         R3 R1 K0 ["Once"]
        5 CALL                             R3 2 0
        6 GETTABLEKS                       R3 R0 K1 ["AutoSetupScreen"]
        8 GETTABLEKS                       R3 R3 K2 ["startAutoSetup"]
       10 CALL                             R3 0 0
       11 LOADN                            R3 0
       12 JUMPIF                           R2 ; [+21]
       13 ADDK                             R3 R3 K3 [1]
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K4 ["act"]
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K5 ["deferYield"]
       20 CALL                             R4 1 0
       21 LOADN                            R4 20
       22 JUMPIFNOTLT                      R4 R3 ; [+10]
       24 JUMPIF                           R2 ; [+8]
       25 GETIMPORT                        R4 K7 [error]
       27 LOADK                            R5 K8 ["Auto setup did not complete after %* tries"]
       28 MOVE                             R7 R3
       29 NAMECALL                         R5 R5 K9 ["format"]
       31 CALL                             R5 2 1
       32 CALL                             R4 1 0
       33 JUMPBACK                         ; [-22]
       34 CLOSEUPVALS                      R2
       35 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Fire"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["startAutoSetupAndWaitUntilClick"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R2
        5 CALL                             R3 2 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["act"]
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R1
       11 CALL                             R3 1 0
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K2 ["deferYield"]
       15 CALL                             R3 0 0
       16 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["testAssets"]
        3 GETTABLEKS                       R1 R1 K1 ["Lizard"]
        5 NAMECALL                         R1 R1 K2 ["Clone"]
        7 CALL                             R1 1 1
        8 JUMPIFEQKNIL                     R0 ; [+3]
       10 SETTABLEKS                       R0 R1 K3 ["Name"]
       12 GETUPVAL                         R2 1
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R1
       15 CALL                             R2 1 0
       16 GETUPVAL                         R2 2
       17 SETTABLEKS                       R2 R1 K4 ["Parent"]
       19 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["testAssets"]
        3 GETTABLEKS                       R0 R0 K1 ["RigidHat"]
        5 NAMECALL                         R0 R0 K2 ["Clone"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 1
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          VAL R0
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 2
       13 SETTABLEKS                       R1 R0 K3 ["Parent"]
       15 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["testAssets"]
        3 GETTABLEKS                       R0 R0 K1 ["LayeredJacket"]
        5 NAMECALL                         R0 R0 K2 ["Clone"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 1
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          VAL R0
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 2
       13 SETTABLEKS                       R1 R0 K3 ["Parent"]
       15 RETURN                           R0 1

PROTO_13:
        0 LOADK                            R3 K0 ["ScreenGui"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstAncestorWhichIsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOTEQKNIL                  R1 ; [+2]
        6 LOADB                            R3 0 +1
        7 LOADB                            R3 1
        8 FASTCALL2K                       ASSERT R3 K2 ; [+4]
       10 LOADK                            R4 K2 ["Couldn't find ScreenGui for toolbar"]
       11 GETIMPORT                        R2 K4 [assert]
       13 CALL                             R2 2 0
       14 GETUPVAL                         R2 0
       15 SETTABLEKS                       R2 R1 K5 ["DisplayOrder"]
       17 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_15:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 GETUPVAL                         R2 0
        3 LOADK                            R4 K0 ["VPF-Toolbar"]
        4 NAMECALL                         R2 R2 K1 ["GetTagged"]
        6 CALL                             R2 2 1
        7 MOVE                             R3 R2
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 LOADK                            R10 K2 ["ScreenGui"]
       12 NAMECALL                         R8 R7 K3 ["FindFirstAncestorWhichIsA"]
       14 CALL                             R8 2 1
       15 JUMPIFNOTEQKNIL                  R8 ; [+2]
       17 LOADB                            R10 0 +1
       18 LOADB                            R10 1
       19 FASTCALL2K                       ASSERT R10 K4 ; [+4]
       21 LOADK                            R11 K4 ["Couldn't find ScreenGui for toolbar"]
       22 GETIMPORT                        R9 K6 [assert]
       24 CALL                             R9 2 0
       25 SETTABLEKS                       R0 R8 K7 ["DisplayOrder"]
       27 FORGLOOP                         R3 2 ; [-17]
       29 GETUPVAL                         R3 0
       30 LOADK                            R5 K0 ["VPF-Toolbar"]
       31 NAMECALL                         R3 R3 K8 ["GetInstanceAddedSignal"]
       33 CALL                             R3 2 1
       34 MOVE                             R5 R1
       35 NAMECALL                         R3 R3 K9 ["Connect"]
       37 CALL                             R3 2 1
       38 NEWCLOSURE                       R4 P1
       39 CAPTURE                          VAL R3
       40 RETURN                           R4 1

PROTO_16:
        0 GETIMPORT                        R1 K3 [Enum.RibbonTool.Move]
        2 RETURN                           R1 1

PROTO_17:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 JUMPIFEQKNIL                     R1 ; [+8]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["runServiceIsRunning"]
        7 JUMPIFEQKB                       R1 TRUE ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K2 [{"providers"}]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K3 ["List"]
        8 GETTABLEKS                       R3 R3 K4 ["join"]
       10 NEWTABLE                         R4 0 2
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K0 ["createElement"]
       15 GETUPVAL                         R6 3
       16 GETTABLEKS                       R6 R6 K5 ["Provider"]
       18 DUPTABLE                         R7 K7 [{"value"}]
       19 GETUPVAL                         R8 4
       20 CALL                             R8 0 1
       21 SETTABLEKS                       R8 R7 K6 ["value"]
       23 CALL                             R5 2 1
       24 GETUPVAL                         R6 0
       25 GETTABLEKS                       R6 R6 K0 ["createElement"]
       27 GETUPVAL                         R7 5
       28 GETTABLEKS                       R7 R7 K5 ["Provider"]
       30 DUPTABLE                         R8 K7 [{"value"}]
       31 GETUPVAL                         R9 6
       32 CALL                             R9 0 1
       33 SETTABLEKS                       R9 R8 K6 ["value"]
       35 CALL                             R6 2 -1
       36 SETLIST                          R4 R5 -1 [1]
       38 NEWTABLE                         R5 0 1
       40 GETUPVAL                         R6 0
       41 GETTABLEKS                       R6 R6 K0 ["createElement"]
       43 GETUPVAL                         R7 7
       44 GETTABLEKS                       R7 R7 K8 ["FoundationProvider"]
       46 DUPTABLE                         R8 K11 [{"theme", "overlayGui"}]
       47 GETUPVAL                         R9 7
       48 GETTABLEKS                       R9 R9 K12 ["Enums"]
       50 GETTABLEKS                       R9 R9 K13 ["Theme"]
       52 GETTABLEKS                       R9 R9 K14 ["Dark"]
       54 SETTABLEKS                       R9 R8 K9 ["theme"]
       56 GETUPVAL                         R9 8
       57 SETTABLEKS                       R9 R8 K10 ["overlayGui"]
       59 CALL                             R6 2 -1
       60 SETLIST                          R5 R6 -1 [1]
       62 NEWTABLE                         R6 0 6
       64 GETUPVAL                         R7 0
       65 GETTABLEKS                       R7 R7 K0 ["createElement"]
       67 GETUPVAL                         R8 9
       68 GETTABLEKS                       R8 R8 K5 ["Provider"]
       70 DUPTABLE                         R9 K7 [{"value"}]
       71 GETUPVAL                         R10 10
       72 SETTABLEKS                       R10 R9 K6 ["value"]
       74 CALL                             R7 2 1
       75 GETUPVAL                         R8 0
       76 GETTABLEKS                       R8 R8 K0 ["createElement"]
       78 GETUPVAL                         R9 11
       79 CALL                             R8 1 1
       80 GETUPVAL                         R9 0
       81 GETTABLEKS                       R9 R9 K0 ["createElement"]
       83 GETUPVAL                         R10 12
       84 GETTABLEKS                       R10 R10 K5 ["Provider"]
       86 DUPTABLE                         R11 K7 [{"value"}]
       87 GETUPVAL                         R12 13
       88 GETTABLEKS                       R12 R12 K15 ["placesService"]
       90 SETTABLEKS                       R12 R11 K6 ["value"]
       92 CALL                             R9 2 1
       93 GETUPVAL                         R10 0
       94 GETTABLEKS                       R10 R10 K0 ["createElement"]
       96 GETUPVAL                         R11 14
       97 GETTABLEKS                       R11 R11 K5 ["Provider"]
       99 DUPTABLE                         R12 K7 [{"value"}]
      100 GETUPVAL                         R13 15
      101 SETTABLEKS                       R13 R12 K6 ["value"]
      103 CALL                             R10 2 1
      104 GETUPVAL                         R11 0
      105 GETTABLEKS                       R11 R11 K0 ["createElement"]
      107 GETUPVAL                         R12 16
      108 GETTABLEKS                       R12 R12 K16 ["NeverReturnsProvider"]
      110 CALL                             R11 1 1
      111 GETUPVAL                         R12 0
      112 GETTABLEKS                       R12 R12 K0 ["createElement"]
      114 GETUPVAL                         R13 17
      115 GETTABLEKS                       R13 R13 K5 ["Provider"]
      117 CALL                             R12 1 -1
      118 SETLIST                          R6 R7 -1 [1]
      120 GETUPVAL                         R8 18
      121 JUMPIFEQKNIL                     R8 ; [+10]
      123 GETUPVAL                         R8 18
      124 GETTABLEKS                       R8 R8 K17 ["wrapAppContexts"]
      126 JUMPIFEQKNIL                     R8 ; [+5]
      128 GETUPVAL                         R7 18
      129 GETTABLEKS                       R7 R7 K17 ["wrapAppContexts"]
      131 JUMP                             ; [+2]
      132 NEWTABLE                         R7 0 0
      134 CALL                             R3 4 1
      135 SETTABLEKS                       R3 R2 K1 ["providers"]
      137 GETUPVAL                         R3 0
      138 GETTABLEKS                       R3 R3 K0 ["createElement"]
      140 GETUPVAL                         R4 19
      141 CALL                             R3 1 -1
      142 CALL                             R0 -1 1
      143 GETUPVAL                         R1 20
      144 GETUPVAL                         R3 21
      145 GETUPVAL                         R4 22
      146 GETTABLEKS                       R4 R4 K18 ["context"]
      148 MOVE                             R5 R0
      149 CALL                             R3 2 -1
      150 NAMECALL                         R1 R1 K19 ["render"]
      152 CALL                             R1 -1 0
      153 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["unmount"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["act"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U2
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 3
       12 NAMECALL                         R0 R0 K1 ["Destroy"]
       14 CALL                             R0 1 0
       15 GETUPVAL                         R0 4
       16 NAMECALL                         R0 R0 K1 ["Destroy"]
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectionService"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["Set"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["act"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectionService"]
        3 NAMECALL                         R0 R0 K1 ["Get"]
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["analyticsService"]
        3 GETTABLEKS                       R0 R0 K1 ["lastEvent"]
        5 RETURN                           R0 1

PROTO_25:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["analyticsEvents"]
        3 LENGTH                           R3 R4
        4 LOADN                            R1 1
        5 LOADN                            R2 -1
        6 FORNPREP                         R1
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K0 ["analyticsEvents"]
       10 GETTABLE                         R4 R5 R3
       11 GETTABLEKS                       R5 R4 K1 ["evt"]
       13 JUMPIFNOTEQ                      R5 R0 ; [+2]
       15 RETURN                           R4 1
       16 FORNLOOP                         R1
       17 LOADNIL                          R1
       18 RETURN                           R1 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["plugin"]
        3 GETTABLEKS                       R0 R0 K1 ["subWindows"]
        5 RETURN                           R0 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["plugin"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["GetSubWindow"]
        6 CALL                             R1 2 -1
        7 RETURN                           R1 -1

PROTO_28:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["TestHelpers"]
        3 GETTABLEKS                       R3 R3 K1 ["getContentRoot"]
        5 MOVE                             R4 R0
        6 CALL                             R3 1 1
        7 GETTABLEKS                       R3 R3 K2 ["SolidBackground"]
        9 GETTABLEKS                       R3 R3 K3 ["ButtonContainer"]
       11 GETTABLE                         R2 R3 R1
       12 GETTABLEKS                       R2 R2 K4 ["Contents"]
       14 GETTABLEKS                       R2 R2 K5 ["TextButton"]
       16 RETURN                           R2 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getStyledDialogButton"]
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["act"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R1
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TestHelpers"]
        3 GETTABLEKS                       R1 R1 K1 ["getContentRoot"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["SolidBackground"]
        9 GETTABLEKS                       R1 R1 K3 ["Contents"]
       11 GETTABLEKS                       R1 R1 K3 ["Contents"]
       13 RETURN                           R1 1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["within"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R2 R2 K1 ["getByText"]
        7 MOVE                             R3 R1
        8 DUPTABLE                         R4 K4 [{["exact"] = False}]
        9 CALL                             R2 2 1
       10 LOADK                            R5 K5 ["GuiButton"]
       11 NAMECALL                         R3 R2 K6 ["FindFirstAncestorWhichIsA"]
       13 CALL                             R3 2 1
       14 LOADK                            R6 K7 ["Button with text \"%*\" not found"]
       15 MOVE                             R8 R1
       16 NAMECALL                         R6 R6 K8 ["format"]
       18 CALL                             R6 2 1
       19 FASTCALL2                        ASSERT R3 R6 ; [+4]
       21 MOVE                             R5 R3
       22 GETIMPORT                        R4 K10 [assert]
       24 CALL                             R4 2 0
       25 GETUPVAL                         R4 1
       26 MOVE                             R5 R3
       27 DUPTABLE                         R6 K14 [{["resizeAncestors"] = True, ["forceResize"] = True}]
       28 CALL                             R4 2 0
       29 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["within"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R3 R3 K1 ["getAllByTestId"]
        7 LOADK                            R4 K2 ["--foundation-checkbox"]
        8 CALL                             R3 1 1
        9 GETTABLE                         R2 R3 R1
       10 MOVE                             R4 R2
       11 JUMPIFNOT                        R4 ; [+4]
       12 LOADK                            R6 K3 ["GuiButton"]
       13 NAMECALL                         R4 R2 K4 ["IsA"]
       15 CALL                             R4 2 1
       16 LOADK                            R5 K5 ["No clickable Foundation checkbox at index %* in sub-window"]
       17 MOVE                             R7 R1
       18 NAMECALL                         R5 R5 K6 ["format"]
       20 CALL                             R5 2 1
       21 FASTCALL2                        ASSERT R4 R5 ; [+3]
       23 GETIMPORT                        R3 K8 [assert]
       25 CALL                             R3 2 0
       26 GETUPVAL                         R3 1
       27 MOVE                             R4 R2
       28 DUPTABLE                         R5 K12 [{["resizeAncestors"] = True, ["forceResize"] = True}]
       29 CALL                             R3 2 0
       30 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["select"]
        3 NEWTABLE                         R1 0 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["cloneLizard"]
        8 LOADK                            R3 K2 ["FreshLizard_%*"]
        9 GETUPVAL                         R5 2
       10 NAMECALL                         R3 R3 K3 ["format"]
       12 CALL                             R3 2 1
       13 CALL                             R2 1 -1
       14 SETLIST                          R1 R2 -1 [1]
       16 CALL                             R0 1 -1
       17 RETURN                           R0 -1

PROTO_36:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 JUMPIF                           R4 ; [+1]
        3 GETUPVAL                         R4 1
        4 NAMECALL                         R2 R2 K0 ["FindFirstChild"]
        6 CALL                             R2 2 1
        7 JUMPIFNOTEQKNIL                  R2 ; [+3]
        9 LOADNIL                          R3
       10 RETURN                           R3 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K1 ["TestHelpers"]
       14 GETTABLEKS                       R3 R3 K2 ["getContentRoot"]
       16 MOVE                             R4 R2
       17 CALL                             R3 1 1
       18 GETIMPORT                        R4 K5 [string.split]
       20 MOVE                             R5 R0
       21 LOADK                            R6 K6 ["."]
       22 CALL                             R4 2 3
       23 FORGPREP                         R4
       24 JUMPIFNOTEQKNIL                  R3 ; [+3]
       26 LOADNIL                          R9
       27 RETURN                           R9 1
       28 MOVE                             R11 R8
       29 NAMECALL                         R9 R3 K0 ["FindFirstChild"]
       31 CALL                             R9 2 1
       32 MOVE                             R3 R9
       33 FORGLOOP                         R4 2 ; [-10]
       35 RETURN                           R3 1

PROTO_37:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 JUMPIF                           R4 ; [+1]
        3 GETUPVAL                         R4 1
        4 NAMECALL                         R2 R2 K0 ["FindFirstChild"]
        6 CALL                             R2 2 1
        7 JUMPIFEQKNIL                     R2 ; [+9]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K1 ["TestHelpers"]
       12 GETTABLEKS                       R3 R3 K2 ["getContentRoot"]
       14 MOVE                             R4 R2
       15 CALL                             R3 1 1
       16 JUMP                             ; [+1]
       17 LOADNIL                          R3
       18 MOVE                             R4 R3
       19 GETIMPORT                        R5 K5 [string.split]
       21 MOVE                             R6 R0
       22 LOADK                            R7 K6 ["."]
       23 CALL                             R5 2 3
       24 FORGPREP                         R5
       25 MOVE                             R10 R4
       26 JUMPIFNOT                        R10 ; [+4]
       27 MOVE                             R12 R9
       28 NAMECALL                         R10 R4 K0 ["FindFirstChild"]
       30 CALL                             R10 2 1
       31 JUMPIFEQKNIL                     R10 ; [+5]
       33 MOVE                             R4 R10
       34 MOVE                             R3 R10
       35 FORGLOOP                         R5 2 ; [-11]
       37 NEWTABLE                         R5 0 0
       39 JUMPIFNOT                        R3 ; [+34]
       40 MOVE                             R7 R5
       41 NAMECALL                         R8 R3 K7 ["GetFullName"]
       43 CALL                             R8 1 -1
       44 FASTCALL                         TABLE_INSERT ; [+2]
       45 GETIMPORT                        R6 K10 [table.insert]
       47 CALL                             R6 -1 0
       48 FASTCALL2K                       TABLE_INSERT R5 K11 ; [+5]
       50 MOVE                             R7 R5
       51 LOADK                            R8 K11 ["Children found:"]
       52 GETIMPORT                        R6 K10 [table.insert]
       54 CALL                             R6 2 0
       55 NAMECALL                         R6 R3 K12 ["GetChildren"]
       57 CALL                             R6 1 3
       58 FORGPREP                         R6
       59 LOADK                            R13 K13 ["\t- %*"]
       60 GETTABLEKS                       R15 R10 K14 ["Name"]
       62 NAMECALL                         R13 R13 K15 ["format"]
       64 CALL                             R13 2 1
       65 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       67 MOVE                             R12 R5
       68 GETIMPORT                        R11 K10 [table.insert]
       70 CALL                             R11 2 0
       71 FORGLOOP                         R6 2 ; [-13]
       73 JUMP                             ; [+7]
       74 FASTCALL2K                       TABLE_INSERT R5 K16 ; [+5]
       76 MOVE                             R7 R5
       77 LOADK                            R8 K16 ["No segment found"]
       78 GETIMPORT                        R6 K10 [table.insert]
       80 CALL                             R6 2 0
       81 GETIMPORT                        R6 K18 [table.concat]
       83 MOVE                             R7 R5
       84 LOADK                            R8 K19 ["\n"]
       85 CALL                             R6 2 -1
       86 RETURN                           R6 -1

PROTO_38:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 JUMPIFEQKNIL                     R2 ; [+2]
        6 RETURN                           R2 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K0 ["act"]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K1 ["deferYield"]
       13 CALL                             R3 1 0
       14 GETUPVAL                         R3 0
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 CALL                             R3 2 1
       18 RETURN                           R3 1

PROTO_39:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 RETURN                           R2 1

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["expectInstanceByPath"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKNIL                  R2 ; [+15]
        8 GETIMPORT                        R3 K2 [error]
       10 LOADK                            R4 K3 ["%* was not found\nClosest match: %*"]
       11 MOVE                             R6 R0
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K4 ["debugPath"]
       15 MOVE                             R8 R0
       16 MOVE                             R9 R1
       17 CALL                             R7 2 1
       18 NAMECALL                         R4 R4 K5 ["format"]
       20 CALL                             R4 3 1
       21 CALL                             R3 1 0
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K6 ["act"]
       25 NEWCLOSURE                       R4 P0
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          VAL R2
       28 CALL                             R3 1 0
       29 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["click"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["getByTestId"]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K3 ["act"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R1
       17 CALL                             R2 1 0
       18 RETURN                           R0 0

PROTO_44:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["ui"]
        5 NAMECALL                         R2 R2 K1 ["GetDescendants"]
        7 CALL                             R2 1 3
        8 FORGPREP                         R2
        9 LOADK                            R9 K2 ["ImageLabel"]
       10 NAMECALL                         R7 R6 K3 ["IsA"]
       12 CALL                             R7 2 1
       13 JUMPIF                           R7 ; [+5]
       14 LOADK                            R9 K4 ["ImageButton"]
       15 NAMECALL                         R7 R6 K3 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+15]
       19 GETTABLEKS                       R7 R6 K5 ["Image"]
       21 LOADK                            R9 K6 ["rbxasset://studio_svg_textures/Lua/AvatarCompatibilityPreviewer/[^/]+/[^/]+/([^@]*).*%.png"]
       22 NAMECALL                         R7 R7 K7 ["match"]
       24 CALL                             R7 2 1
       25 JUMPIFNOTEQ                      R7 R0 ; [+8]
       27 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       29 MOVE                             R9 R1
       30 MOVE                             R10 R6
       31 GETIMPORT                        R8 K10 [table.insert]
       33 CALL                             R8 2 0
       34 FORGLOOP                         R2 2 ; [-26]
       36 RETURN                           R1 1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TestHelpers"]
        3 GETTABLEKS                       R0 R0 K1 ["getContentRoot"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 1
        7 LOADK                            R2 K2 ["AvatarScreen"]
        8 NAMECALL                         R0 R0 K3 ["FindFirstChild"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K6 [UDim2.fromOffset]
       13 GETUPVAL                         R2 2
       14 GETUPVAL                         R3 3
       15 CALL                             R1 2 1
       16 SETTABLEKS                       R1 R0 K7 ["Size"]
       18 GETIMPORT                        R1 K10 [task.wait]
       20 CALL                             R1 0 0
       21 RETURN                           R0 0

PROTO_46:
        0 GETIMPORT                        R0 K2 [task.wait]
        2 CALL                             R0 0 0
        3 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["act"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R1
        8 CALL                             R2 1 0
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["act"]
       12 DUPCLOSURE                       R3 K1 [PROTO_46]
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["resize"]
        3 LOADN                            R1 1024
        4 LOADN                            R2 758
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["TopLevelDetector"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R0 ; [+5]
        8 LOADK                            R4 K2 ["ImageButton"]
        9 NAMECALL                         R2 R0 K3 ["IsA"]
       11 CALL                             R2 2 1
       12 FASTCALL2K                       ASSERT R2 K4 ; [+4]
       14 LOADK                            R3 K4 ["TopLevelDetector ImageButton not found in focus container"]
       15 GETIMPORT                        R1 K6 [assert]
       17 CALL                             R1 2 0
       18 LOADK                            R3 K7 ["ScrollBlocker"]
       19 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
       21 CALL                             R1 2 1
       22 LOADB                            R3 0
       23 JUMPIFEQKNIL                     R1 ; [+5]
       25 LOADK                            R5 K8 ["ScrollingFrame"]
       26 NAMECALL                         R3 R1 K3 ["IsA"]
       28 CALL                             R3 2 1
       29 FASTCALL2K                       ASSERT R3 K9 ; [+4]
       31 LOADK                            R4 K9 ["ScrollBlocker ScrollingFrame not found inside TopLevelDetector"]
       32 GETIMPORT                        R2 K6 [assert]
       34 CALL                             R2 2 0
       35 GETTABLEKS                       R2 R0 K10 ["AbsoluteSize"]
       37 GETIMPORT                        R3 K13 [UDim2.fromOffset]
       39 GETTABLEKS                       R4 R2 K14 ["X"]
       41 GETTABLEKS                       R5 R2 K15 ["Y"]
       43 CALL                             R3 2 1
       44 SETTABLEKS                       R3 R1 K16 ["Size"]
       46 GETTABLEKS                       R3 R1 K16 ["Size"]
       48 SETTABLEKS                       R3 R1 K17 ["CanvasSize"]
       50 GETIMPORT                        R3 K19 [UDim2.new]
       52 CALL                             R3 0 1
       53 SETTABLEKS                       R3 R0 K16 ["Size"]
       55 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["click"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["click"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["act"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CALL                             R2 1 0
        7 GETUPVAL                         R2 2
        8 LOADK                            R4 K1 ["Menu"]
        9 LOADB                            R5 1
       10 NAMECALL                         R2 R2 K2 ["FindFirstChild"]
       12 CALL                             R2 3 1
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R4 0 +1
       16 LOADB                            R4 1
       17 FASTCALL2K                       ASSERT R4 K3 ; [+4]
       19 LOADK                            R5 K3 ["Dropdown menu not found in focus container"]
       20 GETIMPORT                        R3 K5 [assert]
       22 CALL                             R3 2 0
       23 LOADNIL                          R3
       24 NAMECALL                         R4 R2 K6 ["GetDescendants"]
       26 CALL                             R4 1 3
       27 FORGPREP                         R4
       28 LOADK                            R11 K7 ["TextLabel"]
       29 NAMECALL                         R9 R8 K8 ["IsA"]
       31 CALL                             R9 2 1
       32 JUMPIFNOT                        R9 ; [+15]
       33 GETIMPORT                        R9 K11 [string.find]
       35 GETTABLEKS                       R10 R8 K12 ["Text"]
       37 LOADK                            R11 K13 [".%*:"]
       38 MOVE                             R13 R1
       39 NAMECALL                         R11 R11 K14 ["format"]
       41 CALL                             R11 2 1
       42 LOADN                            R12 1
       43 LOADB                            R13 1
       44 CALL                             R9 4 1
       45 JUMPIFNOT                        R9 ; [+2]
       46 MOVE                             R3 R8
       47 JUMP                             ; [+2]
       48 FORGLOOP                         R4 2 ; [-21]
       50 JUMPIFNOTEQKNIL                  R3 ; [+2]
       52 LOADB                            R5 0 +1
       53 LOADB                            R5 1
       54 LOADK                            R6 K15 ["Dropdown option for localization key \"%*\" not found"]
       55 MOVE                             R8 R1
       56 NAMECALL                         R6 R6 K14 ["format"]
       58 CALL                             R6 2 1
       59 FASTCALL2                        ASSERT R5 R6 ; [+3]
       61 GETIMPORT                        R4 K5 [assert]
       63 CALL                             R4 2 0
       64 LOADK                            R6 K16 ["TextButton"]
       65 NAMECALL                         R4 R3 K17 ["FindFirstAncestorWhichIsA"]
       67 CALL                             R4 2 1
       68 JUMPIFNOTEQKNIL                  R4 ; [+2]
       70 LOADB                            R6 0 +1
       71 LOADB                            R6 1
       72 LOADK                            R7 K18 ["Could not find TextButton ancestor for dropdown option \"%*\""]
       73 MOVE                             R9 R1
       74 NAMECALL                         R7 R7 K14 ["format"]
       76 CALL                             R7 2 1
       77 FASTCALL2                        ASSERT R6 R7 ; [+3]
       79 GETIMPORT                        R5 K5 [assert]
       81 CALL                             R5 2 0
       82 GETUPVAL                         R5 3
       83 CALL                             R5 0 0
       84 GETUPVAL                         R5 0
       85 GETTABLEKS                       R5 R5 K0 ["act"]
       87 NEWCLOSURE                       R6 P1
       88 CAPTURE                          UPVAL U1
       89 CAPTURE                          VAL R4
       90 CALL                             R5 1 0
       91 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["expectInstanceByPath"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIF                           R2 ; [+8]
        6 GETIMPORT                        R3 K2 [error]
        8 LOADK                            R4 K3 ["Tab bar %* not found"]
        9 MOVE                             R6 R0
       10 NAMECALL                         R4 R4 K4 ["format"]
       12 CALL                             R4 2 1
       13 CALL                             R3 1 0
       14 NAMECALL                         R3 R2 K5 ["GetChildren"]
       16 CALL                             R3 1 3
       17 FORGPREP                         R3
       18 LOADK                            R10 K6 ["TextButton"]
       19 NAMECALL                         R8 R7 K7 ["IsA"]
       21 CALL                             R8 2 1
       22 JUMPIFNOT                        R8 ; [+31]
       23 GETTABLEKS                       R8 R7 K8 ["Row"]
       25 GETTABLEKS                       R8 R8 K9 ["Label"]
       27 GETTABLEKS                       R8 R8 K10 ["Text"]
       29 LOADK                            R10 K11 ["%%.%*:"]
       30 MOVE                             R12 R1
       31 NAMECALL                         R10 R10 K4 ["format"]
       33 CALL                             R10 2 1
       34 NAMECALL                         R8 R8 K12 ["match"]
       36 CALL                             R8 2 1
       37 JUMPIFNOT                        R8 ; [+16]
       38 LOADK                            R11 K6 ["TextButton"]
       39 NAMECALL                         R9 R7 K7 ["IsA"]
       41 CALL                             R9 2 1
       42 FASTCALL2K                       ASSERT R9 K13 ; [+4]
       44 LOADK                            R10 K13 ["Tab should be a button"]
       45 GETIMPORT                        R8 K15 [assert]
       47 CALL                             R8 2 0
       48 GETUPVAL                         R8 1
       49 GETTABLEKS                       R8 R8 K16 ["clickSimpleTab"]
       51 MOVE                             R9 R7
       52 CALL                             R8 1 0
       53 RETURN                           R0 0
       54 FORGLOOP                         R3 2 ; [-37]
       56 GETIMPORT                        R3 K2 [error]
       58 LOADK                            R4 K17 ["Could not find %*"]
       59 MOVE                             R6 R1
       60 NAMECALL                         R4 R4 K4 ["format"]
       62 CALL                             R4 2 1
       63 CALL                             R3 1 0
       64 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instanceByPath"]
        3 LOADK                            R2 K1 ["AvatarScreen"]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_55:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instanceByPath"]
        3 LOADK                            R2 K1 ["AvatarScreen.Contents.Tabs.AssetPalettes.PickTabMenu"]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_56:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instanceByPath"]
        3 LOADK                            R2 K1 ["AvatarScreen.Contents.Tabs.TabBar.PickTabMenu"]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_57:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["TopLevelDetector"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_58:
        0 GETIMPORT                        R1 K2 [os.clock]
        2 CALL                             R1 0 1
        3 GETIMPORT                        R3 K2 [os.clock]
        5 CALL                             R3 0 1
        6 SUB                              R2 R3 R1
        7 ORK                              R3 R0 K3 [1]
        8 JUMPIFNOTLT                      R2 R3 ; [+16]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K4 ["AvatarScreen"]
       13 GETTABLEKS                       R2 R2 K5 ["isActive"]
       15 CALL                             R2 0 1
       16 JUMPIFNOT                        R2 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K6 ["act"]
       21 GETIMPORT                        R3 K9 [task.wait]
       23 CALL                             R2 1 0
       24 JUMPBACK                         ; [-22]
       25 GETIMPORT                        R2 K11 [error]
       27 LOADK                            R3 K12 ["AvatarScreen didn't become active within timeout"]
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_59:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["AvatarScreen.Contents.Tabs.TabBar.ScrollingFrame.Scroller.Tabs"]
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_60:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["AvatarScreen"]
        4 GETTABLEKS                       R2 R2 K1 ["XPATH_ASSET_PALETTES"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clickPath"]
        3 LOADK                            R2 K1 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.ScrollingFrame.Scroller.item_builtin_%*.Contents.TextButton"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_62:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clickPath"]
        3 LOADK                            R2 K1 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.ScrollingFrame.Scroller.item_instance_%*.Contents.TextButton"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_63:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["expectInstanceByPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.ScrollingFrame.Scroller"]
        4 CALL                             R0 1 1
        5 JUMPIF                           R0 ; [+4]
        6 GETIMPORT                        R1 K3 [error]
        8 LOADK                            R2 K4 ["Scroller not found"]
        9 CALL                             R1 1 0
       10 LOADN                            R1 0
       11 LOADN                            R2 0
       12 NAMECALL                         R3 R0 K5 ["GetChildren"]
       14 CALL                             R3 1 3
       15 FORGPREP                         R3
       16 GETTABLEKS                       R8 R7 K6 ["Name"]
       18 LOADK                            R10 K7 ["item_([a-z]+)_([0-9]+)"]
       19 NAMECALL                         R8 R8 K8 ["match"]
       21 CALL                             R8 2 2
       22 JUMPIFEQKNIL                     R8 ; [+48]
       24 JUMPIFEQKNIL                     R9 ; [+46]
       26 FASTCALL1                        TONUMBER R9 ; [+3]
       27 MOVE                             R11 R9
       28 GETIMPORT                        R10 K10 [tonumber]
       30 CALL                             R10 1 1
       31 JUMPIFNOTEQKNIL                  R10 ; [+2]
       33 LOADB                            R12 0 +1
       34 LOADB                            R12 1
       35 FASTCALL2K                       ASSERT R12 K11 ; [+4]
       37 LOADK                            R13 K11 ["Pattern should not be returning non-numeric indexes"]
       38 GETIMPORT                        R11 K13 [assert]
       40 CALL                             R11 2 0
       41 JUMPIFNOTEQKS                    R8 K14 ["builtin"] ; [+10]
       43 FASTCALL2                        MATH_MAX R1 R10 ; [+5]
       45 MOVE                             R12 R1
       46 MOVE                             R13 R10
       47 GETIMPORT                        R11 K17 [math.max]
       49 CALL                             R11 2 1
       50 MOVE                             R1 R11
       51 JUMP                             ; [+19]
       52 JUMPIFNOTEQKS                    R8 K18 ["instance"] ; [+10]
       54 FASTCALL2                        MATH_MAX R2 R10 ; [+5]
       56 MOVE                             R12 R2
       57 MOVE                             R13 R10
       58 GETIMPORT                        R11 K17 [math.max]
       60 CALL                             R11 2 1
       61 MOVE                             R2 R11
       62 JUMP                             ; [+8]
       63 GETIMPORT                        R11 K3 [error]
       65 LOADK                            R12 K19 ["Unknown item type: %*"]
       66 MOVE                             R14 R8
       67 NAMECALL                         R12 R12 K20 ["format"]
       69 CALL                             R12 2 1
       70 CALL                             R11 1 0
       71 FORGLOOP                         R3 2 ; [-56]
       73 DUPTABLE                         R3 K23 [{"builtins", "instances"}]
       74 SETTABLEKS                       R1 R3 K21 ["builtins"]
       76 SETTABLEKS                       R2 R3 K22 ["instances"]
       78 RETURN                           R3 1

PROTO_64:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["expectInstanceByPath"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["AvatarScreen"]
        6 GETTABLEKS                       R1 R1 K2 ["XPATH_ASSET_PALETTES"]
        8 CALL                             R0 1 1
        9 JUMPIF                           R0 ; [+4]
       10 GETIMPORT                        R1 K4 [error]
       12 LOADK                            R2 K5 ["Asset palettes not found"]
       13 CALL                             R1 1 0
       14 NAMECALL                         R1 R0 K6 ["GetChildren"]
       16 CALL                             R1 1 3
       17 FORGPREP                         R1
       18 LOADK                            R8 K7 ["TextButton"]
       19 NAMECALL                         R6 R5 K8 ["IsA"]
       21 CALL                             R6 2 1
       22 JUMPIFNOT                        R6 ; [+16]
       23 GETTABLEKS                       R6 R5 K9 ["Row"]
       25 GETTABLEKS                       R6 R6 K10 ["Label"]
       27 GETTABLEKS                       R6 R6 K11 ["FontFace"]
       29 GETTABLEKS                       R6 R6 K12 ["Bold"]
       31 JUMPIFNOT                        R6 ; [+7]
       32 GETTABLEKS                       R6 R5 K9 ["Row"]
       34 GETTABLEKS                       R6 R6 K10 ["Label"]
       36 GETTABLEKS                       R6 R6 K13 ["Text"]
       38 RETURN                           R6 1
       39 FORGLOOP                         R1 2 ; [-22]
       41 GETIMPORT                        R1 K4 [error]
       43 LOADK                            R2 K14 ["Palettes are open, but there is no open palette"]
       44 CALL                             R1 1 0
       45 RETURN                           R0 0

PROTO_65:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AvatarScreen"]
        3 GETTABLEKS                       R1 R1 K1 ["selectedPaletteText"]
        5 CALL                             R1 0 1
        6 LOADK                            R3 K2 [".+%.(.-):%[%]$"]
        7 NAMECALL                         R1 R1 K3 ["match"]
        9 CALL                             R1 2 1
       10 FASTCALL2K                       ASSERT R1 K4 ; [+4]
       12 LOADK                            R2 K4 ["Couldn't match palette key"]
       13 GETIMPORT                        R0 K6 [assert]
       15 CALL                             R0 2 1
       16 RETURN                           R0 1

PROTO_66:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["instanceByPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.Contents.Contents.Preview.DummyPreview.DummyPreview.WorldModel.Dummy"]
        4 CALL                             R0 1 1
        5 JUMPIFEQKNIL                     R0 ; [+2]
        7 RETURN                           R0 1
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["expectInstanceByPath"]
       11 LOADK                            R2 K1 ["AvatarScreen.Contents.Contents.Preview.DummyPreview.DummyPreview.WorldModel.Dummy"]
       12 CALL                             R1 1 1
       13 RETURN                           R1 1

PROTO_67:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["expectInstanceByPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.Contents.Contents.Preview.DummyPreview.DummyPreview"]
        4 CALL                             R0 1 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R0 ; [+5]
        8 LOADK                            R4 K2 ["ViewportFrame"]
        9 NAMECALL                         R2 R0 K3 ["IsA"]
       11 CALL                             R2 2 1
       12 FASTCALL2K                       ASSERT R2 K4 ; [+4]
       14 LOADK                            R3 K4 ["AvatarScreen ViewportFrame not found"]
       15 GETIMPORT                        R1 K6 [assert]
       17 CALL                             R1 2 0
       18 GETTABLEKS                       R1 R0 K7 ["CurrentCamera"]
       20 JUMPIFNOTEQKNIL                  R1 ; [+2]
       22 LOADB                            R3 0 +1
       23 LOADB                            R3 1
       24 FASTCALL2K                       ASSERT R3 K8 ; [+4]
       26 LOADK                            R4 K8 ["AvatarScreen ViewportFrame has no CurrentCamera"]
       27 GETIMPORT                        R2 K6 [assert]
       29 CALL                             R2 2 0
       30 GETTABLEKS                       R2 R1 K9 ["CFrame"]
       32 RETURN                           R2 1

PROTO_68:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+50]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["expectInstanceByPath"]
        6 LOADK                            R1 K1 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.AddItemButton.SplitButtonContainer.AddButton"]
        7 CALL                             R0 1 1
        8 JUMPIFNOTEQKNIL                  R0 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 LOADK                            R3 K2 ["Add item button not found\nClosest match: %*"]
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K3 ["debugPath"]
       16 LOADK                            R6 K4 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.AddItemButton.SplitButtonContainer"]
       17 CALL                             R5 1 1
       18 NAMECALL                         R3 R3 K5 ["format"]
       20 CALL                             R3 2 1
       21 FASTCALL2                        ASSERT R2 R3 ; [+3]
       23 GETIMPORT                        R1 K7 [assert]
       25 CALL                             R1 2 0
       26 LOADK                            R4 K8 ["GuiButton"]
       27 NAMECALL                         R2 R0 K9 ["IsA"]
       29 CALL                             R2 2 1
       30 JUMPIFNOT                        R2 ; [+2]
       31 MOVE                             R1 R0
       32 JUMP                             ; [+5]
       33 LOADK                            R3 K8 ["GuiButton"]
       34 LOADB                            R4 1
       35 NAMECALL                         R1 R0 K10 ["FindFirstChildWhichIsA"]
       37 CALL                             R1 3 1
       38 JUMPIFNOTEQKNIL                  R1 ; [+2]
       40 LOADB                            R3 0 +1
       41 LOADB                            R3 1
       42 FASTCALL2K                       ASSERT R3 K11 ; [+4]
       44 LOADK                            R4 K11 ["Add item button has no clickable GuiButton"]
       45 GETIMPORT                        R2 K7 [assert]
       47 CALL                             R2 2 0
       48 GETUPVAL                         R2 2
       49 MOVE                             R3 R1
       50 DUPTABLE                         R4 K15 [{["resizeAncestors"] = True, ["forceResize"] = True}]
       51 CALL                             R2 2 0
       52 RETURN                           R0 0
       53 GETUPVAL                         R0 1
       54 GETTABLEKS                       R0 R0 K16 ["clickPath"]
       56 LOADK                            R1 K17 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.AddItemButton.Inner.Contents.TextButton"]
       57 CALL                             R0 1 0
       58 RETURN                           R0 0

PROTO_69:
        0 LOADK                            R4 K0 ["ImageLabel"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+3]
        5 GETTABLEKS                       R1 R0 K2 ["Image"]
        7 RETURN                           R1 1
        8 MOVE                             R1 R0
        9 RETURN                           R1 1

PROTO_70:
        0 GETTABLEKS                       R3 R0 K0 ["yPosition"]
        2 GETTABLEKS                       R4 R1 K0 ["yPosition"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_71:
        0 DUPCLOSURE                       R0 K0 [PROTO_69]
        1 DUPCLOSURE                       R1 K1 [PROTO_70]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["expectInstanceByPath"]
        5 LOADK                            R3 K3 ["AvatarScreen.Contents.Contents.Preview.EquippedItemsSidebar"]
        6 CALL                             R2 1 1
        7 NEWTABLE                         R3 0 0
        9 GETTABLEKS                       R4 R2 K4 ["Contents"]
       11 GETTABLEKS                       R4 R4 K5 ["LayeredClothingEquipment"]
       13 NAMECALL                         R4 R4 K6 ["GetChildren"]
       15 CALL                             R4 1 3
       16 FORGPREP                         R4
       17 DUPTABLE                         R11 K10 [{"yPosition", "instance", "preview"}]
       18 GETTABLEKS                       R12 R8 K11 ["AbsolutePosition"]
       20 GETTABLEKS                       R12 R12 K12 ["Y"]
       22 SETTABLEKS                       R12 R11 K7 ["yPosition"]
       24 SETTABLEKS                       R8 R11 K8 ["instance"]
       26 GETUPVAL                         R13 1
       27 GETTABLEKS                       R13 R13 K13 ["getByTestId"]
       29 MOVE                             R14 R8
       30 LOADK                            R15 K14 ["EquippedItemPreview"]
       31 CALL                             R13 2 1
       32 GETTABLEKS                       R13 R13 K15 ["Inner"]
       34 GETTABLEKS                       R13 R13 K16 ["Preview"]
       36 LOADK                            R16 K17 ["ImageLabel"]
       37 NAMECALL                         R14 R13 K18 ["IsA"]
       39 CALL                             R14 2 1
       40 JUMPIFNOT                        R14 ; [+3]
       41 GETTABLEKS                       R12 R13 K19 ["Image"]
       43 JUMP                             ; [+1]
       44 MOVE                             R12 R13
       45 SETTABLEKS                       R12 R11 K9 ["preview"]
       47 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       49 MOVE                             R10 R3
       50 GETIMPORT                        R9 K22 [table.insert]
       52 CALL                             R9 2 0
       53 FORGLOOP                         R4 2 ; [-37]
       55 NEWTABLE                         R4 0 0
       57 GETTABLEKS                       R5 R2 K23 ["OtherEquipment"]
       59 GETTABLEKS                       R5 R5 K24 ["Scroller"]
       61 NAMECALL                         R5 R5 K6 ["GetChildren"]
       63 CALL                             R5 1 3
       64 FORGPREP                         R5
       65 LOADK                            R12 K25 ["Frame"]
       66 NAMECALL                         R10 R9 K18 ["IsA"]
       68 CALL                             R10 2 1
       69 JUMPIFNOT                        R10 ; [+36]
       70 GETTABLEKS                       R10 R9 K15 ["Inner"]
       72 LOADK                            R12 K16 ["Preview"]
       73 NAMECALL                         R10 R10 K26 ["FindFirstChild"]
       75 CALL                             R10 2 1
       76 DUPTABLE                         R13 K10 [{"yPosition", "instance", "preview"}]
       77 GETTABLEKS                       R14 R9 K11 ["AbsolutePosition"]
       79 GETTABLEKS                       R14 R14 K12 ["Y"]
       81 SETTABLEKS                       R14 R13 K7 ["yPosition"]
       83 SETTABLEKS                       R9 R13 K8 ["instance"]
       85 JUMPIFEQKNIL                     R10 ; [+11]
       87 LOADK                            R17 K17 ["ImageLabel"]
       88 NAMECALL                         R15 R10 K18 ["IsA"]
       90 CALL                             R15 2 1
       91 JUMPIFNOT                        R15 ; [+3]
       92 GETTABLEKS                       R14 R10 K19 ["Image"]
       94 JUMP                             ; [+3]
       95 MOVE                             R14 R10
       96 JUMP                             ; [+1]
       97 LOADNIL                          R14
       98 SETTABLEKS                       R14 R13 K9 ["preview"]
      100 FASTCALL2                        TABLE_INSERT R4 R13 ; [+4]
      102 MOVE                             R12 R4
      103 GETIMPORT                        R11 K22 [table.insert]
      105 CALL                             R11 2 0
      106 FORGLOOP                         R5 2 ; [-42]
      108 GETIMPORT                        R5 K28 [table.sort]
      110 MOVE                             R6 R3
      111 MOVE                             R7 R1
      112 CALL                             R5 2 0
      113 GETIMPORT                        R5 K28 [table.sort]
      115 MOVE                             R6 R4
      116 MOVE                             R7 R1
      117 CALL                             R5 2 0
      118 DUPTABLE                         R5 K31 [{"layeredClothing", "otherEquipment"}]
      119 SETTABLEKS                       R3 R5 K29 ["layeredClothing"]
      121 SETTABLEKS                       R4 R5 K30 ["otherEquipment"]
      123 RETURN                           R5 1

PROTO_72:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.StageSelect.Contents.Publish"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_73:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.StageSelect.Contents.CheckBody"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_74:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.StageSelect.Contents.CheckFace"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_75:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.StageSelect.SettingsButton"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["queryByText"]
        7 LOADK                            R2 K2 ["AvatarSettings.%*:"]
        8 MOVE                             R4 R0
        9 NAMECALL                         R2 R2 K3 ["format"]
       11 CALL                             R2 2 1
       12 DUPTABLE                         R3 K6 [{["exact"] = False}]
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_77:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["queryByText"]
        7 LOADK                            R2 K2 ["AvatarSettings.RunValidation:"]
        8 DUPTABLE                         R3 K5 [{["exact"] = False}]
        9 CALL                             R1 2 1
       10 JUMPIFNOTEQKNIL                  R1 ; [+2]
       12 LOADB                            R0 0 +1
       13 LOADB                            R0 1
       14 RETURN                           R0 1

PROTO_78:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["queryByText"]
        7 LOADK                            R2 K2 ["AvatarSettings.RerunValidation:"]
        8 DUPTABLE                         R3 K5 [{["exact"] = False}]
        9 CALL                             R1 2 1
       10 JUMPIFNOTEQKNIL                  R1 ; [+2]
       12 LOADB                            R0 0 +1
       13 LOADB                            R0 1
       14 RETURN                           R0 1

PROTO_79:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["click"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_80:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["within"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K1 ["queryByText"]
        7 LOADK                            R1 K2 ["AvatarSettings.RunValidation:"]
        8 DUPTABLE                         R2 K5 [{["exact"] = False}]
        9 CALL                             R0 2 1
       10 JUMPIFNOTEQKNIL                  R0 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 FASTCALL2K                       ASSERT R2 K6 ; [+4]
       16 LOADK                            R3 K6 ["Run validation button not found in avatar settings"]
       17 GETIMPORT                        R1 K8 [assert]
       19 CALL                             R1 2 0
       20 GETUPVAL                         R1 2
       21 CALL                             R1 0 0
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R1 R1 K9 ["act"]
       25 NEWCLOSURE                       R2 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R0
       28 CALL                             R1 1 0
       29 RETURN                           R0 0

PROTO_81:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["AvatarScreen.StageSelect.Contents.Back.Button"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_82:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["getStyledDialogContent"]
        6 GETUPVAL                         R3 2
        7 CALL                             R2 1 1
        8 GETTABLEKS                       R2 R2 K2 ["Stars"]
       10 GETTABLEKS                       R2 R2 K2 ["Stars"]
       12 LOADK                            R3 K3 ["Star%*"]
       13 GETUPVAL                         R5 3
       14 NAMECALL                         R3 R3 K4 ["format"]
       16 CALL                             R3 2 1
       17 GETTABLE                         R1 R2 R3
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_83:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clickPath"]
        3 LOADK                            R2 K1 ["AvatarScreen.Contents.Contents.Preview.ContextualSurveyDialogButton"]
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["getSubWindow"]
        8 LOADN                            R2 1
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K3 ["act"]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R0
       18 CALL                             R2 1 0
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K4 ["clickStyledDialogButton"]
       22 MOVE                             R3 R1
       23 LOADN                            R4 1
       24 CALL                             R2 2 0
       25 RETURN                           R0 0

PROTO_84:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Mouse"]
        3 GETTABLEKS                       R0 R0 K1 ["SendMouseMoveEvent"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["AbsolutePosition"]
        8 GETTABLEKS                       R1 R1 K3 ["X"]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["AbsolutePosition"]
       13 GETTABLEKS                       R2 R2 K4 ["Y"]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K5 ["waitForInputEventsProcessed"]
       19 CALL                             R0 0 0
       20 RETURN                           R0 0

PROTO_85:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AvatarScreen"]
        3 GETTABLEKS                       R0 R0 K1 ["getSidebarItems"]
        5 CALL                             R0 0 1
        6 LOADNIL                          R1
        7 GETTABLEKS                       R2 R0 K2 ["layeredClothing"]
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETTABLEKS                       R7 R6 K3 ["instance"]
       14 GETUPVAL                         R8 1
       15 GETTABLEKS                       R8 R8 K4 ["act"]
       17 NEWCLOSURE                       R9 P0
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          VAL R7
       20 CALL                             R8 1 0
       21 NAMECALL                         R9 R7 K5 ["GetChildren"]
       23 CALL                             R9 1 1
       24 GETTABLEN                        R8 R9 1
       25 JUMPIFEQKNIL                     R8 ; [+14]
       27 LOADK                            R12 K6 ["Outer"]
       28 NAMECALL                         R10 R8 K7 ["FindFirstChild"]
       30 CALL                             R10 2 1
       31 NAMECALL                         R10 R10 K5 ["GetChildren"]
       33 CALL                             R10 1 1
       34 GETTABLEN                        R9 R10 1
       35 LOADK                            R11 K8 ["HideShowPane"]
       36 NAMECALL                         R9 R9 K7 ["FindFirstChild"]
       38 CALL                             R9 2 1
       39 MOVE                             R1 R9
       40 JUMPIFNOTEQKNIL                  R1 ; [+3]
       42 FORGLOOP                         R2 2 ; [-31]
       44 JUMPIFNOTEQKNIL                  R1 ; [+2]
       46 LOADB                            R3 0 +1
       47 LOADB                            R3 1
       48 FASTCALL2K                       ASSERT R3 K9 ; [+4]
       50 LOADK                            R4 K9 ["did not find button"]
       51 GETIMPORT                        R2 K11 [assert]
       53 CALL                             R2 2 0
       54 NAMECALL                         R2 R1 K12 ["GetFullName"]
       56 CALL                             R2 1 1
       57 GETIMPORT                        R3 K15 [string.find]
       59 MOVE                             R4 R2
       60 LOADK                            R5 K0 ["AvatarScreen"]
       61 CALL                             R3 2 1
       62 JUMPIFNOTEQKNIL                  R3 ; [+2]
       64 LOADB                            R5 0 +1
       65 LOADB                            R5 1
       66 FASTCALL2K                       ASSERT R5 K16 ; [+4]
       68 LOADK                            R6 K16 ["invalid path"]
       69 GETIMPORT                        R4 K11 [assert]
       71 CALL                             R4 2 0
       72 GETUPVAL                         R4 0
       73 GETTABLEKS                       R4 R4 K17 ["clickPath"]
       75 FASTCALL2                        STRING_SUB R2 R3 ; [+5]
       77 MOVE                             R6 R2
       78 MOVE                             R7 R3
       79 GETIMPORT                        R5 K19 [string.sub]
       81 CALL                             R5 2 1
       82 CALL                             R4 1 0
       83 RETURN                           R0 0

PROTO_86:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R2 R2 K1 ["Y"]
        4 GETTABLEKS                       R3 R1 K0 ["AbsolutePosition"]
        6 GETTABLEKS                       R3 R3 K1 ["Y"]
        8 JUMPIFEQ                         R2 R3 ; [+14]
       10 GETTABLEKS                       R3 R0 K0 ["AbsolutePosition"]
       12 GETTABLEKS                       R3 R3 K1 ["Y"]
       14 GETTABLEKS                       R4 R1 K0 ["AbsolutePosition"]
       16 GETTABLEKS                       R4 R4 K1 ["Y"]
       18 JUMPIFLT                         R3 R4 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 RETURN                           R2 1
       23 GETTABLEKS                       R3 R0 K0 ["AbsolutePosition"]
       25 GETTABLEKS                       R3 R3 K2 ["X"]
       27 GETTABLEKS                       R4 R1 K0 ["AbsolutePosition"]
       29 GETTABLEKS                       R4 R4 K2 ["X"]
       31 JUMPIFLT                         R3 R4 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 RETURN                           R2 1

PROTO_87:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_88:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_89:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["AvatarScreen"]
        3 GETTABLEKS                       R2 R2 K1 ["selectedPaletteKey"]
        5 CALL                             R2 0 1
        6 JUMPIFEQKS                       R2 K2 ["Skin"] ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 FASTCALL2K                       ASSERT R1 K3 ; [+4]
       12 LOADK                            R2 K3 ["Not on Skin tab"]
       13 GETIMPORT                        R0 K5 [assert]
       15 CALL                             R0 2 0
       16 NEWTABLE                         R0 0 0
       18 GETUPVAL                         R1 1
       19 GETTABLEKS                       R1 R1 K6 ["getAllByTestId"]
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K7 ["ui"]
       24 LOADK                            R3 K8 ["SkinPreview"]
       25 CALL                             R1 2 1
       26 GETIMPORT                        R2 K11 [table.sort]
       28 MOVE                             R3 R1
       29 DUPCLOSURE                       R4 K12 [PROTO_86]
       30 CALL                             R2 2 0
       31 MOVE                             R2 R1
       32 LOADNIL                          R3
       33 LOADNIL                          R4
       34 FORGPREP                         R2
       35 DUPTABLE                         R9 K16 [{"color", "click", "isClickable"}]
       36 GETTABLEKS                       R10 R6 K17 ["BackgroundColor3"]
       38 SETTABLEKS                       R10 R9 K13 ["color"]
       40 NEWCLOSURE                       R10 P1
       41 CAPTURE                          UPVAL U2
       42 CAPTURE                          UPVAL U3
       43 CAPTURE                          VAL R6
       44 SETTABLEKS                       R10 R9 K14 ["click"]
       46 LOADK                            R13 K18 ["TextButton"]
       47 NAMECALL                         R11 R6 K19 ["IsA"]
       49 CALL                             R11 2 1
       50 NOT                              R10 R11
       51 SETTABLEKS                       R10 R9 K15 ["isClickable"]
       53 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       55 MOVE                             R8 R0
       56 GETIMPORT                        R7 K21 [table.insert]
       58 CALL                             R7 2 0
       59 FORGLOOP                         R2 2 ; [-25]
       61 RETURN                           R0 1

PROTO_90:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Decal"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K2 [Instance.new]
        6 LOADK                            R3 K4 ["WrapTextureTransfer"]
        7 CALL                             R2 1 1
        8 SETTABLEKS                       R1 R2 K5 ["Parent"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K6 ["select"]
       13 NEWTABLE                         R4 0 1
       15 MOVE                             R5 R1
       16 SETLIST                          R4 R5 1 [1]
       18 CALL                             R3 1 0
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K7 ["AvatarScreen"]
       22 GETTABLEKS                       R3 R3 K8 ["clickAddItem"]
       24 CALL                             R3 0 0
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K9 ["DisambiguationMenu"]
       28 GETTABLEKS                       R4 R4 K10 ["isOpen"]
       30 CALL                             R4 0 1
       31 FASTCALL2K                       ASSERT R4 K11 ; [+4]
       33 LOADK                            R5 K11 ["Disambiguation menu not open"]
       34 GETIMPORT                        R3 K13 [assert]
       36 CALL                             R3 2 0
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K9 ["DisambiguationMenu"]
       40 GETTABLEKS                       R3 R3 K14 ["getEntry"]
       42 LOADK                            R4 K3 ["Decal"]
       43 CALL                             R3 1 1
       44 GETUPVAL                         R4 0
       45 GETTABLEKS                       R4 R4 K9 ["DisambiguationMenu"]
       47 GETTABLEKS                       R4 R4 K15 ["openAmbiguousAssetTypeDropdown"]
       49 MOVE                             R5 R3
       50 CALL                             R4 1 1
       51 GETUPVAL                         R5 0
       52 GETTABLEKS                       R5 R5 K9 ["DisambiguationMenu"]
       54 GETTABLEKS                       R5 R5 K16 ["clickMatchingDropdownEntry"]
       56 MOVE                             R6 R4
       57 MOVE                             R7 R0
       58 CALL                             R5 2 0
       59 GETUPVAL                         R5 0
       60 GETTABLEKS                       R5 R5 K9 ["DisambiguationMenu"]
       62 GETTABLEKS                       R5 R5 K17 ["clickOk"]
       64 CALL                             R5 0 0
       65 RETURN                           R0 0

PROTO_91:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Mouse"]
        3 GETTABLEKS                       R0 R0 K1 ["SendMouseMoveEvent"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["AbsolutePosition"]
        8 GETTABLEKS                       R2 R2 K3 ["X"]
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K5 ["AbsoluteSize"]
       13 GETTABLEKS                       R4 R4 K3 ["X"]
       15 MULK                             R3 R4 K4 [0.5]
       16 ADD                              R1 R2 R3
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K2 ["AbsolutePosition"]
       20 GETTABLEKS                       R3 R3 K6 ["Y"]
       22 GETUPVAL                         R5 1
       23 GETTABLEKS                       R5 R5 K5 ["AbsoluteSize"]
       25 GETTABLEKS                       R5 R5 K6 ["Y"]
       27 MULK                             R4 R5 K4 [0.5]
       28 ADD                              R2 R3 R4
       29 CALL                             R0 2 0
       30 GETUPVAL                         R0 0
       31 GETTABLEKS                       R0 R0 K7 ["waitForInputEventsProcessed"]
       33 CALL                             R0 0 0
       34 RETURN                           R0 0

PROTO_92:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["expectInstanceByPath"]
        3 LOADK                            R2 K1 ["AvatarScreen.Contents.Contents.CatalogContainer.CatalogContainer.Catalog.ScrollingFrame.Scroller"]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+4]
        6 GETIMPORT                        R2 K3 [error]
        8 LOADK                            R3 K4 ["Catalog scroller not found"]
        9 CALL                             R2 1 0
       10 LOADNIL                          R2
       11 NAMECALL                         R3 R1 K5 ["GetChildren"]
       13 CALL                             R3 1 3
       14 FORGPREP                         R3
       15 GETTABLEKS                       R8 R7 K6 ["Name"]
       17 LOADK                            R10 K7 ["^item_([a-z]+)_%d+$"]
       18 NAMECALL                         R8 R8 K8 ["match"]
       20 CALL                             R8 2 1
       21 JUMPIFNOTEQ                      R8 R0 ; [+3]
       23 MOVE                             R2 R7
       24 JUMP                             ; [+2]
       25 FORGLOOP                         R3 2 ; [-11]
       27 JUMPIF                           R2 ; [+29]
       28 NEWTABLE                         R3 0 0
       30 NAMECALL                         R4 R1 K5 ["GetChildren"]
       32 CALL                             R4 1 3
       33 FORGPREP                         R4
       34 GETTABLEKS                       R11 R8 K6 ["Name"]
       36 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       38 MOVE                             R10 R3
       39 GETIMPORT                        R9 K11 [table.insert]
       41 CALL                             R9 2 0
       42 FORGLOOP                         R4 2 ; [-9]
       44 GETIMPORT                        R4 K3 [error]
       46 LOADK                            R5 K12 ["No catalog item found with source '%*'. Scroller children: %*"]
       47 MOVE                             R7 R0
       48 GETIMPORT                        R8 K14 [table.concat]
       50 MOVE                             R9 R3
       51 LOADK                            R10 K15 [", "]
       52 CALL                             R8 2 1
       53 NAMECALL                         R5 R5 K16 ["format"]
       55 CALL                             R5 3 1
       56 CALL                             R4 1 0
       57 LOADNIL                          R3
       58 LOADK                            R6 K17 ["Contents"]
       59 LOADB                            R7 1
       60 NAMECALL                         R4 R2 K18 ["FindFirstChild"]
       62 CALL                             R4 3 1
       63 JUMPIFNOT                        R4 ; [+7]
       64 LOADK                            R7 K19 ["GuiObject"]
       65 NAMECALL                         R5 R4 K20 ["IsA"]
       67 CALL                             R5 2 1
       68 JUMPIFNOT                        R5 ; [+2]
       69 MOVE                             R3 R4
       70 JUMP                             ; [+12]
       71 LOADK                            R7 K21 ["TextButton"]
       72 LOADB                            R8 1
       73 NAMECALL                         R5 R2 K22 ["FindFirstChildWhichIsA"]
       75 CALL                             R5 3 1
       76 JUMPIF                           R5 ; [+5]
       77 LOADK                            R7 K23 ["ImageButton"]
       78 LOADB                            R8 1
       79 NAMECALL                         R5 R2 K22 ["FindFirstChildWhichIsA"]
       81 CALL                             R5 3 1
       82 MOVE                             R3 R5
       83 JUMPIF                           R3 ; [+9]
       84 GETIMPORT                        R5 K3 [error]
       86 LOADK                            R6 K24 ["No hoverable element found in catalog item '%*'"]
       87 GETTABLEKS                       R8 R2 K6 ["Name"]
       89 NAMECALL                         R6 R6 K16 ["format"]
       91 CALL                             R6 2 1
       92 CALL                             R5 1 0
       93 JUMPIFNOTEQKNIL                  R3 ; [+2]
       95 LOADB                            R6 0 +1
       96 LOADB                            R6 1
       97 FASTCALL2K                       ASSERT R6 K25 ; [+4]
       99 LOADK                            R7 K25 ["hoverTarget must exist"]
      100 GETIMPORT                        R5 K27 [assert]
      102 CALL                             R5 2 0
      103 GETUPVAL                         R5 1
      104 GETTABLEKS                       R5 R5 K28 ["act"]
      106 NEWCLOSURE                       R6 P0
      107 CAPTURE                          UPVAL U2
      108 CAPTURE                          REF R3
      109 CALL                             R5 1 0
      110 CLOSEUPVALS                      R3
      111 RETURN                           R0 0

PROTO_93:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Mouse"]
        3 GETTABLEKS                       R0 R0 K1 ["SendMouseMoveEvent"]
        5 LOADN                            R1 9999
        6 LOADN                            R2 9999
        7 CALL                             R0 2 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["waitForInputEventsProcessed"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_94:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_93]
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_95:
        0 LOADK                            R3 K0 ["MakeupDescription"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_96:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AvatarScreen"]
        3 GETTABLEKS                       R0 R0 K1 ["getDummy"]
        5 CALL                             R0 0 1
        6 LOADK                            R3 K2 ["HumanoidDescription"]
        7 LOADB                            R4 1
        8 NAMECALL                         R1 R0 K3 ["FindFirstChildWhichIsA"]
       10 CALL                             R1 3 1
       11 FASTCALL2K                       ASSERT R1 K4 ; [+5]
       13 MOVE                             R3 R1
       14 LOADK                            R4 K4 ["HumanoidDescription not found under dummy"]
       15 GETIMPORT                        R2 K6 [assert]
       17 CALL                             R2 2 0
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K7 ["count"]
       21 NAMECALL                         R3 R1 K8 ["GetChildren"]
       23 CALL                             R3 1 1
       24 DUPCLOSURE                       R4 K9 [PROTO_95]
       25 CALL                             R2 2 -1
       26 RETURN                           R2 -1

PROTO_97:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["instanceByPath"]
        3 LOADK                            R1 K1 ["Children.ErrorAlert.Alert.Contents.Description"]
        4 CALL                             R0 1 1
        5 LOADB                            R2 1
        6 JUMPIFEQKNIL                     R0 ; [+5]
        8 LOADK                            R4 K2 ["TextLabel"]
        9 NAMECALL                         R2 R0 K3 ["IsA"]
       11 CALL                             R2 2 1
       12 FASTCALL2K                       ASSERT R2 K4 ; [+4]
       14 LOADK                            R3 K4 ["Description isn't a valid instance"]
       15 GETIMPORT                        R1 K6 [assert]
       17 CALL                             R1 2 0
       18 MOVE                             R1 R0
       19 JUMPIFNOT                        R1 ; [+2]
       20 GETTABLEKS                       R1 R0 K7 ["Text"]
       22 RETURN                           R1 1

PROTO_98:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["instanceByPath"]
        3 LOADK                            R1 K1 ["Children.GenerationCard.TitlePane.Title"]
        4 CALL                             R0 1 1
        5 LOADB                            R2 1
        6 JUMPIFEQKNIL                     R0 ; [+5]
        8 LOADK                            R4 K2 ["TextLabel"]
        9 NAMECALL                         R2 R0 K3 ["IsA"]
       11 CALL                             R2 2 1
       12 FASTCALL2K                       ASSERT R2 K4 ; [+4]
       14 LOADK                            R3 K4 ["Title isn't a valid instance"]
       15 GETIMPORT                        R1 K6 [assert]
       17 CALL                             R1 2 0
       18 MOVE                             R1 R0
       19 JUMPIFNOT                        R1 ; [+2]
       20 GETTABLEKS                       R1 R0 K7 ["Text"]
       22 RETURN                           R1 1

PROTO_99:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["expectInstanceByPath"]
        3 LOADK                            R1 K1 ["Children.Contents.SplitView.Pane 1.Child.ModelPreview.ModelPreview.ViewportFrame.WorldModel.Dummy"]
        4 CALL                             R0 1 1
        5 RETURN                           R0 1

PROTO_100:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Children.Controls.Controls.Contents.Start"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Children.GenerationCard"]
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K2 ["getSubWindow"]
        8 LOADN                            R1 1
        9 CALL                             R0 1 1
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K3 ["clickStyledDialogButton"]
       13 MOVE                             R2 R0
       14 LOADN                            R3 1
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_102:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AutoSetupScreen"]
        3 GETTABLEKS                       R1 R1 K1 ["isActive"]
        5 CALL                             R1 0 1
        6 FASTCALL2K                       ASSERT R1 K2 ; [+4]
        8 LOADK                            R2 K2 ["Auto setup screen is not active"]
        9 GETIMPORT                        R0 K4 [assert]
       11 CALL                             R0 2 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K5 ["instanceByPath"]
       15 LOADK                            R2 K6 ["Children.Controls"]
       16 CALL                             R1 1 1
       17 JUMPIFNOTEQKNIL                  R1 ; [+2]
       19 LOADB                            R0 0 +1
       20 LOADB                            R0 1
       21 RETURN                           R0 1

PROTO_103:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AutoSetupScreen"]
        3 GETTABLEKS                       R1 R1 K1 ["getDummy"]
        5 CALL                             R1 0 1
        6 JUMPIFNOTEQKNIL                  R1 ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_104:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Children.Contents.SplitView.Pane 1.Child.ToggleBar.Toggle"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_105:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["act"]
        3 GETIMPORT                        R3 K3 [task.wait]
        5 CALL                             R2 1 0
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K4 ["expectInstanceByPath"]
        9 LOADK                            R3 K5 ["Children.Contents.SplitView.Pane 2.Child"]
       10 CALL                             R2 1 1
       11 JUMPIFNOTEQKNIL                  R2 ; [+2]
       13 LOADB                            R4 0 +1
       14 LOADB                            R4 1
       15 FASTCALL2K                       ASSERT R4 K6 ; [+4]
       17 LOADK                            R5 K6 ["Sort clothing table pane not found"]
       18 GETIMPORT                        R3 K8 [assert]
       20 CALL                             R3 2 0
       21 NAMECALL                         R3 R2 K9 ["GetDescendants"]
       23 CALL                             R3 1 3
       24 FORGPREP                         R3
       25 LOADK                            R10 K10 ["ScrollingFrame"]
       26 NAMECALL                         R8 R7 K11 ["IsA"]
       28 CALL                             R8 2 1
       29 JUMPIFNOT                        R8 ; [+21]
       30 GETTABLEKS                       R8 R7 K12 ["AbsoluteSize"]
       32 GETTABLEKS                       R8 R8 K13 ["X"]
       34 LOADN                            R9 1
       35 JUMPIFLT                         R8 R9 ; [+8]
       37 GETTABLEKS                       R8 R7 K12 ["AbsoluteSize"]
       39 GETTABLEKS                       R8 R8 K14 ["Y"]
       41 LOADN                            R9 1
       42 JUMPIFNOTLT                      R8 R9 ; [+8]
       44 GETIMPORT                        R8 K17 [UDim2.fromOffset]
       46 LOADN                            R9 400
       47 LOADN                            R10 600
       48 CALL                             R8 2 1
       49 SETTABLEKS                       R8 R7 K18 ["Size"]
       51 FORGLOOP                         R3 2 ; [-27]
       53 GETUPVAL                         R3 0
       54 GETTABLEKS                       R3 R3 K0 ["act"]
       56 GETIMPORT                        R4 K3 [task.wait]
       58 CALL                             R3 1 0
       59 NEWTABLE                         R3 0 0
       61 NAMECALL                         R4 R2 K9 ["GetDescendants"]
       63 CALL                             R4 1 3
       64 FORGPREP                         R4
       65 GETTABLEKS                       R9 R8 K19 ["Name"]
       67 JUMPIFNOTEQKS                    R9 K20 ["SelectInput"] ; [+13]
       69 LOADK                            R11 K21 ["GuiButton"]
       70 NAMECALL                         R9 R8 K11 ["IsA"]
       72 CALL                             R9 2 1
       73 JUMPIFNOT                        R9 ; [+7]
       74 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       76 MOVE                             R10 R3
       77 MOVE                             R11 R8
       78 GETIMPORT                        R9 K24 [table.insert]
       80 CALL                             R9 2 0
       81 FORGLOOP                         R4 2 ; [-17]
       83 ORK                              R4 R1 K25 [1]
       84 GETTABLE                         R5 R3 R4
       85 JUMPIFNOTEQKNIL                  R5 ; [+2]
       87 LOADB                            R7 0 +1
       88 LOADB                            R7 1
       89 LOADK                            R8 K26 ["SelectInput at row index %* not found (found %* SelectInputs in sort clothing table)"]
       90 MOVE                             R10 R4
       91 LENGTH                           R11 R3
       92 NAMECALL                         R8 R8 K27 ["format"]
       94 CALL                             R8 3 1
       95 FASTCALL2                        ASSERT R7 R8 ; [+3]
       97 GETIMPORT                        R6 K8 [assert]
       99 CALL                             R6 2 0
      100 GETUPVAL                         R6 1
      101 GETTABLEKS                       R6 R6 K28 ["selectDropdownOption"]
      103 MOVE                             R7 R5
      104 MOVE                             R8 R0
      105 CALL                             R6 2 0
      106 RETURN                           R0 0

PROTO_106:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Children.StageSelect.SettingsButton"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_107:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Children.StageSelect.Contents.Back.Button"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_108:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["TopLevelDetector"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_109:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickInstance"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_110:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["TopLevelDetector"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 FASTCALL2K                       ASSERT R0 K2 ; [+5]
        7 MOVE                             R2 R0
        8 LOADK                            R3 K2 ["Settings popup not open"]
        9 GETIMPORT                        R1 K4 [assert]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K5 ["act"]
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          VAL R0
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_111:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["X"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Y"]
        7 LOADN                            R4 0
        8 LOADB                            R5 1
        9 GETIMPORT                        R6 K3 [game]
       11 LOADN                            R7 0
       12 NAMECALL                         R0 R0 K4 ["SendMouseButtonEvent"]
       14 CALL                             R0 7 0
       15 GETUPVAL                         R0 0
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K0 ["X"]
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K1 ["Y"]
       22 LOADN                            R4 0
       23 LOADB                            R5 0
       24 GETIMPORT                        R6 K3 [game]
       26 LOADN                            R7 0
       27 NAMECALL                         R0 R0 K4 ["SendMouseButtonEvent"]
       29 CALL                             R0 7 0
       30 RETURN                           R0 0

PROTO_112:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["TopLevelDetector"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 FASTCALL2K                       ASSERT R1 K2 ; [+5]
        7 MOVE                             R3 R1
        8 LOADK                            R4 K2 ["Settings popup not open"]
        9 GETIMPORT                        R2 K4 [assert]
       11 CALL                             R2 2 0
       12 NAMECALL                         R2 R1 K5 ["GetDescendants"]
       14 CALL                             R2 1 3
       15 FORGPREP                         R2
       16 LOADK                            R9 K6 ["TextLabel"]
       17 NAMECALL                         R7 R6 K7 ["IsA"]
       19 CALL                             R7 2 1
       20 JUMPIFNOT                        R7 ; [+36]
       21 GETIMPORT                        R7 K10 [string.find]
       23 GETTABLEKS                       R8 R6 K11 ["Text"]
       25 MOVE                             R9 R0
       26 LOADN                            R10 1
       27 LOADB                            R11 1
       28 CALL                             R7 4 1
       29 JUMPIFNOT                        R7 ; [+27]
       30 GETTABLEKS                       R7 R6 K12 ["AbsolutePosition"]
       32 GETTABLEKS                       R8 R6 K13 ["AbsoluteSize"]
       34 GETIMPORT                        R9 K16 [Vector2.new]
       36 GETTABLEKS                       R11 R7 K17 ["X"]
       38 GETTABLEKS                       R13 R8 K17 ["X"]
       40 DIVK                             R12 R13 K18 [2]
       41 ADD                              R10 R11 R12
       42 GETTABLEKS                       R12 R7 K19 ["Y"]
       44 GETTABLEKS                       R14 R8 K19 ["Y"]
       46 DIVK                             R13 R14 K18 [2]
       47 ADD                              R11 R12 R13
       48 CALL                             R9 2 1
       49 GETUPVAL                         R10 1
       50 GETTABLEKS                       R10 R10 K20 ["act"]
       52 NEWCLOSURE                       R11 P0
       53 CAPTURE                          UPVAL U2
       54 CAPTURE                          VAL R9
       55 CALL                             R10 1 0
       56 RETURN                           R0 0
       57 FORGLOOP                         R2 2 ; [-42]
       59 GETIMPORT                        R2 K22 [error]
       61 LOADK                            R3 K23 ["Setup type with key \"%*\" not found in settings"]
       62 MOVE                             R5 R0
       63 NAMECALL                         R3 R3 K24 ["format"]
       65 CALL                             R3 2 1
       66 CALL                             R2 1 0
       67 RETURN                           R0 0

PROTO_113:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AutoSetupScreen"]
        3 GETTABLEKS                       R0 R0 K1 ["clickSettings"]
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["AutoSetupScreen"]
        9 GETTABLEKS                       R0 R0 K2 ["clickSettingsSetupType"]
       11 LOADK                            R1 K3 [".AlignFront:"]
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K0 ["AutoSetupScreen"]
       16 GETTABLEKS                       R0 R0 K4 ["dismissSettings"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0

PROTO_114:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["expectInstanceByPath"]
        3 LOADK                            R1 K1 ["Children.Contents.SplitView.Pane 1.Child.ModelPreview.ModelPreview.ViewportFrame"]
        4 CALL                             R0 1 1
        5 LOADB                            R2 0
        6 JUMPIFEQKNIL                     R0 ; [+5]
        8 LOADK                            R4 K2 ["ViewportFrame"]
        9 NAMECALL                         R2 R0 K3 ["IsA"]
       11 CALL                             R2 2 1
       12 FASTCALL2K                       ASSERT R2 K4 ; [+4]
       14 LOADK                            R3 K4 ["ModelPreview ViewportFrame not found"]
       15 GETIMPORT                        R1 K6 [assert]
       17 CALL                             R1 2 0
       18 GETTABLEKS                       R1 R0 K7 ["CurrentCamera"]
       20 JUMPIFNOTEQKNIL                  R1 ; [+2]
       22 LOADB                            R3 0 +1
       23 LOADB                            R3 1
       24 FASTCALL2K                       ASSERT R3 K8 ; [+4]
       26 LOADK                            R4 K8 ["ModelPreview ViewportFrame has no CurrentCamera"]
       27 GETIMPORT                        R2 K6 [assert]
       29 CALL                             R2 2 0
       30 GETTABLEKS                       R2 R1 K9 ["CFrame"]
       32 RETURN                           R2 1

PROTO_115:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instanceByPath"]
        3 LOADK                            R2 K1 ["Provider.Buttons"]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_116:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Provider.Buttons.AddSelected"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_117:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByText"]
        9 LOADK                            R2 K3 ["SelectScreen.AvatarCreationTitle"]
       10 DUPTABLE                         R3 K6 [{["exact"] = False}]
       11 CALL                             R1 2 1
       12 JUMPIFNOTEQKNIL                  R1 ; [+2]
       14 LOADB                            R0 0 +1
       15 LOADB                            R0 1
       16 RETURN                           R0 1

PROTO_118:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-creation-generate"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_119:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-screen"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_120:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-empty"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_121:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-generation-options"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_122:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["within"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["ui"]
        6 CALL                             R3 1 1
        7 GETTABLEKS                       R3 R3 K2 ["queryAllByText"]
        9 MOVE                             R4 R0
       10 DUPTABLE                         R5 K5 [{["exact"] = False}]
       11 CALL                             R3 2 1
       12 LENGTH                           R2 R3
       13 LOADN                            R3 0
       14 JUMPIFLT                         R3 R2 ; [+2]
       16 LOADB                            R1 0 +1
       17 LOADB                            R1 1
       18 RETURN                           R1 1

PROTO_123:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["within"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["ui"]
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R2 R2 K2 ["queryByTestId"]
        9 LOADK                            R3 K3 ["avatar-chat-pipeline--item-%*--selected"]
       10 MOVE                             R5 R0
       11 NAMECALL                         R3 R3 K4 ["format"]
       13 CALL                             R3 2 1
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_124:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-effort"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_125:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clickByTestId"]
        3 LOADK                            R2 K1 ["avatar-chat-pipeline--item-%*"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_126:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clickByTestId"]
        3 LOADK                            R2 K1 ["avatar-chat-pipeline--item-%*--selected"]
        4 MOVE                             R4 R0
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_127:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-dynamic-head-checkbox--checkmark"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_128:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-dynamic-head-checkbox"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_129:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-r15-plus-checkbox--checkmark"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_130:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-r15-plus-checkbox"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_131:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-pipeline--item-full"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_132:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-generation-options-dismiss"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_133:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-confirm"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_134:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-failed"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_135:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-generating"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_136:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["getByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-progress-card"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["within"]
       14 MOVE                             R5 R1
       15 CALL                             R4 1 1
       16 GETTABLEKS                       R4 R4 K4 ["queryAllByText"]
       18 MOVE                             R5 R0
       19 DUPTABLE                         R6 K7 [{["exact"] = True}]
       20 CALL                             R4 2 1
       21 LENGTH                           R3 R4
       22 LOADN                            R4 0
       23 JUMPIFLT                         R4 R3 ; [+2]
       25 LOADB                            R2 0 +1
       26 LOADB                            R2 1
       27 RETURN                           R2 1

PROTO_137:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["getByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-progress-card"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K0 ["within"]
       14 MOVE                             R5 R1
       15 CALL                             R4 1 1
       16 GETTABLEKS                       R4 R4 K4 ["queryAllByText"]
       18 MOVE                             R5 R0
       19 DUPTABLE                         R6 K7 [{["exact"] = False}]
       20 CALL                             R4 2 1
       21 LENGTH                           R3 R4
       22 LOADN                            R4 0
       23 JUMPIFLT                         R4 R3 ; [+2]
       25 LOADB                            R2 0 +1
       26 LOADB                            R2 1
       27 RETURN                           R2 1

PROTO_138:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-progress-stages"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_139:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-generating-cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_140:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["queryByTestId"]
        7 LOADK                            R2 K2 ["avatar-chat-cancel-dialog--container"]
        8 CALL                             R1 1 1
        9 JUMPIFNOTEQKNIL                  R1 ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 RETURN                           R0 1

PROTO_141:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["within"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K1 ["getByTestId"]
        7 LOADK                            R1 K2 ["avatar-chat-cancel-dialog--content"]
        8 CALL                             R0 1 1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["within"]
       12 GETUPVAL                         R2 1
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R1 R1 K1 ["getByTestId"]
       16 LOADK                            R2 K3 ["avatar-chat-cancel-dialog--actions"]
       17 CALL                             R1 1 1
       18 LOADK                            R5 K4 ["GuiObject"]
       19 NAMECALL                         R3 R0 K5 ["IsA"]
       21 CALL                             R3 2 1
       22 JUMPIFNOT                        R3 ; [+4]
       23 LOADK                            R5 K4 ["GuiObject"]
       24 NAMECALL                         R3 R1 K5 ["IsA"]
       26 CALL                             R3 2 1
       27 FASTCALL2K                       ASSERT R3 K6 ; [+4]
       29 LOADK                            R4 K6 ["cancel dialog parts should be GuiObjects"]
       30 GETIMPORT                        R2 K8 [assert]
       32 CALL                             R2 2 0
       33 GETTABLEKS                       R3 R0 K9 ["LayoutOrder"]
       35 GETTABLEKS                       R4 R1 K9 ["LayoutOrder"]
       37 JUMPIFLT                         R3 R4 ; [+2]
       39 LOADB                            R2 0 +1
       40 LOADB                            R2 1
       41 RETURN                           R2 1

PROTO_142:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["within"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K1 ["getByTestId"]
        7 LOADK                            R1 K2 ["avatar-chat-cancel-dialog--actions-container"]
        8 CALL                             R0 1 1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["within"]
       12 MOVE                             R2 R0
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R1 R1 K1 ["getByTestId"]
       16 LOADK                            R2 K3 ["avatar-chat-cancel-dialog--actions-container--button-1"]
       17 CALL                             R1 1 1
       18 GETUPVAL                         R2 2
       19 MOVE                             R3 R1
       20 DUPTABLE                         R4 K7 [{["resizeAncestors"] = True, ["raiseZIndex"] = True}]
       21 CALL                             R2 2 0
       22 GETIMPORT                        R2 K10 [os.clock]
       24 CALL                             R2 0 1
       25 GETUPVAL                         R3 3
       26 GETTABLEKS                       R3 R3 K11 ["AvatarChatScreen"]
       28 GETTABLEKS                       R3 R3 K12 ["isCancelGenerationDialogOpen"]
       30 CALL                             R3 0 1
       31 JUMPIFNOT                        R3 ; [+18]
       32 GETIMPORT                        R4 K10 [os.clock]
       34 CALL                             R4 0 1
       35 SUB                              R3 R4 R2
       36 LOADN                            R4 1
       37 JUMPIFNOTLE                      R4 R3 ; [+5]
       39 GETIMPORT                        R3 K14 [error]
       41 LOADK                            R4 K15 ["Cancel generation dialog didn't close within timeout"]
       42 CALL                             R3 1 0
       43 GETUPVAL                         R3 4
       44 GETTABLEKS                       R3 R3 K16 ["act"]
       46 GETIMPORT                        R4 K19 [task.wait]
       48 CALL                             R3 1 0
       49 JUMPBACK                         ; [-25]
       50 RETURN                           R0 0

PROTO_143:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["within"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K1 ["getByTestId"]
        7 LOADK                            R1 K2 ["avatar-chat-cancel-dialog--close-affordance"]
        8 CALL                             R0 1 1
        9 GETUPVAL                         R1 2
       10 MOVE                             R2 R0
       11 DUPTABLE                         R3 K6 [{["resizeAncestors"] = True, ["forceResize"] = True}]
       12 CALL                             R1 2 0
       13 GETIMPORT                        R1 K9 [os.clock]
       15 CALL                             R1 0 1
       16 GETUPVAL                         R2 3
       17 GETTABLEKS                       R2 R2 K10 ["AvatarChatScreen"]
       19 GETTABLEKS                       R2 R2 K11 ["isCancelGenerationDialogOpen"]
       21 CALL                             R2 0 1
       22 JUMPIFNOT                        R2 ; [+18]
       23 GETIMPORT                        R3 K9 [os.clock]
       25 CALL                             R3 0 1
       26 SUB                              R2 R3 R1
       27 LOADN                            R3 1
       28 JUMPIFNOTLE                      R3 R2 ; [+5]
       30 GETIMPORT                        R2 K13 [error]
       32 LOADK                            R3 K14 ["Cancel generation dialog didn't close within timeout"]
       33 CALL                             R2 1 0
       34 GETUPVAL                         R2 4
       35 GETTABLEKS                       R2 R2 K15 ["act"]
       37 GETIMPORT                        R3 K18 [task.wait]
       39 CALL                             R2 1 0
       40 JUMPBACK                         ; [-25]
       41 RETURN                           R0 0

PROTO_144:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-preview-image"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_145:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["queryByTestId"]
        7 LOADK                            R2 K2 ["avatar-chat-image-dialog--container"]
        8 CALL                             R1 1 1
        9 JUMPIFNOTEQKNIL                  R1 ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 RETURN                           R0 1

PROTO_146:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["within"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R0 R0 K1 ["getByTestId"]
        7 LOADK                            R1 K2 ["avatar-chat-image-dialog--actions-container"]
        8 CALL                             R0 1 1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["within"]
       12 MOVE                             R2 R0
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K3 ["queryByTestId"]
       16 LOADK                            R3 K4 ["avatar-chat-image-dialog--actions-container--button-1"]
       17 CALL                             R2 1 1
       18 JUMPIF                           R2 ; [+4]
       19 GETTABLEKS                       R2 R1 K1 ["getByTestId"]
       21 LOADK                            R3 K5 ["--foundation-button"]
       22 CALL                             R2 1 1
       23 GETUPVAL                         R3 2
       24 MOVE                             R4 R2
       25 DUPTABLE                         R5 K9 [{["resizeAncestors"] = True, ["forceResize"] = True}]
       26 CALL                             R3 2 0
       27 GETIMPORT                        R3 K12 [os.clock]
       29 CALL                             R3 0 1
       30 GETUPVAL                         R4 3
       31 GETTABLEKS                       R4 R4 K13 ["AvatarChatScreen"]
       33 GETTABLEKS                       R4 R4 K14 ["isImageDialogOpen"]
       35 CALL                             R4 0 1
       36 JUMPIFNOT                        R4 ; [+18]
       37 GETIMPORT                        R5 K12 [os.clock]
       39 CALL                             R5 0 1
       40 SUB                              R4 R5 R3
       41 LOADN                            R5 1
       42 JUMPIFNOTLE                      R5 R4 ; [+5]
       44 GETIMPORT                        R4 K16 [error]
       46 LOADK                            R5 K17 ["Image dialog didn't close within timeout"]
       47 CALL                             R4 1 0
       48 GETUPVAL                         R4 4
       49 GETTABLEKS                       R4 R4 K18 ["act"]
       51 GETIMPORT                        R5 K21 [task.wait]
       53 CALL                             R4 1 0
       54 JUMPBACK                         ; [-25]
       55 RETURN                           R0 0

PROTO_147:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-turn-failed"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_148:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-regenerate"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_149:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-turn-cancelled"]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R0 0 +1
       14 LOADB                            R0 1
       15 RETURN                           R0 1

PROTO_150:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["queryAllByTestId"]
        9 LOADK                            R2 K3 ["avatar-chat-turn"]
       10 CALL                             R1 1 1
       11 LENGTH                           R0 R1
       12 RETURN                           R0 1

PROTO_151:
        0 GETTABLEKS                       R3 R0 K0 ["LayoutOrder"]
        2 GETTABLEKS                       R4 R1 K0 ["LayoutOrder"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_152:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["click"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_153:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["click"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_154:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["within"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["ui"]
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R2 R2 K2 ["getAllByTestId"]
        9 LOADK                            R3 K3 ["avatar-chat-turn"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K6 [table.sort]
       13 MOVE                             R4 R2
       14 DUPCLOSURE                       R5 K7 [PROTO_151]
       15 CALL                             R3 2 0
       16 GETTABLE                         R3 R2 R0
       17 JUMPIFNOTEQKNIL                  R3 ; [+2]
       19 LOADB                            R5 0 +1
       20 LOADB                            R5 1
       21 LOADK                            R6 K8 ["No chat turn at index %*"]
       22 MOVE                             R8 R0
       23 NAMECALL                         R6 R6 K9 ["format"]
       25 CALL                             R6 2 1
       26 FASTCALL2                        ASSERT R5 R6 ; [+3]
       28 GETIMPORT                        R4 K11 [assert]
       30 CALL                             R4 2 0
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K0 ["within"]
       34 MOVE                             R5 R3
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R4 R4 K12 ["queryByTestId"]
       38 MOVE                             R5 R1
       39 CALL                             R4 1 1
       40 JUMPIFNOTEQKNIL                  R4 ; [+17]
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K0 ["within"]
       45 MOVE                             R5 R3
       46 CALL                             R4 1 1
       47 GETTABLEKS                       R4 R4 K13 ["getByTestId"]
       49 LOADK                            R5 K14 ["avatar-chat-turn-header"]
       50 CALL                             R4 1 1
       51 GETUPVAL                         R5 2
       52 GETTABLEKS                       R5 R5 K15 ["act"]
       54 NEWCLOSURE                       R6 P1
       55 CAPTURE                          UPVAL U0
       56 CAPTURE                          VAL R4
       57 CALL                             R5 1 0
       58 GETUPVAL                         R4 0
       59 GETTABLEKS                       R4 R4 K0 ["within"]
       61 MOVE                             R5 R3
       62 CALL                             R4 1 1
       63 GETTABLEKS                       R4 R4 K13 ["getByTestId"]
       65 MOVE                             R5 R1
       66 CALL                             R4 1 1
       67 GETUPVAL                         R5 2
       68 GETTABLEKS                       R5 R5 K15 ["act"]
       70 NEWCLOSURE                       R6 P2
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          VAL R4
       73 CALL                             R5 1 0
       74 RETURN                           R0 0

PROTO_155:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["avatar-chat-regenerate"]
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_156:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fireEvent"]
        3 GETTABLEKS                       R0 R0 K1 ["change"]
        5 GETUPVAL                         R1 1
        6 DUPTABLE                         R2 K3 [{"target"}]
        7 DUPTABLE                         R3 K5 [{"Text"}]
        8 GETUPVAL                         R4 2
        9 SETTABLEKS                       R4 R3 K4 ["Text"]
       11 SETTABLEKS                       R3 R2 K2 ["target"]
       13 CALL                             R0 2 0
       14 RETURN                           R0 0

PROTO_157:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["within"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ui"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["getByPlaceholderText"]
        9 LOADK                            R2 K3 ["Studio.Test.AvatarChatScreen.InputPlaceholder:[]"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K4 ["act"]
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          VAL R0
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_158:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-send"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_159:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["AvatarChatScreen"]
        3 GETTABLEKS                       R1 R1 K1 ["typePrompt"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["AvatarChatScreen"]
       10 GETTABLEKS                       R1 R1 K2 ["clickSend"]
       12 CALL                             R1 0 0
       13 RETURN                           R0 0

PROTO_160:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-confirm"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_161:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-regenerate"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_162:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_163:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickByTestId"]
        3 LOADK                            R1 K1 ["avatar-chat-back"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_164:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["instanceByPath"]
        3 LOADK                            R2 K1 ["Children.StopButton"]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_165:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Children.StopButton"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_166:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Toolbar"]
        4 LOADK                            R2 K2 ["AvatarPreviewerEditingToolbar"]
        5 CALL                             R0 2 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        9 LOADK                            R1 K3 ["Toolbar.ToolbarBase.1"]
       10 LOADK                            R2 K2 ["AvatarPreviewerEditingToolbar"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_167:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["AvatarPreviewerBodyPointsToolToolbar"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_168:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        3 LOADK                            R1 K1 ["Toolbar"]
        4 LOADK                            R2 K2 ["AvatarPreviewerEditingToolbar"]
        5 CALL                             R0 2 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["clickPath"]
        9 LOADK                            R1 K3 ["Toolbar.ToolbarBase.2"]
       10 LOADK                            R2 K2 ["AvatarPreviewerEditingToolbar"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_169:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["AvatarPreviewerCageEditingToolToolbar"]
        2 NAMECALL                         R1 R1 K1 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_170:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AvatarPreviewerCageEditingToolToolbar"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 GETTABLEKS                       R1 R0 K2 ["Toolbar"]
        7 GETTABLEKS                       R1 R1 K3 ["ToolbarBase"]
        9 NAMECALL                         R2 R1 K4 ["GetChildren"]
       11 CALL                             R2 1 3
       12 FORGPREP                         R2
       13 LOADK                            R9 K5 ["Slider"]
       14 NAMECALL                         R7 R6 K1 ["FindFirstChild"]
       16 CALL                             R7 2 1
       17 JUMPIFEQKNIL                     R7 ; [+20]
       19 GETTABLEKS                       R7 R6 K6 ["Icon"]
       21 GETTABLEKS                       R7 R7 K6 ["Icon"]
       23 JUMPIFEQKNIL                     R7 ; [+14]
       25 GETIMPORT                        R8 K9 [string.find]
       27 GETTABLEKS                       R9 R7 K10 ["Image"]
       29 LOADK                            R10 K11 ["radius"]
       30 CALL                             R8 2 1
       31 JUMPIFEQKNIL                     R8 ; [+6]
       33 LOADK                            R10 K12 ["Value"]
       34 NAMECALL                         R8 R6 K1 ["FindFirstChild"]
       36 CALL                             R8 2 -1
       37 RETURN                           R8 -1
       38 FORGLOOP                         R2 2 ; [-26]
       40 LOADNIL                          R2
       41 RETURN                           R2 1

PROTO_171:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AvatarPreviewerCageEditingToolToolbar"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 GETTABLEKS                       R1 R0 K2 ["Toolbar"]
        7 GETTABLEKS                       R1 R1 K3 ["ToolbarBase"]
        9 NAMECALL                         R2 R1 K4 ["GetChildren"]
       11 CALL                             R2 1 3
       12 FORGPREP                         R2
       13 LOADK                            R9 K5 ["Slider"]
       14 NAMECALL                         R7 R6 K1 ["FindFirstChild"]
       16 CALL                             R7 2 1
       17 JUMPIFEQKNIL                     R7 ; [+20]
       19 GETTABLEKS                       R7 R6 K6 ["Icon"]
       21 GETTABLEKS                       R7 R7 K6 ["Icon"]
       23 JUMPIFEQKNIL                     R7 ; [+14]
       25 GETIMPORT                        R8 K9 [string.find]
       27 GETTABLEKS                       R9 R7 K10 ["Image"]
       29 LOADK                            R10 K11 ["falloff"]
       30 CALL                             R8 2 1
       31 JUMPIFEQKNIL                     R8 ; [+6]
       33 LOADK                            R10 K12 ["Value"]
       34 NAMECALL                         R8 R6 K1 ["FindFirstChild"]
       36 CALL                             R8 2 -1
       37 RETURN                           R8 -1
       38 FORGLOOP                         R2 2 ; [-26]
       40 LOADNIL                          R2
       41 RETURN                           R2 1

PROTO_172:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K3 [Enum.KeyCode.LeftShift]
        3 NAMECALL                         R0 R0 K4 ["IsKeyDown"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+17]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K5 ["Keyboard"]
       10 GETTABLEKS                       R0 R0 K6 ["releaseKey"]
       12 GETIMPORT                        R1 K3 [Enum.KeyCode.LeftShift]
       14 CALL                             R0 1 0
       15 GETUPVAL                         R0 1
       16 GETTABLEKS                       R0 R0 K5 ["Keyboard"]
       18 GETTABLEKS                       R0 R0 K6 ["releaseKey"]
       20 GETIMPORT                        R1 K8 [Enum.KeyCode.B]
       22 CALL                             R0 1 0
       23 JUMP                             ; [+16]
       24 GETUPVAL                         R0 1
       25 GETTABLEKS                       R0 R0 K5 ["Keyboard"]
       27 GETTABLEKS                       R0 R0 K9 ["pressKey"]
       29 GETIMPORT                        R1 K3 [Enum.KeyCode.LeftShift]
       31 CALL                             R0 1 0
       32 GETUPVAL                         R0 1
       33 GETTABLEKS                       R0 R0 K5 ["Keyboard"]
       35 GETTABLEKS                       R0 R0 K9 ["pressKey"]
       37 GETIMPORT                        R1 K8 [Enum.KeyCode.B]
       39 CALL                             R0 1 0
       40 GETUPVAL                         R0 1
       41 GETTABLEKS                       R0 R0 K10 ["waitForInputEventsProcessed"]
       43 CALL                             R0 0 0
       44 RETURN                           R0 0

PROTO_173:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_172]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_174:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K3 [Enum.KeyCode.B]
        3 NAMECALL                         R0 R0 K4 ["IsKeyDown"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+9]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K5 ["Keyboard"]
       10 GETTABLEKS                       R0 R0 K6 ["releaseKey"]
       12 GETIMPORT                        R1 K3 [Enum.KeyCode.B]
       14 CALL                             R0 1 0
       15 JUMP                             ; [+8]
       16 GETUPVAL                         R0 1
       17 GETTABLEKS                       R0 R0 K5 ["Keyboard"]
       19 GETTABLEKS                       R0 R0 K7 ["pressKey"]
       21 GETIMPORT                        R1 K3 [Enum.KeyCode.B]
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 1
       25 GETTABLEKS                       R0 R0 K8 ["waitForInputEventsProcessed"]
       27 CALL                             R0 0 0
       28 RETURN                           R0 0

PROTO_175:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_174]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_176:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LOADN                            R3 0
        3 LOADNIL                          R4
        4 NAMECALL                         R0 R0 K0 ["SendMouseMoveDeltaEvent"]
        6 CALL                             R0 4 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["waitForInputEventsProcessed"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_177:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        4 LOADK                            R4 K0 ["FFlagVirtualInputManagerMouseMoveDeltaEvent is not enabled"]
        5 GETIMPORT                        R2 K2 [assert]
        7 CALL                             R2 2 0
        8 LOADNIL                          R2
        9 JUMPIFNOTEQKS                    R0 K3 ["radius"] ; [+7]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K4 ["CageEditingTool"]
       14 GETTABLEKS                       R2 R3 K5 ["ToggleB"]
       16 JUMP                             ; [+9]
       17 JUMPIFNOTEQKS                    R0 K6 ["falloff"] ; [+7]
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K4 ["CageEditingTool"]
       22 GETTABLEKS                       R2 R3 K7 ["ToggleShiftB"]
       24 JUMP                             ; [+1]
       25 RETURN                           R0 0
       26 MOVE                             R3 R2
       27 CALL                             R3 0 0
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K8 ["act"]
       31 NEWCLOSURE                       R4 P0
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U4
       35 CALL                             R3 1 0
       36 MOVE                             R3 R2
       37 CALL                             R3 0 0
       38 RETURN                           R0 0

PROTO_178:
        0 LOADN                            R2 1
        1 GETUPVAL                         R0 0
        2 LOADN                            R1 1
        3 FORNPREP                         R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["Mouse"]
        7 GETTABLEKS                       R3 R3 K1 ["SendMouseWheelEvent"]
        9 LOADN                            R4 350
       10 LOADN                            R5 150
       11 GETUPVAL                         R6 2
       12 CALL                             R3 3 0
       13 FORNLOOP                         R0
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K2 ["waitForInputEventsProcessed"]
       17 CALL                             R0 0 0
       18 RETURN                           R0 0

PROTO_179:
        0 LOADNIL                          R2
        1 JUMPIFNOTEQKS                    R0 K0 ["radius"] ; [+7]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["CageEditingTool"]
        6 GETTABLEKS                       R2 R3 K2 ["ToggleB"]
        8 JUMP                             ; [+9]
        9 JUMPIFNOTEQKS                    R0 K3 ["falloff"] ; [+7]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K1 ["CageEditingTool"]
       14 GETTABLEKS                       R2 R3 K4 ["ToggleShiftB"]
       16 JUMP                             ; [+1]
       17 RETURN                           R0 0
       18 MOVE                             R3 R2
       19 CALL                             R3 0 0
       20 LOADN                            R4 0
       21 JUMPIFLT                         R4 R1 ; [+2]
       23 LOADB                            R3 0 +1
       24 LOADB                            R3 1
       25 FASTCALL1                        MATH_ABS R1 ; [+3]
       26 MOVE                             R5 R1
       27 GETIMPORT                        R4 K7 [math.abs]
       29 CALL                             R4 1 1
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K8 ["act"]
       33 NEWCLOSURE                       R6 P0
       34 CAPTURE                          VAL R4
       35 CAPTURE                          UPVAL U2
       36 CAPTURE                          VAL R3
       37 CALL                             R5 1 0
       38 MOVE                             R5 R2
       39 CALL                             R5 0 0
       40 RETURN                           R0 0

PROTO_180:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Folder"]
        3 CALL                             R1 1 1
        4 LOADK                            R2 K4 ["AvatarPreviewer_%*"]
        5 GETUPVAL                         R4 0
        6 NAMECALL                         R4 R4 K5 ["GenerateGUID"]
        8 CALL                             R4 1 1
        9 NAMECALL                         R2 R2 K6 ["format"]
       11 CALL                             R2 2 1
       12 GETIMPORT                        R3 K2 [Instance.new]
       14 LOADK                            R4 K7 ["ScreenGui"]
       15 CALL                             R3 1 1
       16 SETTABLEKS                       R2 R3 K8 ["Name"]
       18 GETUPVAL                         R4 1
       19 SETTABLEKS                       R4 R3 K9 ["Parent"]
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K10 ["createBlockingRoot"]
       24 MOVE                             R5 R3
       25 CALL                             R4 1 1
       26 GETUPVAL                         R5 3
       27 CALL                             R5 0 2
       28 GETIMPORT                        R7 K2 [Instance.new]
       30 LOADK                            R8 K7 ["ScreenGui"]
       31 CALL                             R7 1 1
       32 LOADK                            R8 K11 ["FocusContainer_%*"]
       33 MOVE                             R10 R2
       34 NAMECALL                         R8 R8 K6 ["format"]
       36 CALL                             R8 2 1
       37 SETTABLEKS                       R8 R7 K8 ["Name"]
       39 GETUPVAL                         R8 1
       40 SETTABLEKS                       R8 R7 K9 ["Parent"]
       42 GETTABLEKS                       R9 R5 K12 ["context"]
       44 GETUPVAL                         R10 4
       45 GETTABLEKS                       R10 R10 K13 ["Focus"]
       47 GETTABLEKS                       R10 R10 K1 ["new"]
       49 MOVE                             R11 R7
       50 CALL                             R10 1 -1
       51 FASTCALL                         TABLE_INSERT ; [+2]
       52 GETIMPORT                        R8 K16 [table.insert]
       54 CALL                             R8 -1 0
       55 DUPCLOSURE                       R8 K17 [PROTO_16]
       56 GETTABLEKS                       R9 R5 K18 ["plugin"]
       58 SETTABLEKS                       R8 R9 K19 ["GetSelectedRibbonTool"]
       60 DUPTABLE                         R8 K21 [{"isRunning"}]
       61 NEWCLOSURE                       R9 P1
       62 CAPTURE                          VAL R0
       63 SETTABLEKS                       R9 R8 K20 ["isRunning"]
       65 JUMPIFEQKNIL                     R0 ; [+17]
       67 GETTABLEKS                       R9 R0 K22 ["devFrameworkContexts"]
       69 JUMPIFEQKNIL                     R9 ; [+13]
       71 GETUPVAL                         R9 5
       72 GETTABLEKS                       R9 R9 K23 ["List"]
       74 GETTABLEKS                       R9 R9 K24 ["join"]
       76 GETTABLEKS                       R10 R5 K12 ["context"]
       78 GETTABLEKS                       R11 R0 K22 ["devFrameworkContexts"]
       80 CALL                             R9 2 1
       81 SETTABLEKS                       R9 R5 K12 ["context"]
       83 GETUPVAL                         R9 2
       84 GETTABLEKS                       R9 R9 K25 ["act"]
       86 NEWCLOSURE                       R10 P2
       87 CAPTURE                          UPVAL U6
       88 CAPTURE                          UPVAL U7
       89 CAPTURE                          UPVAL U5
       90 CAPTURE                          UPVAL U8
       91 CAPTURE                          UPVAL U9
       92 CAPTURE                          UPVAL U10
       93 CAPTURE                          UPVAL U11
       94 CAPTURE                          UPVAL U12
       95 CAPTURE                          VAL R3
       96 CAPTURE                          UPVAL U13
       97 CAPTURE                          VAL R1
       98 CAPTURE                          UPVAL U14
       99 CAPTURE                          UPVAL U15
      100 CAPTURE                          VAL R6
      101 CAPTURE                          UPVAL U16
      102 CAPTURE                          VAL R8
      103 CAPTURE                          UPVAL U17
      104 CAPTURE                          UPVAL U18
      105 CAPTURE                          VAL R0
      106 CAPTURE                          UPVAL U19
      107 CAPTURE                          VAL R4
      108 CAPTURE                          UPVAL U20
      109 CAPTURE                          VAL R5
      110 CALL                             R9 1 0
      111 NAMECALL                         R12 R3 K26 ["GetChildren"]
      113 CALL                             R12 1 1
      114 LENGTH                           R11 R12
      115 LOADN                            R12 0
      116 JUMPIFLT                         R12 R11 ; [+2]
      118 LOADB                            R10 0 +1
      119 LOADB                            R10 1
      120 FASTCALL2K                       ASSERT R10 K27 ; [+4]
      122 LOADK                            R11 K27 ["Container is empty after mount"]
      123 GETIMPORT                        R9 K29 [assert]
      125 CALL                             R9 2 0
      126 NEWTABLE                         R9 64 0
      128 GETUPVAL                         R11 1
      129 MOVE                             R13 R2
      130 NAMECALL                         R11 R11 K30 ["FindFirstChild"]
      132 CALL                             R11 2 1
      133 FASTCALL2K                       ASSERT R11 K31 ; [+4]
      135 LOADK                            R12 K31 ["Couldn't find previewer screen"]
      136 GETIMPORT                        R10 K29 [assert]
      138 CALL                             R10 2 1
      139 SETTABLEKS                       R10 R9 K32 ["ui"]
      141 SETTABLEKS                       R7 R9 K33 ["focusContainer"]
      143 GETTABLEKS                       R10 R5 K34 ["placesService"]
      145 SETTABLEKS                       R10 R9 K34 ["placesService"]
      147 LOADB                            R10 0
      148 NEWCLOSURE                       R11 P3
      149 CAPTURE                          REF R10
      150 CAPTURE                          UPVAL U2
      151 CAPTURE                          VAL R4
      152 CAPTURE                          VAL R3
      153 CAPTURE                          VAL R7
      154 SETTABLEKS                       R11 R9 K35 ["destroy"]
      156 NEWCLOSURE                       R11 P4
      157 CAPTURE                          UPVAL U2
      158 CAPTURE                          VAL R5
      159 SETTABLEKS                       R11 R9 K36 ["select"]
      161 NEWCLOSURE                       R11 P5
      162 CAPTURE                          VAL R5
      163 SETTABLEKS                       R11 R9 K37 ["getSelection"]
      165 NEWCLOSURE                       R11 P6
      166 CAPTURE                          VAL R5
      167 SETTABLEKS                       R11 R9 K38 ["getLastAnalyticsEvent"]
      169 NEWCLOSURE                       R11 P7
      170 CAPTURE                          VAL R5
      171 SETTABLEKS                       R11 R9 K39 ["getLastAnalyticsEventNamed"]
      173 NEWCLOSURE                       R11 P8
      174 CAPTURE                          VAL R5
      175 SETTABLEKS                       R11 R9 K40 ["subWindows"]
      177 NEWCLOSURE                       R11 P9
      178 CAPTURE                          VAL R5
      179 SETTABLEKS                       R11 R9 K41 ["getSubWindow"]
      181 DUPCLOSURE                       R11 K42 [PROTO_28]
      182 CAPTURE                          UPVAL U21
      183 SETTABLEKS                       R11 R9 K43 ["getStyledDialogButton"]
      185 NEWCLOSURE                       R11 P11
      186 CAPTURE                          UPVAL U2
      187 CAPTURE                          UPVAL U22
      188 CAPTURE                          VAL R9
      189 SETTABLEKS                       R11 R9 K44 ["clickStyledDialogButton"]
      191 DUPCLOSURE                       R11 K45 [PROTO_31]
      192 CAPTURE                          UPVAL U21
      193 SETTABLEKS                       R11 R9 K46 ["getStyledDialogContent"]
      195 DUPCLOSURE                       R11 K47 [PROTO_32]
      196 CAPTURE                          UPVAL U23
      197 CAPTURE                          UPVAL U24
      198 SETTABLEKS                       R11 R9 K48 ["clickButtonInDialog"]
      200 DUPCLOSURE                       R11 K49 [PROTO_33]
      201 CAPTURE                          UPVAL U23
      202 CAPTURE                          UPVAL U24
      203 SETTABLEKS                       R11 R9 K50 ["clickCheckboxInDialog"]
      205 NEWCLOSURE                       R11 P15
      206 CAPTURE                          VAL R1
      207 SETTABLEKS                       R11 R9 K51 ["getMockUGCAvatarService"]
      209 NEWCLOSURE                       R11 P16
      210 CAPTURE                          VAL R9
      211 CAPTURE                          UPVAL U25
      212 CAPTURE                          VAL R2
      213 SETTABLEKS                       R11 R9 K52 ["selectFreshLizard"]
      215 NEWCLOSURE                       R11 P17
      216 CAPTURE                          UPVAL U1
      217 CAPTURE                          VAL R2
      218 CAPTURE                          UPVAL U21
      219 NEWCLOSURE                       R12 P18
      220 CAPTURE                          UPVAL U1
      221 CAPTURE                          VAL R2
      222 CAPTURE                          UPVAL U21
      223 SETTABLEKS                       R12 R9 K53 ["debugPath"]
      225 NEWCLOSURE                       R12 P19
      226 CAPTURE                          VAL R11
      227 CAPTURE                          UPVAL U2
      228 CAPTURE                          UPVAL U25
      229 SETTABLEKS                       R12 R9 K54 ["expectInstanceByPath"]
      231 NEWCLOSURE                       R12 P20
      232 CAPTURE                          VAL R11
      233 SETTABLEKS                       R12 R9 K55 ["instanceByPath"]
      235 NEWCLOSURE                       R12 P21
      236 CAPTURE                          VAL R9
      237 CAPTURE                          UPVAL U2
      238 CAPTURE                          UPVAL U22
      239 SETTABLEKS                       R12 R9 K56 ["clickPath"]
      241 NEWCLOSURE                       R12 P22
      242 CAPTURE                          UPVAL U23
      243 CAPTURE                          VAL R9
      244 CAPTURE                          UPVAL U2
      245 SETTABLEKS                       R12 R9 K57 ["clickByTestId"]
      247 NEWCLOSURE                       R12 P23
      248 CAPTURE                          VAL R9
      249 SETTABLEKS                       R12 R9 K58 ["getByImage"]
      251 NEWCLOSURE                       R12 P24
      252 CAPTURE                          UPVAL U2
      253 CAPTURE                          UPVAL U21
      254 CAPTURE                          VAL R3
      255 SETTABLEKS                       R12 R9 K59 ["resize"]
      257 NEWCLOSURE                       R12 P25
      258 CAPTURE                          VAL R9
      259 SETTABLEKS                       R12 R9 K60 ["resizeToDefault"]
      261 NEWCLOSURE                       R12 P26
      262 CAPTURE                          VAL R7
      263 NEWCLOSURE                       R13 P27
      264 CAPTURE                          UPVAL U2
      265 CAPTURE                          UPVAL U23
      266 CAPTURE                          VAL R7
      267 CAPTURE                          VAL R12
      268 SETTABLEKS                       R13 R9 K61 ["selectDropdownOption"]
      270 NEWTABLE                         R13 0 0
      272 SETTABLEKS                       R13 R9 K62 ["AvatarScreen"]
      274 GETTABLEKS                       R13 R9 K62 ["AvatarScreen"]
      276 LOADK                            R14 K63 ["AvatarScreen.Contents.Tabs.AssetPalettes.ScrollingFrame.Scroller.Tabs"]
      277 SETTABLEKS                       R14 R13 K64 ["XPATH_ASSET_PALETTES"]
      279 NEWCLOSURE                       R13 P28
      280 CAPTURE                          VAL R9
      281 CAPTURE                          UPVAL U25
      282 NEWCLOSURE                       R14 P29
      283 CAPTURE                          VAL R9
      284 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      286 SETTABLEKS                       R14 R15 K65 ["isActive"]
      288 NEWCLOSURE                       R14 P30
      289 CAPTURE                          VAL R9
      290 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      292 SETTABLEKS                       R14 R15 K66 ["isPalettesPickTabMenuActive"]
      294 NEWCLOSURE                       R14 P31
      295 CAPTURE                          VAL R9
      296 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      298 SETTABLEKS                       R14 R15 K67 ["isCategoryPickTabMenuActive"]
      300 NEWCLOSURE                       R14 P32
      301 CAPTURE                          VAL R7
      302 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      304 SETTABLEKS                       R14 R15 K68 ["isAvatarSettingsActive"]
      306 NEWCLOSURE                       R14 P33
      307 CAPTURE                          VAL R9
      308 CAPTURE                          UPVAL U2
      309 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      311 SETTABLEKS                       R14 R15 K69 ["waitUntilActive"]
      313 NEWCLOSURE                       R14 P34
      314 CAPTURE                          VAL R13
      315 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      317 SETTABLEKS                       R14 R15 K70 ["clickCategory"]
      319 NEWCLOSURE                       R14 P35
      320 CAPTURE                          VAL R13
      321 CAPTURE                          VAL R9
      322 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      324 SETTABLEKS                       R14 R15 K71 ["clickPalette"]
      326 NEWCLOSURE                       R14 P36
      327 CAPTURE                          VAL R9
      328 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      330 SETTABLEKS                       R14 R15 K72 ["clickBuiltin"]
      332 NEWCLOSURE                       R14 P37
      333 CAPTURE                          VAL R9
      334 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      336 SETTABLEKS                       R14 R15 K73 ["clickInstance"]
      338 NEWCLOSURE                       R14 P38
      339 CAPTURE                          VAL R9
      340 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      342 SETTABLEKS                       R14 R15 K74 ["catalogItemCounts"]
      344 NEWCLOSURE                       R14 P39
      345 CAPTURE                          VAL R9
      346 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      348 SETTABLEKS                       R14 R15 K75 ["selectedPaletteText"]
      350 NEWCLOSURE                       R14 P40
      351 CAPTURE                          VAL R9
      352 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      354 SETTABLEKS                       R14 R15 K76 ["selectedPaletteKey"]
      356 NEWCLOSURE                       R14 P41
      357 CAPTURE                          VAL R9
      358 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      360 SETTABLEKS                       R14 R15 K77 ["getDummy"]
      362 NEWCLOSURE                       R14 P42
      363 CAPTURE                          VAL R9
      364 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      366 SETTABLEKS                       R14 R15 K78 ["getCameraCFrame"]
      368 NEWCLOSURE                       R14 P43
      369 CAPTURE                          UPVAL U26
      370 CAPTURE                          VAL R9
      371 CAPTURE                          UPVAL U24
      372 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      374 SETTABLEKS                       R14 R15 K79 ["clickAddItem"]
      376 NEWCLOSURE                       R14 P44
      377 CAPTURE                          VAL R9
      378 CAPTURE                          UPVAL U23
      379 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      381 SETTABLEKS                       R14 R15 K80 ["getSidebarItems"]
      383 NEWCLOSURE                       R14 P45
      384 CAPTURE                          VAL R9
      385 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      387 SETTABLEKS                       R14 R15 K81 ["clickSubmitButton"]
      389 NEWCLOSURE                       R14 P46
      390 CAPTURE                          VAL R9
      391 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      393 SETTABLEKS                       R14 R15 K82 ["clickCheckBodyMode"]
      395 NEWCLOSURE                       R14 P47
      396 CAPTURE                          VAL R9
      397 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      399 SETTABLEKS                       R14 R15 K83 ["clickCheckFaceMode"]
      401 NEWCLOSURE                       R14 P48
      402 CAPTURE                          VAL R9
      403 GETTABLEKS                       R15 R9 K62 ["AvatarScreen"]
      405 SETTABLEKS                       R14 R15 K84 ["clickAvatarSettings"]
      407 NEWCLOSURE                       R14 P49
      408 CAPTURE                          UPVAL U23
      409 CAPTURE                          VAL R7
      410 NEWCLOSURE                       R15 P50
      411 CAPTURE                          UPVAL U23
      412 CAPTURE                          VAL R7
      413 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      415 SETTABLEKS                       R15 R16 K85 ["isRunValidationShown"]
      417 NEWCLOSURE                       R15 P51
      418 CAPTURE                          UPVAL U23
      419 CAPTURE                          VAL R7
      420 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      422 SETTABLEKS                       R15 R16 K86 ["isRerunValidationShown"]
      424 NEWCLOSURE                       R15 P52
      425 CAPTURE                          UPVAL U23
      426 CAPTURE                          VAL R7
      427 CAPTURE                          VAL R12
      428 CAPTURE                          UPVAL U2
      429 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      431 SETTABLEKS                       R15 R16 K87 ["clickRunValidation"]
      433 NEWCLOSURE                       R15 P53
      434 CAPTURE                          VAL R9
      435 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      437 SETTABLEKS                       R15 R16 K88 ["clickBack"]
      439 NEWCLOSURE                       R15 P54
      440 CAPTURE                          VAL R9
      441 CAPTURE                          UPVAL U2
      442 CAPTURE                          UPVAL U22
      443 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      445 SETTABLEKS                       R15 R16 K89 ["submitSurvey"]
      447 NEWCLOSURE                       R15 P55
      448 CAPTURE                          VAL R9
      449 CAPTURE                          UPVAL U2
      450 CAPTURE                          UPVAL U22
      451 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      453 SETTABLEKS                       R15 R16 K90 ["clickHideShowButton"]
      455 NEWCLOSURE                       R15 P56
      456 CAPTURE                          VAL R9
      457 CAPTURE                          UPVAL U23
      458 CAPTURE                          UPVAL U2
      459 CAPTURE                          UPVAL U22
      460 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      462 SETTABLEKS                       R15 R16 K91 ["getSkinToneButtons"]
      464 NEWCLOSURE                       R15 P57
      465 CAPTURE                          VAL R9
      466 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      468 SETTABLEKS                       R15 R16 K92 ["createAndEquipMakeupItem"]
      470 NEWCLOSURE                       R15 P58
      471 CAPTURE                          VAL R9
      472 CAPTURE                          UPVAL U2
      473 CAPTURE                          UPVAL U22
      474 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      476 SETTABLEKS                       R15 R16 K93 ["hoverFirstCatalogItemOfSourceType"]
      478 DUPCLOSURE                       R15 K94 [PROTO_94]
      479 CAPTURE                          UPVAL U2
      480 CAPTURE                          UPVAL U22
      481 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      483 SETTABLEKS                       R15 R16 K95 ["moveMouseAway"]
      485 NEWCLOSURE                       R15 P60
      486 CAPTURE                          VAL R9
      487 CAPTURE                          UPVAL U27
      488 GETTABLEKS                       R16 R9 K62 ["AvatarScreen"]
      490 SETTABLEKS                       R15 R16 K96 ["countEquippedMakeup"]
      492 NEWTABLE                         R15 0 0
      494 SETTABLEKS                       R15 R9 K97 ["AutoSetupScreen"]
      496 NEWCLOSURE                       R15 P61
      497 CAPTURE                          VAL R9
      498 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      500 SETTABLEKS                       R15 R16 K98 ["getAlertDescription"]
      502 NEWCLOSURE                       R15 P62
      503 CAPTURE                          VAL R9
      504 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      506 SETTABLEKS                       R15 R16 K99 ["getAlertTitle"]
      508 NEWCLOSURE                       R15 P63
      509 CAPTURE                          VAL R9
      510 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      512 SETTABLEKS                       R15 R16 K77 ["getDummy"]
      514 NEWCLOSURE                       R15 P64
      515 CAPTURE                          VAL R9
      516 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      518 SETTABLEKS                       R15 R16 K100 ["startAutoSetup"]
      520 NEWCLOSURE                       R15 P65
      521 CAPTURE                          VAL R9
      522 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      524 SETTABLEKS                       R15 R16 K101 ["cancelAutoSetup"]
      526 NEWCLOSURE                       R15 P66
      527 CAPTURE                          VAL R9
      528 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      530 SETTABLEKS                       R15 R16 K102 ["controlsActive"]
      532 NEWCLOSURE                       R15 P67
      533 CAPTURE                          VAL R9
      534 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      536 SETTABLEKS                       R15 R16 K65 ["isActive"]
      538 NEWCLOSURE                       R15 P68
      539 CAPTURE                          VAL R9
      540 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      542 SETTABLEKS                       R15 R16 K103 ["toggleClothingTable"]
      544 NEWCLOSURE                       R15 P69
      545 CAPTURE                          UPVAL U2
      546 CAPTURE                          VAL R9
      547 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      549 SETTABLEKS                       R15 R16 K104 ["selectClothingType"]
      551 NEWCLOSURE                       R15 P70
      552 CAPTURE                          VAL R9
      553 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      555 SETTABLEKS                       R15 R16 K105 ["clickSettings"]
      557 NEWCLOSURE                       R15 P71
      558 CAPTURE                          VAL R9
      559 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      561 SETTABLEKS                       R15 R16 K88 ["clickBack"]
      563 NEWCLOSURE                       R15 P72
      564 CAPTURE                          VAL R7
      565 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      567 SETTABLEKS                       R15 R16 K106 ["isSettingsActive"]
      569 NEWCLOSURE                       R15 P73
      570 CAPTURE                          VAL R7
      571 CAPTURE                          UPVAL U2
      572 CAPTURE                          UPVAL U22
      573 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      575 SETTABLEKS                       R15 R16 K107 ["dismissSettings"]
      577 NEWCLOSURE                       R15 P74
      578 CAPTURE                          VAL R7
      579 CAPTURE                          UPVAL U2
      580 CAPTURE                          UPVAL U28
      581 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      583 SETTABLEKS                       R15 R16 K108 ["clickSettingsSetupType"]
      585 NEWCLOSURE                       R15 P75
      586 CAPTURE                          VAL R9
      587 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      589 SETTABLEKS                       R15 R16 K109 ["toggleAlignFrontAngle"]
      591 NEWCLOSURE                       R15 P76
      592 CAPTURE                          VAL R9
      593 GETTABLEKS                       R16 R9 K97 ["AutoSetupScreen"]
      595 SETTABLEKS                       R15 R16 K110 ["getModelPreviewCameraCFrame"]
      597 NEWTABLE                         R15 0 0
      599 SETTABLEKS                       R15 R9 K111 ["SelectScreen"]
      601 NEWCLOSURE                       R15 P77
      602 CAPTURE                          VAL R9
      603 GETTABLEKS                       R16 R9 K111 ["SelectScreen"]
      605 SETTABLEKS                       R15 R16 K65 ["isActive"]
      607 NEWCLOSURE                       R15 P78
      608 CAPTURE                          VAL R9
      609 GETTABLEKS                       R16 R9 K111 ["SelectScreen"]
      611 SETTABLEKS                       R15 R16 K112 ["clickAddSelected"]
      613 NEWCLOSURE                       R15 P79
      614 CAPTURE                          UPVAL U23
      615 CAPTURE                          VAL R9
      616 GETTABLEKS                       R16 R9 K111 ["SelectScreen"]
      618 SETTABLEKS                       R15 R16 K113 ["isAvatarCreationEntryActive"]
      620 NEWCLOSURE                       R15 P80
      621 CAPTURE                          VAL R9
      622 GETTABLEKS                       R16 R9 K111 ["SelectScreen"]
      624 SETTABLEKS                       R15 R16 K114 ["clickGenerateAvatar"]
      626 NEWTABLE                         R15 0 0
      628 SETTABLEKS                       R15 R9 K115 ["AvatarChatScreen"]
      630 NEWCLOSURE                       R15 P81
      631 CAPTURE                          UPVAL U23
      632 CAPTURE                          VAL R9
      633 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      635 SETTABLEKS                       R15 R16 K65 ["isActive"]
      637 NEWCLOSURE                       R15 P82
      638 CAPTURE                          UPVAL U23
      639 CAPTURE                          VAL R9
      640 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      642 SETTABLEKS                       R15 R16 K116 ["isEmpty"]
      644 NEWCLOSURE                       R15 P83
      645 CAPTURE                          UPVAL U23
      646 CAPTURE                          VAL R9
      647 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      649 SETTABLEKS                       R15 R16 K117 ["hasGenerationOptions"]
      651 NEWCLOSURE                       R15 P84
      652 CAPTURE                          UPVAL U23
      653 CAPTURE                          VAL R9
      654 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      656 SETTABLEKS                       R15 R16 K118 ["hasKey"]
      658 NEWCLOSURE                       R15 P85
      659 CAPTURE                          UPVAL U23
      660 CAPTURE                          VAL R9
      661 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      663 SETTABLEKS                       R15 R16 K119 ["isPipelineSelected"]
      665 NEWCLOSURE                       R15 P86
      666 CAPTURE                          UPVAL U23
      667 CAPTURE                          VAL R9
      668 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      670 SETTABLEKS                       R15 R16 K120 ["hasEffortSlider"]
      672 NEWCLOSURE                       R15 P87
      673 CAPTURE                          VAL R9
      674 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      676 SETTABLEKS                       R15 R16 K121 ["selectPipeline"]
      678 NEWCLOSURE                       R15 P88
      679 CAPTURE                          VAL R9
      680 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      682 SETTABLEKS                       R15 R16 K122 ["clickSelectedPipeline"]
      684 NEWCLOSURE                       R15 P89
      685 CAPTURE                          UPVAL U23
      686 CAPTURE                          VAL R9
      687 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      689 SETTABLEKS                       R15 R16 K123 ["isDynamicHeadSelected"]
      691 NEWCLOSURE                       R15 P90
      692 CAPTURE                          VAL R9
      693 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      695 SETTABLEKS                       R15 R16 K124 ["toggleDynamicHead"]
      697 NEWCLOSURE                       R15 P91
      698 CAPTURE                          UPVAL U23
      699 CAPTURE                          VAL R9
      700 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      702 SETTABLEKS                       R15 R16 K125 ["isR15PlusSelected"]
      704 NEWCLOSURE                       R15 P92
      705 CAPTURE                          VAL R9
      706 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      708 SETTABLEKS                       R15 R16 K126 ["toggleR15Plus"]
      710 NEWCLOSURE                       R15 P93
      711 CAPTURE                          VAL R9
      712 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      714 SETTABLEKS                       R15 R16 K127 ["clickUnavailablePipeline"]
      716 NEWCLOSURE                       R15 P94
      717 CAPTURE                          VAL R9
      718 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      720 SETTABLEKS                       R15 R16 K128 ["dismissGenerationOptions"]
      722 NEWCLOSURE                       R15 P95
      723 CAPTURE                          UPVAL U23
      724 CAPTURE                          VAL R9
      725 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      727 SETTABLEKS                       R15 R16 K129 ["hasConfirmAction"]
      729 NEWCLOSURE                       R15 P96
      730 CAPTURE                          UPVAL U23
      731 CAPTURE                          VAL R9
      732 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      734 SETTABLEKS                       R15 R16 K130 ["hasFailedState"]
      736 NEWCLOSURE                       R15 P97
      737 CAPTURE                          UPVAL U23
      738 CAPTURE                          VAL R9
      739 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      741 SETTABLEKS                       R15 R16 K131 ["isGenerating3D"]
      743 NEWCLOSURE                       R15 P98
      744 CAPTURE                          UPVAL U23
      745 CAPTURE                          VAL R9
      746 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      748 SETTABLEKS                       R15 R16 K132 ["has3DProgressText"]
      750 NEWCLOSURE                       R15 P99
      751 CAPTURE                          UPVAL U23
      752 CAPTURE                          VAL R9
      753 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      755 SETTABLEKS                       R15 R16 K133 ["has3DProgressKey"]
      757 NEWCLOSURE                       R15 P100
      758 CAPTURE                          VAL R9
      759 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      761 SETTABLEKS                       R15 R16 K134 ["toggleProgressStages"]
      763 NEWCLOSURE                       R15 P101
      764 CAPTURE                          VAL R9
      765 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      767 SETTABLEKS                       R15 R16 K135 ["clickGenerating3DCancel"]
      769 DUPCLOSURE                       R15 K136 [PROTO_140]
      770 CAPTURE                          UPVAL U23
      771 CAPTURE                          UPVAL U1
      772 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      774 SETTABLEKS                       R15 R16 K137 ["isCancelGenerationDialogOpen"]
      776 DUPCLOSURE                       R15 K138 [PROTO_141]
      777 CAPTURE                          UPVAL U23
      778 CAPTURE                          UPVAL U1
      779 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      781 SETTABLEKS                       R15 R16 K139 ["isCancelGenerationQuestionAboveActions"]
      783 NEWCLOSURE                       R15 P104
      784 CAPTURE                          UPVAL U23
      785 CAPTURE                          UPVAL U1
      786 CAPTURE                          UPVAL U24
      787 CAPTURE                          VAL R9
      788 CAPTURE                          UPVAL U2
      789 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      791 SETTABLEKS                       R15 R16 K140 ["confirmCancelGeneration"]
      793 NEWCLOSURE                       R15 P105
      794 CAPTURE                          UPVAL U23
      795 CAPTURE                          UPVAL U1
      796 CAPTURE                          UPVAL U24
      797 CAPTURE                          VAL R9
      798 CAPTURE                          UPVAL U2
      799 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      801 SETTABLEKS                       R15 R16 K141 ["closeCancelGenerationDialog"]
      803 NEWCLOSURE                       R15 P106
      804 CAPTURE                          VAL R9
      805 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      807 SETTABLEKS                       R15 R16 K142 ["clickPreviewImage"]
      809 DUPCLOSURE                       R15 K143 [PROTO_145]
      810 CAPTURE                          UPVAL U23
      811 CAPTURE                          UPVAL U1
      812 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      814 SETTABLEKS                       R15 R16 K144 ["isImageDialogOpen"]
      816 NEWCLOSURE                       R15 P108
      817 CAPTURE                          UPVAL U23
      818 CAPTURE                          UPVAL U1
      819 CAPTURE                          UPVAL U24
      820 CAPTURE                          VAL R9
      821 CAPTURE                          UPVAL U2
      822 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      824 SETTABLEKS                       R15 R16 K145 ["closeImageDialog"]
      826 NEWCLOSURE                       R15 P109
      827 CAPTURE                          UPVAL U23
      828 CAPTURE                          VAL R9
      829 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      831 SETTABLEKS                       R15 R16 K146 ["hasFailedTurn"]
      833 NEWCLOSURE                       R15 P110
      834 CAPTURE                          UPVAL U23
      835 CAPTURE                          VAL R9
      836 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      838 SETTABLEKS                       R15 R16 K147 ["hasRegenerateAction"]
      840 NEWCLOSURE                       R15 P111
      841 CAPTURE                          UPVAL U23
      842 CAPTURE                          VAL R9
      843 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      845 SETTABLEKS                       R15 R16 K148 ["isTurnCancelled"]
      847 NEWCLOSURE                       R15 P112
      848 CAPTURE                          UPVAL U23
      849 CAPTURE                          VAL R9
      850 GETTABLEKS                       R16 R9 K115 ["AvatarChatScreen"]
      852 SETTABLEKS                       R15 R16 K149 ["turnCount"]
      854 NEWCLOSURE                       R15 P113
      855 CAPTURE                          UPVAL U23
      856 CAPTURE                          VAL R9
      857 CAPTURE                          UPVAL U2
      858 NEWCLOSURE                       R16 P114
      859 CAPTURE                          VAL R15
      860 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      862 SETTABLEKS                       R16 R17 K150 ["clickTurnRegenerate"]
      864 NEWCLOSURE                       R16 P115
      865 CAPTURE                          UPVAL U23
      866 CAPTURE                          VAL R9
      867 CAPTURE                          UPVAL U2
      868 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      870 SETTABLEKS                       R16 R17 K151 ["typePrompt"]
      872 NEWCLOSURE                       R16 P116
      873 CAPTURE                          VAL R9
      874 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      876 SETTABLEKS                       R16 R17 K152 ["clickSend"]
      878 NEWCLOSURE                       R16 P117
      879 CAPTURE                          VAL R9
      880 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      882 SETTABLEKS                       R16 R17 K153 ["submitPrompt"]
      884 NEWCLOSURE                       R16 P118
      885 CAPTURE                          VAL R9
      886 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      888 SETTABLEKS                       R16 R17 K154 ["clickConfirm"]
      890 NEWCLOSURE                       R16 P119
      891 CAPTURE                          VAL R9
      892 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      894 SETTABLEKS                       R16 R17 K155 ["clickRegenerate"]
      896 NEWCLOSURE                       R16 P120
      897 CAPTURE                          VAL R9
      898 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      900 SETTABLEKS                       R16 R17 K156 ["clickCancel"]
      902 NEWCLOSURE                       R16 P121
      903 CAPTURE                          VAL R9
      904 GETTABLEKS                       R17 R9 K115 ["AvatarChatScreen"]
      906 SETTABLEKS                       R16 R17 K88 ["clickBack"]
      908 GETUPVAL                         R16 29
      909 MOVE                             R17 R9
      910 CALL                             R16 1 1
      911 SETTABLEKS                       R16 R9 K157 ["DisambiguationMenu"]
      913 NEWTABLE                         R16 0 0
      915 SETTABLEKS                       R16 R9 K158 ["TestingScreen"]
      917 NEWCLOSURE                       R16 P122
      918 CAPTURE                          VAL R9
      919 GETTABLEKS                       R17 R9 K158 ["TestingScreen"]
      921 SETTABLEKS                       R16 R17 K65 ["isActive"]
      923 NEWCLOSURE                       R16 P123
      924 CAPTURE                          VAL R9
      925 GETTABLEKS                       R17 R9 K158 ["TestingScreen"]
      927 SETTABLEKS                       R16 R17 K159 ["clickStop"]
      929 NEWTABLE                         R16 0 0
      931 SETTABLEKS                       R16 R9 K160 ["EditingTools"]
      933 NEWCLOSURE                       R16 P124
      934 CAPTURE                          VAL R9
      935 GETTABLEKS                       R17 R9 K160 ["EditingTools"]
      937 SETTABLEKS                       R16 R17 K161 ["clickBodyPointsToolButton"]
      939 DUPCLOSURE                       R16 K162 [PROTO_167]
      940 CAPTURE                          UPVAL U1
      941 GETTABLEKS                       R17 R9 K160 ["EditingTools"]
      943 SETTABLEKS                       R16 R17 K163 ["bodyPointsToolIsActive"]
      945 NEWCLOSURE                       R16 P126
      946 CAPTURE                          VAL R9
      947 GETTABLEKS                       R17 R9 K160 ["EditingTools"]
      949 SETTABLEKS                       R16 R17 K164 ["clickCageEditingToolButton"]
      951 DUPCLOSURE                       R16 K165 [PROTO_169]
      952 CAPTURE                          UPVAL U1
      953 GETTABLEKS                       R17 R9 K160 ["EditingTools"]
      955 SETTABLEKS                       R16 R17 K166 ["cageEditingToolIsActive"]
      957 NEWTABLE                         R16 0 0
      959 SETTABLEKS                       R16 R9 K167 ["CageEditingTool"]
      961 DUPCLOSURE                       R16 K168 [PROTO_170]
      962 CAPTURE                          UPVAL U1
      963 GETTABLEKS                       R17 R9 K167 ["CageEditingTool"]
      965 SETTABLEKS                       R16 R17 K169 ["getBrushRadiusSliderValue"]
      967 DUPCLOSURE                       R16 K170 [PROTO_171]
      968 CAPTURE                          UPVAL U1
      969 GETTABLEKS                       R17 R9 K167 ["CageEditingTool"]
      971 SETTABLEKS                       R16 R17 K171 ["getBrushFalloffSliderValue"]
      973 DUPCLOSURE                       R16 K172 [PROTO_173]
      974 CAPTURE                          UPVAL U2
      975 CAPTURE                          UPVAL U30
      976 CAPTURE                          UPVAL U22
      977 GETTABLEKS                       R17 R9 K167 ["CageEditingTool"]
      979 SETTABLEKS                       R16 R17 K173 ["ToggleShiftB"]
      981 DUPCLOSURE                       R16 K174 [PROTO_175]
      982 CAPTURE                          UPVAL U2
      983 CAPTURE                          UPVAL U30
      984 CAPTURE                          UPVAL U22
      985 GETTABLEKS                       R17 R9 K167 ["CageEditingTool"]
      987 SETTABLEKS                       R16 R17 K175 ["ToggleB"]
      989 NEWCLOSURE                       R16 P132
      990 CAPTURE                          UPVAL U31
      991 CAPTURE                          VAL R9
      992 CAPTURE                          UPVAL U2
      993 CAPTURE                          UPVAL U28
      994 CAPTURE                          UPVAL U22
      995 GETTABLEKS                       R17 R9 K167 ["CageEditingTool"]
      997 SETTABLEKS                       R16 R17 K176 ["activateShortcutAndMoveMouse"]
      999 NEWCLOSURE                       R16 P133
     1000 CAPTURE                          VAL R9
     1001 CAPTURE                          UPVAL U2
     1002 CAPTURE                          UPVAL U22
     1003 GETTABLEKS                       R17 R9 K167 ["CageEditingTool"]
     1005 SETTABLEKS                       R16 R17 K177 ["activateShortcutAndMoveMouseWheel"]
     1007 CLOSEUPVALS                      R10
     1008 RETURN                           R9 1

PROTO_181:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["destroy"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_182:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 2
        4 LOADN                            R2 -1
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 3
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R1
        9 CAPTURE                          VAL R0
       10 CALL                             R2 1 0
       11 GETUPVAL                         R2 4
       12 MOVE                             R3 R0
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_183:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          VAL R0
        6 RETURN                           R2 1

PROTO_184:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cloneLizard"]
        3 LOADK                            R1 K1 ["ClonedLizard"]
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_185:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 RETURN                           R1 1

PROTO_186:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["select"]
        3 NEWTABLE                         R2 0 1
        5 MOVE                             R3 R0
        6 SETLIST                          R2 R3 1 [1]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 1
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_187:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["withClonedLizard"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CALL                             R1 1 1
        7 CALL                             R1 0 -1
        8 RETURN                           R1 -1

PROTO_188:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["withTestPreviewer"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 -1
        8 RETURN                           R2 -1

PROTO_189:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R2 R0 K0 ["destroy"]
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 3
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_190:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R0
        5 RETURN                           R2 1

PROTO_191:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["select"]
        3 NEWTABLE                         R2 0 1
        5 MOVE                             R3 R0
        6 SETLIST                          R2 R3 1 [1]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 1
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R0
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_192:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["withClonedLizard"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CALL                             R1 1 1
        7 CALL                             R1 0 -1
        8 RETURN                           R1 -1

PROTO_193:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["withTestPreviewerEditingTools"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 -1
        8 RETURN                           R2 -1

PROTO_194:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_195:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["testAssets"]
        3 GETTABLEKS                       R0 R0 K1 ["AutoSetupTarget"]
        5 NAMECALL                         R0 R0 K2 ["Clone"]
        7 CALL                             R0 1 1
        8 GETUPVAL                         R1 1
        9 SETTABLEKS                       R1 R0 K3 ["Parent"]
       11 GETUPVAL                         R1 2
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          VAL R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CollectionService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["CoreGui"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["HttpService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["ServerStorage"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K7 ["UserInputService"]
       28 NAMECALL                         R4 R4 K3 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K1 [game]
       33 LOADK                            R7 K8 ["VirtualInputManager"]
       34 NAMECALL                         R5 R5 K3 ["GetService"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K1 [game]
       39 LOADK                            R8 K9 ["Workspace"]
       40 NAMECALL                         R6 R6 K3 ["GetService"]
       42 CALL                             R6 2 1
       43 GETIMPORT                        R7 K11 [script]
       45 LOADK                            R9 K12 ["AvatarCompatibilityPreviewer"]
       46 NAMECALL                         R7 R7 K13 ["FindFirstAncestor"]
       48 CALL                             R7 2 1
       49 GETIMPORT                        R8 K15 [require]
       51 GETTABLEKS                       R9 R7 K16 ["Src"]
       53 GETTABLEKS                       R9 R9 K17 ["Testing"]
       55 GETTABLEKS                       R9 R9 K18 ["mockHeadlessPreviewAssets"]
       57 CALL                             R8 1 0
       58 GETIMPORT                        R8 K15 [require]
       60 GETTABLEKS                       R9 R7 K19 ["Packages"]
       62 GETTABLEKS                       R9 R9 K20 ["Cryo"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K15 [require]
       67 GETTABLEKS                       R10 R7 K19 ["Packages"]
       69 GETTABLEKS                       R10 R10 K21 ["Dash"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K15 [require]
       74 GETTABLEKS                       R11 R7 K19 ["Packages"]
       76 GETTABLEKS                       R11 R11 K22 ["Framework"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K15 [require]
       81 GETTABLEKS                       R12 R7 K19 ["Packages"]
       83 GETTABLEKS                       R12 R12 K23 ["Foundation"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K15 [require]
       88 GETTABLEKS                       R13 R7 K19 ["Packages"]
       90 GETTABLEKS                       R13 R13 K24 ["React"]
       92 CALL                             R12 1 1
       93 GETIMPORT                        R13 K15 [require]
       95 GETTABLEKS                       R14 R7 K19 ["Packages"]
       97 GETTABLEKS                       R14 R14 K25 ["ReactRoblox"]
       99 CALL                             R13 1 1
      100 GETIMPORT                        R14 K15 [require]
      102 GETTABLEKS                       R15 R7 K19 ["Packages"]
      104 GETTABLEKS                       R15 R15 K26 ["Dev"]
      106 GETTABLEKS                       R15 R15 K27 ["ReactTestingLibrary"]
      108 CALL                             R14 1 1
      109 GETIMPORT                        R15 K15 [require]
      111 GETTABLEKS                       R16 R7 K16 ["Src"]
      113 GETTABLEKS                       R16 R16 K17 ["Testing"]
      115 GETTABLEKS                       R16 R16 K28 ["PreviewerTestHelpers"]
      117 GETTABLEKS                       R16 R16 K29 ["testInput"]
      119 CALL                             R15 1 1
      120 GETIMPORT                        R16 K15 [require]
      122 GETTABLEKS                       R17 R7 K16 ["Src"]
      124 GETTABLEKS                       R17 R17 K17 ["Testing"]
      126 GETTABLEKS                       R17 R17 K30 ["onTestEnd"]
      128 CALL                             R16 1 1
      129 GETIMPORT                        R17 K15 [require]
      131 GETIMPORT                        R18 K11 [script]
      133 GETTABLEKS                       R18 R18 K31 ["clickFoundationButton"]
      135 CALL                             R17 1 1
      136 GETIMPORT                        R18 K15 [require]
      138 GETIMPORT                        R19 K11 [script]
      140 GETTABLEKS                       R19 R19 K32 ["createDisambiguationMenuTestHelpers"]
      142 CALL                             R18 1 1
      143 GETIMPORT                        R19 K15 [require]
      145 GETTABLEKS                       R20 R7 K16 ["Src"]
      147 GETTABLEKS                       R20 R20 K17 ["Testing"]
      149 GETTABLEKS                       R20 R20 K33 ["createMockContext"]
      151 CALL                             R19 1 1
      152 GETIMPORT                        R20 K15 [require]
      154 GETTABLEKS                       R21 R7 K16 ["Src"]
      156 GETTABLEKS                       R21 R21 K34 ["Types"]
      158 CALL                             R20 1 1
      159 GETIMPORT                        R21 K15 [require]
      161 GETTABLEKS                       R22 R7 K16 ["Src"]
      163 GETTABLEKS                       R22 R22 K35 ["Components"]
      165 GETTABLEKS                       R22 R22 K36 ["AssetServiceContextMock"]
      167 CALL                             R21 1 1
      168 GETIMPORT                        R22 K15 [require]
      170 GETTABLEKS                       R23 R7 K16 ["Src"]
      172 GETTABLEKS                       R23 R23 K35 ["Components"]
      174 GETTABLEKS                       R23 R23 K37 ["App"]
      176 CALL                             R22 1 1
      177 GETIMPORT                        R23 K15 [require]
      179 GETTABLEKS                       R24 R7 K16 ["Src"]
      181 GETTABLEKS                       R24 R24 K35 ["Components"]
      183 GETTABLEKS                       R24 R24 K38 ["ContextStack"]
      185 CALL                             R23 1 1
      186 GETIMPORT                        R24 K15 [require]
      188 GETTABLEKS                       R25 R7 K16 ["Src"]
      190 GETTABLEKS                       R25 R25 K35 ["Components"]
      192 GETTABLEKS                       R25 R25 K39 ["EditingTools"]
      194 GETTABLEKS                       R25 R25 K40 ["EditingWorldModelContext"]
      196 CALL                             R24 1 1
      197 GETIMPORT                        R25 K15 [require]
      199 GETTABLEKS                       R26 R7 K16 ["Src"]
      201 GETTABLEKS                       R26 R26 K35 ["Components"]
      203 GETTABLEKS                       R26 R26 K41 ["HumanoidServiceContext"]
      205 CALL                             R25 1 1
      206 GETIMPORT                        R26 K15 [require]
      208 GETTABLEKS                       R27 R7 K16 ["Src"]
      210 GETTABLEKS                       R27 R27 K35 ["Components"]
      212 GETTABLEKS                       R27 R27 K42 ["PlacesServiceContext"]
      214 CALL                             R26 1 1
      215 GETIMPORT                        R27 K15 [require]
      217 GETTABLEKS                       R28 R7 K16 ["Src"]
      219 GETTABLEKS                       R28 R28 K35 ["Components"]
      221 GETTABLEKS                       R28 R28 K43 ["PlayersServiceContext"]
      223 CALL                             R27 1 1
      224 GETIMPORT                        R28 K15 [require]
      226 GETTABLEKS                       R29 R7 K16 ["Src"]
      228 GETTABLEKS                       R29 R29 K35 ["Components"]
      230 GETTABLEKS                       R29 R29 K44 ["RunServiceContext"]
      232 CALL                             R28 1 1
      233 GETIMPORT                        R29 K15 [require]
      235 GETTABLEKS                       R30 R7 K16 ["Src"]
      237 GETTABLEKS                       R30 R30 K35 ["Components"]
      239 GETTABLEKS                       R30 R30 K45 ["UGCAvatarServiceContext"]
      241 CALL                             R29 1 1
      242 GETIMPORT                        R30 K15 [require]
      244 GETTABLEKS                       R31 R7 K16 ["Src"]
      246 GETTABLEKS                       R31 R31 K17 ["Testing"]
      248 GETTABLEKS                       R31 R31 K46 ["UGCValidationContextMocks"]
      250 CALL                             R30 1 1
      251 GETIMPORT                        R31 K15 [require]
      253 GETIMPORT                        R32 K11 [script]
      255 GETTABLEKS                       R32 R32 K47 ["HumanoidServiceContextMock"]
      257 CALL                             R31 1 1
      258 GETIMPORT                        R32 K15 [require]
      260 GETIMPORT                        R33 K11 [script]
      262 GETTABLEKS                       R33 R33 K48 ["PlayersServiceContextMock"]
      264 CALL                             R32 1 1
      265 GETIMPORT                        R33 K15 [require]
      267 GETTABLEKS                       R34 R7 K16 ["Src"]
      269 GETTABLEKS                       R34 R34 K49 ["Flags"]
      271 GETTABLEKS                       R34 R34 K50 ["getFFlagAvatarPreviewerLookComposer"]
      273 CALL                             R33 1 1
      274 GETIMPORT                        R34 K15 [require]
      276 GETTABLEKS                       R35 R7 K16 ["Src"]
      278 GETTABLEKS                       R35 R35 K49 ["Flags"]
      280 GETTABLEKS                       R35 R35 K51 ["getFFlagVirtualInputManagerMouseMoveDeltaEvent"]
      282 CALL                             R34 1 1
      283 GETTABLEKS                       R35 R10 K52 ["ContextServices"]
      285 GETTABLEKS                       R36 R10 K53 ["TestHelpers"]
      287 GETTABLEKS                       R36 R36 K54 ["provideMockContext"]
      289 NEWTABLE                         R37 16 0
      291 GETTABLEKS                       R38 R3 K55 ["TestAssets"]
      293 SETTABLEKS                       R38 R37 K56 ["testAssets"]
      295 DUPCLOSURE                       R38 K57 [PROTO_1]
      296 CAPTURE                          VAL R13
      297 CAPTURE                          VAL R15
      298 SETTABLEKS                       R38 R37 K58 ["clickSimpleTab"]
      300 DUPCLOSURE                       R38 K59 [PROTO_2]
      301 SETTABLEKS                       R38 R37 K60 ["deferYield"]
      303 DUPCLOSURE                       R38 K61 [PROTO_4]
      304 CAPTURE                          VAL R13
      305 CAPTURE                          VAL R37
      306 SETTABLEKS                       R38 R37 K62 ["startAutoSetupAndWaitUntilClick"]
      308 DUPCLOSURE                       R38 K63 [PROTO_6]
      309 CAPTURE                          VAL R37
      310 CAPTURE                          VAL R13
      311 SETTABLEKS                       R38 R37 K64 ["startAutoSetupAndComplete"]
      313 DUPCLOSURE                       R38 K65 [PROTO_8]
      314 CAPTURE                          VAL R37
      315 CAPTURE                          VAL R16
      316 CAPTURE                          VAL R6
      317 SETTABLEKS                       R38 R37 K66 ["cloneLizard"]
      319 DUPCLOSURE                       R38 K67 [PROTO_10]
      320 CAPTURE                          VAL R37
      321 CAPTURE                          VAL R16
      322 CAPTURE                          VAL R6
      323 SETTABLEKS                       R38 R37 K68 ["cloneRigidHat"]
      325 DUPCLOSURE                       R38 K69 [PROTO_12]
      326 CAPTURE                          VAL R37
      327 CAPTURE                          VAL R16
      328 CAPTURE                          VAL R6
      329 SETTABLEKS                       R38 R37 K70 ["cloneLayeredJacket"]
      331 DUPCLOSURE                       R38 K71 [PROTO_15]
      332 CAPTURE                          VAL R0
      333 DUPCLOSURE                       R39 K72 [PROTO_180]
      334 CAPTURE                          VAL R2
      335 CAPTURE                          VAL R1
      336 CAPTURE                          VAL R13
      337 CAPTURE                          VAL R19
      338 CAPTURE                          VAL R35
      339 CAPTURE                          VAL R8
      340 CAPTURE                          VAL R12
      341 CAPTURE                          VAL R23
      342 CAPTURE                          VAL R25
      343 CAPTURE                          VAL R31
      344 CAPTURE                          VAL R27
      345 CAPTURE                          VAL R32
      346 CAPTURE                          VAL R11
      347 CAPTURE                          VAL R29
      348 CAPTURE                          VAL R21
      349 CAPTURE                          VAL R26
      350 CAPTURE                          VAL R28
      351 CAPTURE                          VAL R30
      352 CAPTURE                          VAL R24
      353 CAPTURE                          VAL R22
      354 CAPTURE                          VAL R36
      355 CAPTURE                          VAL R10
      356 CAPTURE                          VAL R15
      357 CAPTURE                          VAL R14
      358 CAPTURE                          VAL R17
      359 CAPTURE                          VAL R37
      360 CAPTURE                          VAL R33
      361 CAPTURE                          VAL R9
      362 CAPTURE                          VAL R5
      363 CAPTURE                          VAL R18
      364 CAPTURE                          VAL R4
      365 CAPTURE                          VAL R34
      366 DUPCLOSURE                       R40 K73 [PROTO_183]
      367 CAPTURE                          VAL R39
      368 CAPTURE                          VAL R38
      369 CAPTURE                          VAL R16
      370 SETTABLEKS                       R40 R37 K74 ["withTestPreviewer"]
      372 DUPCLOSURE                       R40 K75 [PROTO_185]
      373 CAPTURE                          VAL R37
      374 SETTABLEKS                       R40 R37 K76 ["withClonedLizard"]
      376 DUPCLOSURE                       R40 K77 [PROTO_188]
      377 CAPTURE                          VAL R37
      378 SETTABLEKS                       R40 R37 K78 ["withPreviewerAndLizard"]
      380 DUPCLOSURE                       R40 K79 [PROTO_190]
      381 CAPTURE                          VAL R39
      382 CAPTURE                          VAL R16
      383 SETTABLEKS                       R40 R37 K80 ["withTestPreviewerEditingTools"]
      385 DUPCLOSURE                       R40 K81 [PROTO_193]
      386 CAPTURE                          VAL R37
      387 SETTABLEKS                       R40 R37 K82 ["withPreviewerAndLizardEditingTools"]
      389 DUPCLOSURE                       R40 K83 [PROTO_195]
      390 CAPTURE                          VAL R37
      391 CAPTURE                          VAL R6
      392 CAPTURE                          VAL R16
      393 SETTABLEKS                       R40 R37 K84 ["cloneAutoSetupTarget"]
      395 RETURN                           R37 1
