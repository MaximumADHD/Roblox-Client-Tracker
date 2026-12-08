PROTO_0:
        0 DUPTABLE                         R6 K10 [{[1], ["type"] = "section", ["variant"] = "settingsDetails", ["title"], ["description"], ["descriptionLinks"], ["controlWidth"], ["children"]}]
        1 MOVE                             R8 R0
        2 LOADK                            R9 K11 ["Details"]
        3 CONCAT                           R7 R8 R9
        4 SETTABLEKS                       R7 R6 K0 ["id"]
        6 SETTABLEKS                       R1 R6 K5 ["title"]
        8 SETTABLEKS                       R2 R6 K6 ["description"]
       10 SETTABLEKS                       R3 R6 K7 ["descriptionLinks"]
       12 SETTABLEKS                       R4 R6 K8 ["controlWidth"]
       14 MOVE                             R7 R5
       15 JUMPIF                           R7 ; [+2]
       16 NEWTABLE                         R7 0 0
       18 SETTABLEKS                       R7 R6 K9 ["children"]
       20 RETURN                           R6 1

PROTO_1:
        0 NEWTABLE                         R6 0 0
        2 NEWTABLE                         R7 0 0
        4 NEWTABLE                         R8 0 0
        6 MOVE                             R9 R0
        7 LOADNIL                          R10
        8 LOADNIL                          R11
        9 FORGPREP                         R9
       10 GETTABLEKS                       R14 R13 K0 ["id"]
       12 JUMPIF                           R14 ; [+2]
       13 GETTABLEKS                       R14 R13 K1 ["value"]
       15 GETIMPORT                        R15 K4 [table.find]
       17 MOVE                             R16 R2
       18 JUMPIF                           R16 ; [+2]
       19 NEWTABLE                         R16 0 0
       21 MOVE                             R17 R14
       22 CALL                             R15 2 1
       23 JUMPIF                           R15 ; [+66]
       24 GETTABLEKS                       R15 R13 K5 ["text"]
       26 JUMPIF                           R15 ; [+4]
       27 GETTABLEKS                       R15 R13 K6 ["label"]
       29 JUMPIF                           R15 ; [+1]
       30 MOVE                             R15 R14
       31 DUPTABLE                         R18 K8 [{"id", "text", "isDisabled"}]
       32 SETTABLEKS                       R14 R18 K0 ["id"]
       34 SETTABLEKS                       R15 R18 K5 ["text"]
       36 LOADB                            R19 1
       37 GETIMPORT                        R20 K4 [table.find]
       39 MOVE                             R21 R3
       40 JUMPIF                           R21 ; [+2]
       41 NEWTABLE                         R21 0 0
       43 MOVE                             R22 R14
       44 CALL                             R20 2 1
       45 JUMPIFNOTEQKNIL                  R20 ; [+13]
       47 GETIMPORT                        R20 K4 [table.find]
       49 MOVE                             R21 R4
       50 JUMPIF                           R21 ; [+2]
       51 NEWTABLE                         R21 0 0
       53 MOVE                             R22 R14
       54 CALL                             R20 2 1
       55 JUMPIFNOTEQKNIL                  R20 ; [+2]
       57 LOADB                            R19 0 +1
       58 LOADB                            R19 1
       59 SETTABLEKS                       R19 R18 K7 ["isDisabled"]
       61 FASTCALL2                        TABLE_INSERT R6 R18 ; [+4]
       63 MOVE                             R17 R6
       64 GETIMPORT                        R16 K10 [table.insert]
       66 CALL                             R16 2 0
       67 GETIMPORT                        R16 K4 [table.find]
       69 MOVE                             R17 R1
       70 JUMPIF                           R17 ; [+2]
       71 NEWTABLE                         R17 0 0
       73 MOVE                             R18 R14
       74 CALL                             R16 2 1
       75 JUMPIFNOT                        R16 ; [+14]
       76 FASTCALL2                        TABLE_INSERT R7 R14 ; [+5]
       78 MOVE                             R17 R7
       79 MOVE                             R18 R14
       80 GETIMPORT                        R16 K10 [table.insert]
       82 CALL                             R16 2 0
       83 FASTCALL2                        TABLE_INSERT R8 R15 ; [+5]
       85 MOVE                             R17 R8
       86 MOVE                             R18 R15
       87 GETIMPORT                        R16 K10 [table.insert]
       89 CALL                             R16 2 0
       90 FORGLOOP                         R9 2 ; [-81]
       92 DUPTABLE                         R9 K14 [{"items", "selected", "summary"}]
       93 SETTABLEKS                       R6 R9 K11 ["items"]
       95 SETTABLEKS                       R7 R9 K12 ["selected"]
       97 LENGTH                           R11 R8
       98 JUMPIFNOTEQKN                    R11 K15 [0] ; [+3]
      100 ORK                              R10 R5 K16 [""]
      101 JUMP                             ; [+14]
      102 LENGTH                           R11 R8
      103 JUMPIFNOTEQKN                    R11 K17 [1] ; [+3]
      105 GETTABLEN                        R10 R8 1
      106 JUMP                             ; [+9]
      107 GETTABLEN                        R11 R8 1
      108 LOADK                            R12 K18 [" + "]
      109 LENGTH                           R15 R8
      110 SUBK                             R14 R15 K17 [1]
      111 FASTCALL1                        TOSTRING R14 ; [+2]
      112 GETIMPORT                        R13 K20 [tostring]
      114 CALL                             R13 1 1
      115 CONCAT                           R10 R11 R13
      116 SETTABLEKS                       R10 R9 K13 ["summary"]
      118 RETURN                           R9 1

PROTO_2:
        0 GETIMPORT                        R4 K2 [table.clone]
        2 MOVE                             R5 R0
        3 JUMPIF                           R5 ; [+2]
        4 NEWTABLE                         R5 0 0
        6 CALL                             R4 1 1
        7 MOVE                             R5 R1
        8 LOADNIL                          R6
        9 LOADNIL                          R7
       10 FORGPREP                         R5
       11 GETTABLEKS                       R10 R9 K3 ["id"]
       13 JUMPIFNOTEQ                      R10 R2 ; [+29]
       15 GETTABLEKS                       R10 R9 K4 ["isDisabled"]
       17 JUMPIF                           R10 ; [+25]
       18 GETIMPORT                        R10 K6 [table.find]
       20 MOVE                             R11 R4
       21 MOVE                             R12 R2
       22 CALL                             R10 2 1
       23 JUMPIFNOT                        R3 ; [+10]
       24 JUMPIFNOTEQKNIL                  R10 ; [+9]
       26 FASTCALL2                        TABLE_INSERT R4 R2 ; [+5]
       28 MOVE                             R12 R4
       29 MOVE                             R13 R2
       30 GETIMPORT                        R11 K8 [table.insert]
       32 CALL                             R11 2 0
       33 RETURN                           R4 1
       34 JUMPIF                           R3 ; [+10]
       35 JUMPIFEQKNIL                     R10 ; [+9]
       37 GETIMPORT                        R11 K10 [table.remove]
       39 MOVE                             R12 R4
       40 MOVE                             R13 R10
       41 CALL                             R11 2 0
       42 RETURN                           R4 1
       43 FORGLOOP                         R5 2 ; [-33]
       45 RETURN                           R4 1

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["type"]
        8 JUMPIFNOTEQKS                    R8 K1 ["tab"] ; [+67]
       10 GETTABLEKS                       R8 R7 K2 ["when"]
       12 JUMPIFEQKB                       R8 FALSE ; [+63]
       14 GETTABLEKS                       R8 R7 K3 ["title"]
       16 JUMPIF                           R8 ; [+2]
       17 GETTABLEKS                       R8 R7 K4 ["id"]
       19 JUMPIFNOTEQKS                    R1 K5 ["steps"] ; [+13]
       21 GETTABLEKS                       R10 R7 K6 ["complete"]
       23 JUMPIFNOTEQKB                    R10 TRUE ; [+3]
       25 DUPTABLE                         R9 K8 [{["kind"] = "complete"}]
       26 JUMP                             ; [+7]
       27 DUPTABLE                         R9 K11 [{["kind"] = "number", ["value"]}]
       28 LENGTH                           R11 R2
       29 ADDK                             R10 R11 K12 [1]
       30 SETTABLEKS                       R10 R9 K10 ["value"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R9
       34 DUPTABLE                         R12 K18 [{"id", "text", "canContinue", "marker", "prefixComplete", "prefixNumber"}]
       35 GETTABLEKS                       R13 R7 K4 ["id"]
       37 SETTABLEKS                       R13 R12 K4 ["id"]
       39 SETTABLEKS                       R8 R12 K13 ["text"]
       41 GETTABLEKS                       R13 R7 K14 ["canContinue"]
       43 SETTABLEKS                       R13 R12 K14 ["canContinue"]
       45 SETTABLEKS                       R9 R12 K15 ["marker"]
       47 LOADB                            R13 0
       48 JUMPIFEQKNIL                     R9 ; [+7]
       50 GETTABLEKS                       R14 R9 K7 ["kind"]
       52 JUMPIFEQKS                       R14 K6 ["complete"] ; [+2]
       54 LOADB                            R13 0 +1
       55 LOADB                            R13 1
       56 SETTABLEKS                       R13 R12 K16 ["prefixComplete"]
       58 JUMPIFNOTEQKS                    R1 K5 ["steps"] ; [+8]
       60 GETTABLEKS                       R14 R7 K6 ["complete"]
       62 JUMPIFEQKB                       R14 TRUE ; [+4]
       64 LENGTH                           R14 R2
       65 ADDK                             R13 R14 K12 [1]
       66 JUMP                             ; [+1]
       67 LOADNIL                          R13
       68 SETTABLEKS                       R13 R12 K17 ["prefixNumber"]
       70 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       72 MOVE                             R11 R2
       73 GETIMPORT                        R10 K21 [table.insert]
       75 CALL                             R10 2 0
       76 FORGLOOP                         R3 2 ; [-71]
       78 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["tabIndex"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 NEWTABLE                         R3 0 0
        8 MOVE                             R4 R0
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 GETIMPORT                        R9 K3 [table.clone]
       14 MOVE                             R10 R8
       15 CALL                             R9 1 1
       16 LOADB                            R10 0
       17 JUMPIFNOTLT                      R2 R7 ; [+7]
       19 GETTABLEKS                       R11 R8 K4 ["marker"]
       21 JUMPIFNOTEQKNIL                  R11 ; [+2]
       23 LOADB                            R10 0 +1
       24 LOADB                            R10 1
       25 SETTABLEKS                       R10 R9 K5 ["isDisabled"]
       27 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       29 MOVE                             R11 R3
       30 MOVE                             R12 R9
       31 GETIMPORT                        R10 K7 [table.insert]
       33 CALL                             R10 2 0
       34 FORGLOOP                         R4 2 ; [-23]
       36 RETURN                           R3 1

PROTO_5:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["id"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+8]
        8 GETTABLEKS                       R8 R6 K1 ["isDisabled"]
       10 JUMPIFEQKB                       R8 TRUE ; [+2]
       12 LOADB                            R7 0 +1
       13 LOADB                            R7 1
       14 RETURN                           R7 1
       15 FORGLOOP                         R2 2 ; [-12]
       17 LOADB                            R2 1
       18 RETURN                           R2 1

PROTO_6:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["id"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+2]
        8 RETURN                           R1 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 GETTABLEN                        R3 R0 1
       12 JUMPIFNOT                        R3 ; [+4]
       13 GETTABLEN                        R2 R0 1
       14 GETTABLEKS                       R2 R2 K0 ["id"]
       16 RETURN                           R2 1
       17 LOADNIL                          R2
       18 RETURN                           R2 1

PROTO_7:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["id"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+2]
        8 RETURN                           R5 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 LOADN                            R2 0
       12 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["tabIndex"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 LOADB                            R3 0
        7 LOADN                            R4 0
        8 JUMPIFNOTLT                      R4 R2 ; [+8]
       10 GETTABLE                         R4 R0 R2
       11 GETTABLEKS                       R4 R4 K1 ["canContinue"]
       13 JUMPIFNOTEQKB                    R4 FALSE ; [+2]
       15 LOADB                            R3 0 +1
       16 LOADB                            R3 1
       17 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["tabIndex"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 CALL                             R4 2 1
        6 ADD                              R3 R4 R2
        7 GETTABLE                         R5 R0 R3
        8 JUMPIFNOT                        R5 ; [+4]
        9 GETTABLE                         R4 R0 R3
       10 GETTABLEKS                       R4 R4 K1 ["id"]
       12 RETURN                           R4 1
       13 LOADNIL                          R4
       14 RETURN                           R4 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+8]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["use"]
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 2
        7 GETUPVAL                         R4 3
        8 CALL                             R1 3 1
        9 JUMP                             ; [+8]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K0 ["use"]
       13 MOVE                             R2 R0
       14 GETUPVAL                         R4 2
       15 GETUPVAL                         R5 3
       16 GETTABLE                         R3 R4 R5
       17 CALL                             R1 2 1
       18 GETUPVAL                         R2 4
       19 JUMPIFNOT                        R2 ; [+11]
       20 FASTCALL1                        TYPE R1 ; [+3]
       21 MOVE                             R3 R1
       22 GETIMPORT                        R2 K2 [type]
       24 CALL                             R2 1 1
       25 JUMPIFNOTEQKS                    R2 K3 ["function"] ; [+5]
       27 MOVE                             R2 R1
       28 MOVE                             R3 R0
       29 CALL                             R2 1 1
       30 MOVE                             R1 R2
       31 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["memo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U3
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isStore"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 MOVE                             R2 R1
        6 JUMPIF                           R2 ; [+9]
        7 FASTCALL1                        TYPE R0 ; [+3]
        8 MOVE                             R4 R0
        9 GETIMPORT                        R3 K2 [type]
       11 CALL                             R3 1 1
       12 JUMPIFEQKS                       R3 K3 ["function"] ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K4 ["peek"]
       19 MOVE                             R4 R0
       20 CALL                             R3 1 1
       21 NEWTABLE                         R4 1 0
       23 FASTCALL1                        TYPE R3 ; [+3]
       24 MOVE                             R6 R3
       25 GETIMPORT                        R5 K2 [type]
       27 CALL                             R5 1 1
       28 JUMPIFEQKS                       R5 K5 ["table"] ; [+2]
       30 RETURN                           R4 1
       31 NEWCLOSURE                       R5 P0
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R1
       36 MOVE                             R6 R3
       37 LOADNIL                          R7
       38 LOADNIL                          R8
       39 FORGPREP                         R6
       40 JUMPIFEQKS                       R9 K6 ["children"] ; [+17]
       42 GETUPVAL                         R12 1
       43 GETTABLE                         R11 R12 R9
       44 JUMPIFNOT                        R11 ; [+2]
       45 SETTABLE                         R10 R4 R9
       46 JUMP                             ; [+11]
       47 GETUPVAL                         R11 0
       48 GETTABLEKS                       R11 R11 K7 ["memo"]
       50 NEWCLOSURE                       R12 P1
       51 CAPTURE                          VAL R2
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          VAL R0
       54 CAPTURE                          VAL R9
       55 CAPTURE                          VAL R1
       56 CALL                             R11 1 1
       57 SETTABLE                         R11 R4 R9
       58 FORGLOOP                         R6 2 ; [-19]
       60 GETTABLEKS                       R6 R4 K8 ["image"]
       62 JUMPIFNOTEQKNIL                  R6 ; [+14]
       64 GETUPVAL                         R6 0
       65 GETTABLEKS                       R6 R6 K7 ["memo"]
       67 LOADK                            R8 K8 ["image"]
       68 NEWCLOSURE                       R7 P1
       69 CAPTURE                          VAL R2
       70 CAPTURE                          UPVAL U0
       71 CAPTURE                          VAL R0
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R1
       74 CALL                             R6 1 1
       75 SETTABLEKS                       R6 R4 K8 ["image"]
       77 RETURN                           R4 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["action"]
        3 JUMPIFEQKNIL                     R0 ; [+10]
        5 GETUPVAL                         R0 1
        6 JUMPIFEQKNIL                     R0 ; [+7]
        8 GETUPVAL                         R0 1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["action"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 0
       15 GETTABLEKS                       R0 R0 K1 ["url"]
       17 JUMPIFEQKNIL                     R0 ; [+6]
       19 GETUPVAL                         R0 2
       20 GETUPVAL                         R1 0
       21 GETTABLEKS                       R1 R1 K1 ["url"]
       23 CALL                             R0 1 0
       24 RETURN                           R0 0

PROTO_14:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R3
        3 RETURN                           R3 1
        4 NEWTABLE                         R3 0 0
        6 MOVE                             R4 R0
        7 LOADNIL                          R5
        8 LOADNIL                          R6
        9 FORGPREP                         R4
       10 DUPTABLE                         R9 K3 [{"text", "isExternal", "onActivated"}]
       11 GETTABLEKS                       R10 R8 K0 ["text"]
       13 SETTABLEKS                       R10 R9 K0 ["text"]
       15 GETTABLEKS                       R10 R8 K1 ["isExternal"]
       17 SETTABLEKS                       R10 R9 K1 ["isExternal"]
       19 NEWCLOSURE                       R10 P0
       20 CAPTURE                          VAL R8
       21 CAPTURE                          VAL R2
       22 CAPTURE                          VAL R1
       23 SETTABLEKS                       R10 R9 K2 ["onActivated"]
       25 SETTABLE                         R9 R3 R7
       26 FORGLOOP                         R4 2 ; [-17]
       28 RETURN                           R3 1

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
       14 DUPTABLE                         R2 K12 [{["onValueChanged"] = True, ["onActivated"] = True, ["onAction"] = True}]
       15 NEWTABLE                         R3 16 0
       17 DUPCLOSURE                       R4 K13 [PROTO_0]
       18 SETTABLEKS                       R4 R3 K14 ["settingsDetails"]
       20 DUPCLOSURE                       R4 K15 [PROTO_1]
       21 SETTABLEKS                       R4 R3 K16 ["multiSelection"]
       23 DUPCLOSURE                       R4 K17 [PROTO_2]
       24 SETTABLEKS                       R4 R3 K18 ["toggleSelection"]
       26 DUPCLOSURE                       R4 K19 [PROTO_3]
       27 SETTABLEKS                       R4 R3 K20 ["tabs"]
       29 DUPCLOSURE                       R4 K21 [PROTO_4]
       30 CAPTURE                          VAL R3
       31 SETTABLEKS                       R4 R3 K22 ["stepTabs"]
       33 DUPCLOSURE                       R4 K23 [PROTO_5]
       34 SETTABLEKS                       R4 R3 K24 ["isTabDisabled"]
       36 DUPCLOSURE                       R4 K25 [PROTO_6]
       37 SETTABLEKS                       R4 R3 K26 ["activeTabId"]
       39 DUPCLOSURE                       R4 K27 [PROTO_7]
       40 SETTABLEKS                       R4 R3 K28 ["tabIndex"]
       42 DUPCLOSURE                       R4 K29 [PROTO_8]
       43 CAPTURE                          VAL R3
       44 SETTABLEKS                       R4 R3 K30 ["canContinue"]
       46 DUPCLOSURE                       R4 K31 [PROTO_9]
       47 CAPTURE                          VAL R3
       48 SETTABLEKS                       R4 R3 K32 ["adjacentTabId"]
       50 DUPCLOSURE                       R4 K33 [PROTO_12]
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R2
       53 SETTABLEKS                       R4 R3 K34 ["live"]
       55 DUPCLOSURE                       R4 K35 [PROTO_14]
       56 SETTABLEKS                       R4 R3 K36 ["links"]
       58 RETURN                           R3 1
