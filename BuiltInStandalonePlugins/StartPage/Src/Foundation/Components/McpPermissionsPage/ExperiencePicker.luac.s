PROTO_0:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 NEWTABLE                         R8 0 0
        8 GETTABLEKS                       R9 R7 K0 ["items"]
       10 LOADNIL                          R10
       11 LOADNIL                          R11
       12 FORGPREP                         R9
       13 GETTABLEKS                       R14 R13 K1 ["id"]
       15 JUMPIFNOTEQ                      R14 R1 ; [+16]
       17 GETIMPORT                        R14 K4 [table.clone]
       19 MOVE                             R15 R13
       20 CALL                             R14 1 1
       21 LOADB                            R15 1
       22 SETTABLEKS                       R15 R14 K5 ["isChecked"]
       24 FASTCALL2                        TABLE_INSERT R8 R14 ; [+5]
       26 MOVE                             R16 R8
       27 MOVE                             R17 R14
       28 GETIMPORT                        R15 K7 [table.insert]
       30 CALL                             R15 2 0
       31 JUMP                             ; [+7]
       32 FASTCALL2                        TABLE_INSERT R8 R13 ; [+5]
       34 MOVE                             R15 R8
       35 MOVE                             R16 R13
       36 GETIMPORT                        R14 K7 [table.insert]
       38 CALL                             R14 2 0
       39 FORGLOOP                         R9 2 ; [-27]
       41 DUPTABLE                         R11 K9 [{"title", "items"}]
       42 GETTABLEKS                       R12 R7 K8 ["title"]
       44 SETTABLEKS                       R12 R11 K8 ["title"]
       46 SETTABLEKS                       R8 R11 K0 ["items"]
       48 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       50 MOVE                             R10 R2
       51 GETIMPORT                        R9 K7 [table.insert]
       53 CALL                             R9 2 0
       54 FORGLOOP                         R3 2 ; [-49]
       56 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADK                            R1 K0 [""]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 2
       10 LOADB                            R2 1
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K1 [tostring]
        7 CALL                             R2 1 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["items"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["value"]
        7 CALL                             R0 2 1
        8 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADB                            R1 1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useState"]
        3 LOADB                            R2 0
        4 CALL                             R1 1 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K0 ["useState"]
        8 LOADB                            R4 0
        9 CALL                             R3 1 2
       10 GETTABLEKS                       R5 R0 K1 ["onQueryChanged"]
       12 OR                               R6 R1 R3
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K2 ["useRef"]
       16 LOADNIL                          R8
       17 CALL                             R7 1 1
       18 JUMPIFNOT                        R6 ; [+2]
       19 LOADNIL                          R8
       20 JUMP                             ; [+2]
       21 GETTABLEKS                       R8 R0 K3 ["selectedText"]
       23 SETTABLEKS                       R8 R7 K4 ["current"]
       25 GETUPVAL                         R8 0
       26 GETTABLEKS                       R8 R8 K5 ["useCallback"]
       28 NEWCLOSURE                       R9 P0
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R5
       31 NEWTABLE                         R10 0 1
       33 MOVE                             R11 R5
       34 SETLIST                          R10 R11 1 [1]
       36 CALL                             R8 2 1
       37 GETUPVAL                         R9 0
       38 GETTABLEKS                       R9 R9 K5 ["useCallback"]
       40 NEWCLOSURE                       R10 P1
       41 CAPTURE                          VAL R7
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R2
       44 NEWTABLE                         R11 0 1
       46 MOVE                             R12 R5
       47 SETLIST                          R11 R12 1 [1]
       49 CALL                             R9 2 1
       50 GETTABLEKS                       R10 R0 K6 ["onItemChanged"]
       52 GETUPVAL                         R11 0
       53 GETTABLEKS                       R11 R11 K5 ["useCallback"]
       55 NEWCLOSURE                       R12 P2
       56 CAPTURE                          VAL R8
       57 CAPTURE                          VAL R10
       58 NEWTABLE                         R13 0 2
       60 MOVE                             R14 R8
       61 MOVE                             R15 R10
       62 SETLIST                          R13 R14 2 [1]
       64 CALL                             R11 2 1
       65 GETUPVAL                         R12 0
       66 GETTABLEKS                       R12 R12 K7 ["useMemo"]
       68 NEWCLOSURE                       R13 P3
       69 CAPTURE                          UPVAL U1
       70 CAPTURE                          VAL R0
       71 NEWTABLE                         R14 0 2
       73 GETTABLEKS                       R15 R0 K8 ["items"]
       75 GETTABLEKS                       R16 R0 K9 ["value"]
       77 SETLIST                          R14 R15 2 [1]
       79 CALL                             R12 2 1
       80 GETUPVAL                         R13 2
       81 GETUPVAL                         R14 3
       82 GETTABLEKS                       R14 R14 K10 ["Menu"]
       84 DUPTABLE                         R15 K19 [{"isOpen", "items", "size", "width", "maxHeight", "onActivated", "onPressedOutside", "testId", "LayoutOrder"}]
       85 SETTABLEKS                       R1 R15 K11 ["isOpen"]
       87 SETTABLEKS                       R12 R15 K8 ["items"]
       89 GETUPVAL                         R16 4
       90 GETTABLEKS                       R16 R16 K20 ["Medium"]
       92 SETTABLEKS                       R16 R15 K12 ["size"]
       94 GETTABLEKS                       R16 R0 K13 ["width"]
       96 SETTABLEKS                       R16 R15 K13 ["width"]
       98 GETTABLEKS                       R16 R0 K14 ["maxHeight"]
      100 SETTABLEKS                       R16 R15 K14 ["maxHeight"]
      102 SETTABLEKS                       R11 R15 K15 ["onActivated"]
      104 SETTABLEKS                       R8 R15 K16 ["onPressedOutside"]
      106 LOADK                            R16 K21 ["%*--menu"]
      107 GETTABLEKS                       R18 R0 K17 ["testId"]
      109 NAMECALL                         R16 R16 K22 ["format"]
      111 CALL                             R16 2 1
      112 SETTABLEKS                       R16 R15 K17 ["testId"]
      114 GETTABLEKS                       R16 R0 K18 ["LayoutOrder"]
      116 SETTABLEKS                       R16 R15 K18 ["LayoutOrder"]
      118 DUPTABLE                         R16 K24 [{"Input"}]
      119 GETUPVAL                         R17 2
      120 GETUPVAL                         R18 3
      121 GETTABLEKS                       R18 R18 K25 ["TextInput"]
      123 DUPTABLE                         R19 K35 [{["label"] = "", ["text"], ["placeholder"], ["onChanged"], ["onFocusGained"], ["onFocusLost"], ["iconTrailing"], ["size"], ["width"], ["ref"], ["testId"]}]
      124 JUMPIFNOT                        R6 ; [+3]
      125 GETTABLEKS                       R20 R0 K36 ["query"]
      127 JUMP                             ; [+2]
      128 GETTABLEKS                       R20 R0 K3 ["selectedText"]
      130 SETTABLEKS                       R20 R19 K28 ["text"]
      132 GETTABLEKS                       R20 R0 K29 ["placeholder"]
      134 SETTABLEKS                       R20 R19 K29 ["placeholder"]
      136 SETTABLEKS                       R9 R19 K30 ["onChanged"]
      138 NEWCLOSURE                       R20 P4
      139 CAPTURE                          VAL R4
      140 CAPTURE                          VAL R2
      141 SETTABLEKS                       R20 R19 K31 ["onFocusGained"]
      143 NEWCLOSURE                       R20 P5
      144 CAPTURE                          VAL R4
      145 SETTABLEKS                       R20 R19 K32 ["onFocusLost"]
      147 DUPTABLE                         R20 K38 [{"name", "onActivated"}]
      148 JUMPIFNOT                        R1 ; [+4]
      149 GETUPVAL                         R21 5
      150 GETTABLEKS                       R21 R21 K39 ["ChevronLargeUp"]
      152 JUMP                             ; [+3]
      153 GETUPVAL                         R21 5
      154 GETTABLEKS                       R21 R21 K40 ["ChevronLargeDown"]
      156 SETTABLEKS                       R21 R20 K37 ["name"]
      158 NEWCLOSURE                       R21 P6
      159 CAPTURE                          VAL R1
      160 CAPTURE                          VAL R8
      161 CAPTURE                          VAL R2
      162 SETTABLEKS                       R21 R20 K15 ["onActivated"]
      164 SETTABLEKS                       R20 R19 K33 ["iconTrailing"]
      166 GETUPVAL                         R20 4
      167 GETTABLEKS                       R20 R20 K20 ["Medium"]
      169 SETTABLEKS                       R20 R19 K12 ["size"]
      171 GETTABLEKS                       R20 R0 K13 ["width"]
      173 SETTABLEKS                       R20 R19 K13 ["width"]
      175 GETTABLEKS                       R20 R0 K41 ["anchorRef"]
      177 SETTABLEKS                       R20 R19 K34 ["ref"]
      179 GETTABLEKS                       R20 R0 K17 ["testId"]
      181 SETTABLEKS                       R20 R19 K17 ["testId"]
      183 CALL                             R17 2 1
      184 SETTABLEKS                       R17 R16 K23 ["Input"]
      186 CALL                             R13 3 -1
      187 RETURN                           R13 -1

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
       23 GETTABLEKS                       R3 R2 K11 ["Enums"]
       25 GETTABLEKS                       R3 R3 K12 ["InputSize"]
       27 GETTABLEKS                       R4 R2 K11 ["Enums"]
       29 GETTABLEKS                       R4 R4 K13 ["IconName"]
       31 GETTABLEKS                       R5 R1 K14 ["createElement"]
       33 DUPCLOSURE                       R6 K15 [PROTO_0]
       34 DUPCLOSURE                       R7 K16 [PROTO_8]
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R6
       37 CAPTURE                          VAL R5
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R4
       41 GETTABLEKS                       R8 R1 K17 ["memo"]
       43 MOVE                             R9 R7
       44 CALL                             R8 1 -1
       45 RETURN                           R8 -1
