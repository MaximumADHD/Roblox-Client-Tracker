PROTO_0:
        0 GETUPVAL                         R0 0
        1 ADDK                             R0 R0 K0 [1]
        2 SETUPVAL                         R0 0
        3 GETUPVAL                         R0 0
        4 RETURN                           R0 1

PROTO_1:
        0 LOADN                            R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          REF R0
        3 CLOSEUPVALS                      R0
        4 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETUPVAL                         R8 0
        7 JUMPIFNOT                        R8 ; [+6]
        8 GETTABLEKS                       R9 R7 K0 ["key"]
       10 JUMPIFEQKS                       R9 K1 ["network"] ; [+2]
       12 LOADB                            R8 0 +1
       13 LOADB                            R8 1
       14 JUMPIF                           R8 ; [+15]
       15 GETUPVAL                         R9 1
       16 GETTABLEKS                       R9 R9 K2 ["isAvailable"]
       18 MOVE                             R10 R7
       19 GETTABLEKS                       R11 R0 K3 ["available"]
       21 CALL                             R9 2 1
       22 JUMPIFNOT                        R9 ; [+7]
       23 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       25 MOVE                             R10 R2
       26 MOVE                             R11 R7
       27 GETIMPORT                        R9 K6 [table.insert]
       29 CALL                             R9 2 0
       30 FORGLOOP                         R3 2 ; [-25]
       32 RETURN                           R2 1

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["section"]
        8 JUMPIFNOTEQ                      R8 R1 ; [+8]
       10 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       12 MOVE                             R9 R2
       13 MOVE                             R10 R7
       14 GETIMPORT                        R8 K3 [table.insert]
       16 CALL                             R8 2 0
       17 FORGLOOP                         R3 2 ; [-12]
       19 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 DUPTABLE                         R5 K5 [{[1] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"], ["LayoutOrder"]}]
        3 SETTABLEKS                       R0 R5 K2 ["Text"]
        5 SETTABLEKS                       R2 R5 K3 ["testId"]
        7 SETTABLEKS                       R1 R5 K4 ["LayoutOrder"]
        9 CALL                             R3 2 -1
       10 RETURN                           R3 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K4 [{[1] = "col size-full-0 auto-y", ["testId"], ["LayoutOrder"]}]
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K5 ["Section"]
        6 GETTABLEKS                       R5 R0 K6 ["id"]
        8 CALL                             R4 1 1
        9 SETTABLEKS                       R4 R3 K2 ["testId"]
       11 GETTABLEKS                       R4 R0 K3 ["LayoutOrder"]
       13 SETTABLEKS                       R4 R3 K3 ["LayoutOrder"]
       15 DUPTABLE                         R4 K10 [{"SettingsRow", "Divider", "Body"}]
       16 GETUPVAL                         R5 0
       17 GETUPVAL                         R6 1
       18 DUPTABLE                         R7 K13 [{[1] = "row align-y-center gap-large size-full-0 auto-y padding-bottom-small", ["LayoutOrder"] = 1}]
       19 DUPTABLE                         R8 K16 [{"SettingsTitle", "InputType"}]
       20 GETUPVAL                         R9 0
       21 GETUPVAL                         R10 1
       22 DUPTABLE                         R11 K18 [{[1] = "col grow gap-xxsmall size-0-0 auto-y", ["LayoutOrder"] = 1}]
       23 DUPTABLE                         R12 K21 [{"Title", "Subtitle"}]
       24 GETUPVAL                         R13 0
       25 GETUPVAL                         R14 3
       26 DUPTABLE                         R15 K24 [{[1] = "size-full-0 auto-y text-title-large text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
       27 GETTABLEKS                       R16 R0 K25 ["title"]
       29 SETTABLEKS                       R16 R15 K23 ["Text"]
       31 CALL                             R13 2 1
       32 SETTABLEKS                       R13 R12 K19 ["Title"]
       34 GETTABLEKS                       R14 R0 K26 ["description"]
       36 JUMPIFNOT                        R14 ; [+10]
       37 GETTABLEKS                       R14 R0 K26 ["description"]
       39 GETUPVAL                         R15 0
       40 GETUPVAL                         R16 3
       41 DUPTABLE                         R17 K30 [{[1] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 2}]
       42 SETTABLEKS                       R14 R17 K23 ["Text"]
       44 CALL                             R15 2 1
       45 MOVE                             R13 R15
       46 JUMP                             ; [+1]
       47 LOADNIL                          R13
       48 SETTABLEKS                       R13 R12 K20 ["Subtitle"]
       50 CALL                             R9 3 1
       51 SETTABLEKS                       R9 R8 K14 ["SettingsTitle"]
       53 GETTABLEKS                       R10 R0 K31 ["inputType"]
       55 JUMPIFNOT                        R10 ; [+10]
       56 GETUPVAL                         R9 0
       57 GETUPVAL                         R10 1
       58 DUPTABLE                         R11 K33 [{[1] = "auto-xy", ["LayoutOrder"] = 2}]
       59 DUPTABLE                         R12 K34 [{"InputType"}]
       60 GETTABLEKS                       R13 R0 K31 ["inputType"]
       62 SETTABLEKS                       R13 R12 K15 ["InputType"]
       64 CALL                             R9 3 1
       65 JUMP                             ; [+1]
       66 LOADNIL                          R9
       67 SETTABLEKS                       R9 R8 K15 ["InputType"]
       69 CALL                             R5 3 1
       70 SETTABLEKS                       R5 R4 K7 ["SettingsRow"]
       72 GETUPVAL                         R5 0
       73 GETUPVAL                         R6 4
       74 DUPTABLE                         R7 K35 [{["LayoutOrder"] = 2}]
       75 CALL                             R5 2 1
       76 SETTABLEKS                       R5 R4 K8 ["Divider"]
       78 GETUPVAL                         R5 0
       79 GETUPVAL                         R6 1
       80 DUPTABLE                         R7 K38 [{[1] = "col gap-medium size-full-0 auto-y padding-top-small", ["LayoutOrder"] = 3}]
       81 GETTABLEKS                       R8 R0 K39 ["body"]
       83 CALL                             R5 3 1
       84 SETTABLEKS                       R5 R4 K9 ["Body"]
       86 CALL                             R1 3 -1
       87 RETURN                           R1 -1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["title"]
        2 GETTABLEKS                       R2 R0 K1 ["description"]
        4 GETTABLEKS                       R3 R0 K2 ["inputType"]
        6 GETUPVAL                         R4 0
        7 GETUPVAL                         R5 1
        8 DUPTABLE                         R6 K6 [{["tag"] = "row align-y-center gap-large size-full-0 auto-y padding-y-medium", ["LayoutOrder"]}]
        9 GETTABLEKS                       R7 R0 K5 ["LayoutOrder"]
       11 SETTABLEKS                       R7 R6 K5 ["LayoutOrder"]
       13 DUPTABLE                         R7 K9 [{"SettingsTitle", "InputType"}]
       14 GETUPVAL                         R8 0
       15 GETUPVAL                         R9 1
       16 DUPTABLE                         R10 K12 [{["tag"] = "col grow gap-xxsmall size-0-0 auto-y", ["LayoutOrder"] = 1}]
       17 DUPTABLE                         R11 K15 [{"Title", "Subtitle"}]
       18 GETUPVAL                         R12 0
       19 GETUPVAL                         R13 2
       20 DUPTABLE                         R14 K18 [{["tag"] = "size-full-0 auto-y text-body-medium text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
       21 SETTABLEKS                       R1 R14 K17 ["Text"]
       23 CALL                             R12 2 1
       24 SETTABLEKS                       R12 R11 K13 ["Title"]
       26 JUMPIFNOT                        R2 ; [+7]
       27 GETUPVAL                         R12 0
       28 GETUPVAL                         R13 2
       29 DUPTABLE                         R14 K23 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 2}]
       30 SETTABLEKS                       R2 R14 K17 ["Text"]
       32 CALL                             R12 2 1
       33 JUMP                             ; [+1]
       34 LOADNIL                          R12
       35 SETTABLEKS                       R12 R11 K14 ["Subtitle"]
       37 CALL                             R8 3 1
       38 SETTABLEKS                       R8 R7 K7 ["SettingsTitle"]
       40 GETUPVAL                         R8 0
       41 GETUPVAL                         R9 1
       42 DUPTABLE                         R10 K26 [{["tag"] = "col gap-xsmall auto-y align-x-right", ["Size"], ["LayoutOrder"] = 2}]
       43 GETIMPORT                        R11 K29 [UDim2.fromOffset]
       45 LOADN                            R12 380
       46 LOADN                            R13 0
       47 CALL                             R11 2 1
       48 SETTABLEKS                       R11 R10 K25 ["Size"]
       50 DUPTABLE                         R11 K30 [{"InputType"}]
       51 SETTABLEKS                       R3 R11 K8 ["InputType"]
       53 CALL                             R8 3 1
       54 SETTABLEKS                       R8 R7 K8 ["InputType"]
       56 CALL                             R4 3 -1
       57 RETURN                           R4 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onLevelChanged"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["listId"]
        6 FASTCALL1                        TOSTRING R0 ; [+3]
        7 MOVE                             R4 R0
        8 GETIMPORT                        R3 K3 [tostring]
       10 CALL                             R3 1 1
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["getText"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["isPresetLocked"]
        5 GETTABLEKS                       R4 R0 K2 ["draft"]
        7 GETTABLEKS                       R5 R0 K3 ["listId"]
        9 CALL                             R3 2 1
       10 JUMPIFNOT                        R3 ; [+7]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K4 ["preset"]
       14 GETTABLEKS                       R3 R0 K2 ["draft"]
       16 CALL                             R2 1 1
       17 JUMP                             ; [+1]
       18 LOADNIL                          R2
       19 LOADNIL                          R3
       20 LOADNIL                          R4
       21 JUMPIFNOT                        R2 ; [+20]
       22 LOADK                            R4 K5 ["locked"]
       23 NEWTABLE                         R5 0 1
       25 DUPTABLE                         R6 K8 [{["id"] = "locked", ["text"]}]
       26 MOVE                             R7 R1
       27 LOADK                            R8 K9 ["LevelLocked"]
       28 DUPTABLE                         R9 K10 [{"preset"}]
       29 MOVE                             R10 R1
       30 GETUPVAL                         R12 1
       31 GETTABLE                         R11 R12 R2
       32 CALL                             R10 1 1
       33 SETTABLEKS                       R10 R9 K4 ["preset"]
       35 CALL                             R7 2 1
       36 SETTABLEKS                       R7 R6 K7 ["text"]
       38 SETLIST                          R5 R6 1 [1]
       40 MOVE                             R3 R5
       41 JUMP                             ; [+95]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K11 ["matchLevel"]
       45 GETTABLEKS                       R6 R0 K2 ["draft"]
       47 GETTABLEKS                       R6 R6 K12 ["supportedPermissions"]
       49 GETTABLEKS                       R7 R0 K13 ["items"]
       51 GETTABLEKS                       R8 R0 K14 ["values"]
       53 CALL                             R5 3 1
       54 LOADB                            R6 0
       55 GETTABLEKS                       R7 R0 K15 ["defaultLevel"]
       57 JUMPIFEQKNIL                     R7 ; [+9]
       59 GETUPVAL                         R6 0
       60 GETTABLEKS                       R6 R6 K16 ["follows"]
       62 GETTABLEKS                       R7 R0 K2 ["draft"]
       64 GETTABLEKS                       R8 R0 K3 ["listId"]
       66 CALL                             R6 2 1
       67 JUMPIFNOT                        R6 ; [+2]
       68 LOADK                            R4 K17 ["default"]
       69 JUMP                             ; [+1]
       70 MOVE                             R4 R5
       71 NEWTABLE                         R3 0 0
       73 GETTABLEKS                       R7 R0 K15 ["defaultLevel"]
       75 JUMPIFNOT                        R7 ; [+19]
       76 DUPTABLE                         R9 K19 [{["id"] = "default", ["text"], ["trailing"]}]
       77 MOVE                             R10 R1
       78 LOADK                            R11 K20 ["DefaultExperience"]
       79 CALL                             R10 1 1
       80 SETTABLEKS                       R10 R9 K7 ["text"]
       82 DUPTABLE                         R10 K23 [{["type"] = "Hint", ["text"]}]
       83 GETTABLEKS                       R11 R0 K15 ["defaultLevel"]
       85 SETTABLEKS                       R11 R10 K7 ["text"]
       87 SETTABLEKS                       R10 R9 K18 ["trailing"]
       89 FASTCALL2                        TABLE_INSERT R3 R9 ; [+4]
       91 MOVE                             R8 R3
       92 GETIMPORT                        R7 K26 [table.insert]
       94 CALL                             R7 2 0
       95 GETUPVAL                         R7 2
       96 GETTABLEKS                       R7 R7 K27 ["LEVELS"]
       98 LOADNIL                          R8
       99 LOADNIL                          R9
      100 FORGPREP                         R7
      101 DUPTABLE                         R14 K28 [{"id", "text"}]
      102 SETTABLEKS                       R11 R14 K6 ["id"]
      104 MOVE                             R15 R1
      105 GETUPVAL                         R17 1
      106 GETTABLE                         R16 R17 R11
      107 CALL                             R15 1 1
      108 SETTABLEKS                       R15 R14 K7 ["text"]
      110 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
      112 MOVE                             R13 R3
      113 GETIMPORT                        R12 K26 [table.insert]
      115 CALL                             R12 2 0
      116 FORGLOOP                         R7 2 ; [-16]
      118 JUMPIFEQKS                       R5 K29 ["none"] ; [+3]
      120 JUMPIFNOTEQKS                    R5 K30 ["custom"] ; [+16]
      122 DUPTABLE                         R9 K33 [{["id"], ["text"], ["isDisabled"] = True}]
      123 SETTABLEKS                       R5 R9 K6 ["id"]
      125 MOVE                             R10 R1
      126 GETUPVAL                         R12 1
      127 GETTABLE                         R11 R12 R5
      128 CALL                             R10 1 1
      129 SETTABLEKS                       R10 R9 K7 ["text"]
      131 FASTCALL2                        TABLE_INSERT R3 R9 ; [+4]
      133 MOVE                             R8 R3
      134 GETIMPORT                        R7 K26 [table.insert]
      136 CALL                             R7 2 0
      137 GETUPVAL                         R5 3
      138 GETUPVAL                         R6 4
      139 GETTABLEKS                       R6 R6 K34 ["Root"]
      141 DUPTABLE                         R7 K43 [{["label"] = "", ["items"], ["value"], ["isDisabled"], ["onItemChanged"], ["size"], ["width"], ["testId"], ["LayoutOrder"]}]
      142 SETTABLEKS                       R3 R7 K13 ["items"]
      144 SETTABLEKS                       R4 R7 K37 ["value"]
      146 LOADB                            R8 1
      147 JUMPIFNOTEQKNIL                  R2 ; [+7]
      149 GETTABLEKS                       R9 R0 K44 ["isLocked"]
      151 JUMPIFEQKB                       R9 TRUE ; [+2]
      153 LOADB                            R8 0 +1
      154 LOADB                            R8 1
      155 SETTABLEKS                       R8 R7 K31 ["isDisabled"]
      157 NEWCLOSURE                       R8 P0
      158 CAPTURE                          VAL R0
      159 SETTABLEKS                       R8 R7 K38 ["onItemChanged"]
      161 GETUPVAL                         R8 5
      162 GETTABLEKS                       R8 R8 K45 ["Small"]
      164 SETTABLEKS                       R8 R7 K39 ["size"]
      166 GETUPVAL                         R8 6
      167 SETTABLEKS                       R8 R7 K40 ["width"]
      169 GETUPVAL                         R8 7
      170 GETTABLEKS                       R8 R8 K46 ["LevelDropdown"]
      172 GETTABLEKS                       R9 R0 K3 ["listId"]
      174 CALL                             R8 1 1
      175 SETTABLEKS                       R8 R7 K41 ["testId"]
      177 GETTABLEKS                       R8 R0 K42 ["LayoutOrder"]
      179 SETTABLEKS                       R8 R7 K42 ["LayoutOrder"]
      181 CALL                             R5 2 -1
      182 RETURN                           R5 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["DEFAULT"]
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADK                            R1 K1 [""]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["status"]
        3 JUMPIFNOTEQKS                    R0 K1 ["ready"] ; [+16]
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K2 ["isSaving"]
        8 JUMPIF                           R0 ; [+11]
        9 GETUPVAL                         R0 1
       10 JUMPIFNOT                        R0 ; [+9]
       11 GETUPVAL                         R0 1
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K3 ["DEFAULT"]
       15 JUMPIFEQ                         R0 R1 ; [+4]
       17 GETUPVAL                         R0 3
       18 GETUPVAL                         R1 1
       19 CALL                             R0 1 0
       20 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["Plugin"]
        2 LOADK                            R5 K1 ["McpPermissions.%*"]
        3 MOVE                             R7 R0
        4 NAMECALL                         R5 R5 K2 ["format"]
        6 CALL                             R5 2 1
        7 MOVE                             R6 R1
        8 NAMECALL                         R2 R2 K3 ["getText"]
       10 CALL                             R2 4 -1
       11 RETURN                           R2 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setCell"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R4 2
        6 GETUPVAL                         R5 3
        7 GETUPVAL                         R6 4
        8 CALL                             R1 5 -1
        9 RETURN                           R1 -1

PROTO_13:
        0 GETUPVAL                         R4 0
        1 NEWCLOSURE                       R5 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R2
        6 CAPTURE                          VAL R3
        7 CALL                             R4 1 0
        8 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["applyLevel"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R4 2
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_15:
        0 JUMPIFEQKS                       R1 K0 ["locked"] ; [+5]
        2 JUMPIFEQKS                       R1 K1 ["none"] ; [+3]
        4 JUMPIFNOTEQKS                    R1 K2 ["custom"] ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 0
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R1
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setCapabilities"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R4 1
        5 FASTCALL1                        TOSTRING R4 ; [+2]
        6 GETIMPORT                        R3 K2 [tostring]
        8 CALL                             R3 1 1
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setAllowPermissionRequests"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_20:
        0 LOADB                            R1 1
        1 GETUPVAL                         R2 0
        2 JUMPIFEQKS                       R2 K0 [""] ; [+15]
        4 GETIMPORT                        R2 K3 [string.find]
        6 GETIMPORT                        R3 K5 [string.lower]
        8 MOVE                             R4 R0
        9 CALL                             R3 1 1
       10 GETUPVAL                         R4 0
       11 LOADN                            R5 1
       12 LOADB                            R6 1
       13 CALL                             R2 4 1
       14 JUMPIFNOTEQKNIL                  R2 ; [+2]
       16 LOADB                            R1 0 +1
       17 LOADB                            R1 1
       18 RETURN                           R1 1

PROTO_21:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 2
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K0 ["experiences"]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K1 ["sharedExperiences"]
       10 SETLIST                          R1 R4 2 [1]
       12 LOADNIL                          R2
       13 LOADNIL                          R3
       14 FORGPREP                         R1
       15 MOVE                             R6 R5
       16 LOADNIL                          R7
       17 LOADNIL                          R8
       18 FORGPREP                         R6
       19 GETTABLEKS                       R12 R10 K2 ["id"]
       21 FASTCALL1                        TOSTRING R12 ; [+2]
       22 GETIMPORT                        R11 K4 [tostring]
       24 CALL                             R11 1 1
       25 GETTABLEKS                       R12 R10 K5 ["name"]
       27 SETTABLE                         R12 R0 R11
       28 FORGLOOP                         R6 2 ; [-10]
       30 FORGLOOP                         R1 2 ; [-16]
       32 RETURN                           R0 1

PROTO_22:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R8 R6 K0 ["id"]
        8 FASTCALL1                        TOSTRING R8 ; [+2]
        9 GETIMPORT                        R7 K2 [tostring]
       11 CALL                             R7 1 1
       12 GETTABLEKS                       R9 R6 K3 ["name"]
       14 LOADB                            R8 1
       15 GETUPVAL                         R10 0
       16 JUMPIFEQKS                       R10 K4 [""] ; [+15]
       18 GETIMPORT                        R10 K7 [string.find]
       20 GETIMPORT                        R11 K9 [string.lower]
       22 MOVE                             R12 R9
       23 CALL                             R11 1 1
       24 GETUPVAL                         R12 0
       25 LOADN                            R13 1
       26 LOADB                            R14 1
       27 CALL                             R10 4 1
       28 JUMPIFNOTEQKNIL                  R10 ; [+2]
       30 LOADB                            R8 0 +1
       31 LOADB                            R8 1
       32 JUMPIFNOT                        R8 ; [+114]
       33 LOADB                            R8 1
       34 SETUPVAL                         R8 1
       35 GETUPVAL                         R8 2
       36 JUMPIFNOTEQKN                    R8 K10 [0] ; [+5]
       38 GETUPVAL                         R8 3
       39 ADDK                             R8 R8 K11 [1]
       40 SETUPVAL                         R8 3
       41 JUMP                             ; [+105]
       42 GETUPVAL                         R8 2
       43 SUBK                             R8 R8 K11 [1]
       44 SETUPVAL                         R8 2
       45 GETUPVAL                         R9 4
       46 GETTABLEKS                       R9 R9 K12 ["experienceStatus"]
       48 GETTABLE                         R8 R9 R7
       49 LOADNIL                          R9
       50 JUMPIFNOTEQKS                    R8 K13 ["failed"] ; [+6]
       52 GETUPVAL                         R10 5
       53 LOADK                            R11 K14 ["Unavailable"]
       54 CALL                             R10 1 1
       55 MOVE                             R9 R10
       56 JUMP                             ; [+69]
       57 JUMPIFEQKS                       R8 K15 ["ready"] ; [+3]
       59 LOADNIL                          R9
       60 JUMP                             ; [+65]
       61 GETUPVAL                         R11 4
       62 GETTABLEKS                       R11 R11 K16 ["manageable"]
       64 GETTABLE                         R10 R11 R7
       65 JUMPIF                           R10 ; [+5]
       66 GETUPVAL                         R10 5
       67 LOADK                            R11 K17 ["CantManage"]
       68 CALL                             R10 1 1
       69 MOVE                             R9 R10
       70 JUMP                             ; [+55]
       71 GETUPVAL                         R11 6
       72 GETTABLEKS                       R11 R11 K18 ["universePerms"]
       74 GETTABLE                         R10 R11 R7
       75 JUMPIFEQKNIL                     R10 ; [+32]
       77 GETUPVAL                         R10 7
       78 GETTABLEKS                       R10 R10 K19 ["follows"]
       80 GETUPVAL                         R11 6
       81 MOVE                             R12 R7
       82 CALL                             R10 2 1
       83 JUMPIF                           R10 ; [+24]
       84 GETUPVAL                         R10 7
       85 GETTABLEKS                       R10 R10 K20 ["matchLevel"]
       87 GETUPVAL                         R11 8
       88 GETUPVAL                         R12 9
       89 GETUPVAL                         R13 7
       90 GETTABLEKS                       R13 R13 K21 ["valuesOf"]
       92 GETUPVAL                         R14 6
       93 MOVE                             R15 R7
       94 CALL                             R13 2 -1
       95 CALL                             R10 -1 1
       96 GETUPVAL                         R11 5
       97 LOADK                            R12 K22 ["OwnSettings"]
       98 DUPTABLE                         R13 K24 [{"level"}]
       99 GETUPVAL                         R14 5
      100 GETUPVAL                         R16 10
      101 GETTABLE                         R15 R16 R10
      102 CALL                             R14 1 1
      103 SETTABLEKS                       R14 R13 K23 ["level"]
      105 CALL                             R11 2 1
      106 MOVE                             R9 R11
      107 JUMP                             ; [+18]
      108 GETUPVAL                         R10 11
      109 JUMPIF                           R10 ; [+7]
      110 GETUPVAL                         R10 7
      111 GETTABLEKS                       R10 R10 K25 ["isIndependent"]
      113 GETUPVAL                         R11 6
      114 MOVE                             R12 R7
      115 CALL                             R10 2 1
      116 JUMPIFNOT                        R10 ; [+5]
      117 GETUPVAL                         R10 5
      118 LOADK                            R11 K26 ["LevelNone"]
      119 CALL                             R10 1 1
      120 MOVE                             R9 R10
      121 JUMP                             ; [+4]
      122 GETUPVAL                         R10 5
      123 LOADK                            R11 K27 ["FollowsDefault"]
      124 CALL                             R10 1 1
      125 MOVE                             R9 R10
      126 DUPTABLE                         R12 K30 [{"id", "text", "trailing"}]
      127 SETTABLEKS                       R7 R12 K0 ["id"]
      129 GETTABLEKS                       R13 R6 K3 ["name"]
      131 SETTABLEKS                       R13 R12 K28 ["text"]
      133 JUMPIFNOT                        R9 ; [+4]
      134 DUPTABLE                         R13 K33 [{["type"] = "Hint", ["text"]}]
      135 SETTABLEKS                       R9 R13 K28 ["text"]
      137 JUMP                             ; [+1]
      138 LOADNIL                          R13
      139 SETTABLEKS                       R13 R12 K29 ["trailing"]
      141 FASTCALL2                        TABLE_INSERT R1 R12 ; [+4]
      143 MOVE                             R11 R1
      144 GETIMPORT                        R10 K36 [table.insert]
      146 CALL                             R10 2 0
      147 FORGLOOP                         R2 2 ; [-142]
      149 RETURN                           R1 1

PROTO_23:
        0 LOADB                            R0 0
        1 GETUPVAL                         R3 0
        2 JUMPIFNOT                        R3 ; [+2]
        3 LOADN                            R2 1
        4 JUMP                             ; [+1]
        5 LOADN                            R2 0
        6 SUBRK                            R1 K0 [50] R2
        7 LOADN                            R2 0
        8 GETUPVAL                         R3 1
        9 JUMPIF                           R3 ; [+15]
       10 DUPTABLE                         R3 K5 [{"owned", "shared", "anyMatches", "hidden"}]
       11 NEWTABLE                         R4 0 0
       13 SETTABLEKS                       R4 R3 K1 ["owned"]
       15 NEWTABLE                         R4 0 0
       17 SETTABLEKS                       R4 R3 K2 ["shared"]
       19 SETTABLEKS                       R0 R3 K3 ["anyMatches"]
       21 SETTABLEKS                       R2 R3 K4 ["hidden"]
       23 CLOSEUPVALS                      R0
       24 RETURN                           R3 1
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K6 ["supportedPermissions"]
       28 GETUPVAL                         R4 2
       29 MOVE                             R5 R3
       30 GETTABLEKS                       R6 R3 K7 ["universe"]
       32 CALL                             R4 2 1
       33 NEWCLOSURE                       R5 P0
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          REF R0
       36 CAPTURE                          REF R1
       37 CAPTURE                          REF R2
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          UPVAL U5
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          UPVAL U6
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R4
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          UPVAL U8
       46 MOVE                             R6 R5
       47 GETUPVAL                         R7 4
       48 GETTABLEKS                       R7 R7 K8 ["experiences"]
       50 CALL                             R6 1 1
       51 MOVE                             R7 R5
       52 GETUPVAL                         R8 4
       53 GETTABLEKS                       R8 R8 K9 ["sharedExperiences"]
       55 CALL                             R7 1 1
       56 DUPTABLE                         R8 K5 [{"owned", "shared", "anyMatches", "hidden"}]
       57 SETTABLEKS                       R6 R8 K1 ["owned"]
       59 SETTABLEKS                       R7 R8 K2 ["shared"]
       61 SETTABLEKS                       R0 R8 K3 ["anyMatches"]
       63 SETTABLEKS                       R2 R8 K4 ["hidden"]
       65 CLOSEUPVALS                      R0
       66 RETURN                           R8 1

PROTO_24:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIFNOT                        R1 ; [+30]
        4 DUPTABLE                         R3 K1 [{"items"}]
        5 NEWTABLE                         R4 0 1
        7 DUPTABLE                         R5 K5 [{"id", "text", "trailing"}]
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K6 ["DEFAULT"]
       11 SETTABLEKS                       R6 R5 K2 ["id"]
       13 GETUPVAL                         R6 2
       14 LOADK                            R7 K7 ["DefaultExperience"]
       15 CALL                             R6 1 1
       16 SETTABLEKS                       R6 R5 K3 ["text"]
       18 DUPTABLE                         R6 K10 [{["type"] = "Hint", ["text"]}]
       19 GETUPVAL                         R7 3
       20 SETTABLEKS                       R7 R6 K3 ["text"]
       22 SETTABLEKS                       R6 R5 K4 ["trailing"]
       24 SETLIST                          R4 R5 1 [1]
       26 SETTABLEKS                       R4 R3 K0 ["items"]
       28 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       30 MOVE                             R2 R0
       31 GETIMPORT                        R1 K13 [table.insert]
       33 CALL                             R1 2 0
       34 GETUPVAL                         R2 4
       35 GETTABLEKS                       R2 R2 K14 ["owned"]
       37 LENGTH                           R1 R2
       38 LOADN                            R2 0
       39 JUMPIFNOTLT                      R2 R1 ; [+18]
       41 DUPTABLE                         R3 K16 [{"title", "items"}]
       42 GETUPVAL                         R4 5
       43 GETTABLEKS                       R4 R4 K17 ["name"]
       45 SETTABLEKS                       R4 R3 K15 ["title"]
       47 GETUPVAL                         R4 4
       48 GETTABLEKS                       R4 R4 K14 ["owned"]
       50 SETTABLEKS                       R4 R3 K0 ["items"]
       52 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       54 MOVE                             R2 R0
       55 GETIMPORT                        R1 K13 [table.insert]
       57 CALL                             R1 2 0
       58 GETUPVAL                         R2 4
       59 GETTABLEKS                       R2 R2 K18 ["shared"]
       61 LENGTH                           R1 R2
       62 LOADN                            R2 0
       63 JUMPIFNOTLT                      R2 R1 ; [+18]
       65 DUPTABLE                         R3 K16 [{"title", "items"}]
       66 GETUPVAL                         R4 2
       67 LOADK                            R5 K19 ["SharedWithYou"]
       68 CALL                             R4 1 1
       69 SETTABLEKS                       R4 R3 K15 ["title"]
       71 GETUPVAL                         R4 4
       72 GETTABLEKS                       R4 R4 K18 ["shared"]
       74 SETTABLEKS                       R4 R3 K0 ["items"]
       76 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
       78 MOVE                             R2 R0
       79 GETIMPORT                        R1 K13 [table.insert]
       81 CALL                             R1 2 0
       82 GETUPVAL                         R1 4
       83 GETTABLEKS                       R1 R1 K20 ["anyMatches"]
       85 JUMPIF                           R1 ; [+25]
       86 GETUPVAL                         R1 0
       87 JUMPIF                           R1 ; [+23]
       88 GETUPVAL                         R1 6
       89 JUMPIFEQKS                       R1 K21 [""] ; [+21]
       91 DUPTABLE                         R3 K1 [{"items"}]
       92 NEWTABLE                         R4 0 1
       94 DUPTABLE                         R5 K25 [{["id"] = "noMatches", ["text"], ["isDisabled"] = True}]
       95 GETUPVAL                         R6 2
       96 LOADK                            R7 K26 ["PickerNoMatches"]
       97 CALL                             R6 1 1
       98 SETTABLEKS                       R6 R5 K3 ["text"]
      100 SETLIST                          R4 R5 1 [1]
      102 SETTABLEKS                       R4 R3 K0 ["items"]
      104 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      106 MOVE                             R2 R0
      107 GETIMPORT                        R1 K13 [table.insert]
      109 CALL                             R1 2 0
      110 RETURN                           R0 1
      111 GETUPVAL                         R1 4
      112 GETTABLEKS                       R1 R1 K27 ["hidden"]
      114 LOADN                            R2 0
      115 JUMPIFNOTLT                      R2 R1 ; [+30]
      117 DUPTABLE                         R3 K1 [{"items"}]
      118 NEWTABLE                         R4 0 1
      120 DUPTABLE                         R5 K29 [{["id"] = "matchesLeft", ["text"], ["isDisabled"] = True}]
      121 GETUPVAL                         R6 2
      122 LOADK                            R7 K30 ["PickerMoreMatches"]
      123 DUPTABLE                         R8 K32 [{"count"}]
      124 GETUPVAL                         R10 4
      125 GETTABLEKS                       R10 R10 K27 ["hidden"]
      127 FASTCALL1                        TOSTRING R10 ; [+2]
      128 GETIMPORT                        R9 K34 [tostring]
      130 CALL                             R9 1 1
      131 SETTABLEKS                       R9 R8 K31 ["count"]
      133 CALL                             R6 2 1
      134 SETTABLEKS                       R6 R5 K3 ["text"]
      136 SETLIST                          R4 R5 1 [1]
      138 SETTABLEKS                       R4 R3 K0 ["items"]
      140 FASTCALL2                        TABLE_INSERT R0 R3 ; [+4]
      142 MOVE                             R2 R0
      143 GETIMPORT                        R1 K13 [table.insert]
      145 CALL                             R1 2 0
      146 RETURN                           R0 1

PROTO_25:
        0 JUMPIFEQKS                       R0 K0 ["noMatches"] ; [+6]
        2 JUMPIFEQKS                       R0 K1 ["matchesLeft"] ; [+4]
        4 GETUPVAL                         R1 0
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+3]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R8 0
        1 DUPTABLE                         R9 K12 [{"id", "listId", "title", "note", "items", "values", "permissionQuery", "lockNote", "isDisabled", "onPermissionChanged", "getText", "LayoutOrder"}]
        2 SETTABLEKS                       R0 R9 K0 ["id"]
        4 SETTABLEKS                       R1 R9 K1 ["listId"]
        6 SETTABLEKS                       R2 R9 K2 ["title"]
        8 SETTABLEKS                       R3 R9 K3 ["note"]
       10 GETUPVAL                         R10 1
       11 GETUPVAL                         R11 2
       12 MOVE                             R12 R4
       13 CALL                             R10 2 1
       14 SETTABLEKS                       R10 R9 K4 ["items"]
       16 GETUPVAL                         R10 3
       17 GETTABLEKS                       R10 R10 K13 ["valuesOf"]
       19 GETUPVAL                         R11 4
       20 MOVE                             R12 R1
       21 CALL                             R10 2 1
       22 SETTABLEKS                       R10 R9 K5 ["values"]
       24 GETUPVAL                         R10 5
       25 SETTABLEKS                       R10 R9 K6 ["permissionQuery"]
       27 MOVE                             R10 R6
       28 JUMPIF                           R10 ; [+10]
       29 GETUPVAL                         R11 3
       30 GETTABLEKS                       R11 R11 K14 ["isPresetLocked"]
       32 GETUPVAL                         R12 4
       33 MOVE                             R13 R1
       34 CALL                             R11 2 1
       35 JUMPIFNOT                        R11 ; [+2]
       36 GETUPVAL                         R10 6
       37 JUMP                             ; [+1]
       38 LOADNIL                          R10
       39 SETTABLEKS                       R10 R9 K7 ["lockNote"]
       41 GETUPVAL                         R10 7
       42 JUMPIF                           R10 ; [+4]
       43 JUMPIFEQKB                       R7 TRUE ; [+2]
       45 LOADB                            R10 0 +1
       46 LOADB                            R10 1
       47 SETTABLEKS                       R10 R9 K8 ["isDisabled"]
       49 GETUPVAL                         R10 8
       50 SETTABLEKS                       R10 R9 K9 ["onPermissionChanged"]
       52 GETUPVAL                         R10 9
       53 SETTABLEKS                       R10 R9 K10 ["getText"]
       55 SETTABLEKS                       R5 R9 K11 ["LayoutOrder"]
       57 CALL                             R8 1 1
       58 GETUPVAL                         R9 10
       59 JUMPIF                           R9 ; [+4]
       60 JUMPIFNOTEQKNIL                  R8 ; [+2]
       62 LOADB                            R9 0 +1
       63 LOADB                            R9 1
       64 SETUPVAL                         R9 10
       65 RETURN                           R8 1

PROTO_28:
        0 LOADB                            R1 1
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["DEFAULT"]
        4 JUMPIFEQ                         R0 R2 ; [+9]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["experienceStatus"]
        9 GETTABLE                         R2 R3 R0
       10 JUMPIFEQKS                       R2 K2 ["ready"] ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 RETURN                           R1 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["permissions"]
        6 GETTABLEKS                       R3 R0 K2 ["creator"]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K3 ["useState"]
       11 LOADK                            R5 K4 [""]
       12 CALL                             R4 1 2
       13 GETIMPORT                        R7 K7 [string.match]
       15 MOVE                             R8 R4
       16 LOADK                            R9 K8 ["^%s*(.-)%s*$"]
       17 CALL                             R7 2 1
       18 ORK                              R6 R7 K4 [""]
       19 GETUPVAL                         R7 1
       20 GETTABLEKS                       R7 R7 K3 ["useState"]
       22 LOADK                            R8 K4 [""]
       23 CALL                             R7 1 2
       24 GETUPVAL                         R9 1
       25 GETTABLEKS                       R9 R9 K3 ["useState"]
       27 GETUPVAL                         R10 2
       28 GETTABLEKS                       R10 R10 K9 ["DEFAULT"]
       30 CALL                             R9 1 2
       31 GETUPVAL                         R11 3
       32 GETUPVAL                         R12 4
       33 CALL                             R11 1 1
       34 GETUPVAL                         R12 5
       35 GETTABLEKS                       R12 R12 K0 ["use"]
       37 CALL                             R12 0 2
       38 GETUPVAL                         R14 1
       39 GETTABLEKS                       R14 R14 K10 ["useRef"]
       41 LOADNIL                          R15
       42 CALL                             R14 1 1
       43 GETUPVAL                         R15 1
       44 GETTABLEKS                       R15 R15 K11 ["useEffect"]
       46 NEWCLOSURE                       R16 P0
       47 CAPTURE                          VAL R10
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          VAL R8
       50 NEWTABLE                         R17 0 2
       52 GETTABLEKS                       R18 R3 K12 ["creatorType"]
       54 GETTABLEKS                       R19 R3 K13 ["id"]
       56 SETLIST                          R17 R18 2 [1]
       58 CALL                             R15 2 0
       59 GETTABLEKS                       R16 R2 K14 ["experiences"]
       61 GETTABLEN                        R15 R16 1
       62 GETTABLEKS                       R17 R2 K15 ["isGroup"]
       64 JUMPIFNOT                        R17 ; [+15]
       65 GETUPVAL                         R17 2
       66 GETTABLEKS                       R17 R17 K9 ["DEFAULT"]
       68 JUMPIFNOTEQ                      R9 R17 ; [+11]
       70 JUMPIFNOT                        R15 ; [+7]
       71 GETTABLEKS                       R17 R15 K13 ["id"]
       73 FASTCALL1                        TOSTRING R17 ; [+2]
       74 GETIMPORT                        R16 K17 [tostring]
       76 CALL                             R16 1 1
       77 JUMP                             ; [+3]
       78 LOADNIL                          R16
       79 JUMP                             ; [+1]
       80 MOVE                             R16 R9
       81 GETTABLEKS                       R17 R2 K18 ["loadExperience"]
       83 GETUPVAL                         R18 1
       84 GETTABLEKS                       R18 R18 K11 ["useEffect"]
       86 NEWCLOSURE                       R19 P1
       87 CAPTURE                          VAL R2
       88 CAPTURE                          VAL R16
       89 CAPTURE                          UPVAL U2
       90 CAPTURE                          VAL R17
       91 NEWTABLE                         R20 0 4
       93 GETTABLEKS                       R21 R2 K19 ["status"]
       95 GETTABLEKS                       R22 R2 K20 ["isSaving"]
       97 MOVE                             R23 R16
       98 MOVE                             R24 R17
       99 SETLIST                          R20 R21 4 [1]
      101 CALL                             R18 2 0
      102 GETUPVAL                         R18 1
      103 GETTABLEKS                       R18 R18 K21 ["useCallback"]
      105 NEWCLOSURE                       R19 P2
      106 CAPTURE                          VAL R1
      107 NEWTABLE                         R20 0 1
      109 MOVE                             R21 R1
      110 SETLIST                          R20 R21 1 [1]
      112 CALL                             R18 2 1
      113 GETTABLEKS                       R19 R2 K22 ["setDraft"]
      115 GETUPVAL                         R20 1
      116 GETTABLEKS                       R20 R20 K21 ["useCallback"]
      118 NEWCLOSURE                       R21 P3
      119 CAPTURE                          VAL R19
      120 CAPTURE                          UPVAL U2
      121 NEWTABLE                         R22 0 1
      123 MOVE                             R23 R19
      124 SETLIST                          R22 R23 1 [1]
      126 CALL                             R20 2 1
      127 GETUPVAL                         R21 1
      128 GETTABLEKS                       R21 R21 K21 ["useCallback"]
      130 NEWCLOSURE                       R22 P4
      131 CAPTURE                          VAL R19
      132 CAPTURE                          UPVAL U2
      133 NEWTABLE                         R23 0 1
      135 MOVE                             R24 R19
      136 SETLIST                          R23 R24 1 [1]
      138 CALL                             R21 2 1
      139 GETUPVAL                         R22 1
      140 GETTABLEKS                       R22 R22 K21 ["useCallback"]
      142 NEWCLOSURE                       R23 P5
      143 CAPTURE                          VAL R19
      144 CAPTURE                          UPVAL U2
      145 NEWTABLE                         R24 0 1
      147 MOVE                             R25 R19
      148 SETLIST                          R24 R25 1 [1]
      150 CALL                             R22 2 1
      151 GETUPVAL                         R23 1
      152 GETTABLEKS                       R23 R23 K21 ["useCallback"]
      154 NEWCLOSURE                       R24 P6
      155 CAPTURE                          VAL R19
      156 CAPTURE                          UPVAL U2
      157 NEWTABLE                         R25 0 1
      159 MOVE                             R26 R19
      160 SETLIST                          R25 R26 1 [1]
      162 CALL                             R23 2 1
      163 GETTABLEKS                       R24 R2 K23 ["draft"]
      165 GETTABLEKS                       R25 R2 K15 ["isGroup"]
      167 GETIMPORT                        R26 K25 [string.lower]
      169 GETIMPORT                        R28 K7 [string.match]
      171 MOVE                             R29 R7
      172 LOADK                            R30 K8 ["^%s*(.-)%s*$"]
      173 CALL                             R28 2 1
      174 ORK                              R27 R28 K4 [""]
      175 CALL                             R26 1 1
      176 NEWCLOSURE                       R27 P7
      177 CAPTURE                          VAL R26
      178 NOT                              R28 R25
      179 JUMPIFNOT                        R28 ; [+20]
      180 MOVE                             R29 R18
      181 LOADK                            R30 K26 ["DefaultExperience"]
      182 CALL                             R29 1 1
      183 LOADB                            R28 1
      184 JUMPIFEQKS                       R26 K4 [""] ; [+15]
      186 GETIMPORT                        R30 K28 [string.find]
      188 GETIMPORT                        R31 K25 [string.lower]
      190 MOVE                             R32 R29
      191 CALL                             R31 1 1
      192 MOVE                             R32 R26
      193 LOADN                            R33 1
      194 LOADB                            R34 1
      195 CALL                             R30 4 1
      196 JUMPIFNOTEQKNIL                  R30 ; [+2]
      198 LOADB                            R28 0 +1
      199 LOADB                            R28 1
      200 GETUPVAL                         R29 1
      201 GETTABLEKS                       R29 R29 K29 ["useMemo"]
      203 NEWCLOSURE                       R30 P8
      204 CAPTURE                          VAL R2
      205 NEWTABLE                         R31 0 2
      207 GETTABLEKS                       R32 R2 K14 ["experiences"]
      209 GETTABLEKS                       R33 R2 K30 ["sharedExperiences"]
      211 SETLIST                          R31 R32 2 [1]
      213 CALL                             R29 2 1
      214 JUMPIFNOT                        R16 ; [+2]
      215 GETTABLE                         R30 R29 R16
      216 JUMP                             ; [+1]
      217 LOADNIL                          R30
      218 JUMPIF                           R30 ; [+3]
      219 MOVE                             R30 R18
      220 LOADK                            R31 K26 ["DefaultExperience"]
      221 CALL                             R30 1 1
      222 GETUPVAL                         R31 1
      223 GETTABLEKS                       R31 R31 K29 ["useMemo"]
      225 NEWCLOSURE                       R32 P9
      226 CAPTURE                          VAL R28
      227 CAPTURE                          VAL R24
      228 CAPTURE                          UPVAL U6
      229 CAPTURE                          VAL R26
      230 CAPTURE                          VAL R2
      231 CAPTURE                          VAL R18
      232 CAPTURE                          UPVAL U2
      233 CAPTURE                          UPVAL U7
      234 CAPTURE                          VAL R25
      235 NEWTABLE                         R33 0 11
      237 MOVE                             R34 R28
      238 JUMPIFNOT                        R24 ; [+3]
      239 GETTABLEKS                       R35 R24 K31 ["universePerms"]
      241 JUMPIF                           R35 ; [+1]
      242 LOADB                            R35 0
      243 JUMPIFNOT                        R24 ; [+3]
      244 GETTABLEKS                       R36 R24 K32 ["independentIds"]
      246 JUMPIF                           R36 ; [+1]
      247 LOADB                            R36 0
      248 JUMPIFNOT                        R24 ; [+3]
      249 GETTABLEKS                       R37 R24 K33 ["supportedPermissions"]
      251 JUMPIF                           R37 ; [+1]
      252 LOADB                            R37 0
      253 GETTABLEKS                       R38 R2 K14 ["experiences"]
      255 GETTABLEKS                       R39 R2 K30 ["sharedExperiences"]
      257 GETTABLEKS                       R40 R2 K34 ["experienceStatus"]
      259 GETTABLEKS                       R41 R2 K35 ["manageable"]
      261 JUMPIFEQKB                       R25 TRUE ; [+2]
      263 LOADB                            R42 0 +1
      264 LOADB                            R42 1
      265 MOVE                             R43 R26
      266 MOVE                             R44 R18
      267 SETLIST                          R33 R34 11 [1]
      269 CALL                             R31 2 1
      270 JUMPIFNOT                        R24 ; [+27]
      271 MOVE                             R32 R18
      272 GETUPVAL                         R34 7
      273 GETUPVAL                         R35 2
      274 GETTABLEKS                       R35 R35 K36 ["matchLevel"]
      276 GETTABLEKS                       R36 R24 K33 ["supportedPermissions"]
      278 GETUPVAL                         R37 6
      279 GETTABLEKS                       R38 R24 K33 ["supportedPermissions"]
      281 GETTABLEKS                       R39 R24 K33 ["supportedPermissions"]
      283 GETTABLEKS                       R39 R39 K37 ["universe"]
      285 CALL                             R37 2 1
      286 GETUPVAL                         R38 2
      287 GETTABLEKS                       R38 R38 K38 ["valuesOf"]
      289 MOVE                             R39 R24
      290 GETUPVAL                         R40 2
      291 GETTABLEKS                       R40 R40 K9 ["DEFAULT"]
      293 CALL                             R38 2 -1
      294 CALL                             R35 -1 1
      295 GETTABLE                         R33 R34 R35
      296 CALL                             R32 1 1
      297 JUMP                             ; [+1]
      298 LOADK                            R32 K4 [""]
      299 GETUPVAL                         R33 1
      300 GETTABLEKS                       R33 R33 K29 ["useMemo"]
      302 NEWCLOSURE                       R34 P10
      303 CAPTURE                          VAL R28
      304 CAPTURE                          UPVAL U2
      305 CAPTURE                          VAL R18
      306 CAPTURE                          VAL R32
      307 CAPTURE                          VAL R31
      308 CAPTURE                          VAL R3
      309 CAPTURE                          VAL R26
      310 NEWTABLE                         R35 0 6
      312 MOVE                             R36 R31
      313 MOVE                             R37 R28
      314 MOVE                             R38 R32
      315 GETTABLEKS                       R39 R3 K39 ["name"]
      317 MOVE                             R40 R26
      318 MOVE                             R41 R18
      319 SETLIST                          R35 R36 6 [1]
      321 CALL                             R33 2 1
      322 GETUPVAL                         R34 1
      323 GETTABLEKS                       R34 R34 K21 ["useCallback"]
      325 NEWCLOSURE                       R35 P11
      326 CAPTURE                          VAL R10
      327 NEWTABLE                         R36 0 0
      329 CALL                             R34 2 1
      330 LOADNIL                          R35
      331 LOADN                            R37 0
      332 NEWCLOSURE                       R36 P12
      333 CAPTURE                          REF R37
      334 CLOSEUPVALS                      R37
      335 GETTABLEKS                       R37 R2 K19 ["status"]
      337 JUMPIFEQKS                       R37 K40 ["loading"] ; [+2]
      339 JUMPIF                           R24 ; [+67]
      340 DUPTABLE                         R37 K42 [{"Status"}]
      341 GETTABLEKS                       R39 R2 K19 ["status"]
      343 JUMPIFNOTEQKS                    R39 K43 ["failed"] ; [+49]
      345 GETUPVAL                         R38 8
      346 GETUPVAL                         R39 9
      347 DUPTABLE                         R40 K49 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"] = 1}]
      348 GETUPVAL                         R41 10
      349 GETTABLEKS                       R41 R41 K50 ["LoadFailed"]
      351 SETTABLEKS                       R41 R40 K46 ["testId"]
      353 DUPTABLE                         R41 K53 [{"Message", "Retry"}]
      354 MOVE                             R43 R18
      355 LOADK                            R44 K50 ["LoadFailed"]
      356 CALL                             R43 1 1
      357 GETUPVAL                         R44 8
      358 GETUPVAL                         R45 11
      359 DUPTABLE                         R46 K57 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 1}]
      360 SETTABLEKS                       R43 R46 K55 ["Text"]
      362 CALL                             R44 2 1
      363 MOVE                             R42 R44
      364 SETTABLEKS                       R42 R41 K51 ["Message"]
      366 GETUPVAL                         R42 8
      367 GETUPVAL                         R43 12
      368 DUPTABLE                         R44 K63 [{["text"], ["size"], ["variant"], ["onActivated"], ["LayoutOrder"] = 2}]
      369 MOVE                             R45 R18
      370 LOADK                            R46 K52 ["Retry"]
      371 CALL                             R45 1 1
      372 SETTABLEKS                       R45 R44 K58 ["text"]
      374 GETUPVAL                         R45 13
      375 GETTABLEKS                       R45 R45 K64 ["Small"]
      377 SETTABLEKS                       R45 R44 K59 ["size"]
      379 GETUPVAL                         R45 14
      380 GETTABLEKS                       R45 R45 K65 ["Standard"]
      382 SETTABLEKS                       R45 R44 K60 ["variant"]
      384 GETTABLEKS                       R45 R2 K66 ["retry"]
      386 SETTABLEKS                       R45 R44 K61 ["onActivated"]
      388 CALL                             R42 2 1
      389 SETTABLEKS                       R42 R41 K52 ["Retry"]
      391 CALL                             R38 3 1
      392 JUMP                             ; [+10]
      393 MOVE                             R39 R18
      394 LOADK                            R40 K67 ["Loading"]
      395 CALL                             R39 1 1
      396 GETUPVAL                         R40 8
      397 GETUPVAL                         R41 11
      398 DUPTABLE                         R42 K57 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 1}]
      399 SETTABLEKS                       R39 R42 K55 ["Text"]
      401 CALL                             R40 2 1
      402 MOVE                             R38 R40
      403 SETTABLEKS                       R38 R37 K41 ["Status"]
      405 MOVE                             R35 R37
      406 JUMP                             ; [+1183]
      407 GETUPVAL                         R37 2
      408 GETTABLEKS                       R37 R37 K68 ["preset"]
      410 MOVE                             R38 R24
      411 CALL                             R37 1 1
      412 JUMPIFNOTEQKNIL                  R37 ; [+2]
      414 LOADB                            R38 0 +1
      415 LOADB                            R38 1
      416 JUMPIFNOT                        R37 ; [+5]
      417 MOVE                             R39 R18
      418 GETUPVAL                         R41 7
      419 GETTABLE                         R40 R41 R37
      420 CALL                             R39 1 1
      421 JUMP                             ; [+1]
      422 LOADK                            R39 K4 [""]
      423 NEWTABLE                         R40 0 0
      425 GETUPVAL                         R41 15
      426 LOADNIL                          R42
      427 LOADNIL                          R43
      428 FORGPREP                         R41
      429 DUPTABLE                         R48 K69 [{"id", "text"}]
      430 GETTABLEKS                       R49 R45 K13 ["id"]
      432 SETTABLEKS                       R49 R48 K13 ["id"]
      434 MOVE                             R49 R18
      435 GETTABLEKS                       R50 R45 K70 ["labelKey"]
      437 CALL                             R49 1 1
      438 SETTABLEKS                       R49 R48 K58 ["text"]
      440 FASTCALL2                        TABLE_INSERT R40 R48 ; [+4]
      442 MOVE                             R47 R40
      443 GETIMPORT                        R46 K73 [table.insert]
      445 CALL                             R46 2 0
      446 FORGLOOP                         R41 2 ; [-18]
      448 JUMPIFNOT                        R38 ; [+7]
      449 MOVE                             R41 R18
      450 LOADK                            R42 K74 ["Locked"]
      451 DUPTABLE                         R43 K75 [{"preset"}]
      452 SETTABLEKS                       R39 R43 K68 ["preset"]
      454 CALL                             R41 2 1
      455 JUMP                             ; [+1]
      456 LOADNIL                          R41
      457 GETTABLEKS                       R42 R24 K33 ["supportedPermissions"]
      459 GETTABLEKS                       R43 R2 K20 ["isSaving"]
      461 GETTABLEKS                       R44 R2 K76 ["permissionRequestsStatus"]
      463 GETTABLEKS                       R45 R24 K77 ["allowPermissionRequests"]
      465 GETTABLEKS                       R47 R2 K78 ["isListTruncated"]
      467 JUMPIF                           R47 ; [+3]
      468 GETTABLEKS                       R47 R2 K79 ["isSharedListTruncated"]
      470 JUMPIFNOT                        R47 ; [+2]
      471 LOADK                            R46 K80 ["ListTruncatedExperiences"]
      472 JUMP                             ; [+1]
      473 LOADNIL                          R46
      474 DUPTABLE                         R47 K85 [{"Truncated", "Overview", "Access", "Search"}]
      475 JUMPIFNOT                        R46 ; [+20]
      476 MOVE                             R49 R18
      477 MOVE                             R50 R46
      478 CALL                             R49 1 1
      479 MOVE                             R50 R36
      480 CALL                             R50 0 1
      481 GETUPVAL                         R51 10
      482 GETTABLEKS                       R51 R51 K86 ["ListTruncated"]
      484 GETUPVAL                         R52 8
      485 GETUPVAL                         R53 11
      486 DUPTABLE                         R54 K87 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"], ["LayoutOrder"]}]
      487 SETTABLEKS                       R49 R54 K55 ["Text"]
      489 SETTABLEKS                       R51 R54 K46 ["testId"]
      491 SETTABLEKS                       R50 R54 K47 ["LayoutOrder"]
      493 CALL                             R52 2 1
      494 MOVE                             R48 R52
      495 JUMP                             ; [+1]
      496 LOADNIL                          R48
      497 SETTABLEKS                       R48 R47 K81 ["Truncated"]
      499 JUMPIFNOT                        R25 ; [+2]
      500 LOADNIL                          R48
      501 JUMP                             ; [+57]
      502 GETUPVAL                         R48 16
      503 DUPTABLE                         R49 K91 [{["id"] = "overview", ["title"], ["body"], ["LayoutOrder"]}]
      504 MOVE                             R50 R18
      505 LOADK                            R51 K82 ["Overview"]
      506 CALL                             R50 1 1
      507 SETTABLEKS                       R50 R49 K89 ["title"]
      509 DUPTABLE                         R50 K93 [{"Capabilities"}]
      510 GETUPVAL                         R51 17
      511 DUPTABLE                         R52 K96 [{["title"], ["description"], ["inputType"], ["LayoutOrder"] = 1}]
      512 MOVE                             R53 R18
      513 LOADK                            R54 K92 ["Capabilities"]
      514 CALL                             R53 1 1
      515 SETTABLEKS                       R53 R52 K89 ["title"]
      517 MOVE                             R53 R18
      518 LOADK                            R54 K97 ["CapabilitiesDescription"]
      519 CALL                             R53 1 1
      520 SETTABLEKS                       R53 R52 K94 ["description"]
      522 GETUPVAL                         R53 8
      523 GETUPVAL                         R54 18
      524 DUPTABLE                         R55 K100 [{"segments", "value", "onActivated", "size", "testId"}]
      525 SETTABLEKS                       R40 R55 K98 ["segments"]
      527 GETTABLEKS                       R56 R24 K101 ["capabilities"]
      529 SETTABLEKS                       R56 R55 K99 ["value"]
      531 NEWCLOSURE                       R56 P13
      532 CAPTURE                          VAL R43
      533 CAPTURE                          VAL R22
      534 SETTABLEKS                       R56 R55 K61 ["onActivated"]
      536 GETUPVAL                         R56 19
      537 GETTABLEKS                       R56 R56 K64 ["Small"]
      539 SETTABLEKS                       R56 R55 K59 ["size"]
      541 GETUPVAL                         R56 10
      542 GETTABLEKS                       R56 R56 K102 ["CapabilitiesControl"]
      544 SETTABLEKS                       R56 R55 K46 ["testId"]
      546 CALL                             R53 2 1
      547 SETTABLEKS                       R53 R52 K95 ["inputType"]
      549 CALL                             R51 1 1
      550 SETTABLEKS                       R51 R50 K92 ["Capabilities"]
      552 SETTABLEKS                       R50 R49 K90 ["body"]
      554 MOVE                             R50 R36
      555 CALL                             R50 0 1
      556 SETTABLEKS                       R50 R49 K47 ["LayoutOrder"]
      558 CALL                             R48 1 1
      559 SETTABLEKS                       R48 R47 K82 ["Overview"]
      561 GETUPVAL                         R48 16
      562 DUPTABLE                         R49 K104 [{["id"] = "access", ["title"], ["description"], ["body"], ["LayoutOrder"]}]
      563 MOVE                             R50 R18
      564 LOADK                            R51 K105 ["PermissionsAccess"]
      565 CALL                             R50 1 1
      566 SETTABLEKS                       R50 R49 K89 ["title"]
      568 MOVE                             R50 R18
      569 LOADK                            R51 K106 ["PermissionsAccessDescription"]
      570 CALL                             R50 1 1
      571 SETTABLEKS                       R50 R49 K94 ["description"]
      573 DUPTABLE                         R50 K108 [{"Control", "LoadFailed"}]
      574 GETUPVAL                         R51 17
      575 DUPTABLE                         R52 K96 [{["title"], ["description"], ["inputType"], ["LayoutOrder"] = 1}]
      576 MOVE                             R53 R18
      577 LOADK                            R54 K109 ["PermissionsControl"]
      578 CALL                             R53 1 1
      579 SETTABLEKS                       R53 R52 K89 ["title"]
      581 JUMPIFNOTEQKNIL                  R45 ; [+3]
      583 LOADNIL                          R53
      584 JUMP                             ; [+6]
      585 MOVE                             R53 R18
      586 JUMPIFNOT                        R45 ; [+2]
      587 LOADK                            R54 K110 ["PermissionsControlOn"]
      588 JUMP                             ; [+1]
      589 LOADK                            R54 K111 ["PermissionsControlOff"]
      590 CALL                             R53 1 1
      591 SETTABLEKS                       R53 R52 K94 ["description"]
      593 GETUPVAL                         R53 8
      594 GETUPVAL                         R54 20
      595 DUPTABLE                         R55 K115 [{["label"] = "", ["isChecked"], ["isDisabled"], ["onActivated"], ["size"], ["testId"]}]
      596 JUMPIFEQKB                       R45 TRUE ; [+2]
      598 LOADB                            R56 0 +1
      599 LOADB                            R56 1
      600 SETTABLEKS                       R56 R55 K113 ["isChecked"]
      602 MOVE                             R56 R43
      603 JUMPIF                           R56 ; [+4]
      604 JUMPIFEQKNIL                     R45 ; [+2]
      606 LOADB                            R56 0 +1
      607 LOADB                            R56 1
      608 SETTABLEKS                       R56 R55 K114 ["isDisabled"]
      610 SETTABLEKS                       R23 R55 K61 ["onActivated"]
      612 GETUPVAL                         R56 19
      613 GETTABLEKS                       R56 R56 K64 ["Small"]
      615 SETTABLEKS                       R56 R55 K59 ["size"]
      617 GETUPVAL                         R56 10
      618 GETTABLEKS                       R56 R56 K116 ["AccessControl"]
      620 SETTABLEKS                       R56 R55 K46 ["testId"]
      622 CALL                             R53 2 1
      623 SETTABLEKS                       R53 R52 K95 ["inputType"]
      625 CALL                             R51 1 1
      626 SETTABLEKS                       R51 R50 K107 ["Control"]
      628 JUMPIFNOTEQKS                    R44 K43 ["failed"] ; [+56]
      630 GETUPVAL                         R51 8
      631 GETUPVAL                         R52 9
      632 DUPTABLE                         R53 K117 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"] = 2}]
      633 GETUPVAL                         R54 10
      634 GETTABLEKS                       R54 R54 K118 ["AccessLoadFailed"]
      636 SETTABLEKS                       R54 R53 K46 ["testId"]
      638 DUPTABLE                         R54 K53 [{"Message", "Retry"}]
      639 MOVE                             R56 R18
      640 LOADK                            R57 K119 ["PermissionsControlLoadFailed"]
      641 CALL                             R56 1 1
      642 GETUPVAL                         R57 8
      643 GETUPVAL                         R58 11
      644 DUPTABLE                         R59 K57 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 1}]
      645 SETTABLEKS                       R56 R59 K55 ["Text"]
      647 CALL                             R57 2 1
      648 MOVE                             R55 R57
      649 SETTABLEKS                       R55 R54 K51 ["Message"]
      651 GETUPVAL                         R55 8
      652 GETUPVAL                         R56 12
      653 DUPTABLE                         R57 K120 [{["text"], ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      654 MOVE                             R58 R18
      655 LOADK                            R59 K52 ["Retry"]
      656 CALL                             R58 1 1
      657 SETTABLEKS                       R58 R57 K58 ["text"]
      659 GETUPVAL                         R58 13
      660 GETTABLEKS                       R58 R58 K64 ["Small"]
      662 SETTABLEKS                       R58 R57 K59 ["size"]
      664 GETUPVAL                         R58 14
      665 GETTABLEKS                       R58 R58 K65 ["Standard"]
      667 SETTABLEKS                       R58 R57 K60 ["variant"]
      669 SETTABLEKS                       R43 R57 K114 ["isDisabled"]
      671 GETTABLEKS                       R58 R2 K121 ["retryPermissionRequests"]
      673 SETTABLEKS                       R58 R57 K61 ["onActivated"]
      675 GETUPVAL                         R58 10
      676 GETTABLEKS                       R58 R58 K122 ["AccessRetry"]
      678 SETTABLEKS                       R58 R57 K46 ["testId"]
      680 CALL                             R55 2 1
      681 SETTABLEKS                       R55 R54 K52 ["Retry"]
      683 CALL                             R51 3 1
      684 JUMP                             ; [+1]
      685 LOADNIL                          R51
      686 SETTABLEKS                       R51 R50 K50 ["LoadFailed"]
      688 SETTABLEKS                       R50 R49 K90 ["body"]
      690 MOVE                             R50 R36
      691 CALL                             R50 0 1
      692 SETTABLEKS                       R50 R49 K47 ["LayoutOrder"]
      694 CALL                             R48 1 1
      695 SETTABLEKS                       R48 R47 K83 ["Access"]
      697 GETUPVAL                         R48 8
      698 GETUPVAL                         R49 21
      699 DUPTABLE                         R50 K129 [{["text"], ["placeholder"], ["onChanged"], ["size"], ["shape"], ["width"], ["hasClearButton"] = True, ["testId"], ["LayoutOrder"]}]
      700 SETTABLEKS                       R4 R50 K58 ["text"]
      702 MOVE                             R51 R18
      703 LOADK                            R52 K130 ["FilterPlaceholder"]
      704 CALL                             R51 1 1
      705 SETTABLEKS                       R51 R50 K123 ["placeholder"]
      707 SETTABLEKS                       R5 R50 K124 ["onChanged"]
      709 GETUPVAL                         R51 19
      710 GETTABLEKS                       R51 R51 K64 ["Small"]
      712 SETTABLEKS                       R51 R50 K59 ["size"]
      714 GETUPVAL                         R51 22
      715 GETTABLEKS                       R51 R51 K131 ["Rounded"]
      717 SETTABLEKS                       R51 R50 K125 ["shape"]
      719 GETUPVAL                         R51 23
      720 SETTABLEKS                       R51 R50 K126 ["width"]
      722 GETUPVAL                         R51 10
      723 GETTABLEKS                       R51 R51 K132 ["FilterInput"]
      725 SETTABLEKS                       R51 R50 K46 ["testId"]
      727 MOVE                             R51 R36
      728 CALL                             R51 0 1
      729 SETTABLEKS                       R51 R50 K47 ["LayoutOrder"]
      731 CALL                             R48 2 1
      732 SETTABLEKS                       R48 R47 K84 ["Search"]
      734 MOVE                             R35 R47
      735 LOADB                            R47 0
      736 NEWCLOSURE                       R48 P14
      737 CAPTURE                          UPVAL U24
      738 CAPTURE                          UPVAL U6
      739 CAPTURE                          VAL R42
      740 CAPTURE                          UPVAL U2
      741 CAPTURE                          VAL R24
      742 CAPTURE                          VAL R6
      743 CAPTURE                          VAL R41
      744 CAPTURE                          VAL R43
      745 CAPTURE                          VAL R20
      746 CAPTURE                          VAL R18
      747 CAPTURE                          REF R47
      748 JUMPIFNOT                        R25 ; [+3]
      749 NEWTABLE                         R49 0 0
      751 JUMP                             ; [+61]
      752 DUPTABLE                         R49 K136 [{"You", "Experiences", "Groups"}]
      753 MOVE                             R50 R48
      754 LOADK                            R51 K137 ["you"]
      755 GETUPVAL                         R52 2
      756 GETTABLEKS                       R52 R52 K138 ["ACCOUNT"]
      758 MOVE                             R53 R18
      759 LOADK                            R54 K139 ["AccountYou"]
      760 CALL                             R53 1 1
      761 MOVE                             R54 R18
      762 LOADK                            R55 K140 ["AccountYouNote"]
      763 CALL                             R54 1 1
      764 GETUPVAL                         R55 25
      765 GETTABLEKS                       R56 R42 K141 ["account"]
      767 LOADK                            R57 K133 ["You"]
      768 CALL                             R55 2 1
      769 LOADN                            R56 1
      770 CALL                             R50 6 1
      771 SETTABLEKS                       R50 R49 K133 ["You"]
      773 MOVE                             R50 R48
      774 LOADK                            R51 K142 ["accountExperiences"]
      775 GETUPVAL                         R52 2
      776 GETTABLEKS                       R52 R52 K138 ["ACCOUNT"]
      778 MOVE                             R53 R18
      779 LOADK                            R54 K143 ["AccountExperiences"]
      780 CALL                             R53 1 1
      781 MOVE                             R54 R18
      782 LOADK                            R55 K144 ["AccountExperiencesNote"]
      783 CALL                             R54 1 1
      784 GETUPVAL                         R55 25
      785 GETTABLEKS                       R56 R42 K141 ["account"]
      787 LOADK                            R57 K134 ["Experiences"]
      788 CALL                             R55 2 1
      789 LOADN                            R56 2
      790 CALL                             R50 6 1
      791 SETTABLEKS                       R50 R49 K134 ["Experiences"]
      793 MOVE                             R50 R48
      794 LOADK                            R51 K145 ["groups"]
      795 GETUPVAL                         R52 2
      796 GETTABLEKS                       R52 R52 K138 ["ACCOUNT"]
      798 MOVE                             R53 R18
      799 LOADK                            R54 K146 ["AccountGroups"]
      800 CALL                             R53 1 1
      801 MOVE                             R54 R18
      802 LOADK                            R55 K147 ["AccountGroupsNote"]
      803 CALL                             R54 1 1
      804 GETUPVAL                         R55 25
      805 GETTABLEKS                       R56 R42 K141 ["account"]
      807 LOADK                            R57 K135 ["Groups"]
      808 CALL                             R55 2 1
      809 LOADN                            R56 3
      810 CALL                             R50 6 1
      811 SETTABLEKS                       R50 R49 K135 ["Groups"]
      813 GETIMPORT                        R50 K149 [next]
      815 MOVE                             R51 R49
      816 CALL                             R50 1 1
      817 JUMPIFNOT                        R50 ; [+56]
      818 GETUPVAL                         R50 16
      819 DUPTABLE                         R51 K150 [{["id"] = "account", ["title"], ["description"], ["inputType"], ["body"], ["LayoutOrder"]}]
      820 MOVE                             R52 R18
      821 LOADK                            R53 K151 ["AccountTitle"]
      822 CALL                             R52 1 1
      823 SETTABLEKS                       R52 R51 K89 ["title"]
      825 MOVE                             R52 R18
      826 LOADK                            R53 K152 ["AccountDescription"]
      827 CALL                             R52 1 1
      828 SETTABLEKS                       R52 R51 K94 ["description"]
      830 GETUPVAL                         R52 26
      831 DUPTABLE                         R53 K159 [{"listId", "items", "values", "draft", "getText", "onLevelChanged", "isLocked"}]
      832 GETUPVAL                         R54 2
      833 GETTABLEKS                       R54 R54 K138 ["ACCOUNT"]
      835 SETTABLEKS                       R54 R53 K153 ["listId"]
      837 GETUPVAL                         R54 6
      838 MOVE                             R55 R42
      839 GETTABLEKS                       R56 R42 K141 ["account"]
      841 CALL                             R54 2 1
      842 SETTABLEKS                       R54 R53 K154 ["items"]
      844 GETUPVAL                         R54 2
      845 GETTABLEKS                       R54 R54 K38 ["valuesOf"]
      847 MOVE                             R55 R24
      848 GETUPVAL                         R56 2
      849 GETTABLEKS                       R56 R56 K138 ["ACCOUNT"]
      851 CALL                             R54 2 1
      852 SETTABLEKS                       R54 R53 K155 ["values"]
      854 SETTABLEKS                       R24 R53 K23 ["draft"]
      856 SETTABLEKS                       R18 R53 K156 ["getText"]
      858 SETTABLEKS                       R21 R53 K157 ["onLevelChanged"]
      860 SETTABLEKS                       R43 R53 K158 ["isLocked"]
      862 CALL                             R52 1 1
      863 SETTABLEKS                       R52 R51 K95 ["inputType"]
      865 SETTABLEKS                       R49 R51 K90 ["body"]
      867 MOVE                             R52 R36
      868 CALL                             R52 0 1
      869 SETTABLEKS                       R52 R51 K47 ["LayoutOrder"]
      871 CALL                             R50 1 1
      872 SETTABLEKS                       R50 R35 K160 ["Account"]
      874 JUMPIFNOT                        R25 ; [+3]
      875 NEWTABLE                         R50 0 0
      877 JUMP                             ; [+39]
      878 DUPTABLE                         R50 K163 [{"Uploads", "Store"}]
      879 MOVE                             R51 R48
      880 LOADK                            R52 K164 ["uploads"]
      881 GETUPVAL                         R53 2
      882 GETTABLEKS                       R53 R53 K165 ["ASSETS"]
      884 MOVE                             R54 R18
      885 LOADK                            R55 K166 ["AssetsUploads"]
      886 CALL                             R54 1 1
      887 MOVE                             R55 R18
      888 LOADK                            R56 K167 ["AssetsUploadsNote"]
      889 CALL                             R55 1 1
      890 GETUPVAL                         R56 25
      891 GETTABLEKS                       R57 R42 K168 ["assets"]
      893 LOADK                            R58 K161 ["Uploads"]
      894 CALL                             R56 2 1
      895 LOADN                            R57 1
      896 CALL                             R51 6 1
      897 SETTABLEKS                       R51 R50 K161 ["Uploads"]
      899 MOVE                             R51 R48
      900 LOADK                            R52 K169 ["store"]
      901 GETUPVAL                         R53 2
      902 GETTABLEKS                       R53 R53 K165 ["ASSETS"]
      904 MOVE                             R54 R18
      905 LOADK                            R55 K170 ["AssetsStore"]
      906 CALL                             R54 1 1
      907 LOADNIL                          R55
      908 GETUPVAL                         R56 25
      909 GETTABLEKS                       R57 R42 K168 ["assets"]
      911 LOADK                            R58 K162 ["Store"]
      912 CALL                             R56 2 1
      913 LOADN                            R57 2
      914 CALL                             R51 6 1
      915 SETTABLEKS                       R51 R50 K162 ["Store"]
      917 GETIMPORT                        R51 K149 [next]
      919 MOVE                             R52 R50
      920 CALL                             R51 1 1
      921 JUMPIFNOT                        R51 ; [+57]
      922 LOADB                            R47 1
      923 GETUPVAL                         R51 16
      924 DUPTABLE                         R52 K171 [{["id"] = "assets", ["title"], ["description"], ["inputType"], ["body"], ["LayoutOrder"]}]
      925 MOVE                             R53 R18
      926 LOADK                            R54 K172 ["AssetsTitle"]
      927 CALL                             R53 1 1
      928 SETTABLEKS                       R53 R52 K89 ["title"]
      930 MOVE                             R53 R18
      931 LOADK                            R54 K173 ["AssetsDescription"]
      932 CALL                             R53 1 1
      933 SETTABLEKS                       R53 R52 K94 ["description"]
      935 GETUPVAL                         R53 26
      936 DUPTABLE                         R54 K159 [{"listId", "items", "values", "draft", "getText", "onLevelChanged", "isLocked"}]
      937 GETUPVAL                         R55 2
      938 GETTABLEKS                       R55 R55 K165 ["ASSETS"]
      940 SETTABLEKS                       R55 R54 K153 ["listId"]
      942 GETUPVAL                         R55 6
      943 MOVE                             R56 R42
      944 GETTABLEKS                       R57 R42 K168 ["assets"]
      946 CALL                             R55 2 1
      947 SETTABLEKS                       R55 R54 K154 ["items"]
      949 GETUPVAL                         R55 2
      950 GETTABLEKS                       R55 R55 K38 ["valuesOf"]
      952 MOVE                             R56 R24
      953 GETUPVAL                         R57 2
      954 GETTABLEKS                       R57 R57 K165 ["ASSETS"]
      956 CALL                             R55 2 1
      957 SETTABLEKS                       R55 R54 K155 ["values"]
      959 SETTABLEKS                       R24 R54 K23 ["draft"]
      961 SETTABLEKS                       R18 R54 K156 ["getText"]
      963 SETTABLEKS                       R21 R54 K157 ["onLevelChanged"]
      965 SETTABLEKS                       R43 R54 K158 ["isLocked"]
      967 CALL                             R53 1 1
      968 SETTABLEKS                       R53 R52 K95 ["inputType"]
      970 SETTABLEKS                       R50 R52 K90 ["body"]
      972 MOVE                             R53 R36
      973 CALL                             R53 0 1
      974 SETTABLEKS                       R53 R52 K47 ["LayoutOrder"]
      976 CALL                             R51 1 1
      977 SETTABLEKS                       R51 R35 K174 ["Assets"]
      979 JUMPIFNOT                        R25 ; [+2]
      980 LOADNIL                          R51
      981 JUMP                             ; [+11]
      982 MOVE                             R51 R48
      983 LOADK                            R52 K175 ["accountOther"]
      984 GETUPVAL                         R53 2
      985 GETTABLEKS                       R53 R53 K176 ["ACCOUNT_OTHER"]
      987 LOADK                            R54 K4 [""]
      988 LOADNIL                          R55
      989 GETTABLEKS                       R56 R42 K175 ["accountOther"]
      991 LOADN                            R57 1
      992 CALL                             R51 6 1
      993 JUMPIFNOT                        R51 ; [+59]
      994 GETUPVAL                         R52 16
      995 DUPTABLE                         R53 K177 [{["id"] = "accountOther", ["title"], ["description"], ["inputType"], ["body"], ["LayoutOrder"]}]
      996 MOVE                             R54 R18
      997 LOADK                            R55 K178 ["AccountOther"]
      998 CALL                             R54 1 1
      999 SETTABLEKS                       R54 R53 K89 ["title"]
     1001 MOVE                             R54 R18
     1002 LOADK                            R55 K179 ["AccountOtherNote"]
     1003 CALL                             R54 1 1
     1004 SETTABLEKS                       R54 R53 K94 ["description"]
     1006 GETUPVAL                         R54 26
     1007 DUPTABLE                         R55 K159 [{"listId", "items", "values", "draft", "getText", "onLevelChanged", "isLocked"}]
     1008 GETUPVAL                         R56 2
     1009 GETTABLEKS                       R56 R56 K176 ["ACCOUNT_OTHER"]
     1011 SETTABLEKS                       R56 R55 K153 ["listId"]
     1013 GETUPVAL                         R56 6
     1014 MOVE                             R57 R42
     1015 GETTABLEKS                       R58 R42 K175 ["accountOther"]
     1017 CALL                             R56 2 1
     1018 SETTABLEKS                       R56 R55 K154 ["items"]
     1020 GETUPVAL                         R56 2
     1021 GETTABLEKS                       R56 R56 K38 ["valuesOf"]
     1023 MOVE                             R57 R24
     1024 GETUPVAL                         R58 2
     1025 GETTABLEKS                       R58 R58 K176 ["ACCOUNT_OTHER"]
     1027 CALL                             R56 2 1
     1028 SETTABLEKS                       R56 R55 K155 ["values"]
     1030 SETTABLEKS                       R24 R55 K23 ["draft"]
     1032 SETTABLEKS                       R18 R55 K156 ["getText"]
     1034 SETTABLEKS                       R21 R55 K157 ["onLevelChanged"]
     1036 SETTABLEKS                       R43 R55 K158 ["isLocked"]
     1038 CALL                             R54 1 1
     1039 SETTABLEKS                       R54 R53 K95 ["inputType"]
     1041 DUPTABLE                         R54 K181 [{"Other"}]
     1042 SETTABLEKS                       R51 R54 K180 ["Other"]
     1044 SETTABLEKS                       R54 R53 K90 ["body"]
     1046 MOVE                             R54 R36
     1047 CALL                             R54 0 1
     1048 SETTABLEKS                       R54 R53 K47 ["LayoutOrder"]
     1050 CALL                             R52 1 1
     1051 SETTABLEKS                       R52 R35 K178 ["AccountOther"]
     1053 GETUPVAL                         R52 4
     1054 JUMPIFNOT                        R52 ; [+22]
     1055 LOADB                            R52 1
     1056 JUMPIFEQKS                       R6 K4 [""] ; [+20]
     1058 GETIMPORT                        R53 K28 [string.find]
     1060 GETIMPORT                        R54 K25 [string.lower]
     1062 MOVE                             R55 R18
     1063 LOADK                            R56 K182 ["LocalFolder"]
     1064 CALL                             R55 1 -1
     1065 CALL                             R54 -1 1
     1066 GETIMPORT                        R55 K25 [string.lower]
     1068 MOVE                             R56 R6
     1069 CALL                             R55 1 1
     1070 LOADN                            R56 1
     1071 LOADB                            R57 1
     1072 CALL                             R53 4 1
     1073 JUMPIFNOTEQKNIL                  R53 ; [+2]
     1075 LOADB                            R52 0 +1
     1076 LOADB                            R52 1
     1077 JUMPIFNOT                        R52 ; [+36]
     1078 LOADB                            R47 1
     1079 GETUPVAL                         R53 16
     1080 DUPTABLE                         R54 K184 [{["id"] = "localFolder", ["title"], ["description"], ["body"], ["LayoutOrder"]}]
     1081 MOVE                             R55 R18
     1082 LOADK                            R56 K182 ["LocalFolder"]
     1083 CALL                             R55 1 1
     1084 SETTABLEKS                       R55 R54 K89 ["title"]
     1086 MOVE                             R55 R18
     1087 LOADK                            R56 K185 ["LocalFolderNote"]
     1088 CALL                             R55 1 1
     1089 SETTABLEKS                       R55 R54 K94 ["description"]
     1091 DUPTABLE                         R55 K186 [{"Access"}]
     1092 GETUPVAL                         R56 8
     1093 GETUPVAL                         R57 27
     1094 DUPTABLE                         R58 K189 [{["fileAccess"], ["getText"], ["canAdd"], ["LayoutOrder"] = 1}]
     1095 SETTABLEKS                       R11 R58 K187 ["fileAccess"]
     1097 SETTABLEKS                       R18 R58 K156 ["getText"]
     1099 GETUPVAL                         R59 28
     1100 SETTABLEKS                       R59 R58 K188 ["canAdd"]
     1102 CALL                             R56 2 1
     1103 SETTABLEKS                       R56 R55 K83 ["Access"]
     1105 SETTABLEKS                       R55 R54 K90 ["body"]
     1107 MOVE                             R55 R36
     1108 CALL                             R55 0 1
     1109 SETTABLEKS                       R55 R54 K47 ["LayoutOrder"]
     1111 CALL                             R53 1 1
     1112 SETTABLEKS                       R53 R35 K182 ["LocalFolder"]
     1114 GETUPVAL                         R53 6
     1115 MOVE                             R54 R42
     1116 GETTABLEKS                       R55 R42 K37 ["universe"]
     1118 CALL                             R53 2 1
     1119 NEWTABLE                         R54 2 0
     1121 LOADNIL                          R55
     1122 NEWCLOSURE                       R56 P15
     1123 CAPTURE                          UPVAL U2
     1124 CAPTURE                          VAL R2
     1125 JUMPIFNOT                        R16 ; [+9]
     1126 GETUPVAL                         R58 2
     1127 GETTABLEKS                       R58 R58 K9 ["DEFAULT"]
     1129 JUMPIFEQ                         R16 R58 ; [+5]
     1131 GETTABLEKS                       R58 R2 K34 ["experienceStatus"]
     1133 GETTABLE                         R57 R58 R16
     1134 JUMP                             ; [+1]
     1135 LOADK                            R57 K190 ["ready"]
     1136 MOVE                             R58 R16
     1137 GETTABLEKS                       R59 R14 K191 ["current"]
     1139 LOADB                            R60 0
     1140 JUMPIFEQKNIL                     R16 ; [+37]
     1142 LOADB                            R60 0
     1143 JUMPIFEQKS                       R57 K190 ["ready"] ; [+34]
     1145 LOADB                            R60 0
     1146 JUMPIFEQKS                       R57 K43 ["failed"] ; [+31]
     1148 LOADB                            R60 0
     1149 JUMPIFEQKNIL                     R59 ; [+28]
     1151 LOADB                            R60 0
     1152 JUMPIFEQ                         R59 R16 ; [+25]
     1154 LOADB                            R60 1
     1155 GETUPVAL                         R61 2
     1156 GETTABLEKS                       R61 R61 K9 ["DEFAULT"]
     1158 JUMPIFEQ                         R59 R61 ; [+8]
     1160 GETTABLEKS                       R62 R2 K34 ["experienceStatus"]
     1162 GETTABLE                         R61 R62 R59
     1163 JUMPIFEQKS                       R61 K190 ["ready"] ; [+2]
     1165 LOADB                            R60 0 +1
     1166 LOADB                            R60 1
     1167 JUMPIFNOT                        R60 ; [+10]
     1168 MOVE                             R61 R25
     1169 JUMPIFNOT                        R61 ; [+7]
     1170 GETUPVAL                         R62 2
     1171 GETTABLEKS                       R62 R62 K9 ["DEFAULT"]
     1173 JUMPIFEQ                         R59 R62 ; [+2]
     1175 LOADB                            R61 0 +1
     1176 LOADB                            R61 1
     1177 NOT                              R60 R61
     1178 JUMPIFNOT                        R60 ; [+2]
     1179 MOVE                             R58 R59
     1180 JUMP                             ; [+5]
     1181 JUMPIFNOT                        R16 ; [+4]
     1182 JUMPIFNOTEQKS                    R57 K190 ["ready"] ; [+3]
     1184 SETTABLEKS                       R16 R14 K191 ["current"]
     1186 JUMPIFNOT                        R16 ; [+85]
     1187 JUMPIFEQKS                       R57 K190 ["ready"] ; [+84]
     1189 JUMPIF                           R60 ; [+82]
     1190 LOADB                            R47 1
     1191 JUMPIFNOTEQKS                    R57 K43 ["failed"] ; [+55]
     1193 GETUPVAL                         R61 8
     1194 GETUPVAL                         R62 9
     1195 DUPTABLE                         R63 K193 [{["tag"] = "col gap-small size-full-0 auto-y padding-x-medium", ["testId"], ["LayoutOrder"] = 1}]
     1196 GETUPVAL                         R64 10
     1197 GETTABLEKS                       R64 R64 K194 ["ExperienceLoadFailed"]
     1199 SETTABLEKS                       R64 R63 K46 ["testId"]
     1201 DUPTABLE                         R64 K53 [{"Message", "Retry"}]
     1202 MOVE                             R66 R18
     1203 LOADK                            R67 K194 ["ExperienceLoadFailed"]
     1204 CALL                             R66 1 1
     1205 GETUPVAL                         R67 8
     1206 GETUPVAL                         R68 11
     1207 DUPTABLE                         R69 K57 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 1}]
     1208 SETTABLEKS                       R66 R69 K55 ["Text"]
     1210 CALL                             R67 2 1
     1211 MOVE                             R65 R67
     1212 SETTABLEKS                       R65 R64 K51 ["Message"]
     1214 GETUPVAL                         R65 8
     1215 GETUPVAL                         R66 12
     1216 DUPTABLE                         R67 K195 [{["text"], ["size"], ["variant"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
     1217 MOVE                             R68 R18
     1218 LOADK                            R69 K52 ["Retry"]
     1219 CALL                             R68 1 1
     1220 SETTABLEKS                       R68 R67 K58 ["text"]
     1222 GETUPVAL                         R68 13
     1223 GETTABLEKS                       R68 R68 K64 ["Small"]
     1225 SETTABLEKS                       R68 R67 K59 ["size"]
     1227 GETUPVAL                         R68 14
     1228 GETTABLEKS                       R68 R68 K65 ["Standard"]
     1230 SETTABLEKS                       R68 R67 K60 ["variant"]
     1232 NEWCLOSURE                       R68 P16
     1233 CAPTURE                          VAL R17
     1234 CAPTURE                          VAL R16
     1235 SETTABLEKS                       R68 R67 K61 ["onActivated"]
     1237 GETUPVAL                         R68 10
     1238 GETTABLEKS                       R68 R68 K196 ["ExperienceRetry"]
     1240 SETTABLEKS                       R68 R67 K46 ["testId"]
     1242 CALL                             R65 2 1
     1243 SETTABLEKS                       R65 R64 K52 ["Retry"]
     1245 CALL                             R61 3 1
     1246 JUMP                             ; [+22]
     1247 GETUPVAL                         R61 8
     1248 GETUPVAL                         R62 9
     1249 DUPTABLE                         R63 K198 [{["tag"] = "col size-full-0 auto-y padding-x-medium", ["LayoutOrder"] = 1}]
     1250 DUPTABLE                         R64 K199 [{"Message"}]
     1251 MOVE                             R66 R18
     1252 LOADK                            R67 K200 ["ExperienceLoading"]
     1253 CALL                             R66 1 1
     1254 GETUPVAL                         R67 10
     1255 GETTABLEKS                       R67 R67 K200 ["ExperienceLoading"]
     1257 GETUPVAL                         R68 8
     1258 GETUPVAL                         R69 11
     1259 DUPTABLE                         R70 K201 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"], ["LayoutOrder"] = 1}]
     1260 SETTABLEKS                       R66 R70 K55 ["Text"]
     1262 SETTABLEKS                       R67 R70 K46 ["testId"]
     1264 CALL                             R68 2 1
     1265 MOVE                             R65 R68
     1266 SETTABLEKS                       R65 R64 K51 ["Message"]
     1268 CALL                             R61 3 1
     1269 SETTABLEKS                       R61 R54 K41 ["Status"]
     1271 JUMP                             ; [+141]
     1272 JUMPIFNOT                        R58 ; [+140]
     1273 GETUPVAL                         R62 2
     1274 GETTABLEKS                       R62 R62 K9 ["DEFAULT"]
     1276 JUMPIFEQ                         R58 R62 ; [+2]
     1278 LOADB                            R61 0 +1
     1279 LOADB                            R61 1
     1280 GETUPVAL                         R62 2
     1281 GETTABLEKS                       R62 R62 K202 ["isIndependent"]
     1283 MOVE                             R63 R24
     1284 MOVE                             R64 R58
     1285 CALL                             R62 2 1
     1286 NOT                              R63 R61
     1287 JUMPIFNOT                        R63 ; [+4]
     1288 GETTABLEKS                       R65 R2 K35 ["manageable"]
     1290 GETTABLE                         R64 R65 R58
     1291 NOT                              R63 R64
     1292 JUMPIFNOT                        R63 ; [+4]
     1293 MOVE                             R64 R18
     1294 LOADK                            R65 K203 ["ExperienceLocked"]
     1295 CALL                             R64 1 1
     1296 JUMP                             ; [+1]
     1297 LOADNIL                          R64
     1298 GETTABLE                         R65 R29 R58
     1299 JUMPIF                           R65 ; [+3]
     1300 MOVE                             R65 R18
     1301 LOADK                            R66 K26 ["DefaultExperience"]
     1302 CALL                             R65 1 1
     1303 JUMPIFNOT                        R61 ; [+4]
     1304 MOVE                             R66 R18
     1305 LOADK                            R67 K204 ["DefaultNote"]
     1306 CALL                             R66 1 1
     1307 JUMP                             ; [+9]
     1308 JUMPIFNOT                        R62 ; [+7]
     1309 MOVE                             R66 R18
     1310 LOADK                            R67 K205 ["SharedNote"]
     1311 DUPTABLE                         R68 K206 [{"name"}]
     1312 SETTABLEKS                       R65 R68 K39 ["name"]
     1314 CALL                             R66 2 1
     1315 JUMP                             ; [+1]
     1316 MOVE                             R66 R65
     1317 JUMPIFNOT                        R60 ; [+24]
     1318 GETUPVAL                         R67 8
     1319 GETUPVAL                         R68 9
     1320 DUPTABLE                         R69 K208 [{["tag"] = "col size-full-0 auto-y padding-x-medium", ["LayoutOrder"] = 0}]
     1321 DUPTABLE                         R70 K199 [{"Message"}]
     1322 MOVE                             R72 R18
     1323 LOADK                            R73 K200 ["ExperienceLoading"]
     1324 CALL                             R72 1 1
     1325 GETUPVAL                         R73 10
     1326 GETTABLEKS                       R73 R73 K200 ["ExperienceLoading"]
     1328 GETUPVAL                         R74 8
     1329 GETUPVAL                         R75 11
     1330 DUPTABLE                         R76 K201 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"], ["LayoutOrder"] = 1}]
     1331 SETTABLEKS                       R72 R76 K55 ["Text"]
     1333 SETTABLEKS                       R73 R76 K46 ["testId"]
     1335 CALL                             R74 2 1
     1336 MOVE                             R71 R74
     1337 SETTABLEKS                       R71 R70 K51 ["Message"]
     1339 CALL                             R67 3 1
     1340 SETTABLEKS                       R67 R54 K67 ["Loading"]
     1342 GETUPVAL                         R67 29
     1343 GETTABLEKS                       R67 R67 K209 ["UNIVERSE_SECTIONS"]
     1345 LOADNIL                          R68
     1346 LOADNIL                          R69
     1347 FORGPREP                         R67
     1348 MOVE                             R72 R48
     1349 LOADK                            R73 K210 ["universe%*"]
     1350 MOVE                             R75 R71
     1351 NAMECALL                         R73 R73 K211 ["format"]
     1353 CALL                             R73 2 1
     1354 MOVE                             R74 R58
     1355 MOVE                             R75 R18
     1356 GETUPVAL                         R77 30
     1357 GETTABLE                         R76 R77 R71
     1358 CALL                             R75 1 1
     1359 JUMPIFNOTEQKN                    R70 K48 [1] ; [+3]
     1361 MOVE                             R76 R66
     1362 JUMP                             ; [+1]
     1363 LOADNIL                          R76
     1364 GETUPVAL                         R77 25
     1365 GETTABLEKS                       R78 R42 K37 ["universe"]
     1367 MOVE                             R79 R71
     1368 CALL                             R77 2 1
     1369 MOVE                             R78 R70
     1370 MOVE                             R79 R64
     1371 MOVE                             R80 R60
     1372 CALL                             R72 8 1
     1373 SETTABLE                         R72 R54 R71
     1374 FORGLOOP                         R67 2 ; [-27]
     1376 GETUPVAL                         R67 26
     1377 DUPTABLE                         R68 K213 [{["listId"], ["items"], ["values"], ["draft"], ["getText"], ["onLevelChanged"], ["defaultLevel"], ["isLocked"], ["LayoutOrder"] = 2}]
     1378 SETTABLEKS                       R58 R68 K153 ["listId"]
     1380 SETTABLEKS                       R53 R68 K154 ["items"]
     1382 GETUPVAL                         R69 2
     1383 GETTABLEKS                       R69 R69 K38 ["valuesOf"]
     1385 MOVE                             R70 R24
     1386 MOVE                             R71 R58
     1387 CALL                             R69 2 1
     1388 SETTABLEKS                       R69 R68 K155 ["values"]
     1390 SETTABLEKS                       R24 R68 K23 ["draft"]
     1392 SETTABLEKS                       R18 R68 K156 ["getText"]
     1394 SETTABLEKS                       R21 R68 K157 ["onLevelChanged"]
     1396 JUMPIF                           R61 ; [+2]
     1397 JUMPIF                           R25 ; [+1]
     1398 JUMPIFNOT                        R62 ; [+2]
     1399 LOADNIL                          R69
     1400 JUMP                             ; [+1]
     1401 MOVE                             R69 R32
     1402 SETTABLEKS                       R69 R68 K212 ["defaultLevel"]
     1404 MOVE                             R69 R63
     1405 JUMPIF                           R69 ; [+3]
     1406 MOVE                             R69 R43
     1407 JUMPIF                           R69 ; [+1]
     1408 MOVE                             R69 R60
     1409 SETTABLEKS                       R69 R68 K158 ["isLocked"]
     1411 CALL                             R67 1 1
     1412 MOVE                             R55 R67
     1413 GETIMPORT                        R61 K149 [next]
     1415 MOVE                             R62 R54
     1416 CALL                             R61 1 1
     1417 JUMPIF                           R61 ; [+1]
     1418 JUMPIF                           R16 ; [+145]
     1419 MOVE                             R61 R47
     1420 JUMPIF                           R61 ; [+1]
     1421 NOT                              R61 R16
     1422 MOVE                             R47 R61
     1423 GETUPVAL                         R61 8
     1424 GETUPVAL                         R62 9
     1425 DUPTABLE                         R63 K214 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"]}]
     1426 GETUPVAL                         R64 10
     1427 GETTABLEKS                       R64 R64 K215 ["Section"]
     1429 LOADK                            R65 K14 ["experiences"]
     1430 CALL                             R64 1 1
     1431 SETTABLEKS                       R64 R63 K46 ["testId"]
     1433 MOVE                             R64 R36
     1434 CALL                             R64 0 1
     1435 SETTABLEKS                       R64 R63 K47 ["LayoutOrder"]
     1437 DUPTABLE                         R64 K219 [{"SettingsTitle", "NoExperiences", "Card"}]
     1438 GETUPVAL                         R65 8
     1439 GETUPVAL                         R66 9
     1440 DUPTABLE                         R67 K221 [{["tag"] = "col gap-xxsmall size-full-0 auto-y", ["LayoutOrder"] = 1}]
     1441 DUPTABLE                         R68 K224 [{"Title", "Subtitle"}]
     1442 GETUPVAL                         R69 8
     1443 GETUPVAL                         R70 11
     1444 DUPTABLE                         R71 K226 [{["tag"] = "size-full-0 auto-y text-title-large text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
     1445 MOVE                             R72 R18
     1446 LOADK                            R73 K227 ["ExperiencesTitle"]
     1447 CALL                             R72 1 1
     1448 SETTABLEKS                       R72 R71 K55 ["Text"]
     1450 CALL                             R69 2 1
     1451 SETTABLEKS                       R69 R68 K222 ["Title"]
     1453 MOVE                             R70 R18
     1454 JUMPIFNOT                        R25 ; [+2]
     1455 LOADK                            R71 K228 ["GroupExperiencesDescription"]
     1456 JUMP                             ; [+1]
     1457 LOADK                            R71 K229 ["ExperiencesDescription"]
     1458 CALL                             R70 1 1
     1459 GETUPVAL                         R71 8
     1460 GETUPVAL                         R72 11
     1461 DUPTABLE                         R73 K230 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 2}]
     1462 SETTABLEKS                       R70 R73 K55 ["Text"]
     1464 CALL                             R71 2 1
     1465 MOVE                             R69 R71
     1466 SETTABLEKS                       R69 R68 K223 ["Subtitle"]
     1468 CALL                             R65 3 1
     1469 SETTABLEKS                       R65 R64 K216 ["SettingsTitle"]
     1471 JUMPIFNOT                        R16 ; [+2]
     1472 LOADNIL                          R65
     1473 JUMP                             ; [+10]
     1474 MOVE                             R66 R18
     1475 LOADK                            R67 K217 ["NoExperiences"]
     1476 CALL                             R66 1 1
     1477 GETUPVAL                         R67 8
     1478 GETUPVAL                         R68 11
     1479 DUPTABLE                         R69 K230 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"] = , ["LayoutOrder"] = 2}]
     1480 SETTABLEKS                       R66 R69 K55 ["Text"]
     1482 CALL                             R67 2 1
     1483 MOVE                             R65 R67
     1484 SETTABLEKS                       R65 R64 K217 ["NoExperiences"]
     1486 JUMPIF                           R16 ; [+2]
     1487 LOADNIL                          R65
     1488 JUMP                             ; [+70]
     1489 GETUPVAL                         R65 8
     1490 GETUPVAL                         R66 9
     1491 DUPTABLE                         R67 K232 [{["tag"] = "col size-full-0 auto-y bg-surface-100 radius-large stroke-standard stroke-default", ["LayoutOrder"] = 2}]
     1492 DUPTABLE                         R68 K236 [{"Header", "Divider", "Lists"}]
     1493 GETUPVAL                         R69 8
     1494 GETUPVAL                         R70 9
     1495 DUPTABLE                         R71 K238 [{["tag"] = "row align-y-center gap-large size-full-0 auto-y padding-large", ["LayoutOrder"] = 1}]
     1496 DUPTABLE                         R72 K241 [{"Picker", "Level"}]
     1497 GETUPVAL                         R73 8
     1498 GETUPVAL                         R74 9
     1499 DUPTABLE                         R75 K243 [{["tag"] = "row align-y-center grow size-0-0 auto-y", ["LayoutOrder"] = 1}]
     1500 DUPTABLE                         R76 K244 [{"Picker"}]
     1501 GETUPVAL                         R77 8
     1502 GETUPVAL                         R78 31
     1503 DUPTABLE                         R79 K251 [{"items", "value", "selectedText", "query", "onQueryChanged", "onItemChanged", "placeholder", "width", "maxHeight", "anchorRef", "testId"}]
     1504 SETTABLEKS                       R33 R79 K154 ["items"]
     1506 ORK                              R80 R16 K4 [""]
     1507 SETTABLEKS                       R80 R79 K99 ["value"]
     1509 SETTABLEKS                       R30 R79 K245 ["selectedText"]
     1511 SETTABLEKS                       R7 R79 K246 ["query"]
     1513 SETTABLEKS                       R8 R79 K247 ["onQueryChanged"]
     1515 SETTABLEKS                       R34 R79 K248 ["onItemChanged"]
     1517 MOVE                             R80 R18
     1518 LOADK                            R81 K252 ["PickerFilterPlaceholder"]
     1519 CALL                             R80 1 1
     1520 SETTABLEKS                       R80 R79 K123 ["placeholder"]
     1522 GETUPVAL                         R80 32
     1523 SETTABLEKS                       R80 R79 K126 ["width"]
     1525 SETTABLEKS                       R13 R79 K249 ["maxHeight"]
     1527 SETTABLEKS                       R12 R79 K250 ["anchorRef"]
     1529 GETUPVAL                         R80 10
     1530 GETTABLEKS                       R80 R80 K253 ["ExperiencePicker"]
     1532 SETTABLEKS                       R80 R79 K46 ["testId"]
     1534 CALL                             R77 2 1
     1535 SETTABLEKS                       R77 R76 K239 ["Picker"]
     1537 CALL                             R73 3 1
     1538 SETTABLEKS                       R73 R72 K239 ["Picker"]
     1540 SETTABLEKS                       R55 R72 K240 ["Level"]
     1542 CALL                             R69 3 1
     1543 SETTABLEKS                       R69 R68 K233 ["Header"]
     1545 GETUPVAL                         R69 8
     1546 GETUPVAL                         R70 33
     1547 DUPTABLE                         R71 K254 [{["LayoutOrder"] = 2}]
     1548 CALL                             R69 2 1
     1549 SETTABLEKS                       R69 R68 K234 ["Divider"]
     1551 GETUPVAL                         R69 8
     1552 GETUPVAL                         R70 9
     1553 DUPTABLE                         R71 K257 [{["tag"] = "col gap-medium size-full-0 auto-y padding-small padding-bottom-medium", ["LayoutOrder"] = 3}]
     1554 MOVE                             R72 R54
     1555 CALL                             R69 3 1
     1556 SETTABLEKS                       R69 R68 K235 ["Lists"]
     1558 CALL                             R65 3 1
     1559 SETTABLEKS                       R65 R64 K218 ["Card"]
     1561 CALL                             R61 3 1
     1562 SETTABLEKS                       R61 R35 K134 ["Experiences"]
     1564 JUMPIF                           R47 ; [+24]
     1565 MOVE                             R62 R18
     1566 LOADK                            R63 K258 ["FilterNoResults"]
     1567 DUPTABLE                         R64 K259 [{"query"}]
     1568 SETTABLEKS                       R6 R64 K246 ["query"]
     1570 CALL                             R62 2 1
     1571 MOVE                             R63 R36
     1572 CALL                             R63 0 1
     1573 GETUPVAL                         R64 10
     1574 GETTABLEKS                       R64 R64 K258 ["FilterNoResults"]
     1576 GETUPVAL                         R65 8
     1577 GETUPVAL                         R66 11
     1578 DUPTABLE                         R67 K87 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["testId"], ["LayoutOrder"]}]
     1579 SETTABLEKS                       R62 R67 K55 ["Text"]
     1581 SETTABLEKS                       R64 R67 K46 ["testId"]
     1583 SETTABLEKS                       R63 R67 K47 ["LayoutOrder"]
     1585 CALL                             R65 2 1
     1586 MOVE                             R61 R65
     1587 SETTABLEKS                       R61 R35 K260 ["NoResults"]
     1589 CLOSEUPVALS                      R47
     1590 GETUPVAL                         R37 8
     1591 GETUPVAL                         R38 1
     1592 GETTABLEKS                       R38 R38 K261 ["Fragment"]
     1594 LOADNIL                          R39
     1595 MOVE                             R40 R35
     1596 CALL                             R37 3 -1
     1597 RETURN                           R37 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R3 R3 K10 ["Localization"]
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Util"]
       31 GETTABLEKS                       R5 R5 K13 ["Foundation"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K11 ["Src"]
       38 GETTABLEKS                       R6 R6 K14 ["Types"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K11 ["Src"]
       45 GETTABLEKS                       R7 R7 K15 ["Hooks"]
       47 GETTABLEKS                       R7 R7 K16 ["useAgentFileAccess"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K11 ["Src"]
       54 GETTABLEKS                       R8 R8 K15 ["Hooks"]
       56 GETTABLEKS                       R8 R8 K17 ["useAgentPermissions"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K5 [require]
       61 GETTABLEKS                       R9 R0 K11 ["Src"]
       63 GETTABLEKS                       R9 R9 K18 ["SharedFlags"]
       65 GETTABLEKS                       R9 R9 K19 ["getEngineFeatureVirtualFileSystemAgentGrants"]
       67 CALL                             R8 1 1
       68 CALL                             R8 0 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K11 ["Src"]
       73 GETTABLEKS                       R10 R10 K18 ["SharedFlags"]
       75 GETTABLEKS                       R10 R10 K20 ["getEngineFeatureVirtualFileSystemAgentGrantsStartPage"]
       77 CALL                             R9 1 1
       78 CALL                             R9 0 1
       79 GETIMPORT                        R10 K5 [require]
       81 GETTABLEKS                       R11 R0 K11 ["Src"]
       83 GETTABLEKS                       R11 R11 K18 ["SharedFlags"]
       85 GETTABLEKS                       R11 R11 K21 ["getFFlagStudioAssistantPermissionsHideNetwork"]
       87 CALL                             R10 1 1
       88 CALL                             R10 0 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETIMPORT                        R12 K1 [script]
       93 GETTABLEKS                       R12 R12 K22 ["Parent"]
       95 GETTABLEKS                       R12 R12 K23 ["ExperiencePicker"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETIMPORT                        R13 K1 [script]
      102 GETTABLEKS                       R13 R13 K22 ["Parent"]
      104 GETTABLEKS                       R13 R13 K24 ["LocalFileAccess"]
      106 CALL                             R12 1 1
      107 GETIMPORT                        R13 K5 [require]
      109 GETIMPORT                        R14 K1 [script]
      111 GETTABLEKS                       R14 R14 K22 ["Parent"]
      113 GETTABLEKS                       R14 R14 K25 ["MenuMaxHeight"]
      115 CALL                             R13 1 1
      116 GETIMPORT                        R14 K5 [require]
      118 GETIMPORT                        R15 K1 [script]
      120 GETTABLEKS                       R15 R15 K22 ["Parent"]
      122 GETTABLEKS                       R15 R15 K26 ["PermissionCatalog"]
      124 CALL                             R14 1 1
      125 GETIMPORT                        R15 K5 [require]
      127 GETIMPORT                        R16 K1 [script]
      129 GETTABLEKS                       R16 R16 K22 ["Parent"]
      131 GETTABLEKS                       R16 R16 K27 ["PermissionKeys"]
      133 CALL                             R15 1 1
      134 GETIMPORT                        R16 K5 [require]
      136 GETIMPORT                        R17 K1 [script]
      138 GETTABLEKS                       R17 R17 K22 ["Parent"]
      140 GETTABLEKS                       R17 R17 K28 ["PermissionList"]
      142 CALL                             R16 1 1
      143 GETIMPORT                        R17 K5 [require]
      145 GETIMPORT                        R18 K1 [script]
      147 GETTABLEKS                       R18 R18 K22 ["Parent"]
      149 GETTABLEKS                       R18 R18 K29 ["PermissionsDraft"]
      151 CALL                             R17 1 1
      152 GETIMPORT                        R18 K5 [require]
      154 GETIMPORT                        R19 K1 [script]
      156 GETTABLEKS                       R19 R19 K22 ["Parent"]
      158 GETTABLEKS                       R19 R19 K30 ["TestIds"]
      160 CALL                             R18 1 1
      161 GETTABLEKS                       R19 R4 K31 ["Button"]
      163 GETTABLEKS                       R20 R4 K32 ["Divider"]
      165 GETTABLEKS                       R21 R4 K33 ["Dropdown"]
      167 GETTABLEKS                       R22 R4 K34 ["SearchInput"]
      169 GETTABLEKS                       R23 R4 K35 ["SegmentedControl"]
      171 GETTABLEKS                       R24 R4 K36 ["Text"]
      173 GETTABLEKS                       R25 R4 K37 ["Toggle"]
      175 GETTABLEKS                       R26 R4 K38 ["View"]
      177 GETTABLEKS                       R27 R4 K39 ["Enums"]
      179 GETTABLEKS                       R27 R27 K40 ["ButtonSize"]
      181 GETTABLEKS                       R28 R4 K39 ["Enums"]
      183 GETTABLEKS                       R28 R28 K41 ["ButtonVariant"]
      185 GETTABLEKS                       R29 R4 K39 ["Enums"]
      187 GETTABLEKS                       R29 R29 K42 ["InputSize"]
      189 GETTABLEKS                       R30 R4 K39 ["Enums"]
      191 GETTABLEKS                       R30 R30 K43 ["SearchInputShape"]
      193 GETTABLEKS                       R31 R1 K44 ["createElement"]
      195 GETIMPORT                        R32 K47 [UDim.new]
      197 LOADN                            R33 0
      198 LOADN                            R34 220
      199 CALL                             R32 2 1
      200 GETIMPORT                        R33 K47 [UDim.new]
      202 LOADN                            R34 0
      203 LOADN                            R35 320
      204 CALL                             R33 2 1
      205 GETIMPORT                        R34 K47 [UDim.new]
      207 LOADN                            R35 0
      208 LOADN                            R36 420
      209 CALL                             R34 2 1
      210 NEWTABLE                         R35 0 4
      212 DUPTABLE                         R36 K52 [{["id"] = "manual", ["labelKey"] = "PresetManual"}]
      213 DUPTABLE                         R37 K55 [{["id"] = "readonly", ["labelKey"] = "PresetSafe"}]
      214 DUPTABLE                         R38 K58 [{["id"] = "balanced", ["labelKey"] = "PresetBalanced"}]
      215 DUPTABLE                         R39 K61 [{["id"] = "permissive", ["labelKey"] = "PresetYolo"}]
      216 SETLIST                          R35 R36 4 [1]
      218 DUPTABLE                         R36 K66 [{["none"] = "LevelNone", ["readonly"] = "PresetSafe", ["balanced"] = "PresetBalanced", ["permissive"] = "PresetYolo", ["custom"] = "LevelCustom"}]
      219 DUPTABLE                         R37 K77 [{["Experience"] = "SectionExperience", ["Data"] = "SectionData", ["Monetization"] = "SectionMonetization", ["Players"] = "SectionPlayers", ["Other"] = "SectionOther"}]
      220 DUPCLOSURE                       R38 K78 [PROTO_1]
      221 DUPCLOSURE                       R39 K79 [PROTO_2]
      222 CAPTURE                          VAL R10
      223 CAPTURE                          VAL R15
      224 DUPCLOSURE                       R40 K80 [PROTO_3]
      225 DUPCLOSURE                       R41 K81 [PROTO_4]
      226 CAPTURE                          VAL R31
      227 CAPTURE                          VAL R24
      228 DUPCLOSURE                       R42 K82 [PROTO_5]
      229 CAPTURE                          VAL R31
      230 CAPTURE                          VAL R26
      231 CAPTURE                          VAL R18
      232 CAPTURE                          VAL R24
      233 CAPTURE                          VAL R20
      234 DUPCLOSURE                       R43 K83 [PROTO_6]
      235 CAPTURE                          VAL R31
      236 CAPTURE                          VAL R26
      237 CAPTURE                          VAL R24
      238 DUPCLOSURE                       R44 K84 [PROTO_8]
      239 CAPTURE                          VAL R17
      240 CAPTURE                          VAL R36
      241 CAPTURE                          VAL R14
      242 CAPTURE                          VAL R31
      243 CAPTURE                          VAL R21
      244 CAPTURE                          VAL R29
      245 CAPTURE                          VAL R32
      246 CAPTURE                          VAL R18
      247 DUPCLOSURE                       R45 K85 [PROTO_30]
      248 CAPTURE                          VAL R3
      249 CAPTURE                          VAL R1
      250 CAPTURE                          VAL R17
      251 CAPTURE                          VAL R6
      252 CAPTURE                          VAL R8
      253 CAPTURE                          VAL R13
      254 CAPTURE                          VAL R39
      255 CAPTURE                          VAL R36
      256 CAPTURE                          VAL R31
      257 CAPTURE                          VAL R26
      258 CAPTURE                          VAL R18
      259 CAPTURE                          VAL R24
      260 CAPTURE                          VAL R19
      261 CAPTURE                          VAL R27
      262 CAPTURE                          VAL R28
      263 CAPTURE                          VAL R35
      264 CAPTURE                          VAL R42
      265 CAPTURE                          VAL R43
      266 CAPTURE                          VAL R23
      267 CAPTURE                          VAL R29
      268 CAPTURE                          VAL R25
      269 CAPTURE                          VAL R22
      270 CAPTURE                          VAL R30
      271 CAPTURE                          VAL R34
      272 CAPTURE                          VAL R16
      273 CAPTURE                          VAL R40
      274 CAPTURE                          VAL R44
      275 CAPTURE                          VAL R12
      276 CAPTURE                          VAL R9
      277 CAPTURE                          VAL R14
      278 CAPTURE                          VAL R37
      279 CAPTURE                          VAL R11
      280 CAPTURE                          VAL R33
      281 CAPTURE                          VAL R20
      282 RETURN                           R45 1
