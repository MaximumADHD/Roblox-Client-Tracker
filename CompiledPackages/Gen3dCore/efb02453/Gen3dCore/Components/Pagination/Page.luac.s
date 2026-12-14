PROTO_0:
        0 JUMPIF                           R0 ; [+2]
        1 LOADNIL                          R3
        2 RETURN                           R3 1
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K0 ["createElement"]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["Button"]
        9 DUPTABLE                         R5 K9 [{"LayoutOrder", "text", "onActivated", "isDisabled", "size", "variant", "testId"}]
       10 SETTABLEKS                       R2 R5 K2 ["LayoutOrder"]
       12 GETTABLEKS                       R6 R0 K3 ["text"]
       14 SETTABLEKS                       R6 R5 K3 ["text"]
       16 GETTABLEKS                       R6 R0 K4 ["onActivated"]
       18 SETTABLEKS                       R6 R5 K4 ["onActivated"]
       20 GETTABLEKS                       R6 R0 K5 ["isDisabled"]
       22 SETTABLEKS                       R6 R5 K5 ["isDisabled"]
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K10 ["Enums"]
       27 GETTABLEKS                       R6 R6 K11 ["InputSize"]
       29 GETTABLEKS                       R6 R6 K12 ["XSmall"]
       31 SETTABLEKS                       R6 R5 K6 ["size"]
       33 JUMPIFNOT                        R1 ; [+8]
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K10 ["Enums"]
       37 GETTABLEKS                       R6 R6 K13 ["ButtonVariant"]
       39 GETTABLEKS                       R6 R6 K14 ["Emphasis"]
       41 JUMP                             ; [+7]
       42 GETUPVAL                         R6 1
       43 GETTABLEKS                       R6 R6 K10 ["Enums"]
       45 GETTABLEKS                       R6 R6 K13 ["ButtonVariant"]
       47 GETTABLEKS                       R6 R6 K15 ["Standard"]
       49 SETTABLEKS                       R6 R5 K7 ["variant"]
       51 GETTABLEKS                       R6 R0 K8 ["testId"]
       53 SETTABLEKS                       R6 R5 K8 ["testId"]
       55 CALL                             R3 2 -1
       56 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 LOADB                            R2 1
        5 GETTABLEKS                       R3 R0 K1 ["onBack"]
        7 JUMPIFNOTEQKNIL                  R3 ; [+25]
        9 LOADB                            R2 1
       10 GETTABLEKS                       R3 R0 K2 ["secondaryAction"]
       12 JUMPIFNOTEQKNIL                  R3 ; [+20]
       14 LOADB                            R2 1
       15 GETTABLEKS                       R3 R0 K3 ["primaryAction"]
       17 JUMPIFNOTEQKNIL                  R3 ; [+15]
       19 LOADB                            R2 0
       20 GETTABLEKS                       R3 R0 K4 ["leadingActions"]
       22 JUMPIFEQKNIL                     R3 ; [+10]
       24 GETIMPORT                        R3 K6 [next]
       26 GETTABLEKS                       R4 R0 K4 ["leadingActions"]
       28 CALL                             R3 1 1
       29 JUMPIFNOTEQKNIL                  R3 ; [+2]
       31 LOADB                            R2 0 +1
       32 LOADB                            R2 1
       33 GETUPVAL                         R3 1
       34 GETTABLEKS                       R3 R3 K7 ["createElement"]
       36 GETUPVAL                         R4 2
       37 GETTABLEKS                       R4 R4 K8 ["View"]
       39 DUPTABLE                         R5 K12 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
       40 GETTABLEKS                       R6 R0 K11 ["LayoutOrder"]
       42 SETTABLEKS                       R6 R5 K11 ["LayoutOrder"]
       44 DUPTABLE                         R6 K15 [{"Content", "Actions"}]
       45 GETUPVAL                         R7 1
       46 GETTABLEKS                       R7 R7 K7 ["createElement"]
       48 GETUPVAL                         R8 2
       49 GETTABLEKS                       R8 R8 K8 ["View"]
       51 DUPTABLE                         R9 K16 [{["LayoutOrder"], ["tag"] = "col gap-small size-full-0 auto-y"}]
       52 MOVE                             R10 R1
       53 CALL                             R10 0 1
       54 SETTABLEKS                       R10 R9 K11 ["LayoutOrder"]
       56 GETTABLEKS                       R10 R0 K17 ["content"]
       58 CALL                             R7 3 1
       59 SETTABLEKS                       R7 R6 K13 ["Content"]
       61 MOVE                             R7 R2
       62 JUMPIFNOT                        R7 ; [+122]
       63 GETUPVAL                         R7 1
       64 GETTABLEKS                       R7 R7 K7 ["createElement"]
       66 GETUPVAL                         R8 2
       67 GETTABLEKS                       R8 R8 K8 ["View"]
       69 DUPTABLE                         R9 K20 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y", ["testId"]}]
       70 MOVE                             R10 R1
       71 CALL                             R10 0 1
       72 SETTABLEKS                       R10 R9 K11 ["LayoutOrder"]
       74 GETTABLEKS                       R10 R0 K21 ["actionsTestId"]
       76 SETTABLEKS                       R10 R9 K19 ["testId"]
       78 DUPTABLE                         R10 K27 [{"Back", "Leading", "Spacer", "Secondary", "Primary"}]
       79 GETTABLEKS                       R12 R0 K1 ["onBack"]
       81 JUMPIFNOT                        R12 ; [+51]
       82 GETUPVAL                         R11 1
       83 GETTABLEKS                       R11 R11 K7 ["createElement"]
       85 GETUPVAL                         R12 2
       86 GETTABLEKS                       R12 R12 K28 ["IconButton"]
       88 DUPTABLE                         R13 K33 [{"LayoutOrder", "icon", "onActivated", "size", "variant", "testId"}]
       89 MOVE                             R14 R1
       90 CALL                             R14 0 1
       91 SETTABLEKS                       R14 R13 K11 ["LayoutOrder"]
       93 DUPTABLE                         R14 K35 [{"name"}]
       94 GETUPVAL                         R15 2
       95 GETTABLEKS                       R15 R15 K36 ["Enums"]
       97 GETTABLEKS                       R15 R15 K37 ["IconName"]
       99 GETTABLEKS                       R15 R15 K38 ["ChevronLargeLeft"]
      101 SETTABLEKS                       R15 R14 K34 ["name"]
      103 SETTABLEKS                       R14 R13 K29 ["icon"]
      105 GETTABLEKS                       R14 R0 K1 ["onBack"]
      107 SETTABLEKS                       R14 R13 K30 ["onActivated"]
      109 GETUPVAL                         R14 2
      110 GETTABLEKS                       R14 R14 K36 ["Enums"]
      112 GETTABLEKS                       R14 R14 K39 ["InputSize"]
      114 GETTABLEKS                       R14 R14 K40 ["XSmall"]
      116 SETTABLEKS                       R14 R13 K31 ["size"]
      118 GETUPVAL                         R14 2
      119 GETTABLEKS                       R14 R14 K36 ["Enums"]
      121 GETTABLEKS                       R14 R14 K41 ["ButtonVariant"]
      123 GETTABLEKS                       R14 R14 K42 ["Utility"]
      125 SETTABLEKS                       R14 R13 K32 ["variant"]
      127 GETTABLEKS                       R14 R0 K43 ["backTestId"]
      129 SETTABLEKS                       R14 R13 K19 ["testId"]
      131 CALL                             R11 2 1
      132 JUMP                             ; [+1]
      133 LOADNIL                          R11
      134 SETTABLEKS                       R11 R10 K22 ["Back"]
      136 GETUPVAL                         R11 1
      137 GETTABLEKS                       R11 R11 K7 ["createElement"]
      139 GETUPVAL                         R12 2
      140 GETTABLEKS                       R12 R12 K8 ["View"]
      142 DUPTABLE                         R13 K45 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-xsmall auto-xy"}]
      143 MOVE                             R14 R1
      144 CALL                             R14 0 1
      145 SETTABLEKS                       R14 R13 K11 ["LayoutOrder"]
      147 GETTABLEKS                       R14 R0 K4 ["leadingActions"]
      149 CALL                             R11 3 1
      150 SETTABLEKS                       R11 R10 K23 ["Leading"]
      152 GETUPVAL                         R11 1
      153 GETTABLEKS                       R11 R11 K7 ["createElement"]
      155 GETUPVAL                         R12 2
      156 GETTABLEKS                       R12 R12 K8 ["View"]
      158 DUPTABLE                         R13 K47 [{["LayoutOrder"], ["tag"] = "fill"}]
      159 MOVE                             R14 R1
      160 CALL                             R14 0 1
      161 SETTABLEKS                       R14 R13 K11 ["LayoutOrder"]
      163 CALL                             R11 2 1
      164 SETTABLEKS                       R11 R10 K24 ["Spacer"]
      166 GETUPVAL                         R11 3
      167 GETTABLEKS                       R12 R0 K2 ["secondaryAction"]
      169 LOADB                            R13 0
      170 MOVE                             R14 R1
      171 CALL                             R14 0 -1
      172 CALL                             R11 -1 1
      173 SETTABLEKS                       R11 R10 K25 ["Secondary"]
      175 GETUPVAL                         R11 3
      176 GETTABLEKS                       R12 R0 K3 ["primaryAction"]
      178 LOADB                            R13 1
      179 MOVE                             R14 R1
      180 CALL                             R14 0 -1
      181 CALL                             R11 -1 1
      182 SETTABLEKS                       R11 R10 K26 ["Primary"]
      184 CALL                             R7 3 1
      185 SETTABLEKS                       R7 R6 K14 ["Actions"]
      187 CALL                             R3 3 -1
      188 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ReactUtils"]
       23 CALL                             R4 1 1
       24 DUPCLOSURE                       R5 K10 [PROTO_0]
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R2
       27 DUPCLOSURE                       R6 K11 [PROTO_1]
       28 CAPTURE                          VAL R4
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R5
       32 RETURN                           R6 1
