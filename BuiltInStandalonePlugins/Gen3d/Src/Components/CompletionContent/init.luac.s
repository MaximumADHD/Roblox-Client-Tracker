PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["inputImage"]
        3 JUMPIFNOT                        R1 ; [+20]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["createElement"]
        8 GETUPVAL                         R2 3
        9 GETTABLEKS                       R2 R2 K2 ["Image"]
       11 DUPTABLE                         R3 K6 [{["Image"], ["ScaleType"], ["tag"] = "size-full"}]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K0 ["inputImage"]
       15 SETTABLEKS                       R4 R3 K2 ["Image"]
       17 GETIMPORT                        R4 K9 [Enum.ScaleType.Fit]
       19 SETTABLEKS                       R4 R3 K3 ["ScaleType"]
       21 CALL                             R1 2 -1
       22 CALL                             R0 -1 1
       23 RETURN                           R0 1
       24 LOADNIL                          R0
       25 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R0 K2 [string.gsub]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["prompt"]
        5 LOADK                            R2 K4 ["%s+$"]
        6 LOADK                            R3 K5 [""]
        7 CALL                             R0 3 1
        8 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["createNextOrder"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["useMemo"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U3
       16 NEWTABLE                         R5 0 1
       18 GETTABLEKS                       R6 R0 K2 ["inputImage"]
       20 SETLIST                          R5 R6 1 [1]
       22 CALL                             R3 2 1
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K1 ["useMemo"]
       26 NEWCLOSURE                       R5 P1
       27 CAPTURE                          VAL R0
       28 NEWTABLE                         R6 0 1
       30 GETTABLEKS                       R7 R0 K3 ["prompt"]
       32 SETLIST                          R6 R7 1 [1]
       34 CALL                             R4 2 1
       35 GETUPVAL                         R5 1
       36 GETTABLEKS                       R5 R5 K4 ["createElement"]
       38 GETUPVAL                         R6 3
       39 GETTABLEKS                       R6 R6 K5 ["View"]
       41 DUPTABLE                         R7 K9 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
       42 GETTABLEKS                       R8 R0 K8 ["LayoutOrder"]
       44 SETTABLEKS                       R8 R7 K8 ["LayoutOrder"]
       46 DUPTABLE                         R8 K12 [{"Columns", "Summary"}]
       47 GETUPVAL                         R9 1
       48 GETTABLEKS                       R9 R9 K4 ["createElement"]
       50 GETUPVAL                         R10 3
       51 GETTABLEKS                       R10 R10 K5 ["View"]
       53 DUPTABLE                         R11 K14 [{["tag"] = "row gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
       54 MOVE                             R12 R1
       55 CALL                             R12 0 1
       56 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
       58 DUPTABLE                         R12 K17 [{"Inputs", "Output"}]
       59 GETUPVAL                         R13 1
       60 GETTABLEKS                       R13 R13 K4 ["createElement"]
       62 GETUPVAL                         R14 3
       63 GETTABLEKS                       R14 R14 K5 ["View"]
       65 DUPTABLE                         R15 K19 [{["tag"] = "col fill gap-small auto-y", ["LayoutOrder"]}]
       66 MOVE                             R16 R1
       67 CALL                             R16 0 1
       68 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
       70 DUPTABLE                         R16 K22 [{"Title", "Image"}]
       71 GETUPVAL                         R17 1
       72 GETTABLEKS                       R17 R17 K4 ["createElement"]
       74 GETUPVAL                         R18 3
       75 GETTABLEKS                       R18 R18 K23 ["Text"]
       77 DUPTABLE                         R19 K25 [{["Text"], ["tag"] = "auto-xy text-title-small content-emphasis", ["LayoutOrder"]}]
       78 GETTABLEKS                       R20 R0 K26 ["inputsTitle"]
       80 SETTABLEKS                       R20 R19 K23 ["Text"]
       82 MOVE                             R20 R1
       83 CALL                             R20 0 1
       84 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
       86 CALL                             R17 2 1
       87 SETTABLEKS                       R17 R16 K20 ["Title"]
       89 GETUPVAL                         R17 1
       90 GETTABLEKS                       R17 R17 K4 ["createElement"]
       92 GETUPVAL                         R18 4
       93 DUPTABLE                         R19 K30 [{["hoverPreview"], ["testId"] = "CompletionInputImage", ["LayoutOrder"]}]
       94 SETTABLEKS                       R3 R19 K27 ["hoverPreview"]
       96 MOVE                             R20 R1
       97 CALL                             R20 0 1
       98 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
      100 DUPTABLE                         R20 K31 [{"Image"}]
      101 GETUPVAL                         R21 1
      102 GETTABLEKS                       R21 R21 K4 ["createElement"]
      104 GETUPVAL                         R22 3
      105 GETTABLEKS                       R22 R22 K21 ["Image"]
      107 DUPTABLE                         R23 K34 [{["Image"], ["ScaleType"], ["tag"] = "size-full"}]
      108 GETTABLEKS                       R24 R0 K2 ["inputImage"]
      110 SETTABLEKS                       R24 R23 K21 ["Image"]
      112 GETIMPORT                        R24 K37 [Enum.ScaleType.Fit]
      114 SETTABLEKS                       R24 R23 K32 ["ScaleType"]
      116 CALL                             R21 2 1
      117 SETTABLEKS                       R21 R20 K21 ["Image"]
      119 CALL                             R17 3 1
      120 SETTABLEKS                       R17 R16 K21 ["Image"]
      122 CALL                             R13 3 1
      123 SETTABLEKS                       R13 R12 K15 ["Inputs"]
      125 GETUPVAL                         R13 1
      126 GETTABLEKS                       R13 R13 K4 ["createElement"]
      128 GETUPVAL                         R14 3
      129 GETTABLEKS                       R14 R14 K5 ["View"]
      131 DUPTABLE                         R15 K19 [{["tag"] = "col fill gap-small auto-y", ["LayoutOrder"]}]
      132 MOVE                             R16 R1
      133 CALL                             R16 0 1
      134 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
      136 DUPTABLE                         R16 K40 [{"Header", "Preview"}]
      137 GETUPVAL                         R17 1
      138 GETTABLEKS                       R17 R17 K4 ["createElement"]
      140 GETUPVAL                         R18 3
      141 GETTABLEKS                       R18 R18 K5 ["View"]
      143 DUPTABLE                         R19 K42 [{["tag"] = "row align-y-center size-full-0 auto-y", ["LayoutOrder"]}]
      144 MOVE                             R20 R1
      145 CALL                             R20 0 1
      146 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
      148 DUPTABLE                         R20 K45 [{"Title", "Spacer", "Status"}]
      149 GETUPVAL                         R21 1
      150 GETTABLEKS                       R21 R21 K4 ["createElement"]
      152 GETUPVAL                         R22 3
      153 GETTABLEKS                       R22 R22 K23 ["Text"]
      155 DUPTABLE                         R23 K25 [{["Text"], ["tag"] = "auto-xy text-title-small content-emphasis", ["LayoutOrder"]}]
      156 GETTABLEKS                       R24 R0 K46 ["outputTitle"]
      158 SETTABLEKS                       R24 R23 K23 ["Text"]
      160 MOVE                             R24 R1
      161 CALL                             R24 0 1
      162 SETTABLEKS                       R24 R23 K8 ["LayoutOrder"]
      164 CALL                             R21 2 1
      165 SETTABLEKS                       R21 R20 K20 ["Title"]
      167 GETUPVAL                         R21 1
      168 GETTABLEKS                       R21 R21 K4 ["createElement"]
      170 GETUPVAL                         R22 3
      171 GETTABLEKS                       R22 R22 K5 ["View"]
      173 DUPTABLE                         R23 K48 [{["tag"] = "fill", ["LayoutOrder"]}]
      174 MOVE                             R24 R1
      175 CALL                             R24 0 1
      176 SETTABLEKS                       R24 R23 K8 ["LayoutOrder"]
      178 CALL                             R21 2 1
      179 SETTABLEKS                       R21 R20 K43 ["Spacer"]
      181 GETUPVAL                         R21 1
      182 GETTABLEKS                       R21 R21 K4 ["createElement"]
      184 GETUPVAL                         R22 3
      185 GETTABLEKS                       R22 R22 K23 ["Text"]
      187 DUPTABLE                         R23 K50 [{["Text"], ["tag"] = "auto-xy text-body-small content-muted", ["LayoutOrder"]}]
      188 GETTABLEKS                       R24 R0 K51 ["outputStatusText"]
      190 SETTABLEKS                       R24 R23 K23 ["Text"]
      192 MOVE                             R24 R1
      193 CALL                             R24 0 1
      194 SETTABLEKS                       R24 R23 K8 ["LayoutOrder"]
      196 CALL                             R21 2 1
      197 SETTABLEKS                       R21 R20 K44 ["Status"]
      199 CALL                             R17 3 1
      200 SETTABLEKS                       R17 R16 K38 ["Header"]
      202 GETUPVAL                         R17 1
      203 GETTABLEKS                       R17 R17 K4 ["createElement"]
      205 GETUPVAL                         R18 4
      206 DUPTABLE                         R19 K53 [{["hoverPreview"], ["testId"] = "CompletionOutputPreview", ["LayoutOrder"]}]
      207 GETTABLEKS                       R20 R0 K54 ["completedContent"]
      209 SETTABLEKS                       R20 R19 K27 ["hoverPreview"]
      211 MOVE                             R20 R1
      212 CALL                             R20 0 1
      213 SETTABLEKS                       R20 R19 K8 ["LayoutOrder"]
      215 DUPTABLE                         R20 K57 [{"Skeleton", "CompletedContent", "Text"}]
      216 GETTABLEKS                       R22 R0 K58 ["isOutputInProgress"]
      218 JUMPIFNOT                        R22 ; [+26]
      219 GETTABLEKS                       R22 R0 K54 ["completedContent"]
      221 JUMPIFNOTEQKNIL                  R22 ; [+23]
      223 GETUPVAL                         R21 1
      224 GETTABLEKS                       R21 R21 K4 ["createElement"]
      226 GETUPVAL                         R22 3
      227 GETTABLEKS                       R22 R22 K55 ["Skeleton"]
      229 DUPTABLE                         R23 K61 [{["tag"] = "size-full", ["radius"], ["ZIndex"]}]
      230 GETUPVAL                         R24 3
      231 GETTABLEKS                       R24 R24 K62 ["Enums"]
      233 GETTABLEKS                       R24 R24 K63 ["Radius"]
      235 GETTABLEKS                       R24 R24 K64 ["Medium"]
      237 SETTABLEKS                       R24 R23 K59 ["radius"]
      239 MOVE                             R24 R2
      240 CALL                             R24 0 1
      241 SETTABLEKS                       R24 R23 K60 ["ZIndex"]
      243 CALL                             R21 2 1
      244 JUMP                             ; [+1]
      245 LOADNIL                          R21
      246 SETTABLEKS                       R21 R20 K55 ["Skeleton"]
      248 GETTABLEKS                       R22 R0 K54 ["completedContent"]
      250 JUMPIFNOT                        R22 ; [+15]
      251 GETUPVAL                         R21 1
      252 GETTABLEKS                       R21 R21 K4 ["createElement"]
      254 GETUPVAL                         R22 3
      255 GETTABLEKS                       R22 R22 K5 ["View"]
      257 DUPTABLE                         R23 K65 [{["tag"] = "size-full", ["ZIndex"]}]
      258 MOVE                             R24 R2
      259 CALL                             R24 0 1
      260 SETTABLEKS                       R24 R23 K60 ["ZIndex"]
      262 GETTABLEKS                       R24 R0 K54 ["completedContent"]
      264 CALL                             R21 3 1
      265 JUMP                             ; [+1]
      266 LOADNIL                          R21
      267 SETTABLEKS                       R21 R20 K56 ["CompletedContent"]
      269 GETTABLEKS                       R22 R0 K66 ["outputText"]
      271 JUMPIFNOT                        R22 ; [+17]
      272 GETUPVAL                         R21 1
      273 GETTABLEKS                       R21 R21 K4 ["createElement"]
      275 GETUPVAL                         R22 3
      276 GETTABLEKS                       R22 R22 K23 ["Text"]
      278 DUPTABLE                         R23 K68 [{["Text"], ["tag"] = "size-full-full text-body-small text-wrap content-default", ["ZIndex"]}]
      279 GETTABLEKS                       R24 R0 K66 ["outputText"]
      281 SETTABLEKS                       R24 R23 K23 ["Text"]
      283 MOVE                             R24 R2
      284 CALL                             R24 0 1
      285 SETTABLEKS                       R24 R23 K60 ["ZIndex"]
      287 CALL                             R21 2 1
      288 JUMP                             ; [+1]
      289 LOADNIL                          R21
      290 SETTABLEKS                       R21 R20 K23 ["Text"]
      292 CALL                             R17 3 1
      293 SETTABLEKS                       R17 R16 K39 ["Preview"]
      295 CALL                             R13 3 1
      296 SETTABLEKS                       R13 R12 K16 ["Output"]
      298 CALL                             R9 3 1
      299 SETTABLEKS                       R9 R8 K10 ["Columns"]
      301 GETUPVAL                         R9 1
      302 GETTABLEKS                       R9 R9 K4 ["createElement"]
      304 GETUPVAL                         R10 3
      305 GETTABLEKS                       R10 R10 K5 ["View"]
      307 DUPTABLE                         R11 K70 [{["tag"] = "col size-full-0 auto-y", ["LayoutOrder"]}]
      308 MOVE                             R12 R1
      309 CALL                             R12 0 1
      310 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
      312 DUPTABLE                         R12 K73 [{"Prompt", "Details"}]
      313 GETUPVAL                         R13 1
      314 GETTABLEKS                       R13 R13 K4 ["createElement"]
      316 GETUPVAL                         R14 3
      317 GETTABLEKS                       R14 R14 K23 ["Text"]
      319 DUPTABLE                         R15 K75 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis", ["LayoutOrder"]}]
      320 SETTABLEKS                       R4 R15 K23 ["Text"]
      322 MOVE                             R16 R1
      323 CALL                             R16 0 1
      324 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
      326 CALL                             R13 2 1
      327 SETTABLEKS                       R13 R12 K71 ["Prompt"]
      329 GETUPVAL                         R13 1
      330 GETTABLEKS                       R13 R13 K4 ["createElement"]
      332 GETUPVAL                         R14 3
      333 GETTABLEKS                       R14 R14 K23 ["Text"]
      335 DUPTABLE                         R15 K77 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["LayoutOrder"]}]
      336 GETTABLEKS                       R16 R0 K78 ["detailsText"]
      338 SETTABLEKS                       R16 R15 K23 ["Text"]
      340 MOVE                             R16 R1
      341 CALL                             R16 0 1
      342 SETTABLEKS                       R16 R15 K8 ["LayoutOrder"]
      344 CALL                             R13 2 1
      345 SETTABLEKS                       R13 R12 K72 ["Details"]
      347 CALL                             R9 3 1
      348 SETTABLEKS                       R9 R8 K11 ["Summary"]
      350 CALL                             R5 3 -1
      351 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K8 ["MediaFrame"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Util"]
       41 GETTABLEKS                       R6 R6 K13 ["as"]
       43 CALL                             R5 1 1
       44 DUPCLOSURE                       R6 K14 [PROTO_2]
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R2
       50 GETTABLEKS                       R7 R3 K15 ["memo"]
       52 MOVE                             R8 R6
       53 CALL                             R7 1 -1
       54 RETURN                           R7 -1
