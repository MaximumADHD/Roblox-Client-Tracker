PROTO_0:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["countryCode"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+4]
        8 GETTABLEKS                       R7 R6 K1 ["countryName"]
       10 RETURN                           R7 1
       11 FORGLOOP                         R2 2 ; [-8]
       13 RETURN                           R1 1

PROTO_1:
        0 MOVE                             R3 R1
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 JUMPIFNOTEQ                      R6 R2 ; [+16]
        6 MOVE                             R9 R0
        7 LOADNIL                          R10
        8 LOADNIL                          R11
        9 FORGPREP                         R9
       10 GETTABLEKS                       R14 R13 K0 ["countryCode"]
       12 JUMPIFNOTEQ                      R14 R7 ; [+4]
       14 GETTABLEKS                       R8 R13 K1 ["countryName"]
       16 RETURN                           R8 1
       17 FORGLOOP                         R9 2 ; [-8]
       19 MOVE                             R8 R7
       20 RETURN                           R8 1
       21 FORGLOOP                         R3 2 ; [-18]
       23 LOADK                            R3 K2 [""]
       24 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["onValueChanged"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["restrictedAfterToggle"]
        6 GETUPVAL                         R4 2
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K2 ["value"]
       10 CALL                             R4 1 1
       11 GETUPVAL                         R5 2
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K3 ["countries"]
       15 CALL                             R5 1 1
       16 MOVE                             R6 R0
       17 MOVE                             R7 R1
       18 CALL                             R3 4 -1
       19 CALL                             R2 -1 0
       20 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onValueChanged"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["allCountryCodes"]
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["countries"]
       10 CALL                             R2 1 -1
       11 CALL                             R1 -1 -1
       12 CALL                             R0 -1 0
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{[1] = "EmptyWarning", ["Text"], ["tag"] = "auto-y size-full-0 text-body-small text-wrap text-align-x-left content-alert"}]
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K6 ["emptyText"]
        6 SETTABLEKS                       R3 R2 K2 ["Text"]
        8 CALL                             R1 1 -1
        9 CALL                             R0 -1 -1
       10 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["countryOptionsWithAll"]
        4 GETTABLEKS                       R3 R0 K1 ["countries"]
        6 GETTABLEKS                       R4 R0 K2 ["allRegions"]
        8 CALL                             R2 2 -1
        9 CALL                             R1 -1 1
       10 GETUPVAL                         R2 0
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K3 ["allowedCountries"]
       14 GETTABLEKS                       R4 R0 K4 ["value"]
       16 GETTABLEKS                       R5 R0 K1 ["countries"]
       18 CALL                             R3 2 -1
       19 CALL                             R2 -1 1
       20 GETUPVAL                         R3 0
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K5 ["checkedRegions"]
       24 MOVE                             R5 R2
       25 GETTABLEKS                       R6 R0 K1 ["countries"]
       27 CALL                             R4 2 -1
       28 CALL                             R3 -1 1
       29 GETUPVAL                         R4 0
       30 LENGTH                           R5 R2
       31 CALL                             R4 1 1
       32 GETUPVAL                         R5 0
       33 GETTABLEKS                       R7 R0 K1 ["countries"]
       35 LENGTH                           R6 R7
       36 CALL                             R5 1 1
       37 GETUPVAL                         R6 0
       38 LOADN                            R8 0
       39 JUMPIFNOTLT                      R8 R4 ; [+28]
       41 GETTABLEKS                       R8 R0 K1 ["countries"]
       43 MOVE                             R9 R2
       44 LOADNIL                          R10
       45 LOADNIL                          R11
       46 FORGPREP                         R9
       47 JUMPIFNOTEQKN                    R12 K6 [1] ; [+16]
       49 MOVE                             R14 R8
       50 LOADNIL                          R15
       51 LOADNIL                          R16
       52 FORGPREP                         R14
       53 GETTABLEKS                       R19 R18 K7 ["countryCode"]
       55 JUMPIFNOTEQ                      R19 R13 ; [+4]
       57 GETTABLEKS                       R7 R18 K8 ["countryName"]
       59 JUMP                             ; [+9]
       60 FORGLOOP                         R14 2 ; [-8]
       62 MOVE                             R7 R13
       63 JUMP                             ; [+5]
       64 FORGLOOP                         R9 2 ; [-18]
       66 LOADK                            R7 K9 [""]
       67 JUMP                             ; [+1]
       68 LOADK                            R7 K9 [""]
       69 CALL                             R6 1 1
       70 GETUPVAL                         R7 0
       71 LOADN                            R9 1
       72 JUMPIFNOTLT                      R9 R4 ; [+28]
       74 GETTABLEKS                       R9 R0 K1 ["countries"]
       76 MOVE                             R10 R2
       77 LOADNIL                          R11
       78 LOADNIL                          R12
       79 FORGPREP                         R10
       80 JUMPIFNOTEQKN                    R13 K10 [2] ; [+16]
       82 MOVE                             R15 R9
       83 LOADNIL                          R16
       84 LOADNIL                          R17
       85 FORGPREP                         R15
       86 GETTABLEKS                       R20 R19 K7 ["countryCode"]
       88 JUMPIFNOTEQ                      R20 R14 ; [+4]
       90 GETTABLEKS                       R8 R19 K8 ["countryName"]
       92 JUMP                             ; [+9]
       93 FORGLOOP                         R15 2 ; [-8]
       95 MOVE                             R8 R14
       96 JUMP                             ; [+5]
       97 FORGLOOP                         R10 2 ; [-18]
       99 LOADK                            R8 K9 [""]
      100 JUMP                             ; [+1]
      101 LOADK                            R8 K9 [""]
      102 CALL                             R7 1 1
      103 GETUPVAL                         R8 0
      104 LOADN                            R10 0
      105 JUMPIFLT                         R10 R5 ; [+2]
      107 LOADB                            R9 0 +1
      108 LOADB                            R9 1
      109 CALL                             R8 1 1
      110 GETUPVAL                         R9 0
      111 JUMPIF                           R8 ; [+2]
      112 LOADK                            R10 K9 [""]
      113 JUMP                             ; [+56]
      114 JUMPIFNOTEQKN                    R4 K11 [0] ; [+4]
      116 GETTABLEKS                       R10 R0 K12 ["regionsNone"]
      118 JUMP                             ; [+51]
      119 JUMPIFNOTEQ                      R4 R5 ; [+4]
      121 GETTABLEKS                       R10 R0 K13 ["regionsAll"]
      123 JUMP                             ; [+46]
      124 JUMPIFNOTEQKN                    R4 K6 [1] ; [+3]
      126 MOVE                             R10 R6
      127 JUMP                             ; [+42]
      128 JUMPIFNOTEQKN                    R4 K10 [2] ; [+14]
      130 GETIMPORT                        R10 K16 [string.gsub]
      132 GETIMPORT                        R11 K16 [string.gsub]
      134 GETTABLEKS                       R12 R0 K17 ["regionsTwo"]
      136 LOADK                            R13 K18 ["{firstCountry}"]
      137 MOVE                             R14 R6
      138 CALL                             R11 3 1
      139 LOADK                            R12 K19 ["{secondCountry}"]
      140 MOVE                             R13 R7
      141 CALL                             R10 3 1
      142 JUMP                             ; [+27]
      143 GETIMPORT                        R10 K16 [string.gsub]
      145 GETIMPORT                        R11 K16 [string.gsub]
      147 GETTABLEKS                       R12 R0 K20 ["regionsMany"]
      149 LOADK                            R13 K21 ["{countryName}"]
      150 GETIMPORT                        R14 K16 [string.gsub]
      152 GETIMPORT                        R15 K16 [string.gsub]
      154 GETTABLEKS                       R16 R0 K17 ["regionsTwo"]
      156 LOADK                            R17 K18 ["{firstCountry}"]
      157 MOVE                             R18 R6
      158 CALL                             R15 3 1
      159 LOADK                            R16 K19 ["{secondCountry}"]
      160 MOVE                             R17 R7
      161 CALL                             R14 3 1
      162 CALL                             R11 3 1
      163 LOADK                            R12 K22 ["{numCountries}"]
      164 SUBK                             R14 R4 K10 [2]
      165 FASTCALL1                        TOSTRING R14 ; [+2]
      166 GETIMPORT                        R13 K24 [tostring]
      168 CALL                             R13 1 1
      169 CALL                             R10 3 1
      170 CALL                             R9 1 1
      171 NEWCLOSURE                       R10 P0
      172 CAPTURE                          VAL R0
      173 CAPTURE                          UPVAL U1
      174 CAPTURE                          UPVAL U2
      175 NEWCLOSURE                       R11 P1
      176 CAPTURE                          VAL R0
      177 CAPTURE                          UPVAL U1
      178 CAPTURE                          UPVAL U2
      179 GETUPVAL                         R12 0
      180 GETUPVAL                         R13 3
      181 NEWTABLE                         R14 4 2
      183 LOADK                            R17 K25 ["CountryPicker"]
      184 SETTABLEKS                       R17 R14 K26 ["Name"]
      186 LOADK                            R17 K27 ["col gap-small size-full-0 max-width-[300px] auto-y"]
      187 SETTABLEKS                       R17 R14 K28 ["tag"]
      189 DUPTABLE                         R17 K30 [{"MaxSize"}]
      190 GETIMPORT                        R18 K33 [Vector2.new]
      192 LOADN                            R19 300
      193 LOADN                            R20 3000
      194 CALL                             R18 2 1
      195 SETTABLEKS                       R18 R17 K29 ["MaxSize"]
      197 SETTABLEKS                       R17 R14 K34 ["sizeConstraint"]
      199 GETUPVAL                         R15 4
      200 DUPTABLE                         R16 K48 [{["width"], ["label"], ["accessibilityLabel"], ["summary"], ["items"], ["selected"], ["size"] = "XSmall", ["searchPlaceholder"], ["isDisabled"], ["overlayTarget"], ["onItemToggled"], ["onSelectionCleared"]}]
      201 GETIMPORT                        R17 K50 [UDim.new]
      203 LOADN                            R18 1
      204 LOADN                            R19 0
      205 CALL                             R17 2 1
      206 SETTABLEKS                       R17 R16 K35 ["width"]
      208 GETTABLEKS                       R17 R0 K36 ["label"]
      210 SETTABLEKS                       R17 R16 K36 ["label"]
      212 GETTABLEKS                       R17 R0 K37 ["accessibilityLabel"]
      214 SETTABLEKS                       R17 R16 K37 ["accessibilityLabel"]
      216 SETTABLEKS                       R9 R16 K38 ["summary"]
      218 SETTABLEKS                       R1 R16 K39 ["items"]
      220 SETTABLEKS                       R3 R16 K40 ["selected"]
      222 GETTABLEKS                       R17 R0 K43 ["searchPlaceholder"]
      224 SETTABLEKS                       R17 R16 K43 ["searchPlaceholder"]
      226 GETTABLEKS                       R17 R0 K44 ["isDisabled"]
      228 JUMPIF                           R17 ; [+1]
      229 NOT                              R17 R8
      230 SETTABLEKS                       R17 R16 K44 ["isDisabled"]
      232 GETTABLEKS                       R17 R0 K45 ["overlayTarget"]
      234 SETTABLEKS                       R17 R16 K45 ["overlayTarget"]
      236 SETTABLEKS                       R10 R16 K46 ["onItemToggled"]
      238 SETTABLEKS                       R11 R16 K47 ["onSelectionCleared"]
      240 CALL                             R15 1 1
      241 GETUPVAL                         R16 0
      242 GETTABLEKS                       R16 R16 K51 ["If"]
      244 DUPTABLE                         R17 K54 [{"when", "Then"}]
      245 MOVE                             R18 R8
      246 JUMPIFNOT                        R18 ; [+4]
      247 JUMPIFEQKN                       R4 K11 [0] ; [+2]
      249 LOADB                            R18 0 +1
      250 LOADB                            R18 1
      251 SETTABLEKS                       R18 R17 K52 ["when"]
      253 NEWCLOSURE                       R18 P2
      254 CAPTURE                          UPVAL U0
      255 CAPTURE                          UPVAL U5
      256 CAPTURE                          VAL R0
      257 SETTABLEKS                       R18 R17 K53 ["Then"]
      259 CALL                             R16 1 -1
      260 SETLIST                          R14 R15 -1 [1]
      262 CALL                             R13 1 -1
      263 CALL                             R12 -1 -1
      264 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETTABLEKS                       R3 R1 K8 ["peek"]
       16 GETIMPORT                        R4 K5 [require]
       18 GETTABLEKS                       R5 R0 K9 ["components"]
       20 GETTABLEKS                       R5 R5 K10 ["Registry"]
       22 CALL                             R4 1 1
       23 GETTABLEKS                       R5 R4 K11 ["MultiSelect"]
       25 GETTABLEKS                       R6 R4 K12 ["Text"]
       27 GETTABLEKS                       R7 R4 K13 ["View"]
       29 GETIMPORT                        R8 K5 [require]
       31 GETIMPORT                        R9 K1 [script]
       33 GETTABLEKS                       R9 R9 K14 ["Parent"]
       35 GETTABLEKS                       R9 R9 K15 ["helper"]
       37 CALL                             R8 1 1
       38 DUPCLOSURE                       R9 K16 [PROTO_0]
       39 DUPCLOSURE                       R10 K17 [PROTO_1]
       40 DUPCLOSURE                       R11 K18 [PROTO_5]
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R8
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R7
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R6
       47 RETURN                           R11 1
