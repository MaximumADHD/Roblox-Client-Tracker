PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETIMPORT                        R2 K2 [string.split]
        4 MOVE                             R3 R0
        5 LOADK                            R4 K3 ["\n"]
        6 CALL                             R2 2 3
        7 FORGPREP                         R2
        8 GETIMPORT                        R7 K5 [string.match]
       10 MOVE                             R8 R6
       11 LOADK                            R9 K6 ["^%s*(.-)%s*$"]
       12 CALL                             R7 2 1
       13 JUMPIFNOTEQKNIL                  R7 ; [+2]
       15 LOADB                            R9 0 +1
       16 LOADB                            R9 1
       17 FASTCALL2K                       ASSERT R9 K7 ; [+4]
       19 LOADK                            R10 K7 ["Luau cannot infer string pattern counts"]
       20 GETIMPORT                        R8 K9 [assert]
       22 CALL                             R8 2 0
       23 JUMPIFEQKS                       R7 K10 [""] ; [+8]
       25 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       27 MOVE                             R9 R1
       28 MOVE                             R10 R7
       29 GETIMPORT                        R8 K13 [table.insert]
       31 CALL                             R8 2 0
       32 FORGLOOP                         R2 2 ; [-25]
       34 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["names"]
        3 JUMPIFNOT                        R1 ; [+8]
        4 GETIMPORT                        R0 K3 [table.concat]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["names"]
        9 LOADK                            R2 K4 ["\n"]
       10 CALL                             R0 2 1
       11 RETURN                           R0 1
       12 LOADK                            R0 K5 [""]
       13 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["onApplied"]
        5 GETUPVAL                         R1 2
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R2 R0 K1 ["testId"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["useState"]
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R0
       11 CALL                             R3 1 2
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K3 ["useMemo"]
       15 NEWCLOSURE                       R6 P1
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          VAL R3
       18 NEWTABLE                         R7 0 1
       20 MOVE                             R8 R3
       21 SETLIST                          R7 R8 1 [1]
       23 CALL                             R5 2 1
       24 LENGTH                           R7 R5
       25 GETTABLEKS                       R8 R0 K4 ["maxCount"]
       27 JUMPIFLT                         R8 R7 ; [+2]
       29 LOADB                            R6 0 +1
       30 LOADB                            R6 1
       31 LOADB                            R7 0
       32 LENGTH                           R8 R5
       33 LOADN                            R9 0
       34 JUMPIFNOTLT                      R9 R8 ; [+2]
       36 NOT                              R7 R6
       37 GETUPVAL                         R8 0
       38 GETTABLEKS                       R8 R8 K5 ["useEventCallback"]
       40 NEWCLOSURE                       R9 P2
       41 CAPTURE                          VAL R7
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R5
       44 CALL                             R8 1 1
       45 GETUPVAL                         R9 1
       46 GETTABLEKS                       R9 R9 K6 ["createElement"]
       48 GETUPVAL                         R10 3
       49 GETTABLEKS                       R10 R10 K7 ["View"]
       51 DUPTABLE                         R11 K11 [{["tag"] = "col gap-medium auto-y padding-medium", ["Size"], ["testId"]}]
       52 GETIMPORT                        R12 K14 [UDim2.fromOffset]
       54 LOADN                            R13 280
       55 LOADN                            R14 0
       56 CALL                             R12 2 1
       57 SETTABLEKS                       R12 R11 K10 ["Size"]
       59 SETTABLEKS                       R2 R11 K1 ["testId"]
       61 DUPTABLE                         R12 K18 [{"Title", "Input", "Actions"}]
       62 GETUPVAL                         R13 1
       63 GETTABLEKS                       R13 R13 K6 ["createElement"]
       65 GETUPVAL                         R14 3
       66 GETTABLEKS                       R14 R14 K19 ["Text"]
       68 DUPTABLE                         R15 K23 [{["Text"] = "Name parts", ["tag"] = "size-full-0 auto-y text-title-small text-align-x-left content-emphasis", ["LayoutOrder"]}]
       69 MOVE                             R16 R1
       70 CALL                             R16 0 1
       71 SETTABLEKS                       R16 R15 K22 ["LayoutOrder"]
       73 CALL                             R13 2 1
       74 SETTABLEKS                       R13 R12 K15 ["Title"]
       76 GETUPVAL                         R13 1
       77 GETTABLEKS                       R13 R13 K6 ["createElement"]
       79 GETUPVAL                         R14 3
       80 GETTABLEKS                       R14 R14 K24 ["TextArea"]
       82 DUPTABLE                         R15 K37 [{["label"] = "", ["text"], ["placeholder"] = "Body\nLeft wheel\nRight wheel", ["onChanged"], ["numLines"] = 4, ["size"], ["hint"], ["hasError"], ["width"], ["testId"], ["LayoutOrder"]}]
       83 SETTABLEKS                       R3 R15 K27 ["text"]
       85 SETTABLEKS                       R4 R15 K30 ["onChanged"]
       87 GETUPVAL                         R16 3
       88 GETTABLEKS                       R16 R16 K38 ["Enums"]
       90 GETTABLEKS                       R16 R16 K39 ["InputSize"]
       92 GETTABLEKS                       R16 R16 K40 ["XSmall"]
       94 SETTABLEKS                       R16 R15 K33 ["size"]
       96 LOADK                            R16 K41 ["Enter 1–%* part names, one per line."]
       97 GETTABLEKS                       R18 R0 K4 ["maxCount"]
       99 NAMECALL                         R16 R16 K42 ["format"]
      101 CALL                             R16 2 1
      102 SETTABLEKS                       R16 R15 K34 ["hint"]
      104 SETTABLEKS                       R6 R15 K35 ["hasError"]
      106 GETIMPORT                        R16 K45 [UDim.new]
      108 LOADN                            R17 1
      109 LOADN                            R18 0
      110 CALL                             R16 2 1
      111 SETTABLEKS                       R16 R15 K36 ["width"]
      113 JUMPIFNOT                        R2 ; [+6]
      114 LOADK                            R16 K46 ["%*--input"]
      115 MOVE                             R18 R2
      116 NAMECALL                         R16 R16 K42 ["format"]
      118 CALL                             R16 2 1
      119 JUMP                             ; [+1]
      120 LOADNIL                          R16
      121 SETTABLEKS                       R16 R15 K1 ["testId"]
      123 MOVE                             R16 R1
      124 CALL                             R16 0 1
      125 SETTABLEKS                       R16 R15 K22 ["LayoutOrder"]
      127 CALL                             R13 2 1
      128 SETTABLEKS                       R13 R12 K16 ["Input"]
      130 GETUPVAL                         R13 1
      131 GETTABLEKS                       R13 R13 K6 ["createElement"]
      133 GETUPVAL                         R14 3
      134 GETTABLEKS                       R14 R14 K7 ["View"]
      136 DUPTABLE                         R15 K48 [{["tag"] = "row align-x-right align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      137 MOVE                             R16 R1
      138 CALL                             R16 0 1
      139 SETTABLEKS                       R16 R15 K22 ["LayoutOrder"]
      141 DUPTABLE                         R16 K51 [{"Cancel", "Apply"}]
      142 GETUPVAL                         R17 1
      143 GETTABLEKS                       R17 R17 K6 ["createElement"]
      145 GETUPVAL                         R18 3
      146 GETTABLEKS                       R18 R18 K52 ["Button"]
      148 DUPTABLE                         R19 K56 [{["text"] = "Cancel", ["onActivated"], ["size"], ["variant"], ["testId"], ["LayoutOrder"] = 1}]
      149 GETTABLEKS                       R20 R0 K57 ["onCancelled"]
      151 SETTABLEKS                       R20 R19 K53 ["onActivated"]
      153 GETUPVAL                         R20 3
      154 GETTABLEKS                       R20 R20 K38 ["Enums"]
      156 GETTABLEKS                       R20 R20 K39 ["InputSize"]
      158 GETTABLEKS                       R20 R20 K58 ["Small"]
      160 SETTABLEKS                       R20 R19 K33 ["size"]
      162 GETUPVAL                         R20 3
      163 GETTABLEKS                       R20 R20 K38 ["Enums"]
      165 GETTABLEKS                       R20 R20 K59 ["ButtonVariant"]
      167 GETTABLEKS                       R20 R20 K60 ["Utility"]
      169 SETTABLEKS                       R20 R19 K54 ["variant"]
      171 JUMPIFNOT                        R2 ; [+6]
      172 LOADK                            R20 K61 ["%*--cancel"]
      173 MOVE                             R22 R2
      174 NAMECALL                         R20 R20 K42 ["format"]
      176 CALL                             R20 2 1
      177 JUMP                             ; [+1]
      178 LOADNIL                          R20
      179 SETTABLEKS                       R20 R19 K1 ["testId"]
      181 CALL                             R17 2 1
      182 SETTABLEKS                       R17 R16 K49 ["Cancel"]
      184 GETUPVAL                         R17 1
      185 GETTABLEKS                       R17 R17 K6 ["createElement"]
      187 GETUPVAL                         R18 3
      188 GETTABLEKS                       R18 R18 K52 ["Button"]
      190 DUPTABLE                         R19 K64 [{["text"] = "Apply", ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["testId"], ["LayoutOrder"] = 2}]
      191 SETTABLEKS                       R8 R19 K53 ["onActivated"]
      193 NOT                              R20 R7
      194 SETTABLEKS                       R20 R19 K62 ["isDisabled"]
      196 GETUPVAL                         R20 3
      197 GETTABLEKS                       R20 R20 K38 ["Enums"]
      199 GETTABLEKS                       R20 R20 K39 ["InputSize"]
      201 GETTABLEKS                       R20 R20 K58 ["Small"]
      203 SETTABLEKS                       R20 R19 K33 ["size"]
      205 GETUPVAL                         R20 3
      206 GETTABLEKS                       R20 R20 K38 ["Enums"]
      208 GETTABLEKS                       R20 R20 K59 ["ButtonVariant"]
      210 GETTABLEKS                       R20 R20 K65 ["Standard"]
      212 SETTABLEKS                       R20 R19 K54 ["variant"]
      214 JUMPIFNOT                        R2 ; [+6]
      215 LOADK                            R20 K66 ["%*--apply"]
      216 MOVE                             R22 R2
      217 NAMECALL                         R20 R20 K42 ["format"]
      219 CALL                             R20 2 1
      220 JUMP                             ; [+1]
      221 LOADNIL                          R20
      222 SETTABLEKS                       R20 R19 K1 ["testId"]
      224 CALL                             R17 2 1
      225 SETTABLEKS                       R17 R16 K50 ["Apply"]
      227 CALL                             R13 3 1
      228 SETTABLEKS                       R13 R12 K17 ["Actions"]
      230 CALL                             R9 3 -1
      231 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ReactUtils"]
       23 CALL                             R4 1 1
       24 DUPCLOSURE                       R5 K10 [PROTO_0]
       25 DUPCLOSURE                       R6 K11 [PROTO_4]
       26 CAPTURE                          VAL R4
       27 CAPTURE                          VAL R3
       28 CAPTURE                          VAL R5
       29 CAPTURE                          VAL R2
       30 GETTABLEKS                       R7 R3 K12 ["memo"]
       32 MOVE                             R8 R6
       33 CALL                             R7 1 -1
       34 RETURN                           R7 -1
