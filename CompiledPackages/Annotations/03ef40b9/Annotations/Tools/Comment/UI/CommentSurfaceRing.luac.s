PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Clear"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K1 ["The comment surface ring must be mounted"]
        7 GETIMPORT                        R1 K3 [assert]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R3 1
       11 LOADB                            R4 1
       12 NAMECALL                         R1 R0 K4 ["AddPath"]
       14 CALL                             R1 3 0
       15 NEWCLOSURE                       R1 P0
       16 CAPTURE                          VAL R0
       17 RETURN                           R1 1

PROTO_2:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R1 R0 K0 ["target"]
        3 RETURN                           R1 1
        4 LOADNIL                          R1
        5 RETURN                           R1 1

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R1 R0 K0 ["frame"]
        3 RETURN                           R1 1
        4 GETIMPORT                        R1 K3 [CFrame.identity]
        6 RETURN                           R1 1

PROTO_4:
        0 JUMPIFNOTEQKNIL                  R0 ; [+2]
        2 LOADB                            R1 0 +1
        3 LOADB                            R1 1
        4 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R3 R0 K2 ["pointerRef"]
        9 GETTABLEKS                       R4 R0 K3 ["hasDraft"]
       11 GETTABLEKS                       R5 R0 K4 ["hit"]
       13 GETTABLEKS                       R6 R0 K5 ["toolbarRef"]
       15 CALL                             R2 4 1
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K6 ["useRef"]
       19 LOADNIL                          R4
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K7 ["useEffect"]
       24 NEWCLOSURE                       R5 P0
       25 CAPTURE                          VAL R3
       26 CAPTURE                          UPVAL U3
       27 NEWTABLE                         R6 0 1
       29 GETTABLEKS                       R7 R1 K8 ["Color"]
       31 GETTABLEKS                       R7 R7 K9 ["Content"]
       33 GETTABLEKS                       R7 R7 K10 ["Emphasis"]
       35 GETTABLEKS                       R7 R7 K11 ["Color3"]
       37 SETLIST                          R6 R7 1 [1]
       39 CALL                             R4 2 0
       40 GETUPVAL                         R4 2
       41 GETTABLEKS                       R4 R4 K12 ["createElement"]
       43 GETUPVAL                         R5 2
       44 GETTABLEKS                       R5 R5 K13 ["Fragment"]
       46 LOADNIL                          R6
       47 DUPTABLE                         R7 K15 [{"AnnotationsCommentSurfaceRing"}]
       48 GETUPVAL                         R8 2
       49 GETTABLEKS                       R8 R8 K12 ["createElement"]
       51 LOADK                            R9 K16 ["WireframeHandleAdornment"]
       52 DUPTABLE                         R10 K31 [{["ref"], ["Adornee"], ["CFrame"], ["Visible"], ["Color3"], ["Thickness"] = 1, ["Transparency"] = 0.2, ["AlwaysOnTop"] = True, ["ZIndex"] = 0, ["Archivable"] = False}]
       53 SETTABLEKS                       R3 R10 K17 ["ref"]
       55 DUPCLOSURE                       R13 K32 [PROTO_2]
       56 NAMECALL                         R11 R2 K33 ["map"]
       58 CALL                             R11 2 1
       59 SETTABLEKS                       R11 R10 K18 ["Adornee"]
       61 DUPCLOSURE                       R13 K34 [PROTO_3]
       62 NAMECALL                         R11 R2 K33 ["map"]
       64 CALL                             R11 2 1
       65 SETTABLEKS                       R11 R10 K19 ["CFrame"]
       67 DUPCLOSURE                       R13 K35 [PROTO_4]
       68 NAMECALL                         R11 R2 K33 ["map"]
       70 CALL                             R11 2 1
       71 SETTABLEKS                       R11 R10 K20 ["Visible"]
       73 GETTABLEKS                       R11 R1 K8 ["Color"]
       75 GETTABLEKS                       R11 R11 K9 ["Content"]
       77 GETTABLEKS                       R11 R11 K10 ["Emphasis"]
       79 GETTABLEKS                       R11 R11 K11 ["Color3"]
       81 SETTABLEKS                       R11 R10 K11 ["Color3"]
       83 CALL                             R8 2 1
       84 SETTABLEKS                       R8 R7 K14 ["AnnotationsCommentSurfaceRing"]
       86 CALL                             R4 3 -1
       87 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["Comment"]
       27 GETTABLEKS                       R4 R4 K11 ["Types"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Tools"]
       34 GETTABLEKS                       R5 R5 K11 ["Types"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K9 ["Tools"]
       41 GETTABLEKS                       R6 R6 K10 ["Comment"]
       43 GETTABLEKS                       R6 R6 K12 ["useCommentPlacement"]
       45 CALL                             R5 1 1
       46 NEWTABLE                         R6 0 0
       48 LOADN                            R9 0
       49 LOADN                            R7 31
       50 LOADN                            R8 1
       51 FORNPREP                         R7
       52 DIVK                             R12 R9 K15 [32]
       53 MULK                             R11 R12 K14 [3.141592653589793]
       54 MULK                             R10 R11 K13 [2]
       55 ADDK                             R11 R9 K16 [1]
       56 FASTCALL1                        MATH_COS R10 ; [+3]
       57 MOVE                             R15 R10
       58 GETIMPORT                        R14 K20 [math.cos]
       60 CALL                             R14 1 1
       61 FASTCALL1                        MATH_SIN R10 ; [+3]
       62 MOVE                             R16 R10
       63 GETIMPORT                        R15 K22 [math.sin]
       65 CALL                             R15 1 1
       66 LOADN                            R16 0
       67 FASTCALL                         VECTOR ; [+2]
       68 GETIMPORT                        R13 K25 [Vector3.new]
       70 CALL                             R13 3 1
       71 MULK                             R12 R13 K17 [0.5]
       72 SETTABLE                         R12 R6 R11
       73 FORNLOOP                         R7
       74 DUPCLOSURE                       R7 K26 [PROTO_5]
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R5
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R6
       79 RETURN                           R7 1
