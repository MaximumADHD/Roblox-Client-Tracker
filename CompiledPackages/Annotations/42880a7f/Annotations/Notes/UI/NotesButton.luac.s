PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["Popover"]
       10 GETTABLEKS                       R3 R3 K3 ["Root"]
       12 DUPTABLE                         R4 K5 [{"isOpen"}]
       13 GETTABLEKS                       R5 R0 K4 ["isOpen"]
       15 SETTABLEKS                       R5 R4 K4 ["isOpen"]
       17 DUPTABLE                         R5 K8 [{"Anchor", "Content"}]
       18 GETUPVAL                         R6 1
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K2 ["Popover"]
       22 GETTABLEKS                       R7 R7 K6 ["Anchor"]
       24 LOADNIL                          R8
       25 DUPTABLE                         R9 K10 [{"Button"}]
       26 GETUPVAL                         R10 1
       27 GETUPVAL                         R11 2
       28 DUPTABLE                         R12 K18 [{["title"] = "Notes", ["icon"], ["isActive"], ["onActivated"], ["testId"] = "AnnotationsNotesButton"}]
       29 GETUPVAL                         R13 0
       30 GETTABLEKS                       R13 R13 K19 ["Enums"]
       32 GETTABLEKS                       R13 R13 K20 ["IconName"]
       34 GETTABLEKS                       R13 R13 K21 ["ListBulleted"]
       36 SETTABLEKS                       R13 R12 K13 ["icon"]
       38 GETTABLEKS                       R13 R0 K14 ["isActive"]
       40 SETTABLEKS                       R13 R12 K14 ["isActive"]
       42 GETTABLEKS                       R13 R0 K15 ["onActivated"]
       44 SETTABLEKS                       R13 R12 K15 ["onActivated"]
       46 CALL                             R10 2 1
       47 SETTABLEKS                       R10 R9 K9 ["Button"]
       49 CALL                             R6 3 1
       50 SETTABLEKS                       R6 R5 K6 ["Anchor"]
       52 GETUPVAL                         R6 1
       53 GETUPVAL                         R7 0
       54 GETTABLEKS                       R7 R7 K2 ["Popover"]
       56 GETTABLEKS                       R7 R7 K7 ["Content"]
       58 DUPTABLE                         R8 K28 [{["side"], ["hasArrow"] = False, ["isFocusable"] = True, ["onPressedOutside"]}]
       59 DUPTABLE                         R9 K31 [{"position", "offset"}]
       60 GETUPVAL                         R10 0
       61 GETTABLEKS                       R10 R10 K19 ["Enums"]
       63 GETTABLEKS                       R10 R10 K32 ["PopoverSide"]
       65 GETTABLEKS                       R10 R10 K33 ["Top"]
       67 SETTABLEKS                       R10 R9 K29 ["position"]
       69 GETTABLEKS                       R10 R1 K34 ["Gap"]
       71 GETTABLEKS                       R10 R10 K35 ["Medium"]
       73 SETTABLEKS                       R10 R9 K30 ["offset"]
       75 SETTABLEKS                       R9 R8 K22 ["side"]
       77 GETTABLEKS                       R9 R0 K36 ["onClose"]
       79 SETTABLEKS                       R9 R8 K27 ["onPressedOutside"]
       81 GETTABLEKS                       R9 R0 K37 ["children"]
       83 CALL                             R6 3 1
       84 SETTABLEKS                       R6 R5 K7 ["Content"]
       86 CALL                             R2 3 -1
       87 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["UI"]
       27 GETTABLEKS                       R4 R4 K11 ["ToolButton"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K12 ["createElement"]
       32 DUPCLOSURE                       R5 K13 [PROTO_0]
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R3
       36 RETURN                           R5 1
