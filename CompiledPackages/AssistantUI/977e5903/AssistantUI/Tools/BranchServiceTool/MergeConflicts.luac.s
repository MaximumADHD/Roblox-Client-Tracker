PROTO_0:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTLE                      R2 R1 ; [+3]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETIMPORT                        R2 K2 [utf8.offset]
        7 MOVE                             R3 R0
        8 ADDK                             R4 R1 K3 [1]
        9 CALL                             R2 2 1
       10 JUMPIFNOT                        R2 ; [+12]
       11 LENGTH                           R4 R0
       12 JUMPIFNOTLE                      R2 R4 ; [+10]
       14 LOADN                            R5 1
       15 SUBK                             R6 R2 K3 [1]
       16 FASTCALL3                        STRING_SUB R0 R5 R6
       18 MOVE                             R4 R0
       19 GETIMPORT                        R3 K6 [string.sub]
       21 CALL                             R3 3 1
       22 RETURN                           R3 1
       23 LOADNIL                          R3
       24 RETURN                           R3 1

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R2
        3 RETURN                           R2 1
        4 GETTABLEKS                       R2 R0 K0 ["omitted"]
        6 JUMPIFNOT                        R2 ; [+6]
        7 DUPTABLE                         R2 K6 [{["text"] = "", ["truncated"] = True, ["bytes"]}]
        8 GETTABLEKS                       R3 R0 K7 ["byteLength"]
       10 SETTABLEKS                       R3 R2 K5 ["bytes"]
       12 RETURN                           R2 1
       13 GETTABLEKS                       R3 R0 K1 ["text"]
       15 LENGTH                           R4 R3
       16 JUMPIFNOTLE                      R4 R1 ; [+3]
       18 LOADNIL                          R2
       19 JUMP                             ; [+20]
       20 GETIMPORT                        R4 K10 [utf8.offset]
       22 MOVE                             R5 R3
       23 ADDK                             R6 R1 K11 [1]
       24 CALL                             R4 2 1
       25 JUMPIFNOT                        R4 ; [+13]
       26 LENGTH                           R5 R3
       27 JUMPIFNOTLE                      R4 R5 ; [+11]
       29 LOADN                            R7 1
       30 SUBK                             R8 R4 K11 [1]
       31 FASTCALL3                        STRING_SUB R3 R7 R8
       33 MOVE                             R6 R3
       34 GETIMPORT                        R5 K14 [string.sub]
       36 CALL                             R5 3 1
       37 MOVE                             R2 R5
       38 JUMP                             ; [+1]
       39 LOADNIL                          R2
       40 JUMPIFNOT                        R2 ; [+8]
       41 DUPTABLE                         R3 K15 [{["text"], ["truncated"] = True, ["bytes"]}]
       42 SETTABLEKS                       R2 R3 K1 ["text"]
       44 GETTABLEKS                       R4 R0 K7 ["byteLength"]
       46 SETTABLEKS                       R4 R3 K5 ["bytes"]
       48 RETURN                           R3 1
       49 DUPTABLE                         R3 K16 [{"text"}]
       50 GETTABLEKS                       R4 R0 K1 ["text"]
       52 SETTABLEKS                       R4 R3 K1 ["text"]
       54 RETURN                           R3 1

PROTO_2:
        0 LOADNIL                          R2
        1 GETTABLEKS                       R3 R0 K0 ["attributes"]
        3 JUMPIFNOT                        R3 ; [+35]
        4 NEWTABLE                         R3 0 0
        6 GETTABLEKS                       R4 R0 K0 ["attributes"]
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 DUPTABLE                         R11 K4 [{"key", "branch", "main"}]
       12 GETTABLEKS                       R12 R8 K1 ["key"]
       14 SETTABLEKS                       R12 R11 K1 ["key"]
       16 GETUPVAL                         R12 0
       17 GETTABLEKS                       R13 R8 K5 ["source"]
       19 MOVE                             R14 R1
       20 CALL                             R12 2 1
       21 SETTABLEKS                       R12 R11 K2 ["branch"]
       23 GETUPVAL                         R12 0
       24 GETTABLEKS                       R13 R8 K6 ["target"]
       26 MOVE                             R14 R1
       27 CALL                             R12 2 1
       28 SETTABLEKS                       R12 R11 K3 ["main"]
       30 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       32 MOVE                             R10 R3
       33 GETIMPORT                        R9 K9 [table.insert]
       35 CALL                             R9 2 0
       36 FORGLOOP                         R4 2 ; [-26]
       38 MOVE                             R2 R3
       39 DUPTABLE                         R3 K12 [{"name", "resolution", "branch", "main", "attributes"}]
       40 GETTABLEKS                       R4 R0 K10 ["name"]
       42 SETTABLEKS                       R4 R3 K10 ["name"]
       44 GETTABLEKS                       R4 R0 K11 ["resolution"]
       46 GETTABLEKS                       R4 R4 K13 ["Name"]
       48 SETTABLEKS                       R4 R3 K11 ["resolution"]
       50 GETUPVAL                         R4 0
       51 GETTABLEKS                       R5 R0 K5 ["source"]
       53 MOVE                             R6 R1
       54 CALL                             R4 2 1
       55 SETTABLEKS                       R4 R3 K2 ["branch"]
       57 GETUPVAL                         R4 0
       58 GETTABLEKS                       R5 R0 K6 ["target"]
       60 MOVE                             R6 R1
       61 CALL                             R4 2 1
       62 SETTABLEKS                       R4 R3 K3 ["main"]
       64 SETTABLEKS                       R2 R3 K0 ["attributes"]
       66 RETURN                           R3 1

PROTO_3:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [tostring]
        4 CALL                             R3 1 1
        5 FASTCALL1                        TOSTRING R1 ; [+3]
        6 MOVE                             R5 R1
        7 GETIMPORT                        R4 K1 [tostring]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K1 ["clock"]
        3 CALL                             R2 0 1
        4 ADDK                             R1 R2 K0 [30]
        5 GETUPVAL                         R2 1
        6 NAMECALL                         R2 R2 K2 ["GetMergeStatus"]
        8 CALL                             R2 1 1
        9 GETTABLEKS                       R2 R2 K3 ["Name"]
       11 GETTABLE                         R3 R0 R2
       12 JUMPIFNOT                        R3 ; [+18]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K1 ["clock"]
       16 CALL                             R3 0 1
       17 JUMPIFNOTLT                      R3 R1 ; [+13]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K4 ["wait"]
       22 LOADK                            R4 K5 [0.1]
       23 CALL                             R3 1 0
       24 GETUPVAL                         R3 1
       25 NAMECALL                         R3 R3 K2 ["GetMergeStatus"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R2 R3 K3 ["Name"]
       30 JUMPBACK                         ; [-20]
       31 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMergeStatus"]
        3 CALL                             R0 1 1
        4 GETTABLEKS                       R0 R0 K1 ["Name"]
        6 JUMPIFEQKS                       R0 K2 ["Merging"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 LOADK                            R3 K3 ["No merge is in progress (status %*)"]
       11 MOVE                             R5 R0
       12 NAMECALL                         R3 R3 K4 ["format"]
       14 CALL                             R3 2 1
       15 FASTCALL2                        ASSERT R2 R3 ; [+3]
       17 GETIMPORT                        R1 K6 [assert]
       19 CALL                             R1 2 0
       20 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+15]
        2 GETUPVAL                         R2 0
        3 ADDK                             R1 R2 K0 [10]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["clock"]
        7 CALL                             R2 0 1
        8 SUB                              R0 R1 R2
        9 LOADN                            R1 0
       10 JUMPIFNOTLT                      R1 R0 ; [+6]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K2 ["wait"]
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 GETUPVAL                         R0 1
       18 GETTABLEKS                       R0 R0 K1 ["clock"]
       20 CALL                             R0 0 1
       21 SETUPVAL                         R0 0
       22 RETURN                           R0 0

PROTO_7:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 0
        5 MOVE                             R7 R5
        6 CALL                             R6 1 1
        7 JUMPIFEQKS                       R6 K0 ["ScopedInstanceIdentity"] ; [+6]
        9 GETIMPORT                        R6 K2 [error]
       11 LOADK                            R7 K3 ["Merge conflict ids are unavailable in this Studio because merge identities are not ScopedInstanceIdentity values (FFlagScopedInstanceIdentity is off), so conflicts cannot be listed or resolved by id."]
       12 LOADN                            R8 0
       13 CALL                             R6 2 0
       14 FORGLOOP                         R1 2 ; [-11]
       16 RETURN                           R0 1

PROTO_8:
        0 NEWTABLE                         R0 0 0
        2 NEWTABLE                         R1 0 0
        4 GETUPVAL                         R2 0
        5 NAMECALL                         R2 R2 K0 ["GetInstanceConflicts"]
        7 CALL                             R2 1 3
        8 FORGPREP                         R2
        9 FASTCALL1                        TYPE R6 ; [+3]
       10 MOVE                             R8 R6
       11 GETIMPORT                        R7 K2 [type]
       13 CALL                             R7 1 1
       14 JUMPIFNOTEQKS                    R7 K3 ["table"] ; [+73]
       16 GETTABLEKS                       R7 R6 K4 ["identity"]
       18 JUMPIFEQKNIL                     R7 ; [+69]
       20 GETTABLEKS                       R9 R6 K4 ["identity"]
       22 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       24 MOVE                             R8 R0
       25 GETIMPORT                        R7 K6 [table.insert]
       27 CALL                             R7 2 0
       28 NEWTABLE                         R7 0 0
       30 GETTABLEKS                       R8 R6 K7 ["conflicts"]
       32 LOADNIL                          R9
       33 LOADNIL                          R10
       34 FORGPREP                         R8
       35 NEWTABLE                         R13 0 0
       37 GETTABLEKS                       R14 R12 K8 ["related"]
       39 LOADNIL                          R15
       40 LOADNIL                          R16
       41 FORGPREP                         R14
       42 FASTCALL1                        TOSTRING R18 ; [+3]
       43 MOVE                             R22 R18
       44 GETIMPORT                        R21 K10 [tostring]
       46 CALL                             R21 1 1
       47 FASTCALL2                        TABLE_INSERT R13 R21 ; [+4]
       49 MOVE                             R20 R13
       50 GETIMPORT                        R19 K6 [table.insert]
       52 CALL                             R19 2 0
       53 FORGLOOP                         R14 2 ; [-12]
       55 DUPTABLE                         R16 K13 [{"type", "property", "attribute", "related"}]
       56 GETTABLEKS                       R17 R12 K1 ["type"]
       58 GETTABLEKS                       R17 R17 K14 ["Name"]
       60 SETTABLEKS                       R17 R16 K1 ["type"]
       62 GETTABLEKS                       R17 R12 K11 ["property"]
       64 SETTABLEKS                       R17 R16 K11 ["property"]
       66 GETTABLEKS                       R17 R12 K12 ["attribute"]
       68 SETTABLEKS                       R17 R16 K12 ["attribute"]
       70 SETTABLEKS                       R13 R16 K8 ["related"]
       72 FASTCALL2                        TABLE_INSERT R7 R16 ; [+4]
       74 MOVE                             R15 R7
       75 GETIMPORT                        R14 K6 [table.insert]
       77 CALL                             R14 2 0
       78 FORGLOOP                         R8 2 ; [-44]
       80 GETTABLEKS                       R9 R6 K4 ["identity"]
       82 FASTCALL1                        TOSTRING R9 ; [+2]
       83 GETIMPORT                        R8 K10 [tostring]
       85 CALL                             R8 1 1
       86 SETTABLE                         R7 R1 R8
       87 JUMP                             ; [+7]
       88 FASTCALL2                        TABLE_INSERT R0 R6 ; [+5]
       90 MOVE                             R8 R0
       91 MOVE                             R9 R6
       92 GETIMPORT                        R7 K6 [table.insert]
       94 CALL                             R7 2 0
       95 FORGLOOP                         R2 2 ; [-87]
       97 GETUPVAL                         R2 1
       98 MOVE                             R3 R0
       99 CALL                             R2 1 0
      100 GETIMPORT                        R2 K16 [table.sort]
      102 MOVE                             R3 R0
      103 GETUPVAL                         R4 2
      104 CALL                             R2 2 0
      105 RETURN                           R0 2

PROTO_9:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 NAMECALL                         R4 R0 K0 ["GetIdentities"]
        5 CALL                             R4 1 -1
        6 CALL                             R3 -1 3
        7 FORGPREP                         R3
        8 FASTCALL1                        TOSTRING R7 ; [+3]
        9 MOVE                             R9 R7
       10 GETIMPORT                        R8 K2 [tostring]
       12 CALL                             R8 1 1
       13 SETTABLE                         R7 R2 R8
       14 FORGLOOP                         R3 2 ; [-7]
       16 MOVE                             R3 R1
       17 LOADNIL                          R4
       18 LOADNIL                          R5
       19 FORGPREP                         R3
       20 FASTCALL1                        TOSTRING R7 ; [+3]
       21 MOVE                             R9 R7
       22 GETIMPORT                        R8 K2 [tostring]
       24 CALL                             R8 1 1
       25 SETTABLE                         R7 R2 R8
       26 FORGLOOP                         R3 2 ; [-7]
       28 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["MergeProtocolVersion"]
        3 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["GetMergeDetailsAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_12:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 1 2
        6 JUMPIFNOT                        R2 ; [+11]
        7 LOADN                            R4 2
        8 JUMPIFNOTLT                      R3 R4 ; [+9]
       10 LOADNIL                          R4
       11 LOADK                            R5 K2 ["merge values need MergeProtocolVersion %* or later; this session reports %*"]
       12 LOADN                            R7 2
       13 MOVE                             R8 R3
       14 NAMECALL                         R5 R5 K3 ["format"]
       16 CALL                             R5 3 1
       17 RETURN                           R4 2
       18 NEWCLOSURE                       R5 P1
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R1
       22 FASTPCALL                        pcall 1 ; [+2]
       23 GETIMPORT                        R4 K1 [pcall]
       25 CALL                             R4 1 2
       26 JUMPIF                           R4 ; [+7]
       27 LOADNIL                          R6
       28 LOADK                            R7 K4 ["GetMergeDetailsAsync failed: %*"]
       29 MOVE                             R9 R5
       30 NAMECALL                         R7 R7 K3 ["format"]
       32 CALL                             R7 2 1
       33 RETURN                           R6 2
       34 MOVE                             R6 R5
       35 LOADNIL                          R7
       36 RETURN                           R6 2

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetPropertyNames"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["GetMergeResolution"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_15:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 NEWTABLE                         R4 0 0
        9 JUMPIFNOT                        R2 ; [+2]
       10 MOVE                             R5 R3
       11 JUMP                             ; [+2]
       12 NEWTABLE                         R5 0 0
       14 LOADNIL                          R6
       15 LOADNIL                          R7
       16 FORGPREP                         R5
       17 NEWCLOSURE                       R11 P1
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R9
       21 FASTPCALL                        pcall 1 ; [+2]
       22 GETIMPORT                        R10 K1 [pcall]
       24 CALL                             R10 1 2
       25 DUPTABLE                         R14 K4 [{"name", "resolution"}]
       26 SETTABLEKS                       R9 R14 K2 ["name"]
       28 JUMPIFNOT                        R10 ; [+3]
       29 GETTABLEKS                       R15 R11 K5 ["Name"]
       31 JUMP                             ; [+1]
       32 LOADK                            R15 K6 ["Unknown"]
       33 SETTABLEKS                       R15 R14 K3 ["resolution"]
       35 FASTCALL2                        TABLE_INSERT R4 R14 ; [+4]
       37 MOVE                             R13 R4
       38 GETIMPORT                        R12 K9 [table.insert]
       40 CALL                             R12 2 0
       41 FORGLOOP                         R5 2 ; [-25]
       43 RETURN                           R4 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["FindInstanceByIdentity"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["GetChangeType"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_18:
        0 LENGTH                           R4 R0
        1 JUMPIFNOTEQKN                    R4 K0 [0] ; [+5]
        3 NEWTABLE                         R4 0 0
        5 LOADNIL                          R5
        6 RETURN                           R4 2
        7 GETUPVAL                         R4 0
        8 MOVE                             R5 R0
        9 GETTABLEKS                       R6 R3 K1 ["valueBytes"]
       11 CALL                             R4 2 2
       12 NEWTABLE                         R6 0 0
       14 MOVE                             R7 R0
       15 LOADNIL                          R8
       16 LOADNIL                          R9
       17 FORGPREP                         R7
       18 NEWCLOSURE                       R13 P0
       19 CAPTURE                          UPVAL U1
       20 CAPTURE                          VAL R11
       21 FASTPCALL                        pcall 1 ; [+2]
       22 GETIMPORT                        R12 K3 [pcall]
       24 CALL                             R12 1 2
       25 JUMPIFNOT                        R12 ; [+2]
       26 MOVE                             R14 R13
       27 JUMP                             ; [+1]
       28 LOADNIL                          R14
       29 NEWCLOSURE                       R16 P1
       30 CAPTURE                          VAL R2
       31 CAPTURE                          VAL R11
       32 FASTPCALL                        pcall 1 ; [+2]
       33 GETIMPORT                        R15 K3 [pcall]
       35 CALL                             R15 1 2
       36 JUMPIFNOT                        R4 ; [+2]
       37 GETTABLE                         R17 R4 R10
       38 JUMP                             ; [+1]
       39 LOADNIL                          R17
       40 NEWTABLE                         R18 0 0
       42 JUMPIFNOT                        R17 ; [+23]
       43 GETTABLEKS                       R19 R17 K4 ["status"]
       45 JUMPIFNOTEQKS                    R19 K5 ["Ok"] ; [+20]
       47 GETTABLEKS                       R19 R17 K6 ["properties"]
       49 LOADNIL                          R20
       50 LOADNIL                          R21
       51 FORGPREP                         R19
       52 GETUPVAL                         R26 2
       53 MOVE                             R27 R23
       54 GETTABLEKS                       R28 R3 K7 ["textCap"]
       56 CALL                             R26 2 1
       57 FASTCALL2                        TABLE_INSERT R18 R26 ; [+4]
       59 MOVE                             R25 R18
       60 GETIMPORT                        R24 K10 [table.insert]
       62 CALL                             R24 2 0
       63 FORGLOOP                         R19 2 ; [-12]
       65 JUMP                             ; [+5]
       66 GETUPVAL                         R19 3
       67 MOVE                             R20 R2
       68 MOVE                             R21 R11
       69 CALL                             R19 2 1
       70 MOVE                             R18 R19
       71 DUPTABLE                         R21 K16 [{"id", "path", "className", "changeType", "conflicts", "properties"}]
       72 FASTCALL1                        TOSTRING R11 ; [+3]
       73 MOVE                             R23 R11
       74 GETIMPORT                        R22 K18 [tostring]
       76 CALL                             R22 1 1
       77 SETTABLEKS                       R22 R21 K11 ["id"]
       79 JUMPIFNOT                        R14 ; [+4]
       80 NAMECALL                         R22 R14 K19 ["GetFullName"]
       82 CALL                             R22 1 1
       83 JUMP                             ; [+1]
       84 LOADNIL                          R22
       85 SETTABLEKS                       R22 R21 K12 ["path"]
       87 JUMPIFNOT                        R14 ; [+3]
       88 GETTABLEKS                       R22 R14 K20 ["ClassName"]
       90 JUMP                             ; [+1]
       91 LOADNIL                          R22
       92 SETTABLEKS                       R22 R21 K13 ["className"]
       94 JUMPIFNOT                        R15 ; [+4]
       95 JUMPIFNOT                        R16 ; [+3]
       96 GETTABLEKS                       R22 R16 K21 ["Name"]
       98 JUMP                             ; [+1]
       99 LOADK                            R22 K22 ["Unknown"]
      100 SETTABLEKS                       R22 R21 K14 ["changeType"]
      102 FASTCALL1                        TOSTRING R11 ; [+3]
      103 MOVE                             R24 R11
      104 GETIMPORT                        R23 K18 [tostring]
      106 CALL                             R23 1 1
      107 GETTABLE                         R22 R1 R23
      108 SETTABLEKS                       R22 R21 K15 ["conflicts"]
      110 SETTABLEKS                       R18 R21 K6 ["properties"]
      112 FASTCALL2                        TABLE_INSERT R6 R21 ; [+4]
      114 MOVE                             R20 R6
      115 GETIMPORT                        R19 K10 [table.insert]
      117 CALL                             R19 2 0
      118 FORGLOOP                         R7 2 ; [-101]
      120 MOVE                             R7 R6
      121 MOVE                             R8 R5
      122 RETURN                           R7 2

PROTO_19:
        0 GETTABLEKS                       R2 R0 K1 ["offset"]
        2 ORK                              R1 R2 K0 [0]
        3 GETTABLEKS                       R3 R0 K3 ["limit"]
        5 ORK                              R2 R3 K2 [20]
        6 LOADB                            R4 0
        7 LOADN                            R5 0
        8 JUMPIFNOTLE                      R5 R1 ; [+6]
       10 MODK                             R5 R1 K4 [1]
       11 JUMPIFEQKN                       R5 K0 [0] ; [+2]
       13 LOADB                            R4 0 +1
       14 LOADB                            R4 1
       15 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       17 LOADK                            R5 K5 ["offset must be a non-negative integer"]
       18 GETIMPORT                        R3 K7 [assert]
       20 CALL                             R3 2 0
       21 LOADB                            R4 0
       22 LOADN                            R5 1
       23 JUMPIFNOTLE                      R5 R2 ; [+10]
       25 LOADB                            R4 0
       26 LOADN                            R5 50
       27 JUMPIFNOTLE                      R2 R5 ; [+6]
       29 MODK                             R5 R2 K4 [1]
       30 JUMPIFEQKN                       R5 K0 [0] ; [+2]
       32 LOADB                            R4 0 +1
       33 LOADB                            R4 1
       34 LOADK                            R5 K8 ["limit must be an integer from 1 to %*"]
       35 LOADN                            R7 50
       36 NAMECALL                         R5 R5 K9 ["format"]
       38 CALL                             R5 2 1
       39 FASTCALL2                        ASSERT R4 R5 ; [+3]
       41 GETIMPORT                        R3 K7 [assert]
       43 CALL                             R3 2 0
       44 GETUPVAL                         R3 0
       45 GETUPVAL                         R4 1
       46 CALL                             R3 1 1
       47 JUMPIFEQKS                       R3 K10 ["Merging"] ; [+24]
       49 DUPTABLE                         R4 K17 [{["status"], ["conflictCount"] = 0, ["offset"], ["limit"], ["hasMore"] = False, ["conflicts"], ["note"]}]
       50 SETTABLEKS                       R3 R4 K11 ["status"]
       52 SETTABLEKS                       R1 R4 K1 ["offset"]
       54 SETTABLEKS                       R2 R4 K3 ["limit"]
       56 NEWTABLE                         R5 0 0
       58 SETTABLEKS                       R5 R4 K15 ["conflicts"]
       60 JUMPIFNOTEQKS                    R3 K18 ["None"] ; [+3]
       62 LOADK                            R5 K19 ["No merge is in progress."]
       63 JUMP                             ; [+5]
       64 LOADK                            R5 K20 ["The merge is still %*; call merge_conflicts again shortly."]
       65 MOVE                             R7 R3
       66 NAMECALL                         R5 R5 K9 ["format"]
       68 CALL                             R5 2 1
       69 SETTABLEKS                       R5 R4 K16 ["note"]
       71 RETURN                           R4 1
       72 GETUPVAL                         R4 2
       73 CALL                             R4 0 2
       74 GETIMPORT                        R6 K23 [table.move]
       76 MOVE                             R7 R4
       77 ADDK                             R8 R1 K4 [1]
       78 ADD                              R10 R1 R2
       79 LENGTH                           R11 R4
       80 FASTCALL2                        MATH_MIN R10 R11 ; [+3]
       82 GETIMPORT                        R9 K26 [math.min]
       84 CALL                             R9 2 1
       85 LOADN                            R10 1
       86 NEWTABLE                         R11 0 0
       88 CALL                             R6 5 1
       89 GETUPVAL                         R7 3
       90 MOVE                             R8 R6
       91 MOVE                             R9 R5
       92 GETUPVAL                         R10 4
       93 NAMECALL                         R10 R10 K27 ["GetMergeChanges"]
       95 CALL                             R10 1 1
       96 GETUPVAL                         R11 5
       97 CALL                             R7 4 2
       98 LENGTH                           R10 R7
       99 ADD                              R9 R1 R10
      100 LENGTH                           R11 R4
      101 JUMPIFLT                         R9 R11 ; [+2]
      103 LOADB                            R10 0 +1
      104 LOADB                            R10 1
      105 DUPTABLE                         R11 K30 [{"status", "conflictCount", "offset", "limit", "hasMore", "nextOffset", "conflicts", "valuesUnavailable"}]
      106 SETTABLEKS                       R3 R11 K11 ["status"]
      108 LENGTH                           R12 R4
      109 SETTABLEKS                       R12 R11 K12 ["conflictCount"]
      111 SETTABLEKS                       R1 R11 K1 ["offset"]
      113 SETTABLEKS                       R2 R11 K3 ["limit"]
      115 SETTABLEKS                       R10 R11 K13 ["hasMore"]
      117 JUMPIFNOT                        R10 ; [+2]
      118 MOVE                             R12 R9
      119 JUMP                             ; [+1]
      120 LOADNIL                          R12
      121 SETTABLEKS                       R12 R11 K28 ["nextOffset"]
      123 SETTABLEKS                       R7 R11 K15 ["conflicts"]
      125 SETTABLEKS                       R8 R11 K29 ["valuesUnavailable"]
      127 RETURN                           R11 1

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["id"]
        2 FASTCALL1                        TYPE R1 ; [+3]
        3 MOVE                             R5 R1
        4 GETIMPORT                        R4 K2 [type]
        6 CALL                             R4 1 1
        7 JUMPIFEQKS                       R4 K3 ["string"] ; [+2]
        9 LOADB                            R3 0 +1
       10 LOADB                            R3 1
       11 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       13 LOADK                            R4 K4 ["id is required for conflict_details"]
       14 GETIMPORT                        R2 K6 [assert]
       16 CALL                             R2 2 0
       17 GETUPVAL                         R2 0
       18 NAMECALL                         R2 R2 K7 ["GetMergeStatus"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R2 R2 K8 ["Name"]
       23 JUMPIFEQKS                       R2 K9 ["Merging"] ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 LOADK                            R5 K10 ["No merge is in progress (status %*)"]
       28 MOVE                             R7 R2
       29 NAMECALL                         R5 R5 K11 ["format"]
       31 CALL                             R5 2 1
       32 FASTCALL2                        ASSERT R4 R5 ; [+3]
       34 GETIMPORT                        R3 K6 [assert]
       36 CALL                             R3 2 0
       37 GETUPVAL                         R2 0
       38 NAMECALL                         R2 R2 K12 ["GetMergeChanges"]
       40 CALL                             R2 1 1
       41 GETUPVAL                         R3 1
       42 CALL                             R3 0 2
       43 GETUPVAL                         R6 2
       44 MOVE                             R7 R2
       45 MOVE                             R8 R3
       46 CALL                             R6 2 1
       47 GETTABLE                         R5 R6 R1
       48 LOADK                            R8 K13 ["unknown conflict id \"%*\""]
       49 MOVE                             R10 R1
       50 NAMECALL                         R8 R8 K11 ["format"]
       52 CALL                             R8 2 1
       53 FASTCALL2                        ASSERT R5 R8 ; [+4]
       55 MOVE                             R7 R5
       56 GETIMPORT                        R6 K6 [assert]
       58 CALL                             R6 2 0
       59 GETUPVAL                         R6 3
       60 NEWTABLE                         R7 0 1
       62 MOVE                             R8 R5
       63 SETLIST                          R7 R8 1 [1]
       65 MOVE                             R8 R4
       66 MOVE                             R9 R2
       67 GETUPVAL                         R10 4
       68 CALL                             R6 4 2
       69 GETTABLEN                        R8 R6 1
       70 SETTABLEKS                       R7 R8 K14 ["valuesUnavailable"]
       72 RETURN                           R8 1

PROTO_21:
        0 GETTABLEKS                       R2 R0 K0 ["keep_all"]
        2 GETTABLEKS                       R3 R0 K1 ["resolutions"]
        4 JUMPIFEQKNIL                     R2 ; [+2]
        6 LOADB                            R6 0 +1
        7 LOADB                            R6 1
        8 JUMPIFEQKNIL                     R3 ; [+2]
       10 LOADB                            R7 0 +1
       11 LOADB                            R7 1
       12 JUMPIFNOTEQ                      R6 R7 ; [+2]
       14 LOADB                            R5 0 +1
       15 LOADB                            R5 1
       16 FASTCALL2K                       ASSERT R5 K2 ; [+4]
       18 LOADK                            R6 K2 ["resolve_conflicts takes either resolutions or keep_all"]
       19 GETIMPORT                        R4 K4 [assert]
       21 CALL                             R4 2 0
       22 JUMPIFNOT                        R3 ; [+30]
       23 LOADB                            R5 0
       24 FASTCALL1                        TYPE R3 ; [+3]
       25 MOVE                             R7 R3
       26 GETIMPORT                        R6 K6 [type]
       28 CALL                             R6 1 1
       29 JUMPIFNOTEQKS                    R6 K7 ["table"] ; [+12]
       31 LOADB                            R5 0
       32 LENGTH                           R6 R3
       33 LOADN                            R7 1
       34 JUMPIFNOTLE                      R7 R6 ; [+7]
       36 LENGTH                           R6 R3
       37 LOADN                            R7 50
       38 JUMPIFLE                         R6 R7 ; [+2]
       40 LOADB                            R5 0 +1
       41 LOADB                            R5 1
       42 LOADK                            R6 K8 ["resolutions must be an array of 1 to %* items"]
       43 LOADN                            R8 50
       44 NAMECALL                         R6 R6 K9 ["format"]
       46 CALL                             R6 2 1
       47 FASTCALL2                        ASSERT R5 R6 ; [+3]
       49 GETIMPORT                        R4 K4 [assert]
       51 CALL                             R4 2 0
       52 RETURN                           R3 1
       53 MOVE                             R5 R2
       54 JUMPIFNOT                        R5 ; [+2]
       55 GETUPVAL                         R6 0
       56 GETTABLE                         R5 R6 R2
       57 FASTCALL2K                       ASSERT R5 K10 ; [+4]
       59 LOADK                            R6 K10 ["keep_all must be \"branch\" or \"main\""]
       60 GETIMPORT                        R4 K4 [assert]
       62 CALL                             R4 2 0
       63 NEWTABLE                         R4 0 0
       65 MOVE                             R5 R1
       66 LOADNIL                          R6
       67 LOADNIL                          R7
       68 FORGPREP                         R5
       69 LOADN                            R10 150
       70 JUMPIFLT                         R10 R8 ; [+19]
       72 DUPTABLE                         R12 K13 [{"id", "keep"}]
       73 FASTCALL1                        TOSTRING R9 ; [+3]
       74 MOVE                             R14 R9
       75 GETIMPORT                        R13 K15 [tostring]
       77 CALL                             R13 1 1
       78 SETTABLEKS                       R13 R12 K11 ["id"]
       80 SETTABLEKS                       R2 R12 K12 ["keep"]
       82 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       84 MOVE                             R11 R4
       85 GETIMPORT                        R10 K17 [table.insert]
       87 CALL                             R10 2 0
       88 FORGLOOP                         R5 2 ; [-20]
       90 RETURN                           R4 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETTABLEKS                       R3 R3 K0 ["property"]
        5 GETIMPORT                        R5 K2 [Enum]
        7 GETTABLEKS                       R5 R5 K3 ["MergeResolution"]
        9 GETUPVAL                         R6 3
       10 GETTABLE                         R4 R5 R6
       11 NAMECALL                         R0 R0 K4 ["SetMergeResolution"]
       13 CALL                             R0 4 0
       14 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R0 K0 ["keep"]
        3 GETTABLE                         R2 R3 R4
        4 JUMPIFNOTEQKNIL                  R1 ; [+8]
        6 LOADK                            R3 K1 ["unknown conflict id \"%*\""]
        7 GETTABLEKS                       R5 R0 K2 ["id"]
        9 NAMECALL                         R3 R3 K3 ["format"]
       11 CALL                             R3 2 1
       12 RETURN                           R3 1
       13 JUMPIFNOTEQKNIL                  R2 ; [+3]
       15 LOADK                            R3 K4 ["keep must be \"branch\", \"main\", or \"manual\""]
       16 RETURN                           R3 1
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R1
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R2
       22 FASTPCALL                        pcall 1 ; [+2]
       23 GETIMPORT                        R3 K6 [pcall]
       25 CALL                             R3 1 2
       26 JUMPIFNOT                        R3 ; [+2]
       27 LOADNIL                          R5
       28 RETURN                           R5 1
       29 FASTCALL1                        TOSTRING R4 ; [+3]
       30 MOVE                             R6 R4
       31 GETIMPORT                        R5 K8 [tostring]
       33 CALL                             R5 1 1
       34 RETURN                           R5 1

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LOADNIL                          R3
        3 NAMECALL                         R0 R0 K0 ["GetMergeResolution"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_25:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+4]
        8 JUMPIFNOT                        R2 ; [+3]
        9 GETTABLEKS                       R3 R2 K2 ["Name"]
       11 RETURN                           R3 1
       12 LOADNIL                          R3
       13 RETURN                           R3 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["identity"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["property"]
        7 NAMECALL                         R0 R0 K2 ["GetMergeResolution"]
        9 CALL                             R0 3 -1
       10 RETURN                           R0 -1

PROTO_27:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIF                           R1 ; [+7]
        8 LOADK                            R3 K2 ["failed"]
        9 FASTCALL1                        TOSTRING R2 ; [+3]
       10 MOVE                             R5 R2
       11 GETIMPORT                        R4 K4 [tostring]
       13 CALL                             R4 1 1
       14 RETURN                           R3 2
       15 LOADB                            R3 1
       16 GETTABLEKS                       R4 R2 K5 ["Name"]
       18 GETTABLEKS                       R5 R0 K6 ["resolution"]
       20 JUMPIFEQ                         R4 R5 ; [+17]
       22 LOADB                            R3 0
       23 GETTABLEKS                       R4 R0 K7 ["property"]
       25 JUMPIFNOTEQKNIL                  R4 ; [+12]
       27 LOADB                            R3 0
       28 GETTABLEKS                       R4 R0 K8 ["before"]
       30 JUMPIFNOTEQKS                    R4 K9 ["None"] ; [+7]
       32 GETTABLEKS                       R4 R2 K5 ["Name"]
       34 JUMPIFNOTEQKS                    R4 K9 ["None"] ; [+2]
       36 LOADB                            R3 0 +1
       37 LOADB                            R3 1
       38 JUMPIFNOT                        R3 ; [+2]
       39 LOADK                            R4 K10 ["resolved"]
       40 JUMP                             ; [+1]
       41 LOADK                            R4 K11 ["pending"]
       42 LOADNIL                          R5
       43 RETURN                           R4 2

PROTO_28:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K1 ["clock"]
        3 CALL                             R2 0 1
        4 ADDK                             R1 R2 K0 [10]
        5 NEWTABLE                         R2 0 0
        7 MOVE                             R3 R0
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETUPVAL                         R8 1
       12 MOVE                             R9 R7
       13 CALL                             R8 1 2
       14 GETTABLEKS                       R10 R7 K2 ["result"]
       16 SETTABLEKS                       R8 R10 K3 ["outcome"]
       18 GETTABLEKS                       R10 R7 K2 ["result"]
       20 SETTABLEKS                       R9 R10 K4 ["error"]
       22 JUMPIFNOTEQKS                    R8 K5 ["pending"] ; [+8]
       24 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       26 MOVE                             R11 R2
       27 MOVE                             R12 R7
       28 GETIMPORT                        R10 K8 [table.insert]
       30 CALL                             R10 2 0
       31 FORGLOOP                         R3 2 ; [-21]
       33 MOVE                             R0 R2
       34 LENGTH                           R3 R0
       35 JUMPIFEQKN                       R3 K9 [0] ; [+7]
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K1 ["clock"]
       40 CALL                             R3 0 1
       41 JUMPIFNOTLE                      R1 R3 ; [+2]
       43 RETURN                           R0 0
       44 GETUPVAL                         R3 0
       45 GETTABLEKS                       R3 R3 K10 ["wait"]
       47 LOADK                            R4 K11 [0.1]
       48 CALL                             R3 1 0
       49 JUMPBACK                         ; [-45]
       50 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetInstanceConflicts"]
        3 CALL                             R1 1 1
        4 LENGTH                           R0 R1
        5 RETURN                           R0 1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetMergeStatus"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R1 R1 K1 ["Name"]
        6 JUMPIFEQKS                       R1 K2 ["Merging"] ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 LOADK                            R4 K3 ["No merge is in progress (status %*)"]
       11 MOVE                             R6 R1
       12 NAMECALL                         R4 R4 K4 ["format"]
       14 CALL                             R4 2 1
       15 FASTCALL2                        ASSERT R3 R4 ; [+3]
       17 GETIMPORT                        R2 K6 [assert]
       19 CALL                             R2 2 0
       20 GETUPVAL                         R1 1
       21 CALL                             R1 0 1
       22 GETUPVAL                         R2 2
       23 MOVE                             R3 R0
       24 MOVE                             R4 R1
       25 CALL                             R2 2 1
       26 GETUPVAL                         R3 3
       27 GETUPVAL                         R4 0
       28 NAMECALL                         R4 R4 K7 ["GetMergeChanges"]
       30 CALL                             R4 1 1
       31 MOVE                             R5 R1
       32 CALL                             R3 2 1
       33 GETTABLEKS                       R4 R0 K8 ["keep_all"]
       35 JUMPIFNOT                        R4 ; [+22]
       36 GETUPVAL                         R4 4
       37 JUMPIFNOT                        R4 ; [+15]
       38 GETUPVAL                         R6 4
       39 ADDK                             R5 R6 K9 [10]
       40 GETUPVAL                         R6 5
       41 GETTABLEKS                       R6 R6 K10 ["clock"]
       43 CALL                             R6 0 1
       44 SUB                              R4 R5 R6
       45 LOADN                            R5 0
       46 JUMPIFNOTLT                      R5 R4 ; [+6]
       48 GETUPVAL                         R5 5
       49 GETTABLEKS                       R5 R5 K11 ["wait"]
       51 MOVE                             R6 R4
       52 CALL                             R5 1 0
       53 GETUPVAL                         R4 5
       54 GETTABLEKS                       R4 R4 K10 ["clock"]
       56 CALL                             R4 0 1
       57 SETUPVAL                         R4 4
       58 NEWTABLE                         R4 0 0
       60 NEWTABLE                         R5 0 0
       62 MOVE                             R6 R2
       63 LOADNIL                          R7
       64 LOADNIL                          R8
       65 FORGPREP                         R6
       66 GETTABLEKS                       R12 R10 K12 ["id"]
       68 GETTABLE                         R11 R3 R12
       69 GETTABLEKS                       R13 R10 K13 ["property"]
       71 JUMPIFNOTEQKNIL                  R13 ; [+17]
       73 JUMPIFEQKNIL                     R11 ; [+15]
       75 NEWCLOSURE                       R14 P0
       76 CAPTURE                          UPVAL U0
       77 CAPTURE                          VAL R11
       78 FASTPCALL                        pcall 1 ; [+2]
       79 GETIMPORT                        R13 K15 [pcall]
       81 CALL                             R13 1 2
       82 JUMPIFNOT                        R13 ; [+4]
       83 JUMPIFNOT                        R14 ; [+3]
       84 GETTABLEKS                       R12 R14 K1 ["Name"]
       86 JUMP                             ; [+3]
       87 LOADNIL                          R12
       88 JUMP                             ; [+1]
       89 LOADNIL                          R12
       90 GETUPVAL                         R13 6
       91 MOVE                             R14 R10
       92 MOVE                             R15 R11
       93 CALL                             R13 2 1
       94 DUPTABLE                         R14 K19 [{"id", "property", "keep", "outcome", "error"}]
       95 GETTABLEKS                       R15 R10 K12 ["id"]
       97 SETTABLEKS                       R15 R14 K12 ["id"]
       99 GETTABLEKS                       R15 R10 K13 ["property"]
      101 SETTABLEKS                       R15 R14 K13 ["property"]
      103 GETTABLEKS                       R15 R10 K16 ["keep"]
      105 SETTABLEKS                       R15 R14 K16 ["keep"]
      107 JUMPIFNOT                        R13 ; [+2]
      108 LOADK                            R15 K20 ["failed"]
      109 JUMP                             ; [+1]
      110 LOADK                            R15 K21 ["pending"]
      111 SETTABLEKS                       R15 R14 K17 ["outcome"]
      113 SETTABLEKS                       R13 R14 K18 ["error"]
      115 FASTCALL2                        TABLE_INSERT R4 R14 ; [+5]
      117 MOVE                             R16 R4
      118 MOVE                             R17 R14
      119 GETIMPORT                        R15 K24 [table.insert]
      121 CALL                             R15 2 0
      122 JUMPIFNOTEQKNIL                  R13 ; [+24]
      124 DUPTABLE                         R17 K29 [{"result", "identity", "property", "resolution", "before"}]
      125 SETTABLEKS                       R14 R17 K25 ["result"]
      127 SETTABLEKS                       R11 R17 K26 ["identity"]
      129 GETTABLEKS                       R18 R10 K13 ["property"]
      131 SETTABLEKS                       R18 R17 K13 ["property"]
      133 GETUPVAL                         R19 7
      134 GETTABLEKS                       R20 R10 K16 ["keep"]
      136 GETTABLE                         R18 R19 R20
      137 SETTABLEKS                       R18 R17 K27 ["resolution"]
      139 SETTABLEKS                       R12 R17 K28 ["before"]
      141 FASTCALL2                        TABLE_INSERT R5 R17 ; [+4]
      143 MOVE                             R16 R5
      144 GETIMPORT                        R15 K24 [table.insert]
      146 CALL                             R15 2 0
      147 FORGLOOP                         R6 2 ; [-82]
      149 GETUPVAL                         R6 8
      150 MOVE                             R7 R5
      151 CALL                             R6 1 0
      152 DUPTABLE                         R6 K32 [{["resolved"] = 0, ["pending"] = 0, ["failed"] = 0}]
      153 MOVE                             R7 R4
      154 LOADNIL                          R8
      155 LOADNIL                          R9
      156 FORGPREP                         R7
      157 GETTABLEKS                       R12 R11 K17 ["outcome"]
      159 GETTABLE                         R13 R6 R12
      160 ADDK                             R13 R13 K33 [1]
      161 SETTABLE                         R13 R6 R12
      162 FORGLOOP                         R7 2 ; [-6]
      164 NEWCLOSURE                       R8 P1
      165 CAPTURE                          UPVAL U0
      166 FASTPCALL                        pcall 1 ; [+2]
      167 GETIMPORT                        R7 K15 [pcall]
      169 CALL                             R7 1 2
      170 NEWTABLE                         R9 0 0
      172 JUMPIF                           R7 ; [+11]
      173 LOADK                            R12 K34 ["The resolutions were sent, but the remaining conflicts could not be read afterwards: %*. Check merge_status before continuing."]
      174 MOVE                             R14 R8
      175 NAMECALL                         R12 R12 K4 ["format"]
      177 CALL                             R12 2 1
      178 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
      180 MOVE                             R11 R9
      181 GETIMPORT                        R10 K24 [table.insert]
      183 CALL                             R10 2 0
      184 MOVE                             R10 R4
      185 LOADNIL                          R11
      186 LOADNIL                          R12
      187 FORGPREP                         R10
      188 GETTABLEKS                       R15 R14 K18 ["error"]
      190 JUMPIFNOT                        R15 ; [+17]
      191 GETIMPORT                        R15 K37 [string.find]
      193 GETTABLEKS                       R16 R14 K18 ["error"]
      195 LOADK                            R17 K38 ["resolves whole instances"]
      196 LOADN                            R18 1
      197 LOADB                            R19 1
      198 CALL                             R15 4 1
      199 JUMPIFNOT                        R15 ; [+8]
      200 FASTCALL2K                       TABLE_INSERT R9 K39 ; [+5]
      202 MOVE                             R16 R9
      203 LOADK                            R17 K39 ["This Team Create server resolves whole instances, so a resolution can't name a property. Send those again without property: the choice then applies to every field of the instance."]
      204 GETIMPORT                        R15 K24 [table.insert]
      206 CALL                             R15 2 0
      207 JUMP                             ; [+2]
      208 FORGLOOP                         R10 2 ; [-21]
      210 GETTABLEKS                       R10 R6 K21 ["pending"]
      212 LOADN                            R11 0
      213 JUMPIFNOTLT                      R11 R10 ; [+13]
      215 LOADK                            R12 K40 ["%* resolution(s) were sent but the Team Create server has not confirmed them yet; re-read merge_conflicts before complete_merge."]
      216 GETTABLEKS                       R14 R6 K21 ["pending"]
      218 NAMECALL                         R12 R12 K4 ["format"]
      220 CALL                             R12 2 1
      221 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
      223 MOVE                             R11 R9
      224 GETIMPORT                        R10 K24 [table.insert]
      226 CALL                             R10 2 0
      227 GETTABLEKS                       R10 R0 K8 ["keep_all"]
      229 JUMPIFNOT                        R10 ; [+17]
      230 JUMPIFNOT                        R7 ; [+16]
      231 LOADN                            R10 0
      232 JUMPIFNOTLT                      R10 R8 ; [+14]
      234 LOADK                            R12 K41 ["%* conflicts remain; call resolve_conflicts with keep_all again. Each call resolves at most %*, and waits until %* seconds after the previous one, because the server accepts about 200 resolutions per 10 seconds."]
      235 MOVE                             R14 R8
      236 LOADN                            R15 150
      237 LOADN                            R16 10
      238 NAMECALL                         R12 R12 K4 ["format"]
      240 CALL                             R12 4 1
      241 FASTCALL2                        TABLE_INSERT R9 R12 ; [+4]
      243 MOVE                             R11 R9
      244 GETIMPORT                        R10 K24 [table.insert]
      246 CALL                             R10 2 0
      247 DUPTABLE                         R10 K45 [{"resolved", "pending", "failed", "remainingConflictCount", "results", "note"}]
      248 GETTABLEKS                       R11 R6 K30 ["resolved"]
      250 SETTABLEKS                       R11 R10 K30 ["resolved"]
      252 GETTABLEKS                       R11 R6 K21 ["pending"]
      254 SETTABLEKS                       R11 R10 K21 ["pending"]
      256 GETTABLEKS                       R11 R6 K20 ["failed"]
      258 SETTABLEKS                       R11 R10 K20 ["failed"]
      260 JUMPIFNOT                        R7 ; [+2]
      261 MOVE                             R11 R8
      262 JUMP                             ; [+1]
      263 LOADNIL                          R11
      264 SETTABLEKS                       R11 R10 K42 ["remainingConflictCount"]
      266 SETTABLEKS                       R4 R10 K43 ["results"]
      268 LENGTH                           R12 R9
      269 LOADN                            R13 0
      270 JUMPIFNOTLT                      R13 R12 ; [+7]
      272 GETIMPORT                        R11 K47 [table.concat]
      274 MOVE                             R12 R9
      275 LOADK                            R13 K48 [" "]
      276 CALL                             R11 2 1
      277 JUMP                             ; [+1]
      278 LOADNIL                          R11
      279 SETTABLEKS                       R11 R10 K44 ["note"]
      281 RETURN                           R10 1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMergeStatus"]
        3 CALL                             R0 1 1
        4 GETTABLEKS                       R0 R0 K1 ["Name"]
        6 JUMPIFEQKS                       R0 K2 ["Merging"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 LOADK                            R3 K3 ["No merge is in progress (status %*)"]
       11 MOVE                             R5 R0
       12 NAMECALL                         R3 R3 K4 ["format"]
       14 CALL                             R3 2 1
       15 FASTCALL2                        ASSERT R2 R3 ; [+3]
       17 GETIMPORT                        R1 K6 [assert]
       19 CALL                             R1 2 0
       20 GETUPVAL                         R1 0
       21 NAMECALL                         R1 R1 K7 ["GetInstanceConflicts"]
       23 CALL                             R1 1 1
       24 LENGTH                           R0 R1
       25 JUMPIFEQKN                       R0 K8 [0] ; [+2]
       27 LOADB                            R2 0 +1
       28 LOADB                            R2 1
       29 LOADK                            R3 K9 ["%* conflict(s) are unresolved. Resolve them with resolve_conflicts, or abandon the merge with cancel_merge, before complete_merge."]
       30 MOVE                             R5 R0
       31 NAMECALL                         R3 R3 K4 ["format"]
       33 CALL                             R3 2 1
       34 FASTCALL2                        ASSERT R2 R3 ; [+3]
       36 GETIMPORT                        R1 K6 [assert]
       38 CALL                             R1 2 0
       39 GETUPVAL                         R1 0
       40 NAMECALL                         R1 R1 K10 ["CompleteMerge"]
       42 CALL                             R1 1 0
       43 GETUPVAL                         R2 1
       44 GETUPVAL                         R3 2
       45 FASTPCALL                        pcall 2 ; [+2]
       46 GETIMPORT                        R1 K12 [pcall]
       48 CALL                             R1 2 2
       49 JUMPIF                           R1 ; [+9]
       50 DUPTABLE                         R3 K18 [{["completed"] = False, ["status"] = "Unknown", ["note"]}]
       51 LOADK                            R4 K19 ["complete_merge was accepted, but reading the merge status failed: %*. Check merge_status."]
       52 MOVE                             R6 R2
       53 NAMECALL                         R4 R4 K4 ["format"]
       55 CALL                             R4 2 1
       56 SETTABLEKS                       R4 R3 K17 ["note"]
       58 RETURN                           R3 1
       59 DUPTABLE                         R3 K20 [{"completed", "status", "note"}]
       60 JUMPIFEQKS                       R2 K21 ["None"] ; [+2]
       62 LOADB                            R4 0 +1
       63 LOADB                            R4 1
       64 SETTABLEKS                       R4 R3 K13 ["completed"]
       66 SETTABLEKS                       R2 R3 K15 ["status"]
       68 JUMPIFNOTEQKS                    R2 K2 ["Merging"] ; [+3]
       70 LOADK                            R4 K22 ["The Team Create server has not finished the merge yet; check merge_status."]
       71 JUMP                             ; [+1]
       72 LOADNIL                          R4
       73 SETTABLEKS                       R4 R3 K17 ["note"]
       75 RETURN                           R3 1

PROTO_32:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetMergeStatus"]
        3 CALL                             R0 1 1
        4 GETTABLEKS                       R0 R0 K1 ["Name"]
        6 GETUPVAL                         R3 1
        7 GETTABLE                         R2 R3 R0
        8 LOADK                            R3 K2 ["No merge is in progress (status %*)"]
        9 MOVE                             R5 R0
       10 NAMECALL                         R3 R3 K3 ["format"]
       12 CALL                             R3 2 1
       13 FASTCALL2                        ASSERT R2 R3 ; [+3]
       15 GETIMPORT                        R1 K5 [assert]
       17 CALL                             R1 2 0
       18 GETUPVAL                         R1 0
       19 NAMECALL                         R1 R1 K6 ["CancelMerge"]
       21 CALL                             R1 1 0
       22 GETUPVAL                         R2 2
       23 GETUPVAL                         R3 1
       24 FASTPCALL                        pcall 2 ; [+2]
       25 GETIMPORT                        R1 K8 [pcall]
       27 CALL                             R1 2 2
       28 JUMPIF                           R1 ; [+9]
       29 DUPTABLE                         R3 K14 [{["cancelled"] = False, ["status"] = "Unknown", ["note"]}]
       30 LOADK                            R4 K15 ["cancel_merge was accepted, but reading the merge status failed: %*. Check merge_status."]
       31 MOVE                             R6 R2
       32 NAMECALL                         R4 R4 K3 ["format"]
       34 CALL                             R4 2 1
       35 SETTABLEKS                       R4 R3 K13 ["note"]
       37 RETURN                           R3 1
       38 DUPTABLE                         R3 K16 [{"cancelled", "status", "note"}]
       39 JUMPIFEQKS                       R2 K17 ["None"] ; [+2]
       41 LOADB                            R4 0 +1
       42 LOADB                            R4 1
       43 SETTABLEKS                       R4 R3 K9 ["cancelled"]
       45 SETTABLEKS                       R2 R3 K11 ["status"]
       47 JUMPIFNOTEQKS                    R2 K18 ["Merging"] ; [+3]
       49 LOADK                            R4 K19 ["The Team Create server has not finished cancelling the merge yet; check merge_status."]
       50 JUMP                             ; [+5]
       51 JUMPIFNOTEQKS                    R2 K20 ["Recovering"] ; [+3]
       53 LOADK                            R4 K21 ["The Team Create server is still recovering the merge and refused the cancel; check merge_status and retry cancel_merge if recovery fails."]
       54 JUMP                             ; [+1]
       55 LOADNIL                          R4
       56 SETTABLEKS                       R4 R3 K13 ["note"]
       58 RETURN                           R3 1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_34:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R1
        2 CAPTURE                          VAL R0
        3 NEWCLOSURE                       R4 P1
        4 CAPTURE                          VAL R0
        5 LOADNIL                          R5
        6 NEWCLOSURE                       R6 P2
        7 CAPTURE                          REF R5
        8 CAPTURE                          VAL R1
        9 NEWCLOSURE                       R7 P3
       10 CAPTURE                          VAL R2
       11 NEWCLOSURE                       R8 P4
       12 CAPTURE                          VAL R0
       13 CAPTURE                          VAL R7
       14 CAPTURE                          UPVAL U0
       15 NEWCLOSURE                       R9 P5
       16 CAPTURE                          VAL R7
       17 NEWCLOSURE                       R10 P6
       18 CAPTURE                          VAL R0
       19 NEWCLOSURE                       R11 P7
       20 CAPTURE                          VAL R0
       21 NEWCLOSURE                       R12 P8
       22 CAPTURE                          VAL R10
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          VAL R11
       26 NEWCLOSURE                       R13 P9
       27 CAPTURE                          VAL R3
       28 CAPTURE                          UPVAL U2
       29 CAPTURE                          VAL R8
       30 CAPTURE                          VAL R12
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U3
       33 NEWCLOSURE                       R14 P10
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R8
       36 CAPTURE                          VAL R9
       37 CAPTURE                          VAL R12
       38 CAPTURE                          UPVAL U4
       39 DUPCLOSURE                       R15 K0 [PROTO_21]
       40 CAPTURE                          UPVAL U5
       41 NEWCLOSURE                       R16 P12
       42 CAPTURE                          UPVAL U6
       43 CAPTURE                          VAL R0
       44 NEWCLOSURE                       R17 P13
       45 CAPTURE                          VAL R0
       46 NEWCLOSURE                       R18 P14
       47 CAPTURE                          VAL R0
       48 NEWCLOSURE                       R19 P15
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R18
       51 NEWCLOSURE                       R20 P16
       52 CAPTURE                          VAL R0
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R15
       55 CAPTURE                          VAL R9
       56 CAPTURE                          REF R5
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R16
       59 CAPTURE                          UPVAL U6
       60 CAPTURE                          VAL R19
       61 NEWCLOSURE                       R21 P17
       62 CAPTURE                          VAL R0
       63 CAPTURE                          VAL R3
       64 CAPTURE                          UPVAL U7
       65 NEWCLOSURE                       R22 P18
       66 CAPTURE                          VAL R0
       67 CAPTURE                          UPVAL U8
       68 CAPTURE                          VAL R3
       69 DUPTABLE                         R23 K7 [{"awaitSettled", "list", "details", "resolve", "complete", "cancel"}]
       70 NEWCLOSURE                       R24 P19
       71 CAPTURE                          VAL R3
       72 CAPTURE                          UPVAL U2
       73 SETTABLEKS                       R24 R23 K1 ["awaitSettled"]
       75 SETTABLEKS                       R13 R23 K2 ["list"]
       77 SETTABLEKS                       R14 R23 K3 ["details"]
       79 SETTABLEKS                       R20 R23 K4 ["resolve"]
       81 SETTABLEKS                       R21 R23 K5 ["complete"]
       83 SETTABLEKS                       R22 R23 K6 ["cancel"]
       85 CLOSEUPVALS                      R5
       86 RETURN                           R23 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K6 [{[1] = "UseSource", ["main"] = "UseTarget", ["manual"] = "Manual"}]
        2 DUPTABLE                         R1 K8 [{[1] = True, ["main"] = True}]
        3 DUPTABLE                         R2 K11 [{["Loading"] = True, ["Recovering"] = True}]
        4 DUPTABLE                         R3 K13 [{["Merging"] = True}]
        5 DUPTABLE                         R4 K14 [{["Merging"] = True, ["Recovering"] = True}]
        6 DUPTABLE                         R5 K19 [{["valueBytes"] = 4096, ["textCap"] = 200}]
        7 DUPTABLE                         R6 K22 [{["valueBytes"] = 1048576, ["textCap"] = 16000}]
        8 DUPCLOSURE                       R7 K23 [PROTO_0]
        9 DUPCLOSURE                       R8 K24 [PROTO_1]
       10 DUPCLOSURE                       R9 K25 [PROTO_2]
       11 CAPTURE                          VAL R8
       12 DUPCLOSURE                       R10 K26 [PROTO_3]
       13 NEWTABLE                         R11 1 0
       15 DUPCLOSURE                       R12 K27 [PROTO_34]
       16 CAPTURE                          VAL R10
       17 CAPTURE                          VAL R9
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R5
       20 CAPTURE                          VAL R6
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R4
       25 SETTABLEKS                       R12 R11 K28 ["new"]
       27 RETURN                           R11 1
