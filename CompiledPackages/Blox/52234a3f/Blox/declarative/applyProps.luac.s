PROTO_0:
        0 JUMPIFNOTEQKS                    R0 K0 ["Tags"] ; [+3]
        2 LOADK                            R1 K1 ["tags"]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKS                    R0 K2 ["ref"] ; [+3]
        6 LOADK                            R1 K2 ["ref"]
        7 RETURN                           R1 1
        8 JUMPIFNOTEQKS                    R0 K3 ["Text"] ; [+3]
       10 LOADK                            R1 K4 ["text"]
       11 RETURN                           R1 1
       12 LOADN                            R3 1
       13 LOADN                            R4 1
       14 FASTCALL3                        STRING_SUB R0 R3 R4
       16 MOVE                             R2 R0
       17 GETIMPORT                        R1 K7 [string.sub]
       19 CALL                             R1 3 1
       20 JUMPIFNOTEQKS                    R1 K8 ["@"] ; [+3]
       22 LOADK                            R1 K9 ["attr"]
       23 RETURN                           R1 1
       24 GETIMPORT                        R1 K11 [string.match]
       26 MOVE                             R2 R0
       27 LOADK                            R3 K12 ["^On(%u[%w_]*)$"]
       28 CALL                             R1 2 1
       29 JUMPIFNOT                        R1 ; [+4]
       30 GETUPVAL                         R2 0
       31 SETTABLE                         R1 R2 R0
       32 LOADK                            R2 K13 ["event"]
       33 RETURN                           R2 1
       34 LOADK                            R2 K14 ["plain"]
       35 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+38]
        4 JUMPIFNOTEQKS                    R0 K0 ["Tags"] ; [+3]
        6 LOADK                            R1 K1 ["tags"]
        7 JUMP                             ; [+31]
        8 JUMPIFNOTEQKS                    R0 K2 ["ref"] ; [+3]
       10 LOADK                            R1 K2 ["ref"]
       11 JUMP                             ; [+27]
       12 JUMPIFNOTEQKS                    R0 K3 ["Text"] ; [+3]
       14 LOADK                            R1 K4 ["text"]
       15 JUMP                             ; [+23]
       16 LOADN                            R4 1
       17 LOADN                            R5 1
       18 FASTCALL3                        STRING_SUB R0 R4 R5
       20 MOVE                             R3 R0
       21 GETIMPORT                        R2 K7 [string.sub]
       23 CALL                             R2 3 1
       24 JUMPIFNOTEQKS                    R2 K8 ["@"] ; [+3]
       26 LOADK                            R1 K9 ["attr"]
       27 JUMP                             ; [+11]
       28 GETIMPORT                        R2 K11 [string.match]
       30 MOVE                             R3 R0
       31 LOADK                            R4 K12 ["^On(%u[%w_]*)$"]
       32 CALL                             R2 2 1
       33 JUMPIFNOT                        R2 ; [+4]
       34 GETUPVAL                         R3 1
       35 SETTABLE                         R2 R3 R0
       36 LOADK                            R1 K13 ["event"]
       37 JUMP                             ; [+1]
       38 LOADK                            R1 K14 ["plain"]
       39 GETUPVAL                         R2 0
       40 SETTABLE                         R1 R2 R0
       41 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [string.split]
        2 MOVE                             R3 R1
        3 LOADK                            R4 K3 [" "]
        4 CALL                             R2 2 3
        5 FORGPREP                         R2
        6 MOVE                             R9 R6
        7 NAMECALL                         R7 R0 K4 ["AddTag"]
        9 CALL                             R7 2 0
       10 FORGLOOP                         R2 2 ; [-5]
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 FASTCALL1                        TYPE R1 ; [+3]
        4 MOVE                             R3 R1
        5 GETIMPORT                        R2 K1 [type]
        7 CALL                             R2 1 1
        8 JUMPIFEQKS                       R2 K2 ["string"] ; [+2]
       10 LOADNIL                          R1
       11 GETUPVAL                         R2 1
       12 JUMPIFNOTEQ                      R1 R2 ; [+2]
       14 RETURN                           R0 0
       15 SETUPVAL                         R1 1
       16 GETUPVAL                         R2 2
       17 LOADNIL                          R3
       18 LOADNIL                          R4
       19 FORGPREP                         R2
       20 GETUPVAL                         R7 3
       21 MOVE                             R9 R6
       22 NAMECALL                         R7 R7 K3 ["RemoveTag"]
       24 CALL                             R7 2 0
       25 FORGLOOP                         R2 2 ; [-6]
       27 JUMPIFEQKNIL                     R1 ; [+19]
       29 GETIMPORT                        R2 K5 [string.split]
       31 MOVE                             R3 R1
       32 LOADK                            R4 K6 [" "]
       33 CALL                             R2 2 1
       34 SETUPVAL                         R2 2
       35 GETUPVAL                         R2 2
       36 LOADNIL                          R3
       37 LOADNIL                          R4
       38 FORGPREP                         R2
       39 GETUPVAL                         R7 3
       40 MOVE                             R9 R6
       41 NAMECALL                         R7 R7 K7 ["AddTag"]
       43 CALL                             R7 2 0
       44 FORGLOOP                         R2 2 ; [-6]
       46 RETURN                           R0 0
       47 NEWTABLE                         R2 0 0
       49 SETUPVAL                         R2 2
       50 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADB                            R2 0
        4 JUMPIFEQKNIL                     R1 ; [+5]
        6 JUMPIFNOTEQKB                    R1 FALSE ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 GETUPVAL                         R3 1
       11 JUMPIFNOTEQ                      R2 R3 ; [+2]
       13 RETURN                           R0 0
       14 SETUPVAL                         R2 1
       15 JUMPIFNOT                        R2 ; [+12]
       16 GETUPVAL                         R3 2
       17 LOADNIL                          R4
       18 LOADNIL                          R5
       19 FORGPREP                         R3
       20 GETUPVAL                         R8 3
       21 MOVE                             R10 R7
       22 NAMECALL                         R8 R8 K0 ["AddTag"]
       24 CALL                             R8 2 0
       25 FORGLOOP                         R3 2 ; [-6]
       27 RETURN                           R0 0
       28 GETUPVAL                         R3 2
       29 LOADNIL                          R4
       30 LOADNIL                          R5
       31 FORGPREP                         R3
       32 GETUPVAL                         R8 3
       33 MOVE                             R10 R7
       34 NAMECALL                         R8 R8 K1 ["RemoveTag"]
       36 CALL                             R8 2 0
       37 FORGLOOP                         R3 2 ; [-6]
       39 RETURN                           R0 0

PROTO_5:
        0 FASTCALL1                        TYPE R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+14]
        7 GETIMPORT                        R2 K4 [string.split]
        9 MOVE                             R3 R1
       10 LOADK                            R4 K5 [" "]
       11 CALL                             R2 2 3
       12 FORGPREP                         R2
       13 MOVE                             R9 R6
       14 NAMECALL                         R7 R0 K6 ["AddTag"]
       16 CALL                             R7 2 0
       17 FORGLOOP                         R2 2 ; [-5]
       19 RETURN                           R0 0
       20 FASTCALL1                        TYPE R1 ; [+3]
       21 MOVE                             R3 R1
       22 GETIMPORT                        R2 K1 [type]
       24 CALL                             R2 1 1
       25 JUMPIFEQKS                       R2 K7 ["table"] ; [+15]
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K8 ["warn"]
       30 LOADK                            R3 K9 ["Blox: Tags expected a string or table, got %*"]
       31 FASTCALL1                        TYPEOF R1 ; [+3]
       32 MOVE                             R6 R1
       33 GETIMPORT                        R5 K11 [typeof]
       35 CALL                             R5 1 1
       36 NAMECALL                         R3 R3 K12 ["format"]
       38 CALL                             R3 2 1
       39 CALL                             R2 1 0
       40 RETURN                           R0 0
       41 MOVE                             R2 R1
       42 LOADNIL                          R3
       43 LOADNIL                          R4
       44 FORGPREP                         R2
       45 FASTCALL1                        TYPE R5 ; [+3]
       46 MOVE                             R8 R5
       47 GETIMPORT                        R7 K1 [type]
       49 CALL                             R7 1 1
       50 JUMPIFNOTEQKS                    R7 K13 ["number"] ; [+58]
       52 FASTCALL1                        TYPE R6 ; [+3]
       53 MOVE                             R8 R6
       54 GETIMPORT                        R7 K1 [type]
       56 CALL                             R7 1 1
       57 JUMPIFNOTEQKS                    R7 K2 ["string"] ; [+14]
       59 GETIMPORT                        R7 K4 [string.split]
       61 MOVE                             R8 R6
       62 LOADK                            R9 K5 [" "]
       63 CALL                             R7 2 3
       64 FORGPREP                         R7
       65 MOVE                             R14 R11
       66 NAMECALL                         R12 R0 K6 ["AddTag"]
       68 CALL                             R12 2 0
       69 FORGLOOP                         R7 2 ; [-5]
       71 JUMP                             ; [+80]
       72 FASTCALL1                        TYPE R6 ; [+3]
       73 MOVE                             R8 R6
       74 GETIMPORT                        R7 K1 [type]
       76 CALL                             R7 1 1
       77 JUMPIFNOTEQKS                    R7 K14 ["function"] ; [+16]
       79 NEWTABLE                         R7 0 0
       81 LOADNIL                          R8
       82 GETUPVAL                         R9 1
       83 GETTABLEKS                       R9 R9 K15 ["effect"]
       85 NEWCLOSURE                       R10 P0
       86 CAPTURE                          VAL R6
       87 CAPTURE                          REF R8
       88 CAPTURE                          REF R7
       89 CAPTURE                          VAL R0
       90 LOADK                            R11 K16 ["tags"]
       91 CALL                             R9 2 0
       92 CLOSEUPVALS                      R7
       93 JUMP                             ; [+58]
       94 GETUPVAL                         R7 0
       95 GETTABLEKS                       R7 R7 K8 ["warn"]
       97 LOADK                            R8 K17 ["Blox: Tags entry %* expected a string or getter, got %*"]
       98 MOVE                             R10 R5
       99 FASTCALL1                        TYPEOF R6 ; [+3]
      100 MOVE                             R12 R6
      101 GETIMPORT                        R11 K11 [typeof]
      103 CALL                             R11 1 1
      104 NAMECALL                         R8 R8 K12 ["format"]
      106 CALL                             R8 3 1
      107 CALL                             R7 1 0
      108 JUMP                             ; [+43]
      109 FASTCALL1                        TYPE R6 ; [+3]
      110 MOVE                             R8 R6
      111 GETIMPORT                        R7 K1 [type]
      113 CALL                             R7 1 1
      114 JUMPIFNOTEQKS                    R7 K14 ["function"] ; [+23]
      116 GETIMPORT                        R7 K4 [string.split]
      118 MOVE                             R8 R5
      119 LOADK                            R9 K5 [" "]
      120 CALL                             R7 2 1
      121 LOADNIL                          R8
      122 GETUPVAL                         R9 1
      123 GETTABLEKS                       R9 R9 K15 ["effect"]
      125 NEWCLOSURE                       R10 P1
      126 CAPTURE                          VAL R6
      127 CAPTURE                          REF R8
      128 CAPTURE                          VAL R7
      129 CAPTURE                          VAL R0
      130 LOADK                            R11 K18 ["tags: %*"]
      131 MOVE                             R13 R5
      132 NAMECALL                         R11 R11 K12 ["format"]
      134 CALL                             R11 2 1
      135 CALL                             R9 2 0
      136 CLOSEUPVALS                      R8
      137 JUMP                             ; [+14]
      138 JUMPIFNOTEQKB                    R6 TRUE ; [+13]
      140 GETIMPORT                        R7 K4 [string.split]
      142 MOVE                             R8 R5
      143 LOADK                            R9 K5 [" "]
      144 CALL                             R7 2 3
      145 FORGPREP                         R7
      146 MOVE                             R14 R11
      147 NAMECALL                         R12 R0 K6 ["AddTag"]
      149 CALL                             R12 2 0
      150 FORGLOOP                         R7 2 ; [-5]
      152 FORGLOOP                         R2 2 ; [-108]
      154 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOTEQKNIL                  R2 ; [+7]
        2 MOVE                             R5 R1
        3 LOADNIL                          R6
        4 NAMECALL                         R3 R0 K0 ["SetAttribute"]
        6 CALL                             R3 3 0
        7 RETURN                           R0 0
        8 MOVE                             R5 R1
        9 MOVE                             R6 R2
       10 NAMECALL                         R3 R0 K0 ["SetAttribute"]
       12 CALL                             R3 3 0
       13 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 SETTABLE                         R3 R1 R2
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 CALL                             R3 1 -1
        4 FASTCALL                         TOSTRING ; [+2]
        5 GETIMPORT                        R2 K1 [tostring]
        7 CALL                             R2 -1 1
        8 SETTABLEKS                       R2 R1 K2 ["Text"]
       10 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKNIL                  R3 ; [+7]
        7 MOVE                             R6 R2
        8 LOADNIL                          R7
        9 NAMECALL                         R4 R1 K0 ["SetAttribute"]
       11 CALL                             R4 3 0
       12 RETURN                           R0 0
       13 MOVE                             R6 R2
       14 MOVE                             R7 R3
       15 NAMECALL                         R4 R1 K0 ["SetAttribute"]
       17 CALL                             R4 3 0
       18 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R1
        2 JUMPIFNOTEQKNIL                  R3 ; [+38]
        4 JUMPIFNOTEQKS                    R1 K0 ["Tags"] ; [+3]
        6 LOADK                            R3 K1 ["tags"]
        7 JUMP                             ; [+31]
        8 JUMPIFNOTEQKS                    R1 K2 ["ref"] ; [+3]
       10 LOADK                            R3 K2 ["ref"]
       11 JUMP                             ; [+27]
       12 JUMPIFNOTEQKS                    R1 K3 ["Text"] ; [+3]
       14 LOADK                            R3 K4 ["text"]
       15 JUMP                             ; [+23]
       16 LOADN                            R6 1
       17 LOADN                            R7 1
       18 FASTCALL3                        STRING_SUB R1 R6 R7
       20 MOVE                             R5 R1
       21 GETIMPORT                        R4 K7 [string.sub]
       23 CALL                             R4 3 1
       24 JUMPIFNOTEQKS                    R4 K8 ["@"] ; [+3]
       26 LOADK                            R3 K9 ["attr"]
       27 JUMP                             ; [+11]
       28 GETIMPORT                        R4 K11 [string.match]
       30 MOVE                             R5 R1
       31 LOADK                            R6 K12 ["^On(%u[%w_]*)$"]
       32 CALL                             R4 2 1
       33 JUMPIFNOT                        R4 ; [+4]
       34 GETUPVAL                         R5 1
       35 SETTABLE                         R4 R5 R1
       36 LOADK                            R3 K13 ["event"]
       37 JUMP                             ; [+1]
       38 LOADK                            R3 K14 ["plain"]
       39 GETUPVAL                         R4 0
       40 SETTABLE                         R3 R4 R1
       41 JUMPIFNOTEQKS                    R3 K14 ["plain"] ; [+20]
       43 FASTCALL1                        TYPE R2 ; [+3]
       44 MOVE                             R5 R2
       45 GETIMPORT                        R4 K16 [type]
       47 CALL                             R4 1 1
       48 JUMPIFNOTEQKS                    R4 K17 ["function"] ; [+11]
       50 GETUPVAL                         R4 2
       51 GETTABLEKS                       R4 R4 K18 ["effect"]
       53 NEWCLOSURE                       R5 P0
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R2
       57 MOVE                             R6 R1
       58 CALL                             R4 2 0
       59 RETURN                           R0 0
       60 SETTABLE                         R2 R0 R1
       61 RETURN                           R0 0
       62 JUMPIFNOTEQKS                    R3 K4 ["text"] ; [+25]
       64 FASTCALL1                        TYPE R2 ; [+3]
       65 MOVE                             R5 R2
       66 GETIMPORT                        R4 K16 [type]
       68 CALL                             R4 1 1
       69 JUMPIFNOTEQKS                    R4 K17 ["function"] ; [+10]
       71 GETUPVAL                         R4 2
       72 GETTABLEKS                       R4 R4 K18 ["effect"]
       74 NEWCLOSURE                       R5 P1
       75 CAPTURE                          VAL R0
       76 CAPTURE                          VAL R2
       77 LOADK                            R6 K3 ["Text"]
       78 CALL                             R4 2 0
       79 RETURN                           R0 0
       80 FASTCALL1                        TOSTRING R2 ; [+3]
       81 MOVE                             R5 R2
       82 GETIMPORT                        R4 K20 [tostring]
       84 CALL                             R4 1 1
       85 SETTABLEKS                       R4 R0 K3 ["Text"]
       87 RETURN                           R0 0
       88 JUMPIFNOTEQKS                    R3 K13 ["event"] ; [+32]
       90 FASTCALL1                        TYPE R2 ; [+3]
       91 MOVE                             R5 R2
       92 GETIMPORT                        R4 K16 [type]
       94 CALL                             R4 1 1
       95 JUMPIFEQKS                       R4 K17 ["function"] ; [+11]
       97 GETUPVAL                         R4 3
       98 GETTABLEKS                       R4 R4 K21 ["warn"]
      100 LOADK                            R5 K22 ["Blox: Event handler for '%*' is not a function"]
      101 MOVE                             R7 R1
      102 NAMECALL                         R5 R5 K23 ["format"]
      104 CALL                             R5 2 1
      105 CALL                             R4 1 0
      106 RETURN                           R0 0
      107 GETUPVAL                         R6 1
      108 GETTABLE                         R5 R6 R1
      109 GETTABLE                         R4 R0 R5
      110 MOVE                             R6 R2
      111 NAMECALL                         R4 R4 K24 ["Connect"]
      113 CALL                             R4 2 1
      114 GETUPVAL                         R5 2
      115 GETTABLEKS                       R5 R5 K25 ["addDisposer"]
      117 NEWCLOSURE                       R6 P2
      118 CAPTURE                          VAL R4
      119 CALL                             R5 1 0
      120 RETURN                           R0 0
      121 JUMPIFNOTEQKS                    R3 K1 ["tags"] ; [+6]
      123 GETUPVAL                         R4 4
      124 MOVE                             R5 R0
      125 MOVE                             R6 R2
      126 CALL                             R4 2 0
      127 RETURN                           R0 0
      128 JUMPIFNOTEQKS                    R3 K9 ["attr"] ; [+39]
      130 FASTCALL2K                       STRING_SUB R1 K26 ; [+5]
      132 MOVE                             R5 R1
      133 LOADK                            R6 K26 [2]
      134 GETIMPORT                        R4 K7 [string.sub]
      136 CALL                             R4 2 1
      137 FASTCALL1                        TYPE R2 ; [+3]
      138 MOVE                             R6 R2
      139 GETIMPORT                        R5 K16 [type]
      141 CALL                             R5 1 1
      142 JUMPIFNOTEQKS                    R5 K17 ["function"] ; [+11]
      144 GETUPVAL                         R5 2
      145 GETTABLEKS                       R5 R5 K18 ["effect"]
      147 NEWCLOSURE                       R6 P3
      148 CAPTURE                          VAL R0
      149 CAPTURE                          VAL R4
      150 CAPTURE                          VAL R2
      151 MOVE                             R7 R1
      152 CALL                             R5 2 0
      153 RETURN                           R0 0
      154 JUMPIFNOTEQKNIL                  R2 ; [+7]
      156 MOVE                             R7 R4
      157 LOADNIL                          R8
      158 NAMECALL                         R5 R0 K27 ["SetAttribute"]
      160 CALL                             R5 3 0
      161 RETURN                           R0 0
      162 MOVE                             R7 R4
      163 MOVE                             R8 R2
      164 NAMECALL                         R5 R0 K27 ["SetAttribute"]
      166 CALL                             R5 3 0
      167 RETURN                           R0 0
      168 JUMPIFNOTEQKS                    R3 K2 ["ref"] ; [+7]
      170 GETUPVAL                         R4 5
      171 GETTABLEKS                       R4 R4 K28 ["setRef"]
      173 MOVE                             R5 R2
      174 MOVE                             R6 R0
      175 CALL                             R4 2 0
      176 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["runtime"]
       11 GETTABLEKS                       R2 R2 K6 ["Api"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K7 ["Debug"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K4 [require]
       21 GETIMPORT                        R4 K1 [script]
       23 GETTABLEKS                       R4 R4 K2 ["Parent"]
       25 GETTABLEKS                       R4 R4 K8 ["Env"]
       27 CALL                             R3 1 1
       28 NEWTABLE                         R4 0 0
       30 NEWTABLE                         R5 0 0
       32 DUPCLOSURE                       R6 K9 [PROTO_0]
       33 CAPTURE                          VAL R5
       34 DUPCLOSURE                       R7 K10 [PROTO_1]
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R5
       37 DUPCLOSURE                       R8 K11 [PROTO_2]
       38 DUPCLOSURE                       R9 K12 [PROTO_5]
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R3
       41 DUPCLOSURE                       R10 K13 [PROTO_6]
       42 DUPCLOSURE                       R11 K14 [PROTO_11]
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R9
       48 CAPTURE                          VAL R1
       49 DUPTABLE                         R12 K17 [{"applyProp", "kindOf"}]
       50 SETTABLEKS                       R11 R12 K15 ["applyProp"]
       52 SETTABLEKS                       R7 R12 K16 ["kindOf"]
       54 RETURN                           R12 1
