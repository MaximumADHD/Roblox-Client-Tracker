PROTO_0:
        0 LOADN                            R3 1
        1 LOADN                            R4 10
        2 NAMECALL                         R1 R0 K0 ["sub"]
        4 CALL                             R1 3 1
        5 JUMPIFEQKS                       R1 K1 ["ToolNames."] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETUPVAL                         R2 0
       10 LOADN                            R5 11
       11 NAMECALL                         R3 R0 K0 ["sub"]
       13 CALL                             R3 2 1
       14 GETTABLE                         R1 R2 R3
       15 RETURN                           R1 1

PROTO_1:
        0 LOADN                            R4 1
        1 LOADN                            R5 10
        2 NAMECALL                         R2 R0 K0 ["sub"]
        4 CALL                             R2 3 1
        5 JUMPIFEQKS                       R2 K1 ["ToolNames."] ; [+3]
        7 LOADNIL                          R1
        8 JUMP                             ; [+6]
        9 GETUPVAL                         R2 0
       10 LOADN                            R5 11
       11 NAMECALL                         R3 R0 K0 ["sub"]
       13 CALL                             R3 2 1
       14 GETTABLE                         R1 R2 R3
       15 JUMPIF                           R1 ; [+13]
       16 GETIMPORT                        R2 K3 [warn]
       18 LOADK                            R3 K4 ["ERR: No tool name found for token '%*'"]
       19 MOVE                             R5 R0
       20 NAMECALL                         R3 R3 K5 ["format"]
       22 CALL                             R3 2 1
       23 CALL                             R2 1 0
       24 LOADK                            R3 K6 ["{"]
       25 MOVE                             R4 R0
       26 LOADK                            R5 K7 ["}"]
       27 CONCAT                           R2 R3 R5
       28 RETURN                           R2 1
       29 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+4]
        3 LOADK                            R2 K0 ["{"]
        4 MOVE                             R3 R0
        5 LOADK                            R4 K1 ["}"]
        6 CONCAT                           R1 R2 R4
        7 RETURN                           R1 1

PROTO_3:
        0 LOADK                            R4 K0 ["{(ToolNames%.[%a_][%w_]*)}"]
        1 DUPCLOSURE                       R5 K1 [PROTO_1]
        2 CAPTURE                          UPVAL U0
        3 NAMECALL                         R2 R0 K2 ["gsub"]
        5 CALL                             R2 3 1
        6 JUMPIFNOT                        R1 ; [+7]
        7 LOADK                            R5 K3 ["{([%w_]+)}"]
        8 NEWCLOSURE                       R6 P1
        9 CAPTURE                          VAL R1
       10 NAMECALL                         R3 R2 K2 ["gsub"]
       12 CALL                             R3 3 1
       13 MOVE                             R2 R3
       14 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 64 0
        3 LOADK                            R1 K0 ["open_plugin"]
        4 SETTABLEKS                       R1 R0 K1 ["OpenPlugin"]
        6 LOADK                            R1 K2 ["generate_animation"]
        7 SETTABLEKS                       R1 R0 K3 ["AnimationGen"]
        9 LOADK                            R1 K4 ["ask_for_input"]
       10 SETTABLEKS                       R1 R0 K5 ["AskInput"]
       12 LOADK                            R1 K6 ["insert_asset"]
       13 SETTABLEKS                       R1 R0 K7 ["AssetInsert"]
       15 LOADK                            R1 K8 ["search_asset"]
       16 SETTABLEKS                       R1 R0 K9 ["AssetSearch"]
       18 LOADK                            R1 K10 ["auto_setup_avatar"]
       19 SETTABLEKS                       R1 R0 K11 ["AvatarAutoSetup"]
       21 LOADK                            R1 K12 ["generate_avatar"]
       22 SETTABLEKS                       R1 R0 K13 ["AvatarGen"]
       24 LOADK                            R1 K14 ["get_best_practices"]
       25 SETTABLEKS                       R1 R0 K15 ["BestPractices"]
       27 LOADK                            R1 K16 ["capture_plugin_gui"]
       28 SETTABLEKS                       R1 R0 K17 ["CapturePluginGui"]
       30 LOADK                            R1 K18 ["character_navigation"]
       31 SETTABLEKS                       R1 R0 K19 ["CharacterNavigation"]
       33 LOADK                            R1 K20 ["close_place"]
       34 SETTABLEKS                       R1 R0 K21 ["ClosePlace"]
       36 LOADK                            R1 K22 ["complete_todo_items"]
       37 SETTABLEKS                       R1 R0 K23 ["CompleteTodoItems"]
       39 LOADK                            R1 K24 ["create_skill"]
       40 SETTABLEKS                       R1 R0 K25 ["CreateSkill"]
       42 LOADK                            R1 K26 ["edit_skill"]
       43 SETTABLEKS                       R1 R0 K27 ["EditSkill"]
       45 LOADK                            R1 K28 ["execute_luau"]
       46 SETTABLEKS                       R1 R0 K29 ["ExecuteLuau"]
       48 LOADK                            R1 K30 ["script_search"]
       49 SETTABLEKS                       R1 R0 K31 ["FileSearch"]
       51 LOADK                            R1 K32 ["finalize_plan"]
       52 SETTABLEKS                       R1 R0 K33 ["FinalizePlan"]
       54 LOADK                            R1 K34 ["from_history"]
       55 SETTABLEKS                       R1 R0 K35 ["FromHistory"]
       57 LOADK                            R1 K36 ["search_game_tree"]
       58 SETTABLEKS                       R1 R0 K37 ["GameTree"]
       60 LOADK                            R1 K38 ["generate_scene"]
       61 SETTABLEKS                       R1 R0 K39 ["GenerateScene"]
       63 LOADK                            R1 K40 ["get_console_output"]
       64 SETTABLEKS                       R1 R0 K41 ["GetConsoleOutput"]
       66 LOADK                            R1 K42 ["get_studio_state"]
       67 SETTABLEKS                       R1 R0 K43 ["GetStudioState"]
       69 LOADK                            R1 K44 ["script_grep"]
       70 SETTABLEKS                       R1 R0 K45 ["GrepSearch"]
       72 LOADK                            R1 K46 ["http_get"]
       73 SETTABLEKS                       R1 R0 K47 ["HttpGet"]
       75 LOADK                            R1 K48 ["inspect_instance"]
       76 SETTABLEKS                       R1 R0 K49 ["InspectInstance"]
       78 LOADK                            R1 K50 ["wait_job_finished"]
       79 SETTABLEKS                       R1 R0 K51 ["JobWait"]
       81 LOADK                            R1 K52 ["list_place"]
       82 SETTABLEKS                       R1 R0 K53 ["ListPlace"]
       84 LOADK                            R1 K54 ["list_plugin_actions"]
       85 SETTABLEKS                       R1 R0 K55 ["ListPluginActions"]
       87 LOADK                            R1 K56 ["list_plugin_guis"]
       88 SETTABLEKS                       R1 R0 K57 ["ListPluginGuis"]
       90 LOADK                            R1 K58 ["list_roblox_studios"]
       91 SETTABLEKS                       R1 R0 K59 ["ListRobloxStudios"]
       93 LOADK                            R1 K60 ["list_skills"]
       94 SETTABLEKS                       R1 R0 K61 ["ListSkills"]
       96 LOADK                            R1 K62 ["generate_material"]
       97 SETTABLEKS                       R1 R0 K63 ["MaterialGen"]
       99 LOADK                            R1 K64 ["generate_mesh"]
      100 SETTABLEKS                       R1 R0 K65 ["MeshGen"]
      102 LOADK                            R1 K66 ["multi_edit"]
      103 SETTABLEKS                       R1 R0 K67 ["MultiEdit"]
      105 LOADK                            R1 K68 ["multi_player_agents_communication"]
      106 SETTABLEKS                       R1 R0 K69 ["MultiPlayerAgentsCommunication"]
      108 LOADK                            R1 K70 ["open_cloud_invoke"]
      109 SETTABLEKS                       R1 R0 K71 ["OpenCloudInvoke"]
      111 LOADK                            R1 K72 ["open_place"]
      112 SETTABLEKS                       R1 R0 K73 ["OpenPlace"]
      114 LOADK                            R1 K74 ["look"]
      115 SETTABLEKS                       R1 R0 K75 ["PlaytestLook"]
      117 LOADK                            R1 K76 ["generate_procedural_model"]
      118 SETTABLEKS                       R1 R0 K77 ["PrimitiveGen"]
      120 LOADK                            R1 K78 ["ask_questions"]
      121 SETTABLEKS                       R1 R0 K79 ["QuestionAnswer"]
      123 LOADK                            R1 K80 ["script_read"]
      124 SETTABLEKS                       R1 R0 K81 ["ReadFile"]
      126 LOADK                            R1 K82 ["save_place"]
      127 SETTABLEKS                       R1 R0 K83 ["SavePlace"]
      129 LOADK                            R1 K84 ["screen_capture"]
      130 SETTABLEKS                       R1 R0 K85 ["ScreenCapture"]
      132 LOADK                            R1 K86 ["segment_mesh"]
      133 SETTABLEKS                       R1 R0 K87 ["SegmentMesh"]
      135 LOADK                            R1 K88 ["skill"]
      136 SETTABLEKS                       R1 R0 K89 ["Skill"]
      138 LOADK                            R1 K90 ["start_multi_player_agents"]
      139 SETTABLEKS                       R1 R0 K91 ["StartMultiPlayerAgents"]
      141 LOADK                            R1 K92 ["start_stop_play"]
      142 SETTABLEKS                       R1 R0 K93 ["StartStopPlay"]
      144 LOADK                            R1 K94 ["stop_multi_player_agents"]
      145 SETTABLEKS                       R1 R0 K95 ["StopMultiPlayerAgents"]
      147 LOADK                            R1 K96 ["store_image"]
      148 SETTABLEKS                       R1 R0 K97 ["StoreImage"]
      150 LOADK                            R1 K98 ["subagent"]
      151 SETTABLEKS                       R1 R0 K99 ["Subagent"]
      153 LOADK                            R1 K100 ["submit_feedback"]
      154 SETTABLEKS                       R1 R0 K101 ["SubmitFeedback"]
      156 LOADK                            R1 K102 ["generate_texture"]
      157 SETTABLEKS                       R1 R0 K103 ["TextureGen"]
      159 LOADK                            R1 K104 ["update_plan"]
      160 SETTABLEKS                       R1 R0 K105 ["UpdatePlan"]
      162 LOADK                            R1 K106 ["upload_image"]
      163 SETTABLEKS                       R1 R0 K107 ["UploadImage"]
      165 LOADK                            R1 K108 ["user_keyboard_input"]
      166 SETTABLEKS                       R1 R0 K109 ["UserKeyboardInput"]
      168 LOADK                            R1 K110 ["user_mouse_input"]
      169 SETTABLEKS                       R1 R0 K111 ["UserMouseInput"]
      171 LOADK                            R1 K112 ["video_capture"]
      172 SETTABLEKS                       R1 R0 K113 ["VideoCapture"]
      174 LOADK                            R1 K114 ["wait_for_multi_player_agents_communication"]
      175 SETTABLEKS                       R1 R0 K115 ["WaitForMultiPlayerAgentsCommunication"]
      177 LOADK                            R1 K116 ["cloud_execute_luau"]
      178 SETTABLEKS                       R1 R0 K117 ["CloudExecuteLuau"]
      180 DUPCLOSURE                       R1 K118 [PROTO_0]
      181 CAPTURE                          VAL R0
      182 DUPCLOSURE                       R2 K119 [PROTO_3]
      183 CAPTURE                          VAL R0
      184 SETTABLEKS                       R2 R0 K120 ["replaceTokens"]
      186 GETIMPORT                        R2 K123 [table.freeze]
      188 MOVE                             R3 R0
      189 CALL                             R2 1 -1
      190 RETURN                           R2 -1
