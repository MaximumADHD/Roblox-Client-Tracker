PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+2]
        7 RETURN                           R0 1
        8 NEWTABLE                         R1 0 0
       10 MOVE                             R2 R0
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETUPVAL                         R7 0
       15 MOVE                             R8 R6
       16 CALL                             R7 1 1
       17 SETTABLE                         R7 R1 R5
       18 FORGLOOP                         R2 2 ; [-5]
       20 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 FASTCALL1                        TYPE R1 ; [+3]
        6 MOVE                             R4 R1
        7 GETIMPORT                        R3 K1 [type]
        9 CALL                             R3 1 1
       10 JUMPIFEQ                         R2 R3 ; [+3]
       12 LOADB                            R2 0
       13 RETURN                           R2 1
       14 FASTCALL1                        TYPE R0 ; [+3]
       15 MOVE                             R3 R0
       16 GETIMPORT                        R2 K1 [type]
       18 CALL                             R2 1 1
       19 JUMPIFEQKS                       R2 K2 ["table"] ; [+6]
       21 JUMPIFEQ                         R0 R1 ; [+2]
       23 LOADB                            R2 0 +1
       24 LOADB                            R2 1
       25 RETURN                           R2 1
       26 MOVE                             R2 R0
       27 LOADNIL                          R3
       28 LOADNIL                          R4
       29 FORGPREP                         R2
       30 GETUPVAL                         R7 0
       31 MOVE                             R8 R6
       32 GETTABLE                         R9 R1 R5
       33 CALL                             R7 2 1
       34 JUMPIF                           R7 ; [+2]
       35 LOADB                            R7 0
       36 RETURN                           R7 1
       37 FORGLOOP                         R2 2 ; [-8]
       39 MOVE                             R2 R1
       40 LOADNIL                          R3
       41 LOADNIL                          R4
       42 FORGPREP                         R2
       43 GETTABLE                         R7 R0 R5
       44 JUMPIFNOTEQKNIL                  R7 ; [+3]
       46 LOADB                            R7 0
       47 RETURN                           R7 1
       48 FORGLOOP                         R2 1 ; [-6]
       50 LOADB                            R2 1
       51 RETURN                           R2 1

PROTO_2:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["writeErrors"]
        2 JUMPIF                           R1 ; [+2]
        3 NEWTABLE                         R1 0 0
        5 RETURN                           R1 1

PROTO_4:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 LOADK                            R9 K0 ["%*: %*"]
        7 GETTABLEKS                       R13 R6 K2 ["name"]
        9 ORK                              R12 R13 K1 ["write"]
       10 FASTCALL1                        TOSTRING R12 ; [+2]
       11 GETIMPORT                        R11 K4 [tostring]
       13 CALL                             R11 1 1
       14 GETTABLEKS                       R13 R6 K5 ["message"]
       16 JUMPIF                           R13 ; [+4]
       17 GETTABLEKS                       R13 R6 K6 ["status"]
       19 JUMPIF                           R13 ; [+1]
       20 LOADK                            R13 K7 ["failed"]
       21 FASTCALL1                        TOSTRING R13 ; [+2]
       22 GETIMPORT                        R12 K4 [tostring]
       24 CALL                             R12 1 1
       25 NAMECALL                         R9 R9 K8 ["format"]
       27 CALL                             R9 3 1
       28 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       30 MOVE                             R8 R1
       31 GETIMPORT                        R7 K11 [table.insert]
       33 CALL                             R7 2 0
       34 FORGLOOP                         R2 2 ; [-29]
       36 GETIMPORT                        R2 K13 [table.concat]
       38 MOVE                             R3 R1
       39 LOADK                            R4 K14 ["; "]
       40 CALL                             R2 2 -1
       41 RETURN                           R2 -1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["writeErrors"]
        2 JUMPIF                           R1 ; [+2]
        3 NEWTABLE                         R1 0 0
        5 LENGTH                           R2 R1
        6 LOADN                            R3 0
        7 JUMPIFNOTLT                      R3 R2 ; [+5]
        9 GETUPVAL                         R2 0
       10 MOVE                             R3 R1
       11 CALL                             R2 1 -1
       12 RETURN                           R2 -1
       13 GETTABLEKS                       R2 R0 K1 ["status"]
       15 JUMPIFEQKNIL                     R2 ; [+12]
       17 GETTABLEKS                       R2 R0 K1 ["status"]
       19 JUMPIFEQKN                       R2 K2 [200] ; [+8]
       21 LOADK                            R2 K3 ["Save failed (HTTP %*)"]
       22 GETTABLEKS                       R4 R0 K1 ["status"]
       24 NAMECALL                         R2 R2 K4 ["format"]
       26 CALL                             R2 2 1
       27 RETURN                           R2 1
       28 LOADNIL                          R2
       29 RETURN                           R2 1

PROTO_6:
        0 DUPTABLE                         R1 K10 [{[1] = , ["value"] = , ["baseline"] = , ["capabilities"] = , ["isLoading"] = False, ["isSaving"] = False, ["loadError"], ["saveError"] = }]
        1 SETTABLEKS                       R0 R1 K8 ["loadError"]
        3 RETURN                           R1 1

PROTO_7:
        0 DUPTABLE                         R0 K11 [{[1] = , ["value"] = , ["baseline"] = , ["capabilities"] = , ["isLoading"] = True, ["isSaving"] = False, ["loadError"] = , ["saveError"] = }]
        1 RETURN                           R0 1

PROTO_8:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["value"]
        3 JUMPIFEQKNIL                     R2 ; [+13]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R2 R0 K1 ["baseline"]
        8 JUMPIFEQKNIL                     R2 ; [+8]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R3 R0 K0 ["value"]
       13 GETTABLEKS                       R4 R0 K1 ["baseline"]
       15 CALL                             R2 2 1
       16 NOT                              R1 R2
       17 RETURN                           R1 1

PROTO_9:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["value"]
        3 JUMPIFEQKNIL                     R2 ; [+9]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R2 R0 K1 ["baseline"]
        8 JUMPIFEQKNIL                     R2 ; [+4]
       10 GETTABLEKS                       R2 R0 K2 ["isSaving"]
       12 NOT                              R1 R2
       13 RETURN                           R1 1

PROTO_10:
        0 GETTABLEKS                       R5 R1 K0 ["layout"]
        2 GETTABLEKS                       R5 R5 K1 ["version"]
        4 FASTCALL1                        TOSTRING R5 ; [+2]
        5 GETIMPORT                        R4 K3 [tostring]
        7 CALL                             R4 1 1
        8 GETTABLEKS                       R5 R1 K1 ["version"]
       10 JUMPIFEQ                         R4 R5 ; [+2]
       12 LOADB                            R3 0 +1
       13 LOADB                            R3 1
       14 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       16 LOADK                            R4 K4 ["SDUI form template version does not match layout version"]
       17 GETIMPORT                        R2 K6 [assert]
       19 CALL                             R2 2 0
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R2 R2 K7 ["join"]
       23 GETTABLEKS                       R3 R1 K8 ["saved"]
       25 GETTABLEKS                       R4 R1 K9 ["catalogs"]
       27 CALL                             R2 2 1
       28 NEWTABLE                         R3 0 0
       30 GETTABLEKS                       R4 R1 K8 ["saved"]
       32 LOADNIL                          R5
       33 LOADNIL                          R6
       34 FORGPREP                         R4
       35 FASTCALL2                        TABLE_INSERT R3 R7 ; [+5]
       37 MOVE                             R10 R3
       38 MOVE                             R11 R7
       39 GETIMPORT                        R9 K12 [table.insert]
       41 CALL                             R9 2 0
       42 FORGLOOP                         R4 1 ; [-8]
       44 DUPTABLE                         R4 K24 [{["wire"], ["value"], ["baseline"], ["capabilities"], ["saveGroups"], ["isLoading"] = False, ["isSaving"] = False, ["loadError"] = , ["saveError"] = }]
       45 GETTABLEKS                       R5 R1 K0 ["layout"]
       47 SETTABLEKS                       R5 R4 K13 ["wire"]
       49 GETUPVAL                         R5 1
       50 MOVE                             R6 R2
       51 CALL                             R5 1 1
       52 SETTABLEKS                       R5 R4 K14 ["value"]
       54 GETUPVAL                         R5 1
       55 MOVE                             R6 R2
       56 CALL                             R5 1 1
       57 SETTABLEKS                       R5 R4 K15 ["baseline"]
       59 GETUPVAL                         R5 1
       60 GETTABLEKS                       R6 R1 K16 ["capabilities"]
       62 CALL                             R5 1 1
       63 SETTABLEKS                       R5 R4 K16 ["capabilities"]
       65 SETTABLEKS                       R3 R4 K17 ["saveGroups"]
       67 LOADK                            R5 K25 ["Page ready"]
       68 RETURN                           R4 2

PROTO_11:
        0 LOADNIL                          R2
        1 GETTABLEKS                       R3 R1 K0 ["pageEntries"]
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K1 ["inputData"]
        8 JUMPIFEQKNIL                     R8 ; [+6]
       10 GETTABLEKS                       R8 R7 K1 ["inputData"]
       12 GETTABLEKS                       R2 R8 K2 ["sandboxContent"]
       14 JUMP                             ; [+1]
       15 LOADNIL                          R2
       16 JUMPIFNOTEQKNIL                  R2 ; [+3]
       18 FORGLOOP                         R3 2 ; [-13]
       20 FASTCALL2K                       ASSERT R2 K3 ; [+5]
       22 MOVE                             R4 R2
       23 LOADK                            R5 K3 ["SDUI page has no sandboxContent"]
       24 GETIMPORT                        R3 K5 [assert]
       26 CALL                             R3 2 1
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K6 ["applyResolved"]
       30 MOVE                             R5 R0
       31 DUPTABLE                         R6 K12 [{"version", "layout", "saved", "catalogs", "capabilities"}]
       32 GETTABLEKS                       R8 R3 K8 ["layout"]
       34 GETTABLEKS                       R8 R8 K7 ["version"]
       36 FASTCALL1                        TOSTRING R8 ; [+2]
       37 GETIMPORT                        R7 K14 [tostring]
       39 CALL                             R7 1 1
       40 SETTABLEKS                       R7 R6 K7 ["version"]
       42 GETTABLEKS                       R7 R3 K8 ["layout"]
       44 SETTABLEKS                       R7 R6 K8 ["layout"]
       46 GETTABLEKS                       R7 R3 K9 ["saved"]
       48 SETTABLEKS                       R7 R6 K9 ["saved"]
       50 GETTABLEKS                       R7 R3 K10 ["catalogs"]
       52 SETTABLEKS                       R7 R6 K10 ["catalogs"]
       54 GETTABLEKS                       R7 R3 K11 ["capabilities"]
       56 SETTABLEKS                       R7 R6 K11 ["capabilities"]
       58 CALL                             R4 2 -1
       59 RETURN                           R4 -1

PROTO_12:
        0 DUPTABLE                         R2 K10 [{[1] = , ["value"] = , ["baseline"] = , ["capabilities"] = , ["isLoading"] = False, ["isSaving"] = False, ["loadError"], ["saveError"] = }]
        1 SETTABLEKS                       R1 R2 K8 ["loadError"]
        3 RETURN                           R2 1

PROTO_13:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETTABLEKS                       R3 R1 K3 ["data"]
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K4 ["capabilities"]
        8 SETTABLEKS                       R3 R2 K4 ["capabilities"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K5 ["evaluateTree"]
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K7 [{"data", "saved"}]
       15 SETTABLEKS                       R2 R5 K3 ["data"]
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K8 ["baseline"]
       20 SETTABLEKS                       R6 R5 K6 ["saved"]
       22 CALL                             R3 2 -1
       23 RETURN                           R3 -1

PROTO_14:
        0 GETTABLEKS                       R4 R0 K0 ["wire"]
        2 JUMPIFEQKNIL                     R4 ; [+6]
        4 GETTABLEKS                       R3 R0 K0 ["wire"]
        6 GETTABLEKS                       R3 R3 K1 ["routes"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R3
       10 JUMPIFNOTEQKNIL                  R3 ; [+2]
       12 RETURN                           R0 1
       13 GETTABLE                         R4 R3 R1
       14 JUMPIFEQKNIL                     R4 ; [+7]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K2 ["canEdit"]
       19 MOVE                             R6 R0
       20 CALL                             R5 1 1
       21 JUMPIF                           R5 ; [+1]
       22 RETURN                           R0 1
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R6 R0 K3 ["value"]
       26 CALL                             R5 1 1
       27 GETTABLEKS                       R8 R4 K4 ["group"]
       29 GETTABLE                         R7 R5 R8
       30 FASTCALL1                        TYPE R7 ; [+2]
       31 GETIMPORT                        R6 K6 [type]
       33 CALL                             R6 1 1
       34 JUMPIFEQKS                       R6 K7 ["table"] ; [+2]
       36 RETURN                           R0 1
       37 GETTABLEKS                       R7 R4 K4 ["group"]
       39 GETTABLE                         R6 R5 R7
       40 GETTABLEKS                       R7 R4 K8 ["key"]
       42 SETTABLE                         R2 R6 R7
       43 GETTABLEKS                       R6 R0 K0 ["wire"]
       45 JUMPIFEQKNIL                     R6 ; [+24]
       47 GETTABLEKS                       R9 R6 K9 ["tree"]
       49 FASTCALL1                        TYPE R9 ; [+2]
       50 GETIMPORT                        R8 K6 [type]
       52 CALL                             R8 1 1
       53 JUMPIFNOTEQKS                    R8 K7 ["table"] ; [+16]
       55 GETTABLEKS                       R9 R6 K9 ["tree"]
       57 GETTABLEKS                       R9 R9 K10 ["effects"]
       59 FASTCALL1                        TYPE R9 ; [+2]
       60 GETIMPORT                        R8 K6 [type]
       62 CALL                             R8 1 1
       63 JUMPIFNOTEQKS                    R8 K7 ["table"] ; [+6]
       65 GETTABLEKS                       R7 R6 K9 ["tree"]
       67 GETTABLEKS                       R7 R7 K10 ["effects"]
       69 JUMP                             ; [+1]
       70 LOADNIL                          R7
       71 GETIMPORT                        R8 K12 [table.clone]
       73 MOVE                             R9 R0
       74 CALL                             R8 1 1
       75 GETUPVAL                         R9 2
       76 GETTABLEKS                       R9 R9 K13 ["applyEffects"]
       78 MOVE                             R10 R5
       79 MOVE                             R11 R1
       80 MOVE                             R12 R7
       81 MOVE                             R13 R3
       82 NEWCLOSURE                       R14 P0
       83 CAPTURE                          VAL R0
       84 CAPTURE                          UPVAL U3
       85 CALL                             R9 5 1
       86 SETTABLEKS                       R9 R8 K3 ["value"]
       88 LOADNIL                          R9
       89 SETTABLEKS                       R9 R8 K14 ["saveError"]
       91 RETURN                           R8 1

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["baseline"]
        2 JUMPIFEQKNIL                     R1 ; [+4]
        4 GETTABLEKS                       R1 R0 K1 ["isSaving"]
        6 JUMPIFNOT                        R1 ; [+1]
        7 RETURN                           R0 1
        8 GETIMPORT                        R1 K4 [table.clone]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R3 R0 K0 ["baseline"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R2 R1 K5 ["value"]
       18 LOADNIL                          R2
       19 SETTABLEKS                       R2 R1 K6 ["saveError"]
       21 RETURN                           R1 1

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["value"]
        2 GETTABLEKS                       R3 R0 K1 ["baseline"]
        4 JUMPIFEQKNIL                     R2 ; [+6]
        6 JUMPIFEQKNIL                     R3 ; [+4]
        8 GETTABLEKS                       R4 R0 K2 ["isSaving"]
       10 JUMPIFNOT                        R4 ; [+3]
       11 MOVE                             R4 R0
       12 LOADNIL                          R5
       13 RETURN                           R4 2
       14 GETTABLEKS                       R4 R0 K3 ["wire"]
       16 JUMPIFNOT                        R1 ; [+35]
       17 JUMPIFEQKNIL                     R4 ; [+34]
       19 GETTABLEKS                       R5 R4 K4 ["tree"]
       21 JUMPIFEQKNIL                     R5 ; [+30]
       23 GETIMPORT                        R5 K7 [table.clone]
       25 MOVE                             R6 R2
       26 CALL                             R5 1 1
       27 GETTABLEKS                       R6 R0 K8 ["capabilities"]
       29 SETTABLEKS                       R6 R5 K8 ["capabilities"]
       31 GETUPVAL                         R6 0
       32 GETTABLEKS                       R6 R6 K9 ["evaluateTree"]
       34 GETTABLEKS                       R7 R4 K4 ["tree"]
       36 DUPTABLE                         R8 K12 [{"data", "saved"}]
       37 SETTABLEKS                       R5 R8 K10 ["data"]
       39 SETTABLEKS                       R3 R8 K11 ["saved"]
       41 CALL                             R6 2 1
       42 GETUPVAL                         R7 1
       43 GETTABLEKS                       R7 R7 K13 ["expectsPass"]
       45 GETTABLEKS                       R8 R6 K14 ["validate"]
       47 CALL                             R7 1 1
       48 JUMPIF                           R7 ; [+3]
       49 MOVE                             R7 R0
       50 LOADNIL                          R8
       51 RETURN                           R7 2
       52 NEWTABLE                         R5 0 0
       54 GETTABLEKS                       R6 R0 K15 ["saveGroups"]
       56 JUMPIF                           R6 ; [+2]
       57 NEWTABLE                         R6 0 0
       59 LOADNIL                          R7
       60 LOADNIL                          R8
       61 FORGPREP                         R6
       62 GETUPVAL                         R11 2
       63 GETTABLE                         R12 R2 R10
       64 GETTABLE                         R13 R3 R10
       65 CALL                             R11 2 1
       66 JUMPIF                           R11 ; [+4]
       67 GETUPVAL                         R11 3
       68 GETTABLE                         R12 R2 R10
       69 CALL                             R11 1 1
       70 SETTABLE                         R11 R5 R10
       71 FORGLOOP                         R6 2 ; [-10]
       73 GETIMPORT                        R6 K7 [table.clone]
       75 MOVE                             R7 R0
       76 CALL                             R6 1 1
       77 LOADB                            R7 1
       78 SETTABLEKS                       R7 R6 K2 ["isSaving"]
       80 LOADNIL                          R7
       81 SETTABLEKS                       R7 R6 K16 ["saveError"]
       83 MOVE                             R7 R6
       84 MOVE                             R8 R5
       85 RETURN                           R7 2

PROTO_17:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 1
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADB                            R3 0
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["canEdit"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+2]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 GETIMPORT                        R1 K3 [table.clone]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 1
       12 LOADB                            R2 1
       13 SETTABLEKS                       R2 R1 K4 ["isSaving"]
       15 LOADNIL                          R2
       16 SETTABLEKS                       R2 R1 K5 ["saveError"]
       18 RETURN                           R1 1

PROTO_20:
        0 GETTABLEKS                       R4 R1 K0 ["writeErrors"]
        2 JUMPIF                           R4 ; [+2]
        3 NEWTABLE                         R4 0 0
        5 LENGTH                           R5 R4
        6 LOADN                            R6 0
        7 JUMPIFNOTLT                      R6 R5 ; [+6]
        9 GETUPVAL                         R5 0
       10 MOVE                             R6 R4
       11 CALL                             R5 1 1
       12 MOVE                             R3 R5
       13 JUMP                             ; [+17]
       14 GETTABLEKS                       R5 R1 K1 ["status"]
       16 JUMPIFEQKNIL                     R5 ; [+13]
       18 GETTABLEKS                       R5 R1 K1 ["status"]
       20 JUMPIFEQKN                       R5 K2 [200] ; [+9]
       22 LOADK                            R5 K3 ["Save failed (HTTP %*)"]
       23 GETTABLEKS                       R7 R1 K1 ["status"]
       25 NAMECALL                         R5 R5 K4 ["format"]
       27 CALL                             R5 2 1
       28 MOVE                             R3 R5
       29 JUMP                             ; [+1]
       30 LOADNIL                          R3
       31 JUMPIFEQKNIL                     R3 ; [+8]
       33 GETUPVAL                         R4 1
       34 GETTABLEKS                       R4 R4 K5 ["failSaved"]
       36 MOVE                             R5 R0
       37 MOVE                             R6 R3
       38 CALL                             R4 2 -1
       39 RETURN                           R4 -1
       40 GETTABLEKS                       R4 R0 K6 ["value"]
       42 GETTABLEKS                       R5 R0 K7 ["baseline"]
       44 GETIMPORT                        R6 K10 [table.clone]
       46 MOVE                             R7 R0
       47 CALL                             R6 1 1
       48 JUMPIFEQKNIL                     R4 ; [+115]
       50 JUMPIFEQKNIL                     R5 ; [+113]
       52 LOADNIL                          R7
       53 LOADNIL                          R8
       54 JUMPIFEQKNIL                     R2 ; [+8]
       56 MOVE                             R9 R2
       57 MOVE                             R10 R1
       58 MOVE                             R11 R4
       59 MOVE                             R12 R5
       60 CALL                             R9 3 2
       61 MOVE                             R7 R9
       62 MOVE                             R8 R10
       63 GETTABLEKS                       R9 R1 K11 ["refreshedData"]
       65 JUMPIFEQKNIL                     R9 ; [+56]
       67 NEWTABLE                         R9 0 0
       69 MOVE                             R10 R7
       70 JUMPIF                           R10 ; [+2]
       71 NEWTABLE                         R10 0 0
       73 LOADNIL                          R11
       74 LOADNIL                          R12
       75 FORGPREP                         R10
       76 FASTCALL2                        TABLE_INSERT R9 R13 ; [+5]
       78 MOVE                             R16 R9
       79 MOVE                             R17 R13
       80 GETIMPORT                        R15 K13 [table.insert]
       82 CALL                             R15 2 0
       83 FORGLOOP                         R10 1 ; [-8]
       85 GETIMPORT                        R10 K10 [table.clone]
       87 MOVE                             R11 R1
       88 CALL                             R10 1 1
       89 SETTABLEKS                       R9 R10 K14 ["committedGroups"]
       91 GETUPVAL                         R11 1
       92 GETTABLEKS                       R11 R11 K15 ["commitSaved"]
       94 MOVE                             R12 R0
       95 NEWTABLE                         R13 0 0
       97 MOVE                             R14 R10
       98 CALL                             R11 3 1
       99 JUMPIFEQKNIL                     R8 ; [+21]
      101 GETTABLEKS                       R12 R11 K6 ["value"]
      103 JUMPIFEQKNIL                     R12 ; [+17]
      105 GETUPVAL                         R12 2
      106 GETTABLEKS                       R13 R11 K6 ["value"]
      108 CALL                             R12 1 1
      109 MOVE                             R13 R8
      110 LOADNIL                          R14
      111 LOADNIL                          R15
      112 FORGPREP                         R13
      113 GETUPVAL                         R18 2
      114 MOVE                             R19 R17
      115 CALL                             R18 1 1
      116 SETTABLE                         R18 R12 R16
      117 FORGLOOP                         R13 2 ; [-5]
      119 SETTABLEKS                       R12 R11 K6 ["value"]
      121 RETURN                           R11 1
      122 FASTCALL1                        TYPE R7 ; [+3]
      123 MOVE                             R10 R7
      124 GETIMPORT                        R9 K17 [type]
      126 CALL                             R9 1 1
      127 JUMPIFEQKS                       R9 K8 ["table"] ; [+5]
      129 LOADB                            R9 0
      130 SETTABLEKS                       R9 R6 K18 ["isSaving"]
      132 RETURN                           R6 1
      133 GETUPVAL                         R9 2
      134 MOVE                             R10 R4
      135 CALL                             R9 1 1
      136 GETUPVAL                         R10 2
      137 MOVE                             R11 R5
      138 CALL                             R10 1 1
      139 MOVE                             R11 R7
      140 LOADNIL                          R12
      141 LOADNIL                          R13
      142 FORGPREP                         R11
      143 GETUPVAL                         R16 2
      144 JUMPIFEQKNIL                     R8 ; [+6]
      146 GETTABLE                         R18 R8 R14
      147 JUMPIFEQKNIL                     R18 ; [+3]
      149 GETTABLE                         R17 R8 R14
      150 JUMP                             ; [+1]
      151 MOVE                             R17 R15
      152 CALL                             R16 1 1
      153 SETTABLE                         R16 R9 R14
      154 GETUPVAL                         R16 2
      155 MOVE                             R17 R15
      156 CALL                             R16 1 1
      157 SETTABLE                         R16 R10 R14
      158 FORGLOOP                         R11 2 ; [-16]
      160 SETTABLEKS                       R9 R6 K6 ["value"]
      162 SETTABLEKS                       R10 R6 K7 ["baseline"]
      164 LOADB                            R7 0
      165 SETTABLEKS                       R7 R6 K18 ["isSaving"]
      167 RETURN                           R6 1

PROTO_21:
        0 GETTABLEKS                       R3 R2 K0 ["committedGroups"]
        2 JUMPIF                           R3 ; [+2]
        3 GETTABLEKS                       R3 R2 K1 ["committed"]
        5 JUMPIFNOTEQKNIL                  R3 ; [+32]
        7 GETTABLEKS                       R5 R2 K2 ["writeErrors"]
        9 JUMPIF                           R5 ; [+2]
       10 NEWTABLE                         R5 0 0
       12 LENGTH                           R4 R5
       13 JUMPIFNOTEQKN                    R4 K3 [0] ; [+24]
       15 GETTABLEKS                       R4 R2 K4 ["status"]
       17 JUMPIFEQKNIL                     R4 ; [+5]
       19 GETTABLEKS                       R4 R2 K4 ["status"]
       21 JUMPIFNOTEQKN                    R4 K5 [200] ; [+16]
       23 NEWTABLE                         R3 0 0
       25 MOVE                             R4 R1
       26 LOADNIL                          R5
       27 LOADNIL                          R6
       28 FORGPREP                         R4
       29 FASTCALL2                        TABLE_INSERT R3 R7 ; [+5]
       31 MOVE                             R10 R3
       32 MOVE                             R11 R7
       33 GETIMPORT                        R9 K8 [table.insert]
       35 CALL                             R9 2 0
       36 FORGLOOP                         R4 1 ; [-8]
       38 GETTABLEKS                       R4 R2 K9 ["refreshedData"]
       40 JUMPIFEQKNIL                     R4 ; [+159]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K10 ["join"]
       45 GETTABLEKS                       R6 R4 K11 ["saved"]
       47 GETTABLEKS                       R7 R4 K12 ["catalogs"]
       49 CALL                             R5 2 1
       50 GETUPVAL                         R6 1
       51 GETTABLEKS                       R7 R0 K13 ["value"]
       53 JUMPIF                           R7 ; [+2]
       54 NEWTABLE                         R7 0 0
       56 CALL                             R6 1 1
       57 NEWTABLE                         R7 0 0
       59 MOVE                             R8 R3
       60 JUMPIF                           R8 ; [+2]
       61 NEWTABLE                         R8 0 0
       63 LOADNIL                          R9
       64 LOADNIL                          R10
       65 FORGPREP                         R8
       66 LOADB                            R13 1
       67 SETTABLE                         R13 R7 R12
       68 FORGLOOP                         R8 2 ; [-3]
       70 NEWTABLE                         R8 0 0
       72 MOVE                             R9 R6
       73 LOADNIL                          R10
       74 LOADNIL                          R11
       75 FORGPREP                         R9
       76 LOADB                            R14 1
       77 SETTABLE                         R14 R8 R12
       78 FORGLOOP                         R9 1 ; [-3]
       80 MOVE                             R9 R5
       81 LOADNIL                          R10
       82 LOADNIL                          R11
       83 FORGPREP                         R9
       84 LOADB                            R14 1
       85 SETTABLE                         R14 R8 R12
       86 FORGLOOP                         R9 1 ; [-3]
       88 MOVE                             R9 R8
       89 LOADNIL                          R10
       90 LOADNIL                          R11
       91 FORGPREP                         R9
       92 GETTABLEKS                       R15 R0 K13 ["value"]
       94 JUMPIFEQKNIL                     R15 ; [+5]
       96 GETTABLEKS                       R15 R0 K13 ["value"]
       98 GETTABLE                         R14 R15 R12
       99 JUMP                             ; [+1]
      100 LOADNIL                          R14
      101 GETTABLEKS                       R16 R0 K14 ["baseline"]
      103 JUMPIFEQKNIL                     R16 ; [+5]
      105 GETTABLEKS                       R16 R0 K14 ["baseline"]
      107 GETTABLE                         R15 R16 R12
      108 JUMP                             ; [+1]
      109 LOADNIL                          R15
      110 GETTABLE                         R16 R7 R12
      111 JUMPIF                           R16 ; [+10]
      112 GETUPVAL                         R16 2
      113 MOVE                             R17 R14
      114 MOVE                             R18 R15
      115 CALL                             R16 2 1
      116 JUMPIF                           R16 ; [+5]
      117 GETTABLEKS                       R17 R4 K12 ["catalogs"]
      119 GETTABLE                         R16 R17 R12
      120 JUMPIFEQKNIL                     R16 ; [+5]
      122 GETUPVAL                         R16 1
      123 GETTABLE                         R17 R5 R12
      124 CALL                             R16 1 1
      125 SETTABLE                         R16 R6 R12
      126 FORGLOOP                         R9 1 ; [-35]
      128 GETIMPORT                        R9 K16 [table.clone]
      130 MOVE                             R10 R0
      131 CALL                             R9 1 1
      132 SETTABLEKS                       R6 R9 K13 ["value"]
      134 GETUPVAL                         R10 1
      135 MOVE                             R11 R5
      136 CALL                             R10 1 1
      137 SETTABLEKS                       R10 R9 K14 ["baseline"]
      139 GETUPVAL                         R10 1
      140 GETTABLEKS                       R11 R4 K17 ["capabilities"]
      142 CALL                             R10 1 1
      143 SETTABLEKS                       R10 R9 K17 ["capabilities"]
      145 NEWTABLE                         R10 0 0
      147 GETTABLEKS                       R11 R4 K11 ["saved"]
      149 LOADNIL                          R12
      150 LOADNIL                          R13
      151 FORGPREP                         R11
      152 FASTCALL2                        TABLE_INSERT R10 R14 ; [+5]
      154 MOVE                             R17 R10
      155 MOVE                             R18 R14
      156 GETIMPORT                        R16 K8 [table.insert]
      158 CALL                             R16 2 0
      159 FORGLOOP                         R11 1 ; [-8]
      161 SETTABLEKS                       R10 R9 K18 ["saveGroups"]
      163 LOADB                            R11 0
      164 SETTABLEKS                       R11 R9 K19 ["isSaving"]
      166 GETTABLEKS                       R12 R2 K2 ["writeErrors"]
      168 JUMPIF                           R12 ; [+2]
      169 NEWTABLE                         R12 0 0
      171 LENGTH                           R13 R12
      172 LOADN                            R14 0
      173 JUMPIFNOTLT                      R14 R13 ; [+6]
      175 GETUPVAL                         R13 3
      176 MOVE                             R14 R12
      177 CALL                             R13 1 1
      178 MOVE                             R11 R13
      179 JUMP                             ; [+17]
      180 GETTABLEKS                       R13 R2 K4 ["status"]
      182 JUMPIFEQKNIL                     R13 ; [+13]
      184 GETTABLEKS                       R13 R2 K4 ["status"]
      186 JUMPIFEQKN                       R13 K5 [200] ; [+9]
      188 LOADK                            R13 K20 ["Save failed (HTTP %*)"]
      189 GETTABLEKS                       R15 R2 K4 ["status"]
      191 NAMECALL                         R13 R13 K21 ["format"]
      193 CALL                             R13 2 1
      194 MOVE                             R11 R13
      195 JUMP                             ; [+1]
      196 LOADNIL                          R11
      197 SETTABLEKS                       R11 R9 K22 ["saveError"]
      199 RETURN                           R9 1
      200 GETTABLEKS                       R5 R0 K13 ["value"]
      202 GETUPVAL                         R6 1
      203 GETTABLEKS                       R7 R0 K14 ["baseline"]
      205 CALL                             R6 1 1
      206 JUMPIFEQKNIL                     R5 ; [+16]
      208 JUMPIFEQKNIL                     R6 ; [+14]
      210 MOVE                             R7 R3
      211 JUMPIF                           R7 ; [+2]
      212 NEWTABLE                         R7 0 0
      214 LOADNIL                          R8
      215 LOADNIL                          R9
      216 FORGPREP                         R7
      217 GETUPVAL                         R12 1
      218 GETTABLE                         R13 R5 R11
      219 CALL                             R12 1 1
      220 SETTABLE                         R12 R6 R11
      221 FORGLOOP                         R7 2 ; [-5]
      223 GETIMPORT                        R7 K16 [table.clone]
      225 MOVE                             R8 R0
      226 CALL                             R7 1 1
      227 SETTABLEKS                       R6 R7 K14 ["baseline"]
      229 LOADB                            R8 0
      230 SETTABLEKS                       R8 R7 K19 ["isSaving"]
      232 GETTABLEKS                       R9 R2 K2 ["writeErrors"]
      234 JUMPIF                           R9 ; [+2]
      235 NEWTABLE                         R9 0 0
      237 LENGTH                           R10 R9
      238 LOADN                            R11 0
      239 JUMPIFNOTLT                      R11 R10 ; [+6]
      241 GETUPVAL                         R10 3
      242 MOVE                             R11 R9
      243 CALL                             R10 1 1
      244 MOVE                             R8 R10
      245 JUMP                             ; [+17]
      246 GETTABLEKS                       R10 R2 K4 ["status"]
      248 JUMPIFEQKNIL                     R10 ; [+13]
      250 GETTABLEKS                       R10 R2 K4 ["status"]
      252 JUMPIFEQKN                       R10 K5 [200] ; [+9]
      254 LOADK                            R10 K20 ["Save failed (HTTP %*)"]
      255 GETTABLEKS                       R12 R2 K4 ["status"]
      257 NAMECALL                         R10 R10 K21 ["format"]
      259 CALL                             R10 2 1
      260 MOVE                             R8 R10
      261 JUMP                             ; [+1]
      262 LOADNIL                          R8
      263 SETTABLEKS                       R8 R7 K22 ["saveError"]
      265 RETURN                           R7 1

PROTO_22:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 LOADB                            R3 0
        5 SETTABLEKS                       R3 R2 K3 ["isSaving"]
        7 SETTABLEKS                       R1 R2 K4 ["saveError"]
        9 RETURN                           R2 1

PROTO_23:
        0 NEWTABLE                         R0 16 0
        2 DUPCLOSURE                       R1 K0 [PROTO_7]
        3 SETTABLEKS                       R1 R0 K1 ["initial"]
        5 DUPCLOSURE                       R1 K2 [PROTO_8]
        6 CAPTURE                          UPVAL U0
        7 SETTABLEKS                       R1 R0 K3 ["isDirty"]
        9 DUPCLOSURE                       R1 K4 [PROTO_9]
       10 SETTABLEKS                       R1 R0 K5 ["canEdit"]
       12 DUPCLOSURE                       R1 K6 [PROTO_10]
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U2
       15 SETTABLEKS                       R1 R0 K7 ["applyResolved"]
       17 NEWCLOSURE                       R1 P4
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R1 R0 K8 ["applyPage"]
       21 DUPCLOSURE                       R1 K9 [PROTO_12]
       22 SETTABLEKS                       R1 R0 K10 ["applyError"]
       24 NEWCLOSURE                       R1 P6
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U4
       29 SETTABLEKS                       R1 R0 K11 ["setField"]
       31 DUPCLOSURE                       R1 K12 [PROTO_15]
       32 CAPTURE                          UPVAL U2
       33 SETTABLEKS                       R1 R0 K13 ["revert"]
       35 DUPCLOSURE                       R1 K14 [PROTO_16]
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          UPVAL U2
       40 DUPCLOSURE                       R2 K15 [PROTO_17]
       41 CAPTURE                          VAL R1
       42 SETTABLEKS                       R2 R0 K16 ["beginSave"]
       44 DUPCLOSURE                       R2 K17 [PROTO_18]
       45 CAPTURE                          VAL R1
       46 SETTABLEKS                       R2 R0 K18 ["beginSaveDraft"]
       48 NEWCLOSURE                       R2 P11
       49 CAPTURE                          VAL R0
       50 SETTABLEKS                       R2 R0 K19 ["beginAction"]
       52 NEWCLOSURE                       R2 P12
       53 CAPTURE                          UPVAL U6
       54 CAPTURE                          VAL R0
       55 CAPTURE                          UPVAL U2
       56 SETTABLEKS                       R2 R0 K20 ["commitAction"]
       58 DUPCLOSURE                       R2 K21 [PROTO_21]
       59 CAPTURE                          UPVAL U1
       60 CAPTURE                          UPVAL U2
       61 CAPTURE                          UPVAL U0
       62 CAPTURE                          UPVAL U6
       63 SETTABLEKS                       R2 R0 K22 ["commitSaved"]
       65 DUPCLOSURE                       R2 K23 [PROTO_22]
       66 SETTABLEKS                       R2 R0 K24 ["failSaved"]
       68 GETUPVAL                         R2 2
       69 SETTABLEKS                       R2 R0 K25 ["clone"]
       71 GETUPVAL                         R2 0
       72 SETTABLEKS                       R2 R0 K26 ["equal"]
       74 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["layout"]
       18 GETTABLEKS                       R3 R3 K9 ["LayoutStaging"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["layout"]
       25 GETTABLEKS                       R4 R4 K10 ["LayoutEvaluator"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K8 ["layout"]
       32 GETTABLEKS                       R5 R5 K11 ["LayoutMaterialize"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K12 ["form"]
       39 GETTABLEKS                       R6 R6 K13 ["FormTypes"]
       41 CALL                             R5 1 1
       42 DUPCLOSURE                       R6 K14 [PROTO_0]
       43 CAPTURE                          VAL R6
       44 DUPCLOSURE                       R7 K15 [PROTO_1]
       45 CAPTURE                          VAL R7
       46 DUPCLOSURE                       R8 K16 [PROTO_2]
       47 DUPCLOSURE                       R9 K17 [PROTO_3]
       48 DUPCLOSURE                       R10 K18 [PROTO_4]
       49 DUPCLOSURE                       R11 K19 [PROTO_5]
       50 CAPTURE                          VAL R10
       51 DUPCLOSURE                       R12 K20 [PROTO_6]
       52 DUPCLOSURE                       R13 K21 [PROTO_23]
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R4
       59 CAPTURE                          VAL R10
       60 RETURN                           R13 1
