MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K2 [{"StatusLabel", "StatusCallout"}]
        2 DUPTABLE                         R1 K21 [{["Container"] = "loading-skeleton-status-label", ["Message"] = "loading-skeleton-status-message", ["Close"] = "loading-skeleton-status-close", ["Revert"] = "loading-skeleton-status-revert", ["Action"] = "loading-skeleton-status-action", ["Corner"] = "loading-skeleton-status-corner", ["Details"] = "loading-skeleton-status-details", ["Step"] = "loading-skeleton-status-step", ["Cancel"] = "loading-skeleton-status-cancel"}]
        3 SETTABLEKS                       R1 R0 K0 ["StatusLabel"]
        5 DUPTABLE                         R1 K32 [{["Container"] = "loading-skeleton-status-callout", ["Message"] = "loading-skeleton-status-callout-message", ["Icon"] = "loading-skeleton-status-callout-icon", ["Spinner"] = "loading-skeleton-status-callout-spinner", ["Caret"] = "loading-skeleton-status-callout-caret", ["Actions"] = "loading-skeleton-status-callout-actions"}]
        6 SETTABLEKS                       R1 R0 K1 ["StatusCallout"]
        8 RETURN                           R0 1
