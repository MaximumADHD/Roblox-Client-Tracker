PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getStudioState"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["isEnabled"]
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+12]
        9 JUMPIFNOT                        R0 ; [+11]
       10 GETTABLEKS                       R2 R0 K2 ["include_team_tests"]
       12 JUMPIFNOT                        R2 ; [+8]
       13 MOVE                             R2 R1
       14 LOADK                            R3 K3 ["\n"]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K4 ["formatStateAsync"]
       18 GETUPVAL                         R5 0
       19 CALL                             R4 1 1
       20 CONCAT                           R1 R2 R4
       21 GETUPVAL                         R2 2
       22 CALL                             R2 0 1
       23 MOVE                             R4 R1
       24 NAMECALL                         R2 R2 K5 ["addText"]
       26 CALL                             R2 2 1
       27 NAMECALL                         R2 R2 K6 ["build"]
       29 CALL                             R2 1 1
       30 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["isEnabled"]
        9 CALL                             R3 0 1
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K2 ["define"]
       13 CALL                             R4 0 1
       14 GETUPVAL                         R6 3
       15 GETTABLEKS                       R6 R6 K3 ["GetStudioState"]
       17 NAMECALL                         R4 R4 K4 ["setName"]
       19 CALL                             R4 2 1
       20 JUMPIFNOT                        R3 ; [+11]
       21 LOADK                            R6 K5 ["Get the state of the studio, including current play state and available datamodel types. In a Team Create place, pass include_team_tests true to also list running Team Test sessions (session_id, name, player display names, occupancy, and joinable status) so you can join one with %*. If the studio state is not expected, please call %* tool to start or stop the play."]
       22 GETUPVAL                         R8 3
       23 GETTABLEKS                       R8 R8 K6 ["StartStopPlay"]
       25 GETUPVAL                         R9 3
       26 GETTABLEKS                       R9 R9 K6 ["StartStopPlay"]
       28 NAMECALL                         R6 R6 K7 ["format"]
       30 CALL                             R6 3 1
       31 JUMP                             ; [+7]
       32 LOADK                            R6 K8 ["Get the state of the studio, including current play state and available datamodel types. If the studio state is not expected, please call %* tool to start or stop the play."]
       33 GETUPVAL                         R8 3
       34 GETTABLEKS                       R8 R8 K6 ["StartStopPlay"]
       36 NAMECALL                         R6 R6 K7 ["format"]
       38 CALL                             R6 2 1
       39 NAMECALL                         R4 R4 K9 ["setDescription"]
       41 CALL                             R4 2 1
       42 JUMPIFNOT                        R3 ; [+15]
       43 LOADK                            R7 K10 ["include_team_tests"]
       44 DUPTABLE                         R8 K14 [{["type"] = "boolean", ["description"]}]
       45 LOADK                            R9 K15 ["When true in a Team Create place, also list running Team Test sessions (session_id, name, players, occupancy, and joinable status) and this Studio's current Team Test, for joining with %*."]
       46 GETUPVAL                         R11 3
       47 GETTABLEKS                       R11 R11 K6 ["StartStopPlay"]
       49 NAMECALL                         R9 R9 K7 ["format"]
       51 CALL                             R9 2 1
       52 SETTABLEKS                       R9 R8 K13 ["description"]
       54 NAMECALL                         R5 R4 K16 ["addOptionalArgument"]
       56 CALL                             R5 3 1
       57 MOVE                             R4 R5
       58 LOADK                            R7 K17 ["Get Studio State"]
       59 NAMECALL                         R5 R4 K18 ["setTitle"]
       61 CALL                             R5 2 1
       62 DUPTABLE                         R7 K26 [{["title"] = "Get Studio State", ["readOnlyHint"] = True, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"]}]
       63 SETTABLEKS                       R3 R7 K25 ["openWorldHint"]
       65 NAMECALL                         R5 R5 K27 ["setAnnotations"]
       67 CALL                             R5 2 1
       68 MOVE                             R7 R2
       69 NAMECALL                         R5 R5 K28 ["setHandler"]
       71 CALL                             R5 2 1
       72 NAMECALL                         R5 R5 K29 ["build"]
       74 CALL                             R5 1 1
       75 DUPTABLE                         R6 K31 [{"definition"}]
       76 SETTABLEKS                       R5 R6 K30 ["definition"]
       78 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["ModelContextProtocol"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K9 ["TeamTestPlaytest"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["ToolTypes"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K11 ["Util"]
       30 GETTABLEKS                       R4 R4 K12 ["ToolBuilder"]
       32 GETTABLEKS                       R5 R1 K11 ["Util"]
       34 GETTABLEKS                       R5 R5 K13 ["ToolResult"]
       36 GETTABLEKS                       R6 R3 K14 ["ToolNames"]
       38 DUPCLOSURE                       R7 K15 [PROTO_1]
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R6
       43 RETURN                           R7 1
