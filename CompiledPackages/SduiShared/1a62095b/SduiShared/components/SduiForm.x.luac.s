PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isActive"]
        3 JUMPIFEQKNIL                     R1 ; [+7]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["isActive"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 JUMPIFNOT                        R1 ; [+10]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K1 ["load"]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K2 ["fetchPage"]
       17 GETUPVAL                         R3 2
       18 CALL                             R1 2 0
       19 LOADNIL                          R1
       20 SETUPVAL                         R1 2
       21 LOADNIL                          R1
       22 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["dispose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["retry"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["fetchPage"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K13 [{"labels", "translate", "confirm", "onCancel", "onSaved", "onAction", "onChanged", "onDirtyChange", "onLoadStatus", "openLink", "log", "onTelemetry", "savePage"}]
        2 GETTABLEKS                       R3 R0 K0 ["labels"]
        4 SETTABLEKS                       R3 R2 K0 ["labels"]
        6 GETTABLEKS                       R3 R0 K1 ["translate"]
        8 SETTABLEKS                       R3 R2 K1 ["translate"]
       10 GETTABLEKS                       R3 R0 K2 ["confirm"]
       12 SETTABLEKS                       R3 R2 K2 ["confirm"]
       14 GETTABLEKS                       R3 R0 K3 ["onCancel"]
       16 SETTABLEKS                       R3 R2 K3 ["onCancel"]
       18 GETTABLEKS                       R3 R0 K4 ["onSaved"]
       20 SETTABLEKS                       R3 R2 K4 ["onSaved"]
       22 GETTABLEKS                       R3 R0 K5 ["onAction"]
       24 SETTABLEKS                       R3 R2 K5 ["onAction"]
       26 GETTABLEKS                       R3 R0 K6 ["onChanged"]
       28 SETTABLEKS                       R3 R2 K6 ["onChanged"]
       30 GETTABLEKS                       R3 R0 K7 ["onDirtyChange"]
       32 SETTABLEKS                       R3 R2 K7 ["onDirtyChange"]
       34 GETTABLEKS                       R3 R0 K8 ["onLoadStatus"]
       36 SETTABLEKS                       R3 R2 K8 ["onLoadStatus"]
       38 GETTABLEKS                       R3 R0 K9 ["openLink"]
       40 SETTABLEKS                       R3 R2 K9 ["openLink"]
       42 GETTABLEKS                       R3 R0 K10 ["log"]
       44 SETTABLEKS                       R3 R2 K10 ["log"]
       46 GETTABLEKS                       R3 R0 K11 ["onTelemetry"]
       48 SETTABLEKS                       R3 R2 K11 ["onTelemetry"]
       50 GETTABLEKS                       R3 R0 K12 ["savePage"]
       52 SETTABLEKS                       R3 R2 K12 ["savePage"]
       54 CALL                             R1 1 1
       55 GETTABLEKS                       R2 R0 K14 ["initialPage"]
       57 GETUPVAL                         R3 1
       58 GETTABLEKS                       R3 R3 K15 ["createDeferredEffect"]
       60 NEWCLOSURE                       R4 P0
       61 CAPTURE                          VAL R0
       62 CAPTURE                          VAL R1
       63 CAPTURE                          REF R2
       64 LOADK                            R5 K16 ["SduiForm.load"]
       65 CALL                             R3 2 0
       66 GETUPVAL                         R3 1
       67 GETTABLEKS                       R3 R3 K15 ["createDeferredEffect"]
       69 NEWCLOSURE                       R4 P1
       70 CAPTURE                          VAL R1
       71 LOADK                            R5 K17 ["SduiForm.dispose"]
       72 CALL                             R3 2 0
       73 DUPTABLE                         R3 K24 [{"document", "actions", "onRetry", "components", "messages", "overlayTarget", "translate"}]
       74 GETTABLEKS                       R4 R1 K18 ["document"]
       76 SETTABLEKS                       R4 R3 K18 ["document"]
       78 GETTABLEKS                       R4 R1 K19 ["actions"]
       80 SETTABLEKS                       R4 R3 K19 ["actions"]
       82 NEWCLOSURE                       R4 P2
       83 CAPTURE                          VAL R1
       84 CAPTURE                          VAL R0
       85 SETTABLEKS                       R4 R3 K20 ["onRetry"]
       87 GETTABLEKS                       R4 R0 K21 ["components"]
       89 SETTABLEKS                       R4 R3 K21 ["components"]
       91 GETTABLEKS                       R4 R0 K0 ["labels"]
       93 GETTABLEKS                       R4 R4 K25 ["Message"]
       95 SETTABLEKS                       R4 R3 K22 ["messages"]
       97 GETTABLEKS                       R4 R0 K23 ["overlayTarget"]
       99 SETTABLEKS                       R4 R3 K23 ["overlayTarget"]
      101 GETTABLEKS                       R4 R0 K1 ["translate"]
      103 SETTABLEKS                       R4 R3 K1 ["translate"]
      105 GETUPVAL                         R4 2
      106 GETUPVAL                         R5 3
      107 MOVE                             R6 R3
      108 CALL                             R5 1 -1
      109 CALL                             R4 -1 -1
      110 CLOSEUPVALS                      R2
      111 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K7 ["X"]
       14 GETIMPORT                        R3 K5 [require]
       16 GETTABLEKS                       R4 R0 K8 ["components"]
       18 GETTABLEKS                       R4 R4 K9 ["Form"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R0 K10 ["form"]
       25 GETTABLEKS                       R5 R5 K11 ["createFormSession"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R0 K10 ["form"]
       32 GETTABLEKS                       R6 R6 K12 ["FormLocalization"]
       34 CALL                             R5 1 1
       35 DUPCLOSURE                       R6 K13 [PROTO_4]
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R3
       40 RETURN                           R6 1
