PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["View"]
        6 DUPTABLE                         R3 K5 [{["LayoutOrder"], ["tag"] = "grow size-full-0"}]
        7 GETTABLEKS                       R4 R0 K6 ["layoutOrder"]
        9 SETTABLEKS                       R4 R3 K2 ["LayoutOrder"]
       11 DUPTABLE                         R4 K8 [{"Host"}]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K0 ["createElement"]
       15 GETUPVAL                         R6 2
       16 DUPTABLE                         R7 K13 [{"template", "Size", "AutomaticSize", "staticParams"}]
       17 GETUPVAL                         R8 3
       18 SETTABLEKS                       R8 R7 K9 ["template"]
       20 GETIMPORT                        R8 K16 [UDim2.fromScale]
       22 LOADN                            R9 1
       23 LOADN                            R10 1
       24 CALL                             R8 2 1
       25 SETTABLEKS                       R8 R7 K10 ["Size"]
       27 GETIMPORT                        R8 K19 [Enum.AutomaticSize.None]
       29 SETTABLEKS                       R8 R7 K11 ["AutomaticSize"]
       31 DUPTABLE                         R8 K38 [{"labels", "components", "overlayTarget", "fetchPage", "initialPage", "isActive", "savePage", "translate", "confirm", "onCancel", "onSaved", "onAction", "onChanged", "onDirtyChange", "onLoadStatus", "openLink", "log", "onTelemetry"}]
       32 GETTABLEKS                       R9 R0 K20 ["labels"]
       34 SETTABLEKS                       R9 R8 K20 ["labels"]
       36 GETTABLEKS                       R9 R0 K21 ["components"]
       38 SETTABLEKS                       R9 R8 K21 ["components"]
       40 GETTABLEKS                       R9 R0 K22 ["overlayTarget"]
       42 SETTABLEKS                       R9 R8 K22 ["overlayTarget"]
       44 GETTABLEKS                       R9 R0 K23 ["fetchPage"]
       46 SETTABLEKS                       R9 R8 K23 ["fetchPage"]
       48 GETTABLEKS                       R9 R0 K24 ["initialPage"]
       50 SETTABLEKS                       R9 R8 K24 ["initialPage"]
       52 GETTABLEKS                       R9 R0 K25 ["isActive"]
       54 SETTABLEKS                       R9 R8 K25 ["isActive"]
       56 GETTABLEKS                       R9 R0 K26 ["savePage"]
       58 SETTABLEKS                       R9 R8 K26 ["savePage"]
       60 GETTABLEKS                       R9 R0 K27 ["translate"]
       62 SETTABLEKS                       R9 R8 K27 ["translate"]
       64 GETTABLEKS                       R9 R0 K28 ["confirm"]
       66 SETTABLEKS                       R9 R8 K28 ["confirm"]
       68 GETTABLEKS                       R9 R0 K29 ["onCancel"]
       70 SETTABLEKS                       R9 R8 K29 ["onCancel"]
       72 GETTABLEKS                       R9 R0 K30 ["onSaved"]
       74 SETTABLEKS                       R9 R8 K30 ["onSaved"]
       76 GETTABLEKS                       R9 R0 K31 ["onAction"]
       78 SETTABLEKS                       R9 R8 K31 ["onAction"]
       80 GETTABLEKS                       R9 R0 K32 ["onChanged"]
       82 SETTABLEKS                       R9 R8 K32 ["onChanged"]
       84 GETTABLEKS                       R9 R0 K33 ["onDirtyChange"]
       86 SETTABLEKS                       R9 R8 K33 ["onDirtyChange"]
       88 GETTABLEKS                       R9 R0 K34 ["onLoadStatus"]
       90 SETTABLEKS                       R9 R8 K34 ["onLoadStatus"]
       92 GETTABLEKS                       R9 R0 K35 ["openLink"]
       94 SETTABLEKS                       R9 R8 K35 ["openLink"]
       96 GETTABLEKS                       R9 R0 K36 ["log"]
       98 SETTABLEKS                       R9 R8 K36 ["log"]
      100 GETTABLEKS                       R9 R0 K37 ["onTelemetry"]
      102 SETTABLEKS                       R9 R8 K37 ["onTelemetry"]
      104 SETTABLEKS                       R8 R7 K12 ["staticParams"]
      106 CALL                             R5 2 1
      107 SETTABLEKS                       R5 R4 K7 ["Host"]
      109 CALL                             R1 3 -1
      110 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["components"]
       25 GETTABLEKS                       R4 R4 K10 ["SduiForm"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K11 ["BloxComponents"]
       30 GETTABLEKS                       R4 R4 K12 ["BloxHost"]
       32 DUPCLOSURE                       R5 K13 [PROTO_0]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R3
       37 RETURN                           R5 1
