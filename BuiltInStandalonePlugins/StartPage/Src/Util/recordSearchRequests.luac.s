PROTO_0:
        0 DUPTABLE                         R0 K1 [{"data"}]
        1 DUPTABLE                         R1 K3 [{"universe"}]
        2 DUPTABLE                         R2 K27 [{["created"] = "2013-11-01T08:47:14.07Z", ["creatorName"] = "Ben", ["creatorTargetId"] = 999, ["creatorType"] = "Group", ["id"] = 555, ["isActive"] = True, ["isArchived"] = False, ["name"] = "Backyardigans", ["privacyType"] = "Public", ["audiences"], ["rootPlaceId"] = 101, ["updated"] = "2023-05-02T22:03:01.107Z"}]
        3 NEWTABLE                         R3 0 1
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K21 ["Public"]
        8 SETLIST                          R3 R4 1 [1]
       10 SETTABLEKS                       R3 R2 K22 ["audiences"]
       12 SETTABLEKS                       R2 R1 K2 ["universe"]
       14 SETTABLEKS                       R1 R0 K0 ["data"]
       16 RETURN                           R0 1

PROTO_1:
        0 GETIMPORT                        R3 K2 [string.find]
        2 MOVE                             R4 R1
        3 LOADK                            R5 K3 ["universes/v1/search"]
        4 LOADN                            R6 1
        5 LOADB                            R7 1
        6 CALL                             R3 4 1
        7 JUMPIFNOTEQKNIL                  R3 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 JUMPIFNOT                        R2 ; [+13]
       12 GETIMPORT                        R3 K5 [table.find]
       14 GETUPVAL                         R4 0
       15 MOVE                             R5 R1
       16 CALL                             R3 2 1
       17 JUMPIF                           R3 ; [+7]
       18 GETUPVAL                         R4 0
       19 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       21 MOVE                             R5 R1
       22 GETIMPORT                        R3 K7 [table.insert]
       24 CALL                             R3 2 0
       25 GETUPVAL                         R4 1
       26 GETTABLE                         R3 R4 R1
       27 JUMPIFNOTEQKNIL                  R3 ; [+2]
       29 JUMPIF                           R2 ; [+1]
       30 RETURN                           R3 1
       31 DUPCLOSURE                       R4 K8 [PROTO_0]
       32 CAPTURE                          UPVAL U2
       33 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Networking"]
        3 GETTABLEKS                       R1 R0 K1 ["apis"]
        5 NEWTABLE                         R2 0 0
        7 NEWTABLE                         R4 0 0
        9 DUPTABLE                         R5 K3 [{"__index"}]
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          VAL R2
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U1
       14 SETTABLEKS                       R6 R5 K2 ["__index"]
       16 FASTCALL2                        SETMETATABLE R4 R5 ; [+3]
       18 GETIMPORT                        R3 K5 [setmetatable]
       20 CALL                             R3 2 1
       21 SETTABLEKS                       R3 R0 K1 ["apis"]
       23 RETURN                           R2 1

PROTO_3:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 LOADB                            R7 1
        5 MOVE                             R8 R1
        6 LOADNIL                          R9
        7 LOADNIL                          R10
        8 FORGPREP                         R8
        9 GETIMPORT                        R13 K2 [string.find]
       11 MOVE                             R14 R6
       12 MOVE                             R15 R12
       13 LOADN                            R16 1
       14 LOADB                            R17 1
       15 CALL                             R13 4 1
       16 JUMPIF                           R13 ; [+2]
       17 LOADB                            R7 0
       18 JUMP                             ; [+2]
       19 FORGLOOP                         R8 2 ; [-11]
       21 JUMPIFNOT                        R7 ; [+2]
       22 LOADB                            R8 1
       23 RETURN                           R8 1
       24 FORGLOOP                         R2 2 ; [-21]
       26 LOADB                            R2 0
       27 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 GETTABLEKS                       R2 R2 K8 ["Audience"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Util"]
       22 GETTABLEKS                       R3 R3 K10 ["Services"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K11 [PROTO_2]
       26 CAPTURE                          VAL R2
       27 CAPTURE                          VAL R1
       28 DUPCLOSURE                       R4 K12 [PROTO_3]
       29 DUPTABLE                         R5 K15 [{"record", "contains"}]
       30 SETTABLEKS                       R3 R5 K13 ["record"]
       32 SETTABLEKS                       R4 R5 K14 ["contains"]
       34 RETURN                           R5 1
