PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["errors"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["useState"]
        9 LOADB                            R4 0
       10 CALL                             R3 1 2
       11 JUMPIFEQKNIL                     R2 ; [+4]
       13 LENGTH                           R5 R2
       14 JUMPIFNOTEQKN                    R5 K3 [0] ; [+3]
       16 LOADNIL                          R5
       17 RETURN                           R5 1
       18 LENGTH                           R6 R2
       19 JUMPIFNOTEQKN                    R6 K4 [1] ; [+3]
       21 GETTABLEN                        R5 R2 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R5
       24 LENGTH                           R7 R2
       25 LOADN                            R8 1
       26 JUMPIFNOTLT                      R8 R7 ; [+5]
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R6 R6 K5 ["Warning"]
       31 JUMP                             ; [+10]
       32 GETTABLEKS                       R7 R0 K6 ["hasBlockingError"]
       34 JUMPIFNOT                        R7 ; [+4]
       35 GETUPVAL                         R6 2
       36 GETTABLEKS                       R6 R6 K7 ["Error"]
       38 JUMP                             ; [+3]
       39 GETUPVAL                         R6 2
       40 GETTABLEKS                       R6 R6 K5 ["Warning"]
       42 GETUPVAL                         R8 2
       43 GETTABLEKS                       R8 R8 K7 ["Error"]
       45 JUMPIFNOTEQ                      R6 R8 ; [+3]
       47 LOADK                            R7 K8 ["radius-small size-full-0 auto-y stroke-system-alert"]
       48 JUMP                             ; [+1]
       49 LOADK                            R7 K9 ["radius-small size-full-0 auto-y stroke-system-warning"]
       50 GETUPVAL                         R8 1
       51 GETTABLEKS                       R8 R8 K10 ["createElement"]
       53 GETUPVAL                         R9 1
       54 GETTABLEKS                       R9 R9 K11 ["Fragment"]
       56 NEWTABLE                         R10 0 0
       58 DUPTABLE                         R11 K14 [{"ErrorBannerWrapper", "ErrorDialog"}]
       59 GETUPVAL                         R12 1
       60 GETTABLEKS                       R12 R12 K10 ["createElement"]
       62 GETUPVAL                         R13 3
       63 DUPTABLE                         R14 K17 [{"tag", "LayoutOrder"}]
       64 SETTABLEKS                       R7 R14 K15 ["tag"]
       66 GETTABLEKS                       R15 R0 K16 ["LayoutOrder"]
       68 SETTABLEKS                       R15 R14 K16 ["LayoutOrder"]
       70 DUPTABLE                         R15 K19 [{"ErrorBannerContent"}]
       71 GETUPVAL                         R16 1
       72 GETTABLEKS                       R16 R16 K10 ["createElement"]
       74 GETUPVAL                         R17 4
       75 DUPTABLE                         R18 K25 [{"variant", "severity", "title", "onClose", "actions"}]
       76 GETUPVAL                         R19 5
       77 GETTABLEKS                       R19 R19 K26 ["Standard"]
       79 SETTABLEKS                       R19 R18 K20 ["variant"]
       81 SETTABLEKS                       R6 R18 K21 ["severity"]
       83 LENGTH                           R20 R2
       84 JUMPIFNOTEQKN                    R20 K4 [1] ; [+3]
       86 MOVE                             R19 R5
       87 JUMP                             ; [+17]
       88 LOADK                            R21 K27 ["LookComposerDialog"]
       89 LOADK                            R22 K28 ["WarningsFound"]
       90 DUPTABLE                         R23 K30 [{"count"}]
       91 LENGTH                           R26 R2
       92 FASTCALL1                        MATH_FLOOR R26 ; [+2]
       93 GETIMPORT                        R25 K33 [math.floor]
       95 CALL                             R25 1 1
       96 FASTCALL1                        TOSTRING R25 ; [+2]
       97 GETIMPORT                        R24 K35 [tostring]
       99 CALL                             R24 1 1
      100 SETTABLEKS                       R24 R23 K29 ["count"]
      102 NAMECALL                         R19 R1 K36 ["getText"]
      104 CALL                             R19 4 1
      105 SETTABLEKS                       R19 R18 K22 ["title"]
      107 GETUPVAL                         R20 6
      108 CALL                             R20 0 1
      109 JUMPIFNOT                        R20 ; [+3]
      110 GETTABLEKS                       R19 R0 K37 ["dismissMessage"]
      112 JUMP                             ; [+1]
      113 LOADNIL                          R19
      114 SETTABLEKS                       R19 R18 K23 ["onClose"]
      116 LENGTH                           R20 R2
      117 LOADN                            R21 1
      118 JUMPIFNOTLT                      R21 R20 ; [+23]
      120 NEWTABLE                         R19 0 1
      122 DUPTABLE                         R20 K40 [{"text", "variant", "onActivated"}]
      123 LOADK                            R23 K27 ["LookComposerDialog"]
      124 LOADK                            R24 K41 ["SeeDetails"]
      125 NAMECALL                         R21 R1 K36 ["getText"]
      127 CALL                             R21 3 1
      128 SETTABLEKS                       R21 R20 K38 ["text"]
      130 GETUPVAL                         R21 7
      131 GETTABLEKS                       R21 R21 K26 ["Standard"]
      133 SETTABLEKS                       R21 R20 K20 ["variant"]
      135 NEWCLOSURE                       R21 P0
      136 CAPTURE                          VAL R4
      137 SETTABLEKS                       R21 R20 K39 ["onActivated"]
      139 SETLIST                          R19 R20 1 [1]
      141 JUMP                             ; [+1]
      142 LOADNIL                          R19
      143 SETTABLEKS                       R19 R18 K24 ["actions"]
      145 CALL                             R16 2 1
      146 SETTABLEKS                       R16 R15 K18 ["ErrorBannerContent"]
      148 CALL                             R12 3 1
      149 SETTABLEKS                       R12 R11 K12 ["ErrorBannerWrapper"]
      151 JUMPIFNOT                        R3 ; [+17]
      152 LENGTH                           R13 R2
      153 LOADN                            R14 1
      154 JUMPIFNOTLT                      R14 R13 ; [+14]
      156 GETUPVAL                         R12 1
      157 GETTABLEKS                       R12 R12 K10 ["createElement"]
      159 GETUPVAL                         R13 8
      160 DUPTABLE                         R14 K42 [{"errors", "onClose"}]
      161 SETTABLEKS                       R2 R14 K1 ["errors"]
      163 NEWCLOSURE                       R15 P1
      164 CAPTURE                          VAL R4
      165 SETTABLEKS                       R15 R14 K23 ["onClose"]
      167 CALL                             R12 2 1
      168 JUMP                             ; [+1]
      169 LOADNIL                          R12
      170 SETTABLEKS                       R12 R11 K13 ["ErrorDialog"]
      172 CALL                             R8 3 -1
      173 RETURN                           R8 -1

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
       23 GETTABLEKS                       R4 R2 K10 ["SystemBanner"]
       25 GETTABLEKS                       R5 R2 K11 ["Enums"]
       27 GETTABLEKS                       R5 R5 K12 ["ButtonVariant"]
       29 GETTABLEKS                       R6 R2 K11 ["Enums"]
       31 GETTABLEKS                       R6 R6 K13 ["AlertVariant"]
       33 GETTABLEKS                       R7 R2 K11 ["Enums"]
       35 GETTABLEKS                       R7 R7 K14 ["AlertSeverity"]
       37 GETIMPORT                        R8 K5 [require]
       39 GETTABLEKS                       R9 R0 K6 ["Packages"]
       41 GETTABLEKS                       R9 R9 K15 ["Framework"]
       43 CALL                             R8 1 1
       44 GETTABLEKS                       R9 R8 K16 ["ContextServices"]
       46 GETTABLEKS                       R9 R9 K17 ["Localization"]
       48 GETIMPORT                        R10 K5 [require]
       50 GETTABLEKS                       R11 R0 K18 ["Src"]
       52 GETTABLEKS                       R11 R11 K19 ["Flags"]
       54 GETTABLEKS                       R11 R11 K20 ["getFFlagAvatarPreviewerLookDismissableErrors"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K5 [require]
       59 GETTABLEKS                       R12 R0 K18 ["Src"]
       61 GETTABLEKS                       R12 R12 K21 ["Components"]
       63 GETTABLEKS                       R12 R12 K22 ["LookComposerDialog"]
       65 GETTABLEKS                       R12 R12 K23 ["ErrorDialog"]
       67 CALL                             R11 1 1
       68 DUPCLOSURE                       R12 K24 [PROTO_2]
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R6
       75 CAPTURE                          VAL R10
       76 CAPTURE                          VAL R5
       77 CAPTURE                          VAL R11
       78 RETURN                           R12 1
