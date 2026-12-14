PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["visibleMenuState"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+6]
        5 GETIMPORT                        R1 K2 [warn]
        7 LOADK                            R2 K3 ["No insertNodeContext.visibleMenuState"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 FASTCALL1                        TYPE R0 ; [+3]
       11 MOVE                             R2 R0
       12 GETIMPORT                        R1 K5 [type]
       14 CALL                             R1 1 1
       15 JUMPIFNOTEQKS                    R1 K6 ["string"] ; [+24]
       17 GETUPVAL                         R1 1
       18 MOVE                             R2 R0
       19 CALL                             R1 1 1
       20 JUMPIFNOT                        R1 ; [+19]
       21 GETUPVAL                         R1 2
       22 GETTABLEKS                       R1 R1 K7 ["createParameter"]
       24 DUPTABLE                         R2 K13 [{["parameterType"], ["parameterClass"], ["parameterName"] = "", ["pinPosition"]}]
       25 SETTABLEKS                       R0 R2 K8 ["parameterType"]
       27 SETTABLEKS                       R0 R2 K9 ["parameterClass"]
       29 GETUPVAL                         R3 0
       30 GETTABLEKS                       R3 R3 K0 ["visibleMenuState"]
       32 GETTABLEKS                       R3 R3 K14 ["targetPinPosition"]
       34 SETTABLEKS                       R3 R2 K12 ["pinPosition"]
       36 CALL                             R1 1 0
       37 GETUPVAL                         R1 3
       38 CALL                             R1 0 0
       39 RETURN                           R0 0
       40 GETUPVAL                         R1 4
       41 GETTABLEKS                       R1 R1 K15 ["PARAMETER_NODE_CLASSNAME"]
       43 JUMPIFEQ                         R0 R1 ; [+9]
       45 GETUPVAL                         R1 5
       46 CALL                             R1 0 1
       47 JUMPIFNOT                        R1 ; [+135]
       48 GETUPVAL                         R1 4
       49 GETTABLEKS                       R1 R1 K16 ["EXPRESSION_NODE_CLASSNAME"]
       51 JUMPIFNOTEQ                      R0 R1 ; [+131]
       53 GETUPVAL                         R1 0
       54 GETTABLEKS                       R1 R1 K0 ["visibleMenuState"]
       56 GETTABLEKS                       R1 R1 K17 ["sourcePinInfo"]
       58 GETUPVAL                         R2 5
       59 CALL                             R2 0 1
       60 JUMPIFNOT                        R2 ; [+36]
       61 GETUPVAL                         R2 4
       62 GETTABLEKS                       R2 R2 K16 ["EXPRESSION_NODE_CLASSNAME"]
       64 JUMPIFNOTEQ                      R0 R2 ; [+32]
       66 JUMPIFEQKNIL                     R1 ; [+5]
       68 GETTABLEKS                       R2 R1 K18 ["sourcePinDataType"]
       70 JUMPIFEQKS                       R2 K19 ["Parameter"] ; [+26]
       72 GETUPVAL                         R2 2
       73 GETTABLEKS                       R2 R2 K7 ["createParameter"]
       75 DUPTABLE                         R3 K13 [{["parameterType"], ["parameterClass"], ["parameterName"] = "", ["pinPosition"]}]
       76 GETUPVAL                         R4 4
       77 GETTABLEKS                       R4 R4 K16 ["EXPRESSION_NODE_CLASSNAME"]
       79 SETTABLEKS                       R4 R3 K8 ["parameterType"]
       81 GETUPVAL                         R4 4
       82 GETTABLEKS                       R4 R4 K16 ["EXPRESSION_NODE_CLASSNAME"]
       84 SETTABLEKS                       R4 R3 K9 ["parameterClass"]
       86 GETUPVAL                         R4 0
       87 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
       89 GETTABLEKS                       R4 R4 K14 ["targetPinPosition"]
       91 SETTABLEKS                       R4 R3 K12 ["pinPosition"]
       93 CALL                             R2 1 0
       94 GETUPVAL                         R2 3
       95 CALL                             R2 0 0
       96 RETURN                           R0 0
       97 GETUPVAL                         R4 0
       98 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
      100 GETTABLEKS                       R4 R4 K17 ["sourcePinInfo"]
      102 JUMPIFNOTEQKNIL                  R4 ; [+2]
      104 LOADB                            R3 0 +1
      105 LOADB                            R3 1
      106 FASTCALL2K                       ASSERT R3 K20 ; [+4]
      108 LOADK                            R4 K20 ["Expected sourcePinInfo"]
      109 GETIMPORT                        R2 K22 [assert]
      111 CALL                             R2 2 0
      112 GETUPVAL                         R2 5
      113 CALL                             R2 0 1
      114 JUMPIFNOT                        R2 ; [+15]
      115 FASTCALL1                        TYPE R0 ; [+3]
      116 MOVE                             R5 R0
      117 GETIMPORT                        R4 K5 [type]
      119 CALL                             R4 1 1
      120 JUMPIFEQKS                       R4 K6 ["string"] ; [+2]
      122 LOADB                            R3 0 +1
      123 LOADB                            R3 1
      124 FASTCALL2K                       ASSERT R3 K23 ; [+4]
      126 LOADK                            R4 K23 ["id for parameter type nodes should be a string"]
      127 GETIMPORT                        R2 K22 [assert]
      129 CALL                             R2 2 0
      130 GETUPVAL                         R2 2
      131 GETTABLEKS                       R2 R2 K24 ["createConnectedParameterAsync"]
      133 DUPTABLE                         R3 K26 [{"sourcePinInfo", "pinPosition", "parameterName", "existingValue", "parameterClass"}]
      134 GETUPVAL                         R4 0
      135 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
      137 GETTABLEKS                       R4 R4 K17 ["sourcePinInfo"]
      139 SETTABLEKS                       R4 R3 K17 ["sourcePinInfo"]
      141 GETUPVAL                         R4 0
      142 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
      144 GETTABLEKS                       R4 R4 K14 ["targetPinPosition"]
      146 SETTABLEKS                       R4 R3 K12 ["pinPosition"]
      148 GETUPVAL                         R4 0
      149 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
      151 GETTABLEKS                       R4 R4 K17 ["sourcePinInfo"]
      153 GETTABLEKS                       R4 R4 K27 ["sourcePinName"]
      155 SETTABLEKS                       R4 R3 K10 ["parameterName"]
      157 GETUPVAL                         R4 0
      158 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
      160 GETTABLEKS                       R4 R4 K17 ["sourcePinInfo"]
      162 GETTABLEKS                       R4 R4 K28 ["sourcePinValue"]
      164 SETTABLEKS                       R4 R3 K25 ["existingValue"]
      166 GETUPVAL                         R5 5
      167 CALL                             R5 0 1
      168 JUMPIFNOT                        R5 ; [+9]
      169 FASTCALL1                        TYPE R0 ; [+3]
      170 MOVE                             R6 R0
      171 GETIMPORT                        R5 K5 [type]
      173 CALL                             R5 1 1
      174 JUMPIFNOTEQKS                    R5 K6 ["string"] ; [+3]
      176 MOVE                             R4 R0
      177 JUMP                             ; [+1]
      178 LOADNIL                          R4
      179 SETTABLEKS                       R4 R3 K9 ["parameterClass"]
      181 CALL                             R2 1 0
      182 JUMP                             ; [+27]
      183 FASTCALL1                        TYPE R0 ; [+3]
      184 MOVE                             R2 R0
      185 GETIMPORT                        R1 K5 [type]
      187 CALL                             R1 1 1
      188 JUMPIFNOTEQKS                    R1 K29 ["number"] ; [+6]
      190 GETIMPORT                        R1 K31 [error]
      192 LOADK                            R2 K32 ["Unexpected node ID type of number"]
      193 CALL                             R1 1 0
      194 JUMP                             ; [+15]
      195 GETUPVAL                         R1 2
      196 GETTABLEKS                       R1 R1 K33 ["createNode"]
      198 MOVE                             R2 R0
      199 GETUPVAL                         R3 0
      200 GETTABLEKS                       R3 R3 K0 ["visibleMenuState"]
      202 GETTABLEKS                       R3 R3 K14 ["targetPinPosition"]
      204 GETUPVAL                         R4 0
      205 GETTABLEKS                       R4 R4 K0 ["visibleMenuState"]
      207 GETTABLEKS                       R4 R4 K17 ["sourcePinInfo"]
      209 CALL                             R1 3 0
      210 GETUPVAL                         R1 3
      211 CALL                             R1 0 0
      212 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K2 ["useEventCallback"]
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U4
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          UPVAL U6
       24 CALL                             R3 1 -1
       25 RETURN                           R3 -1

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
       16 GETTABLEKS                       R3 R3 K8 ["GraphContext"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K7 ["Components"]
       23 GETTABLEKS                       R4 R4 K9 ["InsertNodeContext"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K10 ["Parent"]
       30 GETTABLEKS                       R5 R5 K11 ["React"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K10 ["Parent"]
       37 GETTABLEKS                       R6 R6 K12 ["ReactUtils"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K13 ["Flags"]
       44 GETTABLEKS                       R7 R7 K14 ["getFFlagAnimGraphUIEnableExpressionNodes"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K15 ["Util"]
       51 GETTABLEKS                       R8 R8 K16 ["isMultiOutputValueNodeClass"]
       53 CALL                             R7 1 1
       54 DUPCLOSURE                       R8 K17 [PROTO_1]
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R6
       62 RETURN                           R8 1
