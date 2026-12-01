PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETIMPORT                        R0 K1 [print]
        4 LOADK                            R1 K2 ["[SystemMenu] Resizing panel; height:"]
        5 GETUPVAL                         R2 1
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 2
        8 GETUPVAL                         R2 3
        9 GETIMPORT                        R3 K5 [Vector2.new]
       11 LOADN                            R4 0
       12 GETUPVAL                         R5 1
       13 CALL                             R3 2 -1
       14 NAMECALL                         R0 R0 K6 ["SetSizeAsync"]
       16 CALL                             R0 -1 0
       17 GETUPVAL                         R0 0
       18 JUMPIFNOT                        R0 ; [+4]
       19 GETIMPORT                        R0 K1 [print]
       21 LOADK                            R1 K7 ["[SystemMenu] Panel resized"]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETIMPORT                        R1 K1 [print]
        4 LOADK                            R2 K2 ["[SystemMenu] Received system button rectangle:"]
        5 MOVE                             R3 R0
        6 LOADK                            R4 K3 ["current height:"]
        7 GETUPVAL                         R5 1
        8 CALL                             R1 4 0
        9 GETTABLEKS                       R1 R0 K4 ["Height"]
       11 LOADN                            R2 0
       12 JUMPIFLE                         R1 R2 ; [+6]
       14 GETTABLEKS                       R1 R0 K4 ["Height"]
       16 GETUPVAL                         R2 1
       17 JUMPIFNOTEQ                      R1 R2 ; [+2]
       19 RETURN                           R0 0
       20 GETTABLEKS                       R1 R0 K4 ["Height"]
       22 SETUPVAL                         R1 1
       23 GETUPVAL                         R1 2
       24 JUMPIFNOT                        R1 ; [+4]
       25 GETUPVAL                         R1 3
       26 JUMPIFNOT                        R1 ; [+2]
       27 GETUPVAL                         R1 3
       28 CALL                             R1 0 0
       29 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R1 1
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+7]
        4 GETIMPORT                        R1 K1 [print]
        6 LOADK                            R2 K2 ["[SystemMenu] Received system button rectangle:"]
        7 MOVE                             R3 R0
        8 LOADK                            R4 K3 ["current height:"]
        9 GETUPVAL                         R5 2
       10 CALL                             R1 4 0
       11 GETTABLEKS                       R1 R0 K4 ["Height"]
       13 LOADN                            R2 0
       14 JUMPIFLE                         R1 R2 ; [+16]
       16 GETTABLEKS                       R1 R0 K4 ["Height"]
       18 GETUPVAL                         R2 2
       19 JUMPIFNOTEQ                      R1 R2 ; [+2]
       21 RETURN                           R0 0
       22 GETTABLEKS                       R1 R0 K4 ["Height"]
       24 SETUPVAL                         R1 2
       25 GETUPVAL                         R1 3
       26 JUMPIFNOT                        R1 ; [+4]
       27 GETUPVAL                         R1 4
       28 JUMPIFNOT                        R1 ; [+2]
       29 GETUPVAL                         R1 4
       30 CALL                             R1 0 0
       31 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K1 ["unmount"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 2
       11 NAMECALL                         R0 R0 K2 ["Destroy"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 JUMPIFEQKNIL                     R0 ; [+5]
       17 GETUPVAL                         R0 3
       18 NAMECALL                         R0 R0 K2 ["Destroy"]
       20 CALL                             R0 1 0
       21 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["EnableSystemMenuDebugLogging"]
        3 NAMECALL                         R1 R1 K3 ["GetFastFlag"]
        5 CALL                             R1 2 1
        6 JUMPIFNOT                        R1 ; [+4]
        7 GETIMPORT                        R2 K5 [print]
        9 LOADK                            R3 K6 ["[SystemMenu] Starting Ribbon setup"]
       10 CALL                             R2 1 0
       11 LOADK                            R4 K7 ["Ribbon"]
       12 DUPTABLE                         R5 K21 [{["Id"] = "Ribbon", ["InitialEnabled"] = True, ["MinSize"], ["Modal"] = False, ["Panel"] = True, ["Resizable"] = True, ["Size"], ["Title"] = "Ribbon", ["Parent"] = "studioTopBar", ["AddToParentLayout"] = True}]
       13 GETIMPORT                        R6 K24 [Vector2.new]
       15 LOADN                            R7 640
       16 GETUPVAL                         R9 0
       17 CALL                             R9 0 1
       18 JUMPIFNOT                        R9 ; [+2]
       19 LOADN                            R8 29
       20 JUMP                             ; [+1]
       21 LOADN                            R8 129
       22 CALL                             R6 2 1
       23 SETTABLEKS                       R6 R5 K11 ["MinSize"]
       25 GETIMPORT                        R6 K24 [Vector2.new]
       27 LOADN                            R7 640
       28 LOADN                            R8 129
       29 CALL                             R6 2 1
       30 SETTABLEKS                       R6 R5 K16 ["Size"]
       32 NAMECALL                         R2 R0 K25 ["CreateQWidgetPluginGui"]
       34 CALL                             R2 3 1
       35 GETIMPORT                        R3 K5 [print]
       37 LOADK                            R4 K26 ["Loading Lua Ribbon, was enabled?"]
       38 GETTABLEKS                       R5 R2 K27 ["Enabled"]
       40 CALL                             R3 2 0
       41 LOADB                            R3 1
       42 SETTABLEKS                       R3 R2 K27 ["Enabled"]
       44 LOADK                            R3 K7 ["Ribbon"]
       45 SETTABLEKS                       R3 R2 K17 ["Title"]
       47 GETUPVAL                         R3 1
       48 CALL                             R3 0 1
       49 JUMPIFNOT                        R3 ; [+3]
       50 LOADK                            R3 K7 ["Ribbon"]
       51 SETTABLEKS                       R3 R2 K28 ["Name"]
       53 GETIMPORT                        R3 K32 [Enum.ZIndexBehavior.Sibling]
       55 SETTABLEKS                       R3 R2 K30 ["ZIndexBehavior"]
       57 GETUPVAL                         R3 2
       58 CALL                             R3 0 1
       59 SETTABLEKS                       R3 R2 K33 ["TabKeyboardNavigation"]
       61 LOADK                            R5 K34 ["Floating"]
       62 DUPTABLE                         R6 K38 [{["Id"] = "Floating", ["Popup"], ["Resizable"] = True, ["Title"] = "Floating", ["ZIndex"] = 50}]
       63 DUPTABLE                         R7 K40 [{["PassesThroughMouseEvents"] = True}]
       64 SETTABLEKS                       R7 R6 K35 ["Popup"]
       66 NAMECALL                         R3 R0 K25 ["CreateQWidgetPluginGui"]
       68 CALL                             R3 3 1
       69 LOADK                            R4 K41 ["FloatingRibbon"]
       70 SETTABLEKS                       R4 R3 K17 ["Title"]
       72 GETIMPORT                        R4 K32 [Enum.ZIndexBehavior.Sibling]
       74 SETTABLEKS                       R4 R3 K30 ["ZIndexBehavior"]
       76 JUMPIFNOT                        R1 ; [+6]
       77 GETIMPORT                        R4 K5 [print]
       79 LOADK                            R5 K42 ["[SystemMenu] Starting widget setup; custom window chrome:"]
       80 GETUPVAL                         R6 3
       81 CALL                             R6 0 -1
       82 CALL                             R4 -1 0
       83 LOADNIL                          R4
       84 LOADNIL                          R5
       85 LOADB                            R6 0
       86 GETUPVAL                         R7 3
       87 CALL                             R7 0 1
       88 JUMPIFNOT                        R7 ; [+203]
       89 LOADK                            R9 K43 ["WindowChromeController"]
       90 NAMECALL                         R7 R0 K44 ["GetPluginComponent"]
       92 CALL                             R7 2 1
       93 JUMPIFNOT                        R1 ; [+4]
       94 GETIMPORT                        R8 K5 [print]
       96 LOADK                            R9 K45 ["[SystemMenu] WindowChromeController acquired; querying menu visibility"]
       97 CALL                             R8 1 0
       98 NAMECALL                         R8 R7 K46 ["IsSystemMenuInWindowAsync"]
      100 CALL                             R8 1 1
      101 MOVE                             R6 R8
      102 JUMPIFNOT                        R1 ; [+5]
      103 GETIMPORT                        R8 K5 [print]
      105 LOADK                            R9 K47 ["[SystemMenu] Menu visible in window:"]
      106 MOVE                             R10 R6
      107 CALL                             R8 2 0
      108 GETIMPORT                        R8 K1 [game]
      110 LOADK                            R10 K48 ["RibbonSystemMenuHeightFix"]
      111 NAMECALL                         R8 R8 K3 ["GetFastFlag"]
      113 CALL                             R8 2 1
      114 JUMPIFNOT                        R1 ; [+5]
      115 GETIMPORT                        R9 K5 [print]
      117 LOADK                            R10 K49 ["[SystemMenu] Height fix enabled:"]
      118 MOVE                             R11 R8
      119 CALL                             R9 2 0
      120 LOADN                            R9 0
      121 LOADNIL                          R10
      122 JUMPIFNOT                        R8 ; [+95]
      123 LOADK                            R13 K50 ["Panels"]
      124 NAMECALL                         R11 R0 K44 ["GetPluginComponent"]
      126 CALL                             R11 2 1
      127 GETUPVAL                         R12 4
      128 GETTABLEKS                       R12 R12 K51 ["join"]
      130 NAMECALL                         R13 R0 K52 ["GetUri"]
      132 CALL                             R13 1 1
      133 DUPTABLE                         R14 K56 [{["Category"] = "Panels", ["ItemId"] = "SystemMenu"}]
      134 CALL                             R12 2 1
      135 GETIMPORT                        R13 K1 [game]
      137 LOADK                            R15 K57 ["SystemMenuTopBarHeight"]
      138 NAMECALL                         R13 R13 K58 ["GetFastInt"]
      140 CALL                             R13 2 1
      141 MOVE                             R9 R13
      142 JUMPIFNOT                        R1 ; [+5]
      143 GETIMPORT                        R13 K5 [print]
      145 LOADK                            R14 K59 ["[SystemMenu] Default topbar height:"]
      146 MOVE                             R15 R9
      147 CALL                             R13 2 0
      148 NEWCLOSURE                       R10 P0
      149 CAPTURE                          VAL R1
      150 CAPTURE                          REF R9
      151 CAPTURE                          VAL R11
      152 CAPTURE                          VAL R12
      153 LOADB                            R13 0
      154 NEWCLOSURE                       R14 P1
      155 CAPTURE                          VAL R1
      156 CAPTURE                          REF R9
      157 CAPTURE                          REF R4
      158 CAPTURE                          REF R10
      159 GETTABLEKS                       R15 R7 K60 ["SystemButtonRectChanged"]
      161 NEWCLOSURE                       R17 P2
      162 CAPTURE                          REF R13
      163 CAPTURE                          VAL R1
      164 CAPTURE                          REF R9
      165 CAPTURE                          REF R4
      166 CAPTURE                          REF R10
      167 NAMECALL                         R15 R15 K61 ["Connect"]
      169 CALL                             R15 2 1
      170 MOVE                             R5 R15
      171 JUMPIFNOT                        R1 ; [+4]
      172 GETIMPORT                        R15 K5 [print]
      174 LOADK                            R16 K62 ["[SystemMenu] Querying initial system button rectangle"]
      175 CALL                             R15 1 0
      176 NAMECALL                         R15 R7 K63 ["GetSystemButtonRectAsync"]
      178 CALL                             R15 1 1
      179 JUMPIFNOT                        R1 ; [+5]
      180 GETIMPORT                        R16 K5 [print]
      182 LOADK                            R17 K64 ["[SystemMenu] Initial system button rectangle:"]
      183 MOVE                             R18 R15
      184 CALL                             R16 2 0
      185 JUMPIFNOT                        R1 ; [+5]
      186 JUMPIFNOT                        R13 ; [+4]
      187 GETIMPORT                        R16 K5 [print]
      189 LOADK                            R17 K65 ["[SystemMenu] Keeping height from rectangle event received during initial query"]
      190 CALL                             R16 1 0
      191 JUMPIF                           R13 ; [+24]
      192 JUMPIFNOT                        R1 ; [+7]
      193 GETIMPORT                        R16 K5 [print]
      195 LOADK                            R17 K66 ["[SystemMenu] Received system button rectangle:"]
      196 MOVE                             R18 R15
      197 LOADK                            R19 K67 ["current height:"]
      198 MOVE                             R20 R9
      199 CALL                             R16 4 0
      200 GETTABLEKS                       R16 R15 K68 ["Height"]
      202 LOADN                            R17 0
      203 JUMPIFLE                         R16 R17 ; [+12]
      205 GETTABLEKS                       R16 R15 K68 ["Height"]
      207 JUMPIFNOTEQ                      R16 R9 ; [+2]
      209 JUMP                             ; [+6]
      210 GETTABLEKS                       R9 R15 K68 ["Height"]
      212 JUMPIFNOT                        R4 ; [+3]
      213 JUMPIFNOT                        R10 ; [+2]
      214 MOVE                             R16 R10
      215 CALL                             R16 0 0
      216 CLOSEUPVALS                      R13
      217 JUMP                             ; [+16]
      218 JUMPIFNOT                        R1 ; [+4]
      219 GETIMPORT                        R11 K5 [print]
      221 LOADK                            R12 K62 ["[SystemMenu] Querying initial system button rectangle"]
      222 CALL                             R11 1 0
      223 NAMECALL                         R11 R7 K63 ["GetSystemButtonRectAsync"]
      225 CALL                             R11 1 1
      226 JUMPIFNOT                        R1 ; [+5]
      227 GETIMPORT                        R12 K5 [print]
      229 LOADK                            R13 K64 ["[SystemMenu] Initial system button rectangle:"]
      230 MOVE                             R14 R11
      231 CALL                             R12 2 0
      232 GETTABLEKS                       R9 R11 K68 ["Height"]
      234 JUMPIFNOT                        R1 ; [+5]
      235 GETIMPORT                        R11 K5 [print]
      237 LOADK                            R12 K69 ["[SystemMenu] Creating widget; height:"]
      238 MOVE                             R13 R9
      239 CALL                             R11 2 0
      240 LOADK                            R13 K55 ["SystemMenu"]
      241 DUPTABLE                         R14 K72 [{["Id"] = "SystemMenu", ["InitialEnabled"] = True, ["Title"] = "SystemMenu", ["Parent"] = "studioTopBar", ["AddAsMenuBar"] = True, ["Modal"] = False, ["Panel"] = True, ["Resizable"] = True, ["Transparent"] = True, ["Size"], ["MinSize"]}]
      242 GETIMPORT                        R15 K24 [Vector2.new]
      244 LOADN                            R16 640
      245 MOVE                             R17 R9
      246 CALL                             R15 2 1
      247 SETTABLEKS                       R15 R14 K16 ["Size"]
      249 GETIMPORT                        R15 K24 [Vector2.new]
      251 LOADN                            R16 640
      252 JUMPIFNOT                        R8 ; [+2]
      253 LOADN                            R17 0
      254 JUMP                             ; [+1]
      255 MOVE                             R17 R9
      256 CALL                             R15 2 1
      257 SETTABLEKS                       R15 R14 K11 ["MinSize"]
      259 NAMECALL                         R11 R0 K25 ["CreateQWidgetPluginGui"]
      261 CALL                             R11 3 1
      262 MOVE                             R4 R11
      263 JUMPIFNOTEQKNIL                  R4 ; [+2]
      265 LOADB                            R12 0 +1
      266 LOADB                            R12 1
      267 FASTCALL2K                       ASSERT R12 K73 ; [+4]
      269 LOADK                            R13 K73 ["systemMenuWidget must be non-nil"]
      270 GETIMPORT                        R11 K75 [assert]
      272 CALL                             R11 2 0
      273 JUMPIFNOT                        R1 ; [+4]
      274 GETIMPORT                        R11 K5 [print]
      276 LOADK                            R12 K76 ["[SystemMenu] Widget created"]
      277 CALL                             R11 1 0
      278 JUMPIFNOT                        R10 ; [+2]
      279 MOVE                             R11 R10
      280 CALL                             R11 0 0
      281 LOADB                            R11 1
      282 SETTABLEKS                       R11 R4 K27 ["Enabled"]
      284 LOADK                            R11 K55 ["SystemMenu"]
      285 SETTABLEKS                       R11 R4 K28 ["Name"]
      287 GETIMPORT                        R11 K32 [Enum.ZIndexBehavior.Sibling]
      289 SETTABLEKS                       R11 R4 K30 ["ZIndexBehavior"]
      291 CLOSEUPVALS                      R9
      292 JUMPIFNOT                        R1 ; [+4]
      293 GETIMPORT                        R7 K5 [print]
      295 LOADK                            R8 K77 ["[SystemMenu] Widget setup complete"]
      296 CALL                             R7 1 0
      297 GETUPVAL                         R7 5
      298 GETTABLEKS                       R7 R7 K78 ["createElement"]
      300 GETUPVAL                         R8 6
      301 DUPTABLE                         R9 K84 [{"Plugin", "Widget", "Floating", "Mdi", "SystemMenuWidget", "IsSystemMenuVisible"}]
      302 SETTABLEKS                       R0 R9 K79 ["Plugin"]
      304 SETTABLEKS                       R2 R9 K80 ["Widget"]
      306 SETTABLEKS                       R3 R9 K34 ["Floating"]
      308 GETTABLEKS                       R10 R0 K85 ["MultipleDocumentInterfaceInstance"]
      310 SETTABLEKS                       R10 R9 K81 ["Mdi"]
      312 SETTABLEKS                       R4 R9 K82 ["SystemMenuWidget"]
      314 SETTABLEKS                       R6 R9 K83 ["IsSystemMenuVisible"]
      316 CALL                             R7 2 1
      317 GETUPVAL                         R8 7
      318 GETTABLEKS                       R8 R8 K86 ["createRoot"]
      320 MOVE                             R9 R2
      321 CALL                             R8 1 1
      322 JUMPIFNOT                        R1 ; [+5]
      323 GETIMPORT                        R9 K5 [print]
      325 LOADK                            R10 K87 ["[SystemMenu] Rendering Ribbon with SystemMenu widget:"]
      326 MOVE                             R11 R4
      327 CALL                             R9 2 0
      328 MOVE                             R11 R7
      329 NAMECALL                         R9 R8 K88 ["render"]
      331 CALL                             R9 2 0
      332 JUMPIFNOT                        R1 ; [+4]
      333 GETIMPORT                        R9 K5 [print]
      335 LOADK                            R10 K89 ["[SystemMenu] Ribbon render requested"]
      336 CALL                             R9 1 0
      337 GETTABLEKS                       R9 R0 K90 ["Unloading"]
      339 NEWCLOSURE                       R11 P3
      340 CAPTURE                          REF R5
      341 CAPTURE                          VAL R8
      342 CAPTURE                          VAL R2
      343 CAPTURE                          REF R4
      344 NAMECALL                         R9 R9 K91 ["Once"]
      346 CALL                             R9 2 0
      347 GETUPVAL                         R9 8
      348 CALL                             R9 0 1
      349 JUMPIFNOT                        R9 ; [+17]
      350 GETIMPORT                        R9 K1 [game]
      352 LOADK                            R11 K92 ["RobloxPluginGuiService"]
      353 NAMECALL                         R9 R9 K93 ["GetService"]
      355 CALL                             R9 2 1
      356 GETUPVAL                         R10 9
      357 GETTABLEKS                       R10 R10 K94 ["open"]
      359 MOVE                             R11 R0
      360 CALL                             R10 1 0
      361 GETUPVAL                         R10 9
      362 GETTABLEKS                       R10 R10 K95 ["watchDockWidgets"]
      364 MOVE                             R11 R0
      365 MOVE                             R12 R9
      366 CALL                             R10 2 0
      367 CLOSEUPVALS                      R4
      368 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["SharedFlags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagAddPublishToRightMezzanine"]
       15 CALL                             R1 1 0
       16 GETIMPORT                        R1 K5 [require]
       18 GETTABLEKS                       R2 R0 K6 ["Src"]
       20 GETTABLEKS                       R2 R2 K7 ["SharedFlags"]
       22 GETTABLEKS                       R2 R2 K9 ["getFFlagDebugEnableFoundationInspector"]
       24 CALL                             R1 1 1
       25 GETIMPORT                        R2 K5 [require]
       27 GETTABLEKS                       R3 R0 K6 ["Src"]
       29 GETTABLEKS                       R3 R3 K7 ["SharedFlags"]
       31 GETTABLEKS                       R3 R3 K10 ["getFFlagStudioRibbonMinSize"]
       33 CALL                             R2 1 1
       34 GETIMPORT                        R3 K5 [require]
       36 GETTABLEKS                       R4 R0 K6 ["Src"]
       38 GETTABLEKS                       R4 R4 K7 ["SharedFlags"]
       40 GETTABLEKS                       R4 R4 K11 ["getFFlagRibbonTextLengthImprovements"]
       42 CALL                             R3 1 1
       43 GETIMPORT                        R4 K5 [require]
       45 GETTABLEKS                       R5 R0 K6 ["Src"]
       47 GETTABLEKS                       R5 R5 K7 ["SharedFlags"]
       49 GETTABLEKS                       R5 R5 K12 ["getFeatureStudioCustomWindowChrome"]
       51 CALL                             R4 1 1
       52 GETIMPORT                        R5 K5 [require]
       54 GETTABLEKS                       R6 R0 K6 ["Src"]
       56 GETTABLEKS                       R6 R6 K7 ["SharedFlags"]
       58 GETTABLEKS                       R6 R6 K13 ["getFFlagRibbonEnableKeyboardNavigation"]
       60 CALL                             R5 1 1
       61 GETIMPORT                        R6 K5 [require]
       63 GETTABLEKS                       R7 R0 K14 ["Packages"]
       65 GETTABLEKS                       R7 R7 K15 ["React"]
       67 CALL                             R6 1 1
       68 GETIMPORT                        R7 K5 [require]
       70 GETTABLEKS                       R8 R0 K14 ["Packages"]
       72 GETTABLEKS                       R8 R8 K16 ["ReactRoblox"]
       74 CALL                             R7 1 1
       75 GETIMPORT                        R8 K5 [require]
       77 GETTABLEKS                       R9 R0 K14 ["Packages"]
       79 GETTABLEKS                       R9 R9 K17 ["StudioFoundation"]
       81 CALL                             R8 1 1
       82 GETTABLEKS                       R8 R8 K18 ["Util"]
       84 GETTABLEKS                       R8 R8 K19 ["StudioUri"]
       86 GETIMPORT                        R9 K5 [require]
       88 GETTABLEKS                       R10 R0 K6 ["Src"]
       90 GETTABLEKS                       R10 R10 K20 ["MainPlugin"]
       92 CALL                             R9 1 1
       93 GETIMPORT                        R10 K5 [require]
       95 GETTABLEKS                       R11 R0 K6 ["Src"]
       97 GETTABLEKS                       R11 R11 K21 ["FoundationInspector"]
       99 CALL                             R10 1 1
      100 DUPCLOSURE                       R11 K22 [PROTO_4]
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R3
      103 CAPTURE                          VAL R5
      104 CAPTURE                          VAL R4
      105 CAPTURE                          VAL R8
      106 CAPTURE                          VAL R6
      107 CAPTURE                          VAL R9
      108 CAPTURE                          VAL R7
      109 CAPTURE                          VAL R1
      110 CAPTURE                          VAL R10
      111 RETURN                           R11 1
