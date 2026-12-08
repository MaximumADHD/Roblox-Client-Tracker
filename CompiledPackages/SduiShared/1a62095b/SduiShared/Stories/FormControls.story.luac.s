PROTO_0:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_1:
        0 DUPTABLE                         R0 K2 [{[1] = 200}]
        1 RETURN                           R0 1

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+11]
        7 GETTABLEKS                       R2 R0 K3 ["fallback"]
        9 JUMPIF                           R2 ; [+2]
       10 GETTABLEKS                       R2 R0 K4 ["key"]
       12 FASTCALL1                        TOSTRING R2 ; [+2]
       13 GETIMPORT                        R1 K6 [tostring]
       15 CALL                             R1 1 1
       16 RETURN                           R1 1
       17 FASTCALL1                        TOSTRING R0 ; [+3]
       18 MOVE                             R2 R0
       19 GETIMPORT                        R1 K6 [tostring]
       21 CALL                             R1 1 1
       22 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["create"]
        3 GETTABLEKS                       R2 R0 K1 ["readOnly"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["createElement"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["View"]
       12 DUPTABLE                         R4 K6 [{["tag"] = "size-full-full padding-medium bg-surface-100"}]
       13 DUPTABLE                         R5 K8 [{"Form"}]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K2 ["createElement"]
       17 GETUPVAL                         R7 2
       18 GETTABLEKS                       R7 R7 K9 ["BloxComponents"]
       20 GETTABLEKS                       R7 R7 K10 ["BloxHost"]
       22 DUPTABLE                         R8 K15 [{"template", "Size", "AutomaticSize", "staticParams"}]
       23 GETUPVAL                         R9 3
       24 SETTABLEKS                       R9 R8 K11 ["template"]
       26 GETIMPORT                        R9 K18 [UDim2.fromScale]
       28 LOADN                            R10 1
       29 LOADN                            R11 1
       30 CALL                             R9 2 1
       31 SETTABLEKS                       R9 R8 K12 ["Size"]
       33 GETIMPORT                        R9 K21 [Enum.AutomaticSize.None]
       35 SETTABLEKS                       R9 R8 K13 ["AutomaticSize"]
       37 DUPTABLE                         R9 K28 [{"labels", "components", "initialPage", "fetchPage", "savePage", "translate"}]
       38 GETUPVAL                         R10 0
       39 GETTABLEKS                       R10 R10 K22 ["labels"]
       41 SETTABLEKS                       R10 R9 K22 ["labels"]
       43 DUPTABLE                         R10 K30 [{"country"}]
       44 GETUPVAL                         R11 4
       45 SETTABLEKS                       R11 R10 K29 ["country"]
       47 SETTABLEKS                       R10 R9 K23 ["components"]
       49 SETTABLEKS                       R1 R9 K24 ["initialPage"]
       51 NEWCLOSURE                       R10 P0
       52 CAPTURE                          VAL R1
       53 SETTABLEKS                       R10 R9 K25 ["fetchPage"]
       55 DUPCLOSURE                       R10 K31 [PROTO_1]
       56 SETTABLEKS                       R10 R9 K26 ["savePage"]
       58 DUPCLOSURE                       R10 K32 [PROTO_2]
       59 SETTABLEKS                       R10 R9 K27 ["translate"]
       61 SETTABLEKS                       R9 R8 K14 ["staticParams"]
       63 CALL                             R6 2 1
       64 SETTABLEKS                       R6 R5 K7 ["Form"]
       66 CALL                             R2 3 -1
       67 RETURN                           R2 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["source"]
        3 LOADN                            R1 20
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["createElement"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["View"]
       11 DUPTABLE                         R4 K5 [{["tag"] = "size-full-full padding-medium bg-surface-100"}]
       12 DUPTABLE                         R5 K7 [{"Form"}]
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K1 ["createElement"]
       16 GETUPVAL                         R7 2
       17 GETTABLEKS                       R7 R7 K8 ["BloxComponents"]
       19 GETTABLEKS                       R7 R7 K9 ["BloxHost"]
       21 DUPTABLE                         R8 K14 [{"template", "Size", "AutomaticSize", "staticParams"}]
       22 GETUPVAL                         R9 3
       23 SETTABLEKS                       R9 R8 K10 ["template"]
       25 GETIMPORT                        R9 K17 [UDim2.fromScale]
       27 LOADN                            R10 1
       28 LOADN                            R11 1
       29 CALL                             R9 2 1
       30 SETTABLEKS                       R9 R8 K11 ["Size"]
       32 GETIMPORT                        R9 K20 [Enum.AutomaticSize.None]
       34 SETTABLEKS                       R9 R8 K12 ["AutomaticSize"]
       36 DUPTABLE                         R9 K25 [{["name"] = "Number input", ["sections"], ["actions"]}]
       37 NEWTABLE                         R10 0 1
       39 DUPTABLE                         R11 K39 [{["id"] = "NumberInput", ["type"] = "number", ["label"] = "Maximum players", ["hint"] = "Choose a value from 1 to 100", ["value"], ["minimum"] = 1, ["maximum"] = 100}]
       40 SETTABLEKS                       R0 R11 K34 ["value"]
       42 SETLIST                          R10 R11 1 [1]
       44 SETTABLEKS                       R10 R9 K23 ["sections"]
       46 DUPTABLE                         R10 K41 [{"set"}]
       47 NEWCLOSURE                       R11 P0
       48 CAPTURE                          VAL R1
       49 SETTABLEKS                       R11 R10 K40 ["set"]
       51 SETTABLEKS                       R10 R9 K24 ["actions"]
       53 SETTABLEKS                       R9 R8 K13 ["staticParams"]
       55 CALL                             R6 2 1
       56 SETTABLEKS                       R6 R5 K6 ["Form"]
       58 CALL                             R2 3 -1
       59 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K2 [{[1] = False}]
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K2 [{[1] = True}]
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Blox"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["Foundation"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["components"]
       28 GETTABLEKS                       R6 R6 K11 ["SduiForm"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K10 ["components"]
       35 GETTABLEKS                       R7 R7 K12 ["Form"]
       37 CALL                             R6 1 1
       38 GETIMPORT                        R7 K6 [require]
       40 GETTABLEKS                       R8 R0 K10 ["components"]
       42 GETTABLEKS                       R8 R8 K13 ["country"]
       44 GETTABLEKS                       R8 R8 K14 ["CountryPicker"]
       46 CALL                             R7 1 1
       47 GETIMPORT                        R8 K6 [require]
       49 GETIMPORT                        R9 K1 [script]
       51 GETTABLEKS                       R9 R9 K4 ["Parent"]
       53 GETTABLEKS                       R9 R9 K15 ["MockFormPage"]
       55 CALL                             R8 1 1
       56 DUPCLOSURE                       R9 K16 [PROTO_3]
       57 CAPTURE                          VAL R8
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R4
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R7
       62 DUPCLOSURE                       R10 K17 [PROTO_5]
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R6
       67 DUPTABLE                         R11 K21 [{["summary"] = "Interactive controls rendered from a local SDUI page response.", ["stories"]}]
       68 DUPTABLE                         R12 K25 [{"AllControls", "ReadOnly", "NumberInput"}]
       69 DUPTABLE                         R13 K29 [{["name"] = "All controls", ["story"]}]
       70 DUPCLOSURE                       R14 K30 [PROTO_6]
       71 CAPTURE                          VAL R9
       72 SETTABLEKS                       R14 R13 K28 ["story"]
       74 SETTABLEKS                       R13 R12 K22 ["AllControls"]
       76 DUPTABLE                         R13 K32 [{["name"] = "Read only", ["story"]}]
       77 DUPCLOSURE                       R14 K33 [PROTO_7]
       78 CAPTURE                          VAL R9
       79 SETTABLEKS                       R14 R13 K28 ["story"]
       81 SETTABLEKS                       R13 R12 K23 ["ReadOnly"]
       83 DUPTABLE                         R13 K35 [{["name"] = "Number input", ["story"]}]
       84 SETTABLEKS                       R10 R13 K28 ["story"]
       86 SETTABLEKS                       R13 R12 K24 ["NumberInput"]
       88 SETTABLEKS                       R12 R11 K20 ["stories"]
       90 RETURN                           R11 1
