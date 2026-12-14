PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["palette"]
        2 GETTABLEKS                       R2 R2 K1 ["Key"]
        4 GETTABLEKS                       R3 R1 K0 ["palette"]
        6 GETTABLEKS                       R3 R3 K1 ["Key"]
        8 JUMPIFEQ                         R2 R3 ; [+3]
       10 LOADB                            R2 0
       11 RETURN                           R2 1
       12 GETTABLEKS                       R2 R0 K2 ["item"]
       14 GETTABLEKS                       R2 R2 K3 ["source"]
       16 GETTABLEKS                       R3 R1 K2 ["item"]
       18 GETTABLEKS                       R3 R3 K3 ["source"]
       20 JUMPIFEQ                         R2 R3 ; [+3]
       22 LOADB                            R2 0
       23 RETURN                           R2 1
       24 GETTABLEKS                       R2 R0 K2 ["item"]
       26 GETTABLEKS                       R2 R2 K3 ["source"]
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R3 R3 K4 ["SOURCE_BUILTIN"]
       31 JUMPIFNOTEQ                      R2 R3 ; [+23]
       33 GETTABLEKS                       R2 R1 K2 ["item"]
       35 GETTABLEKS                       R2 R2 K3 ["source"]
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K4 ["SOURCE_BUILTIN"]
       40 JUMPIFNOTEQ                      R2 R3 ; [+14]
       42 GETTABLEKS                       R3 R0 K2 ["item"]
       44 GETTABLEKS                       R3 R3 K5 ["builtinItem"]
       46 GETTABLEKS                       R4 R1 K2 ["item"]
       48 GETTABLEKS                       R4 R4 K5 ["builtinItem"]
       50 JUMPIFEQ                         R3 R4 ; [+2]
       52 LOADB                            R2 0 +1
       53 LOADB                            R2 1
       54 RETURN                           R2 1
       55 GETTABLEKS                       R2 R0 K2 ["item"]
       57 GETTABLEKS                       R2 R2 K3 ["source"]
       59 GETUPVAL                         R3 0
       60 GETTABLEKS                       R3 R3 K6 ["SOURCE_INSTANCE"]
       62 JUMPIFNOTEQ                      R2 R3 ; [+23]
       64 GETTABLEKS                       R2 R1 K2 ["item"]
       66 GETTABLEKS                       R2 R2 K3 ["source"]
       68 GETUPVAL                         R3 0
       69 GETTABLEKS                       R3 R3 K6 ["SOURCE_INSTANCE"]
       71 JUMPIFNOTEQ                      R2 R3 ; [+14]
       73 GETTABLEKS                       R3 R0 K2 ["item"]
       75 GETTABLEKS                       R3 R3 K7 ["instance"]
       77 GETTABLEKS                       R4 R1 K2 ["item"]
       79 GETTABLEKS                       R4 R4 K7 ["instance"]
       81 JUMPIFEQ                         R3 R4 ; [+2]
       83 LOADB                            R2 0 +1
       84 LOADB                            R2 1
       85 RETURN                           R2 1
       86 GETTABLEKS                       R2 R0 K2 ["item"]
       88 GETTABLEKS                       R2 R2 K3 ["source"]
       90 GETUPVAL                         R3 0
       91 GETTABLEKS                       R3 R3 K8 ["SOURCE_MARKETPLACE"]
       93 JUMPIFNOTEQ                      R2 R3 ; [+21]
       95 GETTABLEKS                       R2 R1 K2 ["item"]
       97 GETTABLEKS                       R2 R2 K3 ["source"]
       99 GETUPVAL                         R3 0
      100 GETTABLEKS                       R3 R3 K8 ["SOURCE_MARKETPLACE"]
      102 JUMPIFNOTEQ                      R2 R3 ; [+12]
      104 GETUPVAL                         R2 1
      105 GETTABLEKS                       R3 R0 K2 ["item"]
      107 GETTABLEKS                       R3 R3 K9 ["marketplaceItem"]
      109 GETTABLEKS                       R4 R1 K2 ["item"]
      111 GETTABLEKS                       R4 R4 K9 ["marketplaceItem"]
      113 CALL                             R2 2 -1
      114 RETURN                           R2 -1
      115 GETIMPORT                        R2 K11 [error]
      117 LOADK                            R3 K12 ["Unknown item source: %*"]
      118 GETTABLEKS                       R5 R0 K2 ["item"]
      120 GETTABLEKS                       R5 R5 K3 ["source"]
      122 NAMECALL                         R3 R3 K13 ["format"]
      124 CALL                             R3 2 1
      125 CALL                             R2 1 0
      126 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Constants"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Types"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Src"]
       27 GETTABLEKS                       R4 R4 K7 ["Util"]
       29 GETTABLEKS                       R4 R4 K10 ["shallowEqual"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K11 [PROTO_0]
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R3
       35 RETURN                           R4 1
