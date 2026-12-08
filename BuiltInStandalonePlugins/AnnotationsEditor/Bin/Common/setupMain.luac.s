PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["PlayClient"] ; [+3]
        2 LOADK                            R1 K1 ["playClient"]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K2 ["PlayServer"] ; [+3]
        6 LOADK                            R1 K3 ["playServer"]
        7 RETURN                           R1 1
        8 LOADNIL                          R1
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Playtest"]
        3 GETTABLEKS                       R1 R1 K1 ["NoteSender"]
        5 GETTABLEKS                       R1 R1 K2 ["new"]
        7 GETUPVAL                         R2 1
        8 CALL                             R1 1 1
        9 DUPTABLE                         R2 K5 [{"captureMode", "writeRecordAsync"}]
       10 SETTABLEKS                       R0 R2 K3 ["captureMode"]
       12 GETTABLEKS                       R3 R1 K4 ["writeRecordAsync"]
       14 SETTABLEKS                       R3 R2 K4 ["writeRecordAsync"]
       16 MOVE                             R3 R2
       17 GETTABLEKS                       R4 R1 K6 ["destroy"]
       19 RETURN                           R3 2

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["unmount"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K1 ["Destroy"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 JUMPIFEQKNIL                     R0 ; [+3]
       11 GETUPVAL                         R0 2
       12 CALL                             R0 0 0
       13 GETUPVAL                         R0 3
       14 JUMPIFEQKNIL                     R0 ; [+3]
       16 GETUPVAL                         R0 3
       17 CALL                             R0 0 0
       18 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R1 K2 [Instance.new]
        2 LOADK                            R2 K3 ["ScreenGui"]
        3 CALL                             R1 1 1
        4 LOADK                            R2 K4 ["AnnotationsEditor"]
        5 SETTABLEKS                       R2 R1 K5 ["Name"]
        7 LOADB                            R2 1
        8 SETTABLEKS                       R2 R1 K6 ["IgnoreGuiInset"]
       10 LOADB                            R2 0
       11 SETTABLEKS                       R2 R1 K7 ["ResetOnSpawn"]
       13 GETIMPORT                        R2 K11 [Enum.ZIndexBehavior.Sibling]
       15 SETTABLEKS                       R2 R1 K9 ["ZIndexBehavior"]
       17 GETIMPORT                        R2 K13 [game]
       19 LOADK                            R4 K14 ["CoreGui"]
       20 NAMECALL                         R2 R2 K15 ["GetService"]
       22 CALL                             R2 2 1
       23 SETTABLEKS                       R2 R1 K16 ["Parent"]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K17 ["current"]
       28 CALL                             R2 0 1
       29 GETUPVAL                         R3 1
       30 CALL                             R3 0 1
       31 JUMPIFNOTEQKS                    R2 K18 ["PlayClient"] ; [+3]
       33 LOADK                            R4 K19 ["playClient"]
       34 JUMP                             ; [+5]
       35 JUMPIFNOTEQKS                    R2 K20 ["PlayServer"] ; [+3]
       37 LOADK                            R4 K21 ["playServer"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R4
       40 LOADNIL                          R5
       41 JUMPIFNOT                        R3 ; [+14]
       42 JUMPIFNOTEQKS                    R2 K22 ["Edit"] ; [+13]
       44 GETUPVAL                         R6 2
       45 GETTABLEKS                       R6 R6 K23 ["Playtest"]
       47 GETTABLEKS                       R6 R6 K24 ["NoteReceiver"]
       49 GETTABLEKS                       R6 R6 K25 ["start"]
       51 GETUPVAL                         R7 3
       52 GETIMPORT                        R8 K13 [game]
       54 CALL                             R6 2 1
       55 MOVE                             R5 R6
       56 LOADNIL                          R6
       57 LOADNIL                          R7
       58 JUMPIFNOT                        R3 ; [+23]
       59 JUMPIFEQKNIL                     R4 ; [+22]
       61 GETUPVAL                         R10 2
       62 GETTABLEKS                       R10 R10 K23 ["Playtest"]
       64 GETTABLEKS                       R10 R10 K26 ["NoteSender"]
       66 GETTABLEKS                       R10 R10 K1 ["new"]
       68 GETUPVAL                         R11 3
       69 CALL                             R10 1 1
       70 DUPTABLE                         R11 K29 [{"captureMode", "writeRecordAsync"}]
       71 SETTABLEKS                       R4 R11 K27 ["captureMode"]
       73 GETTABLEKS                       R12 R10 K28 ["writeRecordAsync"]
       75 SETTABLEKS                       R12 R11 K28 ["writeRecordAsync"]
       77 MOVE                             R8 R11
       78 GETTABLEKS                       R9 R10 K30 ["destroy"]
       80 MOVE                             R6 R8
       81 MOVE                             R7 R9
       82 GETUPVAL                         R8 4
       83 GETTABLEKS                       R8 R8 K31 ["createRoot"]
       85 MOVE                             R9 R1
       86 CALL                             R8 1 1
       87 GETUPVAL                         R11 5
       88 GETTABLEKS                       R11 R11 K32 ["createElement"]
       90 GETUPVAL                         R12 6
       91 DUPTABLE                         R13 K37 [{"gui", "plugin", "dataModel", "playtestSave"}]
       92 SETTABLEKS                       R1 R13 K33 ["gui"]
       94 SETTABLEKS                       R0 R13 K34 ["plugin"]
       96 SETTABLEKS                       R2 R13 K35 ["dataModel"]
       98 SETTABLEKS                       R6 R13 K36 ["playtestSave"]
      100 CALL                             R11 2 -1
      101 NAMECALL                         R9 R8 K38 ["render"]
      103 CALL                             R9 -1 0
      104 GETTABLEKS                       R9 R0 K39 ["Unloading"]
      106 NEWCLOSURE                       R11 P0
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R1
      109 CAPTURE                          REF R5
      110 CAPTURE                          REF R7
      111 NAMECALL                         R9 R9 K40 ["Connect"]
      113 CALL                             R9 2 0
      114 CLOSEUPVALS                      R5
      115 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["PluginConnectionService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnnotationsEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Annotations"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["ReactRoblox"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["MainPlugin"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K14 ["Src"]
       45 GETTABLEKS                       R7 R7 K16 ["Util"]
       47 GETTABLEKS                       R7 R7 K17 ["DataModel"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R1 K14 ["Src"]
       54 GETTABLEKS                       R8 R8 K18 ["Flags"]
       56 GETTABLEKS                       R8 R8 K19 ["getFFlagAnnotationsEditorPlaytest"]
       58 CALL                             R7 1 1
       59 DUPCLOSURE                       R8 K20 [PROTO_0]
       60 DUPCLOSURE                       R9 K21 [PROTO_1]
       61 CAPTURE                          VAL R2
       62 CAPTURE                          VAL R0
       63 DUPCLOSURE                       R10 K22 [PROTO_3]
       64 CAPTURE                          VAL R6
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R4
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R5
       71 RETURN                           R10 1
