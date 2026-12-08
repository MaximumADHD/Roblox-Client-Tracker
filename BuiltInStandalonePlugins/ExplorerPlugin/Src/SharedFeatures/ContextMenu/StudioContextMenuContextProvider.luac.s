PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Signal"]
        6 GETTABLEKS                       R2 R2 K2 ["new"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 2
       10 MOVE                             R3 R1
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 3
       13 CALL                             R3 0 1
       14 GETUPVAL                         R4 4
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K3 ["Components"]
       18 GETTABLEKS                       R5 R5 K4 ["Contexts"]
       20 GETTABLEKS                       R5 R5 K5 ["ContextMenuContextProvider"]
       22 DUPTABLE                         R6 K10 [{"showContextMenu", "actionTriggeredSignal", "showStreamingContextMenu", "streamingActionTriggeredSignal"}]
       23 SETTABLEKS                       R2 R6 K6 ["showContextMenu"]
       25 SETTABLEKS                       R1 R6 K7 ["actionTriggeredSignal"]
       27 MOVE                             R7 R3
       28 JUMPIFNOT                        R7 ; [+2]
       29 GETTABLEKS                       R7 R3 K8 ["showStreamingContextMenu"]
       31 SETTABLEKS                       R7 R6 K8 ["showStreamingContextMenu"]
       33 MOVE                             R7 R3
       34 JUMPIFNOT                        R7 ; [+2]
       35 GETTABLEKS                       R7 R3 K9 ["streamingActionTriggeredSignal"]
       37 SETTABLEKS                       R7 R6 K9 ["streamingActionTriggeredSignal"]
       39 GETTABLEKS                       R7 R0 K11 ["children"]
       41 CALL                             R4 3 -1
       42 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ExplorerPlugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Explorer"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["SharedFeatures"]
       27 GETTABLEKS                       R4 R4 K11 ["ContextMenu"]
       29 GETTABLEKS                       R4 R4 K12 ["useShowContextMenu"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Src"]
       36 GETTABLEKS                       R5 R5 K10 ["SharedFeatures"]
       38 GETTABLEKS                       R5 R5 K11 ["ContextMenu"]
       40 GETTABLEKS                       R5 R5 K13 ["useStreamingContextMenu"]
       42 CALL                             R4 1 1
       43 GETTABLEKS                       R5 R2 K14 ["createElement"]
       45 DUPCLOSURE                       R6 K15 [PROTO_0]
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R5
       51 RETURN                           R6 1
