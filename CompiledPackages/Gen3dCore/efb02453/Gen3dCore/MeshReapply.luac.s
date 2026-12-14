PROTO_0:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["[^%w_]"]
        4 LOADK                            R4 K4 ["_"]
        5 CALL                             R1 3 1
        6 GETIMPORT                        R2 K2 [string.gsub]
        8 MOVE                             R3 R1
        9 LOADK                            R4 K5 ["_+"]
       10 LOADK                            R5 K4 ["_"]
       11 CALL                             R2 3 1
       12 MOVE                             R1 R2
       13 GETIMPORT                        R2 K2 [string.gsub]
       15 MOVE                             R3 R1
       16 LOADK                            R4 K6 ["^_+"]
       17 LOADK                            R5 K7 [""]
       18 CALL                             R2 3 1
       19 MOVE                             R1 R2
       20 GETIMPORT                        R2 K2 [string.gsub]
       22 MOVE                             R3 R1
       23 LOADK                            R4 K8 ["_+$"]
       24 LOADK                            R5 K7 [""]
       25 CALL                             R2 3 1
       26 MOVE                             R1 R2
       27 JUMPIFNOTEQKS                    R1 K7 [""] ; [+3]
       29 LOADK                            R2 K9 ["mesh"]
       30 RETURN                           R2 1
       31 LOADN                            R4 1
       32 LOADN                            R5 24
       33 FASTCALL3                        STRING_SUB R1 R4 R5
       35 MOVE                             R3 R1
       36 GETIMPORT                        R2 K11 [string.sub]
       38 CALL                             R2 3 1
       39 RETURN                           R2 1

PROTO_1:
        0 LOADK                            R2 K0 ["G3D%*_%*"]
        1 MOVE                             R4 R0
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["sanitizeName"]
        5 MOVE                             R6 R1
        6 CALL                             R5 1 1
        7 NAMECALL                         R2 R2 K2 ["format"]
        9 CALL                             R2 3 1
       10 RETURN                           R2 1

PROTO_2:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^G3D(%d+)_"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+6]
        6 FASTCALL1                        TONUMBER R1 ; [+3]
        7 MOVE                             R3 R1
        8 GETIMPORT                        R2 K5 [tonumber]
       10 CALL                             R2 1 1
       11 RETURN                           R2 1
       12 LOADNIL                          R2
       13 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 LOADK                            R4 K0 ["MeshPart"]
        3 NAMECALL                         R2 R0 K1 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+7]
        7 FASTCALL2                        TABLE_INSERT R1 R0 ; [+5]
        9 MOVE                             R3 R1
       10 MOVE                             R4 R0
       11 GETIMPORT                        R2 K4 [table.insert]
       13 CALL                             R2 2 0
       14 NAMECALL                         R2 R0 K5 ["GetDescendants"]
       16 CALL                             R2 1 3
       17 FORGPREP                         R2
       18 LOADK                            R9 K0 ["MeshPart"]
       19 NAMECALL                         R7 R6 K1 ["IsA"]
       21 CALL                             R7 2 1
       22 JUMPIFNOT                        R7 ; [+7]
       23 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       25 MOVE                             R8 R1
       26 MOVE                             R9 R6
       27 GETIMPORT                        R7 K4 [table.insert]
       29 CALL                             R7 2 0
       30 FORGLOOP                         R2 2 ; [-13]
       32 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 LOADK                            R4 K0 ["BasePart"]
        3 NAMECALL                         R2 R0 K1 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+7]
        7 FASTCALL2                        TABLE_INSERT R1 R0 ; [+5]
        9 MOVE                             R3 R1
       10 MOVE                             R4 R0
       11 GETIMPORT                        R2 K4 [table.insert]
       13 CALL                             R2 2 0
       14 NAMECALL                         R2 R0 K5 ["GetDescendants"]
       16 CALL                             R2 1 3
       17 FORGPREP                         R2
       18 LOADK                            R9 K0 ["BasePart"]
       19 NAMECALL                         R7 R6 K1 ["IsA"]
       21 CALL                             R7 2 1
       22 JUMPIFNOT                        R7 ; [+7]
       23 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       25 MOVE                             R8 R1
       26 MOVE                             R9 R6
       27 GETIMPORT                        R7 K4 [table.insert]
       29 CALL                             R7 2 0
       30 FORGLOOP                         R2 2 ; [-13]
       32 RETURN                           R1 1

PROTO_5:
        0 LOADK                            R3 K0 ["MeshPart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 1
        6 LOADNIL                          R1
        7 NAMECALL                         R2 R0 K2 ["GetDescendants"]
        9 CALL                             R2 1 3
       10 FORGPREP                         R2
       11 LOADK                            R9 K0 ["MeshPart"]
       12 NAMECALL                         R7 R6 K1 ["IsA"]
       14 CALL                             R7 2 1
       15 JUMPIFNOT                        R7 ; [+4]
       16 JUMPIFNOT                        R1 ; [+2]
       17 LOADNIL                          R7
       18 RETURN                           R7 1
       19 MOVE                             R1 R6
       20 FORGLOOP                         R2 2 ; [-10]
       22 RETURN                           R1 1

PROTO_6:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTEQKN                    R2 K0 [1] ; [+3]
        3 GETTABLEN                        R1 R0 1
        4 RETURN                           R1 1
        5 LOADNIL                          R1
        6 RETURN                           R1 1

PROTO_7:
        0 LOADK                            R4 K0 ["MeshPart"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+62]
        5 GETUPVAL                         R3 0
        6 FASTCALL2                        TABLE_INSERT R3 R0 ; [+4]
        8 MOVE                             R4 R0
        9 GETIMPORT                        R2 K4 [table.insert]
       11 CALL                             R2 2 0
       12 GETTABLEKS                       R2 R0 K5 ["Parent"]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K6 ["parseTokenIndex"]
       17 GETTABLEKS                       R4 R0 K7 ["Name"]
       19 CALL                             R3 1 1
       20 JUMPIFNOTEQKN                    R3 K8 [1] ; [+9]
       22 GETUPVAL                         R4 2
       23 FASTCALL2                        TABLE_INSERT R4 R0 ; [+4]
       25 MOVE                             R5 R0
       26 GETIMPORT                        R3 K4 [table.insert]
       28 CALL                             R3 2 0
       29 JUMP                             ; [+16]
       30 JUMPIFNOT                        R2 ; [+15]
       31 GETUPVAL                         R3 1
       32 GETTABLEKS                       R3 R3 K6 ["parseTokenIndex"]
       34 GETTABLEKS                       R4 R2 K7 ["Name"]
       36 CALL                             R3 1 1
       37 JUMPIFNOTEQKN                    R3 K8 [1] ; [+8]
       39 GETUPVAL                         R4 3
       40 FASTCALL2                        TABLE_INSERT R4 R0 ; [+4]
       42 MOVE                             R5 R0
       43 GETIMPORT                        R3 K4 [table.insert]
       45 CALL                             R3 2 0
       46 GETUPVAL                         R3 4
       47 JUMPIFNOTLT                      R1 R3 ; [+9]
       49 SETUPVAL                         R1 4
       50 NEWTABLE                         R3 0 1
       52 MOVE                             R4 R0
       53 SETLIST                          R3 R4 1 [1]
       55 SETUPVAL                         R3 5
       56 JUMP                             ; [+10]
       57 GETUPVAL                         R3 4
       58 JUMPIFNOTEQ                      R1 R3 ; [+8]
       60 GETUPVAL                         R4 5
       61 FASTCALL2                        TABLE_INSERT R4 R0 ; [+4]
       63 MOVE                             R5 R0
       64 GETIMPORT                        R3 K4 [table.insert]
       66 CALL                             R3 2 0
       67 NAMECALL                         R2 R0 K9 ["GetChildren"]
       69 CALL                             R2 1 3
       70 FORGPREP                         R2
       71 GETUPVAL                         R7 6
       72 MOVE                             R8 R6
       73 ADDK                             R9 R1 K8 [1]
       74 CALL                             R7 2 0
       75 FORGLOOP                         R2 2 ; [-5]
       77 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWTABLE                         R3 0 0
        6 NEWTABLE                         R4 0 0
        8 LOADK                            R5 K0 [Infinity]
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          VAL R1
       11 CAPTURE                          UPVAL U0
       12 CAPTURE                          VAL R2
       13 CAPTURE                          VAL R3
       14 CAPTURE                          REF R5
       15 CAPTURE                          REF R4
       16 CAPTURE                          VAL R6
       17 MOVE                             R7 R0
       18 LOADNIL                          R8
       19 LOADNIL                          R9
       20 FORGPREP                         R7
       21 MOVE                             R12 R6
       22 MOVE                             R13 R11
       23 LOADN                            R14 0
       24 CALL                             R12 2 0
       25 FORGLOOP                         R7 2 ; [-5]
       27 LENGTH                           R8 R1
       28 JUMPIFNOTEQKN                    R8 K1 [1] ; [+3]
       30 GETTABLEN                        R7 R1 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R7
       33 JUMPIF                           R7 ; [+21]
       34 LENGTH                           R8 R2
       35 JUMPIFNOTEQKN                    R8 K1 [1] ; [+3]
       37 GETTABLEN                        R7 R2 1
       38 JUMP                             ; [+1]
       39 LOADNIL                          R7
       40 JUMPIF                           R7 ; [+14]
       41 LENGTH                           R8 R3
       42 JUMPIFNOTEQKN                    R8 K1 [1] ; [+3]
       44 GETTABLEN                        R7 R3 1
       45 JUMP                             ; [+1]
       46 LOADNIL                          R7
       47 JUMPIF                           R7 ; [+7]
       48 MOVE                             R8 R4
       49 LENGTH                           R9 R8
       50 JUMPIFNOTEQKN                    R9 K1 [1] ; [+3]
       52 GETTABLEN                        R7 R8 1
       53 JUMP                             ; [+1]
       54 LOADNIL                          R7
       55 CLOSEUPVALS                      R4
       56 RETURN                           R7 1

PROTO_9:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["Folder"]
        3 CALL                             R1 1 1
        4 LOADK                            R2 K4 ["Gen3dReapplySnapshot"]
        5 SETTABLEKS                       R2 R1 K5 ["Name"]
        7 LOADB                            R2 0
        8 SETTABLEKS                       R2 R1 K6 ["Archivable"]
       10 MOVE                             R2 R0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 LOADK                            R9 K7 ["MeshPart"]
       15 NAMECALL                         R7 R6 K8 ["IsA"]
       17 CALL                             R7 2 1
       18 JUMPIFNOT                        R7 ; [+21]
       19 LOADK                            R9 K9 ["SurfaceAppearance"]
       20 NAMECALL                         R7 R6 K10 ["FindFirstChildOfClass"]
       22 CALL                             R7 2 1
       23 JUMPIFNOT                        R7 ; [+4]
       24 NAMECALL                         R8 R7 K11 ["Clone"]
       26 CALL                             R8 1 1
       27 JUMP                             ; [+1]
       28 LOADNIL                          R8
       29 NAMECALL                         R9 R6 K11 ["Clone"]
       31 CALL                             R9 1 1
       32 NAMECALL                         R10 R9 K12 ["ClearAllChildren"]
       34 CALL                             R10 1 0
       35 JUMPIFNOT                        R8 ; [+2]
       36 SETTABLEKS                       R9 R8 K13 ["Parent"]
       38 SETTABLEKS                       R1 R9 K13 ["Parent"]
       40 FORGLOOP                         R2 2 ; [-27]
       42 RETURN                           R1 1

PROTO_10:
        0 JUMPIFNOT                        R1 ; [+8]
        1 LOADK                            R4 K0 ["BasePart"]
        2 NAMECALL                         R2 R0 K1 ["IsA"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+3]
        6 GETTABLEKS                       R2 R0 K2 ["CFrame"]
        8 RETURN                           R2 1
        9 NAMECALL                         R2 R0 K3 ["GetPivot"]
       11 CALL                             R2 1 -1
       12 RETURN                           R2 -1

PROTO_11:
        0 LOADK                            R4 K0 ["PVInstance"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+2]
        5 LOADB                            R2 0
        6 RETURN                           R2 1
        7 LOADB                            R2 0
        8 JUMPIFEQKNIL                     R1 ; [+7]
       10 GETTABLEKS                       R3 R1 K2 ["primaryOnly"]
       12 JUMPIFEQKB                       R3 TRUE ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 JUMPIFNOT                        R2 ; [+8]
       17 LOADK                            R6 K3 ["BasePart"]
       18 NAMECALL                         R4 R0 K1 ["IsA"]
       20 CALL                             R4 2 1
       21 JUMPIFNOT                        R4 ; [+3]
       22 GETTABLEKS                       R3 R0 K4 ["CFrame"]
       24 JUMP                             ; [+3]
       25 NAMECALL                         R3 R0 K5 ["GetPivot"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K6 ["Rotation"]
       30 GETIMPORT                        R5 K8 [CFrame.new]
       32 CALL                             R5 0 1
       33 LOADK                            R6 K9 [0.001]
       34 NAMECALL                         R3 R3 K10 ["FuzzyEq"]
       36 CALL                             R3 3 -1
       37 RETURN                           R3 -1

PROTO_12:
        0 LOADB                            R2 0
        1 JUMPIFEQKNIL                     R1 ; [+7]
        3 GETTABLEKS                       R3 R1 K0 ["primaryOnly"]
        5 JUMPIFEQKB                       R3 TRUE ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 LOADB                            R3 0
       10 JUMPIFEQKNIL                     R1 ; [+7]
       12 GETTABLEKS                       R4 R1 K1 ["allowNonMeshParts"]
       14 JUMPIFEQKB                       R4 TRUE ; [+2]
       16 LOADB                            R3 0 +1
       17 LOADB                            R3 1
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K2 ["collectPartsInOrder"]
       21 MOVE                             R5 R0
       22 CALL                             R4 1 1
       23 LOADB                            R5 0
       24 MOVE                             R6 R4
       25 LOADNIL                          R7
       26 LOADNIL                          R8
       27 FORGPREP                         R6
       28 JUMPIFNOT                        R2 ; [+3]
       29 LOADN                            R11 1
       30 JUMPIFLT                         R11 R9 ; [+11]
       32 LOADK                            R13 K3 ["MeshPart"]
       33 NAMECALL                         R11 R10 K4 ["IsA"]
       35 CALL                             R11 2 1
       36 JUMPIF                           R11 ; [+1]
       37 JUMPIFNOT                        R3 ; [+2]
       38 LOADB                            R5 1
       39 JUMP                             ; [+2]
       40 FORGLOOP                         R6 2 ; [-13]
       42 JUMPIF                           R5 ; [+2]
       43 LOADNIL                          R6
       44 RETURN                           R6 1
       45 LOADK                            R8 K5 ["PVInstance"]
       46 NAMECALL                         R6 R0 K4 ["IsA"]
       48 CALL                             R6 2 1
       49 JUMPIF                           R6 ; [+3]
       50 GETIMPORT                        R6 K8 [CFrame.identity]
       52 RETURN                           R6 1
       53 JUMPIFNOT                        R2 ; [+8]
       54 LOADK                            R9 K9 ["BasePart"]
       55 NAMECALL                         R7 R0 K4 ["IsA"]
       57 CALL                             R7 2 1
       58 JUMPIFNOT                        R7 ; [+3]
       59 GETTABLEKS                       R6 R0 K6 ["CFrame"]
       61 JUMP                             ; [+3]
       62 NAMECALL                         R6 R0 K10 ["GetPivot"]
       64 CALL                             R6 1 1
       65 JUMPIFEQKNIL                     R1 ; [+14]
       67 GETTABLEKS                       R7 R1 K11 ["allowRotatedParts"]
       69 JUMPIFNOT                        R7 ; [+10]
       70 GETIMPORT                        R8 K13 [CFrame.new]
       72 GETTABLEKS                       R9 R6 K14 ["Position"]
       74 CALL                             R8 1 1
       75 NAMECALL                         R9 R6 K15 ["Inverse"]
       77 CALL                             R9 1 1
       78 MUL                              R7 R8 R9
       79 RETURN                           R7 1
       80 MOVE                             R7 R4
       81 LOADNIL                          R8
       82 LOADNIL                          R9
       83 FORGPREP                         R7
       84 JUMPIFNOT                        R2 ; [+3]
       85 LOADN                            R12 1
       86 JUMPIFLT                         R12 R10 ; [+21]
       88 LOADK                            R14 K3 ["MeshPart"]
       89 NAMECALL                         R12 R11 K4 ["IsA"]
       91 CALL                             R12 2 1
       92 JUMPIFNOT                        R12 ; [+13]
       93 GETTABLEKS                       R12 R11 K6 ["CFrame"]
       95 GETTABLEKS                       R12 R12 K16 ["Rotation"]
       97 GETTABLEKS                       R14 R6 K16 ["Rotation"]
       99 LOADK                            R15 K17 [0.0001]
      100 NAMECALL                         R12 R12 K18 ["FuzzyEq"]
      102 CALL                             R12 3 1
      103 JUMPIF                           R12 ; [+2]
      104 LOADNIL                          R12
      105 RETURN                           R12 1
      106 FORGLOOP                         R7 2 ; [-23]
      108 GETIMPORT                        R8 K13 [CFrame.new]
      110 GETTABLEKS                       R9 R6 K14 ["Position"]
      112 CALL                             R8 1 1
      113 NAMECALL                         R9 R6 K15 ["Inverse"]
      115 CALL                             R9 1 1
      116 MUL                              R7 R8 R9
      117 RETURN                           R7 1

PROTO_13:
        0 LOADB                            R2 0
        1 JUMPIFEQKNIL                     R1 ; [+7]
        3 GETTABLEKS                       R3 R1 K0 ["primaryOnly"]
        5 JUMPIFEQKB                       R3 TRUE ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K1 ["getDerotation"]
       12 MOVE                             R4 R0
       13 MOVE                             R5 R1
       14 CALL                             R3 2 1
       15 JUMPIF                           R3 ; [+2]
       16 LOADNIL                          R4
       17 RETURN                           R4 1
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K2 ["collectPartsInOrder"]
       21 MOVE                             R5 R0
       22 CALL                             R4 1 1
       23 LOADK                            R8 K3 ["PVInstance"]
       24 NAMECALL                         R6 R0 K4 ["IsA"]
       26 CALL                             R6 2 1
       27 JUMPIFNOT                        R6 ; [+2]
       28 MOVE                             R5 R0
       29 JUMP                             ; [+1]
       30 LOADNIL                          R5
       31 NEWTABLE                         R6 0 0
       33 JUMPIFNOT                        R5 ; [+29]
       34 JUMPIF                           R2 ; [+28]
       35 NAMECALL                         R7 R5 K5 ["GetPivot"]
       37 CALL                             R7 1 1
       38 GETTABLEKS                       R7 R7 K6 ["Rotation"]
       40 MOVE                             R8 R4
       41 LOADNIL                          R9
       42 LOADNIL                          R10
       43 FORGPREP                         R8
       44 LOADK                            R15 K7 ["MeshPart"]
       45 NAMECALL                         R13 R12 K4 ["IsA"]
       47 CALL                             R13 2 1
       48 JUMPIFNOT                        R13 ; [+12]
       49 GETTABLEKS                       R13 R12 K8 ["CFrame"]
       51 GETTABLEKS                       R13 R13 K6 ["Rotation"]
       53 MOVE                             R15 R7
       54 LOADK                            R16 K9 [0.0001]
       55 NAMECALL                         R13 R13 K10 ["FuzzyEq"]
       57 CALL                             R13 3 1
       58 JUMPIF                           R13 ; [+2]
       59 LOADB                            R13 1
       60 SETTABLE                         R13 R6 R11
       61 FORGLOOP                         R8 2 ; [-18]
       63 GETIMPORT                        R8 K12 [next]
       65 MOVE                             R9 R6
       66 CALL                             R8 1 1
       67 JUMPIFEQKNIL                     R8 ; [+3]
       69 MOVE                             R7 R6
       70 JUMP                             ; [+1]
       71 LOADNIL                          R7
       72 JUMPIFNOT                        R5 ; [+19]
       73 JUMPIFNOT                        R2 ; [+11]
       74 LOADK                            R10 K13 ["BasePart"]
       75 NAMECALL                         R8 R0 K4 ["IsA"]
       77 CALL                             R8 2 1
       78 JUMPIFNOT                        R8 ; [+6]
       79 GETTABLEKS                       R9 R0 K8 ["CFrame"]
       81 MUL                              R8 R3 R9
       82 SETTABLEKS                       R8 R0 K8 ["CFrame"]
       84 JUMP                             ; [+7]
       85 NAMECALL                         R11 R5 K5 ["GetPivot"]
       87 CALL                             R11 1 1
       88 MUL                              R10 R3 R11
       89 NAMECALL                         R8 R5 K14 ["PivotTo"]
       91 CALL                             R8 2 0
       92 JUMPIFNOT                        R5 ; [+6]
       93 NAMECALL                         R8 R5 K5 ["GetPivot"]
       95 CALL                             R8 1 1
       96 GETTABLEKS                       R8 R8 K15 ["Position"]
       98 JUMP                             ; [+1]
       99 LOADK                            R8 K16 [{0, 0, 0}]
      100 NEWTABLE                         R9 0 0
      102 NEWTABLE                         R10 0 0
      104 NEWTABLE                         R11 0 0
      106 NEWTABLE                         R12 0 0
      108 NEWTABLE                         R13 0 0
      110 LOADB                            R14 0
      111 JUMPIFEQKNIL                     R1 ; [+7]
      113 GETTABLEKS                       R15 R1 K17 ["tolerateDroppedInvisibleParts"]
      115 JUMPIFEQKB                       R15 TRUE ; [+2]
      117 LOADB                            R14 0 +1
      118 LOADB                            R14 1
      119 MOVE                             R15 R4
      120 LOADNIL                          R16
      121 LOADNIL                          R17
      122 FORGPREP                         R15
      123 GETUPVAL                         R20 0
      124 GETTABLEKS                       R20 R20 K18 ["makeToken"]
      126 MOVE                             R21 R18
      127 GETTABLEKS                       R22 R19 K19 ["Name"]
      129 CALL                             R20 2 1
      130 GETTABLEKS                       R21 R19 K19 ["Name"]
      132 SETTABLE                         R21 R10 R18
      133 GETTABLEKS                       R22 R19 K15 ["Position"]
      135 SUB                              R21 R22 R8
      136 SETTABLE                         R21 R11 R18
      137 GETTABLEKS                       R21 R19 K20 ["Size"]
      139 SETTABLE                         R21 R12 R18
      140 SETTABLE                         R20 R9 R18
      141 SETTABLEKS                       R20 R19 K19 ["Name"]
      143 JUMPIFNOT                        R14 ; [+7]
      144 GETTABLEKS                       R21 R19 K21 ["Transparency"]
      146 LOADN                            R22 1
      147 JUMPIFNOTLE                      R22 R21 ; [+3]
      149 LOADB                            R21 1
      150 SETTABLE                         R21 R13 R18
      151 FORGLOOP                         R15 2 ; [-29]
      153 DUPTABLE                         R15 K29 [{"tokens", "originalNames", "relativePositions", "sizes", "snapshot", "primaryOnly", "baked", "optional"}]
      154 SETTABLEKS                       R9 R15 K22 ["tokens"]
      156 SETTABLEKS                       R10 R15 K23 ["originalNames"]
      158 SETTABLEKS                       R11 R15 K24 ["relativePositions"]
      160 SETTABLEKS                       R12 R15 K25 ["sizes"]
      162 GETUPVAL                         R16 1
      163 JUMPIFNOT                        R2 ; [+6]
      164 NEWTABLE                         R17 0 1
      166 GETTABLEN                        R18 R4 1
      167 SETLIST                          R17 R18 1 [1]
      169 JUMP                             ; [+1]
      170 MOVE                             R17 R4
      171 CALL                             R16 1 1
      172 SETTABLEKS                       R16 R15 K26 ["snapshot"]
      174 SETTABLEKS                       R2 R15 K0 ["primaryOnly"]
      176 SETTABLEKS                       R7 R15 K27 ["baked"]
      178 GETIMPORT                        R17 K12 [next]
      180 MOVE                             R18 R13
      181 CALL                             R17 1 1
      182 JUMPIFEQKNIL                     R17 ; [+3]
      184 MOVE                             R16 R13
      185 JUMP                             ; [+1]
      186 LOADNIL                          R16
      187 SETTABLEKS                       R16 R15 K28 ["optional"]
      189 RETURN                           R15 1

PROTO_14:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R1 R0 K0 ["snapshot"]
        4 JUMPIFNOT                        R1 ; [+6]
        5 NAMECALL                         R2 R1 K1 ["Destroy"]
        7 CALL                             R2 1 0
        8 LOADNIL                          R2
        9 SETTABLEKS                       R2 R0 K0 ["snapshot"]
       11 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["HasSkinnedMesh"]
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 NAMECALL                         R1 R0 K1 ["GetChildren"]
        7 CALL                             R1 1 3
        8 FORGPREP                         R1
        9 LOADK                            R8 K2 ["WrapTarget"]
       10 NAMECALL                         R6 R5 K3 ["IsA"]
       12 CALL                             R6 2 1
       13 JUMPIF                           R6 ; [+5]
       14 LOADK                            R8 K4 ["Bone"]
       15 NAMECALL                         R6 R5 K3 ["IsA"]
       17 CALL                             R6 2 1
       18 JUMPIFNOT                        R6 ; [+2]
       19 LOADB                            R6 0
       20 RETURN                           R6 1
       21 FORGLOOP                         R1 2 ; [-13]
       23 LOADB                            R1 1
       24 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+13]
        4 GETUPVAL                         R3 1
        5 DUPTABLE                         R4 K2 [{"entry", "meshPart"}]
        6 SETTABLEKS                       R0 R4 K0 ["entry"]
        8 SETTABLEKS                       R1 R4 K1 ["meshPart"]
       10 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
       12 GETIMPORT                        R2 K5 [table.insert]
       14 CALL                             R2 2 0
       15 LOADB                            R2 1
       16 RETURN                           R2 1
       17 GETUPVAL                         R2 2
       18 JUMPIFNOT                        R2 ; [+5]
       19 LOADK                            R4 K6 ["Model"]
       20 NAMECALL                         R2 R0 K7 ["IsA"]
       22 CALL                             R2 2 1
       23 JUMPIF                           R2 ; [+2]
       24 LOADB                            R2 0
       25 RETURN                           R2 1
       26 LOADB                            R2 0
       27 NAMECALL                         R3 R0 K8 ["GetChildren"]
       29 CALL                             R3 1 3
       30 FORGPREP                         R3
       31 LOADK                            R10 K9 ["MeshPart"]
       32 NAMECALL                         R8 R7 K7 ["IsA"]
       34 CALL                             R8 2 1
       35 JUMPIF                           R8 ; [+6]
       36 LOADK                            R10 K9 ["MeshPart"]
       37 LOADB                            R11 1
       38 NAMECALL                         R8 R7 K10 ["FindFirstChildWhichIsA"]
       40 CALL                             R8 3 1
       41 JUMPIFNOT                        R8 ; [+7]
       42 GETUPVAL                         R8 3
       43 MOVE                             R9 R7
       44 CALL                             R8 1 1
       45 JUMPIF                           R8 ; [+2]
       46 LOADB                            R8 0
       47 RETURN                           R8 1
       48 LOADB                            R2 1
       49 FORGLOOP                         R3 2 ; [-19]
       51 RETURN                           R2 1

PROTO_17:
        0 LOADK                            R5 K0 ["MeshPart"]
        1 NAMECALL                         R3 R0 K1 ["IsA"]
        3 CALL                             R3 2 1
        4 JUMPIFNOT                        R3 ; [+6]
        5 NEWTABLE                         R2 0 1
        7 MOVE                             R3 R0
        8 SETLIST                          R2 R3 1 [1]
       10 JUMP                             ; [+3]
       11 NAMECALL                         R2 R0 K2 ["GetChildren"]
       13 CALL                             R2 1 1
       14 NEWTABLE                         R3 0 0
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          VAL R3
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R4
       21 MOVE                             R5 R2
       22 LOADNIL                          R6
       23 LOADNIL                          R7
       24 FORGPREP                         R5
       25 MOVE                             R10 R4
       26 MOVE                             R11 R9
       27 CALL                             R10 1 1
       28 JUMPIF                           R10 ; [+2]
       29 LOADNIL                          R10
       30 RETURN                           R10 1
       31 FORGLOOP                         R5 2 ; [-7]
       33 RETURN                           R3 1

PROTO_18:
        0 NEWTABLE                         R3 0 0
        2 NEWTABLE                         R4 0 0
        4 MOVE                             R5 R0
        5 LOADNIL                          R6
        6 LOADNIL                          R7
        7 FORGPREP                         R5
        8 GETUPVAL                         R10 0
        9 GETTABLEKS                       R10 R10 K0 ["parseTokenIndex"]
       11 GETTABLEKS                       R11 R9 K1 ["entry"]
       13 GETTABLEKS                       R11 R11 K2 ["Name"]
       15 CALL                             R10 1 1
       16 JUMPIF                           R10 ; [+8]
       17 GETUPVAL                         R10 0
       18 GETTABLEKS                       R10 R10 K0 ["parseTokenIndex"]
       20 GETTABLEKS                       R11 R9 K3 ["meshPart"]
       22 GETTABLEKS                       R11 R11 K2 ["Name"]
       24 CALL                             R10 1 1
       25 JUMPIFNOT                        R10 ; [+7]
       26 LOADN                            R11 1
       27 JUMPIFLT                         R10 R11 ; [+5]
       29 JUMPIFLT                         R1 R10 ; [+3]
       31 GETTABLE                         R11 R4 R10
       32 JUMPIFNOT                        R11 ; [+2]
       33 LOADNIL                          R11
       34 RETURN                           R11 1
       35 LOADB                            R11 1
       36 SETTABLE                         R11 R4 R10
       37 DUPTABLE                         R13 K5 [{"index", "meshPart"}]
       38 SETTABLEKS                       R10 R13 K4 ["index"]
       40 GETTABLEKS                       R14 R9 K3 ["meshPart"]
       42 SETTABLEKS                       R14 R13 K3 ["meshPart"]
       44 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
       46 MOVE                             R12 R3
       47 GETIMPORT                        R11 K8 [table.insert]
       49 CALL                             R11 2 0
       50 FORGLOOP                         R5 2 ; [-43]
       52 LOADN                            R7 1
       53 MOVE                             R5 R1
       54 LOADN                            R6 1
       55 FORNPREP                         R5
       56 GETTABLE                         R8 R4 R7
       57 JUMPIF                           R8 ; [+5]
       58 JUMPIFNOT                        R2 ; [+2]
       59 GETTABLE                         R8 R2 R7
       60 JUMPIF                           R8 ; [+2]
       61 LOADNIL                          R8
       62 RETURN                           R8 1
       63 FORNLOOP                         R5
       64 RETURN                           R3 1

PROTO_19:
        0 LOADK                            R1 K0 [Infinity]
        1 LOADN                            R4 1
        2 LENGTH                           R2 R0
        3 LOADN                            R3 1
        4 FORNPREP                         R2
        5 ADDK                             R7 R4 K1 [1]
        6 LENGTH                           R5 R0
        7 LOADN                            R6 1
        8 FORNPREP                         R5
        9 GETTABLE                         R11 R0 R4
       10 GETTABLE                         R12 R0 R7
       11 SUB                              R10 R11 R12
       12 GETTABLEKS                       R10 R10 K2 ["Magnitude"]
       14 FASTCALL2                        MATH_MIN R1 R10 ; [+4]
       16 MOVE                             R9 R1
       17 GETIMPORT                        R8 K5 [math.min]
       19 CALL                             R8 2 1
       20 MOVE                             R1 R8
       21 FORNLOOP                         R5
       22 FORNLOOP                         R2
       23 JUMPIFNOTEQKN                    R1 K0 [Infinity] ; [+3]
       25 LOADN                            R2 0
       26 RETURN                           R2 1
       27 MOVE                             R2 R1
       28 RETURN                           R2 1

PROTO_20:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R9 R1 K0 ["relativePositions"]
        8 GETTABLE                         R8 R9 R7
        9 GETTABLEKS                       R10 R1 K1 ["sizes"]
       11 GETTABLE                         R9 R10 R7
       12 JUMPIFNOT                        R8 ; [+1]
       13 JUMPIF                           R9 ; [+2]
       14 LOADNIL                          R10
       15 RETURN                           R10 1
       16 LOADNIL                          R10
       17 MOVE                             R11 R2
       18 LOADNIL                          R12
       19 LOADNIL                          R13
       20 FORGPREP                         R11
       21 GETTABLEKS                       R17 R15 K2 ["position"]
       23 SUB                              R16 R17 R8
       24 GETTABLEKS                       R16 R16 K3 ["Magnitude"]
       26 LOADK                            R17 K4 [0.001]
       27 JUMPIFNOTLE                      R16 R17 ; [+11]
       29 GETTABLEKS                       R17 R15 K5 ["size"]
       31 SUB                              R16 R17 R9
       32 GETTABLEKS                       R16 R16 K3 ["Magnitude"]
       34 LOADK                            R17 K4 [0.001]
       35 JUMPIFNOTLE                      R16 R17 ; [+3]
       37 MOVE                             R10 R15
       38 JUMP                             ; [+2]
       39 FORGLOOP                         R11 2 ; [-19]
       41 JUMPIFNOT                        R10 ; [+9]
       42 GETTABLEKS                       R12 R10 K6 ["indices"]
       44 FASTCALL2                        TABLE_INSERT R12 R7 ; [+4]
       46 MOVE                             R13 R7
       47 GETIMPORT                        R11 K9 [table.insert]
       49 CALL                             R11 2 0
       50 JUMP                             ; [+18]
       51 DUPTABLE                         R13 K10 [{"position", "size", "indices"}]
       52 SETTABLEKS                       R8 R13 K2 ["position"]
       54 SETTABLEKS                       R9 R13 K5 ["size"]
       56 NEWTABLE                         R14 0 1
       58 MOVE                             R15 R7
       59 SETLIST                          R14 R15 1 [1]
       61 SETTABLEKS                       R14 R13 K6 ["indices"]
       63 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
       65 MOVE                             R12 R2
       66 GETIMPORT                        R11 K9 [table.insert]
       68 CALL                             R11 2 0
       69 FORGLOOP                         R3 2 ; [-64]
       71 RETURN                           R2 1

PROTO_21:
        0 LENGTH                           R4 R0
        1 LENGTH                           R5 R1
        2 JUMPIFNOTEQ                      R4 R5 ; [+4]
        4 LENGTH                           R4 R0
        5 JUMPIFNOTEQKN                    R4 K0 [0] ; [+3]
        7 LOADNIL                          R4
        8 RETURN                           R4 1
        9 GETUPVAL                         R4 0
       10 MOVE                             R5 R1
       11 MOVE                             R6 R2
       12 CALL                             R4 2 1
       13 JUMPIF                           R4 ; [+2]
       14 LOADNIL                          R5
       15 RETURN                           R5 1
       16 NEWTABLE                         R5 0 0
       18 MOVE                             R6 R4
       19 LOADNIL                          R7
       20 LOADNIL                          R8
       21 FORGPREP                         R6
       22 GETTABLEKS                       R13 R10 K1 ["position"]
       24 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       26 MOVE                             R12 R5
       27 GETIMPORT                        R11 K4 [table.insert]
       29 CALL                             R11 2 0
       30 FORGLOOP                         R6 2 ; [-9]
       32 LOADNIL                          R6
       33 LENGTH                           R7 R4
       34 JUMPIFNOTEQKN                    R7 K5 [1] ; [+14]
       36 LOADK                            R8 K6 [0.001]
       37 GETTABLEN                        R9 R4 1
       38 GETTABLEKS                       R9 R9 K7 ["size"]
       40 GETTABLEKS                       R9 R9 K8 ["Magnitude"]
       42 FASTCALL2                        MATH_MAX R8 R9 ; [+3]
       44 GETIMPORT                        R7 K11 [math.max]
       46 CALL                             R7 2 1
       47 MOVE                             R6 R7
       48 JUMP                             ; [+9]
       49 GETUPVAL                         R7 1
       50 MOVE                             R8 R5
       51 CALL                             R7 1 1
       52 LOADN                            R8 0
       53 JUMPIFNOTLE                      R7 R8 ; [+3]
       55 LOADNIL                          R8
       56 RETURN                           R8 1
       57 DIVK                             R6 R7 K12 [2]
       58 NEWTABLE                         R7 0 0
       60 LOADN                            R10 1
       61 LENGTH                           R8 R4
       62 LOADN                            R9 1
       63 FORNPREP                         R8
       64 NEWTABLE                         R11 0 0
       66 SETTABLE                         R11 R7 R10
       67 FORNLOOP                         R8
       68 MOVE                             R8 R0
       69 LOADNIL                          R9
       70 LOADNIL                          R10
       71 FORGPREP                         R8
       72 LOADNIL                          R13
       73 LOADK                            R14 K13 [Infinity]
       74 MOVE                             R15 R4
       75 LOADNIL                          R16
       76 LOADNIL                          R17
       77 FORGPREP                         R15
       78 JUMPIFNOT                        R3 ; [+6]
       79 GETTABLEKS                       R21 R12 K14 ["meshPart"]
       81 GETTABLEKS                       R21 R21 K15 ["Position"]
       83 MUL                              R20 R3 R21
       84 JUMP                             ; [+4]
       85 GETTABLEKS                       R20 R12 K14 ["meshPart"]
       87 GETTABLEKS                       R20 R20 K15 ["Position"]
       89 GETTABLEKS                       R22 R19 K1 ["position"]
       91 SUB                              R21 R20 R22
       92 GETTABLEKS                       R21 R21 K8 ["Magnitude"]
       94 JUMPIFNOTLT                      R21 R14 ; [+3]
       96 MOVE                             R14 R21
       97 MOVE                             R13 R18
       98 FORGLOOP                         R15 2 ; [-21]
      100 JUMPIFNOT                        R13 ; [+2]
      101 JUMPIFNOTLT                      R6 R14 ; [+3]
      103 LOADNIL                          R15
      104 RETURN                           R15 1
      105 GETTABLE                         R16 R7 R13
      106 FASTCALL2                        TABLE_INSERT R16 R12 ; [+4]
      108 MOVE                             R17 R12
      109 GETIMPORT                        R15 K4 [table.insert]
      111 CALL                             R15 2 0
      112 FORGLOOP                         R8 2 ; [-41]
      114 NEWTABLE                         R8 0 0
      116 MOVE                             R9 R4
      117 LOADNIL                          R10
      118 LOADNIL                          R11
      119 FORGPREP                         R9
      120 GETTABLE                         R14 R7 R12
      121 LENGTH                           R15 R14
      122 GETTABLEKS                       R17 R13 K16 ["indices"]
      124 LENGTH                           R16 R17
      125 JUMPIFEQ                         R15 R16 ; [+3]
      127 LOADNIL                          R15
      128 RETURN                           R15 1
      129 MOVE                             R15 R14
      130 LOADNIL                          R16
      131 LOADNIL                          R17
      132 FORGPREP                         R15
      133 DUPTABLE                         R22 K18 [{"index", "meshPart"}]
      134 GETTABLEKS                       R24 R13 K16 ["indices"]
      136 GETTABLE                         R23 R24 R18
      137 SETTABLEKS                       R23 R22 K17 ["index"]
      139 GETTABLEKS                       R23 R19 K14 ["meshPart"]
      141 SETTABLEKS                       R23 R22 K14 ["meshPart"]
      143 FASTCALL2                        TABLE_INSERT R8 R22 ; [+4]
      145 MOVE                             R21 R8
      146 GETIMPORT                        R20 K4 [table.insert]
      148 CALL                             R20 2 0
      149 FORGLOOP                         R15 2 ; [-17]
      151 FORGLOOP                         R9 2 ; [-32]
      153 RETURN                           R8 1

PROTO_22:
        0 GETTABLEKS                       R4 R1 K0 ["tokens"]
        2 LENGTH                           R3 R4
        3 LENGTH                           R4 R0
        4 JUMPIFNOTEQ                      R4 R3 ; [+6]
        6 GETTABLEKS                       R5 R1 K1 ["relativePositions"]
        8 LENGTH                           R4 R5
        9 JUMPIFEQ                         R4 R3 ; [+3]
       11 LOADNIL                          R4
       12 RETURN                           R4 1
       13 NEWTABLE                         R4 0 0
       15 MOVE                             R5 R0
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 GETUPVAL                         R10 0
       20 GETTABLEKS                       R10 R10 K2 ["parseTokenIndex"]
       22 GETTABLEKS                       R11 R9 K3 ["entry"]
       24 GETTABLEKS                       R11 R11 K4 ["Name"]
       26 CALL                             R10 1 1
       27 JUMPIF                           R10 ; [+8]
       28 GETUPVAL                         R10 0
       29 GETTABLEKS                       R10 R10 K2 ["parseTokenIndex"]
       31 GETTABLEKS                       R11 R9 K5 ["meshPart"]
       33 GETTABLEKS                       R11 R11 K4 ["Name"]
       35 CALL                             R10 1 1
       36 JUMPIFNOT                        R10 ; [+5]
       37 LOADN                            R11 1
       38 JUMPIFLT                         R10 R11 ; [+3]
       40 JUMPIFNOTLT                      R3 R10 ; [+3]
       42 LOADNIL                          R11
       43 RETURN                           R11 1
       44 GETTABLE                         R11 R4 R10
       45 JUMPIFNOT                        R11 ; [+8]
       46 FASTCALL2                        TABLE_INSERT R11 R9 ; [+5]
       48 MOVE                             R13 R11
       49 MOVE                             R14 R9
       50 GETIMPORT                        R12 K8 [table.insert]
       52 CALL                             R12 2 0
       53 JUMP                             ; [+6]
       54 NEWTABLE                         R12 0 1
       56 MOVE                             R13 R9
       57 SETLIST                          R12 R13 1 [1]
       59 SETTABLE                         R12 R4 R10
       60 FORGLOOP                         R5 2 ; [-42]
       62 NEWTABLE                         R5 0 0
       64 NEWTABLE                         R6 0 0
       66 NEWTABLE                         R7 0 0
       68 LOADN                            R10 1
       69 MOVE                             R8 R3
       70 LOADN                            R9 1
       71 FORNPREP                         R8
       72 GETTABLE                         R11 R4 R10
       73 JUMPIFNOT                        R11 ; [+33]
       74 LENGTH                           R12 R11
       75 JUMPIFNOTEQKN                    R12 K9 [1] ; [+18]
       77 LOADB                            R12 1
       78 SETTABLE                         R12 R6 R10
       79 DUPTABLE                         R14 K11 [{"index", "meshPart"}]
       80 SETTABLEKS                       R10 R14 K10 ["index"]
       82 GETTABLEN                        R15 R11 1
       83 GETTABLEKS                       R15 R15 K5 ["meshPart"]
       85 SETTABLEKS                       R15 R14 K5 ["meshPart"]
       87 FASTCALL2                        TABLE_INSERT R5 R14 ; [+4]
       89 MOVE                             R13 R5
       90 GETIMPORT                        R12 K8 [table.insert]
       92 CALL                             R12 2 0
       93 JUMP                             ; [+13]
       94 MOVE                             R12 R11
       95 LOADNIL                          R13
       96 LOADNIL                          R14
       97 FORGPREP                         R12
       98 FASTCALL2                        TABLE_INSERT R7 R16 ; [+5]
      100 MOVE                             R18 R7
      101 MOVE                             R19 R16
      102 GETIMPORT                        R17 K8 [table.insert]
      104 CALL                             R17 2 0
      105 FORGLOOP                         R12 2 ; [-8]
      107 FORNLOOP                         R8
      108 LENGTH                           R8 R7
      109 JUMPIFNOTEQKN                    R8 K12 [0] ; [+3]
      111 LOADNIL                          R8
      112 RETURN                           R8 1
      113 NEWTABLE                         R8 0 0
      115 LOADN                            R11 1
      116 MOVE                             R9 R3
      117 LOADN                            R10 1
      118 FORNPREP                         R9
      119 GETTABLE                         R12 R6 R11
      120 JUMPIF                           R12 ; [+7]
      121 FASTCALL2                        TABLE_INSERT R8 R11 ; [+5]
      123 MOVE                             R13 R8
      124 MOVE                             R14 R11
      125 GETIMPORT                        R12 K8 [table.insert]
      127 CALL                             R12 2 0
      128 FORNLOOP                         R9
      129 GETUPVAL                         R9 1
      130 MOVE                             R10 R7
      131 MOVE                             R11 R8
      132 MOVE                             R12 R1
      133 MOVE                             R13 R2
      134 CALL                             R9 4 1
      135 JUMPIF                           R9 ; [+2]
      136 LOADNIL                          R10
      137 RETURN                           R10 1
      138 MOVE                             R10 R9
      139 LOADNIL                          R11
      140 LOADNIL                          R12
      141 FORGPREP                         R10
      142 FASTCALL2                        TABLE_INSERT R5 R14 ; [+5]
      144 MOVE                             R16 R5
      145 MOVE                             R17 R14
      146 GETIMPORT                        R15 K8 [table.insert]
      148 CALL                             R15 2 0
      149 FORGLOOP                         R10 2 ; [-8]
      151 LENGTH                           R10 R5
      152 JUMPIFEQ                         R10 R3 ; [+3]
      154 LOADNIL                          R10
      155 RETURN                           R10 1
      156 RETURN                           R5 1

PROTO_23:
        0 GETTABLEKS                       R4 R1 K0 ["tokens"]
        2 LENGTH                           R3 R4
        3 LENGTH                           R4 R0
        4 JUMPIFNOTEQ                      R4 R3 ; [+6]
        6 GETTABLEKS                       R5 R1 K1 ["relativePositions"]
        8 LENGTH                           R4 R5
        9 JUMPIFEQ                         R4 R3 ; [+3]
       11 LOADNIL                          R4
       12 RETURN                           R4 1
       13 NEWTABLE                         R4 0 0
       15 LOADN                            R7 1
       16 MOVE                             R5 R3
       17 LOADN                            R6 1
       18 FORNPREP                         R5
       19 FASTCALL2                        TABLE_INSERT R4 R7 ; [+5]
       21 MOVE                             R9 R4
       22 MOVE                             R10 R7
       23 GETIMPORT                        R8 K4 [table.insert]
       25 CALL                             R8 2 0
       26 FORNLOOP                         R5
       27 GETUPVAL                         R5 0
       28 MOVE                             R6 R0
       29 MOVE                             R7 R4
       30 MOVE                             R8 R1
       31 MOVE                             R9 R2
       32 CALL                             R5 4 1
       33 RETURN                           R5 1

PROTO_24:
        0 GETTABLEKS                       R4 R1 K0 ["tokens"]
        2 LENGTH                           R3 R4
        3 JUMPIFEQKN                       R3 K1 [1] ; [+4]
        5 GETTABLEKS                       R4 R1 K2 ["primaryOnly"]
        7 JUMPIFNOT                        R4 ; [+14]
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R0
       10 CALL                             R4 1 1
       11 JUMPIFNOT                        R4 ; [+8]
       12 NEWTABLE                         R5 0 1
       14 DUPTABLE                         R6 K5 [{["index"] = 1, ["meshPart"]}]
       15 SETTABLEKS                       R4 R6 K4 ["meshPart"]
       17 SETLIST                          R5 R6 1 [1]
       19 RETURN                           R5 1
       20 LOADNIL                          R5
       21 RETURN                           R5 1
       22 GETUPVAL                         R4 1
       23 MOVE                             R5 R0
       24 LOADB                            R6 0
       25 JUMPIFEQKNIL                     R2 ; [+7]
       27 GETTABLEKS                       R7 R2 K6 ["descendGroups"]
       29 JUMPIFEQKB                       R7 TRUE ; [+2]
       31 LOADB                            R6 0 +1
       32 LOADB                            R6 1
       33 CALL                             R4 2 1
       34 JUMPIF                           R4 ; [+2]
       35 LOADNIL                          R5
       36 RETURN                           R5 1
       37 JUMPIFNOT                        R2 ; [+3]
       38 GETTABLEKS                       R5 R2 K7 ["importFlip"]
       40 JUMP                             ; [+1]
       41 LOADNIL                          R5
       42 GETUPVAL                         R6 2
       43 MOVE                             R7 R4
       44 MOVE                             R8 R3
       45 GETTABLEKS                       R9 R1 K8 ["optional"]
       47 CALL                             R6 3 1
       48 JUMPIF                           R6 ; [+11]
       49 GETUPVAL                         R6 3
       50 MOVE                             R7 R4
       51 MOVE                             R8 R1
       52 MOVE                             R9 R5
       53 CALL                             R6 3 1
       54 JUMPIF                           R6 ; [+5]
       55 GETUPVAL                         R6 4
       56 MOVE                             R7 R4
       57 MOVE                             R8 R1
       58 MOVE                             R9 R5
       59 CALL                             R6 3 1
       60 RETURN                           R6 1

PROTO_25:
        0 GETTABLEKS                       R2 R1 K0 ["primaryOnly"]
        2 JUMPIFNOT                        R2 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETUPVAL                         R2 0
        6 MOVE                             R3 R0
        7 LOADB                            R4 1
        8 CALL                             R2 2 1
        9 JUMPIF                           R2 ; [+2]
       10 LOADNIL                          R3
       11 RETURN                           R3 1
       12 GETTABLEKS                       R4 R1 K1 ["tokens"]
       14 LENGTH                           R3 R4
       15 NEWTABLE                         R4 0 0
       17 NEWTABLE                         R5 0 0
       19 MOVE                             R6 R2
       20 LOADNIL                          R7
       21 LOADNIL                          R8
       22 FORGPREP                         R6
       23 GETUPVAL                         R11 1
       24 GETTABLEKS                       R11 R11 K2 ["parseTokenIndex"]
       26 GETTABLEKS                       R12 R10 K3 ["entry"]
       28 GETTABLEKS                       R12 R12 K4 ["Name"]
       30 CALL                             R11 1 1
       31 JUMPIF                           R11 ; [+8]
       32 GETUPVAL                         R11 1
       33 GETTABLEKS                       R11 R11 K2 ["parseTokenIndex"]
       35 GETTABLEKS                       R12 R10 K5 ["meshPart"]
       37 GETTABLEKS                       R12 R12 K4 ["Name"]
       39 CALL                             R11 1 1
       40 JUMPIFNOT                        R11 ; [+12]
       41 LOADN                            R12 1
       42 JUMPIFNOTLE                      R12 R11 ; [+10]
       44 JUMPIFNOTLE                      R11 R3 ; [+8]
       46 GETTABLE                         R14 R5 R11
       47 ORK                              R13 R14 K7 [0]
       48 ADDK                             R12 R13 K6 [1]
       49 SETTABLE                         R12 R5 R11
       50 GETTABLEKS                       R12 R10 K5 ["meshPart"]
       52 SETTABLE                         R12 R4 R11
       53 FORGLOOP                         R6 2 ; [-31]
       55 NEWTABLE                         R6 0 0
       57 MOVE                             R7 R4
       58 LOADNIL                          R8
       59 LOADNIL                          R9
       60 FORGPREP                         R7
       61 GETTABLE                         R12 R5 R10
       62 JUMPIFNOTEQKN                    R12 K6 [1] ; [+12]
       64 DUPTABLE                         R14 K9 [{"index", "meshPart"}]
       65 SETTABLEKS                       R10 R14 K8 ["index"]
       67 SETTABLEKS                       R11 R14 K5 ["meshPart"]
       69 FASTCALL2                        TABLE_INSERT R6 R14 ; [+4]
       71 MOVE                             R13 R6
       72 GETIMPORT                        R12 K12 [table.insert]
       74 CALL                             R12 2 0
       75 FORGLOOP                         R7 2 ; [-15]
       77 LENGTH                           R8 R6
       78 LOADN                            R9 0
       79 JUMPIFNOTLT                      R9 R8 ; [+3]
       81 MOVE                             R7 R6
       82 RETURN                           R7 1
       83 LOADNIL                          R7
       84 RETURN                           R7 1

PROTO_26:
        0 GETTABLEKS                       R3 R0 K0 ["Size"]
        2 GETTABLEKS                       R4 R0 K1 ["CollisionFidelity"]
        4 GETTABLEKS                       R5 R0 K2 ["RenderFidelity"]
        6 MOVE                             R8 R1
        7 NAMECALL                         R6 R0 K3 ["ApplyMesh"]
        9 CALL                             R6 2 0
       10 SETTABLEKS                       R3 R0 K0 ["Size"]
       12 GETTABLEKS                       R6 R0 K2 ["RenderFidelity"]
       14 JUMPIFEQ                         R6 R5 ; [+3]
       16 SETTABLEKS                       R5 R0 K2 ["RenderFidelity"]
       18 GETTABLEKS                       R6 R0 K1 ["CollisionFidelity"]
       20 JUMPIFEQ                         R6 R4 ; [+3]
       22 SETTABLEKS                       R4 R0 K1 ["CollisionFidelity"]
       24 LOADK                            R8 K4 ["SurfaceAppearance"]
       25 NAMECALL                         R6 R1 K5 ["FindFirstChildOfClass"]
       27 CALL                             R6 2 1
       28 LOADK                            R9 K4 ["SurfaceAppearance"]
       29 NAMECALL                         R7 R0 K5 ["FindFirstChildOfClass"]
       31 CALL                             R7 2 1
       32 GETTABLEKS                       R9 R1 K6 ["TextureContent"]
       34 GETTABLEKS                       R9 R9 K7 ["SourceType"]
       36 GETIMPORT                        R10 K11 [Enum.ContentSourceType.None]
       38 JUMPIFNOTEQ                      R9 R10 ; [+2]
       40 LOADB                            R8 0 +1
       41 LOADB                            R8 1
       42 LOADB                            R9 0
       43 JUMPIFEQKNIL                     R2 ; [+7]
       45 GETTABLEKS                       R10 R2 K12 ["appearanceIsAuthoritative"]
       47 JUMPIFEQKB                       R10 TRUE ; [+2]
       49 LOADB                            R9 0 +1
       50 LOADB                            R9 1
       51 JUMPIFNOT                        R6 ; [+7]
       52 JUMPIFNOT                        R7 ; [+3]
       53 LOADNIL                          R10
       54 SETTABLEKS                       R10 R7 K13 ["Parent"]
       56 SETTABLEKS                       R0 R6 K13 ["Parent"]
       58 RETURN                           R0 0
       59 JUMPIFNOT                        R7 ; [+5]
       60 JUMPIF                           R8 ; [+1]
       61 JUMPIFNOT                        R9 ; [+3]
       62 LOADNIL                          R10
       63 SETTABLEKS                       R10 R7 K13 ["Parent"]
       65 RETURN                           R0 0

PROTO_27:
        0 GETTABLEN                        R3 R0 1
        1 JUMPIFNOT                        R3 ; [+12]
        2 LOADK                            R6 K0 ["MeshPart"]
        3 NAMECALL                         R4 R3 K1 ["IsA"]
        5 CALL                             R4 2 1
        6 JUMPIFNOT                        R4 ; [+7]
        7 GETTABLEKS                       R4 R3 K2 ["Name"]
        9 GETTABLEKS                       R6 R1 K3 ["originalNames"]
       11 GETTABLEN                        R5 R6 1
       12 JUMPIFEQ                         R4 R5 ; [+3]
       14 LOADB                            R4 0
       15 RETURN                           R4 1
       16 JUMPIFNOT                        R2 ; [+8]
       17 GETIMPORT                        R6 K5 [game]
       19 NAMECALL                         R4 R3 K6 ["IsDescendantOf"]
       21 CALL                             R4 2 1
       22 JUMPIF                           R4 ; [+2]
       23 LOADB                            R4 0
       24 RETURN                           R4 1
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K7 ["isReapplyEligible"]
       28 MOVE                             R5 R3
       29 CALL                             R4 1 1
       30 JUMPIF                           R4 ; [+2]
       31 LOADB                            R4 0
       32 RETURN                           R4 1
       33 NEWTABLE                         R4 0 0
       35 MOVE                             R5 R0
       36 LOADNIL                          R6
       37 LOADNIL                          R7
       38 FORGPREP                         R5
       39 GETTABLEKS                       R10 R9 K2 ["Name"]
       41 GETTABLEKS                       R14 R9 K2 ["Name"]
       43 GETTABLE                         R13 R4 R14
       44 ORK                              R12 R13 K9 [0]
       45 ADDK                             R11 R12 K8 [1]
       46 SETTABLE                         R11 R4 R10
       47 FORGLOOP                         R5 2 ; [-9]
       49 GETTABLEKS                       R5 R1 K3 ["originalNames"]
       51 LOADNIL                          R6
       52 LOADNIL                          R7
       53 FORGPREP                         R5
       54 GETTABLE                         R11 R4 R9
       55 ORK                              R10 R11 K9 [0]
       56 JUMPIFNOTEQKN                    R10 K9 [0] ; [+3]
       58 LOADB                            R11 0
       59 RETURN                           R11 1
       60 SUBK                             R11 R10 K8 [1]
       61 SETTABLE                         R11 R4 R9
       62 FORGLOOP                         R5 2 ; [-9]
       64 LOADB                            R5 1
       65 RETURN                           R5 1

PROTO_28:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["collectPartsInOrder"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R4 R1 K1 ["primaryOnly"]
        7 JUMPIFNOT                        R4 ; [+9]
        8 GETUPVAL                         R4 1
        9 CALL                             R4 0 1
       10 JUMPIFNOT                        R4 ; [+6]
       11 GETUPVAL                         R4 2
       12 MOVE                             R5 R3
       13 MOVE                             R6 R1
       14 MOVE                             R7 R2
       15 CALL                             R4 3 1
       16 RETURN                           R4 1
       17 LENGTH                           R4 R3
       18 GETTABLEKS                       R6 R1 K2 ["tokens"]
       20 LENGTH                           R5 R6
       21 JUMPIFEQ                         R4 R5 ; [+3]
       23 LOADB                            R4 0
       24 RETURN                           R4 1
       25 MOVE                             R4 R3
       26 LOADNIL                          R5
       27 LOADNIL                          R6
       28 FORGPREP                         R4
       29 GETTABLEKS                       R9 R8 K3 ["Name"]
       31 GETTABLEKS                       R11 R1 K4 ["originalNames"]
       33 GETTABLE                         R10 R11 R7
       34 JUMPIFEQ                         R9 R10 ; [+3]
       36 LOADB                            R9 0
       37 RETURN                           R9 1
       38 JUMPIFNOT                        R2 ; [+8]
       39 GETIMPORT                        R11 K6 [game]
       41 NAMECALL                         R9 R8 K7 ["IsDescendantOf"]
       43 CALL                             R9 2 1
       44 JUMPIF                           R9 ; [+2]
       45 LOADB                            R9 0
       46 RETURN                           R9 1
       47 GETTABLEKS                       R10 R1 K1 ["primaryOnly"]
       49 NOT                              R9 R10
       50 JUMPIF                           R9 ; [+4]
       51 JUMPIFEQKN                       R7 K8 [1] ; [+2]
       53 LOADB                            R9 0 +1
       54 LOADB                            R9 1
       55 JUMPIFNOT                        R9 ; [+13]
       56 LOADK                            R12 K9 ["MeshPart"]
       57 NAMECALL                         R10 R8 K10 ["IsA"]
       59 CALL                             R10 2 1
       60 JUMPIFNOT                        R10 ; [+8]
       61 GETUPVAL                         R10 0
       62 GETTABLEKS                       R10 R10 K11 ["isReapplyEligible"]
       64 MOVE                             R11 R8
       65 CALL                             R10 1 1
       66 JUMPIF                           R10 ; [+2]
       67 LOADB                            R10 0
       68 RETURN                           R10 1
       69 FORGLOOP                         R4 2 ; [-41]
       71 LOADB                            R4 1
       72 RETURN                           R4 1

PROTO_29:
        0 NAMECALL                         R1 R0 K0 ["GetChildren"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 LOADK                            R8 K1 ["FaceInstance"]
        5 NAMECALL                         R6 R5 K2 ["IsA"]
        7 CALL                             R6 2 1
        8 JUMPIF                           R6 ; [+5]
        9 LOADK                            R8 K3 ["SurfaceGuiBase"]
       10 NAMECALL                         R6 R5 K2 ["IsA"]
       12 CALL                             R6 2 1
       13 JUMPIFNOT                        R6 ; [+2]
       14 LOADB                            R6 1
       15 RETURN                           R6 1
       16 FORGLOOP                         R1 2 ; [-13]
       18 LOADB                            R1 0
       19 RETURN                           R1 1

PROTO_30:
        0 GETTABLEKS                       R3 R0 K0 ["primaryOnly"]
        2 JUMPIFNOT                        R3 ; [+6]
        3 LENGTH                           R4 R1
        4 JUMPIFEQKN                       R4 K1 [1] ; [+2]
        6 LOADB                            R3 0 +1
        7 LOADB                            R3 1
        8 RETURN                           R3 1
        9 NEWTABLE                         R3 0 0
       11 MOVE                             R4 R1
       12 LOADNIL                          R5
       13 LOADNIL                          R6
       14 FORGPREP                         R4
       15 GETTABLEKS                       R10 R8 K2 ["index"]
       17 GETTABLE                         R9 R3 R10
       18 JUMPIFNOT                        R9 ; [+2]
       19 LOADB                            R9 0
       20 RETURN                           R9 1
       21 GETTABLEKS                       R9 R8 K2 ["index"]
       23 LOADB                            R10 1
       24 SETTABLE                         R10 R3 R9
       25 FORGLOOP                         R4 2 ; [-11]
       27 JUMPIFNOT                        R2 ; [+7]
       28 LENGTH                           R5 R1
       29 LOADN                            R6 0
       30 JUMPIFLT                         R6 R5 ; [+2]
       32 LOADB                            R4 0 +1
       33 LOADB                            R4 1
       34 RETURN                           R4 1
       35 LOADN                            R6 1
       36 GETTABLEKS                       R7 R0 K3 ["tokens"]
       38 LENGTH                           R4 R7
       39 LOADN                            R5 1
       40 FORNPREP                         R4
       41 GETTABLE                         R7 R3 R6
       42 JUMPIF                           R7 ; [+9]
       43 GETTABLEKS                       R7 R0 K4 ["optional"]
       45 JUMPIFNOT                        R7 ; [+4]
       46 GETTABLEKS                       R8 R0 K4 ["optional"]
       48 GETTABLE                         R7 R8 R6
       49 JUMPIF                           R7 ; [+2]
       50 LOADB                            R7 0
       51 RETURN                           R7 1
       52 FORNLOOP                         R4
       53 LOADB                            R4 1
       54 RETURN                           R4 1

PROTO_31:
        0 LOADB                            R4 0
        1 JUMPIFEQKNIL                     R3 ; [+7]
        3 GETTABLEKS                       R5 R3 K0 ["allowPartial"]
        5 JUMPIFEQKB                       R5 TRUE ; [+2]
        7 LOADB                            R4 0 +1
        8 LOADB                            R4 1
        9 GETUPVAL                         R5 0
       10 MOVE                             R6 R1
       11 MOVE                             R7 R2
       12 MOVE                             R8 R4
       13 CALL                             R5 3 1
       14 JUMPIFNOT                        R5 ; [+7]
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K1 ["canApplyPlan"]
       18 MOVE                             R6 R0
       19 MOVE                             R7 R1
       20 CALL                             R5 2 1
       21 JUMPIF                           R5 ; [+2]
       22 LOADB                            R5 0
       23 RETURN                           R5 1
       24 GETUPVAL                         R5 1
       25 GETTABLEKS                       R5 R5 K2 ["collectPartsInOrder"]
       27 MOVE                             R6 R0
       28 CALL                             R5 1 1
       29 MOVE                             R6 R2
       30 LOADNIL                          R7
       31 LOADNIL                          R8
       32 FORGPREP                         R6
       33 GETTABLEKS                       R12 R10 K3 ["index"]
       35 GETTABLE                         R11 R5 R12
       36 JUMPIF                           R11 ; [+2]
       37 LOADB                            R11 0
       38 RETURN                           R11 1
       39 FORGLOOP                         R6 2 ; [-7]
       41 LOADB                            R6 0
       42 JUMPIFEQKNIL                     R3 ; [+7]
       44 GETTABLEKS                       R7 R3 K4 ["replaceNonMeshParts"]
       46 JUMPIFEQKB                       R7 TRUE ; [+2]
       48 LOADB                            R6 0 +1
       49 LOADB                            R6 1
       50 JUMPIFNOT                        R3 ; [+3]
       51 GETTABLEKS                       R7 R3 K5 ["importFlip"]
       53 JUMP                             ; [+1]
       54 LOADNIL                          R7
       55 GETTABLEKS                       R8 R1 K6 ["baked"]
       57 LOADK                            R12 K7 ["PVInstance"]
       58 NAMECALL                         R10 R0 K8 ["IsA"]
       60 CALL                             R10 2 1
       61 JUMPIFNOT                        R10 ; [+6]
       62 NAMECALL                         R9 R0 K9 ["GetPivot"]
       64 CALL                             R9 1 1
       65 GETTABLEKS                       R9 R9 K10 ["Rotation"]
       67 JUMP                             ; [+2]
       68 GETIMPORT                        R9 K13 [CFrame.identity]
       70 NEWTABLE                         R10 0 0
       72 MOVE                             R11 R2
       73 LOADNIL                          R12
       74 LOADNIL                          R13
       75 FORGPREP                         R11
       76 GETTABLEKS                       R17 R15 K3 ["index"]
       78 GETTABLE                         R16 R5 R17
       79 LOADK                            R19 K14 ["MeshPart"]
       80 NAMECALL                         R17 R16 K8 ["IsA"]
       82 CALL                             R17 2 1
       83 JUMPIF                           R17 ; [+1]
       84 JUMPIFNOT                        R6 ; [+65]
       85 JUMPIF                           R7 ; [+6]
       86 JUMPIFNOT                        R17 ; [+5]
       87 JUMPIFNOT                        R8 ; [+62]
       88 GETTABLEKS                       R19 R15 K3 ["index"]
       90 GETTABLE                         R18 R8 R19
       91 JUMPIFNOT                        R18 ; [+58]
       92 JUMPIFNOT                        R7 ; [+6]
       93 GETTABLEKS                       R19 R15 K15 ["meshPart"]
       95 GETTABLEKS                       R19 R19 K11 ["CFrame"]
       97 MUL                              R18 R7 R19
       98 JUMP                             ; [+4]
       99 GETTABLEKS                       R18 R15 K15 ["meshPart"]
      101 GETTABLEKS                       R18 R18 K11 ["CFrame"]
      103 GETTABLEKS                       R20 R18 K16 ["Position"]
      105 GETTABLEKS                       R22 R1 K17 ["relativePositions"]
      107 GETTABLEKS                       R23 R15 K3 ["index"]
      109 GETTABLE                         R21 R22 R23
      110 SUB                              R19 R20 R21
      111 JUMPIFNOT                        R7 ; [+3]
      112 GETTABLEKS                       R20 R18 K10 ["Rotation"]
      114 JUMP                             ; [+2]
      115 GETIMPORT                        R20 K13 [CFrame.identity]
      117 GETIMPORT                        R24 K19 [CFrame.new]
      119 GETTABLEKS                       R25 R16 K16 ["Position"]
      121 CALL                             R24 1 1
      122 MUL                              R23 R24 R9
      123 GETIMPORT                        R24 K19 [CFrame.new]
      125 MOVE                             R25 R19
      126 CALL                             R24 1 1
      127 MUL                              R22 R23 R24
      128 MUL                              R21 R22 R20
      129 NOT                              R23 R7
      130 AND                              R22 R23 R17
      131 JUMPIF                           R22 ; [+17]
      132 GETUPVAL                         R23 2
      133 MOVE                             R24 R16
      134 CALL                             R23 1 1
      135 JUMPIFNOT                        R23 ; [+13]
      136 GETTABLEKS                       R23 R21 K10 ["Rotation"]
      138 GETTABLEKS                       R25 R16 K11 ["CFrame"]
      140 GETTABLEKS                       R25 R25 K10 ["Rotation"]
      142 LOADK                            R26 K20 [0.0001]
      143 NAMECALL                         R23 R23 K21 ["FuzzyEq"]
      145 CALL                             R23 3 1
      146 JUMPIF                           R23 ; [+2]
      147 LOADB                            R23 0
      148 RETURN                           R23 1
      149 SETTABLE                         R21 R10 R15
      150 FORGLOOP                         R11 2 ; [-75]
      152 NEWTABLE                         R11 0 0
      154 SETTABLEKS                       R11 R1 K22 ["appliedIndices"]
      156 MOVE                             R12 R2
      157 LOADNIL                          R13
      158 LOADNIL                          R14
      159 FORGPREP                         R12
      160 GETTABLEKS                       R18 R16 K3 ["index"]
      162 GETTABLE                         R17 R5 R18
      163 GETTABLE                         R18 R10 R16
      164 JUMPIFNOT                        R18 ; [+50]
      165 GETTABLEKS                       R19 R16 K15 ["meshPart"]
      167 SETTABLEKS                       R18 R19 K11 ["CFrame"]
      169 GETTABLEKS                       R19 R1 K23 ["reinsertions"]
      171 JUMPIF                           R19 ; [+2]
      172 NEWTABLE                         R19 0 0
      174 GETTABLEKS                       R20 R16 K3 ["index"]
      176 GETUPVAL                         R21 3
      177 GETTABLEKS                       R21 R21 K24 ["reinsert"]
      179 MOVE                             R22 R17
      180 GETTABLEKS                       R23 R16 K15 ["meshPart"]
      182 MOVE                             R24 R0
      183 DUPTABLE                         R25 K26 [{"preservePhysics"}]
      184 LOADB                            R26 0
      185 JUMPIFEQKNIL                     R3 ; [+7]
      187 GETTABLEKS                       R27 R3 K25 ["preservePhysics"]
      189 JUMPIFEQKB                       R27 TRUE ; [+2]
      191 LOADB                            R26 0 +1
      192 LOADB                            R26 1
      193 SETTABLEKS                       R26 R25 K25 ["preservePhysics"]
      195 CALL                             R21 4 1
      196 SETTABLE                         R21 R19 R20
      197 SETTABLEKS                       R19 R1 K23 ["reinsertions"]
      199 GETTABLEKS                       R20 R1 K27 ["reinsertionOrder"]
      201 JUMPIF                           R20 ; [+2]
      202 NEWTABLE                         R20 0 0
      204 GETTABLEKS                       R23 R16 K3 ["index"]
      206 FASTCALL2                        TABLE_INSERT R20 R23 ; [+4]
      208 MOVE                             R22 R20
      209 GETIMPORT                        R21 K30 [table.insert]
      211 CALL                             R21 2 0
      212 SETTABLEKS                       R20 R1 K27 ["reinsertionOrder"]
      214 JUMP                             ; [+14]
      215 LOADK                            R21 K14 ["MeshPart"]
      216 NAMECALL                         R19 R17 K8 ["IsA"]
      218 CALL                             R19 2 1
      219 JUMPIFNOT                        R19 ; [+13]
      220 GETUPVAL                         R19 1
      221 GETTABLEKS                       R19 R19 K31 ["applyMeshPreservingTarget"]
      223 MOVE                             R20 R17
      224 GETTABLEKS                       R21 R16 K15 ["meshPart"]
      226 CALL                             R19 2 0
      227 JUMP                             ; [+1]
      228 JUMP                             ; [+4]
      229 GETTABLEKS                       R19 R16 K3 ["index"]
      231 LOADB                            R20 1
      232 SETTABLE                         R20 R11 R19
      233 FORGLOOP                         R12 2 ; [-74]
      235 GETTABLEKS                       R12 R1 K23 ["reinsertions"]
      237 JUMPIFNOT                        R12 ; [+2]
      238 SETTABLEKS                       R5 R1 K32 ["appliedTargets"]
      240 LOADB                            R12 1
      241 RETURN                           R12 1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["collectPartsInOrder"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R3 R1 K1 ["primaryOnly"]
        7 JUMPIF                           R3 ; [+11]
        8 LOADB                            R3 0
        9 GETTABLEKS                       R5 R1 K2 ["tokens"]
       11 LENGTH                           R4 R5
       12 JUMPIFNOTEQKN                    R4 K3 [1] ; [+6]
       14 LENGTH                           R4 R2
       15 JUMPIFEQKN                       R4 K3 [1] ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 JUMPIFNOT                        R3 ; [+8]
       20 GETTABLEN                        R4 R2 1
       21 JUMPIFNOT                        R4 ; [+6]
       22 GETTABLEN                        R4 R2 1
       23 LOADK                            R6 K4 ["MeshPart"]
       24 NAMECALL                         R4 R4 K5 ["IsA"]
       26 CALL                             R4 2 1
       27 JUMPIF                           R4 ; [+2]
       28 LOADB                            R4 0
       29 RETURN                           R4 1
       30 GETTABLEN                        R4 R2 1
       31 NAMECALL                         R6 R4 K6 ["GetJoints"]
       33 CALL                             R6 1 1
       34 LENGTH                           R5 R6
       35 LOADN                            R6 0
       36 JUMPIFNOTLT                      R6 R5 ; [+3]
       38 LOADB                            R5 0
       39 RETURN                           R5 1
       40 NAMECALL                         R5 R4 K7 ["GetDescendants"]
       42 CALL                             R5 1 3
       43 FORGPREP                         R5
       44 LOADK                            R12 K8 ["Attachment"]
       45 NAMECALL                         R10 R9 K5 ["IsA"]
       47 CALL                             R10 2 1
       48 JUMPIF                           R10 ; [+10]
       49 LOADK                            R12 K9 ["FaceInstance"]
       50 NAMECALL                         R10 R9 K5 ["IsA"]
       52 CALL                             R10 2 1
       53 JUMPIF                           R10 ; [+5]
       54 LOADK                            R12 K10 ["SurfaceGuiBase"]
       55 NAMECALL                         R10 R9 K5 ["IsA"]
       57 CALL                             R10 2 1
       58 JUMPIFNOT                        R10 ; [+2]
       59 LOADB                            R10 0
       60 RETURN                           R10 1
       61 FORGLOOP                         R5 2 ; [-18]
       63 LOADB                            R5 1
       64 RETURN                           R5 1

PROTO_33:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["canFlipImportedPart"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 JUMPIF                           R2 ; [+2]
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K1 ["collectPartsInOrder"]
       12 MOVE                             R4 R0
       13 CALL                             R3 1 1
       14 GETTABLEN                        R2 R3 1
       15 GETTABLEKS                       R3 R2 K2 ["CFrame"]
       17 GETUPVAL                         R4 1
       18 MUL                              R3 R3 R4
       19 SETTABLEKS                       R3 R2 K2 ["CFrame"]
       21 GETTABLEKS                       R3 R2 K2 ["CFrame"]
       23 GETTABLEKS                       R3 R3 K3 ["Rotation"]
       25 SETTABLEKS                       R3 R1 K4 ["importFlippedRotation"]
       27 LOADB                            R3 1
       28 RETURN                           R3 1

PROTO_34:
        0 GETTABLEKS                       R2 R1 K0 ["importFlippedRotation"]
        2 JUMPIF                           R2 ; [+2]
        3 LOADB                            R3 0
        4 RETURN                           R3 1
        5 LOADNIL                          R3
        6 SETTABLEKS                       R3 R1 K0 ["importFlippedRotation"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K1 ["collectPartsInOrder"]
       11 MOVE                             R5 R0
       12 CALL                             R4 1 1
       13 GETTABLEN                        R3 R4 1
       14 JUMPIFNOT                        R3 ; [+10]
       15 GETTABLEKS                       R4 R3 K2 ["CFrame"]
       17 GETTABLEKS                       R4 R4 K3 ["Rotation"]
       19 MOVE                             R6 R2
       20 LOADK                            R7 K4 [0.0001]
       21 NAMECALL                         R4 R4 K5 ["FuzzyEq"]
       23 CALL                             R4 3 1
       24 JUMPIF                           R4 ; [+2]
       25 LOADB                            R4 0
       26 RETURN                           R4 1
       27 GETTABLEKS                       R4 R3 K2 ["CFrame"]
       29 GETUPVAL                         R5 1
       30 MUL                              R4 R4 R5
       31 SETTABLEKS                       R4 R3 K2 ["CFrame"]
       33 LOADB                            R4 1
       34 RETURN                           R4 1

PROTO_35:
        0 GETTABLEKS                       R2 R1 K0 ["snapshot"]
        2 GETTABLEKS                       R3 R1 K1 ["reinsertions"]
        4 GETTABLEKS                       R4 R1 K2 ["appliedTargets"]
        6 JUMPIFNOT                        R3 ; [+30]
        7 JUMPIFNOT                        R4 ; [+29]
        8 JUMPIF                           R2 ; [+2]
        9 LOADB                            R5 0
       10 RETURN                           R5 1
       11 GETTABLEKS                       R5 R1 K3 ["reinsertionOrder"]
       13 JUMPIF                           R5 ; [+2]
       14 NEWTABLE                         R5 0 0
       16 LENGTH                           R8 R5
       17 LOADN                            R6 1
       18 LOADN                            R7 -1
       19 FORNPREP                         R6
       20 GETUPVAL                         R9 0
       21 GETTABLEKS                       R9 R9 K4 ["undo"]
       23 GETTABLE                         R11 R5 R8
       24 GETTABLE                         R10 R3 R11
       25 CALL                             R9 1 0
       26 FORNLOOP                         R6
       27 LOADNIL                          R6
       28 SETTABLEKS                       R6 R1 K1 ["reinsertions"]
       30 LOADNIL                          R6
       31 SETTABLEKS                       R6 R1 K3 ["reinsertionOrder"]
       33 LOADNIL                          R6
       34 SETTABLEKS                       R6 R1 K2 ["appliedTargets"]
       36 JUMP                             ; [+10]
       37 JUMPIFNOT                        R2 ; [+7]
       38 GETUPVAL                         R5 1
       39 GETTABLEKS                       R5 R5 K5 ["canApplyPlan"]
       41 MOVE                             R6 R0
       42 MOVE                             R7 R1
       43 CALL                             R5 2 1
       44 JUMPIF                           R5 ; [+2]
       45 LOADB                            R5 0
       46 RETURN                           R5 1
       47 GETTABLEKS                       R5 R1 K6 ["appliedIndices"]
       49 MOVE                             R6 R4
       50 JUMPIF                           R6 ; [+5]
       51 GETUPVAL                         R6 1
       52 GETTABLEKS                       R6 R6 K7 ["collectPartsInOrder"]
       54 MOVE                             R7 R0
       55 CALL                             R6 1 1
       56 MOVE                             R7 R6
       57 LOADNIL                          R8
       58 LOADNIL                          R9
       59 FORGPREP                         R7
       60 GETTABLEKS                       R12 R1 K8 ["primaryOnly"]
       62 JUMPIFNOT                        R12 ; [+3]
       63 LOADN                            R12 1
       64 JUMPIFLT                         R12 R10 ; [+41]
       66 LOADK                            R14 K9 ["MeshPart"]
       67 NAMECALL                         R12 R11 K10 ["IsA"]
       69 CALL                             R12 2 1
       70 JUMPIFNOT                        R12 ; [+33]
       71 JUMPIFNOT                        R3 ; [+2]
       72 GETTABLE                         R12 R3 R10
       73 JUMPIF                           R12 ; [+30]
       74 JUMPIFNOT                        R5 ; [+2]
       75 GETTABLE                         R12 R5 R10
       76 JUMPIFNOT                        R12 ; [+27]
       77 GETTABLEKS                       R15 R1 K11 ["tokens"]
       79 GETTABLE                         R14 R15 R10
       80 NAMECALL                         R12 R2 K12 ["FindFirstChild"]
       82 CALL                             R12 2 1
       83 JUMPIFNOT                        R12 ; [+5]
       84 LOADK                            R15 K9 ["MeshPart"]
       85 NAMECALL                         R13 R12 K10 ["IsA"]
       87 CALL                             R13 2 1
       88 JUMPIF                           R13 ; [+2]
       89 LOADB                            R13 0
       90 RETURN                           R13 1
       91 NAMECALL                         R13 R12 K13 ["Clone"]
       93 CALL                             R13 1 1
       94 GETUPVAL                         R14 1
       95 GETTABLEKS                       R14 R14 K14 ["applyMeshPreservingTarget"]
       97 MOVE                             R15 R11
       98 MOVE                             R16 R13
       99 DUPTABLE                         R17 K17 [{["appearanceIsAuthoritative"] = True}]
      100 CALL                             R14 3 0
      101 NAMECALL                         R14 R13 K18 ["Destroy"]
      103 CALL                             R14 1 0
      104 FORGLOOP                         R7 2 ; [-45]
      106 LOADB                            R7 1
      107 RETURN                           R7 1

PROTO_36:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 GETTABLEKS                       R2 R0 K3 ["Name"]
        4 LOADK                            R3 K4 ["^G3D%d+_"]
        5 LOADK                            R4 K5 [""]
        6 CALL                             R1 3 1
        7 JUMPIFEQKS                       R1 K5 [""] ; [+7]
        9 GETTABLEKS                       R2 R0 K3 ["Name"]
       11 JUMPIFEQ                         R1 R2 ; [+3]
       13 SETTABLEKS                       R1 R0 K3 ["Name"]
       15 NAMECALL                         R2 R0 K6 ["GetChildren"]
       17 CALL                             R2 1 3
       18 FORGPREP                         R2
       19 GETUPVAL                         R7 0
       20 MOVE                             R8 R6
       21 CALL                             R7 1 0
       22 FORGLOOP                         R2 2 ; [-4]
       24 RETURN                           R0 0

PROTO_37:
        0 DUPCLOSURE                       R1 K0 [PROTO_36]
        1 CAPTURE                          VAL R1
        2 MOVE                             R2 R1
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_38:
        0 GETTABLEKS                       R2 R0 K0 ["SourceType"]
        2 FASTCALL1                        TOSTRING R2 ; [+2]
        3 GETIMPORT                        R1 K2 [tostring]
        5 CALL                             R1 1 1
        6 LOADK                            R3 K3 ["^Enum%.ContentSourceType%."]
        7 LOADK                            R4 K4 [""]
        8 NAMECALL                         R1 R1 K5 ["gsub"]
       10 CALL                             R1 3 1
       11 GETTABLEKS                       R2 R0 K6 ["Uri"]
       13 JUMPIFNOT                        R2 ; [+7]
       14 LOADK                            R3 K7 ["%*:%*"]
       15 MOVE                             R5 R1
       16 MOVE                             R6 R2
       17 NAMECALL                         R3 R3 K8 ["format"]
       19 CALL                             R3 3 1
       20 RETURN                           R3 1
       21 MOVE                             R3 R1
       22 RETURN                           R3 1

PROTO_39:
        0 GETIMPORT                        R1 K2 [string.format]
        2 LOADK                            R2 K3 ["%.3f,%.3f,%.3f"]
        3 GETTABLEKS                       R3 R0 K4 ["X"]
        5 GETTABLEKS                       R4 R0 K5 ["Y"]
        7 GETTABLEKS                       R5 R0 K6 ["Z"]
        9 CALL                             R1 4 -1
       10 RETURN                           R1 -1

PROTO_40:
        0 LOADK                            R3 K0 ["MeshPart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+39]
        5 LOADK                            R3 K2 ["PVInstance"]
        6 NAMECALL                         R1 R0 K1 ["IsA"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+25]
       10 LOADK                            R1 K3 ["%* \"%*\" [pivot=%*]"]
       11 GETTABLEKS                       R3 R0 K4 ["ClassName"]
       13 GETTABLEKS                       R4 R0 K5 ["Name"]
       15 NAMECALL                         R6 R0 K6 ["GetPivot"]
       17 CALL                             R6 1 1
       18 GETTABLEKS                       R6 R6 K7 ["Position"]
       20 GETIMPORT                        R7 K10 [string.format]
       22 LOADK                            R8 K11 ["%.3f,%.3f,%.3f"]
       23 GETTABLEKS                       R9 R6 K12 ["X"]
       25 GETTABLEKS                       R10 R6 K13 ["Y"]
       27 GETTABLEKS                       R11 R6 K14 ["Z"]
       29 CALL                             R7 4 1
       30 MOVE                             R5 R7
       31 NAMECALL                         R1 R1 K9 ["format"]
       33 CALL                             R1 4 1
       34 RETURN                           R1 1
       35 LOADK                            R1 K15 ["%* \"%*\""]
       36 GETTABLEKS                       R3 R0 K4 ["ClassName"]
       38 GETTABLEKS                       R4 R0 K5 ["Name"]
       40 NAMECALL                         R1 R1 K9 ["format"]
       42 CALL                             R1 3 1
       43 RETURN                           R1 1
       44 LOADK                            R3 K16 ["SurfaceAppearance"]
       45 NAMECALL                         R1 R0 K17 ["FindFirstChildOfClass"]
       47 CALL                             R1 2 1
       48 GETIMPORT                        R2 K10 [string.format]
       50 LOADK                            R3 K18 ["MeshPart \"%s\" [token=%s pos=%s size=%s mesh=%s texture=%s skinned=%s surfaceAppearance=%s]"]
       51 GETTABLEKS                       R4 R0 K5 ["Name"]
       53 GETUPVAL                         R6 0
       54 GETTABLEKS                       R6 R6 K19 ["parseTokenIndex"]
       56 GETTABLEKS                       R7 R0 K5 ["Name"]
       58 CALL                             R6 1 -1
       59 FASTCALL                         TOSTRING ; [+2]
       60 GETIMPORT                        R5 K21 [tostring]
       62 CALL                             R5 -1 1
       63 GETTABLEKS                       R7 R0 K7 ["Position"]
       65 GETIMPORT                        R8 K10 [string.format]
       67 LOADK                            R9 K11 ["%.3f,%.3f,%.3f"]
       68 GETTABLEKS                       R10 R7 K12 ["X"]
       70 GETTABLEKS                       R11 R7 K13 ["Y"]
       72 GETTABLEKS                       R12 R7 K14 ["Z"]
       74 CALL                             R8 4 1
       75 MOVE                             R6 R8
       76 GETTABLEKS                       R8 R0 K22 ["Size"]
       78 GETIMPORT                        R9 K10 [string.format]
       80 LOADK                            R10 K11 ["%.3f,%.3f,%.3f"]
       81 GETTABLEKS                       R11 R8 K12 ["X"]
       83 GETTABLEKS                       R12 R8 K13 ["Y"]
       85 GETTABLEKS                       R13 R8 K14 ["Z"]
       87 CALL                             R9 4 1
       88 MOVE                             R7 R9
       89 GETTABLEKS                       R9 R0 K23 ["MeshContent"]
       91 GETTABLEKS                       R11 R9 K24 ["SourceType"]
       93 FASTCALL1                        TOSTRING R11 ; [+2]
       94 GETIMPORT                        R10 K21 [tostring]
       96 CALL                             R10 1 1
       97 LOADK                            R12 K25 ["^Enum%.ContentSourceType%."]
       98 LOADK                            R13 K26 [""]
       99 NAMECALL                         R10 R10 K27 ["gsub"]
      101 CALL                             R10 3 1
      102 GETTABLEKS                       R11 R9 K28 ["Uri"]
      104 JUMPIFNOT                        R11 ; [+8]
      105 LOADK                            R12 K29 ["%*:%*"]
      106 MOVE                             R14 R10
      107 MOVE                             R15 R11
      108 NAMECALL                         R12 R12 K9 ["format"]
      110 CALL                             R12 3 1
      111 MOVE                             R8 R12
      112 JUMP                             ; [+1]
      113 MOVE                             R8 R10
      114 GETTABLEKS                       R10 R0 K30 ["TextureContent"]
      116 GETTABLEKS                       R12 R10 K24 ["SourceType"]
      118 FASTCALL1                        TOSTRING R12 ; [+2]
      119 GETIMPORT                        R11 K21 [tostring]
      121 CALL                             R11 1 1
      122 LOADK                            R13 K25 ["^Enum%.ContentSourceType%."]
      123 LOADK                            R14 K26 [""]
      124 NAMECALL                         R11 R11 K27 ["gsub"]
      126 CALL                             R11 3 1
      127 GETTABLEKS                       R12 R10 K28 ["Uri"]
      129 JUMPIFNOT                        R12 ; [+8]
      130 LOADK                            R13 K29 ["%*:%*"]
      131 MOVE                             R15 R11
      132 MOVE                             R16 R12
      133 NAMECALL                         R13 R13 K9 ["format"]
      135 CALL                             R13 3 1
      136 MOVE                             R9 R13
      137 JUMP                             ; [+1]
      138 MOVE                             R9 R11
      139 GETTABLEKS                       R11 R0 K31 ["HasSkinnedMesh"]
      141 FASTCALL1                        TOSTRING R11 ; [+2]
      142 GETIMPORT                        R10 K21 [tostring]
      144 CALL                             R10 1 1
      145 JUMPIFNOT                        R1 ; [+2]
      146 LOADK                            R11 K32 ["yes"]
      147 JUMP                             ; [+1]
      148 LOADK                            R11 K33 ["no"]
      149 CALL                             R2 9 -1
      150 RETURN                           R2 -1

PROTO_41:
        0 ORK                              R2 R1 K0 [""]
        1 NEWTABLE                         R3 0 1
        3 LOADK                            R4 K1 ["%*%*"]
        4 MOVE                             R6 R2
        5 GETUPVAL                         R7 0
        6 MOVE                             R8 R0
        7 CALL                             R7 1 1
        8 NAMECALL                         R4 R4 K2 ["format"]
       10 CALL                             R4 3 1
       11 SETLIST                          R3 R4 1 [1]
       13 NAMECALL                         R4 R0 K3 ["GetChildren"]
       15 CALL                             R4 1 3
       16 FORGPREP                         R4
       17 MOVE                             R10 R3
       18 GETUPVAL                         R11 1
       19 GETTABLEKS                       R11 R11 K4 ["describeTree"]
       21 MOVE                             R12 R8
       22 MOVE                             R14 R2
       23 LOADK                            R15 K5 ["  "]
       24 CONCAT                           R13 R14 R15
       25 CALL                             R11 2 -1
       26 FASTCALL                         TABLE_INSERT ; [+2]
       27 GETIMPORT                        R9 K8 [table.insert]
       29 CALL                             R9 -1 0
       30 FORGLOOP                         R4 2 ; [-14]
       32 GETIMPORT                        R4 K10 [table.concat]
       34 MOVE                             R5 R3
       35 LOADK                            R6 K11 ["\n"]
       36 CALL                             R4 2 -1
       37 RETURN                           R4 -1

PROTO_42:
        0 NEWTABLE                         R1 0 1
        2 LOADK                            R2 K0 ["%* exported mesh part(s):"]
        3 GETTABLEKS                       R5 R0 K1 ["tokens"]
        5 LENGTH                           R4 R5
        6 NAMECALL                         R2 R2 K2 ["format"]
        8 CALL                             R2 2 1
        9 SETLIST                          R1 R2 1 [1]
       11 GETTABLEKS                       R2 R0 K1 ["tokens"]
       13 LOADNIL                          R3
       14 LOADNIL                          R4
       15 FORGPREP                         R2
       16 LOADK                            R9 K3 ["  [%*] \"%*\" -> \"%*\""]
       17 MOVE                             R11 R5
       18 GETTABLEKS                       R13 R0 K4 ["originalNames"]
       20 GETTABLE                         R12 R13 R5
       21 MOVE                             R13 R6
       22 NAMECALL                         R9 R9 K2 ["format"]
       24 CALL                             R9 4 1
       25 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       27 MOVE                             R8 R1
       28 GETIMPORT                        R7 K7 [table.insert]
       30 CALL                             R7 2 0
       31 FORGLOOP                         R2 2 ; [-16]
       33 GETIMPORT                        R2 K9 [table.concat]
       35 MOVE                             R3 R1
       36 LOADK                            R4 K10 ["\n"]
       37 CALL                             R2 2 -1
       38 RETURN                           R2 -1

PROTO_43:
        0 JUMPIF                           R1 ; [+8]
        1 LOADK                            R2 K0 ["MATCH FAILED for %* exported part(s) — would fall back to legacy replace"]
        2 GETTABLEKS                       R5 R0 K1 ["tokens"]
        4 LENGTH                           R4 R5
        5 NAMECALL                         R2 R2 K2 ["format"]
        7 CALL                             R2 2 1
        8 RETURN                           R2 1
        9 NEWTABLE                         R2 0 1
       11 LOADK                            R3 K3 ["MATCH OK %*/%*:"]
       12 LENGTH                           R5 R1
       13 GETTABLEKS                       R7 R0 K1 ["tokens"]
       15 LENGTH                           R6 R7
       16 NAMECALL                         R3 R3 K2 ["format"]
       18 CALL                             R3 3 1
       19 SETLIST                          R2 R3 1 [1]
       21 MOVE                             R3 R1
       22 LOADNIL                          R4
       23 LOADNIL                          R5
       24 FORGPREP                         R3
       25 LOADK                            R10 K4 ["  [%*] \"%*\" <- \"%*\""]
       26 GETTABLEKS                       R12 R7 K5 ["index"]
       28 GETTABLEKS                       R14 R0 K6 ["originalNames"]
       30 GETTABLEKS                       R15 R7 K5 ["index"]
       32 GETTABLE                         R13 R14 R15
       33 GETTABLEKS                       R14 R7 K7 ["meshPart"]
       35 GETTABLEKS                       R14 R14 K8 ["Name"]
       37 NAMECALL                         R10 R10 K2 ["format"]
       39 CALL                             R10 4 1
       40 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       42 MOVE                             R9 R2
       43 GETIMPORT                        R8 K11 [table.insert]
       45 CALL                             R8 2 0
       46 FORGLOOP                         R3 2 ; [-22]
       48 GETIMPORT                        R3 K13 [table.concat]
       50 MOVE                             R4 R2
       51 LOADK                            R5 K14 ["\n"]
       52 CALL                             R3 2 -1
       53 RETURN                           R3 -1

PROTO_44:
        0 NEWTABLE                         R3 0 1
        2 LOADK                            R4 K0 ["EXPORTED %*"]
        3 GETUPVAL                         R6 0
        4 GETTABLEKS                       R6 R6 K1 ["describePlan"]
        6 MOVE                             R7 R0
        7 CALL                             R6 1 1
        8 NAMECALL                         R4 R4 K2 ["format"]
       10 CALL                             R4 2 1
       11 SETLIST                          R3 R4 1 [1]
       13 NEWTABLE                         R4 0 0
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K3 ["collectMeshPartsInOrder"]
       18 MOVE                             R6 R1
       19 CALL                             R5 1 3
       20 FORGPREP                         R5
       21 GETTABLEKS                       R10 R9 K4 ["MeshContent"]
       23 GETTABLEKS                       R10 R10 K5 ["Uri"]
       25 JUMPIFNOT                        R10 ; [+16]
       26 GETTABLE                         R11 R4 R10
       27 JUMPIFNOT                        R11 ; [+13]
       28 LOADK                            R14 K6 ["  NOTE source part [%*] shares its mesh asset with part [%*]"]
       29 MOVE                             R16 R8
       30 MOVE                             R17 R11
       31 NAMECALL                         R14 R14 K2 ["format"]
       33 CALL                             R14 3 1
       34 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
       36 MOVE                             R13 R3
       37 GETIMPORT                        R12 K9 [table.insert]
       39 CALL                             R12 2 0
       40 JUMP                             ; [+1]
       41 SETTABLE                         R8 R4 R10
       42 FORGLOOP                         R5 2 ; [-22]
       44 FASTCALL2K                       TABLE_INSERT R3 K10 ; [+5]
       46 MOVE                             R6 R3
       47 LOADK                            R7 K10 ["EXPORTED positions (as recorded, relative to the de-rotated export root):"]
       48 GETIMPORT                        R5 K9 [table.insert]
       50 CALL                             R5 2 0
       51 GETTABLEKS                       R5 R0 K11 ["relativePositions"]
       53 LOADNIL                          R6
       54 LOADNIL                          R7
       55 FORGPREP                         R5
       56 GETTABLEKS                       R12 R0 K13 ["originalNames"]
       58 GETTABLE                         R11 R12 R8
       59 ORK                              R10 R11 K12 ["?"]
       60 GETTABLEKS                       R12 R0 K14 ["sizes"]
       62 GETTABLE                         R11 R12 R8
       63 LOADK                            R14 K15 ["  [%*] \"%*\" relPos=%* size=%*"]
       64 MOVE                             R16 R8
       65 MOVE                             R17 R10
       66 GETIMPORT                        R18 K17 [string.format]
       68 LOADK                            R19 K18 ["%.3f,%.3f,%.3f"]
       69 GETTABLEKS                       R20 R9 K19 ["X"]
       71 GETTABLEKS                       R21 R9 K20 ["Y"]
       73 GETTABLEKS                       R22 R9 K21 ["Z"]
       75 CALL                             R18 4 1
       76 JUMPIFNOT                        R11 ; [+11]
       77 GETIMPORT                        R19 K17 [string.format]
       79 LOADK                            R20 K18 ["%.3f,%.3f,%.3f"]
       80 GETTABLEKS                       R21 R11 K19 ["X"]
       82 GETTABLEKS                       R22 R11 K20 ["Y"]
       84 GETTABLEKS                       R23 R11 K21 ["Z"]
       86 CALL                             R19 4 1
       87 JUMP                             ; [+1]
       88 LOADK                            R19 K12 ["?"]
       89 NAMECALL                         R14 R14 K2 ["format"]
       91 CALL                             R14 5 1
       92 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
       94 MOVE                             R13 R3
       95 GETIMPORT                        R12 K9 [table.insert]
       97 CALL                             R12 2 0
       98 FORGLOOP                         R5 2 ; [-43]
      100 LOADK                            R7 K22 ["SOURCE tree:\n%*"]
      101 GETUPVAL                         R9 0
      102 GETTABLEKS                       R9 R9 K23 ["describeTree"]
      104 MOVE                             R10 R1
      105 CALL                             R9 1 1
      106 NAMECALL                         R7 R7 K2 ["format"]
      108 CALL                             R7 2 1
      109 FASTCALL2                        TABLE_INSERT R3 R7 ; [+4]
      111 MOVE                             R6 R3
      112 GETIMPORT                        R5 K9 [table.insert]
      114 CALL                             R5 2 0
      115 LOADK                            R7 K24 ["RETURNED tree:\n%*"]
      116 GETUPVAL                         R9 0
      117 GETTABLEKS                       R9 R9 K23 ["describeTree"]
      119 MOVE                             R10 R2
      120 CALL                             R9 1 1
      121 NAMECALL                         R7 R7 K2 ["format"]
      123 CALL                             R7 2 1
      124 FASTCALL2                        TABLE_INSERT R3 R7 ; [+4]
      126 MOVE                             R6 R3
      127 GETIMPORT                        R5 K9 [table.insert]
      129 CALL                             R5 2 0
      130 GETIMPORT                        R5 K26 [table.concat]
      132 MOVE                             R6 R3
      133 LOADK                            R7 K27 ["\n"]
      134 CALL                             R5 2 -1
      135 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["PartReinsert"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K6 ["Flags"]
       18 GETTABLEKS                       R2 R2 K7 ["getFFlagGen3dMeshReapplyTolerateStructureChanges"]
       20 CALL                             R1 1 1
       21 NEWTABLE                         R2 32 0
       23 LOADK                            R3 K8 ["G3D"]
       24 SETTABLEKS                       R3 R2 K9 ["TOKEN_PREFIX"]
       26 DUPCLOSURE                       R3 K10 [PROTO_0]
       27 SETTABLEKS                       R3 R2 K11 ["sanitizeName"]
       29 DUPCLOSURE                       R3 K12 [PROTO_1]
       30 CAPTURE                          VAL R2
       31 SETTABLEKS                       R3 R2 K13 ["makeToken"]
       33 DUPCLOSURE                       R3 K14 [PROTO_2]
       34 SETTABLEKS                       R3 R2 K15 ["parseTokenIndex"]
       36 DUPCLOSURE                       R3 K16 [PROTO_3]
       37 SETTABLEKS                       R3 R2 K17 ["collectMeshPartsInOrder"]
       39 DUPCLOSURE                       R3 K18 [PROTO_4]
       40 SETTABLEKS                       R3 R2 K19 ["collectPartsInOrder"]
       42 DUPCLOSURE                       R3 K20 [PROTO_5]
       43 SETTABLEKS                       R3 R2 K21 ["findSingleMeshPart"]
       45 DUPCLOSURE                       R4 K22 [PROTO_6]
       46 DUPCLOSURE                       R5 K23 [PROTO_8]
       47 CAPTURE                          VAL R2
       48 SETTABLEKS                       R5 R2 K24 ["findPrimaryMeshPart"]
       50 DUPCLOSURE                       R5 K25 [PROTO_9]
       51 DUPCLOSURE                       R6 K26 [PROTO_10]
       52 DUPCLOSURE                       R7 K27 [PROTO_11]
       53 SETTABLEKS                       R7 R2 K28 ["isUnrotated"]
       55 DUPCLOSURE                       R7 K29 [PROTO_12]
       56 CAPTURE                          VAL R2
       57 SETTABLEKS                       R7 R2 K30 ["getDerotation"]
       59 DUPCLOSURE                       R7 K31 [PROTO_13]
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R5
       62 SETTABLEKS                       R7 R2 K32 ["createPlan"]
       64 DUPCLOSURE                       R7 K33 [PROTO_14]
       65 SETTABLEKS                       R7 R2 K34 ["destroyPlan"]
       67 DUPCLOSURE                       R7 K35 [PROTO_15]
       68 SETTABLEKS                       R7 R2 K36 ["isReapplyEligible"]
       70 DUPCLOSURE                       R7 K37 [PROTO_17]
       71 CAPTURE                          VAL R3
       72 DUPCLOSURE                       R8 K38 [PROTO_18]
       73 CAPTURE                          VAL R2
       74 DUPCLOSURE                       R9 K39 [PROTO_19]
       75 DUPCLOSURE                       R10 K40 [PROTO_20]
       76 DUPCLOSURE                       R11 K41 [PROTO_21]
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R9
       79 DUPCLOSURE                       R12 K42 [PROTO_22]
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R11
       82 DUPCLOSURE                       R13 K43 [PROTO_23]
       83 CAPTURE                          VAL R11
       84 DUPCLOSURE                       R14 K44 [PROTO_24]
       85 CAPTURE                          VAL R3
       86 CAPTURE                          VAL R7
       87 CAPTURE                          VAL R8
       88 CAPTURE                          VAL R12
       89 CAPTURE                          VAL R13
       90 SETTABLEKS                       R14 R2 K45 ["resolveIncomingParts"]
       92 DUPCLOSURE                       R14 K46 [PROTO_25]
       93 CAPTURE                          VAL R7
       94 CAPTURE                          VAL R2
       95 SETTABLEKS                       R14 R2 K47 ["resolveIncomingPartsPartially"]
       97 DUPCLOSURE                       R14 K48 [PROTO_26]
       98 SETTABLEKS                       R14 R2 K49 ["applyMeshPreservingTarget"]
      100 DUPCLOSURE                       R14 K50 [PROTO_27]
      101 CAPTURE                          VAL R2
      102 DUPCLOSURE                       R15 K51 [PROTO_28]
      103 CAPTURE                          VAL R2
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R14
      106 SETTABLEKS                       R15 R2 K52 ["canApplyPlan"]
      108 DUPCLOSURE                       R15 K53 [PROTO_29]
      109 DUPCLOSURE                       R16 K54 [PROTO_30]
      110 DUPCLOSURE                       R17 K55 [PROTO_31]
      111 CAPTURE                          VAL R16
      112 CAPTURE                          VAL R2
      113 CAPTURE                          VAL R15
      114 CAPTURE                          VAL R0
      115 SETTABLEKS                       R17 R2 K56 ["applyPlan"]
      117 GETIMPORT                        R17 K59 [CFrame.Angles]
      119 LOADN                            R18 0
      120 LOADK                            R19 K60 [3.141592653589793]
      121 LOADN                            R20 0
      122 CALL                             R17 3 1
      123 DUPCLOSURE                       R18 K61 [PROTO_32]
      124 CAPTURE                          VAL R2
      125 SETTABLEKS                       R18 R2 K62 ["canFlipImportedPart"]
      127 DUPCLOSURE                       R18 K63 [PROTO_33]
      128 CAPTURE                          VAL R2
      129 CAPTURE                          VAL R17
      130 SETTABLEKS                       R18 R2 K64 ["flipImportedPart"]
      132 DUPCLOSURE                       R18 K65 [PROTO_34]
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R17
      135 SETTABLEKS                       R18 R2 K66 ["unflipImportedPart"]
      137 DUPCLOSURE                       R18 K67 [PROTO_35]
      138 CAPTURE                          VAL R0
      139 CAPTURE                          VAL R2
      140 SETTABLEKS                       R18 R2 K68 ["revertPlan"]
      142 DUPCLOSURE                       R18 K69 [PROTO_37]
      143 SETTABLEKS                       R18 R2 K70 ["stripTokenNames"]
      145 DUPCLOSURE                       R18 K71 [PROTO_38]
      146 DUPCLOSURE                       R19 K72 [PROTO_39]
      147 DUPCLOSURE                       R20 K73 [PROTO_40]
      148 CAPTURE                          VAL R2
      149 DUPCLOSURE                       R21 K74 [PROTO_41]
      150 CAPTURE                          VAL R20
      151 CAPTURE                          VAL R2
      152 SETTABLEKS                       R21 R2 K75 ["describeTree"]
      154 DUPCLOSURE                       R21 K76 [PROTO_42]
      155 SETTABLEKS                       R21 R2 K77 ["describePlan"]
      157 DUPCLOSURE                       R21 K78 [PROTO_43]
      158 SETTABLEKS                       R21 R2 K79 ["describeMatch"]
      160 DUPCLOSURE                       R21 K80 [PROTO_44]
      161 CAPTURE                          VAL R2
      162 SETTABLEKS                       R21 R2 K81 ["describeMatchFailure"]
      164 RETURN                           R2 1
