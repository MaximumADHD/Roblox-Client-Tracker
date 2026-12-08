PROTO_0:
        0 GETIMPORT                        R2 K1 [warn]
        2 LOADK                            R4 K2 ["Unknown intent: "]
        3 MOVE                             R5 R1
        4 CONCAT                           R3 R4 R5
        5 CALL                             R2 1 0
        6 LOADK                            R2 K3 ["Default"]
        7 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["HidesDialog"]
        3 JUMPIFNOT                        R0 ; [+8]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["current"]
        7 JUMPIFNOT                        R0 ; [+4]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["current"]
       11 CALL                             R0 0 0
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K2 ["OnActivated"]
       15 JUMPIFNOT                        R0 ; [+4]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K2 ["OnActivated"]
       19 CALL                             R0 0 0
       20 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R1 0
        5 FASTCALL2K                       ASSERT R1 K0 ; [+4]
        7 LOADK                            R2 K0 ["Luau doesn't refine the type of `action` here"]
        8 GETIMPORT                        R0 K2 [assert]
       10 CALL                             R0 2 0
       11 GETUPVAL                         R0 0
       12 GETTABLEKS                       R0 R0 K3 ["Label"]
       14 FASTCALL1                        TYPEOF R0 ; [+3]
       15 MOVE                             R3 R0
       16 GETIMPORT                        R2 K5 [typeof]
       18 CALL                             R2 1 1
       19 JUMPIFNOTEQKS                    R2 K6 ["string"] ; [+3]
       21 MOVE                             R1 R0
       22 JUMP                             ; [+22]
       23 GETTABLEKS                       R2 R0 K7 ["Project"]
       25 JUMPIFNOT                        R2 ; [+11]
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R3 R0 K7 ["Project"]
       29 GETTABLEKS                       R4 R0 K8 ["Scope"]
       31 GETTABLEKS                       R5 R0 K9 ["Key"]
       33 NAMECALL                         R1 R1 K10 ["getProjectText"]
       35 CALL                             R1 4 1
       36 JUMP                             ; [+8]
       37 GETUPVAL                         R1 1
       38 GETTABLEKS                       R3 R0 K8 ["Scope"]
       40 GETTABLEKS                       R4 R0 K9 ["Key"]
       42 NAMECALL                         R1 R1 K11 ["getText"]
       44 CALL                             R1 3 1
       45 DUPTABLE                         R2 K14 [{"Label", "Enabled", "OnActivated"}]
       46 SETTABLEKS                       R1 R2 K3 ["Label"]
       48 GETUPVAL                         R4 0
       49 GETTABLEKS                       R4 R4 K12 ["Enabled"]
       51 JUMPIFEQKNIL                     R4 ; [+5]
       53 GETUPVAL                         R3 0
       54 GETTABLEKS                       R3 R3 K12 ["Enabled"]
       56 JUMP                             ; [+1]
       57 LOADB                            R3 1
       58 SETTABLEKS                       R3 R2 K12 ["Enabled"]
       60 NEWCLOSURE                       R3 P0
       61 CAPTURE                          UPVAL U0
       62 CAPTURE                          UPVAL U2
       63 SETTABLEKS                       R3 R2 K13 ["OnActivated"]
       65 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["use"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["useMemo"]
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R2
       10 CAPTURE                          VAL R1
       11 NEWTABLE                         R5 0 2
       13 MOVE                             R6 R0
       14 MOVE                             R7 R1
       15 SETLIST                          R5 R6 2 [1]
       17 CALL                             R3 2 1
       18 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["HidesDialog"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["OnActivated"]
        9 JUMPIFNOT                        R1 ; [+4]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K1 ["OnActivated"]
       13 CALL                             R1 0 0
       14 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["Label"]
        7 FASTCALL1                        TYPEOF R0 ; [+3]
        8 MOVE                             R3 R0
        9 GETIMPORT                        R2 K2 [typeof]
       11 CALL                             R2 1 1
       12 JUMPIFNOTEQKS                    R2 K3 ["string"] ; [+3]
       14 MOVE                             R1 R0
       15 JUMP                             ; [+22]
       16 GETTABLEKS                       R2 R0 K4 ["Project"]
       18 JUMPIFNOT                        R2 ; [+11]
       19 GETUPVAL                         R1 1
       20 GETTABLEKS                       R3 R0 K4 ["Project"]
       22 GETTABLEKS                       R4 R0 K5 ["Scope"]
       24 GETTABLEKS                       R5 R0 K6 ["Key"]
       26 NAMECALL                         R1 R1 K7 ["getProjectText"]
       28 CALL                             R1 4 1
       29 JUMP                             ; [+8]
       30 GETUPVAL                         R1 1
       31 GETTABLEKS                       R3 R0 K5 ["Scope"]
       33 GETTABLEKS                       R4 R0 K6 ["Key"]
       35 NAMECALL                         R1 R1 K8 ["getText"]
       37 CALL                             R1 3 1
       38 DUPTABLE                         R2 K13 [{"uri", "text", "disabled", "onActivated"}]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K14 ["child"]
       42 GETUPVAL                         R4 3
       43 FASTCALL1                        TYPEOF R0 ; [+3]
       44 MOVE                             R7 R0
       45 GETIMPORT                        R6 K2 [typeof]
       47 CALL                             R6 1 1
       48 JUMPIFNOTEQKS                    R6 K3 ["string"] ; [+3]
       50 MOVE                             R5 R0
       51 JUMP                             ; [+2]
       52 GETTABLEKS                       R5 R0 K6 ["Key"]
       54 CALL                             R3 2 1
       55 SETTABLEKS                       R3 R2 K9 ["uri"]
       57 SETTABLEKS                       R1 R2 K10 ["text"]
       59 GETUPVAL                         R4 0
       60 GETTABLEKS                       R4 R4 K15 ["Enabled"]
       62 JUMPIFEQKB                       R4 FALSE ; [+2]
       64 LOADB                            R3 0 +1
       65 LOADB                            R3 1
       66 SETTABLEKS                       R3 R2 K11 ["disabled"]
       68 NEWCLOSURE                       R3 P0
       69 CAPTURE                          UPVAL U0
       70 CAPTURE                          UPVAL U4
       71 SETTABLEKS                       R3 R2 K12 ["onActivated"]
       73 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["use"]
        3 CALL                             R3 0 1
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K1 ["useMemo"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R3
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R2
       12 CAPTURE                          VAL R1
       13 NEWTABLE                         R6 0 3
       15 MOVE                             R7 R0
       16 MOVE                             R8 R1
       17 MOVE                             R9 R2
       18 SETLIST                          R6 R7 3 [1]
       20 CALL                             R4 2 1
       21 RETURN                           R4 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["unmount"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K1 ["Destroy"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K3 [{[1] = , ["container"] = }]
        2 CALL                             R0 1 0
        3 GETIMPORT                        R0 K6 [task.defer]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["ScreenGui"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K4 ["createRoot"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 1
       10 DUPTABLE                         R3 K7 [{"root", "container"}]
       11 SETTABLEKS                       R1 R3 K5 ["root"]
       13 SETTABLEKS                       R0 R3 K6 ["container"]
       15 CALL                             R2 1 0
       16 NEWCLOSURE                       R2 P0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R0
       20 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["container"]
        3 JUMPIF                           R0 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 NEWTABLE                         R1 0 6
        8 GETUPVAL                         R2 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K1 ["new"]
       12 MOVE                             R4 R0
       13 CALL                             R3 1 1
       14 GETUPVAL                         R4 3
       15 GETUPVAL                         R5 4
       16 GETUPVAL                         R6 5
       17 GETUPVAL                         R8 6
       18 CALL                             R8 0 1
       19 JUMPIFNOT                        R8 ; [+5]
       20 GETUPVAL                         R7 7
       21 GETTABLEKS                       R7 R7 K2 ["mock"]
       23 CALL                             R7 0 1
       24 JUMP                             ; [+4]
       25 GETUPVAL                         R7 7
       26 GETTABLEKS                       R7 R7 K1 ["new"]
       28 CALL                             R7 0 1
       29 SETLIST                          R1 R2 6 [1]
       31 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["root"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 JUMPIFNOT                        R0 ; [+2]
        7 GETUPVAL                         R0 2
        8 JUMPIF                           R0 ; [+8]
        9 GETUPVAL                         R0 0
       10 GETTABLEKS                       R0 R0 K0 ["root"]
       12 LOADNIL                          R2
       13 NAMECALL                         R0 R0 K1 ["render"]
       15 CALL                             R0 2 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R0 0
       18 GETTABLEKS                       R0 R0 K0 ["root"]
       20 GETUPVAL                         R2 3
       21 GETUPVAL                         R3 2
       22 GETUPVAL                         R4 4
       23 GETTABLEKS                       R4 R4 K2 ["createElement"]
       25 GETUPVAL                         R5 5
       26 GETTABLEKS                       R5 R5 K3 ["FoundationProvider"]
       28 DUPTABLE                         R6 K5 [{"colorMode"}]
       29 GETUPVAL                         R7 6
       30 CALL                             R7 0 1
       31 SETTABLEKS                       R7 R6 K4 ["colorMode"]
       33 GETUPVAL                         R7 1
       34 CALL                             R4 3 -1
       35 CALL                             R2 -1 -1
       36 NAMECALL                         R0 R0 K1 ["render"]
       38 CALL                             R0 -1 0
       39 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["use"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K0 ["use"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K1 ["useState"]
       19 DUPTABLE                         R6 K5 [{["root"] = , ["container"] = }]
       20 CALL                             R5 1 2
       21 GETUPVAL                         R7 4
       22 GETTABLEKS                       R7 R7 K6 ["useEffect"]
       24 NEWCLOSURE                       R8 P0
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          VAL R6
       27 NEWTABLE                         R9 0 1
       29 MOVE                             R10 R6
       30 SETLIST                          R9 R10 1 [1]
       32 CALL                             R7 2 0
       33 GETUPVAL                         R7 4
       34 GETTABLEKS                       R7 R7 K7 ["useMemo"]
       36 NEWCLOSURE                       R8 P1
       37 CAPTURE                          VAL R5
       38 CAPTURE                          VAL R1
       39 CAPTURE                          UPVAL U6
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R4
       43 CAPTURE                          UPVAL U7
       44 CAPTURE                          UPVAL U8
       45 NEWTABLE                         R9 0 5
       47 MOVE                             R10 R5
       48 MOVE                             R11 R1
       49 MOVE                             R12 R2
       50 MOVE                             R13 R3
       51 MOVE                             R14 R4
       52 SETLIST                          R9 R10 5 [1]
       54 CALL                             R7 2 1
       55 GETUPVAL                         R8 4
       56 GETTABLEKS                       R8 R8 K6 ["useEffect"]
       58 NEWCLOSURE                       R9 P2
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R0
       61 CAPTURE                          VAL R7
       62 CAPTURE                          UPVAL U9
       63 CAPTURE                          UPVAL U4
       64 CAPTURE                          UPVAL U10
       65 CAPTURE                          UPVAL U11
       66 NEWTABLE                         R10 0 3
       68 MOVE                             R11 R5
       69 MOVE                             R12 R7
       70 MOVE                             R13 R0
       71 SETLIST                          R10 R11 3 [1]
       73 CALL                             R8 2 0
       74 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["Title"]
        4 JUMPIFNOT                        R2 ; [+4]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["Title"]
        8 JUMP                             ; [+3]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["Heading"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Title"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["Heading"]
        7 JUMPIF                           R0 ; [+6]
        8 GETUPVAL                         R0 1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K2 ["Body"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 0
       15 GETTABLEKS                       R0 R0 K2 ["Body"]
       17 JUMPIFNOT                        R0 ; [+11]
       18 GETUPVAL                         R0 1
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K1 ["Heading"]
       22 LOADK                            R3 K3 ["\n\n"]
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K2 ["Body"]
       26 CONCAT                           R1 R2 R4
       27 CALL                             R0 1 0
       28 RETURN                           R0 0
       29 GETUPVAL                         R0 1
       30 GETUPVAL                         R1 0
       31 GETTABLEKS                       R1 R1 K1 ["Heading"]
       33 CALL                             R0 1 0
       34 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClosed"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["OnClosed"]
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 1
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["DisableTitleBar"]
        3 JUMPIFNOT                        R0 ; [+2]
        4 LOADNIL                          R0
        5 RETURN                           R0 1
        6 DUPTABLE                         R0 K3 [{"uri", "onClose"}]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K4 ["child"]
       10 GETUPVAL                         R2 2
       11 LOADK                            R3 K5 ["Escape"]
       12 CALL                             R1 2 1
       13 SETTABLEKS                       R1 R0 K1 ["uri"]
       15 NEWCLOSURE                       R1 P0
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U3
       18 SETTABLEKS                       R1 R0 K2 ["onClose"]
       20 RETURN                           R0 1

PROTO_19:
        0 JUMPIFNOT                        R0 ; [+5]
        1 LOADK                            R3 K0 ["PluginGui"]
        2 NAMECALL                         R1 R0 K1 ["FindFirstAncestorWhichIsA"]
        4 CALL                             R1 2 1
        5 JUMP                             ; [+1]
        6 LOADNIL                          R1
        7 JUMPIFNOT                        R1 ; [+3]
        8 LOADB                            R2 1
        9 SETTABLEKS                       R2 R1 K2 ["Enabled"]
       11 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["createElement"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["DialogComponent"]
       10 DUPTABLE                         R2 K14 [{"uri", "type", "title", "description", "primaryAction", "secondaryAction", "tertiaryAction", "escapeAction", "width", "children", "modal", "toolDialog"}]
       11 GETUPVAL                         R3 3
       12 SETTABLEKS                       R3 R2 K2 ["uri"]
       14 GETUPVAL                         R4 4
       15 GETUPVAL                         R5 5
       16 GETTABLEKS                       R5 R5 K15 ["Intent"]
       18 GETTABLE                         R3 R4 R5
       19 SETTABLEKS                       R3 R2 K3 ["type"]
       21 GETUPVAL                         R3 6
       22 SETTABLEKS                       R3 R2 K4 ["title"]
       24 GETUPVAL                         R3 7
       25 SETTABLEKS                       R3 R2 K5 ["description"]
       27 GETUPVAL                         R3 8
       28 SETTABLEKS                       R3 R2 K6 ["primaryAction"]
       30 GETUPVAL                         R3 9
       31 SETTABLEKS                       R3 R2 K7 ["secondaryAction"]
       33 GETUPVAL                         R3 10
       34 SETTABLEKS                       R3 R2 K8 ["tertiaryAction"]
       36 GETUPVAL                         R3 11
       37 SETTABLEKS                       R3 R2 K9 ["escapeAction"]
       39 GETUPVAL                         R3 12
       40 SETTABLEKS                       R3 R2 K10 ["width"]
       42 GETUPVAL                         R3 13
       43 SETTABLEKS                       R3 R2 K11 ["children"]
       45 GETUPVAL                         R4 5
       46 GETTABLEKS                       R4 R4 K16 ["Modal"]
       48 JUMPIFEQKB                       R4 TRUE ; [+2]
       50 LOADB                            R3 0 +1
       51 LOADB                            R3 1
       52 SETTABLEKS                       R3 R2 K12 ["modal"]
       54 GETUPVAL                         R3 5
       55 GETTABLEKS                       R3 R3 K17 ["ToolDialog"]
       57 SETTABLEKS                       R3 R2 K13 ["toolDialog"]
       59 CALL                             R0 2 -1
       60 RETURN                           R0 -1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        3 LOADK                            R3 K0 ["ReactRoblox is required for useDialog."]
        4 GETIMPORT                        R1 K2 [assert]
        6 CALL                             R1 2 0
        7 GETTABLEKS                       R1 R0 K3 ["MigrateToStudioFoundation"]
        9 JUMPIFEQKNIL                     R1 ; [+211]
       11 GETTABLEKS                       R1 R0 K3 ["MigrateToStudioFoundation"]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K4 ["useState"]
       16 LOADB                            R3 0
       17 CALL                             R2 1 2
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K5 ["useCallback"]
       21 NEWCLOSURE                       R5 P0
       22 CAPTURE                          VAL R3
       23 NEWTABLE                         R6 0 1
       25 MOVE                             R7 R3
       26 SETLIST                          R6 R7 1 [1]
       28 CALL                             R4 2 1
       29 GETUPVAL                         R5 1
       30 GETTABLEKS                       R5 R5 K5 ["useCallback"]
       32 NEWCLOSURE                       R6 P1
       33 CAPTURE                          VAL R3
       34 NEWTABLE                         R7 0 1
       36 MOVE                             R8 R3
       37 SETLIST                          R7 R8 1 [1]
       39 CALL                             R5 2 1
       40 GETUPVAL                         R6 1
       41 GETTABLEKS                       R6 R6 K6 ["useBinding"]
       43 LOADK                            R7 K7 [""]
       44 CALL                             R6 1 2
       45 GETUPVAL                         R8 1
       46 GETTABLEKS                       R8 R8 K8 ["useEffect"]
       48 NEWCLOSURE                       R9 P2
       49 CAPTURE                          VAL R7
       50 CAPTURE                          VAL R0
       51 NEWTABLE                         R10 0 2
       53 GETTABLEKS                       R11 R0 K9 ["Title"]
       55 GETTABLEKS                       R12 R0 K10 ["Heading"]
       57 SETLIST                          R10 R11 2 [1]
       59 CALL                             R8 2 0
       60 GETUPVAL                         R8 1
       61 GETTABLEKS                       R8 R8 K6 ["useBinding"]
       63 LOADK                            R9 K7 [""]
       64 CALL                             R8 1 2
       65 GETUPVAL                         R10 1
       66 GETTABLEKS                       R10 R10 K8 ["useEffect"]
       68 NEWCLOSURE                       R11 P3
       69 CAPTURE                          VAL R0
       70 CAPTURE                          VAL R9
       71 NEWTABLE                         R12 0 3
       73 GETTABLEKS                       R13 R0 K9 ["Title"]
       75 GETTABLEKS                       R14 R0 K10 ["Heading"]
       77 GETTABLEKS                       R15 R0 K11 ["Body"]
       79 SETLIST                          R12 R13 3 [1]
       81 CALL                             R10 2 0
       82 GETTABLEKS                       R10 R1 K12 ["DialogUri"]
       84 GETUPVAL                         R11 2
       85 GETTABLEKS                       R12 R0 K13 ["ActionPrimary"]
       87 MOVE                             R13 R5
       88 MOVE                             R14 R10
       89 CALL                             R11 3 1
       90 GETUPVAL                         R12 2
       91 GETTABLEKS                       R13 R0 K14 ["ActionSecondary"]
       93 MOVE                             R14 R5
       94 MOVE                             R15 R10
       95 CALL                             R12 3 1
       96 GETUPVAL                         R13 2
       97 GETTABLEKS                       R14 R0 K15 ["ActionTertiary"]
       99 MOVE                             R15 R5
      100 MOVE                             R16 R10
      101 CALL                             R13 3 1
      102 GETUPVAL                         R14 1
      103 GETTABLEKS                       R14 R14 K16 ["useMemo"]
      105 NEWCLOSURE                       R15 P4
      106 CAPTURE                          VAL R0
      107 CAPTURE                          UPVAL U3
      108 CAPTURE                          VAL R10
      109 CAPTURE                          VAL R5
      110 NEWTABLE                         R16 0 4
      112 GETTABLEKS                       R17 R0 K17 ["DisableTitleBar"]
      114 GETTABLEKS                       R18 R0 K18 ["OnClosed"]
      116 MOVE                             R19 R10
      117 MOVE                             R20 R5
      118 SETLIST                          R16 R17 4 [1]
      120 CALL                             R14 2 1
      121 GETUPVAL                         R15 1
      122 GETTABLEKS                       R15 R15 K5 ["useCallback"]
      124 DUPCLOSURE                       R16 K19 [PROTO_19]
      125 NEWTABLE                         R17 0 0
      127 CALL                             R15 2 1
      128 GETUPVAL                         R16 1
      129 GETTABLEKS                       R16 R16 K20 ["createElement"]
      131 LOADK                            R17 K21 ["Frame"]
      132 NEWTABLE                         R18 4 0
      134 LOADN                            R19 1
      135 SETTABLEKS                       R19 R18 K22 ["BackgroundTransparency"]
      137 GETTABLEKS                       R20 R0 K23 ["Contents"]
      139 JUMPIFNOTEQKNIL                  R20 ; [+2]
      141 LOADB                            R19 0 +1
      142 LOADB                            R19 1
      143 SETTABLEKS                       R19 R18 K24 ["Visible"]
      145 GETUPVAL                         R19 1
      146 GETTABLEKS                       R19 R19 K25 ["Tag"]
      148 LOADK                            R20 K26 ["X-FitY"]
      149 SETTABLE                         R20 R18 R19
      150 SETTABLEKS                       R15 R18 K27 ["ref"]
      152 GETTABLEKS                       R19 R0 K23 ["Contents"]
      154 CALL                             R16 3 1
      155 GETTABLEKS                       R18 R0 K28 ["Width"]
      157 JUMPIFNOT                        R18 ; [+11]
      158 GETUPVAL                         R18 4
      159 GETTABLEKS                       R18 R18 K29 ["X"]
      161 GETTABLEKS                       R19 R0 K28 ["Width"]
      163 FASTCALL2                        MATH_MAX R18 R19 ; [+3]
      165 GETIMPORT                        R17 K32 [math.max]
      167 CALL                             R17 2 1
      168 JUMP                             ; [+3]
      169 GETUPVAL                         R17 4
      170 GETTABLEKS                       R17 R17 K29 ["X"]
      172 GETUPVAL                         R18 1
      173 GETTABLEKS                       R18 R18 K16 ["useMemo"]
      175 NEWCLOSURE                       R19 P6
      176 CAPTURE                          VAL R2
      177 CAPTURE                          UPVAL U1
      178 CAPTURE                          VAL R1
      179 CAPTURE                          VAL R10
      180 CAPTURE                          UPVAL U5
      181 CAPTURE                          VAL R0
      182 CAPTURE                          VAL R6
      183 CAPTURE                          VAL R8
      184 CAPTURE                          VAL R11
      185 CAPTURE                          VAL R12
      186 CAPTURE                          VAL R13
      187 CAPTURE                          VAL R14
      188 CAPTURE                          VAL R17
      189 CAPTURE                          VAL R16
      190 NEWTABLE                         R20 0 14
      192 MOVE                             R21 R2
      193 MOVE                             R22 R10
      194 GETTABLEKS                       R23 R1 K33 ["DialogComponent"]
      196 GETTABLEKS                       R24 R0 K34 ["Intent"]
      198 MOVE                             R25 R6
      199 MOVE                             R26 R8
      200 MOVE                             R27 R11
      201 MOVE                             R28 R12
      202 MOVE                             R29 R13
      203 MOVE                             R30 R14
      204 MOVE                             R31 R17
      205 GETTABLEKS                       R32 R0 K23 ["Contents"]
      207 GETTABLEKS                       R33 R0 K35 ["Modal"]
      209 GETTABLEKS                       R34 R0 K36 ["ToolDialog"]
      211 SETLIST                          R20 R21 14 [1]
      213 CALL                             R18 2 1
      214 GETUPVAL                         R19 6
      215 MOVE                             R20 R18
      216 CALL                             R19 1 0
      217 MOVE                             R19 R4
      218 MOVE                             R20 R5
      219 MOVE                             R21 R2
      220 RETURN                           R19 3
      221 GETTABLEKS                       R2 R0 K28 ["Width"]
      223 JUMPIFNOT                        R2 ; [+11]
      224 GETUPVAL                         R2 4
      225 GETTABLEKS                       R2 R2 K29 ["X"]
      227 GETTABLEKS                       R3 R0 K28 ["Width"]
      229 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
      231 GETIMPORT                        R1 K32 [math.max]
      233 CALL                             R1 2 1
      234 JUMP                             ; [+3]
      235 GETUPVAL                         R1 4
      236 GETTABLEKS                       R1 R1 K29 ["X"]
      238 GETUPVAL                         R2 1
      239 GETTABLEKS                       R2 R2 K4 ["useState"]
      241 GETIMPORT                        R3 K39 [Vector2.new]
      243 MOVE                             R4 R1
      244 GETUPVAL                         R5 4
      245 GETTABLEKS                       R5 R5 K40 ["Y"]
      247 CALL                             R3 2 -1
      248 CALL                             R2 -1 2
      249 GETUPVAL                         R4 1
      250 GETTABLEKS                       R4 R4 K41 ["useRef"]
      252 LOADNIL                          R5
      253 CALL                             R4 1 1
      254 GETUPVAL                         R5 7
      255 GETTABLEKS                       R6 R0 K13 ["ActionPrimary"]
      257 MOVE                             R7 R4
      258 CALL                             R5 2 1
      259 GETUPVAL                         R6 7
      260 GETTABLEKS                       R7 R0 K14 ["ActionSecondary"]
      262 MOVE                             R8 R4
      263 CALL                             R6 2 1
      264 GETUPVAL                         R7 7
      265 GETTABLEKS                       R8 R0 K15 ["ActionTertiary"]
      267 MOVE                             R9 R4
      268 CALL                             R7 2 1
      269 GETTABLEKS                       R9 R0 K23 ["Contents"]
      271 JUMPIFNOT                        R9 ; [+18]
      272 GETUPVAL                         R8 1
      273 GETTABLEKS                       R8 R8 K20 ["createElement"]
      275 LOADK                            R9 K21 ["Frame"]
      276 NEWTABLE                         R10 2 0
      278 LOADN                            R11 1
      279 SETTABLEKS                       R11 R10 K22 ["BackgroundTransparency"]
      281 GETUPVAL                         R11 1
      282 GETTABLEKS                       R11 R11 K25 ["Tag"]
      284 LOADK                            R12 K26 ["X-FitY"]
      285 SETTABLE                         R12 R10 R11
      286 GETTABLEKS                       R11 R0 K23 ["Contents"]
      288 CALL                             R8 3 1
      289 JUMP                             ; [+1]
      290 LOADNIL                          R8
      291 GETUPVAL                         R9 8
      292 DUPTABLE                         R10 K44 [{"Contents", "Size", "DisableTitleBar", "Modal", "OnClosed", "Title", "ToolDialog", "WidgetRef"}]
      293 GETUPVAL                         R12 1
      294 GETTABLEKS                       R12 R12 K20 ["createElement"]
      296 GETUPVAL                         R13 9
      297 NEWTABLE                         R14 8 0
      299 GETTABLEKS                       R15 R0 K11 ["Body"]
      301 SETTABLEKS                       R15 R14 K11 ["Body"]
      303 GETTABLEKS                       R15 R0 K10 ["Heading"]
      305 SETTABLEKS                       R15 R14 K10 ["Heading"]
      307 SETTABLEKS                       R1 R14 K28 ["Width"]
      309 SETTABLEKS                       R5 R14 K13 ["ActionPrimary"]
      311 SETTABLEKS                       R6 R14 K14 ["ActionSecondary"]
      313 SETTABLEKS                       R7 R14 K15 ["ActionTertiary"]
      315 SETTABLEKS                       R3 R14 K45 ["OnSizeChanged"]
      317 GETUPVAL                         R15 1
      318 GETTABLEKS                       R15 R15 K25 ["Tag"]
      320 GETTABLEKS                       R16 R0 K34 ["Intent"]
      322 SETTABLE                         R16 R14 R15
      323 DUPTABLE                         R15 K46 [{"Contents"}]
      324 SETTABLEKS                       R8 R15 K23 ["Contents"]
      326 CALL                             R12 3 1
      327 SETTABLEKS                       R12 R10 K23 ["Contents"]
      329 SETTABLEKS                       R2 R10 K42 ["Size"]
      331 GETTABLEKS                       R12 R0 K17 ["DisableTitleBar"]
      333 SETTABLEKS                       R12 R10 K17 ["DisableTitleBar"]
      335 GETTABLEKS                       R12 R0 K35 ["Modal"]
      337 SETTABLEKS                       R12 R10 K35 ["Modal"]
      339 GETTABLEKS                       R12 R0 K18 ["OnClosed"]
      341 SETTABLEKS                       R12 R10 K18 ["OnClosed"]
      343 GETTABLEKS                       R12 R0 K9 ["Title"]
      345 SETTABLEKS                       R12 R10 K9 ["Title"]
      347 GETTABLEKS                       R12 R0 K36 ["ToolDialog"]
      349 SETTABLEKS                       R12 R10 K36 ["ToolDialog"]
      351 GETTABLEKS                       R12 R0 K43 ["WidgetRef"]
      353 SETTABLEKS                       R12 R10 K43 ["WidgetRef"]
      355 CALL                             R9 1 3
      356 SETTABLEKS                       R10 R4 K47 ["current"]
      358 RETURN                           R9 3

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETTABLEKS                       R1 R0 K4 ["Parent"]
       11 GETIMPORT                        R2 K6 [require]
       13 GETTABLEKS                       R3 R0 K7 ["Types"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K6 [require]
       18 GETTABLEKS                       R4 R0 K8 ["Util"]
       20 GETTABLEKS                       R4 R4 K9 ["React"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K8 ["Util"]
       27 GETTABLEKS                       R5 R5 K10 ["ReactRoblox"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K6 [require]
       32 GETTABLEKS                       R6 R0 K8 ["Util"]
       34 GETTABLEKS                       R6 R6 K11 ["StudioUri"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K6 [require]
       39 GETTABLEKS                       R7 R1 K12 ["Foundation"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R0 K8 ["Util"]
       46 GETTABLEKS                       R8 R8 K13 ["DialogAction"]
       48 CALL                             R7 1 1
       49 GETIMPORT                        R8 K6 [require]
       51 GETTABLEKS                       R9 R0 K2 ["UI"]
       53 GETTABLEKS                       R9 R9 K14 ["Components"]
       55 GETTABLEKS                       R9 R9 K15 ["UseDialogLayout"]
       57 CALL                             R8 1 1
       58 GETIMPORT                        R9 K6 [require]
       60 GETTABLEKS                       R10 R0 K2 ["UI"]
       62 GETTABLEKS                       R10 R10 K14 ["Components"]
       64 GETTABLEKS                       R10 R10 K15 ["UseDialogLayout"]
       66 GETTABLEKS                       R10 R10 K16 ["styles"]
       68 CALL                             R9 1 1
       69 GETIMPORT                        R10 K6 [require]
       71 GETTABLEKS                       R11 R0 K2 ["UI"]
       73 GETTABLEKS                       R11 R11 K17 ["ContextServices"]
       75 GETTABLEKS                       R11 R11 K18 ["Design"]
       77 CALL                             R10 1 1
       78 GETIMPORT                        R11 K6 [require]
       80 GETTABLEKS                       R12 R0 K2 ["UI"]
       82 GETTABLEKS                       R12 R12 K17 ["ContextServices"]
       84 GETTABLEKS                       R12 R12 K19 ["Focus"]
       86 CALL                             R11 1 1
       87 GETIMPORT                        R12 K6 [require]
       89 GETTABLEKS                       R13 R0 K2 ["UI"]
       91 GETTABLEKS                       R13 R13 K17 ["ContextServices"]
       93 GETTABLEKS                       R13 R13 K20 ["Localization"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K6 [require]
       98 GETTABLEKS                       R14 R0 K2 ["UI"]
      100 GETTABLEKS                       R14 R14 K17 ["ContextServices"]
      102 GETTABLEKS                       R14 R14 K21 ["Mouse"]
      104 CALL                             R13 1 1
      105 GETIMPORT                        R14 K6 [require]
      107 GETTABLEKS                       R15 R0 K2 ["UI"]
      109 GETTABLEKS                       R15 R15 K17 ["ContextServices"]
      111 GETTABLEKS                       R15 R15 K22 ["Plugin"]
      113 CALL                             R14 1 1
      114 GETIMPORT                        R15 K6 [require]
      116 GETTABLEKS                       R16 R0 K2 ["UI"]
      118 GETTABLEKS                       R16 R16 K17 ["ContextServices"]
      120 GETTABLEKS                       R16 R16 K23 ["provide"]
      122 CALL                             R15 1 1
      123 GETIMPORT                        R16 K6 [require]
      125 GETTABLEKS                       R17 R0 K24 ["Style"]
      127 GETTABLEKS                       R17 R17 K25 ["getStudioThemeNameOrDefault"]
      129 CALL                             R16 1 1
      130 GETIMPORT                        R17 K6 [require]
      132 GETTABLEKS                       R18 R0 K24 ["Style"]
      134 GETTABLEKS                       R18 R18 K26 ["Themes"]
      136 GETTABLEKS                       R18 R18 K27 ["StudioTheme"]
      138 CALL                             R17 1 1
      139 GETIMPORT                        R18 K6 [require]
      141 GETTABLEKS                       R19 R0 K28 ["TestHelpers"]
      143 GETTABLEKS                       R19 R19 K29 ["isTestEnvironment"]
      145 CALL                             R18 1 1
      146 GETIMPORT                        R19 K6 [require]
      148 GETTABLEKS                       R20 R0 K2 ["UI"]
      150 GETTABLEKS                       R20 R20 K30 ["Hooks"]
      152 GETTABLEKS                       R20 R20 K31 ["useDialogWidget"]
      154 CALL                             R19 1 1
      155 LOADK                            R22 K32 ["MinimumDialogSize"]
      156 NAMECALL                         R20 R9 K33 ["GetAttribute"]
      158 CALL                             R20 2 1
      159 DUPTABLE                         R22 K43 [{["Confirmation"] = "Success", ["Destructive"] = "Warning", ["Error"] = "Critical", ["Information"] = "Default", ["Question"] = "Default", ["Warning"] = "Warning"}]
      160 DUPTABLE                         R23 K45 [{"__index"}]
      161 DUPCLOSURE                       R24 K46 [PROTO_0]
      162 SETTABLEKS                       R24 R23 K44 ["__index"]
      164 FASTCALL2                        SETMETATABLE R22 R23 ; [+3]
      166 GETIMPORT                        R21 K48 [setmetatable]
      168 CALL                             R21 2 1
      169 DUPCLOSURE                       R22 K49 [PROTO_3]
      170 CAPTURE                          VAL R12
      171 CAPTURE                          VAL R3
      172 DUPCLOSURE                       R23 K50 [PROTO_6]
      173 CAPTURE                          VAL R12
      174 CAPTURE                          VAL R3
      175 CAPTURE                          VAL R5
      176 DUPCLOSURE                       R24 K51 [PROTO_12]
      177 CAPTURE                          VAL R10
      178 CAPTURE                          VAL R12
      179 CAPTURE                          VAL R13
      180 CAPTURE                          VAL R14
      181 CAPTURE                          VAL R3
      182 CAPTURE                          VAL R4
      183 CAPTURE                          VAL R11
      184 CAPTURE                          VAL R18
      185 CAPTURE                          VAL R17
      186 CAPTURE                          VAL R15
      187 CAPTURE                          VAL R6
      188 CAPTURE                          VAL R16
      189 DUPCLOSURE                       R25 K52 [PROTO_21]
      190 CAPTURE                          VAL R4
      191 CAPTURE                          VAL R3
      192 CAPTURE                          VAL R23
      193 CAPTURE                          VAL R5
      194 CAPTURE                          VAL R20
      195 CAPTURE                          VAL R21
      196 CAPTURE                          VAL R24
      197 CAPTURE                          VAL R22
      198 CAPTURE                          VAL R19
      199 CAPTURE                          VAL R8
      200 RETURN                           R25 1
