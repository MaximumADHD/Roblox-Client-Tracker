MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 35
        3 DUPTABLE                         R1 K3 [{[1] = "Studio.FlagEditor.column.name", ["Values"]}]
        4 NEWTABLE                         R2 1 0
        6 LOADK                            R3 K4 ["Name"]
        7 SETTABLEKS                       R3 R2 K5 ["en-us"]
        9 SETTABLEKS                       R2 R1 K2 ["Values"]
       11 DUPTABLE                         R2 K7 [{[1] = "Studio.FlagEditor.column.type", ["Values"]}]
       12 NEWTABLE                         R3 1 0
       14 LOADK                            R4 K8 ["Type"]
       15 SETTABLEKS                       R4 R3 K5 ["en-us"]
       17 SETTABLEKS                       R3 R2 K2 ["Values"]
       19 DUPTABLE                         R3 K10 [{[1] = "Studio.FlagEditor.column.value", ["Values"]}]
       20 NEWTABLE                         R4 1 0
       22 LOADK                            R5 K11 ["Value"]
       23 SETTABLEKS                       R5 R4 K5 ["en-us"]
       25 SETTABLEKS                       R4 R3 K2 ["Values"]
       27 DUPTABLE                         R4 K13 [{[1] = "Studio.FlagEditor.column.override", ["Values"]}]
       28 NEWTABLE                         R5 1 0
       30 LOADK                            R6 K14 ["Override"]
       31 SETTABLEKS                       R6 R5 K5 ["en-us"]
       33 SETTABLEKS                       R5 R4 K2 ["Values"]
       35 DUPTABLE                         R5 K16 [{[1] = "Studio.FlagEditor.search.placeholder", ["Values"]}]
       36 NEWTABLE                         R6 1 0
       38 LOADK                            R7 K17 ["Search for a flag"]
       39 SETTABLEKS                       R7 R6 K5 ["en-us"]
       41 SETTABLEKS                       R6 R5 K2 ["Values"]
       43 DUPTABLE                         R6 K19 [{[1] = "Studio.FlagEditor.menu.openFile", ["Values"]}]
       44 NEWTABLE                         R7 1 0
       46 LOADK                            R8 K20 ["Open overrides file"]
       47 SETTABLEKS                       R8 R7 K5 ["en-us"]
       49 SETTABLEKS                       R7 R6 K2 ["Values"]
       51 DUPTABLE                         R7 K22 [{[1] = "Studio.FlagEditor.menu.copyAll", ["Values"]}]
       52 NEWTABLE                         R8 1 0
       54 LOADK                            R9 K23 ["Copy all overrides as JSON"]
       55 SETTABLEKS                       R9 R8 K5 ["en-us"]
       57 SETTABLEKS                       R8 R7 K2 ["Values"]
       59 DUPTABLE                         R8 K25 [{[1] = "Studio.FlagEditor.menu.clearAll", ["Values"]}]
       60 NEWTABLE                         R9 1 0
       62 LOADK                            R10 K26 ["Clear all overrides"]
       63 SETTABLEKS                       R10 R9 K5 ["en-us"]
       65 SETTABLEKS                       R9 R8 K2 ["Values"]
       67 DUPTABLE                         R9 K28 [{[1] = "Studio.FlagEditor.row.reset", ["Values"]}]
       68 NEWTABLE                         R10 1 0
       70 LOADK                            R11 K29 ["Reset to default"]
       71 SETTABLEKS                       R11 R10 K5 ["en-us"]
       73 SETTABLEKS                       R10 R9 K2 ["Values"]
       75 DUPTABLE                         R10 K31 [{[1] = "Studio.FlagEditor.row.remove", ["Values"]}]
       76 NEWTABLE                         R11 1 0
       78 LOADK                            R12 K32 ["Remove override"]
       79 SETTABLEKS                       R12 R11 K5 ["en-us"]
       81 SETTABLEKS                       R11 R10 K2 ["Values"]
       83 DUPTABLE                         R11 K34 [{[1] = "Studio.FlagEditor.row.addOverride", ["Values"]}]
       84 NEWTABLE                         R12 1 0
       86 LOADK                            R13 K35 ["Add override"]
       87 SETTABLEKS                       R13 R12 K5 ["en-us"]
       89 SETTABLEKS                       R12 R11 K2 ["Values"]
       91 DUPTABLE                         R12 K37 [{[1] = "Studio.FlagEditor.row.typePlaceholder", ["Values"]}]
       92 NEWTABLE                         R13 1 0
       94 LOADK                            R14 K8 ["Type"]
       95 SETTABLEKS                       R14 R13 K5 ["en-us"]
       97 SETTABLEKS                       R13 R12 K2 ["Values"]
       99 DUPTABLE                         R13 K39 [{[1] = "Studio.FlagEditor.row.unknownName", ["Values"]}]
      100 NEWTABLE                         R14 1 0
      102 LOADK                            R15 K40 ["Unknown"]
      103 SETTABLEKS                       R15 R14 K5 ["en-us"]
      105 SETTABLEKS                       R14 R13 K2 ["Values"]
      107 DUPTABLE                         R14 K42 [{[1] = "Studio.FlagEditor.row.noDefault", ["Values"]}]
      108 NEWTABLE                         R15 1 0
      110 LOADK                            R16 K43 ["N/A"]
      111 SETTABLEKS                       R16 R15 K5 ["en-us"]
      113 SETTABLEKS                       R15 R14 K2 ["Values"]
      115 DUPTABLE                         R15 K45 [{[1] = "Studio.FlagEditor.status.invalidName", ["Values"]}]
      116 NEWTABLE                         R16 1 0
      118 LOADK                            R17 K46 ["This override name doesn't match a flag type."]
      119 SETTABLEKS                       R17 R16 K5 ["en-us"]
      121 SETTABLEKS                       R16 R15 K2 ["Values"]
      123 DUPTABLE                         R16 K48 [{[1] = "Studio.FlagEditor.status.invalidValue", ["Values"]}]
      124 NEWTABLE                         R17 1 0
      126 LOADK                            R18 K49 ["This value isn't valid for the flag's type."]
      127 SETTABLEKS                       R18 R17 K5 ["en-us"]
      129 SETTABLEKS                       R17 R16 K2 ["Values"]
      131 SETLIST                          R0 R1 16 [1]
      133 DUPTABLE                         R1 K51 [{[1] = "Studio.FlagEditor.status.missingFlag", ["Values"]}]
      134 NEWTABLE                         R2 1 0
      136 LOADK                            R3 K52 ["This flag isn't in the loaded list."]
      137 SETTABLEKS                       R3 R2 K5 ["en-us"]
      139 SETTABLEKS                       R2 R1 K2 ["Values"]
      141 DUPTABLE                         R2 K54 [{[1] = "Studio.FlagEditor.status.changed", ["Values"]}]
      142 NEWTABLE                         R3 1 0
      144 LOADK                            R4 K55 ["This override changes the default value."]
      145 SETTABLEKS                       R4 R3 K5 ["en-us"]
      147 SETTABLEKS                       R3 R2 K2 ["Values"]
      149 DUPTABLE                         R3 K57 [{[1] = "Studio.FlagEditor.status.unchanged", ["Values"]}]
      150 NEWTABLE                         R4 1 0
      152 LOADK                            R5 K58 ["This override matches the default value."]
      153 SETTABLEKS                       R5 R4 K5 ["en-us"]
      155 SETTABLEKS                       R4 R3 K2 ["Values"]
      157 DUPTABLE                         R4 K60 [{[1] = "Studio.FlagEditor.empty.noMatch", ["Values"]}]
      158 NEWTABLE                         R5 1 0
      160 LOADK                            R6 K61 ["No flag found matching <b>{keyword}</b>"]
      161 SETTABLEKS                       R6 R5 K5 ["en-us"]
      163 SETTABLEKS                       R5 R4 K2 ["Values"]
      165 DUPTABLE                         R5 K63 [{[1] = "Studio.FlagEditor.footer.cancel", ["Values"]}]
      166 NEWTABLE                         R6 1 0
      168 LOADK                            R7 K64 ["Cancel"]
      169 SETTABLEKS                       R7 R6 K5 ["en-us"]
      171 SETTABLEKS                       R6 R5 K2 ["Values"]
      173 DUPTABLE                         R6 K66 [{[1] = "Studio.FlagEditor.footer.apply", ["Values"]}]
      174 NEWTABLE                         R7 1 0
      176 LOADK                            R8 K67 ["Apply"]
      177 SETTABLEKS                       R8 R7 K5 ["en-us"]
      179 SETTABLEKS                       R7 R6 K2 ["Values"]
      181 DUPTABLE                         R7 K69 [{[1] = "Studio.FlagEditor.footer.save", ["Values"]}]
      182 NEWTABLE                         R8 1 0
      184 LOADK                            R9 K70 ["Save"]
      185 SETTABLEKS                       R9 R8 K5 ["en-us"]
      187 SETTABLEKS                       R8 R7 K2 ["Values"]
      189 DUPTABLE                         R8 K72 [{[1] = "Studio.FlagEditor.notice.applied", ["Values"]}]
      190 NEWTABLE                         R9 1 0
      192 LOADK                            R10 K73 ["Overrides applied"]
      193 SETTABLEKS                       R10 R9 K5 ["en-us"]
      195 SETTABLEKS                       R9 R8 K2 ["Values"]
      197 DUPTABLE                         R9 K75 [{[1] = "Studio.FlagEditor.notice.saved", ["Values"]}]
      198 NEWTABLE                         R10 1 0
      200 LOADK                            R11 K76 ["Overrides saved. Restart to use them."]
      201 SETTABLEKS                       R11 R10 K5 ["en-us"]
      203 SETTABLEKS                       R10 R9 K2 ["Values"]
      205 DUPTABLE                         R10 K78 [{[1] = "Studio.FlagEditor.notice.applyRefused", ["Values"]}]
      206 NEWTABLE                         R11 1 0
      208 LOADK                            R12 K79 ["Saved, but couldn't apply the overrides. Restart to use them."]
      209 SETTABLEKS                       R12 R11 K5 ["en-us"]
      211 SETTABLEKS                       R11 R10 K2 ["Values"]
      213 DUPTABLE                         R11 K81 [{[1] = "Studio.FlagEditor.notice.saveFailed", ["Values"]}]
      214 NEWTABLE                         R12 1 0
      216 LOADK                            R13 K82 ["Couldn't save overrides, see output for details"]
      217 SETTABLEKS                       R13 R12 K5 ["en-us"]
      219 SETTABLEKS                       R12 R11 K2 ["Values"]
      221 DUPTABLE                         R12 K84 [{[1] = "Studio.FlagEditor.notice.openFileFailed", ["Values"]}]
      222 NEWTABLE                         R13 1 0
      224 LOADK                            R14 K85 ["Couldn't open the overrides file, see output for details"]
      225 SETTABLEKS                       R14 R13 K5 ["en-us"]
      227 SETTABLEKS                       R13 R12 K2 ["Values"]
      229 DUPTABLE                         R13 K87 [{[1] = "Studio.FlagEditor.notice.copiedAll", ["Values"]}]
      230 NEWTABLE                         R14 1 0
      232 LOADK                            R15 K88 ["Copied all overrides to clipboard"]
      233 SETTABLEKS                       R15 R14 K5 ["en-us"]
      235 SETTABLEKS                       R14 R13 K2 ["Values"]
      237 DUPTABLE                         R14 K90 [{[1] = "Studio.FlagEditor.notice.copiedName", ["Values"]}]
      238 NEWTABLE                         R15 1 0
      240 LOADK                            R16 K91 ["Copied {flagId} to clipboard"]
      241 SETTABLEKS                       R16 R15 K5 ["en-us"]
      243 SETTABLEKS                       R15 R14 K2 ["Values"]
      245 DUPTABLE                         R15 K93 [{[1] = "Studio.FlagEditor.notice.copiedOverride", ["Values"]}]
      246 NEWTABLE                         R16 1 0
      248 LOADK                            R17 K94 ["Copied {flagId} override to clipboard"]
      249 SETTABLEKS                       R17 R16 K5 ["en-us"]
      251 SETTABLEKS                       R16 R15 K2 ["Values"]
      253 DUPTABLE                         R16 K96 [{[1] = "Studio.FlagEditor.log.quiet", ["Values"]}]
      254 NEWTABLE                         R17 1 0
      256 LOADK                            R18 K97 ["Quiet"]
      257 SETTABLEKS                       R18 R17 K5 ["en-us"]
      259 SETTABLEKS                       R17 R16 K2 ["Values"]
      261 SETLIST                          R0 R1 16 [17]
      263 DUPTABLE                         R1 K99 [{[1] = "Studio.FlagEditor.log.default", ["Values"]}]
      264 NEWTABLE                         R2 1 0
      266 LOADK                            R3 K100 ["Default"]
      267 SETTABLEKS                       R3 R2 K5 ["en-us"]
      269 SETTABLEKS                       R2 R1 K2 ["Values"]
      271 DUPTABLE                         R2 K102 [{[1] = "Studio.FlagEditor.log.noisy", ["Values"]}]
      272 NEWTABLE                         R3 1 0
      274 LOADK                            R4 K103 ["Noisy"]
      275 SETTABLEKS                       R4 R3 K5 ["en-us"]
      277 SETTABLEKS                       R3 R2 K2 ["Values"]
      279 DUPTABLE                         R3 K105 [{[1] = "Studio.FlagEditor.log.off", ["Values"]}]
      280 NEWTABLE                         R17 1 0
      282 LOADK                            R18 K106 ["Off"]
      283 SETTABLEKS                       R18 R17 K5 ["en-us"]
      285 SETTABLEKS                       R17 R3 K2 ["Values"]
      287 SETLIST                          R0 R1 3 [33]
      289 RETURN                           R0 1
