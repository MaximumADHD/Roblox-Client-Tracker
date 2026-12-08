PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getTeamCreateEnabled"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["getDraftsModeEnabled"]
        7 CALL                             R1 0 1
        8 DUPTABLE                         R2 K7 [{"version", "layout", "saved", "catalogs", "capabilities"}]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K3 ["layout"]
       12 GETTABLEKS                       R4 R4 K2 ["version"]
       14 FASTCALL1                        TOSTRING R4 ; [+2]
       15 GETIMPORT                        R3 K9 [tostring]
       17 CALL                             R3 1 1
       18 SETTABLEKS                       R3 R2 K2 ["version"]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K3 ["layout"]
       23 SETTABLEKS                       R3 R2 K3 ["layout"]
       25 DUPTABLE                         R3 K12 [{"teamCreate", "draftsMode"}]
       26 DUPTABLE                         R4 K14 [{"enabled"}]
       27 SETTABLEKS                       R0 R4 K13 ["enabled"]
       29 SETTABLEKS                       R4 R3 K10 ["teamCreate"]
       31 DUPTABLE                         R4 K14 [{"enabled"}]
       32 SETTABLEKS                       R1 R4 K13 ["enabled"]
       34 SETTABLEKS                       R4 R3 K11 ["draftsMode"]
       36 SETTABLEKS                       R3 R2 K4 ["saved"]
       38 DUPTABLE                         R3 K16 [{"server"}]
       39 DUPTABLE                         R4 K19 [{"teamCreateEnabled", "draftsModeEnabled"}]
       40 SETTABLEKS                       R0 R4 K17 ["teamCreateEnabled"]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K20 ["getDraftsModeEnabledOnServer"]
       45 CALL                             R5 0 1
       46 SETTABLEKS                       R5 R4 K18 ["draftsModeEnabled"]
       48 SETTABLEKS                       R4 R3 K15 ["server"]
       50 SETTABLEKS                       R3 R2 K5 ["catalogs"]
       52 DUPTABLE                         R3 K22 [{"canEdit"}]
       53 GETUPVAL                         R4 0
       54 GETTABLEKS                       R4 R4 K21 ["canEdit"]
       56 CALL                             R4 0 1
       57 SETTABLEKS                       R4 R3 K21 ["canEdit"]
       59 SETTABLEKS                       R3 R2 K6 ["capabilities"]
       61 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["wait"]
        3 LOADN                            R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["isEditorOpen"]
        8 CALL                             R1 0 1
        9 FASTCALL2K                       ASSERT R1 K2 ; [+4]
       11 LOADK                            R2 K2 ["Game Settings closed before Team Create could be changed"]
       12 GETIMPORT                        R0 K4 [assert]
       14 CALL                             R0 2 0
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K5 ["canEdit"]
       18 CALL                             R1 0 1
       19 FASTCALL2K                       ASSERT R1 K6 ; [+4]
       21 LOADK                            R2 K6 ["Cannot edit Collaboration settings"]
       22 GETIMPORT                        R0 K4 [assert]
       24 CALL                             R0 2 0
       25 GETUPVAL                         R0 0
       26 GETTABLEKS                       R0 R0 K7 ["hasOtherUnsavedChanges"]
       28 CALL                             R0 0 1
       29 JUMPIFNOT                        R0 ; [+5]
       30 GETIMPORT                        R0 K9 [error]
       32 LOADK                            R1 K10 ["Save or discard changes in other tabs before changing Team Create."]
       33 LOADN                            R2 0
       34 CALL                             R0 2 0
       35 GETUPVAL                         R0 1
       36 JUMPIFEQKNIL                     R0 ; [+8]
       38 GETUPVAL                         R0 0
       39 GETTABLEKS                       R0 R0 K11 ["setDraftsModeEnabled"]
       41 GETUPVAL                         R1 1
       42 GETTABLEKS                       R1 R1 K12 ["enabled"]
       44 CALL                             R0 1 0
       45 GETUPVAL                         R0 0
       46 GETTABLEKS                       R0 R0 K13 ["setTeamCreateEnabled"]
       48 GETUPVAL                         R1 2
       49 GETTABLEKS                       R1 R1 K12 ["enabled"]
       51 CALL                             R0 1 0
       52 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["canEdit"]
        3 CALL                             R2 0 1
        4 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        6 LOADK                            R3 K1 ["Cannot edit Collaboration settings"]
        7 GETIMPORT                        R1 K3 [assert]
        9 CALL                             R1 2 0
       10 LOADB                            R2 0
       11 FASTCALL1                        TYPE R0 ; [+3]
       12 MOVE                             R4 R0
       13 GETIMPORT                        R3 K5 [type]
       15 CALL                             R3 1 1
       16 JUMPIFNOTEQKS                    R3 K6 ["table"] ; [+11]
       18 GETTABLEKS                       R4 R0 K7 ["diff"]
       20 FASTCALL1                        TYPE R4 ; [+2]
       21 GETIMPORT                        R3 K5 [type]
       23 CALL                             R3 1 1
       24 JUMPIFEQKS                       R3 K6 ["table"] ; [+2]
       26 LOADB                            R2 0 +1
       27 LOADB                            R2 1
       28 FASTCALL2K                       ASSERT R2 K8 ; [+4]
       30 LOADK                            R3 K8 ["Invalid Collaboration save request"]
       31 GETIMPORT                        R1 K3 [assert]
       33 CALL                             R1 2 0
       34 GETTABLEKS                       R1 R0 K7 ["diff"]
       36 GETTABLEKS                       R2 R1 K9 ["draftsMode"]
       38 GETTABLEKS                       R3 R1 K10 ["teamCreate"]
       40 JUMPIFEQKNIL                     R3 ; [+11]
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K11 ["hasOtherUnsavedChanges"]
       45 CALL                             R4 0 1
       46 JUMPIFNOT                        R4 ; [+5]
       47 GETIMPORT                        R4 K13 [error]
       49 LOADK                            R5 K14 ["Save or discard changes in other tabs before changing Team Create."]
       50 LOADN                            R6 0
       51 CALL                             R4 2 0
       52 JUMPIFEQKNIL                     R2 ; [+27]
       54 GETTABLEKS                       R7 R2 K15 ["enabled"]
       56 FASTCALL1                        TYPE R7 ; [+2]
       57 GETIMPORT                        R6 K5 [type]
       59 CALL                             R6 1 1
       60 JUMPIFEQKS                       R6 K16 ["boolean"] ; [+2]
       62 LOADB                            R5 0 +1
       63 LOADB                            R5 1
       64 FASTCALL2K                       ASSERT R5 K17 ; [+4]
       66 LOADK                            R6 K17 ["Invalid Drafts Mode value"]
       67 GETIMPORT                        R4 K3 [assert]
       69 CALL                             R4 2 0
       70 GETUPVAL                         R5 0
       71 GETTABLEKS                       R5 R5 K18 ["getTeamCreateEnabled"]
       73 CALL                             R5 0 1
       74 FASTCALL2K                       ASSERT R5 K19 ; [+4]
       76 LOADK                            R6 K19 ["Team Create must be on to change Drafts Mode"]
       77 GETIMPORT                        R4 K3 [assert]
       79 CALL                             R4 2 0
       80 JUMPIFEQKNIL                     R3 ; [+40]
       82 GETTABLEKS                       R7 R3 K15 ["enabled"]
       84 FASTCALL1                        TYPE R7 ; [+2]
       85 GETIMPORT                        R6 K5 [type]
       87 CALL                             R6 1 1
       88 JUMPIFEQKS                       R6 K16 ["boolean"] ; [+2]
       90 LOADB                            R5 0 +1
       91 LOADB                            R5 1
       92 FASTCALL2K                       ASSERT R5 K20 ; [+4]
       94 LOADK                            R6 K20 ["Invalid Team Create value"]
       95 GETIMPORT                        R4 K3 [assert]
       97 CALL                             R4 2 0
       98 GETUPVAL                         R4 0
       99 GETTABLEKS                       R4 R4 K21 ["blockEditor"]
      101 CALL                             R4 0 0
      102 NEWCLOSURE                       R5 P0
      103 CAPTURE                          UPVAL U0
      104 CAPTURE                          VAL R2
      105 CAPTURE                          VAL R3
      106 FASTPCALL                        pcall 1 ; [+2]
      107 GETIMPORT                        R4 K23 [pcall]
      109 CALL                             R4 1 2
      110 GETUPVAL                         R6 0
      111 GETTABLEKS                       R6 R6 K24 ["unblockEditor"]
      113 CALL                             R6 0 0
      114 JUMPIF                           R4 ; [+14]
      115 GETIMPORT                        R6 K13 [error]
      117 MOVE                             R7 R5
      118 LOADN                            R8 0
      119 CALL                             R6 2 0
      120 JUMP                             ; [+8]
      121 JUMPIFEQKNIL                     R2 ; [+7]
      123 GETUPVAL                         R4 0
      124 GETTABLEKS                       R4 R4 K25 ["setDraftsModeEnabled"]
      126 GETTABLEKS                       R5 R2 K15 ["enabled"]
      128 CALL                             R4 1 0
      129 GETUPVAL                         R4 1
      130 CALL                             R4 0 1
      131 DUPTABLE                         R5 K29 [{["status"] = 200, ["refreshedData"]}]
      132 DUPTABLE                         R6 K33 [{"saved", "catalogs", "capabilities"}]
      133 GETTABLEKS                       R7 R4 K30 ["saved"]
      135 SETTABLEKS                       R7 R6 K30 ["saved"]
      137 GETTABLEKS                       R7 R4 K31 ["catalogs"]
      139 SETTABLEKS                       R7 R6 K31 ["catalogs"]
      141 GETTABLEKS                       R7 R4 K32 ["capabilities"]
      143 SETTABLEKS                       R7 R6 K32 ["capabilities"]
      145 SETTABLEKS                       R6 R5 K28 ["refreshedData"]
      147 RETURN                           R5 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 NEWCLOSURE                       R3 P1
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R2
        8 DUPTABLE                         R4 K3 [{"fetch", "save", "labels"}]
        9 SETTABLEKS                       R2 R4 K0 ["fetch"]
       11 SETTABLEKS                       R3 R4 K1 ["save"]
       13 GETTABLEKS                       R5 R1 K2 ["labels"]
       15 SETTABLEKS                       R5 R4 K2 ["labels"]
       17 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Collaboration"]
        9 GETTABLEKS                       R1 R1 K6 ["getDefinition"]
       11 CALL                             R0 1 1
       12 DUPCLOSURE                       R1 K7 [PROTO_3]
       13 CAPTURE                          VAL R0
       14 RETURN                           R1 1
