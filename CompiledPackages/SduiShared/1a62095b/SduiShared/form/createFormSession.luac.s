PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onTelemetry"]
        3 JUMPIFNOT                        R1 ; [+8]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["onTelemetry"]
        7 MOVE                             R3 R0
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R1 K2 [pcall]
       11 CALL                             R1 2 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R0 R1 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["isDirty"]
        7 GETUPVAL                         R2 0
        8 CALL                             R1 1 1
        9 SETUPVAL                         R0 0
       10 GETUPVAL                         R2 2
       11 ADDK                             R2 R2 K1 [1]
       12 SETUPVAL                         R2 2
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R3 R0 K2 ["wire"]
       16 CALL                             R2 1 0
       17 GETUPVAL                         R2 4
       18 GETTABLEKS                       R3 R0 K3 ["baseline"]
       20 CALL                             R2 1 0
       21 GETUPVAL                         R2 5
       22 GETTABLEKS                       R3 R0 K4 ["capabilities"]
       24 CALL                             R2 1 0
       25 GETUPVAL                         R2 6
       26 GETTABLEKS                       R3 R0 K5 ["isLoading"]
       28 CALL                             R2 1 0
       29 GETUPVAL                         R2 7
       30 GETTABLEKS                       R3 R0 K6 ["isSaving"]
       32 CALL                             R2 1 0
       33 GETUPVAL                         R2 1
       34 GETTABLEKS                       R2 R2 K0 ["isDirty"]
       36 MOVE                             R3 R0
       37 CALL                             R2 1 1
       38 GETUPVAL                         R3 8
       39 MOVE                             R4 R2
       40 CALL                             R3 1 0
       41 GETUPVAL                         R3 9
       42 GETTABLEKS                       R3 R3 K7 ["onDirtyChange"]
       44 JUMPIFEQKNIL                     R3 ; [+8]
       46 JUMPIFEQ                         R2 R1 ; [+6]
       48 GETUPVAL                         R3 9
       49 GETTABLEKS                       R3 R3 K7 ["onDirtyChange"]
       51 MOVE                             R4 R2
       52 CALL                             R3 1 0
       53 GETUPVAL                         R3 10
       54 GETTABLEKS                       R4 R0 K8 ["loadError"]
       56 CALL                             R3 1 0
       57 GETUPVAL                         R3 11
       58 GETTABLEKS                       R4 R0 K9 ["saveError"]
       60 CALL                             R3 1 0
       61 GETUPVAL                         R3 12
       62 GETTABLEKS                       R4 R0 K10 ["value"]
       64 CALL                             R3 1 0
       65 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+41]
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R3 2
        4 GETTABLEKS                       R3 R3 K0 ["setField"]
        6 GETUPVAL                         R4 3
        7 MOVE                             R5 R0
        8 MOVE                             R6 R1
        9 CALL                             R3 3 -1
       10 CALL                             R2 -1 0
       11 GETUPVAL                         R3 4
       12 GETTABLEKS                       R3 R3 K1 ["peek"]
       14 GETUPVAL                         R4 5
       15 CALL                             R3 1 1
       16 GETTABLE                         R2 R3 R0
       17 JUMPIFNOT                        R2 ; [+13]
       18 GETIMPORT                        R2 K4 [table.clone]
       20 GETUPVAL                         R3 4
       21 GETTABLEKS                       R3 R3 K1 ["peek"]
       23 GETUPVAL                         R4 5
       24 CALL                             R3 1 -1
       25 CALL                             R2 -1 1
       26 LOADNIL                          R3
       27 SETTABLE                         R3 R2 R0
       28 GETUPVAL                         R3 6
       29 MOVE                             R4 R2
       30 CALL                             R3 1 0
       31 GETUPVAL                         R2 7
       32 GETTABLEKS                       R2 R2 K5 ["onChanged"]
       34 JUMPIFEQKNIL                     R2 ; [+8]
       36 GETUPVAL                         R2 7
       37 GETTABLEKS                       R2 R2 K5 ["onChanged"]
       39 GETUPVAL                         R3 3
       40 GETTABLEKS                       R3 R3 K6 ["value"]
       42 CALL                             R2 1 0
       43 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["peek"]
        6 GETUPVAL                         R3 2
        7 CALL                             R2 1 1
        8 GETTABLE                         R4 R2 R0
        9 JUMPIFEQKB                       R4 TRUE ; [+2]
       11 LOADB                            R3 0 +1
       12 LOADB                            R3 1
       13 JUMPIFNOTEQ                      R3 R1 ; [+2]
       15 RETURN                           R0 0
       16 GETIMPORT                        R3 K3 [table.clone]
       18 MOVE                             R4 R2
       19 CALL                             R3 1 1
       20 JUMPIFNOT                        R1 ; [+2]
       21 LOADB                            R4 1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R4
       24 SETTABLE                         R4 R3 R0
       25 GETUPVAL                         R4 3
       26 ADDK                             R4 R4 K4 [1]
       27 SETUPVAL                         R4 3
       28 GETUPVAL                         R4 4
       29 MOVE                             R5 R3
       30 CALL                             R4 1 0
       31 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["revert"]
        6 GETUPVAL                         R2 3
        7 CALL                             R1 1 -1
        8 CALL                             R0 -1 0
        9 GETUPVAL                         R0 4
       10 NEWTABLE                         R1 0 0
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["value"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["baseline"]
        6 GETUPVAL                         R4 1
        7 JUMPIF                           R4 ; [+4]
        8 JUMPIFEQKNIL                     R2 ; [+3]
       10 JUMPIFNOTEQKNIL                  R3 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R4 2
       14 GETUPVAL                         R5 3
       15 GETTABLEKS                       R5 R5 K2 ["clone"]
       17 MOVE                             R6 R1
       18 CALL                             R5 1 1
       19 SETTABLE                         R5 R4 R0
       20 GETIMPORT                        R4 K4 [table.clone]
       22 GETUPVAL                         R5 0
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K4 [table.clone]
       26 MOVE                             R6 R2
       27 CALL                             R5 1 1
       28 GETIMPORT                        R6 K4 [table.clone]
       30 MOVE                             R7 R3
       31 CALL                             R6 1 1
       32 SETTABLE                         R1 R5 R0
       33 SETTABLE                         R1 R6 R0
       34 SETTABLEKS                       R5 R4 K0 ["value"]
       36 SETTABLEKS                       R6 R4 K1 ["baseline"]
       38 GETUPVAL                         R7 4
       39 MOVE                             R8 R4
       40 CALL                             R7 1 0
       41 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+1]
        2 RETURN                           R0 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 JUMPIFNOT                        R0 ; [+10]
        6 GETUPVAL                         R5 1
        7 GETUPVAL                         R6 2
        8 MOVE                             R7 R1
        9 FASTPCALL                        pcall 3 ; [+2]
       10 GETIMPORT                        R4 K1 [pcall]
       12 CALL                             R4 3 2
       13 MOVE                             R2 R4
       14 MOVE                             R3 R5
       15 JUMP                             ; [+2]
       16 LOADB                            R2 0
       17 MOVE                             R3 R1
       18 GETUPVAL                         R4 3
       19 JUMPIFNOT                        R2 ; [+2]
       20 MOVE                             R5 R3
       21 JUMP                             ; [+10]
       22 GETUPVAL                         R5 4
       23 GETTABLEKS                       R5 R5 K2 ["failSaved"]
       25 GETUPVAL                         R6 2
       26 FASTCALL1                        TOSTRING R3 ; [+3]
       27 MOVE                             R8 R3
       28 GETIMPORT                        R7 K4 [tostring]
       30 CALL                             R7 1 1
       31 CALL                             R5 2 1
       32 CALL                             R4 1 0
       33 GETUPVAL                         R4 2
       34 GETTABLEKS                       R4 R4 K5 ["saveError"]
       36 JUMPIFNOTEQKNIL                  R4 ; [+13]
       38 JUMPIFNOT                        R0 ; [+62]
       39 FASTCALL1                        TYPE R1 ; [+3]
       40 MOVE                             R5 R1
       41 GETIMPORT                        R4 K7 [type]
       43 CALL                             R4 1 1
       44 JUMPIFNOTEQKS                    R4 K8 ["table"] ; [+56]
       46 GETTABLEKS                       R4 R1 K9 ["status"]
       48 JUMPIFNOTEQKN                    R4 K10 [207] ; [+52]
       50 DUPTABLE                         R4 K15 [{"operation", "outcome", "reason", "durationMs"}]
       51 GETUPVAL                         R5 5
       52 SETTABLEKS                       R5 R4 K11 ["operation"]
       54 JUMPIFNOT                        R2 ; [+14]
       55 JUMPIFNOT                        R0 ; [+13]
       56 FASTCALL1                        TYPE R1 ; [+3]
       57 MOVE                             R7 R1
       58 GETIMPORT                        R6 K7 [type]
       60 CALL                             R6 1 1
       61 JUMPIFNOTEQKS                    R6 K8 ["table"] ; [+7]
       63 GETTABLEKS                       R6 R1 K9 ["status"]
       65 JUMPIFNOTEQKN                    R6 K10 [207] ; [+3]
       67 LOADK                            R5 K16 ["partial"]
       68 JUMP                             ; [+1]
       69 LOADK                            R5 K17 ["failure"]
       70 SETTABLEKS                       R5 R4 K12 ["outcome"]
       72 JUMPIF                           R0 ; [+2]
       73 LOADK                            R5 K18 ["transport"]
       74 JUMP                             ; [+4]
       75 JUMPIF                           R2 ; [+2]
       76 LOADK                            R5 K19 ["invalidResponse"]
       77 JUMP                             ; [+1]
       78 LOADK                            R5 K20 ["writeError"]
       79 SETTABLEKS                       R5 R4 K13 ["reason"]
       81 GETIMPORT                        R7 K24 [os.clock]
       83 CALL                             R7 0 1
       84 GETUPVAL                         R8 6
       85 SUB                              R6 R7 R8
       86 MULK                             R5 R6 K21 [1000]
       87 SETTABLEKS                       R5 R4 K14 ["durationMs"]
       89 GETUPVAL                         R5 7
       90 GETTABLEKS                       R5 R5 K25 ["onTelemetry"]
       92 JUMPIFNOT                        R5 ; [+8]
       93 GETUPVAL                         R6 7
       94 GETTABLEKS                       R6 R6 K25 ["onTelemetry"]
       96 MOVE                             R7 R4
       97 FASTPCALL                        pcall 2 ; [+2]
       98 GETIMPORT                        R5 K1 [pcall]
      100 CALL                             R5 2 0
      101 GETUPVAL                         R4 8
      102 JUMPIFNOT                        R4 ; [+21]
      103 GETUPVAL                         R4 8
      104 GETUPVAL                         R6 2
      105 GETTABLEKS                       R6 R6 K5 ["saveError"]
      107 JUMPIFEQKNIL                     R6 ; [+10]
      109 LOADK                            R5 K26 ["%* failed: %*"]
      110 GETUPVAL                         R7 9
      111 GETUPVAL                         R8 2
      112 GETTABLEKS                       R8 R8 K5 ["saveError"]
      114 NAMECALL                         R5 R5 K27 ["format"]
      116 CALL                             R5 3 1
      117 JUMP                             ; [+5]
      118 LOADK                            R5 K28 ["%* committed"]
      119 GETUPVAL                         R7 9
      120 NAMECALL                         R5 R5 K27 ["format"]
      122 CALL                             R5 2 1
      123 CALL                             R4 1 0
      124 GETUPVAL                         R4 2
      125 GETTABLEKS                       R4 R4 K5 ["saveError"]
      127 JUMPIFNOTEQKNIL                  R4 ; [+5]
      129 GETUPVAL                         R4 10
      130 JUMPIFNOT                        R4 ; [+2]
      131 GETUPVAL                         R4 10
      132 CALL                             R4 0 0
      133 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["savePage"]
        4 GETUPVAL                         R3 2
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R1 K2 [pcall]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 0
       10 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R5 K2 [os.clock]
        2 CALL                             R5 0 1
        3 NEWCLOSURE                       R6 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          VAL R3
       10 CAPTURE                          VAL R5
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          VAL R2
       14 CAPTURE                          VAL R4
       15 GETUPVAL                         R7 4
       16 GETTABLEKS                       R7 R7 K3 ["savePage"]
       18 JUMPIFNOTEQKNIL                  R7 ; [+6]
       20 MOVE                             R7 R6
       21 LOADB                            R8 1
       22 DUPTABLE                         R9 K6 [{["status"] = 200}]
       23 CALL                             R7 2 0
       24 RETURN                           R0 0
       25 GETIMPORT                        R7 K9 [task.spawn]
       27 NEWCLOSURE                       R8 P1
       28 CAPTURE                          VAL R6
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          VAL R0
       31 CALL                             R7 1 0
       32 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["commitSaved"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 MOVE                             R5 R1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+9]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["peek"]
        5 GETUPVAL                         R1 2
        6 CALL                             R0 1 1
        7 GETTABLEKS                       R0 R0 K1 ["cannotSave"]
        9 JUMPIFNOTEQKB                    R0 TRUE ; [+3]
       11 LOADB                            R0 0
       12 RETURN                           R0 1
       13 GETUPVAL                         R0 3
       14 GETTABLEKS                       R0 R0 K2 ["beginSave"]
       16 GETUPVAL                         R1 4
       17 CALL                             R0 1 2
       18 JUMPIFNOTEQKNIL                  R1 ; [+3]
       20 LOADB                            R2 0
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 5
       23 MOVE                             R3 R0
       24 CALL                             R2 1 0
       25 GETUPVAL                         R2 6
       26 DUPTABLE                         R3 K4 [{"diff"}]
       27 SETTABLEKS                       R1 R3 K3 ["diff"]
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R1
       32 LOADK                            R5 K5 ["Save"]
       33 LOADK                            R6 K6 ["save"]
       34 GETUPVAL                         R7 7
       35 GETTABLEKS                       R7 R7 K7 ["onSaved"]
       37 CALL                             R2 5 0
       38 LOADB                            R2 1
       39 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["commitSaved"]
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 MOVE                             R5 R1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+17]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["savePage"]
        5 JUMPIFEQKNIL                     R1 ; [+13]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["capabilities"]
       10 JUMPIFEQKNIL                     R1 ; [+8]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K1 ["capabilities"]
       15 GETTABLEKS                       R1 R1 K2 ["canEdit"]
       17 JUMPIFEQKB                       R1 TRUE ; [+3]
       19 LOADB                            R1 0
       20 RETURN                           R1 1
       21 GETUPVAL                         R1 3
       22 GETTABLEKS                       R1 R1 K3 ["beginSaveDraft"]
       24 GETUPVAL                         R2 2
       25 CALL                             R1 1 2
       26 JUMPIFNOTEQKNIL                  R2 ; [+3]
       28 LOADB                            R3 0
       29 RETURN                           R3 1
       30 GETIMPORT                        R3 K5 [next]
       32 MOVE                             R4 R2
       33 CALL                             R3 1 1
       34 JUMPIFNOTEQKNIL                  R3 ; [+6]
       36 JUMPIFNOT                        R0 ; [+2]
       37 MOVE                             R3 R0
       38 CALL                             R3 0 0
       39 LOADB                            R3 1
       40 RETURN                           R3 1
       41 GETUPVAL                         R3 4
       42 MOVE                             R4 R1
       43 CALL                             R3 1 0
       44 GETUPVAL                         R3 5
       45 DUPTABLE                         R4 K7 [{"diff"}]
       46 SETTABLEKS                       R2 R4 K6 ["diff"]
       48 NEWCLOSURE                       R5 P0
       49 CAPTURE                          UPVAL U3
       50 CAPTURE                          VAL R2
       51 LOADK                            R6 K8 ["Save draft"]
       52 LOADK                            R7 K9 ["saveDraft"]
       53 MOVE                             R8 R0
       54 CALL                             R3 5 0
       55 LOADB                            R3 1
       56 RETURN                           R3 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["commitAction"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 GETUPVAL                         R5 1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

PROTO_14:
        0 GETUPVAL                         R4 0
        1 JUMPIFNOT                        R4 ; [+2]
        2 LOADB                            R4 0
        3 RETURN                           R4 1
        4 JUMPIFEQKNIL                     R3 ; [+14]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K0 ["confirm"]
        9 JUMPIFEQKNIL                     R4 ; [+9]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K0 ["confirm"]
       14 MOVE                             R5 R3
       15 CALL                             R4 1 1
       16 JUMPIF                           R4 ; [+2]
       17 LOADB                            R4 0
       18 RETURN                           R4 1
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K1 ["beginAction"]
       22 GETUPVAL                         R5 3
       23 CALL                             R4 1 1
       24 JUMPIFNOTEQKNIL                  R4 ; [+3]
       26 LOADB                            R5 0
       27 RETURN                           R5 1
       28 GETUPVAL                         R5 4
       29 MOVE                             R6 R4
       30 CALL                             R5 1 0
       31 GETUPVAL                         R5 5
       32 MOVE                             R6 R0
       33 NEWCLOSURE                       R7 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R2
       36 MOVE                             R8 R1
       37 LOADK                            R9 K2 ["action"]
       38 CALL                             R5 4 0
       39 LOADB                            R5 1
       40 RETURN                           R5 1

PROTO_15:
        0 LOADNIL                          R3
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R5 R0
        3 GETIMPORT                        R4 K1 [type]
        5 CALL                             R4 1 1
        6 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+10]
        8 GETTABLEKS                       R4 R0 K3 ["refreshedData"]
       10 JUMPIFEQKNIL                     R4 ; [+6]
       12 GETTABLEKS                       R4 R0 K3 ["refreshedData"]
       14 GETTABLEKS                       R3 R4 K4 ["saved"]
       16 JUMP                             ; [+30]
       17 FASTCALL1                        TYPE R0 ; [+3]
       18 MOVE                             R5 R0
       19 GETIMPORT                        R4 K1 [type]
       21 CALL                             R4 1 1
       22 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+24]
       24 GETTABLEKS                       R4 R0 K5 ["ready"]
       26 JUMPIFNOTEQKB                    R4 TRUE ; [+20]
       28 GETTABLEKS                       R4 R0 K6 ["pageEntries"]
       30 JUMPIFEQKNIL                     R4 ; [+16]
       32 GETUPVAL                         R4 0
       33 GETTABLEKS                       R4 R4 K7 ["applyPage"]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K8 ["initial"]
       38 CALL                             R5 0 1
       39 DUPTABLE                         R6 K9 [{"pageEntries"}]
       40 GETTABLEKS                       R7 R0 K6 ["pageEntries"]
       42 SETTABLEKS                       R7 R6 K6 ["pageEntries"]
       44 CALL                             R4 2 1
       45 GETTABLEKS                       R3 R4 K10 ["value"]
       47 NEWTABLE                         R4 0 0
       49 FASTCALL1                        TYPE R0 ; [+3]
       50 MOVE                             R6 R0
       51 GETIMPORT                        R5 K1 [type]
       53 CALL                             R5 1 1
       54 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+24]
       56 GETTABLEKS                       R5 R0 K3 ["refreshedData"]
       58 JUMPIFEQKNIL                     R5 ; [+20]
       60 GETUPVAL                         R5 1
       61 GETTABLEKS                       R5 R5 K11 ["patch"]
       63 JUMPIF                           R5 ; [+2]
       64 NEWTABLE                         R5 0 0
       66 LOADNIL                          R6
       67 LOADNIL                          R7
       68 FORGPREP                         R5
       69 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
       71 MOVE                             R11 R4
       72 MOVE                             R12 R8
       73 GETIMPORT                        R10 K13 [table.insert]
       75 CALL                             R10 2 0
       76 FORGLOOP                         R5 1 ; [-8]
       78 JUMP                             ; [+29]
       79 FASTCALL1                        TYPE R0 ; [+3]
       80 MOVE                             R6 R0
       81 GETIMPORT                        R5 K1 [type]
       83 CALL                             R5 1 1
       84 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+23]
       86 GETTABLEKS                       R6 R0 K14 ["committed"]
       88 FASTCALL1                        TYPE R6 ; [+2]
       89 GETIMPORT                        R5 K1 [type]
       91 CALL                             R5 1 1
       92 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+15]
       94 GETTABLEKS                       R5 R0 K14 ["committed"]
       96 LOADNIL                          R6
       97 LOADNIL                          R7
       98 FORGPREP                         R5
       99 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
      101 MOVE                             R11 R4
      102 MOVE                             R12 R9
      103 GETIMPORT                        R10 K13 [table.insert]
      105 CALL                             R10 2 0
      106 FORGLOOP                         R5 2 ; [-8]
      108 LENGTH                           R5 R4
      109 JUMPIFNOTEQKN                    R5 K15 [0] ; [+19]
      111 GETUPVAL                         R5 1
      112 GETTABLEKS                       R5 R5 K11 ["patch"]
      114 JUMPIF                           R5 ; [+2]
      115 NEWTABLE                         R5 0 0
      117 LOADNIL                          R6
      118 LOADNIL                          R7
      119 FORGPREP                         R5
      120 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
      122 MOVE                             R11 R4
      123 MOVE                             R12 R8
      124 GETIMPORT                        R10 K13 [table.insert]
      126 CALL                             R10 2 0
      127 FORGLOOP                         R5 1 ; [-8]
      129 NEWTABLE                         R5 0 0
      131 NEWTABLE                         R6 0 0
      133 GETUPVAL                         R7 1
      134 GETTABLEKS                       R7 R7 K11 ["patch"]
      136 MOVE                             R8 R4
      137 LOADNIL                          R9
      138 LOADNIL                          R10
      139 FORGPREP                         R8
      140 JUMPIFEQKNIL                     R3 ; [+55]
      142 GETTABLE                         R13 R3 R12
      143 JUMPIFEQKNIL                     R13 ; [+52]
      145 GETUPVAL                         R13 0
      146 GETTABLEKS                       R13 R13 K16 ["clone"]
      148 GETTABLE                         R14 R3 R12
      149 CALL                             R13 1 1
      150 GETUPVAL                         R14 0
      151 GETTABLEKS                       R14 R14 K16 ["clone"]
      153 MOVE                             R15 R13
      154 CALL                             R14 1 1
      155 GETTABLE                         R15 R1 R12
      156 JUMPIF                           R15 ; [+2]
      157 NEWTABLE                         R15 0 0
      159 GETTABLE                         R16 R2 R12
      160 JUMPIF                           R16 ; [+2]
      161 NEWTABLE                         R16 0 0
      163 MOVE                             R17 R15
      164 LOADNIL                          R18
      165 LOADNIL                          R19
      166 FORGPREP                         R17
      167 GETUPVAL                         R22 0
      168 GETTABLEKS                       R22 R22 K17 ["equal"]
      170 MOVE                             R23 R21
      171 GETTABLE                         R24 R16 R20
      172 CALL                             R22 2 1
      173 JUMPIF                           R22 ; [+6]
      174 GETUPVAL                         R22 0
      175 GETTABLEKS                       R22 R22 K16 ["clone"]
      177 MOVE                             R23 R21
      178 CALL                             R22 1 1
      179 SETTABLE                         R22 R14 R20
      180 FORGLOOP                         R17 2 ; [-14]
      182 MOVE                             R17 R16
      183 LOADNIL                          R18
      184 LOADNIL                          R19
      185 FORGPREP                         R17
      186 GETTABLE                         R22 R15 R20
      187 JUMPIFNOTEQKNIL                  R22 ; [+3]
      189 LOADNIL                          R22
      190 SETTABLE                         R22 R14 R20
      191 FORGLOOP                         R17 1 ; [-6]
      193 SETTABLE                         R13 R5 R12
      194 SETTABLE                         R14 R6 R12
      195 JUMP                             ; [+41]
      196 JUMPIFEQKNIL                     R7 ; [+40]
      198 GETTABLE                         R13 R7 R12
      199 JUMPIFEQKNIL                     R13 ; [+37]
      201 GETUPVAL                         R13 0
      202 GETTABLEKS                       R13 R13 K16 ["clone"]
      204 GETTABLE                         R14 R2 R12
      205 JUMPIF                           R14 ; [+2]
      206 NEWTABLE                         R14 0 0
      208 CALL                             R13 1 1
      209 GETUPVAL                         R14 0
      210 GETTABLEKS                       R14 R14 K16 ["clone"]
      212 GETTABLE                         R15 R1 R12
      213 JUMPIF                           R15 ; [+2]
      214 NEWTABLE                         R15 0 0
      216 CALL                             R14 1 1
      217 GETTABLE                         R15 R7 R12
      218 LOADNIL                          R16
      219 LOADNIL                          R17
      220 FORGPREP                         R15
      221 GETUPVAL                         R20 0
      222 GETTABLEKS                       R20 R20 K16 ["clone"]
      224 MOVE                             R21 R19
      225 CALL                             R20 1 1
      226 SETTABLE                         R20 R13 R18
      227 GETUPVAL                         R20 0
      228 GETTABLEKS                       R20 R20 K16 ["clone"]
      230 MOVE                             R21 R19
      231 CALL                             R20 1 1
      232 SETTABLE                         R20 R14 R18
      233 FORGLOOP                         R15 2 ; [-13]
      235 SETTABLE                         R13 R5 R12
      236 SETTABLE                         R14 R6 R12
      237 FORGLOOP                         R8 2 ; [-98]
      239 RETURN                           R5 2

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["value"]
        3 JUMPIFEQKNIL                     R2 ; [+6]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["value"]
        8 GETTABLE                         R1 R2 R0
        9 RETURN                           R1 1
       10 LOADNIL                          R1
       11 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+3]
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["wire"]
        3 JUMPIFEQKNIL                     R2 ; [+15]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["wire"]
        8 GETTABLEKS                       R2 R2 K1 ["actions"]
       10 JUMPIFEQKNIL                     R2 ; [+8]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["wire"]
       15 GETTABLEKS                       R2 R2 K1 ["actions"]
       17 GETTABLE                         R1 R2 R0
       18 JUMP                             ; [+1]
       19 LOADNIL                          R1
       20 JUMPIFEQKNIL                     R1 ; [+14]
       22 GETUPVAL                         R2 1
       23 GETTABLEKS                       R3 R1 K2 ["request"]
       25 GETTABLEKS                       R5 R1 K3 ["label"]
       27 OR                               R4 R5 R0
       28 NEWCLOSURE                       R5 P0
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          VAL R1
       31 GETTABLEKS                       R6 R1 K4 ["confirm"]
       33 CALL                             R2 4 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R2 3
       36 GETTABLEKS                       R2 R2 K5 ["onAction"]
       38 JUMPIFEQKNIL                     R2 ; [+43]
       40 GETUPVAL                         R2 4
       41 ADDK                             R2 R2 K6 [1]
       42 SETUPVAL                         R2 4
       43 GETUPVAL                         R3 0
       44 GETTABLEKS                       R3 R3 K0 ["wire"]
       46 JUMPIFEQKNIL                     R3 ; [+9]
       48 GETUPVAL                         R2 0
       49 GETTABLEKS                       R2 R2 K0 ["wire"]
       51 GETTABLEKS                       R2 R2 K7 ["tree"]
       53 GETTABLEKS                       R2 R2 K8 ["hostActions"]
       55 JUMP                             ; [+1]
       56 LOADNIL                          R2
       57 FASTCALL1                        TYPE R2 ; [+3]
       58 MOVE                             R5 R2
       59 GETIMPORT                        R4 K10 [type]
       61 CALL                             R4 1 1
       62 JUMPIFNOTEQKS                    R4 K11 ["table"] ; [+3]
       64 GETTABLE                         R3 R2 R0
       65 JUMP                             ; [+1]
       66 LOADNIL                          R3
       67 GETUPVAL                         R4 5
       68 LOADNIL                          R5
       69 CALL                             R4 1 0
       70 GETUPVAL                         R4 3
       71 GETTABLEKS                       R4 R4 K5 ["onAction"]
       73 MOVE                             R5 R0
       74 GETUPVAL                         R6 6
       75 MOVE                             R7 R3
       76 NEWCLOSURE                       R8 P1
       77 CAPTURE                          UPVAL U0
       78 NEWCLOSURE                       R9 P2
       79 CAPTURE                          UPVAL U7
       80 CAPTURE                          UPVAL U5
       81 CALL                             R4 5 0
       82 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["value"]
        3 RETURN                           R0 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["peek"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["value"]
        2 GETTABLEKS                       R2 R0 K1 ["baseline"]
        4 JUMPIFEQKNIL                     R1 ; [+3]
        6 JUMPIFNOTEQKNIL                  R2 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R3 0
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 FORGPREP                         R3
       13 GETTABLE                         R8 R1 R6
       14 JUMPIFNOTEQKNIL                  R8 ; [+14]
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K2 ["clone"]
       19 MOVE                             R9 R7
       20 CALL                             R8 1 1
       21 SETTABLE                         R8 R1 R6
       22 GETUPVAL                         R8 1
       23 GETTABLEKS                       R8 R8 K2 ["clone"]
       25 MOVE                             R9 R7
       26 CALL                             R8 1 1
       27 SETTABLE                         R8 R2 R6
       28 JUMP                             ; [+3]
       29 GETUPVAL                         R8 0
       30 LOADNIL                          R9
       31 SETTABLE                         R9 R8 R6
       32 FORGLOOP                         R3 2 ; [-20]
       34 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["applyPage"]
        6 GETUPVAL                         R2 2
        7 MOVE                             R3 R0
        8 CALL                             R1 2 2
        9 GETUPVAL                         R3 3
       10 MOVE                             R4 R1
       11 CALL                             R3 1 0
       12 GETUPVAL                         R3 4
       13 JUMPIFNOT                        R3 ; [+17]
       14 GETUPVAL                         R3 4
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K1 ["value"]
       18 JUMPIFEQKNIL                     R5 ; [+10]
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K2 ["equal"]
       23 GETUPVAL                         R6 2
       24 MOVE                             R7 R1
       25 CALL                             R5 2 1
       26 JUMPIFNOT                        R5 ; [+2]
       27 LOADK                            R4 K3 ["Page unchanged"]
       28 JUMP                             ; [+1]
       29 MOVE                             R4 R2
       30 CALL                             R3 1 0
       31 GETUPVAL                         R3 2
       32 GETTABLEKS                       R3 R3 K1 ["value"]
       34 JUMPIFEQKNIL                     R3 ; [+8]
       36 GETUPVAL                         R3 1
       37 GETTABLEKS                       R3 R3 K2 ["equal"]
       39 GETUPVAL                         R4 2
       40 MOVE                             R5 R1
       41 CALL                             R3 2 1
       42 JUMPIF                           R3 ; [+7]
       43 GETUPVAL                         R3 5
       44 MOVE                             R4 R1
       45 CALL                             R3 1 0
       46 GETUPVAL                         R3 6
       47 NEWTABLE                         R4 0 0
       49 CALL                             R3 1 0
       50 GETUPVAL                         R3 7
       51 GETTABLEKS                       R3 R3 K4 ["onLoadStatus"]
       53 JUMPIFNOT                        R3 ; [+11]
       54 GETUPVAL                         R3 7
       55 GETTABLEKS                       R3 R3 K4 ["onLoadStatus"]
       57 GETUPVAL                         R5 2
       58 GETTABLEKS                       R5 R5 K5 ["loadError"]
       60 JUMPIFEQKNIL                     R5 ; [+2]
       62 LOADB                            R4 0 +1
       63 LOADB                            R4 1
       64 CALL                             R3 1 0
       65 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["applyResolved"]
        6 GETUPVAL                         R2 2
        7 MOVE                             R3 R0
        8 CALL                             R1 2 2
        9 GETUPVAL                         R3 3
       10 MOVE                             R4 R1
       11 CALL                             R3 1 0
       12 GETUPVAL                         R3 4
       13 JUMPIFNOT                        R3 ; [+17]
       14 GETUPVAL                         R3 4
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K1 ["value"]
       18 JUMPIFEQKNIL                     R5 ; [+10]
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K2 ["equal"]
       23 GETUPVAL                         R6 2
       24 MOVE                             R7 R1
       25 CALL                             R5 2 1
       26 JUMPIFNOT                        R5 ; [+2]
       27 LOADK                            R4 K3 ["Page unchanged"]
       28 JUMP                             ; [+1]
       29 MOVE                             R4 R2
       30 CALL                             R3 1 0
       31 GETUPVAL                         R3 2
       32 GETTABLEKS                       R3 R3 K1 ["value"]
       34 JUMPIFEQKNIL                     R3 ; [+8]
       36 GETUPVAL                         R3 1
       37 GETTABLEKS                       R3 R3 K2 ["equal"]
       39 GETUPVAL                         R4 2
       40 MOVE                             R5 R1
       41 CALL                             R3 2 1
       42 JUMPIF                           R3 ; [+7]
       43 GETUPVAL                         R3 5
       44 MOVE                             R4 R1
       45 CALL                             R3 1 0
       46 GETUPVAL                         R3 6
       47 NEWTABLE                         R4 0 0
       49 CALL                             R3 1 0
       50 GETUPVAL                         R3 7
       51 GETTABLEKS                       R3 R3 K4 ["onLoadStatus"]
       53 JUMPIFNOT                        R3 ; [+11]
       54 GETUPVAL                         R3 7
       55 GETTABLEKS                       R3 R3 K4 ["onLoadStatus"]
       57 GETUPVAL                         R5 2
       58 GETTABLEKS                       R5 R5 K5 ["loadError"]
       60 JUMPIFEQKNIL                     R5 ; [+2]
       62 LOADB                            R4 0 +1
       63 LOADB                            R4 1
       64 CALL                             R3 1 0
       65 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 2
        9 GETUPVAL                         R2 3
       10 GETTABLEKS                       R2 R2 K0 ["applyError"]
       12 GETUPVAL                         R3 4
       13 MOVE                             R4 R0
       14 CALL                             R2 2 -1
       15 CALL                             R1 -1 0
       16 GETUPVAL                         R1 5
       17 GETTABLEKS                       R1 R1 K1 ["onLoadStatus"]
       19 JUMPIFNOT                        R1 ; [+5]
       20 GETUPVAL                         R1 5
       21 GETTABLEKS                       R1 R1 K1 ["onLoadStatus"]
       23 LOADB                            R2 0
       24 CALL                             R1 1 0
       25 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["pageEntries"]
        3 JUMPIFEQKNIL                     R0 ; [+5]
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 0
        7 CALL                             R0 1 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 2
       10 GETUPVAL                         R1 0
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["pageEntries"]
        3 JUMPIFEQKNIL                     R1 ; [+5]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 CALL                             R1 1 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 2
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_27:
        0 GETIMPORT                        R0 K2 [os.clock]
        2 CALL                             R0 0 1
        3 GETUPVAL                         R2 0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K4 [pcall]
        7 CALL                             R1 1 2
        8 MOVE                             R3 R1
        9 LOADB                            R4 0
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K5 ["value"]
       13 JUMPIFEQKNIL                     R5 ; [+23]
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K6 ["isDirty"]
       18 GETUPVAL                         R5 1
       19 CALL                             R4 1 1
       20 JUMPIF                           R4 ; [+16]
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K7 ["isSaving"]
       24 JUMPIF                           R4 ; [+12]
       25 GETIMPORT                        R5 K9 [next]
       27 GETUPVAL                         R6 3
       28 GETTABLEKS                       R6 R6 K10 ["peek"]
       30 GETUPVAL                         R7 4
       31 CALL                             R6 1 -1
       32 CALL                             R5 -1 1
       33 JUMPIFNOTEQKNIL                  R5 ; [+2]
       35 LOADB                            R4 0 +1
       36 LOADB                            R4 1
       37 GETUPVAL                         R5 5
       38 JUMPIF                           R5 ; [+9]
       39 GETUPVAL                         R5 6
       40 GETUPVAL                         R6 7
       41 JUMPIFNOTEQ                      R5 R6 ; [+6]
       43 GETUPVAL                         R5 8
       44 GETUPVAL                         R6 9
       45 JUMPIFNOTEQ                      R5 R6 ; [+2]
       47 JUMPIFNOT                        R4 ; [+2]
       48 CLOSEUPVALS                      R2
       49 RETURN                           R0 0
       50 JUMPIFNOT                        R1 ; [+10]
       51 NEWCLOSURE                       R6 P0
       52 CAPTURE                          REF R2
       53 CAPTURE                          UPVAL U10
       54 CAPTURE                          UPVAL U11
       55 FASTPCALL                        pcall 1 ; [+2]
       56 GETIMPORT                        R5 K4 [pcall]
       58 CALL                             R5 1 2
       59 MOVE                             R1 R5
       60 MOVE                             R2 R6
       61 JUMPIF                           R1 ; [+71]
       62 DUPTABLE                         R5 K17 [{["operation"] = "load", ["outcome"] = "failure", ["reason"], ["durationMs"]}]
       63 JUMPIFNOT                        R3 ; [+2]
       64 LOADK                            R6 K18 ["invalidResponse"]
       65 JUMP                             ; [+1]
       66 LOADK                            R6 K19 ["transport"]
       67 SETTABLEKS                       R6 R5 K15 ["reason"]
       69 GETIMPORT                        R8 K2 [os.clock]
       71 CALL                             R8 0 1
       72 SUB                              R7 R8 R0
       73 MULK                             R6 R7 K20 [1000]
       74 SETTABLEKS                       R6 R5 K16 ["durationMs"]
       76 GETUPVAL                         R6 12
       77 GETTABLEKS                       R6 R6 K21 ["onTelemetry"]
       79 JUMPIFNOT                        R6 ; [+8]
       80 GETUPVAL                         R7 12
       81 GETTABLEKS                       R7 R7 K21 ["onTelemetry"]
       83 MOVE                             R8 R5
       84 FASTPCALL                        pcall 2 ; [+2]
       85 GETIMPORT                        R6 K4 [pcall]
       87 CALL                             R6 2 0
       88 LOADK                            R5 K22 ["Fetch failed: %*"]
       89 FASTCALL1                        TOSTRING R2 ; [+3]
       90 MOVE                             R8 R2
       91 GETIMPORT                        R7 K24 [tostring]
       93 CALL                             R7 1 1
       94 NAMECALL                         R5 R5 K25 ["format"]
       96 CALL                             R5 2 1
       97 GETUPVAL                         R6 1
       98 GETTABLEKS                       R6 R6 K5 ["value"]
      100 JUMPIFEQKNIL                     R6 ; [+7]
      102 GETUPVAL                         R6 13
      103 JUMPIFNOT                        R6 ; [+29]
      104 GETUPVAL                         R6 13
      105 MOVE                             R7 R5
      106 CALL                             R6 1 0
      107 JUMP                             ; [+25]
      108 GETUPVAL                         R6 5
      109 JUMPIFNOT                        R6 ; [+1]
      110 JUMP                             ; [+22]
      111 GETUPVAL                         R6 13
      112 JUMPIFNOT                        R6 ; [+3]
      113 GETUPVAL                         R6 13
      114 MOVE                             R7 R5
      115 CALL                             R6 1 0
      116 GETUPVAL                         R6 14
      117 GETUPVAL                         R7 2
      118 GETTABLEKS                       R7 R7 K26 ["applyError"]
      120 GETUPVAL                         R8 1
      121 MOVE                             R9 R5
      122 CALL                             R7 2 -1
      123 CALL                             R6 -1 0
      124 GETUPVAL                         R6 12
      125 GETTABLEKS                       R6 R6 K27 ["onLoadStatus"]
      127 JUMPIFNOT                        R6 ; [+5]
      128 GETUPVAL                         R6 12
      129 GETTABLEKS                       R6 R6 K27 ["onLoadStatus"]
      131 LOADB                            R7 0
      132 CALL                             R6 1 0
      133 CLOSEUPVALS                      R2
      134 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["value"]
        6 JUMPIFNOTEQKNIL                  R2 ; [+12]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K1 ["loadError"]
       11 JUMPIFEQKNIL                     R2 ; [+7]
       13 GETUPVAL                         R2 2
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K2 ["initial"]
       17 CALL                             R3 0 -1
       18 CALL                             R2 -1 0
       19 GETUPVAL                         R2 4
       20 ADDK                             R2 R2 K3 [1]
       21 SETUPVAL                         R2 4
       22 GETUPVAL                         R2 4
       23 JUMPIFEQKNIL                     R1 ; [+62]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K0 ["value"]
       28 JUMPIFNOTEQKNIL                  R3 ; [+57]
       30 NEWCLOSURE                       R4 P0
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U5
       33 CAPTURE                          UPVAL U6
       34 FASTPCALL                        pcall 1 ; [+2]
       35 GETIMPORT                        R3 K5 [pcall]
       37 CALL                             R3 1 2
       38 JUMPIF                           R3 ; [+47]
       39 DUPTABLE                         R5 K14 [{["operation"] = "load", ["outcome"] = "failure", ["reason"] = "invalidResponse", ["durationMs"] = 0}]
       40 GETUPVAL                         R6 7
       41 GETTABLEKS                       R6 R6 K15 ["onTelemetry"]
       43 JUMPIFNOT                        R6 ; [+8]
       44 GETUPVAL                         R7 7
       45 GETTABLEKS                       R7 R7 K15 ["onTelemetry"]
       47 MOVE                             R8 R5
       48 FASTPCALL                        pcall 2 ; [+2]
       49 GETIMPORT                        R6 K5 [pcall]
       51 CALL                             R6 2 0
       52 LOADK                            R5 K16 ["Initial page failed: %*"]
       53 FASTCALL1                        TOSTRING R4 ; [+3]
       54 MOVE                             R8 R4
       55 GETIMPORT                        R7 K18 [tostring]
       57 CALL                             R7 1 1
       58 NAMECALL                         R5 R5 K19 ["format"]
       60 CALL                             R5 2 1
       61 GETUPVAL                         R6 0
       62 JUMPIFNOT                        R6 ; [+1]
       63 JUMP                             ; [+22]
       64 GETUPVAL                         R6 8
       65 JUMPIFNOT                        R6 ; [+3]
       66 GETUPVAL                         R6 8
       67 MOVE                             R7 R5
       68 CALL                             R6 1 0
       69 GETUPVAL                         R6 2
       70 GETUPVAL                         R7 3
       71 GETTABLEKS                       R7 R7 K20 ["applyError"]
       73 GETUPVAL                         R8 1
       74 MOVE                             R9 R5
       75 CALL                             R7 2 -1
       76 CALL                             R6 -1 0
       77 GETUPVAL                         R6 7
       78 GETTABLEKS                       R6 R6 K21 ["onLoadStatus"]
       80 JUMPIFNOT                        R6 ; [+5]
       81 GETUPVAL                         R6 7
       82 GETTABLEKS                       R6 R6 K21 ["onLoadStatus"]
       84 LOADB                            R7 0
       85 CALL                             R6 1 0
       86 GETUPVAL                         R3 9
       87 GETIMPORT                        R4 K24 [task.spawn]
       89 NEWCLOSURE                       R5 P1
       90 CAPTURE                          VAL R0
       91 CAPTURE                          UPVAL U1
       92 CAPTURE                          UPVAL U3
       93 CAPTURE                          UPVAL U10
       94 CAPTURE                          UPVAL U11
       95 CAPTURE                          UPVAL U0
       96 CAPTURE                          VAL R2
       97 CAPTURE                          UPVAL U4
       98 CAPTURE                          UPVAL U9
       99 CAPTURE                          VAL R3
      100 CAPTURE                          UPVAL U5
      101 CAPTURE                          UPVAL U6
      102 CAPTURE                          UPVAL U7
      103 CAPTURE                          UPVAL U8
      104 CAPTURE                          UPVAL U2
      105 CALL                             R4 1 0
      106 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K0 ["initial"]
        7 CALL                             R2 0 -1
        8 CALL                             R1 -1 0
        9 GETUPVAL                         R1 3
       10 NEWTABLE                         R2 0 0
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 0
       14 JUMPIFNOT                        R1 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 4
       17 GETTABLEKS                       R1 R1 K1 ["value"]
       19 JUMPIFNOTEQKNIL                  R1 ; [+12]
       21 GETUPVAL                         R1 4
       22 GETTABLEKS                       R1 R1 K2 ["loadError"]
       24 JUMPIFEQKNIL                     R1 ; [+7]
       26 GETUPVAL                         R1 1
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K0 ["initial"]
       30 CALL                             R2 0 -1
       31 CALL                             R1 -1 0
       32 GETUPVAL                         R1 5
       33 ADDK                             R1 R1 K3 [1]
       34 SETUPVAL                         R1 5
       35 GETUPVAL                         R1 5
       36 GETUPVAL                         R2 6
       37 GETIMPORT                        R3 K6 [task.spawn]
       39 NEWCLOSURE                       R4 P0
       40 CAPTURE                          VAL R0
       41 CAPTURE                          UPVAL U4
       42 CAPTURE                          UPVAL U2
       43 CAPTURE                          UPVAL U7
       44 CAPTURE                          UPVAL U8
       45 CAPTURE                          UPVAL U0
       46 CAPTURE                          VAL R1
       47 CAPTURE                          UPVAL U5
       48 CAPTURE                          UPVAL U6
       49 CAPTURE                          VAL R2
       50 CAPTURE                          UPVAL U9
       51 CAPTURE                          UPVAL U10
       52 CAPTURE                          UPVAL U11
       53 CAPTURE                          UPVAL U12
       54 CAPTURE                          UPVAL U1
       55 CALL                             R3 1 0
       56 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onDirtyChange"]
        3 JUMPIFEQKNIL                     R0 ; [+12]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["isDirty"]
        8 GETUPVAL                         R1 2
        9 CALL                             R0 1 1
       10 JUMPIFNOT                        R0 ; [+5]
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K0 ["onDirtyChange"]
       14 LOADB                            R1 0
       15 CALL                             R0 1 0
       16 LOADB                            R0 1
       17 SETUPVAL                         R0 3
       18 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["log"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["source"]
        9 LOADNIL                          R5
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K1 ["source"]
       14 LOADNIL                          R7
       15 CALL                             R6 1 2
       16 GETUPVAL                         R8 1
       17 GETTABLEKS                       R8 R8 K1 ["source"]
       19 LOADNIL                          R9
       20 CALL                             R8 1 2
       21 GETUPVAL                         R10 1
       22 GETTABLEKS                       R10 R10 K1 ["source"]
       24 LOADB                            R11 1
       25 CALL                             R10 1 2
       26 GETUPVAL                         R12 1
       27 GETTABLEKS                       R12 R12 K1 ["source"]
       29 LOADB                            R13 0
       30 CALL                             R12 1 2
       31 GETUPVAL                         R14 1
       32 GETTABLEKS                       R14 R14 K1 ["source"]
       34 LOADB                            R15 0
       35 CALL                             R14 1 2
       36 GETUPVAL                         R16 1
       37 GETTABLEKS                       R16 R16 K1 ["source"]
       39 LOADNIL                          R17
       40 CALL                             R16 1 2
       41 GETUPVAL                         R18 1
       42 GETTABLEKS                       R18 R18 K1 ["source"]
       44 LOADNIL                          R19
       45 CALL                             R18 1 2
       46 GETUPVAL                         R20 1
       47 GETTABLEKS                       R20 R20 K1 ["source"]
       49 LOADNIL                          R21
       50 CALL                             R20 1 2
       51 GETUPVAL                         R22 1
       52 GETTABLEKS                       R22 R22 K1 ["source"]
       54 LOADNIL                          R23
       55 CALL                             R22 1 2
       56 GETUPVAL                         R24 1
       57 GETTABLEKS                       R24 R24 K1 ["source"]
       59 NEWTABLE                         R25 0 0
       61 CALL                             R24 1 2
       62 GETTABLEKS                       R26 R1 K2 ["initial"]
       64 CALL                             R26 0 1
       65 LOADB                            R27 0
       66 LOADN                            R28 0
       67 LOADN                            R29 0
       68 NEWTABLE                         R30 0 0
       70 NEWCLOSURE                       R31 P1
       71 CAPTURE                          REF R26
       72 CAPTURE                          VAL R1
       73 CAPTURE                          REF R28
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R9
       76 CAPTURE                          VAL R23
       77 CAPTURE                          VAL R11
       78 CAPTURE                          VAL R13
       79 CAPTURE                          VAL R15
       80 CAPTURE                          VAL R0
       81 CAPTURE                          VAL R17
       82 CAPTURE                          VAL R19
       83 CAPTURE                          VAL R7
       84 GETUPVAL                         R32 2
       85 DUPTABLE                         R33 K16 [{"wire", "value", "baseline", "isLoading", "isSaving", "isDirty", "loadError", "saveError", "hostError", "inputErrors", "capabilities", "translate", "labels"}]
       86 SETTABLEKS                       R4 R33 K3 ["wire"]
       88 SETTABLEKS                       R6 R33 K4 ["value"]
       90 SETTABLEKS                       R8 R33 K5 ["baseline"]
       92 SETTABLEKS                       R10 R33 K6 ["isLoading"]
       94 SETTABLEKS                       R12 R33 K7 ["isSaving"]
       96 SETTABLEKS                       R14 R33 K8 ["isDirty"]
       98 SETTABLEKS                       R16 R33 K9 ["loadError"]
      100 SETTABLEKS                       R18 R33 K10 ["saveError"]
      102 SETTABLEKS                       R20 R33 K11 ["hostError"]
      104 SETTABLEKS                       R24 R33 K12 ["inputErrors"]
      106 SETTABLEKS                       R22 R33 K13 ["capabilities"]
      108 GETTABLEKS                       R34 R0 K14 ["translate"]
      110 SETTABLEKS                       R34 R33 K14 ["translate"]
      112 GETTABLEKS                       R34 R0 K15 ["labels"]
      114 SETTABLEKS                       R34 R33 K15 ["labels"]
      116 CALL                             R32 1 1
      117 NEWCLOSURE                       R33 P2
      118 CAPTURE                          REF R27
      119 CAPTURE                          VAL R31
      120 CAPTURE                          VAL R1
      121 CAPTURE                          REF R26
      122 CAPTURE                          UPVAL U1
      123 CAPTURE                          VAL R24
      124 CAPTURE                          VAL R25
      125 CAPTURE                          VAL R0
      126 NEWCLOSURE                       R34 P3
      127 CAPTURE                          REF R27
      128 CAPTURE                          UPVAL U1
      129 CAPTURE                          VAL R24
      130 CAPTURE                          REF R28
      131 CAPTURE                          VAL R25
      132 NEWCLOSURE                       R35 P4
      133 CAPTURE                          REF R27
      134 CAPTURE                          VAL R31
      135 CAPTURE                          VAL R1
      136 CAPTURE                          REF R26
      137 CAPTURE                          VAL R25
      138 NEWCLOSURE                       R36 P5
      139 CAPTURE                          REF R26
      140 CAPTURE                          REF R27
      141 CAPTURE                          VAL R30
      142 CAPTURE                          VAL R1
      143 CAPTURE                          VAL R31
      144 NEWCLOSURE                       R37 P6
      145 CAPTURE                          REF R27
      146 CAPTURE                          REF R26
      147 CAPTURE                          VAL R31
      148 CAPTURE                          VAL R1
      149 CAPTURE                          VAL R0
      150 CAPTURE                          VAL R2
      151 NEWCLOSURE                       R38 P7
      152 CAPTURE                          REF R27
      153 CAPTURE                          UPVAL U1
      154 CAPTURE                          VAL R32
      155 CAPTURE                          VAL R1
      156 CAPTURE                          REF R26
      157 CAPTURE                          VAL R31
      158 CAPTURE                          VAL R37
      159 CAPTURE                          VAL R0
      160 NEWCLOSURE                       R39 P8
      161 CAPTURE                          REF R27
      162 CAPTURE                          VAL R0
      163 CAPTURE                          REF R26
      164 CAPTURE                          VAL R1
      165 CAPTURE                          VAL R31
      166 CAPTURE                          VAL R37
      167 NEWCLOSURE                       R40 P9
      168 CAPTURE                          REF R27
      169 CAPTURE                          VAL R0
      170 CAPTURE                          VAL R1
      171 CAPTURE                          REF R26
      172 CAPTURE                          VAL R31
      173 CAPTURE                          VAL R37
      174 NEWCLOSURE                       R41 P10
      175 CAPTURE                          REF R26
      176 CAPTURE                          VAL R40
      177 CAPTURE                          VAL R1
      178 CAPTURE                          VAL R0
      179 CAPTURE                          REF R28
      180 CAPTURE                          VAL R21
      181 CAPTURE                          VAL R36
      182 CAPTURE                          REF R27
      183 GETUPVAL                         R42 3
      184 DUPTABLE                         R43 K29 [{"canSaveDraft", "getValue", "getDocument", "setField", "setInputError", "invoke", "save", "saveDraft", "revert", "confirm", "onCancel", "openLink"}]
      185 GETTABLEKS                       R45 R0 K30 ["savePage"]
      187 JUMPIFNOTEQKNIL                  R45 ; [+2]
      189 LOADB                            R44 0 +1
      190 LOADB                            R44 1
      191 SETTABLEKS                       R44 R43 K17 ["canSaveDraft"]
      193 NEWCLOSURE                       R44 P11
      194 CAPTURE                          REF R26
      195 SETTABLEKS                       R44 R43 K18 ["getValue"]
      197 NEWCLOSURE                       R44 P12
      198 CAPTURE                          UPVAL U1
      199 CAPTURE                          VAL R32
      200 SETTABLEKS                       R44 R43 K19 ["getDocument"]
      202 SETTABLEKS                       R33 R43 K20 ["setField"]
      204 SETTABLEKS                       R34 R43 K21 ["setInputError"]
      206 SETTABLEKS                       R41 R43 K22 ["invoke"]
      208 SETTABLEKS                       R38 R43 K23 ["save"]
      210 SETTABLEKS                       R39 R43 K24 ["saveDraft"]
      212 SETTABLEKS                       R35 R43 K25 ["revert"]
      214 GETTABLEKS                       R44 R0 K26 ["confirm"]
      216 SETTABLEKS                       R44 R43 K26 ["confirm"]
      218 GETTABLEKS                       R44 R0 K27 ["onCancel"]
      220 SETTABLEKS                       R44 R43 K27 ["onCancel"]
      222 GETTABLEKS                       R44 R0 K28 ["openLink"]
      224 SETTABLEKS                       R44 R43 K28 ["openLink"]
      226 CALL                             R42 1 1
      227 NEWCLOSURE                       R43 P13
      228 CAPTURE                          VAL R30
      229 CAPTURE                          VAL R1
      230 NEWCLOSURE                       R44 P14
      231 CAPTURE                          REF R27
      232 CAPTURE                          VAL R1
      233 CAPTURE                          REF R26
      234 CAPTURE                          VAL R43
      235 CAPTURE                          VAL R2
      236 CAPTURE                          VAL R31
      237 CAPTURE                          VAL R25
      238 CAPTURE                          VAL R0
      239 NEWCLOSURE                       R45 P15
      240 CAPTURE                          REF R27
      241 CAPTURE                          VAL R1
      242 CAPTURE                          REF R26
      243 CAPTURE                          VAL R43
      244 CAPTURE                          VAL R2
      245 CAPTURE                          VAL R31
      246 CAPTURE                          VAL R25
      247 CAPTURE                          VAL R0
      248 NEWCLOSURE                       R46 P16
      249 CAPTURE                          REF R27
      250 CAPTURE                          VAL R2
      251 CAPTURE                          VAL R31
      252 CAPTURE                          VAL R1
      253 CAPTURE                          REF R26
      254 CAPTURE                          VAL R0
      255 NEWCLOSURE                       R47 P17
      256 CAPTURE                          REF R27
      257 CAPTURE                          REF R26
      258 CAPTURE                          VAL R31
      259 CAPTURE                          VAL R1
      260 CAPTURE                          REF R29
      261 CAPTURE                          VAL R44
      262 CAPTURE                          VAL R45
      263 CAPTURE                          VAL R0
      264 CAPTURE                          VAL R2
      265 CAPTURE                          REF R28
      266 CAPTURE                          UPVAL U1
      267 CAPTURE                          VAL R24
      268 NEWCLOSURE                       R48 P18
      269 CAPTURE                          REF R27
      270 CAPTURE                          VAL R31
      271 CAPTURE                          VAL R1
      272 CAPTURE                          VAL R25
      273 CAPTURE                          REF R26
      274 CAPTURE                          REF R29
      275 CAPTURE                          REF R28
      276 CAPTURE                          UPVAL U1
      277 CAPTURE                          VAL R24
      278 CAPTURE                          VAL R44
      279 CAPTURE                          VAL R45
      280 CAPTURE                          VAL R0
      281 CAPTURE                          VAL R2
      282 DUPTABLE                         R49 K40 [{"document", "actions", "load", "retry", "applyPage", "applyResolved", "applyError", "setCatalog", "dispose"}]
      283 SETTABLEKS                       R32 R49 K31 ["document"]
      285 SETTABLEKS                       R42 R49 K32 ["actions"]
      287 SETTABLEKS                       R47 R49 K33 ["load"]
      289 SETTABLEKS                       R48 R49 K34 ["retry"]
      291 SETTABLEKS                       R44 R49 K35 ["applyPage"]
      293 SETTABLEKS                       R45 R49 K36 ["applyResolved"]
      295 SETTABLEKS                       R46 R49 K37 ["applyError"]
      297 SETTABLEKS                       R36 R49 K38 ["setCatalog"]
      299 NEWCLOSURE                       R50 P19
      300 CAPTURE                          VAL R0
      301 CAPTURE                          VAL R1
      302 CAPTURE                          REF R26
      303 CAPTURE                          REF R27
      304 SETTABLEKS                       R50 R49 K39 ["dispose"]
      306 CLOSEUPVALS                      R26
      307 RETURN                           R49 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Blox"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["form"]
       18 GETTABLEKS                       R3 R3 K9 ["createFormActions"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["form"]
       25 GETTABLEKS                       R4 R4 K10 ["FormSessionCore"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K8 ["form"]
       32 GETTABLEKS                       R5 R5 K11 ["createWireDocument"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K8 ["form"]
       39 GETTABLEKS                       R6 R6 K12 ["FormLocalization"]
       41 CALL                             R5 1 1
       42 DUPCLOSURE                       R6 K13 [PROTO_31]
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R2
       47 RETURN                           R6 1
