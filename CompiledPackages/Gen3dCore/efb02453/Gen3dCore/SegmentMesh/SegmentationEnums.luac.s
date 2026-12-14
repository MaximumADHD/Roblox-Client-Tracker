MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K4 [{[1] = "text", ["Image"] = "image"}]
        2 DUPTABLE                         R1 K9 [{["Functional"] = "functional", ["Material"] = "material"}]
        3 DUPTABLE                         R2 K16 [{["Auto"] = "auto", ["None"] = "none", ["Explicit"] = "explicit"}]
        4 NEWTABLE                         R3 0 3
        6 GETTABLEKS                       R4 R2 K10 ["Auto"]
        8 GETTABLEKS                       R5 R2 K12 ["None"]
       10 GETTABLEKS                       R6 R2 K14 ["Explicit"]
       12 SETLIST                          R3 R4 3 [1]
       14 DUPTABLE                         R4 K23 [{["None"] = "none", ["User"] = "user", ["Schema"] = "schema", ["Freeform"] = "freeform"}]
       15 DUPTABLE                         R5 K29 [{"PromptMode", "SegmentationMode", "SegmentationArg", "SegmentationArgValues", "SuggestedSegmentation"}]
       16 SETTABLEKS                       R0 R5 K24 ["PromptMode"]
       18 SETTABLEKS                       R1 R5 K25 ["SegmentationMode"]
       20 SETTABLEKS                       R2 R5 K26 ["SegmentationArg"]
       22 SETTABLEKS                       R3 R5 K27 ["SegmentationArgValues"]
       24 SETTABLEKS                       R4 R5 K28 ["SuggestedSegmentation"]
       26 RETURN                           R5 1
