PROTO_0:
        0 LOADK                            R3 K0 ["^https://create%.roblox%.com/store/asset/(%d+)"]
        1 NAMECALL                         R1 R0 K1 ["match"]
        3 CALL                             R1 2 1
        4 JUMPIFEQKNIL                     R1 ; [+2]
        6 RETURN                           R1 1
        7 LOADK                            R4 K2 ["^https://www%.roblox%.com/catalog/(%d+)"]
        8 NAMECALL                         R2 R0 K1 ["match"]
       10 CALL                             R2 2 1
       11 JUMPIF                           R2 ; [+4]
       12 LOADK                            R4 K3 ["^https://www%.roblox%.com/library/(%d+)"]
       13 NAMECALL                         R2 R0 K1 ["match"]
       15 CALL                             R2 2 1
       16 MOVE                             R1 R2
       17 JUMPIFEQKNIL                     R1 ; [+2]
       19 RETURN                           R1 1
       20 LOADK                            R4 K4 ["^http://www%.roblox%.com"]
       21 NAMECALL                         R2 R0 K1 ["match"]
       23 CALL                             R2 2 1
       24 JUMPIFEQKNIL                     R2 ; [+9]
       26 LOADK                            R4 K5 ["[?&]id=(%d+)"]
       27 NAMECALL                         R2 R0 K1 ["match"]
       29 CALL                             R2 2 1
       30 MOVE                             R1 R2
       31 JUMPIFEQKNIL                     R1 ; [+2]
       33 RETURN                           R1 1
       34 LOADNIL                          R2
       35 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
