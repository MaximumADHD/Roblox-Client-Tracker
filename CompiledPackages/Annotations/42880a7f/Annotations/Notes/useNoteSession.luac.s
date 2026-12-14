PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["release"]
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K0 ["release"]
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+13]
        1 GETTABLEKS                       R1 R0 K0 ["captures"]
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K1 ["release"]
        8 JUMPIFNOT                        R6 ; [+3]
        9 GETTABLEKS                       R6 R5 K1 ["release"]
       11 CALL                             R6 0 0
       12 FORGLOOP                         R1 2 ; [-7]
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETUPVAL                         R1 1
       10 LOADNIL                          R2
       11 SETTABLEKS                       R2 R1 K0 ["current"]
       13 JUMPIFNOT                        R0 ; [+13]
       14 GETTABLEKS                       R1 R0 K2 ["captures"]
       16 LOADNIL                          R2
       17 LOADNIL                          R3
       18 FORGPREP                         R1
       19 GETTABLEKS                       R6 R5 K3 ["release"]
       21 JUMPIFNOT                        R6 ; [+3]
       22 GETTABLEKS                       R6 R5 K3 ["release"]
       24 CALL                             R6 0 0
       25 FORGLOOP                         R1 2 ; [-7]
       27 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 0
        5 JUMPIFNOT                        R0 ; [+13]
        6 GETTABLEKS                       R1 R0 K1 ["captures"]
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 GETTABLEKS                       R6 R5 K2 ["release"]
       13 JUMPIFNOT                        R6 ; [+3]
       14 GETTABLEKS                       R6 R5 K2 ["release"]
       16 CALL                             R6 0 0
       17 FORGLOOP                         R1 2 ; [-7]
       19 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 1
        7 LOADB                            R1 0
        8 SETTABLEKS                       R1 R0 K0 ["current"]
       10 GETUPVAL                         R0 2
       11 LOADB                            R1 0
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 LOADNIL                          R2
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 2
        9 GETUPVAL                         R2 3
       10 GETTABLEKS                       R2 R2 K1 ["withCapture"]
       12 GETUPVAL                         R3 4
       13 GETTABLEKS                       R3 R3 K0 ["current"]
       15 MOVE                             R4 R0
       16 CALL                             R2 2 -1
       17 CALL                             R1 -1 0
       18 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["findCapture"]
        6 MOVE                             R3 R1
        7 MOVE                             R4 R0
        8 CALL                             R2 2 1
        9 JUMPIFEQKNIL                     R1 ; [+3]
       11 JUMPIFNOTEQKNIL                  R2 ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R3 2
       15 CALL                             R3 0 0
       16 GETUPVAL                         R3 3
       17 LOADNIL                          R4
       18 CALL                             R3 1 0
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K2 ["withoutCapture"]
       22 MOVE                             R4 R1
       23 MOVE                             R5 R0
       24 CALL                             R3 2 1
       25 JUMPIFNOT                        R3 ; [+4]
       26 GETUPVAL                         R4 4
       27 MOVE                             R5 R3
       28 CALL                             R4 1 0
       29 JUMP                             ; [+2]
       30 GETUPVAL                         R4 5
       31 CALL                             R4 0 0
       32 GETTABLEKS                       R4 R2 K3 ["release"]
       34 JUMPIFNOT                        R4 ; [+3]
       35 GETTABLEKS                       R4 R2 K3 ["release"]
       37 CALL                             R4 0 0
       38 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["findCapture"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["current"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 -1
        8 RETURN                           R1 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["current"]
        6 JUMPIF                           R2 ; [+1]
        7 JUMPIF                           R1 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R2 2
       10 LOADNIL                          R3
       11 CALL                             R2 1 0
       12 GETUPVAL                         R2 3
       13 GETUPVAL                         R3 4
       14 GETTABLEKS                       R3 R3 K1 ["withText"]
       16 MOVE                             R4 R1
       17 MOVE                             R5 R0
       18 CALL                             R3 2 -1
       19 CALL                             R2 -1 0
       20 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 3
        7 LOADNIL                          R1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 FASTPCALL                        pcall 4 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 4 2
        8 GETUPVAL                         R3 4
        9 GETTABLEKS                       R3 R3 K2 ["current"]
       11 GETUPVAL                         R4 5
       12 JUMPIFEQ                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 JUMPIF                           R2 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 6
       19 LOADB                            R3 0
       20 SETTABLEKS                       R3 R2 K2 ["current"]
       22 GETUPVAL                         R2 7
       23 LOADB                            R3 0
       24 CALL                             R2 1 0
       25 JUMPIFNOT                        R0 ; [+1]
       26 JUMPIFNOT                        R1 ; [+7]
       27 GETUPVAL                         R2 8
       28 JUMPIFNOT                        R0 ; [+2]
       29 MOVE                             R3 R1
       30 JUMP                             ; [+1]
       31 LOADK                            R3 K3 ["Could not save the annotation. Try again."]
       32 CALL                             R2 1 0
       33 RETURN                           R0 0
       34 GETUPVAL                         R2 9
       35 CALL                             R2 0 0
       36 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIF                           R1 ; [+6]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETUPVAL                         R1 2
        7 JUMPIFNOT                        R1 ; [+2]
        8 GETUPVAL                         R1 3
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 0
       11 GETIMPORT                        R1 K3 [table.clone]
       13 GETUPVAL                         R2 1
       14 CALL                             R1 1 1
       15 GETTABLEKS                       R2 R1 K4 ["anchor"]
       17 GETTABLEKS                       R2 R2 K5 ["kind"]
       19 JUMPIFNOTEQKS                    R2 K6 ["screen"] ; [+11]
       21 GETTABLEKS                       R2 R1 K4 ["anchor"]
       23 GETTABLEKS                       R2 R2 K7 ["viewportSize"]
       25 JUMPIF                           R2 ; [+5]
       26 DUPTABLE                         R2 K9 [{["kind"] = "screen", ["position"]}]
       27 SETTABLEKS                       R0 R2 K8 ["position"]
       29 SETTABLEKS                       R2 R1 K4 ["anchor"]
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R3 R2 K0 ["current"]
       34 ADDK                             R3 R3 K10 [1]
       35 SETTABLEKS                       R3 R2 K0 ["current"]
       37 GETUPVAL                         R2 4
       38 GETTABLEKS                       R2 R2 K0 ["current"]
       40 GETUPVAL                         R3 2
       41 GETUPVAL                         R4 5
       42 GETTABLEKS                       R4 R4 K0 ["current"]
       44 JUMPIF                           R4 ; [+5]
       45 GETUPVAL                         R4 6
       46 LOADB                            R6 0
       47 NAMECALL                         R4 R4 K11 ["GenerateGUID"]
       49 CALL                             R4 2 1
       50 GETUPVAL                         R5 5
       51 SETTABLEKS                       R4 R5 K0 ["current"]
       53 NEWCLOSURE                       R5 P0
       54 CAPTURE                          UPVAL U4
       55 CAPTURE                          VAL R2
       56 GETUPVAL                         R6 0
       57 LOADB                            R7 1
       58 SETTABLEKS                       R7 R6 K0 ["current"]
       60 GETUPVAL                         R6 7
       61 LOADB                            R7 1
       62 CALL                             R6 1 0
       63 GETUPVAL                         R6 8
       64 LOADNIL                          R7
       65 CALL                             R6 1 0
       66 GETIMPORT                        R6 K14 [task.spawn]
       68 NEWCLOSURE                       R7 P1
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R5
       73 CAPTURE                          UPVAL U4
       74 CAPTURE                          VAL R2
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          UPVAL U7
       77 CAPTURE                          UPVAL U8
       78 CAPTURE                          UPVAL U9
       79 CALL                             R6 1 0
       80 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADNIL                          R3
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["useRef"]
        8 LOADNIL                          R5
        9 CALL                             R4 1 1
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K0 ["useState"]
       13 LOADNIL                          R6
       14 CALL                             R5 1 2
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R7 R7 K0 ["useState"]
       18 LOADB                            R8 0
       19 CALL                             R7 1 2
       20 GETUPVAL                         R9 0
       21 GETTABLEKS                       R9 R9 K1 ["useRef"]
       23 LOADN                            R10 0
       24 CALL                             R9 1 1
       25 GETUPVAL                         R10 0
       26 GETTABLEKS                       R10 R10 K1 ["useRef"]
       28 LOADB                            R11 0
       29 CALL                             R10 1 1
       30 GETUPVAL                         R11 0
       31 GETTABLEKS                       R11 R11 K1 ["useRef"]
       33 LOADNIL                          R12
       34 CALL                             R11 1 1
       35 GETUPVAL                         R12 0
       36 GETTABLEKS                       R12 R12 K2 ["useEffect"]
       38 NEWCLOSURE                       R13 P0
       39 CAPTURE                          VAL R9
       40 CAPTURE                          VAL R4
       41 NEWTABLE                         R14 0 0
       43 CALL                             R12 2 0
       44 NOT                              R12 R7
       45 JUMPIFNOT                        R12 ; [+16]
       46 LOADB                            R12 0
       47 JUMPIFEQKNIL                     R1 ; [+14]
       49 LOADB                            R12 0
       50 JUMPIFEQKNIL                     R2 ; [+11]
       52 GETIMPORT                        R13 K5 [string.find]
       54 GETTABLEKS                       R14 R2 K6 ["text"]
       56 LOADK                            R15 K7 ["%S"]
       57 CALL                             R13 2 1
       58 JUMPIFNOTEQKNIL                  R13 ; [+2]
       60 LOADB                            R12 0 +1
       61 LOADB                            R12 1
       62 GETUPVAL                         R13 0
       63 GETTABLEKS                       R13 R13 K8 ["useCallback"]
       65 NEWCLOSURE                       R14 P1
       66 CAPTURE                          VAL R4
       67 CAPTURE                          VAL R3
       68 NEWTABLE                         R15 0 0
       70 CALL                             R13 2 1
       71 GETUPVAL                         R14 0
       72 GETTABLEKS                       R14 R14 K8 ["useCallback"]
       74 NEWCLOSURE                       R15 P2
       75 CAPTURE                          VAL R11
       76 CAPTURE                          VAL R13
       77 NEWTABLE                         R16 0 1
       79 MOVE                             R17 R13
       80 SETLIST                          R16 R17 1 [1]
       82 CALL                             R14 2 1
       83 GETUPVAL                         R15 0
       84 GETTABLEKS                       R15 R15 K8 ["useCallback"]
       86 NEWCLOSURE                       R16 P3
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R14
       89 NEWTABLE                         R17 0 1
       91 MOVE                             R18 R14
       92 SETLIST                          R17 R18 1 [1]
       94 CALL                             R15 2 1
       95 GETUPVAL                         R16 0
       96 GETTABLEKS                       R16 R16 K8 ["useCallback"]
       98 NEWCLOSURE                       R17 P4
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R8
      102 NEWTABLE                         R18 0 0
      104 CALL                             R16 2 1
      105 GETUPVAL                         R17 0
      106 GETTABLEKS                       R17 R17 K8 ["useCallback"]
      108 NEWCLOSURE                       R18 P5
      109 CAPTURE                          VAL R10
      110 CAPTURE                          VAL R6
      111 CAPTURE                          VAL R13
      112 CAPTURE                          UPVAL U1
      113 CAPTURE                          VAL R4
      114 NEWTABLE                         R19 0 1
      116 MOVE                             R20 R13
      117 SETLIST                          R19 R20 1 [1]
      119 CALL                             R17 2 1
      120 GETUPVAL                         R18 0
      121 GETTABLEKS                       R18 R18 K8 ["useCallback"]
      123 NEWCLOSURE                       R19 P6
      124 CAPTURE                          VAL R4
      125 CAPTURE                          UPVAL U1
      126 CAPTURE                          VAL R16
      127 CAPTURE                          VAL R6
      128 CAPTURE                          VAL R13
      129 CAPTURE                          VAL R14
      130 NEWTABLE                         R20 0 3
      132 MOVE                             R21 R16
      133 MOVE                             R22 R13
      134 MOVE                             R23 R14
      135 SETLIST                          R20 R21 3 [1]
      137 CALL                             R18 2 1
      138 GETUPVAL                         R19 0
      139 GETTABLEKS                       R19 R19 K8 ["useCallback"]
      141 NEWCLOSURE                       R20 P7
      142 CAPTURE                          UPVAL U1
      143 CAPTURE                          VAL R4
      144 NEWTABLE                         R21 0 0
      146 CALL                             R19 2 1
      147 GETUPVAL                         R20 0
      148 GETTABLEKS                       R20 R20 K8 ["useCallback"]
      150 NEWCLOSURE                       R21 P8
      151 CAPTURE                          VAL R4
      152 CAPTURE                          VAL R10
      153 CAPTURE                          VAL R6
      154 CAPTURE                          VAL R13
      155 CAPTURE                          UPVAL U1
      156 NEWTABLE                         R22 0 1
      158 MOVE                             R23 R13
      159 SETLIST                          R22 R23 1 [1]
      161 CALL                             R20 2 1
      162 GETUPVAL                         R21 2
      163 GETTABLEKS                       R21 R21 K9 ["useEventCallback"]
      165 NEWCLOSURE                       R22 P9
      166 CAPTURE                          VAL R16
      167 CAPTURE                          VAL R0
      168 CAPTURE                          VAL R15
      169 CAPTURE                          VAL R6
      170 CALL                             R21 1 1
      171 GETUPVAL                         R22 2
      172 GETTABLEKS                       R22 R22 K9 ["useEventCallback"]
      174 NEWCLOSURE                       R23 P10
      175 CAPTURE                          VAL R10
      176 CAPTURE                          VAL R2
      177 CAPTURE                          VAL R1
      178 CAPTURE                          VAL R12
      179 CAPTURE                          VAL R9
      180 CAPTURE                          VAL R11
      181 CAPTURE                          UPVAL U3
      182 CAPTURE                          VAL R8
      183 CAPTURE                          VAL R6
      184 CAPTURE                          VAL R21
      185 CALL                             R22 1 1
      186 DUPTABLE                         R23 K20 [{"draft", "isSaving", "saveError", "canSave", "onCaptureChanged", "onCaptureRemoved", "findCapture", "onTextChanged", "onSave", "onCancel"}]
      187 SETTABLEKS                       R2 R23 K10 ["draft"]
      189 SETTABLEKS                       R7 R23 K11 ["isSaving"]
      191 SETTABLEKS                       R5 R23 K12 ["saveError"]
      193 SETTABLEKS                       R12 R23 K13 ["canSave"]
      195 SETTABLEKS                       R17 R23 K14 ["onCaptureChanged"]
      197 SETTABLEKS                       R18 R23 K15 ["onCaptureRemoved"]
      199 SETTABLEKS                       R19 R23 K16 ["findCapture"]
      201 SETTABLEKS                       R20 R23 K17 ["onTextChanged"]
      203 SETTABLEKS                       R22 R23 K18 ["onSave"]
      205 SETTABLEKS                       R21 R23 K19 ["onCancel"]
      207 RETURN                           R23 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Annotations"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["ReactUtils"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Notes"]
       31 GETTABLEKS                       R5 R5 K14 ["NoteDraft"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K13 ["Notes"]
       38 GETTABLEKS                       R6 R6 K15 ["Types"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K16 ["Tools"]
       45 GETTABLEKS                       R7 R7 K15 ["Types"]
       47 CALL                             R6 1 1
       48 DUPCLOSURE                       R7 K17 [PROTO_0]
       49 DUPCLOSURE                       R8 K18 [PROTO_1]
       50 DUPCLOSURE                       R9 K19 [PROTO_16]
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R3
       54 CAPTURE                          VAL R0
       55 RETURN                           R9 1
