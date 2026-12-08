PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["EarlyTesters"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 GETTABLEKS                       R2 R1 K1 ["PendingMembers"]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 FORGPREP                         R2
       11 LOADB                            R7 1
       12 GETTABLEKS                       R8 R1 K2 ["Mode"]
       14 GETUPVAL                         R9 0
       15 GETTABLEKS                       R9 R9 K3 ["CreatingNew"]
       17 JUMPIFEQ                         R8 R9 ; [+5]
       19 GETTABLEKS                       R9 R1 K4 ["ExistingMemberIds"]
       21 GETTABLE                         R8 R9 R5
       22 NOT                              R7 R8
       23 JUMPIFNOT                        R7 ; [+7]
       24 GETTABLEKS                       R9 R1 K5 ["MemberEligibility"]
       26 GETTABLE                         R8 R9 R5
       27 JUMPIFNOTEQKNIL                  R8 ; [+3]
       29 LOADB                            R8 1
       30 RETURN                           R8 1
       31 FORGLOOP                         R2 1 ; [-21]
       33 LOADB                            R2 0
       34 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Util"]
       15 GETTABLEKS                       R2 R2 K7 ["EarlyTesterMode"]
       17 CALL                             R1 1 1
       18 DUPCLOSURE                       R2 K8 [PROTO_0]
       19 CAPTURE                          VAL R1
       20 RETURN                           R2 1
