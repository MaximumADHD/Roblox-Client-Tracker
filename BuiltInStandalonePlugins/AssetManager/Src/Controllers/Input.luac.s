PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["_handleBrowserArrowInput"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Drag entered Asset Manager"]
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 1
        5 SETTABLEKS                       R2 R1 K1 ["_dragging"]
        7 GETUPVAL                         R1 1
        8 LOADB                            R2 1
        9 SETTABLEKS                       R2 R1 K2 ["_isDragInGui"]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["OnDragMove"]
       14 GETUPVAL                         R3 1
       15 NAMECALL                         R3 R3 K4 ["getMousePosition"]
       17 CALL                             R3 1 -1
       18 NAMECALL                         R1 R1 K5 ["Fire"]
       20 CALL                             R1 -1 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Drag left Asset Manager"]
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 0
        5 SETTABLEKS                       R2 R1 K1 ["_dragging"]
        7 GETUPVAL                         R1 1
        8 LOADB                            R2 0
        9 SETTABLEKS                       R2 R1 K2 ["_isDragInGui"]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["OnDragMove"]
       14 GETUPVAL                         R3 1
       15 NAMECALL                         R3 R3 K4 ["getMousePosition"]
       17 CALL                             R3 1 -1
       18 NAMECALL                         R1 R1 K5 ["Fire"]
       20 CALL                             R1 -1 0
       21 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_dragging"]
        3 JUMPIF                           R1 ; [+4]
        4 GETUPVAL                         R1 1
        5 LOADK                            R2 K1 ["Drag dropped on Asset Manager but did not come from Asset Manager"]
        6 CALL                             R1 1 0
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["_pressedKeys"]
       11 GETIMPORT                        R2 K6 [Enum.KeyCode.MouseLeftButton]
       13 LOADNIL                          R3
       14 SETTABLE                         R3 R1 R2
       15 GETUPVAL                         R1 0
       16 GETIMPORT                        R2 K9 [Vector2.new]
       18 CALL                             R2 0 1
       19 SETTABLEKS                       R2 R1 K10 ["_lastClickMousePosition"]
       21 GETUPVAL                         R1 0
       22 LOADB                            R2 0
       23 SETTABLEKS                       R2 R1 K0 ["_dragging"]
       25 GETUPVAL                         R1 0
       26 GETTABLEKS                       R1 R1 K11 ["OnDrop"]
       28 GETUPVAL                         R3 0
       29 NAMECALL                         R3 R3 K12 ["getMousePosition"]
       31 CALL                             R3 1 -1
       32 NAMECALL                         R1 R1 K13 ["Fire"]
       34 CALL                             R1 -1 0
       35 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnMouseMove"]
        3 LOADNIL                          R2
        4 NAMECALL                         R0 R0 K1 ["Fire"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_widgetRegistered"]
        3 JUMPIF                           R1 ; [+8]
        4 GETUPVAL                         R1 1
        5 LOADK                            R2 K1 ["Widget not registered, registering now..."]
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 0
        8 MOVE                             R3 R0
        9 NAMECALL                         R1 R1 K2 ["_registerWidgetAsync"]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_6:
        0 DUPTABLE                         R2 K32 [{[1], ["_pluginController"], ["_layoutController"], ["_itemsController"], ["_searchController"], ["_explorerController"], ["_pressedKeys"], ["_keyHoldDetector"], ["_lastClickMousePosition"], ["_lastZone"] = , ["_dragging"] = False, ["_dragInfo"] = , ["_isDragInGui"] = True, ["_invalidDragHoverPosition"] = , ["_mouseTrackerInstance"] = , ["_doubleClickDetector"], ["_doubleClickQueued"] = False, ["_resolvingDoubleClick"] = False, ["isDoubleClick"] = False, ["clickDelay"] = 0.2, ["_connections"], ["_threads"], ["_widgetRegistered"] = False, ["OnDrag"], ["OnDrop"], ["OnDragMove"], ["OnEnterViewport"], ["OnMouseMove"]}]
        1 SETTABLEKS                       R1 R2 K0 ["_isMock"]
        3 GETTABLEKS                       R3 R0 K33 ["PluginController"]
        5 SETTABLEKS                       R3 R2 K1 ["_pluginController"]
        7 GETTABLEKS                       R3 R0 K34 ["LayoutController"]
        9 SETTABLEKS                       R3 R2 K2 ["_layoutController"]
       11 GETTABLEKS                       R3 R0 K35 ["ItemsController"]
       13 SETTABLEKS                       R3 R2 K3 ["_itemsController"]
       15 GETTABLEKS                       R3 R0 K36 ["SearchController"]
       17 SETTABLEKS                       R3 R2 K4 ["_searchController"]
       19 GETTABLEKS                       R3 R0 K37 ["ExplorerController"]
       21 SETTABLEKS                       R3 R2 K5 ["_explorerController"]
       23 NEWTABLE                         R3 0 0
       25 SETTABLEKS                       R3 R2 K6 ["_pressedKeys"]
       27 GETUPVAL                         R3 0
       28 GETTABLEKS                       R3 R3 K38 ["new"]
       30 CALL                             R3 0 1
       31 SETTABLEKS                       R3 R2 K7 ["_keyHoldDetector"]
       33 GETIMPORT                        R3 K40 [Vector2.new]
       35 CALL                             R3 0 1
       36 SETTABLEKS                       R3 R2 K8 ["_lastClickMousePosition"]
       38 GETUPVAL                         R3 1
       39 GETTABLEKS                       R3 R3 K38 ["new"]
       41 CALL                             R3 0 1
       42 SETTABLEKS                       R3 R2 K18 ["_doubleClickDetector"]
       44 NEWTABLE                         R3 0 0
       46 SETTABLEKS                       R3 R2 K24 ["_connections"]
       48 NEWTABLE                         R3 0 0
       50 SETTABLEKS                       R3 R2 K25 ["_threads"]
       52 GETUPVAL                         R3 2
       53 GETTABLEKS                       R3 R3 K38 ["new"]
       55 CALL                             R3 0 1
       56 SETTABLEKS                       R3 R2 K27 ["OnDrag"]
       58 GETUPVAL                         R3 2
       59 GETTABLEKS                       R3 R3 K38 ["new"]
       61 CALL                             R3 0 1
       62 SETTABLEKS                       R3 R2 K28 ["OnDrop"]
       64 GETUPVAL                         R3 2
       65 GETTABLEKS                       R3 R3 K38 ["new"]
       67 CALL                             R3 0 1
       68 SETTABLEKS                       R3 R2 K29 ["OnDragMove"]
       70 GETUPVAL                         R3 2
       71 GETTABLEKS                       R3 R3 K38 ["new"]
       73 CALL                             R3 0 1
       74 SETTABLEKS                       R3 R2 K30 ["OnEnterViewport"]
       76 GETUPVAL                         R3 2
       77 GETTABLEKS                       R3 R3 K38 ["new"]
       79 CALL                             R3 0 1
       80 SETTABLEKS                       R3 R2 K31 ["OnMouseMove"]
       82 GETUPVAL                         R5 3
       83 FASTCALL2                        SETMETATABLE R2 R5 ; [+4]
       85 MOVE                             R4 R2
       86 GETIMPORT                        R3 K42 [setmetatable]
       88 CALL                             R3 2 0
       89 GETTABLEKS                       R3 R2 K7 ["_keyHoldDetector"]
       91 NEWCLOSURE                       R5 P0
       92 CAPTURE                          VAL R2
       93 NAMECALL                         R3 R3 K43 ["setCallback"]
       95 CALL                             R3 2 0
       96 GETTABLEKS                       R3 R2 K2 ["_layoutController"]
       98 NAMECALL                         R3 R3 K44 ["getPluginGui"]
      100 CALL                             R3 1 1
      101 GETTABLEKS                       R5 R2 K24 ["_connections"]
      103 GETTABLEKS                       R6 R3 K45 ["PluginDragEntered"]
      105 NEWCLOSURE                       R8 P1
      106 CAPTURE                          UPVAL U4
      107 CAPTURE                          VAL R2
      108 NAMECALL                         R6 R6 K46 ["Connect"]
      110 CALL                             R6 2 -1
      111 FASTCALL                         TABLE_INSERT ; [+2]
      112 GETIMPORT                        R4 K49 [table.insert]
      114 CALL                             R4 -1 0
      115 GETTABLEKS                       R5 R2 K24 ["_connections"]
      117 GETTABLEKS                       R6 R3 K50 ["PluginDragLeft"]
      119 NEWCLOSURE                       R8 P2
      120 CAPTURE                          UPVAL U4
      121 CAPTURE                          VAL R2
      122 NAMECALL                         R6 R6 K46 ["Connect"]
      124 CALL                             R6 2 -1
      125 FASTCALL                         TABLE_INSERT ; [+2]
      126 GETIMPORT                        R4 K49 [table.insert]
      128 CALL                             R4 -1 0
      129 GETTABLEKS                       R5 R2 K24 ["_connections"]
      131 GETTABLEKS                       R6 R3 K51 ["PluginDragDropped"]
      133 NEWCLOSURE                       R8 P3
      134 CAPTURE                          VAL R2
      135 CAPTURE                          UPVAL U4
      136 NAMECALL                         R6 R6 K46 ["Connect"]
      138 CALL                             R6 2 -1
      139 FASTCALL                         TABLE_INSERT ; [+2]
      140 GETIMPORT                        R4 K49 [table.insert]
      142 CALL                             R4 -1 0
      143 GETTABLEKS                       R5 R2 K24 ["_connections"]
      145 GETTABLEKS                       R6 R3 K52 ["WindowFocusReleased"]
      147 NEWCLOSURE                       R8 P4
      148 CAPTURE                          VAL R2
      149 NAMECALL                         R6 R6 K46 ["Connect"]
      151 CALL                             R6 2 -1
      152 FASTCALL                         TABLE_INSERT ; [+2]
      153 GETIMPORT                        R4 K49 [table.insert]
      155 CALL                             R4 -1 0
      156 GETTABLEKS                       R5 R2 K24 ["_connections"]
      158 GETTABLEKS                       R6 R2 K2 ["_layoutController"]
      160 GETTABLEKS                       R6 R6 K53 ["OnPluginFrameSet"]
      162 NEWCLOSURE                       R8 P5
      163 CAPTURE                          VAL R2
      164 CAPTURE                          UPVAL U4
      165 NAMECALL                         R6 R6 K46 ["Connect"]
      167 CALL                             R6 2 -1
      168 FASTCALL                         TABLE_INSERT ; [+2]
      169 GETIMPORT                        R4 K49 [table.insert]
      171 CALL                             R4 -1 0
      172 NAMECALL                         R4 R2 K54 ["_registerMouseTrackerAsync"]
      174 CALL                             R4 1 0
      175 NAMECALL                         R4 R2 K55 ["_connectViewportDragEvents"]
      177 CALL                             R4 1 0
      178 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 MOVE                             R2 R0
        4 LOADB                            R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["_keyHoldDetector"]
        2 NAMECALL                         R1 R1 K1 ["destroy"]
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R2 R0 K2 ["_connections"]
        8 CALL                             R1 1 0
        9 GETTABLEKS                       R1 R0 K3 ["_threads"]
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 FORGPREP                         R1
       14 GETIMPORT                        R6 K6 [task.cancel]
       16 MOVE                             R7 R5
       17 CALL                             R6 1 0
       18 FORGLOOP                         R1 2 ; [-5]
       20 GETTABLEKS                       R1 R0 K7 ["_mouseTrackerInstance"]
       22 JUMPIFEQKNIL                     R1 ; [+6]
       24 GETTABLEKS                       R1 R0 K7 ["_mouseTrackerInstance"]
       26 NAMECALL                         R1 R1 K8 ["Destroy"]
       28 CALL                             R1 1 0
       29 NAMECALL                         R1 R0 K9 ["_deregisterWidgetAsync"]
       31 CALL                             R1 1 0
       32 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Drag entered 3D viewport"]
        2 CALL                             R1 1 0
        3 GETTABLEKS                       R1 R0 K1 ["Sender"]
        5 JUMPIFNOTEQKS                    R1 K2 ["AssetManager"] ; [+4]
        7 GETTABLEKS                       R1 R0 K3 ["Data"]
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K4 ["_itemsController"]
       14 NAMECALL                         R1 R1 K5 ["getInsertDataForDrag"]
       16 CALL                             R1 1 1
       17 GETUPVAL                         R2 2
       18 LOADK                            R4 K6 ["StartDragInsertManager"]
       19 DUPTABLE                         R5 K15 [{"Ids", "VersionNumbers", "Types", "Names", "IsPackage", "Creators", "InventoryPublishStates", "Scope"}]
       20 GETTABLEKS                       R6 R1 K7 ["Ids"]
       22 SETTABLEKS                       R6 R5 K7 ["Ids"]
       24 GETTABLEKS                       R6 R1 K8 ["VersionNumbers"]
       26 SETTABLEKS                       R6 R5 K8 ["VersionNumbers"]
       28 GETTABLEKS                       R6 R1 K9 ["Types"]
       30 SETTABLEKS                       R6 R5 K9 ["Types"]
       32 GETTABLEKS                       R6 R1 K10 ["Names"]
       34 SETTABLEKS                       R6 R5 K10 ["Names"]
       36 GETTABLEKS                       R6 R1 K11 ["IsPackage"]
       38 SETTABLEKS                       R6 R5 K11 ["IsPackage"]
       40 GETTABLEKS                       R6 R1 K12 ["Creators"]
       42 SETTABLEKS                       R6 R5 K12 ["Creators"]
       44 GETUPVAL                         R7 3
       45 CALL                             R7 0 1
       46 JUMPIFNOT                        R7 ; [+3]
       47 GETTABLEKS                       R6 R1 K13 ["InventoryPublishStates"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R6
       51 SETTABLEKS                       R6 R5 K13 ["InventoryPublishStates"]
       53 GETUPVAL                         R6 1
       54 GETTABLEKS                       R6 R6 K4 ["_itemsController"]
       56 NAMECALL                         R6 R6 K16 ["getCurrentShownScope"]
       58 CALL                             R6 1 1
       59 SETTABLEKS                       R6 R5 K14 ["Scope"]
       61 NAMECALL                         R2 R2 K17 ["Invoke"]
       63 CALL                             R2 3 0
       64 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["Drag left 3D viewport"]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R2 K1 ["StopDragInsertManager"]
        5 DUPTABLE                         R3 K4 [{["ShouldCancel"] = True}]
        6 NAMECALL                         R0 R0 K5 ["Invoke"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Drag dropped on 3D viewport"]
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["_itemsController"]
        6 LOADK                            R3 K2 ["drag_insert"]
        7 NAMECALL                         R1 R1 K3 ["setAnalyticsInsertAction"]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K1 ["_itemsController"]
       13 NAMECALL                         R1 R1 K4 ["sendInsertToAnalytics"]
       15 CALL                             R1 1 0
       16 GETUPVAL                         R1 2
       17 LOADK                            R3 K5 ["StopDragInsertManager"]
       18 DUPTABLE                         R4 K8 [{["ShouldCancel"] = False}]
       19 NAMECALL                         R1 R1 K9 ["Invoke"]
       21 CALL                             R1 3 0
       22 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["_pluginController"]
        2 NAMECALL                         R1 R1 K1 ["getPlugin"]
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R3 R0 K2 ["_connections"]
        7 GETTABLEKS                       R4 R1 K3 ["ViewportDragEntered"]
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U1
       14 NAMECALL                         R4 R4 K4 ["Connect"]
       16 CALL                             R4 2 -1
       17 FASTCALL                         TABLE_INSERT ; [+2]
       18 GETIMPORT                        R2 K7 [table.insert]
       20 CALL                             R2 -1 0
       21 GETTABLEKS                       R3 R0 K2 ["_connections"]
       23 GETTABLEKS                       R4 R1 K8 ["ViewportDragLeft"]
       25 NEWCLOSURE                       R6 P1
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R1
       28 NAMECALL                         R4 R4 K4 ["Connect"]
       30 CALL                             R4 2 -1
       31 FASTCALL                         TABLE_INSERT ; [+2]
       32 GETIMPORT                        R2 K7 [table.insert]
       34 CALL                             R2 -1 0
       35 GETTABLEKS                       R3 R0 K2 ["_connections"]
       37 GETTABLEKS                       R4 R1 K9 ["ViewportDragDropped"]
       39 NEWCLOSURE                       R6 P2
       40 CAPTURE                          UPVAL U0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R1
       43 NAMECALL                         R4 R4 K4 ["Connect"]
       45 CALL                             R4 2 -1
       46 FASTCALL                         TABLE_INSERT ; [+2]
       47 GETIMPORT                        R2 K7 [table.insert]
       49 CALL                             R2 -1 0
       50 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["_pluginController"]
        2 NAMECALL                         R1 R1 K1 ["getPlugin"]
        4 CALL                             R1 1 -1
        5 RETURN                           R1 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_mouseTrackerInstance"]
        3 LOADK                            R2 K1 ["RBX_MouseHoverEnabled"]
        4 NAMECALL                         R0 R0 K2 ["GetAttribute"]
        6 CALL                             R0 2 1
        7 JUMPIF                           R0 ; [+8]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K3 ["OnMouseMove"]
       11 LOADNIL                          R2
       12 NAMECALL                         R0 R0 K4 ["Fire"]
       14 CALL                             R0 2 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K3 ["OnMouseMove"]
       19 GETUPVAL                         R2 0
       20 NAMECALL                         R2 R2 K5 ["getMousePosition"]
       22 CALL                             R2 1 -1
       23 NAMECALL                         R0 R0 K4 ["Fire"]
       25 CALL                             R0 -1 0
       26 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_updateDrag"]
        3 CALL                             R0 1 0
        4 LOADNIL                          R0
        5 GETUPVAL                         R1 1
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+16]
        8 LOADB                            R1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K1 ["_mouseTrackerInstance"]
       12 LOADK                            R4 K2 ["RBX_MouseHoverEnabled"]
       13 NAMECALL                         R2 R2 K3 ["GetAttribute"]
       15 CALL                             R2 2 1
       16 JUMPIFEQKB                       R2 TRUE ; [+5]
       18 GETUPVAL                         R1 0
       19 NAMECALL                         R1 R1 K4 ["isDragging"]
       21 CALL                             R1 1 1
       22 MOVE                             R0 R1
       23 JUMP                             ; [+7]
       24 GETUPVAL                         R1 0
       25 GETTABLEKS                       R1 R1 K5 ["_layoutController"]
       27 NAMECALL                         R1 R1 K6 ["isPluginGuiFocused"]
       29 CALL                             R1 1 1
       30 MOVE                             R0 R1
       31 JUMPIFNOT                        R0 ; [+10]
       32 GETUPVAL                         R1 0
       33 GETTABLEKS                       R1 R1 K7 ["OnMouseMove"]
       35 GETUPVAL                         R3 0
       36 NAMECALL                         R3 R3 K8 ["getMousePosition"]
       38 CALL                             R3 1 -1
       39 NAMECALL                         R1 R1 K9 ["Fire"]
       41 CALL                             R1 -1 0
       42 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_mouseTrackerInstance"]
        3 LOADK                            R2 K1 ["RBX_LeftMouseButtonDown"]
        4 NAMECALL                         R0 R0 K2 ["GetAttribute"]
        6 CALL                             R0 2 1
        7 JUMPIF                           R0 ; [+11]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K3 ["_pressedKeys"]
       11 GETIMPORT                        R1 K7 [Enum.KeyCode.MouseLeftButton]
       13 LOADNIL                          R2
       14 SETTABLE                         R2 R0 R1
       15 GETUPVAL                         R0 0
       16 LOADB                            R1 1
       17 SETTABLEKS                       R1 R0 K8 ["_isDragInGui"]
       19 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["_pluginController"]
        4 NAMECALL                         R1 R1 K1 ["getPlugin"]
        6 CALL                             R1 1 1
        7 LOADK                            R3 K2 ["MouseTracker"]
        8 NAMECALL                         R1 R1 K3 ["GetPluginComponent"]
       10 CALL                             R1 2 1
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K4 ["GuiUri"]
       14 NAMECALL                         R1 R1 K5 ["RegisterMouseTrackingRelativeToWidgetAsync"]
       16 CALL                             R1 2 1
       17 SETTABLEKS                       R1 R0 K6 ["_mouseTrackerInstance"]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K6 ["_mouseTrackerInstance"]
       22 JUMPIFNOTEQKNIL                  R2 ; [+2]
       24 LOADB                            R1 0 +1
       25 LOADB                            R1 1
       26 FASTCALL2K                       ASSERT R1 K7 ; [+4]
       28 LOADK                            R2 K7 ["Unable to get mouse tracker instance"]
       29 GETIMPORT                        R0 K9 [assert]
       31 CALL                             R0 2 0
       32 GETUPVAL                         R0 0
       33 GETTABLEKS                       R0 R0 K6 ["_mouseTrackerInstance"]
       35 LOADK                            R2 K10 ["RBX_MouseHoverEnabled"]
       36 NAMECALL                         R0 R0 K11 ["GetAttributeChangedSignal"]
       38 CALL                             R0 2 1
       39 NEWCLOSURE                       R2 P0
       40 CAPTURE                          UPVAL U0
       41 NAMECALL                         R0 R0 K12 ["Connect"]
       43 CALL                             R0 2 0
       44 GETUPVAL                         R0 0
       45 GETTABLEKS                       R0 R0 K6 ["_mouseTrackerInstance"]
       47 LOADK                            R2 K13 ["RBX_MousePosition"]
       48 NAMECALL                         R0 R0 K11 ["GetAttributeChangedSignal"]
       50 CALL                             R0 2 1
       51 NEWCLOSURE                       R2 P1
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          UPVAL U2
       54 NAMECALL                         R0 R0 K12 ["Connect"]
       56 CALL                             R0 2 0
       57 GETUPVAL                         R0 0
       58 GETTABLEKS                       R0 R0 K6 ["_mouseTrackerInstance"]
       60 LOADK                            R2 K14 ["RBX_LeftMouseButtonDown"]
       61 NAMECALL                         R0 R0 K11 ["GetAttributeChangedSignal"]
       63 CALL                             R0 2 1
       64 NEWCLOSURE                       R2 P2
       65 CAPTURE                          UPVAL U0
       66 NAMECALL                         R0 R0 K12 ["Connect"]
       68 CALL                             R0 2 0
       69 RETURN                           R0 0

PROTO_18:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R3 R0 K3 ["_threads"]
        9 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       11 MOVE                             R4 R1
       12 GETIMPORT                        R2 K6 [table.insert]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_layoutController"]
        3 NAMECALL                         R0 R0 K1 ["getPluginGui"]
        5 CALL                             R0 1 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["_pluginController"]
        9 NAMECALL                         R1 R1 K3 ["getPlugin"]
       11 CALL                             R1 1 1
       12 LOADK                            R3 K4 ["Widgets"]
       13 NAMECALL                         R1 R1 K5 ["GetPluginComponent"]
       15 CALL                             R1 2 1
       16 NEWTABLE                         R3 0 1
       18 DUPTABLE                         R4 K9 [{"Uri", "Widget", "DEPRECATED_PluginGui"}]
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R5 R5 K10 ["GuiUri"]
       22 SETTABLEKS                       R5 R4 K6 ["Uri"]
       24 GETUPVAL                         R5 2
       25 SETTABLEKS                       R5 R4 K7 ["Widget"]
       27 SETTABLEKS                       R0 R4 K8 ["DEPRECATED_PluginGui"]
       29 SETLIST                          R3 R4 1 [1]
       31 NAMECALL                         R1 R1 K11 ["RegisterAsync"]
       33 CALL                             R1 2 0
       34 RETURN                           R0 0

PROTO_20:
        0 LOADB                            R2 1
        1 SETTABLEKS                       R2 R0 K0 ["_widgetRegistered"]
        3 GETIMPORT                        R2 K3 [task.spawn]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R1
        9 CALL                             R2 1 1
       10 GETTABLEKS                       R4 R0 K4 ["_threads"]
       12 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       14 MOVE                             R5 R2
       15 GETIMPORT                        R3 K7 [table.insert]
       17 CALL                             R3 2 0
       18 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_pluginController"]
        3 NAMECALL                         R0 R0 K1 ["getPlugin"]
        5 CALL                             R0 1 1
        6 LOADK                            R2 K2 ["Widgets"]
        7 NAMECALL                         R0 R0 K3 ["GetPluginComponent"]
        9 CALL                             R0 2 1
       10 NEWTABLE                         R2 0 1
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K4 ["GuiUri"]
       15 SETLIST                          R2 R3 1 [1]
       17 NAMECALL                         R0 R0 K5 ["DeregisterAsync"]
       19 CALL                             R0 2 0
       20 RETURN                           R0 0

PROTO_22:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
        2 GETIMPORT                        R3 K4 [Enum.KeyCode.LeftShift]
        4 GETTABLE                         R1 R2 R3
        5 JUMPIF                           R1 ; [+5]
        6 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
        8 GETIMPORT                        R3 K6 [Enum.KeyCode.RightShift]
       10 GETTABLE                         R1 R2 R3
       11 SETTABLEKS                       R1 R0 K7 ["_heldShift"]
       13 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
       15 GETIMPORT                        R3 K9 [Enum.KeyCode.LeftControl]
       17 GETTABLE                         R1 R2 R3
       18 JUMPIF                           R1 ; [+17]
       19 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
       21 GETIMPORT                        R3 K11 [Enum.KeyCode.RightControl]
       23 GETTABLE                         R1 R2 R3
       24 JUMPIF                           R1 ; [+11]
       25 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
       27 GETIMPORT                        R3 K13 [Enum.KeyCode.LeftMeta]
       29 GETTABLE                         R1 R2 R3
       30 JUMPIF                           R1 ; [+5]
       31 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
       33 GETIMPORT                        R3 K15 [Enum.KeyCode.RightMeta]
       35 GETTABLE                         R1 R2 R3
       36 SETTABLEKS                       R1 R0 K16 ["_heldCtrl"]
       38 RETURN                           R0 0

PROTO_24:
        0 GETTABLEKS                       R1 R0 K0 ["_mouseTrackerInstance"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R1 R0 K0 ["_mouseTrackerInstance"]
        5 LOADK                            R3 K1 ["RBX_MousePosition"]
        6 NAMECALL                         R1 R1 K2 ["GetAttribute"]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1
       10 LOADNIL                          R1
       11 RETURN                           R1 1

PROTO_25:
        0 LOADB                            R2 1
        1 GETIMPORT                        R3 K3 [Enum.KeyCode.Up]
        3 JUMPIFEQ                         R1 R3 ; [+17]
        5 LOADB                            R2 1
        6 GETIMPORT                        R3 K5 [Enum.KeyCode.Down]
        8 JUMPIFEQ                         R1 R3 ; [+12]
       10 LOADB                            R2 1
       11 GETIMPORT                        R3 K7 [Enum.KeyCode.Left]
       13 JUMPIFEQ                         R1 R3 ; [+7]
       15 GETIMPORT                        R3 K9 [Enum.KeyCode.Right]
       17 JUMPIFEQ                         R1 R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 RETURN                           R2 1

PROTO_26:
        0 GETTABLEKS                       R3 R0 K0 ["_layoutController"]
        2 NAMECALL                         R3 R3 K1 ["getBrowserLayout"]
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R3 R3 K2 ["ViewType"]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K2 ["ViewType"]
       10 GETTABLEKS                       R4 R4 K3 ["Grid"]
       12 JUMPIFEQ                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 LOADN                            R3 0
       17 JUMPIFNOT                        R2 ; [+34]
       18 GETIMPORT                        R4 K7 [Enum.KeyCode.Left]
       20 JUMPIFNOTEQ                      R1 R4 ; [+3]
       22 LOADN                            R3 -1
       23 JUMP                             ; [+39]
       24 GETIMPORT                        R4 K9 [Enum.KeyCode.Right]
       26 JUMPIFNOTEQ                      R1 R4 ; [+3]
       28 LOADN                            R3 1
       29 JUMP                             ; [+33]
       30 GETIMPORT                        R4 K11 [Enum.KeyCode.Up]
       32 JUMPIFNOTEQ                      R1 R4 ; [+8]
       34 GETTABLEKS                       R4 R0 K0 ["_layoutController"]
       36 NAMECALL                         R4 R4 K12 ["getGridCellsPerRow"]
       38 CALL                             R4 1 1
       39 MINUS                            R3 R4
       40 JUMP                             ; [+22]
       41 GETIMPORT                        R4 K14 [Enum.KeyCode.Down]
       43 JUMPIFNOTEQ                      R1 R4 ; [+19]
       45 GETTABLEKS                       R4 R0 K0 ["_layoutController"]
       47 NAMECALL                         R4 R4 K12 ["getGridCellsPerRow"]
       49 CALL                             R4 1 1
       50 MOVE                             R3 R4
       51 JUMP                             ; [+11]
       52 GETIMPORT                        R4 K11 [Enum.KeyCode.Up]
       54 JUMPIFNOTEQ                      R1 R4 ; [+3]
       56 LOADN                            R3 -1
       57 JUMP                             ; [+5]
       58 GETIMPORT                        R4 K14 [Enum.KeyCode.Down]
       60 JUMPIFNOTEQ                      R1 R4 ; [+2]
       62 LOADN                            R3 1
       63 GETTABLEKS                       R4 R0 K15 ["_heldShift"]
       65 JUMPIF                           R4 ; [+2]
       66 GETTABLEKS                       R4 R0 K16 ["_heldCtrl"]
       68 GETTABLEKS                       R5 R0 K17 ["_itemsController"]
       70 MOVE                             R7 R4
       71 MOVE                             R8 R3
       72 NAMECALL                         R5 R5 K18 ["moveSelection"]
       74 CALL                             R5 3 0
       75 RETURN                           R0 0

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["_layoutController"]
        2 NAMECALL                         R1 R1 K1 ["getShowDetailsDrawer"]
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+6]
        6 GETTABLEKS                       R1 R0 K0 ["_layoutController"]
        8 NAMECALL                         R1 R1 K2 ["closeDetailsDrawer"]
       10 CALL                             R1 1 0
       11 RETURN                           R0 0
       12 GETIMPORT                        R1 K4 [next]
       14 GETTABLEKS                       R2 R0 K5 ["_itemsController"]
       16 NAMECALL                         R2 R2 K6 ["getSelection"]
       18 CALL                             R2 1 -1
       19 CALL                             R1 -1 1
       20 JUMPIFNOTEQKNIL                  R1 ; [+2]
       22 RETURN                           R0 0
       23 GETTABLEKS                       R1 R0 K0 ["_layoutController"]
       25 NAMECALL                         R1 R1 K7 ["openDetailsDrawer"]
       27 CALL                             R1 1 0
       28 RETURN                           R0 0

PROTO_28:
        0 GETTABLEKS                       R1 R0 K0 ["_layoutController"]
        2 NAMECALL                         R1 R1 K1 ["getShowDetailsDrawer"]
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+2]
        6 LOADB                            R1 0
        7 RETURN                           R1 1
        8 GETTABLEKS                       R1 R0 K2 ["_itemsController"]
       10 NAMECALL                         R1 R1 K3 ["getSingleItemSelected"]
       12 CALL                             R1 1 1
       13 JUMPIFNOT                        R1 ; [+7]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R3 R1 K4 ["AssetType"]
       17 GETTABLEKS                       R4 R1 K5 ["ModerationStatus"]
       19 CALL                             R2 2 1
       20 JUMPIF                           R2 ; [+2]
       21 LOADB                            R2 0
       22 RETURN                           R2 1
       23 GETTABLEKS                       R2 R0 K2 ["_itemsController"]
       25 NAMECALL                         R2 R2 K6 ["getAudioPreviewManager"]
       27 CALL                             R2 1 1
       28 GETTABLEKS                       R4 R1 K7 ["AssetId"]
       30 NAMECALL                         R2 R2 K8 ["togglePlayback"]
       32 CALL                             R2 2 0
       33 LOADB                            R2 1
       34 RETURN                           R2 1

PROTO_29:
        0 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
        2 LOADB                            R3 1
        3 SETTABLE                         R3 R2 R1
        4 NAMECALL                         R2 R0 K1 ["_registerMod"]
        6 CALL                             R2 1 0
        7 GETIMPORT                        R2 K5 [Enum.KeyCode.Tab]
        9 JUMPIFNOTEQ                      R1 R2 ; [+7]
       11 GETTABLEKS                       R2 R0 K6 ["_layoutController"]
       13 NAMECALL                         R2 R2 K7 ["toggleSidebar"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0
       17 LOADB                            R2 1
       18 GETTABLEKS                       R3 R0 K8 ["_lastZone"]
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K9 ["UiZone"]
       23 GETTABLEKS                       R4 R4 K10 ["Browser"]
       25 JUMPIFEQ                         R3 R4 ; [+15]
       27 GETUPVAL                         R2 1
       28 CALL                             R2 0 1
       29 JUMPIFNOT                        R2 ; [+11]
       30 GETTABLEKS                       R3 R0 K8 ["_lastZone"]
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K9 ["UiZone"]
       35 GETTABLEKS                       R4 R4 K11 ["DetailsDrawer"]
       37 JUMPIFEQ                         R3 R4 ; [+2]
       39 LOADB                            R2 0 +1
       40 LOADB                            R2 1
       41 JUMPIFNOT                        R2 ; [+31]
       42 MOVE                             R5 R1
       43 NAMECALL                         R3 R0 K12 ["_isArrowKey"]
       45 CALL                             R3 2 1
       46 JUMPIFNOT                        R3 ; [+11]
       47 MOVE                             R5 R1
       48 NAMECALL                         R3 R0 K13 ["_handleBrowserArrowInput"]
       50 CALL                             R3 2 0
       51 GETTABLEKS                       R3 R0 K14 ["_keyHoldDetector"]
       53 MOVE                             R5 R1
       54 NAMECALL                         R3 R3 K15 ["keyPressed"]
       56 CALL                             R3 2 0
       57 RETURN                           R0 0
       58 GETIMPORT                        R3 K17 [Enum.KeyCode.Space]
       60 JUMPIFNOTEQ                      R1 R3 ; [+33]
       62 GETUPVAL                         R3 1
       63 CALL                             R3 0 1
       64 JUMPIFNOT                        R3 ; [+29]
       65 NAMECALL                         R3 R0 K18 ["_toggleDrawerAudioPlayback"]
       67 CALL                             R3 1 1
       68 JUMPIF                           R3 ; [+25]
       69 NAMECALL                         R3 R0 K19 ["_toggleDetailsDrawer"]
       71 CALL                             R3 1 0
       72 RETURN                           R0 0
       73 GETIMPORT                        R3 K17 [Enum.KeyCode.Space]
       75 JUMPIFNOTEQ                      R1 R3 ; [+18]
       77 GETUPVAL                         R3 1
       78 CALL                             R3 0 1
       79 JUMPIFNOT                        R3 ; [+14]
       80 GETTABLEKS                       R3 R0 K8 ["_lastZone"]
       82 GETUPVAL                         R4 0
       83 GETTABLEKS                       R4 R4 K9 ["UiZone"]
       85 GETTABLEKS                       R4 R4 K20 ["Sidebar"]
       87 JUMPIFNOTEQ                      R3 R4 ; [+6]
       89 GETTABLEKS                       R3 R0 K6 ["_layoutController"]
       91 NAMECALL                         R3 R3 K21 ["closeDetailsDrawer"]
       93 CALL                             R3 1 0
       94 RETURN                           R0 0

PROTO_30:
        0 GETTABLEKS                       R2 R0 K0 ["_pressedKeys"]
        2 LOADNIL                          R3
        3 SETTABLE                         R3 R2 R1
        4 NAMECALL                         R2 R0 K1 ["_registerMod"]
        6 CALL                             R2 1 0
        7 GETTABLEKS                       R2 R0 K2 ["_keyHoldDetector"]
        9 MOVE                             R4 R1
       10 NAMECALL                         R2 R2 K3 ["keyReleased"]
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_31:
        0 GETTABLEKS                       R3 R0 K0 ["_itemsController"]
        2 NAMECALL                         R3 R3 K1 ["getRenderItems"]
        4 CALL                             R3 1 1
        5 GETTABLE                         R2 R3 R1
        6 GETTABLEKS                       R4 R0 K0 ["_itemsController"]
        8 NAMECALL                         R4 R4 K2 ["getSelection"]
       10 CALL                             R4 1 1
       11 GETTABLE                         R3 R4 R2
       12 JUMPIFNOT                        R3 ; [+7]
       13 GETTABLEKS                       R3 R0 K3 ["isDoubleClick"]
       15 JUMPIFNOT                        R3 ; [+4]
       16 LOADB                            R3 1
       17 SETTABLEKS                       R3 R0 K4 ["_doubleClickQueued"]
       19 RETURN                           R0 0
       20 RETURN                           R0 0

PROTO_32:
        0 LOADB                            R2 1
        1 SETTABLEKS                       R2 R0 K0 ["_resolvingDoubleClick"]
        3 GETTABLEKS                       R2 R0 K1 ["_itemsController"]
        5 MOVE                             R4 R1
        6 NAMECALL                         R2 R2 K2 ["handleDoubleClick"]
        8 CALL                             R2 2 0
        9 GETIMPORT                        R2 K5 [task.wait]
       11 GETTABLEKS                       R3 R0 K6 ["clickDelay"]
       13 CALL                             R2 1 0
       14 LOADB                            R2 0
       15 SETTABLEKS                       R2 R0 K0 ["_resolvingDoubleClick"]
       17 LOADB                            R2 0
       18 SETTABLEKS                       R2 R0 K7 ["_doubleClickQueued"]
       20 RETURN                           R0 0

PROTO_33:
        0 GETTABLEKS                       R3 R0 K0 ["_itemsController"]
        2 NAMECALL                         R3 R3 K1 ["getRenderItems"]
        4 CALL                             R3 1 1
        5 GETTABLE                         R2 R3 R1
        6 GETTABLEKS                       R4 R0 K0 ["_itemsController"]
        8 NAMECALL                         R4 R4 K2 ["getSelection"]
       10 CALL                             R4 1 1
       11 GETTABLE                         R3 R4 R2
       12 JUMPIFNOT                        R3 ; [+5]
       13 GETIMPORT                        R3 K5 [task.wait]
       15 GETTABLEKS                       R4 R0 K6 ["clickDelay"]
       17 CALL                             R3 1 0
       18 RETURN                           R0 0

PROTO_34:
        0 PREPVARARGS                      2
        1 SETTABLEKS                       R1 R0 K0 ["_lastZone"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["UiZone"]
        6 GETTABLEKS                       R2 R2 K2 ["Filters"]
        8 JUMPIFNOTEQ                      R1 R2 ; [+8]
       10 GETTABLEKS                       R2 R0 K3 ["_itemsController"]
       12 GETVARARGS                       R4 -1
       13 NAMECALL                         R2 R2 K4 ["toggleFilter"]
       15 CALL                             R2 -1 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K1 ["UiZone"]
       20 GETTABLEKS                       R2 R2 K5 ["Browser"]
       22 JUMPIFNOTEQ                      R1 R2 ; [+11]
       24 GETTABLEKS                       R2 R0 K6 ["_heldShift"]
       26 JUMPIF                           R2 ; [+7]
       27 GETTABLEKS                       R2 R0 K3 ["_itemsController"]
       29 NEWTABLE                         R4 0 0
       31 NAMECALL                         R2 R2 K7 ["setSelection"]
       33 CALL                             R2 2 0
       34 RETURN                           R0 0

PROTO_35:
        0 PREPVARARGS                      2
        1 GETTABLEKS                       R2 R0 K0 ["_resolvingDoubleClick"]
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 SETTABLEKS                       R1 R0 K1 ["_lastZone"]
        7 GETTABLEKS                       R2 R0 K2 ["_pressedKeys"]
        9 GETIMPORT                        R3 K6 [Enum.KeyCode.MouseLeftButton]
       11 LOADB                            R4 1
       12 SETTABLE                         R4 R2 R3
       13 NAMECALL                         R2 R0 K7 ["getMousePosition"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R2 R0 K8 ["_lastClickMousePosition"]
       18 GETTABLEKS                       R2 R0 K9 ["_doubleClickDetector"]
       20 NAMECALL                         R2 R2 K10 ["isDoubleClick"]
       22 CALL                             R2 1 1
       23 SETTABLEKS                       R2 R0 K10 ["isDoubleClick"]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K11 ["UiZone"]
       28 GETTABLEKS                       R2 R2 K12 ["Browser"]
       30 JUMPIFNOTEQ                      R1 R2 ; [+20]
       32 GETTABLEKS                       R2 R0 K13 ["_heldShift"]
       34 JUMPIF                           R2 ; [+5]
       35 GETTABLEKS                       R2 R0 K14 ["_itemsController"]
       37 NAMECALL                         R2 R2 K15 ["syncSelectionIndices"]
       39 CALL                             R2 1 0
       40 GETVARARGS                       R4 -1
       41 NAMECALL                         R2 R0 K16 ["_checkBrowserDoubleClick"]
       43 CALL                             R2 -1 0
       44 GETTABLEKS                       R2 R0 K14 ["_itemsController"]
       46 GETVARARGS                       R4 -1
       47 NAMECALL                         R2 R2 K17 ["setLastItemClicked"]
       49 CALL                             R2 -1 0
       50 RETURN                           R0 0
       51 GETUPVAL                         R2 0
       52 GETTABLEKS                       R2 R2 K11 ["UiZone"]
       54 GETTABLEKS                       R2 R2 K18 ["Sidebar"]
       56 JUMPIFNOTEQ                      R1 R2 ; [+7]
       58 GETTABLEKS                       R2 R0 K19 ["_pluginController"]
       60 GETVARARGS                       R4 -1
       61 NAMECALL                         R2 R2 K20 ["setCurrentScope"]
       63 CALL                             R2 -1 0
       64 RETURN                           R0 0

PROTO_36:
        0 PREPVARARGS                      2
        1 GETTABLEKS                       R2 R0 K0 ["_resolvingDoubleClick"]
        3 JUMPIFNOT                        R2 ; [+1]
        4 RETURN                           R0 0
        5 NAMECALL                         R2 R0 K1 ["getMousePosition"]
        7 CALL                             R2 1 1
        8 SETTABLEKS                       R2 R0 K2 ["_lastClickMousePosition"]
       10 SETTABLEKS                       R1 R0 K3 ["_lastZone"]
       12 GETTABLEKS                       R2 R0 K4 ["_pressedKeys"]
       14 GETIMPORT                        R3 K8 [Enum.KeyCode.MouseLeftButton]
       16 LOADNIL                          R4
       17 SETTABLE                         R4 R2 R3
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K9 ["UiZone"]
       21 GETTABLEKS                       R2 R2 K10 ["Browser"]
       23 JUMPIFNOTEQ                      R1 R2 ; [+27]
       25 GETTABLEKS                       R2 R0 K11 ["_doubleClickQueued"]
       27 JUMPIFNOT                        R2 ; [+5]
       28 GETVARARGS                       R4 -1
       29 NAMECALL                         R2 R0 K12 ["_handleBrowserDoubleClickAsync"]
       31 CALL                             R2 -1 0
       32 RETURN                           R0 0
       33 GETVARARGS                       R4 -1
       34 NAMECALL                         R2 R0 K13 ["_waitForSelectionDoubleClickAsync"]
       36 CALL                             R2 -1 0
       37 GETTABLEKS                       R2 R0 K11 ["_doubleClickQueued"]
       39 JUMPIFNOT                        R2 ; [+1]
       40 RETURN                           R0 0
       41 GETTABLEKS                       R2 R0 K14 ["_itemsController"]
       43 GETTABLEKS                       R4 R0 K15 ["_heldShift"]
       45 GETTABLEKS                       R5 R0 K16 ["_heldCtrl"]
       47 GETVARARGS                       R6 -1
       48 NAMECALL                         R2 R2 K17 ["changeSelection"]
       50 CALL                             R2 -1 0
       51 RETURN                           R0 0

PROTO_37:
        0 PREPVARARGS                      2
        1 SETTABLEKS                       R1 R0 K0 ["_lastZone"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["UiZone"]
        6 GETTABLEKS                       R2 R2 K2 ["Browser"]
        8 JUMPIFNOTEQ                      R1 R2 ; [+7]
       10 GETTABLEKS                       R2 R0 K3 ["_itemsController"]
       12 GETVARARGS                       R4 -1
       13 NAMECALL                         R2 R2 K4 ["handleRightClick"]
       15 CALL                             R2 -1 0
       16 RETURN                           R0 0

PROTO_38:
        0 GETTABLEKS                       R3 R0 K0 ["_pressedKeys"]
        2 GETIMPORT                        R4 K4 [Enum.KeyCode.MouseLeftButton]
        4 GETTABLE                         R2 R3 R4
        5 JUMPIFEQKB                       R2 TRUE ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["_dragging"]
        2 RETURN                           R1 1

PROTO_40:
        0 GETTABLEKS                       R1 R0 K0 ["_lastZone"]
        2 RETURN                           R1 1

PROTO_41:
        0 GETTABLEKS                       R1 R0 K0 ["_dragInfo"]
        2 RETURN                           R1 1

PROTO_42:
        0 GETTABLEKS                       R3 R0 K0 ["_explorerController"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R3 R3 K1 ["getScopeRoot"]
        5 CALL                             R3 2 1
        6 GETTABLEKS                       R4 R0 K2 ["_dragInfo"]
        8 GETTABLEKS                       R4 R4 K3 ["DraggedItems"]
       10 GETTABLEKS                       R5 R0 K0 ["_explorerController"]
       12 MOVE                             R7 R4
       13 NAMECALL                         R5 R5 K1 ["getScopeRoot"]
       15 CALL                             R5 2 1
       16 JUMPIFEQ                         R3 R5 ; [+3]
       18 LOADB                            R5 0
       19 RETURN                           R5 1
       20 JUMPIFNOT                        R2 ; [+12]
       21 GETTABLEKS                       R5 R0 K0 ["_explorerController"]
       23 GETTABLEKS                       R7 R4 K4 ["Uid"]
       25 GETTABLEKS                       R8 R1 K4 ["Uid"]
       27 NAMECALL                         R5 R5 K5 ["isAncestor"]
       29 CALL                             R5 3 1
       30 JUMPIFNOT                        R5 ; [+2]
       31 LOADB                            R5 0
       32 RETURN                           R5 1
       33 LOADB                            R5 1
       34 RETURN                           R5 1

PROTO_43:
        0 GETTABLEKS                       R3 R0 K0 ["_explorerController"]
        2 MOVE                             R5 R1
        3 NAMECALL                         R3 R3 K1 ["getScopeRoot"]
        5 CALL                             R3 2 1
        6 GETTABLEKS                       R4 R0 K2 ["_itemsController"]
        8 NAMECALL                         R4 R4 K3 ["getCurrentShownScope"]
       10 CALL                             R4 1 1
       11 GETTABLEKS                       R5 R0 K0 ["_explorerController"]
       13 MOVE                             R7 R4
       14 NAMECALL                         R5 R5 K1 ["getScopeRoot"]
       16 CALL                             R5 2 1
       17 JUMPIFEQ                         R3 R5 ; [+3]
       19 LOADB                            R5 0
       20 RETURN                           R5 1
       21 JUMPIF                           R2 ; [+2]
       22 LOADB                            R5 1
       23 RETURN                           R5 1
       24 GETTABLEKS                       R5 R0 K2 ["_itemsController"]
       26 NAMECALL                         R5 R5 K4 ["getItemsCache"]
       28 CALL                             R5 1 1
       29 GETTABLEKS                       R6 R0 K5 ["_dragInfo"]
       31 GETTABLEKS                       R6 R6 K6 ["DraggedItems"]
       33 LOADNIL                          R7
       34 LOADNIL                          R8
       35 FORGPREP                         R6
       36 GETTABLEKS                       R13 R4 K7 ["Uid"]
       38 MOVE                             R14 R10
       39 GETUPVAL                         R15 0
       40 GETTABLEKS                       R15 R15 K8 ["AssetInfoField"]
       42 GETTABLEKS                       R15 R15 K9 ["AssetType"]
       44 NAMECALL                         R11 R5 K10 ["getItemField"]
       46 CALL                             R11 4 1
       47 GETUPVAL                         R12 0
       48 GETTABLEKS                       R12 R12 K9 ["AssetType"]
       50 GETTABLEKS                       R12 R12 K11 ["Folder"]
       52 JUMPIFNOTEQ                      R11 R12 ; [+14]
       54 GETTABLEKS                       R12 R0 K0 ["_explorerController"]
       56 GETUPVAL                         R14 1
       57 MOVE                             R15 R10
       58 CALL                             R14 1 1
       59 GETTABLEKS                       R15 R1 K7 ["Uid"]
       61 NAMECALL                         R12 R12 K12 ["isAncestor"]
       63 CALL                             R12 3 1
       64 JUMPIFNOT                        R12 ; [+2]
       65 LOADB                            R12 0
       66 RETURN                           R12 1
       67 FORGLOOP                         R6 2 ; [-32]
       69 LOADB                            R6 1
       70 RETURN                           R6 1

PROTO_44:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+3]
        3 GETUPVAL                         R2 1
        4 CALL                             R2 0 1
        5 JUMPIF                           R2 ; [+2]
        6 LOADB                            R2 0
        7 RETURN                           R2 1
        8 GETTABLEKS                       R2 R0 K0 ["_dragInfo"]
       10 JUMPIFNOT                        R2 ; [+9]
       11 GETTABLEKS                       R3 R2 K1 ["SourceZone"]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K2 ["UiZone"]
       16 GETTABLEKS                       R4 R4 K3 ["Browser"]
       18 JUMPIFEQ                         R3 R4 ; [+3]
       20 LOADB                            R3 0
       21 RETURN                           R3 1
       22 GETTABLEKS                       R3 R1 K4 ["Uid"]
       24 GETTABLEKS                       R4 R0 K5 ["_pluginController"]
       26 NAMECALL                         R4 R4 K6 ["getGameInfo"]
       28 CALL                             R4 1 1
       29 GETTABLEKS                       R4 R4 K4 ["Uid"]
       31 JUMPIFEQ                         R3 R4 ; [+3]
       33 LOADB                            R3 0
       34 RETURN                           R3 1
       35 GETTABLEKS                       R3 R0 K7 ["_itemsController"]
       37 GETTABLEKS                       R5 R2 K8 ["DraggedItems"]
       39 NAMECALL                         R3 R3 K9 ["canAddItemsToExperience"]
       41 CALL                             R3 2 -1
       42 RETURN                           R3 -1

PROTO_45:
        0 GETTABLEKS                       R3 R0 K0 ["_dragging"]
        2 JUMPIFNOT                        R3 ; [+7]
        3 GETTABLEKS                       R3 R0 K1 ["_isDragInGui"]
        5 JUMPIFNOT                        R3 ; [+4]
        6 NAMECALL                         R3 R0 K2 ["isMouse1Down"]
        8 CALL                             R3 1 1
        9 JUMPIF                           R3 ; [+2]
       10 LOADB                            R3 0
       11 RETURN                           R3 1
       12 MOVE                             R3 R2
       13 JUMPIF                           R3 ; [+10]
       14 MOVE                             R3 R1
       15 JUMPIFNOT                        R3 ; [+8]
       16 GETTABLEKS                       R3 R0 K3 ["_explorerController"]
       18 GETUPVAL                         R5 0
       19 MOVE                             R6 R1
       20 CALL                             R5 1 -1
       21 NAMECALL                         R3 R3 K4 ["getScopeWithUid"]
       23 CALL                             R3 -1 1
       24 JUMPIF                           R3 ; [+2]
       25 LOADB                            R4 0
       26 RETURN                           R4 1
       27 GETTABLEKS                       R4 R0 K5 ["_dragInfo"]
       29 GETTABLEKS                       R4 R4 K6 ["DraggedItems"]
       31 LOADNIL                          R5
       32 LOADNIL                          R6
       33 FORGPREP                         R4
       34 JUMPIFEQ                         R8 R1 ; [+3]
       36 JUMPIFNOTEQ                      R8 R3 ; [+3]
       38 LOADB                            R9 0
       39 RETURN                           R9 1
       40 FORGLOOP                         R4 2 ; [-7]
       42 MOVE                             R6 R3
       43 NAMECALL                         R4 R0 K7 ["isAddToExperienceDrag"]
       45 CALL                             R4 2 1
       46 JUMPIFNOT                        R4 ; [+2]
       47 LOADB                            R4 1
       48 RETURN                           R4 1
       49 GETTABLEKS                       R4 R0 K8 ["_lastZone"]
       51 GETUPVAL                         R5 1
       52 GETTABLEKS                       R5 R5 K9 ["UiZone"]
       54 GETTABLEKS                       R5 R5 K10 ["Sidebar"]
       56 JUMPIFNOTEQ                      R4 R5 ; [+7]
       58 MOVE                             R6 R3
       59 MOVE                             R7 R1
       60 NAMECALL                         R4 R0 K11 ["_isValidSidebarDrag"]
       62 CALL                             R4 3 -1
       63 RETURN                           R4 -1
       64 GETTABLEKS                       R4 R0 K8 ["_lastZone"]
       66 GETUPVAL                         R5 1
       67 GETTABLEKS                       R5 R5 K9 ["UiZone"]
       69 GETTABLEKS                       R5 R5 K12 ["Browser"]
       71 JUMPIFNOTEQ                      R4 R5 ; [+7]
       73 MOVE                             R6 R3
       74 MOVE                             R7 R1
       75 NAMECALL                         R4 R0 K13 ["_isValidBrowserDrag"]
       77 CALL                             R4 3 -1
       78 RETURN                           R4 -1
       79 GETUPVAL                         R4 2
       80 LOADK                            R5 K14 ["Checking drag for unexpected zone"]
       81 LOADK                            R6 K15 ["WARN"]
       82 CALL                             R4 2 0
       83 LOADB                            R4 0
       84 RETURN                           R4 1

PROTO_46:
        0 SETTABLEKS                       R1 R0 K0 ["_invalidDragHoverPosition"]
        2 RETURN                           R0 0

PROTO_47:
        0 GETTABLEKS                       R1 R0 K0 ["_invalidDragHoverPosition"]
        2 RETURN                           R1 1

PROTO_48:
        0 NAMECALL                         R1 R0 K0 ["getMousePosition"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R0 K1 ["_dragging"]
        5 JUMPIFNOT                        R2 ; [+10]
        6 LOADNIL                          R2
        7 SETTABLEKS                       R2 R0 K2 ["_invalidDragHoverPosition"]
        9 GETTABLEKS                       R2 R0 K3 ["OnDragMove"]
       11 MOVE                             R4 R1
       12 NAMECALL                         R2 R2 K4 ["Fire"]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R3 0
       17 CALL                             R3 0 1
       18 NOT                              R2 R3
       19 JUMPIFNOT                        R2 ; [+6]
       20 GETTABLEKS                       R3 R0 K5 ["_layoutController"]
       22 NAMECALL                         R3 R3 K6 ["isPluginGuiFocused"]
       24 CALL                             R3 1 1
       25 NOT                              R2 R3
       26 JUMPIF                           R2 ; [+7]
       27 GETTABLEKS                       R3 R0 K7 ["_isDragInGui"]
       29 JUMPIFNOT                        R3 ; [+4]
       30 NAMECALL                         R3 R0 K8 ["isMouse1Down"]
       32 CALL                             R3 1 1
       33 JUMPIF                           R3 ; [+1]
       34 RETURN                           R0 0
       35 GETTABLEKS                       R3 R0 K9 ["_pluginController"]
       37 NAMECALL                         R3 R3 K10 ["getCurrentScope"]
       39 CALL                             R3 1 1
       40 GETTABLEKS                       R5 R0 K11 ["_lastClickMousePosition"]
       42 SUB                              R4 R1 R5
       43 GETTABLEKS                       R4 R4 K12 ["Magnitude"]
       45 LOADN                            R5 15
       46 JUMPIFNOTLT                      R5 R4 ; [+129]
       48 GETTABLEKS                       R4 R0 K1 ["_dragging"]
       50 JUMPIF                           R4 ; [+125]
       51 GETTABLEKS                       R4 R0 K13 ["_lastZone"]
       53 GETUPVAL                         R5 1
       54 GETTABLEKS                       R5 R5 K14 ["UiZone"]
       56 GETTABLEKS                       R5 R5 K15 ["Browser"]
       58 JUMPIFNOTEQ                      R4 R5 ; [+19]
       60 DUPTABLE                         R4 K18 [{"DraggedItems", "SourceZone"}]
       61 GETTABLEKS                       R5 R0 K19 ["_itemsController"]
       63 NAMECALL                         R5 R5 K20 ["getDraggedItems"]
       65 CALL                             R5 1 1
       66 SETTABLEKS                       R5 R4 K16 ["DraggedItems"]
       68 GETUPVAL                         R5 1
       69 GETTABLEKS                       R5 R5 K14 ["UiZone"]
       71 GETTABLEKS                       R5 R5 K15 ["Browser"]
       73 SETTABLEKS                       R5 R4 K17 ["SourceZone"]
       75 SETTABLEKS                       R4 R0 K21 ["_dragInfo"]
       77 JUMP                             ; [+40]
       78 GETTABLEKS                       R4 R0 K13 ["_lastZone"]
       80 GETUPVAL                         R5 1
       81 GETTABLEKS                       R5 R5 K14 ["UiZone"]
       83 GETTABLEKS                       R5 R5 K22 ["Sidebar"]
       85 JUMPIFNOTEQ                      R4 R5 ; [+28]
       87 JUMPIFNOT                        R3 ; [+9]
       88 GETTABLEKS                       R4 R3 K23 ["Type"]
       90 GETUPVAL                         R5 1
       91 GETTABLEKS                       R5 R5 K24 ["ScopeType"]
       93 GETTABLEKS                       R5 R5 K25 ["Folder"]
       95 JUMPIFEQ                         R4 R5 ; [+5]
       97 GETUPVAL                         R4 2
       98 LOADK                            R5 K26 ["Sidebar selection is not a folder, cannot drag."]
       99 CALL                             R4 1 0
      100 RETURN                           R0 0
      101 DUPTABLE                         R4 K18 [{"DraggedItems", "SourceZone"}]
      102 SETTABLEKS                       R3 R4 K16 ["DraggedItems"]
      104 GETUPVAL                         R5 1
      105 GETTABLEKS                       R5 R5 K14 ["UiZone"]
      107 GETTABLEKS                       R5 R5 K22 ["Sidebar"]
      109 SETTABLEKS                       R5 R4 K17 ["SourceZone"]
      111 SETTABLEKS                       R4 R0 K21 ["_dragInfo"]
      113 JUMP                             ; [+4]
      114 GETUPVAL                         R4 3
      115 CALL                             R4 0 1
      116 JUMPIFNOT                        R4 ; [+1]
      117 RETURN                           R0 0
      118 GETUPVAL                         R4 4
      119 GETTABLEKS                       R5 R0 K21 ["_dragInfo"]
      121 GETTABLEKS                       R6 R0 K19 ["_itemsController"]
      123 NAMECALL                         R6 R6 K27 ["getItemsCache"]
      125 CALL                             R6 1 1
      126 MOVE                             R7 R3
      127 CALL                             R4 3 1
      128 LOADB                            R5 1
      129 SETTABLEKS                       R5 R0 K1 ["_dragging"]
      131 LOADK                            R5 K28 ["Items"]
      132 GETUPVAL                         R6 5
      133 CALL                             R6 0 1
      134 JUMPIFNOT                        R6 ; [+17]
      135 GETTABLEKS                       R6 R0 K13 ["_lastZone"]
      137 GETUPVAL                         R7 1
      138 GETTABLEKS                       R7 R7 K14 ["UiZone"]
      140 GETTABLEKS                       R7 R7 K15 ["Browser"]
      142 JUMPIFNOTEQ                      R6 R7 ; [+9]
      144 GETUPVAL                         R6 6
      145 GETTABLEKS                       R7 R0 K19 ["_itemsController"]
      147 NAMECALL                         R7 R7 K29 ["getInsertDataForDrag"]
      149 CALL                             R7 1 -1
      150 CALL                             R6 -1 1
      151 MOVE                             R5 R6
      152 GETTABLEKS                       R6 R0 K9 ["_pluginController"]
      154 NAMECALL                         R6 R6 K30 ["getPlugin"]
      156 CALL                             R6 1 1
      157 DUPTABLE                         R8 K38 [{["Sender"] = "AssetManager", ["MimeType"] = "text/plain", ["Data"], ["DragIcon"], ["HotSpot"]}]
      158 SETTABLEKS                       R5 R8 K35 ["Data"]
      160 SETTABLEKS                       R4 R8 K36 ["DragIcon"]
      162 GETIMPORT                        R9 K41 [Vector2.new]
      164 GETUPVAL                         R10 7
      165 GETTABLEKS                       R10 R10 K42 ["IconWidth"]
      167 GETUPVAL                         R11 7
      168 GETTABLEKS                       R11 R11 K42 ["IconWidth"]
      170 CALL                             R9 2 1
      171 SETTABLEKS                       R9 R8 K37 ["HotSpot"]
      173 NAMECALL                         R6 R6 K43 ["StartDrag"]
      175 CALL                             R6 2 0
      176 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetManagement"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Utils"]
       16 GETTABLEKS                       R2 R2 K9 ["createFolderUid"]
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R0 K6 ["Packages"]
       22 GETTABLEKS                       R4 R4 K10 ["Framework"]
       24 CALL                             R3 1 1
       25 GETTABLEKS                       R4 R3 K11 ["ContextServices"]
       27 GETTABLEKS                       R5 R4 K12 ["ContextItem"]
       29 GETTABLEKS                       R6 R3 K13 ["Util"]
       31 GETTABLEKS                       R6 R6 K14 ["DoubleClickDetector"]
       33 GETTABLEKS                       R7 R3 K13 ["Util"]
       35 GETTABLEKS                       R7 R7 K15 ["Signal"]
       37 GETIMPORT                        R8 K5 [require]
       39 GETTABLEKS                       R9 R0 K16 ["Src"]
       41 GETTABLEKS                       R9 R9 K17 ["Resources"]
       43 GETTABLEKS                       R9 R9 K18 ["Constants"]
       45 CALL                             R8 1 1
       46 GETIMPORT                        R9 K5 [require]
       48 GETTABLEKS                       R10 R0 K16 ["Src"]
       50 GETTABLEKS                       R10 R10 K13 ["Util"]
       52 GETTABLEKS                       R10 R10 K19 ["KeyHoldDetector"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K5 [require]
       57 GETTABLEKS                       R11 R0 K16 ["Src"]
       59 GETTABLEKS                       R11 R11 K17 ["Resources"]
       61 GETTABLEKS                       R11 R11 K20 ["StyleConstants"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K5 [require]
       66 GETTABLEKS                       R12 R0 K16 ["Src"]
       68 GETTABLEKS                       R12 R12 K21 ["Types"]
       70 CALL                             R11 1 1
       71 GETIMPORT                        R12 K5 [require]
       73 GETTABLEKS                       R13 R0 K16 ["Src"]
       75 GETTABLEKS                       R13 R13 K13 ["Util"]
       77 GETTABLEKS                       R13 R13 K22 ["cleanConnections"]
       79 CALL                             R12 1 1
       80 GETIMPORT                        R13 K5 [require]
       82 GETTABLEKS                       R14 R0 K16 ["Src"]
       84 GETTABLEKS                       R14 R14 K13 ["Util"]
       86 GETTABLEKS                       R14 R14 K23 ["encodeDragData"]
       88 CALL                             R13 1 1
       89 GETIMPORT                        R14 K5 [require]
       91 GETTABLEKS                       R15 R0 K16 ["Src"]
       93 GETTABLEKS                       R15 R15 K13 ["Util"]
       95 GETTABLEKS                       R15 R15 K24 ["getDragInfoIcon"]
       97 CALL                             R14 1 1
       98 GETIMPORT                        R15 K5 [require]
      100 GETTABLEKS                       R16 R0 K16 ["Src"]
      102 GETTABLEKS                       R16 R16 K25 ["Flags"]
      104 GETTABLEKS                       R16 R16 K26 ["getFFlagAmrAddToExperience"]
      106 CALL                             R15 1 1
      107 GETIMPORT                        R16 K5 [require]
      109 GETTABLEKS                       R17 R0 K16 ["Src"]
      111 GETTABLEKS                       R17 R17 K25 ["Flags"]
      113 GETTABLEKS                       R17 R17 K27 ["getFFlagAmrAssetDetailView"]
      115 CALL                             R16 1 1
      116 GETIMPORT                        R17 K5 [require]
      118 GETTABLEKS                       R18 R0 K16 ["Src"]
      120 GETTABLEKS                       R18 R18 K25 ["Flags"]
      122 GETTABLEKS                       R18 R18 K28 ["getFFlagAmrDragPayloadAssets"]
      124 CALL                             R17 1 1
      125 GETIMPORT                        R18 K5 [require]
      127 GETTABLEKS                       R19 R0 K16 ["Src"]
      129 GETTABLEKS                       R19 R19 K25 ["Flags"]
      131 GETTABLEKS                       R19 R19 K29 ["getFFlagAmrDragToAddToExperience"]
      133 CALL                             R18 1 1
      134 GETIMPORT                        R19 K5 [require]
      136 GETTABLEKS                       R20 R0 K16 ["Src"]
      138 GETTABLEKS                       R20 R20 K25 ["Flags"]
      140 GETTABLEKS                       R20 R20 K30 ["getFFlagAmrPublishInsertUsesInventoryDraftState"]
      142 CALL                             R19 1 1
      143 GETIMPORT                        R20 K5 [require]
      145 GETTABLEKS                       R21 R0 K16 ["Src"]
      147 GETTABLEKS                       R21 R21 K25 ["Flags"]
      149 GETTABLEKS                       R21 R21 K31 ["getFFlagAmrUseQWidgetPopovers"]
      151 CALL                             R20 1 1
      152 GETIMPORT                        R21 K5 [require]
      154 GETTABLEKS                       R22 R0 K16 ["Src"]
      156 GETTABLEKS                       R22 R22 K13 ["Util"]
      158 GETTABLEKS                       R22 R22 K32 ["isAudioPreviewable"]
      160 CALL                             R21 1 1
      161 GETIMPORT                        R22 K5 [require]
      163 GETTABLEKS                       R23 R0 K16 ["Src"]
      165 GETTABLEKS                       R23 R23 K13 ["Util"]
      167 GETTABLEKS                       R23 R23 K33 ["logIfDebug"]
      169 CALL                             R22 1 1
      170 LOADK                            R25 K34 ["Input"]
      171 NAMECALL                         R23 R5 K35 ["extend"]
      173 CALL                             R23 2 1
      174 DUPCLOSURE                       R24 K36 [PROTO_6]
      175 CAPTURE                          VAL R9
      176 CAPTURE                          VAL R6
      177 CAPTURE                          VAL R7
      178 CAPTURE                          VAL R23
      179 CAPTURE                          VAL R22
      180 SETTABLEKS                       R24 R23 K37 ["new"]
      182 DUPCLOSURE                       R24 K38 [PROTO_7]
      183 CAPTURE                          VAL R23
      184 SETTABLEKS                       R24 R23 K39 ["mock"]
      186 DUPCLOSURE                       R24 K40 [PROTO_8]
      187 CAPTURE                          VAL R12
      188 SETTABLEKS                       R24 R23 K41 ["destroy"]
      190 DUPCLOSURE                       R24 K42 [PROTO_12]
      191 CAPTURE                          VAL R22
      192 CAPTURE                          VAL R19
      193 SETTABLEKS                       R24 R23 K43 ["_connectViewportDragEvents"]
      195 DUPCLOSURE                       R24 K44 [PROTO_13]
      196 SETTABLEKS                       R24 R23 K45 ["getPlugin"]
      198 DUPCLOSURE                       R24 K46 [PROTO_18]
      199 CAPTURE                          VAL R8
      200 CAPTURE                          VAL R20
      201 SETTABLEKS                       R24 R23 K47 ["_registerMouseTrackerAsync"]
      203 DUPCLOSURE                       R24 K48 [PROTO_20]
      204 CAPTURE                          VAL R8
      205 SETTABLEKS                       R24 R23 K49 ["_registerWidgetAsync"]
      207 DUPCLOSURE                       R24 K50 [PROTO_22]
      208 CAPTURE                          VAL R8
      209 SETTABLEKS                       R24 R23 K51 ["_deregisterWidgetAsync"]
      211 DUPCLOSURE                       R24 K52 [PROTO_23]
      212 SETTABLEKS                       R24 R23 K53 ["_registerMod"]
      214 DUPCLOSURE                       R24 K54 [PROTO_24]
      215 SETTABLEKS                       R24 R23 K55 ["getMousePosition"]
      217 DUPCLOSURE                       R24 K56 [PROTO_25]
      218 SETTABLEKS                       R24 R23 K57 ["_isArrowKey"]
      220 DUPCLOSURE                       R24 K58 [PROTO_26]
      221 CAPTURE                          VAL R11
      222 SETTABLEKS                       R24 R23 K59 ["_handleBrowserArrowInput"]
      224 DUPCLOSURE                       R24 K60 [PROTO_27]
      225 SETTABLEKS                       R24 R23 K61 ["_toggleDetailsDrawer"]
      227 DUPCLOSURE                       R24 K62 [PROTO_28]
      228 CAPTURE                          VAL R21
      229 SETTABLEKS                       R24 R23 K63 ["_toggleDrawerAudioPlayback"]
      231 DUPCLOSURE                       R24 K64 [PROTO_29]
      232 CAPTURE                          VAL R11
      233 CAPTURE                          VAL R16
      234 SETTABLEKS                       R24 R23 K65 ["handleKeyDown"]
      236 DUPCLOSURE                       R24 K66 [PROTO_30]
      237 SETTABLEKS                       R24 R23 K67 ["handleKeyUp"]
      239 DUPCLOSURE                       R24 K68 [PROTO_31]
      240 SETTABLEKS                       R24 R23 K69 ["_checkBrowserDoubleClick"]
      242 DUPCLOSURE                       R24 K70 [PROTO_32]
      243 SETTABLEKS                       R24 R23 K71 ["_handleBrowserDoubleClickAsync"]
      245 DUPCLOSURE                       R24 K72 [PROTO_33]
      246 SETTABLEKS                       R24 R23 K73 ["_waitForSelectionDoubleClickAsync"]
      248 DUPCLOSURE                       R24 K74 [PROTO_34]
      249 CAPTURE                          VAL R11
      250 SETTABLEKS                       R24 R23 K75 ["handleMouse1Click"]
      252 DUPCLOSURE                       R24 K76 [PROTO_35]
      253 CAPTURE                          VAL R11
      254 SETTABLEKS                       R24 R23 K77 ["handleMouse1Down"]
      256 DUPCLOSURE                       R24 K78 [PROTO_36]
      257 CAPTURE                          VAL R11
      258 SETTABLEKS                       R24 R23 K79 ["handleMouse1Up"]
      260 DUPCLOSURE                       R24 K80 [PROTO_37]
      261 CAPTURE                          VAL R11
      262 SETTABLEKS                       R24 R23 K81 ["handleMouse2Click"]
      264 DUPCLOSURE                       R24 K82 [PROTO_38]
      265 SETTABLEKS                       R24 R23 K83 ["isMouse1Down"]
      267 DUPCLOSURE                       R24 K84 [PROTO_39]
      268 SETTABLEKS                       R24 R23 K85 ["isDragging"]
      270 DUPCLOSURE                       R24 K86 [PROTO_40]
      271 SETTABLEKS                       R24 R23 K87 ["getLastZoneClicked"]
      273 DUPCLOSURE                       R24 K88 [PROTO_41]
      274 SETTABLEKS                       R24 R23 K89 ["getDragInfo"]
      276 DUPCLOSURE                       R24 K90 [PROTO_42]
      277 SETTABLEKS                       R24 R23 K91 ["_isValidSidebarDrag"]
      279 DUPCLOSURE                       R24 K92 [PROTO_43]
      280 CAPTURE                          VAL R11
      281 CAPTURE                          VAL R2
      282 SETTABLEKS                       R24 R23 K93 ["_isValidBrowserDrag"]
      284 DUPCLOSURE                       R24 K94 [PROTO_44]
      285 CAPTURE                          VAL R15
      286 CAPTURE                          VAL R18
      287 CAPTURE                          VAL R11
      288 SETTABLEKS                       R24 R23 K95 ["isAddToExperienceDrag"]
      290 DUPCLOSURE                       R24 K96 [PROTO_45]
      291 CAPTURE                          VAL R2
      292 CAPTURE                          VAL R11
      293 CAPTURE                          VAL R22
      294 SETTABLEKS                       R24 R23 K97 ["isValidDragForTarget"]
      296 DUPCLOSURE                       R24 K98 [PROTO_46]
      297 SETTABLEKS                       R24 R23 K99 ["setInvalidDragHoverPosition"]
      299 DUPCLOSURE                       R24 K100 [PROTO_47]
      300 SETTABLEKS                       R24 R23 K101 ["getInvalidDragHoverPosition"]
      302 DUPCLOSURE                       R24 K102 [PROTO_48]
      303 CAPTURE                          VAL R20
      304 CAPTURE                          VAL R11
      305 CAPTURE                          VAL R22
      306 CAPTURE                          VAL R16
      307 CAPTURE                          VAL R14
      308 CAPTURE                          VAL R17
      309 CAPTURE                          VAL R13
      310 CAPTURE                          VAL R10
      311 SETTABLEKS                       R24 R23 K103 ["_updateDrag"]
      313 RETURN                           R23 1
