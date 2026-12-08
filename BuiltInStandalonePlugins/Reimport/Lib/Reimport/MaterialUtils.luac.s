PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+25]
        3 NEWTABLE                         R0 0 0
        5 GETUPVAL                         R1 1
        6 LOADNIL                          R2
        7 LOADNIL                          R3
        8 FORGPREP                         R1
        9 MOVE                             R6 R5
       10 LOADNIL                          R7
       11 LOADNIL                          R8
       12 FORGPREP                         R6
       13 LENGTH                           R11 R10
       14 GETTABLE                         R12 R0 R11
       15 JUMPIFNOTEQKNIL                  R12 ; [+4]
       17 NEWTABLE                         R12 0 0
       19 SETTABLE                         R12 R0 R11
       20 GETTABLE                         R12 R0 R11
       21 SETTABLE                         R4 R12 R10
       22 FORGLOOP                         R6 2 ; [-10]
       24 FORGLOOP                         R1 2 ; [-16]
       26 SETUPVAL                         R0 0
       27 GETUPVAL                         R2 0
       28 JUMPIFNOTEQKNIL                  R2 ; [+2]
       30 LOADB                            R1 0 +1
       31 LOADB                            R1 1
       32 FASTCALL2K                       ASSERT R1 K0 ; [+4]
       34 LOADK                            R2 K0 ["suffix lookup should be initialized"]
       35 GETIMPORT                        R0 K2 [assert]
       37 CALL                             R0 2 0
       38 GETUPVAL                         R0 0
       39 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["stem"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 3
        7 FORGPREP                         R2
        8 GETIMPORT                        R7 K3 [string.lower]
       10 MINUS                            R10 R5
       11 FASTCALL2                        STRING_SUB R1 R10 ; [+4]
       13 MOVE                             R9 R1
       14 GETIMPORT                        R8 K5 [string.sub]
       16 CALL                             R8 2 1
       17 CALL                             R7 1 1
       18 GETTABLE                         R8 R6 R7
       19 JUMPIFNOT                        R8 ; [+10]
       20 LOADN                            R11 1
       21 MINUS                            R13 R5
       22 SUBK                             R12 R13 K6 [1]
       23 FASTCALL3                        STRING_SUB R1 R11 R12
       25 MOVE                             R10 R1
       26 GETIMPORT                        R9 K5 [string.sub]
       28 CALL                             R9 3 1
       29 RETURN                           R8 2
       30 FORGLOOP                         R2 2 ; [-23]
       32 LOADNIL                          R2
       33 LOADNIL                          R3
       34 RETURN                           R2 2

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["normalize"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 MOVE                             R0 R2
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["matchSuffix"]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 2
       11 JUMPIFEQKNIL                     R2 ; [+3]
       13 JUMPIFNOTEQKNIL                  R3 ; [+5]
       15 DUPTABLE                         R4 K3 [{"Color"}]
       16 SETTABLEKS                       R0 R4 K2 ["Color"]
       18 RETURN                           R4 1
       19 NEWTABLE                         R4 0 0
       21 MOVE                             R5 R1
       22 LOADNIL                          R6
       23 LOADNIL                          R7
       24 FORGPREP                         R5
       25 GETUPVAL                         R10 0
       26 GETTABLEKS                       R10 R10 K0 ["normalize"]
       28 MOVE                             R11 R9
       29 CALL                             R10 1 1
       30 MOVE                             R9 R10
       31 JUMPIFEQ                         R9 R0 ; [+18]
       33 LOADN                            R12 1
       34 LENGTH                           R13 R3
       35 FASTCALL3                        STRING_SUB R9 R12 R13
       37 MOVE                             R11 R9
       38 GETIMPORT                        R10 K6 [string.sub]
       40 CALL                             R10 3 1
       41 JUMPIFNOTEQ                      R10 R3 ; [+8]
       43 GETUPVAL                         R10 1
       44 GETTABLEKS                       R10 R10 K1 ["matchSuffix"]
       46 MOVE                             R11 R9
       47 CALL                             R10 1 2
       48 JUMPIFNOT                        R10 ; [+1]
       49 SETTABLE                         R9 R4 R10
       50 FORGLOOP                         R5 2 ; [-26]
       52 SETTABLE                         R0 R4 R2
       53 RETURN                           R4 1

PROTO_3:
        0 JUMPIFNOTEQKS                    R1 K0 ["Color"] ; [+6]
        2 GETTABLEKS                       R2 R0 K1 ["ColorMapContent"]
        4 GETTABLEKS                       R2 R2 K2 ["Uri"]
        6 RETURN                           R2 1
        7 JUMPIFNOTEQKS                    R1 K3 ["Metal"] ; [+6]
        9 GETTABLEKS                       R2 R0 K4 ["MetalnessMapContent"]
       11 GETTABLEKS                       R2 R2 K2 ["Uri"]
       13 RETURN                           R2 1
       14 JUMPIFNOTEQKS                    R1 K5 ["Rough"] ; [+6]
       16 GETTABLEKS                       R2 R0 K6 ["RoughnessMapContent"]
       18 GETTABLEKS                       R2 R2 K2 ["Uri"]
       20 RETURN                           R2 1
       21 JUMPIFNOTEQKS                    R1 K7 ["Normal"] ; [+6]
       23 GETTABLEKS                       R2 R0 K8 ["NormalMapContent"]
       25 GETTABLEKS                       R2 R2 K2 ["Uri"]
       27 RETURN                           R2 1
       28 JUMPIFNOTEQKS                    R1 K9 ["Emissive"] ; [+14]
       30 GETUPVAL                         R2 0
       31 CALL                             R2 0 1
       32 JUMPIF                           R2 ; [+5]
       33 LOADK                            R4 K10 ["SurfaceAppearance"]
       34 NAMECALL                         R2 R0 K11 ["IsA"]
       36 CALL                             R2 2 1
       37 JUMPIFNOT                        R2 ; [+5]
       38 GETTABLEKS                       R2 R0 K12 ["EmissiveMaskContent"]
       40 GETTABLEKS                       R2 R2 K2 ["Uri"]
       42 RETURN                           R2 1
       43 LOADNIL                          R2
       44 RETURN                           R2 1

PROTO_4:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 JUMPIFNOTEQKS                    R5 K0 ["Color"] ; [+15]
        6 GETIMPORT                        R7 K3 [Content.fromUri]
        8 GETUPVAL                         R8 0
        9 GETTABLEKS                       R8 R8 K4 ["buildAssetUri"]
       11 GETTABLEKS                       R9 R6 K5 ["assetId"]
       13 GETTABLEKS                       R10 R6 K6 ["versionNumber"]
       15 CALL                             R8 2 -1
       16 CALL                             R7 -1 1
       17 SETTABLEKS                       R7 R0 K7 ["ColorMapContent"]
       19 JUMP                             ; [+76]
       20 JUMPIFNOTEQKS                    R5 K8 ["Metal"] ; [+15]
       22 GETIMPORT                        R7 K3 [Content.fromUri]
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K4 ["buildAssetUri"]
       27 GETTABLEKS                       R9 R6 K5 ["assetId"]
       29 GETTABLEKS                       R10 R6 K6 ["versionNumber"]
       31 CALL                             R8 2 -1
       32 CALL                             R7 -1 1
       33 SETTABLEKS                       R7 R0 K9 ["MetalnessMapContent"]
       35 JUMP                             ; [+60]
       36 JUMPIFNOTEQKS                    R5 K10 ["Rough"] ; [+15]
       38 GETIMPORT                        R7 K3 [Content.fromUri]
       40 GETUPVAL                         R8 0
       41 GETTABLEKS                       R8 R8 K4 ["buildAssetUri"]
       43 GETTABLEKS                       R9 R6 K5 ["assetId"]
       45 GETTABLEKS                       R10 R6 K6 ["versionNumber"]
       47 CALL                             R8 2 -1
       48 CALL                             R7 -1 1
       49 SETTABLEKS                       R7 R0 K11 ["RoughnessMapContent"]
       51 JUMP                             ; [+44]
       52 JUMPIFNOTEQKS                    R5 K12 ["Normal"] ; [+15]
       54 GETIMPORT                        R7 K3 [Content.fromUri]
       56 GETUPVAL                         R8 0
       57 GETTABLEKS                       R8 R8 K4 ["buildAssetUri"]
       59 GETTABLEKS                       R9 R6 K5 ["assetId"]
       61 GETTABLEKS                       R10 R6 K6 ["versionNumber"]
       63 CALL                             R8 2 -1
       64 CALL                             R7 -1 1
       65 SETTABLEKS                       R7 R0 K13 ["NormalMapContent"]
       67 JUMP                             ; [+28]
       68 JUMPIFNOTEQKS                    R5 K14 ["Emissive"] ; [+27]
       70 GETUPVAL                         R7 1
       71 CALL                             R7 0 1
       72 JUMPIF                           R7 ; [+5]
       73 LOADK                            R9 K15 ["SurfaceAppearance"]
       74 NAMECALL                         R7 R0 K16 ["IsA"]
       76 CALL                             R7 2 1
       77 JUMPIFNOT                        R7 ; [+14]
       78 GETIMPORT                        R7 K3 [Content.fromUri]
       80 GETUPVAL                         R8 0
       81 GETTABLEKS                       R8 R8 K4 ["buildAssetUri"]
       83 GETTABLEKS                       R9 R6 K5 ["assetId"]
       85 GETTABLEKS                       R10 R6 K6 ["versionNumber"]
       87 CALL                             R8 2 -1
       88 CALL                             R7 -1 1
       89 SETTABLEKS                       R7 R0 K17 ["EmissiveMaskContent"]
       91 JUMP                             ; [+4]
       92 GETIMPORT                        R7 K19 [warn]
       94 LOADK                            R8 K20 ["Reimport: did not apply emissive mask to Decal"]
       95 CALL                             R7 1 0
       96 FORGLOOP                         R2 2 ; [-93]
       98 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ReimportPlugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Lib"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["AssetUri"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Lib"]
       20 GETTABLEKS                       R3 R3 K9 ["Reimport"]
       22 GETTABLEKS                       R3 R3 K10 ["Path"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETIMPORT                        R4 K1 [script]
       29 GETTABLEKS                       R4 R4 K11 ["Parent"]
       31 GETTABLEKS                       R4 R4 K12 ["Types"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K13 ["Flags"]
       38 GETTABLEKS                       R5 R5 K14 ["GetFFlagReimportDecalEmissiveMask"]
       40 CALL                             R4 1 1
       41 NEWTABLE                         R5 4 0
       43 DUPTABLE                         R6 K20 [{"Color", "Metal", "Rough", "Normal", "Emissive"}]
       44 NEWTABLE                         R7 0 10
       46 LOADK                            R8 K21 ["diffuse"]
       47 LOADK                            R9 K22 ["diff"]
       48 LOADK                            R10 K23 ["albedo"]
       49 LOADK                            R11 K24 ["base"]
       50 LOADK                            R12 K25 ["col"]
       51 LOADK                            R13 K26 ["color"]
       52 LOADK                            R14 K27 ["alb"]
       53 LOADK                            R15 K28 ["colormap"]
       54 LOADK                            R16 K29 ["diffusemap"]
       55 LOADK                            R17 K30 ["albedomap"]
       56 SETLIST                          R7 R8 10 [1]
       58 SETTABLEKS                       R7 R6 K15 ["Color"]
       60 NEWTABLE                         R7 0 7
       62 LOADK                            R8 K31 ["metallic"]
       63 LOADK                            R9 K32 ["metalness"]
       64 LOADK                            R10 K33 ["metal"]
       65 LOADK                            R11 K34 ["mtl"]
       66 LOADK                            R12 K35 ["met"]
       67 LOADK                            R13 K36 ["metalmap"]
       68 LOADK                            R14 K37 ["metalnessmap"]
       69 SETLIST                          R7 R8 7 [1]
       71 SETTABLEKS                       R7 R6 K16 ["Metal"]
       73 NEWTABLE                         R7 0 5
       75 LOADK                            R8 K38 ["roughness"]
       76 LOADK                            R9 K39 ["rough"]
       77 LOADK                            R10 K40 ["rgh"]
       78 LOADK                            R11 K41 ["roughmap"]
       79 LOADK                            R12 K42 ["roughnessmap"]
       80 SETLIST                          R7 R8 5 [1]
       82 SETTABLEKS                       R7 R6 K17 ["Rough"]
       84 NEWTABLE                         R7 0 6
       86 LOADK                            R8 K43 ["normal"]
       87 LOADK                            R9 K44 ["nor"]
       88 LOADK                            R10 K45 ["nrm"]
       89 LOADK                            R11 K46 ["nrml"]
       90 LOADK                            R12 K47 ["norm"]
       91 LOADK                            R13 K48 ["normalmap"]
       92 SETLIST                          R7 R8 6 [1]
       94 SETTABLEKS                       R7 R6 K18 ["Normal"]
       96 NEWTABLE                         R7 0 11
       98 LOADK                            R8 K49 ["emissive"]
       99 LOADK                            R9 K50 ["emission"]
      100 LOADK                            R10 K51 ["emiss"]
      101 LOADK                            R11 K52 ["emit"]
      102 LOADK                            R12 K53 ["glow"]
      103 LOADK                            R13 K54 ["illum"]
      104 LOADK                            R14 K55 ["selfillum"]
      105 LOADK                            R15 K56 ["light"]
      106 LOADK                            R16 K57 ["luminance"]
      107 LOADK                            R17 K58 ["emissivemask"]
      108 LOADK                            R18 K59 ["emissivemap"]
      109 SETLIST                          R7 R8 11 [1]
      111 SETTABLEKS                       R7 R6 K19 ["Emissive"]
      113 LOADNIL                          R7
      114 NEWCLOSURE                       R8 P0
      115 CAPTURE                          REF R7
      116 CAPTURE                          VAL R6
      117 DUPCLOSURE                       R9 K60 [PROTO_1]
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R8
      120 SETTABLEKS                       R9 R5 K61 ["matchSuffix"]
      122 DUPCLOSURE                       R9 K62 [PROTO_2]
      123 CAPTURE                          VAL R2
      124 CAPTURE                          VAL R5
      125 SETTABLEKS                       R9 R5 K63 ["findMaps"]
      127 DUPCLOSURE                       R9 K64 [PROTO_3]
      128 CAPTURE                          VAL R4
      129 SETTABLEKS                       R9 R5 K65 ["getMapUri"]
      131 DUPCLOSURE                       R9 K66 [PROTO_4]
      132 CAPTURE                          VAL R1
      133 CAPTURE                          VAL R4
      134 SETTABLEKS                       R9 R5 K67 ["setMaps"]
      136 CLOSEUPVALS                      R7
      137 RETURN                           R5 1
