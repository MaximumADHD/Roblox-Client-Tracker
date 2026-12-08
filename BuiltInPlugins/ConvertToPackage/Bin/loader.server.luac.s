PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnOpenConvertToPackagePlugin"]
        3 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["defineLuaFlags"]
        9 CALL                             R0 1 0
       10 GETIMPORT                        R0 K3 [script]
       12 GETTABLEKS                       R0 R0 K4 ["Parent"]
       14 GETTABLEKS                       R0 R0 K4 ["Parent"]
       16 GETIMPORT                        R1 K1 [require]
       18 GETTABLEKS                       R2 R0 K6 ["Packages"]
       20 GETTABLEKS                       R2 R2 K7 ["TestLoader"]
       22 CALL                             R1 1 1
       23 GETTABLEKS                       R2 R1 K8 ["getDebugFlags"]
       25 LOADK                            R3 K9 ["ConvertToPackage"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R2 R2 K10 ["RunUnitTests"]
       29 JUMPIFNOT                        R2 ; [+5]
       30 GETIMPORT                        R2 K12 [_G]
       32 LOADB                            R3 1
       33 SETTABLEKS                       R3 R2 K13 ["__ROACT_17_COMPAT_LEGACY_ROOT__"]
       35 GETTABLEKS                       R2 R1 K14 ["launch"]
       37 LOADK                            R3 K9 ["ConvertToPackage"]
       38 GETTABLEKS                       R4 R0 K15 ["Src"]
       40 CALL                             R2 2 0
       41 GETTABLEKS                       R2 R1 K16 ["isCli"]
       43 CALL                             R2 0 1
       44 JUMPIFNOT                        R2 ; [+1]
       45 RETURN                           R0 0
       46 GETIMPORT                        R2 K1 [require]
       48 GETTABLEKS                       R3 R0 K15 ["Src"]
       50 GETTABLEKS                       R3 R3 K17 ["Util"]
       52 GETTABLEKS                       R3 R3 K18 ["DebugFlags"]
       54 CALL                             R2 1 1
       55 GETTABLEKS                       R3 R2 K19 ["runningUnderCli"]
       57 CALL                             R3 0 1
       58 JUMPIFNOT                        R3 ; [+1]
       59 RETURN                           R0 0
       60 GETIMPORT                        R3 K1 [require]
       62 GETTABLEKS                       R4 R0 K6 ["Packages"]
       64 GETTABLEKS                       R4 R4 K20 ["PluginLoader"]
       66 CALL                             R3 1 1
       67 GETTABLEKS                       R4 R3 K21 ["PluginLoaderBuilder"]
       69 GETTABLEKS                       R5 R0 K15 ["Src"]
       71 GETTABLEKS                       R5 R5 K22 ["Resources"]
       73 GETTABLEKS                       R5 R5 K23 ["SourceStrings"]
       75 GETTABLEKS                       R6 R0 K15 ["Src"]
       77 GETTABLEKS                       R6 R6 K22 ["Resources"]
       79 GETTABLEKS                       R6 R6 K24 ["LocalizedStrings"]
       81 GETIMPORT                        R8 K27 [game]
       83 LOADK                            R10 K28 ["PackageUIService"]
       84 NAMECALL                         R8 R8 K29 ["GetService"]
       86 CALL                             R8 2 1
       87 ORK                              R7 R8 K25 []
       88 DUPTABLE                         R8 K39 [{["plugin"], ["pluginName"] = "ConvertToPackage", ["translationResourceTable"], ["fallbackResourceTable"], ["overrideLocaleId"] = , ["localizationNamespace"] = , ["noToolbar"] = True, ["extraTriggers"]}]
       89 GETIMPORT                        R9 K40 [plugin]
       91 SETTABLEKS                       R9 R8 K30 ["plugin"]
       93 SETTABLEKS                       R6 R8 K32 ["translationResourceTable"]
       95 SETTABLEKS                       R5 R8 K33 ["fallbackResourceTable"]
       97 NEWTABLE                         R9 1 0
       99 DUPCLOSURE                       R11 K41 [PROTO_0]
      100 CAPTURE                          VAL R7
      101 ORK                              R10 R11 K25 []
      102 SETTABLEKS                       R10 R9 K42 ["PackageUIService.OnOpenConvertToPackagePlugin"]
      104 SETTABLEKS                       R9 R8 K38 ["extraTriggers"]
      106 GETTABLEKS                       R9 R4 K43 ["build"]
      108 MOVE                             R10 R8
      109 CALL                             R9 1 1
      110 GETTABLEKS                       R10 R9 K44 ["pluginLoader"]
      112 NAMECALL                         R10 R10 K45 ["waitForUserInteraction"]
      114 CALL                             R10 1 1
      115 JUMPIF                           R10 ; [+1]
      116 RETURN                           R0 0
      117 GETIMPORT                        R11 K1 [require]
      119 GETIMPORT                        R12 K3 [script]
      121 GETTABLEKS                       R12 R12 K4 ["Parent"]
      123 GETTABLEKS                       R12 R12 K46 ["main"]
      125 CALL                             R11 1 1
      126 MOVE                             R12 R11
      127 GETIMPORT                        R13 K40 [plugin]
      129 MOVE                             R14 R9
      130 CALL                             R12 2 0
      131 RETURN                           R0 0
