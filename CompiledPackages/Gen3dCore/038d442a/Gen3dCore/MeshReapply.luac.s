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
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K1 ["collectPartsInOrder"]
       12 MOVE                             R4 R0
       13 CALL                             R3 1 1
       14 LOADB                            R4 0
       15 MOVE                             R5 R3
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 JUMPIFNOT                        R2 ; [+3]
       20 LOADN                            R10 1
       21 JUMPIFLT                         R10 R8 ; [+10]
       23 LOADK                            R12 K2 ["MeshPart"]
       24 NAMECALL                         R10 R9 K3 ["IsA"]
       26 CALL                             R10 2 1
       27 JUMPIFNOT                        R10 ; [+2]
       28 LOADB                            R4 1
       29 JUMP                             ; [+2]
       30 FORGLOOP                         R5 2 ; [-12]
       32 JUMPIF                           R4 ; [+2]
       33 LOADNIL                          R5
       34 RETURN                           R5 1
       35 LOADK                            R7 K4 ["PVInstance"]
       36 NAMECALL                         R5 R0 K3 ["IsA"]
       38 CALL                             R5 2 1
       39 JUMPIF                           R5 ; [+3]
       40 GETIMPORT                        R5 K7 [CFrame.identity]
       42 RETURN                           R5 1
       43 JUMPIFNOT                        R2 ; [+8]
       44 LOADK                            R8 K8 ["BasePart"]
       45 NAMECALL                         R6 R0 K3 ["IsA"]
       47 CALL                             R6 2 1
       48 JUMPIFNOT                        R6 ; [+3]
       49 GETTABLEKS                       R5 R0 K5 ["CFrame"]
       51 JUMP                             ; [+3]
       52 NAMECALL                         R5 R0 K9 ["GetPivot"]
       54 CALL                             R5 1 1
       55 JUMPIFEQKNIL                     R1 ; [+14]
       57 GETTABLEKS                       R6 R1 K10 ["allowRotatedParts"]
       59 JUMPIFNOT                        R6 ; [+10]
       60 GETIMPORT                        R7 K12 [CFrame.new]
       62 GETTABLEKS                       R8 R5 K13 ["Position"]
       64 CALL                             R7 1 1
       65 NAMECALL                         R8 R5 K14 ["Inverse"]
       67 CALL                             R8 1 1
       68 MUL                              R6 R7 R8
       69 RETURN                           R6 1
       70 MOVE                             R6 R3
       71 LOADNIL                          R7
       72 LOADNIL                          R8
       73 FORGPREP                         R6
       74 JUMPIFNOT                        R2 ; [+3]
       75 LOADN                            R11 1
       76 JUMPIFLT                         R11 R9 ; [+21]
       78 LOADK                            R13 K2 ["MeshPart"]
       79 NAMECALL                         R11 R10 K3 ["IsA"]
       81 CALL                             R11 2 1
       82 JUMPIFNOT                        R11 ; [+13]
       83 GETTABLEKS                       R11 R10 K5 ["CFrame"]
       85 GETTABLEKS                       R11 R11 K15 ["Rotation"]
       87 GETTABLEKS                       R13 R5 K15 ["Rotation"]
       89 LOADK                            R14 K16 [0.0001]
       90 NAMECALL                         R11 R11 K17 ["FuzzyEq"]
       92 CALL                             R11 3 1
       93 JUMPIF                           R11 ; [+2]
       94 LOADNIL                          R11
       95 RETURN                           R11 1
       96 FORGLOOP                         R6 2 ; [-23]
       98 GETIMPORT                        R7 K12 [CFrame.new]
      100 GETTABLEKS                       R8 R5 K13 ["Position"]
      102 CALL                             R7 1 1
      103 NAMECALL                         R8 R5 K14 ["Inverse"]
      105 CALL                             R8 1 1
      106 MUL                              R6 R7 R8
      107 RETURN                           R6 1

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
      108 MOVE                             R13 R4
      109 LOADNIL                          R14
      110 LOADNIL                          R15
      111 FORGPREP                         R13
      112 GETUPVAL                         R18 0
      113 GETTABLEKS                       R18 R18 K17 ["makeToken"]
      115 MOVE                             R19 R16
      116 GETTABLEKS                       R20 R17 K18 ["Name"]
      118 CALL                             R18 2 1
      119 GETTABLEKS                       R19 R17 K18 ["Name"]
      121 SETTABLE                         R19 R10 R16
      122 GETTABLEKS                       R20 R17 K15 ["Position"]
      124 SUB                              R19 R20 R8
      125 SETTABLE                         R19 R11 R16
      126 GETTABLEKS                       R19 R17 K19 ["Size"]
      128 SETTABLE                         R19 R12 R16
      129 SETTABLE                         R18 R9 R16
      130 SETTABLEKS                       R18 R17 K18 ["Name"]
      132 FORGLOOP                         R13 2 ; [-21]
      134 DUPTABLE                         R13 K26 [{"tokens", "originalNames", "relativePositions", "sizes", "snapshot", "primaryOnly", "baked"}]
      135 SETTABLEKS                       R9 R13 K20 ["tokens"]
      137 SETTABLEKS                       R10 R13 K21 ["originalNames"]
      139 SETTABLEKS                       R11 R13 K22 ["relativePositions"]
      141 SETTABLEKS                       R12 R13 K23 ["sizes"]
      143 GETUPVAL                         R14 1
      144 JUMPIFNOT                        R2 ; [+6]
      145 NEWTABLE                         R15 0 1
      147 GETTABLEN                        R16 R4 1
      148 SETLIST                          R15 R16 1 [1]
      150 JUMP                             ; [+1]
      151 MOVE                             R15 R4
      152 CALL                             R14 1 1
      153 SETTABLEKS                       R14 R13 K24 ["snapshot"]
      155 SETTABLEKS                       R2 R13 K0 ["primaryOnly"]
      157 SETTABLEKS                       R7 R13 K25 ["baked"]
      159 RETURN                           R13 1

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
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R0
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETUPVAL                         R9 0
        9 GETTABLEKS                       R9 R9 K0 ["parseTokenIndex"]
       11 GETTABLEKS                       R10 R8 K1 ["entry"]
       13 GETTABLEKS                       R10 R10 K2 ["Name"]
       15 CALL                             R9 1 1
       16 JUMPIF                           R9 ; [+8]
       17 GETUPVAL                         R9 0
       18 GETTABLEKS                       R9 R9 K0 ["parseTokenIndex"]
       20 GETTABLEKS                       R10 R8 K3 ["meshPart"]
       22 GETTABLEKS                       R10 R10 K2 ["Name"]
       24 CALL                             R9 1 1
       25 JUMPIFNOT                        R9 ; [+7]
       26 LOADN                            R10 1
       27 JUMPIFLT                         R9 R10 ; [+5]
       29 JUMPIFLT                         R1 R9 ; [+3]
       31 GETTABLE                         R10 R3 R9
       32 JUMPIFNOT                        R10 ; [+2]
       33 LOADNIL                          R10
       34 RETURN                           R10 1
       35 LOADB                            R10 1
       36 SETTABLE                         R10 R3 R9
       37 DUPTABLE                         R12 K5 [{"index", "meshPart"}]
       38 SETTABLEKS                       R9 R12 K4 ["index"]
       40 GETTABLEKS                       R13 R8 K3 ["meshPart"]
       42 SETTABLEKS                       R13 R12 K3 ["meshPart"]
       44 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       46 MOVE                             R11 R2
       47 GETIMPORT                        R10 K8 [table.insert]
       49 CALL                             R10 2 0
       50 FORGLOOP                         R4 2 ; [-43]
       52 LENGTH                           R4 R2
       53 JUMPIFEQ                         R4 R1 ; [+3]
       55 LOADNIL                          R4
       56 RETURN                           R4 1
       57 RETURN                           R2 1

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
        0 LENGTH                           R3 R0
        1 LENGTH                           R4 R1
        2 JUMPIFNOTEQ                      R3 R4 ; [+4]
        4 LENGTH                           R3 R0
        5 JUMPIFNOTEQKN                    R3 K0 [0] ; [+3]
        7 LOADNIL                          R3
        8 RETURN                           R3 1
        9 GETUPVAL                         R3 0
       10 MOVE                             R4 R1
       11 MOVE                             R5 R2
       12 CALL                             R3 2 1
       13 JUMPIF                           R3 ; [+2]
       14 LOADNIL                          R4
       15 RETURN                           R4 1
       16 NEWTABLE                         R4 0 0
       18 MOVE                             R5 R3
       19 LOADNIL                          R6
       20 LOADNIL                          R7
       21 FORGPREP                         R5
       22 GETTABLEKS                       R12 R9 K1 ["position"]
       24 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       26 MOVE                             R11 R4
       27 GETIMPORT                        R10 K4 [table.insert]
       29 CALL                             R10 2 0
       30 FORGLOOP                         R5 2 ; [-9]
       32 LOADNIL                          R5
       33 LENGTH                           R6 R3
       34 JUMPIFNOTEQKN                    R6 K5 [1] ; [+14]
       36 LOADK                            R7 K6 [0.001]
       37 GETTABLEN                        R8 R3 1
       38 GETTABLEKS                       R8 R8 K7 ["size"]
       40 GETTABLEKS                       R8 R8 K8 ["Magnitude"]
       42 FASTCALL2                        MATH_MAX R7 R8 ; [+3]
       44 GETIMPORT                        R6 K11 [math.max]
       46 CALL                             R6 2 1
       47 MOVE                             R5 R6
       48 JUMP                             ; [+9]
       49 GETUPVAL                         R6 1
       50 MOVE                             R7 R4
       51 CALL                             R6 1 1
       52 LOADN                            R7 0
       53 JUMPIFNOTLE                      R6 R7 ; [+3]
       55 LOADNIL                          R7
       56 RETURN                           R7 1
       57 DIVK                             R5 R6 K12 [2]
       58 NEWTABLE                         R6 0 0
       60 LOADN                            R9 1
       61 LENGTH                           R7 R3
       62 LOADN                            R8 1
       63 FORNPREP                         R7
       64 NEWTABLE                         R10 0 0
       66 SETTABLE                         R10 R6 R9
       67 FORNLOOP                         R7
       68 MOVE                             R7 R0
       69 LOADNIL                          R8
       70 LOADNIL                          R9
       71 FORGPREP                         R7
       72 LOADNIL                          R12
       73 LOADK                            R13 K13 [Infinity]
       74 MOVE                             R14 R3
       75 LOADNIL                          R15
       76 LOADNIL                          R16
       77 FORGPREP                         R14
       78 GETTABLEKS                       R20 R11 K14 ["meshPart"]
       80 GETTABLEKS                       R20 R20 K15 ["Position"]
       82 GETTABLEKS                       R21 R18 K1 ["position"]
       84 SUB                              R19 R20 R21
       85 GETTABLEKS                       R19 R19 K8 ["Magnitude"]
       87 JUMPIFNOTLT                      R19 R13 ; [+3]
       89 MOVE                             R13 R19
       90 MOVE                             R12 R17
       91 FORGLOOP                         R14 2 ; [-14]
       93 JUMPIFNOT                        R12 ; [+2]
       94 JUMPIFNOTLT                      R5 R13 ; [+3]
       96 LOADNIL                          R14
       97 RETURN                           R14 1
       98 GETTABLE                         R15 R6 R12
       99 FASTCALL2                        TABLE_INSERT R15 R11 ; [+4]
      101 MOVE                             R16 R11
      102 GETIMPORT                        R14 K4 [table.insert]
      104 CALL                             R14 2 0
      105 FORGLOOP                         R7 2 ; [-34]
      107 NEWTABLE                         R7 0 0
      109 MOVE                             R8 R3
      110 LOADNIL                          R9
      111 LOADNIL                          R10
      112 FORGPREP                         R8
      113 GETTABLE                         R13 R6 R11
      114 LENGTH                           R14 R13
      115 GETTABLEKS                       R16 R12 K16 ["indices"]
      117 LENGTH                           R15 R16
      118 JUMPIFEQ                         R14 R15 ; [+3]
      120 LOADNIL                          R14
      121 RETURN                           R14 1
      122 MOVE                             R14 R13
      123 LOADNIL                          R15
      124 LOADNIL                          R16
      125 FORGPREP                         R14
      126 DUPTABLE                         R21 K18 [{"index", "meshPart"}]
      127 GETTABLEKS                       R23 R12 K16 ["indices"]
      129 GETTABLE                         R22 R23 R17
      130 SETTABLEKS                       R22 R21 K17 ["index"]
      132 GETTABLEKS                       R22 R18 K14 ["meshPart"]
      134 SETTABLEKS                       R22 R21 K14 ["meshPart"]
      136 FASTCALL2                        TABLE_INSERT R7 R21 ; [+4]
      138 MOVE                             R20 R7
      139 GETIMPORT                        R19 K4 [table.insert]
      141 CALL                             R19 2 0
      142 FORGLOOP                         R14 2 ; [-17]
      144 FORGLOOP                         R8 2 ; [-32]
      146 RETURN                           R7 1

PROTO_22:
        0 GETTABLEKS                       R3 R1 K0 ["tokens"]
        2 LENGTH                           R2 R3
        3 LENGTH                           R3 R0
        4 JUMPIFNOTEQ                      R3 R2 ; [+6]
        6 GETTABLEKS                       R4 R1 K1 ["relativePositions"]
        8 LENGTH                           R3 R4
        9 JUMPIFEQ                         R3 R2 ; [+3]
       11 LOADNIL                          R3
       12 RETURN                           R3 1
       13 NEWTABLE                         R3 0 0
       15 MOVE                             R4 R0
       16 LOADNIL                          R5
       17 LOADNIL                          R6
       18 FORGPREP                         R4
       19 GETUPVAL                         R9 0
       20 GETTABLEKS                       R9 R9 K2 ["parseTokenIndex"]
       22 GETTABLEKS                       R10 R8 K3 ["entry"]
       24 GETTABLEKS                       R10 R10 K4 ["Name"]
       26 CALL                             R9 1 1
       27 JUMPIF                           R9 ; [+8]
       28 GETUPVAL                         R9 0
       29 GETTABLEKS                       R9 R9 K2 ["parseTokenIndex"]
       31 GETTABLEKS                       R10 R8 K5 ["meshPart"]
       33 GETTABLEKS                       R10 R10 K4 ["Name"]
       35 CALL                             R9 1 1
       36 JUMPIFNOT                        R9 ; [+5]
       37 LOADN                            R10 1
       38 JUMPIFLT                         R9 R10 ; [+3]
       40 JUMPIFNOTLT                      R2 R9 ; [+3]
       42 LOADNIL                          R10
       43 RETURN                           R10 1
       44 GETTABLE                         R10 R3 R9
       45 JUMPIFNOT                        R10 ; [+8]
       46 FASTCALL2                        TABLE_INSERT R10 R8 ; [+5]
       48 MOVE                             R12 R10
       49 MOVE                             R13 R8
       50 GETIMPORT                        R11 K8 [table.insert]
       52 CALL                             R11 2 0
       53 JUMP                             ; [+6]
       54 NEWTABLE                         R11 0 1
       56 MOVE                             R12 R8
       57 SETLIST                          R11 R12 1 [1]
       59 SETTABLE                         R11 R3 R9
       60 FORGLOOP                         R4 2 ; [-42]
       62 NEWTABLE                         R4 0 0
       64 NEWTABLE                         R5 0 0
       66 NEWTABLE                         R6 0 0
       68 LOADN                            R9 1
       69 MOVE                             R7 R2
       70 LOADN                            R8 1
       71 FORNPREP                         R7
       72 GETTABLE                         R10 R3 R9
       73 JUMPIFNOT                        R10 ; [+33]
       74 LENGTH                           R11 R10
       75 JUMPIFNOTEQKN                    R11 K9 [1] ; [+18]
       77 LOADB                            R11 1
       78 SETTABLE                         R11 R5 R9
       79 DUPTABLE                         R13 K11 [{"index", "meshPart"}]
       80 SETTABLEKS                       R9 R13 K10 ["index"]
       82 GETTABLEN                        R14 R10 1
       83 GETTABLEKS                       R14 R14 K5 ["meshPart"]
       85 SETTABLEKS                       R14 R13 K5 ["meshPart"]
       87 FASTCALL2                        TABLE_INSERT R4 R13 ; [+4]
       89 MOVE                             R12 R4
       90 GETIMPORT                        R11 K8 [table.insert]
       92 CALL                             R11 2 0
       93 JUMP                             ; [+13]
       94 MOVE                             R11 R10
       95 LOADNIL                          R12
       96 LOADNIL                          R13
       97 FORGPREP                         R11
       98 FASTCALL2                        TABLE_INSERT R6 R15 ; [+5]
      100 MOVE                             R17 R6
      101 MOVE                             R18 R15
      102 GETIMPORT                        R16 K8 [table.insert]
      104 CALL                             R16 2 0
      105 FORGLOOP                         R11 2 ; [-8]
      107 FORNLOOP                         R7
      108 LENGTH                           R7 R6
      109 JUMPIFNOTEQKN                    R7 K12 [0] ; [+3]
      111 LOADNIL                          R7
      112 RETURN                           R7 1
      113 NEWTABLE                         R7 0 0
      115 LOADN                            R10 1
      116 MOVE                             R8 R2
      117 LOADN                            R9 1
      118 FORNPREP                         R8
      119 GETTABLE                         R11 R5 R10
      120 JUMPIF                           R11 ; [+7]
      121 FASTCALL2                        TABLE_INSERT R7 R10 ; [+5]
      123 MOVE                             R12 R7
      124 MOVE                             R13 R10
      125 GETIMPORT                        R11 K8 [table.insert]
      127 CALL                             R11 2 0
      128 FORNLOOP                         R8
      129 GETUPVAL                         R8 1
      130 MOVE                             R9 R6
      131 MOVE                             R10 R7
      132 MOVE                             R11 R1
      133 CALL                             R8 3 1
      134 JUMPIF                           R8 ; [+2]
      135 LOADNIL                          R9
      136 RETURN                           R9 1
      137 MOVE                             R9 R8
      138 LOADNIL                          R10
      139 LOADNIL                          R11
      140 FORGPREP                         R9
      141 FASTCALL2                        TABLE_INSERT R4 R13 ; [+5]
      143 MOVE                             R15 R4
      144 MOVE                             R16 R13
      145 GETIMPORT                        R14 K8 [table.insert]
      147 CALL                             R14 2 0
      148 FORGLOOP                         R9 2 ; [-8]
      150 LENGTH                           R9 R4
      151 JUMPIFEQ                         R9 R2 ; [+3]
      153 LOADNIL                          R9
      154 RETURN                           R9 1
      155 RETURN                           R4 1

PROTO_23:
        0 GETTABLEKS                       R3 R1 K0 ["tokens"]
        2 LENGTH                           R2 R3
        3 LENGTH                           R3 R0
        4 JUMPIFNOTEQ                      R3 R2 ; [+6]
        6 GETTABLEKS                       R4 R1 K1 ["relativePositions"]
        8 LENGTH                           R3 R4
        9 JUMPIFEQ                         R3 R2 ; [+3]
       11 LOADNIL                          R3
       12 RETURN                           R3 1
       13 NEWTABLE                         R3 0 0
       15 LOADN                            R6 1
       16 MOVE                             R4 R2
       17 LOADN                            R5 1
       18 FORNPREP                         R4
       19 FASTCALL2                        TABLE_INSERT R3 R6 ; [+5]
       21 MOVE                             R8 R3
       22 MOVE                             R9 R6
       23 GETIMPORT                        R7 K4 [table.insert]
       25 CALL                             R7 2 0
       26 FORNLOOP                         R4
       27 GETUPVAL                         R4 0
       28 MOVE                             R5 R0
       29 MOVE                             R6 R3
       30 MOVE                             R7 R1
       31 CALL                             R4 3 1
       32 RETURN                           R4 1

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
       37 GETUPVAL                         R5 2
       38 MOVE                             R6 R4
       39 MOVE                             R7 R3
       40 CALL                             R5 2 1
       41 JUMPIF                           R5 ; [+9]
       42 GETUPVAL                         R5 3
       43 MOVE                             R6 R4
       44 MOVE                             R7 R1
       45 CALL                             R5 2 1
       46 JUMPIF                           R5 ; [+4]
       47 GETUPVAL                         R5 4
       48 MOVE                             R6 R4
       49 MOVE                             R7 R1
       50 CALL                             R5 2 1
       51 RETURN                           R5 1

PROTO_25:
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

PROTO_26:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["collectPartsInOrder"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 LENGTH                           R4 R3
        6 GETTABLEKS                       R6 R1 K1 ["tokens"]
        8 LENGTH                           R5 R6
        9 JUMPIFEQ                         R4 R5 ; [+3]
       11 LOADB                            R4 0
       12 RETURN                           R4 1
       13 MOVE                             R4 R3
       14 LOADNIL                          R5
       15 LOADNIL                          R6
       16 FORGPREP                         R4
       17 GETTABLEKS                       R9 R8 K2 ["Name"]
       19 GETTABLEKS                       R11 R1 K3 ["originalNames"]
       21 GETTABLE                         R10 R11 R7
       22 JUMPIFEQ                         R9 R10 ; [+3]
       24 LOADB                            R9 0
       25 RETURN                           R9 1
       26 JUMPIFNOT                        R2 ; [+8]
       27 GETIMPORT                        R11 K5 [game]
       29 NAMECALL                         R9 R8 K6 ["IsDescendantOf"]
       31 CALL                             R9 2 1
       32 JUMPIF                           R9 ; [+2]
       33 LOADB                            R9 0
       34 RETURN                           R9 1
       35 GETTABLEKS                       R10 R1 K7 ["primaryOnly"]
       37 NOT                              R9 R10
       38 JUMPIF                           R9 ; [+4]
       39 JUMPIFEQKN                       R7 K8 [1] ; [+2]
       41 LOADB                            R9 0 +1
       42 LOADB                            R9 1
       43 JUMPIFNOT                        R9 ; [+13]
       44 LOADK                            R12 K9 ["MeshPart"]
       45 NAMECALL                         R10 R8 K10 ["IsA"]
       47 CALL                             R10 2 1
       48 JUMPIFNOT                        R10 ; [+8]
       49 GETUPVAL                         R10 0
       50 GETTABLEKS                       R10 R10 K11 ["isReapplyEligible"]
       52 MOVE                             R11 R8
       53 CALL                             R10 1 1
       54 JUMPIF                           R10 ; [+2]
       55 LOADB                            R10 0
       56 RETURN                           R10 1
       57 FORGLOOP                         R4 2 ; [-41]
       59 LOADB                            R4 1
       60 RETURN                           R4 1

PROTO_27:
        0 GETTABLEKS                       R4 R1 K0 ["primaryOnly"]
        2 JUMPIFNOT                        R4 ; [+2]
        3 LOADN                            R3 1
        4 JUMP                             ; [+3]
        5 GETTABLEKS                       R4 R1 K1 ["tokens"]
        7 LENGTH                           R3 R4
        8 LENGTH                           R4 R2
        9 JUMPIFNOTEQ                      R4 R3 ; [+8]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K2 ["canApplyPlan"]
       14 MOVE                             R5 R0
       15 MOVE                             R6 R1
       16 CALL                             R4 2 1
       17 JUMPIF                           R4 ; [+2]
       18 LOADB                            R4 0
       19 RETURN                           R4 1
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K3 ["collectPartsInOrder"]
       23 MOVE                             R5 R0
       24 CALL                             R4 1 1
       25 MOVE                             R5 R2
       26 LOADNIL                          R6
       27 LOADNIL                          R7
       28 FORGPREP                         R5
       29 GETTABLEKS                       R11 R9 K4 ["index"]
       31 GETTABLE                         R10 R4 R11
       32 JUMPIF                           R10 ; [+2]
       33 LOADB                            R10 0
       34 RETURN                           R10 1
       35 FORGLOOP                         R5 2 ; [-7]
       37 GETTABLEKS                       R5 R1 K5 ["baked"]
       39 LOADK                            R9 K6 ["PVInstance"]
       40 NAMECALL                         R7 R0 K7 ["IsA"]
       42 CALL                             R7 2 1
       43 JUMPIFNOT                        R7 ; [+6]
       44 NAMECALL                         R6 R0 K8 ["GetPivot"]
       46 CALL                             R6 1 1
       47 GETTABLEKS                       R6 R6 K9 ["Rotation"]
       49 JUMP                             ; [+2]
       50 GETIMPORT                        R6 K12 [CFrame.identity]
       52 MOVE                             R7 R2
       53 LOADNIL                          R8
       54 LOADNIL                          R9
       55 FORGPREP                         R7
       56 GETTABLEKS                       R13 R11 K4 ["index"]
       58 GETTABLE                         R12 R4 R13
       59 LOADK                            R15 K13 ["MeshPart"]
       60 NAMECALL                         R13 R12 K7 ["IsA"]
       62 CALL                             R13 2 1
       63 JUMPIFNOT                        R13 ; [+56]
       64 JUMPIFNOT                        R5 ; [+48]
       65 GETTABLEKS                       R14 R11 K4 ["index"]
       67 GETTABLE                         R13 R5 R14
       68 JUMPIFNOT                        R13 ; [+44]
       69 GETTABLEKS                       R14 R11 K14 ["meshPart"]
       71 GETTABLEKS                       R14 R14 K15 ["Position"]
       73 GETTABLEKS                       R16 R1 K16 ["relativePositions"]
       75 GETTABLEKS                       R17 R11 K4 ["index"]
       77 GETTABLE                         R15 R16 R17
       78 SUB                              R13 R14 R15
       79 GETTABLEKS                       R14 R11 K14 ["meshPart"]
       81 GETIMPORT                        R17 K18 [CFrame.new]
       83 GETTABLEKS                       R18 R12 K15 ["Position"]
       85 CALL                             R17 1 1
       86 MUL                              R16 R17 R6
       87 GETIMPORT                        R17 K18 [CFrame.new]
       89 MOVE                             R18 R13
       90 CALL                             R17 1 1
       91 MUL                              R15 R16 R17
       92 SETTABLEKS                       R15 R14 K10 ["CFrame"]
       94 GETTABLEKS                       R14 R1 K19 ["reinsertions"]
       96 JUMPIF                           R14 ; [+2]
       97 NEWTABLE                         R14 0 0
       99 GETTABLEKS                       R15 R11 K4 ["index"]
      101 GETUPVAL                         R16 1
      102 GETTABLEKS                       R16 R16 K20 ["reinsert"]
      104 MOVE                             R17 R12
      105 GETTABLEKS                       R18 R11 K14 ["meshPart"]
      107 MOVE                             R19 R0
      108 CALL                             R16 3 1
      109 SETTABLE                         R16 R14 R15
      110 SETTABLEKS                       R14 R1 K19 ["reinsertions"]
      112 JUMP                             ; [+7]
      113 GETUPVAL                         R13 0
      114 GETTABLEKS                       R13 R13 K21 ["applyMeshPreservingTarget"]
      116 MOVE                             R14 R12
      117 GETTABLEKS                       R15 R11 K14 ["meshPart"]
      119 CALL                             R13 2 0
      120 FORGLOOP                         R7 2 ; [-65]
      122 GETTABLEKS                       R7 R1 K19 ["reinsertions"]
      124 JUMPIFNOT                        R7 ; [+2]
      125 SETTABLEKS                       R4 R1 K22 ["appliedTargets"]
      127 LOADB                            R7 1
      128 RETURN                           R7 1

PROTO_28:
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

PROTO_29:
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

PROTO_30:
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

PROTO_31:
        0 GETTABLEKS                       R2 R1 K0 ["snapshot"]
        2 GETTABLEKS                       R3 R1 K1 ["reinsertions"]
        4 GETTABLEKS                       R4 R1 K2 ["appliedTargets"]
        6 JUMPIFNOT                        R3 ; [+22]
        7 JUMPIFNOT                        R4 ; [+21]
        8 JUMPIF                           R2 ; [+2]
        9 LOADB                            R5 0
       10 RETURN                           R5 1
       11 MOVE                             R5 R3
       12 LOADNIL                          R6
       13 LOADNIL                          R7
       14 FORGPREP                         R5
       15 GETUPVAL                         R10 0
       16 GETTABLEKS                       R10 R10 K3 ["undo"]
       18 MOVE                             R11 R9
       19 CALL                             R10 1 0
       20 FORGLOOP                         R5 2 ; [-6]
       22 LOADNIL                          R5
       23 SETTABLEKS                       R5 R1 K1 ["reinsertions"]
       25 LOADNIL                          R5
       26 SETTABLEKS                       R5 R1 K2 ["appliedTargets"]
       28 JUMP                             ; [+10]
       29 JUMPIFNOT                        R2 ; [+7]
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K4 ["canApplyPlan"]
       33 MOVE                             R6 R0
       34 MOVE                             R7 R1
       35 CALL                             R5 2 1
       36 JUMPIF                           R5 ; [+2]
       37 LOADB                            R5 0
       38 RETURN                           R5 1
       39 MOVE                             R5 R4
       40 JUMPIF                           R5 ; [+5]
       41 GETUPVAL                         R5 1
       42 GETTABLEKS                       R5 R5 K5 ["collectPartsInOrder"]
       44 MOVE                             R6 R0
       45 CALL                             R5 1 1
       46 MOVE                             R6 R5
       47 LOADNIL                          R7
       48 LOADNIL                          R8
       49 FORGPREP                         R6
       50 GETTABLEKS                       R11 R1 K6 ["primaryOnly"]
       52 JUMPIFNOT                        R11 ; [+3]
       53 LOADN                            R11 1
       54 JUMPIFLT                         R11 R9 ; [+38]
       56 LOADK                            R13 K7 ["MeshPart"]
       57 NAMECALL                         R11 R10 K8 ["IsA"]
       59 CALL                             R11 2 1
       60 JUMPIFNOT                        R11 ; [+30]
       61 JUMPIFNOT                        R3 ; [+2]
       62 GETTABLE                         R11 R3 R9
       63 JUMPIF                           R11 ; [+27]
       64 GETTABLEKS                       R14 R1 K9 ["tokens"]
       66 GETTABLE                         R13 R14 R9
       67 NAMECALL                         R11 R2 K10 ["FindFirstChild"]
       69 CALL                             R11 2 1
       70 JUMPIFNOT                        R11 ; [+5]
       71 LOADK                            R14 K7 ["MeshPart"]
       72 NAMECALL                         R12 R11 K8 ["IsA"]
       74 CALL                             R12 2 1
       75 JUMPIF                           R12 ; [+2]
       76 LOADB                            R12 0
       77 RETURN                           R12 1
       78 NAMECALL                         R12 R11 K11 ["Clone"]
       80 CALL                             R12 1 1
       81 GETUPVAL                         R13 1
       82 GETTABLEKS                       R13 R13 K12 ["applyMeshPreservingTarget"]
       84 MOVE                             R14 R10
       85 MOVE                             R15 R12
       86 DUPTABLE                         R16 K15 [{["appearanceIsAuthoritative"] = True}]
       87 CALL                             R13 3 0
       88 NAMECALL                         R13 R12 K16 ["Destroy"]
       90 CALL                             R13 1 0
       91 FORGLOOP                         R6 2 ; [-42]
       93 LOADB                            R6 1
       94 RETURN                           R6 1

PROTO_32:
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

PROTO_33:
        0 DUPCLOSURE                       R1 K0 [PROTO_32]
        1 CAPTURE                          VAL R1
        2 MOVE                             R2 R1
        3 MOVE                             R3 R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_34:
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

PROTO_35:
        0 GETIMPORT                        R1 K2 [string.format]
        2 LOADK                            R2 K3 ["%.3f,%.3f,%.3f"]
        3 GETTABLEKS                       R3 R0 K4 ["X"]
        5 GETTABLEKS                       R4 R0 K5 ["Y"]
        7 GETTABLEKS                       R5 R0 K6 ["Z"]
        9 CALL                             R1 4 -1
       10 RETURN                           R1 -1

PROTO_36:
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

PROTO_37:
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

PROTO_38:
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

PROTO_39:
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

PROTO_40:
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
       10 NEWTABLE                         R1 32 0
       12 LOADK                            R2 K6 ["G3D"]
       13 SETTABLEKS                       R2 R1 K7 ["TOKEN_PREFIX"]
       15 DUPCLOSURE                       R2 K8 [PROTO_0]
       16 SETTABLEKS                       R2 R1 K9 ["sanitizeName"]
       18 DUPCLOSURE                       R2 K10 [PROTO_1]
       19 CAPTURE                          VAL R1
       20 SETTABLEKS                       R2 R1 K11 ["makeToken"]
       22 DUPCLOSURE                       R2 K12 [PROTO_2]
       23 SETTABLEKS                       R2 R1 K13 ["parseTokenIndex"]
       25 DUPCLOSURE                       R2 K14 [PROTO_3]
       26 SETTABLEKS                       R2 R1 K15 ["collectMeshPartsInOrder"]
       28 DUPCLOSURE                       R2 K16 [PROTO_4]
       29 SETTABLEKS                       R2 R1 K17 ["collectPartsInOrder"]
       31 DUPCLOSURE                       R2 K18 [PROTO_5]
       32 SETTABLEKS                       R2 R1 K19 ["findSingleMeshPart"]
       34 DUPCLOSURE                       R3 K20 [PROTO_6]
       35 DUPCLOSURE                       R4 K21 [PROTO_8]
       36 CAPTURE                          VAL R1
       37 SETTABLEKS                       R4 R1 K22 ["findPrimaryMeshPart"]
       39 DUPCLOSURE                       R4 K23 [PROTO_9]
       40 DUPCLOSURE                       R5 K24 [PROTO_10]
       41 DUPCLOSURE                       R6 K25 [PROTO_11]
       42 SETTABLEKS                       R6 R1 K26 ["isUnrotated"]
       44 DUPCLOSURE                       R6 K27 [PROTO_12]
       45 CAPTURE                          VAL R1
       46 SETTABLEKS                       R6 R1 K28 ["getDerotation"]
       48 DUPCLOSURE                       R6 K29 [PROTO_13]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R4
       51 SETTABLEKS                       R6 R1 K30 ["createPlan"]
       53 DUPCLOSURE                       R6 K31 [PROTO_14]
       54 SETTABLEKS                       R6 R1 K32 ["destroyPlan"]
       56 DUPCLOSURE                       R6 K33 [PROTO_15]
       57 SETTABLEKS                       R6 R1 K34 ["isReapplyEligible"]
       59 DUPCLOSURE                       R6 K35 [PROTO_17]
       60 CAPTURE                          VAL R2
       61 DUPCLOSURE                       R7 K36 [PROTO_18]
       62 CAPTURE                          VAL R1
       63 DUPCLOSURE                       R8 K37 [PROTO_19]
       64 DUPCLOSURE                       R9 K38 [PROTO_20]
       65 DUPCLOSURE                       R10 K39 [PROTO_21]
       66 CAPTURE                          VAL R9
       67 CAPTURE                          VAL R8
       68 DUPCLOSURE                       R11 K40 [PROTO_22]
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R10
       71 DUPCLOSURE                       R12 K41 [PROTO_23]
       72 CAPTURE                          VAL R10
       73 DUPCLOSURE                       R13 K42 [PROTO_24]
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R7
       77 CAPTURE                          VAL R11
       78 CAPTURE                          VAL R12
       79 SETTABLEKS                       R13 R1 K43 ["resolveIncomingParts"]
       81 DUPCLOSURE                       R13 K44 [PROTO_25]
       82 SETTABLEKS                       R13 R1 K45 ["applyMeshPreservingTarget"]
       84 DUPCLOSURE                       R13 K46 [PROTO_26]
       85 CAPTURE                          VAL R1
       86 SETTABLEKS                       R13 R1 K47 ["canApplyPlan"]
       88 DUPCLOSURE                       R13 K48 [PROTO_27]
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R0
       91 SETTABLEKS                       R13 R1 K49 ["applyPlan"]
       93 GETIMPORT                        R13 K52 [CFrame.Angles]
       95 LOADN                            R14 0
       96 LOADK                            R15 K53 [3.141592653589793]
       97 LOADN                            R16 0
       98 CALL                             R13 3 1
       99 DUPCLOSURE                       R14 K54 [PROTO_28]
      100 CAPTURE                          VAL R1
      101 SETTABLEKS                       R14 R1 K55 ["canFlipImportedPart"]
      103 DUPCLOSURE                       R14 K56 [PROTO_29]
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R13
      106 SETTABLEKS                       R14 R1 K57 ["flipImportedPart"]
      108 DUPCLOSURE                       R14 K58 [PROTO_30]
      109 CAPTURE                          VAL R1
      110 CAPTURE                          VAL R13
      111 SETTABLEKS                       R14 R1 K59 ["unflipImportedPart"]
      113 DUPCLOSURE                       R14 K60 [PROTO_31]
      114 CAPTURE                          VAL R0
      115 CAPTURE                          VAL R1
      116 SETTABLEKS                       R14 R1 K61 ["revertPlan"]
      118 DUPCLOSURE                       R14 K62 [PROTO_33]
      119 SETTABLEKS                       R14 R1 K63 ["stripTokenNames"]
      121 DUPCLOSURE                       R14 K64 [PROTO_34]
      122 DUPCLOSURE                       R15 K65 [PROTO_35]
      123 DUPCLOSURE                       R16 K66 [PROTO_36]
      124 CAPTURE                          VAL R1
      125 DUPCLOSURE                       R17 K67 [PROTO_37]
      126 CAPTURE                          VAL R16
      127 CAPTURE                          VAL R1
      128 SETTABLEKS                       R17 R1 K68 ["describeTree"]
      130 DUPCLOSURE                       R17 K69 [PROTO_38]
      131 SETTABLEKS                       R17 R1 K70 ["describePlan"]
      133 DUPCLOSURE                       R17 K71 [PROTO_39]
      134 SETTABLEKS                       R17 R1 K72 ["describeMatch"]
      136 DUPCLOSURE                       R17 K73 [PROTO_40]
      137 CAPTURE                          VAL R1
      138 SETTABLEKS                       R17 R1 K74 ["describeMatchFailure"]
      140 RETURN                           R1 1
