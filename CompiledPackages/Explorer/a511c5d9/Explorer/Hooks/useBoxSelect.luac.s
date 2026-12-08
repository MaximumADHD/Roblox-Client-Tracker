PROTO_0:
        0 LENGTH                           R1 R0
        1 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 LOADNIL                          R1
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLEKS                       R7 R6 K1 ["get"]
       12 CALL                             R7 0 1
       13 GETTABLEKS                       R8 R7 K2 ["datum"]
       15 GETTABLEKS                       R8 R8 K3 ["id"]
       17 GETUPVAL                         R9 0
       18 GETTABLEKS                       R9 R9 K4 ["nilId"]
       20 JUMPIFEQ                         R8 R9 ; [+10]
       22 JUMPIFEQKNIL                     R1 ; [+7]
       24 GETTABLEKS                       R8 R1 K5 ["yPixels"]
       26 GETTABLEKS                       R9 R7 K5 ["yPixels"]
       28 JUMPIFNOTLT                      R9 R8 ; [+2]
       30 MOVE                             R1 R7
       31 FORGLOOP                         R2 2 ; [-22]
       33 RETURN                           R1 1

PROTO_1:
        0 LENGTH                           R1 R0
        1 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 LOADNIL                          R1
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLEKS                       R7 R6 K1 ["get"]
       12 CALL                             R7 0 1
       13 GETTABLEKS                       R8 R7 K2 ["datum"]
       15 GETTABLEKS                       R8 R8 K3 ["id"]
       17 GETUPVAL                         R9 0
       18 GETTABLEKS                       R9 R9 K4 ["nilId"]
       20 JUMPIFEQ                         R8 R9 ; [+10]
       22 JUMPIFEQKNIL                     R1 ; [+7]
       24 GETTABLEKS                       R8 R1 K5 ["yPixels"]
       26 GETTABLEKS                       R9 R7 K5 ["yPixels"]
       28 JUMPIFNOTLT                      R8 R9 ; [+2]
       30 MOVE                             R1 R7
       31 FORGLOOP                         R2 2 ; [-22]
       33 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R4 R1 K0 ["Y"]
        2 GETTABLEKS                       R5 R2 K1 ["AbsolutePosition"]
        4 GETTABLEKS                       R5 R5 K0 ["Y"]
        6 SUB                              R3 R4 R5
        7 GETTABLEKS                       R5 R2 K2 ["CanvasPosition"]
        9 GETTABLEKS                       R5 R5 K0 ["Y"]
       11 ADD                              R4 R3 R5
       12 MOVE                             R5 R0
       13 LOADNIL                          R6
       14 LOADNIL                          R7
       15 FORGPREP                         R5
       16 GETTABLEKS                       R10 R9 K3 ["get"]
       18 CALL                             R10 0 1
       19 GETTABLEKS                       R11 R10 K4 ["yPixels"]
       21 GETUPVAL                         R13 0
       22 GETTABLEKS                       R13 R13 K5 ["explorerRowHeight"]
       24 SUB                              R12 R4 R13
       25 JUMPIFNOTLE                      R12 R11 ; [+10]
       27 GETTABLEKS                       R11 R10 K4 ["yPixels"]
       29 JUMPIFNOTLE                      R11 R4 ; [+6]
       31 GETTABLEKS                       R11 R10 K6 ["datum"]
       33 GETTABLEKS                       R11 R11 K7 ["id"]
       35 RETURN                           R11 1
       36 FORGLOOP                         R5 2 ; [-21]
       38 LOADNIL                          R5
       39 RETURN                           R5 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isMouseDown"]
        3 CALL                             R0 0 1
        4 JUMPIF                           R0 ; [+4]
        5 GETIMPORT                        R0 K3 [task.wait]
        7 CALL                             R0 0 0
        8 JUMPBACK                         ; [-9]
        9 GETUPVAL                         R0 1
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_4:
        0 JUMPIF                           R0 ; [+9]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 JUMPIFEQKNIL                     R1 ; [+5]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 CALL                             R1 0 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["DEPRECATED_inputObjectResponsibleForClick"]
        3 GETTABLEKS                       R0 R0 K1 ["UserInputState"]
        5 GETIMPORT                        R1 K4 [Enum.UserInputState.End]
        7 JUMPIFEQ                         R0 R1 ; [+2]
        9 RETURN                           R0 0
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K5 ["current"]
       13 JUMPIFEQKNIL                     R0 ; [+5]
       15 GETUPVAL                         R0 1
       16 GETTABLEKS                       R0 R0 K5 ["current"]
       18 CALL                             R0 0 0
       19 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 JUMPIFEQ                         R1 R2 ; [+16]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        9 GETUPVAL                         R2 3
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 4
       12 GETTABLEKS                       R1 R1 K0 ["current"]
       14 JUMPIFEQKNIL                     R1 ; [+5]
       16 GETUPVAL                         R1 4
       17 GETTABLEKS                       R1 R1 K0 ["current"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0
       21 GETUPVAL                         R1 5
       22 GETTABLEKS                       R1 R1 K0 ["current"]
       24 GETUPVAL                         R2 6
       25 MOVE                             R3 R1
       26 MOVE                             R4 R0
       27 GETUPVAL                         R5 7
       28 CALL                             R2 3 1
       29 JUMPIFNOTEQKNIL                  R2 ; [+31]
       31 GETTABLEKS                       R3 R0 K2 ["Y"]
       33 GETUPVAL                         R4 7
       34 GETTABLEKS                       R4 R4 K3 ["AbsolutePosition"]
       36 GETTABLEKS                       R4 R4 K2 ["Y"]
       38 JUMPIFNOTLE                      R3 R4 ; [+12]
       40 GETUPVAL                         R3 8
       41 MOVE                             R4 R1
       42 CALL                             R3 1 1
       43 JUMPIFNOTEQKNIL                  R3 ; [+2]
       45 RETURN                           R0 0
       46 GETTABLEKS                       R4 R3 K4 ["datum"]
       48 GETTABLEKS                       R2 R4 K5 ["id"]
       50 JUMP                             ; [+10]
       51 GETUPVAL                         R3 9
       52 MOVE                             R4 R1
       53 CALL                             R3 1 1
       54 JUMPIFNOTEQKNIL                  R3 ; [+2]
       56 RETURN                           R0 0
       57 GETTABLEKS                       R4 R3 K4 ["datum"]
       59 GETTABLEKS                       R2 R4 K5 ["id"]
       61 JUMPIFNOTEQKNIL                  R2 ; [+2]
       63 LOADB                            R4 0 +1
       64 LOADB                            R4 1
       65 FASTCALL2K                       ASSERT R4 K6 ; [+4]
       67 LOADK                            R5 K6 ["Couldn't figure out hoveringNodeId"]
       68 GETIMPORT                        R3 K8 [assert]
       70 CALL                             R3 2 0
       71 GETUPVAL                         R3 1
       72 GETTABLEKS                       R3 R3 K9 ["getExplorerNodeById"]
       74 GETUPVAL                         R4 10
       75 CALL                             R3 1 1
       76 JUMPIFEQKNIL                     R3 ; [+5]
       78 GETTABLEKS                       R4 R3 K10 ["parent"]
       80 JUMPIFNOTEQKNIL                  R4 ; [+22]
       82 GETUPVAL                         R4 1
       83 GETTABLEKS                       R4 R4 K11 ["selectedIdsArrayObservable"]
       85 GETTABLEKS                       R4 R4 K12 ["get"]
       87 CALL                             R4 0 1
       88 LENGTH                           R5 R4
       89 JUMPIFNOTEQKN                    R5 K13 [0] ; [+11]
       91 GETUPVAL                         R5 4
       92 GETTABLEKS                       R5 R5 K0 ["current"]
       94 JUMPIFEQKNIL                     R5 ; [+5]
       96 GETUPVAL                         R5 4
       97 GETTABLEKS                       R5 R5 K0 ["current"]
       99 CALL                             R5 0 0
      100 RETURN                           R0 0
      101 GETTABLEN                        R5 R4 1
      102 SETUPVAL                         R5 10
      103 GETUPVAL                         R4 11
      104 GETTABLEKS                       R4 R4 K14 ["isFromBlankSpace"]
      106 JUMPIFNOT                        R4 ; [+50]
      107 GETUPVAL                         R4 1
      108 GETTABLEKS                       R4 R4 K15 ["getIndexOfInstanceId"]
      110 GETUPVAL                         R5 10
      111 CALL                             R4 1 1
      112 JUMPIFNOTEQKNIL                  R4 ; [+2]
      114 LOADB                            R6 0 +1
      115 LOADB                            R6 1
      116 FASTCALL2K                       ASSERT R6 K16 ; [+4]
      118 LOADK                            R7 K16 ["Index of last node is somehow nil"]
      119 GETIMPORT                        R5 K8 [assert]
      121 CALL                             R5 2 0
      122 GETTABLEKS                       R7 R0 K2 ["Y"]
      124 GETUPVAL                         R8 7
      125 GETTABLEKS                       R8 R8 K3 ["AbsolutePosition"]
      127 GETTABLEKS                       R8 R8 K2 ["Y"]
      129 SUB                              R6 R7 R8
      130 GETUPVAL                         R7 7
      131 GETTABLEKS                       R7 R7 K17 ["CanvasPosition"]
      133 GETTABLEKS                       R7 R7 K2 ["Y"]
      135 ADD                              R5 R6 R7
      136 GETUPVAL                         R7 12
      137 GETTABLEKS                       R7 R7 K18 ["explorerRowHeight"]
      139 MUL                              R6 R7 R4
      140 SUB                              R8 R5 R6
      141 LOADN                            R9 0
      142 JUMPIFLT                         R9 R8 ; [+2]
      144 LOADB                            R7 0 +1
      145 LOADB                            R7 1
      146 JUMPIFNOT                        R7 ; [+10]
      147 GETUPVAL                         R8 1
      148 GETTABLEKS                       R8 R8 K19 ["selectIds"]
      150 GETIMPORT                        R9 K22 [table.freeze]
      152 NEWTABLE                         R10 0 0
      154 CALL                             R9 1 -1
      155 CALL                             R8 -1 0
      156 RETURN                           R0 0
      157 GETUPVAL                         R4 1
      158 GETTABLEKS                       R4 R4 K23 ["selectRange"]
      160 GETUPVAL                         R5 10
      161 MOVE                             R6 R2
      162 CALL                             R4 2 0
      163 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["getMousePosition"]
        4 CALL                             R1 0 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Disconnect"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 3
       13 LOADNIL                          R1
       14 CALL                             R0 1 0
       15 GETIMPORT                        R0 K3 [task.cancel]
       17 GETUPVAL                         R1 4
       18 CALL                             R0 1 0
       19 GETUPVAL                         R0 5
       20 LOADNIL                          R1
       21 SETTABLEKS                       R1 R0 K4 ["current"]
       23 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+9]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 JUMPIFEQKNIL                     R1 ; [+5]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["current"]
       10 CALL                             R1 0 0
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K0 ["current"]
       14 JUMPIFNOTEQKNIL                  R1 ; [+2]
       16 RETURN                           R0 0
       17 GETTABLEKS                       R4 R0 K1 ["startPosition"]
       19 GETTABLEKS                       R4 R4 K2 ["Y"]
       21 GETTABLEKS                       R5 R1 K3 ["AbsolutePosition"]
       23 GETTABLEKS                       R5 R5 K2 ["Y"]
       25 SUB                              R3 R4 R5
       26 LOADN                            R4 0
       27 JUMPIFLT                         R4 R3 ; [+2]
       29 LOADB                            R2 0 +1
       30 LOADB                            R2 1
       31 JUMPIF                           R2 ; [+1]
       32 RETURN                           R0 0
       33 GETUPVAL                         R3 3
       34 DUPTABLE                         R4 K6 [{"scrollingFrameRef", "position"}]
       35 GETUPVAL                         R5 2
       36 SETTABLEKS                       R5 R4 K4 ["scrollingFrameRef"]
       38 GETTABLEKS                       R5 R0 K1 ["startPosition"]
       40 SETTABLEKS                       R5 R4 K5 ["position"]
       42 CALL                             R3 1 1
       43 JUMPIFEQKNIL                     R3 ; [+2]
       45 RETURN                           R0 0
       46 LOADNIL                          R3
       47 GETTABLEKS                       R4 R0 K7 ["isFromBlankSpace"]
       49 JUMPIFNOT                        R4 ; [+14]
       50 GETUPVAL                         R4 4
       51 GETUPVAL                         R5 5
       52 GETTABLEKS                       R5 R5 K0 ["current"]
       54 CALL                             R4 1 1
       55 JUMPIFNOTEQKNIL                  R4 ; [+3]
       57 CLOSEUPVALS                      R3
       58 RETURN                           R0 0
       59 GETTABLEKS                       R5 R4 K8 ["datum"]
       61 GETTABLEKS                       R3 R5 K9 ["id"]
       63 JUMP                             ; [+19]
       64 GETUPVAL                         R4 6
       65 GETUPVAL                         R5 5
       66 GETTABLEKS                       R5 R5 K0 ["current"]
       68 GETTABLEKS                       R6 R0 K1 ["startPosition"]
       70 MOVE                             R7 R1
       71 CALL                             R4 3 1
       72 JUMPIF                           R4 ; [+9]
       73 GETIMPORT                        R4 K11 [next]
       75 GETUPVAL                         R5 7
       76 GETTABLEKS                       R5 R5 K12 ["selectedIdsObservable"]
       78 GETTABLEKS                       R5 R5 K13 ["get"]
       80 CALL                             R5 0 -1
       81 CALL                             R4 -1 1
       82 MOVE                             R3 R4
       83 JUMPIFNOTEQKNIL                  R3 ; [+2]
       85 LOADB                            R5 0 +1
       86 LOADB                            R5 1
       87 FASTCALL2K                       ASSERT R5 K14 ; [+4]
       89 LOADK                            R6 K14 ["Could not figure out start hovering node ID"]
       90 GETIMPORT                        R4 K16 [assert]
       92 CALL                             R4 2 0
       93 GETIMPORT                        R4 K19 [task.spawn]
       95 NEWCLOSURE                       R5 P0
       96 CAPTURE                          UPVAL U8
       97 CAPTURE                          UPVAL U9
       98 CALL                             R4 1 1
       99 GETUPVAL                         R6 0
      100 JUMPIFNOT                        R6 ; [+9]
      101 GETUPVAL                         R5 8
      102 GETTABLEKS                       R5 R5 K20 ["mouseDownChanged"]
      104 NEWCLOSURE                       R7 P1
      105 CAPTURE                          UPVAL U1
      106 NAMECALL                         R5 R5 K21 ["Connect"]
      108 CALL                             R5 2 1
      109 JUMP                             ; [+12]
      110 GETTABLEKS                       R5 R0 K22 ["DEPRECATED_inputObjectResponsibleForClick"]
      112 LOADK                            R7 K23 ["UserInputState"]
      113 NAMECALL                         R5 R5 K24 ["GetPropertyChangedSignal"]
      115 CALL                             R5 2 1
      116 NEWCLOSURE                       R7 P2
      117 CAPTURE                          VAL R0
      118 CAPTURE                          UPVAL U1
      119 NAMECALL                         R5 R5 K21 ["Connect"]
      121 CALL                             R5 2 1
      122 NEWCLOSURE                       R6 P3
      123 CAPTURE                          UPVAL U10
      124 CAPTURE                          UPVAL U7
      125 CAPTURE                          UPVAL U11
      126 CAPTURE                          UPVAL U12
      127 CAPTURE                          UPVAL U1
      128 CAPTURE                          UPVAL U5
      129 CAPTURE                          UPVAL U6
      130 CAPTURE                          VAL R1
      131 CAPTURE                          UPVAL U13
      132 CAPTURE                          UPVAL U4
      133 CAPTURE                          REF R3
      134 CAPTURE                          VAL R0
      135 CAPTURE                          UPVAL U14
      136 GETUPVAL                         R7 8
      137 GETTABLEKS                       R7 R7 K25 ["mouseMoved"]
      139 MOVE                             R9 R6
      140 NAMECALL                         R7 R7 K21 ["Connect"]
      142 CALL                             R7 2 1
      143 GETUPVAL                         R8 15
      144 GETTABLEKS                       R8 R8 K26 ["changedSignal"]
      146 NEWCLOSURE                       R10 P4
      147 CAPTURE                          VAL R6
      148 CAPTURE                          UPVAL U8
      149 NAMECALL                         R8 R8 K21 ["Connect"]
      151 CALL                             R8 2 1
      152 MOVE                             R9 R6
      153 GETUPVAL                         R10 8
      154 GETTABLEKS                       R10 R10 K27 ["getMousePosition"]
      156 CALL                             R10 0 -1
      157 CALL                             R9 -1 0
      158 GETUPVAL                         R9 1
      159 NEWCLOSURE                       R10 P5
      160 CAPTURE                          VAL R5
      161 CAPTURE                          VAL R7
      162 CAPTURE                          VAL R8
      163 CAPTURE                          UPVAL U16
      164 CAPTURE                          VAL R4
      165 CAPTURE                          UPVAL U1
      166 SETTABLEKS                       R10 R9 K0 ["current"]
      168 GETUPVAL                         R9 9
      169 CALL                             R9 0 0
      170 GETUPVAL                         R9 16
      171 DUPTABLE                         R10 K29 [{"start"}]
      172 DUPTABLE                         R11 K33 [{"absolutePosition", "canvasPosition", "mouseLocation"}]
      173 GETTABLEKS                       R12 R1 K3 ["AbsolutePosition"]
      175 SETTABLEKS                       R12 R11 K30 ["absolutePosition"]
      177 GETTABLEKS                       R12 R1 K34 ["CanvasPosition"]
      179 SETTABLEKS                       R12 R11 K31 ["canvasPosition"]
      181 GETTABLEKS                       R12 R0 K1 ["startPosition"]
      183 SETTABLEKS                       R12 R11 K32 ["mouseLocation"]
      185 SETTABLEKS                       R11 R10 K28 ["start"]
      187 CALL                             R9 1 0
      188 CLOSEUPVALS                      R3
      189 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFEQKNIL                     R0 ; [+5]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 CALL                             R0 0 0
        9 RETURN                           R0 0

PROTO_11:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_12:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["useContext"]
        3 GETUPVAL                         R6 1
        4 GETTABLEKS                       R6 R6 K1 ["AnalyticsContext"]
        6 CALL                             R5 1 1
        7 GETUPVAL                         R6 0
        8 GETTABLEKS                       R6 R6 K0 ["useContext"]
       10 GETUPVAL                         R7 2
       11 GETTABLEKS                       R7 R7 K2 ["Context"]
       13 CALL                             R6 1 1
       14 GETUPVAL                         R7 3
       15 GETTABLEKS                       R7 R7 K3 ["useRefToState"]
       17 MOVE                             R8 R1
       18 CALL                             R7 1 1
       19 GETUPVAL                         R8 3
       20 GETTABLEKS                       R8 R8 K3 ["useRefToState"]
       22 MOVE                             R9 R0
       23 CALL                             R8 1 1
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K4 ["useState"]
       27 LOADNIL                          R10
       28 CALL                             R9 1 2
       29 GETUPVAL                         R11 0
       30 GETTABLEKS                       R11 R11 K5 ["useRef"]
       32 LOADNIL                          R12
       33 CALL                             R11 1 1
       34 GETUPVAL                         R12 0
       35 GETTABLEKS                       R12 R12 K6 ["useCallback"]
       37 NEWCLOSURE                       R13 P0
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          VAL R11
       40 CAPTURE                          VAL R2
       41 CAPTURE                          UPVAL U5
       42 CAPTURE                          UPVAL U6
       43 CAPTURE                          VAL R7
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R6
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R8
       49 CAPTURE                          VAL R5
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U9
       52 CAPTURE                          UPVAL U10
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R10
       55 NEWTABLE                         R14 0 6
       57 GETTABLEKS                       R15 R0 K7 ["selectRange"]
       59 GETTABLEKS                       R16 R0 K8 ["getExplorerNodeById"]
       61 MOVE                             R17 R4
       62 GETTABLEKS                       R18 R6 K9 ["isMouseDown"]
       64 GETTABLEKS                       R19 R6 K10 ["mouseMoved"]
       66 MOVE                             R20 R3
       67 SETLIST                          R14 R15 6 [1]
       69 CALL                             R12 2 1
       70 GETUPVAL                         R13 0
       71 GETTABLEKS                       R13 R13 K11 ["useEffect"]
       73 NEWCLOSURE                       R14 P1
       74 CAPTURE                          VAL R11
       75 NEWTABLE                         R15 0 1
       77 MOVE                             R16 R0
       78 SETLIST                          R15 R16 1 [1]
       80 CALL                             R13 2 0
       81 DUPTABLE                         R13 K14 [{"start", "activeBoxSelect"}]
       82 SETTABLEKS                       R12 R13 K12 ["start"]
       84 SETTABLEKS                       R9 R13 K13 ["activeBoxSelect"]
       86 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Analytics"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Constants"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Components"]
       25 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       27 GETTABLEKS                       R4 R4 K12 ["MouseContext"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Util"]
       34 GETTABLEKS                       R5 R5 K13 ["Observable"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Parent"]
       41 GETTABLEKS                       R6 R6 K14 ["React"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Parent"]
       48 GETTABLEKS                       R7 R7 K15 ["ReactUtils"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K16 ["RpcTypes"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K8 ["Util"]
       60 GETTABLEKS                       R9 R9 K17 ["getScrollBarOrientation"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K18 ["Hooks"]
       67 GETTABLEKS                       R10 R10 K19 ["useVisibleExplorerNodeRange"]
       69 CALL                             R9 1 1
       70 GETIMPORT                        R10 K21 [game]
       72 LOADK                            R12 K22 ["ExplorerBoxSelectAggressiveMouseDownCheck2"]
       73 LOADB                            R13 0
       74 NAMECALL                         R10 R10 K23 ["DefineFastFlag"]
       76 CALL                             R10 3 1
       77 DUPTABLE                         R11 K32 [{["eventName"] = "LuaExplorerBoxSelectBetweenDataModels", ["backends"], ["throttlingPercentage"], ["description"] = "Fires when a box select is stopped because the session changed between renders.", ["lastUpdated"] = "2026-04-27"}]
       78 NEWTABLE                         R12 0 1
       80 LOADK                            R13 K33 ["RobloxTelemetryCounter"]
       81 SETLIST                          R12 R13 1 [1]
       83 SETTABLEKS                       R12 R11 K26 ["backends"]
       85 GETIMPORT                        R12 K21 [game]
       87 LOADK                            R14 K34 ["LuaExplorerBoxSelectBetweenDataModelsThrottlingHundredthsPercent"]
       88 LOADN                            R15 10000
       89 NAMECALL                         R12 R12 K35 ["DefineFastInt"]
       91 CALL                             R12 3 1
       92 SETTABLEKS                       R12 R11 K27 ["throttlingPercentage"]
       94 DUPCLOSURE                       R12 K36 [PROTO_0]
       95 CAPTURE                          VAL R2
       96 DUPCLOSURE                       R13 K37 [PROTO_1]
       97 CAPTURE                          VAL R2
       98 DUPCLOSURE                       R14 K38 [PROTO_2]
       99 CAPTURE                          VAL R2
      100 DUPCLOSURE                       R15 K39 [PROTO_12]
      101 CAPTURE                          VAL R5
      102 CAPTURE                          VAL R1
      103 CAPTURE                          VAL R3
      104 CAPTURE                          VAL R6
      105 CAPTURE                          VAL R10
      106 CAPTURE                          VAL R8
      107 CAPTURE                          VAL R13
      108 CAPTURE                          VAL R14
      109 CAPTURE                          VAL R11
      110 CAPTURE                          VAL R12
      111 CAPTURE                          VAL R2
      112 RETURN                           R15 1
