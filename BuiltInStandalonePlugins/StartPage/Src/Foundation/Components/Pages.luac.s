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
       94 GETIMPORT                        R13 K5 [require]
       96 GETTABLEKS                       R14 R0 K6 ["Src"]
       98 GETTABLEKS                       R14 R14 K21 ["SharedFlags"]
      100 GETTABLEKS                       R14 R14 K23 ["getFFlagStudioStartPageMcpPermissions"]
      102 CALL                             R13 1 1
      103 CALL                             R13 0 1
      104 GETIMPORT                        R14 K5 [require]
      106 GETTABLEKS                       R15 R0 K6 ["Src"]
      108 GETTABLEKS                       R15 R15 K21 ["SharedFlags"]
      110 GETTABLEKS                       R15 R15 K24 ["getEngineFeatureStudioAssistantPermissionsDefaultGrant"]
      112 CALL                             R14 1 1
      113 CALL                             R14 0 1
      114 JUMPIFNOT                        R12 ; [+13]
      115 GETTABLEKS                       R16 R2 K25 ["IsLoggedIn"]
      117 JUMPIFNOT                        R16 ; [+10]
      118 NAMECALL                         R16 R1 K26 ["HasInternalPermission"]
      120 CALL                             R16 1 1
      121 JUMPIFNOT                        R16 ; [+6]
      122 GETIMPORT                        R15 K5 [require]
      124 GETTABLEKS                       R16 R5 K27 ["TestTemplatesPage"]
      126 CALL                             R15 1 1
      127 JUMP                             ; [+1]
      128 LOADNIL                          R15
      129 NEWTABLE                         R16 0 5
      131 DUPTABLE                         R17 K36 [{["TextKey"] = "PageMenu.Recents", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Recent.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/RecentFilled.png", ["NavIcon"]}]
      132 SETTABLEKS                       R11 R17 K30 ["PageComponent"]
      134 GETTABLEKS                       R18 R4 K37 ["ClockSpinReverse"]
      136 SETTABLEKS                       R18 R17 K35 ["NavIcon"]
      138 DUPTABLE                         R18 K41 [{["TextKey"] = "PageMenu.Home", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Home.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/HomeFilled.png", ["NavIcon"]}]
      139 SETTABLEKS                       R7 R18 K30 ["PageComponent"]
      141 GETTABLEKS                       R19 R4 K42 ["House"]
      143 SETTABLEKS                       R19 R18 K35 ["NavIcon"]
      145 DUPTABLE                         R19 K46 [{["TextKey"] = "PageMenu.Experiences", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Experience.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/ExperienceFilled.png", ["NavIcon"]}]
      146 SETTABLEKS                       R8 R19 K30 ["PageComponent"]
      148 GETTABLEKS                       R20 R4 K47 ["Folder"]
      150 SETTABLEKS                       R20 R19 K35 ["NavIcon"]
      152 DUPTABLE                         R20 K51 [{["TextKey"] = "PageMenu.Templates", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Template.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/TemplateFill.png", ["NavIcon"]}]
      153 SETTABLEKS                       R9 R20 K30 ["PageComponent"]
      155 GETTABLEKS                       R21 R4 K52 ["FourRectanglesMasonGrid"]
      157 SETTABLEKS                       R21 R20 K35 ["NavIcon"]
      159 DUPTABLE                         R21 K56 [{["TextKey"] = "PageMenu.Archive", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/Archive.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Lua/StartPage/Dark/Large/ArchiveFilled.png", ["NavIcon"]}]
      160 SETTABLEKS                       R10 R21 K30 ["PageComponent"]
      162 GETTABLEKS                       R22 R4 K57 ["FileBox"]
      164 SETTABLEKS                       R22 R21 K35 ["NavIcon"]
      166 SETLIST                          R16 R17 5 [1]
      168 JUMPIFNOT                        R15 ; [+13]
      169 DUPTABLE                         R19 K60 [{["TextKey"] = "PageMenu.TestTemplates", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Shared/Ribbon/Dark/Medium/RibbonCodeSnippet.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Shared/Ribbon/Dark/Medium/RibbonCodeSnippet.png", ["NavIcon"]}]
      170 SETTABLEKS                       R15 R19 K30 ["PageComponent"]
      172 GETTABLEKS                       R20 R4 K61 ["SquareCode"]
      174 SETTABLEKS                       R20 R19 K35 ["NavIcon"]
      176 FASTCALL2                        TABLE_INSERT R16 R19 ; [+4]
      178 MOVE                             R18 R16
      179 GETIMPORT                        R17 K64 [table.insert]
      181 CALL                             R17 2 0
      182 JUMPIFNOT                        R13 ; [+15]
      183 JUMPIFNOT                        R14 ; [+14]
      184 DUPTABLE                         R19 K67 [{["TextKey"] = "PageMenu.BackgroundAgents", ["PageComponent"], ["Icon"] = "rbxasset://studio_svg_textures/Shared/WidgetIcons/Dark/Large/CommandBar.png", ["ActiveIcon"] = "rbxasset://studio_svg_textures/Shared/WidgetIcons/Dark/Large/CommandBar.png"}]
      185 GETIMPORT                        R20 K5 [require]
      187 GETTABLEKS                       R21 R6 K68 ["McpPermissionsPage"]
      189 CALL                             R20 1 1
      190 SETTABLEKS                       R20 R19 K30 ["PageComponent"]
      192 FASTCALL2                        TABLE_INSERT R16 R19 ; [+4]
      194 MOVE                             R18 R16
      195 GETIMPORT                        R17 K64 [table.insert]
      197 CALL                             R17 2 0
      198 RETURN                           R16 1
