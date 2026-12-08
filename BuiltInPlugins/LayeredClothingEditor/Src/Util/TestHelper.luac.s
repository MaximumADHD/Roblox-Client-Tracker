PROTO_0:
        0 GETIMPORT                        R0 K1 [wait]
        2 LOADK                            R1 K2 [0.1]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_0]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["act"]
        3 DUPCLOSURE                       R1 K1 [PROTO_0]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R0 0 1
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["thunkMiddleware"]
        5 SETLIST                          R0 R1 1 [1]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["Store"]
       10 GETTABLEKS                       R1 R1 K2 ["new"]
       12 GETUPVAL                         R2 1
       13 LOADNIL                          R3
       14 MOVE                             R4 R0
       15 CALL                             R1 3 -1
       16 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["act"]
        7 DUPCLOSURE                       R3 K1 [PROTO_0]
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mock"]
        3 CALL                             R0 0 1
        4 LOADK                            R2 K1 ["Dialog"]
        5 LOADK                            R3 K2 ["DefaultTitle"]
        6 NAMECALL                         R0 R0 K3 ["getText"]
        8 CALL                             R0 3 1
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K4 ["new"]
       12 GETIMPORT                        R2 K6 [game]
       14 LOADK                            R4 K7 ["CoreGui"]
       15 NAMECALL                         R2 R2 K8 ["GetService"]
       17 CALL                             R2 2 -1
       18 CALL                             R1 -1 1
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K9 ["fromChildName"]
       22 MOVE                             R4 R0
       23 CALL                             R3 1 -1
       24 NAMECALL                         R1 R1 K10 ["cat"]
       26 CALL                             R1 -1 1
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K4 ["new"]
       30 LOADK                            R5 K11 ["SolidBackground.ButtonContainer.1.Contents.TextButton"]
       31 CALL                             R4 1 -1
       32 NAMECALL                         R2 R1 K10 ["cat"]
       34 CALL                             R2 -1 1
       35 GETUPVAL                         R3 2
       36 GETTABLEKS                       R3 R3 K12 ["waitForXPathInstance"]
       38 MOVE                             R4 R2
       39 CALL                             R3 1 0
       40 GETUPVAL                         R3 2
       41 GETTABLEKS                       R3 R3 K13 ["clickXPath"]
       43 MOVE                             R4 R2
       44 CALL                             R3 1 0
       45 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getScreenFlow"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K1 ["new"]
        7 LOADK                            R6 K2 ["SelectFrame.Content"]
        8 CALL                             R5 1 -1
        9 NAMECALL                         R3 R2 K3 ["cat"]
       11 CALL                             R3 -1 1
       12 GETUPVAL                         R6 1
       13 GETTABLEKS                       R6 R6 K1 ["new"]
       15 LOADK                            R7 K4 ["NextAndBackButtonContainer.NextButton.Contents.TextButton"]
       16 CALL                             R6 1 -1
       17 NAMECALL                         R4 R3 K3 ["cat"]
       19 CALL                             R4 -1 1
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K5 ["waitForXPathInstance"]
       23 MOVE                             R6 R4
       24 CALL                             R5 1 0
       25 JUMPIFNOT                        R0 ; [+5]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K6 ["addLCItemWithFullCageFromExplorer"]
       29 CALL                             R5 0 0
       30 JUMP                             ; [+10]
       31 JUMPIFNOT                        R1 ; [+5]
       32 GETUPVAL                         R5 0
       33 GETTABLEKS                       R5 R5 K7 ["addLCItemWithAttachmentFromExplorer"]
       35 CALL                             R5 0 0
       36 JUMP                             ; [+4]
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K8 ["addLCItemWithoutCageFromExplorer"]
       40 CALL                             R5 0 0
       41 GETUPVAL                         R5 0
       42 GETTABLEKS                       R5 R5 K9 ["clickXPath"]
       44 MOVE                             R6 R4
       45 CALL                             R5 1 0
       46 GETUPVAL                         R5 2
       47 GETTABLEKS                       R5 R5 K10 ["act"]
       49 DUPCLOSURE                       R6 K11 [PROTO_0]
       50 CALL                             R5 1 0
       51 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["goToAssetTypeScreenFromStart"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["getScreenFlow"]
        9 LOADB                            R3 1
       10 CALL                             R2 1 1
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K2 ["new"]
       14 LOADK                            R6 K3 ["ExpandablePane.Content"]
       15 CALL                             R5 1 -1
       16 NAMECALL                         R3 R2 K4 ["cat"]
       18 CALL                             R3 -1 1
       19 GETUPVAL                         R6 1
       20 GETTABLEKS                       R6 R6 K2 ["new"]
       22 LOADK                            R7 K5 ["Content.ClothingTypeList.List.Shirt"]
       23 CALL                             R6 1 -1
       24 NAMECALL                         R4 R3 K4 ["cat"]
       26 CALL                             R4 -1 1
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R7 R7 K2 ["new"]
       30 LOADK                            R8 K6 ["Content.AccessoryTypeList.List.Waist"]
       31 CALL                             R7 1 -1
       32 NAMECALL                         R5 R3 K4 ["cat"]
       34 CALL                             R5 -1 1
       35 GETUPVAL                         R8 1
       36 GETTABLEKS                       R8 R8 K2 ["new"]
       38 LOADK                            R9 K7 ["Content.List.Front"]
       39 CALL                             R8 1 -1
       40 NAMECALL                         R6 R3 K4 ["cat"]
       42 CALL                             R6 -1 1
       43 GETUPVAL                         R9 1
       44 GETTABLEKS                       R9 R9 K2 ["new"]
       46 LOADK                            R10 K8 ["NextAndBackButtonContainer.NextButton.Contents.TextButton"]
       47 CALL                             R9 1 -1
       48 NAMECALL                         R7 R3 K4 ["cat"]
       50 CALL                             R7 -1 1
       51 JUMPIFNOT                        R0 ; [+11]
       52 GETUPVAL                         R8 0
       53 GETTABLEKS                       R8 R8 K9 ["waitForXPathInstance"]
       55 MOVE                             R9 R4
       56 CALL                             R8 1 0
       57 GETUPVAL                         R8 0
       58 GETTABLEKS                       R8 R8 K10 ["clickXPath"]
       60 MOVE                             R9 R4
       61 CALL                             R8 1 0
       62 JUMP                             ; [+30]
       63 GETUPVAL                         R8 0
       64 GETTABLEKS                       R8 R8 K9 ["waitForXPathInstance"]
       66 MOVE                             R9 R5
       67 CALL                             R8 1 0
       68 GETUPVAL                         R8 0
       69 GETTABLEKS                       R8 R8 K10 ["clickXPath"]
       71 MOVE                             R9 R5
       72 CALL                             R8 1 0
       73 GETUPVAL                         R8 0
       74 GETTABLEKS                       R8 R8 K9 ["waitForXPathInstance"]
       76 MOVE                             R9 R7
       77 CALL                             R8 1 0
       78 GETUPVAL                         R8 0
       79 GETTABLEKS                       R8 R8 K10 ["clickXPath"]
       81 MOVE                             R9 R7
       82 CALL                             R8 1 0
       83 GETUPVAL                         R8 0
       84 GETTABLEKS                       R8 R8 K9 ["waitForXPathInstance"]
       86 MOVE                             R9 R6
       87 CALL                             R8 1 0
       88 GETUPVAL                         R8 0
       89 GETTABLEKS                       R8 R8 K10 ["clickXPath"]
       91 MOVE                             R9 R6
       92 CALL                             R8 1 0
       93 GETUPVAL                         R8 0
       94 GETTABLEKS                       R8 R8 K9 ["waitForXPathInstance"]
       96 MOVE                             R9 R7
       97 CALL                             R8 1 0
       98 GETUPVAL                         R8 0
       99 GETTABLEKS                       R8 R8 K10 ["clickXPath"]
      101 MOVE                             R9 R7
      102 CALL                             R8 1 0
      103 GETUPVAL                         R8 2
      104 GETTABLEKS                       R8 R8 K11 ["act"]
      106 DUPCLOSURE                       R9 K12 [PROTO_0]
      107 CALL                             R8 1 0
      108 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEquippableGridTilePath"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForXPathInstance"]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 0
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K2 ["new"]
       13 LOADK                            R5 K3 ["Contents.TextButton"]
       14 CALL                             R4 1 -1
       15 NAMECALL                         R2 R1 K4 ["cat"]
       17 CALL                             R2 -1 1
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K1 ["waitForXPathInstance"]
       21 MOVE                             R4 R2
       22 CALL                             R3 1 0
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K5 ["clickXPath"]
       26 MOVE                             R4 R2
       27 CALL                             R3 1 0
       28 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditScreenContainer"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["new"]
        7 LOADK                            R5 K2 ["PreviewSwizzle.Content.PreviewFrame.Grid"]
        8 CALL                             R4 1 -1
        9 NAMECALL                         R2 R1 K3 ["cat"]
       11 CALL                             R2 -1 1
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K1 ["new"]
       15 LOADK                            R6 K4 ["ScrollingFrame.Scroller"]
       16 CALL                             R5 1 -1
       17 NAMECALL                         R3 R2 K3 ["cat"]
       19 CALL                             R3 -1 1
       20 ADDK                             R4 R0 K5 [1]
       21 GETUPVAL                         R7 1
       22 GETTABLEKS                       R7 R7 K1 ["new"]
       24 FASTCALL1                        TOSTRING R4 ; [+3]
       25 MOVE                             R9 R4
       26 GETIMPORT                        R8 K7 [tostring]
       28 CALL                             R8 1 1
       29 CALL                             R7 1 -1
       30 NAMECALL                         R5 R3 K3 ["cat"]
       32 CALL                             R5 -1 -1
       33 RETURN                           R5 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEquippableGridTilePath"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForXPathInstance"]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 -1
       10 RETURN                           R2 -1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["waitForXPathInstance"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 LOADK                            R5 K1 ["clickXPath found no instance at %*"]
        6 NAMECALL                         R7 R0 K2 ["toString"]
        8 CALL                             R7 1 1
        9 NAMECALL                         R5 R5 K3 ["format"]
       11 CALL                             R5 2 1
       12 FASTCALL2                        ASSERT R2 R5 ; [+4]
       14 MOVE                             R4 R2
       15 GETIMPORT                        R3 K5 [assert]
       17 CALL                             R3 2 0
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K6 ["clickInstance"]
       21 MOVE                             R4 R2
       22 MOVE                             R5 R1
       23 CALL                             R3 2 0
       24 RETURN                           R2 1

PROTO_12:
        0 GETIMPORT                        R1 K2 [os.time]
        2 CALL                             R1 0 1
        3 MOVE                             R2 R0
        4 CALL                             R2 0 1
        5 JUMPIF                           R2 ; [+15]
        6 GETIMPORT                        R3 K2 [os.time]
        8 CALL                             R3 0 1
        9 SUB                              R2 R3 R1
       10 LOADN                            R3 5
       11 JUMPIFNOTLT                      R3 R2 ; [+3]
       13 LOADB                            R2 0
       14 RETURN                           R2 1
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K3 ["act"]
       18 DUPCLOSURE                       R3 K4 [PROTO_0]
       19 CALL                             R2 1 0
       20 JUMPBACK                         ; [-18]
       21 LOADB                            R2 1
       22 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["getFirstInstance"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 1
        4 JUMPIFNOT                        R1 ; [+4]
        5 NAMECALL                         R2 R0 K0 ["getFirstInstance"]
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_16:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["InsertService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["MANNEQUIN_MOCK_PATH"]
        9 NAMECALL                         R0 R0 K5 ["LoadLocalAsset"]
       11 CALL                             R0 2 -1
       12 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+14]
        3 DUPCLOSURE                       R1 K0 [PROTO_16]
        4 CAPTURE                          UPVAL U1
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K2 [pcall]
        8 CALL                             R0 1 2
        9 MOVE                             R2 R0
       10 JUMPIFNOT                        R2 ; [+4]
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 LOADB                            R2 0 +1
       14 LOADB                            R2 1
       15 SETUPVAL                         R2 0
       16 GETUPVAL                         R0 0
       17 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["getFirstInstance"]
        3 CALL                             R1 1 1
        4 JUMPIFEQKNIL                     R1 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 1
        4 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLE                         R0 R1 R2
        3 RETURN                           R0 1

PROTO_21:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 JUMPIFNOTEQKB                    R2 TRUE ; [+3]
        9 MOVE                             R4 R3
       10 JUMPIF                           R4 ; [+1]
       11 LOADNIL                          R4
       12 RETURN                           R4 1

PROTO_22:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          VAL R2
        4 CAPTURE                          VAL R3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R4 K1 [pcall]
        8 CALL                             R4 1 2
        9 JUMPIFNOTEQKB                    R4 TRUE ; [+3]
       11 MOVE                             R1 R5
       12 JUMPIF                           R1 ; [+1]
       13 LOADNIL                          R1
       14 GETUPVAL                         R2 2
       15 JUMPIFEQ                         R1 R2 ; [+2]
       17 LOADB                            R0 0 +1
       18 LOADB                            R0 1
       19 RETURN                           R0 1

PROTO_23:
        0 GETUPVAL                         R3 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 CALL                             R3 1 1
        6 RETURN                           R3 1

PROTO_24:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["GetChildren"]
        3 CALL                             R2 1 1
        4 LENGTH                           R1 R2
        5 GETUPVAL                         R2 1
        6 JUMPIFEQ                         R1 R2 ; [+2]
        8 LOADB                            R0 0 +1
        9 LOADB                            R0 1
       10 RETURN                           R0 1

PROTO_25:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CALL                             R2 1 1
        5 RETURN                           R2 1

PROTO_26:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["new"]
        4 LOADK                            R2 K1 ["game.CoreGui.PluginMockGui.ScreenFlow.Screen.MainFrame.Scroller"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["new"]
       10 LOADK                            R2 K2 ["game.CoreGui.PluginMockGui.ScreenFlow"]
       11 CALL                             R1 1 -1
       12 RETURN                           R1 -1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 LOADK                            R1 K1 ["game.CoreGui.PluginMockGui.Container.MainFrame"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getTempInstancesFolder"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+3]
        5 NAMECALL                         R1 R0 K1 ["Destroy"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["getTempScreenGui"]
       11 CALL                             R1 0 1
       12 JUMPIFNOT                        R1 ; [+3]
       13 NAMECALL                         R2 R1 K1 ["Destroy"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_29:
        0 GETIMPORT                        R0 K1 [workspace]
        2 LOADK                            R2 K2 ["TempInstancesFolder"]
        3 NAMECALL                         R0 R0 K3 ["FindFirstChild"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+1]
        7 RETURN                           R0 1
        8 GETIMPORT                        R1 K6 [Instance.new]
       10 LOADK                            R2 K7 ["Folder"]
       11 CALL                             R1 1 1
       12 MOVE                             R0 R1
       13 LOADK                            R1 K2 ["TempInstancesFolder"]
       14 SETTABLEKS                       R1 R0 K8 ["Name"]
       16 GETIMPORT                        R1 K1 [workspace]
       18 SETTABLEKS                       R1 R0 K9 ["Parent"]
       20 RETURN                           R0 1

PROTO_30:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["CoreGui"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 LOADK                            R2 K4 ["TempScreenGui"]
        7 NAMECALL                         R0 R0 K5 ["FindFirstChild"]
        9 CALL                             R0 2 1
       10 JUMPIFNOT                        R0 ; [+1]
       11 RETURN                           R0 1
       12 GETIMPORT                        R1 K8 [Instance.new]
       14 LOADK                            R2 K9 ["ScreenGui"]
       15 GETIMPORT                        R3 K1 [game]
       17 LOADK                            R5 K2 ["CoreGui"]
       18 NAMECALL                         R3 R3 K3 ["GetService"]
       20 CALL                             R3 2 -1
       21 CALL                             R1 -1 1
       22 MOVE                             R0 R1
       23 LOADK                            R1 K4 ["TempScreenGui"]
       24 SETTABLEKS                       R1 R0 K10 ["Name"]
       26 GETIMPORT                        R1 K14 [Enum.ZIndexBehavior.Sibling]
       28 SETTABLEKS                       R1 R0 K12 ["ZIndexBehavior"]
       30 RETURN                           R0 1

PROTO_31:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 JUMPIF                           R2 ; [+3]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["DefaultAvatarName"]
        9 SETTABLEKS                       R2 R1 K5 ["Name"]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K6 ["getTempInstancesFolder"]
       14 CALL                             R2 0 1
       15 SETTABLEKS                       R2 R1 K7 ["Parent"]
       17 RETURN                           R1 1

PROTO_32:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K2 [Instance.new]
        6 LOADK                            R3 K4 ["MeshPart"]
        7 MOVE                             R4 R1
        8 CALL                             R2 2 1
        9 MOVE                             R3 R0
       10 JUMPIF                           R3 ; [+3]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K5 ["DefaultClothesName"]
       14 SETTABLEKS                       R3 R2 K6 ["Name"]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K7 ["getTempInstancesFolder"]
       19 CALL                             R3 0 1
       20 SETTABLEKS                       R3 R1 K8 ["Parent"]
       22 RETURN                           R2 1

PROTO_33:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K2 [Instance.new]
        6 LOADK                            R3 K4 ["MeshPart"]
        7 MOVE                             R4 R1
        8 CALL                             R2 2 1
        9 MOVE                             R3 R0
       10 JUMPIF                           R3 ; [+3]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K5 ["DefaultClothesName"]
       14 SETTABLEKS                       R3 R2 K6 ["Name"]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K7 ["getTempInstancesFolder"]
       19 CALL                             R3 0 1
       20 SETTABLEKS                       R3 R1 K8 ["Parent"]
       22 GETIMPORT                        R3 K2 [Instance.new]
       24 LOADK                            R4 K4 ["MeshPart"]
       25 MOVE                             R5 R2
       26 CALL                             R3 2 1
       27 GETTABLEKS                       R4 R2 K6 ["Name"]
       29 SETTABLEKS                       R4 R3 K6 ["Name"]
       31 GETIMPORT                        R4 K2 [Instance.new]
       33 LOADK                            R5 K9 ["WrapLayer"]
       34 MOVE                             R6 R2
       35 CALL                             R4 2 1
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K10 ["DefaultMeshId"]
       39 SETTABLEKS                       R5 R4 K11 ["CageMeshId"]
       41 GETUPVAL                         R5 0
       42 GETTABLEKS                       R5 R5 K10 ["DefaultMeshId"]
       44 SETTABLEKS                       R5 R4 K12 ["ReferenceMeshId"]
       46 RETURN                           R2 1

PROTO_34:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K2 [Instance.new]
        6 LOADK                            R3 K4 ["MeshPart"]
        7 MOVE                             R4 R1
        8 CALL                             R2 2 1
        9 MOVE                             R3 R0
       10 JUMPIF                           R3 ; [+3]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K5 ["DefaultClothesName"]
       14 SETTABLEKS                       R3 R2 K6 ["Name"]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K7 ["getTempInstancesFolder"]
       19 CALL                             R3 0 1
       20 SETTABLEKS                       R3 R1 K8 ["Parent"]
       22 GETIMPORT                        R3 K2 [Instance.new]
       24 LOADK                            R4 K4 ["MeshPart"]
       25 MOVE                             R5 R2
       26 CALL                             R3 2 1
       27 GETTABLEKS                       R4 R2 K6 ["Name"]
       29 SETTABLEKS                       R4 R3 K6 ["Name"]
       31 GETIMPORT                        R4 K2 [Instance.new]
       33 LOADK                            R5 K9 ["WrapTarget"]
       34 MOVE                             R6 R2
       35 CALL                             R4 2 1
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K10 ["DefaultMeshId"]
       39 SETTABLEKS                       R5 R4 K11 ["CageMeshId"]
       41 RETURN                           R2 1

PROTO_35:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Model"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K4 ["getTempInstancesFolder"]
        7 CALL                             R2 0 1
        8 SETTABLEKS                       R2 R1 K5 ["Parent"]
       10 GETIMPORT                        R2 K2 [Instance.new]
       12 LOADK                            R3 K6 ["Humanoid"]
       13 CALL                             R2 1 1
       14 SETTABLEKS                       R1 R2 K5 ["Parent"]
       16 GETIMPORT                        R3 K2 [Instance.new]
       18 LOADK                            R4 K7 ["Part"]
       19 MOVE                             R5 R1
       20 CALL                             R3 2 1
       21 LOADK                            R4 K8 ["HumanoidRootPart"]
       22 SETTABLEKS                       R4 R3 K9 ["Name"]
       24 GETIMPORT                        R4 K2 [Instance.new]
       26 LOADK                            R5 K10 ["MeshPart"]
       27 MOVE                             R6 R1
       28 CALL                             R4 2 1
       29 LOADK                            R5 K11 ["UpperTorso"]
       30 SETTABLEKS                       R5 R4 K9 ["Name"]
       32 GETIMPORT                        R5 K2 [Instance.new]
       34 LOADK                            R6 K10 ["MeshPart"]
       35 MOVE                             R7 R1
       36 CALL                             R5 2 1
       37 LOADK                            R6 K12 ["LowerTorso"]
       38 SETTABLEKS                       R6 R5 K9 ["Name"]
       40 GETIMPORT                        R6 K2 [Instance.new]
       42 LOADK                            R7 K10 ["MeshPart"]
       43 MOVE                             R8 R1
       44 CALL                             R6 2 1
       45 LOADK                            R7 K13 ["Head"]
       46 SETTABLEKS                       R7 R6 K9 ["Name"]
       48 GETIMPORT                        R7 K2 [Instance.new]
       50 LOADK                            R8 K10 ["MeshPart"]
       51 MOVE                             R9 R1
       52 CALL                             R7 2 1
       53 LOADK                            R8 K14 ["LeftFoot"]
       54 SETTABLEKS                       R8 R7 K9 ["Name"]
       56 GETIMPORT                        R8 K2 [Instance.new]
       58 LOADK                            R9 K10 ["MeshPart"]
       59 MOVE                             R10 R1
       60 CALL                             R8 2 1
       61 LOADK                            R9 K15 ["RightFoot"]
       62 SETTABLEKS                       R9 R8 K9 ["Name"]
       64 GETIMPORT                        R9 K2 [Instance.new]
       66 LOADK                            R10 K10 ["MeshPart"]
       67 MOVE                             R11 R1
       68 CALL                             R9 2 1
       69 LOADK                            R10 K16 ["LeftHand"]
       70 SETTABLEKS                       R10 R9 K9 ["Name"]
       72 GETIMPORT                        R10 K2 [Instance.new]
       74 LOADK                            R11 K10 ["MeshPart"]
       75 MOVE                             R12 R1
       76 CALL                             R10 2 1
       77 LOADK                            R11 K17 ["RightHand"]
       78 SETTABLEKS                       R11 R10 K9 ["Name"]
       80 GETIMPORT                        R11 K2 [Instance.new]
       82 LOADK                            R12 K10 ["MeshPart"]
       83 MOVE                             R13 R1
       84 CALL                             R11 2 1
       85 LOADK                            R12 K18 ["RightUpperArm"]
       86 SETTABLEKS                       R12 R11 K9 ["Name"]
       88 GETIMPORT                        R12 K2 [Instance.new]
       90 LOADK                            R13 K10 ["MeshPart"]
       91 MOVE                             R14 R1
       92 CALL                             R12 2 1
       93 LOADK                            R13 K19 ["RightLowerArm"]
       94 SETTABLEKS                       R13 R12 K9 ["Name"]
       96 GETIMPORT                        R13 K2 [Instance.new]
       98 LOADK                            R14 K10 ["MeshPart"]
       99 MOVE                             R15 R1
      100 CALL                             R13 2 1
      101 LOADK                            R14 K20 ["LeftUpperArm"]
      102 SETTABLEKS                       R14 R13 K9 ["Name"]
      104 GETIMPORT                        R14 K2 [Instance.new]
      106 LOADK                            R15 K10 ["MeshPart"]
      107 MOVE                             R16 R1
      108 CALL                             R14 2 1
      109 LOADK                            R15 K21 ["LeftLowerArm"]
      110 SETTABLEKS                       R15 R14 K9 ["Name"]
      112 GETIMPORT                        R15 K2 [Instance.new]
      114 LOADK                            R16 K10 ["MeshPart"]
      115 MOVE                             R17 R1
      116 CALL                             R15 2 1
      117 LOADK                            R16 K22 ["LeftUpperLeg"]
      118 SETTABLEKS                       R16 R15 K9 ["Name"]
      120 GETIMPORT                        R16 K2 [Instance.new]
      122 LOADK                            R17 K10 ["MeshPart"]
      123 MOVE                             R18 R1
      124 CALL                             R16 2 1
      125 LOADK                            R17 K23 ["LeftLowerLeg"]
      126 SETTABLEKS                       R17 R16 K9 ["Name"]
      128 GETIMPORT                        R17 K2 [Instance.new]
      130 LOADK                            R18 K10 ["MeshPart"]
      131 MOVE                             R19 R1
      132 CALL                             R17 2 1
      133 LOADK                            R18 K24 ["RightUpperLeg"]
      134 SETTABLEKS                       R18 R17 K9 ["Name"]
      136 GETIMPORT                        R18 K2 [Instance.new]
      138 LOADK                            R19 K10 ["MeshPart"]
      139 MOVE                             R20 R1
      140 CALL                             R18 2 1
      141 LOADK                            R19 K25 ["RightLowerLeg"]
      142 SETTABLEKS                       R19 R18 K9 ["Name"]
      144 MOVE                             R19 R0
      145 JUMPIF                           R19 ; [+3]
      146 GETUPVAL                         R19 0
      147 GETTABLEKS                       R19 R19 K26 ["DefaultAvatarName"]
      149 SETTABLEKS                       R19 R1 K9 ["Name"]
      151 GETIMPORT                        R19 K2 [Instance.new]
      153 LOADK                            R20 K27 ["WrapTarget"]
      154 MOVE                             R21 R4
      155 CALL                             R19 2 0
      156 RETURN                           R1 1

PROTO_36:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 RETURN                           R1 1

PROTO_37:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETIMPORT                        R2 K2 [Instance.new]
        5 LOADK                            R3 K3 ["Humanoid"]
        6 CALL                             R2 1 1
        7 SETTABLEKS                       R1 R2 K4 ["Parent"]
        9 GETIMPORT                        R3 K2 [Instance.new]
       11 LOADK                            R4 K5 ["MeshPart"]
       12 CALL                             R3 1 1
       13 SETTABLEKS                       R1 R3 K4 ["Parent"]
       15 GETIMPORT                        R4 K2 [Instance.new]
       17 LOADK                            R5 K6 ["Attachment"]
       18 MOVE                             R6 R3
       19 CALL                             R4 2 1
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K7 ["DefaultAttachmentName"]
       23 SETTABLEKS                       R5 R4 K8 ["Name"]
       25 GETIMPORT                        R5 K2 [Instance.new]
       27 LOADK                            R6 K5 ["MeshPart"]
       28 MOVE                             R7 R1
       29 CALL                             R5 2 1
       30 LOADK                            R6 K9 ["Inner"]
       31 SETTABLEKS                       R6 R5 K8 ["Name"]
       33 GETIMPORT                        R6 K2 [Instance.new]
       35 LOADK                            R7 K5 ["MeshPart"]
       36 MOVE                             R8 R1
       37 CALL                             R6 2 1
       38 LOADK                            R7 K10 ["Outer"]
       39 SETTABLEKS                       R7 R6 K8 ["Name"]
       41 SETTABLEKS                       R3 R1 K11 ["PrimaryPart"]
       43 RETURN                           R1 1

PROTO_38:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["Selection"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 NEWTABLE                         R4 0 1
        8 MOVE                             R5 R0
        9 SETLIST                          R4 R5 1 [1]
       11 NAMECALL                         R2 R1 K4 ["Set"]
       13 CALL                             R2 2 0
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K5 ["act"]
       17 DUPCLOSURE                       R3 K6 [PROTO_0]
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_39:
        0 JUMPIF                           R1 ; [+1]
        1 RETURN                           R0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["clickXPath"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 0
        7 GETIMPORT                        R2 K2 [game]
        9 LOADK                            R4 K3 ["Selection"]
       10 NAMECALL                         R2 R2 K4 ["GetService"]
       12 CALL                             R2 2 1
       13 NEWTABLE                         R5 0 1
       15 MOVE                             R6 R0
       16 SETLIST                          R5 R6 1 [1]
       18 NAMECALL                         R3 R2 K5 ["Set"]
       20 CALL                             R3 2 0
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K6 ["act"]
       24 DUPCLOSURE                       R4 K7 [PROTO_0]
       25 CALL                             R3 1 0
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R2 R2 K8 ["confirmDialog"]
       29 CALL                             R2 0 0
       30 RETURN                           R0 0

PROTO_40:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Part"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K4 ["getTempInstancesFolder"]
        7 CALL                             R1 0 1
        8 SETTABLEKS                       R1 R0 K5 ["Parent"]
       10 GETIMPORT                        R1 K7 [game]
       12 LOADK                            R3 K8 ["Selection"]
       13 NAMECALL                         R1 R1 K9 ["GetService"]
       15 CALL                             R1 2 1
       16 NEWTABLE                         R4 0 1
       18 MOVE                             R5 R0
       19 SETLIST                          R4 R5 1 [1]
       21 NAMECALL                         R2 R1 K10 ["Set"]
       23 CALL                             R2 2 0
       24 GETUPVAL                         R2 1
       25 GETTABLEKS                       R2 R2 K11 ["act"]
       27 DUPCLOSURE                       R3 K12 [PROTO_0]
       28 CALL                             R2 1 0
       29 RETURN                           R0 1

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createClothesWithoutCage"]
        3 CALL                             R0 0 1
        4 GETIMPORT                        R1 K3 [Instance.new]
        6 LOADK                            R2 K4 ["Attachment"]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K5 ["DefaultAttachmentName"]
       12 SETTABLEKS                       R2 R1 K6 ["Name"]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K7 ["AttachmentCFrame"]
       17 SETTABLEKS                       R2 R1 K8 ["CFrame"]
       19 GETIMPORT                        R2 K10 [game]
       21 LOADK                            R4 K11 ["Selection"]
       22 NAMECALL                         R2 R2 K12 ["GetService"]
       24 CALL                             R2 2 1
       25 NEWTABLE                         R5 0 1
       27 MOVE                             R6 R0
       28 SETLIST                          R5 R6 1 [1]
       30 NAMECALL                         R3 R2 K13 ["Set"]
       32 CALL                             R3 2 0
       33 GETUPVAL                         R3 1
       34 GETTABLEKS                       R3 R3 K14 ["act"]
       36 DUPCLOSURE                       R4 K15 [PROTO_0]
       37 CALL                             R3 1 0
       38 RETURN                           R0 1

PROTO_42:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["createClothesWithoutCage"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["hasFullCages"]
        9 MOVE                             R5 R1
       10 CALL                             R4 1 1
       11 NOT                              R3 R4
       12 FASTCALL1                        ASSERT R3 ; [+2]
       13 GETIMPORT                        R2 K3 [assert]
       15 CALL                             R2 1 0
       16 GETIMPORT                        R2 K5 [game]
       18 LOADK                            R4 K6 ["Selection"]
       19 NAMECALL                         R2 R2 K7 ["GetService"]
       21 CALL                             R2 2 1
       22 NEWTABLE                         R5 0 1
       24 MOVE                             R6 R1
       25 SETLIST                          R5 R6 1 [1]
       27 NAMECALL                         R3 R2 K8 ["Set"]
       29 CALL                             R3 2 0
       30 GETUPVAL                         R3 2
       31 GETTABLEKS                       R3 R3 K9 ["act"]
       33 DUPCLOSURE                       R4 K10 [PROTO_0]
       34 CALL                             R3 1 0
       35 RETURN                           R1 1

PROTO_43:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["createClothesWithFullCages"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["hasFullCages"]
        9 MOVE                             R4 R1
       10 CALL                             R3 1 -1
       11 FASTCALL                         ASSERT ; [+2]
       12 GETIMPORT                        R2 K3 [assert]
       14 CALL                             R2 -1 0
       15 GETIMPORT                        R2 K5 [game]
       17 LOADK                            R4 K6 ["Selection"]
       18 NAMECALL                         R2 R2 K7 ["GetService"]
       20 CALL                             R2 2 1
       21 NEWTABLE                         R5 0 1
       23 MOVE                             R6 R1
       24 SETLIST                          R5 R6 1 [1]
       26 NAMECALL                         R3 R2 K8 ["Set"]
       28 CALL                             R3 2 0
       29 GETUPVAL                         R3 2
       30 GETTABLEKS                       R3 R3 K9 ["act"]
       32 DUPCLOSURE                       R4 K10 [PROTO_0]
       33 CALL                             R3 1 0
       34 RETURN                           R1 1

PROTO_44:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["createClothesWithOuterCage"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["hasOuterCage"]
        9 MOVE                             R4 R1
       10 CALL                             R3 1 -1
       11 FASTCALL                         ASSERT ; [+2]
       12 GETIMPORT                        R2 K3 [assert]
       14 CALL                             R2 -1 0
       15 GETIMPORT                        R2 K5 [game]
       17 LOADK                            R4 K6 ["Selection"]
       18 NAMECALL                         R2 R2 K7 ["GetService"]
       20 CALL                             R2 2 1
       21 NEWTABLE                         R5 0 1
       23 MOVE                             R6 R1
       24 SETLIST                          R5 R6 1 [1]
       26 NAMECALL                         R3 R2 K8 ["Set"]
       28 CALL                             R3 2 0
       29 GETUPVAL                         R3 2
       30 GETTABLEKS                       R3 R3 K9 ["act"]
       32 DUPCLOSURE                       R4 K10 [PROTO_0]
       33 CALL                             R3 1 0
       34 RETURN                           R1 1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createAvatarWithFullCages"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["hasFullCages"]
        7 MOVE                             R3 R0
        8 CALL                             R2 1 -1
        9 FASTCALL                         ASSERT ; [+2]
       10 GETIMPORT                        R1 K3 [assert]
       12 CALL                             R1 -1 0
       13 GETIMPORT                        R1 K5 [game]
       15 LOADK                            R3 K6 ["Selection"]
       16 NAMECALL                         R1 R1 K7 ["GetService"]
       18 CALL                             R1 2 1
       19 NEWTABLE                         R4 0 1
       21 MOVE                             R5 R0
       22 SETLIST                          R4 R5 1 [1]
       24 NAMECALL                         R2 R1 K8 ["Set"]
       26 CALL                             R2 2 0
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K9 ["act"]
       30 DUPCLOSURE                       R3 K10 [PROTO_0]
       31 CALL                             R2 1 0
       32 RETURN                           R0 1

PROTO_46:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createClothesWithFullCages"]
        3 CALL                             R0 0 1
        4 LOADK                            R3 K1 ["WrapLayer"]
        5 NAMECALL                         R1 R0 K2 ["FindFirstChild"]
        7 CALL                             R1 2 1
        8 LOADK                            R2 K3 [""]
        9 SETTABLEKS                       R2 R1 K4 ["CageMeshId"]
       11 LOADK                            R2 K3 [""]
       12 SETTABLEKS                       R2 R1 K5 ["ReferenceMeshId"]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K6 ["hasInvalidCage"]
       17 MOVE                             R4 R0
       18 CALL                             R3 1 -1
       19 FASTCALL                         ASSERT ; [+2]
       20 GETIMPORT                        R2 K8 [assert]
       22 CALL                             R2 -1 0
       23 GETIMPORT                        R2 K10 [game]
       25 LOADK                            R4 K11 ["Selection"]
       26 NAMECALL                         R2 R2 K12 ["GetService"]
       28 CALL                             R2 2 1
       29 NEWTABLE                         R5 0 1
       31 MOVE                             R6 R0
       32 SETLIST                          R5 R6 1 [1]
       34 NAMECALL                         R3 R2 K13 ["Set"]
       36 CALL                             R3 2 0
       37 GETUPVAL                         R3 2
       38 GETTABLEKS                       R3 R3 K14 ["act"]
       40 DUPCLOSURE                       R4 K15 [PROTO_0]
       41 CALL                             R3 1 0
       42 RETURN                           R0 1

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditScreenContainer"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["new"]
        7 LOADK                            R5 K2 ["PreviewSwizzle.Content.PreviewFrame.Grid"]
        8 CALL                             R4 1 -1
        9 NAMECALL                         R2 R1 K3 ["cat"]
       11 CALL                             R2 -1 1
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K1 ["new"]
       15 LOADK                            R6 K4 ["ScrollingFrame.Scroller"]
       16 CALL                             R5 1 -1
       17 NAMECALL                         R3 R2 K3 ["cat"]
       19 CALL                             R3 -1 1
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K1 ["new"]
       23 LOADK                            R7 K5 ["AddNewTile"]
       24 CALL                             R6 1 -1
       25 NAMECALL                         R4 R3 K3 ["cat"]
       27 CALL                             R4 -1 1
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K6 ["waitForXPathInstance"]
       31 MOVE                             R6 R4
       32 CALL                             R5 1 0
       33 GETUPVAL                         R7 1
       34 GETTABLEKS                       R7 R7 K1 ["new"]
       36 LOADK                            R8 K7 ["Contents.TextButton"]
       37 CALL                             R7 1 -1
       38 NAMECALL                         R5 R4 K3 ["cat"]
       40 CALL                             R5 -1 1
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R6 R6 K6 ["waitForXPathInstance"]
       44 MOVE                             R7 R5
       45 CALL                             R6 1 0
       46 JUMPIF                           R5 ; [+1]
       47 RETURN                           R0 0
       48 GETUPVAL                         R6 0
       49 GETTABLEKS                       R6 R6 K8 ["clickXPath"]
       51 MOVE                             R7 R5
       52 CALL                             R6 1 0
       53 GETIMPORT                        R6 K10 [game]
       55 LOADK                            R8 K11 ["Selection"]
       56 NAMECALL                         R6 R6 K12 ["GetService"]
       58 CALL                             R6 2 1
       59 NEWTABLE                         R9 0 1
       61 MOVE                             R10 R0
       62 SETLIST                          R9 R10 1 [1]
       64 NAMECALL                         R7 R6 K13 ["Set"]
       66 CALL                             R7 2 0
       67 GETUPVAL                         R7 2
       68 GETTABLEKS                       R7 R7 K14 ["act"]
       70 DUPCLOSURE                       R8 K15 [PROTO_0]
       71 CALL                             R7 1 0
       72 GETUPVAL                         R6 0
       73 GETTABLEKS                       R6 R6 K16 ["confirmDialog"]
       75 CALL                             R6 0 0
       76 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["createAvatarWithFullCages"]
        4 CALL                             R1 0 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["createClothesWithFullCages"]
        4 CALL                             R1 0 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Roact"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Rodux"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K4 [require]
       32 GETTABLEKS                       R5 R0 K5 ["Packages"]
       34 GETTABLEKS                       R5 R5 K9 ["AvatarToolsShared"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R4 K10 ["Util"]
       39 GETTABLEKS                       R5 R5 K11 ["AccessoryAndBodyToolShared"]
       41 GETTABLEKS                       R6 R5 K12 ["ItemCharacteristics"]
       43 GETTABLEKS                       R7 R5 K13 ["Constants"]
       45 GETIMPORT                        R8 K4 [require]
       47 GETTABLEKS                       R9 R0 K14 ["Src"]
       49 GETTABLEKS                       R9 R9 K10 ["Util"]
       51 GETTABLEKS                       R9 R9 K15 ["TestXPath"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K4 [require]
       56 GETTABLEKS                       R10 R0 K14 ["Src"]
       58 GETTABLEKS                       R10 R10 K10 ["Util"]
       60 GETTABLEKS                       R10 R10 K16 ["clickTestInstance"]
       62 CALL                             R9 1 1
       63 GETTABLEKS                       R10 R1 K17 ["ContextServices"]
       65 GETTABLEKS                       R11 R10 K18 ["Localization"]
       67 GETIMPORT                        R12 K4 [require]
       69 GETTABLEKS                       R13 R0 K14 ["Src"]
       71 GETTABLEKS                       R13 R13 K19 ["Reducers"]
       73 GETTABLEKS                       R13 R13 K20 ["MainReducer"]
       75 CALL                             R12 1 1
       76 NEWTABLE                         R13 64 0
       78 LOADK                            R14 K21 ["clothes"]
       79 SETTABLEKS                       R14 R13 K22 ["DefaultClothesName"]
       81 LOADK                            R14 K23 ["dummy"]
       82 SETTABLEKS                       R14 R13 K24 ["DefaultAvatarName"]
       84 GETIMPORT                        R14 K27 [CFrame.new]
       86 LOADN                            R15 10
       87 LOADN                            R16 20
       88 LOADN                            R17 10
       89 CALL                             R14 3 1
       90 SETTABLEKS                       R14 R13 K28 ["AttachmentCFrame"]
       92 LOADK                            R14 K29 ["WaistFrontAttachment"]
       93 SETTABLEKS                       R14 R13 K30 ["DefaultAttachmentName"]
       95 LOADK                            R14 K31 ["rbxasset://avatar/heads/headA.mesh"]
       96 SETTABLEKS                       R14 R13 K32 ["DefaultMeshId"]
       98 DUPCLOSURE                       R14 K33 [PROTO_1]
       99 CAPTURE                          VAL R2
      100 DUPCLOSURE                       R15 K34 [PROTO_2]
      101 CAPTURE                          VAL R2
      102 SETTABLEKS                       R15 R13 K35 ["delay"]
      104 DUPCLOSURE                       R15 K36 [PROTO_3]
      105 CAPTURE                          VAL R3
      106 CAPTURE                          VAL R12
      107 SETTABLEKS                       R15 R13 K37 ["createTestStore"]
      109 DUPCLOSURE                       R15 K38 [PROTO_4]
      110 CAPTURE                          VAL R9
      111 CAPTURE                          VAL R2
      112 SETTABLEKS                       R15 R13 K39 ["clickInstance"]
      114 DUPCLOSURE                       R15 K40 [PROTO_5]
      115 CAPTURE                          VAL R11
      116 CAPTURE                          VAL R8
      117 CAPTURE                          VAL R13
      118 SETTABLEKS                       R15 R13 K41 ["confirmDialog"]
      120 DUPCLOSURE                       R15 K42 [PROTO_6]
      121 CAPTURE                          VAL R13
      122 CAPTURE                          VAL R8
      123 CAPTURE                          VAL R2
      124 SETTABLEKS                       R15 R13 K43 ["goToAssetTypeScreenFromStart"]
      126 DUPCLOSURE                       R15 K44 [PROTO_7]
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R8
      129 CAPTURE                          VAL R2
      130 SETTABLEKS                       R15 R13 K45 ["goToEditScreenFromStart"]
      132 DUPCLOSURE                       R15 K46 [PROTO_8]
      133 CAPTURE                          VAL R13
      134 CAPTURE                          VAL R8
      135 SETTABLEKS                       R15 R13 K47 ["clickEquippableGridTile"]
      137 DUPCLOSURE                       R15 K48 [PROTO_9]
      138 CAPTURE                          VAL R13
      139 CAPTURE                          VAL R8
      140 SETTABLEKS                       R15 R13 K49 ["getEquippableGridTilePath"]
      142 DUPCLOSURE                       R15 K50 [PROTO_10]
      143 CAPTURE                          VAL R13
      144 SETTABLEKS                       R15 R13 K51 ["getEquippableGridTileInstance"]
      146 DUPCLOSURE                       R15 K52 [PROTO_11]
      147 CAPTURE                          VAL R13
      148 SETTABLEKS                       R15 R13 K53 ["clickXPath"]
      150 DUPCLOSURE                       R15 K54 [PROTO_12]
      151 CAPTURE                          VAL R2
      152 DUPCLOSURE                       R16 K55 [PROTO_13]
      153 CAPTURE                          VAL R15
      154 SETTABLEKS                       R16 R13 K56 ["waitForValid"]
      156 DUPCLOSURE                       R16 K57 [PROTO_15]
      157 CAPTURE                          VAL R15
      158 SETTABLEKS                       R16 R13 K58 ["waitForXPathInstance"]
      160 LOADNIL                          R16
      161 NEWCLOSURE                       R17 P14
      162 CAPTURE                          REF R16
      163 CAPTURE                          VAL R7
      164 SETTABLEKS                       R17 R13 K59 ["hasMannequinAsset"]
      166 DUPCLOSURE                       R17 K60 [PROTO_19]
      167 CAPTURE                          VAL R15
      168 SETTABLEKS                       R17 R13 K61 ["waitForXPathInstanceGone"]
      170 DUPCLOSURE                       R17 K62 [PROTO_21]
      171 DUPCLOSURE                       R18 K63 [PROTO_23]
      172 CAPTURE                          VAL R15
      173 SETTABLEKS                       R18 R13 K64 ["waitForPropertyEqualTo"]
      175 DUPCLOSURE                       R18 K65 [PROTO_25]
      176 CAPTURE                          VAL R15
      177 SETTABLEKS                       R18 R13 K66 ["waitForChildrenCountEqualTo"]
      179 DUPCLOSURE                       R18 K67 [PROTO_26]
      180 CAPTURE                          VAL R8
      181 SETTABLEKS                       R18 R13 K68 ["getScreenFlow"]
      183 DUPCLOSURE                       R18 K69 [PROTO_27]
      184 CAPTURE                          VAL R8
      185 SETTABLEKS                       R18 R13 K70 ["getEditScreenContainer"]
      187 DUPCLOSURE                       R18 K71 [PROTO_28]
      188 CAPTURE                          VAL R13
      189 SETTABLEKS                       R18 R13 K72 ["cleanTempInstances"]
      191 DUPCLOSURE                       R18 K73 [PROTO_29]
      192 SETTABLEKS                       R18 R13 K74 ["getTempInstancesFolder"]
      194 DUPCLOSURE                       R18 K75 [PROTO_30]
      195 SETTABLEKS                       R18 R13 K76 ["getTempScreenGui"]
      197 DUPCLOSURE                       R18 K77 [PROTO_31]
      198 CAPTURE                          VAL R13
      199 SETTABLEKS                       R18 R13 K78 ["createNonAvatar"]
      201 DUPCLOSURE                       R18 K79 [PROTO_32]
      202 CAPTURE                          VAL R13
      203 SETTABLEKS                       R18 R13 K80 ["createClothesWithoutCage"]
      205 DUPCLOSURE                       R18 K81 [PROTO_33]
      206 CAPTURE                          VAL R13
      207 SETTABLEKS                       R18 R13 K82 ["createClothesWithFullCages"]
      209 DUPCLOSURE                       R18 K83 [PROTO_34]
      210 CAPTURE                          VAL R13
      211 SETTABLEKS                       R18 R13 K84 ["createClothesWithOuterCage"]
      213 DUPCLOSURE                       R18 K85 [PROTO_35]
      214 CAPTURE                          VAL R13
      215 DUPCLOSURE                       R19 K86 [PROTO_36]
      216 CAPTURE                          VAL R18
      217 SETTABLEKS                       R19 R13 K87 ["createAvatarWithoutCages"]
      219 DUPCLOSURE                       R19 K88 [PROTO_37]
      220 CAPTURE                          VAL R18
      221 CAPTURE                          VAL R13
      222 SETTABLEKS                       R19 R13 K89 ["createAvatarWithFullCages"]
      224 DUPCLOSURE                       R19 K90 [PROTO_38]
      225 CAPTURE                          VAL R2
      226 DUPCLOSURE                       R20 K91 [PROTO_39]
      227 CAPTURE                          VAL R13
      228 CAPTURE                          VAL R2
      229 DUPCLOSURE                       R21 K92 [PROTO_40]
      230 CAPTURE                          VAL R13
      231 CAPTURE                          VAL R2
      232 SETTABLEKS                       R21 R13 K93 ["addRegularPartFromExplorer"]
      234 DUPCLOSURE                       R21 K94 [PROTO_41]
      235 CAPTURE                          VAL R13
      236 CAPTURE                          VAL R2
      237 SETTABLEKS                       R21 R13 K95 ["addLCItemWithAttachmentFromExplorer"]
      239 DUPCLOSURE                       R21 K96 [PROTO_42]
      240 CAPTURE                          VAL R13
      241 CAPTURE                          VAL R6
      242 CAPTURE                          VAL R2
      243 SETTABLEKS                       R21 R13 K97 ["addLCItemWithoutCageFromExplorer"]
      245 DUPCLOSURE                       R21 K98 [PROTO_43]
      246 CAPTURE                          VAL R13
      247 CAPTURE                          VAL R6
      248 CAPTURE                          VAL R2
      249 SETTABLEKS                       R21 R13 K99 ["addLCItemWithFullCageFromExplorer"]
      251 DUPCLOSURE                       R21 K100 [PROTO_44]
      252 CAPTURE                          VAL R13
      253 CAPTURE                          VAL R6
      254 CAPTURE                          VAL R2
      255 SETTABLEKS                       R21 R13 K101 ["addLCItemWithOuterCageFromExplorer"]
      257 DUPCLOSURE                       R21 K102 [PROTO_45]
      258 CAPTURE                          VAL R13
      259 CAPTURE                          VAL R6
      260 CAPTURE                          VAL R2
      261 SETTABLEKS                       R21 R13 K103 ["addAvatarWithFullCagesFromExplorer"]
      263 DUPCLOSURE                       R21 K104 [PROTO_46]
      264 CAPTURE                          VAL R13
      265 CAPTURE                          VAL R6
      266 CAPTURE                          VAL R2
      267 SETTABLEKS                       R21 R13 K105 ["addLCItemWithInvalidCageFromExplorer"]
      269 DUPCLOSURE                       R21 K106 [PROTO_47]
      270 CAPTURE                          VAL R13
      271 CAPTURE                          VAL R8
      272 CAPTURE                          VAL R2
      273 DUPCLOSURE                       R22 K107 [PROTO_48]
      274 CAPTURE                          VAL R21
      275 CAPTURE                          VAL R13
      276 SETTABLEKS                       R22 R13 K108 ["addAvatarToGrid"]
      278 DUPCLOSURE                       R22 K109 [PROTO_49]
      279 CAPTURE                          VAL R21
      280 CAPTURE                          VAL R13
      281 SETTABLEKS                       R22 R13 K110 ["addClothesItemToGrid"]
      283 CLOSEUPVALS                      R16
      284 RETURN                           R13 1
