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
       22 GETTABLEKS                       R3 R3 K11 ["Serialization"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K12 [PROTO_0]
       26 DUPCLOSURE                       R4 K13 [PROTO_1]
       27 CAPTURE                          VAL R2
       28 DUPTABLE                         R5 K16 [{"capture", "write"}]
       29 SETTABLEKS                       R3 R5 K14 ["capture"]
       31 SETTABLEKS                       R4 R5 K15 ["write"]
       33 RETURN                           R5 1
