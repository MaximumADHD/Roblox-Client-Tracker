PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+9]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["StudioService"]
        5 JUMPIFEQKNIL                     R1 ; [+5]
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K0 ["StudioService"]
       10 JUMP                             ; [+6]
       11 GETIMPORT                        R0 K2 [game]
       13 LOADK                            R2 K0 ["StudioService"]
       14 NAMECALL                         R0 R0 K3 ["GetService"]
       16 CALL                             R0 2 1
       17 GETTABLEKS                       R1 R0 K4 ["StudioLocaleId"]
       19 RETURN                           R1 1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+22]
        1 GETTABLEKS                       R1 R0 K0 ["getStudioLocaleId"]
        3 JUMPIFNOT                        R1 ; [+19]
        4 GETTABLEKS                       R2 R0 K0 ["getStudioLocaleId"]
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R1 K2 [pcall]
        9 CALL                             R1 1 2
       10 JUMPIFNOT                        R1 ; [+10]
       11 FASTCALL1                        TYPE R2 ; [+3]
       12 MOVE                             R4 R2
       13 GETIMPORT                        R3 K4 [type]
       15 CALL                             R3 1 1
       16 JUMPIFNOTEQKS                    R3 K5 ["string"] ; [+4]
       18 JUMPIFEQKS                       R2 K6 [""] ; [+2]
       20 RETURN                           R2 1
       21 LOADK                            R3 K7 ["en-us"]
       22 RETURN                           R3 1
       23 NEWCLOSURE                       R2 P0
       24 CAPTURE                          VAL R0
       25 FASTPCALL                        pcall 1 ; [+2]
       26 GETIMPORT                        R1 K2 [pcall]
       28 CALL                             R1 1 2
       29 JUMPIFNOT                        R1 ; [+10]
       30 FASTCALL1                        TYPE R2 ; [+3]
       31 MOVE                             R4 R2
       32 GETIMPORT                        R3 K4 [type]
       34 CALL                             R3 1 1
       35 JUMPIFNOTEQKS                    R3 K5 ["string"] ; [+4]
       37 JUMPIFEQKS                       R2 K6 [""] ; [+2]
       39 RETURN                           R2 1
       40 LOADK                            R3 K7 ["en-us"]
       41 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R5 R0
        3 NAMECALL                         R3 R3 K0 ["GetAsyncFullUrl"]
        5 CALL                             R3 2 -1
        6 NAMECALL                         R1 R1 K1 ["JSONDecode"]
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R6 R0
        3 GETUPVAL                         R7 0
        4 MOVE                             R9 R1
        5 NAMECALL                         R7 R7 K0 ["JSONEncode"]
        7 CALL                             R7 2 -1
        8 NAMECALL                         R4 R4 K1 ["PostAsyncFullUrl"]
       10 CALL                             R4 -1 -1
       11 NAMECALL                         R2 R2 K2 ["JSONDecode"]
       13 CALL                             R2 -1 -1
       14 RETURN                           R2 -1

PROTO_4:
        0 GETIMPORT                        R1 K1 [warn]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 JUMPIFNOT                        R0 ; [+6]
        1 GETTABLEKS                       R2 R0 K0 ["HttpService"]
        3 JUMPIFNOT                        R2 ; [+3]
        4 GETTABLEKS                       R1 R0 K0 ["HttpService"]
        6 JUMP                             ; [+6]
        7 GETIMPORT                        R1 K2 [game]
        9 LOADK                            R3 K0 ["HttpService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 JUMPIFNOT                        R0 ; [+6]
       14 GETTABLEKS                       R3 R0 K4 ["HttpRbxApiService"]
       16 JUMPIFNOT                        R3 ; [+3]
       17 GETTABLEKS                       R2 R0 K4 ["HttpRbxApiService"]
       19 JUMP                             ; [+6]
       20 GETIMPORT                        R2 K2 [game]
       22 LOADK                            R4 K4 ["HttpRbxApiService"]
       23 NAMECALL                         R2 R2 K3 ["GetService"]
       25 CALL                             R2 2 1
       26 DUPTABLE                         R3 K10 [{"getJsonAsync", "postJsonAsync", "resolveUrl", "translate", "warn"}]
       27 NEWCLOSURE                       R4 P0
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R2
       30 SETTABLEKS                       R4 R3 K5 ["getJsonAsync"]
       32 NEWCLOSURE                       R4 P1
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R2
       35 SETTABLEKS                       R4 R3 K6 ["postJsonAsync"]
       37 GETUPVAL                         R4 0
       38 GETTABLEKS                       R4 R4 K11 ["resolveEnvironmentUrl"]
       40 SETTABLEKS                       R4 R3 K7 ["resolveUrl"]
       42 GETUPVAL                         R4 1
       43 GETTABLEKS                       R4 R4 K12 ["createTranslator"]
       45 GETUPVAL                         R5 2
       46 GETTABLEKS                       R5 R5 K13 ["SourceStrings"]
       48 GETUPVAL                         R6 2
       49 GETTABLEKS                       R6 R6 K14 ["LocalizedStrings"]
       51 GETUPVAL                         R7 3
       52 MOVE                             R8 R0
       53 CALL                             R7 1 1
       54 CALL                             R4 3 1
       55 SETTABLEKS                       R4 R3 K8 ["translate"]
       57 DUPCLOSURE                       R4 K15 [PROTO_4]
       58 SETTABLEKS                       R4 R3 K9 ["warn"]
       60 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TeamTestSessions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["StudioOpenApi"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["TeamTestSessionsLocalization"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["TeamTestSessionsTypes"]
       25 CALL                             R3 1 1
       26 GETTABLEKS                       R4 R0 K11 ["Resources"]
       28 GETTABLEKS                       R4 R4 K12 ["Localization"]
       30 NEWTABLE                         R5 1 0
       32 DUPCLOSURE                       R6 K13 [PROTO_1]
       33 DUPCLOSURE                       R7 K14 [PROTO_5]
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R6
       38 SETTABLEKS                       R7 R5 K15 ["createDefaultServices"]
       40 RETURN                           R5 1
