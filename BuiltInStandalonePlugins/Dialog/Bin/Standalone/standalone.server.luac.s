MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [plugin]
        9 LOADK                            R3 K6 ["__RBX_PreInit"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstChild"]
       12 CALL                             R1 2 1
       13 JUMPIFEQKNIL                     R1 ; [+4]
       15 LOADNIL                          R2
       16 SETTABLEKS                       R2 R1 K8 ["Parent"]
       18 GETIMPORT                        R2 K10 [require]
       20 GETTABLEKS                       R3 R0 K11 ["Bin"]
       22 GETTABLEKS                       R3 R3 K12 ["Common"]
       24 GETTABLEKS                       R3 R3 K13 ["defineLuaFlags"]
       26 CALL                             R2 1 0
       27 GETIMPORT                        R2 K10 [require]
       29 GETTABLEKS                       R3 R0 K11 ["Bin"]
       31 GETTABLEKS                       R3 R3 K12 ["Common"]
       33 GETTABLEKS                       R3 R3 K14 ["pluginType"]
       35 CALL                             R2 1 1
       36 GETTABLEKS                       R3 R2 K15 ["get"]
       38 CALL                             R3 0 1
       39 GETTABLEKS                       R4 R2 K16 ["Standalone"]
       41 JUMPIFEQ                         R3 R4 ; [+2]
       43 RETURN                           R0 0
       44 GETIMPORT                        R3 K10 [require]
       46 GETTABLEKS                       R4 R0 K11 ["Bin"]
       48 GETTABLEKS                       R4 R4 K12 ["Common"]
       50 GETTABLEKS                       R4 R4 K17 ["setup"]
       52 CALL                             R3 1 1
       53 MOVE                             R4 R3
       54 GETIMPORT                        R5 K5 [plugin]
       56 CALL                             R4 1 0
       57 RETURN                           R0 0
