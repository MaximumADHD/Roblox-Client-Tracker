PROTO_0:
        0 LOADK                            R1 K0 ["%*|%*|%*"]
        1 GETTABLEKS                       R3 R0 K1 ["Family"]
        3 GETTABLEKS                       R4 R0 K2 ["Weight"]
        5 GETTABLEKS                       R4 R4 K3 ["Value"]
        7 GETTABLEKS                       R5 R0 K4 ["Style"]
        9 GETTABLEKS                       R5 R5 K3 ["Value"]
       11 NAMECALL                         R1 R1 K5 ["format"]
       13 CALL                             R1 4 1
       14 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 RETURN                           R0 1
        4 NEWTABLE                         R0 0 0
        6 GETIMPORT                        R1 K2 [Enum.Font]
        8 NAMECALL                         R1 R1 K3 ["GetEnumItems"]
       10 CALL                             R1 1 3
       11 FORGPREP                         R1
       12 GETIMPORT                        R6 K5 [Enum.Font.Unknown]
       14 JUMPIFEQ                         R5 R6 ; [+24]
       16 GETIMPORT                        R7 K7 [Font.fromEnum]
       18 MOVE                             R8 R5
       19 FASTPCALL                        pcall 2 ; [+2]
       20 GETIMPORT                        R6 K9 [pcall]
       22 CALL                             R6 2 2
       23 JUMPIFNOT                        R6 ; [+15]
       24 LOADK                            R8 K10 ["%*|%*|%*"]
       25 GETTABLEKS                       R10 R7 K11 ["Family"]
       27 GETTABLEKS                       R11 R7 K12 ["Weight"]
       29 GETTABLEKS                       R11 R11 K13 ["Value"]
       31 GETTABLEKS                       R12 R7 K14 ["Style"]
       33 GETTABLEKS                       R12 R12 K13 ["Value"]
       35 NAMECALL                         R8 R8 K15 ["format"]
       37 CALL                             R8 4 1
       38 SETTABLE                         R5 R0 R8
       39 FORGLOOP                         R1 2 ; [-28]
       41 SETUPVAL                         R0 0
       42 RETURN                           R0 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["Value"]
        2 GETIMPORT                        R2 K4 [Enum.FontWeight.ExtraBold]
        4 GETTABLEKS                       R2 R2 K0 ["Value"]
        6 JUMPIFNOTLE                      R2 R1 ; [+4]
        8 GETIMPORT                        R1 K7 [Enum.Font.BuilderSansExtraBold]
       10 RETURN                           R1 1
       11 GETTABLEKS                       R1 R0 K0 ["Value"]
       13 GETIMPORT                        R2 K9 [Enum.FontWeight.SemiBold]
       15 GETTABLEKS                       R2 R2 K0 ["Value"]
       17 JUMPIFNOTLE                      R2 R1 ; [+4]
       19 GETIMPORT                        R1 K11 [Enum.Font.BuilderSansBold]
       21 RETURN                           R1 1
       22 GETTABLEKS                       R1 R0 K0 ["Value"]
       24 GETIMPORT                        R2 K13 [Enum.FontWeight.Medium]
       26 GETTABLEKS                       R2 R2 K0 ["Value"]
       28 JUMPIFNOTLE                      R2 R1 ; [+4]
       30 GETIMPORT                        R1 K15 [Enum.Font.BuilderSansMedium]
       32 RETURN                           R1 1
       33 GETIMPORT                        R1 K17 [Enum.Font.BuilderSans]
       35 RETURN                           R1 1

PROTO_3:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["EnumItem"] ; [+2]
        7 RETURN                           R0 1
        8 GETUPVAL                         R2 0
        9 CALL                             R2 0 1
       10 LOADK                            R3 K3 ["%*|%*|%*"]
       11 GETTABLEKS                       R5 R0 K4 ["Family"]
       13 GETTABLEKS                       R6 R0 K5 ["Weight"]
       15 GETTABLEKS                       R6 R6 K6 ["Value"]
       17 GETTABLEKS                       R7 R0 K7 ["Style"]
       19 GETTABLEKS                       R7 R7 K6 ["Value"]
       21 NAMECALL                         R3 R3 K8 ["format"]
       23 CALL                             R3 4 1
       24 GETTABLE                         R1 R2 R3
       25 JUMPIF                           R1 ; [+4]
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R2 R0 K5 ["Weight"]
       29 CALL                             R1 1 1
       30 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R4 0
        1 MOVE                             R6 R0
        2 ORK                              R7 R1 K0 [16]
        3 JUMPIFNOT                        R2 ; [+32]
        4 FASTCALL1                        TYPEOF R2 ; [+3]
        5 MOVE                             R10 R2
        6 GETIMPORT                        R9 K2 [typeof]
        8 CALL                             R9 1 1
        9 JUMPIFNOTEQKS                    R9 K3 ["EnumItem"] ; [+3]
       11 MOVE                             R8 R2
       12 JUMP                             ; [+24]
       13 GETUPVAL                         R9 1
       14 CALL                             R9 0 1
       15 LOADK                            R10 K4 ["%*|%*|%*"]
       16 GETTABLEKS                       R12 R2 K5 ["Family"]
       18 GETTABLEKS                       R13 R2 K6 ["Weight"]
       20 GETTABLEKS                       R13 R13 K7 ["Value"]
       22 GETTABLEKS                       R14 R2 K8 ["Style"]
       24 GETTABLEKS                       R14 R14 K7 ["Value"]
       26 NAMECALL                         R10 R10 K9 ["format"]
       28 CALL                             R10 4 1
       29 GETTABLE                         R8 R9 R10
       30 JUMPIF                           R8 ; [+6]
       31 GETUPVAL                         R8 2
       32 GETTABLEKS                       R9 R2 K6 ["Weight"]
       34 CALL                             R8 1 1
       35 JUMP                             ; [+1]
       36 GETUPVAL                         R8 3
       37 MOVE                             R9 R3
       38 JUMPIF                           R9 ; [+1]
       39 GETUPVAL                         R9 4
       40 NAMECALL                         R4 R4 K10 ["GetTextSize"]
       42 CALL                             R4 5 -1
       43 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["TextService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K7 [Enum.Font.SourceSans]
        9 GETIMPORT                        R2 K10 [Vector2.new]
       11 LOADK                            R3 K11 [Infinity]
       12 LOADK                            R4 K11 [Infinity]
       13 CALL                             R2 2 1
       14 LOADNIL                          R3
       15 DUPCLOSURE                       R4 K12 [PROTO_0]
       16 NEWCLOSURE                       R5 P1
       17 CAPTURE                          REF R3
       18 DUPCLOSURE                       R6 K13 [PROTO_2]
       19 DUPCLOSURE                       R7 K14 [PROTO_3]
       20 CAPTURE                          VAL R5
       21 CAPTURE                          VAL R6
       22 DUPCLOSURE                       R8 K15 [PROTO_4]
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R5
       25 CAPTURE                          VAL R6
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R2
       28 CLOSEUPVALS                      R3
       29 RETURN                           R8 1
