PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["resolve"]
        3 GETUPVAL                         R3 1
        4 OR                               R4 R0 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETIMPORT                        R7 K2 [table.clone]
        8 MOVE                             R8 R6
        9 CALL                             R7 1 1
       10 GETTABLEKS                       R8 R7 K3 ["text"]
       12 JUMPIFNOTEQKNIL                  R8 ; [+19]
       14 GETTABLEKS                       R8 R7 K4 ["messageKey"]
       16 JUMPIFEQKNIL                     R8 ; [+15]
       18 GETUPVAL                         R9 0
       19 GETTABLEKS                       R10 R7 K4 ["messageKey"]
       21 GETTABLE                         R8 R9 R10
       22 JUMPIFEQKNIL                     R8 ; [+9]
       24 GETUPVAL                         R9 1
       25 GETTABLEKS                       R9 R9 K5 ["resolve"]
       27 GETUPVAL                         R10 2
       28 ORK                              R11 R8 K6 [""]
       29 CALL                             R9 2 1
       30 SETTABLEKS                       R9 R7 K3 ["text"]
       32 GETTABLEKS                       R8 R7 K7 ["linkTextKey"]
       34 JUMPIFEQKNIL                     R8 ; [+20]
       36 GETUPVAL                         R9 0
       37 GETTABLEKS                       R10 R7 K7 ["linkTextKey"]
       39 GETTABLE                         R8 R9 R10
       40 JUMPIFEQKNIL                     R8 ; [+14]
       42 GETUPVAL                         R10 0
       43 GETTABLEKS                       R11 R7 K7 ["linkTextKey"]
       45 GETTABLE                         R9 R10 R11
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K5 ["resolve"]
       49 GETUPVAL                         R11 2
       50 ORK                              R12 R9 K6 [""]
       51 CALL                             R10 2 1
       52 MOVE                             R8 R10
       53 SETTABLEKS                       R8 R7 K8 ["linkText"]
       55 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       57 MOVE                             R9 R1
       58 MOVE                             R10 R7
       59 GETIMPORT                        R8 K10 [table.insert]
       61 CALL                             R8 2 0
       62 FORGLOOP                         R2 2 ; [-57]
       64 RETURN                           R1 1

PROTO_2:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 GETTABLEKS                       R7 R6 K0 ["when"]
        9 JUMPIFEQKB                       R7 FALSE ; [+13]
       11 GETTABLEKS                       R7 R6 K1 ["id"]
       13 JUMPIFEQ                         R7 R1 ; [+7]
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R8 R6 K2 ["children"]
       18 MOVE                             R9 R1
       19 CALL                             R7 2 1
       20 JUMPIFNOT                        R7 ; [+2]
       21 LOADB                            R7 1
       22 RETURN                           R7 1
       23 FORGLOOP                         R2 2 ; [-17]
       25 LOADB                            R2 0
       26 RETURN                           R2 1

PROTO_3:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R8 R6 K0 ["id"]
        6 GETTABLE                         R7 R1 R8
        7 JUMPIFNOTEQKNIL                  R7 ; [+2]
        9 LOADB                            R8 0 +1
       10 LOADB                            R8 1
       11 SETTABLEKS                       R8 R6 K1 ["hasError"]
       13 ORK                              R8 R7 K2 [""]
       14 SETTABLEKS                       R8 R6 K3 ["errorText"]
       16 GETUPVAL                         R8 0
       17 GETTABLEKS                       R9 R6 K4 ["children"]
       19 JUMPIF                           R9 ; [+2]
       20 NEWTABLE                         R9 0 0
       22 MOVE                             R10 R1
       23 CALL                             R8 2 0
       24 FORGLOOP                         R2 2 ; [-21]
       26 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R4
        1 JUMPIFEQKNIL                     R2 ; [+12]
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K0 ["LoadError"]
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K1 ["resolve"]
        9 GETUPVAL                         R7 2
       10 ORK                              R8 R5 K2 ["Failed to load form"]
       11 CALL                             R6 2 1
       12 MOVE                             R4 R6
       13 JUMP                             ; [+58]
       14 JUMPIFEQKNIL                     R3 ; [+12]
       16 FASTCALL1                        TYPE R3 ; [+3]
       17 MOVE                             R6 R3
       18 GETIMPORT                        R5 K4 [type]
       20 CALL                             R5 1 1
       21 JUMPIFNOTEQKS                    R5 K5 ["table"] ; [+5]
       23 GETTABLEKS                       R5 R3 K6 ["tree"]
       25 JUMPIFNOTEQKNIL                  R5 ; [+24]
       27 JUMPIFNOT                        R0 ; [+11]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K7 ["Loading"]
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K1 ["resolve"]
       34 GETUPVAL                         R7 2
       35 ORK                              R8 R5 K8 ["Loading..."]
       36 CALL                             R6 2 1
       37 MOVE                             R4 R6
       38 JUMP                             ; [+33]
       39 GETUPVAL                         R5 0
       40 GETTABLEKS                       R5 R5 K0 ["LoadError"]
       42 GETUPVAL                         R6 1
       43 GETTABLEKS                       R6 R6 K1 ["resolve"]
       45 GETUPVAL                         R7 2
       46 ORK                              R8 R5 K2 ["Failed to load form"]
       47 CALL                             R6 2 1
       48 MOVE                             R4 R6
       49 JUMP                             ; [+22]
       50 JUMPIFNOT                        R0 ; [+11]
       51 GETUPVAL                         R5 0
       52 GETTABLEKS                       R5 R5 K7 ["Loading"]
       54 GETUPVAL                         R6 1
       55 GETTABLEKS                       R6 R6 K1 ["resolve"]
       57 GETUPVAL                         R7 2
       58 ORK                              R8 R5 K8 ["Loading..."]
       59 CALL                             R6 2 1
       60 MOVE                             R4 R6
       61 JUMP                             ; [+10]
       62 GETUPVAL                         R5 0
       63 GETTABLEKS                       R5 R5 K0 ["LoadError"]
       65 GETUPVAL                         R6 1
       66 GETTABLEKS                       R6 R6 K1 ["resolve"]
       68 GETUPVAL                         R7 2
       69 ORK                              R8 R5 K2 ["Failed to load form"]
       70 CALL                             R6 2 1
       71 MOVE                             R4 R6
       72 DUPTABLE                         R5 K25 [{["name"], ["hasContent"] = False, ["isLoading"], ["message"], ["loadErrorDetail"], ["alerts"], ["sections"], ["footer"], ["canEdit"] = False, ["isSaving"], ["isDirty"] = False, ["cannotSave"] = True, ["validate"], ["confirm"]}]
       73 FASTCALL1                        TYPE R3 ; [+3]
       74 MOVE                             R8 R3
       75 GETIMPORT                        R7 K4 [type]
       77 CALL                             R7 1 1
       78 JUMPIFNOTEQKS                    R7 K5 ["table"] ; [+12]
       80 GETTABLEKS                       R8 R3 K9 ["name"]
       82 FASTCALL1                        TYPE R8 ; [+2]
       83 GETIMPORT                        R7 K4 [type]
       85 CALL                             R7 1 1
       86 JUMPIFNOTEQKS                    R7 K26 ["string"] ; [+4]
       88 GETTABLEKS                       R6 R3 K9 ["name"]
       90 JUMP                             ; [+1]
       91 LOADK                            R6 K27 ["Form"]
       92 SETTABLEKS                       R6 R5 K9 ["name"]
       94 LOADB                            R6 0
       95 JUMPIFNOTEQKB                    R0 TRUE ; [+5]
       97 JUMPIFEQKNIL                     R2 ; [+2]
       99 LOADB                            R6 0 +1
      100 LOADB                            R6 1
      101 SETTABLEKS                       R6 R5 K12 ["isLoading"]
      103 SETTABLEKS                       R4 R5 K13 ["message"]
      105 JUMPIFEQKNIL                     R2 ; [+7]
      107 FASTCALL1                        TOSTRING R2 ; [+3]
      108 MOVE                             R7 R2
      109 GETIMPORT                        R6 K29 [tostring]
      111 CALL                             R6 1 1
      112 JUMP                             ; [+1]
      113 LOADNIL                          R6
      114 SETTABLEKS                       R6 R5 K14 ["loadErrorDetail"]
      116 NEWTABLE                         R6 0 0
      118 SETTABLEKS                       R6 R5 K15 ["alerts"]
      120 NEWTABLE                         R6 0 0
      122 SETTABLEKS                       R6 R5 K16 ["sections"]
      124 NEWTABLE                         R6 0 0
      126 SETTABLEKS                       R6 R5 K17 ["footer"]
      128 SETTABLEKS                       R1 R5 K19 ["isSaving"]
      130 NEWTABLE                         R6 0 0
      132 SETTABLEKS                       R6 R5 K23 ["validate"]
      134 NEWTABLE                         R6 0 0
      136 SETTABLEKS                       R6 R5 K24 ["confirm"]
      138 RETURN                           R5 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["caps"]
        2 GETTABLEKS                       R2 R0 K1 ["wire"]
        4 GETTABLEKS                       R3 R0 K2 ["value"]
        6 GETIMPORT                        R4 K5 [table.clone]
        8 MOVE                             R5 R3
        9 CALL                             R4 1 1
       10 SETTABLEKS                       R1 R4 K6 ["capabilities"]
       12 GETTABLEKS                       R6 R0 K7 ["baseline"]
       14 OR                               R5 R6 R4
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K8 ["evaluateTree"]
       18 GETTABLEKS                       R7 R2 K9 ["tree"]
       20 DUPTABLE                         R8 K12 [{"data", "saved"}]
       21 SETTABLEKS                       R4 R8 K10 ["data"]
       23 SETTABLEKS                       R5 R8 K11 ["saved"]
       25 CALL                             R6 2 1
       26 GETTABLEKS                       R7 R0 K13 ["isSaving"]
       28 GETTABLEKS                       R8 R0 K14 ["isDirty"]
       30 LOADB                            R9 0
       31 GETTABLEKS                       R10 R1 K15 ["canEdit"]
       33 JUMPIFNOTEQKB                    R10 TRUE ; [+2]
       35 NOT                              R9 R7
       36 NEWTABLE                         R10 0 0
       38 GETTABLEKS                       R11 R0 K16 ["hostError"]
       40 JUMPIFEQKNIL                     R11 ; [+12]
       42 DUPTABLE                         R13 K22 [{["id"] = "HostActionError", ["severity"] = "Error", ["text"]}]
       43 GETTABLEKS                       R14 R0 K16 ["hostError"]
       45 SETTABLEKS                       R14 R13 K21 ["text"]
       47 FASTCALL2                        TABLE_INSERT R10 R13 ; [+4]
       49 MOVE                             R12 R10
       50 GETIMPORT                        R11 K24 [table.insert]
       52 CALL                             R11 2 0
       53 GETTABLEKS                       R11 R0 K25 ["saveError"]
       55 JUMPIFEQKNIL                     R11 ; [+31]
       57 DUPTABLE                         R13 K27 [{["id"] = "SaveError", ["severity"] = "Error", ["text"]}]
       58 GETTABLEKS                       R16 R0 K25 ["saveError"]
       60 FASTCALL1                        TYPE R16 ; [+2]
       61 GETIMPORT                        R15 K29 [type]
       63 CALL                             R15 1 1
       64 JUMPIFNOTEQKS                    R15 K30 ["string"] ; [+4]
       66 GETTABLEKS                       R14 R0 K25 ["saveError"]
       68 JUMP                             ; [+10]
       69 GETUPVAL                         R15 1
       70 GETTABLEKS                       R15 R15 K26 ["SaveError"]
       72 GETUPVAL                         R16 2
       73 GETTABLEKS                       R16 R16 K31 ["resolve"]
       75 GETUPVAL                         R17 3
       76 ORK                              R18 R15 K32 ["Failed to save form"]
       77 CALL                             R16 2 1
       78 MOVE                             R14 R16
       79 SETTABLEKS                       R14 R13 K21 ["text"]
       81 FASTCALL2                        TABLE_INSERT R10 R13 ; [+4]
       83 MOVE                             R12 R10
       84 GETIMPORT                        R11 K24 [table.insert]
       86 CALL                             R11 2 0
       87 GETTABLEKS                       R11 R6 K33 ["alerts"]
       89 JUMPIF                           R11 ; [+2]
       90 NEWTABLE                         R11 0 0
       92 LOADNIL                          R12
       93 LOADNIL                          R13
       94 FORGPREP                         R11
       95 GETTABLEKS                       R16 R15 K34 ["when"]
       97 JUMPIFEQKB                       R16 FALSE ; [+8]
       99 FASTCALL2                        TABLE_INSERT R10 R15 ; [+5]
      101 MOVE                             R17 R10
      102 MOVE                             R18 R15
      103 GETIMPORT                        R16 K24 [table.insert]
      105 CALL                             R16 2 0
      106 FORGLOOP                         R11 2 ; [-12]
      108 NEWTABLE                         R11 0 0
      110 GETTABLEKS                       R12 R6 K35 ["validate"]
      112 JUMPIF                           R12 ; [+2]
      113 NEWTABLE                         R12 0 0
      115 LOADNIL                          R13
      116 LOADNIL                          R14
      117 FORGPREP                         R12
      118 JUMPIFNOT                        R9 ; [+60]
      119 FASTCALL1                        TYPE R16 ; [+3]
      120 MOVE                             R18 R16
      121 GETIMPORT                        R17 K29 [type]
      123 CALL                             R17 1 1
      124 JUMPIFNOTEQKS                    R17 K3 ["table"] ; [+54]
      126 GETTABLEKS                       R17 R16 K36 ["kind"]
      128 JUMPIFNOTEQKS                    R17 K37 ["Expect"] ; [+50]
      130 GETTABLEKS                       R17 R16 K34 ["when"]
      132 JUMPIFEQKB                       R17 FALSE ; [+46]
      134 GETTABLEKS                       R17 R16 K38 ["that"]
      136 JUMPIFNOTEQKB                    R17 FALSE ; [+42]
      138 GETTABLEKS                       R18 R16 K39 ["messageKey"]
      140 JUMPIFEQKNIL                     R18 ; [+6]
      142 GETUPVAL                         R18 1
      143 GETTABLEKS                       R19 R16 K39 ["messageKey"]
      145 GETTABLE                         R17 R18 R19
      146 JUMP                             ; [+1]
      147 LOADNIL                          R17
      148 JUMPIFEQKNIL                     R17 ; [+8]
      150 GETUPVAL                         R18 2
      151 GETTABLEKS                       R18 R18 K31 ["resolve"]
      153 GETUPVAL                         R19 3
      154 ORK                              R20 R17 K40 ["Invalid value"]
      155 CALL                             R18 2 1
      156 JUMP                             ; [+15]
      157 GETTABLEKS                       R19 R16 K41 ["message"]
      159 JUMPIFEQKNIL                     R19 ; [+11]
      161 GETTABLEKS                       R19 R16 K41 ["message"]
      163 GETUPVAL                         R20 2
      164 GETTABLEKS                       R20 R20 K31 ["resolve"]
      166 GETUPVAL                         R21 3
      167 ORK                              R22 R19 K40 ["Invalid value"]
      168 CALL                             R20 2 1
      169 MOVE                             R18 R20
      170 JUMP                             ; [+1]
      171 LOADK                            R18 K40 ["Invalid value"]
      172 GETTABLEKS                       R19 R16 K42 ["field"]
      174 JUMPIFEQKNIL                     R19 ; [+4]
      176 GETTABLEKS                       R19 R16 K42 ["field"]
      178 SETTABLE                         R18 R11 R19
      179 FORGLOOP                         R12 2 ; [-62]
      181 GETTABLEKS                       R12 R0 K43 ["inputErrors"]
      183 JUMPIF                           R12 ; [+2]
      184 NEWTABLE                         R12 0 0
      186 LOADNIL                          R13
      187 LOADNIL                          R14
      188 FORGPREP                         R12
      189 JUMPIFNOT                        R9 ; [+17]
      190 JUMPIFNOT                        R16 ; [+16]
      191 GETUPVAL                         R17 4
      192 GETTABLEKS                       R18 R6 K44 ["children"]
      194 MOVE                             R19 R15
      195 CALL                             R17 2 1
      196 JUMPIFNOT                        R17 ; [+10]
      197 GETUPVAL                         R17 1
      198 GETTABLEKS                       R17 R17 K45 ["InvalidNumber"]
      200 GETUPVAL                         R18 2
      201 GETTABLEKS                       R18 R18 K31 ["resolve"]
      203 GETUPVAL                         R19 3
      204 ORK                              R20 R17 K46 ["Not a valid number"]
      205 CALL                             R18 2 1
      206 SETTABLE                         R18 R11 R15
      207 FORGLOOP                         R12 2 ; [-19]
      209 NOT                              R12 R9
      210 JUMPIF                           R12 ; [+18]
      211 NOT                              R12 R8
      212 JUMPIF                           R12 ; [+16]
      213 GETUPVAL                         R13 5
      214 GETTABLEKS                       R13 R13 K47 ["expectsPass"]
      216 GETTABLEKS                       R14 R6 K35 ["validate"]
      218 CALL                             R13 1 1
      219 NOT                              R12 R13
      220 JUMPIF                           R12 ; [+8]
      221 GETIMPORT                        R13 K49 [next]
      223 MOVE                             R14 R11
      224 CALL                             R13 1 1
      225 JUMPIFNOTEQKNIL                  R13 ; [+2]
      227 LOADB                            R12 0 +1
      228 LOADB                            R12 1
      229 GETUPVAL                         R13 5
      230 GETTABLEKS                       R13 R13 K50 ["document"]
      232 MOVE                             R14 R6
      233 DUPTABLE                         R15 K56 [{["translate"], ["labels"], ["isSaving"], ["cannotSave"], ["canEdit"], ["isDirty"], ["alerts"], ["hasContent"], ["message"] = }]
      234 GETUPVAL                         R16 3
      235 SETTABLEKS                       R16 R15 K51 ["translate"]
      237 GETUPVAL                         R16 6
      238 SETTABLEKS                       R16 R15 K52 ["labels"]
      240 SETTABLEKS                       R7 R15 K13 ["isSaving"]
      242 SETTABLEKS                       R12 R15 K53 ["cannotSave"]
      244 SETTABLEKS                       R9 R15 K15 ["canEdit"]
      246 SETTABLEKS                       R8 R15 K14 ["isDirty"]
      248 GETUPVAL                         R16 7
      249 MOVE                             R17 R10
      250 CALL                             R16 1 1
      251 SETTABLEKS                       R16 R15 K33 ["alerts"]
      253 GETTABLEKS                       R17 R0 K57 ["loadError"]
      255 JUMPIFEQKNIL                     R17 ; [+2]
      257 LOADB                            R16 0 +1
      258 LOADB                            R16 1
      259 SETTABLEKS                       R16 R15 K54 ["hasContent"]
      261 CALL                             R13 2 1
      262 GETUPVAL                         R14 8
      263 GETTABLEKS                       R15 R13 K58 ["sections"]
      265 MOVE                             R16 R11
      266 CALL                             R14 2 0
      267 RETURN                           R13 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["wire"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 0
        7 MOVE                             R3 R0
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K1 ["value"]
       11 CALL                             R2 2 1
       12 GETUPVAL                         R3 0
       13 MOVE                             R4 R0
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K2 ["isSaving"]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 0
       19 MOVE                             R5 R0
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K3 ["loadError"]
       23 CALL                             R4 2 1
       24 JUMPIFEQKNIL                     R2 ; [+17]
       26 JUMPIFEQKNIL                     R1 ; [+15]
       28 FASTCALL1                        TYPE R1 ; [+3]
       29 MOVE                             R7 R1
       30 GETIMPORT                        R6 K5 [type]
       32 CALL                             R6 1 1
       33 JUMPIFNOTEQKS                    R6 K6 ["table"] ; [+8]
       35 GETUPVAL                         R6 0
       36 MOVE                             R7 R0
       37 MOVE                             R8 R1
       38 LOADK                            R9 K7 ["tree"]
       39 CALL                             R6 3 1
       40 JUMPIFNOTEQKNIL                  R6 ; [+13]
       42 GETUPVAL                         R5 2
       43 GETUPVAL                         R6 0
       44 MOVE                             R7 R0
       45 GETUPVAL                         R8 1
       46 GETTABLEKS                       R8 R8 K8 ["isLoading"]
       48 CALL                             R6 2 1
       49 MOVE                             R7 R3
       50 MOVE                             R8 R4
       51 MOVE                             R9 R1
       52 CALL                             R5 4 1
       53 RETURN                           R5 1
       54 GETUPVAL                         R5 3
       55 DUPTABLE                         R6 K15 [{"wire", "value", "caps", "baseline", "isSaving", "isDirty", "loadError", "saveError", "hostError", "inputErrors"}]
       56 SETTABLEKS                       R1 R6 K0 ["wire"]
       58 SETTABLEKS                       R2 R6 K1 ["value"]
       60 GETUPVAL                         R7 0
       61 MOVE                             R8 R0
       62 GETUPVAL                         R9 1
       63 GETTABLEKS                       R9 R9 K16 ["capabilities"]
       65 CALL                             R7 2 1
       66 SETTABLEKS                       R7 R6 K9 ["caps"]
       68 GETUPVAL                         R7 0
       69 MOVE                             R8 R0
       70 GETUPVAL                         R9 1
       71 GETTABLEKS                       R9 R9 K10 ["baseline"]
       73 CALL                             R7 2 1
       74 SETTABLEKS                       R7 R6 K10 ["baseline"]
       76 SETTABLEKS                       R3 R6 K2 ["isSaving"]
       78 GETUPVAL                         R7 0
       79 MOVE                             R8 R0
       80 GETUPVAL                         R9 1
       81 GETTABLEKS                       R9 R9 K11 ["isDirty"]
       83 CALL                             R7 2 1
       84 SETTABLEKS                       R7 R6 K11 ["isDirty"]
       86 SETTABLEKS                       R4 R6 K3 ["loadError"]
       88 GETUPVAL                         R7 0
       89 MOVE                             R8 R0
       90 GETUPVAL                         R9 1
       91 GETTABLEKS                       R9 R9 K12 ["saveError"]
       93 CALL                             R7 2 1
       94 SETTABLEKS                       R7 R6 K12 ["saveError"]
       96 GETUPVAL                         R7 0
       97 MOVE                             R8 R0
       98 GETUPVAL                         R9 1
       99 GETTABLEKS                       R9 R9 K13 ["hostError"]
      101 CALL                             R7 2 1
      102 SETTABLEKS                       R7 R6 K13 ["hostError"]
      104 GETUPVAL                         R7 0
      105 MOVE                             R8 R0
      106 GETUPVAL                         R9 1
      107 GETTABLEKS                       R9 R9 K14 ["inputErrors"]
      109 CALL                             R7 2 1
      110 SETTABLEKS                       R7 R6 K14 ["inputErrors"]
      112 CALL                             R5 1 1
      113 RETURN                           R5 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["translate"]
        2 GETTABLEKS                       R2 R0 K1 ["labels"]
        4 GETTABLEKS                       R5 R2 K2 ["Message"]
        6 FASTCALL1                        TYPE R5 ; [+2]
        7 GETIMPORT                        R4 K4 [type]
        9 CALL                             R4 1 1
       10 JUMPIFNOTEQKS                    R4 K5 ["table"] ; [+4]
       12 GETTABLEKS                       R3 R2 K2 ["Message"]
       14 JUMP                             ; [+2]
       15 NEWTABLE                         R3 0 0
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R1
       20 NEWCLOSURE                       R5 P1
       21 CAPTURE                          VAL R3
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          VAL R1
       24 DUPCLOSURE                       R6 K6 [PROTO_2]
       25 CAPTURE                          VAL R6
       26 DUPCLOSURE                       R7 K7 [PROTO_3]
       27 CAPTURE                          VAL R7
       28 NEWCLOSURE                       R8 P4
       29 CAPTURE                          VAL R3
       30 CAPTURE                          UPVAL U0
       31 CAPTURE                          VAL R1
       32 NEWCLOSURE                       R9 P5
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          VAL R3
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R6
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R7
       42 GETUPVAL                         R10 3
       43 NEWCLOSURE                       R11 P6
       44 CAPTURE                          UPVAL U4
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R8
       47 CAPTURE                          VAL R9
       48 CALL                             R10 1 1
       49 RETURN                           R10 1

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
       13 GETTABLEKS                       R3 R2 K7 ["use"]
       15 GETTABLEKS                       R4 R2 K8 ["memo"]
       17 GETIMPORT                        R5 K6 [require]
       19 GETTABLEKS                       R6 R0 K9 ["form"]
       21 GETTABLEKS                       R6 R6 K10 ["FormLocalization"]
       23 CALL                             R5 1 1
       24 GETIMPORT                        R6 K6 [require]
       26 GETTABLEKS                       R7 R0 K11 ["layout"]
       28 GETTABLEKS                       R7 R7 K12 ["LayoutEvaluator"]
       30 CALL                             R6 1 1
       31 GETIMPORT                        R7 K6 [require]
       33 GETTABLEKS                       R8 R0 K11 ["layout"]
       35 GETTABLEKS                       R8 R8 K13 ["LayoutMaterialize"]
       37 CALL                             R7 1 1
       38 DUPCLOSURE                       R8 K14 [PROTO_7]
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R6
       41 CAPTURE                          VAL R7
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R3
       44 RETURN                           R8 1
