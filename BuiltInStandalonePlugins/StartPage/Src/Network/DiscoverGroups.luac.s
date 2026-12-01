PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETIMPORT                        R1 K5 [DateTime.fromIsoDate]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 1
       13 JUMPIFNOT                        R1 ; [+3]
       14 GETTABLEKS                       R2 R1 K6 ["UnixTimestampMillis"]
       16 RETURN                           R2 1
       17 LOADNIL                          R2
       18 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R2 K4 [{"DropdownLabel", "Key", "Query", "CreatedAt"}]
        1 GETTABLEKS                       R3 R1 K5 ["name"]
        3 SETTABLEKS                       R3 R2 K0 ["DropdownLabel"]
        5 GETTABLEKS                       R3 R1 K6 ["id"]
        7 SETTABLEKS                       R3 R2 K1 ["Key"]
        9 DUPTABLE                         R3 K9 [{"creatorType", "creatorTargetId"}]
       10 GETIMPORT                        R4 K13 [Enum.CreatorType.Group]
       12 GETTABLEKS                       R4 R4 K14 ["Name"]
       14 SETTABLEKS                       R4 R3 K7 ["creatorType"]
       16 GETTABLEKS                       R4 R1 K6 ["id"]
       18 SETTABLEKS                       R4 R3 K8 ["creatorTargetId"]
       20 SETTABLEKS                       R3 R2 K2 ["Query"]
       22 GETUPVAL                         R4 0
       23 JUMPIFNOT                        R4 ; [+21]
       24 GETTABLEKS                       R4 R1 K15 ["createdAt"]
       26 FASTCALL1                        TYPEOF R4 ; [+3]
       27 MOVE                             R6 R4
       28 GETIMPORT                        R5 K17 [typeof]
       30 CALL                             R5 1 1
       31 JUMPIFEQKS                       R5 K18 ["string"] ; [+3]
       33 LOADNIL                          R3
       34 JUMP                             ; [+11]
       35 GETIMPORT                        R5 K21 [DateTime.fromIsoDate]
       37 MOVE                             R6 R4
       38 CALL                             R5 1 1
       39 JUMPIFNOT                        R5 ; [+3]
       40 GETTABLEKS                       R3 R5 K22 ["UnixTimestampMillis"]
       42 JUMP                             ; [+3]
       43 LOADNIL                          R3
       44 JUMP                             ; [+1]
       45 LOADNIL                          R3
       46 SETTABLEKS                       R3 R2 K3 ["CreatedAt"]
       48 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["DropdownLabel"]
        2 NAMECALL                         R3 R3 K1 ["lower"]
        4 CALL                             R3 1 1
        5 GETTABLEKS                       R4 R1 K0 ["DropdownLabel"]
        7 NAMECALL                         R4 R4 K1 ["lower"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K0 ["groups"]
        5 JUMPIF                           R2 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R3 R1 K0 ["groups"]
       10 DUPCLOSURE                       R4 K1 [PROTO_1]
       11 CAPTURE                          UPVAL U2
       12 CALL                             R2 2 1
       13 GETUPVAL                         R3 2
       14 JUMPIF                           R3 ; [+5]
       15 GETIMPORT                        R3 K4 [table.sort]
       17 MOVE                             R4 R2
       18 DUPCLOSURE                       R5 K5 [PROTO_2]
       19 CALL                             R3 2 0
       20 GETUPVAL                         R3 3
       21 MOVE                             R4 R2
       22 CALL                             R3 1 0
       23 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["DiscoverGroups experienced an error: %*"]
        3 MOVE                             R4 R0
        4 NAMECALL                         R2 R2 K3 ["format"]
        6 CALL                             R2 2 1
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["composeUrl"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["CREATOR_GROUPS_SEARCH_URL"]
        6 GETTABLEKS                       R2 R2 K2 ["Prefix"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["CREATOR_GROUPS_SEARCH_URL"]
       11 GETTABLEKS                       R3 R3 K3 ["Url"]
       13 LOADK                            R4 K4 ["StudioStartPage"]
       14 CALL                             R3 1 -1
       15 CALL                             R1 -1 1
       16 GETUPVAL                         R2 2
       17 GETUPVAL                         R4 2
       18 MOVE                             R6 R1
       19 NAMECALL                         R4 R4 K5 ["get"]
       21 CALL                             R4 2 -1
       22 NAMECALL                         R2 R2 K6 ["parseJson"]
       24 CALL                             R2 -1 1
       25 NEWCLOSURE                       R5 P0
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          UPVAL U4
       28 CAPTURE                          UPVAL U5
       29 CAPTURE                          VAL R0
       30 NAMECALL                         R3 R2 K7 ["andThen"]
       32 CALL                             R3 2 1
       33 DUPCLOSURE                       R5 K8 [PROTO_4]
       34 NAMECALL                         R3 R3 K9 ["catch"]
       36 CALL                             R3 2 0
       37 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["SharedFlags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFIntDebugLuaStartPageLogging"]
       15 CALL                             R1 1 1
       16 CALL                             R1 0 1
       17 GETIMPORT                        R2 K5 [require]
       19 GETTABLEKS                       R3 R0 K6 ["Src"]
       21 GETTABLEKS                       R3 R3 K7 ["SharedFlags"]
       23 GETTABLEKS                       R3 R3 K9 ["getFFlagLuaStartPageGroupSelectorAlignment"]
       25 CALL                             R2 1 1
       26 CALL                             R2 0 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K10 ["Packages"]
       31 GETTABLEKS                       R4 R4 K11 ["Framework"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K12 ["Types"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Src"]
       45 GETTABLEKS                       R6 R6 K13 ["Models"]
       47 GETTABLEKS                       R6 R6 K14 ["ApiArrayResponseGroupModel"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K15 ["Network"]
       56 GETTABLEKS                       R7 R7 K16 ["Urls"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Src"]
       63 GETTABLEKS                       R8 R8 K17 ["Util"]
       65 GETTABLEKS                       R8 R8 K18 ["Services"]
       67 CALL                             R7 1 1
       68 GETTABLEKS                       R7 R7 K19 ["Networking"]
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K6 ["Src"]
       74 GETTABLEKS                       R9 R9 K17 ["Util"]
       76 GETTABLEKS                       R9 R9 K20 ["createResponseValidator"]
       78 CALL                             R8 1 1
       79 GETTABLEKS                       R9 R3 K21 ["RobloxAPI"]
       81 GETTABLEKS                       R9 R9 K22 ["Url"]
       83 GETTABLEKS                       R10 R7 K23 ["new"]
       85 DUPTABLE                         R11 K27 [{["isInternal"] = True, ["loggingLevel"]}]
       86 SETTABLEKS                       R1 R11 K26 ["loggingLevel"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K10 ["Packages"]
       93 GETTABLEKS                       R12 R12 K28 ["Dash"]
       95 CALL                             R11 1 1
       96 GETTABLEKS                       R12 R11 K29 ["collectArray"]
       98 MOVE                             R13 R8
       99 GETTABLEKS                       R14 R5 K30 ["validate"]
      101 CALL                             R13 1 1
      102 GETTABLEKS                       R14 R9 K23 ["new"]
      104 CALL                             R14 0 1
      105 DUPCLOSURE                       R15 K31 [PROTO_0]
      106 DUPCLOSURE                       R16 K32 [PROTO_5]
      107 CAPTURE                          VAL R14
      108 CAPTURE                          VAL R6
      109 CAPTURE                          VAL R10
      110 CAPTURE                          VAL R13
      111 CAPTURE                          VAL R12
      112 CAPTURE                          VAL R2
      113 RETURN                           R16 1
