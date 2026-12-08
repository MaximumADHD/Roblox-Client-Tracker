PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["document"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R4 K4 [{"alerts", "sections", "footer"}]
        5 JUMPIFEQKNIL                     R1 ; [+12]
        7 GETUPVAL                         R5 2
        8 GETTABLEKS                       R5 R5 K5 ["use"]
       10 MOVE                             R6 R0
       11 MOVE                             R7 R1
       12 LOADK                            R8 K1 ["alerts"]
       13 CALL                             R5 3 1
       14 JUMPIF                           R5 ; [+14]
       15 NEWTABLE                         R5 0 0
       17 JUMP                             ; [+11]
       18 GETUPVAL                         R5 2
       19 GETTABLEKS                       R5 R5 K5 ["use"]
       21 MOVE                             R6 R0
       22 GETUPVAL                         R7 0
       23 GETTABLEKS                       R7 R7 K1 ["alerts"]
       25 CALL                             R5 2 1
       26 JUMPIF                           R5 ; [+2]
       27 NEWTABLE                         R5 0 0
       29 SETTABLEKS                       R5 R4 K1 ["alerts"]
       31 JUMPIFEQKNIL                     R1 ; [+12]
       33 GETUPVAL                         R5 2
       34 GETTABLEKS                       R5 R5 K5 ["use"]
       36 MOVE                             R6 R0
       37 MOVE                             R7 R1
       38 LOADK                            R8 K2 ["sections"]
       39 CALL                             R5 3 1
       40 JUMPIF                           R5 ; [+14]
       41 NEWTABLE                         R5 0 0
       43 JUMP                             ; [+11]
       44 GETUPVAL                         R5 2
       45 GETTABLEKS                       R5 R5 K5 ["use"]
       47 MOVE                             R6 R0
       48 GETUPVAL                         R7 0
       49 GETTABLEKS                       R7 R7 K2 ["sections"]
       51 CALL                             R5 2 1
       52 JUMPIF                           R5 ; [+2]
       53 NEWTABLE                         R5 0 0
       55 SETTABLEKS                       R5 R4 K2 ["sections"]
       57 JUMPIFEQKNIL                     R1 ; [+12]
       59 GETUPVAL                         R5 2
       60 GETTABLEKS                       R5 R5 K5 ["use"]
       62 MOVE                             R6 R0
       63 MOVE                             R7 R1
       64 LOADK                            R8 K3 ["footer"]
       65 CALL                             R5 3 1
       66 JUMPIF                           R5 ; [+5]
       67 NEWTABLE                         R5 0 0
       69 JUMP                             ; [+2]
       70 NEWTABLE                         R5 0 0
       72 SETTABLEKS                       R5 R4 K3 ["footer"]
       74 NAMECALL                         R2 R2 K6 ["set"]
       76 CALL                             R2 2 0
       77 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["set"]
        3 JUMPIFEQKNIL                     R2 ; [+7]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["set"]
        8 MOVE                             R3 R0
        9 MOVE                             R4 R1
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["invoke"]
        3 JUMPIFEQKNIL                     R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["invoke"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["saveDraft"]
        3 JUMPIFEQKNIL                     R2 ; [+7]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["saveDraft"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 RETURN                           R1 1
       11 LOADB                            R1 0
       12 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["openLink"]
        3 JUMPIFEQKNIL                     R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["openLink"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{"items", "messages"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["items"]
        6 GETUPVAL                         R3 3
        7 GETTABLEKS                       R3 R3 K1 ["messages"]
        9 SETTABLEKS                       R3 R2 K1 ["messages"]
       11 CALL                             R1 1 -1
       12 CALL                             R0 -1 -1
       13 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 1
        4 LOADK                            R4 K0 ["Form"]
        5 SETTABLEKS                       R4 R2 K1 ["Name"]
        7 LOADK                            R4 K2 ["grow size-full-0"]
        8 SETTABLEKS                       R4 R2 K3 ["tag"]
       10 DUPTABLE                         R4 K5 [{"FillDirection"}]
       11 GETIMPORT                        R5 K8 [Enum.FillDirection.Vertical]
       13 SETTABLEKS                       R5 R4 K4 ["FillDirection"]
       15 SETTABLEKS                       R4 R2 K9 ["layout"]
       17 DUPTABLE                         R4 K14 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection", "VerticalScrollBarInset"}]
       18 GETIMPORT                        R5 K17 [Enum.AutomaticSize.Y]
       20 SETTABLEKS                       R5 R4 K10 ["AutomaticCanvasSize"]
       22 GETIMPORT                        R5 K20 [UDim2.fromOffset]
       24 LOADN                            R6 0
       25 LOADN                            R7 0
       26 CALL                             R5 2 1
       27 SETTABLEKS                       R5 R4 K11 ["CanvasSize"]
       29 GETIMPORT                        R5 K21 [Enum.ScrollingDirection.Y]
       31 SETTABLEKS                       R5 R4 K12 ["ScrollingDirection"]
       33 GETIMPORT                        R5 K24 [Enum.ScrollBarInset.ScrollBar]
       35 SETTABLEKS                       R5 R4 K13 ["VerticalScrollBarInset"]
       37 SETTABLEKS                       R4 R2 K25 ["scroll"]
       39 GETUPVAL                         R3 2
       40 NEWTABLE                         R4 4 3
       42 LOADK                            R8 K26 ["Body"]
       43 SETTABLEKS                       R8 R4 K1 ["Name"]
       45 LOADK                            R8 K27 ["col gap-large size-full-0 auto-y"]
       46 SETTABLEKS                       R8 R4 K3 ["tag"]
       48 GETIMPORT                        R8 K20 [UDim2.fromOffset]
       50 LOADN                            R9 2
       51 LOADN                            R10 2
       52 CALL                             R8 2 1
       53 SETTABLEKS                       R8 R4 K28 ["padding"]
       55 GETUPVAL                         R5 0
       56 GETTABLEKS                       R5 R5 K29 ["If"]
       58 DUPTABLE                         R6 K32 [{"when", "Then"}]
       59 GETUPVAL                         R7 3
       60 SETTABLEKS                       R7 R6 K30 ["when"]
       62 NEWCLOSURE                       R7 P0
       63 CAPTURE                          UPVAL U0
       64 CAPTURE                          UPVAL U4
       65 CAPTURE                          UPVAL U5
       66 CAPTURE                          UPVAL U6
       67 SETTABLEKS                       R7 R6 K31 ["Then"]
       69 CALL                             R5 1 1
       70 GETUPVAL                         R6 0
       71 GETTABLEKS                       R6 R6 K33 ["For"]
       73 DUPTABLE                         R7 K38 [{["items"], ["keyBy"] = "id", ["Each"]}]
       74 GETUPVAL                         R8 7
       75 SETTABLEKS                       R8 R7 K34 ["items"]
       77 DUPCLOSURE                       R8 K39 [PROTO_6]
       78 CAPTURE                          UPVAL U0
       79 CAPTURE                          UPVAL U8
       80 SETTABLEKS                       R8 R7 K37 ["Each"]
       82 CALL                             R6 1 1
       83 GETUPVAL                         R7 0
       84 GETTABLEKS                       R7 R7 K40 ["Put"]
       86 DUPTABLE                         R8 K42 [{"children"}]
       87 GETUPVAL                         R9 6
       88 GETTABLEKS                       R9 R9 K41 ["children"]
       90 SETTABLEKS                       R9 R8 K41 ["children"]
       92 CALL                             R7 1 -1
       93 SETLIST                          R4 R5 -1 [1]
       95 CALL                             R3 1 -1
       96 SETLIST                          R2 R3 -1 [1]
       98 CALL                             R1 1 -1
       99 CALL                             R0 -1 -1
      100 RETURN                           R0 -1

PROTO_8:
        0 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 2
        4 LOADK                            R5 K0 ["LoadError"]
        5 SETTABLEKS                       R5 R2 K1 ["Name"]
        7 LOADK                            R5 K2 ["col gap-small size-full-0 auto-y"]
        8 SETTABLEKS                       R5 R2 K3 ["tag"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K8 [{["severity"] = "Error", ["text"], ["link"]}]
       12 GETUPVAL                         R5 3
       13 SETTABLEKS                       R5 R4 K6 ["text"]
       15 GETUPVAL                         R6 4
       16 GETTABLEKS                       R6 R6 K9 ["onRetry"]
       18 JUMPIFEQKNIL                     R6 ; [+11]
       20 DUPTABLE                         R5 K11 [{"text", "onActivated"}]
       21 GETUPVAL                         R6 5
       22 SETTABLEKS                       R6 R5 K6 ["text"]
       24 GETUPVAL                         R6 4
       25 GETTABLEKS                       R6 R6 K9 ["onRetry"]
       27 SETTABLEKS                       R6 R5 K10 ["onActivated"]
       29 JUMP                             ; [+1]
       30 LOADNIL                          R5
       31 SETTABLEKS                       R5 R4 K7 ["link"]
       33 CALL                             R3 1 1
       34 GETUPVAL                         R4 6
       35 DUPTABLE                         R5 K21 [{["Name"] = "LoadErrorDetails", ["text"], ["label"] = "", ["numLines"] = 2, ["size"] = "Small", ["width"], ["onChanged"]}]
       36 GETUPVAL                         R7 7
       37 ORK                              R6 R7 K14 [""]
       38 SETTABLEKS                       R6 R5 K6 ["text"]
       40 GETIMPORT                        R6 K24 [UDim.new]
       42 LOADN                            R7 1
       43 LOADN                            R8 0
       44 CALL                             R6 2 1
       45 SETTABLEKS                       R6 R5 K19 ["width"]
       47 DUPCLOSURE                       R6 K25 [PROTO_8]
       48 SETTABLEKS                       R6 R5 K20 ["onChanged"]
       50 CALL                             R4 1 -1
       51 SETLIST                          R2 R3 -1 [1]
       53 CALL                             R1 1 -1
       54 CALL                             R0 -1 -1
       55 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 2 1
        4 LOADK                            R4 K0 ["LoadingContainer"]
        5 SETTABLEKS                       R4 R2 K1 ["Name"]
        7 LOADK                            R4 K2 ["grow size-full-full row align-x-center align-y-center"]
        8 SETTABLEKS                       R4 R2 K3 ["tag"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K5 [{"ariaLabel"}]
       12 GETUPVAL                         R5 3
       13 SETTABLEKS                       R5 R4 K4 ["ariaLabel"]
       15 CALL                             R3 1 -1
       16 SETLIST                          R2 R3 -1 [1]
       18 CALL                             R1 1 -1
       19 CALL                             R0 -1 -1
       20 RETURN                           R0 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K5 [{[1] = "Message", ["Text"], ["tag"] = "auto-y size-full-0 text-body-large text-wrap text-align-x-left"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K2 ["Text"]
        6 CALL                             R1 1 -1
        7 CALL                             R0 -1 -1
        8 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["If"]
        3 DUPTABLE                         R1 K4 [{"when", "Then", "Else"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["when"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 SETTABLEKS                       R2 R1 K2 ["Then"]
       14 NEWCLOSURE                       R2 P1
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U4
       18 SETTABLEKS                       R2 R1 K3 ["Else"]
       20 CALL                             R0 1 -1
       21 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["If"]
        3 DUPTABLE                         R1 K4 [{"when", "Then", "Else"}]
        4 GETUPVAL                         R3 1
        5 JUMPIFNOTEQKNIL                  R3 ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 SETTABLEKS                       R2 R1 K1 ["when"]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 CAPTURE                          UPVAL U6
       18 CAPTURE                          UPVAL U7
       19 CAPTURE                          UPVAL U1
       20 SETTABLEKS                       R2 R1 K2 ["Then"]
       22 NEWCLOSURE                       R2 P1
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          UPVAL U8
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          UPVAL U9
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          UPVAL U10
       29 SETTABLEKS                       R2 R1 K3 ["Else"]
       31 CALL                             R0 1 -1
       32 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K2 [{"node", "listOrder"}]
        3 SETTABLEKS                       R1 R4 K0 ["node"]
        5 SETTABLEKS                       R0 R4 K1 ["listOrder"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 -1
        9 RETURN                           R2 -1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWTABLE                         R2 4 1
        4 LOADK                            R4 K0 ["Footer"]
        5 SETTABLEKS                       R4 R2 K1 ["Name"]
        7 GETUPVAL                         R5 2
        8 GETTABLEKS                       R5 R5 K3 ["document"]
       10 GETTABLEKS                       R5 R5 K4 ["footerTag"]
       12 ORK                              R4 R5 K2 ["size-full-0 auto-y"]
       13 SETTABLEKS                       R4 R2 K5 ["tag"]
       15 DUPTABLE                         R4 K10 [{"FillDirection", "HorizontalAlignment", "Padding", "SortOrder"}]
       16 GETIMPORT                        R5 K13 [Enum.FillDirection.Horizontal]
       18 SETTABLEKS                       R5 R4 K6 ["FillDirection"]
       20 GETIMPORT                        R5 K15 [Enum.HorizontalAlignment.Right]
       22 SETTABLEKS                       R5 R4 K7 ["HorizontalAlignment"]
       24 GETIMPORT                        R5 K18 [UDim.new]
       26 LOADN                            R6 0
       27 LOADN                            R7 8
       28 CALL                             R5 2 1
       29 SETTABLEKS                       R5 R4 K8 ["Padding"]
       31 GETIMPORT                        R5 K20 [Enum.SortOrder.LayoutOrder]
       33 SETTABLEKS                       R5 R4 K9 ["SortOrder"]
       35 SETTABLEKS                       R4 R2 K21 ["layout"]
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K22 ["For"]
       40 DUPTABLE                         R4 K27 [{["items"], ["keyBy"] = "id", ["Each"]}]
       41 GETUPVAL                         R5 3
       42 SETTABLEKS                       R5 R4 K23 ["items"]
       44 DUPCLOSURE                       R5 K28 [PROTO_14]
       45 CAPTURE                          UPVAL U0
       46 CAPTURE                          UPVAL U4
       47 SETTABLEKS                       R5 R4 K26 ["Each"]
       49 CALL                             R3 1 -1
       50 SETLIST                          R2 R3 -1 [1]
       52 CALL                             R1 1 -1
       53 CALL                             R0 -1 -1
       54 RETURN                           R0 -1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Put"]
        3 DUPTABLE                         R1 K2 [{"children"}]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K3 ["footer"]
        7 SETTABLEKS                       R2 R1 K1 ["children"]
        9 CALL                             R0 1 -1
       10 RETURN                           R0 -1

PROTO_17:
        0 GETTABLEKS                       R1 R0 K0 ["translate"]
        2 JUMPIF                           R1 ; [+3]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["fallback"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R4 R0 K2 ["document"]
        9 JUMPIFNOTEQKNIL                  R4 ; [+2]
       11 LOADB                            R3 0 +1
       12 LOADB                            R3 1
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 1
       15 JUMPIFNOT                        R2 ; [+5]
       16 GETTABLEKS                       R4 R0 K2 ["document"]
       18 GETTABLEKS                       R4 R4 K3 ["hasContent"]
       20 JUMP                             ; [+7]
       21 LOADB                            R4 1
       22 GETTABLEKS                       R5 R0 K3 ["hasContent"]
       24 JUMPIFEQKNIL                     R5 ; [+3]
       26 GETTABLEKS                       R4 R0 K3 ["hasContent"]
       28 CALL                             R3 1 1
       29 GETUPVAL                         R4 1
       30 JUMPIFNOT                        R2 ; [+9]
       31 GETTABLEKS                       R6 R0 K2 ["document"]
       33 GETTABLEKS                       R6 R6 K4 ["isLoading"]
       35 JUMPIFEQKB                       R6 TRUE ; [+2]
       37 LOADB                            R5 0 +1
       38 LOADB                            R5 1
       39 JUMP                             ; [+6]
       40 GETTABLEKS                       R6 R0 K4 ["isLoading"]
       42 JUMPIFEQKB                       R6 TRUE ; [+2]
       44 LOADB                            R5 0 +1
       45 LOADB                            R5 1
       46 CALL                             R4 1 1
       47 GETUPVAL                         R5 2
       48 GETTABLEKS                       R5 R5 K5 ["store"]
       50 DUPTABLE                         R6 K9 [{"alerts", "sections", "footer"}]
       51 NEWTABLE                         R7 0 0
       53 SETTABLEKS                       R7 R6 K6 ["alerts"]
       55 NEWTABLE                         R7 0 0
       57 SETTABLEKS                       R7 R6 K7 ["sections"]
       59 NEWTABLE                         R7 0 0
       61 SETTABLEKS                       R7 R6 K8 ["footer"]
       63 CALL                             R5 1 1
       64 GETUPVAL                         R6 2
       65 GETTABLEKS                       R6 R6 K10 ["effect"]
       67 NEWCLOSURE                       R7 P0
       68 CAPTURE                          VAL R0
       69 CAPTURE                          VAL R5
       70 CAPTURE                          UPVAL U2
       71 CALL                             R6 1 0
       72 GETTABLEKS                       R6 R5 K6 ["alerts"]
       74 GETUPVAL                         R7 1
       75 LENGTH                           R9 R6
       76 LOADN                            R10 0
       77 JUMPIFLT                         R10 R9 ; [+2]
       79 LOADB                            R8 0 +1
       80 LOADB                            R8 1
       81 CALL                             R7 1 1
       82 GETTABLEKS                       R8 R5 K7 ["sections"]
       84 GETTABLEKS                       R9 R5 K8 ["footer"]
       86 GETUPVAL                         R10 1
       87 JUMPIFNOT                        R2 ; [+5]
       88 GETTABLEKS                       R11 R0 K2 ["document"]
       90 GETTABLEKS                       R11 R11 K11 ["message"]
       92 JUMP                             ; [+2]
       93 GETTABLEKS                       R11 R0 K11 ["message"]
       95 CALL                             R10 1 1
       96 GETUPVAL                         R11 1
       97 GETUPVAL                         R12 0
       98 GETTABLEKS                       R12 R12 K12 ["resolve"]
      100 MOVE                             R13 R1
      101 MOVE                             R14 R10
      102 CALL                             R12 2 -1
      103 CALL                             R11 -1 1
      104 GETUPVAL                         R12 1
      105 JUMPIFNOT                        R2 ; [+5]
      106 GETTABLEKS                       R13 R0 K2 ["document"]
      108 GETTABLEKS                       R13 R13 K13 ["loadErrorDetail"]
      110 JUMP                             ; [+1]
      111 LOADNIL                          R13
      112 CALL                             R12 1 1
      113 GETTABLEKS                       R13 R0 K14 ["messages"]
      115 JUMPIF                           R13 ; [+2]
      116 NEWTABLE                         R13 0 0
      118 GETUPVAL                         R14 0
      119 GETTABLEKS                       R14 R14 K12 ["resolve"]
      121 MOVE                             R15 R1
      122 GETTABLEKS                       R17 R13 K15 ["Retry"]
      124 ORK                              R16 R17 K15 ["Retry"]
      125 CALL                             R14 2 1
      126 GETUPVAL                         R15 1
      127 JUMPIFNOT                        R2 ; [+5]
      128 GETTABLEKS                       R16 R0 K2 ["document"]
      130 GETTABLEKS                       R16 R16 K16 ["canEdit"]
      132 JUMP                             ; [+1]
      133 LOADB                            R16 1
      134 CALL                             R15 1 1
      135 GETUPVAL                         R16 1
      136 JUMPIFNOT                        R2 ; [+5]
      137 GETTABLEKS                       R17 R0 K2 ["document"]
      139 GETTABLEKS                       R17 R17 K17 ["isSaving"]
      141 JUMP                             ; [+1]
      142 LOADB                            R17 0
      143 CALL                             R16 1 1
      144 GETUPVAL                         R17 1
      145 JUMPIFNOT                        R2 ; [+6]
      146 GETTABLEKS                       R19 R0 K2 ["document"]
      148 GETTABLEKS                       R19 R19 K19 ["name"]
      150 ORK                              R18 R19 K18 ["Form"]
      151 JUMP                             ; [+3]
      152 GETTABLEKS                       R19 R0 K19 ["name"]
      154 ORK                              R18 R19 K18 ["Form"]
      155 CALL                             R17 1 1
      156 GETTABLEKS                       R18 R0 K20 ["actions"]
      158 JUMPIF                           R18 ; [+2]
      159 NEWTABLE                         R18 0 0
      161 GETTABLEKS                       R19 R0 K21 ["components"]
      163 JUMPIF                           R19 ; [+2]
      164 NEWTABLE                         R19 0 0
      166 NEWCLOSURE                       R20 P1
      167 CAPTURE                          VAL R18
      168 NEWCLOSURE                       R21 P2
      169 CAPTURE                          VAL R18
      170 NEWCLOSURE                       R22 P3
      171 CAPTURE                          VAL R18
      172 NEWCLOSURE                       R23 P4
      173 CAPTURE                          VAL R18
      174 GETUPVAL                         R24 1
      175 GETTABLEKS                       R24 R24 K22 ["Provide"]
      177 NEWTABLE                         R25 2 1
      179 GETUPVAL                         R27 0
      180 GETTABLEKS                       R27 R27 K23 ["Context"]
      182 SETTABLEKS                       R27 R25 K24 ["provider"]
      184 DUPTABLE                         R27 K25 [{"translate"}]
      185 SETTABLEKS                       R1 R27 K0 ["translate"]
      187 SETTABLEKS                       R27 R25 K26 ["value"]
      189 GETUPVAL                         R26 1
      190 GETTABLEKS                       R26 R26 K22 ["Provide"]
      192 NEWTABLE                         R27 2 1
      194 GETUPVAL                         R29 3
      195 GETTABLEKS                       R29 R29 K23 ["Context"]
      197 SETTABLEKS                       R29 R27 K24 ["provider"]
      199 DUPTABLE                         R29 K34 [{"set", "setInputError", "invoke", "saveDraft", "openLink", "canEdit", "canSaveDraft", "isSaving", "components", "overlayTarget"}]
      200 SETTABLEKS                       R20 R29 K27 ["set"]
      202 GETTABLEKS                       R30 R18 K28 ["setInputError"]
      204 SETTABLEKS                       R30 R29 K28 ["setInputError"]
      206 SETTABLEKS                       R21 R29 K29 ["invoke"]
      208 SETTABLEKS                       R22 R29 K30 ["saveDraft"]
      210 SETTABLEKS                       R23 R29 K31 ["openLink"]
      212 SETTABLEKS                       R15 R29 K16 ["canEdit"]
      214 GETTABLEKS                       R31 R18 K32 ["canSaveDraft"]
      216 JUMPIFEQKB                       R31 TRUE ; [+2]
      218 LOADB                            R30 0 +1
      219 LOADB                            R30 1
      220 SETTABLEKS                       R30 R29 K32 ["canSaveDraft"]
      222 SETTABLEKS                       R16 R29 K17 ["isSaving"]
      224 SETTABLEKS                       R19 R29 K21 ["components"]
      226 GETTABLEKS                       R30 R0 K33 ["overlayTarget"]
      228 SETTABLEKS                       R30 R29 K33 ["overlayTarget"]
      230 SETTABLEKS                       R29 R27 K26 ["value"]
      232 GETUPVAL                         R28 4
      233 NEWTABLE                         R29 4 2
      235 SETTABLEKS                       R17 R29 K35 ["Name"]
      237 GETIMPORT                        R32 K38 [UDim2.fromScale]
      239 LOADN                            R33 1
      240 LOADN                            R34 1
      241 CALL                             R32 2 1
      242 SETTABLEKS                       R32 R29 K39 ["Size"]
      244 LOADK                            R32 K40 ["col gap-medium"]
      245 SETTABLEKS                       R32 R29 K41 ["tag"]
      247 GETUPVAL                         R30 1
      248 GETTABLEKS                       R30 R30 K42 ["If"]
      250 DUPTABLE                         R31 K46 [{"when", "Then", "Else"}]
      251 SETTABLEKS                       R3 R31 K43 ["when"]
      253 NEWCLOSURE                       R32 P5
      254 CAPTURE                          UPVAL U1
      255 CAPTURE                          UPVAL U5
      256 CAPTURE                          UPVAL U4
      257 CAPTURE                          VAL R7
      258 CAPTURE                          UPVAL U6
      259 CAPTURE                          VAL R6
      260 CAPTURE                          VAL R0
      261 CAPTURE                          VAL R8
      262 CAPTURE                          UPVAL U7
      263 SETTABLEKS                       R32 R31 K44 ["Then"]
      265 NEWCLOSURE                       R32 P6
      266 CAPTURE                          UPVAL U1
      267 CAPTURE                          VAL R12
      268 CAPTURE                          UPVAL U4
      269 CAPTURE                          UPVAL U8
      270 CAPTURE                          VAL R11
      271 CAPTURE                          VAL R0
      272 CAPTURE                          VAL R14
      273 CAPTURE                          UPVAL U9
      274 CAPTURE                          VAL R4
      275 CAPTURE                          UPVAL U10
      276 CAPTURE                          UPVAL U11
      277 SETTABLEKS                       R32 R31 K45 ["Else"]
      279 CALL                             R30 1 1
      280 GETUPVAL                         R31 1
      281 GETTABLEKS                       R31 R31 K42 ["If"]
      283 DUPTABLE                         R32 K46 [{"when", "Then", "Else"}]
      284 SETTABLEKS                       R2 R32 K43 ["when"]
      286 NEWCLOSURE                       R33 P7
      287 CAPTURE                          UPVAL U1
      288 CAPTURE                          UPVAL U4
      289 CAPTURE                          VAL R0
      290 CAPTURE                          VAL R9
      291 CAPTURE                          UPVAL U7
      292 SETTABLEKS                       R33 R32 K44 ["Then"]
      294 NEWCLOSURE                       R33 P8
      295 CAPTURE                          UPVAL U1
      296 CAPTURE                          VAL R0
      297 SETTABLEKS                       R33 R32 K45 ["Else"]
      299 CALL                             R31 1 -1
      300 SETLIST                          R29 R30 -1 [1]
      302 CALL                             R28 1 -1
      303 SETLIST                          R27 R28 -1 [1]
      305 CALL                             R26 1 -1
      306 SETLIST                          R25 R26 -1 [1]
      308 CALL                             R24 1 -1
      309 RETURN                           R24 -1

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
       14 GETIMPORT                        R3 K5 [require]
       16 GETIMPORT                        R4 K1 [script]
       18 GETTABLEKS                       R4 R4 K8 ["Parent"]
       20 GETTABLEKS                       R4 R4 K9 ["Registry"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K10 ["ScrollView"]
       25 GETTABLEKS                       R5 R3 K11 ["Loading"]
       27 GETTABLEKS                       R6 R3 K12 ["Alert"]
       29 GETTABLEKS                       R7 R3 K13 ["Text"]
       31 GETTABLEKS                       R8 R3 K14 ["TextArea"]
       33 GETTABLEKS                       R9 R3 K15 ["View"]
       35 GETIMPORT                        R10 K5 [require]
       37 GETIMPORT                        R11 K1 [script]
       39 GETTABLEKS                       R11 R11 K8 ["Parent"]
       41 GETTABLEKS                       R11 R11 K16 ["FormFeedback"]
       43 CALL                             R10 1 1
       44 GETIMPORT                        R11 K5 [require]
       46 GETIMPORT                        R12 K1 [script]
       48 GETTABLEKS                       R12 R12 K8 ["Parent"]
       50 GETTABLEKS                       R12 R12 K17 ["FormContext"]
       52 CALL                             R11 1 1
       53 GETIMPORT                        R12 K5 [require]
       55 GETTABLEKS                       R13 R0 K18 ["form"]
       57 GETTABLEKS                       R13 R13 K19 ["FormLocalization"]
       59 CALL                             R12 1 1
       60 GETIMPORT                        R13 K5 [require]
       62 GETTABLEKS                       R14 R0 K18 ["form"]
       64 GETTABLEKS                       R14 R14 K20 ["createWireDocument"]
       66 CALL                             R13 1 1
       67 GETIMPORT                        R14 K5 [require]
       69 GETIMPORT                        R15 K1 [script]
       71 GETTABLEKS                       R15 R15 K8 ["Parent"]
       73 GETTABLEKS                       R15 R15 K21 ["FormNode"]
       75 CALL                             R14 1 1
       76 DUPCLOSURE                       R15 K22 [PROTO_17]
       77 CAPTURE                          VAL R12
       78 CAPTURE                          VAL R2
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R11
       81 CAPTURE                          VAL R9
       82 CAPTURE                          VAL R4
       83 CAPTURE                          VAL R10
       84 CAPTURE                          VAL R14
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R5
       88 CAPTURE                          VAL R7
       89 RETURN                           R15 1
