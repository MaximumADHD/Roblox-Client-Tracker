PROTO_0:
        0 JUMPIFNOT                        R3 ; [+3]
        1 GETTABLEKS                       R4 R3 K0 ["captureMode"]
        3 JUMP                             ; [+1]
        4 LOADK                            R4 K1 ["edit"]
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K2 ["capture"]
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 GETUPVAL                         R8 1
       11 NAMECALL                         R8 R8 K3 ["GetUserId"]
       13 CALL                             R8 1 1
       14 GETIMPORT                        R9 K5 [game]
       16 MOVE                             R10 R4
       17 MOVE                             R11 R2
       18 CALL                             R5 6 2
       19 JUMPIFNOTEQKNIL                  R5 ; [+4]
       21 MOVE                             R7 R6
       22 LOADB                            R8 0
       23 RETURN                           R7 2
       24 JUMPIFNOT                        R3 ; [+5]
       25 GETTABLEKS                       R7 R3 K6 ["writeRecordAsync"]
       27 MOVE                             R8 R5
       28 CALL                             R7 1 -1
       29 RETURN                           R7 -1
       30 GETUPVAL                         R7 0
       31 GETTABLEKS                       R7 R7 K7 ["write"]
       33 MOVE                             R8 R5
       34 GETIMPORT                        R9 K5 [game]
       36 CALL                             R7 2 1
       37 LOADB                            R8 0
       38 RETURN                           R7 2

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["view"]
        2 JUMPIFEQKNIL                     R3 ; [+3]
        4 LOADNIL                          R3
        5 RETURN                           R3 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["acquire"]
        9 MOVE                             R4 R1
       10 MOVE                             R5 R2
       11 CALL                             R3 2 1
       12 GETTABLEKS                       R4 R3 K0 ["view"]
       14 SETTABLEKS                       R4 R0 K0 ["view"]
       16 RETURN                           R3 1

PROTO_2:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["release"]
        5 CALL                             R0 0 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+8]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+6]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["release"]
        8 CALL                             R0 0 0
        9 LOADNIL                          R0
       10 SETUPVAL                         R0 1
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 1
        4 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["view"]
        3 FASTCALL2K                       ASSERT R1 K1 ; [+4]
        5 LOADK                            R2 K1 ["Screenshot capture requires a view"]
        6 GETIMPORT                        R0 K3 [assert]
        8 CALL                             R0 2 0
        9 GETUPVAL                         R0 2
       10 GETTABLEKS                       R0 R0 K4 ["captureAsync"]
       12 GETUPVAL                         R1 3
       13 GETUPVAL                         R2 4
       14 CALL                             R0 2 1
       15 SETUPVAL                         R0 1
       16 GETUPVAL                         R0 5
       17 JUMPIFNOT                        R0 ; [+2]
       18 GETUPVAL                         R0 6
       19 CALL                             R0 0 1
       20 JUMPIF                           R0 ; [+2]
       21 LOADK                            R0 K5 ["The captured view changed. Try saving again."]
       22 RETURN                           R0 1
       23 GETUPVAL                         R1 1
       24 FASTCALL2K                       ASSERT R1 K6 ; [+4]
       26 LOADK                            R2 K6 ["Screenshot capture did not return an image"]
       27 GETIMPORT                        R0 K3 [assert]
       29 CALL                             R0 2 0
       30 GETUPVAL                         R0 0
       31 GETUPVAL                         R1 1
       32 GETTABLEKS                       R1 R1 K7 ["location"]
       34 SETTABLEKS                       R1 R0 K8 ["screenshot"]
       36 GETUPVAL                         R0 7
       37 GETUPVAL                         R1 0
       38 GETUPVAL                         R2 8
       39 GETUPVAL                         R3 9
       40 GETTABLEKS                       R3 R3 K9 ["AbsoluteSize"]
       42 GETUPVAL                         R4 10
       43 CALL                             R0 4 2
       44 SETUPVAL                         R1 11
       45 RETURN                           R0 1

PROTO_7:
        0 GETTABLEKS                       R3 R0 K0 ["requiresScreenshot"]
        2 JUMPIF                           R3 ; [+9]
        3 GETUPVAL                         R3 0
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K1 ["AbsoluteSize"]
        9 GETUPVAL                         R7 2
       10 CALL                             R3 4 1
       11 RETURN                           R3 1
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K2 ["CurrentCamera"]
       15 JUMPIF                           R3 ; [+2]
       16 LOADK                            R4 K3 ["The scene viewport is unavailable. Try saving again shortly."]
       17 RETURN                           R4 1
       18 LOADB                            R4 1
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          REF R4
       21 GETTABLEKS                       R7 R0 K4 ["view"]
       23 JUMPIFEQKNIL                     R7 ; [+3]
       25 LOADNIL                          R5
       26 JUMP                             ; [+11]
       27 GETUPVAL                         R7 4
       28 GETTABLEKS                       R7 R7 K5 ["acquire"]
       30 MOVE                             R8 R3
       31 MOVE                             R9 R6
       32 CALL                             R7 2 1
       33 GETTABLEKS                       R8 R7 K4 ["view"]
       35 SETTABLEKS                       R8 R0 K4 ["view"]
       37 MOVE                             R5 R7
       38 NEWCLOSURE                       R6 P1
       39 CAPTURE                          REF R5
       40 GETUPVAL                         R7 5
       41 GETTABLEKS                       R7 R7 K6 ["RenderStepped"]
       43 NEWCLOSURE                       R9 P2
       44 CAPTURE                          VAL R2
       45 CAPTURE                          REF R5
       46 NAMECALL                         R7 R7 K7 ["Connect"]
       48 CALL                             R7 2 1
       49 LOADNIL                          R8
       50 LOADB                            R9 0
       51 NEWCLOSURE                       R10 P3
       52 CAPTURE                          REF R4
       53 CAPTURE                          VAL R2
       54 NEWCLOSURE                       R11 P4
       55 CAPTURE                          VAL R0
       56 CAPTURE                          REF R8
       57 CAPTURE                          UPVAL U6
       58 CAPTURE                          VAL R10
       59 CAPTURE                          VAL R6
       60 CAPTURE                          REF R4
       61 CAPTURE                          VAL R2
       62 CAPTURE                          UPVAL U0
       63 CAPTURE                          VAL R1
       64 CAPTURE                          UPVAL U1
       65 CAPTURE                          UPVAL U2
       66 CAPTURE                          REF R9
       67 MOVE                             R13 R11
       68 FASTPCALL                        pcall 1 ; [+2]
       69 GETIMPORT                        R12 K9 [pcall]
       71 CALL                             R12 1 2
       72 NAMECALL                         R14 R7 K10 ["Disconnect"]
       74 CALL                             R14 1 0
       75 JUMPIFNOT                        R5 ; [+4]
       76 GETTABLEKS                       R14 R5 K11 ["release"]
       78 CALL                             R14 0 0
       79 LOADNIL                          R5
       80 NOT                              R14 R12
       81 JUMPIF                           R14 ; [+4]
       82 JUMPIFNOTEQKNIL                  R13 ; [+2]
       84 LOADB                            R14 0 +1
       85 LOADB                            R14 1
       86 JUMPIFNOT                        R8 ; [+7]
       87 JUMPIFNOT                        R14 ; [+6]
       88 JUMPIF                           R9 ; [+5]
       89 GETUPVAL                         R15 6
       90 GETTABLEKS                       R15 R15 K12 ["discard"]
       92 MOVE                             R16 R8
       93 CALL                             R15 1 0
       94 JUMPIF                           R12 ; [+15]
       95 GETIMPORT                        R15 K14 [warn]
       97 LOADK                            R16 K15 ["Could not capture the annotation screenshot: %*"]
       98 FASTCALL1                        TOSTRING R13 ; [+3]
       99 MOVE                             R19 R13
      100 GETIMPORT                        R18 K17 [tostring]
      102 CALL                             R18 1 1
      103 NAMECALL                         R16 R16 K18 ["format"]
      105 CALL                             R16 2 1
      106 CALL                             R15 1 0
      107 LOADK                            R15 K19 ["Could not capture the screenshot. Try saving again."]
      108 CLOSEUPVALS                      R4
      109 RETURN                           R15 1
      110 CLOSEUPVALS                      R4
      111 RETURN                           R13 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useCallback"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 NEWTABLE                         R4 0 2
       13 MOVE                             R5 R0
       14 MOVE                             R6 R1
       15 SETLIST                          R4 R5 2 [1]
       17 CALL                             R2 2 1
       18 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["Workspace"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 LOADK                            R5 K8 ["Annotations"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstAncestor"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K11 [require]
       27 GETTABLEKS                       R5 R3 K12 ["Parent"]
       29 GETTABLEKS                       R5 R5 K13 ["React"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K11 [require]
       34 GETTABLEKS                       R6 R3 K14 ["Adapters"]
       36 GETTABLEKS                       R6 R6 K15 ["Persistence"]
       38 GETTABLEKS                       R6 R6 K16 ["CommonTypes"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K11 [require]
       43 GETTABLEKS                       R7 R3 K14 ["Adapters"]
       45 GETTABLEKS                       R7 R7 K15 ["Persistence"]
       47 GETTABLEKS                       R7 R7 K17 ["NoteStore"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K11 [require]
       52 GETTABLEKS                       R8 R3 K14 ["Adapters"]
       54 GETTABLEKS                       R8 R8 K18 ["Playtest"]
       56 GETTABLEKS                       R8 R8 K19 ["Types"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K11 [require]
       61 GETTABLEKS                       R9 R3 K20 ["Notes"]
       63 GETTABLEKS                       R9 R9 K19 ["Types"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K11 [require]
       68 GETTABLEKS                       R10 R3 K21 ["Viewport"]
       70 GETTABLEKS                       R10 R10 K22 ["CameraHold"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K11 [require]
       75 GETTABLEKS                       R11 R3 K14 ["Adapters"]
       77 GETTABLEKS                       R11 R11 K23 ["Studio"]
       79 GETTABLEKS                       R11 R11 K24 ["Screenshot"]
       81 CALL                             R10 1 1
       82 DUPCLOSURE                       R11 K25 [PROTO_0]
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R1
       85 DUPCLOSURE                       R12 K26 [PROTO_1]
       86 CAPTURE                          VAL R9
       87 DUPCLOSURE                       R13 K27 [PROTO_8]
       88 CAPTURE                          VAL R4
       89 CAPTURE                          VAL R11
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R0
       93 CAPTURE                          VAL R10
       94 RETURN                           R13 1
