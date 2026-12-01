PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getValidationErrorText"]
        3 DUPTABLE                         R2 K4 [{["key"] = "Common.UGCValidation.ErrorLabel.FailureWithoutReason", ["params"]}]
        4 NEWTABLE                         R3 0 0
        6 SETTABLEKS                       R3 R2 K3 ["params"]
        8 MOVE                             R3 R0
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 GETIMPORT                        R3 K2 [string.find]
        6 MOVE                             R4 R0
        7 MOVE                             R5 R1
        8 LOADN                            R6 1
        9 LOADB                            R7 1
       10 CALL                             R3 4 2
       11 JUMPIFEQKNIL                     R4 ; [+11]
       13 LENGTH                           R8 R2
       14 MINUS                            R7 R8
       15 FASTCALL2                        STRING_SUB R0 R7 ; [+4]
       17 MOVE                             R6 R0
       18 GETIMPORT                        R5 K4 [string.sub]
       20 CALL                             R5 2 1
       21 JUMPIFEQ                         R5 R2 ; [+4]
       23 LOADNIL                          R5
       24 LOADB                            R6 0
       25 RETURN                           R5 2
       26 GETUPVAL                         R6 2
       27 GETTABLEKS                       R6 R6 K5 ["JSONDecode"]
       29 GETUPVAL                         R7 2
       30 ADDK                             R10 R4 K6 [1]
       31 LENGTH                           R12 R0
       32 LENGTH                           R13 R2
       33 SUB                              R11 R12 R13
       34 FASTCALL3                        STRING_SUB R0 R10 R11
       36 MOVE                             R9 R0
       37 GETIMPORT                        R8 K4 [string.sub]
       39 CALL                             R8 3 1
       40 FASTPCALL                        pcall 3 ; [+2]
       41 GETIMPORT                        R5 K8 [pcall]
       43 CALL                             R5 3 2
       44 JUMPIFNOT                        R5 ; [+7]
       45 FASTCALL1                        TYPEOF R6 ; [+3]
       46 MOVE                             R8 R6
       47 GETIMPORT                        R7 K10 [typeof]
       49 CALL                             R7 1 1
       50 JUMPIFEQKS                       R7 K11 ["table"] ; [+4]
       52 LOADNIL                          R7
       53 LOADB                            R8 1
       54 RETURN                           R7 2
       55 GETTABLEKS                       R8 R6 K12 ["validationResults"]
       57 OR                               R7 R8 R6
       58 FASTCALL1                        TYPEOF R7 ; [+3]
       59 MOVE                             R10 R7
       60 GETIMPORT                        R9 K10 [typeof]
       62 CALL                             R9 1 1
       63 JUMPIFNOTEQKS                    R9 K11 ["table"] ; [+3]
       65 MOVE                             R8 R7
       66 JUMP                             ; [+1]
       67 LOADNIL                          R8
       68 LOADB                            R9 1
       69 RETURN                           R8 2

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getValidationErrorText"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 LOADB                            R1 1
        4 NEWTABLE                         R2 0 0
        6 GETUPVAL                         R3 2
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETUPVAL                         R8 3
       11 CALL                             R8 0 1
       12 JUMPIFNOT                        R8 ; [+20]
       13 MOVE                             R8 R1
       14 JUMPIFNOT                        R8 ; [+2]
       15 GETTABLEKS                       R8 R7 K0 ["pass"]
       17 MOVE                             R1 R8
       18 GETUPVAL                         R8 4
       19 MOVE                             R9 R7
       20 MOVE                             R10 R0
       21 CALL                             R8 2 3
       22 FORGPREP                         R8
       23 FASTCALL2                        TABLE_INSERT R2 R12 ; [+5]
       25 MOVE                             R14 R2
       26 MOVE                             R15 R12
       27 GETIMPORT                        R13 K3 [table.insert]
       29 CALL                             R13 2 0
       30 FORGLOOP                         R8 2 ; [-8]
       32 JUMP                             ; [+10]
       33 GETUPVAL                         R8 5
       34 GETTABLEKS                       R8 R8 K4 ["combineResultsIntoLegacy"]
       36 MOVE                             R9 R1
       37 MOVE                             R10 R2
       38 MOVE                             R11 R7
       39 MOVE                             R12 R0
       40 CALL                             R8 4 2
       41 MOVE                             R1 R8
       42 MOVE                             R2 R9
       43 FORGLOOP                         R3 2 ; [-34]
       45 JUMPIF                           R1 ; [+5]
       46 JUMPIFEQKNIL                     R2 ; [+4]
       48 LENGTH                           R3 R2
       49 JUMPIFNOTEQKN                    R3 K5 [0] ; [+5]
       51 GETUPVAL                         R3 6
       52 GETUPVAL                         R4 1
       53 CALL                             R3 1 -1
       54 RETURN                           R3 -1
       55 GETIMPORT                        R3 K7 [table.concat]
       57 MOVE                             R4 R2
       58 LOADK                            R5 K8 ["\n"]
       59 CALL                             R3 2 -1
       60 RETURN                           R3 -1

PROTO_4:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["string"] ; [+3]
        7 LOADNIL                          R2
        8 RETURN                           R2 1
        9 GETUPVAL                         R2 0
       10 MOVE                             R3 R0
       11 CALL                             R2 1 2
       12 JUMPIF                           R3 ; [+2]
       13 LOADNIL                          R4
       14 RETURN                           R4 1
       15 JUMPIFNOTEQKNIL                  R2 ; [+5]
       17 GETUPVAL                         R4 1
       18 MOVE                             R5 R1
       19 CALL                             R4 1 -1
       20 RETURN                           R4 -1
       21 NEWCLOSURE                       R5 P0
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          UPVAL U1
       29 FASTPCALL                        pcall 1 ; [+2]
       30 GETIMPORT                        R4 K4 [pcall]
       32 CALL                             R4 1 2
       33 JUMPIFNOT                        R4 ; [+4]
       34 JUMPIFEQKNIL                     R5 ; [+3]
       36 MOVE                             R6 R5
       37 RETURN                           R6 1
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K5 ["getValidationErrorText"]
       41 DUPTABLE                         R7 K9 [{["key"] = "Common.UGCValidation.ErrorLabel.FailureWithoutReason", ["params"]}]
       42 NEWTABLE                         R8 0 0
       44 SETTABLEKS                       R8 R7 K8 ["params"]
       46 MOVE                             R8 R1
       47 CALL                             R6 2 1
       48 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AssetConfigUtil"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["UGCValidation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Flags"]
       29 GETTABLEKS                       R4 R4 K12 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Src"]
       36 GETTABLEKS                       R5 R5 K7 ["Util"]
       38 GETTABLEKS                       R5 R5 K13 ["localizeValidationFailures"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Src"]
       45 GETTABLEKS                       R6 R6 K11 ["Flags"]
       47 GETTABLEKS                       R6 R6 K14 ["getFStringToolboxPublishValidationErrorPrefix"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K11 ["Flags"]
       56 GETTABLEKS                       R7 R7 K15 ["getFStringToolboxPublishValidationErrorSuffix"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K17 [game]
       61 LOADK                            R9 K18 ["HttpService"]
       62 NAMECALL                         R7 R7 K19 ["GetService"]
       64 CALL                             R7 2 1
       65 DUPCLOSURE                       R8 K20 [PROTO_0]
       66 CAPTURE                          VAL R1
       67 DUPCLOSURE                       R9 K21 [PROTO_1]
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R7
       71 DUPCLOSURE                       R10 K22 [PROTO_4]
       72 CAPTURE                          VAL R9
       73 CAPTURE                          VAL R8
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R3
       76 CAPTURE                          VAL R4
       77 CAPTURE                          VAL R2
       78 RETURN                           R10 1
