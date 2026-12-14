PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 MOVE                             R3 R0
        3 NAMECALL                         R1 R1 K0 ["addText"]
        5 CALL                             R1 2 1
        6 LOADB                            R3 1
        7 NAMECALL                         R1 R1 K1 ["setError"]
        9 CALL                             R1 2 1
       10 NAMECALL                         R1 R1 K2 ["build"]
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFocusedDataModelType"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["Types"]
        7 GETTABLEKS                       R2 R2 K2 ["Unknown"]
        9 JUMPIFNOTEQ                      R1 R2 ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tools"]
        3 GETTABLEKS                       R0 R0 K1 ["placeSession"]
        5 GETTABLEKS                       R0 R0 K2 ["closePlaceAsync"]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 JUMPIFNOT                        R0 ; [+1]
        8 RETURN                           R0 0
        9 FASTCALL1                        TOSTRING R1 ; [+3]
       10 MOVE                             R3 R1
       11 GETIMPORT                        R2 K3 [tostring]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [string.find]
       16 MOVE                             R4 R2
       17 LOADK                            R5 K7 ["SaveDialogPending"]
       18 LOADN                            R6 1
       19 LOADB                            R7 1
       20 CALL                             R3 4 1
       21 JUMPIFNOT                        R3 ; [+3]
       22 LOADB                            R3 1
       23 SETUPVAL                         R3 2
       24 RETURN                           R0 0
       25 SETUPVAL                         R2 3
       26 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R1
        1 LOADB                            R2 0
        2 GETIMPORT                        R3 K2 [task.spawn]
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          REF R2
        8 CAPTURE                          REF R1
        9 CALL                             R3 1 0
       10 GETIMPORT                        R4 K6 [os.clock]
       12 CALL                             R4 0 1
       13 ADDK                             R3 R4 K3 [60]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K7 ["getFocusedDataModelType"]
       17 CALL                             R5 0 1
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K8 ["Types"]
       21 GETTABLEKS                       R6 R6 K9 ["Unknown"]
       23 JUMPIFNOTEQ                      R5 R6 ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 JUMPIFNOT                        R4 ; [+74]
       28 JUMPIFNOT                        R1 ; [+9]
       29 GETUPVAL                         R4 2
       30 LOADK                            R5 K10 ["Failed to close the place: %*"]
       31 MOVE                             R7 R1
       32 NAMECALL                         R5 R5 K11 ["format"]
       34 CALL                             R5 2 1
       35 CALL                             R4 1 -1
       36 CLOSEUPVALS                      R1
       37 RETURN                           R4 -1
       38 GETIMPORT                        R4 K6 [os.clock]
       40 CALL                             R4 0 1
       41 JUMPIFNOTLE                      R3 R4 ; [+55]
       43 JUMPIFNOT                        R2 ; [+26]
       44 GETUPVAL                         R5 3
       45 JUMPIFNOT                        R5 ; [+2]
       46 LOADK                            R4 K12 [", or pass discard_unsaved_changes=true to lose the changes"]
       47 JUMP                             ; [+1]
       48 LOADK                            R4 K13 [""]
       49 LOADK                            R5 K14 ["call %* (it works while the prompt is up), then %* again%*"]
       50 GETUPVAL                         R7 4
       51 GETTABLEKS                       R7 R7 K15 ["SavePlace"]
       53 GETUPVAL                         R8 4
       54 GETTABLEKS                       R8 R8 K16 ["ClosePlace"]
       56 MOVE                             R9 R4
       57 NAMECALL                         R5 R5 K11 ["format"]
       59 CALL                             R5 4 1
       60 GETUPVAL                         R6 2
       61 LOADK                            R7 K17 ["The place is still open after %* seconds. Studio's save prompt may still be waiting for the user, or the save didn't complete. To finish closing, %*."]
       62 LOADN                            R9 60
       63 MOVE                             R10 R5
       64 NAMECALL                         R7 R7 K11 ["format"]
       66 CALL                             R7 3 1
       67 CALL                             R6 1 -1
       68 CLOSEUPVALS                      R1
       69 RETURN                           R6 -1
       70 GETUPVAL                         R5 3
       71 JUMPIFNOT                        R5 ; [+8]
       72 LOADK                            R4 K18 ["save it with %* or pass discard_unsaved_changes=true"]
       73 GETUPVAL                         R6 4
       74 GETTABLEKS                       R6 R6 K15 ["SavePlace"]
       76 NAMECALL                         R4 R4 K11 ["format"]
       78 CALL                             R4 2 1
       79 JUMP                             ; [+7]
       80 LOADK                            R4 K19 ["the user must answer it, or save first with %*"]
       81 GETUPVAL                         R6 4
       82 GETTABLEKS                       R6 R6 K15 ["SavePlace"]
       84 NAMECALL                         R4 R4 K11 ["format"]
       86 CALL                             R4 2 1
       87 GETUPVAL                         R5 2
       88 LOADK                            R6 K20 ["The place did not close within %* seconds. If it has unsaved changes, a save prompt may be showing: %*."]
       89 LOADN                            R8 60
       90 MOVE                             R9 R4
       91 NAMECALL                         R6 R6 K11 ["format"]
       93 CALL                             R6 3 1
       94 CALL                             R5 1 -1
       95 CLOSEUPVALS                      R1
       96 RETURN                           R5 -1
       97 GETIMPORT                        R4 K22 [task.wait]
       99 LOADK                            R5 K23 [0.5]
      100 CALL                             R4 1 0
      101 JUMPBACK                         ; [-88]
      102 GETUPVAL                         R4 5
      103 CALL                             R4 0 1
      104 GETUPVAL                         R6 6
      105 DUPTABLE                         R8 K26 [{["closed"] = True}]
      106 NAMECALL                         R6 R6 K27 ["JSONEncode"]
      108 CALL                             R6 2 -1
      109 NAMECALL                         R4 R4 K28 ["addText"]
      111 CALL                             R4 -1 1
      112 NAMECALL                         R4 R4 K29 ["build"]
      114 CALL                             R4 1 -1
      115 CLOSEUPVALS                      R1
      116 RETURN                           R4 -1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["discard_unsaved_changes"]
        2 JUMPIFEQKNIL                     R1 ; [+13]
        4 GETTABLEKS                       R2 R0 K0 ["discard_unsaved_changes"]
        6 FASTCALL1                        TYPEOF R2 ; [+2]
        7 GETIMPORT                        R1 K2 [typeof]
        9 CALL                             R1 1 1
       10 JUMPIFEQKS                       R1 K3 ["boolean"] ; [+5]
       12 GETUPVAL                         R1 0
       13 LOADK                            R2 K4 ["discard_unsaved_changes must be a boolean"]
       14 CALL                             R1 1 -1
       15 RETURN                           R1 -1
       16 GETTABLEKS                       R1 R0 K0 ["discard_unsaved_changes"]
       18 JUMPIFNOTEQKB                    R1 TRUE ; [+7]
       20 GETUPVAL                         R1 1
       21 JUMPIF                           R1 ; [+4]
       22 GETUPVAL                         R1 0
       23 LOADK                            R2 K5 ["discard_unsaved_changes is not supported"]
       24 CALL                             R1 1 -1
       25 RETURN                           R1 -1
       26 GETUPVAL                         R1 2
       27 JUMPIFNOT                        R1 ; [+10]
       28 GETUPVAL                         R1 0
       29 LOADK                            R2 K6 ["%* is already closing the place. Wait for it to return."]
       30 GETUPVAL                         R4 3
       31 GETTABLEKS                       R4 R4 K7 ["ClosePlace"]
       33 NAMECALL                         R2 R2 K8 ["format"]
       35 CALL                             R2 2 1
       36 CALL                             R1 1 -1
       37 RETURN                           R1 -1
       38 GETUPVAL                         R2 4
       39 GETTABLEKS                       R2 R2 K9 ["getFocusedDataModelType"]
       41 CALL                             R2 0 1
       42 GETUPVAL                         R3 5
       43 GETTABLEKS                       R3 R3 K10 ["Types"]
       45 GETTABLEKS                       R3 R3 K11 ["Unknown"]
       47 JUMPIFNOTEQ                      R2 R3 ; [+2]
       49 LOADB                            R1 0 +1
       50 LOADB                            R1 1
       51 JUMPIF                           R1 ; [+14]
       52 GETUPVAL                         R1 6
       53 CALL                             R1 0 1
       54 GETUPVAL                         R3 7
       55 DUPTABLE                         R5 K14 [{["closed"] = True}]
       56 NAMECALL                         R3 R3 K15 ["JSONEncode"]
       58 CALL                             R3 2 -1
       59 NAMECALL                         R1 R1 K16 ["addText"]
       61 CALL                             R1 -1 1
       62 NAMECALL                         R1 R1 K17 ["build"]
       64 CALL                             R1 1 -1
       65 RETURN                           R1 -1
       66 LOADB                            R1 1
       67 SETUPVAL                         R1 2
       68 GETUPVAL                         R2 8
       69 GETUPVAL                         R3 1
       70 JUMPIFNOT                        R3 ; [+6]
       71 GETTABLEKS                       R4 R0 K0 ["discard_unsaved_changes"]
       73 JUMPIFEQKB                       R4 TRUE ; [+2]
       75 LOADB                            R3 0 +1
       76 LOADB                            R3 1
       77 FASTPCALL                        pcall 2 ; [+2]
       78 GETIMPORT                        R1 K19 [pcall]
       80 CALL                             R1 2 2
       81 LOADB                            R3 0
       82 SETUPVAL                         R3 2
       83 JUMPIF                           R1 ; [+5]
       84 GETIMPORT                        R3 K21 [error]
       86 MOVE                             R4 R2
       87 LOADN                            R5 0
       88 CALL                             R3 2 0
       89 RETURN                           R2 1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantMcpClosePlaceDiscardUnsaved"]
        5 LOADB                            R3 0
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          VAL R1
        8 CAPTURE                          UPVAL U1
        9 NEWCLOSURE                       R5 P1
       10 CAPTURE                          VAL R1
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 NEWCLOSURE                       R6 P2
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          VAL R2
       20 CAPTURE                          REF R3
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          VAL R1
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          VAL R5
       27 JUMPIFNOT                        R2 ; [+8]
       28 LOADK                            R7 K2 ["save first with %*, or pass discard_unsaved_changes=true to lose them."]
       29 GETUPVAL                         R9 3
       30 GETTABLEKS                       R9 R9 K3 ["SavePlace"]
       32 NAMECALL                         R7 R7 K4 ["format"]
       34 CALL                             R7 2 1
       35 JUMP                             ; [+7]
       36 LOADK                            R7 K5 ["save first with %* to skip the prompt."]
       37 GETUPVAL                         R9 3
       38 GETTABLEKS                       R9 R9 K3 ["SavePlace"]
       40 NAMECALL                         R7 R7 K4 ["format"]
       42 CALL                             R7 2 1
       43 GETUPVAL                         R9 0
       44 GETTABLEKS                       R9 R9 K6 ["FFlagAssistantMcpListPlaceTool"]
       46 JUMPIFNOT                        R9 ; [+11]
       47 LOADK                            R8 K7 ["%* and %* work"]
       48 GETUPVAL                         R10 3
       49 GETTABLEKS                       R10 R10 K8 ["ListPlace"]
       51 GETUPVAL                         R11 3
       52 GETTABLEKS                       R11 R11 K9 ["OpenPlace"]
       54 NAMECALL                         R8 R8 K4 ["format"]
       56 CALL                             R8 3 1
       57 JUMP                             ; [+7]
       58 LOADK                            R8 K10 ["%* works"]
       59 GETUPVAL                         R10 3
       60 GETTABLEKS                       R10 R10 K9 ["OpenPlace"]
       62 NAMECALL                         R8 R8 K4 ["format"]
       64 CALL                             R8 2 1
       65 GETUPVAL                         R9 6
       66 GETTABLEKS                       R9 R9 K11 ["define"]
       68 CALL                             R9 0 1
       69 GETUPVAL                         R11 3
       70 GETTABLEKS                       R11 R11 K12 ["ClosePlace"]
       72 NAMECALL                         R9 R9 K13 ["setName"]
       74 CALL                             R9 2 1
       75 LOADK                            R11 K14 ["Closes the place open in this Studio and returns to the start page, so %* again. Team Create places keep their changes. Other unsaved changes bring up Studio's save prompt, and this waits up to %* seconds for the user to answer it; %* Closing a place can give this Studio a new studio_id: %* lists the current one."]
       76 MOVE                             R13 R8
       77 LOADN                            R14 60
       78 MOVE                             R15 R7
       79 GETUPVAL                         R16 3
       80 GETTABLEKS                       R16 R16 K15 ["ListRobloxStudios"]
       82 NAMECALL                         R11 R11 K4 ["format"]
       84 CALL                             R11 5 1
       85 NAMECALL                         R9 R9 K16 ["setDescription"]
       87 CALL                             R9 2 1
       88 LOADK                            R11 K17 ["Close Place"]
       89 NAMECALL                         R9 R9 K18 ["setTitle"]
       91 CALL                             R9 2 1
       92 JUMPIFNOT                        R2 ; [+6]
       93 LOADK                            R12 K19 ["discard_unsaved_changes"]
       94 DUPTABLE                         R13 K24 [{["type"] = "boolean", ["description"] = "Close without Studio's save prompt, losing unsaved changes. Only pass this when the user has explicitly said to lose unsaved changes. Defaults to false."}]
       95 NAMECALL                         R10 R9 K25 ["addOptionalArgument"]
       97 CALL                             R10 3 1
       98 MOVE                             R9 R10
       99 DUPTABLE                         R12 K33 [{["title"] = "Close Place", ["readOnlyHint"] = False, ["destructiveHint"] = True, ["idempotentHint"] = True, ["openWorldHint"] = False}]
      100 NAMECALL                         R10 R9 K34 ["setAnnotations"]
      102 CALL                             R10 2 1
      103 MOVE                             R12 R6
      104 NAMECALL                         R10 R10 K35 ["setHandler"]
      106 CALL                             R10 2 1
      107 NAMECALL                         R10 R10 K36 ["build"]
      109 CALL                             R10 1 1
      110 DUPTABLE                         R11 K38 [{"definition"}]
      111 SETTABLEKS                       R10 R11 K37 ["definition"]
      113 CLOSEUPVALS                      R3
      114 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Util"]
       17 GETTABLEKS                       R3 R3 K11 ["DataModelType"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Flags"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K9 [require]
       27 GETTABLEKS                       R5 R0 K13 ["Parent"]
       29 GETTABLEKS                       R5 R5 K14 ["ModelContextProtocol"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K9 [require]
       34 GETTABLEKS                       R6 R0 K15 ["Tools"]
       36 GETTABLEKS                       R6 R6 K16 ["ToolTypes"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R4 K10 ["Util"]
       41 GETTABLEKS                       R6 R6 K17 ["ToolBuilder"]
       43 GETTABLEKS                       R7 R4 K10 ["Util"]
       45 GETTABLEKS                       R7 R7 K18 ["ToolResult"]
       47 GETTABLEKS                       R8 R5 K19 ["ToolNames"]
       49 DUPCLOSURE                       R9 K20 [PROTO_0]
       50 CAPTURE                          VAL R7
       51 DUPCLOSURE                       R10 K21 [PROTO_6]
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R9
       55 CAPTURE                          VAL R8
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R6
       59 RETURN                           R10 1
