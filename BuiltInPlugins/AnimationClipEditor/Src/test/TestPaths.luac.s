PROTO_0:
        0 MOVE                             R2 R0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+5]
        3 MOVE                             R4 R2
        4 LOADK                            R5 K0 ["waitForDescendant: instance cannot be nil."]
        5 GETIMPORT                        R3 K2 [assert]
        7 CALL                             R3 2 0
        8 GETIMPORT                        R3 K4 [ipairs]
       10 MOVE                             R4 R1
       11 CALL                             R3 1 3
       12 FORGPREP_INEXT                   R3
       13 MOVE                             R10 R7
       14 LOADN                            R11 2
       15 NAMECALL                         R8 R2 K5 ["WaitForChild"]
       17 CALL                             R8 3 1
       18 MOVE                             R12 R7
       19 LOADK                            R13 K6 [" was not found under parent "]
       20 NAMECALL                         R14 R2 K7 ["GetFullName"]
       22 CALL                             R14 1 1
       23 LOADK                            R15 K8 ["."]
       24 CONCAT                           R11 R12 R15
       25 FASTCALL2                        ASSERT R8 R11 ; [+4]
       27 MOVE                             R10 R8
       28 GETIMPORT                        R9 K2 [assert]
       30 CALL                             R9 2 0
       31 MOVE                             R2 R8
       32 FORGLOOP                         R3 2 [inext] ; [-20]
       34 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["waitForDescendant"]
        3 MOVE                             R2 R0
        4 NEWTABLE                         R3 0 2
        6 LOADK                            R4 K1 ["AnimationClipEditor"]
        7 LOADK                            R5 K2 ["EditorController"]
        8 SETLIST                          R3 R4 2 [1]
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditorController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["TrackEditor"]
       12 LOADK                            R6 K3 ["DopeSheetController"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getDopeSheetController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["DopeSheetContainer"]
       12 LOADK                            R6 K3 ["DopeSheet"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getDopeSheet"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["waitForDescendant"]
        8 MOVE                             R4 R2
        9 NEWTABLE                         R5 0 2
       11 MOVE                             R6 R1
       12 LOADK                            R7 K2 ["KeyframeDisplayArea"]
       13 SETLIST                          R5 R6 2 [1]
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditorController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 5
       11 LOADK                            R5 K2 ["TrackListAndControlContainer"]
       12 LOADK                            R6 K3 ["EventsAndTracks"]
       13 LOADK                            R7 K4 ["TrackListAndScrollBar"]
       14 LOADK                            R8 K5 ["TrackList"]
       15 LOADK                            R9 K6 ["Canvas"]
       16 SETLIST                          R4 R5 5 [1]
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditorController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["TrackListAndControlContainer"]
       12 LOADK                            R6 K3 ["AnimationControlPanel"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAnimationControlPanel"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 1
       11 LOADK                            R5 K2 ["MediaControls"]
       12 SETLIST                          R4 R5 1 [1]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getMediaControls"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["waitForDescendant"]
        8 MOVE                             R4 R2
        9 NEWTABLE                         R5 0 4
       11 MOVE                             R6 R1
       12 LOADK                            R7 K2 ["Button"]
       13 LOADK                            R8 K3 ["Contents"]
       14 LOADK                            R9 K4 ["TextButton"]
       15 SETLIST                          R5 R6 4 [1]
       17 CALL                             R3 2 -1
       18 RETURN                           R3 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAnimationControlPanel"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 1
       11 LOADK                            R5 K2 ["TimeDisplay"]
       12 SETLIST                          R4 R5 1 [1]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getTrackList"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 4
       11 LOADK                            R5 K2 ["SummaryTrack"]
       12 LOADK                            R6 K3 ["LeftButtonsListContainer"]
       13 LOADK                            R7 K4 ["IKController"]
       14 LOADK                            R8 K5 ["IKButton"]
       15 SETLIST                          R4 R5 4 [1]
       17 CALL                             R2 2 -1
       18 RETURN                           R2 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["waitForDescendant"]
        3 MOVE                             R2 R0
        4 NEWTABLE                         R3 0 1
        6 LOADK                            R4 K1 ["Container"]
        7 SETLIST                          R3 R4 1 [1]
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getIKWindow"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["BottomFrame"]
       12 LOADK                            R6 K3 ["EnableIKButton"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getIKWindow"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["TreeView"]
       12 LOADK                            R6 K2 ["TreeView"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getIKTreeView"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["waitForDescendant"]
        8 MOVE                             R4 R2
        9 NEWTABLE                         R5 0 3
       11 LOADK                            R6 K2 ["Contents"]
       12 LOADK                            R7 K3 ["List"]
       13 MOVE                             R8 R1
       14 SETLIST                          R5 R6 3 [1]
       16 CALL                             R3 2 -1
       17 RETURN                           R3 -1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getTreeViewJoint"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["waitForDescendant"]
        9 MOVE                             R4 R2
       10 NEWTABLE                         R5 0 1
       12 LOADK                            R6 K2 ["Pin"]
       13 SETLIST                          R5 R6 1 [1]
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditorController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 3
       11 LOADK                            R5 K2 ["TrackListAndControlContainer"]
       12 LOADK                            R6 K3 ["EventsAndTracks"]
       13 LOADK                            R7 K4 ["EventsTitle"]
       14 SETLIST                          R4 R5 3 [1]
       16 CALL                             R2 2 -1
       17 RETURN                           R2 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getDopeSheetController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 4
       11 LOADK                            R5 K2 ["Events"]
       12 LOADK                            R6 K3 ["Track"]
       13 LOADK                            R7 K4 ["Markers"]
       14 LOADK                            R8 K5 ["KeyframeDisplayArea"]
       15 SETLIST                          R4 R5 4 [1]
       17 CALL                             R2 2 -1
       18 RETURN                           R2 -1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["waitForDescendant"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 CALL                             R2 2 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K0 ["waitForDescendant"]
        9 MOVE                             R4 R2
       10 NEWTABLE                         R5 0 1
       12 MOVE                             R6 R1
       13 SETLIST                          R5 R6 1 [1]
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["waitForDescendant"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["getStyledDialogContents"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 NEWTABLE                         R3 0 1
       10 LOADK                            R4 K2 ["Container"]
       11 SETLIST                          R3 R4 1 [1]
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_20:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getEventsDialogContents"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["waitForDescendant"]
        8 MOVE                             R4 R2
        9 NEWTABLE                         R5 0 1
       11 LOADK                            R7 K2 ["Event_"]
       12 MOVE                             R8 R1
       13 CONCAT                           R6 R7 R8
       14 SETLIST                          R5 R6 1 [1]
       16 CALL                             R3 2 -1
       17 RETURN                           R3 -1

PROTO_21:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEventsDialogContents"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["AddNew"]
       12 LOADK                            R6 K3 ["AddEventEntry"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["waitForDescendant"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R4 1
        5 JUMPIFNOT                        R4 ; [+2]
        6 GETUPVAL                         R3 2
        7 JUMP                             ; [+1]
        8 GETUPVAL                         R3 3
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 LOADK                            R3 K0 ["Primary"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["waitForDescendant"]
       10 MOVE                             R3 R0
       11 NEWTABLE                         R4 0 2
       13 LOADK                            R5 K3 ["SolidBackground"]
       14 LOADK                            R6 K4 ["ButtonContainer"]
       15 SETLIST                          R4 R5 2 [1]
       17 CALL                             R2 2 1
       18 GETTABLEKS                       R1 R2 K1 ["2"]
       20 RETURN                           R1 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getStyledDialogContents"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["KeyframePane"]
       12 LOADK                            R6 K3 ["KeyframesText"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getStyledDialogContents"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 1
       11 LOADK                            R5 K2 ["Slider"]
       12 SETLIST                          R4 R5 1 [1]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 LOADK                            R3 K0 ["Secondary"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
       10 MOVE                             R3 R0
       11 NEWTABLE                         R4 0 2
       13 LOADK                            R5 K2 ["SolidBackground"]
       14 LOADK                            R6 K3 ["ButtonContainer"]
       15 SETLIST                          R4 R5 2 [1]
       17 CALL                             R2 2 1
       18 GETTABLEN                        R1 R2 1
       19 RETURN                           R1 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 LOADK                            R3 K0 ["Primary"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
       10 MOVE                             R3 R0
       11 NEWTABLE                         R4 0 2
       13 LOADK                            R5 K2 ["SolidBackground"]
       14 LOADK                            R6 K3 ["ButtonContainer"]
       15 SETLIST                          R4 R5 2 [1]
       17 CALL                             R2 2 1
       18 GETTABLEN                        R1 R2 2
       19 RETURN                           R1 1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getEditorController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["TrackEditor"]
       12 LOADK                            R6 K3 ["CurveEditorController"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getCurveEditorController"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["waitForDescendant"]
        8 MOVE                             R3 R1
        9 NEWTABLE                         R4 0 2
       11 LOADK                            R5 K2 ["CanvasContainer"]
       12 LOADK                            R6 K3 ["CurveCanvas"]
       13 SETLIST                          R4 R5 2 [1]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
       15 CALL                             R1 1 1
       16 CALL                             R1 0 1
       17 NEWTABLE                         R2 32 0
       19 DUPCLOSURE                       R3 K9 [PROTO_0]
       20 SETTABLEKS                       R3 R2 K10 ["waitForDescendant"]
       22 DUPCLOSURE                       R3 K11 [PROTO_1]
       23 CAPTURE                          VAL R2
       24 SETTABLEKS                       R3 R2 K12 ["getEditorController"]
       26 DUPCLOSURE                       R3 K13 [PROTO_2]
       27 CAPTURE                          VAL R2
       28 SETTABLEKS                       R3 R2 K14 ["getDopeSheetController"]
       30 DUPCLOSURE                       R3 K15 [PROTO_3]
       31 CAPTURE                          VAL R2
       32 SETTABLEKS                       R3 R2 K16 ["getDopeSheet"]
       34 DUPCLOSURE                       R3 K17 [PROTO_4]
       35 CAPTURE                          VAL R2
       36 SETTABLEKS                       R3 R2 K18 ["getTrack"]
       38 DUPCLOSURE                       R3 K19 [PROTO_5]
       39 CAPTURE                          VAL R2
       40 SETTABLEKS                       R3 R2 K20 ["getTrackList"]
       42 DUPCLOSURE                       R3 K21 [PROTO_6]
       43 CAPTURE                          VAL R2
       44 SETTABLEKS                       R3 R2 K22 ["getAnimationControlPanel"]
       46 DUPCLOSURE                       R3 K23 [PROTO_7]
       47 CAPTURE                          VAL R2
       48 SETTABLEKS                       R3 R2 K24 ["getMediaControls"]
       50 DUPCLOSURE                       R3 K25 [PROTO_8]
       51 CAPTURE                          VAL R2
       52 SETTABLEKS                       R3 R2 K26 ["getMediaControlButton"]
       54 DUPCLOSURE                       R3 K27 [PROTO_9]
       55 CAPTURE                          VAL R2
       56 SETTABLEKS                       R3 R2 K28 ["getTimeDisplay"]
       58 DUPCLOSURE                       R3 K29 [PROTO_10]
       59 CAPTURE                          VAL R2
       60 SETTABLEKS                       R3 R2 K30 ["getIKButton"]
       62 DUPCLOSURE                       R3 K31 [PROTO_11]
       63 CAPTURE                          VAL R2
       64 SETTABLEKS                       R3 R2 K32 ["getIKWindow"]
       66 DUPCLOSURE                       R3 K33 [PROTO_12]
       67 CAPTURE                          VAL R2
       68 SETTABLEKS                       R3 R2 K34 ["getIKEnableButton"]
       70 DUPCLOSURE                       R3 K35 [PROTO_13]
       71 CAPTURE                          VAL R2
       72 SETTABLEKS                       R3 R2 K36 ["getIKTreeView"]
       74 DUPCLOSURE                       R3 K37 [PROTO_14]
       75 CAPTURE                          VAL R2
       76 SETTABLEKS                       R3 R2 K38 ["getTreeViewJoint"]
       78 DUPCLOSURE                       R3 K39 [PROTO_15]
       79 CAPTURE                          VAL R2
       80 SETTABLEKS                       R3 R2 K40 ["getTreeViewJointPin"]
       82 DUPCLOSURE                       R3 K41 [PROTO_16]
       83 CAPTURE                          VAL R2
       84 SETTABLEKS                       R3 R2 K42 ["getEventsTitleTrack"]
       86 DUPCLOSURE                       R3 K43 [PROTO_17]
       87 CAPTURE                          VAL R2
       88 SETTABLEKS                       R3 R2 K44 ["getEventsTrack"]
       90 NEWTABLE                         R3 0 2
       92 LOADK                            R4 K45 ["SolidBackground"]
       93 LOADK                            R5 K46 ["Contents"]
       94 SETLIST                          R3 R4 2 [1]
       96 NEWTABLE                         R4 0 6
       98 LOADK                            R5 K47 ["Wrapper"]
       99 LOADK                            R6 K48 ["Children"]
      100 LOADK                            R7 K49 ["DialogView"]
      101 LOADK                            R8 K50 ["IconAndTextRow"]
      102 LOADK                            R9 K51 ["TextColumn"]
      103 LOADK                            R10 K48 ["Children"]
      104 SETLIST                          R4 R5 6 [1]
      106 NEWTABLE                         R5 0 5
      108 LOADK                            R6 K47 ["Wrapper"]
      109 LOADK                            R7 K48 ["Children"]
      110 LOADK                            R8 K49 ["DialogView"]
      111 LOADK                            R9 K52 ["ButtonGroup"]
      112 LOADK                            R10 K53 ["PrimaryAndSecondary"]
      113 SETLIST                          R5 R6 5 [1]
      115 DUPCLOSURE                       R6 K54 [PROTO_18]
      116 CAPTURE                          VAL R2
      117 CAPTURE                          VAL R5
      118 DUPCLOSURE                       R7 K55 [PROTO_19]
      119 CAPTURE                          VAL R2
      120 SETTABLEKS                       R7 R2 K56 ["getEventsDialogContents"]
      122 DUPCLOSURE                       R7 K57 [PROTO_20]
      123 CAPTURE                          VAL R2
      124 SETTABLEKS                       R7 R2 K58 ["getEventEntry"]
      126 DUPCLOSURE                       R7 K59 [PROTO_21]
      127 CAPTURE                          VAL R2
      128 SETTABLEKS                       R7 R2 K60 ["getAddEventEntry"]
      130 DUPCLOSURE                       R7 K61 [PROTO_22]
      131 CAPTURE                          VAL R2
      132 CAPTURE                          VAL R1
      133 CAPTURE                          VAL R4
      134 CAPTURE                          VAL R3
      135 SETTABLEKS                       R7 R2 K62 ["getStyledDialogContents"]
      137 DUPCLOSURE                       R7 K63 [PROTO_23]
      138 CAPTURE                          VAL R1
      139 CAPTURE                          VAL R6
      140 CAPTURE                          VAL R2
      141 SETTABLEKS                       R7 R2 K64 ["getEventsDialogSaveButton"]
      143 DUPCLOSURE                       R7 K65 [PROTO_24]
      144 CAPTURE                          VAL R2
      145 SETTABLEKS                       R7 R2 K66 ["getKFRKeyframesText"]
      147 DUPCLOSURE                       R7 K67 [PROTO_25]
      148 CAPTURE                          VAL R2
      149 SETTABLEKS                       R7 R2 K68 ["getKFRSlider"]
      151 DUPCLOSURE                       R7 K69 [PROTO_26]
      152 CAPTURE                          VAL R1
      153 CAPTURE                          VAL R6
      154 CAPTURE                          VAL R2
      155 SETTABLEKS                       R7 R2 K70 ["getKFRCancel"]
      157 DUPCLOSURE                       R7 K71 [PROTO_27]
      158 CAPTURE                          VAL R1
      159 CAPTURE                          VAL R6
      160 CAPTURE                          VAL R2
      161 SETTABLEKS                       R7 R2 K72 ["getKFROk"]
      163 DUPCLOSURE                       R7 K73 [PROTO_28]
      164 CAPTURE                          VAL R2
      165 SETTABLEKS                       R7 R2 K74 ["getCurveEditorController"]
      167 DUPCLOSURE                       R7 K75 [PROTO_29]
      168 CAPTURE                          VAL R2
      169 SETTABLEKS                       R7 R2 K76 ["getCurveCanvas"]
      171 RETURN                           R2 1
