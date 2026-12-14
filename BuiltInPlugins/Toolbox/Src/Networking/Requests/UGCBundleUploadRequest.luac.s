PROTO_0:
        0 JUMPIFNOT                        R0 ; [+8]
        1 GETTABLEKS                       R1 R0 K0 ["Body"]
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETTABLEKS                       R1 R0 K0 ["Body"]
        6 GETTABLEKS                       R1 R1 K1 ["errors"]
        8 JUMPIF                           R1 ; [+2]
        9 LOADNIL                          R1
       10 RETURN                           R1 1
       11 LOADNIL                          R1
       12 GETTABLEKS                       R2 R0 K0 ["Body"]
       14 GETTABLEKS                       R2 R2 K1 ["errors"]
       16 LOADNIL                          R3
       17 LOADNIL                          R4
       18 FORGPREP                         R2
       19 JUMPIFEQKNIL                     R1 ; [+10]
       21 MOVE                             R7 R1
       22 LOADK                            R8 K2 ["\n"]
       23 GETTABLEKS                       R9 R6 K3 ["code"]
       25 LOADK                            R10 K4 [": "]
       26 GETTABLEKS                       R11 R6 K5 ["message"]
       28 CONCAT                           R1 R7 R11
       29 JUMP                             ; [+6]
       30 GETTABLEKS                       R7 R6 K3 ["code"]
       32 LOADK                            R8 K4 [": "]
       33 GETTABLEKS                       R9 R6 K5 ["message"]
       35 CONCAT                           R1 R7 R9
       36 FORGLOOP                         R2 2 ; [-18]
       38 RETURN                           R1 1

PROTO_1:
        0 JUMPIF                           R0 ; [+2]
        1 LOADNIL                          R1
        2 RETURN                           R1 1
        3 LOADNIL                          R1
        4 FASTCALL1                        TYPE R0 ; [+3]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R2 K1 [type]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+8]
       11 GETIMPORT                        R2 K4 [table.concat]
       13 MOVE                             R3 R0
       14 LOADK                            R4 K5 [", "]
       15 CALL                             R2 2 1
       16 MOVE                             R1 R2
       17 RETURN                           R1 1
       18 FASTCALL1                        TOSTRING R0 ; [+3]
       19 MOVE                             R3 R0
       20 GETIMPORT                        R2 K7 [tostring]
       22 CALL                             R2 1 1
       23 MOVE                             R1 R2
       24 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [string.match]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["(%d+)$"]
        4 CALL                             R2 2 -1
        5 FASTCALL                         TONUMBER ; [+2]
        6 GETIMPORT                        R1 K5 [tonumber]
        8 CALL                             R1 -1 1
        9 RETURN                           R1 1

PROTO_3:
        0 JUMPIFEQKNIL                     R1 ; [+3]
        2 LOADB                            R2 1
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 NAMECALL                         R7 R6 K0 ["GetDescendants"]
        8 CALL                             R7 1 1
        9 FASTCALL2                        TABLE_INSERT R7 R6 ; [+5]
       11 MOVE                             R9 R7
       12 MOVE                             R10 R6
       13 GETIMPORT                        R8 K3 [table.insert]
       15 CALL                             R8 2 0
       16 MOVE                             R8 R7
       17 LOADNIL                          R9
       18 LOADNIL                          R10
       19 FORGPREP                         R8
       20 LOADK                            R15 K4 ["MeshPart"]
       21 NAMECALL                         R13 R12 K5 ["IsA"]
       23 CALL                             R13 2 1
       24 JUMPIFNOT                        R13 ; [+17]
       25 GETTABLEKS                       R14 R12 K6 ["MeshId"]
       27 GETIMPORT                        R16 K9 [string.match]
       29 MOVE                             R17 R14
       30 LOADK                            R18 K10 ["(%d+)$"]
       31 CALL                             R16 2 -1
       32 FASTCALL                         TONUMBER ; [+2]
       33 GETIMPORT                        R15 K12 [tonumber]
       35 CALL                             R15 -1 1
       36 MOVE                             R13 R15
       37 JUMPIFEQKNIL                     R13 ; [+25]
       39 LOADB                            R14 1
       40 SETTABLE                         R14 R1 R13
       41 JUMP                             ; [+21]
       42 LOADK                            R15 K13 ["WrapTarget"]
       43 NAMECALL                         R13 R12 K5 ["IsA"]
       45 CALL                             R13 2 1
       46 JUMPIFNOT                        R13 ; [+16]
       47 GETTABLEKS                       R14 R12 K14 ["CageMeshId"]
       49 GETIMPORT                        R16 K9 [string.match]
       51 MOVE                             R17 R14
       52 LOADK                            R18 K10 ["(%d+)$"]
       53 CALL                             R16 2 -1
       54 FASTCALL                         TONUMBER ; [+2]
       55 GETIMPORT                        R15 K12 [tonumber]
       57 CALL                             R15 -1 1
       58 MOVE                             R13 R15
       59 JUMPIFEQKNIL                     R13 ; [+3]
       61 LOADB                            R14 1
       62 SETTABLE                         R14 R1 R13
       63 FORGLOOP                         R8 2 ; [-44]
       65 FORGLOOP                         R2 2 ; [-60]
       67 NEWTABLE                         R2 0 0
       69 MOVE                             R3 R1
       70 LOADNIL                          R4
       71 LOADNIL                          R5
       72 FORGPREP                         R3
       73 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
       75 MOVE                             R9 R2
       76 MOVE                             R10 R6
       77 GETIMPORT                        R8 K3 [table.insert]
       79 CALL                             R8 2 0
       80 FORGLOOP                         R3 1 ; [-8]
       82 RETURN                           R2 1

PROTO_5:
        0 NEWTABLE                         R5 8 0
        2 LOADK                            R6 K0 ["CreationContextInvalidAssetQuantities"]
        3 SETTABLEN                        R6 R5 2
        4 LOADK                            R6 K1 ["CreationContextInvalidBundleType"]
        5 SETTABLEN                        R6 R5 3
        6 LOADK                            R6 K2 ["CreationContextInvalidCreateBundleRequest"]
        7 SETTABLEN                        R6 R5 4
        8 LOADK                            R6 K3 ["CreationContextInvalidBundleDescription"]
        9 SETTABLEN                        R6 R5 5
       10 LOADK                            R6 K4 ["CreationContextInvalidBundleName"]
       11 SETTABLEN                        R6 R5 6
       12 LOADK                            R6 K5 ["CreationContextInappropriateBundleDescription"]
       13 SETTABLEN                        R6 R5 7
       14 LOADK                            R6 K6 ["CreationContextInappropriateBundleName"]
       15 SETTABLEN                        R6 R5 8
       16 LOADK                            R6 K7 ["CreationContextInvalidBodyScale"]
       17 SETTABLEN                        R6 R5 12
       18 LOADK                            R6 K8 ["CreationContextInvalidBodyColorSet"]
       19 SETTABLEN                        R6 R5 13
       20 NEWTABLE                         R6 2 0
       22 LOADN                            R7 0
       23 LOADK                            R8 K9 ["CreationContextAuthorizationDenied"]
       24 SETTABLE                         R8 R6 R7
       25 LOADK                            R7 K10 ["CreationContextUserNotFound"]
       26 SETTABLEN                        R7 R6 10
       27 NEWTABLE                         R7 2 0
       29 LOADN                            R8 0
       30 LOADK                            R9 K11 ["CreationContextTokenValidationFailed"]
       31 SETTABLE                         R9 R7 R8
       32 LOADK                            R8 K12 ["CreationContextDoesNotHavePermission"]
       33 SETTABLEN                        R8 R7 9
       34 LOADK                            R8 K13 ["CreationContextMissingIDVerification"]
       35 SETTABLEN                        R8 R7 106
       36 LOADK                            R8 K14 ["CreationContextAccessBlocked"]
       37 SETTABLEN                        R8 R7 107
       38 LOADK                            R8 K15 ["CreationContextMissingPremium"]
       39 SETTABLEN                        R8 R7 108
       40 LOADK                            R8 K16 ["CreationContextMissingGroupPermission"]
       41 SETTABLEN                        R8 R7 111
       42 NEWTABLE                         R8 1 0
       44 LOADK                            R9 K17 ["CreationContextDailyLimitReached"]
       45 SETTABLEN                        R9 R8 11
       46 LOADK                            R9 K18 ["CreationContextBundleUploadQuotaExceeded"]
       47 SETTABLEN                        R9 R8 21
       48 NEWTABLE                         R9 0 1
       50 LOADK                            R10 K19 ["CreationContextServiceUnavailable"]
       51 SETTABLEN                        R10 R9 1
       52 NEWTABLE                         R10 8 0
       54 LOADN                            R11 400
       55 SETTABLE                         R5 R10 R11
       56 LOADN                            R11 401
       57 SETTABLE                         R6 R10 R11
       58 LOADN                            R11 403
       59 SETTABLE                         R7 R10 R11
       60 LOADN                            R11 412
       61 SETTABLE                         R8 R10 R11
       62 LOADN                            R11 503
       63 SETTABLE                         R9 R10 R11
       64 LOADNIL                          R11
       65 GETTABLEKS                       R13 R2 K20 ["StatusCode"]
       67 GETTABLE                         R12 R10 R13
       68 JUMPIFEQKNIL                     R12 ; [+89]
       70 GETTABLEKS                       R13 R2 K21 ["Body"]
       72 JUMPIFEQKNIL                     R13 ; [+85]
       74 GETTABLEKS                       R13 R2 K21 ["Body"]
       76 GETTABLEKS                       R13 R13 K22 ["errors"]
       78 JUMPIFEQKNIL                     R13 ; [+79]
       80 GETTABLEKS                       R13 R2 K21 ["Body"]
       82 GETTABLEKS                       R13 R13 K22 ["errors"]
       84 LOADNIL                          R14
       85 LOADNIL                          R15
       86 FORGPREP                         R13
       87 GETTABLEKS                       R19 R17 K23 ["code"]
       89 GETTABLE                         R18 R12 R19
       90 JUMPIFEQKNIL                     R18 ; [+57]
       92 JUMPIFNOTEQKS                    R18 K18 ["CreationContextBundleUploadQuotaExceeded"] ; [+42]
       94 GETIMPORT                        R19 K26 [string.match]
       96 GETTABLEKS                       R21 R17 K28 ["message"]
       98 ORK                              R20 R21 K27 [""]
       99 LOADK                            R21 K29 ["You can only upload (%d+) (.+) bundles (%a+)%."]
      100 CALL                             R19 2 3
      101 LOADNIL                          R22
      102 JUMPIFEQKNIL                     R19 ; [+15]
      104 LOADK                            R25 K30 ["AssetConfig"]
      105 MOVE                             R26 R18
      106 DUPTABLE                         R27 K34 [{"quota", "bundleType", "quotaPeriod"}]
      107 SETTABLEKS                       R19 R27 K31 ["quota"]
      109 SETTABLEKS                       R20 R27 K32 ["bundleType"]
      111 SETTABLEKS                       R21 R27 K33 ["quotaPeriod"]
      113 NAMECALL                         R23 R1 K35 ["getText"]
      115 CALL                             R23 4 1
      116 MOVE                             R22 R23
      117 JUMP                             ; [+6]
      118 LOADK                            R25 K30 ["AssetConfig"]
      119 MOVE                             R26 R18
      120 NAMECALL                         R23 R1 K35 ["getText"]
      122 CALL                             R23 3 1
      123 MOVE                             R22 R23
      124 JUMPIFEQKNIL                     R22 ; [+23]
      126 JUMPIFNOTEQKNIL                  R11 ; [+3]
      128 MOVE                             R11 R22
      129 JUMP                             ; [+18]
      130 MOVE                             R23 R11
      131 LOADK                            R24 K36 ["\n"]
      132 MOVE                             R25 R22
      133 CONCAT                           R11 R23 R25
      134 JUMP                             ; [+13]
      135 LOADK                            R21 K30 ["AssetConfig"]
      136 MOVE                             R22 R18
      137 NAMECALL                         R19 R1 K35 ["getText"]
      139 CALL                             R19 3 1
      140 JUMPIFNOTEQKNIL                  R11 ; [+3]
      142 MOVE                             R11 R19
      143 JUMP                             ; [+4]
      144 MOVE                             R20 R11
      145 LOADK                            R21 K36 ["\n"]
      146 MOVE                             R22 R19
      147 CONCAT                           R11 R20 R22
      148 FORGLOOP                         R13 2 ; [-62]
      150 JUMPIFEQKNIL                     R11 ; [+7]
      152 MOVE                             R13 R11
      153 GETUPVAL                         R14 0
      154 MOVE                             R15 R4
      155 MOVE                             R16 R1
      156 CALL                             R14 2 1
      157 CONCAT                           R11 R13 R14
      158 GETUPVAL                         R13 1
      159 CALL                             R13 0 1
      160 JUMPIFNOT                        R13 ; [+14]
      161 GETUPVAL                         R13 2
      162 GETTABLEKS                       R13 R13 K37 ["UGCUploadRequestOperationIdEvent"]
      164 GETUPVAL                         R14 2
      165 GETTABLEKS                       R14 R14 K38 ["Status"]
      167 GETTABLEKS                       R14 R14 K39 ["Failure"]
      169 MOVE                             R15 R3
      170 LOADNIL                          R16
      171 GETUPVAL                         R17 3
      172 MOVE                             R18 R2
      173 CALL                             R17 1 1
      174 CALL                             R13 4 0
      175 GETUPVAL                         R13 4
      176 GETTABLEKS                       R13 R13 K40 ["shouldDebugWarnings"]
      178 CALL                             R13 0 1
      179 JUMPIFNOT                        R13 ; [+5]
      180 GETIMPORT                        R13 K42 [warn]
      182 LOADK                            R14 K43 ["Could not create UGC Bundle context and received response:"]
      183 MOVE                             R15 R2
      184 CALL                             R13 2 0
      185 JUMPIFEQKNIL                     R11 ; [+8]
      187 GETUPVAL                         R15 5
      188 MOVE                             R16 R11
      189 CALL                             R15 1 -1
      190 NAMECALL                         R13 R0 K44 ["dispatch"]
      192 CALL                             R13 -1 0
      193 JUMP                             ; [+15]
      194 GETUPVAL                         R15 5
      195 LOADK                            R19 K30 ["AssetConfig"]
      196 LOADK                            R20 K45 ["BundleContextCreationError"]
      197 NAMECALL                         R17 R1 K35 ["getText"]
      199 CALL                             R17 3 1
      200 GETUPVAL                         R18 0
      201 MOVE                             R19 R4
      202 MOVE                             R20 R1
      203 CALL                             R18 2 1
      204 CONCAT                           R16 R17 R18
      205 CALL                             R15 1 -1
      206 NAMECALL                         R13 R0 K44 ["dispatch"]
      208 CALL                             R13 -1 0
      209 GETUPVAL                         R15 6
      210 LOADB                            R16 0
      211 CALL                             R15 1 -1
      212 NAMECALL                         R13 R0 K44 ["dispatch"]
      214 CALL                             R13 -1 0
      215 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 GETUPVAL                         R5 4
        5 GETUPVAL                         R6 5
        6 GETTABLEKS                       R6 R6 K0 ["Name"]
        8 GETUPVAL                         R7 6
        9 GETUPVAL                         R8 7
       10 NAMECALL                         R0 R0 K1 ["createAssetAndWaitForAssetId"]
       12 CALL                             R0 8 -1
       13 RETURN                           R0 -1

PROTO_7:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R0 K1 [pcall]
       12 CALL                             R0 1 2
       13 JUMPIFNOT                        R0 ; [+87]
       14 JUMPIFEQKNIL                     R1 ; [+86]
       16 JUMPIFEQKN                       R1 K2 [0] ; [+84]
       18 GETUPVAL                         R2 8
       19 GETTABLEKS                       R2 R2 K3 ["shouldDebugWarnings"]
       21 CALL                             R2 0 1
       22 JUMPIFNOT                        R2 ; [+5]
       23 GETIMPORT                        R2 K5 [warn]
       25 LOADK                            R3 K6 ["Received an assetId for an uploaded UGC bundle part:"]
       26 MOVE                             R4 R1
       27 CALL                             R2 2 0
       28 GETUPVAL                         R2 9
       29 GETUPVAL                         R3 1
       30 CALL                             R2 1 1
       31 GETUPVAL                         R3 10
       32 GETTABLEKS                       R3 R3 K7 ["UGCIndividualAssetUploadEvent"]
       34 MOVE                             R4 R1
       35 JUMPIF                           R2 ; [+2]
       36 LOADNIL                          R5
       37 JUMP                             ; [+22]
       38 LOADNIL                          R6
       39 FASTCALL1                        TYPE R2 ; [+3]
       40 MOVE                             R8 R2
       41 GETIMPORT                        R7 K9 [type]
       43 CALL                             R7 1 1
       44 JUMPIFNOTEQKS                    R7 K10 ["table"] ; [+8]
       46 GETIMPORT                        R7 K12 [table.concat]
       48 MOVE                             R8 R2
       49 LOADK                            R9 K13 [", "]
       50 CALL                             R7 2 1
       51 MOVE                             R6 R7
       52 JUMP                             ; [+6]
       53 FASTCALL1                        TOSTRING R2 ; [+3]
       54 MOVE                             R8 R2
       55 GETIMPORT                        R7 K15 [tostring]
       57 CALL                             R7 1 1
       58 MOVE                             R6 R7
       59 MOVE                             R5 R6
       60 CALL                             R3 2 0
       61 GETUPVAL                         R4 11
       62 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       64 MOVE                             R5 R1
       65 GETIMPORT                        R3 K17 [table.insert]
       67 CALL                             R3 2 0
       68 GETUPVAL                         R3 12
       69 GETUPVAL                         R5 13
       70 GETUPVAL                         R10 11
       71 LENGTH                           R9 R10
       72 MULK                             R8 R9 K19 [0.8]
       73 GETUPVAL                         R9 14
       74 DIV                              R7 R8 R9
       75 ADDK                             R6 R7 K18 [0.05]
       76 GETUPVAL                         R7 15
       77 LOADK                            R9 K20 ["AssetConfig"]
       78 LOADK                            R10 K21 ["BundleUploadStepNumber"]
       79 DUPTABLE                         R11 K26 [{["currentStep"] = 2, ["totalSteps"] = 4}]
       80 NAMECALL                         R7 R7 K27 ["getText"]
       82 CALL                             R7 4 1
       83 GETUPVAL                         R8 15
       84 LOADK                            R10 K20 ["AssetConfig"]
       85 GETUPVAL                         R12 16
       86 GETTABLEKS                       R12 R12 K28 ["bundleUploadAssetsStep"]
       88 GETUPVAL                         R13 17
       89 GETTABLE                         R11 R12 R13
       90 NAMECALL                         R8 R8 K27 ["getText"]
       92 CALL                             R8 3 -1
       93 CALL                             R5 -1 -1
       94 NAMECALL                         R3 R3 K29 ["dispatch"]
       96 CALL                             R3 -1 0
       97 GETUPVAL                         R3 18
       98 MOVE                             R4 R1
       99 CALL                             R3 1 0
      100 RETURN                           R0 0
      101 GETUPVAL                         R2 19
      102 MOVE                             R3 R1
      103 CALL                             R2 1 0
      104 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CAPTURE                          UPVAL U5
        9 CAPTURE                          UPVAL U6
       10 CAPTURE                          UPVAL U7
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          UPVAL U12
       16 CAPTURE                          UPVAL U13
       17 CAPTURE                          UPVAL U14
       18 CAPTURE                          UPVAL U15
       19 CAPTURE                          UPVAL U16
       20 CAPTURE                          UPVAL U17
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R1
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 LOADN                            R2 0
        2 JUMPIFNOTLT                      R2 R1 ; [+62]
        4 GETUPVAL                         R1 0
        5 GETUPVAL                         R3 1
        6 LENGTH                           R2 R3
        7 JUMPIFNOTEQ                      R1 R2 ; [+57]
        9 GETUPVAL                         R1 2
       10 CALL                             R1 0 1
       11 JUMPIFNOT                        R1 ; [+37]
       12 GETUPVAL                         R1 3
       13 GETTABLEKS                       R1 R1 K0 ["UGCUploadAssetsEvent"]
       15 GETUPVAL                         R2 3
       16 GETTABLEKS                       R2 R2 K1 ["Status"]
       18 GETTABLEKS                       R2 R2 K2 ["Success"]
       20 GETUPVAL                         R3 4
       21 GETUPVAL                         R4 5
       22 GETUPVAL                         R6 1
       23 JUMPIF                           R6 ; [+2]
       24 LOADNIL                          R5
       25 JUMP                             ; [+22]
       26 LOADNIL                          R7
       27 FASTCALL1                        TYPE R6 ; [+3]
       28 MOVE                             R9 R6
       29 GETIMPORT                        R8 K4 [type]
       31 CALL                             R8 1 1
       32 JUMPIFNOTEQKS                    R8 K5 ["table"] ; [+8]
       34 GETIMPORT                        R8 K7 [table.concat]
       36 MOVE                             R9 R6
       37 LOADK                            R10 K8 [", "]
       38 CALL                             R8 2 1
       39 MOVE                             R7 R8
       40 JUMP                             ; [+6]
       41 FASTCALL1                        TOSTRING R6 ; [+3]
       42 MOVE                             R9 R6
       43 GETIMPORT                        R8 K10 [tostring]
       45 CALL                             R8 1 1
       46 MOVE                             R7 R8
       47 MOVE                             R5 R7
       48 CALL                             R1 4 0
       49 GETUPVAL                         R1 6
       50 GETUPVAL                         R3 7
       51 GETUPVAL                         R4 8
       52 GETUPVAL                         R5 9
       53 GETUPVAL                         R6 10
       54 GETUPVAL                         R7 11
       55 GETUPVAL                         R8 1
       56 GETUPVAL                         R9 5
       57 GETUPVAL                         R10 12
       58 GETUPVAL                         R11 13
       59 GETUPVAL                         R12 14
       60 CALL                             R3 9 -1
       61 NAMECALL                         R1 R1 K11 ["dispatch"]
       63 CALL                             R1 -1 0
       64 RETURN                           R0 0
       65 GETUPVAL                         R1 2
       66 CALL                             R1 0 1
       67 JUMPIFNOT                        R1 ; [+13]
       68 GETUPVAL                         R1 3
       69 GETTABLEKS                       R1 R1 K0 ["UGCUploadAssetsEvent"]
       71 GETUPVAL                         R2 3
       72 GETTABLEKS                       R2 R2 K1 ["Status"]
       74 GETTABLEKS                       R2 R2 K12 ["Failure"]
       76 GETUPVAL                         R3 4
       77 GETUPVAL                         R4 5
       78 LOADNIL                          R5
       79 LOADK                            R6 K13 ["Bundle Upload Assets Error"]
       80 CALL                             R1 5 0
       81 GETUPVAL                         R1 15
       82 GETTABLEKS                       R1 R1 K14 ["shouldDebugWarnings"]
       84 CALL                             R1 0 1
       85 JUMPIFNOT                        R1 ; [+4]
       86 GETIMPORT                        R1 K16 [warn]
       88 LOADK                            R2 K17 ["Unexpected UGCBundleUploadRequest: Incorrect number of asset ids "]
       89 CALL                             R1 1 0
       90 GETUPVAL                         R1 6
       91 GETUPVAL                         R3 16
       92 GETUPVAL                         R5 12
       93 LOADK                            R7 K18 ["AssetConfig"]
       94 GETUPVAL                         R9 17
       95 GETTABLEKS                       R9 R9 K19 ["bundlePartsUploadError"]
       97 GETUPVAL                         R10 4
       98 GETTABLE                         R8 R9 R10
       99 NAMECALL                         R5 R5 K20 ["getText"]
      101 CALL                             R5 3 1
      102 GETUPVAL                         R6 18
      103 GETUPVAL                         R7 13
      104 GETUPVAL                         R8 12
      105 CALL                             R6 2 1
      106 CONCAT                           R4 R5 R6
      107 CALL                             R3 1 -1
      108 NAMECALL                         R1 R1 K11 ["dispatch"]
      110 CALL                             R1 -1 0
      111 GETUPVAL                         R1 6
      112 GETUPVAL                         R3 19
      113 LOADB                            R4 0
      114 CALL                             R3 1 -1
      115 NAMECALL                         R1 R1 K11 ["dispatch"]
      117 CALL                             R1 -1 0
      118 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+13]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["UGCUploadAssetsEvent"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["Status"]
        9 GETTABLEKS                       R2 R2 K2 ["Failure"]
       11 GETUPVAL                         R3 2
       12 GETUPVAL                         R4 3
       13 LOADNIL                          R5
       14 MOVE                             R6 R0
       15 CALL                             R1 5 0
       16 GETUPVAL                         R1 4
       17 GETTABLEKS                       R1 R1 K3 ["shouldDebugWarnings"]
       19 CALL                             R1 0 1
       20 JUMPIFNOT                        R1 ; [+5]
       21 GETIMPORT                        R1 K5 [warn]
       23 LOADK                            R2 K6 ["Unexpected UGCBundleUploadRequest error:"]
       24 MOVE                             R3 R0
       25 CALL                             R1 2 0
       26 GETUPVAL                         R2 5
       27 CALL                             R2 0 1
       28 JUMPIFNOT                        R2 ; [+5]
       29 GETUPVAL                         R1 6
       30 MOVE                             R2 R0
       31 GETUPVAL                         R3 7
       32 CALL                             R1 2 1
       33 JUMP                             ; [+1]
       34 LOADNIL                          R1
       35 MOVE                             R2 R1
       36 JUMPIF                           R2 ; [+17]
       37 GETUPVAL                         R3 7
       38 LOADK                            R5 K7 ["AssetConfig"]
       39 GETUPVAL                         R7 8
       40 GETTABLEKS                       R7 R7 K8 ["bundlePartsUploadError"]
       42 GETUPVAL                         R8 2
       43 GETTABLE                         R6 R7 R8
       44 NAMECALL                         R3 R3 K9 ["getText"]
       46 CALL                             R3 3 1
       47 GETUPVAL                         R4 9
       48 GETUPVAL                         R5 10
       49 GETUPVAL                         R6 7
       50 CALL                             R4 2 1
       51 LOADK                            R5 K10 ["\n\n"]
       52 MOVE                             R6 R0
       53 CONCAT                           R2 R3 R6
       54 GETUPVAL                         R3 11
       55 GETUPVAL                         R5 12
       56 MOVE                             R6 R2
       57 CALL                             R5 1 -1
       58 NAMECALL                         R3 R3 K11 ["dispatch"]
       60 CALL                             R3 -1 0
       61 GETUPVAL                         R3 11
       62 GETUPVAL                         R5 13
       63 LOADB                            R6 0
       64 CALL                             R5 1 -1
       65 NAMECALL                         R3 R3 K11 ["dispatch"]
       67 CALL                             R3 -1 0
       68 RETURN                           R0 0

PROTO_11:
        0 JUMPIFNOT                        R0 ; [+240]
        1 GETTABLEKS                       R1 R0 K0 ["operationId"]
        3 JUMPIFNOT                        R1 ; [+237]
        4 GETTABLEKS                       R1 R0 K0 ["operationId"]
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["shouldDebugWarnings"]
       11 CALL                             R3 0 1
       12 JUMPIFNOT                        R3 ; [+5]
       13 GETIMPORT                        R3 K3 [warn]
       15 LOADK                            R4 K4 ["operationId received for UGC bundle upload:"]
       16 MOVE                             R5 R1
       17 CALL                             R3 2 0
       18 GETUPVAL                         R3 2
       19 CALL                             R3 0 1
       20 JUMPIFNOT                        R3 ; [+11]
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R3 R3 K5 ["UGCUploadRequestOperationIdEvent"]
       24 GETUPVAL                         R4 3
       25 GETTABLEKS                       R4 R4 K6 ["Status"]
       27 GETTABLEKS                       R4 R4 K7 ["Success"]
       29 GETUPVAL                         R5 4
       30 MOVE                             R6 R1
       31 CALL                             R3 3 0
       32 GETUPVAL                         R3 5
       33 CALL                             R3 0 1
       34 JUMPIF                           R3 ; [+5]
       35 GETUPVAL                         R3 6
       36 GETTABLEKS                       R3 R3 K8 ["sanitizeForValidation"]
       38 GETUPVAL                         R4 7
       39 CALL                             R3 1 0
       40 LOADNIL                          R3
       41 GETUPVAL                         R4 5
       42 CALL                             R4 0 1
       43 JUMPIFNOT                        R4 ; [+2]
       44 GETUPVAL                         R3 8
       45 JUMP                             ; [+41]
       46 GETUPVAL                         R4 6
       47 GETTABLEKS                       R4 R4 K9 ["isUGCBodyBundleType"]
       49 GETUPVAL                         R5 9
       50 CALL                             R4 1 1
       51 JUMPIFNOT                        R4 ; [+12]
       52 GETUPVAL                         R4 10
       53 GETTABLEKS                       R4 R4 K10 ["util"]
       55 GETTABLEKS                       R4 R4 K11 ["createUGCBodyPartFolders"]
       57 GETUPVAL                         R5 7
       58 GETUPVAL                         R6 11
       59 GETUPVAL                         R7 4
       60 LOADB                            R8 1
       61 CALL                             R4 4 1
       62 MOVE                             R3 R4
       63 JUMP                             ; [+23]
       64 GETUPVAL                         R4 6
       65 GETTABLEKS                       R4 R4 K12 ["isAnimationBundleType"]
       67 GETUPVAL                         R5 9
       68 CALL                             R4 1 1
       69 JUMPIFNOT                        R4 ; [+9]
       70 GETUPVAL                         R4 12
       71 GETTABLEKS                       R4 R4 K13 ["createAvatarAnimationsPartFolders"]
       73 GETUPVAL                         R5 7
       74 GETUPVAL                         R6 11
       75 GETUPVAL                         R7 9
       76 CALL                             R4 3 1
       77 MOVE                             R3 R4
       78 JUMP                             ; [+8]
       79 GETUPVAL                         R4 6
       80 GETTABLEKS                       R4 R4 K14 ["createUGCShoesPartFolders"]
       82 GETUPVAL                         R5 7
       83 GETUPVAL                         R6 11
       84 GETUPVAL                         R7 9
       85 CALL                             R4 3 1
       86 MOVE                             R3 R4
       87 GETUPVAL                         R4 13
       88 GETUPVAL                         R6 14
       89 LOADK                            R7 K15 [0.05]
       90 GETUPVAL                         R8 15
       91 LOADK                            R10 K16 ["AssetConfig"]
       92 LOADK                            R11 K17 ["BundleUploadStepNumber"]
       93 DUPTABLE                         R12 K22 [{["currentStep"] = 2, ["totalSteps"] = 4}]
       94 NAMECALL                         R8 R8 K23 ["getText"]
       96 CALL                             R8 4 1
       97 GETUPVAL                         R9 15
       98 LOADK                            R11 K16 ["AssetConfig"]
       99 GETUPVAL                         R13 16
      100 GETTABLEKS                       R13 R13 K24 ["bundleUploadAssetsStep"]
      102 GETUPVAL                         R14 4
      103 GETTABLE                         R12 R13 R14
      104 NAMECALL                         R9 R9 K23 ["getText"]
      106 CALL                             R9 3 -1
      107 CALL                             R6 -1 -1
      108 NAMECALL                         R4 R4 K25 ["dispatch"]
      110 CALL                             R4 -1 0
      111 GETUPVAL                         R4 2
      112 CALL                             R4 0 1
      113 JUMPIFNOT                        R4 ; [+11]
      114 GETUPVAL                         R4 3
      115 GETTABLEKS                       R4 R4 K26 ["UGCUploadAssetsEvent"]
      117 GETUPVAL                         R5 3
      118 GETTABLEKS                       R5 R5 K6 ["Status"]
      120 GETTABLEKS                       R5 R5 K27 ["Start"]
      122 GETUPVAL                         R6 4
      123 MOVE                             R7 R1
      124 CALL                             R4 3 0
      125 GETIMPORT                        R4 K31 [Enum.AssetCreatorType.User]
      127 MOVE                             R5 R2
      128 GETUPVAL                         R6 13
      129 NAMECALL                         R6 R6 K32 ["getState"]
      131 CALL                             R6 1 1
      132 GETTABLEKS                       R6 R6 K33 ["groupBundlesUploadEnabledForUser"]
      134 JUMPIFNOT                        R6 ; [+6]
      135 GETUPVAL                         R7 17
      136 JUMPIFEQKNIL                     R7 ; [+4]
      138 GETIMPORT                        R4 K35 [Enum.AssetCreatorType.Group]
      140 GETUPVAL                         R5 17
      141 NEWTABLE                         R7 0 0
      143 LOADN                            R8 0
      144 NEWTABLE                         R9 0 0
      146 GETIMPORT                        R10 K37 [pairs]
      148 MOVE                             R11 R3
      149 CALL                             R10 1 3
      150 FORGPREP_NEXT                    R10
      151 GETUPVAL                         R16 18
      152 GETUPVAL                         R17 15
      153 CALL                             R16 1 1
      154 GETTABLE                         R15 R16 R13
      155 JUMPIF                           R15 ; [+2]
      156 GETTABLEKS                       R15 R13 K38 ["Name"]
      158 ADDK                             R8 R8 K39 [1]
      159 LOADK                            R16 K40 ["%* - %*"]
      160 GETUPVAL                         R18 19
      161 MOVE                             R19 R15
      162 NAMECALL                         R16 R16 K41 ["format"]
      164 CALL                             R16 3 1
      165 MOVE                             R18 R9
      166 GETUPVAL                         R19 20
      167 GETTABLEKS                       R19 R19 K42 ["new"]
      169 NEWCLOSURE                       R20 P0
      170 CAPTURE                          UPVAL U21
      171 CAPTURE                          VAL R14
      172 CAPTURE                          VAL R1
      173 CAPTURE                          REF R4
      174 CAPTURE                          REF R5
      175 CAPTURE                          VAL R13
      176 CAPTURE                          VAL R16
      177 CAPTURE                          UPVAL U22
      178 CAPTURE                          UPVAL U1
      179 CAPTURE                          UPVAL U23
      180 CAPTURE                          UPVAL U3
      181 CAPTURE                          VAL R7
      182 CAPTURE                          UPVAL U13
      183 CAPTURE                          UPVAL U14
      184 CAPTURE                          REF R8
      185 CAPTURE                          UPVAL U15
      186 CAPTURE                          UPVAL U16
      187 CAPTURE                          UPVAL U4
      188 CALL                             R19 1 -1
      189 FASTCALL                         TABLE_INSERT ; [+2]
      190 GETIMPORT                        R17 K45 [table.insert]
      192 CALL                             R17 -1 0
      193 FORGLOOP                         R10 2 ; [-43]
      195 GETUPVAL                         R10 20
      196 GETTABLEKS                       R10 R10 K46 ["all"]
      198 MOVE                             R11 R9
      199 CALL                             R10 1 1
      200 NEWCLOSURE                       R12 P1
      201 CAPTURE                          REF R8
      202 CAPTURE                          VAL R7
      203 CAPTURE                          UPVAL U2
      204 CAPTURE                          UPVAL U3
      205 CAPTURE                          UPVAL U4
      206 CAPTURE                          VAL R1
      207 CAPTURE                          UPVAL U13
      208 CAPTURE                          UPVAL U24
      209 CAPTURE                          UPVAL U25
      210 CAPTURE                          UPVAL U9
      211 CAPTURE                          UPVAL U19
      212 CAPTURE                          UPVAL U22
      213 CAPTURE                          UPVAL U15
      214 CAPTURE                          UPVAL U26
      215 CAPTURE                          UPVAL U27
      216 CAPTURE                          UPVAL U1
      217 CAPTURE                          UPVAL U28
      218 CAPTURE                          UPVAL U16
      219 CAPTURE                          UPVAL U29
      220 CAPTURE                          UPVAL U30
      221 NEWCLOSURE                       R13 P2
      222 CAPTURE                          UPVAL U2
      223 CAPTURE                          UPVAL U3
      224 CAPTURE                          UPVAL U4
      225 CAPTURE                          VAL R1
      226 CAPTURE                          UPVAL U1
      227 CAPTURE                          UPVAL U31
      228 CAPTURE                          UPVAL U32
      229 CAPTURE                          UPVAL U15
      230 CAPTURE                          UPVAL U16
      231 CAPTURE                          UPVAL U29
      232 CAPTURE                          UPVAL U26
      233 CAPTURE                          UPVAL U13
      234 CAPTURE                          UPVAL U28
      235 CAPTURE                          UPVAL U30
      236 NAMECALL                         R10 R10 K47 ["andThen"]
      238 CALL                             R10 3 0
      239 CLOSEUPVALS                      R4
      240 RETURN                           R0 0
      241 GETUPVAL                         R1 1
      242 GETTABLEKS                       R1 R1 K1 ["shouldDebugWarnings"]
      244 CALL                             R1 0 1
      245 JUMPIFNOT                        R1 ; [+5]
      246 GETIMPORT                        R1 K3 [warn]
      248 LOADK                            R2 K48 ["Unexpected UGCBundleUploadRequest response:"]
      249 MOVE                             R3 R0
      250 CALL                             R1 2 0
      251 GETUPVAL                         R1 2
      252 CALL                             R1 0 1
      253 JUMPIFNOT                        R1 ; [+14]
      254 GETUPVAL                         R1 3
      255 GETTABLEKS                       R1 R1 K5 ["UGCUploadRequestOperationIdEvent"]
      257 GETUPVAL                         R2 3
      258 GETTABLEKS                       R2 R2 K6 ["Status"]
      260 GETTABLEKS                       R2 R2 K49 ["Failure"]
      262 GETUPVAL                         R3 4
      263 LOADNIL                          R4
      264 GETUPVAL                         R5 33
      265 MOVE                             R6 R0
      266 CALL                             R5 1 1
      267 CALL                             R1 4 0
      268 GETUPVAL                         R1 13
      269 GETUPVAL                         R3 28
      270 GETUPVAL                         R5 15
      271 LOADK                            R7 K16 ["AssetConfig"]
      272 LOADK                            R8 K50 ["ValidationErrorUnknown"]
      273 NAMECALL                         R5 R5 K23 ["getText"]
      275 CALL                             R5 3 1
      276 GETUPVAL                         R6 29
      277 GETUPVAL                         R7 26
      278 GETUPVAL                         R8 15
      279 CALL                             R6 2 1
      280 CONCAT                           R4 R5 R6
      281 CALL                             R3 1 -1
      282 NAMECALL                         R1 R1 K25 ["dispatch"]
      284 CALL                             R1 -1 0
      285 GETUPVAL                         R1 13
      286 GETUPVAL                         R3 30
      287 LOADB                            R4 0
      288 CALL                             R3 1 -1
      289 NAMECALL                         R1 R1 K25 ["dispatch"]
      291 CALL                             R1 -1 0
      292 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 MOVE                             R4 R0
        7 GETUPVAL                         R5 4
        8 GETUPVAL                         R6 5
        9 CALL                             R1 5 0
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 1
       12 GETUPVAL                         R2 2
       13 GETUPVAL                         R3 3
       14 MOVE                             R4 R0
       15 GETUPVAL                         R5 4
       16 GETUPVAL                         R6 5
       17 CALL                             R1 5 0
       18 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 2
        3 GETTABLEKS                       R4 R4 K0 ["UGC_BUNDLE_TYPE_TO_BUNDLE_TYPE"]
        5 GETUPVAL                         R5 3
        6 GETTABLEKS                       R5 R5 K1 ["Name"]
        8 GETTABLE                         R3 R4 R5
        9 GETTABLEKS                       R3 R3 K2 ["Value"]
       11 NAMECALL                         R0 R0 K3 ["GetBundleUploadParts"]
       13 CALL                             R0 3 -1
       14 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getAvatarAssetTypeAsString"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 2
        6 NAMECALL                         R2 R2 K1 ["Clone"]
        8 CALL                             R2 1 1
        9 LOADNIL                          R3
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K2 ["getBodyScaleValues"]
       13 MOVE                             R5 R2
       14 CALL                             R4 1 1
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K3 ["getBodyColorSet"]
       18 MOVE                             R6 R2
       19 CALL                             R5 1 1
       20 GETUPVAL                         R7 3
       21 JUMPIFNOT                        R7 ; [+9]
       22 GETUPVAL                         R6 3
       23 LOADN                            R8 1
       24 GETUPVAL                         R9 4
       25 GETTABLEKS                       R9 R9 K4 ["NAME_CHARACTER_LIMIT"]
       27 NAMECALL                         R6 R6 K5 ["sub"]
       29 CALL                             R6 3 1
       30 JUMP                             ; [+1]
       31 LOADK                            R6 K6 [""]
       32 SETUPVAL                         R6 3
       33 GETUPVAL                         R7 5
       34 JUMPIFNOT                        R7 ; [+9]
       35 GETUPVAL                         R6 5
       36 LOADN                            R8 1
       37 GETUPVAL                         R9 4
       38 GETTABLEKS                       R9 R9 K7 ["DESCRIPTION_CHARACTER_LIMIT"]
       40 NAMECALL                         R6 R6 K5 ["sub"]
       42 CALL                             R6 3 1
       43 JUMP                             ; [+1]
       44 LOADK                            R6 K6 [""]
       45 SETUPVAL                         R6 5
       46 NEWCLOSURE                       R6 P0
       47 CAPTURE                          UPVAL U6
       48 CAPTURE                          UPVAL U7
       49 CAPTURE                          UPVAL U8
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          VAL R1
       52 CAPTURE                          UPVAL U10
       53 CAPTURE                          UPVAL U0
       54 CAPTURE                          VAL R2
       55 CAPTURE                          REF R3
       56 CAPTURE                          UPVAL U1
       57 CAPTURE                          UPVAL U11
       58 CAPTURE                          UPVAL U12
       59 CAPTURE                          UPVAL U13
       60 CAPTURE                          VAL R0
       61 CAPTURE                          UPVAL U14
       62 CAPTURE                          UPVAL U15
       63 CAPTURE                          UPVAL U16
       64 CAPTURE                          UPVAL U17
       65 CAPTURE                          UPVAL U18
       66 CAPTURE                          UPVAL U3
       67 CAPTURE                          UPVAL U19
       68 CAPTURE                          UPVAL U20
       69 CAPTURE                          UPVAL U5
       70 CAPTURE                          UPVAL U21
       71 CAPTURE                          UPVAL U22
       72 CAPTURE                          UPVAL U23
       73 CAPTURE                          UPVAL U24
       74 CAPTURE                          UPVAL U25
       75 CAPTURE                          UPVAL U26
       76 CAPTURE                          UPVAL U27
       77 CAPTURE                          UPVAL U28
       78 CAPTURE                          UPVAL U29
       79 CAPTURE                          UPVAL U30
       80 CAPTURE                          UPVAL U31
       81 NEWCLOSURE                       R7 P1
       82 CAPTURE                          UPVAL U8
       83 CAPTURE                          UPVAL U32
       84 CAPTURE                          VAL R0
       85 CAPTURE                          UPVAL U15
       86 CAPTURE                          VAL R1
       87 CAPTURE                          UPVAL U24
       88 GETUPVAL                         R10 14
       89 LOADN                            R11 0
       90 GETUPVAL                         R12 15
       91 LOADK                            R14 K8 ["AssetConfig"]
       92 LOADK                            R15 K9 ["BundleUploadStepNumber"]
       93 DUPTABLE                         R16 K14 [{["currentStep"] = 1, ["totalSteps"] = 4}]
       94 NAMECALL                         R12 R12 K15 ["getText"]
       96 CALL                             R12 4 1
       97 GETUPVAL                         R13 15
       98 LOADK                            R15 K8 ["AssetConfig"]
       99 LOADK                            R16 K16 ["BundleUploadPrepareStep"]
      100 NAMECALL                         R13 R13 K15 ["getText"]
      102 CALL                             R13 3 -1
      103 CALL                             R10 -1 -1
      104 NAMECALL                         R8 R0 K17 ["dispatch"]
      106 CALL                             R8 -1 0
      107 GETUPVAL                         R10 33
      108 GETUPVAL                         R11 4
      109 GETTABLEKS                       R11 R11 K18 ["SCREENS"]
      111 GETTABLEKS                       R11 R11 K19 ["UPLOADING_ASSET"]
      113 CALL                             R10 1 -1
      114 NAMECALL                         R8 R0 K17 ["dispatch"]
      116 CALL                             R8 -1 0
      117 LOADNIL                          R8
      118 GETUPVAL                         R9 10
      119 CALL                             R9 0 1
      120 JUMPIFNOT                        R9 ; [+41]
      121 NEWCLOSURE                       R10 P2
      122 CAPTURE                          UPVAL U34
      123 CAPTURE                          VAL R2
      124 CAPTURE                          UPVAL U4
      125 CAPTURE                          UPVAL U1
      126 FASTPCALL                        pcall 1 ; [+2]
      127 GETIMPORT                        R9 K21 [pcall]
      129 CALL                             R9 1 2
      130 JUMPIFNOT                        R9 ; [+25]
      131 NEWTABLE                         R3 0 0
      133 NEWTABLE                         R8 0 0
      135 MOVE                             R11 R10
      136 LOADNIL                          R12
      137 LOADNIL                          R13
      138 FORGPREP                         R11
      139 GETIMPORT                        R16 K24 [Enum.AssetType]
      141 GETTABLEKS                       R18 R15 K25 ["assetTypeId"]
      143 NAMECALL                         R16 R16 K26 ["FromValue"]
      145 CALL                             R16 2 1
      146 GETTABLEKS                       R17 R15 K27 ["instances"]
      148 SETTABLE                         R17 R3 R16
      149 GETTABLEKS                       R17 R16 K28 ["Name"]
      151 LOADN                            R18 1
      152 SETTABLE                         R18 R8 R17
      153 FORGLOOP                         R11 2 ; [-15]
      155 JUMP                             ; [+14]
      156 GETIMPORT                        R11 K30 [warn]
      158 LOADK                            R12 K31 ["GetBundleUploadParts failed:"]
      159 MOVE                             R13 R10
      160 CALL                             R11 2 0
      161 JUMP                             ; [+8]
      162 GETUPVAL                         R9 0
      163 GETTABLEKS                       R9 R9 K32 ["getUGCBundleAssetQuantities"]
      165 MOVE                             R10 R2
      166 GETUPVAL                         R11 12
      167 GETUPVAL                         R12 1
      168 CALL                             R9 3 1
      169 MOVE                             R8 R9
      170 JUMPIFNOTEQKNIL                  R8 ; [+25]
      172 GETUPVAL                         R11 26
      173 GETUPVAL                         R13 15
      174 LOADK                            R15 K8 ["AssetConfig"]
      175 LOADK                            R16 K33 ["ValidationErrorUnknown"]
      176 NAMECALL                         R13 R13 K15 ["getText"]
      178 CALL                             R13 3 1
      179 GETUPVAL                         R14 27
      180 GETUPVAL                         R15 24
      181 GETUPVAL                         R16 15
      182 CALL                             R14 2 1
      183 CONCAT                           R12 R13 R14
      184 CALL                             R11 1 -1
      185 NAMECALL                         R9 R0 K17 ["dispatch"]
      187 CALL                             R9 -1 0
      188 GETUPVAL                         R11 28
      189 LOADB                            R12 0
      190 CALL                             R11 1 -1
      191 NAMECALL                         R9 R0 K17 ["dispatch"]
      193 CALL                             R9 -1 0
      194 CLOSEUPVALS                      R3
      195 RETURN                           R0 0
      196 GETUPVAL                         R9 8
      197 CALL                             R9 0 1
      198 JUMPIFNOT                        R9 ; [+10]
      199 GETUPVAL                         R9 9
      200 GETTABLEKS                       R9 R9 K34 ["UGCUploadRequestOperationIdEvent"]
      202 GETUPVAL                         R10 9
      203 GETTABLEKS                       R10 R10 K35 ["Status"]
      205 GETTABLEKS                       R10 R10 K36 ["Start"]
      207 MOVE                             R11 R1
      208 CALL                             R9 2 0
      209 GETUPVAL                         R9 23
      210 GETUPVAL                         R11 1
      211 MOVE                             R12 R8
      212 GETUPVAL                         R13 3
      213 GETUPVAL                         R14 5
      214 MOVE                             R15 R4
      215 MOVE                             R16 R5
      216 GETUPVAL                         R17 17
      217 GETUPVAL                         R18 35
      218 NAMECALL                         R9 R9 K37 ["postBundleCreationContext"]
      220 CALL                             R9 9 1
      221 MOVE                             R11 R6
      222 MOVE                             R12 R7
      223 NAMECALL                         R9 R9 K38 ["andThen"]
      225 CALL                             R9 3 -1
      226 CLOSEUPVALS                      R3
      227 RETURN                           R9 -1

PROTO_15:
        0 NEWCLOSURE                       R12 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R2
        3 CAPTURE                          VAL R1
        4 CAPTURE                          REF R3
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          REF R4
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          VAL R5
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 CAPTURE                          VAL R6
       17 CAPTURE                          UPVAL U10
       18 CAPTURE                          VAL R10
       19 CAPTURE                          UPVAL U11
       20 CAPTURE                          UPVAL U12
       21 CAPTURE                          VAL R9
       22 CAPTURE                          UPVAL U13
       23 CAPTURE                          UPVAL U14
       24 CAPTURE                          VAL R0
       25 CAPTURE                          VAL R7
       26 CAPTURE                          VAL R8
       27 CAPTURE                          UPVAL U15
       28 CAPTURE                          UPVAL U16
       29 CAPTURE                          UPVAL U17
       30 CAPTURE                          UPVAL U18
       31 CAPTURE                          UPVAL U19
       32 CAPTURE                          UPVAL U20
       33 CAPTURE                          UPVAL U21
       34 CAPTURE                          UPVAL U22
       35 CAPTURE                          UPVAL U23
       36 CAPTURE                          VAL R11
       37 CLOSEUPVALS                      R3
       38 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["LocalizationService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Toolbox"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R2 R1 K8 ["Src"]
       15 GETTABLEKS                       R2 R2 K9 ["Actions"]
       17 GETIMPORT                        R3 K11 [require]
       19 GETTABLEKS                       R4 R2 K12 ["NetworkError"]
       21 CALL                             R3 1 1
       22 GETIMPORT                        R4 K11 [require]
       24 GETTABLEKS                       R5 R2 K13 ["SetCurrentScreen"]
       26 CALL                             R4 1 1
       27 GETIMPORT                        R5 K11 [require]
       29 GETTABLEKS                       R6 R2 K14 ["UploadResult"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K11 [require]
       34 GETTABLEKS                       R7 R2 K15 ["SetProgressBarInfo"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K11 [require]
       39 GETTABLEKS                       R8 R1 K8 ["Src"]
       41 GETTABLEKS                       R8 R8 K16 ["Localization"]
       43 GETTABLEKS                       R8 R8 K17 ["getLocalizedAssetTextMap"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R1 K8 ["Src"]
       48 GETTABLEKS                       R8 R8 K18 ["Networking"]
       50 GETTABLEKS                       R8 R8 K19 ["Requests"]
       52 GETIMPORT                        R9 K11 [require]
       54 GETTABLEKS                       R10 R8 K20 ["UGCCreateBundleRequest"]
       56 CALL                             R9 1 1
       57 GETTABLEKS                       R10 R1 K8 ["Src"]
       59 GETTABLEKS                       R10 R10 K21 ["Util"]
       61 GETIMPORT                        R11 K11 [require]
       63 GETTABLEKS                       R12 R10 K22 ["Analytics"]
       65 GETTABLEKS                       R12 R12 K22 ["Analytics"]
       67 CALL                             R11 1 1
       68 GETIMPORT                        R12 K11 [require]
       70 GETTABLEKS                       R13 R10 K23 ["AssetConfigConstants"]
       72 CALL                             R12 1 1
       73 GETIMPORT                        R13 K11 [require]
       75 GETTABLEKS                       R14 R10 K24 ["AssetConfigUtil"]
       77 CALL                             R13 1 1
       78 GETIMPORT                        R14 K11 [require]
       80 GETTABLEKS                       R15 R10 K25 ["AnimationConfigUtil"]
       82 CALL                             R14 1 1
       83 GETIMPORT                        R15 K11 [require]
       85 GETTABLEKS                       R16 R10 K26 ["DebugFlags"]
       87 CALL                             R15 1 1
       88 GETIMPORT                        R16 K11 [require]
       90 GETTABLEKS                       R17 R10 K27 ["extractPublishValidationRejection"]
       92 CALL                             R16 1 1
       93 GETIMPORT                        R17 K11 [require]
       95 GETTABLEKS                       R18 R10 K28 ["Services"]
       97 CALL                             R17 1 1
       98 GETTABLEKS                       R17 R17 K3 ["GetService"]
      100 LOADK                            R18 K29 ["AssetQualityService"]
      101 CALL                             R17 1 1
      102 GETIMPORT                        R18 K11 [require]
      104 GETTABLEKS                       R19 R10 K30 ["getUserId"]
      106 CALL                             R18 1 1
      107 GETTABLEKS                       R19 R1 K31 ["Packages"]
      109 GETIMPORT                        R20 K11 [require]
      111 GETTABLEKS                       R21 R19 K32 ["Framework"]
      113 CALL                             R20 1 1
      114 GETTABLEKS                       R20 R20 K21 ["Util"]
      116 GETTABLEKS                       R20 R20 K33 ["Promise"]
      118 GETIMPORT                        R21 K11 [require]
      120 GETTABLEKS                       R22 R19 K34 ["UGCValidation"]
      122 CALL                             R21 1 1
      123 GETIMPORT                        R22 K11 [require]
      125 GETTABLEKS                       R23 R10 K35 ["SharedFlags"]
      127 GETTABLEKS                       R23 R23 K36 ["getFFlagEnableUGCUploadFlowAnalytics"]
      129 CALL                             R22 1 1
      130 GETIMPORT                        R23 K11 [require]
      132 GETTABLEKS                       R24 R1 K8 ["Src"]
      134 GETTABLEKS                       R24 R24 K37 ["Flags"]
      136 GETTABLEKS                       R24 R24 K38 ["getFFlagToolboxParsePublishValidationErrors"]
      138 CALL                             R23 1 1
      139 GETIMPORT                        R24 K11 [require]
      141 GETTABLEKS                       R25 R10 K39 ["getRobuxMessageToAppend"]
      143 CALL                             R24 1 1
      144 GETIMPORT                        R25 K11 [require]
      146 GETTABLEKS                       R26 R1 K8 ["Src"]
      148 GETTABLEKS                       R26 R26 K37 ["Flags"]
      150 GETTABLEKS                       R26 R26 K40 ["getEngineFeatureUGCValidationConsumerEntrypoint"]
      152 CALL                             R25 1 1
      153 DUPTABLE                         R26 K43 [{"bundlePartsUploadError", "bundleUploadAssetsStep"}]
      154 DUPTABLE                         R27 K49 [{["Body"] = "BundlePartsUploadError", ["DynamicHead"] = "BundlePartsUploadError", ["Shoes"] = "ShoesBundlePartsUploadError"}]
      155 SETTABLEKS                       R27 R26 K41 ["bundlePartsUploadError"]
      157 DUPTABLE                         R27 K52 [{["Body"] = "BundleUploadAssetsStep", ["DynamicHead"] = "BundleUploadAssetsStep", ["Shoes"] = "ShoesBundleUploadAssetsStep"}]
      158 SETTABLEKS                       R27 R26 K42 ["bundleUploadAssetsStep"]
      160 GETTABLEKS                       R27 R26 K41 ["bundlePartsUploadError"]
      162 LOADK                            R28 K53 ["AvatarAnimationsBundlePartsUploadError"]
      163 SETTABLEKS                       R28 R27 K54 ["AvatarAnimations"]
      165 GETTABLEKS                       R27 R26 K42 ["bundleUploadAssetsStep"]
      167 LOADK                            R28 K55 ["AvatarAnimationsBundleUploadAssetsStep"]
      168 SETTABLEKS                       R28 R27 K54 ["AvatarAnimations"]
      170 DUPCLOSURE                       R27 K56 [PROTO_0]
      171 DUPCLOSURE                       R28 K57 [PROTO_1]
      172 DUPCLOSURE                       R29 K58 [PROTO_2]
      173 DUPCLOSURE                       R30 K59 [PROTO_3]
      174 DUPCLOSURE                       R31 K60 [PROTO_4]
      175 DUPCLOSURE                       R32 K61 [PROTO_5]
      176 CAPTURE                          VAL R24
      177 CAPTURE                          VAL R22
      178 CAPTURE                          VAL R11
      179 CAPTURE                          VAL R27
      180 CAPTURE                          VAL R15
      181 CAPTURE                          VAL R3
      182 CAPTURE                          VAL R5
      183 DUPCLOSURE                       R33 K62 [PROTO_15]
      184 CAPTURE                          VAL R13
      185 CAPTURE                          VAL R12
      186 CAPTURE                          VAL R18
      187 CAPTURE                          VAL R15
      188 CAPTURE                          VAL R22
      189 CAPTURE                          VAL R11
      190 CAPTURE                          VAL R25
      191 CAPTURE                          VAL R21
      192 CAPTURE                          VAL R14
      193 CAPTURE                          VAL R6
      194 CAPTURE                          VAL R26
      195 CAPTURE                          VAL R7
      196 CAPTURE                          VAL R20
      197 CAPTURE                          VAL R31
      198 CAPTURE                          VAL R9
      199 CAPTURE                          VAL R3
      200 CAPTURE                          VAL R24
      201 CAPTURE                          VAL R5
      202 CAPTURE                          VAL R23
      203 CAPTURE                          VAL R16
      204 CAPTURE                          VAL R27
      205 CAPTURE                          VAL R32
      206 CAPTURE                          VAL R4
      207 CAPTURE                          VAL R17
      208 RETURN                           R33 1
