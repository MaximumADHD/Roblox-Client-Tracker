PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Humanoid"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K1 ["FindFirstChild"]
        6 CALL                             R2 2 1
        7 JUMPIFEQKNIL                     R2 ; [+9]
        9 LOADK                            R5 K2 ["NumberValue"]
       10 NAMECALL                         R3 R2 K3 ["IsA"]
       12 CALL                             R3 2 1
       13 JUMPIFNOT                        R3 ; [+3]
       14 SETTABLEKS                       R1 R2 K4 ["Value"]
       16 RETURN                           R0 0
       17 JUMPIFNOTEQKNIL                  R2 ; [+14]
       19 GETIMPORT                        R3 K7 [Instance.new]
       21 LOADK                            R4 K2 ["NumberValue"]
       22 CALL                             R3 1 1
       23 SETTABLEKS                       R0 R3 K8 ["Name"]
       25 SETTABLEKS                       R1 R3 K4 ["Value"]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K0 ["Humanoid"]
       30 SETTABLEKS                       R4 R3 K9 ["Parent"]
       32 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["avatar"]
        3 GETTABLEKS                       R2 R2 K1 ["WorldModel"]
        5 GETUPVAL                         R4 1
        6 GETTABLE                         R3 R4 R1
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["setAvatarPartScaleTypeValueObjects"]
       10 MOVE                             R5 R2
       11 MOVE                             R6 R3
       12 CALL                             R4 2 0
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K3 ["types"]
       16 GETTABLE                         R4 R5 R3
       17 JUMPIFNOTEQKNIL                  R4 ; [+2]
       19 LOADB                            R6 0 +1
       20 LOADB                            R6 1
       21 FASTCALL2K                       ASSERT R6 K4 ; [+4]
       23 LOADK                            R7 K4 ["Picked scaling type that has no values"]
       24 GETIMPORT                        R5 K6 [assert]
       26 CALL                             R5 2 0
       27 NEWCLOSURE                       R5 P0
       28 CAPTURE                          VAL R2
       29 GETTABLEKS                       R6 R4 K7 ["BodyTypeScale"]
       31 GETTABLEKS                       R7 R2 K8 ["Humanoid"]
       33 LOADK                            R9 K7 ["BodyTypeScale"]
       34 NAMECALL                         R7 R7 K9 ["FindFirstChild"]
       36 CALL                             R7 2 1
       37 JUMPIFEQKNIL                     R7 ; [+9]
       39 LOADK                            R10 K10 ["NumberValue"]
       40 NAMECALL                         R8 R7 K11 ["IsA"]
       42 CALL                             R8 2 1
       43 JUMPIFNOT                        R8 ; [+3]
       44 SETTABLEKS                       R6 R7 K12 ["Value"]
       46 JUMP                             ; [+15]
       47 JUMPIFNOTEQKNIL                  R7 ; [+14]
       49 GETIMPORT                        R8 K15 [Instance.new]
       51 LOADK                            R9 K10 ["NumberValue"]
       52 CALL                             R8 1 1
       53 LOADK                            R9 K7 ["BodyTypeScale"]
       54 SETTABLEKS                       R9 R8 K16 ["Name"]
       56 SETTABLEKS                       R6 R8 K12 ["Value"]
       58 GETTABLEKS                       R9 R2 K8 ["Humanoid"]
       60 SETTABLEKS                       R9 R8 K17 ["Parent"]
       62 GETTABLEKS                       R6 R4 K18 ["BodyProportionScale"]
       64 GETTABLEKS                       R7 R2 K8 ["Humanoid"]
       66 LOADK                            R9 K18 ["BodyProportionScale"]
       67 NAMECALL                         R7 R7 K9 ["FindFirstChild"]
       69 CALL                             R7 2 1
       70 JUMPIFEQKNIL                     R7 ; [+9]
       72 LOADK                            R10 K10 ["NumberValue"]
       73 NAMECALL                         R8 R7 K11 ["IsA"]
       75 CALL                             R8 2 1
       76 JUMPIFNOT                        R8 ; [+3]
       77 SETTABLEKS                       R6 R7 K12 ["Value"]
       79 RETURN                           R0 0
       80 JUMPIFNOTEQKNIL                  R7 ; [+14]
       82 GETIMPORT                        R8 K15 [Instance.new]
       84 LOADK                            R9 K10 ["NumberValue"]
       85 CALL                             R8 1 1
       86 LOADK                            R9 K18 ["BodyProportionScale"]
       87 SETTABLEKS                       R9 R8 K16 ["Name"]
       89 SETTABLEKS                       R6 R8 K12 ["Value"]
       91 GETTABLEKS                       R9 R2 K8 ["Humanoid"]
       93 SETTABLEKS                       R9 R8 K17 ["Parent"]
       95 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["findCachedValidationResponse"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["avatar"]
        6 GETTABLEKS                       R1 R1 K2 ["WorldModel"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["revalidateBundle"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["avatar"]
        6 GETTABLEKS                       R1 R1 K2 ["WorldModel"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["validateBundle"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["avatar"]
        6 GETTABLEKS                       R1 R1 K2 ["WorldModel"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K1 ["use"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["useContext"]
       11 GETUPVAL                         R4 3
       12 GETTABLEKS                       R4 R4 K3 ["Context"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R0 K4 ["type"]
       17 JUMPIFNOTEQKS                    R4 K5 ["autoSetup"] ; [+901]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K2 ["useContext"]
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K3 ["Context"]
       25 CALL                             R4 1 1
       26 GETUPVAL                         R5 5
       27 NAMECALL                         R5 R5 K1 ["use"]
       29 CALL                             R5 1 1
       30 LOADK                            R8 K6 ["openAutoSetupOptions"]
       31 NAMECALL                         R6 R5 K7 ["report"]
       33 CALL                             R6 2 0
       34 GETUPVAL                         R6 2
       35 GETTABLEKS                       R6 R6 K8 ["createElement"]
       37 GETUPVAL                         R7 6
       38 DUPTABLE                         R8 K12 [{["OnFocusLost"], ["Priority"] = -999999}]
       39 GETTABLEKS                       R9 R0 K13 ["close"]
       41 SETTABLEKS                       R9 R8 K9 ["OnFocusLost"]
       43 GETUPVAL                         R9 2
       44 GETTABLEKS                       R9 R9 K8 ["createElement"]
       46 GETUPVAL                         R10 7
       47 DUPTABLE                         R11 K25 [{["AnchorPoint"], ["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["Padding"], ["Position"], ["Size"], ["Spacing"] = 8, ["Style"] = "SubtleBox"}]
       48 GETIMPORT                        R12 K27 [Vector2.new]
       50 LOADN                            R13 0
       51 LOADN                            R14 1
       52 CALL                             R12 2 1
       53 SETTABLEKS                       R12 R11 K14 ["AnchorPoint"]
       55 GETIMPORT                        R12 K30 [Enum.AutomaticSize.XY]
       57 SETTABLEKS                       R12 R11 K15 ["AutomaticSize"]
       59 GETIMPORT                        R12 K32 [Enum.HorizontalAlignment.Left]
       61 SETTABLEKS                       R12 R11 K16 ["HorizontalAlignment"]
       63 GETIMPORT                        R12 K35 [Enum.FillDirection.Vertical]
       65 SETTABLEKS                       R12 R11 K17 ["Layout"]
       67 DUPTABLE                         R12 K40 [{["Top"] = 4, ["Bottom"] = 4, ["Left"] = 8, ["Right"] = 8}]
       68 SETTABLEKS                       R12 R11 K18 ["Padding"]
       70 GETIMPORT                        R12 K42 [UDim2.new]
       72 LOADN                            R13 0
       73 LOADN                            R14 0
       74 LOADN                            R15 1
       75 LOADN                            R16 -32
       76 CALL                             R12 4 1
       77 SETTABLEKS                       R12 R11 K19 ["Position"]
       79 GETIMPORT                        R12 K42 [UDim2.new]
       81 LOADN                            R13 0
       82 LOADN                            R14 0
       83 LOADN                            R15 0
       84 LOADN                            R16 0
       85 CALL                             R12 4 1
       86 SETTABLEKS                       R12 R11 K20 ["Size"]
       88 DUPTABLE                         R12 K51 [{"SetupType", "Divider", "CustomHumanoid", "RigTypeDivider", "AlignFront", "ReduceTriangles", "DecalToDynamicHead", "EnableAdditionalHeadProcessing"}]
       89 GETUPVAL                         R13 2
       90 GETTABLEKS                       R13 R13 K8 ["createElement"]
       92 GETUPVAL                         R14 7
       93 DUPTABLE                         R15 K53 [{["LayoutOrder"], ["Layout"], ["HorizontalAlignment"], ["AutomaticSize"], ["Spacing"] = 4}]
       94 NAMECALL                         R16 R1 K54 ["getNextOrder"]
       96 CALL                             R16 1 1
       97 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
       99 GETIMPORT                        R16 K35 [Enum.FillDirection.Vertical]
      101 SETTABLEKS                       R16 R15 K17 ["Layout"]
      103 GETIMPORT                        R16 K32 [Enum.HorizontalAlignment.Left]
      105 SETTABLEKS                       R16 R15 K16 ["HorizontalAlignment"]
      107 GETIMPORT                        R16 K56 [Enum.AutomaticSize.Y]
      109 SETTABLEKS                       R16 R15 K15 ["AutomaticSize"]
      111 DUPTABLE                         R16 K59 [{"Platform", "Development"}]
      112 GETUPVAL                         R17 2
      113 GETTABLEKS                       R17 R17 K8 ["createElement"]
      115 GETUPVAL                         R18 8
      116 DUPTABLE                         R19 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      117 NAMECALL                         R20 R1 K54 ["getNextOrder"]
      119 CALL                             R20 1 1
      120 SETTABLEKS                       R20 R19 K52 ["LayoutOrder"]
      122 LOADK                            R22 K65 ["AutoSetupOptions"]
      123 LOADK                            R23 K66 ["PlatformAvatarTitle"]
      124 NAMECALL                         R20 R2 K67 ["getText"]
      126 CALL                             R20 3 1
      127 SETTABLEKS                       R20 R19 K60 ["title"]
      129 LOADK                            R22 K65 ["AutoSetupOptions"]
      130 LOADK                            R23 K68 ["PlatformAvatarDescription"]
      131 NAMECALL                         R20 R2 K67 ["getText"]
      133 CALL                             R20 3 1
      134 SETTABLEKS                       R20 R19 K61 ["text"]
      136 GETUPVAL                         R20 9
      137 GETTABLEKS                       R20 R20 K69 ["Enums"]
      139 GETTABLEKS                       R20 R20 K70 ["PopoverSide"]
      141 GETTABLEKS                       R20 R20 K39 ["Right"]
      143 SETTABLEKS                       R20 R19 K62 ["side"]
      145 GETUPVAL                         R20 9
      146 GETTABLEKS                       R20 R20 K69 ["Enums"]
      148 GETTABLEKS                       R20 R20 K71 ["PopoverAlign"]
      150 GETTABLEKS                       R20 R20 K72 ["Start"]
      152 SETTABLEKS                       R20 R19 K63 ["align"]
      154 GETUPVAL                         R20 2
      155 GETTABLEKS                       R20 R20 K8 ["createElement"]
      157 GETUPVAL                         R21 10
      158 DUPTABLE                         R22 K78 [{["Key"] = 1, ["OnClick"], ["Selected"], ["Text"]}]
      159 GETTABLEKS                       R23 R4 K79 ["set"]
      161 GETTABLEKS                       R23 R23 K80 ["setupType"]
      163 SETTABLEKS                       R23 R22 K75 ["OnClick"]
      165 GETTABLEKS                       R24 R4 K81 ["value"]
      167 GETTABLEKS                       R24 R24 K80 ["setupType"]
      169 JUMPIFEQKN                       R24 K74 [1] ; [+2]
      171 LOADB                            R23 0 +1
      172 LOADB                            R23 1
      173 SETTABLEKS                       R23 R22 K76 ["Selected"]
      175 LOADK                            R25 K65 ["AutoSetupOptions"]
      176 LOADK                            R26 K82 ["PlatformAvatar"]
      177 NAMECALL                         R23 R2 K67 ["getText"]
      179 CALL                             R23 3 1
      180 SETTABLEKS                       R23 R22 K77 ["Text"]
      182 CALL                             R20 2 -1
      183 CALL                             R17 -1 1
      184 SETTABLEKS                       R17 R16 K57 ["Platform"]
      186 GETUPVAL                         R17 2
      187 GETTABLEKS                       R17 R17 K8 ["createElement"]
      189 GETUPVAL                         R18 8
      190 DUPTABLE                         R19 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      191 NAMECALL                         R20 R1 K54 ["getNextOrder"]
      193 CALL                             R20 1 1
      194 SETTABLEKS                       R20 R19 K52 ["LayoutOrder"]
      196 LOADK                            R22 K65 ["AutoSetupOptions"]
      197 LOADK                            R23 K83 ["DevelopmentAvatarTitle"]
      198 NAMECALL                         R20 R2 K67 ["getText"]
      200 CALL                             R20 3 1
      201 SETTABLEKS                       R20 R19 K60 ["title"]
      203 LOADK                            R22 K65 ["AutoSetupOptions"]
      204 LOADK                            R23 K84 ["DevelopmentAvatarDescription"]
      205 NAMECALL                         R20 R2 K67 ["getText"]
      207 CALL                             R20 3 1
      208 SETTABLEKS                       R20 R19 K61 ["text"]
      210 GETUPVAL                         R20 9
      211 GETTABLEKS                       R20 R20 K69 ["Enums"]
      213 GETTABLEKS                       R20 R20 K70 ["PopoverSide"]
      215 GETTABLEKS                       R20 R20 K39 ["Right"]
      217 SETTABLEKS                       R20 R19 K62 ["side"]
      219 GETUPVAL                         R20 9
      220 GETTABLEKS                       R20 R20 K69 ["Enums"]
      222 GETTABLEKS                       R20 R20 K71 ["PopoverAlign"]
      224 GETTABLEKS                       R20 R20 K72 ["Start"]
      226 SETTABLEKS                       R20 R19 K63 ["align"]
      228 GETUPVAL                         R20 2
      229 GETTABLEKS                       R20 R20 K8 ["createElement"]
      231 GETUPVAL                         R21 10
      232 DUPTABLE                         R22 K86 [{["Key"] = 2, ["OnClick"], ["Selected"], ["Text"]}]
      233 GETTABLEKS                       R23 R4 K79 ["set"]
      235 GETTABLEKS                       R23 R23 K80 ["setupType"]
      237 SETTABLEKS                       R23 R22 K75 ["OnClick"]
      239 GETTABLEKS                       R24 R4 K81 ["value"]
      241 GETTABLEKS                       R24 R24 K80 ["setupType"]
      243 JUMPIFEQKN                       R24 K85 [2] ; [+2]
      245 LOADB                            R23 0 +1
      246 LOADB                            R23 1
      247 SETTABLEKS                       R23 R22 K76 ["Selected"]
      249 LOADK                            R25 K65 ["AutoSetupOptions"]
      250 LOADK                            R26 K87 ["DevelopmentAvatar"]
      251 NAMECALL                         R23 R2 K67 ["getText"]
      253 CALL                             R23 3 1
      254 SETTABLEKS                       R23 R22 K77 ["Text"]
      256 CALL                             R20 2 -1
      257 CALL                             R17 -1 1
      258 SETTABLEKS                       R17 R16 K58 ["Development"]
      260 CALL                             R13 3 1
      261 SETTABLEKS                       R13 R12 K43 ["SetupType"]
      263 GETUPVAL                         R13 2
      264 GETTABLEKS                       R13 R13 K8 ["createElement"]
      266 GETUPVAL                         R14 11
      267 DUPTABLE                         R15 K88 [{"LayoutOrder"}]
      268 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      270 CALL                             R16 1 1
      271 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      273 CALL                             R13 2 1
      274 SETTABLEKS                       R13 R12 K44 ["Divider"]
      276 GETUPVAL                         R14 12
      277 CALL                             R14 0 1
      278 JUMPIFNOT                        R14 ; [+256]
      279 GETUPVAL                         R13 2
      280 GETTABLEKS                       R13 R13 K8 ["createElement"]
      282 GETUPVAL                         R14 7
      283 DUPTABLE                         R15 K53 [{["LayoutOrder"], ["Layout"], ["HorizontalAlignment"], ["AutomaticSize"], ["Spacing"] = 4}]
      284 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      286 CALL                             R16 1 1
      287 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      289 GETIMPORT                        R16 K35 [Enum.FillDirection.Vertical]
      291 SETTABLEKS                       R16 R15 K17 ["Layout"]
      293 GETIMPORT                        R16 K32 [Enum.HorizontalAlignment.Left]
      295 SETTABLEKS                       R16 R15 K16 ["HorizontalAlignment"]
      297 GETIMPORT                        R16 K56 [Enum.AutomaticSize.Y]
      299 SETTABLEKS                       R16 R15 K15 ["AutomaticSize"]
      301 DUPTABLE                         R16 K92 [{"Standard", "AdditionalJoints", "NonHumanoid"}]
      302 GETUPVAL                         R17 2
      303 GETTABLEKS                       R17 R17 K8 ["createElement"]
      305 GETUPVAL                         R18 8
      306 DUPTABLE                         R19 K93 [{["LayoutOrder"] = 1, ["title"], ["text"], ["side"], ["align"]}]
      307 LOADK                            R22 K65 ["AutoSetupOptions"]
      308 LOADK                            R23 K94 ["R15"]
      309 NAMECALL                         R20 R2 K67 ["getText"]
      311 CALL                             R20 3 1
      312 SETTABLEKS                       R20 R19 K60 ["title"]
      314 LOADK                            R22 K65 ["AutoSetupOptions"]
      315 LOADK                            R23 K95 ["R15Title"]
      316 NAMECALL                         R20 R2 K67 ["getText"]
      318 CALL                             R20 3 1
      319 SETTABLEKS                       R20 R19 K61 ["text"]
      321 GETUPVAL                         R20 9
      322 GETTABLEKS                       R20 R20 K69 ["Enums"]
      324 GETTABLEKS                       R20 R20 K70 ["PopoverSide"]
      326 GETTABLEKS                       R20 R20 K39 ["Right"]
      328 SETTABLEKS                       R20 R19 K62 ["side"]
      330 GETUPVAL                         R20 9
      331 GETTABLEKS                       R20 R20 K69 ["Enums"]
      333 GETTABLEKS                       R20 R20 K71 ["PopoverAlign"]
      335 GETTABLEKS                       R20 R20 K72 ["Start"]
      337 SETTABLEKS                       R20 R19 K63 ["align"]
      339 GETUPVAL                         R20 2
      340 GETTABLEKS                       R20 R20 K8 ["createElement"]
      342 GETUPVAL                         R21 10
      343 DUPTABLE                         R22 K96 [{"Key", "OnClick", "Selected", "Text"}]
      344 GETUPVAL                         R23 13
      345 GETTABLEKS                       R23 R23 K89 ["Standard"]
      347 SETTABLEKS                       R23 R22 K73 ["Key"]
      349 GETTABLEKS                       R23 R4 K79 ["set"]
      351 GETTABLEKS                       R23 R23 K97 ["rigType"]
      353 SETTABLEKS                       R23 R22 K75 ["OnClick"]
      355 GETTABLEKS                       R24 R4 K81 ["value"]
      357 GETTABLEKS                       R24 R24 K97 ["rigType"]
      359 GETUPVAL                         R25 13
      360 GETTABLEKS                       R25 R25 K89 ["Standard"]
      362 JUMPIFEQ                         R24 R25 ; [+2]
      364 LOADB                            R23 0 +1
      365 LOADB                            R23 1
      366 SETTABLEKS                       R23 R22 K76 ["Selected"]
      368 LOADK                            R25 K65 ["AutoSetupOptions"]
      369 LOADK                            R26 K94 ["R15"]
      370 NAMECALL                         R23 R2 K67 ["getText"]
      372 CALL                             R23 3 1
      373 SETTABLEKS                       R23 R22 K77 ["Text"]
      375 CALL                             R20 2 -1
      376 CALL                             R17 -1 1
      377 SETTABLEKS                       R17 R16 K89 ["Standard"]
      379 GETUPVAL                         R17 2
      380 GETTABLEKS                       R17 R17 K8 ["createElement"]
      382 GETUPVAL                         R18 8
      383 DUPTABLE                         R19 K98 [{["LayoutOrder"] = 2, ["title"], ["text"], ["side"], ["align"]}]
      384 LOADK                            R22 K65 ["AutoSetupOptions"]
      385 LOADK                            R23 K99 ["AdvancedR15"]
      386 NAMECALL                         R20 R2 K67 ["getText"]
      388 CALL                             R20 3 1
      389 SETTABLEKS                       R20 R19 K60 ["title"]
      391 LOADK                            R22 K65 ["AutoSetupOptions"]
      392 LOADK                            R23 K100 ["AdvancedR15Title"]
      393 NAMECALL                         R20 R2 K67 ["getText"]
      395 CALL                             R20 3 1
      396 SETTABLEKS                       R20 R19 K61 ["text"]
      398 GETUPVAL                         R20 9
      399 GETTABLEKS                       R20 R20 K69 ["Enums"]
      401 GETTABLEKS                       R20 R20 K70 ["PopoverSide"]
      403 GETTABLEKS                       R20 R20 K39 ["Right"]
      405 SETTABLEKS                       R20 R19 K62 ["side"]
      407 GETUPVAL                         R20 9
      408 GETTABLEKS                       R20 R20 K69 ["Enums"]
      410 GETTABLEKS                       R20 R20 K71 ["PopoverAlign"]
      412 GETTABLEKS                       R20 R20 K72 ["Start"]
      414 SETTABLEKS                       R20 R19 K63 ["align"]
      416 GETUPVAL                         R20 2
      417 GETTABLEKS                       R20 R20 K8 ["createElement"]
      419 GETUPVAL                         R21 10
      420 DUPTABLE                         R22 K96 [{"Key", "OnClick", "Selected", "Text"}]
      421 GETUPVAL                         R23 13
      422 GETTABLEKS                       R23 R23 K90 ["AdditionalJoints"]
      424 SETTABLEKS                       R23 R22 K73 ["Key"]
      426 GETTABLEKS                       R23 R4 K79 ["set"]
      428 GETTABLEKS                       R23 R23 K97 ["rigType"]
      430 SETTABLEKS                       R23 R22 K75 ["OnClick"]
      432 GETTABLEKS                       R24 R4 K81 ["value"]
      434 GETTABLEKS                       R24 R24 K97 ["rigType"]
      436 GETUPVAL                         R25 13
      437 GETTABLEKS                       R25 R25 K90 ["AdditionalJoints"]
      439 JUMPIFEQ                         R24 R25 ; [+2]
      441 LOADB                            R23 0 +1
      442 LOADB                            R23 1
      443 SETTABLEKS                       R23 R22 K76 ["Selected"]
      445 LOADK                            R25 K65 ["AutoSetupOptions"]
      446 LOADK                            R26 K99 ["AdvancedR15"]
      447 NAMECALL                         R23 R2 K67 ["getText"]
      449 CALL                             R23 3 1
      450 SETTABLEKS                       R23 R22 K77 ["Text"]
      452 CALL                             R20 2 -1
      453 CALL                             R17 -1 1
      454 SETTABLEKS                       R17 R16 K90 ["AdditionalJoints"]
      456 GETUPVAL                         R17 2
      457 GETTABLEKS                       R17 R17 K8 ["createElement"]
      459 GETUPVAL                         R18 8
      460 DUPTABLE                         R19 K102 [{["LayoutOrder"] = 3, ["title"], ["text"], ["side"], ["align"]}]
      461 LOADK                            R22 K65 ["AutoSetupOptions"]
      462 LOADK                            R23 K103 ["Custom"]
      463 NAMECALL                         R20 R2 K67 ["getText"]
      465 CALL                             R20 3 1
      466 SETTABLEKS                       R20 R19 K60 ["title"]
      468 LOADK                            R22 K65 ["AutoSetupOptions"]
      469 LOADK                            R23 K104 ["CustomTitle"]
      470 NAMECALL                         R20 R2 K67 ["getText"]
      472 CALL                             R20 3 1
      473 SETTABLEKS                       R20 R19 K61 ["text"]
      475 GETUPVAL                         R20 9
      476 GETTABLEKS                       R20 R20 K69 ["Enums"]
      478 GETTABLEKS                       R20 R20 K70 ["PopoverSide"]
      480 GETTABLEKS                       R20 R20 K39 ["Right"]
      482 SETTABLEKS                       R20 R19 K62 ["side"]
      484 GETUPVAL                         R20 9
      485 GETTABLEKS                       R20 R20 K69 ["Enums"]
      487 GETTABLEKS                       R20 R20 K71 ["PopoverAlign"]
      489 GETTABLEKS                       R20 R20 K72 ["Start"]
      491 SETTABLEKS                       R20 R19 K63 ["align"]
      493 GETUPVAL                         R20 2
      494 GETTABLEKS                       R20 R20 K8 ["createElement"]
      496 GETUPVAL                         R21 10
      497 DUPTABLE                         R22 K96 [{"Key", "OnClick", "Selected", "Text"}]
      498 GETUPVAL                         R23 13
      499 GETTABLEKS                       R23 R23 K91 ["NonHumanoid"]
      501 SETTABLEKS                       R23 R22 K73 ["Key"]
      503 GETTABLEKS                       R23 R4 K79 ["set"]
      505 GETTABLEKS                       R23 R23 K97 ["rigType"]
      507 SETTABLEKS                       R23 R22 K75 ["OnClick"]
      509 GETTABLEKS                       R24 R4 K81 ["value"]
      511 GETTABLEKS                       R24 R24 K97 ["rigType"]
      513 GETUPVAL                         R25 13
      514 GETTABLEKS                       R25 R25 K91 ["NonHumanoid"]
      516 JUMPIFEQ                         R24 R25 ; [+2]
      518 LOADB                            R23 0 +1
      519 LOADB                            R23 1
      520 SETTABLEKS                       R23 R22 K76 ["Selected"]
      522 LOADK                            R25 K65 ["AutoSetupOptions"]
      523 LOADK                            R26 K103 ["Custom"]
      524 NAMECALL                         R23 R2 K67 ["getText"]
      526 CALL                             R23 3 1
      527 SETTABLEKS                       R23 R22 K77 ["Text"]
      529 CALL                             R20 2 -1
      530 CALL                             R17 -1 1
      531 SETTABLEKS                       R17 R16 K91 ["NonHumanoid"]
      533 CALL                             R13 3 1
      534 JUMP                             ; [+68]
      535 GETUPVAL                         R13 2
      536 GETTABLEKS                       R13 R13 K8 ["createElement"]
      538 GETUPVAL                         R14 8
      539 DUPTABLE                         R15 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      540 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      542 CALL                             R16 1 1
      543 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      545 LOADK                            R18 K65 ["AutoSetupOptions"]
      546 LOADK                            R19 K105 ["CustomHumanoidTitle"]
      547 NAMECALL                         R16 R2 K67 ["getText"]
      549 CALL                             R16 3 1
      550 SETTABLEKS                       R16 R15 K60 ["title"]
      552 LOADK                            R18 K65 ["AutoSetupOptions"]
      553 LOADK                            R19 K106 ["CustomHumanoidDescription"]
      554 NAMECALL                         R16 R2 K67 ["getText"]
      556 CALL                             R16 3 1
      557 SETTABLEKS                       R16 R15 K61 ["text"]
      559 GETUPVAL                         R16 9
      560 GETTABLEKS                       R16 R16 K69 ["Enums"]
      562 GETTABLEKS                       R16 R16 K70 ["PopoverSide"]
      564 GETTABLEKS                       R16 R16 K39 ["Right"]
      566 SETTABLEKS                       R16 R15 K62 ["side"]
      568 GETUPVAL                         R16 9
      569 GETTABLEKS                       R16 R16 K69 ["Enums"]
      571 GETTABLEKS                       R16 R16 K71 ["PopoverAlign"]
      573 GETTABLEKS                       R16 R16 K72 ["Start"]
      575 SETTABLEKS                       R16 R15 K63 ["align"]
      577 GETUPVAL                         R16 2
      578 GETTABLEKS                       R16 R16 K8 ["createElement"]
      580 GETUPVAL                         R17 14
      581 DUPTABLE                         R18 K108 [{"Checked", "OnClick", "Text"}]
      582 GETTABLEKS                       R19 R4 K81 ["value"]
      584 GETTABLEKS                       R19 R19 K109 ["customHumanoid"]
      586 SETTABLEKS                       R19 R18 K107 ["Checked"]
      588 GETTABLEKS                       R19 R4 K110 ["toggle"]
      590 GETTABLEKS                       R19 R19 K109 ["customHumanoid"]
      592 SETTABLEKS                       R19 R18 K75 ["OnClick"]
      594 LOADK                            R21 K65 ["AutoSetupOptions"]
      595 LOADK                            R22 K45 ["CustomHumanoid"]
      596 NAMECALL                         R19 R2 K67 ["getText"]
      598 CALL                             R19 3 1
      599 SETTABLEKS                       R19 R18 K77 ["Text"]
      601 CALL                             R16 2 -1
      602 CALL                             R13 -1 1
      603 SETTABLEKS                       R13 R12 K45 ["CustomHumanoid"]
      605 GETUPVAL                         R14 12
      606 CALL                             R14 0 1
      607 JUMPIFNOT                        R14 ; [+12]
      608 GETUPVAL                         R13 2
      609 GETTABLEKS                       R13 R13 K8 ["createElement"]
      611 GETUPVAL                         R14 11
      612 DUPTABLE                         R15 K88 [{"LayoutOrder"}]
      613 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      615 CALL                             R16 1 1
      616 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      618 CALL                             R13 2 1
      619 JUMP                             ; [+1]
      620 LOADNIL                          R13
      621 SETTABLEKS                       R13 R12 K46 ["RigTypeDivider"]
      623 GETUPVAL                         R13 2
      624 GETTABLEKS                       R13 R13 K8 ["createElement"]
      626 GETUPVAL                         R14 8
      627 DUPTABLE                         R15 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      628 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      630 CALL                             R16 1 1
      631 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      633 LOADK                            R18 K65 ["AutoSetupOptions"]
      634 LOADK                            R19 K111 ["AlignFrontTitle"]
      635 NAMECALL                         R16 R2 K67 ["getText"]
      637 CALL                             R16 3 1
      638 SETTABLEKS                       R16 R15 K60 ["title"]
      640 LOADK                            R18 K65 ["AutoSetupOptions"]
      641 LOADK                            R19 K112 ["AlignFrontDescription"]
      642 NAMECALL                         R16 R2 K67 ["getText"]
      644 CALL                             R16 3 1
      645 SETTABLEKS                       R16 R15 K61 ["text"]
      647 GETUPVAL                         R16 9
      648 GETTABLEKS                       R16 R16 K69 ["Enums"]
      650 GETTABLEKS                       R16 R16 K70 ["PopoverSide"]
      652 GETTABLEKS                       R16 R16 K39 ["Right"]
      654 SETTABLEKS                       R16 R15 K62 ["side"]
      656 GETUPVAL                         R16 9
      657 GETTABLEKS                       R16 R16 K69 ["Enums"]
      659 GETTABLEKS                       R16 R16 K71 ["PopoverAlign"]
      661 GETTABLEKS                       R16 R16 K72 ["Start"]
      663 SETTABLEKS                       R16 R15 K63 ["align"]
      665 GETUPVAL                         R16 2
      666 GETTABLEKS                       R16 R16 K8 ["createElement"]
      668 GETUPVAL                         R17 14
      669 DUPTABLE                         R18 K108 [{"Checked", "OnClick", "Text"}]
      670 GETTABLEKS                       R19 R4 K81 ["value"]
      672 GETTABLEKS                       R19 R19 K113 ["alignFrontAngle"]
      674 SETTABLEKS                       R19 R18 K107 ["Checked"]
      676 GETTABLEKS                       R19 R4 K110 ["toggle"]
      678 GETTABLEKS                       R19 R19 K113 ["alignFrontAngle"]
      680 SETTABLEKS                       R19 R18 K75 ["OnClick"]
      682 LOADK                            R21 K65 ["AutoSetupOptions"]
      683 LOADK                            R22 K47 ["AlignFront"]
      684 NAMECALL                         R19 R2 K67 ["getText"]
      686 CALL                             R19 3 1
      687 SETTABLEKS                       R19 R18 K77 ["Text"]
      689 CALL                             R16 2 -1
      690 CALL                             R13 -1 1
      691 SETTABLEKS                       R13 R12 K47 ["AlignFront"]
      693 GETTABLEKS                       R14 R4 K81 ["value"]
      695 GETTABLEKS                       R14 R14 K80 ["setupType"]
      697 JUMPIFNOTEQKN                    R14 K85 [2] ; [+70]
      699 GETUPVAL                         R13 2
      700 GETTABLEKS                       R13 R13 K8 ["createElement"]
      702 GETUPVAL                         R14 8
      703 DUPTABLE                         R15 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      704 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      706 CALL                             R16 1 1
      707 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      709 LOADK                            R18 K65 ["AutoSetupOptions"]
      710 LOADK                            R19 K114 ["ReduceTrianglesTitle"]
      711 NAMECALL                         R16 R2 K67 ["getText"]
      713 CALL                             R16 3 1
      714 SETTABLEKS                       R16 R15 K60 ["title"]
      716 LOADK                            R18 K65 ["AutoSetupOptions"]
      717 LOADK                            R19 K115 ["ReduceTrianglesDescription"]
      718 NAMECALL                         R16 R2 K67 ["getText"]
      720 CALL                             R16 3 1
      721 SETTABLEKS                       R16 R15 K61 ["text"]
      723 GETUPVAL                         R16 9
      724 GETTABLEKS                       R16 R16 K69 ["Enums"]
      726 GETTABLEKS                       R16 R16 K70 ["PopoverSide"]
      728 GETTABLEKS                       R16 R16 K39 ["Right"]
      730 SETTABLEKS                       R16 R15 K62 ["side"]
      732 GETUPVAL                         R16 9
      733 GETTABLEKS                       R16 R16 K69 ["Enums"]
      735 GETTABLEKS                       R16 R16 K71 ["PopoverAlign"]
      737 GETTABLEKS                       R16 R16 K72 ["Start"]
      739 SETTABLEKS                       R16 R15 K63 ["align"]
      741 GETUPVAL                         R16 2
      742 GETTABLEKS                       R16 R16 K8 ["createElement"]
      744 GETUPVAL                         R17 14
      745 DUPTABLE                         R18 K108 [{"Checked", "OnClick", "Text"}]
      746 GETTABLEKS                       R19 R4 K81 ["value"]
      748 GETTABLEKS                       R19 R19 K116 ["reduceTriangles"]
      750 SETTABLEKS                       R19 R18 K107 ["Checked"]
      752 GETTABLEKS                       R19 R4 K110 ["toggle"]
      754 GETTABLEKS                       R19 R19 K116 ["reduceTriangles"]
      756 SETTABLEKS                       R19 R18 K75 ["OnClick"]
      758 LOADK                            R21 K65 ["AutoSetupOptions"]
      759 LOADK                            R22 K48 ["ReduceTriangles"]
      760 NAMECALL                         R19 R2 K67 ["getText"]
      762 CALL                             R19 3 1
      763 SETTABLEKS                       R19 R18 K77 ["Text"]
      765 CALL                             R16 2 -1
      766 CALL                             R13 -1 1
      767 JUMP                             ; [+1]
      768 LOADNIL                          R13
      769 SETTABLEKS                       R13 R12 K48 ["ReduceTriangles"]
      771 GETUPVAL                         R14 15
      772 CALL                             R14 0 1
      773 JUMPIFNOT                        R14 ; [+69]
      774 GETUPVAL                         R13 2
      775 GETTABLEKS                       R13 R13 K8 ["createElement"]
      777 GETUPVAL                         R14 8
      778 DUPTABLE                         R15 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      779 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      781 CALL                             R16 1 1
      782 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      784 LOADK                            R18 K65 ["AutoSetupOptions"]
      785 LOADK                            R19 K117 ["DecalToDynamicHeadTitle"]
      786 NAMECALL                         R16 R2 K67 ["getText"]
      788 CALL                             R16 3 1
      789 SETTABLEKS                       R16 R15 K60 ["title"]
      791 LOADK                            R18 K65 ["AutoSetupOptions"]
      792 LOADK                            R19 K118 ["DecalToDynamicHeadDescription"]
      793 NAMECALL                         R16 R2 K67 ["getText"]
      795 CALL                             R16 3 1
      796 SETTABLEKS                       R16 R15 K61 ["text"]
      798 GETUPVAL                         R16 9
      799 GETTABLEKS                       R16 R16 K69 ["Enums"]
      801 GETTABLEKS                       R16 R16 K70 ["PopoverSide"]
      803 GETTABLEKS                       R16 R16 K39 ["Right"]
      805 SETTABLEKS                       R16 R15 K62 ["side"]
      807 GETUPVAL                         R16 9
      808 GETTABLEKS                       R16 R16 K69 ["Enums"]
      810 GETTABLEKS                       R16 R16 K71 ["PopoverAlign"]
      812 GETTABLEKS                       R16 R16 K72 ["Start"]
      814 SETTABLEKS                       R16 R15 K63 ["align"]
      816 GETUPVAL                         R16 2
      817 GETTABLEKS                       R16 R16 K8 ["createElement"]
      819 GETUPVAL                         R17 14
      820 DUPTABLE                         R18 K108 [{"Checked", "OnClick", "Text"}]
      821 GETTABLEKS                       R19 R4 K81 ["value"]
      823 GETTABLEKS                       R19 R19 K119 ["decalToDynamicHead"]
      825 SETTABLEKS                       R19 R18 K107 ["Checked"]
      827 GETTABLEKS                       R19 R4 K110 ["toggle"]
      829 GETTABLEKS                       R19 R19 K119 ["decalToDynamicHead"]
      831 SETTABLEKS                       R19 R18 K75 ["OnClick"]
      833 LOADK                            R21 K65 ["AutoSetupOptions"]
      834 LOADK                            R22 K49 ["DecalToDynamicHead"]
      835 NAMECALL                         R19 R2 K67 ["getText"]
      837 CALL                             R19 3 1
      838 SETTABLEKS                       R19 R18 K77 ["Text"]
      840 CALL                             R16 2 -1
      841 CALL                             R13 -1 1
      842 JUMP                             ; [+1]
      843 LOADNIL                          R13
      844 SETTABLEKS                       R13 R12 K49 ["DecalToDynamicHead"]
      846 GETUPVAL                         R13 2
      847 GETTABLEKS                       R13 R13 K8 ["createElement"]
      849 GETUPVAL                         R14 8
      850 DUPTABLE                         R15 K64 [{"LayoutOrder", "title", "text", "side", "align"}]
      851 NAMECALL                         R16 R1 K54 ["getNextOrder"]
      853 CALL                             R16 1 1
      854 SETTABLEKS                       R16 R15 K52 ["LayoutOrder"]
      856 LOADK                            R18 K65 ["AutoSetupOptions"]
      857 LOADK                            R19 K120 ["EnableAdditionalHeadProcessingTitle"]
      858 NAMECALL                         R16 R2 K67 ["getText"]
      860 CALL                             R16 3 1
      861 SETTABLEKS                       R16 R15 K60 ["title"]
      863 LOADK                            R18 K65 ["AutoSetupOptions"]
      864 LOADK                            R19 K121 ["EnableAdditionalHeadProcessingDescription"]
      865 NAMECALL                         R16 R2 K67 ["getText"]
      867 CALL                             R16 3 1
      868 SETTABLEKS                       R16 R15 K61 ["text"]
      870 GETUPVAL                         R16 9
      871 GETTABLEKS                       R16 R16 K69 ["Enums"]
      873 GETTABLEKS                       R16 R16 K70 ["PopoverSide"]
      875 GETTABLEKS                       R16 R16 K39 ["Right"]
      877 SETTABLEKS                       R16 R15 K62 ["side"]
      879 GETUPVAL                         R16 9
      880 GETTABLEKS                       R16 R16 K69 ["Enums"]
      882 GETTABLEKS                       R16 R16 K71 ["PopoverAlign"]
      884 GETTABLEKS                       R16 R16 K72 ["Start"]
      886 SETTABLEKS                       R16 R15 K63 ["align"]
      888 GETUPVAL                         R16 2
      889 GETTABLEKS                       R16 R16 K8 ["createElement"]
      891 GETUPVAL                         R17 14
      892 DUPTABLE                         R18 K108 [{"Checked", "OnClick", "Text"}]
      893 GETTABLEKS                       R19 R4 K81 ["value"]
      895 GETTABLEKS                       R19 R19 K122 ["enableAdditionalHeadProcessing"]
      897 SETTABLEKS                       R19 R18 K107 ["Checked"]
      899 GETTABLEKS                       R19 R4 K110 ["toggle"]
      901 GETTABLEKS                       R19 R19 K122 ["enableAdditionalHeadProcessing"]
      903 SETTABLEKS                       R19 R18 K75 ["OnClick"]
      905 LOADK                            R21 K65 ["AutoSetupOptions"]
      906 LOADK                            R22 K50 ["EnableAdditionalHeadProcessing"]
      907 NAMECALL                         R19 R2 K67 ["getText"]
      909 CALL                             R19 3 1
      910 SETTABLEKS                       R19 R18 K77 ["Text"]
      912 CALL                             R16 2 -1
      913 CALL                             R13 -1 1
      914 SETTABLEKS                       R13 R12 K50 ["EnableAdditionalHeadProcessing"]
      916 CALL                             R9 3 -1
      917 CALL                             R6 -1 -1
      918 RETURN                           R6 -1
      919 GETUPVAL                         R4 16
      920 DUPTABLE                         R5 K124 [{"Avatar"}]
      921 GETTABLEKS                       R6 R0 K125 ["avatar"]
      923 SETTABLEKS                       R6 R5 K123 ["Avatar"]
      925 CALL                             R4 1 1
      926 GETUPVAL                         R5 2
      927 GETTABLEKS                       R5 R5 K126 ["useCallback"]
      929 NEWCLOSURE                       R6 P0
      930 CAPTURE                          VAL R0
      931 CAPTURE                          UPVAL U17
      932 CAPTURE                          UPVAL U18
      933 NEWTABLE                         R7 0 1
      935 GETTABLEKS                       R8 R0 K125 ["avatar"]
      937 GETTABLEKS                       R8 R8 K127 ["WorldModel"]
      939 SETLIST                          R7 R8 1 [1]
      941 CALL                             R5 2 1
      942 GETUPVAL                         R6 2
      943 GETTABLEKS                       R6 R6 K128 ["useMemo"]
      945 NEWCLOSURE                       R7 P1
      946 CAPTURE                          VAL R3
      947 CAPTURE                          VAL R0
      948 NEWTABLE                         R8 0 3
      950 GETTABLEKS                       R9 R3 K129 ["findCachedValidationResponse"]
      952 GETTABLEKS                       R10 R0 K125 ["avatar"]
      954 GETTABLEKS                       R10 R10 K127 ["WorldModel"]
      956 GETTABLEKS                       R11 R0 K125 ["avatar"]
      958 GETTABLEKS                       R11 R11 K130 ["LatestWorldModelHash"]
      960 SETLIST                          R8 R9 3 [1]
      962 CALL                             R6 2 1
      963 LOADB                            R7 0
      964 JUMPIFEQKNIL                     R6 ; [+3]
      966 GETTABLEKS                       R7 R6 K131 ["completed"]
      968 GETUPVAL                         R8 2
      969 GETTABLEKS                       R8 R8 K126 ["useCallback"]
      971 NEWCLOSURE                       R9 P2
      972 CAPTURE                          VAL R3
      973 CAPTURE                          VAL R0
      974 NEWTABLE                         R10 0 1
      976 GETTABLEKS                       R11 R0 K125 ["avatar"]
      978 GETTABLEKS                       R11 R11 K127 ["WorldModel"]
      980 SETLIST                          R10 R11 1 [1]
      982 CALL                             R8 2 1
      983 GETUPVAL                         R9 2
      984 GETTABLEKS                       R9 R9 K126 ["useCallback"]
      986 NEWCLOSURE                       R10 P3
      987 CAPTURE                          VAL R3
      988 CAPTURE                          VAL R0
      989 NEWTABLE                         R11 0 2
      991 GETTABLEKS                       R12 R3 K132 ["validateBundle"]
      993 GETTABLEKS                       R13 R0 K125 ["avatar"]
      995 GETTABLEKS                       R13 R13 K127 ["WorldModel"]
      997 SETLIST                          R11 R12 2 [1]
      999 CALL                             R9 2 1
     1000 GETUPVAL                         R10 19
     1001 GETTABLEKS                       R11 R0 K125 ["avatar"]
     1003 CALL                             R10 1 1
     1004 GETTABLEKS                       R11 R10 K133 ["autoSetupOriginalScale"]
     1006 JUMPIFNOT                        R11 ; [+16]
     1007 GETTABLEKS                       R14 R10 K133 ["autoSetupOriginalScale"]
     1009 GETTABLEKS                       R15 R0 K125 ["avatar"]
     1011 GETTABLEKS                       R15 R15 K134 ["ProportionalScale"]
     1013 SUB                              R13 R14 R15
     1014 FASTCALL1                        MATH_ABS R13 ; [+2]
     1015 GETIMPORT                        R12 K137 [math.abs]
     1017 CALL                             R12 1 1
     1018 LOADK                            R13 K138 [0.001]
     1019 JUMPIFLT                         R13 R12 ; [+2]
     1021 LOADB                            R11 0 +1
     1022 LOADB                            R11 1
     1023 GETUPVAL                         R12 2
     1024 GETTABLEKS                       R12 R12 K8 ["createElement"]
     1026 GETUPVAL                         R13 6
     1027 DUPTABLE                         R14 K139 [{"OnFocusLost"}]
     1028 GETTABLEKS                       R15 R0 K13 ["close"]
     1030 SETTABLEKS                       R15 R14 K9 ["OnFocusLost"]
     1032 GETUPVAL                         R15 2
     1033 GETTABLEKS                       R15 R15 K8 ["createElement"]
     1035 GETUPVAL                         R16 7
     1036 DUPTABLE                         R17 K140 [{["AnchorPoint"], ["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["Padding"], ["Position"], ["Style"] = "SubtleBox"}]
     1037 GETIMPORT                        R18 K27 [Vector2.new]
     1039 LOADN                            R19 0
     1040 LOADN                            R20 1
     1041 CALL                             R18 2 1
     1042 SETTABLEKS                       R18 R17 K14 ["AnchorPoint"]
     1044 GETIMPORT                        R18 K30 [Enum.AutomaticSize.XY]
     1046 SETTABLEKS                       R18 R17 K15 ["AutomaticSize"]
     1048 GETIMPORT                        R18 K32 [Enum.HorizontalAlignment.Left]
     1050 SETTABLEKS                       R18 R17 K16 ["HorizontalAlignment"]
     1052 GETIMPORT                        R18 K35 [Enum.FillDirection.Vertical]
     1054 SETTABLEKS                       R18 R17 K17 ["Layout"]
     1056 DUPTABLE                         R18 K40 [{["Top"] = 4, ["Bottom"] = 4, ["Left"] = 8, ["Right"] = 8}]
     1057 SETTABLEKS                       R18 R17 K18 ["Padding"]
     1059 GETIMPORT                        R18 K42 [UDim2.new]
     1061 LOADN                            R19 0
     1062 LOADN                            R20 0
     1063 LOADN                            R21 1
     1064 LOADN                            R22 -32
     1065 CALL                             R18 4 1
     1066 SETTABLEKS                       R18 R17 K19 ["Position"]
     1068 DUPTABLE                         R18 K144 [{"RerunValidation", "RevertScale", "Proportions"}]
     1069 GETUPVAL                         R19 2
     1070 GETTABLEKS                       R19 R19 K8 ["createElement"]
     1072 GETUPVAL                         R20 20
     1073 DUPTABLE                         R21 K146 [{["AutomaticSize"], ["LayoutOrder"], ["Text"], ["Size"], ["Style"] = "IconOnly", ["OnClick"]}]
     1074 GETIMPORT                        R22 K148 [Enum.AutomaticSize.X]
     1076 SETTABLEKS                       R22 R21 K15 ["AutomaticSize"]
     1078 NAMECALL                         R22 R1 K54 ["getNextOrder"]
     1080 CALL                             R22 1 1
     1081 SETTABLEKS                       R22 R21 K52 ["LayoutOrder"]
     1083 GETUPVAL                         R23 21
     1084 CALL                             R23 0 1
     1085 JUMPIFNOT                        R23 ; [+8]
     1086 JUMPIFNOTEQKNIL                  R6 ; [+7]
     1088 LOADK                            R24 K149 ["AvatarSettings"]
     1089 LOADK                            R25 K150 ["RunValidation"]
     1090 NAMECALL                         R22 R2 K67 ["getText"]
     1092 CALL                             R22 3 1
     1093 JUMP                             ; [+5]
     1094 LOADK                            R24 K149 ["AvatarSettings"]
     1095 LOADK                            R25 K141 ["RerunValidation"]
     1096 NAMECALL                         R22 R2 K67 ["getText"]
     1098 CALL                             R22 3 1
     1099 SETTABLEKS                       R22 R21 K77 ["Text"]
     1101 GETIMPORT                        R22 K152 [UDim2.fromOffset]
     1103 LOADN                            R23 0
     1104 LOADN                            R24 32
     1105 CALL                             R22 2 1
     1106 SETTABLEKS                       R22 R21 K20 ["Size"]
     1108 JUMPIFNOT                        R7 ; [+2]
     1109 MOVE                             R22 R8
     1110 JUMP                             ; [+8]
     1111 GETUPVAL                         R23 21
     1112 CALL                             R23 0 1
     1113 JUMPIFNOT                        R23 ; [+4]
     1114 JUMPIFNOTEQKNIL                  R6 ; [+3]
     1116 MOVE                             R22 R9
     1117 JUMP                             ; [+1]
     1118 LOADNIL                          R22
     1119 SETTABLEKS                       R22 R21 K75 ["OnClick"]
     1121 CALL                             R19 2 1
     1122 SETTABLEKS                       R19 R18 K141 ["RerunValidation"]
     1124 LOADB                            R19 0
     1125 GETTABLEKS                       R20 R10 K133 ["autoSetupOriginalScale"]
     1127 JUMPIFEQKNIL                     R20 ; [+65]
     1129 GETUPVAL                         R19 2
     1130 GETTABLEKS                       R19 R19 K8 ["createElement"]
     1132 GETUPVAL                         R20 20
     1133 DUPTABLE                         R21 K154 [{["AutomaticSize"], ["LayoutOrder"], ["Text"], ["Size"], ["Style"] = "IconOnly", ["OnClick"], ["TooltipText"]}]
     1134 GETIMPORT                        R22 K148 [Enum.AutomaticSize.X]
     1136 SETTABLEKS                       R22 R21 K15 ["AutomaticSize"]
     1138 NAMECALL                         R22 R1 K54 ["getNextOrder"]
     1140 CALL                             R22 1 1
     1141 SETTABLEKS                       R22 R21 K52 ["LayoutOrder"]
     1143 JUMPIFNOT                        R11 ; [+6]
     1144 LOADK                            R24 K149 ["AvatarSettings"]
     1145 LOADK                            R25 K142 ["RevertScale"]
     1146 NAMECALL                         R22 R2 K67 ["getText"]
     1148 CALL                             R22 3 1
     1149 JUMP                             ; [+5]
     1150 LOADK                            R24 K149 ["AvatarSettings"]
     1151 LOADK                            R25 K155 ["ScaleToAvatarRequirements"]
     1152 NAMECALL                         R22 R2 K67 ["getText"]
     1154 CALL                             R22 3 1
     1155 SETTABLEKS                       R22 R21 K77 ["Text"]
     1157 GETIMPORT                        R22 K152 [UDim2.fromOffset]
     1159 LOADN                            R23 0
     1160 LOADN                            R24 32
     1161 CALL                             R22 2 1
     1162 SETTABLEKS                       R22 R21 K20 ["Size"]
     1164 GETTABLEKS                       R23 R10 K133 ["autoSetupOriginalScale"]
     1166 JUMPIFEQKNIL                     R23 ; [+8]
     1168 JUMPIFNOT                        R11 ; [+3]
     1169 GETTABLEKS                       R22 R10 K156 ["revertScale"]
     1171 JUMP                             ; [+4]
     1172 GETTABLEKS                       R22 R10 K157 ["setScaleToAvatarRequirements"]
     1174 JUMP                             ; [+1]
     1175 LOADNIL                          R22
     1176 SETTABLEKS                       R22 R21 K75 ["OnClick"]
     1178 JUMPIFNOT                        R11 ; [+6]
     1179 LOADK                            R24 K149 ["AvatarSettings"]
     1180 LOADK                            R25 K142 ["RevertScale"]
     1181 NAMECALL                         R22 R2 K67 ["getText"]
     1183 CALL                             R22 3 1
     1184 JUMP                             ; [+5]
     1185 LOADK                            R24 K149 ["AvatarSettings"]
     1186 LOADK                            R25 K155 ["ScaleToAvatarRequirements"]
     1187 NAMECALL                         R22 R2 K67 ["getText"]
     1189 CALL                             R22 3 1
     1190 SETTABLEKS                       R22 R21 K153 ["TooltipText"]
     1192 CALL                             R19 2 1
     1193 SETTABLEKS                       R19 R18 K142 ["RevertScale"]
     1195 GETUPVAL                         R19 2
     1196 GETTABLEKS                       R19 R19 K8 ["createElement"]
     1198 GETUPVAL                         R20 7
     1199 DUPTABLE                         R21 K158 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"], ["Spacing"] = 8, ["Size"]}]
     1200 GETIMPORT                        R22 K148 [Enum.AutomaticSize.X]
     1202 SETTABLEKS                       R22 R21 K15 ["AutomaticSize"]
     1204 GETIMPORT                        R22 K160 [Enum.FillDirection.Horizontal]
     1206 SETTABLEKS                       R22 R21 K17 ["Layout"]
     1208 NAMECALL                         R22 R1 K54 ["getNextOrder"]
     1210 CALL                             R22 1 1
     1211 SETTABLEKS                       R22 R21 K52 ["LayoutOrder"]
     1213 GETIMPORT                        R22 K152 [UDim2.fromOffset]
     1215 LOADN                            R23 0
     1216 LOADN                            R24 32
     1217 CALL                             R22 2 1
     1218 SETTABLEKS                       R22 R21 K20 ["Size"]
     1220 DUPTABLE                         R22 K163 [{"Label", "Selection"}]
     1221 GETUPVAL                         R23 2
     1222 GETTABLEKS                       R23 R23 K8 ["createElement"]
     1224 GETUPVAL                         R24 22
     1225 DUPTABLE                         R25 K165 [{"AutomaticSize", "LayoutOrder", "Text", "TextXAlignment"}]
     1226 GETIMPORT                        R26 K148 [Enum.AutomaticSize.X]
     1228 SETTABLEKS                       R26 R25 K15 ["AutomaticSize"]
     1230 NAMECALL                         R26 R1 K54 ["getNextOrder"]
     1232 CALL                             R26 1 1
     1233 SETTABLEKS                       R26 R25 K52 ["LayoutOrder"]
     1235 LOADK                            R28 K149 ["AvatarSettings"]
     1236 LOADK                            R29 K143 ["Proportions"]
     1237 NAMECALL                         R26 R2 K67 ["getText"]
     1239 CALL                             R26 3 1
     1240 SETTABLEKS                       R26 R25 K77 ["Text"]
     1242 GETIMPORT                        R26 K166 [Enum.TextXAlignment.Left]
     1244 SETTABLEKS                       R26 R25 K164 ["TextXAlignment"]
     1246 CALL                             R23 2 1
     1247 SETTABLEKS                       R23 R22 K161 ["Label"]
     1249 GETUPVAL                         R23 2
     1250 GETTABLEKS                       R23 R23 K8 ["createElement"]
     1252 GETUPVAL                         R24 23
     1253 DUPTABLE                         R25 K173 [{["LayoutOrder"], ["OnItemActivated"], ["Width"] = 180, ["SelectedIndex"], ["PlaceholderText"], ["Items"]}]
     1254 NAMECALL                         R26 R1 K54 ["getNextOrder"]
     1256 CALL                             R26 1 1
     1257 SETTABLEKS                       R26 R25 K52 ["LayoutOrder"]
     1259 SETTABLEKS                       R5 R25 K167 ["OnItemActivated"]
     1261 JUMPIFNOTEQKNIL                  R4 ; [+3]
     1263 LOADNIL                          R26
     1264 JUMP                             ; [+5]
     1265 GETIMPORT                        R26 K176 [table.find]
     1267 GETUPVAL                         R27 17
     1268 MOVE                             R28 R4
     1269 CALL                             R26 2 1
     1270 SETTABLEKS                       R26 R25 K170 ["SelectedIndex"]
     1272 LOADK                            R28 K149 ["AvatarSettings"]
     1273 LOADK                            R29 K177 ["Mixed"]
     1274 NAMECALL                         R26 R2 K67 ["getText"]
     1276 CALL                             R26 3 1
     1277 SETTABLEKS                       R26 R25 K171 ["PlaceholderText"]
     1279 GETUPVAL                         R26 17
     1280 SETTABLEKS                       R26 R25 K172 ["Items"]
     1282 CALL                             R23 2 1
     1283 SETTABLEKS                       R23 R22 K162 ["Selection"]
     1285 CALL                             R19 3 1
     1286 SETTABLEKS                       R19 R18 K143 ["Proportions"]
     1288 CALL                             R15 3 -1
     1289 CALL                             R12 -1 -1
     1290 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["AutoSetupOptionsContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Util"]
       22 GETTABLEKS                       R3 R3 K10 ["AvatarScalingTypes"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K11 ["Packages"]
       29 GETTABLEKS                       R4 R4 K12 ["Foundation"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K11 ["Packages"]
       36 GETTABLEKS                       R5 R5 K13 ["Framework"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K11 ["Packages"]
       43 GETTABLEKS                       R6 R6 K14 ["React"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K6 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Types"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K6 ["Src"]
       57 GETTABLEKS                       R8 R8 K7 ["Components"]
       59 GETTABLEKS                       R8 R8 K16 ["UGCValidationContext"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K6 ["Src"]
       66 GETTABLEKS                       R9 R9 K17 ["Flags"]
       68 GETTABLEKS                       R9 R9 K18 ["getFFlagAvatarAutosetupDecalToDynamicHeadOption"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K6 ["Src"]
       75 GETTABLEKS                       R10 R10 K17 ["Flags"]
       77 GETTABLEKS                       R10 R10 K19 ["getEngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K6 ["Src"]
       84 GETTABLEKS                       R11 R11 K17 ["Flags"]
       86 GETTABLEKS                       R11 R11 K20 ["getFFlagAvatarPreviewerAutoValidatePlatformOnly"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K6 ["Src"]
       93 GETTABLEKS                       R12 R12 K21 ["Hooks"]
       95 GETTABLEKS                       R12 R12 K22 ["useResizeAvatarHelper"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K6 ["Src"]
      102 GETTABLEKS                       R13 R13 K7 ["Components"]
      104 GETTABLEKS                       R13 R13 K23 ["Sizing"]
      106 GETTABLEKS                       R13 R13 K24 ["useAvatarProportions"]
      108 CALL                             R12 1 1
      109 GETTABLEKS                       R13 R4 K25 ["UI"]
      111 GETTABLEKS                       R14 R13 K26 ["CaptureFocus"]
      113 GETTABLEKS                       R15 R13 K27 ["Checkbox"]
      115 GETTABLEKS                       R16 R13 K28 ["IconButton"]
      117 GETTABLEKS                       R17 R13 K29 ["RadioButton"]
      119 GETTABLEKS                       R18 R13 K30 ["SelectInput"]
      121 GETTABLEKS                       R19 R13 K31 ["Separator"]
      123 GETTABLEKS                       R20 R13 K32 ["TextLabel"]
      125 GETTABLEKS                       R21 R13 K33 ["Pane"]
      127 GETTABLEKS                       R22 R3 K34 ["Tooltip"]
      129 GETTABLEKS                       R23 R1 K35 ["RIG_TYPE"]
      131 GETTABLEKS                       R24 R4 K9 ["Util"]
      133 GETTABLEKS                       R24 R24 K36 ["LayoutOrderIterator"]
      135 GETTABLEKS                       R25 R4 K37 ["ContextServices"]
      137 GETTABLEKS                       R25 R25 K38 ["Analytics"]
      139 GETTABLEKS                       R26 R4 K37 ["ContextServices"]
      141 GETTABLEKS                       R26 R26 K39 ["Localization"]
      143 NEWTABLE                         R27 0 3
      145 LOADK                            R28 K40 ["Classic"]
      146 LOADK                            R29 K41 ["ProportionsNormal"]
      147 LOADK                            R30 K42 ["ProportionsSlender"]
      148 SETLIST                          R27 R28 3 [1]
      150 DUPCLOSURE                       R28 K43 [PROTO_5]
      151 CAPTURE                          VAL R24
      152 CAPTURE                          VAL R26
      153 CAPTURE                          VAL R5
      154 CAPTURE                          VAL R7
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R25
      157 CAPTURE                          VAL R14
      158 CAPTURE                          VAL R21
      159 CAPTURE                          VAL R22
      160 CAPTURE                          VAL R3
      161 CAPTURE                          VAL R17
      162 CAPTURE                          VAL R19
      163 CAPTURE                          VAL R9
      164 CAPTURE                          VAL R23
      165 CAPTURE                          VAL R15
      166 CAPTURE                          VAL R8
      167 CAPTURE                          VAL R12
      168 CAPTURE                          VAL R27
      169 CAPTURE                          VAL R2
      170 CAPTURE                          VAL R11
      171 CAPTURE                          VAL R16
      172 CAPTURE                          VAL R10
      173 CAPTURE                          VAL R20
      174 CAPTURE                          VAL R18
      175 RETURN                           R28 1
