PROTO_0:
        0 LOADN                            R4 1
        1 GETUPVAL                         R6 0
        2 GETTABLEKS                       R6 R6 K0 ["importerState"]
        4 GETTABLEKS                       R6 R6 K1 ["sources"]
        6 LENGTH                           R5 R6
        7 FASTCALL3                        MATH_CLAMP R0 R4 R5
        9 MOVE                             R3 R0
       10 GETIMPORT                        R2 K4 [math.clamp]
       12 CALL                             R2 3 1
       13 MOVE                             R0 R2
       14 GETUPVAL                         R6 0
       15 GETTABLEKS                       R6 R6 K0 ["importerState"]
       17 GETTABLEKS                       R6 R6 K1 ["sources"]
       19 LENGTH                           R5 R6
       20 FASTCALL3                        MATH_CLAMP R1 R0 R5
       22 MOVE                             R3 R1
       23 MOVE                             R4 R0
       24 GETIMPORT                        R2 K4 [math.clamp]
       26 CALL                             R2 3 1
       27 MOVE                             R1 R2
       28 GETIMPORT                        R2 K7 [Vector2.new]
       30 GETUPVAL                         R4 0
       31 GETTABLEKS                       R4 R4 K8 ["selection"]
       33 GETTABLEKS                       R4 R4 K9 ["X"]
       35 FASTCALL3                        MATH_CLAMP R4 R0 R1
       37 MOVE                             R5 R0
       38 MOVE                             R6 R1
       39 GETIMPORT                        R3 K4 [math.clamp]
       41 CALL                             R3 3 1
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K8 ["selection"]
       45 GETTABLEKS                       R5 R5 K10 ["Y"]
       47 FASTCALL3                        MATH_CLAMP R5 R0 R1
       49 MOVE                             R6 R0
       50 MOVE                             R7 R1
       51 GETIMPORT                        R4 K4 [math.clamp]
       53 CALL                             R4 3 1
       54 CALL                             R2 2 1
       55 GETUPVAL                         R3 0
       56 GETTABLEKS                       R3 R3 K8 ["selection"]
       58 JUMPIFEQ                         R2 R3 ; [+6]
       60 GETUPVAL                         R3 0
       61 GETTABLEKS                       R3 R3 K11 ["setSelection"]
       63 MOVE                             R4 R2
       64 CALL                             R3 1 0
       65 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["clipNumber"]
        5 CALL                             R2 2 2
        6 JUMPIFNOTEQKNIL                  R3 ; [+2]
        8 RETURN                           R0 1
        9 GETUPVAL                         R4 2
       10 MOVE                             R5 R0
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K0 ["clipNumber"]
       14 FASTCALL2                        MATH_MIN R1 R3 ; [+5]
       16 MOVE                             R8 R1
       17 MOVE                             R9 R3
       18 GETIMPORT                        R7 K3 [math.min]
       20 CALL                             R7 2 1
       21 MOVE                             R8 R3
       22 CALL                             R4 4 -1
       23 RETURN                           R4 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["clipNumber"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKNIL                  R2 ; [+2]
        8 RETURN                           R0 1
        9 GETUPVAL                         R3 2
       10 MOVE                             R4 R0
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K0 ["clipNumber"]
       14 MOVE                             R6 R2
       15 FASTCALL2                        MATH_MAX R1 R2 ; [+5]
       17 MOVE                             R8 R1
       18 MOVE                             R9 R2
       19 GETIMPORT                        R7 K3 [math.max]
       21 CALL                             R7 2 1
       22 CALL                             R3 4 -1
       23 RETURN                           R3 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R4 1
        2 FASTCALL2                        MATH_MIN R0 R4 ; [+4]
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [math.min]
        7 CALL                             R2 2 1
        8 GETUPVAL                         R3 1
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R5 1
        3 FASTCALL2                        MATH_MAX R0 R5 ; [+4]
        5 MOVE                             R4 R0
        6 GETIMPORT                        R3 K2 [math.max]
        8 CALL                             R3 2 1
        9 CALL                             R1 2 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Contexts"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R2 R2 K3 ["Context"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R3 R0 K4 ["importerState"]
       14 GETTABLEKS                       R4 R0 K5 ["clipNumber"]
       16 CALL                             R2 2 2
       17 LOADB                            R5 0
       18 JUMPIFEQKNIL                     R2 ; [+5]
       20 JUMPIFNOTEQKNIL                  R3 ; [+2]
       22 LOADB                            R5 0 +1
       23 LOADB                            R5 1
       24 FASTCALL2K                       ASSERT R5 K6 ; [+4]
       26 LOADK                            R6 K6 ["Selected clip has no frames"]
       27 GETIMPORT                        R4 K8 [assert]
       29 CALL                             R4 2 0
       30 GETUPVAL                         R4 3
       31 GETTABLEKS                       R4 R4 K9 ["useEventCallback"]
       33 NEWCLOSURE                       R5 P0
       34 CAPTURE                          VAL R0
       35 CALL                             R4 1 1
       36 GETUPVAL                         R5 3
       37 GETTABLEKS                       R5 R5 K9 ["useEventCallback"]
       39 NEWCLOSURE                       R6 P1
       40 CAPTURE                          UPVAL U2
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U4
       43 CALL                             R5 1 1
       44 GETUPVAL                         R6 3
       45 GETTABLEKS                       R6 R6 K9 ["useEventCallback"]
       47 NEWCLOSURE                       R7 P2
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          VAL R0
       50 CAPTURE                          UPVAL U4
       51 CALL                             R6 1 1
       52 GETUPVAL                         R7 3
       53 GETTABLEKS                       R7 R7 K9 ["useEventCallback"]
       55 NEWCLOSURE                       R8 P3
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R3
       58 CALL                             R7 1 1
       59 GETUPVAL                         R8 3
       60 GETTABLEKS                       R8 R8 K9 ["useEventCallback"]
       62 NEWCLOSURE                       R9 P4
       63 CAPTURE                          VAL R4
       64 CAPTURE                          VAL R2
       65 CALL                             R8 1 1
       66 GETUPVAL                         R9 3
       67 GETTABLEKS                       R9 R9 K10 ["createNextOrder"]
       69 CALL                             R9 0 1
       70 GETUPVAL                         R10 0
       71 GETTABLEKS                       R10 R10 K11 ["createElement"]
       73 GETUPVAL                         R11 5
       74 DUPTABLE                         R12 K14 [{"text", "layoutOrder"}]
       75 LOADK                            R15 K15 ["Importer"]
       76 LOADK                            R16 K16 ["Frames"]
       77 NAMECALL                         R13 R1 K17 ["getText"]
       79 CALL                             R13 3 1
       80 SETTABLEKS                       R13 R12 K12 ["text"]
       82 GETTABLEKS                       R13 R0 K13 ["layoutOrder"]
       84 SETTABLEKS                       R13 R12 K13 ["layoutOrder"]
       86 DUPTABLE                         R13 K19 [{"Inputs"}]
       87 GETUPVAL                         R14 0
       88 GETTABLEKS                       R14 R14 K11 ["createElement"]
       90 GETUPVAL                         R15 6
       91 GETTABLEKS                       R15 R15 K20 ["View"]
       93 DUPTABLE                         R16 K23 [{["tag"] = "row gap-xsmall size-full-0 auto-y"}]
       94 DUPTABLE                         R17 K26 [{"First", "Last"}]
       95 GETUPVAL                         R18 0
       96 GETTABLEKS                       R18 R18 K11 ["createElement"]
       98 GETUPVAL                         R19 6
       99 GETTABLEKS                       R19 R19 K20 ["View"]
      101 DUPTABLE                         R20 K29 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
      102 MOVE                             R21 R9
      103 CALL                             R21 0 1
      104 SETTABLEKS                       R21 R20 K28 ["LayoutOrder"]
      106 GETUPVAL                         R21 0
      107 GETTABLEKS                       R21 R21 K11 ["createElement"]
      109 GETUPVAL                         R22 7
      110 DUPTABLE                         R23 K39 [{["value"], ["testId"] = "ClipFirstFrame", ["historyState"], ["getNextState"], ["onChanged"], ["minimum"] = 1, ["maximum"]}]
      111 SETTABLEKS                       R2 R23 K30 ["value"]
      113 GETTABLEKS                       R24 R0 K33 ["historyState"]
      115 SETTABLEKS                       R24 R23 K33 ["historyState"]
      117 SETTABLEKS                       R5 R23 K34 ["getNextState"]
      119 SETTABLEKS                       R7 R23 K35 ["onChanged"]
      121 SETTABLEKS                       R3 R23 K38 ["maximum"]
      123 CALL                             R21 2 -1
      124 CALL                             R18 -1 1
      125 SETTABLEKS                       R18 R17 K24 ["First"]
      127 GETUPVAL                         R18 0
      128 GETTABLEKS                       R18 R18 K11 ["createElement"]
      130 GETUPVAL                         R19 6
      131 GETTABLEKS                       R19 R19 K20 ["View"]
      133 DUPTABLE                         R20 K29 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
      134 MOVE                             R21 R9
      135 CALL                             R21 0 1
      136 SETTABLEKS                       R21 R20 K28 ["LayoutOrder"]
      138 GETUPVAL                         R21 0
      139 GETTABLEKS                       R21 R21 K11 ["createElement"]
      141 GETUPVAL                         R22 7
      142 DUPTABLE                         R23 K41 [{["value"], ["testId"] = "ClipLastFrame", ["historyState"], ["getNextState"], ["onChanged"], ["minimum"], ["maximum"]}]
      143 SETTABLEKS                       R3 R23 K30 ["value"]
      145 GETTABLEKS                       R24 R0 K33 ["historyState"]
      147 SETTABLEKS                       R24 R23 K33 ["historyState"]
      149 SETTABLEKS                       R6 R23 K34 ["getNextState"]
      151 SETTABLEKS                       R8 R23 K35 ["onChanged"]
      153 SETTABLEKS                       R2 R23 K36 ["minimum"]
      155 GETTABLEKS                       R25 R0 K4 ["importerState"]
      157 GETTABLEKS                       R25 R25 K42 ["sources"]
      159 LENGTH                           R24 R25
      160 SETTABLEKS                       R24 R23 K38 ["maximum"]
      162 CALL                             R21 2 -1
      163 CALL                             R18 -1 1
      164 SETTABLEKS                       R18 R17 K25 ["Last"]
      166 CALL                             R14 3 1
      167 SETTABLEKS                       R14 R13 K18 ["Inputs"]
      169 CALL                             R10 3 -1
      170 RETURN                           R10 -1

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
       20 GETTABLEKS                       R3 R3 K10 ["HistoryNumberInput"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Components"]
       29 GETTABLEKS                       R4 R4 K11 ["MetadataRow"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Packages"]
       36 GETTABLEKS                       R5 R5 K12 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Packages"]
       43 GETTABLEKS                       R6 R6 K13 ["ReactUtils"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K6 ["Packages"]
       50 GETTABLEKS                       R7 R7 K14 ["StudioFoundation"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K8 ["Src"]
       57 GETTABLEKS                       R8 R8 K15 ["Types"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K8 ["Src"]
       64 GETTABLEKS                       R9 R9 K16 ["Libraries"]
       66 GETTABLEKS                       R9 R9 K17 ["getClipFrameRange"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K8 ["Src"]
       73 GETTABLEKS                       R10 R10 K16 ["Libraries"]
       75 GETTABLEKS                       R10 R10 K18 ["setClipFrameRange"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K5 [require]
       80 GETTABLEKS                       R11 R0 K8 ["Src"]
       82 GETTABLEKS                       R11 R11 K16 ["Libraries"]
       84 GETTABLEKS                       R11 R11 K19 ["useHistoryState"]
       86 CALL                             R10 1 1
       87 DUPCLOSURE                       R11 K20 [PROTO_5]
       88 CAPTURE                          VAL R4
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R8
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R9
       93 CAPTURE                          VAL R3
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R2
       96 RETURN                           R11 1
