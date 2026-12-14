PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 SETTABLEKS                       R1 R0 K0 ["state"]
        4 LOADB                            R1 0
        5 SETTABLEKS                       R1 R0 K1 ["isMounted"]
        7 GETTABLEKS                       R1 R0 K2 ["props"]
        9 GETTABLEKS                       R1 R1 K3 ["Id"]
       11 JUMPIFNOTEQKN                    R1 K4 [0] ; [+5]
       13 GETIMPORT                        R2 K6 [game]
       15 GETTABLEKS                       R1 R2 K7 ["GameId"]
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["props"]
        4 GETTABLEKS                       R2 R2 K1 ["Progress"]
        6 GETTABLEKS                       R2 R2 K2 ["Place"]
        8 GETTABLEKS                       R2 R2 K3 ["name"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K0 ["props"]
       13 GETTABLEKS                       R3 R3 K1 ["Progress"]
       15 GETTABLEKS                       R3 R3 K4 ["Universe"]
       17 GETTABLEKS                       R3 R3 K3 ["name"]
       19 NAMECALL                         R0 R0 K5 ["SetUploadNames"]
       21 CALL                             R0 3 0
       22 GETUPVAL                         R0 0
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K0 ["props"]
       26 GETTABLEKS                       R2 R2 K1 ["Progress"]
       28 GETTABLEKS                       R2 R2 K4 ["Universe"]
       30 GETTABLEKS                       R2 R2 K6 ["universeId"]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K0 ["props"]
       35 GETTABLEKS                       R3 R3 K1 ["Progress"]
       37 GETTABLEKS                       R3 R3 K2 ["Place"]
       39 GETTABLEKS                       R3 R3 K7 ["placeId"]
       41 LOADN                            R4 0
       42 GETUPVAL                         R5 1
       43 GETTABLEKS                       R5 R5 K0 ["props"]
       45 GETTABLEKS                       R5 R5 K1 ["Progress"]
       47 GETTABLEKS                       R5 R5 K8 ["IsPublish"]
       49 LOADNIL                          R6
       50 GETUPVAL                         R8 2
       51 GETUPVAL                         R9 3
       52 JUMPIFLT                         R8 R9 ; [+2]
       54 LOADB                            R7 0 +1
       55 LOADB                            R7 1
       56 NAMECALL                         R0 R0 K9 ["PublishAs"]
       58 CALL                             R0 7 0
       59 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["props"]
        3 GETTABLEKS                       R4 R4 K1 ["Progress"]
        5 GETTABLEKS                       R4 R4 K2 ["FailCount"]
        7 GETIMPORT                        R5 K6 [Enum.StudioPlaceUpdateFailureReason.TeamCreateConflict]
        9 JUMPIFNOTEQ                      R3 R5 ; [+36]
       11 GETUPVAL                         R5 1
       12 GETUPVAL                         R6 2
       13 JUMPIFNOTLT                      R5 R6 ; [+32]
       15 GETUPVAL                         R6 1
       16 ADDK                             R5 R6 K7 [1]
       17 SETUPVAL                         R5 1
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K8 ["retryThread"]
       21 JUMPIFEQKNIL                     R5 ; [+11]
       23 GETIMPORT                        R5 K11 [task.cancel]
       25 GETUPVAL                         R6 0
       26 GETTABLEKS                       R6 R6 K8 ["retryThread"]
       28 CALL                             R5 1 0
       29 GETUPVAL                         R5 0
       30 LOADNIL                          R6
       31 SETTABLEKS                       R6 R5 K8 ["retryThread"]
       33 GETUPVAL                         R5 0
       34 GETIMPORT                        R6 K13 [task.delay]
       36 GETUPVAL                         R7 3
       37 NEWCLOSURE                       R8 P0
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          UPVAL U0
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          UPVAL U2
       42 CALL                             R6 2 1
       43 SETTABLEKS                       R6 R5 K8 ["retryThread"]
       45 RETURN                           R0 0
       46 GETUPVAL                         R5 0
       47 GETTABLEKS                       R5 R5 K0 ["props"]
       49 GETTABLEKS                       R5 R5 K14 ["DispatchRequestInFlight"]
       51 LOADB                            R6 0
       52 CALL                             R5 1 0
       53 JUMPIFNOT                        R0 ; [+21]
       54 GETUPVAL                         R5 0
       55 GETTABLEKS                       R5 R5 K0 ["props"]
       57 GETTABLEKS                       R5 R5 K15 ["OpenPublishSuccessfulPage"]
       59 GETUPVAL                         R6 0
       60 GETTABLEKS                       R6 R6 K0 ["props"]
       62 GETTABLEKS                       R6 R6 K1 ["Progress"]
       64 GETTABLEKS                       R6 R6 K16 ["Place"]
       66 GETUPVAL                         R7 0
       67 GETTABLEKS                       R7 R7 K0 ["props"]
       69 GETTABLEKS                       R7 R7 K1 ["Progress"]
       71 GETTABLEKS                       R7 R7 K17 ["Universe"]
       73 CALL                             R5 2 0
       74 RETURN                           R0 0
       75 GETUPVAL                         R5 0
       76 GETTABLEKS                       R5 R5 K0 ["props"]
       78 GETTABLEKS                       R5 R5 K18 ["OpenPublishFailPage"]
       80 GETUPVAL                         R6 0
       81 GETTABLEKS                       R6 R6 K0 ["props"]
       83 GETTABLEKS                       R6 R6 K1 ["Progress"]
       85 GETTABLEKS                       R6 R6 K16 ["Place"]
       87 GETUPVAL                         R7 0
       88 GETTABLEKS                       R7 R7 K0 ["props"]
       90 GETTABLEKS                       R7 R7 K1 ["Progress"]
       92 GETTABLEKS                       R7 R7 K17 ["Universe"]
       94 MOVE                             R8 R2
       95 CALL                             R5 3 0
       96 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R1 1
        1 SETTABLEKS                       R1 R0 K0 ["isMounted"]
        3 GETUPVAL                         R1 0
        4 CALL                             R1 0 1
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETTABLEKS                       R1 R0 K1 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["WaitForPublish"]
       10 JUMPIFNOT                        R1 ; [+3]
       11 LOADN                            R1 0
       12 SETUPVAL                         R1 1
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K3 ["GamePublishFinished"]
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          UPVAL U4
       22 CAPTURE                          UPVAL U2
       23 NAMECALL                         R1 R1 K4 ["connect"]
       25 CALL                             R1 2 1
       26 SETTABLEKS                       R1 R0 K5 ["finishedConnection"]
       28 LOADN                            R1 0
       29 SETUPVAL                         R1 1
       30 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["isMounted"]
        3 GETTABLEKS                       R1 R0 K1 ["retryThread"]
        5 JUMPIFEQKNIL                     R1 ; [+9]
        7 GETIMPORT                        R1 K4 [task.cancel]
        9 GETTABLEKS                       R2 R0 K1 ["retryThread"]
       11 CALL                             R1 1 0
       12 LOADNIL                          R1
       13 SETTABLEKS                       R1 R0 K1 ["retryThread"]
       15 GETTABLEKS                       R1 R0 K5 ["finishedConnection"]
       17 JUMPIFNOT                        R1 ; [+5]
       18 GETTABLEKS                       R1 R0 K5 ["finishedConnection"]
       20 NAMECALL                         R1 R1 K6 ["disconnect"]
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["Name"]
       10 GETTABLEKS                       R6 R1 K5 ["ParentGameName"]
       12 GETUPVAL                         R7 0
       13 CALL                             R7 0 1
       14 JUMPIFNOT                        R7 ; [+3]
       15 GETTABLEKS                       R7 R1 K6 ["WaitForPublish"]
       17 JUMPIF                           R7 ; [+60]
       18 GETTABLEKS                       R7 R1 K7 ["Progress"]
       20 GETTABLEKS                       R7 R7 K8 ["RequestInFlight"]
       22 JUMPIFNOTEQKB                    R7 FALSE ; [+55]
       24 GETTABLEKS                       R7 R1 K7 ["Progress"]
       26 GETTABLEKS                       R7 R7 K9 ["FailCount"]
       28 JUMPIFNOTEQKN                    R7 K10 [0] ; [+49]
       30 GETUPVAL                         R7 1
       31 GETTABLEKS                       R9 R1 K7 ["Progress"]
       33 GETTABLEKS                       R9 R9 K11 ["Place"]
       35 GETTABLEKS                       R9 R9 K12 ["name"]
       37 GETTABLEKS                       R10 R1 K7 ["Progress"]
       39 GETTABLEKS                       R10 R10 K13 ["Universe"]
       41 GETTABLEKS                       R10 R10 K12 ["name"]
       43 NAMECALL                         R7 R7 K14 ["SetUploadNames"]
       45 CALL                             R7 3 0
       46 GETUPVAL                         R7 1
       47 GETTABLEKS                       R9 R1 K7 ["Progress"]
       49 GETTABLEKS                       R9 R9 K13 ["Universe"]
       51 GETTABLEKS                       R9 R9 K15 ["universeId"]
       53 GETTABLEKS                       R10 R1 K7 ["Progress"]
       55 GETTABLEKS                       R10 R10 K11 ["Place"]
       57 GETTABLEKS                       R10 R10 K16 ["placeId"]
       59 LOADN                            R11 0
       60 GETTABLEKS                       R12 R1 K7 ["Progress"]
       62 GETTABLEKS                       R12 R12 K17 ["IsPublish"]
       64 LOADNIL                          R13
       65 GETUPVAL                         R15 2
       66 GETUPVAL                         R16 3
       67 JUMPIFLT                         R15 R16 ; [+2]
       69 LOADB                            R14 0 +1
       70 LOADB                            R14 1
       71 NAMECALL                         R7 R7 K18 ["PublishAs"]
       73 CALL                             R7 7 0
       74 GETTABLEKS                       R7 R1 K19 ["DispatchRequestInFlight"]
       76 LOADB                            R8 1
       77 CALL                             R7 1 0
       78 LOADK                            R9 K20 ["General"]
       79 LOADK                            R10 K21 ["UploadInProgressElps"]
       80 NAMECALL                         R7 R3 K22 ["getText"]
       82 CALL                             R7 3 1
       83 LOADK                            R10 K20 ["General"]
       84 LOADK                            R11 K23 ["PleaseWait"]
       85 NAMECALL                         R8 R3 K22 ["getText"]
       87 CALL                             R8 3 1
       88 GETUPVAL                         R9 2
       89 LOADN                            R10 0
       90 JUMPIFNOTLT                      R10 R9 ; [+7]
       92 LOADK                            R11 K20 ["General"]
       93 LOADK                            R12 K24 ["UploadConflictRetry"]
       94 NAMECALL                         R9 R3 K22 ["getText"]
       96 CALL                             R9 3 1
       97 MOVE                             R8 R9
       98 GETUPVAL                         R9 4
       99 GETTABLEKS                       R9 R9 K25 ["createElement"]
      101 LOADK                            R10 K26 ["Frame"]
      102 DUPTABLE                         R11 K30 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      103 GETIMPORT                        R12 K33 [UDim2.fromScale]
      105 LOADN                            R13 1
      106 LOADN                            R14 1
      107 CALL                             R12 2 1
      108 SETTABLEKS                       R12 R11 K27 ["Size"]
      110 GETTABLEKS                       R12 R2 K34 ["backgroundColor"]
      112 SETTABLEKS                       R12 R11 K28 ["BackgroundColor3"]
      114 DUPTABLE                         R12 K39 [{"Icon", "UploadInProgressLabel", "PleaseWaitLabel", "CancelButton"}]
      115 GETUPVAL                         R13 4
      116 GETTABLEKS                       R13 R13 K25 ["createElement"]
      118 GETUPVAL                         R14 5
      119 DUPTABLE                         R15 K42 [{"Position", "AnchorPoint", "Size"}]
      120 GETIMPORT                        R16 K33 [UDim2.fromScale]
      122 LOADK                            R17 K43 [0.5]
      123 LOADK                            R18 K44 [0.3]
      124 CALL                             R16 2 1
      125 SETTABLEKS                       R16 R15 K40 ["Position"]
      127 GETIMPORT                        R16 K47 [Vector2.new]
      129 LOADK                            R17 K43 [0.5]
      130 LOADK                            R18 K43 [0.5]
      131 CALL                             R16 2 1
      132 SETTABLEKS                       R16 R15 K41 ["AnchorPoint"]
      134 GETIMPORT                        R16 K49 [UDim2.fromOffset]
      136 LOADN                            R17 150
      137 LOADN                            R18 50
      138 CALL                             R16 2 1
      139 SETTABLEKS                       R16 R15 K27 ["Size"]
      141 CALL                             R13 2 1
      142 SETTABLEKS                       R13 R12 K35 ["Icon"]
      144 GETUPVAL                         R13 4
      145 GETTABLEKS                       R13 R13 K25 ["createElement"]
      147 LOADK                            R14 K50 ["TextLabel"]
      148 DUPTABLE                         R15 K59 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextColor3"], ["Font"]}]
      149 SETTABLEKS                       R7 R15 K51 ["Text"]
      151 GETIMPORT                        R16 K33 [UDim2.fromScale]
      153 LOADK                            R17 K43 [0.5]
      154 LOADK                            R18 K43 [0.5]
      155 CALL                             R16 2 1
      156 SETTABLEKS                       R16 R15 K40 ["Position"]
      158 GETIMPORT                        R16 K62 [Enum.TextXAlignment.Center]
      160 SETTABLEKS                       R16 R15 K56 ["TextXAlignment"]
      162 GETTABLEKS                       R16 R2 K63 ["successText"]
      164 GETTABLEKS                       R16 R16 K64 ["text"]
      166 SETTABLEKS                       R16 R15 K57 ["TextColor3"]
      168 GETTABLEKS                       R16 R2 K63 ["successText"]
      170 GETTABLEKS                       R16 R16 K65 ["font"]
      172 SETTABLEKS                       R16 R15 K58 ["Font"]
      174 CALL                             R13 2 1
      175 SETTABLEKS                       R13 R12 K36 ["UploadInProgressLabel"]
      177 GETUPVAL                         R13 4
      178 GETTABLEKS                       R13 R13 K25 ["createElement"]
      180 LOADK                            R14 K50 ["TextLabel"]
      181 DUPTABLE                         R15 K66 [{["Text"], ["Position"], ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextColor3"], ["TextXAlignment"], ["Font"]}]
      182 SETTABLEKS                       R8 R15 K51 ["Text"]
      184 GETIMPORT                        R16 K33 [UDim2.fromScale]
      186 LOADK                            R17 K43 [0.5]
      187 LOADK                            R18 K67 [0.6]
      188 CALL                             R16 2 1
      189 SETTABLEKS                       R16 R15 K40 ["Position"]
      191 GETTABLEKS                       R16 R2 K68 ["header"]
      193 GETTABLEKS                       R16 R16 K64 ["text"]
      195 SETTABLEKS                       R16 R15 K57 ["TextColor3"]
      197 GETIMPORT                        R16 K62 [Enum.TextXAlignment.Center]
      199 SETTABLEKS                       R16 R15 K56 ["TextXAlignment"]
      201 GETTABLEKS                       R16 R2 K68 ["header"]
      203 GETTABLEKS                       R16 R16 K65 ["font"]
      205 SETTABLEKS                       R16 R15 K58 ["Font"]
      207 CALL                             R13 2 1
      208 SETTABLEKS                       R13 R12 K37 ["PleaseWaitLabel"]
      210 GETUPVAL                         R14 0
      211 CALL                             R14 0 1
      212 JUMPIFNOT                        R14 ; [+5]
      213 GETTABLEKS                       R14 R1 K6 ["WaitForPublish"]
      215 JUMPIFNOT                        R14 ; [+2]
      216 LOADNIL                          R13
      217 JUMP                             ; [+38]
      218 GETUPVAL                         R13 4
      219 GETTABLEKS                       R13 R13 K25 ["createElement"]
      221 GETUPVAL                         R14 6
      222 DUPTABLE                         R15 K72 [{["AnchorPoint"], ["OnClick"], ["Position"], ["Size"], ["Style"] = "Round", ["Text"]}]
      223 GETIMPORT                        R16 K47 [Vector2.new]
      225 LOADK                            R17 K43 [0.5]
      226 LOADK                            R18 K43 [0.5]
      227 CALL                             R16 2 1
      228 SETTABLEKS                       R16 R15 K41 ["AnchorPoint"]
      230 GETTABLEKS                       R16 R1 K3 ["OnClose"]
      232 SETTABLEKS                       R16 R15 K69 ["OnClick"]
      234 GETIMPORT                        R16 K33 [UDim2.fromScale]
      236 LOADK                            R17 K43 [0.5]
      237 LOADK                            R18 K73 [0.9]
      238 CALL                             R16 2 1
      239 SETTABLEKS                       R16 R15 K40 ["Position"]
      241 GETIMPORT                        R16 K49 [UDim2.fromOffset]
      243 LOADN                            R17 150
      244 LOADN                            R18 30
      245 CALL                             R16 2 1
      246 SETTABLEKS                       R16 R15 K27 ["Size"]
      248 LOADK                            R18 K74 ["Button"]
      249 LOADK                            R19 K75 ["Cancel"]
      250 NAMECALL                         R16 R3 K22 ["getText"]
      252 CALL                             R16 3 1
      253 SETTABLEKS                       R16 R15 K51 ["Text"]
      255 CALL                             R13 2 1
      256 SETTABLEKS                       R13 R12 K38 ["CancelButton"]
      258 CALL                             R9 3 -1
      259 RETURN                           R9 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+4]
        3 NAMECALL                         R1 R0 K0 ["renderLegacy"]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETTABLEKS                       R1 R0 K1 ["props"]
        9 GETTABLEKS                       R2 R1 K2 ["Stylizer"]
       11 GETTABLEKS                       R3 R1 K3 ["Localization"]
       13 GETTABLEKS                       R4 R1 K4 ["OnClose"]
       15 GETUPVAL                         R5 1
       16 CALL                             R5 0 1
       17 JUMPIFNOT                        R5 ; [+3]
       18 GETTABLEKS                       R5 R1 K5 ["WaitForPublish"]
       20 JUMPIF                           R5 ; [+60]
       21 GETTABLEKS                       R5 R1 K6 ["Progress"]
       23 GETTABLEKS                       R5 R5 K7 ["RequestInFlight"]
       25 JUMPIFNOTEQKB                    R5 FALSE ; [+55]
       27 GETTABLEKS                       R5 R1 K6 ["Progress"]
       29 GETTABLEKS                       R5 R5 K8 ["FailCount"]
       31 JUMPIFNOTEQKN                    R5 K9 [0] ; [+49]
       33 GETUPVAL                         R5 2
       34 GETTABLEKS                       R7 R1 K6 ["Progress"]
       36 GETTABLEKS                       R7 R7 K10 ["Place"]
       38 GETTABLEKS                       R7 R7 K11 ["name"]
       40 GETTABLEKS                       R8 R1 K6 ["Progress"]
       42 GETTABLEKS                       R8 R8 K12 ["Universe"]
       44 GETTABLEKS                       R8 R8 K11 ["name"]
       46 NAMECALL                         R5 R5 K13 ["SetUploadNames"]
       48 CALL                             R5 3 0
       49 GETUPVAL                         R5 2
       50 GETTABLEKS                       R7 R1 K6 ["Progress"]
       52 GETTABLEKS                       R7 R7 K12 ["Universe"]
       54 GETTABLEKS                       R7 R7 K14 ["universeId"]
       56 GETTABLEKS                       R8 R1 K6 ["Progress"]
       58 GETTABLEKS                       R8 R8 K10 ["Place"]
       60 GETTABLEKS                       R8 R8 K15 ["placeId"]
       62 LOADN                            R9 0
       63 GETTABLEKS                       R10 R1 K6 ["Progress"]
       65 GETTABLEKS                       R10 R10 K16 ["IsPublish"]
       67 LOADNIL                          R11
       68 GETUPVAL                         R13 3
       69 GETUPVAL                         R14 4
       70 JUMPIFLT                         R13 R14 ; [+2]
       72 LOADB                            R12 0 +1
       73 LOADB                            R12 1
       74 NAMECALL                         R5 R5 K17 ["PublishAs"]
       76 CALL                             R5 7 0
       77 GETTABLEKS                       R5 R1 K18 ["DispatchRequestInFlight"]
       79 LOADB                            R6 1
       80 CALL                             R5 1 0
       81 LOADK                            R7 K19 ["General"]
       82 LOADK                            R8 K20 ["UploadInProgressElps"]
       83 NAMECALL                         R5 R3 K21 ["getText"]
       85 CALL                             R5 3 1
       86 LOADK                            R8 K19 ["General"]
       87 LOADK                            R9 K22 ["PleaseWait"]
       88 NAMECALL                         R6 R3 K21 ["getText"]
       90 CALL                             R6 3 1
       91 GETUPVAL                         R7 3
       92 LOADN                            R8 0
       93 JUMPIFNOTLT                      R8 R7 ; [+7]
       95 LOADK                            R9 K19 ["General"]
       96 LOADK                            R10 K23 ["UploadConflictRetry"]
       97 NAMECALL                         R7 R3 K21 ["getText"]
       99 CALL                             R7 3 1
      100 MOVE                             R6 R7
      101 GETUPVAL                         R7 5
      102 GETTABLEKS                       R7 R7 K24 ["createElement"]
      104 GETUPVAL                         R8 6
      105 DUPTABLE                         R9 K26 [{"Footer"}]
      106 GETUPVAL                         R11 1
      107 CALL                             R11 0 1
      108 JUMPIFNOT                        R11 ; [+5]
      109 GETTABLEKS                       R11 R1 K5 ["WaitForPublish"]
      111 JUMPIFNOT                        R11 ; [+2]
      112 LOADNIL                          R10
      113 JUMP                             ; [+36]
      114 GETUPVAL                         R10 5
      115 GETTABLEKS                       R10 R10 K24 ["createElement"]
      117 GETUPVAL                         R11 7
      118 DUPTABLE                         R12 K34 [{["AnchorPoint"], ["Position"], ["OnClick"], ["Size"], ["Style"] = "Round", ["Text"]}]
      119 GETIMPORT                        R13 K37 [Vector2.new]
      121 LOADK                            R14 K38 [0.5]
      122 LOADK                            R15 K38 [0.5]
      123 CALL                             R13 2 1
      124 SETTABLEKS                       R13 R12 K27 ["AnchorPoint"]
      126 GETIMPORT                        R13 K41 [UDim2.fromScale]
      128 LOADK                            R14 K38 [0.5]
      129 LOADK                            R15 K38 [0.5]
      130 CALL                             R13 2 1
      131 SETTABLEKS                       R13 R12 K28 ["Position"]
      133 SETTABLEKS                       R4 R12 K29 ["OnClick"]
      135 GETIMPORT                        R13 K43 [UDim2.fromOffset]
      137 LOADN                            R14 150
      138 LOADN                            R15 30
      139 CALL                             R13 2 1
      140 SETTABLEKS                       R13 R12 K30 ["Size"]
      142 LOADK                            R15 K44 ["Button"]
      143 LOADK                            R16 K45 ["Cancel"]
      144 NAMECALL                         R13 R3 K21 ["getText"]
      146 CALL                             R13 3 1
      147 SETTABLEKS                       R13 R12 K33 ["Text"]
      149 CALL                             R10 2 1
      150 SETTABLEKS                       R10 R9 K25 ["Footer"]
      152 DUPTABLE                         R10 K49 [{"Icon", "UploadInProgressLabel", "PleaseWaitLabel"}]
      153 GETUPVAL                         R11 5
      154 GETTABLEKS                       R11 R11 K24 ["createElement"]
      156 GETUPVAL                         R12 8
      157 DUPTABLE                         R13 K52 [{["LayoutOrder"] = 1, ["Size"]}]
      158 GETIMPORT                        R14 K43 [UDim2.fromOffset]
      160 LOADN                            R15 150
      161 LOADN                            R16 50
      162 CALL                             R14 2 1
      163 SETTABLEKS                       R14 R13 K30 ["Size"]
      165 CALL                             R11 2 1
      166 SETTABLEKS                       R11 R10 K46 ["Icon"]
      168 GETUPVAL                         R11 5
      169 GETTABLEKS                       R11 R11 K24 ["createElement"]
      171 LOADK                            R12 K53 ["TextLabel"]
      172 DUPTABLE                         R13 K63 [{["LayoutOrder"] = 2, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      173 SETTABLEKS                       R5 R13 K33 ["Text"]
      175 GETIMPORT                        R14 K41 [UDim2.fromScale]
      177 LOADN                            R15 1
      178 LOADN                            R16 0
      179 CALL                             R14 2 1
      180 SETTABLEKS                       R14 R13 K30 ["Size"]
      182 GETIMPORT                        R14 K66 [Enum.AutomaticSize.Y]
      184 SETTABLEKS                       R14 R13 K55 ["AutomaticSize"]
      186 GETTABLEKS                       R14 R2 K67 ["successText"]
      188 GETTABLEKS                       R14 R14 K68 ["text"]
      190 SETTABLEKS                       R14 R13 K61 ["TextColor3"]
      192 GETTABLEKS                       R14 R2 K67 ["successText"]
      194 GETTABLEKS                       R14 R14 K69 ["font"]
      196 SETTABLEKS                       R14 R13 K62 ["Font"]
      198 CALL                             R11 2 1
      199 SETTABLEKS                       R11 R10 K47 ["UploadInProgressLabel"]
      201 GETUPVAL                         R11 5
      202 GETTABLEKS                       R11 R11 K24 ["createElement"]
      204 LOADK                            R12 K53 ["TextLabel"]
      205 DUPTABLE                         R13 K71 [{["LayoutOrder"] = 3, ["Text"], ["Size"], ["AutomaticSize"], ["TextWrapped"] = True, ["TextSize"] = 24, ["BackgroundTransparency"] = 1, ["TextColor3"], ["Font"]}]
      206 SETTABLEKS                       R6 R13 K33 ["Text"]
      208 GETIMPORT                        R14 K41 [UDim2.fromScale]
      210 LOADN                            R15 1
      211 LOADN                            R16 0
      212 CALL                             R14 2 1
      213 SETTABLEKS                       R14 R13 K30 ["Size"]
      215 GETIMPORT                        R14 K66 [Enum.AutomaticSize.Y]
      217 SETTABLEKS                       R14 R13 K55 ["AutomaticSize"]
      219 GETTABLEKS                       R14 R2 K72 ["header"]
      221 GETTABLEKS                       R14 R14 K68 ["text"]
      223 SETTABLEKS                       R14 R13 K61 ["TextColor3"]
      225 GETTABLEKS                       R14 R2 K72 ["header"]
      227 GETTABLEKS                       R14 R14 K69 ["font"]
      229 SETTABLEKS                       R14 R13 K62 ["Font"]
      231 CALL                             R11 2 1
      232 SETTABLEKS                       R11 R10 K48 ["PleaseWaitLabel"]
      234 CALL                             R7 3 -1
      235 RETURN                           R7 -1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["PublishedPlace"]
        2 GETTABLEKS                       R2 R2 K1 ["publishInfo"]
        4 GETTABLEKS                       R3 R0 K2 ["PublishInProgress"]
        6 GETTABLEKS                       R3 R3 K3 ["publishInProgress"]
        8 DUPTABLE                         R4 K8 [{"Id", "Name", "ParentGameName", "Progress"}]
        9 GETTABLEKS                       R5 R2 K9 ["id"]
       11 SETTABLEKS                       R5 R4 K4 ["Id"]
       13 GETTABLEKS                       R5 R2 K10 ["name"]
       15 SETTABLEKS                       R5 R4 K5 ["Name"]
       17 GETTABLEKS                       R5 R2 K11 ["parentGameName"]
       19 SETTABLEKS                       R5 R4 K6 ["ParentGameName"]
       21 DUPTABLE                         R5 K17 [{"Universe", "Place", "IsPublish", "FailCount", "RequestInFlight"}]
       22 GETTABLEKS                       R6 R3 K18 ["universe"]
       24 SETTABLEKS                       R6 R5 K12 ["Universe"]
       26 GETTABLEKS                       R6 R3 K19 ["place"]
       28 SETTABLEKS                       R6 R5 K13 ["Place"]
       30 GETTABLEKS                       R6 R3 K20 ["isPublish"]
       32 SETTABLEKS                       R6 R5 K14 ["IsPublish"]
       34 GETTABLEKS                       R6 R3 K21 ["failCount"]
       36 SETTABLEKS                       R6 R5 K15 ["FailCount"]
       38 GETTABLEKS                       R6 R3 K22 ["requestInFlight"]
       40 SETTABLEKS                       R6 R5 K16 ["RequestInFlight"]
       42 SETTABLEKS                       R5 R4 K7 ["Progress"]
       44 RETURN                           R4 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K1 [{"requestInFlight"}]
        3 SETTABLEKS                       R0 R3 K0 ["requestInFlight"]
        5 CALL                             R2 1 -1
        6 CALL                             R1 -1 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K3 [{"id", "name", "parentGameName"}]
        3 GETTABLEKS                       R5 R1 K4 ["universeId"]
        5 SETTABLEKS                       R5 R4 K0 ["id"]
        7 GETTABLEKS                       R5 R0 K1 ["name"]
        9 SETTABLEKS                       R5 R4 K1 ["name"]
       11 GETTABLEKS                       R5 R1 K1 ["name"]
       13 SETTABLEKS                       R5 R4 K2 ["parentGameName"]
       15 CALL                             R3 1 -1
       16 CALL                             R2 -1 0
       17 GETUPVAL                         R2 0
       18 GETUPVAL                         R3 2
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K5 ["SCREENS"]
       22 GETTABLEKS                       R4 R4 K6 ["PUBLISH_SUCCESSFUL"]
       24 CALL                             R3 1 -1
       25 CALL                             R2 -1 0
       26 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K7 [{[1], ["name"], ["parentGameName"], ["parentGameId"], ["failed"] = True, ["message"]}]
        3 GETTABLEKS                       R6 R0 K8 ["placeId"]
        5 SETTABLEKS                       R6 R5 K0 ["id"]
        7 GETTABLEKS                       R6 R0 K1 ["name"]
        9 SETTABLEKS                       R6 R5 K1 ["name"]
       11 GETTABLEKS                       R6 R1 K1 ["name"]
       13 SETTABLEKS                       R6 R5 K2 ["parentGameName"]
       15 GETTABLEKS                       R6 R1 K9 ["universeId"]
       17 SETTABLEKS                       R6 R5 K3 ["parentGameId"]
       19 SETTABLEKS                       R2 R5 K6 ["message"]
       21 CALL                             R4 1 -1
       22 CALL                             R3 -1 0
       23 GETUPVAL                         R3 0
       24 GETUPVAL                         R4 2
       25 GETUPVAL                         R5 3
       26 GETTABLEKS                       R5 R5 K10 ["SCREENS"]
       28 GETTABLEKS                       R5 R5 K11 ["PUBLISH_FAIL"]
       30 CALL                             R4 1 -1
       31 CALL                             R3 -1 0
       32 RETURN                           R0 0

PROTO_11:
        0 DUPTABLE                         R1 K3 [{"DispatchRequestInFlight", "OpenPublishSuccessfulPage", "OpenPublishFailPage"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["DispatchRequestInFlight"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 SETTABLEKS                       R2 R1 K1 ["OpenPublishSuccessfulPage"]
       13 NEWCLOSURE                       R2 P2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          UPVAL U3
       18 SETTABLEKS                       R2 R1 K2 ["OpenPublishFailPage"]
       20 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["StudioPublishService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K4 [game]
       17 LOADK                            R4 K7 ["StudioService"]
       18 NAMECALL                         R2 R2 K6 ["GetService"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Packages"]
       32 GETTABLEKS                       R5 R5 K12 ["Roact"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R0 K10 ["Packages"]
       39 GETTABLEKS                       R6 R6 K13 ["RoactRodux"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K9 [require]
       44 GETTABLEKS                       R7 R0 K14 ["Src"]
       46 GETTABLEKS                       R7 R7 K15 ["Flags"]
       48 GETTABLEKS                       R7 R7 K16 ["getEngineFeatureStudioUnifiedPublishAction"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K9 [require]
       53 GETTABLEKS                       R8 R0 K14 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Flags"]
       57 GETTABLEKS                       R8 R8 K17 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R3 K18 ["ContextServices"]
       62 GETTABLEKS                       R9 R8 K19 ["withContext"]
       64 GETTABLEKS                       R10 R3 K20 ["UI"]
       66 GETTABLEKS                       R11 R10 K21 ["Button"]
       68 GETTABLEKS                       R12 R10 K22 ["LoadingIndicator"]
       70 GETIMPORT                        R13 K4 [game]
       72 LOADK                            R15 K23 ["ContentProvider"]
       73 NAMECALL                         R13 R13 K6 ["GetService"]
       75 CALL                             R13 2 1
       76 GETIMPORT                        R14 K9 [require]
       78 GETTABLEKS                       R15 R0 K14 ["Src"]
       80 GETTABLEKS                       R15 R15 K24 ["Resources"]
       82 GETTABLEKS                       R15 R15 K25 ["Constants"]
       84 CALL                             R14 1 1
       85 GETIMPORT                        R15 K9 [require]
       87 GETTABLEKS                       R16 R0 K14 ["Src"]
       89 GETTABLEKS                       R16 R16 K26 ["Components"]
       91 GETTABLEKS                       R16 R16 K27 ["StatusScreen"]
       93 CALL                             R15 1 1
       94 GETIMPORT                        R16 K9 [require]
       96 GETTABLEKS                       R17 R0 K14 ["Src"]
       98 GETTABLEKS                       R17 R17 K28 ["Actions"]
      100 GETTABLEKS                       R17 R17 K29 ["SetPublishInfo"]
      102 CALL                             R16 1 1
      103 GETIMPORT                        R17 K9 [require]
      105 GETTABLEKS                       R18 R0 K14 ["Src"]
      107 GETTABLEKS                       R18 R18 K28 ["Actions"]
      109 GETTABLEKS                       R18 R18 K30 ["SetPublishInProgress"]
      111 CALL                             R17 1 1
      112 GETIMPORT                        R18 K9 [require]
      114 GETTABLEKS                       R19 R0 K14 ["Src"]
      116 GETTABLEKS                       R19 R19 K28 ["Actions"]
      118 GETTABLEKS                       R19 R19 K31 ["SetScreen"]
      120 CALL                             R18 1 1
      121 GETTABLEKS                       R19 R4 K32 ["PureComponent"]
      123 LOADK                            R21 K33 ["ScreenPublishInProgress"]
      124 NAMECALL                         R19 R19 K34 ["extend"]
      126 CALL                             R19 2 1
      127 GETIMPORT                        R20 K4 [game]
      129 LOADK                            R22 K35 ["StudioTeamCreateConflictRetryCount"]
      130 NAMECALL                         R20 R20 K36 ["GetFastInt"]
      132 CALL                             R20 2 1
      133 GETIMPORT                        R21 K4 [game]
      135 LOADK                            R23 K37 ["StudioTeamCreateConflictDelaySec"]
      136 NAMECALL                         R21 R21 K36 ["GetFastInt"]
      138 CALL                             R21 2 1
      139 LOADN                            R22 0
      140 DUPCLOSURE                       R23 K38 [PROTO_0]
      141 SETTABLEKS                       R23 R19 K39 ["init"]
      143 NEWCLOSURE                       R23 P1
      144 CAPTURE                          VAL R6
      145 CAPTURE                          REF R22
      146 CAPTURE                          VAL R1
      147 CAPTURE                          VAL R20
      148 CAPTURE                          VAL R21
      149 SETTABLEKS                       R23 R19 K40 ["didMount"]
      151 DUPCLOSURE                       R23 K41 [PROTO_4]
      152 SETTABLEKS                       R23 R19 K42 ["willUnmount"]
      154 NEWCLOSURE                       R23 P3
      155 CAPTURE                          VAL R6
      156 CAPTURE                          VAL R1
      157 CAPTURE                          REF R22
      158 CAPTURE                          VAL R20
      159 CAPTURE                          VAL R4
      160 CAPTURE                          VAL R12
      161 CAPTURE                          VAL R11
      162 SETTABLEKS                       R23 R19 K43 ["renderLegacy"]
      164 NEWCLOSURE                       R23 P4
      165 CAPTURE                          VAL R7
      166 CAPTURE                          VAL R6
      167 CAPTURE                          VAL R1
      168 CAPTURE                          REF R22
      169 CAPTURE                          VAL R20
      170 CAPTURE                          VAL R4
      171 CAPTURE                          VAL R15
      172 CAPTURE                          VAL R11
      173 CAPTURE                          VAL R12
      174 SETTABLEKS                       R23 R19 K44 ["render"]
      176 MOVE                             R23 R9
      177 DUPTABLE                         R24 K47 [{"Stylizer", "Localization"}]
      178 GETTABLEKS                       R25 R8 K45 ["Stylizer"]
      180 SETTABLEKS                       R25 R24 K45 ["Stylizer"]
      182 GETTABLEKS                       R25 R8 K46 ["Localization"]
      184 SETTABLEKS                       R25 R24 K46 ["Localization"]
      186 CALL                             R23 1 1
      187 MOVE                             R24 R19
      188 CALL                             R23 1 1
      189 MOVE                             R19 R23
      190 DUPCLOSURE                       R23 K48 [PROTO_7]
      191 DUPCLOSURE                       R24 K49 [PROTO_11]
      192 CAPTURE                          VAL R17
      193 CAPTURE                          VAL R16
      194 CAPTURE                          VAL R18
      195 CAPTURE                          VAL R14
      196 GETTABLEKS                       R25 R5 K50 ["connect"]
      198 MOVE                             R26 R23
      199 MOVE                             R27 R24
      200 CALL                             R25 2 1
      201 MOVE                             R26 R19
      202 CALL                             R25 1 -1
      203 CLOSEUPVALS                      R22
      204 RETURN                           R25 -1
