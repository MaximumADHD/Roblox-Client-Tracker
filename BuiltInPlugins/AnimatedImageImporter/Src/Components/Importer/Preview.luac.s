PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["View"]
       10 DUPTABLE                         R4 K8 [{["tag"] = "radius-medium bg-surface-100 stroke-standard stroke-muted padding-large", ["Size"], ["aspectRatio"], ["LayoutOrder"]}]
       11 GETIMPORT                        R5 K11 [UDim2.fromScale]
       13 LOADN                            R6 1
       14 LOADN                            R7 0
       15 CALL                             R5 2 1
       16 SETTABLEKS                       R5 R4 K5 ["Size"]
       18 DUPTABLE                         R5 K16 [{["AspectRatio"] = 1, ["AspectType"], ["DominantAxis"]}]
       19 GETIMPORT                        R6 K19 [Enum.AspectType.ScaleWithParentSize]
       21 SETTABLEKS                       R6 R5 K14 ["AspectType"]
       23 GETIMPORT                        R6 K21 [Enum.DominantAxis.Width]
       25 SETTABLEKS                       R6 R5 K15 ["DominantAxis"]
       27 SETTABLEKS                       R5 R4 K6 ["aspectRatio"]
       29 GETTABLEKS                       R5 R0 K22 ["layoutOrder"]
       31 SETTABLEKS                       R5 R4 K7 ["LayoutOrder"]
       33 DUPTABLE                         R5 K24 [{"Image"}]
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K1 ["createElement"]
       37 GETUPVAL                         R7 2
       38 GETTABLEKS                       R7 R7 K23 ["Image"]
       40 DUPTABLE                         R8 K31 [{["tag"] = "anchor-center-center position-center-center size-full aspect-1-1", ["ImageContent"], ["ScaleType"], ["ResampleMode"], ["LayoutOrder"], ["testId"] = "PlaybackPreview"}]
       41 GETTABLEKS                       R9 R0 K32 ["playback"]
       43 GETTABLEKS                       R9 R9 K33 ["playhead"]
       45 GETTABLEKS                       R9 R9 K34 ["content"]
       47 SETTABLEKS                       R9 R8 K26 ["ImageContent"]
       49 GETIMPORT                        R9 K36 [Enum.ScaleType.Fit]
       51 SETTABLEKS                       R9 R8 K27 ["ScaleType"]
       53 GETIMPORT                        R9 K39 [Enum.ResamplerMode.Pixelated]
       55 SETTABLEKS                       R9 R8 K28 ["ResampleMode"]
       57 MOVE                             R9 R1
       58 CALL                             R9 0 1
       59 SETTABLEKS                       R9 R8 K7 ["LayoutOrder"]
       61 CALL                             R6 2 1
       62 SETTABLEKS                       R6 R5 K23 ["Image"]
       64 CALL                             R2 3 -1
       65 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Components"]
       34 GETTABLEKS                       R5 R5 K12 ["Importer"]
       36 GETTABLEKS                       R5 R5 K13 ["usePlayback"]
       38 CALL                             R4 1 1
       39 DUPCLOSURE                       R5 K14 [PROTO_0]
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R1
       43 RETURN                           R5 1
