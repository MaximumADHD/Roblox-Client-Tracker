PROTO_0:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+12]
        7 LOADN                            R4 1
        8 LOADN                            R5 10
        9 FASTCALL3                        STRING_SUB R0 R4 R5
       11 MOVE                             R3 R0
       12 GETIMPORT                        R2 K4 [string.sub]
       14 CALL                             R2 3 1
       15 JUMPIFNOTEQKS                    R2 K5 ["Could not "] ; [+2]
       17 RETURN                           R0 1
       18 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R2 R0 K3 ["capabilities"]
        9 FASTCALL1                        TYPE R2 ; [+2]
       10 GETIMPORT                        R1 K1 [type]
       12 CALL                             R1 1 1
       13 JUMPIFEQKS                       R1 K2 ["table"] ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R3 R0 K4 ["catalogs"]
       18 FASTCALL1                        TYPE R3 ; [+2]
       19 GETIMPORT                        R2 K1 [type]
       21 CALL                             R2 1 1
       22 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+6]
       24 GETTABLEKS                       R1 R0 K4 ["catalogs"]
       26 GETTABLEKS                       R1 R1 K5 ["genreLockExpirationTime"]
       28 JUMP                             ; [+1]
       29 LOADNIL                          R1
       30 FASTCALL1                        TYPE R1 ; [+3]
       31 MOVE                             R4 R1
       32 GETIMPORT                        R3 K1 [type]
       34 CALL                             R3 1 1
       35 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+6]
       37 GETIMPORT                        R2 K9 [DateTime.fromIsoDate]
       39 MOVE                             R3 R1
       40 CALL                             R2 1 1
       41 JUMP                             ; [+1]
       42 LOADNIL                          R2
       43 GETTABLEKS                       R3 R0 K3 ["capabilities"]
       45 LOADB                            R4 0
       46 JUMPIFEQKNIL                     R2 ; [+12]
       48 GETTABLEKS                       R5 R2 K10 ["UnixTimestampMillis"]
       50 GETIMPORT                        R6 K12 [DateTime.now]
       52 CALL                             R6 0 1
       53 GETTABLEKS                       R6 R6 K10 ["UnixTimestampMillis"]
       55 JUMPIFLT                         R6 R5 ; [+2]
       57 LOADB                            R4 0 +1
       58 LOADB                            R4 1
       59 SETTABLEKS                       R4 R3 K13 ["genreLocked"]
       61 RETURN                           R0 0

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+14]
        7 GETTABLEKS                       R4 R0 K3 ["catalogs"]
        9 FASTCALL1                        TYPE R4 ; [+2]
       10 GETIMPORT                        R3 K1 [type]
       12 CALL                             R3 1 1
       13 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+6]
       15 GETTABLEKS                       R2 R0 K3 ["catalogs"]
       17 GETTABLEKS                       R2 R2 K4 ["media"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 FASTCALL1                        TYPE R2 ; [+3]
       22 MOVE                             R4 R2
       23 GETIMPORT                        R3 K1 [type]
       25 CALL                             R3 1 1
       26 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
       28 RETURN                           R0 0
       29 GETTABLEKS                       R4 R2 K5 ["icon"]
       31 FASTCALL1                        TYPE R4 ; [+2]
       32 GETIMPORT                        R3 K1 [type]
       34 CALL                             R3 1 1
       35 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+5]
       37 GETTABLEKS                       R3 R2 K5 ["icon"]
       39 JUMPIFNOTEQKS                    R3 K7 [""] ; [+8]
       41 LOADK                            R3 K8 ["rbxthumb://type=GameIcon&id=%*&w=512&h=512"]
       42 MOVE                             R5 R1
       43 NAMECALL                         R3 R3 K9 ["format"]
       45 CALL                             R3 2 1
       46 SETTABLEKS                       R3 R2 K5 ["icon"]
       48 GETTABLEKS                       R4 R2 K10 ["thumbnail"]
       50 FASTCALL1                        TYPE R4 ; [+2]
       51 GETIMPORT                        R3 K1 [type]
       53 CALL                             R3 1 1
       54 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+5]
       56 GETTABLEKS                       R3 R2 K10 ["thumbnail"]
       58 JUMPIFNOTEQKS                    R3 K7 [""] ; [+8]
       60 LOADK                            R3 K11 ["rbxthumb://type=GameThumbnail&id=%*&w=768&h=432"]
       61 MOVE                             R5 R1
       62 NAMECALL                         R3 R3 K9 ["format"]
       64 CALL                             R3 2 1
       65 SETTABLEKS                       R3 R2 K10 ["thumbnail"]
       67 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 0
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 MOVE                             R4 R1
        6 CALL                             R2 2 0
        7 GETTABLEKS                       R2 R0 K0 ["pageEntries"]
        9 JUMPIF                           R2 ; [+2]
       10 NEWTABLE                         R2 0 0
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETTABLEKS                       R8 R6 K1 ["inputData"]
       17 FASTCALL1                        TYPE R8 ; [+2]
       18 GETIMPORT                        R7 K3 [type]
       20 CALL                             R7 1 1
       21 JUMPIFNOTEQKS                    R7 K4 ["table"] ; [+14]
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R8 R6 K1 ["inputData"]
       26 GETTABLEKS                       R8 R8 K5 ["sandboxContent"]
       28 CALL                             R7 1 0
       29 GETUPVAL                         R7 1
       30 GETTABLEKS                       R8 R6 K1 ["inputData"]
       32 GETTABLEKS                       R8 R8 K5 ["sandboxContent"]
       34 MOVE                             R9 R1
       35 CALL                             R7 2 0
       36 FORGLOOP                         R2 2 ; [-22]
       38 RETURN                           R0 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["namespace"]
        2 JUMPIFNOTEQKS                    R2 K1 ["Experience.Genre"] ; [+36]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["getText"]
        7 GETUPVAL                         R4 0
        8 LOADK                            R5 K3 ["Genre"]
        9 GETTABLEKS                       R6 R0 K4 ["key"]
       11 MOVE                             R7 R1
       12 FASTPCALL                        pcall 5 ; [+2]
       13 GETIMPORT                        R2 K6 [pcall]
       15 CALL                             R2 5 2
       16 JUMPIFNOT                        R2 ; [+22]
       17 FASTCALL1                        TYPE R3 ; [+3]
       18 MOVE                             R5 R3
       19 GETIMPORT                        R4 K8 [type]
       21 CALL                             R4 1 1
       22 JUMPIFNOTEQKS                    R4 K9 ["string"] ; [+16]
       24 JUMPIFEQKS                       R3 K10 [""] ; [+14]
       26 GETTABLEKS                       R4 R0 K4 ["key"]
       28 JUMPIFEQ                         R3 R4 ; [+10]
       30 LOADK                            R4 K11 ["Studio.GameSettings.Genre.%*"]
       31 GETTABLEKS                       R6 R0 K4 ["key"]
       33 NAMECALL                         R4 R4 K12 ["format"]
       35 CALL                             R4 2 1
       36 JUMPIFEQ                         R3 R4 ; [+2]
       38 RETURN                           R3 1
       39 GETUPVAL                         R2 1
       40 MOVE                             R3 R0
       41 MOVE                             R4 R1
       42 CALL                             R2 2 -1
       43 RETURN                           R2 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FormLocalization"]
        3 GETTABLEKS                       R0 R0 K1 ["new"]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 1
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R0
       10 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["UniverseId"]
        6 CALL                             R0 1 1
        7 JUMPIFEQKNIL                     R0 ; [+8]
        9 GETUPVAL                         R1 2
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K1 ["UniverseId"]
       14 CALL                             R1 2 1
       15 RETURN                           R1 1
       16 LOADNIL                          R1
       17 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["fetch"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["UniverseId"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 2
        8 MOVE                             R2 R0
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["UniverseId"]
       12 CALL                             R1 2 0
       13 GETUPVAL                         R1 3
       14 GETTABLEKS                       R1 R1 K2 ["publish"]
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K1 ["UniverseId"]
       19 MOVE                             R3 R0
       20 GETUPVAL                         R4 4
       21 CALL                             R1 3 0
       22 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onPageLoadAttempt"]
        3 LOADK                            R2 K1 ["GameDetails"]
        4 FASTPCALL                        pcall 2 ; [+2]
        5 GETIMPORT                        R0 K3 [pcall]
        7 CALL                             R0 2 0
        8 GETIMPORT                        R0 K6 [os.clock]
       10 CALL                             R0 0 1
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K7 ["version"]
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K8 ["UniverseId"]
       17 CALL                             R1 1 1
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          UPVAL U4
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R1
       24 FASTPCALL                        pcall 1 ; [+2]
       25 GETIMPORT                        R2 K3 [pcall]
       27 CALL                             R2 1 2
       28 JUMPIFNOT                        R2 ; [+13]
       29 GETUPVAL                         R5 0
       30 GETTABLEKS                       R5 R5 K9 ["onPageLoadSuccess"]
       32 LOADK                            R6 K1 ["GameDetails"]
       33 GETIMPORT                        R8 K6 [os.clock]
       35 CALL                             R8 0 1
       36 SUB                              R7 R8 R0
       37 FASTPCALL                        pcall 3 ; [+2]
       38 GETIMPORT                        R4 K3 [pcall]
       40 CALL                             R4 3 0
       41 RETURN                           R3 1
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K10 ["onPageLoadError"]
       45 LOADK                            R6 K1 ["GameDetails"]
       46 GETIMPORT                        R8 K6 [os.clock]
       48 CALL                             R8 0 1
       49 SUB                              R7 R8 R0
       50 FASTPCALL                        pcall 3 ; [+2]
       51 GETIMPORT                        R4 K3 [pcall]
       53 CALL                             R4 3 0
       54 GETIMPORT                        R4 K12 [error]
       56 FASTCALL1                        TOSTRING R3 ; [+3]
       57 MOVE                             R6 R3
       58 GETIMPORT                        R5 K14 [tostring]
       60 CALL                             R5 1 1
       61 LOADN                            R6 0
       62 CALL                             R4 2 0
       63 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["save"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["UniverseId"]
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 1
        8 GETUPVAL                         R1 3
        9 GETTABLEKS                       R2 R0 K2 ["refreshedData"]
       11 CALL                             R1 1 0
       12 GETUPVAL                         R1 4
       13 GETTABLEKS                       R2 R0 K2 ["refreshedData"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K1 ["UniverseId"]
       18 CALL                             R1 2 0
       19 GETUPVAL                         R1 5
       20 GETTABLEKS                       R1 R1 K3 ["invalidate"]
       22 GETUPVAL                         R2 1
       23 GETTABLEKS                       R2 R2 K1 ["UniverseId"]
       25 CALL                             R1 1 0
       26 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["onSaveAttempt"]
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K2 [pcall]
        6 CALL                             R1 1 0
        7 GETIMPORT                        R1 K5 [os.clock]
        9 CALL                             R1 0 1
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U1
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 FASTPCALL                        pcall 1 ; [+2]
       18 GETIMPORT                        R2 K2 [pcall]
       20 CALL                             R2 1 2
       21 JUMPIFNOT                        R2 ; [+25]
       22 GETTABLEKS                       R4 R3 K6 ["status"]
       24 JUMPIFNOTEQKN                    R4 K7 [200] ; [+22]
       26 GETTABLEKS                       R4 R3 K8 ["writeErrors"]
       28 JUMPIFNOT                        R4 ; [+6]
       29 GETTABLEKS                       R5 R3 K8 ["writeErrors"]
       31 LENGTH                           R4 R5
       32 LOADN                            R5 0
       33 JUMPIFLT                         R5 R4 ; [+13]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K9 ["onSaveSuccess"]
       38 GETIMPORT                        R7 K5 [os.clock]
       40 CALL                             R7 0 1
       41 SUB                              R6 R7 R1
       42 FASTPCALL                        pcall 2 ; [+2]
       43 GETIMPORT                        R4 K2 [pcall]
       45 CALL                             R4 2 0
       46 RETURN                           R3 1
       47 GETUPVAL                         R5 0
       48 GETTABLEKS                       R5 R5 K10 ["onSaveError"]
       50 GETIMPORT                        R7 K5 [os.clock]
       52 CALL                             R7 0 1
       53 SUB                              R6 R7 R1
       54 FASTPCALL                        pcall 2 ; [+2]
       55 GETIMPORT                        R4 K2 [pcall]
       57 CALL                             R4 2 0
       58 GETUPVAL                         R5 0
       59 GETTABLEKS                       R5 R5 K11 ["onPageSaveError"]
       61 LOADK                            R6 K12 ["GameDetails"]
       62 FASTPCALL                        pcall 2 ; [+2]
       63 GETIMPORT                        R4 K2 [pcall]
       65 CALL                             R4 2 0
       66 JUMPIFNOT                        R2 ; [+1]
       67 RETURN                           R3 1
       68 GETIMPORT                        R4 K14 [error]
       70 FASTCALL1                        TYPE R3 ; [+3]
       71 MOVE                             R7 R3
       72 GETIMPORT                        R6 K16 [type]
       74 CALL                             R6 1 1
       75 JUMPIFNOTEQKS                    R6 K17 ["string"] ; [+13]
       77 LOADN                            R8 1
       78 LOADN                            R9 10
       79 FASTCALL3                        STRING_SUB R3 R8 R9
       81 MOVE                             R7 R3
       82 GETIMPORT                        R6 K19 [string.sub]
       84 CALL                             R6 3 1
       85 JUMPIFNOTEQKS                    R6 K20 ["Could not "] ; [+3]
       87 MOVE                             R5 R3
       88 JUMP                             ; [+1]
       89 LOADK                            R5 K21 ["Could not save Game Details. Please try again."]
       90 LOADN                            R6 0
       91 CALL                             R4 2 0
       92 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["UniverseId"]
        4 DUPTABLE                         R2 K5 [{"unavailable", "uploadFailed", "imageTooLarge", "invalidImage"}]
        5 GETUPVAL                         R3 2
        6 DUPTABLE                         R4 K10 [{["namespace"] = "CreatorDashboard.Creations", ["key"] = "Heading.GenericError"}]
        7 CALL                             R3 1 1
        8 SETTABLEKS                       R3 R2 K1 ["unavailable"]
       10 GETUPVAL                         R3 2
       11 DUPTABLE                         R4 K12 [{["namespace"] = "CreatorDashboard.Creations", ["key"] = "Message.BulkUpload.UploadFailed"}]
       12 CALL                             R3 1 1
       13 SETTABLEKS                       R3 R2 K2 ["uploadFailed"]
       15 GETUPVAL                         R3 2
       16 DUPTABLE                         R4 K15 [{["namespace"] = "CreatorDashboard.ConfigureItem", ["key"] = "Message.AttachmentSizeLimit"}]
       17 DUPTABLE                         R5 K17 [{"maxAttachmentSize"}]
       18 GETIMPORT                        R9 K21 [settings]
       20 CALL                             R9 0 1
       21 LOADK                            R11 K22 ["FileMaxSizeBytes"]
       22 NAMECALL                         R9 R9 K23 ["GetFVariable"]
       24 CALL                             R9 2 -1
       25 FASTCALL                         TONUMBER ; [+2]
       26 GETIMPORT                        R8 K25 [tonumber]
       28 CALL                             R8 -1 1
       29 ORK                              R7 R8 K19 [0]
       30 DIVK                             R6 R7 K18 [1000000]
       31 SETTABLEKS                       R6 R5 K16 ["maxAttachmentSize"]
       33 CALL                             R3 2 1
       34 SETTABLEKS                       R3 R2 K3 ["imageTooLarge"]
       36 GETUPVAL                         R3 3
       37 LOADK                            R5 K26 ["General"]
       38 LOADK                            R6 K27 ["SingleImageDialogBody"]
       39 NAMECALL                         R3 R3 K28 ["getText"]
       41 CALL                             R3 3 1
       42 SETTABLEKS                       R3 R2 K4 ["invalidImage"]
       44 CALL                             R0 2 -1
       45 RETURN                           R0 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 LOADK                            R2 K1 ["GameDetails"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETIMPORT                        R2 K4 [table.clone]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K5 ["data"]
       12 GETTABLEKS                       R3 R3 K6 ["labels"]
       14 GETTABLEKS                       R3 R3 K7 ["GAME_DETAILS_LABELS"]
       16 CALL                             R2 1 1
       17 GETIMPORT                        R3 K4 [table.clone]
       19 GETTABLEKS                       R4 R2 K8 ["Message"]
       21 CALL                             R3 1 1
       22 SETTABLEKS                       R3 R2 K8 ["Message"]
       24 GETTABLEKS                       R3 R2 K8 ["Message"]
       26 GETUPVAL                         R4 3
       27 LOADK                            R6 K9 ["General"]
       28 LOADK                            R7 K10 ["SettingsFailedToLoad"]
       29 NAMECALL                         R4 R4 K11 ["getText"]
       31 CALL                             R4 3 1
       32 SETTABLEKS                       R4 R3 K12 ["LoadError"]
       34 GETTABLEKS                       R3 R2 K8 ["Message"]
       36 GETUPVAL                         R4 3
       37 LOADK                            R6 K9 ["General"]
       38 LOADK                            R7 K13 ["ButtonRetry"]
       39 NAMECALL                         R4 R4 K11 ["getText"]
       41 CALL                             R4 3 1
       42 SETTABLEKS                       R4 R3 K14 ["Retry"]
       44 GETUPVAL                         R3 0
       45 GETTABLEKS                       R3 R3 K15 ["useMemo"]
       47 NEWCLOSURE                       R4 P0
       48 CAPTURE                          UPVAL U4
       49 CAPTURE                          VAL R1
       50 CAPTURE                          UPVAL U3
       51 NEWTABLE                         R5 0 1
       53 MOVE                             R6 R1
       54 SETLIST                          R5 R6 1 [1]
       56 CALL                             R3 2 1
       57 GETUPVAL                         R4 0
       58 GETTABLEKS                       R4 R4 K15 ["useMemo"]
       60 NEWCLOSURE                       R5 P1
       61 CAPTURE                          UPVAL U5
       62 CAPTURE                          VAL R0
       63 CAPTURE                          UPVAL U6
       64 NEWTABLE                         R6 0 1
       66 GETTABLEKS                       R7 R0 K16 ["UniverseId"]
       68 SETLIST                          R6 R7 1 [1]
       70 CALL                             R4 2 1
       71 GETUPVAL                         R5 0
       72 GETTABLEKS                       R5 R5 K17 ["useCallback"]
       74 NEWCLOSURE                       R6 P2
       75 CAPTURE                          UPVAL U7
       76 CAPTURE                          UPVAL U5
       77 CAPTURE                          VAL R0
       78 CAPTURE                          UPVAL U8
       79 CAPTURE                          UPVAL U6
       80 NEWTABLE                         R7 0 1
       82 GETTABLEKS                       R8 R0 K16 ["UniverseId"]
       84 SETLIST                          R7 R8 1 [1]
       86 CALL                             R5 2 1
       87 GETUPVAL                         R6 0
       88 GETTABLEKS                       R6 R6 K17 ["useCallback"]
       90 NEWCLOSURE                       R7 P3
       91 CAPTURE                          UPVAL U7
       92 CAPTURE                          UPVAL U8
       93 CAPTURE                          VAL R0
       94 CAPTURE                          UPVAL U9
       95 CAPTURE                          UPVAL U10
       96 CAPTURE                          UPVAL U5
       97 NEWTABLE                         R8 0 1
       99 GETTABLEKS                       R9 R0 K16 ["UniverseId"]
      101 SETLIST                          R8 R9 1 [1]
      103 CALL                             R6 2 1
      104 GETUPVAL                         R7 0
      105 GETTABLEKS                       R7 R7 K15 ["useMemo"]
      107 NEWCLOSURE                       R8 P4
      108 CAPTURE                          UPVAL U11
      109 CAPTURE                          VAL R0
      110 CAPTURE                          VAL R3
      111 CAPTURE                          UPVAL U3
      112 NEWTABLE                         R9 0 2
      114 GETTABLEKS                       R10 R0 K16 ["UniverseId"]
      116 MOVE                             R11 R3
      117 SETLIST                          R9 R10 2 [1]
      119 CALL                             R7 2 1
      120 GETUPVAL                         R8 0
      121 GETTABLEKS                       R8 R8 K18 ["createElement"]
      123 GETUPVAL                         R9 12
      124 DUPTABLE                         R10 K27 [{"key", "labels", "initialPage", "fetchPage", "onLoadStatus", "savePage", "translate", "onDirtyChange", "onAction"}]
      125 GETTABLEKS                       R12 R0 K16 ["UniverseId"]
      127 FASTCALL1                        TOSTRING R12 ; [+2]
      128 GETIMPORT                        R11 K29 [tostring]
      130 CALL                             R11 1 1
      131 SETTABLEKS                       R11 R10 K19 ["key"]
      133 SETTABLEKS                       R2 R10 K6 ["labels"]
      135 SETTABLEKS                       R4 R10 K20 ["initialPage"]
      137 SETTABLEKS                       R5 R10 K21 ["fetchPage"]
      139 GETTABLEKS                       R11 R0 K30 ["OnLoadStatus"]
      141 SETTABLEKS                       R11 R10 K22 ["onLoadStatus"]
      143 SETTABLEKS                       R6 R10 K23 ["savePage"]
      145 SETTABLEKS                       R3 R10 K24 ["translate"]
      147 DUPCLOSURE                       R11 K31 [PROTO_12]
      148 CAPTURE                          UPVAL U13
      149 SETTABLEKS                       R11 R10 K25 ["onDirtyChange"]
      151 SETTABLEKS                       R7 R10 K26 ["onAction"]
      153 CALL                             R8 2 -1
      154 RETURN                           R8 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 LOADNIL                          R3
        5 DUPTABLE                         R4 K2 [{"Content"}]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K0 ["createElement"]
        9 GETUPVAL                         R6 2
       10 DUPTABLE                         R7 K6 [{"key", "UniverseId", "OnLoadStatus"}]
       11 GETTABLEKS                       R9 R0 K7 ["props"]
       13 GETTABLEKS                       R9 R9 K4 ["UniverseId"]
       15 FASTCALL1                        TOSTRING R9 ; [+2]
       16 GETIMPORT                        R8 K9 [tostring]
       18 CALL                             R8 1 1
       19 SETTABLEKS                       R8 R7 K3 ["key"]
       21 GETTABLEKS                       R8 R0 K7 ["props"]
       23 GETTABLEKS                       R8 R8 K4 ["UniverseId"]
       25 SETTABLEKS                       R8 R7 K4 ["UniverseId"]
       27 GETTABLEKS                       R8 R0 K7 ["props"]
       29 GETTABLEKS                       R8 R8 K5 ["OnLoadStatus"]
       31 SETTABLEKS                       R8 R7 K5 ["OnLoadStatus"]
       33 CALL                             R5 2 1
       34 SETTABLEKS                       R5 R4 K1 ["Content"]
       36 CALL                             R1 3 -1
       37 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["GameDetails"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["React"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R1 K8 ["SduiStudio"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K5 [require]
       28 GETTABLEKS                       R6 R1 K9 ["StudioFoundation"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K5 [require]
       33 GETTABLEKS                       R7 R0 K10 ["Src"]
       35 GETTABLEKS                       R7 R7 K11 ["Sdui"]
       37 GETTABLEKS                       R7 R7 K12 ["GameDetailsClient"]
       39 CALL                             R6 1 1
       40 GETIMPORT                        R7 K5 [require]
       42 GETTABLEKS                       R8 R0 K10 ["Src"]
       44 GETTABLEKS                       R8 R8 K11 ["Sdui"]
       46 GETTABLEKS                       R8 R8 K13 ["GameDetailsPrewarm"]
       48 CALL                             R7 1 1
       49 GETIMPORT                        R8 K5 [require]
       51 GETTABLEKS                       R9 R0 K10 ["Src"]
       53 GETTABLEKS                       R9 R9 K11 ["Sdui"]
       55 GETTABLEKS                       R9 R9 K14 ["SduiPageProvider"]
       57 CALL                             R8 1 1
       58 GETIMPORT                        R9 K5 [require]
       60 GETTABLEKS                       R10 R0 K10 ["Src"]
       62 GETTABLEKS                       R10 R10 K11 ["Sdui"]
       64 GETTABLEKS                       R10 R10 K15 ["ThemedSduiPage"]
       66 CALL                             R9 1 1
       67 GETIMPORT                        R10 K5 [require]
       69 GETTABLEKS                       R11 R0 K10 ["Src"]
       71 GETTABLEKS                       R11 R11 K11 ["Sdui"]
       73 GETTABLEKS                       R11 R11 K16 ["createWireHostActions"]
       75 CALL                             R10 1 1
       76 GETIMPORT                        R11 K5 [require]
       78 GETTABLEKS                       R12 R0 K10 ["Src"]
       80 GETTABLEKS                       R12 R12 K11 ["Sdui"]
       82 GETTABLEKS                       R12 R12 K17 ["SduiDirtyRegistry"]
       84 CALL                             R11 1 1
       85 GETIMPORT                        R12 K5 [require]
       87 GETTABLEKS                       R13 R0 K10 ["Src"]
       89 GETTABLEKS                       R13 R13 K18 ["Util"]
       91 GETTABLEKS                       R13 R13 K19 ["Analytics"]
       93 CALL                             R12 1 1
       94 GETTABLEKS                       R13 R5 K20 ["Contexts"]
       96 GETTABLEKS                       R13 R13 K21 ["Localization"]
       98 GETTABLEKS                       R14 R13 K21 ["Localization"]
      100 GETTABLEKS                       R14 R14 K22 ["new"]
      102 DUPTABLE                         R15 K29 [{["stringResourceTable"], ["translationResourceTable"], ["namespace"] = "Studio", ["pluginName"] = "GameSettings"}]
      103 GETTABLEKS                       R16 R0 K10 ["Src"]
      105 GETTABLEKS                       R16 R16 K30 ["Resources"]
      107 GETTABLEKS                       R16 R16 K31 ["SourceStrings"]
      109 SETTABLEKS                       R16 R15 K23 ["stringResourceTable"]
      111 GETTABLEKS                       R16 R0 K10 ["Src"]
      113 GETTABLEKS                       R16 R16 K30 ["Resources"]
      115 GETTABLEKS                       R16 R16 K32 ["LocalizedStrings"]
      117 SETTABLEKS                       R16 R15 K24 ["translationResourceTable"]
      119 CALL                             R14 1 1
      120 DUPCLOSURE                       R15 K33 [PROTO_0]
      121 DUPCLOSURE                       R16 K34 [PROTO_1]
      122 DUPCLOSURE                       R17 K35 [PROTO_2]
      123 DUPCLOSURE                       R18 K36 [PROTO_3]
      124 CAPTURE                          VAL R16
      125 CAPTURE                          VAL R17
      126 DUPCLOSURE                       R19 K37 [PROTO_13]
      127 CAPTURE                          VAL R3
      128 CAPTURE                          VAL R13
      129 CAPTURE                          VAL R2
      130 CAPTURE                          VAL R14
      131 CAPTURE                          VAL R4
      132 CAPTURE                          VAL R7
      133 CAPTURE                          VAL R18
      134 CAPTURE                          VAL R12
      135 CAPTURE                          VAL R6
      136 CAPTURE                          VAL R16
      137 CAPTURE                          VAL R17
      138 CAPTURE                          VAL R10
      139 CAPTURE                          VAL R9
      140 CAPTURE                          VAL R11
      141 GETTABLEKS                       R20 R3 K38 ["PureComponent"]
      143 LOADK                            R22 K39 ["GameDetailsPage"]
      144 NAMECALL                         R20 R20 K40 ["extend"]
      146 CALL                             R20 2 1
      147 DUPCLOSURE                       R21 K41 [PROTO_14]
      148 CAPTURE                          VAL R3
      149 CAPTURE                          VAL R8
      150 CAPTURE                          VAL R19
      151 SETTABLEKS                       R21 R20 K42 ["render"]
      153 LOADK                            R21 K6 ["GameDetails"]
      154 SETTABLEKS                       R21 R20 K43 ["LocalizationId"]
      156 LOADK                            R21 K44 ["ContentSettings"]
      157 SETTABLEKS                       R21 R20 K45 ["MenuTitleLocalizationId"]
      159 LOADB                            R21 1
      160 SETTABLEKS                       R21 R20 K46 ["UsesGameId"]
      162 LOADB                            R21 1
      163 SETTABLEKS                       R21 R20 K47 ["HideFooter"]
      165 RETURN                           R20 1
