PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_flags"]
        3 GETTABLE                         R1 R2 R0
        4 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_flags"]
        3 SETTABLE                         R1 R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLE                         R2 R3 R0
        6 JUMPIFEQKNIL                     R2 ; [+12]
        8 GETUPVAL                         R2 0
        9 SETTABLE                         R1 R2 R0
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K1 ["onSignalsConfigChange"]
       13 JUMPIFEQKNIL                     R2 ; [+5]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K1 ["onSignalsConfigChange"]
       18 CALL                             R2 0 0
       19 RETURN                           R0 0

PROTO_2:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["VERBOSE_LOGS"]
        4 JUMPIFNOT                        R1 ; [+9]
        5 GETIMPORT                        R1 K2 [print]
        7 LOADK                            R2 K3 ["[Blox::%*]"]
        8 MOVE                             R4 R0
        9 NAMECALL                         R2 R2 K4 ["format"]
       11 CALL                             R2 2 1
       12 GETVARARGS                       R3 -1
       13 CALL                             R1 -1 0
       14 RETURN                           R0 0

PROTO_3:
        0 PREPVARARGS                      1
        1 MOVE                             R1 R0
        2 LOADK                            R3 K0 ["#"]
        3 FASTCALL1                        SELECT_VARARG R3 ; [+3]
        4 GETIMPORT                        R2 K2 [select]
        6 GETVARARGS                       R4 -1
        7 CALL                             R2 -1 1
        8 LOADN                            R3 0
        9 JUMPIFNOTLT                      R3 R2 ; [+29]
       11 GETIMPORT                        R3 K5 [table.create]
       13 ADDK                             R4 R2 K6 [1]
       14 CALL                             R3 1 1
       15 SETTABLEN                        R0 R3 1
       16 LOADN                            R6 1
       17 MOVE                             R4 R2
       18 LOADN                            R5 1
       19 FORNPREP                         R4
       20 ADDK                             R7 R6 K6 [1]
       21 FASTCALL1                        SELECT_VARARG R6 ; [+4]
       22 GETIMPORT                        R9 K2 [select]
       24 MOVE                             R10 R6
       25 GETVARARGS                       R11 -1
       26 CALL                             R9 -1 1
       27 FASTCALL1                        TOSTRING R9 ; [+2]
       28 GETIMPORT                        R8 K8 [tostring]
       30 CALL                             R8 1 1
       31 SETTABLE                         R8 R3 R7
       32 FORNLOOP                         R4
       33 GETIMPORT                        R4 K10 [table.concat]
       35 MOVE                             R5 R3
       36 LOADK                            R6 K11 [" "]
       37 CALL                             R4 2 1
       38 MOVE                             R1 R4
       39 GETUPVAL                         R3 0
       40 GETTABLEKS                       R3 R3 K12 ["onWarn"]
       42 JUMPIFNOT                        R3 ; [+5]
       43 GETUPVAL                         R3 0
       44 GETTABLEKS                       R3 R3 K12 ["onWarn"]
       46 MOVE                             R4 R1
       47 CALL                             R3 1 0
       48 GETUPVAL                         R3 0
       49 GETTABLEKS                       R3 R3 K13 ["WARN_OUTPUT"]
       51 JUMPIFNOT                        R3 ; [+9]
       52 GETUPVAL                         R4 0
       53 GETTABLEKS                       R4 R4 K13 ["WARN_OUTPUT"]
       55 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       57 MOVE                             R5 R1
       58 GETIMPORT                        R3 K15 [table.insert]
       60 CALL                             R3 2 0
       61 GETUPVAL                         R3 0
       62 GETTABLEKS                       R3 R3 K16 ["SURFACE_WARNINGS"]
       64 JUMPIFNOT                        R3 ; [+5]
       65 GETIMPORT                        R3 K18 [warn]
       67 MOVE                             R4 R0
       68 GETVARARGS                       R5 -1
       69 CALL                             R3 -1 0
       70 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 SETTABLE                         R2 R3 R1
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["onFlagChange"]
        5 JUMPIFEQKNIL                     R3 ; [+7]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K0 ["onFlagChange"]
       10 MOVE                             R4 R1
       11 MOVE                             R5 R2
       12 CALL                             R3 2 0
       13 GETUPVAL                         R4 1
       14 GETTABLE                         R3 R4 R1
       15 JUMPIFEQKNIL                     R3 ; [+10]
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K1 ["onSignalsConfigChange"]
       20 JUMPIFEQKNIL                     R3 ; [+5]
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K1 ["onSignalsConfigChange"]
       25 CALL                             R3 0 0
       26 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K3 [{[1] = True, ["WARN_SCOPELESS_READ"] = True}]
        2 DUPTABLE                         R1 K33 [{["BENCHMARK_WORK_QUEUE"] = False, ["SIGNALS_VALIDATION_ENABLED"] = False, ["VERBOSE_LOGS"] = False, ["VERBOSE_EXPRESSIONS"] = False, ["PROFILE"] = False, ["PROFILE_WORK_QUEUE"] = False, ["VLIST_FILL_BEFORE_EVICT"] = False, ["VLIST_THROTTLE_SCROLL"] = False, ["VLIST_OVERSCAN_OVERRIDE"] = , ["VLIST_DISABLE_RICHTEXT"] = False, ["PRE_RENDER_FLUSH"] = False, ["STATIC_READS"] = True, ["CONST_MEMOS"] = True, ["CONST_RUNIF"] = True, ["FAST_READS"] = True, ["onFlagChange"] = , ["DECLARATIVE_TIERS"] = "auto", ["DECLARATIVE_SCOPES"] = "component", [19] = False, ["SHOW_STORE_INTERNALS"] = False, ["SURFACE_WARNINGS"] = True, ["WARN_PROVIDER_MISS"] = False, ["WARN_SCOPELESS_READ"] = False, ["WARN_OUTPUT"] = , ["onWarn"] = , ["onSignalsConfigChange"] = , ["_flags"]}]
        3 NEWTABLE                         R2 0 0
        5 SETTABLEKS                       R2 R1 K32 ["_flags"]
        7 DUPCLOSURE                       R2 K34 [PROTO_0]
        8 CAPTURE                          VAL R1
        9 SETTABLEKS                       R2 R1 K35 ["getFlag"]
       11 DUPCLOSURE                       R2 K36 [PROTO_1]
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R0
       14 SETTABLEKS                       R2 R1 K37 ["setFlag"]
       16 DUPCLOSURE                       R2 K38 [PROTO_2]
       17 CAPTURE                          VAL R1
       18 SETTABLEKS                       R2 R1 K39 ["log"]
       20 DUPCLOSURE                       R2 K40 [PROTO_3]
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R2 R1 K41 ["warn"]
       24 NEWTABLE                         R3 0 0
       26 DUPTABLE                         R4 K44 [{"__index", "__newindex"}]
       27 SETTABLEKS                       R1 R4 K42 ["__index"]
       29 DUPCLOSURE                       R5 K45 [PROTO_4]
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R5 R4 K43 ["__newindex"]
       34 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
       36 GETIMPORT                        R2 K47 [setmetatable]
       38 CALL                             R2 2 1
       39 RETURN                           R2 1
