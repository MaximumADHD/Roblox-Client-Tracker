PROTO_0:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 GETTABLEKS                       R3 R3 K0 ["MinWidth"]
        4 GETUPVAL                         R5 0
        5 GETTABLE                         R4 R5 R1
        6 GETTABLEKS                       R4 R4 K0 ["MinWidth"]
        8 JUMPIFLT                         R3 R4 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 RETURN                           R2 1

PROTO_1:
        0 LOADN                            R0 1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["ref"]
        4 JUMPIFNOT                        R1 ; [+5]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["ref"]
        8 GETTABLEKS                       R1 R1 K1 ["current"]
       10 GETTABLEKS                       R2 R1 K2 ["AbsoluteSize"]
       12 GETTABLEKS                       R2 R2 K3 ["X"]
       14 GETIMPORT                        R3 K5 [pairs]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K6 ["sortedCutOffList"]
       19 CALL                             R3 1 3
       20 FORGPREP_NEXT                    R3
       21 GETUPVAL                         R9 0
       22 GETTABLEKS                       R9 R9 K6 ["sortedCutOffList"]
       24 GETTABLE                         R8 R9 R6
       25 GETTABLEKS                       R10 R8 K7 ["MinWidth"]
       27 GETUPVAL                         R12 0
       28 GETTABLEKS                       R12 R12 K6 ["sortedCutOffList"]
       30 GETTABLEN                        R11 R12 1
       31 GETTABLEKS                       R11 R11 K7 ["MinWidth"]
       33 JUMPIFLT                         R11 R10 ; [+2]
       35 LOADB                            R9 0 +1
       36 LOADB                            R9 1
       37 GETUPVAL                         R12 0
       38 GETTABLEKS                       R12 R12 K6 ["sortedCutOffList"]
       40 GETTABLEN                        R11 R12 1
       41 GETTABLEKS                       R11 R11 K7 ["MinWidth"]
       43 JUMPIFLT                         R2 R11 ; [+2]
       45 LOADB                            R10 0 +1
       46 LOADB                            R10 1
       47 JUMPIF                           R9 ; [+1]
       48 JUMPIFNOT                        R10 ; [+5]
       49 GETTABLEKS                       R11 R8 K7 ["MinWidth"]
       51 JUMPIFNOTLE                      R11 R2 ; [+2]
       53 MOVE                             R0 R6
       54 FORGLOOP                         R3 1 ; [-34]
       56 DUPTABLE                         R3 K9 [{"currentCutOffKey"}]
       57 SETTABLEKS                       R0 R3 K8 ["currentCutOffKey"]
       59 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["CutOffs"]
        5 GETUPVAL                         R1 0
        6 NEWTABLE                         R2 0 0
        8 SETTABLEKS                       R2 R1 K2 ["sortedCutOffList"]
       10 NEWTABLE                         R1 0 0
       12 GETIMPORT                        R2 K4 [pairs]
       14 MOVE                             R3 R0
       15 CALL                             R2 1 3
       16 FORGPREP_NEXT                    R2
       17 FASTCALL2                        TABLE_INSERT R1 R5 ; [+5]
       19 MOVE                             R8 R1
       20 MOVE                             R9 R5
       21 GETIMPORT                        R7 K7 [table.insert]
       23 CALL                             R7 2 0
       24 FORGLOOP                         R2 2 ; [-8]
       26 GETIMPORT                        R2 K9 [table.sort]
       28 MOVE                             R3 R1
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          VAL R0
       31 CALL                             R2 2 0
       32 GETIMPORT                        R2 K4 [pairs]
       34 MOVE                             R3 R1
       35 CALL                             R2 1 3
       36 FORGPREP_NEXT                    R2
       37 GETTABLE                         R7 R0 R6
       38 GETUPVAL                         R9 0
       39 GETTABLEKS                       R9 R9 K2 ["sortedCutOffList"]
       41 FASTCALL2                        TABLE_INSERT R9 R7 ; [+4]
       43 MOVE                             R10 R7
       44 GETIMPORT                        R8 K7 [table.insert]
       46 CALL                             R8 2 0
       47 FORGLOOP                         R2 2 ; [-11]
       49 GETUPVAL                         R2 0
       50 NEWCLOSURE                       R4 P1
       51 CAPTURE                          UPVAL U0
       52 NAMECALL                         R2 R2 K10 ["setState"]
       54 CALL                             R2 2 0
       55 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["currentCutOffKey"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["ref"]
        5 GETTABLEKS                       R2 R2 K2 ["current"]
        7 JUMPIFNOT                        R1 ; [+1]
        8 JUMPIF                           R2 ; [+1]
        9 RETURN                           R0 0
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K3 ["sortedCutOffList"]
       13 GETTABLE                         R3 R4 R1
       14 LOADNIL                          R4
       15 ADDK                             R5 R1 K4 [1]
       16 GETUPVAL                         R7 0
       17 GETTABLEKS                       R7 R7 K3 ["sortedCutOffList"]
       19 LENGTH                           R6 R7
       20 JUMPIFNOTLE                      R5 R6 ; [+6]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K3 ["sortedCutOffList"]
       25 ADDK                             R6 R1 K4 [1]
       26 GETTABLE                         R4 R5 R6
       27 LOADNIL                          R5
       28 LOADN                            R6 1
       29 JUMPIFNOTLT                      R6 R1 ; [+6]
       31 GETUPVAL                         R6 0
       32 GETTABLEKS                       R6 R6 K3 ["sortedCutOffList"]
       34 SUBK                             R7 R1 K4 [1]
       35 GETTABLE                         R5 R6 R7
       36 GETTABLEKS                       R6 R2 K5 ["AbsoluteSize"]
       38 GETTABLEKS                       R6 R6 K6 ["X"]
       40 MOVE                             R7 R5
       41 JUMPIFNOT                        R7 ; [+11]
       42 LOADB                            R7 0
       43 GETTABLEKS                       R8 R5 K7 ["MinWidth"]
       45 JUMPIFNOTLE                      R8 R6 ; [+7]
       47 GETTABLEKS                       R8 R3 K7 ["MinWidth"]
       49 JUMPIFLT                         R6 R8 ; [+2]
       51 LOADB                            R7 0 +1
       52 LOADB                            R7 1
       53 MOVE                             R8 R4
       54 JUMPIFNOT                        R8 ; [+6]
       55 GETTABLEKS                       R9 R4 K7 ["MinWidth"]
       57 JUMPIFLT                         R9 R6 ; [+2]
       59 LOADB                            R8 0 +1
       60 LOADB                            R8 1
       61 JUMPIFNOT                        R7 ; [+5]
       62 DUPTABLE                         R9 K8 [{"currentCutOffKey"}]
       63 SUBK                             R10 R1 K4 [1]
       64 SETTABLEKS                       R10 R9 K0 ["currentCutOffKey"]
       66 RETURN                           R9 1
       67 JUMPIFNOT                        R8 ; [+5]
       68 DUPTABLE                         R9 K8 [{"currentCutOffKey"}]
       69 ADDK                             R10 R1 K4 [1]
       70 SETTABLEKS                       R10 R9 K0 ["currentCutOffKey"]
       72 RETURN                           R9 1
       73 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U0
        3 NAMECALL                         R0 R0 K0 ["setState"]
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["ForwardRef"]
        4 JUMPIF                           R2 ; [+4]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["createRef"]
        8 CALL                             R2 0 1
        9 SETTABLEKS                       R2 R0 K3 ["ref"]
       11 NEWTABLE                         R2 0 0
       13 SETTABLEKS                       R2 R0 K4 ["sortedCutOffList"]
       15 DUPTABLE                         R2 K7 [{["currentCutOffKey"] = }]
       16 SETTABLEKS                       R2 R0 K8 ["state"]
       18 NEWCLOSURE                       R2 P0
       19 CAPTURE                          VAL R0
       20 SETTABLEKS                       R2 R0 K9 ["initializeCutOffs"]
       22 NEWCLOSURE                       R2 P1
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R2 R0 K10 ["updateCurrentCutOff"]
       26 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["initializeCutOffs"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R3 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R1 K1 ["CutOffs"]
        4 GETTABLEKS                       R5 R3 K1 ["CutOffs"]
        6 JUMPIFEQ                         R4 R5 ; [+4]
        8 GETTABLEKS                       R4 R0 K2 ["initializeCutOffs"]
       10 CALL                             R4 0 0
       11 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["AutomaticSize"]
        8 GETTABLEKS                       R5 R1 K4 ["HorizontalAlignment"]
       10 GETTABLEKS                       R6 R1 K5 ["LayoutOrder"]
       12 GETTABLEKS                       R7 R1 K6 ["ItemHeight"]
       14 GETTABLEKS                       R8 R1 K7 ["Position"]
       16 GETTABLEKS                       R9 R1 K8 ["Size"]
       18 GETTABLEKS                       R10 R1 K9 ["SortOrder"]
       20 GETTABLEKS                       R11 R2 K10 ["currentCutOffKey"]
       22 GETTABLEKS                       R13 R3 K12 ["Spacing"]
       24 ORK                              R12 R13 K11 [0]
       25 LOADNIL                          R13
       26 JUMPIFNOT                        R11 ; [+27]
       27 GETTABLEKS                       R15 R0 K13 ["sortedCutOffList"]
       29 GETTABLE                         R14 R15 R11
       30 GETTABLEKS                       R18 R14 K14 ["ColumnCount"]
       32 DIV                              R17 R12 R18
       33 GETTABLEKS                       R19 R14 K14 ["ColumnCount"]
       35 SUBK                             R18 R19 K15 [1]
       36 MUL                              R16 R17 R18
       37 FASTCALL1                        MATH_CEIL R16 ; [+2]
       38 GETIMPORT                        R15 K18 [math.ceil]
       40 CALL                             R15 1 1
       41 GETIMPORT                        R16 K21 [UDim2.new]
       43 GETIMPORT                        R17 K23 [UDim.new]
       45 GETTABLEKS                       R19 R14 K14 ["ColumnCount"]
       47 DIVRK                            R18 K15 [1] R19
       48 MINUS                            R19 R15
       49 CALL                             R17 2 1
       50 MOVE                             R18 R7
       51 CALL                             R16 2 1
       52 MOVE                             R13 R16
       53 JUMP                             ; [+10]
       54 GETIMPORT                        R14 K21 [UDim2.new]
       56 GETIMPORT                        R15 K23 [UDim.new]
       58 LOADN                            R16 1
       59 MINUS                            R17 R12
       60 CALL                             R15 2 1
       61 MOVE                             R16 R7
       62 CALL                             R14 2 1
       63 MOVE                             R13 R14
       64 GETUPVAL                         R14 0
       65 DUPTABLE                         R15 K25 [{"UIGridLayout"}]
       66 GETUPVAL                         R16 1
       67 GETTABLEKS                       R16 R16 K26 ["createElement"]
       69 LOADK                            R17 K24 ["UIGridLayout"]
       70 DUPTABLE                         R18 K29 [{"CellPadding", "CellSize", "HorizontalAlignment", "SortOrder"}]
       71 GETIMPORT                        R19 K31 [UDim2.fromOffset]
       73 MOVE                             R20 R12
       74 MOVE                             R21 R12
       75 CALL                             R19 2 1
       76 SETTABLEKS                       R19 R18 K27 ["CellPadding"]
       78 SETTABLEKS                       R13 R18 K28 ["CellSize"]
       80 SETTABLEKS                       R5 R18 K4 ["HorizontalAlignment"]
       82 SETTABLEKS                       R10 R18 K9 ["SortOrder"]
       84 CALL                             R16 2 1
       85 SETTABLEKS                       R16 R15 K24 ["UIGridLayout"]
       87 GETTABLEKS                       R17 R0 K0 ["props"]
       89 GETUPVAL                         R18 1
       90 GETTABLEKS                       R18 R18 K32 ["Children"]
       92 GETTABLE                         R16 R17 R18
       93 CALL                             R14 2 1
       94 GETUPVAL                         R15 1
       95 GETTABLEKS                       R15 R15 K26 ["createElement"]
       97 LOADK                            R16 K33 ["Frame"]
       98 NEWTABLE                         R17 8 0
      100 SETTABLEKS                       R4 R17 K3 ["AutomaticSize"]
      102 LOADN                            R18 1
      103 SETTABLEKS                       R18 R17 K34 ["BackgroundTransparency"]
      105 SETTABLEKS                       R6 R17 K5 ["LayoutOrder"]
      107 SETTABLEKS                       R8 R17 K7 ["Position"]
      109 SETTABLEKS                       R9 R17 K8 ["Size"]
      111 GETUPVAL                         R18 1
      112 GETTABLEKS                       R18 R18 K35 ["Change"]
      114 GETTABLEKS                       R18 R18 K36 ["AbsoluteSize"]
      116 GETTABLEKS                       R19 R0 K37 ["updateCurrentCutOff"]
      118 SETTABLE                         R19 R17 R18
      119 GETUPVAL                         R18 1
      120 GETTABLEKS                       R18 R18 K38 ["Ref"]
      122 GETTABLEKS                       R19 R0 K39 ["ref"]
      124 SETTABLE                         R19 R17 R18
      125 MOVE                             R18 R14
      126 CALL                             R15 3 -1
      127 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K9 ["withContext"]
       25 GETIMPORT                        R4 K6 [require]
       27 GETTABLEKS                       R5 R0 K10 ["Util"]
       29 GETTABLEKS                       R5 R5 K11 ["Typecheck"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K6 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Wrappers"]
       36 GETTABLEKS                       R6 R6 K13 ["withForwardRef"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K6 [require]
       41 GETTABLEKS                       R7 R0 K4 ["Parent"]
       43 GETTABLEKS                       R7 R7 K14 ["Dash"]
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R7 R6 K15 ["join"]
       48 GETTABLEKS                       R8 R1 K16 ["PureComponent"]
       50 LOADK                            R10 K17 ["ResponsiveGrid"]
       51 NAMECALL                         R8 R8 K18 ["extend"]
       53 CALL                             R8 2 1
       54 GETTABLEKS                       R9 R4 K19 ["wrap"]
       56 MOVE                             R10 R8
       57 GETIMPORT                        R11 K1 [script]
       59 CALL                             R9 2 0
       60 DUPTABLE                         R9 K24 [{"HorizontalAlignment", "ItemHeight", "Size", "SortOrder"}]
       61 GETIMPORT                        R10 K27 [Enum.HorizontalAlignment.Left]
       63 SETTABLEKS                       R10 R9 K20 ["HorizontalAlignment"]
       65 GETIMPORT                        R10 K30 [UDim.new]
       67 LOADN                            R11 0
       68 LOADN                            R12 0
       69 CALL                             R10 2 1
       70 SETTABLEKS                       R10 R9 K21 ["ItemHeight"]
       72 GETIMPORT                        R10 K33 [UDim2.fromScale]
       74 LOADN                            R11 1
       75 LOADN                            R12 0
       76 CALL                             R10 2 1
       77 SETTABLEKS                       R10 R9 K22 ["Size"]
       79 GETIMPORT                        R10 K35 [Enum.SortOrder.LayoutOrder]
       81 SETTABLEKS                       R10 R9 K23 ["SortOrder"]
       83 SETTABLEKS                       R9 R8 K36 ["defaultProps"]
       85 DUPCLOSURE                       R9 K37 [PROTO_5]
       86 CAPTURE                          VAL R1
       87 SETTABLEKS                       R9 R8 K38 ["init"]
       89 DUPCLOSURE                       R9 K39 [PROTO_6]
       90 SETTABLEKS                       R9 R8 K40 ["didMount"]
       92 DUPCLOSURE                       R9 K41 [PROTO_7]
       93 SETTABLEKS                       R9 R8 K42 ["didUpdate"]
       95 DUPCLOSURE                       R9 K43 [PROTO_8]
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R1
       98 SETTABLEKS                       R9 R8 K44 ["render"]
      100 MOVE                             R9 R3
      101 DUPTABLE                         R10 K46 [{"Stylizer"}]
      102 GETTABLEKS                       R11 R2 K45 ["Stylizer"]
      104 SETTABLEKS                       R11 R10 K45 ["Stylizer"]
      106 CALL                             R9 1 1
      107 MOVE                             R10 R8
      108 CALL                             R9 1 1
      109 MOVE                             R8 R9
      110 MOVE                             R9 R5
      111 MOVE                             R10 R8
      112 CALL                             R9 1 -1
      113 RETURN                           R9 -1
