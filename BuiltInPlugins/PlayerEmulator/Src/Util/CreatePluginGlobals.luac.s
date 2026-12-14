MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Rodux"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETIMPORT                        R4 K4 [require]
       27 GETTABLEKS                       R5 R0 K5 ["Packages"]
       29 GETTABLEKS                       R5 R5 K9 ["Http"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K4 [require]
       34 GETTABLEKS                       R6 R0 K10 ["Src"]
       36 GETTABLEKS                       R6 R6 K8 ["ContextServices"]
       38 GETTABLEKS                       R6 R6 K11 ["NetworkingContext"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K4 [require]
       43 GETTABLEKS                       R7 R0 K10 ["Src"]
       45 GETTABLEKS                       R7 R7 K12 ["Resources"]
       47 GETTABLEKS                       R7 R7 K13 ["MakeTheme"]
       49 CALL                             R6 1 1
       50 GETTABLEKS                       R7 R0 K10 ["Src"]
       52 GETTABLEKS                       R7 R7 K12 ["Resources"]
       54 GETTABLEKS                       R7 R7 K14 ["SourceStrings"]
       56 GETTABLEKS                       R8 R0 K10 ["Src"]
       58 GETTABLEKS                       R8 R8 K12 ["Resources"]
       60 GETTABLEKS                       R8 R8 K15 ["LocalizedStrings"]
       62 GETIMPORT                        R9 K4 [require]
       64 GETTABLEKS                       R10 R0 K10 ["Src"]
       66 GETTABLEKS                       R10 R10 K16 ["Reducers"]
       68 GETTABLEKS                       R10 R10 K17 ["createMainReducer"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K4 [require]
       73 GETTABLEKS                       R11 R0 K10 ["Src"]
       75 GETTABLEKS                       R11 R11 K18 ["Util"]
       77 GETTABLEKS                       R11 R11 K19 ["DebugFlags"]
       79 CALL                             R10 1 1
       80 GETTABLEKS                       R11 R3 K20 ["Localization"]
       82 GETTABLEKS                       R11 R11 K21 ["new"]
       84 DUPTABLE                         R12 K27 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "PlayerEmulator", ["overrideLocaleId"]}]
       85 SETTABLEKS                       R7 R12 K22 ["stringResourceTable"]
       87 SETTABLEKS                       R8 R12 K23 ["translationResourceTable"]
       89 GETTABLEKS                       R14 R10 K28 ["RunningUnderCLI"]
       91 CALL                             R14 0 1
       92 JUMPIFNOT                        R14 ; [+2]
       93 LOADK                            R13 K29 ["en-us"]
       94 JUMP                             ; [+1]
       95 LOADNIL                          R13
       96 SETTABLEKS                       R13 R12 K26 ["overrideLocaleId"]
       98 CALL                             R11 1 1
       99 GETTABLEKS                       R12 R1 K30 ["Store"]
      101 GETTABLEKS                       R12 R12 K21 ["new"]
      103 MOVE                             R13 R9
      104 CALL                             R13 0 1
      105 LOADNIL                          R14
      106 NEWTABLE                         R15 0 1
      108 GETTABLEKS                       R16 R1 K31 ["thunkMiddleware"]
      110 SETLIST                          R15 R16 1 [1]
      112 CALL                             R12 3 1
      113 GETTABLEKS                       R13 R4 K32 ["Networking"]
      115 GETTABLEKS                       R13 R13 K21 ["new"]
      117 DUPTABLE                         R14 K37 [{["isInternal"] = True, ["loggingLevel"] = 0}]
      118 CALL                             R13 1 1
      119 DUPTABLE                         R14 K42 [{"theme", "localization", "store", "networking"}]
      120 MOVE                             R15 R6
      121 CALL                             R15 0 1
      122 SETTABLEKS                       R15 R14 K38 ["theme"]
      124 SETTABLEKS                       R11 R14 K39 ["localization"]
      126 GETTABLEKS                       R15 R3 K30 ["Store"]
      128 GETTABLEKS                       R15 R15 K21 ["new"]
      130 MOVE                             R16 R12
      131 CALL                             R15 1 1
      132 SETTABLEKS                       R15 R14 K40 ["store"]
      134 GETTABLEKS                       R15 R5 K21 ["new"]
      136 MOVE                             R16 R13
      137 CALL                             R15 1 1
      138 SETTABLEKS                       R15 R14 K41 ["networking"]
      140 RETURN                           R14 1
