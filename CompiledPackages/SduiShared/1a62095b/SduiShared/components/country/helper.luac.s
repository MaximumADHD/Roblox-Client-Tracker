PROTO_0:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 JUMPIFNOTEQ                      R6 R1 ; [+3]
        6 LOADB                            R7 1
        7 RETURN                           R7 1
        8 FORGLOOP                         R2 2 ; [-5]
       10 LOADB                            R2 0
       11 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R9 R7 K0 ["countryCode"]
        8 MOVE                             R10 R0
        9 LOADNIL                          R11
       10 LOADNIL                          R12
       11 FORGPREP                         R10
       12 JUMPIFNOTEQ                      R14 R9 ; [+3]
       14 LOADB                            R8 1
       15 JUMP                             ; [+3]
       16 FORGLOOP                         R10 2 ; [-5]
       18 LOADB                            R8 0
       19 JUMPIF                           R8 ; [+8]
       20 GETTABLEKS                       R10 R7 K0 ["countryCode"]
       22 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       24 MOVE                             R9 R2
       25 GETIMPORT                        R8 K3 [table.insert]
       27 CALL                             R8 2 0
       28 FORGLOOP                         R3 2 ; [-23]
       30 RETURN                           R2 1

PROTO_2:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 GETIMPORT                        R4 K4 [table.find]
        6 MOVE                             R5 R3
        7 MOVE                             R6 R1
        8 CALL                             R4 2 1
        9 JUMPIFNOT                        R2 ; [+10]
       10 JUMPIFNOTEQKNIL                  R4 ; [+9]
       12 FASTCALL2                        TABLE_INSERT R3 R1 ; [+5]
       14 MOVE                             R6 R3
       15 MOVE                             R7 R1
       16 GETIMPORT                        R5 K6 [table.insert]
       18 CALL                             R5 2 0
       19 RETURN                           R3 1
       20 JUMPIF                           R2 ; [+7]
       21 JUMPIFEQKNIL                     R4 ; [+6]
       23 GETIMPORT                        R5 K8 [table.remove]
       25 MOVE                             R6 R3
       26 MOVE                             R7 R4
       27 CALL                             R5 2 0
       28 RETURN                           R3 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 DUPTABLE                         R9 K2 [{"id", "text"}]
        7 GETTABLEKS                       R10 R6 K3 ["countryCode"]
        9 SETTABLEKS                       R10 R9 K0 ["id"]
       11 GETTABLEKS                       R10 R6 K4 ["countryName"]
       13 SETTABLEKS                       R10 R9 K1 ["text"]
       15 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       17 MOVE                             R8 R1
       18 GETIMPORT                        R7 K7 [table.insert]
       20 CALL                             R7 2 0
       21 FORGLOOP                         R2 2 ; [-16]
       23 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 RETURN                           R2 1

PROTO_5:
        0 LENGTH                           R2 R1
        1 JUMPIFNOTEQKN                    R2 K0 [0] ; [+3]
        3 LOADB                            R2 0
        4 RETURN                           R2 1
        5 GETUPVAL                         R4 0
        6 MOVE                             R5 R0
        7 MOVE                             R6 R1
        8 CALL                             R4 2 1
        9 LENGTH                           R3 R4
       10 JUMPIFEQKN                       R3 K0 [0] ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_6:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R9 R6 K0 ["countryCode"]
        8 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       10 MOVE                             R8 R1
       11 GETIMPORT                        R7 K3 [table.insert]
       13 CALL                             R7 2 0
       14 FORGLOOP                         R2 2 ; [-9]
       16 RETURN                           R1 1

PROTO_7:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTEQKN                    R2 K0 [0] ; [+4]
        3 NEWTABLE                         R2 0 0
        5 RETURN                           R2 1
        6 NEWTABLE                         R2 0 1
        8 DUPTABLE                         R3 K4 [{["id"] = "ALL", ["text"]}]
        9 SETTABLEKS                       R1 R3 K3 ["text"]
       11 SETLIST                          R2 R3 1 [1]
       13 MOVE                             R3 R0
       14 LOADNIL                          R4
       15 LOADNIL                          R5
       16 FORGPREP                         R3
       17 DUPTABLE                         R10 K5 [{"id", "text"}]
       18 GETTABLEKS                       R11 R7 K6 ["countryCode"]
       20 SETTABLEKS                       R11 R10 K1 ["id"]
       22 GETTABLEKS                       R11 R7 K7 ["countryName"]
       24 SETTABLEKS                       R11 R10 K3 ["text"]
       26 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       28 MOVE                             R9 R2
       29 GETIMPORT                        R8 K10 [table.insert]
       31 CALL                             R8 2 0
       32 FORGLOOP                         R3 2 ; [-16]
       34 RETURN                           R2 1

PROTO_8:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 LENGTH                           R3 R1
        5 LOADN                            R4 0
        6 JUMPIFNOTLT                      R4 R3 ; [+12]
        8 LENGTH                           R3 R0
        9 LENGTH                           R4 R1
       10 JUMPIFNOTEQ                      R3 R4 ; [+8]
       12 FASTCALL2K                       TABLE_INSERT R2 K3 ; [+5]
       14 MOVE                             R4 R2
       15 LOADK                            R5 K3 ["ALL"]
       16 GETIMPORT                        R3 K5 [table.insert]
       18 CALL                             R3 2 0
       19 RETURN                           R2 1

PROTO_9:
        0 JUMPIFNOTEQKS                    R2 K0 ["ALL"] ; [+22]
        2 JUMPIFNOT                        R3 ; [+3]
        3 NEWTABLE                         R4 0 0
        5 RETURN                           R4 1
        6 NEWTABLE                         R4 0 0
        8 MOVE                             R5 R1
        9 LOADNIL                          R6
       10 LOADNIL                          R7
       11 FORGPREP                         R5
       12 GETTABLEKS                       R12 R9 K1 ["countryCode"]
       14 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       16 MOVE                             R11 R4
       17 GETIMPORT                        R10 K4 [table.insert]
       19 CALL                             R10 2 0
       20 FORGLOOP                         R5 2 ; [-9]
       22 RETURN                           R4 1
       23 GETUPVAL                         R4 0
       24 GETUPVAL                         R5 1
       25 MOVE                             R6 R0
       26 MOVE                             R7 R1
       27 CALL                             R5 2 1
       28 MOVE                             R6 R2
       29 MOVE                             R7 R3
       30 CALL                             R4 3 1
       31 GETUPVAL                         R5 1
       32 MOVE                             R6 R4
       33 MOVE                             R7 R1
       34 CALL                             R5 2 1
       35 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 DUPCLOSURE                       R2 K2 [PROTO_2]
        4 DUPCLOSURE                       R3 K3 [PROTO_3]
        5 DUPCLOSURE                       R4 K4 [PROTO_4]
        6 CAPTURE                          VAL R1
        7 DUPCLOSURE                       R5 K5 [PROTO_5]
        8 CAPTURE                          VAL R1
        9 DUPCLOSURE                       R6 K6 [PROTO_6]
       10 DUPCLOSURE                       R7 K7 [PROTO_7]
       11 DUPCLOSURE                       R8 K8 [PROTO_8]
       12 DUPCLOSURE                       R9 K9 [PROTO_9]
       13 CAPTURE                          VAL R2
       14 CAPTURE                          VAL R1
       15 DUPTABLE                         R10 K19 [{["ALL_REGIONS_CODE"] = "ALL", ["countryOptions"], ["allowedCountries"], ["hasNoAllowedCountry"], ["allCountryCodes"], ["countryOptionsWithAll"], ["checkedRegions"], ["restrictedAfterToggle"]}]
       16 SETTABLEKS                       R3 R10 K12 ["countryOptions"]
       18 SETTABLEKS                       R4 R10 K13 ["allowedCountries"]
       20 SETTABLEKS                       R5 R10 K14 ["hasNoAllowedCountry"]
       22 SETTABLEKS                       R6 R10 K15 ["allCountryCodes"]
       24 SETTABLEKS                       R7 R10 K16 ["countryOptionsWithAll"]
       26 SETTABLEKS                       R8 R10 K17 ["checkedRegions"]
       28 SETTABLEKS                       R9 R10 K18 ["restrictedAfterToggle"]
       30 RETURN                           R10 1
