PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["title"]
        2 JUMPIFNOT                        R2 ; [+3]
        3 GETTABLEKS                       R2 R0 K0 ["title"]
        5 RETURN                           R2 1
        6 GETTABLEKS                       R2 R0 K1 ["titleKey"]
        8 JUMPIF                           R2 ; [+2]
        9 GETTABLEKS                       R2 R0 K2 ["key"]
       11 MOVE                             R3 R1
       12 LOADK                            R4 K3 ["Row%*%*"]
       13 GETIMPORT                        R6 K6 [string.upper]
       15 LOADN                            R9 1
       16 LOADN                            R10 1
       17 FASTCALL3                        STRING_SUB R2 R9 R10
       19 MOVE                             R8 R2
       20 GETIMPORT                        R7 K8 [string.sub]
       22 CALL                             R7 3 1
       23 CALL                             R6 1 1
       24 FASTCALL2K                       STRING_SUB R2 K9 ; [+5]
       26 MOVE                             R8 R2
       27 LOADK                            R9 K9 [2]
       28 GETIMPORT                        R7 K8 [string.sub]
       30 CALL                             R7 2 1
       31 NAMECALL                         R4 R4 K10 ["format"]
       33 CALL                             R4 3 1
       34 CALL                             R3 1 -1
       35 RETURN                           R3 -1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.concat]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K3 ["allScopes"]
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 LOADK                            R3 K4 [" · "]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_2:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETIMPORT                        R5 K5 [string.match]
        4 MOVE                             R6 R2
        5 LOADK                            R7 K6 ["^%s*(.-)%s*$"]
        6 CALL                             R5 2 1
        7 ORK                              R4 R5 K3 [""]
        8 CALL                             R3 1 1
        9 JUMPIFNOTEQKS                    R3 K3 [""] ; [+3]
       11 LOADB                            R4 1
       12 RETURN                           R4 1
       13 LOADB                            R4 1
       14 GETIMPORT                        R5 K8 [string.find]
       16 GETIMPORT                        R6 K2 [string.lower]
       18 GETUPVAL                         R7 0
       19 MOVE                             R8 R0
       20 MOVE                             R9 R1
       21 CALL                             R7 2 -1
       22 CALL                             R6 -1 1
       23 MOVE                             R7 R3
       24 LOADN                            R8 1
       25 LOADB                            R9 1
       26 CALL                             R5 4 1
       27 JUMPIFNOTEQKNIL                  R5 ; [+36]
       29 LOADB                            R4 1
       30 GETIMPORT                        R5 K8 [string.find]
       32 GETIMPORT                        R6 K2 [string.lower]
       34 GETUPVAL                         R7 1
       35 MOVE                             R8 R0
       36 CALL                             R7 1 -1
       37 CALL                             R6 -1 1
       38 MOVE                             R7 R3
       39 LOADN                            R8 1
       40 LOADB                            R9 1
       41 CALL                             R5 4 1
       42 JUMPIFNOTEQKNIL                  R5 ; [+21]
       44 LOADB                            R4 0
       45 GETTABLEKS                       R5 R0 K9 ["description"]
       47 JUMPIFEQKNIL                     R5 ; [+16]
       49 GETIMPORT                        R5 K8 [string.find]
       51 GETIMPORT                        R6 K2 [string.lower]
       53 GETTABLEKS                       R7 R0 K9 ["description"]
       55 CALL                             R6 1 1
       56 MOVE                             R7 R3
       57 LOADN                            R8 1
       58 LOADB                            R9 1
       59 CALL                             R5 4 1
       60 JUMPIFNOTEQKNIL                  R5 ; [+2]
       62 LOADB                            R4 0 +1
       63 LOADB                            R4 1
       64 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 DUPTABLE                         R4 K4 [{[1] = "auto-y align-x-center align-y-center", ["Size"], ["LayoutOrder"]}]
        3 GETIMPORT                        R5 K7 [UDim2.fromOffset]
        5 LOADN                            R6 48
        6 LOADN                            R7 0
        7 CALL                             R5 2 1
        8 SETTABLEKS                       R5 R4 K2 ["Size"]
       10 SETTABLEKS                       R1 R4 K3 ["LayoutOrder"]
       12 DUPTABLE                         R5 K9 [{"Child"}]
       13 SETTABLEKS                       R0 R5 K8 ["Child"]
       15 CALL                             R2 3 -1
       16 RETURN                           R2 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["item"]
        2 GETTABLEKS                       R2 R0 K1 ["getText"]
        4 GETUPVAL                         R3 0
        5 GETUPVAL                         R4 1
        6 DUPTABLE                         R5 K6 [{["tag"] = "col grow gap-xxsmall size-0-0 auto-y", ["LayoutOrder"] = 1}]
        7 DUPTABLE                         R6 K10 [{"TitleRow", "Description", "Metadata"}]
        8 GETUPVAL                         R7 0
        9 GETUPVAL                         R8 1
       10 DUPTABLE                         R9 K12 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"] = 1}]
       11 DUPTABLE                         R10 K15 [{"Title", "New"}]
       12 GETUPVAL                         R11 0
       13 GETUPVAL                         R12 2
       14 DUPTABLE                         R13 K17 [{["tag"], ["Text"], ["LayoutOrder"] = 1}]
       15 LOADK                            R14 K18 ["auto-xy text-body-medium text-align-x-left %*"]
       16 GETTABLEKS                       R17 R0 K19 ["isLocked"]
       18 JUMPIFNOT                        R17 ; [+2]
       19 LOADK                            R16 K20 ["content-muted"]
       20 JUMP                             ; [+1]
       21 LOADK                            R16 K21 ["content-emphasis"]
       22 NAMECALL                         R14 R14 K22 ["format"]
       24 CALL                             R14 2 1
       25 SETTABLEKS                       R14 R13 K2 ["tag"]
       27 GETTABLEKS                       R15 R1 K23 ["title"]
       29 JUMPIFNOT                        R15 ; [+3]
       30 GETTABLEKS                       R14 R1 K23 ["title"]
       32 JUMP                             ; [+30]
       33 GETTABLEKS                       R15 R1 K24 ["titleKey"]
       35 JUMPIF                           R15 ; [+2]
       36 GETTABLEKS                       R15 R1 K25 ["key"]
       38 MOVE                             R16 R2
       39 LOADK                            R17 K26 ["Row%*%*"]
       40 GETIMPORT                        R19 K29 [string.upper]
       42 LOADN                            R22 1
       43 LOADN                            R23 1
       44 FASTCALL3                        STRING_SUB R15 R22 R23
       46 MOVE                             R21 R15
       47 GETIMPORT                        R20 K31 [string.sub]
       49 CALL                             R20 3 1
       50 CALL                             R19 1 1
       51 FASTCALL2K                       STRING_SUB R15 K32 ; [+5]
       53 MOVE                             R21 R15
       54 LOADK                            R22 K32 [2]
       55 GETIMPORT                        R20 K31 [string.sub]
       57 CALL                             R20 2 1
       58 NAMECALL                         R17 R17 K22 ["format"]
       60 CALL                             R17 3 1
       61 CALL                             R16 1 1
       62 MOVE                             R14 R16
       63 SETTABLEKS                       R14 R13 K16 ["Text"]
       65 CALL                             R11 2 1
       66 SETTABLEKS                       R11 R10 K13 ["Title"]
       68 GETTABLEKS                       R12 R1 K33 ["isNew"]
       70 JUMPIFNOT                        R12 ; [+20]
       71 GETUPVAL                         R11 0
       72 GETUPVAL                         R12 3
       73 DUPTABLE                         R13 K37 [{["text"], ["variant"], ["size"], ["LayoutOrder"] = 2}]
       74 MOVE                             R14 R2
       75 LOADK                            R15 K14 ["New"]
       76 CALL                             R14 1 1
       77 SETTABLEKS                       R14 R13 K34 ["text"]
       79 GETUPVAL                         R14 4
       80 GETTABLEKS                       R14 R14 K38 ["Standard"]
       82 SETTABLEKS                       R14 R13 K35 ["variant"]
       84 GETUPVAL                         R14 5
       85 GETTABLEKS                       R14 R14 K39 ["XSmall"]
       87 SETTABLEKS                       R14 R13 K36 ["size"]
       89 CALL                             R11 2 1
       90 JUMP                             ; [+1]
       91 LOADNIL                          R11
       92 SETTABLEKS                       R11 R10 K14 ["New"]
       94 CALL                             R7 3 1
       95 SETTABLEKS                       R7 R6 K7 ["TitleRow"]
       97 GETTABLEKS                       R8 R1 K40 ["description"]
       99 JUMPIFNOT                        R8 ; [+9]
      100 GETUPVAL                         R7 0
      101 GETUPVAL                         R8 2
      102 DUPTABLE                         R9 K42 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default", ["Text"], ["LayoutOrder"] = 2}]
      103 GETTABLEKS                       R10 R1 K40 ["description"]
      105 SETTABLEKS                       R10 R9 K16 ["Text"]
      107 CALL                             R7 2 1
      108 JUMP                             ; [+1]
      109 LOADNIL                          R7
      110 SETTABLEKS                       R7 R6 K8 ["Description"]
      112 GETUPVAL                         R7 0
      113 GETUPVAL                         R8 2
      114 DUPTABLE                         R9 K45 [{["tag"] = "size-full-0 auto-y text-body-small text-truncate-end text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 3}]
      115 GETIMPORT                        R10 K48 [table.concat]
      117 GETUPVAL                         R11 6
      118 GETTABLEKS                       R11 R11 K49 ["allScopes"]
      120 MOVE                             R12 R1
      121 CALL                             R11 1 1
      122 LOADK                            R12 K50 [" · "]
      123 CALL                             R10 2 1
      124 SETTABLEKS                       R10 R9 K16 ["Text"]
      126 CALL                             R7 2 1
      127 SETTABLEKS                       R7 R6 K9 ["Metadata"]
      129 CALL                             R3 3 -1
      130 RETURN                           R3 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onPermissionChanged"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["key"]
        7 LOADK                            R4 K2 ["read"]
        8 MOVE                             R5 R0
        9 CALL                             R1 4 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onPermissionChanged"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["key"]
        7 LOADK                            R4 K2 ["write"]
        8 MOVE                             R5 R0
        9 CALL                             R1 4 0
       10 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["item"]
        2 GETTABLEKS                       R2 R0 K1 ["listId"]
        4 GETTABLEKS                       R3 R0 K2 ["getText"]
        6 GETTABLEKS                       R4 R0 K3 ["value"]
        8 LOADB                            R5 1
        9 JUMPIFEQKS                       R4 K4 ["read"] ; [+5]
       11 JUMPIFEQKS                       R4 K5 ["rw"] ; [+2]
       13 LOADB                            R5 0 +1
       14 LOADB                            R5 1
       15 JUMPIFEQKS                       R4 K5 ["rw"] ; [+2]
       17 LOADB                            R6 0 +1
       18 LOADB                            R6 1
       19 JUMPIFEQKS                       R4 K6 ["partial"] ; [+2]
       21 LOADB                            R7 0 +1
       22 LOADB                            R7 1
       23 GETTABLEKS                       R10 R1 K4 ["read"]
       25 LENGTH                           R9 R10
       26 LOADN                            R10 0
       27 JUMPIFNOTLT                      R10 R9 ; [+35]
       29 GETUPVAL                         R8 0
       30 GETUPVAL                         R9 1
       31 DUPTABLE                         R10 K15 [{["label"] = "", ["isChecked"], ["isIndeterminate"], ["isDisabled"], ["onActivated"], ["size"], ["testId"]}]
       32 SETTABLEKS                       R5 R10 K9 ["isChecked"]
       34 SETTABLEKS                       R7 R10 K10 ["isIndeterminate"]
       36 GETTABLEKS                       R12 R0 K11 ["isDisabled"]
       38 OR                               R11 R12 R6
       39 SETTABLEKS                       R11 R10 K11 ["isDisabled"]
       41 NEWCLOSURE                       R11 P0
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R2
       44 CAPTURE                          VAL R1
       45 SETTABLEKS                       R11 R10 K12 ["onActivated"]
       47 GETUPVAL                         R11 2
       48 GETTABLEKS                       R11 R11 K16 ["Small"]
       50 SETTABLEKS                       R11 R10 K13 ["size"]
       52 GETUPVAL                         R11 3
       53 GETTABLEKS                       R11 R11 K17 ["ReadCheckbox"]
       55 MOVE                             R12 R2
       56 GETTABLEKS                       R13 R1 K18 ["key"]
       58 CALL                             R11 2 1
       59 SETTABLEKS                       R11 R10 K14 ["testId"]
       61 CALL                             R8 2 1
       62 JUMP                             ; [+1]
       63 LOADNIL                          R8
       64 GETTABLEKS                       R11 R1 K19 ["write"]
       66 LENGTH                           R10 R11
       67 LOADN                            R11 0
       68 JUMPIFNOTLT                      R11 R10 ; [+34]
       70 GETUPVAL                         R9 0
       71 GETUPVAL                         R10 1
       72 DUPTABLE                         R11 K15 [{["label"] = "", ["isChecked"], ["isIndeterminate"], ["isDisabled"], ["onActivated"], ["size"], ["testId"]}]
       73 SETTABLEKS                       R6 R11 K9 ["isChecked"]
       75 SETTABLEKS                       R7 R11 K10 ["isIndeterminate"]
       77 GETTABLEKS                       R12 R0 K11 ["isDisabled"]
       79 SETTABLEKS                       R12 R11 K11 ["isDisabled"]
       81 NEWCLOSURE                       R12 P1
       82 CAPTURE                          VAL R0
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R1
       85 SETTABLEKS                       R12 R11 K12 ["onActivated"]
       87 GETUPVAL                         R12 2
       88 GETTABLEKS                       R12 R12 K16 ["Small"]
       90 SETTABLEKS                       R12 R11 K13 ["size"]
       92 GETUPVAL                         R12 3
       93 GETTABLEKS                       R12 R12 K20 ["WriteCheckbox"]
       95 MOVE                             R13 R2
       96 GETTABLEKS                       R14 R1 K18 ["key"]
       98 CALL                             R12 2 1
       99 SETTABLEKS                       R12 R11 K14 ["testId"]
      101 CALL                             R9 2 1
      102 JUMP                             ; [+1]
      103 LOADNIL                          R9
      104 GETUPVAL                         R10 0
      105 GETUPVAL                         R11 4
      106 GETTABLEKS                       R11 R11 K21 ["LockTooltip"]
      108 NEWTABLE                         R12 0 0
      110 DUPTABLE                         R13 K23 [{"Columns"}]
      111 GETUPVAL                         R14 0
      112 GETUPVAL                         R15 5
      113 DUPTABLE                         R16 K26 [{["tag"] = "row auto-xy"}]
      114 DUPTABLE                         R17 K29 [{"Read", "Write"}]
      115 GETUPVAL                         R18 6
      116 MOVE                             R19 R8
      117 LOADN                            R20 1
      118 CALL                             R18 2 1
      119 SETTABLEKS                       R18 R17 K27 ["Read"]
      121 GETUPVAL                         R18 6
      122 MOVE                             R19 R9
      123 LOADN                            R20 2
      124 CALL                             R18 2 1
      125 SETTABLEKS                       R18 R17 K28 ["Write"]
      127 CALL                             R14 3 1
      128 SETTABLEKS                       R14 R13 K22 ["Columns"]
      130 CALL                             R10 3 1
      131 GETUPVAL                         R11 0
      132 GETUPVAL                         R12 5
      133 DUPTABLE                         R13 K32 [{["tag"] = "row align-y-center gap-medium size-full-0 auto-y padding-x-medium padding-y-medium", ["testId"], ["LayoutOrder"]}]
      134 GETUPVAL                         R14 3
      135 GETTABLEKS                       R14 R14 K33 ["Row"]
      137 MOVE                             R15 R2
      138 GETTABLEKS                       R16 R1 K18 ["key"]
      140 CALL                             R14 2 1
      141 SETTABLEKS                       R14 R13 K14 ["testId"]
      143 GETTABLEKS                       R14 R0 K31 ["LayoutOrder"]
      145 SETTABLEKS                       R14 R13 K31 ["LayoutOrder"]
      147 DUPTABLE                         R14 K36 [{"Details", "Checkboxes"}]
      148 GETUPVAL                         R15 0
      149 GETUPVAL                         R16 7
      150 DUPTABLE                         R17 K38 [{"item", "isLocked", "getText"}]
      151 SETTABLEKS                       R1 R17 K0 ["item"]
      153 GETTABLEKS                       R18 R0 K37 ["isLocked"]
      155 SETTABLEKS                       R18 R17 K37 ["isLocked"]
      157 SETTABLEKS                       R3 R17 K2 ["getText"]
      159 CALL                             R15 2 1
      160 SETTABLEKS                       R15 R14 K34 ["Details"]
      162 SETTABLEKS                       R10 R14 K35 ["Checkboxes"]
      164 CALL                             R11 3 -1
      165 RETURN                           R11 -1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["getText"]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R0 K1 ["items"]
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 GETUPVAL                         R8 0
       10 MOVE                             R9 R7
       11 MOVE                             R10 R1
       12 GETTABLEKS                       R11 R0 K2 ["permissionQuery"]
       14 CALL                             R8 3 1
       15 JUMPIFNOT                        R8 ; [+7]
       16 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       18 MOVE                             R9 R2
       19 MOVE                             R10 R7
       20 GETIMPORT                        R8 K5 [table.insert]
       22 CALL                             R8 2 0
       23 FORGLOOP                         R3 2 ; [-15]
       25 LENGTH                           R3 R2
       26 JUMPIFNOTEQKN                    R3 K6 [0] ; [+3]
       28 LOADNIL                          R3
       29 RETURN                           R3 1
       30 GETTABLEKS                       R3 R0 K7 ["lockNote"]
       32 JUMPIFNOTEQKNIL                  R3 ; [+2]
       34 LOADB                            R4 0 +1
       35 LOADB                            R4 1
       36 MOVE                             R5 R4
       37 JUMPIF                           R5 ; [+6]
       38 GETTABLEKS                       R6 R0 K8 ["isDisabled"]
       40 JUMPIFEQKB                       R6 TRUE ; [+2]
       42 LOADB                            R5 0 +1
       43 LOADB                            R5 1
       44 DUPTABLE                         R6 K10 [{"Header"}]
       45 GETUPVAL                         R7 1
       46 GETUPVAL                         R8 2
       47 DUPTABLE                         R9 K14 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-x-medium padding-top-small padding-bottom-xsmall", ["LayoutOrder"] = 0}]
       48 DUPTABLE                         R10 K19 [{"Title", "Note", "Read", "Write"}]
       49 GETUPVAL                         R11 1
       50 GETUPVAL                         R12 3
       51 DUPTABLE                         R13 K23 [{["tag"] = "auto-xy text-title-medium content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
       52 GETTABLEKS                       R14 R0 K24 ["title"]
       54 SETTABLEKS                       R14 R13 K21 ["Text"]
       56 CALL                             R11 2 1
       57 SETTABLEKS                       R11 R10 K15 ["Title"]
       59 GETUPVAL                         R11 1
       60 GETUPVAL                         R12 3
       61 DUPTABLE                         R13 K27 [{["tag"] = "grow size-0-0 auto-y text-body-small text-truncate-end text-align-x-left content-default", ["Text"], ["LayoutOrder"] = 2}]
       62 GETTABLEKS                       R15 R0 K29 ["note"]
       64 ORK                              R14 R15 K28 [""]
       65 SETTABLEKS                       R14 R13 K21 ["Text"]
       67 CALL                             R11 2 1
       68 SETTABLEKS                       R11 R10 K16 ["Note"]
       70 GETUPVAL                         R11 4
       71 GETUPVAL                         R12 1
       72 GETUPVAL                         R13 3
       73 DUPTABLE                         R14 K31 [{["tag"] = "auto-xy text-caption-small content-muted", ["Text"]}]
       74 MOVE                             R15 R1
       75 LOADK                            R16 K32 ["ColumnRead"]
       76 CALL                             R15 1 1
       77 SETTABLEKS                       R15 R14 K21 ["Text"]
       79 CALL                             R12 2 1
       80 LOADN                            R13 3
       81 CALL                             R11 2 1
       82 SETTABLEKS                       R11 R10 K17 ["Read"]
       84 GETUPVAL                         R11 4
       85 GETUPVAL                         R12 1
       86 GETUPVAL                         R13 3
       87 DUPTABLE                         R14 K31 [{["tag"] = "auto-xy text-caption-small content-muted", ["Text"]}]
       88 MOVE                             R15 R1
       89 LOADK                            R16 K33 ["ColumnWrite"]
       90 CALL                             R15 1 1
       91 SETTABLEKS                       R15 R14 K21 ["Text"]
       93 CALL                             R12 2 1
       94 LOADN                            R13 4
       95 CALL                             R11 2 1
       96 SETTABLEKS                       R11 R10 K18 ["Write"]
       98 CALL                             R7 3 1
       99 SETTABLEKS                       R7 R6 K9 ["Header"]
      101 MOVE                             R7 R2
      102 LOADNIL                          R8
      103 LOADNIL                          R9
      104 FORGPREP                         R7
      105 GETTABLEKS                       R12 R11 K34 ["key"]
      107 GETUPVAL                         R13 1
      108 GETUPVAL                         R14 5
      109 DUPTABLE                         R15 K40 [{"listId", "item", "value", "isLocked", "isDisabled", "onPermissionChanged", "getText", "LayoutOrder"}]
      110 GETTABLEKS                       R16 R0 K35 ["listId"]
      112 SETTABLEKS                       R16 R15 K35 ["listId"]
      114 SETTABLEKS                       R11 R15 K36 ["item"]
      116 GETTABLEKS                       R18 R0 K42 ["values"]
      118 GETTABLEKS                       R19 R11 K34 ["key"]
      120 GETTABLE                         R17 R18 R19
      121 ORK                              R16 R17 K41 ["none"]
      122 SETTABLEKS                       R16 R15 K37 ["value"]
      124 SETTABLEKS                       R4 R15 K38 ["isLocked"]
      126 SETTABLEKS                       R5 R15 K8 ["isDisabled"]
      128 GETTABLEKS                       R16 R0 K39 ["onPermissionChanged"]
      130 SETTABLEKS                       R16 R15 K39 ["onPermissionChanged"]
      132 SETTABLEKS                       R1 R15 K0 ["getText"]
      134 MULK                             R17 R10 K26 [2]
      135 SUBK                             R16 R17 K22 [1]
      136 SETTABLEKS                       R16 R15 K13 ["LayoutOrder"]
      138 CALL                             R13 2 1
      139 SETTABLE                         R13 R6 R12
      140 LENGTH                           R12 R2
      141 JUMPIFNOTLT                      R10 R12 ; [+15]
      143 LOADK                            R12 K43 ["%*-divider"]
      144 GETTABLEKS                       R14 R11 K34 ["key"]
      146 NAMECALL                         R12 R12 K44 ["format"]
      148 CALL                             R12 2 1
      149 GETUPVAL                         R13 1
      150 GETUPVAL                         R14 6
      151 DUPTABLE                         R15 K45 [{"LayoutOrder"}]
      152 MULK                             R16 R10 K26 [2]
      153 SETTABLEKS                       R16 R15 K13 ["LayoutOrder"]
      155 CALL                             R13 2 1
      156 SETTABLE                         R13 R6 R12
      157 FORGLOOP                         R7 2 ; [-53]
      159 GETUPVAL                         R7 1
      160 GETUPVAL                         R8 7
      161 GETTABLEKS                       R8 R8 K46 ["LockNote"]
      163 GETTABLEKS                       R8 R8 K47 ["Provider"]
      165 DUPTABLE                         R9 K48 [{"value"}]
      166 ORK                              R10 R3 K28 [""]
      167 SETTABLEKS                       R10 R9 K37 ["value"]
      169 DUPTABLE                         R10 K50 [{"List"}]
      170 GETUPVAL                         R11 1
      171 GETUPVAL                         R12 2
      172 DUPTABLE                         R13 K53 [{["tag"] = "col size-full-0 auto-y", ["testId"], ["LayoutOrder"]}]
      173 GETUPVAL                         R14 8
      174 GETTABLEKS                       R14 R14 K49 ["List"]
      176 GETTABLEKS                       R15 R0 K54 ["id"]
      178 CALL                             R14 1 1
      179 SETTABLEKS                       R14 R13 K52 ["testId"]
      181 GETTABLEKS                       R14 R0 K13 ["LayoutOrder"]
      183 SETTABLEKS                       R14 R13 K13 ["LayoutOrder"]
      185 MOVE                             R14 R6
      186 CALL                             R11 3 1
      187 SETTABLEKS                       R11 R10 K49 ["List"]
      189 CALL                             R7 3 -1
      190 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K11 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["LockTooltip"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K11 ["Parent"]
       38 GETTABLEKS                       R5 R5 K13 ["PermissionCatalog"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETIMPORT                        R6 K1 [script]
       45 GETTABLEKS                       R6 R6 K11 ["Parent"]
       47 GETTABLEKS                       R6 R6 K14 ["TestIds"]
       49 CALL                             R5 1 1
       50 GETTABLEKS                       R6 R2 K15 ["Badge"]
       52 GETTABLEKS                       R7 R2 K16 ["Checkbox"]
       54 GETTABLEKS                       R8 R2 K17 ["Divider"]
       56 GETTABLEKS                       R9 R2 K18 ["Text"]
       58 GETTABLEKS                       R10 R2 K19 ["View"]
       60 GETTABLEKS                       R11 R2 K20 ["Enums"]
       62 GETTABLEKS                       R11 R11 K21 ["BadgeSize"]
       64 GETTABLEKS                       R12 R2 K20 ["Enums"]
       66 GETTABLEKS                       R12 R12 K22 ["BadgeVariant"]
       68 GETTABLEKS                       R13 R2 K20 ["Enums"]
       70 GETTABLEKS                       R13 R13 K23 ["InputSize"]
       72 GETTABLEKS                       R14 R1 K24 ["createElement"]
       74 DUPCLOSURE                       R15 K25 [PROTO_0]
       75 DUPCLOSURE                       R16 K26 [PROTO_1]
       76 CAPTURE                          VAL R4
       77 DUPCLOSURE                       R17 K27 [PROTO_2]
       78 CAPTURE                          VAL R15
       79 CAPTURE                          VAL R16
       80 DUPCLOSURE                       R18 K28 [PROTO_3]
       81 CAPTURE                          VAL R14
       82 CAPTURE                          VAL R10
       83 GETTABLEKS                       R19 R1 K29 ["memo"]
       85 DUPCLOSURE                       R20 K30 [PROTO_4]
       86 CAPTURE                          VAL R14
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R11
       92 CAPTURE                          VAL R4
       93 CALL                             R19 1 1
       94 GETTABLEKS                       R20 R1 K29 ["memo"]
       96 DUPCLOSURE                       R21 K31 [PROTO_7]
       97 CAPTURE                          VAL R14
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R13
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R3
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R18
      104 CAPTURE                          VAL R19
      105 CALL                             R20 1 1
      106 DUPCLOSURE                       R21 K32 [PROTO_8]
      107 CAPTURE                          VAL R17
      108 CAPTURE                          VAL R14
      109 CAPTURE                          VAL R10
      110 CAPTURE                          VAL R9
      111 CAPTURE                          VAL R18
      112 CAPTURE                          VAL R20
      113 CAPTURE                          VAL R8
      114 CAPTURE                          VAL R3
      115 CAPTURE                          VAL R5
      116 RETURN                           R21 1
