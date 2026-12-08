PROTO_0:
        0 DUPTABLE                         R0 K3 [{"agentSpecVersion", "assistantMode", "assistantModeToolStates"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["agentSpecVersion"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["assistantMode"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["assistantModeToolStates"]
       10 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["AGENT_SPEC_VERSION_KEY"]
        4 LOADK                            R3 K1 [""]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 0
        7 LOADK                            R3 K2 ["AssistantMode"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K2 ["AssistantMode"]
       11 GETTABLEKS                       R4 R4 K3 ["Agent"]
       13 CALL                             R2 2 1
       14 GETUPVAL                         R3 0
       15 LOADK                            R4 K4 ["AssistantModeToolStates"]
       16 NEWTABLE                         R5 0 0
       18 CALL                             R3 2 1
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K5 ["useMemo"]
       22 NEWCLOSURE                       R5 P0
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R3
       26 NEWTABLE                         R6 0 3
       28 MOVE                             R7 R1
       29 MOVE                             R8 R2
       30 MOVE                             R9 R3
       31 SETLIST                          R6 R7 3 [1]
       33 CALL                             R4 2 1
       34 GETUPVAL                         R5 4
       35 GETUPVAL                         R6 5
       36 GETTABLEKS                       R6 R6 K6 ["Provider"]
       38 DUPTABLE                         R7 K8 [{"value"}]
       39 SETTABLEKS                       R4 R7 K7 ["value"]
       41 GETTABLEKS                       R8 R0 K9 ["children"]
       43 CALL                             R5 3 -1
       44 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Constants"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Parent"]
       16 GETTABLEKS                       R3 R3 K8 ["React"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Types"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K5 [require]
       26 GETTABLEKS                       R5 R0 K10 ["Hooks"]
       28 GETTABLEKS                       R5 R5 K11 ["createPersistedSetting"]
       30 CALL                             R4 1 1
       31 GETTABLEKS                       R5 R2 K12 ["createElement"]
       33 DUPTABLE                         R6 K16 [{"agentSpecVersion", "assistantMode", "assistantModeToolStates"}]
       34 DUPTABLE                         R7 K21 [{["value"] = "", ["isReady"] = False}]
       35 SETTABLEKS                       R7 R6 K13 ["agentSpecVersion"]
       37 DUPTABLE                         R7 K22 [{["isReady"] = False}]
       38 SETTABLEKS                       R7 R6 K14 ["assistantMode"]
       40 NEWTABLE                         R7 0 0
       42 SETTABLEKS                       R7 R6 K15 ["assistantModeToolStates"]
       44 GETTABLEKS                       R7 R2 K23 ["createContext"]
       46 MOVE                             R8 R6
       47 CALL                             R7 1 1
       48 DUPCLOSURE                       R8 K24 [PROTO_1]
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R7
       55 DUPTABLE                         R9 K27 [{"Context", "Provider"}]
       56 SETTABLEKS                       R7 R9 K25 ["Context"]
       58 SETTABLEKS                       R8 R9 K26 ["Provider"]
       60 RETURN                           R9 1
