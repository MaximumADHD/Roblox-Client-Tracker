PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Key"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R3
        1 NEWTABLE                         R4 0 0
        3 MOVE                             R5 R1
        4 JUMPIF                           R5 ; [+2]
        5 NEWTABLE                         R5 0 0
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 DUPTABLE                         R10 K4 [{"uri", "text", "disabled", "onActivated"}]
       11 GETUPVAL                         R11 0
       12 GETTABLEKS                       R11 R11 K5 ["child"]
       14 MOVE                             R12 R0
       15 GETTABLEKS                       R14 R9 K6 ["Key"]
       17 FASTCALL1                        TOSTRING R14 ; [+2]
       18 GETIMPORT                        R13 K8 [tostring]
       20 CALL                             R13 1 1
       21 CALL                             R11 2 1
       22 SETTABLEKS                       R11 R10 K0 ["uri"]
       24 GETTABLEKS                       R11 R9 K9 ["Text"]
       26 SETTABLEKS                       R11 R10 K1 ["text"]
       28 GETTABLEKS                       R12 R9 K10 ["StyleModifier"]
       30 GETUPVAL                         R13 1
       31 GETTABLEKS                       R13 R13 K11 ["Disabled"]
       33 JUMPIFEQ                         R12 R13 ; [+2]
       35 LOADB                            R11 0 +1
       36 LOADB                            R11 1
       37 SETTABLEKS                       R11 R10 K2 ["disabled"]
       39 NEWCLOSURE                       R11 P0
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R9
       42 SETTABLEKS                       R11 R10 K3 ["onActivated"]
       44 JUMPIFNOTEQKNIL                  R3 ; [+18]
       46 GETTABLEKS                       R12 R9 K12 ["Style"]
       48 FASTCALL1                        TYPE R12 ; [+2]
       49 GETIMPORT                        R11 K14 [type]
       51 CALL                             R11 1 1
       52 JUMPIFNOTEQKS                    R11 K15 ["string"] ; [+10]
       54 GETIMPORT                        R11 K17 [string.find]
       56 GETTABLEKS                       R12 R9 K12 ["Style"]
       58 LOADK                            R13 K18 ["Primary"]
       59 CALL                             R11 2 1
       60 JUMPIFNOT                        R11 ; [+2]
       61 MOVE                             R3 R10
       62 JUMP                             ; [+7]
       63 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       65 MOVE                             R12 R4
       66 MOVE                             R13 R10
       67 GETIMPORT                        R11 K21 [table.insert]
       69 CALL                             R11 2 0
       70 FORGLOOP                         R5 2 ; [-61]
       72 JUMPIFNOTEQKNIL                  R3 ; [+7]
       74 GETIMPORT                        R5 K23 [table.remove]
       76 MOVE                             R6 R4
       77 LOADN                            R7 1
       78 CALL                             R5 2 1
       79 MOVE                             R3 R5
       80 DUPTABLE                         R5 K27 [{"primaryAction", "secondaryAction", "tertiaryAction"}]
       81 SETTABLEKS                       R3 R5 K24 ["primaryAction"]
       83 GETTABLEN                        R6 R4 1
       84 SETTABLEKS                       R6 R5 K25 ["secondaryAction"]
       86 GETTABLEN                        R6 R4 2
       87 SETTABLEKS                       R6 R5 K26 ["tertiaryAction"]
       89 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["StudioFoundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Util"]
       23 GETTABLEKS                       R3 R3 K10 ["StudioUri"]
       25 GETTABLEKS                       R4 R1 K9 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["StyleModifier"]
       29 DUPCLOSURE                       R5 K12 [PROTO_1]
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R4
       32 RETURN                           R5 1
