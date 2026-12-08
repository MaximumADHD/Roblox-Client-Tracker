PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R2 K1 ["Localization"]
        4 GETUPVAL                         R5 0
        5 GETTABLE                         R4 R5 R1
        6 JUMPIF                           R4 ; [+11]
        7 DUPTABLE                         R4 K6 [{["Key"], ["Display"], ["Description"] = "Error: This permission is not recognized."}]
        8 SETTABLEKS                       R1 R4 K2 ["Key"]
       10 FASTCALL1                        TOSTRING R1 ; [+3]
       11 MOVE                             R6 R1
       12 GETIMPORT                        R5 K8 [tostring]
       14 CALL                             R5 1 1
       15 SETTABLEKS                       R5 R4 K3 ["Display"]
       17 RETURN                           R4 1
       18 DUPTABLE                         R4 K9 [{"Key", "Display", "Description"}]
       19 SETTABLEKS                       R1 R4 K2 ["Key"]
       21 LOADK                            R7 K10 ["PermissionLabels"]
       22 GETUPVAL                         R9 0
       23 GETTABLE                         R8 R9 R1
       24 NAMECALL                         R5 R3 K11 ["getText"]
       26 CALL                             R5 3 1
       27 SETTABLEKS                       R5 R4 K3 ["Display"]
       29 LOADK                            R7 K12 ["PermissionDescriptions"]
       30 GETUPVAL                         R9 0
       31 GETTABLE                         R8 R9 R1
       32 NAMECALL                         R5 R3 K11 ["getText"]
       34 CALL                             R5 3 1
       35 SETTABLEKS                       R5 R4 K4 ["Description"]
       37 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["IsOwner"]
        4 GETTABLEKS                       R3 R1 K2 ["IsOwnerFriend"]
        6 GETTABLEKS                       R4 R1 K3 ["OwnerType"]
        8 GETTABLEKS                       R5 R1 K4 ["Writable"]
       10 JUMPIFNOT                        R2 ; [+11]
       11 NEWTABLE                         R6 0 1
       13 GETUPVAL                         R9 0
       14 GETTABLEKS                       R9 R9 K5 ["OwnerKey"]
       16 NAMECALL                         R7 R0 K6 ["DEPRECATED_getPermissionForKey"]
       18 CALL                             R7 2 -1
       19 SETLIST                          R6 R7 -1 [1]
       21 RETURN                           R6 1
       22 JUMPIF                           R5 ; [+11]
       23 NEWTABLE                         R6 0 1
       25 NAMECALL                         R9 R0 K7 ["getCurrentPermission"]
       27 CALL                             R9 1 -1
       28 NAMECALL                         R7 R0 K6 ["DEPRECATED_getPermissionForKey"]
       30 CALL                             R7 -1 -1
       31 SETLIST                          R6 R7 -1 [1]
       33 RETURN                           R6 1
       34 NEWTABLE                         R6 0 1
       36 GETUPVAL                         R9 0
       37 GETTABLEKS                       R9 R9 K8 ["PlayKey"]
       39 NAMECALL                         R7 R0 K6 ["DEPRECATED_getPermissionForKey"]
       41 CALL                             R7 2 -1
       42 SETLIST                          R6 R7 -1 [1]
       44 GETIMPORT                        R7 K12 [Enum.CreatorType.User]
       46 JUMPIFNOTEQ                      R4 R7 ; [+13]
       48 JUMPIFNOT                        R3 ; [+11]
       49 MOVE                             R8 R6
       50 GETUPVAL                         R11 0
       51 GETTABLEKS                       R11 R11 K13 ["EditKey"]
       53 NAMECALL                         R9 R0 K6 ["DEPRECATED_getPermissionForKey"]
       55 CALL                             R9 2 -1
       56 FASTCALL                         TABLE_INSERT ; [+2]
       57 GETIMPORT                        R7 K16 [table.insert]
       59 CALL                             R7 -1 0
       60 RETURN                           R6 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["IsOwner"]
        4 GETTABLEKS                       R3 R1 K2 ["CurrentPermission"]
        6 JUMPIFNOT                        R2 ; [+4]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K3 ["OwnerKey"]
       10 RETURN                           R4 1
       11 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OwnerType"]
        3 GETIMPORT                        R1 K4 [Enum.CreatorType.User]
        5 JUMPIFNOTEQ                      R0 R1 ; [+7]
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K5 ["RemoveAudienceCollaborator"]
       10 GETUPVAL                         R1 1
       11 CALL                             R0 1 0
       12 JUMP                             ; [+3]
       13 GETUPVAL                         R0 2
       14 GETUPVAL                         R1 1
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 3
       17 GETUPVAL                         R1 4
       18 GETUPVAL                         R2 1
       19 DUPTABLE                         R3 K11 [{["isAdded"] = False, ["isRemoved"] = True, ["isCanceled"] = False}]
       20 CALL                             R0 3 0
       21 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OwnerType"]
        3 GETIMPORT                        R2 K4 [Enum.CreatorType.User]
        5 JUMPIFNOTEQ                      R1 R2 ; [+8]
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K5 ["SetCollaboratorAudienceRole"]
       10 GETUPVAL                         R2 1
       11 MOVE                             R3 R0
       12 CALL                             R1 2 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 2
       15 GETUPVAL                         R2 1
       16 MOVE                             R3 R0
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 NAMECALL                         R2 R0 K1 ["getCurrentPermission"]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+3]
        7 LOADNIL                          R2
        8 RETURN                           R2 1
        9 GETTABLEKS                       R2 R1 K2 ["LayoutOrder"]
       11 GETUPVAL                         R4 0
       12 JUMPIFNOT                        R4 ; [+3]
       13 GETTABLEKS                       R3 R1 K3 ["Localization"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R3
       17 GETTABLEKS                       R4 R1 K4 ["Id"]
       19 GETTABLEKS                       R5 R1 K5 ["Writable"]
       21 GETTABLEKS                       R6 R1 K6 ["UserName"]
       23 GETTABLEKS                       R7 R1 K7 ["IsOwner"]
       25 GETTABLEKS                       R8 R1 K8 ["HideSeparator"]
       27 GETTABLEKS                       R9 R1 K9 ["SetUserPermission"]
       29 GETTABLEKS                       R10 R1 K10 ["RemoveUserCollaborator"]
       31 GETTABLEKS                       R11 R1 K11 ["SendSearchItemLog"]
       33 GETUPVAL                         R13 0
       34 JUMPIFNOT                        R13 ; [+3]
       35 GETTABLEKS                       R12 R1 K12 ["IsGroupGame"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R12
       39 NAMECALL                         R13 R0 K13 ["getAvailablePermissions"]
       41 CALL                             R13 1 1
       42 LOADNIL                          R14
       43 GETUPVAL                         R15 0
       44 JUMPIFNOT                        R15 ; [+44]
       45 JUMPIF                           R7 ; [+43]
       46 JUMPIFNOT                        R12 ; [+15]
       47 JUMPIF                           R5 ; [+7]
       48 LOADK                            R17 K14 ["PermissionDescriptions"]
       49 LOADK                            R18 K15 ["GroupOwnerToEdit"]
       50 NAMECALL                         R15 R3 K16 ["getText"]
       52 CALL                             R15 3 1
       53 MOVE                             R14 R15
       54 JUMP                             ; [+34]
       55 LOADK                            R17 K14 ["PermissionDescriptions"]
       56 LOADK                            R18 K17 ["UsersOnlyPlayLevel"]
       57 NAMECALL                         R15 R3 K16 ["getText"]
       59 CALL                             R15 3 1
       60 MOVE                             R14 R15
       61 JUMP                             ; [+27]
       62 JUMPIF                           R5 ; [+7]
       63 LOADK                            R17 K14 ["PermissionDescriptions"]
       64 LOADK                            R18 K18 ["GameOwnerToEdit"]
       65 NAMECALL                         R15 R3 K16 ["getText"]
       67 CALL                             R15 3 1
       68 MOVE                             R14 R15
       69 JUMP                             ; [+19]
       70 LENGTH                           R15 R13
       71 LOADN                            R16 1
       72 JUMPIFNOTLE                      R15 R16 ; [+16]
       74 GETUPVAL                         R15 1
       75 JUMPIFNOT                        R15 ; [+7]
       76 LOADK                            R17 K14 ["PermissionDescriptions"]
       77 LOADK                            R18 K19 ["ConnectionToEdit"]
       78 NAMECALL                         R15 R3 K16 ["getText"]
       80 CALL                             R15 3 1
       81 MOVE                             R14 R15
       82 JUMP                             ; [+6]
       83 LOADK                            R17 K14 ["PermissionDescriptions"]
       84 LOADK                            R18 K20 ["FriendToEdit"]
       85 NAMECALL                         R15 R3 K16 ["getText"]
       87 CALL                             R15 3 1
       88 MOVE                             R14 R15
       89 GETUPVAL                         R16 2
       90 NAMECALL                         R16 R16 K21 ["GetUserId"]
       92 CALL                             R16 1 1
       93 JUMPIFEQ                         R16 R4 ; [+2]
       95 LOADB                            R15 0 +1
       96 LOADB                            R15 1
       97 GETUPVAL                         R17 0
       98 JUMPIFNOT                        R17 ; [+13]
       99 MOVE                             R16 R5
      100 JUMPIFNOT                        R16 ; [+16]
      101 NOT                              R16 R7
      102 JUMPIFNOT                        R16 ; [+14]
      103 NOT                              R16 R15
      104 JUMPIFNOT                        R16 ; [+12]
      105 LENGTH                           R17 R13
      106 LOADN                            R18 1
      107 JUMPIFLT                         R18 R17 ; [+2]
      109 LOADB                            R16 0 +1
      110 LOADB                            R16 1
      111 JUMP                             ; [+5]
      112 MOVE                             R16 R5
      113 JUMPIFNOT                        R16 ; [+3]
      114 NOT                              R16 R7
      115 JUMPIFNOT                        R16 ; [+1]
      116 NOT                              R16 R15
      117 GETUPVAL                         R18 0
      118 JUMPIFNOT                        R18 ; [+6]
      119 MOVE                             R17 R5
      120 JUMPIFNOT                        R17 ; [+5]
      121 NOT                              R17 R7
      122 JUMPIFNOT                        R17 ; [+3]
      123 NOT                              R17 R15
      124 JUMP                             ; [+1]
      125 NOT                              R17 R7
      126 GETUPVAL                         R18 3
      127 GETTABLEKS                       R18 R18 K22 ["createElement"]
      129 GETUPVAL                         R19 4
      130 DUPTABLE                         R20 K36 [{["LayoutOrder"], ["Name"], ["Icon"], ["Writable"], ["Loading"] = False, ["IsOwner"], ["CanCollaborateResponse"], ["CanCollaborateErrorEnum"], ["DisableEditPermission"], ["HideSeparator"], ["Removable"], ["OnRemoved"], ["TooltipText"], ["CurrentPermission"], ["AvailablePermissions"], ["OnPermissionChanged"]}]
      131 SETTABLEKS                       R2 R20 K2 ["LayoutOrder"]
      133 SETTABLEKS                       R6 R20 K23 ["Name"]
      135 GETUPVAL                         R21 3
      136 GETTABLEKS                       R21 R21 K22 ["createElement"]
      138 GETUPVAL                         R22 5
      139 DUPTABLE                         R23 K38 [{"Id", "Size"}]
      140 SETTABLEKS                       R4 R23 K4 ["Id"]
      142 GETIMPORT                        R24 K41 [UDim2.fromScale]
      144 LOADN                            R25 1
      145 LOADN                            R26 1
      146 CALL                             R24 2 1
      147 SETTABLEKS                       R24 R23 K37 ["Size"]
      149 CALL                             R21 2 1
      150 SETTABLEKS                       R21 R20 K24 ["Icon"]
      152 SETTABLEKS                       R16 R20 K5 ["Writable"]
      154 GETUPVAL                         R22 0
      155 JUMPIFNOT                        R22 ; [+2]
      156 MOVE                             R21 R7
      157 JUMP                             ; [+1]
      158 LOADNIL                          R21
      159 SETTABLEKS                       R21 R20 K7 ["IsOwner"]
      161 GETUPVAL                         R22 6
      162 GETTABLEKS                       R22 R22 K42 ["fflagManageCollaboratorsActionNeededLabel"]
      164 JUMPIFNOT                        R22 ; [+3]
      165 GETTABLEKS                       R21 R1 K27 ["CanCollaborateResponse"]
      167 JUMP                             ; [+1]
      168 LOADNIL                          R21
      169 SETTABLEKS                       R21 R20 K27 ["CanCollaborateResponse"]
      171 GETUPVAL                         R22 6
      172 GETTABLEKS                       R22 R22 K43 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      174 JUMPIFNOT                        R22 ; [+3]
      175 GETTABLEKS                       R21 R1 K28 ["CanCollaborateErrorEnum"]
      177 JUMP                             ; [+1]
      178 LOADNIL                          R21
      179 SETTABLEKS                       R21 R20 K28 ["CanCollaborateErrorEnum"]
      181 GETUPVAL                         R22 6
      182 GETTABLEKS                       R22 R22 K43 ["fflagManageCollaboratorsOwnerCountryBlocked"]
      184 JUMPIF                           R22 ; [+4]
      185 GETUPVAL                         R22 6
      186 GETTABLEKS                       R22 R22 K44 ["fflagManageCollaboratorsOwnerAgeVerificationBanner"]
      188 JUMPIFNOT                        R22 ; [+3]
      189 GETTABLEKS                       R21 R1 K29 ["DisableEditPermission"]
      191 JUMP                             ; [+1]
      192 LOADNIL                          R21
      193 SETTABLEKS                       R21 R20 K29 ["DisableEditPermission"]
      195 SETTABLEKS                       R8 R20 K8 ["HideSeparator"]
      197 SETTABLEKS                       R17 R20 K30 ["Removable"]
      199 NEWCLOSURE                       R21 P0
      200 CAPTURE                          VAL R1
      201 CAPTURE                          VAL R4
      202 CAPTURE                          VAL R10
      203 CAPTURE                          VAL R11
      204 CAPTURE                          UPVAL U7
      205 SETTABLEKS                       R21 R20 K31 ["OnRemoved"]
      207 SETTABLEKS                       R14 R20 K32 ["TooltipText"]
      209 NAMECALL                         R21 R0 K1 ["getCurrentPermission"]
      211 CALL                             R21 1 1
      212 SETTABLEKS                       R21 R20 K33 ["CurrentPermission"]
      214 SETTABLEKS                       R13 R20 K34 ["AvailablePermissions"]
      216 NEWCLOSURE                       R21 P1
      217 CAPTURE                          VAL R1
      218 CAPTURE                          VAL R4
      219 CAPTURE                          VAL R9
      220 SETTABLEKS                       R21 R20 K35 ["OnPermissionChanged"]
      222 CALL                             R18 2 -1
      223 RETURN                           R18 -1

PROTO_6:
        0 DUPTABLE                         R2 K5 [{"OwnerType", "IsOwner", "IsOwnerFriend", "UserName", "CurrentPermission"}]
        1 GETTABLEKS                       R3 R0 K6 ["GameOwnerMetadata"]
        3 GETTABLEKS                       R3 R3 K7 ["creatorType"]
        5 SETTABLEKS                       R3 R2 K0 ["OwnerType"]
        7 GETUPVAL                         R3 0
        8 MOVE                             R4 R0
        9 GETTABLEKS                       R5 R1 K8 ["Id"]
       11 CALL                             R3 2 1
       12 SETTABLEKS                       R3 R2 K1 ["IsOwner"]
       14 GETUPVAL                         R3 1
       15 MOVE                             R4 R0
       16 GETTABLEKS                       R5 R1 K8 ["Id"]
       18 CALL                             R3 2 1
       19 SETTABLEKS                       R3 R2 K2 ["IsOwnerFriend"]
       21 GETUPVAL                         R3 2
       22 MOVE                             R4 R0
       23 GETTABLEKS                       R5 R1 K8 ["Id"]
       25 CALL                             R3 2 1
       26 SETTABLEKS                       R3 R2 K3 ["UserName"]
       28 GETUPVAL                         R3 3
       29 MOVE                             R4 R0
       30 GETTABLEKS                       R5 R1 K8 ["Id"]
       32 CALL                             R3 2 1
       33 SETTABLEKS                       R3 R2 K4 ["CurrentPermission"]
       35 RETURN                           R2 1

PROTO_7:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_8:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_9:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_10:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_11:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R0 0
        2 GETUPVAL                         R1 1
        3 GETVARARGS                       R2 -1
        4 CALL                             R1 -1 -1
        5 CALL                             R0 -1 0
        6 RETURN                           R0 0

PROTO_12:
        0 DUPTABLE                         R1 K5 [{"SetUserPermission", "RemoveUserCollaborator", "SetCollaboratorAudienceRole", "RemoveAudienceCollaborator", "SendSearchItemLog"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["SetUserPermission"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["RemoveUserCollaborator"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["SetCollaboratorAudienceRole"]
       16 NEWCLOSURE                       R2 P3
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U3
       19 SETTABLEKS                       R2 R1 K3 ["RemoveAudienceCollaborator"]
       21 NEWCLOSURE                       R2 P4
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U4
       24 SETTABLEKS                       R2 R1 K4 ["SendSearchItemLog"]
       26 RETURN                           R1 1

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
       31 GETTABLEKS                       R5 R1 K12 ["Bin"]
       33 GETTABLEKS                       R5 R5 K13 ["defineLuaFlags"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K8 [require]
       38 GETTABLEKS                       R6 R1 K9 ["Packages"]
       40 GETTABLEKS                       R6 R6 K14 ["Framework"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R5 R5 K15 ["ContextServices"]
       45 GETTABLEKS                       R6 R5 K16 ["withContext"]
       47 GETIMPORT                        R7 K8 [require]
       49 GETTABLEKS                       R8 R1 K17 ["Src"]
       51 GETTABLEKS                       R8 R8 K18 ["Util"]
       53 GETTABLEKS                       R8 R8 K19 ["PermissionsConstants"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K8 [require]
       58 GETTABLEKS                       R9 R1 K17 ["Src"]
       60 GETTABLEKS                       R9 R9 K20 ["Components"]
       62 GETTABLEKS                       R9 R9 K21 ["Thumbnails"]
       64 GETTABLEKS                       R9 R9 K22 ["UserHeadshotThumbnail"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K8 [require]
       69 GETTABLEKS                       R10 R1 K17 ["Src"]
       71 GETTABLEKS                       R10 R10 K20 ["Components"]
       73 GETTABLEKS                       R10 R10 K23 ["CollaboratorItem"]
       75 CALL                             R9 1 1
       76 GETIMPORT                        R10 K8 [require]
       78 GETTABLEKS                       R11 R1 K17 ["Src"]
       80 GETTABLEKS                       R11 R11 K24 ["Selectors"]
       82 GETTABLEKS                       R11 R11 K25 ["IsUserOwner"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K8 [require]
       87 GETTABLEKS                       R12 R1 K17 ["Src"]
       89 GETTABLEKS                       R12 R12 K24 ["Selectors"]
       91 GETTABLEKS                       R12 R12 K26 ["IsUserCreatorFriend"]
       93 CALL                             R11 1 1
       94 GETIMPORT                        R12 K8 [require]
       96 GETTABLEKS                       R13 R1 K17 ["Src"]
       98 GETTABLEKS                       R13 R13 K24 ["Selectors"]
      100 GETTABLEKS                       R13 R13 K27 ["GetUserName"]
      102 CALL                             R12 1 1
      103 GETIMPORT                        R13 K8 [require]
      105 GETTABLEKS                       R14 R1 K17 ["Src"]
      107 GETTABLEKS                       R14 R14 K24 ["Selectors"]
      109 GETTABLEKS                       R14 R14 K28 ["GetUserPermission"]
      111 CALL                             R13 1 1
      112 GETIMPORT                        R14 K8 [require]
      114 GETTABLEKS                       R15 R1 K17 ["Src"]
      116 GETTABLEKS                       R15 R15 K29 ["Thunks"]
      118 GETTABLEKS                       R15 R15 K30 ["SetUserPermission"]
      120 CALL                             R14 1 1
      121 GETIMPORT                        R15 K8 [require]
      123 GETTABLEKS                       R16 R1 K17 ["Src"]
      125 GETTABLEKS                       R16 R16 K29 ["Thunks"]
      127 GETTABLEKS                       R16 R16 K31 ["RemoveUserCollaborator"]
      129 CALL                             R15 1 1
      130 GETIMPORT                        R16 K8 [require]
      132 GETTABLEKS                       R17 R1 K17 ["Src"]
      134 GETTABLEKS                       R17 R17 K29 ["Thunks"]
      136 GETTABLEKS                       R17 R17 K32 ["SetCollaboratorAudienceRole"]
      138 CALL                             R16 1 1
      139 GETIMPORT                        R17 K8 [require]
      141 GETTABLEKS                       R18 R1 K17 ["Src"]
      143 GETTABLEKS                       R18 R18 K29 ["Thunks"]
      145 GETTABLEKS                       R18 R18 K33 ["RemoveAudienceCollaborator"]
      147 CALL                             R17 1 1
      148 GETTABLEKS                       R18 R2 K34 ["PureComponent"]
      150 LOADK                            R20 K35 ["UserCollaboratorItem"]
      151 NAMECALL                         R18 R18 K36 ["extend"]
      153 CALL                             R18 2 1
      154 GETIMPORT                        R19 K8 [require]
      156 GETTABLEKS                       R20 R1 K17 ["Src"]
      158 GETTABLEKS                       R20 R20 K29 ["Thunks"]
      160 GETTABLEKS                       R20 R20 K37 ["SendSearchItemLog"]
      162 CALL                             R19 1 1
      163 GETIMPORT                        R20 K8 [require]
      165 GETTABLEKS                       R21 R1 K17 ["Src"]
      167 GETTABLEKS                       R21 R21 K18 ["Util"]
      169 GETTABLEKS                       R21 R21 K38 ["Constants"]
      171 CALL                             R20 1 1
      172 GETTABLEKS                       R21 R20 K39 ["COLLABORATORTYPE_USER"]
      174 GETIMPORT                        R22 K1 [game]
      176 LOADK                            R24 K40 ["StudioFriendToConnection"]
      177 NAMECALL                         R22 R22 K3 ["GetFastFlag"]
      179 CALL                             R22 2 1
      180 GETIMPORT                        R23 K1 [game]
      182 LOADK                            R25 K41 ["StudioService"]
      183 NAMECALL                         R23 R23 K42 ["GetService"]
      185 CALL                             R23 2 1
      186 NEWTABLE                         R24 8 0
      188 GETTABLEKS                       R25 R7 K43 ["OwnerKey"]
      190 LOADK                            R26 K44 ["Owner"]
      191 SETTABLE                         R26 R24 R25
      192 GETTABLEKS                       R25 R7 K45 ["PlayKey"]
      194 LOADK                            R26 K46 ["Play"]
      195 SETTABLE                         R26 R24 R25
      196 GETTABLEKS                       R25 R7 K47 ["PlayTestKey"]
      198 LOADK                            R26 K48 ["PlayTest"]
      199 SETTABLE                         R26 R24 R25
      200 GETTABLEKS                       R25 R7 K49 ["EditKey"]
      202 LOADK                            R26 K50 ["Edit"]
      203 SETTABLE                         R26 R24 R25
      204 GETTABLEKS                       R25 R7 K51 ["NoAccessKey"]
      206 LOADK                            R26 K52 ["NoAccess"]
      207 SETTABLE                         R26 R24 R25
      208 GETTABLEKS                       R25 R7 K53 ["AdminKey"]
      210 LOADK                            R26 K54 ["Admin"]
      211 SETTABLE                         R26 R24 R25
      212 DUPCLOSURE                       R25 K55 [PROTO_0]
      213 CAPTURE                          VAL R24
      214 SETTABLEKS                       R25 R18 K56 ["DEPRECATED_getPermissionForKey"]
      216 DUPCLOSURE                       R25 K57 [PROTO_1]
      217 CAPTURE                          VAL R7
      218 SETTABLEKS                       R25 R18 K58 ["getAvailablePermissions"]
      220 DUPCLOSURE                       R25 K59 [PROTO_2]
      221 CAPTURE                          VAL R7
      222 SETTABLEKS                       R25 R18 K60 ["getCurrentPermission"]
      224 DUPCLOSURE                       R25 K61 [PROTO_5]
      225 CAPTURE                          VAL R0
      226 CAPTURE                          VAL R22
      227 CAPTURE                          VAL R23
      228 CAPTURE                          VAL R2
      229 CAPTURE                          VAL R9
      230 CAPTURE                          VAL R8
      231 CAPTURE                          VAL R4
      232 CAPTURE                          VAL R21
      233 SETTABLEKS                       R25 R18 K62 ["render"]
      235 MOVE                             R25 R6
      236 DUPTABLE                         R26 K64 [{"Localization"}]
      237 GETTABLEKS                       R27 R5 K63 ["Localization"]
      239 SETTABLEKS                       R27 R26 K63 ["Localization"]
      241 CALL                             R25 1 1
      242 MOVE                             R26 R18
      243 CALL                             R25 1 1
      244 MOVE                             R18 R25
      245 GETTABLEKS                       R25 R3 K65 ["connect"]
      247 DUPCLOSURE                       R26 K66 [PROTO_6]
      248 CAPTURE                          VAL R10
      249 CAPTURE                          VAL R11
      250 CAPTURE                          VAL R12
      251 CAPTURE                          VAL R13
      252 DUPCLOSURE                       R27 K67 [PROTO_12]
      253 CAPTURE                          VAL R14
      254 CAPTURE                          VAL R15
      255 CAPTURE                          VAL R16
      256 CAPTURE                          VAL R17
      257 CAPTURE                          VAL R19
      258 CALL                             R25 2 1
      259 MOVE                             R26 R18
      260 CALL                             R25 1 1
      261 MOVE                             R18 R25
      262 RETURN                           R18 1
