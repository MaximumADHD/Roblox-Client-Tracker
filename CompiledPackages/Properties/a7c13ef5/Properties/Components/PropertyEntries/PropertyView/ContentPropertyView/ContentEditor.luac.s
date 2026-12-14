PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["onFocused"]
        6 JUMPIFNOT                        R1 ; [+4]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["onFocused"]
       10 CALL                             R1 0 0
       11 GETUPVAL                         R1 2
       12 GETTABLEKS                       R1 R1 K1 ["current"]
       14 JUMPIFNOT                        R1 ; [+3]
       15 NAMECALL                         R2 R1 K2 ["ReleaseFocus"]
       17 CALL                             R2 1 0
       18 GETUPVAL                         R2 3
       19 GETTABLEKS                       R2 R2 K1 ["current"]
       21 JUMPIFNOT                        R2 ; [+3]
       22 NAMECALL                         R3 R2 K3 ["CaptureFocus"]
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 LOADB                            R4 0
        2 CALL                             R3 1 0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["onFocusLost"]
        6 JUMPIFNOT                        R3 ; [+4]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K0 ["onFocusLost"]
       10 CALL                             R3 0 0
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K1 ["submitContent"]
       14 GETTABLEKS                       R4 R0 K2 ["Text"]
       16 CALL                             R3 1 0
       17 RETURN                           R0 0

PROTO_2:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["asset"]
        4 JUMPIFNOTEQKNIL                  R2 ; [+7]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["assetUriPrefix"]
        9 CALL                             R2 0 1
       10 MOVE                             R1 R2
       11 JUMP                             ; [+43]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["asset"]
       15 GETTABLEKS                       R2 R2 K2 ["type"]
       17 JUMPIFNOTEQKS                    R2 K3 ["Local"] ; [+7]
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K0 ["asset"]
       22 GETTABLEKS                       R1 R2 K4 ["path"]
       24 JUMP                             ; [+30]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K0 ["asset"]
       28 GETTABLEKS                       R2 R2 K2 ["type"]
       30 JUMPIFNOTEQKS                    R2 K5 ["Published"] ; [+12]
       32 GETUPVAL                         R2 1
       33 GETTABLEKS                       R2 R2 K6 ["assetUriFromId"]
       35 GETUPVAL                         R3 0
       36 GETTABLEKS                       R3 R3 K0 ["asset"]
       38 GETTABLEKS                       R3 R3 K7 ["id"]
       40 CALL                             R2 1 1
       41 MOVE                             R1 R2
       42 JUMP                             ; [+12]
       43 GETIMPORT                        R2 K9 [error]
       45 LOADK                            R3 K10 ["Unsupported asset type: %*"]
       46 GETUPVAL                         R5 0
       47 GETTABLEKS                       R5 R5 K0 ["asset"]
       49 GETTABLEKS                       R5 R5 K2 ["type"]
       51 NAMECALL                         R3 R3 K11 ["format"]
       53 CALL                             R3 2 1
       54 CALL                             R2 1 0
       55 SETTABLEKS                       R1 R0 K12 ["Text"]
       57 LENGTH                           R3 R1
       58 ADDK                             R2 R3 K13 [1]
       59 SETTABLEKS                       R2 R0 K14 ["CursorPosition"]
       61 GETUPVAL                         R3 1
       62 GETTABLEKS                       R3 R3 K1 ["assetUriPrefix"]
       64 CALL                             R3 0 1
       65 LENGTH                           R2 R3
       66 GETUPVAL                         R3 1
       67 GETTABLEKS                       R3 R3 K1 ["assetUriPrefix"]
       69 CALL                             R3 0 1
       70 JUMPIFNOTEQ                      R1 R3 ; [+5]
       72 LOADN                            R3 -1
       73 SETTABLEKS                       R3 R0 K15 ["SelectionStart"]
       75 RETURN                           R0 0
       76 GETUPVAL                         R3 1
       77 GETTABLEKS                       R3 R3 K16 ["hasAssetUriPrefix"]
       79 MOVE                             R4 R1
       80 CALL                             R3 1 1
       81 JUMPIFNOT                        R3 ; [+4]
       82 ADDK                             R3 R2 K13 [1]
       83 SETTABLEKS                       R3 R0 K15 ["SelectionStart"]
       85 RETURN                           R0 0
       86 LOADN                            R3 1
       87 SETTABLEKS                       R3 R0 K15 ["SelectionStart"]
       89 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["useRef"]
        8 LOADNIL                          R4
        9 CALL                             R3 1 1
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K1 ["useRef"]
       13 LOADNIL                          R5
       14 CALL                             R4 1 1
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K2 ["useCallback"]
       18 NEWCLOSURE                       R6 P0
       19 CAPTURE                          VAL R2
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R4
       23 NEWTABLE                         R7 0 1
       25 GETTABLEKS                       R8 R0 K3 ["onFocused"]
       27 SETLIST                          R7 R8 1 [1]
       29 CALL                             R5 2 1
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R6 R6 K2 ["useCallback"]
       33 NEWCLOSURE                       R7 P1
       34 CAPTURE                          VAL R2
       35 CAPTURE                          VAL R0
       36 NEWTABLE                         R8 0 2
       38 GETTABLEKS                       R9 R0 K4 ["onFocusLost"]
       40 GETTABLEKS                       R10 R0 K5 ["submitContent"]
       42 SETLIST                          R8 R9 2 [1]
       44 CALL                             R6 2 1
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K2 ["useCallback"]
       48 NEWCLOSURE                       R8 P2
       49 CAPTURE                          VAL R0
       50 CAPTURE                          UPVAL U1
       51 NEWTABLE                         R9 0 1
       53 GETTABLEKS                       R10 R0 K6 ["asset"]
       55 SETLIST                          R9 R10 1 [1]
       57 CALL                             R7 2 1
       58 GETUPVAL                         R8 2
       59 CALL                             R8 0 1
       60 GETTABLEKS                       R9 R8 K7 ["Color"]
       62 GETTABLEKS                       R9 R9 K8 ["Content"]
       64 GETTABLEKS                       R9 R9 K9 ["Default"]
       66 GETTABLEKS                       R10 R8 K10 ["Inverse"]
       68 GETTABLEKS                       R10 R10 K8 ["Content"]
       70 GETTABLEKS                       R10 R10 K11 ["Muted"]
       72 LOADK                            R11 K12 ["#%*"]
       73 GETTABLEKS                       R13 R9 K13 ["Color3"]
       75 NAMECALL                         R13 R13 K14 ["ToHex"]
       77 CALL                             R13 1 1
       78 NAMECALL                         R11 R11 K15 ["format"]
       80 CALL                             R11 2 1
       81 LOADK                            R12 K12 ["#%*"]
       82 GETTABLEKS                       R14 R10 K13 ["Color3"]
       84 NAMECALL                         R14 R14 K14 ["ToHex"]
       86 CALL                             R14 1 1
       87 NAMECALL                         R12 R12 K15 ["format"]
       89 CALL                             R12 2 1
       90 GETTABLEKS                       R13 R0 K16 ["isEmpty"]
       92 LOADNIL                          R14
       93 GETTABLEKS                       R15 R0 K6 ["asset"]
       95 JUMPIFNOTEQKNIL                  R15 ; [+3]
       97 LOADK                            R14 K17 [""]
       98 JUMP                             ; [+62]
       99 GETTABLEKS                       R15 R0 K6 ["asset"]
      101 GETTABLEKS                       R15 R15 K18 ["type"]
      103 JUMPIFNOTEQKS                    R15 K19 ["Local"] ; [+14]
      105 LOADK                            R15 K20 ["<font color=\"%*\" transparency=\"%*\">%*</font>"]
      106 MOVE                             R17 R11
      107 GETTABLEKS                       R18 R9 K21 ["Transparency"]
      109 GETTABLEKS                       R19 R0 K6 ["asset"]
      111 GETTABLEKS                       R19 R19 K22 ["path"]
      113 NAMECALL                         R15 R15 K15 ["format"]
      115 CALL                             R15 4 1
      116 MOVE                             R14 R15
      117 JUMP                             ; [+43]
      118 GETTABLEKS                       R15 R0 K6 ["asset"]
      120 GETTABLEKS                       R15 R15 K18 ["type"]
      122 JUMPIFNOTEQKS                    R15 K23 ["Published"] ; [+27]
      124 LOADK                            R15 K20 ["<font color=\"%*\" transparency=\"%*\">%*</font>"]
      125 MOVE                             R17 R11
      126 GETTABLEKS                       R18 R9 K21 ["Transparency"]
      128 GETTABLEKS                       R19 R0 K6 ["asset"]
      130 GETTABLEKS                       R19 R19 K24 ["name"]
      132 NAMECALL                         R15 R15 K15 ["format"]
      134 CALL                             R15 4 1
      135 LOADK                            R16 K25 [" <font color=\"%*\" transparency=\"%*\">(%*)</font>"]
      136 MOVE                             R18 R12
      137 GETTABLEKS                       R19 R10 K21 ["Transparency"]
      139 GETTABLEKS                       R20 R0 K6 ["asset"]
      141 GETTABLEKS                       R20 R20 K26 ["id"]
      143 NAMECALL                         R16 R16 K15 ["format"]
      145 CALL                             R16 4 1
      146 MOVE                             R17 R15
      147 MOVE                             R18 R16
      148 CONCAT                           R14 R17 R18
      149 JUMP                             ; [+11]
      150 GETIMPORT                        R15 K28 [error]
      152 LOADK                            R16 K29 ["Unsupported asset type: %*"]
      153 GETTABLEKS                       R18 R0 K6 ["asset"]
      155 GETTABLEKS                       R18 R18 K18 ["type"]
      157 NAMECALL                         R16 R16 K15 ["format"]
      159 CALL                             R16 2 1
      160 CALL                             R15 1 0
      161 GETUPVAL                         R15 3
      162 GETUPVAL                         R16 0
      163 GETTABLEKS                       R16 R16 K30 ["Fragment"]
      165 NEWTABLE                         R17 0 0
      167 DUPTABLE                         R18 K33 [{"Display", "Input"}]
      168 GETUPVAL                         R19 3
      169 GETUPVAL                         R20 4
      170 DUPTABLE                         R21 K42 [{["size"], ["text"], ["placeholderText"], ["placeholderColor3"], ["richText"] = True, ["visible"], ["textBoxRef"], ["onFocused"]}]
      171 GETIMPORT                        R22 K45 [UDim2.fromScale]
      173 LOADN                            R23 1
      174 LOADN                            R24 1
      175 CALL                             R22 2 1
      176 SETTABLEKS                       R22 R21 K34 ["size"]
      178 SETTABLEKS                       R14 R21 K35 ["text"]
      180 JUMPIFNOT                        R13 ; [+7]
      181 GETUPVAL                         R22 5
      182 LOADK                            R24 K8 ["Content"]
      183 LOADK                            R25 K46 ["Empty"]
      184 NAMECALL                         R22 R22 K47 ["getText"]
      186 CALL                             R22 3 1
      187 JUMP                             ; [+1]
      188 LOADNIL                          R22
      189 SETTABLEKS                       R22 R21 K36 ["placeholderText"]
      191 JUMPIFNOT                        R13 ; [+3]
      192 GETTABLEKS                       R22 R10 K13 ["Color3"]
      194 JUMP                             ; [+1]
      195 LOADNIL                          R22
      196 SETTABLEKS                       R22 R21 K37 ["placeholderColor3"]
      198 NOT                              R22 R1
      199 SETTABLEKS                       R22 R21 K40 ["visible"]
      201 SETTABLEKS                       R3 R21 K41 ["textBoxRef"]
      203 SETTABLEKS                       R5 R21 K3 ["onFocused"]
      205 CALL                             R19 2 1
      206 SETTABLEKS                       R19 R18 K31 ["Display"]
      208 GETUPVAL                         R19 3
      209 GETUPVAL                         R20 4
      210 DUPTABLE                         R21 K48 [{["size"], ["text"] = "", ["visible"], ["textBoxRef"], ["onFocused"], ["onFocusLost"]}]
      211 GETIMPORT                        R22 K45 [UDim2.fromScale]
      213 LOADN                            R23 1
      214 LOADN                            R24 1
      215 CALL                             R22 2 1
      216 SETTABLEKS                       R22 R21 K34 ["size"]
      218 SETTABLEKS                       R1 R21 K40 ["visible"]
      220 SETTABLEKS                       R4 R21 K41 ["textBoxRef"]
      222 SETTABLEKS                       R7 R21 K3 ["onFocused"]
      224 SETTABLEKS                       R6 R21 K4 ["onFocusLost"]
      226 CALL                             R19 2 1
      227 SETTABLEKS                       R19 R18 K32 ["Input"]
      229 CALL                             R15 3 -1
      230 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Properties"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R0 K7 ["Util"]
       13 GETTABLEKS                       R3 R3 K8 ["AssetUri"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K6 [require]
       18 GETTABLEKS                       R4 R0 K4 ["Parent"]
       20 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K10 ["Components"]
       27 GETTABLEKS                       R5 R5 K7 ["Util"]
       29 GETTABLEKS                       R5 R5 K11 ["PlaceholderTextBox"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K6 [require]
       34 GETTABLEKS                       R6 R1 K12 ["React"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K6 [require]
       39 GETTABLEKS                       R7 R0 K13 ["Resources"]
       41 GETTABLEKS                       R7 R7 K14 ["Localization"]
       43 GETTABLEKS                       R7 R7 K15 ["Translator"]
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R7 R5 K16 ["createElement"]
       48 GETTABLEKS                       R8 R3 K17 ["Hooks"]
       50 GETTABLEKS                       R8 R8 K18 ["useTokens"]
       52 DUPCLOSURE                       R9 K19 [PROTO_3]
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R8
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R4
       58 CAPTURE                          VAL R6
       59 RETURN                           R9 1
