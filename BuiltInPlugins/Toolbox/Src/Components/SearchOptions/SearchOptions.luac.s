PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Modal"]
        5 GETTABLEKS                       R0 R0 K2 ["onSearchOptionsMouse"]
        7 LOADB                            R1 1
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Modal"]
        5 GETTABLEKS                       R0 R0 K2 ["onSearchOptionsMouse"]
        7 LOADB                            R1 0
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R2 R1 K1 ["userSearch"]
        5 GETTABLEKS                       R3 R1 K2 ["Network"]
        7 GETTABLEKS                       R3 R3 K3 ["networkInterface"]
        9 MOVE                             R4 R0
       10 CALL                             R2 2 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 SETTABLEKS                       R0 R2 K0 ["searchTerm"]
        3 GETUPVAL                         R2 0
        4 SETTABLEKS                       R1 R2 K1 ["extraSearchDetails"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["debouncedUserSearch"]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R1
        1 GETIMPORT                        R2 K1 [pairs]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K2 ["sortsList"]
        6 CALL                             R2 1 3
        7 FORGPREP_NEXT                    R2
        8 GETTABLEKS                       R7 R6 K3 ["Key"]
       10 JUMPIFNOTEQ                      R7 R0 ; [+2]
       12 MOVE                             R1 R5
       13 FORGLOOP                         R2 2 ; [-6]
       15 GETUPVAL                         R2 0
       16 DUPTABLE                         R4 K5 [{"SortIndex"}]
       17 SETTABLEKS                       R1 R4 K4 ["SortIndex"]
       19 NAMECALL                         R2 R2 K6 ["setState"]
       21 CALL                             R2 2 0
       22 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onSearchOptionsClosed"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSearchOptionsClosed"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R1 K2 [{"SortIndex", "Creator"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["state"]
        4 GETTABLEKS                       R2 R2 K0 ["SortIndex"]
        6 SETTABLEKS                       R2 R1 K0 ["SortIndex"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K4 ["searchTerm"]
       11 SETTABLEKS                       R2 R1 K1 ["Creator"]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K3 ["state"]
       16 GETTABLEKS                       R2 R2 K5 ["minDuration"]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K6 ["MIN_AUDIO_SEARCH_DURATION"]
       21 JUMPIFNOTEQ                      R2 R3 ; [+11]
       23 GETUPVAL                         R2 0
       24 GETTABLEKS                       R2 R2 K3 ["state"]
       26 GETTABLEKS                       R2 R2 K7 ["maxDuration"]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K8 ["MAX_AUDIO_SEARCH_DURATION"]
       31 JUMPIFEQ                         R2 R3 ; [+18]
       33 DUPTABLE                         R2 K9 [{"minDuration", "maxDuration"}]
       34 GETUPVAL                         R3 0
       35 GETTABLEKS                       R3 R3 K3 ["state"]
       37 GETTABLEKS                       R3 R3 K5 ["minDuration"]
       39 SETTABLEKS                       R3 R2 K5 ["minDuration"]
       41 GETUPVAL                         R3 0
       42 GETTABLEKS                       R3 R3 K3 ["state"]
       44 GETTABLEKS                       R3 R3 K7 ["maxDuration"]
       46 SETTABLEKS                       R3 R2 K7 ["maxDuration"]
       48 SETTABLEKS                       R2 R1 K10 ["AudioSearch"]
       50 GETUPVAL                         R2 0
       51 GETTABLEKS                       R2 R2 K11 ["extraSearchDetails"]
       53 JUMPIFNOT                        R2 ; [+25]
       54 GETIMPORT                        R2 K13 [next]
       56 GETUPVAL                         R3 0
       57 GETTABLEKS                       R3 R3 K11 ["extraSearchDetails"]
       59 CALL                             R2 1 1
       60 JUMPIFEQKNIL                     R2 ; [+18]
       62 DUPTABLE                         R2 K16 [{"Name", "Id"}]
       63 GETUPVAL                         R3 0
       64 GETTABLEKS                       R3 R3 K11 ["extraSearchDetails"]
       66 GETTABLEKS                       R3 R3 K14 ["Name"]
       68 SETTABLEKS                       R3 R2 K14 ["Name"]
       70 GETUPVAL                         R3 0
       71 GETTABLEKS                       R3 R3 K11 ["extraSearchDetails"]
       73 GETTABLEKS                       R3 R3 K15 ["Id"]
       75 SETTABLEKS                       R3 R2 K15 ["Id"]
       77 SETTABLEKS                       R2 R1 K1 ["Creator"]
       79 GETUPVAL                         R2 0
       80 GETTABLEKS                       R2 R2 K3 ["state"]
       82 GETTABLEKS                       R2 R2 K17 ["includeUnverifiedCreators"]
       84 SETTABLEKS                       R2 R1 K17 ["includeUnverifiedCreators"]
       86 GETUPVAL                         R2 0
       87 DUPTABLE                         R4 K2 [{"SortIndex", "Creator"}]
       88 GETUPVAL                         R5 2
       89 GETTABLEKS                       R5 R5 K18 ["None"]
       91 SETTABLEKS                       R5 R4 K0 ["SortIndex"]
       93 GETUPVAL                         R5 2
       94 GETTABLEKS                       R5 R5 K18 ["None"]
       96 SETTABLEKS                       R5 R4 K1 ["Creator"]
       98 NAMECALL                         R2 R2 K19 ["setState"]
      100 CALL                             R2 2 0
      101 JUMPIFNOTEQKS                    R0 K20 ["Cancel"] ; [+6]
      103 GETUPVAL                         R2 0
      104 GETTABLEKS                       R2 R2 K21 ["cancel"]
      106 CALL                             R2 0 0
      107 RETURN                           R0 0
      108 JUMPIFNOTEQKS                    R0 K22 ["Apply"] ; [+6]
      110 GETUPVAL                         R2 0
      111 GETTABLEKS                       R2 R2 K23 ["apply"]
      113 MOVE                             R3 R1
      114 CALL                             R2 1 0
      115 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["state"]
        3 GETTABLEKS                       R2 R2 K1 ["minDuration"]
        5 JUMPIFNOTEQ                      R0 R2 ; [+8]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["state"]
       10 GETTABLEKS                       R2 R2 K2 ["maxDuration"]
       12 JUMPIFEQ                         R1 R2 ; [+10]
       14 GETUPVAL                         R2 0
       15 DUPTABLE                         R4 K3 [{"minDuration", "maxDuration"}]
       16 SETTABLEKS                       R0 R4 K1 ["minDuration"]
       18 SETTABLEKS                       R1 R4 K2 ["maxDuration"]
       20 NAMECALL                         R2 R2 K4 ["setState"]
       22 CALL                             R2 2 0
       23 RETURN                           R0 0

PROTO_9:
        0 DUPTABLE                         R1 K1 [{"includeUnverifiedCreators"}]
        1 GETTABLEKS                       R3 R0 K0 ["includeUnverifiedCreators"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["includeUnverifiedCreators"]
        6 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_9]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"windowSize"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 SETTABLEKS                       R4 R3 K0 ["windowSize"]
        6 NAMECALL                         R1 R1 K3 ["setState"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"contentSize"}]
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R3 R2 K0 ["contentSize"]
        5 NAMECALL                         R0 R0 K2 ["setState"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R1 K1 [spawn]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_14:
        0 JUMPIFNOT                        R0 ; [+25]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["props"]
        4 GETTABLEKS                       R1 R1 K1 ["Network"]
        6 GETTABLEKS                       R1 R1 K2 ["networkInterface"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K0 ["props"]
       11 GETTABLEKS                       R2 R2 K3 ["Settings"]
       13 LOADK                            R4 K4 ["Plugin"]
       14 NAMECALL                         R2 R2 K5 ["get"]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K0 ["props"]
       20 GETTABLEKS                       R3 R3 K6 ["searchWithOptions"]
       22 MOVE                             R4 R1
       23 MOVE                             R5 R2
       24 MOVE                             R6 R0
       25 CALL                             R3 3 0
       26 GETUPVAL                         R1 0
       27 GETTABLEKS                       R1 R1 K0 ["props"]
       29 GETTABLEKS                       R1 R1 K7 ["onSearchOptionsToggled"]
       31 JUMPIFNOT                        R1 ; [+6]
       32 GETUPVAL                         R1 0
       33 GETTABLEKS                       R1 R1 K0 ["props"]
       35 GETTABLEKS                       R1 R1 K7 ["onSearchOptionsToggled"]
       37 CALL                             R1 0 0
       38 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createRef"]
        3 CALL                             R2 0 1
        4 SETTABLEKS                       R2 R0 K1 ["layoutRef"]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["createRef"]
        9 CALL                             R2 0 1
       10 SETTABLEKS                       R2 R0 K2 ["containerRef"]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["createRef"]
       15 CALL                             R2 0 1
       16 SETTABLEKS                       R2 R0 K3 ["buttonsContainerRef"]
       18 LOADN                            R2 0
       19 SETTABLEKS                       R2 R0 K4 ["currentLayout"]
       21 GETTABLEKS                       R2 R1 K5 ["LiveSearchData"]
       23 GETTABLEKS                       R2 R2 K6 ["searchTerm"]
       25 SETTABLEKS                       R2 R0 K6 ["searchTerm"]
       27 NEWTABLE                         R2 0 0
       29 SETTABLEKS                       R2 R0 K7 ["extraSearchDetails"]
       31 GETTABLEKS                       R2 R0 K8 ["props"]
       33 GETTABLEKS                       R2 R2 K9 ["audioSearchInfo"]
       35 GETTABLEKS                       R3 R0 K8 ["props"]
       37 GETTABLEKS                       R3 R3 K10 ["includeUnverifiedCreators"]
       39 DUPTABLE                         R4 K15 [{["minDuration"], ["maxDuration"], ["SortIndex"] = , ["includeUnverifiedCreators"]}]
       40 JUMPIFNOT                        R2 ; [+3]
       41 GETTABLEKS                       R5 R2 K11 ["minDuration"]
       43 JUMPIF                           R5 ; [+3]
       44 GETUPVAL                         R5 1
       45 GETTABLEKS                       R5 R5 K16 ["MIN_AUDIO_SEARCH_DURATION"]
       47 SETTABLEKS                       R5 R4 K11 ["minDuration"]
       49 JUMPIFNOT                        R2 ; [+3]
       50 GETTABLEKS                       R5 R2 K12 ["maxDuration"]
       52 JUMPIF                           R5 ; [+3]
       53 GETUPVAL                         R5 1
       54 GETTABLEKS                       R5 R5 K17 ["MAX_AUDIO_SEARCH_DURATION"]
       56 SETTABLEKS                       R5 R4 K12 ["maxDuration"]
       58 SETTABLEKS                       R3 R4 K10 ["includeUnverifiedCreators"]
       60 SETTABLEKS                       R4 R0 K18 ["state"]
       62 NEWTABLE                         R4 0 0
       64 SETTABLEKS                       R4 R0 K19 ["sortsList"]
       66 NEWCLOSURE                       R4 P0
       67 CAPTURE                          VAL R0
       68 SETTABLEKS                       R4 R0 K20 ["mouseEnter"]
       70 NEWCLOSURE                       R4 P1
       71 CAPTURE                          VAL R0
       72 SETTABLEKS                       R4 R0 K21 ["mouseLeave"]
       74 GETUPVAL                         R4 2
       75 NEWCLOSURE                       R5 P2
       76 CAPTURE                          VAL R0
       77 GETUPVAL                         R6 3
       78 CALL                             R4 2 1
       79 SETTABLEKS                       R4 R0 K22 ["debouncedUserSearch"]
       81 NEWCLOSURE                       R4 P3
       82 CAPTURE                          VAL R0
       83 SETTABLEKS                       R4 R0 K23 ["updateSearch"]
       85 NEWCLOSURE                       R4 P4
       86 CAPTURE                          VAL R0
       87 SETTABLEKS                       R4 R0 K24 ["selectSort"]
       89 NEWCLOSURE                       R4 P5
       90 CAPTURE                          VAL R0
       91 SETTABLEKS                       R4 R0 K25 ["apply"]
       93 NEWCLOSURE                       R4 P6
       94 CAPTURE                          VAL R0
       95 SETTABLEKS                       R4 R0 K26 ["cancel"]
       97 NEWCLOSURE                       R4 P7
       98 CAPTURE                          VAL R0
       99 CAPTURE                          UPVAL U1
      100 CAPTURE                          UPVAL U0
      101 SETTABLEKS                       R4 R0 K27 ["footerButtonClicked"]
      103 NEWCLOSURE                       R4 P8
      104 CAPTURE                          VAL R0
      105 SETTABLEKS                       R4 R0 K28 ["onDurationChange"]
      107 NEWCLOSURE                       R4 P9
      108 CAPTURE                          VAL R0
      109 SETTABLEKS                       R4 R0 K29 ["onToggleIdVerified"]
      111 NEWCLOSURE                       R4 P10
      112 CAPTURE                          VAL R0
      113 SETTABLEKS                       R4 R0 K30 ["updateContainerSize"]
      115 NEWCLOSURE                       R4 P11
      116 CAPTURE                          VAL R0
      117 SETTABLEKS                       R4 R0 K31 ["updateContentsSize"]
      119 NEWCLOSURE                       R4 P12
      120 CAPTURE                          VAL R0
      121 SETTABLEKS                       R4 R0 K32 ["onSearchOptionsClosed"]
      123 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 DUPTABLE                         R4 K2 [{"LayoutOrder"}]
        5 NAMECALL                         R5 R0 K3 ["nextLayout"]
        7 CALL                             R5 1 1
        8 SETTABLEKS                       R5 R4 K1 ["LayoutOrder"]
       10 CALL                             R2 2 -1
       11 RETURN                           R2 -1

PROTO_17:
        0 LOADN                            R1 0
        1 SETTABLEKS                       R1 R0 K0 ["currentLayout"]
        3 RETURN                           R0 0

PROTO_18:
        0 GETTABLEKS                       R2 R0 K1 ["currentLayout"]
        2 ADDK                             R1 R2 K0 [1]
        3 SETTABLEKS                       R1 R0 K1 ["currentLayout"]
        5 GETTABLEKS                       R1 R0 K1 ["currentLayout"]
        7 RETURN                           R1 1

PROTO_19:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R2 R0 K1 ["props"]
        4 GETTABLEKS                       R2 R2 K2 ["Stylizer"]
        6 GETTABLEKS                       R3 R2 K3 ["searchOptions"]
        8 GETTABLEKS                       R4 R0 K1 ["props"]
       10 GETTABLEKS                       R4 R4 K4 ["LiveSearchData"]
       12 GETTABLEKS                       R5 R1 K5 ["minDuration"]
       14 GETTABLEKS                       R6 R1 K6 ["maxDuration"]
       16 GETTABLEKS                       R7 R0 K1 ["props"]
       18 GETTABLEKS                       R7 R7 K7 ["Localization"]
       20 LOADK                            R10 K8 ["General"]
       21 LOADK                            R11 K9 ["SearchOptionAudioLength"]
       22 NAMECALL                         R8 R7 K10 ["getText"]
       24 CALL                             R8 3 1
       25 LOADK                            R11 K8 ["General"]
       26 LOADK                            R12 K11 ["SearchOptionsIncludeUnverifiedDescription"]
       27 NAMECALL                         R9 R7 K10 ["getText"]
       29 CALL                             R9 3 1
       30 LOADK                            R12 K8 ["General"]
       31 LOADK                            R13 K12 ["SearchOptionsIncludeUnverifiedHeader"]
       32 NAMECALL                         R10 R7 K10 ["getText"]
       34 CALL                             R10 3 1
       35 LOADK                            R13 K8 ["General"]
       36 LOADK                            R14 K13 ["SearchOptionsIncludeUnverifiedTooltip"]
       37 NAMECALL                         R11 R7 K10 ["getText"]
       39 CALL                             R11 3 1
       40 GETTABLEKS                       R12 R0 K1 ["props"]
       42 GETTABLEKS                       R12 R12 K14 ["categoryName"]
       44 GETUPVAL                         R13 0
       45 GETTABLEKS                       R13 R13 K15 ["categoryIsAudio"]
       47 MOVE                             R14 R12
       48 CALL                             R13 1 1
       49 LOADB                            R14 1
       50 GETUPVAL                         R15 1
       51 CALL                             R15 0 1
       52 JUMPIFNOT                        R15 ; [+1]
       53 LOADB                            R14 0
       54 NEWTABLE                         R15 0 5
       56 DUPTABLE                         R16 K19 [{["Key"] = "Relevance", ["Text"]}]
       57 LOADK                            R19 K8 ["General"]
       58 LOADK                            R20 K20 ["SortByRelevance"]
       59 NAMECALL                         R17 R7 K10 ["getText"]
       61 CALL                             R17 3 1
       62 SETTABLEKS                       R17 R16 K18 ["Text"]
       64 DUPTABLE                         R17 K22 [{["Key"] = "MostTaken", ["Text"]}]
       65 LOADK                            R20 K8 ["General"]
       66 LOADK                            R21 K23 ["SortByMostTaken"]
       67 NAMECALL                         R18 R7 K10 ["getText"]
       69 CALL                             R18 3 1
       70 SETTABLEKS                       R18 R17 K18 ["Text"]
       72 DUPTABLE                         R18 K25 [{["Key"] = "Favorites", ["Text"]}]
       73 LOADK                            R21 K8 ["General"]
       74 LOADK                            R22 K26 ["SortByFavorites"]
       75 NAMECALL                         R19 R7 K10 ["getText"]
       77 CALL                             R19 3 1
       78 SETTABLEKS                       R19 R18 K18 ["Text"]
       80 DUPTABLE                         R19 K28 [{["Key"] = "Updated", ["Text"]}]
       81 LOADK                            R22 K8 ["General"]
       82 LOADK                            R23 K29 ["SortByUpdated"]
       83 NAMECALL                         R20 R7 K10 ["getText"]
       85 CALL                             R20 3 1
       86 SETTABLEKS                       R20 R19 K18 ["Text"]
       88 DUPTABLE                         R20 K31 [{["Key"] = "Ratings", ["Text"]}]
       89 LOADK                            R23 K8 ["General"]
       90 LOADK                            R24 K32 ["SortByRatings"]
       91 NAMECALL                         R21 R7 K10 ["getText"]
       93 CALL                             R21 3 1
       94 SETTABLEKS                       R21 R20 K18 ["Text"]
       96 SETLIST                          R15 R16 5 [1]
       98 SETTABLEKS                       R15 R0 K33 ["sortsList"]
      100 GETTABLEKS                       R15 R0 K0 ["state"]
      102 GETTABLEKS                       R15 R15 K34 ["SortIndex"]
      104 JUMPIF                           R15 ; [+4]
      105 GETTABLEKS                       R15 R0 K1 ["props"]
      107 GETTABLEKS                       R15 R15 K34 ["SortIndex"]
      109 GETTABLEKS                       R17 R0 K33 ["sortsList"]
      111 GETTABLE                         R16 R17 R15
      112 GETTABLEKS                       R16 R16 K16 ["Key"]
      114 GETUPVAL                         R17 2
      115 GETTABLEKS                       R17 R17 K35 ["TAB_WIDGET_HEIGHT"]
      117 NAMECALL                         R18 R0 K36 ["resetLayout"]
      119 CALL                             R18 1 0
      120 GETUPVAL                         R19 3
      121 CALL                             R19 0 1
      122 NOT                              R18 R19
      123 MOVE                             R19 R14
      124 JUMPIFNOT                        R19 ; [+1]
      125 NOT                              R19 R13
      126 GETUPVAL                         R21 2
      127 GETTABLEKS                       R21 R21 K37 ["HEADER_HEIGHT"]
      129 ADD                              R20 R17 R21
      130 LOADNIL                          R21
      131 GETTABLEKS                       R22 R0 K0 ["state"]
      133 GETTABLEKS                       R22 R22 K38 ["contentSize"]
      135 JUMPIFNOT                        R22 ; [+17]
      136 GETIMPORT                        R22 K41 [UDim2.fromOffset]
      138 GETTABLEKS                       R23 R0 K0 ["state"]
      140 GETTABLEKS                       R23 R23 K38 ["contentSize"]
      142 GETTABLEKS                       R23 R23 K42 ["X"]
      144 GETTABLEKS                       R24 R0 K0 ["state"]
      146 GETTABLEKS                       R24 R24 K38 ["contentSize"]
      148 GETTABLEKS                       R24 R24 K43 ["Y"]
      150 CALL                             R22 2 1
      151 MOVE                             R21 R22
      152 JUMP                             ; [+8]
      153 GETIMPORT                        R22 K45 [UDim2.new]
      155 LOADN                            R23 0
      156 LOADN                            R24 0
      157 LOADN                            R25 0
      158 LOADN                            R26 0
      159 CALL                             R22 4 1
      160 MOVE                             R21 R22
      161 LOADB                            R22 1
      162 GETIMPORT                        R23 K47 [UDim2.fromScale]
      164 LOADN                            R24 1
      165 LOADN                            R25 1
      166 CALL                             R23 2 1
      167 GETTABLEKS                       R24 R0 K48 ["containerRef"]
      169 GETTABLEKS                       R24 R24 K49 ["current"]
      171 JUMPIFNOT                        R24 ; [+26]
      172 GETTABLEKS                       R25 R0 K48 ["containerRef"]
      174 GETTABLEKS                       R25 R25 K49 ["current"]
      176 GETTABLEKS                       R25 R25 K50 ["AbsoluteSize"]
      178 GETTABLEKS                       R25 R25 K43 ["Y"]
      180 ADDK                             R26 R20 K51 [40]
      181 SUB                              R24 R25 R26
      182 GETTABLEKS                       R26 R21 K43 ["Y"]
      184 GETTABLEKS                       R26 R26 K53 ["Offset"]
      186 ADDK                             R25 R26 K52 [42]
      187 JUMPIFNOTLT                      R25 R24 ; [+10]
      189 GETIMPORT                        R26 K45 [UDim2.new]
      191 LOADN                            R27 1
      192 LOADN                            R28 0
      193 LOADN                            R29 0
      194 MOVE                             R30 R25
      195 CALL                             R26 4 1
      196 MOVE                             R23 R26
      197 LOADB                            R22 0
      198 DUPTABLE                         R24 K55 [{"Main"}]
      199 GETUPVAL                         R25 4
      200 GETTABLEKS                       R25 R25 K56 ["createElement"]
      202 LOADK                            R26 K57 ["Frame"]
      203 NEWTABLE                         R27 8 0
      205 LOADN                            R28 1
      206 SETTABLEKS                       R28 R27 K58 ["BackgroundTransparency"]
      208 GETIMPORT                        R28 K60 [Vector2.new]
      210 LOADN                            R29 1
      211 LOADN                            R30 0
      212 CALL                             R28 2 1
      213 SETTABLEKS                       R28 R27 K61 ["AnchorPoint"]
      215 GETIMPORT                        R28 K45 [UDim2.new]
      217 LOADN                            R29 1
      218 LOADN                            R30 -4
      219 LOADN                            R31 0
      220 ADDK                             R32 R20 K62 [4]
      221 CALL                             R28 4 1
      222 SETTABLEKS                       R28 R27 K63 ["Position"]
      224 GETIMPORT                        R28 K45 [UDim2.new]
      226 LOADN                            R29 0
      227 GETUPVAL                         R30 2
      228 GETTABLEKS                       R30 R30 K64 ["TOOLBOX_MIN_WIDTH"]
      230 LOADN                            R31 1
      231 ADDK                             R34 R20 K65 [8]
      232 ADDK                             R33 R34 K52 [42]
      233 MINUS                            R32 R33
      234 CALL                             R28 4 1
      235 SETTABLEKS                       R28 R27 K66 ["Size"]
      237 GETUPVAL                         R28 4
      238 GETTABLEKS                       R28 R28 K67 ["Ref"]
      240 GETTABLEKS                       R29 R0 K48 ["containerRef"]
      242 SETTABLE                         R29 R27 R28
      243 GETUPVAL                         R28 4
      244 GETTABLEKS                       R28 R28 K68 ["Change"]
      246 GETTABLEKS                       R28 R28 K50 ["AbsoluteSize"]
      248 GETTABLEKS                       R29 R0 K69 ["updateContainerSize"]
      250 SETTABLE                         R29 R27 R28
      251 DUPTABLE                         R28 K71 [{"Contents"}]
      252 GETUPVAL                         R29 4
      253 GETTABLEKS                       R29 R29 K56 ["createElement"]
      255 LOADK                            R30 K57 ["Frame"]
      256 NEWTABLE                         R31 8 0
      258 GETTABLEKS                       R32 R3 K72 ["background"]
      260 SETTABLEKS                       R32 R31 K73 ["BackgroundColor3"]
      262 GETTABLEKS                       R32 R3 K74 ["border"]
      264 SETTABLEKS                       R32 R31 K75 ["BorderColor3"]
      266 LOADN                            R32 0
      267 SETTABLEKS                       R32 R31 K58 ["BackgroundTransparency"]
      269 SETTABLEKS                       R23 R31 K66 ["Size"]
      271 GETUPVAL                         R32 4
      272 GETTABLEKS                       R32 R32 K76 ["Event"]
      274 GETTABLEKS                       R32 R32 K77 ["MouseEnter"]
      276 GETTABLEKS                       R33 R0 K78 ["mouseEnter"]
      278 SETTABLE                         R33 R31 R32
      279 GETUPVAL                         R32 4
      280 GETTABLEKS                       R32 R32 K76 ["Event"]
      282 GETTABLEKS                       R32 R32 K79 ["MouseLeave"]
      284 GETTABLEKS                       R33 R0 K80 ["mouseLeave"]
      286 SETTABLE                         R33 R31 R32
      287 DUPTABLE                         R32 K83 [{"Container", "BottomButtonsContainer"}]
      288 GETUPVAL                         R33 4
      289 GETTABLEKS                       R33 R33 K56 ["createElement"]
      291 GETUPVAL                         R34 5
      292 DUPTABLE                         R35 K89 [{["Position"], ["Size"], ["OnCanvasResize"], ["Layout"], ["AutoSizeCanvas"] = True, ["AutoSizeLayoutOptions"]}]
      293 GETIMPORT                        R36 K45 [UDim2.new]
      295 LOADN                            R37 0
      296 LOADN                            R38 0
      297 LOADN                            R39 0
      298 LOADN                            R40 0
      299 CALL                             R36 4 1
      300 SETTABLEKS                       R36 R35 K63 ["Position"]
      302 GETIMPORT                        R36 K45 [UDim2.new]
      304 LOADN                            R37 1
      305 LOADN                            R38 0
      306 LOADN                            R39 1
      307 LOADN                            R40 -42
      308 CALL                             R36 4 1
      309 SETTABLEKS                       R36 R35 K66 ["Size"]
      311 GETTABLEKS                       R36 R0 K90 ["updateContentsSize"]
      313 SETTABLEKS                       R36 R35 K84 ["OnCanvasResize"]
      315 GETIMPORT                        R36 K94 [Enum.FillDirection.Vertical]
      317 SETTABLEKS                       R36 R35 K85 ["Layout"]
      319 DUPTABLE                         R36 K97 [{"SortOrder", "Padding"}]
      320 GETIMPORT                        R37 K99 [Enum.SortOrder.LayoutOrder]
      322 SETTABLEKS                       R37 R36 K95 ["SortOrder"]
      324 GETIMPORT                        R37 K101 [UDim.new]
      326 LOADN                            R38 0
      327 LOADN                            R39 10
      328 CALL                             R37 2 1
      329 SETTABLEKS                       R37 R36 K96 ["Padding"]
      331 SETTABLEKS                       R36 R35 K88 ["AutoSizeLayoutOptions"]
      333 DUPTABLE                         R36 K110 [{"Padding", "AllViews", "Separator", "Creator", "Separator1", "AudioSearchHeader", "Separator2", "SortBy", "ViewPadding"}]
      334 GETUPVAL                         R37 4
      335 GETTABLEKS                       R37 R37 K56 ["createElement"]
      337 LOADK                            R38 K111 ["UIPadding"]
      338 DUPTABLE                         R39 K116 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      339 GETIMPORT                        R40 K101 [UDim.new]
      341 LOADN                            R41 0
      342 LOADN                            R42 10
      343 CALL                             R40 2 1
      344 SETTABLEKS                       R40 R39 K112 ["PaddingLeft"]
      346 GETIMPORT                        R40 K101 [UDim.new]
      348 LOADN                            R41 0
      349 LOADN                            R42 10
      350 CALL                             R40 2 1
      351 SETTABLEKS                       R40 R39 K113 ["PaddingRight"]
      353 GETIMPORT                        R40 K101 [UDim.new]
      355 LOADN                            R41 0
      356 LOADN                            R42 10
      357 CALL                             R40 2 1
      358 SETTABLEKS                       R40 R39 K114 ["PaddingTop"]
      360 GETIMPORT                        R40 K101 [UDim.new]
      362 LOADN                            R41 0
      363 LOADN                            R42 10
      364 CALL                             R40 2 1
      365 SETTABLEKS                       R40 R39 K115 ["PaddingBottom"]
      367 CALL                             R37 2 1
      368 SETTABLEKS                       R37 R36 K96 ["Padding"]
      370 GETUPVAL                         R37 4
      371 GETTABLEKS                       R37 R37 K56 ["createElement"]
      373 GETUPVAL                         R38 6
      374 DUPTABLE                         R39 K118 [{"Header", "LayoutOrder"}]
      375 LOADK                            R42 K8 ["General"]
      376 LOADK                            R43 K119 ["SearchOptionsAllViews"]
      377 NAMECALL                         R40 R7 K10 ["getText"]
      379 CALL                             R40 3 1
      380 SETTABLEKS                       R40 R39 K117 ["Header"]
      382 NAMECALL                         R40 R0 K120 ["nextLayout"]
      384 CALL                             R40 1 1
      385 SETTABLEKS                       R40 R39 K98 ["LayoutOrder"]
      387 DUPTABLE                         R40 K122 [{"CheckboxAndDescriptionContainer"}]
      388 GETUPVAL                         R41 4
      389 GETTABLEKS                       R41 R41 K56 ["createElement"]
      391 GETUPVAL                         R42 7
      392 DUPTABLE                         R43 K127 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Spacing"] = 3}]
      393 GETIMPORT                        R44 K129 [Enum.AutomaticSize.XY]
      395 SETTABLEKS                       R44 R43 K123 ["AutomaticSize"]
      397 GETIMPORT                        R44 K131 [Enum.HorizontalAlignment.Left]
      399 SETTABLEKS                       R44 R43 K124 ["HorizontalAlignment"]
      401 GETIMPORT                        R44 K94 [Enum.FillDirection.Vertical]
      403 SETTABLEKS                       R44 R43 K85 ["Layout"]
      405 NAMECALL                         R44 R0 K120 ["nextLayout"]
      407 CALL                             R44 1 1
      408 SETTABLEKS                       R44 R43 K98 ["LayoutOrder"]
      410 DUPTABLE                         R44 K134 [{"IncludeUnverifiedToggle", "VerifiedDescriptionContainer"}]
      411 GETUPVAL                         R45 4
      412 GETTABLEKS                       R45 R45 K56 ["createElement"]
      414 GETUPVAL                         R46 8
      415 DUPTABLE                         R47 K138 [{["Checked"], ["LayoutOrder"], ["OnClick"], ["Text"], ["TextWrapped"] = True}]
      416 GETTABLEKS                       R48 R1 K139 ["includeUnverifiedCreators"]
      418 SETTABLEKS                       R48 R47 K135 ["Checked"]
      420 NAMECALL                         R48 R0 K120 ["nextLayout"]
      422 CALL                             R48 1 1
      423 SETTABLEKS                       R48 R47 K98 ["LayoutOrder"]
      425 GETTABLEKS                       R48 R0 K140 ["onToggleIdVerified"]
      427 SETTABLEKS                       R48 R47 K136 ["OnClick"]
      429 SETTABLEKS                       R10 R47 K18 ["Text"]
      431 CALL                             R45 2 1
      432 SETTABLEKS                       R45 R44 K132 ["IncludeUnverifiedToggle"]
      434 GETUPVAL                         R45 4
      435 GETTABLEKS                       R45 R45 K56 ["createElement"]
      437 GETUPVAL                         R46 7
      438 DUPTABLE                         R47 K143 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Padding"], ["Spacing"] = 6, ["VerticalAlignment"]}]
      439 GETIMPORT                        R48 K129 [Enum.AutomaticSize.XY]
      441 SETTABLEKS                       R48 R47 K123 ["AutomaticSize"]
      443 GETIMPORT                        R48 K131 [Enum.HorizontalAlignment.Left]
      445 SETTABLEKS                       R48 R47 K124 ["HorizontalAlignment"]
      447 GETIMPORT                        R48 K145 [Enum.FillDirection.Horizontal]
      449 SETTABLEKS                       R48 R47 K85 ["Layout"]
      451 NAMECALL                         R48 R0 K120 ["nextLayout"]
      453 CALL                             R48 1 1
      454 SETTABLEKS                       R48 R47 K98 ["LayoutOrder"]
      456 DUPTABLE                         R48 K147 [{["Left"] = 24}]
      457 SETTABLEKS                       R48 R47 K96 ["Padding"]
      459 GETIMPORT                        R48 K149 [Enum.VerticalAlignment.Top]
      461 SETTABLEKS                       R48 R47 K142 ["VerticalAlignment"]
      463 DUPTABLE                         R48 K152 [{"Image", "VerifiedDescription"}]
      464 GETUPVAL                         R49 4
      465 GETTABLEKS                       R49 R49 K56 ["createElement"]
      467 GETUPVAL                         R50 9
      468 DUPTABLE                         R51 K154 [{"AnchorPoint", "Image", "ImageColor3", "LayoutOrder", "Size"}]
      469 GETIMPORT                        R52 K60 [Vector2.new]
      471 LOADN                            R53 0
      472 LOADK                            R54 K155 [0.5]
      473 CALL                             R52 2 1
      474 SETTABLEKS                       R52 R51 K61 ["AnchorPoint"]
      476 GETUPVAL                         R52 10
      477 GETTABLEKS                       R52 R52 K156 ["WARNING_ICON_SMALL"]
      479 SETTABLEKS                       R52 R51 K150 ["Image"]
      481 GETTABLEKS                       R52 R3 K157 ["warningIconColor"]
      483 SETTABLEKS                       R52 R51 K153 ["ImageColor3"]
      485 NAMECALL                         R52 R0 K120 ["nextLayout"]
      487 CALL                             R52 1 1
      488 SETTABLEKS                       R52 R51 K98 ["LayoutOrder"]
      490 GETIMPORT                        R52 K41 [UDim2.fromOffset]
      492 LOADN                            R53 16
      493 LOADN                            R54 16
      494 CALL                             R52 2 1
      495 SETTABLEKS                       R52 R51 K66 ["Size"]
      497 DUPTABLE                         R52 K159 [{"Tooltip"}]
      498 GETUPVAL                         R53 4
      499 GETTABLEKS                       R53 R53 K56 ["createElement"]
      501 GETUPVAL                         R54 11
      502 DUPTABLE                         R55 K162 [{["Text"], ["Priority"] = 11}]
      503 SETTABLEKS                       R11 R55 K18 ["Text"]
      505 CALL                             R53 2 1
      506 SETTABLEKS                       R53 R52 K158 ["Tooltip"]
      508 CALL                             R49 3 1
      509 SETTABLEKS                       R49 R48 K150 ["Image"]
      511 GETUPVAL                         R49 4
      512 GETTABLEKS                       R49 R49 K56 ["createElement"]
      514 GETUPVAL                         R50 12
      515 DUPTABLE                         R51 K168 [{["AutomaticSize"], ["LayoutOrder"], ["Style"] = "SubText", ["Text"], ["TextSize"] = 14, ["TextWrapped"] = True, ["TextXAlignment"]}]
      516 GETIMPORT                        R52 K129 [Enum.AutomaticSize.XY]
      518 SETTABLEKS                       R52 R51 K123 ["AutomaticSize"]
      520 NAMECALL                         R52 R0 K120 ["nextLayout"]
      522 CALL                             R52 1 1
      523 SETTABLEKS                       R52 R51 K98 ["LayoutOrder"]
      525 SETTABLEKS                       R9 R51 K18 ["Text"]
      527 GETIMPORT                        R52 K169 [Enum.TextXAlignment.Left]
      529 SETTABLEKS                       R52 R51 K167 ["TextXAlignment"]
      531 CALL                             R49 2 1
      532 SETTABLEKS                       R49 R48 K151 ["VerifiedDescription"]
      534 CALL                             R45 3 1
      535 SETTABLEKS                       R45 R44 K133 ["VerifiedDescriptionContainer"]
      537 CALL                             R41 3 1
      538 SETTABLEKS                       R41 R40 K121 ["CheckboxAndDescriptionContainer"]
      540 CALL                             R37 3 1
      541 SETTABLEKS                       R37 R36 K102 ["AllViews"]
      543 GETTABLEKS                       R39 R3 K170 ["separator"]
      545 NAMECALL                         R37 R0 K171 ["createSeparator"]
      547 CALL                             R37 2 1
      548 SETTABLEKS                       R37 R36 K103 ["Separator"]
      550 MOVE                             R37 R14
      551 JUMPIFNOT                        R37 ; [+44]
      552 GETUPVAL                         R37 4
      553 GETTABLEKS                       R37 R37 K56 ["createElement"]
      555 GETUPVAL                         R38 6
      556 DUPTABLE                         R39 K172 [{"LayoutOrder", "Header"}]
      557 NAMECALL                         R40 R0 K120 ["nextLayout"]
      559 CALL                             R40 1 1
      560 SETTABLEKS                       R40 R39 K98 ["LayoutOrder"]
      562 LOADK                            R42 K8 ["General"]
      563 LOADK                            R43 K173 ["SearchOptionCreator"]
      564 NAMECALL                         R40 R7 K10 ["getText"]
      566 CALL                             R40 3 1
      567 SETTABLEKS                       R40 R39 K117 ["Header"]
      569 DUPTABLE                         R40 K175 [{"SearchBar"}]
      570 GETUPVAL                         R41 4
      571 GETTABLEKS                       R41 R41 K56 ["createElement"]
      573 GETUPVAL                         R42 13
      574 DUPTABLE                         R43 K182 [{["defaultTextKey"] = "SearchBarCreatorText", ["searchTerm"], ["results"], ["updateSearch"], ["width"]}]
      575 GETTABLEKS                       R44 R4 K178 ["searchTerm"]
      577 SETTABLEKS                       R44 R43 K178 ["searchTerm"]
      579 GETTABLEKS                       R44 R4 K179 ["results"]
      581 SETTABLEKS                       R44 R43 K179 ["results"]
      583 GETTABLEKS                       R44 R0 K180 ["updateSearch"]
      585 SETTABLEKS                       R44 R43 K180 ["updateSearch"]
      587 GETUPVAL                         R44 2
      588 GETTABLEKS                       R44 R44 K183 ["SEARCH_BAR_WIDTH"]
      590 SETTABLEKS                       R44 R43 K181 ["width"]
      592 CALL                             R41 2 1
      593 SETTABLEKS                       R41 R40 K174 ["SearchBar"]
      595 CALL                             R37 3 1
      596 SETTABLEKS                       R37 R36 K104 ["Creator"]
      598 MOVE                             R37 R19
      599 JUMPIFNOT                        R37 ; [+5]
      600 GETTABLEKS                       R39 R3 K170 ["separator"]
      602 NAMECALL                         R37 R0 K171 ["createSeparator"]
      604 CALL                             R37 2 1
      605 SETTABLEKS                       R37 R36 K105 ["Separator1"]
      607 MOVE                             R37 R13
      608 JUMPIFNOT                        R37 ; [+30]
      609 GETUPVAL                         R37 4
      610 GETTABLEKS                       R37 R37 K56 ["createElement"]
      612 GETUPVAL                         R38 6
      613 DUPTABLE                         R39 K172 [{"LayoutOrder", "Header"}]
      614 NAMECALL                         R40 R0 K120 ["nextLayout"]
      616 CALL                             R40 1 1
      617 SETTABLEKS                       R40 R39 K98 ["LayoutOrder"]
      619 SETTABLEKS                       R8 R39 K117 ["Header"]
      621 DUPTABLE                         R40 K185 [{"AudioSearch"}]
      622 GETUPVAL                         R41 4
      623 GETTABLEKS                       R41 R41 K56 ["createElement"]
      625 GETUPVAL                         R42 14
      626 DUPTABLE                         R43 K187 [{"minDuration", "maxDuration", "onDurationChange"}]
      627 SETTABLEKS                       R5 R43 K5 ["minDuration"]
      629 SETTABLEKS                       R6 R43 K6 ["maxDuration"]
      631 GETTABLEKS                       R44 R0 K186 ["onDurationChange"]
      633 SETTABLEKS                       R44 R43 K186 ["onDurationChange"]
      635 CALL                             R41 2 1
      636 SETTABLEKS                       R41 R40 K184 ["AudioSearch"]
      638 CALL                             R37 3 1
      639 SETTABLEKS                       R37 R36 K106 ["AudioSearchHeader"]
      641 MOVE                             R37 R13
      642 JUMPIFNOT                        R37 ; [+5]
      643 GETTABLEKS                       R39 R3 K170 ["separator"]
      645 NAMECALL                         R37 R0 K171 ["createSeparator"]
      647 CALL                             R37 2 1
      648 SETTABLEKS                       R37 R36 K107 ["Separator2"]
      650 MOVE                             R37 R18
      651 JUMPIFNOT                        R37 ; [+37]
      652 GETUPVAL                         R37 4
      653 GETTABLEKS                       R37 R37 K56 ["createElement"]
      655 GETUPVAL                         R38 6
      656 DUPTABLE                         R39 K172 [{"LayoutOrder", "Header"}]
      657 NAMECALL                         R40 R0 K120 ["nextLayout"]
      659 CALL                             R40 1 1
      660 SETTABLEKS                       R40 R39 K98 ["LayoutOrder"]
      662 LOADK                            R42 K8 ["General"]
      663 LOADK                            R43 K188 ["SearchOptionSort"]
      664 NAMECALL                         R40 R7 K10 ["getText"]
      666 CALL                             R40 3 1
      667 SETTABLEKS                       R40 R39 K117 ["Header"]
      669 DUPTABLE                         R40 K190 [{"RadioButtons"}]
      670 GETUPVAL                         R41 4
      671 GETTABLEKS                       R41 R41 K56 ["createElement"]
      673 GETUPVAL                         R42 15
      674 DUPTABLE                         R43 K193 [{"Buttons", "SelectedKey", "OnClick"}]
      675 GETTABLEKS                       R44 R0 K33 ["sortsList"]
      677 SETTABLEKS                       R44 R43 K191 ["Buttons"]
      679 SETTABLEKS                       R16 R43 K192 ["SelectedKey"]
      681 GETTABLEKS                       R44 R0 K194 ["selectSort"]
      683 SETTABLEKS                       R44 R43 K136 ["OnClick"]
      685 CALL                             R41 2 1
      686 SETTABLEKS                       R41 R40 K189 ["RadioButtons"]
      688 CALL                             R37 3 1
      689 SETTABLEKS                       R37 R36 K108 ["SortBy"]
      691 MOVE                             R37 R18
      692 JUMPIFNOT                        R37 ; [+20]
      693 GETUPVAL                         R37 4
      694 GETTABLEKS                       R37 R37 K56 ["createElement"]
      696 LOADK                            R38 K57 ["Frame"]
      697 DUPTABLE                         R39 K196 [{["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"]}]
      698 GETIMPORT                        R40 K45 [UDim2.new]
      700 LOADN                            R41 1
      701 LOADN                            R42 0
      702 LOADN                            R43 0
      703 LOADN                            R44 10
      704 CALL                             R40 4 1
      705 SETTABLEKS                       R40 R39 K66 ["Size"]
      707 NAMECALL                         R40 R0 K120 ["nextLayout"]
      709 CALL                             R40 1 1
      710 SETTABLEKS                       R40 R39 K98 ["LayoutOrder"]
      712 CALL                             R37 2 1
      713 SETTABLEKS                       R37 R36 K109 ["ViewPadding"]
      715 CALL                             R33 3 1
      716 SETTABLEKS                       R33 R32 K81 ["Container"]
      718 GETUPVAL                         R33 4
      719 GETTABLEKS                       R33 R33 K56 ["createElement"]
      721 LOADK                            R34 K57 ["Frame"]
      722 DUPTABLE                         R35 K198 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["ZIndex"] = 3}]
      723 GETIMPORT                        R36 K45 [UDim2.new]
      725 LOADN                            R37 1
      726 LOADN                            R38 0
      727 LOADN                            R39 0
      728 LOADN                            R40 42
      729 CALL                             R36 4 1
      730 SETTABLEKS                       R36 R35 K66 ["Size"]
      732 GETIMPORT                        R36 K45 [UDim2.new]
      734 LOADN                            R37 0
      735 LOADN                            R38 0
      736 LOADN                            R39 1
      737 LOADN                            R40 -42
      738 CALL                             R36 4 1
      739 SETTABLEKS                       R36 R35 K63 ["Position"]
      741 DUPTABLE                         R36 K201 [{"Padding", "GradientOverlay", "Separator", "Footer"}]
      742 GETUPVAL                         R37 4
      743 GETTABLEKS                       R37 R37 K56 ["createElement"]
      745 LOADK                            R38 K111 ["UIPadding"]
      746 DUPTABLE                         R39 K202 [{"PaddingLeft", "PaddingRight"}]
      747 GETIMPORT                        R40 K101 [UDim.new]
      749 LOADN                            R41 0
      750 LOADN                            R42 10
      751 CALL                             R40 2 1
      752 SETTABLEKS                       R40 R39 K112 ["PaddingLeft"]
      754 GETIMPORT                        R40 K101 [UDim.new]
      756 LOADN                            R41 0
      757 LOADN                            R42 10
      758 CALL                             R40 2 1
      759 SETTABLEKS                       R40 R39 K113 ["PaddingRight"]
      761 CALL                             R37 2 1
      762 SETTABLEKS                       R37 R36 K96 ["Padding"]
      764 MOVE                             R37 R22
      765 JUMPIFNOT                        R37 ; [+78]
      766 GETUPVAL                         R37 4
      767 GETTABLEKS                       R37 R37 K56 ["createElement"]
      769 LOADK                            R38 K57 ["Frame"]
      770 DUPTABLE                         R39 K203 [{"LayoutOrder", "Size", "Position", "BackgroundColor3", "BorderColor3"}]
      771 NAMECALL                         R40 R0 K120 ["nextLayout"]
      773 CALL                             R40 1 1
      774 SETTABLEKS                       R40 R39 K98 ["LayoutOrder"]
      776 GETIMPORT                        R40 K45 [UDim2.new]
      778 LOADN                            R41 1
      779 LOADN                            R42 -8
      780 LOADN                            R43 0
      781 LOADN                            R44 20
      782 CALL                             R40 4 1
      783 SETTABLEKS                       R40 R39 K66 ["Size"]
      785 GETIMPORT                        R40 K41 [UDim2.fromOffset]
      787 LOADN                            R41 0
      788 LOADN                            R42 -20
      789 CALL                             R40 2 1
      790 SETTABLEKS                       R40 R39 K63 ["Position"]
      792 GETIMPORT                        R40 K205 [Color3.new]
      794 LOADN                            R41 1
      795 LOADN                            R42 1
      796 LOADN                            R43 1
      797 CALL                             R40 3 1
      798 SETTABLEKS                       R40 R39 K73 ["BackgroundColor3"]
      800 GETIMPORT                        R40 K205 [Color3.new]
      802 LOADN                            R41 1
      803 LOADN                            R42 1
      804 LOADN                            R43 1
      805 CALL                             R40 3 1
      806 SETTABLEKS                       R40 R39 K75 ["BorderColor3"]
      808 DUPTABLE                         R40 K207 [{"Gradient"}]
      809 GETUPVAL                         R41 4
      810 GETTABLEKS                       R41 R41 K56 ["createElement"]
      812 LOADK                            R42 K208 ["UIGradient"]
      813 DUPTABLE                         R43 K213 [{["Color"], ["Rotation"] = 90, ["Transparency"]}]
      814 GETIMPORT                        R44 K215 [ColorSequence.new]
      816 GETTABLEKS                       R45 R3 K72 ["background"]
      818 CALL                             R44 1 1
      819 SETTABLEKS                       R44 R43 K209 ["Color"]
      821 GETIMPORT                        R44 K217 [NumberSequence.new]
      823 NEWTABLE                         R45 0 2
      825 GETIMPORT                        R46 K219 [NumberSequenceKeypoint.new]
      827 LOADN                            R47 0
      828 LOADN                            R48 1
      829 CALL                             R46 2 1
      830 GETIMPORT                        R47 K219 [NumberSequenceKeypoint.new]
      832 LOADN                            R48 1
      833 LOADK                            R49 K220 [0.25]
      834 CALL                             R47 2 -1
      835 SETLIST                          R45 R46 -1 [1]
      837 CALL                             R44 1 1
      838 SETTABLEKS                       R44 R43 K212 ["Transparency"]
      840 CALL                             R41 2 1
      841 SETTABLEKS                       R41 R40 K206 ["Gradient"]
      843 CALL                             R37 3 1
      844 SETTABLEKS                       R37 R36 K199 ["GradientOverlay"]
      846 GETUPVAL                         R37 4
      847 GETTABLEKS                       R37 R37 K56 ["createElement"]
      849 GETUPVAL                         R38 16
      850 DUPTABLE                         R39 K222 [{["Position"], ["ZIndex"] = 2}]
      851 GETIMPORT                        R40 K47 [UDim2.fromScale]
      853 LOADK                            R41 K155 [0.5]
      854 LOADN                            R42 0
      855 CALL                             R40 2 1
      856 SETTABLEKS                       R40 R39 K63 ["Position"]
      858 CALL                             R37 2 1
      859 SETTABLEKS                       R37 R36 K103 ["Separator"]
      861 GETUPVAL                         R37 4
      862 GETTABLEKS                       R37 R37 K56 ["createElement"]
      864 GETUPVAL                         R38 17
      865 DUPTABLE                         R39 K224 [{"AnchorPoint", "Position", "onButtonClicked"}]
      866 GETIMPORT                        R40 K60 [Vector2.new]
      868 LOADN                            R41 0
      869 LOADN                            R42 1
      870 CALL                             R40 2 1
      871 SETTABLEKS                       R40 R39 K61 ["AnchorPoint"]
      873 GETIMPORT                        R40 K45 [UDim2.new]
      875 LOADN                            R41 0
      876 LOADN                            R42 0
      877 LOADN                            R43 1
      878 LOADN                            R44 -8
      879 CALL                             R40 4 1
      880 SETTABLEKS                       R40 R39 K63 ["Position"]
      882 GETTABLEKS                       R40 R0 K225 ["footerButtonClicked"]
      884 SETTABLEKS                       R40 R39 K223 ["onButtonClicked"]
      886 CALL                             R37 2 1
      887 SETTABLEKS                       R37 R36 K200 ["Footer"]
      889 CALL                             R33 3 1
      890 SETTABLEKS                       R33 R32 K82 ["BottomButtonsContainer"]
      892 CALL                             R29 3 1
      893 SETTABLEKS                       R29 R28 K70 ["Contents"]
      895 CALL                             R25 3 1
      896 SETTABLEKS                       R25 R24 K54 ["Main"]
      898 GETUPVAL                         R25 18
      899 DUPTABLE                         R26 K226 [{["Priority"] = 2}]
      900 GETUPVAL                         R27 4
      901 GETTABLEKS                       R27 R27 K56 ["createElement"]
      903 LOADK                            R28 K57 ["Frame"]
      904 DUPTABLE                         R29 K227 [{["BackgroundTransparency"] = 1}]
      905 DUPTABLE                         R30 K229 [{"Portal"}]
      906 GETUPVAL                         R31 4
      907 GETTABLEKS                       R31 R31 K56 ["createElement"]
      909 MOVE                             R32 R25
      910 MOVE                             R33 R26
      911 DUPTABLE                         R34 K231 [{"ClickEventDetectFrame"}]
      912 GETUPVAL                         R35 4
      913 GETTABLEKS                       R35 R35 K56 ["createElement"]
      915 LOADK                            R36 K232 ["ImageButton"]
      916 NEWTABLE                         R37 8 0
      918 LOADN                            R38 10
      919 SETTABLEKS                       R38 R37 K197 ["ZIndex"]
      921 GETIMPORT                        R38 K45 [UDim2.new]
      923 LOADN                            R39 0
      924 LOADN                            R40 0
      925 LOADN                            R41 0
      926 LOADN                            R42 0
      927 CALL                             R38 4 1
      928 SETTABLEKS                       R38 R37 K63 ["Position"]
      930 GETIMPORT                        R38 K47 [UDim2.fromScale]
      932 LOADN                            R39 1
      933 LOADN                            R40 1
      934 CALL                             R38 2 1
      935 SETTABLEKS                       R38 R37 K66 ["Size"]
      937 LOADN                            R38 1
      938 SETTABLEKS                       R38 R37 K58 ["BackgroundTransparency"]
      940 LOADB                            R38 0
      941 SETTABLEKS                       R38 R37 K233 ["AutoButtonColor"]
      943 GETUPVAL                         R38 4
      944 GETTABLEKS                       R38 R38 K67 ["Ref"]
      946 GETTABLEKS                       R39 R0 K48 ["containerRef"]
      948 SETTABLE                         R39 R37 R38
      949 GETUPVAL                         R38 4
      950 GETTABLEKS                       R38 R38 K76 ["Event"]
      952 GETTABLEKS                       R38 R38 K234 ["Activated"]
      954 GETTABLEKS                       R39 R0 K235 ["cancel"]
      956 SETTABLE                         R39 R37 R38
      957 MOVE                             R38 R24
      958 CALL                             R35 3 1
      959 SETTABLEKS                       R35 R34 K230 ["ClickEventDetectFrame"]
      961 CALL                             R31 3 1
      962 SETTABLEKS                       R31 R30 K228 ["Portal"]
      964 CALL                             R27 3 -1
      965 RETURN                           R27 -1

PROTO_20:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 GETTABLEKS                       R2 R0 K0 ["pageInfo"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 LOADNIL                          R3
       11 GETTABLEKS                       R4 R0 K1 ["liveSearch"]
       13 JUMPIFNOT                        R4 ; [+14]
       14 DUPTABLE                         R4 K4 [{"searchTerm", "results"}]
       15 GETTABLEKS                       R5 R0 K1 ["liveSearch"]
       17 GETTABLEKS                       R5 R5 K2 ["searchTerm"]
       19 SETTABLEKS                       R5 R4 K2 ["searchTerm"]
       21 GETTABLEKS                       R5 R0 K1 ["liveSearch"]
       23 GETTABLEKS                       R5 R5 K3 ["results"]
       25 SETTABLEKS                       R5 R4 K3 ["results"]
       27 MOVE                             R3 R4
       28 DUPTABLE                         R4 K10 [{"audioSearchInfo", "includeUnverifiedCreators", "categoryName", "LiveSearchData", "SortIndex"}]
       29 GETTABLEKS                       R5 R2 K5 ["audioSearchInfo"]
       31 SETTABLEKS                       R5 R4 K5 ["audioSearchInfo"]
       33 GETTABLEKS                       R5 R2 K6 ["includeUnverifiedCreators"]
       35 SETTABLEKS                       R5 R4 K6 ["includeUnverifiedCreators"]
       37 GETTABLEKS                       R5 R2 K7 ["categoryName"]
       39 JUMPIF                           R5 ; [+5]
       40 GETUPVAL                         R5 0
       41 GETTABLEKS                       R5 R5 K11 ["DEFAULT"]
       43 GETTABLEKS                       R5 R5 K12 ["name"]
       45 SETTABLEKS                       R5 R4 K7 ["categoryName"]
       47 SETTABLEKS                       R3 R4 K8 ["LiveSearchData"]
       49 GETTABLEKS                       R6 R2 K14 ["sortIndex"]
       51 ORK                              R5 R6 K13 [1]
       52 SETTABLEKS                       R5 R4 K9 ["SortIndex"]
       54 RETURN                           R4 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 MOVE                             R5 R1
        4 CALL                             R3 2 -1
        5 CALL                             R2 -1 0
        6 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_23:
        0 DUPTABLE                         R1 K2 [{"userSearch", "searchWithOptions"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["userSearch"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["searchWithOptions"]
       11 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Src"]
       15 GETTABLEKS                       R2 R2 K6 ["Util"]
       17 GETTABLEKS                       R2 R2 K7 ["SharedFlags"]
       19 GETTABLEKS                       R2 R2 K8 ["getFFlagToolboxEnableSearchOptionsRefactor"]
       21 CALL                             R1 1 1
       22 GETTABLEKS                       R2 R0 K9 ["Packages"]
       24 GETIMPORT                        R3 K4 [require]
       26 GETTABLEKS                       R4 R2 K10 ["Roact"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K4 [require]
       31 GETTABLEKS                       R5 R2 K11 ["RoactRodux"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K4 [require]
       36 GETTABLEKS                       R6 R2 K12 ["Framework"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R0 K5 ["Src"]
       41 GETTABLEKS                       R6 R6 K6 ["Util"]
       43 GETIMPORT                        R7 K4 [require]
       45 GETTABLEKS                       R8 R6 K13 ["Constants"]
       47 CALL                             R7 1 1
       48 GETIMPORT                        R8 K4 [require]
       50 GETTABLEKS                       R9 R6 K14 ["Images"]
       52 CALL                             R8 1 1
       53 GETIMPORT                        R9 K4 [require]
       55 GETTABLEKS                       R10 R6 K15 ["debounce"]
       57 CALL                             R9 1 1
       58 GETIMPORT                        R10 K4 [require]
       60 GETTABLEKS                       R11 R0 K5 ["Src"]
       62 GETTABLEKS                       R11 R11 K16 ["Components"]
       64 GETTABLEKS                       R11 R11 K17 ["createFitToContent"]
       66 CALL                             R10 1 1
       67 GETTABLEKS                       R11 R5 K18 ["ContextServices"]
       69 GETTABLEKS                       R12 R11 K19 ["withContext"]
       71 GETIMPORT                        R13 K4 [require]
       73 GETTABLEKS                       R14 R0 K5 ["Src"]
       75 GETTABLEKS                       R14 R14 K18 ["ContextServices"]
       77 GETTABLEKS                       R14 R14 K20 ["Settings"]
       79 CALL                             R13 1 1
       80 GETIMPORT                        R14 K4 [require]
       82 GETTABLEKS                       R15 R0 K5 ["Src"]
       84 GETTABLEKS                       R15 R15 K18 ["ContextServices"]
       86 GETTABLEKS                       R15 R15 K21 ["ModalContext"]
       88 CALL                             R14 1 1
       89 GETIMPORT                        R15 K4 [require]
       91 GETTABLEKS                       R16 R0 K5 ["Src"]
       93 GETTABLEKS                       R16 R16 K18 ["ContextServices"]
       95 GETTABLEKS                       R16 R16 K22 ["NetworkContext"]
       97 CALL                             R15 1 1
       98 GETIMPORT                        R16 K4 [require]
      100 GETTABLEKS                       R17 R0 K5 ["Src"]
      102 GETTABLEKS                       R17 R17 K16 ["Components"]
      104 GETTABLEKS                       R17 R17 K23 ["SearchOptions"]
      106 GETTABLEKS                       R17 R17 K24 ["LiveSearchBar"]
      108 CALL                             R16 1 1
      109 GETIMPORT                        R17 K4 [require]
      111 GETTABLEKS                       R18 R2 K12 ["Framework"]
      113 CALL                             R17 1 1
      114 GETTABLEKS                       R17 R17 K25 ["UI"]
      116 GETTABLEKS                       R17 R17 K26 ["RadioButtonList"]
      118 GETTABLEKS                       R18 R5 K25 ["UI"]
      120 GETTABLEKS                       R19 R18 K27 ["Checkbox"]
      122 GETTABLEKS                       R20 R18 K28 ["Pane"]
      124 GETTABLEKS                       R21 R18 K29 ["Image"]
      126 GETTABLEKS                       R22 R18 K30 ["TextLabel"]
      128 GETTABLEKS                       R23 R18 K31 ["ShowOnTop"]
      130 GETTABLEKS                       R24 R18 K32 ["ScrollingFrame"]
      132 GETTABLEKS                       R25 R18 K33 ["Tooltip"]
      134 GETIMPORT                        R26 K4 [require]
      136 GETTABLEKS                       R27 R0 K5 ["Src"]
      138 GETTABLEKS                       R27 R27 K16 ["Components"]
      140 GETTABLEKS                       R27 R27 K34 ["Audio"]
      142 GETTABLEKS                       R27 R27 K35 ["AudioSearch"]
      144 CALL                             R26 1 1
      145 GETIMPORT                        R27 K4 [require]
      147 GETTABLEKS                       R28 R0 K5 ["Src"]
      149 GETTABLEKS                       R28 R28 K16 ["Components"]
      151 GETTABLEKS                       R28 R28 K23 ["SearchOptions"]
      153 GETTABLEKS                       R28 R28 K36 ["SearchOptionsEntry"]
      155 CALL                             R27 1 1
      156 GETIMPORT                        R28 K4 [require]
      158 GETTABLEKS                       R29 R0 K5 ["Src"]
      160 GETTABLEKS                       R29 R29 K16 ["Components"]
      162 GETTABLEKS                       R29 R29 K23 ["SearchOptions"]
      164 GETTABLEKS                       R29 R29 K37 ["SearchOptionsFooter"]
      166 CALL                             R28 1 1
      167 GETIMPORT                        R29 K4 [require]
      169 GETTABLEKS                       R30 R0 K5 ["Src"]
      171 GETTABLEKS                       R30 R30 K6 ["Util"]
      173 GETTABLEKS                       R30 R30 K38 ["ToolboxUtilities"]
      175 CALL                             R29 1 1
      176 GETTABLEKS                       R29 R29 K39 ["getShouldHideNonRelevanceSorts"]
      178 GETTABLEKS                       R30 R18 K40 ["Separator"]
      180 GETIMPORT                        R31 K4 [require]
      182 GETTABLEKS                       R32 R0 K5 ["Src"]
      184 GETTABLEKS                       R32 R32 K41 ["Networking"]
      186 GETTABLEKS                       R32 R32 K42 ["Requests"]
      188 GETTABLEKS                       R32 R32 K43 ["SearchWithOptions"]
      190 CALL                             R31 1 1
      191 GETIMPORT                        R32 K4 [require]
      193 GETTABLEKS                       R33 R0 K5 ["Src"]
      195 GETTABLEKS                       R33 R33 K41 ["Networking"]
      197 GETTABLEKS                       R33 R33 K42 ["Requests"]
      199 GETTABLEKS                       R33 R33 K44 ["UserSearchRequest"]
      201 CALL                             R32 1 1
      202 GETIMPORT                        R33 K4 [require]
      204 GETTABLEKS                       R34 R0 K5 ["Src"]
      206 GETTABLEKS                       R34 R34 K6 ["Util"]
      208 GETTABLEKS                       R34 R34 K38 ["ToolboxUtilities"]
      210 CALL                             R33 1 1
      211 GETTABLEKS                       R33 R33 K45 ["showRobloxCreatedAssets"]
      213 GETIMPORT                        R34 K4 [require]
      215 GETTABLEKS                       R35 R0 K5 ["Src"]
      217 GETTABLEKS                       R35 R35 K46 ["Types"]
      219 GETTABLEKS                       R35 R35 K47 ["Category"]
      221 CALL                             R34 1 1
      222 GETIMPORT                        R35 K49 [game]
      224 LOADK                            R37 K50 ["ToolboxLiveSearchDebounceWait"]
      225 NAMECALL                         R35 R35 K51 ["GetFastInt"]
      227 CALL                             R35 2 1
      228 GETTABLEKS                       R36 R3 K52 ["PureComponent"]
      230 LOADK                            R38 K23 ["SearchOptions"]
      231 NAMECALL                         R36 R36 K53 ["extend"]
      233 CALL                             R36 2 1
      234 MOVE                             R37 R1
      235 CALL                             R37 0 1
      236 JUMPIFNOT                        R37 ; [+2]
      237 LOADNIL                          R37
      238 RETURN                           R37 1
      239 DUPTABLE                         R37 K56 [{["showCreatorSearch"] = True}]
      240 SETTABLEKS                       R37 R36 K57 ["defaultProps"]
      242 DUPCLOSURE                       R37 K58 [PROTO_15]
      243 CAPTURE                          VAL R3
      244 CAPTURE                          VAL R7
      245 CAPTURE                          VAL R9
      246 CAPTURE                          VAL R35
      247 SETTABLEKS                       R37 R36 K59 ["init"]
      249 DUPCLOSURE                       R37 K60 [PROTO_16]
      250 CAPTURE                          VAL R3
      251 CAPTURE                          VAL R30
      252 SETTABLEKS                       R37 R36 K61 ["createSeparator"]
      254 DUPCLOSURE                       R37 K62 [PROTO_17]
      255 SETTABLEKS                       R37 R36 K63 ["resetLayout"]
      257 DUPCLOSURE                       R37 K64 [PROTO_18]
      258 SETTABLEKS                       R37 R36 K65 ["nextLayout"]
      260 DUPCLOSURE                       R37 K66 [PROTO_19]
      261 CAPTURE                          VAL R34
      262 CAPTURE                          VAL R33
      263 CAPTURE                          VAL R7
      264 CAPTURE                          VAL R29
      265 CAPTURE                          VAL R3
      266 CAPTURE                          VAL R24
      267 CAPTURE                          VAL R27
      268 CAPTURE                          VAL R20
      269 CAPTURE                          VAL R19
      270 CAPTURE                          VAL R21
      271 CAPTURE                          VAL R8
      272 CAPTURE                          VAL R25
      273 CAPTURE                          VAL R22
      274 CAPTURE                          VAL R16
      275 CAPTURE                          VAL R26
      276 CAPTURE                          VAL R17
      277 CAPTURE                          VAL R30
      278 CAPTURE                          VAL R28
      279 CAPTURE                          VAL R23
      280 SETTABLEKS                       R37 R36 K67 ["render"]
      282 MOVE                             R37 R12
      283 DUPTABLE                         R38 K72 [{"Localization", "Settings", "Stylizer", "Modal", "Network"}]
      284 GETTABLEKS                       R39 R11 K68 ["Localization"]
      286 SETTABLEKS                       R39 R38 K68 ["Localization"]
      288 SETTABLEKS                       R13 R38 K20 ["Settings"]
      290 GETTABLEKS                       R39 R11 K69 ["Stylizer"]
      292 SETTABLEKS                       R39 R38 K69 ["Stylizer"]
      294 SETTABLEKS                       R14 R38 K70 ["Modal"]
      296 SETTABLEKS                       R15 R38 K71 ["Network"]
      298 CALL                             R37 1 1
      299 MOVE                             R38 R36
      300 CALL                             R37 1 1
      301 MOVE                             R36 R37
      302 DUPCLOSURE                       R37 K73 [PROTO_20]
      303 CAPTURE                          VAL R34
      304 DUPCLOSURE                       R38 K74 [PROTO_23]
      305 CAPTURE                          VAL R32
      306 CAPTURE                          VAL R31
      307 GETTABLEKS                       R39 R4 K75 ["connect"]
      309 MOVE                             R40 R37
      310 MOVE                             R41 R38
      311 CALL                             R39 2 1
      312 MOVE                             R40 R36
      313 CALL                             R39 1 -1
      314 RETURN                           R39 -1
