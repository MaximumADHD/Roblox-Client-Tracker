PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["BrowserService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["url"]
        9 NAMECALL                         R0 R0 K5 ["OpenBrowserWindow"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["uri"]
        2 GETTABLEKS                       R2 R0 K1 ["onClose"]
        4 GETTABLEKS                       R4 R0 K2 ["onCancel"]
        6 OR                               R3 R4 R2
        7 GETTABLEKS                       R4 R0 K3 ["link"]
        9 GETUPVAL                         R5 0
       10 GETUPVAL                         R6 1
       11 DUPTABLE                         R7 K15 [{"uri", "type", "title", "windowTitle", "description", "modal", "width", "primaryAction", "secondaryAction", "tertiaryAction", "tertiaryActionVariant", "escapeAction"}]
       12 SETTABLEKS                       R1 R7 K0 ["uri"]
       14 GETTABLEKS                       R9 R0 K4 ["type"]
       16 ORK                              R8 R9 K16 ["Default"]
       17 SETTABLEKS                       R8 R7 K4 ["type"]
       19 GETTABLEKS                       R8 R0 K5 ["title"]
       21 SETTABLEKS                       R8 R7 K5 ["title"]
       23 GETTABLEKS                       R8 R0 K6 ["windowTitle"]
       25 SETTABLEKS                       R8 R7 K6 ["windowTitle"]
       27 GETTABLEKS                       R8 R0 K7 ["description"]
       29 SETTABLEKS                       R8 R7 K7 ["description"]
       31 GETTABLEKS                       R9 R0 K8 ["modal"]
       33 JUMPIFNOTEQKNIL                  R9 ; [+3]
       35 LOADB                            R8 1
       36 JUMP                             ; [+2]
       37 GETTABLEKS                       R8 R0 K8 ["modal"]
       39 SETTABLEKS                       R8 R7 K8 ["modal"]
       41 GETTABLEKS                       R8 R0 K9 ["width"]
       43 SETTABLEKS                       R8 R7 K9 ["width"]
       45 DUPTABLE                         R8 K19 [{"uri", "text", "onActivated"}]
       46 GETUPVAL                         R9 2
       47 GETTABLEKS                       R9 R9 K20 ["child"]
       49 MOVE                             R10 R1
       50 LOADK                            R11 K21 ["Confirm"]
       51 CALL                             R9 2 1
       52 SETTABLEKS                       R9 R8 K0 ["uri"]
       54 GETTABLEKS                       R9 R0 K22 ["confirmText"]
       56 SETTABLEKS                       R9 R8 K17 ["text"]
       58 GETTABLEKS                       R9 R0 K23 ["onConfirm"]
       60 SETTABLEKS                       R9 R8 K18 ["onActivated"]
       62 SETTABLEKS                       R8 R7 K10 ["primaryAction"]
       64 GETTABLEKS                       R9 R0 K24 ["cancelText"]
       66 JUMPIFNOT                        R9 ; [+16]
       67 DUPTABLE                         R8 K19 [{"uri", "text", "onActivated"}]
       68 GETUPVAL                         R9 2
       69 GETTABLEKS                       R9 R9 K20 ["child"]
       71 MOVE                             R10 R1
       72 LOADK                            R11 K25 ["Cancel"]
       73 CALL                             R9 2 1
       74 SETTABLEKS                       R9 R8 K0 ["uri"]
       76 GETTABLEKS                       R9 R0 K24 ["cancelText"]
       78 SETTABLEKS                       R9 R8 K17 ["text"]
       80 SETTABLEKS                       R3 R8 K18 ["onActivated"]
       82 JUMP                             ; [+1]
       83 LOADNIL                          R8
       84 SETTABLEKS                       R8 R7 K11 ["secondaryAction"]
       86 JUMPIFNOT                        R4 ; [+18]
       87 DUPTABLE                         R8 K19 [{"uri", "text", "onActivated"}]
       88 GETUPVAL                         R9 2
       89 GETTABLEKS                       R9 R9 K20 ["child"]
       91 MOVE                             R10 R1
       92 LOADK                            R11 K26 ["Link"]
       93 CALL                             R9 2 1
       94 SETTABLEKS                       R9 R8 K0 ["uri"]
       96 GETTABLEKS                       R9 R4 K17 ["text"]
       98 SETTABLEKS                       R9 R8 K17 ["text"]
      100 NEWCLOSURE                       R9 P0
      101 CAPTURE                          VAL R4
      102 SETTABLEKS                       R9 R8 K18 ["onActivated"]
      104 JUMP                             ; [+1]
      105 LOADNIL                          R8
      106 SETTABLEKS                       R8 R7 K12 ["tertiaryAction"]
      108 JUMPIFNOT                        R4 ; [+2]
      109 LOADK                            R8 K26 ["Link"]
      110 JUMP                             ; [+1]
      111 LOADNIL                          R8
      112 SETTABLEKS                       R8 R7 K13 ["tertiaryActionVariant"]
      114 DUPTABLE                         R8 K27 [{"uri", "onClose"}]
      115 GETUPVAL                         R9 2
      116 GETTABLEKS                       R9 R9 K20 ["child"]
      118 MOVE                             R10 R1
      119 LOADK                            R11 K28 ["Escape"]
      120 CALL                             R9 2 1
      121 SETTABLEKS                       R9 R8 K0 ["uri"]
      123 SETTABLEKS                       R2 R8 K1 ["onClose"]
      125 SETTABLEKS                       R8 R7 K14 ["escapeAction"]
      127 GETTABLEKS                       R8 R0 K29 ["children"]
      129 CALL                             R5 3 -1
      130 RETURN                           R5 -1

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
       18 GETTABLEKS                       R4 R1 K9 ["React"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R0 K10 ["Util"]
       25 GETTABLEKS                       R5 R5 K11 ["StudioUri"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K12 ["Types"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R6 R3 K13 ["createElement"]
       35 DUPCLOSURE                       R7 K14 [PROTO_1]
       36 CAPTURE                          VAL R6
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R4
       39 GETTABLEKS                       R8 R3 K15 ["memo"]
       41 MOVE                             R9 R7
       42 CALL                             R8 1 -1
       43 RETURN                           R8 -1
