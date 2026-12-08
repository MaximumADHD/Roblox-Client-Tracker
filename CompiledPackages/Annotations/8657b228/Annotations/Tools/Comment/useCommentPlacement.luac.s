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
        0 JUMPIFNOT                        R1 ; [+36]
        1 GETTABLEKS                       R2 R1 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R3 R1 K1 ["AbsoluteSize"]
        5 GETTABLEKS                       R4 R0 K2 ["X"]
        7 GETTABLEKS                       R5 R2 K2 ["X"]
        9 JUMPIFNOTLE                      R5 R4 ; [+27]
       11 GETTABLEKS                       R4 R0 K3 ["Y"]
       13 GETTABLEKS                       R5 R2 K3 ["Y"]
       15 JUMPIFNOTLE                      R5 R4 ; [+21]
       17 GETTABLEKS                       R4 R0 K2 ["X"]
       19 GETTABLEKS                       R6 R2 K2 ["X"]
       21 GETTABLEKS                       R7 R3 K2 ["X"]
       23 ADD                              R5 R6 R7
       24 JUMPIFNOTLT                      R4 R5 ; [+12]
       26 GETTABLEKS                       R4 R0 K3 ["Y"]
       28 GETTABLEKS                       R6 R2 K3 ["Y"]
       30 GETTABLEKS                       R7 R3 K3 ["Y"]
       32 ADD                              R5 R6 R7
       33 JUMPIFNOTLT                      R4 R5 ; [+3]
       35 LOADB                            R4 1
       36 RETURN                           R4 1
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R4 R0 K2 ["X"]
       40 GETTABLEKS                       R5 R0 K3 ["Y"]
       42 NAMECALL                         R2 R2 K4 ["GetGuiObjectsAtPosition"]
       44 CALL                             R2 3 3
       45 FORGPREP                         R2
       46 LOADK                            R9 K5 ["GuiObject"]
       47 NAMECALL                         R7 R6 K6 ["IsA"]
       49 CALL                             R7 2 1
       50 JUMPIFNOT                        R7 ; [+5]
       51 GETTABLEKS                       R7 R6 K7 ["Active"]
       53 JUMPIFNOT                        R7 ; [+2]
       54 LOADB                            R7 1
       55 RETURN                           R7 1
       56 FORGLOOP                         R2 2 ; [-11]
       58 LOADB                            R2 0
       59 RETURN                           R2 1

PROTO_3:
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

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K2 [os.clock]
        2 CALL                             R0 0 1
        3 GETUPVAL                         R2 0
        4 SUB                              R1 R0 R2
        5 LOADK                            R2 K3 [0.05]
        6 JUMPIFNOTLT                      R1 R2 ; [+2]
        8 RETURN                           R0 0
        9 SETUPVAL                         R0 0
       10 GETIMPORT                        R1 K6 [Vector2.new]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K7 ["X"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K8 ["Y"]
       18 CALL                             R1 2 1
       19 GETUPVAL                         R2 2
       20 GETTABLEKS                       R2 R2 K9 ["CurrentCamera"]
       22 JUMPIFNOT                        R2 ; [+12]
       23 GETUPVAL                         R3 3
       24 NAMECALL                         R3 R3 K10 ["IsActivatedWithExclusiveMouse"]
       26 CALL                             R3 1 1
       27 JUMPIFNOT                        R3 ; [+7]
       28 GETUPVAL                         R3 4
       29 MOVE                             R4 R1
       30 GETUPVAL                         R5 5
       31 GETTABLEKS                       R5 R5 K11 ["current"]
       33 CALL                             R3 2 1
       34 JUMPIFNOT                        R3 ; [+4]
       35 GETUPVAL                         R3 6
       36 LOADNIL                          R4
       37 CALL                             R3 1 0
       38 RETURN                           R0 0
       39 GETUPVAL                         R3 7
       40 GETTABLEKS                       R3 R3 K12 ["rayAtPoint"]
       42 MOVE                             R4 R2
       43 MOVE                             R5 R1
       44 CALL                             R3 2 1
       45 JUMPIF                           R3 ; [+4]
       46 GETUPVAL                         R4 6
       47 LOADNIL                          R5
       48 CALL                             R4 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R4 7
       51 GETTABLEKS                       R4 R4 K13 ["raycastVisibleSurface"]
       53 MOVE                             R5 R3
       54 CALL                             R4 1 1
       55 JUMPIFNOT                        R4 ; [+72]
       56 GETTABLEKS                       R5 R4 K14 ["Instance"]
       58 LOADK                            R8 K15 ["Terrain"]
       59 NAMECALL                         R6 R5 K16 ["IsA"]
       61 CALL                             R6 2 1
       62 JUMPIFNOT                        R6 ; [+24]
       63 GETUPVAL                         R6 6
       64 GETTABLEKS                       R8 R4 K17 ["Position"]
       66 GETTABLEKS                       R9 R4 K18 ["Normal"]
       68 GETUPVAL                         R10 2
       69 GETTABLEKS                       R10 R10 K15 ["Terrain"]
       71 DUPTABLE                         R7 K21 [{"target", "frame"}]
       72 SETTABLEKS                       R10 R7 K19 ["target"]
       74 GETTABLEKS                       R11 R10 K22 ["CFrame"]
       76 GETUPVAL                         R13 8
       77 MOVE                             R14 R8
       78 MOVE                             R15 R9
       79 CALL                             R13 2 -1
       80 NAMECALL                         R11 R11 K23 ["ToObjectSpace"]
       82 CALL                             R11 -1 1
       83 SETTABLEKS                       R11 R7 K20 ["frame"]
       85 CALL                             R6 1 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R6 6
       88 DUPTABLE                         R7 K21 [{"target", "frame"}]
       89 SETTABLEKS                       R5 R7 K19 ["target"]
       91 GETTABLEKS                       R9 R5 K22 ["CFrame"]
       93 GETTABLEKS                       R11 R4 K17 ["Position"]
       95 NAMECALL                         R9 R9 K24 ["PointToObjectSpace"]
       97 CALL                             R9 2 1
       98 GETTABLEKS                       R10 R5 K22 ["CFrame"]
      100 GETTABLEKS                       R12 R4 K18 ["Normal"]
      102 NAMECALL                         R10 R10 K25 ["VectorToObjectSpace"]
      104 CALL                             R10 2 1
      105 GETTABLEKS                       R13 R10 K8 ["Y"]
      107 FASTCALL1                        MATH_ABS R13 ; [+2]
      108 GETIMPORT                        R12 K28 [math.abs]
      110 CALL                             R12 1 1
      111 LOADK                            R13 K29 [0.95]
      112 JUMPIFNOTLT                      R12 R13 ; [+3]
      114 LOADK                            R11 K30 [{0, 1, 0}]
      115 JUMP                             ; [+1]
      116 LOADK                            R11 K31 [{1, 0, 0}]
      117 GETIMPORT                        R12 K33 [CFrame.lookAt]
      119 MOVE                             R13 R9
      120 ADD                              R14 R9 R10
      121 MOVE                             R15 R11
      122 CALL                             R12 3 1
      123 MOVE                             R8 R12
      124 SETTABLEKS                       R8 R7 K20 ["frame"]
      126 CALL                             R6 1 0
      127 RETURN                           R0 0
      128 GETUPVAL                         R5 6
      129 LOADNIL                          R6
      130 CALL                             R5 1 0
      131 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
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
       28 GETUPVAL                         R0 5
       29 NAMECALL                         R0 R0 K3 ["GetMouse"]
       31 CALL                             R0 1 1
       32 LOADK                            R1 K4 [-Infinity]
       33 NEWCLOSURE                       R2 P2
       34 CAPTURE                          REF R1
       35 CAPTURE                          VAL R0
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          UPVAL U6
       39 CAPTURE                          UPVAL U7
       40 CAPTURE                          UPVAL U2
       41 CAPTURE                          UPVAL U8
       42 CAPTURE                          UPVAL U4
       43 MOVE                             R3 R2
       44 CALL                             R3 0 0
       45 GETUPVAL                         R3 9
       46 GETTABLEKS                       R3 R3 K5 ["RenderStepped"]
       48 MOVE                             R5 R2
       49 NAMECALL                         R3 R3 K2 ["Connect"]
       51 CALL                             R3 2 1
       52 NEWCLOSURE                       R4 P3
       53 CAPTURE                          VAL R3
       54 CLOSEUPVALS                      R1
       55 RETURN                           R4 1

PROTO_8:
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
       18 CAPTURE                          UPVAL U5
       19 NEWTABLE                         R8 0 5
       21 MOVE                             R9 R0
       22 MOVE                             R10 R1
       23 MOVE                             R11 R2
       24 MOVE                             R12 R3
       25 MOVE                             R13 R5
       26 SETLIST                          R8 R9 5 [1]
       28 CALL                             R6 2 0
       29 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CoreGui"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["RunService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Workspace"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 LOADK                            R5 K8 ["Annotations"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstAncestor"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R3 K12 ["Parent"]
       29 GETTABLEKS                       R5 R5 K13 ["React"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R3 K14 ["Tools"]
       36 GETTABLEKS                       R6 R6 K15 ["Comment"]
       38 GETTABLEKS                       R6 R6 K16 ["Capture"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K11 [require]
       43 GETTABLEKS                       R7 R3 K14 ["Tools"]
       45 GETTABLEKS                       R7 R7 K15 ["Comment"]
       47 GETTABLEKS                       R7 R7 K17 ["Types"]
       49 CALL                             R6 1 1
       50 DUPCLOSURE                       R7 K18 [PROTO_0]
       51 DUPCLOSURE                       R8 K19 [PROTO_1]
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R7
       54 DUPCLOSURE                       R9 K20 [PROTO_2]
       55 CAPTURE                          VAL R0
       56 DUPCLOSURE                       R10 K21 [PROTO_8]
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R9
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R1
       63 RETURN                           R10 1
