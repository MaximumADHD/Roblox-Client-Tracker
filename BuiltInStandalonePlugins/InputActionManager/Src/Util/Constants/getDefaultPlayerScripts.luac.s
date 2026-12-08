PROTO_0:
        0 GETIMPORT                        R2 K2 [string.lower]
        2 GETTABLEKS                       R3 R0 K3 ["Name"]
        4 CALL                             R2 1 1
        5 LOADK                            R4 K4 ["^(%D+)(%d*)$"]
        6 NAMECALL                         R2 R2 K5 ["match"]
        8 CALL                             R2 2 2
        9 GETIMPORT                        R4 K2 [string.lower]
       11 GETTABLEKS                       R5 R1 K3 ["Name"]
       13 CALL                             R4 1 1
       14 LOADK                            R6 K4 ["^(%D+)(%d*)$"]
       15 NAMECALL                         R4 R4 K5 ["match"]
       17 CALL                             R4 2 2
       18 JUMPIFNOTEQ                      R2 R4 ; [+22]
       20 JUMPIFEQKNIL                     R3 ; [+20]
       22 JUMPIFEQKNIL                     R5 ; [+18]
       24 FASTCALL1                        TONUMBER R3 ; [+3]
       25 MOVE                             R9 R3
       26 GETIMPORT                        R8 K8 [tonumber]
       28 CALL                             R8 1 1
       29 ORK                              R7 R8 K6 [0]
       30 FASTCALL1                        TONUMBER R5 ; [+3]
       31 MOVE                             R10 R5
       32 GETIMPORT                        R9 K8 [tonumber]
       34 CALL                             R9 1 1
       35 ORK                              R8 R9 K6 [0]
       36 JUMPIFLT                         R7 R8 ; [+2]
       38 LOADB                            R6 0 +1
       39 LOADB                            R6 1
       40 RETURN                           R6 1
       41 JUMPIFEQKNIL                     R2 ; [+8]
       43 JUMPIFEQKNIL                     R4 ; [+6]
       45 JUMPIFLT                         R2 R4 ; [+2]
       47 LOADB                            R6 0 +1
       48 LOADB                            R6 1
       49 RETURN                           R6 1
       50 GETTABLEKS                       R7 R0 K3 ["Name"]
       52 GETTABLEKS                       R8 R1 K3 ["Name"]
       54 JUMPIFLT                         R7 R8 ; [+2]
       56 LOADB                            R6 0 +1
       57 LOADB                            R6 1
       58 RETURN                           R6 1

PROTO_1:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETTABLEKS                       R4 R0 K3 ["Name"]
        4 CALL                             R3 1 1
        5 GETIMPORT                        R4 K2 [string.lower]
        7 GETTABLEKS                       R5 R1 K3 ["Name"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 0
        4 NEWTABLE                         R2 0 0
        6 NEWTABLE                         R3 0 0
        8 GETUPVAL                         R4 0
        9 LOADK                            R6 K0 ["PlayerScripts"]
       10 NAMECALL                         R4 R4 K1 ["FindFirstChild"]
       12 CALL                             R4 2 1
       13 JUMPIF                           R4 ; [+10]
       14 DUPTABLE                         R5 K6 [{"contexts", "actions", "bindings", "contextOrder"}]
       15 SETTABLEKS                       R0 R5 K2 ["contexts"]
       17 SETTABLEKS                       R1 R5 K3 ["actions"]
       19 SETTABLEKS                       R2 R5 K4 ["bindings"]
       21 SETTABLEKS                       R3 R5 K5 ["contextOrder"]
       23 RETURN                           R5 1
       24 NAMECALL                         R5 R4 K7 ["GetChildren"]
       26 CALL                             R5 1 3
       27 FORGPREP                         R5
       28 LOADK                            R12 K8 ["InputContext"]
       29 NAMECALL                         R10 R9 K9 ["IsA"]
       31 CALL                             R10 2 1
       32 JUMPIFNOT                        R10 ; [+117]
       33 GETUPVAL                         R10 1
       34 GETTABLEKS                       R10 R10 K10 ["serializeContext"]
       36 MOVE                             R11 R9
       37 CALL                             R10 1 1
       38 LOADB                            R11 1
       39 SETTABLEKS                       R11 R10 K11 ["defaultPlayerScript"]
       41 LOADK                            R11 K12 [""]
       42 SETTABLEKS                       R11 R10 K13 ["parentUuid"]
       44 NEWTABLE                         R11 0 0
       46 SETTABLEKS                       R11 R10 K3 ["actions"]
       48 GETTABLEKS                       R11 R10 K14 ["uuid"]
       50 SETTABLE                         R10 R0 R11
       51 GETTABLEKS                       R13 R10 K14 ["uuid"]
       53 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
       55 MOVE                             R12 R3
       56 GETIMPORT                        R11 K17 [table.insert]
       58 CALL                             R11 2 0
       59 NAMECALL                         R11 R9 K7 ["GetChildren"]
       61 CALL                             R11 1 1
       62 GETUPVAL                         R12 2
       63 CALL                             R12 0 1
       64 JUMPIFNOT                        R12 ; [+6]
       65 GETIMPORT                        R12 K19 [table.sort]
       67 MOVE                             R13 R11
       68 DUPCLOSURE                       R14 K20 [PROTO_0]
       69 CALL                             R12 2 0
       70 JUMP                             ; [+5]
       71 GETIMPORT                        R12 K19 [table.sort]
       73 MOVE                             R13 R11
       74 DUPCLOSURE                       R14 K21 [PROTO_1]
       75 CALL                             R12 2 0
       76 MOVE                             R12 R11
       77 LOADNIL                          R13
       78 LOADNIL                          R14
       79 FORGPREP                         R12
       80 LOADK                            R19 K22 ["InputAction"]
       81 NAMECALL                         R17 R16 K9 ["IsA"]
       83 CALL                             R17 2 1
       84 JUMPIFNOT                        R17 ; [+63]
       85 GETUPVAL                         R17 1
       86 GETTABLEKS                       R17 R17 K23 ["serializeAction"]
       88 MOVE                             R18 R16
       89 CALL                             R17 1 1
       90 LOADB                            R18 1
       91 SETTABLEKS                       R18 R17 K11 ["defaultPlayerScript"]
       93 GETTABLEKS                       R18 R10 K14 ["uuid"]
       95 SETTABLEKS                       R18 R17 K13 ["parentUuid"]
       97 NEWTABLE                         R18 0 0
       99 SETTABLEKS                       R18 R17 K4 ["bindings"]
      101 GETTABLEKS                       R18 R17 K14 ["uuid"]
      103 SETTABLE                         R17 R1 R18
      104 GETTABLEKS                       R19 R10 K3 ["actions"]
      106 GETTABLEKS                       R20 R17 K14 ["uuid"]
      108 FASTCALL2                        TABLE_INSERT R19 R20 ; [+3]
      110 GETIMPORT                        R18 K17 [table.insert]
      112 CALL                             R18 2 0
      113 NAMECALL                         R18 R16 K7 ["GetChildren"]
      115 CALL                             R18 1 3
      116 FORGPREP                         R18
      117 LOADK                            R25 K24 ["InputBinding"]
      118 NAMECALL                         R23 R22 K9 ["IsA"]
      120 CALL                             R23 2 1
      121 JUMPIFNOT                        R23 ; [+24]
      122 GETUPVAL                         R23 1
      123 GETTABLEKS                       R23 R23 K25 ["serializeBinding"]
      125 MOVE                             R24 R22
      126 CALL                             R23 1 1
      127 LOADB                            R24 1
      128 SETTABLEKS                       R24 R23 K11 ["defaultPlayerScript"]
      130 GETTABLEKS                       R24 R17 K14 ["uuid"]
      132 SETTABLEKS                       R24 R23 K13 ["parentUuid"]
      134 GETTABLEKS                       R24 R23 K14 ["uuid"]
      136 SETTABLE                         R23 R2 R24
      137 GETTABLEKS                       R25 R17 K4 ["bindings"]
      139 GETTABLEKS                       R26 R23 K14 ["uuid"]
      141 FASTCALL2                        TABLE_INSERT R25 R26 ; [+3]
      143 GETIMPORT                        R24 K17 [table.insert]
      145 CALL                             R24 2 0
      146 FORGLOOP                         R18 2 ; [-30]
      148 FORGLOOP                         R12 2 ; [-69]
      150 FORGLOOP                         R5 2 ; [-123]
      152 DUPTABLE                         R5 K6 [{"contexts", "actions", "bindings", "contextOrder"}]
      153 SETTABLEKS                       R0 R5 K2 ["contexts"]
      155 SETTABLEKS                       R1 R5 K3 ["actions"]
      157 SETTABLEKS                       R2 R5 K4 ["bindings"]
      159 SETTABLEKS                       R3 R5 K5 ["contextOrder"]
      161 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["InputActionManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Src"]
       18 GETTABLEKS                       R3 R3 K8 ["Util"]
       20 GETTABLEKS                       R3 R3 K9 ["PropertyManager"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R0 K6 ["Src"]
       25 GETTABLEKS                       R3 R3 K10 ["Flags"]
       27 GETIMPORT                        R4 K5 [require]
       29 GETTABLEKS                       R5 R3 K11 ["getFFlagIAMActionsNaturalSort"]
       31 CALL                             R4 1 1
       32 DUPCLOSURE                       R5 K12 [PROTO_2]
       33 CAPTURE                          VAL R0
       34 CAPTURE                          VAL R2
       35 CAPTURE                          VAL R4
       36 RETURN                           R5 1
