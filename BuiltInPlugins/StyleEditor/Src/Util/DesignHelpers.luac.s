PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["."]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADK                            R1 K1 ["Tags"]
        6 RETURN                           R1 1
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 LOADK                            R3 K2 ["@"]
       10 CALL                             R1 2 1
       11 JUMPIFNOT                        R1 ; [+4]
       12 GETUPVAL                         R1 1
       13 JUMPIFNOT                        R1 ; [+2]
       14 LOADK                            R1 K3 ["Queries"]
       15 RETURN                           R1 1
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K4 ["isElement"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 1
       21 JUMPIFNOT                        R1 ; [+2]
       22 LOADK                            R1 K5 ["UI Elements"]
       23 RETURN                           R1 1
       24 LOADK                            R1 K6 ["Other"]
       25 RETURN                           R1 1

PROTO_1:
        0 LENGTH                           R2 R1
        1 LENGTH                           R3 R0
        2 JUMPIFNOTLT                      R3 R2 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 MOVE                             R2 R1
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLE                         R7 R0 R5
       11 JUMPIFEQ                         R6 R7 ; [+3]
       13 LOADB                            R7 0
       14 RETURN                           R7 1
       15 FORGLOOP                         R2 2 ; [-6]
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_2:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 JUMPIFEQ                         R0 R2 ; [+9]
        4 LOADK                            R4 K0 ["StyleCategory"]
        5 NAMECALL                         R2 R0 K1 ["GetAttribute"]
        7 CALL                             R2 2 1
        8 JUMPIFEQKS                       R2 K2 ["Tokens"] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+16]
        2 LOADK                            R4 K0 ["StyleCategory"]
        3 LOADK                            R5 K1 ["Tokens"]
        4 NAMECALL                         R2 R0 K2 ["SetAttribute"]
        6 CALL                             R2 3 0
        7 GETUPVAL                         R2 1
        8 NAMECALL                         R3 R0 K3 ["GetDerives"]
       10 CALL                             R3 1 1
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          VAL R0
       13 CALL                             R2 2 1
       14 MOVE                             R5 R2
       15 NAMECALL                         R3 R0 K4 ["SetDerives"]
       17 CALL                             R3 2 0
       18 GETUPVAL                         R2 2
       19 GETTABLEKS                       R2 R2 K5 ["getUserDesignSheets"]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 1
       23 GETUPVAL                         R3 3
       24 JUMPIFNOT                        R3 ; [+10]
       25 LENGTH                           R3 R2
       26 JUMPIFNOTEQKN                    R3 K6 [0] ; [+8]
       28 GETUPVAL                         R3 2
       29 GETTABLEKS                       R3 R3 K7 ["setAsToken"]
       31 MOVE                             R4 R0
       32 LOADNIL                          R5
       33 MOVE                             R6 R1
       34 CALL                             R3 3 0
       35 MOVE                             R3 R2
       36 LOADNIL                          R4
       37 LOADNIL                          R5
       38 FORGPREP                         R3
       39 GETUPVAL                         R8 2
       40 GETTABLEKS                       R8 R8 K7 ["setAsToken"]
       42 MOVE                             R9 R0
       43 MOVE                             R10 R7
       44 MOVE                             R11 R1
       45 CALL                             R8 3 0
       46 FORGLOOP                         R3 2 ; [-8]
       48 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R3 0
        1 NAMECALL                         R4 R2 K0 ["GetDescendants"]
        3 CALL                             R4 1 3
        4 FORGPREP                         R4
        5 GETUPVAL                         R9 0
        6 GETTABLEKS                       R9 R9 K1 ["isTheme"]
        8 MOVE                             R10 R8
        9 CALL                             R9 1 1
       10 LOADK                            R12 K2 ["StyleSheet"]
       11 NAMECALL                         R10 R8 K3 ["IsA"]
       13 CALL                             R10 2 1
       14 JUMPIFNOT                        R10 ; [+19]
       15 JUMPIFNOT                        R9 ; [+18]
       16 LOADB                            R3 1
       17 GETUPVAL                         R10 1
       18 JUMPIF                           R10 ; [+2]
       19 GETUPVAL                         R10 2
       20 JUMPIFNOT                        R10 ; [+7]
       21 GETUPVAL                         R10 3
       22 NAMECALL                         R11 R8 K4 ["GetDerives"]
       24 CALL                             R11 1 1
       25 MOVE                             R12 R0
       26 CALL                             R10 2 1
       27 JUMPIF                           R10 ; [+6]
       28 GETUPVAL                         R10 0
       29 GETTABLEKS                       R10 R10 K5 ["insertDerive"]
       31 MOVE                             R11 R8
       32 MOVE                             R12 R0
       33 CALL                             R10 2 0
       34 FORGLOOP                         R4 2 ; [-30]
       36 JUMPIFNOT                        R1 ; [+16]
       37 JUMPIF                           R3 ; [+15]
       38 GETUPVAL                         R4 1
       39 JUMPIFNOT                        R4 ; [+7]
       40 GETUPVAL                         R4 3
       41 NAMECALL                         R5 R1 K4 ["GetDerives"]
       43 CALL                             R5 1 1
       44 MOVE                             R6 R0
       45 CALL                             R4 2 1
       46 JUMPIF                           R4 ; [+6]
       47 GETUPVAL                         R4 0
       48 GETTABLEKS                       R4 R4 K5 ["insertDerive"]
       50 MOVE                             R5 R1
       51 MOVE                             R6 R0
       52 CALL                             R4 2 0
       53 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 JUMPIFEQ                         R0 R2 ; [+9]
        4 LOADK                            R4 K0 ["StyleCategory"]
        5 NAMECALL                         R2 R0 K1 ["GetAttribute"]
        7 CALL                             R2 2 1
        8 JUMPIFEQKS                       R2 K2 ["Tokens"] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+16]
        2 LOADK                            R4 K0 ["StyleCategory"]
        3 LOADK                            R5 K1 ["Themes"]
        4 NAMECALL                         R2 R0 K2 ["SetAttribute"]
        6 CALL                             R2 3 0
        7 GETUPVAL                         R2 1
        8 NAMECALL                         R3 R0 K3 ["GetDerives"]
       10 CALL                             R3 1 1
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          VAL R0
       13 CALL                             R2 2 1
       14 MOVE                             R5 R2
       15 NAMECALL                         R3 R0 K4 ["SetDerives"]
       17 CALL                             R3 2 0
       18 GETUPVAL                         R2 2
       19 JUMPIFNOT                        R2 ; [+6]
       20 GETUPVAL                         R2 3
       21 GETTABLEKS                       R2 R2 K5 ["deriveAllTokens"]
       23 MOVE                             R3 R0
       24 MOVE                             R4 R1
       25 CALL                             R2 2 0
       26 GETUPVAL                         R2 3
       27 GETTABLEKS                       R2 R2 K6 ["getUserDesignSheets"]
       29 MOVE                             R3 R1
       30 CALL                             R2 1 3
       31 FORGPREP                         R2
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K7 ["setAsTheme"]
       35 MOVE                             R8 R0
       36 MOVE                             R9 R6
       37 MOVE                             R10 R1
       38 CALL                             R7 3 0
       39 FORGLOOP                         R2 2 ; [-8]
       41 RETURN                           R0 0

PROTO_7:
        0 NAMECALL                         R2 R1 K0 ["GetDescendants"]
        2 CALL                             R2 1 3
        3 FORGPREP                         R2
        4 LOADK                            R9 K1 ["StyleSheet"]
        5 NAMECALL                         R7 R6 K2 ["IsA"]
        7 CALL                             R7 2 1
        8 JUMPIFNOT                        R7 ; [+19]
        9 LOADK                            R9 K3 ["StyleCategory"]
       10 NAMECALL                         R7 R6 K4 ["GetAttribute"]
       12 CALL                             R7 2 1
       13 JUMPIFNOTEQKS                    R7 K5 ["Tokens"] ; [+14]
       15 GETUPVAL                         R7 0
       16 NAMECALL                         R8 R0 K6 ["GetDerives"]
       18 CALL                             R8 1 1
       19 MOVE                             R9 R6
       20 CALL                             R7 2 1
       21 JUMPIF                           R7 ; [+6]
       22 GETUPVAL                         R7 1
       23 GETTABLEKS                       R7 R7 K7 ["insertDerive"]
       25 MOVE                             R8 R0
       26 MOVE                             R9 R6
       27 CALL                             R7 2 0
       28 FORGLOOP                         R2 2 ; [-25]
       30 RETURN                           R0 0

PROTO_8:
        0 NAMECALL                         R3 R1 K0 ["GetDerives"]
        2 CALL                             R3 1 1
        3 NEWTABLE                         R4 0 0
        5 NAMECALL                         R5 R2 K1 ["GetDescendants"]
        7 CALL                             R5 1 3
        8 FORGPREP                         R5
        9 LOADK                            R12 K2 ["StyleCategory"]
       10 NAMECALL                         R10 R9 K3 ["GetAttribute"]
       12 CALL                             R10 2 1
       13 LOADK                            R13 K4 ["StyleSheet"]
       14 NAMECALL                         R11 R9 K5 ["IsA"]
       16 CALL                             R11 2 1
       17 JUMPIFNOT                        R11 ; [+46]
       18 JUMPIFNOTEQKS                    R10 K6 ["Tokens"] ; [+30]
       20 GETUPVAL                         R11 0
       21 JUMPIF                           R11 ; [+42]
       22 GETUPVAL                         R11 1
       23 MOVE                             R12 R3
       24 MOVE                             R13 R9
       25 CALL                             R11 2 1
       26 JUMPIFNOT                        R11 ; [+6]
       27 GETUPVAL                         R11 2
       28 GETTABLEKS                       R11 R11 K7 ["removeDerive"]
       30 MOVE                             R12 R1
       31 MOVE                             R13 R9
       32 CALL                             R11 2 0
       33 GETUPVAL                         R11 3
       34 JUMPIFNOT                        R11 ; [+7]
       35 GETUPVAL                         R11 1
       36 NAMECALL                         R12 R0 K0 ["GetDerives"]
       38 CALL                             R12 1 1
       39 MOVE                             R13 R9
       40 CALL                             R11 2 1
       41 JUMPIF                           R11 ; [+22]
       42 GETUPVAL                         R11 2
       43 GETTABLEKS                       R11 R11 K8 ["insertDerive"]
       45 MOVE                             R12 R0
       46 MOVE                             R13 R9
       47 CALL                             R11 2 0
       48 JUMP                             ; [+15]
       49 JUMPIFNOTEQKS                    R10 K9 ["Themes"] ; [+14]
       51 GETTABLEKS                       R11 R9 K10 ["Parent"]
       53 LOADK                            R13 K11 ["Folder"]
       54 NAMECALL                         R11 R11 K5 ["IsA"]
       56 CALL                             R11 2 1
       57 JUMPIF                           R11 ; [+6]
       58 FASTCALL2                        TABLE_INSERT R4 R9 ; [+4]
       60 MOVE                             R12 R4
       61 MOVE                             R13 R9
       62 GETUPVAL                         R11 4
       63 CALL                             R11 2 0
       64 FORGLOOP                         R5 2 ; [-56]
       66 GETTABLEKS                       R6 R0 K10 ["Parent"]
       68 JUMPIFNOT                        R6 ; [+10]
       69 GETTABLEKS                       R6 R0 K10 ["Parent"]
       71 LOADK                            R8 K11 ["Folder"]
       72 NAMECALL                         R6 R6 K5 ["IsA"]
       74 CALL                             R6 2 1
       75 JUMPIFNOT                        R6 ; [+3]
       76 GETTABLEKS                       R5 R0 K10 ["Parent"]
       78 JUMP                             ; [+1]
       79 LOADNIL                          R5
       80 JUMPIFNOT                        R5 ; [+4]
       81 NAMECALL                         R6 R5 K12 ["GetChildren"]
       83 CALL                             R6 1 1
       84 JUMP                             ; [+1]
       85 MOVE                             R6 R4
       86 LOADB                            R7 0
       87 MOVE                             R8 R6
       88 LOADNIL                          R9
       89 LOADNIL                          R10
       90 FORGPREP                         R8
       91 LOADK                            R15 K2 ["StyleCategory"]
       92 NAMECALL                         R13 R12 K3 ["GetAttribute"]
       94 CALL                             R13 2 1
       95 LOADK                            R16 K4 ["StyleSheet"]
       96 NAMECALL                         R14 R12 K5 ["IsA"]
       98 CALL                             R14 2 1
       99 JUMPIFNOT                        R14 ; [+9]
      100 JUMPIFEQKS                       R13 K6 ["Tokens"] ; [+8]
      102 GETUPVAL                         R14 1
      103 MOVE                             R15 R3
      104 MOVE                             R16 R12
      105 CALL                             R14 2 1
      106 JUMPIFNOT                        R14 ; [+2]
      107 LOADB                            R7 1
      108 JUMP                             ; [+2]
      109 FORGLOOP                         R8 2 ; [-19]
      111 JUMPIF                           R7 ; [+6]
      112 GETUPVAL                         R8 2
      113 GETTABLEKS                       R8 R8 K8 ["insertDerive"]
      115 MOVE                             R9 R1
      116 MOVE                             R10 R0
      117 CALL                             R8 2 0
      118 RETURN                           R0 0

PROTO_9:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R1 R0 K0 ["Parent"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADB                            R1 0
        5 RETURN                           R1 1
        6 JUMPIFNOTEQKNIL                  R0 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 FASTCALL2K                       ASSERT R2 K1 ; [+4]
       12 LOADK                            R3 K1 ["expecting valid stylesheet"]
       13 GETIMPORT                        R1 K3 [assert]
       15 CALL                             R1 2 0
       16 LOADK                            R3 K4 ["StyleCategory"]
       17 NAMECALL                         R1 R0 K5 ["GetAttribute"]
       19 CALL                             R1 2 1
       20 JUMPIFNOTEQKS                    R1 K6 ["Themes"] ; [+3]
       22 LOADB                            R1 1
       23 RETURN                           R1 1
       24 GETTABLEKS                       R1 R0 K0 ["Parent"]
       26 LOADK                            R4 K7 ["Folder"]
       27 NAMECALL                         R2 R1 K8 ["IsA"]
       29 CALL                             R2 2 1
       30 JUMPIFNOT                        R2 ; [+8]
       31 LOADK                            R4 K4 ["StyleCategory"]
       32 NAMECALL                         R2 R1 K5 ["GetAttribute"]
       34 CALL                             R2 2 1
       35 JUMPIFNOTEQKS                    R2 K6 ["Themes"] ; [+3]
       37 LOADB                            R2 1
       38 RETURN                           R2 1
       39 LOADB                            R2 0
       40 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R0 1
        1 LOADK                            R1 K0 ["Stylesheet"]
        2 CALL                             R0 1 1
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 0
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["getStyleSheetParent"]
        8 GETUPVAL                         R2 3
        9 CALL                             R1 1 1
       10 SETTABLEKS                       R1 R0 K2 ["Parent"]
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K3 ["getStudioDefaultStyleSheet"]
       15 CALL                             R0 0 1
       16 JUMPIFNOT                        R0 ; [+12]
       17 GETUPVAL                         R1 3
       18 LOADK                            R3 K4 ["ReplicatedStorage"]
       19 NAMECALL                         R1 R1 K5 ["IsA"]
       21 CALL                             R1 2 1
       22 JUMPIFNOT                        R1 ; [+6]
       23 GETUPVAL                         R1 2
       24 GETTABLEKS                       R1 R1 K6 ["insertDerive"]
       26 GETUPVAL                         R2 0
       27 MOVE                             R3 R0
       28 CALL                             R1 2 0
       29 GETIMPORT                        R1 K10 [Enum.FinishRecordingOperation.Commit]
       31 RETURN                           R1 1

PROTO_11:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 DUPTABLE                         R3 K5 [{[1] = "StyleEditor.Add Design", ["DisplayName"] = "Style Editor - Add Design", ["DoChange"]}]
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          REF R1
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R4 R3 K4 ["DoChange"]
       10 CALL                             R2 1 0
       11 CLOSEUPVALS                      R1
       12 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetStyleSheetDerivesChain"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R1 2
        6 NAMECALL                         R1 R1 K1 ["GetDerives"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R3 3
       10 MOVE                             R4 R0
       11 GETUPVAL                         R5 2
       12 CALL                             R3 2 1
       13 NOT                              R2 R3
       14 JUMPIFNOT                        R2 ; [+5]
       15 GETUPVAL                         R3 3
       16 MOVE                             R4 R1
       17 GETUPVAL                         R5 1
       18 CALL                             R3 2 1
       19 NOT                              R2 R3
       20 RETURN                           R2 1

PROTO_13:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U1
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R2 K1 [pcall]
        8 CALL                             R2 1 2
        9 JUMPIFNOT                        R2 ; [+1]
       10 JUMPIF                           R3 ; [+2]
       11 LOADB                            R4 0
       12 RETURN                           R4 1
       13 LOADB                            R4 1
       14 RETURN                           R4 1

PROTO_14:
        0 JUMPIFNOT                        R0 ; [+1]
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 0
        4 JUMPIFNOT                        R2 ; [+15]
        5 NAMECALL                         R2 R0 K0 ["GetDerives"]
        7 CALL                             R2 1 1
        8 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
       10 MOVE                             R4 R2
       11 MOVE                             R5 R1
       12 GETIMPORT                        R3 K3 [table.insert]
       14 CALL                             R3 2 0
       15 MOVE                             R5 R2
       16 NAMECALL                         R3 R0 K4 ["SetDerives"]
       18 CALL                             R3 2 0
       19 RETURN                           R0 0
       20 GETIMPORT                        R2 K7 [Instance.new]
       22 LOADK                            R3 K8 ["StyleDerive"]
       23 CALL                             R2 1 1
       24 LOADK                            R4 K9 ["Derive from "]
       25 GETTABLEKS                       R5 R1 K10 ["Name"]
       27 CONCAT                           R3 R4 R5
       28 SETTABLEKS                       R3 R2 K10 ["Name"]
       30 SETTABLEKS                       R0 R2 K11 ["Parent"]
       32 SETTABLEKS                       R1 R2 K12 ["StyleSheet"]
       34 RETURN                           R0 0

PROTO_15:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 NAMECALL                         R2 R0 K0 ["GetDerives"]
        4 CALL                             R2 1 1
        5 GETIMPORT                        R3 K3 [table.remove]
        7 MOVE                             R4 R2
        8 MOVE                             R5 R1
        9 CALL                             R3 2 0
       10 MOVE                             R5 R2
       11 NAMECALL                         R3 R0 K4 ["SetDerives"]
       13 CALL                             R3 2 0
       14 RETURN                           R0 0

PROTO_16:
        0 JUMPIFNOT                        R0 ; [+1]
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 NAMECALL                         R2 R0 K0 ["GetChildren"]
        5 CALL                             R2 1 3
        6 FORGPREP                         R2
        7 LOADK                            R9 K1 ["StyleDerive"]
        8 NAMECALL                         R7 R6 K2 ["IsA"]
       10 CALL                             R7 2 1
       11 JUMPIFNOT                        R7 ; [+7]
       12 GETTABLEKS                       R7 R6 K3 ["StyleSheet"]
       14 JUMPIFNOTEQ                      R7 R1 ; [+4]
       16 NAMECALL                         R7 R6 K4 ["Remove"]
       18 CALL                             R7 1 0
       19 FORGLOOP                         R2 2 ; [-13]
       21 RETURN                           R0 0

PROTO_17:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 NAMECALL                         R3 R0 K0 ["GetDerives"]
        4 CALL                             R3 1 1
        5 LOADN                            R4 0
        6 JUMPIFLE                         R1 R4 ; [+4]
        8 LENGTH                           R4 R3
        9 JUMPIFNOTLT                      R4 R1 ; [+2]
       11 RETURN                           R0 0
       12 ADD                              R5 R1 R2
       13 LOADN                            R6 1
       14 LENGTH                           R7 R3
       15 FASTCALL                         MATH_CLAMP ; [+2]
       16 GETIMPORT                        R4 K3 [math.clamp]
       18 CALL                             R4 3 1
       19 JUMPIFNOTEQ                      R4 R1 ; [+2]
       21 RETURN                           R0 0
       22 GETTABLE                         R5 R3 R4
       23 GETTABLE                         R6 R3 R1
       24 SETTABLE                         R5 R3 R1
       25 SETTABLE                         R6 R3 R4
       26 MOVE                             R7 R3
       27 NAMECALL                         R5 R0 K4 ["SetDerives"]
       29 CALL                             R5 2 0
       30 RETURN                           R0 0

PROTO_18:
        0 JUMPIFNOT                        R0 ; [+1]
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 JUMPIFNOT                        R2 ; [+45]
        4 NAMECALL                         R3 R0 K0 ["GetChildren"]
        6 CALL                             R3 1 3
        7 FORGPREP                         R3
        8 LOADK                            R10 K1 ["StyleDerive"]
        9 NAMECALL                         R8 R7 K2 ["IsA"]
       11 CALL                             R8 2 1
       12 JUMPIFNOT                        R8 ; [+34]
       13 GETTABLEKS                       R8 R7 K3 ["StyleSheet"]
       15 JUMPIFNOTEQ                      R8 R2 ; [+31]
       17 SETTABLEKS                       R1 R7 K3 ["StyleSheet"]
       19 GETTABLEKS                       R8 R7 K4 ["Name"]
       21 GETTABLEKS                       R10 R2 K4 ["Name"]
       23 NAMECALL                         R8 R8 K5 ["find"]
       25 CALL                             R8 2 2
       26 JUMPIFNOT                        R8 ; [+19]
       27 JUMPIFNOT                        R9 ; [+18]
       28 GETTABLEKS                       R11 R7 K4 ["Name"]
       30 LOADN                            R13 1
       31 SUBK                             R14 R8 K6 [1]
       32 NAMECALL                         R11 R11 K7 ["sub"]
       34 CALL                             R11 3 1
       35 GETTABLEKS                       R12 R1 K4 ["Name"]
       37 GETTABLEKS                       R13 R7 K4 ["Name"]
       39 ADDK                             R15 R9 K6 [1]
       40 NAMECALL                         R13 R13 K7 ["sub"]
       42 CALL                             R13 2 1
       43 CONCAT                           R10 R11 R13
       44 SETTABLEKS                       R10 R7 K4 ["Name"]
       46 RETURN                           R0 0
       47 FORGLOOP                         R3 2 ; [-40]
       49 GETUPVAL                         R3 0
       50 GETTABLEKS                       R3 R3 K8 ["insertDerive"]
       52 MOVE                             R4 R0
       53 MOVE                             R5 R1
       54 CALL                             R3 2 0
       55 RETURN                           R0 0

PROTO_19:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["getStudioDefaultStyleSheet"]
        5 CALL                             R2 0 1
        6 NAMECALL                         R3 R0 K1 ["GetDescendants"]
        8 CALL                             R3 1 3
        9 FORGPREP                         R3
       10 LOADK                            R10 K2 ["StyleSheet"]
       11 NAMECALL                         R8 R7 K3 ["IsA"]
       13 CALL                             R8 2 1
       14 JUMPIFNOT                        R8 ; [+25]
       15 JUMPIFEQ                         R7 R2 ; [+24]
       17 GETUPVAL                         R8 1
       18 JUMPIFNOT                        R8 ; [+6]
       19 GETUPVAL                         R8 0
       20 GETTABLEKS                       R8 R8 K4 ["isTheme"]
       22 MOVE                             R9 R7
       23 CALL                             R8 1 1
       24 JUMPIF                           R8 ; [+15]
       25 LOADK                            R10 K5 ["StyleCategory"]
       26 NAMECALL                         R8 R7 K6 ["GetAttribute"]
       28 CALL                             R8 2 1
       29 JUMPIFEQKS                       R8 K7 ["Design"] ; [+3]
       31 JUMPIFNOTEQKNIL                  R8 ; [+8]
       33 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       35 MOVE                             R10 R1
       36 MOVE                             R11 R7
       37 GETIMPORT                        R9 K10 [table.insert]
       39 CALL                             R9 2 0
       40 FORGLOOP                         R3 2 ; [-31]
       42 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getUserDesignSheets"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 LENGTH                           R2 R1
        6 LOADN                            R3 0
        7 JUMPIFNOTLT                      R3 R2 ; [+3]
        9 GETTABLEN                        R2 R1 1
       10 RETURN                           R2 1
       11 LOADNIL                          R2
       12 RETURN                           R2 1

PROTO_21:
        0 LOADK                            R3 K0 ["Design"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+6]
        5 LOADK                            R4 K2 ["Folder"]
        6 NAMECALL                         R2 R1 K3 ["IsA"]
        8 CALL                             R2 2 1
        9 JUMPIF                           R2 ; [+1]
       10 LOADNIL                          R1
       11 JUMPIF                           R1 ; [+9]
       12 GETIMPORT                        R2 K6 [Instance.new]
       14 LOADK                            R3 K2 ["Folder"]
       15 MOVE                             R4 R0
       16 CALL                             R2 2 1
       17 MOVE                             R1 R2
       18 LOADK                            R2 K0 ["Design"]
       19 SETTABLEKS                       R2 R1 K7 ["Name"]
       21 RETURN                           R1 1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAUserDesignSheet"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R2 R1 K1 ["Parent"]
        8 RETURN                           R2 1
        9 MOVE                             R2 R0
       10 RETURN                           R2 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getStudioDefaultStyleSheet"]
        3 CALL                             R2 0 1
        4 JUMPIFNOT                        R2 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["getOrCreateDesignSystemFolder"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 1
       12 MOVE                             R4 R0
       13 CALL                             R3 1 1
       14 SETTABLEKS                       R2 R3 K2 ["Parent"]
       16 GETUPVAL                         R4 2
       17 SETTABLEKS                       R3 R4 K3 ["StudioDefaultStyleSheet"]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K4 ["getUserDesignSheets"]
       22 MOVE                             R5 R1
       23 CALL                             R4 1 3
       24 FORGPREP                         R4
       25 GETUPVAL                         R9 0
       26 GETTABLEKS                       R9 R9 K5 ["insertDerive"]
       28 MOVE                             R10 R8
       29 MOVE                             R11 R3
       30 CALL                             R9 2 0
       31 FORGLOOP                         R4 2 ; [-7]
       33 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["StudioDefaultStyleSheet"]
        3 JUMPIFNOT                        R0 ; [+11]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["StudioDefaultStyleSheet"]
        7 GETTABLEKS                       R0 R0 K1 ["Parent"]
        9 JUMPIFEQKNIL                     R0 ; [+5]
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K0 ["StudioDefaultStyleSheet"]
       14 RETURN                           R0 1
       15 LOADNIL                          R0
       16 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StylingService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["StarterGui"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K7 [script]
       21 GETTABLEKS                       R3 R3 K8 ["Parent"]
       23 GETTABLEKS                       R3 R3 K8 ["Parent"]
       25 GETTABLEKS                       R3 R3 K8 ["Parent"]
       27 GETIMPORT                        R4 K10 [require]
       29 GETTABLEKS                       R5 R3 K11 ["Packages"]
       31 GETTABLEKS                       R5 R5 K12 ["Framework"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K10 [require]
       36 GETTABLEKS                       R6 R3 K13 ["Src"]
       38 GETTABLEKS                       R6 R6 K14 ["Util"]
       40 GETTABLEKS                       R6 R6 K15 ["SelectorHelpers"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K10 [require]
       45 GETTABLEKS                       R7 R3 K13 ["Src"]
       47 GETTABLEKS                       R7 R7 K14 ["Util"]
       49 GETTABLEKS                       R7 R7 K16 ["recordChange"]
       51 CALL                             R6 1 1
       52 MOVE                             R7 R0
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K10 [require]
       56 GETTABLEKS                       R8 R3 K13 ["Src"]
       58 GETTABLEKS                       R8 R8 K14 ["Util"]
       60 GETTABLEKS                       R8 R8 K17 ["createStudioDefaultStyleSheet"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K10 [require]
       65 GETTABLEKS                       R9 R3 K13 ["Src"]
       67 GETTABLEKS                       R9 R9 K18 ["Flags"]
       69 GETTABLEKS                       R9 R9 K19 ["getFFlagStyleQuery"]
       71 CALL                             R8 1 1
       72 CALL                             R8 0 1
       73 GETIMPORT                        R9 K10 [require]
       75 GETTABLEKS                       R10 R3 K13 ["Src"]
       77 GETTABLEKS                       R10 R10 K18 ["Flags"]
       79 GETTABLEKS                       R10 R10 K20 ["getFFlagStyleEditorFixDerivesOrdering"]
       81 CALL                             R9 1 1
       82 CALL                             R9 0 1
       83 GETIMPORT                        R10 K10 [require]
       85 GETTABLEKS                       R11 R3 K13 ["Src"]
       87 GETTABLEKS                       R11 R11 K18 ["Flags"]
       89 GETTABLEKS                       R11 R11 K21 ["getFFlagStyleEditorPreserveDerivesOnNewTheme"]
       91 CALL                             R10 1 1
       92 CALL                             R10 0 1
       93 GETIMPORT                        R11 K10 [require]
       95 GETTABLEKS                       R12 R3 K11 ["Packages"]
       97 GETTABLEKS                       R12 R12 K22 ["Dash"]
       99 CALL                             R11 1 1
      100 GETTABLEKS                       R12 R11 K23 ["includes"]
      102 GETTABLEKS                       R13 R11 K24 ["startsWith"]
      104 GETTABLEKS                       R14 R11 K25 ["filter"]
      106 GETIMPORT                        R15 K28 [table.insert]
      108 GETTABLEKS                       R16 R4 K29 ["Styling"]
      110 GETTABLEKS                       R16 R16 K30 ["createStyleSheet"]
      112 NEWTABLE                         R17 32 0
      114 DUPTABLE                         R18 K35 [{"DESIGN", "UI_ELEMENTS", "THEMES", "SELECTOR"}]
      115 NEWTABLE                         R19 0 1
      117 LOADN                            R20 1
      118 SETLIST                          R19 R20 1 [1]
      120 SETTABLEKS                       R19 R18 K31 ["DESIGN"]
      122 NEWTABLE                         R19 0 2
      124 LOADN                            R20 1
      125 LOADN                            R21 1
      126 SETLIST                          R19 R20 2 [1]
      128 SETTABLEKS                       R19 R18 K32 ["UI_ELEMENTS"]
      130 NEWTABLE                         R19 0 1
      132 LOADN                            R20 3
      133 SETLIST                          R19 R20 1 [1]
      135 SETTABLEKS                       R19 R18 K33 ["THEMES"]
      137 NEWTABLE                         R19 0 1
      139 LOADN                            R20 1
      140 SETLIST                          R19 R20 1 [1]
      142 SETTABLEKS                       R19 R18 K34 ["SELECTOR"]
      144 SETTABLEKS                       R18 R17 K36 ["PATHS"]
      146 NEWTABLE                         R18 0 4
      148 LOADK                            R19 K37 ["Other"]
      149 LOADK                            R20 K38 ["Tags"]
      150 LOADK                            R21 K39 ["Queries"]
      151 LOADK                            R22 K40 ["UI Elements"]
      152 SETLIST                          R18 R19 4 [1]
      154 SETTABLEKS                       R18 R17 K41 ["CATEGORIES"]
      156 DUPCLOSURE                       R18 K42 [PROTO_0]
      157 CAPTURE                          VAL R13
      158 CAPTURE                          VAL R8
      159 CAPTURE                          VAL R5
      160 SETTABLEKS                       R18 R17 K43 ["getSelectorCategory"]
      162 DUPCLOSURE                       R18 K44 [PROTO_1]
      163 SETTABLEKS                       R18 R17 K45 ["isUnderPath"]
      165 DUPCLOSURE                       R18 K46 [PROTO_3]
      166 CAPTURE                          VAL R9
      167 CAPTURE                          VAL R14
      168 CAPTURE                          VAL R17
      169 CAPTURE                          VAL R10
      170 SETTABLEKS                       R18 R17 K47 ["setAsTokenForAll"]
      172 DUPCLOSURE                       R18 K48 [PROTO_4]
      173 CAPTURE                          VAL R17
      174 CAPTURE                          VAL R9
      175 CAPTURE                          VAL R10
      176 CAPTURE                          VAL R12
      177 SETTABLEKS                       R18 R17 K49 ["setAsToken"]
      179 DUPCLOSURE                       R18 K50 [PROTO_6]
      180 CAPTURE                          VAL R9
      181 CAPTURE                          VAL R14
      182 CAPTURE                          VAL R10
      183 CAPTURE                          VAL R17
      184 SETTABLEKS                       R18 R17 K51 ["setAsThemeForAll"]
      186 DUPCLOSURE                       R18 K52 [PROTO_7]
      187 CAPTURE                          VAL R12
      188 CAPTURE                          VAL R17
      189 SETTABLEKS                       R18 R17 K53 ["deriveAllTokens"]
      191 DUPCLOSURE                       R18 K54 [PROTO_8]
      192 CAPTURE                          VAL R10
      193 CAPTURE                          VAL R12
      194 CAPTURE                          VAL R17
      195 CAPTURE                          VAL R9
      196 CAPTURE                          VAL R15
      197 SETTABLEKS                       R18 R17 K55 ["setAsTheme"]
      199 DUPCLOSURE                       R18 K56 [PROTO_9]
      200 SETTABLEKS                       R18 R17 K57 ["isTheme"]
      202 DUPCLOSURE                       R18 K58 [PROTO_11]
      203 CAPTURE                          VAL R6
      204 CAPTURE                          VAL R16
      205 CAPTURE                          VAL R17
      206 SETTABLEKS                       R18 R17 K59 ["createDesign"]
      208 DUPCLOSURE                       R18 K60 [PROTO_13]
      209 CAPTURE                          VAL R1
      210 CAPTURE                          VAL R12
      211 SETTABLEKS                       R18 R17 K61 ["isValidDerive"]
      213 DUPCLOSURE                       R18 K62 [PROTO_14]
      214 CAPTURE                          VAL R9
      215 SETTABLEKS                       R18 R17 K63 ["insertDerive"]
      217 DUPCLOSURE                       R18 K64 [PROTO_15]
      218 SETTABLEKS                       R18 R17 K65 ["removeDeriveIndex"]
      220 DUPCLOSURE                       R18 K66 [PROTO_16]
      221 SETTABLEKS                       R18 R17 K67 ["removeDerive"]
      223 DUPCLOSURE                       R18 K68 [PROTO_17]
      224 SETTABLEKS                       R18 R17 K69 ["moveDerive"]
      226 DUPCLOSURE                       R18 K70 [PROTO_18]
      227 CAPTURE                          VAL R17
      228 SETTABLEKS                       R18 R17 K71 ["replaceDerive"]
      230 DUPCLOSURE                       R18 K72 [PROTO_19]
      231 CAPTURE                          VAL R17
      232 CAPTURE                          VAL R10
      233 SETTABLEKS                       R18 R17 K73 ["getUserDesignSheets"]
      235 DUPCLOSURE                       R18 K74 [PROTO_20]
      236 CAPTURE                          VAL R17
      237 SETTABLEKS                       R18 R17 K75 ["getAUserDesignSheet"]
      239 DUPCLOSURE                       R18 K76 [PROTO_21]
      240 SETTABLEKS                       R18 R17 K77 ["getOrCreateDesignSystemFolder"]
      242 DUPCLOSURE                       R18 K78 [PROTO_22]
      243 CAPTURE                          VAL R17
      244 SETTABLEKS                       R18 R17 K79 ["getStyleSheetParent"]
      246 DUPCLOSURE                       R18 K80 [PROTO_23]
      247 CAPTURE                          VAL R17
      248 CAPTURE                          VAL R7
      249 CAPTURE                          VAL R2
      250 SETTABLEKS                       R18 R17 K81 ["createAndInsertStudioDefaultStyleSheet"]
      252 DUPCLOSURE                       R18 K82 [PROTO_24]
      253 CAPTURE                          VAL R2
      254 SETTABLEKS                       R18 R17 K83 ["getStudioDefaultStyleSheet"]
      256 RETURN                           R17 1
