PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKNIL                  R1 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["createContext"]
       16 LOADNIL                          R3
       17 CALL                             R2 1 1
       18 DUPCLOSURE                       R3 K9 [PROTO_0]
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R2
       21 GETTABLEKS                       R4 R1 K8 ["createContext"]
       23 LOADN                            R5 0
       24 CALL                             R4 1 1
       25 DUPTABLE                         R5 K13 [{"Context", "Indent", "useProvided"}]
       26 SETTABLEKS                       R2 R5 K10 ["Context"]
       28 SETTABLEKS                       R4 R5 K11 ["Indent"]
       30 SETTABLEKS                       R3 R5 K12 ["useProvided"]
       32 RETURN                           R5 1
