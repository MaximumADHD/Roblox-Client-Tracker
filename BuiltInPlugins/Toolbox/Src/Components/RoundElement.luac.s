PROTO_0:
        0 DUPTABLE                         R1 K10 [{[1] = 1, ["Image"], ["ImageTransparency"] = 0, ["ImageColor3"], ["ScaleType"], ["SliceCenter"], ["Position"], ["Size"]}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K11 ["ROUNDED_BACKGROUND_IMAGE"]
        4 SETTABLEKS                       R2 R1 K2 ["Image"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K12 ["WHITE"]
        9 SETTABLEKS                       R2 R1 K5 ["ImageColor3"]
       11 GETIMPORT                        R2 K15 [Enum.ScaleType.Slice]
       13 SETTABLEKS                       R2 R1 K6 ["ScaleType"]
       15 GETUPVAL                         R2 2
       16 GETTABLEKS                       R2 R2 K16 ["ROUNDED_FRAME_SLICE"]
       18 SETTABLEKS                       R2 R1 K7 ["SliceCenter"]
       20 GETIMPORT                        R2 K19 [UDim2.new]
       22 LOADN                            R3 0
       23 LOADN                            R4 0
       24 LOADN                            R5 0
       25 LOADN                            R6 0
       26 CALL                             R2 4 1
       27 SETTABLEKS                       R2 R1 K8 ["Position"]
       29 GETIMPORT                        R2 K21 [UDim2.fromScale]
       31 LOADN                            R3 1
       32 LOADN                            R4 1
       33 CALL                             R2 2 1
       34 SETTABLEKS                       R2 R1 K9 ["Size"]
       36 GETUPVAL                         R2 3
       37 GETTABLEKS                       R2 R2 K22 ["Dictionary"]
       39 GETTABLEKS                       R2 R2 K23 ["join"]
       41 MOVE                             R3 R0
       42 NEWTABLE                         R4 8 0
       44 GETUPVAL                         R5 3
       45 GETTABLEKS                       R5 R5 K24 ["None"]
       47 SETTABLEKS                       R5 R4 K25 ["ForwardRef"]
       49 GETUPVAL                         R5 4
       50 GETTABLEKS                       R5 R5 K26 ["Children"]
       52 GETUPVAL                         R6 3
       53 GETTABLEKS                       R6 R6 K24 ["None"]
       55 SETTABLE                         R6 R4 R5
       56 GETUPVAL                         R5 3
       57 GETTABLEKS                       R5 R5 K24 ["None"]
       59 SETTABLEKS                       R5 R4 K27 ["BackgroundColor3"]
       61 GETUPVAL                         R5 3
       62 GETTABLEKS                       R5 R5 K24 ["None"]
       64 SETTABLEKS                       R5 R4 K0 ["BackgroundTransparency"]
       66 GETUPVAL                         R5 3
       67 GETTABLEKS                       R5 R5 K24 ["None"]
       69 SETTABLEKS                       R5 R4 K28 ["BorderColor3"]
       71 CALL                             R2 2 1
       72 GETUPVAL                         R3 3
       73 GETTABLEKS                       R3 R3 K22 ["Dictionary"]
       75 GETTABLEKS                       R3 R3 K23 ["join"]
       77 MOVE                             R4 R1
       78 MOVE                             R5 R2
       79 NEWTABLE                         R6 1 0
       81 GETUPVAL                         R7 4
       82 GETTABLEKS                       R7 R7 K29 ["Ref"]
       84 GETTABLEKS                       R8 R0 K25 ["ForwardRef"]
       86 SETTABLE                         R8 R6 R7
       87 CALL                             R3 3 1
       88 MOVE                             R1 R3
       89 GETTABLEKS                       R3 R0 K27 ["BackgroundColor3"]
       91 JUMPIFNOT                        R3 ; [+4]
       92 GETTABLEKS                       R3 R0 K27 ["BackgroundColor3"]
       94 SETTABLEKS                       R3 R1 K5 ["ImageColor3"]
       96 GETTABLEKS                       R3 R0 K0 ["BackgroundTransparency"]
       98 JUMPIFNOT                        R3 ; [+4]
       99 GETTABLEKS                       R3 R0 K0 ["BackgroundTransparency"]
      101 SETTABLEKS                       R3 R1 K3 ["ImageTransparency"]
      103 GETTABLEKS                       R3 R0 K28 ["BorderColor3"]
      105 JUMPIF                           R3 ; [+3]
      106 GETUPVAL                         R3 1
      107 GETTABLEKS                       R3 R3 K30 ["GRAY_3"]
      109 LOADNIL                          R4
      110 GETTABLEKS                       R5 R0 K31 ["BorderSizePixel"]
      112 JUMPIFNOTEQKN                    R5 K4 [0] ; [+3]
      114 LOADN                            R4 1
      115 JUMP                             ; [+1]
      116 LOADN                            R4 0
      117 GETUPVAL                         R5 4
      118 GETTABLEKS                       R5 R5 K32 ["createElement"]
      120 GETUPVAL                         R6 5
      121 MOVE                             R7 R1
      122 DUPTABLE                         R8 K34 [{"Border"}]
      123 GETUPVAL                         R9 4
      124 GETTABLEKS                       R9 R9 K32 ["createElement"]
      126 LOADK                            R10 K35 ["ImageLabel"]
      127 DUPTABLE                         R11 K36 [{["Size"], [2] = 1, ["Image"], ["ImageColor3"], ["ImageTransparency"], ["ScaleType"], ["SliceCenter"]}]
      128 GETIMPORT                        R12 K21 [UDim2.fromScale]
      130 LOADN                            R13 1
      131 LOADN                            R14 1
      132 CALL                             R12 2 1
      133 SETTABLEKS                       R12 R11 K9 ["Size"]
      135 GETUPVAL                         R12 0
      136 GETTABLEKS                       R12 R12 K37 ["ROUNDED_BORDER_IMAGE"]
      138 SETTABLEKS                       R12 R11 K2 ["Image"]
      140 SETTABLEKS                       R3 R11 K5 ["ImageColor3"]
      142 SETTABLEKS                       R4 R11 K3 ["ImageTransparency"]
      144 GETIMPORT                        R12 K15 [Enum.ScaleType.Slice]
      146 SETTABLEKS                       R12 R11 K6 ["ScaleType"]
      148 GETUPVAL                         R12 2
      149 GETTABLEKS                       R12 R12 K16 ["ROUNDED_FRAME_SLICE"]
      151 SETTABLEKS                       R12 R11 K7 ["SliceCenter"]
      153 GETUPVAL                         R13 4
      154 GETTABLEKS                       R13 R13 K26 ["Children"]
      156 GETTABLE                         R12 R0 R13
      157 CALL                             R9 3 1
      158 SETTABLEKS                       R9 R8 K33 ["Border"]
      160 CALL                             R5 3 -1
      161 RETURN                           R5 -1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+2]
        1 LOADK                            R1 K0 ["ImageButton"]
        2 JUMP                             ; [+1]
        3 LOADK                            R1 K1 ["ImageLabel"]
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          VAL R1
       11 GETUPVAL                         R3 5
       12 MOVE                             R4 R2
       13 CALL                             R3 1 1
       14 MOVE                             R2 R3
       15 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Cryo"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R0 K3 ["Packages"]
       25 GETTABLEKS                       R5 R5 K6 ["Roact"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R0 K3 ["Packages"]
       32 GETTABLEKS                       R6 R6 K8 ["Framework"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K5 [require]
       37 GETTABLEKS                       R7 R0 K9 ["Src"]
       39 GETTABLEKS                       R7 R7 K10 ["Util"]
       41 GETTABLEKS                       R7 R7 K11 ["Constants"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K5 [require]
       46 GETTABLEKS                       R8 R0 K9 ["Src"]
       48 GETTABLEKS                       R8 R8 K10 ["Util"]
       50 GETTABLEKS                       R8 R8 K12 ["Colors"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K5 [require]
       55 GETTABLEKS                       R9 R0 K9 ["Src"]
       57 GETTABLEKS                       R9 R9 K10 ["Util"]
       59 GETTABLEKS                       R9 R9 K13 ["Images"]
       61 CALL                             R8 1 1
       62 GETTABLEKS                       R9 R5 K14 ["Wrappers"]
       64 GETTABLEKS                       R9 R9 K15 ["withForwardRef"]
       66 DUPCLOSURE                       R10 K16 [PROTO_1]
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R7
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R3
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R9
       73 RETURN                           R10 1
