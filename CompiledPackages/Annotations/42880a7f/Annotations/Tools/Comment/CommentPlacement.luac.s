PROTO_0:
        0 GETTABLEKS                       R4 R1 K0 ["Y"]
        2 FASTCALL1                        MATH_ABS R4 ; [+2]
        3 GETIMPORT                        R3 K3 [math.abs]
        5 CALL                             R3 1 1
        6 LOADK                            R4 K4 [0.95]
        7 JUMPIFNOTLT                      R3 R4 ; [+3]
        9 LOADK                            R2 K5 [{0, 1, 0}]
       10 JUMP                             ; [+1]
       11 LOADK                            R2 K6 [{1, 0, 0}]
       12 GETIMPORT                        R3 K9 [CFrame.lookAt]
       14 MOVE                             R4 R0
       15 ADD                              R5 R0 R1
       16 MOVE                             R6 R2
       17 CALL                             R3 3 -1
       18 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Terrain"]
        3 DUPTABLE                         R3 K3 [{"target", "frame"}]
        4 SETTABLEKS                       R2 R3 K1 ["target"]
        6 GETTABLEKS                       R4 R2 K4 ["CFrame"]
        8 GETUPVAL                         R6 1
        9 MOVE                             R7 R0
       10 MOVE                             R8 R1
       11 CALL                             R6 2 -1
       12 NAMECALL                         R4 R4 K5 ["ToObjectSpace"]
       14 CALL                             R4 -1 1
       15 SETTABLEKS                       R4 R3 K2 ["frame"]
       17 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["localPosition"]
        3 JUMPIFNOT                        R0 ; [+48]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["localNormal"]
        7 JUMPIFNOT                        R0 ; [+44]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["target"]
       11 GETUPVAL                         R2 1
       12 NAMECALL                         R0 R0 K3 ["IsDescendantOf"]
       14 CALL                             R0 2 1
       15 JUMPIFNOT                        R0 ; [+36]
       16 GETUPVAL                         R0 2
       17 DUPTABLE                         R1 K5 [{"target", "frame"}]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K2 ["target"]
       21 SETTABLEKS                       R2 R1 K2 ["target"]
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K0 ["localPosition"]
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K1 ["localNormal"]
       29 GETTABLEKS                       R7 R4 K6 ["Y"]
       31 FASTCALL1                        MATH_ABS R7 ; [+2]
       32 GETIMPORT                        R6 K9 [math.abs]
       34 CALL                             R6 1 1
       35 LOADK                            R7 K10 [0.95]
       36 JUMPIFNOTLT                      R6 R7 ; [+3]
       38 LOADK                            R5 K11 [{0, 1, 0}]
       39 JUMP                             ; [+1]
       40 LOADK                            R5 K12 [{1, 0, 0}]
       41 GETIMPORT                        R6 K15 [CFrame.lookAt]
       43 MOVE                             R7 R3
       44 ADD                              R8 R3 R4
       45 MOVE                             R9 R5
       46 CALL                             R6 3 1
       47 MOVE                             R2 R6
       48 SETTABLEKS                       R2 R1 K4 ["frame"]
       50 CALL                             R0 1 0
       51 RETURN                           R0 0
       52 GETUPVAL                         R0 2
       53 GETUPVAL                         R2 0
       54 GETTABLEKS                       R2 R2 K16 ["position"]
       56 GETUPVAL                         R3 0
       57 GETTABLEKS                       R3 R3 K17 ["normal"]
       59 GETUPVAL                         R4 1
       60 GETTABLEKS                       R4 R4 K18 ["Terrain"]
       62 DUPTABLE                         R1 K5 [{"target", "frame"}]
       63 SETTABLEKS                       R4 R1 K2 ["target"]
       65 GETTABLEKS                       R5 R4 K13 ["CFrame"]
       67 GETUPVAL                         R7 3
       68 MOVE                             R8 R2
       69 MOVE                             R9 R3
       70 CALL                             R7 2 -1
       71 NAMECALL                         R5 R5 K19 ["ToObjectSpace"]
       73 CALL                             R5 -1 1
       74 SETTABLEKS                       R5 R1 K4 ["frame"]
       76 CALL                             R0 1 0
       77 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 MOVE                             R1 R0
        6 CALL                             R1 0 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["target"]
       10 GETTABLEKS                       R1 R1 K1 ["AncestryChanged"]
       12 MOVE                             R3 R0
       13 NAMECALL                         R1 R1 K2 ["Connect"]
       15 CALL                             R1 2 1
       16 NEWCLOSURE                       R2 P1
       17 CAPTURE                          VAL R1
       18 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useBinding"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["useEffect"]
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R2
       12 CAPTURE                          UPVAL U2
       13 NEWTABLE                         R5 0 2
       15 MOVE                             R6 R0
       16 MOVE                             R7 R2
       17 SETLIST                          R5 R6 2 [1]
       19 CALL                             R3 2 0
       20 RETURN                           R1 1

PROTO_6:
        0 GETIMPORT                        R0 K2 [os.clock]
        2 CALL                             R0 0 1
        3 GETUPVAL                         R2 0
        4 SUB                              R1 R0 R2
        5 LOADK                            R2 K3 [0.05]
        6 JUMPIFNOTLT                      R1 R2 ; [+2]
        8 RETURN                           R0 0
        9 SETUPVAL                         R0 0
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K4 ["current"]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K5 ["CurrentCamera"]
       16 JUMPIFNOT                        R2 ; [+5]
       17 JUMPIFNOT                        R1 ; [+4]
       18 GETTABLEKS                       R3 R1 K6 ["ownsInput"]
       20 CALL                             R3 0 1
       21 JUMPIF                           R3 ; [+4]
       22 GETUPVAL                         R3 3
       23 LOADNIL                          R4
       24 CALL                             R3 1 0
       25 RETURN                           R0 0
       26 GETTABLEKS                       R3 R1 K7 ["getViewportPosition"]
       28 CALL                             R3 0 1
       29 GETUPVAL                         R4 4
       30 MOVE                             R5 R1
       31 MOVE                             R6 R3
       32 GETUPVAL                         R7 5
       33 CALL                             R4 3 1
       34 JUMPIFNOT                        R4 ; [+4]
       35 GETUPVAL                         R4 3
       36 LOADNIL                          R5
       37 CALL                             R4 1 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R4 6
       40 GETTABLEKS                       R4 R4 K8 ["rayAtPoint"]
       42 MOVE                             R5 R2
       43 MOVE                             R6 R3
       44 CALL                             R4 2 1
       45 JUMPIF                           R4 ; [+4]
       46 GETUPVAL                         R5 3
       47 LOADNIL                          R6
       48 CALL                             R5 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R5 6
       51 GETTABLEKS                       R5 R5 K9 ["raycastVisibleSurface"]
       53 MOVE                             R6 R4
       54 CALL                             R5 1 1
       55 JUMPIFNOT                        R5 ; [+72]
       56 GETTABLEKS                       R6 R5 K10 ["Instance"]
       58 LOADK                            R9 K11 ["Terrain"]
       59 NAMECALL                         R7 R6 K12 ["IsA"]
       61 CALL                             R7 2 1
       62 JUMPIFNOT                        R7 ; [+24]
       63 GETUPVAL                         R7 3
       64 GETTABLEKS                       R9 R5 K13 ["Position"]
       66 GETTABLEKS                       R10 R5 K14 ["Normal"]
       68 GETUPVAL                         R11 2
       69 GETTABLEKS                       R11 R11 K11 ["Terrain"]
       71 DUPTABLE                         R8 K17 [{"target", "frame"}]
       72 SETTABLEKS                       R11 R8 K15 ["target"]
       74 GETTABLEKS                       R12 R11 K18 ["CFrame"]
       76 GETUPVAL                         R14 7
       77 MOVE                             R15 R9
       78 MOVE                             R16 R10
       79 CALL                             R14 2 -1
       80 NAMECALL                         R12 R12 K19 ["ToObjectSpace"]
       82 CALL                             R12 -1 1
       83 SETTABLEKS                       R12 R8 K16 ["frame"]
       85 CALL                             R7 1 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R7 3
       88 DUPTABLE                         R8 K17 [{"target", "frame"}]
       89 SETTABLEKS                       R6 R8 K15 ["target"]
       91 GETTABLEKS                       R10 R6 K18 ["CFrame"]
       93 GETTABLEKS                       R12 R5 K13 ["Position"]
       95 NAMECALL                         R10 R10 K20 ["PointToObjectSpace"]
       97 CALL                             R10 2 1
       98 GETTABLEKS                       R11 R6 K18 ["CFrame"]
      100 GETTABLEKS                       R13 R5 K14 ["Normal"]
      102 NAMECALL                         R11 R11 K21 ["VectorToObjectSpace"]
      104 CALL                             R11 2 1
      105 GETTABLEKS                       R14 R11 K22 ["Y"]
      107 FASTCALL1                        MATH_ABS R14 ; [+2]
      108 GETIMPORT                        R13 K25 [math.abs]
      110 CALL                             R13 1 1
      111 LOADK                            R14 K26 [0.95]
      112 JUMPIFNOTLT                      R13 R14 ; [+3]
      114 LOADK                            R12 K27 [{0, 1, 0}]
      115 JUMP                             ; [+1]
      116 LOADK                            R12 K28 [{1, 0, 0}]
      117 GETIMPORT                        R13 K30 [CFrame.lookAt]
      119 MOVE                             R14 R10
      120 ADD                              R15 R10 R11
      121 MOVE                             R16 R12
      122 CALL                             R13 3 1
      123 MOVE                             R9 R13
      124 SETTABLEKS                       R9 R8 K16 ["frame"]
      126 CALL                             R7 1 0
      127 RETURN                           R0 0
      128 GETUPVAL                         R6 3
      129 LOADNIL                          R7
      130 CALL                             R6 1 0
      131 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 LOADK                            R0 K0 [-Infinity]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 MOVE                             R2 R1
       11 CALL                             R2 0 0
       12 GETUPVAL                         R2 7
       13 GETTABLEKS                       R2 R2 K1 ["RenderStepped"]
       15 MOVE                             R4 R1
       16 NAMECALL                         R2 R2 K2 ["Connect"]
       18 CALL                             R2 2 1
       19 NEWCLOSURE                       R3 P1
       20 CAPTURE                          VAL R2
       21 CLOSEUPVALS                      R0
       22 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useBinding"]
        3 LOADNIL                          R3
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["useEffect"]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R3
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 NEWTABLE                         R6 0 3
       19 MOVE                             R7 R0
       20 MOVE                             R8 R1
       21 MOVE                             R9 R3
       22 SETLIST                          R6 R7 3 [1]
       24 CALL                             R4 2 0
       25 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Workspace"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Annotations"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Parent"]
       23 GETTABLEKS                       R4 R4 K12 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K13 ["Tools"]
       30 GETTABLEKS                       R5 R5 K14 ["Comment"]
       32 GETTABLEKS                       R5 R5 K15 ["Capture"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K10 [require]
       37 GETTABLEKS                       R6 R2 K13 ["Tools"]
       39 GETTABLEKS                       R6 R6 K14 ["Comment"]
       41 GETTABLEKS                       R6 R6 K16 ["Types"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K10 [require]
       46 GETTABLEKS                       R7 R2 K13 ["Tools"]
       48 GETTABLEKS                       R7 R7 K16 ["Types"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K10 [require]
       53 GETTABLEKS                       R8 R2 K13 ["Tools"]
       55 GETTABLEKS                       R8 R8 K17 ["isOverEditorOrStudioUi"]
       57 CALL                             R7 1 1
       58 DUPCLOSURE                       R8 K18 [PROTO_0]
       59 DUPCLOSURE                       R9 K19 [PROTO_1]
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R8
       62 DUPCLOSURE                       R10 K20 [PROTO_5]
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R1
       65 CAPTURE                          VAL R8
       66 DUPCLOSURE                       R11 K21 [PROTO_9]
       67 CAPTURE                          VAL R3
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R0
       73 DUPTABLE                         R12 K24 [{"usePinPlacement", "usePreviewPlacement"}]
       74 SETTABLEKS                       R10 R12 K22 ["usePinPlacement"]
       76 SETTABLEKS                       R11 R12 K23 ["usePreviewPlacement"]
       78 RETURN                           R12 1
