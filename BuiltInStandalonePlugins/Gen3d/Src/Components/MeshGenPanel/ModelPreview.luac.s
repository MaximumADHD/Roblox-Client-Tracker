PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+2]
        5 RETURN                           R0 0
        6 GETIMPORT                        R1 K3 [Instance.new]
        8 LOADK                            R2 K4 ["Model"]
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K5 ["model"]
       13 NAMECALL                         R2 R2 K6 ["Clone"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R1 R2 K7 ["Parent"]
       18 GETUPVAL                         R2 2
       19 GETUPVAL                         R3 3
       20 GETTABLEKS                       R3 R3 K8 ["getBoundingSphere"]
       22 MOVE                             R4 R1
       23 CALL                             R3 1 -1
       24 CALL                             R2 -1 0
       25 SETTABLEKS                       R0 R1 K7 ["Parent"]
       27 NEWCLOSURE                       R2 P0
       28 CAPTURE                          VAL R1
       29 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R0 K1 ["Y"]
        5 LOADN                            R3 0
        6 JUMPIFNOTLT                      R3 R2 ; [+7]
        8 GETTABLEKS                       R2 R0 K2 ["X"]
       10 GETTABLEKS                       R3 R0 K1 ["Y"]
       12 DIV                              R1 R2 R3
       13 JUMP                             ; [+1]
       14 LOADN                            R1 1
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K3 ["getFitDistance"]
       18 GETUPVAL                         R3 2
       19 GETTABLEKS                       R3 R3 K4 ["radius"]
       21 LOADN                            R4 30
       22 MOVE                             R5 R1
       23 CALL                             R2 3 1
       24 GETUPVAL                         R3 3
       25 GETIMPORT                        R4 K7 [CFrame.lookAt]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K8 ["center"]
       30 GETUPVAL                         R8 1
       31 GETTABLEKS                       R8 R8 K9 ["getCameraDirection"]
       33 LOADK                            R9 K10 [0.17453292519943295]
       34 GETUPVAL                         R10 4
       35 CALL                             R8 2 1
       36 MUL                              R7 R8 R2
       37 ADD                              R5 R6 R7
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K8 ["center"]
       41 CALL                             R4 2 1
       42 SETTABLEKS                       R4 R3 K5 ["CFrame"]
       44 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MULK                             R2 R0 K0 [0.36]
        2 ADD                              R1 R1 R2
        3 SETUPVAL                         R1 0
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 JUMPIFEQKNIL                     R0 ; [+6]
        8 JUMPIFEQKNIL                     R1 ; [+4]
       10 GETUPVAL                         R2 2
       11 JUMPIFNOTEQKNIL                  R2 ; [+2]
       13 RETURN                           R0 0
       14 LOADK                            R2 K1 [0.7853981633974483]
       15 NEWCLOSURE                       R3 P0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          VAL R1
       20 CAPTURE                          REF R2
       21 LOADN                            R4 30
       22 SETTABLEKS                       R4 R1 K2 ["FieldOfView"]
       24 SETTABLEKS                       R1 R0 K3 ["CurrentCamera"]
       26 MOVE                             R4 R3
       27 CALL                             R4 0 0
       28 GETUPVAL                         R4 4
       29 GETTABLEKS                       R4 R4 K4 ["RenderStepped"]
       31 NEWCLOSURE                       R6 P1
       32 CAPTURE                          REF R2
       33 CAPTURE                          VAL R3
       34 NAMECALL                         R4 R4 K5 ["Connect"]
       36 CALL                             R4 2 1
       37 NEWCLOSURE                       R5 P2
       38 CAPTURE                          VAL R4
       39 CLOSEUPVALS                      R2
       40 RETURN                           R5 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useRef"]
        8 LOADNIL                          R3
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K1 ["useState"]
       13 LOADNIL                          R4
       14 CALL                             R3 1 2
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K2 ["useEffect"]
       18 NEWCLOSURE                       R6 P0
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R4
       22 CAPTURE                          UPVAL U1
       23 NEWTABLE                         R7 0 1
       25 GETTABLEKS                       R8 R0 K3 ["model"]
       27 SETLIST                          R7 R8 1 [1]
       29 CALL                             R5 2 0
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K2 ["useEffect"]
       33 NEWCLOSURE                       R6 P1
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R3
       37 CAPTURE                          UPVAL U1
       38 CAPTURE                          UPVAL U2
       39 NEWTABLE                         R7 0 1
       41 MOVE                             R8 R3
       42 SETLIST                          R7 R8 1 [1]
       44 CALL                             R5 2 0
       45 GETUPVAL                         R5 0
       46 GETTABLEKS                       R5 R5 K4 ["createElement"]
       48 LOADK                            R6 K5 ["ViewportFrame"]
       49 NEWTABLE                         R7 8 0
       51 GETIMPORT                        R8 K8 [UDim2.fromScale]
       53 LOADN                            R9 1
       54 LOADN                            R10 1
       55 CALL                             R8 2 1
       56 SETTABLEKS                       R8 R7 K9 ["Size"]
       58 LOADN                            R8 1
       59 SETTABLEKS                       R8 R7 K10 ["BackgroundTransparency"]
       61 GETTABLEKS                       R8 R0 K11 ["ZIndex"]
       63 SETTABLEKS                       R8 R7 K11 ["ZIndex"]
       65 SETTABLEKS                       R1 R7 K12 ["ref"]
       67 GETUPVAL                         R8 0
       68 GETTABLEKS                       R8 R8 K13 ["Tag"]
       70 LOADK                            R9 K14 ["data-testid=MeshGenModelPreview"]
       71 SETTABLE                         R9 R7 R8
       72 DUPTABLE                         R8 K16 [{"Camera"}]
       73 GETUPVAL                         R9 0
       74 GETTABLEKS                       R9 R9 K4 ["createElement"]
       76 LOADK                            R10 K15 ["Camera"]
       77 DUPTABLE                         R11 K17 [{"ref"}]
       78 SETTABLEKS                       R2 R11 K12 ["ref"]
       80 CALL                             R9 2 1
       81 SETTABLEKS                       R9 R8 K15 ["Camera"]
       83 CALL                             R5 3 -1
       84 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Components"]
       19 GETTABLEKS                       R3 R3 K12 ["MeshGenPanel"]
       21 GETTABLEKS                       R3 R3 K13 ["ModelPreviewUtils"]
       23 CALL                             R2 1 1
       24 GETIMPORT                        R3 K9 [require]
       26 GETTABLEKS                       R4 R1 K14 ["Packages"]
       28 GETTABLEKS                       R4 R4 K15 ["React"]
       30 CALL                             R3 1 1
       31 DUPCLOSURE                       R4 K16 [PROTO_6]
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R0
       35 RETURN                           R4 1
