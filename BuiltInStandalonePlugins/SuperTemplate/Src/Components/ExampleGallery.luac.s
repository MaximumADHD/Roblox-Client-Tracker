PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K4 [{["tag"] = "size-full-0", ["Size"]}]
        5 GETIMPORT                        R3 K7 [UDim2.new]
        7 LOADN                            R4 1
        8 LOADN                            R5 0
        9 LOADN                            R6 0
       10 LOADN                            R7 120
       11 CALL                             R3 4 1
       12 SETTABLEKS                       R3 R2 K3 ["Size"]
       14 DUPTABLE                         R3 K9 [{"BasicExample"}]
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K0 ["createElement"]
       18 GETUPVAL                         R5 2
       19 DUPTABLE                         R6 K12 [{["showContent"] = True}]
       20 CALL                             R4 2 1
       21 SETTABLEKS                       R4 R3 K8 ["BasicExample"]
       23 CALL                             R0 3 -1
       24 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Provider"]
        6 NEWTABLE                         R2 0 0
        8 DUPTABLE                         R3 K3 [{"ContextExample"}]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K0 ["createElement"]
       12 GETUPVAL                         R5 2
       13 CALL                             R4 1 1
       14 SETTABLEKS                       R4 R3 K2 ["ContextExample"]
       16 CALL                             R0 3 -1
       17 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K5 [{["tag"] = "col gap-small size-full-0 auto-y padding-medium radius-medium bg-surface-100 stroke-default", ["LayoutOrder"], ["testId"]}]
        5 GETTABLEKS                       R4 R0 K3 ["LayoutOrder"]
        7 SETTABLEKS                       R4 R3 K3 ["LayoutOrder"]
        9 LOADK                            R4 K6 ["--example-gallery-%*"]
       10 GETTABLEKS                       R6 R0 K7 ["example"]
       12 GETTABLEKS                       R6 R6 K8 ["name"]
       14 NAMECALL                         R4 R4 K9 ["format"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K4 ["testId"]
       19 DUPTABLE                         R4 K13 [{"Name", "Description", "Example"}]
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K0 ["createElement"]
       23 GETUPVAL                         R6 2
       24 DUPTABLE                         R7 K17 [{["Text"], ["tag"] = "auto-xy text-title-medium content-emphasis", ["LayoutOrder"] = 1}]
       25 GETTABLEKS                       R8 R0 K7 ["example"]
       27 GETTABLEKS                       R8 R8 K8 ["name"]
       29 SETTABLEKS                       R8 R7 K14 ["Text"]
       31 CALL                             R5 2 1
       32 SETTABLEKS                       R5 R4 K10 ["Name"]
       34 GETUPVAL                         R5 0
       35 GETTABLEKS                       R5 R5 K0 ["createElement"]
       37 GETUPVAL                         R6 2
       38 DUPTABLE                         R7 K20 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["LayoutOrder"] = 2}]
       39 GETTABLEKS                       R8 R0 K7 ["example"]
       41 GETTABLEKS                       R8 R8 K21 ["description"]
       43 SETTABLEKS                       R8 R7 K14 ["Text"]
       45 CALL                             R5 2 1
       46 SETTABLEKS                       R5 R4 K11 ["Description"]
       48 GETUPVAL                         R5 0
       49 GETTABLEKS                       R5 R5 K0 ["createElement"]
       51 GETUPVAL                         R6 1
       52 DUPTABLE                         R7 K24 [{["tag"] = "size-full-0 auto-y", ["LayoutOrder"] = 3}]
       53 DUPTABLE                         R8 K25 [{"Example"}]
       54 GETTABLEKS                       R9 R0 K7 ["example"]
       56 GETTABLEKS                       R9 R9 K26 ["render"]
       58 CALL                             R9 0 1
       59 SETTABLEKS                       R9 R8 K12 ["Example"]
       61 CALL                             R5 3 1
       62 SETTABLEKS                       R5 R4 K12 ["Example"]
       64 CALL                             R1 3 -1
       65 RETURN                           R1 -1

PROTO_10:
        0 DUPTABLE                         R0 K1 [{"Header"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["createElement"]
        4 GETUPVAL                         R2 1
        5 DUPTABLE                         R3 K7 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"] = 0}]
        6 DUPTABLE                         R4 K10 [{"Title", "Subtitle"}]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K2 ["createElement"]
       10 GETUPVAL                         R6 2
       11 DUPTABLE                         R7 K15 [{["Text"] = "SuperTemplate examples", ["tag"] = "auto-xy text-title-large content-emphasis", ["LayoutOrder"] = 1}]
       12 CALL                             R5 2 1
       13 SETTABLEKS                       R5 R4 K8 ["Title"]
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K2 ["createElement"]
       18 GETUPVAL                         R6 2
       19 DUPTABLE                         R7 K19 [{["Text"] = "Each card is an example component from src/Components, with a test next to it. They're here to copy from. Delete them once your plugin has its own components.", ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["LayoutOrder"] = 2}]
       20 CALL                             R5 2 1
       21 SETTABLEKS                       R5 R4 K9 ["Subtitle"]
       23 CALL                             R1 3 1
       24 SETTABLEKS                       R1 R0 K0 ["Header"]
       26 GETUPVAL                         R1 3
       27 LOADNIL                          R2
       28 LOADNIL                          R3
       29 FORGPREP                         R1
       30 GETTABLEKS                       R6 R5 K20 ["name"]
       32 GETUPVAL                         R7 0
       33 GETTABLEKS                       R7 R7 K2 ["createElement"]
       35 GETUPVAL                         R8 4
       36 DUPTABLE                         R9 K22 [{"example", "LayoutOrder"}]
       37 SETTABLEKS                       R5 R9 K21 ["example"]
       39 SETTABLEKS                       R4 R9 K5 ["LayoutOrder"]
       41 CALL                             R7 2 1
       42 SETTABLE                         R7 R0 R6
       43 FORGLOOP                         R1 2 ; [-14]
       45 GETUPVAL                         R1 0
       46 GETTABLEKS                       R1 R1 K2 ["createElement"]
       48 GETUPVAL                         R2 5
       49 DUPTABLE                         R3 K27 [{["tag"] = "size-full-full bg-surface-0", ["scroll"], ["testId"] = "--example-gallery"}]
       50 DUPTABLE                         R4 K31 [{"AutomaticCanvasSize", "CanvasSize", "ScrollingDirection"}]
       51 GETIMPORT                        R5 K35 [Enum.AutomaticSize.Y]
       53 SETTABLEKS                       R5 R4 K28 ["AutomaticCanvasSize"]
       55 GETIMPORT                        R5 K38 [UDim2.new]
       57 CALL                             R5 0 1
       58 SETTABLEKS                       R5 R4 K29 ["CanvasSize"]
       60 GETIMPORT                        R5 K39 [Enum.ScrollingDirection.Y]
       62 SETTABLEKS                       R5 R4 K30 ["ScrollingDirection"]
       64 SETTABLEKS                       R4 R3 K24 ["scroll"]
       66 DUPTABLE                         R4 K41 [{"Content"}]
       67 GETUPVAL                         R5 0
       68 GETTABLEKS                       R5 R5 K2 ["createElement"]
       70 GETUPVAL                         R6 1
       71 DUPTABLE                         R7 K43 [{["tag"] = "col gap-large size-full-0 auto-y padding-large"}]
       72 MOVE                             R8 R0
       73 CALL                             R5 3 1
       74 SETTABLEKS                       R5 R4 K40 ["Content"]
       76 CALL                             R1 3 -1
       77 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["ScrollView"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETTABLEKS                       R7 R0 K12 ["Src"]
       31 GETTABLEKS                       R7 R7 K13 ["Components"]
       33 GETTABLEKS                       R7 R7 K14 ["BasicExample_Foundation"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K12 ["Src"]
       40 GETTABLEKS                       R8 R8 K13 ["Components"]
       42 GETTABLEKS                       R8 R8 K15 ["ContextExample"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K5 [require]
       47 GETTABLEKS                       R9 R0 K12 ["Src"]
       49 GETTABLEKS                       R9 R9 K13 ["Components"]
       51 GETTABLEKS                       R9 R9 K15 ["ContextExample"]
       53 GETTABLEKS                       R9 R9 K16 ["ContextExampleContext"]
       55 CALL                             R8 1 1
       56 GETIMPORT                        R9 K5 [require]
       58 GETTABLEKS                       R10 R0 K12 ["Src"]
       60 GETTABLEKS                       R10 R10 K13 ["Components"]
       62 GETTABLEKS                       R10 R10 K17 ["CounterExample"]
       64 CALL                             R9 1 1
       65 GETIMPORT                        R10 K5 [require]
       67 GETTABLEKS                       R11 R0 K12 ["Src"]
       69 GETTABLEKS                       R11 R11 K13 ["Components"]
       71 GETTABLEKS                       R11 R11 K18 ["FlagExample"]
       73 CALL                             R10 1 1
       74 GETIMPORT                        R11 K5 [require]
       76 GETTABLEKS                       R12 R0 K12 ["Src"]
       78 GETTABLEKS                       R12 R12 K13 ["Components"]
       80 GETTABLEKS                       R12 R12 K19 ["PopoverExample"]
       82 CALL                             R11 1 1
       83 GETIMPORT                        R12 K5 [require]
       85 GETTABLEKS                       R13 R0 K12 ["Src"]
       87 GETTABLEKS                       R13 R13 K13 ["Components"]
       89 GETTABLEKS                       R13 R13 K20 ["SettingsExample"]
       91 CALL                             R12 1 1
       92 GETIMPORT                        R13 K5 [require]
       94 GETTABLEKS                       R14 R0 K12 ["Src"]
       96 GETTABLEKS                       R14 R14 K13 ["Components"]
       98 GETTABLEKS                       R14 R14 K21 ["TelemetryExample"]
      100 CALL                             R13 1 1
      101 GETIMPORT                        R14 K5 [require]
      103 GETTABLEKS                       R15 R0 K12 ["Src"]
      105 GETTABLEKS                       R15 R15 K13 ["Components"]
      107 GETTABLEKS                       R15 R15 K22 ["ThemeExample"]
      109 CALL                             R14 1 1
      110 GETIMPORT                        R15 K5 [require]
      112 GETTABLEKS                       R16 R0 K12 ["Src"]
      114 GETTABLEKS                       R16 R16 K13 ["Components"]
      116 GETTABLEKS                       R16 R16 K23 ["TodoListExample"]
      118 CALL                             R15 1 1
      119 NEWTABLE                         R16 0 9
      121 DUPTABLE                         R17 K28 [{["name"] = "BasicExample_Foundation", ["description"] = "A component styled with ✨Foundation✨ tags and localized text", ["render"]}]
      122 DUPCLOSURE                       R18 K29 [PROTO_0]
      123 CAPTURE                          VAL R1
      124 CAPTURE                          VAL R3
      125 CAPTURE                          VAL R6
      126 SETTABLEKS                       R18 R17 K27 ["render"]
      128 DUPTABLE                         R18 K31 [{["name"] = "CounterExample", ["description"] = "State with useState, and a Button", ["render"]}]
      129 DUPCLOSURE                       R19 K32 [PROTO_1]
      130 CAPTURE                          VAL R1
      131 CAPTURE                          VAL R9
      132 SETTABLEKS                       R19 R18 K27 ["render"]
      134 DUPTABLE                         R19 K34 [{["name"] = "ContextExample", ["description"] = "Creating a React context, and mocking it in tests", ["render"]}]
      135 DUPCLOSURE                       R20 K35 [PROTO_2]
      136 CAPTURE                          VAL R1
      137 CAPTURE                          VAL R8
      138 CAPTURE                          VAL R7
      139 SETTABLEKS                       R20 R19 K27 ["render"]
      141 DUPTABLE                         R20 K37 [{["name"] = "PopoverExample", ["description"] = "✨Foundation✨'s Popover, Menu and Tooltip", ["render"]}]
      142 DUPCLOSURE                       R21 K38 [PROTO_3]
      143 CAPTURE                          VAL R1
      144 CAPTURE                          VAL R11
      145 SETTABLEKS                       R21 R20 K27 ["render"]
      147 DUPTABLE                         R21 K40 [{["name"] = "SettingsExample", ["description"] = "A setting saved across Studio sessions, with usePluginSetting", ["render"]}]
      148 DUPCLOSURE                       R22 K41 [PROTO_4]
      149 CAPTURE                          VAL R1
      150 CAPTURE                          VAL R12
      151 SETTABLEKS                       R22 R21 K27 ["render"]
      153 DUPTABLE                         R22 K43 [{["name"] = "ThemeExample", ["description"] = "Following Studio's light and dark themes", ["render"]}]
      154 DUPCLOSURE                       R23 K44 [PROTO_5]
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R14
      157 SETTABLEKS                       R23 R22 K27 ["render"]
      159 DUPTABLE                         R23 K46 [{["name"] = "TodoListExample", ["description"] = "Splitting a component into a View, a ViewModel and a container", ["render"]}]
      160 DUPCLOSURE                       R24 K47 [PROTO_6]
      161 CAPTURE                          VAL R1
      162 CAPTURE                          VAL R15
      163 SETTABLEKS                       R24 R23 K27 ["render"]
      165 DUPTABLE                         R24 K49 [{["name"] = "FlagExample", ["description"] = "Putting a new feature behind a flag (FFlagSuperTemplateExampleFeature), and testing both flag states", ["render"]}]
      166 DUPCLOSURE                       R25 K50 [PROTO_7]
      167 CAPTURE                          VAL R1
      168 CAPTURE                          VAL R10
      169 SETTABLEKS                       R25 R24 K27 ["render"]
      171 DUPTABLE                         R25 K52 [{["name"] = "TelemetryExample", ["description"] = "Logging an event with TelemetryService, and testing it with a mock", ["render"]}]
      172 DUPCLOSURE                       R26 K53 [PROTO_8]
      173 CAPTURE                          VAL R1
      174 CAPTURE                          VAL R13
      175 SETTABLEKS                       R26 R25 K27 ["render"]
      177 SETLIST                          R16 R17 9 [1]
      179 DUPCLOSURE                       R17 K54 [PROTO_9]
      180 CAPTURE                          VAL R1
      181 CAPTURE                          VAL R3
      182 CAPTURE                          VAL R4
      183 DUPCLOSURE                       R18 K55 [PROTO_10]
      184 CAPTURE                          VAL R1
      185 CAPTURE                          VAL R3
      186 CAPTURE                          VAL R4
      187 CAPTURE                          VAL R16
      188 CAPTURE                          VAL R17
      189 CAPTURE                          VAL R5
      190 RETURN                           R18 1
