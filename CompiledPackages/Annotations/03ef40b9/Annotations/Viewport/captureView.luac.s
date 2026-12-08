PROTO_0:
        0 DUPTABLE                         R2 K2 [{"viewportSize", "camera"}]
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETTABLEKS                       R3 R0 K3 ["ViewportSize"]
        4 JUMP                             ; [+4]
        5 MOVE                             R3 R1
        6 JUMPIF                           R3 ; [+2]
        7 GETIMPORT                        R3 K6 [Vector2.zero]
        9 SETTABLEKS                       R3 R2 K0 ["viewportSize"]
       11 JUMPIFNOT                        R0 ; [+14]
       12 DUPTABLE                         R3 K10 [{"transform", "fieldOfView", "fieldOfViewMode"}]
       13 GETTABLEKS                       R4 R0 K11 ["CFrame"]
       15 SETTABLEKS                       R4 R3 K7 ["transform"]
       17 GETTABLEKS                       R4 R0 K12 ["FieldOfView"]
       19 SETTABLEKS                       R4 R3 K8 ["fieldOfView"]
       21 GETTABLEKS                       R4 R0 K13 ["FieldOfViewMode"]
       23 SETTABLEKS                       R4 R3 K9 ["fieldOfViewMode"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R3
       27 SETTABLEKS                       R3 R2 K1 ["camera"]
       29 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Viewport"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 RETURN                           R2 1
