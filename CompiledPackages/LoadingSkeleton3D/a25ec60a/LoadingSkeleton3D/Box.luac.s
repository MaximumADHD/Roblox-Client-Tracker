PROTO_0:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Folder"]
        3 CALL                             R0 1 1
        4 LOADK                            R1 K4 ["LoadingSkeleton3DBox"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 LOADB                            R1 0
        8 SETTABLEKS                       R1 R0 K6 ["Archivable"]
       10 GETUPVAL                         R1 0
       11 SETTABLEKS                       R1 R0 K7 ["Parent"]
       13 RETURN                           R0 1

PROTO_1:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+4]
        5 NAMECALL                         R1 R0 K2 ["GetBoundingBox"]
        7 CALL                             R1 1 2
        8 RETURN                           R2 1
        9 LOADK                            R3 K3 ["BasePart"]
       10 NAMECALL                         R1 R0 K1 ["IsA"]
       12 CALL                             R1 2 1
       13 JUMPIFNOT                        R1 ; [+3]
       14 GETTABLEKS                       R1 R0 K4 ["Size"]
       16 RETURN                           R1 1
       17 LOADK                            R1 K5 [{0, 0, 0}]
       18 RETURN                           R1 1

PROTO_2:
        0 LOADK                            R4 K0 ["Model"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+5]
        5 NAMECALL                         R2 R0 K2 ["GetBoundingBox"]
        7 CALL                             R2 1 2
        8 MOVE                             R1 R3
        9 JUMP                             ; [+9]
       10 LOADK                            R4 K3 ["BasePart"]
       11 NAMECALL                         R2 R0 K1 ["IsA"]
       13 CALL                             R2 2 1
       14 JUMPIFNOT                        R2 ; [+3]
       15 GETTABLEKS                       R1 R0 K4 ["Size"]
       17 JUMP                             ; [+1]
       18 LOADK                            R1 K5 [{0, 0, 0}]
       19 GETTABLEKS                       R2 R1 K6 ["Magnitude"]
       21 LOADK                            R3 K7 [0.001]
       22 JUMPIFNOTLT                      R2 R3 ; [+3]
       24 LOADK                            R2 K8 [{4, 4, 4}]
       25 RETURN                           R2 1
       26 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["fill"]
        2 GETTABLEKS                       R3 R0 K1 ["destroyed"]
        4 JUMPIF                           R3 ; [+2]
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 RETURN                           R0 0
        8 LOADK                            R7 K2 ["Model"]
        9 NAMECALL                         R5 R1 K3 ["IsA"]
       11 CALL                             R5 2 1
       12 JUMPIFNOT                        R5 ; [+5]
       13 NAMECALL                         R5 R1 K4 ["GetBoundingBox"]
       15 CALL                             R5 1 2
       16 MOVE                             R4 R6
       17 JUMP                             ; [+9]
       18 LOADK                            R7 K5 ["BasePart"]
       19 NAMECALL                         R5 R1 K3 ["IsA"]
       21 CALL                             R5 2 1
       22 JUMPIFNOT                        R5 ; [+3]
       23 GETTABLEKS                       R4 R1 K6 ["Size"]
       25 JUMP                             ; [+1]
       26 LOADK                            R4 K7 [{0, 0, 0}]
       27 GETTABLEKS                       R5 R4 K8 ["Magnitude"]
       29 LOADK                            R6 K9 [0.001]
       30 JUMPIFNOTLT                      R5 R6 ; [+3]
       32 LOADK                            R3 K10 [{4, 4, 4}]
       33 JUMP                             ; [+1]
       34 MOVE                             R3 R4
       35 SETTABLEKS                       R3 R2 K6 ["Size"]
       37 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R2 R0 K0 ["fill"]
        6 GETTABLEKS                       R3 R0 K1 ["destroyed"]
        8 JUMPIF                           R3 ; [+32]
        9 JUMPIFNOTEQKNIL                  R2 ; [+2]
       11 RETURN                           R0 0
       12 LOADK                            R7 K2 ["Model"]
       13 NAMECALL                         R5 R1 K3 ["IsA"]
       15 CALL                             R5 2 1
       16 JUMPIFNOT                        R5 ; [+5]
       17 NAMECALL                         R5 R1 K4 ["GetBoundingBox"]
       19 CALL                             R5 1 2
       20 MOVE                             R4 R6
       21 JUMP                             ; [+9]
       22 LOADK                            R7 K5 ["BasePart"]
       23 NAMECALL                         R5 R1 K3 ["IsA"]
       25 CALL                             R5 2 1
       26 JUMPIFNOT                        R5 ; [+3]
       27 GETTABLEKS                       R4 R1 K6 ["Size"]
       29 JUMP                             ; [+1]
       30 LOADK                            R4 K7 [{0, 0, 0}]
       31 GETTABLEKS                       R5 R4 K8 ["Magnitude"]
       33 LOADK                            R6 K9 [0.001]
       34 JUMPIFNOTLT                      R5 R6 ; [+3]
       36 LOADK                            R3 K10 [{4, 4, 4}]
       37 JUMP                             ; [+1]
       38 MOVE                             R3 R4
       39 SETTABLEKS                       R3 R2 K6 ["Size"]
       41 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETIMPORT                        R0 K2 [task.defer]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_6:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+19]
        5 LOADK                            R3 K2 ["Size"]
        6 NAMECALL                         R1 R0 K3 ["GetPropertyChangedSignal"]
        8 CALL                             R1 2 1
        9 GETUPVAL                         R3 0
       10 NAMECALL                         R1 R1 K4 ["Connect"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 1
       14 SETTABLE                         R1 R2 R0
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K5 ["connections"]
       18 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       20 MOVE                             R4 R1
       21 GETIMPORT                        R2 K8 [table.insert]
       23 CALL                             R2 2 0
       24 RETURN                           R0 0

PROTO_7:
        0 LOADK                            R3 K0 ["BasePart"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+19]
        5 LOADK                            R3 K2 ["Size"]
        6 NAMECALL                         R1 R0 K3 ["GetPropertyChangedSignal"]
        8 CALL                             R1 2 1
        9 GETUPVAL                         R3 0
       10 NAMECALL                         R1 R1 K4 ["Connect"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 1
       14 SETTABLE                         R1 R2 R0
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K5 ["connections"]
       18 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       20 MOVE                             R4 R1
       21 GETIMPORT                        R2 K8 [table.insert]
       23 CALL                             R2 2 0
       24 GETUPVAL                         R1 3
       25 JUMPIFNOT                        R1 ; [+1]
       26 RETURN                           R0 0
       27 LOADB                            R1 1
       28 SETUPVAL                         R1 3
       29 GETIMPORT                        R1 K11 [task.defer]
       31 NEWCLOSURE                       R2 P0
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U4
       35 CALL                             R1 1 0
       36 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFEQKNIL                     R1 ; [+23]
        4 NAMECALL                         R2 R1 K0 ["Disconnect"]
        6 CALL                             R2 1 0
        7 GETUPVAL                         R2 0
        8 LOADNIL                          R3
        9 SETTABLE                         R3 R2 R0
       10 GETIMPORT                        R2 K3 [table.find]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K4 ["connections"]
       15 MOVE                             R4 R1
       16 CALL                             R2 2 1
       17 JUMPIFEQKNIL                     R2 ; [+8]
       19 GETIMPORT                        R3 K6 [table.remove]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K4 ["connections"]
       24 MOVE                             R5 R2
       25 CALL                             R3 2 0
       26 GETUPVAL                         R2 2
       27 JUMPIFNOT                        R2 ; [+1]
       28 RETURN                           R0 0
       29 LOADB                            R2 1
       30 SETUPVAL                         R2 2
       31 GETIMPORT                        R2 K9 [task.defer]
       33 NEWCLOSURE                       R3 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          UPVAL U1
       36 CAPTURE                          UPVAL U3
       37 CALL                             R2 1 0
       38 RETURN                           R0 0

PROTO_9:
        0 LOADB                            R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          REF R2
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 LOADK                            R6 K0 ["BasePart"]
        6 NAMECALL                         R4 R1 K1 ["IsA"]
        8 CALL                             R4 2 1
        9 JUMPIFNOT                        R4 ; [+16]
       10 GETTABLEKS                       R5 R0 K2 ["connections"]
       12 LOADK                            R8 K3 ["Size"]
       13 NAMECALL                         R6 R1 K4 ["GetPropertyChangedSignal"]
       15 CALL                             R6 2 1
       16 MOVE                             R8 R3
       17 NAMECALL                         R6 R6 K5 ["Connect"]
       19 CALL                             R6 2 -1
       20 FASTCALL                         TABLE_INSERT ; [+2]
       21 GETIMPORT                        R4 K8 [table.insert]
       23 CALL                             R4 -1 0
       24 CLOSEUPVALS                      R2
       25 RETURN                           R0 0
       26 LOADK                            R6 K9 ["Model"]
       27 NAMECALL                         R4 R1 K1 ["IsA"]
       29 CALL                             R4 2 1
       30 JUMPIF                           R4 ; [+2]
       31 CLOSEUPVALS                      R2
       32 RETURN                           R0 0
       33 NEWTABLE                         R4 0 0
       35 NEWCLOSURE                       R5 P1
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R4
       38 CAPTURE                          VAL R0
       39 NAMECALL                         R6 R1 K10 ["GetDescendants"]
       41 CALL                             R6 1 3
       42 FORGPREP                         R6
       43 LOADK                            R13 K0 ["BasePart"]
       44 NAMECALL                         R11 R10 K1 ["IsA"]
       46 CALL                             R11 2 1
       47 JUMPIFNOT                        R11 ; [+17]
       48 LOADK                            R13 K3 ["Size"]
       49 NAMECALL                         R11 R10 K4 ["GetPropertyChangedSignal"]
       51 CALL                             R11 2 1
       52 MOVE                             R13 R3
       53 NAMECALL                         R11 R11 K5 ["Connect"]
       55 CALL                             R11 2 1
       56 SETTABLE                         R11 R4 R10
       57 GETTABLEKS                       R13 R0 K2 ["connections"]
       59 FASTCALL2                        TABLE_INSERT R13 R11 ; [+4]
       61 MOVE                             R14 R11
       62 GETIMPORT                        R12 K8 [table.insert]
       64 CALL                             R12 2 0
       65 FORGLOOP                         R6 2 ; [-23]
       67 GETTABLEKS                       R7 R0 K2 ["connections"]
       69 GETTABLEKS                       R8 R1 K11 ["DescendantAdded"]
       71 NEWCLOSURE                       R10 P2
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R0
       75 CAPTURE                          REF R2
       76 CAPTURE                          VAL R1
       77 NAMECALL                         R8 R8 K5 ["Connect"]
       79 CALL                             R8 2 -1
       80 FASTCALL                         TABLE_INSERT ; [+2]
       81 GETIMPORT                        R6 K8 [table.insert]
       83 CALL                             R6 -1 0
       84 GETTABLEKS                       R7 R0 K2 ["connections"]
       86 GETTABLEKS                       R8 R1 K12 ["DescendantRemoving"]
       88 NEWCLOSURE                       R10 P3
       89 CAPTURE                          VAL R4
       90 CAPTURE                          VAL R0
       91 CAPTURE                          REF R2
       92 CAPTURE                          VAL R1
       93 NAMECALL                         R8 R8 K5 ["Connect"]
       95 CALL                             R8 2 -1
       96 FASTCALL                         TABLE_INSERT ; [+2]
       97 GETIMPORT                        R6 K8 [table.insert]
       99 CALL                             R6 -1 0
      100 CLOSEUPVALS                      R2
      101 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["pulseColors"]
        3 CALL                             R1 0 2
        4 SETTABLEKS                       R1 R0 K1 ["Color3"]
        6 LOADK                            R3 K2 [0.5]
        7 SETTABLEKS                       R3 R0 K3 ["Transparency"]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K4 ["ReducedMotionEnabled"]
       12 JUMPIFNOT                        R4 ; [+2]
       13 DUPTABLE                         R3 K6 [{["Transparency"] = 0.4}]
       14 JUMP                             ; [+3]
       15 DUPTABLE                         R3 K7 [{["Color3"], ["Transparency"] = 0.4}]
       16 SETTABLEKS                       R2 R3 K1 ["Color3"]
       18 GETUPVAL                         R4 2
       19 MOVE                             R6 R0
       20 GETIMPORT                        R7 K10 [TweenInfo.new]
       22 LOADK                            R8 K11 [0.75]
       23 GETIMPORT                        R9 K15 [Enum.EasingStyle.Sine]
       25 GETIMPORT                        R10 K18 [Enum.EasingDirection.InOut]
       27 LOADN                            R11 -1
       28 LOADB                            R12 1
       29 CALL                             R7 5 1
       30 MOVE                             R8 R3
       31 NAMECALL                         R4 R4 K19 ["Create"]
       33 CALL                             R4 4 1
       34 NAMECALL                         R5 R4 K20 ["Play"]
       36 CALL                             R5 1 0
       37 RETURN                           R4 1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["fill"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+58]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["colorForStatus"]
        7 GETTABLEKS                       R3 R0 K2 ["status"]
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K3 ["fillTransparencyForStatus"]
       13 GETTABLEKS                       R4 R0 K2 ["status"]
       15 CALL                             R3 1 1
       16 GETTABLEKS                       R4 R0 K4 ["container"]
       18 NAMECALL                         R4 R4 K5 ["GetChildren"]
       20 CALL                             R4 1 3
       21 FORGPREP                         R4
       22 LOADK                            R11 K6 ["Highlight"]
       23 NAMECALL                         R9 R8 K7 ["IsA"]
       25 CALL                             R9 2 1
       26 JUMPIFNOT                        R9 ; [+7]
       27 SETTABLEKS                       R2 R8 K8 ["FillColor"]
       29 SETTABLEKS                       R2 R8 K9 ["OutlineColor"]
       31 SETTABLEKS                       R3 R8 K10 ["FillTransparency"]
       33 JUMP                             ; [+24]
       34 LOADK                            R11 K11 ["SelectionBox"]
       35 NAMECALL                         R9 R8 K7 ["IsA"]
       37 CALL                             R9 2 1
       38 JUMPIFNOT                        R9 ; [+3]
       39 SETTABLEKS                       R2 R8 K12 ["Color3"]
       41 JUMP                             ; [+16]
       42 LOADK                            R11 K13 ["BoxHandleAdornment"]
       43 NAMECALL                         R9 R8 K7 ["IsA"]
       45 CALL                             R9 2 1
       46 JUMPIFNOT                        R9 ; [+11]
       47 SETTABLEKS                       R2 R8 K12 ["Color3"]
       49 GETTABLEKS                       R10 R8 K14 ["Name"]
       51 JUMPIFNOTEQKS                    R10 K15 ["Fill"] ; [+3]
       53 MOVE                             R9 R3
       54 JUMP                             ; [+1]
       55 LOADN                            R9 0
       56 SETTABLEKS                       R9 R8 K16 ["Transparency"]
       58 FORGLOOP                         R4 2 ; [-37]
       60 RETURN                           R0 0
       61 GETUPVAL                         R4 1
       62 GETTABLEKS                       R5 R0 K2 ["status"]
       64 GETTABLE                         R3 R4 R5
       65 JUMPIFEQKB                       R3 TRUE ; [+2]
       67 LOADB                            R2 0 +1
       68 LOADB                            R2 1
       69 JUMPIFNOT                        R2 ; [+5]
       70 GETTABLEKS                       R3 R0 K17 ["pulseTween"]
       72 JUMPIFEQKNIL                     R3 ; [+2]
       74 RETURN                           R0 0
       75 GETUPVAL                         R3 2
       76 CALL                             R3 0 1
       77 JUMPIFNOT                        R3 ; [+43]
       78 GETTABLEKS                       R3 R0 K18 ["boundsInstance"]
       80 JUMPIFEQKNIL                     R3 ; [+40]
       82 GETTABLEKS                       R3 R0 K18 ["boundsInstance"]
       84 GETTABLEKS                       R4 R0 K0 ["fill"]
       86 GETTABLEKS                       R5 R0 K19 ["destroyed"]
       88 JUMPIF                           R5 ; [+32]
       89 JUMPIFNOTEQKNIL                  R4 ; [+2]
       91 JUMP                             ; [+29]
       92 LOADK                            R9 K20 ["Model"]
       93 NAMECALL                         R7 R3 K7 ["IsA"]
       95 CALL                             R7 2 1
       96 JUMPIFNOT                        R7 ; [+5]
       97 NAMECALL                         R7 R3 K21 ["GetBoundingBox"]
       99 CALL                             R7 1 2
      100 MOVE                             R6 R8
      101 JUMP                             ; [+9]
      102 LOADK                            R9 K22 ["BasePart"]
      103 NAMECALL                         R7 R3 K7 ["IsA"]
      105 CALL                             R7 2 1
      106 JUMPIFNOT                        R7 ; [+3]
      107 GETTABLEKS                       R6 R3 K23 ["Size"]
      109 JUMP                             ; [+1]
      110 LOADK                            R6 K24 [{0, 0, 0}]
      111 GETTABLEKS                       R7 R6 K25 ["Magnitude"]
      113 LOADK                            R8 K26 [0.001]
      114 JUMPIFNOTLT                      R7 R8 ; [+3]
      116 LOADK                            R5 K27 [{4, 4, 4}]
      117 JUMP                             ; [+1]
      118 MOVE                             R5 R6
      119 SETTABLEKS                       R5 R4 K23 ["Size"]
      121 GETTABLEKS                       R3 R0 K17 ["pulseTween"]
      123 JUMPIFEQKNIL                     R3 ; [+9]
      125 GETTABLEKS                       R3 R0 K17 ["pulseTween"]
      127 NAMECALL                         R3 R3 K28 ["Cancel"]
      129 CALL                             R3 1 0
      130 LOADNIL                          R3
      131 SETTABLEKS                       R3 R0 K17 ["pulseTween"]
      133 JUMPIFNOT                        R2 ; [+6]
      134 GETUPVAL                         R3 3
      135 MOVE                             R4 R1
      136 CALL                             R3 1 1
      137 SETTABLEKS                       R3 R0 K17 ["pulseTween"]
      139 RETURN                           R0 0
      140 GETUPVAL                         R3 0
      141 GETTABLEKS                       R3 R3 K1 ["colorForStatus"]
      143 GETTABLEKS                       R4 R0 K2 ["status"]
      145 CALL                             R3 1 1
      146 SETTABLEKS                       R3 R1 K12 ["Color3"]
      148 GETUPVAL                         R3 0
      149 GETTABLEKS                       R3 R3 K3 ["fillTransparencyForStatus"]
      151 GETTABLEKS                       R4 R0 K2 ["status"]
      153 CALL                             R3 1 1
      154 SETTABLEKS                       R3 R1 K16 ["Transparency"]
      156 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["destroyed"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 LOADB                            R1 1
        5 SETTABLEKS                       R1 R0 K0 ["destroyed"]
        7 GETTABLEKS                       R1 R0 K1 ["autoDestroyThread"]
        9 JUMPIFEQKNIL                     R1 ; [+9]
       11 GETIMPORT                        R1 K4 [task.cancel]
       13 GETTABLEKS                       R2 R0 K1 ["autoDestroyThread"]
       15 CALL                             R1 1 0
       16 LOADNIL                          R1
       17 SETTABLEKS                       R1 R0 K1 ["autoDestroyThread"]
       19 GETTABLEKS                       R1 R0 K5 ["pulseTween"]
       21 JUMPIFEQKNIL                     R1 ; [+9]
       23 GETTABLEKS                       R1 R0 K5 ["pulseTween"]
       25 NAMECALL                         R1 R1 K6 ["Cancel"]
       27 CALL                             R1 1 0
       28 LOADNIL                          R1
       29 SETTABLEKS                       R1 R0 K5 ["pulseTween"]
       31 GETTABLEKS                       R1 R0 K7 ["connections"]
       33 LOADNIL                          R2
       34 LOADNIL                          R3
       35 FORGPREP                         R1
       36 NAMECALL                         R6 R5 K8 ["Disconnect"]
       38 CALL                             R6 1 0
       39 FORGLOOP                         R1 2 ; [-4]
       41 GETIMPORT                        R1 K11 [table.clear]
       43 GETTABLEKS                       R2 R0 K7 ["connections"]
       45 CALL                             R1 1 0
       46 GETTABLEKS                       R1 R0 K12 ["billboard"]
       48 GETTABLEKS                       R1 R1 K13 ["destroy"]
       50 CALL                             R1 0 0
       51 GETTABLEKS                       R1 R0 K14 ["container"]
       53 NAMECALL                         R1 R1 K15 ["Destroy"]
       55 CALL                             R1 1 0
       56 GETIMPORT                        R1 K17 [table.find]
       58 GETUPVAL                         R2 0
       59 MOVE                             R3 R0
       60 CALL                             R1 2 1
       61 JUMPIFEQKNIL                     R1 ; [+6]
       63 GETIMPORT                        R2 K19 [table.remove]
       65 GETUPVAL                         R3 0
       66 MOVE                             R4 R1
       67 CALL                             R2 2 0
       68 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["autoDestroyThread"]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R4 R0 K0 ["destroyed"]
        2 JUMPIFNOT                        R4 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R4 R0 K1 ["autoDestroyThread"]
        6 JUMPIFEQKNIL                     R4 ; [+9]
        8 GETIMPORT                        R4 K4 [task.cancel]
       10 GETTABLEKS                       R5 R0 K1 ["autoDestroyThread"]
       12 CALL                             R4 1 0
       13 LOADNIL                          R4
       14 SETTABLEKS                       R4 R0 K1 ["autoDestroyThread"]
       16 SETTABLEKS                       R1 R0 K5 ["status"]
       18 GETUPVAL                         R4 0
       19 MOVE                             R5 R0
       20 CALL                             R4 1 0
       21 JUMPIFEQKS                       R1 K6 ["failed"] ; [+2]
       23 LOADB                            R4 0 +1
       24 LOADB                            R4 1
       25 MOVE                             R5 R3
       26 JUMPIF                           R5 ; [+2]
       27 NEWTABLE                         R5 0 0
       29 GETTABLEKS                       R6 R5 K7 ["details"]
       31 JUMPIFEQKNIL                     R6 ; [+12]
       33 GETUPVAL                         R6 1
       34 CALL                             R6 0 1
       35 JUMPIF                           R6 ; [+8]
       36 GETIMPORT                        R6 K10 [table.clone]
       38 MOVE                             R7 R5
       39 CALL                             R6 1 1
       40 MOVE                             R5 R6
       41 LOADNIL                          R6
       42 SETTABLEKS                       R6 R5 K7 ["details"]
       44 LOADB                            R6 1
       45 GETTABLEKS                       R7 R5 K11 ["onRevert"]
       47 JUMPIFNOTEQKNIL                  R7 ; [+14]
       49 LOADB                            R6 0
       50 GETTABLEKS                       R7 R5 K12 ["actions"]
       52 JUMPIFEQKNIL                     R7 ; [+9]
       54 GETTABLEKS                       R8 R5 K12 ["actions"]
       56 LENGTH                           R7 R8
       57 LOADN                            R8 0
       58 JUMPIFLT                         R8 R7 ; [+2]
       60 LOADB                            R6 0 +1
       61 LOADB                            R6 1
       62 MOVE                             R7 R4
       63 JUMPIF                           R7 ; [+6]
       64 MOVE                             R7 R6
       65 JUMPIF                           R7 ; [+4]
       66 JUMPIFNOTEQKNIL                  R2 ; [+2]
       68 LOADB                            R7 0 +1
       69 LOADB                            R7 1
       70 SETTABLEKS                       R7 R0 K13 ["hasLabel"]
       72 GETTABLEKS                       R7 R0 K14 ["billboard"]
       74 GETTABLEKS                       R7 R7 K15 ["setEnabled"]
       76 GETTABLEKS                       R8 R0 K13 ["hasLabel"]
       78 JUMPIFNOT                        R8 ; [+2]
       79 GETTABLEKS                       R8 R0 K16 ["labelVisible"]
       81 CALL                             R7 1 0
       82 GETUPVAL                         R7 2
       83 JUMPIFNOT                        R7 ; [+28]
       84 GETTABLEKS                       R7 R0 K17 ["labelStyle"]
       86 JUMPIFNOTEQKS                    R7 K18 ["callout"] ; [+25]
       88 GETTABLEKS                       R7 R0 K14 ["billboard"]
       90 GETTABLEKS                       R7 R7 K19 ["setActive"]
       92 LOADB                            R8 1
       93 GETTABLEKS                       R9 R5 K20 ["onActivated"]
       95 JUMPIFNOTEQKNIL                  R9 ; [+14]
       97 LOADB                            R8 0
       98 GETTABLEKS                       R9 R5 K12 ["actions"]
      100 JUMPIFEQKNIL                     R9 ; [+9]
      102 GETTABLEKS                       R10 R5 K12 ["actions"]
      104 LENGTH                           R9 R10
      105 LOADN                            R10 0
      106 JUMPIFLT                         R10 R9 ; [+2]
      108 LOADB                            R8 0 +1
      109 LOADB                            R8 1
      110 CALL                             R7 1 0
      111 JUMP                             ; [+22]
      112 MOVE                             R7 R4
      113 JUMPIF                           R7 ; [+8]
      114 MOVE                             R7 R6
      115 JUMPIF                           R7 ; [+6]
      116 GETTABLEKS                       R8 R5 K20 ["onActivated"]
      118 JUMPIFNOTEQKNIL                  R8 ; [+2]
      120 LOADB                            R7 0 +1
      121 LOADB                            R7 1
      122 GETTABLEKS                       R9 R5 K7 ["details"]
      124 JUMPIFNOTEQKNIL                  R9 ; [+2]
      126 LOADB                            R8 0 +1
      127 LOADB                            R8 1
      128 GETTABLEKS                       R9 R0 K14 ["billboard"]
      130 GETTABLEKS                       R9 R9 K19 ["setActive"]
      132 OR                               R10 R7 R8
      133 CALL                             R9 1 0
      134 GETTABLEKS                       R7 R0 K14 ["billboard"]
      136 GETTABLEKS                       R7 R7 K21 ["render"]
      138 MOVE                             R8 R1
      139 ORK                              R9 R2 K22 [""]
      140 MOVE                             R10 R5
      141 CALL                             R7 3 0
      142 JUMPIFNOTEQKS                    R1 K23 ["succeeded"] ; [+17]
      144 GETTABLEKS                       R7 R0 K24 ["autoDestroyOnSuccess"]
      146 JUMPIFNOT                        R7 ; [+13]
      147 JUMPIFNOT                        R6 ; [+2]
      148 LOADN                            R7 10
      149 JUMP                             ; [+1]
      150 LOADK                            R7 K25 [1.5]
      151 GETIMPORT                        R8 K27 [task.delay]
      153 MOVE                             R9 R7
      154 NEWCLOSURE                       R10 P0
      155 CAPTURE                          VAL R0
      156 CAPTURE                          UPVAL U3
      157 CALL                             R8 2 1
      158 SETTABLEKS                       R8 R0 K1 ["autoDestroyThread"]
      160 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R2 R0 K0 ["destroyed"]
        2 JUMPIFNOT                        R2 ; [+1]
        3 RETURN                           R0 0
        4 SETTABLEKS                       R1 R0 K1 ["labelVisible"]
        6 GETTABLEKS                       R2 R0 K2 ["billboard"]
        8 GETTABLEKS                       R2 R2 K3 ["setEnabled"]
       10 GETTABLEKS                       R4 R0 K4 ["hasLabel"]
       12 AND                              R3 R4 R1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_16:
        0 JUMPIFEQKNIL                     R0 ; [+8]
        2 GETTABLEKS                       R1 R0 K0 ["labelStyle"]
        4 JUMPIFEQKNIL                     R1 ; [+4]
        6 GETTABLEKS                       R1 R0 K0 ["labelStyle"]
        8 RETURN                           R1 1
        9 LOADK                            R1 K1 ["tag"]
       10 RETURN                           R1 1

PROTO_17:
        0 LOADK                            R4 K0 [{0, 1, 0}]
        1 ADDK                             R5 R2 K1 [1]
        2 MUL                              R3 R4 R5
        3 JUMPIFNOTEQKS                    R0 K2 ["callout"] ; [+3]
        5 SUB                              R4 R1 R3
        6 RETURN                           R4 1
        7 ADD                              R4 R1 R3
        8 RETURN                           R4 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R6 0
        1 JUMPIFNOT                        R6 ; [+11]
        2 JUMPIFEQKNIL                     R3 ; [+8]
        4 GETTABLEKS                       R6 R3 K0 ["labelStyle"]
        6 JUMPIFEQKNIL                     R6 ; [+4]
        8 GETTABLEKS                       R5 R3 K0 ["labelStyle"]
       10 JUMP                             ; [+3]
       11 LOADK                            R5 K1 ["tag"]
       12 JUMP                             ; [+1]
       13 LOADNIL                          R5
       14 LOADNIL                          R6
       15 GETUPVAL                         R7 1
       16 MOVE                             R8 R0
       17 MOVE                             R9 R1
       18 NEWCLOSURE                       R10 P0
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          REF R6
       21 GETUPVAL                         R12 0
       22 JUMPIFNOT                        R12 ; [+2]
       23 MOVE                             R11 R5
       24 JUMP                             ; [+1]
       25 LOADNIL                          R11
       26 CALL                             R7 4 1
       27 DUPTABLE                         R8 K18 [{["status"] = "pending", ["destroyed"] = False, ["autoDestroyOnSuccess"], [4], ["hasLabel"] = False, ["labelVisible"] = True, ["container"], ["billboard"], ["connections"], ["autoDestroyThread"] = , ["pulseTween"] = , ["fill"], ["boundsInstance"]}]
       28 LOADB                            R9 1
       29 JUMPIFEQKNIL                     R3 ; [+8]
       31 LOADB                            R9 1
       32 GETTABLEKS                       R10 R3 K6 ["autoDestroyOnSuccess"]
       34 JUMPIFEQKNIL                     R10 ; [+3]
       36 GETTABLEKS                       R9 R3 K6 ["autoDestroyOnSuccess"]
       38 SETTABLEKS                       R9 R8 K6 ["autoDestroyOnSuccess"]
       40 GETUPVAL                         R10 0
       41 JUMPIFNOT                        R10 ; [+2]
       42 MOVE                             R9 R5
       43 JUMP                             ; [+1]
       44 LOADNIL                          R9
       45 SETTABLEKS                       R9 R8 K0 ["labelStyle"]
       47 SETTABLEKS                       R0 R8 K10 ["container"]
       49 SETTABLEKS                       R7 R8 K11 ["billboard"]
       51 NEWTABLE                         R9 0 0
       53 SETTABLEKS                       R9 R8 K12 ["connections"]
       55 SETTABLEKS                       R2 R8 K16 ["fill"]
       57 GETUPVAL                         R10 3
       58 CALL                             R10 0 1
       59 JUMPIFNOT                        R10 ; [+2]
       60 MOVE                             R9 R4
       61 JUMP                             ; [+1]
       62 LOADNIL                          R9
       63 SETTABLEKS                       R9 R8 K17 ["boundsInstance"]
       65 MOVE                             R6 R8
       66 GETUPVAL                         R9 4
       67 FASTCALL2                        TABLE_INSERT R9 R6 ; [+4]
       69 MOVE                             R10 R6
       70 GETIMPORT                        R8 K21 [table.insert]
       72 CALL                             R8 2 0
       73 GETUPVAL                         R8 5
       74 MOVE                             R9 R6
       75 CALL                             R8 1 0
       76 CLOSEUPVALS                      R6
       77 RETURN                           R6 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["IsDescendantOf"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+1]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 1
        9 GETUPVAL                         R1 2
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_21:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["Folder"]
        3 CALL                             R2 1 1
        4 LOADK                            R3 K4 ["LoadingSkeleton3DBox"]
        5 SETTABLEKS                       R3 R2 K5 ["Name"]
        7 LOADB                            R3 0
        8 SETTABLEKS                       R3 R2 K6 ["Archivable"]
       10 GETUPVAL                         R3 0
       11 SETTABLEKS                       R3 R2 K7 ["Parent"]
       13 LOADNIL                          R3
       14 GETUPVAL                         R4 1
       15 CALL                             R4 0 1
       16 JUMPIFNOT                        R4 ; [+57]
       17 GETIMPORT                        R4 K2 [Instance.new]
       19 LOADK                            R5 K8 ["BoxHandleAdornment"]
       20 CALL                             R4 1 1
       21 LOADK                            R5 K9 ["Fill"]
       22 SETTABLEKS                       R5 R4 K5 ["Name"]
       24 SETTABLEKS                       R0 R4 K10 ["Adornee"]
       26 GETIMPORT                        R5 K14 [Enum.AdornShading.Default]
       28 SETTABLEKS                       R5 R4 K15 ["Shading"]
       30 LOADK                            R9 K16 ["Model"]
       31 NAMECALL                         R7 R0 K17 ["IsA"]
       33 CALL                             R7 2 1
       34 JUMPIFNOT                        R7 ; [+5]
       35 NAMECALL                         R7 R0 K18 ["GetBoundingBox"]
       37 CALL                             R7 1 2
       38 MOVE                             R6 R8
       39 JUMP                             ; [+9]
       40 LOADK                            R9 K19 ["BasePart"]
       41 NAMECALL                         R7 R0 K17 ["IsA"]
       43 CALL                             R7 2 1
       44 JUMPIFNOT                        R7 ; [+3]
       45 GETTABLEKS                       R6 R0 K20 ["Size"]
       47 JUMP                             ; [+1]
       48 LOADK                            R6 K21 [{0, 0, 0}]
       49 GETTABLEKS                       R7 R6 K22 ["Magnitude"]
       51 LOADK                            R8 K23 [0.001]
       52 JUMPIFNOTLT                      R7 R8 ; [+3]
       54 LOADK                            R5 K24 [{4, 4, 4}]
       55 JUMP                             ; [+1]
       56 MOVE                             R5 R6
       57 SETTABLEKS                       R5 R4 K20 ["Size"]
       59 SETTABLEKS                       R2 R4 K7 ["Parent"]
       61 GETUPVAL                         R5 2
       62 MOVE                             R6 R2
       63 MOVE                             R7 R0
       64 MOVE                             R8 R4
       65 MOVE                             R9 R1
       66 MOVE                             R10 R0
       67 CALL                             R5 5 1
       68 MOVE                             R3 R5
       69 GETUPVAL                         R5 3
       70 MOVE                             R6 R3
       71 MOVE                             R7 R0
       72 CALL                             R5 2 0
       73 JUMP                             ; [+39]
       74 GETIMPORT                        R4 K2 [Instance.new]
       76 LOADK                            R5 K25 ["SelectionBox"]
       77 CALL                             R4 1 1
       78 LOADK                            R5 K26 ["Outline"]
       79 SETTABLEKS                       R5 R4 K5 ["Name"]
       81 SETTABLEKS                       R0 R4 K10 ["Adornee"]
       83 LOADK                            R5 K27 [0.03]
       84 SETTABLEKS                       R5 R4 K28 ["LineThickness"]
       86 SETTABLEKS                       R2 R4 K7 ["Parent"]
       88 GETIMPORT                        R5 K2 [Instance.new]
       90 LOADK                            R6 K29 ["Highlight"]
       91 CALL                             R5 1 1
       92 LOADK                            R6 K9 ["Fill"]
       93 SETTABLEKS                       R6 R5 K5 ["Name"]
       95 SETTABLEKS                       R0 R5 K10 ["Adornee"]
       97 GETIMPORT                        R6 K32 [Enum.HighlightDepthMode.Occluded]
       99 SETTABLEKS                       R6 R5 K33 ["DepthMode"]
      101 LOADN                            R6 1
      102 SETTABLEKS                       R6 R5 K34 ["OutlineTransparency"]
      104 SETTABLEKS                       R2 R5 K7 ["Parent"]
      106 GETUPVAL                         R6 2
      107 MOVE                             R7 R2
      108 MOVE                             R8 R0
      109 LOADNIL                          R9
      110 MOVE                             R10 R1
      111 CALL                             R6 4 1
      112 MOVE                             R3 R6
      113 GETTABLEKS                       R4 R3 K35 ["billboard"]
      115 GETTABLEKS                       R4 R4 K36 ["billboardGui"]
      117 GETUPVAL                         R6 4
      118 JUMPIFNOT                        R6 ; [+6]
      119 GETTABLEKS                       R6 R3 K37 ["labelStyle"]
      121 JUMPIFNOTEQKS                    R6 K38 ["callout"] ; [+3]
      123 LOADK                            R5 K39 [{-0, -1, -0}]
      124 JUMP                             ; [+1]
      125 LOADK                            R5 K40 [{0, 1, 0}]
      126 SETTABLEKS                       R5 R4 K41 ["ExtentsOffsetWorldSpace"]
      128 GETTABLEKS                       R5 R3 K42 ["connections"]
      130 GETTABLEKS                       R6 R0 K43 ["AncestryChanged"]
      132 NEWCLOSURE                       R8 P0
      133 CAPTURE                          VAL R0
      134 CAPTURE                          UPVAL U5
      135 CAPTURE                          REF R3
      136 NAMECALL                         R6 R6 K44 ["Connect"]
      138 CALL                             R6 2 -1
      139 FASTCALL                         TABLE_INSERT ; [+2]
      140 GETIMPORT                        R4 K47 [table.insert]
      142 CALL                             R4 -1 0
      143 CLOSEUPVALS                      R3
      144 RETURN                           R3 1

PROTO_22:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Terrain"]
        3 JUMPIFNOTEQKNIL                  R3 ; [+2]
        5 LOADB                            R5 0 +1
        6 LOADB                            R5 1
        7 FASTCALL2K                       ASSERT R5 K1 ; [+4]
        9 LOADK                            R6 K1 ["Workspace has no Terrain to anchor adornments to"]
       10 GETIMPORT                        R4 K3 [assert]
       12 CALL                             R4 2 0
       13 GETIMPORT                        R4 K6 [Instance.new]
       15 LOADK                            R5 K7 ["Folder"]
       16 CALL                             R4 1 1
       17 LOADK                            R5 K8 ["LoadingSkeleton3DBox"]
       18 SETTABLEKS                       R5 R4 K9 ["Name"]
       20 LOADB                            R5 0
       21 SETTABLEKS                       R5 R4 K10 ["Archivable"]
       23 GETUPVAL                         R5 1
       24 SETTABLEKS                       R5 R4 K11 ["Parent"]
       26 GETUPVAL                         R5 2
       27 CALL                             R5 0 1
       28 JUMPIFNOT                        R5 ; [+73]
       29 GETUPVAL                         R5 3
       30 CALL                             R5 0 1
       31 JUMPIF                           R5 ; [+10]
       32 JUMPIFNOTEQKNIL                  R1 ; [+2]
       34 LOADB                            R6 0 +1
       35 LOADB                            R6 1
       36 FASTCALL2K                       ASSERT R6 K12 ; [+4]
       38 LOADK                            R7 K12 ["attachToRegion requires a size when LoadingSkeleton3DStatusDetails is off"]
       39 GETIMPORT                        R5 K3 [assert]
       41 CALL                             R5 2 0
       42 ORK                              R5 R1 K13 [{4, 4, 4}]
       43 GETIMPORT                        R6 K6 [Instance.new]
       45 LOADK                            R7 K14 ["BoxHandleAdornment"]
       46 CALL                             R6 1 1
       47 LOADK                            R7 K15 ["Fill"]
       48 SETTABLEKS                       R7 R6 K9 ["Name"]
       50 SETTABLEKS                       R3 R6 K16 ["Adornee"]
       52 GETIMPORT                        R7 K20 [Enum.AdornShading.Default]
       54 SETTABLEKS                       R7 R6 K21 ["Shading"]
       56 SETTABLEKS                       R0 R6 K22 ["CFrame"]
       58 SETTABLEKS                       R5 R6 K23 ["Size"]
       60 SETTABLEKS                       R4 R6 K11 ["Parent"]
       62 GETUPVAL                         R7 4
       63 MOVE                             R8 R4
       64 MOVE                             R9 R3
       65 MOVE                             R10 R6
       66 MOVE                             R11 R2
       67 CALL                             R7 4 1
       68 GETTABLEKS                       R8 R7 K24 ["billboard"]
       70 GETTABLEKS                       R8 R8 K25 ["billboardGui"]
       72 GETUPVAL                         R10 5
       73 JUMPIFNOT                        R10 ; [+16]
       74 GETTABLEKS                       R10 R7 K26 ["labelStyle"]
       76 GETTABLEKS                       R11 R0 K27 ["Position"]
       78 GETTABLEKS                       R13 R5 K29 ["Y"]
       80 DIVK                             R12 R13 K28 [2]
       81 LOADK                            R14 K30 [{0, 1, 0}]
       82 ADDK                             R15 R12 K31 [1]
       83 MUL                              R13 R14 R15
       84 JUMPIFNOTEQKS                    R10 K32 ["callout"] ; [+3]
       86 SUB                              R9 R11 R13
       87 JUMP                             ; [+11]
       88 ADD                              R9 R11 R13
       89 JUMP                             ; [+9]
       90 GETTABLEKS                       R10 R0 K27 ["Position"]
       92 LOADK                            R12 K30 [{0, 1, 0}]
       93 GETTABLEKS                       R15 R5 K29 ["Y"]
       95 DIVK                             R14 R15 K28 [2]
       96 ADDK                             R13 R14 K31 [1]
       97 MUL                              R11 R12 R13
       98 ADD                              R9 R10 R11
       99 SETTABLEKS                       R9 R8 K33 ["StudsOffsetWorldSpace"]
      101 RETURN                           R7 1
      102 JUMPIFNOTEQKNIL                  R1 ; [+2]
      104 LOADB                            R6 0 +1
      105 LOADB                            R6 1
      106 FASTCALL2K                       ASSERT R6 K34 ; [+4]
      108 LOADK                            R7 K34 ["attachToRegion requires a size when LoadingSkeleton3DAnimatedFill is off"]
      109 GETIMPORT                        R5 K3 [assert]
      111 CALL                             R5 2 0
      112 GETIMPORT                        R5 K6 [Instance.new]
      114 LOADK                            R6 K14 ["BoxHandleAdornment"]
      115 CALL                             R5 1 1
      116 LOADK                            R6 K15 ["Fill"]
      117 SETTABLEKS                       R6 R5 K9 ["Name"]
      119 SETTABLEKS                       R3 R5 K16 ["Adornee"]
      121 SETTABLEKS                       R0 R5 K22 ["CFrame"]
      123 SETTABLEKS                       R1 R5 K23 ["Size"]
      125 SETTABLEKS                       R4 R5 K11 ["Parent"]
      127 DIVK                             R6 R1 K28 [2]
      128 GETUPVAL                         R7 6
      129 LOADNIL                          R8
      130 LOADNIL                          R9
      131 FORGPREP                         R7
      132 NEWTABLE                         R12 0 2
      134 LOADN                            R15 -1
      135 LOADN                            R16 1
      136 SETLIST                          R12 R15 2 [1]
      138 LOADNIL                          R13
      139 LOADNIL                          R14
      140 FORGPREP                         R12
      141 NEWTABLE                         R17 0 2
      143 LOADN                            R20 -1
      144 LOADN                            R21 1
      145 SETLIST                          R17 R20 2 [1]
      147 LOADNIL                          R18
      148 LOADNIL                          R19
      149 FORGPREP                         R17
      150 GETTABLEKS                       R25 R11 K35 ["first"]
      152 MUL                              R24 R25 R6
      153 MUL                              R23 R24 R16
      154 GETTABLEKS                       R26 R11 K36 ["second"]
      156 MUL                              R25 R26 R6
      157 MUL                              R24 R25 R21
      158 ADD                              R22 R23 R24
      159 GETIMPORT                        R23 K6 [Instance.new]
      161 LOADK                            R24 K14 ["BoxHandleAdornment"]
      162 CALL                             R23 1 1
      163 LOADK                            R24 K37 ["Edge"]
      164 SETTABLEKS                       R24 R23 K9 ["Name"]
      166 SETTABLEKS                       R3 R23 K16 ["Adornee"]
      168 GETIMPORT                        R25 K38 [CFrame.new]
      170 MOVE                             R26 R22
      171 CALL                             R25 1 1
      172 MUL                              R24 R0 R25
      173 SETTABLEKS                       R24 R23 K22 ["CFrame"]
      175 GETTABLEKS                       R26 R11 K39 ["along"]
      177 MUL                              R25 R26 R1
      178 GETTABLEKS                       R28 R11 K35 ["first"]
      180 GETTABLEKS                       R29 R11 K36 ["second"]
      182 ADD                              R27 R28 R29
      183 MULK                             R26 R27 K40 [0.1]
      184 ADD                              R24 R25 R26
      185 SETTABLEKS                       R24 R23 K23 ["Size"]
      187 SETTABLEKS                       R4 R23 K11 ["Parent"]
      189 FORGLOOP                         R17 2 ; [-40]
      191 FORGLOOP                         R12 2 ; [-51]
      193 FORGLOOP                         R7 2 ; [-62]
      195 GETUPVAL                         R7 4
      196 MOVE                             R8 R4
      197 MOVE                             R9 R3
      198 LOADNIL                          R10
      199 MOVE                             R11 R2
      200 CALL                             R7 4 1
      201 GETTABLEKS                       R8 R7 K24 ["billboard"]
      203 GETTABLEKS                       R8 R8 K25 ["billboardGui"]
      205 GETUPVAL                         R10 5
      206 JUMPIFNOT                        R10 ; [+15]
      207 GETTABLEKS                       R10 R7 K26 ["labelStyle"]
      209 GETTABLEKS                       R11 R0 K27 ["Position"]
      211 GETTABLEKS                       R12 R6 K29 ["Y"]
      213 LOADK                            R14 K30 [{0, 1, 0}]
      214 ADDK                             R15 R12 K31 [1]
      215 MUL                              R13 R14 R15
      216 JUMPIFNOTEQKS                    R10 K32 ["callout"] ; [+3]
      218 SUB                              R9 R11 R13
      219 JUMP                             ; [+10]
      220 ADD                              R9 R11 R13
      221 JUMP                             ; [+8]
      222 GETTABLEKS                       R10 R0 K27 ["Position"]
      224 LOADK                            R12 K30 [{0, 1, 0}]
      225 GETTABLEKS                       R14 R6 K29 ["Y"]
      227 ADDK                             R13 R14 K31 [1]
      228 MUL                              R11 R12 R13
      229 ADD                              R9 R10 R11
      230 SETTABLEKS                       R9 R8 K33 ["StudsOffsetWorldSpace"]
      232 RETURN                           R7 1

PROTO_23:
        0 GETUPVAL                         R3 0
        1 LENGTH                           R2 R3
        2 LOADN                            R0 1
        3 LOADN                            R1 -1
        4 FORNPREP                         R0
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R5 0
        7 GETTABLE                         R4 R5 R2
        8 CALL                             R3 1 0
        9 FORNLOOP                         R0
       10 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["CoreGui"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["GuiService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["TweenService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["Workspace"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K8 [script]
       27 LOADK                            R6 K9 ["LoadingSkeleton3D"]
       28 NAMECALL                         R4 R4 K10 ["FindFirstAncestor"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K12 [require]
       33 GETTABLEKS                       R6 R4 K13 ["Theme"]
       35 CALL                             R5 1 1
       36 GETIMPORT                        R6 K12 [require]
       38 GETTABLEKS                       R7 R4 K14 ["Types"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K12 [require]
       43 GETTABLEKS                       R8 R4 K15 ["Billboard"]
       45 CALL                             R7 1 1
       46 GETIMPORT                        R8 K12 [require]
       48 GETTABLEKS                       R9 R4 K16 ["Flags"]
       50 GETTABLEKS                       R9 R9 K17 ["getFFlagLoadingSkeleton3DAnimatedFill"]
       52 CALL                             R8 1 1
       53 GETIMPORT                        R9 K12 [require]
       55 GETTABLEKS                       R10 R4 K16 ["Flags"]
       57 GETTABLEKS                       R10 R10 K18 ["getFFlagLoadingSkeleton3DStatusCallout"]
       59 CALL                             R9 1 1
       60 GETIMPORT                        R10 K12 [require]
       62 GETTABLEKS                       R11 R4 K16 ["Flags"]
       64 GETTABLEKS                       R11 R11 K19 ["getFFlagLoadingSkeleton3DStatusDetails"]
       66 CALL                             R10 1 1
       67 MOVE                             R11 R9
       68 CALL                             R11 0 1
       69 NEWTABLE                         R12 0 3
       71 DUPTABLE                         R13 K26 [{["along"] = {1, 0, 0}, ["first"] = {0, 1, 0}, ["second"] = {0, 0, 1}}]
       72 DUPTABLE                         R14 K27 [{["along"] = {0, 1, 0}, ["first"] = {1, 0, 0}, ["second"] = {0, 0, 1}}]
       73 DUPTABLE                         R15 K28 [{["along"] = {0, 0, 1}, ["first"] = {1, 0, 0}, ["second"] = {0, 1, 0}}]
       74 SETLIST                          R12 R13 3 [1]
       76 DUPTABLE                         R13 K32 [{["pending"] = True, ["running"] = True}]
       77 NEWTABLE                         R14 0 0
       79 DUPCLOSURE                       R15 K33 [PROTO_0]
       80 CAPTURE                          VAL R0
       81 DUPCLOSURE                       R16 K34 [PROTO_1]
       82 DUPCLOSURE                       R17 K35 [PROTO_2]
       83 DUPCLOSURE                       R18 K36 [PROTO_3]
       84 DUPCLOSURE                       R19 K37 [PROTO_9]
       85 DUPCLOSURE                       R20 K38 [PROTO_10]
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R1
       88 CAPTURE                          VAL R2
       89 DUPCLOSURE                       R21 K39 [PROTO_11]
       90 CAPTURE                          VAL R5
       91 CAPTURE                          VAL R13
       92 CAPTURE                          VAL R10
       93 CAPTURE                          VAL R20
       94 DUPCLOSURE                       R22 K40 [PROTO_12]
       95 CAPTURE                          VAL R14
       96 DUPCLOSURE                       R23 K41 [PROTO_14]
       97 CAPTURE                          VAL R21
       98 CAPTURE                          VAL R10
       99 CAPTURE                          VAL R11
      100 CAPTURE                          VAL R22
      101 DUPCLOSURE                       R24 K42 [PROTO_15]
      102 DUPCLOSURE                       R25 K43 [PROTO_16]
      103 DUPCLOSURE                       R26 K44 [PROTO_17]
      104 DUPCLOSURE                       R27 K45 [PROTO_19]
      105 CAPTURE                          VAL R11
      106 CAPTURE                          VAL R7
      107 CAPTURE                          VAL R22
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R14
      110 CAPTURE                          VAL R21
      111 DUPCLOSURE                       R28 K46 [PROTO_21]
      112 CAPTURE                          VAL R0
      113 CAPTURE                          VAL R8
      114 CAPTURE                          VAL R27
      115 CAPTURE                          VAL R19
      116 CAPTURE                          VAL R11
      117 CAPTURE                          VAL R22
      118 DUPCLOSURE                       R29 K47 [PROTO_22]
      119 CAPTURE                          VAL R3
      120 CAPTURE                          VAL R0
      121 CAPTURE                          VAL R8
      122 CAPTURE                          VAL R10
      123 CAPTURE                          VAL R27
      124 CAPTURE                          VAL R11
      125 CAPTURE                          VAL R12
      126 DUPCLOSURE                       R30 K48 [PROTO_23]
      127 CAPTURE                          VAL R14
      128 CAPTURE                          VAL R22
      129 DUPTABLE                         R31 K59 [{["attachToInstance"], ["attachToRegion"], ["setStatus"], ["setLabelVisible"], ["destroy"], ["destroyAll"], ["successDestroyDelay"] = 1.5, ["autoAcceptDelay"] = 10}]
      130 SETTABLEKS                       R28 R31 K49 ["attachToInstance"]
      132 SETTABLEKS                       R29 R31 K50 ["attachToRegion"]
      134 SETTABLEKS                       R23 R31 K51 ["setStatus"]
      136 SETTABLEKS                       R24 R31 K52 ["setLabelVisible"]
      138 SETTABLEKS                       R22 R31 K53 ["destroy"]
      140 SETTABLEKS                       R30 R31 K54 ["destroyAll"]
      142 RETURN                           R31 1
