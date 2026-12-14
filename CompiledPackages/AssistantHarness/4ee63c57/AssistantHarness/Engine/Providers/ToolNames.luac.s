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
        9 LOADK                            R1 K4 ["generate_animation_from_video"]
       10 SETTABLEKS                       R1 R0 K5 ["AnimationFromVideo"]
       12 LOADK                            R1 K6 ["ask_for_input"]
       13 SETTABLEKS                       R1 R0 K7 ["AskInput"]
       15 LOADK                            R1 K8 ["insert_asset"]
       16 SETTABLEKS                       R1 R0 K9 ["AssetInsert"]
       18 LOADK                            R1 K10 ["search_asset"]
       19 SETTABLEKS                       R1 R0 K11 ["AssetSearch"]
       21 LOADK                            R1 K12 ["auto_setup_avatar"]
       22 SETTABLEKS                       R1 R0 K13 ["AvatarAutoSetup"]
       24 LOADK                            R1 K14 ["generate_avatar"]
       25 SETTABLEKS                       R1 R0 K15 ["AvatarGen"]
       27 LOADK                            R1 K16 ["get_best_practices"]
       28 SETTABLEKS                       R1 R0 K17 ["BestPractices"]
       30 LOADK                            R1 K18 ["manage_branches"]
       31 SETTABLEKS                       R1 R0 K19 ["BranchService"]
       33 LOADK                            R1 K20 ["capture_plugin_gui"]
       34 SETTABLEKS                       R1 R0 K21 ["CapturePluginGui"]
       36 LOADK                            R1 K22 ["character_navigation"]
       37 SETTABLEKS                       R1 R0 K23 ["CharacterNavigation"]
       39 LOADK                            R1 K24 ["close_place"]
       40 SETTABLEKS                       R1 R0 K25 ["ClosePlace"]
       42 LOADK                            R1 K26 ["complete_todo_items"]
       43 SETTABLEKS                       R1 R0 K27 ["CompleteTodoItems"]
       45 LOADK                            R1 K28 ["create_skill"]
       46 SETTABLEKS                       R1 R0 K29 ["CreateSkill"]
       48 LOADK                            R1 K30 ["edit_skill"]
       49 SETTABLEKS                       R1 R0 K31 ["EditSkill"]
       51 LOADK                            R1 K32 ["execute_luau"]
       52 SETTABLEKS                       R1 R0 K33 ["ExecuteLuau"]
       54 LOADK                            R1 K34 ["script_search"]
       55 SETTABLEKS                       R1 R0 K35 ["FileSearch"]
       57 LOADK                            R1 K36 ["finalize_plan"]
       58 SETTABLEKS                       R1 R0 K37 ["FinalizePlan"]
       60 LOADK                            R1 K38 ["from_history"]
       61 SETTABLEKS                       R1 R0 K39 ["FromHistory"]
       63 LOADK                            R1 K40 ["search_game_tree"]
       64 SETTABLEKS                       R1 R0 K41 ["GameTree"]
       66 LOADK                            R1 K42 ["generate_scene"]
       67 SETTABLEKS                       R1 R0 K43 ["GenerateScene"]
       69 LOADK                            R1 K44 ["get_console_output"]
       70 SETTABLEKS                       R1 R0 K45 ["GetConsoleOutput"]
       72 LOADK                            R1 K46 ["get_permissions"]
       73 SETTABLEKS                       R1 R0 K47 ["GetPermissions"]
       75 LOADK                            R1 K48 ["get_studio_state"]
       76 SETTABLEKS                       R1 R0 K49 ["GetStudioState"]
       78 LOADK                            R1 K50 ["script_grep"]
       79 SETTABLEKS                       R1 R0 K51 ["GrepSearch"]
       81 LOADK                            R1 K52 ["http_get"]
       82 SETTABLEKS                       R1 R0 K53 ["HttpGet"]
       84 LOADK                            R1 K54 ["inspect_instance"]
       85 SETTABLEKS                       R1 R0 K55 ["InspectInstance"]
       87 LOADK                            R1 K56 ["wait_job_finished"]
       88 SETTABLEKS                       R1 R0 K57 ["JobWait"]
       90 LOADK                            R1 K58 ["list_place"]
       91 SETTABLEKS                       R1 R0 K59 ["ListPlace"]
       93 LOADK                            R1 K60 ["list_plugin_actions"]
       94 SETTABLEKS                       R1 R0 K61 ["ListPluginActions"]
       96 LOADK                            R1 K62 ["list_plugin_guis"]
       97 SETTABLEKS                       R1 R0 K63 ["ListPluginGuis"]
       99 LOADK                            R1 K64 ["list_roblox_studios"]
      100 SETTABLEKS                       R1 R0 K65 ["ListRobloxStudios"]
      102 LOADK                            R1 K66 ["list_skills"]
      103 SETTABLEKS                       R1 R0 K67 ["ListSkills"]
      105 LOADK                            R1 K68 ["generate_material"]
      106 SETTABLEKS                       R1 R0 K69 ["MaterialGen"]
      108 LOADK                            R1 K70 ["generate_mesh"]
      109 SETTABLEKS                       R1 R0 K71 ["MeshGen"]
      111 LOADK                            R1 K72 ["multi_edit"]
      112 SETTABLEKS                       R1 R0 K73 ["MultiEdit"]
      114 LOADK                            R1 K74 ["multi_player_agents_communication"]
      115 SETTABLEKS                       R1 R0 K75 ["MultiPlayerAgentsCommunication"]
      117 LOADK                            R1 K76 ["open_cloud_invoke"]
      118 SETTABLEKS                       R1 R0 K77 ["OpenCloudInvoke"]
      120 LOADK                            R1 K78 ["open_place"]
      121 SETTABLEKS                       R1 R0 K79 ["OpenPlace"]
      123 LOADK                            R1 K80 ["look"]
      124 SETTABLEKS                       R1 R0 K81 ["PlaytestLook"]
      126 LOADK                            R1 K82 ["generate_procedural_model"]
      127 SETTABLEKS                       R1 R0 K83 ["PrimitiveGen"]
      129 LOADK                            R1 K84 ["ask_questions"]
      130 SETTABLEKS                       R1 R0 K85 ["QuestionAnswer"]
      132 LOADK                            R1 K86 ["script_read"]
      133 SETTABLEKS                       R1 R0 K87 ["ReadFile"]
      135 LOADK                            R1 K88 ["request_permission_change"]
      136 SETTABLEKS                       R1 R0 K89 ["RequestPermissionChange"]
      138 LOADK                            R1 K90 ["save_place"]
      139 SETTABLEKS                       R1 R0 K91 ["SavePlace"]
      141 LOADK                            R1 K92 ["screen_capture"]
      142 SETTABLEKS                       R1 R0 K93 ["ScreenCapture"]
      144 LOADK                            R1 K94 ["segment_mesh"]
      145 SETTABLEKS                       R1 R0 K95 ["SegmentMesh"]
      147 LOADK                            R1 K96 ["skill"]
      148 SETTABLEKS                       R1 R0 K97 ["Skill"]
      150 LOADK                            R1 K98 ["start_multi_player_agents"]
      151 SETTABLEKS                       R1 R0 K99 ["StartMultiPlayerAgents"]
      153 LOADK                            R1 K100 ["start_stop_play"]
      154 SETTABLEKS                       R1 R0 K101 ["StartStopPlay"]
      156 LOADK                            R1 K102 ["stop_multi_player_agents"]
      157 SETTABLEKS                       R1 R0 K103 ["StopMultiPlayerAgents"]
      159 LOADK                            R1 K104 ["store_image"]
      160 SETTABLEKS                       R1 R0 K105 ["StoreImage"]
      162 LOADK                            R1 K106 ["subagent"]
      163 SETTABLEKS                       R1 R0 K107 ["Subagent"]
      165 LOADK                            R1 K108 ["submit_feedback"]
      166 SETTABLEKS                       R1 R0 K109 ["SubmitFeedback"]
      168 LOADK                            R1 K110 ["generate_texture"]
      169 SETTABLEKS                       R1 R0 K111 ["TextureGen"]
      171 LOADK                            R1 K112 ["update_plan"]
      172 SETTABLEKS                       R1 R0 K113 ["UpdatePlan"]
      174 LOADK                            R1 K114 ["upload_image"]
      175 SETTABLEKS                       R1 R0 K115 ["UploadImage"]
      177 LOADK                            R1 K116 ["user_keyboard_input"]
      178 SETTABLEKS                       R1 R0 K117 ["UserKeyboardInput"]
      180 LOADK                            R1 K118 ["user_mouse_input"]
      181 SETTABLEKS                       R1 R0 K119 ["UserMouseInput"]
      183 LOADK                            R1 K120 ["video_capture"]
      184 SETTABLEKS                       R1 R0 K121 ["VideoCapture"]
      186 LOADK                            R1 K122 ["wait_for_multi_player_agents_communication"]
      187 SETTABLEKS                       R1 R0 K123 ["WaitForMultiPlayerAgentsCommunication"]
      189 LOADK                            R1 K124 ["cloud_execute_luau"]
      190 SETTABLEKS                       R1 R0 K125 ["CloudExecuteLuau"]
      192 DUPCLOSURE                       R1 K126 [PROTO_0]
      193 CAPTURE                          VAL R0
      194 DUPCLOSURE                       R2 K127 [PROTO_3]
      195 CAPTURE                          VAL R0
      196 SETTABLEKS                       R2 R0 K128 ["replaceTokens"]
      198 GETIMPORT                        R2 K131 [table.freeze]
      200 MOVE                             R3 R0
      201 CALL                             R2 1 -1
      202 RETURN                           R2 -1
