PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"searchTerm"}]
        2 SETTABLEKS                       R0 R3 K0 ["searchTerm"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R2 R1 K1 ["ParentGame"]
        5 GETTABLEKS                       R3 R1 K2 ["StudioPublishService"]
        7 JUMPIF                           R3 ; [+1]
        8 GETUPVAL                         R3 1
        9 GETUPVAL                         R4 2
       10 JUMPIFNOT                        R4 ; [+12]
       11 GETTABLEKS                       R4 R0 K3 ["placeId"]
       13 JUMPIFEQKN                       R4 K4 [0] ; [+9]
       15 GETTABLEKS                       R4 R1 K5 ["OpenPublishInProgressPage"]
       17 MOVE                             R5 R2
       18 MOVE                             R6 R0
       19 GETTABLEKS                       R7 R1 K6 ["IsPublish"]
       21 CALL                             R4 3 0
       22 RETURN                           R0 0
       23 LOADB                            R6 0
       24 LOADK                            R7 K7 [""]
       25 NAMECALL                         R4 R3 K8 ["SetTeamCreateOnPublishInfo"]
       27 CALL                             R4 3 0
       28 GETTABLEKS                       R4 R0 K3 ["placeId"]
       30 JUMPIFNOTEQKN                    R4 K4 [0] ; [+8]
       32 LOADK                            R6 K9 ["New Place"]
       33 GETTABLEKS                       R7 R2 K10 ["name"]
       35 NAMECALL                         R4 R3 K11 ["SetUploadNames"]
       37 CALL                             R4 3 0
       38 JUMP                             ; [+7]
       39 GETTABLEKS                       R6 R0 K10 ["name"]
       41 GETTABLEKS                       R7 R2 K10 ["name"]
       43 NAMECALL                         R4 R3 K11 ["SetUploadNames"]
       45 CALL                             R4 3 0
       46 GETTABLEKS                       R6 R2 K12 ["universeId"]
       48 GETTABLEKS                       R7 R0 K3 ["placeId"]
       50 LOADN                            R8 0
       51 GETTABLEKS                       R9 R1 K6 ["IsPublish"]
       53 LOADNIL                          R10
       54 NAMECALL                         R4 R3 K13 ["PublishAs"]
       56 CALL                             R4 6 0
       57 GETTABLEKS                       R4 R1 K14 ["dispatchSetIsPublishing"]
       59 LOADB                            R5 1
       60 CALL                             R4 1 0
       61 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["branchCheckId"]
        4 JUMPIFEQ                         R0 R1 ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 1
        8 DUPTABLE                         R2 K4 [{["checkingBranch"] = False, ["branchWarning"]}]
        9 GETUPVAL                         R3 2
       10 JUMPIF                           R3 ; [+3]
       11 GETUPVAL                         R3 3
       12 GETTABLEKS                       R3 R3 K5 ["None"]
       14 SETTABLEKS                       R3 R2 K3 ["branchWarning"]
       16 NAMECALL                         R0 R0 K6 ["setState"]
       18 CALL                             R0 2 0
       19 GETUPVAL                         R0 2
       20 JUMPIF                           R0 ; [+5]
       21 GETUPVAL                         R0 1
       22 GETTABLEKS                       R0 R0 K7 ["publishPlace"]
       24 GETUPVAL                         R1 4
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 LOADNIL                          R2
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R2
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["branchCheckId"]
        3 ADDK                             R2 R2 K1 [1]
        4 SETTABLEKS                       R2 R1 K0 ["branchCheckId"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["branchCheckId"]
        9 GETUPVAL                         R2 0
       10 DUPTABLE                         R4 K4 [{["checkingBranch"] = True}]
       11 NAMECALL                         R2 R2 K5 ["setState"]
       13 CALL                             R2 2 0
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K6 ["props"]
       17 GETTABLEKS                       R2 R2 K7 ["GetBranchOverwriteWarning"]
       19 JUMPIF                           R2 ; [+1]
       20 GETUPVAL                         R2 1
       21 NEWCLOSURE                       R3 P0
       22 CAPTURE                          VAL R1
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          VAL R0
       26 MOVE                             R4 R2
       27 MOVE                             R5 R0
       28 CALL                             R4 1 1
       29 MOVE                             R6 R3
       30 NEWCLOSURE                       R7 P1
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          VAL R0
       35 NAMECALL                         R4 R4 K8 ["andThen"]
       37 CALL                             R4 3 0
       38 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R1 K6 [{[1] = "", ["headerHeight"] = 150, ["rootHeight"] = 0}]
        1 SETTABLEKS                       R1 R0 K7 ["state"]
        3 LOADNIL                          R1
        4 SETTABLEKS                       R1 R0 K8 ["finishedConnection"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K9 ["createRef"]
        9 CALL                             R1 0 1
       10 SETTABLEKS                       R1 R0 K10 ["layoutRef"]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K9 ["createRef"]
       15 CALL                             R1 0 1
       16 SETTABLEKS                       R1 R0 K11 ["rootRef"]
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K9 ["createRef"]
       21 CALL                             R1 0 1
       22 SETTABLEKS                       R1 R0 K12 ["headerRef"]
       24 NEWCLOSURE                       R1 P0
       25 CAPTURE                          VAL R0
       26 SETTABLEKS                       R1 R0 K13 ["OnSearchRequested"]
       28 NEWCLOSURE                       R1 P1
       29 CAPTURE                          VAL R0
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          UPVAL U2
       32 SETTABLEKS                       R1 R0 K14 ["publishPlace"]
       34 LOADN                            R1 0
       35 SETTABLEKS                       R1 R0 K15 ["branchCheckId"]
       37 GETTABLEKS                       R1 R0 K7 ["state"]
       39 LOADB                            R2 0
       40 SETTABLEKS                       R2 R1 K16 ["checkingBranch"]
       42 GETTABLEKS                       R1 R0 K7 ["state"]
       44 LOADNIL                          R2
       45 SETTABLEKS                       R2 R1 K17 ["branchWarning"]
       47 NEWCLOSURE                       R1 P2
       48 CAPTURE                          VAL R0
       49 CAPTURE                          UPVAL U3
       50 CAPTURE                          UPVAL U0
       51 SETTABLEKS                       R1 R0 K18 ["overwritePlace"]
       53 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["branchCheckId"]
        2 ADDK                             R1 R1 K1 [1]
        3 SETTABLEKS                       R1 R0 K0 ["branchCheckId"]
        5 GETTABLEKS                       R1 R0 K2 ["state"]
        7 GETTABLEKS                       R1 R1 K3 ["checkingBranch"]
        9 JUMPIF                           R1 ; [+5]
       10 GETTABLEKS                       R1 R0 K2 ["state"]
       12 GETTABLEKS                       R1 R1 K4 ["branchWarning"]
       14 JUMPIFNOT                        R1 ; [+9]
       15 DUPTABLE                         R3 K6 [{["checkingBranch"] = False, ["branchWarning"]}]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K7 ["None"]
       19 SETTABLEKS                       R4 R3 K4 ["branchWarning"]
       21 NAMECALL                         R1 R0 K8 ["setState"]
       23 CALL                             R1 2 0
       24 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["branchWarning"]
        4 JUMPIFNOT                        R1 ; [+14]
        5 DUPTABLE                         R4 K2 [{"branchWarning"}]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K3 ["None"]
        9 SETTABLEKS                       R5 R4 K1 ["branchWarning"]
       11 NAMECALL                         R2 R0 K4 ["setState"]
       13 CALL                             R2 2 0
       14 GETTABLEKS                       R2 R0 K5 ["publishPlace"]
       16 GETTABLEKS                       R3 R1 K6 ["target"]
       18 CALL                             R2 1 0
       19 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["branchWarning"]
        4 JUMPIFNOT                        R1 ; [+9]
        5 DUPTABLE                         R3 K2 [{"branchWarning"}]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["None"]
        9 SETTABLEKS                       R4 R3 K1 ["branchWarning"]
       11 NAMECALL                         R1 R0 K4 ["setState"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["state"]
        3 GETTABLEKS                       R3 R3 K1 ["selectedPlace"]
        5 JUMPIFNOTEQKNIL                  R3 ; [+2]
        7 RETURN                           R0 0
        8 JUMPIFNOT                        R0 ; [+17]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K2 ["props"]
       12 GETTABLEKS                       R3 R3 K3 ["OpenPublishSuccessfulPage"]
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K0 ["state"]
       17 GETTABLEKS                       R4 R4 K1 ["selectedPlace"]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K2 ["props"]
       22 GETTABLEKS                       R5 R5 K4 ["ParentGame"]
       24 CALL                             R3 2 0
       25 RETURN                           R0 0
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R3 R3 K2 ["props"]
       29 GETTABLEKS                       R3 R3 K5 ["OpenPublishFailPage"]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K0 ["state"]
       34 GETTABLEKS                       R4 R4 K1 ["selectedPlace"]
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K2 ["props"]
       39 GETTABLEKS                       R5 R5 K4 ["ParentGame"]
       41 MOVE                             R6 R2
       42 CALL                             R3 3 0
       43 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["GamePublishFinished"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 NAMECALL                         R1 R1 K1 ["connect"]
        7 CALL                             R1 2 1
        8 SETTABLEKS                       R1 R0 K2 ["finishedConnection"]
       10 GETTABLEKS                       R1 R0 K3 ["rootRef"]
       12 NAMECALL                         R1 R1 K4 ["getValue"]
       14 CALL                             R1 1 1
       15 GETTABLEKS                       R2 R0 K5 ["headerRef"]
       17 NAMECALL                         R2 R2 K4 ["getValue"]
       19 CALL                             R2 1 1
       20 JUMPIFNOT                        R1 ; [+17]
       21 JUMPIFNOT                        R2 ; [+16]
       22 DUPTABLE                         R5 K8 [{"rootHeight", "headerHeight"}]
       23 GETTABLEKS                       R6 R1 K9 ["AbsoluteSize"]
       25 GETTABLEKS                       R6 R6 K10 ["Y"]
       27 SETTABLEKS                       R6 R5 K6 ["rootHeight"]
       29 GETTABLEKS                       R6 R2 K9 ["AbsoluteSize"]
       31 GETTABLEKS                       R6 R6 K10 ["Y"]
       33 SETTABLEKS                       R6 R5 K7 ["headerHeight"]
       35 NAMECALL                         R3 R0 K11 ["setState"]
       37 CALL                             R3 2 0
       38 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R1 K1 [pairs]
        2 GETTABLEKS                       R2 R0 K2 ["props"]
        4 GETTABLEKS                       R2 R2 K3 ["Places"]
        6 CALL                             R1 1 3
        7 FORGPREP_NEXT                    R1
        8 GETTABLEKS                       R6 R0 K2 ["props"]
       10 GETTABLEKS                       R6 R6 K3 ["Places"]
       12 LOADNIL                          R7
       13 SETTABLE                         R7 R6 R4
       14 FORGLOOP                         R1 2 ; [-7]
       16 GETTABLEKS                       R1 R0 K4 ["finishedConnection"]
       18 JUMPIFNOT                        R1 ; [+5]
       19 GETTABLEKS                       R1 R0 K4 ["finishedConnection"]
       21 NAMECALL                         R1 R1 K5 ["disconnect"]
       23 CALL                             R1 1 0
       24 GETTABLEKS                       R1 R0 K6 ["branchCheckId"]
       26 ADDK                             R1 R1 K7 [1]
       27 SETTABLEKS                       R1 R0 K6 ["branchCheckId"]
       29 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["cancelBranchCheck"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 0
        5 DUPTABLE                         R2 K2 [{"selectedPlace"}]
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K1 ["selectedPlace"]
        9 NAMECALL                         R0 R0 K3 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["cancelBranchCheck"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 0
        5 DUPTABLE                         R2 K2 [{"selectedPlace"}]
        6 DUPTABLE                         R3 K6 [{["placeId"] = 0, ["name"]}]
        7 GETUPVAL                         R4 1
        8 SETTABLEKS                       R4 R3 K5 ["name"]
       10 SETTABLEKS                       R3 R2 K1 ["selectedPlace"]
       12 NAMECALL                         R0 R0 K7 ["setState"]
       14 CALL                             R0 2 0
       15 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["BuildRobloxUrl"]
        3 LOADK                            R1 K1 ["create"]
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 -1
        6 CALL                             R0 -1 1
        7 GETUPVAL                         R1 2
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K2 ["OpenBrowserWindow"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETUPVAL                         R2 0
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["selectedPlace"]
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+10]
        8 GETTABLEKS                       R1 R0 K2 ["placeId"]
       10 JUMPIFEQKN                       R1 K3 [0] ; [+7]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K4 ["overwritePlace"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K5 ["publishPlace"]
       21 MOVE                             R2 R0
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["confirmBranchOverwrite"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["dismissBranchOverwrite"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["NextPageCursor"]
       10 GETTABLEKS                       R6 R1 K5 ["Places"]
       12 GETTABLEKS                       R7 R1 K6 ["ParentGame"]
       14 GETTABLEKS                       R8 R1 K7 ["IsPublishing"]
       16 GETTABLEKS                       R9 R0 K8 ["state"]
       18 GETTABLEKS                       R9 R9 K9 ["branchWarning"]
       20 GETTABLEKS                       R10 R1 K10 ["SourceGameMinAge"]
       22 JUMPIFNOT                        R10 ; [+24]
       23 LOADB                            R10 0
       24 GETTABLEKS                       R11 R1 K10 ["SourceGameMinAge"]
       26 GETUPVAL                         R12 0
       27 GETTABLEKS                       R12 R12 K11 ["MINIMUM_AGE"]
       29 JUMPIFNOTLE                      R12 R11 ; [+17]
       31 GETTABLEKS                       R10 R1 K6 ["ParentGame"]
       33 GETTABLEKS                       R10 R10 K12 ["minimumAge"]
       35 JUMPIFNOT                        R10 ; [+11]
       36 GETTABLEKS                       R11 R1 K6 ["ParentGame"]
       38 GETTABLEKS                       R11 R11 K12 ["minimumAge"]
       40 GETUPVAL                         R12 0
       41 GETTABLEKS                       R12 R12 K11 ["MINIMUM_AGE"]
       43 JUMPIFLT                         R11 R12 ; [+2]
       45 LOADB                            R10 0 +1
       46 LOADB                            R10 1
       47 GETTABLEKS                       R11 R1 K13 ["DispatchLoadExistingPlaces"]
       49 GETTABLEKS                       R12 R1 K14 ["OpenChooseGamePage"]
       51 LOADB                            R13 0
       52 GETTABLEKS                       R14 R0 K8 ["state"]
       54 GETTABLEKS                       R14 R14 K15 ["selectedPlace"]
       56 JUMPIFEQKNIL                     R14 ; [+11]
       58 GETTABLEKS                       R14 R0 K8 ["state"]
       60 GETTABLEKS                       R14 R14 K15 ["selectedPlace"]
       62 GETTABLEKS                       R14 R14 K16 ["placeId"]
       64 JUMPIFEQKN                       R14 K17 [0] ; [+2]
       66 LOADB                            R13 0 +1
       67 LOADB                            R13 1
       68 JUMPIFNOT                        R7 ; [+3]
       69 GETTABLEKS                       R14 R7 K18 ["name"]
       71 JUMPIF                           R14 ; [+1]
       72 LOADK                            R14 K19 [""]
       73 LOADK                            R17 K20 ["ScreenHeader"]
       74 LOADK                            R18 K21 ["ChoosePlace"]
       75 NEWTABLE                         R19 0 1
       77 MOVE                             R20 R14
       78 SETLIST                          R19 R20 1 [1]
       80 NAMECALL                         R15 R3 K22 ["getText"]
       82 CALL                             R15 4 1
       83 GETUPVAL                         R17 1
       84 JUMPIFNOT                        R17 ; [+6]
       85 LOADK                            R18 K23 ["General"]
       86 LOADK                            R19 K24 ["UntitledExperience"]
       87 NAMECALL                         R16 R3 K22 ["getText"]
       89 CALL                             R16 3 1
       90 JUMP                             ; [+5]
       91 LOADK                            R18 K23 ["General"]
       92 LOADK                            R19 K25 ["UntitledGame"]
       93 NAMECALL                         R16 R3 K22 ["getText"]
       95 CALL                             R16 3 1
       96 NEWTABLE                         R17 0 1
       98 GETUPVAL                         R18 2
       99 GETTABLEKS                       R18 R18 K26 ["createElement"]
      101 LOADK                            R19 K27 ["UIListLayout"]
      102 NEWTABLE                         R20 8 0
      104 GETIMPORT                        R21 K31 [Enum.FillDirection.Vertical]
      106 SETTABLEKS                       R21 R20 K29 ["FillDirection"]
      108 GETIMPORT                        R21 K34 [Enum.HorizontalAlignment.Center]
      110 SETTABLEKS                       R21 R20 K32 ["HorizontalAlignment"]
      112 GETIMPORT                        R21 K37 [Enum.VerticalAlignment.Top]
      114 SETTABLEKS                       R21 R20 K35 ["VerticalAlignment"]
      116 GETIMPORT                        R21 K40 [Enum.SortOrder.LayoutOrder]
      118 SETTABLEKS                       R21 R20 K38 ["SortOrder"]
      120 GETIMPORT                        R21 K43 [UDim.new]
      122 LOADN                            R22 0
      123 LOADN                            R23 0
      124 CALL                             R21 2 1
      125 SETTABLEKS                       R21 R20 K44 ["Padding"]
      127 GETUPVAL                         R21 2
      128 GETTABLEKS                       R21 R21 K45 ["Ref"]
      130 GETTABLEKS                       R22 R0 K46 ["layoutRef"]
      132 SETTABLE                         R22 R20 R21
      133 CALL                             R18 2 -1
      134 SETLIST                          R17 R18 -1 [1]
      136 GETTABLEKS                       R18 R1 K47 ["PlacesQueryState"]
      138 GETUPVAL                         R19 0
      139 GETTABLEKS                       R19 R19 K48 ["QUERY_STATE"]
      141 GETTABLEKS                       R19 R19 K49 ["QUERY_STATE_SUCCESS"]
      143 JUMPIFNOTEQ                      R18 R19 ; [+93]
      145 GETIMPORT                        R18 K51 [pairs]
      147 MOVE                             R19 R6
      148 CALL                             R18 1 3
      149 FORGPREP_NEXT                    R18
      150 GETIMPORT                        R23 K54 [string.find]
      152 GETTABLEKS                       R24 R22 K18 ["name"]
      154 NAMECALL                         R24 R24 K55 ["lower"]
      156 CALL                             R24 1 1
      157 GETTABLEKS                       R25 R0 K8 ["state"]
      159 GETTABLEKS                       R25 R25 K56 ["searchTerm"]
      161 NAMECALL                         R25 R25 K55 ["lower"]
      163 CALL                             R25 1 -1
      164 CALL                             R23 -1 1
      165 JUMPIFNOT                        R23 ; [+47]
      166 GETUPVAL                         R23 2
      167 GETTABLEKS                       R23 R23 K26 ["createElement"]
      169 GETUPVAL                         R24 3
      170 DUPTABLE                         R25 K63 [{["Name"], ["Id"], ["LayoutOrder"], ["Selected"], ["LastItem"] = False, ["OnActivated"]}]
      171 GETTABLEKS                       R26 R22 K18 ["name"]
      173 SETTABLEKS                       R26 R25 K57 ["Name"]
      175 GETTABLEKS                       R26 R22 K16 ["placeId"]
      177 SETTABLEKS                       R26 R25 K58 ["Id"]
      179 LENGTH                           R27 R17
      180 ADDK                             R26 R27 K64 [1]
      181 SETTABLEKS                       R26 R25 K39 ["LayoutOrder"]
      183 LOADB                            R26 0
      184 GETTABLEKS                       R27 R0 K8 ["state"]
      186 GETTABLEKS                       R27 R27 K15 ["selectedPlace"]
      188 JUMPIFEQKNIL                     R27 ; [+13]
      190 GETTABLEKS                       R27 R0 K8 ["state"]
      192 GETTABLEKS                       R27 R27 K15 ["selectedPlace"]
      194 GETTABLEKS                       R27 R27 K16 ["placeId"]
      196 GETTABLEKS                       R28 R22 K16 ["placeId"]
      198 JUMPIFEQ                         R27 R28 ; [+2]
      200 LOADB                            R26 0 +1
      201 LOADB                            R26 1
      202 SETTABLEKS                       R26 R25 K59 ["Selected"]
      204 NEWCLOSURE                       R26 P0
      205 CAPTURE                          VAL R0
      206 CAPTURE                          VAL R22
      207 SETTABLEKS                       R26 R25 K62 ["OnActivated"]
      209 CALL                             R23 2 1
      210 LENGTH                           R25 R17
      211 ADDK                             R24 R25 K64 [1]
      212 SETTABLE                         R23 R17 R24
      213 FORGLOOP                         R18 2 ; [-64]
      215 LOADN                            R18 0
      216 GETUPVAL                         R19 2
      217 GETTABLEKS                       R19 R19 K26 ["createElement"]
      219 GETUPVAL                         R20 3
      220 DUPTABLE                         R21 K65 [{["Name"], ["LayoutOrder"] = 1, ["Selected"], ["OnActivated"]}]
      221 LOADK                            R24 K66 ["Button"]
      222 LOADK                            R25 K67 ["AddNewPlaceToGame"]
      223 NAMECALL                         R22 R3 K22 ["getText"]
      225 CALL                             R22 3 1
      226 SETTABLEKS                       R22 R21 K57 ["Name"]
      228 SETTABLEKS                       R13 R21 K59 ["Selected"]
      230 NEWCLOSURE                       R22 P1
      231 CAPTURE                          VAL R0
      232 CAPTURE                          VAL R16
      233 SETTABLEKS                       R22 R21 K62 ["OnActivated"]
      235 CALL                             R19 2 1
      236 SETTABLE                         R19 R17 R18
      237 JUMPIFNOT                        R13 ; [+2]
      238 LOADK                            R18 K68 ["Create"]
      239 JUMP                             ; [+1]
      240 LOADK                            R18 K69 ["Overwrite"]
      241 LOADN                            R19 200
      242 JUMPIFNOT                        R17 ; [+7]
      243 LENGTH                           R22 R17
      244 MULK                             R21 R22 K70 [80]
      245 FASTCALL1                        MATH_CEIL R21 ; [+2]
      246 GETIMPORT                        R20 K73 [math.ceil]
      248 CALL                             R20 1 1
      249 JUMPIF                           R20 ; [+1]
      250 LOADN                            R20 200
      251 MOVE                             R19 R20
      252 LOADN                            R20 560
      253 JUMPIFNOTLT                      R19 R20 ; [+6]
      255 JUMPIFNOT                        R5 ; [+4]
      256 MOVE                             R20 R11
      257 MOVE                             R21 R7
      258 MOVE                             R22 R5
      259 CALL                             R20 2 0
      260 GETUPVAL                         R20 2
      261 GETTABLEKS                       R20 R20 K26 ["createElement"]
      263 LOADK                            R21 K74 ["Frame"]
      264 DUPTABLE                         R22 K78 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      265 GETIMPORT                        R23 K81 [UDim2.fromScale]
      267 LOADN                            R24 1
      268 LOADN                            R25 1
      269 CALL                             R23 2 1
      270 SETTABLEKS                       R23 R22 K75 ["Size"]
      272 GETTABLEKS                       R23 R2 K82 ["backgroundColor"]
      274 SETTABLEKS                       R23 R22 K76 ["BackgroundColor3"]
      276 DUPTABLE                         R23 K94 [{"Back", "Sep1", "Header", "Warning17PlusFrame", "WarningDataSharingFrame", "SearchBar", "MainContentsSuccess", "MainContentsQuerying", "MainContentsFailed", "Footer", "BranchOverwriteWarningDialog"}]
      277 GETUPVAL                         R24 2
      278 GETTABLEKS                       R24 R24 K26 ["createElement"]
      280 LOADK                            R25 K95 ["ImageButton"]
      281 NEWTABLE                         R26 8 0
      283 GETTABLEKS                       R27 R2 K96 ["icons"]
      285 GETTABLEKS                       R27 R27 K97 ["backArrow"]
      287 SETTABLEKS                       R27 R26 K98 ["Image"]
      289 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      291 LOADN                            R28 20
      292 LOADN                            R29 20
      293 CALL                             R27 2 1
      294 SETTABLEKS                       R27 R26 K75 ["Size"]
      296 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      298 LOADN                            R28 30
      299 LOADN                            R29 10
      300 CALL                             R27 2 1
      301 SETTABLEKS                       R27 R26 K101 ["Position"]
      303 LOADN                            R27 0
      304 SETTABLEKS                       R27 R26 K102 ["Style"]
      306 LOADN                            R27 0
      307 SETTABLEKS                       R27 R26 K77 ["BorderSizePixel"]
      309 LOADN                            R27 1
      310 SETTABLEKS                       R27 R26 K103 ["BackgroundTransparency"]
      312 GETUPVAL                         R27 2
      313 GETTABLEKS                       R27 R27 K104 ["Event"]
      315 GETTABLEKS                       R27 R27 K105 ["Activated"]
      317 NEWCLOSURE                       R28 P2
      318 CAPTURE                          VAL R12
      319 SETTABLE                         R28 R26 R27
      320 CALL                             R24 2 1
      321 SETTABLEKS                       R24 R23 K83 ["Back"]
      323 GETUPVAL                         R24 2
      324 GETTABLEKS                       R24 R24 K26 ["createElement"]
      326 GETUPVAL                         R25 4
      327 DUPTABLE                         R26 K106 [{"Position"}]
      328 GETIMPORT                        R27 K107 [UDim2.new]
      330 LOADK                            R28 K108 [0.5]
      331 LOADN                            R29 0
      332 LOADN                            R30 0
      333 LOADN                            R31 50
      334 CALL                             R27 4 1
      335 SETTABLEKS                       R27 R26 K101 ["Position"]
      337 CALL                             R24 2 1
      338 SETTABLEKS                       R24 R23 K84 ["Sep1"]
      340 GETUPVAL                         R24 2
      341 GETTABLEKS                       R24 R24 K26 ["createElement"]
      343 LOADK                            R25 K109 ["TextLabel"]
      344 DUPTABLE                         R26 K116 [{["Text"], ["Position"], ["TextXAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"]}]
      345 SETTABLEKS                       R15 R26 K110 ["Text"]
      347 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      349 LOADN                            R28 30
      350 LOADN                            R29 80
      351 CALL                             R27 2 1
      352 SETTABLEKS                       R27 R26 K101 ["Position"]
      354 GETIMPORT                        R27 K118 [Enum.TextXAlignment.Left]
      356 SETTABLEKS                       R27 R26 K111 ["TextXAlignment"]
      358 GETTABLEKS                       R27 R2 K119 ["header"]
      360 GETTABLEKS                       R27 R27 K120 ["font"]
      362 SETTABLEKS                       R27 R26 K114 ["Font"]
      364 GETTABLEKS                       R27 R2 K121 ["textColor"]
      366 SETTABLEKS                       R27 R26 K115 ["TextColor3"]
      368 CALL                             R24 2 1
      369 SETTABLEKS                       R24 R23 K85 ["Header"]
      371 JUMPIFNOT                        R10 ; [+106]
      372 GETUPVAL                         R24 2
      373 GETTABLEKS                       R24 R24 K26 ["createElement"]
      375 LOADK                            R25 K74 ["Frame"]
      376 DUPTABLE                         R26 K122 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      377 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      379 LOADN                            R28 30
      380 LOADN                            R29 105
      381 CALL                             R27 2 1
      382 SETTABLEKS                       R27 R26 K101 ["Position"]
      384 GETIMPORT                        R27 K107 [UDim2.new]
      386 LOADN                            R28 1
      387 LOADN                            R29 -60
      388 LOADN                            R30 0
      389 LOADN                            R31 40
      390 CALL                             R27 4 1
      391 SETTABLEKS                       R27 R26 K75 ["Size"]
      393 DUPTABLE                         R27 K125 [{"WarningIcon", "WarningText"}]
      394 GETUPVAL                         R28 2
      395 GETTABLEKS                       R28 R28 K26 ["createElement"]
      397 LOADK                            R29 K126 ["ImageLabel"]
      398 DUPTABLE                         R30 K128 [{["Size"], ["Position"], ["AnchorPoint"], ["Image"], ["BackgroundTransparency"] = 1}]
      399 GETIMPORT                        R31 K100 [UDim2.fromOffset]
      401 LOADN                            R32 20
      402 LOADN                            R33 20
      403 CALL                             R31 2 1
      404 SETTABLEKS                       R31 R30 K75 ["Size"]
      406 GETIMPORT                        R31 K100 [UDim2.fromOffset]
      408 LOADN                            R32 0
      409 LOADN                            R33 10
      410 CALL                             R31 2 1
      411 SETTABLEKS                       R31 R30 K101 ["Position"]
      413 GETIMPORT                        R31 K130 [Vector2.new]
      415 LOADN                            R32 0
      416 LOADK                            R33 K108 [0.5]
      417 CALL                             R31 2 1
      418 SETTABLEKS                       R31 R30 K127 ["AnchorPoint"]
      420 GETTABLEKS                       R31 R2 K96 ["icons"]
      422 GETTABLEKS                       R31 R31 K131 ["warning"]
      424 SETTABLEKS                       R31 R30 K98 ["Image"]
      426 CALL                             R28 2 1
      427 SETTABLEKS                       R28 R27 K123 ["WarningIcon"]
      429 GETUPVAL                         R28 2
      430 GETTABLEKS                       R28 R28 K26 ["createElement"]
      432 LOADK                            R29 K109 ["TextLabel"]
      433 DUPTABLE                         R30 K135 [{["Position"], ["Size"], ["Text"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"], ["TextWrapped"] = True}]
      434 GETIMPORT                        R31 K100 [UDim2.fromOffset]
      436 LOADN                            R32 25
      437 LOADN                            R33 0
      438 CALL                             R31 2 1
      439 SETTABLEKS                       R31 R30 K101 ["Position"]
      441 GETIMPORT                        R31 K81 [UDim2.fromScale]
      443 LOADN                            R32 1
      444 LOADN                            R33 1
      445 CALL                             R31 2 1
      446 SETTABLEKS                       R31 R30 K75 ["Size"]
      448 LOADK                            R33 K20 ["ScreenHeader"]
      449 LOADK                            R34 K136 ["RestrictedContentWarning"]
      450 NAMECALL                         R31 R3 K22 ["getText"]
      452 CALL                             R31 3 1
      453 SETTABLEKS                       R31 R30 K110 ["Text"]
      455 GETIMPORT                        R31 K118 [Enum.TextXAlignment.Left]
      457 SETTABLEKS                       R31 R30 K111 ["TextXAlignment"]
      459 GETIMPORT                        R31 K137 [Enum.TextYAlignment.Top]
      461 SETTABLEKS                       R31 R30 K132 ["TextYAlignment"]
      463 GETTABLEKS                       R31 R2 K119 ["header"]
      465 GETTABLEKS                       R31 R31 K120 ["font"]
      467 SETTABLEKS                       R31 R30 K114 ["Font"]
      469 GETTABLEKS                       R31 R2 K138 ["warningTextColor"]
      471 SETTABLEKS                       R31 R30 K115 ["TextColor3"]
      473 CALL                             R28 2 1
      474 SETTABLEKS                       R28 R27 K124 ["WarningText"]
      476 CALL                             R24 3 1
      477 JUMP                             ; [+1]
      478 LOADNIL                          R24
      479 SETTABLEKS                       R24 R23 K86 ["Warning17PlusFrame"]
      481 GETUPVAL                         R25 5
      482 CALL                             R25 0 1
      483 JUMPIFNOT                        R25 ; [+174]
      484 GETIMPORT                        R25 K140 [game]
      486 GETTABLEKS                       R25 R25 K141 ["GameId"]
      488 JUMPIFEQKN                       R25 K17 [0] ; [+169]
      490 GETUPVAL                         R24 2
      491 GETTABLEKS                       R24 R24 K26 ["createElement"]
      493 GETUPVAL                         R25 6
      494 DUPTABLE                         R26 K146 [{["Position"], ["BackgroundTransparency"] = 1, ["Size"], ["AutomaticSize"], ["Layout"], ["VerticalAlignment"], ["HorizontalAlignment"], ["Spacing"] = 10}]
      495 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      497 LOADN                            R28 30
      498 LOADN                            R29 125
      499 CALL                             R27 2 1
      500 SETTABLEKS                       R27 R26 K101 ["Position"]
      502 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      504 LOADN                            R28 800
      505 LOADN                            R29 50
      506 CALL                             R27 2 1
      507 SETTABLEKS                       R27 R26 K75 ["Size"]
      509 GETIMPORT                        R27 K148 [Enum.AutomaticSize.Y]
      511 SETTABLEKS                       R27 R26 K142 ["AutomaticSize"]
      513 GETIMPORT                        R27 K150 [Enum.FillDirection.Horizontal]
      515 SETTABLEKS                       R27 R26 K143 ["Layout"]
      517 GETIMPORT                        R27 K37 [Enum.VerticalAlignment.Top]
      519 SETTABLEKS                       R27 R26 K35 ["VerticalAlignment"]
      521 GETIMPORT                        R27 K151 [Enum.HorizontalAlignment.Left]
      523 SETTABLEKS                       R27 R26 K32 ["HorizontalAlignment"]
      525 DUPTABLE                         R27 K153 [{"WarningIcon", "Warning"}]
      526 GETUPVAL                         R28 2
      527 GETTABLEKS                       R28 R28 K26 ["createElement"]
      529 LOADK                            R29 K126 ["ImageLabel"]
      530 DUPTABLE                         R30 K154 [{["Size"], ["AnchorPoint"], ["Image"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      531 GETIMPORT                        R31 K100 [UDim2.fromOffset]
      533 LOADN                            R32 20
      534 LOADN                            R33 20
      535 CALL                             R31 2 1
      536 SETTABLEKS                       R31 R30 K75 ["Size"]
      538 GETIMPORT                        R31 K130 [Vector2.new]
      540 LOADN                            R32 0
      541 LOADK                            R33 K108 [0.5]
      542 CALL                             R31 2 1
      543 SETTABLEKS                       R31 R30 K127 ["AnchorPoint"]
      545 GETTABLEKS                       R31 R2 K96 ["icons"]
      547 GETTABLEKS                       R31 R31 K131 ["warning"]
      549 SETTABLEKS                       R31 R30 K98 ["Image"]
      551 CALL                             R28 2 1
      552 SETTABLEKS                       R28 R27 K123 ["WarningIcon"]
      554 GETUPVAL                         R28 2
      555 GETTABLEKS                       R28 R28 K26 ["createElement"]
      557 GETUPVAL                         R29 6
      558 DUPTABLE                         R30 K156 [{["BackgroundTransparency"] = 1, ["Layout"], ["HorizontalAlignment"], ["Spacing"] = 10, ["LayoutOrder"] = 2}]
      559 GETIMPORT                        R31 K31 [Enum.FillDirection.Vertical]
      561 SETTABLEKS                       R31 R30 K143 ["Layout"]
      563 GETIMPORT                        R31 K151 [Enum.HorizontalAlignment.Left]
      565 SETTABLEKS                       R31 R30 K32 ["HorizontalAlignment"]
      567 DUPTABLE                         R31 K158 [{"WarningText", "WarningLink"}]
      568 GETUPVAL                         R32 2
      569 GETTABLEKS                       R32 R32 K26 ["createElement"]
      571 LOADK                            R33 K109 ["TextLabel"]
      572 DUPTABLE                         R34 K159 [{["Text"], ["TextXAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"], ["LayoutOrder"] = 1}]
      573 LOADK                            R37 K160 ["DataSharing"]
      574 LOADK                            R38 K161 ["ChoosePlaceWarning"]
      575 NAMECALL                         R35 R3 K22 ["getText"]
      577 CALL                             R35 3 1
      578 SETTABLEKS                       R35 R34 K110 ["Text"]
      580 GETIMPORT                        R35 K118 [Enum.TextXAlignment.Left]
      582 SETTABLEKS                       R35 R34 K111 ["TextXAlignment"]
      584 GETTABLEKS                       R35 R2 K119 ["header"]
      586 GETTABLEKS                       R35 R35 K120 ["font"]
      588 SETTABLEKS                       R35 R34 K114 ["Font"]
      590 GETTABLEKS                       R35 R2 K138 ["warningTextColor"]
      592 SETTABLEKS                       R35 R34 K115 ["TextColor3"]
      594 CALL                             R32 2 1
      595 SETTABLEKS                       R32 R31 K124 ["WarningText"]
      597 GETUPVAL                         R32 2
      598 GETTABLEKS                       R32 R32 K26 ["createElement"]
      600 GETUPVAL                         R33 7
      601 DUPTABLE                         R34 K164 [{["Text"], ["TextProps"], ["LinkMap"], ["HorizontalAlignment"], ["LayoutOrder"] = 2}]
      602 LOADK                            R37 K160 ["DataSharing"]
      603 LOADK                            R38 K165 ["ChoosePlaceWarning2"]
      604 NAMECALL                         R35 R3 K22 ["getText"]
      606 CALL                             R35 3 1
      607 SETTABLEKS                       R35 R34 K110 ["Text"]
      609 DUPTABLE                         R35 K167 [{["Font"], ["TextSize"] = 20, ["TextXAlignment"], ["TextColor"]}]
      610 GETTABLEKS                       R36 R2 K119 ["header"]
      612 GETTABLEKS                       R36 R36 K120 ["font"]
      614 SETTABLEKS                       R36 R35 K114 ["Font"]
      616 GETIMPORT                        R36 K118 [Enum.TextXAlignment.Left]
      618 SETTABLEKS                       R36 R35 K111 ["TextXAlignment"]
      620 GETTABLEKS                       R36 R2 K138 ["warningTextColor"]
      622 SETTABLEKS                       R36 R35 K166 ["TextColor"]
      624 SETTABLEKS                       R35 R34 K162 ["TextProps"]
      626 NEWTABLE                         R35 1 0
      628 DUPTABLE                         R36 K170 [{"LinkText", "LinkCallback"}]
      629 LOADK                            R39 K160 ["DataSharing"]
      630 LOADK                            R40 K171 ["SettingsPage"]
      631 NAMECALL                         R37 R3 K22 ["getText"]
      633 CALL                             R37 3 1
      634 SETTABLEKS                       R37 R36 K168 ["LinkText"]
      636 DUPCLOSURE                       R37 K172 [PROTO_16]
      637 CAPTURE                          UPVAL U8
      638 CAPTURE                          UPVAL U9
      639 CAPTURE                          UPVAL U10
      640 SETTABLEKS                       R37 R36 K169 ["LinkCallback"]
      642 SETTABLEKS                       R36 R35 K173 ["[hereLink]"]
      644 SETTABLEKS                       R35 R34 K163 ["LinkMap"]
      646 GETIMPORT                        R35 K151 [Enum.HorizontalAlignment.Left]
      648 SETTABLEKS                       R35 R34 K32 ["HorizontalAlignment"]
      650 CALL                             R32 2 1
      651 SETTABLEKS                       R32 R31 K157 ["WarningLink"]
      653 CALL                             R28 3 1
      654 SETTABLEKS                       R28 R27 K152 ["Warning"]
      656 CALL                             R24 3 1
      657 JUMP                             ; [+1]
      658 LOADNIL                          R24
      659 SETTABLEKS                       R24 R23 K87 ["WarningDataSharingFrame"]
      661 GETUPVAL                         R24 2
      662 GETTABLEKS                       R24 R24 K26 ["createElement"]
      664 LOADK                            R25 K74 ["Frame"]
      665 DUPTABLE                         R26 K122 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      666 GETIMPORT                        R27 K107 [UDim2.new]
      668 LOADK                            R28 K174 [0.7]
      669 LOADN                            R29 4
      670 LOADN                            R30 0
      671 LOADN                            R31 62
      672 CALL                             R27 4 1
      673 SETTABLEKS                       R27 R26 K101 ["Position"]
      675 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      677 GETTABLEKS                       R29 R2 K175 ["DROPDOWN_WIDTH"]
      679 ADDK                             R28 R29 K113 [20]
      680 GETTABLEKS                       R29 R2 K176 ["DROPDOWN_HEIGHT"]
      682 CALL                             R27 2 1
      683 SETTABLEKS                       R27 R26 K75 ["Size"]
      685 NEWTABLE                         R27 0 1
      687 GETUPVAL                         R28 2
      688 GETTABLEKS                       R28 R28 K26 ["createElement"]
      690 GETUPVAL                         R29 11
      691 DUPTABLE                         R30 K181 [{["Size"], ["ShowSearchIcon"] = True, ["ShowSearchButton"] = False, ["IncrementalTextSearch"] = True, ["OnSearchRequested"]}]
      692 GETIMPORT                        R31 K81 [UDim2.fromScale]
      694 LOADK                            R32 K174 [0.7]
      695 LOADN                            R33 1
      696 CALL                             R31 2 1
      697 SETTABLEKS                       R31 R30 K75 ["Size"]
      699 GETTABLEKS                       R31 R0 K180 ["OnSearchRequested"]
      701 SETTABLEKS                       R31 R30 K180 ["OnSearchRequested"]
      703 CALL                             R28 2 -1
      704 SETLIST                          R27 R28 -1 [1]
      706 CALL                             R24 3 1
      707 SETTABLEKS                       R24 R23 K88 ["SearchBar"]
      709 LOADB                            R24 0
      710 GETTABLEKS                       R25 R1 K47 ["PlacesQueryState"]
      712 GETUPVAL                         R26 0
      713 GETTABLEKS                       R26 R26 K48 ["QUERY_STATE"]
      715 GETTABLEKS                       R26 R26 K49 ["QUERY_STATE_SUCCESS"]
      717 JUMPIFNOTEQ                      R25 R26 ; [+41]
      719 GETUPVAL                         R24 2
      720 GETTABLEKS                       R24 R24 K26 ["createElement"]
      722 GETUPVAL                         R25 12
      723 DUPTABLE                         R26 K186 [{["AutomaticCanvasSize"], ["Size"], ["Position"], ["NextPageRequestDistance"] = 100, ["NextPageFunc"]}]
      724 GETIMPORT                        R27 K148 [Enum.AutomaticSize.Y]
      726 SETTABLEKS                       R27 R26 K182 ["AutomaticCanvasSize"]
      728 GETIMPORT                        R27 K107 [UDim2.new]
      730 LOADN                            R28 1
      731 LOADN                            R29 0
      732 LOADK                            R30 K108 [0.5]
      733 GETTABLEKS                       R32 R2 K187 ["FOOTER_HEIGHT"]
      735 MULK                             R31 R32 K155 [2]
      736 CALL                             R27 4 1
      737 SETTABLEKS                       R27 R26 K75 ["Size"]
      739 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      741 LOADN                            R28 0
      742 GETUPVAL                         R30 5
      743 CALL                             R30 0 1
      744 JUMPIFNOT                        R30 ; [+2]
      745 LOADN                            R29 175
      746 JUMP                             ; [+1]
      747 LOADN                            R29 135
      748 CALL                             R27 2 1
      749 SETTABLEKS                       R27 R26 K101 ["Position"]
      751 NEWCLOSURE                       R27 P4
      752 CAPTURE                          VAL R5
      753 CAPTURE                          VAL R11
      754 CAPTURE                          VAL R7
      755 SETTABLEKS                       R27 R26 K185 ["NextPageFunc"]
      757 MOVE                             R27 R17
      758 CALL                             R24 3 1
      759 SETTABLEKS                       R24 R23 K89 ["MainContentsSuccess"]
      761 LOADB                            R24 0
      762 GETTABLEKS                       R25 R1 K47 ["PlacesQueryState"]
      764 GETUPVAL                         R26 0
      765 GETTABLEKS                       R26 R26 K48 ["QUERY_STATE"]
      767 GETTABLEKS                       R26 R26 K188 ["QUERY_STATE_QUERYING"]
      769 JUMPIFNOTEQ                      R25 R26 ; [+51]
      771 GETUPVAL                         R24 2
      772 GETTABLEKS                       R24 R24 K26 ["createElement"]
      774 LOADK                            R25 K74 ["Frame"]
      775 DUPTABLE                         R26 K189 [{"Position", "Size", "BackgroundColor3"}]
      776 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      778 LOADN                            R28 30
      779 LOADN                            R29 115
      780 CALL                             R27 2 1
      781 SETTABLEKS                       R27 R26 K101 ["Position"]
      783 GETIMPORT                        R27 K81 [UDim2.fromScale]
      785 LOADK                            R28 K190 [0.95]
      786 LOADK                            R29 K174 [0.7]
      787 CALL                             R27 2 1
      788 SETTABLEKS                       R27 R26 K75 ["Size"]
      790 GETTABLEKS                       R27 R2 K82 ["backgroundColor"]
      792 SETTABLEKS                       R27 R26 K76 ["BackgroundColor3"]
      794 NEWTABLE                         R27 0 1
      796 GETUPVAL                         R28 2
      797 GETTABLEKS                       R28 R28 K26 ["createElement"]
      799 GETUPVAL                         R29 13
      800 DUPTABLE                         R30 K191 [{"Position", "Size"}]
      801 GETIMPORT                        R31 K107 [UDim2.new]
      803 LOADK                            R32 K108 [0.5]
      804 LOADN                            R33 -100
      805 LOADN                            R34 0
      806 LOADN                            R35 115
      807 CALL                             R31 4 1
      808 SETTABLEKS                       R31 R30 K101 ["Position"]
      810 GETIMPORT                        R31 K100 [UDim2.fromOffset]
      812 LOADN                            R32 200
      813 LOADN                            R33 50
      814 CALL                             R31 2 1
      815 SETTABLEKS                       R31 R30 K75 ["Size"]
      817 CALL                             R28 2 -1
      818 SETLIST                          R27 R28 -1 [1]
      820 CALL                             R24 3 1
      821 SETTABLEKS                       R24 R23 K90 ["MainContentsQuerying"]
      823 LOADB                            R24 0
      824 GETTABLEKS                       R25 R1 K47 ["PlacesQueryState"]
      826 GETUPVAL                         R26 0
      827 GETTABLEKS                       R26 R26 K48 ["QUERY_STATE"]
      829 GETTABLEKS                       R26 R26 K192 ["QUERY_STATE_FAILED"]
      831 JUMPIFNOTEQ                      R25 R26 ; [+108]
      833 GETUPVAL                         R24 2
      834 GETTABLEKS                       R24 R24 K26 ["createElement"]
      836 LOADK                            R25 K74 ["Frame"]
      837 DUPTABLE                         R26 K189 [{"Position", "Size", "BackgroundColor3"}]
      838 GETIMPORT                        R27 K100 [UDim2.fromOffset]
      840 LOADN                            R28 30
      841 LOADN                            R29 115
      842 CALL                             R27 2 1
      843 SETTABLEKS                       R27 R26 K101 ["Position"]
      845 GETIMPORT                        R27 K81 [UDim2.fromScale]
      847 LOADK                            R28 K190 [0.95]
      848 LOADK                            R29 K174 [0.7]
      849 CALL                             R27 2 1
      850 SETTABLEKS                       R27 R26 K75 ["Size"]
      852 GETTABLEKS                       R27 R2 K82 ["backgroundColor"]
      854 SETTABLEKS                       R27 R26 K76 ["BackgroundColor3"]
      856 NEWTABLE                         R27 0 2
      858 GETUPVAL                         R28 2
      859 GETTABLEKS                       R28 R28 K26 ["createElement"]
      861 LOADK                            R29 K109 ["TextLabel"]
      862 DUPTABLE                         R30 K194 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      863 LOADK                            R33 K23 ["General"]
      864 LOADK                            R34 K195 ["FetchFailed"]
      865 NAMECALL                         R31 R3 K22 ["getText"]
      867 CALL                             R31 3 1
      868 SETTABLEKS                       R31 R30 K110 ["Text"]
      870 GETIMPORT                        R31 K107 [UDim2.new]
      872 LOADK                            R32 K108 [0.5]
      873 LOADN                            R33 0
      874 LOADN                            R34 0
      875 LOADN                            R35 50
      876 CALL                             R31 4 1
      877 SETTABLEKS                       R31 R30 K101 ["Position"]
      879 GETIMPORT                        R31 K196 [Enum.TextXAlignment.Center]
      881 SETTABLEKS                       R31 R30 K111 ["TextXAlignment"]
      883 GETTABLEKS                       R31 R2 K197 ["failText"]
      885 GETTABLEKS                       R31 R31 K198 ["text"]
      887 SETTABLEKS                       R31 R30 K115 ["TextColor3"]
      889 GETTABLEKS                       R31 R2 K197 ["failText"]
      891 GETTABLEKS                       R31 R31 K120 ["font"]
      893 SETTABLEKS                       R31 R30 K114 ["Font"]
      895 CALL                             R28 2 1
      896 GETUPVAL                         R29 2
      897 GETTABLEKS                       R29 R29 K26 ["createElement"]
      899 GETUPVAL                         R30 14
      900 DUPTABLE                         R31 K201 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round", ["Text"]}]
      901 GETIMPORT                        R32 K130 [Vector2.new]
      903 LOADK                            R33 K108 [0.5]
      904 LOADK                            R34 K108 [0.5]
      905 CALL                             R32 2 1
      906 SETTABLEKS                       R32 R31 K127 ["AnchorPoint"]
      908 NEWCLOSURE                       R32 P5
      909 CAPTURE                          VAL R11
      910 CAPTURE                          VAL R7
      911 SETTABLEKS                       R32 R31 K199 ["OnClick"]
      913 GETIMPORT                        R32 K107 [UDim2.new]
      915 LOADK                            R33 K108 [0.5]
      916 LOADN                            R34 0
      917 LOADN                            R35 0
      918 LOADN                            R36 100
      919 CALL                             R32 4 1
      920 SETTABLEKS                       R32 R31 K101 ["Position"]
      922 GETIMPORT                        R32 K100 [UDim2.fromOffset]
      924 LOADN                            R33 150
      925 LOADN                            R34 75
      926 CALL                             R32 2 1
      927 SETTABLEKS                       R32 R31 K75 ["Size"]
      929 LOADK                            R34 K66 ["Button"]
      930 LOADK                            R35 K202 ["Retry"]
      931 NAMECALL                         R32 R3 K22 ["getText"]
      933 CALL                             R32 3 1
      934 SETTABLEKS                       R32 R31 K110 ["Text"]
      936 CALL                             R29 2 -1
      937 SETLIST                          R27 R28 -1 [1]
      939 CALL                             R24 3 1
      940 SETTABLEKS                       R24 R23 K91 ["MainContentsFailed"]
      942 GETUPVAL                         R24 2
      943 GETTABLEKS                       R24 R24 K26 ["createElement"]
      945 GETUPVAL                         R25 15
      946 DUPTABLE                         R26 K204 [{"MainButton", "OnClose"}]
      947 DUPTABLE                         R27 K206 [{"Name", "Active", "OnActivated"}]
      948 SETTABLEKS                       R18 R27 K57 ["Name"]
      950 MOVE                             R28 R7
      951 JUMPIFNOT                        R28 ; [+19]
      952 LOADB                            R28 0
      953 GETTABLEKS                       R29 R0 K8 ["state"]
      955 GETTABLEKS                       R29 R29 K15 ["selectedPlace"]
      957 JUMPIFEQKNIL                     R29 ; [+13]
      959 NOT                              R28 R8
      960 JUMPIFNOT                        R28 ; [+10]
      961 GETTABLEKS                       R29 R0 K8 ["state"]
      963 GETTABLEKS                       R29 R29 K207 ["checkingBranch"]
      965 NOT                              R28 R29
      966 JUMPIFNOT                        R28 ; [+4]
      967 JUMPIFEQKNIL                     R9 ; [+2]
      969 LOADB                            R28 0 +1
      970 LOADB                            R28 1
      971 SETTABLEKS                       R28 R27 K205 ["Active"]
      973 NEWCLOSURE                       R28 P6
      974 CAPTURE                          VAL R0
      975 CAPTURE                          UPVAL U16
      976 SETTABLEKS                       R28 R27 K62 ["OnActivated"]
      978 SETTABLEKS                       R27 R26 K203 ["MainButton"]
      980 SETTABLEKS                       R4 R26 K3 ["OnClose"]
      982 CALL                             R24 2 1
      983 SETTABLEKS                       R24 R23 K92 ["Footer"]
      985 JUMPIFNOT                        R9 ; [+17]
      986 GETUPVAL                         R24 2
      987 GETTABLEKS                       R24 R24 K26 ["createElement"]
      989 GETUPVAL                         R25 17
      990 DUPTABLE                         R26 K210 [{"Warning", "OnConfirm", "OnDismiss"}]
      991 SETTABLEKS                       R9 R26 K152 ["Warning"]
      993 NEWCLOSURE                       R27 P7
      994 CAPTURE                          VAL R0
      995 SETTABLEKS                       R27 R26 K208 ["OnConfirm"]
      997 NEWCLOSURE                       R27 P8
      998 CAPTURE                          VAL R0
      999 SETTABLEKS                       R27 R26 K209 ["OnDismiss"]
     1001 CALL                             R24 2 1
     1002 JUMP                             ; [+1]
     1003 LOADNIL                          R24
     1004 SETTABLEKS                       R24 R23 K93 ["BranchOverwriteWarningDialog"]
     1006 CALL                             R20 3 -1
     1007 RETURN                           R20 -1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["cancelBranchCheck"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 0
        5 DUPTABLE                         R2 K2 [{"selectedPlace"}]
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K1 ["selectedPlace"]
        9 NAMECALL                         R0 R0 K3 ["setState"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["cancelBranchCheck"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 0
        5 DUPTABLE                         R2 K2 [{"selectedPlace"}]
        6 DUPTABLE                         R3 K6 [{["placeId"] = 0, ["name"]}]
        7 GETUPVAL                         R4 1
        8 SETTABLEKS                       R4 R3 K5 ["name"]
       10 SETTABLEKS                       R3 R2 K1 ["selectedPlace"]
       12 NAMECALL                         R0 R0 K7 ["setState"]
       14 CALL                             R0 2 0
       15 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"rootHeight"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["Y"]
        6 SETTABLEKS                       R4 R3 K0 ["rootHeight"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"headerHeight"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["Y"]
        6 SETTABLEKS                       R4 R3 K0 ["headerHeight"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["BuildRobloxUrl"]
        3 LOADK                            R1 K1 ["create"]
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 -1
        6 CALL                             R0 -1 1
        7 GETUPVAL                         R1 2
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K2 ["OpenBrowserWindow"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETUPVAL                         R2 0
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["state"]
        3 GETTABLEKS                       R0 R0 K1 ["selectedPlace"]
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+10]
        8 GETTABLEKS                       R1 R0 K2 ["placeId"]
       10 JUMPIFEQKN                       R1 K3 [0] ; [+7]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K4 ["overwritePlace"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K5 ["publishPlace"]
       21 MOVE                             R2 R0
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["confirmBranchOverwrite"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["dismissBranchOverwrite"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+4]
        3 NAMECALL                         R1 R0 K0 ["renderLegacy"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETTABLEKS                       R1 R0 K1 ["props"]
        9 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       11 GETTABLEKS                       R3 R1 K3 ["Localization"]
       13 GETTABLEKS                       R4 R1 K4 ["OnClose"]
       15 GETTABLEKS                       R5 R1 K5 ["NextPageCursor"]
       17 GETTABLEKS                       R6 R1 K6 ["Places"]
       19 GETTABLEKS                       R7 R1 K7 ["ParentGame"]
       21 GETTABLEKS                       R8 R1 K8 ["IsPublishing"]
       23 GETTABLEKS                       R9 R0 K9 ["state"]
       25 GETTABLEKS                       R9 R9 K10 ["branchWarning"]
       27 GETTABLEKS                       R10 R1 K11 ["SourceGameMinAge"]
       29 JUMPIFNOT                        R10 ; [+24]
       30 LOADB                            R10 0
       31 GETTABLEKS                       R11 R1 K11 ["SourceGameMinAge"]
       33 GETUPVAL                         R12 1
       34 GETTABLEKS                       R12 R12 K12 ["MINIMUM_AGE"]
       36 JUMPIFNOTLE                      R12 R11 ; [+17]
       38 GETTABLEKS                       R10 R1 K7 ["ParentGame"]
       40 GETTABLEKS                       R10 R10 K13 ["minimumAge"]
       42 JUMPIFNOT                        R10 ; [+11]
       43 GETTABLEKS                       R11 R1 K7 ["ParentGame"]
       45 GETTABLEKS                       R11 R11 K13 ["minimumAge"]
       47 GETUPVAL                         R12 1
       48 GETTABLEKS                       R12 R12 K12 ["MINIMUM_AGE"]
       50 JUMPIFLT                         R11 R12 ; [+2]
       52 LOADB                            R10 0 +1
       53 LOADB                            R10 1
       54 GETTABLEKS                       R11 R1 K14 ["DispatchLoadExistingPlaces"]
       56 GETTABLEKS                       R12 R1 K15 ["OpenChooseGamePage"]
       58 LOADB                            R13 0
       59 GETTABLEKS                       R14 R0 K9 ["state"]
       61 GETTABLEKS                       R14 R14 K16 ["selectedPlace"]
       63 JUMPIFEQKNIL                     R14 ; [+11]
       65 GETTABLEKS                       R14 R0 K9 ["state"]
       67 GETTABLEKS                       R14 R14 K16 ["selectedPlace"]
       69 GETTABLEKS                       R14 R14 K17 ["placeId"]
       71 JUMPIFEQKN                       R14 K18 [0] ; [+2]
       73 LOADB                            R13 0 +1
       74 LOADB                            R13 1
       75 JUMPIFNOT                        R7 ; [+3]
       76 GETTABLEKS                       R14 R7 K19 ["name"]
       78 JUMPIF                           R14 ; [+1]
       79 LOADK                            R14 K20 [""]
       80 LOADK                            R17 K21 ["ScreenHeader"]
       81 LOADK                            R18 K22 ["ChoosePlace"]
       82 NEWTABLE                         R19 0 1
       84 MOVE                             R20 R14
       85 SETLIST                          R19 R20 1 [1]
       87 NAMECALL                         R15 R3 K23 ["getText"]
       89 CALL                             R15 4 1
       90 GETUPVAL                         R17 2
       91 JUMPIFNOT                        R17 ; [+6]
       92 LOADK                            R18 K24 ["General"]
       93 LOADK                            R19 K25 ["UntitledExperience"]
       94 NAMECALL                         R16 R3 K23 ["getText"]
       96 CALL                             R16 3 1
       97 JUMP                             ; [+5]
       98 LOADK                            R18 K24 ["General"]
       99 LOADK                            R19 K26 ["UntitledGame"]
      100 NAMECALL                         R16 R3 K23 ["getText"]
      102 CALL                             R16 3 1
      103 NEWTABLE                         R17 0 1
      105 GETUPVAL                         R18 3
      106 GETTABLEKS                       R18 R18 K27 ["createElement"]
      108 LOADK                            R19 K28 ["UIListLayout"]
      109 NEWTABLE                         R20 8 0
      111 GETIMPORT                        R21 K32 [Enum.FillDirection.Vertical]
      113 SETTABLEKS                       R21 R20 K30 ["FillDirection"]
      115 GETIMPORT                        R21 K35 [Enum.HorizontalAlignment.Center]
      117 SETTABLEKS                       R21 R20 K33 ["HorizontalAlignment"]
      119 GETIMPORT                        R21 K38 [Enum.VerticalAlignment.Top]
      121 SETTABLEKS                       R21 R20 K36 ["VerticalAlignment"]
      123 GETIMPORT                        R21 K41 [Enum.SortOrder.LayoutOrder]
      125 SETTABLEKS                       R21 R20 K39 ["SortOrder"]
      127 GETIMPORT                        R21 K44 [UDim.new]
      129 LOADN                            R22 0
      130 LOADN                            R23 0
      131 CALL                             R21 2 1
      132 SETTABLEKS                       R21 R20 K45 ["Padding"]
      134 GETUPVAL                         R21 3
      135 GETTABLEKS                       R21 R21 K46 ["Ref"]
      137 GETTABLEKS                       R22 R0 K47 ["layoutRef"]
      139 SETTABLE                         R22 R20 R21
      140 CALL                             R18 2 -1
      141 SETLIST                          R17 R18 -1 [1]
      143 GETTABLEKS                       R18 R1 K48 ["PlacesQueryState"]
      145 GETUPVAL                         R19 1
      146 GETTABLEKS                       R19 R19 K49 ["QUERY_STATE"]
      148 GETTABLEKS                       R19 R19 K50 ["QUERY_STATE_SUCCESS"]
      150 JUMPIFNOTEQ                      R18 R19 ; [+95]
      152 GETIMPORT                        R18 K52 [pairs]
      154 MOVE                             R19 R6
      155 CALL                             R18 1 3
      156 FORGPREP_NEXT                    R18
      157 GETIMPORT                        R23 K55 [string.find]
      159 GETTABLEKS                       R24 R22 K19 ["name"]
      161 NAMECALL                         R24 R24 K56 ["lower"]
      163 CALL                             R24 1 1
      164 GETTABLEKS                       R25 R0 K9 ["state"]
      166 GETTABLEKS                       R25 R25 K57 ["searchTerm"]
      168 NAMECALL                         R25 R25 K56 ["lower"]
      170 CALL                             R25 1 1
      171 LOADN                            R26 1
      172 LOADB                            R27 1
      173 CALL                             R23 4 1
      174 JUMPIFNOT                        R23 ; [+47]
      175 GETUPVAL                         R23 3
      176 GETTABLEKS                       R23 R23 K27 ["createElement"]
      178 GETUPVAL                         R24 4
      179 DUPTABLE                         R25 K64 [{["Name"], ["Id"], ["LayoutOrder"], ["Selected"], ["LastItem"] = False, ["OnActivated"]}]
      180 GETTABLEKS                       R26 R22 K19 ["name"]
      182 SETTABLEKS                       R26 R25 K58 ["Name"]
      184 GETTABLEKS                       R26 R22 K17 ["placeId"]
      186 SETTABLEKS                       R26 R25 K59 ["Id"]
      188 LENGTH                           R27 R17
      189 ADDK                             R26 R27 K65 [1]
      190 SETTABLEKS                       R26 R25 K40 ["LayoutOrder"]
      192 LOADB                            R26 0
      193 GETTABLEKS                       R27 R0 K9 ["state"]
      195 GETTABLEKS                       R27 R27 K16 ["selectedPlace"]
      197 JUMPIFEQKNIL                     R27 ; [+13]
      199 GETTABLEKS                       R27 R0 K9 ["state"]
      201 GETTABLEKS                       R27 R27 K16 ["selectedPlace"]
      203 GETTABLEKS                       R27 R27 K17 ["placeId"]
      205 GETTABLEKS                       R28 R22 K17 ["placeId"]
      207 JUMPIFEQ                         R27 R28 ; [+2]
      209 LOADB                            R26 0 +1
      210 LOADB                            R26 1
      211 SETTABLEKS                       R26 R25 K60 ["Selected"]
      213 NEWCLOSURE                       R26 P0
      214 CAPTURE                          VAL R0
      215 CAPTURE                          VAL R22
      216 SETTABLEKS                       R26 R25 K63 ["OnActivated"]
      218 CALL                             R23 2 1
      219 LENGTH                           R25 R17
      220 ADDK                             R24 R25 K65 [1]
      221 SETTABLE                         R23 R17 R24
      222 FORGLOOP                         R18 2 ; [-66]
      224 LOADN                            R18 0
      225 GETUPVAL                         R19 3
      226 GETTABLEKS                       R19 R19 K27 ["createElement"]
      228 GETUPVAL                         R20 4
      229 DUPTABLE                         R21 K66 [{["Name"], ["LayoutOrder"] = 1, ["Selected"], ["OnActivated"]}]
      230 LOADK                            R24 K67 ["Button"]
      231 LOADK                            R25 K68 ["AddNewPlaceToGame"]
      232 NAMECALL                         R22 R3 K23 ["getText"]
      234 CALL                             R22 3 1
      235 SETTABLEKS                       R22 R21 K58 ["Name"]
      237 SETTABLEKS                       R13 R21 K60 ["Selected"]
      239 NEWCLOSURE                       R22 P1
      240 CAPTURE                          VAL R0
      241 CAPTURE                          VAL R16
      242 SETTABLEKS                       R22 R21 K63 ["OnActivated"]
      244 CALL                             R19 2 1
      245 SETTABLE                         R19 R17 R18
      246 JUMPIFNOT                        R13 ; [+2]
      247 LOADK                            R18 K69 ["Create"]
      248 JUMP                             ; [+1]
      249 LOADK                            R18 K70 ["Overwrite"]
      250 LOADN                            R19 200
      251 JUMPIFNOT                        R17 ; [+7]
      252 LENGTH                           R22 R17
      253 MULK                             R21 R22 K71 [80]
      254 FASTCALL1                        MATH_CEIL R21 ; [+2]
      255 GETIMPORT                        R20 K74 [math.ceil]
      257 CALL                             R20 1 1
      258 JUMPIF                           R20 ; [+1]
      259 LOADN                            R20 200
      260 MOVE                             R19 R20
      261 LOADN                            R20 560
      262 JUMPIFNOTLT                      R19 R20 ; [+6]
      264 JUMPIFNOT                        R5 ; [+4]
      265 MOVE                             R20 R11
      266 MOVE                             R21 R7
      267 MOVE                             R22 R5
      268 CALL                             R20 2 0
      269 GETTABLEKS                       R21 R0 K9 ["state"]
      271 GETTABLEKS                       R21 R21 K75 ["rootHeight"]
      273 LOADN                            R22 0
      274 JUMPIFNOTLT                      R22 R21 ; [+19]
      276 LOADN                            R21 0
      277 GETTABLEKS                       R27 R0 K9 ["state"]
      279 GETTABLEKS                       R27 R27 K75 ["rootHeight"]
      281 SUBK                             R26 R27 K77 [16]
      282 SUBK                             R25 R26 K77 [16]
      283 GETTABLEKS                       R26 R2 K78 ["FOOTER_HEIGHT"]
      285 SUB                              R24 R25 R26
      286 SUBK                             R23 R24 K77 [16]
      287 SUBK                             R22 R23 K76 [160]
      288 FASTCALL2                        MATH_MAX R21 R22 ; [+3]
      290 GETIMPORT                        R20 K80 [math.max]
      292 CALL                             R20 2 1
      293 JUMP                             ; [+1]
      294 LOADK                            R20 K81 [Infinity]
      295 GETTABLEKS                       R22 R0 K9 ["state"]
      297 GETTABLEKS                       R22 R22 K82 ["headerHeight"]
      299 FASTCALL2                        MATH_MIN R22 R20 ; [+4]
      301 MOVE                             R23 R20
      302 GETIMPORT                        R21 K84 [math.min]
      304 CALL                             R21 2 1
      305 ADDK                             R23 R21 K77 [16]
      306 ADDK                             R22 R23 K77 [16]
      307 GETUPVAL                         R23 3
      308 GETTABLEKS                       R23 R23 K27 ["createElement"]
      310 LOADK                            R24 K85 ["Frame"]
      311 NEWTABLE                         R25 8 0
      313 GETIMPORT                        R26 K88 [UDim2.fromScale]
      315 LOADN                            R27 1
      316 LOADN                            R28 1
      317 CALL                             R26 2 1
      318 SETTABLEKS                       R26 R25 K89 ["Size"]
      320 GETTABLEKS                       R26 R2 K90 ["backgroundColor"]
      322 SETTABLEKS                       R26 R25 K91 ["BackgroundColor3"]
      324 LOADN                            R26 0
      325 SETTABLEKS                       R26 R25 K92 ["BorderSizePixel"]
      327 GETUPVAL                         R26 3
      328 GETTABLEKS                       R26 R26 K46 ["Ref"]
      330 GETTABLEKS                       R27 R0 K93 ["rootRef"]
      332 SETTABLE                         R27 R25 R26
      333 GETUPVAL                         R26 3
      334 GETTABLEKS                       R26 R26 K94 ["Change"]
      336 GETTABLEKS                       R26 R26 K95 ["AbsoluteSize"]
      338 NEWCLOSURE                       R27 P2
      339 CAPTURE                          VAL R0
      340 SETTABLE                         R27 R25 R26
      341 DUPTABLE                         R26 K102 [{"HeaderScroll", "MainContentsSuccess", "MainContentsQuerying", "MainContentsFailed", "Footer", "BranchOverwriteWarningDialog"}]
      342 GETUPVAL                         R27 3
      343 GETTABLEKS                       R27 R27 K27 ["createElement"]
      345 LOADK                            R28 K103 ["ScrollingFrame"]
      346 DUPTABLE                         R29 K112 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["CanvasSize"], ["AutomaticCanvasSize"], ["ScrollingDirection"], ["VerticalScrollBarInset"], ["ScrollBarThickness"] = 6}]
      347 GETIMPORT                        R30 K114 [UDim2.fromOffset]
      349 LOADN                            R31 30
      350 LOADN                            R32 16
      351 CALL                             R30 2 1
      352 SETTABLEKS                       R30 R29 K104 ["Position"]
      354 GETIMPORT                        R30 K115 [UDim2.new]
      356 LOADN                            R31 1
      357 LOADN                            R32 -60
      358 LOADN                            R33 0
      359 MOVE                             R34 R21
      360 CALL                             R30 4 1
      361 SETTABLEKS                       R30 R29 K89 ["Size"]
      363 GETIMPORT                        R30 K115 [UDim2.new]
      365 CALL                             R30 0 1
      366 SETTABLEKS                       R30 R29 K106 ["CanvasSize"]
      368 GETIMPORT                        R30 K118 [Enum.AutomaticSize.Y]
      370 SETTABLEKS                       R30 R29 K107 ["AutomaticCanvasSize"]
      372 GETIMPORT                        R30 K119 [Enum.ScrollingDirection.Y]
      374 SETTABLEKS                       R30 R29 K108 ["ScrollingDirection"]
      376 GETIMPORT                        R30 K122 [Enum.ScrollBarInset.ScrollBar]
      378 SETTABLEKS                       R30 R29 K109 ["VerticalScrollBarInset"]
      380 DUPTABLE                         R30 K124 [{"Header"}]
      381 GETUPVAL                         R31 3
      382 GETTABLEKS                       R31 R31 K27 ["createElement"]
      384 LOADK                            R32 K85 ["Frame"]
      385 NEWTABLE                         R33 8 0
      387 GETIMPORT                        R34 K88 [UDim2.fromScale]
      389 LOADN                            R35 1
      390 LOADN                            R36 0
      391 CALL                             R34 2 1
      392 SETTABLEKS                       R34 R33 K89 ["Size"]
      394 GETIMPORT                        R34 K118 [Enum.AutomaticSize.Y]
      396 SETTABLEKS                       R34 R33 K116 ["AutomaticSize"]
      398 LOADN                            R34 1
      399 SETTABLEKS                       R34 R33 K105 ["BackgroundTransparency"]
      401 GETUPVAL                         R34 3
      402 GETTABLEKS                       R34 R34 K46 ["Ref"]
      404 GETTABLEKS                       R35 R0 K125 ["headerRef"]
      406 SETTABLE                         R35 R33 R34
      407 GETUPVAL                         R34 3
      408 GETTABLEKS                       R34 R34 K94 ["Change"]
      410 GETTABLEKS                       R34 R34 K95 ["AbsoluteSize"]
      412 NEWCLOSURE                       R35 P3
      413 CAPTURE                          VAL R0
      414 SETTABLE                         R35 R33 R34
      415 DUPTABLE                         R34 K133 [{"Layout", "Back", "Separator", "Title", "Warning17Plus", "WarningDataSharing", "SearchBar"}]
      416 GETUPVAL                         R35 3
      417 GETTABLEKS                       R35 R35 K27 ["createElement"]
      419 LOADK                            R36 K28 ["UIListLayout"]
      420 DUPTABLE                         R37 K134 [{"SortOrder", "Padding"}]
      421 GETIMPORT                        R38 K41 [Enum.SortOrder.LayoutOrder]
      423 SETTABLEKS                       R38 R37 K39 ["SortOrder"]
      425 GETIMPORT                        R38 K44 [UDim.new]
      427 LOADN                            R39 0
      428 LOADN                            R40 12
      429 CALL                             R38 2 1
      430 SETTABLEKS                       R38 R37 K45 ["Padding"]
      432 CALL                             R35 2 1
      433 SETTABLEKS                       R35 R34 K126 ["Layout"]
      435 GETUPVAL                         R35 3
      436 GETTABLEKS                       R35 R35 K27 ["createElement"]
      438 LOADK                            R36 K135 ["ImageButton"]
      439 NEWTABLE                         R37 8 0
      441 LOADN                            R38 1
      442 SETTABLEKS                       R38 R37 K40 ["LayoutOrder"]
      444 GETTABLEKS                       R38 R2 K136 ["icons"]
      446 GETTABLEKS                       R38 R38 K137 ["backArrow"]
      448 SETTABLEKS                       R38 R37 K138 ["Image"]
      450 GETIMPORT                        R38 K114 [UDim2.fromOffset]
      452 LOADN                            R39 20
      453 LOADN                            R40 20
      454 CALL                             R38 2 1
      455 SETTABLEKS                       R38 R37 K89 ["Size"]
      457 LOADN                            R38 0
      458 SETTABLEKS                       R38 R37 K92 ["BorderSizePixel"]
      460 LOADN                            R38 1
      461 SETTABLEKS                       R38 R37 K105 ["BackgroundTransparency"]
      463 GETUPVAL                         R38 3
      464 GETTABLEKS                       R38 R38 K139 ["Event"]
      466 GETTABLEKS                       R38 R38 K140 ["Activated"]
      468 SETTABLE                         R12 R37 R38
      469 CALL                             R35 2 1
      470 SETTABLEKS                       R35 R34 K127 ["Back"]
      472 GETUPVAL                         R35 3
      473 GETTABLEKS                       R35 R35 K27 ["createElement"]
      475 GETUPVAL                         R36 5
      476 DUPTABLE                         R37 K142 [{["LayoutOrder"] = 2, ["Size"]}]
      477 GETIMPORT                        R38 K88 [UDim2.fromScale]
      479 LOADN                            R39 1
      480 LOADN                            R40 0
      481 CALL                             R38 2 1
      482 SETTABLEKS                       R38 R37 K89 ["Size"]
      484 CALL                             R35 2 1
      485 SETTABLEKS                       R35 R34 K128 ["Separator"]
      487 GETUPVAL                         R35 3
      488 GETTABLEKS                       R35 R35 K27 ["createElement"]
      490 LOADK                            R36 K143 ["TextLabel"]
      491 DUPTABLE                         R37 K153 [{["LayoutOrder"] = 3, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"]}]
      492 SETTABLEKS                       R15 R37 K145 ["Text"]
      494 GETIMPORT                        R38 K88 [UDim2.fromScale]
      496 LOADN                            R39 1
      497 LOADN                            R40 0
      498 CALL                             R38 2 1
      499 SETTABLEKS                       R38 R37 K89 ["Size"]
      501 GETIMPORT                        R38 K118 [Enum.AutomaticSize.Y]
      503 SETTABLEKS                       R38 R37 K116 ["AutomaticSize"]
      505 GETIMPORT                        R38 K155 [Enum.TextXAlignment.Left]
      507 SETTABLEKS                       R38 R37 K148 ["TextXAlignment"]
      509 GETTABLEKS                       R38 R2 K156 ["header"]
      511 GETTABLEKS                       R38 R38 K157 ["font"]
      513 SETTABLEKS                       R38 R37 K151 ["Font"]
      515 GETTABLEKS                       R38 R2 K158 ["textColor"]
      517 SETTABLEKS                       R38 R37 K152 ["TextColor3"]
      519 CALL                             R35 2 1
      520 SETTABLEKS                       R35 R34 K129 ["Title"]
      522 MOVE                             R35 R10
      523 JUMPIFNOT                        R35 ; [+88]
      524 GETUPVAL                         R35 3
      525 GETTABLEKS                       R35 R35 K27 ["createElement"]
      527 LOADK                            R36 K85 ["Frame"]
      528 DUPTABLE                         R37 K160 [{["LayoutOrder"] = 4, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      529 GETIMPORT                        R38 K88 [UDim2.fromScale]
      531 LOADN                            R39 1
      532 LOADN                            R40 0
      533 CALL                             R38 2 1
      534 SETTABLEKS                       R38 R37 K89 ["Size"]
      536 GETIMPORT                        R38 K118 [Enum.AutomaticSize.Y]
      538 SETTABLEKS                       R38 R37 K116 ["AutomaticSize"]
      540 DUPTABLE                         R38 K162 [{"Icon", "Text"}]
      541 GETUPVAL                         R39 3
      542 GETTABLEKS                       R39 R39 K27 ["createElement"]
      544 LOADK                            R40 K163 ["ImageLabel"]
      545 DUPTABLE                         R41 K164 [{["Size"], ["Image"], ["BackgroundTransparency"] = 1}]
      546 GETIMPORT                        R42 K114 [UDim2.fromOffset]
      548 LOADN                            R43 20
      549 LOADN                            R44 20
      550 CALL                             R42 2 1
      551 SETTABLEKS                       R42 R41 K89 ["Size"]
      553 GETTABLEKS                       R42 R2 K136 ["icons"]
      555 GETTABLEKS                       R42 R42 K165 ["warning"]
      557 SETTABLEKS                       R42 R41 K138 ["Image"]
      559 CALL                             R39 2 1
      560 SETTABLEKS                       R39 R38 K161 ["Icon"]
      562 GETUPVAL                         R39 3
      563 GETTABLEKS                       R39 R39 K27 ["createElement"]
      565 LOADK                            R40 K143 ["TextLabel"]
      566 DUPTABLE                         R41 K166 [{["Position"], ["Size"], ["AutomaticSize"], ["Text"], ["TextXAlignment"], ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"], ["TextWrapped"] = True}]
      567 GETIMPORT                        R42 K114 [UDim2.fromOffset]
      569 LOADN                            R43 32
      570 LOADN                            R44 0
      571 CALL                             R42 2 1
      572 SETTABLEKS                       R42 R41 K104 ["Position"]
      574 GETIMPORT                        R42 K115 [UDim2.new]
      576 LOADN                            R43 1
      577 LOADN                            R44 -32
      578 LOADN                            R45 0
      579 LOADN                            R46 0
      580 CALL                             R42 4 1
      581 SETTABLEKS                       R42 R41 K89 ["Size"]
      583 GETIMPORT                        R42 K118 [Enum.AutomaticSize.Y]
      585 SETTABLEKS                       R42 R41 K116 ["AutomaticSize"]
      587 LOADK                            R44 K21 ["ScreenHeader"]
      588 LOADK                            R45 K167 ["RestrictedContentWarning"]
      589 NAMECALL                         R42 R3 K23 ["getText"]
      591 CALL                             R42 3 1
      592 SETTABLEKS                       R42 R41 K145 ["Text"]
      594 GETIMPORT                        R42 K155 [Enum.TextXAlignment.Left]
      596 SETTABLEKS                       R42 R41 K148 ["TextXAlignment"]
      598 GETTABLEKS                       R42 R2 K156 ["header"]
      600 GETTABLEKS                       R42 R42 K157 ["font"]
      602 SETTABLEKS                       R42 R41 K151 ["Font"]
      604 GETTABLEKS                       R42 R2 K168 ["warningTextColor"]
      606 SETTABLEKS                       R42 R41 K152 ["TextColor3"]
      608 CALL                             R39 2 1
      609 SETTABLEKS                       R39 R38 K145 ["Text"]
      611 CALL                             R35 3 1
      612 SETTABLEKS                       R35 R34 K130 ["Warning17Plus"]
      614 GETUPVAL                         R35 6
      615 CALL                             R35 0 1
      616 JUMPIFNOT                        R35 ; [+186]
      617 LOADB                            R35 0
      618 GETIMPORT                        R36 K170 [game]
      620 GETTABLEKS                       R36 R36 K171 ["GameId"]
      622 JUMPIFEQKN                       R36 K18 [0] ; [+180]
      624 GETUPVAL                         R35 3
      625 GETTABLEKS                       R35 R35 K27 ["createElement"]
      627 LOADK                            R36 K85 ["Frame"]
      628 DUPTABLE                         R37 K173 [{["LayoutOrder"] = 5, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      629 GETIMPORT                        R38 K88 [UDim2.fromScale]
      631 LOADN                            R39 1
      632 LOADN                            R40 0
      633 CALL                             R38 2 1
      634 SETTABLEKS                       R38 R37 K89 ["Size"]
      636 GETIMPORT                        R38 K118 [Enum.AutomaticSize.Y]
      638 SETTABLEKS                       R38 R37 K116 ["AutomaticSize"]
      640 DUPTABLE                         R38 K175 [{"Icon", "Warning"}]
      641 GETUPVAL                         R39 3
      642 GETTABLEKS                       R39 R39 K27 ["createElement"]
      644 LOADK                            R40 K163 ["ImageLabel"]
      645 DUPTABLE                         R41 K164 [{["Size"], ["Image"], ["BackgroundTransparency"] = 1}]
      646 GETIMPORT                        R42 K114 [UDim2.fromOffset]
      648 LOADN                            R43 20
      649 LOADN                            R44 20
      650 CALL                             R42 2 1
      651 SETTABLEKS                       R42 R41 K89 ["Size"]
      653 GETTABLEKS                       R42 R2 K136 ["icons"]
      655 GETTABLEKS                       R42 R42 K165 ["warning"]
      657 SETTABLEKS                       R42 R41 K138 ["Image"]
      659 CALL                             R39 2 1
      660 SETTABLEKS                       R39 R38 K161 ["Icon"]
      662 GETUPVAL                         R39 3
      663 GETTABLEKS                       R39 R39 K27 ["createElement"]
      665 GETUPVAL                         R40 7
      666 DUPTABLE                         R41 K178 [{["Position"], ["Size"], ["AutomaticSize"], ["Layout"], ["HorizontalAlignment"], ["Spacing"] = 8, ["BackgroundTransparency"] = 1}]
      667 GETIMPORT                        R42 K114 [UDim2.fromOffset]
      669 LOADN                            R43 32
      670 LOADN                            R44 0
      671 CALL                             R42 2 1
      672 SETTABLEKS                       R42 R41 K104 ["Position"]
      674 GETIMPORT                        R42 K115 [UDim2.new]
      676 LOADN                            R43 1
      677 LOADN                            R44 -32
      678 LOADN                            R45 0
      679 LOADN                            R46 0
      680 CALL                             R42 4 1
      681 SETTABLEKS                       R42 R41 K89 ["Size"]
      683 GETIMPORT                        R42 K118 [Enum.AutomaticSize.Y]
      685 SETTABLEKS                       R42 R41 K116 ["AutomaticSize"]
      687 GETIMPORT                        R42 K32 [Enum.FillDirection.Vertical]
      689 SETTABLEKS                       R42 R41 K126 ["Layout"]
      691 GETIMPORT                        R42 K179 [Enum.HorizontalAlignment.Left]
      693 SETTABLEKS                       R42 R41 K33 ["HorizontalAlignment"]
      695 DUPTABLE                         R42 K181 [{"Text", "Link"}]
      696 GETUPVAL                         R43 3
      697 GETTABLEKS                       R43 R43 K27 ["createElement"]
      699 LOADK                            R44 K143 ["TextLabel"]
      700 DUPTABLE                         R45 K182 [{["LayoutOrder"] = 1, ["Size"], ["AutomaticSize"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True, ["TextSize"] = 20, ["BackgroundTransparency"] = 1, ["Font"], ["TextColor3"]}]
      701 GETIMPORT                        R46 K88 [UDim2.fromScale]
      703 LOADN                            R47 1
      704 LOADN                            R48 0
      705 CALL                             R46 2 1
      706 SETTABLEKS                       R46 R45 K89 ["Size"]
      708 GETIMPORT                        R46 K118 [Enum.AutomaticSize.Y]
      710 SETTABLEKS                       R46 R45 K116 ["AutomaticSize"]
      712 LOADK                            R48 K183 ["DataSharing"]
      713 LOADK                            R49 K184 ["ChoosePlaceWarning"]
      714 NAMECALL                         R46 R3 K23 ["getText"]
      716 CALL                             R46 3 1
      717 SETTABLEKS                       R46 R45 K145 ["Text"]
      719 GETIMPORT                        R46 K155 [Enum.TextXAlignment.Left]
      721 SETTABLEKS                       R46 R45 K148 ["TextXAlignment"]
      723 GETTABLEKS                       R46 R2 K156 ["header"]
      725 GETTABLEKS                       R46 R46 K157 ["font"]
      727 SETTABLEKS                       R46 R45 K151 ["Font"]
      729 GETTABLEKS                       R46 R2 K168 ["warningTextColor"]
      731 SETTABLEKS                       R46 R45 K152 ["TextColor3"]
      733 CALL                             R43 2 1
      734 SETTABLEKS                       R43 R42 K145 ["Text"]
      736 GETUPVAL                         R43 3
      737 GETTABLEKS                       R43 R43 K27 ["createElement"]
      739 GETUPVAL                         R44 8
      740 DUPTABLE                         R45 K187 [{["LayoutOrder"] = 2, ["Size"], ["Text"], ["TextProps"], ["LinkMap"], ["HorizontalAlignment"]}]
      741 GETIMPORT                        R46 K88 [UDim2.fromScale]
      743 LOADN                            R47 1
      744 LOADN                            R48 0
      745 CALL                             R46 2 1
      746 SETTABLEKS                       R46 R45 K89 ["Size"]
      748 LOADK                            R48 K183 ["DataSharing"]
      749 LOADK                            R49 K188 ["ChoosePlaceWarning2"]
      750 NAMECALL                         R46 R3 K23 ["getText"]
      752 CALL                             R46 3 1
      753 SETTABLEKS                       R46 R45 K145 ["Text"]
      755 DUPTABLE                         R46 K190 [{["Font"], ["TextSize"] = 20, ["TextXAlignment"], ["TextColor"]}]
      756 GETTABLEKS                       R47 R2 K156 ["header"]
      758 GETTABLEKS                       R47 R47 K157 ["font"]
      760 SETTABLEKS                       R47 R46 K151 ["Font"]
      762 GETIMPORT                        R47 K155 [Enum.TextXAlignment.Left]
      764 SETTABLEKS                       R47 R46 K148 ["TextXAlignment"]
      766 GETTABLEKS                       R47 R2 K168 ["warningTextColor"]
      768 SETTABLEKS                       R47 R46 K189 ["TextColor"]
      770 SETTABLEKS                       R46 R45 K185 ["TextProps"]
      772 NEWTABLE                         R46 1 0
      774 DUPTABLE                         R47 K193 [{"LinkText", "LinkCallback"}]
      775 LOADK                            R50 K183 ["DataSharing"]
      776 LOADK                            R51 K194 ["SettingsPage"]
      777 NAMECALL                         R48 R3 K23 ["getText"]
      779 CALL                             R48 3 1
      780 SETTABLEKS                       R48 R47 K191 ["LinkText"]
      782 DUPCLOSURE                       R48 K195 [PROTO_27]
      783 CAPTURE                          UPVAL U9
      784 CAPTURE                          UPVAL U10
      785 CAPTURE                          UPVAL U11
      786 SETTABLEKS                       R48 R47 K192 ["LinkCallback"]
      788 SETTABLEKS                       R47 R46 K196 ["[hereLink]"]
      790 SETTABLEKS                       R46 R45 K186 ["LinkMap"]
      792 GETIMPORT                        R46 K179 [Enum.HorizontalAlignment.Left]
      794 SETTABLEKS                       R46 R45 K33 ["HorizontalAlignment"]
      796 CALL                             R43 2 1
      797 SETTABLEKS                       R43 R42 K180 ["Link"]
      799 CALL                             R39 3 1
      800 SETTABLEKS                       R39 R38 K174 ["Warning"]
      802 CALL                             R35 3 1
      803 SETTABLEKS                       R35 R34 K131 ["WarningDataSharing"]
      805 GETUPVAL                         R35 3
      806 GETTABLEKS                       R35 R35 K27 ["createElement"]
      808 GETUPVAL                         R36 12
      809 DUPTABLE                         R37 K201 [{["LayoutOrder"] = 6, ["Size"], ["ShowSearchIcon"] = True, ["ShowSearchButton"] = False, ["IncrementalTextSearch"] = True, ["OnSearchRequested"]}]
      810 GETIMPORT                        R38 K115 [UDim2.new]
      812 LOADN                            R39 1
      813 LOADN                            R40 0
      814 LOADN                            R41 0
      815 GETTABLEKS                       R42 R2 K202 ["DROPDOWN_HEIGHT"]
      817 CALL                             R38 4 1
      818 SETTABLEKS                       R38 R37 K89 ["Size"]
      820 GETTABLEKS                       R38 R0 K200 ["OnSearchRequested"]
      822 SETTABLEKS                       R38 R37 K200 ["OnSearchRequested"]
      824 CALL                             R35 2 1
      825 SETTABLEKS                       R35 R34 K132 ["SearchBar"]
      827 CALL                             R31 3 1
      828 SETTABLEKS                       R31 R30 K123 ["Header"]
      830 CALL                             R27 3 1
      831 SETTABLEKS                       R27 R26 K96 ["HeaderScroll"]
      833 LOADB                            R27 0
      834 GETTABLEKS                       R28 R1 K48 ["PlacesQueryState"]
      836 GETUPVAL                         R29 1
      837 GETTABLEKS                       R29 R29 K49 ["QUERY_STATE"]
      839 GETTABLEKS                       R29 R29 K50 ["QUERY_STATE_SUCCESS"]
      841 JUMPIFNOTEQ                      R28 R29 ; [+38]
      843 GETUPVAL                         R27 3
      844 GETTABLEKS                       R27 R27 K27 ["createElement"]
      846 GETUPVAL                         R28 13
      847 DUPTABLE                         R29 K206 [{["AutomaticCanvasSize"], ["Size"], ["Position"], ["NextPageRequestDistance"] = 100, ["NextPageFunc"]}]
      848 GETIMPORT                        R30 K118 [Enum.AutomaticSize.Y]
      850 SETTABLEKS                       R30 R29 K107 ["AutomaticCanvasSize"]
      852 GETIMPORT                        R30 K115 [UDim2.new]
      854 LOADN                            R31 1
      855 LOADN                            R32 -60
      856 LOADN                            R33 1
      857 MINUS                            R36 R22
      858 GETTABLEKS                       R37 R2 K78 ["FOOTER_HEIGHT"]
      860 SUB                              R35 R36 R37
      861 SUBK                             R34 R35 K77 [16]
      862 CALL                             R30 4 1
      863 SETTABLEKS                       R30 R29 K89 ["Size"]
      865 GETIMPORT                        R30 K114 [UDim2.fromOffset]
      867 LOADN                            R31 30
      868 MOVE                             R32 R22
      869 CALL                             R30 2 1
      870 SETTABLEKS                       R30 R29 K104 ["Position"]
      872 NEWCLOSURE                       R30 P5
      873 CAPTURE                          VAL R5
      874 CAPTURE                          VAL R11
      875 CAPTURE                          VAL R7
      876 SETTABLEKS                       R30 R29 K205 ["NextPageFunc"]
      878 MOVE                             R30 R17
      879 CALL                             R27 3 1
      880 SETTABLEKS                       R27 R26 K97 ["MainContentsSuccess"]
      882 LOADB                            R27 0
      883 GETTABLEKS                       R28 R1 K48 ["PlacesQueryState"]
      885 GETUPVAL                         R29 1
      886 GETTABLEKS                       R29 R29 K49 ["QUERY_STATE"]
      888 GETTABLEKS                       R29 R29 K207 ["QUERY_STATE_QUERYING"]
      890 JUMPIFNOTEQ                      R28 R29 ; [+64]
      892 GETUPVAL                         R27 3
      893 GETTABLEKS                       R27 R27 K27 ["createElement"]
      895 LOADK                            R28 K85 ["Frame"]
      896 DUPTABLE                         R29 K208 [{"Position", "Size", "BackgroundColor3"}]
      897 GETIMPORT                        R30 K114 [UDim2.fromOffset]
      899 LOADN                            R31 30
      900 MOVE                             R32 R22
      901 CALL                             R30 2 1
      902 SETTABLEKS                       R30 R29 K104 ["Position"]
      904 GETIMPORT                        R30 K115 [UDim2.new]
      906 LOADN                            R31 1
      907 LOADN                            R32 -60
      908 LOADN                            R33 1
      909 MINUS                            R36 R22
      910 GETTABLEKS                       R37 R2 K78 ["FOOTER_HEIGHT"]
      912 SUB                              R35 R36 R37
      913 SUBK                             R34 R35 K77 [16]
      914 CALL                             R30 4 1
      915 SETTABLEKS                       R30 R29 K89 ["Size"]
      917 GETTABLEKS                       R30 R2 K90 ["backgroundColor"]
      919 SETTABLEKS                       R30 R29 K91 ["BackgroundColor3"]
      921 NEWTABLE                         R30 0 1
      923 GETUPVAL                         R31 3
      924 GETTABLEKS                       R31 R31 K27 ["createElement"]
      926 GETUPVAL                         R32 14
      927 DUPTABLE                         R33 K210 [{"Position", "AnchorPoint", "Size"}]
      928 GETIMPORT                        R34 K88 [UDim2.fromScale]
      930 LOADK                            R35 K211 [0.5]
      931 LOADK                            R36 K211 [0.5]
      932 CALL                             R34 2 1
      933 SETTABLEKS                       R34 R33 K104 ["Position"]
      935 GETIMPORT                        R34 K213 [Vector2.new]
      937 LOADK                            R35 K211 [0.5]
      938 LOADK                            R36 K211 [0.5]
      939 CALL                             R34 2 1
      940 SETTABLEKS                       R34 R33 K209 ["AnchorPoint"]
      942 GETIMPORT                        R34 K115 [UDim2.new]
      944 LOADN                            R35 0
      945 LOADN                            R36 200
      946 LOADN                            R37 0
      947 LOADN                            R38 50
      948 CALL                             R34 4 1
      949 SETTABLEKS                       R34 R33 K89 ["Size"]
      951 CALL                             R31 2 -1
      952 SETLIST                          R30 R31 -1 [1]
      954 CALL                             R27 3 1
      955 SETTABLEKS                       R27 R26 K98 ["MainContentsQuerying"]
      957 LOADB                            R27 0
      958 GETTABLEKS                       R28 R1 K48 ["PlacesQueryState"]
      960 GETUPVAL                         R29 1
      961 GETTABLEKS                       R29 R29 K49 ["QUERY_STATE"]
      963 GETTABLEKS                       R29 R29 K214 ["QUERY_STATE_FAILED"]
      965 JUMPIFNOTEQ                      R28 R29 ; [+130]
      967 GETUPVAL                         R27 3
      968 GETTABLEKS                       R27 R27 K27 ["createElement"]
      970 GETUPVAL                         R28 13
      971 DUPTABLE                         R29 K215 [{"CanvasSize", "AutomaticCanvasSize", "Position", "Size", "BackgroundColor3"}]
      972 GETIMPORT                        R30 K115 [UDim2.new]
      974 CALL                             R30 0 1
      975 SETTABLEKS                       R30 R29 K106 ["CanvasSize"]
      977 GETIMPORT                        R30 K118 [Enum.AutomaticSize.Y]
      979 SETTABLEKS                       R30 R29 K107 ["AutomaticCanvasSize"]
      981 GETIMPORT                        R30 K114 [UDim2.fromOffset]
      983 LOADN                            R31 30
      984 MOVE                             R32 R22
      985 CALL                             R30 2 1
      986 SETTABLEKS                       R30 R29 K104 ["Position"]
      988 GETIMPORT                        R30 K115 [UDim2.new]
      990 LOADN                            R31 1
      991 LOADN                            R32 -60
      992 LOADN                            R33 1
      993 MINUS                            R36 R22
      994 GETTABLEKS                       R37 R2 K78 ["FOOTER_HEIGHT"]
      996 SUB                              R35 R36 R37
      997 SUBK                             R34 R35 K77 [16]
      998 CALL                             R30 4 1
      999 SETTABLEKS                       R30 R29 K89 ["Size"]
     1001 GETTABLEKS                       R30 R2 K90 ["backgroundColor"]
     1003 SETTABLEKS                       R30 R29 K91 ["BackgroundColor3"]
     1005 NEWTABLE                         R30 0 3
     1007 GETUPVAL                         R31 3
     1008 GETTABLEKS                       R31 R31 K27 ["createElement"]
     1010 LOADK                            R32 K28 ["UIListLayout"]
     1011 DUPTABLE                         R33 K216 [{"SortOrder", "HorizontalAlignment", "Padding"}]
     1012 GETIMPORT                        R34 K41 [Enum.SortOrder.LayoutOrder]
     1014 SETTABLEKS                       R34 R33 K39 ["SortOrder"]
     1016 GETIMPORT                        R34 K35 [Enum.HorizontalAlignment.Center]
     1018 SETTABLEKS                       R34 R33 K33 ["HorizontalAlignment"]
     1020 GETIMPORT                        R34 K44 [UDim.new]
     1022 LOADN                            R35 0
     1023 LOADN                            R36 16
     1024 CALL                             R34 2 1
     1025 SETTABLEKS                       R34 R33 K45 ["Padding"]
     1027 CALL                             R31 2 1
     1028 GETUPVAL                         R32 3
     1029 GETTABLEKS                       R32 R32 K27 ["createElement"]
     1031 LOADK                            R33 K143 ["TextLabel"]
     1032 DUPTABLE                         R34 K218 [{["LayoutOrder"] = 1, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
     1033 LOADK                            R37 K24 ["General"]
     1034 LOADK                            R38 K219 ["FetchFailed"]
     1035 NAMECALL                         R35 R3 K23 ["getText"]
     1037 CALL                             R35 3 1
     1038 SETTABLEKS                       R35 R34 K145 ["Text"]
     1040 GETIMPORT                        R35 K88 [UDim2.fromScale]
     1042 LOADN                            R36 1
     1043 LOADN                            R37 0
     1044 CALL                             R35 2 1
     1045 SETTABLEKS                       R35 R34 K89 ["Size"]
     1047 GETIMPORT                        R35 K118 [Enum.AutomaticSize.Y]
     1049 SETTABLEKS                       R35 R34 K116 ["AutomaticSize"]
     1051 GETIMPORT                        R35 K220 [Enum.TextXAlignment.Center]
     1053 SETTABLEKS                       R35 R34 K148 ["TextXAlignment"]
     1055 GETTABLEKS                       R35 R2 K221 ["failText"]
     1057 GETTABLEKS                       R35 R35 K222 ["text"]
     1059 SETTABLEKS                       R35 R34 K152 ["TextColor3"]
     1061 GETTABLEKS                       R35 R2 K221 ["failText"]
     1063 GETTABLEKS                       R35 R35 K157 ["font"]
     1065 SETTABLEKS                       R35 R34 K151 ["Font"]
     1067 CALL                             R32 2 1
     1068 GETUPVAL                         R33 3
     1069 GETTABLEKS                       R33 R33 K27 ["createElement"]
     1071 GETUPVAL                         R34 15
     1072 DUPTABLE                         R35 K226 [{["LayoutOrder"] = 2, ["OnClick"], ["Size"], ["Style"] = "Round", ["Text"]}]
     1073 NEWCLOSURE                       R36 P6
     1074 CAPTURE                          VAL R11
     1075 CAPTURE                          VAL R7
     1076 SETTABLEKS                       R36 R35 K223 ["OnClick"]
     1078 GETIMPORT                        R36 K114 [UDim2.fromOffset]
     1080 LOADN                            R37 150
     1081 LOADN                            R38 35
     1082 CALL                             R36 2 1
     1083 SETTABLEKS                       R36 R35 K89 ["Size"]
     1085 LOADK                            R38 K67 ["Button"]
     1086 LOADK                            R39 K227 ["Retry"]
     1087 NAMECALL                         R36 R3 K23 ["getText"]
     1089 CALL                             R36 3 1
     1090 SETTABLEKS                       R36 R35 K145 ["Text"]
     1092 CALL                             R33 2 -1
     1093 SETLIST                          R30 R31 -1 [1]
     1095 CALL                             R27 3 1
     1096 SETTABLEKS                       R27 R26 K99 ["MainContentsFailed"]
     1098 GETUPVAL                         R27 3
     1099 GETTABLEKS                       R27 R27 K27 ["createElement"]
     1101 GETUPVAL                         R28 16
     1102 DUPTABLE                         R29 K229 [{"MainButton", "OnClose"}]
     1103 DUPTABLE                         R30 K231 [{"Name", "Active", "OnActivated"}]
     1104 SETTABLEKS                       R18 R30 K58 ["Name"]
     1106 MOVE                             R31 R7
     1107 JUMPIFNOT                        R31 ; [+19]
     1108 LOADB                            R31 0
     1109 GETTABLEKS                       R32 R0 K9 ["state"]
     1111 GETTABLEKS                       R32 R32 K16 ["selectedPlace"]
     1113 JUMPIFEQKNIL                     R32 ; [+13]
     1115 NOT                              R31 R8
     1116 JUMPIFNOT                        R31 ; [+10]
     1117 GETTABLEKS                       R32 R0 K9 ["state"]
     1119 GETTABLEKS                       R32 R32 K232 ["checkingBranch"]
     1121 NOT                              R31 R32
     1122 JUMPIFNOT                        R31 ; [+4]
     1123 JUMPIFEQKNIL                     R9 ; [+2]
     1125 LOADB                            R31 0 +1
     1126 LOADB                            R31 1
     1127 SETTABLEKS                       R31 R30 K230 ["Active"]
     1129 NEWCLOSURE                       R31 P7
     1130 CAPTURE                          VAL R0
     1131 CAPTURE                          UPVAL U17
     1132 SETTABLEKS                       R31 R30 K63 ["OnActivated"]
     1134 SETTABLEKS                       R30 R29 K228 ["MainButton"]
     1136 SETTABLEKS                       R4 R29 K4 ["OnClose"]
     1138 CALL                             R27 2 1
     1139 SETTABLEKS                       R27 R26 K100 ["Footer"]
     1141 JUMPIFNOT                        R9 ; [+17]
     1142 GETUPVAL                         R27 3
     1143 GETTABLEKS                       R27 R27 K27 ["createElement"]
     1145 GETUPVAL                         R28 18
     1146 DUPTABLE                         R29 K235 [{"Warning", "OnConfirm", "OnDismiss"}]
     1147 SETTABLEKS                       R9 R29 K174 ["Warning"]
     1149 NEWCLOSURE                       R30 P8
     1150 CAPTURE                          VAL R0
     1151 SETTABLEKS                       R30 R29 K233 ["OnConfirm"]
     1153 NEWCLOSURE                       R30 P9
     1154 CAPTURE                          VAL R0
     1155 SETTABLEKS                       R30 R29 K234 ["OnDismiss"]
     1157 CALL                             R27 2 1
     1158 JUMP                             ; [+1]
     1159 LOADNIL                          R27
     1160 SETTABLEKS                       R27 R26 K101 ["BranchOverwriteWarningDialog"]
     1162 CALL                             R23 3 -1
     1163 RETURN                           R23 -1

PROTO_34:
        0 GETTABLEKS                       R2 R0 K0 ["ExistingGame"]
        2 GETTABLEKS                       R2 R2 K1 ["placeInfo"]
        4 GETTABLEKS                       R3 R0 K0 ["ExistingGame"]
        6 GETTABLEKS                       R3 R3 K2 ["selectedGame"]
        8 GETTABLEKS                       R4 R0 K0 ["ExistingGame"]
       10 GETTABLEKS                       R4 R4 K3 ["gameConfiguration"]
       12 GETTABLEKS                       R5 R0 K0 ["ExistingGame"]
       14 GETTABLEKS                       R5 R5 K4 ["gameInfo"]
       16 DUPTABLE                         R6 K11 [{"NextPageCursor", "Places", "ParentGame", "IsPublishing", "PlacesQueryState", "SourceGameMinAge"}]
       17 GETTABLEKS                       R7 R2 K12 ["nextPageCursor"]
       19 SETTABLEKS                       R7 R6 K5 ["NextPageCursor"]
       21 GETTABLEKS                       R7 R2 K13 ["places"]
       23 SETTABLEKS                       R7 R6 K6 ["Places"]
       25 SETTABLEKS                       R3 R6 K7 ["ParentGame"]
       27 GETTABLEKS                       R7 R0 K14 ["PublishedPlace"]
       29 GETTABLEKS                       R7 R7 K15 ["isPublishing"]
       31 SETTABLEKS                       R7 R6 K8 ["IsPublishing"]
       33 GETTABLEKS                       R7 R2 K16 ["queryState"]
       35 SETTABLEKS                       R7 R6 K9 ["PlacesQueryState"]
       37 GETTABLEKS                       R7 R5 K17 ["minimumAge"]
       39 SETTABLEKS                       R7 R6 K10 ["SourceGameMinAge"]
       41 RETURN                           R6 1

PROTO_35:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"places"}]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R2 K0 ["places"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 GETUPVAL                         R0 0
       10 GETUPVAL                         R1 2
       11 GETUPVAL                         R2 3
       12 GETTABLEKS                       R2 R2 K2 ["SCREENS"]
       14 GETTABLEKS                       R2 R2 K3 ["CHOOSE_GAME"]
       16 CALL                             R1 1 -1
       17 CALL                             R0 -1 0
       18 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K7 [{[1], ["place"], ["isPublish"], ["failCount"] = 0, ["requestInFlight"] = False}]
        3 SETTABLEKS                       R0 R5 K0 ["universe"]
        5 SETTABLEKS                       R1 R5 K1 ["place"]
        7 SETTABLEKS                       R2 R5 K2 ["isPublish"]
        9 CALL                             R4 1 -1
       10 CALL                             R3 -1 0
       11 GETUPVAL                         R3 0
       12 GETUPVAL                         R4 2
       13 GETUPVAL                         R5 3
       14 GETTABLEKS                       R5 R5 K8 ["SCREENS"]
       16 GETTABLEKS                       R5 R5 K9 ["PUBLISH_IN_PROGRESS"]
       18 CALL                             R4 1 -1
       19 CALL                             R3 -1 0
       20 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K3 [{"id", "name", "parentGameName"}]
        3 GETTABLEKS                       R5 R1 K4 ["universeId"]
        5 SETTABLEKS                       R5 R4 K0 ["id"]
        7 GETTABLEKS                       R5 R0 K1 ["name"]
        9 SETTABLEKS                       R5 R4 K1 ["name"]
       11 GETTABLEKS                       R5 R1 K1 ["name"]
       13 SETTABLEKS                       R5 R4 K2 ["parentGameName"]
       15 CALL                             R3 1 -1
       16 CALL                             R2 -1 0
       17 GETUPVAL                         R2 0
       18 GETUPVAL                         R3 2
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K5 ["SCREENS"]
       22 GETTABLEKS                       R4 R4 K6 ["PUBLISH_SUCCESSFUL"]
       24 CALL                             R3 1 -1
       25 CALL                             R2 -1 0
       26 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K7 [{[1], ["name"], ["parentGameName"], ["parentGameId"], ["failed"] = True, ["message"]}]
        3 GETTABLEKS                       R6 R0 K8 ["placeId"]
        5 SETTABLEKS                       R6 R5 K0 ["id"]
        7 GETTABLEKS                       R6 R0 K1 ["name"]
        9 SETTABLEKS                       R6 R5 K1 ["name"]
       11 GETTABLEKS                       R6 R1 K1 ["name"]
       13 SETTABLEKS                       R6 R5 K2 ["parentGameName"]
       15 GETTABLEKS                       R6 R1 K9 ["universeId"]
       17 SETTABLEKS                       R6 R5 K3 ["parentGameId"]
       19 SETTABLEKS                       R2 R5 K6 ["message"]
       21 CALL                             R4 1 -1
       22 CALL                             R3 -1 0
       23 GETUPVAL                         R3 0
       24 GETUPVAL                         R4 2
       25 GETUPVAL                         R5 3
       26 GETTABLEKS                       R5 R5 K10 ["SCREENS"]
       28 GETTABLEKS                       R5 R5 K11 ["PUBLISH_FAIL"]
       30 CALL                             R4 1 -1
       31 CALL                             R3 -1 0
       32 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"places"}]
        3 NEWTABLE                         R3 0 0
        5 SETTABLEKS                       R3 R2 K0 ["places"]
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_42:
        0 DUPTABLE                         R1 K7 [{"DispatchLoadExistingPlaces", "dispatchSetIsPublishing", "OpenChooseGamePage", "OpenPublishInProgressPage", "OpenPublishSuccessfulPage", "OpenPublishFailPage", "ClearPlaces"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["DispatchLoadExistingPlaces"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["dispatchSetIsPublishing"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 SETTABLEKS                       R2 R1 K2 ["OpenChooseGamePage"]
       18 NEWCLOSURE                       R2 P3
       19 CAPTURE                          VAL R0
       20 CAPTURE                          UPVAL U5
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 SETTABLEKS                       R2 R1 K3 ["OpenPublishInProgressPage"]
       25 NEWCLOSURE                       R2 P4
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          UPVAL U4
       30 SETTABLEKS                       R2 R1 K4 ["OpenPublishSuccessfulPage"]
       32 NEWCLOSURE                       R2 P5
       33 CAPTURE                          VAL R0
       34 CAPTURE                          UPVAL U6
       35 CAPTURE                          UPVAL U3
       36 CAPTURE                          UPVAL U4
       37 SETTABLEKS                       R2 R1 K5 ["OpenPublishFailPage"]
       39 NEWCLOSURE                       R2 P6
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U2
       42 SETTABLEKS                       R2 R1 K6 ["ClearPlaces"]
       44 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioPublishService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["BrowserService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 GETTABLEKS                       R2 R2 K7 ["Parent"]
       17 GETTABLEKS                       R2 R2 K7 ["Parent"]
       19 GETTABLEKS                       R2 R2 K7 ["Parent"]
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R2 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Roact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R2 K10 ["Packages"]
       32 GETTABLEKS                       R5 R5 K12 ["RoactRodux"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R2 K10 ["Packages"]
       39 GETTABLEKS                       R6 R6 K13 ["Framework"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R6 R5 K14 ["ContextServices"]
       44 GETTABLEKS                       R7 R6 K15 ["withContext"]
       46 GETIMPORT                        R8 K9 [require]
       48 GETTABLEKS                       R9 R2 K16 ["Src"]
       50 GETTABLEKS                       R9 R9 K17 ["Resources"]
       52 GETTABLEKS                       R9 R9 K18 ["Constants"]
       54 CALL                             R8 1 1
       55 GETTABLEKS                       R9 R5 K19 ["UI"]
       57 GETTABLEKS                       R10 R9 K20 ["Button"]
       59 GETTABLEKS                       R11 R9 K21 ["ScrollingFrame"]
       61 GETTABLEKS                       R12 R9 K22 ["LoadingIndicator"]
       63 GETTABLEKS                       R13 R9 K23 ["SearchBar"]
       65 GETTABLEKS                       R14 R9 K24 ["Separator"]
       67 GETTABLEKS                       R15 R9 K25 ["TextWithLinks"]
       69 GETTABLEKS                       R16 R9 K26 ["Pane"]
       71 GETIMPORT                        R17 K9 [require]
       73 GETTABLEKS                       R18 R2 K16 ["Src"]
       75 GETTABLEKS                       R18 R18 K27 ["Actions"]
       77 GETTABLEKS                       R18 R18 K28 ["SetIsPublishing"]
       79 CALL                             R17 1 1
       80 GETIMPORT                        R18 K9 [require]
       82 GETTABLEKS                       R19 R2 K16 ["Src"]
       84 GETTABLEKS                       R19 R19 K27 ["Actions"]
       86 GETTABLEKS                       R19 R19 K29 ["SetScreen"]
       88 CALL                             R18 1 1
       89 GETIMPORT                        R19 K9 [require]
       91 GETTABLEKS                       R20 R2 K16 ["Src"]
       93 GETTABLEKS                       R20 R20 K27 ["Actions"]
       95 GETTABLEKS                       R20 R20 K30 ["SetPlaceInfo"]
       97 CALL                             R19 1 1
       98 GETIMPORT                        R20 K9 [require]
      100 GETTABLEKS                       R21 R2 K16 ["Src"]
      102 GETTABLEKS                       R21 R21 K27 ["Actions"]
      104 GETTABLEKS                       R21 R21 K31 ["SetPublishInfo"]
      106 CALL                             R20 1 1
      107 GETIMPORT                        R21 K9 [require]
      109 GETTABLEKS                       R22 R2 K16 ["Src"]
      111 GETTABLEKS                       R22 R22 K27 ["Actions"]
      113 GETTABLEKS                       R22 R22 K32 ["SetPublishInProgress"]
      115 CALL                             R21 1 1
      116 GETIMPORT                        R22 K9 [require]
      118 GETTABLEKS                       R23 R2 K16 ["Src"]
      120 GETTABLEKS                       R23 R23 K33 ["Thunks"]
      122 GETTABLEKS                       R23 R23 K34 ["LoadExistingPlaces"]
      124 CALL                             R22 1 1
      125 GETIMPORT                        R23 K9 [require]
      127 GETTABLEKS                       R24 R2 K16 ["Src"]
      129 GETTABLEKS                       R24 R24 K35 ["Components"]
      131 GETTABLEKS                       R24 R24 K36 ["BranchOverwriteWarningDialog"]
      133 CALL                             R23 1 1
      134 GETIMPORT                        R24 K9 [require]
      136 GETTABLEKS                       R25 R2 K16 ["Src"]
      138 GETTABLEKS                       R25 R25 K35 ["Components"]
      140 GETTABLEKS                       R25 R25 K37 ["Footer"]
      142 CALL                             R24 1 1
      143 GETIMPORT                        R25 K9 [require]
      145 GETTABLEKS                       R26 R2 K16 ["Src"]
      147 GETTABLEKS                       R26 R26 K35 ["Components"]
      149 GETTABLEKS                       R26 R26 K38 ["TilePlace"]
      151 CALL                             R25 1 1
      152 GETIMPORT                        R26 K9 [require]
      154 GETTABLEKS                       R27 R2 K16 ["Src"]
      156 GETTABLEKS                       R27 R27 K39 ["Util"]
      158 GETTABLEKS                       R27 R27 K40 ["getBranchOverwriteWarning"]
      160 CALL                             R26 1 1
      161 GETIMPORT                        R27 K9 [require]
      163 GETTABLEKS                       R28 R2 K16 ["Src"]
      165 GETTABLEKS                       R28 R28 K41 ["Network"]
      167 GETTABLEKS                       R28 R28 K42 ["Http"]
      169 CALL                             R27 1 1
      170 GETTABLEKS                       R28 R3 K43 ["PureComponent"]
      172 LOADK                            R30 K44 ["ScreenChoosePlace"]
      173 NAMECALL                         R28 R28 K45 ["extend"]
      175 CALL                             R28 2 1
      176 GETIMPORT                        R29 K9 [require]
      178 GETTABLEKS                       R30 R2 K16 ["Src"]
      180 GETTABLEKS                       R30 R30 K46 ["Flags"]
      182 GETTABLEKS                       R30 R30 K47 ["getFFlagCAP1481Warning"]
      184 CALL                             R29 1 1
      185 GETIMPORT                        R30 K9 [require]
      187 GETTABLEKS                       R31 R2 K16 ["Src"]
      189 GETTABLEKS                       R31 R31 K46 ["Flags"]
      191 GETTABLEKS                       R31 R31 K48 ["isPlaceBranchUIEnabled"]
      193 CALL                             R30 1 1
      194 GETIMPORT                        R31 K9 [require]
      196 GETTABLEKS                       R32 R2 K16 ["Src"]
      198 GETTABLEKS                       R32 R32 K46 ["Flags"]
      200 GETTABLEKS                       R32 R32 K49 ["getFStringCAP1107SettingsUrl"]
      202 CALL                             R31 1 1
      203 GETIMPORT                        R32 K9 [require]
      205 GETTABLEKS                       R33 R2 K16 ["Src"]
      207 GETTABLEKS                       R33 R33 K46 ["Flags"]
      209 GETTABLEKS                       R33 R33 K50 ["getFFlagPublishPlaceAsGameToExperience"]
      211 CALL                             R32 1 1
      212 CALL                             R32 0 1
      213 GETIMPORT                        R33 K9 [require]
      215 GETTABLEKS                       R34 R2 K16 ["Src"]
      217 GETTABLEKS                       R34 R34 K46 ["Flags"]
      219 GETTABLEKS                       R34 R34 K51 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
      221 CALL                             R33 1 1
      222 GETIMPORT                        R34 K1 [game]
      224 LOADK                            R36 K52 ["StudioUsePublishInProgressScreen2"]
      225 NAMECALL                         R34 R34 K53 ["GetFastFlag"]
      227 CALL                             R34 2 1
      228 DUPCLOSURE                       R35 K54 [PROTO_6]
      229 CAPTURE                          VAL R3
      230 CAPTURE                          VAL R0
      231 CAPTURE                          VAL R34
      232 CAPTURE                          VAL R26
      233 SETTABLEKS                       R35 R28 K55 ["init"]
      235 DUPCLOSURE                       R35 K56 [PROTO_7]
      236 CAPTURE                          VAL R3
      237 SETTABLEKS                       R35 R28 K57 ["cancelBranchCheck"]
      239 DUPCLOSURE                       R35 K58 [PROTO_8]
      240 CAPTURE                          VAL R3
      241 SETTABLEKS                       R35 R28 K59 ["confirmBranchOverwrite"]
      243 DUPCLOSURE                       R35 K60 [PROTO_9]
      244 CAPTURE                          VAL R3
      245 SETTABLEKS                       R35 R28 K61 ["dismissBranchOverwrite"]
      247 DUPCLOSURE                       R35 K62 [PROTO_11]
      248 CAPTURE                          VAL R0
      249 SETTABLEKS                       R35 R28 K63 ["didMount"]
      251 DUPCLOSURE                       R35 K64 [PROTO_12]
      252 SETTABLEKS                       R35 R28 K65 ["willUnmount"]
      254 DUPCLOSURE                       R35 K66 [PROTO_22]
      255 CAPTURE                          VAL R8
      256 CAPTURE                          VAL R32
      257 CAPTURE                          VAL R3
      258 CAPTURE                          VAL R25
      259 CAPTURE                          VAL R14
      260 CAPTURE                          VAL R29
      261 CAPTURE                          VAL R16
      262 CAPTURE                          VAL R15
      263 CAPTURE                          VAL R27
      264 CAPTURE                          VAL R31
      265 CAPTURE                          VAL R1
      266 CAPTURE                          VAL R13
      267 CAPTURE                          VAL R11
      268 CAPTURE                          VAL R12
      269 CAPTURE                          VAL R10
      270 CAPTURE                          VAL R24
      271 CAPTURE                          VAL R30
      272 CAPTURE                          VAL R23
      273 SETTABLEKS                       R35 R28 K67 ["renderLegacy"]
      275 DUPCLOSURE                       R35 K68 [PROTO_33]
      276 CAPTURE                          VAL R33
      277 CAPTURE                          VAL R8
      278 CAPTURE                          VAL R32
      279 CAPTURE                          VAL R3
      280 CAPTURE                          VAL R25
      281 CAPTURE                          VAL R14
      282 CAPTURE                          VAL R29
      283 CAPTURE                          VAL R16
      284 CAPTURE                          VAL R15
      285 CAPTURE                          VAL R27
      286 CAPTURE                          VAL R31
      287 CAPTURE                          VAL R1
      288 CAPTURE                          VAL R13
      289 CAPTURE                          VAL R11
      290 CAPTURE                          VAL R12
      291 CAPTURE                          VAL R10
      292 CAPTURE                          VAL R24
      293 CAPTURE                          VAL R30
      294 CAPTURE                          VAL R23
      295 SETTABLEKS                       R35 R28 K69 ["render"]
      297 MOVE                             R35 R7
      298 DUPTABLE                         R36 K72 [{"Stylizer", "Localization"}]
      299 GETTABLEKS                       R37 R6 K70 ["Stylizer"]
      301 SETTABLEKS                       R37 R36 K70 ["Stylizer"]
      303 GETTABLEKS                       R37 R6 K71 ["Localization"]
      305 SETTABLEKS                       R37 R36 K71 ["Localization"]
      307 CALL                             R35 1 1
      308 MOVE                             R36 R28
      309 CALL                             R35 1 1
      310 MOVE                             R28 R35
      311 DUPCLOSURE                       R35 K73 [PROTO_34]
      312 DUPCLOSURE                       R36 K74 [PROTO_42]
      313 CAPTURE                          VAL R22
      314 CAPTURE                          VAL R17
      315 CAPTURE                          VAL R19
      316 CAPTURE                          VAL R18
      317 CAPTURE                          VAL R8
      318 CAPTURE                          VAL R21
      319 CAPTURE                          VAL R20
      320 GETTABLEKS                       R37 R4 K75 ["connect"]
      322 MOVE                             R38 R35
      323 MOVE                             R39 R36
      324 CALL                             R37 2 1
      325 MOVE                             R38 R28
      326 CALL                             R37 1 -1
      327 RETURN                           R37 -1
