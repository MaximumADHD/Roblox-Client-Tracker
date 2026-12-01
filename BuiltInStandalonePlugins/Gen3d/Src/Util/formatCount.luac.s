PROTO_0:
        0 FASTCALL1                        MATH_FLOOR R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K2 [math.floor]
        4 CALL                             R3 1 1
        5 FASTCALL1                        MATH_ABS R3 ; [+2]
        6 GETIMPORT                        R2 K4 [math.abs]
        8 CALL                             R2 1 1
        9 FASTCALL1                        TOSTRING R2 ; [+2]
       10 GETIMPORT                        R1 K6 [tostring]
       12 CALL                             R1 1 1
       13 GETIMPORT                        R2 K9 [string.reverse]
       15 GETIMPORT                        R3 K11 [string.gsub]
       17 GETIMPORT                        R4 K9 [string.reverse]
       19 MOVE                             R5 R1
       20 CALL                             R4 1 1
       21 LOADK                            R5 K12 ["(%d%d%d)"]
       22 LOADK                            R6 K13 ["%1,"]
       23 CALL                             R3 3 1
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K11 [string.gsub]
       27 MOVE                             R4 R2
       28 LOADK                            R5 K14 ["^,"]
       29 LOADK                            R6 K15 [""]
       30 CALL                             R3 3 1
       31 MOVE                             R2 R3
       32 LOADN                            R4 0
       33 JUMPIFNOTLT                      R0 R4 ; [+7]
       35 LOADK                            R3 K16 ["-%*"]
       36 MOVE                             R5 R2
       37 NAMECALL                         R3 R3 K17 ["format"]
       39 CALL                             R3 2 1
       40 RETURN                           R3 1
       41 MOVE                             R3 R2
       42 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
