PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 SETTABLE                         R6 R1 R6
        7 FORGLOOP                         R2 2 ; [-2]
        9 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 NEWTABLE                         R1 64 0
        4 NEWTABLE                         R3 0 4
        6 LOADK                            R4 K1 ["DebugData"]
        7 LOADK                            R5 K2 ["PropertyOverrides"]
        8 LOADK                            R6 K3 ["DebugPose"]
        9 LOADK                            R7 K4 ["LayerSelection"]
       10 SETLIST                          R3 R4 4 [1]
       12 NEWTABLE                         R2 0 0
       14 MOVE                             R4 R3
       15 LOADNIL                          R5
       16 LOADNIL                          R6
       17 FORGPREP                         R4
       18 SETTABLE                         R8 R2 R8
       19 FORGLOOP                         R4 2 ; [-2]
       21 SETTABLEKS                       R2 R1 K5 ["EVENTS"]
       23 DUPTABLE                         R2 K9 [{["Server"] = "Server", ["Client"] = "Client", ["Gizmos"] = "Gizmos"}]
       24 SETTABLEKS                       R2 R1 K10 ["FOLDERS"]
       26 NEWTABLE                         R3 0 4
       28 LOADK                            R4 K11 ["LayerData"]
       29 LOADK                            R5 K12 ["Visualization"]
       30 LOADK                            R6 K13 ["History"]
       31 LOADK                            R7 K14 ["RawData"]
       32 SETLIST                          R3 R4 4 [1]
       34 NEWTABLE                         R2 0 0
       36 MOVE                             R4 R3
       37 LOADNIL                          R5
       38 LOADNIL                          R6
       39 FORGPREP                         R4
       40 SETTABLE                         R8 R2 R8
       41 FORGLOOP                         R4 2 ; [-2]
       43 SETTABLEKS                       R2 R1 K15 ["LAYER_TABS"]
       45 NEWTABLE                         R3 0 3
       47 LOADK                            R4 K16 ["Clear"]
       48 LOADK                            R5 K13 ["History"]
       49 LOADK                            R6 K17 ["NoOp"]
       50 SETLIST                          R3 R4 3 [1]
       52 NEWTABLE                         R2 0 0
       54 MOVE                             R4 R3
       55 LOADNIL                          R5
       56 LOADNIL                          R6
       57 FORGPREP                         R4
       58 SETTABLE                         R8 R2 R8
       59 FORGLOOP                         R4 2 ; [-2]
       61 SETTABLEKS                       R2 R1 K18 ["LAYERVIEW_ACTIONS"]
       63 NEWTABLE                         R3 0 4
       65 LOADK                            R4 K19 ["Valid"]
       66 LOADK                            R5 K20 ["MissingActor"]
       67 LOADK                            R6 K21 ["MissingHasCompositorAttribute"]
       68 LOADK                            R7 K22 ["WrongInstanceType"]
       69 SETLIST                          R3 R4 4 [1]
       71 NEWTABLE                         R2 0 0
       73 MOVE                             R4 R3
       74 LOADNIL                          R5
       75 LOADNIL                          R6
       76 FORGPREP                         R4
       77 SETTABLE                         R8 R2 R8
       78 FORGLOOP                         R4 2 ; [-2]
       80 SETTABLEKS                       R2 R1 K23 ["INSTANCE_CHECK"]
       82 DUPTABLE                         R2 K40 [{["LayerFilters"] = "CD_LayerFilters", ["ActiveLayersFilter"] = "CD_ActiveLayersFilter", ["FrameBufferDuration"] = "CD_FrameBufferDuration", ["SkipUIFrames"] = "CD_SkipUIFrames", ["WasEnabled"] = "CD_WasEnabled", ["CompositorViewMode"] = "CD_CompositorViewMode", ["ViewportPosition"] = "CD_ViewportPosition", ["ViewportZoom"] = "CD_ViewportZoom"}]
       83 SETTABLEKS                       R2 R1 K41 ["SETTINGS"]
       85 LOADK                            R2 K42 ["AnimationIdVersionIsLatest"]
       86 SETTABLEKS                       R2 R1 K43 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       88 LOADK                            R2 K44 ["HasCompositor"]
       89 SETTABLEKS                       R2 R1 K45 ["COMPOSITOR_ATTRIBUTE"]
       91 LOADN                            R2 10
       92 SETTABLEKS                       R2 R1 K46 ["DEFAULT_TIMECONTROLS_INTERVAL"]
       94 LOADN                            R2 60
       95 SETTABLEKS                       R2 R1 K47 ["FRAMERATE"]
       97 NEWTABLE                         R2 0 5
       99 LOADN                            R3 0
      100 LOADN                            R4 1
      101 LOADN                            R5 2
      102 LOADN                            R6 5
      103 LOADN                            R7 10
      104 SETLIST                          R2 R3 5 [1]
      106 SETTABLEKS                       R2 R1 K48 ["SKIP_UI_FRAMES"]
      108 NEWTABLE                         R2 4 0
      110 DUPTABLE                         R3 K53 [{["Minor"] = 1, ["Major"] = 5}]
      111 SETTABLEN                        R3 R2 10
      112 DUPTABLE                         R3 K56 [{["Minor"] = 1, ["Medium"] = 5, ["Major"] = 10}]
      113 SETTABLEN                        R3 R2 30
      114 DUPTABLE                         R3 K57 [{["Minor"] = 5, ["Major"] = 10}]
      115 SETTABLEN                        R3 R2 60
      116 SETTABLEKS                       R2 R1 K58 ["TIMECONTROLS_INVERVALS"]
      118 LOADN                            R2 30
      119 SETTABLEKS                       R2 R1 K59 ["BLEND_TRAIL_LENGTH"]
      121 DUPTABLE                         R2 K62 [{["SphereRadius"] = 0.05}]
      122 SETTABLEKS                       R2 R1 K63 ["GIZMOS"]
      124 GETIMPORT                        R2 K66 [Vector2.new]
      126 LOADN                            R3 60
      127 LOADN                            R4 15
      128 CALL                             R2 2 1
      129 SETTABLEKS                       R2 R1 K67 ["CHILD_SPACING"]
      131 LOADN                            R2 200
      132 SETTABLEKS                       R2 R1 K68 ["CHILD_WIDTH"]
      134 LOADN                            R2 220
      135 SETTABLEKS                       R2 R1 K69 ["TRANSITION_PANEL_WIDTH"]
      137 LOADN                            R2 0
      138 SETTABLEKS                       R2 R1 K70 ["WELL_KNOWN_INPUT_PADDING"]
      140 LOADN                            R2 28
      141 SETTABLEKS                       R2 R1 K71 ["WELL_KNOWN_HEIGHT_OF_INPUT"]
      143 LOADN                            R2 28
      144 SETTABLEKS                       R2 R1 K72 ["WELL_KNOWN_HEIGHT_OF_PROPERTY"]
      146 LOADN                            R2 28
      147 SETTABLEKS                       R2 R1 K73 ["WELL_KNOWN_HEADER_HEIGHT"]
      149 LOADN                            R2 0
      150 SETTABLEKS                       R2 R1 K74 ["WELL_KNOWN_OUTER_PADDING"]
      152 LOADN                            R2 28
      153 SETTABLEKS                       R2 R1 K75 ["WELL_KNOWN_OUTPUT_SIZE"]
      155 LOADN                            R2 4
      156 SETTABLEKS                       R2 R1 K76 ["WELL_KNOWN_INNER_PADDING"]
      158 LOADN                            R2 4
      159 SETTABLEKS                       R2 R1 K77 ["WELL_KNOWN_CONTENT_PADDING"]
      161 LOADN                            R2 28
      162 SETTABLEKS                       R2 R1 K78 ["WELL_KNOWN_PREVIEW_SIZE"]
      164 LOADN                            R2 28
      165 SETTABLEKS                       R2 R1 K79 ["ORIGINAL_TILE_SIZE"]
      167 LOADN                            R2 30
      168 SETTABLEKS                       R2 R1 K80 ["SNAP_DISTANCE"]
      170 GETIMPORT                        R2 K66 [Vector2.new]
      172 LOADN                            R3 10
      173 LOADN                            R4 10
      174 CALL                             R2 2 1
      175 SETTABLEKS                       R2 R1 K81 ["GRAPH_PADDING"]
      177 DUPTABLE                         R2 K92 [{["Curves"] = 1, ["Nodes"] = 2, ["Selected"] = 3, ["Preview"] = 4, ["Anchors"] = 5, ["CurveEnds"] = 6}]
      178 SETTABLEKS                       R2 R1 K93 ["NODEVIEW_ZINDEX"]
      180 DUPTABLE                         R2 K113 [{["Position"] = "AnimGraph_Position", ["Size"] = "AnimGraph_Size", ["Collapsed"] = "AnimGraph_Collapsed", ["ParameterType"] = "AnimGraph_ParameterType", ["BindingName"] = "AnimGraph_BindingName", ["IsParameterDefinition"] = "RBX_IsParameterDefinition", ["DisplayName"] = "AnimGraph_DisplayName", ["Expression"] = "Expression", ["ZIndex"] = "AnimGraph_ZIndex", ["ViewState"] = "AnimGraph_ViewState"}]
      181 SETTABLEKS                       R2 R1 K114 ["NODE_ATTRIBUTES"]
      183 LOADK                            R2 K115 ["Configuration"]
      184 SETTABLEKS                       R2 R1 K116 ["NODE_CONFIGURATION_NAME"]
      186 LOADK                            R2 K117 ["Parameter"]
      187 SETTABLEKS                       R2 R1 K118 ["PARAMETER_NODE_CLASSNAME"]
      189 LOADK                            R2 K108 ["Expression"]
      190 SETTABLEKS                       R2 R1 K119 ["EXPRESSION_NODE_CLASSNAME"]
      192 LOADK                            R2 K120 ["FeatureMatching"]
      193 SETTABLEKS                       R2 R1 K121 ["FEATURE_MATCH_NODE_CLASSNAME"]
      195 DUPTABLE                         R2 K125 [{["Duration"] = 0.1, ["Curve"]}]
      196 GETIMPORT                        R3 K129 [Enum.PoseEasingStyle.Linear]
      198 SETTABLEKS                       R3 R2 K124 ["Curve"]
      200 SETTABLEKS                       R2 R1 K130 ["DEFAULT_TRANSITION"]
      202 DUPTABLE                         R2 K143 [{["TransitionClassName"] = "StateMachineTransitionDefinition", ["TransitionProperties"], ["TransitionAttributes"], ["StateIdAttribute"] = "StateId", ["EntryStateAttribute"] = "EntryState", ["IsStartAttribute"] = "RBX_IsStart", ["IsAnyAttribute"] = "RBX_IsAny"}]
      203 DUPTABLE                         R3 K149 [{["Id"] = "TransitionId", ["From"] = "From", ["To"] = "To", ["Priority"] = "Priority"}]
      204 SETTABLEKS                       R3 R2 K133 ["TransitionProperties"]
      206 DUPTABLE                         R3 K152 [{["Expression"] = "Expression", ["Duration"] = "Duration", ["Curve"] = "Curve", ["WaitFor"] = "WaitFor", ["When"] = "When"}]
      207 SETTABLEKS                       R3 R2 K134 ["TransitionAttributes"]
      209 SETTABLEKS                       R2 R1 K153 ["STATE_MACHINE"]
      211 DUPTABLE                         R2 K156 [{["Blend1D"] = "Blend1D", ["Blend2D"] = "Blend2D"}]
      212 SETTABLEKS                       R2 R1 K157 ["DRAGGABLE_PIN_MODES"]
      214 LOADK                            R2 K158 ["TransitionOverride"]
      215 SETTABLEKS                       R2 R1 K159 ["TRANSITION_OVERRIDE_PREFIX"]
      217 DUPTABLE                         R2 K165 [{["Angle"] = 3, ["Float"] = 3, ["Integer"] = 0, ["Timestamp"] = 3}]
      218 SETTABLEKS                       R2 R1 K166 ["NUMBER_PRECISION"]
      220 DUPTABLE                         R2 K168 [{["Angle"] = 0.005, ["Float"] = 0.005, ["Integer"] = 0.05, ["Timestamp"] = 0.005}]
      221 SETTABLEKS                       R2 R1 K169 ["NUMBER_STEP"]
      223 RETURN                           R1 1
