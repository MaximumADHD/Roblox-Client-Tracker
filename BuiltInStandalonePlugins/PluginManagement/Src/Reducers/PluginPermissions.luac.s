PROTO_0:
        0 NEWTABLE                         R2 0 0
        2 LENGTH                           R3 R0
        3 LOADN                            R4 1
        4 JUMPIFNOTLT                      R4 R3 ; [+16]
        6 LENGTH                           R5 R0
        7 LOADN                            R3 1
        8 LOADN                            R4 -1
        9 FORNPREP                         R3
       10 JUMPIFNOT                        R1 ; [+4]
       11 JUMPIFNOT                        R1 ; [+7]
       12 LENGTH                           R6 R0
       13 JUMPIFEQ                         R5 R6 ; [+5]
       15 LENGTH                           R7 R2
       16 ADDK                             R6 R7 K0 [1]
       17 GETTABLE                         R7 R0 R5
       18 SETTABLE                         R7 R2 R6
       19 FORNLOOP                         R3
       20 RETURN                           R2 1
       21 MOVE                             R2 R0
       22 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["data"]
        2 GETTABLEKS                       R2 R2 K1 ["domain"]
        4 JUMPIFNOT                        R2 ; [+5]
        5 GETTABLEKS                       R2 R1 K0 ["data"]
        7 GETTABLEKS                       R2 R2 K1 ["domain"]
        9 JUMPIF                           R2 ; [+2]
       10 LOADB                            R2 0
       11 RETURN                           R2 1
       12 GETIMPORT                        R2 K4 [table.concat]
       14 GETUPVAL                         R3 0
       15 GETIMPORT                        R4 K7 [string.split]
       17 GETTABLEKS                       R5 R0 K0 ["data"]
       19 GETTABLEKS                       R5 R5 K1 ["domain"]
       21 LOADK                            R6 K8 ["."]
       22 CALL                             R4 2 1
       23 LOADB                            R5 1
       24 CALL                             R3 2 1
       25 LOADK                            R4 K8 ["."]
       26 CALL                             R2 2 1
       27 GETIMPORT                        R3 K4 [table.concat]
       29 GETUPVAL                         R4 0
       30 GETIMPORT                        R5 K7 [string.split]
       32 GETTABLEKS                       R6 R1 K0 ["data"]
       34 GETTABLEKS                       R6 R6 K1 ["domain"]
       36 LOADK                            R7 K8 ["."]
       37 CALL                             R5 2 1
       38 LOADB                            R6 1
       39 CALL                             R4 2 1
       40 LOADK                            R5 K8 ["."]
       41 CALL                             R3 2 1
       42 JUMPIFLT                         R2 R3 ; [+2]
       44 LOADB                            R4 0 +1
       45 LOADB                            R4 1
       46 RETURN                           R4 1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K1 [pairs]
        4 GETTABLEKS                       R4 R1 K2 ["permissions"]
        6 CALL                             R3 1 3
        7 FORGPREP_NEXT                    R3
        8 FASTCALL1                        TONUMBER R6 ; [+3]
        9 MOVE                             R9 R6
       10 GETIMPORT                        R8 K4 [tonumber]
       12 CALL                             R8 1 1
       13 NEWTABLE                         R9 0 0
       15 NEWTABLE                         R10 0 0
       17 LOADN                            R11 0
       18 LOADN                            R12 0
       19 LOADNIL                          R13
       20 NEWTABLE                         R14 0 0
       22 LOADNIL                          R15
       23 GETIMPORT                        R16 K6 [ipairs]
       25 MOVE                             R17 R7
       26 CALL                             R16 1 3
       27 FORGPREP_INEXT                   R16
       28 GETTABLEKS                       R21 R20 K7 ["Type"]
       30 GETUPVAL                         R22 0
       31 GETTABLEKS                       R22 R22 K8 ["PERMISSION_TYPES"]
       33 GETTABLEKS                       R22 R22 K9 ["HttpService"]
       35 JUMPIFNOTEQ                      R21 R22 ; [+21]
       37 GETUPVAL                         R21 1
       38 GETTABLEKS                       R21 R21 K10 ["fromUserData"]
       40 MOVE                             R22 R20
       41 MOVE                             R23 R19
       42 CALL                             R21 2 1
       43 GETTABLEKS                       R22 R21 K11 ["allowed"]
       45 JUMPIFNOT                        R22 ; [+2]
       46 ADDK                             R11 R11 K12 [1]
       47 JUMP                             ; [+1]
       48 ADDK                             R12 R12 K12 [1]
       49 FASTCALL2                        TABLE_INSERT R9 R21 ; [+5]
       51 MOVE                             R23 R9
       52 MOVE                             R24 R21
       53 GETIMPORT                        R22 K15 [table.insert]
       55 CALL                             R22 2 0
       56 JUMP                             ; [+88]
       57 GETTABLEKS                       R21 R20 K7 ["Type"]
       59 GETUPVAL                         R22 0
       60 GETTABLEKS                       R22 R22 K8 ["PERMISSION_TYPES"]
       62 GETTABLEKS                       R22 R22 K16 ["ScriptInjection"]
       64 JUMPIFNOTEQ                      R21 R22 ; [+35]
       66 GETUPVAL                         R21 1
       67 GETTABLEKS                       R21 R21 K10 ["fromUserData"]
       69 MOVE                             R22 R20
       70 MOVE                             R23 R19
       71 CALL                             R21 2 1
       72 JUMPIFNOTEQKNIL                  R13 ; [+11]
       74 GETTABLEKS                       R13 R21 K11 ["allowed"]
       76 FASTCALL2                        TABLE_INSERT R10 R21 ; [+5]
       78 MOVE                             R23 R10
       79 MOVE                             R24 R21
       80 GETIMPORT                        R22 K15 [table.insert]
       82 CALL                             R22 2 0
       83 JUMP                             ; [+61]
       84 LOADB                            R23 0
       85 LOADK                            R25 K17 ["Only one script injection permission is allowed. "]
       86 LOADK                            R26 K18 ["Uninstall and reinstall plugin "]
       87 FASTCALL1                        TOSTRING R8 ; [+3]
       88 MOVE                             R28 R8
       89 GETIMPORT                        R27 K20 [tostring]
       91 CALL                             R27 1 1
       92 LOADK                            R28 K21 [" to reset permissions."]
       93 CONCAT                           R24 R25 R28
       94 FASTCALL2                        ASSERT R23 R24 ; [+3]
       96 GETIMPORT                        R22 K23 [assert]
       98 CALL                             R22 2 0
       99 JUMP                             ; [+45]
      100 GETUPVAL                         R21 2
      101 CALL                             R21 0 1
      102 JUMPIFNOT                        R21 ; [+42]
      103 GETTABLEKS                       R21 R20 K7 ["Type"]
      105 GETUPVAL                         R22 0
      106 GETTABLEKS                       R22 R22 K8 ["PERMISSION_TYPES"]
      108 GETTABLEKS                       R22 R22 K24 ["AssetCreateUpdate"]
      110 JUMPIFNOTEQ                      R21 R22 ; [+34]
      112 GETUPVAL                         R21 1
      113 GETTABLEKS                       R21 R21 K10 ["fromUserData"]
      115 MOVE                             R22 R20
      116 MOVE                             R23 R19
      117 CALL                             R21 2 1
      118 JUMPIFNOTEQKNIL                  R15 ; [+11]
      120 GETTABLEKS                       R15 R21 K11 ["allowed"]
      122 FASTCALL2                        TABLE_INSERT R14 R21 ; [+5]
      124 MOVE                             R23 R14
      125 MOVE                             R24 R21
      126 GETIMPORT                        R22 K15 [table.insert]
      128 CALL                             R22 2 0
      129 JUMP                             ; [+15]
      130 LOADB                            R23 0
      131 LOADK                            R25 K25 ["Only one asset creation permission is allowed. "]
      132 LOADK                            R26 K18 ["Uninstall and reinstall plugin "]
      133 FASTCALL1                        TOSTRING R8 ; [+3]
      134 MOVE                             R28 R8
      135 GETIMPORT                        R27 K20 [tostring]
      137 CALL                             R27 1 1
      138 LOADK                            R28 K21 [" to reset permissions."]
      139 CONCAT                           R24 R25 R28
      140 FASTCALL2                        ASSERT R23 R24 ; [+3]
      142 GETIMPORT                        R22 K23 [assert]
      144 CALL                             R22 2 0
      145 FORGLOOP                         R16 2 [inext] ; [-118]
      147 GETIMPORT                        R16 K27 [table.sort]
      149 MOVE                             R17 R9
      150 DUPCLOSURE                       R18 K28 [PROTO_1]
      151 CAPTURE                          UPVAL U3
      152 CALL                             R16 2 0
      153 DUPTABLE                         R16 K34 [{"allowedHttpCount", "deniedHttpCount", "allowedScriptInjection", "httpPermissions", "scriptInjectionPermissions"}]
      154 SETTABLEKS                       R11 R16 K29 ["allowedHttpCount"]
      156 SETTABLEKS                       R12 R16 K30 ["deniedHttpCount"]
      158 SETTABLEKS                       R13 R16 K31 ["allowedScriptInjection"]
      160 SETTABLEKS                       R9 R16 K32 ["httpPermissions"]
      162 SETTABLEKS                       R10 R16 K33 ["scriptInjectionPermissions"]
      164 GETUPVAL                         R17 2
      165 CALL                             R17 0 1
      166 JUMPIFNOT                        R17 ; [+4]
      167 SETTABLEKS                       R15 R16 K35 ["allowedAssetCreateUpdate"]
      169 SETTABLEKS                       R14 R16 K36 ["assetCreateUpdatePermissions"]
      171 SETTABLE                         R16 R2 R8
      172 FORGLOOP                         R3 2 ; [-165]
      174 GETUPVAL                         R3 4
      175 GETTABLEKS                       R3 R3 K37 ["Dictionary"]
      177 GETTABLEKS                       R3 R3 K38 ["join"]
      179 MOVE                             R4 R0
      180 MOVE                             R5 R2
      181 CALL                             R3 2 -1
      182 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Cryo"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Rodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Actions"]
       29 GETTABLEKS                       R4 R4 K10 ["SetAllPluginPermissions"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K11 ["Models"]
       38 GETTABLEKS                       R5 R5 K12 ["PermissionInfo"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K4 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K13 ["Util"]
       47 GETTABLEKS                       R6 R6 K14 ["Constants"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K4 [require]
       52 GETTABLEKS                       R7 R0 K8 ["Src"]
       54 GETTABLEKS                       R7 R7 K15 ["Flags"]
       56 GETTABLEKS                       R7 R7 K16 ["getFFlagEnableCreateAssetAsyncPluginPermissions"]
       58 CALL                             R6 1 1
       59 DUPCLOSURE                       R7 K17 [PROTO_0]
       60 GETTABLEKS                       R8 R2 K18 ["createReducer"]
       62 NEWTABLE                         R9 0 0
       64 DUPTABLE                         R10 K19 [{"SetAllPluginPermissions"}]
       65 DUPCLOSURE                       R11 K20 [PROTO_2]
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R1
       71 SETTABLEKS                       R11 R10 K10 ["SetAllPluginPermissions"]
       73 CALL                             R8 2 -1
       74 RETURN                           R8 -1
