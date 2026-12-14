PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 MOVE                             R3 R0
        3 NAMECALL                         R1 R1 K0 ["addText"]
        5 CALL                             R1 2 1
        6 LOADB                            R3 1
        7 NAMECALL                         R1 R1 K1 ["setError"]
        9 CALL                             R1 2 1
       10 NAMECALL                         R1 R1 K2 ["build"]
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_1:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["number"] ; [+10]
        8 LOADB                            R1 0
        9 LOADN                            R2 0
       10 JUMPIFNOTLT                      R2 R0 ; [+6]
       12 MODK                             R2 R0 K3 [1]
       13 JUMPIFEQKN                       R2 K4 [0] ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_2:
        0 LOADB                            R1 1
        1 GETIMPORT                        R2 K2 [string.match]
        3 MOVE                             R3 R0
        4 LOADK                            R4 K3 ["^/"]
        5 CALL                             R2 2 1
        6 JUMPIFNOTEQKNIL                  R2 ; [+18]
        8 LOADB                            R1 1
        9 GETIMPORT                        R2 K2 [string.match]
       11 MOVE                             R3 R0
       12 LOADK                            R4 K4 ["^%a:[/\\]"]
       13 CALL                             R2 2 1
       14 JUMPIFNOTEQKNIL                  R2 ; [+10]
       16 GETIMPORT                        R2 K2 [string.match]
       18 MOVE                             R3 R0
       19 LOADK                            R4 K5 ["^\\\\"]
       20 CALL                             R2 2 1
       21 JUMPIFNOTEQKNIL                  R2 ; [+2]
       23 LOADB                            R1 0 +1
       24 LOADB                            R1 1
       25 RETURN                           R1 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [string.lower]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 LOADB                            R2 1
        5 GETIMPORT                        R3 K4 [string.match]
        7 MOVE                             R4 R1
        8 LOADK                            R5 K5 ["%.rbxl$"]
        9 CALL                             R3 2 1
       10 JUMPIFNOTEQKNIL                  R3 ; [+10]
       12 GETIMPORT                        R3 K4 [string.match]
       14 MOVE                             R4 R1
       15 LOADK                            R5 K6 ["%.rbxlx$"]
       16 CALL                             R3 2 1
       17 JUMPIFNOTEQKNIL                  R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["place_id"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 GETTABLEKS                       R3 R0 K1 ["file_path"]
        8 JUMPIFNOTEQKNIL                  R3 ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 JUMPIFNOTEQ                      R1 R2 ; [+3]
       14 LOADK                            R3 K2 ["Pass either place_id or file_path"]
       15 RETURN                           R3 1
       16 JUMPIFNOT                        R1 ; [+22]
       17 GETTABLEKS                       R4 R0 K0 ["place_id"]
       19 LOADB                            R3 0
       20 FASTCALL1                        TYPEOF R4 ; [+3]
       21 MOVE                             R6 R4
       22 GETIMPORT                        R5 K4 [typeof]
       24 CALL                             R5 1 1
       25 JUMPIFNOTEQKS                    R5 K5 ["number"] ; [+10]
       27 LOADB                            R3 0
       28 LOADN                            R5 0
       29 JUMPIFNOTLT                      R5 R4 ; [+6]
       31 MODK                             R5 R4 K6 [1]
       32 JUMPIFEQKN                       R5 K7 [0] ; [+2]
       34 LOADB                            R3 0 +1
       35 LOADB                            R3 1
       36 JUMPIF                           R3 ; [+2]
       37 LOADK                            R3 K8 ["place_id must be a positive integer"]
       38 RETURN                           R3 1
       39 GETTABLEKS                       R3 R0 K9 ["universe_id"]
       41 JUMPIFEQKNIL                     R3 ; [+23]
       43 GETTABLEKS                       R4 R0 K9 ["universe_id"]
       45 LOADB                            R3 0
       46 FASTCALL1                        TYPEOF R4 ; [+3]
       47 MOVE                             R6 R4
       48 GETIMPORT                        R5 K4 [typeof]
       50 CALL                             R5 1 1
       51 JUMPIFNOTEQKS                    R5 K5 ["number"] ; [+10]
       53 LOADB                            R3 0
       54 LOADN                            R5 0
       55 JUMPIFNOTLT                      R5 R4 ; [+6]
       57 MODK                             R5 R4 K6 [1]
       58 JUMPIFEQKN                       R5 K7 [0] ; [+2]
       60 LOADB                            R3 0 +1
       61 LOADB                            R3 1
       62 JUMPIF                           R3 ; [+2]
       63 LOADK                            R3 K10 ["universe_id must be a positive integer"]
       64 RETURN                           R3 1
       65 JUMPIFNOT                        R2 ; [+6]
       66 GETTABLEKS                       R3 R0 K9 ["universe_id"]
       68 JUMPIFEQKNIL                     R3 ; [+3]
       70 LOADK                            R3 K11 ["universe_id only applies with place_id"]
       71 RETURN                           R3 1
       72 JUMPIFNOT                        R2 ; [+14]
       73 GETTABLEKS                       R4 R0 K1 ["file_path"]
       75 FASTCALL1                        TYPEOF R4 ; [+2]
       76 GETIMPORT                        R3 K4 [typeof]
       78 CALL                             R3 1 1
       79 JUMPIFNOTEQKS                    R3 K12 ["string"] ; [+5]
       81 GETTABLEKS                       R3 R0 K1 ["file_path"]
       83 JUMPIFNOTEQKS                    R3 K13 [""] ; [+3]
       85 LOADK                            R3 K14 ["file_path must be a non-empty string"]
       86 RETURN                           R3 1
       87 JUMPIFNOT                        R2 ; [+30]
       88 GETTABLEKS                       R4 R0 K1 ["file_path"]
       90 LOADB                            R3 1
       91 GETIMPORT                        R5 K16 [string.match]
       93 MOVE                             R6 R4
       94 LOADK                            R7 K17 ["^/"]
       95 CALL                             R5 2 1
       96 JUMPIFNOTEQKNIL                  R5 ; [+18]
       98 LOADB                            R3 1
       99 GETIMPORT                        R5 K16 [string.match]
      101 MOVE                             R6 R4
      102 LOADK                            R7 K18 ["^%a:[/\\]"]
      103 CALL                             R5 2 1
      104 JUMPIFNOTEQKNIL                  R5 ; [+10]
      106 GETIMPORT                        R5 K16 [string.match]
      108 MOVE                             R6 R4
      109 LOADK                            R7 K19 ["^\\\\"]
      110 CALL                             R5 2 1
      111 JUMPIFNOTEQKNIL                  R5 ; [+2]
      113 LOADB                            R3 0 +1
      114 LOADB                            R3 1
      115 JUMPIF                           R3 ; [+2]
      116 LOADK                            R3 K20 ["file_path must be an absolute path"]
      117 RETURN                           R3 1
      118 JUMPIFNOT                        R2 ; [+26]
      119 GETTABLEKS                       R4 R0 K1 ["file_path"]
      121 GETIMPORT                        R5 K22 [string.lower]
      123 MOVE                             R6 R4
      124 CALL                             R5 1 1
      125 LOADB                            R3 1
      126 GETIMPORT                        R6 K16 [string.match]
      128 MOVE                             R7 R5
      129 LOADK                            R8 K23 ["%.rbxl$"]
      130 CALL                             R6 2 1
      131 JUMPIFNOTEQKNIL                  R6 ; [+10]
      133 GETIMPORT                        R6 K16 [string.match]
      135 MOVE                             R7 R5
      136 LOADK                            R8 K24 ["%.rbxlx$"]
      137 CALL                             R6 2 1
      138 JUMPIFNOTEQKNIL                  R6 ; [+2]
      140 LOADB                            R3 0 +1
      141 LOADB                            R3 1
      142 JUMPIF                           R3 ; [+2]
      143 LOADK                            R3 K25 ["file_path must be a .rbxl or .rbxlx file"]
      144 RETURN                           R3 1
      145 LOADNIL                          R3
      146 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFocusedDataModelType"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["Types"]
        7 GETTABLEKS                       R2 R2 K2 ["Unknown"]
        9 JUMPIFNOTEQ                      R1 R2 ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callTool"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ExecuteLuau"]
        6 DUPTABLE                         R3 K5 [{["code"] = "return true", ["datamodel_type"]}]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K6 ["getFocusedDataModelType"]
       10 CALL                             R4 0 1
       11 SETTABLEKS                       R4 R3 K4 ["datamodel_type"]
       13 FASTPCALL                        pcall 3 ; [+2]
       14 GETIMPORT                        R0 K8 [pcall]
       16 CALL                             R0 3 2
       17 MOVE                             R2 R0
       18 JUMPIFNOT                        R2 ; [+9]
       19 LOADB                            R2 0
       20 JUMPIFEQKNIL                     R1 ; [+7]
       22 GETTABLEKS                       R3 R1 K9 ["isError"]
       24 JUMPIFNOTEQKB                    R3 TRUE ; [+2]
       26 LOADB                            R2 0 +1
       27 LOADB                            R2 1
       28 SETUPVAL                         R2 3
       29 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_8:
        0 LOADNIL                          R1
        1 GETIMPORT                        R2 K2 [task.spawn]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R1
        8 CALL                             R2 1 0
        9 NEWCLOSURE                       R2 P1
       10 CAPTURE                          REF R1
       11 CLOSEUPVALS                      R1
       12 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["tools"]
        3 GETTABLEKS                       R2 R2 K1 ["listPlace"]
        5 GETTABLEKS                       R2 R2 K2 ["getTemplatesAsync"]
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R1 K4 [pcall]
       10 CALL                             R1 1 2
       11 JUMPIF                           R1 ; [+2]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 MOVE                             R3 R2
       15 LOADNIL                          R4
       16 LOADNIL                          R5
       17 FORGPREP                         R3
       18 GETTABLEKS                       R8 R7 K5 ["placeId"]
       20 JUMPIFNOTEQ                      R8 R0 ; [+3]
       22 LOADB                            R8 1
       23 RETURN                           R8 1
       24 FORGLOOP                         R3 2 ; [-7]
       26 LOADB                            R3 0
       27 RETURN                           R3 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["file_path"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["openFileAsync"]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K0 ["file_path"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K2 ["place_id"]
       15 GETUPVAL                         R1 1
       16 GETTABLEKS                       R1 R1 K3 ["getUniverseIdAsync"]
       18 MOVE                             R2 R0
       19 CALL                             R1 1 1
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R2 R2 K4 ["universe_id"]
       23 JUMPIFEQKNIL                     R2 ; [+19]
       25 GETUPVAL                         R2 0
       26 GETTABLEKS                       R2 R2 K4 ["universe_id"]
       28 JUMPIFEQ                         R2 R1 ; [+14]
       30 GETIMPORT                        R2 K6 [error]
       32 LOADK                            R3 K7 ["universe_id %* doesn't match place %*, which belongs to experience %*"]
       33 GETUPVAL                         R5 0
       34 GETTABLEKS                       R5 R5 K4 ["universe_id"]
       36 MOVE                             R6 R0
       37 MOVE                             R7 R1
       38 NAMECALL                         R3 R3 K8 ["format"]
       40 CALL                             R3 4 1
       41 LOADN                            R4 0
       42 CALL                             R2 2 0
       43 GETUPVAL                         R2 1
       44 GETTABLEKS                       R2 R2 K9 ["openPlaceAsync"]
       46 MOVE                             R3 R0
       47 MOVE                             R4 R1
       48 CALL                             R2 2 0
       49 RETURN                           R0 0

PROTO_11:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U2
        2 CAPTURE                          UPVAL U3
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 SETUPVAL                         R0 0
        8 SETUPVAL                         R1 1
        9 LOADB                            R0 1
       10 SETUPVAL                         R0 4
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["place_id"]
        3 JUMPIFNOT                        R0 ; [+113]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["getPlaceSessionInfoAsync"]
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R0 K3 [pcall]
       10 CALL                             R0 1 2
       11 JUMPIFNOT                        R0 ; [+105]
       12 JUMPIFNOT                        R1 ; [+104]
       13 GETTABLEKS                       R2 R1 K4 ["placeId"]
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K0 ["place_id"]
       18 JUMPIFEQ                         R2 R3 ; [+98]
       20 GETTABLEKS                       R2 R1 K4 ["placeId"]
       22 JUMPIFNOTEQKNIL                  R2 ; [+63]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K0 ["place_id"]
       27 GETUPVAL                         R5 1
       28 GETTABLEKS                       R5 R5 K5 ["tools"]
       30 GETTABLEKS                       R5 R5 K6 ["listPlace"]
       32 GETTABLEKS                       R5 R5 K7 ["getTemplatesAsync"]
       34 FASTPCALL                        pcall 1 ; [+2]
       35 GETIMPORT                        R4 K3 [pcall]
       37 CALL                             R4 1 2
       38 JUMPIF                           R4 ; [+2]
       39 LOADB                            R2 0
       40 JUMP                             ; [+13]
       41 MOVE                             R6 R5
       42 LOADNIL                          R7
       43 LOADNIL                          R8
       44 FORGPREP                         R6
       45 GETTABLEKS                       R11 R10 K4 ["placeId"]
       47 JUMPIFNOTEQ                      R11 R3 ; [+3]
       49 LOADB                            R2 1
       50 JUMP                             ; [+3]
       51 FORGLOOP                         R6 2 ; [-7]
       53 LOADB                            R2 0
       54 JUMPIFNOT                        R2 ; [+31]
       55 GETUPVAL                         R2 2
       56 CALL                             R2 0 1
       57 GETUPVAL                         R4 3
       58 DUPTABLE                         R6 K17 [{["opened"] = True, ["template_id"], ["published"] = False, ["datamodel_type"], ["studio_id"], ["note"] = "Use this reply's studio_id for later calls. If it's new, Studio reconnects with it within a few seconds, so retry a call that fails before then."}]
       59 GETUPVAL                         R7 0
       60 GETTABLEKS                       R7 R7 K0 ["place_id"]
       62 SETTABLEKS                       R7 R6 K10 ["template_id"]
       64 GETUPVAL                         R7 1
       65 GETTABLEKS                       R7 R7 K18 ["getFocusedDataModelType"]
       67 CALL                             R7 0 1
       68 SETTABLEKS                       R7 R6 K13 ["datamodel_type"]
       70 GETUPVAL                         R7 1
       71 GETTABLEKS                       R7 R7 K19 ["getNextStudioSessionId"]
       73 CALL                             R7 0 1
       74 SETTABLEKS                       R7 R6 K14 ["studio_id"]
       76 NAMECALL                         R4 R4 K20 ["JSONEncode"]
       78 CALL                             R4 2 -1
       79 NAMECALL                         R2 R2 K21 ["addText"]
       81 CALL                             R2 -1 1
       82 NAMECALL                         R2 R2 K22 ["build"]
       84 CALL                             R2 1 -1
       85 RETURN                           R2 -1
       86 GETTABLEKS                       R3 R1 K4 ["placeId"]
       88 JUMPIFNOT                        R3 ; [+7]
       89 LOADK                            R2 K23 ["place %*"]
       90 GETTABLEKS                       R4 R1 K4 ["placeId"]
       92 NAMECALL                         R2 R2 K24 ["format"]
       94 CALL                             R2 2 1
       95 JUMP                             ; [+1]
       96 LOADK                            R2 K25 ["a new unpublished place"]
       97 GETUPVAL                         R3 4
       98 LOADK                            R4 K26 ["Studio opened %*, not place %*, which usually means the user can't edit place %*. Changes made now won't reach place %*; call %* unless that's what you want."]
       99 MOVE                             R6 R2
      100 GETUPVAL                         R7 0
      101 GETTABLEKS                       R7 R7 K0 ["place_id"]
      103 GETUPVAL                         R8 0
      104 GETTABLEKS                       R8 R8 K0 ["place_id"]
      106 GETUPVAL                         R9 0
      107 GETTABLEKS                       R9 R9 K0 ["place_id"]
      109 GETUPVAL                         R10 5
      110 GETTABLEKS                       R10 R10 K27 ["ClosePlace"]
      112 NAMECALL                         R4 R4 K24 ["format"]
      114 CALL                             R4 6 1
      115 CALL                             R3 1 -1
      116 RETURN                           R3 -1
      117 GETUPVAL                         R0 2
      118 CALL                             R0 0 1
      119 GETUPVAL                         R2 3
      120 DUPTABLE                         R4 K29 [{["opened"] = True, [2], ["file_path"], ["datamodel_type"], ["studio_id"], ["note"] = "Use this reply's studio_id for later calls. If it's new, Studio reconnects with it within a few seconds, so retry a call that fails before then."}]
      121 GETUPVAL                         R5 0
      122 GETTABLEKS                       R5 R5 K0 ["place_id"]
      124 SETTABLEKS                       R5 R4 K0 ["place_id"]
      126 GETUPVAL                         R5 0
      127 GETTABLEKS                       R5 R5 K28 ["file_path"]
      129 SETTABLEKS                       R5 R4 K28 ["file_path"]
      131 GETUPVAL                         R5 1
      132 GETTABLEKS                       R5 R5 K18 ["getFocusedDataModelType"]
      134 CALL                             R5 0 1
      135 SETTABLEKS                       R5 R4 K13 ["datamodel_type"]
      137 GETUPVAL                         R5 1
      138 GETTABLEKS                       R5 R5 K19 ["getNextStudioSessionId"]
      140 CALL                             R5 0 1
      141 SETTABLEKS                       R5 R4 K14 ["studio_id"]
      143 NAMECALL                         R2 R2 K20 ["JSONEncode"]
      145 CALL                             R2 2 -1
      146 NAMECALL                         R0 R0 K21 ["addText"]
      148 CALL                             R0 -1 1
      149 NAMECALL                         R0 R0 K22 ["build"]
      151 CALL                             R0 1 -1
      152 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["tools"]
        3 GETTABLEKS                       R3 R3 K1 ["placeSession"]
        5 LOADB                            R4 0
        6 LOADB                            R5 1
        7 LOADNIL                          R6
        8 GETIMPORT                        R7 K4 [task.spawn]
       10 NEWCLOSURE                       R8 P0
       11 CAPTURE                          REF R5
       12 CAPTURE                          REF R6
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R3
       15 CAPTURE                          REF R4
       16 CALL                             R7 1 0
       17 NEWCLOSURE                       R7 P1
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U4
       24 GETIMPORT                        R9 K8 [os.clock]
       26 CALL                             R9 0 1
       27 ADDK                             R8 R9 K5 [180]
       28 LOADB                            R9 0
       29 LOADNIL                          R10
       30 LOADN                            R11 0
       31 GETIMPORT                        R12 K8 [os.clock]
       33 CALL                             R12 0 1
       34 JUMPIFNOTLT                      R12 R8 ; [+96]
       36 JUMPIFNOT                        R4 ; [+14]
       37 JUMPIF                           R5 ; [+13]
       38 GETUPVAL                         R12 3
       39 LOADK                            R13 K9 ["Failed to open the place: %*"]
       40 FASTCALL1                        TOSTRING R6 ; [+3]
       41 MOVE                             R16 R6
       42 GETIMPORT                        R15 K11 [tostring]
       44 CALL                             R15 1 1
       45 NAMECALL                         R13 R13 K12 ["format"]
       47 CALL                             R13 2 1
       48 CALL                             R12 1 -1
       49 CLOSEUPVALS                      R4
       50 RETURN                           R12 -1
       51 GETUPVAL                         R13 0
       52 GETTABLEKS                       R13 R13 K13 ["getFocusedDataModelType"]
       54 CALL                             R13 0 1
       55 GETUPVAL                         R14 5
       56 GETTABLEKS                       R14 R14 K14 ["Types"]
       58 GETTABLEKS                       R14 R14 K15 ["Unknown"]
       60 JUMPIFNOTEQ                      R13 R14 ; [+2]
       62 LOADB                            R12 0 +1
       63 LOADB                            R12 1
       64 JUMPIFNOT                        R12 ; [+47]
       65 LOADB                            R9 1
       66 JUMPIFNOT                        R10 ; [+3]
       67 MOVE                             R12 R10
       68 CALL                             R12 0 1
       69 JUMP                             ; [+1]
       70 LOADNIL                          R12
       71 JUMPIFNOTEQKB                    R12 TRUE ; [+5]
       73 MOVE                             R13 R7
       74 CALL                             R13 0 -1
       75 CLOSEUPVALS                      R4
       76 RETURN                           R13 -1
       77 JUMPIFEQKNIL                     R10 ; [+8]
       79 JUMPIFEQKB                       R12 FALSE ; [+6]
       81 GETIMPORT                        R13 K8 [os.clock]
       83 CALL                             R13 0 1
       84 JUMPIFNOTLE                      R11 R13 ; [+41]
       86 LOADNIL                          R14
       87 GETIMPORT                        R15 K4 [task.spawn]
       89 NEWCLOSURE                       R16 P2
       90 CAPTURE                          VAL R1
       91 CAPTURE                          UPVAL U4
       92 CAPTURE                          UPVAL U0
       93 CAPTURE                          REF R14
       94 CALL                             R15 1 0
       95 NEWCLOSURE                       R13 P3
       96 CAPTURE                          REF R14
       97 CLOSEUPVALS                      R14
       98 MOVE                             R10 R13
       99 GETIMPORT                        R14 K8 [os.clock]
      101 CALL                             R14 0 1
      102 ADDK                             R11 R14 K16 [10]
      103 MOVE                             R14 R13
      104 CALL                             R14 0 1
      105 JUMPIFNOTEQKB                    R14 TRUE ; [+20]
      107 MOVE                             R14 R7
      108 CALL                             R14 0 -1
      109 CLOSEUPVALS                      R4
      110 RETURN                           R14 -1
      111 JUMP                             ; [+14]
      112 JUMPIF                           R9 ; [+3]
      113 MOVE                             R12 R2
      114 CALL                             R12 0 1
      115 JUMPIFNOT                        R12 ; [+10]
      116 GETUPVAL                         R12 3
      117 GETTABLEKS                       R14 R0 K17 ["file_path"]
      119 JUMPIFNOT                        R14 ; [+2]
      120 GETUPVAL                         R13 6
      121 JUMP                             ; [+1]
      122 GETUPVAL                         R13 7
      123 CALL                             R12 1 -1
      124 CLOSEUPVALS                      R4
      125 RETURN                           R12 -1
      126 GETIMPORT                        R12 K19 [task.wait]
      128 LOADK                            R13 K20 [0.5]
      129 CALL                             R12 1 0
      130 JUMPBACK                         ; [-100]
      131 GETUPVAL                         R12 3
      132 LOADK                            R13 K21 ["The place did not open within %* seconds"]
      133 LOADN                            R15 180
      134 NAMECALL                         R13 R13 K12 ["format"]
      136 CALL                             R13 2 1
      137 CALL                             R12 1 -1
      138 CLOSEUPVALS                      R4
      139 RETURN                           R12 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 1
        5 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_17:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+10]
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["%* is already opening a place. Wait for it to return."]
        4 GETUPVAL                         R6 2
        5 GETTABLEKS                       R6 R6 K1 ["OpenPlace"]
        7 NAMECALL                         R4 R4 K2 ["format"]
        9 CALL                             R4 2 1
       10 CALL                             R3 1 -1
       11 RETURN                           R3 -1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K3 ["getFocusedDataModelType"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K4 ["Types"]
       19 GETTABLEKS                       R5 R5 K5 ["Unknown"]
       21 JUMPIFNOTEQ                      R4 R5 ; [+2]
       23 LOADB                            R3 0 +1
       24 LOADB                            R3 1
       25 JUMPIFNOT                        R3 ; [+10]
       26 GETUPVAL                         R3 1
       27 LOADK                            R4 K6 ["A place is already open. Call %* first."]
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R6 R6 K7 ["ClosePlace"]
       31 NAMECALL                         R4 R4 K2 ["format"]
       33 CALL                             R4 2 1
       34 CALL                             R3 1 -1
       35 RETURN                           R3 -1
       36 GETUPVAL                         R3 5
       37 MOVE                             R4 R0
       38 CALL                             R3 1 1
       39 JUMPIFNOT                        R3 ; [+4]
       40 GETUPVAL                         R4 1
       41 MOVE                             R5 R3
       42 CALL                             R4 1 -1
       43 RETURN                           R4 -1
       44 LOADB                            R4 1
       45 SETUPVAL                         R4 0
       46 NEWTABLE                         R4 0 0
       48 LOADB                            R5 0
       49 GETUPVAL                         R6 3
       50 GETTABLEKS                       R6 R6 K8 ["tools"]
       52 GETTABLEKS                       R6 R6 K9 ["placeSession"]
       54 GETTABLEKS                       R6 R6 K10 ["connectPlaceSessions"]
       56 NEWCLOSURE                       R7 P0
       57 CAPTURE                          VAL R4
       58 NEWCLOSURE                       R8 P1
       59 CAPTURE                          VAL R4
       60 CAPTURE                          REF R5
       61 CALL                             R6 2 1
       62 GETUPVAL                         R8 6
       63 MOVE                             R9 R0
       64 MOVE                             R10 R2
       65 NEWCLOSURE                       R11 P2
       66 CAPTURE                          REF R5
       67 FASTPCALL                        pcall 4 ; [+2]
       68 GETIMPORT                        R7 K12 [pcall]
       70 CALL                             R7 4 2
       71 MOVE                             R9 R6
       72 CALL                             R9 0 0
       73 LOADB                            R9 0
       74 SETUPVAL                         R9 0
       75 JUMPIF                           R7 ; [+5]
       76 GETIMPORT                        R9 K14 [error]
       78 MOVE                             R10 R8
       79 LOADN                            R11 0
       80 CALL                             R9 2 0
       81 CLOSEUPVALS                      R5
       82 RETURN                           R8 1

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 LOADB                            R2 0
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U0
        6 NEWCLOSURE                       R4 P1
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R1
        9 NEWCLOSURE                       R5 P2
       10 CAPTURE                          VAL R1
       11 NEWCLOSURE                       R6 P3
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U0
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U6
       20 NEWCLOSURE                       R7 P4
       21 CAPTURE                          REF R2
       22 CAPTURE                          UPVAL U4
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          VAL R1
       25 CAPTURE                          UPVAL U0
       26 CAPTURE                          UPVAL U7
       27 CAPTURE                          VAL R6
       28 GETUPVAL                         R8 8
       29 GETTABLEKS                       R8 R8 K1 ["FFlagAssistantMcpListPlaceTool"]
       31 JUMPIFNOT                        R8 ; [+8]
       32 LOADK                            R9 K2 [" Get place ids and file paths from %*."]
       33 GETUPVAL                         R11 1
       34 GETTABLEKS                       R11 R11 K3 ["ListPlace"]
       36 NAMECALL                         R9 R9 K4 ["format"]
       38 CALL                             R9 2 1
       39 JUMP                             ; [+1]
       40 LOADK                            R9 K5 [""]
       41 JUMPIFNOT                        R8 ; [+8]
       42 LOADK                            R10 K6 [" A template id from %* opens a new unpublished place from that template."]
       43 GETUPVAL                         R12 1
       44 GETTABLEKS                       R12 R12 K3 ["ListPlace"]
       46 NAMECALL                         R10 R10 K4 ["format"]
       48 CALL                             R10 2 1
       49 JUMP                             ; [+1]
       50 LOADK                            R10 K5 [""]
       51 GETUPVAL                         R11 9
       52 GETTABLEKS                       R11 R11 K7 ["define"]
       54 CALL                             R11 0 1
       55 GETUPVAL                         R13 1
       56 GETTABLEKS                       R13 R13 K8 ["OpenPlace"]
       58 NAMECALL                         R11 R11 K9 ["setName"]
       60 CALL                             R11 2 1
       61 LOADK                            R13 K10 ["Opens a place in this Studio, like choosing it on the start page, and returns once it is open and the other tools can work on it.%* Only one place can be open; call %* first if one is."]
       62 MOVE                             R15 R9
       63 GETUPVAL                         R16 1
       64 GETTABLEKS                       R16 R16 K11 ["ClosePlace"]
       66 NAMECALL                         R13 R13 K4 ["format"]
       68 CALL                             R13 3 1
       69 NAMECALL                         R11 R11 K12 ["setDescription"]
       71 CALL                             R11 2 1
       72 LOADK                            R13 K13 ["Open Place"]
       73 NAMECALL                         R11 R11 K14 ["setTitle"]
       75 CALL                             R11 2 1
       76 LOADK                            R13 K15 ["place_id"]
       77 DUPTABLE                         R14 K19 [{["type"] = "integer", ["description"]}]
       78 LOADK                            R15 K20 ["The Roblox place to open. Team Create places open in their Team Create session.%*"]
       79 MOVE                             R17 R10
       80 NAMECALL                         R15 R15 K4 ["format"]
       82 CALL                             R15 2 1
       83 SETTABLEKS                       R15 R14 K18 ["description"]
       85 NAMECALL                         R11 R11 K21 ["addOptionalArgument"]
       87 CALL                             R11 3 1
       88 LOADK                            R13 K22 ["universe_id"]
       89 DUPTABLE                         R14 K24 [{["type"] = "integer", ["description"] = "The experience the place belongs to. Optional: it's looked up from place_id, and the open is refused if it doesn't match."}]
       90 NAMECALL                         R11 R11 K21 ["addOptionalArgument"]
       92 CALL                             R11 3 1
       93 LOADK                            R13 K25 ["file_path"]
       94 DUPTABLE                         R14 K28 [{["type"] = "string", ["description"] = "The absolute path of a local .rbxl or .rbxlx file to open instead of a Roblox place. A file already open in another Studio opens read-only."}]
       95 NAMECALL                         R11 R11 K21 ["addOptionalArgument"]
       97 CALL                             R11 3 1
       98 DUPTABLE                         R13 K36 [{["title"] = "Open Place", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = True}]
       99 NAMECALL                         R11 R11 K37 ["setAnnotations"]
      101 CALL                             R11 2 1
      102 MOVE                             R13 R7
      103 NAMECALL                         R11 R11 K38 ["setHandler"]
      105 CALL                             R11 2 1
      106 NAMECALL                         R11 R11 K39 ["build"]
      108 CALL                             R11 1 1
      109 DUPTABLE                         R12 K41 [{"definition"}]
      110 SETTABLEKS                       R11 R12 K40 ["definition"]
      112 CLOSEUPVALS                      R2
      113 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Util"]
       17 GETTABLEKS                       R3 R3 K11 ["DataModelType"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K12 ["Flags"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K9 [require]
       27 GETTABLEKS                       R5 R0 K13 ["Parent"]
       29 GETTABLEKS                       R5 R5 K14 ["ModelContextProtocol"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K9 [require]
       34 GETTABLEKS                       R6 R0 K15 ["Tools"]
       36 GETTABLEKS                       R6 R6 K16 ["ToolTypes"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R4 K10 ["Util"]
       41 GETTABLEKS                       R6 R6 K17 ["ToolBuilder"]
       43 GETTABLEKS                       R7 R4 K10 ["Util"]
       45 GETTABLEKS                       R7 R7 K18 ["ToolResult"]
       47 GETTABLEKS                       R8 R5 K19 ["ToolNames"]
       49 LOADK                            R9 K20 ["This Studio's studio_id may have changed: call %* for the current one."]
       50 GETTABLEKS                       R11 R8 K21 ["ListRobloxStudios"]
       52 NAMECALL                         R9 R9 K22 ["format"]
       54 CALL                             R9 2 1
       55 LOADK                            R10 K23 ["The place failed to open. Studio may be showing a dialog that only the user can close, such as one saying they aren't authorized; Studio's output has details. %*"]
       56 MOVE                             R12 R9
       57 NAMECALL                         R10 R10 K22 ["format"]
       59 CALL                             R10 2 1
       60 LOADK                            R11 K24 ["The file failed to open. Check that it exists and is a valid place file; Studio's output has details. %*"]
       61 MOVE                             R13 R9
       62 NAMECALL                         R11 R11 K22 ["format"]
       64 CALL                             R11 2 1
       65 DUPCLOSURE                       R12 K25 [PROTO_0]
       66 CAPTURE                          VAL R7
       67 DUPCLOSURE                       R13 K26 [PROTO_1]
       68 DUPCLOSURE                       R14 K27 [PROTO_2]
       69 DUPCLOSURE                       R15 K28 [PROTO_3]
       70 DUPCLOSURE                       R16 K29 [PROTO_4]
       71 DUPCLOSURE                       R17 K30 [PROTO_18]
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R8
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R12
       77 CAPTURE                          VAL R11
       78 CAPTURE                          VAL R10
       79 CAPTURE                          VAL R16
       80 CAPTURE                          VAL R3
       81 CAPTURE                          VAL R6
       82 RETURN                           R17 1
