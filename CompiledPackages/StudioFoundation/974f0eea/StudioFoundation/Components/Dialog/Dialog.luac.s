PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createSignal"]
        3 GETIMPORT                        R1 K3 [Vector2.new]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 CALL                             R1 2 -1
        8 CALL                             R0 -1 -1
        9 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 GETTABLEKS                       R5 R0 K0 ["resizable"]
        7 JUMPIFNOT                        R5 ; [+8]
        8 GETTABLEKS                       R5 R0 K1 ["minSize"]
       10 JUMPIFNOT                        R5 ; [+5]
       11 GETTABLEKS                       R4 R0 K1 ["minSize"]
       13 GETTABLEKS                       R4 R4 K2 ["X"]
       15 JUMP                             ; [+3]
       16 GETTABLEKS                       R5 R0 K4 ["width"]
       18 ORK                              R4 R5 K3 [350]
       19 GETTABLEKS                       R6 R0 K0 ["resizable"]
       21 JUMPIFNOT                        R6 ; [+8]
       22 GETTABLEKS                       R6 R0 K1 ["minSize"]
       24 JUMPIFNOT                        R6 ; [+5]
       25 GETTABLEKS                       R5 R0 K1 ["minSize"]
       27 GETTABLEKS                       R5 R5 K5 ["Y"]
       29 JUMP                             ; [+1]
       30 LOADN                            R5 102
       31 GETUPVAL                         R6 1
       32 JUMPIFNOT                        R6 ; [+37]
       33 GETUPVAL                         R6 2
       34 GETTABLEKS                       R6 R6 K6 ["useState"]
       36 GETIMPORT                        R7 K9 [Vector2.new]
       38 MOVE                             R8 R4
       39 MOVE                             R9 R5
       40 CALL                             R7 2 -1
       41 CALL                             R6 -1 1
       42 GETUPVAL                         R7 2
       43 GETTABLEKS                       R7 R7 K10 ["useMemo"]
       45 NEWCLOSURE                       R8 P0
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          VAL R6
       48 NEWTABLE                         R9 0 1
       50 MOVE                             R10 R6
       51 SETLIST                          R9 R10 1 [1]
       53 CALL                             R7 2 2
       54 MOVE                             R2 R7
       55 MOVE                             R3 R8
       56 GETUPVAL                         R7 2
       57 GETTABLEKS                       R7 R7 K11 ["useEffect"]
       59 NEWCLOSURE                       R8 P1
       60 CAPTURE                          REF R3
       61 CAPTURE                          VAL R6
       62 NEWTABLE                         R9 0 2
       64 MOVE                             R10 R6
       65 MOVE                             R11 R3
       66 SETLIST                          R9 R10 2 [1]
       68 CALL                             R7 2 0
       69 JUMP                             ; [+16]
       70 GETUPVAL                         R6 2
       71 GETTABLEKS                       R6 R6 K10 ["useMemo"]
       73 NEWCLOSURE                       R7 P2
       74 CAPTURE                          UPVAL U3
       75 CAPTURE                          VAL R4
       76 CAPTURE                          VAL R5
       77 NEWTABLE                         R8 0 2
       79 MOVE                             R9 R4
       80 MOVE                             R10 R5
       81 SETLIST                          R8 R9 2 [1]
       83 CALL                             R6 2 2
       84 MOVE                             R2 R6
       85 MOVE                             R3 R7
       86 GETUPVAL                         R6 2
       87 GETTABLEKS                       R6 R6 K12 ["useCallback"]
       89 NEWCLOSURE                       R7 P3
       90 CAPTURE                          REF R3
       91 NEWTABLE                         R8 0 1
       93 MOVE                             R9 R3
       94 SETLIST                          R8 R9 1 [1]
       96 CALL                             R6 2 1
       97 GETUPVAL                         R7 4
       98 GETUPVAL                         R8 5
       99 DUPTABLE                         R9 K20 [{"uri", "dmId", "getSize", "onClose", "modal", "toolDialog", "windowTitle", "resizable", "minSize"}]
      100 GETTABLEKS                       R10 R0 K13 ["uri"]
      102 SETTABLEKS                       R10 R9 K13 ["uri"]
      104 GETTABLEKS                       R10 R0 K14 ["dmId"]
      106 SETTABLEKS                       R10 R9 K14 ["dmId"]
      108 SETTABLEKS                       R2 R9 K15 ["getSize"]
      110 GETTABLEKS                       R11 R1 K21 ["escapeAction"]
      112 JUMPIFNOT                        R11 ; [+5]
      113 GETTABLEKS                       R10 R1 K21 ["escapeAction"]
      115 GETTABLEKS                       R10 R10 K16 ["onClose"]
      117 JUMP                             ; [+1]
      118 LOADNIL                          R10
      119 SETTABLEKS                       R10 R9 K16 ["onClose"]
      121 GETTABLEKS                       R10 R0 K17 ["modal"]
      123 SETTABLEKS                       R10 R9 K17 ["modal"]
      125 GETTABLEKS                       R10 R0 K18 ["toolDialog"]
      127 SETTABLEKS                       R10 R9 K18 ["toolDialog"]
      129 GETTABLEKS                       R10 R0 K19 ["windowTitle"]
      131 SETTABLEKS                       R10 R9 K19 ["windowTitle"]
      133 GETTABLEKS                       R10 R0 K0 ["resizable"]
      135 SETTABLEKS                       R10 R9 K0 ["resizable"]
      137 GETTABLEKS                       R10 R0 K1 ["minSize"]
      139 SETTABLEKS                       R10 R9 K1 ["minSize"]
      141 DUPTABLE                         R10 K23 [{"DialogView"}]
      142 GETUPVAL                         R11 4
      143 GETUPVAL                         R12 6
      144 DUPTABLE                         R13 K36 [{"type", "title", "description", "image", "showIndeterminateProgressIndicator", "primaryAction", "secondaryAction", "tertiaryAction", "width", "resizable", "isContentFullBleed", "tertiaryActionVariant", "footerContent", "onAbsoluteSizeChanged"}]
      145 GETTABLEKS                       R14 R0 K24 ["type"]
      147 SETTABLEKS                       R14 R13 K24 ["type"]
      149 GETTABLEKS                       R14 R0 K25 ["title"]
      151 SETTABLEKS                       R14 R13 K25 ["title"]
      153 GETTABLEKS                       R14 R0 K26 ["description"]
      155 SETTABLEKS                       R14 R13 K26 ["description"]
      157 GETTABLEKS                       R14 R0 K27 ["image"]
      159 SETTABLEKS                       R14 R13 K27 ["image"]
      161 GETTABLEKS                       R14 R0 K28 ["showIndeterminateProgressIndicator"]
      163 SETTABLEKS                       R14 R13 K28 ["showIndeterminateProgressIndicator"]
      165 GETTABLEKS                       R14 R1 K29 ["primaryAction"]
      167 SETTABLEKS                       R14 R13 K29 ["primaryAction"]
      169 GETTABLEKS                       R14 R1 K30 ["secondaryAction"]
      171 SETTABLEKS                       R14 R13 K30 ["secondaryAction"]
      173 GETTABLEKS                       R14 R1 K31 ["tertiaryAction"]
      175 SETTABLEKS                       R14 R13 K31 ["tertiaryAction"]
      177 GETTABLEKS                       R14 R0 K4 ["width"]
      179 SETTABLEKS                       R14 R13 K4 ["width"]
      181 GETTABLEKS                       R14 R0 K0 ["resizable"]
      183 SETTABLEKS                       R14 R13 K0 ["resizable"]
      185 GETTABLEKS                       R14 R0 K32 ["isContentFullBleed"]
      187 SETTABLEKS                       R14 R13 K32 ["isContentFullBleed"]
      189 GETTABLEKS                       R14 R0 K33 ["tertiaryActionVariant"]
      191 SETTABLEKS                       R14 R13 K33 ["tertiaryActionVariant"]
      193 GETUPVAL                         R15 7
      194 JUMPIFNOT                        R15 ; [+3]
      195 GETTABLEKS                       R14 R0 K34 ["footerContent"]
      197 JUMP                             ; [+1]
      198 LOADNIL                          R14
      199 SETTABLEKS                       R14 R13 K34 ["footerContent"]
      201 SETTABLEKS                       R6 R13 K35 ["onAbsoluteSizeChanged"]
      203 GETTABLEKS                       R14 R0 K37 ["children"]
      205 CALL                             R11 3 1
      206 SETTABLEKS                       R11 R10 K22 ["DialogView"]
      208 CALL                             R7 3 -1
      209 CLOSEUPVALS                      R3
      210 RETURN                           R7 -1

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
       15 GETTABLEKS                       R3 R3 K9 ["DialogPanel"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R0 K7 ["Components"]
       22 GETTABLEKS                       R4 R4 K8 ["Dialog"]
       24 GETTABLEKS                       R4 R4 K10 ["DialogView"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K6 [require]
       29 GETTABLEKS                       R5 R1 K11 ["Foundation"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K6 [require]
       34 GETTABLEKS                       R6 R1 K12 ["React"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K6 [require]
       39 GETTABLEKS                       R7 R1 K13 ["Signals"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R0 K14 ["Types"]
       46 CALL                             R7 1 1
       47 GETIMPORT                        R8 K6 [require]
       49 GETTABLEKS                       R9 R0 K7 ["Components"]
       51 GETTABLEKS                       R9 R9 K8 ["Dialog"]
       53 GETTABLEKS                       R9 R9 K15 ["useDialogTelemetry"]
       55 CALL                             R8 1 1
       56 GETIMPORT                        R9 K6 [require]
       58 GETTABLEKS                       R10 R0 K16 ["SharedFlags"]
       60 GETTABLEKS                       R10 R10 K17 ["getFFlagStudioFoundationDialogWidthRenderFix"]
       62 CALL                             R9 1 1
       63 CALL                             R9 0 1
       64 GETIMPORT                        R10 K6 [require]
       66 GETTABLEKS                       R11 R0 K16 ["SharedFlags"]
       68 GETTABLEKS                       R11 R11 K18 ["getFFlagStudioFoundationDialogFooterContent"]
       70 CALL                             R10 1 1
       71 CALL                             R10 0 1
       72 GETTABLEKS                       R11 R5 K19 ["createElement"]
       74 DUPCLOSURE                       R12 K20 [PROTO_4]
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R5
       78 CAPTURE                          VAL R6
       79 CAPTURE                          VAL R11
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R10
       83 GETTABLEKS                       R13 R5 K21 ["memo"]
       85 MOVE                             R14 R12
       86 CALL                             R13 1 -1
       87 RETURN                           R13 -1
