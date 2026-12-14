PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useCallback"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 NEWTABLE                         R4 0 1
       11 GETTABLEKS                       R5 R0 K2 ["onResolved"]
       13 SETLIST                          R4 R5 1 [1]
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K1 ["useCallback"]
       19 NEWCLOSURE                       R4 P1
       20 CAPTURE                          VAL R0
       21 NEWTABLE                         R5 0 1
       23 GETTABLEKS                       R6 R0 K2 ["onResolved"]
       25 SETLIST                          R5 R6 1 [1]
       27 CALL                             R3 2 1
       28 GETUPVAL                         R5 2
       29 CALL                             R5 0 1
       30 JUMPIFNOT                        R5 ; [+7]
       31 GETTABLEKS                       R5 R0 K3 ["input"]
       33 GETTABLEKS                       R5 R5 K4 ["isAgent"]
       35 JUMPIFNOT                        R5 ; [+2]
       36 LOADK                            R4 K5 ["Agent"]
       37 JUMP                             ; [+1]
       38 LOADK                            R4 K6 [""]
       39 GETTABLEKS                       R6 R0 K3 ["input"]
       41 GETTABLEKS                       R6 R6 K7 ["canWrite"]
       43 JUMPIFNOT                        R6 ; [+2]
       44 LOADK                            R5 K8 ["ReadWritePrompt"]
       45 JUMP                             ; [+1]
       46 LOADK                            R5 K9 ["ReadPrompt"]
       47 GETUPVAL                         R6 1
       48 GETTABLEKS                       R6 R6 K10 ["createElement"]
       50 GETUPVAL                         R7 3
       51 DUPTABLE                         R8 K19 [{["uri"], ["type"] = "Warning", ["title"], ["width"] = 450, ["primaryAction"], ["secondaryAction"]}]
       52 GETTABLEKS                       R9 R0 K11 ["uri"]
       54 SETTABLEKS                       R9 R8 K11 ["uri"]
       56 LOADK                            R11 K20 ["VirtualFileSystemAccessDialog"]
       57 LOADK                            R12 K21 ["Title"]
       58 NAMECALL                         R9 R1 K22 ["getText"]
       60 CALL                             R9 3 1
       61 SETTABLEKS                       R9 R8 K14 ["title"]
       63 DUPTABLE                         R9 K25 [{"uri", "text", "onActivated"}]
       64 GETUPVAL                         R10 4
       65 GETTABLEKS                       R10 R10 K26 ["child"]
       67 GETTABLEKS                       R11 R0 K11 ["uri"]
       69 LOADK                            R12 K27 ["Allow"]
       70 CALL                             R10 2 1
       71 SETTABLEKS                       R10 R9 K11 ["uri"]
       73 LOADK                            R12 K20 ["VirtualFileSystemAccessDialog"]
       74 LOADK                            R13 K28 ["AllowButton"]
       75 NAMECALL                         R10 R1 K22 ["getText"]
       77 CALL                             R10 3 1
       78 SETTABLEKS                       R10 R9 K23 ["text"]
       80 SETTABLEKS                       R2 R9 K24 ["onActivated"]
       82 SETTABLEKS                       R9 R8 K17 ["primaryAction"]
       84 DUPTABLE                         R9 K25 [{"uri", "text", "onActivated"}]
       85 GETUPVAL                         R10 4
       86 GETTABLEKS                       R10 R10 K26 ["child"]
       88 GETTABLEKS                       R11 R0 K11 ["uri"]
       90 LOADK                            R12 K29 ["Deny"]
       91 CALL                             R10 2 1
       92 SETTABLEKS                       R10 R9 K11 ["uri"]
       94 LOADK                            R12 K20 ["VirtualFileSystemAccessDialog"]
       95 LOADK                            R13 K30 ["DenyButton"]
       96 NAMECALL                         R10 R1 K22 ["getText"]
       98 CALL                             R10 3 1
       99 SETTABLEKS                       R10 R9 K23 ["text"]
      101 SETTABLEKS                       R3 R9 K24 ["onActivated"]
      103 SETTABLEKS                       R9 R8 K18 ["secondaryAction"]
      105 DUPTABLE                         R9 K32 [{"Content"}]
      106 GETUPVAL                         R10 1
      107 GETTABLEKS                       R10 R10 K10 ["createElement"]
      109 GETUPVAL                         R11 5
      110 GETTABLEKS                       R11 R11 K33 ["View"]
      112 DUPTABLE                         R12 K36 [{["tag"] = "col gap-large size-full-0 auto-y"}]
      113 DUPTABLE                         R13 K41 [{"Prompt", "Caution", "Reason", "RevocationNotice"}]
      114 GETUPVAL                         R14 1
      115 GETTABLEKS                       R14 R14 K10 ["createElement"]
      117 GETUPVAL                         R15 5
      118 GETTABLEKS                       R15 R15 K42 ["Text"]
      120 DUPTABLE                         R16 K48 [{["LayoutOrder"] = 1, ["tag"] = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left", ["RichText"] = False, ["Text"]}]
      121 LOADK                            R19 K20 ["VirtualFileSystemAccessDialog"]
      122 MOVE                             R21 R4
      123 MOVE                             R22 R5
      124 CONCAT                           R20 R21 R22
      125 DUPTABLE                         R21 K50 [{"pluginName"}]
      126 GETTABLEKS                       R22 R0 K3 ["input"]
      128 GETTABLEKS                       R22 R22 K49 ["pluginName"]
      130 SETTABLEKS                       R22 R21 K49 ["pluginName"]
      132 NAMECALL                         R17 R1 K22 ["getText"]
      134 CALL                             R17 4 1
      135 SETTABLEKS                       R17 R16 K42 ["Text"]
      137 CALL                             R14 2 1
      138 SETTABLEKS                       R14 R13 K37 ["Prompt"]
      140 GETUPVAL                         R14 1
      141 GETTABLEKS                       R14 R14 K10 ["createElement"]
      143 GETUPVAL                         R15 5
      144 GETTABLEKS                       R15 R15 K42 ["Text"]
      146 DUPTABLE                         R16 K53 [{["LayoutOrder"] = 2, ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left", ["Text"]}]
      147 LOADK                            R19 K20 ["VirtualFileSystemAccessDialog"]
      148 MOVE                             R21 R4
      149 LOADK                            R22 K38 ["Caution"]
      150 CONCAT                           R20 R21 R22
      151 NAMECALL                         R17 R1 K22 ["getText"]
      153 CALL                             R17 3 1
      154 SETTABLEKS                       R17 R16 K42 ["Text"]
      156 CALL                             R14 2 1
      157 SETTABLEKS                       R14 R13 K38 ["Caution"]
      159 GETUPVAL                         R14 1
      160 GETTABLEKS                       R14 R14 K10 ["createElement"]
      162 GETUPVAL                         R15 5
      163 GETTABLEKS                       R15 R15 K42 ["Text"]
      165 DUPTABLE                         R16 K55 [{["LayoutOrder"] = 3, ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left", ["RichText"] = False, ["Text"]}]
      166 LOADK                            R19 K20 ["VirtualFileSystemAccessDialog"]
      167 LOADK                            R20 K39 ["Reason"]
      168 DUPTABLE                         R21 K57 [{"pluginName", "reason"}]
      169 GETTABLEKS                       R22 R0 K3 ["input"]
      171 GETTABLEKS                       R22 R22 K49 ["pluginName"]
      173 SETTABLEKS                       R22 R21 K49 ["pluginName"]
      175 GETTABLEKS                       R22 R0 K3 ["input"]
      177 GETTABLEKS                       R22 R22 K56 ["reason"]
      179 SETTABLEKS                       R22 R21 K56 ["reason"]
      181 NAMECALL                         R17 R1 K22 ["getText"]
      183 CALL                             R17 4 1
      184 SETTABLEKS                       R17 R16 K42 ["Text"]
      186 CALL                             R14 2 1
      187 SETTABLEKS                       R14 R13 K39 ["Reason"]
      189 GETUPVAL                         R14 1
      190 GETTABLEKS                       R14 R14 K10 ["createElement"]
      192 GETUPVAL                         R15 5
      193 GETTABLEKS                       R15 R15 K42 ["Text"]
      195 DUPTABLE                         R16 K60 [{["LayoutOrder"] = 4, ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["Text"]}]
      196 LOADK                            R19 K20 ["VirtualFileSystemAccessDialog"]
      197 MOVE                             R21 R4
      198 LOADK                            R22 K40 ["RevocationNotice"]
      199 CONCAT                           R20 R21 R22
      200 NAMECALL                         R17 R1 K22 ["getText"]
      202 CALL                             R17 3 1
      203 SETTABLEKS                       R17 R16 K42 ["Text"]
      205 CALL                             R14 2 1
      206 SETTABLEKS                       R14 R13 K40 ["RevocationNotice"]
      208 CALL                             R10 3 1
      209 SETTABLEKS                       R10 R9 K31 ["Content"]
      211 CALL                             R6 3 -1
      212 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Types"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K11 ["Src"]
       46 GETTABLEKS                       R7 R7 K13 ["Flags"]
       48 GETTABLEKS                       R7 R7 K14 ["getFFlagVirtualFileSystem"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K11 ["Src"]
       55 GETTABLEKS                       R8 R8 K13 ["Flags"]
       57 GETTABLEKS                       R8 R8 K15 ["getFFlagVirtualFileSystemAgentGrants"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R4 K16 ["Components"]
       62 GETTABLEKS                       R8 R8 K2 ["Dialog"]
       64 GETTABLEKS                       R9 R2 K17 ["ContextServices"]
       66 GETTABLEKS                       R9 R9 K18 ["Localization"]
       68 GETTABLEKS                       R10 R4 K19 ["Util"]
       70 GETTABLEKS                       R10 R10 K20 ["StudioUri"]
       72 DUPCLOSURE                       R11 K21 [PROTO_2]
       73 CAPTURE                          VAL R9
       74 CAPTURE                          VAL R3
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R1
       79 MOVE                             R13 R6
       80 CALL                             R13 0 1
       81 JUMPIFNOT                        R13 ; [+18]
       82 GETIMPORT                        R12 K24 [table.freeze]
       84 DUPTABLE                         R13 K27 [{"uri", "component"}]
       85 GETTABLEKS                       R14 R10 K28 ["fromWidget"]
       87 LOADK                            R15 K29 ["VirtualFileSystem"]
       88 LOADK                            R16 K30 ["PromptAccessPermission"]
       89 CALL                             R14 2 1
       90 SETTABLEKS                       R14 R13 K25 ["uri"]
       92 GETTABLEKS                       R14 R3 K31 ["memo"]
       94 MOVE                             R15 R11
       95 CALL                             R14 1 1
       96 SETTABLEKS                       R14 R13 K26 ["component"]
       98 CALL                             R12 1 1
       99 RETURN                           R12 1
      100 LOADNIL                          R12
      101 RETURN                           R12 1
