PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AnimationClipProvider"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 1
        6 GETIMPORT                        R2 K6 [Enum.AnimationValueNodeType]
        8 GETTABLEKS                       R2 R2 K7 ["FeatureMatching"]
       10 NAMECALL                         R0 R0 K8 ["GetAnimationValueNodeDefinition"]
       12 CALL                             R0 2 -1
       13 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQKNIL                     R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKNIL                  R1 ; [+24]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["nodeDefinition"]
        6 CALL                             R1 0 1
        7 JUMPIFNOTEQKNIL                  R1 ; [+3]
        9 LOADNIL                          R2
       10 RETURN                           R2 1
       11 NEWTABLE                         R2 0 0
       13 GETTABLEKS                       R3 R1 K1 ["Properties"]
       15 LOADNIL                          R4
       16 LOADNIL                          R5
       17 FORGPREP                         R3
       18 GETTABLEKS                       R8 R7 K2 ["Name"]
       20 GETTABLEKS                       R9 R7 K3 ["Type"]
       22 SETTABLE                         R9 R2 R8
       23 FORGLOOP                         R3 2 ; [-6]
       25 SETUPVAL                         R2 0
       26 GETUPVAL                         R2 0
       27 GETTABLE                         R1 R2 R0
       28 RETURN                           R1 1

PROTO_3:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 0
        3 NEWTABLE                         R1 0 0
        5 GETVARARGS                       R4 -1
        6 SETLIST                          R1 R4 -1 [1]
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 MOVE                             R6 R5
       12 LOADNIL                          R7
       13 LOADNIL                          R8
       14 FORGPREP                         R6
       15 LOADB                            R11 1
       16 SETTABLE                         R11 R0 R10
       17 FORGLOOP                         R6 2 ; [-3]
       19 FORGLOOP                         R1 2 ; [-9]
       21 GETIMPORT                        R1 K2 [table.freeze]
       23 MOVE                             R2 R0
       24 CALL                             R1 1 -1
       25 RETURN                           R1 -1

PROTO_4:
        0 DUPTABLE                         R2 K3 [{"section", "group", "label"}]
        1 GETUPVAL                         R3 0
        2 SETTABLEKS                       R3 R2 K0 ["section"]
        4 SETTABLEKS                       R0 R2 K1 ["group"]
        6 SETTABLEKS                       R1 R2 K2 ["label"]
        8 RETURN                           R2 1

PROTO_5:
        0 DUPTABLE                         R1 K6 [{[1], ["group"], ["label"] = "Source", ["type"] = "Enum.FeatureMatchingSource"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["section"]
        4 SETTABLEKS                       R0 R1 K1 ["group"]
        6 RETURN                           R1 1

PROTO_6:
        0 DUPTABLE                         R1 K4 [{[1], ["group"], ["label"] = "Weight"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["section"]
        4 SETTABLEKS                       R0 R1 K1 ["group"]
        6 RETURN                           R1 1

PROTO_7:
        0 DUPTABLE                         R3 K3 [{"section", "group", "label"}]
        1 GETUPVAL                         R4 0
        2 SETTABLEKS                       R4 R3 K0 ["section"]
        4 SETTABLEKS                       R1 R3 K1 ["group"]
        6 LOADK                            R4 K4 ["%*.%*"]
        7 MOVE                             R6 R0
        8 MOVE                             R7 R2
        9 NAMECALL                         R4 R4 K5 ["format"]
       11 CALL                             R4 3 1
       12 SETTABLEKS                       R4 R3 K2 ["label"]
       14 RETURN                           R3 1

PROTO_8:
        0 DUPTABLE                         R2 K3 [{"section", "group", "label"}]
        1 GETUPVAL                         R3 0
        2 SETTABLEKS                       R3 R2 K0 ["section"]
        4 SETTABLEKS                       R1 R2 K1 ["group"]
        6 SETTABLEKS                       R0 R2 K2 ["label"]
        8 RETURN                           R2 1

PROTO_9:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^Query%.([^%.]+)%.([^%.]+)$"]
        4 CALL                             R1 2 2
        5 JUMPIFEQKNIL                     R1 ; [+29]
        7 JUMPIFEQKNIL                     R2 ; [+27]
        9 JUMPIFNOTEQKS                    R2 K4 ["Source"] ; [+8]
       11 DUPTABLE                         R3 K10 [{["section"], ["group"], ["label"] = "Source", ["type"] = "Enum.FeatureMatchingSource"}]
       12 GETUPVAL                         R4 0
       13 SETTABLEKS                       R4 R3 K5 ["section"]
       15 SETTABLEKS                       R1 R3 K6 ["group"]
       17 RETURN                           R3 1
       18 GETIMPORT                        R4 K2 [string.match]
       20 MOVE                             R5 R2
       21 LOADK                            R6 K11 ["^%d+$"]
       22 CALL                             R4 2 1
       23 JUMPIFNOT                        R4 ; [+9]
       24 DUPTABLE                         R3 K12 [{"section", "group", "label"}]
       25 GETUPVAL                         R4 0
       26 SETTABLEKS                       R4 R3 K5 ["section"]
       28 SETTABLEKS                       R1 R3 K6 ["group"]
       30 SETTABLEKS                       R2 R3 K7 ["label"]
       32 RETURN                           R3 1
       33 LOADNIL                          R3
       34 RETURN                           R3 1
       35 GETIMPORT                        R3 K2 [string.match]
       37 MOVE                             R4 R0
       38 LOADK                            R5 K13 ["^Weight%.([^%.]+)$"]
       39 CALL                             R3 2 1
       40 JUMPIFEQKNIL                     R3 ; [+8]
       42 DUPTABLE                         R4 K15 [{["section"], ["group"], ["label"] = "Weight"}]
       43 GETUPVAL                         R5 0
       44 SETTABLEKS                       R5 R4 K5 ["section"]
       46 SETTABLEKS                       R3 R4 K6 ["group"]
       48 RETURN                           R4 1
       49 GETIMPORT                        R4 K2 [string.match]
       51 MOVE                             R5 R0
       52 LOADK                            R6 K16 ["^([^%.]+)%.([^%.]+)%.([^%.]+)$"]
       53 CALL                             R4 2 3
       54 JUMPIFEQKNIL                     R4 ; [+26]
       56 JUMPIFEQKNIL                     R5 ; [+24]
       58 JUMPIFEQKNIL                     R6 ; [+22]
       60 GETUPVAL                         R8 1
       61 GETTABLE                         R7 R8 R4
       62 JUMPIFNOT                        R7 ; [+18]
       63 GETUPVAL                         R8 2
       64 GETTABLE                         R7 R8 R6
       65 JUMPIFNOT                        R7 ; [+15]
       66 DUPTABLE                         R7 K12 [{"section", "group", "label"}]
       67 GETUPVAL                         R8 3
       68 SETTABLEKS                       R8 R7 K5 ["section"]
       70 SETTABLEKS                       R5 R7 K6 ["group"]
       72 LOADK                            R8 K17 ["%*.%*"]
       73 MOVE                             R10 R4
       74 MOVE                             R11 R6
       75 NAMECALL                         R8 R8 K18 ["format"]
       77 CALL                             R8 3 1
       78 SETTABLEKS                       R8 R7 K7 ["label"]
       80 RETURN                           R7 1
       81 GETIMPORT                        R7 K2 [string.match]
       83 MOVE                             R8 R0
       84 LOADK                            R9 K19 ["^([^%.]+)%.([^%.]+)$"]
       85 CALL                             R7 2 2
       86 JUMPIFEQKNIL                     R7 ; [+15]
       88 JUMPIFEQKNIL                     R8 ; [+13]
       90 GETUPVAL                         R10 4
       91 GETTABLE                         R9 R10 R7
       92 JUMPIFNOT                        R9 ; [+9]
       93 DUPTABLE                         R9 K12 [{"section", "group", "label"}]
       94 GETUPVAL                         R10 5
       95 SETTABLEKS                       R10 R9 K5 ["section"]
       97 SETTABLEKS                       R8 R9 K6 ["group"]
       99 SETTABLEKS                       R7 R9 K7 ["label"]
      101 RETURN                           R9 1
      102 LOADNIL                          R9
      103 RETURN                           R9 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+5]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 1
        6 JUMPIF                           R1 ; [+1]
        7 GETUPVAL                         R1 2
        8 RETURN                           R1 1

PROTO_11:
        0 LOADK                            R3 K0 ["AnimationValueNodeDefinition"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+10]
        5 GETTABLEKS                       R2 R0 K2 ["NodeType"]
        7 GETIMPORT                        R3 K5 [Enum.AnimationValueNodeType]
        9 GETTABLEKS                       R3 R3 K6 ["FeatureMatching"]
       11 JUMPIFEQ                         R2 R3 ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETIMPORT                        R3 K2 [Enum.AnimationValueNodeType]
        5 GETTABLEKS                       R3 R3 K3 ["FeatureMatching"]
        7 JUMPIFEQ                         R2 R3 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_13:
        0 LOADK                            R3 K0 ["AnimationValueNodeDefinition"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+6]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K2 ["of"]
        8 LOADB                            R2 0
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K3 ["properties"]
       14 GETTABLEKS                       R1 R1 K4 ["observeEnumItem"]
       16 MOVE                             R2 R0
       17 LOADK                            R3 K5 ["NodeType"]
       18 CALL                             R1 2 1
       19 GETUPVAL                         R2 2
       20 GETTABLEKS                       R2 R2 K6 ["createComputed"]
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          VAL R1
       24 CALL                             R2 1 -1
       25 RETURN                           R2 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetSchema"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_15:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIF                           R1 ; [+2]
        7 LOADNIL                          R3
        8 RETURN                           R3 1
        9 NEWTABLE                         R3 0 0
       11 NEWTABLE                         R4 0 0
       13 NEWTABLE                         R5 0 0
       15 GETTABLEKS                       R6 R2 K2 ["Fields"]
       17 LOADNIL                          R7
       18 LOADNIL                          R8
       19 FORGPREP                         R6
       20 GETTABLEKS                       R13 R10 K3 ["Type"]
       22 FASTCALL1                        TYPEOF R13 ; [+2]
       23 GETIMPORT                        R12 K5 [typeof]
       25 CALL                             R12 1 1
       26 JUMPIFNOTEQKS                    R12 K6 ["EnumItem"] ; [+6]
       28 GETTABLEKS                       R11 R10 K3 ["Type"]
       30 GETTABLEKS                       R11 R11 K7 ["Name"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R11
       34 JUMPIFEQKS                       R11 K8 ["Buffer"] ; [+33]
       36 GETTABLEKS                       R14 R10 K7 ["Name"]
       38 FASTCALL2                        TABLE_INSERT R3 R14 ; [+4]
       40 MOVE                             R13 R3
       41 GETIMPORT                        R12 K11 [table.insert]
       43 CALL                             R12 2 0
       44 JUMPIFNOTEQKS                    R11 K12 ["TagMask32"] ; [+10]
       46 GETTABLEKS                       R14 R10 K7 ["Name"]
       48 FASTCALL2                        TABLE_INSERT R4 R14 ; [+4]
       50 MOVE                             R13 R4
       51 GETIMPORT                        R12 K11 [table.insert]
       53 CALL                             R12 2 0
       54 JUMP                             ; [+13]
       55 JUMPIFEQKNIL                     R11 ; [+12]
       57 GETUPVAL                         R13 0
       58 GETTABLE                         R12 R13 R11
       59 JUMPIFNOT                        R12 ; [+8]
       60 GETTABLEKS                       R14 R10 K7 ["Name"]
       62 FASTCALL2                        TABLE_INSERT R5 R14 ; [+4]
       64 MOVE                             R13 R5
       65 GETIMPORT                        R12 K11 [table.insert]
       67 CALL                             R12 2 0
       68 FORGLOOP                         R6 2 ; [-49]
       70 GETIMPORT                        R6 K14 [table.sort]
       72 MOVE                             R7 R3
       73 CALL                             R6 1 0
       74 GETIMPORT                        R6 K14 [table.sort]
       76 MOVE                             R7 R4
       77 CALL                             R6 1 0
       78 GETIMPORT                        R6 K14 [table.sort]
       80 MOVE                             R7 R5
       81 CALL                             R6 1 0
       82 NEWTABLE                         R6 0 0
       84 GETTABLEKS                       R7 R2 K15 ["Channels"]
       86 LOADNIL                          R8
       87 LOADNIL                          R9
       88 FORGPREP                         R7
       89 DUPTABLE                         R14 K19 [{"name", "width", "elementWidth"}]
       90 GETTABLEKS                       R15 R11 K7 ["Name"]
       92 SETTABLEKS                       R15 R14 K16 ["name"]
       94 GETTABLEKS                       R15 R11 K20 ["Width"]
       96 SETTABLEKS                       R15 R14 K17 ["width"]
       98 GETTABLEKS                       R15 R11 K21 ["ElementWidth"]
      100 SETTABLEKS                       R15 R14 K18 ["elementWidth"]
      102 FASTCALL2                        TABLE_INSERT R6 R14 ; [+4]
      104 MOVE                             R13 R6
      105 GETIMPORT                        R12 K11 [table.insert]
      107 CALL                             R12 2 0
      108 FORGLOOP                         R7 2 ; [-20]
      110 DUPTABLE                         R7 K26 [{"fields", "tagFields", "numericFields", "channels"}]
      111 SETTABLEKS                       R3 R7 K22 ["fields"]
      113 SETTABLEKS                       R4 R7 K23 ["tagFields"]
      115 SETTABLEKS                       R5 R7 K24 ["numericFields"]
      117 SETTABLEKS                       R6 R7 K25 ["channels"]
      119 RETURN                           R7 1

PROTO_16:
        0 GETIMPORT                        R0 K1 [game]
        2 GETUPVAL                         R2 0
        3 NAMECALL                         R0 R0 K2 ["GetObjects"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_17:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIF                           R1 ; [+2]
        7 LOADNIL                          R3
        8 RETURN                           R3 1
        9 GETUPVAL                         R3 0
       10 MOVE                             R4 R2
       11 LOADNIL                          R5
       12 LOADNIL                          R6
       13 FORGPREP                         R4
       14 LOADK                            R12 K2 ["FeatureMatchingTable"]
       15 NAMECALL                         R10 R8 K3 ["IsA"]
       17 CALL                             R10 2 1
       18 JUMPIFNOT                        R10 ; [+2]
       19 MOVE                             R9 R8
       20 JUMP                             ; [+5]
       21 LOADK                            R11 K2 ["FeatureMatchingTable"]
       22 LOADB                            R12 1
       23 NAMECALL                         R9 R8 K4 ["FindFirstChildWhichIsA"]
       25 CALL                             R9 3 1
       26 JUMPIFEQKNIL                     R9 ; [+8]
       28 GETUPVAL                         R10 0
       29 JUMPIFNOTEQ                      R3 R10 ; [+5]
       31 GETUPVAL                         R10 1
       32 MOVE                             R11 R9
       33 CALL                             R10 1 1
       34 MOVE                             R3 R10
       35 NAMECALL                         R10 R8 K5 ["Destroy"]
       37 CALL                             R10 1 0
       38 FORGLOOP                         R4 2 ; [-25]
       40 RETURN                           R3 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_19:
        0 GETIMPORT                        R0 K2 [task.cancel]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_20:
        0 GETIMPORT                        R1 K2 [task.defer]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CALL                             R1 1 1
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R1
        9 RETURN                           R2 1

PROTO_21:
        0 JUMPIFEQKNIL                     R0 ; [+3]
        2 JUMPIFNOTEQKS                    R0 K0 [""] ; [+7]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["of"]
        7 LOADNIL                          R2
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K2 ["provide"]
       13 LOADNIL                          R2
       14 NEWCLOSURE                       R3 P0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          VAL R0
       17 CALL                             R1 2 -1
       18 RETURN                           R1 -1

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["attributes"]
        3 GETTABLEKS                       R1 R1 K1 ["observeString"]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K2 ["Table"]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["switchMap"]
       11 MOVE                             R3 R1
       12 DUPCLOSURE                       R4 K4 [PROTO_21]
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U2
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_23:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^Samples%.(%d+)%.(.+)$"]
        4 CALL                             R1 2 2
        5 JUMPIFEQKNIL                     R1 ; [+3]
        7 JUMPIFNOTEQKNIL                  R2 ; [+10]
        9 DUPTABLE                         R3 K7 [{"Name", "label", "section"}]
       10 SETTABLEKS                       R0 R3 K4 ["Name"]
       12 SETTABLEKS                       R0 R3 K5 ["label"]
       14 GETUPVAL                         R4 0
       15 SETTABLEKS                       R4 R3 K6 ["section"]
       17 RETURN                           R3 1
       18 GETIMPORT                        R3 K10 [table.freeze]
       20 DUPTABLE                         R4 K12 [{"id", "label"}]
       21 LOADK                            R5 K13 ["Sample%*"]
       22 MOVE                             R7 R1
       23 NAMECALL                         R5 R5 K14 ["format"]
       25 CALL                             R5 2 1
       26 SETTABLEKS                       R5 R4 K11 ["id"]
       28 LOADK                            R5 K15 ["Sample %*"]
       29 MOVE                             R7 R1
       30 NAMECALL                         R5 R5 K14 ["format"]
       32 CALL                             R5 2 1
       33 SETTABLEKS                       R5 R4 K5 ["label"]
       35 CALL                             R3 1 1
       36 DUPTABLE                         R4 K7 [{"Name", "label", "section"}]
       37 SETTABLEKS                       R0 R4 K4 ["Name"]
       39 GETIMPORT                        R6 K2 [string.match]
       41 MOVE                             R7 R2
       42 LOADK                            R8 K16 ["^Metadata%.(.+)$"]
       43 CALL                             R6 2 1
       44 OR                               R5 R6 R2
       45 SETTABLEKS                       R5 R4 K5 ["label"]
       47 SETTABLEKS                       R3 R4 K6 ["section"]
       49 RETURN                           R4 1

PROTO_24:
        0 GETIMPORT                        R3 K2 [string.find]
        2 MOVE                             R4 R0
        3 LOADK                            R5 K3 ["%.Metadata%."]
        4 CALL                             R3 2 1
        5 JUMPIFNOTEQKNIL                  R3 ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 GETIMPORT                        R4 K2 [string.find]
       11 MOVE                             R5 R1
       12 LOADK                            R6 K3 ["%.Metadata%."]
       13 CALL                             R4 2 1
       14 JUMPIFNOTEQKNIL                  R4 ; [+2]
       16 LOADB                            R3 0 +1
       17 LOADB                            R3 1
       18 JUMPIFEQ                         R2 R3 ; [+2]
       20 RETURN                           R2 1
       21 JUMPIFLT                         R0 R1 ; [+2]
       23 LOADB                            R4 0 +1
       24 LOADB                            R4 1
       25 RETURN                           R4 1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIF                           R1 ; [+1]
        4 GETUPVAL                         R1 1
        5 NEWTABLE                         R2 0 0
        7 GETUPVAL                         R3 2
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 FORGPREP                         R3
       11 GETUPVAL                         R10 3
       12 MOVE                             R11 R7
       13 CALL                             R10 1 1
       14 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       16 MOVE                             R9 R2
       17 GETIMPORT                        R8 K2 [table.insert]
       19 CALL                             R8 2 0
       20 FORGLOOP                         R3 2 ; [-10]
       22 LOADN                            R5 1
       23 LOADN                            R3 2
       24 LOADN                            R4 1
       25 FORNPREP                         R3
       26 GETTABLEKS                       R6 R1 K3 ["fields"]
       28 LOADNIL                          R7
       29 LOADNIL                          R8
       30 FORGPREP                         R6
       31 GETUPVAL                         R13 3
       32 LOADK                            R14 K4 ["Samples.%*.Metadata.%*"]
       33 MOVE                             R16 R5
       34 MOVE                             R17 R10
       35 NAMECALL                         R14 R14 K5 ["format"]
       37 CALL                             R14 3 1
       38 CALL                             R13 1 1
       39 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
       41 MOVE                             R12 R2
       42 GETIMPORT                        R11 K2 [table.insert]
       44 CALL                             R11 2 0
       45 FORGLOOP                         R6 2 ; [-15]
       47 GETUPVAL                         R6 4
       48 LOADNIL                          R7
       49 LOADNIL                          R8
       50 FORGPREP                         R6
       51 GETUPVAL                         R13 3
       52 LOADK                            R14 K6 ["Samples.%*.%*"]
       53 MOVE                             R16 R5
       54 MOVE                             R17 R10
       55 NAMECALL                         R14 R14 K5 ["format"]
       57 CALL                             R14 3 1
       58 CALL                             R13 1 1
       59 FASTCALL2                        TABLE_INSERT R2 R13 ; [+4]
       61 MOVE                             R12 R2
       62 GETIMPORT                        R11 K2 [table.insert]
       64 CALL                             R11 2 0
       65 FORGLOOP                         R6 2 ; [-15]
       67 FORNLOOP                         R3
       68 GETIMPORT                        R3 K8 [table.freeze]
       70 MOVE                             R4 R2
       71 CALL                             R3 1 -1
       72 RETURN                           R3 -1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createComputed"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_27:
        0 JUMPIFNOTEQKN                    R0 K0 [3] ; [+3]
        2 LOADK                            R1 K1 ["Vector3"]
        3 RETURN                           R1 1
        4 JUMPIFNOTEQKN                    R0 K2 [2] ; [+3]
        6 LOADK                            R1 K3 ["Vector2"]
        7 RETURN                           R1 1
        8 LOADK                            R1 K4 ["Number"]
        9 RETURN                           R1 1

PROTO_28:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["EnumItem"] ; [+8]
        7 GETTABLEKS                       R2 R0 K3 ["Name"]
        9 JUMPIFEQKS                       R2 K4 ["Input"] ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1
       14 FASTCALL1                        TYPE R0 ; [+3]
       15 MOVE                             R2 R0
       16 GETIMPORT                        R1 K6 [type]
       18 CALL                             R1 1 1
       19 JUMPIFNOTEQKS                    R1 K7 ["string"] ; [+9]
       21 LOADB                            R1 0
       22 JUMPIFEQKS                       R0 K8 ["Continuity"] ; [+5]
       24 JUMPIFNOTEQKS                    R0 K9 ["Ignore"] ; [+2]
       26 LOADB                            R1 0 +1
       27 LOADB                            R1 1
       28 RETURN                           R1 1
       29 LOADB                            R1 1
       30 RETURN                           R1 1

PROTO_29:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["describeInput"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 JUMPIFNOT                        R1 ; [+22]
        6 GETUPVAL                         R4 1
        7 MOVE                             R5 R0
        8 CALL                             R4 1 1
        9 JUMPIFNOTEQKNIL                  R4 ; [+18]
       11 DUPTABLE                         R4 K5 [{"Name", "Type", "label", "section"}]
       12 SETTABLEKS                       R0 R4 K1 ["Name"]
       14 GETTABLEKS                       R5 R3 K6 ["type"]
       16 JUMPIF                           R5 ; [+3]
       17 MOVE                             R5 R2
       18 JUMPIF                           R5 ; [+1]
       19 LOADK                            R5 K7 ["Number"]
       20 SETTABLEKS                       R5 R4 K2 ["Type"]
       22 SETTABLEKS                       R0 R4 K3 ["label"]
       24 GETUPVAL                         R5 2
       25 SETTABLEKS                       R5 R4 K4 ["section"]
       27 RETURN                           R4 1
       28 DUPTABLE                         R4 K9 [{"Name", "Type", "label", "section", "group"}]
       29 SETTABLEKS                       R0 R4 K1 ["Name"]
       31 GETUPVAL                         R5 1
       32 MOVE                             R6 R0
       33 CALL                             R5 1 1
       34 JUMPIF                           R5 ; [+6]
       35 GETTABLEKS                       R5 R3 K6 ["type"]
       37 JUMPIF                           R5 ; [+3]
       38 MOVE                             R5 R2
       39 JUMPIF                           R5 ; [+1]
       40 LOADK                            R5 K7 ["Number"]
       41 SETTABLEKS                       R5 R4 K2 ["Type"]
       43 GETTABLEKS                       R5 R3 K3 ["label"]
       45 SETTABLEKS                       R5 R4 K3 ["label"]
       47 GETTABLEKS                       R5 R3 K4 ["section"]
       49 SETTABLEKS                       R5 R4 K4 ["section"]
       51 GETTABLEKS                       R5 R3 K8 ["group"]
       53 SETTABLEKS                       R5 R4 K8 ["group"]
       55 RETURN                           R4 1

PROTO_30:
        0 GETIMPORT                        R3 K2 [table.clone]
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 NEWTABLE                         R4 0 0
        6 MOVE                             R5 R0
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 GETTABLEKS                       R10 R9 K3 ["Name"]
       12 LOADB                            R11 1
       13 SETTABLE                         R11 R4 R10
       14 FORGLOOP                         R5 2 ; [-5]
       16 MOVE                             R5 R1
       17 LOADNIL                          R6
       18 LOADNIL                          R7
       19 FORGPREP                         R5
       20 GETTABLE                         R10 R4 R9
       21 JUMPIF                           R10 ; [+10]
       22 LOADB                            R10 1
       23 SETTABLE                         R10 R4 R9
       24 MOVE                             R11 R3
       25 MOVE                             R12 R2
       26 MOVE                             R13 R9
       27 CALL                             R12 1 -1
       28 FASTCALL                         TABLE_INSERT ; [+2]
       29 GETIMPORT                        R10 K5 [table.insert]
       31 CALL                             R10 -1 0
       32 FORGLOOP                         R5 2 ; [-13]
       34 GETIMPORT                        R5 K7 [table.freeze]
       36 MOVE                             R6 R3
       37 CALL                             R5 1 -1
       38 RETURN                           R5 -1

PROTO_31:
        0 LOADB                            R1 0
        1 LENGTH                           R2 R0
        2 LOADN                            R3 100
        3 JUMPIFNOTLE                      R2 R3 ; [+10]
        5 GETIMPORT                        R2 K2 [string.match]
        7 MOVE                             R3 R0
        8 LOADK                            R4 K3 ["^[%w_%.%-/]+$"]
        9 CALL                             R2 2 1
       10 JUMPIFNOTEQKNIL                  R2 ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 RETURN                           R1 1

PROTO_32:
        0 LOADK                            R1 K0 ["Query.%*.Source"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_33:
        0 DUPTABLE                         R3 K5 [{"Name", "Type", "label", "section", "group"}]
        1 SETTABLEKS                       R0 R3 K0 ["Name"]
        3 GETTABLEKS                       R5 R2 K6 ["type"]
        5 OR                               R4 R5 R1
        6 SETTABLEKS                       R4 R3 K1 ["Type"]
        8 GETTABLEKS                       R4 R2 K2 ["label"]
       10 SETTABLEKS                       R4 R3 K2 ["label"]
       12 GETTABLEKS                       R4 R2 K3 ["section"]
       14 SETTABLEKS                       R4 R3 K3 ["section"]
       16 GETTABLEKS                       R4 R2 K4 ["group"]
       18 SETTABLEKS                       R4 R3 K4 ["group"]
       20 LOADB                            R4 0
       21 LENGTH                           R5 R0
       22 LOADN                            R6 100
       23 JUMPIFNOTLE                      R5 R6 ; [+10]
       25 GETIMPORT                        R5 K9 [string.match]
       27 MOVE                             R6 R0
       28 LOADK                            R7 K10 ["^[%w_%.%-/]+$"]
       29 CALL                             R5 2 1
       30 JUMPIFNOTEQKNIL                  R5 ; [+2]
       32 LOADB                            R4 0 +1
       33 LOADB                            R4 1
       34 JUMPIF                           R4 ; [+15]
       35 GETUPVAL                         R5 0
       36 GETTABLE                         R4 R5 R0
       37 JUMPIF                           R4 ; [+11]
       38 GETUPVAL                         R4 0
       39 LOADB                            R5 1
       40 SETTABLE                         R5 R4 R0
       41 GETIMPORT                        R4 K12 [warn]
       43 LOADK                            R5 K13 ["%* is not a legal attribute name, so the node shows no pin for it"]
       44 MOVE                             R7 R0
       45 NAMECALL                         R5 R5 K14 ["format"]
       47 CALL                             R5 2 1
       48 CALL                             R4 1 0
       49 RETURN                           R3 1
       50 GETUPVAL                         R5 1
       51 FASTCALL2                        TABLE_INSERT R5 R3 ; [+4]
       53 MOVE                             R6 R3
       54 GETIMPORT                        R4 K17 [table.insert]
       56 CALL                             R4 2 0
       57 RETURN                           R3 1

PROTO_34:
        0 GETTABLEKS                       R3 R0 K0 ["name"]
        2 GETTABLEKS                       R4 R1 K0 ["name"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_35:
        0 NEWTABLE                         R2 0 0
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R2
        5 GETIMPORT                        R4 K2 [table.clone]
        7 GETTABLEKS                       R5 R0 K3 ["channels"]
        9 CALL                             R4 1 1
       10 GETIMPORT                        R5 K5 [table.sort]
       12 MOVE                             R6 R4
       13 DUPCLOSURE                       R7 K6 [PROTO_34]
       14 CALL                             R5 2 0
       15 MOVE                             R5 R4
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 GETTABLEKS                       R10 R9 K7 ["width"]
       21 JUMPIFEQKN                       R10 K8 [0] ; [+131]
       23 GETTABLEKS                       R10 R9 K9 ["name"]
       25 GETTABLEKS                       R12 R9 K10 ["elementWidth"]
       27 JUMPIFNOTEQKN                    R12 K8 [0] ; [+4]
       29 GETTABLEKS                       R11 R9 K7 ["width"]
       31 JUMP                             ; [+2]
       32 GETTABLEKS                       R11 R9 K10 ["elementWidth"]
       34 LOADN                            R13 3
       35 JUMPIFNOTLE                      R11 R13 ; [+3]
       37 MOVE                             R12 R11
       38 JUMP                             ; [+1]
       39 LOADN                            R12 1
       40 GETTABLEKS                       R14 R9 K7 ["width"]
       42 IDIV                             R13 R14 R12
       43 LOADK                            R17 K11 ["Query.%*.Source"]
       44 MOVE                             R19 R10
       45 NAMECALL                         R17 R17 K12 ["format"]
       47 CALL                             R17 2 1
       48 GETTABLE                         R16 R1 R17
       49 FASTCALL1                        TYPEOF R16 ; [+3]
       50 MOVE                             R18 R16
       51 GETIMPORT                        R17 K14 [typeof]
       53 CALL                             R17 1 1
       54 JUMPIFNOTEQKS                    R17 K15 ["EnumItem"] ; [+8]
       56 GETTABLEKS                       R17 R16 K16 ["Name"]
       58 JUMPIFEQKS                       R17 K17 ["Input"] ; [+2]
       60 LOADB                            R15 0 +1
       61 LOADB                            R15 1
       62 JUMP                             ; [+16]
       63 FASTCALL1                        TYPE R16 ; [+3]
       64 MOVE                             R18 R16
       65 GETIMPORT                        R17 K19 [type]
       67 CALL                             R17 1 1
       68 JUMPIFNOTEQKS                    R17 K20 ["string"] ; [+9]
       70 LOADB                            R15 0
       71 JUMPIFEQKS                       R16 K21 ["Continuity"] ; [+7]
       73 JUMPIFNOTEQKS                    R16 K22 ["Ignore"] ; [+2]
       75 LOADB                            R15 0 +1
       76 LOADB                            R15 1
       77 JUMP                             ; [+1]
       78 LOADB                            R15 1
       79 NOT                              R14 R15
       80 LOADN                            R17 1
       81 MOVE                             R15 R13
       82 LOADN                            R16 1
       83 FORNPREP                         R15
       84 MOVE                             R18 R3
       85 LOADK                            R19 K23 ["Query.%*.%*"]
       86 MOVE                             R21 R10
       87 MOVE                             R22 R17
       88 NAMECALL                         R19 R19 K12 ["format"]
       90 CALL                             R19 3 1
       91 JUMPIFNOTEQKN                    R12 K24 [3] ; [+3]
       93 LOADK                            R20 K25 ["Vector3"]
       94 JUMP                             ; [+5]
       95 JUMPIFNOTEQKN                    R12 K26 [2] ; [+3]
       97 LOADK                            R20 K27 ["Vector2"]
       98 JUMP                             ; [+1]
       99 LOADK                            R20 K28 ["Number"]
      100 FASTCALL1                        TOSTRING R17 ; [+3]
      101 MOVE                             R23 R17
      102 GETIMPORT                        R22 K30 [tostring]
      104 CALL                             R22 1 1
      105 DUPTABLE                         R21 K34 [{"section", "group", "label"}]
      106 GETUPVAL                         R23 1
      107 SETTABLEKS                       R23 R21 K31 ["section"]
      109 SETTABLEKS                       R10 R21 K32 ["group"]
      111 SETTABLEKS                       R22 R21 K33 ["label"]
      113 CALL                             R18 3 1
      114 SETTABLEKS                       R14 R18 K35 ["unread"]
      116 FORNLOOP                         R15
      117 MOVE                             R15 R3
      118 LOADK                            R16 K11 ["Query.%*.Source"]
      119 MOVE                             R18 R10
      120 NAMECALL                         R16 R16 K12 ["format"]
      122 CALL                             R16 2 1
      123 LOADK                            R17 K36 ["Enum.FeatureMatchingSource"]
      124 DUPTABLE                         R18 K38 [{["section"], ["group"], ["label"] = "Source", ["type"] = "Enum.FeatureMatchingSource"}]
      125 GETUPVAL                         R19 1
      126 SETTABLEKS                       R19 R18 K31 ["section"]
      128 SETTABLEKS                       R10 R18 K32 ["group"]
      130 CALL                             R15 3 1
      131 GETIMPORT                        R16 K40 [Enum]
      133 GETTABLEKS                       R16 R16 K41 ["FeatureMatchingSource"]
      135 GETTABLEKS                       R16 R16 K17 ["Input"]
      137 SETTABLEKS                       R16 R15 K42 ["default"]
      139 MOVE                             R16 R3
      140 LOADK                            R17 K43 ["Weight.%*"]
      141 MOVE                             R19 R10
      142 NAMECALL                         R17 R17 K12 ["format"]
      144 CALL                             R17 2 1
      145 LOADK                            R18 K28 ["Number"]
      146 DUPTABLE                         R19 K45 [{["section"], ["group"], ["label"] = "Weight"}]
      147 GETUPVAL                         R20 1
      148 SETTABLEKS                       R20 R19 K31 ["section"]
      150 SETTABLEKS                       R10 R19 K32 ["group"]
      152 CALL                             R16 3 0
      153 FORGLOOP                         R5 2 ; [-135]
      155 GETIMPORT                        R5 K2 [table.clone]
      157 GETTABLEKS                       R6 R0 K46 ["tagFields"]
      159 CALL                             R5 1 1
      160 GETIMPORT                        R6 K48 [table.move]
      162 GETTABLEKS                       R7 R0 K49 ["numericFields"]
      164 LOADN                            R8 1
      165 GETTABLEKS                       R10 R0 K49 ["numericFields"]
      167 LENGTH                           R9 R10
      168 LENGTH                           R11 R5
      169 ADDK                             R10 R11 K50 [1]
      170 MOVE                             R11 R5
      171 CALL                             R6 5 0
      172 GETIMPORT                        R6 K5 [table.sort]
      174 MOVE                             R7 R5
      175 CALL                             R6 1 0
      176 GETUPVAL                         R6 2
      177 GETTABLEKS                       R7 R0 K46 ["tagFields"]
      179 CALL                             R6 1 1
      180 MOVE                             R7 R5
      181 LOADNIL                          R8
      182 LOADNIL                          R9
      183 FORGPREP                         R7
      184 GETUPVAL                         R12 3
      185 LOADNIL                          R13
      186 LOADNIL                          R14
      187 FORGPREP                         R12
      188 GETTABLE                         R18 R6 R11
      189 JUMPIFNOT                        R18 ; [+2]
      190 GETUPVAL                         R17 4
      191 JUMP                             ; [+1]
      192 GETUPVAL                         R17 5
      193 MOVE                             R18 R17
      194 LOADNIL                          R19
      195 LOADNIL                          R20
      196 FORGPREP                         R18
      197 MOVE                             R23 R3
      198 LOADK                            R24 K51 ["%*.%*.%*"]
      199 MOVE                             R26 R16
      200 MOVE                             R27 R11
      201 MOVE                             R28 R22
      202 NAMECALL                         R24 R24 K12 ["format"]
      204 CALL                             R24 4 1
      205 LOADK                            R25 K28 ["Number"]
      206 DUPTABLE                         R26 K34 [{"section", "group", "label"}]
      207 GETUPVAL                         R27 6
      208 SETTABLEKS                       R27 R26 K31 ["section"]
      210 SETTABLEKS                       R11 R26 K32 ["group"]
      212 LOADK                            R27 K52 ["%*.%*"]
      213 MOVE                             R29 R16
      214 MOVE                             R30 R22
      215 NAMECALL                         R27 R27 K12 ["format"]
      217 CALL                             R27 3 1
      218 SETTABLEKS                       R27 R26 K33 ["label"]
      220 CALL                             R23 3 0
      221 FORGLOOP                         R18 2 ; [-25]
      223 FORGLOOP                         R12 2 ; [-36]
      225 FORGLOOP                         R7 2 ; [-42]
      227 GETTABLEKS                       R7 R0 K46 ["tagFields"]
      229 LOADNIL                          R8
      230 LOADNIL                          R9
      231 FORGPREP                         R7
      232 GETUPVAL                         R12 7
      233 LOADNIL                          R13
      234 LOADNIL                          R14
      235 FORGPREP                         R12
      236 MOVE                             R17 R3
      237 LOADK                            R18 K52 ["%*.%*"]
      238 MOVE                             R20 R16
      239 MOVE                             R21 R11
      240 NAMECALL                         R18 R18 K12 ["format"]
      242 CALL                             R18 3 1
      243 LOADK                            R19 K28 ["Number"]
      244 DUPTABLE                         R20 K34 [{"section", "group", "label"}]
      245 GETUPVAL                         R21 8
      246 SETTABLEKS                       R21 R20 K31 ["section"]
      248 SETTABLEKS                       R11 R20 K32 ["group"]
      250 SETTABLEKS                       R16 R20 K33 ["label"]
      252 CALL                             R17 3 0
      253 FORGLOOP                         R12 2 ; [-18]
      255 FORGLOOP                         R7 2 ; [-24]
      257 RETURN                           R2 1

PROTO_36:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R0 R2 ; [+4]
        3 NEWTABLE                         R2 0 0
        5 RETURN                           R2 1
        6 NEWTABLE                         R2 0 0
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K0 ["searchInputPins"]
       11 MOVE                             R4 R0
       12 MOVE                             R5 R1
       13 CALL                             R3 2 3
       14 FORGPREP                         R3
       15 GETTABLEKS                       R8 R7 K1 ["Name"]
       17 GETTABLEKS                       R10 R7 K2 ["Type"]
       19 JUMPIFNOTEQKS                    R10 K3 ["Number"] ; [+3]
       21 LOADK                            R9 K4 ["number"]
       22 JUMP                             ; [+8]
       23 GETTABLEKS                       R10 R7 K2 ["Type"]
       25 JUMPIFNOTEQKS                    R10 K5 ["Enum.FeatureMatchingSource"] ; [+3]
       27 LOADK                            R9 K6 ["EnumItem"]
       28 JUMP                             ; [+2]
       29 GETTABLEKS                       R9 R7 K2 ["Type"]
       31 SETTABLE                         R9 R2 R8
       32 FORGLOOP                         R3 2 ; [-18]
       34 NEWTABLE                         R3 0 0
       36 MOVE                             R4 R1
       37 LOADNIL                          R5
       38 LOADNIL                          R6
       39 FORGPREP                         R4
       40 LOADB                            R9 0
       41 FASTCALL1                        TYPE R8 ; [+3]
       42 MOVE                             R11 R8
       43 GETIMPORT                        R10 K8 [type]
       45 CALL                             R10 1 1
       46 JUMPIFNOTEQKS                    R10 K9 ["string"] ; [+10]
       48 GETUPVAL                         R10 2
       49 GETTABLEKS                       R10 R10 K10 ["matchParameterBinding"]
       51 MOVE                             R11 R8
       52 CALL                             R10 1 1
       53 JUMPIFNOTEQKNIL                  R10 ; [+2]
       55 LOADB                            R9 0 +1
       56 LOADB                            R9 1
       57 LOADB                            R10 1
       58 GETTABLE                         R11 R2 R7
       59 JUMPIFNOTEQKNIL                  R11 ; [+8]
       61 GETUPVAL                         R11 3
       62 MOVE                             R12 R7
       63 CALL                             R11 1 1
       64 JUMPIFNOTEQKNIL                  R11 ; [+2]
       66 LOADB                            R10 0 +1
       67 LOADB                            R10 1
       68 JUMPIFNOT                        R10 ; [+16]
       69 JUMPIF                           R9 ; [+15]
       70 GETTABLE                         R11 R2 R7
       71 FASTCALL1                        TYPEOF R8 ; [+3]
       72 MOVE                             R13 R8
       73 GETIMPORT                        R12 K12 [typeof]
       75 CALL                             R12 1 1
       76 JUMPIFEQ                         R11 R12 ; [+8]
       78 FASTCALL2                        TABLE_INSERT R3 R7 ; [+5]
       80 MOVE                             R12 R3
       81 MOVE                             R13 R7
       82 GETIMPORT                        R11 K15 [table.insert]
       84 CALL                             R11 2 0
       85 FORGLOOP                         R4 2 ; [-46]
       87 GETIMPORT                        R4 K17 [table.sort]
       89 MOVE                             R5 R3
       90 CALL                             R4 1 0
       91 RETURN                           R3 1

PROTO_37:
        0 LENGTH                           R2 R0
        1 LENGTH                           R3 R1
        2 JUMPIFEQ                         R2 R3 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLE                         R7 R1 R5
       11 GETTABLEKS                       R8 R6 K0 ["Name"]
       13 GETTABLEKS                       R9 R7 K0 ["Name"]
       15 JUMPIFNOTEQ                      R8 R9 ; [+37]
       17 GETTABLEKS                       R8 R6 K1 ["Type"]
       19 GETTABLEKS                       R9 R7 K1 ["Type"]
       21 JUMPIFNOTEQ                      R8 R9 ; [+31]
       23 GETTABLEKS                       R8 R6 K2 ["label"]
       25 GETTABLEKS                       R9 R7 K2 ["label"]
       27 JUMPIFNOTEQ                      R8 R9 ; [+25]
       29 GETTABLEKS                       R8 R6 K3 ["section"]
       31 GETTABLEKS                       R9 R7 K3 ["section"]
       33 JUMPIFNOTEQ                      R8 R9 ; [+19]
       35 GETTABLEKS                       R8 R6 K4 ["group"]
       37 GETTABLEKS                       R9 R7 K4 ["group"]
       39 JUMPIFNOTEQ                      R8 R9 ; [+13]
       41 GETTABLEKS                       R8 R6 K5 ["default"]
       43 GETTABLEKS                       R9 R7 K5 ["default"]
       45 JUMPIFNOTEQ                      R8 R9 ; [+7]
       47 GETTABLEKS                       R8 R6 K6 ["unread"]
       49 GETTABLEKS                       R9 R7 K6 ["unread"]
       51 JUMPIFEQ                         R8 R9 ; [+3]
       53 LOADB                            R8 0
       54 RETURN                           R8 1
       55 FORGLOOP                         R2 2 ; [-46]
       57 LOADB                            R2 1
       58 RETURN                           R2 1

PROTO_38:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLE                         R7 R1 R5
        5 JUMPIFEQ                         R7 R6 ; [+3]
        7 LOADB                            R7 0
        8 RETURN                           R7 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 MOVE                             R2 R1
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETTABLE                         R7 R0 R5
       16 JUMPIFNOTEQKNIL                  R7 ; [+3]
       18 LOADB                            R7 0
       19 RETURN                           R7 1
       20 FORGLOOP                         R2 1 ; [-6]
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_39:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R5 0
        3 MOVE                             R6 R0
        4 CALL                             R5 1 1
        5 MOVE                             R2 R5
        6 JUMPIF                           R2 ; [+1]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K0 ["channels"]
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 GETTABLEKS                       R8 R6 K1 ["name"]
       15 LOADK                            R9 K2 ["Query.%*.Source"]
       16 MOVE                             R11 R8
       17 NAMECALL                         R9 R9 K3 ["format"]
       19 CALL                             R9 2 1
       20 MOVE                             R7 R9
       21 LOADB                            R8 1
       22 SETTABLE                         R8 R1 R7
       23 FORGLOOP                         R2 2 ; [-11]
       25 RETURN                           R1 1

PROTO_40:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R0
        7 CALL                             R3 1 3
        8 FORGPREP                         R3
        9 LOADB                            R8 0
       10 FASTCALL1                        TYPE R7 ; [+3]
       11 MOVE                             R10 R7
       12 GETIMPORT                        R9 K1 [type]
       14 CALL                             R9 1 1
       15 JUMPIFNOTEQKS                    R9 K2 ["string"] ; [+10]
       17 GETUPVAL                         R9 2
       18 GETTABLEKS                       R9 R9 K3 ["matchParameterBinding"]
       20 MOVE                             R10 R7
       21 CALL                             R9 1 1
       22 JUMPIFNOTEQKNIL                  R9 ; [+2]
       24 LOADB                            R8 0 +1
       25 LOADB                            R8 1
       26 JUMPIF                           R8 ; [+2]
       27 GETTABLE                         R9 R1 R6
       28 JUMPIFNOT                        R9 ; [+1]
       29 SETTABLE                         R7 R2 R6
       30 FORGLOOP                         R3 2 ; [-22]
       32 RETURN                           R2 1

PROTO_41:
        0 JUMPIFEQKNIL                     R0 ; [+7]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["observeAttributes"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 RETURN                           R1 1
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["of"]
       11 NEWTABLE                         R2 0 0
       13 CALL                             R1 1 1
       14 RETURN                           R1 1

PROTO_42:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 GETUPVAL                         R3 1
        6 MOVE                             R4 R0
        7 CALL                             R3 1 3
        8 FORGPREP                         R3
        9 FASTCALL1                        TYPE R7 ; [+3]
       10 MOVE                             R10 R7
       11 GETIMPORT                        R9 K1 [type]
       13 CALL                             R9 1 1
       14 JUMPIFNOTEQKS                    R9 K2 ["string"] ; [+7]
       16 GETUPVAL                         R8 2
       17 GETTABLEKS                       R8 R8 K3 ["matchParameterBinding"]
       19 MOVE                             R9 R7
       20 CALL                             R8 1 1
       21 JUMP                             ; [+1]
       22 LOADNIL                          R8
       23 JUMPIFEQKNIL                     R8 ; [+9]
       25 GETUPVAL                         R10 3
       26 GETTABLE                         R12 R1 R8
       27 FASTCALL1                        TYPEOF R12 ; [+2]
       28 GETIMPORT                        R11 K5 [typeof]
       30 CALL                             R11 1 1
       31 GETTABLE                         R9 R10 R11
       32 SETTABLE                         R9 R2 R6
       33 FORGLOOP                         R3 2 ; [-25]
       35 RETURN                           R2 1

PROTO_43:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R4 1
        3 JUMPIFNOTEQKNIL                  R4 ; [+2]
        5 LOADB                            R3 0 +1
        6 LOADB                            R3 1
        7 GETUPVAL                         R5 2
        8 GETTABLE                         R4 R5 R0
        9 CALL                             R1 3 1
       10 RETURN                           R1 1

PROTO_44:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 GETIMPORT                        R4 K2 [table.clone]
       11 GETUPVAL                         R5 3
       12 CALL                             R4 1 1
       13 GETUPVAL                         R5 4
       14 GETTABLEKS                       R5 R5 K3 ["searchInputPins"]
       16 MOVE                             R6 R3
       17 JUMPIF                           R6 ; [+1]
       18 GETUPVAL                         R6 5
       19 MOVE                             R7 R1
       20 CALL                             R5 2 3
       21 FORGPREP                         R5
       22 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       24 MOVE                             R11 R4
       25 MOVE                             R12 R9
       26 GETIMPORT                        R10 K5 [table.insert]
       28 CALL                             R10 2 0
       29 FORGLOOP                         R5 2 ; [-8]
       31 NEWTABLE                         R5 0 0
       33 MOVE                             R6 R1
       34 LOADNIL                          R7
       35 LOADNIL                          R8
       36 FORGPREP                         R6
       37 FASTCALL1                        TYPE R10 ; [+3]
       38 MOVE                             R12 R10
       39 GETIMPORT                        R11 K7 [type]
       41 CALL                             R11 1 1
       42 JUMPIFNOTEQKS                    R11 K8 ["string"] ; [+15]
       44 GETUPVAL                         R11 6
       45 GETTABLEKS                       R11 R11 K9 ["matchParameterBinding"]
       47 MOVE                             R12 R10
       48 CALL                             R11 1 1
       49 JUMPIFEQKNIL                     R11 ; [+8]
       51 FASTCALL2                        TABLE_INSERT R5 R9 ; [+5]
       53 MOVE                             R12 R5
       54 MOVE                             R13 R9
       55 GETIMPORT                        R11 K5 [table.insert]
       57 CALL                             R11 2 0
       58 FORGLOOP                         R6 2 ; [-22]
       60 GETIMPORT                        R6 K11 [table.sort]
       62 MOVE                             R7 R5
       63 CALL                             R6 1 0
       64 GETUPVAL                         R6 7
       65 MOVE                             R7 R4
       66 MOVE                             R8 R5
       67 NEWCLOSURE                       R9 P0
       68 CAPTURE                          UPVAL U8
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R2
       71 CALL                             R6 3 -1
       72 RETURN                           R6 -1

PROTO_45:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["observeAttributes"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 NEWTABLE                         R3 0 0
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K1 ["nodeDefinition"]
       10 CALL                             R4 0 1
       11 JUMPIFEQKNIL                     R4 ; [+4]
       13 GETTABLEKS                       R5 R4 K2 ["Properties"]
       15 JUMP                             ; [+2]
       16 NEWTABLE                         R5 0 0
       18 LOADNIL                          R6
       19 LOADNIL                          R7
       20 FORGPREP                         R5
       21 GETUPVAL                         R11 2
       22 GETTABLEKS                       R12 R9 K3 ["Name"]
       24 GETTABLE                         R10 R11 R12
       25 JUMPIFNOT                        R10 ; [+25]
       26 DUPTABLE                         R12 K6 [{"Name", "Type", "section"}]
       27 GETTABLEKS                       R13 R9 K3 ["Name"]
       29 SETTABLEKS                       R13 R12 K3 ["Name"]
       31 GETTABLEKS                       R13 R9 K4 ["Type"]
       33 SETTABLEKS                       R13 R12 K4 ["Type"]
       35 GETUPVAL                         R13 1
       36 GETTABLEKS                       R13 R13 K7 ["describeInput"]
       38 GETTABLEKS                       R14 R9 K3 ["Name"]
       40 CALL                             R13 1 1
       41 GETTABLEKS                       R13 R13 K5 ["section"]
       43 SETTABLEKS                       R13 R12 K5 ["section"]
       45 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       47 MOVE                             R11 R3
       48 GETIMPORT                        R10 K10 [table.insert]
       50 CALL                             R10 2 0
       51 FORGLOOP                         R5 2 ; [-31]
       53 GETUPVAL                         R5 3
       54 GETTABLEKS                       R5 R5 K11 ["createComputed"]
       56 NEWCLOSURE                       R6 P0
       57 CAPTURE                          VAL R1
       58 CAPTURE                          UPVAL U4
       59 CALL                             R5 1 1
       60 GETUPVAL                         R6 3
       61 GETTABLEKS                       R6 R6 K11 ["createComputed"]
       63 NEWCLOSURE                       R7 P1
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R2
       66 CAPTURE                          UPVAL U5
       67 GETUPVAL                         R8 6
       68 CALL                             R6 2 1
       69 GETUPVAL                         R7 0
       70 GETTABLEKS                       R7 R7 K12 ["switchMap"]
       72 GETUPVAL                         R8 0
       73 GETTABLEKS                       R8 R8 K13 ["observeFirstAncestor"]
       75 MOVE                             R9 R0
       76 LOADK                            R10 K14 ["AnimationGraphDefinition"]
       77 CALL                             R8 2 1
       78 DUPCLOSURE                       R9 K15 [PROTO_41]
       79 CAPTURE                          UPVAL U0
       80 CALL                             R7 2 1
       81 GETUPVAL                         R8 3
       82 GETTABLEKS                       R8 R8 K11 ["createComputed"]
       84 NEWCLOSURE                       R9 P3
       85 CAPTURE                          VAL R7
       86 CAPTURE                          VAL R6
       87 CAPTURE                          UPVAL U5
       88 CAPTURE                          UPVAL U7
       89 GETUPVAL                         R10 6
       90 CALL                             R8 2 1
       91 GETUPVAL                         R9 3
       92 GETTABLEKS                       R9 R9 K11 ["createComputed"]
       94 NEWCLOSURE                       R10 P4
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R8
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R3
       99 CAPTURE                          UPVAL U1
      100 CAPTURE                          UPVAL U4
      101 CAPTURE                          UPVAL U5
      102 CAPTURE                          UPVAL U8
      103 CAPTURE                          UPVAL U9
      104 GETUPVAL                         R11 10
      105 CALL                             R9 2 -1
      106 RETURN                           R9 -1

PROTO_46:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["isFeatureMatchNode"]
        3 MOVE                             R5 R1
        4 CALL                             R4 1 1
        5 JUMPIF                           R4 ; [+2]
        6 LOADNIL                          R4
        7 RETURN                           R4 1
        8 GETTABLEKS                       R5 R0 K1 ["lookup"]
       10 GETTABLE                         R4 R5 R2
       11 JUMPIFEQKNIL                     R4 ; [+7]
       13 GETTABLEKS                       R5 R4 K2 ["valueInputPins"]
       15 JUMPIF                           R5 ; [+5]
       16 NEWTABLE                         R5 0 0
       18 JUMP                             ; [+2]
       19 NEWTABLE                         R5 0 0
       21 MOVE                             R6 R5
       22 LOADNIL                          R7
       23 LOADNIL                          R8
       24 FORGPREP                         R6
       25 GETTABLEKS                       R11 R10 K3 ["Name"]
       27 JUMPIFNOTEQ                      R11 R3 ; [+4]
       29 GETTABLEKS                       R11 R10 K4 ["Type"]
       31 RETURN                           R11 1
       32 FORGLOOP                         R6 2 ; [-8]
       34 LOADNIL                          R6
       35 RETURN                           R6 1

PROTO_47:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 CALL                             R1 2 1
        4 RETURN                           R1 1

PROTO_48:
        0 NEWTABLE                         R5 0 0
        2 NEWTABLE                         R6 0 0
        4 NEWTABLE                         R7 0 0
        6 JUMPIFNOT                        R3 ; [+32]
        7 GETTABLEKS                       R8 R3 K0 ["inputNodesByPinName"]
        9 LOADNIL                          R9
       10 LOADNIL                          R10
       11 FORGPREP                         R8
       12 GETTABLEKS                       R13 R12 K1 ["inputNodePinId"]
       14 SETTABLE                         R12 R5 R13
       15 GETTABLEKS                       R15 R12 K1 ["inputNodePinId"]
       17 FASTCALL2                        TABLE_INSERT R6 R15 ; [+4]
       19 MOVE                             R14 R6
       20 GETIMPORT                        R13 K4 [table.insert]
       22 CALL                             R13 2 0
       23 FORGLOOP                         R8 2 ; [-12]
       25 GETTABLEKS                       R8 R3 K5 ["outputNodesByPinName"]
       27 LOADNIL                          R9
       28 LOADNIL                          R10
       29 FORGPREP                         R8
       30 FASTCALL2                        TABLE_INSERT R7 R11 ; [+5]
       32 MOVE                             R14 R7
       33 MOVE                             R15 R11
       34 GETIMPORT                        R13 K4 [table.insert]
       36 CALL                             R13 2 0
       37 FORGLOOP                         R8 1 ; [-8]
       39 GETIMPORT                        R8 K7 [table.sort]
       41 MOVE                             R9 R6
       42 CALL                             R8 1 0
       43 GETIMPORT                        R8 K7 [table.sort]
       45 MOVE                             R9 R7
       46 CALL                             R8 1 0
       47 GETIMPORT                        R8 K9 [table.clone]
       49 MOVE                             R9 R0
       50 CALL                             R8 1 1
       51 LOADB                            R9 1
       52 SETTABLEKS                       R9 R8 K10 ["isValueNode"]
       54 SETTABLEKS                       R5 R8 K11 ["inputPinToConnectionMap"]
       56 GETUPVAL                         R9 0
       57 MOVE                             R10 R1
       58 MOVE                             R11 R7
       59 GETUPVAL                         R12 1
       60 CALL                             R9 3 1
       61 SETTABLEKS                       R9 R8 K12 ["outputPins"]
       63 GETUPVAL                         R9 0
       64 MOVE                             R10 R2
       65 MOVE                             R11 R6
       66 NEWCLOSURE                       R12 P0
       67 CAPTURE                          UPVAL U2
       68 CAPTURE                          VAL R4
       69 CALL                             R9 3 1
       70 SETTABLEKS                       R9 R8 K13 ["valueInputPins"]
       72 GETIMPORT                        R9 K15 [table.freeze]
       74 MOVE                             R10 R8
       75 CALL                             R9 1 -1
       76 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeGraphing"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Signals"]
       20 GETTABLEKS                       R3 R3 K10 ["Experimental"]
       22 GETTABLEKS                       R3 R3 K11 ["SignalExperimentalUtils"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Parent"]
       29 GETTABLEKS                       R4 R4 K9 ["Signals"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Util"]
       36 GETTABLEKS                       R5 R5 K9 ["Signals"]
       38 GETTABLEKS                       R5 R5 K12 ["SignalsInstanceUtils"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Util"]
       45 GETTABLEKS                       R6 R6 K9 ["Signals"]
       47 GETTABLEKS                       R6 R6 K13 ["TypedInstanceSignals"]
       49 CALL                             R5 1 1
       50 NEWTABLE                         R6 32 0
       52 GETIMPORT                        R7 K16 [table.freeze]
       54 NEWTABLE                         R8 0 3
       56 LOADK                            R9 K17 ["Changed"]
       57 LOADK                            R10 K18 ["HasMatch"]
       58 LOADK                            R11 K19 ["SampleCount"]
       59 SETLIST                          R8 R9 3 [1]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K16 [table.freeze]
       64 NEWTABLE                         R9 0 4
       66 LOADK                            R10 K20 ["Position"]
       67 LOADK                            R11 K21 ["Row"]
       68 LOADK                            R12 K22 ["Time"]
       69 LOADK                            R13 K23 ["Weight"]
       70 SETLIST                          R9 R10 4 [1]
       72 CALL                             R8 1 1
       73 LOADK                            R9 K24 ["Table"]
       74 SETTABLEKS                       R9 R6 K25 ["TABLE_PROPERTY"]
       76 DUPCLOSURE                       R9 K26 [PROTO_0]
       77 SETTABLEKS                       R9 R6 K27 ["nodeDefinition"]
       79 GETIMPORT                        R9 K16 [table.freeze]
       81 DUPTABLE                         R10 K35 [{["Table"] = True, ["RateField"] = True, ["TimeField"] = True, ["PhaseField"] = True, ["SyncField"] = True, ["SegmentField"] = True, ["LoopField"] = True}]
       82 CALL                             R9 1 1
       83 DUPCLOSURE                       R10 K36 [PROTO_1]
       84 CAPTURE                          VAL R9
       85 SETTABLEKS                       R10 R6 K37 ["takesConnection"]
       87 LOADNIL                          R10
       88 NEWCLOSURE                       R11 P2
       89 CAPTURE                          REF R10
       90 CAPTURE                          VAL R6
       91 GETIMPORT                        R12 K16 [table.freeze]
       93 DUPTABLE                         R13 K41 [{["id"] = "Result", ["label"] = "Result"}]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K16 [table.freeze]
       97 DUPTABLE                         R14 K42 [{["id"] = "Table", ["label"] = "Table"}]
       98 CALL                             R13 1 1
       99 SETTABLEKS                       R13 R6 K43 ["TABLE_SECTION"]
      101 GETIMPORT                        R14 K16 [table.freeze]
      103 DUPTABLE                         R15 K45 [{["id"] = "Blend", ["label"] = "Blend"}]
      104 CALL                             R14 1 1
      105 GETIMPORT                        R15 K16 [table.freeze]
      107 DUPTABLE                         R16 K47 [{["id"] = "Playback", ["label"] = "Playback"}]
      108 CALL                             R15 1 1
      109 GETIMPORT                        R16 K16 [table.freeze]
      111 DUPTABLE                         R17 K49 [{["id"] = "Query", ["label"] = "Query"}]
      112 CALL                             R16 1 1
      113 GETIMPORT                        R17 K16 [table.freeze]
      115 DUPTABLE                         R18 K51 [{["id"] = "Search", ["label"] = "Search"}]
      116 CALL                             R17 1 1
      117 GETIMPORT                        R18 K16 [table.freeze]
      119 DUPTABLE                         R19 K53 [{["id"] = "Transitions", ["label"] = "Transitions"}]
      120 CALL                             R18 1 1
      121 GETIMPORT                        R19 K16 [table.freeze]
      123 DUPTABLE                         R20 K55 [{["id"] = "Other", ["label"] = "Other"}]
      124 CALL                             R19 1 1
      125 GETIMPORT                        R20 K16 [table.freeze]
      127 DUPTABLE                         R21 K57 [{["id"] = "Unused", ["label"] = "Unused"}]
      128 CALL                             R20 1 1
      129 SETTABLEKS                       R20 R6 K58 ["UNUSED_SECTION"]
      131 GETIMPORT                        R21 K16 [table.freeze]
      133 NEWTABLE                         R22 0 7
      135 MOVE                             R23 R14
      136 MOVE                             R24 R15
      137 MOVE                             R25 R16
      138 MOVE                             R26 R17
      139 MOVE                             R27 R18
      140 MOVE                             R28 R19
      141 MOVE                             R29 R20
      142 SETLIST                          R22 R23 7 [1]
      144 CALL                             R21 1 1
      145 SETTABLEKS                       R21 R6 K59 ["INPUT_SECTIONS"]
      147 DUPTABLE                         R21 K80 [{"Table", "PhaseField", "SyncField", "WeightHalflife", "AdvanceRate", "LoopField", "RateField", "RateHalflife", "RateStretch", "RateTarget", "RowRate", "SegmentField", "TimeField", "AnchorCostScale", "AnchorRow", "AnchorSource", "Enabled", "MaxDistance", "RangeReference", "SearchInterval", "SearchNow", "BreakHold", "CooldownCostRatio", "HoldCostScale", "IgnoreSurrounding", "JumpCooldown", "MinEntryRemaining"}]
      148 DUPTABLE                         R22 K85 [{["section"], ["label"] = "Asset", ["type"] = "FeatureMatchingTable"}]
      149 SETTABLEKS                       R13 R22 K81 ["section"]
      151 SETTABLEKS                       R22 R21 K24 ["Table"]
      153 DUPTABLE                         R22 K86 [{"section"}]
      154 SETTABLEKS                       R14 R22 K81 ["section"]
      156 SETTABLEKS                       R22 R21 K31 ["PhaseField"]
      158 DUPTABLE                         R22 K86 [{"section"}]
      159 SETTABLEKS                       R14 R22 K81 ["section"]
      161 SETTABLEKS                       R22 R21 K32 ["SyncField"]
      163 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      164 SETTABLEKS                       R14 R22 K81 ["section"]
      166 SETTABLEKS                       R22 R21 K60 ["WeightHalflife"]
      168 DUPTABLE                         R22 K86 [{"section"}]
      169 SETTABLEKS                       R15 R22 K81 ["section"]
      171 SETTABLEKS                       R22 R21 K61 ["AdvanceRate"]
      173 DUPTABLE                         R22 K86 [{"section"}]
      174 SETTABLEKS                       R15 R22 K81 ["section"]
      176 SETTABLEKS                       R22 R21 K34 ["LoopField"]
      178 DUPTABLE                         R22 K86 [{"section"}]
      179 SETTABLEKS                       R15 R22 K81 ["section"]
      181 SETTABLEKS                       R22 R21 K29 ["RateField"]
      183 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      184 SETTABLEKS                       R15 R22 K81 ["section"]
      186 SETTABLEKS                       R22 R21 K62 ["RateHalflife"]
      188 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      189 SETTABLEKS                       R15 R22 K81 ["section"]
      191 SETTABLEKS                       R22 R21 K63 ["RateStretch"]
      193 DUPTABLE                         R22 K86 [{"section"}]
      194 SETTABLEKS                       R15 R22 K81 ["section"]
      196 SETTABLEKS                       R22 R21 K64 ["RateTarget"]
      198 DUPTABLE                         R22 K86 [{"section"}]
      199 SETTABLEKS                       R15 R22 K81 ["section"]
      201 SETTABLEKS                       R22 R21 K65 ["RowRate"]
      203 DUPTABLE                         R22 K86 [{"section"}]
      204 SETTABLEKS                       R15 R22 K81 ["section"]
      206 SETTABLEKS                       R22 R21 K33 ["SegmentField"]
      208 DUPTABLE                         R22 K86 [{"section"}]
      209 SETTABLEKS                       R15 R22 K81 ["section"]
      211 SETTABLEKS                       R22 R21 K30 ["TimeField"]
      213 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      214 SETTABLEKS                       R17 R22 K81 ["section"]
      216 SETTABLEKS                       R22 R21 K66 ["AnchorCostScale"]
      218 DUPTABLE                         R22 K86 [{"section"}]
      219 SETTABLEKS                       R17 R22 K81 ["section"]
      221 SETTABLEKS                       R22 R21 K67 ["AnchorRow"]
      223 DUPTABLE                         R22 K86 [{"section"}]
      224 SETTABLEKS                       R17 R22 K81 ["section"]
      226 SETTABLEKS                       R22 R21 K68 ["AnchorSource"]
      228 DUPTABLE                         R22 K86 [{"section"}]
      229 SETTABLEKS                       R17 R22 K81 ["section"]
      231 SETTABLEKS                       R22 R21 K69 ["Enabled"]
      233 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      234 SETTABLEKS                       R17 R22 K81 ["section"]
      236 SETTABLEKS                       R22 R21 K70 ["MaxDistance"]
      238 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      239 SETTABLEKS                       R17 R22 K81 ["section"]
      241 SETTABLEKS                       R22 R21 K71 ["RangeReference"]
      243 DUPTABLE                         R22 K86 [{"section"}]
      244 SETTABLEKS                       R17 R22 K81 ["section"]
      246 SETTABLEKS                       R22 R21 K72 ["SearchInterval"]
      248 DUPTABLE                         R22 K86 [{"section"}]
      249 SETTABLEKS                       R17 R22 K81 ["section"]
      251 SETTABLEKS                       R22 R21 K73 ["SearchNow"]
      253 DUPTABLE                         R22 K86 [{"section"}]
      254 SETTABLEKS                       R18 R22 K81 ["section"]
      256 SETTABLEKS                       R22 R21 K74 ["BreakHold"]
      258 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      259 SETTABLEKS                       R18 R22 K81 ["section"]
      261 SETTABLEKS                       R22 R21 K75 ["CooldownCostRatio"]
      263 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      264 SETTABLEKS                       R18 R22 K81 ["section"]
      266 SETTABLEKS                       R22 R21 K76 ["HoldCostScale"]
      268 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      269 SETTABLEKS                       R18 R22 K81 ["section"]
      271 SETTABLEKS                       R22 R21 K77 ["IgnoreSurrounding"]
      273 DUPTABLE                         R22 K86 [{"section"}]
      274 SETTABLEKS                       R18 R22 K81 ["section"]
      276 SETTABLEKS                       R22 R21 K78 ["JumpCooldown"]
      278 DUPTABLE                         R22 K88 [{["section"], ["advanced"] = True}]
      279 SETTABLEKS                       R18 R22 K81 ["section"]
      281 SETTABLEKS                       R22 R21 K79 ["MinEntryRemaining"]
      283 GETIMPORT                        R22 K16 [table.freeze]
      285 MOVE                             R23 R21
      286 CALL                             R22 1 0
      287 GETIMPORT                        R22 K16 [table.freeze]
      289 DUPTABLE                         R23 K89 [{["AnchorRow"] = True, ["AnchorSource"] = True, ["BreakHold"] = True, ["Enabled"] = True, ["HoldCostScale"] = True, ["RangeReference"] = True, ["RateTarget"] = True, ["SearchNow"] = True}]
      290 CALL                             R22 1 1
      291 GETIMPORT                        R23 K16 [table.freeze]
      293 NEWTABLE                         R24 0 3
      295 LOADK                            R25 K90 ["Filter"]
      296 LOADK                            R26 K91 ["EntryFilter"]
      297 LOADK                            R27 K92 ["ExitFilter"]
      298 SETLIST                          R24 R25 3 [1]
      300 CALL                             R23 1 1
      301 GETIMPORT                        R24 K16 [table.freeze]
      303 NEWTABLE                         R25 0 3
      305 LOADK                            R26 K93 ["Any"]
      306 LOADK                            R27 K94 ["All"]
      307 LOADK                            R28 K95 ["None"]
      308 SETLIST                          R25 R26 3 [1]
      310 CALL                             R24 1 1
      311 GETIMPORT                        R25 K16 [table.freeze]
      313 NEWTABLE                         R26 0 5
      315 LOADK                            R27 K96 ["Min"]
      316 LOADK                            R28 K97 ["Max"]
      317 LOADK                            R29 K98 ["Equals"]
      318 LOADK                            R30 K99 ["MinRatio"]
      319 LOADK                            R31 K100 ["MaxRatio"]
      320 SETLIST                          R26 R27 5 [1]
      322 CALL                             R25 1 1
      323 GETIMPORT                        R26 K16 [table.freeze]
      325 NEWTABLE                         R27 0 4
      327 LOADK                            R28 K101 ["Hold"]
      328 LOADK                            R29 K102 ["Lock"]
      329 LOADK                            R30 K103 ["EntryOnly"]
      330 LOADK                            R31 K104 ["BreakHoldOnEnter"]
      331 SETLIST                          R27 R28 4 [1]
      333 CALL                             R26 1 1
      334 DUPCLOSURE                       R27 K105 [PROTO_3]
      335 MOVE                             R28 R27
      336 MOVE                             R29 R23
      337 CALL                             R28 1 1
      338 MOVE                             R29 R27
      339 MOVE                             R30 R24
      340 MOVE                             R31 R25
      341 CALL                             R29 2 1
      342 MOVE                             R30 R27
      343 MOVE                             R31 R26
      344 CALL                             R30 1 1
      345 DUPCLOSURE                       R31 K106 [PROTO_4]
      346 CAPTURE                          VAL R16
      347 DUPCLOSURE                       R32 K107 [PROTO_5]
      348 CAPTURE                          VAL R16
      349 DUPCLOSURE                       R33 K108 [PROTO_6]
      350 CAPTURE                          VAL R16
      351 DUPCLOSURE                       R34 K109 [PROTO_7]
      352 CAPTURE                          VAL R17
      353 DUPCLOSURE                       R35 K110 [PROTO_8]
      354 CAPTURE                          VAL R18
      355 DUPCLOSURE                       R36 K111 [PROTO_9]
      356 CAPTURE                          VAL R16
      357 CAPTURE                          VAL R28
      358 CAPTURE                          VAL R29
      359 CAPTURE                          VAL R17
      360 CAPTURE                          VAL R30
      361 CAPTURE                          VAL R18
      362 GETIMPORT                        R37 K16 [table.freeze]
      364 DUPTABLE                         R38 K86 [{"section"}]
      365 SETTABLEKS                       R19 R38 K81 ["section"]
      367 CALL                             R37 1 1
      368 DUPCLOSURE                       R38 K112 [PROTO_10]
      369 CAPTURE                          VAL R21
      370 CAPTURE                          VAL R36
      371 CAPTURE                          VAL R37
      372 SETTABLEKS                       R38 R6 K113 ["describeInput"]
      374 GETIMPORT                        R38 K16 [table.freeze]
      376 DUPTABLE                         R39 K118 [{"fields", "tagFields", "numericFields", "channels"}]
      377 NEWTABLE                         R40 0 0
      379 SETTABLEKS                       R40 R39 K114 ["fields"]
      381 NEWTABLE                         R40 0 0
      383 SETTABLEKS                       R40 R39 K115 ["tagFields"]
      385 NEWTABLE                         R40 0 0
      387 SETTABLEKS                       R40 R39 K116 ["numericFields"]
      389 NEWTABLE                         R40 0 0
      391 SETTABLEKS                       R40 R39 K117 ["channels"]
      393 CALL                             R38 1 1
      394 DUPCLOSURE                       R39 K119 [PROTO_11]
      395 SETTABLEKS                       R39 R6 K120 ["isFeatureMatchNode"]
      397 DUPCLOSURE                       R39 K121 [PROTO_13]
      398 CAPTURE                          VAL R4
      399 CAPTURE                          VAL R5
      400 CAPTURE                          VAL R2
      401 SETTABLEKS                       R39 R6 K122 ["observeIsFeatureMatchNode"]
      403 MOVE                             R39 R27
      404 NEWTABLE                         R40 0 8
      406 LOADK                            R41 K123 ["UInt8"]
      407 LOADK                            R42 K124 ["UInt16"]
      408 LOADK                            R43 K125 ["UInt32"]
      409 LOADK                            R44 K126 ["Int32"]
      410 LOADK                            R45 K127 ["Int64"]
      411 LOADK                            R46 K128 ["UInt64"]
      412 LOADK                            R47 K129 ["Float32"]
      413 LOADK                            R48 K130 ["Float64"]
      414 SETLIST                          R40 R41 8 [1]
      416 CALL                             R39 1 1
      417 DUPCLOSURE                       R40 K131 [PROTO_15]
      418 CAPTURE                          VAL R39
      419 DUPCLOSURE                       R41 K132 [PROTO_17]
      420 CAPTURE                          VAL R38
      421 CAPTURE                          VAL R40
      422 SETTABLEKS                       R41 R6 K133 ["loadSchema"]
      424 DUPCLOSURE                       R42 K134 [PROTO_22]
      425 CAPTURE                          VAL R5
      426 CAPTURE                          VAL R4
      427 CAPTURE                          VAL R41
      428 SETTABLEKS                       R42 R6 K135 ["observeSchema"]
      430 DUPCLOSURE                       R42 K136 [PROTO_23]
      431 CAPTURE                          VAL R12
      432 DUPCLOSURE                       R43 K137 [PROTO_24]
      433 SETTABLEKS                       R43 R6 K138 ["outputBefore"]
      435 DUPCLOSURE                       R43 K139 [PROTO_26]
      436 CAPTURE                          VAL R2
      437 CAPTURE                          VAL R38
      438 CAPTURE                          VAL R7
      439 CAPTURE                          VAL R42
      440 CAPTURE                          VAL R8
      441 SETTABLEKS                       R43 R6 K140 ["observeOutputPins"]
      443 DUPCLOSURE                       R43 K141 [PROTO_27]
      444 DUPCLOSURE                       R44 K142 [PROTO_28]
      445 GETIMPORT                        R45 K16 [table.freeze]
      447 DUPTABLE                         R46 K147 [{["number"] = "Number", ["Vector2"] = "Vector2", ["Vector3"] = "Vector3"}]
      448 CALL                             R45 1 1
      449 DUPCLOSURE                       R46 K148 [PROTO_29]
      450 CAPTURE                          VAL R6
      451 CAPTURE                          VAL R11
      452 CAPTURE                          VAL R20
      453 DUPCLOSURE                       R47 K149 [PROTO_30]
      454 DUPCLOSURE                       R48 K150 [PROTO_31]
      455 NEWTABLE                         R49 0 0
      457 DUPCLOSURE                       R50 K151 [PROTO_32]
      458 DUPCLOSURE                       R51 K152 [PROTO_35]
      459 CAPTURE                          VAL R49
      460 CAPTURE                          VAL R16
      461 CAPTURE                          VAL R27
      462 CAPTURE                          VAL R23
      463 CAPTURE                          VAL R24
      464 CAPTURE                          VAL R25
      465 CAPTURE                          VAL R17
      466 CAPTURE                          VAL R26
      467 CAPTURE                          VAL R18
      468 SETTABLEKS                       R51 R6 K153 ["searchInputPins"]
      470 DUPCLOSURE                       R51 K154 [PROTO_36]
      471 CAPTURE                          VAL R38
      472 CAPTURE                          VAL R6
      473 CAPTURE                          VAL R1
      474 CAPTURE                          VAL R36
      475 SETTABLEKS                       R51 R6 K155 ["staleSearchInputs"]
      477 DUPCLOSURE                       R51 K156 [PROTO_37]
      478 DUPCLOSURE                       R52 K157 [PROTO_38]
      479 DUPCLOSURE                       R53 K158 [PROTO_45]
      480 CAPTURE                          VAL R4
      481 CAPTURE                          VAL R6
      482 CAPTURE                          VAL R22
      483 CAPTURE                          VAL R2
      484 CAPTURE                          VAL R38
      485 CAPTURE                          VAL R1
      486 CAPTURE                          VAL R52
      487 CAPTURE                          VAL R45
      488 CAPTURE                          VAL R47
      489 CAPTURE                          VAL R46
      490 CAPTURE                          VAL R51
      491 SETTABLEKS                       R53 R6 K159 ["observeInputPins"]
      493 DUPCLOSURE                       R53 K160 [PROTO_46]
      494 CAPTURE                          VAL R6
      495 SETTABLEKS                       R53 R6 K161 ["inputPinType"]
      497 DUPCLOSURE                       R53 K162 [PROTO_48]
      498 CAPTURE                          VAL R47
      499 CAPTURE                          VAL R42
      500 CAPTURE                          VAL R46
      501 SETTABLEKS                       R53 R6 K163 ["withWires"]
      503 CLOSEUPVALS                      R10
      504 RETURN                           R6 1
