PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["Inputs"]
        2 JUMPIF                           R2 ; [+3]
        3 NEWTABLE                         R2 0 0
        5 RETURN                           R2 1
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 1
        8 NEWTABLE                         R3 0 0
       10 LOADN                            R4 0
       11 NEWTABLE                         R5 0 0
       13 JUMPIFNOT                        R2 ; [+15]
       14 GETTABLEKS                       R6 R0 K0 ["Inputs"]
       16 LOADNIL                          R7
       17 LOADNIL                          R8
       18 FORGPREP                         R6
       19 GETUPVAL                         R11 1
       20 MOVE                             R12 R10
       21 CALL                             R11 1 1
       22 JUMPIFNOT                        R11 ; [+4]
       23 GETTABLEKS                       R11 R10 K1 ["InputName"]
       25 LOADB                            R12 1
       26 SETTABLE                         R12 R5 R11
       27 FORGLOOP                         R6 2 ; [-9]
       29 GETTABLEKS                       R6 R0 K0 ["Inputs"]
       31 LOADNIL                          R7
       32 LOADNIL                          R8
       33 FORGPREP                         R6
       34 LOADNIL                          R11
       35 JUMPIFNOT                        R2 ; [+5]
       36 GETUPVAL                         R12 1
       37 MOVE                             R13 R10
       38 CALL                             R12 1 1
       39 MOVE                             R11 R12
       40 JUMP                             ; [+11]
       41 GETTABLEKS                       R12 R10 K2 ["InputFlags"]
       43 GETUPVAL                         R13 2
       44 GETTABLEKS                       R13 R13 K3 ["INPUT_FLAGS"]
       46 GETTABLEKS                       R13 R13 K4 ["Dynamic"]
       48 JUMPIFNOTEQ                      R12 R13 ; [+2]
       50 LOADB                            R11 0 +1
       51 LOADB                            R11 1
       52 JUMPIFNOT                        R11 ; [+9]
       53 ADDK                             R4 R4 K5 [1]
       54 FASTCALL2                        TABLE_INSERT R3 R10 ; [+5]
       56 MOVE                             R13 R3
       57 MOVE                             R14 R10
       58 GETIMPORT                        R12 K8 [table.insert]
       60 CALL                             R12 2 0
       61 JUMP                             ; [+62]
       62 LOADB                            R12 1
       63 GETTABLEKS                       R13 R1 K9 ["inputPinIds"]
       65 LOADNIL                          R14
       66 LOADNIL                          R15
       67 FORGPREP                         R13
       68 ADDK                             R4 R4 K5 [1]
       69 JUMPIFNOT                        R2 ; [+2]
       70 GETTABLE                         R18 R5 R17
       71 JUMPIF                           R18 ; [+26]
       72 GETIMPORT                        R18 K11 [table.clone]
       74 MOVE                             R19 R10
       75 CALL                             R18 1 1
       76 SETTABLEKS                       R17 R18 K1 ["InputName"]
       78 JUMPIFNOT                        R2 ; [+2]
       79 MOVE                             R19 R16
       80 JUMP                             ; [+1]
       81 MOVE                             R19 R4
       82 SETTABLEKS                       R19 R18 K12 ["InputIndex"]
       84 SETTABLEKS                       R16 R18 K13 ["DynamicPinIndex"]
       86 FASTCALL2                        TABLE_INSERT R3 R18 ; [+5]
       88 MOVE                             R20 R3
       89 MOVE                             R21 R18
       90 GETIMPORT                        R19 K8 [table.insert]
       92 CALL                             R19 2 0
       93 GETTABLEKS                       R20 R1 K14 ["inputPinToConnectionMap"]
       95 GETTABLE                         R19 R20 R17
       96 JUMPIF                           R19 ; [+1]
       97 LOADB                            R12 0
       98 FORGLOOP                         R13 2 ; [-31]
      100 JUMPIFNOT                        R12 ; [+23]
      101 ADDK                             R4 R4 K5 [1]
      102 DUPTABLE                         R15 K15 [{"InputIndex", "InputName", "InputFlags"}]
      103 GETTABLEKS                       R16 R10 K12 ["InputIndex"]
      105 SETTABLEKS                       R16 R15 K12 ["InputIndex"]
      107 LOADK                            R16 K16 ["Input%*"]
      108 MOVE                             R18 R4
      109 NAMECALL                         R16 R16 K17 ["format"]
      111 CALL                             R16 2 1
      112 SETTABLEKS                       R16 R15 K1 ["InputName"]
      114 GETTABLEKS                       R16 R10 K2 ["InputFlags"]
      116 SETTABLEKS                       R16 R15 K2 ["InputFlags"]
      118 FASTCALL2                        TABLE_INSERT R3 R15 ; [+4]
      120 MOVE                             R14 R3
      121 GETIMPORT                        R13 K8 [table.insert]
      123 CALL                             R13 2 0
      124 FORGLOOP                         R6 2 ; [-91]
      126 RETURN                           R3 1

PROTO_1:
        0 GETTABLEKS                       R2 R1 K0 ["valueInputPins"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+4]
        4 GETTABLEKS                       R3 R0 K1 ["Properties"]
        6 RETURN                           R3 1
        7 GETIMPORT                        R3 K4 [table.clone]
        9 GETTABLEKS                       R4 R0 K1 ["Properties"]
       11 JUMPIF                           R4 ; [+2]
       12 NEWTABLE                         R4 0 0
       14 CALL                             R3 1 1
       15 NEWTABLE                         R4 0 0
       17 MOVE                             R5 R3
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETTABLEKS                       R10 R9 K5 ["Name"]
       23 LOADB                            R11 1
       24 SETTABLE                         R11 R4 R10
       25 FORGLOOP                         R5 2 ; [-5]
       27 MOVE                             R5 R2
       28 LOADNIL                          R6
       29 LOADNIL                          R7
       30 FORGPREP                         R5
       31 GETTABLEKS                       R11 R9 K5 ["Name"]
       33 GETTABLE                         R10 R4 R11
       34 JUMPIF                           R10 ; [+15]
       35 DUPTABLE                         R12 K7 [{"Name", "Type"}]
       36 GETTABLEKS                       R13 R9 K5 ["Name"]
       38 SETTABLEKS                       R13 R12 K5 ["Name"]
       40 GETTABLEKS                       R13 R9 K6 ["Type"]
       42 SETTABLEKS                       R13 R12 K6 ["Type"]
       44 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       46 MOVE                             R11 R3
       47 GETIMPORT                        R10 K9 [table.insert]
       49 CALL                             R10 2 0
       50 FORGLOOP                         R5 2 ; [-20]
       52 RETURN                           R3 1

PROTO_2:
        0 DUPTABLE                         R3 K2 [{"Inputs", "Properties"}]
        1 GETUPVAL                         R4 0
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 CALL                             R4 2 1
        5 SETTABLEKS                       R4 R3 K0 ["Inputs"]
        7 GETUPVAL                         R5 1
        8 CALL                             R5 0 1
        9 JUMPIFNOT                        R5 ; [+5]
       10 GETUPVAL                         R4 2
       11 MOVE                             R5 R0
       12 MOVE                             R6 R1
       13 CALL                             R4 2 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R4
       16 SETTABLEKS                       R4 R3 K1 ["Properties"]
       18 DUPTABLE                         R4 K4 [{"__index"}]
       19 SETTABLEKS                       R0 R4 K3 ["__index"]
       21 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
       23 GETIMPORT                        R2 K6 [setmetatable]
       25 CALL                             R2 2 1
       26 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Constants"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Components"]
       16 GETTABLEKS                       R3 R3 K8 ["NodeLibraryContext"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["NodeViewTypes"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K5 [require]
       26 GETTABLEKS                       R5 R0 K10 ["Flags"]
       28 GETTABLEKS                       R5 R5 K11 ["getEngineFeatureAnimGraphCompositeNode"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K10 ["Flags"]
       35 GETTABLEKS                       R6 R6 K12 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K13 ["Util"]
       42 GETTABLEKS                       R7 R7 K14 ["isFixedInput"]
       44 CALL                             R6 1 1
       45 DUPCLOSURE                       R7 K15 [PROTO_0]
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R6
       48 CAPTURE                          VAL R1
       49 DUPCLOSURE                       R8 K16 [PROTO_1]
       50 DUPCLOSURE                       R9 K17 [PROTO_2]
       51 CAPTURE                          VAL R7
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R8
       54 RETURN                           R9 1
