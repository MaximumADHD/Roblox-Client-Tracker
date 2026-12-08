PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["side"]
        3 JUMPIFNOTEQKS                    R0 K1 ["Left"] ; [+8]
        5 GETIMPORT                        R0 K4 [UDim2.fromScale]
        7 GETUPVAL                         R2 1
        8 MINUS                            R1 R2
        9 LOADN                            R2 0
       10 CALL                             R0 2 -1
       11 RETURN                           R0 -1
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K0 ["side"]
       15 JUMPIFNOTEQKS                    R0 K5 ["Right"] ; [+7]
       17 GETIMPORT                        R0 K4 [UDim2.fromScale]
       19 GETUPVAL                         R1 1
       20 LOADN                            R2 0
       21 CALL                             R0 2 -1
       22 RETURN                           R0 -1
       23 GETIMPORT                        R0 K7 [UDim2.new]
       25 LOADN                            R1 0
       26 LOADN                            R2 0
       27 LOADN                            R3 0
       28 LOADN                            R4 0
       29 CALL                             R0 4 -1
       30 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 NEWTABLE                         R3 0 1
        8 GETTABLEKS                       R4 R0 K1 ["side"]
       10 SETLIST                          R3 R4 1 [1]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K2 ["createElement"]
       16 LOADK                            R3 K3 ["Frame"]
       17 NEWTABLE                         R4 1 0
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K4 ["Tag"]
       22 LOADK                            R6 K5 ["Mapping-Widget Width-Scaling data-testid=CrossLayoutMappings"]
       23 SETTABLE                         R6 R4 R5
       24 DUPTABLE                         R5 K12 [{"UpLabel", "RightLabel", "LeftLabel", "DownLabel", "CenterLabel", "UpArrow"}]
       25 GETTABLEKS                       R7 R0 K13 ["upKeyName"]
       27 JUMPIFEQKNIL                     R7 ; [+28]
       29 GETUPVAL                         R6 0
       30 GETTABLEKS                       R6 R6 K2 ["createElement"]
       32 GETUPVAL                         R7 2
       33 DUPTABLE                         R8 K16 [{"keyName", "side", "Position"}]
       34 GETTABLEKS                       R9 R0 K13 ["upKeyName"]
       36 SETTABLEKS                       R9 R8 K14 ["keyName"]
       38 GETTABLEKS                       R9 R0 K1 ["side"]
       40 SETTABLEKS                       R9 R8 K1 ["side"]
       42 GETTABLEKS                       R11 R0 K15 ["Position"]
       44 GETIMPORT                        R12 K19 [UDim2.fromScale]
       46 LOADN                            R13 0
       47 GETUPVAL                         R15 1
       48 MINUS                            R14 R15
       49 CALL                             R12 2 1
       50 ADD                              R10 R11 R12
       51 ADD                              R9 R10 R1
       52 SETTABLEKS                       R9 R8 K15 ["Position"]
       54 CALL                             R6 2 1
       55 JUMP                             ; [+1]
       56 LOADNIL                          R6
       57 SETTABLEKS                       R6 R5 K6 ["UpLabel"]
       59 GETTABLEKS                       R7 R0 K20 ["rightKeyName"]
       61 JUMPIFEQKNIL                     R7 ; [+27]
       63 GETUPVAL                         R6 0
       64 GETTABLEKS                       R6 R6 K2 ["createElement"]
       66 GETUPVAL                         R7 2
       67 DUPTABLE                         R8 K16 [{"keyName", "side", "Position"}]
       68 GETTABLEKS                       R9 R0 K20 ["rightKeyName"]
       70 SETTABLEKS                       R9 R8 K14 ["keyName"]
       72 GETTABLEKS                       R9 R0 K1 ["side"]
       74 SETTABLEKS                       R9 R8 K1 ["side"]
       76 GETTABLEKS                       R11 R0 K15 ["Position"]
       78 GETIMPORT                        R12 K19 [UDim2.fromScale]
       80 GETUPVAL                         R13 1
       81 LOADN                            R14 0
       82 CALL                             R12 2 1
       83 ADD                              R10 R11 R12
       84 ADD                              R9 R10 R1
       85 SETTABLEKS                       R9 R8 K15 ["Position"]
       87 CALL                             R6 2 1
       88 JUMP                             ; [+1]
       89 LOADNIL                          R6
       90 SETTABLEKS                       R6 R5 K7 ["RightLabel"]
       92 GETTABLEKS                       R7 R0 K21 ["leftKeyName"]
       94 JUMPIFEQKNIL                     R7 ; [+28]
       96 GETUPVAL                         R6 0
       97 GETTABLEKS                       R6 R6 K2 ["createElement"]
       99 GETUPVAL                         R7 2
      100 DUPTABLE                         R8 K16 [{"keyName", "side", "Position"}]
      101 GETTABLEKS                       R9 R0 K21 ["leftKeyName"]
      103 SETTABLEKS                       R9 R8 K14 ["keyName"]
      105 GETTABLEKS                       R9 R0 K1 ["side"]
      107 SETTABLEKS                       R9 R8 K1 ["side"]
      109 GETTABLEKS                       R11 R0 K15 ["Position"]
      111 GETIMPORT                        R12 K19 [UDim2.fromScale]
      113 GETUPVAL                         R14 1
      114 MINUS                            R13 R14
      115 LOADN                            R14 0
      116 CALL                             R12 2 1
      117 ADD                              R10 R11 R12
      118 ADD                              R9 R10 R1
      119 SETTABLEKS                       R9 R8 K15 ["Position"]
      121 CALL                             R6 2 1
      122 JUMP                             ; [+1]
      123 LOADNIL                          R6
      124 SETTABLEKS                       R6 R5 K8 ["LeftLabel"]
      126 GETTABLEKS                       R7 R0 K22 ["downKeyName"]
      128 JUMPIFEQKNIL                     R7 ; [+27]
      130 GETUPVAL                         R6 0
      131 GETTABLEKS                       R6 R6 K2 ["createElement"]
      133 GETUPVAL                         R7 2
      134 DUPTABLE                         R8 K16 [{"keyName", "side", "Position"}]
      135 GETTABLEKS                       R9 R0 K22 ["downKeyName"]
      137 SETTABLEKS                       R9 R8 K14 ["keyName"]
      139 GETTABLEKS                       R9 R0 K1 ["side"]
      141 SETTABLEKS                       R9 R8 K1 ["side"]
      143 GETTABLEKS                       R11 R0 K15 ["Position"]
      145 GETIMPORT                        R12 K19 [UDim2.fromScale]
      147 LOADN                            R13 0
      148 GETUPVAL                         R14 1
      149 CALL                             R12 2 1
      150 ADD                              R10 R11 R12
      151 ADD                              R9 R10 R1
      152 SETTABLEKS                       R9 R8 K15 ["Position"]
      154 CALL                             R6 2 1
      155 JUMP                             ; [+1]
      156 LOADNIL                          R6
      157 SETTABLEKS                       R6 R5 K9 ["DownLabel"]
      159 GETTABLEKS                       R7 R0 K23 ["centerKeyName"]
      161 JUMPIFEQKNIL                     R7 ; [+29]
      163 GETUPVAL                         R6 0
      164 GETTABLEKS                       R6 R6 K2 ["createElement"]
      166 GETUPVAL                         R7 2
      167 DUPTABLE                         R8 K16 [{"keyName", "side", "Position"}]
      168 GETTABLEKS                       R9 R0 K23 ["centerKeyName"]
      170 SETTABLEKS                       R9 R8 K14 ["keyName"]
      172 GETTABLEKS                       R9 R0 K1 ["side"]
      174 SETTABLEKS                       R9 R8 K1 ["side"]
      176 GETTABLEKS                       R11 R0 K15 ["Position"]
      178 GETIMPORT                        R12 K25 [UDim2.new]
      180 LOADN                            R13 0
      181 LOADN                            R14 0
      182 LOADN                            R15 0
      183 LOADN                            R16 0
      184 CALL                             R12 4 1
      185 ADD                              R10 R11 R12
      186 ADD                              R9 R10 R1
      187 SETTABLEKS                       R9 R8 K15 ["Position"]
      189 CALL                             R6 2 1
      190 JUMP                             ; [+1]
      191 LOADNIL                          R6
      192 SETTABLEKS                       R6 R5 K10 ["CenterLabel"]
      194 GETUPVAL                         R6 0
      195 GETTABLEKS                       R6 R6 K2 ["createElement"]
      197 GETUPVAL                         R7 3
      198 DUPTABLE                         R8 K29 [{"arrowStart", "arrowDestination", "arrowBendPoint"}]
      199 GETTABLEKS                       R9 R0 K15 ["Position"]
      201 SETTABLEKS                       R9 R8 K26 ["arrowStart"]
      203 GETTABLEKS                       R9 R0 K27 ["arrowDestination"]
      205 SETTABLEKS                       R9 R8 K27 ["arrowDestination"]
      207 GETTABLEKS                       R9 R0 K28 ["arrowBendPoint"]
      209 SETTABLEKS                       R9 R8 K28 ["arrowBendPoint"]
      211 CALL                             R6 2 1
      212 SETTABLEKS                       R6 R5 K11 ["UpArrow"]
      214 CALL                             R2 3 -1
      215 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ControlsEmulator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K8 ["Parent"]
       20 GETTABLEKS                       R3 R3 K9 ["Arrow"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K8 ["Parent"]
       29 GETTABLEKS                       R4 R4 K10 ["MappingLabel"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K11 ["Src"]
       36 GETTABLEKS                       R5 R5 K12 ["Util"]
       38 GETTABLEKS                       R5 R5 K13 ["KeyNamesConstants"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K11 ["Src"]
       45 GETTABLEKS                       R6 R6 K12 ["Util"]
       47 GETTABLEKS                       R6 R6 K14 ["Constants"]
       49 CALL                             R5 1 1
       50 GETTABLEKS                       R6 R5 K15 ["MAPPING_LABELS_OFFSET_FROM_CENTER"]
       52 DUPCLOSURE                       R7 K16 [PROTO_1]
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R6
       55 CAPTURE                          VAL R3
       56 CAPTURE                          VAL R2
       57 GETTABLEKS                       R8 R1 K17 ["memo"]
       59 MOVE                             R9 R7
       60 CALL                             R8 1 -1
       61 RETURN                           R8 -1
