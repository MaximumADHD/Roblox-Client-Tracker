PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["LOCALIZATION_TABLE_NAME"]
        3 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        5 CALL                             R1 2 1
        6 JUMPIFNOT                        R1 ; [+10]
        7 LOADK                            R4 K2 ["LocalizationTable"]
        8 NAMECALL                         R2 R1 K3 ["IsA"]
       10 CALL                             R2 2 1
       11 JUMPIFNOT                        R2 ; [+5]
       12 GETUPVAL                         R4 1
       13 NAMECALL                         R2 R1 K4 ["SetEntries"]
       15 CALL                             R2 2 0
       16 RETURN                           R1 1
       17 GETIMPORT                        R2 K7 [Instance.new]
       19 LOADK                            R3 K2 ["LocalizationTable"]
       20 CALL                             R2 1 1
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K0 ["LOCALIZATION_TABLE_NAME"]
       24 SETTABLEKS                       R3 R2 K8 ["Name"]
       26 LOADB                            R3 0
       27 SETTABLEKS                       R3 R2 K9 ["Archivable"]
       29 LOADK                            R3 K10 ["en-us"]
       30 SETTABLEKS                       R3 R2 K11 ["SourceLocaleId"]
       32 GETUPVAL                         R5 1
       33 NAMECALL                         R3 R2 K4 ["SetEntries"]
       35 CALL                             R3 2 0
       36 SETTABLEKS                       R0 R2 K12 ["Parent"]
       38 RETURN                           R2 1

PROTO_1:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["StudioService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["StudioLocaleId"]
        3 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["RobloxLocaleId"]
        3 RETURN                           R0 1

PROTO_4:
        0 DUPCLOSURE                       R1 K0 [PROTO_1]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIFNOT                        R0 ; [+18]
        6 JUMPIFNOT                        R1 ; [+17]
        7 NEWCLOSURE                       R3 P1
        8 CAPTURE                          VAL R1
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R2 K2 [pcall]
       12 CALL                             R2 1 2
       13 JUMPIFNOT                        R2 ; [+10]
       14 FASTCALL1                        TYPEOF R3 ; [+3]
       15 MOVE                             R5 R3
       16 GETIMPORT                        R4 K4 [typeof]
       18 CALL                             R4 1 1
       19 JUMPIFNOTEQKS                    R4 K5 ["string"] ; [+4]
       21 JUMPIFEQKS                       R3 K6 [""] ; [+2]
       23 RETURN                           R3 1
       24 DUPCLOSURE                       R3 K7 [PROTO_3]
       25 CAPTURE                          UPVAL U0
       26 FASTPCALL                        pcall 1 ; [+2]
       27 GETIMPORT                        R2 K2 [pcall]
       29 CALL                             R2 1 2
       30 JUMPIFNOT                        R2 ; [+10]
       31 FASTCALL1                        TYPEOF R3 ; [+3]
       32 MOVE                             R5 R3
       33 GETIMPORT                        R4 K4 [typeof]
       35 CALL                             R4 1 1
       36 JUMPIFNOTEQKS                    R4 K5 ["string"] ; [+4]
       38 JUMPIFEQKS                       R3 K6 [""] ; [+2]
       40 RETURN                           R3 1
       41 LOADK                            R4 K8 ["en-us"]
       42 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetTranslator"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Parent"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+8]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 CALL                             R1 1 1
        8 SETUPVAL                         R1 0
        9 NEWTABLE                         R1 0 0
       11 SETUPVAL                         R1 3
       12 GETUPVAL                         R2 3
       13 GETTABLE                         R1 R2 R0
       14 JUMPIFNOT                        R1 ; [+1]
       15 RETURN                           R1 1
       16 NEWCLOSURE                       R3 P0
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          VAL R0
       19 FASTPCALL                        pcall 1 ; [+2]
       20 GETIMPORT                        R2 K2 [pcall]
       22 CALL                             R2 1 2
       23 JUMPIFNOT                        R2 ; [+4]
       24 JUMPIFNOT                        R3 ; [+3]
       25 GETUPVAL                         R4 3
       26 SETTABLE                         R3 R4 R0
       27 RETURN                           R3 1
       28 JUMPIFEQKS                       R0 K3 ["en-us"] ; [+5]
       30 GETUPVAL                         R4 4
       31 LOADK                            R5 K3 ["en-us"]
       32 CALL                             R4 1 -1
       33 RETURN                           R4 -1
       34 LOADNIL                          R4
       35 RETURN                           R4 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["FormatByKey"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["FormatByKey"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_9:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          VAL R2
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R3 K1 [pcall]
        7 CALL                             R3 1 2
        8 JUMPIFNOT                        R3 ; [+1]
        9 RETURN                           R4 1
       10 GETTABLEKS                       R5 R2 K2 ["LocaleId"]
       12 JUMPIFNOTEQKS                    R5 K3 ["zh-cjv"] ; [+3]
       14 LOADK                            R5 K4 [""]
       15 RETURN                           R5 1
       16 GETUPVAL                         R5 0
       17 LOADK                            R6 K5 ["en-us"]
       18 CALL                             R5 1 1
       19 JUMPIFNOTEQKNIL                  R5 ; [+2]
       21 RETURN                           R0 1
       22 NEWCLOSURE                       R7 P1
       23 CAPTURE                          VAL R5
       24 CAPTURE                          VAL R0
       25 CAPTURE                          VAL R1
       26 FASTPCALL                        pcall 1 ; [+2]
       27 GETIMPORT                        R6 K1 [pcall]
       29 CALL                             R6 1 2
       30 JUMPIFNOT                        R6 ; [+2]
       31 MOVE                             R8 R7
       32 RETURN                           R8 1
       33 MOVE                             R8 R0
       34 RETURN                           R8 1

PROTO_10:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 CALL                             R4 0 1
        3 CALL                             R3 1 1
        4 JUMPIFNOTEQKNIL                  R3 ; [+2]
        6 RETURN                           R1 1
        7 GETUPVAL                         R4 2
        8 MOVE                             R5 R1
        9 MOVE                             R6 R2
       10 MOVE                             R7 R3
       11 CALL                             R4 3 1
       12 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K1 [script]
        7 LOADK                            R3 K3 ["FlagEditor"]
        8 NAMECALL                         R1 R1 K4 ["FindFirstAncestor"]
       10 CALL                             R1 2 1
       11 GETIMPORT                        R2 K6 [game]
       13 LOADK                            R4 K7 ["LocalizationService"]
       14 NAMECALL                         R2 R2 K8 ["GetService"]
       16 CALL                             R2 2 1
       17 GETIMPORT                        R3 K10 [require]
       19 GETTABLEKS                       R4 R0 K11 ["Constants"]
       21 CALL                             R3 1 1
       22 GETIMPORT                        R4 K10 [require]
       24 GETTABLEKS                       R5 R1 K12 ["Generated"]
       26 GETTABLEKS                       R5 R5 K13 ["Translations"]
       28 GETTABLEKS                       R5 R5 K14 ["GeneratedTranslations"]
       30 CALL                             R4 1 1
       31 DUPCLOSURE                       R5 K15 [PROTO_0]
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R4
       34 MOVE                             R6 R5
       35 MOVE                             R7 R1
       36 CALL                             R6 1 1
       37 NEWTABLE                         R7 0 0
       39 DUPCLOSURE                       R8 K16 [PROTO_4]
       40 CAPTURE                          VAL R2
       41 NEWCLOSURE                       R9 P2
       42 CAPTURE                          REF R6
       43 CAPTURE                          VAL R5
       44 CAPTURE                          VAL R1
       45 CAPTURE                          REF R7
       46 CAPTURE                          VAL R9
       47 DUPCLOSURE                       R10 K17 [PROTO_9]
       48 CAPTURE                          VAL R9
       49 NEWTABLE                         R11 1 0
       51 DUPCLOSURE                       R12 K18 [PROTO_10]
       52 CAPTURE                          VAL R9
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R10
       55 SETTABLEKS                       R12 R11 K19 ["FormatByKey"]
       57 CLOSEUPVALS                      R6
       58 RETURN                           R11 1
