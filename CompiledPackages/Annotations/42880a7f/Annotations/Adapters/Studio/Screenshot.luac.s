PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["discardAsync"]
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 RETURN                           R0 1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIF                           R1 ; [+12]
        7 GETIMPORT                        R3 K3 [warn]
        9 LOADK                            R4 K4 ["Could not remove an abandoned annotation screenshot: %*"]
       10 FASTCALL1                        TOSTRING R2 ; [+3]
       11 MOVE                             R7 R2
       12 GETIMPORT                        R6 K6 [tostring]
       14 CALL                             R6 1 1
       15 NAMECALL                         R4 R4 K7 ["format"]
       17 CALL                             R4 2 1
       18 CALL                             R3 1 0
       19 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 ADDK                             R0 R0 K0 [1]
        2 SETUPVAL                         R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R1 1
        5 JUMPIFNOTEQ                      R0 R1 ; [+14]
        7 GETUPVAL                         R0 2
        8 NAMECALL                         R0 R0 K1 ["Disconnect"]
       10 CALL                             R0 1 0
       11 GETIMPORT                        R0 K4 [task.cancel]
       13 GETUPVAL                         R1 3
       14 CALL                             R0 1 0
       15 GETIMPORT                        R0 K6 [task.spawn]
       17 GETUPVAL                         R1 4
       18 LOADB                            R2 1
       19 CALL                             R0 2 0
       20 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETIMPORT                        R0 K3 [task.spawn]
        6 GETUPVAL                         R1 1
        7 LOADB                            R2 0
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R3 K2 [coroutine.running]
        2 CALL                             R3 0 1
        3 LOADN                            R4 0
        4 LOADNIL                          R5
        5 LOADNIL                          R6
        6 NEWCLOSURE                       R9 P0
        7 CAPTURE                          REF R4
        8 CAPTURE                          VAL R1
        9 CAPTURE                          REF R5
       10 CAPTURE                          REF R6
       11 CAPTURE                          VAL R3
       12 NAMECALL                         R7 R0 K3 ["Connect"]
       14 CALL                             R7 2 1
       15 MOVE                             R5 R7
       16 GETIMPORT                        R7 K6 [task.delay]
       18 MOVE                             R8 R2
       19 NEWCLOSURE                       R9 P1
       20 CAPTURE                          REF R5
       21 CAPTURE                          VAL R3
       22 CALL                             R7 2 1
       23 MOVE                             R6 R7
       24 GETIMPORT                        R7 K8 [coroutine.yield]
       26 CALL                             R7 0 -1
       27 CLOSEUPVALS                      R4
       28 RETURN                           R7 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["DeleteCapture"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETIMPORT                        R3 K3 [Enum.ScreenshotCaptureResult.Success]
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 LOADK                            R2 K4 ["Screenshot capture failed: %*"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K5 ["Name"]
       11 NAMECALL                         R2 R2 K6 ["format"]
       13 CALL                             R2 2 1
       14 FASTCALL2                        ASSERT R1 R2 ; [+3]
       16 GETIMPORT                        R0 K8 [assert]
       18 CALL                             R0 2 0
       19 GETUPVAL                         R1 1
       20 FASTCALL2K                       ASSERT R1 K9 ; [+4]
       22 LOADK                            R2 K9 ["Screenshot capture did not return an image"]
       23 GETIMPORT                        R0 K8 [assert]
       25 CALL                             R0 2 0
       26 GETUPVAL                         R0 1
       27 GETTABLEKS                       R0 R0 K10 ["FilePathString"]
       29 JUMPIFNOTEQKS                    R0 K11 [""] ; [+2]
       31 LOADB                            R2 0 +1
       32 LOADB                            R2 1
       33 FASTCALL2K                       ASSERT R2 K12 ; [+4]
       35 LOADK                            R3 K12 ["Screenshot capture did not return a file path"]
       36 GETIMPORT                        R1 K8 [assert]
       38 CALL                             R1 2 0
       39 DUPTABLE                         R1 K15 [{"location", "discardAsync"}]
       40 SETTABLEKS                       R0 R1 K13 ["location"]
       42 NEWCLOSURE                       R2 P0
       43 CAPTURE                          UPVAL U2
       44 CAPTURE                          VAL R0
       45 SETTABLEKS                       R2 R1 K14 ["discardAsync"]
       47 RETURN                           R1 1

PROTO_7:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          UPVAL U0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R2 K1 [pcall]
        7 CALL                             R2 1 2
        8 JUMPIFNOT                        R2 ; [+27]
        9 GETUPVAL                         R4 1
       10 JUMPIF                           R4 ; [+3]
       11 GETUPVAL                         R4 2
       12 CALL                             R4 0 1
       13 JUMPIF                           R4 ; [+20]
       14 NEWCLOSURE                       R5 P1
       15 CAPTURE                          VAL R3
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R4 K1 [pcall]
       19 CALL                             R4 1 2
       20 JUMPIF                           R4 ; [+21]
       21 GETIMPORT                        R6 K3 [warn]
       23 LOADK                            R7 K4 ["Could not remove an abandoned annotation screenshot: %*"]
       24 FASTCALL1                        TOSTRING R5 ; [+3]
       25 MOVE                             R10 R5
       26 GETIMPORT                        R9 K6 [tostring]
       28 CALL                             R9 1 1
       29 NAMECALL                         R7 R7 K7 ["format"]
       31 CALL                             R7 2 1
       32 CALL                             R6 1 0
       33 JUMP                             ; [+8]
       34 SETUPVAL                         R3 3
       35 JUMP                             ; [+6]
       36 FASTCALL1                        TOSTRING R3 ; [+3]
       37 MOVE                             R5 R3
       38 GETIMPORT                        R4 K6 [tostring]
       40 CALL                             R4 1 1
       41 SETUPVAL                         R4 4
       42 LOADB                            R4 1
       43 SETUPVAL                         R4 5
       44 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R2 K1 [game]
        2 LOADK                            R4 K2 ["CaptureService"]
        3 NAMECALL                         R2 R2 K3 ["GetService"]
        5 CALL                             R2 2 1
        6 GETUPVAL                         R3 0
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K4 ["RenderStepped"]
       10 LOADN                            R5 2
       11 LOADN                            R6 2
       12 CALL                             R3 3 1
       13 JUMPIF                           R3 ; [+4]
       14 GETIMPORT                        R3 K6 [error]
       16 LOADK                            R4 K7 ["The view stopped rendering before the screenshot"]
       17 CALL                             R3 1 0
       18 MOVE                             R3 R0
       19 CALL                             R3 0 1
       20 JUMPIF                           R3 ; [+2]
       21 LOADNIL                          R3
       22 RETURN                           R3 1
       23 LOADB                            R3 0
       24 LOADB                            R4 0
       25 LOADNIL                          R5
       26 LOADNIL                          R6
       27 NEWCLOSURE                       R9 P0
       28 CAPTURE                          VAL R2
       29 CAPTURE                          REF R4
       30 CAPTURE                          VAL R0
       31 CAPTURE                          REF R5
       32 CAPTURE                          REF R6
       33 CAPTURE                          REF R3
       34 DUPTABLE                         R10 K9 [{"UICaptureMode"}]
       35 GETIMPORT                        R11 K12 [Enum.UICaptureMode.All]
       37 SETTABLEKS                       R11 R10 K8 ["UICaptureMode"]
       39 NAMECALL                         R7 R2 K13 ["TakeScreenshotCaptureAsync"]
       41 CALL                             R7 3 0
       42 GETIMPORT                        R8 K17 [os.clock]
       44 CALL                             R8 0 1
       45 ADDK                             R7 R8 K14 [15]
       46 JUMPIF                           R3 ; [+24]
       47 MOVE                             R8 R0
       48 CALL                             R8 0 1
       49 JUMPIF                           R8 ; [+4]
       50 LOADB                            R4 1
       51 LOADNIL                          R8
       52 CLOSEUPVALS                      R3
       53 RETURN                           R8 1
       54 GETIMPORT                        R8 K17 [os.clock]
       56 CALL                             R8 0 1
       57 JUMPIFNOTLE                      R7 R8 ; [+6]
       59 LOADB                            R4 1
       60 GETIMPORT                        R8 K6 [error]
       62 LOADK                            R9 K18 ["Screenshot capture timed out"]
       63 CALL                             R8 1 0
       64 GETUPVAL                         R8 1
       65 GETTABLEKS                       R8 R8 K19 ["Heartbeat"]
       67 NAMECALL                         R8 R8 K20 ["Wait"]
       69 CALL                             R8 1 0
       70 JUMPBACK                         ; [-25]
       71 JUMPIFNOT                        R6 ; [+4]
       72 GETIMPORT                        R8 K6 [error]
       74 MOVE                             R9 R6
       75 CALL                             R8 1 0
       76 MOVE                             R8 R0
       77 CALL                             R8 0 1
       78 JUMPIF                           R8 ; [+24]
       79 JUMPIFNOT                        R5 ; [+20]
       80 MOVE                             R8 R5
       81 NEWCLOSURE                       R10 P1
       82 CAPTURE                          VAL R8
       83 FASTPCALL                        pcall 1 ; [+2]
       84 GETIMPORT                        R9 K22 [pcall]
       86 CALL                             R9 1 2
       87 JUMPIF                           R9 ; [+12]
       88 GETIMPORT                        R11 K24 [warn]
       90 LOADK                            R12 K25 ["Could not remove an abandoned annotation screenshot: %*"]
       91 FASTCALL1                        TOSTRING R10 ; [+3]
       92 MOVE                             R15 R10
       93 GETIMPORT                        R14 K27 [tostring]
       95 CALL                             R14 1 1
       96 NAMECALL                         R12 R12 K28 ["format"]
       98 CALL                             R12 2 1
       99 CALL                             R11 1 0
      100 LOADNIL                          R8
      101 CLOSEUPVALS                      R3
      102 RETURN                           R8 1
      103 MOVE                             R8 R1
      104 CALL                             R8 0 0
      105 CLOSEUPVALS                      R3
      106 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_1]
        8 DUPCLOSURE                       R2 K5 [PROTO_4]
        9 DUPCLOSURE                       R3 K6 [PROTO_8]
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R0
       12 DUPTABLE                         R4 K10 [{"captureAsync", "discard", "waitForRenderedFramesAsync"}]
       13 SETTABLEKS                       R3 R4 K7 ["captureAsync"]
       15 SETTABLEKS                       R1 R4 K8 ["discard"]
       17 SETTABLEKS                       R2 R4 K9 ["waitForRenderedFramesAsync"]
       19 RETURN                           R4 1
