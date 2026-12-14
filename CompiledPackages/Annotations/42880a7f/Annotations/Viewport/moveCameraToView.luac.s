PROTO_0:
        0 GETTABLEKS                       R2 R1 K0 ["camera"]
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETTABLEKS                       R3 R2 K1 ["transform"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["raycastVisibleSurface"]
        9 GETIMPORT                        R5 K5 [Ray.new]
       11 GETTABLEKS                       R6 R3 K6 ["Position"]
       13 GETTABLEKS                       R7 R3 K7 ["LookVector"]
       15 CALL                             R5 2 -1
       16 CALL                             R4 -1 1
       17 JUMPIFNOT                        R4 ; [+3]
       18 GETTABLEKS                       R5 R4 K8 ["Distance"]
       20 JUMP                             ; [+1]
       21 LOADN                            R5 100
       22 SETTABLEKS                       R3 R0 K9 ["CFrame"]
       24 GETIMPORT                        R6 K10 [CFrame.new]
       26 GETTABLEKS                       R8 R3 K6 ["Position"]
       28 GETTABLEKS                       R10 R3 K7 ["LookVector"]
       30 MUL                              R9 R10 R5
       31 ADD                              R7 R8 R9
       32 CALL                             R6 1 1
       33 SETTABLEKS                       R6 R0 K11 ["Focus"]
       35 GETTABLEKS                       R6 R2 K12 ["fieldOfView"]
       37 SETTABLEKS                       R6 R0 K13 ["FieldOfView"]
       39 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Tools"]
       11 GETTABLEKS                       R2 R2 K7 ["Comment"]
       13 GETTABLEKS                       R2 R2 K8 ["Capture"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Viewport"]
       20 GETTABLEKS                       R3 R3 K10 ["Types"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K11 [PROTO_0]
       24 CAPTURE                          VAL R1
       25 RETURN                           R3 1
