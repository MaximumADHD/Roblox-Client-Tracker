PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["createElement"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["Fragment"]
       11 LOADNIL                          R5
       12 DUPTABLE                         R6 K5 [{"Provider", "Overlay"}]
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K1 ["createElement"]
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K6 ["FoundationProvider"]
       19 DUPTABLE                         R9 K10 [{"colorMode", "device", "overlayGui"}]
       20 GETUPVAL                         R10 1
       21 GETTABLEKS                       R10 R10 K11 ["Enums"]
       23 GETTABLEKS                       R10 R10 K12 ["ColorMode"]
       25 GETTABLEKS                       R10 R10 K13 ["Light"]
       27 SETTABLEKS                       R10 R9 K7 ["colorMode"]
       29 GETUPVAL                         R10 1
       30 GETTABLEKS                       R10 R10 K11 ["Enums"]
       32 GETTABLEKS                       R10 R10 K14 ["Device"]
       34 GETTABLEKS                       R10 R10 K15 ["Desktop"]
       36 SETTABLEKS                       R10 R9 K8 ["device"]
       38 SETTABLEKS                       R1 R9 K9 ["overlayGui"]
       40 DUPTABLE                         R10 K17 [{"Mount"}]
       41 GETUPVAL                         R11 0
       42 GETTABLEKS                       R11 R11 K1 ["createElement"]
       44 GETUPVAL                         R12 1
       45 GETTABLEKS                       R12 R12 K18 ["View"]
       47 DUPTABLE                         R13 K24 [{["tag"] = "size-0 auto-xy", ["AnchorPoint"], ["Position"], ["onAbsoluteSizeChanged"]}]
       48 GETUPVAL                         R15 2
       49 JUMPIFNOT                        R15 ; [+5]
       50 GETTABLEKS                       R14 R0 K25 ["placement"]
       52 GETTABLEKS                       R14 R14 K26 ["anchorPoint"]
       54 JUMP                             ; [+5]
       55 GETIMPORT                        R14 K29 [Vector2.new]
       57 LOADN                            R15 0
       58 LOADN                            R16 1
       59 CALL                             R14 2 1
       60 SETTABLEKS                       R14 R13 K21 ["AnchorPoint"]
       62 GETUPVAL                         R15 2
       63 JUMPIFNOT                        R15 ; [+5]
       64 GETTABLEKS                       R14 R0 K25 ["placement"]
       66 GETTABLEKS                       R14 R14 K30 ["position"]
       68 JUMP                             ; [+5]
       69 GETIMPORT                        R14 K33 [UDim2.fromScale]
       71 LOADN                            R15 0
       72 LOADN                            R16 1
       73 CALL                             R14 2 1
       74 SETTABLEKS                       R14 R13 K22 ["Position"]
       76 GETUPVAL                         R15 2
       77 JUMPIFNOT                        R15 ; [+3]
       78 GETTABLEKS                       R14 R0 K34 ["onMountSizeChanged"]
       80 JUMP                             ; [+1]
       81 LOADNIL                          R14
       82 SETTABLEKS                       R14 R13 K23 ["onAbsoluteSizeChanged"]
       84 GETTABLEKS                       R14 R0 K35 ["children"]
       86 CALL                             R11 3 1
       87 SETTABLEKS                       R11 R10 K16 ["Mount"]
       89 CALL                             R7 3 1
       90 SETTABLEKS                       R7 R6 K3 ["Provider"]
       92 GETUPVAL                         R7 0
       93 GETTABLEKS                       R7 R7 K1 ["createElement"]
       95 LOADK                            R8 K36 ["Frame"]
       96 DUPTABLE                         R9 K43 [{["BackgroundTransparency"] = 1, ["Size"], ["ZIndex"] = 2, ["ref"]}]
       97 GETIMPORT                        R10 K33 [UDim2.fromScale]
       99 LOADN                            R11 1
      100 LOADN                            R12 1
      101 CALL                             R10 2 1
      102 SETTABLEKS                       R10 R9 K39 ["Size"]
      104 SETTABLEKS                       R2 R9 K42 ["ref"]
      106 CALL                             R7 2 1
      107 SETTABLEKS                       R7 R6 K4 ["Overlay"]
      109 CALL                             R3 3 -1
      110 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K2 [UDim2.fromOffset]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K3 ["X"]
        6 GETTABLEKS                       R4 R4 K4 ["Offset"]
        8 GETTABLEKS                       R5 R0 K5 ["AbsoluteSize"]
       10 GETTABLEKS                       R5 R5 K3 ["X"]
       12 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
       14 GETIMPORT                        R3 K8 [math.max]
       16 CALL                             R3 2 1
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K9 ["Y"]
       20 GETTABLEKS                       R4 R4 K4 ["Offset"]
       22 CALL                             R2 2 1
       23 SETTABLEKS                       R2 R1 K10 ["Size"]
       25 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+1]
        2 RETURN                           R0 0
        3 DUPTABLE                         R3 K1 [{"Label"}]
        4 GETUPVAL                         R5 1
        5 JUMPIFNOT                        R5 ; [+22]
        6 GETUPVAL                         R5 2
        7 JUMPIFNOTEQKS                    R5 K2 ["callout"] ; [+20]
        9 GETUPVAL                         R4 3
       10 GETTABLEKS                       R4 R4 K3 ["createElement"]
       12 GETUPVAL                         R5 4
       13 DUPTABLE                         R6 K8 [{"status", "message", "onActivated", "actions"}]
       14 SETTABLEKS                       R0 R6 K4 ["status"]
       16 SETTABLEKS                       R1 R6 K5 ["message"]
       18 GETTABLEKS                       R7 R2 K6 ["onActivated"]
       20 SETTABLEKS                       R7 R6 K6 ["onActivated"]
       22 GETTABLEKS                       R7 R2 K7 ["actions"]
       24 SETTABLEKS                       R7 R6 K7 ["actions"]
       26 CALL                             R4 2 1
       27 JUMP                             ; [+45]
       28 GETUPVAL                         R4 3
       29 GETTABLEKS                       R4 R4 K3 ["createElement"]
       31 GETUPVAL                         R5 5
       32 DUPTABLE                         R6 K16 [{"status", "message", "shimmer", "onActivated", "emphasized", "onClose", "onRevert", "revertTooltip", "closeTooltip", "actions", "details"}]
       33 SETTABLEKS                       R0 R6 K4 ["status"]
       35 SETTABLEKS                       R1 R6 K5 ["message"]
       37 GETTABLEKS                       R7 R2 K9 ["shimmer"]
       39 SETTABLEKS                       R7 R6 K9 ["shimmer"]
       41 GETTABLEKS                       R7 R2 K6 ["onActivated"]
       43 SETTABLEKS                       R7 R6 K6 ["onActivated"]
       45 GETTABLEKS                       R7 R2 K10 ["emphasized"]
       47 SETTABLEKS                       R7 R6 K10 ["emphasized"]
       49 GETUPVAL                         R7 6
       50 SETTABLEKS                       R7 R6 K11 ["onClose"]
       52 GETTABLEKS                       R7 R2 K12 ["onRevert"]
       54 SETTABLEKS                       R7 R6 K12 ["onRevert"]
       56 GETTABLEKS                       R7 R2 K13 ["revertTooltip"]
       58 SETTABLEKS                       R7 R6 K13 ["revertTooltip"]
       60 GETTABLEKS                       R7 R2 K14 ["closeTooltip"]
       62 SETTABLEKS                       R7 R6 K14 ["closeTooltip"]
       64 GETTABLEKS                       R7 R2 K7 ["actions"]
       66 SETTABLEKS                       R7 R6 K7 ["actions"]
       68 GETTABLEKS                       R7 R2 K15 ["details"]
       70 SETTABLEKS                       R7 R6 K15 ["details"]
       72 CALL                             R4 2 1
       73 SETTABLEKS                       R4 R3 K0 ["Label"]
       75 GETUPVAL                         R4 7
       76 CALL                             R4 0 1
       77 JUMPIFNOT                        R4 ; [+22]
       78 GETUPVAL                         R4 8
       79 GETUPVAL                         R6 3
       80 GETTABLEKS                       R6 R6 K3 ["createElement"]
       82 GETUPVAL                         R7 9
       83 GETUPVAL                         R9 1
       84 JUMPIFNOT                        R9 ; [+8]
       85 DUPTABLE                         R8 K19 [{"placement", "onMountSizeChanged"}]
       86 GETUPVAL                         R9 10
       87 SETTABLEKS                       R9 R8 K17 ["placement"]
       89 GETUPVAL                         R9 11
       90 SETTABLEKS                       R9 R8 K18 ["onMountSizeChanged"]
       92 JUMP                             ; [+1]
       93 LOADNIL                          R8
       94 MOVE                             R9 R3
       95 CALL                             R6 3 -1
       96 NAMECALL                         R4 R4 K20 ["render"]
       98 CALL                             R4 -1 0
       99 RETURN                           R0 0
      100 GETUPVAL                         R4 8
      101 GETUPVAL                         R6 3
      102 GETTABLEKS                       R6 R6 K3 ["createElement"]
      104 GETUPVAL                         R7 12
      105 GETTABLEKS                       R7 R7 K21 ["FoundationProvider"]
      107 DUPTABLE                         R8 K24 [{"colorMode", "device"}]
      108 GETUPVAL                         R9 12
      109 GETTABLEKS                       R9 R9 K25 ["Enums"]
      111 GETTABLEKS                       R9 R9 K26 ["ColorMode"]
      113 GETTABLEKS                       R9 R9 K27 ["Light"]
      115 SETTABLEKS                       R9 R8 K22 ["colorMode"]
      117 GETUPVAL                         R9 12
      118 GETTABLEKS                       R9 R9 K25 ["Enums"]
      120 GETTABLEKS                       R9 R9 K28 ["Device"]
      122 GETTABLEKS                       R9 R9 K29 ["Desktop"]
      124 SETTABLEKS                       R9 R8 K23 ["device"]
      126 MOVE                             R9 R3
      127 CALL                             R6 3 -1
      128 NAMECALL                         R4 R4 K20 ["render"]
      130 CALL                             R4 -1 0
      131 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 NAMECALL                         R0 R0 K0 ["unmount"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K1 ["Destroy"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["Enabled"]
        3 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["Active"]
        3 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R5 0
        1 JUMPIFNOT                        R5 ; [+10]
        2 JUMPIFNOTEQKS                    R3 K0 ["callout"] ; [+5]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K0 ["callout"]
        7 JUMP                             ; [+5]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K1 ["tag"]
       11 JUMP                             ; [+1]
       12 LOADNIL                          R4
       13 GETIMPORT                        R5 K4 [Instance.new]
       15 LOADK                            R6 K5 ["BillboardGui"]
       16 CALL                             R5 1 1
       17 GETUPVAL                         R7 0
       18 JUMPIFNOT                        R7 ; [+6]
       19 JUMPIFNOTEQKS                    R3 K0 ["callout"] ; [+5]
       21 NEWCLOSURE                       R6 P0
       22 CAPTURE                          VAL R5
       23 CAPTURE                          UPVAL U2
       24 JUMP                             ; [+1]
       25 LOADNIL                          R6
       26 LOADK                            R7 K6 ["Billboard"]
       27 SETTABLEKS                       R7 R5 K7 ["Name"]
       29 SETTABLEKS                       R1 R5 K8 ["Adornee"]
       31 GETUPVAL                         R7 2
       32 SETTABLEKS                       R7 R5 K9 ["Size"]
       34 GETUPVAL                         R8 0
       35 JUMPIFNOT                        R8 ; [+3]
       36 GETTABLEKS                       R7 R4 K10 ["sizeOffset"]
       38 JUMP                             ; [+1]
       39 GETUPVAL                         R7 3
       40 SETTABLEKS                       R7 R5 K11 ["SizeOffset"]
       42 LOADB                            R7 1
       43 SETTABLEKS                       R7 R5 K12 ["AlwaysOnTop"]
       45 LOADB                            R7 0
       46 SETTABLEKS                       R7 R5 K13 ["Enabled"]
       48 LOADB                            R7 0
       49 SETTABLEKS                       R7 R5 K14 ["Active"]
       51 SETTABLEKS                       R0 R5 K15 ["Parent"]
       53 MOVE                             R7 R5
       54 GETUPVAL                         R8 4
       55 CALL                             R8 0 1
       56 JUMPIFNOT                        R8 ; [+5]
       57 GETIMPORT                        R8 K19 [Enum.ZIndexBehavior.Sibling]
       59 SETTABLEKS                       R8 R5 K17 ["ZIndexBehavior"]
       61 JUMP                             ; [+61]
       62 GETIMPORT                        R8 K4 [Instance.new]
       64 LOADK                            R9 K20 ["Frame"]
       65 CALL                             R8 1 1
       66 LOADK                            R9 K21 ["Mount"]
       67 SETTABLEKS                       R9 R8 K7 ["Name"]
       69 LOADN                            R9 1
       70 SETTABLEKS                       R9 R8 K22 ["BackgroundTransparency"]
       72 GETIMPORT                        R9 K25 [Enum.AutomaticSize.XY]
       74 SETTABLEKS                       R9 R8 K23 ["AutomaticSize"]
       76 GETIMPORT                        R9 K28 [UDim2.fromOffset]
       78 LOADN                            R10 0
       79 LOADN                            R11 0
       80 CALL                             R9 2 1
       81 SETTABLEKS                       R9 R8 K9 ["Size"]
       83 GETUPVAL                         R10 0
       84 JUMPIFNOT                        R10 ; [+3]
       85 GETTABLEKS                       R9 R4 K29 ["anchorPoint"]
       87 JUMP                             ; [+5]
       88 GETIMPORT                        R9 K31 [Vector2.new]
       90 LOADN                            R10 0
       91 LOADN                            R11 1
       92 CALL                             R9 2 1
       93 SETTABLEKS                       R9 R8 K32 ["AnchorPoint"]
       95 GETUPVAL                         R10 0
       96 JUMPIFNOT                        R10 ; [+3]
       97 GETTABLEKS                       R9 R4 K33 ["position"]
       99 JUMP                             ; [+5]
      100 GETIMPORT                        R9 K35 [UDim2.fromScale]
      102 LOADN                            R10 0
      103 LOADN                            R11 1
      104 CALL                             R9 2 1
      105 SETTABLEKS                       R9 R8 K36 ["Position"]
      107 SETTABLEKS                       R5 R8 K15 ["Parent"]
      109 GETUPVAL                         R9 0
      110 JUMPIFNOT                        R9 ; [+11]
      111 JUMPIFNOT                        R6 ; [+10]
      112 LOADK                            R11 K37 ["AbsoluteSize"]
      113 NAMECALL                         R9 R8 K38 ["GetPropertyChangedSignal"]
      115 CALL                             R9 2 1
      116 NEWCLOSURE                       R11 P1
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R8
      119 NAMECALL                         R9 R9 K39 ["Connect"]
      121 CALL                             R9 2 0
      122 MOVE                             R7 R8
      123 GETUPVAL                         R8 5
      124 GETTABLEKS                       R8 R8 K40 ["createRoot"]
      126 MOVE                             R9 R7
      127 CALL                             R8 1 1
      128 LOADB                            R9 0
      129 NEWCLOSURE                       R10 P2
      130 CAPTURE                          REF R9
      131 CAPTURE                          UPVAL U0
      132 CAPTURE                          VAL R3
      133 CAPTURE                          UPVAL U6
      134 CAPTURE                          UPVAL U7
      135 CAPTURE                          UPVAL U8
      136 CAPTURE                          VAL R2
      137 CAPTURE                          UPVAL U4
      138 CAPTURE                          VAL R8
      139 CAPTURE                          UPVAL U9
      140 CAPTURE                          VAL R4
      141 CAPTURE                          VAL R6
      142 CAPTURE                          UPVAL U10
      143 NEWCLOSURE                       R11 P3
      144 CAPTURE                          REF R9
      145 CAPTURE                          VAL R8
      146 CAPTURE                          VAL R5
      147 DUPTABLE                         R12 K46 [{"billboardGui", "setEnabled", "setActive", "render", "destroy"}]
      148 SETTABLEKS                       R5 R12 K41 ["billboardGui"]
      150 NEWCLOSURE                       R13 P4
      151 CAPTURE                          VAL R5
      152 SETTABLEKS                       R13 R12 K42 ["setEnabled"]
      154 NEWCLOSURE                       R13 P5
      155 CAPTURE                          VAL R5
      156 SETTABLEKS                       R13 R12 K43 ["setActive"]
      158 SETTABLEKS                       R10 R12 K44 ["render"]
      160 SETTABLEKS                       R11 R12 K45 ["destroy"]
      162 CLOSEUPVALS                      R9
      163 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoadingSkeleton3D"]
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
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactRoblox"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["StatusCallout"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K11 ["StatusLabel_DEPRECATED"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K12 ["Types"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K13 ["Flags"]
       47 GETTABLEKS                       R8 R8 K14 ["getFFlagLoadingSkeleton3DActionTooltips"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K5 [require]
       52 GETTABLEKS                       R9 R0 K13 ["Flags"]
       54 GETTABLEKS                       R9 R9 K15 ["getFFlagLoadingSkeleton3DStatusCallout"]
       56 CALL                             R8 1 1
       57 MOVE                             R9 R8
       58 CALL                             R9 0 1
       59 GETIMPORT                        R10 K18 [UDim2.fromOffset]
       61 LOADN                            R11 320
       62 LOADN                            R12 720
       63 CALL                             R10 2 1
       64 GETIMPORT                        R11 K21 [Vector2.new]
       66 LOADK                            R12 K22 [0.5]
       67 LOADK                            R13 K22 [0.5]
       68 CALL                             R11 2 1
       69 DUPTABLE                         R12 K25 [{"tag", "callout"}]
       70 DUPTABLE                         R13 K29 [{"sizeOffset", "anchorPoint", "position"}]
       71 GETIMPORT                        R14 K21 [Vector2.new]
       73 LOADK                            R15 K22 [0.5]
       74 LOADK                            R16 K22 [0.5]
       75 CALL                             R14 2 1
       76 SETTABLEKS                       R14 R13 K26 ["sizeOffset"]
       78 GETIMPORT                        R14 K21 [Vector2.new]
       80 LOADN                            R15 0
       81 LOADN                            R16 1
       82 CALL                             R14 2 1
       83 SETTABLEKS                       R14 R13 K27 ["anchorPoint"]
       85 GETIMPORT                        R14 K31 [UDim2.fromScale]
       87 LOADN                            R15 0
       88 LOADN                            R16 1
       89 CALL                             R14 2 1
       90 SETTABLEKS                       R14 R13 K28 ["position"]
       92 SETTABLEKS                       R13 R12 K23 ["tag"]
       94 DUPTABLE                         R13 K29 [{"sizeOffset", "anchorPoint", "position"}]
       95 GETIMPORT                        R14 K21 [Vector2.new]
       97 LOADN                            R15 0
       98 LOADK                            R16 K32 [-0.5]
       99 CALL                             R14 2 1
      100 SETTABLEKS                       R14 R13 K26 ["sizeOffset"]
      102 GETIMPORT                        R14 K21 [Vector2.new]
      104 LOADK                            R15 K22 [0.5]
      105 LOADN                            R16 0
      106 CALL                             R14 2 1
      107 SETTABLEKS                       R14 R13 K27 ["anchorPoint"]
      109 GETIMPORT                        R14 K31 [UDim2.fromScale]
      111 LOADK                            R15 K22 [0.5]
      112 LOADN                            R16 0
      113 CALL                             R14 2 1
      114 SETTABLEKS                       R14 R13 K28 ["position"]
      116 SETTABLEKS                       R13 R12 K24 ["callout"]
      118 DUPCLOSURE                       R13 K33 [PROTO_0]
      119 CAPTURE                          VAL R2
      120 CAPTURE                          VAL R1
      121 CAPTURE                          VAL R9
      122 DUPCLOSURE                       R14 K34 [PROTO_7]
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R12
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R11
      127 CAPTURE                          VAL R7
      128 CAPTURE                          VAL R3
      129 CAPTURE                          VAL R2
      130 CAPTURE                          VAL R4
      131 CAPTURE                          VAL R5
      132 CAPTURE                          VAL R13
      133 CAPTURE                          VAL R1
      134 RETURN                           R14 1
