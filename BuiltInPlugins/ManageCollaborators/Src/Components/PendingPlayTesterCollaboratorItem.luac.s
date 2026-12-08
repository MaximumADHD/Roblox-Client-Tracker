PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["CurrentPermission"]
        4 JUMPIFNOTEQKNIL                  R2 ; [+3]
        6 LOADNIL                          R2
        7 RETURN                           R2 1
        8 GETTABLEKS                       R2 R1 K2 ["Id"]
       10 GETTABLEKS                       R3 R1 K3 ["Writable"]
       12 GETTABLEKS                       R4 R1 K4 ["UserName"]
       14 GETTABLEKS                       R5 R1 K5 ["HideSeparator"]
       16 GETTABLEKS                       R6 R1 K6 ["RemoveAudienceCollaborator"]
       18 GETUPVAL                         R8 0
       19 NAMECALL                         R8 R8 K7 ["GetUserId"]
       21 CALL                             R8 1 1
       22 JUMPIFEQ                         R8 R2 ; [+2]
       24 LOADB                            R7 0 +1
       25 LOADB                            R7 1
       26 GETUPVAL                         R8 1
       27 GETTABLEKS                       R8 R8 K8 ["createElement"]
       29 GETUPVAL                         R9 2
       30 DUPTABLE                         R10 K21 [{["LayoutOrder"], ["Name"], ["Icon"], ["Writable"], ["Loading"] = False, ["HideSeparator"], ["Removable"], ["HidePermissionEditor"] = True, ["OnRemoved"], ["TooltipText"], ["CurrentPermission"], ["AvailablePermissions"], ["ShowCantInviteLabel"]}]
       31 GETTABLEKS                       R11 R1 K9 ["LayoutOrder"]
       33 SETTABLEKS                       R11 R10 K9 ["LayoutOrder"]
       35 SETTABLEKS                       R4 R10 K10 ["Name"]
       37 GETUPVAL                         R11 1
       38 GETTABLEKS                       R11 R11 K8 ["createElement"]
       40 GETUPVAL                         R12 3
       41 DUPTABLE                         R13 K23 [{"Id", "Size"}]
       42 SETTABLEKS                       R2 R13 K2 ["Id"]
       44 GETIMPORT                        R14 K26 [UDim2.fromScale]
       46 LOADN                            R15 1
       47 LOADN                            R16 1
       48 CALL                             R14 2 1
       49 SETTABLEKS                       R14 R13 K22 ["Size"]
       51 CALL                             R11 2 1
       52 SETTABLEKS                       R11 R10 K11 ["Icon"]
       54 SETTABLEKS                       R3 R10 K3 ["Writable"]
       56 SETTABLEKS                       R5 R10 K5 ["HideSeparator"]
       58 MOVE                             R11 R3
       59 JUMPIFNOT                        R11 ; [+1]
       60 NOT                              R11 R7
       61 SETTABLEKS                       R11 R10 K14 ["Removable"]
       63 NEWCLOSURE                       R11 P0
       64 CAPTURE                          VAL R6
       65 CAPTURE                          VAL R2
       66 SETTABLEKS                       R11 R10 K17 ["OnRemoved"]
       68 GETUPVAL                         R12 4
       69 JUMPIFNOT                        R12 ; [+9]
       70 JUMPIF                           R3 ; [+8]
       71 GETTABLEKS                       R11 R1 K27 ["Localization"]
       73 LOADK                            R13 K28 ["PermissionDescriptions"]
       74 LOADK                            R14 K29 ["GameOwnerToEdit"]
       75 NAMECALL                         R11 R11 K30 ["getText"]
       77 CALL                             R11 3 1
       78 JUMP                             ; [+1]
       79 LOADNIL                          R11
       80 SETTABLEKS                       R11 R10 K18 ["TooltipText"]
       82 GETTABLEKS                       R11 R1 K1 ["CurrentPermission"]
       84 SETTABLEKS                       R11 R10 K1 ["CurrentPermission"]
       86 NEWTABLE                         R11 0 0
       88 SETTABLEKS                       R11 R10 K19 ["AvailablePermissions"]
       90 GETTABLEKS                       R11 R1 K31 ["IsIneligible"]
       92 SETTABLEKS                       R11 R10 K20 ["ShowCantInviteLabel"]
       94 CALL                             R8 2 -1
       95 RETURN                           R8 -1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["PendingPlayTesters"]
        2 JUMPIFEQKNIL                     R3 ; [+6]
        4 GETTABLEKS                       R2 R0 K0 ["PendingPlayTesters"]
        6 GETTABLEKS                       R2 R2 K1 ["Eligibility"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R2
       10 DUPTABLE                         R3 K5 [{"UserName", "CurrentPermission", "IsIneligible"}]
       11 GETUPVAL                         R4 0
       12 MOVE                             R5 R0
       13 GETTABLEKS                       R6 R1 K6 ["Id"]
       15 CALL                             R4 2 1
       16 SETTABLEKS                       R4 R3 K2 ["UserName"]
       18 GETIMPORT                        R4 K8 [select]
       20 LOADN                            R5 2
       21 GETUPVAL                         R6 1
       22 MOVE                             R7 R0
       23 GETTABLEKS                       R8 R1 K6 ["Id"]
       25 CALL                             R6 2 -1
       26 CALL                             R4 -1 1
       27 SETTABLEKS                       R4 R3 K3 ["CurrentPermission"]
       29 LOADB                            R4 0
       30 JUMPIFEQKNIL                     R2 ; [+8]
       32 GETTABLEKS                       R6 R1 K6 ["Id"]
       34 GETTABLE                         R5 R2 R6
       35 JUMPIFEQKB                       R5 FALSE ; [+2]
       37 LOADB                            R4 0 +1
       38 LOADB                            R4 1
       39 SETTABLEKS                       R4 R3 K4 ["IsIneligible"]
       41 RETURN                           R3 1

PROTO_3:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K1 [{"RemoveAudienceCollaborator"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["RemoveAudienceCollaborator"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["COLLAB2850_FixMcTooltips"]
        4 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETIMPORT                        R2 K8 [require]
       17 GETTABLEKS                       R3 R1 K9 ["Packages"]
       19 GETTABLEKS                       R3 R3 K10 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K8 [require]
       24 GETTABLEKS                       R4 R1 K9 ["Packages"]
       26 GETTABLEKS                       R4 R4 K11 ["RoactRodux"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K8 [require]
       31 GETTABLEKS                       R5 R1 K9 ["Packages"]
       33 GETTABLEKS                       R5 R5 K12 ["Framework"]
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R4 R4 K13 ["ContextServices"]
       38 GETTABLEKS                       R5 R4 K14 ["withContext"]
       40 GETIMPORT                        R6 K8 [require]
       42 GETTABLEKS                       R7 R1 K15 ["Src"]
       44 GETTABLEKS                       R7 R7 K16 ["Components"]
       46 GETTABLEKS                       R7 R7 K17 ["Thumbnails"]
       48 GETTABLEKS                       R7 R7 K18 ["UserHeadshotThumbnail"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K8 [require]
       53 GETTABLEKS                       R8 R1 K15 ["Src"]
       55 GETTABLEKS                       R8 R8 K16 ["Components"]
       57 GETTABLEKS                       R8 R8 K19 ["CollaboratorItem"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K8 [require]
       62 GETTABLEKS                       R9 R1 K15 ["Src"]
       64 GETTABLEKS                       R9 R9 K20 ["Selectors"]
       66 GETTABLEKS                       R9 R9 K21 ["GetPendingPlayTesterName"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K8 [require]
       71 GETTABLEKS                       R10 R1 K15 ["Src"]
       73 GETTABLEKS                       R10 R10 K22 ["Thunks"]
       75 GETTABLEKS                       R10 R10 K23 ["RemoveAudienceCollaborator"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K8 [require]
       80 GETTABLEKS                       R11 R1 K15 ["Src"]
       82 GETTABLEKS                       R11 R11 K20 ["Selectors"]
       84 GETTABLEKS                       R11 R11 K24 ["GetAudienceRole"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K1 [game]
       89 LOADK                            R13 K25 ["StudioService"]
       90 NAMECALL                         R11 R11 K26 ["GetService"]
       92 CALL                             R11 2 1
       93 GETTABLEKS                       R12 R2 K27 ["PureComponent"]
       95 LOADK                            R14 K28 ["PendingPlayTesterCollaboratorItem"]
       96 NAMECALL                         R12 R12 K29 ["extend"]
       98 CALL                             R12 2 1
       99 DUPCLOSURE                       R13 K30 [PROTO_1]
      100 CAPTURE                          VAL R11
      101 CAPTURE                          VAL R2
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R0
      105 SETTABLEKS                       R13 R12 K31 ["render"]
      107 MOVE                             R13 R5
      108 DUPTABLE                         R14 K33 [{"Localization"}]
      109 GETTABLEKS                       R15 R4 K32 ["Localization"]
      111 SETTABLEKS                       R15 R14 K32 ["Localization"]
      113 CALL                             R13 1 1
      114 MOVE                             R14 R12
      115 CALL                             R13 1 1
      116 MOVE                             R12 R13
      117 GETTABLEKS                       R13 R3 K34 ["connect"]
      119 DUPCLOSURE                       R14 K35 [PROTO_2]
      120 CAPTURE                          VAL R8
      121 CAPTURE                          VAL R10
      122 DUPCLOSURE                       R15 K36 [PROTO_4]
      123 CAPTURE                          VAL R9
      124 CALL                             R13 2 1
      125 MOVE                             R14 R12
      126 CALL                             R13 1 1
      127 MOVE                             R12 R13
      128 RETURN                           R12 1
