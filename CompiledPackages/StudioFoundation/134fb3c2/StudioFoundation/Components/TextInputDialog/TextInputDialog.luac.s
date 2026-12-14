PROTO_0:
        0 GETIMPORT                        R1 K2 [table.create]
        2 LENGTH                           R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R8 R6 K4 ["text"]
       10 ORK                              R7 R8 K3 [""]
       11 SETTABLE                         R7 R1 R5
       12 FORGLOOP                         R2 2 ; [-5]
       14 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K2 [table.create]
        3 LENGTH                           R3 R1
        4 CALL                             R2 1 1
        5 MOVE                             R0 R2
        6 MOVE                             R2 R1
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLEKS                       R8 R6 K4 ["text"]
       12 ORK                              R7 R8 K3 [""]
       13 SETTABLE                         R7 R0 R5
       14 FORGLOOP                         R2 2 ; [-5]
       16 RETURN                           R0 1

PROTO_2:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETUPVAL                         R3 1
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSubmit"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onCancel"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onCancel"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["uri"]
        2 GETTABLEKS                       R2 R0 K1 ["inputs"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["useState"]
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R2
        9 CALL                             R3 1 2
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       13 NEWCLOSURE                       R6 P1
       14 CAPTURE                          VAL R4
       15 NEWTABLE                         R7 0 0
       17 CALL                             R5 2 1
       18 NEWTABLE                         R6 0 0
       20 MOVE                             R7 R2
       21 LOADNIL                          R8
       22 LOADNIL                          R9
       23 FORGPREP                         R7
       24 LOADK                            R12 K4 ["Input%*"]
       25 MOVE                             R14 R10
       26 NAMECALL                         R12 R12 K5 ["format"]
       28 CALL                             R12 2 1
       29 GETUPVAL                         R13 1
       30 GETUPVAL                         R14 2
       31 GETTABLEKS                       R14 R14 K6 ["TextInput"]
       33 DUPTABLE                         R15 K16 [{"LayoutOrder", "text", "placeholder", "label", "hint", "hasError", "width", "onChanged", "testId"}]
       34 SETTABLEKS                       R10 R15 K7 ["LayoutOrder"]
       36 GETTABLE                         R17 R3 R10
       37 ORK                              R16 R17 K17 [""]
       38 SETTABLEKS                       R16 R15 K8 ["text"]
       40 GETTABLEKS                       R16 R11 K9 ["placeholder"]
       42 SETTABLEKS                       R16 R15 K9 ["placeholder"]
       44 GETTABLEKS                       R17 R11 K10 ["label"]
       46 ORK                              R16 R17 K17 [""]
       47 SETTABLEKS                       R16 R15 K10 ["label"]
       49 GETTABLEKS                       R16 R11 K18 ["error"]
       51 SETTABLEKS                       R16 R15 K11 ["hint"]
       53 LOADB                            R16 0
       54 GETTABLEKS                       R17 R11 K18 ["error"]
       56 JUMPIFEQKNIL                     R17 ; [+7]
       58 GETTABLEKS                       R17 R11 K18 ["error"]
       60 JUMPIFNOTEQKS                    R17 K17 [""] ; [+2]
       62 LOADB                            R16 0 +1
       63 LOADB                            R16 1
       64 SETTABLEKS                       R16 R15 K12 ["hasError"]
       66 GETIMPORT                        R16 K21 [UDim.new]
       68 LOADN                            R17 1
       69 LOADN                            R18 0
       70 CALL                             R16 2 1
       71 SETTABLEKS                       R16 R15 K13 ["width"]
       73 NEWCLOSURE                       R16 P2
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R10
       76 SETTABLEKS                       R16 R15 K14 ["onChanged"]
       78 LOADK                            R16 K22 ["--text-input-dialog-input-%*"]
       79 MOVE                             R18 R10
       80 NAMECALL                         R16 R16 K5 ["format"]
       82 CALL                             R16 2 1
       83 SETTABLEKS                       R16 R15 K15 ["testId"]
       85 CALL                             R13 2 1
       86 SETTABLE                         R13 R6 R12
       87 FORGLOOP                         R7 2 ; [-64]
       89 GETUPVAL                         R7 1
       90 GETUPVAL                         R8 3
       91 DUPTABLE                         R9 K33 [{[1], ["type"] = "Default", ["title"], ["windowTitle"], ["description"], ["modal"] = True, ["width"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
       92 SETTABLEKS                       R1 R9 K0 ["uri"]
       94 GETTABLEKS                       R10 R0 K25 ["title"]
       96 SETTABLEKS                       R10 R9 K25 ["title"]
       98 GETTABLEKS                       R10 R0 K26 ["windowTitle"]
      100 SETTABLEKS                       R10 R9 K26 ["windowTitle"]
      102 GETTABLEKS                       R10 R0 K27 ["description"]
      104 SETTABLEKS                       R10 R9 K27 ["description"]
      106 GETTABLEKS                       R10 R0 K13 ["width"]
      108 SETTABLEKS                       R10 R9 K13 ["width"]
      110 DUPTABLE                         R10 K35 [{"uri", "text", "onActivated"}]
      111 GETUPVAL                         R11 4
      112 GETTABLEKS                       R11 R11 K36 ["child"]
      114 MOVE                             R12 R1
      115 LOADK                            R13 K37 ["Submit"]
      116 CALL                             R11 2 1
      117 SETTABLEKS                       R11 R10 K0 ["uri"]
      119 GETTABLEKS                       R11 R0 K38 ["submitText"]
      121 SETTABLEKS                       R11 R10 K8 ["text"]
      123 NEWCLOSURE                       R11 P3
      124 CAPTURE                          VAL R0
      125 CAPTURE                          VAL R3
      126 SETTABLEKS                       R11 R10 K34 ["onActivated"]
      128 SETTABLEKS                       R10 R9 K30 ["primaryAction"]
      130 DUPTABLE                         R10 K35 [{"uri", "text", "onActivated"}]
      131 GETUPVAL                         R11 4
      132 GETTABLEKS                       R11 R11 K36 ["child"]
      134 MOVE                             R12 R1
      135 LOADK                            R13 K39 ["Cancel"]
      136 CALL                             R11 2 1
      137 SETTABLEKS                       R11 R10 K0 ["uri"]
      139 GETTABLEKS                       R11 R0 K40 ["cancelText"]
      141 SETTABLEKS                       R11 R10 K8 ["text"]
      143 NEWCLOSURE                       R11 P4
      144 CAPTURE                          VAL R0
      145 CAPTURE                          VAL R3
      146 SETTABLEKS                       R11 R10 K34 ["onActivated"]
      148 SETTABLEKS                       R10 R9 K31 ["secondaryAction"]
      150 DUPTABLE                         R10 K42 [{"uri", "onClose"}]
      151 GETUPVAL                         R11 4
      152 GETTABLEKS                       R11 R11 K36 ["child"]
      154 MOVE                             R12 R1
      155 LOADK                            R13 K43 ["Escape"]
      156 CALL                             R11 2 1
      157 SETTABLEKS                       R11 R10 K0 ["uri"]
      159 NEWCLOSURE                       R11 P5
      160 CAPTURE                          VAL R0
      161 CAPTURE                          VAL R3
      162 SETTABLEKS                       R11 R10 K41 ["onClose"]
      164 SETTABLEKS                       R10 R9 K32 ["escapeAction"]
      166 MOVE                             R10 R6
      167 CALL                             R7 3 -1
      168 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StudioFoundation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R0 K7 ["Components"]
       13 GETTABLEKS                       R3 R3 K8 ["Dialog"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K6 [require]
       18 GETTABLEKS                       R4 R1 K9 ["Foundation"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R1 K10 ["React"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R0 K11 ["Util"]
       30 GETTABLEKS                       R6 R6 K12 ["StudioUri"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R6 R4 K13 ["createElement"]
       35 DUPCLOSURE                       R7 K14 [PROTO_0]
       36 DUPCLOSURE                       R8 K15 [PROTO_8]
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R6
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R5
       42 GETTABLEKS                       R9 R4 K16 ["memo"]
       44 MOVE                             R10 R8
       45 CALL                             R9 1 -1
       46 RETURN                           R9 -1
