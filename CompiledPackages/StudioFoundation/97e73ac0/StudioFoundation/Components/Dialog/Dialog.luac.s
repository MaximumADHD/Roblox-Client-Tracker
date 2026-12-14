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
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_3:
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
       32 GETTABLEKS                       R6 R6 K6 ["useState"]
       34 GETIMPORT                        R7 K9 [Vector2.new]
       36 MOVE                             R8 R4
       37 MOVE                             R9 R5
       38 CALL                             R7 2 -1
       39 CALL                             R6 -1 1
       40 GETUPVAL                         R7 1
       41 GETTABLEKS                       R7 R7 K10 ["useMemo"]
       43 NEWCLOSURE                       R8 P0
       44 CAPTURE                          UPVAL U2
       45 CAPTURE                          VAL R6
       46 NEWTABLE                         R9 0 1
       48 MOVE                             R10 R6
       49 SETLIST                          R9 R10 1 [1]
       51 CALL                             R7 2 2
       52 MOVE                             R2 R7
       53 MOVE                             R3 R8
       54 GETUPVAL                         R7 1
       55 GETTABLEKS                       R7 R7 K11 ["useEffect"]
       57 NEWCLOSURE                       R8 P1
       58 CAPTURE                          REF R3
       59 CAPTURE                          VAL R6
       60 NEWTABLE                         R9 0 2
       62 MOVE                             R10 R6
       63 MOVE                             R11 R3
       64 SETLIST                          R9 R10 2 [1]
       66 CALL                             R7 2 0
       67 GETUPVAL                         R7 1
       68 GETTABLEKS                       R7 R7 K12 ["useCallback"]
       70 NEWCLOSURE                       R8 P2
       71 CAPTURE                          REF R3
       72 NEWTABLE                         R9 0 1
       74 MOVE                             R10 R3
       75 SETLIST                          R9 R10 1 [1]
       77 CALL                             R7 2 1
       78 GETUPVAL                         R8 3
       79 GETUPVAL                         R9 4
       80 DUPTABLE                         R10 K20 [{"uri", "dmId", "getSize", "onClose", "modal", "toolDialog", "windowTitle", "resizable", "minSize"}]
       81 GETTABLEKS                       R11 R0 K13 ["uri"]
       83 SETTABLEKS                       R11 R10 K13 ["uri"]
       85 GETTABLEKS                       R11 R0 K14 ["dmId"]
       87 SETTABLEKS                       R11 R10 K14 ["dmId"]
       89 SETTABLEKS                       R2 R10 K15 ["getSize"]
       91 GETTABLEKS                       R12 R1 K21 ["escapeAction"]
       93 JUMPIFNOT                        R12 ; [+5]
       94 GETTABLEKS                       R11 R1 K21 ["escapeAction"]
       96 GETTABLEKS                       R11 R11 K16 ["onClose"]
       98 JUMP                             ; [+1]
       99 LOADNIL                          R11
      100 SETTABLEKS                       R11 R10 K16 ["onClose"]
      102 GETTABLEKS                       R11 R0 K17 ["modal"]
      104 SETTABLEKS                       R11 R10 K17 ["modal"]
      106 GETTABLEKS                       R11 R0 K18 ["toolDialog"]
      108 SETTABLEKS                       R11 R10 K18 ["toolDialog"]
      110 GETTABLEKS                       R11 R0 K19 ["windowTitle"]
      112 SETTABLEKS                       R11 R10 K19 ["windowTitle"]
      114 GETTABLEKS                       R11 R0 K0 ["resizable"]
      116 SETTABLEKS                       R11 R10 K0 ["resizable"]
      118 GETTABLEKS                       R11 R0 K1 ["minSize"]
      120 SETTABLEKS                       R11 R10 K1 ["minSize"]
      122 DUPTABLE                         R11 K23 [{"DialogView"}]
      123 GETUPVAL                         R12 3
      124 GETUPVAL                         R13 5
      125 DUPTABLE                         R14 K36 [{"type", "title", "description", "image", "showIndeterminateProgressIndicator", "primaryAction", "secondaryAction", "tertiaryAction", "width", "resizable", "isContentFullBleed", "tertiaryActionVariant", "footerContent", "onAbsoluteSizeChanged"}]
      126 GETTABLEKS                       R15 R0 K24 ["type"]
      128 SETTABLEKS                       R15 R14 K24 ["type"]
      130 GETTABLEKS                       R15 R0 K25 ["title"]
      132 SETTABLEKS                       R15 R14 K25 ["title"]
      134 GETTABLEKS                       R15 R0 K26 ["description"]
      136 SETTABLEKS                       R15 R14 K26 ["description"]
      138 GETTABLEKS                       R15 R0 K27 ["image"]
      140 SETTABLEKS                       R15 R14 K27 ["image"]
      142 GETTABLEKS                       R15 R0 K28 ["showIndeterminateProgressIndicator"]
      144 SETTABLEKS                       R15 R14 K28 ["showIndeterminateProgressIndicator"]
      146 GETTABLEKS                       R15 R1 K29 ["primaryAction"]
      148 SETTABLEKS                       R15 R14 K29 ["primaryAction"]
      150 GETTABLEKS                       R15 R1 K30 ["secondaryAction"]
      152 SETTABLEKS                       R15 R14 K30 ["secondaryAction"]
      154 GETTABLEKS                       R15 R1 K31 ["tertiaryAction"]
      156 SETTABLEKS                       R15 R14 K31 ["tertiaryAction"]
      158 GETTABLEKS                       R15 R0 K4 ["width"]
      160 SETTABLEKS                       R15 R14 K4 ["width"]
      162 GETTABLEKS                       R15 R0 K0 ["resizable"]
      164 SETTABLEKS                       R15 R14 K0 ["resizable"]
      166 GETTABLEKS                       R15 R0 K32 ["isContentFullBleed"]
      168 SETTABLEKS                       R15 R14 K32 ["isContentFullBleed"]
      170 GETTABLEKS                       R15 R0 K33 ["tertiaryActionVariant"]
      172 SETTABLEKS                       R15 R14 K33 ["tertiaryActionVariant"]
      174 GETUPVAL                         R16 6
      175 JUMPIFNOT                        R16 ; [+3]
      176 GETTABLEKS                       R15 R0 K34 ["footerContent"]
      178 JUMP                             ; [+1]
      179 LOADNIL                          R15
      180 SETTABLEKS                       R15 R14 K34 ["footerContent"]
      182 SETTABLEKS                       R7 R14 K35 ["onAbsoluteSizeChanged"]
      184 GETTABLEKS                       R15 R0 K37 ["children"]
      186 CALL                             R12 3 1
      187 SETTABLEKS                       R12 R11 K22 ["DialogView"]
      189 CALL                             R8 3 -1
      190 CLOSEUPVALS                      R3
      191 RETURN                           R8 -1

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
       60 GETTABLEKS                       R10 R10 K17 ["getFFlagStudioFoundationDialogFooterContent"]
       62 CALL                             R9 1 1
       63 CALL                             R9 0 1
       64 GETTABLEKS                       R10 R5 K18 ["createElement"]
       66 DUPCLOSURE                       R11 K19 [PROTO_3]
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R10
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R9
       74 GETTABLEKS                       R12 R5 K20 ["memo"]
       76 MOVE                             R13 R11
       77 CALL                             R12 1 -1
       78 RETURN                           R12 -1
