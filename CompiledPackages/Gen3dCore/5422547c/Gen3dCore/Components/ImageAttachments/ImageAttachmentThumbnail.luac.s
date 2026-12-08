PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Enums"]
        5 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        7 GETTABLEKS                       R3 R3 K2 ["Hover"]
        9 JUMPIFEQ                         R0 R3 ; [+12]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K0 ["Enums"]
       14 GETTABLEKS                       R3 R3 K1 ["ControlState"]
       16 GETTABLEKS                       R3 R3 K3 ["Pressed"]
       18 JUMPIFEQ                         R0 R3 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 2
        5 LOADB                            R3 0
        6 GETTABLEKS                       R4 R0 K1 ["onRemove"]
        8 JUMPIFEQKNIL                     R4 ; [+9]
       10 LOADB                            R3 0
       11 GETTABLEKS                       R4 R0 K2 ["isEnabled"]
       13 JUMPIFEQKB                       R4 FALSE ; [+4]
       15 GETTABLEKS                       R4 R0 K3 ["isLoading"]
       17 NOT                              R3 R4
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K4 ["createNextOrder"]
       21 CALL                             R4 0 1
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K5 ["createElement"]
       25 GETUPVAL                         R6 2
       26 GETTABLEKS                       R6 R6 K6 ["View"]
       28 DUPTABLE                         R7 K13 [{["tag"] = "radius-medium clip", ["onStateChanged"], ["Size"], ["LayoutOrder"], ["testId"]}]
       29 NEWCLOSURE                       R8 P0
       30 CAPTURE                          VAL R2
       31 CAPTURE                          UPVAL U2
       32 SETTABLEKS                       R8 R7 K9 ["onStateChanged"]
       34 GETTABLEKS                       R8 R0 K14 ["size"]
       36 SETTABLEKS                       R8 R7 K10 ["Size"]
       38 GETTABLEKS                       R8 R0 K11 ["LayoutOrder"]
       40 SETTABLEKS                       R8 R7 K11 ["LayoutOrder"]
       42 GETTABLEKS                       R8 R0 K12 ["testId"]
       44 SETTABLEKS                       R8 R7 K12 ["testId"]
       46 DUPTABLE                         R8 K18 [{"Loading", "Image", "Remove"}]
       47 GETTABLEKS                       R9 R0 K3 ["isLoading"]
       49 JUMPIFNOT                        R9 ; [+21]
       50 GETUPVAL                         R9 0
       51 GETTABLEKS                       R9 R9 K5 ["createElement"]
       53 GETUPVAL                         R10 2
       54 GETTABLEKS                       R10 R10 K19 ["Skeleton"]
       56 DUPTABLE                         R11 K23 [{["tag"] = "size-full", ["radius"], ["ZIndex"]}]
       57 GETUPVAL                         R12 2
       58 GETTABLEKS                       R12 R12 K24 ["Enums"]
       60 GETTABLEKS                       R12 R12 K25 ["Radius"]
       62 GETTABLEKS                       R12 R12 K26 ["Medium"]
       64 SETTABLEKS                       R12 R11 K21 ["radius"]
       66 MOVE                             R12 R4
       67 CALL                             R12 0 1
       68 SETTABLEKS                       R12 R11 K22 ["ZIndex"]
       70 CALL                             R9 2 1
       71 SETTABLEKS                       R9 R8 K15 ["Loading"]
       73 GETTABLEKS                       R9 R0 K27 ["image"]
       75 JUMPIFNOT                        R9 ; [+24]
       76 GETTABLEKS                       R10 R0 K3 ["isLoading"]
       78 NOT                              R9 R10
       79 JUMPIFNOT                        R9 ; [+20]
       80 GETUPVAL                         R9 0
       81 GETTABLEKS                       R9 R9 K5 ["createElement"]
       83 GETUPVAL                         R10 2
       84 GETTABLEKS                       R10 R10 K16 ["Image"]
       86 DUPTABLE                         R11 K31 [{["tag"] = "size-full radius-medium", ["ImageContent"], ["ScaleType"], ["ZIndex"]}]
       87 GETTABLEKS                       R12 R0 K27 ["image"]
       89 SETTABLEKS                       R12 R11 K29 ["ImageContent"]
       91 GETIMPORT                        R12 K34 [Enum.ScaleType.Crop]
       93 SETTABLEKS                       R12 R11 K30 ["ScaleType"]
       95 MOVE                             R12 R4
       96 CALL                             R12 0 1
       97 SETTABLEKS                       R12 R11 K22 ["ZIndex"]
       99 CALL                             R9 2 1
      100 SETTABLEKS                       R9 R8 K16 ["Image"]
      102 MOVE                             R9 R1
      103 JUMPIFNOT                        R9 ; [+69]
      104 MOVE                             R9 R3
      105 JUMPIFNOT                        R9 ; [+67]
      106 GETUPVAL                         R9 0
      107 GETTABLEKS                       R9 R9 K5 ["createElement"]
      109 GETUPVAL                         R10 2
      110 GETTABLEKS                       R10 R10 K6 ["View"]
      112 DUPTABLE                         R11 K38 [{["tag"] = "anchor-top-right auto-xy padding-xxsmall radius-small bg-over-media-0", ["onActivated"], ["Position"], ["ZIndex"], ["testId"]}]
      113 GETTABLEKS                       R12 R0 K1 ["onRemove"]
      115 SETTABLEKS                       R12 R11 K36 ["onActivated"]
      117 GETIMPORT                        R12 K41 [UDim2.new]
      119 LOADN                            R13 1
      120 LOADN                            R14 -2
      121 LOADN                            R15 0
      122 LOADN                            R16 2
      123 CALL                             R12 4 1
      124 SETTABLEKS                       R12 R11 K37 ["Position"]
      126 MOVE                             R12 R4
      127 CALL                             R12 0 1
      128 SETTABLEKS                       R12 R11 K22 ["ZIndex"]
      130 GETTABLEKS                       R13 R0 K12 ["testId"]
      132 JUMPIFNOT                        R13 ; [+7]
      133 LOADK                            R12 K42 ["%*Remove"]
      134 GETTABLEKS                       R14 R0 K12 ["testId"]
      136 NAMECALL                         R12 R12 K43 ["format"]
      138 CALL                             R12 2 1
      139 JUMP                             ; [+1]
      140 LOADNIL                          R12
      141 SETTABLEKS                       R12 R11 K12 ["testId"]
      143 DUPTABLE                         R12 K45 [{"Icon"}]
      144 GETUPVAL                         R13 0
      145 GETTABLEKS                       R13 R13 K5 ["createElement"]
      147 GETUPVAL                         R14 2
      148 GETTABLEKS                       R14 R14 K44 ["Icon"]
      150 DUPTABLE                         R15 K47 [{"name", "size"}]
      151 GETUPVAL                         R16 2
      152 GETTABLEKS                       R16 R16 K24 ["Enums"]
      154 GETTABLEKS                       R16 R16 K48 ["IconName"]
      156 GETTABLEKS                       R16 R16 K49 ["X"]
      158 SETTABLEKS                       R16 R15 K46 ["name"]
      160 GETUPVAL                         R16 2
      161 GETTABLEKS                       R16 R16 K24 ["Enums"]
      163 GETTABLEKS                       R16 R16 K50 ["IconSize"]
      165 GETTABLEKS                       R16 R16 K51 ["XSmall"]
      167 SETTABLEKS                       R16 R15 K14 ["size"]
      169 CALL                             R13 2 1
      170 SETTABLEKS                       R13 R12 K44 ["Icon"]
      172 CALL                             R9 3 1
      173 SETTABLEKS                       R9 R8 K17 ["Remove"]
      175 CALL                             R5 3 -1
      176 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ReactUtils"]
       23 CALL                             R4 1 1
       24 DUPCLOSURE                       R5 K10 [PROTO_1]
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R4
       27 CAPTURE                          VAL R2
       28 GETTABLEKS                       R6 R3 K11 ["memo"]
       30 MOVE                             R7 R5
       31 CALL                             R6 1 -1
       32 RETURN                           R6 -1
