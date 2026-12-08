PROTO_0:
        0 LOADK                            R1 K0 ["You can attach up to %* images."]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [string.gsub]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^.-:%d+: "]
        4 LOADK                            R4 K4 [""]
        5 CALL                             R1 3 1
        6 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["releaseTempId"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETIMPORT                        R2 K3 [task.spawn]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          VAL R0
        8 CALL                             R2 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 LOADNIL                          R1
       10 LOADNIL                          R2
       11 FORGPREP                         R0
       12 GETUPVAL                         R5 2
       13 GETTABLEKS                       R6 R4 K2 ["tempId"]
       15 CALL                             R5 1 0
       16 FORGLOOP                         R0 2 ; [-5]
       18 GETUPVAL                         R0 3
       19 NEWTABLE                         R1 0 0
       21 CALL                             R0 1 0
       22 GETUPVAL                         R0 4
       23 LOADB                            R1 0
       24 SETTABLEKS                       R1 R0 K0 ["current"]
       26 GETUPVAL                         R0 5
       27 LOADB                            R1 0
       28 CALL                             R0 1 0
       29 GETUPVAL                         R0 6
       30 LOADNIL                          R1
       31 CALL                             R0 1 0
       32 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 NEWTABLE                         R2 0 0
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 GETTABLEKS                       R8 R7 K1 ["tempId"]
       11 JUMPIFEQ                         R8 R0 ; [+8]
       13 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       15 MOVE                             R9 R2
       16 MOVE                             R10 R7
       17 GETIMPORT                        R8 K4 [table.insert]
       19 CALL                             R8 2 0
       20 FORGLOOP                         R3 2 ; [-12]
       22 LENGTH                           R3 R2
       23 LENGTH                           R4 R1
       24 JUMPIFNOTEQ                      R3 R4 ; [+2]
       26 RETURN                           R0 0
       27 GETUPVAL                         R3 1
       28 MOVE                             R4 R2
       29 CALL                             R3 1 0
       30 GETUPVAL                         R3 2
       31 MOVE                             R4 R0
       32 CALL                             R3 1 0
       33 GETUPVAL                         R3 3
       34 LOADNIL                          R4
       35 CALL                             R3 1 0
       36 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 1
        1 GETTABLEKS                       R0 R0 K0 ["pickAsync"]
        3 CALL                             R0 0 1
        4 SETUPVAL                         R0 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 1
        1 GETTABLEKS                       R0 R0 K0 ["toTempIdAsync"]
        3 GETUPVAL                         R1 2
        4 CALL                             R0 1 1
        5 SETUPVAL                         R0 0
        6 RETURN                           R0 0

PROTO_10:
        0 LOADNIL                          R0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 2
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K2 ["current"]
       11 GETUPVAL                         R4 2
       12 JUMPIFEQ                         R3 R4 ; [+3]
       14 CLOSEUPVALS                      R0
       15 RETURN                           R0 0
       16 NEWCLOSURE                       R3 P1
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 JUMPIF                           R1 ; [+23]
       20 GETUPVAL                         R4 3
       21 LOADB                            R5 0
       22 SETTABLEKS                       R5 R4 K2 ["current"]
       24 GETUPVAL                         R4 4
       25 LOADB                            R5 0
       26 CALL                             R4 1 0
       27 GETUPVAL                         R4 5
       28 FASTCALL1                        TOSTRING R2 ; [+3]
       29 MOVE                             R7 R2
       30 GETIMPORT                        R6 K4 [tostring]
       32 CALL                             R6 1 1
       33 GETIMPORT                        R7 K7 [string.gsub]
       35 MOVE                             R8 R6
       36 LOADK                            R9 K8 ["^.-:%d+: "]
       37 LOADK                            R10 K9 [""]
       38 CALL                             R7 3 1
       39 MOVE                             R5 R7
       40 CALL                             R4 1 0
       41 CLOSEUPVALS                      R0
       42 RETURN                           R0 0
       43 JUMPIFNOTEQKNIL                  R0 ; [+10]
       45 GETUPVAL                         R4 3
       46 LOADB                            R5 0
       47 SETTABLEKS                       R5 R4 K2 ["current"]
       49 GETUPVAL                         R4 4
       50 LOADB                            R5 0
       51 CALL                             R4 1 0
       52 CLOSEUPVALS                      R0
       53 RETURN                           R0 0
       54 GETTABLEKS                       R4 R0 K10 ["data"]
       56 LOADNIL                          R5
       57 NEWCLOSURE                       R7 P2
       58 CAPTURE                          REF R5
       59 CAPTURE                          UPVAL U0
       60 CAPTURE                          VAL R4
       61 FASTPCALL                        pcall 1 ; [+2]
       62 GETIMPORT                        R6 K1 [pcall]
       64 CALL                             R6 1 0
       65 GETUPVAL                         R6 1
       66 GETTABLEKS                       R6 R6 K2 ["current"]
       68 GETUPVAL                         R7 2
       69 JUMPIFEQ                         R6 R7 ; [+8]
       71 JUMPIFEQKNIL                     R5 ; [+4]
       73 GETUPVAL                         R6 6
       74 MOVE                             R7 R5
       75 CALL                             R6 1 0
       76 CLOSEUPVALS                      R0
       77 RETURN                           R0 0
       78 GETUPVAL                         R6 3
       79 LOADB                            R7 0
       80 SETTABLEKS                       R7 R6 K2 ["current"]
       82 GETUPVAL                         R6 4
       83 LOADB                            R7 0
       84 CALL                             R6 1 0
       85 JUMPIFNOTEQKNIL                  R5 ; [+9]
       87 GETUPVAL                         R6 5
       88 GETUPVAL                         R8 7
       89 GETTABLEKS                       R8 R8 K12 ["previewFailedMessage"]
       91 ORK                              R7 R8 K11 ["Failed to preview the selected image."]
       92 CALL                             R6 1 0
       93 CLOSEUPVALS                      R0
       94 RETURN                           R0 0
       95 GETIMPORT                        R6 K15 [table.clone]
       97 GETUPVAL                         R7 8
       98 GETTABLEKS                       R7 R7 K2 ["current"]
      100 CALL                             R6 1 1
      101 DUPTABLE                         R9 K18 [{"content", "tempId"}]
      102 SETTABLEKS                       R0 R9 K16 ["content"]
      104 SETTABLEKS                       R5 R9 K17 ["tempId"]
      106 FASTCALL2                        TABLE_INSERT R6 R9 ; [+4]
      108 MOVE                             R8 R6
      109 GETIMPORT                        R7 K20 [table.insert]
      111 CALL                             R7 2 0
      112 GETUPVAL                         R7 9
      113 MOVE                             R8 R6
      114 CALL                             R7 1 0
      115 CLOSEUPVALS                      R0
      116 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K0 ["current"]
       11 GETUPVAL                         R3 3
       12 GETTABLEKS                       R3 R3 K0 ["current"]
       14 LENGTH                           R2 R3
       15 GETTABLEKS                       R3 R1 K1 ["maxCount"]
       17 JUMPIFNOTLE                      R3 R2 ; [+15]
       19 GETUPVAL                         R2 4
       20 GETTABLEKS                       R3 R1 K2 ["maxCountMessage"]
       22 JUMPIF                           R3 ; [+8]
       23 GETTABLEKS                       R4 R1 K1 ["maxCount"]
       25 LOADK                            R5 K3 ["You can attach up to %* images."]
       26 MOVE                             R7 R4
       27 NAMECALL                         R5 R5 K4 ["format"]
       29 CALL                             R5 2 1
       30 MOVE                             R3 R5
       31 CALL                             R2 1 0
       32 RETURN                           R0 0
       33 GETUPVAL                         R2 0
       34 LOADB                            R3 1
       35 SETTABLEKS                       R3 R2 K0 ["current"]
       37 GETUPVAL                         R2 5
       38 GETTABLEKS                       R2 R2 K0 ["current"]
       40 GETUPVAL                         R3 6
       41 LOADB                            R4 1
       42 CALL                             R3 1 0
       43 GETUPVAL                         R3 4
       44 LOADNIL                          R4
       45 CALL                             R3 1 0
       46 GETIMPORT                        R3 K7 [task.spawn]
       48 NEWCLOSURE                       R4 P0
       49 CAPTURE                          VAL R0
       50 CAPTURE                          UPVAL U5
       51 CAPTURE                          VAL R2
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          UPVAL U6
       54 CAPTURE                          UPVAL U4
       55 CAPTURE                          UPVAL U7
       56 CAPTURE                          VAL R1
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          UPVAL U8
       59 CALL                             R3 1 0
       60 RETURN                           R0 0

PROTO_12:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETTABLEKS                       R8 R5 K1 ["content"]
       10 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       12 MOVE                             R7 R0
       13 GETIMPORT                        R6 K4 [table.insert]
       15 CALL                             R6 2 0
       16 FORGLOOP                         R1 2 ; [-9]
       18 RETURN                           R0 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["current"]
        3 ADDK                             R1 R1 K1 [1]
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 1
        7 LOADB                            R1 0
        8 SETTABLEKS                       R1 R0 K0 ["current"]
       10 GETUPVAL                         R0 2
       11 GETTABLEKS                       R0 R0 K0 ["current"]
       13 LOADNIL                          R1
       14 LOADNIL                          R2
       15 FORGPREP                         R0
       16 GETUPVAL                         R5 3
       17 GETTABLEKS                       R6 R4 K2 ["tempId"]
       19 CALL                             R5 1 0
       20 FORGLOOP                         R0 2 ; [-5]
       22 RETURN                           R0 0

PROTO_14:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 RETURN                           R0 1

PROTO_15:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R8 R5 K0 ["tempId"]
        8 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       10 MOVE                             R7 R0
       11 GETIMPORT                        R6 K3 [table.insert]
       13 CALL                             R6 2 0
       14 FORGLOOP                         R1 2 ; [-9]
       16 DUPTABLE                         R1 K7 [{"imageIds", "isLoading", "errorMessage"}]
       17 SETTABLEKS                       R0 R1 K4 ["imageIds"]
       19 GETUPVAL                         R2 1
       20 SETTABLEKS                       R2 R1 K5 ["isLoading"]
       22 GETUPVAL                         R2 2
       23 SETTABLEKS                       R2 R1 K6 ["errorMessage"]
       25 RETURN                           R1 1

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 NEWTABLE                         R3 0 0
        5 CALL                             R2 1 2
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["useState"]
        9 LOADB                            R5 0
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K0 ["useState"]
       14 LOADNIL                          R7
       15 CALL                             R6 1 2
       16 GETUPVAL                         R8 0
       17 GETTABLEKS                       R8 R8 K1 ["useRef"]
       19 MOVE                             R9 R2
       20 CALL                             R8 1 1
       21 SETTABLEKS                       R2 R8 K2 ["current"]
       23 GETUPVAL                         R9 0
       24 GETTABLEKS                       R9 R9 K1 ["useRef"]
       26 MOVE                             R10 R0
       27 CALL                             R9 1 1
       28 SETTABLEKS                       R0 R9 K2 ["current"]
       30 GETUPVAL                         R10 0
       31 GETTABLEKS                       R10 R10 K1 ["useRef"]
       33 MOVE                             R11 R1
       34 CALL                             R10 1 1
       35 SETTABLEKS                       R1 R10 K2 ["current"]
       37 GETUPVAL                         R11 0
       38 GETTABLEKS                       R11 R11 K1 ["useRef"]
       40 LOADB                            R12 0
       41 CALL                             R11 1 1
       42 GETUPVAL                         R12 0
       43 GETTABLEKS                       R12 R12 K1 ["useRef"]
       45 LOADN                            R13 0
       46 CALL                             R12 1 1
       47 GETUPVAL                         R13 0
       48 GETTABLEKS                       R13 R13 K3 ["useCallback"]
       50 NEWCLOSURE                       R14 P0
       51 CAPTURE                          VAL R9
       52 NEWTABLE                         R15 0 0
       54 CALL                             R13 2 1
       55 GETUPVAL                         R14 0
       56 GETTABLEKS                       R14 R14 K3 ["useCallback"]
       58 NEWCLOSURE                       R15 P1
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R3
       61 NEWTABLE                         R16 0 0
       63 CALL                             R14 2 1
       64 GETUPVAL                         R15 0
       65 GETTABLEKS                       R15 R15 K3 ["useCallback"]
       67 NEWCLOSURE                       R16 P2
       68 CAPTURE                          VAL R12
       69 CAPTURE                          VAL R8
       70 CAPTURE                          VAL R13
       71 CAPTURE                          VAL R14
       72 CAPTURE                          VAL R11
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R7
       75 NEWTABLE                         R17 0 2
       77 MOVE                             R18 R13
       78 MOVE                             R19 R14
       79 SETLIST                          R17 R18 2 [1]
       81 CALL                             R15 2 1
       82 GETUPVAL                         R16 0
       83 GETTABLEKS                       R16 R16 K3 ["useCallback"]
       85 NEWCLOSURE                       R17 P3
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R14
       88 CAPTURE                          VAL R13
       89 CAPTURE                          VAL R7
       90 NEWTABLE                         R18 0 2
       92 MOVE                             R19 R13
       93 MOVE                             R20 R14
       94 SETLIST                          R18 R19 2 [1]
       96 CALL                             R16 2 1
       97 GETUPVAL                         R17 0
       98 GETTABLEKS                       R17 R17 K3 ["useCallback"]
      100 NEWCLOSURE                       R18 P4
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R9
      103 CAPTURE                          VAL R10
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R7
      106 CAPTURE                          VAL R12
      107 CAPTURE                          VAL R5
      108 CAPTURE                          VAL R13
      109 CAPTURE                          VAL R14
      110 NEWTABLE                         R19 0 2
      112 MOVE                             R20 R13
      113 MOVE                             R21 R14
      114 SETLIST                          R19 R20 2 [1]
      116 CALL                             R17 2 1
      117 GETUPVAL                         R18 0
      118 GETTABLEKS                       R18 R18 K3 ["useCallback"]
      120 NEWCLOSURE                       R19 P5
      121 CAPTURE                          VAL R8
      122 NEWTABLE                         R20 0 0
      124 CALL                             R18 2 1
      125 GETUPVAL                         R19 0
      126 GETTABLEKS                       R19 R19 K4 ["useEffect"]
      128 NEWCLOSURE                       R20 P6
      129 CAPTURE                          VAL R12
      130 CAPTURE                          VAL R11
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R13
      133 NEWTABLE                         R21 0 1
      135 MOVE                             R22 R13
      136 SETLIST                          R21 R22 1 [1]
      138 CALL                             R19 2 0
      139 GETUPVAL                         R19 0
      140 GETTABLEKS                       R19 R19 K5 ["useMemo"]
      142 NEWCLOSURE                       R20 P7
      143 CAPTURE                          VAL R2
      144 CAPTURE                          VAL R4
      145 CAPTURE                          VAL R6
      146 NEWTABLE                         R21 0 3
      148 MOVE                             R22 R2
      149 MOVE                             R23 R4
      150 MOVE                             R24 R6
      151 SETLIST                          R21 R22 3 [1]
      153 CALL                             R19 2 1
      154 DUPTABLE                         R20 K11 [{"state", "getContents", "pick", "remove", "clear"}]
      155 SETTABLEKS                       R19 R20 K6 ["state"]
      157 SETTABLEKS                       R18 R20 K7 ["getContents"]
      159 SETTABLEKS                       R17 R20 K8 ["pick"]
      161 SETTABLEKS                       R16 R20 K9 ["remove"]
      163 SETTABLEKS                       R15 R20 K10 ["clear"]
      165 RETURN                           R20 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["HostSurface"]
       18 CALL                             R3 1 1
       19 DUPCLOSURE                       R4 K9 [PROTO_0]
       20 DUPCLOSURE                       R5 K10 [PROTO_1]
       21 DUPCLOSURE                       R6 K11 [PROTO_16]
       22 CAPTURE                          VAL R2
       23 RETURN                           R6 1
