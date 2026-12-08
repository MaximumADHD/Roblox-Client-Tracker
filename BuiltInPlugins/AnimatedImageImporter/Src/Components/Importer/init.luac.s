PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["sources"]
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 GETTABLEKS                       R5 R4 K1 ["editableImage"]
        8 JUMPIFEQKNIL                     R5 ; [+6]
       10 GETTABLEKS                       R5 R4 K1 ["editableImage"]
       12 NAMECALL                         R5 R5 K2 ["Destroy"]
       14 CALL                             R5 1 0
       15 FORGLOOP                         R0 2 ; [-10]
       17 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 NAMECALL                         R1 R1 K3 ["get"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K4 ["useContext"]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K5 ["Contexts"]
       17 GETTABLEKS                       R3 R3 K6 ["Localization"]
       19 GETTABLEKS                       R3 R3 K7 ["Context"]
       21 CALL                             R2 1 1
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K8 ["useEffect"]
       25 NEWCLOSURE                       R4 P0
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R5 0 1
       29 GETTABLEKS                       R6 R0 K9 ["sources"]
       31 SETLIST                          R5 R6 1 [1]
       33 CALL                             R3 2 0
       34 GETUPVAL                         R3 3
       35 DUPTABLE                         R4 K14 [{"title", "clips", "sources", "sourceIndexToClipNumbers", "unclippedFps"}]
       36 GETTABLEKS                       R5 R0 K10 ["title"]
       38 JUMPIF                           R5 ; [+13]
       39 GETTABLEKS                       R6 R0 K9 ["sources"]
       41 GETTABLEN                        R5 R6 1
       42 GETTABLEKS                       R5 R5 K10 ["title"]
       44 JUMPIF                           R5 ; [+7]
       45 GETUPVAL                         R5 4
       46 GETTABLEKS                       R7 R0 K9 ["sources"]
       48 GETTABLEN                        R6 R7 1
       49 GETTABLEKS                       R6 R6 K15 ["filename"]
       51 CALL                             R5 1 1
       52 SETTABLEKS                       R5 R4 K10 ["title"]
       54 NEWTABLE                         R5 0 0
       56 SETTABLEKS                       R5 R4 K11 ["clips"]
       58 GETTABLEKS                       R5 R0 K9 ["sources"]
       60 SETTABLEKS                       R5 R4 K9 ["sources"]
       62 NEWTABLE                         R5 0 0
       64 SETTABLEKS                       R5 R4 K12 ["sourceIndexToClipNumbers"]
       66 GETTABLEKS                       R5 R0 K16 ["fps"]
       68 SETTABLEKS                       R5 R4 K13 ["unclippedFps"]
       70 CALL                             R3 1 1
       71 GETUPVAL                         R4 5
       72 GETTABLEKS                       R4 R4 K17 ["useSignalState"]
       74 GETTABLEKS                       R5 R3 K18 ["observeValue"]
       76 CALL                             R4 1 1
       77 GETUPVAL                         R5 1
       78 GETTABLEKS                       R5 R5 K19 ["useState"]
       80 GETIMPORT                        R6 K22 [Vector2.new]
       82 LOADN                            R7 1
       83 LOADN                            R8 1
       84 CALL                             R6 2 -1
       85 CALL                             R5 -1 2
       86 GETUPVAL                         R7 6
       87 GETTABLEKS                       R8 R0 K23 ["close"]
       89 GETTABLEKS                       R9 R0 K24 ["showProblem"]
       91 CALL                             R7 2 2
       92 GETUPVAL                         R9 7
       93 GETTABLEKS                       R9 R9 K25 ["useEventCallback"]
       95 NEWCLOSURE                       R10 P1
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R4
       98 CALL                             R9 1 1
       99 GETUPVAL                         R10 8
      100 GETTABLEKS                       R10 R10 K26 ["child"]
      102 NAMECALL                         R11 R1 K27 ["GetUri"]
      104 CALL                             R11 1 1
      105 LOADK                            R12 K28 ["Importer"]
      106 CALL                             R10 2 1
      107 GETUPVAL                         R11 1
      108 GETTABLEKS                       R11 R11 K29 ["createElement"]
      110 GETUPVAL                         R12 9
      111 DUPTABLE                         R13 K40 [{["testId"] = "Importer", ["uri"], ["primaryAction"], ["secondaryAction"], ["footerContent"], ["onClose"], ["undo"], ["redo"], ["title"], ["left"], ["right"]}]
      112 SETTABLEKS                       R10 R13 K31 ["uri"]
      114 DUPTABLE                         R14 K44 [{"uri", "text", "disabled", "onActivated"}]
      115 GETUPVAL                         R15 8
      116 GETTABLEKS                       R15 R15 K26 ["child"]
      118 MOVE                             R16 R10
      119 LOADK                            R17 K45 ["CreateAnimation"]
      120 CALL                             R15 2 1
      121 SETTABLEKS                       R15 R14 K31 ["uri"]
      123 LOADK                            R17 K46 ["Common"]
      124 LOADK                            R18 K45 ["CreateAnimation"]
      125 NAMECALL                         R15 R2 K47 ["getText"]
      127 CALL                             R15 3 1
      128 SETTABLEKS                       R15 R14 K41 ["text"]
      130 MOVE                             R15 R7
      131 JUMPIF                           R15 ; [+4]
      132 GETUPVAL                         R15 10
      133 GETTABLEKS                       R16 R4 K10 ["title"]
      135 CALL                             R15 1 1
      136 SETTABLEKS                       R15 R14 K42 ["disabled"]
      138 SETTABLEKS                       R9 R14 K43 ["onActivated"]
      140 SETTABLEKS                       R14 R13 K32 ["primaryAction"]
      142 DUPTABLE                         R14 K48 [{"uri", "text", "onActivated"}]
      143 GETUPVAL                         R15 8
      144 GETTABLEKS                       R15 R15 K26 ["child"]
      146 MOVE                             R16 R10
      147 LOADK                            R17 K49 ["Cancel"]
      148 CALL                             R15 2 1
      149 SETTABLEKS                       R15 R14 K31 ["uri"]
      151 LOADK                            R17 K46 ["Common"]
      152 LOADK                            R18 K49 ["Cancel"]
      153 NAMECALL                         R15 R2 K47 ["getText"]
      155 CALL                             R15 3 1
      156 SETTABLEKS                       R15 R14 K41 ["text"]
      158 GETTABLEKS                       R15 R0 K23 ["close"]
      160 SETTABLEKS                       R15 R14 K43 ["onActivated"]
      162 SETTABLEKS                       R14 R13 K33 ["secondaryAction"]
      164 GETUPVAL                         R14 11
      165 GETUPVAL                         R15 1
      166 GETTABLEKS                       R15 R15 K29 ["createElement"]
      168 GETUPVAL                         R16 12
      169 DUPTABLE                         R17 K51 [{"importerState"}]
      170 SETTABLEKS                       R4 R17 K50 ["importerState"]
      172 CALL                             R15 2 -1
      173 CALL                             R14 -1 1
      174 SETTABLEKS                       R14 R13 K34 ["footerContent"]
      176 GETTABLEKS                       R14 R0 K23 ["close"]
      178 SETTABLEKS                       R14 R13 K35 ["onClose"]
      180 GETTABLEKS                       R14 R3 K36 ["undo"]
      182 SETTABLEKS                       R14 R13 K36 ["undo"]
      184 GETTABLEKS                       R14 R3 K37 ["redo"]
      186 SETTABLEKS                       R14 R13 K37 ["redo"]
      188 LOADK                            R16 K46 ["Common"]
      189 LOADK                            R17 K52 ["CreateClips"]
      190 NAMECALL                         R14 R2 K47 ["getText"]
      192 CALL                             R14 3 1
      193 SETTABLEKS                       R14 R13 K10 ["title"]
      195 GETUPVAL                         R14 11
      196 GETUPVAL                         R15 1
      197 GETTABLEKS                       R15 R15 K29 ["createElement"]
      199 GETUPVAL                         R16 13
      200 DUPTABLE                         R17 K55 [{"sources", "importerState", "selection", "setSelection"}]
      201 GETTABLEKS                       R18 R0 K9 ["sources"]
      203 SETTABLEKS                       R18 R17 K9 ["sources"]
      205 SETTABLEKS                       R4 R17 K50 ["importerState"]
      207 SETTABLEKS                       R5 R17 K53 ["selection"]
      209 SETTABLEKS                       R6 R17 K54 ["setSelection"]
      211 CALL                             R15 2 -1
      212 CALL                             R14 -1 1
      213 SETTABLEKS                       R14 R13 K38 ["left"]
      215 GETUPVAL                         R14 11
      216 GETUPVAL                         R15 1
      217 GETTABLEKS                       R15 R15 K29 ["createElement"]
      219 GETUPVAL                         R16 14
      220 DUPTABLE                         R17 K57 [{"importerState", "importerStateHistory", "selection", "setSelection"}]
      221 SETTABLEKS                       R4 R17 K50 ["importerState"]
      223 SETTABLEKS                       R3 R17 K56 ["importerStateHistory"]
      225 SETTABLEKS                       R5 R17 K53 ["selection"]
      227 SETTABLEKS                       R6 R17 K54 ["setSelection"]
      229 CALL                             R15 2 -1
      230 CALL                             R14 -1 1
      231 SETTABLEKS                       R14 R13 K39 ["right"]
      233 CALL                             R11 2 -1
      234 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K8 ["ImporterFooterContent"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Components"]
       41 GETTABLEKS                       R6 R6 K13 ["Shell"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Packages"]
       48 GETTABLEKS                       R7 R7 K14 ["SignalsReact"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETIMPORT                        R8 K1 [script]
       55 GETTABLEKS                       R8 R8 K15 ["SourceDetails"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETIMPORT                        R9 K1 [script]
       62 GETTABLEKS                       R9 R9 K16 ["SourceGrid"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K6 ["Packages"]
       69 GETTABLEKS                       R10 R10 K17 ["StudioFoundation"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K11 ["Src"]
       76 GETTABLEKS                       R11 R11 K18 ["Types"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K5 [require]
       81 GETTABLEKS                       R12 R0 K11 ["Src"]
       83 GETTABLEKS                       R12 R12 K19 ["Libraries"]
       85 GETTABLEKS                       R12 R12 K20 ["as"]
       87 CALL                             R11 1 1
       88 GETIMPORT                        R12 K5 [require]
       90 GETTABLEKS                       R13 R0 K11 ["Src"]
       92 GETTABLEKS                       R13 R13 K19 ["Libraries"]
       94 GETTABLEKS                       R13 R13 K21 ["getFileStem"]
       96 CALL                             R12 1 1
       97 GETIMPORT                        R13 K5 [require]
       99 GETTABLEKS                       R14 R0 K11 ["Src"]
      101 GETTABLEKS                       R14 R14 K19 ["Libraries"]
      103 GETTABLEKS                       R14 R14 K22 ["isBlank"]
      105 CALL                             R13 1 1
      106 GETIMPORT                        R14 K5 [require]
      108 GETIMPORT                        R15 K1 [script]
      110 GETTABLEKS                       R15 R15 K23 ["useCreateAnimation"]
      112 CALL                             R14 1 1
      113 GETIMPORT                        R15 K5 [require]
      115 GETTABLEKS                       R16 R0 K11 ["Src"]
      117 GETTABLEKS                       R16 R16 K19 ["Libraries"]
      119 GETTABLEKS                       R16 R16 K24 ["useHistoryState"]
      121 CALL                             R15 1 1
      122 GETTABLEKS                       R16 R9 K25 ["Util"]
      124 GETTABLEKS                       R16 R16 K26 ["StudioUri"]
      126 DUPCLOSURE                       R17 K27 [PROTO_3]
      127 CAPTURE                          VAL R1
      128 CAPTURE                          VAL R3
      129 CAPTURE                          VAL R9
      130 CAPTURE                          VAL R15
      131 CAPTURE                          VAL R12
      132 CAPTURE                          VAL R6
      133 CAPTURE                          VAL R14
      134 CAPTURE                          VAL R4
      135 CAPTURE                          VAL R16
      136 CAPTURE                          VAL R5
      137 CAPTURE                          VAL R13
      138 CAPTURE                          VAL R11
      139 CAPTURE                          VAL R2
      140 CAPTURE                          VAL R8
      141 CAPTURE                          VAL R7
      142 RETURN                           R17 1
