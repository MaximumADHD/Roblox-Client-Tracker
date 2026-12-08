PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 GETIMPORT                        R0 K2 [table.clear]
       10 GETUPVAL                         R1 0
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+6]
        2 LOADB                            R0 1
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["cleanup"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["queue"]
        3 NAMECALL                         R0 R0 K1 ["flushNow"]
        5 CALL                             R0 1 0
        6 GETIMPORT                        R0 K4 [task.wait]
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K0 ["queue"]
       12 NAMECALL                         R0 R0 K1 ["flushNow"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["host"]
        3 GETTABLEKS                       R2 R2 K1 ["Parent"]
        5 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        7 LOADK                            R3 K2 ["The form must be mounted before querying text"]
        8 GETIMPORT                        R1 K4 [assert]
       10 CALL                             R1 2 1
       11 NAMECALL                         R2 R1 K5 ["GetDescendants"]
       13 CALL                             R2 1 3
       14 FORGPREP                         R2
       15 LOADK                            R9 K6 ["TextLabel"]
       16 NAMECALL                         R7 R6 K7 ["IsA"]
       18 CALL                             R7 2 1
       19 JUMPIFNOT                        R7 ; [+5]
       20 GETTABLEKS                       R7 R6 K8 ["Text"]
       22 JUMPIFNOTEQ                      R7 R0 ; [+2]
       24 RETURN                           R6 1
       25 FORGLOOP                         R2 2 ; [-11]
       27 GETIMPORT                        R2 K10 [error]
       29 LOADK                            R3 K11 ["Text not found: %*"]
       30 MOVE                             R5 R0
       31 NAMECALL                         R3 R3 K12 ["format"]
       33 CALL                             R3 2 1
       34 CALL                             R2 1 0
       35 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+8]
        4 LOADK                            R4 K0 ["GuiButton"]
        5 NAMECALL                         R2 R1 K1 ["IsA"]
        7 CALL                             R2 2 1
        8 JUMPIF                           R2 ; [+3]
        9 GETTABLEKS                       R1 R1 K2 ["Parent"]
       11 JUMPBACK                         ; [-9]
       12 LOADK                            R4 K3 ["No button for: %*"]
       13 MOVE                             R6 R0
       14 NAMECALL                         R4 R4 K4 ["format"]
       16 CALL                             R4 2 1
       17 FASTCALL2                        ASSERT R1 R4 ; [+4]
       19 MOVE                             R3 R1
       20 GETIMPORT                        R2 K6 [assert]
       22 CALL                             R2 2 0
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K7 ["mouseEnter"]
       26 MOVE                             R3 R1
       27 CALL                             R2 1 0
       28 GETUPVAL                         R2 2
       29 GETTABLEKS                       R2 R2 K8 ["queue"]
       31 NAMECALL                         R2 R2 K9 ["flushNow"]
       33 CALL                             R2 1 0
       34 GETIMPORT                        R2 K12 [task.wait]
       36 CALL                             R2 0 0
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K8 ["queue"]
       40 NAMECALL                         R2 R2 K9 ["flushNow"]
       42 CALL                             R2 1 0
       43 GETUPVAL                         R2 1
       44 GETTABLEKS                       R2 R2 K13 ["click"]
       46 MOVE                             R3 R1
       47 CALL                             R2 1 0
       48 GETUPVAL                         R2 2
       49 GETTABLEKS                       R2 R2 K8 ["queue"]
       51 NAMECALL                         R2 R2 K9 ["flushNow"]
       53 CALL                             R2 1 0
       54 GETIMPORT                        R2 K12 [task.wait]
       56 CALL                             R2 0 0
       57 GETUPVAL                         R2 2
       58 GETTABLEKS                       R2 R2 K8 ["queue"]
       60 NAMECALL                         R2 R2 K9 ["flushNow"]
       62 CALL                             R2 1 0
       63 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 1
        3 GETTABLEKS                       R3 R3 K0 ["AbsolutePosition"]
        5 GETTABLEKS                       R3 R3 K1 ["Y"]
        7 GETUPVAL                         R4 0
        8 MOVE                             R5 R1
        9 CALL                             R4 1 1
       10 GETTABLEKS                       R4 R4 K0 ["AbsolutePosition"]
       12 GETTABLEKS                       R4 R4 K1 ["Y"]
       14 JUMPIFLT                         R3 R4 ; [+2]
       16 LOADB                            R2 0 +1
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 MOVE                             R4 R1
        4 NAMECALL                         R2 R2 K0 ["HasTag"]
        6 CALL                             R2 2 -1
        7 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 2 1
        6 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["mountBlox"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 1
        6 LOADB                            R2 0
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          REF R2
        9 CAPTURE                          VAL R1
       10 GETUPVAL                         R5 2
       11 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       13 MOVE                             R6 R3
       14 GETIMPORT                        R4 K3 [table.insert]
       16 CALL                             R4 2 0
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          VAL R1
       19 NEWCLOSURE                       R5 P2
       20 CAPTURE                          VAL R1
       21 GETTABLEKS                       R6 R1 K4 ["queue"]
       23 NAMECALL                         R6 R6 K5 ["flushNow"]
       25 CALL                             R6 1 0
       26 GETIMPORT                        R6 K8 [task.wait]
       28 CALL                             R6 0 0
       29 GETTABLEKS                       R6 R1 K4 ["queue"]
       31 NAMECALL                         R6 R6 K5 ["flushNow"]
       33 CALL                             R6 1 0
       34 DUPTABLE                         R6 K15 [{"cleanup", "settle", "click", "appearsAbove", "hasTextStyle", "hasText"}]
       35 SETTABLEKS                       R3 R6 K9 ["cleanup"]
       37 SETTABLEKS                       R4 R6 K10 ["settle"]
       39 NEWCLOSURE                       R7 P3
       40 CAPTURE                          VAL R5
       41 CAPTURE                          UPVAL U3
       42 CAPTURE                          VAL R1
       43 SETTABLEKS                       R7 R6 K11 ["click"]
       45 NEWCLOSURE                       R7 P4
       46 CAPTURE                          VAL R5
       47 SETTABLEKS                       R7 R6 K12 ["appearsAbove"]
       49 NEWCLOSURE                       R7 P5
       50 CAPTURE                          VAL R5
       51 SETTABLEKS                       R7 R6 K13 ["hasTextStyle"]
       53 NEWCLOSURE                       R7 P6
       54 CAPTURE                          VAL R5
       55 SETTABLEKS                       R7 R6 K14 ["hasText"]
       57 CLOSEUPVALS                      R2
       58 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dev"]
       13 GETTABLEKS                       R2 R2 K8 ["ReactTestingLibrary"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K9 ["fireEvent"]
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R0 K6 ["Parent"]
       22 GETTABLEKS                       R4 R4 K7 ["Dev"]
       24 GETTABLEKS                       R4 R4 K10 ["JestGlobals"]
       26 CALL                             R3 1 1
       27 GETTABLEKS                       R3 R3 K11 ["afterEach"]
       29 NEWTABLE                         R4 0 0
       31 MOVE                             R5 R3
       32 DUPCLOSURE                       R6 K12 [PROTO_0]
       33 CAPTURE                          VAL R4
       34 CALL                             R5 1 0
       35 GETIMPORT                        R5 K5 [require]
       37 GETIMPORT                        R6 K1 [script]
       39 GETTABLEKS                       R6 R6 K6 ["Parent"]
       41 GETTABLEKS                       R6 R6 K13 ["Form"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETIMPORT                        R7 K1 [script]
       48 GETTABLEKS                       R7 R7 K6 ["Parent"]
       50 GETTABLEKS                       R7 R7 K14 ["TestBloxMount"]
       52 CALL                             R6 1 1
       53 DUPCLOSURE                       R7 K15 [PROTO_8]
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R2
       58 RETURN                           R7 1
