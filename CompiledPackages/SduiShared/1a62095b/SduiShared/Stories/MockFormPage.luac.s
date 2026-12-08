PROTO_0:
        0 DUPTABLE                         R1 K3 [{[1] = "ref", ["path"]}]
        1 NEWTABLE                         R2 0 3
        3 LOADK                            R3 K4 ["data"]
        4 LOADK                            R4 K5 ["showcase"]
        5 MOVE                             R5 R0
        6 SETLIST                          R2 R3 3 [1]
        8 SETTABLEKS                       R2 R1 K2 ["path"]
       10 RETURN                           R1 1

PROTO_1:
        0 DUPTABLE                         R4 K3 [{"kind", "id", "value"}]
        1 SETTABLEKS                       R0 R4 K0 ["kind"]
        3 SETTABLEKS                       R1 R4 K1 ["id"]
        5 DUPTABLE                         R5 K6 [{[1] = "ref", ["path"]}]
        6 NEWTABLE                         R6 0 3
        8 LOADK                            R7 K7 ["data"]
        9 LOADK                            R8 K8 ["showcase"]
       10 MOVE                             R9 R2
       11 SETLIST                          R6 R7 3 [1]
       13 SETTABLEKS                       R6 R5 K5 ["path"]
       15 SETTABLEKS                       R5 R4 K2 ["value"]
       17 MOVE                             R5 R3
       18 JUMPIF                           R5 ; [+2]
       19 NEWTABLE                         R5 0 0
       21 LOADNIL                          R6
       22 LOADNIL                          R7
       23 FORGPREP                         R5
       24 SETTABLE                         R9 R4 R8
       25 FORGLOOP                         R5 2 ; [-2]
       27 RETURN                           R4 1

PROTO_2:
        0 DUPTABLE                         R1 K1 [{"pageEntries"}]
        1 NEWTABLE                         R2 0 1
        3 DUPTABLE                         R3 K3 [{"inputData"}]
        4 DUPTABLE                         R4 K5 [{"sandboxContent"}]
        5 DUPTABLE                         R5 K10 [{"layout", "saved", "catalogs", "capabilities"}]
        6 GETUPVAL                         R6 0
        7 SETTABLEKS                       R6 R5 K6 ["layout"]
        9 GETUPVAL                         R6 1
       10 SETTABLEKS                       R6 R5 K7 ["saved"]
       12 NEWTABLE                         R6 0 0
       14 SETTABLEKS                       R6 R5 K8 ["catalogs"]
       16 DUPTABLE                         R6 K12 [{"canEdit"}]
       17 NOT                              R7 R0
       18 SETTABLEKS                       R7 R6 K11 ["canEdit"]
       20 SETTABLEKS                       R6 R5 K9 ["capabilities"]
       22 SETTABLEKS                       R5 R4 K4 ["sandboxContent"]
       24 SETTABLEKS                       R4 R3 K2 ["inputData"]
       26 SETLIST                          R2 R3 1 [1]
       28 SETTABLEKS                       R2 R1 K0 ["pageEntries"]
       30 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 4 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 NEWTABLE                         R3 0 4
        7 DUPTABLE                         R4 K6 [{["countryCode"] = "GB", ["countryName"] = "United Kingdom"}]
        8 DUPTABLE                         R5 K9 [{["countryCode"] = "US", ["countryName"] = "United States"}]
        9 DUPTABLE                         R6 K12 [{["countryCode"] = "CA", ["countryName"] = "Canada"}]
       10 DUPTABLE                         R7 K15 [{["countryCode"] = "FR", ["countryName"] = "France"}]
       11 SETLIST                          R3 R4 4 [1]
       13 DUPTABLE                         R4 K17 [{"showcase"}]
       14 DUPTABLE                         R5 K36 [{["name"] = "My experience", ["description"] = "A place to explore and play together.", ["audience"] = "everyone", ["genre"] = "adventure", ["features"], ["visibility"] = "public", ["price"] = 25, ["enabled"] = True, ["terms"] = False, ["restrictedCountries"]}]
       15 NEWTABLE                         R6 0 2
       17 LOADK                            R7 K37 ["chat"]
       18 LOADK                            R8 K38 ["friends"]
       19 SETLIST                          R6 R7 2 [1]
       21 SETTABLEKS                       R6 R5 K26 ["features"]
       23 NEWTABLE                         R6 0 1
       25 LOADK                            R7 K13 ["FR"]
       26 SETLIST                          R6 R7 1 [1]
       28 SETTABLEKS                       R6 R5 K35 ["restrictedCountries"]
       30 SETTABLEKS                       R5 R4 K16 ["showcase"]
       32 NEWTABLE                         R5 0 0
       34 NEWTABLE                         R6 0 10
       36 LOADK                            R9 K18 ["name"]
       37 LOADK                            R10 K20 ["description"]
       38 LOADK                            R11 K22 ["audience"]
       39 LOADK                            R12 K24 ["genre"]
       40 LOADK                            R13 K26 ["features"]
       41 LOADK                            R14 K27 ["visibility"]
       42 LOADK                            R15 K29 ["price"]
       43 LOADK                            R16 K31 ["enabled"]
       44 LOADK                            R17 K33 ["terms"]
       45 LOADK                            R18 K35 ["restrictedCountries"]
       46 SETLIST                          R6 R9 10 [1]
       48 LOADNIL                          R7
       49 LOADNIL                          R8
       50 FORGPREP                         R6
       51 DUPTABLE                         R11 K41 [{["group"] = "showcase", ["key"]}]
       52 SETTABLEKS                       R10 R11 K40 ["key"]
       54 SETTABLE                         R11 R5 R10
       55 FORGLOOP                         R6 2 ; [-5]
       57 DUPTABLE                         R6 K47 [{["name"] = "SDUI controls", ["version"] = 1, ["routes"], ["tree"]}]
       58 SETTABLEKS                       R5 R6 K45 ["routes"]
       60 DUPTABLE                         R7 K52 [{["kind"] = "Layout", ["name"] = "SDUI controls", ["children"], ["footer"]}]
       61 NEWTABLE                         R8 0 4
       63 DUPTABLE                         R9 K58 [{["kind"] = "Note", ["id"] = "Introduction", ["variant"] = "pageTitle"}]
       64 DUPTABLE                         R10 K62 [{["kind"] = "Group", ["id"] = "TextControls", ["variant"] = "card", ["children"]}]
       65 NEWTABLE                         R11 0 3
       67 MOVE                             R12 R2
       68 LOADK                            R13 K63 ["TextInput"]
       69 LOADK                            R14 K18 ["name"]
       70 LOADK                            R15 K18 ["name"]
       71 DUPTABLE                         R16 K65 [{["required"] = True}]
       72 CALL                             R12 4 1
       73 MOVE                             R13 R2
       74 LOADK                            R14 K66 ["TextArea"]
       75 LOADK                            R15 K20 ["description"]
       76 LOADK                            R16 K20 ["description"]
       77 CALL                             R13 3 1
       78 MOVE                             R14 R2
       79 LOADK                            R15 K67 ["Money"]
       80 LOADK                            R16 K29 ["price"]
       81 LOADK                            R17 K29 ["price"]
       82 DUPTABLE                         R18 K72 [{["min"] = 0, ["max"] = 1000}]
       83 CALL                             R14 4 1
       84 SETLIST                          R11 R12 3 [1]
       86 SETTABLEKS                       R11 R10 K50 ["children"]
       88 DUPTABLE                         R11 K74 [{["kind"] = "Group", ["id"] = "ChoiceControls", ["variant"] = "card", ["children"]}]
       89 NEWTABLE                         R12 0 4
       91 MOVE                             R13 R2
       92 LOADK                            R14 K75 ["Choice"]
       93 LOADK                            R15 K24 ["genre"]
       94 LOADK                            R16 K24 ["genre"]
       95 DUPTABLE                         R17 K77 [{"options"}]
       96 NEWTABLE                         R18 0 3
       98 DUPTABLE                         R19 K81 [{["value"] = "adventure", ["label"] = "Adventure"}]
       99 DUPTABLE                         R20 K84 [{["value"] = "building", ["label"] = "Building"}]
      100 DUPTABLE                         R21 K87 [{["value"] = "roleplay", ["label"] = "Roleplay"}]
      101 SETLIST                          R18 R19 3 [1]
      103 SETTABLEKS                       R18 R17 K76 ["options"]
      105 CALL                             R13 4 1
      106 MOVE                             R14 R2
      107 LOADK                            R15 K75 ["Choice"]
      108 LOADK                            R16 K22 ["audience"]
      109 LOADK                            R17 K22 ["audience"]
      110 DUPTABLE                         R18 K89 [{["variant"] = "radio", ["options"]}]
      111 NEWTABLE                         R19 0 2
      113 DUPTABLE                         R20 K91 [{["value"] = "everyone", ["label"] = "Everyone"}]
      114 DUPTABLE                         R21 K93 [{["value"] = "friends", ["label"] = "Friends"}]
      115 SETLIST                          R19 R20 2 [1]
      117 SETTABLEKS                       R19 R18 K76 ["options"]
      119 CALL                             R14 4 1
      120 MOVE                             R15 R2
      121 LOADK                            R16 K75 ["Choice"]
      122 LOADK                            R17 K26 ["features"]
      123 LOADK                            R18 K26 ["features"]
      124 DUPTABLE                         R19 K95 [{["multiple"] = True, ["options"]}]
      125 NEWTABLE                         R20 0 3
      127 DUPTABLE                         R21 K97 [{["value"] = "chat", ["label"] = "Chat"}]
      128 DUPTABLE                         R22 K93 [{["value"] = "friends", ["label"] = "Friends"}]
      129 DUPTABLE                         R23 K100 [{["value"] = "trading", ["label"] = "Trading"}]
      130 SETLIST                          R20 R21 3 [1]
      132 SETTABLEKS                       R20 R19 K76 ["options"]
      134 CALL                             R15 4 1
      135 MOVE                             R16 R2
      136 LOADK                            R17 K101 ["Segmented"]
      137 LOADK                            R18 K27 ["visibility"]
      138 LOADK                            R19 K27 ["visibility"]
      139 DUPTABLE                         R20 K77 [{"options"}]
      140 NEWTABLE                         R21 0 2
      142 DUPTABLE                         R22 K103 [{["value"] = "public", ["label"] = "Public"}]
      143 DUPTABLE                         R23 K106 [{["value"] = "private", ["label"] = "Private"}]
      144 SETLIST                          R21 R22 2 [1]
      146 SETTABLEKS                       R21 R20 K76 ["options"]
      148 CALL                             R16 4 1
      149 SETLIST                          R12 R13 4 [1]
      151 SETTABLEKS                       R12 R11 K50 ["children"]
      153 DUPTABLE                         R12 K108 [{["kind"] = "Group", ["id"] = "OtherControls", ["variant"] = "card", ["children"]}]
      154 NEWTABLE                         R13 0 4
      156 MOVE                             R14 R2
      157 LOADK                            R15 K109 ["Switch"]
      158 LOADK                            R16 K31 ["enabled"]
      159 LOADK                            R17 K31 ["enabled"]
      160 CALL                             R14 3 1
      161 MOVE                             R15 R2
      162 LOADK                            R16 K109 ["Switch"]
      163 LOADK                            R17 K33 ["terms"]
      164 LOADK                            R18 K33 ["terms"]
      165 DUPTABLE                         R19 K111 [{["variant"] = "checkbox"}]
      166 CALL                             R15 4 1
      167 MOVE                             R16 R2
      168 LOADK                            R17 K112 ["Countries"]
      169 LOADK                            R18 K35 ["restrictedCountries"]
      170 LOADK                            R19 K35 ["restrictedCountries"]
      171 DUPTABLE                         R20 K77 [{"options"}]
      172 SETTABLEKS                       R3 R20 K76 ["options"]
      174 CALL                             R16 4 1
      175 DUPTABLE                         R17 K119 [{["kind"] = "Media", ["id"] = "Artwork", ["variant"] = "illustration", ["image"] = "pictograms/video_game", ["displayOnly"] = True}]
      176 SETLIST                          R13 R14 4 [1]
      178 SETTABLEKS                       R13 R12 K50 ["children"]
      180 SETLIST                          R8 R9 4 [1]
      182 SETTABLEKS                       R8 R7 K50 ["children"]
      184 NEWTABLE                         R8 0 2
      186 DUPTABLE                         R9 K124 [{["kind"] = "Action", ["id"] = "Reset", ["invoke"] = "cancel"}]
      187 DUPTABLE                         R10 K128 [{["kind"] = "Action", ["id"] = "Save", ["invoke"] = "submit", ["emphasis"] = True}]
      188 SETLIST                          R8 R9 2 [1]
      190 SETTABLEKS                       R8 R7 K51 ["footer"]
      192 SETTABLEKS                       R7 R6 K46 ["tree"]
      194 DUPTABLE                         R7 K130 [{"Introduction", "TextControls", "ChoiceControls", "OtherControls", "name", "description", "price", "genre", "audience", "features", "visibility", "enabled", "terms", "restrictedCountries", "Reset", "Save", "Message"}]
      195 DUPTABLE                         R8 K133 [{["text"] = "Form controls"}]
      196 SETTABLEKS                       R8 R7 K55 ["Introduction"]
      198 DUPTABLE                         R8 K137 [{["title"] = "Text and numbers", ["description"] = "Edit values and inspect validation styles."}]
      199 SETTABLEKS                       R8 R7 K60 ["TextControls"]
      201 DUPTABLE                         R8 K140 [{["title"] = "Choices", ["description"] = "Try single and multiple selection."}]
      202 SETTABLEKS                       R8 R7 K73 ["ChoiceControls"]
      204 DUPTABLE                         R8 K142 [{["title"] = "Other controls"}]
      205 SETTABLEKS                       R8 R7 K107 ["OtherControls"]
      207 DUPTABLE                         R8 K146 [{["label"] = "Experience name", ["hint"] = "Required"}]
      208 SETTABLEKS                       R8 R7 K18 ["name"]
      210 DUPTABLE                         R8 K149 [{["label"] = "Description", ["hint"] = "Describe this experience"}]
      211 SETTABLEKS                       R8 R7 K20 ["description"]
      213 DUPTABLE                         R8 K151 [{["label"] = "Price (Robux)"}]
      214 SETTABLEKS                       R8 R7 K29 ["price"]
      216 DUPTABLE                         R8 K153 [{["label"] = "Genre"}]
      217 SETTABLEKS                       R8 R7 K24 ["genre"]
      219 DUPTABLE                         R8 K155 [{["label"] = "Audience"}]
      220 SETTABLEKS                       R8 R7 K22 ["audience"]
      222 DUPTABLE                         R8 K157 [{["label"] = "Features"}]
      223 SETTABLEKS                       R8 R7 K26 ["features"]
      225 DUPTABLE                         R8 K159 [{["label"] = "Visibility"}]
      226 SETTABLEKS                       R8 R7 K27 ["visibility"]
      228 DUPTABLE                         R8 K161 [{["label"] = "Experience enabled"}]
      229 SETTABLEKS                       R8 R7 K31 ["enabled"]
      231 DUPTABLE                         R8 K163 [{["label"] = "Accept terms"}]
      232 SETTABLEKS                       R8 R7 K33 ["terms"]
      234 DUPTABLE                         R8 K178 [{["label"] = "Restricted regions", ["emptyText"] = "No regions selected", ["allRegions"] = "All regions", ["searchPlaceholder"] = "Search regions", ["regionsNone"] = "No regions", ["regionsTwo"] = "{firstCountry} and {secondCountry}", ["regionsAll"] = "All regions", ["regionsMany"] = "{countryName} and {numCountries} more"}]
      235 SETTABLEKS                       R8 R7 K35 ["restrictedCountries"]
      237 DUPTABLE                         R8 K179 [{["text"] = "Reset"}]
      238 SETTABLEKS                       R8 R7 K121 ["Reset"]
      240 DUPTABLE                         R8 K180 [{["text"] = "Save"}]
      241 SETTABLEKS                       R8 R7 K125 ["Save"]
      243 DUPTABLE                         R8 K187 [{["Loading"] = "Loading…", ["LoadError"] = "Could not load the showcase", ["SaveError"] = "Could not save"}]
      244 SETTABLEKS                       R8 R7 K129 ["Message"]
      246 DUPCLOSURE                       R8 K188 [PROTO_2]
      247 CAPTURE                          VAL R6
      248 CAPTURE                          VAL R4
      249 SETTABLEKS                       R8 R0 K189 ["create"]
      251 SETTABLEKS                       R7 R0 K190 ["labels"]
      253 SETTABLEKS                       R6 R0 K191 ["layout"]
      255 RETURN                           R0 1
