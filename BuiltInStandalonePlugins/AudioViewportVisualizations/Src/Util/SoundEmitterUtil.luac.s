PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["DistanceAttenuationMode"]
        2 GETIMPORT                        R2 K3 [Enum.DistanceAttenuationMode.Custom]
        4 JUMPIFEQ                         R1 R2 ; [+4]
        6 GETTABLEKS                       R1 R0 K4 ["DistanceAttenuationBounds"]
        8 RETURN                           R1 1
        9 NAMECALL                         R1 R0 K5 ["GetDistanceAttenuation"]
       11 CALL                             R1 1 1
       12 LOADK                            R2 K6 [Infinity]
       13 LOADK                            R3 K7 [-Infinity]
       14 GETIMPORT                        R4 K9 [pairs]
       16 MOVE                             R5 R1
       17 CALL                             R4 1 3
       18 FORGPREP_NEXT                    R4
       19 FASTCALL2                        MATH_MIN R2 R7 ; [+5]
       21 MOVE                             R10 R2
       22 MOVE                             R11 R7
       23 GETIMPORT                        R9 K12 [math.min]
       25 CALL                             R9 2 1
       26 MOVE                             R2 R9
       27 FASTCALL2                        MATH_MAX R3 R7 ; [+5]
       29 MOVE                             R10 R3
       30 MOVE                             R11 R7
       31 GETIMPORT                        R9 K14 [math.max]
       33 CALL                             R9 2 1
       34 MOVE                             R3 R9
       35 FORGLOOP                         R4 1 ; [-17]
       37 JUMPIFNOTEQKN                    R2 K6 [Infinity] ; [+31]
       39 GETIMPORT                        R5 K16 [game]
       41 LOADK                            R7 K17 ["AudioEmitterPannerMinDistanceNumerator"]
       42 NAMECALL                         R5 R5 K18 ["GetFastInt"]
       44 CALL                             R5 2 1
       45 LOADN                            R7 1
       46 GETIMPORT                        R8 K16 [game]
       48 LOADK                            R10 K19 ["AudioEmitterPannerMinDistanceDenominator"]
       49 NAMECALL                         R8 R8 K18 ["GetFastInt"]
       51 CALL                             R8 2 -1
       52 FASTCALL                         MATH_MAX ; [+2]
       53 GETIMPORT                        R6 K14 [math.max]
       55 CALL                             R6 -1 1
       56 DIV                              R4 R5 R6
       57 GETIMPORT                        R5 K16 [game]
       59 LOADK                            R7 K20 ["AudioEmitterPannerMaxDistance"]
       60 NAMECALL                         R5 R5 K18 ["GetFastInt"]
       62 CALL                             R5 2 1
       63 GETIMPORT                        R6 K23 [NumberRange.new]
       65 MOVE                             R7 R4
       66 MOVE                             R8 R5
       67 CALL                             R6 2 -1
       68 RETURN                           R6 -1
       69 GETIMPORT                        R4 K23 [NumberRange.new]
       71 MOVE                             R5 R2
       72 MOVE                             R6 R3
       73 CALL                             R4 2 -1
       74 RETURN                           R4 -1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 LOADK                            R4 K0 ["Input"]
        3 NAMECALL                         R2 R0 K1 ["GetConnectedWires"]
        5 CALL                             R2 2 3
        6 FORGPREP                         R2
        7 GETTABLEKS                       R7 R6 K2 ["SourceInstance"]
        9 JUMPIFNOT                        R7 ; [+8]
       10 GETTABLEKS                       R9 R6 K2 ["SourceInstance"]
       12 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       14 MOVE                             R8 R1
       15 GETIMPORT                        R7 K5 [table.insert]
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-12]
       20 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["Active"]
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETTABLEKS                       R2 R0 K1 ["Muted"]
        6 NOT                              R1 R2
        7 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["IsPlaying"]
        3 RETURN                           R0 1

PROTO_4:
        0 LOADK                            R3 K0 ["AudioDeviceInput"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+8]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          VAL R0
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R1 K3 [pcall]
       10 CALL                             R1 1 2
       11 AND                              R3 R1 R2
       12 RETURN                           R3 1
       13 NEWCLOSURE                       R2 P1
       14 CAPTURE                          VAL R0
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R1 K3 [pcall]
       18 CALL                             R1 1 2
       19 JUMPIF                           R1 ; [+2]
       20 LOADNIL                          R3
       21 RETURN                           R3 1
       22 JUMPIFEQKB                       R2 TRUE ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Input"]
        2 NAMECALL                         R0 R0 K1 ["GetConnectedWires"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIFNOT                        R1 ; [+2]
        7 MOVE                             R3 R2
        8 RETURN                           R3 1
        9 NEWTABLE                         R3 0 0
       11 RETURN                           R3 1

PROTO_7:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["SourceInstance"]
        6 JUMPIFNOT                        R6 ; [+2]
        7 LOADB                            R6 1
        8 RETURN                           R6 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADB                            R1 0
       12 RETURN                           R1 1

PROTO_8:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["SourceInstance"]
        6 JUMPIFNOT                        R6 ; [+46]
        7 GETUPVAL                         R8 0
        8 GETTABLE                         R7 R8 R6
        9 JUMPIF                           R7 ; [+43]
       10 GETUPVAL                         R7 0
       11 LOADB                            R8 1
       12 SETTABLE                         R8 R7 R6
       13 GETUPVAL                         R7 1
       14 MOVE                             R8 R6
       15 CALL                             R7 1 1
       16 JUMPIFNOT                        R7 ; [+2]
       17 LOADB                            R8 1
       18 RETURN                           R8 1
       19 NEWCLOSURE                       R10 P0
       20 CAPTURE                          VAL R6
       21 FASTPCALL                        pcall 1 ; [+2]
       22 GETIMPORT                        R9 K2 [pcall]
       24 CALL                             R9 1 2
       25 JUMPIFNOT                        R9 ; [+2]
       26 MOVE                             R8 R10
       27 JUMP                             ; [+2]
       28 NEWTABLE                         R8 0 0
       30 GETUPVAL                         R9 2
       31 MOVE                             R10 R8
       32 CALL                             R9 1 1
       33 JUMPIFNOT                        R9 ; [+2]
       34 LOADB                            R9 1
       35 RETURN                           R9 1
       36 JUMPIFNOTEQKNIL                  R7 ; [+16]
       38 MOVE                             R10 R8
       39 LOADNIL                          R11
       40 LOADNIL                          R12
       41 FORGPREP                         R10
       42 GETTABLEKS                       R15 R14 K0 ["SourceInstance"]
       44 JUMPIFNOT                        R15 ; [+2]
       45 LOADB                            R9 1
       46 JUMP                             ; [+3]
       47 FORGLOOP                         R10 2 ; [-6]
       49 LOADB                            R9 0
       50 JUMPIF                           R9 ; [+2]
       51 LOADB                            R9 1
       52 SETUPVAL                         R9 3
       53 FORGLOOP                         R1 2 ; [-50]
       55 LOADB                            R1 0
       56 RETURN                           R1 1

PROTO_9:
        0 LOADK                            R3 K0 ["Sound"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+11]
        5 GETTABLEKS                       R2 R0 K2 ["IsPlaying"]
        7 JUMPIFNOT                        R2 ; [+4]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K3 ["Playing"]
       11 RETURN                           R1 1
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K4 ["Stopped"]
       15 RETURN                           R1 1
       16 LOADK                            R3 K5 ["AudioEmitter"]
       17 NAMECALL                         R1 R0 K1 ["IsA"]
       19 CALL                             R1 2 1
       20 JUMPIF                           R1 ; [+4]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K4 ["Stopped"]
       24 RETURN                           R1 1
       25 NEWTABLE                         R1 0 0
       27 LOADB                            R2 0
       28 DUPCLOSURE                       R3 K6 [PROTO_4]
       29 DUPCLOSURE                       R4 K7 [PROTO_6]
       30 DUPCLOSURE                       R5 K8 [PROTO_7]
       31 NEWCLOSURE                       R6 P3
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R6
       35 CAPTURE                          REF R2
       36 MOVE                             R7 R6
       37 NEWCLOSURE                       R10 P4
       38 CAPTURE                          VAL R0
       39 FASTPCALL                        pcall 1 ; [+2]
       40 GETIMPORT                        R9 K10 [pcall]
       42 CALL                             R9 1 2
       43 JUMPIFNOT                        R9 ; [+2]
       44 MOVE                             R8 R10
       45 JUMP                             ; [+2]
       46 NEWTABLE                         R8 0 0
       48 CALL                             R7 1 1
       49 JUMPIFNOT                        R7 ; [+5]
       50 GETUPVAL                         R7 0
       51 GETTABLEKS                       R7 R7 K3 ["Playing"]
       53 CLOSEUPVALS                      R2
       54 RETURN                           R7 1
       55 JUMPIFNOT                        R2 ; [+4]
       56 GETUPVAL                         R7 0
       57 GETTABLEKS                       R7 R7 K11 ["Unknown"]
       59 JUMP                             ; [+3]
       60 GETUPVAL                         R7 0
       61 GETTABLEKS                       R7 R7 K4 ["Stopped"]
       63 CLOSEUPVALS                      R2
       64 RETURN                           R7 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+17]
        2 LOADK                            R3 K0 ["AudioEmitter"]
        3 NAMECALL                         R1 R0 K1 ["IsA"]
        5 CALL                             R1 2 1
        6 JUMPIFNOT                        R1 ; [+12]
        7 GETTABLEKS                       R1 R0 K2 ["PositionType"]
        9 GETIMPORT                        R2 K6 [Enum.EmitterPositionType.Instance]
       11 JUMPIFNOTEQ                      R1 R2 ; [+7]
       13 GETTABLEKS                       R1 R0 K7 ["PositionInstance"]
       15 JUMPIFNOT                        R1 ; [+3]
       16 GETTABLEKS                       R1 R0 K7 ["PositionInstance"]
       18 RETURN                           R1 1
       19 GETTABLEKS                       R1 R0 K8 ["Parent"]
       21 JUMPIF                           R1 ; [+2]
       22 LOADNIL                          R2
       23 RETURN                           R2 1
       24 LOADK                            R4 K0 ["AudioEmitter"]
       25 NAMECALL                         R2 R0 K1 ["IsA"]
       27 CALL                             R2 2 1
       28 JUMPIFNOT                        R2 ; [+17]
       29 LOADK                            R4 K9 ["Attachment"]
       30 NAMECALL                         R2 R1 K1 ["IsA"]
       32 CALL                             R2 2 1
       33 JUMPIF                           R2 ; [+10]
       34 LOADK                            R4 K10 ["PVInstance"]
       35 NAMECALL                         R2 R1 K1 ["IsA"]
       37 CALL                             R2 2 1
       38 JUMPIF                           R2 ; [+5]
       39 LOADK                            R4 K11 ["Camera"]
       40 NAMECALL                         R2 R1 K1 ["IsA"]
       42 CALL                             R2 2 1
       43 JUMPIFNOT                        R2 ; [+18]
       44 RETURN                           R1 1
       45 JUMP                             ; [+16]
       46 LOADK                            R4 K12 ["Sound"]
       47 NAMECALL                         R2 R0 K1 ["IsA"]
       49 CALL                             R2 2 1
       50 JUMPIFNOT                        R2 ; [+11]
       51 LOADK                            R4 K13 ["BasePart"]
       52 NAMECALL                         R2 R1 K1 ["IsA"]
       54 CALL                             R2 2 1
       55 JUMPIF                           R2 ; [+5]
       56 LOADK                            R4 K9 ["Attachment"]
       57 NAMECALL                         R2 R1 K1 ["IsA"]
       59 CALL                             R2 2 1
       60 JUMPIFNOT                        R2 ; [+1]
       61 RETURN                           R1 1
       62 LOADNIL                          R2
       63 RETURN                           R2 1

PROTO_11:
        0 LOADNIL                          R1
        1 LOADK                            R4 K0 ["AudioEmitter"]
        2 NAMECALL                         R2 R0 K1 ["IsA"]
        4 CALL                             R2 2 1
        5 JUMPIFNOT                        R2 ; [+5]
        6 NAMECALL                         R2 R0 K2 ["GetWorldCFrame"]
        8 CALL                             R2 1 1
        9 MOVE                             R1 R2
       10 JUMP                             ; [+9]
       11 LOADK                            R4 K3 ["Sound"]
       12 NAMECALL                         R2 R0 K1 ["IsA"]
       14 CALL                             R2 2 1
       15 JUMPIFNOT                        R2 ; [+4]
       16 NAMECALL                         R2 R0 K2 ["GetWorldCFrame"]
       18 CALL                             R2 1 1
       19 MOVE                             R1 R2
       20 JUMPIFNOT                        R1 ; [+3]
       21 GETTABLEKS                       R2 R1 K4 ["Position"]
       23 RETURN                           R2 1
       24 LOADNIL                          R2
       25 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioViewportVisualizations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["PlayingState"]
       16 NEWTABLE                         R3 8 0
       18 GETIMPORT                        R4 K10 [game]
       20 LOADK                            R6 K11 ["EmitterListenerPositionTypeEnabled"]
       21 NAMECALL                         R4 R4 K12 ["GetFastFlag"]
       23 CALL                             R4 2 1
       24 DUPCLOSURE                       R5 K13 [PROTO_0]
       25 SETTABLEKS                       R5 R3 K14 ["getDistanceAttenuationRange"]
       27 DUPCLOSURE                       R5 K15 [PROTO_1]
       28 SETTABLEKS                       R5 R3 K16 ["getInputs"]
       30 DUPCLOSURE                       R5 K17 [PROTO_9]
       31 CAPTURE                          VAL R2
       32 SETTABLEKS                       R5 R3 K18 ["getPlayingState"]
       34 DUPCLOSURE                       R5 K19 [PROTO_10]
       35 CAPTURE                          VAL R4
       36 SETTABLEKS                       R5 R3 K20 ["getEmissionSource"]
       38 DUPCLOSURE                       R5 K21 [PROTO_11]
       39 SETTABLEKS                       R5 R3 K22 ["getEmissionPosition"]
       41 RETURN                           R3 1
