PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["KeyCode"]
        2 GETIMPORT                        R3 K3 [Enum.KeyCode.Return]
        4 JUMPIFEQ                         R2 R3 ; [+8]
        6 LOADB                            R1 0
        7 GETTABLEKS                       R2 R0 K0 ["KeyCode"]
        9 GETIMPORT                        R3 K5 [Enum.KeyCode.KeypadEnter]
       11 JUMPIFNOTEQ                      R2 R3 ; [+16]
       13 GETUPVAL                         R2 0
       14 GETIMPORT                        R4 K7 [Enum.KeyCode.LeftShift]
       16 NAMECALL                         R2 R2 K8 ["IsKeyDown"]
       18 CALL                             R2 2 1
       19 NOT                              R1 R2
       20 JUMPIFNOT                        R1 ; [+7]
       21 GETUPVAL                         R2 0
       22 GETIMPORT                        R4 K10 [Enum.KeyCode.RightShift]
       24 NAMECALL                         R2 R2 K8 ["IsKeyDown"]
       26 CALL                             R2 2 1
       27 NOT                              R1 R2
       28 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["KeyCode"]
        2 GETIMPORT                        R2 K3 [Enum.KeyCode.Escape]
        4 JUMPIFNOTEQ                      R1 R2 ; [+4]
        6 GETUPVAL                         R1 0
        7 CALL                             R1 0 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 1
       10 JUMPIFEQKNIL                     R1 ; [+28]
       12 GETUPVAL                         R1 2
       13 MOVE                             R2 R0
       14 CALL                             R1 1 1
       15 JUMPIFNOT                        R1 ; [+23]
       16 GETUPVAL                         R1 3
       17 GETTABLEKS                       R1 R1 K4 ["current"]
       19 JUMPIFEQKNIL                     R1 ; [+19]
       21 GETUPVAL                         R1 3
       22 GETTABLEKS                       R1 R1 K4 ["current"]
       24 GETTABLEKS                       R1 R1 K5 ["getIsFocused"]
       26 CALL                             R1 0 1
       27 JUMPIFNOT                        R1 ; [+11]
       28 GETUPVAL                         R1 4
       29 NAMECALL                         R1 R1 K6 ["GetFocusedTextBox"]
       31 CALL                             R1 1 1
       32 JUMPIFEQKNIL                     R1 ; [+4]
       34 NAMECALL                         R2 R1 K7 ["ReleaseFocus"]
       36 CALL                             R2 1 0
       37 GETUPVAL                         R2 1
       38 CALL                             R2 0 0
       39 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["RenderStepped"]
        3 NAMECALL                         R0 R0 K1 ["Wait"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["RenderStepped"]
        9 NAMECALL                         R0 R0 K1 ["Wait"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 1
       13 JUMPIFNOT                        R0 ; [+11]
       14 GETUPVAL                         R0 2
       15 GETTABLEKS                       R0 R0 K2 ["current"]
       17 JUMPIFEQKNIL                     R0 ; [+7]
       19 GETUPVAL                         R0 2
       20 GETTABLEKS                       R0 R0 K2 ["current"]
       22 GETTABLEKS                       R0 R0 K3 ["focus"]
       24 CALL                             R0 0 0
       25 RETURN                           R0 0

PROTO_3:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R0 1
        1 GETUPVAL                         R1 0
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETIMPORT                        R1 K2 [task.spawn]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          REF R0
        8 CAPTURE                          UPVAL U2
        9 CALL                             R1 1 0
       10 GETUPVAL                         R1 3
       11 GETTABLEKS                       R1 R1 K3 ["InputBegan"]
       13 GETUPVAL                         R3 4
       14 NAMECALL                         R1 R1 K4 ["Connect"]
       16 CALL                             R1 2 1
       17 NEWCLOSURE                       R2 P1
       18 CAPTURE                          REF R0
       19 CAPTURE                          VAL R1
       20 CLOSEUPVALS                      R0
       21 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["useRef"]
        3 LOADNIL                          R4
        4 CALL                             R3 1 1
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K1 ["useEventCallback"]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R3
       13 CAPTURE                          UPVAL U3
       14 CALL                             R4 1 1
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K2 ["useEffect"]
       18 NEWCLOSURE                       R6 P1
       19 CAPTURE                          VAL R2
       20 CAPTURE                          UPVAL U4
       21 CAPTURE                          VAL R3
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          VAL R4
       24 NEWTABLE                         R7 0 2
       26 MOVE                             R8 R4
       27 MOVE                             R9 R2
       28 SETLIST                          R7 R8 2 [1]
       30 CALL                             R5 2 0
       31 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["UserInputService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Annotations"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Parent"]
       23 GETTABLEKS                       R4 R4 K12 ["Foundation"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K11 ["Parent"]
       30 GETTABLEKS                       R5 R5 K13 ["React"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K10 [require]
       35 GETTABLEKS                       R6 R2 K11 ["Parent"]
       37 GETTABLEKS                       R6 R6 K14 ["ReactUtils"]
       39 CALL                             R5 1 1
       40 DUPCLOSURE                       R6 K15 [PROTO_0]
       41 CAPTURE                          VAL R1
       42 DUPCLOSURE                       R7 K16 [PROTO_5]
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R6
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R0
       48 RETURN                           R7 1
