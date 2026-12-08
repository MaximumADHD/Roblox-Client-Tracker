PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Hover"]
        5 JUMPIFEQ                         R0 R3 ; [+8]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["Pressed"]
       10 JUMPIFEQ                         R0 R3 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useState"]
        5 LOADB                            R3 0
        6 CALL                             R2 1 2
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K1 ["useCallback"]
       10 NEWCLOSURE                       R5 P0
       11 CAPTURE                          VAL R3
       12 CAPTURE                          UPVAL U2
       13 NEWTABLE                         R6 0 0
       15 CALL                             R4 2 1
       16 NEWTABLE                         R5 1 0
       18 LOADB                            R6 1
       19 SETTABLEKS                       R6 R5 K2 ["row gap-small align-y-center padding-x-xsmall"]
       21 GETTABLEKS                       R6 R0 K3 ["tag"]
       23 JUMPIFNOT                        R6 ; [+4]
       24 GETTABLEKS                       R6 R0 K3 ["tag"]
       26 LOADB                            R7 1
       27 SETTABLE                         R7 R5 R6
       28 LOADB                            R6 0
       29 GETTABLEKS                       R8 R0 K4 ["text"]
       31 FASTCALL1                        TYPEOF R8 ; [+2]
       32 GETIMPORT                        R7 K6 [typeof]
       34 CALL                             R7 1 1
       35 JUMPIFNOTEQKS                    R7 K7 ["string"] ; [+7]
       37 GETTABLEKS                       R7 R0 K4 ["text"]
       39 JUMPIFNOTEQKS                    R7 K8 [""] ; [+2]
       41 LOADB                            R6 0 +1
       42 LOADB                            R6 1
       43 GETTABLEKS                       R8 R0 K9 ["input"]
       45 JUMPIFNOTEQKNIL                  R8 ; [+3]
       47 LOADK                            R7 K10 ["text-align-x-left text-truncate-end fill"]
       48 JUMP                             ; [+1]
       49 LOADK                            R7 K11 ["text-align-x-left auto-x"]
       50 GETUPVAL                         R8 1
       51 GETTABLEKS                       R8 R8 K12 ["createElement"]
       53 GETUPVAL                         R9 3
       54 DUPTABLE                         R10 K20 [{"tag", "Size", "LayoutOrder", "SortOrder", "onActivated", "onSecondaryActivated", "onStateChanged", "testId"}]
       55 SETTABLEKS                       R5 R10 K3 ["tag"]
       57 GETTABLEKS                       R11 R0 K21 ["size"]
       59 SETTABLEKS                       R11 R10 K13 ["Size"]
       61 GETTABLEKS                       R11 R0 K14 ["LayoutOrder"]
       63 SETTABLEKS                       R11 R10 K14 ["LayoutOrder"]
       65 GETIMPORT                        R11 K23 [Enum.SortOrder.LayoutOrder]
       67 SETTABLEKS                       R11 R10 K15 ["SortOrder"]
       69 GETTABLEKS                       R11 R0 K16 ["onActivated"]
       71 SETTABLEKS                       R11 R10 K16 ["onActivated"]
       73 GETTABLEKS                       R11 R0 K17 ["onSecondaryActivated"]
       75 SETTABLEKS                       R11 R10 K17 ["onSecondaryActivated"]
       77 GETTABLEKS                       R12 R0 K24 ["sortable"]
       79 JUMPIFNOT                        R12 ; [+2]
       80 MOVE                             R11 R4
       81 JUMP                             ; [+1]
       82 LOADNIL                          R11
       83 SETTABLEKS                       R11 R10 K18 ["onStateChanged"]
       85 GETTABLEKS                       R11 R0 K19 ["testId"]
       87 SETTABLEKS                       R11 R10 K19 ["testId"]
       89 DUPTABLE                         R11 K28 [{"Text", "Input", "SortIcon"}]
       90 JUMPIFNOT                        R6 ; [+28]
       91 GETUPVAL                         R12 1
       92 GETTABLEKS                       R12 R12 K12 ["createElement"]
       94 GETUPVAL                         R13 4
       95 DUPTABLE                         R14 K32 [{["tag"], ["Size"], ["fontStyle"], ["textStyle"], ["Text"], ["LayoutOrder"] = -1}]
       96 SETTABLEKS                       R7 R14 K3 ["tag"]
       98 GETIMPORT                        R15 K35 [UDim2.fromScale]
      100 LOADN                            R16 0
      101 LOADN                            R17 1
      102 CALL                             R15 2 1
      103 SETTABLEKS                       R15 R14 K13 ["Size"]
      105 GETTABLEKS                       R15 R0 K29 ["fontStyle"]
      107 SETTABLEKS                       R15 R14 K29 ["fontStyle"]
      109 GETTABLEKS                       R15 R0 K30 ["textStyle"]
      111 SETTABLEKS                       R15 R14 K30 ["textStyle"]
      113 GETTABLEKS                       R15 R0 K4 ["text"]
      115 SETTABLEKS                       R15 R14 K25 ["Text"]
      117 CALL                             R12 2 1
      118 JUMP                             ; [+12]
      119 GETTABLEKS                       R14 R0 K4 ["text"]
      121 FASTCALL1                        TYPEOF R14 ; [+2]
      122 GETIMPORT                        R13 K6 [typeof]
      124 CALL                             R13 1 1
      125 JUMPIFEQKS                       R13 K7 ["string"] ; [+4]
      127 GETTABLEKS                       R12 R0 K4 ["text"]
      129 JUMP                             ; [+1]
      130 LOADNIL                          R12
      131 SETTABLEKS                       R12 R11 K25 ["Text"]
      133 GETTABLEKS                       R13 R0 K9 ["input"]
      135 JUMPIFNOT                        R13 ; [+12]
      136 GETUPVAL                         R12 1
      137 GETTABLEKS                       R12 R12 K12 ["createElement"]
      139 GETUPVAL                         R13 3
      140 DUPTABLE                         R14 K38 [{["tag"] = "row align-y-center fill size-0-full", ["LayoutOrder"] = 1}]
      141 DUPTABLE                         R15 K39 [{"Input"}]
      142 GETTABLEKS                       R16 R0 K9 ["input"]
      144 SETTABLEKS                       R16 R15 K26 ["Input"]
      146 CALL                             R12 3 1
      147 JUMP                             ; [+1]
      148 LOADNIL                          R12
      149 SETTABLEKS                       R12 R11 K26 ["Input"]
      151 GETTABLEKS                       R13 R0 K24 ["sortable"]
      153 JUMPIFNOT                        R13 ; [+44]
      154 GETUPVAL                         R12 1
      155 GETTABLEKS                       R12 R12 K12 ["createElement"]
      157 GETUPVAL                         R13 5
      158 DUPTABLE                         R14 K43 [{["name"], ["size"], ["style"], ["LayoutOrder"] = 3}]
      159 GETTABLEKS                       R16 R0 K44 ["sortDirection"]
      161 GETUPVAL                         R17 6
      162 GETTABLEKS                       R17 R17 K45 ["Descending"]
      164 JUMPIFNOTEQ                      R16 R17 ; [+3]
      166 LOADK                            R15 K46 ["arrow-small-down"]
      167 JUMP                             ; [+1]
      168 LOADK                            R15 K47 ["arrow-small-up"]
      169 SETTABLEKS                       R15 R14 K40 ["name"]
      171 GETUPVAL                         R15 7
      172 GETTABLEKS                       R15 R15 K48 ["XSmall"]
      174 SETTABLEKS                       R15 R14 K21 ["size"]
      176 GETTABLEKS                       R16 R0 K44 ["sortDirection"]
      178 JUMPIFNOT                        R16 ; [+3]
      179 GETTABLEKS                       R15 R0 K30 ["textStyle"]
      181 JUMP                             ; [+12]
      182 JUMPIFNOT                        R2 ; [+7]
      183 GETTABLEKS                       R15 R1 K49 ["Color"]
      185 GETTABLEKS                       R15 R15 K50 ["Content"]
      187 GETTABLEKS                       R15 R15 K51 ["Muted"]
      189 JUMP                             ; [+4]
      190 GETTABLEKS                       R15 R1 K49 ["Color"]
      192 GETTABLEKS                       R15 R15 K52 ["None"]
      194 SETTABLEKS                       R15 R14 K41 ["style"]
      196 CALL                             R12 2 1
      197 JUMP                             ; [+1]
      198 LOADNIL                          R12
      199 SETTABLEKS                       R12 R11 K27 ["SortIcon"]
      201 CALL                             R8 3 -1
      202 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Foundation"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R3 K9 ["Icon"]
       21 GETTABLEKS                       R5 R3 K10 ["Text"]
       23 GETTABLEKS                       R6 R3 K11 ["View"]
       25 GETTABLEKS                       R7 R3 K12 ["Enums"]
       27 GETTABLEKS                       R7 R7 K13 ["ControlState"]
       29 GETTABLEKS                       R8 R3 K12 ["Enums"]
       31 GETTABLEKS                       R8 R8 K14 ["IconSize"]
       33 GETTABLEKS                       R9 R3 K15 ["Hooks"]
       35 GETTABLEKS                       R9 R9 K16 ["useTokens"]
       37 GETIMPORT                        R10 K6 [require]
       39 GETTABLEKS                       R11 R0 K12 ["Enums"]
       41 GETTABLEKS                       R11 R11 K17 ["SortDirection"]
       43 CALL                             R10 1 1
       44 DUPCLOSURE                       R11 K18 [PROTO_1]
       45 CAPTURE                          VAL R9
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R7
       48 CAPTURE                          VAL R6
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R10
       52 CAPTURE                          VAL R8
       53 GETTABLEKS                       R12 R2 K19 ["memo"]
       55 MOVE                             R13 R11
       56 CALL                             R12 1 -1
       57 RETURN                           R12 -1
