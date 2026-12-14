PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R3 R0 K1 ["dialogStage"]
        6 JUMPIFEQKS                       R3 K2 ["ConfirmItems"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 GETTABLEKS                       R4 R0 K1 ["dialogStage"]
       12 JUMPIFEQKS                       R4 K3 ["EditInfo"] ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 GETTABLEKS                       R5 R0 K1 ["dialogStage"]
       18 JUMPIFEQKS                       R5 K4 ["Success"] ; [+2]
       20 LOADB                            R4 0 +1
       21 LOADB                            R4 1
       22 GETTABLEKS                       R6 R0 K1 ["dialogStage"]
       24 JUMPIFEQKS                       R6 K5 ["Failure"] ; [+2]
       26 LOADB                            R5 0 +1
       27 LOADB                            R5 1
       28 JUMPIFNOT                        R2 ; [+6]
       29 LOADK                            R8 K6 ["LookComposerDialog"]
       30 LOADK                            R9 K7 ["Continue"]
       31 NAMECALL                         R6 R1 K8 ["getText"]
       33 CALL                             R6 3 1
       34 JUMP                             ; [+19]
       35 JUMPIFNOT                        R3 ; [+6]
       36 LOADK                            R8 K6 ["LookComposerDialog"]
       37 LOADK                            R9 K9 ["Create"]
       38 NAMECALL                         R6 R1 K8 ["getText"]
       40 CALL                             R6 3 1
       41 JUMP                             ; [+12]
       42 JUMPIFNOT                        R5 ; [+6]
       43 LOADK                            R8 K6 ["LookComposerDialog"]
       44 LOADK                            R9 K10 ["Ok"]
       45 NAMECALL                         R6 R1 K8 ["getText"]
       47 CALL                             R6 3 1
       48 JUMP                             ; [+5]
       49 LOADK                            R8 K6 ["LookComposerDialog"]
       50 LOADK                            R9 K11 ["ViewOnCreatorHub"]
       51 NAMECALL                         R6 R1 K8 ["getText"]
       53 CALL                             R6 3 1
       54 JUMPIFNOT                        R3 ; [+6]
       55 LOADK                            R9 K6 ["LookComposerDialog"]
       56 LOADK                            R10 K12 ["Back"]
       57 NAMECALL                         R7 R1 K8 ["getText"]
       59 CALL                             R7 3 1
       60 JUMP                             ; [+12]
       61 JUMPIFNOT                        R4 ; [+6]
       62 LOADK                            R9 K6 ["LookComposerDialog"]
       63 LOADK                            R10 K13 ["Close"]
       64 NAMECALL                         R7 R1 K8 ["getText"]
       66 CALL                             R7 3 1
       67 JUMP                             ; [+5]
       68 LOADK                            R9 K6 ["LookComposerDialog"]
       69 LOADK                            R10 K14 ["Cancel"]
       70 NAMECALL                         R7 R1 K8 ["getText"]
       72 CALL                             R7 3 1
       73 GETUPVAL                         R8 1
       74 GETTABLEKS                       R8 R8 K15 ["createElement"]
       76 GETUPVAL                         R9 2
       77 DUPTABLE                         R10 K23 [{["text"], ["variant"], ["onActivated"], ["icon"], ["LayoutOrder"] = 1, ["isDisabled"]}]
       78 SETTABLEKS                       R6 R10 K16 ["text"]
       80 GETUPVAL                         R11 3
       81 GETTABLEKS                       R11 R11 K24 ["Enums"]
       83 GETTABLEKS                       R11 R11 K25 ["ButtonVariant"]
       85 GETTABLEKS                       R11 R11 K26 ["Emphasis"]
       87 SETTABLEKS                       R11 R10 K17 ["variant"]
       89 GETTABLEKS                       R11 R0 K27 ["onForward"]
       91 SETTABLEKS                       R11 R10 K18 ["onActivated"]
       93 JUMPIFNOT                        R4 ; [+8]
       94 GETUPVAL                         R11 3
       95 GETTABLEKS                       R11 R11 K24 ["Enums"]
       97 GETTABLEKS                       R11 R11 K28 ["IconName"]
       99 GETTABLEKS                       R11 R11 K29 ["ArrowUpRightFromSquare"]
      101 JUMP                             ; [+1]
      102 LOADNIL                          R11
      103 SETTABLEKS                       R11 R10 K19 ["icon"]
      105 GETTABLEKS                       R11 R0 K30 ["isForwardDisabled"]
      107 SETTABLEKS                       R11 R10 K22 ["isDisabled"]
      109 CALL                             R8 2 1
      110 GETUPVAL                         R9 1
      111 GETTABLEKS                       R9 R9 K15 ["createElement"]
      113 GETUPVAL                         R10 4
      114 DUPTABLE                         R11 K33 [{["tag"] = "row align-x-right align-y-center gap-medium size-full-0 auto-y padding-large bg-surface-100", ["LayoutOrder"]}]
      115 GETTABLEKS                       R12 R0 K20 ["LayoutOrder"]
      117 SETTABLEKS                       R12 R11 K20 ["LayoutOrder"]
      119 DUPTABLE                         R12 K36 [{"PrimaryButton", "SecondaryButton"}]
      120 SETTABLEKS                       R8 R12 K34 ["PrimaryButton"]
      122 JUMPIF                           R5 ; [+17]
      123 GETUPVAL                         R13 1
      124 GETTABLEKS                       R13 R13 K15 ["createElement"]
      126 GETUPVAL                         R14 2
      127 DUPTABLE                         R15 K38 [{["text"], ["onActivated"], ["LayoutOrder"] = 2, ["isDisabled"]}]
      128 SETTABLEKS                       R7 R15 K16 ["text"]
      130 GETTABLEKS                       R16 R0 K39 ["onBack"]
      132 SETTABLEKS                       R16 R15 K18 ["onActivated"]
      134 GETTABLEKS                       R16 R0 K40 ["isBackDisabled"]
      136 SETTABLEKS                       R16 R15 K22 ["isDisabled"]
      138 CALL                             R13 2 1
      139 JUMP                             ; [+1]
      140 LOADNIL                          R13
      141 SETTABLEKS                       R13 R12 K35 ["SecondaryButton"]
      143 CALL                             R9 3 -1
      144 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Button"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["Framework"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["ContextServices"]
       34 GETTABLEKS                       R6 R6 K13 ["Localization"]
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K14 ["Src"]
       40 GETTABLEKS                       R8 R8 K15 ["Types"]
       42 CALL                             R7 1 1
       43 DUPCLOSURE                       R8 K16 [PROTO_0]
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R3
       49 RETURN                           R8 1
