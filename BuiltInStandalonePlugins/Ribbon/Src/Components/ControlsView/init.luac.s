PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Setting"]
        2 LOADB                            R2 0
        3 GETTABLEKS                       R3 R0 K1 ["Type"]
        5 JUMPIFNOTEQKS                    R3 K2 ["SelectInput"] ; [+10]
        7 LOADB                            R2 0
        8 JUMPIFEQKNIL                     R1 ; [+7]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K3 ["equals"]
       13 MOVE                             R3 R1
       14 GETUPVAL                         R4 1
       15 CALL                             R2 2 1
       16 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R5 0
        1 MOVE                             R6 R0
        2 MOVE                             R7 R1
        3 MOVE                             R8 R2
        4 LOADNIL                          R9
        5 GETUPVAL                         R11 1
        6 CALL                             R11 0 1
        7 JUMPIFNOT                        R11 ; [+2]
        8 MOVE                             R10 R3
        9 JUMP                             ; [+1]
       10 LOADNIL                          R10
       11 MOVE                             R11 R4
       12 CALL                             R5 6 0
       13 RETURN                           R0 0

PROTO_2:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 JUMPIFNOT                        R0 ; [+4]
        3 GETIMPORT                        R0 K1 [warn]
        5 GETVARARGS                       R1 -1
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["OnResize"]
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["OnResize"]
       12 MOVE                             R2 R0
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["OnResize"]
        8 JUMPIFNOT                        R1 ; [+5]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["OnResize"]
       12 MOVE                             R2 R0
       13 CALL                             R1 1 0
       14 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+15]
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+13]
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["equals"]
        8 MOVE                             R3 R0
        9 GETUPVAL                         R4 3
       10 CALL                             R2 2 1
       11 JUMPIFNOT                        R2 ; [+6]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K1 ["tryJoinSelected"]
       15 CALL                             R2 0 1
       16 JUMPIFNOT                        R2 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 4
       19 MOVE                             R4 R0
       20 MOVE                             R5 R1
       21 NAMECALL                         R2 R2 K2 ["ActivateAsync"]
       23 CALL                             R2 3 0
       24 RETURN                           R0 0

PROTO_6:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R4 R1
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["number"] ; [+9]
        7 GETUPVAL                         R3 0
        8 MOVE                             R5 R0
        9 MOVE                             R6 R1
       10 MOVE                             R7 R2
       11 NAMECALL                         R3 R3 K3 ["SetNumberAsync"]
       13 CALL                             R3 4 0
       14 RETURN                           R0 0
       15 FASTCALL1                        TYPEOF R1 ; [+3]
       16 MOVE                             R4 R1
       17 GETIMPORT                        R3 K1 [typeof]
       19 CALL                             R3 1 1
       20 JUMPIFNOTEQKS                    R3 K4 ["boolean"] ; [+9]
       22 GETUPVAL                         R3 0
       23 MOVE                             R5 R0
       24 MOVE                             R6 R1
       25 MOVE                             R7 R2
       26 NAMECALL                         R3 R3 K5 ["SetBoolAsync"]
       28 CALL                             R3 4 0
       29 RETURN                           R0 0
       30 GETUPVAL                         R3 0
       31 MOVE                             R5 R0
       32 MOVE                             R6 R1
       33 MOVE                             R7 R2
       34 NAMECALL                         R3 R3 K6 ["SetStringAsync"]
       36 CALL                             R3 4 0
       37 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.MouseButton2]
        4 JUMPIFNOTEQ                      R2 R3 ; [+6]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["ShowContextMenu"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K1 [{"self"}]
        2 SETTABLEKS                       R0 R2 K0 ["self"]
        4 SETTABLE                         R2 R1 R0
        5 GETUPVAL                         R1 1
        6 JUMPIFEQKNIL                     R1 ; [+11]
        8 GETUPVAL                         R2 0
        9 GETUPVAL                         R3 1
       10 GETTABLE                         R1 R2 R3
       11 SETTABLEKS                       R0 R1 K2 ["right"]
       13 GETUPVAL                         R2 0
       14 GETTABLE                         R1 R2 R0
       15 GETUPVAL                         R2 1
       16 SETTABLEKS                       R2 R1 K3 ["left"]
       18 SETUPVAL                         R0 1
       19 GETUPVAL                         R1 2
       20 JUMPIFNOTEQKNIL                  R1 ; [+3]
       22 SETUPVAL                         R0 2
       23 RETURN                           R0 0
       24 GETUPVAL                         R2 0
       25 GETTABLE                         R1 R2 R0
       26 GETUPVAL                         R2 2
       27 SETTABLEKS                       R2 R1 K2 ["right"]
       29 GETUPVAL                         R2 0
       30 GETUPVAL                         R3 2
       31 GETTABLE                         R1 R2 R3
       32 GETUPVAL                         R2 1
       33 SETTABLEKS                       R2 R1 K3 ["left"]
       35 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["fromAction"]
        4 LOADK                            R3 K1 ["LiveCollaborators"]
        5 LOADK                            R4 K2 ["Toggle"]
        6 CALL                             R2 2 -1
        7 NAMECALL                         R0 R0 K3 ["ActivateAsync"]
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R3 R1 K0 ["Type"]
        7 JUMPIFEQKS                       R3 K1 ["Component"] ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 JUMPIFNOT                        R2 ; [+67]
       12 GETTABLEKS                       R3 R1 K2 ["ComponentName"]
       14 GETUPVAL                         R5 1
       15 GETTABLE                         R4 R5 R3
       16 GETUPVAL                         R5 2
       17 DUPTABLE                         R6 K4 [{"self"}]
       18 SETTABLEKS                       R0 R6 K3 ["self"]
       20 SETTABLE                         R6 R5 R0
       21 GETUPVAL                         R5 3
       22 JUMPIFEQKNIL                     R5 ; [+11]
       24 GETUPVAL                         R6 2
       25 GETUPVAL                         R7 3
       26 GETTABLE                         R5 R6 R7
       27 SETTABLEKS                       R0 R5 K5 ["right"]
       29 GETUPVAL                         R6 2
       30 GETTABLE                         R5 R6 R0
       31 GETUPVAL                         R6 3
       32 SETTABLEKS                       R6 R5 K6 ["left"]
       34 SETUPVAL                         R0 3
       35 GETUPVAL                         R5 4
       36 JUMPIFNOTEQKNIL                  R5 ; [+3]
       38 SETUPVAL                         R0 4
       39 JUMP                             ; [+11]
       40 GETUPVAL                         R6 2
       41 GETTABLE                         R5 R6 R0
       42 GETUPVAL                         R6 4
       43 SETTABLEKS                       R6 R5 K5 ["right"]
       45 GETUPVAL                         R6 2
       46 GETUPVAL                         R7 4
       47 GETTABLE                         R5 R6 R7
       48 GETUPVAL                         R6 3
       49 SETTABLEKS                       R6 R5 K6 ["left"]
       51 LOADK                            R5 K7 ["Custom %* %*"]
       52 GETTABLEKS                       R7 R1 K8 ["Id"]
       54 MOVE                             R8 R0
       55 NAMECALL                         R5 R5 K9 ["format"]
       57 CALL                             R5 3 1
       58 GETUPVAL                         R6 5
       59 MOVE                             R7 R4
       60 DUPTABLE                         R8 K14 [{"Item", "WidgetUri", "LayoutOrder", "OnClick"}]
       61 SETTABLEKS                       R1 R8 K10 ["Item"]
       63 GETUPVAL                         R9 6
       64 GETTABLEKS                       R9 R9 K11 ["WidgetUri"]
       66 SETTABLEKS                       R9 R8 K11 ["WidgetUri"]
       68 GETUPVAL                         R9 7
       69 CALL                             R9 0 1
       70 SETTABLEKS                       R9 R8 K12 ["LayoutOrder"]
       72 NEWCLOSURE                       R9 P0
       73 CAPTURE                          UPVAL U8
       74 CAPTURE                          UPVAL U9
       75 SETTABLEKS                       R9 R8 K13 ["OnClick"]
       77 CALL                             R6 2 -1
       78 RETURN                           R5 -1
       79 GETTABLEKS                       R3 R1 K8 ["Id"]
       81 JUMPIF                           R3 ; [+21]
       82 LOADB                            R3 1
       83 GETUPVAL                         R4 10
       84 LOADNIL                          R5
       85 LOADNIL                          R6
       86 FORGPREP                         R4
       87 GETTABLEKS                       R9 R1 K0 ["Type"]
       89 JUMPIFNOTEQ                      R9 R8 ; [+3]
       91 LOADB                            R3 0
       92 JUMP                             ; [+2]
       93 FORGLOOP                         R4 2 ; [-7]
       95 JUMPIFNOT                        R3 ; [+7]
       96 GETUPVAL                         R4 11
       97 LOADK                            R5 K15 ["Found Control without Id, not initializing:"]
       98 CALL                             R4 1 0
       99 GETUPVAL                         R4 11
      100 MOVE                             R5 R1
      101 CALL                             R4 1 0
      102 RETURN                           R0 0
      103 GETUPVAL                         R4 12
      104 CALL                             R4 0 1
      105 JUMPIFNOT                        R4 ; [+20]
      106 GETTABLEKS                       R5 R1 K16 ["Setting"]
      108 LOADB                            R4 0
      109 GETTABLEKS                       R6 R1 K0 ["Type"]
      111 JUMPIFNOTEQKS                    R6 K17 ["SelectInput"] ; [+11]
      113 LOADB                            R4 0
      114 JUMPIFEQKNIL                     R5 ; [+8]
      116 GETUPVAL                         R6 9
      117 GETTABLEKS                       R6 R6 K18 ["equals"]
      119 MOVE                             R7 R5
      120 GETUPVAL                         R8 13
      121 CALL                             R6 2 1
      122 MOVE                             R4 R6
      123 JUMPIFNOT                        R4 ; [+2]
      124 GETUPVAL                         R3 14
      125 JUMP                             ; [+4]
      126 GETUPVAL                         R4 15
      127 GETTABLEKS                       R5 R1 K0 ["Type"]
      129 GETTABLE                         R3 R4 R5
      130 JUMPIFNOT                        R3 ; [+121]
      131 GETUPVAL                         R4 2
      132 DUPTABLE                         R5 K4 [{"self"}]
      133 SETTABLEKS                       R0 R5 K3 ["self"]
      135 SETTABLE                         R5 R4 R0
      136 GETUPVAL                         R4 3
      137 JUMPIFEQKNIL                     R4 ; [+11]
      139 GETUPVAL                         R5 2
      140 GETUPVAL                         R6 3
      141 GETTABLE                         R4 R5 R6
      142 SETTABLEKS                       R0 R4 K5 ["right"]
      144 GETUPVAL                         R5 2
      145 GETTABLE                         R4 R5 R0
      146 GETUPVAL                         R5 3
      147 SETTABLEKS                       R5 R4 K6 ["left"]
      149 SETUPVAL                         R0 3
      150 GETUPVAL                         R4 4
      151 JUMPIFNOTEQKNIL                  R4 ; [+3]
      153 SETUPVAL                         R0 4
      154 JUMP                             ; [+11]
      155 GETUPVAL                         R5 2
      156 GETTABLE                         R4 R5 R0
      157 GETUPVAL                         R5 4
      158 SETTABLEKS                       R5 R4 K5 ["right"]
      160 GETUPVAL                         R5 2
      161 GETUPVAL                         R6 4
      162 GETTABLE                         R4 R5 R6
      163 GETUPVAL                         R5 3
      164 SETTABLEKS                       R5 R4 K6 ["left"]
      166 LOADK                            R4 K19 ["%* %*"]
      167 GETTABLEKS                       R6 R1 K0 ["Type"]
      169 MOVE                             R7 R0
      170 NAMECALL                         R4 R4 K9 ["format"]
      172 CALL                             R4 3 1
      173 GETUPVAL                         R5 16
      174 GETTABLEKS                       R5 R5 K20 ["createElement"]
      176 MOVE                             R6 R3
      177 DUPTABLE                         R7 K35 [{"Item", "WidgetUri", "Items", "Activate", "OpenMenu", "CloseMenus", "UpdateMenu", "LayoutOrder", "Select", "HideLabels", "MenuData", "MenuView", "Renderers", "ShowContextMenu", "ControlIndices", "Warn", "MdiInstance"}]
      178 SETTABLEKS                       R1 R7 K10 ["Item"]
      180 GETUPVAL                         R8 6
      181 GETTABLEKS                       R8 R8 K11 ["WidgetUri"]
      183 SETTABLEKS                       R8 R7 K11 ["WidgetUri"]
      185 GETUPVAL                         R8 6
      186 GETTABLEKS                       R8 R8 K21 ["Items"]
      188 SETTABLEKS                       R8 R7 K21 ["Items"]
      190 GETUPVAL                         R8 17
      191 SETTABLEKS                       R8 R7 K22 ["Activate"]
      193 GETUPVAL                         R9 18
      194 CALL                             R9 0 1
      195 JUMPIF                           R9 ; [+3]
      196 GETUPVAL                         R9 19
      197 CALL                             R9 0 1
      198 JUMPIFNOT                        R9 ; [+2]
      199 GETUPVAL                         R8 20
      200 JUMP                             ; [+1]
      201 GETUPVAL                         R8 21
      202 SETTABLEKS                       R8 R7 K23 ["OpenMenu"]
      204 GETUPVAL                         R8 22
      205 SETTABLEKS                       R8 R7 K24 ["CloseMenus"]
      207 GETUPVAL                         R8 23
      208 SETTABLEKS                       R8 R7 K25 ["UpdateMenu"]
      210 GETUPVAL                         R8 7
      211 CALL                             R8 0 1
      212 SETTABLEKS                       R8 R7 K12 ["LayoutOrder"]
      214 GETUPVAL                         R8 24
      215 SETTABLEKS                       R8 R7 K26 ["Select"]
      217 GETUPVAL                         R8 6
      218 GETTABLEKS                       R8 R8 K27 ["HideLabels"]
      220 SETTABLEKS                       R8 R7 K27 ["HideLabels"]
      222 GETUPVAL                         R8 25
      223 SETTABLEKS                       R8 R7 K28 ["MenuData"]
      225 GETUPVAL                         R8 26
      226 SETTABLEKS                       R8 R7 K29 ["MenuView"]
      228 GETUPVAL                         R8 15
      229 SETTABLEKS                       R8 R7 K30 ["Renderers"]
      231 GETUPVAL                         R8 6
      232 GETTABLEKS                       R8 R8 K31 ["ShowContextMenu"]
      234 SETTABLEKS                       R8 R7 K31 ["ShowContextMenu"]
      236 GETUPVAL                         R9 2
      237 GETTABLE                         R8 R9 R0
      238 SETTABLEKS                       R8 R7 K32 ["ControlIndices"]
      240 GETUPVAL                         R8 11
      241 SETTABLEKS                       R8 R7 K33 ["Warn"]
      243 GETUPVAL                         R8 6
      244 GETTABLEKS                       R8 R8 K36 ["Plugin"]
      246 GETTABLEKS                       R8 R8 K37 ["MultipleDocumentInterfaceInstance"]
      248 SETTABLEKS                       R8 R7 K34 ["MdiInstance"]
      250 CALL                             R5 2 -1
      251 RETURN                           R4 -1
      252 GETUPVAL                         R4 11
      253 LOADK                            R5 K38 ["Missing Control for type %*"]
      254 GETTABLEKS                       R7 R1 K0 ["Type"]
      256 NAMECALL                         R5 R5 K9 ["format"]
      258 CALL                             R5 2 1
      259 CALL                             R4 1 0
      260 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R3 R0 K0 ["CanvasPosition"]
        5 GETTABLEKS                       R3 R3 K1 ["X"]
        7 LOADN                            R4 0
        8 JUMPIFLT                         R4 R3 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useContext"]
        5 GETUPVAL                         R3 1
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 2
        8 CALL                             R3 0 1
        9 GETUPVAL                         R4 3
       10 LOADNIL                          R5
       11 CALL                             R4 1 1
       12 GETUPVAL                         R5 4
       13 GETUPVAL                         R6 5
       14 CALL                             R5 1 4
       15 GETUPVAL                         R9 6
       16 NEWCLOSURE                       R10 P0
       17 CAPTURE                          VAL R5
       18 CAPTURE                          UPVAL U7
       19 NEWTABLE                         R11 0 1
       21 MOVE                             R12 R5
       22 SETLIST                          R11 R12 1 [1]
       24 CALL                             R9 2 1
       25 DUPCLOSURE                       R10 K2 [PROTO_2]
       26 CAPTURE                          UPVAL U8
       27 NEWCLOSURE                       R11 P2
       28 CAPTURE                          VAL R4
       29 CAPTURE                          VAL R0
       30 GETUPVAL                         R12 9
       31 NEWCLOSURE                       R13 P3
       32 CAPTURE                          VAL R4
       33 CAPTURE                          VAL R0
       34 NEWTABLE                         R14 0 0
       36 CALL                             R12 2 0
       37 LOADK                            R14 K3 ["Actions"]
       38 NAMECALL                         R12 R1 K4 ["GetPluginComponent"]
       40 CALL                             R12 2 1
       41 LOADK                            R15 K5 ["Settings"]
       42 NAMECALL                         R13 R1 K4 ["GetPluginComponent"]
       44 CALL                             R13 2 1
       45 GETUPVAL                         R14 6
       46 NEWCLOSURE                       R15 P4
       47 CAPTURE                          UPVAL U10
       48 CAPTURE                          VAL R2
       49 CAPTURE                          UPVAL U11
       50 CAPTURE                          UPVAL U12
       51 CAPTURE                          VAL R12
       52 NEWTABLE                         R16 0 2
       54 MOVE                             R17 R12
       55 MOVE                             R18 R2
       56 SETLIST                          R16 R17 2 [1]
       58 CALL                             R14 2 1
       59 GETUPVAL                         R15 6
       60 NEWCLOSURE                       R16 P5
       61 CAPTURE                          VAL R13
       62 NEWTABLE                         R17 0 0
       64 CALL                             R15 2 1
       65 GETUPVAL                         R16 6
       66 NEWCLOSURE                       R17 P6
       67 CAPTURE                          VAL R0
       68 NEWTABLE                         R18 0 1
       70 GETTABLEKS                       R19 R0 K6 ["ShowContextMenu"]
       72 SETLIST                          R18 R19 1 [1]
       74 CALL                             R16 2 1
       75 NEWTABLE                         R17 0 0
       77 LOADNIL                          R18
       78 LOADNIL                          R19
       79 NEWCLOSURE                       R20 P7
       80 CAPTURE                          VAL R17
       81 CAPTURE                          REF R18
       82 CAPTURE                          REF R19
       83 GETUPVAL                         R21 13
       84 GETTABLEKS                       R22 R0 K7 ["Items"]
       86 GETTABLEKS                       R22 R22 K8 ["Controls"]
       88 NEWCLOSURE                       R23 P8
       89 CAPTURE                          UPVAL U14
       90 CAPTURE                          UPVAL U15
       91 CAPTURE                          VAL R17
       92 CAPTURE                          REF R18
       93 CAPTURE                          REF R19
       94 CAPTURE                          UPVAL U16
       95 CAPTURE                          VAL R0
       96 CAPTURE                          VAL R3
       97 CAPTURE                          VAL R12
       98 CAPTURE                          UPVAL U11
       99 CAPTURE                          UPVAL U17
      100 CAPTURE                          VAL R10
      101 CAPTURE                          UPVAL U10
      102 CAPTURE                          UPVAL U18
      103 CAPTURE                          UPVAL U19
      104 CAPTURE                          UPVAL U20
      105 CAPTURE                          UPVAL U0
      106 CAPTURE                          VAL R14
      107 CAPTURE                          UPVAL U7
      108 CAPTURE                          UPVAL U21
      109 CAPTURE                          VAL R9
      110 CAPTURE                          VAL R5
      111 CAPTURE                          VAL R6
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R15
      114 CAPTURE                          VAL R7
      115 CAPTURE                          UPVAL U5
      116 CALL                             R21 2 1
      117 GETUPVAL                         R23 0
      118 GETTABLEKS                       R23 R23 K9 ["Tag"]
      120 GETTABLE                         R22 R0 R23
      121 GETUPVAL                         R23 16
      122 LOADK                            R24 K10 ["Frame"]
      123 NEWTABLE                         R25 4 0
      125 GETTABLEKS                       R26 R0 K11 ["LayoutOrder"]
      127 SETTABLEKS                       R26 R25 K11 ["LayoutOrder"]
      129 SETTABLEKS                       R4 R25 K12 ["ref"]
      131 GETUPVAL                         R26 0
      132 GETTABLEKS                       R26 R26 K13 ["Change"]
      134 GETTABLEKS                       R26 R26 K14 ["AbsoluteSize"]
      136 SETTABLE                         R11 R25 R26
      137 GETUPVAL                         R26 0
      138 GETTABLEKS                       R26 R26 K9 ["Tag"]
      140 GETUPVAL                         R27 22
      141 LOADK                            R28 K15 ["Role-Surface X-Center"]
      142 MOVE                             R29 R22
      143 CALL                             R27 2 1
      144 SETTABLE                         R27 R25 R26
      145 MOVE                             R26 R21
      146 CALL                             R23 3 1
      147 GETUPVAL                         R24 23
      148 LOADB                            R25 0
      149 CALL                             R24 1 2
      150 GETTABLEKS                       R26 R0 K16 ["Scroll"]
      152 JUMPIFNOT                        R26 ; [+83]
      153 GETUPVAL                         R26 16
      154 LOADK                            R27 K10 ["Frame"]
      155 NEWTABLE                         R28 2 0
      157 GETTABLEKS                       R29 R0 K11 ["LayoutOrder"]
      159 SETTABLEKS                       R29 R28 K11 ["LayoutOrder"]
      161 GETUPVAL                         R29 0
      162 GETTABLEKS                       R29 R29 K9 ["Tag"]
      164 LOADK                            R30 K17 ["Role-Surface Role-Scroller X-FitY"]
      165 SETTABLE                         R30 R28 R29
      166 DUPTABLE                         R29 K21 [{"Scroller", "LeftGradient", "RightGradient"}]
      167 GETUPVAL                         R30 16
      168 LOADK                            R31 K22 ["ScrollingFrame"]
      169 NEWTABLE                         R32 4 0
      171 GETUPVAL                         R34 24
      172 CALL                             R34 0 1
      173 JUMPIFNOT                        R34 ; [+2]
      174 LOADB                            R33 0
      175 JUMP                             ; [+1]
      176 LOADNIL                          R33
      177 SETTABLEKS                       R33 R32 K23 ["Selectable"]
      179 GETUPVAL                         R33 0
      180 GETTABLEKS                       R33 R33 K13 ["Change"]
      182 GETTABLEKS                       R33 R33 K24 ["CanvasPosition"]
      184 NEWCLOSURE                       R34 P9
      185 CAPTURE                          VAL R6
      186 CAPTURE                          VAL R25
      187 SETTABLE                         R34 R32 R33
      188 GETUPVAL                         R33 0
      189 GETTABLEKS                       R33 R33 K25 ["Event"]
      191 GETTABLEKS                       R33 R33 K26 ["InputBegan"]
      193 SETTABLE                         R16 R32 R33
      194 GETUPVAL                         R33 0
      195 GETTABLEKS                       R33 R33 K9 ["Tag"]
      197 LOADK                            R34 K27 ["Role-Surface"]
      198 SETTABLE                         R34 R32 R33
      199 MOVE                             R33 R23
      200 CALL                             R30 3 1
      201 SETTABLEKS                       R30 R29 K18 ["Scroller"]
      203 GETUPVAL                         R30 0
      204 GETTABLEKS                       R30 R30 K28 ["createElement"]
      206 LOADK                            R31 K10 ["Frame"]
      207 NEWTABLE                         R32 2 0
      209 SETTABLEKS                       R24 R32 K29 ["Visible"]
      211 GETUPVAL                         R33 0
      212 GETTABLEKS                       R33 R33 K9 ["Tag"]
      214 LOADK                            R34 K30 ["Role-Surface100 X-FadeRight"]
      215 SETTABLE                         R34 R32 R33
      216 CALL                             R30 2 1
      217 SETTABLEKS                       R30 R29 K19 ["LeftGradient"]
      219 GETUPVAL                         R30 0
      220 GETTABLEKS                       R30 R30 K28 ["createElement"]
      222 LOADK                            R31 K10 ["Frame"]
      223 NEWTABLE                         R32 1 0
      225 GETUPVAL                         R33 0
      226 GETTABLEKS                       R33 R33 K9 ["Tag"]
      228 LOADK                            R34 K31 ["Role-Surface100 X-FadeLeft"]
      229 SETTABLE                         R34 R32 R33
      230 CALL                             R30 2 1
      231 SETTABLEKS                       R30 R29 K20 ["RightGradient"]
      233 CALL                             R26 3 -1
      234 CLOSEUPVALS                      R18
      235 RETURN                           R26 -1
      236 CLOSEUPVALS                      R18
      237 RETURN                           R23 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"Items"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["Items"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 DUPTABLE                         R3 K1 [{"Items"}]
        4 GETUPVAL                         R4 3
        5 SETTABLEKS                       R4 R3 K0 ["Items"]
        7 CALL                             R1 2 -1
        8 CALL                             R0 -1 0
        9 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Controls"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R0
        8 CAPTURE                          VAL R1
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 3
       11 NEWCLOSURE                       R5 P1
       12 CAPTURE                          VAL R3
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R1
       16 NEWTABLE                         R6 0 2
       18 MOVE                             R7 R1
       19 GETTABLEKS                       R8 R0 K1 ["HideLabels"]
       21 SETLIST                          R6 R7 2 [1]
       23 CALL                             R4 2 0
       24 GETUPVAL                         R4 4
       25 GETTABLEKS                       R4 R4 K2 ["createElement"]
       27 GETUPVAL                         R5 5
       28 MOVE                             R6 R2
       29 CALL                             R4 2 1
       30 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K9 [game]
       16 LOADK                            R4 K10 ["DebugRibbonControlWarnings"]
       17 LOADB                            R5 0
       18 NAMECALL                         R2 R2 K11 ["DefineFastFlag"]
       20 CALL                             R2 3 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K12 ["Src"]
       25 GETTABLEKS                       R4 R4 K13 ["SharedFlags"]
       27 GETTABLEKS                       R4 R4 K14 ["getFFlagRibbonEnableKeyboardNavigation"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R1 K15 ["createElement"]
       32 GETTABLEKS                       R5 R1 K16 ["useBinding"]
       34 GETTABLEKS                       R6 R1 K17 ["useCallback"]
       36 GETTABLEKS                       R7 R1 K18 ["useEffect"]
       38 GETTABLEKS                       R8 R1 K19 ["useRef"]
       40 GETTABLEKS                       R9 R1 K20 ["useState"]
       42 GETIMPORT                        R10 K5 [require]
       44 GETTABLEKS                       R11 R0 K6 ["Packages"]
       46 GETTABLEKS                       R11 R11 K21 ["Framework"]
       48 CALL                             R10 1 1
       49 GETTABLEKS                       R11 R10 K22 ["Styling"]
       51 GETTABLEKS                       R12 R11 K23 ["joinTags"]
       53 GETIMPORT                        R13 K5 [require]
       55 GETTABLEKS                       R14 R0 K6 ["Packages"]
       57 GETTABLEKS                       R14 R14 K24 ["Dash"]
       59 CALL                             R13 1 1
       60 GETTABLEKS                       R14 R13 K25 ["collect"]
       62 GETTABLEKS                       R15 R13 K26 ["join"]
       64 GETIMPORT                        R16 K5 [require]
       66 GETTABLEKS                       R17 R0 K12 ["Src"]
       68 GETTABLEKS                       R17 R17 K27 ["Util"]
       70 GETTABLEKS                       R17 R17 K28 ["isControlEnabledFromFlags"]
       72 CALL                             R16 1 1
       73 GETTABLEKS                       R17 R10 K27 ["Util"]
       75 GETTABLEKS                       R17 R17 K29 ["counter"]
       77 GETIMPORT                        R18 K5 [require]
       79 GETTABLEKS                       R19 R0 K12 ["Src"]
       81 GETTABLEKS                       R19 R19 K30 ["Types"]
       83 CALL                             R18 1 1
       84 GETIMPORT                        R19 K5 [require]
       86 GETTABLEKS                       R20 R0 K12 ["Src"]
       88 GETTABLEKS                       R20 R20 K31 ["Components"]
       90 GETTABLEKS                       R20 R20 K32 ["ControlsView"]
       92 GETTABLEKS                       R20 R20 K33 ["ControlProps"]
       94 CALL                             R19 1 1
       95 GETIMPORT                        R20 K5 [require]
       97 GETTABLEKS                       R21 R0 K6 ["Packages"]
       99 GETTABLEKS                       R21 R21 K34 ["StudioFoundation"]
      101 CALL                             R20 1 1
      102 GETTABLEKS                       R21 R20 K27 ["Util"]
      104 GETTABLEKS                       R21 R21 K35 ["StudioUri"]
      106 GETIMPORT                        R22 K5 [require]
      108 GETTABLEKS                       R23 R0 K12 ["Src"]
      110 GETTABLEKS                       R23 R23 K36 ["Contexts"]
      112 GETTABLEKS                       R23 R23 K37 ["TeamTestsActionsContext"]
      114 CALL                             R22 1 1
      115 GETIMPORT                        R23 K5 [require]
      117 GETTABLEKS                       R24 R0 K12 ["Src"]
      119 GETTABLEKS                       R24 R24 K38 ["Hooks"]
      121 GETTABLEKS                       R24 R24 K39 ["useControls"]
      123 CALL                             R23 1 1
      124 GETIMPORT                        R24 K5 [require]
      126 GETTABLEKS                       R25 R0 K12 ["Src"]
      128 GETTABLEKS                       R25 R25 K38 ["Hooks"]
      130 GETTABLEKS                       R25 R25 K40 ["useMenu"]
      132 CALL                             R24 1 1
      133 GETIMPORT                        R25 K5 [require]
      135 GETTABLEKS                       R26 R0 K12 ["Src"]
      137 GETTABLEKS                       R26 R26 K13 ["SharedFlags"]
      139 GETTABLEKS                       R26 R26 K41 ["getFFlagRibbonDropdownMinWidth"]
      141 CALL                             R25 1 1
      142 GETIMPORT                        R26 K5 [require]
      144 GETTABLEKS                       R27 R0 K12 ["Src"]
      146 GETTABLEKS                       R27 R27 K13 ["SharedFlags"]
      148 GETTABLEKS                       R27 R27 K42 ["getFFlagRibbonMenuInMenuTooltips"]
      150 CALL                             R26 1 1
      151 GETIMPORT                        R27 K5 [require]
      153 GETTABLEKS                       R28 R0 K12 ["Src"]
      155 GETTABLEKS                       R28 R28 K13 ["SharedFlags"]
      157 GETTABLEKS                       R28 R28 K43 ["getFeatureStudioStandaloneTeamTestSessions"]
      159 CALL                             R27 1 1
      160 GETTABLEKS                       R28 R21 K44 ["fromSetting"]
      162 LOADK                            R29 K45 ["RunTools"]
      163 LOADK                            R30 K46 ["TestMode"]
      164 CALL                             R28 2 1
      165 GETTABLEKS                       R29 R21 K47 ["fromAction"]
      167 LOADK                            R30 K45 ["RunTools"]
      168 LOADK                            R31 K48 ["LaunchTestMode"]
      169 CALL                             R29 2 1
      170 DUPCLOSURE                       R30 K49 [PROTO_0]
      171 CAPTURE                          VAL R21
      172 CAPTURE                          VAL R28
      173 NEWTABLE                         R31 0 0
      175 GETIMPORT                        R32 K5 [require]
      177 GETTABLEKS                       R33 R0 K12 ["Src"]
      179 GETTABLEKS                       R33 R33 K31 ["Components"]
      181 GETTABLEKS                       R33 R33 K50 ["SocialPresence"]
      183 GETTABLEKS                       R33 R33 K51 ["CollaboratorRibbon"]
      185 CALL                             R32 1 1
      186 SETTABLEKS                       R32 R31 K51 ["CollaboratorRibbon"]
      188 GETIMPORT                        R33 K5 [require]
      190 GETTABLEKS                       R34 R0 K12 ["Src"]
      192 GETTABLEKS                       R34 R34 K31 ["Components"]
      194 GETTABLEKS                       R34 R34 K52 ["UpdateStatus"]
      196 CALL                             R33 1 1
      197 SETTABLEKS                       R33 R31 K52 ["UpdateStatus"]
      199 NEWTABLE                         R34 0 3
      201 LOADK                            R35 K53 ["Row"]
      202 LOADK                            R36 K54 ["Column"]
      203 LOADK                            R37 K55 ["Separator"]
      204 SETLIST                          R34 R35 3 [1]
      206 GETIMPORT                        R35 K5 [require]
      208 GETIMPORT                        R36 K1 [script]
      210 GETTABLEKS                       R36 R36 K56 ["Renderers"]
      212 CALL                             R35 1 1
      213 GETIMPORT                        R36 K5 [require]
      215 GETIMPORT                        R37 K1 [script]
      217 GETTABLEKS                       R37 R37 K56 ["Renderers"]
      219 GETTABLEKS                       R37 R37 K57 ["PlaytestModeControl"]
      221 CALL                             R36 1 1
      222 LOADNIL                          R37
      223 GETTABLEKS                       R38 R1 K58 ["memo"]
      225 NEWCLOSURE                       R39 P1
      226 CAPTURE                          VAL R1
      227 CAPTURE                          VAL R22
      228 CAPTURE                          VAL R17
      229 CAPTURE                          VAL R8
      230 CAPTURE                          VAL R24
      231 CAPTURE                          REF R37
      232 CAPTURE                          VAL R6
      233 CAPTURE                          VAL R25
      234 CAPTURE                          VAL R2
      235 CAPTURE                          VAL R7
      236 CAPTURE                          VAL R27
      237 CAPTURE                          VAL R21
      238 CAPTURE                          VAL R29
      239 CAPTURE                          VAL R14
      240 CAPTURE                          VAL R16
      241 CAPTURE                          VAL R31
      242 CAPTURE                          VAL R4
      243 CAPTURE                          VAL R34
      244 CAPTURE                          VAL R28
      245 CAPTURE                          VAL R36
      246 CAPTURE                          VAL R35
      247 CAPTURE                          VAL R26
      248 CAPTURE                          VAL R12
      249 CAPTURE                          VAL R5
      250 CAPTURE                          VAL R3
      251 CALL                             R38 1 1
      252 DUPCLOSURE                       R37 K59 [PROTO_15]
      253 CAPTURE                          VAL R23
      254 CAPTURE                          VAL R9
      255 CAPTURE                          VAL R15
      256 CAPTURE                          VAL R7
      257 CAPTURE                          VAL R1
      258 CAPTURE                          VAL R38
      259 CLOSEUPVALS                      R37
      260 RETURN                           R37 1
