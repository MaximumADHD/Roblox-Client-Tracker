PROTO_0:
        0 GETUPVAL                         R4 0
        1 MOVE                             R6 R1
        2 MOVE                             R7 R2
        3 MOVE                             R8 R3
        4 NAMECALL                         R4 R4 K0 ["getText"]
        6 CALL                             R4 4 -1
        7 RETURN                           R4 -1

PROTO_1:
        0 GETUPVAL                         R5 0
        1 MOVE                             R7 R1
        2 MOVE                             R8 R2
        3 MOVE                             R9 R3
        4 MOVE                             R10 R4
        5 NAMECALL                         R5 R5 K0 ["getProjectText"]
        7 CALL                             R5 5 -1
        8 RETURN                           R5 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 GETTABLEKS                       R3 R0 K0 ["key"]
        6 JUMPIFNOTEQKS                    R3 K1 ["General.EnableTeamCreateDescription"] ; [+8]
        8 GETIMPORT                        R3 K4 [string.gsub]
       10 MOVE                             R4 R2
       11 LOADK                            R5 K5 ["%s*%[link%]"]
       12 LOADK                            R6 K6 [""]
       13 CALL                             R3 3 1
       14 RETURN                           R3 1
       15 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FormLocalization"]
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 DUPTABLE                         R3 K4 [{"getText", "getProjectText"}]
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R4 R3 K2 ["getText"]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          VAL R1
       12 SETTABLEKS                       R4 R3 K3 ["getProjectText"]
       14 DUPTABLE                         R4 K7 [{["studioNamespace"] = "Studio.GameSettings"}]
       15 CALL                             R2 2 1
       16 NEWCLOSURE                       R3 P2
       17 CAPTURE                          VAL R2
       18 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["SduiStudio"]
       17 CALL                             R1 1 1
       18 DUPCLOSURE                       R2 K7 [PROTO_3]
       19 CAPTURE                          VAL R1
       20 RETURN                           R2 1
