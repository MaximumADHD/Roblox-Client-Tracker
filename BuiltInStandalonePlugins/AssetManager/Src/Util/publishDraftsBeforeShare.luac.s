PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 NAMECALL                         R0 R0 K0 ["Disconnect"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 2
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R0 R1 ; [+12]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOT                        R1 ; [+1]
        5 RETURN                           R0 0
        6 LOADB                            R1 1
        7 SETUPVAL                         R1 1
        8 GETUPVAL                         R1 2
        9 NAMECALL                         R1 R1 K0 ["Disconnect"]
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 3
       13 CALL                             R1 0 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 1
        2 JUMPIF                           R4 ; [+3]
        3 MOVE                             R4 R3
        4 CALL                             R4 0 0
        5 RETURN                           R0 0
        6 NAMECALL                         R4 R0 K0 ["getItemsCache"]
        8 CALL                             R4 1 1
        9 NAMECALL                         R5 R0 K1 ["getCurrentShownScope"]
       11 CALL                             R5 1 1
       12 NEWTABLE                         R6 0 0
       14 NEWTABLE                         R7 0 0
       16 MOVE                             R8 R1
       17 LOADNIL                          R9
       18 LOADNIL                          R10
       19 FORGPREP                         R8
       20 GETTABLE                         R13 R2 R12
       21 JUMPIFEQKNIL                     R13 ; [+69]
       23 GETTABLEKS                       R16 R5 K2 ["Uid"]
       25 MOVE                             R17 R13
       26 GETUPVAL                         R18 1
       27 GETTABLEKS                       R18 R18 K3 ["AssetInfoField"]
       29 GETTABLEKS                       R18 R18 K4 ["ModerationStatus"]
       31 NAMECALL                         R14 R4 K5 ["getItemField"]
       33 CALL                             R14 4 1
       34 GETTABLEKS                       R17 R5 K2 ["Uid"]
       36 MOVE                             R18 R13
       37 GETUPVAL                         R19 1
       38 GETTABLEKS                       R19 R19 K3 ["AssetInfoField"]
       40 GETTABLEKS                       R19 R19 K6 ["DraftStatus"]
       42 NAMECALL                         R15 R4 K5 ["getItemField"]
       44 CALL                             R15 4 1
       45 GETUPVAL                         R16 1
       46 GETTABLEKS                       R16 R16 K4 ["ModerationStatus"]
       48 GETTABLEKS                       R16 R16 K7 ["Rejected"]
       50 JUMPIFEQ                         R14 R16 ; [+40]
       52 GETUPVAL                         R16 1
       53 GETTABLEKS                       R16 R16 K6 ["DraftStatus"]
       55 GETTABLEKS                       R16 R16 K8 ["Draft"]
       57 JUMPIFNOTEQ                      R15 R16 ; [+33]
       59 GETTABLEKS                       R18 R5 K2 ["Uid"]
       61 MOVE                             R19 R13
       62 GETUPVAL                         R20 1
       63 GETTABLEKS                       R20 R20 K3 ["AssetInfoField"]
       65 GETTABLEKS                       R20 R20 K9 ["VersionNumber"]
       67 NAMECALL                         R16 R4 K5 ["getItemField"]
       69 CALL                             R16 4 1
       70 FASTCALL1                        TYPE R16 ; [+3]
       71 MOVE                             R18 R16
       72 GETIMPORT                        R17 K11 [type]
       74 CALL                             R17 1 1
       75 JUMPIFNOTEQKS                    R17 K12 ["number"] ; [+15]
       77 FASTCALL2                        TABLE_INSERT R6 R12 ; [+5]
       79 MOVE                             R18 R6
       80 MOVE                             R19 R12
       81 GETIMPORT                        R17 K15 [table.insert]
       83 CALL                             R17 2 0
       84 FASTCALL2                        TABLE_INSERT R7 R16 ; [+5]
       86 MOVE                             R18 R7
       87 MOVE                             R19 R16
       88 GETIMPORT                        R17 K15 [table.insert]
       90 CALL                             R17 2 0
       91 FORGLOOP                         R8 2 ; [-72]
       93 LENGTH                           R8 R6
       94 JUMPIFNOTEQKN                    R8 K16 [0] ; [+4]
       96 MOVE                             R8 R3
       97 CALL                             R8 0 0
       98 RETURN                           R0 0
       99 NAMECALL                         R8 R0 K17 ["getPlugin"]
      101 CALL                             R8 1 1
      102 GETUPVAL                         R9 2
      103 LOADB                            R11 0
      104 NAMECALL                         R9 R9 K18 ["GenerateGUID"]
      106 CALL                             R9 2 1
      107 LOADNIL                          R10
      108 LOADB                            R11 0
      109 NEWCLOSURE                       R12 P0
      110 CAPTURE                          REF R11
      111 CAPTURE                          REF R10
      112 CAPTURE                          VAL R3
      113 LOADK                            R15 K19 ["OnPublishForShareFinished"]
      114 NEWCLOSURE                       R16 P1
      115 CAPTURE                          VAL R9
      116 CAPTURE                          REF R11
      117 CAPTURE                          REF R10
      118 CAPTURE                          VAL R3
      119 NAMECALL                         R13 R8 K20 ["OnInvoke"]
      121 CALL                             R13 3 1
      122 MOVE                             R10 R13
      123 GETIMPORT                        R13 K23 [task.delay]
      125 LOADN                            R14 30
      126 MOVE                             R15 R12
      127 CALL                             R13 2 0
      128 LOADK                            R15 K24 ["OnPublishForShare"]
      129 MOVE                             R16 R9
      130 MOVE                             R17 R6
      131 MOVE                             R18 R7
      132 NAMECALL                         R13 R8 K25 ["Invoke"]
      134 CALL                             R13 5 0
      135 CLOSEUPVALS                      R10
      136 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Types"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Src"]
       24 GETTABLEKS                       R4 R4 K12 ["Flags"]
       26 GETTABLEKS                       R4 R4 K13 ["getFFlagAmrPublishDraftsOnShare"]
       28 CALL                             R3 1 1
       29 DUPCLOSURE                       R4 K14 [PROTO_2]
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 RETURN                           R4 1
