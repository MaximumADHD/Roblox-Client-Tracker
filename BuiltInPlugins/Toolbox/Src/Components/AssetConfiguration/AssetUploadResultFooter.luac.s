PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 JUMPIFNOT                        R0 ; [+7]
        3 FASTCALL2K                       TABLE_INSERT R3 K0 ; [+5]
        5 MOVE                             R5 R3
        6 LOADK                            R6 K0 [40]
        7 GETIMPORT                        R4 K3 [table.insert]
        9 CALL                             R4 2 0
       10 JUMPIFNOT                        R1 ; [+7]
       11 FASTCALL2K                       TABLE_INSERT R3 K4 ; [+5]
       13 MOVE                             R5 R3
       14 LOADK                            R6 K4 [32]
       15 GETIMPORT                        R4 K3 [table.insert]
       17 CALL                             R4 2 0
       18 JUMPIFNOT                        R2 ; [+7]
       19 FASTCALL2K                       TABLE_INSERT R3 K4 ; [+5]
       21 MOVE                             R5 R3
       22 LOADK                            R6 K4 [32]
       23 GETIMPORT                        R4 K3 [table.insert]
       25 CALL                             R4 2 0
       26 LOADN                            R4 8
       27 GETIMPORT                        R5 K6 [ipairs]
       29 MOVE                             R6 R3
       30 CALL                             R5 1 3
       31 FORGPREP_INEXT                   R5
       32 ADD                              R4 R4 R9
       33 LENGTH                           R10 R3
       34 JUMPIFNOTLT                      R8 R10 ; [+2]
       36 ADDK                             R4 R4 K7 [8]
       37 FORGLOOP                         R5 2 [inext] ; [-6]
       39 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Localization"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R5 R0 K2 ["primaryButtonText"]
        9 JUMPIFNOTEQKNIL                  R5 ; [+2]
       11 LOADB                            R4 0 +1
       12 LOADB                            R4 1
       13 GETTABLEKS                       R5 R0 K3 ["showCloseLink"]
       15 GETTABLEKS                       R6 R0 K4 ["showBackLink"]
       17 CALL                             R3 3 1
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K5 ["createElement"]
       21 GETUPVAL                         R5 3
       22 GETTABLEKS                       R5 R5 K6 ["View"]
       24 DUPTABLE                         R6 K12 [{["tag"] = "col align-x-center gap-small", ["AutomaticSize"], ["Position"], ["Size"]}]
       25 GETIMPORT                        R7 K15 [Enum.AutomaticSize.Y]
       27 SETTABLEKS                       R7 R6 K9 ["AutomaticSize"]
       29 GETIMPORT                        R7 K17 [UDim2.new]
       31 LOADN                            R8 0
       32 LOADN                            R9 0
       33 LOADN                            R10 1
       34 MINUS                            R11 R3
       35 CALL                             R7 4 1
       36 SETTABLEKS                       R7 R6 K10 ["Position"]
       38 GETIMPORT                        R7 K19 [UDim2.fromScale]
       40 LOADN                            R8 1
       41 LOADN                            R9 0
       42 CALL                             R7 2 1
       43 SETTABLEKS                       R7 R6 K11 ["Size"]
       45 DUPTABLE                         R7 K23 [{"PrimaryButton", "CloseLink", "BackLink"}]
       46 GETTABLEKS                       R9 R0 K2 ["primaryButtonText"]
       48 JUMPIFNOT                        R9 ; [+29]
       49 GETUPVAL                         R8 2
       50 GETTABLEKS                       R8 R8 K5 ["createElement"]
       52 GETUPVAL                         R9 3
       53 GETTABLEKS                       R9 R9 K24 ["Button"]
       55 DUPTABLE                         R10 K29 [{"text", "onActivated", "size", "LayoutOrder"}]
       56 GETTABLEKS                       R11 R0 K2 ["primaryButtonText"]
       58 SETTABLEKS                       R11 R10 K25 ["text"]
       60 GETTABLEKS                       R11 R0 K30 ["onPrimaryButtonActivated"]
       62 SETTABLEKS                       R11 R10 K26 ["onActivated"]
       64 GETUPVAL                         R11 4
       65 GETTABLEKS                       R11 R11 K31 ["InputSize"]
       67 GETTABLEKS                       R11 R11 K32 ["Medium"]
       69 SETTABLEKS                       R11 R10 K27 ["size"]
       71 NAMECALL                         R11 R2 K33 ["getNextOrder"]
       73 CALL                             R11 1 1
       74 SETTABLEKS                       R11 R10 K28 ["LayoutOrder"]
       76 CALL                             R8 2 1
       77 JUMPIF                           R8 ; [+1]
       78 LOADNIL                          R8
       79 SETTABLEKS                       R8 R7 K20 ["PrimaryButton"]
       81 GETTABLEKS                       R9 R0 K3 ["showCloseLink"]
       83 JUMPIFNOT                        R9 ; [+39]
       84 GETUPVAL                         R8 2
       85 GETTABLEKS                       R8 R8 K5 ["createElement"]
       87 GETUPVAL                         R9 3
       88 GETTABLEKS                       R9 R9 K24 ["Button"]
       90 DUPTABLE                         R10 K35 [{"text", "variant", "onActivated", "size", "LayoutOrder"}]
       91 LOADK                            R13 K36 ["AssetUploadResult"]
       92 LOADK                            R14 K37 ["Close"]
       93 NAMECALL                         R11 R1 K38 ["getText"]
       95 CALL                             R11 3 1
       96 SETTABLEKS                       R11 R10 K25 ["text"]
       98 GETUPVAL                         R11 4
       99 GETTABLEKS                       R11 R11 K39 ["ButtonVariant"]
      101 GETTABLEKS                       R11 R11 K40 ["Link"]
      103 SETTABLEKS                       R11 R10 K34 ["variant"]
      105 GETTABLEKS                       R11 R0 K41 ["onClose"]
      107 SETTABLEKS                       R11 R10 K26 ["onActivated"]
      109 GETUPVAL                         R11 4
      110 GETTABLEKS                       R11 R11 K31 ["InputSize"]
      112 GETTABLEKS                       R11 R11 K42 ["Small"]
      114 SETTABLEKS                       R11 R10 K27 ["size"]
      116 NAMECALL                         R11 R2 K33 ["getNextOrder"]
      118 CALL                             R11 1 1
      119 SETTABLEKS                       R11 R10 K28 ["LayoutOrder"]
      121 CALL                             R8 2 1
      122 JUMPIF                           R8 ; [+1]
      123 LOADNIL                          R8
      124 SETTABLEKS                       R8 R7 K21 ["CloseLink"]
      126 GETTABLEKS                       R9 R0 K4 ["showBackLink"]
      128 JUMPIFNOT                        R9 ; [+39]
      129 GETUPVAL                         R8 2
      130 GETTABLEKS                       R8 R8 K5 ["createElement"]
      132 GETUPVAL                         R9 3
      133 GETTABLEKS                       R9 R9 K24 ["Button"]
      135 DUPTABLE                         R10 K35 [{"text", "variant", "onActivated", "size", "LayoutOrder"}]
      136 LOADK                            R13 K36 ["AssetUploadResult"]
      137 LOADK                            R14 K43 ["Back"]
      138 NAMECALL                         R11 R1 K38 ["getText"]
      140 CALL                             R11 3 1
      141 SETTABLEKS                       R11 R10 K25 ["text"]
      143 GETUPVAL                         R11 4
      144 GETTABLEKS                       R11 R11 K39 ["ButtonVariant"]
      146 GETTABLEKS                       R11 R11 K40 ["Link"]
      148 SETTABLEKS                       R11 R10 K34 ["variant"]
      150 GETTABLEKS                       R11 R0 K44 ["onGoToNextScreen"]
      152 SETTABLEKS                       R11 R10 K26 ["onActivated"]
      154 GETUPVAL                         R11 4
      155 GETTABLEKS                       R11 R11 K31 ["InputSize"]
      157 GETTABLEKS                       R11 R11 K42 ["Small"]
      159 SETTABLEKS                       R11 R10 K27 ["size"]
      161 NAMECALL                         R11 R2 K33 ["getNextOrder"]
      163 CALL                             R11 1 1
      164 SETTABLEKS                       R11 R10 K28 ["LayoutOrder"]
      166 CALL                             R8 2 1
      167 JUMPIF                           R8 ; [+1]
      168 LOADNIL                          R8
      169 SETTABLEKS                       R8 R7 K22 ["BackLink"]
      171 CALL                             R4 3 -1
      172 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["React"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Foundation"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K8 ["Enums"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R1 K9 ["Framework"]
       29 CALL                             R5 1 1
       30 GETTABLEKS                       R6 R5 K10 ["Util"]
       32 GETTABLEKS                       R6 R6 K11 ["LayoutOrderIterator"]
       34 DUPCLOSURE                       R7 K12 [PROTO_0]
       35 DUPCLOSURE                       R8 K13 [PROTO_1]
       36 CAPTURE                          VAL R6
       37 CAPTURE                          VAL R7
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R4
       41 RETURN                           R8 1
