PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["DisambiguationMenu"]
        2 MOVE                             R4 R0
        3 DUPTABLE                         R5 K2 [{"name"}]
        4 GETUPVAL                         R6 0
        5 LOADK                            R8 K3 ["AssetType"]
        6 GETUPVAL                         R9 1
        7 GETTABLEKS                       R9 R9 K4 ["assetType"]
        9 GETTABLEKS                       R9 R9 K5 ["Name"]
       11 NAMECALL                         R6 R6 K6 ["getText"]
       13 CALL                             R6 3 1
       14 SETTABLEKS                       R6 R5 K1 ["name"]
       16 NAMECALL                         R1 R1 K6 ["getText"]
       18 CALL                             R1 4 -1
       19 RETURN                           R1 -1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+3]
        1 GETTABLEKS                       R3 R0 K0 ["assetType"]
        3 JUMPIF                           R3 ; [+2]
        4 LOADNIL                          R3
        5 RETURN                           R3 1
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          VAL R2
        8 CAPTURE                          VAL R0
        9 JUMPIFNOT                        R1 ; [+13]
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K1 ["util"]
       13 GETTABLEKS                       R4 R4 K2 ["isLayeredClothingAllowed"]
       15 GETTABLEKS                       R5 R0 K0 ["assetType"]
       17 CALL                             R4 1 1
       18 JUMPIF                           R4 ; [+4]
       19 MOVE                             R4 R3
       20 LOADK                            R5 K3 ["LoneMeshPartBadMarketplaceLayeredClothing"]
       21 CALL                             R4 1 -1
       22 RETURN                           R4 -1
       23 JUMPIF                           R1 ; [+13]
       24 GETUPVAL                         R4 0
       25 GETTABLEKS                       R4 R4 K1 ["util"]
       27 GETTABLEKS                       R4 R4 K4 ["isRigidAccessoryAllowed"]
       29 GETTABLEKS                       R5 R0 K0 ["assetType"]
       31 CALL                             R4 1 1
       32 JUMPIF                           R4 ; [+4]
       33 MOVE                             R4 R3
       34 LOADK                            R5 K5 ["LoneMeshPartBadMarketplaceRigidAccessories"]
       35 CALL                             R4 1 -1
       36 RETURN                           R4 -1
       37 LOADNIL                          R4
       38 RETURN                           R4 1

PROTO_2:
        0 LOADB                            R3 0
        1 JUMPIFEQKNIL                     R0 ; [+21]
        3 LOADB                            R3 0
        4 GETTABLEKS                       R4 R0 K0 ["assetType"]
        6 JUMPIFEQKNIL                     R4 ; [+16]
        8 LOADB                            R3 0
        9 GETTABLEKS                       R5 R0 K0 ["assetType"]
       11 GETTABLE                         R4 R1 R5
       12 JUMPIFEQKNIL                     R4 ; [+10]
       14 LOADB                            R3 0
       15 GETTABLEKS                       R6 R0 K0 ["assetType"]
       17 GETTABLE                         R5 R1 R6
       18 LENGTH                           R4 R5
       19 LOADN                            R5 1
       20 JUMPIFNOTLT                      R5 R4 ; [+2]
       22 NOT                              R3 R2
       23 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["MeshPart"]
        3 LOADK                            R3 K1 ["WrapLayer"]
        4 NAMECALL                         R1 R1 K2 ["FindFirstChildWhichIsA"]
        6 CALL                             R1 2 1
        7 JUMPIFNOTEQKNIL                  R1 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_4:
        0 DUPTABLE                         R1 K2 [{"Id", "Label"}]
        1 GETTABLEKS                       R2 R0 K0 ["Id"]
        3 SETTABLEKS                       R2 R1 K0 ["Id"]
        5 GETUPVAL                         R2 0
        6 LOADK                            R4 K3 ["AssetType"]
        7 GETTABLEKS                       R5 R0 K1 ["Label"]
        9 NAMECALL                         R2 R2 K4 ["getText"]
       11 CALL                             R2 3 1
       12 SETTABLEKS                       R2 R1 K1 ["Label"]
       14 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R3 R0 K0 ["Label"]
        2 GETTABLEKS                       R4 R1 K0 ["Label"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_6:
        0 DUPTABLE                         R1 K2 [{"id", "text"}]
        1 GETTABLEKS                       R2 R0 K3 ["Id"]
        3 SETTABLEKS                       R2 R1 K0 ["id"]
        5 GETTABLEKS                       R2 R0 K4 ["Label"]
        7 SETTABLEKS                       R2 R1 K1 ["text"]
        9 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 2
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["map"]
        5 MOVE                             R3 R0
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          UPVAL U2
        8 CALL                             R2 2 1
        9 GETIMPORT                        R3 K3 [table.sort]
       11 MOVE                             R4 R2
       12 DUPCLOSURE                       R5 K4 [PROTO_5]
       13 CALL                             R3 2 0
       14 LOADN                            R5 1
       15 DUPTABLE                         R6 K8 [{["Id"] = "Ignore", ["Label"]}]
       16 GETUPVAL                         R7 2
       17 LOADK                            R9 K9 ["DisambiguationMenu"]
       18 LOADK                            R10 K6 ["Ignore"]
       19 NAMECALL                         R7 R7 K10 ["getText"]
       21 CALL                             R7 3 1
       22 SETTABLEKS                       R7 R6 K7 ["Label"]
       24 FASTCALL3                        TABLE_INSERT R2 R5 R6
       26 MOVE                             R4 R2
       27 GETIMPORT                        R3 K12 [table.insert]
       29 CALL                             R3 3 0
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K0 ["map"]
       33 MOVE                             R4 R2
       34 DUPCLOSURE                       R5 K13 [PROTO_6]
       35 CALL                             R3 2 1
       36 GETUPVAL                         R5 3
       37 JUMPIFNOTEQKNIL                  R5 ; [+3]
       39 LOADNIL                          R4
       40 JUMP                             ; [+12]
       41 GETUPVAL                         R5 3
       42 GETTABLEKS                       R5 R5 K14 ["assetType"]
       44 JUMPIFNOTEQKNIL                  R5 ; [+3]
       46 LOADK                            R4 K6 ["Ignore"]
       47 JUMP                             ; [+5]
       48 GETUPVAL                         R4 3
       49 GETTABLEKS                       R4 R4 K14 ["assetType"]
       51 GETTABLEKS                       R4 R4 K15 ["Name"]
       53 GETUPVAL                         R6 3
       54 GETUPVAL                         R7 4
       55 LOADB                            R5 0
       56 JUMPIFEQKNIL                     R6 ; [+21]
       58 LOADB                            R5 0
       59 GETTABLEKS                       R8 R6 K14 ["assetType"]
       61 JUMPIFEQKNIL                     R8 ; [+16]
       63 LOADB                            R5 0
       64 GETTABLEKS                       R9 R6 K14 ["assetType"]
       66 GETTABLE                         R8 R1 R9
       67 JUMPIFEQKNIL                     R8 ; [+10]
       69 LOADB                            R5 0
       70 GETTABLEKS                       R10 R6 K14 ["assetType"]
       72 GETTABLE                         R9 R1 R10
       73 LENGTH                           R8 R9
       74 LOADN                            R9 1
       75 JUMPIFNOTLT                      R9 R8 ; [+2]
       77 NOT                              R5 R7
       78 GETUPVAL                         R6 5
       79 GETUPVAL                         R7 3
       80 GETUPVAL                         R8 4
       81 GETUPVAL                         R9 2
       82 CALL                             R6 3 1
       83 MOVE                             R7 R3
       84 MOVE                             R8 R1
       85 MOVE                             R9 R4
       86 MOVE                             R10 R5
       87 MOVE                             R11 R6
       88 RETURN                           R7 5

PROTO_8:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["Ignore"] ; [+3]
        7 LOADNIL                          R2
        8 JUMP                             ; [+3]
        9 GETIMPORT                        R3 K5 [Enum.AssetType]
       11 GETTABLE                         R2 R3 R1
       12 JUMPIFNOTEQKS                    R1 K2 ["Ignore"] ; [+3]
       14 LOADK                            R3 K2 ["Ignore"]
       15 JUMP                             ; [+8]
       16 GETUPVAL                         R5 0
       17 GETIMPORT                        R7 K5 [Enum.AssetType]
       19 GETTABLE                         R6 R7 R1
       20 GETTABLE                         R4 R5 R6
       21 GETTABLEN                        R3 R4 1
       22 GETTABLEKS                       R3 R3 K6 ["attachmentName"]
       24 GETUPVAL                         R4 1
       25 GETTABLEKS                       R4 R4 K7 ["SetAssignment"]
       27 DUPTABLE                         R5 K10 [{"meshPart", "assetType", "attachmentName"}]
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K11 ["MeshPart"]
       31 SETTABLEKS                       R6 R5 K8 ["meshPart"]
       33 SETTABLEKS                       R2 R5 K9 ["assetType"]
       35 SETTABLEKS                       R3 R5 K6 ["attachmentName"]
       37 CALL                             R4 1 0
       38 RETURN                           R0 0

PROTO_9:
        0 DUPTABLE                         R1 K2 [{"id", "text"}]
        1 GETTABLEKS                       R2 R0 K3 ["attachmentName"]
        3 SETTABLEKS                       R2 R1 K0 ["id"]
        5 GETUPVAL                         R2 0
        6 LOADK                            R4 K4 ["AccessoryAttachment"]
        7 GETTABLEKS                       R5 R0 K5 ["label"]
        9 NAMECALL                         R2 R2 K6 ["getText"]
       11 CALL                             R2 3 1
       12 SETTABLEKS                       R2 R1 K1 ["text"]
       14 RETURN                           R1 1

PROTO_10:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 1
        4 FASTCALL1                        TOSTRING R0 ; [+3]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R2 K4 [tostring]
        8 CALL                             R2 1 1
        9 SETTABLEKS                       R2 R1 K5 ["attachmentName"]
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K6 ["SetAssignment"]
       14 MOVE                             R3 R1
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_11:
        0 DUPTABLE                         R0 K1 [{"AssetTypeDropdown"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["createElement"]
        4 GETUPVAL                         R2 1
        5 DUPTABLE                         R3 K8 [{["tag"] = "col gap-small auto-y", ["Size"], ["LayoutOrder"] = 2}]
        6 GETIMPORT                        R4 K11 [UDim2.fromOffset]
        8 LOADN                            R5 130
        9 LOADN                            R6 0
       10 CALL                             R4 2 1
       11 SETTABLEKS                       R4 R3 K5 ["Size"]
       13 DUPTABLE                         R4 K13 [{"Dropdown"}]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K2 ["createElement"]
       17 GETUPVAL                         R6 2
       18 DUPTABLE                         R7 K28 [{["testId"] = "lone-mesh-part-asset-type", ["label"] = "", ["placeholder"], ["value"], ["items"], ["maxHeight"] = 200, ["onItemChanged"], ["isDisabled"] = False, ["width"], ["size"]}]
       19 GETUPVAL                         R8 3
       20 LOADK                            R10 K29 ["DisambiguationMenu"]
       21 LOADK                            R11 K30 ["AssetTypeDropdownPlaceholder"]
       22 NAMECALL                         R8 R8 K31 ["getText"]
       24 CALL                             R8 3 1
       25 SETTABLEKS                       R8 R7 K18 ["placeholder"]
       27 GETUPVAL                         R8 4
       28 SETTABLEKS                       R8 R7 K19 ["value"]
       30 GETUPVAL                         R8 5
       31 SETTABLEKS                       R8 R7 K20 ["items"]
       33 NEWCLOSURE                       R8 P0
       34 CAPTURE                          UPVAL U6
       35 CAPTURE                          UPVAL U7
       36 SETTABLEKS                       R8 R7 K23 ["onItemChanged"]
       38 GETIMPORT                        R8 K34 [UDim.new]
       40 LOADN                            R9 0
       41 LOADN                            R10 130
       42 CALL                             R8 2 1
       43 SETTABLEKS                       R8 R7 K26 ["width"]
       45 GETUPVAL                         R8 8
       46 GETTABLEKS                       R8 R8 K35 ["Small"]
       48 SETTABLEKS                       R8 R7 K27 ["size"]
       50 CALL                             R5 2 1
       51 SETTABLEKS                       R5 R4 K12 ["Dropdown"]
       53 CALL                             R1 3 1
       54 SETTABLEKS                       R1 R0 K0 ["AssetTypeDropdown"]
       56 GETUPVAL                         R1 9
       57 JUMPIFNOT                        R1 ; [+73]
       58 GETUPVAL                         R1 10
       59 JUMPIFNOT                        R1 ; [+71]
       60 GETUPVAL                         R1 10
       61 GETTABLEKS                       R1 R1 K36 ["assetType"]
       63 JUMPIFNOT                        R1 ; [+67]
       64 GETUPVAL                         R1 10
       65 GETTABLEKS                       R1 R1 K36 ["assetType"]
       67 GETUPVAL                         R2 11
       68 GETTABLEKS                       R2 R2 K37 ["map"]
       70 GETUPVAL                         R4 6
       71 GETTABLE                         R3 R4 R1
       72 NEWCLOSURE                       R4 P1
       73 CAPTURE                          UPVAL U3
       74 CALL                             R2 2 1
       75 GETUPVAL                         R3 0
       76 GETTABLEKS                       R3 R3 K2 ["createElement"]
       78 GETUPVAL                         R4 1
       79 DUPTABLE                         R5 K39 [{["tag"] = "col gap-small auto-y", ["Size"], ["LayoutOrder"] = 1}]
       80 GETIMPORT                        R6 K11 [UDim2.fromOffset]
       82 LOADN                            R7 130
       83 LOADN                            R8 0
       84 CALL                             R6 2 1
       85 SETTABLEKS                       R6 R5 K5 ["Size"]
       87 DUPTABLE                         R6 K13 [{"Dropdown"}]
       88 GETUPVAL                         R7 0
       89 GETTABLEKS                       R7 R7 K2 ["createElement"]
       91 GETUPVAL                         R8 2
       92 DUPTABLE                         R9 K41 [{["testId"] = "lone-mesh-part-attachment", ["label"] = "", ["placeholder"], ["value"], ["items"], ["maxHeight"] = 200, ["onItemChanged"], ["isDisabled"] = False, ["width"], ["size"]}]
       93 GETUPVAL                         R10 3
       94 LOADK                            R12 K29 ["DisambiguationMenu"]
       95 LOADK                            R13 K42 ["Category"]
       96 NAMECALL                         R10 R10 K31 ["getText"]
       98 CALL                             R10 3 1
       99 SETTABLEKS                       R10 R9 K18 ["placeholder"]
      101 GETUPVAL                         R10 10
      102 GETTABLEKS                       R10 R10 K43 ["attachmentName"]
      104 SETTABLEKS                       R10 R9 K19 ["value"]
      106 SETTABLEKS                       R2 R9 K20 ["items"]
      108 NEWCLOSURE                       R10 P2
      109 CAPTURE                          UPVAL U10
      110 CAPTURE                          UPVAL U7
      111 SETTABLEKS                       R10 R9 K23 ["onItemChanged"]
      113 GETIMPORT                        R10 K34 [UDim.new]
      115 LOADN                            R11 0
      116 LOADN                            R12 130
      117 CALL                             R10 2 1
      118 SETTABLEKS                       R10 R9 K26 ["width"]
      120 GETUPVAL                         R10 8
      121 GETTABLEKS                       R10 R10 K35 ["Small"]
      123 SETTABLEKS                       R10 R9 K27 ["size"]
      125 CALL                             R7 2 1
      126 SETTABLEKS                       R7 R6 K12 ["Dropdown"]
      128 CALL                             R3 3 1
      129 SETTABLEKS                       R3 R0 K44 ["AttachmentDropdown"]
      131 GETUPVAL                         R1 0
      132 GETTABLEKS                       R1 R1 K2 ["createElement"]
      134 GETUPVAL                         R2 1
      135 DUPTABLE                         R3 K46 [{["tag"] = "row align-y-center gap-small auto-y"}]
      136 MOVE                             R4 R0
      137 CALL                             R1 3 -1
      138 RETURN                           R1 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETTABLEKS                       R2 R0 K1 ["Assignment"]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["useMemo"]
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          VAL R0
       11 NEWTABLE                         R5 0 1
       13 GETTABLEKS                       R6 R0 K3 ["MeshPart"]
       15 SETLIST                          R5 R6 1 [1]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K2 ["useMemo"]
       21 NEWCLOSURE                       R5 P1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R2
       26 CAPTURE                          VAL R3
       27 CAPTURE                          UPVAL U4
       28 NEWTABLE                         R6 0 2
       30 MOVE                             R9 R2
       31 MOVE                             R10 R3
       32 SETLIST                          R6 R9 2 [1]
       34 CALL                             R4 2 5
       35 GETUPVAL                         R9 1
       36 GETTABLEKS                       R9 R9 K2 ["useMemo"]
       38 NEWCLOSURE                       R10 P2
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          UPVAL U5
       41 CAPTURE                          UPVAL U6
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R6
       44 CAPTURE                          VAL R4
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U7
       48 CAPTURE                          VAL R7
       49 CAPTURE                          VAL R2
       50 CAPTURE                          UPVAL U3
       51 NEWTABLE                         R11 0 7
       53 MOVE                             R12 R6
       54 MOVE                             R13 R4
       55 MOVE                             R14 R5
       56 GETTABLEKS                       R15 R0 K4 ["SetAssignment"]
       58 GETTABLEKS                       R16 R0 K3 ["MeshPart"]
       60 MOVE                             R17 R7
       61 MOVE                             R18 R2
       62 SETLIST                          R11 R12 7 [1]
       64 CALL                             R9 2 1
       65 GETUPVAL                         R10 1
       66 GETTABLEKS                       R10 R10 K5 ["createElement"]
       68 GETUPVAL                         R11 8
       69 DUPTABLE                         R12 K12 [{"Instance", "Name", "Subtitle", "WarningText", "LayoutOrder", "hasSecondaryDropdown"}]
       70 GETTABLEKS                       R13 R0 K3 ["MeshPart"]
       72 SETTABLEKS                       R13 R12 K6 ["Instance"]
       74 GETTABLEKS                       R13 R0 K3 ["MeshPart"]
       76 GETTABLEKS                       R13 R13 K7 ["Name"]
       78 SETTABLEKS                       R13 R12 K7 ["Name"]
       80 JUMPIFNOT                        R3 ; [+6]
       81 LOADK                            R15 K13 ["DisambiguationMenu"]
       82 LOADK                            R16 K14 ["LayeredClothing"]
       83 NAMECALL                         R13 R1 K15 ["getText"]
       85 CALL                             R13 3 1
       86 JUMP                             ; [+5]
       87 LOADK                            R15 K13 ["DisambiguationMenu"]
       88 LOADK                            R16 K16 ["RigidAccessory"]
       89 NAMECALL                         R13 R1 K15 ["getText"]
       91 CALL                             R13 3 1
       92 SETTABLEKS                       R13 R12 K8 ["Subtitle"]
       94 SETTABLEKS                       R8 R12 K9 ["WarningText"]
       96 GETTABLEKS                       R13 R0 K10 ["LayoutOrder"]
       98 SETTABLEKS                       R13 R12 K10 ["LayoutOrder"]
      100 SETTABLEKS                       R7 R12 K11 ["hasSecondaryDropdown"]
      102 MOVE                             R13 R9
      103 CALL                             R10 3 -1
      104 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Components"]
       20 GETTABLEKS                       R3 R3 K10 ["DisambiguationMenu"]
       22 GETTABLEKS                       R3 R3 K11 ["DisambiguationMenuEntry"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Packages"]
       29 GETTABLEKS                       R4 R4 K12 ["Framework"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Packages"]
       36 GETTABLEKS                       R5 R5 K13 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K8 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["Types"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K6 ["Packages"]
       50 GETTABLEKS                       R7 R7 K15 ["UGCValidation"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K8 ["Src"]
       57 GETTABLEKS                       R8 R8 K9 ["Components"]
       59 GETTABLEKS                       R8 R8 K10 ["DisambiguationMenu"]
       61 GETTABLEKS                       R8 R8 K16 ["getChoosableAssetTypes"]
       63 CALL                             R7 1 1
       64 GETTABLEKS                       R8 R3 K17 ["ContextServices"]
       66 GETTABLEKS                       R8 R8 K18 ["Localization"]
       68 GETIMPORT                        R9 K5 [require]
       70 GETTABLEKS                       R10 R0 K6 ["Packages"]
       72 GETTABLEKS                       R10 R10 K19 ["Foundation"]
       74 CALL                             R9 1 1
       75 GETTABLEKS                       R10 R9 K20 ["Dropdown"]
       77 GETTABLEKS                       R10 R10 K21 ["Root"]
       79 GETTABLEKS                       R11 R9 K22 ["Enums"]
       81 GETTABLEKS                       R11 R11 K23 ["InputSize"]
       83 GETTABLEKS                       R12 R9 K24 ["View"]
       85 DUPCLOSURE                       R13 K25 [PROTO_1]
       86 CAPTURE                          VAL R6
       87 DUPCLOSURE                       R14 K26 [PROTO_2]
       88 DUPCLOSURE                       R15 K27 [PROTO_12]
       89 CAPTURE                          VAL R8
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R7
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R13
       94 CAPTURE                          VAL R12
       95 CAPTURE                          VAL R10
       96 CAPTURE                          VAL R11
       97 CAPTURE                          VAL R2
       98 RETURN                           R15 1
