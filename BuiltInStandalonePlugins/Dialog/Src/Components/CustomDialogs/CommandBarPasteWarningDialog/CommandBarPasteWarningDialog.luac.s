PROTO_0:
        0 LOADB                            R3 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R5 R0
        3 GETIMPORT                        R4 K1 [type]
        5 CALL                             R4 1 1
        6 JUMPIFNOTEQKS                    R4 K2 ["number"] ; [+7]
        8 FASTCALL1                        MATH_ISNAN R0 ; [+3]
        9 MOVE                             R5 R0
       10 GETIMPORT                        R4 K5 [math.isnan]
       12 CALL                             R4 1 1
       13 NOT                              R3 R4
       14 JUMPIF                           R3 ; [+1]
       15 RETURN                           R1 1
       16 FASTCALL1                        MATH_ROUND R0 ; [+3]
       17 MOVE                             R6 R0
       18 GETIMPORT                        R5 K7 [math.round]
       20 CALL                             R5 1 1
       21 FASTCALL3                        MATH_CLAMP R5 R1 R2
       23 MOVE                             R6 R1
       24 MOVE                             R7 R2
       25 GETIMPORT                        R4 K9 [math.clamp]
       27 CALL                             R4 3 1
       28 RETURN                           R4 1

PROTO_1:
        0 MOVE                             R3 R1
        1 JUMPIFNOT                        R3 ; [+2]
        2 GETTABLEKS                       R3 R1 K0 ["phraseLevel"]
        4 LOADB                            R4 0
        5 FASTCALL1                        TYPE R3 ; [+3]
        6 MOVE                             R6 R3
        7 GETIMPORT                        R5 K2 [type]
        9 CALL                             R5 1 1
       10 JUMPIFNOTEQKS                    R5 K3 ["number"] ; [+7]
       12 FASTCALL1                        MATH_ISNAN R3 ; [+3]
       13 MOVE                             R6 R3
       14 GETIMPORT                        R5 K6 [math.isnan]
       16 CALL                             R5 1 1
       17 NOT                              R4 R5
       18 JUMPIF                           R4 ; [+2]
       19 LOADN                            R2 1
       20 JUMP                             ; [+12]
       21 FASTCALL1                        MATH_ROUND R3 ; [+3]
       22 MOVE                             R7 R3
       23 GETIMPORT                        R6 K8 [math.round]
       25 CALL                             R6 1 1
       26 LOADN                            R7 1
       27 LOADN                            R8 3
       28 FASTCALL                         MATH_CLAMP ; [+2]
       29 GETIMPORT                        R5 K10 [math.clamp]
       31 CALL                             R5 3 1
       32 MOVE                             R2 R5
       33 JUMPIFNOTEQKN                    R2 K11 [1] ; [+7]
       35 LOADK                            R5 K12 ["CommandBarPasteWarningDialog"]
       36 LOADK                            R6 K13 ["Phrase.1"]
       37 NAMECALL                         R3 R0 K14 ["getText"]
       39 CALL                             R3 3 -1
       40 RETURN                           R3 -1
       41 MOVE                             R4 R1
       42 JUMPIFNOT                        R4 ; [+2]
       43 GETTABLEKS                       R4 R1 K15 ["phraseIndex"]
       45 LOADB                            R5 0
       46 FASTCALL1                        TYPE R4 ; [+3]
       47 MOVE                             R7 R4
       48 GETIMPORT                        R6 K2 [type]
       50 CALL                             R6 1 1
       51 JUMPIFNOTEQKS                    R6 K3 ["number"] ; [+7]
       53 FASTCALL1                        MATH_ISNAN R4 ; [+3]
       54 MOVE                             R7 R4
       55 GETIMPORT                        R6 K6 [math.isnan]
       57 CALL                             R6 1 1
       58 NOT                              R5 R6
       59 JUMPIF                           R5 ; [+2]
       60 LOADN                            R3 1
       61 JUMP                             ; [+12]
       62 FASTCALL1                        MATH_ROUND R4 ; [+3]
       63 MOVE                             R8 R4
       64 GETIMPORT                        R7 K8 [math.round]
       66 CALL                             R7 1 1
       67 LOADN                            R8 1
       68 LOADN                            R9 5
       69 FASTCALL                         MATH_CLAMP ; [+2]
       70 GETIMPORT                        R6 K10 [math.clamp]
       72 CALL                             R6 3 1
       73 MOVE                             R3 R6
       74 LOADK                            R6 K12 ["CommandBarPasteWarningDialog"]
       75 LOADK                            R7 K16 ["Phrase.%*"]
       76 MOVE                             R9 R3
       77 NAMECALL                         R7 R7 K17 ["format"]
       79 CALL                             R7 2 1
       80 NAMECALL                         R4 R0 K14 ["getText"]
       82 CALL                             R4 3 1
       83 JUMPIFNOTEQKN                    R2 K18 [2] ; [+2]
       85 RETURN                           R4 1
       86 MOVE                             R5 R1
       87 JUMPIFNOT                        R5 ; [+2]
       88 GETTABLEKS                       R5 R1 K19 ["username"]
       90 LOADB                            R6 0
       91 FASTCALL1                        TYPE R5 ; [+3]
       92 MOVE                             R8 R5
       93 GETIMPORT                        R7 K2 [type]
       95 CALL                             R7 1 1
       96 JUMPIFNOTEQKS                    R7 K20 ["string"] ; [+5]
       98 JUMPIFNOTEQKS                    R5 K21 [""] ; [+2]
      100 LOADB                            R6 0 +1
      101 LOADB                            R6 1
      102 JUMPIF                           R6 ; [+1]
      103 RETURN                           R4 1
      104 LOADK                            R9 K12 ["CommandBarPasteWarningDialog"]
      105 LOADK                            R10 K22 ["UsernamePhrase"]
      106 DUPTABLE                         R11 K24 [{"username", "phrase"}]
      107 SETTABLEKS                       R5 R11 K19 ["username"]
      109 SETTABLEKS                       R4 R11 K23 ["phrase"]
      111 NAMECALL                         R7 R0 K14 ["getText"]
      113 CALL                             R7 4 -1
      114 RETURN                           R7 -1

PROTO_2:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["[&<>\"']"]
        4 NEWTABLE                         R4 8 0
        6 LOADK                            R5 K4 ["&amp;"]
        7 SETTABLEKS                       R5 R4 K5 ["&"]
        9 LOADK                            R5 K6 ["&lt;"]
       10 SETTABLEKS                       R5 R4 K7 ["<"]
       12 LOADK                            R5 K8 ["&gt;"]
       13 SETTABLEKS                       R5 R4 K9 [">"]
       15 LOADK                            R5 K10 ["&quot;"]
       16 SETTABLEKS                       R5 R4 K11 ["\""]
       18 LOADK                            R5 K12 ["&apos;"]
       19 SETTABLEKS                       R5 R4 K13 ["'"]
       21 CALL                             R1 3 1
       22 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["input"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 [""]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["getValue"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["insertsWholePhrase"]
        7 MOVE                             R3 R1
        8 MOVE                             R4 R0
        9 GETUPVAL                         R5 2
       10 CALL                             R2 3 1
       11 JUMPIFNOT                        R2 ; [+4]
       12 GETUPVAL                         R2 3
       13 MOVE                             R3 R1
       14 CALL                             R2 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 3
       17 MOVE                             R3 R0
       18 CALL                             R2 1 0
       19 GETUPVAL                         R2 4
       20 DUPTABLE                         R3 K4 [{"input", "text"}]
       21 GETUPVAL                         R4 5
       22 GETTABLEKS                       R4 R4 K2 ["input"]
       24 SETTABLEKS                       R4 R3 K2 ["input"]
       26 SETTABLEKS                       R0 R3 K3 ["text"]
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        6 LOADK                            R1 K1 ["Accepted"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADK                            R1 K1 ["Cancelled"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R0
       11 NEWTABLE                         R4 0 2
       13 MOVE                             R5 R1
       14 GETTABLEKS                       R6 R0 K2 ["input"]
       16 SETLIST                          R4 R5 2 [1]
       18 CALL                             R2 2 1
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K3 ["useBinding"]
       22 LOADK                            R4 K4 [""]
       23 CALL                             R3 1 2
       24 GETUPVAL                         R5 1
       25 GETTABLEKS                       R5 R5 K5 ["useState"]
       27 DUPTABLE                         R6 K7 [{["input"], ["text"] = ""}]
       28 GETTABLEKS                       R7 R0 K2 ["input"]
       30 SETTABLEKS                       R7 R6 K2 ["input"]
       32 CALL                             R5 1 2
       33 GETUPVAL                         R7 1
       34 GETTABLEKS                       R7 R7 K8 ["useEffect"]
       36 NEWCLOSURE                       R8 P1
       37 CAPTURE                          VAL R4
       38 NEWTABLE                         R9 0 2
       40 GETTABLEKS                       R10 R0 K2 ["input"]
       42 MOVE                             R11 R4
       43 SETLIST                          R9 R10 2 [1]
       45 CALL                             R7 2 0
       46 GETUPVAL                         R7 1
       47 GETTABLEKS                       R7 R7 K9 ["useCallback"]
       49 NEWCLOSURE                       R8 P2
       50 CAPTURE                          VAL R3
       51 CAPTURE                          UPVAL U3
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R0
       56 NEWTABLE                         R9 0 4
       58 MOVE                             R10 R3
       59 MOVE                             R11 R4
       60 MOVE                             R12 R2
       61 GETTABLEKS                       R13 R0 K2 ["input"]
       63 SETLIST                          R9 R10 4 [1]
       65 CALL                             R7 2 1
       66 GETTABLEKS                       R9 R5 K2 ["input"]
       68 GETTABLEKS                       R10 R0 K2 ["input"]
       70 JUMPIFEQ                         R9 R10 ; [+2]
       72 LOADB                            R8 0 +1
       73 LOADB                            R8 1
       74 MOVE                             R9 R8
       75 JUMPIFNOT                        R9 ; [+7]
       76 GETUPVAL                         R9 3
       77 GETTABLEKS                       R9 R9 K10 ["matches"]
       79 GETTABLEKS                       R10 R5 K6 ["text"]
       81 MOVE                             R11 R2
       82 CALL                             R9 2 1
       83 GETUPVAL                         R10 1
       84 GETTABLEKS                       R10 R10 K9 ["useCallback"]
       86 NEWCLOSURE                       R11 P3
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R0
       89 NEWTABLE                         R12 0 2
       91 MOVE                             R13 R9
       92 GETTABLEKS                       R14 R0 K11 ["onResolved"]
       94 SETLIST                          R12 R13 2 [1]
       96 CALL                             R10 2 1
       97 GETUPVAL                         R11 1
       98 GETTABLEKS                       R11 R11 K9 ["useCallback"]
      100 NEWCLOSURE                       R12 P4
      101 CAPTURE                          VAL R0
      102 NEWTABLE                         R13 0 1
      104 GETTABLEKS                       R14 R0 K11 ["onResolved"]
      106 SETLIST                          R13 R14 1 [1]
      108 CALL                             R11 2 1
      109 LOADK                            R12 K12 ["<b>%*</b>"]
      110 GETIMPORT                        R14 K15 [string.gsub]
      112 MOVE                             R15 R2
      113 LOADK                            R16 K16 ["[&<>\"']"]
      114 NEWTABLE                         R17 8 0
      116 LOADK                            R18 K17 ["&amp;"]
      117 SETTABLEKS                       R18 R17 K18 ["&"]
      119 LOADK                            R18 K19 ["&lt;"]
      120 SETTABLEKS                       R18 R17 K20 ["<"]
      122 LOADK                            R18 K21 ["&gt;"]
      123 SETTABLEKS                       R18 R17 K22 [">"]
      125 LOADK                            R18 K23 ["&quot;"]
      126 SETTABLEKS                       R18 R17 K24 ["\""]
      128 LOADK                            R18 K25 ["&apos;"]
      129 SETTABLEKS                       R18 R17 K26 ["'"]
      131 CALL                             R14 3 1
      132 NAMECALL                         R12 R12 K27 ["format"]
      134 CALL                             R12 2 1
      135 GETUPVAL                         R13 1
      136 GETTABLEKS                       R13 R13 K28 ["createElement"]
      138 GETUPVAL                         R14 4
      139 DUPTABLE                         R15 K40 [{["uri"], ["type"] = "Warning", ["title"], ["width"] = 450, ["primaryAction"], ["secondaryAction"], ["escapeAction"], ["showIndeterminateProgressIndicator"] = False}]
      140 GETTABLEKS                       R16 R0 K29 ["uri"]
      142 SETTABLEKS                       R16 R15 K29 ["uri"]
      144 LOADK                            R18 K41 ["CommandBarPasteWarningDialog"]
      145 LOADK                            R19 K42 ["Title"]
      146 NAMECALL                         R16 R1 K43 ["getText"]
      148 CALL                             R16 3 1
      149 SETTABLEKS                       R16 R15 K32 ["title"]
      151 DUPTABLE                         R16 K46 [{"uri", "text", "disabled", "onActivated"}]
      152 GETUPVAL                         R17 5
      153 GETTABLEKS                       R17 R17 K47 ["child"]
      155 GETTABLEKS                       R18 R0 K29 ["uri"]
      157 LOADK                            R19 K48 ["Paste"]
      158 CALL                             R17 2 1
      159 SETTABLEKS                       R17 R16 K29 ["uri"]
      161 LOADK                            R19 K41 ["CommandBarPasteWarningDialog"]
      162 LOADK                            R20 K49 ["PasteButton"]
      163 NAMECALL                         R17 R1 K43 ["getText"]
      165 CALL                             R17 3 1
      166 SETTABLEKS                       R17 R16 K6 ["text"]
      168 NOT                              R17 R9
      169 SETTABLEKS                       R17 R16 K44 ["disabled"]
      171 SETTABLEKS                       R10 R16 K45 ["onActivated"]
      173 SETTABLEKS                       R16 R15 K35 ["primaryAction"]
      175 DUPTABLE                         R16 K50 [{"uri", "text", "onActivated"}]
      176 GETUPVAL                         R17 5
      177 GETTABLEKS                       R17 R17 K47 ["child"]
      179 GETTABLEKS                       R18 R0 K29 ["uri"]
      181 LOADK                            R19 K51 ["Cancel"]
      182 CALL                             R17 2 1
      183 SETTABLEKS                       R17 R16 K29 ["uri"]
      185 LOADK                            R19 K52 ["DialogButton"]
      186 LOADK                            R20 K51 ["Cancel"]
      187 NAMECALL                         R17 R1 K43 ["getText"]
      189 CALL                             R17 3 1
      190 SETTABLEKS                       R17 R16 K6 ["text"]
      192 SETTABLEKS                       R11 R16 K45 ["onActivated"]
      194 SETTABLEKS                       R16 R15 K36 ["secondaryAction"]
      196 DUPTABLE                         R16 K54 [{"uri", "onClose"}]
      197 GETUPVAL                         R17 5
      198 GETTABLEKS                       R17 R17 K47 ["child"]
      200 GETTABLEKS                       R18 R0 K29 ["uri"]
      202 LOADK                            R19 K55 ["Close"]
      203 CALL                             R17 2 1
      204 SETTABLEKS                       R17 R16 K29 ["uri"]
      206 SETTABLEKS                       R11 R16 K53 ["onClose"]
      208 SETTABLEKS                       R16 R15 K37 ["escapeAction"]
      210 DUPTABLE                         R16 K57 [{"Content"}]
      211 GETUPVAL                         R17 1
      212 GETTABLEKS                       R17 R17 K28 ["createElement"]
      214 GETUPVAL                         R18 6
      215 GETTABLEKS                       R18 R18 K58 ["View"]
      217 DUPTABLE                         R19 K61 [{["tag"] = "col gap-large size-full-0 auto-y"}]
      218 DUPTABLE                         R20 K67 [{"NeverAsk", "FullAccess", "LikelyScam", "TypePrompt", "ConfirmationInput"}]
      219 GETUPVAL                         R21 1
      220 GETTABLEKS                       R21 R21 K28 ["createElement"]
      222 GETUPVAL                         R22 6
      223 GETTABLEKS                       R22 R22 K68 ["Text"]
      225 DUPTABLE                         R23 K72 [{["LayoutOrder"] = 1, ["tag"] = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left", ["Text"]}]
      226 LOADK                            R26 K41 ["CommandBarPasteWarningDialog"]
      227 LOADK                            R27 K73 ["Body.NeverAsk"]
      228 NAMECALL                         R24 R1 K43 ["getText"]
      230 CALL                             R24 3 1
      231 SETTABLEKS                       R24 R23 K68 ["Text"]
      233 CALL                             R21 2 1
      234 SETTABLEKS                       R21 R20 K62 ["NeverAsk"]
      236 GETUPVAL                         R21 1
      237 GETTABLEKS                       R21 R21 K28 ["createElement"]
      239 GETUPVAL                         R22 6
      240 GETTABLEKS                       R22 R22 K68 ["Text"]
      242 DUPTABLE                         R23 K76 [{["LayoutOrder"] = 2, ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left", ["Text"]}]
      243 LOADK                            R26 K41 ["CommandBarPasteWarningDialog"]
      244 LOADK                            R27 K77 ["Body.FullAccess"]
      245 NAMECALL                         R24 R1 K43 ["getText"]
      247 CALL                             R24 3 1
      248 SETTABLEKS                       R24 R23 K68 ["Text"]
      250 CALL                             R21 2 1
      251 SETTABLEKS                       R21 R20 K63 ["FullAccess"]
      253 GETUPVAL                         R21 1
      254 GETTABLEKS                       R21 R21 K28 ["createElement"]
      256 GETUPVAL                         R22 6
      257 GETTABLEKS                       R22 R22 K68 ["Text"]
      259 DUPTABLE                         R23 K79 [{["LayoutOrder"] = 3, ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left", ["Text"]}]
      260 LOADK                            R26 K41 ["CommandBarPasteWarningDialog"]
      261 LOADK                            R27 K80 ["Body.LikelyScam"]
      262 NAMECALL                         R24 R1 K43 ["getText"]
      264 CALL                             R24 3 1
      265 SETTABLEKS                       R24 R23 K68 ["Text"]
      267 CALL                             R21 2 1
      268 SETTABLEKS                       R21 R20 K64 ["LikelyScam"]
      270 GETUPVAL                         R21 1
      271 GETTABLEKS                       R21 R21 K28 ["createElement"]
      273 GETUPVAL                         R22 6
      274 GETTABLEKS                       R22 R22 K68 ["Text"]
      276 DUPTABLE                         R23 K86 [{["LayoutOrder"] = 4, ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left", ["RichText"] = True, ["Text"], ["testId"] = "--command-bar-paste-warning-prompt"}]
      277 LOADK                            R26 K41 ["CommandBarPasteWarningDialog"]
      278 LOADK                            R27 K65 ["TypePrompt"]
      279 DUPTABLE                         R28 K88 [{"phrase"}]
      280 SETTABLEKS                       R12 R28 K87 ["phrase"]
      282 NAMECALL                         R24 R1 K43 ["getText"]
      284 CALL                             R24 4 1
      285 SETTABLEKS                       R24 R23 K68 ["Text"]
      287 CALL                             R21 2 1
      288 SETTABLEKS                       R21 R20 K65 ["TypePrompt"]
      290 GETUPVAL                         R21 1
      291 GETTABLEKS                       R21 R21 K28 ["createElement"]
      293 GETUPVAL                         R22 6
      294 GETTABLEKS                       R22 R22 K89 ["TextInput"]
      296 DUPTABLE                         R23 K94 [{["LayoutOrder"] = 5, ["label"] = "", ["text"], ["onChanged"], ["width"], ["testId"] = "--command-bar-paste-warning-input"}]
      297 SETTABLEKS                       R3 R23 K6 ["text"]
      299 SETTABLEKS                       R7 R23 K92 ["onChanged"]
      301 GETIMPORT                        R24 K97 [UDim.new]
      303 LOADN                            R25 1
      304 LOADN                            R26 0
      305 CALL                             R24 2 1
      306 SETTABLEKS                       R24 R23 K33 ["width"]
      308 CALL                             R21 2 1
      309 SETTABLEKS                       R21 R20 K66 ["ConfirmationInput"]
      311 CALL                             R17 3 1
      312 SETTABLEKS                       R17 R16 K56 ["Content"]
      314 CALL                             R13 3 -1
      315 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["ConfirmationPhrase"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K8 ["Packages"]
       20 GETTABLEKS                       R3 R3 K9 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Packages"]
       27 GETTABLEKS                       R4 R4 K10 ["Framework"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Packages"]
       34 GETTABLEKS                       R5 R5 K11 ["React"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K8 ["Packages"]
       41 GETTABLEKS                       R6 R6 K12 ["StudioFoundation"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K13 ["Src"]
       48 GETTABLEKS                       R7 R7 K14 ["Types"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K13 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Flags"]
       57 GETTABLEKS                       R8 R8 K16 ["getFFlagStudioCommandBarPasteWarningDialog"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R5 K17 ["Components"]
       62 GETTABLEKS                       R8 R8 K2 ["Dialog"]
       64 GETTABLEKS                       R9 R3 K18 ["ContextServices"]
       66 GETTABLEKS                       R9 R9 K19 ["Localization"]
       68 GETTABLEKS                       R10 R5 K20 ["Util"]
       70 GETTABLEKS                       R10 R10 K21 ["StudioUri"]
       72 DUPCLOSURE                       R11 K22 [PROTO_0]
       73 DUPCLOSURE                       R12 K23 [PROTO_1]
       74 DUPCLOSURE                       R13 K24 [PROTO_2]
       75 DUPCLOSURE                       R14 K25 [PROTO_8]
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R4
       78 CAPTURE                          VAL R12
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R8
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R2
       83 MOVE                             R16 R7
       84 CALL                             R16 0 1
       85 JUMPIFNOT                        R16 ; [+18]
       86 GETIMPORT                        R15 K28 [table.freeze]
       88 DUPTABLE                         R16 K31 [{"uri", "component"}]
       89 GETTABLEKS                       R17 R10 K32 ["fromPanel"]
       91 LOADK                            R18 K33 ["CommandBar"]
       92 LOADK                            R19 K34 ["PasteWarningDialog"]
       93 CALL                             R17 2 1
       94 SETTABLEKS                       R17 R16 K29 ["uri"]
       96 GETTABLEKS                       R17 R4 K35 ["memo"]
       98 MOVE                             R18 R14
       99 CALL                             R17 1 1
      100 SETTABLEKS                       R17 R16 K30 ["component"]
      102 CALL                             R15 1 1
      103 RETURN                           R15 1
      104 LOADNIL                          R15
      105 RETURN                           R15 1
