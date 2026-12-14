PROTO_0:
        0 LOADB                            R1 0
        1 JUMPIFEQKNIL                     R0 ; [+7]
        3 GETUPVAL                         R3 0
        4 GETTABLE                         R2 R3 R0
        5 JUMPIFEQKB                       R2 TRUE ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantEditDataModelDuringPlay"]
        3 JUMPIFNOT                        R1 ; [+9]
        4 LOADB                            R1 0
        5 JUMPIFEQKNIL                     R0 ; [+7]
        7 GETUPVAL                         R3 1
        8 GETTABLE                         R2 R3 R0
        9 JUMPIFEQKB                       R2 TRUE ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

PROTO_2:
        0 JUMPIFNOT                        R1 ; [+3]
        1 LENGTH                           R4 R1
        2 JUMPIFNOTEQKN                    R4 K0 [0] ; [+3]
        4 LOADNIL                          R4
        5 RETURN                           R4 1
        6 JUMPIF                           R0 ; [+11]
        7 JUMPIFNOT                        R3 ; [+5]
        8 GETUPVAL                         R5 0
        9 GETTABLE                         R4 R5 R3
       10 JUMPIFNOT                        R4 ; [+2]
       11 LOADNIL                          R4
       12 RETURN                           R4 1
       13 GETIMPORT                        R4 K2 [error]
       15 LOADK                            R5 K3 ["datamodel_type is required"]
       16 LOADN                            R6 0
       17 CALL                             R4 2 0
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K4 ["Types"]
       21 GETTABLE                         R4 R5 R0
       22 JUMPIFNOTEQKNIL                  R4 ; [+10]
       24 GETIMPORT                        R4 K2 [error]
       26 LOADK                            R5 K5 ["Invalid datamodel_type: %*"]
       27 MOVE                             R7 R0
       28 NAMECALL                         R5 R5 K6 ["format"]
       30 CALL                             R5 2 1
       31 LOADN                            R6 0
       32 CALL                             R4 2 0
       33 LOADB                            R4 0
       34 MOVE                             R5 R1
       35 LOADNIL                          R6
       36 LOADNIL                          R7
       37 FORGPREP                         R5
       38 JUMPIFNOTEQ                      R0 R9 ; [+3]
       40 LOADB                            R4 1
       41 JUMP                             ; [+2]
       42 FORGLOOP                         R5 2 ; [-5]
       44 JUMPIF                           R4 ; [+9]
       45 GETIMPORT                        R5 K2 [error]
       47 LOADK                            R6 K7 ["This tool is not available in the %* datamodel."]
       48 MOVE                             R8 R0
       49 NAMECALL                         R6 R6 K6 ["format"]
       51 CALL                             R6 2 1
       52 LOADN                            R7 0
       53 CALL                             R5 2 0
       54 GETUPVAL                         R5 1
       55 GETTABLEKS                       R5 R5 K4 ["Types"]
       57 GETTABLEKS                       R5 R5 K8 ["Standalone"]
       59 JUMPIFNOTEQ                      R0 R5 ; [+15]
       61 GETUPVAL                         R5 2
       62 GETTABLEKS                       R5 R5 K9 ["get"]
       64 CALL                             R5 0 1
       65 GETTABLEKS                       R5 R5 K10 ["hasInternalPermission"]
       67 CALL                             R5 0 1
       68 JUMPIF                           R5 ; [+5]
       69 GETIMPORT                        R5 K2 [error]
       71 LOADK                            R6 K11 ["Standalone datamodel is only available for internal users"]
       72 LOADN                            R7 0
       73 CALL                             R5 2 0
       74 RETURN                           R0 1
       75 GETUPVAL                         R5 2
       76 GETTABLEKS                       R5 R5 K9 ["get"]
       78 CALL                             R5 0 1
       79 GETTABLEKS                       R5 R5 K12 ["getStudioPlayState"]
       81 CALL                             R5 0 1
       82 JUMPIFNOT                        R5 ; [+46]
       83 LOADB                            R6 0
       84 GETUPVAL                         R7 1
       85 GETTABLEKS                       R7 R7 K4 ["Types"]
       87 GETTABLEKS                       R7 R7 K13 ["Edit"]
       89 JUMPIFNOTEQ                      R0 R7 ; [+14]
       91 GETUPVAL                         R6 3
       92 GETTABLEKS                       R6 R6 K14 ["FFlagAssistantEditDataModelDuringPlay"]
       94 JUMPIFNOT                        R6 ; [+9]
       95 LOADB                            R6 0
       96 JUMPIFEQKNIL                     R3 ; [+7]
       98 GETUPVAL                         R8 4
       99 GETTABLE                         R7 R8 R3
      100 JUMPIFEQKB                       R7 TRUE ; [+2]
      102 LOADB                            R6 0 +1
      103 LOADB                            R6 1
      104 GETUPVAL                         R7 1
      105 GETTABLEKS                       R7 R7 K4 ["Types"]
      107 GETTABLEKS                       R7 R7 K15 ["Client"]
      109 JUMPIFEQ                         R0 R7 ; [+35]
      111 GETUPVAL                         R7 1
      112 GETTABLEKS                       R7 R7 K4 ["Types"]
      114 GETTABLEKS                       R7 R7 K16 ["Server"]
      116 JUMPIFEQ                         R0 R7 ; [+28]
      118 JUMPIF                           R6 ; [+26]
      119 GETIMPORT                        R7 K2 [error]
      121 LOADK                            R8 K17 ["%* datamodel is not available in Play mode"]
      122 MOVE                             R10 R0
      123 NAMECALL                         R8 R8 K6 ["format"]
      125 CALL                             R8 2 1
      126 LOADN                            R9 0
      127 CALL                             R7 2 0
      128 RETURN                           R0 1
      129 GETUPVAL                         R6 1
      130 GETTABLEKS                       R6 R6 K4 ["Types"]
      132 GETTABLEKS                       R6 R6 K13 ["Edit"]
      134 JUMPIFEQ                         R0 R6 ; [+10]
      136 GETIMPORT                        R6 K2 [error]
      138 LOADK                            R7 K18 ["%* datamodel is not available in Edit mode"]
      139 MOVE                             R9 R0
      140 NAMECALL                         R7 R7 K6 ["format"]
      142 CALL                             R7 2 1
      143 LOADN                            R8 0
      144 CALL                             R6 2 0
      145 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["DataModelType"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Guest"]
       18 GETTABLEKS                       R3 R3 K9 ["Environment"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Flags"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["Tools"]
       30 GETTABLEKS                       R5 R5 K12 ["ToolTypes"]
       32 CALL                             R4 1 1
       33 GETTABLEKS                       R5 R4 K13 ["ToolNames"]
       35 NEWTABLE                         R6 8 0
       37 GETTABLEKS                       R7 R5 K14 ["AssetInsert"]
       39 LOADB                            R8 1
       40 SETTABLE                         R8 R6 R7
       41 GETTABLEKS                       R7 R5 K15 ["ExecuteLuau"]
       43 LOADB                            R8 1
       44 SETTABLE                         R8 R6 R7
       45 GETTABLEKS                       R7 R5 K16 ["FileSearch"]
       47 LOADB                            R8 1
       48 SETTABLE                         R8 R6 R7
       49 GETTABLEKS                       R7 R5 K17 ["GameTree"]
       51 LOADB                            R8 1
       52 SETTABLE                         R8 R6 R7
       53 GETTABLEKS                       R7 R5 K18 ["GrepSearch"]
       55 LOADB                            R8 1
       56 SETTABLE                         R8 R6 R7
       57 GETTABLEKS                       R7 R5 K19 ["InspectInstance"]
       59 LOADB                            R8 1
       60 SETTABLE                         R8 R6 R7
       61 GETTABLEKS                       R7 R5 K20 ["MultiEdit"]
       63 LOADB                            R8 1
       64 SETTABLE                         R8 R6 R7
       65 GETTABLEKS                       R7 R5 K21 ["ReadFile"]
       67 LOADB                            R8 1
       68 SETTABLE                         R8 R6 R7
       69 NEWTABLE                         R7 8 0
       71 GETTABLEKS                       R8 R5 K14 ["AssetInsert"]
       73 LOADB                            R9 1
       74 SETTABLE                         R9 R7 R8
       75 GETTABLEKS                       R8 R5 K16 ["FileSearch"]
       77 LOADB                            R9 1
       78 SETTABLE                         R9 R7 R8
       79 GETTABLEKS                       R8 R5 K18 ["GrepSearch"]
       81 LOADB                            R9 1
       82 SETTABLE                         R9 R7 R8
       83 GETTABLEKS                       R8 R5 K19 ["InspectInstance"]
       85 LOADB                            R9 1
       86 SETTABLE                         R9 R7 R8
       87 GETTABLEKS                       R8 R5 K21 ["ReadFile"]
       89 LOADB                            R9 1
       90 SETTABLE                         R9 R7 R8
       91 DUPCLOSURE                       R8 K22 [PROTO_0]
       92 CAPTURE                          VAL R6
       93 DUPCLOSURE                       R9 K23 [PROTO_1]
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R6
       96 DUPCLOSURE                       R10 K24 [PROTO_2]
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R1
       99 CAPTURE                          VAL R2
      100 CAPTURE                          VAL R3
      101 CAPTURE                          VAL R6
      102 DUPTABLE                         R11 K28 [{"checkAndGetTargetDataModel", "isEditAvailableDuringPlay", "isEditDuringPlayTool"}]
      103 SETTABLEKS                       R10 R11 K25 ["checkAndGetTargetDataModel"]
      105 SETTABLEKS                       R9 R11 K26 ["isEditAvailableDuringPlay"]
      107 SETTABLEKS                       R8 R11 K27 ["isEditDuringPlayTool"]
      109 RETURN                           R11 1
