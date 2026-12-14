PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K8 [{"text", "icon", "size", "variant", "isDisabled", "onActivated", "testId", "LayoutOrder"}]
        3 GETTABLEKS                       R4 R0 K0 ["text"]
        5 SETTABLEKS                       R4 R3 K0 ["text"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K9 ["PlusSmall"]
       10 SETTABLEKS                       R4 R3 K1 ["icon"]
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K10 ["Small"]
       15 SETTABLEKS                       R4 R3 K2 ["size"]
       17 GETUPVAL                         R4 4
       18 GETTABLEKS                       R4 R4 K11 ["Standard"]
       20 SETTABLEKS                       R4 R3 K3 ["variant"]
       22 GETTABLEKS                       R4 R0 K4 ["isDisabled"]
       24 SETTABLEKS                       R4 R3 K4 ["isDisabled"]
       26 GETTABLEKS                       R4 R0 K5 ["onActivated"]
       28 SETTABLEKS                       R4 R3 K5 ["onActivated"]
       30 GETTABLEKS                       R4 R0 K6 ["testId"]
       32 SETTABLEKS                       R4 R3 K6 ["testId"]
       34 GETTABLEKS                       R4 R0 K7 ["LayoutOrder"]
       36 SETTABLEKS                       R4 R3 K7 ["LayoutOrder"]
       38 CALL                             R1 2 -1
       39 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["remove"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["add"]
        3 LOADK                            R1 K1 ["directory"]
        4 GETUPVAL                         R2 1
        5 LOADK                            R3 K2 ["LocalFolderDirectoryPromptReason"]
        6 CALL                             R2 1 -1
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["add"]
        3 LOADK                            R1 K1 ["files"]
        4 GETUPVAL                         R2 1
        5 LOADK                            R3 K2 ["LocalFolderFilesPromptReason"]
        6 CALL                             R2 1 -1
        7 CALL                             R0 -1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["fileAccess"]
        2 GETTABLEKS                       R2 R0 K1 ["getText"]
        4 LOADNIL                          R3
        5 GETTABLEKS                       R4 R1 K2 ["status"]
        7 JUMPIFNOTEQKS                    R4 K3 ["loading"] ; [+17]
        9 GETUPVAL                         R4 0
       10 GETUPVAL                         R5 1
       11 DUPTABLE                         R6 K10 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["testId"], ["LayoutOrder"] = 1}]
       12 MOVE                             R7 R2
       13 LOADK                            R8 K11 ["LocalFolderLoading"]
       14 CALL                             R7 1 1
       15 SETTABLEKS                       R7 R6 K6 ["Text"]
       17 GETUPVAL                         R7 2
       18 GETTABLEKS                       R7 R7 K11 ["LocalFolderLoading"]
       20 SETTABLEKS                       R7 R6 K7 ["testId"]
       22 CALL                             R4 2 1
       23 MOVE                             R3 R4
       24 JUMP                             ; [+165]
       25 GETTABLEKS                       R4 R1 K2 ["status"]
       27 JUMPIFNOTEQKS                    R4 K12 ["loadFailed"] ; [+54]
       29 GETUPVAL                         R4 0
       30 GETUPVAL                         R5 3
       31 DUPTABLE                         R6 K14 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"] = 1}]
       32 GETUPVAL                         R7 2
       33 GETTABLEKS                       R7 R7 K15 ["LocalFolderLoadFailed"]
       35 SETTABLEKS                       R7 R6 K7 ["testId"]
       37 DUPTABLE                         R7 K18 [{"Message", "Retry"}]
       38 GETUPVAL                         R8 0
       39 GETUPVAL                         R9 1
       40 DUPTABLE                         R10 K20 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["Text"], ["LayoutOrder"] = 1}]
       41 MOVE                             R11 R2
       42 LOADK                            R12 K15 ["LocalFolderLoadFailed"]
       43 CALL                             R11 1 1
       44 SETTABLEKS                       R11 R10 K6 ["Text"]
       46 CALL                             R8 2 1
       47 SETTABLEKS                       R8 R7 K16 ["Message"]
       49 GETUPVAL                         R8 0
       50 GETUPVAL                         R9 4
       51 DUPTABLE                         R10 K26 [{["text"], ["size"], ["variant"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
       52 MOVE                             R11 R2
       53 LOADK                            R12 K17 ["Retry"]
       54 CALL                             R11 1 1
       55 SETTABLEKS                       R11 R10 K21 ["text"]
       57 GETUPVAL                         R11 5
       58 GETTABLEKS                       R11 R11 K27 ["Small"]
       60 SETTABLEKS                       R11 R10 K22 ["size"]
       62 GETUPVAL                         R11 6
       63 GETTABLEKS                       R11 R11 K28 ["Standard"]
       65 SETTABLEKS                       R11 R10 K23 ["variant"]
       67 GETTABLEKS                       R11 R1 K29 ["retry"]
       69 SETTABLEKS                       R11 R10 K24 ["onActivated"]
       71 GETUPVAL                         R11 2
       72 GETTABLEKS                       R11 R11 K30 ["LocalFolderRetry"]
       74 SETTABLEKS                       R11 R10 K7 ["testId"]
       76 CALL                             R8 2 1
       77 SETTABLEKS                       R8 R7 K17 ["Retry"]
       79 CALL                             R4 3 1
       80 MOVE                             R3 R4
       81 JUMP                             ; [+108]
       82 GETTABLEKS                       R5 R1 K31 ["grants"]
       84 LENGTH                           R4 R5
       85 JUMPIFNOTEQKN                    R4 K32 [0] ; [+17]
       87 GETUPVAL                         R4 0
       88 GETUPVAL                         R5 1
       89 DUPTABLE                         R6 K10 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"], ["testId"], ["LayoutOrder"] = 1}]
       90 MOVE                             R7 R2
       91 LOADK                            R8 K33 ["LocalFolderEmpty"]
       92 CALL                             R7 1 1
       93 SETTABLEKS                       R7 R6 K6 ["Text"]
       95 GETUPVAL                         R7 2
       96 GETTABLEKS                       R7 R7 K33 ["LocalFolderEmpty"]
       98 SETTABLEKS                       R7 R6 K7 ["testId"]
      100 CALL                             R4 2 1
      101 MOVE                             R3 R4
      102 JUMP                             ; [+87]
      103 NEWTABLE                         R4 0 0
      105 GETTABLEKS                       R5 R1 K31 ["grants"]
      107 LOADNIL                          R6
      108 LOADNIL                          R7
      109 FORGPREP                         R5
      110 GETTABLEKS                       R10 R9 K34 ["Path"]
      112 GETUPVAL                         R11 0
      113 GETUPVAL                         R12 7
      114 DUPTABLE                         R13 K39 [{["text"], ["trailing"], ["onActivated"], ["isChecked"] = False, ["isDisabled"], ["variant"], ["size"], ["testId"], ["LayoutOrder"]}]
      115 GETTABLEKS                       R14 R9 K40 ["RealPath"]
      117 SETTABLEKS                       R14 R13 K21 ["text"]
      119 DUPTABLE                         R14 K42 [{"iconName", "onActivated"}]
      120 GETUPVAL                         R15 8
      121 GETTABLEKS                       R15 R15 K43 ["X"]
      123 SETTABLEKS                       R15 R14 K41 ["iconName"]
      125 NEWCLOSURE                       R15 P0
      126 CAPTURE                          VAL R1
      127 CAPTURE                          VAL R9
      128 SETTABLEKS                       R15 R14 K24 ["onActivated"]
      130 SETTABLEKS                       R14 R13 K35 ["trailing"]
      132 DUPCLOSURE                       R14 K44 [PROTO_2]
      133 SETTABLEKS                       R14 R13 K24 ["onActivated"]
      135 GETTABLEKS                       R16 R1 K45 ["removingPaths"]
      137 GETTABLEKS                       R17 R9 K34 ["Path"]
      139 GETTABLE                         R15 R16 R17
      140 JUMPIFEQKB                       R15 TRUE ; [+2]
      142 LOADB                            R14 0 +1
      143 LOADB                            R14 1
      144 SETTABLEKS                       R14 R13 K38 ["isDisabled"]
      146 GETUPVAL                         R14 9
      147 GETTABLEKS                       R14 R14 K28 ["Standard"]
      149 SETTABLEKS                       R14 R13 K23 ["variant"]
      151 GETUPVAL                         R14 10
      152 GETTABLEKS                       R14 R14 K27 ["Small"]
      154 SETTABLEKS                       R14 R13 K22 ["size"]
      156 GETUPVAL                         R14 2
      157 GETTABLEKS                       R14 R14 K46 ["LocalFolderGrant"]
      159 GETTABLEKS                       R15 R9 K34 ["Path"]
      161 CALL                             R14 1 1
      162 SETTABLEKS                       R14 R13 K7 ["testId"]
      164 SETTABLEKS                       R8 R13 K8 ["LayoutOrder"]
      166 CALL                             R11 2 1
      167 SETTABLE                         R11 R4 R10
      168 FORGLOOP                         R5 2 ; [-59]
      170 GETUPVAL                         R5 0
      171 GETUPVAL                         R6 3
      172 DUPTABLE                         R7 K49 [{["tag"] = "size-full-0 auto-xy", ["layout"], ["LayoutOrder"] = 1}]
      173 DUPTABLE                         R8 K54 [{["FillDirection"], ["Padding"], ["Wraps"] = True}]
      174 GETIMPORT                        R9 K57 [Enum.FillDirection.Horizontal]
      176 SETTABLEKS                       R9 R8 K50 ["FillDirection"]
      178 GETIMPORT                        R9 K60 [UDim.new]
      180 LOADN                            R10 0
      181 LOADN                            R11 8
      182 CALL                             R9 2 1
      183 SETTABLEKS                       R9 R8 K51 ["Padding"]
      185 SETTABLEKS                       R8 R7 K48 ["layout"]
      187 MOVE                             R8 R4
      188 CALL                             R5 3 1
      189 MOVE                             R3 R5
      190 GETUPVAL                         R4 0
      191 GETUPVAL                         R5 3
      192 DUPTABLE                         R6 K61 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"], ["LayoutOrder"]}]
      193 GETUPVAL                         R7 2
      194 GETTABLEKS                       R7 R7 K62 ["LocalFolder"]
      196 SETTABLEKS                       R7 R6 K7 ["testId"]
      198 GETTABLEKS                       R7 R0 K8 ["LayoutOrder"]
      200 SETTABLEKS                       R7 R6 K8 ["LayoutOrder"]
      202 DUPTABLE                         R7 K65 [{"Body", "Message", "AddButtons"}]
      203 SETTABLEKS                       R3 R7 K63 ["Body"]
      205 GETTABLEKS                       R9 R1 K66 ["message"]
      207 JUMPIFNOT                        R9 ; [+16]
      208 GETUPVAL                         R8 0
      209 GETUPVAL                         R9 1
      210 DUPTABLE                         R10 K67 [{["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["Text"], ["testId"], ["LayoutOrder"] = 2}]
      211 MOVE                             R11 R2
      212 GETTABLEKS                       R12 R1 K66 ["message"]
      214 CALL                             R11 1 1
      215 SETTABLEKS                       R11 R10 K6 ["Text"]
      217 GETUPVAL                         R11 2
      218 GETTABLEKS                       R11 R11 K68 ["LocalFolderMessage"]
      220 SETTABLEKS                       R11 R10 K7 ["testId"]
      222 CALL                             R8 2 1
      223 JUMP                             ; [+1]
      224 LOADNIL                          R8
      225 SETTABLEKS                       R8 R7 K16 ["Message"]
      227 GETTABLEKS                       R9 R0 K69 ["canAdd"]
      229 JUMPIFNOT                        R9 ; [+54]
      230 GETUPVAL                         R8 0
      231 GETUPVAL                         R9 3
      232 DUPTABLE                         R10 K72 [{["tag"] = "row gap-small auto-xy", ["LayoutOrder"] = 3}]
      233 DUPTABLE                         R11 K75 [{"AddDirectory", "AddFiles"}]
      234 GETUPVAL                         R12 11
      235 DUPTABLE                         R13 K76 [{["text"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 1}]
      236 MOVE                             R14 R2
      237 LOADK                            R15 K77 ["LocalFolderAddDirectory"]
      238 CALL                             R14 1 1
      239 SETTABLEKS                       R14 R13 K21 ["text"]
      241 GETTABLEKS                       R14 R1 K78 ["isPrompting"]
      243 SETTABLEKS                       R14 R13 K38 ["isDisabled"]
      245 NEWCLOSURE                       R14 P2
      246 CAPTURE                          VAL R1
      247 CAPTURE                          VAL R2
      248 SETTABLEKS                       R14 R13 K24 ["onActivated"]
      250 GETUPVAL                         R14 2
      251 GETTABLEKS                       R14 R14 K77 ["LocalFolderAddDirectory"]
      253 SETTABLEKS                       R14 R13 K7 ["testId"]
      255 CALL                             R12 1 1
      256 SETTABLEKS                       R12 R11 K73 ["AddDirectory"]
      258 GETUPVAL                         R12 11
      259 DUPTABLE                         R13 K79 [{["text"], ["isDisabled"], ["onActivated"], ["testId"], ["LayoutOrder"] = 2}]
      260 MOVE                             R14 R2
      261 LOADK                            R15 K80 ["LocalFolderAddFiles"]
      262 CALL                             R14 1 1
      263 SETTABLEKS                       R14 R13 K21 ["text"]
      265 GETTABLEKS                       R14 R1 K78 ["isPrompting"]
      267 SETTABLEKS                       R14 R13 K38 ["isDisabled"]
      269 NEWCLOSURE                       R14 P3
      270 CAPTURE                          VAL R1
      271 CAPTURE                          VAL R2
      272 SETTABLEKS                       R14 R13 K24 ["onActivated"]
      274 GETUPVAL                         R14 2
      275 GETTABLEKS                       R14 R14 K80 ["LocalFolderAddFiles"]
      277 SETTABLEKS                       R14 R13 K7 ["testId"]
      279 CALL                             R12 1 1
      280 SETTABLEKS                       R12 R11 K74 ["AddFiles"]
      282 CALL                             R8 3 1
      283 JUMP                             ; [+1]
      284 LOADNIL                          R8
      285 SETTABLEKS                       R8 R7 K64 ["AddButtons"]
      287 CALL                             R4 3 -1
      288 RETURN                           R4 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Foundation"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Hooks"]
       29 GETTABLEKS                       R4 R4 K12 ["useAgentFileAccess"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K13 ["Parent"]
       38 GETTABLEKS                       R5 R5 K14 ["TestIds"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R5 R2 K15 ["Button"]
       43 GETTABLEKS                       R6 R2 K16 ["Chip"]
       45 GETTABLEKS                       R7 R2 K17 ["Text"]
       47 GETTABLEKS                       R8 R2 K18 ["View"]
       49 GETTABLEKS                       R9 R2 K19 ["Enums"]
       51 GETTABLEKS                       R9 R9 K20 ["ButtonSize"]
       53 GETTABLEKS                       R10 R2 K19 ["Enums"]
       55 GETTABLEKS                       R10 R10 K21 ["ButtonVariant"]
       57 GETTABLEKS                       R11 R2 K19 ["Enums"]
       59 GETTABLEKS                       R11 R11 K22 ["ChipSize"]
       61 GETTABLEKS                       R12 R2 K19 ["Enums"]
       63 GETTABLEKS                       R12 R12 K23 ["ChipVariant"]
       65 GETTABLEKS                       R13 R2 K19 ["Enums"]
       67 GETTABLEKS                       R13 R13 K24 ["IconName"]
       69 GETTABLEKS                       R14 R1 K25 ["createElement"]
       71 DUPCLOSURE                       R15 K26 [PROTO_0]
       72 CAPTURE                          VAL R14
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R13
       75 CAPTURE                          VAL R9
       76 CAPTURE                          VAL R10
       77 DUPCLOSURE                       R16 K27 [PROTO_5]
       78 CAPTURE                          VAL R14
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R10
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R13
       87 CAPTURE                          VAL R12
       88 CAPTURE                          VAL R11
       89 CAPTURE                          VAL R15
       90 RETURN                           R16 1
