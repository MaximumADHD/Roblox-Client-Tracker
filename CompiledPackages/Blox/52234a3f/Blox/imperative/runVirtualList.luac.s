PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["dispose"]
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K0 ["dispose"]
        5 CALL                             R1 0 0
        6 GETTABLEKS                       R1 R0 K1 ["instances"]
        8 JUMPIFNOT                        R1 ; [+10]
        9 GETTABLEKS                       R1 R0 K1 ["instances"]
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 FORGPREP                         R1
       14 NAMECALL                         R6 R5 K2 ["Destroy"]
       16 CALL                             R6 1 0
       17 FORGLOOP                         R1 2 ; [-4]
       19 GETTABLEKS                       R1 R0 K3 ["wrapper"]
       21 NAMECALL                         R1 R1 K2 ["Destroy"]
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["entries"]
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 GETUPVAL                         R5 1
        7 MOVE                             R6 R4
        8 CALL                             R5 1 0
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K0 ["entries"]
       12 LOADNIL                          R6
       13 SETTABLE                         R6 R5 R3
       14 FORGLOOP                         R0 2 ; [-9]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K1 ["pool"]
       19 LOADNIL                          R1
       20 LOADNIL                          R2
       21 FORGPREP                         R0
       22 GETUPVAL                         R5 1
       23 MOVE                             R6 R4
       24 CALL                             R5 1 0
       25 FORGLOOP                         R0 2 ; [-4]
       27 GETIMPORT                        R0 K4 [table.clear]
       29 GETUPVAL                         R1 0
       30 GETTABLEKS                       R1 R1 K1 ["pool"]
       32 CALL                             R0 1 0
       33 GETUPVAL                         R0 0
       34 GETTABLEKS                       R0 R0 K5 ["cache"]
       36 LOADNIL                          R1
       37 LOADNIL                          R2
       38 FORGPREP                         R0
       39 GETUPVAL                         R5 1
       40 MOVE                             R6 R4
       41 CALL                             R5 1 0
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K5 ["cache"]
       45 LOADNIL                          R6
       46 SETTABLE                         R6 R5 R3
       47 FORGLOOP                         R0 2 ; [-9]
       49 GETUPVAL                         R0 0
       50 GETTABLEKS                       R0 R0 K6 ["noneDispose"]
       52 JUMPIFNOT                        R0 ; [+8]
       53 GETUPVAL                         R0 0
       54 GETTABLEKS                       R0 R0 K6 ["noneDispose"]
       56 CALL                             R0 0 0
       57 GETUPVAL                         R0 0
       58 LOADNIL                          R1
       59 SETTABLEKS                       R1 R0 K6 ["noneDispose"]
       61 GETUPVAL                         R0 0
       62 GETTABLEKS                       R0 R0 K7 ["noneInstances"]
       64 JUMPIFNOT                        R0 ; [+15]
       65 GETUPVAL                         R0 0
       66 GETTABLEKS                       R0 R0 K7 ["noneInstances"]
       68 LOADNIL                          R1
       69 LOADNIL                          R2
       70 FORGPREP                         R0
       71 NAMECALL                         R5 R4 K8 ["Destroy"]
       73 CALL                             R5 1 0
       74 FORGLOOP                         R0 2 ; [-4]
       76 GETUPVAL                         R0 0
       77 LOADNIL                          R1
       78 SETTABLEKS                       R1 R0 K7 ["noneInstances"]
       80 GETUPVAL                         R0 0
       81 GETTABLEKS                       R0 R0 K9 ["contentDispose"]
       83 JUMPIFNOT                        R0 ; [+8]
       84 GETUPVAL                         R0 0
       85 GETTABLEKS                       R0 R0 K9 ["contentDispose"]
       87 CALL                             R0 0 0
       88 GETUPVAL                         R0 0
       89 LOADNIL                          R1
       90 SETTABLEKS                       R1 R0 K9 ["contentDispose"]
       92 GETUPVAL                         R0 0
       93 GETTABLEKS                       R0 R0 K10 ["contentInstances"]
       95 JUMPIFNOT                        R0 ; [+15]
       96 GETUPVAL                         R0 0
       97 GETTABLEKS                       R0 R0 K10 ["contentInstances"]
       99 LOADNIL                          R1
      100 LOADNIL                          R2
      101 FORGPREP                         R0
      102 NAMECALL                         R5 R4 K8 ["Destroy"]
      104 CALL                             R5 1 0
      105 FORGLOOP                         R0 2 ; [-4]
      107 GETUPVAL                         R0 0
      108 LOADNIL                          R1
      109 SETTABLEKS                       R1 R0 K10 ["contentInstances"]
      111 GETUPVAL                         R0 0
      112 GETTABLEKS                       R0 R0 K11 ["ownsScrollFrame"]
      114 JUMPIFNOT                        R0 ; [+14]
      115 GETUPVAL                         R0 0
      116 GETTABLEKS                       R0 R0 K12 ["scrollFrame"]
      118 JUMPIFNOT                        R0 ; [+10]
      119 GETUPVAL                         R0 0
      120 GETTABLEKS                       R0 R0 K12 ["scrollFrame"]
      122 NAMECALL                         R0 R0 K8 ["Destroy"]
      124 CALL                             R0 1 0
      125 GETUPVAL                         R0 0
      126 LOADNIL                          R1
      127 SETTABLEKS                       R1 R0 K12 ["scrollFrame"]
      129 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 JUMPIFNOT                        R2 ; [+6]
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["CanvasPosition"]
        6 GETTABLEKS                       R1 R1 K1 ["X"]
        8 JUMP                             ; [+5]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K0 ["CanvasPosition"]
       12 GETTABLEKS                       R1 R1 K2 ["Y"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 JUMPIFNOT                        R2 ; [+6]
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["AbsoluteSize"]
        6 GETTABLEKS                       R1 R1 K1 ["X"]
        8 JUMP                             ; [+5]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K0 ["AbsoluteSize"]
       12 GETTABLEKS                       R1 R1 K2 ["Y"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+3]
        2 GETUPVAL                         R2 1
        3 GETTABLE                         R1 R2 R0
        4 JUMP                             ; [+5]
        5 SUBK                             R2 R0 K0 [1]
        6 GETUPVAL                         R4 2
        7 GETUPVAL                         R5 3
        8 ADD                              R3 R4 R5
        9 MUL                              R1 R2 R3
       10 GETUPVAL                         R3 4
       11 JUMPIFNOT                        R3 ; [+6]
       12 GETIMPORT                        R2 K3 [UDim2.fromOffset]
       14 MOVE                             R3 R1
       15 LOADN                            R4 0
       16 CALL                             R2 2 1
       17 RETURN                           R2 1
       18 GETIMPORT                        R2 K3 [UDim2.fromOffset]
       20 LOADN                            R3 0
       21 MOVE                             R4 R1
       22 CALL                             R2 2 1
       23 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+7]
        2 GETUPVAL                         R2 1
        3 GETTABLE                         R1 R2 R0
        4 JUMPIF                           R1 ; [+5]
        5 GETUPVAL                         R1 2
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMP                             ; [+1]
        9 GETUPVAL                         R1 3
       10 GETUPVAL                         R3 4
       11 JUMPIFNOT                        R3 ; [+8]
       12 GETIMPORT                        R2 K2 [UDim2.new]
       14 LOADN                            R3 0
       15 MOVE                             R4 R1
       16 LOADN                            R5 1
       17 LOADN                            R6 0
       18 CALL                             R2 4 1
       19 RETURN                           R2 1
       20 GETIMPORT                        R2 K2 [UDim2.new]
       22 LOADN                            R3 1
       23 LOADN                            R4 0
       24 LOADN                            R5 0
       25 MOVE                             R6 R1
       26 CALL                             R2 4 1
       27 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 JUMPIFEQ                         R1 R2 ; [+5]
        6 GETUPVAL                         R3 3
        7 GETTABLE                         R2 R3 R1
        8 SETUPVAL                         R2 2
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R2 2
       11 MOVE                             R3 R0
       12 CALL                             R2 1 -1
       13 RETURN                           R2 -1

PROTO_8:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+3]
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 JUMPIFEQ                         R0 R1 ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 LOADNIL                          R2
        8 FORGPREP                         R0
        9 MOVE                             R5 R4
       10 CALL                             R5 0 0
       11 FORGLOOP                         R0 2 ; [-3]
       13 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["cache"]
        3 GETTABLE                         R3 R4 R0
        4 GETTABLEKS                       R3 R3 K1 ["accessTime"]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K0 ["cache"]
        9 GETTABLE                         R4 R5 R1
       10 GETTABLEKS                       R4 R4 K1 ["accessTime"]
       12 JUMPIFLT                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 RETURN                           R2 1

PROTO_11:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["entries"]
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R6 R5 K1 ["wrapper"]
        9 JUMPIFNOT                        R6 ; [+53]
       10 GETTABLEKS                       R7 R6 K2 ["Parent"]
       12 JUMPIFNOT                        R7 ; [+50]
       13 LOADNIL                          R7
       14 NAMECALL                         R8 R6 K3 ["GetChildren"]
       16 CALL                             R8 1 3
       17 FORGPREP                         R8
       18 LOADK                            R15 K4 ["GuiObject"]
       19 NAMECALL                         R13 R12 K5 ["IsA"]
       21 CALL                             R13 2 1
       22 JUMPIFNOT                        R13 ; [+2]
       23 MOVE                             R7 R12
       24 JUMP                             ; [+2]
       25 FORGLOOP                         R8 2 ; [-8]
       27 JUMPIFNOT                        R7 ; [+35]
       28 GETUPVAL                         R9 1
       29 JUMPIFNOT                        R9 ; [+5]
       30 GETTABLEKS                       R8 R7 K6 ["AbsoluteSize"]
       32 GETTABLEKS                       R8 R8 K7 ["X"]
       34 JUMP                             ; [+4]
       35 GETTABLEKS                       R8 R7 K6 ["AbsoluteSize"]
       37 GETTABLEKS                       R8 R8 K8 ["Y"]
       39 JUMPIFEQKN                       R8 K9 [0] ; [+23]
       41 GETUPVAL                         R10 2
       42 GETTABLE                         R9 R10 R4
       43 JUMPIF                           R9 ; [+3]
       44 GETUPVAL                         R9 3
       45 MOVE                             R10 R4
       46 CALL                             R9 1 1
       47 SUB                              R11 R8 R9
       48 FASTCALL1                        MATH_ABS R11 ; [+2]
       49 GETIMPORT                        R10 K12 [math.abs]
       51 CALL                             R10 1 1
       52 LOADN                            R11 2
       53 JUMPIFNOTLT                      R11 R10 ; [+9]
       55 GETUPVAL                         R11 2
       56 SETTABLE                         R8 R11 R4
       57 GETUPVAL                         R11 4
       58 MOVE                             R12 R4
       59 CALL                             R11 1 1
       60 SETTABLEKS                       R11 R6 K13 ["Size"]
       62 LOADB                            R0 1
       63 FORGLOOP                         R1 2 ; [-57]
       65 JUMPIFNOT                        R0 ; [+85]
       66 LOADN                            R1 0
       67 LOADN                            R4 1
       68 GETUPVAL                         R2 5
       69 LOADN                            R3 1
       70 FORNPREP                         R2
       71 GETUPVAL                         R5 6
       72 SETTABLE                         R1 R5 R4
       73 GETUPVAL                         R6 2
       74 GETTABLE                         R5 R6 R4
       75 JUMPIF                           R5 ; [+3]
       76 GETUPVAL                         R5 3
       77 MOVE                             R6 R4
       78 CALL                             R5 1 1
       79 ADD                              R1 R1 R5
       80 GETUPVAL                         R5 5
       81 JUMPIFNOTLT                      R4 R5 ; [+3]
       83 GETUPVAL                         R5 7
       84 ADD                              R1 R1 R5
       85 FORNLOOP                         R2
       86 GETUPVAL                         R4 8
       87 ADD                              R3 R1 R4
       88 GETUPVAL                         R4 9
       89 ADD                              R2 R3 R4
       90 GETUPVAL                         R3 10
       91 GETUPVAL                         R5 1
       92 JUMPIFNOT                        R5 ; [+6]
       93 GETIMPORT                        R4 K16 [UDim2.fromOffset]
       95 MOVE                             R5 R2
       96 LOADN                            R6 0
       97 CALL                             R4 2 1
       98 JUMP                             ; [+5]
       99 GETIMPORT                        R4 K16 [UDim2.fromOffset]
      101 LOADN                            R5 0
      102 MOVE                             R6 R2
      103 CALL                             R4 2 1
      104 SETTABLEKS                       R4 R3 K17 ["CanvasSize"]
      106 GETUPVAL                         R3 0
      107 GETTABLEKS                       R3 R3 K0 ["entries"]
      109 LOADNIL                          R4
      110 LOADNIL                          R5
      111 FORGPREP                         R3
      112 GETTABLEKS                       R8 R7 K1 ["wrapper"]
      114 JUMPIFNOT                        R8 ; [+34]
      115 GETTABLEKS                       R8 R7 K1 ["wrapper"]
      117 GETTABLEKS                       R8 R8 K2 ["Parent"]
      119 JUMPIFNOT                        R8 ; [+29]
      120 GETTABLEKS                       R8 R7 K1 ["wrapper"]
      122 GETUPVAL                         R11 11
      123 JUMPIFNOT                        R11 ; [+3]
      124 GETUPVAL                         R11 6
      125 GETTABLE                         R10 R11 R6
      126 JUMP                             ; [+5]
      127 SUBK                             R11 R6 K18 [1]
      128 GETUPVAL                         R13 12
      129 GETUPVAL                         R14 7
      130 ADD                              R12 R13 R14
      131 MUL                              R10 R11 R12
      132 GETUPVAL                         R11 1
      133 JUMPIFNOT                        R11 ; [+7]
      134 GETIMPORT                        R11 K16 [UDim2.fromOffset]
      136 MOVE                             R12 R10
      137 LOADN                            R13 0
      138 CALL                             R11 2 1
      139 MOVE                             R9 R11
      140 JUMP                             ; [+6]
      141 GETIMPORT                        R11 K16 [UDim2.fromOffset]
      143 LOADN                            R12 0
      144 MOVE                             R13 R10
      145 CALL                             R11 2 1
      146 MOVE                             R9 R11
      147 SETTABLEKS                       R9 R8 K19 ["Position"]
      149 FORGLOOP                         R3 2 ; [-38]
      151 RETURN                           R0 0

PROTO_12:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 JUMPIFNOT                        R2 ; [+30]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 CALL                             R2 1 1
        6 MOVE                             R1 R2
        7 GETUPVAL                         R2 3
        8 GETUPVAL                         R3 3
        9 GETTABLEKS                       R3 R3 K0 ["getLength"]
       11 JUMPIF                           R3 ; [+5]
       12 GETUPVAL                         R4 2
       13 GETUPVAL                         R5 4
       14 GETTABLEKS                       R5 R5 K1 ["length"]
       16 GETTABLE                         R3 R4 R5
       17 SETTABLEKS                       R3 R2 K0 ["getLength"]
       19 GETUPVAL                         R2 3
       20 GETTABLEKS                       R2 R2 K0 ["getLength"]
       22 FASTCALL2K                       ASSERT R2 K2 ; [+5]
       24 MOVE                             R4 R2
       25 LOADK                            R5 K2 ["a store cursor list has a length reader"]
       26 GETIMPORT                        R3 K4 [assert]
       28 CALL                             R3 2 0
       29 MOVE                             R3 R2
       30 MOVE                             R4 R0
       31 CALL                             R3 1 0
       32 JUMP                             ; [+4]
       33 GETUPVAL                         R2 2
       34 MOVE                             R3 R0
       35 CALL                             R2 1 1
       36 MOVE                             R1 R2
       37 LENGTH                           R2 R1
       38 GETUPVAL                         R4 1
       39 GETUPVAL                         R5 5
       40 GETTABLEKS                       R5 R5 K6 ["itemSize"]
       42 CALL                             R4 1 1
       43 ORK                              R3 R4 K5 [20]
       44 GETUPVAL                         R5 1
       45 GETUPVAL                         R6 5
       46 GETTABLEKS                       R6 R6 K8 ["overscan"]
       48 CALL                             R5 1 1
       49 ORK                              R4 R5 K7 [2]
       50 GETUPVAL                         R6 1
       51 GETUPVAL                         R7 5
       52 GETTABLEKS                       R7 R7 K10 ["cacheSize"]
       54 CALL                             R6 1 1
       55 ORK                              R5 R6 K9 [200]
       56 GETUPVAL                         R7 1
       57 GETUPVAL                         R8 5
       58 GETTABLEKS                       R8 R8 K12 ["spacing"]
       60 CALL                             R7 1 1
       61 ORK                              R6 R7 K11 [0]
       62 GETUPVAL                         R7 5
       63 GETTABLEKS                       R7 R7 K13 ["getHeight"]
       65 JUMPIFNOT                        R7 ; [+2]
       66 LOADB                            R8 1
       67 JUMP                             ; [+1]
       68 LOADB                            R8 0
       69 GETUPVAL                         R9 3
       70 SETTABLEKS                       R3 R9 K14 ["_lastItemSize"]
       72 GETUPVAL                         R9 4
       73 GETTABLEKS                       R9 R9 K15 ["use"]
       75 MOVE                             R10 R0
       76 GETUPVAL                         R11 5
       77 GETTABLEKS                       R11 R11 K16 ["heightVersion"]
       79 CALL                             R9 2 1
       80 GETUPVAL                         R11 4
       81 GETTABLEKS                       R11 R11 K17 ["isStore"]
       83 MOVE                             R12 R9
       84 CALL                             R11 1 1
       85 JUMPIFNOT                        R11 ; [+4]
       86 MOVE                             R10 R9
       87 MOVE                             R11 R0
       88 CALL                             R10 1 1
       89 JUMP                             ; [+1]
       90 MOVE                             R10 R9
       91 GETUPVAL                         R11 3
       92 GETTABLEKS                       R11 R11 K18 ["_lastHeightVersion"]
       94 JUMPIFEQ                         R10 R11 ; [+14]
       96 GETUPVAL                         R11 3
       97 SETTABLEKS                       R10 R11 K18 ["_lastHeightVersion"]
       99 GETUPVAL                         R11 3
      100 GETTABLEKS                       R11 R11 K19 ["heightCorrections"]
      102 JUMPIFNOT                        R11 ; [+6]
      103 GETIMPORT                        R11 K22 [table.clear]
      105 GETUPVAL                         R12 3
      106 GETTABLEKS                       R12 R12 K19 ["heightCorrections"]
      108 CALL                             R11 1 0
      109 GETUPVAL                         R11 3
      110 GETTABLEKS                       R11 R11 K23 ["lastKnownLength"]
      112 JUMPIFEQ                         R2 R11 ; [+18]
      114 GETUPVAL                         R11 3
      115 LOADB                            R12 0
      116 SETTABLEKS                       R12 R11 K24 ["loadRowsExhausted"]
      118 GETUPVAL                         R11 3
      119 SETTABLEKS                       R2 R11 K23 ["lastKnownLength"]
      121 GETUPVAL                         R11 3
      122 GETTABLEKS                       R11 R11 K19 ["heightCorrections"]
      124 JUMPIFNOT                        R11 ; [+6]
      125 GETIMPORT                        R11 K22 [table.clear]
      127 GETUPVAL                         R12 3
      128 GETTABLEKS                       R12 R12 K19 ["heightCorrections"]
      130 CALL                             R11 1 0
      131 LOADN                            R11 0
      132 LOADN                            R12 0
      133 GETUPVAL                         R13 6
      134 LOADK                            R15 K25 ["UIPadding"]
      135 NAMECALL                         R13 R13 K26 ["FindFirstChildWhichIsA"]
      137 CALL                             R13 2 1
      138 JUMPIFNOT                        R13 ; [+19]
      139 GETUPVAL                         R14 7
      140 JUMPIFNOT                        R14 ; [+9]
      141 GETTABLEKS                       R14 R13 K27 ["PaddingLeft"]
      143 GETTABLEKS                       R11 R14 K28 ["Offset"]
      145 GETTABLEKS                       R14 R13 K29 ["PaddingRight"]
      147 GETTABLEKS                       R12 R14 K28 ["Offset"]
      149 JUMP                             ; [+8]
      150 GETTABLEKS                       R14 R13 K30 ["PaddingTop"]
      152 GETTABLEKS                       R11 R14 K28 ["Offset"]
      154 GETTABLEKS                       R14 R13 K31 ["PaddingBottom"]
      156 GETTABLEKS                       R12 R14 K28 ["Offset"]
      158 GETUPVAL                         R14 8
      159 MOVE                             R15 R0
      160 CALL                             R14 1 1
      161 GETUPVAL                         R15 9
      162 MOVE                             R16 R0
      163 CALL                             R15 1 1
      164 LOADNIL                          R16
      165 LOADNIL                          R17
      166 LOADNIL                          R18
      167 SUB                              R19 R14 R11
      168 ADD                              R20 R19 R15
      169 GETUPVAL                         R21 3
      170 GETTABLEKS                       R21 R21 K32 ["rowOffsets"]
      172 JUMPIF                           R21 ; [+5]
      173 NEWTABLE                         R21 0 0
      175 GETUPVAL                         R22 3
      176 SETTABLEKS                       R21 R22 K32 ["rowOffsets"]
      178 GETUPVAL                         R22 3
      179 GETTABLEKS                       R22 R22 K19 ["heightCorrections"]
      181 JUMPIF                           R22 ; [+5]
      182 NEWTABLE                         R22 0 0
      184 GETUPVAL                         R23 3
      185 SETTABLEKS                       R22 R23 K19 ["heightCorrections"]
      187 NEWCLOSURE                       R23 P0
      188 CAPTURE                          VAL R8
      189 CAPTURE                          REF R21
      190 CAPTURE                          VAL R3
      191 CAPTURE                          VAL R6
      192 CAPTURE                          UPVAL U7
      193 NEWCLOSURE                       R24 P1
      194 CAPTURE                          VAL R8
      195 CAPTURE                          REF R22
      196 CAPTURE                          VAL R7
      197 CAPTURE                          VAL R3
      198 CAPTURE                          UPVAL U7
      199 JUMPIFNOT                        R8 ; [+46]
      200 LOADN                            R25 0
      201 LOADB                            R26 0
      202 LOADN                            R16 1
      203 LOADN                            R17 0
      204 LOADN                            R29 1
      205 MOVE                             R27 R2
      206 LOADN                            R28 1
      207 FORNPREP                         R27
      208 SETTABLE                         R25 R21 R29
      209 GETTABLE                         R30 R22 R29
      210 JUMPIF                           R30 ; [+3]
      211 MOVE                             R30 R7
      212 MOVE                             R31 R29
      213 CALL                             R30 1 1
      214 JUMPIF                           R26 ; [+5]
      215 ADD                              R31 R25 R30
      216 JUMPIFNOTLT                      R19 R31 ; [+3]
      218 MOVE                             R16 R29
      219 LOADB                            R26 1
      220 JUMPIFNOTLT                      R25 R20 ; [+2]
      222 MOVE                             R17 R29
      223 ADD                              R25 R25 R30
      224 JUMPIFNOTLT                      R29 R2 ; [+2]
      226 ADD                              R25 R25 R6
      227 FORNLOOP                         R27
      228 MOVE                             R18 R25
      229 LOADN                            R28 1
      230 SUB                              R29 R16 R4
      231 FASTCALL2                        MATH_MAX R28 R29 ; [+3]
      233 GETIMPORT                        R27 K35 [math.max]
      235 CALL                             R27 2 1
      236 MOVE                             R16 R27
      237 ADD                              R29 R17 R4
      238 FASTCALL2                        MATH_MIN R2 R29 ; [+4]
      240 MOVE                             R28 R2
      241 GETIMPORT                        R27 K37 [math.min]
      243 CALL                             R27 2 1
      244 MOVE                             R17 R27
      245 JUMP                             ; [+37]
      246 ADD                              R25 R3 R6
      247 LOADN                            R26 0
      248 JUMPIFNOTLT                      R26 R2 ; [+6]
      250 MUL                              R26 R2 R3
      251 SUBK                             R28 R2 K38 [1]
      252 MUL                              R27 R28 R6
      253 ADD                              R18 R26 R27
      254 JUMP                             ; [+1]
      255 LOADN                            R18 0
      256 LOADN                            R27 1
      257 DIV                              R31 R19 R25
      258 FASTCALL1                        MATH_FLOOR R31 ; [+2]
      259 GETIMPORT                        R30 K40 [math.floor]
      261 CALL                             R30 1 1
      262 ADDK                             R29 R30 K38 [1]
      263 SUB                              R28 R29 R4
      264 FASTCALL2                        MATH_MAX R27 R28 ; [+3]
      266 GETIMPORT                        R26 K35 [math.max]
      268 CALL                             R26 2 1
      269 MOVE                             R16 R26
      270 DIV                              R30 R20 R25
      271 FASTCALL1                        MATH_CEIL R30 ; [+2]
      272 GETIMPORT                        R29 K42 [math.ceil]
      274 CALL                             R29 1 1
      275 ADD                              R28 R29 R4
      276 FASTCALL2                        MATH_MIN R2 R28 ; [+4]
      278 MOVE                             R27 R2
      279 GETIMPORT                        R26 K37 [math.min]
      281 CALL                             R26 2 1
      282 MOVE                             R17 R26
      283 ADD                              R26 R18 R11
      284 ADD                              R25 R26 R12
      285 GETUPVAL                         R26 3
      286 GETTABLEKS                       R26 R26 K43 ["ownsScrollFrame"]
      288 JUMPIF                           R26 ; [+1]
      289 JUMPIFNOT                        R8 ; [+16]
      290 GETUPVAL                         R26 6
      291 GETUPVAL                         R28 7
      292 JUMPIFNOT                        R28 ; [+6]
      293 GETIMPORT                        R27 K46 [UDim2.fromOffset]
      295 MOVE                             R28 R25
      296 LOADN                            R29 0
      297 CALL                             R27 2 1
      298 JUMP                             ; [+5]
      299 GETIMPORT                        R27 K46 [UDim2.fromOffset]
      301 LOADN                            R28 0
      302 MOVE                             R29 R25
      303 CALL                             R27 2 1
      304 SETTABLEKS                       R27 R26 K47 ["CanvasSize"]
      306 GETUPVAL                         R26 5
      307 GETTABLEKS                       R26 R26 K48 ["loadRows"]
      309 JUMPIFNOT                        R26 ; [+23]
      310 GETUPVAL                         R27 3
      311 GETTABLEKS                       R27 R27 K24 ["loadRowsExhausted"]
      313 JUMPIF                           R27 ; [+19]
      314 JUMPIFEQKN                       R2 K11 [0] ; [+2]
      316 LOADB                            R27 0 +1
      317 LOADB                            R27 1
      318 JUMPIF                           R27 ; [+6]
      319 ADD                              R28 R14 R15
      320 SUB                              R29 R25 R15
      321 JUMPIFLE                         R29 R28 ; [+2]
      323 LOADB                            R27 0 +1
      324 LOADB                            R27 1
      325 JUMPIFNOT                        R27 ; [+7]
      326 MOVE                             R28 R26
      327 CALL                             R28 0 1
      328 JUMPIF                           R28 ; [+4]
      329 GETUPVAL                         R29 3
      330 LOADB                            R30 1
      331 SETTABLEKS                       R30 R29 K24 ["loadRowsExhausted"]
      333 GETUPVAL                         R27 5
      334 GETTABLEKS                       R27 R27 K49 ["none"]
      336 JUMPIFNOT                        R27 ; [+60]
      337 JUMPIFNOTEQKN                    R2 K11 [0] ; [+20]
      339 GETUPVAL                         R28 3
      340 GETTABLEKS                       R28 R28 K50 ["noneDispose"]
      342 JUMPIF                           R28 ; [+54]
      343 GETUPVAL                         R28 3
      344 GETTABLEKS                       R28 R28 K51 ["noneInstances"]
      346 JUMPIF                           R28 ; [+50]
      347 GETUPVAL                         R28 3
      348 GETUPVAL                         R29 3
      349 MOVE                             R30 R27
      350 GETUPVAL                         R31 6
      351 LOADN                            R32 0
      352 CALL                             R30 2 2
      353 SETTABLEKS                       R30 R28 K50 ["noneDispose"]
      355 SETTABLEKS                       R31 R29 K51 ["noneInstances"]
      357 JUMP                             ; [+39]
      358 GETUPVAL                         R28 3
      359 GETTABLEKS                       R28 R28 K50 ["noneDispose"]
      361 JUMPIF                           R28 ; [+4]
      362 GETUPVAL                         R28 3
      363 GETTABLEKS                       R28 R28 K51 ["noneInstances"]
      365 JUMPIFNOT                        R28 ; [+31]
      366 GETUPVAL                         R28 3
      367 GETTABLEKS                       R28 R28 K50 ["noneDispose"]
      369 JUMPIFNOT                        R28 ; [+8]
      370 GETUPVAL                         R28 3
      371 GETTABLEKS                       R28 R28 K50 ["noneDispose"]
      373 CALL                             R28 0 0
      374 GETUPVAL                         R28 3
      375 LOADNIL                          R29
      376 SETTABLEKS                       R29 R28 K50 ["noneDispose"]
      378 GETUPVAL                         R28 3
      379 GETTABLEKS                       R28 R28 K51 ["noneInstances"]
      381 JUMPIFNOT                        R28 ; [+15]
      382 GETUPVAL                         R28 3
      383 GETTABLEKS                       R28 R28 K51 ["noneInstances"]
      385 LOADNIL                          R29
      386 LOADNIL                          R30
      387 FORGPREP                         R28
      388 NAMECALL                         R33 R32 K52 ["Destroy"]
      390 CALL                             R33 1 0
      391 FORGLOOP                         R28 2 ; [-4]
      393 GETUPVAL                         R28 3
      394 LOADNIL                          R29
      395 SETTABLEKS                       R29 R28 K51 ["noneInstances"]
      397 GETUPVAL                         R29 10
      398 JUMPIFNOTEQKS                    R29 K49 ["none"] ; [+2]
      400 LOADB                            R28 0 +1
      401 LOADB                            R28 1
      402 NEWTABLE                         R29 0 0
      404 MOVE                             R32 R16
      405 MOVE                             R30 R17
      406 LOADN                            R31 1
      407 FORNPREP                         R30
      408 LOADB                            R33 1
      409 SETTABLE                         R33 R29 R32
      410 FORNLOOP                         R30
      411 GETUPVAL                         R30 3
      412 GETTABLEKS                       R30 R30 K53 ["_prevFirst"]
      414 GETUPVAL                         R31 3
      415 GETTABLEKS                       R31 R31 K54 ["_prevLast"]
      417 GETUPVAL                         R32 3
      418 SETTABLEKS                       R16 R32 K53 ["_prevFirst"]
      420 GETUPVAL                         R32 3
      421 SETTABLEKS                       R17 R32 K54 ["_prevLast"]
      423 LOADB                            R32 0
      424 JUMPIFEQKNIL                     R30 ; [+15]
      426 LOADB                            R32 0
      427 JUMPIFEQKNIL                     R31 ; [+12]
      429 LOADB                            R32 0
      430 GETUPVAL                         R33 10
      431 JUMPIFEQKS                       R33 K49 ["none"] ; [+8]
      433 LOADB                            R32 0
      434 JUMPIFNOTLE                      R16 R31 ; [+5]
      436 JUMPIFLE                         R30 R17 ; [+2]
      438 LOADB                            R32 0 +1
      439 LOADB                            R32 1
      440 JUMPIFNOT                        R32 ; [+98]
      441 MOVE                             R35 R30
      442 SUBK                             R38 R16 K38 [1]
      443 FASTCALL2                        MATH_MIN R31 R38 ; [+4]
      445 MOVE                             R37 R31
      446 GETIMPORT                        R36 K37 [math.min]
      448 CALL                             R36 2 1
      449 MOVE                             R33 R36
      450 LOADN                            R34 1
      451 FORNPREP                         R33
      452 GETUPVAL                         R37 3
      453 GETTABLEKS                       R37 R37 K55 ["entries"]
      455 GETTABLE                         R36 R37 R35
      456 JUMPIFNOT                        R36 ; [+32]
      457 GETUPVAL                         R37 3
      458 GETTABLEKS                       R37 R37 K55 ["entries"]
      460 LOADNIL                          R38
      461 SETTABLE                         R38 R37 R35
      462 GETUPVAL                         R37 10
      463 JUMPIFNOTEQKS                    R37 K56 ["cache"] ; [+16]
      465 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      467 LOADNIL                          R38
      468 SETTABLEKS                       R38 R37 K58 ["Parent"]
      470 GETIMPORT                        R37 K61 [os.clock]
      472 CALL                             R37 0 1
      473 SETTABLEKS                       R37 R36 K62 ["accessTime"]
      475 GETUPVAL                         R37 3
      476 GETTABLEKS                       R37 R37 K56 ["cache"]
      478 SETTABLE                         R36 R37 R35
      479 JUMP                             ; [+9]
      480 GETUPVAL                         R38 3
      481 GETTABLEKS                       R38 R38 K63 ["pool"]
      483 FASTCALL2                        TABLE_INSERT R38 R36 ; [+4]
      485 MOVE                             R39 R36
      486 GETIMPORT                        R37 K65 [table.insert]
      488 CALL                             R37 2 0
      489 FORNLOOP                         R33
      490 ADDK                             R37 R17 K38 [1]
      491 FASTCALL2                        MATH_MAX R30 R37 ; [+4]
      493 MOVE                             R36 R30
      494 GETIMPORT                        R35 K35 [math.max]
      496 CALL                             R35 2 1
      497 MOVE                             R33 R31
      498 LOADN                            R34 1
      499 FORNPREP                         R33
      500 GETUPVAL                         R37 3
      501 GETTABLEKS                       R37 R37 K55 ["entries"]
      503 GETTABLE                         R36 R37 R35
      504 JUMPIFNOT                        R36 ; [+32]
      505 GETUPVAL                         R37 3
      506 GETTABLEKS                       R37 R37 K55 ["entries"]
      508 LOADNIL                          R38
      509 SETTABLE                         R38 R37 R35
      510 GETUPVAL                         R37 10
      511 JUMPIFNOTEQKS                    R37 K56 ["cache"] ; [+16]
      513 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      515 LOADNIL                          R38
      516 SETTABLEKS                       R38 R37 K58 ["Parent"]
      518 GETIMPORT                        R37 K61 [os.clock]
      520 CALL                             R37 0 1
      521 SETTABLEKS                       R37 R36 K62 ["accessTime"]
      523 GETUPVAL                         R37 3
      524 GETTABLEKS                       R37 R37 K56 ["cache"]
      526 SETTABLE                         R36 R37 R35
      527 JUMP                             ; [+9]
      528 GETUPVAL                         R38 3
      529 GETTABLEKS                       R38 R38 K63 ["pool"]
      531 FASTCALL2                        TABLE_INSERT R38 R36 ; [+4]
      533 MOVE                             R39 R36
      534 GETIMPORT                        R37 K65 [table.insert]
      536 CALL                             R37 2 0
      537 FORNLOOP                         R33
      538 JUMP                             ; [+81]
      539 GETUPVAL                         R33 10
      540 JUMPIFNOTEQKS                    R33 K49 ["none"] ; [+37]
      542 GETIMPORT                        R33 K61 [os.clock]
      544 CALL                             R33 0 1
      545 GETUPVAL                         R34 3
      546 GETTABLEKS                       R34 R34 K55 ["entries"]
      548 LOADNIL                          R35
      549 LOADNIL                          R36
      550 FORGPREP                         R34
      551 GETTABLE                         R39 R29 R37
      552 JUMPIFNOT                        R39 ; [+2]
      553 SETTABLEKS                       R33 R38 K66 ["version"]
      555 FORGLOOP                         R34 2 ; [-5]
      557 GETUPVAL                         R34 3
      558 GETTABLEKS                       R34 R34 K55 ["entries"]
      560 LOADNIL                          R35
      561 LOADNIL                          R36
      562 FORGPREP                         R34
      563 GETTABLEKS                       R39 R38 K66 ["version"]
      565 JUMPIFEQ                         R39 R33 ; [+9]
      567 GETUPVAL                         R39 11
      568 MOVE                             R40 R38
      569 CALL                             R39 1 0
      570 GETUPVAL                         R39 3
      571 GETTABLEKS                       R39 R39 K55 ["entries"]
      573 LOADNIL                          R40
      574 SETTABLE                         R40 R39 R37
      575 FORGLOOP                         R34 2 ; [-13]
      577 JUMP                             ; [+42]
      578 GETUPVAL                         R33 3
      579 GETTABLEKS                       R33 R33 K55 ["entries"]
      581 LOADNIL                          R34
      582 LOADNIL                          R35
      583 FORGPREP                         R33
      584 GETTABLE                         R38 R29 R36
      585 JUMPIF                           R38 ; [+32]
      586 GETUPVAL                         R38 3
      587 GETTABLEKS                       R38 R38 K55 ["entries"]
      589 LOADNIL                          R39
      590 SETTABLE                         R39 R38 R36
      591 GETUPVAL                         R38 10
      592 JUMPIFNOTEQKS                    R38 K56 ["cache"] ; [+16]
      594 GETTABLEKS                       R38 R37 K57 ["wrapper"]
      596 LOADNIL                          R39
      597 SETTABLEKS                       R39 R38 K58 ["Parent"]
      599 GETIMPORT                        R38 K61 [os.clock]
      601 CALL                             R38 0 1
      602 SETTABLEKS                       R38 R37 K62 ["accessTime"]
      604 GETUPVAL                         R38 3
      605 GETTABLEKS                       R38 R38 K56 ["cache"]
      607 SETTABLE                         R37 R38 R36
      608 JUMP                             ; [+9]
      609 GETUPVAL                         R39 3
      610 GETTABLEKS                       R39 R39 K63 ["pool"]
      612 FASTCALL2                        TABLE_INSERT R39 R37 ; [+4]
      614 MOVE                             R40 R37
      615 GETIMPORT                        R38 K65 [table.insert]
      617 CALL                             R38 2 0
      618 FORGLOOP                         R33 2 ; [-35]
      620 MOVE                             R35 R16
      621 MOVE                             R33 R17
      622 LOADN                            R34 1
      623 FORNPREP                         R33
      624 GETUPVAL                         R37 3
      625 GETTABLEKS                       R37 R37 K55 ["entries"]
      627 GETTABLE                         R36 R37 R35
      628 JUMPIFNOT                        R36 ; [+115]
      629 GETUPVAL                         R37 3
      630 GETTABLEKS                       R37 R37 K55 ["entries"]
      632 GETTABLE                         R36 R37 R35
      633 JUMPIFNOT                        R28 ; [+17]
      634 GETTABLEKS                       R37 R36 K67 ["setItem"]
      636 JUMPIFNOT                        R37 ; [+6]
      637 GETUPVAL                         R37 0
      638 JUMPIF                           R37 ; [+4]
      639 GETTABLEKS                       R37 R36 K67 ["setItem"]
      641 GETTABLE                         R38 R1 R35
      642 CALL                             R37 1 0
      643 GETTABLEKS                       R37 R36 K68 ["setIndex"]
      645 JUMPIFNOT                        R37 ; [+56]
      646 GETTABLEKS                       R37 R36 K68 ["setIndex"]
      648 MOVE                             R38 R35
      649 CALL                             R37 1 0
      650 JUMP                             ; [+51]
      651 GETTABLEKS                       R37 R36 K69 ["_itemCursor"]
      653 GETTABLE                         R38 R1 R35
      654 JUMPIFEQ                         R37 R38 ; [+10]
      656 GETUPVAL                         R37 11
      657 MOVE                             R38 R36
      658 CALL                             R37 1 0
      659 GETUPVAL                         R37 3
      660 GETTABLEKS                       R37 R37 K55 ["entries"]
      662 LOADNIL                          R38
      663 SETTABLE                         R38 R37 R35
      664 JUMP                             ; [+37]
      665 JUMPIFNOT                        R8 ; [+354]
      666 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      668 JUMPIFNOT                        R37 ; [+351]
      669 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      671 JUMPIFNOT                        R8 ; [+2]
      672 GETTABLE                         R39 R21 R35
      673 JUMP                             ; [+3]
      674 SUBK                             R40 R35 K38 [1]
      675 ADD                              R41 R3 R6
      676 MUL                              R39 R40 R41
      677 GETUPVAL                         R40 7
      678 JUMPIFNOT                        R40 ; [+7]
      679 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      681 MOVE                             R41 R39
      682 LOADN                            R42 0
      683 CALL                             R40 2 1
      684 MOVE                             R38 R40
      685 JUMP                             ; [+6]
      686 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      688 LOADN                            R41 0
      689 MOVE                             R42 R39
      690 CALL                             R40 2 1
      691 MOVE                             R38 R40
      692 SETTABLEKS                       R38 R37 K70 ["Position"]
      694 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      696 MOVE                             R38 R24
      697 MOVE                             R39 R35
      698 CALL                             R38 1 1
      699 SETTABLEKS                       R38 R37 K71 ["Size"]
      701 JUMP                             ; [+318]
      702 GETUPVAL                         R38 3
      703 GETTABLEKS                       R38 R38 K55 ["entries"]
      705 GETTABLE                         R37 R38 R35
      706 JUMPIFNOT                        R37 ; [+37]
      707 JUMPIFNOT                        R8 ; [+312]
      708 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      710 JUMPIFNOT                        R37 ; [+309]
      711 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      713 JUMPIFNOT                        R8 ; [+2]
      714 GETTABLE                         R39 R21 R35
      715 JUMP                             ; [+3]
      716 SUBK                             R40 R35 K38 [1]
      717 ADD                              R41 R3 R6
      718 MUL                              R39 R40 R41
      719 GETUPVAL                         R40 7
      720 JUMPIFNOT                        R40 ; [+7]
      721 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      723 MOVE                             R41 R39
      724 LOADN                            R42 0
      725 CALL                             R40 2 1
      726 MOVE                             R38 R40
      727 JUMP                             ; [+6]
      728 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      730 LOADN                            R41 0
      731 MOVE                             R42 R39
      732 CALL                             R40 2 1
      733 MOVE                             R38 R40
      734 SETTABLEKS                       R38 R37 K70 ["Position"]
      736 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      738 MOVE                             R38 R24
      739 MOVE                             R39 R35
      740 CALL                             R38 1 1
      741 SETTABLEKS                       R38 R37 K71 ["Size"]
      743 JUMP                             ; [+276]
      744 GETUPVAL                         R36 10
      745 JUMPIFNOTEQKS                    R36 K56 ["cache"] ; [+72]
      747 GETUPVAL                         R37 3
      748 GETTABLEKS                       R37 R37 K56 ["cache"]
      750 GETTABLE                         R36 R37 R35
      751 JUMPIFNOT                        R36 ; [+66]
      752 GETUPVAL                         R37 3
      753 GETTABLEKS                       R37 R37 K56 ["cache"]
      755 LOADNIL                          R38
      756 SETTABLE                         R38 R37 R35
      757 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      759 GETUPVAL                         R38 6
      760 SETTABLEKS                       R38 R37 K58 ["Parent"]
      762 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      764 JUMPIFNOT                        R8 ; [+2]
      765 GETTABLE                         R39 R21 R35
      766 JUMP                             ; [+3]
      767 SUBK                             R40 R35 K38 [1]
      768 ADD                              R41 R3 R6
      769 MUL                              R39 R40 R41
      770 GETUPVAL                         R40 7
      771 JUMPIFNOT                        R40 ; [+7]
      772 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      774 MOVE                             R41 R39
      775 LOADN                            R42 0
      776 CALL                             R40 2 1
      777 MOVE                             R38 R40
      778 JUMP                             ; [+6]
      779 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      781 LOADN                            R41 0
      782 MOVE                             R42 R39
      783 CALL                             R40 2 1
      784 MOVE                             R38 R40
      785 SETTABLEKS                       R38 R37 K70 ["Position"]
      787 JUMPIFNOT                        R8 ; [+7]
      788 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      790 MOVE                             R38 R24
      791 MOVE                             R39 R35
      792 CALL                             R38 1 1
      793 SETTABLEKS                       R38 R37 K71 ["Size"]
      795 SETTABLEKS                       R35 R36 K72 ["index"]
      797 GETTABLEKS                       R37 R36 K67 ["setItem"]
      799 JUMPIFNOT                        R37 ; [+6]
      800 GETUPVAL                         R37 0
      801 JUMPIF                           R37 ; [+4]
      802 GETTABLEKS                       R37 R36 K67 ["setItem"]
      804 GETTABLE                         R38 R1 R35
      805 CALL                             R37 1 0
      806 GETTABLEKS                       R37 R36 K68 ["setIndex"]
      808 JUMPIFNOT                        R37 ; [+4]
      809 GETTABLEKS                       R37 R36 K68 ["setIndex"]
      811 MOVE                             R38 R35
      812 CALL                             R37 1 0
      813 GETUPVAL                         R37 3
      814 GETTABLEKS                       R37 R37 K55 ["entries"]
      816 SETTABLE                         R36 R37 R35
      817 JUMP                             ; [+202]
      818 JUMPIFNOT                        R28 ; [+73]
      819 GETIMPORT                        R36 K74 [table.remove]
      821 GETUPVAL                         R37 3
      822 GETTABLEKS                       R37 R37 K63 ["pool"]
      824 CALL                             R36 1 1
      825 JUMPIFNOT                        R36 ; [+66]
      826 SETTABLEKS                       R35 R36 K72 ["index"]
      828 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      830 GETUPVAL                         R38 6
      831 SETTABLEKS                       R38 R37 K58 ["Parent"]
      833 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      835 JUMPIFNOT                        R8 ; [+2]
      836 GETTABLE                         R39 R21 R35
      837 JUMP                             ; [+3]
      838 SUBK                             R40 R35 K38 [1]
      839 ADD                              R41 R3 R6
      840 MUL                              R39 R40 R41
      841 GETUPVAL                         R40 7
      842 JUMPIFNOT                        R40 ; [+7]
      843 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      845 MOVE                             R41 R39
      846 LOADN                            R42 0
      847 CALL                             R40 2 1
      848 MOVE                             R38 R40
      849 JUMP                             ; [+6]
      850 GETIMPORT                        R40 K46 [UDim2.fromOffset]
      852 LOADN                            R41 0
      853 MOVE                             R42 R39
      854 CALL                             R40 2 1
      855 MOVE                             R38 R40
      856 SETTABLEKS                       R38 R37 K70 ["Position"]
      858 JUMPIFNOT                        R8 ; [+7]
      859 GETTABLEKS                       R37 R36 K57 ["wrapper"]
      861 MOVE                             R38 R24
      862 MOVE                             R39 R35
      863 CALL                             R38 1 1
      864 SETTABLEKS                       R38 R37 K71 ["Size"]
      866 GETUPVAL                         R37 3
      867 GETTABLEKS                       R37 R37 K55 ["entries"]
      869 SETTABLE                         R36 R37 R35
      870 GETTABLEKS                       R37 R36 K68 ["setIndex"]
      872 JUMPIFNOT                        R37 ; [+4]
      873 GETTABLEKS                       R37 R36 K68 ["setIndex"]
      875 MOVE                             R38 R35
      876 CALL                             R37 1 0
      877 GETTABLEKS                       R37 R36 K67 ["setItem"]
      879 JUMPIFNOT                        R37 ; [+140]
      880 GETUPVAL                         R37 0
      881 JUMPIFNOT                        R37 ; [+5]
      882 GETTABLEKS                       R37 R36 K67 ["setItem"]
      884 MOVE                             R38 R35
      885 CALL                             R37 1 0
      886 JUMP                             ; [+133]
      887 GETTABLEKS                       R37 R36 K67 ["setItem"]
      889 GETTABLE                         R38 R1 R35
      890 CALL                             R37 1 0
      891 JUMP                             ; [+128]
      892 GETIMPORT                        R36 K77 [Instance.new]
      894 LOADK                            R37 K78 ["Frame"]
      895 CALL                             R36 1 1
      896 LOADK                            R37 K79 ["VirtualListRow"]
      897 SETTABLEKS                       R37 R36 K80 ["Name"]
      899 LOADN                            R37 1
      900 SETTABLEKS                       R37 R36 K81 ["BackgroundTransparency"]
      902 LOADN                            R37 0
      903 SETTABLEKS                       R37 R36 K82 ["BorderSizePixel"]
      905 JUMPIFNOT                        R8 ; [+2]
      906 GETTABLE                         R38 R21 R35
      907 JUMP                             ; [+3]
      908 SUBK                             R39 R35 K38 [1]
      909 ADD                              R40 R3 R6
      910 MUL                              R38 R39 R40
      911 GETUPVAL                         R39 7
      912 JUMPIFNOT                        R39 ; [+7]
      913 GETIMPORT                        R39 K46 [UDim2.fromOffset]
      915 MOVE                             R40 R38
      916 LOADN                            R41 0
      917 CALL                             R39 2 1
      918 MOVE                             R37 R39
      919 JUMP                             ; [+6]
      920 GETIMPORT                        R39 K46 [UDim2.fromOffset]
      922 LOADN                            R40 0
      923 MOVE                             R41 R38
      924 CALL                             R39 2 1
      925 MOVE                             R37 R39
      926 SETTABLEKS                       R37 R36 K70 ["Position"]
      928 MOVE                             R37 R24
      929 MOVE                             R38 R35
      930 CALL                             R37 1 1
      931 SETTABLEKS                       R37 R36 K71 ["Size"]
      933 GETUPVAL                         R37 6
      934 SETTABLEKS                       R37 R36 K58 ["Parent"]
      936 LOADNIL                          R37
      937 LOADNIL                          R38
      938 LOADNIL                          R39
      939 LOADNIL                          R40
      940 JUMPIFNOT                        R28 ; [+39]
      941 GETUPVAL                         R41 0
      942 JUMPIFNOT                        R41 ; [+22]
      943 GETUPVAL                         R41 12
      944 GETTABLEKS                       R41 R41 K83 ["createSignal"]
      946 MOVE                             R42 R35
      947 CALL                             R41 1 2
      948 MOVE                             R43 R35
      949 GETUPVAL                         R45 2
      950 GETTABLE                         R44 R45 R35
      951 GETUPVAL                         R45 12
      952 GETTABLEKS                       R45 R45 K84 ["createComputed"]
      954 NEWCLOSURE                       R46 P2
      955 CAPTURE                          VAL R41
      956 CAPTURE                          REF R43
      957 CAPTURE                          REF R44
      958 CAPTURE                          UPVAL U2
      959 DUPCLOSURE                       R47 K85 [PROTO_8]
      960 CALL                             R45 2 1
      961 MOVE                             R37 R45
      962 MOVE                             R38 R42
      963 CLOSEUPVALS                      R43
      964 JUMP                             ; [+7]
      965 GETUPVAL                         R41 12
      966 GETTABLEKS                       R41 R41 K83 ["createSignal"]
      968 GETTABLE                         R42 R1 R35
      969 CALL                             R41 1 2
      970 MOVE                             R37 R41
      971 MOVE                             R38 R42
      972 GETUPVAL                         R41 12
      973 GETTABLEKS                       R41 R41 K83 ["createSignal"]
      975 MOVE                             R42 R35
      976 CALL                             R41 1 2
      977 MOVE                             R39 R41
      978 MOVE                             R40 R42
      979 JUMP                             ; [+7]
      980 GETUPVAL                         R41 0
      981 JUMPIFNOT                        R41 ; [+3]
      982 GETUPVAL                         R41 2
      983 GETTABLE                         R37 R41 R35
      984 JUMP                             ; [+1]
      985 GETTABLE                         R37 R1 R35
      986 MOVE                             R39 R35
      987 NEWTABLE                         R41 0 0
      989 GETUPVAL                         R42 13
      990 MOVE                             R43 R39
      991 MOVE                             R44 R37
      992 MOVE                             R45 R36
      993 MOVE                             R46 R35
      994 MOVE                             R47 R41
      995 CALL                             R42 5 2
      996 NEWCLOSURE                       R44 P4
      997 CAPTURE                          VAL R42
      998 CAPTURE                          VAL R41
      999 GETUPVAL                         R45 3
     1000 GETTABLEKS                       R45 R45 K55 ["entries"]
     1002 DUPTABLE                         R46 K89 [{["wrapper"], ["dispose"], ["instances"], ["index"], ["version"] = 0, ["setItem"], ["setIndex"], ["_itemCursor"], ["_indexCursor"], ["accessTime"] = 0}]
     1003 SETTABLEKS                       R36 R46 K57 ["wrapper"]
     1005 SETTABLEKS                       R44 R46 K86 ["dispose"]
     1007 SETTABLEKS                       R43 R46 K87 ["instances"]
     1009 SETTABLEKS                       R35 R46 K72 ["index"]
     1011 SETTABLEKS                       R38 R46 K67 ["setItem"]
     1013 SETTABLEKS                       R40 R46 K68 ["setIndex"]
     1015 SETTABLEKS                       R37 R46 K69 ["_itemCursor"]
     1017 SETTABLEKS                       R39 R46 K88 ["_indexCursor"]
     1019 SETTABLE                         R46 R45 R35
     1020 FORNLOOP                         R33
     1021 GETUPVAL                         R33 10
     1022 JUMPIFNOTEQKS                    R33 K56 ["cache"] ; [+62]
     1024 LOADN                            R33 0
     1025 GETUPVAL                         R34 3
     1026 GETTABLEKS                       R34 R34 K56 ["cache"]
     1028 LOADNIL                          R35
     1029 LOADNIL                          R36
     1030 FORGPREP                         R34
     1031 ADDK                             R33 R33 K38 [1]
     1032 FORGLOOP                         R34 1 ; [-2]
     1034 SUB                              R34 R33 R5
     1035 LOADN                            R35 0
     1036 JUMPIFNOTLT                      R35 R34 ; [+48]
     1038 NEWTABLE                         R35 0 0
     1040 GETUPVAL                         R36 3
     1041 GETTABLEKS                       R36 R36 K56 ["cache"]
     1043 LOADNIL                          R37
     1044 LOADNIL                          R38
     1045 FORGPREP                         R36
     1046 FASTCALL2                        TABLE_INSERT R35 R39 ; [+5]
     1048 MOVE                             R42 R35
     1049 MOVE                             R43 R39
     1050 GETIMPORT                        R41 K65 [table.insert]
     1052 CALL                             R41 2 0
     1053 FORGLOOP                         R36 1 ; [-8]
     1055 GETIMPORT                        R36 K91 [table.sort]
     1057 MOVE                             R37 R35
     1058 NEWCLOSURE                       R38 P5
     1059 CAPTURE                          UPVAL U3
     1060 CALL                             R36 2 0
     1061 LOADN                            R38 1
     1062 MOVE                             R36 R34
     1063 LOADN                            R37 1
     1064 FORNPREP                         R36
     1065 GETTABLE                         R39 R35 R38
     1066 GETUPVAL                         R41 3
     1067 GETTABLEKS                       R41 R41 K56 ["cache"]
     1069 GETTABLE                         R40 R41 R39
     1070 GETUPVAL                         R41 3
     1071 GETTABLEKS                       R41 R41 K56 ["cache"]
     1073 LOADNIL                          R42
     1074 SETTABLE                         R42 R41 R39
     1075 GETUPVAL                         R42 3
     1076 GETTABLEKS                       R42 R42 K63 ["pool"]
     1078 FASTCALL2                        TABLE_INSERT R42 R40 ; [+4]
     1080 MOVE                             R43 R40
     1081 GETIMPORT                        R41 K65 [table.insert]
     1083 CALL                             R41 2 0
     1084 FORNLOOP                         R36
     1085 JUMPIFNOT                        R8 ; [+18]
     1086 GETIMPORT                        R33 K94 [task.delay]
     1088 LOADN                            R34 0
     1089 NEWCLOSURE                       R35 P6
     1090 CAPTURE                          UPVAL U3
     1091 CAPTURE                          UPVAL U7
     1092 CAPTURE                          REF R22
     1093 CAPTURE                          VAL R7
     1094 CAPTURE                          VAL R24
     1095 CAPTURE                          VAL R2
     1096 CAPTURE                          REF R21
     1097 CAPTURE                          VAL R6
     1098 CAPTURE                          REF R11
     1099 CAPTURE                          REF R12
     1100 CAPTURE                          UPVAL U6
     1101 CAPTURE                          VAL R8
     1102 CAPTURE                          VAL R3
     1103 CALL                             R33 2 0
     1104 CLOSEUPVALS                      R11
     1105 RETURN                           R0 0

PROTO_13:
        0 DUPTABLE                         R4 K3 [{"entries", "pool", "cache"}]
        1 NEWTABLE                         R5 0 0
        3 SETTABLEKS                       R5 R4 K0 ["entries"]
        5 NEWTABLE                         R5 0 0
        7 SETTABLEKS                       R5 R4 K1 ["pool"]
        9 NEWTABLE                         R5 0 0
       11 SETTABLEKS                       R5 R4 K2 ["cache"]
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R4
       15 CAPTURE                          UPVAL U0
       16 FASTCALL2                        TABLE_INSERT R2 R5 ; [+5]
       18 MOVE                             R7 R2
       19 MOVE                             R8 R5
       20 GETIMPORT                        R6 K6 [table.insert]
       22 CALL                             R6 2 0
       23 GETTABLEKS                       R6 R0 K7 ["each"]
       25 JUMPIF                           R6 ; [+1]
       26 RETURN                           R0 0
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R7 R7 K8 ["peek"]
       30 MOVE                             R9 R7
       31 GETTABLEKS                       R10 R0 K10 ["strategy"]
       33 CALL                             R9 1 1
       34 ORK                              R8 R9 K9 ["none"]
       35 SETTABLEKS                       R8 R4 K10 ["strategy"]
       37 MOVE                             R9 R7
       38 GETTABLEKS                       R10 R0 K11 ["direction"]
       40 CALL                             R9 1 1
       41 JUMPIFEQKS                       R9 K12 ["horizontal"] ; [+2]
       43 LOADB                            R8 0 +1
       44 LOADB                            R8 1
       45 MOVE                             R10 R7
       46 GETTABLEKS                       R11 R0 K14 ["useParentScroll"]
       48 CALL                             R10 1 1
       49 ORK                              R9 R10 K13 [False]
       50 NOT                              R10 R9
       51 SETTABLEKS                       R10 R4 K15 ["ownsScrollFrame"]
       53 LOADNIL                          R10
       54 JUMPIFNOT                        R9 ; [+3]
       55 GETTABLEKS                       R10 R0 K16 ["parent"]
       57 JUMP                             ; [+71]
       58 GETIMPORT                        R11 K19 [Instance.new]
       60 LOADK                            R12 K20 ["ScrollingFrame"]
       61 CALL                             R11 1 1
       62 MOVE                             R10 R11
       63 LOADK                            R11 K21 ["VirtualListScroll"]
       64 SETTABLEKS                       R11 R10 K22 ["Name"]
       66 GETIMPORT                        R11 K24 [UDim2.new]
       68 LOADN                            R12 1
       69 LOADN                            R13 0
       70 LOADN                            R14 1
       71 LOADN                            R15 0
       72 CALL                             R11 4 1
       73 SETTABLEKS                       R11 R10 K25 ["Size"]
       75 JUMPIFNOT                        R8 ; [+3]
       76 GETIMPORT                        R11 K29 [Enum.ScrollingDirection.X]
       78 JUMP                             ; [+2]
       79 GETIMPORT                        R11 K31 [Enum.ScrollingDirection.Y]
       81 SETTABLEKS                       R11 R10 K27 ["ScrollingDirection"]
       83 GETIMPORT                        R11 K34 [Enum.AutomaticSize.None]
       85 SETTABLEKS                       R11 R10 K35 ["AutomaticCanvasSize"]
       87 GETIMPORT                        R11 K24 [UDim2.new]
       89 LOADN                            R12 0
       90 LOADN                            R13 0
       91 LOADN                            R14 0
       92 LOADN                            R15 0
       93 CALL                             R11 4 1
       94 SETTABLEKS                       R11 R10 K36 ["CanvasSize"]
       96 LOADN                            R11 1
       97 SETTABLEKS                       R11 R10 K37 ["BackgroundTransparency"]
       99 LOADN                            R11 0
      100 SETTABLEKS                       R11 R10 K38 ["BorderSizePixel"]
      102 LOADK                            R11 K39 [0.5]
      103 SETTABLEKS                       R11 R10 K40 ["ScrollBarImageTransparency"]
      105 GETTABLEKS                       R11 R0 K16 ["parent"]
      107 SETTABLEKS                       R11 R10 K41 ["Parent"]
      109 MOVE                             R12 R7
      110 GETTABLEKS                       R13 R0 K43 ["tags"]
      112 CALL                             R12 1 1
      113 ORK                              R11 R12 K42 [""]
      114 JUMPIFEQKS                       R11 K42 [""] ; [+14]
      116 LOADK                            R14 K44 [" "]
      117 NAMECALL                         R12 R11 K45 ["split"]
      119 CALL                             R12 2 3
      120 FORGPREP                         R12
      121 JUMPIFEQKS                       R16 K42 [""] ; [+5]
      123 MOVE                             R19 R16
      124 NAMECALL                         R17 R10 K46 ["AddTag"]
      126 CALL                             R17 2 0
      127 FORGLOOP                         R12 2 ; [-7]
      129 SETTABLEKS                       R10 R4 K47 ["scrollFrame"]
      131 GETUPVAL                         R11 2
      132 GETTABLEKS                       R11 R11 K48 ["createSignal"]
      134 LOADN                            R12 0
      135 CALL                             R11 1 2
      136 GETUPVAL                         R13 2
      137 GETTABLEKS                       R13 R13 K48 ["createSignal"]
      139 JUMPIFNOT                        R8 ; [+5]
      140 GETTABLEKS                       R14 R10 K49 ["AbsoluteSize"]
      142 GETTABLEKS                       R14 R14 K28 ["X"]
      144 JUMP                             ; [+4]
      145 GETTABLEKS                       R14 R10 K49 ["AbsoluteSize"]
      147 GETTABLEKS                       R14 R14 K30 ["Y"]
      149 CALL                             R13 1 2
      150 SETTABLEKS                       R11 R4 K50 ["getScrollY"]
      152 SETTABLEKS                       R13 R4 K51 ["getViewportH"]
      154 LOADK                            R17 K52 ["CanvasPosition"]
      155 NAMECALL                         R15 R10 K53 ["GetPropertyChangedSignal"]
      157 CALL                             R15 2 1
      158 NEWCLOSURE                       R17 P1
      159 CAPTURE                          VAL R12
      160 CAPTURE                          VAL R8
      161 CAPTURE                          REF R10
      162 NAMECALL                         R15 R15 K54 ["Connect"]
      164 CALL                             R15 2 1
      165 LOADK                            R18 K49 ["AbsoluteSize"]
      166 NAMECALL                         R16 R10 K53 ["GetPropertyChangedSignal"]
      168 CALL                             R16 2 1
      169 NEWCLOSURE                       R18 P2
      170 CAPTURE                          VAL R14
      171 CAPTURE                          VAL R8
      172 CAPTURE                          REF R10
      173 NAMECALL                         R16 R16 K54 ["Connect"]
      175 CALL                             R16 2 1
      176 NEWCLOSURE                       R19 P3
      177 CAPTURE                          VAL R15
      178 CAPTURE                          VAL R16
      179 FASTCALL2                        TABLE_INSERT R2 R19 ; [+4]
      181 MOVE                             R18 R2
      182 GETIMPORT                        R17 K6 [table.insert]
      184 CALL                             R17 2 0
      185 GETTABLEKS                       R17 R0 K55 ["contentFn"]
      187 JUMPIFNOT                        R17 ; [+10]
      188 JUMPIF                           R9 ; [+9]
      189 GETTABLEKS                       R17 R0 K55 ["contentFn"]
      191 MOVE                             R18 R10
      192 LOADN                            R19 0
      193 CALL                             R17 2 2
      194 SETTABLEKS                       R17 R4 K56 ["contentDispose"]
      196 SETTABLEKS                       R18 R4 K57 ["contentInstances"]
      198 GETTABLEKS                       R17 R4 K10 ["strategy"]
      200 GETUPVAL                         R18 1
      201 GETTABLEKS                       R18 R18 K58 ["isStore"]
      203 GETTABLEKS                       R19 R0 K59 ["items"]
      205 CALL                             R18 1 1
      206 GETTABLEKS                       R19 R0 K59 ["items"]
      208 FASTCALL1                        TYPE R19 ; [+3]
      209 MOVE                             R21 R19
      210 GETIMPORT                        R20 K61 [type]
      212 CALL                             R20 1 1
      213 JUMPIFNOTEQKS                    R20 K4 ["table"] ; [+8]
      215 JUMPIF                           R18 ; [+6]
      216 GETUPVAL                         R20 2
      217 GETTABLEKS                       R20 R20 K48 ["createSignal"]
      219 MOVE                             R21 R19
      220 CALL                             R20 1 1
      221 MOVE                             R19 R20
      222 GETUPVAL                         R20 3
      223 MOVE                             R21 R1
      224 MOVE                             R22 R2
      225 NEWCLOSURE                       R23 P4
      226 CAPTURE                          VAL R18
      227 CAPTURE                          VAL R7
      228 CAPTURE                          REF R19
      229 CAPTURE                          VAL R4
      230 CAPTURE                          UPVAL U1
      231 CAPTURE                          VAL R0
      232 CAPTURE                          REF R10
      233 CAPTURE                          VAL R8
      234 CAPTURE                          VAL R11
      235 CAPTURE                          VAL R13
      236 CAPTURE                          VAL R17
      237 CAPTURE                          UPVAL U0
      238 CAPTURE                          UPVAL U2
      239 CAPTURE                          VAL R6
      240 LOADK                            R24 K62 ["runVirtualList"]
      241 CALL                             R20 4 0
      242 CLOSEUPVALS                      R10
      243 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["state"]
       11 GETTABLEKS                       R2 R2 K6 ["Signals"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K7 ["runtime"]
       18 GETTABLEKS                       R3 R3 K8 ["Api"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETIMPORT                        R4 K1 [script]
       25 GETTABLEKS                       R4 R4 K2 ["Parent"]
       27 GETTABLEKS                       R4 R4 K9 ["Scope"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K10 ["scopedEffect"]
       32 DUPCLOSURE                       R5 K11 [PROTO_0]
       33 DUPCLOSURE                       R6 K12 [PROTO_13]
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R4
       38 RETURN                           R6 1
