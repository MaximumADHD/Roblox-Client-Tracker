PROTO_0:
        0 LOADN                            R6 1
        1 GETTABLEKS                       R8 R0 K0 ["sources"]
        3 LENGTH                           R7 R8
        4 FASTCALL3                        MATH_CLAMP R2 R6 R7
        6 MOVE                             R5 R2
        7 GETIMPORT                        R4 K3 [math.clamp]
        9 CALL                             R4 3 1
       10 MOVE                             R2 R4
       11 GETTABLEKS                       R8 R0 K0 ["sources"]
       13 LENGTH                           R7 R8
       14 FASTCALL3                        MATH_CLAMP R3 R2 R7
       16 MOVE                             R5 R3
       17 MOVE                             R6 R2
       18 GETIMPORT                        R4 K3 [math.clamp]
       20 CALL                             R4 3 1
       21 MOVE                             R3 R4
       22 LOADB                            R4 0
       23 LOADN                            R7 1
       24 GETTABLEKS                       R8 R0 K0 ["sources"]
       26 LENGTH                           R5 R8
       27 LOADN                            R6 1
       28 FORNPREP                         R5
       29 LOADB                            R8 0
       30 JUMPIFNOTLE                      R2 R7 ; [+5]
       32 JUMPIFLE                         R7 R3 ; [+2]
       34 LOADB                            R8 0 +1
       35 LOADB                            R8 1
       36 GETTABLEKS                       R11 R0 K4 ["sourceIndexToClipNumbers"]
       38 GETTABLE                         R10 R11 R7
       39 JUMPIFEQ                         R10 R1 ; [+2]
       41 LOADB                            R9 0 +1
       42 LOADB                            R9 1
       43 JUMPIFEQ                         R8 R9 ; [+3]
       45 LOADB                            R4 1
       46 JUMP                             ; [+1]
       47 FORNLOOP                         R5
       48 JUMPIF                           R4 ; [+1]
       49 RETURN                           R0 1
       50 GETIMPORT                        R5 K7 [table.clone]
       52 MOVE                             R6 R0
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K7 [table.clone]
       56 GETTABLEKS                       R7 R5 K8 ["clips"]
       58 CALL                             R6 1 1
       59 SETTABLEKS                       R6 R5 K8 ["clips"]
       61 GETIMPORT                        R6 K7 [table.clone]
       63 GETTABLEKS                       R7 R5 K4 ["sourceIndexToClipNumbers"]
       65 CALL                             R6 1 1
       66 SETTABLEKS                       R6 R5 K4 ["sourceIndexToClipNumbers"]
       68 LOADN                            R8 1
       69 GETTABLEKS                       R9 R5 K0 ["sources"]
       71 LENGTH                           R6 R9
       72 LOADN                            R7 1
       73 FORNPREP                         R6
       74 JUMPIFNOTLE                      R2 R8 ; [+7]
       76 JUMPIFNOTLE                      R8 R3 ; [+5]
       78 GETTABLEKS                       R9 R5 K4 ["sourceIndexToClipNumbers"]
       80 SETTABLE                         R1 R9 R8
       81 JUMP                             ; [+9]
       82 GETTABLEKS                       R10 R5 K4 ["sourceIndexToClipNumbers"]
       84 GETTABLE                         R9 R10 R8
       85 JUMPIFNOTEQ                      R9 R1 ; [+5]
       87 GETTABLEKS                       R9 R5 K4 ["sourceIndexToClipNumbers"]
       89 LOADNIL                          R10
       90 SETTABLE                         R10 R9 R8
       91 FORNLOOP                         R6
       92 GETUPVAL                         R6 0
       93 MOVE                             R7 R5
       94 CALL                             R6 1 0
       95 GETUPVAL                         R6 1
       96 MOVE                             R7 R5
       97 CALL                             R6 1 0
       98 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Libraries"]
       20 GETTABLEKS                       R3 R3 K9 ["removeUnusedClips"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K8 ["Libraries"]
       29 GETTABLEKS                       R4 R4 K10 ["splitNonContiguousClips"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K11 [PROTO_0]
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R2
       35 RETURN                           R4 1
