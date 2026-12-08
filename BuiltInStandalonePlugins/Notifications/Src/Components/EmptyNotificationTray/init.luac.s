PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnRetry"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Loading"]
        3 JUMPIFNOT                        R0 ; [+24]
        4 DUPTABLE                         R0 K2 [{"LoadingContent"}]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K3 ["createElement"]
        8 GETUPVAL                         R2 2
        9 DUPTABLE                         R3 K6 [{"Position", "AnchorPoint"}]
       10 GETIMPORT                        R4 K9 [UDim2.fromScale]
       12 LOADK                            R5 K10 [0.5]
       13 LOADK                            R6 K10 [0.5]
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K4 ["Position"]
       17 GETIMPORT                        R4 K13 [Vector2.new]
       19 LOADK                            R5 K10 [0.5]
       20 LOADK                            R6 K10 [0.5]
       21 CALL                             R4 2 1
       22 SETTABLEKS                       R4 R3 K5 ["AnchorPoint"]
       24 CALL                             R1 2 1
       25 SETTABLEKS                       R1 R0 K1 ["LoadingContent"]
       27 RETURN                           R0 1
       28 GETUPVAL                         R0 0
       29 GETTABLEKS                       R0 R0 K14 ["OnLoadError"]
       31 JUMPIFNOT                        R0 ; [+137]
       32 DUPTABLE                         R0 K16 [{"ErrorState"}]
       33 GETUPVAL                         R1 1
       34 GETTABLEKS                       R1 R1 K3 ["createElement"]
       36 LOADK                            R2 K17 ["Frame"]
       37 NEWTABLE                         R3 1 0
       39 GETUPVAL                         R4 1
       40 GETTABLEKS                       R4 R4 K18 ["Tag"]
       42 LOADK                            R5 K19 ["Component-EmptyNotificationTray-Centering Component-EmptyNotificationTray-ErrorLayout"]
       43 SETTABLE                         R5 R3 R4
       44 DUPTABLE                         R4 K23 [{"ErrorImage", "TextContent", "RefreshButton"}]
       45 GETUPVAL                         R5 1
       46 GETTABLEKS                       R5 R5 K3 ["createElement"]
       48 LOADK                            R6 K24 ["ImageLabel"]
       49 DUPTABLE                         R7 K27 [{["LayoutOrder"] = 1}]
       50 CALL                             R5 2 1
       51 SETTABLEKS                       R5 R4 K20 ["ErrorImage"]
       53 GETUPVAL                         R5 1
       54 GETTABLEKS                       R5 R5 K3 ["createElement"]
       56 LOADK                            R6 K17 ["Frame"]
       57 NEWTABLE                         R7 8 0
       59 LOADN                            R8 2
       60 SETTABLEKS                       R8 R7 K25 ["LayoutOrder"]
       62 GETIMPORT                        R8 K9 [UDim2.fromScale]
       64 LOADN                            R9 1
       65 LOADN                            R10 0
       66 CALL                             R8 2 1
       67 SETTABLEKS                       R8 R7 K28 ["Size"]
       69 GETIMPORT                        R8 K32 [Enum.AutomaticSize.Y]
       71 SETTABLEKS                       R8 R7 K30 ["AutomaticSize"]
       73 LOADN                            R8 1
       74 SETTABLEKS                       R8 R7 K33 ["BackgroundTransparency"]
       76 LOADN                            R8 0
       77 SETTABLEKS                       R8 R7 K34 ["BorderSizePixel"]
       79 GETUPVAL                         R8 1
       80 GETTABLEKS                       R8 R8 K18 ["Tag"]
       82 LOADK                            R9 K35 ["X-Column"]
       83 SETTABLE                         R9 R7 R8
       84 DUPTABLE                         R8 K38 [{"Mainline", "Subline"}]
       85 GETUPVAL                         R9 1
       86 GETTABLEKS                       R9 R9 K3 ["createElement"]
       88 LOADK                            R10 K39 ["TextLabel"]
       89 NEWTABLE                         R11 4 0
       91 LOADN                            R12 1
       92 SETTABLEKS                       R12 R11 K25 ["LayoutOrder"]
       94 GETUPVAL                         R12 3
       95 LOADK                            R14 K40 ["EmptyNotificationTray"]
       96 LOADK                            R15 K41 ["LoadErrorMain"]
       97 NAMECALL                         R12 R12 K42 ["getText"]
       99 CALL                             R12 3 1
      100 SETTABLEKS                       R12 R11 K43 ["Text"]
      102 GETUPVAL                         R12 1
      103 GETTABLEKS                       R12 R12 K18 ["Tag"]
      105 LOADK                            R13 K44 ["Component-EmptyNotificationTray-MainText"]
      106 SETTABLE                         R13 R11 R12
      107 CALL                             R9 2 1
      108 SETTABLEKS                       R9 R8 K36 ["Mainline"]
      110 GETUPVAL                         R9 1
      111 GETTABLEKS                       R9 R9 K3 ["createElement"]
      113 LOADK                            R10 K39 ["TextLabel"]
      114 NEWTABLE                         R11 4 0
      116 LOADN                            R12 2
      117 SETTABLEKS                       R12 R11 K25 ["LayoutOrder"]
      119 GETUPVAL                         R12 3
      120 LOADK                            R14 K40 ["EmptyNotificationTray"]
      121 LOADK                            R15 K45 ["LoadErrorSub"]
      122 NAMECALL                         R12 R12 K42 ["getText"]
      124 CALL                             R12 3 1
      125 SETTABLEKS                       R12 R11 K43 ["Text"]
      127 GETUPVAL                         R12 1
      128 GETTABLEKS                       R12 R12 K18 ["Tag"]
      130 LOADK                            R13 K46 ["Component-EmptyNotificationTray-SubText"]
      131 SETTABLE                         R13 R11 R12
      132 CALL                             R9 2 1
      133 SETTABLEKS                       R9 R8 K37 ["Subline"]
      135 CALL                             R5 3 1
      136 SETTABLEKS                       R5 R4 K21 ["TextContent"]
      138 GETUPVAL                         R5 1
      139 GETTABLEKS                       R5 R5 K3 ["createElement"]
      141 LOADK                            R6 K47 ["TextButton"]
      142 NEWTABLE                         R7 4 0
      144 LOADN                            R8 3
      145 SETTABLEKS                       R8 R7 K25 ["LayoutOrder"]
      147 GETUPVAL                         R8 3
      148 LOADK                            R10 K40 ["EmptyNotificationTray"]
      149 LOADK                            R11 K48 ["RefreshAction"]
      150 NAMECALL                         R8 R8 K42 ["getText"]
      152 CALL                             R8 3 1
      153 SETTABLEKS                       R8 R7 K43 ["Text"]
      155 GETUPVAL                         R8 1
      156 GETTABLEKS                       R8 R8 K49 ["Event"]
      158 GETTABLEKS                       R8 R8 K50 ["MouseButton1Click"]
      160 GETUPVAL                         R9 4
      161 SETTABLE                         R9 R7 R8
      162 CALL                             R5 2 1
      163 SETTABLEKS                       R5 R4 K22 ["RefreshButton"]
      165 CALL                             R1 3 1
      166 SETTABLEKS                       R1 R0 K15 ["ErrorState"]
      168 RETURN                           R0 1
      169 DUPTABLE                         R0 K52 [{"EmptyState"}]
      170 GETUPVAL                         R1 1
      171 GETTABLEKS                       R1 R1 K3 ["createElement"]
      173 LOADK                            R2 K17 ["Frame"]
      174 NEWTABLE                         R3 1 0
      176 GETUPVAL                         R4 1
      177 GETTABLEKS                       R4 R4 K18 ["Tag"]
      179 LOADK                            R5 K53 ["Component-EmptyNotificationTray-Centering"]
      180 SETTABLE                         R5 R3 R4
      181 DUPTABLE                         R4 K55 [{"EmptyImage", "TextLabel"}]
      182 GETUPVAL                         R5 1
      183 GETTABLEKS                       R5 R5 K3 ["createElement"]
      185 LOADK                            R6 K24 ["ImageLabel"]
      186 DUPTABLE                         R7 K27 [{["LayoutOrder"] = 1}]
      187 CALL                             R5 2 1
      188 SETTABLEKS                       R5 R4 K54 ["EmptyImage"]
      190 GETUPVAL                         R5 1
      191 GETTABLEKS                       R5 R5 K3 ["createElement"]
      193 LOADK                            R6 K39 ["TextLabel"]
      194 NEWTABLE                         R7 4 0
      196 LOADN                            R8 2
      197 SETTABLEKS                       R8 R7 K25 ["LayoutOrder"]
      199 GETUPVAL                         R8 3
      200 LOADK                            R10 K40 ["EmptyNotificationTray"]
      201 LOADK                            R11 K56 ["NoNewNotifications"]
      202 NAMECALL                         R8 R8 K42 ["getText"]
      204 CALL                             R8 3 1
      205 SETTABLEKS                       R8 R7 K43 ["Text"]
      207 GETUPVAL                         R8 1
      208 GETTABLEKS                       R8 R8 K18 ["Tag"]
      210 LOADK                            R9 K46 ["Component-EmptyNotificationTray-SubText"]
      211 SETTABLE                         R9 R7 R8
      212 CALL                             R5 2 1
      213 SETTABLEKS                       R5 R4 K39 ["TextLabel"]
      215 CALL                             R1 3 1
      216 SETTABLEKS                       R1 R0 K51 ["EmptyState"]
      218 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useCallback"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 NEWTABLE                         R4 0 1
       11 GETTABLEKS                       R5 R0 K2 ["OnRetry"]
       13 SETLIST                          R4 R5 1 [1]
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K3 ["useMemo"]
       19 NEWCLOSURE                       R4 P1
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 NEWTABLE                         R5 0 2
       27 GETTABLEKS                       R6 R0 K4 ["Loading"]
       29 GETTABLEKS                       R7 R0 K5 ["OnLoadError"]
       31 SETLIST                          R5 R6 2 [1]
       33 CALL                             R3 2 1
       34 GETUPVAL                         R4 1
       35 GETTABLEKS                       R4 R4 K6 ["createElement"]
       37 LOADK                            R5 K7 ["Frame"]
       38 NEWTABLE                         R6 2 0
       40 GETTABLEKS                       R7 R0 K8 ["LayoutOrder"]
       42 SETTABLEKS                       R7 R6 K8 ["LayoutOrder"]
       44 GETUPVAL                         R7 1
       45 GETTABLEKS                       R7 R7 K9 ["Tag"]
       47 LOADK                            R8 K10 ["Component-EmptyNotificationTray"]
       48 SETTABLE                         R8 R6 R7
       49 MOVE                             R7 R3
       50 CALL                             R4 3 -1
       51 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["React"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R3 R3 K9 ["Localization"]
       27 GETTABLEKS                       R4 R2 K10 ["UI"]
       29 GETTABLEKS                       R5 R4 K11 ["LoadingIndicator"]
       31 DUPCLOSURE                       R6 K12 [PROTO_2]
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R5
       35 RETURN                           R6 1
