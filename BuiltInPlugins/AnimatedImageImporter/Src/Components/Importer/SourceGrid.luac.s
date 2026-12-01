PROTO_0:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["isLeftMouseDown"]
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+4]
        8 GETIMPORT                        R1 K4 [task.wait]
       10 CALL                             R1 0 0
       11 JUMPBACK                         ; [-9]
       12 GETUPVAL                         R1 0
       13 LOADNIL                          R2
       14 SETTABLEKS                       R2 R1 K0 ["current"]
       16 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setSelection"]
        3 GETIMPORT                        R2 K3 [Vector2.new]
        5 MOVE                             R3 R0
        6 MOVE                             R4 R0
        7 CALL                             R2 2 -1
        8 CALL                             R1 -1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["setSelection"]
        9 GETIMPORT                        R3 K4 [Vector2.new]
       11 MOVE                             R4 R1
       12 MOVE                             R5 R0
       13 CALL                             R3 2 -1
       14 CALL                             R2 -1 0
       15 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["importerState"]
        5 GETTABLEKS                       R1 R1 K1 ["clips"]
        7 LOADNIL                          R2
        8 LOADNIL                          R3
        9 FORGPREP                         R1
       10 GETTABLEKS                       R6 R5 K2 ["number"]
       12 SETTABLE                         R5 R0 R6
       13 FORGLOOP                         R1 2 ; [-4]
       15 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useRef"]
       10 LOADNIL                          R3
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K3 ["useEventCallback"]
       15 NEWCLOSURE                       R4 P0
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R1
       18 CALL                             R3 1 1
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K4 ["createNextOrder"]
       22 CALL                             R4 0 1
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R5 R5 K3 ["useEventCallback"]
       26 NEWCLOSURE                       R6 P1
       27 CAPTURE                          VAL R0
       28 CALL                             R5 1 1
       29 GETUPVAL                         R6 2
       30 GETTABLEKS                       R6 R6 K3 ["useEventCallback"]
       32 NEWCLOSURE                       R7 P2
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R0
       35 CALL                             R6 1 1
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K5 ["useMemo"]
       39 NEWCLOSURE                       R8 P3
       40 CAPTURE                          VAL R0
       41 NEWTABLE                         R9 0 1
       43 GETTABLEKS                       R10 R0 K6 ["importerState"]
       45 GETTABLEKS                       R10 R10 K7 ["clips"]
       47 SETLIST                          R9 R10 1 [1]
       49 CALL                             R7 2 1
       50 NEWTABLE                         R8 0 0
       52 GETUPVAL                         R9 3
       53 GETTABLEKS                       R10 R0 K8 ["selection"]
       55 CALL                             R9 1 2
       56 GETTABLEKS                       R12 R0 K6 ["importerState"]
       58 GETTABLEKS                       R12 R12 K9 ["sourceIndexToClipNumbers"]
       60 GETTABLEKS                       R13 R0 K8 ["selection"]
       62 GETTABLEKS                       R13 R13 K10 ["X"]
       64 GETTABLE                         R11 R12 R13
       65 GETTABLEKS                       R12 R0 K11 ["sources"]
       67 LOADNIL                          R13
       68 LOADNIL                          R14
       69 FORGPREP                         R12
       70 GETTABLEKS                       R18 R0 K6 ["importerState"]
       72 GETTABLEKS                       R18 R18 K9 ["sourceIndexToClipNumbers"]
       74 GETTABLE                         R17 R18 R15
       75 MOVE                             R18 R17
       76 JUMPIFNOT                        R18 ; [+1]
       77 GETTABLE                         R18 R7 R17
       78 LOADB                            R20 1
       79 JUMPIFEQKNIL                     R17 ; [+5]
       81 JUMPIFNOTEQKNIL                  R18 ; [+2]
       83 LOADB                            R20 0 +1
       84 LOADB                            R20 1
       85 FASTCALL2K                       ASSERT R20 K12 ; [+4]
       87 LOADK                            R21 K12 ["Couldn't find clip from number"]
       88 GETIMPORT                        R19 K14 [assert]
       90 CALL                             R19 2 0
       91 LOADK                            R19 K15 ["Source%*"]
       92 MOVE                             R21 R15
       93 NAMECALL                         R19 R19 K16 ["format"]
       95 CALL                             R19 2 1
       96 GETUPVAL                         R20 0
       97 GETTABLEKS                       R20 R20 K17 ["createElement"]
       99 GETUPVAL                         R21 4
      100 DUPTABLE                         R22 K28 [{"source", "index", "layoutOrder", "clip", "isActiveClip", "clipDisplayName", "state", "onClicked", "onHovered", "startDragging"}]
      101 SETTABLEKS                       R16 R22 K18 ["source"]
      103 SETTABLEKS                       R15 R22 K19 ["index"]
      105 MOVE                             R23 R4
      106 CALL                             R23 0 1
      107 SETTABLEKS                       R23 R22 K20 ["layoutOrder"]
      109 SETTABLEKS                       R18 R22 K21 ["clip"]
      111 LOADB                            R23 0
      112 JUMPIFEQKNIL                     R17 ; [+5]
      114 JUMPIFEQ                         R17 R11 ; [+2]
      116 LOADB                            R23 0 +1
      117 LOADB                            R23 1
      118 SETTABLEKS                       R23 R22 K22 ["isActiveClip"]
      120 JUMPIFEQKNIL                     R18 ; [+14]
      122 JUMPIFEQKN                       R15 K29 [1] ; [+9]
      124 GETTABLEKS                       R25 R0 K6 ["importerState"]
      126 GETTABLEKS                       R25 R25 K9 ["sourceIndexToClipNumbers"]
      128 SUBK                             R26 R15 K29 [1]
      129 GETTABLE                         R24 R25 R26
      130 JUMPIFEQ                         R24 R17 ; [+4]
      132 GETTABLEKS                       R23 R18 K30 ["name"]
      134 JUMP                             ; [+1]
      135 LOADNIL                          R23
      136 SETTABLEKS                       R23 R22 K23 ["clipDisplayName"]
      138 GETTABLEKS                       R24 R0 K8 ["selection"]
      140 GETTABLEKS                       R24 R24 K10 ["X"]
      142 JUMPIFNOTEQ                      R24 R15 ; [+3]
      144 LOADK                            R23 K31 ["focused"]
      145 JUMP                             ; [+7]
      146 JUMPIFNOTLE                      R9 R15 ; [+5]
      148 JUMPIFNOTLE                      R15 R10 ; [+3]
      150 LOADK                            R23 K32 ["selected"]
      151 JUMP                             ; [+1]
      152 LOADNIL                          R23
      153 SETTABLEKS                       R23 R22 K24 ["state"]
      155 SETTABLEKS                       R5 R22 K25 ["onClicked"]
      157 SETTABLEKS                       R6 R22 K26 ["onHovered"]
      159 SETTABLEKS                       R3 R22 K27 ["startDragging"]
      161 CALL                             R20 2 1
      162 SETTABLE                         R20 R8 R19
      163 FORGLOOP                         R12 2 ; [-94]
      165 GETUPVAL                         R12 0
      166 GETTABLEKS                       R12 R12 K17 ["createElement"]
      168 GETUPVAL                         R13 5
      169 GETTABLEKS                       R13 R13 K33 ["View"]
      171 DUPTABLE                         R14 K36 [{["tag"] = "row align-x-center align-y-center size-full auto-y"}]
      172 GETUPVAL                         R15 0
      173 GETTABLEKS                       R15 R15 K17 ["createElement"]
      175 GETUPVAL                         R16 5
      176 GETTABLEKS                       R16 R16 K33 ["View"]
      178 DUPTABLE                         R17 K38 [{["tag"] = "auto-xy gap-xsmall wrap row"}]
      179 MOVE                             R18 R8
      180 CALL                             R15 3 -1
      181 CALL                             R12 -1 -1
      182 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Components"]
       20 GETTABLEKS                       R3 R3 K10 ["MouseContext"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["React"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["ReactUtils"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K8 ["Src"]
       41 GETTABLEKS                       R6 R6 K9 ["Components"]
       43 GETTABLEKS                       R6 R6 K13 ["Importer"]
       45 GETTABLEKS                       R6 R6 K14 ["SourceCell"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Src"]
       52 GETTABLEKS                       R7 R7 K15 ["Types"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K8 ["Src"]
       59 GETTABLEKS                       R8 R8 K16 ["Libraries"]
       61 GETTABLEKS                       R8 R8 K17 ["minMax"]
       63 CALL                             R7 1 1
       64 DUPCLOSURE                       R8 K18 [PROTO_4]
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R7
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R1
       71 RETURN                           R8 1
