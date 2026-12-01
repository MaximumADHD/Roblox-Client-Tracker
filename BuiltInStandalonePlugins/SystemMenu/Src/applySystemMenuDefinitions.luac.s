PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 -1
        3 RETURN                           R1 -1

PROTO_1:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 DUPCLOSURE                       R3 K0 [PROTO_0]
        3 CAPTURE                          UPVAL U0
        4 NEWTABLE                         R4 0 0
        6 MOVE                             R5 R1
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 DUPTABLE                         R12 K4 [{"Id", "Title", "Items"}]
       11 GETTABLEKS                       R13 R9 K1 ["Id"]
       13 SETTABLEKS                       R13 R12 K1 ["Id"]
       15 MOVE                             R13 R3
       16 GETTABLEKS                       R14 R9 K5 ["TitleKey"]
       18 CALL                             R13 1 1
       19 SETTABLEKS                       R13 R12 K2 ["Title"]
       21 GETTABLEKS                       R13 R9 K3 ["Items"]
       23 SETTABLEKS                       R13 R12 K3 ["Items"]
       25 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       27 MOVE                             R11 R4
       28 GETIMPORT                        R10 K8 [table.insert]
       30 CALL                             R10 2 0
       31 FORGLOOP                         R5 2 ; [-22]
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K9 ["getFFlagEnableSystemMenuDebugLogging"]
       36 CALL                             R5 0 1
       37 JUMPIFNOT                        R5 ; [+4]
       38 GETIMPORT                        R6 K11 [print]
       40 LOADK                            R7 K12 ["[SystemMenu] Localized menu definitions; acquiring SystemMenuController"]
       41 CALL                             R6 1 0
       42 LOADK                            R8 K13 ["SystemMenuController"]
       43 NAMECALL                         R6 R0 K14 ["GetPluginComponent"]
       45 CALL                             R6 2 1
       46 JUMPIFNOT                        R5 ; [+5]
       47 GETIMPORT                        R7 K11 [print]
       49 LOADK                            R8 K15 ["[SystemMenu] SystemMenuController acquired; setting menu options:"]
       50 LENGTH                           R9 R4
       51 CALL                             R7 2 0
       52 MOVE                             R9 R4
       53 NAMECALL                         R7 R6 K16 ["SetSystemMenuAsync"]
       55 CALL                             R7 2 0
       56 JUMPIFNOT                        R5 ; [+4]
       57 GETIMPORT                        R7 K11 [print]
       59 LOADK                            R8 K17 ["[SystemMenu] Menu definitions applied"]
       60 CALL                             R7 1 0
       61 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SystemMenu"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Bin"]
       11 GETTABLEKS                       R2 R2 K7 ["Common"]
       13 GETTABLEKS                       R2 R2 K8 ["defineLuaFlags"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Src"]
       20 GETTABLEKS                       R3 R3 K10 ["Util"]
       22 GETTABLEKS                       R3 R3 K11 ["getLocalizedText"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K9 ["Src"]
       29 GETTABLEKS                       R4 R4 K12 ["Types"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K13 [PROTO_1]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 RETURN                           R4 1
