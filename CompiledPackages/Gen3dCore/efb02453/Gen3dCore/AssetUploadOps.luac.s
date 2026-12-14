PROTO_0:
        0 MOVE                             R3 R0
        1 MOVE                             R4 R1
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R2 K1 [pcall]
        5 CALL                             R2 2 2
        6 JUMPIFNOT                        R2 ; [+1]
        7 RETURN                           R3 1
        8 DUPTABLE                         R4 K5 [{["success"] = False, ["errorDetails"]}]
        9 DUPTABLE                         R5 K9 [{["kind"] = "Network", ["networkError"]}]
       10 FASTCALL1                        TOSTRING R3 ; [+3]
       11 MOVE                             R7 R3
       12 GETIMPORT                        R6 K11 [tostring]
       14 CALL                             R6 1 1
       15 SETTABLEKS                       R6 R5 K8 ["networkError"]
       17 SETTABLEKS                       R5 R4 K4 ["errorDetails"]
       19 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R3 R2 K0 ["pollIntervalSec"]
        2 JUMPIF                           R3 ; [+3]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["POLL_INTERVAL_SEC"]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R5 R0 K2 ["postStartAssetUploadAsync"]
        9 DUPTABLE                         R6 K4 [{"body"}]
       10 DUPTABLE                         R7 K7 [{"generationId", "universeId"}]
       11 GETTABLEKS                       R8 R1 K5 ["generationId"]
       13 SETTABLEKS                       R8 R7 K5 ["generationId"]
       15 GETTABLEKS                       R8 R1 K6 ["universeId"]
       17 SETTABLEKS                       R8 R7 K6 ["universeId"]
       19 SETTABLEKS                       R7 R6 K3 ["body"]
       21 CALL                             R4 2 1
       22 GETTABLEKS                       R5 R4 K8 ["success"]
       24 JUMPIF                           R5 ; [+10]
       25 GETTABLEKS                       R5 R2 K9 ["throwError"]
       27 MOVE                             R6 R4
       28 LOADK                            R7 K10 ["UploadAsset.postStartAssetUploadAsync"]
       29 CALL                             R5 2 0
       30 GETIMPORT                        R5 K12 [error]
       32 LOADK                            R6 K13 ["UploadAsset.postStartAssetUploadAsync failed"]
       33 LOADN                            R7 0
       34 CALL                             R5 2 0
       35 GETTABLEKS                       R5 R4 K14 ["data"]
       37 GETTABLEKS                       R5 R5 K15 ["uploadId"]
       39 FASTCALL2K                       ASSERT R5 K16 ; [+5]
       41 MOVE                             R7 R5
       42 LOADK                            R8 K16 ["Expected uploadId in response from UploadAsset.postStartAssetUploadAsync"]
       43 GETIMPORT                        R6 K18 [assert]
       45 CALL                             R6 2 0
       46 GETTABLEKS                       R6 R2 K19 ["debugLog"]
       48 JUMPIFNOT                        R6 ; [+10]
       49 GETIMPORT                        R6 K21 [print]
       51 LOADK                            R7 K22 ["[AssetUploadOps] started: generationId=%* uploadId=%*"]
       52 GETTABLEKS                       R9 R1 K5 ["generationId"]
       54 MOVE                             R10 R5
       55 NAMECALL                         R7 R7 K23 ["format"]
       57 CALL                             R7 3 1
       58 CALL                             R6 1 0
       59 LOADN                            R8 1
       60 GETUPVAL                         R6 0
       61 GETTABLEKS                       R6 R6 K24 ["MAX_POLL_ATTEMPTS"]
       63 LOADN                            R7 1
       64 FORNPREP                         R6
       65 GETUPVAL                         R9 1
       66 GETTABLEKS                       R10 R0 K25 ["getAssetUploadStatusAsync"]
       68 DUPTABLE                         R11 K26 [{"uploadId"}]
       69 SETTABLEKS                       R5 R11 K15 ["uploadId"]
       71 CALL                             R9 2 1
       72 GETTABLEKS                       R10 R9 K8 ["success"]
       74 JUMPIFNOT                        R10 ; [+69]
       75 GETTABLEKS                       R10 R9 K14 ["data"]
       77 GETTABLEKS                       R10 R10 K27 ["status"]
       79 GETUPVAL                         R11 0
       80 GETTABLEKS                       R11 R11 K28 ["STATUS_COMPLETED"]
       82 JUMPIFNOTEQ                      R10 R11 ; [+37]
       84 GETTABLEKS                       R11 R9 K14 ["data"]
       86 GETTABLEKS                       R11 R11 K29 ["result"]
       88 JUMPIFNOT                        R11 ; [+3]
       89 GETTABLEKS                       R12 R11 K30 ["assetId"]
       91 JUMP                             ; [+1]
       92 LOADNIL                          R12
       93 FASTCALL2K                       ASSERT R12 K31 ; [+5]
       95 MOVE                             R14 R12
       96 LOADK                            R15 K31 ["Expected assetId in response from UploadAsset.getAssetUploadStatusAsync"]
       97 GETIMPORT                        R13 K18 [assert]
       99 CALL                             R13 2 0
      100 GETTABLEKS                       R13 R2 K19 ["debugLog"]
      102 JUMPIFNOT                        R13 ; [+9]
      103 GETIMPORT                        R13 K21 [print]
      105 LOADK                            R14 K32 ["[AssetUploadOps] %* completed: assetId=%*"]
      106 MOVE                             R16 R5
      107 MOVE                             R17 R12
      108 NAMECALL                         R14 R14 K23 ["format"]
      110 CALL                             R14 3 1
      111 CALL                             R13 1 0
      112 DUPTABLE                         R13 K33 [{"assetId", "generationId"}]
      113 SETTABLEKS                       R12 R13 K30 ["assetId"]
      115 GETTABLEKS                       R14 R1 K5 ["generationId"]
      117 SETTABLEKS                       R14 R13 K5 ["generationId"]
      119 RETURN                           R13 1
      120 GETUPVAL                         R11 0
      121 GETTABLEKS                       R11 R11 K34 ["STATUS_FAILED"]
      123 JUMPIFEQ                         R10 R11 ; [+6]
      125 GETUPVAL                         R11 0
      126 GETTABLEKS                       R11 R11 K35 ["STATUS_CANCELED"]
      128 JUMPIFNOTEQ                      R10 R11 ; [+38]
      130 GETIMPORT                        R11 K12 [error]
      132 LOADK                            R12 K36 ["Asset upload %* %*"]
      133 MOVE                             R14 R5
      134 GETIMPORT                        R15 K39 [string.lower]
      136 MOVE                             R16 R10
      137 CALL                             R15 1 1
      138 NAMECALL                         R12 R12 K23 ["format"]
      140 CALL                             R12 3 1
      141 LOADN                            R13 0
      142 CALL                             R11 2 0
      143 JUMP                             ; [+23]
      144 GETTABLEKS                       R10 R9 K40 ["httpDetails"]
      146 JUMPIFEQKNIL                     R10 ; [+12]
      148 GETTABLEKS                       R10 R2 K9 ["throwError"]
      150 MOVE                             R11 R9
      151 LOADK                            R12 K41 ["UploadAsset.getAssetUploadStatusAsync"]
      152 CALL                             R10 2 0
      153 GETIMPORT                        R10 K12 [error]
      155 LOADK                            R11 K42 ["UploadAsset.getAssetUploadStatusAsync failed"]
      156 LOADN                            R12 0
      157 CALL                             R10 2 0
      158 JUMP                             ; [+8]
      159 GETIMPORT                        R10 K44 [warn]
      161 LOADK                            R11 K45 ["[Gen3d] asset upload %* transient poll failure"]
      162 MOVE                             R13 R5
      163 NAMECALL                         R11 R11 K23 ["format"]
      165 CALL                             R11 2 1
      166 CALL                             R10 1 0
      167 GETIMPORT                        R10 K48 [task.wait]
      169 MOVE                             R11 R3
      170 CALL                             R10 1 0
      171 FORNLOOP                         R6
      172 GETIMPORT                        R6 K12 [error]
      174 LOADK                            R7 K49 ["Asset upload %* timed out after %* attempts"]
      175 MOVE                             R9 R5
      176 GETUPVAL                         R10 0
      177 GETTABLEKS                       R10 R10 K24 ["MAX_POLL_ATTEMPTS"]
      179 NAMECALL                         R7 R7 K23 ["format"]
      181 CALL                             R7 3 1
      182 LOADN                            R8 0
      183 CALL                             R6 2 0
      184 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Constants"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["HostSurface"]
       16 CALL                             R2 1 1
       17 DUPCLOSURE                       R3 K8 [PROTO_0]
       18 NEWTABLE                         R4 1 0
       20 DUPCLOSURE                       R5 K9 [PROTO_1]
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R3
       23 SETTABLEKS                       R5 R4 K10 ["publishAsync"]
       25 RETURN                           R4 1
