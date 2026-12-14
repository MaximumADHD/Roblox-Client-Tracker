PROTO_0:
        0 LOADNIL                          R1
        1 GETTABLEKS                       R2 R0 K0 ["item"]
        3 GETTABLEKS                       R2 R2 K1 ["source"]
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["SOURCE_BUILTIN"]
        8 JUMPIFNOTEQ                      R2 R3 ; [+32]
       10 DUPTABLE                         R2 K4 [{"source", "builtinItem"}]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K2 ["SOURCE_BUILTIN"]
       14 SETTABLEKS                       R3 R2 K1 ["source"]
       16 GETTABLEKS                       R4 R0 K5 ["palette"]
       18 GETTABLEKS                       R4 R4 K6 ["Serializer"]
       20 JUMPIFNOT                        R4 ; [+12]
       21 GETTABLEKS                       R3 R0 K5 ["palette"]
       23 GETTABLEKS                       R3 R3 K6 ["Serializer"]
       25 GETTABLEKS                       R3 R3 K7 ["serialize"]
       27 GETTABLEKS                       R4 R0 K0 ["item"]
       29 GETTABLEKS                       R4 R4 K3 ["builtinItem"]
       31 CALL                             R3 1 1
       32 JUMP                             ; [+4]
       33 GETTABLEKS                       R3 R0 K0 ["item"]
       35 GETTABLEKS                       R3 R3 K3 ["builtinItem"]
       37 SETTABLEKS                       R3 R2 K3 ["builtinItem"]
       39 MOVE                             R1 R2
       40 JUMP                             ; [+59]
       41 GETTABLEKS                       R2 R0 K0 ["item"]
       43 GETTABLEKS                       R2 R2 K1 ["source"]
       45 GETUPVAL                         R3 0
       46 GETTABLEKS                       R3 R3 K8 ["SOURCE_INSTANCE"]
       48 JUMPIFNOTEQ                      R2 R3 ; [+17]
       50 DUPTABLE                         R2 K10 [{"source", "key"}]
       51 GETUPVAL                         R3 0
       52 GETTABLEKS                       R3 R3 K8 ["SOURCE_INSTANCE"]
       54 SETTABLEKS                       R3 R2 K1 ["source"]
       56 GETTABLEKS                       R3 R0 K0 ["item"]
       58 GETTABLEKS                       R3 R3 K11 ["instance"]
       60 GETTABLEKS                       R3 R3 K12 ["Name"]
       62 SETTABLEKS                       R3 R2 K9 ["key"]
       64 MOVE                             R1 R2
       65 JUMP                             ; [+34]
       66 GETTABLEKS                       R2 R0 K0 ["item"]
       68 GETTABLEKS                       R2 R2 K1 ["source"]
       70 GETUPVAL                         R3 0
       71 GETTABLEKS                       R3 R3 K13 ["SOURCE_MARKETPLACE"]
       73 JUMPIFNOTEQ                      R2 R3 ; [+15]
       75 DUPTABLE                         R2 K15 [{"source", "marketplaceItem"}]
       76 GETUPVAL                         R3 0
       77 GETTABLEKS                       R3 R3 K13 ["SOURCE_MARKETPLACE"]
       79 SETTABLEKS                       R3 R2 K1 ["source"]
       81 GETTABLEKS                       R3 R0 K0 ["item"]
       83 GETTABLEKS                       R3 R3 K14 ["marketplaceItem"]
       85 SETTABLEKS                       R3 R2 K14 ["marketplaceItem"]
       87 MOVE                             R1 R2
       88 JUMP                             ; [+11]
       89 GETIMPORT                        R2 K17 [error]
       91 LOADK                            R3 K18 ["Unknown item source in serialization: %*"]
       92 GETTABLEKS                       R5 R0 K0 ["item"]
       94 GETTABLEKS                       R5 R5 K1 ["source"]
       96 NAMECALL                         R3 R3 K19 ["format"]
       98 CALL                             R3 2 1
       99 CALL                             R2 1 0
      100 DUPTABLE                         R2 K21 [{"palette", "item", "isHidden"}]
      101 GETTABLEKS                       R3 R0 K5 ["palette"]
      103 GETTABLEKS                       R3 R3 K22 ["Key"]
      105 SETTABLEKS                       R3 R2 K5 ["palette"]
      107 SETTABLEKS                       R1 R2 K0 ["item"]
      109 GETTABLEKS                       R3 R0 K20 ["isHidden"]
      111 SETTABLEKS                       R3 R2 K20 ["isHidden"]
      113 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["map"]
        4 MOVE                             R4 R0
        5 DUPCLOSURE                       R5 K1 [PROTO_0]
        6 CAPTURE                          UPVAL U2
        7 CALL                             R3 2 -1
        8 NAMECALL                         R1 R1 K2 ["JSONEncode"]
       10 CALL                             R1 -1 -1
       11 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R1 K0 ["palette"]
        3 CALL                             R2 1 1
        4 JUMPIFNOTEQKNIL                  R2 ; [+3]
        6 LOADNIL                          R3
        7 RETURN                           R3 1
        8 JUMPIFNOTEQKNIL                  R2 ; [+2]
       10 LOADB                            R4 0 +1
       11 LOADB                            R4 1
       12 GETUPVAL                         R5 1
       13 GETTABLEKS                       R5 R5 K1 ["LUAU_ANALYZE_ERROR"]
       15 FASTCALL2                        ASSERT R4 R5 ; [+3]
       17 GETIMPORT                        R3 K3 [assert]
       19 CALL                             R3 2 0
       20 LOADNIL                          R3
       21 GETTABLEKS                       R4 R1 K4 ["item"]
       23 GETTABLEKS                       R4 R4 K5 ["source"]
       25 GETUPVAL                         R5 1
       26 GETTABLEKS                       R5 R5 K6 ["SOURCE_BUILTIN"]
       28 JUMPIFNOTEQ                      R4 R5 ; [+28]
       30 DUPTABLE                         R4 K8 [{"source", "builtinItem"}]
       31 GETUPVAL                         R5 1
       32 GETTABLEKS                       R5 R5 K6 ["SOURCE_BUILTIN"]
       34 SETTABLEKS                       R5 R4 K5 ["source"]
       36 GETTABLEKS                       R6 R2 K9 ["Serializer"]
       38 JUMPIFNOT                        R6 ; [+10]
       39 GETTABLEKS                       R5 R2 K9 ["Serializer"]
       41 GETTABLEKS                       R5 R5 K10 ["deserialize"]
       43 GETTABLEKS                       R6 R1 K4 ["item"]
       45 GETTABLEKS                       R6 R6 K7 ["builtinItem"]
       47 CALL                             R5 1 1
       48 JUMP                             ; [+4]
       49 GETTABLEKS                       R5 R1 K4 ["item"]
       51 GETTABLEKS                       R5 R5 K7 ["builtinItem"]
       53 SETTABLEKS                       R5 R4 K7 ["builtinItem"]
       55 MOVE                             R3 R4
       56 JUMP                             ; [+79]
       57 GETTABLEKS                       R4 R1 K4 ["item"]
       59 GETTABLEKS                       R4 R4 K5 ["source"]
       61 GETUPVAL                         R5 1
       62 GETTABLEKS                       R5 R5 K11 ["SOURCE_INSTANCE"]
       64 JUMPIFNOTEQ                      R4 R5 ; [+23]
       66 GETUPVAL                         R4 2
       67 GETTABLEKS                       R6 R1 K4 ["item"]
       69 GETTABLEKS                       R6 R6 K12 ["key"]
       71 NAMECALL                         R4 R4 K13 ["FindFirstChild"]
       73 CALL                             R4 2 1
       74 JUMPIFNOTEQKNIL                  R4 ; [+3]
       76 LOADNIL                          R5
       77 RETURN                           R5 1
       78 DUPTABLE                         R5 K15 [{"source", "instance"}]
       79 GETUPVAL                         R6 1
       80 GETTABLEKS                       R6 R6 K11 ["SOURCE_INSTANCE"]
       82 SETTABLEKS                       R6 R5 K5 ["source"]
       84 SETTABLEKS                       R4 R5 K14 ["instance"]
       86 MOVE                             R3 R5
       87 JUMP                             ; [+48]
       88 GETTABLEKS                       R4 R1 K4 ["item"]
       90 GETTABLEKS                       R4 R4 K5 ["source"]
       92 GETUPVAL                         R5 1
       93 GETTABLEKS                       R5 R5 K16 ["SOURCE_MARKETPLACE"]
       95 JUMPIFNOTEQ                      R4 R5 ; [+29]
       97 GETUPVAL                         R4 3
       98 JUMPIF                           R4 ; [+2]
       99 LOADNIL                          R4
      100 RETURN                           R4 1
      101 GETUPVAL                         R4 4
      102 GETTABLEKS                       R4 R4 K17 ["extractUniqueId"]
      104 GETTABLEKS                       R5 R1 K4 ["item"]
      106 GETTABLEKS                       R5 R5 K18 ["marketplaceItem"]
      108 CALL                             R4 1 1
      109 GETUPVAL                         R5 3
      110 FASTCALL1                        TOSTRING R4 ; [+3]
      111 MOVE                             R8 R4
      112 GETIMPORT                        R7 K20 [tostring]
      114 CALL                             R7 1 1
      115 NAMECALL                         R5 R5 K13 ["FindFirstChild"]
      117 CALL                             R5 2 1
      118 JUMPIFNOTEQKNIL                  R5 ; [+3]
      120 LOADNIL                          R6
      121 RETURN                           R6 1
      122 GETTABLEKS                       R3 R1 K4 ["item"]
      124 JUMP                             ; [+11]
      125 GETIMPORT                        R4 K22 [error]
      127 LOADK                            R5 K23 ["Unknown item source in deserialization: %*"]
      128 GETTABLEKS                       R7 R1 K4 ["item"]
      130 GETTABLEKS                       R7 R7 K5 ["source"]
      132 NAMECALL                         R5 R5 K24 ["format"]
      134 CALL                             R5 2 1
      135 CALL                             R4 1 0
      136 DUPTABLE                         R4 K26 [{"palette", "item", "isHidden"}]
      137 SETTABLEKS                       R2 R4 K0 ["palette"]
      139 SETTABLEKS                       R3 R4 K4 ["item"]
      141 GETTABLEKS                       R5 R1 K25 ["isHidden"]
      143 SETTABLEKS                       R5 R4 K25 ["isHidden"]
      145 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["JSONDecode"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["collectArray"]
        8 MOVE                             R3 R1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U6
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_4:
        0 DUPTABLE                         R2 K2 [{"serialize", "deserialize"}]
        1 DUPCLOSURE                       R3 K3 [PROTO_1]
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 SETTABLEKS                       R3 R2 K0 ["serialize"]
        7 NEWCLOSURE                       R3 P1
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U4
       15 SETTABLEKS                       R3 R2 K1 ["deserialize"]
       17 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AvatarCompatibilityPreviewer"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Dash"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["Constants"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K15 ["Types"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K12 ["Src"]
       40 GETTABLEKS                       R6 R6 K13 ["Util"]
       42 GETTABLEKS                       R6 R6 K16 ["getPaletteFromKey"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K9 [require]
       47 GETTABLEKS                       R7 R1 K12 ["Src"]
       49 GETTABLEKS                       R7 R7 K13 ["Util"]
       51 GETTABLEKS                       R7 R7 K17 ["MarketplaceCatalogUtils"]
       53 CALL                             R6 1 1
       54 NEWTABLE                         R7 0 0
       56 DUPCLOSURE                       R8 K18 [PROTO_4]
       57 CAPTURE                          VAL R0
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R6
       62 SETTABLEKS                       R8 R7 K19 ["createEquippedItemsSerializer"]
       64 RETURN                           R7 1
