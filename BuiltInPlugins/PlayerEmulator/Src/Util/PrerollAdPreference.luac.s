PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["PREROLL_AD_CHOICE_SETTING_KEY"]
        3 NAMECALL                         R1 R0 K1 ["GetSetting"]
        5 CALL                             R1 2 1
        6 FASTCALL1                        TYPEOF R1 ; [+3]
        7 MOVE                             R3 R1
        8 GETIMPORT                        R2 K3 [typeof]
       10 CALL                             R2 1 1
       11 JUMPIFNOTEQKS                    R2 K4 ["boolean"] ; [+2]
       13 RETURN                           R1 1
       14 LOADNIL                          R2
       15 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getChoice"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFEQKNIL                     R1 ; [+2]
        7 RETURN                           R1 1
        8 LOADB                            R2 1
        9 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getEffective"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETTABLEKS                       R3 R1 K1 ["get"]
        7 CALL                             R3 0 1
        8 JUMPIFEQ                         R3 R2 ; [+5]
       10 GETTABLEKS                       R3 R1 K2 ["set"]
       12 MOVE                             R4 R2
       13 CALL                             R3 1 0
       14 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["PREROLL_AD_CHOICE_SETTING_KEY"]
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R0 K1 ["SetSetting"]
        6 CALL                             R3 3 0
        7 GETTABLEKS                       R3 R1 K2 ["set"]
        9 MOVE                             R4 R2
       10 CALL                             R3 1 0
       11 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Util"]
       15 GETTABLEKS                       R2 R2 K7 ["Constants"]
       17 CALL                             R1 1 1
       18 NEWTABLE                         R2 4 0
       20 DUPCLOSURE                       R3 K8 [PROTO_0]
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R3 R2 K9 ["getChoice"]
       24 DUPCLOSURE                       R3 K10 [PROTO_1]
       25 CAPTURE                          VAL R2
       26 SETTABLEKS                       R3 R2 K11 ["getEffective"]
       28 DUPCLOSURE                       R3 K12 [PROTO_2]
       29 CAPTURE                          VAL R2
       30 SETTABLEKS                       R3 R2 K13 ["apply"]
       32 DUPCLOSURE                       R3 K14 [PROTO_3]
       33 CAPTURE                          VAL R1
       34 SETTABLEKS                       R3 R2 K15 ["choose"]
       36 RETURN                           R2 1
