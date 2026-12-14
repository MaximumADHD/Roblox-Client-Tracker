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
        7 GETTABLEKS                       R2 R2 K2 ["useRef"]
        9 LOADNIL                          R3
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K3 ["useEffect"]
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R2
       16 CAPTURE                          UPVAL U2
       17 NEWTABLE                         R5 0 1
       19 GETTABLEKS                       R6 R1 K4 ["Color"]
       21 GETTABLEKS                       R6 R6 K5 ["Content"]
       23 GETTABLEKS                       R6 R6 K6 ["Emphasis"]
       25 GETTABLEKS                       R6 R6 K7 ["Color3"]
       27 SETLIST                          R5 R6 1 [1]
       29 CALL                             R3 2 0
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K8 ["createElement"]
       33 LOADK                            R4 K9 ["WireframeHandleAdornment"]
       34 DUPTABLE                         R5 K24 [{["ref"], ["Adornee"], ["CFrame"], ["Visible"], ["Color3"], ["Thickness"] = 1, ["Transparency"] = 0.2, ["AlwaysOnTop"] = True, ["ZIndex"] = 0, ["Archivable"] = False}]
       35 SETTABLEKS                       R2 R5 K10 ["ref"]
       37 GETTABLEKS                       R6 R0 K25 ["placement"]
       39 DUPCLOSURE                       R8 K26 [PROTO_2]
       40 NAMECALL                         R6 R6 K27 ["map"]
       42 CALL                             R6 2 1
       43 SETTABLEKS                       R6 R5 K11 ["Adornee"]
       45 GETTABLEKS                       R6 R0 K25 ["placement"]
       47 DUPCLOSURE                       R8 K28 [PROTO_3]
       48 NAMECALL                         R6 R6 K27 ["map"]
       50 CALL                             R6 2 1
       51 SETTABLEKS                       R6 R5 K12 ["CFrame"]
       53 GETTABLEKS                       R6 R0 K25 ["placement"]
       55 DUPCLOSURE                       R8 K29 [PROTO_4]
       56 NAMECALL                         R6 R6 K27 ["map"]
       58 CALL                             R6 2 1
       59 SETTABLEKS                       R6 R5 K13 ["Visible"]
       61 GETTABLEKS                       R6 R1 K4 ["Color"]
       63 GETTABLEKS                       R6 R6 K5 ["Content"]
       65 GETTABLEKS                       R6 R6 K6 ["Emphasis"]
       67 GETTABLEKS                       R6 R6 K7 ["Color3"]
       69 SETTABLEKS                       R6 R5 K7 ["Color3"]
       71 CALL                             R3 2 -1
       72 RETURN                           R3 -1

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
       30 NEWTABLE                         R4 0 0
       32 LOADN                            R7 0
       33 LOADN                            R5 31
       34 LOADN                            R6 1
       35 FORNPREP                         R5
       36 DIVK                             R10 R7 K14 [32]
       37 MULK                             R9 R10 K13 [3.141592653589793]
       38 MULK                             R8 R9 K12 [2]
       39 ADDK                             R9 R7 K15 [1]
       40 FASTCALL1                        MATH_COS R8 ; [+3]
       41 MOVE                             R13 R8
       42 GETIMPORT                        R12 K19 [math.cos]
       44 CALL                             R12 1 1
       45 FASTCALL1                        MATH_SIN R8 ; [+3]
       46 MOVE                             R14 R8
       47 GETIMPORT                        R13 K21 [math.sin]
       49 CALL                             R13 1 1
       50 LOADN                            R14 0
       51 FASTCALL                         VECTOR ; [+2]
       52 GETIMPORT                        R11 K24 [Vector3.new]
       54 CALL                             R11 3 1
       55 MULK                             R10 R11 K16 [0.5]
       56 SETTABLE                         R10 R4 R9
       57 FORNLOOP                         R5
       58 DUPCLOSURE                       R5 K25 [PROTO_5]
       59 CAPTURE                          VAL R1
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R4
       62 RETURN                           R5 1
