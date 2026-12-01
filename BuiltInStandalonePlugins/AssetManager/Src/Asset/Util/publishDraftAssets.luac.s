PROTO_0:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+12]
        8 GETIMPORT                        R2 K4 [string.find]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K5 ["not available for this component"]
       12 LOADN                            R5 1
       13 LOADB                            R6 1
       14 CALL                             R2 4 1
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["PublishAssetVersionsAndWaitAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 NEWTABLE                         R3 0 0
        2 GETUPVAL                         R4 0
        3 CALL                             R4 0 1
        4 JUMPIF                           R4 ; [+4]
        5 GETUPVAL                         R4 1
        6 LOADK                            R5 K0 ["publish: gate is off (FFlagAmrEnableDraftStatus)"]
        7 CALL                             R4 1 0
        8 RETURN                           R3 1
        9 JUMPIFNOT                        R0 ; [+3]
       10 LENGTH                           R4 R1
       11 JUMPIFNOTEQKN                    R4 K1 [0] ; [+5]
       13 GETUPVAL                         R4 1
       14 LOADK                            R5 K2 ["publish: skipped, no AssetAccessController or no asset ids"]
       15 CALL                             R4 1 0
       16 RETURN                           R3 1
       17 NEWTABLE                         R4 0 0
       19 MOVE                             R5 R1
       20 LOADNIL                          R6
       21 LOADNIL                          R7
       22 FORGPREP                         R5
       23 GETTABLE                         R10 R2 R8
       24 FASTCALL1                        TYPE R10 ; [+3]
       25 MOVE                             R12 R10
       26 GETIMPORT                        R11 K4 [type]
       28 CALL                             R11 1 1
       29 JUMPIFNOTEQKS                    R11 K5 ["number"] ; [+13]
       31 DUPTABLE                         R13 K8 [{"AssetId", "VersionNumber"}]
       32 SETTABLEKS                       R9 R13 K6 ["AssetId"]
       34 SETTABLEKS                       R10 R13 K7 ["VersionNumber"]
       36 FASTCALL2                        TABLE_INSERT R4 R13 ; [+4]
       38 MOVE                             R12 R4
       39 GETIMPORT                        R11 K11 [table.insert]
       41 CALL                             R11 2 0
       42 JUMP                             ; [+2]
       43 LOADB                            R11 1
       44 SETTABLE                         R11 R3 R9
       45 FORGLOOP                         R5 2 ; [-23]
       47 LENGTH                           R5 R4
       48 JUMPIFNOTEQKN                    R5 K1 [0] ; [+5]
       50 GETUPVAL                         R5 1
       51 LOADK                            R6 K12 ["publish: nothing to publish, no asset carried a version number"]
       52 CALL                             R5 1 0
       53 RETURN                           R3 1
       54 GETUPVAL                         R5 1
       55 LOADK                            R6 K13 ["publish: publishing %* asset version(s)"]
       56 LENGTH                           R8 R4
       57 NAMECALL                         R6 R6 K14 ["format"]
       59 CALL                             R6 2 1
       60 CALL                             R5 1 0
       61 NEWCLOSURE                       R6 P0
       62 CAPTURE                          VAL R0
       63 CAPTURE                          VAL R4
       64 FASTPCALL                        pcall 1 ; [+2]
       65 GETIMPORT                        R5 K16 [pcall]
       67 CALL                             R5 1 2
       68 JUMPIFNOT                        R5 ; [+7]
       69 FASTCALL1                        TYPE R6 ; [+3]
       70 MOVE                             R8 R6
       71 GETIMPORT                        R7 K4 [type]
       73 CALL                             R7 1 1
       74 JUMPIFEQKS                       R7 K9 ["table"] ; [+45]
       76 LOADB                            R7 0
       77 FASTCALL1                        TYPE R6 ; [+3]
       78 MOVE                             R9 R6
       79 GETIMPORT                        R8 K4 [type]
       81 CALL                             R8 1 1
       82 JUMPIFNOTEQKS                    R8 K17 ["string"] ; [+12]
       84 GETIMPORT                        R8 K19 [string.find]
       86 MOVE                             R9 R6
       87 LOADK                            R10 K20 ["not available for this component"]
       88 LOADN                            R11 1
       89 LOADB                            R12 1
       90 CALL                             R8 4 1
       91 JUMPIFNOTEQKNIL                  R8 ; [+2]
       93 LOADB                            R7 0 +1
       94 LOADB                            R7 1
       95 JUMPIFNOT                        R7 ; [+5]
       96 GETUPVAL                         R7 1
       97 LOADK                            R8 K21 ["publish: skipped, PublishAssetVersionsAndWaitAsync is not registered on this Studio"]
       98 LOADK                            R9 K22 ["WARN"]
       99 CALL                             R7 2 0
      100 JUMP                             ; [+8]
      101 GETIMPORT                        R7 K24 [warn]
      103 LOADK                            R8 K25 ["Failed to publish draft assets: %*"]
      104 MOVE                             R10 R6
      105 NAMECALL                         R8 R8 K14 ["format"]
      107 CALL                             R8 2 1
      108 CALL                             R7 1 0
      109 MOVE                             R7 R4
      110 LOADNIL                          R8
      111 LOADNIL                          R9
      112 FORGPREP                         R7
      113 GETTABLEKS                       R12 R11 K6 ["AssetId"]
      115 LOADB                            R13 1
      116 SETTABLE                         R13 R3 R12
      117 FORGLOOP                         R7 2 ; [-5]
      119 RETURN                           R3 1
      120 MOVE                             R7 R6
      121 LOADNIL                          R8
      122 LOADNIL                          R9
      123 FORGPREP                         R7
      124 FASTCALL1                        TYPE R11 ; [+3]
      125 MOVE                             R13 R11
      126 GETIMPORT                        R12 K4 [type]
      128 CALL                             R12 1 1
      129 JUMPIFNOTEQKS                    R12 K5 ["number"] ; [+3]
      131 LOADB                            R12 1
      132 SETTABLE                         R12 R3 R11
      133 FORGLOOP                         R7 2 ; [-10]
      135 LOADN                            R7 0
      136 MOVE                             R8 R3
      137 LOADNIL                          R9
      138 LOADNIL                          R10
      139 FORGPREP                         R8
      140 ADDK                             R7 R7 K26 [1]
      141 FORGLOOP                         R8 1 ; [-2]
      143 JUMPIFNOTEQKN                    R7 K1 [0] ; [+5]
      145 GETUPVAL                         R8 1
      146 LOADK                            R9 K27 ["publish: every asset version was published"]
      147 CALL                             R8 1 0
      148 RETURN                           R3 1
      149 GETIMPORT                        R8 K24 [warn]
      151 LOADK                            R9 K28 ["%* asset(s) could not be published"]
      152 MOVE                             R11 R7
      153 NAMECALL                         R9 R9 K14 ["format"]
      155 CALL                             R9 2 1
      156 CALL                             R8 1 0
      157 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["PublishAssetVersionsAndWaitAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 NEWTABLE                         R3 0 0
        2 GETUPVAL                         R4 0
        3 CALL                             R4 0 1
        4 JUMPIF                           R4 ; [+4]
        5 GETUPVAL                         R4 1
        6 LOADK                            R5 K0 ["publish: gate is off (FFlagAmrEnableDraftStatus)"]
        7 CALL                             R4 1 0
        8 RETURN                           R3 1
        9 JUMPIFNOT                        R0 ; [+3]
       10 LENGTH                           R4 R1
       11 JUMPIFNOTEQKN                    R4 K1 [0] ; [+5]
       13 GETUPVAL                         R4 1
       14 LOADK                            R5 K2 ["publish: skipped, no AssetAccessController or no asset ids"]
       15 CALL                             R4 1 0
       16 RETURN                           R3 1
       17 NEWTABLE                         R4 0 0
       19 MOVE                             R5 R1
       20 LOADNIL                          R6
       21 LOADNIL                          R7
       22 FORGPREP                         R5
       23 GETTABLE                         R10 R2 R8
       24 FASTCALL1                        TYPE R10 ; [+3]
       25 MOVE                             R12 R10
       26 GETIMPORT                        R11 K4 [type]
       28 CALL                             R11 1 1
       29 JUMPIFNOTEQKS                    R11 K5 ["number"] ; [+13]
       31 DUPTABLE                         R13 K8 [{"AssetId", "VersionNumber"}]
       32 SETTABLEKS                       R9 R13 K6 ["AssetId"]
       34 SETTABLEKS                       R10 R13 K7 ["VersionNumber"]
       36 FASTCALL2                        TABLE_INSERT R4 R13 ; [+4]
       38 MOVE                             R12 R4
       39 GETIMPORT                        R11 K11 [table.insert]
       41 CALL                             R11 2 0
       42 JUMP                             ; [+2]
       43 LOADB                            R11 1
       44 SETTABLE                         R11 R3 R9
       45 FORGLOOP                         R5 2 ; [-23]
       47 LENGTH                           R5 R4
       48 JUMPIFNOTEQKN                    R5 K1 [0] ; [+5]
       50 GETUPVAL                         R5 1
       51 LOADK                            R6 K12 ["publish: nothing to publish, no asset carried a version number"]
       52 CALL                             R5 1 0
       53 RETURN                           R3 1
       54 LOADN                            R7 1
       55 LENGTH                           R5 R4
       56 LOADN                            R6 50
       57 FORNPREP                         R5
       58 GETIMPORT                        R8 K14 [table.move]
       60 MOVE                             R9 R4
       61 MOVE                             R10 R7
       62 ADDK                             R13 R7 K16 [50]
       63 SUBK                             R12 R13 K15 [1]
       64 LENGTH                           R13 R4
       65 FASTCALL2                        MATH_MIN R12 R13 ; [+3]
       67 GETIMPORT                        R11 K19 [math.min]
       69 CALL                             R11 2 1
       70 LOADN                            R12 1
       71 NEWTABLE                         R13 0 0
       73 CALL                             R8 5 1
       74 GETUPVAL                         R9 1
       75 LOADK                            R10 K20 ["publish: publishing %* asset version(s)"]
       76 LENGTH                           R12 R8
       77 NAMECALL                         R10 R10 K21 ["format"]
       79 CALL                             R10 2 1
       80 CALL                             R9 1 0
       81 NEWCLOSURE                       R10 P0
       82 CAPTURE                          VAL R0
       83 CAPTURE                          VAL R8
       84 FASTPCALL                        pcall 1 ; [+2]
       85 GETIMPORT                        R9 K23 [pcall]
       87 CALL                             R9 1 2
       88 JUMPIFNOT                        R9 ; [+7]
       89 FASTCALL1                        TYPE R10 ; [+3]
       90 MOVE                             R12 R10
       91 GETIMPORT                        R11 K4 [type]
       93 CALL                             R11 1 1
       94 JUMPIFEQKS                       R11 K9 ["table"] ; [+55]
       96 LOADB                            R11 0
       97 FASTCALL1                        TYPE R10 ; [+3]
       98 MOVE                             R13 R10
       99 GETIMPORT                        R12 K4 [type]
      101 CALL                             R12 1 1
      102 JUMPIFNOTEQKS                    R12 K24 ["string"] ; [+12]
      104 GETIMPORT                        R12 K26 [string.find]
      106 MOVE                             R13 R10
      107 LOADK                            R14 K27 ["not available for this component"]
      108 LOADN                            R15 1
      109 LOADB                            R16 1
      110 CALL                             R12 4 1
      111 JUMPIFNOTEQKNIL                  R12 ; [+2]
      113 LOADB                            R11 0 +1
      114 LOADB                            R11 1
      115 JUMPIFNOT                        R11 ; [+15]
      116 GETUPVAL                         R11 1
      117 LOADK                            R12 K28 ["publish: skipped, PublishAssetVersionsAndWaitAsync is not registered on this Studio"]
      118 LOADK                            R13 K29 ["WARN"]
      119 CALL                             R11 2 0
      120 MOVE                             R13 R7
      121 LENGTH                           R11 R4
      122 LOADN                            R12 1
      123 FORNPREP                         R11
      124 GETTABLE                         R14 R4 R13
      125 GETTABLEKS                       R14 R14 K6 ["AssetId"]
      127 LOADB                            R15 1
      128 SETTABLE                         R15 R3 R14
      129 FORNLOOP                         R11
      130 RETURN                           R3 1
      131 GETIMPORT                        R11 K31 [warn]
      133 LOADK                            R12 K32 ["Failed to publish draft assets: %*"]
      134 MOVE                             R14 R10
      135 NAMECALL                         R12 R12 K21 ["format"]
      137 CALL                             R12 2 1
      138 CALL                             R11 1 0
      139 MOVE                             R11 R8
      140 LOADNIL                          R12
      141 LOADNIL                          R13
      142 FORGPREP                         R11
      143 GETTABLEKS                       R16 R15 K6 ["AssetId"]
      145 LOADB                            R17 1
      146 SETTABLE                         R17 R3 R16
      147 FORGLOOP                         R11 2 ; [-5]
      149 JUMP                             ; [+15]
      150 MOVE                             R11 R10
      151 LOADNIL                          R12
      152 LOADNIL                          R13
      153 FORGPREP                         R11
      154 FASTCALL1                        TYPE R15 ; [+3]
      155 MOVE                             R17 R15
      156 GETIMPORT                        R16 K4 [type]
      158 CALL                             R16 1 1
      159 JUMPIFNOTEQKS                    R16 K5 ["number"] ; [+3]
      161 LOADB                            R16 1
      162 SETTABLE                         R16 R3 R15
      163 FORGLOOP                         R11 2 ; [-10]
      165 FORNLOOP                         R5
      166 LOADN                            R5 0
      167 MOVE                             R6 R3
      168 LOADNIL                          R7
      169 LOADNIL                          R8
      170 FORGPREP                         R6
      171 ADDK                             R5 R5 K15 [1]
      172 FORGLOOP                         R6 1 ; [-2]
      174 JUMPIFNOTEQKN                    R5 K1 [0] ; [+5]
      176 GETUPVAL                         R6 1
      177 LOADK                            R7 K33 ["publish: every asset version was published"]
      178 CALL                             R6 1 0
      179 RETURN                           R3 1
      180 GETIMPORT                        R6 K31 [warn]
      182 LOADK                            R7 K34 ["%* asset(s) could not be published"]
      183 MOVE                             R9 R5
      184 NAMECALL                         R7 R7 K21 ["format"]
      186 CALL                             R7 2 1
      187 CALL                             R6 1 0
      188 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["logIfDebug"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Flags"]
       22 GETTABLEKS                       R3 R3 K10 ["getFFlagAmrEnableDraftStatus"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K9 ["Flags"]
       31 GETTABLEKS                       R4 R4 K11 ["getFFlagAmrPublishDraftAssetsBatching"]
       33 CALL                             R3 1 1
       34 DUPCLOSURE                       R4 K12 [PROTO_0]
       35 DUPCLOSURE                       R5 K13 [PROTO_2]
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R1
       38 DUPCLOSURE                       R6 K14 [PROTO_4]
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R1
       41 MOVE                             R8 R3
       42 CALL                             R8 0 1
       43 JUMPIFNOT                        R8 ; [+2]
       44 MOVE                             R7 R6
       45 RETURN                           R7 1
       46 MOVE                             R7 R5
       47 RETURN                           R7 1
