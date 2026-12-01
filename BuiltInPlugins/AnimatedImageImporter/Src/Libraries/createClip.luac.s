PROTO_0:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 GETIMPORT                        R4 K2 [table.clone]
        6 GETTABLEKS                       R5 R3 K3 ["clips"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K3 ["clips"]
       11 GETUPVAL                         R4 0
       12 MOVE                             R5 R3
       13 MOVE                             R6 R1
       14 CALL                             R4 2 2
       15 GETTABLEKS                       R7 R3 K4 ["sourceIndexToClipNumbers"]
       17 GETTABLE                         R6 R7 R5
       18 JUMPIFNOTEQKNIL                  R6 ; [+4]
       20 GETTABLEKS                       R7 R3 K5 ["unclippedFps"]
       22 JUMP                             ; [+3]
       23 GETUPVAL                         R7 1
       24 GETTABLEKS                       R7 R7 K6 ["defaultFps"]
       26 LOADN                            R8 0
       27 GETTABLEKS                       R9 R3 K3 ["clips"]
       29 LOADNIL                          R10
       30 LOADNIL                          R11
       31 FORGPREP                         R9
       32 GETTABLEKS                       R16 R13 K7 ["number"]
       34 FASTCALL2                        MATH_MAX R8 R16 ; [+4]
       36 MOVE                             R15 R8
       37 GETIMPORT                        R14 K10 [math.max]
       39 CALL                             R14 2 1
       40 MOVE                             R8 R14
       41 GETTABLEKS                       R14 R13 K7 ["number"]
       43 JUMPIFNOTEQ                      R14 R6 ; [+3]
       45 GETTABLEKS                       R7 R13 K11 ["fps"]
       47 FORGLOOP                         R9 2 ; [-16]
       49 GETTABLEKS                       R10 R3 K3 ["clips"]
       51 DUPTABLE                         R11 K13 [{"name", "number", "fps"}]
       52 JUMPIFEQKNIL                     R2 ; [+3]
       54 MOVE                             R12 R2
       55 JUMP                             ; [+5]
       56 LOADK                            R12 K14 ["Clip %*"]
       57 ADDK                             R14 R8 K15 [1]
       58 NAMECALL                         R12 R12 K16 ["format"]
       60 CALL                             R12 2 1
       61 SETTABLEKS                       R12 R11 K12 ["name"]
       63 ADDK                             R12 R8 K15 [1]
       64 SETTABLEKS                       R12 R11 K7 ["number"]
       66 SETTABLEKS                       R7 R11 K11 ["fps"]
       68 FASTCALL2                        TABLE_INSERT R10 R11 ; [+3]
       70 GETIMPORT                        R9 K18 [table.insert]
       72 CALL                             R9 2 0
       73 GETIMPORT                        R9 K2 [table.clone]
       75 GETTABLEKS                       R10 R3 K4 ["sourceIndexToClipNumbers"]
       77 CALL                             R9 1 1
       78 SETTABLEKS                       R9 R3 K4 ["sourceIndexToClipNumbers"]
       80 MOVE                             R11 R4
       81 MOVE                             R9 R5
       82 LOADN                            R10 1
       83 FORNPREP                         R9
       84 GETTABLEKS                       R12 R3 K4 ["sourceIndexToClipNumbers"]
       86 ADDK                             R13 R8 K15 [1]
       87 SETTABLE                         R13 R12 R11
       88 FORNLOOP                         R9
       89 GETUPVAL                         R9 2
       90 MOVE                             R10 R3
       91 CALL                             R9 1 0
       92 GETUPVAL                         R9 3
       93 MOVE                             R10 R3
       94 CALL                             R9 1 0
       95 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Src"]
       25 GETTABLEKS                       R4 R4 K9 ["Libraries"]
       27 GETTABLEKS                       R4 R4 K10 ["getNewClipRange"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Src"]
       34 GETTABLEKS                       R5 R5 K9 ["Libraries"]
       36 GETTABLEKS                       R5 R5 K11 ["removeUnusedClips"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Src"]
       43 GETTABLEKS                       R6 R6 K9 ["Libraries"]
       45 GETTABLEKS                       R6 R6 K12 ["splitNonContiguousClips"]
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K13 [PROTO_0]
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R5
       52 CAPTURE                          VAL R4
       53 RETURN                           R6 1
