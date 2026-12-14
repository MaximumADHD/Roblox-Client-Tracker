PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Contexts"]
        3 GETTABLEKS                       R0 R0 K1 ["Localization"]
        5 GETTABLEKS                       R0 R0 K1 ["Localization"]
        7 GETTABLEKS                       R0 R0 K2 ["new"]
        9 DUPTABLE                         R1 K7 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "Gen3d"}]
       10 GETUPVAL                         R2 1
       11 SETTABLEKS                       R2 R1 K3 ["stringResourceTable"]
       13 GETUPVAL                         R2 2
       14 SETTABLEKS                       R2 R1 K4 ["translationResourceTable"]
       16 CALL                             R0 1 -1
       17 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 NAMECALL                         R3 R3 K0 ["getText"]
        6 CALL                             R3 4 -1
        7 RETURN                           R3 -1

PROTO_2:
        0 LOADK                            R2 K0 ["Studio.Gen3d.%*.%*"]
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K1 ["format"]
        5 CALL                             R2 3 1
        6 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOTEQKNIL                  R3 ; [+15]
        3 DUPCLOSURE                       R4 K0 [PROTO_0]
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R3 K2 [pcall]
       10 CALL                             R3 1 2
       11 JUMPIFNOT                        R3 ; [+3]
       12 NEWCLOSURE                       R5 P1
       13 CAPTURE                          VAL R4
       14 JUMP                             ; [+1]
       15 DUPCLOSURE                       R5 K3 [PROTO_2]
       16 SETUPVAL                         R5 0
       17 GETUPVAL                         R3 0
       18 MOVE                             R4 R0
       19 MOVE                             R5 R1
       20 MOVE                             R6 R2
       21 CALL                             R3 3 -1
       22 RETURN                           R3 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["JSONDecode"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 LOADK                            R3 K0 ["body=(.*)%)$"]
        1 NAMECALL                         R1 R0 K1 ["match"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 JUMPIFNOTEQKS                    R1 K2 [""] ; [+3]
        7 LOADNIL                          R2
        8 RETURN                           R2 1
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          VAL R1
       12 FASTPCALL                        pcall 1 ; [+2]
       13 GETIMPORT                        R2 K4 [pcall]
       15 CALL                             R2 1 2
       16 JUMPIFNOT                        R2 ; [+25]
       17 FASTCALL1                        TYPEOF R3 ; [+3]
       18 MOVE                             R5 R3
       19 GETIMPORT                        R4 K6 [typeof]
       21 CALL                             R4 1 1
       22 JUMPIFNOTEQKS                    R4 K7 ["table"] ; [+19]
       24 GETTABLEKS                       R4 R3 K8 ["message"]
       26 JUMPIF                           R4 ; [+2]
       27 GETTABLEKS                       R4 R3 K9 ["details"]
       29 FASTCALL1                        TYPEOF R4 ; [+3]
       30 MOVE                             R7 R4
       31 GETIMPORT                        R6 K6 [typeof]
       33 CALL                             R6 1 1
       34 JUMPIFNOTEQKS                    R6 K10 ["string"] ; [+5]
       36 JUMPIFEQKS                       R4 K2 [""] ; [+3]
       38 MOVE                             R5 R4
       39 RETURN                           R5 1
       40 LOADNIL                          R5
       41 RETURN                           R5 1
       42 LENGTH                           R5 R1
       43 LOADN                            R6 300
       44 JUMPIFNOTLE                      R5 R6 ; [+3]
       46 MOVE                             R4 R1
       47 RETURN                           R4 1
       48 LOADNIL                          R4
       49 RETURN                           R4 1

PROTO_6:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADK                            R2 K0 ["unknown error"]
        3 JUMP                             ; [+5]
        4 FASTCALL1                        TOSTRING R0 ; [+3]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R2 K2 [tostring]
        8 CALL                             R2 1 1
        9 GETIMPORT                        R3 K4 [warn]
       11 LOADK                            R4 K5 ["[Gen3d] %* failed: %*"]
       12 MOVE                             R6 R1
       13 MOVE                             R7 R2
       14 NAMECALL                         R4 R4 K6 ["format"]
       16 CALL                             R4 3 1
       17 CALL                             R3 1 0
       18 GETIMPORT                        R3 K9 [string.lower]
       20 MOVE                             R4 R2
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 0
       23 LOADNIL                          R5
       24 LOADNIL                          R6
       25 FORGPREP                         R4
       26 GETTABLEKS                       R9 R8 K10 ["needles"]
       28 LOADNIL                          R10
       29 LOADNIL                          R11
       30 FORGPREP                         R9
       31 GETIMPORT                        R14 K12 [string.find]
       33 MOVE                             R15 R3
       34 MOVE                             R16 R13
       35 LOADN                            R17 1
       36 LOADB                            R18 1
       37 CALL                             R14 4 1
       38 JUMPIFNOT                        R14 ; [+22]
       39 GETTABLEKS                       R14 R8 K13 ["kind"]
       41 JUMPIFNOTEQKS                    R14 K14 ["http"] ; [+8]
       43 GETUPVAL                         R14 1
       44 MOVE                             R15 R2
       45 CALL                             R14 1 1
       46 JUMPIFNOT                        R14 ; [+3]
       47 MOVE                             R15 R14
       48 LOADK                            R16 K14 ["http"]
       49 RETURN                           R15 2
       50 GETUPVAL                         R14 2
       51 GETTABLEKS                       R16 R8 K15 ["message"]
       53 GETTABLEN                        R15 R16 1
       54 GETTABLEKS                       R17 R8 K15 ["message"]
       56 GETTABLEN                        R16 R17 2
       57 CALL                             R14 2 1
       58 GETTABLEKS                       R15 R8 K13 ["kind"]
       60 RETURN                           R14 2
       61 FORGLOOP                         R9 2 ; [-31]
       63 FORGLOOP                         R4 2 ; [-38]
       65 GETUPVAL                         R4 2
       66 LOADK                            R5 K16 ["Common"]
       67 LOADK                            R6 K17 ["UnknownError"]
       68 CALL                             R4 2 1
       69 LOADK                            R5 K18 ["unknown"]
       70 RETURN                           R4 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["StudioFoundation"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R1 K12 ["Src"]
       22 GETTABLEKS                       R3 R3 K13 ["Resources"]
       24 GETTABLEKS                       R3 R3 K14 ["Localization"]
       26 GETTABLEKS                       R3 R3 K15 ["LocalizedStrings"]
       28 GETTABLEKS                       R4 R1 K12 ["Src"]
       30 GETTABLEKS                       R4 R4 K13 ["Resources"]
       32 GETTABLEKS                       R4 R4 K14 ["Localization"]
       34 GETTABLEKS                       R4 R4 K16 ["SourceStrings"]
       36 LOADNIL                          R5
       37 NEWCLOSURE                       R6 P0
       38 CAPTURE                          REF R5
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R4
       41 CAPTURE                          VAL R3
       42 DUPCLOSURE                       R7 K17 [PROTO_5]
       43 CAPTURE                          VAL R0
       44 NEWTABLE                         R8 0 2
       46 DUPTABLE                         R9 K22 [{["kind"] = "moderation", ["needles"], ["message"]}]
       47 NEWTABLE                         R10 0 2
       49 LOADK                            R11 K23 ["moderat"]
       50 LOADK                            R12 K24 ["content blocked"]
       51 SETLIST                          R10 R11 2 [1]
       53 SETTABLEKS                       R10 R9 K20 ["needles"]
       55 NEWTABLE                         R10 0 2
       57 LOADK                            R11 K25 ["Common"]
       58 LOADK                            R12 K26 ["GenerationModerated"]
       59 SETLIST                          R10 R11 2 [1]
       61 SETTABLEKS                       R10 R9 K21 ["message"]
       63 DUPTABLE                         R10 K28 [{["kind"] = "http", ["needles"], ["message"]}]
       64 NEWTABLE                         R11 0 1
       66 LOADK                            R12 K29 ["http error"]
       67 SETLIST                          R11 R12 1 [1]
       69 SETTABLEKS                       R11 R10 K20 ["needles"]
       71 NEWTABLE                         R11 0 2
       73 LOADK                            R12 K25 ["Common"]
       74 LOADK                            R13 K30 ["UnknownError"]
       75 SETLIST                          R11 R12 2 [1]
       77 SETTABLEKS                       R11 R10 K21 ["message"]
       79 SETLIST                          R8 R9 2 [1]
       81 DUPCLOSURE                       R9 K31 [PROTO_6]
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R6
       85 CLOSEUPVALS                      R5
       86 RETURN                           R9 1
