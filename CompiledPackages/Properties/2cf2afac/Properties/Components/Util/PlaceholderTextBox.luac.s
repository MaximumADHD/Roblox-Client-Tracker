PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 LOADK                            R3 K0 ["TextBox"]
        4 NEWTABLE                         R4 32 0
        6 GETTABLEKS                       R6 R0 K1 ["visible"]
        8 JUMPIFNOTEQKNIL                  R6 ; [+3]
       10 LOADB                            R5 1
       11 JUMP                             ; [+2]
       12 GETTABLEKS                       R5 R0 K1 ["visible"]
       14 SETTABLEKS                       R5 R4 K2 ["Visible"]
       16 GETTABLEKS                       R5 R0 K3 ["layoutOrder"]
       18 SETTABLEKS                       R5 R4 K4 ["LayoutOrder"]
       20 GETTABLEKS                       R5 R0 K5 ["size"]
       22 SETTABLEKS                       R5 R4 K6 ["Size"]
       24 GETTABLEKS                       R5 R0 K7 ["automaticSize"]
       26 SETTABLEKS                       R5 R4 K8 ["AutomaticSize"]
       28 LOADN                            R5 1
       29 SETTABLEKS                       R5 R4 K9 ["BackgroundTransparency"]
       31 LOADB                            R5 0
       32 SETTABLEKS                       R5 R4 K10 ["ClearTextOnFocus"]
       34 GETTABLEKS                       R5 R0 K11 ["richText"]
       36 SETTABLEKS                       R5 R4 K12 ["RichText"]
       38 GETUPVAL                         R5 2
       39 GETTABLEKS                       R6 R1 K13 ["Typography"]
       41 GETTABLEKS                       R6 R6 K14 ["BodySmall"]
       43 GETTABLEKS                       R6 R6 K15 ["Font"]
       45 CALL                             R5 1 1
       46 SETTABLEKS                       R5 R4 K16 ["FontFace"]
       48 GETTABLEKS                       R5 R1 K13 ["Typography"]
       50 GETTABLEKS                       R5 R5 K14 ["BodySmall"]
       52 GETTABLEKS                       R5 R5 K17 ["LineHeight"]
       54 SETTABLEKS                       R5 R4 K17 ["LineHeight"]
       56 GETTABLEKS                       R5 R1 K13 ["Typography"]
       58 GETTABLEKS                       R5 R5 K14 ["BodySmall"]
       60 GETTABLEKS                       R5 R5 K18 ["FontSize"]
       62 SETTABLEKS                       R5 R4 K19 ["TextSize"]
       64 GETIMPORT                        R5 K23 [Enum.TextXAlignment.Left]
       66 SETTABLEKS                       R5 R4 K21 ["TextXAlignment"]
       68 GETTABLEKS                       R5 R1 K24 ["Color"]
       70 GETTABLEKS                       R5 R5 K25 ["Content"]
       72 GETTABLEKS                       R5 R5 K26 ["Default"]
       74 GETTABLEKS                       R5 R5 K27 ["Color3"]
       76 SETTABLEKS                       R5 R4 K28 ["TextColor3"]
       78 GETTABLEKS                       R5 R1 K24 ["Color"]
       80 GETTABLEKS                       R5 R5 K25 ["Content"]
       82 GETTABLEKS                       R5 R5 K26 ["Default"]
       84 GETTABLEKS                       R5 R5 K29 ["Transparency"]
       86 SETTABLEKS                       R5 R4 K30 ["TextTransparency"]
       88 GETTABLEKS                       R5 R0 K31 ["text"]
       90 SETTABLEKS                       R5 R4 K32 ["Text"]
       92 GETTABLEKS                       R5 R0 K33 ["placeholderText"]
       94 SETTABLEKS                       R5 R4 K34 ["PlaceholderText"]
       96 GETTABLEKS                       R5 R0 K35 ["placeholderColor3"]
       98 SETTABLEKS                       R5 R4 K36 ["PlaceholderColor3"]
      100 GETTABLEKS                       R5 R0 K37 ["textBoxRef"]
      102 SETTABLEKS                       R5 R4 K38 ["ref"]
      104 GETUPVAL                         R5 3
      105 GETTABLEKS                       R5 R5 K39 ["Event"]
      107 GETTABLEKS                       R5 R5 K40 ["Focused"]
      109 GETTABLEKS                       R6 R0 K41 ["onFocused"]
      111 SETTABLE                         R6 R4 R5
      112 GETUPVAL                         R5 3
      113 GETTABLEKS                       R5 R5 K39 ["Event"]
      115 GETTABLEKS                       R5 R5 K42 ["FocusLost"]
      117 GETTABLEKS                       R6 R0 K43 ["onFocusLost"]
      119 SETTABLE                         R6 R4 R5
      120 GETTABLEKS                       R5 R0 K44 ["children"]
      122 CALL                             R2 3 -1
      123 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Properties"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["createElement"]
       23 GETTABLEKS                       R4 R1 K10 ["Hooks"]
       25 GETTABLEKS                       R4 R4 K11 ["useTokens"]
       27 GETTABLEKS                       R5 R1 K12 ["Utility"]
       29 GETTABLEKS                       R5 R5 K13 ["normalizeFontFace"]
       31 DUPCLOSURE                       R6 K14 [PROTO_0]
       32 CAPTURE                          VAL R4
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R2
       36 RETURN                           R6 1
