PROTO_0:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["countryCode"]
        6 JUMPIFNOTEQ                      R7 R1 ; [+4]
        8 GETTABLEKS                       R7 R6 K1 ["countryName"]
       10 RETURN                           R7 1
       11 FORGLOOP                         R2 2 ; [-8]
       13 RETURN                           R1 1

PROTO_1:
        0 MOVE                             R3 R1
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 JUMPIFNOTEQ                      R6 R2 ; [+16]
        6 MOVE                             R9 R0
        7 LOADNIL                          R10
        8 LOADNIL                          R11
        9 FORGPREP                         R9
       10 GETTABLEKS                       R14 R13 K0 ["countryCode"]
       12 JUMPIFNOTEQ                      R14 R7 ; [+4]
       14 GETTABLEKS                       R8 R13 K1 ["countryName"]
       16 RETURN                           R8 1
       17 FORGLOOP                         R9 2 ; [-8]
       19 MOVE                             R8 R7
       20 RETURN                           R8 1
       21 FORGLOOP                         R3 2 ; [-18]
       23 LOADK                            R3 K2 [""]
       24 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["countryOptionsWithAll"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["countries"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 1
       10 MOVE                             R4 R0
       11 GETUPVAL                         R5 2
       12 GETTABLEKS                       R5 R5 K2 ["allRegions"]
       14 CALL                             R3 2 -1
       15 CALL                             R1 -1 -1
       16 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["allowedCountries"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["value"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 1
       10 MOVE                             R4 R0
       11 GETUPVAL                         R5 2
       12 GETTABLEKS                       R5 R5 K2 ["countries"]
       14 CALL                             R3 2 -1
       15 CALL                             R1 -1 -1
       16 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["checkedRegions"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 GETUPVAL                         R3 2
        7 MOVE                             R4 R0
        8 GETUPVAL                         R5 3
        9 GETTABLEKS                       R5 R5 K1 ["countries"]
       11 CALL                             R3 2 -1
       12 CALL                             R1 -1 -1
       13 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 LENGTH                           R1 R2
        4 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["countries"]
        5 CALL                             R2 2 1
        6 LENGTH                           R1 R2
        7 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 LOADN                            R3 0
        4 JUMPIFNOTLT                      R3 R2 ; [+35]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K0 ["countries"]
       11 CALL                             R2 2 1
       12 GETUPVAL                         R3 3
       13 MOVE                             R4 R0
       14 CALL                             R3 1 1
       15 MOVE                             R4 R3
       16 LOADNIL                          R5
       17 LOADNIL                          R6
       18 FORGPREP                         R4
       19 JUMPIFNOTEQKN                    R7 K1 [1] ; [+16]
       21 MOVE                             R9 R2
       22 LOADNIL                          R10
       23 LOADNIL                          R11
       24 FORGPREP                         R9
       25 GETTABLEKS                       R14 R13 K2 ["countryCode"]
       27 JUMPIFNOTEQ                      R14 R8 ; [+4]
       29 GETTABLEKS                       R1 R13 K3 ["countryName"]
       31 RETURN                           R1 1
       32 FORGLOOP                         R9 2 ; [-8]
       34 MOVE                             R1 R8
       35 RETURN                           R1 1
       36 FORGLOOP                         R4 2 ; [-18]
       38 LOADK                            R1 K4 [""]
       39 RETURN                           R1 1
       40 LOADK                            R1 K4 [""]
       41 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 LOADN                            R3 1
        4 JUMPIFNOTLT                      R3 R2 ; [+35]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K0 ["countries"]
       11 CALL                             R2 2 1
       12 GETUPVAL                         R3 3
       13 MOVE                             R4 R0
       14 CALL                             R3 1 1
       15 MOVE                             R4 R3
       16 LOADNIL                          R5
       17 LOADNIL                          R6
       18 FORGPREP                         R4
       19 JUMPIFNOTEQKN                    R7 K1 [2] ; [+16]
       21 MOVE                             R9 R2
       22 LOADNIL                          R10
       23 LOADNIL                          R11
       24 FORGPREP                         R9
       25 GETTABLEKS                       R14 R13 K2 ["countryCode"]
       27 JUMPIFNOTEQ                      R14 R8 ; [+4]
       29 GETTABLEKS                       R1 R13 K3 ["countryName"]
       31 RETURN                           R1 1
       32 FORGLOOP                         R9 2 ; [-8]
       34 MOVE                             R1 R8
       35 RETURN                           R1 1
       36 FORGLOOP                         R4 2 ; [-18]
       38 LOADK                            R1 K4 [""]
       39 RETURN                           R1 1
       40 LOADK                            R1 K4 [""]
       41 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 LOADN                            R3 0
        4 JUMPIFLT                         R3 R2 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 RETURN                           R1 1

PROTO_10:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K3 ["regionsTwo"]
        7 CALL                             R2 2 1
        8 LOADK                            R3 K4 ["{firstCountry}"]
        9 GETUPVAL                         R4 2
       10 MOVE                             R5 R0
       11 CALL                             R4 1 -1
       12 CALL                             R1 -1 1
       13 GETUPVAL                         R2 3
       14 MOVE                             R3 R0
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 4
       17 MOVE                             R4 R0
       18 CALL                             R3 1 1
       19 GETUPVAL                         R5 5
       20 MOVE                             R6 R0
       21 CALL                             R5 1 1
       22 JUMPIF                           R5 ; [+2]
       23 LOADK                            R4 K5 [""]
       24 RETURN                           R4 1
       25 JUMPIFNOTEQKN                    R3 K6 [0] ; [+8]
       27 GETUPVAL                         R4 0
       28 MOVE                             R5 R0
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R6 R6 K7 ["regionsNone"]
       32 CALL                             R4 2 1
       33 RETURN                           R4 1
       34 GETUPVAL                         R5 6
       35 MOVE                             R6 R0
       36 CALL                             R5 1 1
       37 JUMPIFNOTEQ                      R3 R5 ; [+8]
       39 GETUPVAL                         R4 0
       40 MOVE                             R5 R0
       41 GETUPVAL                         R6 1
       42 GETTABLEKS                       R6 R6 K8 ["regionsAll"]
       44 CALL                             R4 2 1
       45 RETURN                           R4 1
       46 JUMPIFNOTEQKN                    R3 K9 [1] ; [+5]
       48 GETUPVAL                         R4 2
       49 MOVE                             R5 R0
       50 CALL                             R4 1 1
       51 RETURN                           R4 1
       52 JUMPIFNOTEQKN                    R3 K10 [2] ; [+8]
       54 GETIMPORT                        R4 K2 [string.gsub]
       56 MOVE                             R5 R1
       57 LOADK                            R6 K11 ["{secondCountry}"]
       58 MOVE                             R7 R2
       59 CALL                             R4 3 1
       60 RETURN                           R4 1
       61 GETIMPORT                        R4 K2 [string.gsub]
       63 GETIMPORT                        R5 K2 [string.gsub]
       65 GETUPVAL                         R6 0
       66 MOVE                             R7 R0
       67 GETUPVAL                         R8 1
       68 GETTABLEKS                       R8 R8 K12 ["regionsMany"]
       70 CALL                             R6 2 1
       71 LOADK                            R7 K13 ["{countryName}"]
       72 GETIMPORT                        R8 K2 [string.gsub]
       74 MOVE                             R9 R1
       75 LOADK                            R10 K11 ["{secondCountry}"]
       76 MOVE                             R11 R2
       77 CALL                             R8 3 1
       78 CALL                             R5 3 1
       79 LOADK                            R6 K14 ["{numCountries}"]
       80 SUBK                             R8 R3 K10 [2]
       81 FASTCALL1                        TOSTRING R8 ; [+2]
       82 GETIMPORT                        R7 K16 [tostring]
       84 CALL                             R7 1 1
       85 CALL                             R4 3 1
       86 RETURN                           R4 1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["onValueChanged"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["restrictedAfterToggle"]
        6 GETUPVAL                         R4 2
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K2 ["value"]
       10 CALL                             R4 1 1
       11 GETUPVAL                         R5 2
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K3 ["countries"]
       15 CALL                             R5 1 1
       16 MOVE                             R6 R0
       17 MOVE                             R7 R1
       18 CALL                             R3 4 -1
       19 CALL                             R2 -1 0
       20 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onValueChanged"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["allCountryCodes"]
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["countries"]
       10 CALL                             R2 1 -1
       11 CALL                             R1 -1 -1
       12 CALL                             R0 -1 0
       13 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["isDisabled"]
        5 CALL                             R1 2 1
        6 JUMPIF                           R1 ; [+4]
        7 GETUPVAL                         R2 2
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 NOT                              R1 R2
       11 RETURN                           R1 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+7]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 JUMPIFEQKN                       R2 K0 [0] ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_16:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K5 [{[1] = "EmptyWarning", ["Text"], ["tag"] = "auto-y size-full-0 text-body-small text-wrap text-align-x-left content-alert"}]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K6 ["emptyText"]
        8 SETTABLEKS                       R6 R5 K2 ["Text"]
       10 MOVE                             R6 R0
       11 MOVE                             R7 R1
       12 GETUPVAL                         R8 3
       13 MOVE                             R9 R2
       14 GETUPVAL                         R10 4
       15 LOADB                            R11 0
       16 CALL                             R3 8 0
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          VAL R2
       19 LOADNIL                          R4
       20 RETURN                           R3 2

PROTO_17:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 DUPTABLE                         R7 K13 [{[1], ["label"], ["accessibilityLabel"], ["summary"], ["items"], ["selected"], ["size"] = "XSmall", ["searchPlaceholder"], ["isDisabled"], ["overlayTarget"], ["onItemToggled"], ["onSelectionCleared"]}]
        3 GETIMPORT                        R8 K16 [UDim.new]
        5 LOADN                            R9 1
        6 LOADN                            R10 0
        7 CALL                             R8 2 1
        8 SETTABLEKS                       R8 R7 K0 ["width"]
       10 GETUPVAL                         R8 2
       11 GETTABLEKS                       R8 R8 K1 ["label"]
       13 SETTABLEKS                       R8 R7 K1 ["label"]
       15 GETUPVAL                         R8 2
       16 GETTABLEKS                       R8 R8 K2 ["accessibilityLabel"]
       18 SETTABLEKS                       R8 R7 K2 ["accessibilityLabel"]
       20 GETUPVAL                         R8 3
       21 SETTABLEKS                       R8 R7 K3 ["summary"]
       23 GETUPVAL                         R8 4
       24 SETTABLEKS                       R8 R7 K4 ["items"]
       26 GETUPVAL                         R8 5
       27 SETTABLEKS                       R8 R7 K5 ["selected"]
       29 GETUPVAL                         R8 2
       30 GETTABLEKS                       R8 R8 K8 ["searchPlaceholder"]
       32 SETTABLEKS                       R8 R7 K8 ["searchPlaceholder"]
       34 GETUPVAL                         R8 6
       35 NEWCLOSURE                       R9 P0
       36 CAPTURE                          UPVAL U7
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          UPVAL U8
       39 CALL                             R8 1 1
       40 SETTABLEKS                       R8 R7 K9 ["isDisabled"]
       42 GETUPVAL                         R8 2
       43 GETTABLEKS                       R8 R8 K10 ["overlayTarget"]
       45 SETTABLEKS                       R8 R7 K10 ["overlayTarget"]
       47 GETUPVAL                         R8 9
       48 SETTABLEKS                       R8 R7 K11 ["onItemToggled"]
       50 GETUPVAL                         R8 10
       51 SETTABLEKS                       R8 R7 K12 ["onSelectionCleared"]
       53 MOVE                             R8 R0
       54 MOVE                             R9 R1
       55 MOVE                             R10 R2
       56 MOVE                             R11 R3
       57 MOVE                             R12 R4
       58 LOADB                            R13 0
       59 CALL                             R5 8 0
       60 GETUPVAL                         R5 11
       61 DUPTABLE                         R6 K21 [{"when", "thenFn", "parent", "childOrder"}]
       62 GETUPVAL                         R7 6
       63 NEWCLOSURE                       R8 P1
       64 CAPTURE                          UPVAL U8
       65 CAPTURE                          UPVAL U12
       66 CALL                             R7 1 1
       67 SETTABLEKS                       R7 R6 K17 ["when"]
       69 NEWCLOSURE                       R7 P2
       70 CAPTURE                          UPVAL U0
       71 CAPTURE                          UPVAL U13
       72 CAPTURE                          UPVAL U2
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R4
       75 SETTABLEKS                       R7 R6 K18 ["thenFn"]
       77 SETTABLEKS                       R0 R6 K19 ["parent"]
       79 ADDK                             R7 R1 K22 [1]
       80 SETTABLEKS                       R7 R6 K20 ["childOrder"]
       82 MOVE                             R7 R2
       83 MOVE                             R8 R3
       84 MOVE                             R9 R4
       85 CALL                             R5 4 0
       86 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R6 0
        1 NEWCLOSURE                       R7 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CALL                             R6 1 1
        6 GETUPVAL                         R7 0
        7 NEWCLOSURE                       R8 P1
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R0
       11 CALL                             R7 1 1
       12 GETUPVAL                         R8 0
       13 NEWCLOSURE                       R9 P2
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          VAL R7
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          VAL R0
       18 CALL                             R8 1 1
       19 GETUPVAL                         R9 0
       20 NEWCLOSURE                       R10 P3
       21 CAPTURE                          VAL R7
       22 CALL                             R9 1 1
       23 GETUPVAL                         R10 0
       24 NEWCLOSURE                       R11 P4
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          VAL R0
       27 CALL                             R10 1 1
       28 GETUPVAL                         R11 0
       29 NEWCLOSURE                       R12 P5
       30 CAPTURE                          VAL R9
       31 CAPTURE                          UPVAL U2
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R7
       34 CALL                             R11 1 1
       35 GETUPVAL                         R12 0
       36 NEWCLOSURE                       R13 P6
       37 CAPTURE                          VAL R9
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R0
       40 CAPTURE                          VAL R7
       41 CALL                             R12 1 1
       42 GETUPVAL                         R13 0
       43 NEWCLOSURE                       R14 P7
       44 CAPTURE                          VAL R10
       45 CALL                             R13 1 1
       46 GETUPVAL                         R14 0
       47 NEWCLOSURE                       R15 P8
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R11
       51 CAPTURE                          VAL R12
       52 CAPTURE                          VAL R9
       53 CAPTURE                          VAL R13
       54 CAPTURE                          VAL R10
       55 CALL                             R14 1 1
       56 NEWCLOSURE                       R15 P9
       57 CAPTURE                          VAL R0
       58 CAPTURE                          UPVAL U1
       59 CAPTURE                          UPVAL U3
       60 NEWCLOSURE                       R16 P10
       61 CAPTURE                          VAL R0
       62 CAPTURE                          UPVAL U1
       63 CAPTURE                          UPVAL U3
       64 GETUPVAL                         R17 4
       65 GETUPVAL                         R18 5
       66 DUPTABLE                         R19 K6 [{[1] = "CountryPicker", ["tag"] = "col gap-small size-full-0 max-width-[300px] auto-y", ["sizeConstraint"], ["children"]}]
       67 DUPTABLE                         R20 K8 [{"MaxSize"}]
       68 GETIMPORT                        R21 K11 [Vector2.new]
       70 LOADN                            R22 300
       71 LOADN                            R23 3000
       72 CALL                             R21 2 1
       73 SETTABLEKS                       R21 R20 K7 ["MaxSize"]
       75 SETTABLEKS                       R20 R19 K4 ["sizeConstraint"]
       77 NEWCLOSURE                       R20 P11
       78 CAPTURE                          UPVAL U4
       79 CAPTURE                          UPVAL U6
       80 CAPTURE                          VAL R0
       81 CAPTURE                          VAL R14
       82 CAPTURE                          VAL R6
       83 CAPTURE                          VAL R8
       84 CAPTURE                          UPVAL U0
       85 CAPTURE                          UPVAL U2
       86 CAPTURE                          VAL R13
       87 CAPTURE                          VAL R15
       88 CAPTURE                          VAL R16
       89 CAPTURE                          UPVAL U7
       90 CAPTURE                          VAL R9
       91 CAPTURE                          UPVAL U8
       92 SETTABLEKS                       R20 R19 K5 ["children"]
       94 MOVE                             R20 R1
       95 MOVE                             R21 R2
       96 MOVE                             R22 R3
       97 MOVE                             R23 R4
       98 MOVE                             R24 R5
       99 LOADB                            R25 0
      100 CALL                             R17 8 0
      101 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["BloxAdapter"]
        9 GETIMPORT                        R2 K6 [require]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 GETTABLEKS                       R3 R2 K7 ["runtime"]
       15 GETTABLEKS                       R4 R3 K8 ["component"]
       17 GETTABLEKS                       R5 R3 K9 ["mountComponent"]
       19 GETTABLEKS                       R6 R3 K10 ["runIf"]
       21 GETTABLEKS                       R7 R2 K11 ["use"]
       23 GETTABLEKS                       R8 R2 K12 ["memo"]
       25 GETTABLEKS                       R9 R2 K13 ["peek"]
       27 GETIMPORT                        R10 K6 [require]
       29 GETTABLEKS                       R11 R0 K14 ["components"]
       31 GETTABLEKS                       R11 R11 K15 ["Registry"]
       33 CALL                             R10 1 1
       34 GETTABLEKS                       R11 R10 K16 ["MultiSelect"]
       36 GETTABLEKS                       R12 R10 K17 ["Text"]
       38 GETTABLEKS                       R13 R10 K18 ["View"]
       40 GETIMPORT                        R14 K6 [require]
       42 GETIMPORT                        R15 K1 [script]
       44 GETTABLEKS                       R15 R15 K19 ["Parent"]
       46 GETTABLEKS                       R15 R15 K20 ["helper"]
       48 CALL                             R14 1 1
       49 DUPCLOSURE                       R15 K21 [PROTO_0]
       50 DUPCLOSURE                       R16 K22 [PROTO_1]
       51 MOVE                             R17 R4
       52 DUPCLOSURE                       R18 K23 [PROTO_18]
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R14
       55 CAPTURE                          VAL R7
       56 CAPTURE                          VAL R9
       57 CAPTURE                          VAL R5
       58 CAPTURE                          VAL R13
       59 CAPTURE                          VAL R11
       60 CAPTURE                          VAL R6
       61 CAPTURE                          VAL R12
       62 DUPTABLE                         R19 K26 [{["tier"] = 1}]
       63 CALL                             R17 2 1
       64 RETURN                           R17 1
