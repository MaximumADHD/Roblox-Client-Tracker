PROTO_0:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["%.([^%./\\]+)$"]
        4 CALL                             R1 2 1
        5 JUMPIFNOT                        R1 ; [+5]
        6 GETIMPORT                        R2 K5 [string.lower]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 1
       10 RETURN                           R2 1
       11 LOADK                            R2 K6 [""]
       12 RETURN                           R2 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [string.lower]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETIMPORT                        R2 K4 [string.find]
        6 MOVE                             R3 R1
        7 LOADK                            R4 K5 ["moderation"]
        8 LOADN                            R5 1
        9 LOADB                            R6 1
       10 CALL                             R2 4 1
       11 JUMPIF                           R2 ; [+8]
       12 GETIMPORT                        R2 K4 [string.find]
       14 MOVE                             R3 R1
       15 LOADK                            R4 K6 ["comply"]
       16 LOADN                            R5 1
       17 LOADB                            R6 1
       18 CALL                             R2 4 1
       19 JUMPIFNOT                        R2 ; [+2]
       20 LOADK                            R2 K7 ["ModerationRejected"]
       21 RETURN                           R2 1
       22 GETIMPORT                        R2 K4 [string.find]
       24 MOVE                             R3 R1
       25 LOADK                            R4 K8 ["cancel"]
       26 LOADN                            R5 1
       27 LOADB                            R6 1
       28 CALL                             R2 4 1
       29 JUMPIFNOT                        R2 ; [+2]
       30 LOADK                            R2 K9 ["Cancelled"]
       31 RETURN                           R2 1
       32 GETIMPORT                        R2 K4 [string.find]
       34 MOVE                             R3 R1
       35 LOADK                            R4 K10 ["timeout"]
       36 LOADN                            R5 1
       37 LOADB                            R6 1
       38 CALL                             R2 4 1
       39 JUMPIF                           R2 ; [+8]
       40 GETIMPORT                        R2 K4 [string.find]
       42 MOVE                             R3 R1
       43 LOADK                            R4 K11 ["timed out"]
       44 LOADN                            R5 1
       45 LOADB                            R6 1
       46 CALL                             R2 4 1
       47 JUMPIFNOT                        R2 ; [+2]
       48 LOADK                            R2 K12 ["TimedOut"]
       49 RETURN                           R2 1
       50 GETIMPORT                        R2 K4 [string.find]
       52 MOVE                             R3 R1
       53 LOADK                            R4 K13 ["too long"]
       54 LOADN                            R5 1
       55 LOADB                            R6 1
       56 CALL                             R2 4 1
       57 JUMPIFNOT                        R2 ; [+2]
       58 LOADK                            R2 K14 ["VideoTooLong"]
       59 RETURN                           R2 1
       60 GETIMPORT                        R2 K4 [string.find]
       62 MOVE                             R3 R1
       63 LOADK                            R4 K15 ["full body"]
       64 LOADN                            R5 1
       65 LOADB                            R6 1
       66 CALL                             R2 4 1
       67 JUMPIF                           R2 ; [+16]
       68 GETIMPORT                        R2 K4 [string.find]
       70 MOVE                             R3 R1
       71 LOADK                            R4 K16 ["full-body"]
       72 LOADN                            R5 1
       73 LOADB                            R6 1
       74 CALL                             R2 4 1
       75 JUMPIF                           R2 ; [+8]
       76 GETIMPORT                        R2 K4 [string.find]
       78 MOVE                             R3 R1
       79 LOADK                            R4 K17 ["no person"]
       80 LOADN                            R5 1
       81 LOADB                            R6 1
       82 CALL                             R2 4 1
       83 JUMPIFNOT                        R2 ; [+2]
       84 LOADK                            R2 K18 ["NoFullBody"]
       85 RETURN                           R2 1
       86 GETIMPORT                        R2 K4 [string.find]
       88 MOVE                             R3 R1
       89 LOADK                            R4 K19 ["multiple"]
       90 LOADN                            R5 1
       91 LOADB                            R6 1
       92 CALL                             R2 4 1
       93 JUMPIFNOT                        R2 ; [+2]
       94 LOADK                            R2 K20 ["MultiplePeople"]
       95 RETURN                           R2 1
       96 GETIMPORT                        R2 K4 [string.find]
       98 MOVE                             R3 R1
       99 LOADK                            R4 K21 ["unstable"]
      100 LOADN                            R5 1
      101 LOADB                            R6 1
      102 CALL                             R2 4 1
      103 JUMPIFNOT                        R2 ; [+2]
      104 LOADK                            R2 K22 ["Unstable"]
      105 RETURN                           R2 1
      106 GETIMPORT                        R2 K4 [string.find]
      108 MOVE                             R3 R1
      109 LOADK                            R4 K23 ["upload"]
      110 LOADN                            R5 1
      111 LOADB                            R6 1
      112 CALL                             R2 4 1
      113 JUMPIFNOT                        R2 ; [+2]
      114 LOADK                            R2 K24 ["UploadFailed"]
      115 RETURN                           R2 1
      116 GETIMPORT                        R2 K4 [string.find]
      118 MOVE                             R3 R1
      119 LOADK                            R4 K25 ["permission"]
      120 LOADN                            R5 1
      121 LOADB                            R6 1
      122 CALL                             R2 4 1
      123 JUMPIF                           R2 ; [+48]
      124 GETIMPORT                        R2 K4 [string.find]
      126 MOVE                             R3 R1
      127 LOADK                            R4 K26 ["access denied"]
      128 LOADN                            R5 1
      129 LOADB                            R6 1
      130 CALL                             R2 4 1
      131 JUMPIF                           R2 ; [+40]
      132 GETIMPORT                        R2 K4 [string.find]
      134 MOVE                             R3 R1
      135 LOADK                            R4 K27 ["read-only"]
      136 LOADN                            R5 1
      137 LOADB                            R6 1
      138 CALL                             R2 4 1
      139 JUMPIF                           R2 ; [+32]
      140 GETIMPORT                        R2 K4 [string.find]
      142 MOVE                             R3 R1
      143 LOADK                            R4 K28 ["readonly"]
      144 LOADN                            R5 1
      145 LOADB                            R6 1
      146 CALL                             R2 4 1
      147 JUMPIF                           R2 ; [+24]
      148 GETIMPORT                        R2 K4 [string.find]
      150 MOVE                             R3 R1
      151 LOADK                            R4 K29 ["not writable"]
      152 LOADN                            R5 1
      153 LOADB                            R6 1
      154 CALL                             R2 4 1
      155 JUMPIF                           R2 ; [+16]
      156 GETIMPORT                        R2 K4 [string.find]
      158 MOVE                             R3 R1
      159 LOADK                            R4 K30 ["can't write"]
      160 LOADN                            R5 1
      161 LOADB                            R6 1
      162 CALL                             R2 4 1
      163 JUMPIF                           R2 ; [+8]
      164 GETIMPORT                        R2 K4 [string.find]
      166 MOVE                             R3 R1
      167 LOADK                            R4 K31 ["cannot write"]
      168 LOADN                            R5 1
      169 LOADB                            R6 1
      170 CALL                             R2 4 1
      171 JUMPIFNOT                        R2 ; [+2]
      172 LOADK                            R2 K32 ["OutputNotWritable"]
      173 RETURN                           R2 1
      174 LOADK                            R2 K33 ["VideoProcessingFailed"]
      175 RETURN                           R2 1

PROTO_2:
        0 JUMPIFEQKN                       R0 K0 [3] ; [+3]
        2 JUMPIFNOTEQKN                    R0 K1 [5] ; [+3]
        4 LOADK                            R1 K2 ["ModerationRejected"]
        5 RETURN                           R1 1
        6 JUMPIFNOTEQKN                    R0 K3 [4] ; [+3]
        8 LOADK                            R1 K4 ["VideoProcessingFailed"]
        9 RETURN                           R1 1
       10 JUMPIFNOTEQKN                    R0 K5 [7] ; [+3]
       12 LOADK                            R1 K6 ["VideoTooLong"]
       13 RETURN                           R1 1
       14 JUMPIFNOTEQKN                    R0 K7 [8] ; [+3]
       16 LOADK                            R1 K8 ["NoFullBody"]
       17 RETURN                           R1 1
       18 JUMPIFNOTEQKN                    R0 K9 [9] ; [+3]
       20 LOADK                            R1 K10 ["Unstable"]
       21 RETURN                           R1 1
       22 JUMPIFNOTEQKN                    R0 K11 [10] ; [+3]
       24 LOADK                            R1 K12 ["TimedOut"]
       25 RETURN                           R1 1
       26 JUMPIFNOTEQKN                    R0 K13 [11] ; [+3]
       28 LOADK                            R1 K14 ["Cancelled"]
       29 RETURN                           R1 1
       30 JUMPIFNOTEQKN                    R0 K15 [12] ; [+3]
       32 LOADK                            R1 K16 ["MultiplePeople"]
       33 RETURN                           R1 1
       34 JUMPIFNOTEQKN                    R0 K17 [2001] ; [+3]
       36 LOADK                            R1 K18 ["UploadFailed"]
       37 RETURN                           R1 1
       38 LOADNIL                          R1
       39 RETURN                           R1 1

PROTO_3:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["string"] ; [+3]
        7 JUMPIFNOTEQKS                    R0 K3 [""] ; [+3]
        9 LOADK                            R1 K4 ["InvalidPath"]
       10 RETURN                           R1 1
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K5 ["isAbsolute"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 1
       16 JUMPIFNOT                        R1 ; [+6]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K6 ["hasRelativeSegment"]
       20 MOVE                             R2 R0
       21 CALL                             R1 1 1
       22 JUMPIFNOT                        R1 ; [+2]
       23 LOADK                            R1 K4 ["InvalidPath"]
       24 RETURN                           R1 1
       25 GETUPVAL                         R2 1
       26 GETIMPORT                        R4 K8 [string.match]
       28 MOVE                             R5 R0
       29 LOADK                            R6 K9 ["%.([^%./\\]+)$"]
       30 CALL                             R4 2 1
       31 JUMPIFNOT                        R4 ; [+6]
       32 GETIMPORT                        R5 K11 [string.lower]
       34 MOVE                             R6 R4
       35 CALL                             R5 1 1
       36 MOVE                             R3 R5
       37 JUMP                             ; [+1]
       38 LOADK                            R3 K3 [""]
       39 GETTABLE                         R1 R2 R3
       40 JUMPIF                           R1 ; [+2]
       41 LOADK                            R1 K12 ["UnsupportedFileType"]
       42 RETURN                           R1 1
       43 LOADNIL                          R1
       44 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R1 K0 ["toolUseId"]
        3 LOADB                            R4 1
        4 SETTABLE                         R4 R2 R3
        5 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R4 0
        1 GETUPVAL                         R5 1
        2 GETTABLE                         R3 R4 R5
        3 JUMPIFNOTEQKB                    R3 TRUE ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createJobAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getJobStatusAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["buildAssetAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["loadKeyframeSequenceFromAssetIdAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["downloadJobResultAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["importKeyframeSequenceAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fullProcessAsync"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["importKeyframeSequenceAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["Name"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_15:
        0 GETTABLEKS                       R2 R1 K0 ["videoPath"]
        2 GETTABLEKS                       R3 R1 K1 ["toolUseId"]
        4 GETTABLEKS                       R5 R1 K2 ["isThirdPartyRequest"]
        6 JUMPIFEQKB                       R5 TRUE ; [+2]
        8 LOADB                            R4 0 +1
        9 LOADB                            R4 1
       10 GETUPVAL                         R5 0
       11 LOADNIL                          R6
       12 SETTABLE                         R6 R5 R3
       13 FASTCALL1                        TYPEOF R2 ; [+3]
       14 MOVE                             R7 R2
       15 GETIMPORT                        R6 K4 [typeof]
       17 CALL                             R6 1 1
       18 JUMPIFNOTEQKS                    R6 K5 ["string"] ; [+3]
       20 JUMPIFNOTEQKS                    R2 K6 [""] ; [+3]
       22 LOADK                            R5 K7 ["InvalidPath"]
       23 JUMP                             ; [+33]
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K8 ["isAbsolute"]
       27 MOVE                             R7 R2
       28 CALL                             R6 1 1
       29 JUMPIFNOT                        R6 ; [+6]
       30 GETUPVAL                         R6 1
       31 GETTABLEKS                       R6 R6 K9 ["hasRelativeSegment"]
       33 MOVE                             R7 R2
       34 CALL                             R6 1 1
       35 JUMPIFNOT                        R6 ; [+2]
       36 LOADK                            R5 K7 ["InvalidPath"]
       37 JUMP                             ; [+19]
       38 GETUPVAL                         R7 2
       39 GETIMPORT                        R9 K11 [string.match]
       41 MOVE                             R10 R2
       42 LOADK                            R11 K12 ["%.([^%./\\]+)$"]
       43 CALL                             R9 2 1
       44 JUMPIFNOT                        R9 ; [+6]
       45 GETIMPORT                        R10 K14 [string.lower]
       47 MOVE                             R11 R9
       48 CALL                             R10 1 1
       49 MOVE                             R8 R10
       50 JUMP                             ; [+1]
       51 LOADK                            R8 K6 [""]
       52 GETTABLE                         R6 R7 R8
       53 JUMPIF                           R6 ; [+2]
       54 LOADK                            R5 K15 ["UnsupportedFileType"]
       55 JUMP                             ; [+1]
       56 LOADNIL                          R5
       57 JUMPIFEQKNIL                     R5 ; [+9]
       59 DUPTABLE                         R6 K18 [{"failureReason", "message"}]
       60 SETTABLEKS                       R5 R6 K16 ["failureReason"]
       62 GETUPVAL                         R8 3
       63 GETTABLE                         R7 R8 R5
       64 SETTABLEKS                       R7 R6 K17 ["message"]
       66 RETURN                           R6 1
       67 JUMPIFNOT                        R4 ; [+31]
       68 GETUPVAL                         R7 4
       69 GETTABLEKS                       R7 R7 K19 ["getAsync"]
       71 GETUPVAL                         R8 5
       72 FASTPCALL                        pcall 2 ; [+2]
       73 GETIMPORT                        R6 K21 [pcall]
       75 CALL                             R6 2 2
       76 JUMPIF                           R6 ; [+13]
       77 DUPTABLE                         R8 K23 [{["failureReason"] = "UploadDirectoryNotApproved", ["message"]}]
       78 LOADK                            R9 K24 ["Could not read the approved upload directories: %*"]
       79 FASTCALL1                        TOSTRING R7 ; [+3]
       80 MOVE                             R12 R7
       81 GETIMPORT                        R11 K26 [tostring]
       83 CALL                             R11 1 1
       84 NAMECALL                         R9 R9 K27 ["format"]
       86 CALL                             R9 2 1
       87 SETTABLEKS                       R9 R8 K17 ["message"]
       89 RETURN                           R8 1
       90 GETUPVAL                         R8 4
       91 GETTABLEKS                       R8 R8 K28 ["isPathAllowed"]
       93 MOVE                             R9 R2
       94 MOVE                             R10 R7
       95 CALL                             R8 2 1
       96 JUMPIF                           R8 ; [+2]
       97 DUPTABLE                         R8 K30 [{["failureReason"] = "UploadDirectoryNotApproved", ["message"] = "video_path is not inside a directory approved for uploads. Ask the creator to add the file's directory to the approved upload directories in Assistant Settings -> MCP Permissions, then retry."}]
       98 RETURN                           R8 1
       99 GETUPVAL                         R6 5
      100 GETTABLEKS                       R6 R6 K31 ["tools"]
      102 GETTABLEKS                       R6 R6 K32 ["animationFromVideo"]
      104 GETTABLEKS                       R7 R6 K33 ["statFileAsync"]
      106 MOVE                             R8 R2
      107 CALL                             R7 1 1
      108 GETTABLEKS                       R8 R7 K34 ["exists"]
      110 JUMPIF                           R8 ; [+2]
      111 DUPTABLE                         R8 K37 [{["failureReason"] = "FileNotFound", ["message"] = "The video file was not found."}]
      112 RETURN                           R8 1
      113 GETTABLEKS                       R8 R7 K38 ["sizeBytes"]
      115 FASTCALL1                        TYPEOF R8 ; [+3]
      116 MOVE                             R10 R8
      117 GETIMPORT                        R9 K4 [typeof]
      119 CALL                             R9 1 1
      120 JUMPIFEQKS                       R9 K39 ["number"] ; [+3]
      122 DUPTABLE                         R9 K42 [{["failureReason"] = "FileSizeUnknown", ["message"] = "Could not determine the video file size; refusing to upload."}]
      123 RETURN                           R9 1
      124 LOADK                            R9 K43 [104857600]
      125 JUMPIFNOTLT                      R9 R8 ; [+5]
      127 DUPTABLE                         R9 K47 [{["failureReason"] = "FileTooLarge", ["message"] = "The video file exceeds the 100 MB limit.", ["fileSizeBytes"]}]
      128 SETTABLEKS                       R8 R9 K46 ["fileSizeBytes"]
      130 RETURN                           R9 1
      131 GETTABLEKS                       R9 R7 K48 ["parentWritable"]
      133 JUMPIFNOTEQKB                    R9 FALSE ; [+5]
      135 DUPTABLE                         R9 K51 [{["failureReason"] = "OutputNotWritable", ["message"] = "The directory containing the video is not writable (FBX is written next to the input).", ["fileSizeBytes"]}]
      136 SETTABLEKS                       R8 R9 K46 ["fileSizeBytes"]
      138 RETURN                           R9 1
      139 GETIMPORT                        R9 K54 [os.clock]
      141 CALL                             R9 0 1
      142 NEWCLOSURE                       R10 P0
      143 CAPTURE                          UPVAL U0
      144 CAPTURE                          VAL R3
      145 GETUPVAL                         R11 6
      146 GETTABLEKS                       R11 R11 K55 ["FFlagAssistantAnimationFromVideoAssetId"]
      148 LOADNIL                          R12
      149 LOADNIL                          R13
      150 LOADNIL                          R14
      151 JUMPIFNOT                        R11 ; [+290]
      152 NEWCLOSURE                       R16 P1
      153 CAPTURE                          VAL R6
      154 CAPTURE                          VAL R2
      155 FASTPCALL                        pcall 1 ; [+2]
      156 GETIMPORT                        R15 K21 [pcall]
      158 CALL                             R15 1 2
      159 JUMPIF                           R15 ; [+30]
      160 GETUPVAL                         R17 7
      161 FASTCALL1                        TOSTRING R16 ; [+3]
      162 MOVE                             R19 R16
      163 GETIMPORT                        R18 K26 [tostring]
      165 CALL                             R18 1 1
      166 CALL                             R17 1 1
      167 DUPTABLE                         R18 K57 [{"failureReason", "message", "fileSizeBytes", "jobDurationMs"}]
      168 SETTABLEKS                       R17 R18 K16 ["failureReason"]
      170 GETUPVAL                         R21 3
      171 GETTABLE                         R20 R21 R17
      172 ORK                              R19 R20 K58 ["Video-to-animation failed with an unexpected error."]
      173 SETTABLEKS                       R19 R18 K17 ["message"]
      175 SETTABLEKS                       R8 R18 K46 ["fileSizeBytes"]
      177 GETIMPORT                        R22 K54 [os.clock]
      179 CALL                             R22 0 1
      180 SUB                              R21 R22 R9
      181 MULK                             R20 R21 K59 [1000]
      182 FASTCALL1                        MATH_FLOOR R20 ; [+2]
      183 GETIMPORT                        R19 K62 [math.floor]
      185 CALL                             R19 1 1
      186 SETTABLEKS                       R19 R18 K56 ["jobDurationMs"]
      188 CLOSEUPVALS                      R14
      189 RETURN                           R18 1
      190 LOADNIL                          R17
      191 GETIMPORT                        R19 K54 [os.clock]
      193 CALL                             R19 0 1
      194 ADDK                             R18 R19 K63 [300]
      195 GETUPVAL                         R20 0
      196 GETTABLE                         R19 R20 R3
      197 JUMPIFNOT                        R19 ; [+2]
      198 LOADK                            R17 K64 ["Cancelled"]
      199 JUMP                             ; [+106]
      200 GETIMPORT                        R19 K54 [os.clock]
      202 CALL                             R19 0 1
      203 JUMPIFNOTLE                      R18 R19 ; [+3]
      205 LOADK                            R17 K65 ["TimedOut"]
      206 JUMP                             ; [+99]
      207 NEWCLOSURE                       R20 P2
      208 CAPTURE                          VAL R6
      209 CAPTURE                          VAL R16
      210 FASTPCALL                        pcall 1 ; [+2]
      211 GETIMPORT                        R19 K21 [pcall]
      213 CALL                             R19 1 2
      214 JUMPIF                           R19 ; [+9]
      215 GETUPVAL                         R21 7
      216 FASTCALL1                        TOSTRING R20 ; [+3]
      217 MOVE                             R23 R20
      218 GETIMPORT                        R22 K26 [tostring]
      220 CALL                             R22 1 1
      221 CALL                             R21 1 1
      222 MOVE                             R17 R21
      223 JUMP                             ; [+82]
      224 GETTABLEKS                       R22 R20 K66 ["statusCode"]
      226 FASTCALL1                        TYPEOF R22 ; [+2]
      227 GETIMPORT                        R21 K4 [typeof]
      229 CALL                             R21 1 1
      230 JUMPIFNOTEQKS                    R21 K39 ["number"] ; [+6]
      232 GETTABLEKS                       R21 R20 K66 ["statusCode"]
      234 LOADN                            R22 0
      235 JUMPIFNOTLT                      R21 R22 ; [+3]
      237 LOADK                            R17 K67 ["VideoProcessingFailed"]
      238 JUMP                             ; [+67]
      239 GETTABLEKS                       R22 R20 K68 ["progress"]
      241 GETTABLEKS                       R23 R20 K66 ["statusCode"]
      243 GETUPVAL                         R25 0
      244 GETTABLE                         R24 R25 R3
      245 JUMPIFNOTEQKB                    R24 TRUE ; [+2]
      247 LOADB                            R21 0 +1
      248 LOADB                            R21 1
      249 JUMPIF                           R21 ; [+2]
      250 LOADK                            R17 K64 ["Cancelled"]
      251 JUMP                             ; [+54]
      252 GETTABLEKS                       R22 R20 K66 ["statusCode"]
      254 JUMPIFEQKN                       R22 K69 [3] ; [+3]
      256 JUMPIFNOTEQKN                    R22 K70 [5] ; [+3]
      258 LOADK                            R21 K71 ["ModerationRejected"]
      259 JUMP                             ; [+33]
      260 JUMPIFNOTEQKN                    R22 K72 [4] ; [+3]
      262 LOADK                            R21 K67 ["VideoProcessingFailed"]
      263 JUMP                             ; [+29]
      264 JUMPIFNOTEQKN                    R22 K73 [7] ; [+3]
      266 LOADK                            R21 K74 ["VideoTooLong"]
      267 JUMP                             ; [+25]
      268 JUMPIFNOTEQKN                    R22 K75 [8] ; [+3]
      270 LOADK                            R21 K76 ["NoFullBody"]
      271 JUMP                             ; [+21]
      272 JUMPIFNOTEQKN                    R22 K77 [9] ; [+3]
      274 LOADK                            R21 K78 ["Unstable"]
      275 JUMP                             ; [+17]
      276 JUMPIFNOTEQKN                    R22 K79 [10] ; [+3]
      278 LOADK                            R21 K65 ["TimedOut"]
      279 JUMP                             ; [+13]
      280 JUMPIFNOTEQKN                    R22 K80 [11] ; [+3]
      282 LOADK                            R21 K64 ["Cancelled"]
      283 JUMP                             ; [+9]
      284 JUMPIFNOTEQKN                    R22 K81 [12] ; [+3]
      286 LOADK                            R21 K82 ["MultiplePeople"]
      287 JUMP                             ; [+5]
      288 JUMPIFNOTEQKN                    R22 K83 [2001] ; [+3]
      290 LOADK                            R21 K84 ["UploadFailed"]
      291 JUMP                             ; [+1]
      292 LOADNIL                          R21
      293 JUMPIFEQKNIL                     R21 ; [+3]
      295 MOVE                             R17 R21
      296 JUMP                             ; [+9]
      297 GETTABLEKS                       R22 R20 K66 ["statusCode"]
      299 JUMPIFEQKN                       R22 K85 [6] ; [+6]
      301 GETIMPORT                        R22 K88 [task.wait]
      303 LOADN                            R23 1
      304 CALL                             R22 1 0
      305 JUMPBACK                         ; [-111]
      306 JUMPIFEQKNIL                     R17 ; [+27]
      308 GETUPVAL                         R19 0
      309 LOADNIL                          R20
      310 SETTABLE                         R20 R19 R3
      311 DUPTABLE                         R19 K57 [{"failureReason", "message", "fileSizeBytes", "jobDurationMs"}]
      312 SETTABLEKS                       R17 R19 K16 ["failureReason"]
      314 GETUPVAL                         R22 3
      315 GETTABLE                         R21 R22 R17
      316 ORK                              R20 R21 K58 ["Video-to-animation failed with an unexpected error."]
      317 SETTABLEKS                       R20 R19 K17 ["message"]
      319 SETTABLEKS                       R8 R19 K46 ["fileSizeBytes"]
      321 GETIMPORT                        R23 K54 [os.clock]
      323 CALL                             R23 0 1
      324 SUB                              R22 R23 R9
      325 MULK                             R21 R22 K59 [1000]
      326 FASTCALL1                        MATH_FLOOR R21 ; [+2]
      327 GETIMPORT                        R20 K62 [math.floor]
      329 CALL                             R20 1 1
      330 SETTABLEKS                       R20 R19 K56 ["jobDurationMs"]
      332 CLOSEUPVALS                      R14
      333 RETURN                           R19 1
      334 NEWCLOSURE                       R20 P3
      335 CAPTURE                          VAL R6
      336 CAPTURE                          VAL R16
      337 FASTPCALL                        pcall 1 ; [+2]
      338 GETIMPORT                        R19 K21 [pcall]
      340 CALL                             R19 1 2
      341 JUMPIFNOT                        R19 ; [+22]
      342 FASTCALL1                        TYPEOF R20 ; [+3]
      343 MOVE                             R22 R20
      344 GETIMPORT                        R21 K4 [typeof]
      346 CALL                             R21 1 1
      347 JUMPIFNOTEQKS                    R21 K39 ["number"] ; [+16]
      349 LOADK                            R21 K89 ["rbxassetid://%*"]
      350 MOVE                             R23 R20
      351 NAMECALL                         R21 R21 K27 ["format"]
      353 CALL                             R21 2 1
      354 MOVE                             R12 R21
      355 NEWCLOSURE                       R22 P4
      356 CAPTURE                          VAL R6
      357 CAPTURE                          VAL R20
      358 FASTPCALL                        pcall 1 ; [+2]
      359 GETIMPORT                        R21 K21 [pcall]
      361 CALL                             R21 1 2
      362 JUMPIFNOT                        R21 ; [+1]
      363 MOVE                             R14 R22
      364 JUMPIFNOTEQKNIL                  R14 ; [+188]
      366 MOVE                             R22 R2
      367 LOADK                            R23 K90 [".fbx"]
      368 CONCAT                           R21 R22 R23
      369 NEWCLOSURE                       R23 P5
      370 CAPTURE                          VAL R6
      371 CAPTURE                          VAL R16
      372 CAPTURE                          VAL R21
      373 FASTPCALL                        pcall 1 ; [+2]
      374 GETIMPORT                        R22 K21 [pcall]
      376 CALL                             R22 1 2
      377 JUMPIF                           R22 ; [+27]
      378 DUPTABLE                         R24 K92 [{["failureReason"] = "NoAnimationInFbx", ["message"], ["fileSizeBytes"], ["jobDurationMs"]}]
      379 LOADK                            R26 K93 ["The converted FBX did not contain an animation."]
      380 LOADK                            R27 K94 [" ("]
      381 FASTCALL1                        TOSTRING R23 ; [+3]
      382 MOVE                             R29 R23
      383 GETIMPORT                        R28 K26 [tostring]
      385 CALL                             R28 1 1
      386 LOADK                            R29 K95 [")"]
      387 CONCAT                           R25 R26 R29
      388 SETTABLEKS                       R25 R24 K17 ["message"]
      390 SETTABLEKS                       R8 R24 K46 ["fileSizeBytes"]
      392 GETIMPORT                        R28 K54 [os.clock]
      394 CALL                             R28 0 1
      395 SUB                              R27 R28 R9
      396 MULK                             R26 R27 K59 [1000]
      397 FASTCALL1                        MATH_FLOOR R26 ; [+2]
      398 GETIMPORT                        R25 K62 [math.floor]
      400 CALL                             R25 1 1
      401 SETTABLEKS                       R25 R24 K56 ["jobDurationMs"]
      403 CLOSEUPVALS                      R14
      404 RETURN                           R24 1
      405 NEWCLOSURE                       R25 P6
      406 CAPTURE                          VAL R6
      407 CAPTURE                          VAL R21
      408 FASTPCALL                        pcall 1 ; [+2]
      409 GETIMPORT                        R24 K21 [pcall]
      411 CALL                             R24 1 2
      412 JUMPIF                           R24 ; [+27]
      413 DUPTABLE                         R26 K92 [{["failureReason"] = "NoAnimationInFbx", ["message"], ["fileSizeBytes"], ["jobDurationMs"]}]
      414 LOADK                            R28 K93 ["The converted FBX did not contain an animation."]
      415 LOADK                            R29 K94 [" ("]
      416 FASTCALL1                        TOSTRING R25 ; [+3]
      417 MOVE                             R31 R25
      418 GETIMPORT                        R30 K26 [tostring]
      420 CALL                             R30 1 1
      421 LOADK                            R31 K95 [")"]
      422 CONCAT                           R27 R28 R31
      423 SETTABLEKS                       R27 R26 K17 ["message"]
      425 SETTABLEKS                       R8 R26 K46 ["fileSizeBytes"]
      427 GETIMPORT                        R30 K54 [os.clock]
      429 CALL                             R30 0 1
      430 SUB                              R29 R30 R9
      431 MULK                             R28 R29 K59 [1000]
      432 FASTCALL1                        MATH_FLOOR R28 ; [+2]
      433 GETIMPORT                        R27 K62 [math.floor]
      435 CALL                             R27 1 1
      436 SETTABLEKS                       R27 R26 K56 ["jobDurationMs"]
      438 CLOSEUPVALS                      R14
      439 RETURN                           R26 1
      440 MOVE                             R14 R25
      441 JUMP                             ; [+111]
      442 NEWCLOSURE                       R16 P7
      443 CAPTURE                          VAL R6
      444 CAPTURE                          VAL R2
      445 CAPTURE                          VAL R10
      446 FASTPCALL                        pcall 1 ; [+2]
      447 GETIMPORT                        R15 K21 [pcall]
      449 CALL                             R15 1 2
      450 GETUPVAL                         R18 0
      451 GETTABLE                         R17 R18 R3
      452 JUMPIFNOT                        R17 ; [+19]
      453 GETUPVAL                         R17 0
      454 LOADNIL                          R18
      455 SETTABLE                         R18 R17 R3
      456 DUPTABLE                         R17 K97 [{["failureReason"] = "Cancelled", ["message"] = "Video-to-animation was cancelled.", ["fileSizeBytes"], ["jobDurationMs"]}]
      457 SETTABLEKS                       R8 R17 K46 ["fileSizeBytes"]
      459 GETIMPORT                        R21 K54 [os.clock]
      461 CALL                             R21 0 1
      462 SUB                              R20 R21 R9
      463 MULK                             R19 R20 K59 [1000]
      464 FASTCALL1                        MATH_FLOOR R19 ; [+2]
      465 GETIMPORT                        R18 K62 [math.floor]
      467 CALL                             R18 1 1
      468 SETTABLEKS                       R18 R17 K56 ["jobDurationMs"]
      470 CLOSEUPVALS                      R14
      471 RETURN                           R17 1
      472 JUMPIF                           R15 ; [+30]
      473 GETUPVAL                         R17 7
      474 FASTCALL1                        TOSTRING R16 ; [+3]
      475 MOVE                             R19 R16
      476 GETIMPORT                        R18 K26 [tostring]
      478 CALL                             R18 1 1
      479 CALL                             R17 1 1
      480 DUPTABLE                         R18 K57 [{"failureReason", "message", "fileSizeBytes", "jobDurationMs"}]
      481 SETTABLEKS                       R17 R18 K16 ["failureReason"]
      483 GETUPVAL                         R21 3
      484 GETTABLE                         R20 R21 R17
      485 ORK                              R19 R20 K58 ["Video-to-animation failed with an unexpected error."]
      486 SETTABLEKS                       R19 R18 K17 ["message"]
      488 SETTABLEKS                       R8 R18 K46 ["fileSizeBytes"]
      490 GETIMPORT                        R22 K54 [os.clock]
      492 CALL                             R22 0 1
      493 SUB                              R21 R22 R9
      494 MULK                             R20 R21 K59 [1000]
      495 FASTCALL1                        MATH_FLOOR R20 ; [+2]
      496 GETIMPORT                        R19 K62 [math.floor]
      498 CALL                             R19 1 1
      499 SETTABLEKS                       R19 R18 K56 ["jobDurationMs"]
      501 CLOSEUPVALS                      R14
      502 RETURN                           R18 1
      503 FASTCALL1                        TYPEOF R16 ; [+3]
      504 MOVE                             R19 R16
      505 GETIMPORT                        R18 K4 [typeof]
      507 CALL                             R18 1 1
      508 JUMPIFNOTEQKS                    R18 K5 ["string"] ; [+5]
      510 JUMPIFEQKS                       R16 K6 [""] ; [+3]
      512 MOVE                             R17 R16
      513 JUMP                             ; [+3]
      514 MOVE                             R18 R2
      515 LOADK                            R19 K90 [".fbx"]
      516 CONCAT                           R17 R18 R19
      517 NEWCLOSURE                       R19 P8
      518 CAPTURE                          VAL R6
      519 CAPTURE                          VAL R17
      520 FASTPCALL                        pcall 1 ; [+2]
      521 GETIMPORT                        R18 K21 [pcall]
      523 CALL                             R18 1 2
      524 JUMPIF                           R18 ; [+27]
      525 DUPTABLE                         R20 K92 [{["failureReason"] = "NoAnimationInFbx", ["message"], ["fileSizeBytes"], ["jobDurationMs"]}]
      526 LOADK                            R22 K93 ["The converted FBX did not contain an animation."]
      527 LOADK                            R23 K94 [" ("]
      528 FASTCALL1                        TOSTRING R19 ; [+3]
      529 MOVE                             R25 R19
      530 GETIMPORT                        R24 K26 [tostring]
      532 CALL                             R24 1 1
      533 LOADK                            R25 K95 [")"]
      534 CONCAT                           R21 R22 R25
      535 SETTABLEKS                       R21 R20 K17 ["message"]
      537 SETTABLEKS                       R8 R20 K46 ["fileSizeBytes"]
      539 GETIMPORT                        R24 K54 [os.clock]
      541 CALL                             R24 0 1
      542 SUB                              R23 R24 R9
      543 MULK                             R22 R23 K59 [1000]
      544 FASTCALL1                        MATH_FLOOR R22 ; [+2]
      545 GETIMPORT                        R21 K62 [math.floor]
      547 CALL                             R21 1 1
      548 SETTABLEKS                       R21 R20 K56 ["jobDurationMs"]
      550 CLOSEUPVALS                      R14
      551 RETURN                           R20 1
      552 MOVE                             R14 R19
      553 JUMPIFNOTEQKNIL                  R14 ; [+17]
      555 DUPTABLE                         R15 K98 [{["failureReason"] = "NoAnimationInFbx", ["message"] = "The converted FBX did not contain an animation.", ["fileSizeBytes"], ["jobDurationMs"]}]
      556 SETTABLEKS                       R8 R15 K46 ["fileSizeBytes"]
      558 GETIMPORT                        R19 K54 [os.clock]
      560 CALL                             R19 0 1
      561 SUB                              R18 R19 R9
      562 MULK                             R17 R18 K59 [1000]
      563 FASTCALL1                        MATH_FLOOR R17 ; [+2]
      564 GETIMPORT                        R16 K62 [math.floor]
      566 CALL                             R16 1 1
      567 SETTABLEKS                       R16 R15 K56 ["jobDurationMs"]
      569 CLOSEUPVALS                      R14
      570 RETURN                           R15 1
      571 GETUPVAL                         R16 0
      572 GETTABLE                         R15 R16 R3
      573 JUMPIFNOT                        R15 ; [+22]
      574 GETUPVAL                         R15 0
      575 LOADNIL                          R16
      576 SETTABLE                         R16 R15 R3
      577 NAMECALL                         R15 R14 K99 ["Destroy"]
      579 CALL                             R15 1 0
      580 DUPTABLE                         R15 K97 [{["failureReason"] = "Cancelled", ["message"] = "Video-to-animation was cancelled.", ["fileSizeBytes"], ["jobDurationMs"]}]
      581 SETTABLEKS                       R8 R15 K46 ["fileSizeBytes"]
      583 GETIMPORT                        R19 K54 [os.clock]
      585 CALL                             R19 0 1
      586 SUB                              R18 R19 R9
      587 MULK                             R17 R18 K59 [1000]
      588 FASTCALL1                        MATH_FLOOR R17 ; [+2]
      589 GETIMPORT                        R16 K62 [math.floor]
      591 CALL                             R16 1 1
      592 SETTABLEKS                       R16 R15 K56 ["jobDurationMs"]
      594 CLOSEUPVALS                      R14
      595 RETURN                           R15 1
      596 GETUPVAL                         R15 8
      597 MOVE                             R16 R14
      598 CALL                             R15 1 0
      599 GETUPVAL                         R15 9
      600 MOVE                             R16 R14
      601 GETUPVAL                         R17 10
      602 GETTABLEKS                       R17 R17 K100 ["getDefaultAnimationRigDataContentUrl"]
      604 LOADB                            R18 0
      605 CALL                             R17 1 -1
      606 CALL                             R15 -1 1
      607 MOVE                             R14 R15
      608 GETIMPORT                        R16 K11 [string.match]
      610 MOVE                             R17 R2
      611 LOADK                            R18 K102 ["([^/\\]+)%.[^%.]+$"]
      612 CALL                             R16 2 1
      613 ORK                              R15 R16 K101 ["Video"]
      614 GETIMPORT                        R16 K104 [string.gsub]
      616 MOVE                             R17 R15
      617 LOADK                            R18 K105 ["%."]
      618 LOADK                            R19 K106 ["_"]
      619 CALL                             R16 3 1
      620 GETUPVAL                         R17 11
      621 LOADK                            R19 K107 ["AnimationSaves"]
      622 NAMECALL                         R17 R17 K108 ["FindFirstChild"]
      624 CALL                             R17 2 1
      625 JUMPIFNOTEQKNIL                  R17 ; [+12]
      627 GETIMPORT                        R18 K111 [Instance.new]
      629 LOADK                            R19 K112 ["Folder"]
      630 CALL                             R18 1 1
      631 MOVE                             R17 R18
      632 LOADK                            R18 K107 ["AnimationSaves"]
      633 SETTABLEKS                       R18 R17 K113 ["Name"]
      635 GETUPVAL                         R18 11
      636 SETTABLEKS                       R18 R17 K114 ["Parent"]
      638 LOADK                            R19 K115 ["VideoAnimation_"]
      639 MOVE                             R20 R16
      640 CONCAT                           R18 R19 R20
      641 LOADN                            R19 1
      642 MOVE                             R22 R18
      643 NAMECALL                         R20 R17 K108 ["FindFirstChild"]
      645 CALL                             R20 2 1
      646 JUMPIFEQKNIL                     R20 ; [+10]
      648 ADDK                             R19 R19 K116 [1]
      649 LOADK                            R20 K117 ["VideoAnimation_%*_%*"]
      650 MOVE                             R22 R16
      651 MOVE                             R23 R19
      652 NAMECALL                         R20 R20 K27 ["format"]
      654 CALL                             R20 3 1
      655 MOVE                             R18 R20
      656 JUMPBACK                         ; [-15]
      657 SETTABLEKS                       R18 R14 K113 ["Name"]
      659 GETUPVAL                         R20 12
      660 LOADK                            R22 K118 ["AssistantAnimationFromVideo"]
      661 NAMECALL                         R20 R20 K119 ["TryBeginRecording"]
      663 CALL                             R20 2 1
      664 SETTABLEKS                       R17 R14 K114 ["Parent"]
      666 JUMPIFEQKNIL                     R20 ; [+8]
      668 GETUPVAL                         R21 12
      669 MOVE                             R23 R20
      670 GETIMPORT                        R24 K123 [Enum.FinishRecordingOperation.Commit]
      672 NAMECALL                         R21 R21 K124 ["FinishRecording"]
      674 CALL                             R21 3 0
      675 NAMECALL                         R21 R14 K125 ["GetFullName"]
      677 CALL                             R21 1 1
      678 JUMPIFNOTEQKNIL                  R12 ; [+69]
      680 GETTABLEKS                       R22 R1 K126 ["publishHeadless"]
      682 JUMPIFNOT                        R22 ; [+65]
      683 GETUPVAL                         R23 0
      684 GETTABLE                         R22 R23 R3
      685 JUMPIFNOT                        R22 ; [+21]
      686 GETUPVAL                         R22 0
      687 LOADNIL                          R23
      688 SETTABLE                         R23 R22 R3
      689 DUPTABLE                         R22 K128 [{["failureReason"] = "Cancelled", ["message"] = "Video-to-animation was cancelled.", ["clipPath"], ["fileSizeBytes"], ["jobDurationMs"]}]
      690 SETTABLEKS                       R21 R22 K127 ["clipPath"]
      692 SETTABLEKS                       R8 R22 K46 ["fileSizeBytes"]
      694 GETIMPORT                        R26 K54 [os.clock]
      696 CALL                             R26 0 1
      697 SUB                              R25 R26 R9
      698 MULK                             R24 R25 K59 [1000]
      699 FASTCALL1                        MATH_FLOOR R24 ; [+2]
      700 GETIMPORT                        R23 K62 [math.floor]
      702 CALL                             R23 1 1
      703 SETTABLEKS                       R23 R22 K56 ["jobDurationMs"]
      705 CLOSEUPVALS                      R14
      706 RETURN                           R22 1
      707 GETTABLEKS                       R22 R6 K129 ["publishAnimationHeadlessAsync"]
      709 JUMPIFEQKNIL                     R22 ; [+38]
      711 NEWCLOSURE                       R24 P9
      712 CAPTURE                          VAL R22
      713 CAPTURE                          REF R14
      714 FASTPCALL                        pcall 1 ; [+2]
      715 GETIMPORT                        R23 K21 [pcall]
      717 CALL                             R23 1 3
      718 JUMPIF                           R23 ; [+7]
      719 FASTCALL1                        TOSTRING R24 ; [+3]
      720 MOVE                             R27 R24
      721 GETIMPORT                        R26 K26 [tostring]
      723 CALL                             R26 1 1
      724 MOVE                             R13 R26
      725 JUMP                             ; [+22]
      726 FASTCALL1                        TYPEOF R24 ; [+3]
      727 MOVE                             R27 R24
      728 GETIMPORT                        R26 K4 [typeof]
      730 CALL                             R26 1 1
      731 JUMPIFNOTEQKS                    R26 K39 ["number"] ; [+8]
      733 LOADK                            R26 K89 ["rbxassetid://%*"]
      734 MOVE                             R28 R24
      735 NAMECALL                         R26 R26 K27 ["format"]
      737 CALL                             R26 2 1
      738 MOVE                             R12 R26
      739 JUMP                             ; [+8]
      740 FASTCALL1                        TYPEOF R25 ; [+3]
      741 MOVE                             R27 R25
      742 GETIMPORT                        R26 K4 [typeof]
      744 CALL                             R26 1 1
      745 JUMPIFNOTEQKS                    R26 K5 ["string"] ; [+2]
      747 MOVE                             R13 R25
      748 GETUPVAL                         R22 0
      749 LOADNIL                          R23
      750 SETTABLE                         R23 R22 R3
      751 DUPTABLE                         R22 K134 [{["status"] = "Animation generated from video successfully", ["clipPath"], ["publishedAssetId"], ["publishError"], ["fileSizeBytes"], ["jobDurationMs"]}]
      752 SETTABLEKS                       R21 R22 K127 ["clipPath"]
      754 SETTABLEKS                       R12 R22 K132 ["publishedAssetId"]
      756 SETTABLEKS                       R13 R22 K133 ["publishError"]
      758 SETTABLEKS                       R8 R22 K46 ["fileSizeBytes"]
      760 GETIMPORT                        R26 K54 [os.clock]
      762 CALL                             R26 0 1
      763 SUB                              R25 R26 R9
      764 MULK                             R24 R25 K59 [1000]
      765 FASTCALL1                        MATH_FLOOR R24 ; [+2]
      766 GETIMPORT                        R23 K62 [math.floor]
      768 CALL                             R23 1 1
      769 SETTABLEKS                       R23 R22 K56 ["jobDurationMs"]
      771 CLOSEUPVALS                      R14
      772 RETURN                           R22 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K1 [{"toolUseId"}]
        3 GETUPVAL                         R4 2
        4 SETTABLEKS                       R4 R3 K0 ["toolUseId"]
        6 NAMECALL                         R0 R0 K2 ["InvokeAsync"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_18:
        0 GETIMPORT                        R0 K2 [task.wait]
        2 LOADK                            R1 K3 [0.25]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K4 ["signal"]
        7 JUMPIFEQKNIL                     R0 ; [+16]
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K4 ["signal"]
       12 GETTABLEKS                       R0 R0 K5 ["aborted"]
       14 JUMPIFNOT                        R0 ; [+9]
       15 NEWCLOSURE                       R1 P0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          UPVAL U3
       19 FASTPCALL                        pcall 1 ; [+2]
       20 GETIMPORT                        R0 K7 [pcall]
       22 CALL                             R0 1 0
       23 RETURN                           R0 0
       24 JUMPBACK                         ; [-25]
       25 RETURN                           R0 0

PROTO_19:
        0 RETURN                           R0 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["InvokeAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_21:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R3 R1 K0 ["toolId"]
        3 JUMP                             ; [+1]
        4 LOADNIL                          R3
        5 LOADB                            R5 0
        6 FASTCALL1                        TYPEOF R3 ; [+3]
        7 MOVE                             R7 R3
        8 GETIMPORT                        R6 K2 [typeof]
       10 CALL                             R6 1 1
       11 JUMPIFNOTEQKS                    R6 K3 ["string"] ; [+5]
       13 JUMPIFNOTEQKS                    R3 K4 [""] ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 FASTCALL2K                       ASSERT R5 K5 ; [+4]
       19 LOADK                            R6 K5 ["AnimationFromVideoTool handler requires meta.toolId"]
       20 GETIMPORT                        R4 K7 [assert]
       22 CALL                             R4 2 0
       23 LOADB                            R4 0
       24 JUMPIFEQKNIL                     R1 ; [+7]
       26 GETTABLEKS                       R5 R1 K8 ["isThirdPartyRequest"]
       28 JUMPIFEQKB                       R5 TRUE ; [+2]
       30 LOADB                            R4 0 +1
       31 LOADB                            R4 1
       32 GETIMPORT                        R5 K11 [os.clock]
       34 CALL                             R5 0 1
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K12 ["resolveTargetAsync"]
       38 GETUPVAL                         R7 1
       39 GETUPVAL                         R8 2
       40 GETTABLEKS                       R8 R8 K13 ["Types"]
       42 GETTABLEKS                       R8 R8 K14 ["Edit"]
       44 CALL                             R6 2 1
       45 GETTABLEKS                       R8 R0 K15 ["video_path"]
       47 FASTCALL1                        TYPEOF R8 ; [+3]
       48 MOVE                             R10 R8
       49 GETIMPORT                        R9 K2 [typeof]
       51 CALL                             R9 1 1
       52 JUMPIFNOTEQKS                    R9 K3 ["string"] ; [+3]
       54 JUMPIFNOTEQKS                    R8 K4 [""] ; [+3]
       56 LOADK                            R7 K16 ["InvalidPath"]
       57 JUMP                             ; [+33]
       58 GETUPVAL                         R9 3
       59 GETTABLEKS                       R9 R9 K17 ["isAbsolute"]
       61 MOVE                             R10 R8
       62 CALL                             R9 1 1
       63 JUMPIFNOT                        R9 ; [+6]
       64 GETUPVAL                         R9 3
       65 GETTABLEKS                       R9 R9 K18 ["hasRelativeSegment"]
       67 MOVE                             R10 R8
       68 CALL                             R9 1 1
       69 JUMPIFNOT                        R9 ; [+2]
       70 LOADK                            R7 K16 ["InvalidPath"]
       71 JUMP                             ; [+19]
       72 GETUPVAL                         R10 4
       73 GETIMPORT                        R12 K20 [string.match]
       75 MOVE                             R13 R8
       76 LOADK                            R14 K21 ["%.([^%./\\]+)$"]
       77 CALL                             R12 2 1
       78 JUMPIFNOT                        R12 ; [+6]
       79 GETIMPORT                        R13 K23 [string.lower]
       81 MOVE                             R14 R12
       82 CALL                             R13 1 1
       83 MOVE                             R11 R13
       84 JUMP                             ; [+1]
       85 LOADK                            R11 K4 [""]
       86 GETTABLE                         R9 R10 R11
       87 JUMPIF                           R9 ; [+2]
       88 LOADK                            R7 K24 ["UnsupportedFileType"]
       89 JUMP                             ; [+1]
       90 LOADNIL                          R7
       91 JUMPIFEQKNIL                     R7 ; [+51]
       93 DUPTABLE                         R8 K28 [{["failureReason"], ["jobDurationMs"] = 0}]
       94 SETTABLEKS                       R7 R8 K25 ["failureReason"]
       96 JUMPIFNOT                        R4 ; [+12]
       97 GETUPVAL                         R9 5
       98 GETTABLEKS                       R9 R9 K29 ["toString"]
      100 DUPTABLE                         R10 K33 [{["status"] = "Animation generation from video failed", ["failureReason"], ["message"]}]
      101 SETTABLEKS                       R7 R10 K25 ["failureReason"]
      103 GETUPVAL                         R12 6
      104 GETTABLE                         R11 R12 R7
      105 SETTABLEKS                       R11 R10 K32 ["message"]
      107 CALL                             R9 1 1
      108 JUMP                             ; [+2]
      109 GETUPVAL                         R10 6
      110 GETTABLE                         R9 R10 R7
      111 GETUPVAL                         R10 7
      112 GETTABLEKS                       R10 R10 K34 ["logCompleted"]
      114 GETUPVAL                         R11 8
      115 GETTABLEKS                       R11 R11 K35 ["EventLogger"]
      117 DUPTABLE                         R12 K45 [{["requestId"], ["meta"], ["success"] = False, ["failureReason"], ["durationMilliseconds"] = 0, ["fileSizeBytes"] = , ["published"] = False, ["cancelled"] = False}]
      118 SETTABLEKS                       R3 R12 K36 ["requestId"]
      120 SETTABLEKS                       R1 R12 K37 ["meta"]
      122 SETTABLEKS                       R7 R12 K25 ["failureReason"]
      124 CALL                             R10 2 0
      125 GETUPVAL                         R10 9
      126 CALL                             R10 0 1
      127 MOVE                             R12 R9
      128 NAMECALL                         R10 R10 K46 ["addText"]
      130 CALL                             R10 2 1
      131 MOVE                             R12 R8
      132 NAMECALL                         R10 R10 K47 ["setStructuredContent"]
      134 CALL                             R10 2 1
      135 LOADB                            R12 1
      136 NAMECALL                         R10 R10 K48 ["setError"]
      138 CALL                             R10 2 1
      139 NAMECALL                         R10 R10 K49 ["build"]
      141 CALL                             R10 1 -1
      142 RETURN                           R10 -1
      143 DUPTABLE                         R8 K54 [{"toolUseId", "videoPath", "instancePath", "isThirdPartyRequest", "publishHeadless"}]
      144 SETTABLEKS                       R3 R8 K50 ["toolUseId"]
      146 GETTABLEKS                       R9 R0 K15 ["video_path"]
      148 SETTABLEKS                       R9 R8 K51 ["videoPath"]
      150 JUMPIFNOT                        R4 ; [+2]
      151 LOADNIL                          R9
      152 JUMP                             ; [+2]
      153 GETTABLEKS                       R9 R0 K55 ["instance_path"]
      155 SETTABLEKS                       R9 R8 K52 ["instancePath"]
      157 SETTABLEKS                       R4 R8 K8 ["isThirdPartyRequest"]
      159 MOVE                             R9 R4
      160 JUMPIFNOT                        R9 ; [+3]
      161 GETUPVAL                         R9 10
      162 GETTABLEKS                       R9 R9 K56 ["FFlagAssistantAnimationGenEnablePublishForMCP"]
      164 SETTABLEKS                       R9 R8 K53 ["publishHeadless"]
      166 GETIMPORT                        R9 K59 [task.spawn]
      168 NEWCLOSURE                       R10 P0
      169 CAPTURE                          VAL R2
      170 CAPTURE                          UPVAL U11
      171 CAPTURE                          VAL R6
      172 CAPTURE                          VAL R3
      173 CALL                             R9 1 1
      174 GETUPVAL                         R11 5
      175 GETTABLEKS                       R11 R11 K60 ["runWithProgressLoop"]
      177 DUPCLOSURE                       R12 K61 [PROTO_19]
      178 GETTABLEKS                       R13 R2 K62 ["sendProgress"]
      180 NEWCLOSURE                       R14 P2
      181 CAPTURE                          UPVAL U12
      182 CAPTURE                          VAL R6
      183 CAPTURE                          VAL R8
      184 FASTPCALL                        xpcall 4 ; [+2]
      185 GETIMPORT                        R10 K64 [xpcall]
      187 CALL                             R10 4 2
      188 GETIMPORT                        R12 K66 [task.cancel]
      190 MOVE                             R13 R9
      191 CALL                             R12 1 0
      192 LOADB                            R12 0
      193 GETTABLEKS                       R13 R2 K67 ["signal"]
      195 JUMPIFEQKNIL                     R13 ; [+5]
      197 GETTABLEKS                       R12 R2 K67 ["signal"]
      199 GETTABLEKS                       R12 R12 K68 ["aborted"]
      201 JUMPIF                           R10 ; [+30]
      202 GETUPVAL                         R13 7
      203 GETTABLEKS                       R13 R13 K34 ["logCompleted"]
      205 GETUPVAL                         R14 8
      206 GETTABLEKS                       R14 R14 K35 ["EventLogger"]
      208 DUPTABLE                         R15 K70 [{["requestId"], ["meta"], ["success"] = False, ["failureReason"] = "Error", ["durationMilliseconds"], ["fileSizeBytes"] = , ["published"] = False, ["cancelled"]}]
      209 SETTABLEKS                       R3 R15 K36 ["requestId"]
      211 SETTABLEKS                       R1 R15 K37 ["meta"]
      213 GETIMPORT                        R19 K11 [os.clock]
      215 CALL                             R19 0 1
      216 SUB                              R18 R19 R5
      217 MULK                             R17 R18 K71 [1000]
      218 FASTCALL1                        MATH_FLOOR R17 ; [+2]
      219 GETIMPORT                        R16 K74 [math.floor]
      221 CALL                             R16 1 1
      222 SETTABLEKS                       R16 R15 K40 ["durationMilliseconds"]
      224 SETTABLEKS                       R12 R15 K44 ["cancelled"]
      226 CALL                             R13 2 0
      227 GETIMPORT                        R13 K76 [error]
      229 MOVE                             R14 R11
      230 LOADN                            R15 0
      231 CALL                             R13 2 0
      232 GETTABLEKS                       R14 R11 K25 ["failureReason"]
      234 JUMPIFNOTEQKNIL                  R14 ; [+2]
      236 LOADB                            R13 0 +1
      237 LOADB                            R13 1
      238 GETTABLEKS                       R14 R11 K26 ["jobDurationMs"]
      240 JUMPIF                           R14 ; [+9]
      241 GETIMPORT                        R17 K11 [os.clock]
      243 CALL                             R17 0 1
      244 SUB                              R16 R17 R5
      245 MULK                             R15 R16 K71 [1000]
      246 FASTCALL1                        MATH_FLOOR R15 ; [+2]
      247 GETIMPORT                        R14 K74 [math.floor]
      249 CALL                             R14 1 1
      250 GETUPVAL                         R15 7
      251 GETTABLEKS                       R15 R15 K34 ["logCompleted"]
      253 GETUPVAL                         R16 8
      254 GETTABLEKS                       R16 R16 K35 ["EventLogger"]
      256 DUPTABLE                         R17 K77 [{"requestId", "meta", "success", "failureReason", "durationMilliseconds", "fileSizeBytes", "published", "cancelled"}]
      257 SETTABLEKS                       R3 R17 K36 ["requestId"]
      259 SETTABLEKS                       R1 R17 K37 ["meta"]
      261 NOT                              R18 R13
      262 SETTABLEKS                       R18 R17 K38 ["success"]
      264 GETTABLEKS                       R18 R11 K25 ["failureReason"]
      266 SETTABLEKS                       R18 R17 K25 ["failureReason"]
      268 SETTABLEKS                       R14 R17 K40 ["durationMilliseconds"]
      270 GETTABLEKS                       R18 R11 K41 ["fileSizeBytes"]
      272 SETTABLEKS                       R18 R17 K41 ["fileSizeBytes"]
      274 GETTABLEKS                       R19 R11 K78 ["publishedAssetId"]
      276 JUMPIFNOTEQKNIL                  R19 ; [+2]
      278 LOADB                            R18 0 +1
      279 LOADB                            R18 1
      280 SETTABLEKS                       R18 R17 K43 ["published"]
      282 MOVE                             R18 R12
      283 JUMPIF                           R18 ; [+6]
      284 GETTABLEKS                       R19 R11 K25 ["failureReason"]
      286 JUMPIFEQKS                       R19 K79 ["Cancelled"] ; [+2]
      288 LOADB                            R18 0 +1
      289 LOADB                            R18 1
      290 SETTABLEKS                       R18 R17 K44 ["cancelled"]
      292 CALL                             R15 2 0
      293 JUMPIFNOT                        R13 ; [+10]
      294 GETTABLEKS                       R15 R11 K32 ["message"]
      296 JUMPIF                           R15 ; [+8]
      297 GETUPVAL                         R16 6
      298 GETTABLEKS                       R17 R11 K25 ["failureReason"]
      300 GETTABLE                         R15 R16 R17
      301 JUMPIF                           R15 ; [+3]
      302 LOADK                            R15 K80 ["Video-to-animation failed with an unexpected error."]
      303 JUMP                             ; [+1]
      304 LOADNIL                          R15
      305 JUMPIFNOT                        R4 ; [+30]
      306 GETUPVAL                         R16 5
      307 GETTABLEKS                       R16 R16 K29 ["toString"]
      309 DUPTABLE                         R17 K83 [{"status", "clipPath", "publishedAssetId", "publishError", "failureReason", "message"}]
      310 JUMPIFNOT                        R13 ; [+2]
      311 LOADK                            R18 K31 ["Animation generation from video failed"]
      312 JUMP                             ; [+1]
      313 LOADK                            R18 K84 ["Animation generated from video successfully"]
      314 SETTABLEKS                       R18 R17 K30 ["status"]
      316 GETTABLEKS                       R18 R11 K81 ["clipPath"]
      318 SETTABLEKS                       R18 R17 K81 ["clipPath"]
      320 GETTABLEKS                       R18 R11 K78 ["publishedAssetId"]
      322 SETTABLEKS                       R18 R17 K78 ["publishedAssetId"]
      324 GETTABLEKS                       R18 R11 K82 ["publishError"]
      326 SETTABLEKS                       R18 R17 K82 ["publishError"]
      328 GETTABLEKS                       R18 R11 K25 ["failureReason"]
      330 SETTABLEKS                       R18 R17 K25 ["failureReason"]
      332 SETTABLEKS                       R15 R17 K32 ["message"]
      334 CALL                             R16 1 1
      335 JUMP                             ; [+4]
      336 JUMPIFNOT                        R13 ; [+2]
      337 MOVE                             R16 R15
      338 JUMP                             ; [+1]
      339 LOADK                            R16 K84 ["Animation generated from video successfully"]
      340 GETUPVAL                         R17 9
      341 CALL                             R17 0 1
      342 MOVE                             R19 R16
      343 NAMECALL                         R17 R17 K46 ["addText"]
      345 CALL                             R17 2 1
      346 DUPTABLE                         R19 K85 [{"clipPath", "jobDurationMs", "failureReason", "publishedAssetId", "publishError"}]
      347 GETTABLEKS                       R20 R11 K81 ["clipPath"]
      349 SETTABLEKS                       R20 R19 K81 ["clipPath"]
      351 SETTABLEKS                       R14 R19 K26 ["jobDurationMs"]
      353 GETTABLEKS                       R20 R11 K25 ["failureReason"]
      355 SETTABLEKS                       R20 R19 K25 ["failureReason"]
      357 GETTABLEKS                       R20 R11 K78 ["publishedAssetId"]
      359 SETTABLEKS                       R20 R19 K78 ["publishedAssetId"]
      361 GETTABLEKS                       R20 R11 K82 ["publishError"]
      363 SETTABLEKS                       R20 R19 K82 ["publishError"]
      365 NAMECALL                         R17 R17 K47 ["setStructuredContent"]
      367 CALL                             R17 2 1
      368 MOVE                             R19 R13
      369 NAMECALL                         R17 R17 K48 ["setError"]
      371 CALL                             R17 2 1
      372 NAMECALL                         R17 R17 K49 ["build"]
      374 CALL                             R17 1 -1
      375 RETURN                           R17 -1

PROTO_22:
        0 DUPTABLE                         R2 K2 [{[1] = True}]
        1 RETURN                           R2 1

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETTABLEKS                       R2 R0 K1 ["net"]
        4 GETTABLEKS                       R3 R0 K2 ["destroying"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["invoke"]
        9 MOVE                             R5 R2
       10 LOADK                            R6 K4 ["AnimationFromVideoTool.Run"]
       11 CALL                             R4 2 1
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K3 ["invoke"]
       15 MOVE                             R6 R2
       16 LOADK                            R7 K5 ["AnimationFromVideoTool.Cancel"]
       17 CALL                             R5 2 1
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K6 ["new"]
       21 CALL                             R6 0 1
       22 NEWTABLE                         R7 0 0
       24 NAMECALL                         R8 R2 K7 ["GetIdentity"]
       26 CALL                             R8 1 1
       27 GETUPVAL                         R9 2
       28 GETTABLEKS                       R9 R9 K8 ["Identity"]
       30 GETTABLEKS                       R9 R9 K9 ["Standalone"]
       32 JUMPIFEQ                         R8 R9 ; [+29]
       34 NEWCLOSURE                       R12 P0
       35 CAPTURE                          VAL R7
       36 NAMECALL                         R10 R5 K10 ["Connect"]
       38 CALL                             R10 2 -1
       39 NAMECALL                         R8 R6 K11 ["Add"]
       41 CALL                             R8 -1 0
       42 NEWCLOSURE                       R12 P1
       43 CAPTURE                          VAL R7
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          UPVAL U5
       47 CAPTURE                          UPVAL U6
       48 CAPTURE                          VAL R1
       49 CAPTURE                          UPVAL U7
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U9
       52 CAPTURE                          UPVAL U10
       53 CAPTURE                          UPVAL U11
       54 CAPTURE                          UPVAL U12
       55 CAPTURE                          UPVAL U13
       56 NAMECALL                         R10 R4 K10 ["Connect"]
       58 CALL                             R10 2 -1
       59 NAMECALL                         R8 R6 K11 ["Add"]
       61 CALL                             R8 -1 0
       62 NEWCLOSURE                       R10 P2
       63 CAPTURE                          VAL R6
       64 NAMECALL                         R8 R3 K12 ["Once"]
       66 CALL                             R8 2 0
       67 NEWCLOSURE                       R8 P3
       68 CAPTURE                          UPVAL U14
       69 CAPTURE                          VAL R2
       70 CAPTURE                          UPVAL U15
       71 CAPTURE                          UPVAL U3
       72 CAPTURE                          UPVAL U4
       73 CAPTURE                          UPVAL U16
       74 CAPTURE                          UPVAL U5
       75 CAPTURE                          UPVAL U17
       76 CAPTURE                          VAL R1
       77 CAPTURE                          UPVAL U18
       78 CAPTURE                          UPVAL U7
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R4
       81 GETUPVAL                         R9 19
       82 GETTABLEKS                       R9 R9 K13 ["define"]
       84 CALL                             R9 0 1
       85 GETUPVAL                         R11 20
       86 GETTABLEKS                       R11 R11 K14 ["AnimationFromVideo"]
       88 NAMECALL                         R9 R9 K15 ["setName"]
       90 CALL                             R9 2 1
       91 LOADK                            R11 K16 ["Convert a local video file (.mp4 or .mov) into a Roblox KeyframeSequence via video-to-animation. Pass an absolute video_path; a path returned by video_capture can be used directly. Uploads the file to Roblox servers for processing. External MCP clients may only use paths under creator-approved upload directories (Assistant Settings -> MCP Permissions)."]
       92 NAMECALL                         R9 R9 K17 ["setDescription"]
       94 CALL                             R9 2 1
       95 LOADK                            R11 K18 ["video_path"]
       96 DUPTABLE                         R12 K23 [{["type"] = "string", ["description"] = "Absolute local path to a .mp4 or .mov file (for example a video_capture artifact path). For external MCP, the path must sit under an approved upload directory."}]
       97 NAMECALL                         R9 R9 K24 ["addArgument"]
       99 CALL                             R9 3 1
      100 LOADK                            R11 K25 ["instance_path"]
      101 DUPTABLE                         R12 K27 [{["type"] = "string", ["description"] = "Optional Studio-only path to a rig Model. Ignored for external MCP clients. MVP may not attach playback."}]
      102 NAMECALL                         R9 R9 K28 ["addOptionalArgument"]
      104 CALL                             R9 3 1
      105 LOADK                            R11 K29 ["Generate Animation From Video"]
      106 NAMECALL                         R9 R9 K30 ["setTitle"]
      108 CALL                             R9 2 1
      109 DUPTABLE                         R11 K38 [{["title"] = "Generate Animation From Video", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = True}]
      110 NAMECALL                         R9 R9 K39 ["setAnnotations"]
      112 CALL                             R9 2 1
      113 MOVE                             R11 R8
      114 NAMECALL                         R9 R9 K40 ["setHandler"]
      116 CALL                             R9 2 1
      117 NAMECALL                         R9 R9 K41 ["build"]
      119 CALL                             R9 1 1
      120 DUPCLOSURE                       R10 K42 [PROTO_22]
      121 DUPTABLE                         R11 K47 [{"availableDataModelTypes", "definition", "getPreExecuteWarning", "toolCallOptions"}]
      122 NEWTABLE                         R12 0 1
      124 GETUPVAL                         R13 15
      125 GETTABLEKS                       R13 R13 K48 ["Types"]
      127 GETTABLEKS                       R13 R13 K49 ["Edit"]
      129 SETLIST                          R12 R13 1 [1]
      131 SETTABLEKS                       R12 R11 K43 ["availableDataModelTypes"]
      133 SETTABLEKS                       R9 R11 K44 ["definition"]
      135 SETTABLEKS                       R10 R11 K45 ["getPreExecuteWarning"]
      137 DUPTABLE                         R12 K51 [{["resetTimeoutOnProgress"] = True}]
      138 SETTABLEKS                       R12 R11 K46 ["toolCallOptions"]
      140 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["ChangeHistoryService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["ServerStorage"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETTABLEKS                       R3 R0 K9 ["Parent"]
       21 GETIMPORT                        R4 K11 [require]
       23 GETTABLEKS                       R5 R3 K12 ["Bin"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K11 [require]
       28 GETTABLEKS                       R6 R3 K13 ["DMNetworking"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K11 [require]
       33 GETTABLEKS                       R7 R3 K14 ["ModelContextProtocol"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K11 [require]
       38 GETTABLEKS                       R8 R0 K15 ["Util"]
       40 GETTABLEKS                       R8 R8 K16 ["AnimationFromVideoTelemetry"]
       42 CALL                             R7 1 1
       43 GETIMPORT                        R8 K11 [require]
       45 GETTABLEKS                       R9 R0 K15 ["Util"]
       47 GETTABLEKS                       R9 R9 K17 ["AnimationGen"]
       49 GETTABLEKS                       R9 R9 K18 ["AnimationGenConstants"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K11 [require]
       54 GETTABLEKS                       R10 R0 K15 ["Util"]
       56 GETTABLEKS                       R10 R10 K19 ["DataModelType"]
       58 CALL                             R9 1 1
       59 GETIMPORT                        R10 K11 [require]
       61 GETTABLEKS                       R11 R0 K20 ["Flags"]
       63 CALL                             R10 1 1
       64 GETIMPORT                        R11 K11 [require]
       66 GETTABLEKS                       R12 R0 K15 ["Util"]
       68 GETTABLEKS                       R12 R12 K21 ["LocalFilePath"]
       70 CALL                             R11 1 1
       71 GETIMPORT                        R12 K11 [require]
       73 GETTABLEKS                       R13 R0 K15 ["Util"]
       75 GETTABLEKS                       R13 R13 K22 ["NetworkingIdentity"]
       77 CALL                             R12 1 1
       78 GETIMPORT                        R13 K11 [require]
       80 GETTABLEKS                       R14 R0 K23 ["Tools"]
       82 GETTABLEKS                       R14 R14 K24 ["ToolTypes"]
       84 CALL                             R13 1 1
       85 GETIMPORT                        R14 K11 [require]
       87 GETTABLEKS                       R15 R0 K15 ["Util"]
       89 GETTABLEKS                       R15 R15 K25 ["ToolUtils"]
       91 CALL                             R14 1 1
       92 GETIMPORT                        R15 K11 [require]
       94 GETTABLEKS                       R16 R0 K26 ["Types"]
       96 CALL                             R15 1 1
       97 GETIMPORT                        R16 K11 [require]
       99 GETTABLEKS                       R17 R0 K15 ["Util"]
      101 GETTABLEKS                       R17 R17 K27 ["UploadDirectories"]
      103 CALL                             R16 1 1
      104 GETIMPORT                        R17 K11 [require]
      106 GETTABLEKS                       R18 R0 K15 ["Util"]
      108 GETTABLEKS                       R18 R18 K17 ["AnimationGen"]
      110 GETTABLEKS                       R18 R18 K28 ["addHumanoidRootPartToKeyframeSequence"]
      112 CALL                             R17 1 1
      113 GETIMPORT                        R18 K11 [require]
      115 GETTABLEKS                       R19 R0 K15 ["Util"]
      117 GETTABLEKS                       R19 R19 K17 ["AnimationGen"]
      119 GETTABLEKS                       R19 R19 K29 ["attachMannequinAnimationRigData"]
      121 CALL                             R18 1 1
      122 GETTABLEKS                       R19 R5 K30 ["Remote"]
      124 GETTABLEKS                       R20 R6 K15 ["Util"]
      126 GETTABLEKS                       R20 R20 K31 ["ToolBuilder"]
      128 GETTABLEKS                       R21 R6 K15 ["Util"]
      130 GETTABLEKS                       R21 R21 K32 ["ToolResult"]
      132 GETTABLEKS                       R22 R13 K33 ["ToolNames"]
      134 DUPTABLE                         R23 K37 [{["mp4"] = True, ["mov"] = True}]
      135 DUPTABLE                         R24 K74 [{["FileNotFound"] = "The video file was not found.", ["UnsupportedFileType"] = "Only .mp4 and .mov video files are supported.", ["FileTooLarge"] = "The video file exceeds the 100 MB limit.", ["FileSizeUnknown"] = "Could not determine the video file size; refusing to upload.", ["InvalidPath"] = "video_path must be an absolute local path without '.' or '..' segments.", ["OutputNotWritable"] = "The directory containing the video is not writable (FBX is written next to the input).", ["UploadDirectoryNotApproved"] = "video_path is not inside a directory approved for uploads. Ask the creator to add the file's directory to the approved upload directories in Assistant Settings -> MCP Permissions, then retry.", ["NoAnimationInFbx"] = "The converted FBX did not contain an animation.", ["Cancelled"] = "Video-to-animation was cancelled.", ["UploadFailed"] = "Uploading the video failed.", ["VideoTooLong"] = "The video is too long.", ["NoFullBody"] = "No full-body person was detected in the video.", ["MultiplePeople"] = "Multiple people were detected; use a single-person video.", ["Unstable"] = "The subject was too unstable in the video.", ["ModerationRejected"] = "The video did not comply with moderation rules.", ["TimedOut"] = "Video-to-animation timed out.", ["VideoProcessingFailed"] = "Video processing failed.", ["Error"] = "Video-to-animation failed with an unexpected error."}]
      136 DUPCLOSURE                       R25 K75 [PROTO_0]
      137 DUPCLOSURE                       R26 K76 [PROTO_1]
      138 DUPCLOSURE                       R27 K77 [PROTO_2]
      139 DUPCLOSURE                       R28 K78 [PROTO_3]
      140 CAPTURE                          VAL R11
      141 CAPTURE                          VAL R23
      142 DUPCLOSURE                       R29 K79 [PROTO_23]
      143 CAPTURE                          VAL R19
      144 CAPTURE                          VAL R4
      145 CAPTURE                          VAL R5
      146 CAPTURE                          VAL R11
      147 CAPTURE                          VAL R23
      148 CAPTURE                          VAL R24
      149 CAPTURE                          VAL R16
      150 CAPTURE                          VAL R10
      151 CAPTURE                          VAL R26
      152 CAPTURE                          VAL R17
      153 CAPTURE                          VAL R18
      154 CAPTURE                          VAL R8
      155 CAPTURE                          VAL R2
      156 CAPTURE                          VAL R1
      157 CAPTURE                          VAL R12
      158 CAPTURE                          VAL R9
      159 CAPTURE                          VAL R14
      160 CAPTURE                          VAL R7
      161 CAPTURE                          VAL R21
      162 CAPTURE                          VAL R20
      163 CAPTURE                          VAL R22
      164 RETURN                           R29 1
