PROTO_0:
        0 LOADN                            R2 60
        1 JUMPIFNOTLT                      R1 R2 ; [+15]
        3 LOADK                            R4 K0 ["Plugin"]
        4 LOADK                            R5 K1 ["TeamTestRuntimeSeconds"]
        5 DUPTABLE                         R6 K3 [{"seconds"}]
        6 FASTCALL1                        TOSTRING R1 ; [+3]
        7 MOVE                             R8 R1
        8 GETIMPORT                        R7 K5 [tostring]
       10 CALL                             R7 1 1
       11 SETTABLEKS                       R7 R6 K2 ["seconds"]
       13 NAMECALL                         R2 R0 K6 ["getText"]
       15 CALL                             R2 4 -1
       16 RETURN                           R2 -1
       17 IDIVK                            R2 R1 K7 [60]
       18 LOADN                            R3 60
       19 JUMPIFNOTLT                      R2 R3 ; [+15]
       21 LOADK                            R5 K0 ["Plugin"]
       22 LOADK                            R6 K8 ["TeamTestRuntimeMinutes"]
       23 DUPTABLE                         R7 K10 [{"minutes"}]
       24 FASTCALL1                        TOSTRING R2 ; [+3]
       25 MOVE                             R9 R2
       26 GETIMPORT                        R8 K5 [tostring]
       28 CALL                             R8 1 1
       29 SETTABLEKS                       R8 R7 K9 ["minutes"]
       31 NAMECALL                         R3 R0 K6 ["getText"]
       33 CALL                             R3 4 -1
       34 RETURN                           R3 -1
       35 LOADK                            R5 K0 ["Plugin"]
       36 LOADK                            R6 K11 ["TeamTestRuntimeHours"]
       37 DUPTABLE                         R7 K13 [{"hours", "minutes"}]
       38 IDIVK                            R9 R2 K7 [60]
       39 FASTCALL1                        TOSTRING R9 ; [+2]
       40 GETIMPORT                        R8 K5 [tostring]
       42 CALL                             R8 1 1
       43 SETTABLEKS                       R8 R7 K12 ["hours"]
       45 MODK                             R9 R2 K7 [60]
       46 FASTCALL1                        TOSTRING R9 ; [+2]
       47 GETIMPORT                        R8 K5 [tostring]
       49 CALL                             R8 1 1
       50 SETTABLEKS                       R8 R7 K9 ["minutes"]
       52 NAMECALL                         R3 R0 K6 ["getText"]
       54 CALL                             R3 4 -1
       55 RETURN                           R3 -1

PROTO_1:
        0 GETTABLEKS                       R3 R1 K0 ["occupancy"]
        2 JUMPIFNOT                        R3 ; [+23]
        3 LOADK                            R6 K1 ["Plugin"]
        4 LOADK                            R7 K2 ["TeamTestOccupancy"]
        5 DUPTABLE                         R8 K5 [{"players", "capacity"}]
        6 GETTABLEKS                       R10 R3 K6 ["playerCount"]
        8 FASTCALL1                        TOSTRING R10 ; [+2]
        9 GETIMPORT                        R9 K8 [tostring]
       11 CALL                             R9 1 1
       12 SETTABLEKS                       R9 R8 K3 ["players"]
       14 GETTABLEKS                       R10 R3 K4 ["capacity"]
       16 FASTCALL1                        TOSTRING R10 ; [+2]
       17 GETIMPORT                        R9 K8 [tostring]
       19 CALL                             R9 1 1
       20 SETTABLEKS                       R9 R8 K4 ["capacity"]
       22 NAMECALL                         R4 R0 K9 ["getText"]
       24 CALL                             R4 4 1
       25 JUMP                             ; [+7]
       26 GETTABLEKS                       R6 R1 K3 ["players"]
       28 LENGTH                           R5 R6
       29 FASTCALL1                        TOSTRING R5 ; [+2]
       30 GETIMPORT                        R4 K8 [tostring]
       32 CALL                             R4 1 1
       33 LOADK                            R7 K1 ["Plugin"]
       34 LOADK                            R8 K10 ["TeamTestDetail"]
       35 DUPTABLE                         R9 K12 [{"occupancy", "runtime"}]
       36 SETTABLEKS                       R4 R9 K0 ["occupancy"]
       38 GETUPVAL                         R10 0
       39 MOVE                             R11 R0
       40 GETTABLEKS                       R14 R1 K13 ["startedAt"]
       42 SUB                              R13 R2 R14
       43 FASTCALL2K                       MATH_MAX R13 K14 ; [+4]
       45 LOADK                            R14 K14 [0]
       46 GETIMPORT                        R12 K17 [math.max]
       48 CALL                             R12 2 1
       49 CALL                             R10 2 1
       50 SETTABLEKS                       R10 R9 K11 ["runtime"]
       52 NAMECALL                         R5 R0 K9 ["getText"]
       54 CALL                             R5 4 -1
       55 RETURN                           R5 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSelectSession"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R1 K0 ["players"]
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 GETTABLEKS                       R10 R7 K1 ["displayName"]
        9 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       11 MOVE                             R9 R2
       12 GETIMPORT                        R8 K4 [table.insert]
       14 CALL                             R8 2 0
       15 FORGLOOP                         R3 2 ; [-9]
       17 LENGTH                           R4 R2
       18 JUMPIFNOTEQKN                    R4 K5 [1] ; [+9]
       20 GETTABLEKS                       R3 R0 K6 ["localization"]
       22 LOADK                            R5 K7 ["Plugin"]
       23 LOADK                            R6 K8 ["TeamTestTesterSingular"]
       24 NAMECALL                         R3 R3 K9 ["getText"]
       26 CALL                             R3 3 1
       27 JUMP                             ; [+21]
       28 LENGTH                           R4 R2
       29 LOADN                            R5 1
       30 JUMPIFNOTLT                      R5 R4 ; [+17]
       32 GETTABLEKS                       R3 R0 K6 ["localization"]
       34 LOADK                            R5 K7 ["Plugin"]
       35 LOADK                            R6 K10 ["TeamTestTestersPlural"]
       36 DUPTABLE                         R7 K12 [{"count"}]
       37 LENGTH                           R9 R2
       38 FASTCALL1                        TOSTRING R9 ; [+2]
       39 GETIMPORT                        R8 K14 [tostring]
       41 CALL                             R8 1 1
       42 SETTABLEKS                       R8 R7 K11 ["count"]
       44 NAMECALL                         R3 R3 K9 ["getText"]
       46 CALL                             R3 4 1
       47 JUMP                             ; [+1]
       48 LOADNIL                          R3
       49 DUPTABLE                         R4 K28 [{["Type"] = "Option", ["Id"], ["Text"], ["SecondaryText"], ["TooltipTitle"], ["Tooltip"], ["Enabled"], ["Checkable"] = True, ["Checked"], ["ReserveCheckmarkSpace"] = True, ["OnSelect"]}]
       50 LOADK                            R5 K29 ["TeamTest_%*"]
       51 GETTABLEKS                       R7 R1 K30 ["sessionId"]
       53 NAMECALL                         R5 R5 K31 ["format"]
       55 CALL                             R5 2 1
       56 SETTABLEKS                       R5 R4 K17 ["Id"]
       58 GETTABLEKS                       R5 R1 K32 ["name"]
       60 SETTABLEKS                       R5 R4 K18 ["Text"]
       62 GETUPVAL                         R5 0
       63 GETTABLEKS                       R6 R0 K6 ["localization"]
       65 MOVE                             R7 R1
       66 GETTABLEKS                       R8 R0 K33 ["now"]
       68 CALL                             R5 3 1
       69 SETTABLEKS                       R5 R4 K19 ["SecondaryText"]
       71 SETTABLEKS                       R3 R4 K20 ["TooltipTitle"]
       73 LENGTH                           R6 R2
       74 LOADN                            R7 0
       75 JUMPIFNOTLT                      R7 R6 ; [+7]
       77 GETIMPORT                        R5 K35 [table.concat]
       79 MOVE                             R6 R2
       80 LOADK                            R7 K36 [", "]
       81 CALL                             R5 2 1
       82 JUMP                             ; [+1]
       83 LOADNIL                          R5
       84 SETTABLEKS                       R5 R4 K21 ["Tooltip"]
       86 GETTABLEKS                       R6 R1 K37 ["joinServer"]
       88 JUMPIFNOTEQKNIL                  R6 ; [+2]
       90 LOADB                            R5 0 +1
       91 LOADB                            R5 1
       92 SETTABLEKS                       R5 R4 K22 ["Enabled"]
       94 GETTABLEKS                       R6 R1 K30 ["sessionId"]
       96 GETTABLEKS                       R7 R0 K38 ["selectedSessionId"]
       98 JUMPIFEQ                         R6 R7 ; [+2]
      100 LOADB                            R5 0 +1
      101 LOADB                            R5 1
      102 SETTABLEKS                       R5 R4 K25 ["Checked"]
      104 NEWCLOSURE                       R5 P0
      105 CAPTURE                          VAL R0
      106 CAPTURE                          VAL R1
      107 SETTABLEKS                       R5 R4 K27 ["OnSelect"]
      109 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSelectMode"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["id"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["modes"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 DUPTABLE                         R9 K12 [{["Type"] = "SelectOption", ["Id"], ["Text"], ["Setting"], ["SettingValue"], ["Checkable"] = True, ["Checked"], ["OnSelect"], ["ReserveCheckmarkSpace"] = True}]
        8 GETTABLEKS                       R10 R6 K13 ["id"]
       10 SETTABLEKS                       R10 R9 K3 ["Id"]
       12 GETTABLEKS                       R10 R6 K14 ["text"]
       14 SETTABLEKS                       R10 R9 K4 ["Text"]
       16 GETTABLEKS                       R10 R0 K15 ["setting"]
       18 SETTABLEKS                       R10 R9 K5 ["Setting"]
       20 GETTABLEKS                       R10 R6 K16 ["value"]
       22 SETTABLEKS                       R10 R9 K6 ["SettingValue"]
       24 GETTABLEKS                       R10 R6 K17 ["isChecked"]
       26 JUMPIFNOT                        R10 ; [+6]
       27 GETTABLEKS                       R11 R0 K18 ["selectedSessionId"]
       29 JUMPIFEQKNIL                     R11 ; [+2]
       31 LOADB                            R10 0 +1
       32 LOADB                            R10 1
       33 SETTABLEKS                       R10 R9 K9 ["Checked"]
       35 NEWCLOSURE                       R10 P0
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R6
       38 SETTABLEKS                       R10 R9 K10 ["OnSelect"]
       40 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       42 MOVE                             R8 R1
       43 GETIMPORT                        R7 K21 [table.insert]
       45 CALL                             R7 2 0
       46 FORGLOOP                         R2 2 ; [-40]
       48 GETTABLEKS                       R3 R0 K22 ["rows"]
       50 LENGTH                           R2 R3
       51 LOADN                            R3 0
       52 JUMPIFNOTLT                      R3 R2 ; [+41]
       54 DUPTABLE                         R4 K24 [{["Type"] = "Separator"}]
       55 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       57 MOVE                             R3 R1
       58 GETIMPORT                        R2 K21 [table.insert]
       60 CALL                             R2 2 0
       61 DUPTABLE                         R4 K28 [{["Type"] = "Option", ["Id"] = "TeamTests", ["Text"], ["IsHeaderItem"] = True, ["ReserveCheckmarkSpace"] = True}]
       62 GETTABLEKS                       R5 R0 K29 ["localization"]
       64 LOADK                            R7 K30 ["Plugin"]
       65 LOADK                            R8 K26 ["TeamTests"]
       66 NAMECALL                         R5 R5 K31 ["getText"]
       68 CALL                             R5 3 1
       69 SETTABLEKS                       R5 R4 K4 ["Text"]
       71 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       73 MOVE                             R3 R1
       74 GETIMPORT                        R2 K21 [table.insert]
       76 CALL                             R2 2 0
       77 GETTABLEKS                       R2 R0 K22 ["rows"]
       79 LOADNIL                          R3
       80 LOADNIL                          R4
       81 FORGPREP                         R2
       82 GETUPVAL                         R9 0
       83 MOVE                             R10 R0
       84 MOVE                             R11 R6
       85 CALL                             R9 2 1
       86 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       88 MOVE                             R8 R1
       89 GETIMPORT                        R7 K21 [table.insert]
       91 CALL                             R7 2 0
       92 FORGLOOP                         R2 2 ; [-11]
       94 DUPTABLE                         R2 K34 [{["Type"] = "Column", ["Children"]}]
       95 SETTABLEKS                       R1 R2 K33 ["Children"]
       97 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["TeamTests"]
       15 GETTABLEKS                       R2 R2 K9 ["TeamTestsApi"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K10 ["Types"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K11 [PROTO_0]
       26 DUPCLOSURE                       R4 K12 [PROTO_1]
       27 CAPTURE                          VAL R3
       28 DUPCLOSURE                       R5 K13 [PROTO_3]
       29 CAPTURE                          VAL R4
       30 DUPCLOSURE                       R6 K14 [PROTO_5]
       31 CAPTURE                          VAL R5
       32 RETURN                           R6 1
