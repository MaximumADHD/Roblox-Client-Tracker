MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Src"]
       11 GETTABLEKS                       R2 R2 K6 ["Flags"]
       13 GETTABLEKS                       R2 R2 K7 ["getFFlagGameSettingsSduiGameDetails"]
       15 CALL                             R1 1 1
       16 CALL                             R1 0 1
       17 JUMPIFNOT                        R1 ; [+12]
       18 GETIMPORT                        R2 K4 [require]
       20 GETIMPORT                        R3 K1 [script]
       22 GETTABLEKS                       R3 R3 K2 ["Parent"]
       24 GETTABLEKS                       R3 R3 K8 ["GameDetailsPage"]
       26 GETTABLEKS                       R3 R3 K9 ["GameDetails"]
       28 CALL                             R2 1 1
       29 JUMP                             ; [+11]
       30 GETIMPORT                        R2 K4 [require]
       32 GETIMPORT                        R3 K1 [script]
       34 GETTABLEKS                       R3 R3 K2 ["Parent"]
       36 GETTABLEKS                       R3 R3 K10 ["BasicInfoPage"]
       38 GETTABLEKS                       R3 R3 K11 ["BasicInfo"]
       40 CALL                             R2 1 1
       41 JUMPIFNOT                        R1 ; [+12]
       42 GETIMPORT                        R3 K4 [require]
       44 GETIMPORT                        R4 K1 [script]
       46 GETTABLEKS                       R4 R4 K2 ["Parent"]
       48 GETTABLEKS                       R4 R4 K12 ["CollaborationPage"]
       50 GETTABLEKS                       R4 R4 K13 ["Collaboration"]
       52 CALL                             R3 1 1
       53 JUMP                             ; [+1]
       54 LOADNIL                          R3
       55 GETIMPORT                        R4 K4 [require]
       57 GETIMPORT                        R5 K1 [script]
       59 GETTABLEKS                       R5 R5 K2 ["Parent"]
       61 GETTABLEKS                       R5 R5 K14 ["SecurityPage"]
       63 GETTABLEKS                       R5 R5 K15 ["Security"]
       65 CALL                             R4 1 1
       66 GETIMPORT                        R6 K4 [require]
       68 GETTABLEKS                       R7 R0 K5 ["Src"]
       70 GETTABLEKS                       R7 R7 K6 ["Flags"]
       72 GETTABLEKS                       R7 R7 K16 ["getFFlagGameSettingsSduiCommunicationPage"]
       74 CALL                             R6 1 1
       75 CALL                             R6 0 1
       76 JUMPIFNOT                        R6 ; [+12]
       77 GETIMPORT                        R5 K4 [require]
       79 GETIMPORT                        R6 K1 [script]
       81 GETTABLEKS                       R6 R6 K2 ["Parent"]
       83 GETTABLEKS                       R6 R6 K17 ["CommunicationPage"]
       85 GETTABLEKS                       R6 R6 K18 ["CommunicationSdui"]
       87 CALL                             R5 1 1
       88 JUMP                             ; [+11]
       89 GETIMPORT                        R5 K4 [require]
       91 GETIMPORT                        R6 K1 [script]
       93 GETTABLEKS                       R6 R6 K2 ["Parent"]
       95 GETTABLEKS                       R6 R6 K17 ["CommunicationPage"]
       97 GETTABLEKS                       R6 R6 K19 ["Communication"]
       99 CALL                             R5 1 1
      100 GETIMPORT                        R6 K4 [require]
      102 GETIMPORT                        R7 K1 [script]
      104 GETTABLEKS                       R7 R7 K2 ["Parent"]
      106 GETTABLEKS                       R7 R7 K20 ["CreatorHubPage"]
      108 GETTABLEKS                       R7 R7 K21 ["CreatorHub"]
      110 CALL                             R6 1 1
      111 NEWTABLE                         R7 0 4
      113 MOVE                             R8 R2
      114 MOVE                             R9 R5
      115 MOVE                             R10 R4
      116 MOVE                             R11 R6
      117 SETLIST                          R7 R8 4 [1]
      119 JUMPIFNOT                        R3 ; [+8]
      120 LOADN                            R10 2
      121 FASTCALL3                        TABLE_INSERT R7 R10 R3
      123 MOVE                             R9 R7
      124 MOVE                             R11 R3
      125 GETIMPORT                        R8 K24 [table.insert]
      127 CALL                             R8 3 0
      128 RETURN                           R7 1
