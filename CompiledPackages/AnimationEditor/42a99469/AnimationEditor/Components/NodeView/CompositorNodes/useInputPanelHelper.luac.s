PROTO_0:
        0 GETUPVAL                         R6 0
        1 CALL                             R6 0 1
        2 JUMPIFNOT                        R6 ; [+17]
        3 GETUPVAL                         R6 1
        4 GETTABLEKS                       R6 R6 K0 ["NodePropertyOverrideContext"]
        6 GETTABLEKS                       R6 R6 K1 ["getNodeOverride"]
        8 GETTABLEKS                       R7 R1 K2 ["nodeOverrides"]
       10 MOVE                             R8 R2
       11 MOVE                             R9 R3
       12 MOVE                             R10 R4
       13 CALL                             R6 4 1
       14 JUMPIFNOT                        R6 ; [+3]
       15 GETTABLEKS                       R7 R6 K3 ["value"]
       17 RETURN                           R7 1
       18 LOADNIL                          R7
       19 RETURN                           R7 1
       20 GETTABLEKS                       R7 R0 K4 ["parameterOverrides"]
       22 GETTABLE                         R6 R7 R5
       23 RETURN                           R6 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+35]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["GraphPayload"]
        7 JUMPIFNOT                        R0 ; [+31]
        8 GETUPVAL                         R0 3
        9 GETTABLEKS                       R0 R0 K1 ["nodeLibrary"]
       11 LOADNIL                          R1
       12 LOADNIL                          R2
       13 FORGPREP                         R0
       14 MOVE                             R5 R4
       15 LOADNIL                          R6
       16 LOADNIL                          R7
       17 FORGPREP                         R5
       18 GETTABLEKS                       R10 R9 K2 ["id"]
       20 GETUPVAL                         R11 2
       21 GETTABLEKS                       R11 R11 K0 ["GraphPayload"]
       23 GETTABLEKS                       R11 R11 K3 ["nodeType"]
       25 JUMPIFNOTEQ                      R10 R11 ; [+9]
       27 GETTABLEKS                       R10 R9 K4 ["definition"]
       29 GETTABLEKS                       R10 R10 K5 ["Inputs"]
       31 JUMPIF                           R10 ; [+2]
       32 NEWTABLE                         R10 0 0
       34 RETURN                           R10 1
       35 FORGLOOP                         R5 2 ; [-18]
       37 FORGLOOP                         R0 2 ; [-24]
       39 NEWTABLE                         R0 0 0
       41 RETURN                           R0 1

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIFNOT                        R1 ; [+23]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["GraphPayload"]
        7 JUMPIFNOT                        R1 ; [+19]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K0 ["GraphPayload"]
       11 GETTABLEKS                       R1 R1 K1 ["inputLabelPinToConnectionMap"]
       13 LOADNIL                          R2
       14 LOADNIL                          R3
       15 FORGPREP                         R1
       16 MOVE                             R6 R5
       17 LOADNIL                          R7
       18 LOADNIL                          R8
       19 FORGPREP                         R6
       20 GETTABLEKS                       R11 R10 K2 ["wireId"]
       22 SETTABLE                         R10 R0 R11
       23 FORGLOOP                         R6 2 ; [-4]
       25 FORGLOOP                         R1 2 ; [-10]
       27 RETURN                           R0 1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIFNOT                        R1 ; [+16]
        4 GETUPVAL                         R1 1
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETUPVAL                         R6 2
        9 GETTABLEKS                       R6 R6 K0 ["isFixedInput"]
       11 MOVE                             R7 R5
       12 CALL                             R6 1 1
       13 JUMPIFNOT                        R6 ; [+4]
       14 GETTABLEKS                       R6 R5 K1 ["InputName"]
       16 LOADB                            R7 1
       17 SETTABLE                         R7 R0 R6
       18 FORGLOOP                         R1 2 ; [-11]
       20 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["GraphPayload"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+4]
        5 NEWTABLE                         R0 0 0
        7 RETURN                           R0 1
        8 NEWTABLE                         R0 0 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K0 ["GraphPayload"]
       13 GETTABLEKS                       R1 R1 K1 ["inputPinInputIds"]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K0 ["GraphPayload"]
       18 GETTABLEKS                       R2 R2 K2 ["inputPinIds"]
       20 LOADNIL                          R3
       21 LOADNIL                          R4
       22 FORGPREP                         R2
       23 GETUPVAL                         R7 1
       24 JUMPIFNOT                        R7 ; [+3]
       25 GETUPVAL                         R8 2
       26 GETTABLE                         R7 R8 R6
       27 JUMPIF                           R7 ; [+289]
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K0 ["GraphPayload"]
       31 JUMPIFNOT                        R7 ; [+6]
       32 GETUPVAL                         R8 0
       33 GETTABLEKS                       R8 R8 K0 ["GraphPayload"]
       35 GETTABLEKS                       R8 R8 K3 ["inputPinToConnectionMap"]
       37 GETTABLE                         R7 R8 R6
       38 NEWTABLE                         R8 1 0
       40 GETUPVAL                         R9 0
       41 GETTABLEKS                       R9 R9 K4 ["Default"]
       43 LOADNIL                          R10
       44 LOADNIL                          R11
       45 FORGPREP                         R9
       46 LOADNIL                          R14
       47 JUMPIFNOT                        R7 ; [+4]
       48 GETTABLEKS                       R16 R7 K5 ["properties"]
       50 GETTABLE                         R15 R16 R12
       51 JUMP                             ; [+1]
       52 LOADNIL                          R15
       53 JUMPIFEQKNIL                     R15 ; [+58]
       55 FASTCALL1                        TYPE R15 ; [+3]
       56 MOVE                             R18 R15
       57 GETIMPORT                        R17 K7 [type]
       59 CALL                             R17 1 1
       60 JUMPIFNOTEQKS                    R17 K8 ["string"] ; [+7]
       62 GETUPVAL                         R16 3
       63 GETTABLEKS                       R16 R16 K9 ["matchParameterBinding"]
       65 MOVE                             R17 R15
       66 CALL                             R16 1 1
       67 JUMP                             ; [+1]
       68 LOADNIL                          R16
       69 JUMPIFNOT                        R16 ; [+5]
       70 GETUPVAL                         R17 4
       71 GETTABLEKS                       R17 R17 K10 ["animationParameters"]
       73 GETTABLE                         R14 R17 R16
       74 JUMP                             ; [+1]
       75 MOVE                             R14 R15
       76 GETUPVAL                         R17 5
       77 JUMPIFNOT                        R17 ; [+34]
       78 JUMPIFNOT                        R16 ; [+33]
       79 GETUPVAL                         R18 6
       80 GETUPVAL                         R19 7
       81 GETUPVAL                         R20 0
       82 GETTABLEKS                       R20 R20 K0 ["GraphPayload"]
       84 GETTABLEKS                       R20 R20 K11 ["id"]
       86 GETUPVAL                         R21 8
       87 CALL                             R21 0 1
       88 JUMPIFNOT                        R21 ; [+17]
       89 GETUPVAL                         R21 9
       90 GETTABLEKS                       R21 R21 K12 ["NodePropertyOverrideContext"]
       92 GETTABLEKS                       R21 R21 K13 ["getNodeOverride"]
       94 GETTABLEKS                       R22 R19 K14 ["nodeOverrides"]
       96 MOVE                             R23 R20
       97 MOVE                             R24 R12
       98 MOVE                             R25 R6
       99 CALL                             R21 4 1
      100 JUMPIFNOT                        R21 ; [+3]
      101 GETTABLEKS                       R17 R21 K15 ["value"]
      103 JUMP                             ; [+5]
      104 LOADNIL                          R17
      105 JUMP                             ; [+3]
      106 GETTABLEKS                       R21 R18 K16 ["parameterOverrides"]
      108 GETTABLE                         R17 R21 R16
      109 JUMPIFEQKNIL                     R17 ; [+2]
      111 MOVE                             R14 R17
      112 JUMPIFEQKNIL                     R14 ; [+3]
      114 SETTABLE                         R14 R8 R12
      115 JUMP                             ; [+1]
      116 SETTABLE                         R13 R8 R12
      117 FORGLOOP                         R9 2 ; [-72]
      119 GETUPVAL                         R9 10
      120 JUMPIFNOT                        R9 ; [+107]
      121 GETUPVAL                         R9 11
      122 LOADNIL                          R10
      123 LOADNIL                          R11
      124 FORGPREP                         R9
      125 LOADNIL                          R14
      126 GETUPVAL                         R15 1
      127 JUMPIFNOT                        R15 ; [+7]
      128 GETUPVAL                         R15 9
      129 GETTABLEKS                       R15 R15 K17 ["isFixedInput"]
      131 MOVE                             R16 R13
      132 CALL                             R15 1 1
      133 MOVE                             R14 R15
      134 JUMP                             ; [+11]
      135 GETTABLEKS                       R15 R13 K18 ["InputFlags"]
      137 GETUPVAL                         R16 9
      138 GETTABLEKS                       R16 R16 K19 ["INPUT_FLAGS"]
      140 GETTABLEKS                       R16 R16 K20 ["Dynamic"]
      142 JUMPIFNOTEQ                      R15 R16 ; [+2]
      144 LOADB                            R14 0 +1
      145 LOADB                            R14 1
      146 JUMPIFNOT                        R14 ; [+4]
      147 GETTABLEKS                       R15 R13 K21 ["InputName"]
      149 JUMPIFNOTEQ                      R15 R6 ; [+76]
      151 GETTABLEKS                       R15 R13 K22 ["Properties"]
      153 JUMPIF                           R15 ; [+2]
      154 NEWTABLE                         R15 0 0
      156 MOVE                             R16 R15
      157 LOADNIL                          R17
      158 LOADNIL                          R18
      159 FORGPREP                         R16
      160 GETUPVAL                         R22 0
      161 GETTABLEKS                       R22 R22 K0 ["GraphPayload"]
      163 GETTABLEKS                       R22 R22 K23 ["inputLabelPinToConnectionMap"]
      165 GETTABLEKS                       R23 R20 K24 ["Name"]
      167 GETTABLE                         R21 R22 R23
      168 JUMPIFNOT                        R21 ; [+2]
      169 GETTABLE                         R22 R21 R6
      170 JUMP                             ; [+1]
      171 LOADNIL                          R22
      172 JUMPIFNOT                        R22 ; [+51]
      173 GETTABLEKS                       R23 R22 K25 ["isValueNodeConnection"]
      175 JUMPIFNOT                        R23 ; [+48]
      176 GETTABLEKS                       R23 R20 K26 ["Type"]
      178 JUMPIF                           R23 ; [+12]
      179 GETIMPORT                        R23 K28 [string.gsub]
      181 GETTABLEKS                       R25 R20 K29 ["Value"]
      183 FASTCALL1                        TYPEOF R25 ; [+2]
      184 GETIMPORT                        R24 K31 [typeof]
      186 CALL                             R24 1 1
      187 LOADK                            R25 K32 ["^%l"]
      188 GETIMPORT                        R26 K34 [string.upper]
      190 CALL                             R23 3 1
      191 GETUPVAL                         R24 9
      192 GETTABLEKS                       R24 R24 K35 ["castPropertyValue"]
      194 GETUPVAL                         R26 12
      195 GETTABLEKS                       R27 R22 K36 ["wireId"]
      197 GETTABLE                         R25 R26 R27
      198 MOVE                             R26 R23
      199 CALL                             R24 2 1
      200 JUMPIFNOTEQKNIL                  R24 ; [+10]
      202 GETUPVAL                         R25 9
      203 GETTABLEKS                       R25 R25 K35 ["castPropertyValue"]
      205 GETTABLEKS                       R27 R20 K24 ["Name"]
      207 GETTABLE                         R26 R8 R27
      208 MOVE                             R27 R23
      209 CALL                             R25 2 1
      210 MOVE                             R24 R25
      211 JUMPIFNOTEQKNIL                  R24 ; [+9]
      213 GETUPVAL                         R25 9
      214 GETTABLEKS                       R25 R25 K35 ["castPropertyValue"]
      216 GETTABLEKS                       R26 R20 K29 ["Value"]
      218 MOVE                             R27 R23
      219 CALL                             R25 2 1
      220 MOVE                             R24 R25
      221 GETTABLEKS                       R25 R20 K24 ["Name"]
      223 SETTABLE                         R24 R8 R25
      224 FORGLOOP                         R16 2 ; [-65]
      226 FORGLOOP                         R9 2 ; [-102]
      228 GETUPVAL                         R9 0
      229 GETTABLEKS                       R9 R9 K37 ["TransitionFields"]
      231 JUMPIFEQKNIL                     R9 ; [+32]
      233 GETUPVAL                         R9 0
      234 GETTABLEKS                       R9 R9 K37 ["TransitionFields"]
      236 LOADNIL                          R10
      237 LOADNIL                          R11
      238 FORGPREP                         R9
      239 GETUPVAL                         R15 13
      240 GETTABLEKS                       R15 R15 K38 ["TRANSITION_OVERRIDE_PREFIX"]
      242 MOVE                             R16 R13
      243 CONCAT                           R14 R15 R16
      244 JUMPIFNOT                        R7 ; [+4]
      245 GETTABLEKS                       R16 R7 K5 ["properties"]
      247 GETTABLE                         R15 R16 R14
      248 JUMP                             ; [+1]
      249 LOADNIL                          R15
      250 JUMPIFEQKNIL                     R15 ; [+11]
      252 GETTABLEKS                       R16 R8 K39 ["Transition"]
      254 JUMPIF                           R16 ; [+2]
      255 NEWTABLE                         R16 0 0
      257 SETTABLEKS                       R16 R8 K39 ["Transition"]
      259 GETTABLEKS                       R16 R8 K39 ["Transition"]
      261 SETTABLE                         R15 R16 R13
      262 FORGLOOP                         R9 2 ; [-24]
      264 JUMPIFNOT                        R7 ; [+3]
      265 GETTABLEKS                       R9 R7 K40 ["outputNodeId"]
      267 JUMPIF                           R9 ; [+1]
      268 LOADNIL                          R9
      269 JUMPIFNOT                        R9 ; [+5]
      270 GETUPVAL                         R11 14
      271 JUMPIFNOT                        R11 ; [+3]
      272 GETUPVAL                         R11 14
      273 GETTABLE                         R10 R11 R9
      274 JUMP                             ; [+1]
      275 LOADNIL                          R10
      276 DUPTABLE                         R11 K44 [{"Name", "InputId", "ConnectedNodeId", "ConnectedNodeName", "Value"}]
      277 SETTABLEKS                       R6 R11 K24 ["Name"]
      279 JUMPIFNOT                        R1 ; [+3]
      280 GETTABLE                         R13 R1 R5
      281 ORK                              R12 R13 K45 []
      282 JUMP                             ; [+1]
      283 LOADNIL                          R12
      284 SETTABLEKS                       R12 R11 K41 ["InputId"]
      286 SETTABLEKS                       R9 R11 K42 ["ConnectedNodeId"]
      288 JUMPIFNOT                        R10 ; [+10]
      289 GETUPVAL                         R12 15
      290 GETTABLEKS                       R12 R12 K46 ["getDisplayName"]
      292 GETTABLEKS                       R13 R10 K47 ["name"]
      294 JUMPIF                           R13 ; [+2]
      295 GETTABLEKS                       R13 R10 K48 ["className"]
      297 CALL                             R12 1 1
      298 JUMP                             ; [+3]
      299 GETUPVAL                         R12 16
      300 GETTABLEKS                       R12 R12 K49 ["DISCONNECTED_INPUT"]
      302 SETTABLEKS                       R12 R11 K43 ["ConnectedNodeName"]
      304 SETTABLEKS                       R8 R11 K29 ["Value"]
      306 GETUPVAL                         R12 1
      307 JUMPIFNOT                        R12 ; [+2]
      308 SETTABLEKS                       R5 R11 K50 ["PinIndex"]
      310 FASTCALL2                        TABLE_INSERT R0 R11 ; [+5]
      312 MOVE                             R13 R0
      313 MOVE                             R14 R11
      314 GETIMPORT                        R12 K53 [table.insert]
      316 CALL                             R12 2 0
      317 FORGLOOP                         R2 2 ; [-295]
      319 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 1
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R1 R2 R0
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R2 R1 K0 ["PinIndex"]
        8 RETURN                           R2 1
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GraphPayload"]
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 JUMPIF                           R3 ; [+2]
        8 MOVE                             R2 R0
        9 JUMP                             ; [+7]
       10 GETUPVAL                         R4 2
       11 GETTABLE                         R3 R4 R0
       12 JUMPIFNOT                        R3 ; [+3]
       13 GETTABLEKS                       R2 R3 K1 ["PinIndex"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 JUMPIFNOTEQKNIL                  R2 ; [+2]
       19 RETURN                           R0 0
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K0 ["GraphPayload"]
       23 GETTABLEKS                       R4 R4 K2 ["inputPinIds"]
       25 GETTABLE                         R3 R4 R2
       26 JUMPIF                           R3 ; [+1]
       27 RETURN                           R0 0
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       31 GETTABLEKS                       R5 R5 K3 ["inputPinToConnectionMap"]
       33 GETTABLE                         R4 R5 R3
       34 JUMPIF                           R4 ; [+1]
       35 RETURN                           R0 0
       36 NEWTABLE                         R5 0 0
       38 GETUPVAL                         R6 0
       39 GETTABLEKS                       R6 R6 K4 ["Default"]
       41 LOADNIL                          R7
       42 LOADNIL                          R8
       43 FORGPREP                         R6
       44 GETUPVAL                         R11 3
       45 JUMPIFNOT                        R11 ; [+14]
       46 GETUPVAL                         R12 0
       47 GETTABLEKS                       R12 R12 K0 ["GraphPayload"]
       49 GETTABLEKS                       R12 R12 K5 ["inputLabelPinToConnectionMap"]
       51 GETTABLE                         R11 R12 R9
       52 JUMPIFNOT                        R11 ; [+2]
       53 GETTABLE                         R12 R11 R3
       54 JUMP                             ; [+1]
       55 LOADNIL                          R12
       56 JUMPIFNOT                        R12 ; [+3]
       57 GETTABLEKS                       R13 R12 K6 ["isValueNodeConnection"]
       59 JUMPIF                           R13 ; [+47]
       60 GETUPVAL                         R11 4
       61 JUMPIFNOT                        R11 ; [+17]
       62 GETTABLEKS                       R12 R4 K7 ["properties"]
       64 GETTABLE                         R11 R12 R9
       65 FASTCALL1                        TYPE R11 ; [+3]
       66 MOVE                             R13 R11
       67 GETIMPORT                        R12 K9 [type]
       69 CALL                             R12 1 1
       70 JUMPIFNOTEQKS                    R12 K10 ["string"] ; [+8]
       72 GETUPVAL                         R12 5
       73 GETTABLEKS                       R12 R12 K11 ["matchParameterBinding"]
       75 MOVE                             R13 R11
       76 CALL                             R12 1 1
       77 JUMPIFNOTEQKNIL                  R12 ; [+29]
       79 GETTABLE                         R11 R1 R9
       80 GETTABLEKS                       R13 R4 K7 ["properties"]
       82 GETTABLE                         R12 R13 R9
       83 JUMPIFEQ                         R12 R11 ; [+23]
       85 GETUPVAL                         R12 6
       86 CALL                             R12 0 1
       87 JUMPIFNOT                        R12 ; [+12]
       88 DUPTABLE                         R14 K14 [{"propertyName", "value"}]
       89 SETTABLEKS                       R9 R14 K12 ["propertyName"]
       91 SETTABLEKS                       R11 R14 K13 ["value"]
       93 FASTCALL2                        TABLE_INSERT R5 R14 ; [+4]
       95 MOVE                             R13 R5
       96 GETIMPORT                        R12 K17 [table.insert]
       98 CALL                             R12 2 0
       99 JUMP                             ; [+7]
      100 GETUPVAL                         R12 7
      101 GETTABLEKS                       R12 R12 K18 ["setInputPinNodeProperty"]
      103 MOVE                             R13 R4
      104 MOVE                             R14 R9
      105 MOVE                             R15 R11
      106 CALL                             R12 3 0
      107 FORGLOOP                         R6 2 ; [-64]
      109 GETTABLEKS                       R6 R1 K19 ["Transition"]
      111 JUMPIFEQKNIL                     R6 ; [+41]
      113 MOVE                             R7 R6
      114 LOADNIL                          R8
      115 LOADNIL                          R9
      116 FORGPREP                         R7
      117 GETUPVAL                         R13 8
      118 GETTABLEKS                       R13 R13 K20 ["TRANSITION_OVERRIDE_PREFIX"]
      120 MOVE                             R14 R10
      121 CONCAT                           R12 R13 R14
      122 GETTABLE                         R13 R6 R10
      123 GETTABLEKS                       R15 R4 K7 ["properties"]
      125 GETTABLE                         R14 R15 R12
      126 JUMPIFEQ                         R14 R13 ; [+23]
      128 GETUPVAL                         R14 6
      129 CALL                             R14 0 1
      130 JUMPIFNOT                        R14 ; [+12]
      131 DUPTABLE                         R16 K14 [{"propertyName", "value"}]
      132 SETTABLEKS                       R12 R16 K12 ["propertyName"]
      134 SETTABLEKS                       R13 R16 K13 ["value"]
      136 FASTCALL2                        TABLE_INSERT R5 R16 ; [+4]
      138 MOVE                             R15 R5
      139 GETIMPORT                        R14 K17 [table.insert]
      141 CALL                             R14 2 0
      142 JUMP                             ; [+7]
      143 GETUPVAL                         R14 7
      144 GETTABLEKS                       R14 R14 K18 ["setInputPinNodeProperty"]
      146 MOVE                             R15 R4
      147 MOVE                             R16 R12
      148 MOVE                             R17 R13
      149 CALL                             R14 3 0
      150 FORGLOOP                         R7 2 ; [-34]
      152 JUMP                             ; [+38]
      153 GETUPVAL                         R7 0
      154 GETTABLEKS                       R7 R7 K21 ["TransitionFields"]
      156 JUMPIFEQKNIL                     R7 ; [+34]
      158 GETUPVAL                         R7 0
      159 GETTABLEKS                       R7 R7 K21 ["TransitionFields"]
      161 LOADNIL                          R8
      162 LOADNIL                          R9
      163 FORGPREP                         R7
      164 GETUPVAL                         R13 8
      165 GETTABLEKS                       R13 R13 K20 ["TRANSITION_OVERRIDE_PREFIX"]
      167 MOVE                             R14 R11
      168 CONCAT                           R12 R13 R14
      169 GETUPVAL                         R13 6
      170 CALL                             R13 0 1
      171 JUMPIFNOT                        R13 ; [+10]
      172 DUPTABLE                         R15 K23 [{["propertyName"], ["value"] = }]
      173 SETTABLEKS                       R12 R15 K12 ["propertyName"]
      175 FASTCALL2                        TABLE_INSERT R5 R15 ; [+4]
      177 MOVE                             R14 R5
      178 GETIMPORT                        R13 K17 [table.insert]
      180 CALL                             R13 2 0
      181 JUMP                             ; [+7]
      182 GETUPVAL                         R13 7
      183 GETTABLEKS                       R13 R13 K18 ["setInputPinNodeProperty"]
      185 MOVE                             R14 R4
      186 MOVE                             R15 R12
      187 LOADNIL                          R16
      188 CALL                             R13 3 0
      189 FORGLOOP                         R7 2 ; [-26]
      191 GETUPVAL                         R7 6
      192 CALL                             R7 0 1
      193 JUMPIFNOT                        R7 ; [+14]
      194 GETUPVAL                         R7 7
      195 GETTABLEKS                       R7 R7 K24 ["setInputPinNodeProperties"]
      197 JUMPIFNOT                        R7 ; [+10]
      198 LENGTH                           R7 R5
      199 LOADN                            R8 0
      200 JUMPIFNOTLT                      R8 R7 ; [+7]
      202 GETUPVAL                         R7 7
      203 GETTABLEKS                       R7 R7 K24 ["setInputPinNodeProperties"]
      205 MOVE                             R8 R4
      206 MOVE                             R9 R5
      207 CALL                             R7 2 0
      208 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["GraphPayload"]
        3 JUMPIFNOTEQKNIL                  R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 1
        7 JUMPIF                           R2 ; [+2]
        8 MOVE                             R1 R0
        9 JUMP                             ; [+7]
       10 GETUPVAL                         R3 2
       11 GETTABLE                         R2 R3 R0
       12 JUMPIFNOT                        R2 ; [+3]
       13 GETTABLEKS                       R1 R2 K1 ["PinIndex"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R1
       17 JUMPIFNOTEQKNIL                  R1 ; [+2]
       19 RETURN                           R0 0
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K0 ["GraphPayload"]
       23 GETTABLEKS                       R3 R3 K2 ["inputPinIds"]
       25 GETTABLE                         R2 R3 R1
       26 JUMPIF                           R2 ; [+1]
       27 RETURN                           R0 0
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K0 ["GraphPayload"]
       31 GETTABLEKS                       R4 R4 K3 ["inputPinInputIds"]
       33 JUMPIFNOT                        R4 ; [+8]
       34 GETUPVAL                         R5 0
       35 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       37 GETTABLEKS                       R5 R5 K3 ["inputPinInputIds"]
       39 GETTABLE                         R4 R5 R1
       40 ORK                              R3 R4 K4 []
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 GETUPVAL                         R5 0
       44 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       46 GETTABLEKS                       R5 R5 K5 ["inputPinToConnectionMap"]
       48 GETTABLE                         R4 R5 R2
       49 JUMPIF                           R4 ; [+14]
       50 JUMPIFNOT                        R3 ; [+12]
       51 GETUPVAL                         R5 3
       52 GETTABLEKS                       R5 R5 K6 ["deleteNodeInput"]
       54 GETUPVAL                         R6 0
       55 GETTABLEKS                       R6 R6 K0 ["GraphPayload"]
       57 GETTABLEKS                       R6 R6 K7 ["id"]
       59 MOVE                             R7 R2
       60 LOADNIL                          R8
       61 MOVE                             R9 R3
       62 CALL                             R5 4 0
       63 RETURN                           R0 0
       64 GETUPVAL                         R5 3
       65 GETTABLEKS                       R5 R5 K6 ["deleteNodeInput"]
       67 GETTABLEKS                       R6 R4 K8 ["inputNodeId"]
       69 MOVE                             R7 R2
       70 LOADNIL                          R8
       71 MOVE                             R9 R3
       72 CALL                             R5 4 0
       73 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GraphPayload"]
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 JUMPIF                           R3 ; [+2]
        8 MOVE                             R2 R0
        9 JUMP                             ; [+7]
       10 GETUPVAL                         R4 2
       11 GETTABLE                         R3 R4 R0
       12 JUMPIFNOT                        R3 ; [+3]
       13 GETTABLEKS                       R2 R3 K1 ["PinIndex"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 JUMPIFNOTEQKNIL                  R2 ; [+2]
       19 RETURN                           R0 0
       20 GETUPVAL                         R4 0
       21 GETTABLEKS                       R4 R4 K0 ["GraphPayload"]
       23 GETTABLEKS                       R4 R4 K2 ["inputPinInputIds"]
       25 JUMPIFNOT                        R4 ; [+8]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       29 GETTABLEKS                       R5 R5 K2 ["inputPinInputIds"]
       31 GETTABLE                         R4 R5 R2
       32 ORK                              R3 R4 K3 []
       33 JUMP                             ; [+1]
       34 LOADNIL                          R3
       35 JUMPIF                           R3 ; [+1]
       36 RETURN                           R0 0
       37 GETUPVAL                         R4 3
       38 GETTABLEKS                       R4 R4 K4 ["renameNodeInputAsync"]
       40 GETUPVAL                         R5 0
       41 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       43 GETTABLEKS                       R5 R5 K5 ["id"]
       45 MOVE                             R6 R3
       46 MOVE                             R7 R1
       47 CALL                             R4 3 0
       48 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GraphPayload"]
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 1
        6 JUMPIFNOT                        R2 ; [+58]
        7 NEWTABLE                         R2 0 0
        9 MOVE                             R3 R0
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 FORGPREP                         R3
       13 GETUPVAL                         R9 1
       14 JUMPIF                           R9 ; [+2]
       15 MOVE                             R8 R7
       16 JUMP                             ; [+7]
       17 GETUPVAL                         R10 2
       18 GETTABLE                         R9 R10 R7
       19 JUMPIFNOT                        R9 ; [+3]
       20 GETTABLEKS                       R8 R9 K1 ["PinIndex"]
       22 JUMP                             ; [+1]
       23 LOADNIL                          R8
       24 JUMPIFNOT                        R8 ; [+7]
       25 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       27 MOVE                             R10 R2
       28 MOVE                             R11 R8
       29 GETIMPORT                        R9 K4 [table.insert]
       31 CALL                             R9 2 0
       32 FORGLOOP                         R3 2 ; [-20]
       34 GETUPVAL                         R4 1
       35 JUMPIF                           R4 ; [+2]
       36 MOVE                             R3 R1
       37 JUMP                             ; [+7]
       38 GETUPVAL                         R5 2
       39 GETTABLE                         R4 R5 R1
       40 JUMPIFNOT                        R4 ; [+3]
       41 GETTABLEKS                       R3 R4 K1 ["PinIndex"]
       43 JUMP                             ; [+1]
       44 LOADNIL                          R3
       45 JUMPIF                           R3 ; [+7]
       46 GETUPVAL                         R5 0
       47 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       49 GETTABLEKS                       R5 R5 K6 ["inputPinIds"]
       51 LENGTH                           R4 R5
       52 ADDK                             R3 R4 K5 [1]
       53 GETUPVAL                         R4 3
       54 GETTABLEKS                       R4 R4 K7 ["reorderPins"]
       56 GETUPVAL                         R5 0
       57 GETTABLEKS                       R5 R5 K0 ["GraphPayload"]
       59 GETTABLEKS                       R5 R5 K8 ["id"]
       61 MOVE                             R6 R2
       62 MOVE                             R7 R3
       63 CALL                             R4 3 0
       64 RETURN                           R0 0
       65 GETUPVAL                         R2 3
       66 GETTABLEKS                       R2 R2 K7 ["reorderPins"]
       68 GETUPVAL                         R3 0
       69 GETTABLEKS                       R3 R3 K0 ["GraphPayload"]
       71 GETTABLEKS                       R3 R3 K8 ["id"]
       73 MOVE                             R4 R0
       74 MOVE                             R5 R1
       75 CALL                             R2 3 0
       76 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R3 R0 K0 ["Collapsed"]
        2 JUMPIFNOT                        R3 ; [+2]
        3 LOADNIL                          R3
        4 RETURN                           R3 1
        5 GETUPVAL                         R4 0
        6 LENGTH                           R3 R4
        7 JUMPIFNOTEQKN                    R3 K1 [0] ; [+7]
        9 GETTABLEKS                       R3 R2 K2 ["allowAddInput"]
       11 JUMPIFNOTEQKB                    R3 FALSE ; [+3]
       13 LOADNIL                          R3
       14 RETURN                           R3 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K3 ["createElement"]
       18 GETUPVAL                         R4 2
       19 DUPTABLE                         R5 K22 [{"LayoutOrder", "InputBuilder", "InputBuilderProps", "NodeId", "Inputs", "NewInputDefaultValue", "OnInputChanged", "OnInputDeleted", "OnInputRenamed", "OnInputReordered", "AllowAddInput", "Position", "PropertyLookup", "Size", "StateLookup", "text", "editName", "GraphPayload"}]
       20 GETTABLEKS                       R6 R1 K23 ["nextOrder"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K4 ["LayoutOrder"]
       25 GETTABLEKS                       R6 R2 K24 ["inputBuilder"]
       27 SETTABLEKS                       R6 R5 K5 ["InputBuilder"]
       29 GETTABLEKS                       R6 R2 K25 ["inputBuilderProps"]
       31 SETTABLEKS                       R6 R5 K6 ["InputBuilderProps"]
       33 GETTABLEKS                       R6 R0 K21 ["GraphPayload"]
       35 GETTABLEKS                       R6 R6 K26 ["id"]
       37 SETTABLEKS                       R6 R5 K7 ["NodeId"]
       39 GETUPVAL                         R6 0
       40 SETTABLEKS                       R6 R5 K8 ["Inputs"]
       42 GETUPVAL                         R6 3
       43 GETTABLEKS                       R6 R6 K27 ["Default"]
       45 SETTABLEKS                       R6 R5 K9 ["NewInputDefaultValue"]
       47 GETUPVAL                         R6 4
       48 SETTABLEKS                       R6 R5 K10 ["OnInputChanged"]
       50 GETUPVAL                         R6 5
       51 SETTABLEKS                       R6 R5 K11 ["OnInputDeleted"]
       53 GETUPVAL                         R6 6
       54 SETTABLEKS                       R6 R5 K12 ["OnInputRenamed"]
       56 GETUPVAL                         R6 7
       57 SETTABLEKS                       R6 R5 K13 ["OnInputReordered"]
       59 GETTABLEKS                       R6 R2 K2 ["allowAddInput"]
       61 SETTABLEKS                       R6 R5 K14 ["AllowAddInput"]
       63 GETTABLEKS                       R6 R0 K15 ["Position"]
       65 SETTABLEKS                       R6 R5 K15 ["Position"]
       67 GETTABLEKS                       R6 R0 K16 ["PropertyLookup"]
       69 SETTABLEKS                       R6 R5 K16 ["PropertyLookup"]
       71 GETTABLEKS                       R6 R0 K17 ["Size"]
       73 SETTABLEKS                       R6 R5 K17 ["Size"]
       75 GETTABLEKS                       R6 R0 K18 ["StateLookup"]
       77 SETTABLEKS                       R6 R5 K18 ["StateLookup"]
       79 GETTABLEKS                       R6 R0 K19 ["text"]
       81 SETTABLEKS                       R6 R5 K19 ["text"]
       83 GETTABLEKS                       R6 R0 K20 ["editName"]
       85 SETTABLEKS                       R6 R5 K20 ["editName"]
       87 GETTABLEKS                       R6 R0 K21 ["GraphPayload"]
       89 SETTABLEKS                       R6 R5 K21 ["GraphPayload"]
       91 CALL                             R3 2 -1
       92 RETURN                           R3 -1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["GraphContext"]
        6 GETTABLEKS                       R2 R2 K2 ["Context"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["useContext"]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K2 ["Context"]
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K0 ["useContext"]
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K2 ["Context"]
       22 CALL                             R3 1 1
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K0 ["useContext"]
       26 GETUPVAL                         R5 1
       27 GETTABLEKS                       R5 R5 K3 ["NodeLibraryContext"]
       29 GETTABLEKS                       R5 R5 K2 ["Context"]
       31 CALL                             R4 1 1
       32 GETUPVAL                         R5 0
       33 GETTABLEKS                       R5 R5 K0 ["useContext"]
       35 GETUPVAL                         R6 1
       36 GETTABLEKS                       R6 R6 K4 ["ParameterOverrideContext"]
       38 GETTABLEKS                       R6 R6 K2 ["Context"]
       40 CALL                             R5 1 1
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R6 R6 K0 ["useContext"]
       44 GETUPVAL                         R7 1
       45 GETTABLEKS                       R7 R7 K5 ["NodePropertyOverrideContext"]
       47 GETTABLEKS                       R7 R7 K2 ["Context"]
       49 CALL                             R6 1 1
       50 GETUPVAL                         R7 1
       51 GETTABLEKS                       R7 R7 K6 ["getFFlagAnimGraphUI_ValueNodeInputProperties"]
       53 CALL                             R7 0 1
       54 GETUPVAL                         R8 4
       55 CALL                             R8 0 1
       56 GETUPVAL                         R10 5
       57 CALL                             R10 0 1
       58 JUMPIF                           R10 ; [+5]
       59 LOADB                            R9 0
       60 GETTABLEKS                       R10 R0 K7 ["PreserveParameterBindings"]
       62 JUMPIFNOTEQKB                    R10 TRUE ; [+8]
       64 GETUPVAL                         R9 1
       65 GETTABLEKS                       R9 R9 K8 ["getFFlagAnimGraphUIRevertInputPanelParameterOverride"]
       67 CALL                             R9 0 1
       68 JUMPIF                           R9 ; [+2]
       69 GETUPVAL                         R9 6
       70 CALL                             R9 0 1
       71 GETUPVAL                         R10 0
       72 GETTABLEKS                       R10 R10 K9 ["useMemo"]
       74 NEWCLOSURE                       R11 P0
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R0
       78 CAPTURE                          VAL R4
       79 NEWTABLE                         R12 0 4
       81 GETTABLEKS                       R13 R4 K10 ["nodeLibrary"]
       83 GETTABLEKS                       R14 R0 K11 ["GraphPayload"]
       85 JUMPIFNOT                        R14 ; [+4]
       86 GETTABLEKS                       R14 R0 K11 ["GraphPayload"]
       88 GETTABLEKS                       R14 R14 K12 ["nodeType"]
       90 MOVE                             R15 R7
       91 MOVE                             R16 R8
       92 SETLIST                          R12 R13 4 [1]
       94 CALL                             R10 2 1
       95 GETUPVAL                         R11 0
       96 GETTABLEKS                       R11 R11 K9 ["useMemo"]
       98 NEWCLOSURE                       R12 P1
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R0
      101 NEWTABLE                         R13 0 2
      103 GETTABLEKS                       R14 R0 K11 ["GraphPayload"]
      105 JUMPIFNOT                        R14 ; [+4]
      106 GETTABLEKS                       R14 R0 K11 ["GraphPayload"]
      108 GETTABLEKS                       R14 R14 K13 ["inputLabelPinToConnectionMap"]
      110 MOVE                             R15 R7
      111 SETLIST                          R13 R14 2 [1]
      113 CALL                             R11 2 1
      114 GETUPVAL                         R12 1
      115 GETTABLEKS                       R12 R12 K14 ["useValueNodeOutputs"]
      117 MOVE                             R13 R11
      118 CALL                             R12 1 1
      119 GETUPVAL                         R13 7
      120 GETTABLEKS                       R13 R13 K15 ["useSignalState"]
      122 GETTABLEKS                       R14 R3 K16 ["observeGraphNodeMap"]
      124 CALL                             R13 1 1
      125 GETUPVAL                         R14 0
      126 GETTABLEKS                       R14 R14 K9 ["useMemo"]
      128 NEWCLOSURE                       R15 P2
      129 CAPTURE                          VAL R8
      130 CAPTURE                          VAL R10
      131 CAPTURE                          UPVAL U1
      132 NEWTABLE                         R16 0 2
      134 MOVE                             R17 R10
      135 MOVE                             R18 R8
      136 SETLIST                          R16 R17 2 [1]
      138 CALL                             R14 2 1
      139 GETUPVAL                         R15 0
      140 GETTABLEKS                       R15 R15 K9 ["useMemo"]
      142 NEWCLOSURE                       R16 P3
      143 CAPTURE                          VAL R0
      144 CAPTURE                          VAL R8
      145 CAPTURE                          VAL R14
      146 CAPTURE                          UPVAL U8
      147 CAPTURE                          VAL R2
      148 CAPTURE                          VAL R9
      149 CAPTURE                          VAL R5
      150 CAPTURE                          VAL R6
      151 CAPTURE                          UPVAL U6
      152 CAPTURE                          UPVAL U1
      153 CAPTURE                          VAL R7
      154 CAPTURE                          VAL R10
      155 CAPTURE                          VAL R12
      156 CAPTURE                          UPVAL U9
      157 CAPTURE                          VAL R13
      158 CAPTURE                          UPVAL U10
      159 CAPTURE                          UPVAL U11
      160 NEWTABLE                         R17 0 13
      162 GETTABLEKS                       R18 R0 K11 ["GraphPayload"]
      164 GETTABLEKS                       R19 R0 K17 ["Default"]
      166 GETTABLEKS                       R20 R0 K18 ["TransitionFields"]
      168 MOVE                             R21 R14
      169 GETTABLEKS                       R22 R2 K19 ["animationParameters"]
      171 MOVE                             R23 R13
      172 MOVE                             R24 R10
      173 MOVE                             R25 R12
      174 MOVE                             R26 R7
      175 GETTABLEKS                       R27 R0 K11 ["GraphPayload"]
      177 JUMPIFNOT                        R27 ; [+4]
      178 GETTABLEKS                       R27 R0 K11 ["GraphPayload"]
      180 GETTABLEKS                       R27 R27 K13 ["inputLabelPinToConnectionMap"]
      182 GETTABLEKS                       R28 R0 K11 ["GraphPayload"]
      184 JUMPIFNOT                        R28 ; [+4]
      185 GETTABLEKS                       R28 R0 K11 ["GraphPayload"]
      187 GETTABLEKS                       R28 R28 K20 ["inputPinToConnectionMap"]
      189 JUMPIFNOT                        R9 ; [+3]
      190 GETTABLEKS                       R29 R6 K21 ["nodeOverrides"]
      192 JUMP                             ; [+1]
      193 LOADB                            R29 0
      194 JUMPIFNOT                        R9 ; [+3]
      195 GETTABLEKS                       R30 R5 K22 ["parameterOverrides"]
      197 JUMP                             ; [+1]
      198 LOADB                            R30 0
      199 SETLIST                          R17 R18 13 [1]
      201 CALL                             R15 2 1
      202 NEWCLOSURE                       R16 P4
      203 CAPTURE                          VAL R8
      204 CAPTURE                          VAL R15
      205 NEWCLOSURE                       R17 P5
      206 CAPTURE                          VAL R0
      207 CAPTURE                          VAL R8
      208 CAPTURE                          VAL R15
      209 CAPTURE                          VAL R7
      210 CAPTURE                          VAL R9
      211 CAPTURE                          UPVAL U8
      212 CAPTURE                          UPVAL U12
      213 CAPTURE                          VAL R1
      214 CAPTURE                          UPVAL U9
      215 JUMPIFNOT                        R8 ; [+6]
      216 GETUPVAL                         R18 13
      217 GETTABLEKS                       R18 R18 K23 ["useEventCallback"]
      219 MOVE                             R19 R17
      220 CALL                             R18 1 1
      221 JUMP                             ; [+14]
      222 GETUPVAL                         R18 0
      223 GETTABLEKS                       R18 R18 K24 ["useCallback"]
      225 MOVE                             R19 R17
      226 NEWTABLE                         R20 0 3
      228 GETTABLEKS                       R21 R0 K11 ["GraphPayload"]
      230 GETTABLEKS                       R22 R0 K18 ["TransitionFields"]
      232 MOVE                             R23 R7
      233 SETLIST                          R20 R21 3 [1]
      235 CALL                             R18 2 1
      236 GETUPVAL                         R19 13
      237 GETTABLEKS                       R19 R19 K23 ["useEventCallback"]
      239 NEWCLOSURE                       R20 P6
      240 CAPTURE                          VAL R0
      241 CAPTURE                          VAL R8
      242 CAPTURE                          VAL R15
      243 CAPTURE                          VAL R1
      244 CALL                             R19 1 1
      245 GETUPVAL                         R20 13
      246 GETTABLEKS                       R20 R20 K23 ["useEventCallback"]
      248 NEWCLOSURE                       R21 P7
      249 CAPTURE                          VAL R0
      250 CAPTURE                          VAL R8
      251 CAPTURE                          VAL R15
      252 CAPTURE                          VAL R3
      253 CALL                             R20 1 1
      254 GETUPVAL                         R21 0
      255 GETTABLEKS                       R21 R21 K24 ["useCallback"]
      257 NEWCLOSURE                       R22 P8
      258 CAPTURE                          VAL R0
      259 CAPTURE                          VAL R8
      260 CAPTURE                          VAL R15
      261 CAPTURE                          VAL R1
      262 NEWTABLE                         R23 0 3
      264 GETTABLEKS                       R24 R0 K11 ["GraphPayload"]
      266 MOVE                             R25 R15
      267 GETTABLEKS                       R26 R1 K25 ["reorderPins"]
      269 SETLIST                          R23 R24 3 [1]
      271 CALL                             R21 2 1
      272 GETUPVAL                         R22 0
      273 GETTABLEKS                       R22 R22 K24 ["useCallback"]
      275 NEWCLOSURE                       R23 P9
      276 CAPTURE                          VAL R15
      277 CAPTURE                          UPVAL U0
      278 CAPTURE                          UPVAL U14
      279 CAPTURE                          VAL R0
      280 CAPTURE                          VAL R18
      281 CAPTURE                          VAL R19
      282 CAPTURE                          VAL R20
      283 CAPTURE                          VAL R21
      284 NEWTABLE                         R24 0 6
      286 MOVE                             R25 R15
      287 GETTABLEKS                       R26 R0 K17 ["Default"]
      289 MOVE                             R27 R18
      290 MOVE                             R28 R19
      291 MOVE                             R29 R20
      292 MOVE                             R30 R21
      293 SETLIST                          R24 R25 6 [1]
      295 CALL                             R22 2 1
      296 DUPTABLE                         R23 K33 [{"inputs", "onInputChanged", "onInputDeleted", "onInputRenamed", "onInputReordered", "newInputDefaultValue", "makePropertyChild"}]
      297 SETTABLEKS                       R15 R23 K26 ["inputs"]
      299 SETTABLEKS                       R18 R23 K27 ["onInputChanged"]
      301 SETTABLEKS                       R19 R23 K28 ["onInputDeleted"]
      303 SETTABLEKS                       R20 R23 K29 ["onInputRenamed"]
      305 SETTABLEKS                       R21 R23 K30 ["onInputReordered"]
      307 GETTABLEKS                       R24 R0 K17 ["Default"]
      309 SETTABLEKS                       R24 R23 K31 ["newInputDefaultValue"]
      311 SETTABLEKS                       R22 R23 K32 ["makePropertyChild"]
      313 RETURN                           R23 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["AnimationParameterContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Constants"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Components"]
       25 GETTABLEKS                       R4 R4 K11 ["NodeView"]
       27 GETTABLEKS                       R4 R4 K12 ["CompositorNodeInput"]
       29 GETTABLEKS                       R4 R4 K13 ["InputPanel"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K10 ["Components"]
       36 GETTABLEKS                       R5 R5 K11 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K12 ["CompositorNodeInput"]
       40 GETTABLEKS                       R5 R5 K14 ["InputPanelTypes"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Contexts"]
       47 GETTABLEKS                       R6 R6 K15 ["NativeGraphContext"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Contexts"]
       54 GETTABLEKS                       R7 R7 K15 ["NativeGraphContext"]
       56 GETTABLEKS                       R7 R7 K16 ["NativeGraphUtils"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K17 ["Parent"]
       63 GETTABLEKS                       R8 R8 K18 ["NodeGraphing"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K8 ["Util"]
       70 GETTABLEKS                       R9 R9 K19 ["Nodes"]
       72 GETTABLEKS                       R9 R9 K20 ["NodeNameFormattingUtils"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K17 ["Parent"]
       79 GETTABLEKS                       R10 R10 K21 ["React"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K17 ["Parent"]
       86 GETTABLEKS                       R11 R11 K22 ["ReactUtils"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K17 ["Parent"]
       93 GETTABLEKS                       R12 R12 K23 ["SignalsReact"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETTABLEKS                       R13 R0 K24 ["Flags"]
      100 GETTABLEKS                       R13 R13 K25 ["getEngineFeatureAnimGraphCompositeNode"]
      102 CALL                             R12 1 1
      103 GETIMPORT                        R13 K5 [require]
      105 GETTABLEKS                       R14 R0 K24 ["Flags"]
      107 GETTABLEKS                       R14 R14 K26 ["getFFlagAnimGraphUIPerNodeParameterOverride"]
      109 CALL                             R13 1 1
      110 GETIMPORT                        R14 K5 [require]
      112 GETTABLEKS                       R15 R0 K24 ["Flags"]
      114 GETTABLEKS                       R15 R15 K27 ["getFFlagAnimGraphUI_BatchInputPinPropertyWrites"]
      116 CALL                             R14 1 1
      117 GETIMPORT                        R15 K5 [require]
      119 GETTABLEKS                       R16 R0 K24 ["Flags"]
      121 GETTABLEKS                       R16 R16 K28 ["getFFlagAnimGraphUI_PreserveInputPinParameterBindings"]
      123 CALL                             R15 1 1
      124 DUPCLOSURE                       R16 K29 [PROTO_0]
      125 CAPTURE                          VAL R13
      126 CAPTURE                          VAL R7
      127 DUPCLOSURE                       R17 K30 [PROTO_11]
      128 CAPTURE                          VAL R9
      129 CAPTURE                          VAL R7
      130 CAPTURE                          VAL R1
      131 CAPTURE                          VAL R5
      132 CAPTURE                          VAL R12
      133 CAPTURE                          VAL R15
      134 CAPTURE                          VAL R13
      135 CAPTURE                          VAL R11
      136 CAPTURE                          VAL R6
      137 CAPTURE                          VAL R2
      138 CAPTURE                          VAL R8
      139 CAPTURE                          VAL R4
      140 CAPTURE                          VAL R14
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R3
      143 RETURN                           R17 1
