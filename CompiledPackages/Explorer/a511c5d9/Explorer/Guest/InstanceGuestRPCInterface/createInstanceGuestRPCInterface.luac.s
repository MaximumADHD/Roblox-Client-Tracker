PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["instanceOpener"]
        3 JUMPIFNOTEQKNIL                  R3 ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        9 LOADK                            R3 K1 ["Host requested openInstance without an opener"]
       10 GETIMPORT                        R1 K3 [assert]
       12 CALL                             R1 2 0
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K0 ["instanceOpener"]
       16 GETTABLEKS                       R1 R1 K4 ["open"]
       18 GETUPVAL                         R2 1
       19 GETUPVAL                         R3 2
       20 MOVE                             R4 R0
       21 LOADK                            R5 K5 ["openInstance"]
       22 CALL                             R2 3 -1
       23 CALL                             R1 -1 0
       24 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETTABLEKS                       R3 R3 K0 ["streamingInterface"]
        5 MOVE                             R4 R0
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_2:
        0 GETIMPORT                        R0 K2 [table.clear]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K3 ["instancesToInstanceId"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K4 ["watchingInstanceConnections"]
        9 LOADNIL                          R1
       10 LOADNIL                          R2
       11 FORGPREP                         R0
       12 JUMPIFNOTEQKNIL                  R4 ; [+2]
       14 LOADB                            R6 0 +1
       15 LOADB                            R6 1
       16 FASTCALL2K                       ASSERT R6 K5 ; [+4]
       18 LOADK                            R7 K5 ["Luau"]
       19 GETIMPORT                        R5 K7 [assert]
       21 CALL                             R5 2 0
       22 MOVE                             R5 R4
       23 LOADNIL                          R6
       24 LOADNIL                          R7
       25 FORGPREP                         R5
       26 NAMECALL                         R10 R9 K8 ["Disconnect"]
       28 CALL                             R10 1 0
       29 FORGLOOP                         R5 2 ; [-4]
       31 FORGLOOP                         R0 2 ; [-20]
       33 GETUPVAL                         R0 1
       34 GETTABLEKS                       R0 R0 K9 ["destroy"]
       36 CALL                             R0 0 0
       37 GETUPVAL                         R0 2
       38 GETTABLEKS                       R0 R0 K9 ["destroy"]
       40 CALL                             R0 0 0
       41 GETUPVAL                         R0 3
       42 GETTABLEKS                       R0 R0 K9 ["destroy"]
       44 CALL                             R0 0 0
       45 GETUPVAL                         R0 4
       46 JUMPIFEQKNIL                     R0 ; [+5]
       48 GETUPVAL                         R0 4
       49 GETTABLEKS                       R0 R0 K9 ["destroy"]
       51 CALL                             R0 0 0
       52 GETUPVAL                         R0 5
       53 GETTABLEKS                       R0 R0 K9 ["destroy"]
       55 CALL                             R0 0 0
       56 GETUPVAL                         R0 6
       57 GETTABLEKS                       R0 R0 K9 ["destroy"]
       59 CALL                             R0 0 0
       60 GETUPVAL                         R0 7
       61 JUMPIFNOT                        R0 ; [+4]
       62 GETUPVAL                         R0 7
       63 GETTABLEKS                       R0 R0 K9 ["destroy"]
       65 CALL                             R0 0 0
       66 GETUPVAL                         R0 8
       67 JUMPIFEQKNIL                     R0 ; [+5]
       69 GETUPVAL                         R0 8
       70 GETTABLEKS                       R0 R0 K9 ["destroy"]
       72 CALL                             R0 0 0
       73 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R0 -1 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 GETIMPORT                        R0 K1 [error]
        2 LOADK                            R1 K2 ["instancePickerSubmitInstance called with no instancePicker in config"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R0 K1 [error]
        2 LOADK                            R1 K2 ["requestStreamIn called with no streaming interface"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 MOVE                             R4 R3
        1 JUMPIF                           R4 ; [+2]
        2 NEWTABLE                         R4 0 0
        4 NEWTABLE                         R5 1 0
        6 GETUPVAL                         R6 0
        7 GETTABLEKS                       R6 R6 K0 ["rootId"]
        9 SETTABLE                         R0 R5 R6
       10 NEWTABLE                         R6 1 0
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K0 ["rootId"]
       15 SETTABLE                         R7 R6 R0
       16 DUPTABLE                         R7 K14 [{"root", "hostRpcInterface", "instanceIdsToInstance", "instancesToInstanceId", "getInstanceId", "expandedInstances", "watchingInstanceConnections", "instancesInView", "trackingFields", "streamingInterface", "analytics", "isServiceVisible", "recordChanges"}]
       17 SETTABLEKS                       R0 R7 K1 ["root"]
       19 SETTABLEKS                       R1 R7 K2 ["hostRpcInterface"]
       21 SETTABLEKS                       R5 R7 K3 ["instanceIdsToInstance"]
       23 SETTABLEKS                       R6 R7 K4 ["instancesToInstanceId"]
       25 GETUPVAL                         R8 1
       26 GETTABLEKS                       R9 R4 K5 ["getInstanceId"]
       28 JUMPIF                           R9 ; [+2]
       29 GETUPVAL                         R9 2
       30 CALL                             R9 0 1
       31 MOVE                             R10 R5
       32 MOVE                             R11 R6
       33 CALL                             R8 3 1
       34 SETTABLEKS                       R8 R7 K5 ["getInstanceId"]
       36 NEWTABLE                         R8 0 0
       38 SETTABLEKS                       R8 R7 K6 ["expandedInstances"]
       40 NEWTABLE                         R8 0 0
       42 SETTABLEKS                       R8 R7 K7 ["watchingInstanceConnections"]
       44 NEWTABLE                         R8 0 0
       46 SETTABLEKS                       R8 R7 K8 ["instancesInView"]
       48 NEWTABLE                         R8 0 0
       50 SETTABLEKS                       R8 R7 K9 ["trackingFields"]
       52 GETTABLEKS                       R8 R4 K10 ["streamingInterface"]
       54 SETTABLEKS                       R8 R7 K10 ["streamingInterface"]
       56 GETTABLEKS                       R8 R4 K11 ["analytics"]
       58 JUMPIF                           R8 ; [+3]
       59 GETUPVAL                         R8 3
       60 GETTABLEKS                       R8 R8 K15 ["TelemetryServiceInterface"]
       62 SETTABLEKS                       R8 R7 K11 ["analytics"]
       64 GETTABLEKS                       R8 R4 K12 ["isServiceVisible"]
       66 SETTABLEKS                       R8 R7 K12 ["isServiceVisible"]
       68 GETTABLEKS                       R8 R4 K13 ["recordChanges"]
       70 JUMPIF                           R8 ; [+1]
       71 GETUPVAL                         R8 4
       72 SETTABLEKS                       R8 R7 K13 ["recordChanges"]
       74 DUPTABLE                         R8 K20 [{"insertObjectButton", "DEPRECATED_scriptOpening", "respondsToScriptClicks", "openableClassNames"}]
       75 GETTABLEKS                       R10 R4 K21 ["openInsertObjectMenuAsync"]
       77 JUMPIFNOTEQKNIL                  R10 ; [+2]
       79 LOADB                            R9 0 +1
       80 LOADB                            R9 1
       81 SETTABLEKS                       R9 R8 K16 ["insertObjectButton"]
       83 GETTABLEKS                       R10 R4 K22 ["DEPRECATED_openScript"]
       85 JUMPIFNOTEQKNIL                  R10 ; [+2]
       87 LOADB                            R9 0 +1
       88 LOADB                            R9 1
       89 SETTABLEKS                       R9 R8 K17 ["DEPRECATED_scriptOpening"]
       91 GETTABLEKS                       R10 R4 K23 ["clickScript"]
       93 JUMPIFNOTEQKNIL                  R10 ; [+2]
       95 LOADB                            R9 0 +1
       96 LOADB                            R9 1
       97 SETTABLEKS                       R9 R8 K18 ["respondsToScriptClicks"]
       99 GETTABLEKS                       R10 R4 K24 ["instanceOpener"]
      101 JUMPIFNOT                        R10 ; [+5]
      102 GETTABLEKS                       R9 R4 K24 ["instanceOpener"]
      104 GETTABLEKS                       R9 R9 K25 ["classNames"]
      106 JUMP                             ; [+2]
      107 NEWTABLE                         R9 0 0
      109 SETTABLEKS                       R9 R8 K19 ["openableClassNames"]
      111 GETUPVAL                         R9 5
      112 MOVE                             R10 R7
      113 MOVE                             R11 R2
      114 CALL                             R9 2 1
      115 GETTABLEKS                       R11 R4 K12 ["isServiceVisible"]
      117 JUMPIFNOT                        R11 ; [+8]
      118 GETUPVAL                         R10 6
      119 MOVE                             R11 R7
      120 GETTABLEKS                       R12 R4 K12 ["isServiceVisible"]
      122 GETTABLEKS                       R13 R4 K26 ["listenForVisibilityChanges"]
      124 CALL                             R10 3 1
      125 JUMP                             ; [+1]
      126 LOADNIL                          R10
      127 GETUPVAL                         R11 7
      128 MOVE                             R12 R7
      129 GETTABLEKS                       R13 R4 K27 ["fieldsConfig"]
      131 CALL                             R11 2 1
      132 GETUPVAL                         R12 8
      133 MOVE                             R13 R7
      134 CALL                             R12 1 1
      135 JUMPIFNOT                        R4 ; [+9]
      136 GETTABLEKS                       R14 R4 K28 ["instancePicker"]
      138 JUMPIFNOT                        R14 ; [+6]
      139 GETUPVAL                         R13 9
      140 MOVE                             R14 R7
      141 GETTABLEKS                       R15 R4 K28 ["instancePicker"]
      143 CALL                             R13 2 1
      144 JUMP                             ; [+1]
      145 LOADNIL                          R13
      146 GETUPVAL                         R14 10
      147 MOVE                             R15 R7
      148 GETTABLEKS                       R16 R4 K21 ["openInsertObjectMenuAsync"]
      150 CALL                             R14 2 1
      151 GETUPVAL                         R15 11
      152 MOVE                             R16 R7
      153 MOVE                             R17 R4
      154 JUMPIFNOT                        R17 ; [+2]
      155 GETTABLEKS                       R17 R4 K22 ["DEPRECATED_openScript"]
      157 MOVE                             R18 R4
      158 JUMPIFNOT                        R18 ; [+2]
      159 GETTABLEKS                       R18 R4 K23 ["clickScript"]
      161 CALL                             R15 3 1
      162 NEWCLOSURE                       R16 P0
      163 CAPTURE                          VAL R4
      164 CAPTURE                          UPVAL U12
      165 CAPTURE                          VAL R7
      166 NEWCLOSURE                       R17 P1
      167 CAPTURE                          UPVAL U13
      168 CAPTURE                          VAL R7
      169 CAPTURE                          VAL R4
      170 GETUPVAL                         R18 14
      171 MOVE                             R19 R7
      172 MOVE                             R20 R4
      173 JUMPIFNOT                        R20 ; [+2]
      174 GETTABLEKS                       R20 R4 K29 ["flushSelectionChangedThisFrameSignal"]
      176 MOVE                             R21 R17
      177 MOVE                             R22 R4
      178 JUMPIFNOT                        R22 ; [+2]
      179 GETTABLEKS                       R22 R4 K30 ["DEBUG_dataModelType"]
      181 MOVE                             R23 R4
      182 JUMPIFNOT                        R23 ; [+2]
      183 GETTABLEKS                       R23 R4 K31 ["DEBUG_startTime"]
      185 CALL                             R18 5 1
      186 GETUPVAL                         R19 15
      187 MOVE                             R20 R7
      188 MOVE                             R21 R4
      189 JUMPIFNOT                        R21 ; [+2]
      190 GETTABLEKS                       R21 R4 K32 ["createSearchThrottler"]
      192 CALL                             R19 2 1
      193 GETTABLEKS                       R21 R4 K10 ["streamingInterface"]
      195 JUMPIFNOT                        R21 ; [+6]
      196 GETUPVAL                         R20 16
      197 MOVE                             R21 R7
      198 GETTABLEKS                       R22 R4 K10 ["streamingInterface"]
      200 CALL                             R20 2 1
      201 JUMP                             ; [+1]
      202 LOADNIL                          R20
      203 NEWCLOSURE                       R21 P2
      204 CAPTURE                          VAL R7
      205 CAPTURE                          VAL R9
      206 CAPTURE                          VAL R11
      207 CAPTURE                          VAL R12
      208 CAPTURE                          VAL R13
      209 CAPTURE                          VAL R18
      210 CAPTURE                          VAL R19
      211 CAPTURE                          VAL R10
      212 CAPTURE                          VAL R20
      213 DUPTABLE                         R22 K56 [{"getCapabilitiesAsync", "expandAsync", "stopListening", "setSelection", "requestCurrentSelection", "renameInstance", "hostHovered", "openContextMenuAsync", "performContextMenuAction", "createFieldAsync", "deleteField", "viewInstancesAsync", "stopViewingInstances", "performFieldAction", "dropSelectionOntoAsync", "startSearchAsync", "continueSearchAsync", "stopSearching", "openInsertObjectMenuAsync", "DEPRECATED_openScript", "clickScript", "openInstance", "instancePickerSubmitInstance", "requestStreamIn", "getPlaceIdAsync", "getClockAsync"}]
      214 NEWCLOSURE                       R23 P3
      215 CAPTURE                          VAL R8
      216 SETTABLEKS                       R23 R22 K33 ["getCapabilitiesAsync"]
      218 SETTABLEKS                       R17 R22 K34 ["expandAsync"]
      220 NEWCLOSURE                       R23 P4
      221 CAPTURE                          UPVAL U17
      222 CAPTURE                          VAL R7
      223 SETTABLEKS                       R23 R22 K35 ["stopListening"]
      225 GETTABLEKS                       R23 R18 K36 ["setSelection"]
      227 SETTABLEKS                       R23 R22 K36 ["setSelection"]
      229 GETTABLEKS                       R23 R18 K57 ["sendCurrentSelection"]
      231 SETTABLEKS                       R23 R22 K37 ["requestCurrentSelection"]
      233 NEWCLOSURE                       R23 P5
      234 CAPTURE                          UPVAL U18
      235 CAPTURE                          VAL R7
      236 SETTABLEKS                       R23 R22 K38 ["renameInstance"]
      238 GETTABLEKS                       R23 R12 K39 ["hostHovered"]
      240 SETTABLEKS                       R23 R22 K39 ["hostHovered"]
      242 GETTABLEKS                       R23 R9 K40 ["openContextMenuAsync"]
      244 SETTABLEKS                       R23 R22 K40 ["openContextMenuAsync"]
      246 GETTABLEKS                       R23 R9 K41 ["performContextMenuAction"]
      248 SETTABLEKS                       R23 R22 K41 ["performContextMenuAction"]
      250 GETTABLEKS                       R23 R11 K42 ["createFieldAsync"]
      252 SETTABLEKS                       R23 R22 K42 ["createFieldAsync"]
      254 GETTABLEKS                       R23 R11 K43 ["deleteField"]
      256 SETTABLEKS                       R23 R22 K43 ["deleteField"]
      258 GETTABLEKS                       R23 R11 K44 ["viewInstancesAsync"]
      260 SETTABLEKS                       R23 R22 K44 ["viewInstancesAsync"]
      262 GETTABLEKS                       R23 R11 K45 ["stopViewingInstances"]
      264 SETTABLEKS                       R23 R22 K45 ["stopViewingInstances"]
      266 GETTABLEKS                       R23 R11 K46 ["performFieldAction"]
      268 SETTABLEKS                       R23 R22 K46 ["performFieldAction"]
      270 NEWCLOSURE                       R23 P6
      271 CAPTURE                          UPVAL U19
      272 CAPTURE                          VAL R7
      273 SETTABLEKS                       R23 R22 K47 ["dropSelectionOntoAsync"]
      275 GETTABLEKS                       R23 R19 K48 ["startSearchAsync"]
      277 SETTABLEKS                       R23 R22 K48 ["startSearchAsync"]
      279 GETTABLEKS                       R23 R19 K49 ["continueSearchAsync"]
      281 SETTABLEKS                       R23 R22 K49 ["continueSearchAsync"]
      283 GETTABLEKS                       R23 R19 K50 ["stopSearching"]
      285 SETTABLEKS                       R23 R22 K50 ["stopSearching"]
      287 SETTABLEKS                       R14 R22 K21 ["openInsertObjectMenuAsync"]
      289 GETTABLEKS                       R23 R15 K22 ["DEPRECATED_openScript"]
      291 SETTABLEKS                       R23 R22 K22 ["DEPRECATED_openScript"]
      293 GETTABLEKS                       R23 R15 K23 ["clickScript"]
      295 SETTABLEKS                       R23 R22 K23 ["clickScript"]
      297 SETTABLEKS                       R16 R22 K51 ["openInstance"]
      299 JUMPIFNOT                        R13 ; [+3]
      300 GETTABLEKS                       R23 R13 K52 ["instancePickerSubmitInstance"]
      302 JUMP                             ; [+1]
      303 DUPCLOSURE                       R23 K58 [PROTO_7]
      304 SETTABLEKS                       R23 R22 K52 ["instancePickerSubmitInstance"]
      306 GETTABLEKS                       R24 R4 K10 ["streamingInterface"]
      308 JUMPIFNOT                        R24 ; [+5]
      309 GETTABLEKS                       R23 R4 K10 ["streamingInterface"]
      311 GETTABLEKS                       R23 R23 K53 ["requestStreamIn"]
      313 JUMP                             ; [+1]
      314 DUPCLOSURE                       R23 K59 [PROTO_8]
      315 SETTABLEKS                       R23 R22 K53 ["requestStreamIn"]
      317 GETUPVAL                         R23 20
      318 SETTABLEKS                       R23 R22 K54 ["getPlaceIdAsync"]
      320 GETIMPORT                        R23 K62 [os.clock]
      322 SETTABLEKS                       R23 R22 K55 ["getClockAsync"]
      324 MOVE                             R23 R21
      325 RETURN                           R22 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Analytics"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Constants"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Fields"]
       25 GETTABLEKS                       R4 R4 K11 ["FieldTypes"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K12 ["Guest"]
       32 GETTABLEKS                       R5 R5 K13 ["InstanceGuestRPCInterface"]
       34 GETTABLEKS                       R5 R5 K14 ["InstanceGuestRPCInterfaceTypes"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K15 ["RpcTypes"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K6 ["Parent"]
       46 GETTABLEKS                       R7 R7 K16 ["Signal"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K5 [require]
       51 GETTABLEKS                       R8 R0 K12 ["Guest"]
       53 GETTABLEKS                       R8 R8 K13 ["InstanceGuestRPCInterface"]
       55 GETTABLEKS                       R8 R8 K17 ["Streaming"]
       57 GETTABLEKS                       R8 R8 K18 ["StreamingInterface"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K12 ["Guest"]
       64 GETTABLEKS                       R9 R9 K13 ["InstanceGuestRPCInterface"]
       66 GETTABLEKS                       R9 R9 K19 ["createGetInstanceId"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K12 ["Guest"]
       73 GETTABLEKS                       R10 R10 K13 ["InstanceGuestRPCInterface"]
       75 GETTABLEKS                       R10 R10 K8 ["Util"]
       77 GETTABLEKS                       R10 R10 K20 ["createGetInstanceIdDefault"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K12 ["Guest"]
       84 GETTABLEKS                       R11 R11 K13 ["InstanceGuestRPCInterface"]
       86 GETTABLEKS                       R11 R11 K21 ["createGuestContextMenu"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K12 ["Guest"]
       93 GETTABLEKS                       R12 R12 K13 ["InstanceGuestRPCInterface"]
       95 GETTABLEKS                       R12 R12 K22 ["createGuestFields"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K12 ["Guest"]
      102 GETTABLEKS                       R13 R13 K13 ["InstanceGuestRPCInterface"]
      104 GETTABLEKS                       R13 R13 K23 ["createGuestHoverTracker"]
      106 CALL                             R12 1 1
      107 GETIMPORT                        R13 K5 [require]
      109 GETTABLEKS                       R14 R0 K12 ["Guest"]
      111 GETTABLEKS                       R14 R14 K13 ["InstanceGuestRPCInterface"]
      113 GETTABLEKS                       R14 R14 K24 ["createGuestInstancePicker"]
      115 CALL                             R13 1 1
      116 GETIMPORT                        R14 K5 [require]
      118 GETTABLEKS                       R15 R0 K12 ["Guest"]
      120 GETTABLEKS                       R15 R15 K13 ["InstanceGuestRPCInterface"]
      122 GETTABLEKS                       R15 R15 K25 ["createGuestOpenInsertObjectMenu"]
      124 CALL                             R14 1 1
      125 GETIMPORT                        R15 K5 [require]
      127 GETTABLEKS                       R16 R0 K12 ["Guest"]
      129 GETTABLEKS                       R16 R16 K13 ["InstanceGuestRPCInterface"]
      131 GETTABLEKS                       R16 R16 K26 ["createGuestScriptActions"]
      133 CALL                             R15 1 1
      134 GETIMPORT                        R16 K5 [require]
      136 GETTABLEKS                       R17 R0 K12 ["Guest"]
      138 GETTABLEKS                       R17 R17 K13 ["InstanceGuestRPCInterface"]
      140 GETTABLEKS                       R17 R17 K27 ["createGuestSearching"]
      142 CALL                             R16 1 1
      143 GETIMPORT                        R17 K5 [require]
      145 GETTABLEKS                       R18 R0 K12 ["Guest"]
      147 GETTABLEKS                       R18 R18 K13 ["InstanceGuestRPCInterface"]
      149 GETTABLEKS                       R18 R18 K28 ["createGuestSelectionService"]
      151 CALL                             R17 1 1
      152 GETIMPORT                        R18 K5 [require]
      154 GETTABLEKS                       R19 R0 K12 ["Guest"]
      156 GETTABLEKS                       R19 R19 K29 ["createGuestServiceVisibility"]
      158 CALL                             R18 1 1
      159 GETIMPORT                        R19 K5 [require]
      161 GETTABLEKS                       R20 R0 K12 ["Guest"]
      163 GETTABLEKS                       R20 R20 K13 ["InstanceGuestRPCInterface"]
      165 GETTABLEKS                       R20 R20 K17 ["Streaming"]
      167 GETTABLEKS                       R20 R20 K30 ["createGuestStreaming"]
      169 CALL                             R19 1 1
      170 GETIMPORT                        R20 K5 [require]
      172 GETTABLEKS                       R21 R0 K12 ["Guest"]
      174 GETTABLEKS                       R21 R21 K13 ["InstanceGuestRPCInterface"]
      176 GETTABLEKS                       R21 R21 K31 ["Methods"]
      178 GETTABLEKS                       R21 R21 K32 ["dropSelectionOntoAsync"]
      180 CALL                             R20 1 1
      181 GETIMPORT                        R21 K5 [require]
      183 GETTABLEKS                       R22 R0 K12 ["Guest"]
      185 GETTABLEKS                       R22 R22 K13 ["InstanceGuestRPCInterface"]
      187 GETTABLEKS                       R22 R22 K31 ["Methods"]
      189 GETTABLEKS                       R22 R22 K33 ["expandAsync"]
      191 CALL                             R21 1 1
      192 GETIMPORT                        R22 K5 [require]
      194 GETTABLEKS                       R23 R0 K12 ["Guest"]
      196 GETTABLEKS                       R23 R23 K13 ["InstanceGuestRPCInterface"]
      198 GETTABLEKS                       R23 R23 K8 ["Util"]
      200 GETTABLEKS                       R23 R23 K34 ["getInstanceById"]
      202 CALL                             R22 1 1
      203 GETIMPORT                        R23 K5 [require]
      205 GETTABLEKS                       R24 R0 K12 ["Guest"]
      207 GETTABLEKS                       R24 R24 K13 ["InstanceGuestRPCInterface"]
      209 GETTABLEKS                       R24 R24 K31 ["Methods"]
      211 GETTABLEKS                       R24 R24 K35 ["getPlaceIdAsync"]
      213 CALL                             R23 1 1
      214 GETIMPORT                        R24 K5 [require]
      216 GETTABLEKS                       R25 R0 K12 ["Guest"]
      218 GETTABLEKS                       R25 R25 K13 ["InstanceGuestRPCInterface"]
      220 GETTABLEKS                       R25 R25 K8 ["Util"]
      222 GETTABLEKS                       R25 R25 K36 ["recordChangesThroughChangeHistoryService"]
      224 CALL                             R24 1 1
      225 GETIMPORT                        R25 K5 [require]
      227 GETTABLEKS                       R26 R0 K12 ["Guest"]
      229 GETTABLEKS                       R26 R26 K13 ["InstanceGuestRPCInterface"]
      231 GETTABLEKS                       R26 R26 K31 ["Methods"]
      233 GETTABLEKS                       R26 R26 K37 ["renameInstance"]
      235 CALL                             R25 1 1
      236 GETIMPORT                        R26 K5 [require]
      238 GETTABLEKS                       R27 R0 K12 ["Guest"]
      240 GETTABLEKS                       R27 R27 K13 ["InstanceGuestRPCInterface"]
      242 GETTABLEKS                       R27 R27 K31 ["Methods"]
      244 GETTABLEKS                       R27 R27 K38 ["stopListening"]
      246 CALL                             R26 1 1
      247 DUPCLOSURE                       R27 K39 [PROTO_9]
      248 CAPTURE                          VAL R2
      249 CAPTURE                          VAL R8
      250 CAPTURE                          VAL R9
      251 CAPTURE                          VAL R1
      252 CAPTURE                          VAL R24
      253 CAPTURE                          VAL R10
      254 CAPTURE                          VAL R18
      255 CAPTURE                          VAL R11
      256 CAPTURE                          VAL R12
      257 CAPTURE                          VAL R13
      258 CAPTURE                          VAL R14
      259 CAPTURE                          VAL R15
      260 CAPTURE                          VAL R22
      261 CAPTURE                          VAL R21
      262 CAPTURE                          VAL R17
      263 CAPTURE                          VAL R16
      264 CAPTURE                          VAL R19
      265 CAPTURE                          VAL R26
      266 CAPTURE                          VAL R25
      267 CAPTURE                          VAL R20
      268 CAPTURE                          VAL R23
      269 RETURN                           R27 1
