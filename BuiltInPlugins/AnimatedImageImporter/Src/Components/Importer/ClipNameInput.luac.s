PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectedClipNumber"]
        3 GETTABLEKS                       R0 R0 K1 ["type"]
        5 JUMPIFEQKS                       R0 K2 ["single"] ; [+3]
        7 LOADNIL                          R0
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K3 ["clips"]
       12 LOADNIL                          R1
       13 LOADNIL                          R2
       14 FORGPREP                         R0
       15 GETTABLEKS                       R5 R4 K4 ["number"]
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K0 ["selectedClipNumber"]
       20 GETTABLEKS                       R6 R6 K4 ["number"]
       22 JUMPIFNOTEQ                      R5 R6 ; [+2]
       24 RETURN                           R4 1
       25 FORGLOOP                         R0 2 ; [-11]
       27 LOADNIL                          R0
       28 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R0 R1
        5 GETIMPORT                        R1 K2 [table.clone]
        7 GETTABLEKS                       R2 R0 K3 ["clips"]
        9 CALL                             R1 1 1
       10 SETTABLEKS                       R1 R0 K3 ["clips"]
       12 GETTABLEKS                       R2 R0 K3 ["clips"]
       14 GETUPVAL                         R3 0
       15 GETTABLE                         R1 R2 R3
       16 JUMPIFNOTEQKNIL                  R1 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       22 LOADK                            R4 K4 ["Couldn't find clip we're editing"]
       23 GETIMPORT                        R2 K6 [assert]
       25 CALL                             R2 2 0
       26 GETIMPORT                        R2 K2 [table.clone]
       28 MOVE                             R3 R1
       29 CALL                             R2 1 1
       30 MOVE                             R1 R2
       31 GETUPVAL                         R2 1
       32 SETTABLEKS                       R2 R1 K7 ["name"]
       34 GETTABLEKS                       R2 R0 K3 ["clips"]
       36 GETUPVAL                         R3 0
       37 SETTABLE                         R1 R2 R3
       38 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["selectedClipNumber"]
        3 GETTABLEKS                       R1 R1 K1 ["type"]
        5 JUMPIFEQKS                       R1 K2 ["multiple"] ; [+4]
        7 GETUPVAL                         R1 1
        8 JUMPIFNOTEQ                      R0 R1 ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K0 ["selectedClipNumber"]
       14 GETTABLEKS                       R2 R2 K1 ["type"]
       16 JUMPIFNOTEQKS                    R2 K3 ["single"] ; [+7]
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K0 ["selectedClipNumber"]
       21 GETTABLEKS                       R1 R1 K4 ["number"]
       23 JUMP                             ; [+1]
       24 LOADNIL                          R1
       25 LOADB                            R2 0
       26 LOADNIL                          R3
       27 GETUPVAL                         R4 2
       28 GETTABLEKS                       R4 R4 K5 ["clips"]
       30 LOADNIL                          R5
       31 LOADNIL                          R6
       32 FORGPREP                         R4
       33 GETTABLEKS                       R9 R8 K4 ["number"]
       35 JUMPIFNOTEQ                      R9 R1 ; [+3]
       37 MOVE                             R3 R7
       38 JUMP                             ; [+5]
       39 GETTABLEKS                       R9 R8 K6 ["name"]
       41 JUMPIFNOTEQ                      R9 R0 ; [+2]
       43 LOADB                            R2 1
       44 FORGLOOP                         R4 2 ; [-12]
       46 LOADB                            R5 1
       47 JUMPIFEQKNIL                     R1 ; [+5]
       49 JUMPIFNOTEQKNIL                  R3 ; [+2]
       51 LOADB                            R5 0 +1
       52 LOADB                            R5 1
       53 FASTCALL2K                       ASSERT R5 K7 ; [+4]
       55 LOADK                            R6 K7 ["Couldn't find clip we're editing"]
       56 GETIMPORT                        R4 K9 [assert]
       58 CALL                             R4 2 0
       59 MOVE                             R4 R2
       60 JUMPIF                           R4 ; [+9]
       61 GETIMPORT                        R5 K12 [string.match]
       63 MOVE                             R6 R0
       64 LOADK                            R7 K13 ["^%s*$"]
       65 CALL                             R5 2 1
       66 JUMPIFNOTEQKNIL                  R5 ; [+2]
       68 LOADB                            R4 0 +1
       69 LOADB                            R4 1
       70 JUMPIFEQKNIL                     R3 ; [+17]
       72 JUMPIF                           R4 ; [+15]
       73 GETUPVAL                         R6 2
       74 GETTABLEKS                       R6 R6 K5 ["clips"]
       76 GETTABLE                         R5 R6 R3
       77 GETTABLEKS                       R5 R5 K6 ["name"]
       79 JUMPIFEQ                         R5 R0 ; [+8]
       81 GETUPVAL                         R5 3
       82 GETTABLEKS                       R5 R5 K14 ["set"]
       84 NEWCLOSURE                       R6 P0
       85 CAPTURE                          REF R3
       86 CAPTURE                          VAL R0
       87 CALL                             R5 1 0
       88 GETUPVAL                         R5 4
       89 DUPTABLE                         R6 K17 [{"text", "isInvalid"}]
       90 SETTABLEKS                       R0 R6 K15 ["text"]
       92 SETTABLEKS                       R4 R6 K16 ["isInvalid"]
       94 CALL                             R5 1 0
       95 CLOSEUPVALS                      R3
       96 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["clips"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 GETTABLEKS                       R6 R5 K1 ["name"]
        7 GETUPVAL                         R7 0
        8 JUMPIFNOTEQ                      R6 R7 ; [+2]
       10 RETURN                           R0 1
       11 FORGLOOP                         R1 2 ; [-7]
       13 GETUPVAL                         R1 1
       14 MOVE                             R2 R0
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K2 ["selection"]
       18 GETUPVAL                         R4 0
       19 CALL                             R1 3 -1
       20 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["finish"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["selectedClipNumber"]
        7 GETTABLEKS                       R0 R0 K2 ["type"]
        9 JUMPIFNOTEQKS                    R0 K3 ["none"] ; [+21]
       11 GETUPVAL                         R0 2
       12 JUMPIFEQKNIL                     R0 ; [+18]
       14 GETUPVAL                         R0 2
       15 GETTABLEKS                       R0 R0 K4 ["isInvalid"]
       17 JUMPIF                           R0 ; [+13]
       18 GETUPVAL                         R0 2
       19 GETTABLEKS                       R0 R0 K5 ["text"]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K6 ["historyState"]
       24 GETTABLEKS                       R1 R1 K7 ["set"]
       26 NEWCLOSURE                       R2 P0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          UPVAL U1
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Contexts"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R2 R2 K3 ["Context"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K4 ["useSignalState"]
       14 GETTABLEKS                       R3 R0 K5 ["historyState"]
       16 GETTABLEKS                       R3 R3 K6 ["observeValue"]
       18 CALL                             R2 1 1
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K7 ["useMemo"]
       22 NEWCLOSURE                       R4 P0
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R2
       25 NEWTABLE                         R5 0 2
       27 GETTABLEKS                       R6 R2 K8 ["clips"]
       29 GETTABLEKS                       R7 R0 K9 ["selectedClipNumber"]
       31 SETLIST                          R5 R6 2 [1]
       33 CALL                             R3 2 1
       34 GETUPVAL                         R4 3
       35 GETTABLEKS                       R4 R4 K10 ["useStagnatingState"]
       37 MOVE                             R5 R3
       38 JUMPIFNOT                        R5 ; [+5]
       39 DUPTABLE                         R5 K14 [{["text"], ["isInvalid"] = False}]
       40 GETTABLEKS                       R6 R3 K15 ["name"]
       42 SETTABLEKS                       R6 R5 K11 ["text"]
       44 NEWTABLE                         R6 0 3
       46 LOADB                            R7 0
       47 GETTABLEKS                       R8 R0 K9 ["selectedClipNumber"]
       49 GETTABLEKS                       R8 R8 K16 ["type"]
       51 JUMPIFNOTEQKS                    R8 K17 ["single"] ; [+5]
       53 GETTABLEKS                       R7 R0 K9 ["selectedClipNumber"]
       55 GETTABLEKS                       R7 R7 K18 ["number"]
       57 GETTABLEKS                       R8 R0 K19 ["selection"]
       59 MOVE                             R9 R3
       60 JUMPIFNOT                        R9 ; [+2]
       61 GETTABLEKS                       R9 R3 K15 ["name"]
       63 SETLIST                          R6 R7 3 [1]
       65 CALL                             R4 2 2
       66 GETTABLEKS                       R7 R0 K9 ["selectedClipNumber"]
       68 GETTABLEKS                       R7 R7 K16 ["type"]
       70 JUMPIFNOTEQKS                    R7 K20 ["multiple"] ; [+7]
       72 LOADK                            R8 K21 ["Common"]
       73 LOADK                            R9 K22 ["Multiple"]
       74 NAMECALL                         R6 R1 K23 ["getText"]
       76 CALL                             R6 3 1
       77 JUMP                             ; [+6]
       78 JUMPIFNOTEQKNIL                  R4 ; [+3]
       80 LOADK                            R6 K24 [""]
       81 JUMP                             ; [+2]
       82 GETTABLEKS                       R6 R4 K11 ["text"]
       84 GETUPVAL                         R7 4
       85 GETTABLEKS                       R8 R0 K5 ["historyState"]
       87 CALL                             R7 1 1
       88 GETUPVAL                         R8 3
       89 GETTABLEKS                       R8 R8 K25 ["useEventCallback"]
       91 NEWCLOSURE                       R9 P1
       92 CAPTURE                          VAL R0
       93 CAPTURE                          VAL R6
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R7
       96 CAPTURE                          VAL R5
       97 CALL                             R8 1 1
       98 GETUPVAL                         R9 3
       99 GETTABLEKS                       R9 R9 K25 ["useEventCallback"]
      101 NEWCLOSURE                       R10 P2
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R0
      104 CAPTURE                          VAL R4
      105 CAPTURE                          UPVAL U5
      106 CALL                             R9 1 1
      107 LOADB                            R10 0
      108 JUMPIFEQKNIL                     R4 ; [+3]
      110 GETTABLEKS                       R10 R4 K12 ["isInvalid"]
      112 GETUPVAL                         R11 0
      113 GETTABLEKS                       R11 R11 K26 ["createElement"]
      115 GETUPVAL                         R12 0
      116 GETTABLEKS                       R12 R12 K27 ["Fragment"]
      118 LOADNIL                          R13
      119 DUPTABLE                         R14 K30 [{"TextInput", "ErrorMarker"}]
      120 GETUPVAL                         R15 0
      121 GETTABLEKS                       R15 R15 K26 ["createElement"]
      123 GETUPVAL                         R16 6
      124 GETTABLEKS                       R16 R16 K28 ["TextInput"]
      126 DUPTABLE                         R17 K41 [{["text"], ["label"] = "", ["isDisabled"], ["hasError"], ["size"], ["variant"], ["width"], ["textBoxRef"], ["focusBehavior"], ["onFocusLost"], ["onChanged"]}]
      127 SETTABLEKS                       R6 R17 K11 ["text"]
      129 GETTABLEKS                       R19 R0 K9 ["selectedClipNumber"]
      131 GETTABLEKS                       R19 R19 K16 ["type"]
      133 JUMPIFEQKS                       R19 K20 ["multiple"] ; [+2]
      135 LOADB                            R18 0 +1
      136 LOADB                            R18 1
      137 SETTABLEKS                       R18 R17 K32 ["isDisabled"]
      139 SETTABLEKS                       R10 R17 K33 ["hasError"]
      141 GETUPVAL                         R18 6
      142 GETTABLEKS                       R18 R18 K42 ["Enums"]
      144 GETTABLEKS                       R18 R18 K43 ["InputSize"]
      146 GETTABLEKS                       R18 R18 K44 ["XSmall"]
      148 SETTABLEKS                       R18 R17 K34 ["size"]
      150 GETUPVAL                         R18 6
      151 GETTABLEKS                       R18 R18 K42 ["Enums"]
      153 GETTABLEKS                       R18 R18 K45 ["InputVariant"]
      155 GETTABLEKS                       R18 R18 K46 ["Contrast"]
      157 SETTABLEKS                       R18 R17 K35 ["variant"]
      159 GETIMPORT                        R18 K49 [UDim.new]
      161 LOADN                            R19 1
      162 LOADN                            R20 0
      163 CALL                             R18 2 1
      164 SETTABLEKS                       R18 R17 K36 ["width"]
      166 GETTABLEKS                       R18 R0 K37 ["textBoxRef"]
      168 SETTABLEKS                       R18 R17 K37 ["textBoxRef"]
      170 GETUPVAL                         R18 6
      171 GETTABLEKS                       R18 R18 K42 ["Enums"]
      173 GETTABLEKS                       R18 R18 K50 ["InputFocusBehavior"]
      175 GETTABLEKS                       R18 R18 K51 ["Highlight"]
      177 SETTABLEKS                       R18 R17 K38 ["focusBehavior"]
      179 SETTABLEKS                       R9 R17 K39 ["onFocusLost"]
      181 SETTABLEKS                       R8 R17 K40 ["onChanged"]
      183 CALL                             R15 2 1
      184 SETTABLEKS                       R15 R14 K28 ["TextInput"]
      186 JUMPIFNOT                        R10 ; [+13]
      187 GETUPVAL                         R15 0
      188 GETTABLEKS                       R15 R15 K26 ["createElement"]
      190 LOADK                            R16 K52 ["Folder"]
      191 NEWTABLE                         R17 1 0
      193 GETUPVAL                         R18 0
      194 GETTABLEKS                       R18 R18 K53 ["Tag"]
      196 LOADK                            R19 K54 ["data-testid=ClipNameError"]
      197 SETTABLE                         R19 R17 R18
      198 CALL                             R15 2 1
      199 JUMP                             ; [+1]
      200 LOADNIL                          R15
      201 SETTABLEKS                       R15 R14 K29 ["ErrorMarker"]
      203 CALL                             R11 3 -1
      204 RETURN                           R11 -1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["SignalsReact"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K12 ["Src"]
       46 GETTABLEKS                       R7 R7 K13 ["Types"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K12 ["Src"]
       53 GETTABLEKS                       R8 R8 K14 ["Libraries"]
       55 GETTABLEKS                       R8 R8 K15 ["createClip"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K12 ["Src"]
       62 GETTABLEKS                       R9 R9 K14 ["Libraries"]
       64 GETTABLEKS                       R9 R9 K16 ["useHistoryRecording"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K12 ["Src"]
       71 GETTABLEKS                       R10 R10 K14 ["Libraries"]
       73 GETTABLEKS                       R10 R10 K17 ["useHistoryState"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K5 [require]
       78 GETTABLEKS                       R11 R0 K12 ["Src"]
       80 GETTABLEKS                       R11 R11 K18 ["Components"]
       82 GETTABLEKS                       R11 R11 K19 ["Importer"]
       84 GETTABLEKS                       R11 R11 K20 ["useSelectedClipNumber"]
       86 CALL                             R10 1 1
       87 DUPCLOSURE                       R11 K21 [PROTO_5]
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R5
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R8
       93 CAPTURE                          VAL R7
       94 CAPTURE                          VAL R1
       95 RETURN                           R11 1
