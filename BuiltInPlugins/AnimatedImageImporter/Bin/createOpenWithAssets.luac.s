PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["filename"]
        2 GETTABLEKS                       R4 R1 K0 ["filename"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 LOADN                            R3 8
        3 FASTPCALL                        pcall 3 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 3 2
        7 LOADB                            R2 0
        8 SETUPVAL                         R2 2
        9 JUMPIF                           R0 ; [+13]
       10 GETIMPORT                        R2 K3 [warn]
       12 LOADK                            R3 K4 ["Couldn't open assets to import: %*"]
       13 MOVE                             R5 R1
       14 NAMECALL                         R3 R3 K5 ["format"]
       16 CALL                             R3 2 1
       17 CALL                             R2 1 0
       18 GETUPVAL                         R2 3
       19 DUPTABLE                         R3 K8 [{["type"] = "none"}]
       20 DUPTABLE                         R4 K10 [{["type"] = "openFailed"}]
       21 CALL                             R2 2 0
       22 RETURN                           R0 0
       23 JUMPIFNOTEQKNIL                  R1 ; [+6]
       25 GETUPVAL                         R2 3
       26 DUPTABLE                         R3 K8 [{["type"] = "none"}]
       27 DUPTABLE                         R4 K12 [{["type"] = "noImages"}]
       28 CALL                             R2 2 0
       29 RETURN                           R0 0
       30 GETUPVAL                         R2 3
       31 MOVE                             R3 R1
       32 CALL                             R2 1 0
       33 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 MOVE                             R3 R0
        5 NAMECALL                         R1 R1 K0 ["JSONDecode"]
        7 CALL                             R1 2 1
        8 LOADB                            R3 0
        9 FASTCALL1                        TYPE R1 ; [+3]
       10 MOVE                             R5 R1
       11 GETIMPORT                        R4 K2 [type]
       13 CALL                             R4 1 1
       14 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+11]
       16 GETTABLEKS                       R5 R1 K4 ["Assets"]
       18 FASTCALL1                        TYPE R5 ; [+2]
       19 GETIMPORT                        R4 K2 [type]
       21 CALL                             R4 1 1
       22 JUMPIFEQKS                       R4 K3 ["table"] ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       28 LOADK                            R4 K5 ["Asset Manager sent no assets to import"]
       29 GETIMPORT                        R2 K7 [assert]
       31 CALL                             R2 2 0
       32 NEWTABLE                         R2 0 0
       34 GETTABLEKS                       R3 R1 K4 ["Assets"]
       36 LOADNIL                          R4
       37 LOADNIL                          R5
       38 FORGPREP                         R3
       39 LOADB                            R9 0
       40 FASTCALL1                        TYPE R7 ; [+3]
       41 MOVE                             R11 R7
       42 GETIMPORT                        R10 K2 [type]
       44 CALL                             R10 1 1
       45 JUMPIFNOTEQKS                    R10 K3 ["table"] ; [+11]
       47 GETTABLEKS                       R11 R7 K8 ["Id"]
       49 FASTCALL1                        TYPE R11 ; [+2]
       50 GETIMPORT                        R10 K2 [type]
       52 CALL                             R10 1 1
       53 JUMPIFEQKS                       R10 K9 ["number"] ; [+2]
       55 LOADB                            R9 0 +1
       56 LOADB                            R9 1
       57 FASTCALL2K                       ASSERT R9 K10 ; [+4]
       59 LOADK                            R10 K10 ["Asset Manager sent an asset without an ID"]
       60 GETIMPORT                        R8 K7 [assert]
       62 CALL                             R8 2 0
       63 GETTABLEKS                       R10 R7 K11 ["Name"]
       65 FASTCALL1                        TYPE R10 ; [+2]
       66 GETIMPORT                        R9 K2 [type]
       68 CALL                             R9 1 1
       69 JUMPIFNOTEQKS                    R9 K12 ["string"] ; [+8]
       71 GETTABLEKS                       R9 R7 K11 ["Name"]
       73 JUMPIFEQKS                       R9 K13 [""] ; [+4]
       75 GETTABLEKS                       R8 R7 K11 ["Name"]
       77 JUMP                             ; [+6]
       78 GETTABLEKS                       R9 R7 K8 ["Id"]
       80 FASTCALL1                        TOSTRING R9 ; [+2]
       81 GETIMPORT                        R8 K15 [tostring]
       83 CALL                             R8 1 1
       84 DUPTABLE                         R11 K19 [{"filename", "title", "content"}]
       85 SETTABLEKS                       R8 R11 K16 ["filename"]
       87 SETTABLEKS                       R8 R11 K17 ["title"]
       89 GETIMPORT                        R12 K22 [Content.fromAssetId]
       91 GETTABLEKS                       R13 R7 K8 ["Id"]
       93 CALL                             R12 1 1
       94 SETTABLEKS                       R12 R11 K18 ["content"]
       96 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       98 MOVE                             R10 R2
       99 GETIMPORT                        R9 K24 [table.insert]
      101 CALL                             R9 2 0
      102 FORGLOOP                         R3 2 ; [-64]
      104 GETIMPORT                        R3 K26 [table.sort]
      106 MOVE                             R4 R2
      107 DUPCLOSURE                       R5 K27 [PROTO_0]
      108 CALL                             R3 2 0
      109 LOADB                            R3 1
      110 SETUPVAL                         R3 0
      111 GETIMPORT                        R3 K30 [task.spawn]
      113 NEWCLOSURE                       R4 P1
      114 CAPTURE                          UPVAL U2
      115 CAPTURE                          VAL R2
      116 CAPTURE                          UPVAL U0
      117 CAPTURE                          UPVAL U3
      118 CALL                             R3 1 0
      119 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R1
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CLOSEUPVALS                      R1
        7 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["SharedPluginConstants"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Types"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K12 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Libraries"]
       33 GETTABLEKS                       R5 R5 K15 ["getStartScreenAsync"]
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K16 [PROTO_3]
       37 CAPTURE                          VAL R0
       38 CAPTURE                          VAL R4
       39 RETURN                           R5 1
