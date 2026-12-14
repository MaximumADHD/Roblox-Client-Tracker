PROTO_0:
        0 LOADN                            R1 0
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R6 K0 ["status"]
        7 JUMPIFNOTEQKS                    R7 K1 ["running"] ; [+2]
        9 ADDK                             R1 R1 K2 [1]
       10 FORGLOOP                         R2 2 ; [-6]
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Steps"]
        3 GETTABLEKS                       R0 R0 K1 ["Prompt"]
        5 RETURN                           R0 1

PROTO_2:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_3:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ReferenceImageService"]
        3 JUMPIF                           R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 CALL                             R0 1 1
        7 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["current"]
        5 CALL                             R2 1 1
        6 SETTABLEKS                       R2 R1 K0 ["current"]
        8 GETUPVAL                         R1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 [""]
        2 SETTABLEKS                       R1 R0 K1 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADK                            R1 K0 [""]
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["current"]
       10 GETTABLEKS                       R0 R0 K2 ["clear"]
       12 CALL                             R0 0 0
       13 GETUPVAL                         R0 3
       14 GETUPVAL                         R1 4
       15 GETTABLEKS                       R1 R1 K3 ["Steps"]
       17 GETTABLEKS                       R1 R1 K4 ["Prompt"]
       19 SETTABLEKS                       R1 R0 K1 ["current"]
       21 GETUPVAL                         R0 5
       22 GETUPVAL                         R1 4
       23 GETTABLEKS                       R1 R1 K3 ["Steps"]
       25 GETTABLEKS                       R1 R1 K4 ["Prompt"]
       27 CALL                             R0 1 0
       28 GETUPVAL                         R0 6
       29 LOADNIL                          R1
       30 CALL                             R0 1 0
       31 GETUPVAL                         R0 7
       32 LOADNIL                          R1
       33 CALL                             R0 1 0
       34 GETUPVAL                         R0 8
       35 LOADNIL                          R1
       36 SETTABLEKS                       R1 R0 K1 ["current"]
       38 GETUPVAL                         R0 9
       39 LOADNIL                          R1
       40 SETTABLEKS                       R1 R0 K1 ["current"]
       42 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["prompt"]
        3 SETTABLEKS                       R2 R1 K1 ["current"]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R2 R0 K0 ["prompt"]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R2 R0 K2 ["useMeshGen"]
       12 SETTABLEKS                       R2 R1 K1 ["current"]
       14 GETUPVAL                         R1 3
       15 GETTABLEKS                       R2 R0 K2 ["useMeshGen"]
       17 CALL                             R1 1 0
       18 GETUPVAL                         R1 4
       19 GETTABLEKS                       R2 R0 K3 ["quality"]
       21 SETTABLEKS                       R2 R1 K1 ["current"]
       23 GETUPVAL                         R1 5
       24 GETTABLEKS                       R2 R0 K3 ["quality"]
       26 CALL                             R1 1 0
       27 GETUPVAL                         R1 6
       28 GETTABLEKS                       R1 R1 K1 ["current"]
       30 GETTABLEKS                       R1 R1 K4 ["attach"]
       32 GETTABLEKS                       R2 R0 K5 ["attachments"]
       34 CALL                             R1 1 0
       35 GETUPVAL                         R1 7
       36 GETUPVAL                         R2 8
       37 GETTABLEKS                       R2 R2 K6 ["Steps"]
       39 GETTABLEKS                       R2 R2 K7 ["Settings"]
       41 SETTABLEKS                       R2 R1 K1 ["current"]
       43 GETUPVAL                         R1 9
       44 GETUPVAL                         R2 8
       45 GETTABLEKS                       R2 R2 K6 ["Steps"]
       47 GETTABLEKS                       R2 R2 K7 ["Settings"]
       49 CALL                             R1 1 0
       50 GETUPVAL                         R1 10
       51 GETTABLEKS                       R2 R0 K8 ["bounds"]
       53 SETTABLEKS                       R2 R1 K1 ["current"]
       55 GETUPVAL                         R1 11
       56 GETTABLEKS                       R2 R0 K8 ["bounds"]
       58 CALL                             R1 1 0
       59 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R2 R1 K0 ["editSessionId"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["current"]
        5 JUMPIFNOTEQ                      R2 R3 ; [+15]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K1 ["current"]
       10 JUMPIFNOT                        R2 ; [+10]
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K1 ["current"]
       14 GETUPVAL                         R3 3
       15 GETTABLEKS                       R3 R3 K2 ["Steps"]
       17 GETTABLEKS                       R3 R3 K3 ["Settings"]
       19 JUMPIFEQ                         R2 R3 ; [+2]
       21 RETURN                           R0 0
       22 GETTABLEKS                       R2 R1 K4 ["bounds"]
       24 GETTABLEKS                       R3 R1 K5 ["errorMessage"]
       26 GETUPVAL                         R4 4
       27 MOVE                             R5 R2
       28 CALL                             R4 1 0
       29 GETUPVAL                         R4 5
       30 MOVE                             R5 R3
       31 CALL                             R4 1 0
       32 GETUPVAL                         R4 6
       33 SETTABLEKS                       R2 R4 K1 ["current"]
       35 GETUPVAL                         R4 7
       36 SETTABLEKS                       R3 R4 K1 ["current"]
       38 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["SceneGenBoundsChanged"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       18 CALL                             R0 3 2
       19 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 2
        7 LOADNIL                          R1
        8 SETTABLEKS                       R1 R0 K0 ["current"]
       10 GETUPVAL                         R0 3
       11 LOADNIL                          R1
       12 SETTABLEKS                       R1 R0 K0 ["current"]
       14 GETUPVAL                         R0 4
       15 GETUPVAL                         R1 5
       16 GETTABLEKS                       R1 R1 K1 ["Steps"]
       18 GETTABLEKS                       R1 R1 K2 ["Prompt"]
       20 SETTABLEKS                       R1 R0 K0 ["current"]
       22 GETUPVAL                         R0 6
       23 GETUPVAL                         R1 5
       24 GETTABLEKS                       R1 R1 K1 ["Steps"]
       26 GETTABLEKS                       R1 R1 K2 ["Prompt"]
       28 CALL                             R0 1 0
       29 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 2
        8 LOADB                            R1 1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getFFlagGen3dUseActionsDirectly"]
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["ToggleActionTriggered"]
        8 JUMP                             ; [+6]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K2 ["PluginLoaderContext"]
       12 GETTABLEKS                       R1 R1 K3 ["actionTriggeredSignals"]
       14 GETTABLEN                        R0 R1 2
       15 JUMPIF                           R0 ; [+1]
       16 RETURN                           R0 0
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 NAMECALL                         R1 R0 K4 ["Connect"]
       23 CALL                             R1 2 1
       24 NEWCLOSURE                       R2 P1
       25 CAPTURE                          VAL R1
       26 RETURN                           R2 1

PROTO_17:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 DUPTABLE                         R3 K6 [{["status"] = "failed", ["snapshot"]}]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K5 ["snapshot"]
        9 SETTABLEKS                       R4 R3 K5 ["snapshot"]
       11 SETTABLE                         R3 R1 R2
       12 RETURN                           R1 1

PROTO_18:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R2 R1 K3 ["requestId"]
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K5 ["current"]
       21 GETTABLE                         R3 R4 R2
       22 JUMPIFNOTEQKNIL                  R3 ; [+2]
       24 RETURN                           R0 0
       25 GETTABLEKS                       R4 R1 K6 ["ok"]
       27 JUMPIF                           R4 ; [+3]
       28 GETTABLEKS                       R4 R1 K7 ["cancelled"]
       30 JUMPIFNOT                        R4 ; [+14]
       31 GETUPVAL                         R4 1
       32 MOVE                             R5 R2
       33 CALL                             R4 1 0
       34 GETUPVAL                         R4 2
       35 GETTABLEKS                       R4 R4 K5 ["current"]
       37 GETTABLEKS                       R4 R4 K8 ["release"]
       39 GETTABLEKS                       R5 R3 K9 ["snapshot"]
       41 GETTABLEKS                       R5 R5 K10 ["attachments"]
       43 CALL                             R4 1 0
       44 RETURN                           R0 0
       45 GETTABLEKS                       R4 R1 K11 ["rejected"]
       47 JUMPIFNOT                        R4 ; [+11]
       48 GETUPVAL                         R4 1
       49 MOVE                             R5 R2
       50 CALL                             R4 1 0
       51 GETUPVAL                         R4 3
       52 GETTABLEKS                       R5 R3 K9 ["snapshot"]
       54 CALL                             R4 1 0
       55 GETUPVAL                         R4 4
       56 LOADB                            R5 1
       57 CALL                             R4 1 0
       58 RETURN                           R0 0
       59 GETUPVAL                         R4 5
       60 NEWCLOSURE                       R5 P0
       61 CAPTURE                          VAL R2
       62 CAPTURE                          VAL R3
       63 CALL                             R4 1 0
       64 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["SceneGenComplete"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       16 CALL                             R0 3 2
       17 NEWCLOSURE                       R2 P1
       18 CAPTURE                          VAL R1
       19 RETURN                           R2 1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K0 ["current"]
        9 GETTABLEKS                       R5 R5 K1 ["release"]
       11 GETTABLEKS                       R6 R4 K2 ["snapshot"]
       13 GETTABLEKS                       R6 R6 K3 ["attachments"]
       15 CALL                             R5 1 0
       16 FORGLOOP                         R0 2 ; [-11]
       18 RETURN                           R0 0

PROTO_22:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_23:
        0 DUPTABLE                         R0 K13 [{"visible", "activeRunCount", "maxRuns", "prompt", "useMeshGen", "quality", "imageIds", "imageLoading", "imageError", "editSessionId", "step", "bounds", "boundsError"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["visible"]
        4 GETUPVAL                         R2 1
        5 LOADN                            R1 0
        6 MOVE                             R3 R2
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R8 R7 K14 ["status"]
       12 JUMPIFNOTEQKS                    R8 K15 ["running"] ; [+2]
       14 ADDK                             R1 R1 K16 [1]
       15 FORGLOOP                         R3 2 ; [-6]
       17 SETTABLEKS                       R1 R0 K1 ["activeRunCount"]
       19 GETUPVAL                         R1 2
       20 SETTABLEKS                       R1 R0 K2 ["maxRuns"]
       22 GETUPVAL                         R1 3
       23 SETTABLEKS                       R1 R0 K3 ["prompt"]
       25 GETUPVAL                         R1 4
       26 SETTABLEKS                       R1 R0 K4 ["useMeshGen"]
       28 GETUPVAL                         R1 5
       29 SETTABLEKS                       R1 R0 K5 ["quality"]
       31 GETUPVAL                         R1 6
       32 GETTABLEKS                       R1 R1 K6 ["imageIds"]
       34 SETTABLEKS                       R1 R0 K6 ["imageIds"]
       36 GETUPVAL                         R1 6
       37 GETTABLEKS                       R1 R1 K17 ["loading"]
       39 SETTABLEKS                       R1 R0 K7 ["imageLoading"]
       41 GETUPVAL                         R1 6
       42 GETTABLEKS                       R1 R1 K18 ["errorMessage"]
       44 SETTABLEKS                       R1 R0 K8 ["imageError"]
       46 GETUPVAL                         R1 7
       47 SETTABLEKS                       R1 R0 K9 ["editSessionId"]
       49 GETUPVAL                         R1 8
       50 SETTABLEKS                       R1 R0 K10 ["step"]
       52 GETUPVAL                         R1 9
       53 SETTABLEKS                       R1 R0 K11 ["bounds"]
       55 GETUPVAL                         R1 10
       56 SETTABLEKS                       R1 R0 K12 ["boundsError"]
       58 GETUPVAL                         R1 11
       59 GETTABLEKS                       R1 R1 K19 ["Model"]
       61 GETTABLEKS                       R1 R1 K20 ["publish"]
       63 GETUPVAL                         R2 12
       64 MOVE                             R3 R0
       65 CALL                             R1 2 0
       66 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R0 R0 K1 ["loading"]
        5 JUMPIF                           R0 ; [+10]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K2 ["Steps"]
       12 GETTABLEKS                       R1 R1 K3 ["Prompt"]
       14 JUMPIFEQ                         R0 R1 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R0 3
       18 GETTABLEKS                       R0 R0 K0 ["current"]
       20 JUMPIFNOTEQKS                    R0 K4 [""] ; [+11]
       22 GETUPVAL                         R1 0
       23 GETTABLEKS                       R1 R1 K0 ["current"]
       25 GETTABLEKS                       R1 R1 K5 ["getContents"]
       27 CALL                             R1 0 1
       28 LENGTH                           R0 R1
       29 JUMPIFNOTEQKN                    R0 K6 [0] ; [+2]
       31 RETURN                           R0 0
       32 GETUPVAL                         R0 4
       33 LOADNIL                          R1
       34 CALL                             R0 1 0
       35 GETUPVAL                         R0 5
       36 LOADNIL                          R1
       37 CALL                             R0 1 0
       38 GETUPVAL                         R0 6
       39 LOADNIL                          R1
       40 SETTABLEKS                       R1 R0 K0 ["current"]
       42 GETUPVAL                         R0 7
       43 LOADNIL                          R1
       44 SETTABLEKS                       R1 R0 K0 ["current"]
       46 GETUPVAL                         R0 1
       47 GETUPVAL                         R1 2
       48 GETTABLEKS                       R1 R1 K2 ["Steps"]
       50 GETTABLEKS                       R1 R1 K7 ["Settings"]
       52 SETTABLEKS                       R1 R0 K0 ["current"]
       54 GETUPVAL                         R0 8
       55 GETUPVAL                         R1 2
       56 GETTABLEKS                       R1 R1 K2 ["Steps"]
       58 GETTABLEKS                       R1 R1 K7 ["Settings"]
       60 CALL                             R0 1 0
       61 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Steps"]
        4 GETTABLEKS                       R1 R1 K1 ["Prompt"]
        6 SETTABLEKS                       R1 R0 K2 ["current"]
        8 GETUPVAL                         R0 2
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K0 ["Steps"]
       12 GETTABLEKS                       R1 R1 K1 ["Prompt"]
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+30]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["current"]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["Steps"]
        8 GETTABLEKS                       R4 R4 K2 ["Settings"]
       10 JUMPIFNOTEQ                      R3 R4 ; [+21]
       12 GETUPVAL                         R3 0
       13 GETUPVAL                         R5 3
       14 GETTABLEKS                       R5 R5 K3 ["SceneGenSetBoundsAxis"]
       16 LOADNIL                          R6
       17 DUPTABLE                         R7 K8 [{"editSessionId", "field", "axis", "value"}]
       18 GETUPVAL                         R8 4
       19 GETTABLEKS                       R8 R8 K0 ["current"]
       21 SETTABLEKS                       R8 R7 K4 ["editSessionId"]
       23 SETTABLEKS                       R0 R7 K5 ["field"]
       25 SETTABLEKS                       R1 R7 K6 ["axis"]
       27 SETTABLEKS                       R2 R7 K7 ["value"]
       29 NAMECALL                         R3 R3 K9 ["FireHost"]
       31 CALL                             R3 4 0
       32 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R0 R0 K1 ["pick"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETTABLEKS                       R1 R1 K1 ["remove"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_32:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 DUPTABLE                         R3 K6 [{["status"] = "running", ["snapshot"]}]
        6 GETUPVAL                         R4 1
        7 SETTABLEKS                       R4 R3 K5 ["snapshot"]
        9 SETTABLE                         R3 R1 R2
       10 RETURN                           R1 1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["Steps"]
        9 GETTABLEKS                       R1 R1 K2 ["Settings"]
       11 JUMPIFEQ                         R0 R1 ; [+2]
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 3
       15 GETTABLEKS                       R0 R0 K0 ["current"]
       17 JUMPIFEQKNIL                     R0 ; [+6]
       19 GETUPVAL                         R0 4
       20 GETTABLEKS                       R0 R0 K0 ["current"]
       22 JUMPIFEQKNIL                     R0 ; [+2]
       24 RETURN                           R0 0
       25 GETUPVAL                         R1 5
       26 GETTABLEKS                       R1 R1 K0 ["current"]
       28 LOADN                            R0 0
       29 MOVE                             R2 R1
       30 LOADNIL                          R3
       31 LOADNIL                          R4
       32 FORGPREP                         R2
       33 GETTABLEKS                       R7 R6 K3 ["status"]
       35 JUMPIFNOTEQKS                    R7 K4 ["running"] ; [+2]
       37 ADDK                             R0 R0 K5 [1]
       38 FORGLOOP                         R2 2 ; [-6]
       40 GETUPVAL                         R1 6
       41 JUMPIFNOTLE                      R1 R0 ; [+2]
       43 RETURN                           R0 0
       44 GETUPVAL                         R0 7
       45 GETTABLEKS                       R0 R0 K0 ["current"]
       47 GETTABLEKS                       R0 R0 K6 ["loading"]
       49 JUMPIFNOT                        R0 ; [+1]
       50 RETURN                           R0 0
       51 GETUPVAL                         R0 7
       52 GETTABLEKS                       R0 R0 K0 ["current"]
       54 GETTABLEKS                       R0 R0 K7 ["getContents"]
       56 CALL                             R0 0 1
       57 GETUPVAL                         R1 8
       58 GETTABLEKS                       R1 R1 K0 ["current"]
       60 JUMPIFNOTEQKS                    R1 K8 [""] ; [+5]
       62 LENGTH                           R1 R0
       63 JUMPIFNOTEQKN                    R1 K9 [0] ; [+2]
       65 RETURN                           R0 0
       66 GETUPVAL                         R1 9
       67 LOADB                            R3 0
       68 NAMECALL                         R1 R1 K10 ["GenerateGUID"]
       70 CALL                             R1 2 1
       71 DUPTABLE                         R2 K16 [{"prompt", "useMeshGen", "quality", "attachments", "bounds"}]
       72 GETUPVAL                         R3 8
       73 GETTABLEKS                       R3 R3 K0 ["current"]
       75 SETTABLEKS                       R3 R2 K11 ["prompt"]
       77 GETUPVAL                         R3 10
       78 GETTABLEKS                       R3 R3 K0 ["current"]
       80 SETTABLEKS                       R3 R2 K12 ["useMeshGen"]
       82 GETUPVAL                         R3 11
       83 GETTABLEKS                       R3 R3 K0 ["current"]
       85 SETTABLEKS                       R3 R2 K13 ["quality"]
       87 GETUPVAL                         R3 7
       88 GETTABLEKS                       R3 R3 K0 ["current"]
       90 GETTABLEKS                       R3 R3 K17 ["detach"]
       92 CALL                             R3 0 1
       93 SETTABLEKS                       R3 R2 K14 ["attachments"]
       95 GETUPVAL                         R3 3
       96 GETTABLEKS                       R3 R3 K0 ["current"]
       98 SETTABLEKS                       R3 R2 K15 ["bounds"]
      100 GETUPVAL                         R3 0
      101 GETUPVAL                         R5 12
      102 GETTABLEKS                       R5 R5 K18 ["SceneGenGenerate"]
      104 LOADNIL                          R6
      105 DUPTABLE                         R7 K21 [{"requestId", "prompt", "useMeshGen", "quality", "images"}]
      106 SETTABLEKS                       R1 R7 K19 ["requestId"]
      108 GETTABLEKS                       R8 R2 K11 ["prompt"]
      110 SETTABLEKS                       R8 R7 K11 ["prompt"]
      112 GETTABLEKS                       R8 R2 K12 ["useMeshGen"]
      114 SETTABLEKS                       R8 R7 K12 ["useMeshGen"]
      116 GETTABLEKS                       R8 R2 K13 ["quality"]
      118 SETTABLEKS                       R8 R7 K13 ["quality"]
      120 SETTABLEKS                       R0 R7 K20 ["images"]
      122 NAMECALL                         R3 R3 K22 ["FireHost"]
      124 CALL                             R3 4 0
      125 GETUPVAL                         R3 13
      126 NEWCLOSURE                       R4 P0
      127 CAPTURE                          VAL R1
      128 CAPTURE                          VAL R2
      129 CALL                             R3 1 0
      130 GETUPVAL                         R3 8
      131 LOADK                            R4 K8 [""]
      132 SETTABLEKS                       R4 R3 K0 ["current"]
      134 GETUPVAL                         R3 14
      135 LOADK                            R4 K8 [""]
      136 CALL                             R3 1 0
      137 GETUPVAL                         R3 15
      138 LOADB                            R4 0
      139 CALL                             R3 1 0
      140 GETUPVAL                         R3 1
      141 GETUPVAL                         R4 2
      142 GETTABLEKS                       R4 R4 K1 ["Steps"]
      144 GETTABLEKS                       R4 R4 K23 ["Prompt"]
      146 SETTABLEKS                       R4 R3 K0 ["current"]
      148 GETUPVAL                         R3 16
      149 GETUPVAL                         R4 2
      150 GETTABLEKS                       R4 R4 K1 ["Steps"]
      152 GETTABLEKS                       R4 R4 K23 ["Prompt"]
      154 CALL                             R3 1 0
      155 GETUPVAL                         R3 17
      156 LOADNIL                          R4
      157 CALL                             R3 1 0
      158 GETUPVAL                         R3 18
      159 LOADNIL                          R4
      160 CALL                             R3 1 0
      161 GETUPVAL                         R3 3
      162 LOADNIL                          R4
      163 SETTABLEKS                       R4 R3 K0 ["current"]
      165 GETUPVAL                         R3 4
      166 LOADNIL                          R4
      167 SETTABLEKS                       R4 R3 K0 ["current"]
      169 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+2]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_36:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+6]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K3 ["current"]
       10 GETTABLE                         R1 R2 R0
       11 JUMP                             ; [+1]
       12 LOADNIL                          R1
       13 JUMPIFEQKNIL                     R1 ; [+12]
       15 GETTABLEKS                       R2 R1 K4 ["status"]
       17 JUMPIFNOTEQKS                    R2 K5 ["failed"] ; [+8]
       19 GETUPVAL                         R2 1
       20 MOVE                             R3 R0
       21 CALL                             R2 1 0
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R3 R1 K6 ["snapshot"]
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 3
       27 LOADB                            R3 1
       28 CALL                             R2 1 0
       29 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_38:
        0 NEWTABLE                         R0 0 12
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["Model"]
        5 GETTABLEKS                       R1 R1 K1 ["onIntent"]
        7 GETUPVAL                         R2 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["Next"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U7
       18 CAPTURE                          UPVAL U8
       19 CAPTURE                          UPVAL U9
       20 CAPTURE                          UPVAL U10
       21 CALL                             R1 3 1
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K0 ["Model"]
       25 GETTABLEKS                       R2 R2 K1 ["onIntent"]
       27 GETUPVAL                         R3 1
       28 GETUPVAL                         R4 2
       29 GETTABLEKS                       R4 R4 K3 ["Back"]
       31 NEWCLOSURE                       R5 P1
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U10
       35 CALL                             R2 3 1
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K0 ["Model"]
       39 GETTABLEKS                       R3 R3 K1 ["onIntent"]
       41 GETUPVAL                         R4 1
       42 GETUPVAL                         R5 2
       43 GETTABLEKS                       R5 R5 K4 ["SetBoundsAxis"]
       45 NEWCLOSURE                       R6 P2
       46 CAPTURE                          UPVAL U11
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          UPVAL U0
       49 CAPTURE                          UPVAL U12
       50 CAPTURE                          UPVAL U13
       51 CALL                             R3 3 1
       52 GETUPVAL                         R4 0
       53 GETTABLEKS                       R4 R4 K0 ["Model"]
       55 GETTABLEKS                       R4 R4 K1 ["onIntent"]
       57 GETUPVAL                         R5 1
       58 GETUPVAL                         R6 2
       59 GETTABLEKS                       R6 R6 K5 ["SetPrompt"]
       61 NEWCLOSURE                       R7 P3
       62 CAPTURE                          UPVAL U5
       63 CAPTURE                          UPVAL U14
       64 CALL                             R4 3 1
       65 GETUPVAL                         R5 0
       66 GETTABLEKS                       R5 R5 K0 ["Model"]
       68 GETTABLEKS                       R5 R5 K1 ["onIntent"]
       70 GETUPVAL                         R6 1
       71 GETUPVAL                         R7 2
       72 GETTABLEKS                       R7 R7 K6 ["SetUseMeshGen"]
       74 NEWCLOSURE                       R8 P4
       75 CAPTURE                          UPVAL U15
       76 CAPTURE                          UPVAL U16
       77 CALL                             R5 3 1
       78 GETUPVAL                         R6 0
       79 GETTABLEKS                       R6 R6 K0 ["Model"]
       81 GETTABLEKS                       R6 R6 K1 ["onIntent"]
       83 GETUPVAL                         R7 1
       84 GETUPVAL                         R8 2
       85 GETTABLEKS                       R8 R8 K7 ["SetQuality"]
       87 NEWCLOSURE                       R9 P5
       88 CAPTURE                          UPVAL U17
       89 CAPTURE                          UPVAL U18
       90 CALL                             R6 3 1
       91 GETUPVAL                         R7 0
       92 GETTABLEKS                       R7 R7 K0 ["Model"]
       94 GETTABLEKS                       R7 R7 K1 ["onIntent"]
       96 GETUPVAL                         R8 1
       97 GETUPVAL                         R9 2
       98 GETTABLEKS                       R9 R9 K8 ["PickImage"]
      100 NEWCLOSURE                       R10 P6
      101 CAPTURE                          UPVAL U3
      102 CALL                             R7 3 1
      103 GETUPVAL                         R8 0
      104 GETTABLEKS                       R8 R8 K0 ["Model"]
      106 GETTABLEKS                       R8 R8 K1 ["onIntent"]
      108 GETUPVAL                         R9 1
      109 GETUPVAL                         R10 2
      110 GETTABLEKS                       R10 R10 K9 ["RemoveImage"]
      112 NEWCLOSURE                       R11 P7
      113 CAPTURE                          UPVAL U3
      114 CALL                             R8 3 1
      115 GETUPVAL                         R9 0
      116 GETTABLEKS                       R9 R9 K0 ["Model"]
      118 GETTABLEKS                       R9 R9 K1 ["onIntent"]
      120 GETUPVAL                         R10 1
      121 GETUPVAL                         R11 2
      122 GETTABLEKS                       R11 R11 K10 ["Generate"]
      124 NEWCLOSURE                       R12 P8
      125 CAPTURE                          UPVAL U11
      126 CAPTURE                          UPVAL U4
      127 CAPTURE                          UPVAL U0
      128 CAPTURE                          UPVAL U8
      129 CAPTURE                          UPVAL U9
      130 CAPTURE                          UPVAL U19
      131 CAPTURE                          UPVAL U20
      132 CAPTURE                          UPVAL U3
      133 CAPTURE                          UPVAL U5
      134 CAPTURE                          UPVAL U21
      135 CAPTURE                          UPVAL U15
      136 CAPTURE                          UPVAL U17
      137 CAPTURE                          UPVAL U12
      138 CAPTURE                          UPVAL U22
      139 CAPTURE                          UPVAL U14
      140 CAPTURE                          UPVAL U23
      141 CAPTURE                          UPVAL U10
      142 CAPTURE                          UPVAL U6
      143 CAPTURE                          UPVAL U7
      144 CALL                             R9 3 1
      145 GETUPVAL                         R10 0
      146 GETTABLEKS                       R10 R10 K0 ["Model"]
      148 GETTABLEKS                       R10 R10 K1 ["onIntent"]
      150 GETUPVAL                         R11 1
      151 GETUPVAL                         R12 2
      152 GETTABLEKS                       R12 R12 K11 ["Close"]
      154 NEWCLOSURE                       R13 P9
      155 CAPTURE                          UPVAL U24
      156 CAPTURE                          UPVAL U25
      157 CALL                             R10 3 1
      158 GETUPVAL                         R11 0
      159 GETTABLEKS                       R11 R11 K0 ["Model"]
      161 GETTABLEKS                       R11 R11 K1 ["onIntent"]
      163 GETUPVAL                         R12 1
      164 GETUPVAL                         R13 2
      165 GETTABLEKS                       R13 R13 K12 ["Hide"]
      167 NEWCLOSURE                       R14 P10
      168 CAPTURE                          UPVAL U23
      169 CALL                             R11 3 1
      170 GETUPVAL                         R12 0
      171 GETTABLEKS                       R12 R12 K0 ["Model"]
      173 GETTABLEKS                       R12 R12 K1 ["onIntent"]
      175 GETUPVAL                         R13 1
      176 GETUPVAL                         R14 2
      177 GETTABLEKS                       R14 R14 K13 ["Open"]
      179 NEWCLOSURE                       R15 P11
      180 CAPTURE                          UPVAL U19
      181 CAPTURE                          UPVAL U26
      182 CAPTURE                          UPVAL U27
      183 CAPTURE                          UPVAL U23
      184 CALL                             R12 3 -1
      185 SETLIST                          R0 R1 -1 [1]
      187 NEWCLOSURE                       R1 P12
      188 CAPTURE                          VAL R0
      189 RETURN                           R1 1

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["Networking"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["useState"]
        7 LOADB                            R4 0
        8 CALL                             R3 1 2
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K2 ["useState"]
       12 LOADK                            R6 K3 [""]
       13 CALL                             R5 1 2
       14 GETUPVAL                         R7 0
       15 GETTABLEKS                       R7 R7 K2 ["useState"]
       17 LOADB                            R8 0
       18 CALL                             R7 1 2
       19 GETUPVAL                         R9 0
       20 GETTABLEKS                       R9 R9 K2 ["useState"]
       22 GETUPVAL                         R10 1
       23 GETTABLEKS                       R10 R10 K4 ["Constants"]
       25 GETTABLEKS                       R10 R10 K5 ["DEFAULT_SCENE_QUALITY"]
       27 CALL                             R9 1 2
       28 GETUPVAL                         R11 0
       29 GETTABLEKS                       R11 R11 K2 ["useState"]
       31 NEWTABLE                         R12 0 0
       33 CALL                             R11 1 2
       34 GETUPVAL                         R13 2
       35 CALL                             R13 0 1
       36 GETUPVAL                         R14 0
       37 GETTABLEKS                       R14 R14 K2 ["useState"]
       39 DUPCLOSURE                       R15 K6 [PROTO_1]
       40 CAPTURE                          UPVAL U3
       41 CALL                             R14 1 2
       42 GETUPVAL                         R16 0
       43 GETTABLEKS                       R16 R16 K2 ["useState"]
       45 DUPCLOSURE                       R17 K7 [PROTO_2]
       46 CALL                             R16 1 2
       47 GETUPVAL                         R18 0
       48 GETTABLEKS                       R18 R18 K2 ["useState"]
       50 DUPCLOSURE                       R19 K8 [PROTO_3]
       51 CALL                             R18 1 2
       52 GETUPVAL                         R20 0
       53 GETTABLEKS                       R20 R20 K9 ["useRef"]
       55 MOVE                             R21 R16
       56 CALL                             R20 1 1
       57 SETTABLEKS                       R16 R20 K10 ["current"]
       59 GETUPVAL                         R21 0
       60 GETTABLEKS                       R21 R21 K9 ["useRef"]
       62 MOVE                             R22 R18
       63 CALL                             R21 1 1
       64 SETTABLEKS                       R18 R21 K10 ["current"]
       66 GETUPVAL                         R22 0
       67 GETTABLEKS                       R22 R22 K9 ["useRef"]
       69 MOVE                             R23 R14
       70 CALL                             R22 1 1
       71 SETTABLEKS                       R14 R22 K10 ["current"]
       73 GETUPVAL                         R23 0
       74 GETTABLEKS                       R23 R23 K9 ["useRef"]
       76 MOVE                             R24 R13
       77 CALL                             R23 1 1
       78 SETTABLEKS                       R13 R23 K10 ["current"]
       80 GETUPVAL                         R24 0
       81 GETTABLEKS                       R24 R24 K11 ["useMemo"]
       83 GETUPVAL                         R25 4
       84 NEWTABLE                         R26 0 0
       86 CALL                             R24 2 1
       87 GETUPVAL                         R25 0
       88 GETTABLEKS                       R25 R25 K11 ["useMemo"]
       90 NEWCLOSURE                       R26 P3
       91 CAPTURE                          VAL R0
       92 CAPTURE                          UPVAL U5
       93 CAPTURE                          VAL R1
       94 NEWTABLE                         R27 0 2
       96 MOVE                             R28 R1
       97 GETTABLEKS                       R29 R0 K12 ["ReferenceImageService"]
       99 SETLIST                          R27 R28 2 [1]
      101 CALL                             R25 2 1
      102 GETUPVAL                         R26 6
      103 MOVE                             R27 R25
      104 MOVE                             R28 R24
      105 CALL                             R26 2 1
      106 GETUPVAL                         R27 0
      107 GETTABLEKS                       R27 R27 K9 ["useRef"]
      109 MOVE                             R28 R5
      110 CALL                             R27 1 1
      111 SETTABLEKS                       R5 R27 K10 ["current"]
      113 GETUPVAL                         R28 0
      114 GETTABLEKS                       R28 R28 K9 ["useRef"]
      116 MOVE                             R29 R7
      117 CALL                             R28 1 1
      118 SETTABLEKS                       R7 R28 K10 ["current"]
      120 GETUPVAL                         R29 0
      121 GETTABLEKS                       R29 R29 K9 ["useRef"]
      123 MOVE                             R30 R9
      124 CALL                             R29 1 1
      125 SETTABLEKS                       R9 R29 K10 ["current"]
      127 GETUPVAL                         R30 0
      128 GETTABLEKS                       R30 R30 K9 ["useRef"]
      130 MOVE                             R31 R11
      131 CALL                             R30 1 1
      132 GETUPVAL                         R31 0
      133 GETTABLEKS                       R31 R31 K9 ["useRef"]
      135 MOVE                             R32 R3
      136 CALL                             R31 1 1
      137 SETTABLEKS                       R3 R31 K10 ["current"]
      139 GETUPVAL                         R32 0
      140 GETTABLEKS                       R32 R32 K9 ["useRef"]
      142 MOVE                             R33 R26
      143 CALL                             R32 1 1
      144 SETTABLEKS                       R26 R32 K10 ["current"]
      146 GETUPVAL                         R33 0
      147 GETTABLEKS                       R33 R33 K13 ["useCallback"]
      149 NEWCLOSURE                       R34 P4
      150 CAPTURE                          VAL R30
      151 CAPTURE                          VAL R12
      152 NEWTABLE                         R35 0 0
      154 CALL                             R33 2 1
      155 GETUPVAL                         R34 0
      156 GETTABLEKS                       R34 R34 K13 ["useCallback"]
      158 NEWCLOSURE                       R35 P5
      159 CAPTURE                          VAL R33
      160 NEWTABLE                         R36 0 1
      162 MOVE                             R37 R33
      163 SETLIST                          R36 R37 1 [1]
      165 CALL                             R34 2 1
      166 GETUPVAL                         R35 0
      167 GETTABLEKS                       R35 R35 K13 ["useCallback"]
      169 NEWCLOSURE                       R36 P6
      170 CAPTURE                          VAL R27
      171 CAPTURE                          VAL R6
      172 CAPTURE                          VAL R32
      173 CAPTURE                          VAL R22
      174 CAPTURE                          UPVAL U3
      175 CAPTURE                          VAL R15
      176 CAPTURE                          VAL R17
      177 CAPTURE                          VAL R19
      178 CAPTURE                          VAL R20
      179 CAPTURE                          VAL R21
      180 NEWTABLE                         R37 0 0
      182 CALL                             R35 2 1
      183 GETUPVAL                         R36 0
      184 GETTABLEKS                       R36 R36 K13 ["useCallback"]
      186 NEWCLOSURE                       R37 P7
      187 CAPTURE                          VAL R27
      188 CAPTURE                          VAL R6
      189 CAPTURE                          VAL R28
      190 CAPTURE                          VAL R8
      191 CAPTURE                          VAL R29
      192 CAPTURE                          VAL R10
      193 CAPTURE                          VAL R32
      194 CAPTURE                          VAL R22
      195 CAPTURE                          UPVAL U3
      196 CAPTURE                          VAL R15
      197 CAPTURE                          VAL R20
      198 CAPTURE                          VAL R17
      199 NEWTABLE                         R38 0 0
      201 CALL                             R36 2 1
      202 GETUPVAL                         R37 0
      203 GETTABLEKS                       R37 R37 K14 ["useEffect"]
      205 NEWCLOSURE                       R38 P8
      206 CAPTURE                          VAL R2
      207 CAPTURE                          UPVAL U7
      208 CAPTURE                          VAL R23
      209 CAPTURE                          VAL R31
      210 CAPTURE                          VAL R22
      211 CAPTURE                          UPVAL U3
      212 CAPTURE                          VAL R17
      213 CAPTURE                          VAL R19
      214 CAPTURE                          VAL R20
      215 CAPTURE                          VAL R21
      216 NEWTABLE                         R39 0 1
      218 MOVE                             R40 R2
      219 SETLIST                          R39 R40 1 [1]
      221 CALL                             R37 2 0
      222 GETUPVAL                         R37 0
      223 GETTABLEKS                       R37 R37 K14 ["useEffect"]
      225 NEWCLOSURE                       R38 P9
      226 CAPTURE                          VAL R17
      227 CAPTURE                          VAL R19
      228 CAPTURE                          VAL R20
      229 CAPTURE                          VAL R21
      230 CAPTURE                          VAL R22
      231 CAPTURE                          UPVAL U3
      232 CAPTURE                          VAL R15
      233 NEWTABLE                         R39 0 1
      235 MOVE                             R40 R13
      236 SETLIST                          R39 R40 1 [1]
      238 CALL                             R37 2 0
      239 GETUPVAL                         R37 0
      240 GETTABLEKS                       R37 R37 K13 ["useCallback"]
      242 NEWCLOSURE                       R38 P10
      243 CAPTURE                          VAL R4
      244 CAPTURE                          VAL R35
      245 NEWTABLE                         R39 0 1
      247 MOVE                             R40 R35
      248 SETLIST                          R39 R40 1 [1]
      250 CALL                             R37 2 1
      251 GETUPVAL                         R38 0
      252 GETTABLEKS                       R38 R38 K14 ["useEffect"]
      254 NEWCLOSURE                       R39 P11
      255 CAPTURE                          UPVAL U8
      256 CAPTURE                          VAL R0
      257 CAPTURE                          VAL R31
      258 CAPTURE                          VAL R37
      259 CAPTURE                          VAL R4
      260 NEWTABLE                         R40 0 2
      262 GETUPVAL                         R42 8
      263 GETTABLEKS                       R42 R42 K15 ["getFFlagGen3dUseActionsDirectly"]
      265 CALL                             R42 0 1
      266 JUMPIFNOT                        R42 ; [+3]
      267 GETTABLEKS                       R41 R0 K16 ["ToggleActionTriggered"]
      269 JUMP                             ; [+2]
      270 GETTABLEKS                       R41 R0 K17 ["PluginLoaderContext"]
      272 MOVE                             R42 R37
      273 SETLIST                          R40 R41 2 [1]
      275 CALL                             R38 2 0
      276 GETUPVAL                         R38 0
      277 GETTABLEKS                       R38 R38 K14 ["useEffect"]
      279 NEWCLOSURE                       R39 P12
      280 CAPTURE                          VAL R2
      281 CAPTURE                          UPVAL U7
      282 CAPTURE                          VAL R30
      283 CAPTURE                          VAL R34
      284 CAPTURE                          VAL R32
      285 CAPTURE                          VAL R36
      286 CAPTURE                          VAL R4
      287 CAPTURE                          VAL R33
      288 NEWTABLE                         R40 0 4
      290 MOVE                             R41 R2
      291 MOVE                             R42 R33
      292 MOVE                             R43 R34
      293 MOVE                             R44 R36
      294 SETLIST                          R40 R41 4 [1]
      296 CALL                             R38 2 0
      297 GETUPVAL                         R38 0
      298 GETTABLEKS                       R38 R38 K14 ["useEffect"]
      300 NEWCLOSURE                       R39 P13
      301 CAPTURE                          VAL R30
      302 CAPTURE                          VAL R32
      303 NEWTABLE                         R40 0 0
      305 CALL                             R38 2 0
      306 GETUPVAL                         R38 0
      307 GETTABLEKS                       R38 R38 K14 ["useEffect"]
      309 NEWCLOSURE                       R39 P14
      310 CAPTURE                          VAL R3
      311 CAPTURE                          VAL R11
      312 CAPTURE                          UPVAL U9
      313 CAPTURE                          VAL R5
      314 CAPTURE                          VAL R7
      315 CAPTURE                          VAL R9
      316 CAPTURE                          VAL R26
      317 CAPTURE                          VAL R13
      318 CAPTURE                          VAL R14
      319 CAPTURE                          VAL R16
      320 CAPTURE                          VAL R18
      321 CAPTURE                          UPVAL U3
      322 CAPTURE                          VAL R1
      323 NEWTABLE                         R40 0 13
      325 MOVE                             R41 R1
      326 MOVE                             R42 R3
      327 MOVE                             R43 R11
      328 MOVE                             R44 R5
      329 MOVE                             R45 R7
      330 MOVE                             R46 R9
      331 GETTABLEKS                       R47 R26 K18 ["imageIds"]
      333 GETTABLEKS                       R48 R26 K19 ["loading"]
      335 GETTABLEKS                       R49 R26 K20 ["errorMessage"]
      337 MOVE                             R50 R13
      338 MOVE                             R51 R14
      339 MOVE                             R52 R16
      340 MOVE                             R53 R18
      341 SETLIST                          R40 R41 13 [1]
      343 CALL                             R38 2 0
      344 GETUPVAL                         R38 0
      345 GETTABLEKS                       R38 R38 K14 ["useEffect"]
      347 NEWCLOSURE                       R39 P15
      348 CAPTURE                          UPVAL U3
      349 CAPTURE                          VAL R1
      350 CAPTURE                          UPVAL U10
      351 CAPTURE                          VAL R32
      352 CAPTURE                          VAL R22
      353 CAPTURE                          VAL R27
      354 CAPTURE                          VAL R17
      355 CAPTURE                          VAL R19
      356 CAPTURE                          VAL R20
      357 CAPTURE                          VAL R21
      358 CAPTURE                          VAL R15
      359 CAPTURE                          VAL R2
      360 CAPTURE                          UPVAL U7
      361 CAPTURE                          VAL R23
      362 CAPTURE                          VAL R6
      363 CAPTURE                          VAL R28
      364 CAPTURE                          VAL R8
      365 CAPTURE                          VAL R29
      366 CAPTURE                          VAL R10
      367 CAPTURE                          VAL R30
      368 CAPTURE                          UPVAL U9
      369 CAPTURE                          UPVAL U11
      370 CAPTURE                          VAL R33
      371 CAPTURE                          VAL R4
      372 CAPTURE                          VAL R31
      373 CAPTURE                          VAL R37
      374 CAPTURE                          VAL R34
      375 CAPTURE                          VAL R36
      376 NEWTABLE                         R40 0 6
      378 MOVE                             R41 R1
      379 MOVE                             R42 R2
      380 MOVE                             R43 R37
      381 MOVE                             R44 R33
      382 MOVE                             R45 R34
      383 MOVE                             R46 R36
      384 SETLIST                          R40 R41 6 [1]
      386 CALL                             R38 2 0
      387 LOADNIL                          R38
      388 RETURN                           R38 1

PROTO_40:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Provider"]
        6 DUPTABLE                         R3 K3 [{"value"}]
        7 GETTABLEKS                       R4 R0 K4 ["Networking"]
        9 SETTABLEKS                       R4 R3 K2 ["value"]
       11 DUPTABLE                         R4 K6 [{"Inner"}]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K0 ["createElement"]
       15 GETUPVAL                         R6 2
       16 MOVE                             R7 R0
       17 CALL                             R5 2 1
       18 SETTABLEKS                       R5 R4 K5 ["Inner"]
       20 CALL                             R1 3 -1
       21 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Networking"]
       26 GETTABLEKS                       R4 R4 K14 ["Events"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K10 ["Packages"]
       33 GETTABLEKS                       R5 R5 K15 ["Gen3dCore"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K12 ["Src"]
       40 GETTABLEKS                       R6 R6 K16 ["Contexts"]
       42 GETTABLEKS                       R6 R6 K17 ["NetworkingContext"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K9 [require]
       47 GETTABLEKS                       R7 R1 K12 ["Src"]
       49 GETTABLEKS                       R7 R7 K18 ["Util"]
       51 GETTABLEKS                       R7 R7 K19 ["SceneGenViewModel"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K12 ["Src"]
       58 GETTABLEKS                       R8 R8 K18 ["Util"]
       60 GETTABLEKS                       R8 R8 K20 ["createLocalization"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K9 [require]
       65 GETTABLEKS                       R9 R1 K12 ["Src"]
       67 GETTABLEKS                       R9 R9 K21 ["Guest"]
       69 GETTABLEKS                       R9 R9 K22 ["createReferenceImageService"]
       71 CALL                             R8 1 1
       72 GETIMPORT                        R9 K9 [require]
       74 GETTABLEKS                       R10 R1 K12 ["Src"]
       76 GETTABLEKS                       R10 R10 K23 ["Hooks"]
       78 GETTABLEKS                       R10 R10 K24 ["useHostSessionId"]
       80 CALL                             R9 1 1
       81 GETIMPORT                        R10 K9 [require]
       83 GETTABLEKS                       R11 R1 K12 ["Src"]
       85 GETTABLEKS                       R11 R11 K23 ["Hooks"]
       87 GETTABLEKS                       R11 R11 K25 ["useSceneImages"]
       89 CALL                             R10 1 1
       90 GETIMPORT                        R11 K9 [require]
       92 GETTABLEKS                       R12 R1 K26 ["Bin"]
       94 GETTABLEKS                       R12 R12 K27 ["Common"]
       96 GETTABLEKS                       R12 R12 K28 ["defineLuaFlags"]
       98 CALL                             R11 1 1
       99 GETTABLEKS                       R12 R6 K29 ["Intents"]
      101 GETTABLEKS                       R13 R6 K30 ["MAX_RUNS"]
      103 DUPCLOSURE                       R14 K31 [PROTO_0]
      104 DUPCLOSURE                       R15 K32 [PROTO_39]
      105 CAPTURE                          VAL R2
      106 CAPTURE                          VAL R4
      107 CAPTURE                          VAL R9
      108 CAPTURE                          VAL R6
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R8
      111 CAPTURE                          VAL R10
      112 CAPTURE                          VAL R3
      113 CAPTURE                          VAL R11
      114 CAPTURE                          VAL R13
      115 CAPTURE                          VAL R12
      116 CAPTURE                          VAL R0
      117 DUPCLOSURE                       R16 K33 [PROTO_40]
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R5
      120 CAPTURE                          VAL R15
      121 RETURN                           R16 1
