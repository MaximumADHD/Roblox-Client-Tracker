PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["CopyToClipboard"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["text"]
        2 GETTABLEKS                       R4 R1 K0 ["text"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["id"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+2]
        8 RETURN                           R5 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADNIL                          R1
       12 RETURN                           R1 1

PROTO_3:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["getFFlagDebugFlagEditorLogging"]
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+3]
        6 MOVE                             R1 R0
        7 GETVARARGS                       R2 -1
        8 CALL                             R1 -1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["id"]
        2 JUMPIF                           R1 ; [+5]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["GetFlagId"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 RETURN                           R1 1

PROTO_5:
        0 GETIMPORT                        R1 K2 [string.lower]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 CALL                             R1 1 1
        8 DUPTABLE                         R2 K7 [{"text", "number"}]
        9 SETTABLEKS                       R1 R2 K5 ["text"]
       11 FASTCALL1                        TONUMBER R1 ; [+3]
       12 MOVE                             R4 R1
       13 GETIMPORT                        R3 K9 [tonumber]
       15 CALL                             R3 1 1
       16 SETTABLEKS                       R3 R2 K6 ["number"]
       18 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["sortKeys"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Name"]
        6 GETTABLE                         R1 R2 R3
        7 GETTABLEKS                       R1 R1 K2 ["text"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K0 ["sortKeys"]
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K1 ["Name"]
       15 GETTABLE                         R2 R3 R4
       16 GETTABLEKS                       R2 R2 K2 ["text"]
       18 JUMPIFLT                         R1 R2 ; [+2]
       20 LOADB                            R0 0 +1
       21 LOADB                            R0 1
       22 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["Override"]
        3 JUMPIFNOTEQ                      R2 R6 ; [+5]
        5 GETTABLEKS                       R6 R0 K1 ["id"]
        7 GETTABLE                         R5 R3 R6
        8 JUMP                             ; [+3]
        9 GETTABLEKS                       R6 R0 K2 ["sortKeys"]
       11 GETTABLE                         R5 R6 R2
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K0 ["Override"]
       15 JUMPIFNOTEQ                      R2 R7 ; [+5]
       17 GETTABLEKS                       R7 R1 K1 ["id"]
       19 GETTABLE                         R6 R3 R7
       20 JUMP                             ; [+3]
       21 GETTABLEKS                       R7 R1 K2 ["sortKeys"]
       23 GETTABLE                         R6 R7 R2
       24 NEWCLOSURE                       R7 P0
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R1
       28 JUMPIFEQKNIL                     R5 ; [+3]
       30 JUMPIFNOTEQKNIL                  R6 ; [+31]
       32 JUMPIFNOTEQKNIL                  R5 ; [+24]
       34 JUMPIFNOTEQKNIL                  R6 ; [+22]
       36 GETTABLEKS                       R10 R0 K2 ["sortKeys"]
       38 GETUPVAL                         R11 0
       39 GETTABLEKS                       R11 R11 K3 ["Name"]
       41 GETTABLE                         R9 R10 R11
       42 GETTABLEKS                       R9 R9 K4 ["text"]
       44 GETTABLEKS                       R11 R1 K2 ["sortKeys"]
       46 GETUPVAL                         R12 0
       47 GETTABLEKS                       R12 R12 K3 ["Name"]
       49 GETTABLE                         R10 R11 R12
       50 GETTABLEKS                       R10 R10 K4 ["text"]
       52 JUMPIFLT                         R9 R10 ; [+2]
       54 LOADB                            R8 0 +1
       55 LOADB                            R8 1
       56 RETURN                           R8 1
       57 JUMPIFNOTEQKNIL                  R5 ; [+2]
       59 LOADB                            R8 0 +1
       60 LOADB                            R8 1
       61 RETURN                           R8 1
       62 GETTABLEKS                       R9 R5 K5 ["number"]
       64 JUMPIFNOTEQKNIL                  R9 ; [+2]
       66 LOADB                            R8 0 +1
       67 LOADB                            R8 1
       68 GETTABLEKS                       R10 R6 K5 ["number"]
       70 JUMPIFNOTEQKNIL                  R10 ; [+2]
       72 LOADB                            R9 0 +1
       73 LOADB                            R9 1
       74 JUMPIFEQ                         R8 R9 ; [+8]
       76 GETTABLEKS                       R9 R5 K5 ["number"]
       78 JUMPIFNOTEQKNIL                  R9 ; [+2]
       80 LOADB                            R8 0 +1
       81 LOADB                            R8 1
       82 RETURN                           R8 1
       83 GETTABLEKS                       R8 R5 K5 ["number"]
       85 JUMPIFEQKNIL                     R8 ; [+51]
       87 GETTABLEKS                       R8 R6 K5 ["number"]
       89 JUMPIFEQKNIL                     R8 ; [+47]
       91 GETTABLEKS                       R8 R5 K5 ["number"]
       93 GETTABLEKS                       R9 R6 K5 ["number"]
       95 JUMPIFNOTEQ                      R8 R9 ; [+22]
       97 GETTABLEKS                       R10 R0 K2 ["sortKeys"]
       99 GETUPVAL                         R11 0
      100 GETTABLEKS                       R11 R11 K3 ["Name"]
      102 GETTABLE                         R9 R10 R11
      103 GETTABLEKS                       R9 R9 K4 ["text"]
      105 GETTABLEKS                       R11 R1 K2 ["sortKeys"]
      107 GETUPVAL                         R12 0
      108 GETTABLEKS                       R12 R12 K3 ["Name"]
      110 GETTABLE                         R10 R11 R12
      111 GETTABLEKS                       R10 R10 K4 ["text"]
      113 JUMPIFLT                         R9 R10 ; [+2]
      115 LOADB                            R8 0 +1
      116 LOADB                            R8 1
      117 RETURN                           R8 1
      118 JUMPIFNOT                        R4 ; [+9]
      119 GETTABLEKS                       R9 R5 K5 ["number"]
      121 GETTABLEKS                       R10 R6 K5 ["number"]
      123 JUMPIFLT                         R10 R9 ; [+2]
      125 LOADB                            R8 0 +1
      126 LOADB                            R8 1
      127 RETURN                           R8 1
      128 GETTABLEKS                       R9 R5 K5 ["number"]
      130 GETTABLEKS                       R10 R6 K5 ["number"]
      132 JUMPIFLT                         R9 R10 ; [+2]
      134 LOADB                            R8 0 +1
      135 LOADB                            R8 1
      136 RETURN                           R8 1
      137 GETTABLEKS                       R8 R5 K4 ["text"]
      139 GETTABLEKS                       R9 R6 K4 ["text"]
      141 JUMPIFNOTEQ                      R8 R9 ; [+22]
      143 GETTABLEKS                       R10 R0 K2 ["sortKeys"]
      145 GETUPVAL                         R11 0
      146 GETTABLEKS                       R11 R11 K3 ["Name"]
      148 GETTABLE                         R9 R10 R11
      149 GETTABLEKS                       R9 R9 K4 ["text"]
      151 GETTABLEKS                       R11 R1 K2 ["sortKeys"]
      153 GETUPVAL                         R12 0
      154 GETTABLEKS                       R12 R12 K3 ["Name"]
      156 GETTABLE                         R10 R11 R12
      157 GETTABLEKS                       R10 R10 K4 ["text"]
      159 JUMPIFLT                         R9 R10 ; [+2]
      161 LOADB                            R8 0 +1
      162 LOADB                            R8 1
      163 RETURN                           R8 1
      164 JUMPIFNOT                        R4 ; [+9]
      165 GETTABLEKS                       R9 R5 K4 ["text"]
      167 GETTABLEKS                       R10 R6 K4 ["text"]
      169 JUMPIFLT                         R10 R9 ; [+2]
      171 LOADB                            R8 0 +1
      172 LOADB                            R8 1
      173 RETURN                           R8 1
      174 GETTABLEKS                       R9 R5 K4 ["text"]
      176 GETTABLEKS                       R10 R6 K4 ["text"]
      178 JUMPIFLT                         R9 R10 ; [+2]
      180 LOADB                            R8 0 +1
      181 LOADB                            R8 1
      182 RETURN                           R8 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["column"]
        3 JUMPIFNOTEQ                      R1 R0 ; [+9]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["direction"]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K2 ["Neutral"]
       11 JUMPIFNOTEQ                      R1 R2 ; [+12]
       13 GETUPVAL                         R1 2
       14 DUPTABLE                         R2 K3 [{"column", "direction"}]
       15 SETTABLEKS                       R0 R2 K0 ["column"]
       17 GETUPVAL                         R3 1
       18 GETTABLEKS                       R3 R3 K4 ["Ascending"]
       20 SETTABLEKS                       R3 R2 K1 ["direction"]
       22 CALL                             R1 1 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K1 ["direction"]
       27 GETUPVAL                         R2 1
       28 GETTABLEKS                       R2 R2 K4 ["Ascending"]
       30 JUMPIFNOTEQ                      R1 R2 ; [+12]
       32 GETUPVAL                         R1 2
       33 DUPTABLE                         R2 K3 [{"column", "direction"}]
       34 SETTABLEKS                       R0 R2 K0 ["column"]
       36 GETUPVAL                         R3 1
       37 GETTABLEKS                       R3 R3 K5 ["Descending"]
       39 SETTABLEKS                       R3 R2 K1 ["direction"]
       41 CALL                             R1 1 0
       42 RETURN                           R0 0
       43 GETUPVAL                         R1 2
       44 DUPTABLE                         R2 K7 [{[1] = , ["direction"]}]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K2 ["Neutral"]
       48 SETTABLEKS                       R3 R2 K1 ["direction"]
       50 CALL                             R1 1 0
       51 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["copyToClipboard"]
        3 JUMPIF                           R2 ; [+3]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["copy"]
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R2
        9 CAPTURE                          VAL R0
       10 FASTPCALL                        pcall 1 ; [+2]
       11 GETIMPORT                        R3 K3 [pcall]
       13 CALL                             R3 1 1
       14 JUMPIF                           R3 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R4 2
       17 DUPTABLE                         R5 K9 [{["title"], ["icon"] = "two-stacked-squares", ["testId"] = "flag-editor-copied-notice"}]
       18 SETTABLEKS                       R1 R5 K4 ["title"]
       20 CALL                             R4 1 0
       21 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETUPVAL                         R5 2
        4 GETTABLEKS                       R5 R5 K0 ["NoticeCopiedName"]
        6 DUPTABLE                         R6 K2 [{"flagId"}]
        7 SETTABLEKS                       R0 R6 K1 ["flagId"]
        9 NAMECALL                         R3 R3 K3 ["FormatByKey"]
       11 CALL                             R3 3 -1
       12 CALL                             R1 -1 0
       13 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K0 ["FormatOverrides"]
        8 NEWTABLE                         R3 1 0
       10 SETTABLE                         R1 R3 R0
       11 LOADB                            R4 1
       12 CALL                             R2 2 1
       13 GETIMPORT                        R4 K2 [next]
       15 MOVE                             R5 R2
       16 CALL                             R4 1 1
       17 JUMPIFNOTEQKNIL                  R4 ; [+3]
       19 LOADK                            R3 K3 ["{}"]
       20 JUMP                             ; [+5]
       21 GETUPVAL                         R3 2
       22 MOVE                             R5 R2
       23 NAMECALL                         R3 R3 K4 ["JSONEncode"]
       25 CALL                             R3 2 1
       26 GETUPVAL                         R4 3
       27 MOVE                             R5 R3
       28 GETUPVAL                         R6 4
       29 GETUPVAL                         R8 5
       30 GETTABLEKS                       R8 R8 K5 ["NoticeCopiedOverride"]
       32 DUPTABLE                         R9 K7 [{"flagId"}]
       33 SETTABLEKS                       R0 R9 K6 ["flagId"]
       35 NAMECALL                         R6 R6 K8 ["FormatByKey"]
       37 CALL                             R6 3 -1
       38 CALL                             R4 -1 0
       39 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FormatOverrides"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 1
        5 CALL                             R0 2 1
        6 GETIMPORT                        R2 K2 [next]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 JUMPIFNOTEQKNIL                  R2 ; [+3]
       12 LOADK                            R1 K3 ["{}"]
       13 JUMP                             ; [+5]
       14 GETUPVAL                         R1 2
       15 MOVE                             R3 R0
       16 NAMECALL                         R1 R1 K4 ["JSONEncode"]
       18 CALL                             R1 2 1
       19 GETUPVAL                         R2 3
       20 MOVE                             R3 R1
       21 GETUPVAL                         R4 4
       22 GETUPVAL                         R6 5
       23 GETTABLEKS                       R6 R6 K5 ["NoticeCopiedAll"]
       25 NAMECALL                         R4 R4 K6 ["FormatByKey"]
       27 CALL                             R4 2 -1
       28 CALL                             R2 -1 0
       29 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["flags"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetFlagId"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_16:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["overrides"]
        5 JUMPIF                           R1 ; [+2]
        6 NEWTABLE                         R1 0 0
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K1 ["ParseFlagName"]
       14 MOVE                             R7 R4
       15 CALL                             R6 1 3
       16 GETUPVAL                         R9 2
       17 GETIMPORT                        R10 K3 [warn]
       19 LOADK                            R11 K4 ["Found override for %* with value %* and type %*"]
       20 MOVE                             R13 R4
       21 FASTCALL1                        TOSTRING R5 ; [+3]
       22 MOVE                             R15 R5
       23 GETIMPORT                        R14 K6 [tostring]
       25 CALL                             R14 1 1
       26 FASTCALL1                        TOSTRING R7 ; [+3]
       27 MOVE                             R16 R7
       28 GETIMPORT                        R15 K6 [tostring]
       30 CALL                             R15 1 1
       31 NAMECALL                         R11 R11 K7 ["format"]
       33 CALL                             R11 4 1
       34 CALL                             R9 2 0
       35 GETUPVAL                         R9 3
       36 GETTABLEKS                       R9 R9 K8 ["find"]
       38 GETUPVAL                         R10 0
       39 GETTABLEKS                       R10 R10 K9 ["flags"]
       41 NEWCLOSURE                       R11 P0
       42 CAPTURE                          UPVAL U1
       43 CAPTURE                          VAL R4
       44 CALL                             R9 2 1
       45 JUMPIF                           R9 ; [+6]
       46 GETUPVAL                         R10 2
       47 GETIMPORT                        R11 K3 [warn]
       49 LOADK                            R12 K10 ["Could not find flag associated with override: "]
       50 MOVE                             R13 R8
       51 CALL                             R10 3 0
       52 DUPTABLE                         R10 K16 [{"valueType", "type", "name", "value", "default"}]
       53 SETTABLEKS                       R7 R10 K11 ["valueType"]
       55 SETTABLEKS                       R6 R10 K12 ["type"]
       57 SETTABLEKS                       R8 R10 K13 ["name"]
       59 SETTABLEKS                       R5 R10 K14 ["value"]
       61 JUMPIFNOT                        R9 ; [+3]
       62 GETTABLEKS                       R11 R9 K15 ["default"]
       64 JUMP                             ; [+1]
       65 LOADNIL                          R11
       66 SETTABLEKS                       R11 R10 K15 ["default"]
       68 SETTABLE                         R10 R0 R4
       69 FORGLOOP                         R1 2 ; [-59]
       71 GETUPVAL                         R1 2
       72 GETIMPORT                        R2 K3 [warn]
       74 LOADK                            R3 K17 ["Setting overrides: "]
       75 MOVE                             R4 R0
       76 CALL                             R1 3 0
       77 GETUPVAL                         R1 4
       78 MOVE                             R2 R0
       79 CALL                             R1 1 0
       80 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["onCancel"]
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K0 ["onCancel"]
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["saveOverrides"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FormatOverrides"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 2
        5 LENGTH                           R3 R2
        6 LOADN                            R4 0
        7 JUMPIFNOTLT                      R4 R3 ; [+26]
        9 GETIMPORT                        R3 K2 [warn]
       11 LOADK                            R4 K3 ["Flag Editor cannot save overrides:\n%*"]
       12 GETIMPORT                        R6 K6 [table.concat]
       14 MOVE                             R7 R2
       15 LOADK                            R8 K7 ["\n"]
       16 CALL                             R6 2 1
       17 NAMECALL                         R4 R4 K8 ["format"]
       19 CALL                             R4 2 1
       20 CALL                             R3 1 0
       21 GETUPVAL                         R3 2
       22 DUPTABLE                         R4 K14 [{["title"], ["icon"] = "circle-x", ["testId"] = "flag-editor-save-notice"}]
       23 GETUPVAL                         R5 3
       24 GETUPVAL                         R7 4
       25 GETTABLEKS                       R7 R7 K15 ["NoticeSaveFailed"]
       27 NAMECALL                         R5 R5 K16 ["FormatByKey"]
       29 CALL                             R5 2 1
       30 SETTABLEKS                       R5 R4 K9 ["title"]
       32 CALL                             R3 1 0
       33 RETURN                           R0 0
       34 NEWCLOSURE                       R4 P0
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R0
       38 FASTPCALL                        pcall 1 ; [+2]
       39 GETIMPORT                        R3 K18 [pcall]
       41 CALL                             R3 1 3
       42 JUMPIFNOT                        R3 ; [+2]
       43 JUMPIFNOTEQKB                    R4 FALSE ; [+20]
       45 JUMPIF                           R3 ; [+5]
       46 GETIMPORT                        R6 K2 [warn]
       48 LOADK                            R7 K19 ["Flag Editor failed to save overrides:"]
       49 MOVE                             R8 R4
       50 CALL                             R6 2 0
       51 GETUPVAL                         R6 2
       52 DUPTABLE                         R7 K14 [{["title"], ["icon"] = "circle-x", ["testId"] = "flag-editor-save-notice"}]
       53 GETUPVAL                         R8 3
       54 GETUPVAL                         R10 4
       55 GETTABLEKS                       R10 R10 K15 ["NoticeSaveFailed"]
       57 NAMECALL                         R8 R8 K16 ["FormatByKey"]
       59 CALL                             R8 2 1
       60 SETTABLEKS                       R8 R7 K9 ["title"]
       62 CALL                             R6 1 0
       63 RETURN                           R0 0
       64 JUMPIFNOT                        R0 ; [+4]
       65 GETUPVAL                         R6 5
       66 GETTABLEKS                       R6 R6 K20 ["onApply"]
       68 JUMP                             ; [+3]
       69 GETUPVAL                         R6 5
       70 GETTABLEKS                       R6 R6 K21 ["onSaved"]
       72 JUMPIFNOT                        R0 ; [+15]
       73 JUMPIFNOTEQKB                    R5 FALSE ; [+14]
       75 GETUPVAL                         R7 2
       76 DUPTABLE                         R8 K14 [{["title"], ["icon"] = "circle-x", ["testId"] = "flag-editor-save-notice"}]
       77 GETUPVAL                         R9 3
       78 GETUPVAL                         R11 4
       79 GETTABLEKS                       R11 R11 K22 ["NoticeApplyRefused"]
       81 NAMECALL                         R9 R9 K16 ["FormatByKey"]
       83 CALL                             R9 2 1
       84 SETTABLEKS                       R9 R8 K9 ["title"]
       86 CALL                             R7 1 0
       87 RETURN                           R0 0
       88 JUMPIFNOT                        R6 ; [+12]
       89 MOVE                             R8 R6
       90 FASTPCALL                        pcall 1 ; [+2]
       91 GETIMPORT                        R7 K18 [pcall]
       93 CALL                             R7 1 2
       94 JUMPIF                           R7 ; [+5]
       95 GETIMPORT                        R9 K2 [warn]
       97 LOADK                            R10 K23 ["Flag Editor callback failed:"]
       98 MOVE                             R11 R8
       99 CALL                             R9 2 0
      100 RETURN                           R0 0
      101 GETUPVAL                         R7 2
      102 DUPTABLE                         R8 K25 [{["title"], ["icon"] = "circle-check", ["testId"] = "flag-editor-save-notice"}]
      103 JUMPIFNOT                        R0 ; [+8]
      104 GETUPVAL                         R9 3
      105 GETUPVAL                         R11 4
      106 GETTABLEKS                       R11 R11 K26 ["NoticeApplied"]
      108 NAMECALL                         R9 R9 K16 ["FormatByKey"]
      110 CALL                             R9 2 1
      111 JUMP                             ; [+7]
      112 GETUPVAL                         R9 3
      113 GETUPVAL                         R11 4
      114 GETTABLEKS                       R11 R11 K27 ["NoticeSaved"]
      116 NAMECALL                         R9 R9 K16 ["FormatByKey"]
      118 CALL                             R9 2 1
      119 SETTABLEKS                       R9 R8 K9 ["title"]
      121 CALL                             R7 1 0
      122 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OpenFFlagOverridesFile"]
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K2 [pcall]
        6 CALL                             R0 1 2
        7 JUMPIF                           R0 ; [+17]
        8 GETIMPORT                        R2 K4 [warn]
       10 LOADK                            R3 K5 ["Flag Editor failed to open the overrides file:"]
       11 MOVE                             R4 R1
       12 CALL                             R2 2 0
       13 GETUPVAL                         R2 1
       14 DUPTABLE                         R3 K11 [{["title"], ["icon"] = "circle-x", ["testId"] = "flag-editor-open-file-notice"}]
       15 GETUPVAL                         R4 2
       16 GETUPVAL                         R6 3
       17 GETTABLEKS                       R6 R6 K12 ["NoticeOpenFileFailed"]
       19 NAMECALL                         R4 R4 K13 ["FormatByKey"]
       21 CALL                             R4 2 1
       22 SETTABLEKS                       R4 R3 K6 ["title"]
       24 CALL                             R2 1 0
       25 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K1 [print]
        3 LOADK                            R3 K2 ["Adding flag override for %* to "]
        4 GETTABLEKS                       R5 R0 K3 ["name"]
        6 NAMECALL                         R3 R3 K4 ["format"]
        8 CALL                             R3 2 1
        9 GETUPVAL                         R4 1
       10 CALL                             R1 3 0
       11 GETTABLEKS                       R1 R0 K5 ["id"]
       13 JUMPIF                           R1 ; [+5]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K6 ["GetFlagId"]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 1
       19 GETTABLEKS                       R2 R0 K3 ["name"]
       21 JUMPIFNOTEQ                      R1 R2 ; [+11]
       23 GETIMPORT                        R2 K8 [warn]
       25 LOADK                            R3 K9 ["Flag type %* cannot be represented as an override"]
       26 GETTABLEKS                       R5 R0 K10 ["type"]
       28 NAMECALL                         R3 R3 K4 ["format"]
       30 CALL                             R3 2 1
       31 CALL                             R2 1 0
       32 RETURN                           R0 0
       33 GETUPVAL                         R4 1
       34 GETTABLE                         R3 R4 R1
       35 JUMPIFNOTEQKNIL                  R3 ; [+2]
       37 LOADB                            R2 0 +1
       38 LOADB                            R2 1
       39 JUMPIF                           R2 ; [+34]
       40 GETUPVAL                         R3 3
       41 GETTABLEKS                       R3 R3 K11 ["Dictionary"]
       43 GETTABLEKS                       R3 R3 K12 ["join"]
       45 GETUPVAL                         R4 1
       46 NEWTABLE                         R5 1 0
       48 DUPTABLE                         R6 K16 [{"name", "type", "default", "value", "valueType"}]
       49 GETTABLEKS                       R7 R0 K3 ["name"]
       51 SETTABLEKS                       R7 R6 K3 ["name"]
       53 GETTABLEKS                       R7 R0 K10 ["type"]
       55 SETTABLEKS                       R7 R6 K10 ["type"]
       57 GETTABLEKS                       R7 R0 K13 ["default"]
       59 SETTABLEKS                       R7 R6 K13 ["default"]
       61 GETTABLEKS                       R7 R0 K13 ["default"]
       63 SETTABLEKS                       R7 R6 K14 ["value"]
       65 GETTABLEKS                       R7 R0 K15 ["valueType"]
       67 SETTABLEKS                       R7 R6 K15 ["valueType"]
       69 SETTABLE                         R6 R5 R1
       70 CALL                             R3 2 1
       71 GETUPVAL                         R4 4
       72 MOVE                             R5 R3
       73 CALL                             R4 1 0
       74 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GetFlagId"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 RETURN                           R1 1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ParseFlagName"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 3
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K1 ["Invalid"]
        8 JUMPIFEQ                         R1 R4 ; [+3]
       10 JUMPIFNOTEQKNIL                  R2 ; [+22]
       12 GETUPVAL                         R5 2
       13 GETTABLE                         R4 R5 R0
       14 JUMPIFEQKNIL                     R4 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R4 3
       18 GETUPVAL                         R5 4
       19 GETTABLEKS                       R5 R5 K2 ["Dictionary"]
       21 GETTABLEKS                       R5 R5 K3 ["join"]
       23 GETUPVAL                         R6 2
       24 NEWTABLE                         R7 1 0
       26 DUPTABLE                         R8 K5 [{"name"}]
       27 SETTABLEKS                       R3 R8 K4 ["name"]
       29 SETTABLE                         R8 R7 R0
       30 CALL                             R5 2 -1
       31 CALL                             R4 -1 0
       32 RETURN                           R0 0
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K6 ["FormatFlagName"]
       36 DUPTABLE                         R5 K11 [{["name"], ["type"], ["valueType"], ["value"] = ""}]
       37 SETTABLEKS                       R3 R5 K4 ["name"]
       39 SETTABLEKS                       R1 R5 K7 ["type"]
       41 SETTABLEKS                       R2 R5 K8 ["valueType"]
       43 CALL                             R4 1 1
       44 GETUPVAL                         R6 2
       45 GETTABLE                         R5 R6 R4
       46 JUMPIFEQKNIL                     R5 ; [+2]
       48 RETURN                           R0 0
       49 GETUPVAL                         R5 5
       50 GETTABLEKS                       R5 R5 K12 ["find"]
       52 GETUPVAL                         R6 6
       53 NEWCLOSURE                       R7 P0
       54 CAPTURE                          UPVAL U0
       55 CAPTURE                          VAL R4
       56 CALL                             R5 2 1
       57 GETUPVAL                         R6 0
       58 GETTABLEKS                       R6 R6 K13 ["BlankOverrideValue"]
       60 MOVE                             R7 R2
       61 CALL                             R6 1 1
       62 GETUPVAL                         R7 3
       63 GETUPVAL                         R8 4
       64 GETTABLEKS                       R8 R8 K2 ["Dictionary"]
       66 GETTABLEKS                       R8 R8 K3 ["join"]
       68 GETUPVAL                         R9 2
       69 NEWTABLE                         R10 1 0
       71 JUMPIFNOT                        R5 ; [+20]
       72 DUPTABLE                         R11 K15 [{"name", "type", "valueType", "default", "value"}]
       73 GETTABLEKS                       R12 R5 K4 ["name"]
       75 SETTABLEKS                       R12 R11 K4 ["name"]
       77 GETTABLEKS                       R12 R5 K7 ["type"]
       79 SETTABLEKS                       R12 R11 K7 ["type"]
       81 GETTABLEKS                       R12 R5 K8 ["valueType"]
       83 SETTABLEKS                       R12 R11 K8 ["valueType"]
       85 GETTABLEKS                       R12 R5 K14 ["default"]
       87 SETTABLEKS                       R12 R11 K14 ["default"]
       89 SETTABLEKS                       R6 R11 K9 ["value"]
       91 JUMP                             ; [+9]
       92 DUPTABLE                         R11 K16 [{"name", "type", "valueType", "value"}]
       93 SETTABLEKS                       R3 R11 K4 ["name"]
       95 SETTABLEKS                       R1 R11 K7 ["type"]
       97 SETTABLEKS                       R2 R11 K8 ["valueType"]
       99 SETTABLEKS                       R6 R11 K9 ["value"]
      101 SETTABLE                         R11 R10 R4
      102 CALL                             R8 2 -1
      103 CALL                             R7 -1 0
      104 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Trim"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K1 [""] ; [+2]
        7 RETURN                           R0 0
        8 NEWTABLE                         R2 0 0
       10 GETUPVAL                         R3 1
       11 LOADNIL                          R4
       12 LOADNIL                          R5
       13 FORGPREP                         R3
       14 GETUPVAL                         R8 0
       15 GETTABLEKS                       R8 R8 K2 ["MatchesSearch"]
       17 GETTABLEKS                       R9 R7 K3 ["name"]
       19 MOVE                             R10 R1
       20 CALL                             R8 2 1
       21 JUMPIF                           R8 ; [+11]
       22 GETUPVAL                         R8 0
       23 GETTABLEKS                       R8 R8 K2 ["MatchesSearch"]
       25 GETUPVAL                         R9 0
       26 GETTABLEKS                       R9 R9 K4 ["GetFlagId"]
       28 MOVE                             R10 R7
       29 CALL                             R9 1 1
       30 MOVE                             R10 R1
       31 CALL                             R8 2 1
       32 JUMPIFNOT                        R8 ; [+7]
       33 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       35 MOVE                             R9 R2
       36 MOVE                             R10 R7
       37 GETIMPORT                        R8 K7 [table.insert]
       39 CALL                             R8 2 0
       40 FORGLOOP                         R3 2 ; [-27]
       42 NEWTABLE                         R3 0 0
       44 GETUPVAL                         R4 1
       45 LOADNIL                          R5
       46 LOADNIL                          R6
       47 FORGPREP                         R4
       48 GETUPVAL                         R9 0
       49 GETTABLEKS                       R9 R9 K4 ["GetFlagId"]
       51 MOVE                             R10 R8
       52 CALL                             R9 1 1
       53 LOADB                            R10 1
       54 SETTABLE                         R10 R3 R9
       55 FORGLOOP                         R4 2 ; [-8]
       57 LOADN                            R4 0
       58 GETUPVAL                         R5 2
       59 LOADNIL                          R6
       60 LOADNIL                          R7
       61 FORGPREP                         R5
       62 GETTABLE                         R10 R3 R8
       63 JUMPIF                           R10 ; [+16]
       64 GETUPVAL                         R10 0
       65 GETTABLEKS                       R10 R10 K2 ["MatchesSearch"]
       67 GETTABLEKS                       R11 R9 K3 ["name"]
       69 MOVE                             R12 R1
       70 CALL                             R10 2 1
       71 JUMPIF                           R10 ; [+7]
       72 GETUPVAL                         R10 0
       73 GETTABLEKS                       R10 R10 K2 ["MatchesSearch"]
       75 MOVE                             R11 R8
       76 MOVE                             R12 R1
       77 CALL                             R10 2 1
       78 JUMPIFNOT                        R10 ; [+1]
       79 ADDK                             R4 R4 K8 [1]
       80 FORGLOOP                         R5 2 ; [-19]
       82 LENGTH                           R5 R2
       83 JUMPIFNOTEQKN                    R5 K8 [1] ; [+7]
       85 JUMPIFNOTEQKN                    R4 K9 [0] ; [+5]
       87 GETUPVAL                         R5 3
       88 GETTABLEN                        R6 R2 1
       89 CALL                             R5 1 0
       90 RETURN                           R0 0
       91 LENGTH                           R5 R2
       92 JUMPIFNOTEQKN                    R5 K9 [0] ; [+6]
       94 JUMPIFNOTEQKN                    R4 K9 [0] ; [+4]
       96 GETUPVAL                         R5 4
       97 MOVE                             R6 R1
       98 CALL                             R5 1 0
       99 RETURN                           R0 0

PROTO_28:
        0 JUMPIFNOT                        R0 ; [+15]
        1 GETTABLEKS                       R2 R0 K0 ["KeyCode"]
        3 GETIMPORT                        R3 K3 [Enum.KeyCode.Return]
        5 JUMPIFEQ                         R2 R3 ; [+7]
        7 GETTABLEKS                       R2 R0 K0 ["KeyCode"]
        9 GETIMPORT                        R3 K5 [Enum.KeyCode.KeypadEnter]
       11 JUMPIFNOTEQ                      R2 R3 ; [+4]
       13 GETUPVAL                         R2 0
       14 MOVE                             R3 R1
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K1 [warn]
        3 LOADK                            R3 K2 ["Removing flag override for %* from "]
        4 GETTABLEKS                       R5 R0 K3 ["name"]
        6 NAMECALL                         R3 R3 K4 ["format"]
        8 CALL                             R3 2 1
        9 GETUPVAL                         R4 1
       10 CALL                             R1 3 0
       11 GETTABLEKS                       R1 R0 K5 ["id"]
       13 JUMPIF                           R1 ; [+5]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K6 ["GetFlagId"]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 1
       19 GETUPVAL                         R4 1
       20 GETTABLE                         R3 R4 R1
       21 JUMPIFNOTEQKNIL                  R3 ; [+2]
       23 LOADB                            R2 0 +1
       24 LOADB                            R2 1
       25 JUMPIFNOT                        R2 ; [+16]
       26 GETUPVAL                         R3 3
       27 GETTABLEKS                       R3 R3 K7 ["Dictionary"]
       29 GETTABLEKS                       R3 R3 K8 ["join"]
       31 GETUPVAL                         R4 1
       32 NEWTABLE                         R5 1 0
       34 GETUPVAL                         R6 3
       35 GETTABLEKS                       R6 R6 K9 ["None"]
       37 SETTABLE                         R6 R5 R1
       38 CALL                             R3 2 1
       39 GETUPVAL                         R4 4
       40 MOVE                             R5 R3
       41 CALL                             R4 1 0
       42 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["Dictionary"]
        7 GETTABLEKS                       R1 R1 K1 ["join"]
        9 GETUPVAL                         R2 2
       10 NEWTABLE                         R3 1 0
       12 GETUPVAL                         R4 3
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K0 ["Dictionary"]
       16 GETTABLEKS                       R5 R5 K1 ["join"]
       18 GETUPVAL                         R6 0
       19 DUPTABLE                         R7 K3 [{"value"}]
       20 SETTABLEKS                       R0 R7 K2 ["value"]
       22 CALL                             R5 2 1
       23 SETTABLE                         R5 R3 R4
       24 CALL                             R1 2 1
       25 GETUPVAL                         R2 4
       26 MOVE                             R3 R1
       27 CALL                             R2 1 0
       28 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["item"]
        3 GETTABLEKS                       R2 R0 K1 ["default"]
        5 JUMPIFNOTEQKNIL                  R2 ; [+7]
        7 NEWTABLE                         R1 1 0
        9 GETUPVAL                         R2 1
       10 LOADK                            R3 K2 ["N/A"]
       11 SETTABLE                         R3 R1 R2
       12 JUMP                             ; [+25]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K3 ["FormatOverrides"]
       16 NEWTABLE                         R2 1 0
       18 GETUPVAL                         R3 1
       19 DUPTABLE                         R4 K8 [{"name", "type", "valueType", "value"}]
       20 GETTABLEKS                       R5 R0 K4 ["name"]
       22 SETTABLEKS                       R5 R4 K4 ["name"]
       24 GETTABLEKS                       R5 R0 K5 ["type"]
       26 SETTABLEKS                       R5 R4 K5 ["type"]
       28 GETTABLEKS                       R5 R0 K6 ["valueType"]
       30 SETTABLEKS                       R5 R4 K6 ["valueType"]
       32 GETTABLEKS                       R5 R0 K1 ["default"]
       34 SETTABLEKS                       R5 R4 K7 ["value"]
       36 SETTABLE                         R4 R2 R3
       37 CALL                             R1 1 1
       38 GETIMPORT                        R3 K10 [next]
       40 MOVE                             R4 R1
       41 CALL                             R3 1 1
       42 JUMPIFNOTEQKNIL                  R3 ; [+3]
       44 LOADK                            R2 K11 ["{}"]
       45 JUMP                             ; [+5]
       46 GETUPVAL                         R2 3
       47 MOVE                             R4 R1
       48 NAMECALL                         R2 R2 K12 ["JSONEncode"]
       50 CALL                             R2 2 1
       51 GETUPVAL                         R3 4
       52 MOVE                             R4 R2
       53 LOADK                            R5 K13 ["Copied %* value to clipboard"]
       54 GETUPVAL                         R7 1
       55 NAMECALL                         R5 R5 K14 ["format"]
       57 CALL                             R5 2 1
       58 CALL                             R3 2 0
       59 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Dictionary"]
        3 GETTABLEKS                       R0 R0 K1 ["join"]
        5 GETUPVAL                         R1 1
        6 NEWTABLE                         R2 1 0
        8 GETUPVAL                         R3 2
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K0 ["Dictionary"]
       12 GETTABLEKS                       R4 R4 K1 ["join"]
       14 GETUPVAL                         R5 3
       15 GETTABLEKS                       R5 R5 K2 ["item"]
       17 DUPTABLE                         R6 K4 [{"value"}]
       18 GETUPVAL                         R7 3
       19 GETTABLEKS                       R7 R7 K2 ["item"]
       21 GETTABLEKS                       R7 R7 K5 ["default"]
       23 SETTABLEKS                       R7 R6 K3 ["value"]
       25 CALL                             R4 2 1
       26 SETTABLE                         R4 R2 R3
       27 CALL                             R0 2 1
       28 GETUPVAL                         R1 4
       29 MOVE                             R2 R0
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["item"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_35:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [tostring]
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 GETTABLEKS                       R8 R7 K2 ["id"]
       11 JUMPIFNOTEQ                      R8 R2 ; [+3]
       13 MOVE                             R1 R7
       14 JUMP                             ; [+3]
       15 FORGLOOP                         R3 2 ; [-7]
       17 LOADNIL                          R1
       18 JUMPIFNOTEQKNIL                  R1 ; [+2]
       20 RETURN                           R0 0
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K3 ["Dictionary"]
       24 GETTABLEKS                       R2 R2 K4 ["join"]
       26 GETUPVAL                         R3 2
       27 DUPTABLE                         R4 K8 [{"type", "valueType", "value"}]
       28 GETTABLEKS                       R5 R1 K5 ["type"]
       30 SETTABLEKS                       R5 R4 K5 ["type"]
       32 GETTABLEKS                       R5 R1 K6 ["valueType"]
       34 SETTABLEKS                       R5 R4 K6 ["valueType"]
       36 GETUPVAL                         R6 2
       37 GETTABLEKS                       R6 R6 K7 ["value"]
       39 JUMPIFNOTEQKNIL                  R6 ; [+8]
       41 GETUPVAL                         R5 3
       42 GETTABLEKS                       R5 R5 K9 ["BlankOverrideValue"]
       44 GETTABLEKS                       R6 R1 K6 ["valueType"]
       46 CALL                             R5 1 1
       47 JUMP                             ; [+3]
       48 GETUPVAL                         R5 2
       49 GETTABLEKS                       R5 R5 K7 ["value"]
       51 SETTABLEKS                       R5 R4 K7 ["value"]
       53 CALL                             R2 2 1
       54 GETUPVAL                         R3 3
       55 GETTABLEKS                       R3 R3 K10 ["GetFlagId"]
       57 MOVE                             R4 R2
       58 CALL                             R3 1 1
       59 GETUPVAL                         R4 4
       60 JUMPIFEQ                         R3 R4 ; [+22]
       62 GETUPVAL                         R5 5
       63 GETTABLE                         R4 R5 R3
       64 JUMPIFEQKNIL                     R4 ; [+18]
       66 GETUPVAL                         R4 6
       67 GETUPVAL                         R5 1
       68 GETTABLEKS                       R5 R5 K3 ["Dictionary"]
       70 GETTABLEKS                       R5 R5 K4 ["join"]
       72 GETUPVAL                         R6 5
       73 NEWTABLE                         R7 1 0
       75 GETUPVAL                         R8 4
       76 GETUPVAL                         R9 1
       77 GETTABLEKS                       R9 R9 K11 ["None"]
       79 SETTABLE                         R9 R7 R8
       80 CALL                             R5 2 -1
       81 CALL                             R4 -1 0
       82 RETURN                           R0 0
       83 GETUPVAL                         R4 6
       84 GETUPVAL                         R5 1
       85 GETTABLEKS                       R5 R5 K3 ["Dictionary"]
       87 GETTABLEKS                       R5 R5 K4 ["join"]
       89 GETUPVAL                         R6 5
       90 NEWTABLE                         R7 2 0
       92 GETUPVAL                         R8 4
       93 GETUPVAL                         R10 4
       94 JUMPIFNOTEQ                      R3 R10 ; [+3]
       96 MOVE                             R9 R2
       97 JUMP                             ; [+3]
       98 GETUPVAL                         R9 1
       99 GETTABLEKS                       R9 R9 K11 ["None"]
      101 SETTABLE                         R9 R7 R8
      102 SETTABLE                         R2 R7 R3
      103 CALL                             R5 2 -1
      104 CALL                             R4 -1 0
      105 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 2
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["item"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_40:
        0 GETTABLEKS                       R2 R0 K0 ["item"]
        2 GETTABLEKS                       R1 R2 K1 ["id"]
        4 JUMPIF                           R1 ; [+6]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["GetFlagId"]
        8 MOVE                             R4 R2
        9 CALL                             R3 1 1
       10 MOVE                             R1 R3
       11 GETUPVAL                         R3 1
       12 GETTABLE                         R2 R3 R1
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R3 0 +1
       16 LOADB                            R3 1
       17 JUMPIFNOT                        R2 ; [+14]
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K3 ["GetOverrideStatus"]
       21 MOVE                             R5 R2
       22 GETTABLEKS                       R7 R0 K0 ["item"]
       24 GETTABLEKS                       R7 R7 K1 ["id"]
       26 JUMPIFEQKNIL                     R7 ; [+2]
       28 LOADB                            R6 0 +1
       29 LOADB                            R6 1
       30 CALL                             R4 2 1
       31 JUMP                             ; [+1]
       32 LOADNIL                          R4
       33 MOVE                             R5 R3
       34 JUMPIFNOT                        R5 ; [+42]
       35 LOADB                            R5 0
       36 GETTABLEKS                       R6 R0 K0 ["item"]
       38 GETTABLEKS                       R6 R6 K4 ["default"]
       40 JUMPIFEQKNIL                     R6 ; [+36]
       42 LOADB                            R5 0
       43 GETUPVAL                         R6 0
       44 GETTABLEKS                       R6 R6 K5 ["DisplayValue"]
       46 GETTABLEKS                       R7 R0 K0 ["item"]
       48 GETTABLEKS                       R7 R7 K6 ["valueType"]
       50 GETTABLEKS                       R8 R2 K7 ["value"]
       52 CALL                             R6 2 1
       53 GETUPVAL                         R7 0
       54 GETTABLEKS                       R7 R7 K5 ["DisplayValue"]
       56 GETTABLEKS                       R8 R0 K0 ["item"]
       58 GETTABLEKS                       R8 R8 K6 ["valueType"]
       60 GETTABLEKS                       R9 R0 K0 ["item"]
       62 GETTABLEKS                       R9 R9 K4 ["default"]
       64 CALL                             R7 2 1
       65 JUMPIFEQ                         R6 R7 ; [+11]
       67 LOADB                            R5 1
       68 JUMPIFEQKNIL                     R4 ; [+8]
       70 GETUPVAL                         R6 2
       71 GETTABLEKS                       R6 R6 K8 ["InvalidValue"]
       73 JUMPIFEQ                         R4 R6 ; [+2]
       75 LOADB                            R5 0 +1
       76 LOADB                            R5 1
       77 NEWCLOSURE                       R6 P0
       78 CAPTURE                          VAL R2
       79 CAPTURE                          UPVAL U3
       80 CAPTURE                          UPVAL U1
       81 CAPTURE                          VAL R1
       82 CAPTURE                          UPVAL U4
       83 GETTABLEKS                       R7 R0 K0 ["item"]
       85 GETTABLEKS                       R7 R7 K9 ["name"]
       87 JUMPIF                           R7 ; [+7]
       88 GETUPVAL                         R7 5
       89 GETUPVAL                         R9 6
       90 GETTABLEKS                       R9 R9 K10 ["RowUnknownName"]
       92 NAMECALL                         R7 R7 K11 ["FormatByKey"]
       94 CALL                             R7 2 1
       95 NEWCLOSURE                       R8 P1
       96 CAPTURE                          UPVAL U7
       97 CAPTURE                          VAL R1
       98 NEWCLOSURE                       R9 P2
       99 CAPTURE                          VAL R0
      100 CAPTURE                          VAL R1
      101 CAPTURE                          UPVAL U0
      102 CAPTURE                          UPVAL U8
      103 CAPTURE                          UPVAL U9
      104 GETUPVAL                         R10 10
      105 GETTABLEKS                       R10 R10 K12 ["createElement"]
      107 GETUPVAL                         R11 11
      108 DUPTABLE                         R12 K20 [{"name", "value", "actions", "type", "status", "valueType", "override", "overrideValue", "onActivated", "LayoutOrder"}]
      109 DUPTABLE                         R13 K23 [{"label", "onSecondaryActivated"}]
      110 SETTABLEKS                       R7 R13 K21 ["label"]
      112 SETTABLEKS                       R8 R13 K22 ["onSecondaryActivated"]
      114 SETTABLEKS                       R13 R12 K9 ["name"]
      116 DUPTABLE                         R13 K23 [{"label", "onSecondaryActivated"}]
      117 GETTABLEKS                       R15 R0 K0 ["item"]
      119 GETTABLEKS                       R15 R15 K4 ["default"]
      121 JUMPIFNOTEQKNIL                  R15 ; [+9]
      123 GETUPVAL                         R14 5
      124 GETUPVAL                         R16 6
      125 GETTABLEKS                       R16 R16 K24 ["RowNoDefault"]
      127 NAMECALL                         R14 R14 K11 ["FormatByKey"]
      129 CALL                             R14 2 1
      130 JUMP                             ; [+12]
      131 GETUPVAL                         R14 0
      132 GETTABLEKS                       R14 R14 K5 ["DisplayValue"]
      134 GETTABLEKS                       R15 R0 K0 ["item"]
      136 GETTABLEKS                       R15 R15 K6 ["valueType"]
      138 GETTABLEKS                       R16 R0 K0 ["item"]
      140 GETTABLEKS                       R16 R16 K4 ["default"]
      142 CALL                             R14 2 1
      143 SETTABLEKS                       R14 R13 K21 ["label"]
      145 SETTABLEKS                       R9 R13 K22 ["onSecondaryActivated"]
      147 SETTABLEKS                       R13 R12 K7 ["value"]
      149 DUPTABLE                         R13 K27 [{"Reset", "Clear"}]
      150 JUMPIFNOT                        R5 ; [+55]
      151 GETUPVAL                         R14 10
      152 GETTABLEKS                       R14 R14 K12 ["createElement"]
      154 GETUPVAL                         R15 12
      155 DUPTABLE                         R16 K32 [{["title"], ["side"], ["align"], ["LayoutOrder"] = 1}]
      156 GETUPVAL                         R17 5
      157 GETUPVAL                         R19 6
      158 GETTABLEKS                       R19 R19 K33 ["RowReset"]
      160 NAMECALL                         R17 R17 K11 ["FormatByKey"]
      162 CALL                             R17 2 1
      163 SETTABLEKS                       R17 R16 K28 ["title"]
      165 GETUPVAL                         R17 13
      166 GETTABLEKS                       R17 R17 K34 ["Bottom"]
      168 SETTABLEKS                       R17 R16 K29 ["side"]
      170 GETUPVAL                         R17 14
      171 GETTABLEKS                       R17 R17 K35 ["Center"]
      173 SETTABLEKS                       R17 R16 K30 ["align"]
      175 DUPTABLE                         R17 K37 [{"Button"}]
      176 GETUPVAL                         R18 10
      177 GETTABLEKS                       R18 R18 K12 ["createElement"]
      179 GETUPVAL                         R19 15
      180 DUPTABLE                         R20 K42 [{["icon"] = "arrow-spin-counter-clockwise", ["size"], ["testId"], ["onActivated"]}]
      181 GETUPVAL                         R21 16
      182 GETTABLEKS                       R21 R21 K43 ["XSmall"]
      184 SETTABLEKS                       R21 R20 K40 ["size"]
      186 LOADK                            R21 K44 ["flag-editor-row-reset-%*"]
      187 MOVE                             R23 R1
      188 NAMECALL                         R21 R21 K45 ["format"]
      190 CALL                             R21 2 1
      191 SETTABLEKS                       R21 R20 K41 ["testId"]
      193 NEWCLOSURE                       R21 P3
      194 CAPTURE                          UPVAL U3
      195 CAPTURE                          UPVAL U1
      196 CAPTURE                          VAL R1
      197 CAPTURE                          VAL R0
      198 CAPTURE                          UPVAL U4
      199 SETTABLEKS                       R21 R20 K18 ["onActivated"]
      201 CALL                             R18 2 1
      202 SETTABLEKS                       R18 R17 K36 ["Button"]
      204 CALL                             R14 3 1
      205 JUMP                             ; [+24]
      206 JUMPIFNOT                        R3 ; [+22]
      207 GETUPVAL                         R14 10
      208 GETTABLEKS                       R14 R14 K12 ["createElement"]
      210 GETUPVAL                         R15 17
      211 DUPTABLE                         R16 K47 [{["Size"], ["LayoutOrder"] = 1}]
      212 GETIMPORT                        R17 K50 [UDim2.fromOffset]
      214 GETUPVAL                         R18 18
      215 GETTABLEKS                       R18 R18 K46 ["Size"]
      217 GETTABLEKS                       R18 R18 K51 ["Size_600"]
      219 GETUPVAL                         R19 18
      220 GETTABLEKS                       R19 R19 K46 ["Size"]
      222 GETTABLEKS                       R19 R19 K51 ["Size_600"]
      224 CALL                             R17 2 1
      225 SETTABLEKS                       R17 R16 K46 ["Size"]
      227 CALL                             R14 2 1
      228 JUMP                             ; [+1]
      229 LOADNIL                          R14
      230 SETTABLEKS                       R14 R13 K25 ["Reset"]
      232 JUMPIFNOT                        R3 ; [+52]
      233 GETUPVAL                         R14 10
      234 GETTABLEKS                       R14 R14 K12 ["createElement"]
      236 GETUPVAL                         R15 12
      237 DUPTABLE                         R16 K53 [{["title"], ["side"], ["align"], ["LayoutOrder"] = 2}]
      238 GETUPVAL                         R17 5
      239 GETUPVAL                         R19 6
      240 GETTABLEKS                       R19 R19 K54 ["RowRemove"]
      242 NAMECALL                         R17 R17 K11 ["FormatByKey"]
      244 CALL                             R17 2 1
      245 SETTABLEKS                       R17 R16 K28 ["title"]
      247 GETUPVAL                         R17 13
      248 GETTABLEKS                       R17 R17 K34 ["Bottom"]
      250 SETTABLEKS                       R17 R16 K29 ["side"]
      252 GETUPVAL                         R17 14
      253 GETTABLEKS                       R17 R17 K35 ["Center"]
      255 SETTABLEKS                       R17 R16 K30 ["align"]
      257 DUPTABLE                         R17 K37 [{"Button"}]
      258 GETUPVAL                         R18 10
      259 GETTABLEKS                       R18 R18 K12 ["createElement"]
      261 GETUPVAL                         R19 15
      262 DUPTABLE                         R20 K56 [{["icon"] = "trash-can", ["size"], ["testId"], ["onActivated"]}]
      263 GETUPVAL                         R21 16
      264 GETTABLEKS                       R21 R21 K43 ["XSmall"]
      266 SETTABLEKS                       R21 R20 K40 ["size"]
      268 LOADK                            R21 K57 ["flag-editor-row-clear-%*"]
      269 MOVE                             R23 R1
      270 NAMECALL                         R21 R21 K45 ["format"]
      272 CALL                             R21 2 1
      273 SETTABLEKS                       R21 R20 K41 ["testId"]
      275 NEWCLOSURE                       R21 P4
      276 CAPTURE                          UPVAL U19
      277 CAPTURE                          VAL R0
      278 SETTABLEKS                       R21 R20 K18 ["onActivated"]
      280 CALL                             R18 2 1
      281 SETTABLEKS                       R18 R17 K36 ["Button"]
      283 CALL                             R14 3 1
      284 JUMP                             ; [+1]
      285 LOADNIL                          R14
      286 SETTABLEKS                       R14 R13 K26 ["Clear"]
      288 SETTABLEKS                       R13 R12 K13 ["actions"]
      290 JUMPIFNOT                        R3 ; [+69]
      291 GETTABLEKS                       R14 R2 K6 ["valueType"]
      293 JUMPIFNOTEQKNIL                  R14 ; [+66]
      295 GETTABLEKS                       R14 R2 K14 ["type"]
      297 GETUPVAL                         R15 20
      298 GETTABLEKS                       R15 R15 K58 ["Invalid"]
      300 JUMPIFEQ                         R14 R15 ; [+59]
      302 DUPTABLE                         R13 K61 [{["label"] = "", ["onSecondaryActivated"], ["input"]}]
      303 SETTABLEKS                       R8 R13 K22 ["onSecondaryActivated"]
      305 GETUPVAL                         R14 10
      306 GETTABLEKS                       R14 R14 K12 ["createElement"]
      308 GETUPVAL                         R15 21
      309 DUPTABLE                         R16 K67 [{["placeholder"], ["items"], ["label"] = "", ["size"], ["variant"], ["width"], ["onItemChanged"], ["testId"]}]
      310 GETUPVAL                         R17 5
      311 GETUPVAL                         R19 6
      312 GETTABLEKS                       R19 R19 K68 ["RowTypePlaceholder"]
      314 NAMECALL                         R17 R17 K11 ["FormatByKey"]
      316 CALL                             R17 2 1
      317 SETTABLEKS                       R17 R16 K62 ["placeholder"]
      319 GETUPVAL                         R17 22
      320 SETTABLEKS                       R17 R16 K63 ["items"]
      322 GETUPVAL                         R17 16
      323 GETTABLEKS                       R17 R17 K43 ["XSmall"]
      325 SETTABLEKS                       R17 R16 K40 ["size"]
      327 GETUPVAL                         R17 23
      328 GETTABLEKS                       R17 R17 K69 ["Standard"]
      330 SETTABLEKS                       R17 R16 K64 ["variant"]
      332 GETIMPORT                        R17 K72 [UDim.new]
      334 LOADN                            R18 1
      335 LOADN                            R19 0
      336 CALL                             R17 2 1
      337 SETTABLEKS                       R17 R16 K65 ["width"]
      339 NEWCLOSURE                       R17 P5
      340 CAPTURE                          UPVAL U22
      341 CAPTURE                          UPVAL U3
      342 CAPTURE                          VAL R2
      343 CAPTURE                          UPVAL U0
      344 CAPTURE                          VAL R1
      345 CAPTURE                          UPVAL U1
      346 CAPTURE                          UPVAL U4
      347 SETTABLEKS                       R17 R16 K66 ["onItemChanged"]
      349 LOADK                            R17 K73 ["flag-editor-row-type-%*"]
      350 MOVE                             R19 R1
      351 NAMECALL                         R17 R17 K45 ["format"]
      353 CALL                             R17 2 1
      354 SETTABLEKS                       R17 R16 K41 ["testId"]
      356 CALL                             R14 2 1
      357 SETTABLEKS                       R14 R13 K60 ["input"]
      359 JUMP                             ; [+11]
      360 DUPTABLE                         R13 K23 [{"label", "onSecondaryActivated"}]
      361 GETUPVAL                         R14 0
      362 GETTABLEKS                       R14 R14 K74 ["FormatFlagType"]
      364 GETTABLEKS                       R15 R0 K0 ["item"]
      366 CALL                             R14 1 1
      367 SETTABLEKS                       R14 R13 K21 ["label"]
      369 SETTABLEKS                       R8 R13 K22 ["onSecondaryActivated"]
      371 SETTABLEKS                       R13 R12 K14 ["type"]
      373 SETTABLEKS                       R4 R12 K15 ["status"]
      375 GETTABLEKS                       R14 R0 K0 ["item"]
      377 GETTABLEKS                       R14 R14 K6 ["valueType"]
      379 ORK                              R13 R14 K59 [""]
      380 SETTABLEKS                       R13 R12 K6 ["valueType"]
      382 DUPTABLE                         R13 K75 [{"label", "input", "onSecondaryActivated", "testId"}]
      383 JUMPIFNOT                        R3 ; [+18]
      384 GETUPVAL                         R15 2
      385 GETTABLEKS                       R15 R15 K76 ["InvalidFlag"]
      387 JUMPIFNOTEQ                      R4 R15 ; [+14]
      389 GETTABLEKS                       R15 R2 K7 ["value"]
      391 JUMPIFNOTEQKNIL                  R15 ; [+3]
      393 LOADK                            R14 K59 [""]
      394 JUMP                             ; [+8]
      395 GETTABLEKS                       R15 R2 K7 ["value"]
      397 FASTCALL1                        TOSTRING R15 ; [+2]
      398 GETIMPORT                        R14 K78 [tostring]
      400 CALL                             R14 1 1
      401 JUMP                             ; [+1]
      402 LOADNIL                          R14
      403 SETTABLEKS                       R14 R13 K21 ["label"]
      405 JUMPIFNOT                        R3 ; [+89]
      406 GETTABLEKS                       R15 R2 K6 ["valueType"]
      408 JUMPIFEQKNIL                     R15 ; [+86]
      410 GETUPVAL                         R15 2
      411 GETTABLEKS                       R15 R15 K76 ["InvalidFlag"]
      413 JUMPIFEQ                         R4 R15 ; [+81]
      415 GETUPVAL                         R15 2
      416 GETTABLEKS                       R15 R15 K8 ["InvalidValue"]
      418 JUMPIFEQ                         R4 R15 ; [+4]
      420 GETUPVAL                         R15 24
      421 JUMPIFNOTEQ                      R15 R1 ; [+38]
      423 GETUPVAL                         R14 10
      424 GETTABLEKS                       R14 R14 K12 ["createElement"]
      426 GETUPVAL                         R15 25
      427 DUPTABLE                         R16 K82 [{["text"], ["size"], ["width"], ["label"] = "", ["onChanged"], ["onFocusLost"]}]
      428 GETTABLEKS                       R18 R2 K7 ["value"]
      430 FASTCALL1                        TOSTRING R18 ; [+2]
      431 GETIMPORT                        R17 K78 [tostring]
      433 CALL                             R17 1 1
      434 SETTABLEKS                       R17 R16 K79 ["text"]
      436 GETUPVAL                         R17 16
      437 GETTABLEKS                       R17 R17 K43 ["XSmall"]
      439 SETTABLEKS                       R17 R16 K40 ["size"]
      441 GETIMPORT                        R17 K72 [UDim.new]
      443 LOADN                            R18 1
      444 LOADN                            R19 0
      445 CALL                             R17 2 1
      446 SETTABLEKS                       R17 R16 K65 ["width"]
      448 NEWCLOSURE                       R17 P6
      449 CAPTURE                          UPVAL U26
      450 CAPTURE                          VAL R1
      451 CAPTURE                          VAL R6
      452 SETTABLEKS                       R17 R16 K80 ["onChanged"]
      454 NEWCLOSURE                       R17 P7
      455 CAPTURE                          UPVAL U26
      456 SETTABLEKS                       R17 R16 K81 ["onFocusLost"]
      458 CALL                             R14 2 1
      459 JUMP                             ; [+36]
      460 GETUPVAL                         R14 10
      461 GETTABLEKS                       R14 R14 K12 ["createElement"]
      463 GETUPVAL                         R15 27
      464 DUPTABLE                         R16 K83 [{"valueType", "value", "onChanged", "testId"}]
      465 GETTABLEKS                       R17 R2 K6 ["valueType"]
      467 SETTABLEKS                       R17 R16 K6 ["valueType"]
      469 GETTABLEKS                       R18 R2 K7 ["value"]
      471 JUMPIFNOTEQKNIL                  R18 ; [+8]
      473 GETUPVAL                         R17 0
      474 GETTABLEKS                       R17 R17 K84 ["BlankOverrideValue"]
      476 GETTABLEKS                       R18 R2 K6 ["valueType"]
      478 CALL                             R17 1 1
      479 JUMP                             ; [+2]
      480 GETTABLEKS                       R17 R2 K7 ["value"]
      482 SETTABLEKS                       R17 R16 K7 ["value"]
      484 SETTABLEKS                       R6 R16 K80 ["onChanged"]
      486 LOADK                            R17 K85 ["flag-editor-row-value-%*"]
      487 MOVE                             R19 R1
      488 NAMECALL                         R17 R17 K45 ["format"]
      490 CALL                             R17 2 1
      491 SETTABLEKS                       R17 R16 K41 ["testId"]
      493 CALL                             R14 2 1
      494 JUMP                             ; [+1]
      495 LOADNIL                          R14
      496 SETTABLEKS                       R14 R13 K60 ["input"]
      498 JUMPIFNOT                        R3 ; [+4]
      499 NEWCLOSURE                       R14 P8
      500 CAPTURE                          UPVAL U28
      501 CAPTURE                          VAL R1
      502 JUMP                             ; [+1]
      503 LOADNIL                          R14
      504 SETTABLEKS                       R14 R13 K22 ["onSecondaryActivated"]
      506 LOADK                            R14 K86 ["flag-editor-row-override-%*"]
      507 MOVE                             R16 R1
      508 NAMECALL                         R14 R14 K45 ["format"]
      510 CALL                             R14 2 1
      511 SETTABLEKS                       R14 R13 K41 ["testId"]
      513 SETTABLEKS                       R13 R12 K16 ["override"]
      515 JUMPIFNOT                        R2 ; [+11]
      516 GETTABLEKS                       R14 R2 K7 ["value"]
      518 JUMPIFEQKNIL                     R14 ; [+8]
      520 GETTABLEKS                       R14 R2 K7 ["value"]
      522 FASTCALL1                        TOSTRING R14 ; [+2]
      523 GETIMPORT                        R13 K78 [tostring]
      525 CALL                             R13 1 1
      526 JUMP                             ; [+1]
      527 LOADNIL                          R13
      528 SETTABLEKS                       R13 R12 K17 ["overrideValue"]
      530 JUMPIFNOT                        R3 ; [+2]
      531 LOADNIL                          R13
      532 JUMP                             ; [+3]
      533 NEWCLOSURE                       R13 P9
      534 CAPTURE                          UPVAL U29
      535 CAPTURE                          VAL R0
      536 SETTABLEKS                       R13 R12 K18 ["onActivated"]
      538 GETTABLEKS                       R13 R0 K87 ["index"]
      540 SETTABLEKS                       R13 R12 K19 ["LayoutOrder"]
      542 CALL                             R10 2 -1
      543 RETURN                           R10 -1

PROTO_41:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 FASTCALL2                        TABLE_INSERT R0 R4 ; [+5]
        8 MOVE                             R7 R0
        9 MOVE                             R8 R4
       10 GETIMPORT                        R6 K2 [table.insert]
       12 CALL                             R6 2 0
       13 FORGLOOP                         R1 1 ; [-8]
       15 GETIMPORT                        R1 K4 [table.sort]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 0
       19 GETIMPORT                        R1 K6 [table.concat]
       21 MOVE                             R2 R0
       22 LOADK                            R3 K7 ["\0"]
       23 CALL                             R1 2 -1
       24 RETURN                           R1 -1

PROTO_42:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 0
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R7 1
        9 GETTABLEKS                       R7 R7 K0 ["GetFlagId"]
       11 MOVE                             R8 R6
       12 CALL                             R7 1 1
       13 LOADB                            R8 1
       14 SETTABLE                         R8 R1 R7
       15 DUPTABLE                         R10 K6 [{"flag", "id", "searchName", "searchId", "sortKeys"}]
       16 SETTABLEKS                       R6 R10 K1 ["flag"]
       18 SETTABLEKS                       R7 R10 K2 ["id"]
       20 GETIMPORT                        R11 K9 [string.lower]
       22 GETTABLEKS                       R12 R6 K10 ["name"]
       24 CALL                             R11 1 1
       25 SETTABLEKS                       R11 R10 K3 ["searchName"]
       27 GETIMPORT                        R11 K9 [string.lower]
       29 MOVE                             R12 R7
       30 CALL                             R11 1 1
       31 SETTABLEKS                       R11 R10 K4 ["searchId"]
       33 NEWTABLE                         R11 4 0
       35 GETUPVAL                         R12 2
       36 GETTABLEKS                       R12 R12 K11 ["Name"]
       38 GETTABLEKS                       R14 R6 K10 ["name"]
       40 GETIMPORT                        R15 K9 [string.lower]
       42 FASTCALL1                        TOSTRING R14 ; [+3]
       43 MOVE                             R17 R14
       44 GETIMPORT                        R16 K13 [tostring]
       46 CALL                             R16 1 1
       47 CALL                             R15 1 1
       48 DUPTABLE                         R13 K16 [{"text", "number"}]
       49 SETTABLEKS                       R15 R13 K14 ["text"]
       51 FASTCALL1                        TONUMBER R15 ; [+3]
       52 MOVE                             R17 R15
       53 GETIMPORT                        R16 K18 [tonumber]
       55 CALL                             R16 1 1
       56 SETTABLEKS                       R16 R13 K15 ["number"]
       58 SETTABLE                         R13 R11 R12
       59 GETUPVAL                         R12 2
       60 GETTABLEKS                       R12 R12 K19 ["Type"]
       62 GETUPVAL                         R14 1
       63 GETTABLEKS                       R14 R14 K20 ["FormatFlagType"]
       65 MOVE                             R15 R6
       66 CALL                             R14 1 1
       67 GETIMPORT                        R15 K9 [string.lower]
       69 FASTCALL1                        TOSTRING R14 ; [+3]
       70 MOVE                             R17 R14
       71 GETIMPORT                        R16 K13 [tostring]
       73 CALL                             R16 1 1
       74 CALL                             R15 1 1
       75 DUPTABLE                         R13 K16 [{"text", "number"}]
       76 SETTABLEKS                       R15 R13 K14 ["text"]
       78 FASTCALL1                        TONUMBER R15 ; [+3]
       79 MOVE                             R17 R15
       80 GETIMPORT                        R16 K18 [tonumber]
       82 CALL                             R16 1 1
       83 SETTABLEKS                       R16 R13 K15 ["number"]
       85 SETTABLE                         R13 R11 R12
       86 GETUPVAL                         R12 2
       87 GETTABLEKS                       R12 R12 K21 ["Value"]
       89 GETTABLEKS                       R14 R6 K22 ["default"]
       91 JUMPIFNOTEQKNIL                  R14 ; [+3]
       93 LOADNIL                          R13
       94 JUMP                             ; [+20]
       95 GETTABLEKS                       R14 R6 K22 ["default"]
       97 GETIMPORT                        R15 K9 [string.lower]
       99 FASTCALL1                        TOSTRING R14 ; [+3]
      100 MOVE                             R17 R14
      101 GETIMPORT                        R16 K13 [tostring]
      103 CALL                             R16 1 1
      104 CALL                             R15 1 1
      105 DUPTABLE                         R13 K16 [{"text", "number"}]
      106 SETTABLEKS                       R15 R13 K14 ["text"]
      108 FASTCALL1                        TONUMBER R15 ; [+3]
      109 MOVE                             R17 R15
      110 GETIMPORT                        R16 K18 [tonumber]
      112 CALL                             R16 1 1
      113 SETTABLEKS                       R16 R13 K15 ["number"]
      115 SETTABLE                         R13 R11 R12
      116 SETTABLEKS                       R11 R10 K5 ["sortKeys"]
      118 FASTCALL2                        TABLE_INSERT R0 R10 ; [+4]
      120 MOVE                             R9 R0
      121 GETIMPORT                        R8 K25 [table.insert]
      123 CALL                             R8 2 0
      124 FORGLOOP                         R2 2 ; [-117]
      126 DUPTABLE                         R2 K28 [{"flags", "ids"}]
      127 SETTABLEKS                       R0 R2 K26 ["flags"]
      129 SETTABLEKS                       R1 R2 K27 ["ids"]
      131 RETURN                           R2 1

PROTO_43:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETUPVAL                         R7 2
        9 GETTABLE                         R6 R7 R4
       10 JUMPIF                           R6 ; [+99]
       11 DUPTABLE                         R8 K8 [{"flag", "id", "searchName", "searchId", "sortKeys"}]
       12 DUPTABLE                         R9 K12 [{"name", "type", "valueType", "id"}]
       13 GETTABLEKS                       R10 R5 K9 ["name"]
       15 SETTABLEKS                       R10 R9 K9 ["name"]
       17 GETTABLEKS                       R10 R5 K10 ["type"]
       19 SETTABLEKS                       R10 R9 K10 ["type"]
       21 GETTABLEKS                       R10 R5 K11 ["valueType"]
       23 SETTABLEKS                       R10 R9 K11 ["valueType"]
       25 SETTABLEKS                       R4 R9 K4 ["id"]
       27 SETTABLEKS                       R9 R8 K3 ["flag"]
       29 SETTABLEKS                       R4 R8 K4 ["id"]
       31 GETIMPORT                        R9 K15 [string.lower]
       33 GETTABLEKS                       R10 R5 K9 ["name"]
       35 CALL                             R9 1 1
       36 SETTABLEKS                       R9 R8 K5 ["searchName"]
       38 GETIMPORT                        R9 K15 [string.lower]
       40 MOVE                             R10 R4
       41 CALL                             R9 1 1
       42 SETTABLEKS                       R9 R8 K6 ["searchId"]
       44 NEWTABLE                         R9 4 0
       46 GETUPVAL                         R10 3
       47 GETTABLEKS                       R10 R10 K16 ["Name"]
       49 GETTABLEKS                       R12 R5 K9 ["name"]
       51 GETIMPORT                        R13 K15 [string.lower]
       53 FASTCALL1                        TOSTRING R12 ; [+3]
       54 MOVE                             R15 R12
       55 GETIMPORT                        R14 K18 [tostring]
       57 CALL                             R14 1 1
       58 CALL                             R13 1 1
       59 DUPTABLE                         R11 K21 [{"text", "number"}]
       60 SETTABLEKS                       R13 R11 K19 ["text"]
       62 FASTCALL1                        TONUMBER R13 ; [+3]
       63 MOVE                             R15 R13
       64 GETIMPORT                        R14 K23 [tonumber]
       66 CALL                             R14 1 1
       67 SETTABLEKS                       R14 R11 K20 ["number"]
       69 SETTABLE                         R11 R9 R10
       70 GETUPVAL                         R10 3
       71 GETTABLEKS                       R10 R10 K24 ["Type"]
       73 GETUPVAL                         R12 4
       74 GETTABLEKS                       R12 R12 K25 ["FormatFlagType"]
       76 MOVE                             R13 R5
       77 CALL                             R12 1 1
       78 GETIMPORT                        R13 K15 [string.lower]
       80 FASTCALL1                        TOSTRING R12 ; [+3]
       81 MOVE                             R15 R12
       82 GETIMPORT                        R14 K18 [tostring]
       84 CALL                             R14 1 1
       85 CALL                             R13 1 1
       86 DUPTABLE                         R11 K21 [{"text", "number"}]
       87 SETTABLEKS                       R13 R11 K19 ["text"]
       89 FASTCALL1                        TONUMBER R13 ; [+3]
       90 MOVE                             R15 R13
       91 GETIMPORT                        R14 K23 [tonumber]
       93 CALL                             R14 1 1
       94 SETTABLEKS                       R14 R11 K20 ["number"]
       96 SETTABLE                         R11 R9 R10
       97 GETUPVAL                         R10 3
       98 GETTABLEKS                       R10 R10 K26 ["Value"]
      100 LOADNIL                          R11
      101 SETTABLE                         R11 R9 R10
      102 SETTABLEKS                       R9 R8 K7 ["sortKeys"]
      104 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
      106 MOVE                             R7 R0
      107 GETIMPORT                        R6 K28 [table.insert]
      109 CALL                             R6 2 0
      110 FORGLOOP                         R1 2 ; [-103]
      112 RETURN                           R0 1

PROTO_44:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 GETUPVAL                         R5 1
        4 GETUPVAL                         R6 2
        5 GETUPVAL                         R7 3
        6 CALL                             R2 5 1
        7 RETURN                           R2 1

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["column"]
        3 JUMPIFEQKNIL                     R0 ; [+9]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K1 ["direction"]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K2 ["Neutral"]
       11 JUMPIFNOTEQ                      R0 R1 ; [+3]
       13 GETUPVAL                         R0 2
       14 RETURN                           R0 1
       15 GETUPVAL                         R0 0
       16 GETTABLEKS                       R0 R0 K0 ["column"]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K1 ["direction"]
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K3 ["Descending"]
       24 JUMPIFEQ                         R2 R3 ; [+2]
       26 LOADB                            R1 0 +1
       27 LOADB                            R1 1
       28 GETUPVAL                         R2 3
       29 GETTABLEKS                       R2 R2 K4 ["current"]
       31 GETTABLEKS                       R3 R2 K5 ["source"]
       33 GETUPVAL                         R4 2
       34 JUMPIFEQ                         R3 R4 ; [+8]
       36 GETUPVAL                         R3 2
       37 SETTABLEKS                       R3 R2 K5 ["source"]
       39 NEWTABLE                         R3 0 0
       41 SETTABLEKS                       R3 R2 K6 ["orders"]
       43 LOADK                            R3 K7 ["%*:%*"]
       44 MOVE                             R5 R0
       45 GETUPVAL                         R6 0
       46 GETTABLEKS                       R6 R6 K1 ["direction"]
       48 NAMECALL                         R3 R3 K8 ["format"]
       50 CALL                             R3 3 1
       51 GETUPVAL                         R4 4
       52 GETTABLEKS                       R4 R4 K9 ["Override"]
       54 JUMPIFEQ                         R0 R4 ; [+10]
       56 GETTABLEKS                       R5 R2 K6 ["orders"]
       58 GETTABLE                         R4 R5 R3
       59 JUMPIFEQKNIL                     R4 ; [+5]
       61 GETTABLEKS                       R5 R2 K6 ["orders"]
       63 GETTABLE                         R4 R5 R3
       64 RETURN                           R4 1
       65 NEWTABLE                         R4 0 0
       67 GETUPVAL                         R5 4
       68 GETTABLEKS                       R5 R5 K9 ["Override"]
       70 JUMPIFNOTEQ                      R0 R5 ; [+35]
       72 GETUPVAL                         R5 5
       73 JUMPIF                           R5 ; [+2]
       74 NEWTABLE                         R5 0 0
       76 LOADNIL                          R6
       77 LOADNIL                          R7
       78 FORGPREP                         R5
       79 GETTABLEKS                       R10 R9 K10 ["value"]
       81 JUMPIFEQKNIL                     R10 ; [+22]
       83 GETTABLEKS                       R11 R9 K10 ["value"]
       85 GETIMPORT                        R12 K13 [string.lower]
       87 FASTCALL1                        TOSTRING R11 ; [+3]
       88 MOVE                             R14 R11
       89 GETIMPORT                        R13 K15 [tostring]
       91 CALL                             R13 1 1
       92 CALL                             R12 1 1
       93 DUPTABLE                         R10 K18 [{"text", "number"}]
       94 SETTABLEKS                       R12 R10 K16 ["text"]
       96 FASTCALL1                        TONUMBER R12 ; [+3]
       97 MOVE                             R14 R12
       98 GETIMPORT                        R13 K20 [tonumber]
      100 CALL                             R13 1 1
      101 SETTABLEKS                       R13 R10 K17 ["number"]
      103 SETTABLE                         R10 R4 R8
      104 FORGLOOP                         R5 2 ; [-26]
      106 GETIMPORT                        R5 K23 [table.clone]
      108 GETUPVAL                         R6 2
      109 CALL                             R5 1 1
      110 GETIMPORT                        R6 K25 [table.sort]
      112 MOVE                             R7 R5
      113 NEWCLOSURE                       R8 P0
      114 CAPTURE                          UPVAL U6
      115 CAPTURE                          VAL R0
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R1
      118 CALL                             R6 2 0
      119 GETUPVAL                         R6 4
      120 GETTABLEKS                       R6 R6 K9 ["Override"]
      122 JUMPIFEQ                         R0 R6 ; [+4]
      124 GETTABLEKS                       R6 R2 K6 ["orders"]
      126 SETTABLE                         R5 R6 R3
      127 RETURN                           R5 1

PROTO_46:
        0 NEWTABLE                         R0 0 0
        2 GETIMPORT                        R1 K2 [string.lower]
        4 GETUPVAL                         R2 0
        5 CALL                             R1 1 1
        6 LOADB                            R2 0
        7 LOADN                            R3 0
        8 GETUPVAL                         R4 1
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 LOADB                            R9 1
       13 JUMPIFEQKS                       R1 K3 [""] ; [+24]
       15 LOADB                            R9 1
       16 GETIMPORT                        R10 K5 [string.find]
       18 GETTABLEKS                       R11 R8 K6 ["searchName"]
       20 MOVE                             R12 R1
       21 LOADN                            R13 1
       22 LOADB                            R14 1
       23 CALL                             R10 4 1
       24 JUMPIFNOTEQKNIL                  R10 ; [+13]
       26 GETIMPORT                        R10 K5 [string.find]
       28 GETTABLEKS                       R11 R8 K7 ["searchId"]
       30 MOVE                             R12 R1
       31 LOADN                            R13 1
       32 LOADB                            R14 1
       33 CALL                             R10 4 1
       34 JUMPIFNOTEQKNIL                  R10 ; [+2]
       36 LOADB                            R9 0 +1
       37 LOADB                            R9 1
       38 JUMPIFNOT                        R9 ; [+31]
       39 GETUPVAL                         R12 2
       40 GETTABLEKS                       R13 R8 K8 ["id"]
       42 GETTABLE                         R11 R12 R13
       43 JUMPIFNOTEQKNIL                  R11 ; [+2]
       45 LOADB                            R10 0 +1
       46 LOADB                            R10 1
       47 JUMPIFEQKS                       R1 K3 [""] ; [+12]
       49 GETUPVAL                         R12 3
       50 GETTABLEKS                       R13 R8 K8 ["id"]
       52 GETTABLE                         R11 R12 R13
       53 JUMPIFNOT                        R11 ; [+3]
       54 GETUPVAL                         R11 4
       55 JUMPIFNOT                        R11 ; [+1]
       56 JUMPIFNOT                        R10 ; [+2]
       57 LOADB                            R2 1
       58 JUMP                             ; [+1]
       59 ADDK                             R3 R3 K9 [1]
       60 GETUPVAL                         R11 4
       61 JUMPIFNOT                        R11 ; [+1]
       62 JUMPIFNOT                        R10 ; [+7]
       63 FASTCALL2                        TABLE_INSERT R0 R8 ; [+5]
       65 MOVE                             R12 R0
       66 MOVE                             R13 R8
       67 GETIMPORT                        R11 K12 [table.insert]
       69 CALL                             R11 2 0
       70 FORGLOOP                         R4 2 ; [-59]
       72 DUPTABLE                         R4 K15 [{"flags", "keywordMatchesExisting"}]
       73 SETTABLEKS                       R0 R4 K13 ["flags"]
       75 MOVE                             R5 R2
       76 JUMPIF                           R5 ; [+5]
       77 LOADN                            R6 1
       78 JUMPIFLT                         R6 R3 ; [+2]
       80 LOADB                            R5 0 +1
       81 LOADB                            R5 1
       82 SETTABLEKS                       R5 R4 K14 ["keywordMatchesExisting"]
       84 RETURN                           R4 1

PROTO_47:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R8 K4 [{"item", "index", "height", "key"}]
        7 GETTABLEKS                       R9 R5 K5 ["flag"]
        9 SETTABLEKS                       R9 R8 K0 ["item"]
       11 LENGTH                           R9 R0
       12 SETTABLEKS                       R9 R8 K1 ["index"]
       14 GETUPVAL                         R9 1
       15 SETTABLEKS                       R9 R8 K2 ["height"]
       17 GETTABLEKS                       R9 R5 K6 ["id"]
       19 SETTABLEKS                       R9 R8 K3 ["key"]
       21 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       23 MOVE                             R7 R0
       24 GETIMPORT                        R6 K9 [table.insert]
       26 CALL                             R6 2 0
       27 FORGLOOP                         R1 2 ; [-22]
       29 RETURN                           R0 1

PROTO_48:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 RETURN                           R1 1

PROTO_49:
        0 GETTABLEKS                       R2 R0 K0 ["value"]
        2 FASTCALL1                        TOSTRING R2 ; [+2]
        3 GETIMPORT                        R1 K2 [tostring]
        5 CALL                             R1 1 1
        6 RETURN                           R1 1

PROTO_50:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Dictionary"]
        3 GETTABLEKS                       R0 R0 K1 ["map"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["overrides"]
        8 JUMPIF                           R1 ; [+2]
        9 NEWTABLE                         R1 0 0
       11 DUPCLOSURE                       R2 K3 [PROTO_48]
       12 CALL                             R0 2 1
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K0 ["Dictionary"]
       16 GETTABLEKS                       R1 R1 K1 ["map"]
       18 GETUPVAL                         R2 2
       19 DUPCLOSURE                       R3 K4 [PROTO_49]
       20 CALL                             R1 2 1
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K0 ["Dictionary"]
       24 GETTABLEKS                       R3 R3 K5 ["equals"]
       26 MOVE                             R4 R0
       27 MOVE                             R5 R1
       28 CALL                             R3 2 1
       29 NOT                              R2 R3
       30 RETURN                           R2 1

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R3 R1 K0 ["Size"]
        6 GETTABLEKS                       R3 R3 K1 ["Size_800"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K2 ["useState"]
       11 NEWTABLE                         R5 0 0
       13 CALL                             R4 1 2
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K2 ["useState"]
       17 LOADK                            R7 K3 [""]
       18 CALL                             R6 1 2
       19 GETUPVAL                         R8 3
       20 GETTABLEKS                       R8 R8 K4 ["Trim"]
       22 MOVE                             R9 R6
       23 CALL                             R8 1 1
       24 GETUPVAL                         R9 2
       25 GETTABLEKS                       R9 R9 K2 ["useState"]
       27 DUPTABLE                         R10 K7 [{"column", "direction"}]
       28 GETUPVAL                         R11 4
       29 GETTABLEKS                       R11 R11 K8 ["Name"]
       31 SETTABLEKS                       R11 R10 K5 ["column"]
       33 GETUPVAL                         R11 5
       34 GETTABLEKS                       R11 R11 K9 ["Ascending"]
       36 SETTABLEKS                       R11 R10 K6 ["direction"]
       38 CALL                             R9 1 2
       39 GETUPVAL                         R11 2
       40 GETTABLEKS                       R11 R11 K10 ["useCallback"]
       42 NEWCLOSURE                       R12 P0
       43 CAPTURE                          VAL R9
       44 CAPTURE                          UPVAL U5
       45 CAPTURE                          VAL R10
       46 NEWTABLE                         R13 0 1
       48 MOVE                             R14 R9
       49 SETLIST                          R13 R14 1 [1]
       51 CALL                             R11 2 1
       52 GETUPVAL                         R12 2
       53 GETTABLEKS                       R12 R12 K10 ["useCallback"]
       55 NEWCLOSURE                       R13 P1
       56 CAPTURE                          VAL R0
       57 CAPTURE                          UPVAL U6
       58 CAPTURE                          VAL R2
       59 NEWTABLE                         R14 0 2
       61 GETTABLEKS                       R15 R0 K11 ["copyToClipboard"]
       63 MOVE                             R16 R2
       64 SETLIST                          R14 R15 2 [1]
       66 CALL                             R12 2 1
       67 GETUPVAL                         R13 2
       68 GETTABLEKS                       R13 R13 K2 ["useState"]
       70 LOADB                            R14 0
       71 CALL                             R13 1 2
       72 GETUPVAL                         R15 2
       73 GETTABLEKS                       R15 R15 K2 ["useState"]
       75 LOADNIL                          R16
       76 CALL                             R15 1 2
       77 GETUPVAL                         R17 2
       78 GETTABLEKS                       R17 R17 K2 ["useState"]
       80 NEWTABLE                         R18 0 0
       82 CALL                             R17 1 2
       83 GETUPVAL                         R19 2
       84 GETTABLEKS                       R19 R19 K12 ["useRef"]
       86 LOADNIL                          R20
       87 CALL                             R19 1 1
       88 GETUPVAL                         R20 2
       89 GETTABLEKS                       R20 R20 K10 ["useCallback"]
       91 NEWCLOSURE                       R21 P2
       92 CAPTURE                          VAL R12
       93 CAPTURE                          UPVAL U7
       94 CAPTURE                          UPVAL U8
       95 NEWTABLE                         R22 0 1
       97 MOVE                             R23 R12
       98 SETLIST                          R22 R23 1 [1]
      100 CALL                             R20 2 1
      101 GETUPVAL                         R21 2
      102 GETTABLEKS                       R21 R21 K10 ["useCallback"]
      104 NEWCLOSURE                       R22 P3
      105 CAPTURE                          VAL R17
      106 CAPTURE                          UPVAL U3
      107 CAPTURE                          UPVAL U9
      108 CAPTURE                          VAL R12
      109 CAPTURE                          UPVAL U7
      110 CAPTURE                          UPVAL U8
      111 NEWTABLE                         R23 0 2
      113 MOVE                             R24 R17
      114 MOVE                             R25 R12
      115 SETLIST                          R23 R24 2 [1]
      117 CALL                             R21 2 1
      118 GETUPVAL                         R22 2
      119 GETTABLEKS                       R22 R22 K10 ["useCallback"]
      121 NEWCLOSURE                       R23 P4
      122 CAPTURE                          UPVAL U3
      123 CAPTURE                          VAL R17
      124 CAPTURE                          UPVAL U9
      125 CAPTURE                          VAL R12
      126 CAPTURE                          UPVAL U7
      127 CAPTURE                          UPVAL U8
      128 NEWTABLE                         R24 0 2
      130 MOVE                             R25 R17
      131 MOVE                             R26 R12
      132 SETLIST                          R24 R25 2 [1]
      134 CALL                             R22 2 1
      135 GETUPVAL                         R23 2
      136 GETTABLEKS                       R23 R23 K13 ["useEffect"]
      138 NEWCLOSURE                       R24 P5
      139 CAPTURE                          VAL R5
      140 CAPTURE                          VAL R0
      141 NEWTABLE                         R25 0 1
      143 GETTABLEKS                       R26 R0 K14 ["flags"]
      145 SETLIST                          R25 R26 1 [1]
      147 CALL                             R23 2 0
      148 GETUPVAL                         R23 2
      149 GETTABLEKS                       R23 R23 K10 ["useCallback"]
      151 NEWCLOSURE                       R24 P6
      152 CAPTURE                          VAL R0
      153 CAPTURE                          UPVAL U3
      154 CAPTURE                          UPVAL U10
      155 CAPTURE                          UPVAL U11
      156 CAPTURE                          VAL R18
      157 NEWTABLE                         R25 0 2
      159 GETTABLEKS                       R26 R0 K15 ["overrides"]
      161 GETTABLEKS                       R27 R0 K14 ["flags"]
      163 SETLIST                          R25 R26 2 [1]
      165 CALL                             R23 2 1
      166 GETUPVAL                         R24 2
      167 GETTABLEKS                       R24 R24 K13 ["useEffect"]
      169 MOVE                             R25 R23
      170 NEWTABLE                         R26 0 1
      172 GETTABLEKS                       R27 R0 K15 ["overrides"]
      174 SETLIST                          R26 R27 1 [1]
      176 CALL                             R24 2 0
      177 GETUPVAL                         R24 2
      178 GETTABLEKS                       R24 R24 K10 ["useCallback"]
      180 NEWCLOSURE                       R25 P7
      181 CAPTURE                          VAL R23
      182 CAPTURE                          VAL R0
      183 NEWTABLE                         R26 0 2
      185 MOVE                             R27 R23
      186 GETTABLEKS                       R28 R0 K16 ["onCancel"]
      188 SETLIST                          R26 R27 2 [1]
      190 CALL                             R24 2 1
      191 GETUPVAL                         R25 2
      192 GETTABLEKS                       R25 R25 K10 ["useCallback"]
      194 NEWCLOSURE                       R26 P8
      195 CAPTURE                          UPVAL U3
      196 CAPTURE                          VAL R17
      197 CAPTURE                          VAL R2
      198 CAPTURE                          UPVAL U7
      199 CAPTURE                          UPVAL U8
      200 CAPTURE                          VAL R0
      201 NEWTABLE                         R27 0 5
      203 MOVE                             R28 R17
      204 GETTABLEKS                       R29 R0 K17 ["saveOverrides"]
      206 GETTABLEKS                       R30 R0 K18 ["onApply"]
      208 GETTABLEKS                       R31 R0 K19 ["onSaved"]
      210 MOVE                             R32 R2
      211 SETLIST                          R27 R28 5 [1]
      213 CALL                             R25 2 1
      214 GETUPVAL                         R26 2
      215 GETTABLEKS                       R26 R26 K10 ["useCallback"]
      217 NEWCLOSURE                       R27 P9
      218 CAPTURE                          VAL R25
      219 NEWTABLE                         R28 0 1
      221 MOVE                             R29 R25
      222 SETLIST                          R28 R29 1 [1]
      224 CALL                             R26 2 1
      225 GETUPVAL                         R27 2
      226 GETTABLEKS                       R27 R27 K10 ["useCallback"]
      228 NEWCLOSURE                       R28 P10
      229 CAPTURE                          VAL R25
      230 NEWTABLE                         R29 0 1
      232 MOVE                             R30 R25
      233 SETLIST                          R29 R30 1 [1]
      235 CALL                             R27 2 1
      236 GETUPVAL                         R28 2
      237 GETTABLEKS                       R28 R28 K10 ["useCallback"]
      239 NEWCLOSURE                       R29 P11
      240 CAPTURE                          UPVAL U12
      241 CAPTURE                          VAL R2
      242 CAPTURE                          UPVAL U7
      243 CAPTURE                          UPVAL U8
      244 NEWTABLE                         R30 0 1
      246 MOVE                             R31 R2
      247 SETLIST                          R30 R31 1 [1]
      249 CALL                             R28 2 1
      250 GETUPVAL                         R29 2
      251 GETTABLEKS                       R29 R29 K10 ["useCallback"]
      253 NEWCLOSURE                       R30 P12
      254 CAPTURE                          VAL R18
      255 NEWTABLE                         R31 0 1
      257 MOVE                             R32 R18
      258 SETLIST                          R31 R32 1 [1]
      260 CALL                             R29 2 1
      261 GETUPVAL                         R30 2
      262 GETTABLEKS                       R30 R30 K10 ["useCallback"]
      264 NEWCLOSURE                       R31 P13
      265 CAPTURE                          UPVAL U10
      266 CAPTURE                          VAL R17
      267 CAPTURE                          UPVAL U3
      268 CAPTURE                          UPVAL U13
      269 CAPTURE                          VAL R18
      270 NEWTABLE                         R32 0 2
      272 MOVE                             R33 R17
      273 MOVE                             R34 R18
      274 SETLIST                          R32 R33 2 [1]
      276 CALL                             R30 2 1
      277 GETUPVAL                         R31 2
      278 GETTABLEKS                       R31 R31 K10 ["useCallback"]
      280 NEWCLOSURE                       R32 P14
      281 CAPTURE                          UPVAL U3
      282 CAPTURE                          UPVAL U14
      283 CAPTURE                          VAL R17
      284 CAPTURE                          VAL R18
      285 CAPTURE                          UPVAL U13
      286 CAPTURE                          UPVAL U11
      287 CAPTURE                          VAL R4
      288 NEWTABLE                         R33 0 3
      290 MOVE                             R34 R4
      291 MOVE                             R35 R17
      292 MOVE                             R36 R18
      293 SETLIST                          R33 R34 3 [1]
      295 CALL                             R31 2 1
      296 GETUPVAL                         R32 2
      297 GETTABLEKS                       R32 R32 K10 ["useCallback"]
      299 NEWCLOSURE                       R33 P15
      300 CAPTURE                          UPVAL U3
      301 CAPTURE                          VAL R4
      302 CAPTURE                          VAL R17
      303 CAPTURE                          VAL R30
      304 CAPTURE                          VAL R31
      305 NEWTABLE                         R34 0 4
      307 MOVE                             R35 R4
      308 MOVE                             R36 R17
      309 MOVE                             R37 R30
      310 MOVE                             R38 R31
      311 SETLIST                          R34 R35 4 [1]
      313 CALL                             R32 2 1
      314 GETUPVAL                         R33 2
      315 GETTABLEKS                       R33 R33 K10 ["useCallback"]
      317 NEWCLOSURE                       R34 P16
      318 CAPTURE                          VAL R32
      319 NEWTABLE                         R35 0 1
      321 MOVE                             R36 R32
      322 SETLIST                          R35 R36 1 [1]
      324 CALL                             R33 2 1
      325 GETUPVAL                         R34 2
      326 GETTABLEKS                       R34 R34 K10 ["useCallback"]
      328 NEWCLOSURE                       R35 P17
      329 CAPTURE                          UPVAL U10
      330 CAPTURE                          VAL R17
      331 CAPTURE                          UPVAL U3
      332 CAPTURE                          UPVAL U13
      333 CAPTURE                          VAL R18
      334 NEWTABLE                         R36 0 2
      336 MOVE                             R37 R17
      337 MOVE                             R38 R18
      338 SETLIST                          R36 R37 2 [1]
      340 CALL                             R34 2 1
      341 GETUPVAL                         R35 2
      342 GETTABLEKS                       R35 R35 K10 ["useCallback"]
      344 NEWCLOSURE                       R36 P18
      345 CAPTURE                          UPVAL U3
      346 CAPTURE                          VAL R17
      347 CAPTURE                          UPVAL U15
      348 CAPTURE                          UPVAL U13
      349 CAPTURE                          VAL R18
      350 CAPTURE                          UPVAL U7
      351 CAPTURE                          UPVAL U8
      352 CAPTURE                          VAL R20
      353 CAPTURE                          UPVAL U9
      354 CAPTURE                          VAL R12
      355 CAPTURE                          UPVAL U2
      356 CAPTURE                          UPVAL U16
      357 CAPTURE                          UPVAL U17
      358 CAPTURE                          UPVAL U18
      359 CAPTURE                          UPVAL U19
      360 CAPTURE                          UPVAL U20
      361 CAPTURE                          UPVAL U21
      362 CAPTURE                          UPVAL U22
      363 CAPTURE                          VAL R1
      364 CAPTURE                          VAL R34
      365 CAPTURE                          UPVAL U14
      366 CAPTURE                          UPVAL U23
      367 CAPTURE                          UPVAL U24
      368 CAPTURE                          UPVAL U25
      369 CAPTURE                          VAL R15
      370 CAPTURE                          UPVAL U26
      371 CAPTURE                          VAL R16
      372 CAPTURE                          UPVAL U27
      373 CAPTURE                          VAL R21
      374 CAPTURE                          VAL R30
      375 NEWTABLE                         R37 0 8
      377 MOVE                             R38 R17
      378 MOVE                             R39 R30
      379 MOVE                             R40 R34
      380 MOVE                             R41 R18
      381 MOVE                             R42 R20
      382 MOVE                             R43 R21
      383 MOVE                             R44 R12
      384 MOVE                             R45 R15
      385 SETLIST                          R37 R38 8 [1]
      387 CALL                             R35 2 1
      388 GETUPVAL                         R36 2
      389 GETTABLEKS                       R36 R36 K20 ["useMemo"]
      391 NEWCLOSURE                       R37 P19
      392 CAPTURE                          VAL R17
      393 NEWTABLE                         R38 0 1
      395 MOVE                             R39 R17
      396 SETLIST                          R38 R39 1 [1]
      398 CALL                             R36 2 1
      399 GETUPVAL                         R37 2
      400 GETTABLEKS                       R37 R37 K2 ["useState"]
      402 DUPTABLE                         R38 K22 [{"columnSort", "overrides"}]
      403 SETTABLEKS                       R9 R38 K21 ["columnSort"]
      405 SETTABLEKS                       R17 R38 K15 ["overrides"]
      407 CALL                             R37 1 2
      408 LOADB                            R39 0
      409 GETTABLEKS                       R40 R9 K5 ["column"]
      411 GETUPVAL                         R41 4
      412 GETTABLEKS                       R41 R41 K23 ["Override"]
      414 JUMPIFNOTEQ                      R40 R41 ; [+10]
      416 GETTABLEKS                       R40 R9 K6 ["direction"]
      418 GETUPVAL                         R41 5
      419 GETTABLEKS                       R41 R41 K24 ["Neutral"]
      421 JUMPIFNOTEQ                      R40 R41 ; [+2]
      423 LOADB                            R39 0 +1
      424 LOADB                            R39 1
      425 JUMPIFNOT                        R39 ; [+2]
      426 MOVE                             R40 R17
      427 JUMP                             ; [+1]
      428 LOADNIL                          R40
      429 JUMPIFNOT                        R39 ; [+44]
      430 GETTABLEKS                       R42 R37 K21 ["columnSort"]
      432 JUMPIFEQ                         R42 R9 ; [+2]
      434 LOADB                            R41 0 +1
      435 LOADB                            R41 1
      436 JUMPIFNOT                        R41 ; [+26]
      437 LOADN                            R42 0
      438 GETTABLEKS                       R43 R37 K15 ["overrides"]
      440 LOADNIL                          R44
      441 LOADNIL                          R45
      442 FORGPREP                         R43
      443 ADDK                             R42 R42 K25 [1]
      444 GETTABLE                         R48 R17 R46
      445 JUMPIFNOTEQKNIL                  R48 ; [+3]
      447 LOADB                            R41 0
      448 JUMP                             ; [+2]
      449 FORGLOOP                         R43 1 ; [-7]
      451 JUMPIFNOT                        R41 ; [+11]
      452 MOVE                             R43 R17
      453 LOADNIL                          R44
      454 LOADNIL                          R45
      455 FORGPREP                         R43
      456 SUBK                             R42 R42 K25 [1]
      457 FORGLOOP                         R43 1 ; [-2]
      459 JUMPIFEQKN                       R42 K26 [0] ; [+2]
      461 LOADB                            R41 0 +1
      462 LOADB                            R41 1
      463 JUMPIFNOT                        R41 ; [+3]
      464 GETTABLEKS                       R40 R37 K15 ["overrides"]
      466 JUMP                             ; [+7]
      467 MOVE                             R42 R38
      468 DUPTABLE                         R43 K22 [{"columnSort", "overrides"}]
      469 SETTABLEKS                       R9 R43 K21 ["columnSort"]
      471 SETTABLEKS                       R17 R43 K15 ["overrides"]
      473 CALL                             R42 1 0
      474 GETUPVAL                         R41 2
      475 GETTABLEKS                       R41 R41 K20 ["useMemo"]
      477 NEWCLOSURE                       R42 P20
      478 CAPTURE                          VAL R4
      479 CAPTURE                          UPVAL U3
      480 CAPTURE                          UPVAL U4
      481 NEWTABLE                         R43 0 1
      483 MOVE                             R44 R4
      484 SETLIST                          R43 R44 1 [1]
      486 CALL                             R41 2 1
      487 GETTABLEKS                       R42 R41 K14 ["flags"]
      489 GETTABLEKS                       R43 R41 K27 ["ids"]
      491 GETUPVAL                         R44 2
      492 GETTABLEKS                       R44 R44 K20 ["useMemo"]
      494 NEWCLOSURE                       R45 P21
      495 CAPTURE                          VAL R42
      496 CAPTURE                          VAL R17
      497 CAPTURE                          VAL R43
      498 CAPTURE                          UPVAL U4
      499 CAPTURE                          UPVAL U3
      500 NEWTABLE                         R46 0 3
      502 MOVE                             R47 R42
      503 MOVE                             R48 R43
      504 MOVE                             R49 R36
      505 SETLIST                          R46 R47 3 [1]
      507 CALL                             R44 2 1
      508 GETUPVAL                         R45 2
      509 GETTABLEKS                       R45 R45 K12 ["useRef"]
      511 DUPTABLE                         R46 K31 [{["source"] = , ["orders"]}]
      512 NEWTABLE                         R47 0 0
      514 SETTABLEKS                       R47 R46 K30 ["orders"]
      516 CALL                             R45 1 1
      517 GETUPVAL                         R46 2
      518 GETTABLEKS                       R46 R46 K20 ["useMemo"]
      520 NEWCLOSURE                       R47 P22
      521 CAPTURE                          VAL R9
      522 CAPTURE                          UPVAL U5
      523 CAPTURE                          VAL R44
      524 CAPTURE                          VAL R45
      525 CAPTURE                          UPVAL U4
      526 CAPTURE                          REF R40
      527 CAPTURE                          UPVAL U28
      528 NEWTABLE                         R48 0 3
      530 MOVE                             R49 R44
      531 MOVE                             R50 R9
      532 MOVE                             R51 R40
      533 SETLIST                          R48 R49 3 [1]
      535 CALL                             R46 2 1
      536 GETUPVAL                         R47 2
      537 GETTABLEKS                       R47 R47 K20 ["useMemo"]
      539 NEWCLOSURE                       R48 P23
      540 CAPTURE                          VAL R8
      541 CAPTURE                          VAL R46
      542 CAPTURE                          VAL R17
      543 CAPTURE                          VAL R43
      544 CAPTURE                          VAL R13
      545 NEWTABLE                         R49 0 5
      547 MOVE                             R50 R46
      548 MOVE                             R51 R43
      549 MOVE                             R52 R8
      550 MOVE                             R53 R13
      551 MOVE                             R54 R36
      552 SETLIST                          R49 R50 5 [1]
      554 CALL                             R47 2 1
      555 GETTABLEKS                       R48 R47 K14 ["flags"]
      557 GETUPVAL                         R49 2
      558 GETTABLEKS                       R49 R49 K20 ["useMemo"]
      560 NEWCLOSURE                       R50 P24
      561 CAPTURE                          VAL R48
      562 CAPTURE                          VAL R3
      563 NEWTABLE                         R51 0 2
      565 MOVE                             R52 R48
      566 MOVE                             R53 R3
      567 SETLIST                          R51 R52 2 [1]
      569 CALL                             R49 2 1
      570 GETTABLEKS                       R50 R1 K0 ["Size"]
      572 GETTABLEKS                       R50 R50 K32 ["Size_200"]
      574 GETIMPORT                        R52 K34 [next]
      576 MOVE                             R53 R17
      577 CALL                             R52 1 1
      578 JUMPIFNOTEQKNIL                  R52 ; [+2]
      580 LOADB                            R51 0 +1
      581 LOADB                            R51 1
      582 GETUPVAL                         R52 2
      583 GETTABLEKS                       R52 R52 K20 ["useMemo"]
      585 NEWCLOSURE                       R53 P25
      586 CAPTURE                          UPVAL U13
      587 CAPTURE                          VAL R0
      588 CAPTURE                          VAL R17
      589 NEWTABLE                         R54 0 2
      591 MOVE                             R55 R17
      592 GETTABLEKS                       R56 R0 K15 ["overrides"]
      594 SETLIST                          R54 R55 2 [1]
      596 CALL                             R52 2 1
      597 GETUPVAL                         R53 29
      598 DUPTABLE                         R54 K38 [{"virtualizedItems", "renderItem", "scrollingFrameRef"}]
      599 SETTABLEKS                       R49 R54 K35 ["virtualizedItems"]
      601 SETTABLEKS                       R35 R54 K36 ["renderItem"]
      603 SETTABLEKS                       R19 R54 K37 ["scrollingFrameRef"]
      605 CALL                             R53 1 2
      606 GETUPVAL                         R55 2
      607 GETTABLEKS                       R55 R55 K39 ["createElement"]
      609 LOADK                            R56 K40 ["UIPadding"]
      610 DUPTABLE                         R57 K45 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      611 GETIMPORT                        R58 K48 [UDim.new]
      613 LOADN                            R59 0
      614 LOADN                            R60 0
      615 CALL                             R58 2 1
      616 SETTABLEKS                       R58 R57 K41 ["PaddingTop"]
      618 GETIMPORT                        R58 K48 [UDim.new]
      620 LOADN                            R59 0
      621 LOADN                            R60 0
      622 CALL                             R58 2 1
      623 SETTABLEKS                       R58 R57 K42 ["PaddingBottom"]
      625 GETIMPORT                        R58 K48 [UDim.new]
      627 LOADN                            R59 0
      628 LOADN                            R60 0
      629 CALL                             R58 2 1
      630 SETTABLEKS                       R58 R57 K43 ["PaddingLeft"]
      632 GETIMPORT                        R58 K48 [UDim.new]
      634 LOADN                            R59 0
      635 GETTABLEKS                       R60 R1 K49 ["Padding"]
      637 GETTABLEKS                       R60 R60 K50 ["Small"]
      639 CALL                             R58 2 1
      640 SETTABLEKS                       R58 R57 K44 ["PaddingRight"]
      642 CALL                             R55 2 1
      643 SETTABLEKS                       R55 R53 K49 ["Padding"]
      645 GETTABLEKS                       R55 R47 K51 ["keywordMatchesExisting"]
      647 GETUPVAL                         R56 7
      648 GETUPVAL                         R58 8
      649 GETTABLEKS                       R58 R58 K52 ["EmptyNoMatch"]
      651 DUPTABLE                         R59 K54 [{"keyword"}]
      652 GETUPVAL                         R60 3
      653 GETTABLEKS                       R60 R60 K55 ["EscapeRichText"]
      655 MOVE                             R61 R8
      656 CALL                             R60 1 1
      657 SETTABLEKS                       R60 R59 K53 ["keyword"]
      659 NAMECALL                         R56 R56 K56 ["FormatByKey"]
      661 CALL                             R56 3 1
      662 LOADB                            R57 0
      663 JUMPIFEQKS                       R8 K3 [""] ; [+2]
      665 NOT                              R57 R55
      666 GETUPVAL                         R58 2
      667 GETTABLEKS                       R58 R58 K39 ["createElement"]
      669 GETUPVAL                         R59 22
      670 DUPTABLE                         R60 K58 [{"tag", "Size"}]
      671 GETTABLEKS                       R62 R0 K0 ["Size"]
      673 JUMPIFNOT                        R62 ; [+2]
      674 LOADK                            R61 K59 ["col"]
      675 JUMP                             ; [+1]
      676 LOADK                            R61 K60 ["col size-full"]
      677 SETTABLEKS                       R61 R60 K57 ["tag"]
      679 GETTABLEKS                       R61 R0 K0 ["Size"]
      681 SETTABLEKS                       R61 R60 K0 ["Size"]
      683 DUPTABLE                         R61 K65 [{"FlagsHeader", "Flags", "Footer", "Snackbar"}]
      684 GETUPVAL                         R62 2
      685 GETTABLEKS                       R62 R62 K39 ["createElement"]
      687 GETUPVAL                         R63 30
      688 DUPTABLE                         R64 K76 [{"columnSort", "onSort", "onSearchChanged", "onSearchFocusLost", "filterOverrides", "onFilterOverrides", "hasOverrides", "canOpenFile", "onOpenFile", "onCopyOverrides", "onClearOverrides"}]
      689 SETTABLEKS                       R9 R64 K21 ["columnSort"]
      691 SETTABLEKS                       R11 R64 K66 ["onSort"]
      693 SETTABLEKS                       R7 R64 K67 ["onSearchChanged"]
      695 SETTABLEKS                       R33 R64 K68 ["onSearchFocusLost"]
      697 SETTABLEKS                       R13 R64 K69 ["filterOverrides"]
      699 SETTABLEKS                       R14 R64 K70 ["onFilterOverrides"]
      701 SETTABLEKS                       R51 R64 K71 ["hasOverrides"]
      703 GETUPVAL                         R65 12
      704 GETTABLEKS                       R65 R65 K77 ["CanOpenOverridesFile"]
      706 SETTABLEKS                       R65 R64 K72 ["canOpenFile"]
      708 SETTABLEKS                       R28 R64 K73 ["onOpenFile"]
      710 SETTABLEKS                       R22 R64 K74 ["onCopyOverrides"]
      712 SETTABLEKS                       R29 R64 K75 ["onClearOverrides"]
      714 CALL                             R62 2 1
      715 SETTABLEKS                       R62 R61 K61 ["FlagsHeader"]
      717 GETUPVAL                         R62 2
      718 GETTABLEKS                       R62 R62 K39 ["createElement"]
      720 GETUPVAL                         R63 22
      721 DUPTABLE                         R64 K82 [{["tag"], ["LayoutOrder"] = 3, ["testId"] = "flag-editor-container"}]
      722 NEWTABLE                         R65 2 0
      724 LOADB                            R66 1
      725 SETTABLEKS                       R66 R65 K83 ["size-full-0 fill"]
      727 SETTABLEKS                       R57 R65 K84 ["col align-x-center align-y-center gap-small"]
      729 SETTABLEKS                       R65 R64 K57 ["tag"]
      731 DUPTABLE                         R65 K86 [{"Contents"}]
      732 JUMPIFNOT                        R57 ; [+72]
      733 GETUPVAL                         R66 2
      734 GETTABLEKS                       R66 R66 K39 ["createElement"]
      736 GETUPVAL                         R67 2
      737 GETTABLEKS                       R67 R67 K87 ["Fragment"]
      739 LOADNIL                          R68
      740 DUPTABLE                         R69 K91 [{"Pictogram", "Text", "Button"}]
      741 GETUPVAL                         R70 2
      742 GETTABLEKS                       R70 R70 K39 ["createElement"]
      744 GETUPVAL                         R71 31
      745 DUPTABLE                         R72 K94 [{["Image"] = "icons/graphic/error_xlarge", [2], ["LayoutOrder"] = 1}]
      746 GETIMPORT                        R73 K97 [UDim2.fromOffset]
      748 GETTABLEKS                       R74 R1 K0 ["Size"]
      750 GETTABLEKS                       R74 R74 K98 ["Size_2400"]
      752 GETTABLEKS                       R75 R1 K0 ["Size"]
      754 GETTABLEKS                       R75 R75 K98 ["Size_2400"]
      756 CALL                             R73 2 1
      757 SETTABLEKS                       R73 R72 K0 ["Size"]
      759 CALL                             R70 2 1
      760 SETTABLEKS                       R70 R69 K88 ["Pictogram"]
      762 GETUPVAL                         R70 2
      763 GETTABLEKS                       R70 R70 K39 ["createElement"]
      765 GETUPVAL                         R71 32
      766 DUPTABLE                         R72 K106 [{["Text"], ["RichText"] = True, ["TextWrapped"] = True, ["TextTruncate"], ["LayoutOrder"] = 2, ["tag"] = "size-full-0 auto-y text-body-medium text-align-x-center content-default", ["testId"] = "flag-editor-container-text"}]
      767 SETTABLEKS                       R56 R72 K89 ["Text"]
      769 GETIMPORT                        R73 K109 [Enum.TextTruncate.None]
      771 SETTABLEKS                       R73 R72 K102 ["TextTruncate"]
      773 CALL                             R70 2 1
      774 SETTABLEKS                       R70 R69 K89 ["Text"]
      776 GETUPVAL                         R70 2
      777 GETTABLEKS                       R70 R70 K39 ["createElement"]
      779 GETUPVAL                         R71 33
      780 DUPTABLE                         R72 K116 [{["text"], ["icon"] = "plus-small", ["size"], ["onActivated"], ["LayoutOrder"] = 3, ["testId"] = "flag-editor-container-button"}]
      781 GETUPVAL                         R73 7
      782 GETUPVAL                         R75 8
      783 GETTABLEKS                       R75 R75 K117 ["RowAddOverride"]
      785 NAMECALL                         R73 R73 K56 ["FormatByKey"]
      787 CALL                             R73 2 1
      788 SETTABLEKS                       R73 R72 K110 ["text"]
      790 GETUPVAL                         R73 34
      791 GETTABLEKS                       R73 R73 K50 ["Small"]
      793 SETTABLEKS                       R73 R72 K113 ["size"]
      795 NEWCLOSURE                       R73 P26
      796 CAPTURE                          VAL R32
      797 CAPTURE                          VAL R8
      798 SETTABLEKS                       R73 R72 K114 ["onActivated"]
      800 CALL                             R70 2 1
      801 SETTABLEKS                       R70 R69 K90 ["Button"]
      803 CALL                             R66 3 1
      804 JUMP                             ; [+62]
      805 GETUPVAL                         R66 2
      806 GETTABLEKS                       R66 R66 K39 ["createElement"]
      808 LOADK                            R67 K118 ["ScrollingFrame"]
      809 DUPTABLE                         R68 K127 [{[1], ["BackgroundTransparency"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["ScrollingDirection"], ["ScrollBarThickness"], ["ScrollBarImageTransparency"], ["ScrollBarImageColor3"], ["ref"]}]
      810 GETIMPORT                        R69 K129 [UDim2.fromScale]
      812 LOADN                            R70 1
      813 LOADN                            R71 1
      814 CALL                             R69 2 1
      815 SETTABLEKS                       R69 R68 K0 ["Size"]
      817 GETTABLEKS                       R69 R1 K130 ["Color"]
      819 GETTABLEKS                       R69 R69 K131 ["Surface"]
      821 GETTABLEKS                       R69 R69 K132 ["Surface_0"]
      823 GETTABLEKS                       R69 R69 K133 ["Transparency"]
      825 SETTABLEKS                       R69 R68 K119 ["BackgroundTransparency"]
      827 GETTABLEKS                       R69 R1 K130 ["Color"]
      829 GETTABLEKS                       R69 R69 K131 ["Surface"]
      831 GETTABLEKS                       R69 R69 K132 ["Surface_0"]
      833 GETTABLEKS                       R69 R69 K134 ["Color3"]
      835 SETTABLEKS                       R69 R68 K120 ["BackgroundColor3"]
      837 GETIMPORT                        R69 K136 [Enum.ScrollingDirection.Y]
      839 SETTABLEKS                       R69 R68 K122 ["ScrollingDirection"]
      841 SETTABLEKS                       R50 R68 K123 ["ScrollBarThickness"]
      843 GETTABLEKS                       R69 R1 K130 ["Color"]
      845 GETTABLEKS                       R69 R69 K131 ["Surface"]
      847 GETTABLEKS                       R69 R69 K137 ["Surface_300"]
      849 GETTABLEKS                       R69 R69 K133 ["Transparency"]
      851 SETTABLEKS                       R69 R68 K124 ["ScrollBarImageTransparency"]
      853 GETTABLEKS                       R69 R1 K130 ["Color"]
      855 GETTABLEKS                       R69 R69 K131 ["Surface"]
      857 GETTABLEKS                       R69 R69 K137 ["Surface_300"]
      859 GETTABLEKS                       R69 R69 K134 ["Color3"]
      861 SETTABLEKS                       R69 R68 K125 ["ScrollBarImageColor3"]
      863 SETTABLEKS                       R19 R68 K126 ["ref"]
      865 MOVE                             R69 R53
      866 CALL                             R66 3 1
      867 SETTABLEKS                       R66 R65 K85 ["Contents"]
      869 CALL                             R62 3 1
      870 SETTABLEKS                       R62 R61 K62 ["Flags"]
      872 GETUPVAL                         R62 2
      873 GETTABLEKS                       R62 R62 K39 ["createElement"]
      875 GETUPVAL                         R63 22
      876 DUPTABLE                         R64 K140 [{["tag"] = "row size-full-0 auto-y align-y-center align-x-right gap-small padding-small bg-surface-0", ["LayoutOrder"] = 4}]
      877 DUPTABLE                         R65 K144 [{"Cancel", "Apply", "Save"}]
      878 GETUPVAL                         R66 2
      879 GETTABLEKS                       R66 R66 K39 ["createElement"]
      881 GETUPVAL                         R67 33
      882 DUPTABLE                         R68 K147 [{["text"], ["size"], ["variant"], ["onActivated"], ["LayoutOrder"] = 1, ["testId"] = "flag-editor-footer-cancel"}]
      883 GETUPVAL                         R69 7
      884 GETUPVAL                         R71 8
      885 GETTABLEKS                       R71 R71 K148 ["FooterCancel"]
      887 NAMECALL                         R69 R69 K56 ["FormatByKey"]
      889 CALL                             R69 2 1
      890 SETTABLEKS                       R69 R68 K110 ["text"]
      892 GETUPVAL                         R69 34
      893 GETTABLEKS                       R69 R69 K149 ["XSmall"]
      895 SETTABLEKS                       R69 R68 K113 ["size"]
      897 GETUPVAL                         R69 35
      898 GETTABLEKS                       R69 R69 K150 ["Standard"]
      900 SETTABLEKS                       R69 R68 K145 ["variant"]
      902 SETTABLEKS                       R24 R68 K114 ["onActivated"]
      904 CALL                             R66 2 1
      905 SETTABLEKS                       R66 R65 K141 ["Cancel"]
      907 GETUPVAL                         R66 2
      908 GETTABLEKS                       R66 R66 K39 ["createElement"]
      910 GETUPVAL                         R67 33
      911 DUPTABLE                         R68 K153 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["LayoutOrder"] = 2, ["testId"] = "flag-editor-footer-apply"}]
      912 GETUPVAL                         R69 7
      913 GETUPVAL                         R71 8
      914 GETTABLEKS                       R71 R71 K154 ["FooterApply"]
      916 NAMECALL                         R69 R69 K56 ["FormatByKey"]
      918 CALL                             R69 2 1
      919 SETTABLEKS                       R69 R68 K110 ["text"]
      921 GETUPVAL                         R69 34
      922 GETTABLEKS                       R69 R69 K149 ["XSmall"]
      924 SETTABLEKS                       R69 R68 K113 ["size"]
      926 GETUPVAL                         R69 35
      927 GETTABLEKS                       R69 R69 K155 ["Alert"]
      929 SETTABLEKS                       R69 R68 K145 ["variant"]
      931 NOT                              R69 R52
      932 SETTABLEKS                       R69 R68 K151 ["isDisabled"]
      934 SETTABLEKS                       R26 R68 K114 ["onActivated"]
      936 CALL                             R66 2 1
      937 SETTABLEKS                       R66 R65 K142 ["Apply"]
      939 GETUPVAL                         R66 2
      940 GETTABLEKS                       R66 R66 K39 ["createElement"]
      942 GETUPVAL                         R67 33
      943 DUPTABLE                         R68 K157 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["LayoutOrder"] = 3, ["testId"] = "flag-editor-footer-save"}]
      944 GETUPVAL                         R69 7
      945 GETUPVAL                         R71 8
      946 GETTABLEKS                       R71 R71 K158 ["FooterSave"]
      948 NAMECALL                         R69 R69 K56 ["FormatByKey"]
      950 CALL                             R69 2 1
      951 SETTABLEKS                       R69 R68 K110 ["text"]
      953 GETUPVAL                         R69 34
      954 GETTABLEKS                       R69 R69 K149 ["XSmall"]
      956 SETTABLEKS                       R69 R68 K113 ["size"]
      958 GETUPVAL                         R69 35
      959 GETTABLEKS                       R69 R69 K159 ["Emphasis"]
      961 SETTABLEKS                       R69 R68 K145 ["variant"]
      963 NOT                              R69 R52
      964 SETTABLEKS                       R69 R68 K151 ["isDisabled"]
      966 SETTABLEKS                       R27 R68 K114 ["onActivated"]
      968 CALL                             R66 2 1
      969 SETTABLEKS                       R66 R65 K143 ["Save"]
      971 CALL                             R62 3 1
      972 SETTABLEKS                       R62 R61 K63 ["Footer"]
      974 GETUPVAL                         R62 2
      975 GETTABLEKS                       R62 R62 K39 ["createElement"]
      977 LOADK                            R63 K160 ["Folder"]
      978 NEWTABLE                         R64 0 0
      980 DUPTABLE                         R65 K162 [{"Notice"}]
      981 GETUPVAL                         R66 2
      982 GETTABLEKS                       R66 R66 K39 ["createElement"]
      984 GETUPVAL                         R67 36
      985 GETTABLEKS                       R67 R67 K64 ["Snackbar"]
      987 CALL                             R66 1 1
      988 SETTABLEKS                       R66 R65 K161 ["Notice"]
      990 CALL                             R62 3 1
      991 SETTABLEKS                       R62 R61 K64 ["Snackbar"]
      993 CALL                             R58 3 -1
      994 CLOSEUPVALS                      R40
      995 RETURN                           R58 -1

PROTO_53:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Provider"]
        6 NEWTABLE                         R3 0 0
        8 DUPTABLE                         R4 K3 [{"Editor"}]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K0 ["createElement"]
       12 GETUPVAL                         R6 2
       13 MOVE                             R7 R0
       14 CALL                             R5 2 1
       15 SETTABLEKS                       R5 R4 K2 ["Editor"]
       17 CALL                             R1 3 -1
       18 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Dash"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Cryo"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["React"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["VirtualizedList"]
       28 CALL                             R5 1 1
       29 GETTABLEKS                       R6 R5 K11 ["Hooks"]
       31 GETTABLEKS                       R6 R6 K12 ["useVirtualizedList"]
       33 GETIMPORT                        R7 K6 [require]
       35 GETTABLEKS                       R8 R1 K13 ["Foundation"]
       37 CALL                             R7 1 1
       38 GETTABLEKS                       R8 R7 K14 ["Button"]
       40 GETTABLEKS                       R9 R7 K15 ["Dropdown"]
       42 GETTABLEKS                       R9 R9 K16 ["Root"]
       44 GETTABLEKS                       R10 R7 K17 ["IconButton"]
       46 GETTABLEKS                       R11 R7 K18 ["Image"]
       48 GETTABLEKS                       R12 R7 K19 ["Text"]
       50 GETTABLEKS                       R13 R7 K20 ["TextInput"]
       52 GETTABLEKS                       R14 R7 K21 ["Tooltip"]
       54 GETTABLEKS                       R15 R7 K22 ["View"]
       56 GETTABLEKS                       R16 R7 K23 ["Enums"]
       58 GETTABLEKS                       R16 R16 K24 ["ButtonSize"]
       60 GETTABLEKS                       R17 R7 K23 ["Enums"]
       62 GETTABLEKS                       R17 R17 K25 ["ButtonVariant"]
       64 GETTABLEKS                       R18 R7 K23 ["Enums"]
       66 GETTABLEKS                       R18 R18 K26 ["InputSize"]
       68 GETTABLEKS                       R19 R7 K23 ["Enums"]
       70 GETTABLEKS                       R19 R19 K27 ["InputVariant"]
       72 GETTABLEKS                       R20 R7 K23 ["Enums"]
       74 GETTABLEKS                       R20 R20 K28 ["PopoverAlign"]
       76 GETTABLEKS                       R21 R7 K23 ["Enums"]
       78 GETTABLEKS                       R21 R21 K29 ["PopoverSide"]
       80 GETTABLEKS                       R22 R7 K11 ["Hooks"]
       82 GETTABLEKS                       R22 R22 K30 ["useTokens"]
       84 GETIMPORT                        R23 K32 [game]
       86 LOADK                            R25 K33 ["HttpService"]
       87 NAMECALL                         R23 R23 K34 ["GetService"]
       89 CALL                             R23 2 1
       90 GETIMPORT                        R24 K32 [game]
       92 LOADK                            R26 K35 ["StudioService"]
       93 NAMECALL                         R24 R24 K34 ["GetService"]
       95 CALL                             R24 2 1
       96 DUPTABLE                         R25 K37 [{"copy"}]
       97 DUPCLOSURE                       R26 K38 [PROTO_0]
       98 CAPTURE                          VAL R24
       99 SETTABLEKS                       R26 R25 K36 ["copy"]
      101 GETIMPORT                        R26 K6 [require]
      103 GETTABLEKS                       R27 R0 K39 ["Flags"]
      105 CALL                             R26 1 1
      106 GETIMPORT                        R27 K6 [require]
      108 GETTABLEKS                       R28 R0 K40 ["Settings"]
      110 CALL                             R27 1 1
      111 GETIMPORT                        R28 K6 [require]
      113 GETIMPORT                        R29 K1 [script]
      115 GETTABLEKS                       R29 R29 K4 ["Parent"]
      117 GETTABLEKS                       R29 R29 K41 ["FlagEditorHeader"]
      119 CALL                             R28 1 1
      120 GETIMPORT                        R29 K6 [require]
      122 GETIMPORT                        R30 K1 [script]
      124 GETTABLEKS                       R30 R30 K4 ["Parent"]
      126 GETTABLEKS                       R30 R30 K42 ["FlagRow"]
      128 CALL                             R29 1 1
      129 GETIMPORT                        R30 K6 [require]
      131 GETTABLEKS                       R31 R0 K11 ["Hooks"]
      133 GETTABLEKS                       R31 R31 K43 ["useSnackbar"]
      135 CALL                             R30 1 1
      136 GETTABLEKS                       R31 R30 K43 ["useSnackbar"]
      138 GETIMPORT                        R32 K6 [require]
      140 GETIMPORT                        R33 K1 [script]
      142 GETTABLEKS                       R33 R33 K4 ["Parent"]
      144 GETTABLEKS                       R33 R33 K44 ["FlagValueInput"]
      146 CALL                             R32 1 1
      147 GETIMPORT                        R33 K6 [require]
      149 GETTABLEKS                       R34 R0 K45 ["FlagUtils"]
      151 CALL                             R33 1 1
      152 GETIMPORT                        R34 K6 [require]
      154 GETTABLEKS                       R35 R0 K46 ["Util"]
      156 GETTABLEKS                       R35 R35 K47 ["Localization"]
      158 GETTABLEKS                       R35 R35 K48 ["Translator"]
      160 CALL                             R34 1 1
      161 GETIMPORT                        R35 K6 [require]
      163 GETTABLEKS                       R36 R0 K46 ["Util"]
      165 GETTABLEKS                       R36 R36 K47 ["Localization"]
      167 GETTABLEKS                       R36 R36 K49 ["Constants"]
      169 CALL                             R35 1 1
      170 GETIMPORT                        R36 K6 [require]
      172 GETTABLEKS                       R37 R0 K23 ["Enums"]
      174 GETTABLEKS                       R37 R37 K50 ["FlagType"]
      176 CALL                             R36 1 1
      177 GETIMPORT                        R37 K6 [require]
      179 GETTABLEKS                       R38 R0 K23 ["Enums"]
      181 GETTABLEKS                       R38 R38 K51 ["FlagValueType"]
      183 CALL                             R37 1 1
      184 NEWTABLE                         R38 0 0
      186 GETIMPORT                        R39 K53 [pairs]
      188 MOVE                             R40 R37
      189 CALL                             R39 1 3
      190 FORGPREP_NEXT                    R39
      191 NEWTABLE                         R44 0 3
      193 GETTABLEKS                       R47 R36 K54 ["Static"]
      195 GETTABLEKS                       R48 R36 K55 ["Dynamic"]
      197 GETTABLEKS                       R49 R36 K56 ["Sync"]
      199 SETLIST                          R44 R47 3 [1]
      201 LOADNIL                          R45
      202 LOADNIL                          R46
      203 FORGPREP                         R44
      204 GETTABLEKS                       R49 R33 K57 ["FormatFlagType"]
      206 DUPTABLE                         R50 K60 [{"type", "valueType"}]
      207 SETTABLEKS                       R48 R50 K58 ["type"]
      209 SETTABLEKS                       R43 R50 K59 ["valueType"]
      211 CALL                             R49 1 1
      212 DUPTABLE                         R52 K63 [{"id", "text", "type", "valueType"}]
      213 SETTABLEKS                       R49 R52 K61 ["id"]
      215 SETTABLEKS                       R49 R52 K62 ["text"]
      217 SETTABLEKS                       R48 R52 K58 ["type"]
      219 SETTABLEKS                       R43 R52 K59 ["valueType"]
      221 FASTCALL2                        TABLE_INSERT R38 R52 ; [+4]
      223 MOVE                             R51 R38
      224 GETIMPORT                        R50 K66 [table.insert]
      226 CALL                             R50 2 0
      227 FORGLOOP                         R44 2 ; [-24]
      229 FORGLOOP                         R39 2 ; [-39]
      231 GETIMPORT                        R39 K68 [table.sort]
      233 MOVE                             R40 R38
      234 DUPCLOSURE                       R41 K69 [PROTO_1]
      235 CALL                             R39 2 0
      236 DUPCLOSURE                       R39 K70 [PROTO_2]
      237 CAPTURE                          VAL R38
      238 GETIMPORT                        R40 K6 [require]
      240 GETTABLEKS                       R41 R0 K23 ["Enums"]
      242 GETTABLEKS                       R41 R41 K71 ["OverrideStatus"]
      244 CALL                             R40 1 1
      245 GETIMPORT                        R41 K6 [require]
      247 GETTABLEKS                       R42 R0 K23 ["Enums"]
      249 GETTABLEKS                       R42 R42 K72 ["SortColumn"]
      251 CALL                             R41 1 1
      252 GETIMPORT                        R42 K6 [require]
      254 GETTABLEKS                       R43 R0 K23 ["Enums"]
      256 GETTABLEKS                       R43 R43 K73 ["SortDirection"]
      258 CALL                             R42 1 1
      259 DUPCLOSURE                       R43 K74 [PROTO_3]
      260 CAPTURE                          VAL R26
      261 DUPCLOSURE                       R44 K75 [PROTO_4]
      262 CAPTURE                          VAL R33
      263 DUPCLOSURE                       R45 K76 [PROTO_5]
      264 DUPCLOSURE                       R46 K77 [PROTO_7]
      265 CAPTURE                          VAL R41
      266 DUPCLOSURE                       R47 K78 [PROTO_52]
      267 CAPTURE                          VAL R22
      268 CAPTURE                          VAL R31
      269 CAPTURE                          VAL R4
      270 CAPTURE                          VAL R33
      271 CAPTURE                          VAL R41
      272 CAPTURE                          VAL R42
      273 CAPTURE                          VAL R25
      274 CAPTURE                          VAL R34
      275 CAPTURE                          VAL R35
      276 CAPTURE                          VAL R23
      277 CAPTURE                          VAL R43
      278 CAPTURE                          VAL R2
      279 CAPTURE                          VAL R27
      280 CAPTURE                          VAL R3
      281 CAPTURE                          VAL R36
      282 CAPTURE                          VAL R40
      283 CAPTURE                          VAL R29
      284 CAPTURE                          VAL R14
      285 CAPTURE                          VAL R21
      286 CAPTURE                          VAL R20
      287 CAPTURE                          VAL R10
      288 CAPTURE                          VAL R18
      289 CAPTURE                          VAL R15
      290 CAPTURE                          VAL R9
      291 CAPTURE                          VAL R38
      292 CAPTURE                          VAL R19
      293 CAPTURE                          VAL R13
      294 CAPTURE                          VAL R32
      295 CAPTURE                          VAL R46
      296 CAPTURE                          VAL R6
      297 CAPTURE                          VAL R28
      298 CAPTURE                          VAL R11
      299 CAPTURE                          VAL R12
      300 CAPTURE                          VAL R8
      301 CAPTURE                          VAL R16
      302 CAPTURE                          VAL R17
      303 CAPTURE                          VAL R30
      304 DUPCLOSURE                       R48 K79 [PROTO_53]
      305 CAPTURE                          VAL R4
      306 CAPTURE                          VAL R30
      307 CAPTURE                          VAL R47
      308 RETURN                           R48 1
