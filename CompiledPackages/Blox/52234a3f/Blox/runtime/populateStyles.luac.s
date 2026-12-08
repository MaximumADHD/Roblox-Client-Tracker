PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 GETIMPORT                        R4 K2 [Instance.new]
        4 LOADK                            R5 K3 ["StyleRule"]
        5 CALL                             R4 1 1
        6 SETTABLEKS                       R0 R4 K4 ["Name"]
        8 SETTABLEKS                       R0 R4 K5 ["Selector"]
       10 GETTABLEKS                       R5 R1 K6 ["tags"]
       12 JUMPIFNOT                        R5 ; [+44]
       13 GETIMPORT                        R5 K9 [string.gmatch]
       15 GETTABLEKS                       R6 R1 K6 ["tags"]
       17 LOADK                            R7 K10 ["%S+"]
       18 CALL                             R5 2 3
       19 FORGPREP                         R5
       20 GETTABLE                         R10 R2 R8
       21 JUMPIF                           R10 ; [+7]
       22 GETUPVAL                         R10 0
       23 GETTABLEKS                       R10 R10 K11 ["warn"]
       25 LOADK                            R11 K12 ["Missing mixin for tag:"]
       26 MOVE                             R12 R8
       27 CALL                             R10 2 0
       28 JUMP                             ; [+26]
       29 GETTABLE                         R10 R2 R8
       30 LOADNIL                          R11
       31 LOADNIL                          R12
       32 FORGPREP                         R10
       33 JUMPIFEQKS                       R13 K6 ["tags"] ; [+19]
       35 JUMPIFEQKS                       R13 K13 ["priority"] ; [+17]
       37 FASTCALL1                        TYPE R13 ; [+3]
       38 MOVE                             R16 R13
       39 GETIMPORT                        R15 K15 [type]
       41 CALL                             R15 1 1
       42 JUMPIFNOTEQKS                    R15 K16 ["number"] ; [+9]
       44 FASTCALL2                        TABLE_INSERT R1 R14 ; [+5]
       46 MOVE                             R16 R1
       47 MOVE                             R17 R14
       48 GETIMPORT                        R15 K19 [table.insert]
       50 CALL                             R15 2 0
       51 JUMP                             ; [+1]
       52 SETTABLE                         R14 R1 R13
       53 FORGLOOP                         R10 2 ; [-21]
       55 FORGLOOP                         R5 1 ; [-36]
       57 GETTABLEKS                       R5 R1 K13 ["priority"]
       59 JUMPIFNOT                        R5 ; [+4]
       60 GETTABLEKS                       R5 R1 K13 ["priority"]
       62 SETTABLEKS                       R5 R4 K20 ["Priority"]
       64 MOVE                             R5 R1
       65 LOADNIL                          R6
       66 LOADNIL                          R7
       67 FORGPREP                         R5
       68 JUMPIFEQKS                       R8 K6 ["tags"] ; [+25]
       70 JUMPIFEQKS                       R8 K13 ["priority"] ; [+23]
       72 FASTCALL1                        TYPE R8 ; [+3]
       73 MOVE                             R11 R8
       74 GETIMPORT                        R10 K15 [type]
       76 CALL                             R10 1 1
       77 JUMPIFNOTEQKS                    R10 K16 ["number"] ; [+15]
       79 MOVE                             R10 R9
       80 LOADNIL                          R11
       81 LOADNIL                          R12
       82 FORGPREP                         R10
       83 GETUPVAL                         R15 1
       84 MOVE                             R16 R13
       85 MOVE                             R17 R14
       86 MOVE                             R18 R2
       87 CALL                             R15 3 1
       88 SETTABLEKS                       R4 R15 K21 ["Parent"]
       90 FORGLOOP                         R10 2 ; [-8]
       92 JUMP                             ; [+1]
       93 SETTABLE                         R9 R3 R8
       94 FORGLOOP                         R5 2 ; [-27]
       96 GETTABLEKS                       R6 R4 K22 ["SetProperties"]
       98 MOVE                             R7 R4
       99 MOVE                             R8 R3
      100 FASTPCALL                        pcall 3 ; [+2]
      101 GETIMPORT                        R5 K24 [pcall]
      103 CALL                             R5 3 2
      104 JUMPIF                           R5 ; [+8]
      105 GETUPVAL                         R7 0
      106 GETTABLEKS                       R7 R7 K11 ["warn"]
      108 LOADK                            R8 K25 ["Failed to set StyleRule properties"]
      109 MOVE                             R9 R4
      110 MOVE                             R10 R3
      111 MOVE                             R11 R6
      112 CALL                             R7 4 0
      113 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R2 R1 K0 ["params"]
        2 GETTABLEKS                       R2 R2 K1 ["tokens"]
        4 JUMPIF                           R2 ; [+2]
        5 NEWTABLE                         R2 0 0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 MOVE                             R9 R5
       11 MOVE                             R10 R6
       12 NAMECALL                         R7 R0 K2 ["SetAttribute"]
       14 CALL                             R7 3 0
       15 FORGLOOP                         R2 2 ; [-6]
       17 NEWTABLE                         R2 0 0
       19 GETTABLEKS                       R3 R1 K0 ["params"]
       21 GETTABLEKS                       R3 R3 K3 ["rules"]
       23 JUMPIF                           R3 ; [+2]
       24 NEWTABLE                         R3 0 0
       26 LOADNIL                          R4
       27 LOADNIL                          R5
       28 FORGPREP                         R3
       29 LOADN                            R10 1
       30 LOADN                            R11 1
       31 NAMECALL                         R8 R6 K4 ["sub"]
       33 CALL                             R8 3 1
       34 JUMPIFNOTEQKS                    R8 K5 ["."] ; [+6]
       36 LOADN                            R10 2
       37 NAMECALL                         R8 R6 K4 ["sub"]
       39 CALL                             R8 2 1
       40 SETTABLE                         R7 R2 R8
       41 FORGLOOP                         R3 2 ; [-13]
       43 GETTABLEKS                       R3 R1 K0 ["params"]
       45 GETTABLEKS                       R3 R3 K3 ["rules"]
       47 JUMPIF                           R3 ; [+2]
       48 NEWTABLE                         R3 0 0
       50 LOADNIL                          R4
       51 LOADNIL                          R5
       52 FORGPREP                         R3
       53 GETUPVAL                         R8 0
       54 MOVE                             R9 R6
       55 MOVE                             R10 R7
       56 MOVE                             R11 R2
       57 CALL                             R8 3 1
       58 SETTABLEKS                       R0 R8 K6 ["Parent"]
       60 FORGLOOP                         R3 2 ; [-8]
       62 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Debug"]
       11 CALL                             R1 1 1
       12 DUPCLOSURE                       R2 K6 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R2
       15 DUPCLOSURE                       R3 K7 [PROTO_1]
       16 CAPTURE                          VAL R2
       17 RETURN                           R3 1
