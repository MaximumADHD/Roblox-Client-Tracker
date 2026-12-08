PROTO_0:
        0 GETUPVAL                         R2 0
        1 NEWTABLE                         R3 4 2
        3 LOADK                            R6 K0 ["CollaborationSettings"]
        4 SETTABLEKS                       R6 R3 K1 ["name"]
        6 LOADN                            R6 3
        7 SETTABLEKS                       R6 R3 K2 ["version"]
        9 GETTABLEKS                       R6 R0 K3 ["capabilities"]
       11 GETTABLEKS                       R6 R6 K4 ["canEdit"]
       13 SETTABLEKS                       R6 R3 K5 ["editable"]
       15 GETUPVAL                         R4 1
       16 NEWTABLE                         R5 2 2
       18 LOADK                            R8 K6 ["PageHeader"]
       19 SETTABLEKS                       R8 R5 K7 ["id"]
       21 LOADK                            R8 K8 ["row gap-large size-full-0 auto-y align-y-center"]
       22 SETTABLEKS                       R8 R5 K9 ["tag"]
       24 GETUPVAL                         R6 1
       25 NEWTABLE                         R7 2 1
       27 LOADK                            R9 K10 ["PageHeading"]
       28 SETTABLEKS                       R9 R7 K7 ["id"]
       30 LOADK                            R9 K11 ["col gap-xsmall size-0-0 grow auto-y"]
       31 SETTABLEKS                       R9 R7 K9 ["tag"]
       33 GETUPVAL                         R8 2
       34 DUPTABLE                         R9 K14 [{["id"] = "PageTitle", ["tag"] = "auto-y size-full-0 text-heading-small text-wrap text-align-x-left content-emphasis"}]
       35 CALL                             R8 1 -1
       36 SETLIST                          R7 R8 -1 [1]
       38 CALL                             R6 1 1
       39 GETUPVAL                         R7 3
       40 DUPTABLE                         R8 K20 [{["id"] = "LearnMore", ["variant"] = "link", ["href"] = "https://create.roblox.com/docs/projects/collaboration"}]
       41 CALL                             R7 1 -1
       42 SETLIST                          R5 R6 -1 [1]
       44 CALL                             R4 1 1
       45 GETUPVAL                         R5 1
       46 NEWTABLE                         R6 2 6
       48 LOADK                            R13 K21 ["CollaborationCard"]
       49 SETTABLEKS                       R13 R6 K7 ["id"]
       51 LOADK                            R13 K22 ["card"]
       52 SETTABLEKS                       R13 R6 K16 ["variant"]
       54 GETUPVAL                         R7 1
       55 NEWTABLE                         R8 2 1
       57 LOADK                            R10 K23 ["TeamCreate"]
       58 SETTABLEKS                       R10 R8 K7 ["id"]
       60 LOADK                            R10 K24 ["settingsRow"]
       61 SETTABLEKS                       R10 R8 K16 ["variant"]
       63 GETUPVAL                         R9 4
       64 DUPTABLE                         R10 K29 [{["id"] = "TeamCreateEnabled", ["value"], ["hideLabel"] = True}]
       65 GETTABLEKS                       R11 R0 K30 ["teamCreate"]
       67 GETTABLEKS                       R11 R11 K31 ["enabled"]
       69 SETTABLEKS                       R11 R10 K26 ["value"]
       71 CALL                             R9 1 -1
       72 SETLIST                          R8 R9 -1 [1]
       74 CALL                             R7 1 1
       75 GETUPVAL                         R8 2
       76 DUPTABLE                         R9 K34 [{["id"] = "TeamCreateChangeWarning", ["when"]}]
       77 GETTABLEKS                       R11 R0 K30 ["teamCreate"]
       79 GETTABLEKS                       R11 R11 K31 ["enabled"]
       81 GETTABLEKS                       R12 R1 K30 ["teamCreate"]
       83 GETTABLEKS                       R12 R12 K31 ["enabled"]
       85 JUMPIFNOTEQ                      R11 R12 ; [+2]
       87 LOADB                            R10 0 +1
       88 LOADB                            R10 1
       89 SETTABLEKS                       R10 R9 K33 ["when"]
       91 CALL                             R8 1 1
       92 GETUPVAL                         R9 5
       93 DUPTABLE                         R10 K36 [{["id"] = "CollaborationDivider"}]
       94 CALL                             R9 1 1
       95 GETUPVAL                         R10 1
       96 NEWTABLE                         R11 2 1
       98 LOADK                            R13 K37 ["DraftsMode"]
       99 SETTABLEKS                       R13 R11 K7 ["id"]
      101 LOADK                            R13 K24 ["settingsRow"]
      102 SETTABLEKS                       R13 R11 K16 ["variant"]
      104 GETUPVAL                         R12 4
      105 DUPTABLE                         R13 K39 [{["id"] = "DraftsModeEnabled", ["value"], ["editable"], ["hideLabel"] = True}]
      106 GETTABLEKS                       R14 R0 K40 ["draftsMode"]
      108 GETTABLEKS                       R14 R14 K31 ["enabled"]
      110 SETTABLEKS                       R14 R13 K26 ["value"]
      112 GETTABLEKS                       R14 R0 K41 ["server"]
      114 GETTABLEKS                       R14 R14 K42 ["teamCreateEnabled"]
      116 SETTABLEKS                       R14 R13 K5 ["editable"]
      118 CALL                             R12 1 -1
      119 SETLIST                          R11 R12 -1 [1]
      121 CALL                             R10 1 1
      122 GETUPVAL                         R11 2
      123 DUPTABLE                         R12 K44 [{["id"] = "EnableTeamCreateForDraftsMode", ["when"]}]
      124 GETTABLEKS                       R14 R0 K41 ["server"]
      126 GETTABLEKS                       R14 R14 K42 ["teamCreateEnabled"]
      128 NOT                              R13 R14
      129 SETTABLEKS                       R13 R12 K33 ["when"]
      131 CALL                             R11 1 1
      132 GETUPVAL                         R12 2
      133 DUPTABLE                         R13 K46 [{["id"] = "ServerRestartWarning", ["when"]}]
      134 GETTABLEKS                       R14 R0 K41 ["server"]
      136 GETTABLEKS                       R14 R14 K42 ["teamCreateEnabled"]
      138 JUMPIFNOT                        R14 ; [+12]
      139 GETTABLEKS                       R15 R0 K41 ["server"]
      141 GETTABLEKS                       R15 R15 K47 ["draftsModeEnabled"]
      143 GETTABLEKS                       R16 R0 K40 ["draftsMode"]
      145 GETTABLEKS                       R16 R16 K31 ["enabled"]
      147 JUMPIFNOTEQ                      R15 R16 ; [+2]
      149 LOADB                            R14 0 +1
      150 LOADB                            R14 1
      151 SETTABLEKS                       R14 R13 K33 ["when"]
      153 CALL                             R12 1 -1
      154 SETLIST                          R6 R7 -1 [1]
      156 CALL                             R5 1 1
      157 SETLIST                          R3 R4 2 [1]
      159 NEWTABLE                         R6 0 2
      161 GETUPVAL                         R7 3
      162 DUPTABLE                         R8 K54 [{["id"] = "Save", ["invoke"] = "submit", ["emphasis"] = True, ["disabledBy"] = "cannotSave"}]
      163 CALL                             R7 1 1
      164 GETUPVAL                         R8 3
      165 DUPTABLE                         R9 K57 [{["id"] = "Cancel", ["invoke"] = "cancel"}]
      166 CALL                             R8 1 -1
      167 SETLIST                          R6 R7 -1 [1]
      169 SETTABLEKS                       R6 R3 K58 ["footer"]
      171 CALL                             R2 1 -1
      172 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../../shared/src/form/FormLayout"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Layout"]
        7 GETTABLEKS                       R2 R0 K4 ["Group"]
        9 GETTABLEKS                       R3 R0 K5 ["Switch"]
       11 GETTABLEKS                       R4 R0 K6 ["Note"]
       13 GETTABLEKS                       R5 R0 K7 ["Divider"]
       15 GETTABLEKS                       R6 R0 K8 ["Action"]
       17 DUPCLOSURE                       R7 K9 [PROTO_0]
       18 CAPTURE                          VAL R1
       19 CAPTURE                          VAL R2
       20 CAPTURE                          VAL R4
       21 CAPTURE                          VAL R6
       22 CAPTURE                          VAL R3
       23 CAPTURE                          VAL R5
       24 RETURN                           R7 1
