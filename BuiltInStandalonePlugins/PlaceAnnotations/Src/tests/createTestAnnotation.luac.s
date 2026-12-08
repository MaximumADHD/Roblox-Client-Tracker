PROTO_0:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["CoreGui"]
        3 NAMECALL                         R1 R1 K3 ["GetService"]
        5 CALL                             R1 2 1
        6 LOADK                            R3 K4 ["PlaceAnnotations"]
        7 NAMECALL                         R1 R1 K5 ["FindFirstChild"]
        9 CALL                             R1 2 1
       10 JUMPIF                           R1 ; [+15]
       11 GETIMPORT                        R1 K8 [Instance.new]
       13 LOADK                            R2 K9 ["Folder"]
       14 CALL                             R1 1 1
       15 LOADK                            R2 K4 ["PlaceAnnotations"]
       16 SETTABLEKS                       R2 R1 K10 ["Name"]
       18 GETIMPORT                        R2 K1 [game]
       20 LOADK                            R4 K2 ["CoreGui"]
       21 NAMECALL                         R2 R2 K3 ["GetService"]
       23 CALL                             R2 2 1
       24 SETTABLEKS                       R2 R1 K11 ["Parent"]
       26 GETIMPORT                        R1 K8 [Instance.new]
       28 LOADK                            R2 K12 ["Part"]
       29 CALL                             R1 1 1
       30 GETIMPORT                        R2 K1 [game]
       32 GETTABLEKS                       R2 R2 K13 ["Workspace"]
       34 SETTABLEKS                       R2 R1 K11 ["Parent"]
       36 GETIMPORT                        R2 K8 [Instance.new]
       38 LOADK                            R3 K14 ["WorkspaceAnnotation"]
       39 CALL                             R2 1 1
       40 NAMECALL                         R3 R2 K15 ["GetStringUniqueId"]
       42 CALL                             R3 1 1
       43 SETTABLEKS                       R3 R2 K10 ["Name"]
       45 LOADK                            R3 K16 [123456789]
       46 SETTABLEKS                       R3 R2 K17 ["AuthorId"]
       48 GETIMPORT                        R3 K20 [DateTime.now]
       50 CALL                             R3 0 1
       51 GETTABLEKS                       R3 R3 K21 ["UnixTimestamp"]
       53 SETTABLEKS                       R3 R2 K22 ["CreationTimeUnix"]
       55 GETTABLEKS                       R3 R2 K22 ["CreationTimeUnix"]
       57 SETTABLEKS                       R3 R2 K23 ["LastModifiedTimeUnix"]
       59 SETTABLEKS                       R1 R2 K24 ["Adornee"]
       61 LOADK                            R3 K25 [""]
       62 SETTABLEKS                       R3 R2 K26 ["TaggedUsers"]
       64 LOADK                            R3 K27 ["TestChannel"]
       65 SETTABLEKS                       R3 R2 K28 ["ChannelId"]
       67 JUMPIFNOT                        R0 ; [+2]
       68 SETTABLEKS                       R0 R2 K29 ["Contents"]
       70 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
