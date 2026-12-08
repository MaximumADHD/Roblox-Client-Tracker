PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["source"]
        3 GETTABLEKS                       R0 R0 K1 ["editableImage"]
        5 JUMPIFEQKNIL                     R0 ; [+9]
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K0 ["source"]
       10 GETTABLEKS                       R0 R0 K1 ["editableImage"]
       12 NAMECALL                         R0 R0 K2 ["Destroy"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["source"]
        4 GETTABLEKS                       R2 R2 K1 ["content"]
        6 NAMECALL                         R0 R0 K2 ["CreateEditableImageAsync"]
        8 CALL                             R0 2 1
        9 SETUPVAL                         R0 2
       10 NEWTABLE                         R1 0 0
       12 GETUPVAL                         R2 3
       13 GETTABLEKS                       R2 R2 K3 ["observeValue"]
       15 LOADB                            R3 0
       16 CALL                             R2 1 1
       17 GETIMPORT                        R3 K6 [Vector2.new]
       19 GETTABLEKS                       R5 R2 K7 ["imageSize"]
       21 GETTABLEKS                       R5 R5 K8 ["X"]
       23 GETTABLEKS                       R6 R2 K9 ["grid"]
       25 GETTABLEKS                       R6 R6 K8 ["X"]
       27 IDIV                             R4 R5 R6
       28 GETTABLEKS                       R6 R2 K7 ["imageSize"]
       30 GETTABLEKS                       R6 R6 K10 ["Y"]
       32 GETTABLEKS                       R7 R2 K9 ["grid"]
       34 GETTABLEKS                       R7 R7 K10 ["Y"]
       36 IDIV                             R5 R6 R7
       37 CALL                             R3 2 1
       38 LOADN                            R6 1
       39 GETTABLEKS                       R4 R2 K9 ["grid"]
       41 GETTABLEKS                       R4 R4 K10 ["Y"]
       43 LOADN                            R5 1
       44 FORNPREP                         R4
       45 LOADN                            R9 1
       46 GETTABLEKS                       R7 R2 K9 ["grid"]
       48 GETTABLEKS                       R7 R7 K8 ["X"]
       50 LOADN                            R8 1
       51 FORNPREP                         R7
       52 GETIMPORT                        R11 K6 [Vector2.new]
       54 SUBK                             R12 R9 K11 [1]
       55 SUBK                             R13 R6 K11 [1]
       56 CALL                             R11 2 1
       57 MUL                              R10 R3 R11
       58 MOVE                             R13 R10
       59 MOVE                             R14 R3
       60 NAMECALL                         R11 R0 K12 ["ReadPixelsBuffer"]
       62 CALL                             R11 3 1
       63 GETUPVAL                         R12 4
       64 MOVE                             R13 R11
       65 CALL                             R12 1 1
       66 JUMPIF                           R12 ; [+36]
       67 GETUPVAL                         R12 0
       68 DUPTABLE                         R14 K14 [{"Size"}]
       69 SETTABLEKS                       R3 R14 K13 ["Size"]
       71 NAMECALL                         R12 R12 K15 ["CreateEditableImage"]
       73 CALL                             R12 2 1
       74 GETIMPORT                        R15 K17 [Vector2.zero]
       76 MOVE                             R16 R3
       77 MOVE                             R17 R11
       78 NAMECALL                         R13 R12 K18 ["WritePixelsBuffer"]
       80 CALL                             R13 4 0
       81 DUPTABLE                         R15 K21 [{"content", "filename", "editableImage"}]
       82 GETIMPORT                        R16 K24 [Content.fromObject]
       84 MOVE                             R17 R12
       85 CALL                             R16 1 1
       86 SETTABLEKS                       R16 R15 K1 ["content"]
       88 GETUPVAL                         R16 1
       89 GETTABLEKS                       R16 R16 K0 ["source"]
       91 GETTABLEKS                       R16 R16 K19 ["filename"]
       93 SETTABLEKS                       R16 R15 K19 ["filename"]
       95 SETTABLEKS                       R12 R15 K20 ["editableImage"]
       97 FASTCALL2                        TABLE_INSERT R1 R15 ; [+4]
       99 MOVE                             R14 R1
      100 GETIMPORT                        R13 K27 [table.insert]
      102 CALL                             R13 2 0
      103 FORNLOOP                         R7
      104 FORNLOOP                         R4
      105 GETUPVAL                         R4 5
      106 MOVE                             R5 R1
      107 MOVE                             R6 R2
      108 CALL                             R4 2 0
      109 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Error slicing: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K4 ["showProblem"]
       11 DUPTABLE                         R2 K7 [{["type"] = "sliceFailed"}]
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 1
       14 LOADB                            R2 0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          REF R0
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 NEWCLOSURE                       R3 P1
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U5
       11 FASTPCALL                        xpcall 2 ; [+2]
       12 GETIMPORT                        R1 K1 [xpcall]
       14 CALL                             R1 2 0
       15 JUMPIFEQKNIL                     R0 ; [+4]
       17 NAMECALL                         R1 R0 K2 ["Destroy"]
       19 CALL                             R1 1 0
       20 CLOSEUPVALS                      R0
       21 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIF                           R1 ; [+2]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 0
        8 LOADB                            R2 1
        9 SETTABLEKS                       R2 R1 K0 ["current"]
       11 GETUPVAL                         R1 2
       12 LOADB                            R2 1
       13 CALL                             R1 1 0
       14 GETIMPORT                        R1 K3 [task.spawn]
       16 NEWCLOSURE                       R2 P0
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          UPVAL U5
       20 CAPTURE                          UPVAL U6
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U2
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setScreen"]
        3 DUPTABLE                         R3 K6 [{["type"] = "importer", ["sources"], ["title"], ["fps"]}]
        4 SETTABLEKS                       R0 R3 K3 ["sources"]
        6 GETTABLEKS                       R4 R1 K4 ["title"]
        8 SETTABLEKS                       R4 R3 K4 ["title"]
       10 GETTABLEKS                       R4 R1 K5 ["fps"]
       12 SETTABLEKS                       R4 R3 K5 ["fps"]
       14 CALL                             R2 1 0
       15 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["set"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["initialSlicerState"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeValue"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["title"]
        7 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_11:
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
       22 GETUPVAL                         R3 3
       23 GETTABLEKS                       R4 R0 K8 ["initialSlicerState"]
       25 CALL                             R3 1 1
       26 GETUPVAL                         R4 1
       27 GETTABLEKS                       R4 R4 K9 ["useState"]
       29 LOADB                            R5 0
       30 CALL                             R4 1 2
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K10 ["useRef"]
       34 LOADB                            R7 0
       35 CALL                             R6 1 1
       36 LOADB                            R7 0
       37 SETTABLEKS                       R7 R6 K11 ["current"]
       39 GETUPVAL                         R7 1
       40 GETTABLEKS                       R7 R7 K12 ["useEffect"]
       42 NEWCLOSURE                       R8 P0
       43 CAPTURE                          VAL R0
       44 NEWTABLE                         R9 0 1
       46 GETTABLEKS                       R10 R0 K13 ["source"]
       48 SETLIST                          R9 R10 1 [1]
       50 CALL                             R7 2 0
       51 GETUPVAL                         R7 4
       52 GETTABLEKS                       R7 R7 K14 ["useEventCallback"]
       54 NEWCLOSURE                       R8 P1
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R5
       58 CAPTURE                          UPVAL U5
       59 CAPTURE                          VAL R0
       60 CAPTURE                          VAL R3
       61 CAPTURE                          UPVAL U6
       62 CALL                             R7 1 1
       63 GETUPVAL                         R8 4
       64 GETTABLEKS                       R8 R8 K14 ["useEventCallback"]
       66 NEWCLOSURE                       R9 P2
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R0
       69 CALL                             R8 1 1
       70 GETUPVAL                         R9 4
       71 GETTABLEKS                       R9 R9 K14 ["useEventCallback"]
       73 NEWCLOSURE                       R10 P3
       74 CAPTURE                          VAL R3
       75 CAPTURE                          VAL R0
       76 CALL                             R9 1 1
       77 GETUPVAL                         R10 7
       78 GETTABLEKS                       R10 R10 K15 ["useSignalState"]
       80 GETUPVAL                         R11 1
       81 GETTABLEKS                       R11 R11 K16 ["useMemo"]
       83 NEWCLOSURE                       R12 P4
       84 CAPTURE                          UPVAL U8
       85 CAPTURE                          VAL R3
       86 NEWTABLE                         R13 0 1
       88 GETTABLEKS                       R14 R3 K17 ["observeValue"]
       90 SETLIST                          R13 R14 1 [1]
       92 CALL                             R11 2 -1
       93 CALL                             R10 -1 1
       94 GETUPVAL                         R11 9
       95 GETTABLEKS                       R11 R11 K18 ["child"]
       97 NAMECALL                         R12 R1 K19 ["GetUri"]
       99 CALL                             R12 1 1
      100 LOADK                            R13 K20 ["Slicer"]
      101 CALL                             R11 2 1
      102 GETUPVAL                         R12 1
      103 GETTABLEKS                       R12 R12 K21 ["createElement"]
      105 GETUPVAL                         R13 10
      106 DUPTABLE                         R14 K32 [{["testId"] = "Slicer", ["uri"], ["primaryAction"], ["secondaryAction"], ["onClose"], ["undo"], ["redo"], ["title"], ["left"], ["right"]}]
      107 SETTABLEKS                       R11 R14 K23 ["uri"]
      109 DUPTABLE                         R15 K36 [{"uri", "text", "disabled", "onActivated"}]
      110 GETUPVAL                         R16 9
      111 GETTABLEKS                       R16 R16 K18 ["child"]
      113 MOVE                             R17 R11
      114 LOADK                            R18 K37 ["CreateClips"]
      115 CALL                             R16 2 1
      116 SETTABLEKS                       R16 R15 K23 ["uri"]
      118 LOADK                            R18 K38 ["Common"]
      119 LOADK                            R19 K37 ["CreateClips"]
      120 NAMECALL                         R16 R2 K39 ["getText"]
      122 CALL                             R16 3 1
      123 SETTABLEKS                       R16 R15 K33 ["text"]
      125 MOVE                             R16 R4
      126 JUMPIF                           R16 ; [+3]
      127 GETUPVAL                         R16 11
      128 MOVE                             R17 R10
      129 CALL                             R16 1 1
      130 SETTABLEKS                       R16 R15 K34 ["disabled"]
      132 SETTABLEKS                       R8 R15 K35 ["onActivated"]
      134 SETTABLEKS                       R15 R14 K24 ["primaryAction"]
      136 DUPTABLE                         R15 K40 [{"uri", "text", "onActivated"}]
      137 GETUPVAL                         R16 9
      138 GETTABLEKS                       R16 R16 K18 ["child"]
      140 MOVE                             R17 R11
      141 LOADK                            R18 K41 ["Cancel"]
      142 CALL                             R16 2 1
      143 SETTABLEKS                       R16 R15 K23 ["uri"]
      145 LOADK                            R18 K38 ["Common"]
      146 LOADK                            R19 K41 ["Cancel"]
      147 NAMECALL                         R16 R2 K39 ["getText"]
      149 CALL                             R16 3 1
      150 SETTABLEKS                       R16 R15 K33 ["text"]
      152 GETTABLEKS                       R16 R0 K42 ["close"]
      154 SETTABLEKS                       R16 R15 K35 ["onActivated"]
      156 SETTABLEKS                       R15 R14 K25 ["secondaryAction"]
      158 GETTABLEKS                       R15 R0 K42 ["close"]
      160 SETTABLEKS                       R15 R14 K26 ["onClose"]
      162 GETTABLEKS                       R15 R3 K27 ["undo"]
      164 SETTABLEKS                       R15 R14 K27 ["undo"]
      166 GETTABLEKS                       R15 R3 K28 ["redo"]
      168 SETTABLEKS                       R15 R14 K28 ["redo"]
      170 LOADK                            R17 K20 ["Slicer"]
      171 LOADK                            R18 K43 ["SliceImage"]
      172 NAMECALL                         R15 R2 K39 ["getText"]
      174 CALL                             R15 3 1
      175 SETTABLEKS                       R15 R14 K29 ["title"]
      177 GETUPVAL                         R15 12
      178 GETUPVAL                         R16 1
      179 GETTABLEKS                       R16 R16 K21 ["createElement"]
      181 GETUPVAL                         R17 13
      182 DUPTABLE                         R18 K45 [{"observeSlicerState"}]
      183 GETTABLEKS                       R19 R3 K17 ["observeValue"]
      185 SETTABLEKS                       R19 R18 K44 ["observeSlicerState"]
      187 CALL                             R16 2 -1
      188 CALL                             R15 -1 1
      189 SETTABLEKS                       R15 R14 K30 ["left"]
      191 GETUPVAL                         R15 12
      192 GETUPVAL                         R16 1
      193 GETTABLEKS                       R16 R16 K21 ["createElement"]
      195 GETUPVAL                         R17 14
      196 DUPTABLE                         R18 K50 [{"slicerStateHistory", "title", "busy", "onCreateClips", "onReset"}]
      197 SETTABLEKS                       R3 R18 K46 ["slicerStateHistory"]
      199 SETTABLEKS                       R10 R18 K29 ["title"]
      201 SETTABLEKS                       R4 R18 K47 ["busy"]
      203 SETTABLEKS                       R8 R18 K48 ["onCreateClips"]
      205 SETTABLEKS                       R9 R18 K49 ["onReset"]
      207 CALL                             R16 2 -1
      208 CALL                             R15 -1 1
      209 SETTABLEKS                       R15 R14 K31 ["right"]
      211 CALL                             R12 2 -1
      212 RETURN                           R12 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["source"]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["status"]
        3 JUMPIFEQKS                       R0 K1 ["error"] ; [+2]
        5 RETURN                           R0 0
        6 GETIMPORT                        R0 K3 [warn]
        8 LOADK                            R1 K4 ["Couldn't load image to slice: %*"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K5 ["problem"]
       12 NAMECALL                         R1 R1 K6 ["format"]
       14 CALL                             R1 2 1
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 1
       17 GETTABLEKS                       R0 R0 K7 ["showProblem"]
       19 DUPTABLE                         R1 K10 [{["type"] = "openFailed"}]
       20 CALL                             R0 1 0
       21 GETUPVAL                         R0 1
       22 GETTABLEKS                       R0 R0 K11 ["close"]
       24 CALL                             R0 0 0
       25 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useAsync"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 1
        8 GETTABLEKS                       R4 R0 K1 ["source"]
       10 SETLIST                          R3 R4 1 [1]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K2 ["useEffect"]
       16 NEWCLOSURE                       R3 P1
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R0
       19 NEWTABLE                         R4 0 1
       21 MOVE                             R5 R1
       22 SETLIST                          R4 R5 1 [1]
       24 CALL                             R2 2 0
       25 GETTABLEKS                       R2 R1 K3 ["status"]
       27 JUMPIFNOTEQKS                    R2 K4 ["error"] ; [+3]
       29 LOADNIL                          R2
       30 RETURN                           R2 1
       31 GETTABLEKS                       R2 R1 K3 ["status"]
       33 JUMPIFNOTEQKS                    R2 K5 ["loading"] ; [+3]
       35 LOADNIL                          R2
       36 RETURN                           R2 1
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K6 ["createElement"]
       40 GETUPVAL                         R3 3
       41 DUPTABLE                         R4 K11 [{"source", "initialSlicerState", "setScreen", "close", "showProblem"}]
       42 GETTABLEKS                       R5 R0 K1 ["source"]
       44 SETTABLEKS                       R5 R4 K1 ["source"]
       46 GETTABLEKS                       R5 R1 K12 ["value"]
       48 SETTABLEKS                       R5 R4 K7 ["initialSlicerState"]
       50 GETTABLEKS                       R5 R0 K8 ["setScreen"]
       52 SETTABLEKS                       R5 R4 K8 ["setScreen"]
       54 GETTABLEKS                       R5 R0 K9 ["close"]
       56 SETTABLEKS                       R5 R4 K9 ["close"]
       58 GETTABLEKS                       R5 R0 K10 ["showProblem"]
       60 SETTABLEKS                       R5 R4 K10 ["showProblem"]
       62 CALL                             R2 2 -1
       63 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AssetService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Framework"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Components"]
       40 GETTABLEKS                       R6 R6 K16 ["Shell"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K10 ["Packages"]
       47 GETTABLEKS                       R7 R7 K17 ["Signals"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R1 K10 ["Packages"]
       54 GETTABLEKS                       R8 R8 K18 ["SignalsReact"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETIMPORT                        R9 K5 [script]
       61 GETTABLEKS                       R9 R9 K19 ["SlicerGrid"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K9 [require]
       66 GETIMPORT                        R10 K5 [script]
       68 GETTABLEKS                       R10 R10 K20 ["SlicerParameters"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K9 [require]
       73 GETTABLEKS                       R11 R1 K10 ["Packages"]
       75 GETTABLEKS                       R11 R11 K21 ["StudioFoundation"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K9 [require]
       80 GETTABLEKS                       R12 R1 K14 ["Src"]
       82 GETTABLEKS                       R12 R12 K22 ["Types"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K9 [require]
       87 GETTABLEKS                       R13 R1 K14 ["Src"]
       89 GETTABLEKS                       R13 R13 K23 ["Libraries"]
       91 GETTABLEKS                       R13 R13 K24 ["as"]
       93 CALL                             R12 1 1
       94 GETIMPORT                        R13 K9 [require]
       96 GETIMPORT                        R14 K5 [script]
       98 GETTABLEKS                       R14 R14 K25 ["getInitialSlicerStateAsync"]
      100 CALL                             R13 1 1
      101 GETIMPORT                        R14 K9 [require]
      103 GETTABLEKS                       R15 R1 K14 ["Src"]
      105 GETTABLEKS                       R15 R15 K23 ["Libraries"]
      107 GETTABLEKS                       R15 R15 K26 ["isBlank"]
      109 CALL                             R14 1 1
      110 GETIMPORT                        R15 K9 [require]
      112 GETTABLEKS                       R16 R1 K14 ["Src"]
      114 GETTABLEKS                       R16 R16 K23 ["Libraries"]
      116 GETTABLEKS                       R16 R16 K27 ["isInvisible"]
      118 CALL                             R15 1 1
      119 GETIMPORT                        R16 K9 [require]
      121 GETTABLEKS                       R17 R1 K14 ["Src"]
      123 GETTABLEKS                       R17 R17 K23 ["Libraries"]
      125 GETTABLEKS                       R17 R17 K28 ["useHistoryState"]
      127 CALL                             R16 1 1
      128 GETTABLEKS                       R17 R10 K29 ["Util"]
      130 GETTABLEKS                       R17 R17 K30 ["StudioUri"]
      132 DUPCLOSURE                       R18 K31 [PROTO_11]
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R3
      135 CAPTURE                          VAL R10
      136 CAPTURE                          VAL R16
      137 CAPTURE                          VAL R4
      138 CAPTURE                          VAL R0
      139 CAPTURE                          VAL R15
      140 CAPTURE                          VAL R7
      141 CAPTURE                          VAL R6
      142 CAPTURE                          VAL R17
      143 CAPTURE                          VAL R5
      144 CAPTURE                          VAL R14
      145 CAPTURE                          VAL R12
      146 CAPTURE                          VAL R8
      147 CAPTURE                          VAL R9
      148 DUPCLOSURE                       R19 K32 [PROTO_14]
      149 CAPTURE                          VAL R4
      150 CAPTURE                          VAL R13
      151 CAPTURE                          VAL R3
      152 CAPTURE                          VAL R18
      153 RETURN                           R19 1
