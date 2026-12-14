MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K6 [{[1] = "npc", ["Modesty"] = "modesty", ["Platform"] = "platform"}]
        2 NEWTABLE                         R1 0 2
        4 GETTABLEKS                       R2 R0 K0 ["Npc"]
        6 GETTABLEKS                       R3 R0 K2 ["Modesty"]
        8 SETLIST                          R1 R2 2 [1]
       10 NEWTABLE                         R2 0 3
       12 GETTABLEKS                       R3 R0 K0 ["Npc"]
       14 GETTABLEKS                       R4 R0 K2 ["Modesty"]
       16 GETTABLEKS                       R5 R0 K4 ["Platform"]
       18 SETLIST                          R2 R3 3 [1]
       20 DUPTABLE                         R3 K10 [{"PipelineName", "PipelineNameValues", "PipelineNameValuesWithPlatform"}]
       21 SETTABLEKS                       R0 R3 K7 ["PipelineName"]
       23 SETTABLEKS                       R1 R3 K8 ["PipelineNameValues"]
       25 SETTABLEKS                       R2 R3 K9 ["PipelineNameValuesWithPlatform"]
       27 RETURN                           R3 1
