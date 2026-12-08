PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["pluginEnabled"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADK                            R1 K1 ["stayUnloaded"]
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K2 ["dataModel"]
        7 JUMPIFNOTEQKS                    R1 K3 ["Edit"] ; [+3]
        9 LOADK                            R1 K4 ["load"]
       10 RETURN                           R1 1
       11 GETTABLEKS                       R1 R0 K2 ["dataModel"]
       13 JUMPIFNOTEQKS                    R1 K5 ["PlayClient"] ; [+6]
       15 GETTABLEKS                       R1 R0 K6 ["playtestEnabled"]
       17 JUMPIFNOT                        R1 ; [+2]
       18 LOADK                            R1 K4 ["load"]
       19 RETURN                           R1 1
       20 GETTABLEKS                       R1 R0 K2 ["dataModel"]
       22 JUMPIFNOTEQKS                    R1 K7 ["PlayServer"] ; [+9]
       24 GETTABLEKS                       R1 R0 K6 ["playtestEnabled"]
       26 JUMPIFNOT                        R1 ; [+5]
       27 GETTABLEKS                       R1 R0 K8 ["playServerScreenshotsEnabled"]
       29 JUMPIFNOT                        R1 ; [+2]
       30 LOADK                            R1 K4 ["load"]
       31 RETURN                           R1 1
       32 LOADK                            R1 K1 ["stayUnloaded"]
       33 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 1 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 SETTABLEKS                       R1 R0 K1 ["decide"]
        6 RETURN                           R0 1
