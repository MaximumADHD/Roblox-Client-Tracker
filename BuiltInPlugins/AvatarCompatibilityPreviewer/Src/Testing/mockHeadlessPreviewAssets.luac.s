PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["LoadLocalAsset"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+2]
        8 JUMPIFNOTEQKNIL                  R2 ; [+3]
       10 LOADB                            R3 0
       11 RETURN                           R3 1
       12 NAMECALL                         R3 R2 K2 ["Destroy"]
       14 CALL                             R3 1 0
       15 LOADB                            R3 1
       16 RETURN                           R3 1

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 DUPCLOSURE                       R0 K0 [PROTO_2]
        1 RETURN                           R0 1

PROTO_4:
        0 DUPCLOSURE                       R0 K0 [PROTO_3]
        1 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 LOADK                            R1 K1 ["Frame"]
        4 DUPTABLE                         R2 K5 [{["BackgroundTransparency"] = 1, ["Size"]}]
        5 GETIMPORT                        R3 K8 [UDim2.fromScale]
        7 LOADN                            R4 1
        8 LOADN                            R5 1
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K4 ["Size"]
       12 CALL                             R0 2 -1
       13 RETURN                           R0 -1

PROTO_6:
        0 DUPCLOSURE                       R0 K0 [PROTO_5]
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["InsertService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AvatarCompatibilityPreviewer"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Dev"]
       19 GETTABLEKS                       R3 R3 K12 ["JestGlobals"]
       21 CALL                             R2 1 1
       22 GETTABLEKS                       R3 R2 K13 ["jest"]
       24 GETIMPORT                        R4 K9 [require]
       26 GETTABLEKS                       R5 R1 K10 ["Packages"]
       28 GETTABLEKS                       R5 R5 K14 ["React"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K9 [require]
       33 GETTABLEKS                       R6 R1 K15 ["Src"]
       35 GETTABLEKS                       R6 R6 K16 ["Util"]
       37 GETTABLEKS                       R6 R6 K17 ["Constants"]
       39 CALL                             R5 1 1
       40 DUPCLOSURE                       R6 K18 [PROTO_1]
       41 CAPTURE                          VAL R0
       42 GETTABLEKS                       R9 R5 K19 ["PEDESTAL_PATH"]
       44 NEWCLOSURE                       R11 P1
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R9
       47 FASTPCALL                        pcall 1 ; [+2]
       48 GETIMPORT                        R10 K21 [pcall]
       50 CALL                             R10 1 2
       51 JUMPIFNOT                        R10 ; [+2]
       52 JUMPIFNOTEQKNIL                  R11 ; [+3]
       54 LOADB                            R8 0
       55 JUMP                             ; [+4]
       56 NAMECALL                         R12 R11 K22 ["Destroy"]
       58 CALL                             R12 1 0
       59 LOADB                            R8 1
       60 JUMPIFNOT                        R8 ; [+18]
       61 GETTABLEKS                       R9 R5 K23 ["BODY_PREVIEW_PATH"]
       63 NEWCLOSURE                       R11 P1
       64 CAPTURE                          VAL R0
       65 CAPTURE                          VAL R9
       66 FASTPCALL                        pcall 1 ; [+2]
       67 GETIMPORT                        R10 K21 [pcall]
       69 CALL                             R10 1 2
       70 JUMPIFNOT                        R10 ; [+2]
       71 JUMPIFNOTEQKNIL                  R11 ; [+3]
       73 LOADB                            R8 0
       74 JUMP                             ; [+4]
       75 NAMECALL                         R12 R11 K22 ["Destroy"]
       77 CALL                             R12 1 0
       78 LOADB                            R8 1
       79 NOT                              R7 R8
       80 JUMPIFNOT                        R7 ; [+21]
       81 GETTABLEKS                       R8 R3 K24 ["mock"]
       83 GETTABLEKS                       R9 R1 K15 ["Src"]
       85 GETTABLEKS                       R9 R9 K16 ["Util"]
       87 GETTABLEKS                       R9 R9 K25 ["addPlatform"]
       89 DUPCLOSURE                       R10 K26 [PROTO_4]
       90 CALL                             R8 2 0
       91 GETTABLEKS                       R8 R3 K24 ["mock"]
       93 GETTABLEKS                       R9 R1 K15 ["Src"]
       95 GETTABLEKS                       R9 R9 K27 ["Components"]
       97 GETTABLEKS                       R9 R9 K28 ["AnimationPreview"]
       99 DUPCLOSURE                       R10 K29 [PROTO_6]
      100 CAPTURE                          VAL R4
      101 CALL                             R8 2 0
      102 DUPTABLE                         R8 K31 [{"stubbed"}]
      103 SETTABLEKS                       R7 R8 K30 ["stubbed"]
      105 RETURN                           R8 1
