PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["item"]
        2 GETTABLEKS                       R3 R3 K1 ["source"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K2 ["SOURCE_INSTANCE"]
        7 JUMPIFEQ                         R3 R4 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 FASTCALL2K                       ASSERT R2 K3 ; [+4]
       13 LOADK                            R3 K3 ["Non-user item passed to findUserItemName"]
       14 GETIMPORT                        R1 K5 [assert]
       16 CALL                             R1 2 0
       17 GETTABLEKS                       R1 R0 K0 ["item"]
       19 GETTABLEKS                       R1 R1 K6 ["instance"]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K7 ["REFERENCE_VALUE_NAME"]
       24 NAMECALL                         R1 R1 K8 ["FindFirstChild"]
       26 CALL                             R1 2 1
       27 JUMPIFEQKNIL                     R1 ; [+15]
       29 LOADK                            R4 K9 ["ObjectValue"]
       30 NAMECALL                         R2 R1 K10 ["IsA"]
       32 CALL                             R2 2 1
       33 JUMPIFNOT                        R2 ; [+9]
       34 GETTABLEKS                       R2 R1 K11 ["Value"]
       36 JUMPIFEQKNIL                     R2 ; [+6]
       38 GETTABLEKS                       R2 R1 K11 ["Value"]
       40 GETTABLEKS                       R2 R2 K12 ["Name"]
       42 RETURN                           R2 1
       43 LOADNIL                          R2
       44 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["id"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useContext"]
        7 GETUPVAL                         R3 2
        8 CALL                             R2 1 1
        9 GETTABLEKS                       R3 R0 K2 ["item"]
       11 GETTABLEKS                       R3 R3 K3 ["source"]
       13 GETUPVAL                         R4 3
       14 GETTABLEKS                       R4 R4 K4 ["SOURCE_MARKETPLACE"]
       16 JUMPIFNOTEQ                      R3 R4 ; [+13]
       18 GETTABLEKS                       R3 R2 K5 ["getItemData"]
       20 GETTABLEKS                       R4 R0 K2 ["item"]
       22 GETTABLEKS                       R4 R4 K6 ["marketplaceItem"]
       24 CALL                             R3 1 1
       25 MOVE                             R4 R3
       26 JUMPIFNOT                        R4 ; [+2]
       27 GETTABLEKS                       R4 R3 K7 ["name"]
       29 RETURN                           R4 1
       30 GETTABLEKS                       R3 R0 K2 ["item"]
       32 GETTABLEKS                       R3 R3 K3 ["source"]
       34 GETUPVAL                         R4 3
       35 GETTABLEKS                       R4 R4 K8 ["SOURCE_BUILTIN"]
       37 JUMPIFEQ                         R3 R4 ; [+46]
       39 GETTABLEKS                       R6 R0 K2 ["item"]
       41 GETTABLEKS                       R6 R6 K3 ["source"]
       43 GETUPVAL                         R7 3
       44 GETTABLEKS                       R7 R7 K9 ["SOURCE_INSTANCE"]
       46 JUMPIFEQ                         R6 R7 ; [+2]
       48 LOADB                            R5 0 +1
       49 LOADB                            R5 1
       50 FASTCALL2K                       ASSERT R5 K10 ; [+4]
       52 LOADK                            R6 K10 ["Non-user item passed to findUserItemName"]
       53 GETIMPORT                        R4 K12 [assert]
       55 CALL                             R4 2 0
       56 GETTABLEKS                       R4 R0 K2 ["item"]
       58 GETTABLEKS                       R4 R4 K13 ["instance"]
       60 GETUPVAL                         R6 3
       61 GETTABLEKS                       R6 R6 K14 ["REFERENCE_VALUE_NAME"]
       63 NAMECALL                         R4 R4 K15 ["FindFirstChild"]
       65 CALL                             R4 2 1
       66 JUMPIFEQKNIL                     R4 ; [+15]
       68 LOADK                            R7 K16 ["ObjectValue"]
       69 NAMECALL                         R5 R4 K17 ["IsA"]
       71 CALL                             R5 2 1
       72 JUMPIFNOT                        R5 ; [+9]
       73 GETTABLEKS                       R5 R4 K18 ["Value"]
       75 JUMPIFEQKNIL                     R5 ; [+6]
       77 GETTABLEKS                       R3 R4 K18 ["Value"]
       79 GETTABLEKS                       R3 R3 K19 ["Name"]
       81 RETURN                           R3 1
       82 LOADNIL                          R3
       83 RETURN                           R3 1
       84 GETTABLEKS                       R5 R0 K2 ["item"]
       86 GETTABLEKS                       R5 R5 K3 ["source"]
       88 GETUPVAL                         R6 3
       89 GETTABLEKS                       R6 R6 K8 ["SOURCE_BUILTIN"]
       91 JUMPIFEQ                         R5 R6 ; [+2]
       93 LOADB                            R4 0 +1
       94 LOADB                            R4 1
       95 GETUPVAL                         R5 3
       96 GETTABLEKS                       R5 R5 K20 ["LUAU_ANALYZE_ERROR"]
       98 FASTCALL2                        ASSERT R4 R5 ; [+3]
      100 GETIMPORT                        R3 K12 [assert]
      102 CALL                             R3 2 0
      103 GETTABLEKS                       R3 R0 K2 ["item"]
      105 GETTABLEKS                       R3 R3 K21 ["builtinItem"]
      107 GETTABLEKS                       R5 R0 K2 ["item"]
      109 GETTABLEKS                       R5 R5 K21 ["builtinItem"]
      111 FASTCALL1                        TYPEOF R5 ; [+2]
      112 GETIMPORT                        R4 K23 [typeof]
      114 CALL                             R4 1 1
      115 JUMPIFNOTEQKS                    R4 K24 ["number"] ; [+6]
      117 GETTABLEKS                       R4 R0 K2 ["item"]
      119 GETTABLEKS                       R3 R4 K21 ["builtinItem"]
      121 JUMP                             ; [+45]
      122 GETTABLEKS                       R5 R0 K2 ["item"]
      124 GETTABLEKS                       R5 R5 K21 ["builtinItem"]
      126 FASTCALL1                        TYPEOF R5 ; [+2]
      127 GETIMPORT                        R4 K23 [typeof]
      129 CALL                             R4 1 1
      130 JUMPIFNOTEQKS                    R4 K25 ["Color3"] ; [+4]
      132 LOADNIL                          R4
      133 CLOSEUPVALS                      R3
      134 RETURN                           R4 1
      135 GETTABLEKS                       R5 R0 K2 ["item"]
      137 GETTABLEKS                       R5 R5 K21 ["builtinItem"]
      139 FASTCALL1                        TYPEOF R5 ; [+2]
      140 GETIMPORT                        R4 K23 [typeof]
      142 CALL                             R4 1 1
      143 JUMPIFNOTEQKS                    R4 K26 ["table"] ; [+20]
      145 GETTABLEKS                       R4 R0 K2 ["item"]
      147 GETTABLEKS                       R4 R4 K21 ["builtinItem"]
      149 GETTABLEKS                       R4 R4 K27 ["left"]
      151 JUMPIFEQKNIL                     R4 ; [+8]
      153 GETTABLEKS                       R4 R0 K2 ["item"]
      155 GETTABLEKS                       R4 R4 K21 ["builtinItem"]
      157 GETTABLEKS                       R3 R4 K27 ["left"]
      159 JUMP                             ; [+7]
      160 LOADNIL                          R4
      161 CLOSEUPVALS                      R3
      162 RETURN                           R4 1
      163 JUMP                             ; [+3]
      164 LOADNIL                          R4
      165 CLOSEUPVALS                      R3
      166 RETURN                           R4 1
      167 LOADK                            R4 K28 ["%*_%*"]
      168 GETTABLEKS                       R6 R0 K29 ["palette"]
      170 GETTABLEKS                       R6 R6 K30 ["Key"]
      172 MOVE                             R7 R3
      173 NAMECALL                         R4 R4 K31 ["format"]
      175 CALL                             R4 3 1
      176 GETUPVAL                         R5 4
      177 GETUPVAL                         R6 5
      178 GETTABLEKS                       R6 R6 K32 ["allItems"]
      180 NEWCLOSURE                       R7 P0
      181 CAPTURE                          REF R3
      182 CALL                             R5 2 1
      183 LOADK                            R9 K33 ["ItemNames2"]
      184 MOVE                             R10 R4
      185 NAMECALL                         R7 R1 K34 ["getText"]
      187 CALL                             R7 3 1
      188 JUMPIFNOT                        R5 ; [+11]
      189 GETTABLEKS                       R9 R5 K35 ["accessoryType"]
      191 JUMPIFNOTEQKS                    R9 K36 ["rigid"] ; [+8]
      193 LOADK                            R8 K37 [" (%*)"]
      194 GETTABLEKS                       R10 R5 K38 ["attachment"]
      196 NAMECALL                         R8 R8 K31 ["format"]
      198 CALL                             R8 2 1
      199 JUMP                             ; [+1]
      200 LOADK                            R8 K39 [""]
      201 CONCAT                           R6 R7 R8
      202 MOVE                             R9 R4
      203 NAMECALL                         R7 R6 K40 ["match"]
      205 CALL                             R7 2 1
      206 JUMPIFNOT                        R7 ; [+3]
      207 LOADNIL                          R7
      208 CLOSEUPVALS                      R3
      209 RETURN                           R7 1
      210 CLOSEUPVALS                      R3
      211 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Types"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K9 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Resources"]
       34 GETTABLEKS                       R5 R5 K12 ["BuiltinItems"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K9 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Util"]
       43 GETTABLEKS                       R6 R6 K14 ["Constants"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K9 ["Src"]
       50 GETTABLEKS                       R7 R7 K13 ["Util"]
       52 GETTABLEKS                       R7 R7 K15 ["find"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K9 ["Src"]
       59 GETTABLEKS                       R8 R8 K16 ["Components"]
       61 GETTABLEKS                       R8 R8 K17 ["MarketplaceCatalogContext"]
       63 CALL                             R7 1 1
       64 GETTABLEKS                       R8 R1 K18 ["ContextServices"]
       66 GETTABLEKS                       R8 R8 K19 ["Localization"]
       68 DUPCLOSURE                       R9 K20 [PROTO_0]
       69 CAPTURE                          VAL R5
       70 DUPCLOSURE                       R10 K21 [PROTO_2]
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R4
       77 RETURN                           R10 1
