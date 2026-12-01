PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getNextState"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["value"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["set"]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          VAL R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["historyState"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useEventCallback"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R1
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K2 ["createElement"]
       14 GETUPVAL                         R4 3
       15 DUPTABLE                         R5 K5 [{"text", "layoutOrder"}]
       16 GETTABLEKS                       R6 R0 K3 ["text"]
       18 SETTABLEKS                       R6 R5 K3 ["text"]
       20 GETTABLEKS                       R6 R0 K4 ["layoutOrder"]
       22 SETTABLEKS                       R6 R5 K4 ["layoutOrder"]
       24 DUPTABLE                         R6 K8 [{"Input", "ErrorMarker"}]
       25 GETUPVAL                         R7 2
       26 GETTABLEKS                       R7 R7 K2 ["createElement"]
       28 GETUPVAL                         R8 4
       29 GETTABLEKS                       R8 R8 K9 ["TextInput"]
       31 DUPTABLE                         R9 K19 [{["text"], ["label"] = "", ["hasError"], ["size"], ["variant"], ["width"], ["focusBehavior"], ["onFocusLost"], ["onChanged"]}]
       32 GETTABLEKS                       R10 R0 K20 ["value"]
       34 SETTABLEKS                       R10 R9 K3 ["text"]
       36 GETTABLEKS                       R10 R0 K12 ["hasError"]
       38 SETTABLEKS                       R10 R9 K12 ["hasError"]
       40 GETUPVAL                         R10 4
       41 GETTABLEKS                       R10 R10 K21 ["Enums"]
       43 GETTABLEKS                       R10 R10 K22 ["InputSize"]
       45 GETTABLEKS                       R10 R10 K23 ["XSmall"]
       47 SETTABLEKS                       R10 R9 K13 ["size"]
       49 GETUPVAL                         R10 4
       50 GETTABLEKS                       R10 R10 K21 ["Enums"]
       52 GETTABLEKS                       R10 R10 K24 ["InputVariant"]
       54 GETTABLEKS                       R10 R10 K25 ["Contrast"]
       56 SETTABLEKS                       R10 R9 K14 ["variant"]
       58 GETIMPORT                        R10 K28 [UDim.new]
       60 LOADN                            R11 1
       61 LOADN                            R12 0
       62 CALL                             R10 2 1
       63 SETTABLEKS                       R10 R9 K15 ["width"]
       65 GETUPVAL                         R10 4
       66 GETTABLEKS                       R10 R10 K21 ["Enums"]
       68 GETTABLEKS                       R10 R10 K29 ["InputFocusBehavior"]
       70 GETTABLEKS                       R10 R10 K30 ["Highlight"]
       72 SETTABLEKS                       R10 R9 K16 ["focusBehavior"]
       74 GETTABLEKS                       R10 R1 K31 ["finish"]
       76 SETTABLEKS                       R10 R9 K17 ["onFocusLost"]
       78 SETTABLEKS                       R2 R9 K18 ["onChanged"]
       80 CALL                             R7 2 1
       81 SETTABLEKS                       R7 R6 K6 ["Input"]
       83 GETTABLEKS                       R8 R0 K12 ["hasError"]
       85 JUMPIFNOT                        R8 ; [+22]
       86 GETTABLEKS                       R8 R0 K32 ["errorTestId"]
       88 JUMPIFEQKNIL                     R8 ; [+19]
       90 GETUPVAL                         R7 2
       91 GETTABLEKS                       R7 R7 K2 ["createElement"]
       93 LOADK                            R8 K33 ["Folder"]
       94 NEWTABLE                         R9 1 0
       96 GETUPVAL                         R10 2
       97 GETTABLEKS                       R10 R10 K34 ["Tag"]
       99 LOADK                            R11 K35 ["data-testid=%*"]
      100 GETTABLEKS                       R13 R0 K32 ["errorTestId"]
      102 NAMECALL                         R11 R11 K36 ["format"]
      104 CALL                             R11 2 1
      105 SETTABLE                         R11 R9 R10
      106 CALL                             R7 2 1
      107 JUMP                             ; [+1]
      108 LOADNIL                          R7
      109 SETTABLEKS                       R7 R6 K7 ["ErrorMarker"]
      111 CALL                             R3 3 -1
      112 RETURN                           R3 -1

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
       20 GETTABLEKS                       R3 R3 K10 ["MetadataRow"]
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
       41 GETTABLEKS                       R6 R6 K13 ["Libraries"]
       43 GETTABLEKS                       R6 R6 K14 ["useHistoryRecording"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K8 ["Src"]
       50 GETTABLEKS                       R7 R7 K13 ["Libraries"]
       52 GETTABLEKS                       R7 R7 K15 ["useHistoryState"]
       54 CALL                             R6 1 1
       55 DUPCLOSURE                       R7 K16 [PROTO_2]
       56 CAPTURE                          VAL R5
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R1
       61 RETURN                           R7 1
