PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFEQKNIL                     R0 ; [+11]
        5 GETIMPORT                        R0 K3 [task.cancel]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["current"]
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 0
       12 LOADNIL                          R1
       13 SETTABLEKS                       R1 R0 K0 ["current"]
       15 GETUPVAL                         R0 1
       16 LOADK                            R1 K4 [-Infinity]
       17 SETTABLEKS                       R1 R0 K0 ["current"]
       19 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["get"]
        4 CALL                             R2 0 1
        5 GETTABLEKS                       R2 R2 K1 ["datum"]
        7 GETTABLEKS                       R2 R2 K2 ["id"]
        9 GETTABLE                         R0 R1 R2
       10 JUMPIFNOT                        R0 ; [+4]
       11 GETUPVAL                         R0 2
       12 GETUPVAL                         R1 0
       13 CALL                             R0 1 1
       14 JUMPIF                           R0 ; [+19]
       15 GETUPVAL                         R0 3
       16 GETTABLEKS                       R0 R0 K3 ["current"]
       18 JUMPIFEQKNIL                     R0 ; [+11]
       20 GETIMPORT                        R0 K6 [task.cancel]
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R1 R1 K3 ["current"]
       25 CALL                             R0 1 0
       26 GETUPVAL                         R0 3
       27 LOADNIL                          R1
       28 SETTABLEKS                       R1 R0 K3 ["current"]
       30 GETUPVAL                         R0 4
       31 LOADK                            R1 K7 [-Infinity]
       32 SETTABLEKS                       R1 R0 K3 ["current"]
       34 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R1 R0 K1 ["datum"]
        6 GETTABLEKS                       R1 R1 K2 ["isGhost"]
        8 JUMPIFNOT                        R1 ; [+9]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["showStreamingContextMenu"]
       12 GETTABLEKS                       R2 R0 K1 ["datum"]
       14 GETTABLEKS                       R2 R2 K4 ["id"]
       16 CALL                             R1 1 0
       17 RETURN                           R0 0
       18 GETTABLEKS                       R1 R0 K1 ["datum"]
       20 GETTABLEKS                       R1 R1 K4 ["id"]
       22 GETUPVAL                         R3 2
       23 GETTABLE                         R2 R3 R1
       24 JUMPIF                           R2 ; [+12]
       25 GETUPVAL                         R2 3
       26 GETTABLEKS                       R2 R2 K5 ["selectIds"]
       28 GETIMPORT                        R3 K8 [table.freeze]
       30 NEWTABLE                         R4 0 1
       32 MOVE                             R5 R1
       33 SETLIST                          R4 R5 1 [1]
       35 CALL                             R3 1 -1
       36 CALL                             R2 -1 0
       37 GETUPVAL                         R2 3
       38 GETTABLEKS                       R2 R2 K9 ["openContextMenuAsync"]
       40 CALL                             R2 0 1
       41 GETUPVAL                         R3 1
       42 GETTABLEKS                       R3 R3 K10 ["showContextMenu"]
       44 MOVE                             R4 R2
       45 CALL                             R3 1 0
       46 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K1 [next]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K2 ["selectedIdsArrayObservable"]
        5 GETTABLEKS                       R1 R1 K3 ["get"]
        7 CALL                             R1 0 -1
        8 CALL                             R0 -1 1
        9 JUMPIF                           R0 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R0 1
       12 GETTABLEKS                       R0 R0 K4 ["startSelectionDrag"]
       14 CALL                             R0 0 0
       15 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["get"]
        7 CALL                             R0 0 1
        8 GETTABLEKS                       R0 R0 K2 ["datum"]
       10 GETTABLEKS                       R0 R0 K3 ["id"]
       12 GETUPVAL                         R1 2
       13 JUMPIFEQ                         R0 R1 ; [+2]
       15 RETURN                           R0 0
       16 GETUPVAL                         R0 3
       17 LOADK                            R1 K4 ["Opening rename box"]
       18 CALL                             R0 1 0
       19 GETUPVAL                         R0 4
       20 JUMPIFNOT                        R0 ; [+4]
       21 GETUPVAL                         R0 5
       22 GETTABLEKS                       R0 R0 K5 ["enable"]
       24 CALL                             R0 0 0
       25 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R1 R0 K1 ["datum"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 GETUPVAL                         R2 1
        9 JUMPIFEQ                         R1 R2 ; [+2]
       11 RETURN                           R0 0
       12 GETTABLEKS                       R1 R0 K1 ["datum"]
       14 GETTABLEKS                       R1 R1 K3 ["isGhost"]
       16 JUMPIFNOT                        R1 ; [+5]
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K4 ["showStreamingContextMenu"]
       20 GETUPVAL                         R2 1
       21 CALL                             R1 1 0
       22 GETUPVAL                         R1 4
       23 GETTABLEKS                       R1 R1 K5 ["selectedIdsObservable"]
       25 GETTABLEKS                       R1 R1 K0 ["get"]
       27 CALL                             R1 0 1
       28 SETUPVAL                         R1 3
       29 GETUPVAL                         R1 5
       30 GETTABLEKS                       R1 R1 K6 ["getMouseDoubleClickTime"]
       32 CALL                             R1 0 1
       33 GETIMPORT                        R3 K9 [os.clock]
       35 CALL                             R3 0 1
       36 GETUPVAL                         R4 6
       37 GETTABLEKS                       R4 R4 K10 ["current"]
       39 SUB                              R2 R3 R4
       40 JUMPIFNOTLT                      R2 R1 ; [+12]
       42 GETUPVAL                         R2 7
       43 GETIMPORT                        R3 K9 [os.clock]
       45 CALL                             R3 0 1
       46 SETTABLEKS                       R3 R2 K10 ["current"]
       48 GETUPVAL                         R2 6
       49 LOADK                            R3 K11 [-Infinity]
       50 SETTABLEKS                       R3 R2 K10 ["current"]
       52 RETURN                           R0 0
       53 GETUPVAL                         R2 8
       54 GETUPVAL                         R3 3
       55 CALL                             R2 1 1
       56 JUMPIFNOT                        R2 ; [+54]
       57 GETIMPORT                        R3 K9 [os.clock]
       59 CALL                             R3 0 1
       60 GETUPVAL                         R4 7
       61 GETTABLEKS                       R4 R4 K10 ["current"]
       63 SUB                              R2 R3 R4
       64 JUMPIFNOTLT                      R2 R1 ; [+46]
       66 GETUPVAL                         R2 6
       67 GETIMPORT                        R3 K9 [os.clock]
       69 CALL                             R3 0 1
       70 SETTABLEKS                       R3 R2 K10 ["current"]
       72 GETIMPORT                        R2 K13 [next]
       74 GETUPVAL                         R3 3
       75 CALL                             R2 1 1
       76 JUMPIFNOTEQKNIL                  R2 ; [+2]
       78 LOADB                            R4 0 +1
       79 LOADB                            R4 1
       80 FASTCALL2K                       ASSERT R4 K14 ; [+4]
       82 LOADK                            R5 K14 ["currentSelectedIds should have one ID"]
       83 GETIMPORT                        R3 K16 [assert]
       85 CALL                             R3 2 0
       86 GETUPVAL                         R3 4
       87 GETTABLEKS                       R3 R3 K17 ["doubleClick"]
       89 MOVE                             R4 R2
       90 CALL                             R3 1 0
       91 GETUPVAL                         R3 9
       92 GETTABLEKS                       R3 R3 K10 ["current"]
       94 JUMPIFEQKNIL                     R3 ; [+11]
       96 GETIMPORT                        R3 K20 [task.cancel]
       98 GETUPVAL                         R4 9
       99 GETTABLEKS                       R4 R4 K10 ["current"]
      101 CALL                             R3 1 0
      102 GETUPVAL                         R3 9
      103 LOADNIL                          R4
      104 SETTABLEKS                       R4 R3 K10 ["current"]
      106 GETUPVAL                         R3 7
      107 LOADK                            R4 K11 [-Infinity]
      108 SETTABLEKS                       R4 R3 K10 ["current"]
      110 RETURN                           R0 0
      111 GETUPVAL                         R2 7
      112 GETIMPORT                        R3 K9 [os.clock]
      114 CALL                             R3 0 1
      115 SETTABLEKS                       R3 R2 K10 ["current"]
      117 GETUPVAL                         R2 6
      118 LOADK                            R3 K11 [-Infinity]
      119 SETTABLEKS                       R3 R2 K10 ["current"]
      121 GETUPVAL                         R2 10
      122 JUMPIFNOT                        R2 ; [+65]
      123 GETUPVAL                         R2 11
      124 LOADK                            R3 K21 ["Already selected, waiting double click interval..."]
      125 CALL                             R2 1 0
      126 GETUPVAL                         R2 4
      127 GETTABLEKS                       R2 R2 K22 ["selectIds"]
      129 GETIMPORT                        R3 K25 [table.freeze]
      131 NEWTABLE                         R4 0 1
      133 GETUPVAL                         R5 1
      134 SETLIST                          R4 R5 1 [1]
      136 CALL                             R3 1 -1
      137 CALL                             R2 -1 0
      138 GETUPVAL                         R2 12
      139 GETTABLEKS                       R2 R2 K10 ["current"]
      141 LOADB                            R3 0
      142 JUMPIFEQKNIL                     R2 ; [+31]
      144 LOADB                            R3 0
      145 GETUPVAL                         R4 13
      146 GETTABLEKS                       R4 R4 K26 ["Position"]
      148 GETTABLEKS                       R4 R4 K27 ["X"]
      150 GETTABLEKS                       R5 R2 K28 ["AbsolutePosition"]
      152 GETTABLEKS                       R5 R5 K27 ["X"]
      154 JUMPIFNOTLE                      R5 R4 ; [+19]
      156 GETUPVAL                         R4 13
      157 GETTABLEKS                       R4 R4 K26 ["Position"]
      159 GETTABLEKS                       R4 R4 K27 ["X"]
      161 GETTABLEKS                       R6 R2 K28 ["AbsolutePosition"]
      163 GETTABLEKS                       R6 R6 K27 ["X"]
      165 GETTABLEKS                       R7 R2 K29 ["AbsoluteSize"]
      167 GETTABLEKS                       R7 R7 K27 ["X"]
      169 ADD                              R5 R6 R7
      170 JUMPIFLE                         R4 R5 ; [+2]
      172 LOADB                            R3 0 +1
      173 LOADB                            R3 1
      174 GETUPVAL                         R4 9
      175 GETIMPORT                        R5 K31 [task.delay]
      177 MOVE                             R6 R1
      178 NEWCLOSURE                       R7 P0
      179 CAPTURE                          UPVAL U9
      180 CAPTURE                          UPVAL U0
      181 CAPTURE                          UPVAL U1
      182 CAPTURE                          UPVAL U11
      183 CAPTURE                          VAL R3
      184 CAPTURE                          UPVAL U14
      185 CALL                             R5 2 1
      186 SETTABLEKS                       R5 R4 K10 ["current"]
      188 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R0 1
        3 DUPTABLE                         R1 K2 [{"DEPRECATED_inputObjectResponsibleForClick", "startPosition"}]
        4 GETUPVAL                         R2 2
        5 SETTABLEKS                       R2 R1 K0 ["DEPRECATED_inputObjectResponsibleForClick"]
        7 GETUPVAL                         R2 3
        8 SETTABLEKS                       R2 R1 K1 ["startPosition"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 4
       13 CALL                             R0 0 0
       14 GETIMPORT                        R0 K4 [next]
       16 GETUPVAL                         R1 5
       17 GETTABLEKS                       R1 R1 K5 ["selectedIdsArrayObservable"]
       19 GETTABLEKS                       R1 R1 K6 ["get"]
       21 CALL                             R1 0 -1
       22 CALL                             R0 -1 1
       23 JUMPIF                           R0 ; [+1]
       24 RETURN                           R0 0
       25 GETUPVAL                         R0 6
       26 GETTABLEKS                       R0 R0 K7 ["startSelectionDrag"]
       28 CALL                             R0 0 0
       29 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton2]
        4 JUMPIFNOTEQ                      R2 R3 ; [+4]
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 0
        8 RETURN                           R0 0
        9 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
       11 GETIMPORT                        R3 K5 [Enum.UserInputType.MouseButton1]
       13 JUMPIFEQ                         R2 R3 ; [+8]
       15 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
       17 GETIMPORT                        R3 K7 [Enum.UserInputType.Touch]
       19 JUMPIFEQ                         R2 R3 ; [+2]
       21 RETURN                           R0 0
       22 GETUPVAL                         R2 1
       23 GETTABLEKS                       R2 R2 K8 ["get"]
       25 CALL                             R2 0 1
       26 GETTABLEKS                       R3 R2 K9 ["datum"]
       28 GETTABLEKS                       R3 R3 K10 ["id"]
       30 GETUPVAL                         R4 2
       31 GETTABLEKS                       R4 R4 K11 ["instancePickerActiveObservable"]
       33 GETTABLEKS                       R4 R4 K8 ["get"]
       35 CALL                             R4 0 1
       36 JUMPIFNOT                        R4 ; [+17]
       37 GETTABLEKS                       R4 R2 K9 ["datum"]
       39 GETTABLEKS                       R4 R4 K12 ["isGhost"]
       41 JUMPIFNOT                        R4 ; [+6]
       42 GETUPVAL                         R4 2
       43 GETTABLEKS                       R4 R4 K13 ["instancePickerSubmitInstance"]
       45 LOADNIL                          R5
       46 CALL                             R4 1 0
       47 RETURN                           R0 0
       48 GETUPVAL                         R4 2
       49 GETTABLEKS                       R4 R4 K13 ["instancePickerSubmitInstance"]
       51 MOVE                             R5 R3
       52 CALL                             R4 1 0
       53 RETURN                           R0 0
       54 GETUPVAL                         R4 3
       55 DUPTABLE                         R5 K16 [{"scrollingFrameRef", "position"}]
       56 GETUPVAL                         R6 4
       57 SETTABLEKS                       R6 R5 K14 ["scrollingFrameRef"]
       59 GETTABLEKS                       R6 R1 K17 ["Position"]
       61 SETTABLEKS                       R6 R5 K15 ["position"]
       63 CALL                             R4 1 1
       64 JUMPIFEQKNIL                     R4 ; [+2]
       66 RETURN                           R0 0
       67 GETUPVAL                         R4 2
       68 GETTABLEKS                       R4 R4 K18 ["selectedIdsObservable"]
       70 GETTABLEKS                       R4 R4 K8 ["get"]
       72 CALL                             R4 0 1
       73 GETTABLE                         R7 R4 R3
       74 NOT                              R6 R7
       75 NOT                              R5 R6
       76 LOADB                            R6 0
       77 GETIMPORT                        R9 K21 [Enum.ModifierKey.Shift]
       79 NAMECALL                         R7 R1 K22 ["IsModifierKeyDown"]
       81 CALL                             R7 2 1
       82 JUMPIFNOT                        R7 ; [+7]
       83 LOADB                            R6 1
       84 GETUPVAL                         R7 2
       85 GETTABLEKS                       R7 R7 K23 ["shiftClick"]
       87 MOVE                             R8 R3
       88 CALL                             R7 1 0
       89 JUMP                             ; [+59]
       90 GETIMPORT                        R9 K25 [Enum.ModifierKey.Ctrl]
       92 NAMECALL                         R7 R1 K22 ["IsModifierKeyDown"]
       94 CALL                             R7 2 1
       95 JUMPIFNOT                        R7 ; [+53]
       96 LOADB                            R6 1
       97 GETUPVAL                         R7 2
       98 GETTABLEKS                       R7 R7 K26 ["selectedIdsArrayObservable"]
      100 GETTABLEKS                       R7 R7 K8 ["get"]
      102 CALL                             R7 0 1
      103 JUMPIFNOT                        R5 ; [+26]
      104 NEWTABLE                         R8 0 0
      106 MOVE                             R9 R7
      107 LOADNIL                          R10
      108 LOADNIL                          R11
      109 FORGPREP                         R9
      110 JUMPIFEQ                         R13 R3 ; [+8]
      112 FASTCALL2                        TABLE_INSERT R8 R13 ; [+5]
      114 MOVE                             R15 R8
      115 MOVE                             R16 R13
      116 GETIMPORT                        R14 K29 [table.insert]
      118 CALL                             R14 2 0
      119 FORGLOOP                         R9 2 ; [-10]
      121 GETUPVAL                         R9 2
      122 GETTABLEKS                       R9 R9 K30 ["selectIds"]
      124 GETIMPORT                        R10 K32 [table.freeze]
      126 MOVE                             R11 R8
      127 CALL                             R10 1 -1
      128 CALL                             R9 -1 0
      129 JUMP                             ; [+19]
      130 GETIMPORT                        R8 K34 [table.clone]
      132 MOVE                             R9 R7
      133 CALL                             R8 1 1
      134 FASTCALL2                        TABLE_INSERT R8 R3 ; [+5]
      136 MOVE                             R10 R8
      137 MOVE                             R11 R3
      138 GETIMPORT                        R9 K29 [table.insert]
      140 CALL                             R9 2 0
      141 GETUPVAL                         R9 2
      142 GETTABLEKS                       R9 R9 K30 ["selectIds"]
      144 GETIMPORT                        R10 K32 [table.freeze]
      146 MOVE                             R11 R8
      147 CALL                             R10 1 -1
      148 CALL                             R9 -1 0
      149 JUMPIFNOT                        R6 ; [+2]
      150 CLOSEUPVALS                      R4
      151 RETURN                           R0 0
      152 JUMPIF                           R5 ; [+5]
      153 GETUPVAL                         R7 2
      154 GETTABLEKS                       R7 R7 K35 ["unselectedInstanceClicked"]
      156 MOVE                             R8 R3
      157 CALL                             R7 1 0
      158 LOADB                            R7 0
      159 GETUPVAL                         R8 5
      160 GETTABLEKS                       R8 R8 K36 ["current"]
      162 JUMPIFEQKNIL                     R8 ; [+24]
      164 GETTABLEKS                       R8 R1 K17 ["Position"]
      166 GETTABLEKS                       R8 R8 K37 ["X"]
      168 GETUPVAL                         R10 5
      169 GETTABLEKS                       R10 R10 K36 ["current"]
      171 GETTABLEKS                       R10 R10 K38 ["AbsolutePosition"]
      173 GETTABLEKS                       R10 R10 K37 ["X"]
      175 GETUPVAL                         R11 5
      176 GETTABLEKS                       R11 R11 K36 ["current"]
      178 GETTABLEKS                       R11 R11 K39 ["AbsoluteSize"]
      180 GETTABLEKS                       R11 R11 K37 ["X"]
      182 ADD                              R9 R10 R11
      183 JUMPIFLT                         R9 R8 ; [+2]
      185 LOADB                            R7 0 +1
      186 LOADB                            R7 1
      187 NEWCLOSURE                       R8 P0
      188 CAPTURE                          UPVAL U2
      189 CAPTURE                          UPVAL U6
      190 NEWCLOSURE                       R9 P1
      191 CAPTURE                          UPVAL U1
      192 CAPTURE                          VAL R3
      193 CAPTURE                          UPVAL U7
      194 CAPTURE                          REF R4
      195 CAPTURE                          UPVAL U2
      196 CAPTURE                          UPVAL U8
      197 CAPTURE                          UPVAL U9
      198 CAPTURE                          UPVAL U10
      199 CAPTURE                          UPVAL U11
      200 CAPTURE                          UPVAL U12
      201 CAPTURE                          VAL R5
      202 CAPTURE                          UPVAL U13
      203 CAPTURE                          UPVAL U5
      204 CAPTURE                          VAL R1
      205 CAPTURE                          UPVAL U14
      206 GETIMPORT                        R10 K42 [Vector2.new]
      208 GETTABLEKS                       R11 R1 K17 ["Position"]
      210 GETTABLEKS                       R11 R11 K37 ["X"]
      212 GETTABLEKS                       R12 R1 K17 ["Position"]
      214 GETTABLEKS                       R12 R12 K43 ["Y"]
      216 CALL                             R10 2 1
      217 GETUPVAL                         R11 15
      218 MOVE                             R12 R1
      219 MOVE                             R13 R9
      220 NEWCLOSURE                       R14 P2
      221 CAPTURE                          VAL R7
      222 CAPTURE                          UPVAL U16
      223 CAPTURE                          VAL R1
      224 CAPTURE                          VAL R10
      225 CAPTURE                          UPVAL U17
      226 CAPTURE                          UPVAL U2
      227 CAPTURE                          UPVAL U6
      228 CALL                             R11 3 0
      229 CLOSEUPVALS                      R4
      230 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R6 0
        1 MOVE                             R7 R0
        2 CALL                             R6 1 1
        3 GETUPVAL                         R7 1
        4 GETTABLEKS                       R7 R7 K0 ["use"]
        6 GETTABLEKS                       R8 R1 K1 ["selectedIdsObservable"]
        8 CALL                             R7 1 1
        9 GETUPVAL                         R8 2
       10 GETTABLEKS                       R8 R8 K2 ["useContext"]
       12 GETUPVAL                         R9 3
       13 GETTABLEKS                       R9 R9 K3 ["Context"]
       15 CALL                             R8 1 1
       16 GETUPVAL                         R9 2
       17 GETTABLEKS                       R9 R9 K2 ["useContext"]
       19 GETUPVAL                         R10 4
       20 GETTABLEKS                       R10 R10 K3 ["Context"]
       22 CALL                             R9 1 1
       23 GETUPVAL                         R10 2
       24 GETTABLEKS                       R10 R10 K2 ["useContext"]
       26 GETUPVAL                         R11 5
       27 GETTABLEKS                       R11 R11 K3 ["Context"]
       29 CALL                             R10 1 1
       30 GETUPVAL                         R11 2
       31 GETTABLEKS                       R11 R11 K4 ["useRef"]
       33 LOADK                            R12 K5 [-Infinity]
       34 CALL                             R11 1 1
       35 GETTABLEKS                       R14 R11 K6 ["current"]
       37 JUMPIFNOTEQKNIL                  R14 ; [+2]
       39 LOADB                            R13 0 +1
       40 LOADB                            R13 1
       41 FASTCALL2K                       ASSERT R13 K7 ; [+4]
       43 LOADK                            R14 K7 ["Luau"]
       44 GETIMPORT                        R12 K9 [assert]
       46 CALL                             R12 2 0
       47 GETUPVAL                         R12 2
       48 GETTABLEKS                       R12 R12 K4 ["useRef"]
       50 LOADK                            R13 K5 [-Infinity]
       51 CALL                             R12 1 1
       52 GETUPVAL                         R13 2
       53 GETTABLEKS                       R13 R13 K4 ["useRef"]
       55 LOADNIL                          R14
       56 CALL                             R13 1 1
       57 NEWCLOSURE                       R14 P0
       58 CAPTURE                          VAL R13
       59 CAPTURE                          VAL R11
       60 GETUPVAL                         R15 2
       61 GETTABLEKS                       R15 R15 K10 ["useEffect"]
       63 NEWCLOSURE                       R16 P1
       64 CAPTURE                          VAL R14
       65 NEWTABLE                         R17 0 0
       67 CALL                             R15 2 0
       68 GETUPVAL                         R15 2
       69 GETTABLEKS                       R15 R15 K10 ["useEffect"]
       71 NEWCLOSURE                       R16 P2
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R0
       74 CAPTURE                          UPVAL U6
       75 CAPTURE                          VAL R13
       76 CAPTURE                          VAL R11
       77 NEWTABLE                         R17 0 2
       79 MOVE                             R18 R7
       80 MOVE                             R19 R0
       81 SETLIST                          R17 R18 2 [1]
       83 CALL                             R15 2 0
       84 GETUPVAL                         R15 7
       85 CALL                             R15 0 1
       86 GETUPVAL                         R16 2
       87 GETTABLEKS                       R16 R16 K11 ["useCallback"]
       89 NEWCLOSURE                       R17 P3
       90 CAPTURE                          VAL R0
       91 CAPTURE                          VAL R8
       92 CAPTURE                          VAL R7
       93 CAPTURE                          VAL R1
       94 NEWTABLE                         R18 0 7
       96 MOVE                             R19 R0
       97 MOVE                             R20 R7
       98 GETTABLEKS                       R21 R1 K12 ["selectIds"]
      100 GETTABLEKS                       R22 R1 K13 ["openContextMenuAsync"]
      102 GETTABLEKS                       R23 R1 K14 ["performContextMenuAction"]
      104 GETTABLEKS                       R24 R8 K15 ["showContextMenu"]
      106 GETTABLEKS                       R25 R8 K16 ["showStreamingContextMenu"]
      108 SETLIST                          R18 R19 7 [1]
      110 CALL                             R16 2 1
      111 GETUPVAL                         R17 2
      112 GETTABLEKS                       R17 R17 K11 ["useCallback"]
      114 NEWCLOSURE                       R18 P4
      115 CAPTURE                          VAL R16
      116 CAPTURE                          VAL R0
      117 CAPTURE                          VAL R1
      118 CAPTURE                          UPVAL U8
      119 CAPTURE                          VAL R2
      120 CAPTURE                          VAL R3
      121 CAPTURE                          VAL R9
      122 CAPTURE                          VAL R8
      123 CAPTURE                          VAL R10
      124 CAPTURE                          VAL R12
      125 CAPTURE                          VAL R11
      126 CAPTURE                          UPVAL U6
      127 CAPTURE                          VAL R13
      128 CAPTURE                          UPVAL U9
      129 CAPTURE                          VAL R6
      130 CAPTURE                          VAL R15
      131 CAPTURE                          VAL R5
      132 CAPTURE                          VAL R4
      133 NEWTABLE                         R19 0 8
      135 MOVE                             R20 R5
      136 MOVE                             R21 R0
      137 GETTABLEKS                       R22 R1 K12 ["selectIds"]
      139 MOVE                             R23 R15
      140 GETTABLEKS                       R24 R9 K17 ["startSelectionDrag"]
      142 GETTABLEKS                       R25 R8 K16 ["showStreamingContextMenu"]
      144 MOVE                             R26 R16
      145 GETTABLEKS                       R27 R10 K18 ["getMouseDoubleClickTime"]
      147 SETLIST                          R19 R20 8 [1]
      149 CALL                             R17 2 1
      150 DUPTABLE                         R18 K21 [{"inputBegan", "textLabelRef"}]
      151 SETTABLEKS                       R17 R18 K19 ["inputBegan"]
      153 SETTABLEKS                       R3 R18 K20 ["textLabelRef"]
      155 RETURN                           R18 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["Contexts"]
       13 GETTABLEKS                       R2 R2 K8 ["ContextMenuContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Components"]
       20 GETTABLEKS                       R3 R3 K7 ["Contexts"]
       22 GETTABLEKS                       R3 R3 K9 ["DragDropContext"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Components"]
       29 GETTABLEKS                       R4 R4 K7 ["Contexts"]
       31 GETTABLEKS                       R4 R4 K10 ["MouseContext"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Util"]
       38 GETTABLEKS                       R5 R5 K12 ["Observable"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K13 ["Parent"]
       45 GETTABLEKS                       R6 R6 K14 ["React"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K15 ["RpcTypes"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K11 ["Util"]
       57 GETTABLEKS                       R8 R8 K16 ["createDebugLogger"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K11 ["Util"]
       64 GETTABLEKS                       R9 R9 K17 ["getScrollBarOrientation"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K11 ["Util"]
       71 GETTABLEKS                       R10 R10 K18 ["hasOneItem"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K11 ["Util"]
       78 GETTABLEKS                       R11 R11 K19 ["profile"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K20 ["Hooks"]
       85 GETTABLEKS                       R12 R12 K21 ["useBoxSelect"]
       87 CALL                             R11 1 1
       88 GETIMPORT                        R12 K5 [require]
       90 GETTABLEKS                       R13 R0 K20 ["Hooks"]
       92 GETTABLEKS                       R13 R13 K22 ["useRenameBoxActivity"]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K5 [require]
       97 GETTABLEKS                       R14 R0 K20 ["Hooks"]
       99 GETTABLEKS                       R14 R14 K23 ["useVisibleExplorerNodeRange"]
      101 CALL                             R13 1 1
      102 GETIMPORT                        R14 K5 [require]
      104 GETTABLEKS                       R15 R0 K20 ["Hooks"]
      106 GETTABLEKS                       R15 R15 K24 ["useWatchForClickOrDrag"]
      108 CALL                             R14 1 1
      109 MOVE                             R15 R7
      110 LOADK                            R16 K25 ["useExplorerNodeClicking"]
      111 CALL                             R15 1 1
      112 DUPCLOSURE                       R16 K26 [PROTO_9]
      113 CAPTURE                          VAL R12
      114 CAPTURE                          VAL R4
      115 CAPTURE                          VAL R5
      116 CAPTURE                          VAL R1
      117 CAPTURE                          VAL R2
      118 CAPTURE                          VAL R3
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R14
      121 CAPTURE                          VAL R8
      122 CAPTURE                          VAL R15
      123 MOVE                             R17 R10
      124 MOVE                             R18 R16
      125 CALL                             R17 1 -1
      126 RETURN                           R17 -1
