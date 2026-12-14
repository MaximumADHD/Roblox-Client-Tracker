PROTO_0:
        0 GETIMPORT                        R1 K2 [string.find]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["\x<LS>\x"]
        4 LOADN                            R4 1
        5 LOADB                            R5 1
        6 CALL                             R1 4 2
        7 GETIMPORT                        R3 K2 [string.find]
        9 MOVE                             R4 R0
       10 LOADK                            R5 K4 ["\x<LE>\x"]
       11 LOADN                            R6 1
       12 LOADB                            R7 1
       13 CALL                             R3 4 2
       14 JUMPIFNOT                        R1 ; [+5]
       15 JUMPIFNOT                        R2 ; [+4]
       16 JUMPIFNOT                        R3 ; [+3]
       17 JUMPIFNOT                        R4 ; [+2]
       18 JUMPIFNOTLE                      R3 R2 ; [+5]
       20 DUPTABLE                         R5 K9 [{["before"], ["link"] = "", ["after"] = ""}]
       21 SETTABLEKS                       R0 R5 K5 ["before"]
       23 RETURN                           R5 1
       24 DUPTABLE                         R5 K10 [{"before", "link", "after"}]
       25 LOADN                            R8 1
       26 SUBK                             R9 R1 K11 [1]
       27 FASTCALL3                        STRING_SUB R0 R8 R9
       29 MOVE                             R7 R0
       30 GETIMPORT                        R6 K13 [string.sub]
       32 CALL                             R6 3 1
       33 SETTABLEKS                       R6 R5 K5 ["before"]
       35 ADDK                             R8 R2 K11 [1]
       36 SUBK                             R9 R3 K11 [1]
       37 FASTCALL3                        STRING_SUB R0 R8 R9
       39 MOVE                             R7 R0
       40 GETIMPORT                        R6 K13 [string.sub]
       42 CALL                             R6 3 1
       43 SETTABLEKS                       R6 R5 K6 ["link"]
       45 ADDK                             R8 R4 K11 [1]
       46 FASTCALL2                        STRING_SUB R0 R8 ; [+4]
       48 MOVE                             R7 R0
       49 GETIMPORT                        R6 K13 [string.sub]
       51 CALL                             R6 2 1
       52 SETTABLEKS                       R6 R5 K8 ["after"]
       54 RETURN                           R5 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["mcpServers"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 FASTCALL1                        TYPEOF R5 ; [+3]
        6 MOVE                             R7 R5
        7 GETIMPORT                        R6 K2 [typeof]
        9 CALL                             R6 1 1
       10 JUMPIFNOTEQKS                    R6 K3 ["table"] ; [+38]
       12 GETTABLEKS                       R7 R5 K4 ["command"]
       14 FASTCALL1                        TYPEOF R7 ; [+2]
       15 GETIMPORT                        R6 K2 [typeof]
       17 CALL                             R6 1 1
       18 JUMPIFNOTEQKS                    R6 K5 ["string"] ; [+30]
       20 GETTABLEKS                       R6 R5 K4 ["command"]
       22 GETTABLEKS                       R8 R5 K6 ["args"]
       24 FASTCALL1                        TYPEOF R8 ; [+2]
       25 GETIMPORT                        R7 K2 [typeof]
       27 CALL                             R7 1 1
       28 JUMPIFNOTEQKS                    R7 K3 ["table"] ; [+19]
       30 GETTABLEKS                       R7 R5 K6 ["args"]
       32 LOADNIL                          R8
       33 LOADNIL                          R9
       34 FORGPREP                         R7
       35 FASTCALL1                        TYPEOF R11 ; [+3]
       36 MOVE                             R13 R11
       37 GETIMPORT                        R12 K2 [typeof]
       39 CALL                             R12 1 1
       40 JUMPIFNOTEQKS                    R12 K5 ["string"] ; [+5]
       42 MOVE                             R12 R6
       43 LOADK                            R13 K7 [" "]
       44 MOVE                             R14 R11
       45 CONCAT                           R6 R12 R14
       46 FORGLOOP                         R7 2 ; [-12]
       48 RETURN                           R6 1
       49 FORGLOOP                         R1 2 ; [-45]
       51 LOADK                            R1 K8 ["No command found?"]
       52 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R1 K3 [{[1], ["copyText"] = }]
        1 SETTABLEKS                       R0 R1 K0 ["text"]
        3 DUPTABLE                         R2 K6 [{"startup", "json"}]
        4 SETTABLEKS                       R1 R2 K4 ["startup"]
        6 SETTABLEKS                       R1 R2 K5 ["json"]
        8 RETURN                           R2 1

PROTO_3:
        0 GETTABLEKS                       R3 R0 K0 ["setupError"]
        2 JUMPIFNOT                        R3 ; [+11]
        3 GETTABLEKS                       R4 R0 K0 ["setupError"]
        5 DUPTABLE                         R5 K4 [{["text"], ["copyText"] = }]
        6 SETTABLEKS                       R4 R5 K1 ["text"]
        8 DUPTABLE                         R3 K7 [{"startup", "json"}]
        9 SETTABLEKS                       R5 R3 K5 ["startup"]
       11 SETTABLEKS                       R5 R3 K6 ["json"]
       13 RETURN                           R3 1
       14 GETTABLEKS                       R3 R0 K8 ["setupInstructions"]
       16 JUMPIFNOT                        R3 ; [+4]
       17 GETTABLEKS                       R4 R1 K9 ["status"]
       19 JUMPIFNOTEQKS                    R4 K10 ["loading"] ; [+10]
       21 DUPTABLE                         R5 K4 [{["text"], ["copyText"] = }]
       22 SETTABLEKS                       R2 R5 K1 ["text"]
       24 DUPTABLE                         R4 K7 [{"startup", "json"}]
       25 SETTABLEKS                       R5 R4 K5 ["startup"]
       27 SETTABLEKS                       R5 R4 K6 ["json"]
       29 RETURN                           R4 1
       30 GETTABLEKS                       R4 R1 K9 ["status"]
       32 JUMPIFNOTEQKS                    R4 K11 ["error"] ; [+12]
       34 GETTABLEKS                       R5 R1 K12 ["problem"]
       36 DUPTABLE                         R6 K4 [{["text"], ["copyText"] = }]
       37 SETTABLEKS                       R5 R6 K1 ["text"]
       39 DUPTABLE                         R4 K7 [{"startup", "json"}]
       40 SETTABLEKS                       R6 R4 K5 ["startup"]
       42 SETTABLEKS                       R6 R4 K6 ["json"]
       44 RETURN                           R4 1
       45 GETUPVAL                         R4 0
       46 MOVE                             R5 R3
       47 CALL                             R4 1 1
       48 GETIMPORT                        R5 K15 [string.gsub]
       50 GETTABLEKS                       R6 R1 K16 ["value"]
       52 GETIMPORT                        R7 K18 [string.rep]
       54 LOADK                            R8 K19 [" "]
       55 LOADN                            R9 4
       56 CALL                             R7 2 1
       57 GETIMPORT                        R8 K18 [string.rep]
       59 LOADK                            R9 K19 [" "]
       60 LOADN                            R10 2
       61 CALL                             R8 2 -1
       62 CALL                             R5 -1 1
       63 DUPTABLE                         R6 K7 [{"startup", "json"}]
       64 DUPTABLE                         R7 K20 [{"text", "copyText"}]
       65 SETTABLEKS                       R4 R7 K1 ["text"]
       67 SETTABLEKS                       R4 R7 K2 ["copyText"]
       69 SETTABLEKS                       R7 R6 K5 ["startup"]
       71 DUPTABLE                         R7 K20 [{"text", "copyText"}]
       72 SETTABLEKS                       R5 R7 K1 ["text"]
       74 SETTABLEKS                       R5 R7 K2 ["copyText"]
       76 SETTABLEKS                       R7 R6 K6 ["json"]
       78 RETURN                           R6 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LOADB                            R3 1
        3 NAMECALL                         R0 R0 K0 ["JsonEncodeAsync"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 GETUPVAL                         R2 2
        8 JUMPIFNOT                        R2 ; [+1]
        9 RETURN                           R0 0
       10 JUMPIFNOT                        R0 ; [+13]
       11 FASTCALL1                        TYPEOF R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K3 [typeof]
       15 CALL                             R2 1 1
       16 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+7]
       18 GETUPVAL                         R2 3
       19 DUPTABLE                         R3 K8 [{["status"] = "ok", ["value"]}]
       20 SETTABLEKS                       R1 R3 K7 ["value"]
       22 CALL                             R2 1 0
       23 RETURN                           R0 0
       24 GETUPVAL                         R2 3
       25 DUPTABLE                         R3 K11 [{["status"] = "error", ["problem"]}]
       26 FASTCALL1                        TOSTRING R1 ; [+3]
       27 MOVE                             R5 R1
       28 GETIMPORT                        R4 K13 [tostring]
       30 CALL                             R4 1 1
       31 SETTABLEKS                       R4 R3 K10 ["problem"]
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+4]
        4 GETUPVAL                         R0 2
        5 DUPTABLE                         R1 K2 [{[1] = "loading"}]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0
        8 LOADB                            R0 0
        9 GETIMPORT                        R1 K5 [task.spawn]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          REF R0
       15 CAPTURE                          UPVAL U2
       16 CALL                             R1 1 0
       17 NEWCLOSURE                       R1 P1
       18 CAPTURE                          REF R0
       19 CLOSEUPVALS                      R0
       20 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 DUPTABLE                         R3 K3 [{["status"] = "loading"}]
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K4 ["useEffect"]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R1
       11 CAPTURE                          VAL R3
       12 NEWTABLE                         R6 0 2
       14 MOVE                             R7 R0
       15 MOVE                             R8 R1
       16 SETLIST                          R6 R7 2 [1]
       18 CALL                             R4 2 0
       19 RETURN                           R2 1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["server"]
        2 GETTABLEKS                       R2 R0 K1 ["getText"]
        4 GETTABLEKS                       R4 R1 K2 ["status"]
        6 JUMPIFEQKS                       R4 K3 ["error"] ; [+2]
        8 LOADB                            R3 0 +1
        9 LOADB                            R3 1
       10 GETTABLEKS                       R4 R1 K4 ["clientCount"]
       12 JUMPIFNOT                        R3 ; [+7]
       13 GETTABLEKS                       R6 R1 K5 ["statusTooltip"]
       15 JUMPIFEQKS                       R6 K6 [""] ; [+4]
       17 GETTABLEKS                       R5 R1 K5 ["statusTooltip"]
       19 JUMP                             ; [+23]
       20 JUMPIFNOTEQKN                    R4 K7 [0] ; [+5]
       22 MOVE                             R5 R2
       23 LOADK                            R6 K8 ["NoClientsConnected"]
       24 CALL                             R5 1 1
       25 JUMP                             ; [+17]
       26 JUMPIFNOTEQKN                    R4 K9 [1] ; [+5]
       28 MOVE                             R5 R2
       29 LOADK                            R6 K10 ["ClientConnected"]
       30 CALL                             R5 1 1
       31 JUMP                             ; [+11]
       32 MOVE                             R5 R2
       33 LOADK                            R6 K11 ["ClientsConnected"]
       34 DUPTABLE                         R7 K13 [{"count"}]
       35 FASTCALL1                        TOSTRING R4 ; [+3]
       36 MOVE                             R9 R4
       37 GETIMPORT                        R8 K15 [tostring]
       39 CALL                             R8 1 1
       40 SETTABLEKS                       R8 R7 K12 ["count"]
       42 CALL                             R5 2 1
       43 GETUPVAL                         R6 0
       44 GETUPVAL                         R7 1
       45 DUPTABLE                         R8 K20 [{["tag"] = "row align-y-center auto-xy gap-small", ["LayoutOrder"], ["testId"]}]
       46 GETTABLEKS                       R9 R0 K18 ["LayoutOrder"]
       48 SETTABLEKS                       R9 R8 K18 ["LayoutOrder"]
       50 GETUPVAL                         R9 2
       51 GETTABLEKS                       R9 R9 K21 ["ConnectionStatus"]
       53 SETTABLEKS                       R9 R8 K19 ["testId"]
       55 DUPTABLE                         R9 K24 [{"Icon", "StatusText"}]
       56 GETUPVAL                         R10 0
       57 GETUPVAL                         R11 3
       58 DUPTABLE                         R12 K26 [{["variant"], ["LayoutOrder"] = 1}]
       59 JUMPIFNOT                        R3 ; [+4]
       60 GETUPVAL                         R13 4
       61 GETTABLEKS                       R13 R13 K27 ["Alert"]
       63 JUMP                             ; [+10]
       64 LOADN                            R14 0
       65 JUMPIFNOTLT                      R14 R4 ; [+5]
       67 GETUPVAL                         R13 4
       68 GETTABLEKS                       R13 R13 K28 ["Success"]
       70 JUMP                             ; [+3]
       71 GETUPVAL                         R13 4
       72 GETTABLEKS                       R13 R13 K29 ["Neutral"]
       74 SETTABLEKS                       R13 R12 K25 ["variant"]
       76 CALL                             R10 2 1
       77 SETTABLEKS                       R10 R9 K22 ["Icon"]
       79 GETUPVAL                         R10 0
       80 GETUPVAL                         R11 5
       81 DUPTABLE                         R12 K33 [{["tag"] = "auto-xy text-caption-small text-no-wrap text-align-x-left", ["Text"], ["LayoutOrder"] = 2}]
       82 SETTABLEKS                       R5 R12 K31 ["Text"]
       84 CALL                             R10 2 1
       85 SETTABLEKS                       R10 R9 K23 ["StatusText"]
       87 CALL                             R6 3 -1
       88 RETURN                           R6 -1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["Studio"]
        2 LOADK                            R5 K1 ["Assistant"]
        3 LOADK                            R6 K2 ["McpSetup"]
        4 MOVE                             R7 R0
        5 MOVE                             R8 R1
        6 NAMECALL                         R2 R2 K3 ["getExternalText"]
        8 CALL                             R2 6 -1
        9 RETURN                           R2 -1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 CALL                             R0 3 1
        5 RETURN                           R0 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["StartPageManager"]
        3 GETUPVAL                         R2 1
        4 CALL                             R2 0 -1
        5 NAMECALL                         R0 R0 K1 ["openLink"]
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["Hooks"]
        7 GETTABLEKS                       R2 R2 K2 ["useTokens"]
        9 CALL                             R2 0 1
       10 GETUPVAL                         R3 2
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K3 ["getAssistantApplication"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R5 4
       17 MOVE                             R6 R4
       18 GETTABLEKS                       R7 R0 K4 ["pendingTimeoutSeconds"]
       20 CALL                             R5 2 1
       21 GETUPVAL                         R6 5
       22 GETTABLEKS                       R7 R5 K5 ["setupInstructions"]
       24 MOVE                             R8 R4
       25 CALL                             R6 2 1
       26 NEWCLOSURE                       R7 P0
       27 CAPTURE                          VAL R1
       28 LOADK                            R10 K6 ["Studio"]
       29 LOADK                            R11 K7 ["Assistant"]
       30 LOADK                            R12 K8 ["McpSetup"]
       31 LOADK                            R13 K9 ["Loading"]
       32 LOADNIL                          R14
       33 NAMECALL                         R8 R1 K10 ["getExternalText"]
       35 CALL                             R8 6 1
       36 GETUPVAL                         R9 6
       37 GETTABLEKS                       R9 R9 K11 ["useMemo"]
       39 NEWCLOSURE                       R10 P1
       40 CAPTURE                          UPVAL U7
       41 CAPTURE                          VAL R5
       42 CAPTURE                          VAL R6
       43 CAPTURE                          VAL R8
       44 NEWTABLE                         R11 0 4
       46 GETTABLEKS                       R12 R5 K5 ["setupInstructions"]
       48 GETTABLEKS                       R13 R5 K12 ["setupError"]
       50 MOVE                             R14 R6
       51 MOVE                             R15 R8
       52 SETLIST                          R11 R12 4 [1]
       54 CALL                             R9 2 1
       55 GETUPVAL                         R10 8
       56 MOVE                             R11 R7
       57 LOADK                            R12 K13 ["LearnMore"]
       58 DUPTABLE                         R13 K18 [{["linkStart"] = "\x<LS>\x", ["linkEnd"] = "\x<LE>\x"}]
       59 CALL                             R11 2 -1
       60 CALL                             R10 -1 1
       61 GETUPVAL                         R11 6
       62 GETTABLEKS                       R11 R11 K19 ["useCallback"]
       64 DUPCLOSURE                       R12 K20 [PROTO_12]
       65 CAPTURE                          UPVAL U3
       66 CAPTURE                          UPVAL U9
       67 NEWTABLE                         R13 0 0
       69 CALL                             R11 2 1
       70 LOADK                            R14 K6 ["Studio"]
       71 LOADK                            R15 K7 ["Assistant"]
       72 LOADK                            R16 K8 ["McpSetup"]
       73 LOADK                            R17 K21 ["Copied"]
       74 LOADNIL                          R18
       75 NAMECALL                         R12 R1 K10 ["getExternalText"]
       77 CALL                             R12 6 1
       78 GETUPVAL                         R13 10
       79 GETUPVAL                         R14 11
       80 DUPTABLE                         R15 K26 [{["LayoutOrder"], ["testId"], ["tag"] = "col gap-small size-full-0 auto-y padding-x-large padding-y-xsmall radius-medium bg-surface-100"}]
       81 GETTABLEKS                       R16 R0 K22 ["LayoutOrder"]
       83 SETTABLEKS                       R16 R15 K22 ["LayoutOrder"]
       85 GETUPVAL                         R16 12
       86 GETTABLEKS                       R16 R16 K27 ["Card"]
       88 SETTABLEKS                       R16 R15 K23 ["testId"]
       90 DUPTABLE                         R16 K33 [{"Disclaimer", "TitleGroup", "DataAccess", "QuickConnect", "Instructions", "LearnMore"}]
       91 GETUPVAL                         R17 10
       92 GETUPVAL                         R18 11
       93 DUPTABLE                         R19 K35 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-xsmall stroke-standard stroke-muted radius-small", ["LayoutOrder"]}]
       94 MOVE                             R20 R3
       95 CALL                             R20 0 1
       96 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
       98 DUPTABLE                         R20 K38 [{"Icon", "Text"}]
       99 GETUPVAL                         R21 10
      100 GETUPVAL                         R22 13
      101 DUPTABLE                         R23 K43 [{["name"], ["style"], ["size"], ["LayoutOrder"] = 1}]
      102 GETUPVAL                         R24 1
      103 GETTABLEKS                       R24 R24 K44 ["Enums"]
      105 GETTABLEKS                       R24 R24 K45 ["IconName"]
      107 GETTABLEKS                       R24 R24 K46 ["CircleI"]
      109 SETTABLEKS                       R24 R23 K39 ["name"]
      111 GETTABLEKS                       R24 R2 K47 ["Color"]
      113 GETTABLEKS                       R24 R24 K48 ["Content"]
      115 GETTABLEKS                       R24 R24 K49 ["Muted"]
      117 SETTABLEKS                       R24 R23 K40 ["style"]
      119 GETUPVAL                         R24 1
      120 GETTABLEKS                       R24 R24 K44 ["Enums"]
      122 GETTABLEKS                       R24 R24 K50 ["IconSize"]
      124 GETTABLEKS                       R24 R24 K51 ["Medium"]
      126 SETTABLEKS                       R24 R23 K41 ["size"]
      128 CALL                             R21 2 1
      129 SETTABLEKS                       R21 R20 K36 ["Icon"]
      131 GETUPVAL                         R21 10
      132 GETUPVAL                         R22 14
      133 DUPTABLE                         R23 K54 [{["tag"] = "shrink auto-xy text-caption-small text-wrap text-align-x-left content-muted", ["Text"], ["LayoutOrder"] = 2}]
      134 LOADK                            R26 K6 ["Studio"]
      135 LOADK                            R27 K7 ["Assistant"]
      136 LOADK                            R28 K8 ["McpSetup"]
      137 LOADK                            R29 K28 ["Disclaimer"]
      138 LOADNIL                          R30
      139 NAMECALL                         R24 R1 K10 ["getExternalText"]
      141 CALL                             R24 6 1
      142 SETTABLEKS                       R24 R23 K37 ["Text"]
      144 CALL                             R21 2 1
      145 SETTABLEKS                       R21 R20 K37 ["Text"]
      147 CALL                             R17 3 1
      148 SETTABLEKS                       R17 R16 K28 ["Disclaimer"]
      150 GETUPVAL                         R17 10
      151 GETUPVAL                         R18 11
      152 DUPTABLE                         R19 K56 [{["tag"] = "col gap-xxsmall size-full-0 auto-y", ["LayoutOrder"]}]
      153 MOVE                             R20 R3
      154 CALL                             R20 0 1
      155 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
      157 DUPTABLE                         R20 K59 [{"TitleRow", "ConnectionIndicator"}]
      158 GETUPVAL                         R21 10
      159 GETUPVAL                         R22 11
      160 DUPTABLE                         R23 K61 [{["tag"] = "row align-y-center size-full-0 auto-y", ["LayoutOrder"] = 1}]
      161 DUPTABLE                         R24 K65 [{"Title", "Spacer", "Toggle"}]
      162 GETUPVAL                         R25 10
      163 GETUPVAL                         R26 14
      164 DUPTABLE                         R27 K67 [{["tag"] = "auto-xy text-title-medium text-align-x-left", ["Text"], ["LayoutOrder"] = 1}]
      165 LOADK                            R30 K6 ["Studio"]
      166 LOADK                            R31 K7 ["Assistant"]
      167 LOADK                            R32 K8 ["McpSetup"]
      168 LOADK                            R33 K62 ["Title"]
      169 LOADNIL                          R34
      170 NAMECALL                         R28 R1 K10 ["getExternalText"]
      172 CALL                             R28 6 1
      173 SETTABLEKS                       R28 R27 K37 ["Text"]
      175 CALL                             R25 2 1
      176 SETTABLEKS                       R25 R24 K62 ["Title"]
      178 GETUPVAL                         R25 10
      179 GETUPVAL                         R26 11
      180 DUPTABLE                         R27 K69 [{["tag"] = "fill", ["LayoutOrder"] = 2}]
      181 CALL                             R25 2 1
      182 SETTABLEKS                       R25 R24 K63 ["Spacer"]
      184 GETUPVAL                         R25 10
      185 GETUPVAL                         R26 15
      186 DUPTABLE                         R27 K76 [{["testId"], ["label"] = "", ["isChecked"], ["isDisabled"], ["onActivated"], ["size"], ["LayoutOrder"] = 3}]
      187 GETUPVAL                         R28 12
      188 GETTABLEKS                       R28 R28 K64 ["Toggle"]
      190 SETTABLEKS                       R28 R27 K23 ["testId"]
      192 GETTABLEKS                       R28 R5 K77 ["isEnabled"]
      194 SETTABLEKS                       R28 R27 K72 ["isChecked"]
      196 GETTABLEKS                       R28 R5 K78 ["isBusy"]
      198 JUMPIF                           R28 ; [+3]
      199 GETTABLEKS                       R29 R5 K79 ["canToggle"]
      201 NOT                              R28 R29
      202 SETTABLEKS                       R28 R27 K73 ["isDisabled"]
      204 GETTABLEKS                       R28 R5 K80 ["setEnabled"]
      206 SETTABLEKS                       R28 R27 K74 ["onActivated"]
      208 GETUPVAL                         R28 16
      209 GETTABLEKS                       R28 R28 K81 ["Small"]
      211 SETTABLEKS                       R28 R27 K41 ["size"]
      213 CALL                             R25 2 1
      214 SETTABLEKS                       R25 R24 K64 ["Toggle"]
      216 CALL                             R21 3 1
      217 SETTABLEKS                       R21 R20 K57 ["TitleRow"]
      219 GETUPVAL                         R21 10
      220 GETUPVAL                         R22 17
      221 DUPTABLE                         R23 K84 [{["server"], ["getText"], ["LayoutOrder"] = 2}]
      222 SETTABLEKS                       R5 R23 K82 ["server"]
      224 SETTABLEKS                       R7 R23 K83 ["getText"]
      226 CALL                             R21 2 1
      227 SETTABLEKS                       R21 R20 K58 ["ConnectionIndicator"]
      229 CALL                             R17 3 1
      230 SETTABLEKS                       R17 R16 K29 ["TitleGroup"]
      232 GETTABLEKS                       R18 R5 K5 ["setupInstructions"]
      234 JUMPIFNOT                        R18 ; [+119]
      235 GETTABLEKS                       R18 R5 K85 ["dataAccess"]
      237 GETTABLEKS                       R18 R18 K79 ["canToggle"]
      239 JUMPIFNOT                        R18 ; [+114]
      240 GETUPVAL                         R17 10
      241 GETUPVAL                         R18 18
      242 GETTABLEKS                       R18 R18 K86 ["Root"]
      244 DUPTABLE                         R19 K87 [{"size", "testId", "LayoutOrder"}]
      245 GETUPVAL                         R20 16
      246 GETTABLEKS                       R20 R20 K81 ["Small"]
      248 SETTABLEKS                       R20 R19 K41 ["size"]
      250 GETUPVAL                         R20 12
      251 GETTABLEKS                       R20 R20 K30 ["DataAccess"]
      253 SETTABLEKS                       R20 R19 K23 ["testId"]
      255 MOVE                             R20 R3
      256 CALL                             R20 0 1
      257 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
      259 DUPTABLE                         R20 K89 [{"Item"}]
      260 GETUPVAL                         R21 10
      261 GETUPVAL                         R22 18
      262 GETTABLEKS                       R22 R22 K88 ["Item"]
      264 DUPTABLE                         R23 K97 [{["id"] = "prompt_sharing", ["text"], ["isExpanded"] = True, ["hasDivider"] = False}]
      265 LOADK                            R26 K6 ["Studio"]
      266 LOADK                            R27 K7 ["Assistant"]
      267 LOADK                            R28 K8 ["McpSetup"]
      268 LOADK                            R29 K98 ["DataSharingTitle"]
      269 LOADNIL                          R30
      270 NAMECALL                         R24 R1 K10 ["getExternalText"]
      272 CALL                             R24 6 1
      273 SETTABLEKS                       R24 R23 K92 ["text"]
      275 DUPTABLE                         R24 K100 [{"Row"}]
      276 GETUPVAL                         R25 10
      277 GETUPVAL                         R26 11
      278 DUPTABLE                         R27 K102 [{["tag"] = "row align-y-center gap-medium size-full-0 auto-y"}]
      279 DUPTABLE                         R28 K104 [{"Description", "Toggle"}]
      280 GETUPVAL                         R29 10
      281 GETUPVAL                         R30 14
      282 DUPTABLE                         R31 K106 [{["tag"] = "shrink grow auto-xy text-body-small text-wrap text-align-x-left", ["Text"], ["LayoutOrder"] = 1}]
      283 LOADK                            R34 K6 ["Studio"]
      284 LOADK                            R35 K7 ["Assistant"]
      285 LOADK                            R36 K8 ["McpSetup"]
      286 LOADK                            R37 K107 ["DataSharingDescription"]
      287 LOADNIL                          R38
      288 NAMECALL                         R32 R1 K10 ["getExternalText"]
      290 CALL                             R32 6 1
      291 SETTABLEKS                       R32 R31 K37 ["Text"]
      293 CALL                             R29 2 1
      294 SETTABLEKS                       R29 R28 K103 ["Description"]
      296 GETUPVAL                         R29 10
      297 GETUPVAL                         R30 15
      298 DUPTABLE                         R31 K108 [{["testId"], ["label"] = "", ["isChecked"], ["isDisabled"], ["onActivated"], ["size"], ["LayoutOrder"] = 2}]
      299 GETUPVAL                         R32 12
      300 GETTABLEKS                       R32 R32 K109 ["DataAccessToggle"]
      302 SETTABLEKS                       R32 R31 K23 ["testId"]
      304 GETTABLEKS                       R32 R5 K85 ["dataAccess"]
      306 GETTABLEKS                       R32 R32 K77 ["isEnabled"]
      308 JUMPIFNOT                        R32 ; [+2]
      309 GETTABLEKS                       R32 R5 K77 ["isEnabled"]
      311 SETTABLEKS                       R32 R31 K72 ["isChecked"]
      313 GETTABLEKS                       R32 R5 K78 ["isBusy"]
      315 JUMPIF                           R32 ; [+14]
      316 GETTABLEKS                       R33 R5 K77 ["isEnabled"]
      318 NOT                              R32 R33
      319 JUMPIF                           R32 ; [+10]
      320 GETTABLEKS                       R32 R5 K85 ["dataAccess"]
      322 GETTABLEKS                       R32 R32 K78 ["isBusy"]
      324 JUMPIF                           R32 ; [+5]
      325 GETTABLEKS                       R33 R5 K85 ["dataAccess"]
      327 GETTABLEKS                       R33 R33 K79 ["canToggle"]
      329 NOT                              R32 R33
      330 SETTABLEKS                       R32 R31 K73 ["isDisabled"]
      332 GETTABLEKS                       R32 R5 K85 ["dataAccess"]
      334 GETTABLEKS                       R32 R32 K80 ["setEnabled"]
      336 SETTABLEKS                       R32 R31 K74 ["onActivated"]
      338 GETUPVAL                         R32 16
      339 GETTABLEKS                       R32 R32 K81 ["Small"]
      341 SETTABLEKS                       R32 R31 K41 ["size"]
      343 CALL                             R29 2 1
      344 SETTABLEKS                       R29 R28 K64 ["Toggle"]
      346 CALL                             R25 3 1
      347 SETTABLEKS                       R25 R24 K99 ["Row"]
      349 CALL                             R21 3 1
      350 SETTABLEKS                       R21 R20 K88 ["Item"]
      352 CALL                             R17 3 1
      353 JUMP                             ; [+1]
      354 LOADNIL                          R17
      355 SETTABLEKS                       R17 R16 K30 ["DataAccess"]
      357 GETTABLEKS                       R18 R5 K5 ["setupInstructions"]
      359 JUMPIFNOT                        R18 ; [+24]
      360 JUMPIFNOT                        R4 ; [+23]
      361 GETUPVAL                         R17 10
      362 GETUPVAL                         R18 19
      363 DUPTABLE                         R19 K112 [{"application", "isDisabled", "mcpServerInfo", "LayoutOrder"}]
      364 SETTABLEKS                       R4 R19 K110 ["application"]
      366 GETTABLEKS                       R20 R5 K78 ["isBusy"]
      368 JUMPIF                           R20 ; [+3]
      369 GETTABLEKS                       R21 R5 K77 ["isEnabled"]
      371 NOT                              R20 R21
      372 SETTABLEKS                       R20 R19 K73 ["isDisabled"]
      374 GETTABLEKS                       R20 R5 K5 ["setupInstructions"]
      376 SETTABLEKS                       R20 R19 K111 ["mcpServerInfo"]
      378 MOVE                             R20 R3
      379 CALL                             R20 0 1
      380 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
      382 CALL                             R17 2 1
      383 JUMP                             ; [+1]
      384 LOADNIL                          R17
      385 SETTABLEKS                       R17 R16 K31 ["QuickConnect"]
      387 GETUPVAL                         R17 10
      388 GETUPVAL                         R18 18
      389 GETTABLEKS                       R18 R18 K86 ["Root"]
      391 DUPTABLE                         R19 K87 [{"size", "testId", "LayoutOrder"}]
      392 GETUPVAL                         R20 16
      393 GETTABLEKS                       R20 R20 K81 ["Small"]
      395 SETTABLEKS                       R20 R19 K41 ["size"]
      397 GETUPVAL                         R20 12
      398 GETTABLEKS                       R20 R20 K32 ["Instructions"]
      400 SETTABLEKS                       R20 R19 K23 ["testId"]
      402 MOVE                             R20 R3
      403 CALL                             R20 0 1
      404 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
      406 DUPTABLE                         R20 K89 [{"Item"}]
      407 GETUPVAL                         R21 10
      408 GETUPVAL                         R22 18
      409 GETTABLEKS                       R22 R22 K88 ["Item"]
      411 DUPTABLE                         R23 K114 [{["id"] = "studio_mcp_instructions", ["text"], ["hasDivider"] = False}]
      412 LOADK                            R26 K6 ["Studio"]
      413 LOADK                            R27 K7 ["Assistant"]
      414 LOADK                            R28 K8 ["McpSetup"]
      415 LOADK                            R29 K115 ["InstructionsHeader"]
      416 LOADNIL                          R30
      417 NAMECALL                         R24 R1 K10 ["getExternalText"]
      419 CALL                             R24 6 1
      420 SETTABLEKS                       R24 R23 K92 ["text"]
      422 DUPTABLE                         R24 K116 [{"Content"}]
      423 GETUPVAL                         R25 10
      424 GETUPVAL                         R26 11
      425 DUPTABLE                         R27 K118 [{["tag"] = "col gap-small size-full-0 auto-y"}]
      426 DUPTABLE                         R28 K122 [{"Instruction", "JsonConfigBlock", "StartupCommandBlock"}]
      427 GETUPVAL                         R29 10
      428 GETUPVAL                         R30 14
      429 DUPTABLE                         R31 K124 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left", ["Text"], ["LayoutOrder"] = 1}]
      430 LOADK                            R34 K6 ["Studio"]
      431 LOADK                            R35 K7 ["Assistant"]
      432 LOADK                            R36 K8 ["McpSetup"]
      433 LOADK                            R37 K125 ["InstructionsBody"]
      434 LOADNIL                          R38
      435 NAMECALL                         R32 R1 K10 ["getExternalText"]
      437 CALL                             R32 6 1
      438 SETTABLEKS                       R32 R31 K37 ["Text"]
      440 CALL                             R29 2 1
      441 SETTABLEKS                       R29 R28 K119 ["Instruction"]
      443 GETUPVAL                         R29 10
      444 GETUPVAL                         R30 20
      445 DUPTABLE                         R31 K130 [{["label"], ["labelTestId"], ["data"], ["copiedText"], ["copyButtonTestId"], ["LayoutOrder"] = 2}]
      446 LOADK                            R34 K6 ["Studio"]
      447 LOADK                            R35 K7 ["Assistant"]
      448 LOADK                            R36 K8 ["McpSetup"]
      449 LOADK                            R37 K131 ["JsonConfigLabel"]
      450 LOADNIL                          R38
      451 NAMECALL                         R32 R1 K10 ["getExternalText"]
      453 CALL                             R32 6 1
      454 SETTABLEKS                       R32 R31 K70 ["label"]
      456 GETUPVAL                         R32 12
      457 GETTABLEKS                       R32 R32 K131 ["JsonConfigLabel"]
      459 SETTABLEKS                       R32 R31 K126 ["labelTestId"]
      461 GETTABLEKS                       R32 R9 K132 ["json"]
      463 SETTABLEKS                       R32 R31 K127 ["data"]
      465 SETTABLEKS                       R12 R31 K128 ["copiedText"]
      467 GETUPVAL                         R32 12
      468 GETTABLEKS                       R32 R32 K133 ["JsonConfigCopy"]
      470 SETTABLEKS                       R32 R31 K129 ["copyButtonTestId"]
      472 CALL                             R29 2 1
      473 SETTABLEKS                       R29 R28 K120 ["JsonConfigBlock"]
      475 GETUPVAL                         R29 10
      476 GETUPVAL                         R30 20
      477 DUPTABLE                         R31 K134 [{["label"], ["labelTestId"], ["data"], ["copiedText"], ["copyButtonTestId"], ["LayoutOrder"] = 3}]
      478 LOADK                            R34 K6 ["Studio"]
      479 LOADK                            R35 K7 ["Assistant"]
      480 LOADK                            R36 K8 ["McpSetup"]
      481 LOADK                            R37 K135 ["StartupCommandLabel"]
      482 LOADNIL                          R38
      483 NAMECALL                         R32 R1 K10 ["getExternalText"]
      485 CALL                             R32 6 1
      486 SETTABLEKS                       R32 R31 K70 ["label"]
      488 GETUPVAL                         R32 12
      489 GETTABLEKS                       R32 R32 K135 ["StartupCommandLabel"]
      491 SETTABLEKS                       R32 R31 K126 ["labelTestId"]
      493 GETTABLEKS                       R32 R9 K136 ["startup"]
      495 SETTABLEKS                       R32 R31 K127 ["data"]
      497 SETTABLEKS                       R12 R31 K128 ["copiedText"]
      499 GETUPVAL                         R32 12
      500 GETTABLEKS                       R32 R32 K137 ["StartupCommandCopy"]
      502 SETTABLEKS                       R32 R31 K129 ["copyButtonTestId"]
      504 CALL                             R29 2 1
      505 SETTABLEKS                       R29 R28 K121 ["StartupCommandBlock"]
      507 CALL                             R25 3 1
      508 SETTABLEKS                       R25 R24 K48 ["Content"]
      510 CALL                             R21 3 1
      511 SETTABLEKS                       R21 R20 K88 ["Item"]
      513 CALL                             R17 3 1
      514 SETTABLEKS                       R17 R16 K32 ["Instructions"]
      516 GETUPVAL                         R17 10
      517 GETUPVAL                         R18 11
      518 DUPTABLE                         R19 K139 [{["tag"] = "row align-y-center size-full-0 auto-y padding-xsmall", ["LayoutOrder"]}]
      519 MOVE                             R20 R3
      520 CALL                             R20 0 1
      521 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
      523 DUPTABLE                         R20 K143 [{"Before", "Link", "After"}]
      524 GETTABLEKS                       R23 R10 K144 ["before"]
      526 LENGTH                           R22 R23
      527 LOADN                            R23 0
      528 JUMPIFNOTLT                      R23 R22 ; [+10]
      530 GETUPVAL                         R21 10
      531 GETUPVAL                         R22 14
      532 DUPTABLE                         R23 K146 [{["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-default", ["Text"], ["LayoutOrder"] = 1}]
      533 GETTABLEKS                       R24 R10 K144 ["before"]
      535 SETTABLEKS                       R24 R23 K37 ["Text"]
      537 CALL                             R21 2 1
      538 JUMP                             ; [+1]
      539 LOADNIL                          R21
      540 SETTABLEKS                       R21 R20 K140 ["Before"]
      542 GETTABLEKS                       R23 R10 K147 ["link"]
      544 LENGTH                           R22 R23
      545 LOADN                            R23 0
      546 JUMPIFNOTLT                      R23 R22 ; [+17]
      548 GETUPVAL                         R21 10
      549 GETUPVAL                         R22 14
      550 DUPTABLE                         R23 K149 [{["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-link", ["Text"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      551 GETTABLEKS                       R24 R10 K147 ["link"]
      553 SETTABLEKS                       R24 R23 K37 ["Text"]
      555 SETTABLEKS                       R11 R23 K74 ["onActivated"]
      557 GETUPVAL                         R24 12
      558 GETTABLEKS                       R24 R24 K150 ["LearnMoreLink"]
      560 SETTABLEKS                       R24 R23 K23 ["testId"]
      562 CALL                             R21 2 1
      563 JUMP                             ; [+1]
      564 LOADNIL                          R21
      565 SETTABLEKS                       R21 R20 K141 ["Link"]
      567 GETTABLEKS                       R23 R10 K151 ["after"]
      569 LENGTH                           R22 R23
      570 LOADN                            R23 0
      571 JUMPIFNOTLT                      R23 R22 ; [+10]
      573 GETUPVAL                         R21 10
      574 GETUPVAL                         R22 14
      575 DUPTABLE                         R23 K152 [{["tag"] = "auto-xy text-body-small text-wrap text-align-x-left content-default", ["Text"], ["LayoutOrder"] = 3}]
      576 GETTABLEKS                       R24 R10 K151 ["after"]
      578 SETTABLEKS                       R24 R23 K37 ["Text"]
      580 CALL                             R21 2 1
      581 JUMP                             ; [+1]
      582 LOADNIL                          R21
      583 SETTABLEKS                       R21 R20 K142 ["After"]
      585 CALL                             R17 3 1
      586 SETTABLEKS                       R17 R16 K13 ["LearnMore"]
      588 CALL                             R13 3 -1
      589 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       30 GETTABLEKS                       R4 R4 K11 ["Localization"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K13 ["Util"]
       38 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K12 ["Src"]
       45 GETTABLEKS                       R7 R7 K13 ["Util"]
       47 GETTABLEKS                       R7 R7 K15 ["Services"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K12 ["Src"]
       54 GETTABLEKS                       R8 R8 K16 ["Hooks"]
       56 GETTABLEKS                       R8 R8 K17 ["useMcpServer"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K5 [require]
       61 GETTABLEKS                       R9 R0 K12 ["Src"]
       63 GETTABLEKS                       R9 R9 K18 ["SharedFlags"]
       65 GETTABLEKS                       R9 R9 K19 ["getFStringMCPDocsUrl"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K5 [require]
       70 GETIMPORT                        R10 K1 [script]
       72 GETTABLEKS                       R10 R10 K20 ["CopyableCodeBlock"]
       74 CALL                             R9 1 1
       75 GETIMPORT                        R10 K5 [require]
       77 GETIMPORT                        R11 K1 [script]
       79 GETTABLEKS                       R11 R11 K21 ["QuickConnectSection"]
       81 CALL                             R10 1 1
       82 GETIMPORT                        R11 K5 [require]
       84 GETIMPORT                        R12 K1 [script]
       86 GETTABLEKS                       R12 R12 K22 ["TestIds"]
       88 CALL                             R11 1 1
       89 GETTABLEKS                       R12 R5 K23 ["Accordion"]
       91 GETTABLEKS                       R13 R5 K24 ["Icon"]
       93 GETTABLEKS                       R14 R5 K25 ["StatusIndicator"]
       95 GETTABLEKS                       R15 R5 K26 ["Text"]
       97 GETTABLEKS                       R16 R5 K27 ["Toggle"]
       99 GETTABLEKS                       R17 R5 K28 ["View"]
      101 GETTABLEKS                       R18 R5 K29 ["Enums"]
      103 GETTABLEKS                       R18 R18 K30 ["InputSize"]
      105 GETTABLEKS                       R19 R5 K29 ["Enums"]
      107 GETTABLEKS                       R19 R19 K31 ["StatusIndicatorVariant"]
      109 GETTABLEKS                       R20 R2 K32 ["createNextOrder"]
      111 GETTABLEKS                       R21 R1 K33 ["createElement"]
      113 DUPCLOSURE                       R22 K34 [PROTO_0]
      114 DUPCLOSURE                       R23 K35 [PROTO_1]
      115 DUPCLOSURE                       R24 K36 [PROTO_2]
      116 DUPCLOSURE                       R25 K37 [PROTO_3]
      117 CAPTURE                          VAL R23
      118 DUPCLOSURE                       R26 K38 [PROTO_8]
      119 CAPTURE                          VAL R1
      120 DUPCLOSURE                       R27 K39 [PROTO_9]
      121 CAPTURE                          VAL R21
      122 CAPTURE                          VAL R17
      123 CAPTURE                          VAL R11
      124 CAPTURE                          VAL R14
      125 CAPTURE                          VAL R19
      126 CAPTURE                          VAL R15
      127 DUPCLOSURE                       R28 K40 [PROTO_13]
      128 CAPTURE                          VAL R4
      129 CAPTURE                          VAL R5
      130 CAPTURE                          VAL R20
      131 CAPTURE                          VAL R6
      132 CAPTURE                          VAL R7
      133 CAPTURE                          VAL R26
      134 CAPTURE                          VAL R1
      135 CAPTURE                          VAL R25
      136 CAPTURE                          VAL R22
      137 CAPTURE                          VAL R8
      138 CAPTURE                          VAL R21
      139 CAPTURE                          VAL R17
      140 CAPTURE                          VAL R11
      141 CAPTURE                          VAL R13
      142 CAPTURE                          VAL R15
      143 CAPTURE                          VAL R16
      144 CAPTURE                          VAL R18
      145 CAPTURE                          VAL R27
      146 CAPTURE                          VAL R12
      147 CAPTURE                          VAL R10
      148 CAPTURE                          VAL R9
      149 RETURN                           R28 1
