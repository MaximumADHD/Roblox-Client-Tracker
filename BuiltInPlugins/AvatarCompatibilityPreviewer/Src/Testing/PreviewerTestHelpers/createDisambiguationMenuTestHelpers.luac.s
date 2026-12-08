PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["subWindows"]
        3 CALL                             R1 0 1
        4 GETTABLEN                        R0 R1 1
        5 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getSubWindow"]
        3 LOADN                            R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 LOADK                            R3 K0 ["MainContainer"]
        1 LOADB                            R4 1
        2 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        4 CALL                             R1 3 1
        5 MOVE                             R2 R1
        6 JUMPIFNOT                        R2 ; [+5]
        7 LOADK                            R4 K2 ["ScrollArea"]
        8 LOADB                            R5 1
        9 NAMECALL                         R2 R1 K1 ["FindFirstChild"]
       11 CALL                             R2 3 1
       12 MOVE                             R3 R2
       13 JUMPIFNOT                        R3 ; [+5]
       14 LOADK                            R5 K3 ["Content"]
       15 LOADB                            R6 1
       16 NAMECALL                         R3 R2 K1 ["FindFirstChild"]
       18 CALL                             R3 3 1
       19 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getSubWindow"]
        3 CALL                             R2 0 1
        4 LOADK                            R5 K1 ["MainContainer"]
        5 LOADB                            R6 1
        6 NAMECALL                         R3 R2 K2 ["FindFirstChild"]
        8 CALL                             R3 3 1
        9 MOVE                             R4 R3
       10 JUMPIFNOT                        R4 ; [+5]
       11 LOADK                            R6 K3 ["ScrollArea"]
       12 LOADB                            R7 1
       13 NAMECALL                         R4 R3 K2 ["FindFirstChild"]
       15 CALL                             R4 3 1
       16 MOVE                             R1 R4
       17 JUMPIFNOT                        R1 ; [+6]
       18 LOADK                            R7 K4 ["Content"]
       19 LOADB                            R8 1
       20 NAMECALL                         R5 R4 K2 ["FindFirstChild"]
       22 CALL                             R5 3 1
       23 MOVE                             R1 R5
       24 JUMPIF                           R1 ; [+2]
       25 LOADNIL                          R2
       26 RETURN                           R2 1
       27 GETUPVAL                         R2 1
       28 GETTABLEKS                       R2 R2 K5 ["within"]
       30 MOVE                             R3 R1
       31 CALL                             R2 1 1
       32 GETTABLEKS                       R2 R2 K6 ["queryByText"]
       34 MOVE                             R3 R0
       35 CALL                             R2 1 1
       36 JUMPIF                           R2 ; [+2]
       37 LOADNIL                          R3
       38 RETURN                           R3 1
       39 MOVE                             R3 R2
       40 JUMPIFNOT                        R3 ; [+7]
       41 GETTABLEKS                       R4 R3 K7 ["Parent"]
       43 JUMPIFEQ                         R4 R1 ; [+4]
       45 GETTABLEKS                       R3 R3 K7 ["Parent"]
       47 JUMPBACK                         ; [-8]
       48 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEntry"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+2]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 LOADK                            R4 K1 ["TextLabel"]
        9 NAMECALL                         R2 R1 K2 ["FindFirstChildWhichIsA"]
       11 CALL                             R2 2 1
       12 JUMPIFNOT                        R2 ; [+3]
       13 GETTABLEKS                       R3 R2 K3 ["Text"]
       15 JUMPIF                           R3 ; [+1]
       16 LOADNIL                          R3
       17 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getEntry"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIF                           R2 ; [+2]
        6 LOADNIL                          R3
        7 RETURN                           R3 1
        8 LOADNIL                          R3
        9 JUMPIFNOT                        R1 ; [+12]
       10 LOADK                            R6 K1 ["Row"]
       11 NAMECALL                         R4 R2 K2 ["FindFirstChild"]
       13 CALL                             R4 2 1
       14 MOVE                             R5 R4
       15 JUMPIFNOT                        R5 ; [+4]
       16 LOADK                            R7 K3 ["AssetInfo"]
       17 NAMECALL                         R5 R4 K2 ["FindFirstChild"]
       19 CALL                             R5 2 1
       20 MOVE                             R3 R5
       21 JUMP                             ; [+5]
       22 LOADK                            R6 K3 ["AssetInfo"]
       23 NAMECALL                         R4 R2 K2 ["FindFirstChild"]
       25 CALL                             R4 2 1
       26 MOVE                             R3 R4
       27 MOVE                             R4 R3
       28 JUMPIFNOT                        R4 ; [+4]
       29 LOADK                            R6 K4 ["AssetTypeSubtitle"]
       30 NAMECALL                         R4 R3 K2 ["FindFirstChild"]
       32 CALL                             R4 2 1
       33 JUMPIFNOT                        R4 ; [+8]
       34 LOADK                            R8 K5 ["TextLabel"]
       35 NAMECALL                         R6 R4 K6 ["IsA"]
       37 CALL                             R6 2 1
       38 JUMPIFNOT                        R6 ; [+3]
       39 GETTABLEKS                       R5 R4 K7 ["Text"]
       41 JUMPIF                           R5 ; [+1]
       42 LOADNIL                          R5
       43 RETURN                           R5 1

PROTO_6:
        0 LOADK                            R3 K0 ["TextButton"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+12]
        5 GETTABLEKS                       R1 R0 K2 ["Text"]
        7 JUMPIFNOT                        R1 ; [+9]
        8 GETTABLEKS                       R2 R0 K2 ["Text"]
       10 LENGTH                           R1 R2
       11 LOADN                            R2 0
       12 JUMPIFNOTLT                      R2 R1 ; [+4]
       14 GETTABLEKS                       R1 R0 K2 ["Text"]
       16 RETURN                           R1 1
       17 LOADK                            R3 K3 ["Label"]
       18 NAMECALL                         R1 R0 K4 ["FindFirstChild"]
       20 CALL                             R1 2 1
       21 JUMPIFNOT                        R1 ; [+9]
       22 LOADK                            R4 K5 ["TextLabel"]
       23 NAMECALL                         R2 R1 K1 ["IsA"]
       25 CALL                             R2 2 1
       26 JUMPIFNOT                        R2 ; [+4]
       27 GETTABLEKS                       R3 R1 K2 ["Text"]
       29 ORK                              R2 R3 K6 [""]
       30 RETURN                           R2 1
       31 NAMECALL                         R2 R0 K7 ["GetDescendants"]
       33 CALL                             R2 1 3
       34 FORGPREP                         R2
       35 LOADK                            R9 K5 ["TextLabel"]
       36 NAMECALL                         R7 R6 K1 ["IsA"]
       38 CALL                             R7 2 1
       39 JUMPIFNOT                        R7 ; [+16]
       40 GETTABLEKS                       R7 R6 K2 ["Text"]
       42 JUMPIFNOT                        R7 ; [+13]
       43 GETTABLEKS                       R8 R6 K2 ["Text"]
       45 LENGTH                           R7 R8
       46 LOADN                            R8 0
       47 JUMPIFNOTLT                      R8 R7 ; [+8]
       49 GETTABLEKS                       R7 R6 K2 ["Text"]
       51 JUMPIFEQKS                       R7 K8 ["check"] ; [+4]
       53 GETTABLEKS                       R7 R6 K2 ["Text"]
       55 RETURN                           R7 1
       56 FORGLOOP                         R2 2 ; [-22]
       58 LOADK                            R2 K6 [""]
       59 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{[1] = True}]
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["within"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R2 R2 K1 ["queryAllByTestId"]
        9 LOADK                            R3 K2 ["--foundation-menu-item"]
       10 CALL                             R2 1 1
       11 MOVE                             R3 R2
       12 LOADNIL                          R4
       13 LOADNIL                          R5
       14 FORGPREP                         R3
       15 LOADK                            R11 K3 ["GuiButton"]
       16 NAMECALL                         R9 R7 K4 ["IsA"]
       18 CALL                             R9 2 1
       19 JUMPIFNOT                        R9 ; [+2]
       20 MOVE                             R8 R7
       21 JUMP                             ; [+5]
       22 LOADK                            R10 K3 ["GuiButton"]
       23 LOADB                            R11 1
       24 NAMECALL                         R8 R7 K5 ["FindFirstChildWhichIsA"]
       26 CALL                             R8 3 1
       27 JUMPIFNOT                        R8 ; [+7]
       28 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
       30 MOVE                             R10 R1
       31 MOVE                             R11 R8
       32 GETIMPORT                        R9 K8 [table.insert]
       34 CALL                             R9 2 0
       35 FORGLOOP                         R3 2 ; [-21]
       37 NEWTABLE                         R3 0 0
       39 MOVE                             R4 R1
       40 LOADNIL                          R5
       41 LOADNIL                          R6
       42 FORGPREP                         R4
       43 GETUPVAL                         R9 1
       44 MOVE                             R10 R8
       45 CALL                             R9 1 1
       46 LENGTH                           R10 R9
       47 JUMPIFNOTEQKN                    R10 K9 [0] ; [+8]
       49 LOADK                            R10 K10 ["Option"]
       50 FASTCALL1                        TOSTRING R7 ; [+3]
       51 MOVE                             R12 R7
       52 GETIMPORT                        R11 K12 [tostring]
       54 CALL                             R11 1 1
       55 CONCAT                           R9 R10 R11
       56 LENGTH                           R10 R3
       57 JUMPIFNOTEQKN                    R10 K9 [0] ; [+5]
       59 JUMPIFEQKS                       R9 K13 ["Button"] ; [+17]
       61 JUMPIFEQKS                       R9 K14 ["check"] ; [+15]
       63 DUPTABLE                         R12 K17 [{"label", "click"}]
       64 SETTABLEKS                       R9 R12 K15 ["label"]
       66 NEWCLOSURE                       R13 P0
       67 CAPTURE                          UPVAL U2
       68 CAPTURE                          VAL R8
       69 SETTABLEKS                       R13 R12 K16 ["click"]
       71 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       73 MOVE                             R11 R3
       74 GETIMPORT                        R10 K8 [table.insert]
       76 CALL                             R10 2 0
       77 FORGLOOP                         R4 2 ; [-35]
       79 NEWTABLE                         R4 0 0
       81 MOVE                             R5 R3
       82 LOADNIL                          R6
       83 LOADNIL                          R7
       84 FORGPREP                         R5
       85 GETTABLEKS                       R10 R9 K15 ["label"]
       87 JUMPIFEQKS                       R10 K18 ["Option1"] ; [+12]
       89 GETTABLEKS                       R10 R9 K15 ["label"]
       91 JUMPIFEQKS                       R10 K19 ["Option2"] ; [+8]
       93 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       95 MOVE                             R11 R4
       96 MOVE                             R12 R9
       97 GETIMPORT                        R10 K8 [table.insert]
       99 CALL                             R10 2 0
      100 FORGLOOP                         R5 2 ; [-16]
      102 LENGTH                           R6 R4
      103 LOADN                            R7 0
      104 JUMPIFNOTLT                      R7 R6 ; [+3]
      106 MOVE                             R5 R4
      107 JUMPIF                           R5 ; [+1]
      108 MOVE                             R5 R3
      109 RETURN                           R5 1

PROTO_9:
        0 MOVE                             R3 R1
        1 LOADK                            R4 K0 ["--control"]
        2 CONCAT                           R2 R3 R4
        3 MOVE                             R4 R1
        4 LOADK                            R5 K1 ["--menu"]
        5 CONCAT                           R3 R4 R5
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["getByTestId"]
        9 MOVE                             R5 R0
       10 MOVE                             R6 R2
       11 CALL                             R4 2 1
       12 MOVE                             R6 R4
       13 JUMPIFNOT                        R6 ; [+4]
       14 LOADK                            R8 K3 ["GuiButton"]
       15 NAMECALL                         R6 R4 K4 ["IsA"]
       17 CALL                             R6 2 1
       18 LOADK                            R7 K5 ["Dropdown control \"%*\" is not a GuiButton"]
       19 MOVE                             R9 R2
       20 NAMECALL                         R7 R7 K6 ["format"]
       22 CALL                             R7 2 1
       23 FASTCALL2                        ASSERT R6 R7 ; [+3]
       25 GETIMPORT                        R5 K8 [assert]
       27 CALL                             R5 2 0
       28 GETUPVAL                         R5 1
       29 MOVE                             R6 R4
       30 CALL                             R5 1 0
       31 GETUPVAL                         R5 0
       32 GETTABLEKS                       R5 R5 K9 ["within"]
       34 GETUPVAL                         R6 2
       35 GETTABLEKS                       R6 R6 K10 ["getSubWindow"]
       37 CALL                             R6 0 -1
       38 CALL                             R5 -1 1
       39 GETTABLEKS                       R5 R5 K11 ["findByTestId"]
       41 MOVE                             R6 R3
       42 CALL                             R5 1 1
       43 NAMECALL                         R5 R5 K12 ["expect"]
       45 CALL                             R5 1 1
       46 GETUPVAL                         R6 3
       47 MOVE                             R7 R5
       48 CALL                             R6 1 1
       49 RETURN                           R6 1

PROTO_10:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["label"]
        6 MOVE                             R9 R1
        7 NAMECALL                         R7 R7 K1 ["match"]
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+4]
       11 GETTABLEKS                       R7 R6 K2 ["click"]
       13 CALL                             R7 0 0
       14 RETURN                           R0 0
       15 FORGLOOP                         R2 2 ; [-12]
       17 NEWTABLE                         R2 0 2
       19 LOADK                            R3 K3 ["Couldn't find dropdown entry that matched pattern \"%*\""]
       20 MOVE                             R5 R1
       21 NAMECALL                         R3 R3 K4 ["format"]
       23 CALL                             R3 2 1
       24 LOADK                            R4 K5 ["Found the following labels:"]
       25 SETLIST                          R2 R3 2 [1]
       27 MOVE                             R3 R0
       28 LOADNIL                          R4
       29 LOADNIL                          R5
       30 FORGPREP                         R3
       31 LOADK                            R10 K6 ["- %*"]
       32 GETTABLEKS                       R12 R7 K0 ["label"]
       34 NAMECALL                         R10 R10 K4 ["format"]
       36 CALL                             R10 2 1
       37 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       39 MOVE                             R9 R2
       40 GETIMPORT                        R8 K9 [table.insert]
       42 CALL                             R8 2 0
       43 FORGLOOP                         R3 2 ; [-13]
       45 GETIMPORT                        R3 K11 [error]
       47 GETIMPORT                        R4 K13 [table.concat]
       49 MOVE                             R5 R2
       50 LOADK                            R6 K14 ["\n"]
       51 CALL                             R4 2 -1
       52 CALL                             R3 -1 0
       53 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["ambiguous-asset-type"]
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["lone-mesh-part-asset-type"]
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["within"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R2 R2 K1 ["queryByTestId"]
        7 LOADK                            R3 K2 ["lone-mesh-part-attachment--control"]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKNIL                  R2 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["lone-mesh-part-attachment"]
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clickButtonInDialog"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["getSubWindow"]
        6 CALL                             R1 0 1
        7 LOADK                            R2 K2 ["Save"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_16:
        0 NEWTABLE                         R1 16 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 SETTABLEKS                       R2 R1 K0 ["isOpen"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R2 R1 K1 ["getSubWindow"]
       10 DUPCLOSURE                       R2 K2 [PROTO_2]
       11 NEWCLOSURE                       R3 P3
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U0
       14 SETTABLEKS                       R3 R1 K3 ["getEntry"]
       16 NEWCLOSURE                       R3 P4
       17 CAPTURE                          VAL R1
       18 SETTABLEKS                       R3 R1 K4 ["getWarningText"]
       20 NEWCLOSURE                       R3 P5
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R3 R1 K5 ["getEntrySubtitleText"]
       24 DUPCLOSURE                       R3 K6 [PROTO_6]
       25 DUPCLOSURE                       R4 K7 [PROTO_8]
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R3
       28 CAPTURE                          UPVAL U1
       29 NEWCLOSURE                       R5 P8
       30 CAPTURE                          UPVAL U0
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R4
       34 DUPCLOSURE                       R6 K8 [PROTO_10]
       35 SETTABLEKS                       R6 R1 K9 ["clickMatchingDropdownEntry"]
       37 NEWCLOSURE                       R6 P10
       38 CAPTURE                          VAL R5
       39 SETTABLEKS                       R6 R1 K10 ["openAmbiguousAssetTypeDropdown"]
       41 NEWCLOSURE                       R6 P11
       42 CAPTURE                          VAL R5
       43 SETTABLEKS                       R6 R1 K11 ["openLoneMeshPartAssetTypeDropdown"]
       45 DUPCLOSURE                       R6 K12 [PROTO_13]
       46 CAPTURE                          UPVAL U0
       47 SETTABLEKS                       R6 R1 K13 ["attachmentDropdownExists"]
       49 NEWCLOSURE                       R6 P13
       50 CAPTURE                          VAL R5
       51 SETTABLEKS                       R6 R1 K14 ["openAttachmentDropdown"]
       53 NEWCLOSURE                       R6 P14
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R1
       56 SETTABLEKS                       R6 R1 K15 ["clickOk"]
       58 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dev"]
       13 GETTABLEKS                       R2 R2 K8 ["ReactTestingLibrary"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Src"]
       20 GETTABLEKS                       R3 R3 K10 ["Testing"]
       22 GETTABLEKS                       R3 R3 K11 ["PreviewerTestHelpers"]
       24 GETTABLEKS                       R3 R3 K12 ["clickFoundationButton"]
       26 CALL                             R2 1 1
       27 DUPCLOSURE                       R3 K13 [PROTO_16]
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R2
       30 RETURN                           R3 1
