MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K7 ["Styling"]
       20 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       22 GETIMPORT                        R3 K11 [UDim2.fromOffset]
       24 LOADN                            R4 200
       25 LOADN                            R5 50
       26 CALL                             R3 2 1
       27 GETIMPORT                        R4 K11 [UDim2.fromOffset]
       29 LOADN                            R5 50
       30 LOADN                            R6 50
       31 CALL                             R4 2 1
       32 MOVE                             R5 R2
       33 LOADK                            R6 K12 [".Component-TokenExamples"]
       34 DUPTABLE                         R7 K14 [{"Size"}]
       35 GETIMPORT                        R8 K16 [UDim2.fromScale]
       37 LOADN                            R9 1
       38 LOADN                            R10 1
       39 CALL                             R8 2 1
       40 SETTABLEKS                       R8 R7 K13 ["Size"]
       42 NEWTABLE                         R8 0 36
       44 MOVE                             R9 R2
       45 LOADK                            R10 K17 [">> TextLabel"]
       46 DUPTABLE                         R11 K25 [{["Size"], ["AutomaticSize"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1, ["TextSize"] = 14}]
       47 GETIMPORT                        R12 K16 [UDim2.fromScale]
       49 LOADN                            R13 1
       50 LOADN                            R14 1
       51 CALL                             R12 2 1
       52 SETTABLEKS                       R12 R11 K13 ["Size"]
       54 GETIMPORT                        R12 K28 [Enum.AutomaticSize.XY]
       56 SETTABLEKS                       R12 R11 K18 ["AutomaticSize"]
       58 GETIMPORT                        R12 K30 [Enum.TextXAlignment.Center]
       60 SETTABLEKS                       R12 R11 K19 ["TextXAlignment"]
       62 GETIMPORT                        R12 K31 [Enum.TextYAlignment.Center]
       64 SETTABLEKS                       R12 R11 K20 ["TextYAlignment"]
       66 CALL                             R9 2 1
       67 MOVE                             R10 R2
       68 LOADK                            R11 K32 ["> #BackgroundDefault"]
       69 DUPTABLE                         R12 K35 [{["Size"], ["BackgroundColor3"] = "$BackgroundDefault"}]
       70 SETTABLEKS                       R3 R12 K13 ["Size"]
       72 CALL                             R10 2 1
       73 MOVE                             R11 R2
       74 LOADK                            R12 K36 ["> #BackgroundPaper"]
       75 DUPTABLE                         R13 K38 [{["Size"], ["BackgroundColor3"] = "$BackgroundPaper"}]
       76 SETTABLEKS                       R3 R13 K13 ["Size"]
       78 CALL                             R11 2 1
       79 MOVE                             R12 R2
       80 LOADK                            R13 K39 ["> #ForegroundMain"]
       81 DUPTABLE                         R14 K41 [{["Size"], ["BackgroundColor3"] = "$ForegroundMain"}]
       82 SETTABLEKS                       R3 R14 K13 ["Size"]
       84 CALL                             R12 2 1
       85 MOVE                             R13 R2
       86 LOADK                            R14 K42 ["> #ForegroundMuted"]
       87 DUPTABLE                         R15 K44 [{["Size"], ["BackgroundColor3"] = "$ForegroundMuted"}]
       88 SETTABLEKS                       R3 R15 K13 ["Size"]
       90 CALL                             R13 2 1
       91 MOVE                             R14 R2
       92 LOADK                            R15 K45 ["> #ForegroundContrast"]
       93 DUPTABLE                         R16 K47 [{["Size"], ["BackgroundColor3"] = "$ForegroundContrast"}]
       94 SETTABLEKS                       R3 R16 K13 ["Size"]
       96 CALL                             R14 2 1
       97 MOVE                             R15 R2
       98 LOADK                            R16 K48 ["> #TextPrimary"]
       99 DUPTABLE                         R17 K51 [{["Size"], ["TextColor3"] = "$TextPrimary"}]
      100 SETTABLEKS                       R3 R17 K13 ["Size"]
      102 CALL                             R15 2 1
      103 MOVE                             R16 R2
      104 LOADK                            R17 K52 ["> #TextSecondary"]
      105 DUPTABLE                         R18 K54 [{["Size"], ["TextColor3"] = "$TextSecondary"}]
      106 SETTABLEKS                       R3 R18 K13 ["Size"]
      108 CALL                             R16 2 1
      109 MOVE                             R17 R2
      110 LOADK                            R18 K55 ["> #TextContrast"]
      111 DUPTABLE                         R19 K57 [{["Size"], ["TextColor3"] = "$TextContrast"}]
      112 SETTABLEKS                       R3 R19 K13 ["Size"]
      114 CALL                             R17 2 1
      115 MOVE                             R18 R2
      116 LOADK                            R19 K58 ["> #TextLink"]
      117 DUPTABLE                         R20 K60 [{["Size"], ["TextColor3"] = "$TextLink"}]
      118 SETTABLEKS                       R3 R20 K13 ["Size"]
      120 NEWTABLE                         R21 0 1
      122 MOVE                             R22 R2
      123 LOADK                            R23 K61 [":hover"]
      124 DUPTABLE                         R24 K62 [{["TextColor3"] = "$TextLink"}]
      125 CALL                             R22 2 -1
      126 SETLIST                          R21 R22 -1 [1]
      128 CALL                             R18 3 1
      129 MOVE                             R19 R2
      130 LOADK                            R20 K63 ["> #TextDisabled"]
      131 DUPTABLE                         R21 K65 [{["Size"], ["TextColor3"] = "$TextDisabled"}]
      132 SETTABLEKS                       R3 R21 K13 ["Size"]
      134 CALL                             R19 2 1
      135 MOVE                             R20 R2
      136 LOADK                            R21 K66 ["> #TextError"]
      137 DUPTABLE                         R22 K68 [{["Size"], ["TextColor3"] = "$TextError"}]
      138 SETTABLEKS                       R3 R22 K13 ["Size"]
      140 CALL                             R20 2 1
      141 MOVE                             R21 R2
      142 LOADK                            R22 K69 ["> #TextSuccess"]
      143 DUPTABLE                         R23 K71 [{["Size"], ["TextColor3"] = "$TextSuccess"}]
      144 SETTABLEKS                       R3 R23 K13 ["Size"]
      146 CALL                             R21 2 1
      147 MOVE                             R22 R2
      148 LOADK                            R23 K72 ["> #TextWarning"]
      149 DUPTABLE                         R24 K74 [{["Size"], ["TextColor3"] = "$TextWarning"}]
      150 SETTABLEKS                       R3 R24 K13 ["Size"]
      152 CALL                             R22 2 1
      153 MOVE                             R23 R2
      154 LOADK                            R24 K75 ["> #ErrorMain"]
      155 DUPTABLE                         R25 K77 [{["Size"], ["BackgroundColor3"] = "$ErrorMain"}]
      156 SETTABLEKS                       R3 R25 K13 ["Size"]
      158 CALL                             R23 2 1
      159 MOVE                             R24 R2
      160 LOADK                            R25 K78 ["> #SuccessMain"]
      161 DUPTABLE                         R26 K80 [{["Size"], ["BackgroundColor3"] = "$SuccessMain"}]
      162 SETTABLEKS                       R3 R26 K13 ["Size"]
      164 CALL                             R24 2 1
      165 SETLIST                          R8 R9 16 [1]
      167 MOVE                             R9 R2
      168 LOADK                            R10 K81 ["> #WarningMain"]
      169 DUPTABLE                         R11 K83 [{["Size"], ["BackgroundColor3"] = "$WarningMain"}]
      170 SETTABLEKS                       R3 R11 K13 ["Size"]
      172 CALL                             R9 2 1
      173 MOVE                             R10 R2
      174 LOADK                            R11 K84 ["> #ActionHover"]
      175 DUPTABLE                         R12 K86 [{["Size"], ["BackgroundColor3"] = "$ActionEnabled"}]
      176 SETTABLEKS                       R3 R12 K13 ["Size"]
      178 NEWTABLE                         R13 0 1
      180 MOVE                             R14 R2
      181 LOADK                            R15 K61 [":hover"]
      182 DUPTABLE                         R16 K88 [{["BackgroundColor3"] = "$ActionHover"}]
      183 CALL                             R14 2 -1
      184 SETLIST                          R13 R14 -1 [1]
      186 CALL                             R10 3 1
      187 MOVE                             R11 R2
      188 LOADK                            R12 K89 ["> #ActionEnabled"]
      189 DUPTABLE                         R13 K86 [{["Size"], ["BackgroundColor3"] = "$ActionEnabled"}]
      190 SETTABLEKS                       R3 R13 K13 ["Size"]
      192 CALL                             R11 2 1
      193 MOVE                             R12 R2
      194 LOADK                            R13 K90 ["> #ActionSelected"]
      195 DUPTABLE                         R14 K92 [{["Size"], ["BackgroundColor3"] = "$ActionSelected"}]
      196 SETTABLEKS                       R3 R14 K13 ["Size"]
      198 CALL                             R12 2 1
      199 MOVE                             R13 R2
      200 LOADK                            R14 K93 ["> #ActionActivated"]
      201 DUPTABLE                         R15 K95 [{["Size"], ["BackgroundColor3"] = "$ActionActivated"}]
      202 SETTABLEKS                       R3 R15 K13 ["Size"]
      204 CALL                             R13 2 1
      205 MOVE                             R14 R2
      206 LOADK                            R15 K96 ["> #ActionFocusBorder"]
      207 DUPTABLE                         R16 K99 [{["Size"], ["BackgroundColor3"] = "$ActionEnabled", ["BorderColor3"] = "$ActionFocusBorder"}]
      208 SETTABLEKS                       R3 R16 K13 ["Size"]
      210 CALL                             R14 2 1
      211 MOVE                             R15 R2
      212 LOADK                            R16 K100 ["> #PrimaryMain"]
      213 DUPTABLE                         R17 K102 [{["Size"], ["BackgroundColor3"] = "$PrimaryMain"}]
      214 SETTABLEKS                       R3 R17 K13 ["Size"]
      216 CALL                             R15 2 1
      217 MOVE                             R16 R2
      218 LOADK                            R17 K103 ["> #PrimaryHoverBackground"]
      219 DUPTABLE                         R18 K102 [{["Size"], ["BackgroundColor3"] = "$PrimaryMain"}]
      220 SETTABLEKS                       R3 R18 K13 ["Size"]
      222 NEWTABLE                         R19 0 1
      224 MOVE                             R20 R2
      225 LOADK                            R21 K61 [":hover"]
      226 DUPTABLE                         R22 K105 [{["BackgroundColor3"] = "$PrimaryHoverBackground"}]
      227 CALL                             R20 2 -1
      228 SETLIST                          R19 R20 -1 [1]
      230 CALL                             R16 3 1
      231 MOVE                             R17 R2
      232 LOADK                            R18 K106 ["> #SecondaryMain"]
      233 DUPTABLE                         R19 K108 [{["Size"], ["BackgroundColor3"] = "$SecondaryMain"}]
      234 SETTABLEKS                       R3 R19 K13 ["Size"]
      236 CALL                             R17 2 1
      237 MOVE                             R18 R2
      238 LOADK                            R19 K109 ["> #SecondaryMuted"]
      239 DUPTABLE                         R20 K111 [{["Size"], ["BackgroundColor3"] = "$SecondaryMuted"}]
      240 SETTABLEKS                       R3 R20 K13 ["Size"]
      242 CALL                             R18 2 1
      243 MOVE                             R19 R2
      244 LOADK                            R20 K112 ["> #SecondaryContrast"]
      245 DUPTABLE                         R21 K114 [{["Size"], ["BackgroundColor3"] = "$SecondaryContrast"}]
      246 SETTABLEKS                       R3 R21 K13 ["Size"]
      248 CALL                             R19 2 1
      249 MOVE                             R20 R2
      250 LOADK                            R21 K115 ["> #SecondaryHoverBackground"]
      251 DUPTABLE                         R22 K108 [{["Size"], ["BackgroundColor3"] = "$SecondaryMain"}]
      252 SETTABLEKS                       R3 R22 K13 ["Size"]
      254 NEWTABLE                         R23 0 1
      256 MOVE                             R24 R2
      257 LOADK                            R25 K61 [":hover"]
      258 DUPTABLE                         R26 K117 [{["BackgroundColor3"] = "$SecondaryHoverBackground"}]
      259 CALL                             R24 2 -1
      260 SETLIST                          R23 R24 -1 [1]
      262 CALL                             R20 3 1
      263 MOVE                             R21 R2
      264 LOADK                            R22 K118 ["> #SecondaryHoverOutlineBorder"]
      265 DUPTABLE                         R23 K120 [{["Size"], ["BackgroundColor3"] = "$SecondaryMain", ["BorderColor3"] = "$SecondaryHoverOutlineBorder"}]
      266 SETTABLEKS                       R3 R23 K13 ["Size"]
      268 CALL                             R21 2 1
      269 MOVE                             R22 R2
      270 LOADK                            R23 K121 ["> #SecondaryRestingOutlineBorder"]
      271 DUPTABLE                         R24 K123 [{["Size"], ["BackgroundColor3"] = "$SecondaryMain", ["BorderColor3"] = "$SecondaryRestingOutlineBorder"}]
      272 SETTABLEKS                       R3 R24 K13 ["Size"]
      274 CALL                             R22 2 1
      275 MOVE                             R23 R2
      276 LOADK                            R24 K124 ["> #FilledInputBackground"]
      277 DUPTABLE                         R25 K126 [{["Size"], ["BackgroundColor3"] = "$FilledInputBackground"}]
      278 SETTABLEKS                       R3 R25 K13 ["Size"]
      280 CALL                             R23 2 1
      281 MOVE                             R24 R2
      282 LOADK                            R25 K127 ["> #Divider"]
      283 DUPTABLE                         R26 K129 [{["Size"], ["BackgroundColor3"] = "$Divider"}]
      284 SETTABLEKS                       R3 R26 K13 ["Size"]
      286 CALL                             R24 2 1
      287 SETLIST                          R8 R9 16 [17]
      289 MOVE                             R9 R2
      290 LOADK                            R10 K130 ["> #CheckboxUncheckedImage"]
      291 DUPTABLE                         R11 K133 [{["Size"], ["Image"] = "$CheckboxUncheckedImage"}]
      292 SETTABLEKS                       R4 R11 K13 ["Size"]
      294 CALL                             R9 2 1
      295 MOVE                             R10 R2
      296 LOADK                            R11 K134 ["> #CheckboxCheckedImage"]
      297 DUPTABLE                         R12 K136 [{["Size"], ["Image"] = "$CheckboxCheckedImage"}]
      298 SETTABLEKS                       R4 R12 K13 ["Size"]
      300 CALL                             R10 2 1
      301 MOVE                             R11 R2
      302 LOADK                            R12 K137 ["> #CheckboxIndeterminateImage"]
      303 DUPTABLE                         R13 K139 [{["Size"], ["Image"] = "$CheckboxIndeterminateImage"}]
      304 SETTABLEKS                       R4 R13 K13 ["Size"]
      306 CALL                             R11 2 1
      307 MOVE                             R12 R2
      308 LOADK                            R13 K140 ["> #CheckboxDisabledImage"]
      309 DUPTABLE                         R14 K142 [{["Size"], ["Image"] = "$CheckboxDisabledImage"}]
      310 SETTABLEKS                       R4 R14 K13 ["Size"]
      312 CALL                             R12 2 -1
      313 SETLIST                          R8 R9 -1 [33]
      315 CALL                             R5 3 -1
      316 RETURN                           R5 -1
