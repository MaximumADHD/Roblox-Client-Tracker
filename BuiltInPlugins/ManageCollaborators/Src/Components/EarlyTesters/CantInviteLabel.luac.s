PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Localization"]
        2 LOADK                            R4 K1 ["SearchBar"]
        3 LOADK                            R5 K2 ["CantInviteTooltip"]
        4 NAMECALL                         R2 R1 K3 ["getText"]
        6 CALL                             R2 3 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K4 ["createElement"]
       10 GETUPVAL                         R4 1
       11 DUPTABLE                         R5 K7 [{["tag"] = "auto-xy stroke-standard stroke-default radius-small bg-shift-300"}]
       12 DUPTABLE                         R6 K9 [{"Label"}]
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K4 ["createElement"]
       16 GETUPVAL                         R8 2
       17 DUPTABLE                         R9 K12 [{["Text"], ["tag"] = "auto-xy padding-x-small padding-y-xsmall text-label-small content-default"}]
       18 LOADK                            R12 K1 ["SearchBar"]
       19 LOADK                            R13 K13 ["CantInviteLabel"]
       20 NAMECALL                         R10 R1 K3 ["getText"]
       22 CALL                             R10 3 1
       23 SETTABLEKS                       R10 R9 K10 ["Text"]
       25 CALL                             R7 2 1
       26 SETTABLEKS                       R7 R6 K8 ["Label"]
       28 CALL                             R3 3 1
       29 GETUPVAL                         R4 0
       30 GETTABLEKS                       R4 R4 K4 ["createElement"]
       32 GETUPVAL                         R5 1
       33 DUPTABLE                         R6 K16 [{["LayoutOrder"], ["tag"] = "self-center auto-xy"}]
       34 GETTABLEKS                       R7 R0 K14 ["LayoutOrder"]
       36 SETTABLEKS                       R7 R6 K14 ["LayoutOrder"]
       38 DUPTABLE                         R7 K18 [{"Tooltip"}]
       39 GETUPVAL                         R8 0
       40 GETTABLEKS                       R8 R8 K4 ["createElement"]
       42 GETUPVAL                         R9 3
       43 DUPTABLE                         R10 K24 [{["title"] = "", ["text"], ["side"], ["align"]}]
       44 SETTABLEKS                       R2 R10 K21 ["text"]
       46 GETUPVAL                         R11 4
       47 GETTABLEKS                       R11 R11 K25 ["Top"]
       49 SETTABLEKS                       R11 R10 K22 ["side"]
       51 GETUPVAL                         R11 5
       52 GETTABLEKS                       R11 R11 K26 ["End"]
       54 SETTABLEKS                       R11 R10 K23 ["align"]
       56 MOVE                             R11 R3
       57 CALL                             R8 3 1
       58 SETTABLEKS                       R8 R7 K17 ["Tooltip"]
       60 CALL                             R4 3 -1
       61 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["React"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Foundation"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K8 ["View"]
       27 GETTABLEKS                       R4 R2 K9 ["Text"]
       29 GETTABLEKS                       R5 R2 K10 ["Tooltip"]
       31 GETTABLEKS                       R6 R2 K11 ["Enums"]
       33 GETTABLEKS                       R6 R6 K12 ["PopoverSide"]
       35 GETTABLEKS                       R7 R2 K11 ["Enums"]
       37 GETTABLEKS                       R7 R7 K13 ["PopoverAlign"]
       39 GETIMPORT                        R8 K4 [require]
       41 GETTABLEKS                       R9 R0 K14 ["Src"]
       43 GETTABLEKS                       R9 R9 K15 ["Types"]
       45 CALL                             R8 1 1
       46 DUPCLOSURE                       R9 K16 [PROTO_0]
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R6
       52 CAPTURE                          VAL R7
       53 RETURN                           R9 1
