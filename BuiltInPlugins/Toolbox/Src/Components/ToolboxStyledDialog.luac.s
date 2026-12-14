PROTO_0:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+10]
        8 GETIMPORT                        R2 K4 [string.find]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K5 ["Primary"]
       12 CALL                             R2 2 1
       13 JUMPIFNOTEQKNIL                  R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 1 0
        4 MOVE                             R3 R0
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLEKS                       R9 R7 K0 ["Style"]
       10 LOADB                            R8 0
       11 FASTCALL1                        TYPE R9 ; [+3]
       12 MOVE                             R11 R9
       13 GETIMPORT                        R10 K2 [type]
       15 CALL                             R10 1 1
       16 JUMPIFNOTEQKS                    R10 K3 ["string"] ; [+10]
       18 GETIMPORT                        R10 K5 [string.find]
       20 MOVE                             R11 R9
       21 LOADK                            R12 K6 ["Primary"]
       22 CALL                             R10 2 1
       23 JUMPIFNOTEQKNIL                  R10 ; [+2]
       25 LOADB                            R8 0 +1
       26 LOADB                            R8 1
       27 JUMPIFNOT                        R8 ; [+6]
       28 LOADK                            R8 K7 ["primary"]
       29 SETTABLE                         R8 R1 R6
       30 LOADB                            R8 1
       31 SETTABLEKS                       R8 R2 K7 ["primary"]
       33 JUMP                             ; [+2]
       34 FORGLOOP                         R3 2 ; [-27]
       36 MOVE                             R3 R0
       37 LOADNIL                          R4
       38 LOADNIL                          R5
       39 FORGPREP                         R3
       40 GETTABLE                         R8 R1 R6
       41 JUMPIFNOTEQKNIL                  R8 ; [+13]
       43 GETUPVAL                         R8 0
       44 LOADNIL                          R9
       45 LOADNIL                          R10
       46 FORGPREP                         R8
       47 GETTABLE                         R13 R2 R12
       48 JUMPIF                           R13 ; [+4]
       49 SETTABLE                         R12 R1 R6
       50 LOADB                            R13 1
       51 SETTABLE                         R13 R2 R12
       52 JUMP                             ; [+2]
       53 FORGLOOP                         R8 2 ; [-7]
       55 FORGLOOP                         R3 1 ; [-16]
       57 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 1
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 JUMPIF                           R2 ; [+2]
       13 NEWTABLE                         R2 0 0
       15 LOADNIL                          R3
       16 LOADNIL                          R4
       17 FORGPREP                         R2
       18 GETTABLEKS                       R9 R6 K0 ["Key"]
       20 JUMPIFNOTEQKNIL                  R9 ; [+2]
       22 LOADB                            R8 0 +1
       23 LOADB                            R8 1
       24 GETIMPORT                        R9 K3 [string.format]
       26 LOADK                            R10 K4 ["Dialog buttons must have keys. Missing at index : %d"]
       27 MOVE                             R11 R5
       28 CALL                             R9 2 -1
       29 FASTCALL                         ASSERT ; [+2]
       30 GETIMPORT                        R7 K6 [assert]
       32 CALL                             R7 -1 0
       33 GETTABLEKS                       R7 R6 K0 ["Key"]
       35 GETTABLE                         R8 R1 R5
       36 JUMPIFEQKNIL                     R8 ; [+35]
       38 DUPTABLE                         R9 K11 [{"uri", "text", "disabled", "onActivated"}]
       39 GETUPVAL                         R10 3
       40 GETTABLEKS                       R10 R10 K12 ["child"]
       42 GETUPVAL                         R11 4
       43 FASTCALL1                        TOSTRING R7 ; [+3]
       44 MOVE                             R13 R7
       45 GETIMPORT                        R12 K14 [tostring]
       47 CALL                             R12 1 1
       48 CALL                             R10 2 1
       49 SETTABLEKS                       R10 R9 K7 ["uri"]
       51 GETTABLEKS                       R10 R6 K15 ["Text"]
       53 SETTABLEKS                       R10 R9 K8 ["text"]
       55 GETTABLEKS                       R11 R6 K16 ["StyleModifier"]
       57 GETUPVAL                         R12 5
       58 GETTABLEKS                       R12 R12 K17 ["Disabled"]
       60 JUMPIFEQ                         R11 R12 ; [+2]
       62 LOADB                            R10 0 +1
       63 LOADB                            R10 1
       64 SETTABLEKS                       R10 R9 K9 ["disabled"]
       66 NEWCLOSURE                       R10 P0
       67 CAPTURE                          UPVAL U6
       68 CAPTURE                          VAL R7
       69 SETTABLEKS                       R10 R9 K10 ["onActivated"]
       71 SETTABLE                         R9 R0 R8
       72 FORGLOOP                         R2 2 ; [-55]
       74 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 DUPTABLE                         R0 K2 [{"uri", "onClose"}]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K3 ["child"]
        8 GETUPVAL                         R2 2
        9 LOADK                            R3 K4 ["Escape"]
       10 CALL                             R1 2 1
       11 SETTABLEKS                       R1 R0 K0 ["uri"]
       13 GETUPVAL                         R1 3
       14 SETTABLEKS                       R1 R0 K1 ["onClose"]
       16 RETURN                           R0 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["MigrateToStudioFoundation"]
        2 GETTABLEKS                       R2 R0 K1 ["Buttons"]
        4 GETTABLEKS                       R3 R0 K2 ["OnButtonPressed"]
        6 GETTABLEKS                       R4 R0 K3 ["OnClose"]
        8 JUMPIFNOT                        R1 ; [+3]
        9 GETTABLEKS                       R5 R1 K4 ["DialogUri"]
       11 JUMP                             ; [+1]
       12 LOADNIL                          R5
       13 GETUPVAL                         R6 0
       14 GETTABLEKS                       R6 R6 K5 ["useMemo"]
       16 NEWCLOSURE                       R7 P0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R2
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          VAL R5
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          VAL R3
       24 NEWTABLE                         R8 0 4
       26 MOVE                             R9 R1
       27 MOVE                             R10 R2
       28 MOVE                             R11 R3
       29 MOVE                             R12 R5
       30 SETLIST                          R8 R9 4 [1]
       32 CALL                             R6 2 1
       33 GETUPVAL                         R7 0
       34 GETTABLEKS                       R7 R7 K5 ["useMemo"]
       36 NEWCLOSURE                       R8 P1
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R4
       41 NEWTABLE                         R9 0 3
       43 MOVE                             R10 R1
       44 MOVE                             R11 R5
       45 MOVE                             R12 R4
       46 SETLIST                          R9 R10 3 [1]
       48 CALL                             R7 2 1
       49 JUMPIF                           R1 ; [+9]
       50 GETUPVAL                         R8 0
       51 GETTABLEKS                       R8 R8 K6 ["createElement"]
       53 GETUPVAL                         R9 4
       54 MOVE                             R10 R0
       55 GETTABLEKS                       R11 R0 K7 ["children"]
       57 CALL                             R8 3 -1
       58 RETURN                           R8 -1
       59 GETTABLEKS                       R8 R0 K8 ["Enabled"]
       61 JUMPIFNOTEQKB                    R8 FALSE ; [+3]
       63 LOADNIL                          R8
       64 RETURN                           R8 1
       65 GETTABLEKS                       R8 R0 K9 ["MinContentSize"]
       67 GETUPVAL                         R9 0
       68 GETTABLEKS                       R9 R9 K6 ["createElement"]
       70 GETTABLEKS                       R10 R1 K10 ["DialogComponent"]
       72 DUPTABLE                         R11 K22 [{["uri"], ["type"], ["title"] = , ["windowTitle"], ["primaryAction"], ["secondaryAction"], ["tertiaryAction"], ["escapeAction"], ["width"], ["modal"]}]
       73 SETTABLEKS                       R5 R11 K11 ["uri"]
       75 GETTABLEKS                       R13 R1 K24 ["DialogType"]
       77 ORK                              R12 R13 K23 ["Default"]
       78 SETTABLEKS                       R12 R11 K12 ["type"]
       80 GETTABLEKS                       R12 R0 K25 ["Title"]
       82 SETTABLEKS                       R12 R11 K15 ["windowTitle"]
       84 GETTABLEKS                       R12 R6 K26 ["primary"]
       86 SETTABLEKS                       R12 R11 K16 ["primaryAction"]
       88 GETTABLEKS                       R12 R6 K27 ["secondary"]
       90 SETTABLEKS                       R12 R11 K17 ["secondaryAction"]
       92 GETTABLEKS                       R12 R6 K28 ["tertiary"]
       94 SETTABLEKS                       R12 R11 K18 ["tertiaryAction"]
       96 SETTABLEKS                       R7 R11 K19 ["escapeAction"]
       98 GETTABLEKS                       R13 R8 K30 ["X"]
      100 ADDK                             R12 R13 K29 [40]
      101 SETTABLEKS                       R12 R11 K20 ["width"]
      103 GETTABLEKS                       R13 R0 K31 ["Modal"]
      105 JUMPIFEQKB                       R13 TRUE ; [+2]
      107 LOADB                            R12 0 +1
      108 LOADB                            R12 1
      109 SETTABLEKS                       R12 R11 K21 ["modal"]
      111 DUPTABLE                         R12 K33 [{"Contents"}]
      112 GETUPVAL                         R13 0
      113 GETTABLEKS                       R13 R13 K6 ["createElement"]
      115 LOADK                            R14 K34 ["Frame"]
      116 DUPTABLE                         R15 K38 [{["BackgroundTransparency"] = 1, ["Size"]}]
      117 GETIMPORT                        R16 K41 [UDim2.new]
      119 LOADN                            R17 1
      120 LOADN                            R18 0
      121 LOADN                            R19 0
      122 GETTABLEKS                       R20 R8 K42 ["Y"]
      124 CALL                             R16 4 1
      125 SETTABLEKS                       R16 R15 K37 ["Size"]
      127 GETTABLEKS                       R16 R0 K7 ["children"]
      129 CALL                             R13 3 1
      130 SETTABLEKS                       R13 R12 K32 ["Contents"]
      132 CALL                             R9 3 -1
      133 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["StudioFoundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K10 ["UI"]
       26 GETTABLEKS                       R5 R5 K11 ["StyledDialog"]
       28 GETTABLEKS                       R6 R2 K12 ["Util"]
       30 GETTABLEKS                       R6 R6 K13 ["StyleModifier"]
       32 GETTABLEKS                       R7 R4 K12 ["Util"]
       34 GETTABLEKS                       R7 R7 K14 ["StudioUri"]
       36 NEWTABLE                         R8 0 3
       38 LOADK                            R9 K15 ["secondary"]
       39 LOADK                            R10 K16 ["tertiary"]
       40 LOADK                            R11 K17 ["primary"]
       41 SETLIST                          R8 R9 3 [1]
       43 DUPCLOSURE                       R9 K18 [PROTO_0]
       44 DUPCLOSURE                       R10 K19 [PROTO_1]
       45 CAPTURE                          VAL R8
       46 DUPCLOSURE                       R11 K20 [PROTO_5]
       47 CAPTURE                          VAL R3
       48 CAPTURE                          VAL R10
       49 CAPTURE                          VAL R7
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R5
       52 RETURN                           R11 1
