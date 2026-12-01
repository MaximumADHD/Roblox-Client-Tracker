PROTO_0:
        0 GETIMPORT                        R0 K2 [DockWidgetPluginGuiInfo.new]
        2 GETIMPORT                        R1 K6 [Enum.InitialDockState.Right]
        4 LOADB                            R2 0
        5 LOADB                            R3 0
        6 LOADN                            R4 640
        7 LOADN                            R5 480
        8 LOADN                            R6 250
        9 LOADN                            R7 200
       10 CALL                             R0 7 -1
       11 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K13 [{[1] = "ControlsEmulator", ["TOOLBAR_NAME"] = "ControlsEmulatorToolbar", ["BUTTON_NAME"] = "ControlsEmulatorButton", ["BUTTON_ICON"] = "rbxlocaltheme://Controller", ["CLICKABLE_WHEN_VIEWPORT_HIDDEN"] = True, ["Z_INDEX_BEHAVIOR"], ["ANDROID_TV_1080_EMULATED_DEVICE_ID"] = "android_tv_1080"}]
        2 GETIMPORT                        R1 K17 [Enum.ZIndexBehavior.Sibling]
        4 SETTABLEKS                       R1 R0 K10 ["Z_INDEX_BEHAVIOR"]
        6 DUPCLOSURE                       R1 K18 [PROTO_0]
        7 SETTABLEKS                       R1 R0 K19 ["newDockWidgetGuiInfo"]
        9 RETURN                           R0 1
