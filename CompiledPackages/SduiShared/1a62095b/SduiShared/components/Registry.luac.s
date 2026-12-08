PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 LOADK                            R3 K0 ["Foundation.BloxComponents.%* is required by shared SDUI forms"]
        3 MOVE                             R5 R0
        4 NAMECALL                         R3 R3 K1 ["format"]
        6 CALL                             R3 2 1
        7 FASTCALL2                        ASSERT R2 R3 ; [+3]
        9 GETIMPORT                        R1 K3 [assert]
       11 CALL                             R1 2 -1
       12 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["BloxComponents"]
       16 DUPCLOSURE                       R3 K9 [PROTO_0]
       17 CAPTURE                          VAL R2
       18 DUPTABLE                         R4 K39 [{"Alert", "Button", "Checkbox", "CheckboxGroup", "DataTable", "Divider", "Dropdown", "EntityRow", "Field", "FoundationField", "Icon", "IconButton", "Link", "Loading", "MediaSlot", "Menu", "MultiSelect", "NumberInput", "RadioGroup", "ScrollView", "SegmentedControl", "Tabs", "Text", "TextArea", "TextInput", "TextWithLinks", "Toggle", "View", "ButtonVariant"}]
       19 GETTABLEKS                       R6 R2 K10 ["Alert"]
       21 FASTCALL2K                       ASSERT R6 K40 ; [+4]
       23 LOADK                            R7 K40 ["Foundation.BloxComponents.Alert is required by shared SDUI forms"]
       24 GETIMPORT                        R5 K42 [assert]
       26 CALL                             R5 2 1
       27 SETTABLEKS                       R5 R4 K10 ["Alert"]
       29 GETTABLEKS                       R6 R2 K11 ["Button"]
       31 FASTCALL2K                       ASSERT R6 K43 ; [+4]
       33 LOADK                            R7 K43 ["Foundation.BloxComponents.Button is required by shared SDUI forms"]
       34 GETIMPORT                        R5 K42 [assert]
       36 CALL                             R5 2 1
       37 SETTABLEKS                       R5 R4 K11 ["Button"]
       39 GETTABLEKS                       R6 R2 K12 ["Checkbox"]
       41 FASTCALL2K                       ASSERT R6 K44 ; [+4]
       43 LOADK                            R7 K44 ["Foundation.BloxComponents.Checkbox is required by shared SDUI forms"]
       44 GETIMPORT                        R5 K42 [assert]
       46 CALL                             R5 2 1
       47 SETTABLEKS                       R5 R4 K12 ["Checkbox"]
       49 GETTABLEKS                       R6 R2 K13 ["CheckboxGroup"]
       51 FASTCALL2K                       ASSERT R6 K45 ; [+4]
       53 LOADK                            R7 K45 ["Foundation.BloxComponents.CheckboxGroup is required by shared SDUI forms"]
       54 GETIMPORT                        R5 K42 [assert]
       56 CALL                             R5 2 1
       57 SETTABLEKS                       R5 R4 K13 ["CheckboxGroup"]
       59 GETTABLEKS                       R6 R2 K14 ["DataTable"]
       61 FASTCALL2K                       ASSERT R6 K46 ; [+4]
       63 LOADK                            R7 K46 ["Foundation.BloxComponents.DataTable is required by shared SDUI forms"]
       64 GETIMPORT                        R5 K42 [assert]
       66 CALL                             R5 2 1
       67 SETTABLEKS                       R5 R4 K14 ["DataTable"]
       69 GETTABLEKS                       R6 R2 K15 ["Divider"]
       71 FASTCALL2K                       ASSERT R6 K47 ; [+4]
       73 LOADK                            R7 K47 ["Foundation.BloxComponents.Divider is required by shared SDUI forms"]
       74 GETIMPORT                        R5 K42 [assert]
       76 CALL                             R5 2 1
       77 SETTABLEKS                       R5 R4 K15 ["Divider"]
       79 GETTABLEKS                       R6 R2 K16 ["Dropdown"]
       81 FASTCALL2K                       ASSERT R6 K48 ; [+4]
       83 LOADK                            R7 K48 ["Foundation.BloxComponents.Dropdown is required by shared SDUI forms"]
       84 GETIMPORT                        R5 K42 [assert]
       86 CALL                             R5 2 1
       87 SETTABLEKS                       R5 R4 K16 ["Dropdown"]
       89 GETTABLEKS                       R6 R2 K17 ["EntityRow"]
       91 FASTCALL2K                       ASSERT R6 K49 ; [+4]
       93 LOADK                            R7 K49 ["Foundation.BloxComponents.EntityRow is required by shared SDUI forms"]
       94 GETIMPORT                        R5 K42 [assert]
       96 CALL                             R5 2 1
       97 SETTABLEKS                       R5 R4 K17 ["EntityRow"]
       99 GETIMPORT                        R5 K5 [require]
      101 GETIMPORT                        R6 K1 [script]
      103 GETTABLEKS                       R6 R6 K6 ["Parent"]
      105 GETTABLEKS                       R6 R6 K50 ["SemanticField"]
      107 CALL                             R5 1 1
      108 SETTABLEKS                       R5 R4 K18 ["Field"]
      110 GETTABLEKS                       R6 R2 K18 ["Field"]
      112 FASTCALL2K                       ASSERT R6 K51 ; [+4]
      114 LOADK                            R7 K51 ["Foundation.BloxComponents.Field is required by shared SDUI forms"]
      115 GETIMPORT                        R5 K42 [assert]
      117 CALL                             R5 2 1
      118 SETTABLEKS                       R5 R4 K19 ["FoundationField"]
      120 GETIMPORT                        R5 K5 [require]
      122 GETIMPORT                        R6 K1 [script]
      124 GETTABLEKS                       R6 R6 K6 ["Parent"]
      126 GETTABLEKS                       R6 R6 K52 ["FormIcon"]
      128 CALL                             R5 1 1
      129 SETTABLEKS                       R5 R4 K20 ["Icon"]
      131 GETTABLEKS                       R6 R2 K21 ["IconButton"]
      133 FASTCALL2K                       ASSERT R6 K53 ; [+4]
      135 LOADK                            R7 K53 ["Foundation.BloxComponents.IconButton is required by shared SDUI forms"]
      136 GETIMPORT                        R5 K42 [assert]
      138 CALL                             R5 2 1
      139 SETTABLEKS                       R5 R4 K21 ["IconButton"]
      141 GETTABLEKS                       R6 R2 K22 ["Link"]
      143 FASTCALL2K                       ASSERT R6 K54 ; [+4]
      145 LOADK                            R7 K54 ["Foundation.BloxComponents.Link is required by shared SDUI forms"]
      146 GETIMPORT                        R5 K42 [assert]
      148 CALL                             R5 2 1
      149 SETTABLEKS                       R5 R4 K22 ["Link"]
      151 GETTABLEKS                       R6 R2 K23 ["Loading"]
      153 FASTCALL2K                       ASSERT R6 K55 ; [+4]
      155 LOADK                            R7 K55 ["Foundation.BloxComponents.Loading is required by shared SDUI forms"]
      156 GETIMPORT                        R5 K42 [assert]
      158 CALL                             R5 2 1
      159 SETTABLEKS                       R5 R4 K23 ["Loading"]
      161 GETTABLEKS                       R6 R2 K24 ["MediaSlot"]
      163 FASTCALL2K                       ASSERT R6 K56 ; [+4]
      165 LOADK                            R7 K56 ["Foundation.BloxComponents.MediaSlot is required by shared SDUI forms"]
      166 GETIMPORT                        R5 K42 [assert]
      168 CALL                             R5 2 1
      169 SETTABLEKS                       R5 R4 K24 ["MediaSlot"]
      171 GETTABLEKS                       R6 R2 K25 ["Menu"]
      173 FASTCALL2K                       ASSERT R6 K57 ; [+4]
      175 LOADK                            R7 K57 ["Foundation.BloxComponents.Menu is required by shared SDUI forms"]
      176 GETIMPORT                        R5 K42 [assert]
      178 CALL                             R5 2 1
      179 SETTABLEKS                       R5 R4 K25 ["Menu"]
      181 GETTABLEKS                       R6 R2 K26 ["MultiSelect"]
      183 FASTCALL2K                       ASSERT R6 K58 ; [+4]
      185 LOADK                            R7 K58 ["Foundation.BloxComponents.MultiSelect is required by shared SDUI forms"]
      186 GETIMPORT                        R5 K42 [assert]
      188 CALL                             R5 2 1
      189 SETTABLEKS                       R5 R4 K26 ["MultiSelect"]
      191 GETTABLEKS                       R6 R2 K27 ["NumberInput"]
      193 FASTCALL2K                       ASSERT R6 K59 ; [+4]
      195 LOADK                            R7 K59 ["Foundation.BloxComponents.NumberInput is required by shared SDUI forms"]
      196 GETIMPORT                        R5 K42 [assert]
      198 CALL                             R5 2 1
      199 SETTABLEKS                       R5 R4 K27 ["NumberInput"]
      201 GETTABLEKS                       R6 R2 K28 ["RadioGroup"]
      203 FASTCALL2K                       ASSERT R6 K60 ; [+4]
      205 LOADK                            R7 K60 ["Foundation.BloxComponents.RadioGroup is required by shared SDUI forms"]
      206 GETIMPORT                        R5 K42 [assert]
      208 CALL                             R5 2 1
      209 SETTABLEKS                       R5 R4 K28 ["RadioGroup"]
      211 GETTABLEKS                       R6 R2 K29 ["ScrollView"]
      213 FASTCALL2K                       ASSERT R6 K61 ; [+4]
      215 LOADK                            R7 K61 ["Foundation.BloxComponents.ScrollView is required by shared SDUI forms"]
      216 GETIMPORT                        R5 K42 [assert]
      218 CALL                             R5 2 1
      219 SETTABLEKS                       R5 R4 K29 ["ScrollView"]
      221 GETTABLEKS                       R6 R2 K30 ["SegmentedControl"]
      223 FASTCALL2K                       ASSERT R6 K62 ; [+4]
      225 LOADK                            R7 K62 ["Foundation.BloxComponents.SegmentedControl is required by shared SDUI forms"]
      226 GETIMPORT                        R5 K42 [assert]
      228 CALL                             R5 2 1
      229 SETTABLEKS                       R5 R4 K30 ["SegmentedControl"]
      231 GETTABLEKS                       R6 R2 K31 ["Tabs"]
      233 FASTCALL2K                       ASSERT R6 K63 ; [+4]
      235 LOADK                            R7 K63 ["Foundation.BloxComponents.Tabs is required by shared SDUI forms"]
      236 GETIMPORT                        R5 K42 [assert]
      238 CALL                             R5 2 1
      239 SETTABLEKS                       R5 R4 K31 ["Tabs"]
      241 GETTABLEKS                       R6 R2 K32 ["Text"]
      243 FASTCALL2K                       ASSERT R6 K64 ; [+4]
      245 LOADK                            R7 K64 ["Foundation.BloxComponents.Text is required by shared SDUI forms"]
      246 GETIMPORT                        R5 K42 [assert]
      248 CALL                             R5 2 1
      249 SETTABLEKS                       R5 R4 K32 ["Text"]
      251 GETTABLEKS                       R6 R2 K33 ["TextArea"]
      253 FASTCALL2K                       ASSERT R6 K65 ; [+4]
      255 LOADK                            R7 K65 ["Foundation.BloxComponents.TextArea is required by shared SDUI forms"]
      256 GETIMPORT                        R5 K42 [assert]
      258 CALL                             R5 2 1
      259 SETTABLEKS                       R5 R4 K33 ["TextArea"]
      261 GETTABLEKS                       R6 R2 K34 ["TextInput"]
      263 FASTCALL2K                       ASSERT R6 K66 ; [+4]
      265 LOADK                            R7 K66 ["Foundation.BloxComponents.TextInput is required by shared SDUI forms"]
      266 GETIMPORT                        R5 K42 [assert]
      268 CALL                             R5 2 1
      269 SETTABLEKS                       R5 R4 K34 ["TextInput"]
      271 GETTABLEKS                       R6 R2 K35 ["TextWithLinks"]
      273 FASTCALL2K                       ASSERT R6 K67 ; [+4]
      275 LOADK                            R7 K67 ["Foundation.BloxComponents.TextWithLinks is required by shared SDUI forms"]
      276 GETIMPORT                        R5 K42 [assert]
      278 CALL                             R5 2 1
      279 SETTABLEKS                       R5 R4 K35 ["TextWithLinks"]
      281 GETTABLEKS                       R6 R2 K36 ["Toggle"]
      283 FASTCALL2K                       ASSERT R6 K68 ; [+4]
      285 LOADK                            R7 K68 ["Foundation.BloxComponents.Toggle is required by shared SDUI forms"]
      286 GETIMPORT                        R5 K42 [assert]
      288 CALL                             R5 2 1
      289 SETTABLEKS                       R5 R4 K36 ["Toggle"]
      291 GETIMPORT                        R5 K5 [require]
      293 GETIMPORT                        R6 K1 [script]
      295 GETTABLEKS                       R6 R6 K6 ["Parent"]
      297 GETTABLEKS                       R6 R6 K69 ["InteractiveView"]
      299 CALL                             R5 1 1
      300 SETTABLEKS                       R5 R4 K37 ["View"]
      302 GETTABLEKS                       R5 R1 K70 ["Enums"]
      304 GETTABLEKS                       R5 R5 K38 ["ButtonVariant"]
      306 SETTABLEKS                       R5 R4 K38 ["ButtonVariant"]
      308 RETURN                           R4 1
