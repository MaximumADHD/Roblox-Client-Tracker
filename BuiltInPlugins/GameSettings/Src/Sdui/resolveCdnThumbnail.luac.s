PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 SETUPVAL                         R0 1
        6 GETUPVAL                         R1 2
        7 NAMECALL                         R1 R1 K0 ["Fire"]
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R0 R2 ; [+11]
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+1]
        5 RETURN                           R0 0
        6 LOADB                            R2 1
        7 SETUPVAL                         R2 1
        8 SETUPVAL                         R1 2
        9 GETUPVAL                         R2 3
       10 NAMECALL                         R2 R2 K0 ["Fire"]
       12 CALL                             R2 1 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R3 K2 [string.match]
        2 MOVE                             R4 R0
        3 LOADK                            R5 K3 ["^https://"]
        4 CALL                             R3 2 1
        5 JUMPIF                           R3 ; [+1]
        6 RETURN                           R0 1
        7 GETUPVAL                         R4 0
        8 GETTABLE                         R3 R4 R0
        9 JUMPIFEQKNIL                     R3 ; [+2]
       11 RETURN                           R3 1
       12 MOVE                             R4 R2
       13 JUMPIF                           R4 ; [+6]
       14 GETIMPORT                        R4 K5 [game]
       16 LOADK                            R6 K6 ["StartPageService"]
       17 NAMECALL                         R4 R4 K7 ["GetService"]
       19 CALL                             R4 2 1
       20 GETIMPORT                        R5 K10 [Instance.new]
       22 LOADK                            R6 K11 ["BindableEvent"]
       23 CALL                             R5 1 1
       24 LOADNIL                          R6
       25 LOADB                            R7 0
       26 NEWCLOSURE                       R8 P0
       27 CAPTURE                          REF R7
       28 CAPTURE                          REF R6
       29 CAPTURE                          VAL R5
       30 GETTABLEKS                       R9 R4 K12 ["ImageImportedSignal"]
       32 NEWCLOSURE                       R11 P1
       33 CAPTURE                          VAL R0
       34 CAPTURE                          REF R7
       35 CAPTURE                          REF R6
       36 CAPTURE                          VAL R5
       37 NAMECALL                         R9 R9 K13 ["Connect"]
       39 CALL                             R9 2 1
       40 GETIMPORT                        R10 K16 [task.delay]
       42 LOADN                            R11 8
       43 MOVE                             R12 R8
       44 CALL                             R10 2 0
       45 GETTABLEKS                       R11 R4 K17 ["generateTempUrlInContentProvider"]
       47 MOVE                             R12 R4
       48 MOVE                             R13 R0
       49 FASTPCALL                        pcall 3 ; [+2]
       50 GETIMPORT                        R10 K19 [pcall]
       52 CALL                             R10 3 1
       53 JUMPIF                           R10 ; [+9]
       54 JUMPIF                           R7 ; [+8]
       55 JUMPIFNOT                        R7 ; [+1]
       56 JUMP                             ; [+12]
       57 LOADB                            R7 1
       58 LOADNIL                          R6
       59 NAMECALL                         R11 R5 K20 ["Fire"]
       61 CALL                             R11 1 0
       62 JUMP                             ; [+6]
       63 JUMPIF                           R7 ; [+5]
       64 GETTABLEKS                       R11 R5 K21 ["Event"]
       66 NAMECALL                         R11 R11 K22 ["Wait"]
       68 CALL                             R11 1 0
       69 NAMECALL                         R11 R9 K23 ["Disconnect"]
       71 CALL                             R11 1 0
       72 NAMECALL                         R11 R5 K24 ["Destroy"]
       74 CALL                             R11 1 0
       75 FASTCALL1                        TYPE R6 ; [+3]
       76 MOVE                             R12 R6
       77 GETIMPORT                        R11 K26 [type]
       79 CALL                             R11 1 1
       80 JUMPIFNOTEQKS                    R11 K0 ["string"] ; [+7]
       82 JUMPIFEQKS                       R6 K27 [""] ; [+5]
       84 GETUPVAL                         R11 0
       85 SETTABLE                         R6 R11 R0
       86 CLOSEUPVALS                      R6
       87 RETURN                           R6 1
       88 LOADK                            R11 K28 ["rbxthumb://type=GameThumbnail&id=%*&w=768&h=432"]
       89 MOVE                             R13 R1
       90 NAMECALL                         R11 R11 K29 ["format"]
       92 CALL                             R11 2 1
       93 CLOSEUPVALS                      R6
       94 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 0
        3 DUPCLOSURE                       R1 K0 [PROTO_2]
        4 CAPTURE                          VAL R0
        5 RETURN                           R1 1
