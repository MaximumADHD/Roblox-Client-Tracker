PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["PeakLevel"]
        2 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["getInputs"]
        5 MOVE                             R4 R0
        6 CALL                             R3 1 3
        7 FORGPREP                         R3
        8 LOADB                            R8 1
        9 SETTABLE                         R8 R2 R7
       10 FORGLOOP                         R3 2 ; [-3]
       12 NEWTABLE                         R3 0 0
       14 LOADK                            R6 K1 ["Input"]
       15 NAMECALL                         R4 R1 K2 ["GetConnectedWires"]
       17 CALL                             R4 2 3
       18 FORGPREP                         R4
       19 GETTABLEKS                       R9 R8 K3 ["SourceInstance"]
       21 JUMPIFNOT                        R9 ; [+5]
       22 GETTABLE                         R10 R2 R9
       23 JUMPIFNOT                        R10 ; [+3]
       24 LOADB                            R10 1
       25 SETTABLE                         R10 R3 R9
       26 JUMP                             ; [+3]
       27 NAMECALL                         R10 R8 K4 ["Destroy"]
       29 CALL                             R10 1 0
       30 FORGLOOP                         R4 2 ; [-12]
       32 MOVE                             R4 R2
       33 LOADNIL                          R5
       34 LOADNIL                          R6
       35 FORGPREP                         R4
       36 GETTABLE                         R9 R3 R7
       37 JUMPIF                           R9 ; [+9]
       38 GETIMPORT                        R9 K7 [Instance.new]
       40 LOADK                            R10 K8 ["Wire"]
       41 MOVE                             R11 R1
       42 CALL                             R9 2 1
       43 SETTABLEKS                       R7 R9 K3 ["SourceInstance"]
       45 SETTABLEKS                       R1 R9 K9 ["TargetInstance"]
       47 FORGLOOP                         R4 1 ; [-12]
       49 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETIMPORT                        R1 K2 [Instance.new]
        7 LOADK                            R2 K3 ["AudioAnalyzer"]
        8 GETUPVAL                         R3 0
        9 CALL                             R1 2 1
       10 LOADB                            R2 0
       11 SETTABLEKS                       R2 R1 K4 ["SpectrumEnabled"]
       13 GETUPVAL                         R2 1
       14 SETTABLE                         R1 R2 R0
       15 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_4:
        0 LOADK                            R3 K0 ["AudioEmitter"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 0
        7 JUMPIFNOTEQKNIL                  R2 ; [+3]
        9 LOADNIL                          R1
       10 JUMP                             ; [+11]
       11 GETIMPORT                        R2 K4 [Instance.new]
       13 LOADK                            R3 K5 ["AudioAnalyzer"]
       14 GETUPVAL                         R4 0
       15 CALL                             R2 2 1
       16 LOADB                            R3 0
       17 SETTABLEKS                       R3 R2 K6 ["SpectrumEnabled"]
       19 GETUPVAL                         R3 1
       20 SETTABLE                         R2 R3 R0
       21 MOVE                             R1 R2
       22 JUMPIF                           R1 ; [+1]
       23 RETURN                           R0 0
       24 GETUPVAL                         R2 2
       25 MOVE                             R3 R0
       26 MOVE                             R4 R1
       27 CALL                             R2 2 0
       28 GETUPVAL                         R3 3
       29 GETTABLE                         R2 R3 R0
       30 JUMPIFNOT                        R2 ; [+5]
       31 GETUPVAL                         R3 3
       32 GETTABLE                         R2 R3 R0
       33 NAMECALL                         R2 R2 K7 ["Disconnect"]
       35 CALL                             R2 1 0
       36 GETUPVAL                         R2 3
       37 GETTABLEKS                       R3 R0 K8 ["WiringChanged"]
       39 NEWCLOSURE                       R5 P0
       40 CAPTURE                          UPVAL U2
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R1
       43 NAMECALL                         R3 R3 K9 ["Connect"]
       45 CALL                             R3 2 1
       46 SETTABLE                         R3 R2 R0
       47 RETURN                           R0 0

PROTO_5:
        0 JUMPIF                           R0 ; [+4]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["Standard"]
        4 RETURN                           R1 1
        5 LOADK                            R1 K1 [0.7]
        6 JUMPIFNOTLE                      R0 R1 ; [+5]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["Success"]
       11 RETURN                           R1 1
       12 LOADN                            R1 1
       13 JUMPIFNOTLT                      R0 R1 ; [+5]
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K3 ["Warning"]
       18 RETURN                           R1 1
       19 GETUPVAL                         R1 0
       20 GETTABLEKS                       R1 R1 K4 ["Alert"]
       22 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Alert"]
        3 JUMPIFNOTEQ                      R0 R2 ; [+3]
        5 LOADN                            R1 0
        6 RETURN                           R1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K1 ["Warning"]
       10 JUMPIFNOTEQ                      R0 R2 ; [+3]
       12 LOADN                            R1 1
       13 RETURN                           R1 1
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K2 ["Success"]
       17 JUMPIFNOTEQ                      R0 R2 ; [+3]
       19 LOADN                            R1 2
       20 RETURN                           R1 1
       21 LOADN                            R1 3
       22 RETURN                           R1 1

PROTO_7:
        0 LOADK                            R3 K0 ["Sound"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+16]
        5 GETTABLEKS                       R1 R0 K2 ["IsPlaying"]
        7 JUMPIFNOT                        R1 ; [+13]
        8 GETTABLEKS                       R3 R0 K4 ["PlaybackLoudness"]
       10 DIVK                             R2 R3 K3 [1000]
       11 LOADN                            R3 0
       12 LOADK                            R4 K5 [1.5]
       13 FASTCALL                         MATH_CLAMP ; [+2]
       14 GETIMPORT                        R1 K8 [math.clamp]
       16 CALL                             R1 3 1
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K9 ["Playing"]
       20 RETURN                           R1 2
       21 GETUPVAL                         R2 1
       22 GETTABLE                         R1 R2 R0
       23 JUMPIFNOTEQKNIL                  R1 ; [+4]
       25 GETUPVAL                         R1 2
       26 MOVE                             R2 R0
       27 CALL                             R1 1 0
       28 GETUPVAL                         R2 1
       29 GETTABLE                         R1 R2 R0
       30 JUMPIFNOTEQKNIL                  R1 ; [+6]
       32 LOADNIL                          R2
       33 GETUPVAL                         R3 0
       34 GETTABLEKS                       R3 R3 K10 ["Stopped"]
       36 RETURN                           R2 2
       37 GETUPVAL                         R2 3
       38 GETTABLEKS                       R2 R2 K11 ["getPlayingState"]
       40 MOVE                             R3 R0
       41 CALL                             R2 1 1
       42 LOADB                            R3 0
       43 GETUPVAL                         R4 0
       44 GETTABLEKS                       R4 R4 K12 ["Unknown"]
       46 JUMPIFNOTEQ                      R2 R4 ; [+3]
       48 GETUPVAL                         R3 4
       49 CALL                             R3 0 1
       50 GETUPVAL                         R4 0
       51 GETTABLEKS                       R4 R4 K9 ["Playing"]
       53 JUMPIFEQ                         R2 R4 ; [+5]
       55 JUMPIF                           R3 ; [+3]
       56 LOADNIL                          R4
       57 MOVE                             R5 R2
       58 RETURN                           R4 2
       59 GETUPVAL                         R5 5
       60 MOVE                             R6 R1
       61 CALL                             R5 1 1
       62 LOADN                            R6 0
       63 LOADK                            R7 K5 [1.5]
       64 FASTCALL                         MATH_CLAMP ; [+2]
       65 GETIMPORT                        R4 K8 [math.clamp]
       67 CALL                             R4 3 1
       68 MOVE                             R5 R2
       69 RETURN                           R4 2

PROTO_8:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 2
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["set"]
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 CALL                             R3 2 0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["heldVolume"]
       12 MOVE                             R4 R0
       13 CALL                             R3 1 1
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K2 ["Unknown"]
       17 JUMPIFNOTEQ                      R2 R4 ; [+9]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K3 ["wasRecentlyAudible"]
       22 MOVE                             R5 R0
       23 CALL                             R4 1 1
       24 JUMPIF                           R4 ; [+2]
       25 LOADNIL                          R4
       26 RETURN                           R4 1
       27 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+13]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["getPlayingState"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["Playing"]
       11 JUMPIFEQ                         R2 R3 ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 RETURN                           R1 1
       16 GETUPVAL                         R2 3
       17 GETTABLEKS                       R2 R2 K2 ["getMetering"]
       19 MOVE                             R3 R0
       20 CALL                             R2 1 1
       21 JUMPIFNOTEQKNIL                  R2 ; [+2]
       23 LOADB                            R1 0 +1
       24 LOADB                            R1 1
       25 RETURN                           R1 1

PROTO_10:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+1]
        2 GETUPVAL                         R1 1
        3 SETUPVAL                         R1 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 1
        1 GETTABLEKS                       R1 R1 K0 ["create"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 SETUPVAL                         R1 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETUPVAL                         R2 0
        4 GETTABLE                         R1 R2 R0
        5 NAMECALL                         R1 R1 K0 ["Disconnect"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 LOADNIL                          R2
       10 SETTABLE                         R2 R1 R0
       11 GETUPVAL                         R2 1
       12 GETTABLE                         R1 R2 R0
       13 JUMPIFNOT                        R1 ; [+8]
       14 GETUPVAL                         R2 1
       15 GETTABLE                         R1 R2 R0
       16 NAMECALL                         R1 R1 K1 ["Destroy"]
       18 CALL                             R1 1 0
       19 GETUPVAL                         R1 1
       20 LOADNIL                          R2
       21 SETTABLE                         R2 R1 R0
       22 GETUPVAL                         R1 2
       23 GETTABLEKS                       R1 R1 K2 ["clear"]
       25 MOVE                             R2 R0
       26 CALL                             R1 1 0
       27 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["clear"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 1
        1 GETTABLEKS                       R0 R0 K0 ["create"]
        3 LOADK                            R1 K1 ["Metering"]
        4 CALL                             R0 1 1
        5 SETUPVAL                         R0 0
        6 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 NEWTABLE                         R0 0 0
       11 SETUPVAL                         R0 0
       12 NEWTABLE                         R0 0 0
       14 SETUPVAL                         R0 1
       15 GETUPVAL                         R0 2
       16 GETTABLEKS                       R0 R0 K1 ["reset"]
       18 CALL                             R0 0 0
       19 GETUPVAL                         R0 3
       20 JUMPIFNOT                        R0 ; [+7]
       21 GETUPVAL                         R0 4
       22 GETTABLEKS                       R0 R0 K2 ["destroy"]
       24 GETUPVAL                         R1 3
       25 CALL                             R0 1 0
       26 LOADNIL                          R0
       27 SETUPVAL                         R0 3
       28 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioViewportVisualizations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["SoundEmitterUtil"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["ContainersUtil"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K7 ["Util"]
       31 GETTABLEKS                       R4 R4 K10 ["MeterHold"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K11 ["Types"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K12 ["Packages"]
       45 GETTABLEKS                       R6 R6 K13 ["Foundation"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K14 ["Bin"]
       52 GETTABLEKS                       R7 R7 K15 ["Common"]
       54 GETTABLEKS                       R7 R7 K16 ["defineLuaFlags"]
       56 CALL                             R6 1 1
       57 GETTABLEKS                       R6 R6 K17 ["getFFlagAudioViewportVisualizationsMeterUnknownSources"]
       59 GETTABLEKS                       R7 R4 K18 ["PlayingState"]
       61 GETTABLEKS                       R8 R5 K19 ["Enums"]
       63 GETTABLEKS                       R8 R8 K20 ["StatusBadgeVariant"]
       65 NEWTABLE                         R9 16 0
       67 NEWTABLE                         R10 0 0
       69 NEWTABLE                         R11 0 0
       71 LOADNIL                          R12
       72 GETTABLEKS                       R13 R3 K21 ["create"]
       74 CALL                             R13 0 1
       75 DUPCLOSURE                       R14 K22 [PROTO_0]
       76 MOVE                             R15 R14
       77 DUPCLOSURE                       R16 K23 [PROTO_1]
       78 CAPTURE                          VAL R1
       79 NEWCLOSURE                       R17 P2
       80 CAPTURE                          REF R12
       81 CAPTURE                          REF R10
       82 NEWCLOSURE                       R18 P3
       83 CAPTURE                          REF R12
       84 CAPTURE                          REF R10
       85 CAPTURE                          VAL R16
       86 CAPTURE                          REF R11
       87 DUPCLOSURE                       R19 K24 [PROTO_5]
       88 CAPTURE                          VAL R8
       89 SETTABLEKS                       R19 R9 K25 ["meterVariant"]
       91 DUPCLOSURE                       R19 K26 [PROTO_6]
       92 CAPTURE                          VAL R8
       93 SETTABLEKS                       R19 R9 K27 ["variantRank"]
       95 NEWCLOSURE                       R19 P6
       96 CAPTURE                          VAL R7
       97 CAPTURE                          REF R10
       98 CAPTURE                          VAL R18
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R6
      101 CAPTURE                          REF R15
      102 NEWCLOSURE                       R20 P7
      103 CAPTURE                          VAL R19
      104 CAPTURE                          REF R13
      105 CAPTURE                          VAL R7
      106 SETTABLEKS                       R20 R9 K28 ["getMetering"]
      108 DUPCLOSURE                       R20 K29 [PROTO_9]
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R1
      111 CAPTURE                          VAL R7
      112 CAPTURE                          VAL R9
      113 SETTABLEKS                       R20 R9 K30 ["isPlaying"]
      115 NEWCLOSURE                       R20 P9
      116 CAPTURE                          REF R15
      117 CAPTURE                          VAL R14
      118 SETTABLEKS                       R20 R9 K31 ["_setPeakLevelReaderForTesting"]
      120 NEWCLOSURE                       R20 P10
      121 CAPTURE                          REF R13
      122 CAPTURE                          VAL R3
      123 SETTABLEKS                       R20 R9 K32 ["_setClockForTesting"]
      125 NEWCLOSURE                       R20 P11
      126 CAPTURE                          REF R11
      127 CAPTURE                          REF R10
      128 CAPTURE                          REF R13
      129 SETTABLEKS                       R20 R9 K33 ["remove"]
      131 NEWCLOSURE                       R20 P12
      132 CAPTURE                          REF R13
      133 SETTABLEKS                       R20 R9 K34 ["clearHeldLevel"]
      135 NEWCLOSURE                       R20 P13
      136 CAPTURE                          REF R12
      137 CAPTURE                          VAL R2
      138 SETTABLEKS                       R20 R9 K35 ["onOpenView"]
      140 NEWCLOSURE                       R20 P14
      141 CAPTURE                          REF R11
      142 CAPTURE                          REF R10
      143 CAPTURE                          REF R13
      144 CAPTURE                          REF R12
      145 CAPTURE                          VAL R2
      146 SETTABLEKS                       R20 R9 K36 ["onCloseView"]
      148 CLOSEUPVALS                      R10
      149 RETURN                           R9 1
