PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Error"]
        3 GETTABLEKS                       R1 R1 K1 ["is"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 JUMPIFNOT                        R1 ; [+7]
        8 GETTABLEKS                       R2 R0 K2 ["error"]
       10 FASTCALL1                        TOSTRING R2 ; [+2]
       11 GETIMPORT                        R1 K4 [tostring]
       13 CALL                             R1 1 1
       14 RETURN                           R1 1
       15 FASTCALL1                        TOSTRING R0 ; [+3]
       16 MOVE                             R2 R0
       17 GETIMPORT                        R1 K4 [tostring]
       19 CALL                             R1 1 1
       20 RETURN                           R1 1

PROTO_1:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        8 GETIMPORT                        R2 K4 [next]
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 JUMPIFEQKNIL                     R2 ; [+2]
       14 LOADB                            R1 0 +1
       15 LOADB                            R1 1
       16 RETURN                           R1 1

PROTO_2:
        0 JUMPIF                           R0 ; [+4]
        1 JUMPIF                           R1 ; [+3]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 RETURN                           R2 2
        5 JUMPIFNOT                        R0 ; [+1]
        6 JUMPIF                           R1 ; [+5]
        7 GETIMPORT                        R2 K1 [error]
        9 LOADK                            R3 K2 ["camera_position and look_at_position must be provided together"]
       10 LOADN                            R4 0
       11 CALL                             R2 2 0
       12 FASTCALL1                        TYPE R0 ; [+3]
       13 MOVE                             R3 R0
       14 GETIMPORT                        R2 K4 [type]
       16 CALL                             R2 1 1
       17 JUMPIFNOTEQKS                    R2 K5 ["table"] ; [+14]
       19 FASTCALL1                        TYPE R1 ; [+3]
       20 MOVE                             R3 R1
       21 GETIMPORT                        R2 K4 [type]
       23 CALL                             R2 1 1
       24 JUMPIFNOTEQKS                    R2 K5 ["table"] ; [+7]
       26 LENGTH                           R2 R0
       27 JUMPIFNOTEQKN                    R2 K6 [3] ; [+4]
       29 LENGTH                           R2 R1
       30 JUMPIFEQKN                       R2 K6 [3] ; [+6]
       32 GETIMPORT                        R2 K1 [error]
       34 LOADK                            R3 K7 ["camera_position and look_at_position must be 3-element arrays"]
       35 LOADN                            R4 0
       36 CALL                             R2 2 0
       37 LOADN                            R4 1
       38 LOADN                            R2 3
       39 LOADN                            R3 1
       40 FORNPREP                         R2
       41 GETTABLE                         R6 R0 R4
       42 FASTCALL1                        TYPE R6 ; [+2]
       43 GETIMPORT                        R5 K4 [type]
       45 CALL                             R5 1 1
       46 JUMPIFNOTEQKS                    R5 K8 ["number"] ; [+8]
       48 GETTABLE                         R6 R1 R4
       49 FASTCALL1                        TYPE R6 ; [+2]
       50 GETIMPORT                        R5 K4 [type]
       52 CALL                             R5 1 1
       53 JUMPIFEQKS                       R5 K8 ["number"] ; [+6]
       55 GETIMPORT                        R5 K1 [error]
       57 LOADK                            R6 K9 ["camera_position and look_at_position must be numbers"]
       58 LOADN                            R7 0
       59 CALL                             R5 2 0
       60 FORNLOOP                         R2
       61 GETTABLEN                        R3 R0 1
       62 GETTABLEN                        R4 R0 2
       63 GETTABLEN                        R5 R0 3
       64 FASTCALL                         VECTOR ; [+2]
       65 GETIMPORT                        R2 K12 [Vector3.new]
       67 CALL                             R2 3 1
       68 GETTABLEN                        R4 R1 1
       69 GETTABLEN                        R5 R1 2
       70 GETTABLEN                        R6 R1 3
       71 FASTCALL                         VECTOR ; [+2]
       72 GETIMPORT                        R3 K12 [Vector3.new]
       74 CALL                             R3 3 1
       75 RETURN                           R2 2

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["camera_position"]
        3 GETTABLEKS                       R3 R0 K1 ["look_at_position"]
        5 CALL                             R1 2 2
        6 JUMPIFNOT                        R1 ; [+1]
        7 JUMPIF                           R2 ; [+1]
        8 RETURN                           R0 0
        9 GETIMPORT                        R3 K3 [workspace]
       11 LOADK                            R5 K4 ["Camera"]
       12 NAMECALL                         R3 R3 K5 ["FindFirstChild"]
       14 CALL                             R3 2 1
       15 SETUPVAL                         R3 1
       16 GETUPVAL                         R3 1
       17 JUMPIF                           R3 ; [+5]
       18 GETIMPORT                        R3 K7 [error]
       20 LOADK                            R4 K8 ["Workspace.Camera not found"]
       21 LOADN                            R5 0
       22 CALL                             R3 2 0
       23 GETUPVAL                         R3 1
       24 GETTABLEKS                       R3 R3 K9 ["CameraType"]
       26 SETUPVAL                         R3 2
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K10 ["CFrame"]
       30 SETUPVAL                         R3 3
       31 GETUPVAL                         R3 1
       32 GETIMPORT                        R4 K13 [Enum.CameraType.Scriptable]
       34 SETTABLEKS                       R4 R3 K9 ["CameraType"]
       36 GETUPVAL                         R3 1
       37 GETIMPORT                        R4 K15 [CFrame.lookAt]
       39 MOVE                             R5 R1
       40 MOVE                             R6 R2
       41 CALL                             R4 2 1
       42 SETTABLEKS                       R4 R3 K10 ["CFrame"]
       44 GETIMPORT                        R3 K18 [task.wait]
       46 CALL                             R3 0 0
       47 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K0 ["CameraType"]
        7 GETUPVAL                         R0 0
        8 GETUPVAL                         R1 2
        9 SETTABLEKS                       R1 R0 K1 ["CFrame"]
       11 LOADNIL                          R0
       12 SETUPVAL                         R0 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["tools"]
        3 GETTABLEKS                       R1 R1 K1 ["screenCapture"]
        5 GETTABLEKS                       R1 R1 K2 ["getImageDataBase64Async"]
        7 MOVE                             R2 R0
        8 DUPTABLE                         R3 K5 [{"maxSize", "format"}]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K6 ["getScreenCaptureSize"]
       12 CALL                             R4 0 1
       13 SETTABLEKS                       R4 R3 K3 ["maxSize"]
       15 GETUPVAL                         R4 2
       16 SETTABLEKS                       R4 R3 K4 ["format"]
       18 CALL                             R1 2 1
       19 GETUPVAL                         R2 3
       20 MOVE                             R3 R1
       21 CALL                             R2 1 0
       22 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["tools"]
        3 GETTABLEKS                       R1 R1 K1 ["screenCapture"]
        5 GETTABLEKS                       R1 R1 K2 ["captureScreenshot"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_7:
        0 LOADNIL                          R1
        1 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagScreenCaptureCamera"]
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETUPVAL                         R1 1
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["new"]
       10 NEWCLOSURE                       R2 P0
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CALL                             R1 1 1
       15 DUPCLOSURE                       R3 K2 [PROTO_7]
       16 NAMECALL                         R1 R1 K3 ["catch"]
       18 CALL                             R1 2 1
       19 NAMECALL                         R1 R1 K4 ["await"]
       21 CALL                             R1 1 2
       22 GETUPVAL                         R3 0
       23 GETTABLEKS                       R3 R3 K0 ["FFlagScreenCaptureCamera"]
       25 JUMPIFNOT                        R3 ; [+13]
       26 GETUPVAL                         R3 6
       27 JUMPIF                           R3 ; [+1]
       28 JUMP                             ; [+10]
       29 GETUPVAL                         R3 6
       30 GETUPVAL                         R4 7
       31 SETTABLEKS                       R4 R3 K5 ["CameraType"]
       33 GETUPVAL                         R3 6
       34 GETUPVAL                         R4 8
       35 SETTABLEKS                       R4 R3 K6 ["CFrame"]
       37 LOADNIL                          R3
       38 SETUPVAL                         R3 6
       39 JUMPIF                           R1 ; [+10]
       40 GETIMPORT                        R3 K8 [error]
       42 LOADK                            R5 K9 ["Screen capture failed: "]
       43 FASTCALL1                        TOSTRING R2 ; [+3]
       44 MOVE                             R7 R2
       45 GETIMPORT                        R6 K11 [tostring]
       47 CALL                             R6 1 1
       48 CONCAT                           R4 R5 R6
       49 CALL                             R3 1 0
       50 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CameraType"]
        3 GETIMPORT                        R2 K3 [Enum.CameraType.Scriptable]
        5 JUMPIFEQ                         R1 R2 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K4 ["CFrame"]
       12 GETUPVAL                         R3 1
       13 JUMPIFEQ                         R2 R3 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 JUMPIFNOT                        R0 ; [+4]
       18 GETUPVAL                         R2 0
       19 GETUPVAL                         R3 2
       20 SETTABLEKS                       R3 R2 K0 ["CameraType"]
       22 JUMPIFNOT                        R1 ; [+8]
       23 GETUPVAL                         R2 0
       24 GETUPVAL                         R3 3
       25 SETTABLEKS                       R3 R2 K4 ["CFrame"]
       27 GETUPVAL                         R2 0
       28 GETUPVAL                         R3 4
       29 SETTABLEKS                       R3 R2 K5 ["Focus"]
       31 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R4 R0 K0 ["camera_position"]
        3 LOADB                            R3 0
        4 FASTCALL1                        TYPE R4 ; [+3]
        5 MOVE                             R6 R4
        6 GETIMPORT                        R5 K2 [type]
        8 CALL                             R5 1 1
        9 JUMPIFNOTEQKS                    R5 K3 ["table"] ; [+9]
       11 GETIMPORT                        R5 K5 [next]
       13 MOVE                             R6 R4
       14 CALL                             R5 1 1
       15 JUMPIFEQKNIL                     R5 ; [+2]
       17 LOADB                            R3 0 +1
       18 LOADB                            R3 1
       19 JUMPIFNOT                        R3 ; [+2]
       20 LOADNIL                          R2
       21 JUMP                             ; [+2]
       22 GETTABLEKS                       R2 R0 K0 ["camera_position"]
       24 GETTABLEKS                       R5 R0 K6 ["look_at_position"]
       26 LOADB                            R4 0
       27 FASTCALL1                        TYPE R5 ; [+3]
       28 MOVE                             R7 R5
       29 GETIMPORT                        R6 K2 [type]
       31 CALL                             R6 1 1
       32 JUMPIFNOTEQKS                    R6 K3 ["table"] ; [+9]
       34 GETIMPORT                        R6 K5 [next]
       36 MOVE                             R7 R5
       37 CALL                             R6 1 1
       38 JUMPIFEQKNIL                     R6 ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 JUMPIFNOT                        R4 ; [+2]
       43 LOADNIL                          R3
       44 JUMP                             ; [+2]
       45 GETTABLEKS                       R3 R0 K6 ["look_at_position"]
       47 CALL                             R1 2 2
       48 JUMPIFNOT                        R1 ; [+1]
       49 JUMPIF                           R2 ; [+2]
       50 LOADNIL                          R3
       51 RETURN                           R3 1
       52 SUB                              R3 R2 R1
       53 GETTABLEKS                       R3 R3 K7 ["Magnitude"]
       55 JUMPIFNOTEQKN                    R3 K8 [0] ; [+6]
       57 GETIMPORT                        R3 K10 [error]
       59 LOADK                            R4 K11 ["camera_position and look_at_position must be different points"]
       60 LOADN                            R5 0
       61 CALL                             R3 2 0
       62 GETIMPORT                        R3 K13 [workspace]
       64 LOADK                            R5 K14 ["Camera"]
       65 NAMECALL                         R3 R3 K15 ["FindFirstChild"]
       67 CALL                             R3 2 1
       68 JUMPIF                           R3 ; [+5]
       69 GETIMPORT                        R4 K10 [error]
       71 LOADK                            R5 K16 ["Workspace.Camera not found"]
       72 LOADN                            R6 0
       73 CALL                             R4 2 0
       74 GETTABLEKS                       R4 R3 K17 ["CameraType"]
       76 GETTABLEKS                       R5 R3 K18 ["CFrame"]
       78 GETTABLEKS                       R6 R3 K19 ["Focus"]
       80 GETIMPORT                        R7 K22 [Enum.CameraType.Scriptable]
       82 SETTABLEKS                       R7 R3 K17 ["CameraType"]
       84 GETIMPORT                        R7 K24 [CFrame.lookAt]
       86 MOVE                             R8 R1
       87 MOVE                             R9 R2
       88 CALL                             R7 2 1
       89 SETTABLEKS                       R7 R3 K18 ["CFrame"]
       91 GETTABLEKS                       R7 R3 K18 ["CFrame"]
       93 GETIMPORT                        R8 K27 [task.wait]
       95 CALL                             R8 0 0
       96 NEWCLOSURE                       R8 P0
       97 CAPTURE                          VAL R3
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R4
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R6
      102 RETURN                           R8 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FIntAssistantScreenCaptureTimeoutMs"]
        3 GETIMPORT                        R2 K3 [os.clock]
        5 CALL                             R2 0 1
        6 DIVK                             R3 R0 K4 [1000]
        7 ADD                              R1 R2 R3
        8 GETUPVAL                         R2 1
        9 JUMPIFNOT                        R2 ; [+18]
       10 GETIMPORT                        R2 K3 [os.clock]
       12 CALL                             R2 0 1
       13 JUMPIFNOTLE                      R1 R2 ; [+10]
       15 GETIMPORT                        R2 K6 [error]
       17 LOADK                            R3 K7 ["Screen capture failed: another screen_capture was still in progress after %* ms"]
       18 MOVE                             R5 R0
       19 NAMECALL                         R3 R3 K8 ["format"]
       21 CALL                             R3 2 1
       22 LOADN                            R4 0
       23 CALL                             R2 2 0
       24 GETIMPORT                        R2 K11 [task.wait]
       26 CALL                             R2 0 0
       27 JUMPBACK                         ; [-20]
       28 LOADB                            R2 1
       29 SETUPVAL                         R2 1
       30 RETURN                           R0 0

PROTO_12:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_13:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["tools"]
        6 GETTABLEKS                       R2 R2 K1 ["screenCapture"]
        8 GETTABLEKS                       R2 R2 K2 ["getImageDataBase64Async"]
       10 MOVE                             R3 R0
       11 DUPTABLE                         R4 K5 [{"maxSize", "format"}]
       12 GETUPVAL                         R5 2
       13 GETTABLEKS                       R5 R5 K6 ["getScreenCaptureSize"]
       15 CALL                             R5 0 1
       16 SETTABLEKS                       R5 R4 K3 ["maxSize"]
       18 GETUPVAL                         R5 3
       19 SETTABLEKS                       R5 R4 K4 ["format"]
       21 FASTPCALL                        pcall 3 ; [+2]
       22 GETIMPORT                        R1 K8 [pcall]
       24 CALL                             R1 3 2
       25 JUMPIFNOT                        R1 ; [+4]
       26 GETUPVAL                         R3 4
       27 MOVE                             R4 R2
       28 CALL                             R3 1 0
       29 RETURN                           R0 0
       30 GETUPVAL                         R3 5
       31 MOVE                             R4 R2
       32 CALL                             R3 1 0
       33 RETURN                           R0 0

PROTO_15:
        0 LOADB                            R3 0
        1 MOVE                             R4 R2
        2 NEWCLOSURE                       R5 P0
        3 CAPTURE                          REF R3
        4 CALL                             R4 1 0
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["tools"]
        8 GETTABLEKS                       R4 R4 K1 ["screenCapture"]
       10 GETTABLEKS                       R4 R4 K2 ["captureScreenshot"]
       12 NEWCLOSURE                       R5 P1
       13 CAPTURE                          REF R3
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U2
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R1
       19 CALL                             R4 1 0
       20 CLOSEUPVALS                      R3
       21 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FIntAssistantScreenCaptureTimeoutMs"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["new"]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CALL                             R1 1 1
       11 DIVK                             R3 R0 K2 [1000]
       12 LOADK                            R4 K3 ["the screenshot did not complete within %* ms. The Studio viewport may not be rendering (for example when the window is minimized or hidden), or another screenshot request outside screen_capture may have replaced this one"]
       13 MOVE                             R6 R0
       14 NAMECALL                         R4 R4 K4 ["format"]
       16 CALL                             R4 2 1
       17 NAMECALL                         R1 R1 K5 ["timeout"]
       19 CALL                             R1 3 1
       20 NAMECALL                         R1 R1 K6 ["await"]
       22 CALL                             R1 1 2
       23 JUMPIF                           R1 ; [+28]
       24 GETIMPORT                        R3 K8 [error]
       26 LOADK                            R4 K9 ["Screen capture failed: %*"]
       27 GETUPVAL                         R7 1
       28 GETTABLEKS                       R7 R7 K10 ["Error"]
       30 GETTABLEKS                       R7 R7 K11 ["is"]
       32 MOVE                             R8 R2
       33 CALL                             R7 1 1
       34 JUMPIFNOT                        R7 ; [+7]
       35 GETTABLEKS                       R7 R2 K7 ["error"]
       37 FASTCALL1                        TOSTRING R7 ; [+2]
       38 GETIMPORT                        R6 K13 [tostring]
       40 CALL                             R6 1 1
       41 JUMP                             ; [+5]
       42 FASTCALL1                        TOSTRING R2 ; [+3]
       43 MOVE                             R7 R2
       44 GETIMPORT                        R6 K13 [tostring]
       46 CALL                             R6 1 1
       47 NAMECALL                         R4 R4 K4 ["format"]
       49 CALL                             R4 2 1
       50 LOADN                            R5 0
       51 CALL                             R3 2 0
       52 FASTCALL1                        TYPE R2 ; [+3]
       53 MOVE                             R4 R2
       54 GETIMPORT                        R3 K15 [type]
       56 CALL                             R3 1 1
       57 JUMPIFNOTEQKS                    R3 K16 ["string"] ; [+3]
       59 JUMPIFNOTEQKS                    R2 K17 [""] ; [+6]
       61 GETIMPORT                        R3 K8 [error]
       63 LOADK                            R4 K18 ["Screen capture failed: the screenshot produced an empty image"]
       64 LOADN                            R5 0
       65 CALL                             R3 2 0
       66 RETURN                           R2 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagScreenCaptureCamera"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 CALL                             R0 1 1
        7 JUMP                             ; [+1]
        8 LOADNIL                          R0
        9 GETUPVAL                         R2 3
       10 FASTPCALL                        pcall 1 ; [+2]
       11 GETIMPORT                        R1 K2 [pcall]
       13 CALL                             R1 1 2
       14 JUMPIFNOT                        R0 ; [+2]
       15 MOVE                             R3 R0
       16 CALL                             R3 0 0
       17 JUMPIF                           R1 ; [+5]
       18 GETIMPORT                        R3 K4 [error]
       20 MOVE                             R4 R2
       21 LOADN                            R5 0
       22 CALL                             R3 2 0
       23 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getDataModelType"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K1 ["Types"]
        7 GETTABLEKS                       R2 R2 K2 ["Server"]
        9 JUMPIFNOTEQ                      R1 R2 ; [+13]
       11 GETIMPORT                        R1 K4 [error]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K5 ["isRunMode"]
       16 CALL                             R3 0 1
       17 JUMPIFNOT                        R3 ; [+2]
       18 LOADK                            R2 K6 ["screen_capture cannot capture during Run mode: Run mode has only a Server view and Studio only captures client views. Use Play mode to capture the running game, or stop the run and capture in Edit mode."]
       19 JUMP                             ; [+1]
       20 LOADK                            R2 K7 ["screen_capture cannot capture the Server view: Studio only captures client views. Switch the viewport to the Client view and call screen_capture again."]
       21 LOADN                            R3 0
       22 CALL                             R1 2 0
       23 GETUPVAL                         R1 1
       24 CALL                             R1 0 0
       25 NEWCLOSURE                       R2 P0
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          VAL R0
       29 CAPTURE                          UPVAL U4
       30 FASTPCALL                        pcall 1 ; [+2]
       31 GETIMPORT                        R1 K9 [pcall]
       33 CALL                             R1 1 2
       34 LOADB                            R3 0
       35 SETUPVAL                         R3 5
       36 JUMPIF                           R1 ; [+5]
       37 GETIMPORT                        R3 K4 [error]
       39 MOVE                             R4 R2
       40 LOADN                            R5 0
       41 CALL                             R3 2 0
       42 RETURN                           R2 1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantScreenCaptureFailFast"]
        3 JUMPIFNOT                        R2 ; [+4]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 RETURN                           R2 1
        8 GETUPVAL                         R2 2
        9 MOVE                             R3 R1
       10 CALL                             R2 1 1
       11 RETURN                           R2 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_21:
        0 LOADK                            R2 K0 ["image/%*"]
        1 GETUPVAL                         R4 0
        2 NAMECALL                         R2 R2 K1 ["format"]
        4 CALL                             R2 2 1
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K2 ["FFlagAssistantScreenCaptureTargetDataModel"]
        8 JUMPIF                           R3 ; [+19]
        9 GETUPVAL                         R3 2
       10 GETUPVAL                         R5 3
       11 GETTABLEKS                       R5 R5 K3 ["FOCUSED"]
       13 MOVE                             R6 R0
       14 NAMECALL                         R3 R3 K4 ["InvokeAsync"]
       16 CALL                             R3 3 1
       17 GETUPVAL                         R4 4
       18 CALL                             R4 0 1
       19 MOVE                             R6 R3
       20 MOVE                             R7 R2
       21 NAMECALL                         R4 R4 K5 ["addImage"]
       23 CALL                             R4 3 1
       24 NAMECALL                         R4 R4 K6 ["build"]
       26 CALL                             R4 1 -1
       27 RETURN                           R4 -1
       28 MOVE                             R3 R1
       29 JUMPIFNOT                        R3 ; [+2]
       30 GETTABLEKS                       R3 R1 K7 ["targetDataModel"]
       32 JUMPIF                           R3 ; [+5]
       33 GETIMPORT                        R4 K9 [error]
       35 LOADK                            R5 K10 ["datamodel_type is required"]
       36 LOADN                            R6 0
       37 CALL                             R4 2 0
       38 GETUPVAL                         R4 5
       39 GETTABLEKS                       R4 R4 K11 ["getFocusedDataModelType"]
       41 CALL                             R4 0 1
       42 JUMPIFEQ                         R3 R4 ; [+64]
       44 GETUPVAL                         R5 6
       45 GETTABLEKS                       R5 R5 K12 ["Types"]
       47 GETTABLEKS                       R5 R5 K13 ["Server"]
       49 JUMPIFNOTEQ                      R4 R5 ; [+15]
       51 GETUPVAL                         R5 1
       52 GETTABLEKS                       R5 R5 K14 ["FFlagAssistantScreenCaptureFailFast"]
       54 JUMPIFNOT                        R5 ; [+10]
       55 GETUPVAL                         R5 2
       56 GETUPVAL                         R7 7
       57 GETTABLEKS                       R7 R7 K15 ["fromDataModelType"]
       59 MOVE                             R8 R4
       60 CALL                             R7 1 1
       61 MOVE                             R8 R0
       62 NAMECALL                         R5 R5 K4 ["InvokeAsync"]
       64 CALL                             R5 3 0
       65 LOADB                            R5 1
       66 GETUPVAL                         R6 6
       67 GETTABLEKS                       R6 R6 K12 ["Types"]
       69 GETTABLEKS                       R6 R6 K16 ["Edit"]
       71 JUMPIFEQ                         R4 R6 ; [+10]
       73 GETUPVAL                         R6 6
       74 GETTABLEKS                       R6 R6 K12 ["Types"]
       76 GETTABLEKS                       R6 R6 K17 ["Client"]
       78 JUMPIFEQ                         R4 R6 ; [+2]
       80 LOADB                            R5 0 +1
       81 LOADB                            R5 1
       82 JUMPIFNOT                        R5 ; [+7]
       83 LOADK                            R6 K18 ["Capture %* instead, or ask the user to switch Studio to the %* view."]
       84 MOVE                             R8 R4
       85 MOVE                             R9 R3
       86 NAMECALL                         R6 R6 K1 ["format"]
       88 CALL                             R6 3 1
       89 JUMP                             ; [+5]
       90 LOADK                            R6 K19 ["Ask the user to switch Studio to the %* view."]
       91 MOVE                             R8 R3
       92 NAMECALL                         R6 R6 K1 ["format"]
       94 CALL                             R6 2 1
       95 GETIMPORT                        R7 K9 [error]
       97 LOADK                            R9 K20 ["Cannot capture the %* view: Studio is showing the %* view. "]
       98 MOVE                             R11 R3
       99 MOVE                             R12 R4
      100 NAMECALL                         R9 R9 K1 ["format"]
      102 CALL                             R9 3 1
      103 MOVE                             R10 R6
      104 CONCAT                           R8 R9 R10
      105 LOADN                            R9 0
      106 CALL                             R7 2 0
      107 GETUPVAL                         R5 2
      108 GETUPVAL                         R7 7
      109 GETTABLEKS                       R7 R7 K15 ["fromDataModelType"]
      111 MOVE                             R8 R3
      112 CALL                             R7 1 1
      113 MOVE                             R8 R0
      114 NAMECALL                         R5 R5 K4 ["InvokeAsync"]
      116 CALL                             R5 3 1
      117 GETUPVAL                         R6 4
      118 CALL                             R6 0 1
      119 LOADK                            R8 K21 ["Captured the %* view."]
      120 MOVE                             R10 R3
      121 NAMECALL                         R8 R8 K1 ["format"]
      123 CALL                             R8 2 1
      124 NAMECALL                         R6 R6 K22 ["addText"]
      126 CALL                             R6 2 1
      127 MOVE                             R8 R5
      128 MOVE                             R9 R2
      129 NAMECALL                         R6 R6 K5 ["addImage"]
      131 CALL                             R6 3 1
      132 NAMECALL                         R6 R6 K6 ["build"]
      134 CALL                             R6 1 -1
      135 RETURN                           R6 -1

PROTO_22:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETTABLEKS                       R2 R0 K1 ["net"]
        4 GETTABLEKS                       R3 R0 K2 ["destroying"]
        6 LOADK                            R4 K3 ["png"]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K4 ["FStringScreenCaptureFormat"]
       10 JUMPIFEQKS                       R5 K5 [""] ; [+4]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R4 R5 K4 ["FStringScreenCaptureFormat"]
       15 LOADNIL                          R5
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 DUPCLOSURE                       R8 K6 [PROTO_2]
       19 NEWCLOSURE                       R9 P1
       20 CAPTURE                          VAL R8
       21 CAPTURE                          REF R7
       22 CAPTURE                          REF R6
       23 CAPTURE                          REF R5
       24 NEWCLOSURE                       R10 P2
       25 CAPTURE                          REF R7
       26 CAPTURE                          REF R6
       27 CAPTURE                          REF R5
       28 NEWCLOSURE                       R11 P3
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          VAL R9
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          REF R4
       35 CAPTURE                          REF R7
       36 CAPTURE                          REF R6
       37 CAPTURE                          REF R5
       38 DUPCLOSURE                       R12 K7 [PROTO_10]
       39 CAPTURE                          VAL R8
       40 LOADB                            R13 0
       41 NEWCLOSURE                       R14 P5
       42 CAPTURE                          UPVAL U0
       43 CAPTURE                          REF R13
       44 NEWCLOSURE                       R15 P6
       45 CAPTURE                          REF R13
       46 NEWCLOSURE                       R16 P7
       47 CAPTURE                          UPVAL U0
       48 CAPTURE                          UPVAL U1
       49 CAPTURE                          VAL R1
       50 CAPTURE                          UPVAL U2
       51 CAPTURE                          REF R4
       52 NEWCLOSURE                       R17 P8
       53 CAPTURE                          UPVAL U3
       54 CAPTURE                          VAL R14
       55 CAPTURE                          UPVAL U0
       56 CAPTURE                          VAL R12
       57 CAPTURE                          VAL R16
       58 CAPTURE                          REF R13
       59 GETUPVAL                         R18 4
       60 GETTABLEKS                       R18 R18 K8 ["invoke"]
       62 MOVE                             R19 R2
       63 LOADK                            R20 K9 ["ScreenCaptureTool.CaptureScreen"]
       64 CALL                             R18 2 1
       65 GETUPVAL                         R19 5
       66 GETTABLEKS                       R19 R19 K10 ["new"]
       68 CALL                             R19 0 1
       69 NAMECALL                         R20 R2 K11 ["GetIdentity"]
       71 CALL                             R20 1 1
       72 GETUPVAL                         R21 6
       73 GETTABLEKS                       R21 R21 K12 ["Identity"]
       75 GETTABLEKS                       R21 R21 K13 ["Standalone"]
       77 JUMPIFEQ                         R20 R21 ; [+11]
       79 NEWCLOSURE                       R24 P9
       80 CAPTURE                          UPVAL U0
       81 CAPTURE                          VAL R17
       82 CAPTURE                          VAL R11
       83 NAMECALL                         R22 R18 K14 ["Connect"]
       85 CALL                             R22 2 -1
       86 NAMECALL                         R20 R19 K15 ["Add"]
       88 CALL                             R20 -1 0
       89 NEWCLOSURE                       R22 P10
       90 CAPTURE                          VAL R19
       91 NAMECALL                         R20 R3 K16 ["Once"]
       93 CALL                             R20 2 0
       94 NEWCLOSURE                       R20 P11
       95 CAPTURE                          REF R4
       96 CAPTURE                          UPVAL U0
       97 CAPTURE                          VAL R18
       98 CAPTURE                          UPVAL U6
       99 CAPTURE                          UPVAL U7
      100 CAPTURE                          VAL R1
      101 CAPTURE                          UPVAL U3
      102 CAPTURE                          UPVAL U8
      103 GETUPVAL                         R22 0
      104 GETTABLEKS                       R22 R22 K17 ["FFlagAssistantVideoCaptureTool"]
      106 JUMPIFNOT                        R22 ; [+2]
      107 LOADK                            R21 K18 [" Default to this tool for visual verification. For changes over time, prefer taking a few screenshots at key moments. Use video_capture only if the issue can't be seen in still frames (e.g. animation smoothness, stutter, or flicker) or the user asks for a recording."]
      108 JUMP                             ; [+1]
      109 LOADK                            R21 K5 [""]
      110 GETUPVAL                         R23 0
      111 GETTABLEKS                       R23 R23 K19 ["FFlagAssistantScreenCaptureTargetDataModel"]
      113 JUMPIFNOT                        R23 ; [+2]
      114 LOADK                            R22 K20 ["Capture the Studio viewport of the target DataModel, return the image data."]
      115 JUMP                             ; [+1]
      116 LOADK                            R22 K21 ["Capture current edit-time screen, return the image data."]
      117 GETUPVAL                         R24 0
      118 GETTABLEKS                       R24 R24 K19 ["FFlagAssistantScreenCaptureTargetDataModel"]
      120 JUMPIFNOT                        R24 ; [+2]
      121 LOADK                            R23 K22 [" datamodel_type picks the view: Edit for the edit-time viewport, Client for what the player sees in a running playtest. Only the view Studio is currently showing can be captured."]
      122 JUMP                             ; [+1]
      123 LOADK                            R23 K5 [""]
      124 LOADNIL                          R24
      125 GETUPVAL                         R25 0
      126 GETTABLEKS                       R25 R25 K23 ["FFlagScreenCaptureCamera"]
      128 JUMPIFNOT                        R25 ; [+56]
      129 GETUPVAL                         R25 9
      130 GETTABLEKS                       R25 R25 K24 ["define"]
      132 CALL                             R25 0 1
      133 GETUPVAL                         R27 10
      134 GETTABLEKS                       R27 R27 K25 ["ScreenCapture"]
      136 NAMECALL                         R25 R25 K26 ["setName"]
      138 CALL                             R25 2 1
      139 MOVE                             R28 R22
      140 LOADK                            R29 K27 [" If camera_position and look_at_position are provided, the camera will be temporarily set to the camera_position and look at the look_at_position."]
      141 MOVE                             R30 R23
      142 MOVE                             R31 R21
      143 CONCAT                           R27 R28 R31
      144 NAMECALL                         R25 R25 K28 ["setDescription"]
      146 CALL                             R25 2 1
      147 LOADK                            R27 K29 ["capture_id"]
      148 DUPTABLE                         R28 K34 [{["type"] = "string", ["description"] = "Capture identifier such as 'ScreenCapture_1', 'ScreenCapture_2', etc."}]
      149 NAMECALL                         R25 R25 K35 ["addArgument"]
      151 CALL                             R25 3 1
      152 LOADK                            R27 K36 ["camera_position"]
      153 DUPTABLE                         R28 K40 [{["type"] = "array", ["description"] = "The position of the camera to capture the screen from.", ["items"]}]
      154 DUPTABLE                         R29 K43 [{["type"] = "number", ["description"] = "The x, y, z coordinate of the camera position."}]
      155 SETTABLEKS                       R29 R28 K39 ["items"]
      157 NAMECALL                         R25 R25 K44 ["addOptionalArgument"]
      159 CALL                             R25 3 1
      160 LOADK                            R27 K45 ["look_at_position"]
      161 DUPTABLE                         R28 K47 [{["type"] = "array", ["description"] = "The position to look at.", ["items"]}]
      162 DUPTABLE                         R29 K49 [{["type"] = "number", ["description"] = "The x, y, z coordinate of the look at position."}]
      163 SETTABLEKS                       R29 R28 K39 ["items"]
      165 NAMECALL                         R25 R25 K44 ["addOptionalArgument"]
      167 CALL                             R25 3 1
      168 LOADK                            R27 K50 ["Screen Capture"]
      169 NAMECALL                         R25 R25 K51 ["setTitle"]
      171 CALL                             R25 2 1
      172 DUPTABLE                         R27 K59 [{["title"] = "Screen Capture", ["readOnlyHint"] = True, ["destructiveHint"] = False, ["idempotentHint"] = True, ["openWorldHint"] = False}]
      173 NAMECALL                         R25 R25 K60 ["setAnnotations"]
      175 CALL                             R25 2 1
      176 MOVE                             R27 R20
      177 NAMECALL                         R25 R25 K61 ["setHandler"]
      179 CALL                             R25 2 1
      180 NAMECALL                         R25 R25 K62 ["build"]
      182 CALL                             R25 1 1
      183 MOVE                             R24 R25
      184 JUMP                             ; [+38]
      185 GETUPVAL                         R25 9
      186 GETTABLEKS                       R25 R25 K24 ["define"]
      188 CALL                             R25 0 1
      189 GETUPVAL                         R27 10
      190 GETTABLEKS                       R27 R27 K25 ["ScreenCapture"]
      192 NAMECALL                         R25 R25 K26 ["setName"]
      194 CALL                             R25 2 1
      195 MOVE                             R28 R22
      196 MOVE                             R29 R23
      197 MOVE                             R30 R21
      198 CONCAT                           R27 R28 R30
      199 NAMECALL                         R25 R25 K28 ["setDescription"]
      201 CALL                             R25 2 1
      202 LOADK                            R27 K29 ["capture_id"]
      203 DUPTABLE                         R28 K34 [{["type"] = "string", ["description"] = "Capture identifier such as 'ScreenCapture_1', 'ScreenCapture_2', etc."}]
      204 NAMECALL                         R25 R25 K35 ["addArgument"]
      206 CALL                             R25 3 1
      207 LOADK                            R27 K50 ["Screen Capture"]
      208 NAMECALL                         R25 R25 K51 ["setTitle"]
      210 CALL                             R25 2 1
      211 DUPTABLE                         R27 K59 [{["title"] = "Screen Capture", ["readOnlyHint"] = True, ["destructiveHint"] = False, ["idempotentHint"] = True, ["openWorldHint"] = False}]
      212 NAMECALL                         R25 R25 K60 ["setAnnotations"]
      214 CALL                             R25 2 1
      215 MOVE                             R27 R20
      216 NAMECALL                         R25 R25 K61 ["setHandler"]
      218 CALL                             R25 2 1
      219 NAMECALL                         R25 R25 K62 ["build"]
      221 CALL                             R25 1 1
      222 MOVE                             R24 R25
      223 DUPTABLE                         R25 K66 [{"availableDataModelTypes", "definition", "getPreExecuteWarning"}]
      224 GETUPVAL                         R27 0
      225 GETTABLEKS                       R27 R27 K19 ["FFlagAssistantScreenCaptureTargetDataModel"]
      227 JUMPIFNOT                        R27 ; [+15]
      228 NEWTABLE                         R26 0 2
      230 GETUPVAL                         R27 3
      231 GETTABLEKS                       R27 R27 K67 ["Types"]
      233 GETTABLEKS                       R27 R27 K68 ["Edit"]
      235 GETUPVAL                         R28 3
      236 GETTABLEKS                       R28 R28 K67 ["Types"]
      238 GETTABLEKS                       R28 R28 K69 ["Client"]
      240 SETLIST                          R26 R27 2 [1]
      242 JUMP                             ; [+1]
      243 LOADNIL                          R26
      244 SETTABLEKS                       R26 R25 K63 ["availableDataModelTypes"]
      246 SETTABLEKS                       R24 R25 K64 ["definition"]
      248 DUPCLOSURE                       R26 K70 [PROTO_22]
      249 SETTABLEKS                       R26 R25 K65 ["getPreExecuteWarning"]
      251 CLOSEUPVALS                      R4
      252 RETURN                           R25 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Bin"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["DMNetworking"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ModelContextProtocol"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R1 K10 ["Promise"]
       28 CALL                             R5 1 1
       29 GETIMPORT                        R6 K6 [require]
       31 GETTABLEKS                       R7 R0 K11 ["Util"]
       33 GETTABLEKS                       R7 R7 K12 ["DataModelType"]
       35 CALL                             R6 1 1
       36 GETIMPORT                        R7 K6 [require]
       38 GETTABLEKS                       R8 R0 K13 ["Flags"]
       40 CALL                             R7 1 1
       41 GETIMPORT                        R8 K6 [require]
       43 GETTABLEKS                       R9 R0 K11 ["Util"]
       45 GETTABLEKS                       R9 R9 K14 ["NetworkingIdentity"]
       47 CALL                             R8 1 1
       48 GETIMPORT                        R9 K6 [require]
       50 GETTABLEKS                       R10 R0 K15 ["Tools"]
       52 GETTABLEKS                       R10 R10 K16 ["ToolTypes"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K6 [require]
       57 GETTABLEKS                       R11 R0 K11 ["Util"]
       59 GETTABLEKS                       R11 R11 K17 ["ToolUtils"]
       61 CALL                             R10 1 1
       62 GETTABLEKS                       R11 R3 K18 ["Remote"]
       64 GETTABLEKS                       R12 R4 K11 ["Util"]
       66 GETTABLEKS                       R12 R12 K19 ["ToolBuilder"]
       68 GETTABLEKS                       R13 R4 K11 ["Util"]
       70 GETTABLEKS                       R13 R13 K20 ["ToolResult"]
       72 GETTABLEKS                       R14 R9 K21 ["ToolNames"]
       74 DUPCLOSURE                       R15 K22 [PROTO_0]
       75 CAPTURE                          VAL R5
       76 DUPCLOSURE                       R16 K23 [PROTO_1]
       77 DUPCLOSURE                       R17 K24 [PROTO_23]
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R10
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R11
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R3
       85 CAPTURE                          VAL R13
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R12
       88 CAPTURE                          VAL R14
       89 RETURN                           R17 1
