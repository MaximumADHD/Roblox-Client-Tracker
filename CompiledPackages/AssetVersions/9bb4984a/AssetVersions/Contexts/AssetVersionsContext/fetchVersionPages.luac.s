PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 LOADNIL                          R4
        3 LOADB                            R5 1
        4 LOADN                            R6 0
        5 LOADNIL                          R7
        6 NEWTABLE                         R8 0 0
        8 LOADN                            R11 1
        9 LOADN                            R9 100
       10 LOADN                            R10 1
       11 FORNPREP                         R9
       12 MOVE                             R13 R0
       13 MOVE                             R14 R1
       14 MOVE                             R15 R7
       15 FASTPCALL                        pcall 3 ; [+2]
       16 GETIMPORT                        R12 K1 [pcall]
       18 CALL                             R12 3 2
       19 JUMPIF                           R12 ; [+12]
       20 DUPTABLE                         R14 K5 [{["success"] = False, ["error"]}]
       21 DUPTABLE                         R15 K9 [{["kind"] = "Network", ["message"]}]
       22 FASTCALL1                        TOSTRING R13 ; [+3]
       23 MOVE                             R17 R13
       24 GETIMPORT                        R16 K11 [tostring]
       26 CALL                             R16 1 1
       27 SETTABLEKS                       R16 R15 K8 ["message"]
       29 SETTABLEKS                       R15 R14 K4 ["error"]
       31 RETURN                           R14 1
       32 GETTABLEKS                       R14 R13 K2 ["success"]
       34 JUMPIF                           R14 ; [+6]
       35 DUPTABLE                         R14 K5 [{["success"] = False, ["error"]}]
       36 GETTABLEKS                       R15 R13 K4 ["error"]
       38 SETTABLEKS                       R15 R14 K4 ["error"]
       40 RETURN                           R14 1
       41 LOADB                            R14 0
       42 GETTABLEKS                       R15 R13 K12 ["versions"]
       44 LOADNIL                          R16
       45 LOADNIL                          R17
       46 FORGPREP                         R15
       47 FASTCALL2                        TABLE_INSERT R3 R19 ; [+5]
       49 MOVE                             R21 R3
       50 MOVE                             R22 R19
       51 GETIMPORT                        R20 K15 [table.insert]
       53 CALL                             R20 2 0
       54 JUMPIFEQKNIL                     R4 ; [+7]
       56 ADDK                             R6 R6 K16 [1]
       57 GETTABLEKS                       R20 R19 K17 ["number"]
       59 JUMPIFNOTLT                      R4 R20 ; [+2]
       61 LOADB                            R5 0
       62 GETTABLEKS                       R4 R19 K17 ["number"]
       64 JUMPIFEQKNIL                     R2 ; [+6]
       66 GETTABLEKS                       R20 R19 K17 ["number"]
       68 JUMPIFNOTLE                      R20 R2 ; [+2]
       70 LOADB                            R14 1
       71 FORGLOOP                         R15 2 ; [-25]
       73 GETTABLEKS                       R15 R13 K18 ["nextPageToken"]
       75 JUMPIFNOTEQKN                    R6 K19 [0] ; [+3]
       77 LOADK                            R16 K20 ["Unknown"]
       78 JUMP                             ; [+4]
       79 JUMPIFNOT                        R5 ; [+2]
       80 LOADK                            R16 K21 ["NewestFirst"]
       81 JUMP                             ; [+1]
       82 LOADK                            R16 K22 ["OldestFirst"]
       83 JUMPIFNOTEQKNIL                  R15 ; [+15]
       85 LENGTH                           R17 R3
       86 JUMPIFNOTEQKN                    R17 K19 [0] ; [+6]
       88 DUPTABLE                         R17 K5 [{["success"] = False, ["error"]}]
       89 DUPTABLE                         R18 K25 [{["kind"] = "Validation", ["message"] = "No versions returned"}]
       90 SETTABLEKS                       R18 R17 K4 ["error"]
       92 RETURN                           R17 1
       93 DUPTABLE                         R17 K29 [{["success"] = True, ["versions"], ["isPartial"] = False, ["versionOrder"]}]
       94 SETTABLEKS                       R3 R17 K12 ["versions"]
       96 SETTABLEKS                       R16 R17 K28 ["versionOrder"]
       98 RETURN                           R17 1
       99 JUMPIFNOT                        R14 ; [+7]
      100 JUMPIFNOT                        R5 ; [+6]
      101 DUPTABLE                         R17 K30 [{["success"] = True, ["versions"], ["isPartial"] = True, ["versionOrder"]}]
      102 SETTABLEKS                       R3 R17 K12 ["versions"]
      104 SETTABLEKS                       R16 R17 K28 ["versionOrder"]
      106 RETURN                           R17 1
      107 GETTABLE                         R17 R8 R15
      108 JUMPIF                           R17 ; [+2]
      109 JUMPIFNOTEQ                      R15 R7 ; [+6]
      111 DUPTABLE                         R17 K5 [{["success"] = False, ["error"]}]
      112 DUPTABLE                         R18 K32 [{["kind"] = "Validation", ["message"] = "Repeated page token"}]
      113 SETTABLEKS                       R18 R17 K4 ["error"]
      115 RETURN                           R17 1
      116 JUMPIFEQKNIL                     R7 ; [+3]
      118 LOADB                            R17 1
      119 SETTABLE                         R17 R8 R7
      120 MOVE                             R7 R15
      121 FORNLOOP                         R9
      122 DUPTABLE                         R9 K5 [{["success"] = False, ["error"]}]
      123 DUPTABLE                         R10 K33 [{["kind"] = "Validation", ["message"]}]
      124 LOADK                            R11 K34 ["More than %* pages"]
      125 LOADN                            R13 100
      126 NAMECALL                         R11 R11 K35 ["format"]
      128 CALL                             R11 2 1
      129 SETTABLEKS                       R11 R10 K8 ["message"]
      131 SETTABLEKS                       R10 R9 K4 ["error"]
      133 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetVersions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Types"]
       11 CALL                             R1 1 1
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 RETURN                           R2 1
