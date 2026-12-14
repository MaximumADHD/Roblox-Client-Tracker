PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onRemove"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["images"]
        2 LENGTH                           R1 R2
        3 LOADB                            R2 1
        4 LOADN                            R3 0
        5 JUMPIFLT                         R3 R1 ; [+7]
        7 GETTABLEKS                       R3 R0 K1 ["isLoading"]
        9 JUMPIFEQKB                       R3 TRUE ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 JUMPIF                           R2 ; [+6]
       14 GETTABLEKS                       R3 R0 K2 ["errorMessage"]
       16 JUMPIFNOTEQKNIL                  R3 ; [+3]
       18 LOADNIL                          R3
       19 RETURN                           R3 1
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K3 ["createNextOrder"]
       23 CALL                             R3 0 1
       24 GETTABLEKS                       R4 R0 K4 ["thumbnailSize"]
       26 JUMPIF                           R4 ; [+1]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R5 R0 K5 ["testId"]
       30 NEWTABLE                         R6 1 0
       32 GETTABLEKS                       R7 R0 K0 ["images"]
       34 LOADNIL                          R8
       35 LOADNIL                          R9
       36 FORGPREP                         R7
       37 LOADK                            R12 K6 ["Image%*"]
       38 MOVE                             R14 R10
       39 NAMECALL                         R12 R12 K7 ["format"]
       41 CALL                             R12 2 1
       42 GETUPVAL                         R13 2
       43 GETTABLEKS                       R13 R13 K8 ["createElement"]
       45 GETUPVAL                         R14 3
       46 DUPTABLE                         R15 K14 [{"image", "onRemove", "isEnabled", "size", "testId", "LayoutOrder"}]
       47 SETTABLEKS                       R11 R15 K9 ["image"]
       49 NEWCLOSURE                       R16 P0
       50 CAPTURE                          VAL R0
       51 CAPTURE                          VAL R10
       52 SETTABLEKS                       R16 R15 K10 ["onRemove"]
       54 GETTABLEKS                       R17 R0 K15 ["isDisabled"]
       56 NOT                              R16 R17
       57 SETTABLEKS                       R16 R15 K11 ["isEnabled"]
       59 SETTABLEKS                       R4 R15 K12 ["size"]
       61 JUMPIFNOT                        R5 ; [+7]
       62 LOADK                            R16 K16 ["%*%*"]
       63 MOVE                             R18 R5
       64 MOVE                             R19 R10
       65 NAMECALL                         R16 R16 K7 ["format"]
       67 CALL                             R16 3 1
       68 JUMP                             ; [+1]
       69 LOADNIL                          R16
       70 SETTABLEKS                       R16 R15 K5 ["testId"]
       72 SETTABLEKS                       R10 R15 K13 ["LayoutOrder"]
       74 CALL                             R13 2 1
       75 SETTABLE                         R13 R6 R12
       76 FORGLOOP                         R7 2 ; [-40]
       78 GETTABLEKS                       R7 R0 K1 ["isLoading"]
       80 JUMPIFNOT                        R7 ; [+23]
       81 GETUPVAL                         R7 2
       82 GETTABLEKS                       R7 R7 K8 ["createElement"]
       84 GETUPVAL                         R8 3
       85 DUPTABLE                         R9 K18 [{["isLoading"] = True, ["size"], ["testId"], ["LayoutOrder"]}]
       86 SETTABLEKS                       R4 R9 K12 ["size"]
       88 JUMPIFNOT                        R5 ; [+6]
       89 LOADK                            R10 K19 ["%*Loading"]
       90 MOVE                             R12 R5
       91 NAMECALL                         R10 R10 K7 ["format"]
       93 CALL                             R10 2 1
       94 JUMP                             ; [+1]
       95 LOADNIL                          R10
       96 SETTABLEKS                       R10 R9 K5 ["testId"]
       98 ADDK                             R10 R1 K20 [1]
       99 SETTABLEKS                       R10 R9 K13 ["LayoutOrder"]
      101 CALL                             R7 2 1
      102 SETTABLEKS                       R7 R6 K21 ["Loading"]
      104 GETUPVAL                         R7 2
      105 GETTABLEKS                       R7 R7 K8 ["createElement"]
      107 GETUPVAL                         R8 4
      108 GETTABLEKS                       R8 R8 K22 ["View"]
      110 DUPTABLE                         R9 K25 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      111 GETTABLEKS                       R10 R0 K13 ["LayoutOrder"]
      113 SETTABLEKS                       R10 R9 K13 ["LayoutOrder"]
      115 DUPTABLE                         R10 K28 [{"Thumbnails", "Error"}]
      116 JUMPIFNOT                        R2 ; [+14]
      117 GETUPVAL                         R11 2
      118 GETTABLEKS                       R11 R11 K8 ["createElement"]
      120 GETUPVAL                         R12 4
      121 GETTABLEKS                       R12 R12 K22 ["View"]
      123 DUPTABLE                         R13 K30 [{["tag"] = "row gap-xsmall size-full-0 auto-y", ["LayoutOrder"]}]
      124 MOVE                             R14 R3
      125 CALL                             R14 0 1
      126 SETTABLEKS                       R14 R13 K13 ["LayoutOrder"]
      128 MOVE                             R14 R6
      129 CALL                             R11 3 1
      130 JUMP                             ; [+1]
      131 LOADNIL                          R11
      132 SETTABLEKS                       R11 R10 K26 ["Thumbnails"]
      134 GETTABLEKS                       R12 R0 K2 ["errorMessage"]
      136 JUMPIFNOT                        R12 ; [+27]
      137 GETUPVAL                         R11 2
      138 GETTABLEKS                       R11 R11 K8 ["createElement"]
      140 GETUPVAL                         R12 4
      141 GETTABLEKS                       R12 R12 K31 ["Text"]
      143 DUPTABLE                         R13 K33 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["testId"], ["LayoutOrder"]}]
      144 GETTABLEKS                       R14 R0 K2 ["errorMessage"]
      146 SETTABLEKS                       R14 R13 K31 ["Text"]
      148 JUMPIFNOT                        R5 ; [+6]
      149 LOADK                            R14 K34 ["%*Error"]
      150 MOVE                             R16 R5
      151 NAMECALL                         R14 R14 K7 ["format"]
      153 CALL                             R14 2 1
      154 JUMP                             ; [+1]
      155 LOADNIL                          R14
      156 SETTABLEKS                       R14 R13 K5 ["testId"]
      158 MOVE                             R14 R3
      159 CALL                             R14 0 1
      160 SETTABLEKS                       R14 R13 K13 ["LayoutOrder"]
      162 CALL                             R11 2 1
      163 JUMP                             ; [+1]
      164 LOADNIL                          R11
      165 SETTABLEKS                       R11 R10 K27 ["Error"]
      167 CALL                             R7 3 -1
      168 RETURN                           R7 -1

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
       24 GETIMPORT                        R5 K6 [require]
       26 GETIMPORT                        R6 K1 [script]
       28 GETTABLEKS                       R6 R6 K10 ["ImageAttachmentThumbnail"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K13 [UDim2.fromOffset]
       33 LOADN                            R7 60
       34 LOADN                            R8 40
       35 CALL                             R6 2 1
       36 DUPCLOSURE                       R7 K14 [PROTO_1]
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R6
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R2
       42 GETTABLEKS                       R8 R3 K15 ["memo"]
       44 MOVE                             R9 R7
       45 CALL                             R8 1 -1
       46 RETURN                           R8 -1
