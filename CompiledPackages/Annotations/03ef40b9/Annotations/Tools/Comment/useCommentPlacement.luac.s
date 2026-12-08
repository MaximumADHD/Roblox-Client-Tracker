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
       30 GETTABLEKS                       R4 R4 K8 ["isOverToolbarOrStudioUi"]
       32 MOVE                             R5 R1
       33 MOVE                             R6 R3
       34 GETUPVAL                         R7 5
       35 GETTABLEKS                       R7 R7 K4 ["current"]
       37 CALL                             R4 3 1
       38 JUMPIFNOT                        R4 ; [+4]
       39 GETUPVAL                         R4 3
       40 LOADNIL                          R5
       41 CALL                             R4 1 0
       42 RETURN                           R0 0
       43 GETUPVAL                         R4 4
       44 GETTABLEKS                       R4 R4 K9 ["rayAtPoint"]
       46 MOVE                             R5 R2
       47 MOVE                             R6 R3
       48 CALL                             R4 2 1
       49 JUMPIF                           R4 ; [+4]
       50 GETUPVAL                         R5 3
       51 LOADNIL                          R6
       52 CALL                             R5 1 0
       53 RETURN                           R0 0
       54 GETUPVAL                         R5 4
       55 GETTABLEKS                       R5 R5 K10 ["raycastVisibleSurface"]
       57 MOVE                             R6 R4
       58 CALL                             R5 1 1
       59 JUMPIFNOT                        R5 ; [+72]
       60 GETTABLEKS                       R6 R5 K11 ["Instance"]
       62 LOADK                            R9 K12 ["Terrain"]
       63 NAMECALL                         R7 R6 K13 ["IsA"]
       65 CALL                             R7 2 1
       66 JUMPIFNOT                        R7 ; [+24]
       67 GETUPVAL                         R7 3
       68 GETTABLEKS                       R9 R5 K14 ["Position"]
       70 GETTABLEKS                       R10 R5 K15 ["Normal"]
       72 GETUPVAL                         R11 2
       73 GETTABLEKS                       R11 R11 K12 ["Terrain"]
       75 DUPTABLE                         R8 K18 [{"target", "frame"}]
       76 SETTABLEKS                       R11 R8 K16 ["target"]
       78 GETTABLEKS                       R12 R11 K19 ["CFrame"]
       80 GETUPVAL                         R14 6
       81 MOVE                             R15 R9
       82 MOVE                             R16 R10
       83 CALL                             R14 2 -1
       84 NAMECALL                         R12 R12 K20 ["ToObjectSpace"]
       86 CALL                             R12 -1 1
       87 SETTABLEKS                       R12 R8 K17 ["frame"]
       89 CALL                             R7 1 0
       90 RETURN                           R0 0
       91 GETUPVAL                         R7 3
       92 DUPTABLE                         R8 K18 [{"target", "frame"}]
       93 SETTABLEKS                       R6 R8 K16 ["target"]
       95 GETTABLEKS                       R10 R6 K19 ["CFrame"]
       97 GETTABLEKS                       R12 R5 K14 ["Position"]
       99 NAMECALL                         R10 R10 K21 ["PointToObjectSpace"]
      101 CALL                             R10 2 1
      102 GETTABLEKS                       R11 R6 K19 ["CFrame"]
      104 GETTABLEKS                       R13 R5 K15 ["Normal"]
      106 NAMECALL                         R11 R11 K22 ["VectorToObjectSpace"]
      108 CALL                             R11 2 1
      109 GETTABLEKS                       R14 R11 K23 ["Y"]
      111 FASTCALL1                        MATH_ABS R14 ; [+2]
      112 GETIMPORT                        R13 K26 [math.abs]
      114 CALL                             R13 1 1
      115 LOADK                            R14 K27 [0.95]
      116 JUMPIFNOTLT                      R13 R14 ; [+3]
      118 LOADK                            R12 K28 [{0, 1, 0}]
      119 JUMP                             ; [+1]
      120 LOADK                            R12 K29 [{1, 0, 0}]
      121 GETIMPORT                        R13 K31 [CFrame.lookAt]
      123 MOVE                             R14 R10
      124 ADD                              R15 R10 R11
      125 MOVE                             R16 R12
      126 CALL                             R13 3 1
      127 MOVE                             R9 R13
      128 SETTABLEKS                       R9 R8 K17 ["frame"]
      130 CALL                             R7 1 0
      131 RETURN                           R0 0
      132 GETUPVAL                         R6 3
      133 LOADNIL                          R7
      134 CALL                             R6 1 0
      135 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+26]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+5]
        4 GETUPVAL                         R0 2
        5 LOADNIL                          R1
        6 CALL                             R0 1 0
        7 LOADNIL                          R0
        8 RETURN                           R0 1
        9 NEWCLOSURE                       R0 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U4
       14 MOVE                             R1 R0
       15 CALL                             R1 0 0
       16 GETUPVAL                         R1 1
       17 GETTABLEKS                       R1 R1 K0 ["target"]
       19 GETTABLEKS                       R1 R1 K1 ["AncestryChanged"]
       21 MOVE                             R3 R0
       22 NAMECALL                         R1 R1 K2 ["Connect"]
       24 CALL                             R1 2 1
       25 NEWCLOSURE                       R2 P1
       26 CAPTURE                          VAL R1
       27 RETURN                           R2 1
       28 LOADK                            R0 K3 [-Infinity]
       29 NEWCLOSURE                       R1 P2
       30 CAPTURE                          REF R0
       31 CAPTURE                          UPVAL U5
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U6
       35 CAPTURE                          UPVAL U7
       36 CAPTURE                          UPVAL U4
       37 MOVE                             R2 R1
       38 CALL                             R2 0 0
       39 GETUPVAL                         R2 8
       40 GETTABLEKS                       R2 R2 K4 ["RenderStepped"]
       42 MOVE                             R4 R1
       43 NAMECALL                         R2 R2 K2 ["Connect"]
       45 CALL                             R2 2 1
       46 NEWCLOSURE                       R3 P3
       47 CAPTURE                          VAL R2
       48 CLOSEUPVALS                      R0
       49 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["useBinding"]
        3 LOADNIL                          R5
        4 CALL                             R4 1 2
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["useEffect"]
        8 NEWCLOSURE                       R7 P0
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R5
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R3
       17 CAPTURE                          UPVAL U4
       18 NEWTABLE                         R8 0 5
       20 MOVE                             R9 R0
       21 MOVE                             R10 R1
       22 MOVE                             R11 R2
       23 MOVE                             R12 R3
       24 MOVE                             R13 R5
       25 SETLIST                          R8 R9 5 [1]
       27 CALL                             R6 2 0
       28 RETURN                           R4 1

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
       51 DUPCLOSURE                       R7 K17 [PROTO_0]
       52 DUPCLOSURE                       R8 K18 [PROTO_1]
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R7
       55 DUPCLOSURE                       R9 K19 [PROTO_7]
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R7
       59 CAPTURE                          VAL R4
       60 CAPTURE                          VAL R0
       61 RETURN                           R9 1
