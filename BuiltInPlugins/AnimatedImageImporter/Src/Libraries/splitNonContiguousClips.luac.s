PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 LOADN                            R2 0
        3 GETTABLEKS                       R3 R0 K0 ["clips"]
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLEKS                       R8 R7 K1 ["number"]
       10 SETTABLE                         R7 R1 R8
       11 GETTABLEKS                       R10 R7 K1 ["number"]
       13 FASTCALL2                        MATH_MAX R2 R10 ; [+4]
       15 MOVE                             R9 R2
       16 GETIMPORT                        R8 K4 [math.max]
       18 CALL                             R8 2 1
       19 MOVE                             R2 R8
       20 FORGLOOP                         R3 2 ; [-13]
       22 NEWTABLE                         R3 0 0
       24 LOADNIL                          R4
       25 LOADNIL                          R5
       26 LOADN                            R8 1
       27 GETTABLEKS                       R9 R0 K5 ["sources"]
       29 LENGTH                           R6 R9
       30 LOADN                            R7 1
       31 FORNPREP                         R6
       32 GETTABLEKS                       R10 R0 K6 ["sourceIndexToClipNumbers"]
       34 GETTABLE                         R9 R10 R8
       35 JUMPIFNOTEQKNIL                  R9 ; [+3]
       37 LOADNIL                          R4
       38 JUMP                             ; [+38]
       39 JUMPIFEQ                         R9 R4 ; [+32]
       41 MOVE                             R4 R9
       42 GETTABLE                         R10 R3 R9
       43 JUMPIFNOT                        R10 ; [+25]
       44 ADDK                             R2 R2 K7 [1]
       45 MOVE                             R5 R2
       46 GETTABLEKS                       R11 R0 K0 ["clips"]
       48 DUPTABLE                         R12 K10 [{"name", "number", "fps"}]
       49 LOADK                            R13 K11 ["Clip %*"]
       50 MOVE                             R15 R2
       51 NAMECALL                         R13 R13 K12 ["format"]
       53 CALL                             R13 2 1
       54 SETTABLEKS                       R13 R12 K8 ["name"]
       56 SETTABLEKS                       R2 R12 K1 ["number"]
       58 GETTABLE                         R13 R1 R9
       59 GETTABLEKS                       R13 R13 K9 ["fps"]
       61 SETTABLEKS                       R13 R12 K9 ["fps"]
       63 FASTCALL2                        TABLE_INSERT R11 R12 ; [+3]
       65 GETIMPORT                        R10 K15 [table.insert]
       67 CALL                             R10 2 0
       68 JUMP                             ; [+3]
       69 LOADB                            R10 1
       70 SETTABLE                         R10 R3 R9
       71 LOADNIL                          R5
       72 JUMPIFEQKNIL                     R5 ; [+4]
       74 GETTABLEKS                       R10 R0 K6 ["sourceIndexToClipNumbers"]
       76 SETTABLE                         R5 R10 R8
       77 FORNLOOP                         R6
       78 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 RETURN                           R2 1
