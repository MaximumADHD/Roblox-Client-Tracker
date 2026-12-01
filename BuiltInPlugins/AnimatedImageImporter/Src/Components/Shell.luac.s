PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R1 K2 ["useStudioOverride"]
        9 GETIMPORT                        R3 K6 [Enum.StudioAction.Undo]
       11 GETTABLEKS                       R4 R0 K7 ["undo"]
       13 CALL                             R2 2 0
       14 GETTABLEKS                       R2 R1 K2 ["useStudioOverride"]
       16 GETIMPORT                        R3 K9 [Enum.StudioAction.Redo]
       18 GETTABLEKS                       R4 R0 K10 ["redo"]
       20 CALL                             R2 2 0
       21 LOADNIL                          R2
       22 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["Components"]
       10 GETTABLEKS                       R3 R3 K3 ["Dialog"]
       12 DUPTABLE                         R4 K13 [{["uri"], ["type"] = "Default", ["primaryAction"], ["secondaryAction"], ["escapeAction"], ["footerContent"], ["width"] = 1280}]
       13 GETTABLEKS                       R5 R0 K4 ["uri"]
       15 SETTABLEKS                       R5 R4 K4 ["uri"]
       17 GETTABLEKS                       R5 R0 K7 ["primaryAction"]
       19 SETTABLEKS                       R5 R4 K7 ["primaryAction"]
       21 GETTABLEKS                       R5 R0 K8 ["secondaryAction"]
       23 SETTABLEKS                       R5 R4 K8 ["secondaryAction"]
       25 DUPTABLE                         R5 K15 [{"uri", "onClose"}]
       26 GETTABLEKS                       R6 R0 K4 ["uri"]
       28 SETTABLEKS                       R6 R5 K4 ["uri"]
       30 GETTABLEKS                       R6 R0 K14 ["onClose"]
       32 SETTABLEKS                       R6 R5 K14 ["onClose"]
       34 SETTABLEKS                       R5 R4 K9 ["escapeAction"]
       36 GETTABLEKS                       R5 R0 K10 ["footerContent"]
       38 SETTABLEKS                       R5 R4 K10 ["footerContent"]
       40 DUPTABLE                         R5 K18 [{"HistoryOverrides", "Contents"}]
       41 GETUPVAL                         R6 1
       42 GETTABLEKS                       R6 R6 K1 ["createElement"]
       44 GETUPVAL                         R7 3
       45 DUPTABLE                         R8 K21 [{"undo", "redo"}]
       46 GETTABLEKS                       R9 R0 K19 ["undo"]
       48 SETTABLEKS                       R9 R8 K19 ["undo"]
       50 GETTABLEKS                       R9 R0 K20 ["redo"]
       52 SETTABLEKS                       R9 R8 K20 ["redo"]
       54 CALL                             R6 2 1
       55 SETTABLEKS                       R6 R5 K16 ["HistoryOverrides"]
       57 GETUPVAL                         R6 1
       58 GETTABLEKS                       R6 R6 K1 ["createElement"]
       60 GETUPVAL                         R7 4
       61 GETTABLEKS                       R7 R7 K22 ["Provider"]
       63 NEWTABLE                         R8 0 0
       65 GETUPVAL                         R9 1
       66 GETTABLEKS                       R9 R9 K1 ["createElement"]
       68 GETUPVAL                         R10 5
       69 GETTABLEKS                       R10 R10 K23 ["View"]
       71 DUPTABLE                         R11 K25 [{"Size"}]
       72 GETIMPORT                        R12 K28 [UDim2.new]
       74 LOADN                            R13 1
       75 LOADN                            R14 0
       76 LOADN                            R15 0
       77 LOADN                            R16 600
       78 CALL                             R12 4 1
       79 SETTABLEKS                       R12 R11 K24 ["Size"]
       81 DUPTABLE                         R12 K31 [{"MouseTracker", "Row"}]
       82 GETUPVAL                         R13 1
       83 GETTABLEKS                       R13 R13 K1 ["createElement"]
       85 GETUPVAL                         R14 4
       86 GETTABLEKS                       R14 R14 K32 ["Tracker"]
       88 CALL                             R13 1 1
       89 SETTABLEKS                       R13 R12 K29 ["MouseTracker"]
       91 GETUPVAL                         R13 1
       92 GETTABLEKS                       R13 R13 K1 ["createElement"]
       94 GETUPVAL                         R14 5
       95 GETTABLEKS                       R14 R14 K23 ["View"]
       97 DUPTABLE                         R15 K36 [{["tag"] = "gap-large row size-full", ["testId"]}]
       98 GETTABLEKS                       R16 R0 K35 ["testId"]
      100 SETTABLEKS                       R16 R15 K35 ["testId"]
      102 DUPTABLE                         R16 K39 [{"Left", "Right"}]
      103 GETUPVAL                         R17 1
      104 GETTABLEKS                       R17 R17 K1 ["createElement"]
      106 GETUPVAL                         R18 5
      107 GETTABLEKS                       R18 R18 K40 ["ScrollView"]
      109 DUPTABLE                         R19 K44 [{["scroll"], ["LayoutOrder"], ["tag"] = "size-0-full fill radius-medium bg-surface-100 padding-xxlarge"}]
      110 DUPTABLE                         R20 K48 [{"AutomaticCanvasSize", "ScrollingDirection", "CanvasSize"}]
      111 GETIMPORT                        R21 K52 [Enum.AutomaticSize.Y]
      113 SETTABLEKS                       R21 R20 K45 ["AutomaticCanvasSize"]
      115 GETIMPORT                        R21 K53 [Enum.ScrollingDirection.Y]
      117 SETTABLEKS                       R21 R20 K46 ["ScrollingDirection"]
      119 GETIMPORT                        R21 K28 [UDim2.new]
      121 CALL                             R21 0 1
      122 SETTABLEKS                       R21 R20 K47 ["CanvasSize"]
      124 SETTABLEKS                       R20 R19 K41 ["scroll"]
      126 MOVE                             R20 R1
      127 CALL                             R20 0 1
      128 SETTABLEKS                       R20 R19 K42 ["LayoutOrder"]
      130 GETTABLEKS                       R20 R0 K54 ["left"]
      132 CALL                             R17 3 1
      133 SETTABLEKS                       R17 R16 K37 ["Left"]
      135 GETUPVAL                         R17 1
      136 GETTABLEKS                       R17 R17 K1 ["createElement"]
      138 GETUPVAL                         R18 5
      139 GETTABLEKS                       R18 R18 K23 ["View"]
      141 DUPTABLE                         R19 K56 [{["LayoutOrder"], ["Size"], ["tag"] = "col gap-large"}]
      142 MOVE                             R20 R1
      143 CALL                             R20 0 1
      144 SETTABLEKS                       R20 R19 K42 ["LayoutOrder"]
      146 GETIMPORT                        R20 K28 [UDim2.new]
      148 LOADN                            R21 0
      149 LOADN                            R22 250
      150 LOADN                            R23 1
      151 LOADN                            R24 0
      152 CALL                             R20 4 1
      153 SETTABLEKS                       R20 R19 K24 ["Size"]
      155 DUPTABLE                         R20 K58 [{"Title", "Contents"}]
      156 GETUPVAL                         R21 1
      157 GETTABLEKS                       R21 R21 K1 ["createElement"]
      159 GETUPVAL                         R22 5
      160 GETTABLEKS                       R22 R22 K59 ["Text"]
      162 DUPTABLE                         R23 K62 [{["Text"], ["testId"] = "ShellTitle", ["LayoutOrder"], ["tag"] = "auto-xy padding-x-small content-emphasis text-title-medium"}]
      163 GETTABLEKS                       R24 R0 K63 ["title"]
      165 SETTABLEKS                       R24 R23 K59 ["Text"]
      167 MOVE                             R24 R1
      168 CALL                             R24 0 1
      169 SETTABLEKS                       R24 R23 K42 ["LayoutOrder"]
      171 CALL                             R21 2 1
      172 SETTABLEKS                       R21 R20 K57 ["Title"]
      174 GETUPVAL                         R21 1
      175 GETTABLEKS                       R21 R21 K1 ["createElement"]
      177 GETUPVAL                         R22 5
      178 GETTABLEKS                       R22 R22 K23 ["View"]
      180 DUPTABLE                         R23 K65 [{["LayoutOrder"], ["tag"] = "size-full-0 fill"}]
      181 MOVE                             R24 R1
      182 CALL                             R24 0 1
      183 SETTABLEKS                       R24 R23 K42 ["LayoutOrder"]
      185 GETTABLEKS                       R24 R0 K66 ["right"]
      187 CALL                             R21 3 1
      188 SETTABLEKS                       R21 R20 K17 ["Contents"]
      190 CALL                             R17 3 1
      191 SETTABLEKS                       R17 R16 K38 ["Right"]
      193 CALL                             R13 3 1
      194 SETTABLEKS                       R13 R12 K30 ["Row"]
      196 CALL                             R9 3 -1
      197 CALL                             R6 -1 1
      198 SETTABLEKS                       R6 R5 K17 ["Contents"]
      200 CALL                             R2 3 -1
      201 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["ActionOverrideContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K7 ["Components"]
       29 GETTABLEKS                       R4 R4 K11 ["MouseContext"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Packages"]
       36 GETTABLEKS                       R5 R5 K12 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Packages"]
       43 GETTABLEKS                       R6 R6 K13 ["ReactUtils"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K9 ["Packages"]
       50 GETTABLEKS                       R7 R7 K14 ["StudioFoundation"]
       52 CALL                             R6 1 1
       53 DUPCLOSURE                       R7 K15 [PROTO_0]
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R1
       56 DUPCLOSURE                       R8 K16 [PROTO_1]
       57 CAPTURE                          VAL R5
       58 CAPTURE                          VAL R4
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R3
       62 CAPTURE                          VAL R2
       63 RETURN                           R8 1
