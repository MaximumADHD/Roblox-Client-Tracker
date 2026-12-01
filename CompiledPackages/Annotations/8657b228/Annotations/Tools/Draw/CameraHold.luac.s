PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 LOADNIL                          R2
        8 FORGPREP                         R0
        9 NAMECALL                         R5 R4 K0 ["Disconnect"]
       11 CALL                             R5 1 0
       12 FORGLOOP                         R0 2 ; [-4]
       14 GETUPVAL                         R0 2
       15 GETUPVAL                         R1 3
       16 SETTABLEKS                       R1 R0 K1 ["CameraType"]
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 JUMPIFNOT                        R0 ; [+41]
        3 LOADB                            R0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["CurrentCamera"]
        7 GETUPVAL                         R2 2
        8 JUMPIFNOTEQ                      R1 R2 ; [+35]
       10 LOADB                            R0 0
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K1 ["ViewportSize"]
       14 GETUPVAL                         R2 3
       15 GETTABLEKS                       R2 R2 K2 ["viewportSize"]
       17 JUMPIFNOTEQ                      R1 R2 ; [+26]
       19 LOADB                            R0 0
       20 GETUPVAL                         R1 2
       21 GETTABLEKS                       R1 R1 K3 ["FieldOfViewMode"]
       23 GETUPVAL                         R2 4
       24 GETTABLEKS                       R2 R2 K4 ["fieldOfViewMode"]
       26 JUMPIFNOTEQ                      R1 R2 ; [+17]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K5 ["FieldOfView"]
       31 GETUPVAL                         R4 4
       32 GETTABLEKS                       R4 R4 K6 ["fieldOfView"]
       34 SUB                              R2 R3 R4
       35 FASTCALL1                        MATH_ABS R2 ; [+2]
       36 GETIMPORT                        R1 K9 [math.abs]
       38 CALL                             R1 1 1
       39 LOADK                            R2 K10 [0.001]
       40 JUMPIFLT                         R1 R2 ; [+2]
       42 LOADB                            R0 0 +1
       43 LOADB                            R0 1
       44 JUMPIF                           R0 ; [+22]
       45 GETUPVAL                         R1 0
       46 JUMPIF                           R1 ; [+20]
       47 GETUPVAL                         R1 0
       48 JUMPIFNOT                        R1 ; [+1]
       49 JUMP                             ; [+15]
       50 LOADB                            R1 1
       51 SETUPVAL                         R1 0
       52 GETUPVAL                         R1 5
       53 LOADNIL                          R2
       54 LOADNIL                          R3
       55 FORGPREP                         R1
       56 NAMECALL                         R6 R5 K11 ["Disconnect"]
       58 CALL                             R6 1 0
       59 FORGLOOP                         R1 2 ; [-4]
       61 GETUPVAL                         R1 2
       62 GETUPVAL                         R2 6
       63 SETTABLEKS                       R2 R1 K12 ["CameraType"]
       65 GETUPVAL                         R1 7
       66 CALL                             R1 0 0
       67 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 LOADB                            R0 1
        6 SETUPVAL                         R0 1
        7 GETUPVAL                         R0 2
        8 GETIMPORT                        R1 K3 [Enum.CameraType.Scriptable]
       10 SETTABLEKS                       R1 R0 K1 ["CameraType"]
       12 GETUPVAL                         R0 2
       13 GETUPVAL                         R1 3
       14 GETTABLEKS                       R1 R1 K4 ["transform"]
       16 SETTABLEKS                       R1 R0 K5 ["CFrame"]
       18 GETUPVAL                         R0 2
       19 GETUPVAL                         R1 4
       20 SETTABLEKS                       R1 R0 K6 ["Focus"]
       22 LOADB                            R0 0
       23 SETUPVAL                         R0 1
       24 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETTABLEKS                       R3 R2 K0 ["camera"]
        5 FASTCALL2K                       ASSERT R3 K1 ; [+5]
        7 MOVE                             R5 R3
        8 LOADK                            R6 K1 ["A camera hold requires a captured camera projection"]
        9 GETIMPORT                        R4 K3 [assert]
       11 CALL                             R4 2 0
       12 GETTABLEKS                       R4 R0 K4 ["CameraType"]
       14 GETTABLEKS                       R5 R0 K5 ["Focus"]
       16 NEWTABLE                         R6 0 0
       18 LOADB                            R7 0
       19 LOADB                            R8 0
       20 NEWCLOSURE                       R9 P0
       21 CAPTURE                          REF R7
       22 CAPTURE                          VAL R6
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R4
       25 NEWCLOSURE                       R10 P1
       26 CAPTURE                          REF R7
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R6
       32 CAPTURE                          VAL R4
       33 CAPTURE                          VAL R1
       34 NEWCLOSURE                       R11 P2
       35 CAPTURE                          REF R7
       36 CAPTURE                          REF R8
       37 CAPTURE                          VAL R0
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R5
       40 JUMPIF                           R7 ; [+14]
       41 JUMPIFNOT                        R8 ; [+1]
       42 JUMP                             ; [+12]
       43 LOADB                            R8 1
       44 GETIMPORT                        R12 K8 [Enum.CameraType.Scriptable]
       46 SETTABLEKS                       R12 R0 K4 ["CameraType"]
       48 GETTABLEKS                       R12 R3 K9 ["transform"]
       50 SETTABLEKS                       R12 R0 K10 ["CFrame"]
       52 SETTABLEKS                       R5 R0 K5 ["Focus"]
       54 LOADB                            R8 0
       55 NEWTABLE                         R12 0 3
       57 LOADK                            R15 K10 ["CFrame"]
       58 LOADK                            R16 K5 ["Focus"]
       59 LOADK                            R17 K4 ["CameraType"]
       60 SETLIST                          R12 R15 3 [1]
       62 LOADNIL                          R13
       63 LOADNIL                          R14
       64 FORGPREP                         R12
       65 MOVE                             R18 R6
       66 MOVE                             R21 R16
       67 NAMECALL                         R19 R0 K11 ["GetPropertyChangedSignal"]
       69 CALL                             R19 2 1
       70 MOVE                             R21 R11
       71 NAMECALL                         R19 R19 K12 ["Connect"]
       73 CALL                             R19 2 -1
       74 FASTCALL                         TABLE_INSERT ; [+2]
       75 GETIMPORT                        R17 K15 [table.insert]
       77 CALL                             R17 -1 0
       78 FORGLOOP                         R12 2 ; [-14]
       80 NEWTABLE                         R12 0 3
       82 LOADK                            R15 K16 ["FieldOfView"]
       83 LOADK                            R16 K17 ["FieldOfViewMode"]
       84 LOADK                            R17 K18 ["ViewportSize"]
       85 SETLIST                          R12 R15 3 [1]
       87 LOADNIL                          R13
       88 LOADNIL                          R14
       89 FORGPREP                         R12
       90 MOVE                             R18 R6
       91 MOVE                             R21 R16
       92 NAMECALL                         R19 R0 K11 ["GetPropertyChangedSignal"]
       94 CALL                             R19 2 1
       95 MOVE                             R21 R10
       96 NAMECALL                         R19 R19 K12 ["Connect"]
       98 CALL                             R19 2 -1
       99 FASTCALL                         TABLE_INSERT ; [+2]
      100 GETIMPORT                        R17 K15 [table.insert]
      102 CALL                             R17 -1 0
      103 FORGLOOP                         R12 2 ; [-14]
      105 MOVE                             R13 R6
      106 GETUPVAL                         R14 1
      107 LOADK                            R16 K19 ["CurrentCamera"]
      108 NAMECALL                         R14 R14 K11 ["GetPropertyChangedSignal"]
      110 CALL                             R14 2 1
      111 MOVE                             R16 R10
      112 NAMECALL                         R14 R14 K12 ["Connect"]
      114 CALL                             R14 2 -1
      115 FASTCALL                         TABLE_INSERT ; [+2]
      116 GETIMPORT                        R12 K15 [table.insert]
      118 CALL                             R12 -1 0
      119 DUPTABLE                         R12 K23 [{"view", "release", "validate"}]
      120 SETTABLEKS                       R2 R12 K20 ["view"]
      122 SETTABLEKS                       R9 R12 K21 ["release"]
      124 SETTABLEKS                       R10 R12 K22 ["validate"]
      126 CLOSEUPVALS                      R7
      127 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Viewport"]
       17 GETTABLEKS                       R3 R3 K11 ["Types"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Viewport"]
       24 GETTABLEKS                       R4 R4 K12 ["captureView"]
       26 CALL                             R3 1 1
       27 DUPCLOSURE                       R4 K13 [PROTO_3]
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R0
       30 DUPTABLE                         R5 K15 [{"acquire"}]
       31 SETTABLEKS                       R4 R5 K14 ["acquire"]
       33 RETURN                           R5 1
