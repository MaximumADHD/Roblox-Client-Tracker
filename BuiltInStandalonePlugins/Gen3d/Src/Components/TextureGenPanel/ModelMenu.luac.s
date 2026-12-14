PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onModelChanged"]
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [tostring]
        7 CALL                             R2 1 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R3 R0 K2 ["model"]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K3 ["RbxTexture2"]
       12 JUMPIFEQ                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K4 ["getFFlagGen3dMeshGen"]
       19 CALL                             R4 0 1
       20 JUMPIFNOT                        R4 ; [+36]
       21 NEWTABLE                         R3 0 2
       23 DUPTABLE                         R4 K8 [{"id", "text", "isChecked"}]
       24 GETUPVAL                         R5 2
       25 GETTABLEKS                       R5 R5 K9 ["RbxTexture1"]
       27 SETTABLEKS                       R5 R4 K5 ["id"]
       29 LOADK                            R7 K10 ["TextureGen"]
       30 LOADK                            R8 K11 ["ModelFast"]
       31 NAMECALL                         R5 R1 K12 ["getText"]
       33 CALL                             R5 3 1
       34 SETTABLEKS                       R5 R4 K6 ["text"]
       36 NOT                              R5 R2
       37 SETTABLEKS                       R5 R4 K7 ["isChecked"]
       39 DUPTABLE                         R5 K8 [{"id", "text", "isChecked"}]
       40 GETUPVAL                         R6 2
       41 GETTABLEKS                       R6 R6 K3 ["RbxTexture2"]
       43 SETTABLEKS                       R6 R5 K5 ["id"]
       45 LOADK                            R8 K10 ["TextureGen"]
       46 LOADK                            R9 K13 ["ModelQuality"]
       47 NAMECALL                         R6 R1 K12 ["getText"]
       49 CALL                             R6 3 1
       50 SETTABLEKS                       R6 R5 K6 ["text"]
       52 SETTABLEKS                       R2 R5 K7 ["isChecked"]
       54 SETLIST                          R3 R4 2 [1]
       56 JUMP                             ; [+55]
       57 NEWTABLE                         R3 0 2
       59 DUPTABLE                         R4 K15 [{"id", "text", "trailing", "isChecked"}]
       60 GETUPVAL                         R5 2
       61 GETTABLEKS                       R5 R5 K9 ["RbxTexture1"]
       63 SETTABLEKS                       R5 R4 K5 ["id"]
       65 LOADK                            R7 K10 ["TextureGen"]
       66 LOADK                            R8 K16 ["ModelFastTitle"]
       67 NAMECALL                         R5 R1 K12 ["getText"]
       69 CALL                             R5 3 1
       70 SETTABLEKS                       R5 R4 K6 ["text"]
       72 DUPTABLE                         R5 K19 [{["type"] = "Hint", ["text"]}]
       73 LOADK                            R8 K10 ["TextureGen"]
       74 LOADK                            R9 K20 ["ModelFastDescription"]
       75 NAMECALL                         R6 R1 K12 ["getText"]
       77 CALL                             R6 3 1
       78 SETTABLEKS                       R6 R5 K6 ["text"]
       80 SETTABLEKS                       R5 R4 K14 ["trailing"]
       82 NOT                              R5 R2
       83 SETTABLEKS                       R5 R4 K7 ["isChecked"]
       85 DUPTABLE                         R5 K15 [{"id", "text", "trailing", "isChecked"}]
       86 GETUPVAL                         R6 2
       87 GETTABLEKS                       R6 R6 K3 ["RbxTexture2"]
       89 SETTABLEKS                       R6 R5 K5 ["id"]
       91 LOADK                            R8 K10 ["TextureGen"]
       92 LOADK                            R9 K21 ["ModelQualityTitle"]
       93 NAMECALL                         R6 R1 K12 ["getText"]
       95 CALL                             R6 3 1
       96 SETTABLEKS                       R6 R5 K6 ["text"]
       98 DUPTABLE                         R6 K19 [{["type"] = "Hint", ["text"]}]
       99 LOADK                            R9 K10 ["TextureGen"]
      100 LOADK                            R10 K22 ["ModelQualityDescription"]
      101 NAMECALL                         R7 R1 K12 ["getText"]
      103 CALL                             R7 3 1
      104 SETTABLEKS                       R7 R6 K6 ["text"]
      106 SETTABLEKS                       R6 R5 K14 ["trailing"]
      108 SETTABLEKS                       R2 R5 K7 ["isChecked"]
      110 SETLIST                          R3 R4 2 [1]
      112 GETUPVAL                         R4 0
      113 GETTABLEKS                       R4 R4 K23 ["createElement"]
      115 GETUPVAL                         R5 4
      116 DUPTABLE                         R6 K31 [{"LayoutOrder", "text", "items", "onActivated", "disabled", "width", "badge", "testId"}]
      117 GETTABLEKS                       R7 R0 K24 ["LayoutOrder"]
      119 SETTABLEKS                       R7 R6 K24 ["LayoutOrder"]
      121 LOADK                            R9 K10 ["TextureGen"]
      122 JUMPIFNOT                        R2 ; [+2]
      123 LOADK                            R10 K13 ["ModelQuality"]
      124 JUMP                             ; [+1]
      125 LOADK                            R10 K11 ["ModelFast"]
      126 NAMECALL                         R7 R1 K12 ["getText"]
      128 CALL                             R7 3 1
      129 SETTABLEKS                       R7 R6 K6 ["text"]
      131 SETTABLEKS                       R3 R6 K25 ["items"]
      133 NEWCLOSURE                       R7 P0
      134 CAPTURE                          VAL R0
      135 SETTABLEKS                       R7 R6 K26 ["onActivated"]
      137 GETTABLEKS                       R7 R0 K27 ["disabled"]
      139 SETTABLEKS                       R7 R6 K27 ["disabled"]
      141 GETUPVAL                         R8 3
      142 GETTABLEKS                       R8 R8 K4 ["getFFlagGen3dMeshGen"]
      144 CALL                             R8 0 1
      145 JUMPIFNOT                        R8 ; [+2]
      146 LOADNIL                          R7
      147 JUMP                             ; [+1]
      148 GETUPVAL                         R7 5
      149 SETTABLEKS                       R7 R6 K28 ["width"]
      151 JUMPIFNOT                        R2 ; [+11]
      152 GETUPVAL                         R8 3
      153 GETTABLEKS                       R8 R8 K32 ["getFFlagTexture2ModelSupportBetaFeature"]
      155 CALL                             R8 0 1
      156 JUMPIFNOT                        R8 ; [+6]
      157 LOADK                            R9 K33 ["Common"]
      158 LOADK                            R10 K34 ["Beta"]
      159 NAMECALL                         R7 R1 K12 ["getText"]
      161 CALL                             R7 3 1
      162 JUMP                             ; [+1]
      163 LOADNIL                          R7
      164 SETTABLEKS                       R7 R6 K29 ["badge"]
      166 GETTABLEKS                       R7 R0 K30 ["testId"]
      168 SETTABLEKS                       R7 R6 K30 ["testId"]
      170 CALL                             R4 2 -1
      171 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       30 GETTABLEKS                       R3 R3 K11 ["Localization"]
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Packages"]
       36 GETTABLEKS                       R5 R5 K12 ["Gen3dCore"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K13 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["CoreGuiComponents"]
       45 GETTABLEKS                       R6 R6 K15 ["ComposerMenu"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K16 ["Bin"]
       52 GETTABLEKS                       R7 R7 K17 ["Common"]
       54 GETTABLEKS                       R7 R7 K18 ["defineLuaFlags"]
       56 CALL                             R6 1 1
       57 GETTABLEKS                       R7 R4 K19 ["Constants"]
       59 GETTABLEKS                       R7 R7 K20 ["Enums"]
       61 GETTABLEKS                       R7 R7 K21 ["TextureGenModel"]
       63 GETIMPORT                        R8 K24 [UDim.new]
       65 LOADN                            R9 0
       66 LOADN                            R10 500
       67 CALL                             R8 2 1
       68 DUPCLOSURE                       R9 K25 [PROTO_1]
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R3
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R8
       75 RETURN                           R9 1
