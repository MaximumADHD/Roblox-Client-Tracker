PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["objects"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 DUPTABLE                         R9 K5 [{"target", "name", "className", "path"}]
        8 SETTABLEKS                       R6 R9 K1 ["target"]
       10 GETTABLEKS                       R10 R6 K6 ["Name"]
       12 SETTABLEKS                       R10 R9 K2 ["name"]
       14 GETTABLEKS                       R10 R6 K7 ["ClassName"]
       16 SETTABLEKS                       R10 R9 K3 ["className"]
       18 NAMECALL                         R10 R6 K8 ["GetFullName"]
       20 CALL                             R10 1 1
       21 SETTABLEKS                       R10 R9 K4 ["path"]
       23 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       25 MOVE                             R8 R1
       26 GETIMPORT                        R7 K11 [table.insert]
       28 CALL                             R7 2 0
       29 FORGLOOP                         R2 2 ; [-23]
       31 DUPTABLE                         R2 K13 [{"targets"}]
       32 SETTABLEKS                       R1 R2 K12 ["targets"]
       34 RETURN                           R2 1

PROTO_1:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["Folder"]
        3 CALL                             R2 1 1
        4 LOADK                            R3 K4 ["Targets"]
        5 SETTABLEKS                       R3 R2 K5 ["Name"]
        7 GETTABLEKS                       R3 R0 K6 ["targets"]
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 FORGPREP                         R3
       12 GETUPVAL                         R8 0
       13 GETTABLEKS                       R8 R8 K7 ["writeTargetReference"]
       15 FASTCALL1                        TOSTRING R6 ; [+3]
       16 MOVE                             R10 R6
       17 GETIMPORT                        R9 K9 [tostring]
       19 CALL                             R9 1 1
       20 MOVE                             R10 R7
       21 MOVE                             R11 R2
       22 CALL                             R8 3 0
       23 FORGLOOP                         R3 2 ; [-12]
       25 SETTABLEKS                       R1 R2 K10 ["Parent"]
       27 RETURN                           R0 0

PROTO_2:
        0 LOADK                            R3 K0 ["Targets"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        3 CALL                             R1 2 1
        4 MOVE                             R3 R1
        5 JUMPIFNOT                        R3 ; [+4]
        6 LOADK                            R5 K2 ["Folder"]
        7 NAMECALL                         R3 R1 K3 ["IsA"]
        9 CALL                             R3 2 1
       10 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       12 LOADK                            R4 K4 ["A selection needs a Targets folder"]
       13 GETIMPORT                        R2 K6 [assert]
       15 CALL                             R2 2 0
       16 NEWTABLE                         R2 0 0
       18 NAMECALL                         R3 R1 K7 ["GetChildren"]
       20 CALL                             R3 1 3
       21 FORGPREP                         R3
       22 LOADK                            R11 K8 ["ObjectValue"]
       23 NAMECALL                         R9 R7 K3 ["IsA"]
       25 CALL                             R9 2 1
       26 FASTCALL2K                       ASSERT R9 K9 ; [+4]
       28 LOADK                            R10 K9 ["Selection targets must be ObjectValues"]
       29 GETIMPORT                        R8 K6 [assert]
       31 CALL                             R8 2 0
       32 GETTABLEKS                       R9 R7 K10 ["Name"]
       34 FASTCALL1                        TONUMBER R9 ; [+2]
       35 GETIMPORT                        R8 K12 [tonumber]
       37 CALL                             R8 1 1
       38 GETUPVAL                         R9 0
       39 GETTABLEKS                       R9 R9 K13 ["readTargetReference"]
       41 MOVE                             R10 R7
       42 CALL                             R9 1 1
       43 SETTABLE                         R9 R2 R8
       44 FORGLOOP                         R3 2 ; [-23]
       46 DUPTABLE                         R3 K15 [{"targets"}]
       47 SETTABLEKS                       R2 R3 K14 ["targets"]
       49 RETURN                           R3 1

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["targets"]
        2 LENGTH                           R1 R2
        3 LOADK                            R2 K1 ["%* %* selected"]
        4 MOVE                             R4 R1
        5 JUMPIFNOTEQKN                    R1 K2 [1] ; [+3]
        7 LOADK                            R5 K3 ["object"]
        8 JUMP                             ; [+1]
        9 LOADK                            R5 K4 ["objects"]
       10 NAMECALL                         R2 R2 K5 ["format"]
       12 CALL                             R2 3 1
       13 RETURN                           R2 1

PROTO_4:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R4 R0 K0 ["targets"]
        6 LOADNIL                          R5
        7 LOADNIL                          R6
        8 FORGPREP                         R4
        9 GETIMPORT                        R9 K3 [table.clone]
       11 MOVE                             R10 R8
       12 CALL                             R9 1 1
       13 LOADNIL                          R10
       14 SETTABLEKS                       R10 R9 K4 ["target"]
       16 FASTCALL2                        TABLE_INSERT R2 R9 ; [+5]
       18 MOVE                             R11 R2
       19 MOVE                             R12 R9
       20 GETIMPORT                        R10 K6 [table.insert]
       22 CALL                             R10 2 0
       23 MOVE                             R11 R3
       24 GETUPVAL                         R12 0
       25 GETTABLEKS                       R12 R12 K7 ["fromInstance"]
       27 GETTABLEKS                       R13 R8 K4 ["target"]
       29 MOVE                             R14 R1
       30 LOADNIL                          R15
       31 CALL                             R12 3 -1
       32 FASTCALL                         TABLE_INSERT ; [+2]
       33 GETIMPORT                        R10 K6 [table.insert]
       35 CALL                             R10 -1 0
       36 FORGLOOP                         R4 2 ; [-28]
       38 DUPTABLE                         R4 K10 [{"context", "targetReferences"}]
       39 DUPTABLE                         R5 K11 [{"targets"}]
       40 SETTABLEKS                       R2 R5 K0 ["targets"]
       42 SETTABLEKS                       R5 R4 K8 ["context"]
       44 SETTABLEKS                       R3 R4 K9 ["targetReferences"]
       46 RETURN                           R4 1

PROTO_5:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R0 K0 ["context"]
        4 GETTABLEKS                       R3 R3 K1 ["targets"]
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 GETIMPORT                        R8 K4 [table.clone]
       11 MOVE                             R9 R7
       12 CALL                             R8 1 1
       13 MOVE                             R9 R1
       14 GETTABLEKS                       R11 R0 K5 ["targetReferences"]
       16 GETTABLE                         R10 R11 R6
       17 CALL                             R9 1 2
       18 SETTABLEKS                       R9 R8 K6 ["target"]
       20 SETTABLEKS                       R10 R8 K7 ["playtestMatch"]
       22 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       24 MOVE                             R10 R2
       25 MOVE                             R11 R8
       26 GETIMPORT                        R9 K9 [table.insert]
       28 CALL                             R9 2 0
       29 FORGLOOP                         R3 2 ; [-21]
       31 DUPTABLE                         R3 K10 [{"targets"}]
       32 SETTABLEKS                       R2 R3 K1 ["targets"]
       34 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tools"]
       11 GETTABLEKS                       R2 R2 K7 ["Selection"]
       13 GETTABLEKS                       R2 R2 K8 ["Types"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Adapters"]
       20 GETTABLEKS                       R3 R3 K10 ["Persistence"]
       22 GETTABLEKS                       R3 R3 K11 ["CommonTypes"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K9 ["Adapters"]
       29 GETTABLEKS                       R4 R4 K12 ["Playtest"]
       31 GETTABLEKS                       R4 R4 K13 ["InstanceReference"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K9 ["Adapters"]
       38 GETTABLEKS                       R5 R5 K10 ["Persistence"]
       40 GETTABLEKS                       R5 R5 K14 ["Serialization"]
       42 CALL                             R4 1 1
       43 DUPCLOSURE                       R5 K15 [PROTO_0]
       44 DUPCLOSURE                       R6 K16 [PROTO_1]
       45 CAPTURE                          VAL R4
       46 DUPCLOSURE                       R7 K17 [PROTO_2]
       47 CAPTURE                          VAL R4
       48 DUPCLOSURE                       R8 K18 [PROTO_3]
       49 DUPCLOSURE                       R9 K19 [PROTO_4]
       50 CAPTURE                          VAL R3
       51 DUPCLOSURE                       R10 K20 [PROTO_5]
       52 DUPTABLE                         R11 K30 [{["kind"] = "selection", ["childName"] = "Selection", ["capture"], ["write"], ["read"], ["describe"], ["toPlaytestWire"], ["fromPlaytestWire"]}]
       53 SETTABLEKS                       R5 R11 K24 ["capture"]
       55 SETTABLEKS                       R6 R11 K25 ["write"]
       57 SETTABLEKS                       R7 R11 K26 ["read"]
       59 SETTABLEKS                       R8 R11 K27 ["describe"]
       61 SETTABLEKS                       R9 R11 K28 ["toPlaytestWire"]
       63 SETTABLEKS                       R10 R11 K29 ["fromPlaytestWire"]
       65 RETURN                           R11 1
