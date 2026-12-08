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
        0 GETUPVAL                         R6 0
        1 DUPTABLE                         R7 K13 [{"labels", "translate", "confirm", "onCancel", "onSaved", "onAction", "onChanged", "onDirtyChange", "onLoadStatus", "openLink", "log", "onTelemetry", "savePage"}]
        2 GETTABLEKS                       R8 R0 K0 ["labels"]
        4 SETTABLEKS                       R8 R7 K0 ["labels"]
        6 GETTABLEKS                       R8 R0 K1 ["translate"]
        8 SETTABLEKS                       R8 R7 K1 ["translate"]
       10 GETTABLEKS                       R8 R0 K2 ["confirm"]
       12 SETTABLEKS                       R8 R7 K2 ["confirm"]
       14 GETTABLEKS                       R8 R0 K3 ["onCancel"]
       16 SETTABLEKS                       R8 R7 K3 ["onCancel"]
       18 GETTABLEKS                       R8 R0 K4 ["onSaved"]
       20 SETTABLEKS                       R8 R7 K4 ["onSaved"]
       22 GETTABLEKS                       R8 R0 K5 ["onAction"]
       24 SETTABLEKS                       R8 R7 K5 ["onAction"]
       26 GETTABLEKS                       R8 R0 K6 ["onChanged"]
       28 SETTABLEKS                       R8 R7 K6 ["onChanged"]
       30 GETTABLEKS                       R8 R0 K7 ["onDirtyChange"]
       32 SETTABLEKS                       R8 R7 K7 ["onDirtyChange"]
       34 GETTABLEKS                       R8 R0 K8 ["onLoadStatus"]
       36 SETTABLEKS                       R8 R7 K8 ["onLoadStatus"]
       38 GETTABLEKS                       R8 R0 K9 ["openLink"]
       40 SETTABLEKS                       R8 R7 K9 ["openLink"]
       42 GETTABLEKS                       R8 R0 K10 ["log"]
       44 SETTABLEKS                       R8 R7 K10 ["log"]
       46 GETTABLEKS                       R8 R0 K11 ["onTelemetry"]
       48 SETTABLEKS                       R8 R7 K11 ["onTelemetry"]
       50 GETTABLEKS                       R8 R0 K12 ["savePage"]
       52 SETTABLEKS                       R8 R7 K12 ["savePage"]
       54 CALL                             R6 1 1
       55 GETTABLEKS                       R7 R0 K14 ["initialPage"]
       57 GETUPVAL                         R8 1
       58 GETTABLEKS                       R8 R8 K15 ["createDeferredEffect"]
       60 NEWCLOSURE                       R9 P0
       61 CAPTURE                          VAL R0
       62 CAPTURE                          VAL R6
       63 CAPTURE                          REF R7
       64 LOADK                            R10 K16 ["SduiForm.load"]
       65 CALL                             R8 2 0
       66 GETUPVAL                         R8 1
       67 GETTABLEKS                       R8 R8 K15 ["createDeferredEffect"]
       69 NEWCLOSURE                       R9 P1
       70 CAPTURE                          VAL R6
       71 LOADK                            R10 K17 ["SduiForm.dispose"]
       72 CALL                             R8 2 0
       73 DUPTABLE                         R8 K24 [{"document", "actions", "onRetry", "components", "messages", "overlayTarget", "translate"}]
       74 GETTABLEKS                       R9 R6 K18 ["document"]
       76 SETTABLEKS                       R9 R8 K18 ["document"]
       78 GETTABLEKS                       R9 R6 K19 ["actions"]
       80 SETTABLEKS                       R9 R8 K19 ["actions"]
       82 NEWCLOSURE                       R9 P2
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R0
       85 SETTABLEKS                       R9 R8 K20 ["onRetry"]
       87 GETTABLEKS                       R9 R0 K21 ["components"]
       89 SETTABLEKS                       R9 R8 K21 ["components"]
       91 GETTABLEKS                       R9 R0 K0 ["labels"]
       93 GETTABLEKS                       R9 R9 K25 ["Message"]
       95 SETTABLEKS                       R9 R8 K22 ["messages"]
       97 GETTABLEKS                       R9 R0 K23 ["overlayTarget"]
       99 SETTABLEKS                       R9 R8 K23 ["overlayTarget"]
      101 GETTABLEKS                       R9 R0 K1 ["translate"]
      103 SETTABLEKS                       R9 R8 K1 ["translate"]
      105 GETUPVAL                         R9 2
      106 GETUPVAL                         R10 3
      107 MOVE                             R11 R8
      108 MOVE                             R12 R1
      109 MOVE                             R13 R2
      110 MOVE                             R14 R3
      111 MOVE                             R15 R4
      112 MOVE                             R16 R5
      113 LOADB                            R17 0
      114 CALL                             R9 8 0
      115 CLOSEUPVALS                      R7
      116 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["BloxAdapter"]
        9 GETIMPORT                        R2 K6 [require]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R3 R2 K7 ["runtime"]
       15 GETTABLEKS                       R4 R3 K8 ["component"]
       17 GETTABLEKS                       R5 R3 K9 ["mountComponent"]
       19 GETIMPORT                        R6 K6 [require]
       21 GETTABLEKS                       R7 R0 K10 ["components"]
       23 GETTABLEKS                       R7 R7 K11 ["Form"]
       25 CALL                             R6 1 1
       26 GETIMPORT                        R7 K6 [require]
       28 GETTABLEKS                       R8 R0 K12 ["form"]
       30 GETTABLEKS                       R8 R8 K13 ["createFormSession"]
       32 CALL                             R7 1 1
       33 GETIMPORT                        R8 K6 [require]
       35 GETTABLEKS                       R9 R0 K12 ["form"]
       37 GETTABLEKS                       R9 R9 K14 ["FormLocalization"]
       39 CALL                             R8 1 1
       40 MOVE                             R9 R4
       41 DUPCLOSURE                       R10 K15 [PROTO_4]
       42 CAPTURE                          VAL R7
       43 CAPTURE                          VAL R2
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R6
       46 DUPTABLE                         R11 K18 [{["tier"] = 2}]
       47 CALL                             R9 2 1
       48 RETURN                           R9 1
