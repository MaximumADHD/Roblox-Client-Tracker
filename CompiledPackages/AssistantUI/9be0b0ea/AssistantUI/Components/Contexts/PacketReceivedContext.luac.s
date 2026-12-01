PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R0 K3 [{[1] = 0, ["pendingUserInputCount"] = 0}]
        1 RETURN                           R0 1

PROTO_5:
        0 GETTABLEKS                       R3 R0 K0 ["current"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIF                           R2 ; [+4]
        4 DUPTABLE                         R2 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        5 GETTABLEKS                       R3 R0 K0 ["current"]
        7 SETTABLE                         R2 R3 R1
        8 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R0 R1 R2
        5 JUMPIF                           R0 ; [+1]
        6 DUPTABLE                         R0 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        7 GETTABLEKS                       R1 R0 K1 ["lastPacketTime"]
        9 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R0 R1 R2
        5 JUMPIF                           R0 ; [+1]
        6 DUPTABLE                         R0 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        7 GETTABLEKS                       R1 R0 K3 ["pendingUserInputCount"]
        9 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 GETTABLE                         R0 R1 R2
        5 JUMPIFNOT                        R0 ; [+9]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R2 R0 K1 ["lastPacketTime"]
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 3
       11 GETTABLEKS                       R2 R0 K2 ["pendingUserInputCount"]
       13 CALL                             R1 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R1 2
       16 LOADN                            R2 0
       17 CALL                             R1 1 0
       18 GETUPVAL                         R1 3
       19 LOADN                            R2 0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R4 R2 K0 ["current"]
        4 GETTABLE                         R1 R4 R3
        5 JUMPIF                           R1 ; [+4]
        6 DUPTABLE                         R1 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        7 GETTABLEKS                       R4 R2 K0 ["current"]
        9 SETTABLE                         R1 R4 R3
       10 FASTCALL1                        TYPEOF R0 ; [+3]
       11 MOVE                             R4 R0
       12 GETIMPORT                        R3 K6 [typeof]
       14 CALL                             R3 1 1
       15 JUMPIFNOTEQKS                    R3 K7 ["function"] ; [+6]
       17 MOVE                             R2 R0
       18 GETTABLEKS                       R3 R1 K1 ["lastPacketTime"]
       20 CALL                             R2 1 1
       21 JUMP                             ; [+1]
       22 MOVE                             R2 R0
       23 SETTABLEKS                       R2 R1 K1 ["lastPacketTime"]
       25 GETUPVAL                         R3 1
       26 GETUPVAL                         R4 2
       27 GETTABLEKS                       R4 R4 K0 ["current"]
       29 JUMPIFNOTEQ                      R3 R4 ; [+4]
       31 GETUPVAL                         R3 3
       32 MOVE                             R4 R2
       33 CALL                             R3 1 0
       34 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R2 K0 ["current"]
        3 GETTABLE                         R1 R3 R0
        4 JUMPIF                           R1 ; [+4]
        5 DUPTABLE                         R1 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        6 GETTABLEKS                       R3 R2 K0 ["current"]
        8 SETTABLE                         R1 R3 R0
        9 GETIMPORT                        R2 K7 [os.clock]
       11 CALL                             R2 0 1
       12 SETTABLEKS                       R2 R1 K1 ["lastPacketTime"]
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K0 ["current"]
       17 JUMPIFNOTEQ                      R0 R3 ; [+4]
       19 GETUPVAL                         R3 2
       20 MOVE                             R4 R2
       21 CALL                             R3 1 0
       22 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R3 R1 K0 ["current"]
        4 GETTABLE                         R0 R3 R2
        5 JUMPIF                           R0 ; [+4]
        6 DUPTABLE                         R0 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        7 GETTABLEKS                       R3 R1 K0 ["current"]
        9 SETTABLE                         R0 R3 R2
       10 GETTABLEKS                       R2 R0 K3 ["pendingUserInputCount"]
       12 ADDK                             R1 R2 K5 [1]
       13 SETTABLEKS                       R1 R0 K3 ["pendingUserInputCount"]
       15 GETUPVAL                         R2 1
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K0 ["current"]
       19 JUMPIFNOTEQ                      R2 R3 ; [+4]
       21 GETUPVAL                         R2 3
       22 MOVE                             R3 R1
       23 CALL                             R2 1 0
       24 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R3 R1 K0 ["current"]
        4 GETTABLE                         R0 R3 R2
        5 JUMPIF                           R0 ; [+4]
        6 DUPTABLE                         R0 K4 [{["lastPacketTime"] = 0, ["pendingUserInputCount"] = 0}]
        7 GETTABLEKS                       R3 R1 K0 ["current"]
        9 SETTABLE                         R0 R3 R2
       10 LOADN                            R2 0
       11 GETTABLEKS                       R4 R0 K3 ["pendingUserInputCount"]
       13 SUBK                             R3 R4 K5 [1]
       14 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       16 GETIMPORT                        R1 K8 [math.max]
       18 CALL                             R1 2 1
       19 SETTABLEKS                       R1 R0 K3 ["pendingUserInputCount"]
       21 LOADNIL                          R2
       22 JUMPIFNOTEQKN                    R1 K2 [0] ; [+7]
       24 GETIMPORT                        R3 K11 [os.clock]
       26 CALL                             R3 0 1
       27 MOVE                             R2 R3
       28 SETTABLEKS                       R2 R0 K1 ["lastPacketTime"]
       30 GETUPVAL                         R3 1
       31 GETUPVAL                         R4 2
       32 GETTABLEKS                       R4 R4 K0 ["current"]
       34 JUMPIFNOTEQ                      R3 R4 ; [+8]
       36 GETUPVAL                         R3 3
       37 MOVE                             R4 R1
       38 CALL                             R3 1 0
       39 JUMPIFNOT                        R2 ; [+3]
       40 GETUPVAL                         R3 4
       41 MOVE                             R4 R2
       42 CALL                             R3 1 0
       43 RETURN                           R0 0

PROTO_14:
        0 DUPTABLE                         R0 K6 [{"lastPacketTime", "setLastPacketTime", "markPacketReceived", "hasPendingUserInput", "incrementPendingUserInput", "decrementPendingUserInput"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["lastPacketTime"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["setLastPacketTime"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["markPacketReceived"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["hasPendingUserInput"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["incrementPendingUserInput"]
       16 GETUPVAL                         R1 5
       17 SETTABLEKS                       R1 R0 K5 ["decrementPendingUserInput"]
       19 RETURN                           R0 1

PROTO_15:
        0 GETTABLEKS                       R3 R0 K0 ["default"]
        2 JUMPIFEQKNIL                     R3 ; [+2]
        4 LOADB                            R2 0 +1
        5 LOADB                            R2 1
        6 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        8 LOADK                            R3 K1 ["default is not supported in this context"]
        9 GETIMPORT                        R1 K3 [assert]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K4 ["useContext"]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K5 ["Context"]
       18 CALL                             R1 1 1
       19 GETTABLEKS                       R2 R1 K6 ["threadId"]
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K7 ["useRef"]
       24 NEWTABLE                         R4 0 0
       26 CALL                             R3 1 1
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K7 ["useRef"]
       30 MOVE                             R5 R2
       31 CALL                             R4 1 1
       32 GETUPVAL                         R5 0
       33 GETTABLEKS                       R5 R5 K8 ["useState"]
       35 NEWCLOSURE                       R6 P0
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R2
       38 CALL                             R5 1 2
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K8 ["useState"]
       42 NEWCLOSURE                       R8 P1
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R2
       45 CALL                             R7 1 2
       46 GETUPVAL                         R9 0
       47 GETTABLEKS                       R9 R9 K9 ["useEffect"]
       49 NEWCLOSURE                       R10 P2
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R2
       52 NEWTABLE                         R11 0 1
       54 MOVE                             R12 R2
       55 SETLIST                          R11 R12 1 [1]
       57 CALL                             R9 2 0
       58 GETUPVAL                         R9 0
       59 GETTABLEKS                       R9 R9 K9 ["useEffect"]
       61 NEWCLOSURE                       R10 P3
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R6
       65 CAPTURE                          VAL R8
       66 NEWTABLE                         R11 0 1
       68 MOVE                             R12 R2
       69 SETLIST                          R11 R12 1 [1]
       71 CALL                             R9 2 0
       72 GETUPVAL                         R9 0
       73 GETTABLEKS                       R9 R9 K10 ["useCallback"]
       75 NEWCLOSURE                       R10 P4
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R4
       79 CAPTURE                          VAL R6
       80 NEWTABLE                         R11 0 1
       82 MOVE                             R12 R2
       83 SETLIST                          R11 R12 1 [1]
       85 CALL                             R9 2 1
       86 GETUPVAL                         R10 0
       87 GETTABLEKS                       R10 R10 K10 ["useCallback"]
       89 NEWCLOSURE                       R11 P5
       90 CAPTURE                          VAL R3
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R6
       93 NEWTABLE                         R12 0 0
       95 CALL                             R10 2 1
       96 GETUPVAL                         R11 0
       97 GETTABLEKS                       R11 R11 K10 ["useCallback"]
       99 NEWCLOSURE                       R12 P6
      100 CAPTURE                          VAL R3
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R4
      103 CAPTURE                          VAL R8
      104 NEWTABLE                         R13 0 1
      106 MOVE                             R14 R2
      107 SETLIST                          R13 R14 1 [1]
      109 CALL                             R11 2 1
      110 GETUPVAL                         R12 0
      111 GETTABLEKS                       R12 R12 K10 ["useCallback"]
      113 NEWCLOSURE                       R13 P7
      114 CAPTURE                          VAL R3
      115 CAPTURE                          VAL R2
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R8
      118 CAPTURE                          VAL R6
      119 NEWTABLE                         R14 0 1
      121 MOVE                             R15 R2
      122 SETLIST                          R14 R15 1 [1]
      124 CALL                             R12 2 1
      125 GETTABLEKS                       R14 R0 K11 ["lastPacketTime"]
      127 OR                               R13 R14 R5
      128 GETTABLEKS                       R15 R0 K12 ["setLastPacketTime"]
      130 OR                               R14 R15 R9
      131 LOADN                            R16 0
      132 JUMPIFLT                         R16 R7 ; [+2]
      134 LOADB                            R15 0 +1
      135 LOADB                            R15 1
      136 GETUPVAL                         R16 0
      137 GETTABLEKS                       R16 R16 K13 ["useMemo"]
      139 NEWCLOSURE                       R17 P8
      140 CAPTURE                          VAL R13
      141 CAPTURE                          VAL R14
      142 CAPTURE                          VAL R10
      143 CAPTURE                          VAL R15
      144 CAPTURE                          VAL R11
      145 CAPTURE                          VAL R12
      146 NEWTABLE                         R18 0 6
      148 MOVE                             R19 R13
      149 MOVE                             R20 R14
      150 MOVE                             R21 R10
      151 MOVE                             R22 R15
      152 MOVE                             R23 R11
      153 MOVE                             R24 R12
      154 SETLIST                          R18 R19 6 [1]
      156 CALL                             R16 2 1
      157 GETUPVAL                         R17 2
      158 GETUPVAL                         R18 3
      159 GETTABLEKS                       R18 R18 K14 ["Provider"]
      161 DUPTABLE                         R19 K16 [{"value"}]
      162 SETTABLEKS                       R16 R19 K15 ["value"]
      164 GETTABLEKS                       R20 R0 K17 ["children"]
      166 CALL                             R17 3 -1
      167 RETURN                           R17 -1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 NEWCLOSURE                       R0 P0
        7 CAPTURE                          UPVAL U2
        8 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R2 R1 K1 ["incrementPendingUserInput"]
        7 GETTABLEKS                       R3 R1 K2 ["decrementPendingUserInput"]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["useEffect"]
       12 NEWCLOSURE                       R5 P0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R2
       15 CAPTURE                          VAL R3
       16 NEWTABLE                         R6 0 3
       18 MOVE                             R7 R0
       19 MOVE                             R8 R2
       20 MOVE                             R9 R3
       21 SETLIST                          R6 R7 3 [1]
       23 CALL                             R4 2 0
       24 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["Contexts"]
       20 GETTABLEKS                       R3 R3 K10 ["ThreadIdContext"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Types"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K12 ["createElement"]
       30 DUPTABLE                         R5 K23 [{["default"] = True, ["lastPacketTime"] = 0, ["setLastPacketTime"], ["markPacketReceived"], ["hasPendingUserInput"] = False, ["incrementPendingUserInput"], ["decrementPendingUserInput"]}]
       31 DUPCLOSURE                       R6 K24 [PROTO_0]
       32 SETTABLEKS                       R6 R5 K17 ["setLastPacketTime"]
       34 DUPCLOSURE                       R6 K25 [PROTO_1]
       35 SETTABLEKS                       R6 R5 K18 ["markPacketReceived"]
       37 DUPCLOSURE                       R6 K26 [PROTO_2]
       38 SETTABLEKS                       R6 R5 K21 ["incrementPendingUserInput"]
       40 DUPCLOSURE                       R6 K27 [PROTO_3]
       41 SETTABLEKS                       R6 R5 K22 ["decrementPendingUserInput"]
       43 DUPCLOSURE                       R6 K28 [PROTO_4]
       44 DUPCLOSURE                       R7 K29 [PROTO_5]
       45 GETTABLEKS                       R8 R1 K30 ["createContext"]
       47 MOVE                             R9 R5
       48 CALL                             R8 1 1
       49 DUPCLOSURE                       R9 K31 [PROTO_15]
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R4
       53 CAPTURE                          VAL R8
       54 DUPCLOSURE                       R10 K32 [PROTO_18]
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R8
       57 DUPTABLE                         R11 K36 [{"Context", "Provider", "useMarkUserInputRequired"}]
       58 SETTABLEKS                       R8 R11 K33 ["Context"]
       60 SETTABLEKS                       R9 R11 K34 ["Provider"]
       62 SETTABLEKS                       R10 R11 K35 ["useMarkUserInputRequired"]
       64 RETURN                           R11 1
