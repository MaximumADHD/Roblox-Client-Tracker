PROTO_0:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R1 R0 K0 ["Parent"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADB                            R1 0
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["Parent"]
        8 LOADK                            R3 K1 ["ScreenGui"]
        9 NAMECALL                         R1 R1 K2 ["IsA"]
       11 CALL                             R1 2 1
       12 JUMPIFNOT                        R1 ; [+8]
       13 GETTABLEKS                       R1 R0 K0 ["Parent"]
       15 GETTABLEKS                       R1 R1 K3 ["Enabled"]
       17 JUMPIFNOTEQKB                    R1 TRUE ; [+3]
       19 LOADB                            R1 1
       20 RETURN                           R1 1
       21 GETTABLEKS                       R1 R0 K0 ["Parent"]
       23 LOADK                            R3 K4 ["GuiObject"]
       24 NAMECALL                         R1 R1 K2 ["IsA"]
       26 CALL                             R1 2 1
       27 JUMPIFNOT                        R1 ; [+11]
       28 GETTABLEKS                       R1 R0 K0 ["Parent"]
       30 GETTABLEKS                       R1 R1 K5 ["Visible"]
       32 JUMPIFNOTEQKB                    R1 TRUE ; [+6]
       34 GETUPVAL                         R1 0
       35 GETTABLEKS                       R2 R0 K0 ["Parent"]
       37 CALL                             R1 1 -1
       38 RETURN                           R1 -1
       39 GETTABLEKS                       R1 R0 K0 ["Parent"]
       41 LOADK                            R3 K6 ["Folder"]
       42 NAMECALL                         R1 R1 K2 ["IsA"]
       44 CALL                             R1 2 1
       45 JUMPIFNOT                        R1 ; [+5]
       46 GETUPVAL                         R1 0
       47 GETTABLEKS                       R2 R0 K0 ["Parent"]
       49 CALL                             R1 1 -1
       50 RETURN                           R1 -1
       51 LOADB                            R1 0
       52 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["GetStyled"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R2 K1 [pcall]
        7 CALL                             R2 1 2
        8 JUMPIF                           R2 ; [+2]
        9 LOADNIL                          R4
       10 RETURN                           R4 1
       11 RETURN                           R3 1

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 LOADK                            R5 K0 ["Enabled"]
        3 LOADK                            R6 K1 ["::UIBlur"]
        4 NEWCLOSURE                       R4 P1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R5
        7 CAPTURE                          VAL R6
        8 FASTPCALL                        pcall 1 ; [+2]
        9 GETIMPORT                        R3 K3 [pcall]
       11 CALL                             R3 1 2
       12 JUMPIF                           R3 ; [+2]
       13 LOADNIL                          R2
       14 JUMP                             ; [+1]
       15 MOVE                             R2 R4
       16 JUMPIFNOTEQKB                    R2 TRUE ; [+20]
       18 LOADK                            R5 K4 ["Transparency"]
       19 LOADK                            R6 K1 ["::UIBlur"]
       20 NEWCLOSURE                       R4 P1
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R5
       23 CAPTURE                          VAL R6
       24 FASTPCALL                        pcall 1 ; [+2]
       25 GETIMPORT                        R3 K3 [pcall]
       27 CALL                             R3 1 2
       28 JUMPIF                           R3 ; [+2]
       29 LOADNIL                          R2
       30 JUMP                             ; [+1]
       31 MOVE                             R2 R4
       32 LOADN                            R3 1
       33 JUMPIFNOTLT                      R2 R3 ; [+3]
       35 LOADB                            R2 1
       36 RETURN                           R2 1
       37 LOADK                            R5 K0 ["Enabled"]
       38 LOADK                            R6 K5 ["::UIStroke"]
       39 NEWCLOSURE                       R4 P1
       40 CAPTURE                          VAL R0
       41 CAPTURE                          VAL R5
       42 CAPTURE                          VAL R6
       43 FASTPCALL                        pcall 1 ; [+2]
       44 GETIMPORT                        R3 K3 [pcall]
       46 CALL                             R3 1 2
       47 JUMPIF                           R3 ; [+2]
       48 LOADNIL                          R2
       49 JUMP                             ; [+1]
       50 MOVE                             R2 R4
       51 JUMPIFNOTEQKB                    R2 TRUE ; [+37]
       53 LOADK                            R5 K4 ["Transparency"]
       54 LOADK                            R6 K5 ["::UIStroke"]
       55 NEWCLOSURE                       R4 P1
       56 CAPTURE                          VAL R0
       57 CAPTURE                          VAL R5
       58 CAPTURE                          VAL R6
       59 FASTPCALL                        pcall 1 ; [+2]
       60 GETIMPORT                        R3 K3 [pcall]
       62 CALL                             R3 1 2
       63 JUMPIF                           R3 ; [+2]
       64 LOADNIL                          R2
       65 JUMP                             ; [+1]
       66 MOVE                             R2 R4
       67 LOADN                            R3 1
       68 JUMPIFNOTLT                      R2 R3 ; [+20]
       70 LOADK                            R5 K6 ["Thickness"]
       71 LOADK                            R6 K5 ["::UIStroke"]
       72 NEWCLOSURE                       R4 P1
       73 CAPTURE                          VAL R0
       74 CAPTURE                          VAL R5
       75 CAPTURE                          VAL R6
       76 FASTPCALL                        pcall 1 ; [+2]
       77 GETIMPORT                        R3 K3 [pcall]
       79 CALL                             R3 1 2
       80 JUMPIF                           R3 ; [+2]
       81 LOADNIL                          R2
       82 JUMP                             ; [+1]
       83 MOVE                             R2 R4
       84 LOADN                            R3 0
       85 JUMPIFNOTLT                      R3 R2 ; [+3]
       87 LOADB                            R2 1
       88 RETURN                           R2 1
       89 LOADK                            R5 K0 ["Enabled"]
       90 LOADK                            R6 K7 ["::UIShadow"]
       91 NEWCLOSURE                       R4 P1
       92 CAPTURE                          VAL R0
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R6
       95 FASTPCALL                        pcall 1 ; [+2]
       96 GETIMPORT                        R3 K3 [pcall]
       98 CALL                             R3 1 2
       99 JUMPIF                           R3 ; [+2]
      100 LOADNIL                          R2
      101 JUMP                             ; [+1]
      102 MOVE                             R2 R4
      103 JUMPIFNOTEQKB                    R2 TRUE ; [+20]
      105 LOADK                            R5 K4 ["Transparency"]
      106 LOADK                            R6 K7 ["::UIShadow"]
      107 NEWCLOSURE                       R4 P1
      108 CAPTURE                          VAL R0
      109 CAPTURE                          VAL R5
      110 CAPTURE                          VAL R6
      111 FASTPCALL                        pcall 1 ; [+2]
      112 GETIMPORT                        R3 K3 [pcall]
      114 CALL                             R3 1 2
      115 JUMPIF                           R3 ; [+2]
      116 LOADNIL                          R2
      117 JUMP                             ; [+1]
      118 MOVE                             R2 R4
      119 LOADN                            R3 1
      120 JUMPIFNOTLT                      R2 R3 ; [+3]
      122 LOADB                            R2 1
      123 RETURN                           R2 1
      124 NAMECALL                         R2 R0 K8 ["GetChildren"]
      126 CALL                             R2 1 3
      127 FORGPREP                         R2
      128 LOADK                            R9 K9 ["UIBlur"]
      129 NAMECALL                         R7 R6 K10 ["IsA"]
      131 CALL                             R7 2 1
      132 JUMPIFNOT                        R7 ; [+14]
      133 LOADK                            R9 K0 ["Enabled"]
      134 NAMECALL                         R7 R6 K11 ["GetStyled"]
      136 CALL                             R7 2 1
      137 JUMPIFNOT                        R7 ; [+9]
      138 LOADK                            R9 K4 ["Transparency"]
      139 NAMECALL                         R7 R6 K11 ["GetStyled"]
      141 CALL                             R7 2 1
      142 LOADN                            R8 1
      143 JUMPIFNOTLT                      R7 R8 ; [+3]
      145 LOADB                            R7 1
      146 RETURN                           R7 1
      147 LOADK                            R9 K12 ["UIStroke"]
      148 NAMECALL                         R7 R6 K10 ["IsA"]
      150 CALL                             R7 2 1
      151 JUMPIFNOT                        R7 ; [+21]
      152 LOADK                            R9 K0 ["Enabled"]
      153 NAMECALL                         R7 R6 K11 ["GetStyled"]
      155 CALL                             R7 2 1
      156 JUMPIFNOT                        R7 ; [+16]
      157 LOADK                            R9 K4 ["Transparency"]
      158 NAMECALL                         R7 R6 K11 ["GetStyled"]
      160 CALL                             R7 2 1
      161 LOADN                            R8 1
      162 JUMPIFNOTLT                      R7 R8 ; [+10]
      164 LOADK                            R9 K6 ["Thickness"]
      165 NAMECALL                         R7 R6 K11 ["GetStyled"]
      167 CALL                             R7 2 1
      168 LOADN                            R8 0
      169 JUMPIFNOTLT                      R8 R7 ; [+3]
      171 LOADB                            R7 1
      172 RETURN                           R7 1
      173 LOADK                            R9 K13 ["UIShadow"]
      174 NAMECALL                         R7 R6 K10 ["IsA"]
      176 CALL                             R7 2 1
      177 JUMPIFNOT                        R7 ; [+14]
      178 LOADK                            R9 K0 ["Enabled"]
      179 NAMECALL                         R7 R6 K11 ["GetStyled"]
      181 CALL                             R7 2 1
      182 JUMPIFNOT                        R7 ; [+9]
      183 LOADK                            R9 K4 ["Transparency"]
      184 NAMECALL                         R7 R6 K11 ["GetStyled"]
      186 CALL                             R7 2 1
      187 LOADN                            R8 1
      188 JUMPIFNOTLT                      R7 R8 ; [+3]
      190 LOADB                            R7 1
      191 RETURN                           R7 1
      192 FORGLOOP                         R2 2 ; [-65]
      194 LOADB                            R2 0
      195 RETURN                           R2 1

PROTO_4:
        0 LOADK                            R5 K0 ["GuiObject"]
        1 NAMECALL                         R3 R1 K1 ["IsA"]
        3 CALL                             R3 2 1
        4 JUMPIF                           R3 ; [+2]
        5 LOADB                            R3 0
        6 RETURN                           R3 1
        7 LOADK                            R5 K2 ["Visible"]
        8 NAMECALL                         R3 R1 K3 ["GetStyled"]
       10 CALL                             R3 2 1
       11 JUMPIF                           R3 ; [+2]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 GETUPVAL                         R3 0
       15 MOVE                             R4 R1
       16 CALL                             R3 1 1
       17 JUMPIF                           R3 ; [+2]
       18 LOADB                            R3 0
       19 RETURN                           R3 1
       20 LOADK                            R5 K4 ["BackgroundTransparency"]
       21 NAMECALL                         R3 R1 K3 ["GetStyled"]
       23 CALL                             R3 2 1
       24 LOADN                            R4 1
       25 JUMPIFNOTLE                      R4 R3 ; [+66]
       27 GETUPVAL                         R3 1
       28 CALL                             R3 0 1
       29 JUMPIFNOT                        R3 ; [+6]
       30 GETUPVAL                         R3 2
       31 MOVE                             R4 R1
       32 CALL                             R3 1 1
       33 JUMPIFNOT                        R3 ; [+2]
       34 LOADB                            R3 1
       35 RETURN                           R3 1
       36 LOADK                            R5 K5 ["ImageLabel"]
       37 NAMECALL                         R3 R1 K1 ["IsA"]
       39 CALL                             R3 2 1
       40 JUMPIF                           R3 ; [+5]
       41 LOADK                            R5 K6 ["ImageButton"]
       42 NAMECALL                         R3 R1 K1 ["IsA"]
       44 CALL                             R3 2 1
       45 JUMPIFNOT                        R3 ; [+17]
       46 LOADB                            R3 0
       47 LOADK                            R6 K7 ["Image"]
       48 NAMECALL                         R4 R1 K3 ["GetStyled"]
       50 CALL                             R4 2 1
       51 JUMPIFEQKS                       R4 K8 [""] ; [+10]
       53 LOADK                            R6 K9 ["ImageTransparency"]
       54 NAMECALL                         R4 R1 K3 ["GetStyled"]
       56 CALL                             R4 2 1
       57 LOADN                            R5 1
       58 JUMPIFLT                         R4 R5 ; [+2]
       60 LOADB                            R3 0 +1
       61 LOADB                            R3 1
       62 RETURN                           R3 1
       63 LOADK                            R5 K10 ["TextLabel"]
       64 NAMECALL                         R3 R1 K1 ["IsA"]
       66 CALL                             R3 2 1
       67 JUMPIF                           R3 ; [+5]
       68 LOADK                            R5 K11 ["TextButton"]
       69 NAMECALL                         R3 R1 K1 ["IsA"]
       71 CALL                             R3 2 1
       72 JUMPIFNOT                        R3 ; [+17]
       73 LOADB                            R3 0
       74 LOADK                            R6 K12 ["Text"]
       75 NAMECALL                         R4 R1 K3 ["GetStyled"]
       77 CALL                             R4 2 1
       78 JUMPIFEQKS                       R4 K8 [""] ; [+10]
       80 LOADK                            R6 K13 ["TextTransparency"]
       81 NAMECALL                         R4 R1 K3 ["GetStyled"]
       83 CALL                             R4 2 1
       84 LOADN                            R5 1
       85 JUMPIFLT                         R4 R5 ; [+2]
       87 LOADB                            R3 0 +1
       88 LOADB                            R3 1
       89 RETURN                           R3 1
       90 LOADB                            R3 0
       91 RETURN                           R3 1
       92 LOADB                            R3 1
       93 RETURN                           R3 1

PROTO_5:
        0 LOADK                            R4 K0 ["GuiObject"]
        1 NAMECALL                         R2 R1 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+16]
        5 LOADK                            R4 K2 ["Visible"]
        6 NAMECALL                         R2 R1 K3 ["GetStyled"]
        8 CALL                             R2 2 1
        9 JUMPIFNOT                        R2 ; [+11]
       10 GETUPVAL                         R2 0
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 JUMPIFNOT                        R2 ; [+7]
       14 LOADK                            R4 K4 ["BackgroundTransparency"]
       15 NAMECALL                         R2 R1 K3 ["GetStyled"]
       17 CALL                             R2 2 1
       18 LOADN                            R3 0
       19 JUMPIFNOTLT                      R3 R2 ; [+3]
       21 LOADB                            R2 1
       22 RETURN                           R2 1
       23 LOADB                            R2 0
       24 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Flags"]
        9 GETTABLEKS                       R1 R1 K6 ["GetFFlagUIEditorSelectObjectsWithDecorations"]
       11 CALL                             R0 1 1
       12 DUPCLOSURE                       R1 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 DUPCLOSURE                       R2 K8 [PROTO_3]
       15 NEWTABLE                         R3 2 0
       17 DUPCLOSURE                       R4 K9 [PROTO_4]
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R2
       21 SETTABLEKS                       R4 R3 K10 ["isVisible"]
       23 DUPCLOSURE                       R4 K11 [PROTO_5]
       24 CAPTURE                          VAL R1
       25 SETTABLEKS                       R4 R3 K12 ["canSeeThrough"]
       27 RETURN                           R3 1
