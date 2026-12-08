MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Services"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R1 R1 K9 ["StudioService"]
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K7 ["Util"]
       24 GETTABLEKS                       R3 R3 K8 ["Services"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R2 R2 K10 ["StudioUserService"]
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K6 ["Src"]
       33 GETTABLEKS                       R4 R4 K11 ["Types"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K7 ["Util"]
       42 GETTABLEKS                       R5 R5 K12 ["Foundation"]
       44 CALL                             R4 1 1
       45 GETTABLEKS                       R4 R4 K13 ["Enums"]
       47 GETTABLEKS                       R4 R4 K14 ["IconName"]
       49 GETTABLEKS                       R5 R0 K6 ["Src"]
       51 GETTABLEKS                       R5 R5 K15 ["Components"]
       53 GETTABLEKS                       R6 R0 K6 ["Src"]
       55 GETTABLEKS                       R6 R6 K12 ["Foundation"]
       57 GETTABLEKS                       R6 R6 K15 ["Components"]
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R6 K16 ["HomePage"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R6 K17 ["ExperiencesPage"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R6 K18 ["TemplatesPage"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R6 K19 ["ArchivePage"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K5 [require]
       81 GETTABLEKS                       R12 R6 K20 ["RecentsPage"]
       83 CALL                             R11 1 1
       84 GETIMPORT                        R12 K5 [require]
       86 GETTABLEKS                       R13 R0 K6 ["Src"]
       88 GETTABLEKS                       R13 R13 K21 ["SharedFlags"]
       90 GETTABLEKS                       R13 R13 K22 ["getFFlagLuaStartPageStudioTestTemplates"]
       92 CALL                             R12 1 1
       93 CALL                             R12 0 1
       94 JUMPIFNOT                        R12 ; [+13]
       95 GETTABLEKS                       R14 R2 K23 ["IsLoggedIn"]
       97 JUMPIFNOT                        R14 ; [+10]
       98 NAMECALL                         R14 R1 K24 ["HasInternalPermission"]
      100 CALL                             R14 1 1
      101 JUMPIFNOT                        R14 ; [+6]
      102 GETIMPORT                        R13 K5 [require]
      104 GETTABLEKS                       R14 R5 K25 ["TestTemplatesPage"]
      106 CALL                             R13 1 1
      107 JUMP                             ; [+1]
      108 LOADNIL                          R13
      109 NEWTABLE                         R14 0 5
      111 DUPTABLE                         R15 K34 [{["TextKey"] = "PageMenu.Recents", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Recent.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/RecentFilled.png", ["NavIcon"]}]
      112 SETTABLEKS                       R11 R15 K28 ["PageComponent"]
      114 GETTABLEKS                       R16 R4 K35 ["ClockSpinReverse"]
      116 SETTABLEKS                       R16 R15 K33 ["NavIcon"]
      118 DUPTABLE                         R16 K39 [{["TextKey"] = "PageMenu.Home", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Home.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/HomeFilled.png", ["NavIcon"]}]
      119 SETTABLEKS                       R7 R16 K28 ["PageComponent"]
      121 GETTABLEKS                       R17 R4 K40 ["House"]
      123 SETTABLEKS                       R17 R16 K33 ["NavIcon"]
      125 DUPTABLE                         R17 K44 [{["TextKey"] = "PageMenu.Experiences", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Experience.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/ExperienceFilled.png", ["NavIcon"]}]
      126 SETTABLEKS                       R8 R17 K28 ["PageComponent"]
      128 GETTABLEKS                       R18 R4 K45 ["Folder"]
      130 SETTABLEKS                       R18 R17 K33 ["NavIcon"]
      132 DUPTABLE                         R18 K49 [{["TextKey"] = "PageMenu.Templates", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Template.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/TemplateFill.png", ["NavIcon"]}]
      133 SETTABLEKS                       R9 R18 K28 ["PageComponent"]
      135 GETTABLEKS                       R19 R4 K50 ["FourRectanglesMasonGrid"]
      137 SETTABLEKS                       R19 R18 K33 ["NavIcon"]
      139 DUPTABLE                         R19 K54 [{["TextKey"] = "PageMenu.Archive", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Archive.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/ArchiveFilled.png", ["NavIcon"]}]
      140 SETTABLEKS                       R10 R19 K28 ["PageComponent"]
      142 GETTABLEKS                       R20 R4 K55 ["FileBox"]
      144 SETTABLEKS                       R20 R19 K33 ["NavIcon"]
      146 SETLIST                          R14 R15 5 [1]
      148 JUMPIFNOT                        R13 ; [+13]
      149 DUPTABLE                         R17 K58 [{["TextKey"] = "PageMenu.TestTemplates", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Shared/Ribbon/Dark/Medium/RibbonCodeSnippet.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Shared/Ribbon/Dark/Medium/RibbonCodeSnippet.png", ["NavIcon"]}]
      150 SETTABLEKS                       R13 R17 K28 ["PageComponent"]
      152 GETTABLEKS                       R18 R4 K59 ["SquareCode"]
      154 SETTABLEKS                       R18 R17 K33 ["NavIcon"]
      156 FASTCALL2                        TABLE_INSERT R14 R17 ; [+4]
      158 MOVE                             R16 R14
      159 GETIMPORT                        R15 K62 [table.insert]
      161 CALL                             R15 2 0
      162 RETURN                           R14 1
