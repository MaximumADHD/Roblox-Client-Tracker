PROTO_0:
        0 LOADK                            R3 K0 ["/"]
        1 NAMECALL                         R1 R0 K1 ["split"]
        3 CALL                             R1 2 1
        4 LENGTH                           R3 R1
        5 GETTABLE                         R2 R1 R3
        6 LOADK                            R5 K2 ["."]
        7 NAMECALL                         R3 R2 K1 ["split"]
        9 CALL                             R3 2 1
       10 LENGTH                           R5 R3
       11 SUBK                             R4 R5 K3 [1]
       12 GETTABLE                         R2 R3 R4
       13 GETUPVAL                         R5 0
       14 CALL                             R5 0 1
       15 JUMPIFNOT                        R5 ; [+6]
       16 LENGTH                           R5 R3
       17 GETTABLE                         R4 R3 R5
       18 NAMECALL                         R4 R4 K4 ["lower"]
       20 CALL                             R4 1 1
       21 JUMP                             ; [+2]
       22 LENGTH                           R5 R3
       23 GETTABLE                         R4 R3 R5
       24 GETUPVAL                         R5 1
       25 CALL                             R5 0 1
       26 JUMPIFNOT                        R5 ; [+14]
       27 GETUPVAL                         R5 2
       28 GETTABLEKS                       R5 R5 K5 ["includes"]
       30 GETUPVAL                         R6 3
       31 MOVE                             R7 R4
       32 CALL                             R5 2 1
       33 JUMPIFNOT                        R5 ; [+7]
       34 MOVE                             R5 R2
       35 GETUPVAL                         R6 4
       36 GETTABLEKS                       R6 R6 K6 ["FileType"]
       38 GETTABLEKS                       R6 R6 K7 ["Text"]
       40 RETURN                           R5 2
       41 GETUPVAL                         R5 5
       42 CALL                             R5 0 1
       43 JUMPIFNOT                        R5 ; [+14]
       44 GETUPVAL                         R5 2
       45 GETTABLEKS                       R5 R5 K5 ["includes"]
       47 GETUPVAL                         R6 6
       48 MOVE                             R7 R4
       49 CALL                             R5 2 1
       50 JUMPIFNOT                        R5 ; [+7]
       51 MOVE                             R5 R2
       52 GETUPVAL                         R6 4
       53 GETTABLEKS                       R6 R6 K6 ["FileType"]
       55 GETTABLEKS                       R6 R6 K8 ["AnimatedImage"]
       57 RETURN                           R5 2
       58 GETUPVAL                         R5 5
       59 CALL                             R5 0 1
       60 JUMPIFNOT                        R5 ; [+17]
       61 GETUPVAL                         R5 7
       62 CALL                             R5 0 1
       63 JUMPIFNOT                        R5 ; [+14]
       64 GETUPVAL                         R5 2
       65 GETTABLEKS                       R5 R5 K5 ["includes"]
       67 GETUPVAL                         R6 8
       68 MOVE                             R7 R4
       69 CALL                             R5 2 1
       70 JUMPIFNOT                        R5 ; [+7]
       71 MOVE                             R5 R2
       72 GETUPVAL                         R6 4
       73 GETTABLEKS                       R6 R6 K6 ["FileType"]
       75 GETTABLEKS                       R6 R6 K8 ["AnimatedImage"]
       77 RETURN                           R5 2
       78 GETUPVAL                         R5 9
       79 LOADNIL                          R6
       80 LOADNIL                          R7
       81 FORGPREP                         R5
       82 GETUPVAL                         R10 2
       83 GETTABLEKS                       R10 R10 K5 ["includes"]
       85 MOVE                             R11 R9
       86 MOVE                             R12 R4
       87 CALL                             R10 2 1
       88 JUMPIFNOT                        R10 ; [+3]
       89 MOVE                             R10 R2
       90 MOVE                             R11 R8
       91 RETURN                           R10 2
       92 FORGLOOP                         R5 2 ; [-11]
       94 MOVE                             R5 R2
       95 GETUPVAL                         R6 4
       96 GETTABLEKS                       R6 R6 K6 ["FileType"]
       98 GETTABLEKS                       R6 R6 K9 ["None"]
      100 RETURN                           R5 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Flags"]
       27 GETTABLEKS                       R4 R4 K11 ["getFFlagRemoveCaseSensitiveFileExtensionCheck"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Flags"]
       36 GETTABLEKS                       R5 R5 K12 ["getFFlagAssetImporterTextDocumentImport"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K8 ["Src"]
       43 GETTABLEKS                       R6 R6 K10 ["Flags"]
       45 GETTABLEKS                       R6 R6 K13 ["getEFAssetImportSupportAnimatedImages"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Src"]
       52 GETTABLEKS                       R7 R7 K10 ["Flags"]
       54 GETTABLEKS                       R7 R7 K14 ["getEFAssetImportServicePickAnimatedImageFileAllowGif"]
       56 CALL                             R6 1 1
       57 NEWTABLE                         R7 4 0
       59 NEWTABLE                         R8 0 6
       61 LOADK                            R9 K15 ["bmp"]
       62 LOADK                            R10 K16 ["gif"]
       63 LOADK                            R11 K17 ["jpeg"]
       64 LOADK                            R12 K18 ["jpg"]
       65 LOADK                            R13 K19 ["png"]
       66 LOADK                            R14 K20 ["tga"]
       67 SETLIST                          R8 R9 6 [1]
       69 SETTABLEKS                       R8 R7 K21 ["Image"]
       71 NEWTABLE                         R8 0 4
       73 LOADK                            R9 K22 ["fbx"]
       74 LOADK                            R10 K23 ["obj"]
       75 LOADK                            R11 K24 ["gltf"]
       76 LOADK                            R12 K25 ["glb"]
       77 SETLIST                          R8 R9 4 [1]
       79 SETTABLEKS                       R8 R7 K26 ["Scene"]
       81 NEWTABLE                         R8 0 4
       83 LOADK                            R9 K27 ["ogg"]
       84 LOADK                            R10 K28 ["mp3"]
       85 LOADK                            R11 K29 ["wav"]
       86 LOADK                            R12 K30 ["flac"]
       87 SETLIST                          R8 R9 4 [1]
       89 SETTABLEKS                       R8 R7 K31 ["Audio"]
       91 NEWTABLE                         R8 0 2
       93 LOADK                            R9 K32 ["mp4"]
       94 LOADK                            R10 K33 ["mov"]
       95 SETLIST                          R8 R9 2 [1]
       97 SETTABLEKS                       R8 R7 K34 ["Video"]
       99 NEWTABLE                         R8 0 2
      101 LOADK                            R9 K35 ["md"]
      102 LOADK                            R10 K36 ["txt"]
      103 SETLIST                          R8 R9 2 [1]
      105 NEWTABLE                         R9 0 2
      107 LOADK                            R10 K37 ["aseprite"]
      108 LOADK                            R11 K38 ["ase"]
      109 SETLIST                          R9 R10 2 [1]
      111 NEWTABLE                         R10 0 1
      113 LOADK                            R11 K16 ["gif"]
      114 SETLIST                          R10 R11 1 [1]
      116 DUPCLOSURE                       R11 K39 [PROTO_0]
      117 CAPTURE                          VAL R3
      118 CAPTURE                          VAL R4
      119 CAPTURE                          VAL R1
      120 CAPTURE                          VAL R8
      121 CAPTURE                          VAL R2
      122 CAPTURE                          VAL R5
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R6
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R7
      127 RETURN                           R11 1
