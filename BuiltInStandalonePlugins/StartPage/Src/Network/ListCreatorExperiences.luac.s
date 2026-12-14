PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R2 R1 K0 ["data"]
        5 JUMPIF                           R2 ; [+2]
        6 NEWTABLE                         R2 0 0
        8 MOVE                             R3 R2
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 FORGPREP                         R3
       12 GETTABLEKS                       R8 R7 K1 ["id"]
       14 JUMPIFNOT                        R8 ; [+28]
       15 GETTABLEKS                       R8 R7 K2 ["name"]
       17 JUMPIFNOT                        R8 ; [+25]
       18 GETUPVAL                         R9 1
       19 GETTABLEKS                       R10 R7 K1 ["id"]
       21 GETTABLE                         R8 R9 R10
       22 JUMPIF                           R8 ; [+20]
       23 GETUPVAL                         R8 1
       24 GETTABLEKS                       R9 R7 K1 ["id"]
       26 LOADB                            R10 1
       27 SETTABLE                         R10 R8 R9
       28 GETUPVAL                         R9 2
       29 DUPTABLE                         R10 K3 [{"id", "name"}]
       30 GETTABLEKS                       R11 R7 K1 ["id"]
       32 SETTABLEKS                       R11 R10 K1 ["id"]
       34 GETTABLEKS                       R11 R7 K2 ["name"]
       36 SETTABLEKS                       R11 R10 K2 ["name"]
       38 FASTCALL2                        TABLE_INSERT R9 R10 ; [+3]
       40 GETIMPORT                        R8 K6 [table.insert]
       42 CALL                             R8 2 0
       43 FORGLOOP                         R3 2 ; [-32]
       45 GETUPVAL                         R5 3
       46 ADDK                             R4 R5 K8 [1]
       47 MULK                             R3 R4 K7 [100]
       48 LOADB                            R4 1
       49 LENGTH                           R5 R2
       50 LOADN                            R6 100
       51 JUMPIFLT                         R5 R6 ; [+12]
       53 LOADB                            R4 0
       54 GETTABLEKS                       R5 R1 K9 ["totalResults"]
       56 JUMPIFEQKNIL                     R5 ; [+7]
       58 GETTABLEKS                       R5 R1 K9 ["totalResults"]
       60 JUMPIFLE                         R5 R3 ; [+2]
       62 LOADB                            R4 0 +1
       63 LOADB                            R4 1
       64 JUMPIFNOT                        R4 ; [+5]
       65 DUPTABLE                         R5 K13 [{["experiences"], ["isTruncated"] = False}]
       66 GETUPVAL                         R6 2
       67 SETTABLEKS                       R6 R5 K10 ["experiences"]
       69 RETURN                           R5 1
       70 GETUPVAL                         R6 3
       71 ADDK                             R5 R6 K8 [1]
       72 LOADN                            R6 100
       73 JUMPIFNOTLE                      R6 R5 ; [+6]
       75 DUPTABLE                         R5 K15 [{["experiences"], ["isTruncated"] = True}]
       76 GETUPVAL                         R6 2
       77 SETTABLEKS                       R6 R5 K10 ["experiences"]
       79 RETURN                           R5 1
       80 GETUPVAL                         R5 4
       81 GETUPVAL                         R7 3
       82 ADDK                             R6 R7 K8 [1]
       83 CALL                             R5 1 -1
       84 RETURN                           R5 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R2 R2 K1 ["composeUrl"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["EXPERIENCES_SEARCH_URL"]
        9 GETTABLEKS                       R3 R3 K3 ["Prefix"]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K2 ["EXPERIENCES_SEARCH_URL"]
       14 GETTABLEKS                       R4 R4 K4 ["Url"]
       16 CALL                             R4 0 1
       17 GETUPVAL                         R5 2
       18 CALL                             R2 3 1
       19 LOADK                            R3 K5 ["&surface=StudioStartPage&PageIndex=%*&PageSize=%*"]
       20 MOVE                             R5 R0
       21 LOADN                            R6 100
       22 NAMECALL                         R3 R3 K6 ["format"]
       24 CALL                             R3 3 1
       25 CONCAT                           R1 R2 R3
       26 GETUPVAL                         R2 3
       27 GETUPVAL                         R4 3
       28 MOVE                             R6 R1
       29 NAMECALL                         R4 R4 K7 ["get"]
       31 CALL                             R4 2 -1
       32 NAMECALL                         R2 R2 K8 ["parseJson"]
       34 CALL                             R2 -1 1
       35 NEWCLOSURE                       R4 P0
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          UPVAL U6
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U7
       41 NAMECALL                         R2 R2 K9 ["andThen"]
       43 CALL                             R2 2 1
       44 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADN                            R1 0
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R1
       12 CAPTURE                          VAL R3
       13 GETUPVAL                         R4 4
       14 GETTABLEKS                       R4 R4 K0 ["resolve"]
       16 CALL                             R4 0 1
       17 NEWCLOSURE                       R6 P1
       18 CAPTURE                          VAL R3
       19 NAMECALL                         R4 R4 K1 ["andThen"]
       21 CALL                             R4 2 1
       22 RETURN                           R4 1

PROTO_4:
        0 DUPTABLE                         R1 K5 [{[1] = "Experiences", ["creatorType"] = "Team", ["creatorTargetId"]}]
        1 FASTCALL1                        TOSTRING R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K7 [tostring]
        5 CALL                             R2 1 1
        6 SETTABLEKS                       R2 R1 K4 ["creatorTargetId"]
        8 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 1
        5 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K5 [{[1] = "Experiences", ["creatorType"] = "Team", ["creatorTargetId"]}]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R4 R0
        4 GETIMPORT                        R3 K7 [tostring]
        6 CALL                             R3 1 1
        7 SETTABLEKS                       R3 R2 K4 ["creatorTargetId"]
        9 CALL                             R1 1 1
       10 RETURN                           R1 1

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
       19 GETTABLEKS                       R3 R0 K9 ["Packages"]
       21 GETTABLEKS                       R3 R3 K10 ["Framework"]
       23 CALL                             R2 1 1
       24 GETIMPORT                        R3 K5 [require]
       26 GETTABLEKS                       R4 R0 K6 ["Src"]
       28 GETTABLEKS                       R4 R4 K11 ["Models"]
       30 GETTABLEKS                       R4 R4 K12 ["SearchUniversesResponse"]
       32 CALL                             R3 1 1
       33 GETIMPORT                        R4 K5 [require]
       35 GETTABLEKS                       R5 R0 K6 ["Src"]
       37 GETTABLEKS                       R5 R5 K13 ["Util"]
       39 GETTABLEKS                       R5 R5 K14 ["TypedPromise"]
       41 CALL                             R4 1 1
       42 GETIMPORT                        R5 K5 [require]
       44 GETTABLEKS                       R6 R0 K6 ["Src"]
       46 GETTABLEKS                       R6 R6 K15 ["Types"]
       48 CALL                             R5 1 1
       49 GETIMPORT                        R6 K5 [require]
       51 GETTABLEKS                       R7 R0 K6 ["Src"]
       53 GETTABLEKS                       R7 R7 K16 ["Network"]
       55 GETTABLEKS                       R7 R7 K17 ["Urls"]
       57 CALL                             R6 1 1
       58 GETIMPORT                        R7 K5 [require]
       60 GETTABLEKS                       R8 R0 K6 ["Src"]
       62 GETTABLEKS                       R8 R8 K13 ["Util"]
       64 GETTABLEKS                       R8 R8 K18 ["Services"]
       66 CALL                             R7 1 1
       67 GETTABLEKS                       R7 R7 K19 ["Networking"]
       69 GETIMPORT                        R8 K5 [require]
       71 GETTABLEKS                       R9 R0 K6 ["Src"]
       73 GETTABLEKS                       R9 R9 K13 ["Util"]
       75 GETTABLEKS                       R9 R9 K20 ["createResponseValidator"]
       77 CALL                             R8 1 1
       78 GETIMPORT                        R9 K5 [require]
       80 GETTABLEKS                       R10 R0 K6 ["Src"]
       82 GETTABLEKS                       R10 R10 K13 ["Util"]
       84 GETTABLEKS                       R10 R10 K21 ["creatorIdentityToQuery"]
       86 CALL                             R9 1 1
       87 GETTABLEKS                       R10 R2 K22 ["RobloxAPI"]
       89 GETTABLEKS                       R10 R10 K23 ["Url"]
       91 GETTABLEKS                       R11 R7 K24 ["new"]
       93 DUPTABLE                         R12 K28 [{["isInternal"] = True, ["loggingLevel"]}]
       94 SETTABLEKS                       R1 R12 K27 ["loggingLevel"]
       96 CALL                             R11 1 1
       97 MOVE                             R12 R8
       98 GETTABLEKS                       R13 R3 K29 ["validate"]
      100 CALL                             R12 1 1
      101 DUPCLOSURE                       R13 K30 [PROTO_3]
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R11
      105 CAPTURE                          VAL R12
      106 CAPTURE                          VAL R4
      107 DUPCLOSURE                       R14 K31 [PROTO_4]
      108 DUPTABLE                         R15 K35 [{"ownedBy", "sharedWith", "sharedQuery"}]
      109 DUPCLOSURE                       R16 K36 [PROTO_5]
      110 CAPTURE                          VAL R13
      111 CAPTURE                          VAL R9
      112 SETTABLEKS                       R16 R15 K32 ["ownedBy"]
      114 DUPCLOSURE                       R16 K37 [PROTO_6]
      115 CAPTURE                          VAL R13
      116 SETTABLEKS                       R16 R15 K33 ["sharedWith"]
      118 SETTABLEKS                       R14 R15 K34 ["sharedQuery"]
      120 RETURN                           R15 1
