PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 LOADK                            R3 K0 [0.5]
        5 JUMPIFLE                         R3 R0 ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["reducedMotion"]
        3 JUMPIFNOT                        R0 ; [+11]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["instant"]
        8 GETUPVAL                         R2 3
        9 CALL                             R1 1 1
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 4
       12 LOADB                            R1 0
       13 CALL                             R0 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R0 1
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K2 ["ease"]
       19 GETUPVAL                         R2 3
       20 DUPTABLE                         R3 K5 [{"easingStyle", "duration"}]
       21 GETUPVAL                         R4 5
       22 GETTABLEKS                       R4 R4 K6 ["Ease"]
       24 GETTABLEKS                       R4 R4 K7 ["StandardOut"]
       26 SETTABLEKS                       R4 R3 K3 ["easingStyle"]
       28 GETUPVAL                         R4 5
       29 GETTABLEKS                       R4 R4 K8 ["Time"]
       31 GETTABLEKS                       R4 R4 K9 ["Time_200"]
       33 SETTABLEKS                       R4 R3 K4 ["duration"]
       35 CALL                             R1 2 -1
       36 CALL                             R0 -1 0
       37 RETURN                           R0 0

PROTO_3:
        0 DIVK                             R2 R0 K0 [0.25]
        1 LOADN                            R3 0
        2 LOADN                            R4 1
        3 FASTCALL                         MATH_CLAMP ; [+2]
        4 GETIMPORT                        R1 K3 [math.clamp]
        6 CALL                             R1 3 1
        7 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_3]
        2 NAMECALL                         R0 R0 K1 ["map"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 JUMPIFNOT                        R0 ; [+2]
        5 LOADN                            R3 1
        6 JUMP                             ; [+1]
        7 LOADN                            R3 0
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K0 ["useState"]
       11 LOADB                            R5 0
       12 CALL                             R4 1 2
       13 GETUPVAL                         R6 2
       14 GETTABLEKS                       R6 R6 K1 ["useCallback"]
       16 NEWCLOSURE                       R7 P0
       17 CAPTURE                          VAL R5
       18 NEWTABLE                         R8 0 0
       20 CALL                             R6 2 1
       21 GETUPVAL                         R7 2
       22 GETTABLEKS                       R7 R7 K0 ["useState"]
       24 MOVE                             R8 R0
       25 CALL                             R7 1 2
       26 GETUPVAL                         R9 2
       27 GETTABLEKS                       R9 R9 K2 ["useBinding"]
       29 MOVE                             R10 R3
       30 CALL                             R9 1 2
       31 GETUPVAL                         R11 2
       32 GETTABLEKS                       R11 R11 K1 ["useCallback"]
       34 NEWCLOSURE                       R12 P1
       35 CAPTURE                          VAL R10
       36 CAPTURE                          VAL R8
       37 NEWTABLE                         R13 0 0
       39 CALL                             R11 2 1
       40 GETUPVAL                         R12 3
       41 GETTABLEKS                       R12 R12 K3 ["useMotor"]
       43 MOVE                             R13 R3
       44 MOVE                             R14 R11
       45 MOVE                             R15 R6
       46 CALL                             R12 3 1
       47 GETUPVAL                         R13 2
       48 GETTABLEKS                       R13 R13 K4 ["useRef"]
       50 MOVE                             R14 R3
       51 CALL                             R13 1 1
       52 GETTABLEKS                       R14 R13 K5 ["current"]
       54 JUMPIFEQ                         R14 R3 ; [+6]
       56 SETTABLEKS                       R3 R13 K5 ["current"]
       58 MOVE                             R14 R5
       59 LOADB                            R15 1
       60 CALL                             R14 1 0
       61 GETUPVAL                         R14 2
       62 GETTABLEKS                       R14 R14 K6 ["useEffect"]
       64 NEWCLOSURE                       R15 P2
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R12
       67 CAPTURE                          UPVAL U3
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R5
       70 CAPTURE                          VAL R1
       71 NEWTABLE                         R16 0 4
       73 MOVE                             R17 R3
       74 GETTABLEKS                       R18 R2 K7 ["reducedMotion"]
       76 GETTABLEKS                       R19 R1 K8 ["Ease"]
       78 GETTABLEKS                       R19 R19 K9 ["StandardOut"]
       80 GETTABLEKS                       R20 R1 K10 ["Time"]
       82 GETTABLEKS                       R20 R20 K11 ["Time_200"]
       84 SETLIST                          R16 R17 4 [1]
       86 CALL                             R14 2 0
       87 GETUPVAL                         R14 2
       88 GETTABLEKS                       R14 R14 K12 ["useMemo"]
       90 NEWCLOSURE                       R15 P3
       91 CAPTURE                          VAL R9
       92 NEWTABLE                         R16 0 1
       94 MOVE                             R17 R9
       95 SETLIST                          R16 R17 1 [1]
       97 CALL                             R14 2 1
       98 DUPTABLE                         R15 K16 [{"isCompact", "isPastMidpoint", "labelTransparency"}]
       99 MOVE                             R16 R0
      100 JUMPIFNOT                        R16 ; [+1]
      101 NOT                              R16 R4
      102 SETTABLEKS                       R16 R15 K13 ["isCompact"]
      104 SETTABLEKS                       R7 R15 K14 ["isPastMidpoint"]
      106 SETTABLEKS                       R14 R15 K15 ["labelTransparency"]
      108 RETURN                           R15 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactOtter"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["Foundation"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["Hooks"]
       32 GETTABLEKS                       R4 R4 K13 ["useTokens"]
       34 GETTABLEKS                       R5 R3 K12 ["Hooks"]
       36 GETTABLEKS                       R5 R5 K14 ["usePreferences"]
       38 DUPCLOSURE                       R6 K15 [PROTO_5]
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R2
       43 RETURN                           R6 1
