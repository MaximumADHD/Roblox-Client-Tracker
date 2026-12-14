PROTO_0:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_1:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+27]
        8 LOADB                            R1 0
        9 GETTABLEKS                       R2 R0 K3 ["isFromFormUI"]
       11 JUMPIFNOTEQKB                    R2 TRUE ; [+22]
       13 LOADB                            R1 0
       14 GETTABLEKS                       R2 R0 K4 ["generationMode"]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K5 ["GenerationModes"]
       19 GETTABLEKS                       R3 R3 K6 ["Upscale"]
       21 JUMPIFNOTEQ                      R2 R3 ; [+12]
       23 LOADB                            R1 0
       24 GETUPVAL                         R2 1
       25 JUMPIFEQKNIL                     R2 ; [+8]
       27 GETTABLEKS                       R2 R0 K7 ["inputAssetId"]
       29 GETUPVAL                         R3 1
       30 JUMPIFEQ                         R2 R3 ; [+2]
       32 LOADB                            R1 0 +1
       33 LOADB                            R1 1
       34 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["AnimationGen"]
       13 GETTABLEKS                       R2 R2 K8 ["AnimationGenTypes"]
       15 CALL                             R1 1 1
       16 LOADNIL                          R2
       17 NEWCLOSURE                       R3 P0
       18 CAPTURE                          REF R2
       19 NEWCLOSURE                       R4 P1
       20 CAPTURE                          REF R2
       21 NEWCLOSURE                       R5 P2
       22 CAPTURE                          VAL R1
       23 CAPTURE                          REF R2
       24 DUPTABLE                         R6 K12 [{"grantConsent", "revokeConsent", "hasConsentForCommit"}]
       25 SETTABLEKS                       R3 R6 K9 ["grantConsent"]
       27 SETTABLEKS                       R4 R6 K10 ["revokeConsent"]
       29 SETTABLEKS                       R5 R6 K11 ["hasConsentForCommit"]
       31 CLOSEUPVALS                      R2
       32 RETURN                           R6 1
