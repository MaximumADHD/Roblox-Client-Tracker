PROTO_0:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 MOVE                             R3 R1
        3 JUMPIF                           R3 ; [+4]
        4 GETTABLEKS                       R3 R2 K0 ["Size"]
        6 GETTABLEKS                       R3 R3 K1 ["Size_800"]
        8 DUPTABLE                         R4 K4 [{"layout", "size"}]
        9 JUMPIFNOTEQKS                    R0 K5 ["settingsRow"] ; [+21]
       11 DUPTABLE                         R5 K9 [{"FillDirection", "VerticalAlignment", "Padding"}]
       12 GETIMPORT                        R6 K12 [Enum.FillDirection.Horizontal]
       14 SETTABLEKS                       R6 R5 K6 ["FillDirection"]
       16 GETIMPORT                        R6 K14 [Enum.VerticalAlignment.Center]
       18 SETTABLEKS                       R6 R5 K7 ["VerticalAlignment"]
       20 GETIMPORT                        R6 K17 [UDim.new]
       22 LOADN                            R7 0
       23 GETTABLEKS                       R8 R2 K18 ["Gap"]
       25 GETTABLEKS                       R8 R8 K19 ["Medium"]
       27 CALL                             R6 2 1
       28 SETTABLEKS                       R6 R5 K8 ["Padding"]
       30 JUMP                             ; [+1]
       31 LOADNIL                          R5
       32 SETTABLEKS                       R5 R4 K2 ["layout"]
       34 JUMPIFNOTEQKS                    R0 K20 ["settingsDetails"] ; [+14]
       36 GETIMPORT                        R5 K22 [UDim2.new]
       38 LOADN                            R6 1
       39 GETTABLEKS                       R9 R2 K18 ["Gap"]
       41 GETTABLEKS                       R9 R9 K19 ["Medium"]
       43 ADD                              R8 R3 R9
       44 MINUS                            R7 R8
       45 LOADN                            R8 0
       46 LOADN                            R9 0
       47 CALL                             R5 4 1
       48 JUMP                             ; [+9]
       49 JUMPIFNOTEQKS                    R0 K23 ["settingsControl"] ; [+7]
       51 GETIMPORT                        R5 K25 [UDim2.fromOffset]
       53 MOVE                             R6 R3
       54 LOADN                            R7 0
       55 CALL                             R5 2 1
       56 JUMP                             ; [+1]
       57 LOADNIL                          R5
       58 SETTABLEKS                       R5 R4 K3 ["size"]
       60 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["provide"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["provider"]
        6 CALL                             R0 1 1
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R0
        9 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["BloxAdapter"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Parent"]
       16 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R3 R2 K9 ["BloxComponents"]
       21 GETTABLEKS                       R3 R3 K10 ["BloxTokens"]
       23 DUPTABLE                         R4 K12 [{"useMetrics"}]
       24 DUPCLOSURE                       R5 K13 [PROTO_1]
       25 CAPTURE                          VAL R1
       26 CAPTURE                          VAL R3
       27 SETTABLEKS                       R5 R4 K11 ["useMetrics"]
       29 RETURN                           R4 1
