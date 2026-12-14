PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 NEWTABLE                         R4 0 0
        4 JUMPIFNOT                        R0 ; [+173]
        5 GETTABLEKS                       R5 R0 K0 ["Inputs"]
        7 JUMPIFNOT                        R5 ; [+170]
        8 GETTABLEKS                       R5 R0 K0 ["Inputs"]
       10 LOADNIL                          R6
       11 LOADNIL                          R7
       12 FORGPREP                         R5
       13 GETTABLEKS                       R10 R9 K1 ["InputName"]
       15 LOADB                            R11 1
       16 SETTABLE                         R11 R4 R10
       17 LOADNIL                          R10
       18 LOADNIL                          R11
       19 GETUPVAL                         R12 0
       20 CALL                             R12 0 1
       21 JUMPIFNOT                        R12 ; [+26]
       22 GETTABLEKS                       R12 R9 K2 ["DynamicPinIndex"]
       24 JUMPIFEQKNIL                     R12 ; [+23]
       26 GETTABLEKS                       R12 R1 K3 ["inputPinInputIds"]
       28 JUMPIFNOT                        R12 ; [+19]
       29 GETTABLEKS                       R12 R1 K4 ["inputConnectionsByInputId"]
       31 JUMPIFNOT                        R12 ; [+16]
       32 GETTABLEKS                       R14 R1 K3 ["inputPinInputIds"]
       34 GETTABLEKS                       R15 R9 K2 ["DynamicPinIndex"]
       36 GETTABLE                         R13 R14 R15
       37 ORK                              R12 R13 K5 []
       38 JUMPIFEQKNIL                     R12 ; [+5]
       40 GETTABLEKS                       R14 R1 K4 ["inputConnectionsByInputId"]
       42 GETTABLE                         R13 R14 R12
       43 JUMPIF                           R13 ; [+1]
       44 LOADNIL                          R13
       45 MOVE                             R10 R13
       46 MOVE                             R11 R12
       47 JUMP                             ; [+5]
       48 GETTABLEKS                       R12 R1 K6 ["inputPinToConnectionMap"]
       50 GETTABLEKS                       R13 R9 K1 ["InputName"]
       52 GETTABLE                         R10 R12 R13
       53 JUMPIFNOT                        R10 ; [+58]
       54 JUMPIFNOT                        R2 ; [+7]
       55 GETTABLEKS                       R13 R10 K7 ["outputNodeId"]
       57 JUMPIFNOT                        R13 ; [+4]
       58 GETTABLEKS                       R13 R10 K7 ["outputNodeId"]
       60 GETTABLE                         R12 R2 R13
       61 JUMP                             ; [+1]
       62 LOADNIL                          R12
       63 LOADB                            R13 0
       64 JUMPIFEQKNIL                     R12 ; [+10]
       66 GETTABLEKS                       R14 R12 K8 ["className"]
       68 GETUPVAL                         R15 1
       69 GETTABLEKS                       R15 R15 K9 ["PARAMETER_NODE_CLASSNAME"]
       71 JUMPIFEQ                         R14 R15 ; [+2]
       73 LOADB                            R13 0 +1
       74 LOADB                            R13 1
       75 DUPTABLE                         R16 K18 [{["key"], ["outputPinNodeId"], ["outputPinName"] = "Output", ["inputPinNodeId"], ["inputPinName"], ["inputPinInputId"], ["pinDataType"]}]
       76 LOADK                            R17 K19 ["Connection_%*"]
       77 GETTABLEKS                       R19 R10 K20 ["wireId"]
       79 NAMECALL                         R17 R17 K21 ["format"]
       81 CALL                             R17 2 1
       82 SETTABLEKS                       R17 R16 K10 ["key"]
       84 GETTABLEKS                       R17 R10 K7 ["outputNodeId"]
       86 SETTABLEKS                       R17 R16 K11 ["outputPinNodeId"]
       88 GETTABLEKS                       R17 R1 K22 ["id"]
       90 SETTABLEKS                       R17 R16 K14 ["inputPinNodeId"]
       92 GETTABLEKS                       R17 R9 K1 ["InputName"]
       94 SETTABLEKS                       R17 R16 K15 ["inputPinName"]
       96 SETTABLEKS                       R11 R16 K16 ["inputPinInputId"]
       98 JUMPIFNOT                        R13 ; [+2]
       99 LOADK                            R17 K23 ["Parameter"]
      100 JUMP                             ; [+3]
      101 GETUPVAL                         R17 1
      102 GETTABLEKS                       R17 R17 K24 ["DEFAULT_PIN_DATA_TYPE"]
      104 SETTABLEKS                       R17 R16 K17 ["pinDataType"]
      106 FASTCALL2                        TABLE_INSERT R3 R16 ; [+4]
      108 MOVE                             R15 R3
      109 GETIMPORT                        R14 K27 [table.insert]
      111 CALL                             R14 2 0
      112 GETTABLEKS                       R12 R9 K28 ["Properties"]
      114 JUMPIFNOT                        R12 ; [+61]
      115 GETTABLEKS                       R12 R9 K28 ["Properties"]
      117 LOADNIL                          R13
      118 LOADNIL                          R14
      119 FORGPREP                         R12
      120 GETTABLEKS                       R18 R1 K29 ["inputLabelPinToConnectionMap"]
      122 GETTABLEKS                       R19 R16 K30 ["Name"]
      124 GETTABLE                         R17 R18 R19
      125 MOVE                             R18 R17
      126 JUMPIFNOT                        R18 ; [+3]
      127 GETTABLEKS                       R19 R9 K1 ["InputName"]
      129 GETTABLE                         R18 R17 R19
      130 JUMPIFNOT                        R18 ; [+43]
      131 DUPTABLE                         R21 K32 [{["key"], ["outputPinNodeId"], ["outputPinName"], ["inputPinNodeId"], ["inputPinName"], ["inputPinDynamicIndex"], ["pinDataType"] = "Parameter"}]
      132 LOADK                            R22 K33 ["Connection_%*_inputProperty_%*"]
      133 GETTABLEKS                       R24 R18 K20 ["wireId"]
      135 GETTABLEKS                       R25 R16 K30 ["Name"]
      137 NAMECALL                         R22 R22 K21 ["format"]
      139 CALL                             R22 3 1
      140 SETTABLEKS                       R22 R21 K10 ["key"]
      142 GETTABLEKS                       R22 R18 K7 ["outputNodeId"]
      144 SETTABLEKS                       R22 R21 K11 ["outputPinNodeId"]
      146 GETUPVAL                         R23 2
      147 CALL                             R23 0 1
      148 JUMPIFNOT                        R23 ; [+4]
      149 GETTABLEKS                       R23 R18 K34 ["outputNodePinId"]
      151 ORK                              R22 R23 K13 ["Output"]
      152 JUMP                             ; [+1]
      153 LOADK                            R22 K13 ["Output"]
      154 SETTABLEKS                       R22 R21 K12 ["outputPinName"]
      156 GETTABLEKS                       R22 R1 K22 ["id"]
      158 SETTABLEKS                       R22 R21 K14 ["inputPinNodeId"]
      160 GETTABLEKS                       R22 R16 K30 ["Name"]
      162 SETTABLEKS                       R22 R21 K15 ["inputPinName"]
      164 GETTABLEKS                       R22 R9 K35 ["InputIndex"]
      166 SETTABLEKS                       R22 R21 K31 ["inputPinDynamicIndex"]
      168 FASTCALL2                        TABLE_INSERT R3 R21 ; [+4]
      170 MOVE                             R20 R3
      171 GETIMPORT                        R19 K27 [table.insert]
      173 CALL                             R19 2 0
      174 FORGLOOP                         R12 2 ; [-55]
      176 FORGLOOP                         R5 2 ; [-164]
      178 JUMPIFNOT                        R0 ; [+54]
      179 GETTABLEKS                       R5 R0 K28 ["Properties"]
      181 JUMPIFNOT                        R5 ; [+51]
      182 GETTABLEKS                       R5 R0 K28 ["Properties"]
      184 LOADNIL                          R6
      185 LOADNIL                          R7
      186 FORGPREP                         R5
      187 GETTABLEKS                       R10 R9 K30 ["Name"]
      189 LOADB                            R11 1
      190 SETTABLE                         R11 R4 R10
      191 GETTABLEKS                       R11 R1 K6 ["inputPinToConnectionMap"]
      193 GETTABLEKS                       R12 R9 K30 ["Name"]
      195 GETTABLE                         R10 R11 R12
      196 JUMPIFNOT                        R10 ; [+34]
      197 DUPTABLE                         R13 K36 [{["key"], ["outputPinNodeId"], ["outputPinName"], ["inputPinNodeId"], ["inputPinName"], ["pinDataType"] = "Parameter"}]
      198 LOADK                            R14 K37 ["Connection_%*_property_%*"]
      199 GETTABLEKS                       R16 R10 K20 ["wireId"]
      201 GETTABLEKS                       R17 R9 K30 ["Name"]
      203 NAMECALL                         R14 R14 K21 ["format"]
      205 CALL                             R14 3 1
      206 SETTABLEKS                       R14 R13 K10 ["key"]
      208 GETTABLEKS                       R14 R10 K7 ["outputNodeId"]
      210 SETTABLEKS                       R14 R13 K11 ["outputPinNodeId"]
      212 GETTABLEKS                       R15 R10 K34 ["outputNodePinId"]
      214 ORK                              R14 R15 K13 ["Output"]
      215 SETTABLEKS                       R14 R13 K12 ["outputPinName"]
      217 GETTABLEKS                       R14 R1 K22 ["id"]
      219 SETTABLEKS                       R14 R13 K14 ["inputPinNodeId"]
      221 GETTABLEKS                       R14 R9 K30 ["Name"]
      223 SETTABLEKS                       R14 R13 K15 ["inputPinName"]
      225 FASTCALL2                        TABLE_INSERT R3 R13 ; [+4]
      227 MOVE                             R12 R3
      228 GETIMPORT                        R11 K27 [table.insert]
      230 CALL                             R11 2 0
      231 FORGLOOP                         R5 2 ; [-45]
      233 GETTABLEKS                       R5 R1 K6 ["inputPinToConnectionMap"]
      235 LOADNIL                          R6
      236 LOADNIL                          R7
      237 FORGPREP                         R5
      238 JUMPIFEQKNIL                     R9 ; [+34]
      240 GETTABLE                         R10 R4 R8
      241 JUMPIF                           R10 ; [+31]
      242 DUPTABLE                         R12 K36 [{["key"], ["outputPinNodeId"], ["outputPinName"], ["inputPinNodeId"], ["inputPinName"], ["pinDataType"] = "Parameter"}]
      243 LOADK                            R13 K38 ["Connection_%*_unmapped_%*"]
      244 GETTABLEKS                       R15 R9 K20 ["wireId"]
      246 MOVE                             R16 R8
      247 NAMECALL                         R13 R13 K21 ["format"]
      249 CALL                             R13 3 1
      250 SETTABLEKS                       R13 R12 K10 ["key"]
      252 GETTABLEKS                       R13 R9 K7 ["outputNodeId"]
      254 SETTABLEKS                       R13 R12 K11 ["outputPinNodeId"]
      256 GETTABLEKS                       R14 R9 K34 ["outputNodePinId"]
      258 ORK                              R13 R14 K13 ["Output"]
      259 SETTABLEKS                       R13 R12 K12 ["outputPinName"]
      261 GETTABLEKS                       R13 R1 K22 ["id"]
      263 SETTABLEKS                       R13 R12 K14 ["inputPinNodeId"]
      265 SETTABLEKS                       R8 R12 K15 ["inputPinName"]
      267 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
      269 MOVE                             R11 R3
      270 GETIMPORT                        R10 K27 [table.insert]
      272 CALL                             R10 2 0
      273 FORGLOOP                         R5 2 ; [-36]
      275 RETURN                           R3 1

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
       28 GETTABLEKS                       R5 R5 K11 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K10 ["Flags"]
       35 GETTABLEKS                       R6 R6 K12 ["getFFlagAnimGraphUIInputIds"]
       37 CALL                             R5 1 1
       38 DUPCLOSURE                       R6 K13 [PROTO_0]
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R1
       41 CAPTURE                          VAL R4
       42 RETURN                           R6 1
