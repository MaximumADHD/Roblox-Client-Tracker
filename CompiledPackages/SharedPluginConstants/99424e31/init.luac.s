MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["plugins"]
        7 GETTABLEKS                       R1 R1 K5 ["AnimatedImageImporter"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["plugins"]
       16 GETTABLEKS                       R2 R2 K6 ["AssetManager"]
       18 CALL                             R1 1 1
       19 DUPTABLE                         R2 K31 [{["SHOW_TOOLBOX_PLUGINS_EVENT"] = "ShowToolboxPlugins", ["SHOW_TOOLBOX_OPEN_MODELS_AND_SEARCH_EVENT"] = "OpenToolboxModelTabAndSearch", ["SHOW_MATERIAL_MANAGER_PLUGIN_EVENT"] = "ShowMaterialManagerPlugin", ["SHOW_MATERIAL_GENERATOR_PLUGIN_EVENT"] = "ShowMaterialGeneratorPlugin", ["LOAD_MATERIAL_GENERATOR"] = "LoadMaterialGenerator", ["MATERIAL_GENERATOR_READY"] = "MaterialGeneratorReady", ["MATERIAL_GENERATOR_ENABLED"] = "MaterialGeneratorEnabled", ["MATERIAL_MANAGER_ENABLED"] = "MaterialManagerEnabled", ["DEFAULT_STUDIO_THEME_NAME"] = "Dark", ["REIMPORT"], ["ASSET_MANAGER"], ["TERRAIN"], ["CONTENT_EDIT"], ["TEXT_DOCUMENT_ASSET_EDITOR"], ["ANIMATED_IMAGE_IMPORTER"]}]
       20 GETIMPORT                        R3 K1 [require]
       22 GETIMPORT                        R4 K3 [script]
       24 GETTABLEKS                       R4 R4 K4 ["plugins"]
       26 GETTABLEKS                       R4 R4 K32 ["Reimport"]
       28 CALL                             R3 1 1
       29 SETTABLEKS                       R3 R2 K25 ["REIMPORT"]
       31 SETTABLEKS                       R1 R2 K26 ["ASSET_MANAGER"]
       33 GETIMPORT                        R3 K1 [require]
       35 GETIMPORT                        R4 K3 [script]
       37 GETTABLEKS                       R4 R4 K4 ["plugins"]
       39 GETTABLEKS                       R4 R4 K33 ["Terrain"]
       41 CALL                             R3 1 1
       42 SETTABLEKS                       R3 R2 K27 ["TERRAIN"]
       44 GETIMPORT                        R3 K1 [require]
       46 GETIMPORT                        R4 K3 [script]
       48 GETTABLEKS                       R4 R4 K4 ["plugins"]
       50 GETTABLEKS                       R4 R4 K34 ["ContentEdit"]
       52 CALL                             R3 1 1
       53 SETTABLEKS                       R3 R2 K28 ["CONTENT_EDIT"]
       55 GETIMPORT                        R3 K1 [require]
       57 GETIMPORT                        R4 K3 [script]
       59 GETTABLEKS                       R4 R4 K4 ["plugins"]
       61 GETTABLEKS                       R4 R4 K35 ["TextDocumentAssetEditor"]
       63 CALL                             R3 1 1
       64 SETTABLEKS                       R3 R2 K29 ["TEXT_DOCUMENT_ASSET_EDITOR"]
       66 SETTABLEKS                       R0 R2 K30 ["ANIMATED_IMAGE_IMPORTER"]
       68 RETURN                           R2 1
