PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantDestroySessionMonitorsOnClose"]
        4 JUMPIFNOT                        R1 ; [+6]
        5 GETUPVAL                         R1 2
        6 JUMPIFEQKS                       R1 K1 [""] ; [+3]
        8 GETUPVAL                         R0 0
        9 JUMP                             ; [+1]
       10 LOADNIL                          R0
       11 GETUPVAL                         R1 3
       12 GETUPVAL                         R3 4
       13 MOVE                             R4 R0
       14 NAMECALL                         R1 R1 K2 ["syncPinnedThread"]
       16 CALL                             R1 3 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 SETTABLEKS                       R1 R0 K1 ["current"]
        8 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["getSessionMonitor"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_4:
        0 DUPTABLE                         R0 K1 [{"getSessionMonitor"}]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U0
        3 SETTABLEKS                       R1 R0 K0 ["getSessionMonitor"]
        5 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["useContext"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K1 ["Context"]
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K0 ["useContext"]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K1 ["Context"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R4 R4 K2 ["sessionId"]
       30 GETTABLEKS                       R5 R1 K3 ["service"]
       32 GETUPVAL                         R6 5
       33 CALL                             R6 0 1
       34 GETUPVAL                         R7 6
       35 CALL                             R7 0 1
       36 GETUPVAL                         R8 7
       37 CALL                             R8 0 1
       38 GETUPVAL                         R9 8
       39 CALL                             R9 0 1
       40 GETUPVAL                         R10 9
       41 CALL                             R10 0 1
       42 GETUPVAL                         R11 10
       43 CALL                             R11 0 1
       44 MOVE                             R12 R7
       45 JUMPIFNOT                        R12 ; [+2]
       46 GETTABLEKS                       R12 R7 K4 ["acpSessionId"]
       48 GETUPVAL                         R13 0
       49 GETTABLEKS                       R13 R13 K5 ["useRef"]
       51 NEWTABLE                         R14 0 0
       53 CALL                             R13 1 1
       54 GETTABLEKS                       R14 R13 K6 ["current"]
       56 SETTABLEKS                       R5 R14 K3 ["service"]
       58 GETTABLEKS                       R14 R13 K6 ["current"]
       60 SETTABLEKS                       R6 R14 K7 ["threadId"]
       62 GETTABLEKS                       R14 R13 K6 ["current"]
       64 SETTABLEKS                       R8 R14 K8 ["addMessage"]
       66 GETTABLEKS                       R14 R13 K6 ["current"]
       68 SETTABLEKS                       R9 R14 K9 ["addContent"]
       70 GETTABLEKS                       R14 R13 K6 ["current"]
       72 SETTABLEKS                       R10 R14 K10 ["editContent"]
       74 GETTABLEKS                       R14 R13 K6 ["current"]
       76 SETTABLEKS                       R11 R14 K11 ["editThread"]
       78 GETTABLEKS                       R14 R13 K6 ["current"]
       80 GETTABLEKS                       R15 R2 K12 ["markInputDisabled"]
       82 SETTABLEKS                       R15 R14 K12 ["markInputDisabled"]
       84 GETTABLEKS                       R14 R13 K6 ["current"]
       86 GETTABLEKS                       R15 R2 K13 ["clearInputDisabled"]
       88 SETTABLEKS                       R15 R14 K13 ["clearInputDisabled"]
       90 GETTABLEKS                       R14 R13 K6 ["current"]
       92 GETUPVAL                         R16 11
       93 GETTABLEKS                       R16 R16 K14 ["FFlagAssistantDisableACPResetGenerationWarningTimer"]
       95 JUMPIFNOT                        R16 ; [+2]
       96 LOADNIL                          R15
       97 JUMP                             ; [+2]
       98 GETTABLEKS                       R15 R3 K15 ["markPacketReceived"]
      100 SETTABLEKS                       R15 R14 K15 ["markPacketReceived"]
      102 GETUPVAL                         R14 0
      103 GETTABLEKS                       R14 R14 K5 ["useRef"]
      105 LOADNIL                          R15
      106 CALL                             R14 1 1
      107 GETUPVAL                         R15 0
      108 GETTABLEKS                       R15 R15 K5 ["useRef"]
      110 MOVE                             R16 R4
      111 CALL                             R15 1 1
      112 GETUPVAL                         R16 11
      113 GETTABLEKS                       R16 R16 K16 ["FFlagAssistantDestroySessionMonitorsOnClose"]
      115 JUMPIFNOT                        R16 ; [+12]
      116 GETTABLEKS                       R16 R15 K6 ["current"]
      118 JUMPIFEQ                         R16 R4 ; [+9]
      120 SETTABLEKS                       R4 R15 K6 ["current"]
      122 GETTABLEKS                       R16 R14 K6 ["current"]
      124 JUMPIFNOT                        R16 ; [+3]
      125 NAMECALL                         R17 R16 K17 ["destroy"]
      127 CALL                             R17 1 0
      128 GETTABLEKS                       R16 R14 K6 ["current"]
      130 JUMPIFNOTEQKNIL                  R16 ; [+9]
      132 GETUPVAL                         R16 12
      133 GETTABLEKS                       R16 R16 K18 ["new"]
      135 GETTABLEKS                       R17 R13 K6 ["current"]
      137 CALL                             R16 1 1
      138 SETTABLEKS                       R16 R14 K6 ["current"]
      140 GETTABLEKS                       R16 R14 K6 ["current"]
      142 GETUPVAL                         R17 0
      143 GETTABLEKS                       R17 R17 K19 ["useEffect"]
      145 NEWCLOSURE                       R18 P0
      146 CAPTURE                          VAL R12
      147 CAPTURE                          UPVAL U11
      148 CAPTURE                          VAL R4
      149 CAPTURE                          VAL R16
      150 CAPTURE                          VAL R6
      151 NEWTABLE                         R19 0 5
      153 MOVE                             R20 R16
      154 MOVE                             R21 R6
      155 MOVE                             R22 R5
      156 MOVE                             R23 R12
      157 MOVE                             R24 R4
      158 SETLIST                          R19 R20 5 [1]
      160 CALL                             R17 2 0
      161 GETUPVAL                         R17 0
      162 GETTABLEKS                       R17 R17 K19 ["useEffect"]
      164 NEWCLOSURE                       R18 P1
      165 CAPTURE                          VAL R16
      166 CAPTURE                          VAL R14
      167 NEWTABLE                         R19 0 1
      169 MOVE                             R20 R16
      170 SETLIST                          R19 R20 1 [1]
      172 CALL                             R17 2 0
      173 GETUPVAL                         R17 0
      174 GETTABLEKS                       R17 R17 K20 ["useMemo"]
      176 NEWCLOSURE                       R18 P2
      177 CAPTURE                          VAL R16
      178 NEWTABLE                         R19 0 1
      180 MOVE                             R20 R16
      181 SETLIST                          R19 R20 1 [1]
      183 CALL                             R17 2 1
      184 GETUPVAL                         R18 13
      185 GETUPVAL                         R19 14
      186 GETTABLEKS                       R19 R19 K21 ["Provider"]
      188 DUPTABLE                         R20 K23 [{"value"}]
      189 SETTABLEKS                       R17 R20 K22 ["value"]
      191 GETTABLEKS                       R21 R0 K24 ["children"]
      193 CALL                             R18 3 -1
      194 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["Contexts"]
       13 GETTABLEKS                       R2 R2 K8 ["ACPClientServiceContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["ACPClientService"]
       20 GETTABLEKS                       R3 R3 K10 ["AcpSessionMonitor"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Flags"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Components"]
       32 GETTABLEKS                       R5 R5 K7 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K12 ["InputStateContext"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Components"]
       41 GETTABLEKS                       R6 R6 K7 ["Contexts"]
       43 GETTABLEKS                       R6 R6 K13 ["PacketReceivedContext"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K14 ["Parent"]
       50 GETTABLEKS                       R7 R7 K15 ["React"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K6 ["Components"]
       57 GETTABLEKS                       R8 R8 K7 ["Contexts"]
       59 GETTABLEKS                       R8 R8 K16 ["SessionIdContext"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K17 ["Types"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K18 ["Hooks"]
       71 GETTABLEKS                       R10 R10 K19 ["useAddContent"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K18 ["Hooks"]
       78 GETTABLEKS                       R11 R11 K20 ["useAddMessage"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K18 ["Hooks"]
       85 GETTABLEKS                       R12 R12 K21 ["useCurrentThread"]
       87 CALL                             R11 1 1
       88 GETIMPORT                        R12 K5 [require]
       90 GETTABLEKS                       R13 R0 K18 ["Hooks"]
       92 GETTABLEKS                       R13 R13 K22 ["useEditContent"]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K5 [require]
       97 GETTABLEKS                       R14 R0 K18 ["Hooks"]
       99 GETTABLEKS                       R14 R14 K23 ["useEditThread"]
      101 CALL                             R13 1 1
      102 GETIMPORT                        R14 K5 [require]
      104 GETTABLEKS                       R15 R0 K18 ["Hooks"]
      106 GETTABLEKS                       R15 R15 K24 ["useThreadId"]
      108 CALL                             R14 1 1
      109 GETTABLEKS                       R15 R2 K25 ["AcpSessionMonitorFactory"]
      111 GETTABLEKS                       R16 R6 K26 ["createElement"]
      113 DUPTABLE                         R17 K29 [{["getSessionMonitor"] = }]
      114 GETTABLEKS                       R18 R6 K30 ["createContext"]
      116 MOVE                             R19 R17
      117 CALL                             R18 1 1
      118 DUPCLOSURE                       R19 K31 [PROTO_5]
      119 CAPTURE                          VAL R6
      120 CAPTURE                          VAL R1
      121 CAPTURE                          VAL R4
      122 CAPTURE                          VAL R5
      123 CAPTURE                          VAL R7
      124 CAPTURE                          VAL R14
      125 CAPTURE                          VAL R11
      126 CAPTURE                          VAL R10
      127 CAPTURE                          VAL R9
      128 CAPTURE                          VAL R12
      129 CAPTURE                          VAL R13
      130 CAPTURE                          VAL R3
      131 CAPTURE                          VAL R15
      132 CAPTURE                          VAL R16
      133 CAPTURE                          VAL R18
      134 DUPTABLE                         R20 K34 [{"Context", "Provider"}]
      135 SETTABLEKS                       R18 R20 K32 ["Context"]
      137 SETTABLEKS                       R19 R20 K33 ["Provider"]
      139 RETURN                           R20 1
